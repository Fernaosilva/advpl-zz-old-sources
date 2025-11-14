#INCLUDE "TPLPCL04.ch"
#include "rwmake.ch"
//Definicao do vetor aCalBico
#DEFINE NCALDATA 1  // Data do bico
#DEFINE NCALBICO 2  // Numero do bico
#DEFINE NCALTANQ 3  // Numero do Tanque
#DEFINE NCALPROD 4  // Codigo do Produto
#DEFINE NCALABER 5  // Saldo de Abertura
#DEFINE NCALENTR 6  // Entradas
#DEFINE NCALAFER 7  // Afericao
#DEFINE NCALVEND 8  // Vendas Quantidade
#DEFINE NCALVLRI 9  // Vendas Valor
#DEFINE NCALVOLD 10 // Volume Disponivel
#DEFINE NCALACUM 11 // Acumulado
#DEFINE NCALVT01 12 // Est. TQ 01
#DEFINE NCALVT02 13 // Est. TQ 02
#DEFINE NCALVT03 14 // Est. TQ 03
#DEFINE NCALVT04 15 // Est. TQ 04
#DEFINE NCALVT05 16 // Est. TQ 05
#DEFINE NCALVT06 17 // Est. TQ 06
#DEFINE NCALVT07 18 // Est. TQ 07
#DEFINE NCALVT08 19 // Est. TQ 08
#DEFINE NCALVT09 20 // Est. TQ 09
#DEFINE NCALVT10 21 // Est. TQ 10
#DEFINE NCALVT11 22 // Est. TQ 11
#DEFINE NCALVT12 23 // Est. TQ 12
#DEFINE NCALVT13 24 // Est. TQ 13
#DEFINE NCALVT14 25 // Est. TQ 14
#DEFINE NCALVT15 26 // Est. TQ 15
#DEFINE NCALVT16 27 // Est. TQ 16
#DEFINE NCALVT17 28 // Est. TQ 17
#DEFINE NCALVT18 29 // Est. TQ 18
#DEFINE NCALVT19 30 // Est. TQ 19
#DEFINE NCALVT20 31 // Est. TQ 20 
#DEFINE NCALNOTA 32 // Notas de Entrada
#DEFINE LACHOU   33 // Se possui dados LF1 D-1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPCLPCL04 บ Autor ณ Pricila Premici    บ Data ณ  05/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Geracao de Livro de Movimentacao de Combustivel            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL Postos de Combustiveis e Lubrificantes                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function  TPLPCL04()

Local aAliasLEI := GetArea("LEI")
Local aAliasSD1 := GetArea("SD1")
Local aAliasSL2 := GetArea("SL2")
Local aCalBico  := {}
Local lRet		  := .T.
Private dDataCalc  := dDatabase
Private _nAbert    := 0
Private _cAbert    := ""                                  
Private _cEntTQ    := ""
Private _cVenTQ    := ""

***************************************************************************************************************************************
Private _cAbert01 := _cAbert02 := _cAbert03 := _cAbert04 := _cAbert05 := _cAbert06 := _cAbert07 := _cAbert08 := _cAbert09 := _cAbert10 := 0
Private _cAbert11 := _cAbert12 := _cAbert13 := _cAbert14 := _cAbert15 := _cAbert16 := _cAbert17 := _cAbert18 := _cAbert19 := _cAbert20 := 0
Private _cEntTQ01 := _cEntTQ02 := _cEntTQ03 := _cEntTQ04 := _cEntTQ05 := _cEntTQ06 := _cEntTQ07 := _cEntTQ08 := _cEntTQ09 := _cEntTQ10 := 0
Private _cEntTQ11 := _cEntTQ12 := _cEntTQ13 := _cEntTQ14 := _cEntTQ15 := _cEntTQ16 := _cEntTQ17 := _cEntTQ18 := _cEntTQ19 := _cEntTQ20 := 0
Private _cVenTQ01 := _cVenTQ02 := _cVenTQ03 := _cVenTQ04 := _cVenTQ05 := _cVenTQ06 := _cVenTQ07 := _cVenTQ08 := _cVenTQ09 := _cVenTQ10 := 0
Private _cVenTQ11 := _cVenTQ12 := _cVenTQ13 := _cVenTQ14 := _cVenTQ15 := _cVenTQ16 := _cVenTQ17 := _cVenTQ18 := _cVenTQ19 := _cVenTQ20 := 0
***************************************************************************************************************************************


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")

If !TelaLMC()
	lRet := .F.
EndIf

If lRet

	MsgRun(STR0001,STR0002,{|| AbreLEI( @aCalBico ) } ) //"Aguarde, Processando bicos..."###"Arquivo de Bicos."
	
	If Len(aCalBico) == 0
		RestArea(aAliasSL2)
		RestArea(aAliasSD1)
		RestArea(aAliasLEI)
		lRet := .F.
	EndIf
	
	If lRet 
	
		Processa( {|| CalcBico(@aCalBico)  }, STR0003 ) //"Acumulando valores dos Bicos"
		
		Processa( {||  GravaLF1(@aCalBico) }, STR0004 ) //"Gravando arquivo de Bicos"
		
		MsgInfo(STR0005) //"Processamento concluido com sucesso."
		
		RestArea(aAliasSL2)
		RestArea(aAliasSD1)
		RestArea(aAliasLEI)
		
		DbSelectArea("LF1")
		LF1->(DbSetOrder(1))
	EndIf

EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTelaLMC   บAutor  ณ Pricila Premici    บ Data ณ  12/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela de LMC                                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TelaLMC()

Local oDlg,oSay,oSay2,oBt1,oBt2,oGet
Local lRet := .F.

oDlg := MSDIALOG():Create()
oDlg:cName     := "oDlg"
oDlg:cCaption  := "Rotina LMC"
oDlg:nLeft     := 0
oDlg:nTop      := 0
oDlg:nWidth    := 285
oDlg:nHeight   := 138
oDlg:lCentered := .T.

oSay := TSAY():Create(oDlg)
oSay:cName     := "oSay"
oSay:cCaption  := STR0006 //"Esta rotina realiza automแticamente o processamento do Livro de Movimenta็ใo de Combustiveis - LMC."
oSay:nLeft     := 4
oSay:nTop      := 6
oSay:nWidth    := 267
oSay:nHeight   := 45
oSay:lWordWrap := .T.


oBt1 := SBUTTON():Create(oDlg)
oBt1:cName    := "oBt1"
oBt1:cCaption := "Ok"
oBt1:nLeft    := 150
oBt1:nTop     := 80
oBt1:nWidth   := 60
oBt1:nHeight  := 28
oBt1:bAction  := {|| lRet := .T. , oDlg:End() }
oBt1:nType    := 1

oBt2 := SBUTTON():Create(oDlg)
oBt2:cName    := "oBt2"
oBt2:cCaption := STR0008 //"Cancelar"
oBt2:nLeft    := 219
oBt2:nTop     := 80
oBt2:nWidth   := 52
oBt2:nHeight  := 22
oBt2:bAction  := {|| oDLg:End() }
oBt2:nType    := 2


oDlg:Activate()

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAbreLEI   บAutor  ณPricila Premici     บ Data ณ  12/15/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe Lancamento de LMC do bico escolhido no   บฑฑ
ฑฑบ          ณdia anterior.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico TPL - Postos de Combustiveis e Lubrificantes    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AbreLEI(aCalBico)

Local nSldFec  := 0
Local _cBico   := ""
Local _cTanque := ""
Local _cProd   := ""
Local cFilLEI	 := xFilial("LEI")
Local cI		 := ""
Local nI		 := 0

DbSelectArea("LEI")
DbSelectArea("LF1")

LEI->(DbSetOrder(3))
LF1->(DbSetOrder(2))

LEI->(DbSeek(xFilial("LEI")))

Do While !LEI->(Eof()) .and. cFilLEI == LEI->LEI_FILIAL	
	
	_cTanque	:= LEI->LEI_TANQUE
	
	_cBico		:= LEI->LEI_BICO	

	_cProd		:= LEI->LEI_PROD	
	
	// Verifica se existe lancamento com data do dia anterior
	If LF1->(DbSeek(xFilial("LF1")+DTOS(dDataCalc-1)+_cProd))
		// Data, Bico, Tanque, Prod, EstFec, Acumul, Vtaq01.
		// Grava aCalBico de acordo com o LF1 D-1.
		Aadd(aCalBico,{dDataCalc,_cBico,_cTanque,_cProd,LF1->LF1_ESTFEC,0,0,0,0,0,LF1->LF1_ACUMUL,LF1->LF1_VTAQ01,;
						LF1->LF1_VTAQ02,LF1->LF1_VTAQ03,LF1->LF1_VTAQ04,LF1->LF1_VTAQ05,LF1->LF1_VTAQ06,LF1->LF1_VTAQ07,;
						LF1->LF1_VTAQ08,LF1->LF1_VTAQ09,LF1->LF1_VTAQ10,LF1->LF1_VTAQ11,LF1->LF1_VTAQ12,LF1->LF1_VTAQ13,;
						LF1->LF1_VTAQ14,LF1->LF1_VTAQ15,LF1->LF1_VTAQ16,LF1->LF1_VTAQ17,LF1->LF1_VTAQ18,LF1->LF1_VTAQ19,;
						LF1->LF1_VTAQ20,"",.T.} )
	Else
		
		SB2->(DbSetOrder(1))
		SB2->(DbSeek(xFilial("SB2")+_cProd))
		While SB2->(!EOF()) .and. xFilial("SB2")+_cProd == SB2->B2_FILIAL + SB2->B2_COD
			
			// Estoque de Abertura Total
			_nAbert  += SB2->B2_QATU
			
			// Estoque de Abertura por Tanque
			_cAbert  := "_cAbert" + SB2->B2_LOCAL
			&_cAbert := SB2->B2_QATU
			
			SB2->(DbSkip())
			
		Enddo
		
		// Data, Bico, Tanque, Prod, EstFec, Acumul, Vtaq01.
		// Grava aCalBico de acordo com O SB2.
		Aadd(aCalBico,{dDataCalc,_cBico,_cTanque,_cProd,_nAbert,0,0,0,0,0,0,_cAbert01,_cAbert02,_cAbert03,;
						_cAbert04,_cAbert05,_cAbert06,_cAbert07,_cAbert08,_cAbert09,_cAbert10,_cAbert11,;
						_cAbert12,_cAbert13,_cAbert14,_cAbert15,_cAbert16,_cAbert17,_cAbert18,_cAbert19,_cAbert20,"",.F.} )
	EndIf
		
	_cTanque	:= ""
	_cBico	  	:= ""
	_cProd		:= ""
	_cAbert	:= ""
	_nAbert  	:= 0
	
	For nI:= 1 to 20		
		cI	:=	"_cAbert" + StrZero(nI,2)
		&cI	:=	0
	Next nI

	LEI->(DbSkip())
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCalcBico  บAutor  ณPricila Premici     บ Data ณ  12/15/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao dos valores do Vetor                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico TPL - Postos de Combustiveis e Lubrificantes    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CalcBico(aCalBico)

Local cTesAfer := GetMV("MV_TESAFER")
Local nTam     := 0
Local nQtNFE   := 0
Local nI       := 0

Local cQuery	:= ""			//Query para selecao de dados no banco de dados                  
Local lQuery	:= .F.			//Verifica a possibilidade  da utilizacao da query
Local lAmbPaf	:= .F. 			//Verifica se ambiente PAF-ECF, para calculo de valores de Aferi็ใo
Local cAlias	:= "LEG"		//Alias utilizado para consulta dos dados na LEG
Local cLitAba	:= ""			//Litros/Volume Abastecido 
Local nTotAfe	:= 0			//Total em litros utilizado para afericao
         
#IFDEF TOP  
	If TcSrvType() <> "AS/400"				
		lQuery := .T.	
	EndIf	
#ENDIF

If LjNfPafEcf(SM0->M0_CGC)
	lAmbPaf := .T.
EndIf

ProcRegua(Len(aCalBico))

For nI := 1 To Len(aCalBico)
	
	IncProc(STR0011 + aCalBico[nI][NCALPROD] ) //"Acumulando valores do Bico "
	
	// Notas de Entrada
	SD1->(DbSetOrder(6))
	If SD1->(DbSeek(xFilial("SD1")+DTOS(dDataCalc)))
		Do While !SD1->(Eof()) .And. SD1->D1_FILIAL+DTOS(SD1->D1_DTDIGIT) == xFilial("SD1")+DTOS(dDataCalc)
			If SD1->D1_COD == aCalBico[nI][NCALPROD]
				If AT(SD1->D1_DOC,aCalBico[nI][NCALNOTA]) == 0
					aCalBico[nI][NCALNOTA] += SD1->D1_DOC
				Endif
				aCalBico[nI][NCALENTR] += SD1->D1_QUANT
			EndIf
			
			// Entrada de Combustivel por Tanque
			_cEntTQ    := "_cEntTQ" + SD1->D1_LOCAL
			&_cEntTQ   := SD1->D1_QUANT
			
			SD1->(DbSkip())
		EndDo
	EndIf
	
	
	// Vendas e Afericao
	SL2->(DbSetorder(2))
	If SL2->(DbSeek(xFilial("SL2")+aCalBico[nI][NCALPROD]+DTOS(dDataCalc)))
		Do While SL2->L2_FILIAL+SL2->L2_PRODUTO+DTOS(SL2->L2_EMISSAO) == xFilial("SL2")+aCalBico[nI][NCALPROD]+DTOS(dDataCalc)
			If SL2->L2_VENDIDO == "S"
				If Sl2->L2_TES == cTesAfer
					aCalBico[nI][NCALAFER] += SL2->L2_QUANT
				Else
					aCalBico[nI][NCALVEND] += SL2->L2_QUANT
					aCalBico[nI][NCALVLRI] += SL2->L2_VLRITEM
					
					// Venda de Combustivel por Tanque
					_cVenTQ   := "_cVenTQ" + SL2->L2_LOCAL
					&_cVenTQ  += SL2->L2_QUANT
					
				EndIf
			Endif
			SL2->(DbSkip())
		EndDo
	EndIf

	//PAF-ECF: Totaliza Aferi็ใo Tabela LEG por Produto
	If lAmbPaf .AND. lQuery	

		cAlias 	:= "LEGTMP"           
		nTotAfe := 0

		If Select(cAlias) > 0
			(cAlias)->(DbCloseArea())
		EndIf

		cQuery	:= "SELECT LEG_LITABA "
		cQuery	+= "FROM " + RetSqlName("LEG") + " LEG "                                                           
		cQuery	+= "INNER JOIN " + RetSqlName("LEI") + " LEI ON LEG_CODBIA = LEI_BICO AND LEG_FILIAL = LEI_FILIAL "		
		
		cQuery	+= "WHERE LEG.D_E_L_E_T_ = '' AND LEG_FILIAL = '" + cFilAnt + "' "	                 	
		cQuery	+= "AND LEI_PROD = '" + aCalBico[nI][NCALPROD] + "' "
		cQuery	+= "AND LEG_DATACO = '"+Dtos(dDataCalc)+"' "            
		cQuery	+= "AND LEG_NUM = '0' " //Abastecimento utilizado para Afericao(LEG_NUM = 0)
								
		cQuery := ChangeQuery( cQuery )
		
		DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
		DbGoTop()		
		
		//Totaliza LEG_LITABA, nao foi utilizado Sum() pois o campo nao eh numerico e devido a compatibilidade de Bancos para realizar um TypeCast
		While !(cAlias)->(Eof())
		
			cLitAba		:= AllTrim(TRANSFORM(Val((cAlias)->LEG_LITABA )/1000,'@E 99999999.999' ))   //Qtde(Litros) com 3 casas decimais         
			cLitAba		:= StrTran( cLitAba, ",", "." )				
			nTotAfe		+= Val(cLitAba)
			
			Conout("cLitAba",cLitAba)
			
			(cAlias)->(DbSkip())  
		End
		
		If	Select(cAlias) > 0
			(cAlias)->(DbCloseArea())
		EndIf		
	
	EndIf
    
	aCalBico[nI][NCALAFER] := nTotAfe	
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaLF1  บAutor  ณMicrosiga           บ Data ณ  12/15/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravacao do Arquivo LF1 - Livro de Movimentacao de Combust. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico TPL - Postos de Combustiveis e Lubrificantes    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GravaLF1(aCalBico)

Local lRegrava	:= .T.
Local nI		:= 0
Local nX		:= 0
Local nNum		:= 0
Local nTamSX3	:= TamSx3("L1_DOC")[1]
Local aTanque	:= {}     
Local cTanque	:= ""
Local _cVenTQ	:= ""
Local _cEntTQ   := ""
Local nValEstI	:= 0
Local cI		:= ""


ProcRegua(Len(aCalBico))

For nI := 1 To Len(aCalBico)
	
	IncProc(STR0012 + aCalBico[nI][NCALPROD] )     //"Gravando bico "
	lRegrava := !(LF1->(DbSeek(xFilial("LF1") + DTOS(aCalBico[nI][NCALDATA]) + aCalBico[nI][NCALPROD] )))
	
	RECLOCK("LF1",lRegrava)
	
	LF1->LF1_FILIAL := xFilial("LF1")
	LF1->LF1_DATA   := aCalBico[nI][NCALDATA]
	LF1->LF1_BICO   := aCalBico[nI][NCALBICO]
	LF1->LF1_TANQUE := aCalBico[nI][NCALTANQ]
	LF1->LF1_PRODUT := aCalBico[nI][NCALPROD]
	
	// Estoque de Abertura Total
	LF1->LF1_ABERT	:= IIf(aCalBico[nI][LACHOU],aCalBico[nI][NCALABER], aCalBico[nI][NCALABER] + aCalBico[nI][NCALVEND] - aCalBico[nI][NCALENTR])	
	
	// Afericao
	LF1->LF1_AFERIC := aCalBico[nI][NCALAFER]
	
	// Vendas
	LF1->LF1_VENDAS := aCalBico[nI][NCALVEND]
	LF1->LF1_VLRITE := aCalBico[nI][NCALVLRI]

	// Notas Fiscais
	LF1->LF1_ENTRAD := aCalBico[nI][NCALENTR]
	For nX := 1 TO 5
		If nX == 1
			LF1->LF1_NOTA   := IIf(!Empty(SUBSTR(aCalBico[nI][NCALNOTA],              1,nTamSX3)),SUBSTR(aCalBico[nI][NCALNOTA],              1,nTamSX3),"")
		ElseIf nX == 2
			LF1->LF1_NOTA02 := IIf(!Empty(SUBSTR(aCalBico[nI][NCALNOTA],    (nTamSX3+1),nTamSX3)),SUBSTR(aCalBico[nI][NCALNOTA],    (nTamSX3+1),nTamSX3),"")
		Else
			nNum := (nX-1)
			&('LF1->LF1_NOTA'+StrZero(nX,2)) := IIf(!Empty(SUBSTR(aCalBico[nI][NCALNOTA],((nTamSX3*nNum)+1),nTamSX3)),SUBSTR(aCalBico[nI][NCALNOTA],((nTamSX3*nNum)+1),nTamSX3),"")
	    EndIf
	Next nX
	
	// Estoque Escritural e Fechamento
	LF1->LF1_ESTESC := LF1->LF1_ABERT + (LF1->LF1_ENTRAD - LF1->LF1_VENDAS)
	LF1->LF1_ESTFEC := LF1->LF1_ABERT + (LF1->LF1_ENTRAD - LF1->LF1_VENDAS)
	
	// Volume Disponivel
	LF1->LF1_VOLDIS := IIf(aCalBico[nI][LACHOU],aCalBico[nI][NCALABER]+ aCalBico[nI][NCALENTR], aCalBico[nI][NCALABER])	
	
	// Acumulador Mensal
	LF1->LF1_ACUMUL := IIf(Day(aCalBico[nI][NCALDATA]) == 1, aCalBico[nI][NCALVLRI]  , aCalBico[nI][NCALACUM] + aCalBico[nI][NCALVLRI])
	
	// Estoque de Abertura de cada Tanque
	//Zera Valores
	For nX := 1 To 20
		cI := StrZero(nX,2)
		&('LF1->LF1_ESTI'+cI) := 0
		&('LF1->LF1_VTAQ'+cI) := 0
	Next nX
	
	aTanque  := StrTokArr(LF1->LF1_TANQUE,"/")
	                
	For nX := 1 To Len(aTanque)
                     
		cTanque := AllTrim(aTanque[nX])
		//Tentar fazer TypeCast para pegar define NCALVT	:= NCALVT + aTanque[nX]
		_cVenTQ		:= "_cVenTQ" + cTanque
		_cEntTQ		:= "_cEntTQ" + cTanque
		
		nValEstI	:= IIf(aCalBico[nI][LACHOU],aCalBico[nI][Val(cTanque)+11],aCalBico[nI][Val(cTanque)+11] + &_cVenTQ - &_cEntTQ)
			
		&('LF1->LF1_ESTI'+cTanque) := nValEstI
		&('LF1->LF1_VTAQ'+cTanque) := nValEstI - &_cVenTQ + &_cEntTQ
	Next nX
	
	LF1->(MsUnLock())
	
Next

Return
