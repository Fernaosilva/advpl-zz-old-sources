#INCLUDE "PLSR997.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "Report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍcÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSR997  º Autor ³ 				     º Data ³  09/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Emite relatorio de Demonstrativo de IR.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSR997(cmv_par01, cmv_par02, cmv_par03, cmv_par04, cmv_par05, cmv_par06,;
cmv_par07, cmv_par08, cmv_par09, cmv_par10, cmv_par11,lWeb	,cPathRelW, cmv_par12)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1         := OemToAnsi(STR0001) //"Este programa tem como objetivo listar o relatorio"
Local cDesc2         := OemToAnsi(STR0002) //"de Demonstrativo de IR referente aos  12 meses,"
Local cDesc3         := OemToAnsi(STR0003) //"a partir do Ano de referencia informado."
Local cPict          := ""
Local imprime        := .T.
Local aOrd           := {}
Local nMes
Local nPos1			 := 0
Local nPos2			 := 0
LOCAL cFileName		:= "IR"+CriaTrab(NIL,.F.)
Local aRet			:=	{}
Local 	cMvTitDeIR 	:= AllTrim(GetNewPar("MV_PLSTDIR","")) //Substitui o título do relatório de demonstrativo de IR do PLS.
Private cMvPLSMDIR 	:= AllTrim(GetNewPar("MV_PLSMDIR","")) //Apresenta mensagem no final do relatório de demonstrativo de IR do PLS.

Private cTitulo      := FunDesc() //"Demonstrativo de Imposto de Renda"
Private cCabec1      := "                    "
Private cCabec2      := "                    "
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private cTamanho     := "G"
Private cNomeprog    := "PLSR997" // Coloque aqui o nome do programa para impressao no cabecalho
Private nCaracter    := 18
Private aReturn      := { OemToAnsi(STR0004), 1, OemToAnsi(STR0005), 1, 1, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag		 := 01
Private wnrel		 := "PLSR997" // Coloque aqui o nome do arquivo usado para impressao em disco
Private nLimite		 := 220
Private cPerg        := "PLR997R"
Private cAlias       := "BM1"
Private cSintetico   := ""
Private nLi          := 0
Private nLinPag      := 58
Private cOper			:=	""
Private cEmpDe			:= 	""
Private cEmpAte			:= 	""
Private cConDe			:= 	""
Private cConAte			:= 	""
Private cSubDe			:= 	""
Private cSubAte			:= 	""
Private cMatDe			:= 	""
Private cMatAte			:= 	""
Private nListar			:=	0
Private nTipo			:=	0
Private aDesMes			:=  {}
Private lReembolso		:=	.T.

Private cPathSrvJ		:=  GETMV("MV_RELT")
Default lWeb			:= .F.
Default cmv_par12		:= 1 // Reembolso Sim(mv_par12==1)

// PE para Informes customizados, nestes casos não segue o restante da função
If ExistBlock("PLR997IR")
	aParPoe := {cmv_par01, cmv_par02, cmv_par03, cmv_par04, cmv_par05, cmv_par06,;
				cmv_par07, cmv_par08, cmv_par09, cmv_par10, cmv_par11,lWeb	,cPathRelW, cmv_par12}
	xRetPoe := ExecBlock("PLR997IR",.f.,.f., aParPoe )
	Return(xRetPoe)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa ambiente do relatorio somente top...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !PLSRelTop()
	Return .F.
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Verifica se o grupo de perguntas foi criado (U_UPDPLS70) junto com o patch desta FNC

If !lWeb
	If !(SX1->(dbSeek(cPerg)))
		MsgInfo(STR0006) //"Para a execução desta rotina é necessário a execução do compatibilizador U_UPDPLS70."
		return(nil)
	Else
		AjustaSX1(cPerg)
	Endif
Endif

If lWeb
	cNomeProg:=cFileName
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cAlias,cNomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,cTamanho,,.T.,.F.,,lWeb)
If  nLastKey == 27
	Return
Endif

If  lWeb
	
	SetPrintFile(wnrel)
EndIF

SetDefault(aReturn,cAlias)
If  nLastKey == 27
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza perguntas                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         				³
//³ mv_par01 // Operadora de                                       				³
//³ mv_par02 // Grupo de                                        				³
//³ mv_par03 // Grupo de ate                                       				³
//³ mv_par04 // Contrato de                                    					³
//³ mv_par05 // Contrato ate                                    				³
//³ mv_par06 // Sub-Contrato de                                  				³
//³ mv_par07 // Sub-Contrato ate                                                ³
//³ mv_par08 // Familia de                                      				³
//³ mv_par09 // Familia ate                                     				³
//³ mv_par10 // Ano de                                           				³
//³ mv_par11 // Analitico/sintetico ?                              				³
//³ mv_par12 // Apresenta Reembolso ?		                      				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


If lWeb .and. cmv_par01 # Nil
	cPerg := ""
	mv_par01 := cmv_par01
	mv_par02 := cmv_par02
	mv_par03 := cmv_par03
	mv_par04 := cmv_par04
	mv_par05 := cmv_par05
	mv_par06 := cmv_par06
	mv_par07 := cmv_par07
	mv_par08 := cmv_par08
	mv_par09 := cmv_par09
	mv_par10 := cmv_par10
	mv_par11 := cmv_par11
	mv_par12 := cmv_par12

Else
	Pergunte(cPerg,.F.)
Endif


cOper  		:= mv_par01
cEmpDe		:= mv_par02
cEmpAte		:= mv_par03
cConDe		:= mv_par04
cConAte		:= mv_par05
cSubDe		:= mv_par06
cSubAte		:= mv_par07
cMatDe		:= mv_par08
cMatAte		:= mv_par09
nAno    	:= mv_par10
nListar		:= mv_par11
lReembolso	:= mv_par12 == 1 // Reembolso Sim(mv_par12==1)

nMes    := 1

If  nMes <= 0
	nAno -= 1
	If  nMes == 0
		nMes := 1
	Else
		nMes += 12
	Endif
Endif
nMesIni := 01
nMesFim := 12
cMesIni := '01'
cMesFim := '12'
cAnoIni := cvaltochar(nAno)
cAnoFim := cvaltochar(nAno)

If Empty(cMvTitDeIR)
	cTitulo:=	STR0007+"-"+cAnoIni //"          INFORME DE PAGAMENTOS  "###" - "
Else
	cTitulo:=	cMvTitDeIR+"-"+cAnoIni // Titulo conforme parametro
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta descricao do cabecalho                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Lweb
	aDesMes := {"        Jan","        Fev","        Mar","        Abr","        Mai","        Jun",;
	"        Jul","        Ago","        Set","        Out","        Nov","        Dez"}

Else

	aDesMes := {"       Jan","       Fev","      Mar","      Abr","      Mai","      Jun",;
	"      Jul","      Ago","      Set","      Out","       Nov","       Dez"}
Endif
nPos1 := nMesIni
cAno  := substr(cAnoIni,3,2)
For nPos2 := 1 to 12
	cCabec1 += aDesMes[nPos1] + "/" + cAno
	nPos1 += 1
	If  nPos1 > 12
		nPos1 := 1
		cAno  := substr(cAnoFim,3,2)
	Endif
Next
cCabec1 += STR0008 //"         Total"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF lWeb
	wnrel:=cFileName
	aRet:=RunReport(cCabec1,cCabec2,cTitulo,lWeb,cPathRelW)
Else
	RptStatus({||aRet:= RunReport(cCabec1,cCabec2,cTitulo,lweb,cPathRelW) },cTitulo)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  aReturn[5]==1 .and. aRet[1]
	dbCommitAll()
	SET PRINTER TO
	IIF(!lWeb,OurSpool(wnrel),.t.)
Endif
MS_FLUSH()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  09/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(cCabec1,cCabec2,cTitulo,lWeb,cPathRelW)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRecDes := {}
Local aMes    := array(12)
Local nPos
Local nPos1
Local nPos2
Local nMes
Local cLinha
Local aRecTotDes:={}
Local aRecDetal	:={}
Local aRecReemb	:={}
Local cObs		:=""
Local nLinObs	:=0
Local aObs		:={}
Local nObs		:=0
Local nTotRec
Local nTotDes
Local cPict   := "@E 99,999,999.99"
Local cAntes  := ""
Local cDepois := ""
local lImp	:=.T.
Local nPos1i	:= 0
Local nPos2i	:= 0
Local nPos1E	:= 0
Local nPos2E	:= 0
Local nFor		:= 0
Local nItRem	:= 0
Local cLinha2	:= ""
Local lFinReem	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina os 12 meses                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMes := nMesIni
For nPos := 1 to 12
	If  nMes > 12
		nMes := 1
	Endif
	aMes[nPos] := nMes
	nMes += 1
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca as Informações para a Impressao do relatorio                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRecTotDes:=PLR997Fil(cOper,cEmpDe,cEmpAte,cConDe,cConAte,cSubDe,cSubAte,cMatDe,cMatAte,nAno,nTipo,nListar,lWeb,lReembolso)
aRecDes		:= aRecTotDes[1]
aRecDetal	:= aRecTotDes[2]
aRecReemb	:= IIf ( Len(aRecTotDes)>=3,aRecTotDes[3],{})

IF len(aRecDes)==0
	Return({.F.,STR0012,cPathSrvJ+wnrel+".##R"})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do relatorio                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nPos1 := 1 to len(aRecDes)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime cabecalho                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLinha := aRecDes[nPos1,1] + IIF(lweb,"",space(01)) + ;
	aRecDes[nPos1,2] + IIF(lweb,"",space(01)) + ;
	aRecDes[nPos1,3] + IIF(lweb,"",space(01)) + ;
	aRecDes[nPos1,4] + IIF(lweb,"",space(01)) + ;
	aRecDes[nPos1,5] + IIF(lweb,"",space(01))
	Do Case
		Case ! empty(aRecDes[nPos1,4]) .and. Empty(aRecDes[nPos1,5])
			If  lImp == .T.
				nLi     := 58
			Endif
			
			cLinha2:=""
			BA1->(DbSetOrder(1))
			BA1->(MsSeek(xFilial("BA1")+cOper+aRecDes[nPos1,1]+aRecDes[nPos1,4]+"T"))
			
			BA0->(DbSetOrder(1))
			BA0->(MsSeek(xFilial("BA0")+cOper))
			cLinha2  := ""
			cLinha2  := "Operadora: " + AllTrim(BA0->BA0_NOMINT) + Space(10) + "CNPJ: " + Transform(AllTrim(BA0->BA0_CGC), "@R 99.999.999/9999-99" )
			R997Linha(cLinha2,1,0,.T.)
			
			cLinha2:=""
			
			cObs := FS_OBSORC(cPathRelW,Lweb)
			nLinObs	:= MLCOUNT(cObs, , , )
			
			aObs	:= {}
			cObs:=R97EXMMO(@cObs)
			
			For nObs := 1 To nLinObs
				aADD(aObs,{MEMOLINE(cObs, , nObs, )})
			Next nObs
			
			For nObs := 1 To Len(aObs)
				cLinha2	:= allTrim(aObs[nObs,1]) //+CHR(13) + CHR(10)
				R997Linha(cLinha2,1,0,  iif(nObs=1,.T.,.f.))
			Next nObs
			
			cLinha  :=""
			cLinha  := STR0009 + cLinha + aRecDes[nPos1,1]+"."+aRecDes[nPos1,4]/*+" "+ Posicione("BA1",1,xFilial("BA1")+cOper+aRecDes[nPos1,1]+aRecDes[nPos1,4]+"T","BA1_NOMUSR")*/ + space(01) //".... Familia:    "
			cAntes  := iif(lweb," ", "     ")
			cDepois := iif(lweb,""," ")
			
		Case ! empty(aRecDes[nPos1,5])
			If aRecDes[nPos1,5]="00"
				lImp := .T.
			Endif
			cLinha  :=""
			cLinha  := STR0010 + cLinha +aRecDes[nPos1,4]+"."+aRecDes[nPos1,5]+" "+ Posicione("BA1",2,xFilial("BA1")+cOper+aRecDes[nPos1,1]+aRecDes[nPos1,4]+aRecDes[nPos1,5],"BA1_NOMUSR") + space(01) //"..... Usuario:   "
			cAntes  := iif(lweb," ", "     ")
			cDepois := ""
	EndCase
	R997Linha(cLinha,2,0,.T.)
	aTemMes := {0,0,0,0,0,0,0,0,0,0,0,0}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime receitas                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLinha  :=""
	cLinha  := cAntes + STR0011+" " + cDepois //"Total Pago     "
	nTotRec := 0
	For nPos2 := 9 to 20
		cLinha  += transform(aRecDes[nPos1,nPos2],cPict) + IIF(lweb,"",space(01))
		nTotRec += aRecDes[nPos1,nPos2]
	Next
	cLinha += transform(nTotRec   ,cPict) + IIF(lweb,"",space(01))
	
	R997Linha(cLinha,1,0,.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime despesas                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLinha  :="" //cAntes + "Iten  " + cDepois
	nTotDes := 0
	If nListar	== 2
		For nPos1i := 1 to len(aRecDetal)
			If nPos1i> len (aRecDetal)
				nPos1i:=20
				loop
			Endif
			iF aRecDetal[nPos1i,1] ==aRecDes[nPos1,1] .and. aRecDetal[nPos1i,2] ==aRecDes[nPos1,2] .and.;
				aRecDetal[nPos1i,3] ==aRecDes[nPos1,3].and. aRecDetal[nPos1i,4] ==aRecDes[nPos1,4].and. aRecDetal[nPos1i,5] ==aRecDes[nPos1,5]
				
				For nPos2i := 7 to 20//len(aRecDetal)
					If nPos2i==8
						loop
					endif
					If nPos2i>=9
						nTotDes := aRecDetal[nPos1i,nPos2i]
						cLinha += transform(nTotDes   ,cPict) + IIF(lweb,"",space(01))
					Else
						cLinha  += substr((aRecDetal[nPos1i,nPos2i]),1,20) + IIF(lweb,"",space(01))
					Endif
					
				Next
				R997Linha(cLinha,1,0,.F.)
				cLinha:=""
			Endif
		Next
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Reembolso do usuário atual (aRecDes) quando existir em aRecReemb	³
	//³ aRecDes[nPos1,1] == CODEMP													³
	//³ aRecDes[nPos1,2] == CONEMP													³
	//³ aRecDes[nPos1,3] == SUBCON													³
	//³ aRecDes[nPos1,4] == MATRIC													³
	//³ aRecDes[nPos1,5] == TIPREG													³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ5ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lReembolso
		nPos1E := aScan(aRecReemb,{|x| ( ;
			x[1] == aRecDes[nPos1,1] .and. ;
			x[2] == aRecDes[nPos1,2] .and. ;
			x[3] == aRecDes[nPos1,3] .and. ;
			x[4] == aRecDes[nPos1,4] .and. ;
			x[5] == aRecDes[nPos1,5])})
			
		If nPos1E > 0 .AND. !aRecReemb[nPos1E][8] // Se existe o mesmo usuario atual em reembolso e não foi impresso... imprime
			cLinha := ""
   			For nPos2E := 9 to 20
   			
   				cLinha := ""
				For nItRem := 1 To Len(aRecReemb[nPos1E,nPos2E])
					cLinha := "REEMBOLSO -> " +Space(04)+ "MÊS: " + STRZERO(nPos2E-8,2)									+ Space(08)
					cLinha += "Prestador: " 		+ AllTrim(aRecReemb[nPos1E,nPos2E,nItRem,01])							+ Space(08)
					If LEN(Alltrim(aRecReemb[nPos1E,nPos2E,nItRem,02])) <= 11
						cLinha += "CPF: " 				+ Transform(aRecReemb[nPos1E,nPos2E,nItRem,02], "@R 999.999.999-99")		+ Space(08)
					Else
						cLinha += "CNPJ: " 				+ Transform(aRecReemb[nPos1E,nPos2E,nItRem,02], "@R 99.999.999/9999-99")	+ Space(08)
					EndIf
					cLinha += "Vlr. Pago: " 		+ Transform(aRecReemb[nPos1E,nPos2E,nItRem,03],cPict)					+ Space(08)
					cLinha += "Vlr. Reembolsado: " 	+ Transform(aRecReemb[nPos1E,nPos2E,nItRem,04],cPict)					+ Space(08)						
					R997Linha(cLinha,1,0,.F.)
				Next nItRem
				
			Next nPos2E
			aRecReemb[nPos1E][8] := .T. //Impresso
		
		EndIf
		
		// Se o proximo item em aRecDes não for a mesma familia, imprimo o que resta no final da pagina.		
		If  LEN(aRecDes) >= nPos1+1 .AND.					;
			(aRecDes[nPos1,1] <> aRecDes[nPos1+1,1] .OR. 	;
			aRecDes[nPos1,2] <> aRecDes[nPos1+1,2] .OR. 	;
			aRecDes[nPos1,3] <> aRecDes[nPos1+1,3] .OR. 	;
			aRecDes[nPos1,4] <> aRecDes[nPos1+1,4])
			
			lFinReem := .T.
		ElseIf LEN(aRecDes) == nPos1
			lFinReem := .T.
		Else
			lFinReem := .F.
		EndIf
			
		If lFinReem
		    For nFor := 01 to 10
			    // Se existir familia verifico todos que não foram impressos
				nPos1E := aScan(aRecReemb,{|x| ( ;
					x[1] == aRecDes[nPos1,1] .and. ;
					x[2] == aRecDes[nPos1,2] .and. ;
					x[3] == aRecDes[nPos1,3] .and. ;
					x[4] == aRecDes[nPos1,4] .and. ;
					x[8] == .F.)})				
				
				If nPos1E > 0
				
					cLinha  :=""
					cLinha  := STR0010 + cLinha +aRecReemb[nPos1E,4]+"."+aRecReemb[nPos1E,5]+" "+ Posicione("BA1",2,xFilial("BA1")+cOper+aRecReemb[nPos1E,1]+aRecReemb[nPos1E,4]+aRecReemb[nPos1E,5],"BA1_NOMUSR") + space(01) //"..... Usuario:   "
					R997Linha(cLinha,2,0,.T.)
			
					cLinha := ""
		   			For nPos2E := 9 to 20
		   			
		   				cLinha := ""
						For nItRem := 1 To Len(aRecReemb[nPos1E,nPos2E])
							cLinha := "REEMBOLSO -> " +Space(04)+ "MÊS: " + STRZERO(nPos2E-8,2)									+ Space(08)
							cLinha += "Prestador: " 		+ AllTrim(aRecReemb[nPos1E,nPos2E,nItRem,01])							+ Space(08)
							If LEN(Alltrim(aRecReemb[nPos1E,nPos2E,nItRem,02])) <= 11
								cLinha += "CPF: " 				+ Transform(aRecReemb[nPos1E,nPos2E,nItRem,02], "@R 999.999.999-99")		+ Space(08)
							Else
								cLinha += "CNPJ: " 				+ Transform(aRecReemb[nPos1E,nPos2E,nItRem,02], "@R 99.999.999/9999-99")	+ Space(08)
							EndIf
							cLinha += "Vlr. Pago: " 		+ Transform(aRecReemb[nPos1E,nPos2E,nItRem,03],cPict)					+ Space(08)
							cLinha += "Vlr. Reembolsado: " 	+ Transform(aRecReemb[nPos1E,nPos2E,nItRem,04],cPict)					+ Space(08)						
							R997Linha(cLinha,1,0,.F.)
						Next nItRem
						
					Next nPos2E
					aRecReemb[nPos1E][8] := .T. //Impresso
				
				EndIf
			Next nFor
			
		EndIf	

	EndIf
	If !EMPTY(cMvPLSMDIR)
		cLinha  := cMvPLSMDIR
		R997Linha(cLinha,2,0,.T.)
	EndIf
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return({.T.,"",cPathSrvJ+wnrel+".##R"})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R997Linha ³ Autor ³                      ³ Data ³ 17/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Imprime linha de detalhe                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function R997Linha(cLinha,nAntes,nApos,lCabec)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declara variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL i
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas antes                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to nAntes
	nli++
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lCabec .and. nli > nLinPag
	nli := Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,15,18))
	nli++
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime linha de detalhe                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nLi, 0 pSay cLinha

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salta linhas apos                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 to nApos
	nli++
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_OBSORC    ³ Autor ³                  ³ Data 28/09/2011  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função para a Exibição da Observação no Relatorio          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FS_OBSORC(cPathRelW,Lweb)

Local cEnvServ := GetEnvServer()
Local cDirRaiz 	:= Upper(GetPvProfString(cEnvServ, "RootPath", "C:\MP811\Protheus_Data", GetADV97())) 
//Local cdirweb	:= getWebDir() + getSkinPls() + "\relatorios\"
Local cNomArq	:= ""
Local cTxtOrc := ""
//Local cNomArq2	:=""

If SubString (cDirRaiz,Len(cDirRaiz),Len(cDirRaiz)) == "\"
	cNomArq := cDirRaiz + "obsimprenda.txt"
Else
	cNomArq := cDirRaiz + "\obsimprenda.txt"
EndIf

/*If !EMPTY(cNomArq) .AND. Lweb
If SubString (cDirRaiz,Len(cDirRaiz),Len(cDirRaiz)) == "\"
	cNomArq := cPathRelW + "obsimprenda.txt"
Else
	cNomArq := cPathRelW + "\obsimprenda.txt"
EndIf
Endif*/ 


If !EMPTY(cNomArq) .AND. Lweb
	cNomArq :=cPathRelW+ "obsimprenda.txt"
Endif 

cTxtOrc := MemoRead(cNomArq)

Return (cTxtOrc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Microsiga           º Data ³  18/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria as perguntas dos parametros do Relatorio no SX1       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg)
  
PutSX1( cPerg, "12", "Apresenta Reembolso ?","Apresenta Reembolso ?","Apresenta Reembolso ?","mv_cvc","N",01,00,02,"C","","","","","mv_par12","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",,,)

Return


