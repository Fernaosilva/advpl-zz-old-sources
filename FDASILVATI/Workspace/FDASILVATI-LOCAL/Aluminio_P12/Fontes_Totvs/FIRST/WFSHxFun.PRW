#include "Protheus.ch"
#include "SIGAWF.CH"
#include "Fileio.ch"
#include "ISAMQry.ch."

#DEFINE F_SXM_NOME		1
#DEFINE F_SXM_DESCR		2
#DEFINE F_SXM_TIPO		3
#DEFINE F_SXM_DESTINO	4
#DEFINE F_SXM_ATIVO		5

#DEFINE COR_TABELA		1
#DEFINE COR_FONTE		2
#DEFINE ALINHAMENTO		3
#DEFINE TAMANHO_FONTE	4
#DEFINE TIPO_FONTE 		5
#DEFINE NEGRITO_FONTE	6

#DEFINE WF_ENVIADO		1
#DEFINE WF_RECEBIDO		2

// Nenhuma das pastas informadas pode ser modificada pelo usuário, correndo o risco do Update não funcionar

#DEFINE PATH_RAIZ		AllTrim(GetPvProfString(GetEnvServer(),"SourcePath","","totvsappserver.ini"))
#DEFINE PATH_ROOT		AllTrim(GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini"))
#DEFINE PATH_START		AllTrim(GetPvProfString(GetEnvServer(),"StartPath","","totvsappserver.ini"))
#DEFINE PATH_EXCEL		"\samples\documents\excel\"
#DEFINE PATH_WORD		"\samples\documents\word\"
#DEFINE PATH_RPO		"\Patch\apo\"
#DEFINE PATH_BIN		"\Patch\bin\"
#DEFINE PATH_CONSULTA	"\samples\consultas\"
#DEFINE PATH_TPT_CTREE	"\samples\templates\ctree\"
#DEFINE PATH_TPT_TOP	"\samples\templates\topconnect\"
#DEFINE PATH_CNAB		"\cnab\"
#DEFINE PATH_SOURCE		"\apo\" //StrTran(PATH_RAIZ,"",PATH_ROOT)
#DEFINE PATH_HELP		"\help\"
#DEFINE PATH_HTML_WF	"\workflow\html\"

/*
Funções de WorkFlow e Schedule - First
*/


User Function FTeste()
// FUNCAO DE TESTE PARA DEBUG
SetSmallEnv("01")
WFPrepEnv( "01", "0101", "", {"SX6","SX1","SA1","SE1","SE2","SE5","SC5","SC6","SC7","SC8","SA6","SED","SEP","SEC","SB1","SF4"}, "" )

WF99999("000001")

Return


Function WF00001(cCodigo)
**********************************************************
* Contas a Pagar de um período
*
****

Local nPeriodo, nConsVenc, cFornInic, cFornFina, nConsPara, dDataInic, dDataFina, cFiltro, cHtmlMail
Local aRetArray 	:= {}
Local cTitulo   	:= "Contas a Pagar de um período"
Local aDias		 	:= {7,10,15,20,30}
Local cAlias  		:= "SE2"
Local aArrayCab 	:= {{" Vencimento ",{"#0000ff","","","3","",.T.},15},;
							 {" Doc. "		  ,{"#0000ff","","","3","",.T.},05},;
							 {" Série "		  ,{"#0000ff","","","3","",.T.},05},;
							 {" Pessoa "	  ,{"#0000ff","","","3","",.T.},30},;
							 {" Descrição "  ,{"#0000ff","","","3","",.T.},30},;
							 {" Valor/Saldo ",{"#0000ff","","","3","",.T.},15}}
Local cIndex 		:= "E2_FILIAL+DToS(E2_VencRea)+E2_Pessoa"
Local cVarValor 	:= "SE2->E2_Saldo"
Local cVarQuebra 	:= "SE2->E2_VencRea"
Local cCondQuebra := "!Eof() .And. DToS(xVarQuebra) == DToS(SE2->E2_VencRea)"
Local cArrayItem 	:= '{{DToC(SE2->E2_VencRea)								,{"","","","1","verdana",.F.}},'+;
							  '{SE2->E2_Num											,{"","","center","1","verdana",.F.}},'+;
							  '{SE2->E2_Serie											,{"","","center","1","verdana",.F.}},'+;
							  '{SE2->E2_Pessoa+"-"+Left(SE2->E2_Nome,30)		,{"","","","1","verdana",.F.}},'+;
							  '{SE2->E2_Descri										,{"","","","1","verdana",.F.}},'+;
							  '{TransForm(SE2->E2_Saldo,"@E 999,999,999.99"),{"","","right","1","verdana",.F.}}}

cCodigo := AllTrim(cCodigo)

WFConOut(FConOut(ProcName(),cCodigo))

Pergunte(cCodigo,.F.)

nPeriodo  := Mv_Par01
nConsVenc := Mv_Par02
cFornInic := Mv_Par03
cFornFina := Mv_Par04
nConsPara := Mv_Par05
dDataInic := IIf(nConsPara == 1,Mv_Par06,Date())
dDataFina := IIf(nConsPara == 1,Mv_Par07,Date()+aDias[nPeriodo])
cTitulo 	 := cTitulo+" - De "+DToC(dDataInic)+" até "+DToC(dDataFina)+IIf(nConsVenc == 1," - Inclui Títulos Vencidos Anteriores","")

cFiltro 	 := "E2_Filial == '"+xFilial("SE2")+"' .And. "
cFiltro 	 += "E2_Pessoa >= '"+cFornInic     +"' .And. "
cFiltro 	 += "E2_Pessoa <= '"+cFornFina     +"' .And. "
cFiltro 	 += "E2_Saldo  <> 0 .And. "
If nConsVenc == 1
	cFiltro 	 += "("
EndIf	
cFiltro 	 += "(DToS(E2_VencRea) >= '"+DToS(dDataInic)+"' .And. "
cFiltro 	 += "DToS(E2_VencRea) <= '"+DToS(dDataFina) +"') "
If nConsVenc == 1
	cFiltro 	 += ".Or. DToS(E2_VencRea) <  '"+DToS(dDataInic)+"')"
EndIf	

aRetArray := FRetArray(cAlias,cTitulo,cFiltro,cIndex,aArrayCab,cArrayItem,cVarValor,cVarQuebra,cCondQuebra)

cHtmlMail := MontHtmlRelat({cTitulo,{"#0000ff","#000099","","2","verdana",.T.}}, aRetArray, 900,.T.)

FSendMail(FRetSXMField(cCodigo)[F_SXM_DESTINO],"",cTitulo,cHtmlMail,"",ProcName(),cCodigo)

WFConOut(FConOut(ProcName(),cCodigo,.F.))

Return


Function WF00002(cCodigo)
**********************************************************
* Contas a Receber de um período
*
****

Local nPeriodo, nConsVenc, cClieInic, cClieFina, nConsPara, dDataInic, dDataFina, cFiltro, cHtmlMail
Local aRetArray 	:= {}
Local cTitulo   	:= "Contas a Receber de um período"
Local aDias		 	:= {7,10,15,20,30}
Local cAlias  		:= "SE1"
Local aArrayCab 	:= {{" Vencimento ",{"#0000ff","","","3","",.T.},15},;
							 {" Doc. "		  ,{"#0000ff","","","3","",.T.},05},;
							 {" Série "		  ,{"#0000ff","","","3","",.T.},05},;
							 {" Pessoa "	  ,{"#0000ff","","","3","",.T.},30},;
							 {" Descrição "  ,{"#0000ff","","","3","",.T.},30},;
							 {" Valor/Saldo ",{"#0000ff","","","3","",.T.},15}}
Local cIndex 		:= "E1_FILIAL+DToS(E1_VencRea)+E1_Pessoa"
Local cVarValor 	:= "SE1->E1_Saldo"
Local cVarQuebra 	:= "SE1->E1_VencRea"
Local cCondQuebra := "!Eof() .And. DToS(xVarQuebra) == DToS(SE1->E1_VencRea)"
Local cArrayItem 	:= '{{DToC(SE1->E1_VencRea)								,{"","","","1","verdana",.F.}},'+;
							  '{SE1->E1_Num											,{"","","center","1","verdana",.F.}},'+;
							  '{SE1->E1_Serie											,{"","","center","1","verdana",.F.}},'+;
							  '{SE1->E1_Pessoa+"-"+Left(SE1->E1_Nome,30)		,{"","","","1","verdana",.F.}},'+;
							  '{SE1->E1_Descri										,{"","","","1","verdana",.F.}},'+;
							  '{TransForm(SE1->E1_Saldo,"@E 999,999,999.99"),{"","","right","1","verdana",.F.}}}

cCodigo := AllTrim(cCodigo)

WFConOut(FConOut(ProcName(),cCodigo))

Pergunte(cCodigo,.F.)

nPeriodo  := Mv_Par01
nConsVenc := Mv_Par02
cClieInic := Mv_Par03
cClieFina := Mv_Par04
nConsPara := Mv_Par05
dDataInic := IIf(nConsPara == 1,Mv_Par06,Date())
dDataFina := IIf(nConsPara == 1,Mv_Par07,Date()+aDias[nPeriodo])
cTitulo 	 := cTitulo+" - De "+DToC(dDataInic)+" até "+DToC(dDataFina)+IIf(nConsVenc == 1," - Inclui Títulos Vencidos Anteriores","")

cFiltro 	 := "E1_Filial == '"+xFilial("SE1")+"' .And. "
cFiltro 	 += "E1_Pessoa >= '"+cClieInic     +"' .And. "
cFiltro 	 += "E1_Pessoa <= '"+cClieFina     +"' .And. "
cFiltro 	 += "E1_Saldo  <> 0 .And. "
If nConsVenc == 1
	cFiltro 	 += "("
EndIf	
cFiltro 	 += "(DToS(E1_VencRea) >= '"+DToS(dDataInic)+"' .And. "
cFiltro 	 += "DToS(E1_VencRea) <= '"+DToS(dDataFina) +"') "
If nConsVenc == 1
	cFiltro 	 += ".Or. DToS(E1_VencRea) <  '"+DToS(dDataInic)+"')"
EndIf	

aRetArray := FRetArray(cAlias,cTitulo,cFiltro,cIndex,aArrayCab,cArrayItem,cVarValor,cVarQuebra,cCondQuebra)

cHtmlMail := MontHtmlRelat({cTitulo,{"#0000ff","#000099","","2","verdana",.T.}}, aRetArray, 900,.T.)

FSendMail(FRetSXMField(cCodigo)[F_SXM_DESTINO],"",cTitulo,cHtmlMail,"",ProcName(),cCodigo)

WFConOut(FConOut(ProcName(),cCodigo,.F.))

Return


Function WF00003(cCodigo)
**********************************************************
* Fluxo de Caixa de um período
*
****

Local nPeriodo, nConsPara, dDataInic, dDataFina, cHtmlMail, nxI, nxJ
Local aArrayCab 	 := {{" Data "		,{"#0000ff","","","3","",.T.},20},;
							 {" Bancos "	,{"#0000ff","","","3","",.T.},20},;
							 {" Entradas "	,{"#0000ff","","","3","",.T.},20},;
							 {" Saídas "	,{"#0000ff","","","3","",.T.},20},;
							 {" Saldo "		,{"#0000ff","","","3","",.T.},20}}
Local aRetArray 	 := {}
Local aArrayFluxo  := {}
Local cTitulo 		 := "Fluxo de Caixa de um período"
Local aConfDet		 := {"","","","1","verdana",.F.}
Local cCorNegativo := "#cc0000"
Local cCorPositivo := "#0000cc"
Local aDias		 	 := {7,10,15,20,30}
Local cParam		 := ""

cCodigo := AllTrim(cCodigo)

WFConOut(FConOut(ProcName(),cCodigo))

Pergunte(cCodigo,.F.)

nPeriodo  	:= Mv_Par01
nConsPedi 	:= Mv_Par02
nConsPrev 	:= Mv_Par03
nMoeda    	:= Mv_Par04
nConsPara 	:= Mv_Par05
dDataInic 	:= IIf(nConsPara == 1,Mv_Par06,Date())
dDataFina 	:= IIf(nConsPara == 1,Mv_Par07,Date()+aDias[nPeriodo])
cTitulo 	 	:= cTitulo+" - De "+DToC(dDataInic)+" até "+DToC(dDataFina)
cParam 	 	:= Substr(DToS(dDataFina),7,2)+"/"+Substr(DToS(dDataFina),5,2)+"/"+Substr(DToS(dDataFina),1,4)+;
   		 		IIf(nConsPrev == 1,"S","N")+AllTrim(Str(nMoeda))+Space(10)+IIf(nConsPedi == 1,"S","N")
aArrayFluxo := Fluxo(cParam,dDataInic)

aadd(aRetArray,aArrayCab)
For nxI := 1 To Len(aArrayFluxo)
	nPosScan := aScan(aRetArray, { |x| Upper( Upper(AllTrim( x[1] ) )) == DToC(aArrayFluxo[nxI][4])  } )
   If nPosScan == 0
   	aadd(aRetArray,{"",0,0,0,0})
   	nPosScan := Len(aRetArray)
	   aRetArray[nPosScan,1] := DToC(aArrayFluxo[nxI][4])
   EndIf
   aRetArray[nPosScan,aArrayFluxo[nxI][8]+1] += (aArrayFluxo[nxI][7])
Next

For nxI := 2 To Len(aRetArray)


	aRetArray[nxI][2] := Transform(aRetArray[nxI][2],"@E 999,999,999.99")
	aRetArray[nxI][3] := Transform(aRetArray[nxI][3],"@E 999,999,999.99")
	aRetArray[nxI][4] := Transform(aRetArray[nxI][4],"@E 999,999,999.99")
	aRetArray[nxI][5] := Transform(aRetArray[nxI][5],"@E 999,999,999.99")

	For nxJ := 1 To Len(aRetArray[nxI])
		aConfDet := {"","","","1","verdana",.F.}
		
	   If (nxJ == 1 .Or. nxJ == 5)
	   	If Val(aRetArray[nxI][5]) < 0 
		   	aConfDet[2] := cCorNegativo
		   Else	
		   	aConfDet[2] := cCorPositivo
		   EndIf
		EndIf
		   
	   If nxJ > 1
	   	aConfDet[3] := "right"
	   Else	
	   	aConfDet[3] := "center"
	   EndIf
	   
		aRetArray[nxI,nxJ] := {aRetArray[nxI,nxJ],aConfDet}
	Next
Next

cHtmlMail := MontHtmlRelat({cTitulo,{"#0000ff","#000099","","2","verdana",.T.}}, aRetArray, 500,.T.)

FSendMail(FRetSXMField(cCodigo)[F_SXM_DESTINO],"",cTitulo,cHtmlMail,"",ProcName(),cCodigo)

WFConOut(FConOut(ProcName(),cCodigo,.F.))

Return


Function WF00004(cCodigo)
**********************************************************
* Pedidos de Venda em Aberto
* Status 1 - Pendente, 4 - Bloqueado, 6 - Parcialmente Faturado
****

Local cClieInic, cClieFina, cFiltro, cHtmlMail
Local aRetArray 	:= {}
Local cTitulo   	:= "Pedidos de Venda "
Local cAlias  		:= "SC5"
Local aArrayCab 	:= {{" Número "		,{"#0000ff","","","3","",.T.},15},;
							 {" Pessoa "		,{"#0000ff","","","3","",.T.},45},;
							 {" Status "		,{"#0000ff","","","3","",.T.},20},;
							 {" Valor Total "	,{"#0000ff","","","3","",.T.},20}}
Local cIndex 		:= "C5_FILIAL+C5_Num+DToS(C5_Emissao)"
Local cArqIndex 	:= CriaTrab(,.F.)
Local aStatus		:= {"Pendente","Elim Resíduo","Faturado","Bloqueado","Classificado","Parcialmente Faturado","Orçamento","Orçam. Cancel."}
Local nTotal		:= 0
Local cColorTot 	:= "#BCBCBC"

cCodigo := AllTrim(cCodigo)

WFConOut(FConOut(ProcName(),cCodigo))

Pergunte(cCodigo,.F.)

cClieInic := Mv_Par01
cClieFina := Mv_Par02
cVendInic := Mv_Par03
cVendFina := Mv_Par04
nPedidos  := Mv_Par05

cFiltro 	 := "C5_Filial == '"+xFilial(cAlias)+"' .And. "          
cFiltro 	 += "C5_Pessoa >= '"+cClieInic      +"' .And. "
cFiltro 	 += "C5_Pessoa <= '"+cClieFina      +"' .And. "
cFiltro 	 += "C5_Vend1	 >= '"+cVendInic     +"' .And. "
cFiltro 	 += "C5_Vend1	 <= '"+cVendFina     +"'"
If nPedidos == 1
	cFiltro 	 += " .And. C5_Status $ '1/4/6' "
Else	
	cFiltro 	 += " .And. !(C5_Status $ '7/8') "
EndIf	

cTitulo += IIf(nPedidos == 1,"- Pendentes","- Todos")

aadd(aRetArray,aArrayCab)

dbSelectArea(cAlias)
IndRegua(cAlias,cArqIndex,cIndex,,cFiltro,,.F.)
nIndex      := RetIndex(cAlias)
#IFNDEF TOP
	dbSetIndex(cArqIndex+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()

While !Eof()

  	aadd(aRetArray,{{SC5->C5_Num,{"","","center","1","verdana",.F.}},;
  						 {SC5->C5_Pessoa+" - "+Left(Posicione("SA1",1,SC5->C5_Pessoa,"A1_NOME"),30),{"","","","1","verdana",.F.}},;
  						 {aStatus[Val(SC5->C5_Status)],{"","","","1","verdana",.F.}},;
  						 {Transform(SC5->C5_ValMerc,"@E 999,999,999.99"),{"","","right","1","verdana",.F.}}})

	nTotal += SC5->C5_ValMerc
	
	dbSelectArea(cAlias)
   dbSkip()
EndDo


aadd(aRetArray,{{"Total",{cColorTot,"#cc0000","","1","verdana",.T.}},;
					 {"",{cColorTot,"#cc0000","","1","verdana",.T.}},;
					 {"",{cColorTot,"#cc0000","","1","verdana",.T.}},;
					 {TransForm(nTotal,"@E 999,999,999.99"),{cColorTot,"#cc0000","right","1","verdana",.T.}}})

cHtmlMail := MontHtmlRelat({cTitulo,{"#0000ff","#000099","","2","verdana",.T.}}, aRetArray, 600,.T.)

FSendMail(FRetSXMField(cCodigo)[F_SXM_DESTINO],"",cTitulo,cHtmlMail,"",ProcName(),cCodigo)

dbSelectArea(cAlias)
RetIndex(cAlias)
FErase(cArqIndex+OrdBagExt())

WFConOut(FConOut(ProcName(),cCodigo,.F.))

Return



Function WF00005(cCodigo,nProc,oProcess)
**********************************************************
* Liberação de Pedidos de Venda
* 
****

Local cFiltro, cIndex, nxI
Local nDias := 0, nHoras := 0, nMinutos := 10
Local cAlias 	 := "SC5"
Local cArqIndex := CriaTrab(,.F.)
Local cUsuario  := "adm   Administrador"
Local aLibera	 := { "Sim", "Não" }
Local aRecno	 := {}
Local cDestino  := FRetSXMField(cCodigo)[F_SXM_DESTINO]
Local cPortHttp := GetPvProfString("HTTP","PORT","56",GetSrvIni())
Local cSrvHttp  := Alltrim(WFGetMV("MV_WFSRVDV","localhost"))
Default nProc   := 0

If nProc > 0
	WF00005A(cCodigo,nProc,oProcess)
	Return
EndIf

cFiltro 	 := "C5_Filial == '"+xFilial(cAlias)+"' .And. "
cFiltro 	 += "C5_Status $ '4'"

dbSelectArea(cAlias)
dbSetOrder(1)
cIndex := Indexkey()
IndRegua(cAlias,cArqIndex,cIndex,,cFiltro,,.F.)
nIndex      := RetIndex(cAlias)
#IFNDEF TOP
	dbSetIndex(cArqIndex+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()

If SC5->(!Eof())

	cCodProcesso 		:= "LIBEPV"
	cHtmlModelo 		:= "\workflow\html\libepv.htm"
	cAssunto 			:= "Liberação de Pedido de venda"
	cUsuarioProtheus	:= SubStr(cUsuario,7,15)
	oProcess 			:= TWFProcess():New(cCodProcesso, cAssunto) 
	
	oProcess:NewTask(cAssunto, cHtmlModelo)  
	
	conout("(INICIO|LIBEPV)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
	
	dbSelectArea(cAlias)
	While SC5->(!Eof())
	
		AAdd( oProcess:oHtml:ValByName("IT.C5_NUM")		, SC5->C5_Num)
		AAdd( oProcess:oHtml:ValByName("IT.C5_PESSOA")  , SC5->C5_Pessoa+"-"+Posicione("SA1",1,SC5->C5_Pessoa,"A1_NOME"))
		AAdd( oProcess:oHtml:ValByName("IT.C5_VALMERC")	, Transform(SC5->C5_ValMerc,"@E 999,999,999.99"))
		AAdd( oProcess:oHtml:ValByName("IT.LIBERA")		, aLibera)
	   AAdd( aRecno,Recno())

		dbSelectArea(cAlias)
	   dbSkip()
	EndDo

	oProcess:cSubject := cAssunto
	oProcess:cTo 		:= "libepv"
	oProcess:bReturn 	:= "WF00005('"+cCodigo+"',1)"
	oProcess:bTimeOut := {{"WF00005('"+cCodigo+"',2)", nDias, nHoras, nMinutos}}
	cMailID 				:= oProcess:Start()
	cHtmlModelo 		:= "\workflow\html\wflink.htm"
	
	oProcess:NewTask(cAssunto, cHtmlModelo)  
	conout("(INICIO|WFLINK)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
	
	oProcess:cSubject := cAssunto
	oProcess:cTo 		:= cDestino
	oProcess:ohtml:ValByName("usuario","Usuário")

	If WFGetMV( "MV_WFWEBEX", .F. )
		oProcess:ohtml:ValByName("proc_link","http://"+cSrvHttp+":"+cPortHttp+"/wf/w_wfhttpret.apw?ProcID=libepv/" + cMailID + ".htm")
	Else
		oProcess:ohtml:ValByName("proc_link","http://"+cSrvHttp+":"+cPortHttp+"/http/messenger/emp"+cEmpAnt+"/libepv/" + cMailID + ".htm")
	EndIf
	
	oProcess:Start()
	
EndIf

dbSelectArea(cAlias)
RetIndex(cAlias)
FErase(cArqIndex+OrdBagExt())

dbSelectArea(cAlias)
For nxI := 1 To Len(aRecno)
	dbGoTo(aRecno[nxI])
	RecLock(cAlias,.F.)
	MsUnLock()
Next

Return


Function WF00005A(cCodigo,nProc,oProcess)
**********************************************************
* RETORNO e TIMEOUT da Liberação de Pedidos de Venda
* 
****

Local nxI, nTamanho

WFPrepEnv( "", "01", "WF00005A", {"SC5"} )

ChkFile("SC5")

If nProc == 1
	nTamanho := Len(oProcess:oHtml:RetByName("IT.C5_NUM"))
	
	dbSelectArea("SC5")
	dbSetOrder(1)
	
	For nxI := 1 To nTamanho
		dbSeek(xFilial("SC5")+AllTrim(oProcess:oHtml:RetByName("IT.C5_NUM")[nXi]))
		If SC5->(!Eof())
			If Left(Upper(AllTrim(oProcess:oHtml:RetByName("IT.LIBERA")[nXi])),1) == "S"
				If SC5->C5_Status == "4"
					RecLock("SC5")
					SC5->C5_Status := "1"
					SC5->C5_UsuLCre := "WORKFLOW"
					MsUnLock()
				Else	
					conout("Pedido: "+AllTrim(oProcess:oHtml:RetByName("IT.C5_NUM")[nXi])+" nao estava com status BLOQUEADO(4)")
				EndIf	
			EndIf	
		Else
			conout("(RETORNO|WF00005A)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
			conout("Pedido: "+AllTrim(oProcess:oHtml:RetByName("IT.C5_NUM")[nXi])+" nao encontrado na base." )
		EndIf
	Next
Else
	conout("(RETORNO|WF00005A|TIMEOUT)" )
EndIf

Return



Function WF00006(cCodigo,nProc,oProcess)
**********************************************************
* Liberação de Contas a Pagar
* Daniel Matos 11/02/09
****

Local cFiltro, cIndex, nxI
Local nDias 	:= 0, nHoras := 0, nMinutos := 10
Local cAlias 	:= "SE2"
Local cArqIndex := CriaTrab(,.F.)
Local cUsuario  := "adm   Administrador"
Local aLibera	:= { "Sim", "Não" }
Local aRecno	:= {}
Local cDestino  := FRetSXMField(cCodigo)[F_SXM_DESTINO]
Local cPortHttp := GetPvProfString("HTTP","PORT","56",GetSrvIni())
Local cSrvHttp  := Alltrim(WFGetMV("MV_WFSRVDV","localhost"))
Default nProc   := 0

If nProc > 0
	WF00006A(cCodigo,nProc,oProcess)
	Return
EndIf

cFiltro 	 := "E2_Filial == '"+xFilial(cAlias)+"' .And. "
cFiltro 	 += "E2_Status == '5'"

dbSelectArea(cAlias)
dbSetOrder(1)
cIndex := Indexkey()
IndRegua(cAlias,cArqIndex,cIndex,,cFiltro,,.F.)
nIndex      := RetIndex(cAlias)
#IFNDEF TOP
	dbSetIndex(cArqIndex+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()

If SE2->(!Eof())

	cCodProcesso 		:= "LIBECTA"
	cHtmlModelo 		:= "\workflow\html\libecta.htm"
	cAssunto 			:= "Liberação de Título a Pagar"
	cUsuarioProtheus	:= SubStr(cUsuario,7,15)
	oProcess 			:= TWFProcess():New(cCodProcesso, cAssunto) 
	
	oProcess:NewTask(cAssunto, cHtmlModelo)  
	
	conout("(INICIO|LIBECTA)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
	
	dbSelectArea(cAlias)
	While SE2->(!Eof())
	
		AAdd( oProcess:oHtml:ValByName("IT.E2_NUM")			, SE2->E2_Num)
		AAdd( oProcess:oHtml:ValByName("IT.E2_PARCELA")		, SE2->E2_Parcela)
		AAdd( oProcess:oHtml:ValByName("IT.E2_TIPO")		, SE2->E2_Tipo)
		AAdd( oProcess:oHtml:ValByName("IT.E2_PESSOA") 		, SE2->E2_Pessoa)
		AAdd( oProcess:oHtml:ValByName("IT.NOME") 			, Posicione("SA1",1,SE2->E2_Pessoa,"A1_NOME"))
		AAdd( oProcess:oHtml:ValByName("IT.E2_SERIE") 		, SE2->E2_Serie)
		AAdd( oProcess:oHtml:ValByName("IT.E2_VALOR")		, Transform(SE2->E2_Valor,"@E 999,999,999.99"))
		AAdd( oProcess:oHtml:ValByName("IT.E2_USUARIO")		, SE2->E2_Usuario)
		AAdd( oProcess:oHtml:ValByName("IT.LIBERA")			, aLibera)
	    AAdd( aRecno,Recno())

		dbSelectArea(cAlias)
	    dbSkip()
	EndDo

	oProcess:cSubject := cAssunto
	oProcess:cTo 	  := "libecta"
	oProcess:bReturn  := "WF00006('"+cCodigo+"',1)"
	oProcess:bTimeOut := {{"WF00006('"+cCodigo+"',2)", nDias, nHoras, nMinutos}}
	cMailID 		  := oProcess:Start()
	cHtmlModelo 	  := "\workflow\html\wflink.htm"
	
	oProcess:NewTask(cAssunto, cHtmlModelo)
	conout("(INICIO|WFLINK)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
	
	oProcess:cSubject := cAssunto
	oProcess:cTo 	  := cDestino
	oProcess:ohtml:ValByName("usuario","Usuário")

	If WFGetMV( "MV_WFWEBEX", .F. )
		oProcess:ohtml:ValByName("proc_link","http://"+cSrvHttp+":"+cPortHttp+"/wf/w_wfhttpret.apw?ProcID=libecta/" + cMailID + ".htm")
	Else
		oProcess:ohtml:ValByName("proc_link","http://"+cSrvHttp+":"+cPortHttp+"/http/messenger/emp"+cEmpAnt+"/libecta/" + cMailID + ".htm")
	EndIf
	
	oProcess:Start()
	
EndIf

dbSelectArea(cAlias)
RetIndex(cAlias)
FErase(cArqIndex+OrdBagExt())

dbSelectArea(cAlias)
For nxI := 1 To Len(aRecno)
	dbGoTo(aRecno[nxI])
	RecLock(cAlias,.F.)
	MsUnLock()
Next

Return



Function WF00006A(cCodigo,nProc,oProcess)
**********************************************************
* RETORNO e TIMEOUT da Liberação de Contas a Pagar
* 
****

Local nxI, nTamanho

WFPrepEnv( "", "01", "WF00006A", {"SE2"} )

ChkFile("SE2")

If nProc == 1
	nTamanho := Len(oProcess:oHtml:RetByName("IT.E2_NUM"))
	
	dbSelectArea("SE2")
	dbSetOrder(1)
	
	For nxI := 1 To nTamanho
		dbSeek(xFilial("SE2")+(oProcess:oHtml:RetByName("IT.E2_NUM")[nXi]);
							 +(oProcess:oHtml:RetByName("IT.E2_PARCELA")[nXi]);
							 +(oProcess:oHtml:RetByName("IT.E2_TIPO")[nXi]);
							 +(oProcess:oHtml:RetByName("IT.E2_PESSOA")[nXi]);
							 +(oProcess:oHtml:RetByName("IT.E2_SERIE")[nXi]))
							 					 							  							 
		If SE2->(!Eof())
			If Left(Upper(AllTrim(oProcess:oHtml:RetByName("IT.LIBERA")[nXi])),1) == "S"
				If SE2->E2_Status == "5"
					RecLock("SE2")
					SE2->E2_Status := ""
					MsUnLock()
				Else	
					conout("Titulo: "+AllTrim(oProcess:oHtml:RetByName("IT.E2_NUM")[nXi])+" nao estava com status BLOQUEADO(5)")
				EndIf	
			EndIf	
		Else
			conout("(RETORNO|WF00006A)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
			conout("Titulo: "+AllTrim(oProcess:oHtml:RetByName("IT.E2_NUM")[nXi])+" nao encontrado na base." )
		EndIf
	Next
Else
	conout("(RETORNO|WF00006A|TIMEOUT)" )
EndIf

Return



Function WF00007(cCodigo,nProc,oProcess)
**********************************************************
* Liberação de Pedidos de Compra
* Daniel Matos 11/02/09
****

Local cFiltro, cIndex, nxI
Local nDias 	:= 0, nHoras := 0, nMinutos := 10, nTotal := 0
Local cAlias 	:= "SC7"
Local cArqIndex := CriaTrab(,.F.)
Local cUsuario  := "adm   Administrador"
Local aLibera	:= { "Sim", "Não" }
Local aRecno	:= {}
Local cDestino  := FRetSXMField(cCodigo)[F_SXM_DESTINO]
Local cPortHttp := GetPvProfString("HTTP","PORT","56",GetSrvIni())
Local cSrvHttp  := Alltrim(WFGetMV("MV_WFSRVDV","localhost"))
Default nProc   := 0

If nProc > 0
	WF00007A(cCodigo,nProc,oProcess)
	Return
EndIf

cFiltro 	 := "C7_Filial == '"+xFilial(cAlias)+"' .And. "
cFiltro 	 += "C7_Status $ '4'"

dbSelectArea(cAlias)
dbSetOrder(1)
cIndex := Indexkey()
IndRegua(cAlias,cArqIndex,cIndex,,cFiltro,,.F.)
nIndex      := RetIndex(cAlias)
#IFNDEF TOP
	dbSetIndex(cArqIndex+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()

If !Eof()

	cCodProcesso 		:= "LIBEPC"
	cHtmlModelo 		:= "\workflow\html\libepc.htm"
	cAssunto 			:= "Liberação de Pedido de Compra"
	cUsuarioProtheus	:= SubStr(cUsuario,7,15)
	oProcess 			:= TWFProcess():New(cCodProcesso, cAssunto) 
	
	oProcess:NewTask(cAssunto, cHtmlModelo)  
	
	conout("(INICIO|LIBEPC)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
	
	dbSelectArea(cAlias)
	While !Eof()
	
		AAdd( oProcess:oHtml:ValByName("IT.C7_NUMPED")		, SC7->C7_NumPed)
		AAdd( oProcess:oHtml:ValByName("IT.C7_PESSOA") 		, SC7->C7_Pessoa+"-"+Posicione("SA1",1,SC7->C7_Pessoa,"A1_NOME"))
		AAdd( oProcess:oHtml:ValByName("IT.C7_USUARIO")		, SC7->C7_Usuario)
				
		nTotal := 0
		
		SC8->(dbSetOrder(1))
		SC8->(dbSeek(xFilial("SC8")+SC7->C7_NumPed))
		While ( SC8->(! EoF() ) .And. SC8->C8_Filial == xFilial("SC8") ;
								.And. SC8->C8_NumPed == SC7->C7_NumPed )
            	
            	nTotal += SC8->C8_Total       
			
			SC8->(dbSkip())								
		EndDo
		
		AAdd( oProcess:oHtml:ValByName("IT.TOTAL")			, Transform(nTotal,"@E 999,999,999.99"))
		AAdd( oProcess:oHtml:ValByName("IT.LIBERA")			, aLibera)
	    AAdd( aRecno,Recno())

		dbSelectArea(cAlias)
	    dbSkip()
	EndDo

	oProcess:cSubject := cAssunto
	oProcess:cTo 	  := "libepc"
	oProcess:bReturn  := "WF00007('"+cCodigo+"',1)"
	oProcess:bTimeOut := {{"WF00007('"+cCodigo+"',2)", nDias, nHoras, nMinutos}}
	cMailID 		  := oProcess:Start()
	cHtmlModelo 	  := "\workflow\html\wflink.htm"
	
	oProcess:NewTask(cAssunto, cHtmlModelo)  
	conout("(INICIO|WFLINK)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
	
	oProcess:cSubject := cAssunto
	oProcess:cTo 	  := cDestino
	oProcess:ohtml:ValByName("usuario","Usuário")

	If WFGetMV( "MV_WFWEBEX", .F. )
		oProcess:ohtml:ValByName("proc_link","http://"+cSrvHttp+":"+cPortHttp+"/wf/w_wfhttpret.apw?ProcID=libepc/" + cMailID + ".htm")
	Else
		oProcess:ohtml:ValByName("proc_link","http://"+cSrvHttp+":"+cPortHttp+"/http/messenger/emp"+cEmpAnt+"/libepc/" + cMailID + ".htm")
	EndIf
	
	oProcess:Start()
	
EndIf

dbSelectArea(cAlias)
RetIndex(cAlias)
FErase(cArqIndex+OrdBagExt())

dbSelectArea(cAlias)
For nxI := 1 To Len(aRecno)
	dbGoTo(aRecno[nxI])
	RecLock(cAlias,.F.)
	MsUnLock()
Next

Return



Function WF00007A(cCodigo,nProc,oProcess)
**********************************************************
* RETORNO e TIMEOUT da Liberação de Pedidos de Compra
* 
****

Local nxI, nTamanho

WFPrepEnv( "", "01", "WF00007A", {"SC7"} )

ChkFile("SC7")

If nProc == 1
	nTamanho := Len(oProcess:oHtml:RetByName("IT.C7_NUMPED"))
	
	dbSelectArea("SC7")
	dbSetOrder(1)
	
	For nxI := 1 To nTamanho
		dbSeek(xFilial("SC7")+AllTrim(oProcess:oHtml:RetByName("IT.C7_NUMPED")[nXi]))
		If !Eof()
			If Left(Upper(AllTrim(oProcess:oHtml:RetByName("IT.LIBERA")[nXi])),1) == "S"
				If SC7->C7_Status == "4"
					RecLock("SC7")
					SC7->C7_Status := "1"
					MsUnLock()
				Else	
					conout("Pedido: "+AllTrim(oProcess:oHtml:RetByName("IT.C7_NUMPED")[nXi])+" nao estava com status BLOQUEADO(4)")
				EndIf	
			EndIf	
		Else
			conout("(RETORNO|WF00007A)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
			conout("Pedido: "+AllTrim(oProcess:oHtml:RetByName("IT.C7_NUMPED")[nXi])+" nao encontrado na base." )
		EndIf
	Next
Else
	conout("(RETORNO|WF00007A|TIMEOUT)" )
EndIf

Return



Function WF00008(cCodigo,nProc,oProcess)
**********************************************************
* Atualização de Cotação de Compra
* Daniel Matos 11/02/09
****

Local aCadFil   := FWFilManut( cFilAnt )
Local aCond		:= {}
Local aFrete	:= {"CIF","FOB"}  
Local cFiltro, cIndex, nxI
Local nDias 	:= 0, nHoras := 0, nMinutos := 10, nTotal := 0
Local cAlias 	:= "SC4"
Local cNumCot   := ""
Local cCodFor   := ""
Local cArqIndex := CriaTrab(,.F.)
Local aLibera	:= { "Sim", "Não" }
Local aRecno	:= {}
Local cDestino  := FRetSXMField(cCodigo)[F_SXM_DESTINO]
Local cPortHttp := GetPvProfString("HTTP","PORT","56",GetSrvIni())
Local cSrvHttp  := Alltrim(WFGetMV("MV_WFSRVDV","localhost"))
Local lCustom   := GetMV("MV_WFCSTM")
Local oLayout
Local oCab
Local oMail
Local oItens
Local nI        := 0
Local cUsuario  := "Usuário"
Local oErr
Default nProc   := 0

If nProc > 0
	WF00008A(cCodigo,nProc,oProcess)
	Return
EndIf

cFiltro 	 := "C4_Filial == '"+xFilial(cAlias)+"' .And. "
cFiltro 	 += "C4_PRECO==0 .And. Empty(C4_NUMPED) .And. DToS(C4_VALIDA) >= '"+DToS(dDataBase())+"' .And. "
cFiltro		 += "C4_WFSENT==.F."

dbSelectArea(cAlias)
dbSetOrder(1)
cIndex := Indexkey()
IndRegua(cAlias,cArqIndex,cIndex,,cFiltro,,.F.)
nIndex      := RetIndex(cAlias)
#IFNDEF TOP
	dbSetIndex(cArqIndex+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()

If SC4->(!Eof())

	TRY

	If lCustom
		oLayout := SmJsonLayout("cotacao", "wf", .F.)[1]

		oLayout := oLayout[#"EnvHTML"]
		oMail := oLayout[#"Mail"]
		oCab := oLayout[#"Cab"]
		oItens := oLayout[#"Itens"]
		oTot := oLayout[#"Totais"]
	EndIf

	dbSelectArea(cAlias)
	While SC4->(!Eof())
	    
		cNumCot				:= SC4->C4_NumCot
      	cCodFor 			:= SC4->C4_Fornece
		cCodProcesso 		:= "COTACAO"
		cHtmlModelo 		:= "\workflow\html\cotacao.htm"
		cAssunto 			:= IIF(lCustom, Eval(&("{||"+(oMail[1]:aValues[1])+"}")), "Cotação de Compra")
		cUsuarioProtheus	:= SubStr(cUsuario,7,15)
		oProcess 			:= TWFProcess():New(cCodProcesso, cAssunto)
		
		oProcess:NewTask(cAssunto, cHtmlModelo)
		
		conout("(INICIO|COTACAO)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
	
		aCond := {}      	
		
		//Quebra para cotações e fornecedores distintos
		While SC4->(!Eof()) .And. SC4->C4_NumCot == cNumCot .And. SC4->C4_Fornece == cCodFor
		    
		    If !lCustom
				//oProcess:oHtml:ValByName("C4_CONTATO",		SC4->C4_Contato)
				oProcess:oHtml:ValByName("M0_NOMECOM",		AllTrim(ACADFIL[3][1][1]))
				oProcess:oHtml:ValByName("M0_CGC",			AllTrim(ACADFIL[3][1][4]))
				oProcess:oHtml:ValByName("M0_ENDENT",		AllTrim(ACADFIL[3][1][3]))
				oProcess:oHtml:ValByName("M0_CEPENT",		AllTrim(ACADFIL[3][1][10]))
				oProcess:oHtml:ValByName("M0_BAIRENT",		AllTrim(ACADFIL[3][1][9]))
				oProcess:oHtml:ValByName("M0_CIDENT",		AllTrim(ACADFIL[3][1][7]))
				oProcess:oHtml:ValByName("M0_ESTENT",		AllTrim(ACADFIL[3][1][8]))
				oProcess:oHtml:ValByName("M0_TEL",			AllTrim(ACADFIL[3][1][5]))
				oProcess:oHtml:ValByName("M0_FAX",			AllTrim(ACADFIL[3][1][12]))
		        
				oProcess:oHtml:ValByName("C4_NUMCOT",		SC4->C4_NumCot)
		   		oProcess:oHtml:ValByName("C4_VALIDA",		SC4->C4_Valida)
		   		oProcess:oHtml:ValByName("C4_FORNECE",		SC4->C4_Fornece)
			        
				dbSelectArea('SA1')  // Tabela de Fornecedores
				dbSetOrder(1)
				dbSeek( xFilial('SA1') + SC4->C4_Fornece)
		
		   		oProcess:oHtml:ValByName("A1_NOME",			SA1->A1_Nome)
		   		oProcess:oHtml:ValByName("A1_END",			SA1->A1_End)
		   		oProcess:oHtml:ValByName("A1_MUN",			SA1->A1_Mun)
		   		oProcess:oHtml:ValByName("A1_BAIRRO",		SA1->A1_Bairro)
		   		oProcess:oHtml:ValByName("A1_FONE",			SA1->A1_Fone)
		    Else
		    	For nI := 1 To Len(oCab)
		    		oProcess:oHtml:ValByName(Eval(&("{||"+(oCab[nI]:aKeys[1])+"}")), Eval(&("{||"+(oCab[nI]:aValues[1])+"}")))
		    	Next
		    EndIf
			//Carrega a condicao padrao do fornecedor
			dbSelectArea("SE6")
			dbSetOrder(1)
			If dbSeek(xFilial("SE6") + SA1->A1_COND )
				aAdd( aCond, SE6->E6_CodCnd + " - " + SE6->E6_Descri )
			EndIf
		               
			//Carrega demais condicoes de pagamento
			dbGoTop()
			While SE6->(!eof()) .And. SE6->E6_Filial == xFilial("SE6")
				aAdd( aCond, SE6->E6_CodCnd + " - " + SE6->E6_Descri )
				dbSelectArea("SE6")
				dbSkip()
			EndDo			
						   
			cSeek2:= xFilial('SC4') + SC4->C4_NumCot + SC4->C4_Fornece
			dbSelectArea('SC4')  // Cotacoes
			dbSetOrder(1)
			dbSeek(cSeek2)
			While SC4->(!Eof()) .And. cSeek2 == xFilial("SC4") + SC4->C4_NumCot + SC4->C4_Fornece
				
				If !lCustom
					AAdd( oProcess:oHtml:ValByName("it.item")		, SC4->C4_Item)
					AAdd( oProcess:oHtml:ValByName("it.produto")	, SC4->C4_Produto)
	
					dbSelectArea("SB1")
					dbSetOrder(1)
					dbSeek(xFilial("SB1") + SC4->C4_Produto )
	
					AAdd( oProcess:oHtml:ValByName("it.descri")		, SC4->C4_Descri)
		   			AAdd( oProcess:oHtml:ValByName("it.quant")		, Transform( SC4->C4_QUANT,'@E 99,999.99' ))
		   			AAdd( oProcess:oHtml:ValByName("it.um")			, SC4->C4_Um)
		   			AAdd( oProcess:oHtml:ValByName("it.preco")		, Transform( 0.00,'@E 99,999.99' ))
		   			AAdd( oProcess:oHtml:ValByName("it.valor")		, Transform( 0.00,'@E 99,999.99' ))
		  			AAdd( oProcess:oHtml:ValByName("it.prazo")		, " ")
		   			AAdd( oProcess:oHtml:ValByName("it.ipi")		, Transform( 0.00,'@E 99,999.99' ))
			        AAdd( oProcess:oHtml:ValByName("it.dia")		, StrZero(Day(SC4->C4_DatPrf),2))
			        AAdd( oProcess:oHtml:ValByName("it.mes")		, Padl( AllTrim( Str( Month(SC4->C4_DatPrf) ) ),2,"0"))
		  	        AAdd( oProcess:oHtml:ValByName("it.ano")		, Right(Str(Year(SC4->C4_DatPrf)),2))
				Else
					For nI := 1 To Len(oItens)
						AADD( oProcess:oHtml:ValByName(Eval(&("{||"+(oItens[nI]:aKeys[1])+"}"))), Eval(&("{||"+(oItens[nI]:aValues[1])+"}")))
					Next
					cUsuario := Eval(&("{||"+(oMail[2]:aValues[1])+"}"))
				EndIf
				
				dbSelectArea("SC4") 
				
				RecLock("SC4",.F.)
					SC4->C4_WFSENT  := .T.
				MsUnlock()
				
		    	dbSkip()
			EndDo
			
			If !lCustom
				oProcess:oHtml:ValByName( "Pagamento", aCond )
				oProcess:oHtml:ValByName( "Frete"    , aFrete )
				oProcess:oHtml:ValByName( "subtot"   , TRANSFORM( 0 ,'@E 999,999.99' ) )
				oProcess:oHtml:ValByName( "vldesc"   , TRANSFORM( 0 ,'@E 999,999.99' ) )
				oProcess:oHtml:ValByName( "aliipi"   , TRANSFORM( 0 ,'@E 999,999.99' ) )
				oProcess:oHtml:ValByName( "valfre"   , TRANSFORM( 0 ,'@E 999,999.99' ) )
				oProcess:oHtml:ValByName( "totped"   , TRANSFORM( 0 ,'@E 999,999.99' ) )
			Else
		    	For nI := 1 To Len(oTot)
		    		oProcess:oHtml:ValByName(Eval(&("{||"+(oTot[nI]:aKeys[1])+"}")), Eval(&("{||"+(oTot[nI]:aValues[1])+"}")))
		    	Next
			EndIf
			
			oProcess:cSubject := cAssunto
			oProcess:cTo 	  := "cotacao"
			oProcess:bReturn  := "WF00008('"+cCodigo+"',1)"
			oProcess:bTimeOut := {{"WF00008('"+cCodigo+"',2)", nDias, nHoras, nMinutos}}
			cMailID 		  := oProcess:Start()
			cHtmlModelo 	  := "\workflow\html\wflink.htm"
			
			oProcess:NewTask(cAssunto, cHtmlModelo)
			conout("(INICIO|WFLINK)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
			
			oProcess:cSubject := cAssunto
			oProcess:cTo 	  := AllTrim(SA1->A1_Email) //cDestino
			oProcess:ohtml:ValByName("usuario", cUsuario)
		
			If WFGetMV( "MV_WFWEBEX", .F. )
				oProcess:ohtml:ValByName("proc_link","http://"+cSrvHttp+":"+cPortHttp+"/wf/w_wfhttpret.apw?ProcID=cotacao/" + cMailID + ".htm")
			Else
				oProcess:ohtml:ValByName("proc_link","http://"+cSrvHttp+":"+cPortHttp+"/http/messenger/emp"+cEmpAnt+"/cotacao/" + cMailID + ".htm")
			EndIf
			
			oProcess:Start()

		EndDo
					      	
	EndDo

	CATCH TO oErr
		If IsUserError(oErr)
			ConOut(oErr:Description)
		Else
			ConOut(oErr:ErrorStack)
		EndIf
	ENDTRY

EndIf

dbSelectArea(cAlias)
RetIndex(cAlias)
FErase(cArqIndex+OrdBagExt())

dbSelectArea(cAlias)
For nxI := 1 To Len(aRecno)
	dbGoTo(aRecno[nxI])
	RecLock(cAlias,.F.)
	MsUnLock()
Next

Return



Function WF00008A(cCodigo,nProc,oProcess)
**********************************************************
* RETORNO e TIMEOUT da Liberação de Pedidos de Compra
* 
****

Local nxI, nTamanho
Local lCustom   := GetMV("MV_WFCSTM")
Local oLayout
Local oCampos
Local oErr
Local aDados    := {}
Local nI        := 0
Local aEditaveis:= {"C4_CONTATO",; //Array contendo os campos que podem ser editados pela rotina de cotação 
					"C4_COND",;    //para evitar má configuração do layout que pode causar inconsistencia nos dados da tabela
					"C4_PRECO",;
					"C4_TOTAL",;
					"C4_CODCAT",;
					"C4_PRAZO",;
					"C4_OBS",;
					"C4_BASEIPI",;
					"C4_ALIIPI",;
					"C4_VALIPI",;
					"C4_BASEICM",;
					"C4_PICM",;
					"C4_VALICM",;
					"C4_TPFRETE",;
					"C4_VALFRE",;
					"C4_DESC"}

WFPrepEnv( "", "01", "WF00008A", {"SC4"} )

ChkFile("SC4")

If nProc == 1                        

	TRY

	If lCustom
		oLayout := SmJsonLayout("cotacao", "wf", .F.)[1]
		oCampos := oLayout[#"RetHTML"][#"Campos"]
	EndIf
	
	nTamanho := Len(oProcess:oHtml:RetByName("it.item"))

	dbSelectArea("SC4")
	dbSetOrder(1)
      
	For nxI := 1 To nTamanho         

		dbSeek(xFilial("SC4")+oProcess:oHtml:RetByName("C4_NUMCOT")+;
						      oProcess:oHtml:RetByName("C4_FORNECE")+;
						      oProcess:oHtml:RetByName("it.item")[nXi])
		If SC4->(!Eof())

		   If SC4->C4_Preco == 0 .And. Empty(SC4->C4_NumPed) .And. SC4->C4_Valida >= dDataBase()

				If !lCustom

					RecLock("SC4",.F.)

					SC4->C4_PRECO  := fVirgPont(oProcess:oHtml:RetByName("it.preco")[nXi])
					SC4->C4_TOTAL  := fVirgPont(oProcess:oHtml:RetByName("it.valor")[nXi])              
					SC4->C4_BASEIPI:= fVirgPont(oProcess:oHtml:RetByName("it.valor")[nXi])
					SC4->C4_ALIIPI := fVirgPont(oProcess:oHtml:RetByName("it.ipi"  )[nXi])   	
					SC4->C4_VALIPI := fVirgPont(oProcess:oHtml:RetByName("it.valor")[nXi]) * ( fVirgPont(oProcess:oHtml:RetByName("it.ipi"  )[nXi])/100 )

					SC4->C4_PRAZO  := fVirgPont(oProcess:oHtml:RetByName("it.prazo")[nXi])

					SC4->C4_COND   := Substr(oProcess:oHtml:RetByName("pagamento"),1,3)
					SC4->C4_TPFRETE:= Substr(oProcess:oHtml:RetByName("Frete"),1,1)
					SC4->C4_OBS 	  := AllTrim(SC4->C4_OBS)+" "+AllTrim(oProcess:oHtml:RetByName("C4_OBS"))			   

					iif( oProcess:oHtml:RetByName("Frete") = "FOB", ;
						SC4->C4_VALFRE := 0, ;
						SC4->C4_VALFRE := fVirgPont(oProcess:oHtml:RetByName("it.quant")[nXi]) * ;
										fVirgPont(oProcess:oHtml:RetByName("it.preco")[nXi]) / ;
										fVirgPont(oProcess:oHtml:RetByName("totped") ) *         ;
										fVirgPont(oProcess:oHtml:RetByName("valfre") ) )

					iif( fVirgPont(oProcess:oHtml:RetByName("vldesc")) == 0 ,;
						SC4->C4_VLDESC := 0, ;
						SC4->C4_VLDESC := fVirgPont(oProcess:oHtml:RetByName("it.quant")[nXi]) * ;
										fVirgPont(oProcess:oHtml:RetByName("it.preco")[nXi]) / ;
										fVirgPont(oProcess:oHtml:RetByName("totped") ) * ;
										fVirgPont(oProcess:oHtml:RetByName("vldesc") ) )			   			   

					MsUnlock()
				Else

					RecLock("SC4",.F.)

					For nI := 1 to len(oCampos)
						If !empty(oCampos[nI][2]) .And. aScan(aEditaveis, oCampos[nI][1]) > 0
							SC4->(&(oCampos[nI][1])) := Eval(&("{||"+(oCampos[nI][2])+"}"))
						EndIf
					Next nI

					MsUnlock()

				EndIf
			Else

				conout("Cotacao: "+AllTrim(oProcess:oHtml:RetByName("C4_NUMCOT"))+" já atualizada/vencida")				
			EndIf		   
		Else
			conout("(RETORNO|WF00008A)Processo: " + oProcess:fProcessID + " - Task: " + oProcess:fTaskID )
			conout("Cotacao: "+AllTrim(oProcess:oHtml:RetByName("C4_NUMCOT"))+" nao encontrado na base." )
		EndIf
	Next

	CATCH TO oErr
		If IsUserError(oErr)
			ConOut(oErr:Description)
		Else
			ConOut(oErr:ErrorStack)
		EndIf
	ENDTRY

Else
	conout("(RETORNO|WF00008A|TIMEOUT)" )
EndIf

Return



Function WF99999(cCodigo)
**********************************************************
* Atualização de repositório automática
*
*"tpt"			// Nome do diretorio no FTP para templates
*"consultas"	// Nome do diretorio no FTP para consultas
*"planilhas" // Nome do diretorio no FTP para planilhas
*"bin" 		// Nome do diretorio no FTP para binario
*"rpo" 		// Nome do diretorio no FTP para RPO
****

Local aDir 			:= {}
Local nxI, nxJ, cArquBack, lFtp
Local cEndFtp	 	:= GetMv("MV_ENDUPD")
Local cUserFtp	 	:= GetMv("MV_USUUPD")
Local cPassFtp	 	:= GetMv("MV_PSWUPD")
Local cRpoDB		:= Iif(AllTrim(Upper(GetSmlString("LocalFiles",""))) == "CTREE","ttcp101.rpo","tttp101.rpo")
Local aDirFTP		:= {	{"/First/FirstUpdate/cnab",PATH_CNAB},;
								{"/First/FirstUpdate/samples/templates/ctree",PATH_TPT_CTREE},;
								{"/First/FirstUpdate/samples/templates/topconnect",PATH_TPT_TOP},;
								{"/First/FirstUpdate/samples/consultas",PATH_CONSULTA},;
								{"/First/FirstUpdate/samples/documents/excel",PATH_EXCEL},;
								{"/First/FirstUpdate/samples/documents/word",PATH_WORD},;
								{"/First/FirstUpdate/bin",PATH_BIN},;
								{"/First/FirstUpdate/rpo",PATH_RPO},; 
								{"/First/FirstUpdate/system",PATH_START},;
								{"/First/FirstUpdate/workflow/html",PATH_HTML_WF}}
								

WFConOut(FConOut(ProcName(),cCodigo,.T.))

FTPDisconnect() //se houver sessão no ftp será deslogado
VerificaServRpo() //Verifica se houve alguma atualização de RPO e altera o .INI do produto.

If FTPConnect(cEndFtp,  21, cUserFtp, cPassFtp)
   
	For nxI := 1 To Len(aDirFTP)
	   If FTPDirChange("/") .And. FTPDirChange(aDirFTP[nxI,1]) //seleciona qual pasta no ftp esta o update
			aDir := FTPDirectory ('*.*')  //pega todos os arquivos da pasta do ftp e joga no array

			MakeDir(aDirFTP[nxI,2])  // Cria diretório destino caso ele não exista
         
         	WFConOut("Verificando pasta: "+aDirFTP[nxI,2])
 
			For nxJ := 1 To Len(aDir)
            
	            If !("/rpo" $ aDirFTP[nxI,1])
	               
	               ConOut("Atualizando Arquivo: "+aDir[nxJ][1])
	
					cArquBack := aDirFTP[nxI,2]+Left(aDir[nxJ][1],At(".",aDir[nxJ][1]))+"bkp"
					lFtp := .T.
					
					If File(aDirFTP[nxI,2]+aDir[nxJ][1])
						FErase(cArquBack)
						If FRename(aDirFTP[nxI,2]+aDir[nxJ][1],cArquBack) <> 0
							ConOut("Rotina "+ProcName()+". Nao foi possivel renomear "+aDirFTP[nxI,2]+aDir[nxJ][1]+" para "+cArquBack)
							lFtp := .F.
						EndIf
					EndIf
	
			   		If lFtp .And. !FTPDownload(aDirFTP[nxI,2]+aDir[nxJ][1], lower(aDir[nxJ][1]))
						ConOut("Rotina "+ProcName()+". Nao foi possivel baixar o arquivo "+aDirFTP[nxI,2]+aDir[nxJ][1]+" em "+aDirFTP[nxI,2])
			   		EndIf
	            Else
	               If cRpoDB == lower(aDir[nxJ][1])
				   		If !FTPDownload(aDirFTP[nxI,2]+aDir[nxJ][1], lower(aDir[nxJ][1]))
							ConOut("Rotina "+ProcName()+". Nao foi possivel baixar o arquivo "+aDirFTP[nxI,2]+aDir[nxJ][1]+" em "+aDirFTP[nxI,2])
						Else
			   				ConOut("Atualizando Arquivo: "+aDir[nxJ][1])
							ReadAtuFil(aDir[nxJ][3],cRpoDB)
				   		EndIf
					EndIf
	            EndIf

			Next	  
		Else	
			ConOut("Rotina "+ProcName()+". Nao foi possivel acessar a pasta do FTP: "+aDirFTP[nxI,1])
		EndIf	
	Next
	 	 
	FTPDisconnect()
Else
	ConOut("Rotina "+ProcName()+". Nao Conectou ao FTP: "+cEndFtp)
EndIf

WFConOut(FConOut(ProcName(),cCodigo,.F.))

Return



Function ReadAtuFil(dDataNewRpo, cTipoBase)
**********************************************************
* Lê e atualiza o .INI com os dados do repositório baixado
*
****

Local nxI
Local aRpoCliDet 	:= Directory(PATH_RAIZ +"\"+ "*.*")
Local dDataSysRpo   := CToD("")
Local cArquOrig  	:= PATH_RPO+cTipoBase
Local cArquDest		:= PATH_RAIZ+"\"+Left(cTipoBase,at(".",cTipoBase)-2) + "2" + ".rpo"

For nxI := 1 to len(aRpoCliDet)
  	If(lower(aRpoCliDet[nxI][1]) == cTipoBase)
  		dDataSysRpo := aRpoCliDet[nxI][3]
  	EndIF	
Next
 
If (dDataNewRpo >= dDataSysRpo)
 	If __CopyFile(cArquOrig,cArquDest)
	 	WriteCompInfo("RpoVersion"  ,"102") 
	 	WritePPros(WFGetEnv(),"RpoVersion","102",GetSrvIni())
	Else
		ConOut("Rotina "+ProcName()+". Não foi possivel copiar "+cArquOrig+" para "+cArquDest)
	EndIf 	
EndIf

Return


Function VerificaServRpo()
**********************************************************
* Verifica e renomeia o RPO se possível
*
****

Local cRpoVersion := GetPvProfString(WFGetEnv(),"RpoVersion","",GetSrvIni())
Local cDirRpo 	  := PATH_RAIZ+"\"
Local cNovNom 	  := ""
Local nX          := 0
Local aDirRpo 	  := Directory(cDirRpo+ "*.*")

If cRpoVersion == "102"
	For nX := 1 to len(aDirRpo)
		If substr(aDirRpo[nX][1], 5, 3) == "102"
			cNovNom	:= substr(aDirRpo[nX][1], 1, 4) + "101.rpo"
			If !File(cDirRpo + cNovNom) .Or. (FErase(cDirRpo + cNovNom) == 0)
				If __CopyFile(cDirRpo + aDirRpo[nX][1], cDirRpo + cNovNom)
					WriteCompInfo("RpoVersion"  ,"101")// 
					WritePPros(WFGetEnv(),"RpoVersion","101",GetSrvIni())
				Else
					ConOut("Rotina "+ProcName()+". Não foi possivel copiar "+cDirRpo + aDirRpo[nX][1]+" para "+cDirRpo + cNovNom)
				EndIf	
			Else
				ConOut("Rotina "+ProcName()+". Não foi possível renomear o arquivo: "+cDirRpo + aDirRpo[nX][1])
			EndIf
		EndIf
	Next

Else

	For nX := 1 to len(aDirRpo)
		If substr(aDirRpo[nX][1], 5, 3) == "102"
			FErase(cDirRpo + aDirRpo[nX][1])
		EndIf
	Next	    

EndIf

Return



Function FRetArray(cAlias,cTitulo,cFiltro,cIndex,aArrayCab,cArrayItem,cVarValor,cVarQuebra,cCondQuebra)
**********************************************************
* Retorna o array para impressão
*
****

Local aRetArray 	:= {}
Local cArqIndex 	:= CriaTrab(,.F.)
Local nTotDia 		:= 0, nTotPeriodo := 0
Local cColorTot 	:= "#BCBCBC"

dbSelectArea(cAlias)
IndRegua(cAlias,cArqIndex,cIndex,,cFiltro,,.F.)
nIndex      := RetIndex(cAlias)
#IFNDEF TOP
	dbSetIndex(cArqIndex+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()

aadd(aRetArray,aArrayCab)

While !Eof()
	xVarQuebra := &(cVarQuebra)
	nTotDia   := 0
	While &(cCondQuebra)

      aadd(aRetArray,&(cArrayItem))
	
		nTotDia += &(cVarValor)
		dbSelectArea(cAlias)
		dbSkip()
	EndDo
	aadd(aRetArray,{{"Total do dia "+DToC(xVarQuebra),{cColorTot,"","","1","verdana",.T.}},;
						 {"",{cColorTot,"","","1","verdana",.T.}},;
						 {"",{cColorTot,"","","1","verdana",.T.}},;
						 {"",{cColorTot,"","","1","verdana",.T.}},;
						 {"",{cColorTot,"","","1","verdana",.T.}},;
						 {TransForm(nTotDia,"@E 999,999,999.99"),{cColorTot,"","right","1","verdana",.T.}}})
	nTotPeriodo += nTotDia
EndDo

aadd(aRetArray,{{"Total do Período ",{cColorTot,"#cc0000","","1","verdana",.T.}},;
					 {"",{cColorTot,"#cc0000","","1","verdana",.T.}},;
					 {"",{cColorTot,"#cc0000","","1","verdana",.T.}},;
					 {"",{cColorTot,"#cc0000","","1","verdana",.T.}},;
					 {"",{cColorTot,"#cc0000","","1","verdana",.T.}},;
					 {TransForm(nTotPeriodo,"@E 999,999,999.99"),{cColorTot,"#cc0000","right","1","verdana",.T.}}})

dbSelectArea(cAlias)
RetIndex(cAlias)
FErase(cArqIndex+OrdBagExt())

Return(aRetArray)



Function MontHtmlRelat(aTitulo, aVals, nRelatLarg,lBorda)
*******************************************************************************
* Monta o Html para Envio por e-mail
*
****

Local cHtml 	:= ""
Local dData 	:= substr(dtoc(date()), 4, 2) + "/" + substr(dtoc(date()), 1, 2) + "/" + substr(dtoc(date()), 7, 4)
Local nTamArr 	:= Len(aVals[1])
Local aAux 		:= array(nTamArr)
Local nTest 	:= 1 
Local nX 		:= 1
Local nI 		:= 1
Local nJ 		:= 1
Local	cHexCor 	:= "#FFFFFF" 

Default lBorda := 0

/*
MONTA CABECALHO DO RELATORIO
*/
cHtml += "<html>"
cHtml +=	"<table width='" + alltrim(transform(nRelatLarg, "@E 9999")) + "' border='0' cellpadding='0' cellspacing='0'>"
cHtml += "<tr>"
cHtml += "<td align='left' width='83'>"
cHtml +=	"<a href='www.totvs.com.br'>"
cHtml += "<img border='0' src='ftp://webshare.rm.com.br/First/img/logototvs.jpg'>"
cHtml += "</a>"
cHtml += "</td>"
//cHtml += "<td align='center' width='" + alltrim(transform(nRelatLarg - 83 - 104, "@E 9999")) + "'>"
cHtml += "<td width='600' style='text-align:right;'>"
//chtml +=	"<font face='"+FRetValHtml(1,1,{},aTitulo[2],TIPO_FONTE)+"' color='"+FRetValHtml(1,1,{},aTitulo[2],COR_FONTE)+"' size='"+FRetValHtml(1,1,{},aTitulo[2],TAMANHO_FONTE)+"'> "
chtml += 	"<big><big><font color='#ff0000' face='Arial' size='3'><big><big><strong>"
cHtml += aTitulo[1] // NOME DO RELATORIO
//cHtml += "</font>"
cHtml += 	"</strong></big></big></font></big></big>"
cHtml += "</td>"  
/*cHtml += "<td align='right' width='104'>"
cHtml +=	"<img alt='' src='ftp://webshare.rm.com.br/First/img/first1.jpg'>"
cHtml += "</td>"   */
cHtml +=	"</tr>"
/*
MONTA CORPO DO RELATORIO
*/ 
cHtml += "<tr>"
cHtml += "<td colspan='" + alltrim(transform(nTamArr, "@E 999")) + "'><br>"  
//cHtml += "<table border='"+IIf(lBorda,"1","0")+"' width='" + alltrim(transform(nRelatLarg, "@E 9999")) + "' cellpadding='0' cellspacing='0'>"
cHtml += "<table style='background-color: rgb(255, 255, 255); width: 100%;' bordercolordark='#4273ff' bordercolorlight='#4273ff' border='3' bordercolor='#4273ff'>"
cHtml += "<tr>" 
cHtml += "<td>"  
cHtml += "<br>" 
cHtml += "</td>" 
cHtml += "</tr>"     

For nX := 1 To Len(aVals)              

	cHtml += "<tr bgcolor='" + cHexCor + "'>"
	
	For nI := 1 To nTamArr
	     
	   If nX == 1 
			If nTest == 1
	    		For nJ := 1 to nTamArr
					cHtml += "<td bgcolor='#4273FF' width='" + alltrim(transform((nRelatLarg * aVals[nX][nJ][3]) / 100, "@E 9999")) + "'>"
					cHtml += IIf(FRetValHtml(nX,nI,aVals,aVals[nX][nJ][2],NEGRITO_FONTE),"<strong>","")
				   	//chtml +=	"<font face='"+FRetValHtml(nX,nI,aVals,aVals[nX][nJ][2],TIPO_FONTE)+"' color='"+FRetValHtml(nX,nI,aVals,aVals[nX][nJ][2],COR_FONTE)+"' size='"+FRetValHtml(nX,nI,aVals,aVals[nX][nJ][2],TAMANHO_FONTE)+"'> "
					chtml +=	"<font face='Tahoma' size='1' color='#000000'><b>"
					cHtml += aVals[nX][nJ][1] 
					chtml +=	"</b></font>" 
					//chtml +=	"</small></b></font>" 
					cHtml += IIf(FRetValHtml(nX,nI,aVals,aVals[nX][nJ][2],NEGRITO_FONTE),"</strong>","")
					cHtml +=	"</td>" 
					aAux[nJ] := alltrim(transform((nRelatLarg * aVals[nX][nJ][3]) / 100, "@E 9999"))
				Next 
				nTest := 0
				cHtml += "</tr>"
			EndIf
		Else  
			If nTamArr <= Len(aVals[nX])
				If nI <= nTamArr 
    				cHtml += "<td align="+FRetValHtml(nX,nI,aVals,aVals[nX][nI][2],ALINHAMENTO)+" width='" + aAux[nI] + "' bgcolor='"+FRetValHtml(nX,nI,aVals,aVals[nX][nI][2],COR_TABELA)+"'>"
					cHtml += IIf(FRetValHtml(nX,nI,aVals,aVals[nX][nI][2],NEGRITO_FONTE),"<strong>","")
    				//cHtml += "<font face='"+FRetValHtml(nX,nI,aVals,aVals[nX][nI][2],TIPO_FONTE)+"' size='"+FRetValHtml(nX,nI,aVals,aVals[nX][nI][2],TAMANHO_FONTE)+"' color='"+FRetValHtml(nX,nI,aVals,aVals[nX][nI][2],COR_FONTE)+"' >"
    				cHtml += "<font style='font-family: Arial, Helvetica, sans-serif; font-size: 10px;'>"
     			EndIf
			Else
				If nI == 1 .and. Upper(aVals[nX][nI][1]) == "<BR>"
              	cHtml += "<tr><td></td></tr>"
              	Exit
    			Else	
    				cHtml += "<td width='" + aAux[nI] + "' bgcolor='"+FRetValHtml(nX,nI,aVals,aVals[nX][nI][2],COR_TABELA)+"'>"
    			EndIf  
			EndIf
			cHtml += aVals[nX][nI][1]
			cHtml +=	"</font>"
			cHtml += IIf(FRetValHtml(nX,nI,aVals,aVals[nX][nI][2],NEGRITO_FONTE),"</strong>","")
			cHtml +=	"</td>"
		EndIf
	Next
	cHtml += "</tr>"
Next 

cHtml += "</table>"
cHtml += "</td>"
cHtml += "</tr>"
cHtml += "<tr>"
cHtml += "<td colspan='" + alltrim(transform(nTamArr, "@E 99999")) + "'> 
cHtml += "<br><font face='verdana' size='1' > Emissao: " + dData + " Hora: " + time()+ "</font>"
cHtml +=	"</td>"
cHtml += "</tr>"
cHtml +=	"</table>"
cHtml +=	"</html>"

Return(cHtml)


Function FRetSXMField(cCodigo)
*******************************************************************************
* Retorna dados do SXM
*
****

Local aAreaAuxi := GetArea()

dbSelectArea("SXM")
dbSeek(xFilial("SXM")+cCodigo)

RestArea(aAreaAuxi)

Return({AllTrim(SXM->XM_NOME),AllTrim(SXM->XM_DESCR),SXM->XM_TIPO,AllTrim(SXM->XM_DESTINO),SXM->XM_ATIVO})



Function FRetValHtml(nX,nI,aVals,aParametros,nTipoDado)
*******************************************************************************
* Retorna o tipo de dados dos parametros das linhas do html
*
****

Local cRetorno
Local aDefault := {"#FFFFFF","#000000","left","3","verdana",.F.}

Do Case
	Case ValType(aParametros[nTipoDado]) == "C"
		cRetorno := IIf(!Empty(aParametros[nTipoDado]),aParametros[nTipoDado],aDefault[nTipoDado])
	Case ValType(aParametros[nTipoDado]) == "A"
		cRetorno := IIf(!Empty(aParametros[nTipoDado][nI]),aParametros[nTipoDado][nI],aDefault[nTipoDado])
	Case ValType(aParametros[nTipoDado]) == "L"
		cRetorno := aParametros[nTipoDado]
	OtherWise
		cRetorno := aDefault[nTipoDado]
EndCase

Return(cRetorno)


Function FConOut(cFuncao,cCodigo,lInicio)
**********************************************************
* Envia Mensagem para a console
*
****

Default lInicio := .T.

Return(IIf(lInicio,"Executando: ","Fim da execucao: ")+cFuncao+"/"+cCodigo+" - "+AllTrim(FRetSXMField(cCodigo)[F_SXM_DESCR]))


Function FSendMail(cUsersPara,cUsersCC,cSubject,cMensagem,cStrAttach,cRotina,cXM_Codigo)
*******************************************************************************
* Envia e-mail do Schedule
*
****

Local lResultConn
Local oMail     := TWFMail():New()
Local cMailBox  := AllTrim(GetMv("MV_WFMLBOX"))
Local oMailBox  := oMail:GetMailBox( cMailBox )
Local cServer   := oMailBox:cSmtpServer
Local cAccount  := oMailBox:cSmtpUser
Local cPassWord := oMailBox:cSmtpPswd
Local nSmtpPort := oMailBox:nSmtpPort
Local nTimeout  := oMailBox:nTimeOut
Local lUseSSL   := GetMv("MV_RELSSL")
Local lUseTLS   := GetMv("MV_RELTLS")
Local cRemetent := AllTrim(oMailBox:cSmtpUser)
Local oServer, oMessage

Default cSubject		:= "Executando: "+cRotina+"-"+DToC(Date())+"-"+Time()+"-"+cXM_Codigo
Default cMensagem	 	:= "Envio de mail do Schedule - First"
Default cStrAttach	:= ""

ConOut("Envio de e-mail. Rotina: "+cRotina+" Codigo: "+cXM_Codigo)
ConOut("Server: "+cServer)
ConOut("Conta:  "+cAccount)
ConOut("MailBox: "+cMailBox)


oServer := TMailManager():New()
   
oServer:SetUseSSL( lUseSSL )
oServer:SetUseTLS( lUseTLS )

nRet := oServer:Init( "", cServer, cAccount, cPassWord, , nSmtpPort )

If nRet <> 0
	cMsg :="Atencao... Falha na inicializacao " + oServer:GetErrorString( nRet )
	conout( cMsg )
EndIf

If nRet == 0
	nRet := oServer:SetSMTPTimeout( nTimeout )
	If nRet <> 0
		cMsg := "Atencao... Não foi possível configurar o timeout para: " + cValToChar( nTimeout )
	 	conout( cMsg )
	Endif
Endif
	   
// estabilish the connection with the SMTP server
If nRet == 0
	nRet := oServer:SMTPConnect()
	If nRet <> 0
		cMsg := "Atencao... Falha na conexão com servidor SMTP: " + oServer:GetErrorString( nRet )
		conout( cMsg )
	Endif
Endif
	
If nRet == 0
	nRet := oServer:SmtpAuth(  cAccount, cPassWord )
	if nRet <> 0
		cMsg := "Atencao... Falha na atenticacao no servidor SMTP: " + oServer:GetErrorString( nRet )
		conout( cMsg )
		oServer:SMTPDisconnect()
	Endif
Endif
   
If nRet == 0
	oMessage := TMailMessage():New()
	oMessage:Clear()
	   
	oMessage:cDate    := cValToChar( Date() )
	oMessage:cFrom    := cRemetent
	oMessage:cTo      := cUsersPara
	oMessage:cCC      := cUsersCC
	oMessage:cSubject := cSubject
	oMessage:cBody    := cMensagem

	If !Empty(cStrAttach)
		nRet := oMessage:AttachFile( cStrAttach )
		If xRet <> 0
			cMsg := "Atencao... Não foi possível anexar arquivo: " + cStrAttach
			conout( cMsg )
		Endif	   
	Endif	   
	
	If nRet == 0
		nRet := oMessage:Send( oServer )
		If nRet <> 0
			cMsg := "Atencao... Mensagem não foi enviada: " + oServer:GetErrorString( nRet )
		Else
			cMsg := "E-mail enviado com sucesso. Processo: "+cXM_Codigo
		Endif
		conout( cMsg )
		   
		nRet := oServer:SMTPDisconnect()
		if nRet <> 0
			cMsg := "Atencao... Não foi possivel disconectar do servidor SMTP: " + oServer:GetErrorString( nRet )
			conout( cMsg )
		Endif
	EndIf
EndIf

Return (nRet == 0)
	/*
CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResultnn

If !lResultConn
	GET MAIL ERROR cError
	ConOut("Atencao... Falha na Conexao " + cError)
	Return(.F.)
Endif

SEND MAIL FROM cRemetent TO cUsersPara CC cUsersCC SUBJECT cSubject BODY cMensagem ATTACHMENT cStrAttach RESULT lResultSend

If !lResultSend
	GET MAIL ERROR cError
	ConOut("Atencao... Falha no Envio do EMail " + cError)
	Return(.F.)
Else	
	ConOut("E-mail enviado com sucesso. Processo: "+cXM_Codigo)
Endif

DISCONNECT SMTP SERVER
*/

Function RetAcoesWF(nRet)
******************************************************
* Função que retorna os WFs configurados. UTILIZADO PELA LIB
* Esta função está aqui pois é a partir dela que podeão ser incluidas novas rotinas sem alterar a LIB
*
***

Local aAcoes := {}
Default nRet := 1

If nRet == 1
	Aadd(aAcoes,{"WF00001","Contas a Pagar de um período",.F.})
	Aadd(aAcoes,{"WF00002","Contas a Receber de um período",.F.})
	Aadd(aAcoes,{"WF00003","Fluxo de Caixa de um período",.F.})
	Aadd(aAcoes,{"WF00004","Pedidos de Venda",.F.})
	Aadd(aAcoes,{"WF00005","Liberação de Pedidos de Venda",.T.})
	Aadd(aAcoes,{"WF00006","Liberação de Contas a Pagar",.T.})
	Aadd(aAcoes,{"WF00007","Liberação de Pedidos de Compra",.T.})
	Aadd(aAcoes,{"WF00008","Cotação de Compras",.T.})
//	Aadd(aAcoes,{"WF00009","Ponto de Pedido",.T.})
//	Aadd(aAcoes,{"WF99998","BackUp Automático - TOTVS First",.T.})
	Aadd(aAcoes,{"WF99999","Update Automático - TOTVS First",.T.})
Else
	Aadd(aAcoes,"Contas a Pagar de um período")
	Aadd(aAcoes,"Contas a Receber de um período")
	Aadd(aAcoes,"Fluxo de Caixa de um período")
	Aadd(aAcoes,"Pedidos de Venda")
	Aadd(aAcoes,"Liberação de Pedidos de Venda")
	Aadd(aAcoes,"Liberação de Contas a Pagar")
	Aadd(aAcoes,"Liberação de Pedidos de Compra")
	Aadd(aAcoes,"Cotação de Compras")
//	Aadd(aAcoes,"Ponto de Pedido")
//	Aadd(aAcoes,"BackUp Automático - TOTVS First")
	Aadd(aAcoes,"Update Automático - TOTVS First")
EndIf

Return(aAcoes)


Function RetPerg(cRotina,cCodigo)
******************************************************
* Perguntas dos WFs configurados. Utilizada pela LIB
***

Local aPerg := {}
Local nxI, aMoedas

Do Case
	Case cRotina == "WF00001"
		Aadd(aPerg,{cCodigo,"01","Intervalo"						,"Intervalo"						,"Intervalo"						,"mv_ch1","N",01,0,1,"C","" ,"mv_par01","7 Dias","7 Dias","7 Dias","","","10 Dias","10 Dias","10 Dias","","","15 Dias","15 Dias","15 Dias","","","20 Dias","20 Dias","20 Dias","","","30 Dias","30 Dias","30 Dias","",""})
		Aadd(aPerg,{cCodigo,"02","Consid. Títulos Vencidos?"	,"Consid. Títulos Vencidos?"	,"Consid. Títulos Vencidos?"	,"mv_ch2","N",01,0,1,"C","" ,"mv_par02","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
		Aadd(aPerg,{cCodigo,"03","Pessoa de      ?"				,"De Proveedor      ?"			,"From Supplier      ?"			,"mv_ch3","C",06,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
		Aadd(aPerg,{cCodigo,"04","Pessoa ate     ?"				,"Hasta Proveedor   ?"			,"To Supplier        ?"			,"mv_ch4","C",06,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
		Aadd(aPerg,{cCodigo,"05","Consid. datas Abaixo?"		,"Consid. datas Abaixo?"		,"Consid. datas Abaixo?"		,"mv_ch5","N",01,0,1,"C","" ,"mv_par05","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
		Aadd(aPerg,{cCodigo,"06","Data de            ?"			,"De Fecha          ?"			,"From Date          ?"			,"mv_ch6","D",08,0,0,"G"," ","mv_par06"," "," "," ","'01/01/08'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
		Aadd(aPerg,{cCodigo,"07","Data ate           ?"			,"Hasta Fecha       ?"			,"To Date            ?"			,"mv_ch7","D",08,0,0,"G"," ","mv_par07"," "," "," ","'31/12/10'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

	Case cRotina == "WF00002"
		Aadd(aPerg,{cCodigo,"01","Intervalo"						,"Intervalo"						,"Intervalo"						,"mv_ch1","N",01,0,1,"C","" ,"mv_par01","7 Dias","7 Dias","7 Dias","","","10 Dias","10 Dias","10 Dias","","","15 Dias","15 Dias","15 Dias","","","20 Dias","20 Dias","20 Dias","","","30 Dias","30 Dias","30 Dias","",""})
		Aadd(aPerg,{cCodigo,"02","Consid. Títulos Vencidos?"	,"Consid. Títulos Vencidos?"	,"Consid. Títulos Vencidos?"	,"mv_ch2","N",01,0,1,"C","" ,"mv_par02","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
		Aadd(aPerg,{cCodigo,"03","Pessoa de      ?"				,"De Proveedor      ?"			,"From Supplier      ?"			,"mv_ch3","C",06,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
		Aadd(aPerg,{cCodigo,"04","Pessoa ate     ?"				,"Hasta Proveedor   ?"			,"To Supplier        ?"			,"mv_ch4","C",06,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
		Aadd(aPerg,{cCodigo,"05","Consid. datas Abaixo?"		,"Consid. datas Abaixo?"		,"Consid. datas Abaixo?"		,"mv_ch5","N",01,0,1,"C","" ,"mv_par05","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
		Aadd(aPerg,{cCodigo,"06","Data de            ?"			,"De Fecha          ?"			,"From Date          ?"			,"mv_ch6","D",08,0,0,"G"," ","mv_par06"," "," "," ","'01/01/08'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
		Aadd(aPerg,{cCodigo,"07","Data ate           ?"			,"Hasta Fecha       ?"			,"To Date            ?"			,"mv_ch7","D",08,0,0,"G"," ","mv_par07"," "," "," ","'31/12/10'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

	Case cRotina == "WF00003"
		Aadd(aPerg,{cCodigo,"01","Intervalo"						,"Intervalo"						,"Intervalo"						,"mv_ch1","N",01,0,1,"C","" ,"mv_par01","7 Dias","7 Dias","7 Dias","","","10 Dias","10 Dias","10 Dias","","","15 Dias","15 Dias","15 Dias","","","20 Dias","20 Dias","20 Dias","","","30 Dias","30 Dias","30 Dias","",""})
		Aadd(aPerg,{cCodigo,"02","Consid. Pedidos ?"				,"Consid. Pedidos ?"				,"Consid. Pedidos ?"				,"mv_ch2","N",01,0,1,"C","" ,"mv_par02","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
		Aadd(aPerg,{cCodigo,"03","Consid. Previsões ?"			,"Consid. previsõs ?"			,"Consid. previsões ?"			,"mv_ch3","N",01,0,1,"C","" ,"mv_par03","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
		Aadd(aPerg,{cCodigo,"04","Moeda ?"							,"Moeda ?"							,"Moeda ?"							,"mv_ch4","N",01,0,1,"C","" ,"mv_par04","Real","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
		Aadd(aPerg,{cCodigo,"05","Consid. datas Abaixo?"		,"Consid. datas Abaixo?"		,"Consid. datas Abaixo?"		,"mv_ch5","N",01,0,2,"C","" ,"mv_par05","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""})
		Aadd(aPerg,{cCodigo,"06","Data de            ?"			,"De Fecha          ?"			,"From Date          ?"			,"mv_ch6","D",08,0,0,"G"," ","mv_par06"," "," "," ","'01/01/08'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
		Aadd(aPerg,{cCodigo,"07","Data ate           ?"			,"Hasta Fecha       ?"			,"To Date            ?"			,"mv_ch7","D",08,0,0,"G"," ","mv_par07"," "," "," ","'31/12/10'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
		aMoedas := X6Moeda()
		nCol := 14
		For nxI := 1 To Len(aMoedas)
			aPerg[4][nCol] := aMoedas[nxI]
			nCol++
			aPerg[4][nCol] := aMoedas[nxI]
			nCol++
			aPerg[4][nCol] := aMoedas[nxI]
			nCol += 3
		Next
	Case cRotina == "WF00004"
		Aadd(aPerg,{cCodigo,"01","Pessoa de      ?"				,"De Proveedor      ?"			,"From Supplier      ?"			,"mv_ch1","C",06,0,0,"G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
		Aadd(aPerg,{cCodigo,"02","Pessoa ate     ?"				,"Hasta Proveedor   ?"			,"To Supplier        ?"			,"mv_ch2","C",06,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
		Aadd(aPerg,{cCodigo,"03","Vendedor de    ?"				,"De Proveedor      ?"			,"From Supplier      ?"			,"mv_ch3","C",06,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
		Aadd(aPerg,{cCodigo,"04","Vendedor de    ?"				,"De Proveedor      ?"			,"From Supplier      ?"			,"mv_ch4","C",06,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
		Aadd(aPerg,{cCodigo,"05","Consid. Pedidos ?"				,"Consid. Pedidos ?"				,"Consid. Pedidos ?"				,"mv_ch5","N",01,0,1,"C","" ,"mv_par05","Em Aberto","Em Aberto","Em Aberto","","","Todos","Todos","Todos","","","","","","","","","","","","","","","","",""})
EndCase

Return(aPerg)



Function WFGetEnv()

Local nC
Local aSched1, aSched2
Local cFile := "scheduler.wf", cPath, cSched, cEnv

cPath := AllTrim( GetSrvProfString( "StartPath","\" ) )
cPath += Iif( Right( cPath,1 ) == "\", "", "\" )
cFile := cPath + cFile

If File( cFile )
	If !Empty( cSched := AllTrim( WFLoadFile( cFile ) ) )
		cSched := StrTran( cSched, chr(13) + chr(10), "" )
		aSched1 := WFTokenChar( cSched, ";" )
		For nC := 1 to Len( aSched1 )
			If len( aSched2 := WFTokenChar( aSched1[nC], "," ) ) >= 3
				cEnv := Upper( alltrim( aSched2[3] ) )
			EndIf
		Next
	EndIf
EndIf
	
return cEnv


Static Function fVirgPont(cValor)
Return(Val(STRTRAN(cValor,",",".")))