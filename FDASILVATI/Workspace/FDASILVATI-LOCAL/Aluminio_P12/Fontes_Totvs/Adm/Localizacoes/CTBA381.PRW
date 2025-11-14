#INCLUDE "ctba381.ch" 
#Include "PROTHEUS.Ch"


#DEFINE MAX_LINHA		999

// 17/08/2009 -- Filial com mais de 2 caracteres

Static aFormBatch:={}
Static nQtdEntid
Static _lDefTopCTB	:= IfDefTopCTB()

// TRADUÇÃO RELEASE P10 1.2 - 21/07/08 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CTBA381  ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 22.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo da Variacao Monetaria                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA381(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA381()
                      
Local nOpca := 0
Local aSays := {}, aButtons := {}
Local aCols := {}
Local lCC	:= .F.
Local lIT	:= .F.
Local lCL	:= .F.
Local lMV	:= .F.
Local lEC05 	:= .T.
Local lEC06 	:= .T.
Local lEC07 	:= .T.
Local lEC08 	:= .T.
Local lEC09 	:= .T.
Local aRespEnt 	:= {}

Private cCadastro := STR0001 //"Calculo da Variacao Monetaria"
Private cSeqCorr  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta pergunta 04, desabiltando-a para o Chile.		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "CHI"
	AlteraSX1()
	AjustaCT5()
EndIf

If cPaisLoc == "BRA"
	AjustaCT5B()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Data de Apuracao                                 ³
//³ mv_par02 // Numero do Lote			                         ³
//³ mv_par03 // Numero do SubLote		                         ³
//³ mv_par04 // Numero do Documento                              ³
//³ mv_par05 // Cod. Historico Padrao                            ³
//³ mv_par06 // Da Conta  		        				         ³
//³ mv_par07 // Ate a Conta                             		 ³
//³ mv_par08 // Moeda Base                                       ³
//³ mv_par09 // Tipo de Saldo 				                     ³
//³ mv_par10 // Desmembra Lcto    			                     ³
//³ mv_par11 // Considera Criterio - Moeda / Plano de Contas     ³
//³ mv_par12 // Taxa de conversao informada                      ³
//³ mv_par13 // Considera Custo					                 ³
//³ mv_par14 // Considera Item				                     ³
//³ mv_par15 // Considera ClVl				                     ³
//³ mv_par16 // Metodo de Variacao 				                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Pergunte("CT381A",.T.)

	If nQtdEntid == NIL
		nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf

	If nQtdEntid > 4
		dbSelectArea("CV0")
		If FieldPos("CV0_ECVM") <= 0 .or. FieldPos("CV0_ECRED") <= 0
			MsgAlert("Verifique a criação dos campos CVO_ECVM e CV0_ECRED !","Contate o Administrador.")	//"Verifique a criação dos campos CTH_CLVM e CTH_CLRED !"#"Contate o Administrador."
			lEC05 := .F.
			lEC06 := .F.
			lEC07 := .F.
			lEC08 := .F.
			lEC09 := .F.
		EndIf
	EndIf
	
	If nQtdEntid > 4 .And. lEC05
		aRespEnt := Ct381Entid(nQtdEntid-4) //4 entidades bases : Conta / CC / Item / Classe de Valor
	EndIf

    Ct381Moedas(aCols) 

	AADD(aSays, STR0002) //"O programa objetiva apurar a diferenca cambial (Variacao Monetaria) das moedas fortes."
	AADD(aSays, STR0003) //"O Criterio de conversao e informado no cadastro da propria moeda, podendo ser"
	AADD(aSays, STR0004) //"confirmado na rotina de acordo com os parametros. Os criterios existentes sao :"
	AADD(aSays, STR0005) //"Medio - a taxa simples entre as cotacoes diarias do periodo."
	AADD(aSays, STR0006) //"Mensal - a taxa do ultimo dia do mes ou do periodo contabil."
	AADD(aSays, STR0007) //"Diario - taxa no dia do efetivo lancamento contabil."
	AADD(aSays, STR0008) //"Informado - taxa a ser utilizada e informada."

	AADD(aButtons, { 5,.T., 	{|| (Pergunte("CT381A",.T. ),If(nQtdEntid > 4 .And. lEC05, Ct381Entid(nQtdEntid-4), NIL),Ct381Moedas(aCols), .T.) } } )
	AADD(aButtons, { 1,.T., 	{|| nOpca:= 1, If( ConaOk(),FechaBatch(), nOpca:=0 ) }} )
	AADD(aButtons, { 2,.T., 	{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )

	lCC	:= IF(MV_PAR13 == 1,.T.,.F.)
	lIT	:= IF(MV_PAR14 == 1,.T.,.F.)
	lCL	:= IF(MV_PAR15 == 1,.T.,.F.)

	If nOpca == 1
		If FindFunction("CTBSERIALI")
			If !CTBSerialI("CTBPROC","OFF")
				Return
			Endif
		EndIf
		Processa({|lEnd| Ct381Proc(aCols,lCC,lIT,lCL,lEC05,lEC06,lEC07,lEC08,lEC09,aRespEnt)})
		If FindFunction("CTBSERIALI")
			CtbSerialF("CTBPROC","OFF")
		EndIF
	EndIf
Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ca381Proc ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 22.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recalculo valor lanc moeda forte                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ca381Proc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONA381                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ct381Proc(aCols,lCC,lIT,lCl,lEC05,lEC06,lEC07,lEC08,lEC09,aRespEnt)

Local cAliasQry, lRet := .F.
Local cHistorico 	:= ""
Local bHistorico
Local aFormat 		:= {}
Local nSaldo, nSal1C, nSalMd, nCols, nCol
Local cDoc := MV_PAR04
Local CTF_LOCK		:= 0
Local cLinha 		:= StrZero( 1, Len(CT2->CT2_LINHA) ) //"001"
Local cSeqLan  		:= StrZero( 0, Len(CT2->CT2_SEQLAN) )  //"000"
Local nTamSeq  		:= TamSx3("CT2_SEQLAN")[1]
Local nValorLanc	:= 0
Local cContaRed		:= "", cTipo
Local cHistPad		:= ""
Local cCustoDeb     := ""
Local cCustoCrd     := ""
Local cItemDeb      := ""
Local cItemCrd      := ""
Local cDescricao    := ""
Local cTpSald       := ""
Local lVariacao     := .F.
Local lFirst 		:= .T.
Local lAtSldBase	:= Iif(GetMv("MV_ATUSAL")== "S",.T.,.F.)
Local cCriter, nTaxa := 0, aMedias := CtbMedias(FirstDay(mv_par01), LastDay(mv_par01))
Local cDebito := ""
Local cCredito := ""
Local cMoedas := ""
Local cEmpOri		:= cEmpAnt
Local cFilOri		:= cFilAnt
Local cCriterio := ""
Local cSeqHist  := ""
Local nSldMoeda := 0.00
Local nSldMoedForte := 0.00
Local aCampos := {}
Local cLote		:= CriaVar("CT2_LOTE")
Local cArquivo
Local cPadrao
Local lHead		:= .F.					// Ja montou o cabecalho?
Local lPadrao
Local lAglut
Local nTotal	:=0
Local nHdlPrv	:=0
Local nBytes	:=0
Local nHdlImp
Local nTamArq
Local nTamLinha := Iif(Empty(mv_par06),512,mv_par06)
Local cMensagem	:= ""
Local nMoeda	:= Val(mv_par08)
Local aColsOri
Local nValorAux		:= 0
Local cFiltro		:= ""
Local cIndex		:= ""
Local cOrder		:= ""
Local cArqTMP		:= ""
Local cContaVar		:= ""
Local cCustoRed		:= ""
Local cCustoVM		:= ""
Local cItemRed		:= ""
Local cItemVM		:= ""
Local cClVlRed		:= ""
Local cClVLVM		:= ""
Local cOrdem		:= "1"

Local cFilCT1		:= ""
Local cFilCTT		:= ""
Local cFilCTD		:= ""
Local cFilCTH		:= ""
Local cFilCT7		:= ""
Local cFilCT3		:= ""
Local cFilCT4		:= ""
Local cFilCTI		:= ""
Local nVlrLctCT3	:=3
Local nVlrLctCTI	:=1
Local nVlrLctCT4	:=2
Local nVlrLctCT7	:=4
Local aVlrLct 
Local nX
Local cContaReg 	:=	""
Local lTrueDoc
Local __lCusto		:= .F. //CtbMovSaldo("CTT") .and. mv_par13 == 1 .and. lCC
Local __lItem	  	:= .F. //CtbMovSaldo("CTD") .and. mv_par14 == 1 .and. lIT
Local __lCLVL	  	:= .F. //CtbMovSaldo("CTH") .and. mv_par15 == 1 .and. lCL

Local nLinha    := 1

Local cMoedaForte	:= GetMv("MV_CTBMFOR",.F.,"")
Local nMoedPos	:= 0
Local nSldMoedBs	:= 0
Local nQuantas 		:= CtbMoedas()
Local cMoedaRef	:= ""
Local cMoedaVar	:= ""
Local nTaxaVar    := 0.00
Local nTaxaCorr    := 0.00
Local nSldMoedUSD  := 0.00
Local aTravas		:= {}

Local cContaDeb := ""
Local cContaCrd := ""
Local cClVlDeb  := ""
Local cClVlCrd  := ""
Local nTamDec   := TamSX3("CT2_VALOR")[2]
Local lGrvMFort	:= .F.
Local nVlConta	:= 0
Local nVlCusto	:= 0
Local nVlItem	:= 0 
Local cConta :=""
Local cCusto :=""
Local cItem :=""
Local aEntid := Ctb381OEnt()
Local aSaldos := {}
Local aSldMoed := {}
Local nCtrlAsld := {}

 

//---
Local cFilCV0		:= ""
Local bTmpSeek
Local bTmpWhile
//variaveis para contemplar novas entidades contabeis
Local cPlanoEC05,cPlanoEC06,cPlanoEC07,cPlanoEC08,cPlanoEC09
Local cEC05Atu,cEC06Atu,cEC07Atu,cEC08Atu,cEC09Atu
Local cEC05VM,cEC06VM,cEC07VM,cEC08VM,cEC09VM
Local cEC05Red,cEC06Red,cEC07Red,cEC08Red,cEC09Red
Local __lEC05,__lEC06,__lEC07,__lEC08,__lEC09
Local cCodCubo := " "
Local aEntidades, cCodEntid, aOutros
Local nSldCt7:=0


//entidades de custo
DEFAULT lCC 		:= .F.
DEFAULT lIT 		:= .F.
DEFAULT lCL			:= .F.
//novas entidades serao consideradas
DEFAULT lEC05		:= .F.
DEFAULT lEC06		:= .F.
DEFAULT lEC07		:= .F.
DEFAULT lEC08		:= .F.
DEFAULT lEC09		:= .F.
DEFAULT aRespEnt 	:= {}
//--

//sempre testar depois da chamada ctb381OEnt()
If Empty(aEntid)
	aEntid := NIL
EndIf

mv_par17 := "03"

__lCusto	:= CtbMovSaldo("CTT") .and. lCC
__lItem	  	:= CtbMovSaldo("CTD") .and. lIT
__lCLVL	  	:= CtbMovSaldo("CTH") .and. lCL
//verificar se sera considerado novas entidades contabeis
__lEC05		:= lEC05 .and. ( Len(aRespEnt) >= 1 .And. aRespEnt[1] )
__lEC06		:= lEC06 .and. ( Len(aRespEnt) >= 2 .And. aRespEnt[2] )
__lEC07		:= lEC07 .and. ( Len(aRespEnt) >= 3 .And. aRespEnt[3] )
__lEC08		:= lEC08 .and. ( Len(aRespEnt) >= 4 .And. aRespEnt[4] )
__lEC09		:= lEC09 .and. ( Len(aRespEnt) >= 5 .And. aRespEnt[5] )

If nQtdEntid > 4 .And. (__lEC05 .OR. __lEC06 .OR. __lEC07 .OR. __lEC08 .OR. __lEC09)
	Ct381Plano( @cPlanoEC05,@cPlanoEC06,@cPlanoEC07,@cPlanoEC08,@cPlanoEC09 )
EndIf

aCampos = { { "TRB_DATA"	,"D", TamSX3("CT2_DATA")[1]		,TamSX3("CT2_DATA")[2]		},;
{ "TRB_LOTE" 	,"C", TamSX3("CT2_LOTE")[1]		,TamSX3("CT2_LOTE")[2]		},;
{ "TRB_SBLOTE"	,"C", TamSX3("CT2_SBLOTE")[1]	,TamSX3("CT2_SBLOTE")[2]	},;
{ "TRB_DOC"		,"C", TamSX3("CT2_DOC")[1]		,TamSX3("CT2_DOC")[2]		},;
{ "TRB_LINHA"	,"C", TamSX3("CT2_LINHA")[1]	,TamSX3("CT2_LINHA")[2]		},;
{ "TRB_FILORI"	,"C", TamSX3("CT2_FILORI")[1]	,TamSX3("CT2_FILORI")[2]	},;
{ "TRB_EMPORI"	,"C", TamSX3("CT2_EMPORI")[1]	,TamSX3("CT2_EMPORI")[2]	},;
{ "TRB_DC"		,"C", TamSX3("CT2_DC")[1]		,TamSX3("CT2_DC")[2]		},;
{ "TRB_DEBITO"	,"C", TamSX3("CT2_DEBITO")[1]	,TamSX3("CT2_DEBITO")[2]	},;
{ "TRB_CREDIT"	,"C", TamSX3("CT2_CREDIT")[1]	,TamSX3("CT2_CREDIT")[2]	},;
{ "TRB_MOEDLC"	,"C", TamSX3("CT2_MOEDLC")[1]	,TamSX3("CT2_MOEDLC")[2]	},;
{ "TRB_VALOR"	,"N", TamSX3("CT2_VALOR")[1]	,TamSX3("CT2_VALOR")[2]		},;
{ "TRB_MOEDAS"	,"C", TamSX3("CT2_MOEDAS")[1]	,TamSX3("CT2_MOEDAS")[2]	},;
{ "TRB_HP"		,"C", TamSX3("CT2_HP")[1]		,TamSX3("CT2_HP")[2]		},;
{ "TRB_CCD"		,"C", TamSX3("CT2_CCD")[1]		,TamSX3("CT2_CCD")[2]		},;
{ "TRB_CCC"		,"C", TamSX3("CT2_CCC")[1]		,TamSX3("CT2_CCC")[2]		},;
{ "TRB_ITEMD"	,"C", TamSX3("CT2_ITEMD")[1]	,TamSX3("CT2_ITEMD")[2]		},;
{ "TRB_ITEMC"	,"C", TamSX3("CT2_ITEMC")[1]	,TamSX3("CT2_ITEMC")[2]		},;
{ "TRB_CLVLDB"	,"C", TamSX3("CT2_CLVLDB")[1]	,TamSX3("CT2_CLVLDB")[2]	},;
{ "TRB_CLVLCR"	,"C", TamSX3("CT2_CLVLCR")[1]	,TamSX3("CT2_CLVLCR")[2]	},;
{ "TRB_HIST"	,"C", TamSX3("CT2_HIST")[1]		,TamSX3("CT2_HIST")[2]		},;
{ "TRB_SEQHIS"	,"C", TamSX3("CT2_SEQHIS")[1]	,TamSX3("CT2_SEQHIS")[2]	},;
{ "TRB_TPSALD"	,"C", TamSX3("CT2_TPSALD")[1]	,TamSX3("CT2_TPSALD")[2]	},;
{ "TRB_SEQLAN"	,"C", TamSX3("CT2_SEQLAN")[1]	,TamSX3("CT2_SEQLAN")[2]	},;
{ "TRB_CRITER"	,"C", TamSX3("CT2_CRITER")[1]	,TamSX3("CT2_CRITER")[2]	},;
{ "TRB_ORIGEM"	,"C", TamSX3("CT2_ORIGEM")[1]	,TamSX3("CT2_ORIGEM")[2]	},;
{ "TRB_ROTINA"	,"C", TamSX3("CT2_ROTINA")[1]	,TamSX3("CT2_ROTINA")[2]	},;
{ "TRB_VLR01"	,"N", TamSX3("CT2_VLR01")[1]	,TamSX3("CT2_VLR01")[2]		},;
{ "TRB_VLR02"	,"N", TamSX3("CT2_VLR02")[1]	,TamSX3("CT2_VLR02")[2]		},;
{ "TRB_VLR03"	,"N", TamSX3("CT2_VLR03")[1]	,TamSX3("CT2_VLR03")[2]		},;
{ "TRB_VLR04"	,"N", TamSX3("CT2_VLR04")[1]	,TamSX3("CT2_VLR04")[2]		},;
{ "TRB_VLR05"	,"N", TamSX3("CT2_VLR05")[1]	,TamSX3("CT2_VLR05")[2]		} }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Cierra el TRB si ha quedado abierto (Ariel 09/07/04)
If Select( "TRB" ) != 0
	TRB->( dbCloseArea() )
EndIf

cNomArq := CriaTrab(aCampos)
dbUseArea( .T.,, cNomArq,"TRB", if(.T. .OR. .F., !.F., NIL), .F. )


// Sub-Lote somente eh informado se estiver em branco
mv_par03 := If(Empty(GetMV("MV_SUBLOTE")), mv_par03, GetMV("MV_SUBLOTE"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Antes de iniciar o processamento, verifico os parametros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case Empty(mv_par01) // Data de referencia nao preenchida.
		Help(" ",1,"NOCTBDTLP")
	Case Empty(mv_par02)	// Lote nao preenchido
		Help(" ",1,"NOCT280LOT")
	Case Empty(mv_par03) // Sub Lote nao preenchido
		Help(" ",1,"NOCTSUBLOT")
	Case Empty(mv_par04) .and. cPaisLoc <> "CHI"	// Documento nao preenchido.
		Help(" ",1,"NOCT280DOC")
	Case Empty(mv_par05) // Historico Padrao nao preenchido
		Help(" ",1,"CTHPVAZIO")
	Case Empty(mv_par06) .And. Empty(mv_par07)// Rateio inicial e final nao preenchidos.
		Help(" ",1,"NOCT280RT")
	Case Empty(mv_par08)	//Se o codigo da moeda base estiver em branco
		Help(" ",1,"NOCTMOEDA")
	Case Empty(mv_par09) // Tipo de saldo nao preenchido
		Help(" ",1,"NO280TPSLD")
	OtherWise
		lRet := .T.
EndCase
                                        
If lRet	//Verificar se o calendario esta aberto
	lRet	:= CtbValiDt(1,mv_par01,,mv_par09)
EndIf

If lRet
	//A moeda nao podera ser preenchida com '01', pois nao existem os campos CT1_CVD01 e CT1_CVC01
	If mv_par08 == '01' .and. !(cPaisLoc $ "BOL|URU")
		lRet  := .F.
		cMensagem	:= STR0016	//"Moeda nao podera ser '01', pois os campos CT1_CVD01 e CT1_CVC01 nao existem."
		MsgAlert(cMensagem)
	EndIf
EndIf

If lRet // Parametros validos, posiciona o CT8 (Historico padrao)
	dbSelectArea("CT8")
	dbSetOrder(1)
	If !dbSeek(xFilial("CT8")+mv_par05)
		//Historico Padrao nao existe no cadastro.
		Help(" ",1,"CT280NOHP")
		lRet := .F.
	Else
		cHistorico := ""
		If CT8->CT8_IDENT == 'C'
			cHistorico := CT8->CT8_DESC
			// Bloco para retornar a conta origem no historico
			bHistorico := {	||	Alltrim(cHistorico) + " " + StrZero(Month(mv_par01),2)+"/"+;
			StrZero(Year(mv_par01),4) }
		Else
			aFormat := {}
			While !Eof() .And. CT8->CT8_HIST == mv_par05 .And. CT8->CT8_IDENT == 'I'
				Aadd(aFormat,CT8->CT8_DESC)
				dbSkip()
			Enddo
			cHistorico := MSHGetText(aFormat)
			bHistorico := {||AllTrim(cHistorico)}
		Endif
	Endif
Endif


If lRet .AND. MV_PAR16 == 2 // VARIACAO NA MOEDA FORTE
	//VERIFICA SE O CAMPO CT1_MOEDVM EXISTE E ESTA SENDO USADO
	// TODO CINTIA: TRANSFORMAR TEXTO EM STRxxxx
	If CT1->(FieldPos("CT1_MOEDVM")) == 0
		ApMsgInfo(STR0017,STR0018)
		lRet := .F.
	Elseif ! X3USADO("CT1_MOEDVM")
		ApMsgInfo(STR0019,STR0018)
		lRet := .F.
	Endif
Endif                    

If ! lRet
	Return
EndIf

////////////////////////////
//  - DAVI - Bops 133395 -//
////////////////////////////
CTP->(DbSetOrder(1))

dbSelectArea("CT1")
dbSetOrder(1)
cFilCT1   := xFilial("CT1")
dbSelectArea("CTT")
dbSetOrder(1)
cFilCTT	  := xFilial("CTT")
dbSelectArea("CTD")
dbSetOrder(1)
cFilCTD   := xFilial("CTD")
dbSelectArea("CTH")
dbSetOrder(1)
cFilCTH	  := xFilial("CTH")

dbSelectArea("CT7")
cFilCT7		:= xFilial("CT7")
dbSelectArea("CT3")
cFilCT3		:= xFilial("CT3")
dbSelectArea("CT4")
cFilCT4		:= xFilial("CT4")
dbSelectArea("CTI")
cFilCTI		:= xFilial("CTI")
dbSelectArea("CV0")
cFilCV0		:= xFilial("CV0")

DbSelectArea("CTO")
dbSetOrder(1)

aColsOri := Aclone(aCols)
///////////////////////////////////////////////////////////////////////////////////////
aCampos := {}
//aAdd( aCampos, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO,SX3->X3_DECIMAL } )
aAdd( aCampos, { "CONTA", "C", TamSX3("CT1_CONTA")[1],0 } )
aAdd( aCampos, { "CUSTO", "C", TamSX3("CTT_CUSTO")[1],0 } )
aAdd( aCampos, { "ITEM" , "C", TamSX3("CTD_ITEM")[1] ,0 } )
aAdd( aCampos, { "CLVL" , "C", TamSX3("CTH_CLVL")[1] ,0 } )
aAdd( aCampos, { "ORDEM", "C", 1                     ,0 } )
aAdd( aCampos, { "TABELA","C", 3                     ,0 } )
For nCols := 1 to Len(aCols)
	aAdd( aCampos, { "VLR"+aCols[nCols][1], "N", 17                    ,2 } )
Next

cArqTmp		:= CriaTrab( aCampos, .t. )
dbUseArea( .t., __LocalDriver, cArqTmp, "TMP", .f., .f. )

IndRegua( "TMP", cArqTmp, "CONTA+ORDEM+CUSTO+ITEM+CLVL", , , "Indexando Temporario..." )
dbClearIndex()
dbSelectArea( "TMP" )
dbSetIndex(cArqTmp+OrdBagExt())
dbSetOrder(1)
//DEFINE OS CUBOS PARA CADA ENTIDADE ADICIONAL
If nQtdEntid > 4 .And. (__lEC05 .OR. __lEC06 .OR. __lEC07 .OR. __lEC08 .OR. __lEC09)
	If __lEC09
		cCodCubo := "09"
	ElseIf __lEC08
		cCodCubo := "08"
	ElseIf __lEC07
		cCodCubo := "07"
	ElseIf __lEC06
		cCodCubo := "06"
	ElseIf __lEC05
		cCodCubo := "05"
	Else
		cCodCubo := " "
	EndIf
EndIf

///////////////////////////////////////////////////////////////////////////////////////
#IFDEF TOP
	If TcSrvType() != "AS/400"
	
 		If Empty(cCodCubo)
	
			cAlias	:= "QRYTMP"
	
			cQuery := "SELECT CT7_CONTA CONTA , '' CUSTO , '' ITEM , '' CLVL "
			cQuery += " ,'4' ORDEM , 'CT7' TABELA , CT1_CTAVM CTAVM , CT1_CTARED CTARED , '' CCVM "
			cQuery += " ,'' CCRED , '' ITVM , '' ITRED  , '' CLVM ,'' CLRED "
	
			//Variação Monetaria Negativa
			If cPaisLoc == "PER
				cQuery += " ,CT1_NORMAL NORMAL,CT1_CTAVMN CTAVMN , CT1_CTARDN CTARDN , ''  CCVMN , '' CCRDN "
				cQuery += " ,'' ITVMN , '' ITRDN , '' CLVMN , '' CLRDN "
			EndIf
					
			If MV_PAR16 == 2 
				cQuery += ", CT1.CT1_MOEDVM MOEDVM "
			EndIf  
	        
			cQuery += " FROM "+RetSqlName("CT7")+" CT7, "+RetSqlName("CT1")+" CT1 "
			cQuery += " WHERE CT7.CT7_FILIAL = '"+xFilial("CT7")+"' "
			cQuery += " AND CT7.CT7_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
			
			If MV_PAR16 == 1
				cQuery += " AND CT7_MOEDA IN ('01','"+mv_par08+"') "
			Endif
			
			cQuery += " AND CT7_DATA <= '"+DTOS(mv_par01)+"' "
			cQuery += " AND CT7_TPSALD = '"+mv_par09+"' "
			cQuery += " AND CT7.D_E_L_E_T_ = '' "
			cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
			cQuery += " AND CT1.CT1_CONTA = CT7.CT7_CONTA "
			cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
	
			If MV_PAR16 == 2
				cQuery += " AND CT1.CT1_MOEDVM = '"+mv_par08+"'"
			Endif
	        
			cQuery += " AND CT1.D_E_L_E_T_ = '' "
			cQuery += " GROUP BY CT7_CONTA"
			cQuery += " ,CT1_CTAVM,CT1_CTARED "		
			
			//Variação Monetaria Negativa
			If cPaisLoc == "PER"
				cQuery += " ,CT1_NORMAL,CT1_CTAVM,CT1_CTARED  ,CT1_CTAVMN,CT1_CTARDN "
			endIf
	
			If MV_PAR16 == 2
				cQuery += ", CT1_MOEDVM "
			EndIf
	        
	
			If __lCusto
				cQuery += " UNION "
				cQuery += " SELECT CT3_CONTA CONTA ,CT3_CUSTO CUSTO,'' ITEM,'' CLVL, '3' ORDEM, 'CT3' TABELA "
				cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED "
				cQuery += " ,CTT_CCVM CCVM, CTT_CCRED CCRED "			
				cQuery += " ,'' ITVM,'' ITRED,'' CLVM,'' CLRED"
				
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN CTAVMN,CT1_CTARDN CTARDN "
					cQuery += " ,CTT_CCVMN CCVMN, CTT_CCRDN CCRDN "
					cQuery += " ,'' ITVMN , '' ITRDN , '' CLVMN , '' CLRDN"
				endIf
	
				If MV_PAR16 == 2
					cQuery += ", CT1.CT1_MOEDVM MOEDVM "
				Endif
	           
				cQuery += " FROM "+RetSqlName("CT3")+" CT3, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1, "+RetSqlName("CT7")+" CT7 "
				cQuery += " WHERE CT3.CT3_FILIAL = '"+xFilial("CT3")+"' "
				cQuery += " AND CT3.CT3_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	
				If MV_PAR16 == 1
					cQuery += " AND CT7_MOEDA IN ('01','"+mv_par08+"') "
				Endif      
				
				cQuery += " AND CT3_DATA <= '"+DTOS(mv_par01)+"' "
				cQuery += " AND CT3_TPSALD = '"+mv_par09+"' "
				cQuery += " AND CT3.D_E_L_E_T_ = '' "
				cQuery += " AND CTT.CTT_FILIAL = '"+xFilial("CTT")+"' "
				cQuery += " AND CTT.CTT_CUSTO = CT3.CT3_CUSTO "
				cQuery += " AND CTT.CTT_CLASSE = '2' AND CTT.CTT_CCVM <> '' "
				cQuery += " AND CTT.D_E_L_E_T_ = '' "
				cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
				cQuery += " AND CT1.CT1_CONTA = CT3.CT3_CONTA "
				cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
	
				If MV_PAR16 == 2
					cQuery += " AND CT1.CT1_MOEDVM = '"+mv_par08+"'"
				Endif
	           			
				cQuery += " AND CT1.D_E_L_E_T_ = '' "
				cQuery += " GROUP BY CT3_CONTA,CT3_CUSTO "
				cQuery += " ,CT1_CTAVM,CT1_CTARED "		
				cQuery += " ,CTT_CCVM,CTT_CCRED " 
				
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN,CT1_CTARDN "
					cQuery += " ,CTT_CCVMN,CTT_CCRDN "
					cQuery += " ,CTT_CCVMN,CTT_CCRDN "
				endIf
				If MV_PAR16 == 2
					cQuery += ", CT1_MOEDVM "
				EndIf
			EndIf
	
	
			If __lItem
				cQuery += " UNION "
				cQuery += " SELECT CT4_CONTA CONTA ,CT4_CUSTO CUSTO,CT4_ITEM ITEM,'' CLVL,'2' ORDEM, 'CT4' TABELA "
				cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED "
				cQuery += " ,CTT_CCVM CCVM, CTT_CCRED CCRED "		
				cQuery += " ,CTD_ITVM ITVM,CTD_ITRED ITRED "
				cQuery += " ,'' CLVM,'' CLRED "
	
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN CTAVMN, CT1_CTARDN CTARDN "
					cQuery += " ,CTT_CCVMN CCVMN, CTT_CCRDN CCRDN "
					cQuery += " ,CTD_ITVMN ITVMN,CTD_ITRDN ITRDN "
					cQuery += " , '' CLVMN , '' CLRDN "
				endIf
	
				If MV_PAR16 == 2
					cQuery += ", CT1.CT1_MOEDVM MOEDVM "
				Endif			
	         
				cQuery += " FROM "+RetSqlName("CT4")+" CT4, "+RetSqlName("CTD")+" CTD, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1, "+RetSqlName("CT7")+" CT7 "
				cQuery += " WHERE CT4.CT4_FILIAL = '"+xFilial("CT4")+"' "
				cQuery += " AND CT4.CT4_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	
				If MV_PAR16 == 1
					cQuery += " AND CT7_MOEDA IN ('01','"+mv_par08+"') "
				Endif      
				
				cQuery += " AND CT4_DATA <= '"+DTOS(mv_par01)+"' "
				cQuery += " AND CT4_TPSALD = '"+mv_par09+"' "
				cQuery += " AND CT4.D_E_L_E_T_ = '' "
				cQuery += " AND CTD.CTD_FILIAL = '"+xFilial("CTD")+"' "
				cQuery += " AND CTD.CTD_ITEM = CT4.CT4_ITEM "
				cQuery += " AND CTD.CTD_CLASSE = '2' AND CTD.CTD_ITVM <> '' "
				cQuery += " AND CTD.D_E_L_E_T_ = '' "
				If __lCusto
					cQuery += " AND CTT.CTT_FILIAL = '"+xFilial("CTT")+"' "
					cQuery += " AND CTT.CTT_CUSTO = CT4.CT4_CUSTO "
					cQuery += " AND CTT.CTT_CLASSE = '2' AND CTT.CTT_CCVM <> '' "
					cQuery += " AND CTT.D_E_L_E_T_ = '' "
				EndIf
				cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
				cQuery += " AND CT1.CT1_CONTA = CT4.CT4_CONTA "
				cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
	
				If MV_PAR16 == 2
					cQuery += " AND CT1.CT1_MOEDVM = '"+mv_par08+"'"
				Endif
	
				cQuery += " AND CT1.D_E_L_E_T_ = '' "
				cQuery += " GROUP BY CT4_CONTA,CT4_CUSTO, CT4_ITEM "
				cQuery += " ,CT1_CTAVM,CT1_CTARED "		
				cQuery += " ,CTT_CCVM,CTT_CCRED "
				cQuery += " ,CTD_ITVM,CTD_ITRED "
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN,CT1_CTARDN "
					cQuery += " ,CTT_CCVMN,CTT_CCRDN "
					cQuery += " ,CTD_ITVMN,CTD_ITRDN "
				endIf
				If MV_PAR16 == 2
					cQuery += ", CT1_MOEDVM "
				EndIf
	
				//Union Add IT -> CT4.CT4_CUSTO = '' 			
				cQuery += " UNION "
				cQuery += " SELECT CT4_CONTA CONTA ,CT4_CUSTO CUSTO,CT4_ITEM ITEM,'' CLVL,'2' ORDEM, 'CT4' TABELA "
				cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED "
				cQuery += " ,'' CCVM, '' CCRED "		
				cQuery += " ,CTD_ITVM ITVM,CTD_ITRED ITRED "
				cQuery += " ,'' CLVM,'' CLRED "
	
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN CTAVMN, CT1_CTARDN CTARDN "
					cQuery += " ,CTT_CCVMN CCVMN, CTT_CCRDN CCRDN "
					cQuery += " ,CTD_ITVMN ITVMN,CTD_ITRDN ITRDN "
					cQuery += " , '' CLVMN , '' CLRDN "
				endIf
	
				If MV_PAR16 == 2
					cQuery += ", CT1.CT1_MOEDVM MOEDVM "
				Endif			
	         
				cQuery += " FROM "+RetSqlName("CT4")+" CT4, "+RetSqlName("CTD")+" CTD, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1, "+RetSqlName("CT7")+" CT7 "
				cQuery += " WHERE CT4.CT4_FILIAL = '"+xFilial("CT4")+"' "
				cQuery += " AND CT4.CT4_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	
				If MV_PAR16 == 1
					cQuery += " AND CT7_MOEDA IN ('01','"+mv_par08+"') "
				Endif      
				
				cQuery += " AND CT4_DATA <= '"+DTOS(mv_par01)+"' "
				cQuery += " AND CT4_TPSALD = '"+mv_par09+"' "
				cQuery += " AND CT4.D_E_L_E_T_ = '' "
				cQuery += " AND CTD.CTD_FILIAL = '"+xFilial("CTD")+"' "
				cQuery += " AND CTD.CTD_ITEM = CT4.CT4_ITEM "
				cQuery += " AND CTD.CTD_CLASSE = '2' AND CTD.CTD_ITVM <> '' "
				cQuery += " AND CTD.D_E_L_E_T_ = '' "
				cQuery += " AND CT4.CT4_CUSTO = '' "			
				cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
				cQuery += " AND CT1.CT1_CONTA = CT4.CT4_CONTA "
				cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
	
				If MV_PAR16 == 2
					cQuery += " AND CT1.CT1_MOEDVM = '"+mv_par08+"'"
				Endif
	
				cQuery += " AND CT1.D_E_L_E_T_ = '' "
				cQuery += " GROUP BY CT4_CONTA,CT4_CUSTO, CT4_ITEM "
				cQuery += " ,CT1_CTAVM,CT1_CTARED "		
				cQuery += " ,CTD_ITVM,CTD_ITRED "
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN,CT1_CTARDN "
					cQuery += " ,CTT_CCVMN,CTT_CCRDN "
					cQuery += " ,CTD_ITVMN,CTD_ITRDN "
				endIf
				If MV_PAR16 == 2
					cQuery += ", CT1_MOEDVM "
				EndIf
	
	
			EndIf  
			
			If __lClvl
				cQuery += " UNION "
				cQuery += " SELECT CTI_CONTA CONTA "
				If __lCusto
					cQuery += " ,CTI_CUSTO CUSTO"
				Else
					cQuery += " ,'' CUSTO"
				Endif
				If __lItem
					cQuery += " ,CTI_ITEM ITEM"
				Else
					cQuery += " ,'' ITEM"
				Endif								
				cQuery += ",CTI_CLVL CLVL,'1' ORDEM, 'CTI' TABELA "
				cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED "

				If __lCusto
					cQuery += " ,CTT_CCVM CCVM, CTT_CCRED CCRED "
				Else
					cQuery += " ,'' CCVM, '' CCRED "
				Endif

				If __lItem
					cQuery += " ,CTD_ITVM ITVM,CTD_ITRED ITRED "
				Else
					cQuery += " ,'' ITVM,'' ITRED "
				Endif								
				cQuery += " ,CTH_CLVM CLVM,CTH_CLRED CLRED "
	
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN CTAVMN, CT1_CTARDN CTARDN "
					cQuery += " ,CTT_CCVMN CCVMN, CTT_CCRDN CCRDN "
					cQuery += " ,CTD_ITVMN ITVMN,CTD_ITRDN ITRDN "
					cQuery += " ,CTH_CLVMN CLVMN,CTH_CLRDN CLRDN "
				endIf
	
				If MV_PAR16 == 2
					cQuery += ", CT1.CT1_MOEDVM MOEDVM "
				Endif
	
				cQuery += " FROM "+RetSqlName("CTI")+" CTI, "+RetSqlName("CTH")+" CTH, "+RetSqlName("CTD")+" CTD, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1, "+RetSqlName("CT7")+" CT7 "
				cQuery += " WHERE CTI.CTI_FILIAL = '"+xFilial("CTI")+"' "
				cQuery += " AND CTI.CTI_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	
				If MV_PAR16 == 1
					cQuery += " AND CT7_MOEDA IN ('01','"+mv_par08+"') "
				Endif   
				
				cQuery += " AND CTI_DATA <= '"+DTOS(mv_par01)+"' "
				cQuery += " AND CTI_TPSALD = '"+mv_par09+"' "
				cQuery += " AND CTI.D_E_L_E_T_ = '' "
				cQuery += " AND CTH.CTH_FILIAL = '"+xFilial("CTH")+"' "
				cQuery += " AND CTH.CTH_CLVL = CTI.CTI_CLVL "
				cQuery += " AND CTH.CTH_CLASSE = '2' AND CTH.CTH_CLVM <> '' "
				cQuery += " AND CTH.D_E_L_E_T_ = '' "
				If __lItem
					cQuery += " AND CTD.CTD_FILIAL = '"+xFilial("CTD")+"' "
					cQuery += " AND CTD.CTD_ITEM = CTI.CTI_ITEM "
					cQuery += " AND CTD.CTD_CLASSE = '2' AND CTD.CTD_ITVM <> '' "
					cQuery += " AND CTD.D_E_L_E_T_ = '' "
				EndIf
				If __lCusto
					cQuery += " AND CTT.CTT_FILIAL = '"+xFilial("CTT")+"' "
					cQuery += " AND CTT.CTT_CUSTO = CTI.CTI_CUSTO "
					cQuery += " AND CTT.CTT_CLASSE = '2' AND CTT.CTT_CCVM <> '' "
					cQuery += " AND CTT.D_E_L_E_T_ = '' "
				EndIf
				cQuery += " AND CT1.CT1_FILIAL = '"+xFilial("CT1")+"' "
				cQuery += " AND CT1.CT1_CONTA = CTI.CTI_CONTA "
				cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> '' "
	
				If MV_PAR16 == 2
					cQuery += " AND CT1.CT1_MOEDVM = '"+mv_par08+"'"
				Endif
	
				cQuery += " AND CT1.D_E_L_E_T_ = ''  "
				cQuery += " GROUP BY CTI_CONTA,CTI_CUSTO, CTI_ITEM,CTI_CLVL "
				cQuery += " ,CT1_CTAVM,CT1_CTARED "		
				cQuery += " ,CTT_CCVM,CTT_CCRED "
				cQuery += " ,CTD_ITVM,CTD_ITRED "			
				cQuery += " ,CTH_CLVM,CTH_CLRED "
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN,CT1_CTARDN "
					cQuery += " ,CTT_CCVMN,CTT_CCRDN "
					cQuery += " ,CTD_ITVMN,CTD_ITRDN "
					cQuery += " ,CTH_CLVMN,CTH_CLRDN "
				endIf
				If MV_PAR16 == 2
					cQuery += ", CT1_MOEDVM "
				EndIf
				
				cQuery += " UNION "
				cQuery += " SELECT CTI_CONTA CONTA "
				If __lCusto
					cQuery +=",CTI_CUSTO CUSTO "
				Else
					cQuery +=",'' CUSTO "
				Endif   
				If __lItem
					cQuery +=",CTI_ITEM ITEM "
				Else
					cQuery +=",'' ITEM "
				Endif
				cQuery +=",CTI_CLVL CLVL,'1' ORDEM, 'CTI' TABELA "
				cQuery += " ,CT1_CTAVM CTAVM,CT1_CTARED CTARED "
				cQuery += " ,'' CCVM,'' CCRED "		
				cQuery += " ,'' ITVM,'' ITRED "		
				cQuery += " ,CTH_CLVM CLVM,CTH_CLRED CLRED "
	
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_CTAVMN CTAVMN, CT1_CTARDN CTARDN "
					cQuery += " ,CTT_CCVMN CCVMN, CTT_CCRDN CCRDN "
					cQuery += " ,CTD_ITVMN ITVMN,CTD_ITRDN ITRDN "
					cQuery += " ,CTH_CLVMN CLVMN,CTH_CLRDN CLRDN "
				endIf
	
				If MV_PAR16 == 2
					cQuery += ", CT1.CT1_MOEDVM MOEDVM "
				Endif
	
				cQuery += " FROM "+RetSqlName("CTI")+" CTI, "+RetSqlName("CTH")+" CTH, "+RetSqlName("CTD")+" CTD, "+RetSqlName("CTT")+" CTT, "+RetSqlName("CT1")+" CT1, "+RetSqlName("CT7")+" CT7 "
				cQuery += " WHERE CTI.CTI_FILIAL = '"+xFilial("CTI")+"' "
				cQuery += " AND CTI.CTI_CONTA BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	
				If MV_PAR16 == 1
					cQuery += " AND CT7_MOEDA IN ('01','"+mv_par08+"') "
				Endif   
				
				cQuery += " AND CT7_FILIAL = CTI.CTI_FILIAL "
				cQuery += " AND CT7_MOEDA = CTI.CTI_MOEDA "
				cQuery += " AND CT7_DATA = CTI.CTI_DATA "
				cQuery += " AND CT7_TPSALD = CTI.CTI_TPSALD "
				cQuery += " AND CT7_CONTA = CTI.CTI_CONTA "
				cQuery += " AND CTI_DATA <= '"+DTOS(mv_par01)+"' "
				cQuery += " AND CTI_TPSALD = '"+mv_par09+"' "
				cQuery += " AND CTI.D_E_L_E_T_ = '' "
				cQuery += " AND CTH.CTH_FILIAL = '"+xFilial("CTH")+"' "
				cQuery += " AND CTH.CTH_CLVL = CTI.CTI_CLVL "
				cQuery += " AND CTH.CTH_CLASSE = '2' AND CTH.CTH_CLVM <> '' "
				cQuery += " AND CTH.D_E_L_E_T_ = '' "
				If __lItem
					cQuery += " AND CTD.CTD_FILIAL = '"+xFilial("CTD")+"' "
					cQuery += " AND CTD.CTD_ITEM = CTI.CTI_ITEM "
					cQuery += " AND CTD.CTD_CLASSE = '2' AND CTD.CTD_ITVM <> '' "
					cQuery += " AND CTD.D_E_L_E_T_ = ''  "
					cQuery += " AND CTI.CTI_ITEM = ''  "
				EndIf
				If __lCusto
					cQuery += " AND CTI.CTI_CUSTO = ''  "
				EndIf
	
				If MV_PAR16 == 2
					cQuery += " AND CT1.CT1_MOEDVM = '"+mv_par08+"'"
				Endif
				
				cQuery += " AND CT1.CT1_CONTA = CTI.CTI_CONTA "
				cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM != '' "
				cQuery += " AND CT1.D_E_L_E_T_ = ''  "
				cQuery += " GROUP BY CTI_CONTA,CTI_CUSTO, CTI_ITEM,CTI_CLVL "
				cQuery += " ,CT1_CTAVM,CT1_CTARED "		
				cQuery += " ,CTH_CLVM,CTH_CLRED "
				//Variação Monetaria Negativa
				If cPaisLoc == "PER"
					cQuery += " ,CT1_NORMAL,CT1_CTAVMN,CT1_CTARDN "
					cQuery += " ,CTT_CCVMN,CTT_CCRDN "
					cQuery += " ,CTD_ITVMN,CTD_ITRDN "
					cQuery += " ,CTH_CLVMN,CTH_CLRDN "
				endIf
				If MV_PAR16 == 2
					cQuery += ", CT1_MOEDVM "
				EndIf		
			
			EndIf
			
			cQuery += " ORDER BY  CONTA DESC ,CUSTO DESC ,ITEM DESC,CLVL DESC,ORDEM "
			
		Else
		
			//tratamento para entidades adicionais consultar os cubos correspondentes
			cAlias	:= "QRYTMP"
			cQuery := " SELECT DISTINCT CVX_NIV01 CONTA ,CVX_NIV02 CUSTO,CVX_NIV03 ITEM,CVX_NIV04 CLVL, '9' ORDEM, 'CVX' TABELA "
			For nX := 5 To Val(cCodCubo)
				cQuery += ", CVX_NIV"+StrZero(nX,2)+ " EC"+StrZero(nX,2)
			Next

			If MV_PAR16 == 2
				cQuery += ", CT1.CT1_MOEDVM MOEDVM "
			EndIf

			cQuery += " FROM "+RetSqlName("CVX")+" CVX, "+RetSqlName("CT1")+" CT1 "

            If __lEC09
				//--linkar com cadastro de Entidade 09 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_09 "
				cQuery += "		  WHERE CV0_09.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_09.CV0_PLANO = '09' AND CV0_09.CV0_CLASSE = '2' AND CV0_09.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_09.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO09 "
			EndIf

            If __lEC08
				//--linkar com cadastro de Entidade 08 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_08 "
				cQuery += "		  WHERE CV0_08.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_08.CV0_PLANO = '08' AND CV0_08.CV0_CLASSE = '2' AND CV0_08.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_08.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO08 "
			EndIf
			
            If __lEC07
				//--linkar com cadastro de Entidade 07 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_07 "
				cQuery += "		  WHERE CV0_07.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_07.CV0_PLANO = '07' AND CV0_07.CV0_CLASSE = '2' AND CV0_07.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_07.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO07 "
			EndIf
			
			If __lEC06
				//--linkar com cadastro de Entidade 06 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_06 "
				cQuery += "		  WHERE CV0_06.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_06.CV0_PLANO = '06' AND CV0_06.CV0_CLASSE = '2' AND CV0_06.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_06.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO06 "
			EndIf
	
			If __lEC05
				//--linkar com cadastro de Entidade 05 que tenha entidade de variacao monetaria
				cQuery += ", ( SELECT * FROM "+RetSqlName("CV0")+ " CV0_05 "
				cQuery += "		  WHERE CV0_05.CV0_FILIAL = '"+xFilial("CV0")+"' "
				cQuery += "         AND CV0_05.CV0_PLANO = '05' AND CV0_05.CV0_CLASSE = '2' AND CV0_05.CV0_ECVM <> ' ' "
				cQuery += "         AND CV0_05.D_E_L_E_T_ = ' ' "
				cQuery += "   ) CUBO05 "
			EndIf
			
			If __lCusto
				cQuery += " ,"+RetSqlName("CTT")+" CTT "
			EndIf	
			If __lItem
				cQuery += " ,"+RetSqlName("CTD")+" CTD "
			EndIf	
			If __lClvl
				cQuery += " ,"+RetSqlName("CTH")+" CTH "
			EndIf
			cQuery += " WHERE CVX.CVX_FILIAL = '"+xFilial("CVX")+"' "
			cQuery += " AND CVX_CONFIG = '"+cCodCubo+"'
			cQuery += " AND CVX.CVX_NIV01 BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
			//If mv_par08 == 2
				//cQuery += " AND CVX_MOEDA IN ('01','"+mv_par09+"') "
			cQuery += " AND CVX_MOEDA = '01' "
			//EndIf
			cQuery += " AND CVX_DATA <= '"+DTOS(mv_par01)+"' "
			cQuery += " AND CVX_TPSALD = '1' "
			cQuery += " AND CVX.D_E_L_E_T_ = ' ' "

            If __lEC09
				//--linkar com cadastro de Entidade 09 que tenha entidade de variacao monetaria
				cQuery += " AND (CUBO09.CV0_CODIGO = CVX_NIV09 OR CVX_NIV09 = ' ') "
			EndIf

            If __lEC08
				//--linkar com cadastro de Entidade 08 que tenha entidade de variacao monetaria
				cQuery += " AND (CUBO08.CV0_CODIGO = CVX_NIV08 OR cvx_niv08 = ' ') "
			EndIf
			
            If __lEC07
				//--linkar com cadastro de Entidade 07 que tenha entidade de variacao monetaria
				cQuery += " AND (CUBO07.CV0_CODIGO = CVX_NIV07 OR CVX_NIV07 = ' ') "
			EndIf
			
			If __lEC06
				//--linkar com cadastro de Entidade 06 que tenha entidade de variacao monetaria
				cQuery += " AND (CUBO06.CV0_CODIGO = CVX_NIV06 OR CVX_NIV06 = ' ') "
			EndIf
	
			If __lEC05
				//--linkar com cadastro de Entidade 05 que tenha entidade de variacao monetaria
				cQuery += " AND (CUBO05.CV0_CODIGO = CVX_NIV05 OR CVX_NIV05 = ' ') "
			EndIf

			If __lClvl
				//--linkar com cadastro de classe de valor que tenha classe de variacao monetaria
				cQuery += " AND CTH_FILIAL = '"+xFilial("CTH")+"' "
				cQuery += " AND CTH.CTH_CLVL = CVX_NIV04 "
				cQuery += " AND CTH.CTH_CLASSE = '2' AND CTH.CTH_CLVM <> ' ' "
				cQuery += " AND CTH.D_E_L_E_T_ = ' ' "
			EndIf
			
			If __lItem
				//--linkar com cadastro de item contabil que tenha item contabil de variacao monetaria
				cQuery += " AND CTD_FILIAL = '"+xFilial("CTD")+"' "
				cQuery += " AND CTD.CTD_ITEM = CVX_NIV03 "
				cQuery += " AND CTD.CTD_CLASSE = '2' AND CTD.CTD_ITVM <> ' ' "
				cQuery += " AND CTD.D_E_L_E_T_ = ' ' "
			EndIf
			
			If __lCusto
				//--linkar com cadastro de centro de custo que tenha centro de custo de variacao monetaria			
				cQuery += " AND CTT_FILIAL = '"+xFilial("CTT")+"' "
				cQuery += " AND CTT.CTT_CUSTO = CVX_NIV02 "
				cQuery += " AND CTT.CTT_CLASSE = '2' AND CTT.CTT_CCVM <> ' ' "
				cQuery += " AND CTT.D_E_L_E_T_ = ' ' "
			EndIf
			
			//--linkar com Plano de Contas  que tenha conta de variacao monetaria			
			cQuery += " AND CT1_FILIAL = '"+xFilial("CT1")+"' "
			cQuery += " AND CT1.CT1_CONTA = CVX_NIV01 "
			cQuery += " AND CT1.CT1_CLASSE = '2' AND CT1.CT1_CTAVM <> ' ' "
			cQuery += " AND CT1.D_E_L_E_T_ = ' ' "


			cQuery += " ORDER BY CONTA,ORDEM,CUSTO,ITEM,CLVL"
			For nX := 5 To Val(cCodCubo)
				cQuery += ", EC"+StrZero(nX,2)
			Next

		EndIf
		
		cQuery := ChangeQuery(cQuery)
		
		If Select("QRYTMP") > 0
			dbSelectArea("QRYTMP")
			dbCloseArea()
		EndIf
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYTMP",.T.,.T.)
		
		dbSelectArea("QRYTMP")
Else
#ENDIF 

cAlias	:= "TMP"
dbSelectArea("CT1")
dbSetOrder(1)
cOrder	:= IndexKey()
dbSetOrder(3)
cFiltro	:= "CT1_FILIAL = '"+xFilial("CT1") +"' .AND. "
cFiltro	+= "CT1_CLASSE = '2' .AND. CT1_CTAVM <> ' ' .AND. "

//Variação Monetaria Negativa
If cPaisLoc == "PER"
	cFiltro	+= "CT1_CTAVMN <> ' ' .AND. "
endIf

//VERIFICA SE A VARIACAO SERÁ PELA MOEDA BASE
If MV_PAR16 == 2
	cQuery += " AND CT1.CT1_MOEDVM = '"+mv_par08+"'"
Endif

cFiltro	+= "CT1_CONTA >= '" + mv_par06+"' .AND. CT1_CONTA <= '" + mv_par07 +"'"
cIndex  := CriaTrab(nil,.f.)
IndRegua("CT1",cIndex,cOrder,,cFiltro,/*STR0016*/)
nIndex	:= RetIndex("CT1")
dbSelectArea("CT1")
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(nIndex+1)
dbGoTop()

dbSelectArea("CTT")
dbSetOrder(1)
dbSelectArea("CTD")
dbSetOrder(1)
dbSelectArea("CTH")
dbSetOrder(1)
While CT1->(!Eof()) .and. CT1->CT1_CONTA <= mv_par07
	If __lClVl
		dbSelectArea("CTI")
		dbSetOrder(2)
		If dbSeek(cFilCTI+CT1->CT1_CONTA,.F.)
			cCustoAtu := ""
			cItemAtu  := ""
			cClVlAtu  := ""
			While CTI->(!Eof()) .and. CTI->CTI_FILIAL == cFilCTI .and. CTI->CTI_CONTA == CT1->CT1_CONTA .and. CTI->CTI_DATA <= mv_par01
				If __lCusto .and. cCustoAtu <> CTI->CTI_CUSTO
					CTT->(dbSeek(cFilCTT+CTI->CTI_CUSTO,.T.))
					//Variação Monetaria Negativa
					If cPaisLoc == "PER"					
						If Empty(CTT->CTT_CCVM) .OR. Empty(CTT->CTT_CCVMN)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
					Else
						If Empty(CTT->CTT_CCVM)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
					EndIf						
					cCustoAtu := CTT->CTT_CUSTO
				EndIf
				If __lItem .and. cItemAtu <> CTI->CTI_ITEM
					CTD->(dbSeek(cFilCTD+CTI->CTI_ITEM,.T.))
					//Variação Monetaria Negativa
					If cPaisLoc == "PER"		
						If Empty(CTD->CTD_ITVM) .OR. Empty(CTD->CTD_ITVMN)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
					Else	 
						If Empty(CTD->CTD_ITVM)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
					EndIf										
					cITEMAtu := CTD->CTD_ITEM
				EndIf
				If __lClVl .and. cClVlAtu <> CTH->CTH_CLVL
					CTD->(dbSeek(cFilCTH+CTI->CTI_CLVL,.T.))
					//Variação Monetaria Negativa
					If cPaisLoc == "PER"		
						If Empty(CTH->CTH_CLVM) .OR. Empty(CTH->CTH_CLVMN)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
					Else                       
						If Empty(CTH->CTH_CLVM)
							CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
							Loop
						EndIf
					EndIf					
					cCLVLAtu := CTH->CTH_CLVL
				EndIf
				If TMP->(!dbSeek(CTI->(CTI_CONTA+"1"+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.F.))
					RecLock("TMP",.T.)
					CONTA := CTI->CTI_CONTA
					CUSTO := CTI->CTI_CUSTO
					ITEM  := CTI->CTI_ITEM
					CLVL  := CTI->CTI_CLVL
					ORDEM := "1"
					TABELA:= "CTI"
				EndIf
				CTI->(dbSeek(Soma1(CTI_FILIAL+CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL),.T.))
			EndDo
		EndIf
	EndIf
	If __lItem
		dbSelectArea("CT4")
		dbSetOrder(2)
		If dbSeek(cFilCT4+CT1->CT1_CONTA,.F.)
			cCustoAtu := ""
			cItemAtu  := ""
			While CT4->(!Eof()) .and. CT4->CT4_FILIAL == cFilCT4 .and. CT4->CT4_CONTA == CT1->CT1_CONTA .and. CT4->CT4_DATA <= mv_par01
				If __lCusto .and. cCustoAtu <> CT4->CT4_CUSTO
					CTT->(dbSeek(cFilCTT+CT4->CT4_CUSTO,.T.))
					//Variação Monetaria Negativa
					If cPaisLoc == "PER"		
						If Empty(CTT->CTT_CCVM).OR. Empty(CTT->CTT_CCVMN)
							CT4->(dbSeek(Soma1(CT4_FILIAL+CT4_CONTA+CT4_CUSTO+CT4_ITEM),.T.))
							Loop
						EndIf
					Else     
						If Empty(CTT->CTT_CCVM)
							CT4->(dbSeek(Soma1(CT4_FILIAL+CT4_CONTA+CT4_CUSTO+CT4_ITEM),.T.))
							Loop
						EndIf
					EndIf					
					cCustoAtu := CTT->CTT_CUSTO
				EndIf
				If __lItem .and. cItemAtu <> CT4->CT4_ITEM
					CTD->(dbSeek(cFilCTD+CT4->CT4_ITEM,.T.))
					//Variação Monetaria Negativa
					If cPaisLoc == "PER"		
						If Empty(CTD->CTD_ITVM) .OR. (CTD->CTD_ITVMN)
							CT4->(dbSeek(Soma1(CT4_FILIAL+CT4_CONTA+CT4_CUSTO+CT4_ITEM),.T.))
							Loop
						EndIf
					Else                       
						If Empty(CTD->CTD_ITVM)
							CT4->(dbSeek(Soma1(CT4_FILIAL+CT4_CONTA+CT4_CUSTO+CT4_ITEM),.T.))
							Loop
						EndIf
					EndIf					
					cITEMAtu := CTD->CTD_ITEM
				EndIf
				If TMP->(!dbSeek(CT4->(CT4_CONTA+"2"+CT4_CUSTO+CT4_ITEM),.F.))
					RecLock("TMP",.T.)
					CONTA := CT4->CT4_CONTA
					CUSTO := CT4->CT4_CUSTO
					ITEM  := CT4->CT4_ITEM
					ORDEM := "2"
					TABELA:= "CT4"
				EndIf
				CT4->(dbSeek(Soma1(CT4_FILIAL+CT4_CONTA+CT4_CUSTO+CT4_ITEM),.T.))
			EndDo
		EndIf
	EndIf
	If __lCusto
		dbSelectArea("CT3")
		dbSetOrder(2)
		If dbSeek(cFilCT3+CT1->CT1_CONTA,.F.)
			cCustoAtu := ""
			While CT3->(!Eof()) .and. CT3->CT3_FILIAL == cFilCT3 .and. CT3->CT3_CONTA == CT1->CT1_CONTA .and. CT3->CT3_DATA <= mv_par01
				If __lCusto .and. cCustoAtu <> CT3->CT3_CUSTO
					CTT->(dbSeek(cFilCTT+CT3->CT3_CUSTO,.T.))
					//Variação Monetaria Negativa
					If cPaisLoc == "PER"		
						If Empty(CTT->CTT_CCVM) .OR. Empty(CTT->CTT_CCVMN)
							CT3->(dbSeek(Soma1(CT3_FILIAL+CT3_CONTA+CT3_CUSTO),.T.))
							Loop
						EndIf
					Else                       
						If Empty(CTT->CTT_CCVM)
							CT3->(dbSeek(Soma1(CT3_FILIAL+CT3_CONTA+CT3_CUSTO),.T.))
							Loop
						EndIf
					EndIf										
					cCustoAtu := CTT->CTT_CUSTO
				EndIf
				If TMP->(!dbSeek(CT3->(CT3_CONTA+"3"+CT3_CUSTO),.F.))
					RecLock("TMP",.T.)
					CONTA := CT3->CT3_CONTA
					CUSTO := CT3->CT3_CUSTO
					ORDEM := "3"
					TABELA:= "CT3"
				EndIf
				CT3->(dbSeek(Soma1(CT3_FILIAL+CT3_CONTA+CT3_CUSTO),.T.))
			EndDo
		EndIf
	EndIf
	dbSelectArea("CT7")
	dbSetOrder(2)
	If dbSeek(cFilCT7+CT1->CT1_CONTA,.F.)
		If TMP->(!dbSeek(CT7->CT7_CONTA+"4",.F.))
			RecLock("TMP",.T.)
			CONTA := CT7->CT7_CONTA
			ORDEM := "4"
			TABELA:= "CT7"
		EndIf
	EndIf
	
	CT1->(dbSkip())
EndDo

#IFDEF TOP 
EndIf
#ENDIF

dbSelectArea("TMP")
dbCloseArea()

cContaAtu := ""
cCustoAtu := ""
cItemAtu  := ""
cClvlAtu  := ""
//entidades adicionais
cEC05Atu  := ""
cEC06Atu  := ""
cEC07Atu  := ""
cEC08Atu  := ""
cEC09Atu  := ""

//Como padrão a moeda forte é a moeda base definida para calculo da Variacao
//Método: variação pela moeda base (default)
cMoedaForte := IIF(Empty(cMoedaForte),mv_par08,cMoedaForte)

// Adiciono a Moeda 1 pois eh necessario para o laco de gravacao na funcao GravaLanc
// e Depois ordeno a matriz
aVlrLct:={}
DbSelectArea(cAlias)
dbGoTop()

If Empty(cCodCubo)
	//Primeiro guardo os saldos antes de começar a modificar em uma array de cada linha da query 
	/*/
	aSaldos
		Primeira Posição equivale a cada linha da query ou seja cada combinação de entidade a ser variada
		Segunda  Posição equivale a cada Moeda em que os valores fora gravados para cada saldo 
			Primeira  posição Moeda 1 
			Suguda Posição Moeda 2 	e assim por diante
		Terceira Posição  equivale aos valores de saldo para cada entidade naquela moeda
			Primeira Posição Saldo da conta
			Segunda Posição Saldo centro de custo
			Terceira Posição Saldo item contabil
			Quarta posição Saldo Classe de Valor	
	/*/
	
	While (cAlias)->(!Eof())	
		For nMoeda := 1 to nQuantas
			cMoedaVar := STRZERO(nMoeda,2)
			nSdCt7   := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaVar)[1]
			nSdCt3   := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaVar)[1]										
			nSdCt4   := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaVar)[1]			
			nSdCti := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaVar)[1]
			aAdd( aSldMoed, { nSdCt7, nSdCt3, nSdCt4,nSdCti } )			
		Next
		aAdd( aSaldos, aSldMoed )	
		aSldMoed:={}
		(cAlias)->(DbSkip())								
	EndDo
	dbGoTop()
	//tratamento normal - sem entidades adicionais (fonte original)
	nCtrlAsld:=1	
	While (cAlias)->(!Eof())	
		// Moeda de referência para cálculo da variação, aonde:
		// Método da moeda base --> Considera a moeda de MV_PAR08(Moeda Base) ou MV_CTBMFOR
		// Método da moeda forte --> Considera todas as moedas nas quais a conta possuir saldo
		cConta := (cAlias)->CONTA
		nVlConta :=0             
		While (cAlias)->CONTA == cConta .AND.(cAlias)->(!Eof())
			cCustoVM:=""
			cCusto := (cAlias)->CUSTO
			nVlCusto :=0                
			While (cAlias)->CUSTO == cCusto.AND.(cAlias)->CONTA == cConta .AND.(cAlias)->(!Eof())
				cItemVM:=""
				cItem := (cAlias)->ITEM
				nVlItem :=0                														
				While (cAlias)->ITEM == cItem .AND. (cAlias)->CUSTO == cCusto.AND.(cAlias)->CONTA == cConta .AND. (cAlias)->(!Eof())
					cClVLVM:=""
					If cPaisLoc $ "BOL|URU"
						CT1->(DbSetOrder(1))
						CT1->(DbSeek(xFilial("CT1")+(cAlias)->CONTA))
						cMoedaForte := CT1->CT1_MOEDVM
						If cPaisLoc=="URU" .and. Empty(cMoedaForte) //Usado qdo Empty(CT1_MOEDVM) e considera MV_par08 como moeda forte
							cMoedaForte := mv_par08
							cMoedaForte := Ct381ConvMF(cMoedaForte)             
						Endif
					Else	
						cMoedaForte := Ct381ConvMF(cMoedaForte)             
					EndIf
					                                     
					If cMoedaForte == "01" .and. cPaisLoc $ "BOL|URU"
						nMoedas := IIF(MV_PAR16 == 1, 2, nQuantas)
					Else	
						nMoedas := IIF(MV_PAR16 == 1, 1, nQuantas)
					EndIf
					If Len(aVlrLct)==0
						For nX := 1 to nMoedas
							AaDd(aVlrLct,{0,0,0,0})
						Next
				    Endif
					IF cPaisLoc == "BOL" .and. ( mv_par08 <> CT1->CT1_MOEDVM )
					    (cAlias)->(DbSkip())
						Loop
					ENDIF		
								  
					lContinua := .T.			
					lGrvMFort := .F.
					For nMoeda := 1 to nMoedas
				
						cMoedaVar := STRZERO(nMoeda,2)
				
						//Para a variação por moeda base a moeda de referência é a própria moeda forte
						IF MV_PAR16 == 1
							cMoedaRef := cMoedaForte
						ELSE
							cMoedaRef := (cAlias)->MOEDVM
						ENDIF
					
						//Para a variacao por moeda forte esta moeda será a referencia de taxa
						//portanto não deve ser avaliada.
						IF MV_PAR16 == 2 .AND. cMoedaVar == cMoedaRef
							lContinua := .F.
							lGrvMFort := .T.
						ELSE
							lContinua := .T.		
						ENDIF
					                           
						IF ! Empty((cAlias)->TABELA) .and. lContinua                                        
							If cMoedaForte == "01" .and. cPaisLoc == "BOL"
										                            
								IF lCC .AND. (cAlias)->TABELA == "CT3"
									nSldMoeda := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,"01")[1]
								ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
									nSldMoeda := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,"01")[1]
								ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
									nSldMoeda := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,"01")[1]
								ELSE
									nSldMoeda := SaldoCt7((cAlias)->CONTA,mv_par01,"01")[1]
								ENDIF
					        		
					        	nSldMoedUSD := 0.00
					        	IF lCC .AND. (cAlias)->TABELA == "CT3"
									nSldMoedUSD := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaVar)[1]
								ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
									nSldMoedUSD := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaVar)[1]
								ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
									nSldMoedUSD := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaVar)[1]
								ELSE
									nSldMoedUSD := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaVar)[1]
								ENDIF
					        	
								If nSldMoeda <> 0  .and. nSldMoedUSD <> 0
								
									If mv_par11 == 2 .AND. nMoeda > 1
										If CT1->CT1_NORMAL == "1"
											cCriter := &("CT1->CT1_CVD" + IIF(MV_PAR16 == 1,cMoedaVar,cMoedaRef))
										Else
												cCriter := &("CT1->CT1_CVC" + IIF(MV_PAR16 == 1,cMoedaVar,cMoedaRef))
										Endif
									Else	//Se utiliza o criterio de conversao da moeda
											CTO->(dbSeek(xFilial()+IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar),.T.))
											cCriter := 	CTO->CTO_CRITER
									EndIf
								
									If cCriter == "1" .And. CTP->(DbSeek(xFilial()+DTOS(mv_par01)+IIF(MV_PAR16 == 1,cMoedaVar,cMoedaRef)))
											nTaxa := CTP->CTP_TAXA      
										If nTaxa <= 1                                
											   SM2->( DbSetOrder(1) )
										   If SM2->( DbSeek( DTOS(mv_par01) ) )
											      nTaxa := SM2->M2_MOEDA2
										   EndIf
										EndIf   							                                 
									ElseIf cCriter == "2"
											nTaxa := aMedias[nMoeda]
									ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial()+DTOS(LastDay(mv_par01))+IIF(MV_PAR16 == 1,cMoedaVar,cMoedaRef)))
											nTaxa := CTP->CTP_TAXA
									ElseIf cCriter == "4"
											nTaxa := mv_par12
									EndIf
								
									If nTaxa > 0  .and. nSldMoeda <> nSldMoedUSD                                                             
				
								        		nTaxaCorr := GetUTaxa((cAlias)->CONTA,cMoedaVar)
						        		If nTaxaCorr == 0.00
								        		   	nTaxaCorr := Round(nSldMoeda/nSldMoedUSD,2)
						        		EndIf   	
										nValorLanc := (nSldMoeda/nTaxa)-(nSldMoeda/nTaxaCorr)
												
										// CARREGA O ACOLS COM CRITERIO E TAXA DA MOEDA BASE
										nMoedPos := Ascan(aCols,{|X|X[1] == cMoedaVar })
				
										IF nMoedPos > 0
													aCols[nMoedPos][2] := cCriter
													aCols[nMoedPos][6] := nTaxa
													aCols[nMoedPos][3] := ABS(nValorLanc)
													aCols[nMoedPos][4] := "1"
										ELSE
														nValorLanc := 0
										ENDIF
										If cPaisLoc=="URU"
											IF lCC .AND. (cAlias)->TABELA == "CT3"
												If(aVlrLct[nMoeda][nVlrLctCT3]<>0,aVlrLct[nMoeda][nVlrLctCT3]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCT3]:=nValorLanc)
												nValorLanc:=nValorLanc-(aVlrLct[nMoeda][nVlrLctCT4])
											ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
												If(aVlrLct[nMoeda][nVlrLctCT4]<>0,aVlrLct[nMoeda][nVlrLctCT4]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCT4]:=nValorLanc)
												nValorLanc:=nValorLanc-(aVlrLct[nMoeda][nVlrLctCTI])
											ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
												If(aVlrLct[nMoeda][nVlrLctCTI]<>0,aVlrLct[nMoeda][nVlrLctCTI]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCTI]:=nValorLanc)
											ELSE
												nValorLanc:=nValorLanc-(If((aVlrLct[nMoeda][nVlrLctCT3])<>0,(aVlrLct[nMoeda][nVlrLctCT3]),If((aVlrLct[nMoeda][nVlrLctCT4])<>0,(aVlrLct[nMoeda][nVlrLctCT4]),(aVlrLct[nMoeda][nVlrLctCTI]))))
											ENDIF
										Endif	
									EndIf
								EndIf 
							Elseif cMoedaForte == "01" .and. cPaisLoc == "URU"
				     			nSldMoedUSD := 0.00
					      		If lCC .And. (cAlias)->TABELA == "CT3"
									nSldMoedUSD := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaVar)[1]
								ElseIf lIT .And. (cAlias)->TABELA == "CT4"
									nSldMoedUSD := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaVar)[1]
								ElseIf lCL .And. (cAlias)->TABELA == "CTI"
									nSldMoedUSD := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaVar)[1]
								Else
									nSldMoedUSD := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaVar)[1]
								EndIf
					      		
								If nSldMoeda <> 0  .And. nSldMoedUSD <> 0
									If mv_par11 == 2 .And. nMoeda > 1
										If CT1->CT1_NORMAL == "1"
											cCriter := &("CT1->CT1_CVD" + cMoedaVar)
										Else
											cCriter := &("CT1->CT1_CVC" + cMoedaVar)
										Endif
									Else	//Se utiliza o criterio de conversao da moeda
										CTO->(dbSeek(xFilial("CTO")+cMoedaVar,.T.))
										cCriter := 	CTO->CTO_CRITER
									EndIf
								
									If cCriter == "1" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(mv_par01)+cMoedaVar))
										nTaxa := CTP->CTP_TAXA      
										If nTaxa <= 1                                
										   SM2->( DbSetOrder(1) )
										   If SM2->( DbSeek( DTOS(mv_par01) ) )
										      nTaxa := SM2->M2_MOEDA2
										   EndIf
										EndIf   							                                 
									ElseIf cCriter == "2"
										nTaxa := aMedias[nMoeda]
									ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(LastDay(mv_par01))+cMoedaVar))
										nTaxa := CTP->CTP_TAXA
									ElseIf cCriter == "4"
										nTaxa := mv_par12
									EndIf
				
									If nTaxa > 0  .and. nSldMoeda <> nSldMoedUSD
				
										nValorLanc := (nSldMoeda/nTaxa) - nSldMoedUSD
										
										// CARREGA O ACOLS COM CRITERIO E TAXA DA MOEDA BASE
										nMoedPos := Ascan(aCols,{|X|X[1] == cMoedaVar })
				
										If nMoedPos > 0
											aCols[nMoedPos][2] := "4"//cCriter
											aCols[nMoedPos][6] := nTaxa
											aCols[nMoedPos][3] := ABS(nValorLanc)
											aCols[nMoedPos][4] := "1"
										Else
											nValorLanc := 0
										EndIf
									EndIf
								EndIf			
							Else
								If cPaisLoc<>"URU"
									IF lCL .AND. (cAlias)->TABELA == "CTI"
										nSldMoeda := aSaldos[nCtrlAsld][val(cMoedaVar)][4]
										nSldCt7   := aSaldos[nCtrlAsld][val(cMoedaVar)][1]										
									ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
										nSldMoeda :=aSaldos[nCtrlAsld][val(cMoedaVar)][3]
										nSldCt7   :=aSaldos[nCtrlAsld][val(cMoedaVar)][1]
									ELSEIF lCC .AND. (cAlias)->TABELA == "CT3"
										nSldMoeda := aSaldos[nCtrlAsld][val(cMoedaVar)][2]										
										nSldCt7   := aSaldos[nCtrlAsld][val(cMoedaVar)][1]
									ELSE
										nSldCt7 := nSldMoeda := aSaldos[nCtrlAsld][val(cMoedaVar)][1]
									ENDIF
						        	If nSldMoeda == 0 .and. cMoedaForte == '01' .and. cPaisLoc == "BOL"
						        		nSldMoeda  := SaldoCT7((cAlias)->CONTA,mv_par01,"01")[1]
						        		nSldMoeda  := xMoeda( nSldMoeda, 1, Val( cMoedaVar ), mv_par01 )
						        	EndIf								
						   		Else
									If lCC .And. (cAlias)->TABELA == "CT3"
										nSldMoeda := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,"01")[1]
									ElseIf lIT .And. (cAlias)->TABELA == "CT4"
										nSldMoeda := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,"01")[1]
									ElseIf lCL .And. (cAlias)->TABELA == "CTI"
										nSldMoeda := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,"01")[1]
									Else
										nSldMoeda := SaldoCt7((cAlias)->CONTA,mv_par01,"01")[1]
									EndIf		   	
								Endif        	
								If nSldMoeda <> 0
									If cPaisLoc=="URU"
										// Taxa Moeda Forte
										If mv_par11 == 2 .And. nMoeda > 1
											If CT1->CT1_NORMAL == "1"
												cCriter := &("CT1->CT1_CVD" + cMoedaRef)
											Else
												cCriter := &("CT1->CT1_CVC" + cMoedaRef)
											Endif
										Else	//Se utiliza o criterio de conversao da moeda
												CTO->(dbSeek(xFilial()+cMoedaRef,.T.))
												cCriter := 	CTO->CTO_CRITER
										EndIf
								
										If cMoedaRef = "01"
											nTaxa := 1
										ElseIf cCriter == "1" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(mv_par01)+cMoedaRef))
											nTaxa := CTP->CTP_TAXA
											If nTaxa <= 1                                
											   SM2->( DbSetOrder(1) )
											   If SM2->( DbSeek( DTOS(mv_par01) ) )
												      nTaxa := SM2->M2_MOEDA2
										   	EndIf
											EndIf   							                                 
										ElseIf cCriter == "2"
												nTaxa := aMedias[nMoeda]
										ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(LastDay(mv_par01))+cMoedaRef))
												nTaxa := CTP->CTP_TAXA
										ElseIf cCriter == "4"
											nTaxa := mv_par12
										EndIf
							
										// Taxa Moeda
										If mv_par11 == 2 .And. nMoeda > 1
											If CT1->CT1_NORMAL == "1"
												cCriter := &("CT1->CT1_CVD" + cMoedaVar)
											Else
												cCriter := &("CT1->CT1_CVC" + cMoedaVar)
											Endif
										Else	//Se utiliza o criterio de conversao da moeda
											CTO->(dbSeek(xFilial()+cMoedaVar,.T.))
											cCriter := 	CTO->CTO_CRITER
										EndIf
									
										If cMoedaVar = "01"
												nTaxaVar := 1
										ElseIf cCriter == "1" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(mv_par01)+cMoedaVar))
												nTaxaVar := CTP->CTP_TAXA
											If nTaxaVar <= 1                                
												   SM2->( DbSetOrder(1) )
											   If SM2->( DbSeek( DTOS(mv_par01) ) )
												      nTaxaVar := SM2->M2_MOEDA2
											   EndIf
											EndIf   							                                 
										ElseIf cCriter == "2"
												nTaxaVar := aMedias[nMoeda]
										ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(LastDay(mv_par01))+cMoedaVar))
												nTaxaVar := CTP->CTP_TAXA
										ElseIf cCriter == "4"
												nTaxaVar := mv_par12
										EndIf
									
										If nTaxaVar > 0                                                               
											
											If lCC .And. (cAlias)->TABELA == "CT3"
													nSldMoedForte := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaRef)[1]
											ElseIf lIT .And. (cAlias)->TABELA == "CT4"
													nSldMoedForte := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaRef)[1]
											ElseIf lCL .And. (cAlias)->TABELA == "CTI"
													nSldMoedForte := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaRef)[1]
											Else
													nSldMoedForte := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaRef)[1]
											EndIf
							
											If nSldMoedForte <> 0 .or. cPaisLoc=="URU" .and. nSldMoedForte == 0 .and. nSldMoeda <> 0   //uruguai
													nValorLanc := ( nSldMoeda - (nSldMoedForte * nTaxa) ) / nTaxaVar
												If MV_PAR16 == 2 .And. cMoedaVar <> "01"
													If cPaisLoc $ "BOL|URU"
														cCriter := "4"
													EndIf
								  						// CARREGA O ACOLS COM CRITERIO E TAXA DAA MOEDA BASE
														nMoedPos := Ascan(aCols,{|X|X[1] == STRZERO(nMoeda,2)})
						   						If nMoedPos > 0
															aCols[nMoedPos][2] := cCriter
															aCols[nMoedPos][6] := nTaxa
															aCols[nMoedPos][3] := ABS(nValorLanc)
															aCols[nMoedPos][4] := "1"
													Else
														nValorLanc := 0
													EndIf
												EndIf
											EndIf
										EndIf  
										IF lCC .AND. (cAlias)->TABELA == "CT3"
											If(aVlrLct[nMoeda][nVlrLctCT3]<>0,aVlrLct[nMoeda][nVlrLctCT3]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCT3]:=nValorLanc)
											nValorLanc:=nValorLanc-(aVlrLct[nMoeda][nVlrLctCT4])
										ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
											If(aVlrLct[nMoeda][nVlrLctCT4]<>0,aVlrLct[nMoeda][nVlrLctCT4]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCT4]:=nValorLanc)
											nValorLanc:=nValorLanc-(aVlrLct[nMoeda][nVlrLctCTI])
										ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
											If(aVlrLct[nMoeda][nVlrLctCTI]<>0,aVlrLct[nMoeda][nVlrLctCTI]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCTI]:=nValorLanc)
										ELSE
											nValorLanc:=nValorLanc-(If((aVlrLct[nMoeda][nVlrLctCT3])<>0,(aVlrLct[nMoeda][nVlrLctCT3]),If((aVlrLct[nMoeda][nVlrLctCT4])<>0,(aVlrLct[nMoeda][nVlrLctCT4]),(aVlrLct[nMoeda][nVlrLctCTI]))))	
										ENDIF					
							      Else
											// Taxa Moeda Forte
										If mv_par11 == 2 .AND. nMoeda > 1
											If CT1->CT1_NORMAL == "1"
												cCriter := &("CT1->CT1_CVD" + IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar))
											Else
												cCriter := &("CT1->CT1_CVC" + IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar))
											Endif
										Else	//Se utiliza o criterio de conversao da moeda
											CTO->(dbSeek(xFilial()+IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar),.T.))
											cCriter := 	CTO->CTO_CRITER
										EndIf
								
										If cCriter == "1" .And. CTP->(DbSeek(xFilial()+DTOS(mv_par01)+IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar)))
											nTaxa := CTP->CTP_TAXA
											If nTaxa <= 1                                
											   SM2->( DbSetOrder(1) )
											   If SM2->( DbSeek( DTOS(mv_par01) ) )
											      nTaxa := SM2->M2_MOEDA2
											   EndIf
											EndIf   							                                 
										ElseIf cCriter == "2"
											nTaxa := aMedias[nMoeda]
										ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial()+DTOS(LastDay(mv_par01))+IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar)))
											nTaxa := CTP->CTP_TAXA
										ElseIf cCriter == "4"
											nTaxa := mv_par12
										EndIf
									
										If nTaxa > 0                                                               
										
											IF lCC .AND. (cAlias)->TABELA == "CT3"
												nSldMoedForte := aSaldos[nCtrlAsld][val(cMoedaRef)][2]
											ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
												nSldMoedForte := aSaldos[nCtrlAsld][val(cMoedaRef)][3]
											ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
												nSldMoedForte := aSaldos[nCtrlAsld][val(cMoedaRef)][4]
											ELSE
												nSldMoedForte := aSaldos[nCtrlAsld][val(cMoedaRef)][1]
											ENDIF
						
											IF nSldMoedForte <> 0  
											
											
												IF MV_PAR16 == 1 // Variação pela moeda base						
													nValorLanc := nSldMoeda - (nSldMoedForte * nTaxa)   					
												ELSE
											                                                                                                                                                    
													IF cMoedaVar == "01"
														nValorLanc := nSldMoeda - (nSldMoedForte * nTaxa)
													ELSE 
														// NECESSITA CONVERTER PARA A MOEDA 01, POIS AS TAXAS SÃO EM RELAÇÃO A ESTA MOEDA
														nSldMoeda	:= xMoeda( nSldMoeda, Val( cMoedaVar ), 1, mv_par01 )
											    		nValorAux	:= nSldMoeda - ( nSldMoedForte * nTaxa )
											    		nValorLanc	:= xMoeda( nValorAux, 1, Val( cMoedaVar ), mv_par01 )
					                            
								  						// CARREGA O ACOLS COM CRITERIO E TAXA DAA MOEDA BASE
														nMoedPos := Ascan(aCols,{|X|X[1] == STRZERO(nMoeda,2)})
					    								IF nMoedPos > 0
															aCols[nMoedPos][2] := cCriter
															aCols[nMoedPos][6] := nTaxa
															aCols[nMoedPos][3] := ABS(nValorLanc)
															aCols[nMoedPos][4] := "1"
														ELSE
															nValorLanc := 0
														ENDIF
													ENDIF	
												ENDIF	
												IF (cAlias)->TABELA == "CT3"
													nValorLanc := nValorLanc - nVlCusto
												ELSEIF (cAlias)->TABELA == "CT4"
													nValorLanc := nValorLanc - nVlItem
												ELSEIF (cAlias)->TABELA == "CT7"
													nValorLanc := nValorLanc - nVlConta
												ENDIF	
											ENDIF
										EndIf
									ENDIF
								EndIf
								//Variação Monetaria Negativa
								If cPaisLoc == "PER"
									If !Empty(ALLTRIM((cAlias)->CTARED)) .And. (ABS(nSldMoeda) >= (ABS(nSldMoedForte * nTaxa)))
										cContaRed := (cAlias)->CTARED
										cContaVar := (cAlias)->CTAVM
									ElseIf !Empty(ALLTRIM((cAlias)->CTARED)) .And. (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
										cContaRed := (cAlias)->CTARDN
										cContaVar := (cAlias)->CTAVMN
									Elseif (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
									
	                                   If (cAlias)->NORMAL == "1"
										cContaRed := (cAlias)->CONTA
										cContaVar := (cAlias)->CTAVMN 
								       Else
										cContaRed := (cAlias)->CTAVMN
										cContaVar := (cAlias)->CONTA 								       
									   EndIf	

                                    else 

	                                   If (cAlias)->NORMAL == "1"
										cContaRed := (cAlias)->CONTA
										cContaVar := (cAlias)->CTAVM 
								       Else
										cContaRed := (cAlias)->CTAVM
										cContaVar := (cAlias)->CONTA 								       
									   EndIf	


									   //	cContaRed := (cAlias)->CONTA
									  //	cContaVar := (cAlias)->CTAVM
									endIf
								Else
									If !Empty(ALLTRIM((cAlias)->CTARED))
										cContaRed := (cAlias)->CTARED
										cContaVar := (cAlias)->CTAVM
									Else
										cContaRed := (cAlias)->CONTA
										cContaVar := (cAlias)->CTAVM
									endIf 
								EndIf
								
									
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Qdo critério == 2 Plano de Contas, ajustar somente as contas com CT1_CTAMV preenchido                           ³  										      
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If mv_par11 == 2
									DbSelectArea("CT1")
									DbSeek(xFilial()+(cAlias)->CONTA)
									nValorLanc := If(!Empty(CT1->CT1_CTAVM),nValorLanc,0)
								EndIf
										
								   //Variação Monetaria Negativa
								If cPaisLoc == "PER"
									IF __lCusto .and. (cAlias)->TABELA == "CT3"  .And. (ABS(nSldMoeda) >= (ABS(nSldMoedForte * nTaxa)))
										cCustoRed		:= (cAlias)->CCRED
										cCustoVM		:= (cAlias)->CCVM
									ElseIF __lCusto .and. (cAlias)->TABELA == "CT3"  .And. (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
										cCustoRed		:= (cAlias)->CCRDN
										cCustoVM		:= (cAlias)->CCVMN
									EndIf
								ElseIF __lCusto .and. (cAlias)->TABELA == "CT3"
									cCustoRed		:= (cAlias)->CCRED
									cCustoVM		:= (cAlias)->CCVM			
									If cPaisLoc=="URU"
										cClVlRed	:= (cAlias)->CLRED
										cClVLVM		:= (cAlias)->CLVM
										CItemRed	:= (cAlias)->ITRED
										cItemVM		:= (cAlias)->ITVM			
									Endif
								EndIf
									    //Variação Monetaria Negativa
								If cPaisLoc == "PER"					
									IF __lItem .AND. (cAlias)->TABELA == "CT4" .And. (ABS(nSldMoeda) >= (ABS(nSldMoedForte * nTaxa)))
										cItemRed	:= (cAlias)->ITRED
										cItemVM		:= (cAlias)->ITVM
									ElseIF __lItem .AND. (cAlias)->TABELA == "CT4" .And. (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
										cItemRed	:= (cAlias)->ITRDN
										cItemVM		:= (cAlias)->ITVMN				
									EndIf
								ElseIF __lItem .AND. (cAlias)->TABELA == "CT4"
									cCustoVM		:= (cAlias)->CCVM
									cCustoRed		:= (cAlias)->CCRED
									cItemRed	:= (cAlias)->ITRED
									cItemVM		:= (cAlias)->ITVM			        
									IF cPaisLoc=="COL" .AND. __lCusto   
										cCustoRed		:= (cAlias)->CCRED
										cCustoVM		:= (cAlias)->CCVM																	
									ElseIf cPaisLoc=="URU"
										cClVlRed	:= (cAlias)->CLRED
										cClVLVM		:= (cAlias)->CLVM
										cCustoRed		:= (cAlias)->CCRED
										cCustoVM		:= (cAlias)->CCVM											
									Endif
								EndIf                                      
									
						    //Variação Monetaria Negativa
								If cPaisLoc == "PER"				
									IF __lClVl .AND. (cAlias)->TABELA == "CTI" .And. (ABS(nSldMoeda) >= (ABS(nSldMoedForte * nTaxa)))
										DbSelectArea("CTH")
										DbSeek(xFilial()+(cAlias)->CLVL)
										cClVlRed	:= (cAlias)->CLRED
										cClVLVM		:= (cAlias)->CLVM
									ElseIF __lClVl .AND. (cAlias)->TABELA == "CTI" .And. (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
										DbSelectArea("CTH")
										DbSeek(xFilial()+(cAlias)->CLVL)
										cClVlRed	:= (cAlias)->CLRDN
										cClVLVM		:= (cAlias)->CLVMN				                                                 				
									EndIf
								ElseIF __lClVl .AND. (cAlias)->TABELA == "CTI"
									DbSelectArea("CTH")
									DbSeek(xFilial()+(cAlias)->CLVL)
									cCustoRed		:= (cAlias)->CCRED
									cCustoVM		:= (cAlias)->CCVM			
									cItemRed	:= (cAlias)->ITRED
									cItemVM		:= (cAlias)->ITVM			
									cClVlRed	:= (cAlias)->CLRED
									cClVLVM		:= (cAlias)->CLVM			
								EndIf
								If cPaisLoc=="URU" .and. (cAlias)->TABELA == "CT7"
									cClVlRed	 	:= (cAlias)->CLRED
									cClVLVM	 	:= (cAlias)->CLVM
									cCustoRed	:= (cAlias)->CCRED
									cCustoVM		:= (cAlias)->CCVM	
									cItemRed		:= (cAlias)->ITRED
									cItemVM		:= (cAlias)->ITVM			
						      Endif
										
								// Início da proteção de gravação
								If Round(nValorLanc,nTamDec) <> 0.00 
									aTravas := {}
									IF !Empty(cContaVar)
									   AADD(aTravas,cContaVar)
									Endif
									IF !Empty(cContaRed)
									   AADD(aTravas,cContaRed)
									Endif
							
									/// VERIFICA SE O SEMAFORO DE CONTAS PERMITE GRAVAÇÃO DOS LANÇAMENTOS/SALDOS
									If CtbCanGrv(aTravas,@lAtSldBase) 	
						            CT2->(DbSetOrder(1))        
										CT2->(DbGoTop())
						            If CT2->(MsSeek( xFilial("CT2")+Dtos(mv_par01)+mv_par02+mv_par03+cDoc+cLinha+mv_par09+cEmpOri+cFilOri)) 
							           	lTrueDoc:=.T.
							           	lTrueCT2:=.T.
								         While lTrueDoc
							                 	cChave := xFilial("CT2")+Dtos(mv_par01)+mv_par02+mv_par03+cDoc+cLinha+mv_par09+cEmpOri+cFilOri
												While ! CT2->(Eof()) .and. lTrueCT2
													If CT2->CT2_FILIAL+Dtos(CT2->CT2_DATA)+CT2->CT2_LOTE+CT2->CT2_SBLOTE+CT2->CT2_DOC==xFilial("CT2")+Dtos(mv_par01)+mv_par02+mv_par03+cDoc .and. CT2->CT2_TPSALD+CT2->CT2_EMPORI+CT2->CT2_FILORI == mv_par09+cEmpOri+cFilOri
											  			//cDoc := Soma1(cDoc)
											  			CT2->(DbSkip())
											  		Else             
											  			lTrueCT2:=.F.
											  		Endif
												EndDo
							               cDoc := Soma1(cDoc)
							              	If CT2->(MsSeek( xFilial("CT2")+Dtos(mv_par01)+mv_par02+mv_par03+cDoc+cLinha+mv_par09+cEmpOri+cFilOri))
								              	lTrueCT2:=.T.
								               Loop
								            Else
								             	lTrueDoc:=.F.   
								            Endif
								         Enddo       
										EndIf 
										BEGIN TRANSACTION
																	                                  
										If cPaisLoc == "BOL"                                  
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Na Bolivia a Lei BI-Monetario, permite moeda local (Bolivianos) como Moeda Forte e vice versa.   ³
											//³ Obs: Lançamentos zerados para Moeda Forte.                                                       ³ 
						 					//³ Se nSldMoeda positivo (credor), e nValorLanc (+) --> Lançamento a crédito na conta redutora.     ³
											//³ Se nSldMoeda positivo (credor), e nValorLanc (-) --> Lançamento a débito na conta redutora.      ³
											//³ Se nSldMoeda negativo (devedor), e nValorLanc (+) --> Lançamento a débito na conta redutora.     ³
											//³ Se nSldMoeda negativo (devedor), e nValorLanc (-) --> Lançamento a crédito na conta redutora.    ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											If nValorLanc <> 0 //.And. nMoedPos < 1
												cSeqLan := Soma1(cSeqLan)
												If mv_par10 == 1 	//Separa Laçtos...
														
													cMoedaLanc := If( cMoedaForte == "01",cMoedaVar,"01")                               
														
													If nSldMoeda > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
													
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")








					
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																	/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
										  						
												
													ElseIf 	nSldMoeda > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
													
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
											 							"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																		CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																		CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																		mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																		"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																		CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																		CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																		mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					  
													ElseIf 	nSldMoeda < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor
													
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
											
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																	/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					                    
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					 
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")	
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					 																						
					
													ElseIf 	nSldMoeda < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com saldo devedor
					                                                      
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,,"CTBA381")
														//GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,,"CTBA381")
										
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																	/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
										
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																	/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					    
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
				
													Endif
						
												ElseIf mv_par10 == 2 //Nao Separa Lactos...
					
													If  cMoedaForte == "01"
					
														 If nSldMoedUSD > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
														
														 	 GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
						   	            	
															 CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,cMoedaVar /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						 
																GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
										  			
														ElseIf 	nSldMoedUSD > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
														
																GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
															                                                                             
																CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,cMoedaVar   /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																		CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																		CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																		mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
																	                                                                                                 
																GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
																			
				
														ElseIf 	nSldMoedUSD < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor
												
																GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
				  						
																CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,cMoedaVar /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					                                                                       
					 										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLRed,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					   						
														ElseIf 	nSldMoedUSD < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com saldo devedor
					
															//GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar  ,mv_par05,cContaVar,cContaRed,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlRed,cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
															  GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar  ,mv_par05,cContaRed,cContaVar,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlRed,cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
										
												   			CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,cMoedaVar /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc)/*nValor*/,;
																				mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						                            		                                               
														    //GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														   	  GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlRed,cClVlVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
														EndIf  									        
								        	      Else
														If 	nSldMoeda > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
												
																GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
															
																CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
				            	
																GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
															
														ElseIf 	nSldMoeda > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
									
																GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					                                                                                                                                    
																CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
											 								"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
														ElseIf 	nSldMoeda < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor
													
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlRed,cCLVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
											
															CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVLRed,cClVLVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					 
														ElseIf 	nSldMoeda < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com ClVdo devedor
					
					 										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cCLVLVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
												   			CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						                            		
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
									
														EndIf  									        
								            	EndIf                                  
								         	EndIf
							            Endif
								      ElseIf cPaisLoc == "URU"
				                    
								        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³  Quando Uruguay, gerar registro lançamento zerado para as moedas <> que 01 ³
											//³  Obs: Laçtos en U$ são gerados zerados em outras rotinas...                ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											If mv_par10 == 1	//Separa Laçtos...
										
												cMoedaLanc := cMoedaVar								
														
												If nValorLanc > 0 // Crédito na conta redutora
														
													If lGrvMFort
														If cMoedaForte<>"01"
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														EndIf
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														lGrvMFort := .F.
													EndIf
													If cMoedaForte=="01"
														nValorLanc := 0
													EndIf
														
													If cMoedaLanc<>"01"
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
						
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																		"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																		CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																		CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																		mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						
													If cMoedaLanc<>"01"
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"2","01",mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																		"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																		CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																		CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																		mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						
												ElseIf nValorLanc < 0 // Débito na conta redutora
													
													If lGrvMFort
														If cMoedaForte<>"01"
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
													lGrvMFort := .F.
													EndIf
						
													If cMoedaForte=="01"
													nValorLanc := 0
													EndIf
						
													If cMoedaLanc<>"01"
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"1","01",mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
						
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
												 							"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						
													If cMoedaLanc<>"01"
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"2","01",mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						
												EndIf							
												
											Else
												If nValorLanc > 0 // Crédito na conta redutora
												
													If lGrvMFort
														If cMoedaForte<>"01"
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														EndIf
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														lGrvMFort := .F.
													EndIf
						
													If cMoedaVar<>"01"
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
													EndIf
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
							
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																				"3" /*cTipo*/,cMoedaVar /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																				CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																				CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																				mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																				"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																				0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																				__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																				/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																				/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
							
												ElseIf 	nValorLanc < 0 // Débito na conta redutora
							
													If lGrvMFort
														If cMoedaForte<>"01"
																GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														EndIf
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
														lGrvMFort := .F.
						                     Endif
													If cMoedaVar<>"01"
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
						
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,cMoedaVar   /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						
												Endif
											EndIf					
				   	            Else
								        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³  Para Argentina, Brasil, Chile e demais, Lei não permite moeda Local como  ³
											//³  Moeda Forte. Não é necessario lançamentos zerados para Moeda Forte.       ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                      
											If mv_par10 == 1 	//Separa Laçtos...
													
												If 	iif(nSldCt7==0,nSldMoeda,nSldCt7) > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor								
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")









					
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"2" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)










				
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
				
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"1" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
				  										
												ElseIf 	iif(nSldCt7==0,nSldMoeda,nSldCt7) > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
												
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")








					
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
										 							"1" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																		CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																		CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																		mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)










					
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")
					
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																		"2" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																		CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																		CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																		mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
													
												ElseIf 	iif(nSldCt7==0,nSldMoeda,nSldCt7) < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor
													







															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")

											
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"1" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																	/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")







					                    
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"2" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																	/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
												ElseIf 	iif(nSldCt7==0,nSldMoeda,nSldCt7) < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com saldo devedor aqui
					                                                      
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")








										
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"2" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
						
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")








										
														CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"1" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																	/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
					
												EndIf										
											ElseIf mv_par10 == 2 //Nao Separa Lactos...
											
												If 	nSldMoeda > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")








					                    	
															CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
												ElseIf nSldMoeda > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
														GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cCLVLRed,cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")








					                                                                                                                                    
															CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
											 								"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																				CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
												ElseIf 	nSldMoeda < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor						
															GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlRed,cCLVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")








											
															CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																			CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																			CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																			mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																			"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																			0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																			__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																			/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																			/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
												ElseIf 	nSldMoeda < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com ClVdo devedor
					 										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cCLVLVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381")








					
												   			CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																			"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																		CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																		CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																		mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																		"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																		0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																		__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																		/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																		/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
												Endif
											EndIf  									        
				  	               EndIf
				  	               END TRANSACTION							
				               EndIf
						    	EndIf               		
							Endif
						EndIf
					    nVlCusto	:= nVlCusto	 + nValorLanc
					    nVlConta	:= nVlConta	 + nValorLanc
					    nVlItem  	:= nVlItem	 + nValorLanc
						nValorLanc:=0
					Next nMoeda
					cContaReg:=(cAlias)->CONTA
					(cAlias)->(DbSkip())
					If cContaReg <> (cAlias)->CONTA
						aVlrLct:={}
				   Endif
				   nCtrlAsld++                        
				EndDo	      	   	   
			EndDo	      	   
		EndDo	      	   
	EndDo	   
	
Else
	//-------------------------------------------------------------------------------------------//
	//tratamento para entidades adicionais
	While (cAlias)->(!Eof())

		If cContaAtu <> (cAlias)->CONTA .And. CT1->(dbSeek(cFilCT1+(cAlias)->CONTA))
			cContaAtu := (cAlias)->CONTA
			
			If !Empty(CT1->CT1_CTARED)
				cContaRed := CT1->CT1_CTARED
			Else
				cContaRed := CT1->CT1_CONTA
			Endif
			cContaVar	:= CT1->CT1_CTAVM
		EndIf    
		If __lCusto
			If cCustoAtu <> (cAlias)->(CUSTO)
				cCustoAtu := (cAlias)->CUSTO
				If CTT->(dbSeek(cFilCTT+(cAlias)->CUSTO))
					If !Empty(CTT->CTT_CCRED)
						cCustoRed := CTT->CTT_CCRED
					Else
						cCustoRed := CTT->CTT_CUSTO
					Endif
					cCustoVM  := CTT->CTT_CCVM
				EndIf
			EndIf
		Else
			cCustoVM  := ""
			cCustoRed := ""
		EndIf
		If __lItem
			If cItemAtu <> (cAlias)->(ITEM)
				cItemAtu := (cAlias)->ITEM
				If CTD->(dbSeek(cFilCTD+(cAlias)->ITEM))	
					If !Empty(CTD->CTD_ITRED)
						cItemRed := CTD->CTD_ITRED
					Else
						cItemRed := CTD->CTD_ITEM
					Endif
					cItemVM  := CTD->CTD_ITVM
				EndIf
			EndIf
		Else
			cItemVM  := ""
			cItemRed := ""				
		EndIf
		If __lClVl
			If cClVlAtu <> (cAlias)->(CLVL)
				cClVlAtu := (cAlias)->CLVL
				If CTH->(dbSeek(cFilCTH+(cAlias)->CLVL))
					If !Empty(CTH->CTH_CLRED)
						cClVlRed := CTH->CTH_CLRED
					Else
						cClVlRed := CTH->CTH_CLVL
					Endif
					cClVlVM  := CTH->CTH_CLVM
				EndIf
			EndIf
		Else
			cClVlVM  := ""
			cClVlRed := ""				
		EndIf
	    If __lEC05 .And. !Empty(cPlanoEC05)
	    	If cEC05Atu <> (cAlias)->EC05
				cEC05Atu := (cAlias)->EC05
				If CV0->(dbSeek( cFilCV0+cPlanoEC05+(cAlias)->EC05))
					If !Empty(CV0->CV0_ECRED)
						cEC05Red := CV0->CV0_ECRED
					Else
						cEC05Red := CV0->CV0_CODIGO
					Endif
					cEC05VM  := CV0->CV0_ECVM
				EndIf
			EndIf
		Else
			cEC05VM  := ""
			cEC05Red := ""				
		EndIf
	    If __lEC06 .And. !Empty(cPlanoEC06)
			If cEC06Atu <> (cAlias)->EC06
				cEC06Atu := (cAlias)->EC06
				If CV0->(dbSeek( cFilCV0+cPlanoEC06+(cAlias)->EC06))
					If !Empty(CV0->CV0_ECRED)
						cEC06Red := CV0->CV0_ECRED
					Else
						cEC06Red := CV0->CV0_CODIGO
					Endif
					cEC06VM  := CV0->CV0_ECVM
				EndIf
			EndIf
		Else
			cEC06VM  := ""
			cEC06Red := ""				
		EndIf
	    If __lEC07 .And. !Empty(cPlanoEC07)
			If cEC07Atu <> (cAlias)->EC07
				cEC07Atu := (cAlias)->EC07
				If CV0->(dbSeek( cFilCV0+cPlanoEC07+(cAlias)->EC07))
					If !Empty(CV0->CV0_ECRED)
						cEC07Red := CV0->CV0_ECRED
					Else
						cEC07Red := CV0->CV0_CODIGO
					Endif
					cEC07VM  := CV0->CV0_ECVM
				EndIf
			EndIf
		Else
			cEC07VM  := ""
			cEC07Red := ""				
		EndIf
	    If __lEC08 .And. !Empty(cPlanoEC08)
			If cEC08Atu <> (cAlias)->EC08
				cEC08Atu := (cAlias)->EC08
				If CV0->(dbSeek( cFilCV0+cPlanoEC08+(cAlias)->EC08))			
					If !Empty(CV0->CV0_ECRED)
						cEC08Red := CV0->CV0_ECRED
					Else
						cEC08Red := CV0->CV0_CODIGO
					Endif
					cEC08VM  := CV0->CV0_ECVM
				EndIf
			EndIf
		Else
			cEC08VM  := ""
			cEC08Red := ""				
		EndIf
	    If __lEC09 .And. !Empty(cPlanoEC09)
			If cEC09Atu <> (cAlias)->EC09
				cEC09Atu := (cAlias)->EC09
				If CV0->(dbSeek( cFilCV0+cPlanoEC09+(cAlias)->EC09))
					If !Empty(CV0->CV0_ECRED)
						cEC09Red := CV0->CV0_ECRED
					Else
						cEC09Red := CV0->CV0_CODIGO
					Endif
					cEC09VM  := CV0->CV0_ECVM
				EndIf
			EndIf
		Else
			cEC09VM  := ""
			cEC09Red := ""				
		EndIf
	
		// Moeda de referência para cálculo da variação, aonde:
		// Método da moeda base --> Considera a moeda de MV_PAR08(Moeda Base) ou MV_CTBMFOR
		// Método da moeda forte --> Considera todas as moedas nas quais a conta possuir saldo
		If cPaisLoc $ "BOL|URU"
			CT1->(DbSetOrder(1))
			CT1->(DbSeek(xFilial("CT1")+(cAlias)->CONTA))
			cMoedaForte := CT1->CT1_MOEDVM
			If cPaisLoc=="URU" .and. Empty(cMoedaForte) //Usado qdo Empty(CT1_MOEDVM) e considera MV_par08 como moeda forte
				cMoedaForte := mv_par08
				cMoedaForte := Ct381ConvMF(cMoedaForte)             
			Endif
		Else	
			cMoedaForte := Ct381ConvMF(cMoedaForte)             
		EndIf
		                                     
		If cMoedaForte == "01" .and. cPaisLoc $ "BOL|URU"
			nMoedas := IIF(MV_PAR16 == 1, 2, nQuantas)
		Else	
			nMoedas := IIF(MV_PAR16 == 1, 1, nQuantas)
		EndIf
		If Len(aVlrLct)==0
			For nX := 1 to nMoedas
				AaDd(aVlrLct,{0,0,0,0})
			Next
	    Endif
		IF cPaisLoc == "BOL" .and. ( mv_par08 <> CT1->CT1_MOEDVM )
		    (cAlias)->(DbSkip())
			Loop
		ENDIF		
					  
		lContinua := .T.			
		lGrvMFort := .F.
		For nMoeda := 1 to nMoedas
	
			cMoedaVar := STRZERO(nMoeda,2)
	
			//Para a variação por moeda base a moeda de referência é a própria moeda forte
			IF MV_PAR16 == 1
				cMoedaRef := cMoedaForte
			ELSE
				cMoedaRef := (cAlias)->MOEDVM
			ENDIF
		
			//Para a variacao por moeda forte esta moeda será a referencia de taxa
			//portanto não deve ser avaliada.
			IF MV_PAR16 == 2 .AND. cMoedaVar == cMoedaRef
				lContinua := .F.
				lGrvMFort := .T.
			ELSE
				lContinua := .T.		
			ENDIF
		                           
			IF ! Empty((cAlias)->TABELA) .and. lContinua                                        
				If cMoedaForte == "01" .and. cPaisLoc == "BOL"
					/*
					IF lCC .AND. (cAlias)->TABELA == "CT3"
						nSldMoeda := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,"01")[1]
					ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
						nSldMoeda := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,"01")[1]
					ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
						nSldMoeda := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,"01")[1]
					ELSE
						nSldMoeda := SaldoCt7((cAlias)->CONTA,mv_par01,"01")[1]
					ENDIF
		        	*/
					//recupera saldo a partir do cubo contabil (tabela CVX)
					//recupera o saldo na moeda 01 na data do calculo da variacao (mv_par01)
					aEntidades := {}
					For nX := 1 TO Val(cCodCubo)
						cCodEntid := " "
						If nX == 1
							cCodEntid := (cAlias)->CONTA
						ElseIf nX == 2
							cCodEntid := (cAlias)->CUSTO
						ElseIf nX == 3
							cCodEntid := (cAlias)->ITEM
						ElseIf nX == 4
							cCodEntid := (cAlias)->CLVL
						Else
							cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
						EndIf
						aAdd(aEntidades, cCodEntid)
					Next
		        	nSldMoeda := CtSldCub_(cCodCubo,aEntidades,mv_par01,"01") 
	
		        	nSldMoedUSD := 0.00
		        	/*
		        	IF lCC .AND. (cAlias)->TABELA == "CT3"
						nSldMoedUSD := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaVar)[1]
					ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
						nSldMoedUSD := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaVar)[1]
					ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
						nSldMoedUSD := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaVar)[1]
					ELSE
						nSldMoedUSD := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaVar)[1]
					ENDIF
		        	*/
					//recupera saldo a partir do cubo contabil (tabela CVX)
					//recupera o saldo na moeda cMoedaVar na data do calculo da variacao (mv_par01)
					aEntidades := {}
					For nX := 1 TO Val(cCodCubo)
						cCodEntid := " "
						If nX == 1
							cCodEntid := (cAlias)->CONTA
						ElseIf nX == 2
							cCodEntid := (cAlias)->CUSTO
						ElseIf nX == 3
							cCodEntid := (cAlias)->ITEM
						ElseIf nX == 4
							cCodEntid := (cAlias)->CLVL
						Else
							cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
						EndIf
						aAdd(aEntidades, cCodEntid)
					Next
		        	nSldMoedUSD := CtSldCub_(cCodCubo,aEntidades,mv_par01,cMoedaVar) 

					If nSldMoeda <> 0  .and. nSldMoedUSD <> 0
					
						If mv_par11 == 2 .AND. nMoeda > 1	//considera criterio do plano de contas e laco for nMoeda > 1
							If CT1->CT1_NORMAL == "1"   //devedora
								cCriter := &("CT1->CT1_CVD" + IIF(MV_PAR16 == 1,cMoedaVar,cMoedaRef))
							Else  //credora
								cCriter := &("CT1->CT1_CVC" + IIF(MV_PAR16 == 1,cMoedaVar,cMoedaRef))
							Endif
						Else
							//Se utiliza o criterio de conversao da moeda
							CTO->(dbSeek(xFilial()+IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar),.T.))
							cCriter := 	CTO->CTO_CRITER
						EndIf
					
						If cCriter == "1" .And. CTP->(DbSeek(xFilial()+DTOS(mv_par01)+IIF(MV_PAR16 == 1,cMoedaVar,cMoedaRef)))
								nTaxa := CTP->CTP_TAXA      
							If nTaxa <= 1                                
								   SM2->( DbSetOrder(1) )
							   If SM2->( DbSeek( DTOS(mv_par01) ) )
								      nTaxa := SM2->M2_MOEDA2
							   EndIf
							EndIf   							                                 
						ElseIf cCriter == "2"
								nTaxa := aMedias[nMoeda]
						ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial()+DTOS(LastDay(mv_par01))+IIF(MV_PAR16 == 1,cMoedaVar,cMoedaRef)))
								nTaxa := CTP->CTP_TAXA
						ElseIf cCriter == "4"
								nTaxa := mv_par12
						EndIf
					
						If nTaxa > 0  .and. nSldMoeda <> nSldMoedUSD                                                             
	
							nTaxaCorr := GetUTaxa((cAlias)->CONTA,cMoedaVar)
			        		If nTaxaCorr == 0.00
								nTaxaCorr := Round(nSldMoeda/nSldMoedUSD,2)
			        		EndIf   	
							nValorLanc := (nSldMoeda/nTaxa)-(nSldMoeda/nTaxaCorr)
									
							// CARREGA O ACOLS COM CRITERIO E TAXA DA MOEDA BASE
							nMoedPos := Ascan(aCols,{|X|X[1] == cMoedaVar })
	
							IF nMoedPos > 0
								aCols[nMoedPos][2] := cCriter
								aCols[nMoedPos][6] := nTaxa
								aCols[nMoedPos][3] := ABS(nValorLanc)
								aCols[nMoedPos][4] := "1"
							ELSE
								nValorLanc := 0
							ENDIF
							If cPaisLoc=="URU"
								IF lCC .AND. (cAlias)->TABELA == "CT3"
									If(aVlrLct[nMoeda][nVlrLctCT3]<>0,aVlrLct[nMoeda][nVlrLctCT3]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCT3]:=nValorLanc)
									nValorLanc:=nValorLanc-(aVlrLct[nMoeda][nVlrLctCT4])
								ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
									If(aVlrLct[nMoeda][nVlrLctCT4]<>0,aVlrLct[nMoeda][nVlrLctCT4]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCT4]:=nValorLanc)
									nValorLanc:=nValorLanc-(aVlrLct[nMoeda][nVlrLctCTI])
								ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
									If(aVlrLct[nMoeda][nVlrLctCTI]<>0,aVlrLct[nMoeda][nVlrLctCTI]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCTI]:=nValorLanc)
								ELSE
									nValorLanc:=nValorLanc-(If((aVlrLct[nMoeda][nVlrLctCT3])<>0,(aVlrLct[nMoeda][nVlrLctCT3]),If((aVlrLct[nMoeda][nVlrLctCT4])<>0,(aVlrLct[nMoeda][nVlrLctCT4]),(aVlrLct[nMoeda][nVlrLctCTI]))))
								ENDIF
							Endif	
						EndIf
					EndIf 
				Elseif cMoedaForte == "01" .and. cPaisLoc == "URU"
	     			nSldMoedUSD := 0.00
	     			/*
		      		If lCC .And. (cAlias)->TABELA == "CT3"
						nSldMoedUSD := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaVar)[1]
					ElseIf lIT .And. (cAlias)->TABELA == "CT4"
						nSldMoedUSD := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaVar)[1]
					ElseIf lCL .And. (cAlias)->TABELA == "CTI"
						nSldMoedUSD := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaVar)[1]
					Else
						nSldMoedUSD := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaVar)[1]
					EndIf
		      		*/
					//recupera saldo a partir do cubo contabil (tabela CVX)
					//recupera o saldo na moeda cMoedaVar na data do calculo da variacao (mv_par01)
					aEntidades := {}
					For nX := 1 TO Val(cCodCubo)
						cCodEntid := " "
						If nX == 1
							cCodEntid := (cAlias)->CONTA
						ElseIf nX == 2
							cCodEntid := (cAlias)->CUSTO
						ElseIf nX == 3
							cCodEntid := (cAlias)->ITEM
						ElseIf nX == 4
							cCodEntid := (cAlias)->CLVL
						Else
							cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
						EndIf
						aAdd(aEntidades, cCodEntid)
					Next
		        	nSldMoedUSD := CtSldCub_(cCodCubo,aEntidades,mv_par01,cMoedaVar) 
		      		
					If nSldMoeda <> 0  .And. nSldMoedUSD <> 0
						If mv_par11 == 2 .And. nMoeda > 1
							If CT1->CT1_NORMAL == "1"
								cCriter := &("CT1->CT1_CVD" + cMoedaVar)
							Else
								cCriter := &("CT1->CT1_CVC" + cMoedaVar)
							Endif
						Else	//Se utiliza o criterio de conversao da moeda
							CTO->(dbSeek(xFilial("CTO")+cMoedaVar,.T.))
							cCriter := 	CTO->CTO_CRITER
						EndIf
					
						If cCriter == "1" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(mv_par01)+cMoedaVar))
							nTaxa := CTP->CTP_TAXA      
							If nTaxa <= 1                                
							   SM2->( DbSetOrder(1) )
							   If SM2->( DbSeek( DTOS(mv_par01) ) )
							      nTaxa := SM2->M2_MOEDA2
							   EndIf
							EndIf   							                                 
						ElseIf cCriter == "2"
							nTaxa := aMedias[nMoeda]
						ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(LastDay(mv_par01))+cMoedaVar))
							nTaxa := CTP->CTP_TAXA
						ElseIf cCriter == "4"
							nTaxa := mv_par12
						EndIf
	
						If nTaxa > 0  .and. nSldMoeda <> nSldMoedUSD
	
							nValorLanc := (nSldMoeda/nTaxa) - nSldMoedUSD
							
							// CARREGA O ACOLS COM CRITERIO E TAXA DA MOEDA BASE
							nMoedPos := Ascan(aCols,{|X|X[1] == cMoedaVar })
	
							If nMoedPos > 0
								aCols[nMoedPos][2] := "4"//cCriter
								aCols[nMoedPos][6] := nTaxa
								aCols[nMoedPos][3] := ABS(nValorLanc)
								aCols[nMoedPos][4] := "1"
							Else
								nValorLanc := 0
							EndIf
						EndIf
					EndIf			
				Else
					If cPaisLoc<>"URU"
					/*
						IF lCC .AND. (cAlias)->TABELA == "CT3"
							nSldMoeda := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaVar)[1]
						ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
							nSldMoeda := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaVar)[1]
						ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
							nSldMoeda := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaVar)[1]
						ELSE
							nSldMoeda := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaVar)[1]
						ENDIF
			   		*/
						//recupera saldo a partir do cubo contabil (tabela CVX)
						//recupera o saldo na moeda cMoedaVar na data do calculo da variacao (mv_par01)
						aEntidades := {}
						For nX := 1 TO Val(cCodCubo)
							cCodEntid := " "
							If nX == 1
								cCodEntid := (cAlias)->CONTA
							ElseIf nX == 2
								cCodEntid := (cAlias)->CUSTO
							ElseIf nX == 3
								cCodEntid := (cAlias)->ITEM
							ElseIf nX == 4
								cCodEntid := (cAlias)->CLVL
							Else
								cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
							EndIf
							aAdd(aEntidades, cCodEntid)
						Next
	                    nSldMoeda := CtSldCub_(cCodCubo,aEntidades,mv_par01,cMoedaVar) 
	
			        	If nSldMoeda == 0 .and. cMoedaForte == '01' .and. cPaisLoc == "BOL"
			        		nSldMoeda  := SaldoCT7((cAlias)->CONTA,mv_par01,"01")[1]
			        		nSldMoeda  := xMoeda( nSldMoeda, 1, Val( cMoedaVar ), mv_par01 )
			        	EndIf

			   		Else
			   			/*
						If lCC .And. (cAlias)->TABELA == "CT3"
							nSldMoeda := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,"01")[1]
						ElseIf lIT .And. (cAlias)->TABELA == "CT4"
							nSldMoeda := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,"01")[1]
						ElseIf lCL .And. (cAlias)->TABELA == "CTI"
							nSldMoeda := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,"01")[1]
						Else
							nSldMoeda := SaldoCt7((cAlias)->CONTA,mv_par01,"01")[1]
						EndIf
						*/
						//recupera saldo a partir do cubo contabil (tabela CVX)
						//recupera o saldo na moeda 01 na data do calculo da variacao (mv_par01)
						aEntidades := {}
						For nX := 1 TO Val(cCodCubo)
							cCodEntid := " "
							If nX == 1
								cCodEntid := (cAlias)->CONTA
							ElseIf nX == 2
								cCodEntid := (cAlias)->CUSTO
							ElseIf nX == 3
								cCodEntid := (cAlias)->ITEM
							ElseIf nX == 4
								cCodEntid := (cAlias)->CLVL
							Else
								cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
							EndIf
							aAdd(aEntidades, cCodEntid)
						Next
	                    nSldMoeda := CtSldCub_(cCodCubo,aEntidades,mv_par01,"01") 
					Endif        	
					If nSldMoeda <> 0
						If cPaisLoc=="URU"
							// Taxa Moeda Forte
							If mv_par11 == 2 .And. nMoeda > 1
								If CT1->CT1_NORMAL == "1"
									cCriter := &("CT1->CT1_CVD" + cMoedaRef)
								Else
									cCriter := &("CT1->CT1_CVC" + cMoedaRef)
								Endif
							Else	//Se utiliza o criterio de conversao da moeda
									CTO->(dbSeek(xFilial()+cMoedaRef,.T.))
									cCriter := 	CTO->CTO_CRITER
							EndIf
					
							If cMoedaRef = "01"
								nTaxa := 1
							ElseIf cCriter == "1" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(mv_par01)+cMoedaRef))
								nTaxa := CTP->CTP_TAXA
								If nTaxa <= 1                                
								   SM2->( DbSetOrder(1) )
								   If SM2->( DbSeek( DTOS(mv_par01) ) )
									      nTaxa := SM2->M2_MOEDA2
							   	EndIf
								EndIf   							                                 
							ElseIf cCriter == "2"
									nTaxa := aMedias[nMoeda]
							ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(LastDay(mv_par01))+cMoedaRef))
									nTaxa := CTP->CTP_TAXA
							ElseIf cCriter == "4"
								nTaxa := mv_par12
							EndIf
				
							// Taxa Moeda
							If mv_par11 == 2 .And. nMoeda > 1
								If CT1->CT1_NORMAL == "1"
									cCriter := &("CT1->CT1_CVD" + cMoedaVar)
								Else
									cCriter := &("CT1->CT1_CVC" + cMoedaVar)
								Endif
							Else	//Se utiliza o criterio de conversao da moeda
								CTO->(dbSeek(xFilial()+cMoedaVar,.T.))
								cCriter := 	CTO->CTO_CRITER
							EndIf
						
							If cMoedaVar = "01"
									nTaxaVar := 1
							ElseIf cCriter == "1" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(mv_par01)+cMoedaVar))
									nTaxaVar := CTP->CTP_TAXA
								If nTaxaVar <= 1                                
									   SM2->( DbSetOrder(1) )
								   If SM2->( DbSeek( DTOS(mv_par01) ) )
									      nTaxaVar := SM2->M2_MOEDA2
								   EndIf
								EndIf   							                                 
							ElseIf cCriter == "2"
									nTaxaVar := aMedias[nMoeda]
							ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial("CTP")+DTOS(LastDay(mv_par01))+cMoedaVar))
									nTaxaVar := CTP->CTP_TAXA
							ElseIf cCriter == "4"
									nTaxaVar := mv_par12
							EndIf
						
							If nTaxaVar > 0                                                               
								/*
								If lCC .And. (cAlias)->TABELA == "CT3"
										nSldMoedForte := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaRef)[1]
								ElseIf lIT .And. (cAlias)->TABELA == "CT4"
										nSldMoedForte := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaRef)[1]
								ElseIf lCL .And. (cAlias)->TABELA == "CTI"
										nSldMoedForte := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaRef)[1]
								Else
										nSldMoedForte := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaRef)[1]
								EndIf
				                */
								//recupera saldo a partir do cubo contabil (tabela CVX)
								//recupera o saldo na moeda cMoedaRef na data do calculo da variacao (mv_par01)
								aEntidades := {}
								For nX := 1 TO Val(cCodCubo)
									cCodEntid := " "
									If nX == 1
										cCodEntid := (cAlias)->CONTA
									ElseIf nX == 2
										cCodEntid := (cAlias)->CUSTO
									ElseIf nX == 3
										cCodEntid := (cAlias)->ITEM
									ElseIf nX == 4
										cCodEntid := (cAlias)->CLVL
									Else
										cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
									EndIf
									aAdd(aEntidades, cCodEntid)
								Next
			                    nSldMoeda := CtSldCub_(cCodCubo,aEntidades,mv_par01,cMoedaRef) 

								If nSldMoedForte <> 0 .or. cPaisLoc=="URU" .and. nSldMoedForte == 0 .and. nSldMoeda <> 0   //uruguai
										nValorLanc := ( nSldMoeda - (nSldMoedForte * nTaxa) ) / nTaxaVar
									If MV_PAR16 == 2 .And. cMoedaVar <> "01"
										If cPaisLoc $ "BOL|URU"
											cCriter := "4"
										EndIf
					  						// CARREGA O ACOLS COM CRITERIO E TAXA DAA MOEDA BASE
											nMoedPos := Ascan(aCols,{|X|X[1] == STRZERO(nMoeda,2)})
			   						If nMoedPos > 0
												aCols[nMoedPos][2] := cCriter
												aCols[nMoedPos][6] := nTaxa
												aCols[nMoedPos][3] := ABS(nValorLanc)
												aCols[nMoedPos][4] := "1"
										Else
											nValorLanc := 0
										EndIf
									EndIf
								EndIf
							EndIf  
							IF lCC .AND. (cAlias)->TABELA == "CT3"
								If(aVlrLct[nMoeda][nVlrLctCT3]<>0,aVlrLct[nMoeda][nVlrLctCT3]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCT3]:=nValorLanc)
								nValorLanc:=nValorLanc-(aVlrLct[nMoeda][nVlrLctCT4])
							ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
								If(aVlrLct[nMoeda][nVlrLctCT4]<>0,aVlrLct[nMoeda][nVlrLctCT4]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCT4]:=nValorLanc)
								nValorLanc:=nValorLanc-(aVlrLct[nMoeda][nVlrLctCTI])
							ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
								If(aVlrLct[nMoeda][nVlrLctCTI]<>0,aVlrLct[nMoeda][nVlrLctCTI]+=nValorLanc,aVlrLct[nMoeda][nVlrLctCTI]:=nValorLanc)
							ELSE
								nValorLanc:=nValorLanc-(If((aVlrLct[nMoeda][nVlrLctCT3])<>0,(aVlrLct[nMoeda][nVlrLctCT3]),If((aVlrLct[nMoeda][nVlrLctCT4])<>0,(aVlrLct[nMoeda][nVlrLctCT4]),(aVlrLct[nMoeda][nVlrLctCTI]))))	
							ENDIF					
				      	Else
								// Taxa Moeda Forte
							If mv_par11 == 2 .AND. nMoeda > 1
								If CT1->CT1_NORMAL == "1"
									cCriter := &("CT1->CT1_CVD" + IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar))
								Else
									cCriter := &("CT1->CT1_CVC" + IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar))
								Endif
							Else	//Se utiliza o criterio de conversao da moeda
								CTO->(dbSeek(xFilial()+IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar),.T.))
								cCriter := 	CTO->CTO_CRITER
							EndIf
					
							If cCriter == "1" .And. CTP->(DbSeek(xFilial()+DTOS(mv_par01)+IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar)))
								nTaxa := CTP->CTP_TAXA
								If nTaxa <= 1                                
								   SM2->( DbSetOrder(1) )
								   If SM2->( DbSeek( DTOS(mv_par01) ) )
								      nTaxa := SM2->M2_MOEDA2
								   EndIf
								EndIf   							                                 
							ElseIf cCriter == "2"
								nTaxa := aMedias[nMoeda]
							ElseIf cCriter == "3" .And. CTP->(DbSeek(xFilial()+DTOS(LastDay(mv_par01))+IIF(MV_PAR16 == 1,cMoedaRef,cMoedaVar)))
								nTaxa := CTP->CTP_TAXA
							ElseIf cCriter == "4"
								nTaxa := mv_par12
							EndIf
						
							If nTaxa > 0                                                               
							    /*
								IF lCC .AND. (cAlias)->TABELA == "CT3"
									nSldMoedForte := SaldoCt3((cAlias)->CONTA,(cAlias)->CUSTO,mv_par01,cMoedaRef)[1]
								ELSEIF lIT .AND. (cAlias)->TABELA == "CT4"
									nSldMoedForte := SaldoCt4((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,mv_par01,cMoedaRef)[1]
								ELSEIF lCL .AND. (cAlias)->TABELA == "CTI"
									nSldMoedForte := SaldoCtI((cAlias)->CONTA,(cAlias)->CUSTO,(cAlias)->ITEM,(cAlias)->CLVL,mv_par01,cMoedaRef)[1]
								ELSE
									nSldMoedForte := SaldoCt7((cAlias)->CONTA,mv_par01,cMoedaRef)[1]
								ENDIF
			                    */
               					//recupera saldo a partir do cubo contabil (tabela CVX)
								//recupera o saldo na moeda cMoedaRef na data do calculo da variacao (mv_par01) 
								aEntidades := {}
								For nX := 1 TO Val(cCodCubo)
									cCodEntid := " "
									If nX == 1
										cCodEntid := (cAlias)->CONTA
									ElseIf nX == 2
										cCodEntid := (cAlias)->CUSTO
									ElseIf nX == 3
										cCodEntid := (cAlias)->ITEM
									ElseIf nX == 4
										cCodEntid := (cAlias)->CLVL
									Else
										cCodEntid := (cAlias)->&( "EC"+StrZero(nX,2) )
									EndIf
									aAdd(aEntidades, cCodEntid)
								Next
			                    nSldMoedForte := CtSldCub_(cCodCubo,aEntidades,mv_par01,cMoedaRef) 
			
								IF nSldMoedForte <> 0  
								
								
									IF MV_PAR16 == 1 // Variação pela moeda base						
										nValorLanc := nSldMoeda - (nSldMoedForte * nTaxa)   					
									ELSE
								                                                                                                                                                    
										IF cMoedaVar == "01"
											nValorLanc := nSldMoeda - (nSldMoedForte * nTaxa)
										ELSE 
											// NECESSITA CONVERTER PARA A MOEDA 01, POIS AS TAXAS SÃO EM RELAÇÃO A ESTA MOEDA
											nSldMoeda	:= xMoeda( nSldMoeda, Val( cMoedaVar ), 1, mv_par01 )
								    		nValorAux	:= nSldMoeda - ( nSldMoedForte * nTaxa )
								    		nValorLanc	:= xMoeda( nValorAux, 1, Val( cMoedaVar ), mv_par01 )
		                            
					  						// CARREGA O ACOLS COM CRITERIO E TAXA DAA MOEDA BASE
											nMoedPos := Ascan(aCols,{|X|X[1] == STRZERO(nMoeda,2)})
		    								IF nMoedPos > 0
												aCols[nMoedPos][2] := cCriter
												aCols[nMoedPos][6] := nTaxa
												aCols[nMoedPos][3] := ABS(nValorLanc)
												aCols[nMoedPos][4] := "1"
											ELSE
												nValorLanc := 0
											ENDIF
										ENDIF	
									ENDIF	
									IF (cAlias)->TABELA == "CT3"
										nValorLanc := nValorLanc - nVlCusto
									ELSEIF (cAlias)->TABELA == "CT4"
										nValorLanc := nValorLanc - nVlItem
									ELSEIF (cAlias)->TABELA == "CT7"
										nValorLanc := nValorLanc - nVlConta
									ENDIF	
								ENDIF
							EndIf
						ENDIF
					EndIf
					//Variação Monetaria Negativa
					If cPaisLoc == "PER"
						If !Empty(ALLTRIM(cContaRed)) .And. (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
							cContaRed := CT1->CT1_CTARDN
							cContaVar := CT1->CT1_CTAVMN
						endIf
					Else
						If Empty(ALLTRIM(cContaRed))
							cContaRed := (cAlias)->CONTA
						endIf 
					EndIf
					
						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Qdo critério == 2 Plano de Contas, ajustar somente as contas com CT1_CTAMV preenchido                           ³  										      
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If mv_par11 == 2
						DbSelectArea("CT1")
						DbSeek(xFilial()+(cAlias)->CONTA)
						nValorLanc := If(!Empty(CT1->CT1_CTAVM),nValorLanc,0)
					EndIf
							
					   //Variação Monetaria Negativa
					If cPaisLoc == "PER"
						IF __lCusto .and. (cAlias)->TABELA == "CT3"  .And. (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
							cCustoRed		:= CTT->CTT_CCRDN
							cCustoVM		:= CTT->CTT_CCVMN
						EndIf
					EndIf
						    //Variação Monetaria Negativa
					If cPaisLoc == "PER"					
						IF __lItem .AND. (cAlias)->TABELA == "CT4" .And. (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
							cItemRed	:= CTD->CTD_ITRDN
							cItemVM		:= CTD->CTD_ITVMN				
						EndIf
					EndIf                                      
						
			    //Variação Monetaria Negativa
					If cPaisLoc == "PER"				
						IF __lClVl .AND. (cAlias)->TABELA == "CTI" .And. (ABS(nSldMoeda) < (ABS(nSldMoedForte * nTaxa)))
							DbSelectArea("CTH")
							DbSeek(xFilial()+(cAlias)->CLVL)
							cClVlRed	:= CTH->CTH_CLRDN
							cClVLVM		:= CTH->CTH_CLVMN				                                                 				
						EndIf
					ElseIF __lClVl .AND. (cAlias)->TABELA == "CTI"
						DbSelectArea("CTH")
						DbSeek(xFilial()+(cAlias)->CLVL)
					EndIf
							
					// Início da proteção de gravação
					If Round(nValorLanc,nTamDec) <> 0.00 
						aTravas := {}
						IF !Empty(cContaVar)
						   AADD(aTravas,cContaVar)
						Endif
						IF !Empty(cContaRed)
						   AADD(aTravas,cContaRed)
						Endif
				
						/// VERIFICA SE O SEMAFORO DE CONTAS PERMITE GRAVAÇÃO DOS LANÇAMENTOS/SALDOS
						If CtbCanGrv(aTravas,@lAtSldBase) 	
			            CT2->(DbSetOrder(1))        
							CT2->(DbGoTop())
			            If CT2->(MsSeek( xFilial("CT2")+Dtos(mv_par01)+mv_par02+mv_par03+cDoc+cLinha+mv_par09+cEmpOri+cFilOri)) 
				           	lTrueDoc:=.T.
				           	lTrueCT2:=.T.
					         While lTrueDoc
				                 	cChave := xFilial("CT2")+Dtos(mv_par01)+mv_par02+mv_par03+cDoc+cLinha+mv_par09+cEmpOri+cFilOri
									While ! CT2->(Eof()) .and. lTrueCT2
										If CT2->CT2_FILIAL+Dtos(CT2->CT2_DATA)+CT2->CT2_LOTE+CT2->CT2_SBLOTE+CT2->CT2_DOC==xFilial("CT2")+Dtos(mv_par01)+mv_par02+mv_par03+cDoc .and. CT2->CT2_TPSALD+CT2->CT2_EMPORI+CT2->CT2_FILORI == mv_par09+cEmpOri+cFilOri
								  			//cDoc := Soma1(cDoc)
								  			CT2->(DbSkip())
								  		Else             
								  			lTrueCT2:=.F.
								  		Endif
									EndDo
				               cDoc := Soma1(cDoc)
				              	If CT2->(MsSeek( xFilial("CT2")+Dtos(mv_par01)+mv_par02+mv_par03+cDoc+cLinha+mv_par09+cEmpOri+cFilOri))
					              	lTrueCT2:=.T.
					               Loop
					            Else
					             	lTrueDoc:=.F.   
					            Endif
					         Enddo       
							EndIf 
							BEGIN TRANSACTION
							
							aOutros := {}		
						    If __lEC05
						    	aAdd(aOutros,"CT2_EC05DB")
						    	aAdd(aOutros,"CT2_EC05CR")
							EndIf
						    If __lEC06
						    	aAdd(aOutros,"CT2_EC06DB")
						    	aAdd(aOutros,"CT2_EC06CR")
							EndIf
						    If __lEC07
						    	aAdd(aOutros,"CT2_EC07DB")
						    	aAdd(aOutros,"CT2_EC07CR")
							EndIf
						    If __lEC08
						    	aAdd(aOutros,"CT2_EC08DB")
						    	aAdd(aOutros,"CT2_EC08CR")
							EndIf
						    If __lEC09
						    	aAdd(aOutros,"CT2_EC09DB")
						    	aAdd(aOutros,"CT2_EC09CR")
							EndIf
							
														                                  
							If cPaisLoc == "BOL"
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Na Bolivia a Lei BI-Monetario, permite moeda local (Bolivianos) como Moeda Forte e vice versa.   ³
								//³ Obs: Lançamentos zerados para Moeda Forte.                                                       ³ 
			 					//³ Se nSldMoeda positivo (credor), e nValorLanc (+) --> Lançamento a crédito na conta redutora.     ³
								//³ Se nSldMoeda positivo (credor), e nValorLanc (-) --> Lançamento a débito na conta redutora.      ³
								//³ Se nSldMoeda negativo (devedor), e nValorLanc (+) --> Lançamento a débito na conta redutora.     ³
								//³ Se nSldMoeda negativo (devedor), e nValorLanc (-) --> Lançamento a crédito na conta redutora.    ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If nValorLanc <> 0 //.And. nMoedPos < 1
									cSeqLan := Soma1(cSeqLan)
									If mv_par10 == 1 	//Separa Laçtos...
											
										cMoedaLanc := If( cMoedaForte == "01",cMoedaVar,"01")                               
											
										If nSldMoeda > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
										
										    If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		                                    
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		                                    
										    If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/ )
												_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/ )
												_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/ )
												_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/ )
												_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/ )
												_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/ )
												_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/ )
												_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/ )
												_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/ )
												_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/ )
												_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
									
										ElseIf 	nSldMoeda > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
										
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
											Ct381PCub(aEntid)											
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
								 							"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
															CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
															CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
															mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
															"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
															0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
															/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/ )
												_SetOwnerPrvt("CT2_EC05CR", cEC05VM/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/ )
												_SetOwnerPrvt("CT2_EC06CR", cEC06VM/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/ )
												_SetOwnerPrvt("CT2_EC07CR", cEC07VM/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/ )
												_SetOwnerPrvt("CT2_EC08CR", cEC08VM/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/ )
												_SetOwnerPrvt("CT2_EC09CR", cEC09VM/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
															"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
															CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
															CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
															mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
															"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
															0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
															/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)

											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/ )
												_SetOwnerPrvt("CT2_EC05CR", cEC05VM/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/ )
												_SetOwnerPrvt("CT2_EC06CR", cEC06VM/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/ )
												_SetOwnerPrvt("CT2_EC07CR", cEC07VM/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/ )
												_SetOwnerPrvt("CT2_EC08CR", cEC08VM/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/ )
												_SetOwnerPrvt("CT2_EC09CR", cEC09VM/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		  
										ElseIf 	nSldMoeda < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor
										
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
								
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/ )
												_SetOwnerPrvt("CT2_EC05CR", cEC05VM/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/ )
												_SetOwnerPrvt("CT2_EC06CR", cEC06VM/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/ )
												_SetOwnerPrvt("CT2_EC07CR", cEC07VM/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/ )
												_SetOwnerPrvt("CT2_EC08CR", cEC08VM/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/ )
												_SetOwnerPrvt("CT2_EC09CR", cEC09VM/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		                    
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
													/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		 
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)

											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/ )
												_SetOwnerPrvt("CT2_EC05CR", cEC05VM/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/ )
												_SetOwnerPrvt("CT2_EC06CR", cEC06VM/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/ )
												_SetOwnerPrvt("CT2_EC07CR", cEC07VM/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/ )
												_SetOwnerPrvt("CT2_EC08CR", cEC08VM/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/ )
												_SetOwnerPrvt("CT2_EC09CR", cEC09VM/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		 																						
		
										ElseIf 	nSldMoeda < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com saldo devedor
		                                                      
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,,"CTBA381", , , aOutros)
											//GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,,"CTBA381", , , aOutros)
							
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/ )
												_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/ )
												_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/ )
												_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/ )
												_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/ )
												_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
							
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		    
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/ )
												_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/ )
												_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/ )
												_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/ )
												_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/ )
												_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
	
										Endif
			
									ElseIf mv_par10 == 2 //Nao Separa Lactos...
		
										If  cMoedaForte == "01"
		
											 If nSldMoedUSD > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
											
												If __lEC05
											    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
													_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
												EndIf
											    If __lEC06
											    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
													_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
												EndIf
											    If __lEC07
											    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
													_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
												EndIf
											    If __lEC08
											    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
													_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
												EndIf
											    If __lEC09
											    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
													_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
												EndIf
											 	 GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
			   	            	
												 Ct381PCub(aEntid)
												 CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"3" /*cTipo*/,cMoedaVar /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			 
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
							  			
											ElseIf 	nSldMoedUSD > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
											
													If __lEC05
												    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
														_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
													EndIf
												    If __lEC06
												    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
														_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
													EndIf
												    If __lEC07
												    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
														_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
													EndIf
												    If __lEC08
												    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
														_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
													EndIf
												    If __lEC09
												    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
														_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
												                                                                             
													Ct381PCub(aEntid)
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"3" /*cTipo*/,cMoedaVar   /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
															CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
															CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
															mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
															"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
															0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
															/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
														                                                                                                 
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
																
	
											ElseIf 	nSldMoedUSD < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor

													If __lEC05
												    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
														_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
													EndIf
												    If __lEC06
												    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
														_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
													EndIf
												    If __lEC07
												    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
														_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
													EndIf
												    If __lEC08
												    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
														_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
													EndIf
												    If __lEC09
												    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
														_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
	  						
													Ct381PCub(aEntid)
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"3" /*cTipo*/,cMoedaVar /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		                                                                       
		 											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLRed,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		   						
											ElseIf 	nSldMoedUSD < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com saldo devedor

													If __lEC05
												    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
														_SetOwnerPrvt("CT2_EC05CR", cEC05VM  )
													EndIf
												    If __lEC06
												    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
														_SetOwnerPrvt("CT2_EC06CR", cEC06VM  )
													EndIf
												    If __lEC07
												    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
														_SetOwnerPrvt("CT2_EC07CR", cEC07VM  )
													EndIf
												    If __lEC08
												    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
														_SetOwnerPrvt("CT2_EC08CR", cEC08VM  )
													EndIf
												    If __lEC09
												    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
														_SetOwnerPrvt("CT2_EC09CR", cEC09VM  )
													EndIf
													//GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar  ,mv_par05,cContaVar,cContaRed,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlRed,cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
												  	GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar  ,mv_par05,cContaRed,cContaVar,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlRed,cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
							
									   				Ct381PCub(aEntid)
									   				CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"3" /*cTipo*/,cMoedaVar /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc)/*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			                            		                                               
											    	//GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											   	  	GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlRed,cClVlVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
											EndIf  									        
					        	      Else
											If 	nSldMoeda > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
									
													If __lEC05
												    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
														_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
													EndIf
												    If __lEC06
												    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
														_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
													EndIf
												    If __lEC07
												    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
														_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
													EndIf
												    If __lEC08
												    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
														_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
													EndIf
												    If __lEC09
												    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
														_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
												
													Ct381PCub(aEntid)
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
															"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
															0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
															/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
	            	
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
												
											ElseIf 	nSldMoeda > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
						
													If __lEC05
												    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
														_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
													EndIf
												    If __lEC06
												    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
														_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
													EndIf
												    If __lEC07
												    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
														_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
													EndIf
												    If __lEC08
												    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
														_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
													EndIf
												    If __lEC09
												    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
														_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		                                                                                                                                    
													Ct381PCub(aEntid)
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
								 								"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
											ElseIf 	nSldMoeda < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor

													If __lEC05
												    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
														_SetOwnerPrvt("CT2_EC05CR", cEC05VM  )
													EndIf
												    If __lEC06
												    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
														_SetOwnerPrvt("CT2_EC06CR", cEC06VM  )
													EndIf
												    If __lEC07
												    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
														_SetOwnerPrvt("CT2_EC07CR", cEC07VM  )
													EndIf
												    If __lEC08
												    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
														_SetOwnerPrvt("CT2_EC08CR", cEC08VM  )
													EndIf
												    If __lEC09
												    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
														_SetOwnerPrvt("CT2_EC09CR", cEC09VM  )
													EndIf
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlRed,cCLVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
								
													Ct381PCub(aEntid)
													CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVLRed,cClVLVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		 
											ElseIf 	nSldMoeda < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com ClVdo devedor
		
													If __lEC05
												    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
														_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
													EndIf
												    If __lEC06
												    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
														_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
													EndIf
												    If __lEC07
												    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
														_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
													EndIf
												    If __lEC08
												    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
														_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
													EndIf
												    If __lEC09
												    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
														_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
													EndIf
		 											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cCLVLVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
									   				Ct381PCub(aEntid)
									   				CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			                            		
													GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
						
											EndIf  									        
					            	EndIf                                  
					         	EndIf
				            Endif
					      ElseIf cPaisLoc == "URU"
	                    
					        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³  Quando Uruguay, gerar registro lançamento zerado para as moedas <> que 01 ³
								//³  Obs: Laçtos en U$ são gerados zerados em outras rotinas...                ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If mv_par10 == 1	//Separa Laçtos...
							
									cMoedaLanc := cMoedaVar								
											
									If nValorLanc > 0 // Crédito na conta redutora
											
										If lGrvMFort
											If cMoedaForte<>"01"
												If __lEC05
											    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
													_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
												EndIf
											    If __lEC06
											    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
													_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
												EndIf
											    If __lEC07
											    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
													_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
												EndIf
											    If __lEC08
											    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
													_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
												EndIf
											    If __lEC09
											    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
													_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
												EndIf
												GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
												If __lEC05
											    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/  )
													_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
												EndIf
											    If __lEC06
											    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/  )
													_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
												EndIf
											    If __lEC07
											    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/  )
													_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
												EndIf
											    If __lEC08
											    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/  )
													_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
												EndIf
											    If __lEC09
											    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/  )
													_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
												EndIf
												GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											EndIf
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
												_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
												_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
												_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
												_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
												_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/  )
												_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/  )
												_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/  )
												_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/  )
												_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/  )
												_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											lGrvMFort := .F.
										EndIf
										If cMoedaForte=="01"
											nValorLanc := 0
										EndIf
											
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
											_SetOwnerPrvt("CT2_EC05CR", ""/*cEC05Red*/ )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
											_SetOwnerPrvt("CT2_EC06CR", ""/*cEC06Red*/ )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
											_SetOwnerPrvt("CT2_EC07CR", ""/*cEC07Red*/ )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
											_SetOwnerPrvt("CT2_EC08CR", ""/*cEC08Red*/ )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
											_SetOwnerPrvt("CT2_EC09CR", ""/*cEC09Red*/ )
										EndIf
										If cMoedaLanc<>"01"
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
			
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
															"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
															CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
															CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
															mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
															"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
															0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
															/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", ""/*cEC05VM*/  )
											_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", ""/*cEC06VM*/  )
											_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", ""/*cEC07VM*/  )
											_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", ""/*cEC08VM*/  )
											_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", ""/*cEC09VM*/  )
											_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
										EndIf
										If cMoedaLanc<>"01"
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"2","01",mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
															"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
															CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
															CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
															mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
															"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
															0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
															/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			
									ElseIf nValorLanc < 0 // Débito na conta redutora
										
										If lGrvMFort
											If cMoedaForte<>"01"
												If __lEC05
											    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
													_SetOwnerPrvt("CT2_EC05CR", ""       )
												EndIf
											    If __lEC06
											    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
													_SetOwnerPrvt("CT2_EC06CR", ""       )
												EndIf
											    If __lEC07
											    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
													_SetOwnerPrvt("CT2_EC07CR", ""       )
												EndIf
											    If __lEC08
											    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
													_SetOwnerPrvt("CT2_EC08CR", ""       )
												EndIf
											    If __lEC09
											    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
													_SetOwnerPrvt("CT2_EC09CR", ""       )
												EndIf
												GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
												If __lEC05
											    	_SetOwnerPrvt("CT2_EC05DB", ""      )
													_SetOwnerPrvt("CT2_EC05CR", cEC05VM )
												EndIf
											    If __lEC06
											    	_SetOwnerPrvt("CT2_EC06DB", ""      )
													_SetOwnerPrvt("CT2_EC06CR", cEC06VM )
												EndIf
											    If __lEC07
											    	_SetOwnerPrvt("CT2_EC07DB", ""      )
													_SetOwnerPrvt("CT2_EC07CR", cEC07VM )
												EndIf
											    If __lEC08
											    	_SetOwnerPrvt("CT2_EC08DB", ""      )
													_SetOwnerPrvt("CT2_EC08CR", cEC08VM )
												EndIf
											    If __lEC09
											    	_SetOwnerPrvt("CT2_EC09DB", ""		)
													_SetOwnerPrvt("CT2_EC09CR", cEC09VM )
												EndIf
												GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											EndIf
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
												_SetOwnerPrvt("CT2_EC05CR", ""       )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
												_SetOwnerPrvt("CT2_EC06CR", ""       )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
												_SetOwnerPrvt("CT2_EC07CR", ""       )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
												_SetOwnerPrvt("CT2_EC08CR", ""       )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
												_SetOwnerPrvt("CT2_EC09CR", ""       )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaForte,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""      )
												_SetOwnerPrvt("CT2_EC05CR", cEC05VM )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""      )
												_SetOwnerPrvt("CT2_EC06CR", cEC06VM )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""      )
												_SetOwnerPrvt("CT2_EC07CR", cEC07VM )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""      )
												_SetOwnerPrvt("CT2_EC08CR", cEC08VM )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""		)
												_SetOwnerPrvt("CT2_EC09CR", cEC09VM )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaForte,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											lGrvMFort := .F.
										EndIf
			
										If cMoedaForte=="01"
											nValorLanc := 0
										EndIf
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
											_SetOwnerPrvt("CT2_EC05CR", ""       )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
											_SetOwnerPrvt("CT2_EC06CR", ""       )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
											_SetOwnerPrvt("CT2_EC07CR", ""       )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
											_SetOwnerPrvt("CT2_EC08CR", ""       )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
											_SetOwnerPrvt("CT2_EC09CR", ""       )
										EndIf
										If cMoedaLanc<>"01"
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"1","01",mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1",cMoedaLanc,mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
			
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
									 							"1" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", ""      )
											_SetOwnerPrvt("CT2_EC05CR", cEC05VM )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", ""      )
											_SetOwnerPrvt("CT2_EC06CR", cEC06VM )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", ""      )
											_SetOwnerPrvt("CT2_EC07CR", cEC07VM )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", ""      )
											_SetOwnerPrvt("CT2_EC08CR", cEC08VM )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", ""		)
											_SetOwnerPrvt("CT2_EC09CR", cEC09VM )
										EndIf
										If cMoedaLanc<>"01"
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"2","01",mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2",cMoedaLanc,mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"2" /*cTipo*/,cMoedaLanc /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			
									EndIf							
									
								Else
									If nValorLanc > 0 // Crédito na conta redutora
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
											_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
											_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
											_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
											_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
											_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
										EndIf									
										If lGrvMFort
											If cMoedaForte<>"01"
												GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											lGrvMFort := .F.
										EndIf
			
										If cMoedaVar<>"01"
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
										EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
				
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																	"3" /*cTipo*/,cMoedaVar /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																	CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																	CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
																	mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																	"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																	0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																	__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																	/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																	/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
				
									ElseIf 	nValorLanc < 0 // Débito na conta redutora
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM  )
											_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM  )
											_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM  )
											_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM  )
											_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM  )
											_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
										EndIf									
										If lGrvMFort
											If cMoedaForte<>"01"
												GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaForte,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
											lGrvMFort := .F.
			                     		Endif
										If cMoedaVar<>"01"
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,0.00,Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3",cMoedaVar,mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVLVM,cClVLRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
			
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
																"3" /*cTipo*/,cMoedaVar   /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
																CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
																CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
																mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
																"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
																0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
																__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
																/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
																/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			
									Endif
								EndIf					
	   	            Else        //---------------------------------------------------------------------------------------------//
					        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³  Para Argentina, Brasil, Chile e demais, Lei não permite moeda Local como  ³
								//³  Moeda Forte. Não é necessario lançamentos zerados para Moeda Forte.       ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                      
								If mv_par10 == 1 	//Separa Laçtos...
										
									If 	nSldMoeda > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
											_SetOwnerPrvt("CT2_EC05CR", ""      )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
											_SetOwnerPrvt("CT2_EC06CR", ""      )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
											_SetOwnerPrvt("CT2_EC07CR", ""      )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
											_SetOwnerPrvt("CT2_EC08CR", ""      )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
											_SetOwnerPrvt("CT2_EC09CR", ""      )
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		                                
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"2" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
													/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
	
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", ""       )
											_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", ""       )
											_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", ""       )
											_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", ""       )
											_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", ""       )
											_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
										EndIf									
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
	
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
													"1" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
													CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
													CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
													mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
													"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
													0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
													__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
													/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
													/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
	  										
									ElseIf 	nSldMoeda > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
									
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
												_SetOwnerPrvt("CT2_EC05CR", ""       )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
												_SetOwnerPrvt("CT2_EC06CR", ""       )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
												_SetOwnerPrvt("CT2_EC07CR", ""       )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
												_SetOwnerPrvt("CT2_EC08CR", ""       )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
												_SetOwnerPrvt("CT2_EC09CR", ""       )
											EndIf									
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
							 							"1" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
															CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
															CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
															mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
															"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
															0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
															/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
			
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""      )
												_SetOwnerPrvt("CT2_EC05CR", cEC05VM )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""      )
												_SetOwnerPrvt("CT2_EC06CR", cEC06VM )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""      )
												_SetOwnerPrvt("CT2_EC07CR", cEC07VM )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""      )
												_SetOwnerPrvt("CT2_EC08CR", cEC08VM )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""      )
												_SetOwnerPrvt("CT2_EC09CR", cEC09VM )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
															"2" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
															CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
															CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
															mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
															"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
															0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
															__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
															/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
										
									ElseIf 	nSldMoeda < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor
										
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
												_SetOwnerPrvt("CT2_EC05CR", ""       )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
												_SetOwnerPrvt("CT2_EC06CR", ""       )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
												_SetOwnerPrvt("CT2_EC07CR", ""       )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
												_SetOwnerPrvt("CT2_EC08CR", ""       )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
												_SetOwnerPrvt("CT2_EC09CR", ""       )
											EndIf									
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaRed,,cCustoRed,"",cItemRed,"",cClVlRed,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
								
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"1" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)

											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""      )
												_SetOwnerPrvt("CT2_EC05CR", cEC05VM )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""      )
												_SetOwnerPrvt("CT2_EC06CR", cEC06VM )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""      )
												_SetOwnerPrvt("CT2_EC07CR", cEC07VM )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""      )
												_SetOwnerPrvt("CT2_EC08CR", cEC08VM )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""      )
												_SetOwnerPrvt("CT2_EC09CR", cEC09VM )
											EndIf		
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaVar,"",cCustoVM,"",cItemVM,"",cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		                    
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"2" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		
									ElseIf 	nSldMoeda < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com saldo devedor
											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
												_SetOwnerPrvt("CT2_EC05CR", ""      )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
												_SetOwnerPrvt("CT2_EC06CR", ""      )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
												_SetOwnerPrvt("CT2_EC07CR", ""      )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
												_SetOwnerPrvt("CT2_EC08CR", ""      )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
												_SetOwnerPrvt("CT2_EC09CR", ""      )
											EndIf
											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"1","01",mv_par05,cContaVar,,cCustoVM,"",cItemVM,"",cClVLVM,"",Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
							
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"2" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,0.00 /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
															/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)

											If __lEC05
										    	_SetOwnerPrvt("CT2_EC05DB", ""        )
												_SetOwnerPrvt("CT2_EC05CR", cEC05Red  )
											EndIf
										    If __lEC06
										    	_SetOwnerPrvt("CT2_EC06DB", ""        )
												_SetOwnerPrvt("CT2_EC06CR", cEC06Red  )
											EndIf
										    If __lEC07
										    	_SetOwnerPrvt("CT2_EC07DB", ""        )
												_SetOwnerPrvt("CT2_EC07CR", cEC07Red  )
											EndIf
										    If __lEC08
										    	_SetOwnerPrvt("CT2_EC08DB", ""        )
												_SetOwnerPrvt("CT2_EC08CR", cEC08Red  )
											EndIf
										    If __lEC09
										    	_SetOwnerPrvt("CT2_EC09DB", ""        )
												_SetOwnerPrvt("CT2_EC09CR", cEC09Red  )
											EndIf									

											GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"2","01",mv_par05,,cContaRed,"",cCustoRed,"",cItemRed,"",cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
							
											Ct381PCub(aEntid)
											CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"1" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
		
									EndIf
									//------------------------------------------------------------------------------------------//
								ElseIf mv_par10 == 2 //Nao Separa Lactos...
								
									If 	nSldMoeda > 0 .AND. nValorLanc > 0 // Crédito na conta redutora com saldo credor
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
											_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
											_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
											_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
											_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
											_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cClVlVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		                    	
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
										//------------------------------------------------------------------------------------------//														
									ElseIf nSldMoeda > 0 .AND. nValorLanc < 0 // Débito na conta redutora com saldo credor
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
											_SetOwnerPrvt("CT2_EC05CR", cEC05VM  )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
											_SetOwnerPrvt("CT2_EC06CR", cEC06VM  )
										EndIf                                   
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
											_SetOwnerPrvt("CT2_EC07CR", cEC07VM  )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
											_SetOwnerPrvt("CT2_EC08CR", cEC08VM  )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
											_SetOwnerPrvt("CT2_EC09CR", cEC09VM )
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cCLVLRed,cClVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
                                                                                                                                    
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
						 								"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
															CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
										//------------------------------------------------------------------------------------------//
									ElseIf 	nSldMoeda < 0 .AND. nValorLanc > 0 // Débito na conta redutora com saldo devedor						
										If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05Red )
											_SetOwnerPrvt("CT2_EC05CR", cEC05VM  )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06Red )
											_SetOwnerPrvt("CT2_EC06CR", cEC06VM  )
										EndIf                                   
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07Red )
											_SetOwnerPrvt("CT2_EC07CR", cEC07VM  )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08Red )
											_SetOwnerPrvt("CT2_EC08CR", cEC08VM  )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09Red )
											_SetOwnerPrvt("CT2_EC09CR", cEC09VM )
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaRed,cContaVar,cCustoRed,cCustoVM,cItemRed,cItemVM,cClVlRed,cCLVLVM,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
								
										Ct381PCub(aEntid)
										CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
														CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
														CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
														mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
														"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
														0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
														__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
														/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
														/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
										//------------------------------------------------------------------------------------------//														
									ElseIf 	nSldMoeda < 0 .AND. nValorLanc < 0 // Crédito na conta redutora com ClVdo devedor
									 	If __lEC05
									    	_SetOwnerPrvt("CT2_EC05DB", cEC05VM )
											_SetOwnerPrvt("CT2_EC05CR", cEC05Red )
										EndIf
									    If __lEC06
									    	_SetOwnerPrvt("CT2_EC06DB", cEC06VM )
											_SetOwnerPrvt("CT2_EC06CR", cEC06Red )
										EndIf
									    If __lEC07
									    	_SetOwnerPrvt("CT2_EC07DB", cEC07VM )
											_SetOwnerPrvt("CT2_EC07CR", cEC07Red )
										EndIf
									    If __lEC08
									    	_SetOwnerPrvt("CT2_EC08DB", cEC08VM )
											_SetOwnerPrvt("CT2_EC08CR", cEC08Red )
										EndIf
									    If __lEC09
									    	_SetOwnerPrvt("CT2_EC09DB", cEC09VM )
											_SetOwnerPrvt("CT2_EC09CR", cEC09Red )
										EndIf
										GravaLanc(mv_par01,mv_par02,mv_par03,cDoc,@cLinha,"3","01",mv_par05,cContaVar,cContaRed,cCustoVM,cCustoRed,cItemVM,cItemRed,cCLVLVM,cClVlRed,Abs(nValorLanc),Eval(bHistorico),mv_par09,@cSeqLan,3,lAtSldBase,aCols,cEmpOri,cFilOri,,,,,,"CTBA381", , , aOutros)
		
							   			Ct381PCub(aEntid)
							   			CtbGravSaldo(	CT2->CT2_LOTE /*cLote*/,CT2->CT2_SBLOTE /*cSubLote*/,CT2->CT2_DOC /*cDoc*/,CT2->CT2_DATA /*dData*/,;
														"3" /*cTipo*/,"01" /*cMoeda*/,CT2->CT2_DEBITO /*cDebito*/,CT2->CT2_CREDIT /*cCredito*/,;
													CT2->CT2_CCD /*cCustoDeb*/,CT2->CT2_CCC /*cCustoCrd*/,CT2->CT2_ITEMD /*cItemDeb*/,CT2->CT2_ITEMC/*cItemCrd*/,;
													CT2->CT2_CLVLDB /*cClVlDeb*/,CT2->CT2_CLVLCR /*cClVlCrd*/,Abs(nValorLanc) /*nValor*/,;
													mv_par09 /*cTpSald*/,3 /*nOpc*/,"" /*cDebitoAnt*/,"" /*cCreditoAnt*/,"" /*cCustoDAnt*/,;
													"" /*cCustoCAnt*/,"" /*cItemDAnt*/,"" /*cItemCAnt*/,"" /*cCLVLDAnt*/,"" /*cCLVLCAnt*/,;
													0 /*nValorAnt*/," " /*cTipoAnt*/," " /*cTpSaldAnt*/, "  " /*cMoedaAnt*/,  __lCusto /*lCusto*/,;
													__lItem /*lItem*/,__lClVL /*lClVL*/, 0.00 /*nTotInf*/,/*lAtSldBase*/,;
													/*lReproc*/,/*dDataLP*/,/*lGrvCT7*/,/*lGrvCT3*/,/*lGrvCT4*/,/*lGrvCTI*/,;
													/*lAtuSldCT7*/,/*lAtuSldCT3*/,/*lAtuSldCT4*/,/*lAtuSldCTI*/,/*lTrbProc*/,/* cOperacao*/,aEntid,/*aEntidAnt*/,/*cHistLote*/,/*cMoedDoc*/,/*cCritDoc*/,/*dDatTaxDoc*/,/*cTipSldDoc*/,/*cLivDia*/,/*cNroDia*/)
									Endif
								EndIf  									        
	  	               EndIf
	  	               END TRANSACTION							
	               EndIf
			    	EndIf               		
				Endif
			EndIf
		    nVlCusto	:= nVlCusto	 + nValorLanc
		    nVlConta	:= nVlConta	 + nValorLanc
		    nVlItem  	:= nVlItem	 + nValorLanc
			nValorLanc:=0
		Next nMoeda
		cContaReg:=(cAlias)->CONTA
		(cAlias)->(DbSkip())
		If cContaReg <> (cAlias)->CONTA
			aVlrLct:={}
	   Endif                        

	EndDo	   

	//fim tratamento para entidades adicionais
	//-------------------------------------------------------------------------------------------//

EndIf	

If Select("QRYTMP") > 0
	dbSelectArea("QRYTMP")
	dbCloseArea()
EndIf

Return
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FormBatch³ Autor ³ Juan Jose Pereira	    ³ Data ³ 04/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta tela generica para processo batch					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FormBatch( cTitle, aSays, aButtons, lOk, bValid )		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ cTitle = Titulo da janela								  ³±±
±±³			 ³ aSays  = Array com Says 									  ³±±
±±³			 ³ aButtons = Array com bottoes								  ³±±
±±³			 ³ aButtons[i,1] = Tipo de botao 							  ³±±
±±³			 ³ aButtons[i,2] = Tipo de enabled							  ³±±
±±³			 ³ aButtons[i,3] = bAction 									  ³±±
±±³			 ³ aButtons[i,4] = Hint do Botao							  ³±±
±±³			 ³ bValid = Bloco de validacao do Form 						  ³±±
±±³			 ³ nAltura= Altura do Form em Pixel (Default 250)			  ³±±
±±³			 ³ nLargura = Largura do Form em Pixel (Default 520)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#DEFINE LARGURA_DO_SBUTTON 32

Static Function FormBatch( cTitle, aSays, aButtons, bValid, nAltura, nLargura )

Local nButtons:= Len(aButtons),;
nSays:= Len(aSays),;
oSay,;
i,nTop, nType, lEnabled, oFormPai, oFont,;
nLarguraBox, nAlturaBox, nLarguraSay, cTextSay

DEFAULT aSays:={}, aButtons:={}
DEFAULT nAltura:= 250, nLargura:= 520

// Numero maximo de linhas //
If( nSays>7 )
	nSays:=7
EndIf

// Numero maximo de botoes //
If( nButtons>5 )
	nButtons:= 5
EndIf

oFormPai:= Atail(aFormBatch)
If( oFormPai==NIL )
	oFormPai:= oMainWnd
EndIf

DEFINE FONT oFont NAME "Arial" SIZE 0, -11

DEFINE MSDIALOG oDlg TITLE cTitle FROM 0,0 TO nAltura,nLargura OF oFormPai PIXEL

AADD(aFormBatch,oDlg)

nAlturaBox:= (nAltura-60)/2
nLarguraBox:= (nLargura-20)/2
@ 10,10 TO nAlturaBox,nLarguraBox OF oDlg PIXEL

//======================================================//
// monta says (bof)												 //
//======================================================//
nTop:=20

nLarguraSay:= nLarguraBox-30
For i:=1 to nSays
	cTextSay:= "{||'"+aSays[i]+"'}"
	oSay := TSay():New( nTop, 20, MontaBlock(cTextSay),oDlg,, oFont, .F., .F., .F., .T.,,, nLarguraSay, 10, .F., .F., .F., .F., .F. )
	nTop+= 10
Next

//======================================================//
// monta bottoes(bof) 											 //
//======================================================//
nPosIni:= ((nLargura-20)/2) - (nButtons* LARGURA_DO_SBUTTON )
nAlturaButton:= nAlturaBox+10

For i:=1 to nButtons
	nType:= aButtons[i,1]
	lEnabled:= aButtons[i,2]
	
	DEFAULT lEnabled:= .T.
	
	If lEnabled
		If Len(aButtons[i]) > 3 .And. ValType(aButtons[i,4]) == "C"
			SButton():New( nAlturaButton, nPosIni, nType,aButtons[i,3],oDlg,.T.,aButtons[i,4])
		Else
			SButton():New( nAlturaButton, nPosIni, nType,aButtons[i,3],oDlg,.T.,,)
		Endif
	Else
		SButton():New( nAlturaButton, nPosIni, nType,,oDlg,.F.,,)
	EndIf
	
	nPosIni+= LARGURA_DO_SBUTTON
Next
//======================================================//
// monta bottoes(bof) 											 //
//======================================================//
oDlg:Activate( ,,,.T.,bValid,,,, )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±Fun‡„o	 ³FechaBatch³ Autor ³ Juan Jose Pereira	    ³ Data ³ 04/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fecha Ultima tela de batch 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FechaBatch()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FechaBatch()

Local oDlg:= Atail( aFormBatch )

oDlg:End()

ASize( aFormBatch,Len(aFormBatch)-1 )

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AlteraSX1    ³Autor ³  Lucas               ³Data³ 06/07/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajustar  pergunta 04 para o Chile.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AlteraSX1()
Local aArea := GetArea()
DbSelectArea("SX1")
If DbSeek(PADR("CT381A",10)+"04")
	RecLock("SX1",.F.)
	Replace X1_GSC	With "S"
	MsUnLock()
EndIf
RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaCT5    ³Autor ³  Lucas               ³Data³ 07/07/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajustar o arquivo de lanamentos padronizados para contabilização da rotina de variação monetária.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaCT5()
Local aArea := GetArea()
Local aLactoCT5 :={}
Local nI

// Corregido error de sintaxis en la posicion 8 = If(mv_par11==1  .and. !Empty(TRB->TRB_DEBITO,TRB->TRB_VALOR,0) (Ariel 12/07/04)
// Corregido error de sintaxis en la posicion 17 = Debe ser character "Asiento XXX Secuencia... (Ariel 12/07/04)
AADD(aLactoCT5,{ "XXX","001","VARIACIÓN MONETARIA","1","TRB->TRB_DEBITO","                                   ", "123","If(mv_par11==1  .and. !Empty(TRB->TRB_DEBITO),TRB->TRB_VALOR,0)" ,"","","","","TRB->TRB_HIST","","","",'"Asiento XXX Secuencia 001"',"2","","","","","","","1","01","001", ""}) //El campo CT5_DTVENC es Character eliminado CTOD (Ariel 09/07/04)
AADD(aLactoCT5,{ "XXX","002","VARIACIÓN MONETARIA","2","                                   ","TRB->TRB_CREDIT", "123","If(mv_par11==1  .and. !Empty(TRB->TRB_CREDIT),TRB->TRB_VALOR,0)","","","","","TRB->TRB_HIST","","","",'"Asiento XXX Secuencia 002"',"2","","","","","","","1","01","002", ""}) //El campo CT5_DTVENC es Character eliminado CTOD (Ariel 09/07/04)
AADD(aLactoCT5,{ "XXX","003","VARIACIÓN MONETARIA","3","TRB->TRB_DEBITO","TRB->TRB_CREDIT", "123","If(mv_par11==2,TRB->TRB_VALOR,0)"                                                             ,"","","","","TRB->TRB_HIST","","","",'"Asiento XXX Secuencia 003"',"2","","","","","","","1","01","003", ""}) //El campo CT5_DTVENC es Character eliminado CTOD (Ariel 09/07/04)

DbSelectArea("CT5")
For nI := 1 to Len(aLactoCT5)
	If ! DbSeek(xFilial("CT5")+aLactoCT5[nI][01]+aLactoCT5[nI][02])
		RecLock("CT5",.T.)
		Replace CT5_FILIAL		With xFilial("CT5")
		Replace CT5_LANPAD	With aLactoCT5[nI][01]
		Replace CT5_SEQUEN	With aLactoCT5[nI][02]
		Replace CT5_DESC			With aLactoCT5[nI][03]
		Replace CT5_DC				With aLactoCT5[nI][04]
		Replace CT5_DEBITO		With aLactoCT5[nI][05]
		Replace CT5_CREDIT		With aLactoCT5[nI][06]
		Replace CT5_MOEDAS	With aLactoCT5[nI][07]
		Replace CT5_VLR01		With aLactoCT5[nI][08]
		Replace CT5_VLR02		With aLactoCT5[nI][09]
		Replace CT5_VLR03		With aLactoCT5[nI][10]
		Replace CT5_VLR04		With aLactoCT5[nI][11]
		Replace CT5_VLR05		With aLactoCT5[nI][12]
		Replace CT5_HIST			With aLactoCT5[nI][13]
		Replace CT5_HAGLUT	With aLactoCT5[nI][14]
		Replace CT5_CCD			With aLactoCT5[nI][15]
		Replace CT5_CCC			With aLactoCT5[nI][16]
		Replace CT5_ORIGEM	With aLactoCT5[nI][17]
		Replace CT5_INTERC		With aLactoCT5[nI][18]
		Replace CT5_ITEMD		With aLactoCT5[nI][19]
		Replace CT5_ITEMC		With aLactoCT5[nI][20]
		Replace CT5_CLVLDB	With aLactoCT5[nI][21]
		Replace CT5_CLVLCR	With aLactoCT5[nI][22]
		Replace CT5_ATIVDE		With aLactoCT5[nI][23]
		Replace CT5_ATIVCR		With aLactoCT5[nI][24]
		Replace CT5_TPSALD		With aLactoCT5[nI][25]
		Replace CT5_MOEDLC	With aLactoCT5[nI][26]
		Replace CT5_SBLOTE		With aLactoCT5[nI][27]
		Replace CT5_DTVENC	With aLactoCT5[nI][28]
		MsUnLock()
	EndIf
Next nI
RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaCT5B   ³Autor ³  Simone Mie Sato     ³Data³ 23/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajustar o arquivo de lanamentos padronizados para  		  ³±±
±±³			 ³contabilização da rotina de variação monetária.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaCT5B()
Local aArea := GetArea()
Local aLactoCT5 :={}
Local nI

// Corregido error de sintaxis en la posicion 8 = If(mv_par11==1  .and. !Empty(TRB->TRB_DEBITO,TRB->TRB_VALOR,0) (Ariel 12/07/04)
// Corregido error de sintaxis en la posicion 17 = Debe ser character "Asiento XXX Secuencia... (Ariel 12/07/04)
AADD(aLactoCT5,{ "XXX","001","VARIACIÓN MONETARIA","1","TRB->TRB_DEBITO","                                   ", "123","If(mv_par10==1  .and. !Empty(TRB->TRB_DEBITO),TRB->TRB_VALOR,0)" ,"","","","","TRB->TRB_HIST","","","",'"CTBA381"',"2","","","","","","","1","01","001", ""}) //El campo CT5_DTVENC es Character eliminado CTOD (Ariel 09/07/04)
AADD(aLactoCT5,{ "XXX","002","VARIACIÓN MONETARIA","2","                                   ","TRB->TRB_CREDIT", "123","If(mv_par10==1  .and. !Empty(TRB->TRB_CREDIT),TRB->TRB_VALOR,0)","","","","","TRB->TRB_HIST","","","",'"CTBA381"',"2","","","","","","","1","01","002", ""}) //El campo CT5_DTVENC es Character eliminado CTOD (Ariel 09/07/04)
AADD(aLactoCT5,{ "XXX","003","VARIACIÓN MONETARIA","3","TRB->TRB_DEBITO","TRB->TRB_CREDIT", "123","If(mv_par10==2,TRB->TRB_VALOR,0)"                                                             ,"","","","","TRB->TRB_HIST","","","",'"CTBA381"',"2","","","","","","","1","01","003", ""}) //El campo CT5_DTVENC es Character eliminado CTOD (Ariel 09/07/04)

DbSelectArea("CT5")
For nI := 1 to Len(aLactoCT5)
	If ! DbSeek(xFilial("CT5")+aLactoCT5[nI][01]+aLactoCT5[nI][02])
		RecLock("CT5",.T.)
		Replace CT5_FILIAL		With xFilial("CT5")
		Replace CT5_LANPAD	With aLactoCT5[nI][01]
		Replace CT5_SEQUEN	With aLactoCT5[nI][02]
		Replace CT5_DESC			With aLactoCT5[nI][03]
		Replace CT5_DC				With aLactoCT5[nI][04]
		Replace CT5_DEBITO		With aLactoCT5[nI][05]
		Replace CT5_CREDIT		With aLactoCT5[nI][06]
		Replace CT5_MOEDAS	With aLactoCT5[nI][07]
		Replace CT5_VLR01		With aLactoCT5[nI][08]
		Replace CT5_VLR02		With aLactoCT5[nI][09]
		Replace CT5_VLR03		With aLactoCT5[nI][10]
		Replace CT5_VLR04		With aLactoCT5[nI][11]
		Replace CT5_VLR05		With aLactoCT5[nI][12]
		Replace CT5_HIST			With aLactoCT5[nI][13]
		Replace CT5_HAGLUT	With aLactoCT5[nI][14]
		Replace CT5_CCD			With aLactoCT5[nI][15]
		Replace CT5_CCC			With aLactoCT5[nI][16]
		Replace CT5_ORIGEM	With aLactoCT5[nI][17]
		Replace CT5_INTERC		With aLactoCT5[nI][18]
		Replace CT5_ITEMD		With aLactoCT5[nI][19]
		Replace CT5_ITEMC		With aLactoCT5[nI][20]
		Replace CT5_CLVLDB	With aLactoCT5[nI][21]
		Replace CT5_CLVLCR	With aLactoCT5[nI][22]
		Replace CT5_ATIVDE		With aLactoCT5[nI][23]
		Replace CT5_ATIVCR		With aLactoCT5[nI][24]
		Replace CT5_TPSALD		With aLactoCT5[nI][25]
		Replace CT5_MOEDLC	With aLactoCT5[nI][26]
		Replace CT5_SBLOTE		With aLactoCT5[nI][27]
		Replace CT5_DTVENC	With aLactoCT5[nI][28]
		MsUnLock()
	EndIf
Next nI
RestArea( aArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³Ct381Moedas ³ Autor ³ Davi Torchio        ³ Data ³ 18.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega Array com as moedas para calculo de variacao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct381Moedas(aCols,cMoeda)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Ctba381    			                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array a ser preenchida com moedas para calculo     ³±±
±±³          ³ ExpC1 = Moeda especifica a ser recarregado aCols           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Ct381Moedas(aCols, cMoeda)

Local aMedias := CtbMedias(mv_par01)
Local nTaxa, lAddCols := Len(aCols) = 0, cCriter
Local cBloq	:= ""

dbSelectArea("CTO")
dbSetOrder(1)
If cMoeda = Nil
	dbSeek(xFilial())
Else
	dbSeek(xFilial()+cMoeda,.T.)
Endif
CTP->(DbSetOrder(1))

While !Eof() .And. xFilial() == CTO->CTO_FILIAL
	
	If CTO->CTO_MOEDA = "01"
		DbSkip()
		Loop
	Endif
	
	nTaxa 	:= 0.00
	cCriter := If(lAddCols, CTO->CTO_CRITER, aCols[Val(CTO->CTO_MOEDA) - 1][2])
	
	If cCriter = "1" .And. CTP->(DbSeek(xFilial()+DTOS(mv_par01)+CTO->CTO_MOEDA))
		nTaxa := CTP->CTP_TAXA
	ElseIf cCriter = "2"
		nTaxa := aMedias[Val(CTO->CTO_MOEDA)]
	ElseIf cCriter = "3"
		aDatas 	:= CTBPeriodos(CTO->CTO_MOEDA,mv_par01,,, .F. )		// Retorna data inicial e final
		dbSelectArea("CTP")
		dbSetOrder(1)
		If MsSeek(xFilial()+DTOS(aDatas[1][2])+CTO->CTO_MOEDA)
			cBloq := If(cBloq = Nil, CTP->CTP_BLOQ, cBloq)
			If  cBloq <> "1"	// Moeda não bloqueada
				nTaxa := CTP->CTP_TAXA
			EndIf
		EndIf
		dbSelectArea("CTO")
	ElseIf cCriter = "4"
		nTaxa := If(lAddCols, CTO->CTO_TXINF, aCols[Val(CTO->CTO_MOEDA) - 1][6])
	Endif
	
	If lAddCols
		AADD(aCols, { CTO->CTO_MOEDA, CTO->CTO_CRITER, 0.00, "2", CTO->CTO_BLOQ,;
		nTaxa, CTO->CTO_DESC, CTO->CTO_MOEDA <> "01" } )
	Else
		aCols[Val(CTO->CTO_MOEDA) - 1][6] := nTaxa
	Endif
	
	If cMoeda <> Nil
		Exit
	Endif
	
	DbSkip()
EndDo

If cMoeda = Nil .And. Len(aCols) = 0
	DbSelectArea("CTO")
	dbSeek(xFilial()+"01",.T.)
	AADD(aCols, { "01", " ", 0.00, "2", "1", 0.00, CTO->CTO_DESC, .F. } )
Endif

Return .T.
  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Ct381ConvMF ³ Autor ³ Lucas        ³ Data ³ 28.01.10       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega Array com as moedas para calculo de variacao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct381ConvMF(cMoedaForte)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Ctba381    			                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = cMoedaForte     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ct381ConvMF(cMoedaForte)
If !Empty(cMoedaForte)
	cMoedaForte := StrZero(Val(cMoedaForte),2)
EndIf
Return( cMoedaForte )	
                                        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ GetUTaxa    ³ Autor ³ Lucas        ³ Data ³ 28.01.10       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pegar a taxa do ultimo lancamento de variacao monetaria    ³±±
±±³          ³ para a Conta correspondente e Moeda.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GetUTaxa(cConta,cMoeda)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Ctba381    			                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = cMoedaForte     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GetUTaxa(cConta,cMoeda)
Local aArea		:= GetArea()
Local cQuery   	:= ""
Local aTaxa     := {}
Local dData		:= mv_par01
Local nTaxa     := 0.00

If Select("QRYTAX") > 0
	QRYTAX->(DbCloseArea())
EndIf	

cQuery := "SELECT CT2_DATA, CTP_TAXA"
cQuery += " FROM "
cQuery += RetSqlName("CT2") + " CT2, "
cQuery += RetSqlName("CTP") + " CTP  "
cQuery += " WHERE "
cQuery += "  CT2.CT2_FILIAL = '" + xFilial("CT2") + "' "
cQuery += "  AND CTP.CTP_FILIAL = '" + xFilial("CTP") + "' "
cQuery += "  AND ( CT2.CT2_DEBITO = '" + cConta + "' AND CT2.CT2_ROTINA = 'CTBA381' OR CT2.CT2_CREDIT = '" + cConta + "' AND CT2.CT2_ROTINA = 'CTBA381' ) " 
cQuery += "  AND CT2.CT2_DATA < '" + DTOS(dData) + "' " 
cQuery += "  AND CT2.CT2_MOEDLC = CTP.CTP_MOEDA
cQuery += "  AND CT2.CT2_DATA = CTP.CTP_DATA
cQuery += "  AND CTP.CTP_MOEDA = '" + cMoeda + "' "
cQuery += " ORDER BY CT2_DATA"   		                                                                                                

cQuery := ChangeQuery(cQuery)
		
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYTAX",.T.,.F.)

TcSetField("QRYTAX","CT2_DATA" ,"D",08,0)  
TcSetField("QRYTAX","CTP_TAXA" ,"N",TamSX3("CTP_TAXA")[1],TamSX3("CTP_TAXA")[2])

QRYTAX->(DbGotop())
               
While ! QRYTAX->(Eof())
	AADD(aTaxa,{QRYTAX->CT2_DATA, QRYTAX->CTP_TAXA})                                                           
	QRYTAX->(DbSkip())
End               
QRYTAX->(DbCloseArea())

If Len(aTaxa) > 0
	nTaxa := aTaxa[Len(aTaxa)][2]
EndIf	

RestArea(aArea)
Return( nTaxa )   



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb381OEntºAutor  ³Microsiga           º Data ³  03/25/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna uma array com as demais entidades (cinco em diante) º±±
±±º          ³com conteudo em branco                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ctb381OEnt()
Local aEntid := {}
Local nEntid


If _lDefTopCTB

	If nQtdEntid == NIL
		nQtdEntid:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf	 
	
	aEntid := {}
	For nEntid := 1 TO ( nQtdEntid - 4 ) //quatro entidades sao padrao Conta /CC / Item / Classe de Valor
		aAdd(aEntid, { "", "" } )
	Next

EndIf

Return( aEntid )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct381EntidºAutor  ³Microsiga           º Data ³  22/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pergunta se considera as entidades adicionais de 05 a 09    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ct381Entid(nEntAdic)
Local aParam	:= Array(nEntAdic)
Local aPerg	:= {}
Local nX

SaveInter()

For nX :=1 TO nEntAdic
	aAdd(aPerg ,{3		,"Entidade Contabil "+StrZero(nX+4,2)		,1,{"1=Sim","2=Nao"}								,80,"",.T.})
Next

If !ParamBox( aPerg, "Considera no Calculo da Variação Monetaria" ,aParam ) //"Pesquisar Proxima Ocorrencia"###"Pesquisar" // 90
	For nX := 1 TO nEntAdic
		aParam[nX] := .F.
	Next
Else
	For nX := 1 TO nEntAdic
		If aParam[nX] == 1
			aParam[nX] := .T.
		Else
			aParam[nX] := .F.
		EndIf
	Next
EndIf

RestInter()

Return(aParam)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct381PlanoºAutor  ³Microsiga           º Data ³  22/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o codigo do plano para cada entidade                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ct381Plano( cPlanoEC05,cPlanoEC06,cPlanoEC07,cPlanoEC08,cPlanoEC09 )
Local aArea := GetArea()

dbSelectArea("CT0")
dbSetOrder(1)

If dbSeek( xFilial("CT0")+"05") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC05 := CT0->CT0_ENTIDA
Else
	cPlanoEC05 := " "
EndIf

If dbSeek( xFilial("CT0")+"06") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC06 := CT0->CT0_ENTIDA
Else
	cPlanoEC06 := " "
EndIf

If dbSeek( xFilial("CT0")+"07") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC07 := CT0->CT0_ENTIDA
Else
	cPlanoEC07 := " "
EndIf

If dbSeek( xFilial("CT0")+"08") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC08 := CT0->CT0_ENTIDA
Else
	cPlanoEC08 := " "
EndIf

If dbSeek( xFilial("CT0")+"09") .And. CT0->CT0_ALIAS=="CV0"
	cPlanoEC09 := CT0->CT0_ENTIDA
Else
	cPlanoEC09 := " "
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtSldCub_ ºAutor  ³Microsiga           º Data ³  22/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o saldo atual da chave                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtSldCub_(cCodCubo,aEntidades,dDtSaldo,cMoeda,cTpSaldo)
Local nSaldo := 0
Local cQuery := ""
Local nX

Default cTpSaldo := "1"

cQuery := " SELECT ISNULL( SUM(CVX_SLDCRD-CVX_SLDDEB), 0) SALDO "
cQuery += " FROM " +RetSqlName("CVX")
cQuery += " WHERE "
cQuery += " CVX_FILIAL = '"+xFilial("CVX")+"' "
cQuery += " AND CVX_CONFIG = '"+cCodCubo+"'"
cQuery += " AND CVX_DATA <= '"+DTOS(dDtSaldo)+"'"
cQuery += " AND CVX_MOEDA = '"+cMoeda+"'"
cQuery += " AND CVX_TPSALD = '"+cTpSaldo+"'"
For nX := 1 TO Len(aEntidades)
	cQuery += " AND CVX_NIV"+StrZero(nX,2)+" = '"+If(Empty(aEntidades[nX]),Space(1),aEntidades[nX])+"'"
Next
cQuery += " AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
			
If Select("QRYCVX") > 0
	dbSelectArea("QRYCVX")
	dbCloseArea()
EndIf
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYCVX",.T.,.T.)						
		
dbSelectArea("QRYCVX")				
If QRYCVX->( ! EOF() )
	nSaldo := QRYCVX->SALDO
EndIf

dbSelectArea("QRYCVX")
dbCloseArea()

Return(nSaldo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct381PCub ºAutor  ³Microsiga           º Data ³  22/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o array aEntid para atualizar saldo (CtbGravSaldo) º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ct381PCub(aEntid)
Local nX
Default aEntid := {}

If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

aEntid := {}
For nX := 5 TO nQtdEntid
	aAdd(aEntid, { CT2->&( "CT2_EC"+StrZero(nX,2)+"DB" ), CT2->&( "CT2_EC"+StrZero(nX,2)+"CR" ) })
Next

Return aEntid

