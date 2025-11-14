#INCLUDE "sm2m030.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.CH"

//DANIEL

#DEFINE VALMERC	    	1	// Valor total do mercadoria
#DEFINE VALDESC	     	2	// Valor total do desconto
#DEFINE FRETE 			3	// Valor total do Frete
#DEFINE VALDESP	 	    4	// Valor total da despesa
#DEFINE TOTF1			5	// Total de Despesas Folder 1
#DEFINE TOTPED			6	// Total do Pedido
#DEFINE TOTF3			7	// Total utilizado no Folder 3
#DEFINE TOTTAX			8	// Total dos impostos incidente no total da NF
#DEFINE VALIRRF			9	// Valor IRRF
#DEFINE TOTIRRF			10	// Total abatendo IRRF
#DEFINE OUTDESP	 	    11	// Valor total da despesas não incidentes em impostos
#DEFINE SEGURO	 	    12	// Valor total do seguro

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2M030  ³ Autor ³ Edson Maricate        ³ Data ³ 22-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Pedidos de Compras                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2M030()
Local cPerg      := "M2M030"
PRIVATE aRelImp := MaFisRelImp("MT100",{"SC7","SC8"})

PRIVATE aRotina 	:={	{ STR0001,		"AxPesqui"	,1},; //"Pesquisar"
				 				{ STR0002,		"M2030Dlg"	,2},; //"Visualizar"
								{ STR0003,		"M2030Dlg"	,3},; //"Incluir"
					 			{ STR0004,		"M2030Dlg"	,4},; //"Alterar"
					 			{ STR0005,		"M2030Dlg"	,5},; //"Excluir"
			  		  			{ STR0032,	    "M2030Dlg"	,6},; //"Copiar"
					 			{ STR0030,		"M2030Imp"	,7},; //"Imprimir"
				  				{ STR0006,		"M2030Legen",6},; //"Legenda"
				  				{ STR0044,		"M2030Dlg"  ,9},; //"Liberar"
				  				{ STR0050,		"CsNotPed"  ,2}} //"NF de entrada"
If !Empty(GetMV("MV_ARQBALA"))
	aAdd(aRotina, {"Importar arq. balança", "ImpArqBala()", 3})
EndIf

SmImpIntegra()
SMPergunte(cPerg)

aadd(aRotina, {"Parâmetros","Pergunte('M2M030')",10})


mBrowse("SC7",STR0007,aRotina,,,,,M2030Legen()) //"Pedidos de Compras"

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2030Dlg³ Autor ³ Edson Maricate          ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusao/Alteracao/Visualizacao/Exclusao        ³±±
±±³          ³dos Pedidos de Compras.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2030Inc(ExpC1,ExpN1,ExpN2)	         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo								      ³±±
±±³			 ³ ExpN1 = Numero do registro 							      ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM2M030   										          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2030Dlg(cAlias,nReg,nOpc)

Local cAceLib
Local oDlg
Local nRecSC7

Local aUsuPeC   := {}
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aRecSC8	:= {}
Local oWnd		:= GetMainWnd()
Local lContinua	:= .T.
Local lOk		:= .F.
Local l030Visual:= .F.
Local l030Inclui:= .F.
Local l030Altera:= .F.
Local l030Deleta:= .F.
Local l030Copia := .F.
Local l030Libera:= .F.
Local aButtons	:= {}
Local bCampo 	 := {|n| FieldName(n) }
Local nPosNumSC := 0
Local nPosItmSC := 0
Local nPosQtdj  := 0
Local nValTot   := 0
Local nx,ny
//FELIPE
Local aGrupo  := {}
Local cGrpPeC := ""
Local cChaveSDE  := ""
Local nPItemNF   := 0
Local nObs		 := 0
Local aPswRet    := PswRet()

//Se está com novo patch de lib
If FindFunction("FWPoliceLoad")
	aPswRet    := aPswRet[2]
EndIf
cAceLib   := If (Len(aPswRet) >= 5, Substr(aPswRet[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",6,7),1),"N")

PRIVATE aHeadSWN := CriaAhead("SWN","WN_DOC/WN_ITEM/WN_SERIE/WN_PESSOA/WN_TIPODOC")
PRIVATE oGetDados
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}

//DANIEL
PRIVATE bDoRefresh
PRIVATE bFolderRefresh
PRIVATE bGDRefresh
PRIVATE bRefresh
PRIVATE bListRefresh
PRIVATE aColsSWN := {}
PRIVATE a030Var	:= {}
//DANIEL
//If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	aObj := Array(12)
	a030Var	:= {0,0,0,0,0,0,0,0,0,0,0,0}   
	bFolderRefresh	:= {|| (A230FRefresh(aObj))}				// Efetua o Refresh do Folder
	bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }		// Efetua o Refresh da GetDados
	bRefresh		:= {|| (A230Refresh(@a030Var)),(Eval(bFolderRefresh))/*,Eval(bDoRefresh)*/}	//Efetua o Refresh da NF
	bListRefresh	:= {|| (MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh
/*ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST"
	aObj := Array(10)
	a030Var	:= {0,0,0,0,0,0,0,0,0}
	bFolderRefresh	:= {|| (A230FRefresh(aObj))}				// Efetua o Refresh do Folder
	bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }		// Efetua o Refresh da GetDados*/
//	bRefresh		:= {|| (A230Refresh(@a030Var)),(Eval(bFolderRefresh))/*,Eval(bDoRefresh)*/}	//Efetua o Refresh da NF
/*	bListRefresh	:= {|| (MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh		
EndIf            */

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case aRotina[nOpc][3] == 2
		l030Visual := .T.
		
		aadd( aButtons ,{ "ORDEM" ,{|| M2M030TRK( oGetDados:aCols, oGetDados:aHeader ) } ,STR0037, STR0038 }) //"System tracker" ## "Tracker"
		
	Case aRotina[nOpc][3] == 3
		l030Inclui	:= .T.
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			Aadd( aButtons ,{ "CARGA"  ,{|| If(M2M030RaOk(oMsmGet,l030Visual),M2M030Rate(oGetDados,l030Visual,nOpc),) } ,STR0039,STR0040 }) //"Incluir rateio por item" ## "Rateio"
		EndIf			
		Aadd( aButtons ,{ "POSCLI" ,{|| If(oMsmGet:ChkRequired(),ConPessoa(oGetDados,"E","SC7"),) } ,"Consulta dados do Fornecedor" ,"Pessoa" }) //"Consulta dados do Fornecedor" ## "Pessoa"
	Case aRotina[nOpc][3] == 4
		l030Altera	:= .T.
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			Aadd( aButtons ,{ "CARGA"  ,{|| If(M2M030RaOk(oMsmGet,l030Visual),M2M030Rate(oGetDados,l030Visual,nOpc),) } ,STR0039,STR0040 }) //"Incluir rateio por item" ## "Rateio"
		EndIf
		Aadd( aButtons ,{ "POSCLI" ,{|| If(oMsmGet:ChkRequired(),ConPessoa(oGetDados,"E","SC7"),) } ,"Consulta dados do Fornecedor" ,"Pessoa" }) //"Consulta dados do Fornecedor" ## "Pessoa"
	Case aRotina[nOpc][3] == 5
		l030Deleta	:= .T.
		l030Visual	:= .T.
	Case aRotina[nOpc][3] == 6
		l030Inclui	:= .T.
		l030Copia   := .T.
		Aadd( aButtons ,{ "CARGA"  ,{|| If(M2M030RaOk(oMsmGet,l030Visual),M2M030Rate(oGetDados,l030Visual,nOpc),) } ,STR0039,STR0040 }) //"Incluir rateio por item" ## "Rateio"
		nOpc := 3//Simula inclusao
	Case aRotina[nOpc][3] == 9
		l030Visual := .T.	
		l030Libera := .T.			
EndCase

//PEDIDO CONCLUIDO
If  SC7->C7_STATUS == "3" .And. l030Altera
	HELP(2,"PEDIDOATENDIDO",STR0057,STR0058)//"Este pedido de compra já foi atendido e não poderá ser alterado."
	lContinua:=.F.
EndIf

//Retorna:
//[1] - Limite Unitário
//[2] - Limite Mensal
//[3] - Valor de PC no mês	
If GetMv("MV_LIMCOM") == "S"
	aUsuPeC := LimUsuPc()
	nValTot += SC7->C7_VALBRUT
EndIf

If !IsAdmin(cUsuario()) .And. Len(aUsuPeC) > 0 .And. aUsuPeC [1][1] == 0

	aGrupo   := PswRet()
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		aGrupo    := aGrupo[1]
	EndIf
	cGrpPeC  := Iif(Len(aGrupo)>5,aGrupo[6][6],"")
	
	If !Empty(cGrpPeC)
		//Limite Diário
		aUsuPeC [1][1]:= Val(SubStr(cGrpPeC,1,At("|",cGrpPeC)-1))
		//Limite Mensal
		cGrpPeC := SubStr(cGrpPeC,At("|",cGrpPeC)+1,Len(cGrpPeC))
		aUsuPeC [1][2] := Val(SubStr(cGrpPeC,1,At("|",cGrpPeC)-1))
	EndIf
EndIf

Aadd( aButtons ,{ "PEDIDO2"  ,{|| M2M040DI(oGetDados,l030Visual,nOpc,"SC7") } ,STR0053 ,STR0054 }) //"Incluir DI" ## "DI" 
If l030Deleta .And. SC7->C7_STATUS $ "2|3"
	HELP(2,"NAODELPC",STR0020,STR0021) //"Este pedido de compras nao podera ser excluido pois ja foi parcialmente ou totalmente atendido."###"Verifique o pedido selecionado."
	lContinua := .F.
EndIf

If l030Libera
	If SC7->C7_STATUS <> "4"
		HELP(2,"VALIDA",STR0045,STR0021) //"Liberação permitida somente para Pedidos Bloqueados."###"Verifique o pedido selecionado."
		lContinua:=.F.
	EndIf
	If !IsAdmin(cUsuario()) .And. lContinua .And. cAceLib == "N"
		HELP(2,"SEMACESSO",STR0046,STR0047) //"Usuário sem permissão para Liberar Pedido de Compra."###"Contacte o Administrador do Sistema."
		lContinua:=.F.
	EndIf
	If  !IsAdmin(cUsuario()) .And. Len(aUsuPeC) > 0 .And. (aUsuPeC[1][3] > aUsuPeC[1][2] .Or. nValTot > aUsuPeC[1][1] )
		HELP(2,"SEMLIMITE",STR0055,STR0056)//"Total do Pedido maior que o limite."###"Contate o Admistrador do Sistema."
		lContinua:=.F.
	EndIf
EndIf

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize(,.F.,460)
	aObjects := {}
	//              {    , ALT,   ,    }
	AAdd( aObjects, { 120, 95, .T., .F.} ) // alterado dimensão do cabeçalho - por Daniel Matos - 12/05/2008	
	AAdd( aObjects, { 090, 93, .T., .T. } )
	AAdd( aObjects, { 000, 75, .T., .F. } )
	
	aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj	:= MsObjSize( aInfo, aObjects )
	
	//DANIEL	
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],310,;
		{{5,70,160,205,295},;
		{6,34,200,215},;
		{6,34,80,113,160,175},;
		{6,34,245,268,260},;
		{11,50,150,190},;
		{273,130,190,293,205}})
			
	DEFINE MSDIALOG oDlg TITLE STR0007 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Pedidos de Compras"
	
	oDlg:lMaximized := .F.
		
	If l030Copia		
		oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SC7",9)
	Else
		oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SC7",nOpc)
	EndIf		
	oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SC8",nOpc,,,"M2M030LinOK","M2M030TudoOK","+C8_ITEM",,,,,,,"M2M030DelOk")
	//Daniel
	oGetDados:oBrowse:bGotFocus	:= {||A230CabOk(oMsmGet,l030Visual,l030Copia) }
	oGetDados:cFieldOK := "A230VldFld()"
		
	//daniel
	oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],{"Totais","Descontos/Frete/Despesas","Impostos"},{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1],)  //"Totais"###"Descontos/Frete/Despesas"###"Impostos"###"Titulos a Receber"
	For nX := 1 to Len(oFolder:aDialogs)
		DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder dos Totalizadores                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[1]:oFont := oDlg:oFont
	@ 06,aPosGet[1,1] SAY "Mercadorias" Of oFolder:aDialogs[1] PIXEL SIZE 61 ,9  //"Valor das Mercadorias"
	@ 05,aPosGet[1,2] MSGET aObj[1] VAR a030Var[VALMERC] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 06,aPosGet[1,3] SAY "Despesas (+)" Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Despesas (+)"
	@ 05,aPosGet[1,4] MSGET aObj[4] VAR a030Var[TOTF1]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9
	@ 20,aPosGet[1,1] SAY "Frete (+)" Of oFolder:aDialogs[1] PIXEL SIZE 45 ,9  //"Valor do Frete (+)"
	@ 19,aPosGet[1,2] MSGET aObj[3] VAR a030Var[FRETE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 20,aPosGet[1,3] SAY "Impostos (+)" Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Impostos (+)"
	@ 19,aPosGet[1,4] MSGET aObj[10] VAR a030Var[TOTTAX]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9
	@ 34,aPosGet[1,1] SAY "Descontos (-)" Of oFolder:aDialogs[1] PIXEL SIZE 49 ,9 //"Descontos (-)"
	@ 33,aPosGet[1,2] MSGET aObj[2] VAR a030Var[VALDESC]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
	@ 34,aPosGet[1,3] SAY "Descontado IRRF" Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Vlr. Descontado IRRF"
	@ 33,aPosGet[1,4] MSGET aObj[11] VAR a030Var[TOTIRRF]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9	
	@ 48,aPosGet[1,1] SAY "Seguro (+)" Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Vlr. Descontado IRRF"
	@ 47,aPosGet[1,2] MSGET aObj[12] VAR a030Var[SEGURO]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9				
	@ 48,aPosGet[1,3] SAY "Total do Pedido" Of oFolder:aDialogs[1] PIXEL SIZE 58 ,9 //"Total da Nota"
	@ 47,aPosGet[1,4] MSGET aObj[5] VAR a030Var[TOTPED]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9

	//@ 57,3 TO 60,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[1] PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder das Despesas acessorias e descontos                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[2]:oFont := oDlg:oFont
	@ 06,aPosGet[5,1] SAY "Descontos" Of oFolder:aDialogs[2] PIXEL SIZE 48 ,9 //"Valor do Desc."
	@ 05,aPosGet[5,2] MSGET aObj[6] VAR a030Var[VALDESC]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL When !l030Visual  VALID Positivo(a030Var[VALDESC]).And.A230VFold("NF_DESCONTO",a030Var[VALDESC],,oGetDados) SIZE 80,9
	@ 06,aPosGet[5,3] SAY "Frete" Of oFolder:aDialogs[2] PIXEL SIZE 35 ,9  //"Valor do Frete"
	@ 05,aPosGet[5,4] MSGET aObj[7] VAR a030Var[FRETE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l030Visual VALID Positivo(a030Var[FRETE]).And.A230VFold("NF_FRETE",a030Var[FRETE],,oGetDados) SIZE 80,9
	@ 20,aPosGet[5,1] SAY "Despesas não incidentes" Of oFolder:aDialogs[2] PIXEL SIZE 63 ,9 //"Despesas não incidentes"
	@ 19,aPosGet[5,2] MSGET aObj[8] VAR a030Var[OUTDESP] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l030Visual VALID Positivo(a030Var[OUTDESP]).And.A230VFold("NF_OUTDESP",a030Var[OUTDESP],,oGetDados) SIZE 80,9
	@ 20,aPosGet[5,3] SAY "Despesas" Of oFolder:aDialogs[2] PIXEL SIZE 42 ,9 //"Despesas"
	@ 19,aPosGet[5,4] MSGET aObj[8] VAR a030Var[VALDESP] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l030Visual VALID Positivo(a030Var[VALDESP]).And.A230VFold("NF_DESPESA",a030Var[VALDESP],,oGetDados) SIZE 80,9
	@ 33,aPosGet[5,1] SAY "Seguro" Of oFolder:aDialogs[2] PIXEL SIZE 42 ,9 //"Seguro"
	@ 32,aPosGet[5,2] MSGET aObj[8] VAR a030Var[SEGURO] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l030Visual VALID Positivo(a030Var[SEGURO]).And.A230VFold("NF_SEGURO",a030Var[SEGURO],,oGetDados) SIZE 80,9
	@ 51,aPosGet[6,2] SAY "Total (Frete + Despesas + Seguro)" Of oFolder:aDialogs[2] PIXEL SIZE 90 ,9 //"Total (Frete + Despesas + Seguro)"
	@ 49,aPosGet[6,3] MSGET a030Var[TOTF3] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN .F. SIZE 80,9	
	
	@ 43,3 TO 46,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[2] PIXEL
	
	aObj[9] := MaFisRodape(1,oFolder:aDialogs[3],,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l030Visual)
	Do Case
		Case l030Inclui .AND. !l030Copia
			ODLG:CCAPTION:= STR0007 + " - Incluir"
		Case l030Altera
			ODLG:CCAPTION:= STR0007+ " - Alterar"
		Case l030Copia
			ODLG:CCAPTION:= STR0007+ " - Cópia"
		Case l030Visual .AND. !l030Deleta
			ODLG:CCAPTION:= STR0007+ " - Visualizar"
		Case l030Deleta
			ODLG:CCAPTION:= STR0007+ " - Excluir"
	End Case							
	If !l030Inclui.Or.l030Copia
		If (l030Altera.Or.l030Deleta) .And. SoftLock("SC7")
			nRecSC7 := SC7->(RecNo())
		EndIf
	
		bCondic := { || !Eof() .And. SC8->C8_FILIAL == xFilial("SC8") .And. SC7->C7_NUMPED == SC8->C8_NUMPED }
		If l030Copia
			aDel(oGetDados:aCols,1)
			aSize(oGetDados:aCols,0)
            //CRIADO -> ODLG:CCAPTION:= STR0007+ " - Cópia"  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Preenche cabecalho                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			For nX := 1 TO M->(FCount())
				M->&(EVAL(bCampo,nx)) := SC7->&(EVAL(bCampo,nx))
			Next nx			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta vetor aCols para geracao de copia                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRecSC8	:= BuildAcols("SC8",1,SC7->C7_NUMPED,oGetDados:aHeader,bCondic,.F.)
        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Altera cabecalho                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			M->C7_NUMPED  := Criavar("SC7","C7_NUMPED")
			M->C7_EMISSAO := dDataBase
			M->C7_USUARIO := cUsuario()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Altera posicao dos campos na getdados    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosNumSC := aScan(oGetDados:aHeader,{|x| x[2] == "C8_NUMSC"})
			nPosItmSC := aScan(oGetDados:aHeader,{|x| x[2] == "C8_ITEMSC"})
			nPosQtdj  := aScan(oGetDados:aHeader,{|x| x[2] == "C8_QUJE"})
			nObs	  := aScan(oGetDados:aHeader,{|x| x[2] == "C8_OBS"})	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Altera itens de solicitacao/atendidos    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nX:=1 to Len(oGetDados:aCols)
				oGetDados:aCols[nX,nPosNumSC] := ""
				oGetDados:aCols[nX,nPosItmSC] := ""
				oGetDados:aCols[nX,nPosQtdj]  := 0
				If Alltrim((oGetDados:aCols[nX,nObs])) == "Solicitacao p/Ponto de Pedido"
					oGetDados:aCols[nX,nObs]	  := ""
				EndIf
			Next
			
			If Len(aColsSDE) == 0
				nPItemNF	   := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "C8_ITEM"} )
				DbSelectArea("SDE")
				SDE->(DbSetOrder(3))
				For nX := 1 to Len(oGetDados:aCols)
					cChaveSDE := xFilial("SDE")+SC7->C7_NUMPED+Space(3)+Space(Len(SDE->DE_SERIE))+SC7->C7_PESSOA+"1"+DToS(SC7->C7_EMISSAO)+oGetDados:aCols[nX][nPItemNF]+"SM2M030   "+Iif(Len(Alltrim(xFilial("SC7"))) == 4, cFilAnt, "")
					If SDE->(DbSeek(cChaveSDE))
						Aadd(aColsSDE,{oGetDados:aCols[nX][nPItemNF],CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,3)})
					EndIf
				Next
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta vetor aCols e trava os registros do SC8 na Alteracao/Exclusao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If l030libera == .T.
			 M->C7_NUMPED:=SC7->C7_NUMPED
			Endif
			
			aRecSC8	:= BuildAcols("SC8",1,SC7->C7_NUMPED,oGetDados:aHeader,bCondic,(l030Altera.Or.l030Deleta))		
		EndIf
		
		//daniel
		If !l030Inclui .Or. l030Copia
			If (l030Altera.Or.l030Deleta) .And. SoftLock("SC8")
				nRecSC8 := SC8->(RecNo())
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta vetor aCols e trava os registros do SD2 na Alteracao/Exclusao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A230CabOk(oMsmGet,l030Visual,l030Copia)
			For nx := 1 to Len(aRecSC8)
				SC8->(dbGoto(aRecSC8[nx]))
				MaFisIniLoad(nx)
				For ny := 1 To Len(aRelImp)
					If aRelImp[ny][1]=="SC8"
						MaFisLoad(aRelImp[ny][3],SC8->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
					EndIf
				Next ny
				MaFisEndLoad(nx,2)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Executa o Refresh nos valores de impostos.  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A230Refresh(@a030Var)
			Next
			//Verifica se existe DI e faz o calculo do imposto se necessário
			SmIniDI()
			//Carrega dados do rateio
			M2M030Rate(oGetDados,l030Visual,nOpc,.F.)
		EndIf			
	EndIf
	
	If !l030Visual
		aadd(aButtons,{"SOLICITA",{|| M2M030SC(oGetDados:aHeader,oGetDados:aCols,oGetDados:nAt) },STR0033 ,STR0036 }) //"Itens Solic. Compras..." ## "Sol./Item"
		aadd(aButtons,{"PEDIDO2",{|| Iif(oMsmGet:ChkRequired(),M2M030SCC(oGetDados:aHeader,oGetDados:aCols),) },STR0011,STR0031})//"Solicitações de Compras..." ## "Solicit."
	EndIf
	
	oMsmget:Refresh()

	ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{||lOk:=.T.,Iif(oMsmGet:ChkRequired().And.oGetDados:TudoOk() ,oDlg:End(),lOk := .F.)},{||oDlg:End()},,aButtons) ,oMsmget:oBox:Align := CONTROL_ALIGN_TOP ,oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT, oFOlder:Align := CONTROL_ALIGN_BOTTOM )
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zera o array com os itens do Pedido de Origem. Evita que as          ³
//³ alterações realizadas na cópia sejam replicadas no Pedido de Origem. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk .And. (l030Copia)
	aRecSC8	:= {}
EndIf
	
If lOk .And. (l030Inclui .Or. l030Deleta .Or. l030Altera)
	//DANIEL
	MaFisWrite(1)
	Begin Transaction
		M2M030Grv(nRecSC7,aRecSC8,l030Deleta,oGetDados:aCols,oGetDados:aHeader,l030Copia)
		M2M040GDI(l030Altera,l030Deleta,"SC7")
		// Incrementa somente se fort inclusão.
		If l030Inclui
			If __lSX8
				ConfirmSx8()
			Else
				RollBackSx8()
			EndIf
		EndIf
	End Transaction
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		M2M030GrRa(l030Altera,l030Deleta) // Grava o Rateio por Centro de Custo
	EndIf		
ElseIf lOk .And. l030Libera
	M2030Libe()
EndIf
//daniel
MaFisEnd()

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2M030Grv³ Autor ³ Edson Maricate         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao do Pedidos de Compras                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2030Grv(nRecSC7,aRecSC8,lDeleta)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SM2M030    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M030Grv(nRecSC7,aRecSC8,lDeleta,aCols,aHeader,l030Copia)
Local lRet     := .F.
Local nx
Local bCampo   := {|n| FieldName(n) }
Local lAltera  := (nRecSC7!=Nil)
Local aCotacao := {}
Local aPedido  := {}
Local nY	   := 0
Local cCodFor  := ""
Local aUsuPeC  := {}
Local nValTot  := 0
Local cFilOld  := "" 

Default l030Copia := .F.

If !lDeleta
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a gravacao do cabecalho do Pedido - SC7      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC7")
	If lAltera
		dbGoto(nRecSC7)
		RecLock("SC7",.F.)
		cFilOld := SC7->C7_FILENT
	Else
		RecLock("SC7",.T.)
	EndIf
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx
	SC7->C7_FILCOB := M->C7_FILCOB
	SC7->C7_FILIAL := xFilial("SC7")
	SC7->C7_STATUS := "1"
	MaFisWrite(2,"SC7",Nil) 	//Daniel
	MsUnlock()
	For nx := 1 to Len(aCols)
		If !aCols[nx][Len(aCols[nx])]
			dbSelectArea("SC8")
			If nx <= Len(aRecSC8) .And. !l030Copia
				dbGoto(aRecSC8[nx])
				RecLock("SC8",.F.)
				lRet := M2AvalPC(2,"SC8",cFilOld) .Or. lRet
			Else
				RecLock("SC8",.T.)
				SC8->C8_FILIAL := xFilial("SC8")
			EndIf    
			For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" )
					FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY])
				EndIf
			Next nY  
			If l030Copia
				SC8->C8_NUMPED := M->C7_NUMPED
			Else
				SC8->C8_NUMPED	:= SC7->C7_NUMPED
			EndIf			
			SC8->C8_PESSOA	:= SC7->C7_PESSOA
			nValTot += SC8->C8_TOTAL
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a gravacao dos campos referentes aos impostos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisWrite(2,"SC8",nx)			
			lRet := M2AvalPC(1,"SC8") .Or. lRet
			MsUnlock()
		Else
			If nx <= Len(aRecSC8)
	            dbSelectArea("SC8")			
				dbGoto(aRecSC8[nx])
				RecLock("SC8",.F.,.T.)
				lRet := M2AvalPC(2,"SC8") .Or. lRet
				lRet := M2AvalPC(3,"SC8") .Or. lRet
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
		If !Empty(SC8->C8_NUMSC)
			AADD(aPedido,SC8->C8_NUMSC)
		EndIf
	
	Next
	
	If GetMv("MV_LIMCOM") == "S"
		aUsuPeC := LimUsuPc()
	EndIf
	//Retorna:
	//[1] - Limite Unitário
	//[2] - Limite Mensal
	//[3] - Valor de PC no mês
							
Else
	dbSelectArea("SC7")
	dbGoto(nRecSC7)
	RecLock("SC7",.F.,.T.)
	dbDelete()
	MsUnlock()
	dbSelectArea("SC8")
	For nx := 1 to Len(aRecSC8)
		dbGoto(aRecSC8[nx])
		RecLock("SC8",.F.,.T.)
		lRet := M2AvalPC(2,"SC8") .Or. lRet
		lRet := M2AvalPC(3,"SC8") .Or. lRet
		dbDelete()
		MsUnlock()
		If !Empty(SC8->C8_NUMSC)
			AADD(aPedido,SC8->C8_NUMSC)
		EndIf
		If !Empty(SC8->C8_COTACAO)
			AADD(aCotacao,{SC8->C8_COTACAO,SC8->C8_CODPROD})
		EndIf
	Next nx
	AbreCot(aCotacao) //Efetua a reabertura das cotações vinculadas ao PC
EndIf

If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

StatusPC({SC7->C7_NUMPED})

If Len(aUsuPeC) > 0 .And. ( aUsuPeC[1][3] > aUsuPeC[1][2] .Or. nValTot > aUsuPeC[1][1] )
	dbSelectArea("SC7")
	dbSetOrder(1)
	dbSeek(xFilial("SC7")+M->C7_NUMPED)
	Reclock("SC7",.F.)
	SC7->C7_STATUS := "4" //Bloqueado
	MsUnlock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa a situacao da Solicitacao de Compras		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
StatusSC(aPedido)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AberCot
Função para deixar as cotações vinculadas ao PC com status "em aberto"

@param aCotacao Tipo: ARRAY array com número das cotações e código do produto

@author Felipe Leno
@since 25/07/2012
@version P11
/*/
//-------------------------------------------------------------------
Static Function AbreCot(aCotacao)
Local aArea		:= GetArea()
Local aAreaSC4	:= SC4->(GetArea())
Local nI			:= 0
Local cProd		:= ""
Local cNumCot		:= ""

DBSelectArea("SC4")
DBSetOrder(3) //Filial+NumCot+Prod+Forneced

For nI:= 1 To Len(aCotacao)

	cNumCot:= 	aCotacao[nI][1]
	cProd  :=	aCotacao[nI][2]
	//Reabre a cotação vencedora e as perdedoras
	If DBSeek(xFilial("SC4")+cNumCot+cProd)
		//Verifica todos os registros de cotação com o mesmo número e produto
		While !EOF() .And. C4_FILIAL==xFilial("SC4") .And. C4_NUMCOT==cNumCot .And.;
		C4_PRODUTO==cProd
		
			RecLock("SC4",.F.)
			C4_NUMPED 	:= ""
			C4_ITEMPED	:= ""
			MsUnlock()
			DBSkip()
		EndDo
	EndIf
Next

RestArea(aAreaSC4)
RestArea(aArea)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2AvalPC³ Autor ³ Edson Maricate          ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³do Pedidos de Compras.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2AvalPC(nOpcx,cAlias)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Pedidos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2AvalPC(nOpcx, cAlias, cFilOld, lSC4)
Local lRet      := .F.
Local nQuantSC	:= 0
Local aArea		:= GetArea()
Local aC4Area		:= SC4->(GetArea())
Local cMsExp
DEFAULT cFilOld  	:=  SC7->C7_FILENT
Default lSC4      := .F.
Do Case
	Case nOpcx == 1
	
		If SMSeekSB2((cAlias)->C8_CODPROD,(cAlias)->C8_LOCAL,SC7->C7_FILENT)
			cMsExp := SB2->B2_MSEXP
			RecLock("SB2",.F.)
			SB2->B2_SALPC += (cAlias)->C8_QUANT-(cAlias)->C8_QUJE
			SB2->B2_MSEXP := cMsExp
			MsUnlock()
			lRet := .F. //Não afeta o estoque
		EndIf
				
		//Se existe uma cotação para o pedido de compra posiciona na cotação
		If lSC4
			DbSelectArea("SC1")
			dbSetOrder(4)
			
			If dbSeek(xFilial("SC1")+SC4->C4_NUMCOT+SC4->C4_PRODUTO)
			//Atualiza a SC1
				While !Eof() .And. SC4->C4_NUMCOT == SC1->C1_COTACAO ;
					.And. SC4->C4_PRODUTO == SC1->C1_CODPROD
					//
					nQuantSC := MIN(SC8->C8_QUANT, SC1->C1_QUANT-SC1->C1_QUJE)
					RecLock("SC1",.F.)
					SC1->C1_QUJE += nQuantSC
					MsUnlock()
					SC8->C8_QTDSC := nQuantSC
					If SMSeekSB2(SC1->C1_CODPROD,SC1->C1_LOCAL)
						cMsExp := SB2->B2_MSEXP
						RecLock("SB2",.F.)
						SB2->B2_SALSC -= nQuantSC
						SB2->B2_MSEXP := cMsExp
						MsUnlock()
						lRet := .F.
					EndIf
					SC1->(DbSkip())
				EndDo
			EndIf
		Else
			dbSelectArea("SC1")
			dbSetOrder(1)
			If dbSeek(xFilial("SC1")+(cAlias)->C8_NUMSC+(cAlias)->C8_ITEMSC)
				nQuantSC := MIN(SC1->C1_QUANT-SC1->C1_QUJE,SC8->C8_QUANT)
				RecLock("SC1",.F.)
				SC1->C1_QUJE += nQuantSC
				MsUnlock()
				SC8->C8_QTDSC := nQuantSC
				If SMSeekSB2(SC1->C1_CODPROD,SC1->C1_LOCAL)
					cMsExp := SB2->B2_MSEXP
					RecLock("SB2",.F.)
					SB2->B2_SALSC -= nQuantSC
					SB2->B2_MSEXP := cMsExp
					MsUnlock()
					lRet := .F.
				EndIf
			EndIf
		EndIf
		
		RestArea(aC4Area)
		
	Case nOpcx == 2
		If SMSeekSB2((cAlias)->C8_CODPROD,(cAlias)->C8_LOCAL,cFilOld)
			cMsExp := SB2->B2_MSEXP
			RecLock("SB2",.F.)
			SB2->B2_SALPC -= (cAlias)->C8_QUANT-(cAlias)->C8_QUJE
			SB2->B2_MSEXP := cMsExp
			MsUnlock()
			lRet := .F.
		EndIf
		dbSelectArea("SC1")
		dbSetOrder(1)
		If dbSeek(xFilial("SC1")+(cAlias)->C8_NUMSC+(cAlias)->C8_ITEMSC)
			RecLock("SC1",.F.)
			SC1->C1_QUJE -= (cAlias)->C8_QTDSC
			MsUnlock()
			If SMSeekSB2(SC1->C1_CODPROD,SC1->C1_LOCAL)
				cMsExp := SB2->B2_MSEXP
				RecLock("SB2",.F.)
				SB2->B2_SALSC += (cAlias)->C8_QTDSC
				SB2->B2_MSEXP := cMsExp
				MsUnlock()
				lRet := .F.
			EndIf
			SC8->C8_QTDSC := 0
		EndIf
	Case nOpcx == 3
		/* Nil */
EndCase

RestArea(aArea)
Return lRet

/*/{Protheus.doc} STATUSSC

Analisa a Situacao da Solicitacao de Compras     

@author Marcelo Pimentel
@since 07/02/2002
/*/
Function StatusSC(aPedidos)
Local cStatus	:= ""
Local aArea		:= GetArea()
Local nCntFor  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa a situacao da Solicitacao de Compras		 ³
//³ Status : 1 - SC em Aberto                            ³
//³          2 - SC com Pedido                           ³
//³          3 - SC Pedido Parcialmente                  ³
//³          4 - SC Em cotação                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCntFor := 1 To Len(aPedidos)
	cStatus	:= ""
	dbSelectArea("SC1")
	dbSetOrder(1)
	dbSeek(xFilial("SC1")+aPedidos[nCntFor])
	While ( !Eof() .And. aPedidos[nCntFor] == SC1->C1_NUMSOL )
		If SC1->C1_QUJE == 0
			If(Empty(C1_COTACAO))
				cStatus +="1"
			Else
				cStatus +="4"
			EndIf
		ElseIf SC1->C1_QUJE==SC1->C1_QUANT
			cStatus +="2"
		ElseIf SC1->C1_QUJE > 0
			cStatus +="3"
		EndIf
		dbSkip()
	EndDo
	dbSelectArea("SC0")
	dbSetOrder(1)
	If dbSeek(xFilial("SC0")+aPedidos[nCntFor])
		RecLock("SC0",.F.)
		SC0->C0_STATUS := Iif("3" $ cStatus .oR. (("1"$cStatus.Or."4"$cStatus).And."2"$cStatus),"3",Iif("4" $ cStatus,"4",Iif("1" $ cStatus,"1","2" ) ))
		MsUnLock()
	EndIf
Next nCntFor

RestArea(aArea)
Return(.T.)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M030SC    ³Autor³ Marcelo Pimentel      ³ Data ³11.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta uma tela com as Solicitacoes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M030                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M030SC(aHeader,aCols,nAtu)
Local aArea	:= GetArea()
Local aAreaSC1	:= SC1->(GetArea())
Local aCampos	:= {"C1_NUMSOL","C1_ITEM","C1_CODPROD","C1_DESCRI","C1_QUANT","C1_OP"}
Local aFiltro   := {}
Local bWhile    := { || .T. } 
Local bIf       := { || .T. } 
Local nPosCod	:= ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_CODPROD"})
Local nPosQuant := ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_QUANT"})
Local nPosNmSc	:= ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_NUMSC"})
Local nPosItSc  := ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_ITEMSC"})
Local nPosItem	:= ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_ITEM"})
Local aHeadCpos	:= {}
Local aArrayF4	:= {}
Local aSavRec	:= {}
Local aArrayLine:= {}
Local nSavQual	:= 0
Local oQual
Local oWnd		:= GetMainWnd()
Local nX		:= 0
Local nLoop2 	:= 0
Local nLoop 	:= 0
Local lContinua := .F.

//aCols[nAtu,nPosCod]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Header com os titulos do MsSelect             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nx	:= 1 to Len(aCampos)
	AADD(aHeadCpos,FieldDIC( aCampos[nx],SD_FTITLE, "SC1" ))
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o arquivo a ser pesquisado                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aCols[nAtu,nPosCod])
	dbSelectArea("SC1")
	dbSetOrder(2)
	dbSeek(xFilial("SC1")+aCols[nAtu,nPosCod])
	bWhile  := { || !EOF() .And. aCols[nAtu,nPosCod] == C1_CODPROD }
	bIf     := { || C1_QUJE < C1_QUANT }
	
	While Eval( bWhile )
		If Eval( bIf )
			nSaldo	:= M030SaldoSC(nPosCod,nPosNmSc,nPosItSc,nPosQuant,nPosItem,aCols,nAtu)
			If nSaldo > 0 .And. Empty(SC1->C1_COTACAO)
				AADD(aArrayF4,{SC1->C1_NUMSOL,SC1->C1_ITEM,SC1->C1_CODPROD,SC1->C1_DESCRI,nSaldo,SC1->C1_OP})
				AADD(aSavRec,RecNo())
			EndIf
		EndIf
		dbSelectArea( "SC1" )
		dbSkip()
	EndDo
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+aCols[nAtu,nPosCod])
	cDescr := Substr(SB1->B1_DESCRI,1,15)
	
	If Len(aArrayF4) > 0
		nOpcA := 0
		DEFINE MSDIALOG oDlg TITLE STR0012 From 30,30 To 265,600 OF oWnd PIXEL //"Solicitação de Compras"
		
		@ 15,4 Say STR0013 PIXEL //"Produto"
		@ 14,30 MSGET cDescr WHEN .F. PIXEL
		oQual := TWBrowse():New( 29,4,278,86,,aHeadCpos,{45,30,50,45,200},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oQual:SetArray(aArrayF4)
		
		For nLoop := 1 To Len( aArrayF4 )
			AAdd( aArrayLine, Array( Len( aArrayF4[ nLoop ] ) ) )
			For nLoop2 := 1 To Len( aArrayF4[ nLoop ] )
				If 	nLoop2 == 5
					aArrayLine[ nLoop, nLoop2 ] := TransForm(aArrayF4[ nLoop, nLoop2 ],FieldDIC( "C1_QUANT",SD_FPICTURE, "SC1" ) )
				Else
					aArrayLine[ nLoop, nLoop2 ] := aArrayF4[ nLoop, nLoop2 ]
				EndIf
			Next nLoop2
		Next nLoop
		
		oQual:bLine := { || aArrayLine[ oQual:nAT ] }
		
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpcA := 1,nSavQual:=oQual:nAT,oDlg:End() },{||oDlg:End()})
		
		If nOpcA == 1
			dbSelectArea("SC1")
			dbGoTo(aSavRec[nSavQual])
			M030MovCpo(aArrayF4[nSavQual][5],aHeader,aCols,nAtu)
			oGetDados:oBrowse:Refresh()
		EndIf
	Else
		Help(2,"NOSOLIC",STR0014+aCols[nAtu,nPosCod],STR0015) //"Não há solicitação de compras em aberto para o produto : "###"Verifique o produto."
	EndIf
	lContinua := .T. 
Else
	// Informar ao usuario que precisa informar um produto
	HELP(2,"NOSOLIC",STR0051,STR0052) //"Necessário digitar um código de Produto para realizar a pesquisa."###"Informe um código de produto."
EndIf
RestArea(aAreaSC1)
RestArea(aArea)
Return( lContinua )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M030SaldoSC ³Autor³ Marcelo Pimentel      ³ Data ³11.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o saldo da solicitacao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M030SaldoSC(ExpN1,ExpN2,ExpN3,ExpN4,ExpN5,ExpA1,ExpN6)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Posicao Cod Produto   	                          ³±±
±±³          ³ ExpN2 = Posicao Numero SC		                          ³±±
±±³          ³ ExpN3 = Posicao Item SC 			                          ³±±
±±³          ³ ExpN4 = Posicao Quantidade SC                              ³±±
±±³          ³ ExpN5 = Posicao Item PC 			                          ³±±
±±³          ³ ExpA1 = Array aCols     			                          ³±±
±±³          ³ ExpN6 = Posicao aCols   			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M030                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M030SaldoSC(nPosCod,nPosNumSC,nPosItSC,nPosQtSol,nPosItem,aCols,nAtu)
Local aArea		:= GetArea()
Local nSaldo	:= 0
Local nx

nSaldo	:= SC1->C1_QUANT - SC1->C1_QUJE
For nx := 1 to Len(aCols)
	If !aCols[nx][Len(aCols[nx])].And.!ATail(aCols[nx]).And.;
			(aCols[ nx, nPosCod  ] == C1_CODPROD).And. ;
			(aCols[ nx, nPosNumSC] == C1_NUMSOL).And. ;
			(aCols[ nx, nPosItSC ] == C1_ITEM)
		dbSelectArea("SC8")
		dbSetOrder(1)
		If dbSeek(xFilial("SC8")+M->C7_NUMPED+aCols[nx,nPosItem])
			If aCols[nx,nPosItem] == SC8->C8_ITEM
				nSaldo -= aCols[nx][nPosQtSol] - SC8->C8_QTDSC
			EndIf
		Else
			If nAtu!=nx
				nSaldo -= aCols[nx][nPosQtSol]
			EndIf
		EndIf
	EndIf
Next nX

nSaldo := If(nSaldo > 0, nSaldo , 0 )
RestArea(aArea)
Return(nSaldo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M030MovCpo   ³ Autor ³ Marcelo Pimentel   ³ Data ³13.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Move os campos das solicitacoes de compra em aberto.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M030MovCpo(ExpN1)  				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Quantidade     			                          ³±±
±±³          ³ ExpA1 = aHeader Pedido de Compras                          ³±±
±±³          ³ ExpA2 = aCols Pedido de Compras	                          ³±±
±±³          ³ ExpN2 = Posicao atual do aCols                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2M030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M030MovCpo(nQuant,aHeader,aCols,nAtu)
Local aArea		:= GetArea()
Local aAreaSB1	:= SB1->(GetArea())
Local nX		:= 0

DEFAULT nQuant	:= 0

SB1->(dbSetOrder(1))
SB1->(dbSeek(xFilial("SB1")+SC1->C1_CODPROD))
For nX := 1 To Len(aHeader)
	Do Case
	Case Trim(aHeader[nX][2]) == "C8_CODPROD"
		aCols[nAtu][nX] := SC1->C1_CODPROD
	Case Trim(aHeader[nX][2]) == "C8_NUMSC"
		aCols[nAtu][nX] := SC1->C1_NUMSOL
	Case Trim(aHeader[nX][2]) == "C8_ITEMSC"
		aCols[nAtu][nX] := SC1->C1_ITEM
	Case Trim(aHeader[nX][2]) == "C8_LOCAL"
		aCols[nAtu][nX] := SC1->C1_LOCAL
	Case Trim(aHeader[nX][2]) $ "C8_QUANT#C8_QTDSOL"
		If nQuant == 0
			aCols[nAtu][nX] := SC1->C1_QUANT-SC1->C1_QUJE
		Else
			aCols[nAtu][nX] := nQuant
		EndIf
	Case Trim(aHeader[nX][2]) == "C8_DESCRI"
		If Len(aCols[nAtu][nX]) > Len(SC1->C1_DESCRI)
			aCols[nAtu][nX] := SC1->C1_DESCRI+Space(Len(aCols[nAtu][nX])-Len(SC1->C1_DESCRI))
		Else
			aCols[nAtu][nX] := SubStr(SC1->C1_DESCRI,1,Len(aCols[nAtu][nX]))
		EndIf
	Case Trim(aHeader[nX][2]) == "C8_OBS"
		aCols[nAtu][nX] := SC1->C1_OBS
	Case Trim(aHeader[nX][2]) == "C8_CODUM"
		aCols[nAtu][nX] := SC1->C1_CODUM
	Case Trim(aHeader[nX][2]) == "C8_OP"
		aCols[nAtu][nX] := SC1->C1_OP
	Case Trim(aHeader[nX][2]) == "C8_SEGUM"
		aCols[nAtu][nX] := SC1->C1_SEGUM
	Case Trim(aHeader[nX][2]) == "C8_UNSVEN"
		aCols[nAtu][nX] := SMConvUM(SC1->C1_CODPROD,SC1->C1_QUANT-SC1->C1_QUJE,"2")
	EndCase
Next nX
          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Funcao Fiscal                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !MaFisFound("NF")
	MaFisIni(M->C7_PESSOA,"F","N",Nil,aRelImp,,.T.)//lVisual
EndIf

MaColsToFis(aHeader,aCols,nAtu,"MT100",.F.)
MaFisAlt("IT_RECORI",SC1->(Recno()),nAtu)
Eval(bListRefresh)
			          
RestArea(aAreaSB1)
RestArea(aArea)
Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2030Legen  ³ Autor ³ Marcelo Pimentel    ³ Data ³13-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2M030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2030Legen(nReg)
Local uRetorno := .T.
Local aLegenda := {	{ 'BR_VERDE'		,STR0016},; //"Pendente"
					{ 'BR_AMARELO'	,STR0017},; //"Pedido Parcialmente Atendido"
					{ 'BR_VERMELHO'		,STR0018},; //"Pedido Atendido"
					{ 'BR_PRETO'	,"Pedido Bloqueado"} } //"Pedido Bloqueado"
										
If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, { {||SC7->C7_STATUS=="1"}	, aLegenda[1][1]})
	Aadd(uRetorno, { {||SC7->C7_STATUS=="2"}	, aLegenda[2][1]})
	Aadd(uRetorno, { {||SC7->C7_STATUS=="3"}	, aLegenda[3][1]})
	Aadd(uRetorno, { {||SC7->C7_STATUS=="4"}	, aLegenda[4][1]})	
Else
	BrwLegenda(STR0019, STR0006, aLegenda) //"Pedido de Compras"###"Legenda"
Endif

Return uRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M030DelOk³ Autor ³ Edson Maricate       ³ Data ³01-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a quantidade digitada no pedido de Compras.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M030                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M030DelOK(o)

LOCAL nLin  := oGetDados:nAT
Local lRet	:= .T.
Local cValCamp := oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="C8_CODPROD"})]
Local nDesp := oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="C8_DESPESA"})]

If oGetDados:aCols[oGetDados:nAT][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="C8_QUJE"})] > 0
	HELP(2,"NAODEL",STR0022,STR0023) //"Este item nao podera ser deletado pois ja foi parcialmente ou totalmente atendido."###"Verifique o item selecionado."
	lRet := .F.
EndIf

If lRet
	If MaFisFound("NF")
		If nDesp > 0 .And. ( ! Empty(MaFisRet(,"NF_FRETE")) .Or. ;
			! Empty(MaFisRet(,"NF_DESPESA")) .Or. ! Empty(MaFisRet(,"NF_SEGURO")))
			If Empty(cValCamp)
				lRet := .T.
			Else	
				HELP(2,"NOEXCITEM",STR0067, STR0068)
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

//daniel
If lRet
	If !MaFisFound("IT",nLin)
		MaFisAdd("","",0,0,0,CriaVar("SC6","C6_NFORI"),CriaVar("SC6","C6_SERIORI"),,0,0,0,0,0)
	EndIf
	MaFisDel(nLin,oGetDados:aCols[nLin][Len(oGetDados:aCols[nLin])])
	Eval(bRefresh)
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M030Qtd³ Autor ³ Edson Maricate         ³ Data ³01-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a quantidade digitada no pedido de compras           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M030                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M030QTD()
Local lRet		:= Positivo()
Local oModel    := FWModelActive()
Local oModelGrid
Local uRet

If lRet
	If ValType(oModel) == "O" .and. oModel:GetId() == "SM2M030"
		oModelGrid := oModel:GetModel("SC8DETAIL")
		
		If lRet .And. oModelGrid:GetValue("C8_QUANT") < oModelGrid:GetValue("C8_QUJE")
			HELP(2, "CHKQUJE", STR0024, STR0025) //"A quantidade informada nao podera ser menor que a quantidade ja entregue do pedido de compras."###"Verifique a quantidade informada e a quantidade ja entregue."
			lRet := .F.
		EndIf
	Else
		If lRet .And. M->C8_QUANT < aCols[n][aScan(aHeader,{|x|Alltrim(x[2])=="C8_QUJE"})]
			HELP(2,"CHKQUJE",STR0024,STR0025) //"A quantidade informada nao podera ser menor que a quantidade ja entregue do pedido de compras."###"Verifique a quantidade informada e a quantidade ja entregue."
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M030Tot³ Autor ³ Edson Maricate         ³ Data ³01-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o valor total digitado no Pedido de Compras          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M030                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M030Tot()
Local oModel    := FWModelActive()
Local lRet

If ValType(oModel) == "O" .and. oModel:GetId() == "SM2M030"
	lRet := M2M030TMVC()
Else
	lRet := _tot()
EndIf

Return lRet

Static Function _tot()
Local lRet	:= .T.
Local aArea		:= GetArea()
Local nPQuant   := aScan(aHeader,{|x| AllTrim(x[2]) == "C8_QUANT"})
Local nPPreco   := aScan(aHeader,{|x| AllTrim(x[2]) == "C8_PRCUNI"})
Local nPosTES	:= aScan(aHeader,{|x| AllTrim(x[2]) = "C8_TES"})
Local nQuant	:= 0
Local nPreco	:= 0
Local nDif		:= 0
Local nx

lRet := Positivo()

If nPQuant > 0
	nQuant := aCols[n][nPQuant]
EndIf
If nPPreco > 0
	nPreco := aCols[n][nPPreco]
EndIf

nDif	:= NoRound(nQuant*nPreco,2)-M->C8_TOTAL
If GetMv("MV_ALTTOT") == "2"
	If nDif < 0
		nDif := -(nDif)
	EndIf
	
	If nDif > 0.09
		HELP(2,"TOTAL",STR0026,STR0027) //"Valor total invalido."###"Verifique o valor informado."
		lRet := .F.
	EndIf
Else
	nDif	:= Abs(NoRound(nQuant*nPreco,2)-M->C8_TOTAL)
EndIf

//DANIEL
If lRet
	MaFisAlt('IT_TES',aCols[n][nPosTES],n)
EndIf

RestArea(aArea)
Return lRet
                     
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M030Tud³ Autor ³ Fernando Machima       ³ Data ³11-06-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se existe algum item nao deletado no aCols           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M030                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M030TudoOK

Local lRet       := .F.
Local nX         := 1
Local aAreaSC7   := {}
Local aColsl     := {}
Local aColsSDEl  := {}
Local cItRat     := ""
Local nAnt
Local nCtd
Local nBsICM     := 0
Local cRatObr   := Upper(GetMV("MV_RATOBR"))
Local lRatObr   := Substr(cRatObr,AT("PEDCOM=",cRatObr)+7,1) == "1"

If (oGetDados:nMode == 3)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consiste se a chave já existe.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAreaSC7 := GetArea()
	DbSelectArea("SC7")
	SC7->(DbSetOrder(1))
	If SC7->(DbSeek(xFilial("SC7")+M->C7_NUMPED))
		HELP(2,"JAGRAVADO",STR0048,STR0049) //"Já existe registro com esta informação"###"Troque a chave principal deste registro."
		RestArea(aAreaSC7)
		Return .F.
	Endif
EndIf

While !lRet .And. nX <= len(oGetDados:aCols)       
   If !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])] 
      lRet  := .T.
   EndIf
   nX++
End
If !lRet
   HELP(2,"NOITENS",STR0028,STR0029)	 //"Nao e possivel gravar um pedido sem itens."###"Selecione pelo menos um produto para efetuar a compra."
EndIf

If lRet
	lRet:=FValPesAti("M->C7_PESSOA")
EndIf

If lRet
	nAnt := oGetDados:nAt
	For nX := 1 to Len(oGetDados:aCols)
		oGetDados:nAt := nX
		If !aTail(oGetDados:aCols[nX]) .And. !oGetDados:LinhaOk()
			lRet := .F.
			Exit
		EndIf
		If  oGetDados:aCols[nX][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="C8_ICMSRET"})]  < 0
			HELP(2,"ICMSRETNEG","Valor do ICMS retido negativo","Verifique os cadastros envolvidos no cálculo de retenção do ICMS solidário" )
			lRet := .F.
			Exit
		EndIf
	Next nX
	oGetDados:nAt := nAnt
EndIf

If lRet .And. (oGetDados:nMode == 3 .Or. oGetDados:nMode == 4 )
	If Len(aColsSDE) > 0 .Or. lRatObr
		aColsl    := aClone(oGetDados:aCols)
		aColsSDEl := aClone(aColsSDE)
		//corrige os arrays eliminando as linhas correspondentes aos itens deletados
		CorrArrRat(@aColsl, @aColsSDEl)
		
		If  Len(aColsSDE) < Len(aColsl)
			For nX := 1 To Len(aColsl)
				If aScan(aColsSDEl,{|x| x[1] == aColsl[nX][1]}) == 0
					cItRat += aColsl[nX][1] + ", "
				EndIf
			Next nX
			SmHelp(2,"Rateio",STR0059,STR0060+SubStr(cItRat,1,Len(cItRat)-2))//Existem itens no Pedido de Compra que não possuem rateio##É necessário informar o rateio em todos os itens do Pedido de Compra.
			lRet := .F.
		EndIf
	EndIf
EndIf

IF lRet .And. !Empty(a030Var[FRETE]) .And. Empty(M->C7_TPFRETE)
	Help(2,"",STR0061,STR0062)
	lRet := .F.
EndIf

If lRet
	For nCtd := 1 to Len(oGetDados:aCols)
		If ! oGetDados:aCols[nCtd][Len(oGetDados:aCols[nCtd])]
			nBsICM := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="C8_BASEICM"})]
			If nBsICM < 0
				SmHelp(2, "NEGATIVO", STR0065 + oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="C8_CODPROD"})] + "Item: " + oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="C8_ITEM"})], STR0066)
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nCtd
EndIf

Return (lRet)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ--ÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M030LinOK³ Autor ³ Daniel Matos         |Data  ³04-08-2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ--ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida item na GetDados                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2M030                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2M030LinOK

Local lRet  := .T.

If 	!oGetDados:aCols[oGetDados:nAT][Len(oGetDados:aHeader)+1]
	lRet:=FValProAti(GdFieldGet('C8_CODPROD',oGetDados:nAT,,oGetDados:aHeader,oGetDados:aCols))
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M030Imp ºAutor  ³Paulo Carnelossi    º Data ³  18/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao Pedido de Compras  a partir do mbrowse				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2030Imp(cAlias,nReg,nOpc)
Local aArea := GetArea()

SM2C050(cAlias, SC7->(Recno()))

RestArea(aArea)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M030SCC ºAutor  ³Marcelo Custodio    º Data ³  23/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de importacao completa da solicitacao de compra      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aExp01 - Cabecalho da getdados                             º±±
±±º          ³ aExp02 - Itens da getdados                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM2M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M030SCC(aHeader,aCols)
Local aArea	    := GetArea()
Local aAreaSC1	 := SC1->(GetArea())
Local aCampos	 := {"C1_NUMSOL","C1_ITEM","C1_CODPROD","C1_DESCRI","C1_QUANT","C1_OP"}//Campos exibidos
Local bWhile    := { || .T. }
Local bIf       := { || .T. }
Local nPosCod	 := ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_CODPROD"})
Local nPosQuant := ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_QUANT"})
Local nPosNmSc	 := ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_NUMSC"})
Local nPosItSc  := ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_ITEMSC"})
Local nPosItem	 := ASCAN(aHeader,{|x| AllTrim(x[2]) == "C8_ITEM"})
Local aHeadCpos := {}
Local aArrayF4	 := {}
Local aSavRec	 := {}
Local oWnd		 := GetMainWnd()//Tela principal
Local nX		    := 0
Local nY		    := 0
Local aNumSC    := {}//Numeros das SC selecionadas
Local bLine     := ""//Bline dinamico
Local nPosSC    := 0
Local nItem     := 0//Item da getdados
Local nTmItem   := FieldDic("C8_ITEM",SD_FSIZE,"SC8")//Tamanho do campo SC8_ITEM
Local oOk       := LoadBitMap(GetResources(), "LBOK")
Local oNo       := LoadBitMap(GetResources(), "LBNO")
Local oQual
Local nAtu      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Header com os titulos do MsSelect e o bLine   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aHeadCpos,"")
bLine := "{If((aScan(aNumSC,aArrayF4[oQual:nAt,1])>0),oOk,oNo),"
For nx	:= 1 to Len(aCampos)
	AADD(aHeadCpos,FieldDIC( aCampos[nx],SD_FTITLE, "SC1" ))
	bLine += "Transform(aArrayF4[oQual:nAT]["+alltrim(str(nx))+"],'"+ FieldDIC( aCampos[nx],SD_FPICTURE, "SC1" )+"'),"
Next

bLine := substr(bLine,1,len(bLine)-1) + "}"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o arquivo a ser pesquisado                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC1")
dbSetOrder(1)
dbSeek(xFilial("SC1"))

bWhile  := { || !EOF() .And. xFilial("SC1") == SC1->C1_FILIAL}
bIf     := { || C1_QUJE < C1_QUANT }

While Eval( bWhile )
	If Eval( bIf )
		nSaldo	:= M030SaldoSC(nPosCod,nPosNmSc,nPosItSc,nPosQuant,nPosItem,aCols,0)//Valida Saldo
		If nSaldo > 0
			AADD(aArrayF4,{SC1->C1_NUMSOL,SC1->C1_ITEM,SC1->C1_CODPROD,SC1->C1_DESCRI,nSaldo,SC1->C1_OP})
			AADD(aSavRec,{RecNo(),SC1->C1_NUMSOL})
		EndIf
	EndIf
	dbSelectArea( "SC1" )
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tela quando houverem pedidos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aArrayF4) > 0
	nOpcA := 0
	DEFINE MSDIALOG oDlg TITLE STR0012 From 30,30 To 265,600 OF oWnd PIXEL //"Solicitação de Compras"
	
	oQual := TWBrowse():New( 29,4,278,86,,aHeadCpos,{45,30,50,45,200},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oQual:SetArray(aArrayF4)
	
	oQual:bLDblClick := { || (M2M030SelSc(aNumSC,aArrayF4[oQual:nAt,1]),oQual:Refresh()) }
	oQual:bLine      := &( "{ || " + bLine + " }" )
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||If(len(aNumSC)>0,(nOpcA := 1,oDlg:End()),(nOpcA := 2,Help(2,"NOSOLIC",STR0034))) },{||oDlg:End()})
	
	If nOpcA == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Varre solicitacoes selecionadas                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY:=1 to len(aNumSC)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Encontra primeiro item da solicitacao                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosSC := aScan(aSavRec,{|x| x[2] == aNumSC[nY]})
			Do Case
				Case Len(oGetDados:aCols) > 1 .And. !Empty(GDFieldGet("C8_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
					nItem     := Val(oGetDados:aCols[Len(oGetDados:aCols)][1])
				Case Len(oGetDados:aCols) > 1 .And. Empty(GDFieldGet("C8_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
					nItem     := Val(oGetDados:aCols[Len(oGetDados:aCols)][1])-1
				Case Len(oGetDados:aCols) == 1 .And. !Empty(GDFieldGet("C8_CODPROD",Len(oGetDados:aCols),,oGetDados:aHeader,oGetDados:aCols))
					nItem     := Val(oGetDados:aCols[Len(oGetDados:aCols)][1])
			EndCase
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Varre itens da solicitacao                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While nPosSC <= len(aSavRec) .And. aSavRec[nPosSC,2] == aNumSC[nY]
				nItem++//Item da getdados
				If nItem == Nil .Or. nItem > Len(oGetDados:aCols)//Verifica existencia do item
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cria novo item e valida campos                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aAdd(aCols,Array(len(aHeader)+1))
					
					For nx := 1 to Len(aHeader)
						If Trim(aHeader[nx][2]) == "C8_ITEM"
							aCols[Len(aCols)][nx] 	:=padl(nItem,nTmItem,"0")//Acrescenta 0 a esquerda
						ElseIf ( aHeader[nx][10] <> "V")
							aCols[Len(aCols)][nx] := CriaVar("SC8",aHeader[nx][2])
						EndIf
						aCols[Len(aCols)][Len(aHeader)+1] := .F.
					Next nx
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Copia item da solicitacao para o pedido                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC1")
				dbGoTo(aSavRec[nPosSC,1])
				nAtu := aScan(oGetDados:aCols,{|x|Val(x[1])==nItem})
				M030MovCpo(aArrayF4[nPosSC][5],aHeader,aCols,nAtu)
				nPosSC++
			EndDo
		Next
		nItem := 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza getdados                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oGetDados:oBrowse:Refresh()
	EndIf
Else
	Help(2,"NOSOLIC",STR0035) //"Não há solicitação de compras em aberto"
EndIf

RestArea(aAreaSC1)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M030SelScºAutor  ³Marcelo Custodio    º Data ³  23/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a selecao das solicitacoes de compra                 º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aExp01 - Array com as SC selecionadas                       º±±
±±º          ³ cExp02 - SC incluida/excluida                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ M2M030SCC                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M030SelSc(aNumSC,cNumSC)
Local nPos := aScan(aNumSC,cNumSC)

If nPos > 0
	aDel(aNumSC,nPos)
	aSize(aNumSC,len(aNumSC)-1)
Else
	aAdd(aNumSC,cNumSC)
EndIf
Return        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M2M030TRK ³ Autor ³ Sergio Silveira       ³ Data ³05/06/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz o tratamento da chamada do System Tracker              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M2M030TRK(aCols,aHeader) 

Local aEnt     := {}
 
Local nPosItem := AScan( aHeader, { |x| x[2] == "C8_ITEM" } ) 
Local nLoop    := 0
Local aArea    := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os itens a serem rastreados         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := 1 To Len( aCols )
	AAdd( aEnt, { "SC8",  M->C7_NUMPED + aCols[ nLoop, nPosItem ] } )
Next nLoop

MaTrkShow( aEnt )

RestArea(aArea)

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M030RaOkºAutor  ³Fluvio              º Data ³  06/20/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a possibilidade de se utilizar o rateio.           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M030                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2M030RaOk()

lRetorno := .T.

Return(lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2M030RateºAutor  ³Fluvio              º Data ³  06/20/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rateio dos itens da Peedido de Compra.                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2M030                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2M030Rate(oGetDados,l030Visual,nOpc,lTela)
Local oModel := FWModelActive()
Local uRet

If ValType(oModel) == "O" .and. oModel:GetId() == "SM2M030"
	uRet := M2M030RTMV(oGetDados, l030Visual, nOpc)
Else
	uRet := _Rate(oGetDados,l030Visual,nOpc,lTela)
EndIf

Return uRet

Static Function _Rate(oGetDados,l030Visual,nOpc,lTela)
Local cStrChave := M->C7_NUMPED+"/"+M->C7_PESSOA+"/"+DToC(M->C7_EMISSAO)
Private aCols   := oGetDados:aCols
Private aHeader := oGetDados:aHeader
Private N		:= oGetDados:nAt
Default lTela   := .T.

NfeRatCC(aHeadSDE,aColsSDE,.T.,,l030Visual,nOpc,"SM2M030",cStrChave,.F.,lTela)

Return

/*/{Protheus.doc} M2M030GRRA

Grava o Rateio realizado.   

@author Fluvio
@since 20/06/2008
@version 1.0
/*/
Function M2M030GrRa(lAltera,lDeleta)
Local oModel := FWModelActive()
Local nOper
Local uRet

If ValType(oModel) == "O" .and. oModel:GetId() == "SM2M030"
	nOper := oModel:GetOperation()
	If nOper == MODEL_OPERATION_INSERT
		M2M030INRA()
	ElseIf nOper == MODEL_OPERATION_UPDATE
		If Len(aColsSDE) <> 0
			M2M030EXRA()
		EndIf
		M2M030INRA()
	ElseIf nOper == MODEL_OPERATION_DELETE
		M2M030EXRA()
	EndIf
Else
	If !lDeleta .And. !lAltera
		M2M030InRa()
	ElseIf lAltera	
		If Len(aColsSDE) <> 0
			M2M030ExRa()
		EndIf
		M2M030InRa()	
	ElseIf lDeleta
		M2M030ExRa()  
	EndIf
EndIf
	
Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M030EXRA

Exclui o Rateio.  

@author Fluvio
@since 27/06/2008
@version 1.0
/*/
//-----------------------------------------------------------------------
Function M2M030EXRA()

Local aArea	:= GetArea()
Local cChave, nChave
// Tratamendo do Rateio por Centro de Custo - Exclusao
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	cChave := M->C7_NUMPED+"      "+M->C7_PESSOA+"1"+DToS(M->C7_EMISSAO)
	nChave := Len(cChave)

	DbSelectArea("SDE")
	DbSetOrder(1)
	DbSeek(xFilial("SDE")+cChave)
	
	While !SDE->(Eof()) .And. xFilial("SDE") == SDE->DE_Filial .And. cChave == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO))
	 	If Len(Alltrim(xFilial("SC7"))) != 4 .Or. SC7->C7_FILIAL == SDE->DE_FILORIG
			RecLock("SDE", .F., .T.)
				SDE->(DbDelete())
			SDE->(MsUnLock())
		EndIf
		dbSkip()
	EndDo	
EndIf

RestArea(aArea)

Return
   
/*/{Protheus.doc} M2M030INRA

Inclui o Rateio.   

@author Fluvio
@since 27/06/2008
@version 1.0
/*/
Function M2M030INRA()

Local aArea	:= GetArea()
Local nxI, nxY, nxW, nxZ, nCont := 0
Local cChave, nChave

dbSelectArea("SC8")
dbSetOrder(2)
dbSeek(SC7->(C7_FILIAL+C7_PESSOA+C7_NUMPED))

	While !Eof() .And. SC8->(C8_FILIAL+C8_PESSOA+C8_NUMPED) ==;
							   SC7->(C7_FILIAL+C7_PESSOA+C7_NUMPED)
	nCont := 0					  
	If (nxY	:= aScan(aColsSDE,{|x| x[1] == SC8->C8_ITEM})) > 0
		For nxZ := 1 To Len(aColsSDE[nxY][2])
			If !aColsSDE[nxY][2][nxZ][Len(aHeadSDE)+1]                              				
				SDE->(DbSetOrder(1))
				RecLock("SDE", .T.)
					nCont += 1
					For nxW := 1 To Len(aHeadSDE)
						If aHeadSDE[nxW][10] <> "V"
							SDE->(FieldPut(FieldPos(aHeadSDE[nxW][2]),aColsSDE[nxY][2][nxZ][nxW]))
						EndIf
					Next nxW
					SDE->DE_FILIAL  := xFilial("SDE")
					SDE->DE_ORIGEM  := "SM2M030"
					SDE->DE_DOC     := SC7->C7_NUMPED
					SDE->DE_TIPO    := "1" 
					SDE->DE_PESSOA  := SC7->C7_PESSOA
					SDE->DE_SERIE   := "" 
					SDE->DE_PARCITE := SC8->C8_ITEM
					SDE->DE_EMISSAO := SC7->C7_EMISSAO
					SDE->DE_CODCAT  := IIf(!Empty(SC8->C8_CODCAT),SC8->C8_CODCAT,"")
					SDE->DE_ITEM    := StrZero(nCont,Len(SDE->DE_ITEM))
					SDE->DE_FILORIG := cFilAnt

				SDE->(MsUnLock())
			EndIf
		Next
	EndIf
	
	dbSelectArea("SC8")
	dbSkip()
EndDo

RestArea(aArea)

Return

/*/{Protheus.doc} M2030LIBE

Liberação do Pedido de Compras

@author Allan Bonfim
@since 16/10/2015
@version 1.0
/*/
Function M2030Libe()

If Empty(SmRestContent())
	If IsInCallStack("SM2M030")
		Reclock("SC7",.F.)
		SC7->C7_STATUS := "1"
		MsUnlock()
	Else
		FWExecView(STR0044, 'SM2M030', 4)
	EndIf
ElseIf SC7->C7_STATUS != "4"
	SMTHROW TYPE "MVCERROR" ERROR "Apenas pedidos de status bloqueado podem ser liberados!" 
Else
	oModel := FWLoadModel("SM2M030MV2")
	oModel:SetOperation(4)
	If !oModel:Activate()
		SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
	EndIf
	oModel:SetValue("SC7MASTER", "C7_STATUS", "1")
	If !oModel:VldData()
		SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
	EndIf

	oModel:CommitData()
	oModel:Deactivate()
	FWFreeObj(oModel)

	SmRestResponse('{"message": "Pedido liberado com sucesso"}')
EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A030Refresh³ Autor ³ Edson Maricate       ³ Data ³ 01.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o Refresh do Folder.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A230Refresh(a030Var)

Local aArea	:= GetArea()

a030Var[VALMERC] := MaFisRet(,"NF_VALMERC")
a030Var[VALDESC] := MaFisRet(,"NF_DESCONTO")
a030Var[FRETE]   := MaFisRet(,"NF_FRETE")
a030Var[TOTPED]  := MaFisRet(,"NF_TOTAL")
a030Var[VALDESP] := MaFisRet(,"NF_DESPESA")
a030Var[SEGURO]  := MaFisRet(,"NF_SEGURO")
a030Var[OUTDESP] := MaFisRet(,"NF_OUTDESP")
a030Var[TOTF1]	 := a030Var[VALDESP]+a030Var[OUTDESP]
a030Var[TOTF3]   := a030Var[FRETE]+a030Var[SEGURO]+a030Var[TOTF1]
a030Var[TOTTAX]  := MaFisRet(,"NF_TOTTAX")
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	a030Var[VALIRRF] := MaFisRet(,"NF_VALIRR")
	//Apenas subtrai do campo informativo de IRRF se não tiver sido retido do total da nota ainda
	a030Var[TOTIRRF] := a030Var[TOTPED]-Iif(a030Var[VALIRRF]==0 .Or. IsIRRRet(),0,a030Var[VALIRRF])
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} IsIRRRet
Retorna se o imposto de renda já foi retido do total do pedido
@author Felipe Leno
@since 15/08/2012
/*/
//-------------------------------------------------------------------	
Static Function IsIRRRet()
Local aArea 		:= GetArea()
Local aAreaSF4 	:= SF4->(GetArea())
Local aHeader		:= oGetDados:aHeader
Local aCols		:= oGetDados:aCols
Local cCodTes		:= ""
Local nI			:= 1
Local lRet			:= .F.
Local lContinua	:= .T.

DBSelectArea("SF4")
While lContinua .And. nI<=Len(aCols)
	//Verifica o código da TES do produto
	cCodTes:= aCols[nI][aScan(aHeader,{|x| Alltrim(x[2]) == "C8_TES" })]
	If(DBSeek(xFilial("SF4")+cCodTes))
		//Verifica se há calculo de IR, se houver, valida se retem no total
		If(F4_CALCIRR=="1") //Se calcula IRR
			If(F4_RETIRR=="1") //Se retem IRR
				//Se o mv_TIPORET==1, já reteve do total
				lRet := GetMv("MV_TIPORET")=="1" 
			EndIf
			lContinua:= .F.
		EndIf
	EndIf
EndDO

RestArea(aAreaSF4)
RestArea(aArea)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A030FRefre³ Autor ³ Edson Maricate        ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o refresh nos objetos do array.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Array contendo os Objetos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A230FRefresh(aObj)
Local nx

For nx := 1 to Len(aObj)
	aObj[nx]:Refresh()
Next

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140CabOk³ Autor ³ Edson Maricate       ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa  as validacoes da Enchoice                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A230CabOk(oMsmGet,lVisual,lCopy)
Local cTipo
Local lRet 	:= .T.

If !lCopy .And. !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
Else
	cTipo := "N"
	If !MaFisFound("NF")
		MaFisIni(M->C7_PESSOA,"F",cTipo,Nil,aRelImp,,!lVisual)
	EndIf
EndIf 

Return lRet

Function A230VldFld()

Local aArea := GetArea()
Local lRet := .T.
Local cCampo := AllTrim(ReadVar())
Local cCpo := SubStr(cCampo , (At("_",cCampo) + 1))

If lRet .And. ! (cCpo $ "DESPESA|VALICM|BASEICM|ICMSRET|BRICMS|LOTE") //Serve tanto para Campos da SC8 quanto da SD1
	If MaFisFound("NF")
		If !Empty(MaFisRet(,"NF_FRETE")) .Or. !Empty(MaFisRet(,"NF_DESPESA")) 

			HELP(2,"NOEDITITEM",STR0067, STR0068)
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140VFold ³ Autor ³ Edson Maricate      ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exucuta o calculo de valores para campos Totalizadores.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Referencia ( vide MATXFIS)                         ³±±
±±³          ³ ExpC2 = Valor da Referencia                                ³±±
±±³          ³ ExpL3 = .T./.F.- Executa o Refresh do folder               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Campos Totalizadores do MATA103                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A230VFold(cReferencia,xValor,lRefre)
Local oModel := FWModelActive()
Local lRet

If ValType(oModel) == "O" .and. oModel:GetId() == "SM2M030"
	lRet := A230VFMVC(cReferencia, xValor, lRefre)
Else
	lRet := _fold(cReferencia, xValor, lRefre)
EndIf

Return lRet

Static Function _fold(cReferencia, xValor, lRefre)
Local aArea	:= GetArea()

If lRefre==Nil
	lRefre := .T.
EndIf

If MaFisFound("NF") .And. !(MaFisRet(,cReferencia)==xValor)
	MaFisAlt(cReferencia,xValor)
	MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")
	VldItsSC8()
	//---------------------------------------------------------------------
	//Caso tenha sido alterado o desconto, verifica todas as % de desconto
	//---------------------------------------------------------------------
	If(AllTrim(cReferencia)=="NF_DESCONTO")
		DescPercen(oGetDados:aHeader,oGetDados:aCols)
	EndIf
	If lRefre
		Eval(bRefresh)
		Eval(bGDRefresh)
	EndIf
EndIf

RestArea(aArea)
Return .T.

//-----------------------------------------------------------------------
/*/{Protheus.doc} VldItsSC8
Executa processos necessários em todos os itens da SC8 que o smallxfis não trata.
Esta função deve ser chamada caso algo relevante no cabeçalho, como pessoa, seja modificado

@author Bruno Akyo Kubagawa
@since 01/08/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function VldItsSC8()
Local nI         := 0
Local cTES       := ""
Local cCodProd   := ""
Local cEstado    := ""
Local cPessoa    := ""
Local cTpOper    := ""
Local nTES       := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "C8_TES" })
Local nCodProd   := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "C8_CODPROD" })
Local nTpOper    := aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "C8_OPER" })
Private aHeader     := oGetDados:aHeader 
Private aCols       := oGetDados:aCols

For nI := 1 To Len(oGetDados:aCols)
	If !oGetDados:aCols[ni][Len(oGetDados:aCols[nI])]
		N := nI
		cTES := oGetDados:aCols[nI][nTES]
		cCodProd := oGetDados:aCols[nI][nCodProd]
		cEstado := mafisret(,"NF_UFORIGEM")
		cPessoa := M->C7_PESSOA
		cTpOper :=  oGetDados:aCols[nI][nTpOper]
		GetOperTES(cCodProd,cEstado,cPessoa,cTpOper,.F.,"SC8","C8_TES",cTES)
	EndIf
Next

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M030GTEM
Verifica se irá permitir o uso de data anterior a data base.

@author Paulo Barbosa
@since 06/10/2014
@version 1.0
/*/
//-----------------------------------------------------------------------
Function M2M030GTEM()
Local lRet		:= .T.
Local nAltData	:= Val(GetMv("MV_ALTDATA"))

If nAltData >= 0 .And. M->C7_EMISSAO < (dDatabase() - nAltData)
	lRet := .F.
	SmHelp(2, "DTEMISS", STR0063 + " (" + DtoC(dDatabase() - nAltData) + ").", STR0064)
EndIf

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} SMEndAlt
Função chamada apenas no dicionario. Valida o valor inicial dos campos
C7_ENTREG e C7_COBRAN

@author Mateus Boiani
@since 03/02/2016
@version 1.0
/*/
//-----------------------------------------------------------------------
Function SMEndAlt(cOrigem)
Local cRet
Local aArea := GetArea()

DEFAULT cOrigem := ""

If !EMPTY(cOrigem)
	If cOrigem == 'E'
		cRet := MV_PAR01
	ElseIf cOrigem == 'C'
		cRet := MV_PAR02
	EndIf
	DbSelectArea("SA2")
	DbSetOrder(1)
	If VALTYPE(cRet) == 'U' .OR. EMPTY(cRet) .OR. !(DBSEEK(xFilial("SA2") + cRet))
		cRet := ""
	EndIf
	RestArea(aArea)
EndIf

Return cRet

Static Function SmIniDI()
Local cChaveSWN := ""
Local nX        := 0
Local nSeq      := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "C8_ITEM"} )
Local aArea     := GetArea()
Local aAreaSA1  := SA1->( GetArea() )

If POSICIONE("SA1",1,M->C7_PESSOA,"A1_EST") == "EX"
	For nX := 1 To len(oGetDados:aCols)
		cChaveSWN := xFilial("SWN")+M->C7_NUMPED+Space(Len(SF1->F1_SERIE)+3)+M->C7_PESSOA+"1"+oGetDados:aCols[nX][nSeq]
		SWN->( DbSetOrder(1) )
		If SWN->( MsSeek(cChaveSWN) )// Na alteracao se encontrou registro na tabela SWN cria registro no aColsSWN
			Aadd(aColsSWN,{oGetDados:aCols[nX][nSeq],CriaACols("SWN",aHeadSWN,.F.,cChaveSWN	,1)})
			xMaFisRef("IT_VALII","MT100", aColsSWN[nX, 2, 1, aScan(aHeadSWN,{|x| AllTrim(x[2]) == "WN_VII"})], nX)
		EndIf
	Next nX
EndIf

RestArea(aAreaSA1)
RestArea(aArea)

Return

/*/{Protheus.doc} ImpArqBala
Chama função de integração com arquivo de balança e em seguida recupera os perguntes da tela de pedido de compra

@author Paulo Barbosa
@since 09/05/2016
@version 1.0
/*/
Function ImpArqBala()
Local cPerg      := "M2M030"
SmImpIntegra(.T., 2)
SMPergunte(cPerg)
Return

/*/{Protheus.doc} M2M030When
Valida modo edição de campos

@author jorge.oliveira
@since 30/11/2016
@version 1.0
/*/
Function M2M030When(cField,oGet,nLinha)

Local lRet	:= .T.
Local nPos	:= 0

If lRet .And. cField == "C8_DESPESA"

	nPos := aScan(oGet:aHeader,{|x| x[2] == "C8_CODPROD"})
	If nPos > 0
		
		//Produto preenchido
		If Empty(oGet:aCols[nLinha][nPos])
		
			lRet := .F.
	
		EndIf
		
	EndIf
	
EndIf

Return lRet

/*/{Protheus.doc} M2M030When
Valida modo edição de campos

@author jorge.oliveira
@since 30/11/2016
@version 1.0
/*/
Function SmEstAtu(cCodProd)
Local nRet      := 0
Local aArea     := GetArea()

DbSelectArea("SB2")
DbSetOrder(1)
DbSeek(xFilial("SB2") + cCodProd)

While !EOF() .And. SB2->B2_CODPROD == cCodProd
	If !Empty(SB2->B2_LOTE) .And. SB2->B2_DTVALID < Date()
		SB2->(DbSkip())
		Loop
	EndIf
	nRet += SB2->B2_QATU
	SB2->(DbSkip())
EndDo

RestArea(aArea)
Return nRet