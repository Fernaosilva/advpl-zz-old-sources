#include "PROTHEUS.CH"
#include "FONT.CH"
#include "COLORS.CH"
#include "ICEA201.CH"
#include "MSGRAPHI.CH"

#define IMPACTO			1
#define PROBABILIDADE	2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA201    ³Autor  ³ Lucas				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Avaliacao de Riscos, Metodo Mosler...        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA201MoslerClick|Autor  ³ Lucas			| Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar criterios de cada risco (ProbabilidadexImpactos)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201MoslerClick(ExpO1,ExpN1,ExpN2,ExpA1)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMark                                       ³±±
±±³          ³ ExpN1 = Posicao do elemento do MarkBrowse                  ³±±
±±³          ³ ExpN2 = Numero do Folder                                   ³±±
±±³          ³ ExpA1 = Array com riscos a avaliar                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA201MoslerClick(oMark,nPosElem,nFolder,aRiscos)

Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0

Local oRisco
Local oDscRisco
Local oTipoRisco
Local oImpacto
Local oProbab
Local oDscTpRisc

Local cRisco     := ""
Local cCodRisco  := ""
Local cDscRisco  := ""
//Local cTipoRisco := Space(06)
Local cDscTpRisc := Space(80)
Local cProbab    := STR0025		//"Probalidade"
Local cImpactos  := STR0026		//"Impacto"

Local aProbab  := {}
Local aImpacto := {}

Local aCriterio := { STR0050, STR0051, STR0052, STR0053, STR0054, STR0055, STR0056 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro := STR0013	//"Classificao de criterios"
Local nControl  := 0
Local oDlgRisk

Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")

Local nPosFuncao := 0
Local nPosSubsti := 0
Local nPosProfun := 0
Local nPosExtens := 0
Local nPosProbab := 0
Local nPosImpFin := 0
Local nPosTipo   := 0     
Local nPosIRisco := 0
Local nPosRRisco := 0

Local nPanel   := 1

Local cFuncao
Local oFuncao

Local nK := 4
Local nFaixa := 0
Local nPercProb := 0
Local aTabelaPb := {}

If Len(aRiscos) == 0
	Return
EndIf

aGraphAux 	:= {}

nPosFuncao := Ascan(aHeadICJ,"ICJ_FUNCAO")
nPosSubsti := Ascan(aHeadICJ,"ICJ_SUBST")
nPosProfun := Ascan(aHeadICJ,"ICJ_PROFUN")
nPosExtens := Ascan(aHeadICJ,"ICJ_EXTENS")
nPosProbab := Ascan(aHeadICJ,"ICJ_PB")
nPosImpact := Ascan(aHeadICJ,"ICJ_IMPACT")
nPosTipo   := Ascan(aHeadICJ,"ICJ_TIPO")
nPosIRisco := Ascan(aHeadICJ,"ICJ_ITEM")
nPosRRisco := Ascan(aHeadICJ,"ICJ_DESC")

ICJ->(DbSetOrder(1))
ICJ->(DbSeek(xFilial("ICJ")+ICH->ICH_EVENTO+aRiscos[nPosElem][nPosIRisco]))

PRIVATE lChange := If(lVisual,.F.,.T.)
PRIVATE nQtdClick := 0
PRIVATE oObjGet

PRIVATE nOpcMosler := 0
PRIVATE nFuncao    := 1
PRIVATE nSubstit   := 1
PRIVATE nProfund   := 1
PRIVATE nExtensao  := 1
PRIVATE nProbab    := 1
PRIVATE nImpacto   := 1
PRIVATE cTipoRisco := CriaVar("ICJ_TIPO")

If !Empty(ICJ->ICJ_TIPO)
	cTipoRisco := ICJ->ICJ_TIPO
	cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
EndIf
If !Empty(ICJ->ICJ_FUNCAO)
	nFuncao := Val(ICJ->ICJ_FUNCAO)
EndIf
If !Empty(ICJ->ICJ_SUBST)
	nSubstit := Val(ICJ->ICJ_SUBST)
EndIf
If !Empty(ICJ->ICJ_PROFUN)
	nProfund := Val(ICJ->ICJ_PROFUN)
EndIf
If !Empty(ICJ->ICJ_EXTENS)
	nProfund := Val(ICJ->ICJ_EXTENS)
EndIf
If !Empty(ICJ->ICJ_PB)
	nProbab := Abs(Val(ICJ->ICJ_PB)-6)
EndIf	
If !Empty(ICJ->ICJ_IMPACT)
	nImpacto := Abs(Val(ICJ->ICJ_IMPACT)-6)
EndIf	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inverter a Marca do elemento do Objeto oMark.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aRiscos[nPosElem][1] == -1
	aRiscos[nPosElem][1] := 1
Else
	If nPosTipo > 0
		cTipoRisco := aRiscos[nPosElem][nPosTipo]
		cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
	EndIf
EndIf

cCodRisco := aRiscos[nPosElem][nPosIRisco]
cDscRisco := aRiscos[nPosElem][nPosRRisco]

nPanel  := 1
nOption := 1
nUsado  := 0

//Criterios de Impactos
aImpacto := {STR0015,;		//Muito Alto
STR0016,;		//Alto
STR0017,;    	//Normal
STR0018,;    	//Baixo
STR0019}		//Muito Baixo

//Criterios da Probabilidade
aProbab	 := {STR0020,;		//Muito Alta
STR0021,;		//Alta
STR0022,;    	//Normal
STR0023,;    	//Baixa
STR0024}		//Muito Baixa

//Criterios da Funcao - "F"
aFuncao := {STR0030,;		//Muito Gravamente
STR0031,;		//Gravamente
STR0032,;    	//Medianamente
STR0033,;    	//Levemente
STR0034}		//Muito Levemente

//Criterios da Substituicao - "S"
aSubstit := {STR0035,;		//Muito Dificilmente
STR0036,;		//Dificilmente
STR0037,;    	//Sem muitas Dificuldades
STR0038,;    	//Facilmente
STR0039}		//Muito Facilmente

//Criterios da Profundidade - "P"
aProfund := {STR0040,;		//Muito Graves
STR0041,;		//Graves
STR0042,;    	//Limitadas
STR0043,;    	//Leves
STR0044}		//Muito Leves

//Criterios da Extensao - "E"
aProfund := {STR0045,; 		//Carater Internacional
STR0046,;		//Carater Nacional
STR0047,;    	//Regional
STR0048,;    	//Local
STR0049}		//Carater Individual

DEFINE MSDIALOG oDlgRisk FROM  05,10 TO 28,80 TITLE cCadastro //"Classificacao de criteiros"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define botoes para navegacao das perguntas.					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 157, 105 BUTTON STR0056 SIZE 35,10 FONT oDlgRisk:oFont ;
ACTION (nPanel := ICEA201GoBack(nPanel,oDlgRisk));
OF oDlgRisk PIXEL   WHEN (nPanel != 1)				//"<<Anterior"

@ 157, 145 BUTTON STR0057 SIZE 35,10 FONT oDlgRisk:oFont ;
ACTION ( If(ICEA200Tp(cTipoRisco,oDscTpRisc,@cDscTpRisc),nPanel:=ICEA201Next(nPanel,oDlgRisk),.F.) );
OF oDlgRisk PIXEL   WHEN (nPanel != 6)				//"Proxima>>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o Scrool na tela de criterios...   					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oScrollBox := TScrollBox():New(oDlgRisk,055,002, 087,274,.T.,.T.,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,002 SAY STR0014 OF oDlgRisk	PIXEL SIZE 45,09
@ 05,040 MSGET oRisco	 VAR cCodRisco	PICT "@!" OF oDlgRisk PIXEL SIZE 20,09 	WHEN .F.

@ 17,002 SAY STR0027 OF oDlgRisk	PIXEL SIZE 45,09
@ 17,040 MSGET oDscRisco VAR cDscRisco	PICT "@!" OF oDlgRisk SIZE 206,20 PIXEL when .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 40,002 SAY STR0028 OF oDlgRisk	PIXEL SIZE 45,09 COLOR CLR_HBLUE	//"Tipo de Risco"
@ 40,040 MSGET oTipoRisco VAR cTipoRisco PICT "@!" F3 "I1" OF oDlgRisk	PIXEL SIZE 19,09;
VALID ICEA200Tp(cTipoRisco,oDscTpRisc,@cDscTpRisc)
@ 40,075 MSGET oDscTpRisc VAR cDscTpRisc PICT "@!" OF oDlgRisk PIXEL SIZE 171,09

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 1. Criterio "F"-Funcionalidade/Mosler...               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@  05,008 	SAY aCriterio[1]  OF oScrollBox PIXEL SIZE 120,09 COLOR CLR_HBLUE

@  23,015	RADIO oFuncao VAR nFuncao 3D SIZE 90,12 ;
PROMPT aFuncao[1],aFuncao[2],aFuncao[3],aFuncao[4],aFuncao[5];
OF oScrollBox PIXEL ON CHANGE (oFuncao:Refresh(.F.)) WHEN lChange
SetFocus(oFuncao:hWnd)

ACTIVATE MSDIALOG oDlgRisk CENTERED

If 	nOpcMosler == 1  .AND. lChange
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtencao dos criterios para calcular Probabilidade e Impacto       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 To Len(aHeadICJ)
		If AllTrim(aHeadICJ [nI]) == "ICJ_TIPO"
			aRiscos[nPosElem][nI] := cTipoRisco
		EndIf
		If AllTrim(aHeadICJ [nI]) == "ICJ_FUNCAO"
			aRiscos[nPosElem][nI] := StrZero(nFuncao,2)
		EndIf
		If AllTrim(aHeadICJ[nI]) == "ICJ_SUBST"
			aRiscos[nPosElem][nI] := StrZero(nSubstit,2)
		EndIf
		If AllTrim(aHeadICJ[nI]) == "ICJ_PROFUN"
			aRiscos[nPosElem][nI] := StrZero(nProfund,2)
		EndIf
		If AllTrim(aHeadICJ [nI]) == "ICJ_EXTENS"
			aRiscos[nPosElem][nI] := StrZero(nExtensao,2)
		EndIf
		If AllTrim(aHeadICJ[nI]) == "ICJ_PB"
			aRiscos[nPosElem][nI] := StrZero(nProbab,2)
		EndIf
		If AllTrim(aHeadICJ[nI]) == "ICJ_IMPACT"
			aRiscos[nPosElem][nI] := StrZero(nImpacto,2)
		EndIf		
	Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar criterios e calcular variaveis                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("ICJ")
	DbSetOrder(1)
	If DbSeek(xFilial("ICJ")+ICH->ICH_EVENTO+aRiscos[nPosElem][nPosIRisco])
		If nPosElem > 0
			RecLock("ICJ",.F.)
			If nPosTipo > 0
				Replace ICJ_TIPO	With cTipoRisco
			EndIf
			If nPosFuncao > 0
				Replace ICJ_FUNCAO	With aRiscos[nPosElem][nPosFuncao]
			EndIf	
			If nPosSubsti > 0
				Replace ICJ_SUBST	With aRiscos[nPosElem][nPosSubsti]
			EndIf
			If nPosProfun > 0
				Replace ICJ_PROFUN	With aRiscos[nPosElem][nPosProfun]
			EndIf
			If nPosExtens > 0
				Replace ICJ_EXTENS	With aRiscos[nPosElem][nPosExtens]
			EndIf	
			If nPosProbab > 0
				Replace ICJ_PB		With ICEInvProb(VAL(aRiscos[nPosElem][nPosProbab]))
			EndIf
			If nPosImpact > 0
				Replace ICJ_IMPACT	With ICEInvProb(VAL(aRiscos[nPosElem][nPosImpact]))
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ a.) Calcular a Magnitude do Risco [ M = I + D ]                       ³
			//| Onde: I = Importancia do Sucesso -> I = F x S (Funcao x Substituicao) |
			//|       D = Danos Causados -> D = P x E (Profundidade x Extensao        |                                      
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Replace ICJ_IMPFCS	With (Val(ICJ_FUNCAO) * Val(ICJ_SUBST))
			Replace ICJ_DANOS	With (Val(ICJ_PROFUN) * Val(ICJ_EXTENS))
			Replace ICJ_MAGUIN	With (ICJ_IMPFCS + ICJ_DANOS)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ b.) Calcular a Perda Esperada [ Pe = Pb * If ]                        ³
			//| Onde: Pb = Criterio da Probabilidade                                  |
			//|       If = Criterio do Impacto Financeiro                             |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Replace ICJ_PE	With (Val(ICJ_PB) * Val(ICJ_IMPFIN))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ c.) Calcular  Probabilidade.                                          |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quatificacao do Risco | Nivel de Criticidade | Probabilidade  (Pb%)    | 		                      
			//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//|        2-250         |     Muito Baixo      |            0-20         |
            //ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//|      251-500         |        Pequeno       |         20,1-40         |
            //ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//|      501-750         |        Normal        |         40,1-60         |
            //ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//|      751-1000        |        Grande        |         60,1-80         |
            //ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//|     1001-1250        |        Elevado       |         80,1-100        |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            aTabelaPB := {{   0,20},;
                          {20.1,40},;
                          {40.1,60},;
                          {60.1,80},;
                          {80.1,100}}
                   
            nK := 4 //(Constante)
            nFaixa := 0
            If aTabelaPB[Val(ICJ_PB)][1] >= 0 .AND. aTabelaPB[Val(ICJ_PB)][2] <=20
             	nFaixa := 0
            ElseIf aTabelaPB[Val(ICJ_PB)][1] >= 20.1 .AND. aTabelaPB[Val(ICJ_PB)][2] <= 40
             	nFaixa := 20.1
            ElseIf aTabelaPB[Val(ICJ_PB)][1] >= 40.1 .AND. aTabelaPB[Val(ICJ_PB)][2] <= 60
             	nFaixa := 40.1
            ElseIf aTabelaPB[Val(ICJ_PB)][1] >= 60.1 .AND. aTabelaPB[Val(ICJ_PB)][2] <= 80
             	nFaixa := 60.1
            ElseIf aTabelaPB[Val(ICJ_PB)][1] >= 80.1 .AND. aTabelaPB[Val(ICJ_PB)][2] <= 100
            	nFaixa := 80.1
	        EndIf
	        nPercProb := nFaixa + (nK * Val(ICJ_PB)) 
	        If Round(nPercProb,2) > 100      // O máximo valor  e 100
	        	Replace ICJ_PROBAB	With 100	         	
	        Else
	        	Replace ICJ_PROBAB	With Round(nPercProb,2)	         	
	        EndIf
			MsUnLock()
		EndIf	
	EndIf
EndIf
RestArea(aArea)
Return( aRiscos )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA201Imp |Autor  ³ Lucas		  		³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar o Impacto dos Riscos x Perda Esperada...           ³±±
±±³          ³ Metodo Mosler.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201Imp() 			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                   							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA201Imp(oMark,nPosElem,aRiscos)

Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0
Local nOpcA  := 0

Local oRisco
Local oDscRisco
Local oTipoRisco
Local oImpacto
Local oImpPb
Local oImpFin
Local oPerda
Local oImpClass

Local cRisco     := ""
Local cCodRisco  := ""
Local cDscRisco  := ""
Local cTipoRisco := Space(06)
Local cDscTpRisc := Space(80)

Local nImpPb    := 0
Local nImpFin   := 0
Local nPerda    := 0
Local cImpacto  := ""
Local cImpClass := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro := STR0013	//"Avaliacao de impactos"
Local nControl  := 0
Local oDlgImp

Local nPosTipo:= Ascan(aHeadICJ,"ICJ_TIPO")
Local lIntQNC := GetNewPar("MV_ICEXQNC","2") == "1"
Local nPosIRisco := Ascan(aHeadICJ,"ICJ_ITEM")
Local nPosRRisco := Ascan(aHeadICJ,"ICJ_DESC")

Local cFNC := CriaVar("ICJ_FNC")
Local cRev := CriaVar("ICJ_REV")
Local cPlanoAcao := CriaVar("ICJ_CODACA")
Local cRevAcao := CriaVar("ICJ_REVACA")
Local lPlanAllMethod := ( GetNewPar("MV_ICEACAO","2") == "1" )

Local aClassRisco := {}
Local oClassRisco
Local nQuadrante := 0

Local nPX5Filial:= 1
Local nPX5Chave	:= 3
Local nPX5Descr	:= 4
Local aRetSX5I3 := FWGetSX5("I3")
Local aRetSX5I4 := FWGetSX5("I4")
Local cFilSX5	:= xFilial("SX5")

PRIVATE lChange := If(lVisual,.F.,.T.)
PRIVATE nQtdClick := 0
PRIVATE oObjGet

If Len(aRiscos) == 0
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inverter a Marca do elemento do Objeto oMark.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aRiscos[nPosElem][1] == -1
	aRiscos[nPosElem][1] := 1
Else
	If nPosTipo > 0
		cTipoRisco := aRiscos[nPosElem][nPosTipo]
		cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
	EndIf
EndIf


cCodRisco := aRiscos[nPosElem][nPosIRisco]
cDscRisco := aRiscos[nPosElem][nPosRRisco]

nFolder := 1
nI      := 1
nOption := 1
nUsado  := 0

ICJ->(DbSetOrder(1))
ICJ->(DbSeek(xFilial("ICJ")+ICH->ICH_EVENTO+cCodRisco))

//cCodRisco := aRiscos[nPosElem][2]
//cDscRisco := aRiscos[nPosElem][3]

nFolder := 1
nI      := 1
nOption := 1
nUsado  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregar Impacto da Matriz de Vulnerabildade (SX5)...         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aImpacto := {}

If !Empty(aRetSX5I3) .AND. aScan(aRetSX5I3,{|x| x[nPX5Filial]==cFilSX5})>0
	For nX := 1 to Len(aRetSX5I3)
		If  aRetSX5I3[nX][nPX5Filial] == cFilSX5
			AADD(aImpacto,AllTrim(aRetSX5I3[nX][nPX5Chave])+"-"+aRetSX5I3[nX][nPX5Descr])
		EndIf
	Next nX
	cImpacto := aImpacto[1]
EndIf

nImpPB := ICJ->ICJ_PROBAB
nPerda := ICJ->ICJ_PERDA

aImpN := { 0, 25, 50, 75, 100 }
nImpacto := 0
If !Empty(ICJ->ICJ_IMPACT)
	cImpacto := aImpacto[Val(ICJ->ICJ_IMPACT)]
	nImpacto := aImpN[Val(ICJ->ICJ_IMPACT)]
	nImpFin := nImpacto
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregar Classificacao do Risco (SX5 Tabela I4)...            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aClassRisco := {}
If !Empty(aRetSX5I4) .AND. aScan(aRetSX5I4,{|x| x[nPX5Filial]==cFilSX5})>0
	For nX := 1 to Len(aRetSX5I4)
		If  aRetSX5I4[nX][nPX5Filial] == cFilSX5
			AADD(aClassRisco,aRetSX5I4[nX][nPX5Descr])
		EndIf
	Next nX
EndIf

If 	ICJ->ICJ_PROBAB >= 50 .AND. VAL(ICJ->ICJ_IMPACT) >= 3
	nQuadrante := 4
ElseIf ICJ->ICJ_PROBAB < 50  .AND. VAL(ICJ->ICJ_IMPACT) >= 3
    nQuadrante := 2
ElseIf ICJ->ICJ_PROBAB >= 50 .AND. VAL(ICJ->ICJ_IMPACT) < 3
    nQuadrante := 3
ElseIf ICJ->ICJ_PROBAB < 50  .AND. VAL(ICJ->ICJ_IMPACT) < 3
	nQuadrante := 1
EndIf   

If nQuadrante > 0
	cImpClass := aClassRisco[nQuadrante]
EndIf

nPerda := nImpFin * nImpPb

DEFINE MSDIALOG oDlgImp FROM  05,10 TO 27,74 TITLE cCadastro //"Classificacao de criteiros"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,002 SAY STR0014 OF oDlgImp	 PIXEL SIZE 45,09
@ 05,040 MSGET oRisco	 VAR cCodRisco	PICT "@!" OF oDlgImp PIXEL SIZE 20,09 	WHEN .F.

@ 17,002 SAY STR0027 OF oDlgImp	 PIXEL SIZE 45,09
@ 17,040 MSGET oDscRisco VAR cDscRisco	PICT "@!" OF oDlgImp SIZE 206,20 PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 40,002 SAY STR0028 OF oDlgImp	PIXEL SIZE 45,09 COLOR CLR_HBLUE	//"Tipo de Risco"
@ 40,040 MSGET oTipoRisco VAR cTipoRisco PICT "@!" OF oDlgImp	PIXEL SIZE 19,09 WHEN .F.
@ 40,075 MSGET oDscTpRisc VAR cDscTpRisc PICT "@!" OF oDlgImp PIXEL SIZE 171,09 WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Impactos e Probabilidades para compor a Perda Esperada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 57,002 TO 140, 246 LABEL STR0063 OF oDlgImp PIXEL

@ 67,005 SAY STR0064  OF oDlgImp	PIXEL SIZE 70,09 COLOR CLR_HBLUE	//"Impacto Vulnerabilidade"
@ 75,005 COMBOBOX oImpacto VAR cImpacto ITEMS aImpacto OF oDlgImp	PIXEL SIZE 70,40		WHEN lChange

@ 67,105 SAY STR0065 OF oDlgImp	PIXEL SIZE 50,09 COLOR CLR_HBLUE	//"probabilidade"
//@ 75,105 MSGET oImpPb VAR nImpPb	 PICT PesqPict("ICJ","ICJ_PROBAB") OF oDlgImp	PIXEL SIZE 50,09	WHEN .F.
@ 75,105 MSGET oImpPb VAR nImpPb	 PICT "@E 999.99" OF oDlgImp	PIXEL SIZE 50,09	WHEN .F.

@ 67,180 SAY STR0066 OF oDlgImp	PIXEL SIZE 55,09 COLOR CLR_HBLUE	//"Impacto Financeiro"
@ 75,180 MSGET oImpFin VAR nImpFin	 PICT "@E 9,999,999.99" OF oDlgImp VALID ICEA201PE(nImpFin,nImpPb,@nPerda,oPerda) PIXEL SIZE 50,09	 WHEN lChange

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perda Esperada e Classificacao...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 090,005 SAY STR0067 OF oDlgImp PIXEL SIZE 70,09 COLOR CLR_HBLUE	//"Perda Esperada"
@ 098,005 MSGET oPerda VAR nPerda   	 PICT "@E 9,999,999.99" OF oDlgImp	PIXEL SIZE 70,09		WHEN lChange

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar FNC, Plano de Acao e gravar dados na tab de Riscos.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPlanAllMethod
	@ 090,105 SAY STR0068 OF oDlgImp	PIXEL SIZE 90,09 COLOR CLR_HBLUE	//"Plano de Acao"
	If lIntQNC 
		@ 098, 105 BUTTON STR0069   SIZE 55,11 FONT oDlgImp:oFont ;
			ACTION ( If(ICE200IsPlano(.T.),QNC030Alt("QI3",0,3),MsgStop(STR0070))) OF oDlgImp PIXEL   //"Plano de Acao>>"
	Else
		@ 098, 105 BUTTON STR0069   SIZE 55,11 FONT oDlgImp:oFont ;
			ACTION ( If(ICE200IsPlano(.F.),ICEA200Plano(),MsgStop(STR0070))) OF oDlgImp PIXEL   //"Plano de Acao>>"
	EndIf
EndIf

@ 115,005 SAY STR0071 OF oDlgImp	PIXEL SIZE 90,09 COLOR CLR_HBLUE	//"Classificacao"
@ 123,005 MSGET oImpClass VAR cImpClass	 PICT "@!" OF oDlgImp	PIXEL SIZE 226,09 WHEN .F.

DEFINE SBUTTON FROM 147, 177 TYPE 1 ACTION ( nOpcA := 1, If(ICEA200IOk(cImpacto),oDlgImp:End(),.F.)) ENABLE OF oDlgImp
DEFINE SBUTTON FROM 147, 216 TYPE 2 ACTION ( nOpcA := 2, oDlgImp:End()) ENABLE OF oDlgImp

ACTIVATE MSDIALOG oDlgImp CENTERED //VALID (nOpcA == 1 .And. ICEA200IOk())

If 	nOpcA == 1	.AND. lChange

	If lIntQNC 
		cFNC := QI2->QI2_FNC
		cRevFNC := QI2->QI2_REV
		If !Empty(QI2->QI2_CODACA)
			cPlanoAcao := QI3->QI3_CODIGO
			cRevAcao := QI3->QI3_REV
		EndIf	
    Else
		cPlanoAcao := ICM->ICM_CODIGO
		cRevAcao := ICM->ICM_REV   
    EndIf
    
	DbSelectArea("ICJ")
	DbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar Impactos e Perda Esperada                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If DbSeek(xFilial("ICJ")+ICH->ICH_EVENTO+aRiscos[nPosElem][nPosIRisco])
		RecLock("ICJ",.F.)
		Replace ICJ_IMPVUL	With cImpacto
		Replace ICJ_IMPFIN	With nImpFin
		Replace ICJ_PERDA	With nPerda
		Replace ICJ_CLASSE	With StrZero(nQuadrante,1) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar codigo da FNC e Revisao, somente qdo MV_EICXQNC=="1"... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lIntQNC
			Replace ICJ_FNC		With cFNC
			Replace ICJ_REV		With cRevFNC
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar codigo do Plano de Acao e Revisao da QNC...     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Replace ICJ_CODACA	With cPlanoAcao
		Replace ICJ_REVACA	With cRevAcao	
		MsUnLock()
	EndIf
EndIf
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA201Gra ³ Autor ³ Lucas                ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibir Grafico de Risco (Matriz de Vulnerabilidade).       ³±±
±±³          ³ Metodo Mosler.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201Gra(ExpO1,ExpA1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Revisao do Produto                                  ³±±
±±³          ³ ExpA1: Indica se montou o browse para escolha dos ensaios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA201Gra()
Local oDlgGraph
Local oSer
Local oVisual
Local oPloter
Local oBmpGraph
Local cCbx := "Pontos"
Local nCbx := 3
Local nVisual := 1
Local nSerie  := 3
Local nSerie2 := 1
Local nMoeda  := 1
Local cPanel  := " "
Local oPanel

Local aArea := GetArea()
Local lRiskClass := .T.
Local aDados  := {}
Local aMatriz := {}
Local cArqSPC := ""
Local cDir := GetMV("MV_QDIRGRA")
Local nI := 0
Local nX := 0
Local aProbab  := { "0%","25%","50%","75%","100%" }
Local aImpacto := { 0,1,2,3,4 }
Local nPagepoints := 10
Local aColors := {}
Local aLin := { 52, 072, 084, 104, 124 }
Local aCol := { 55, 110, 160, 220, 285 }
Local aEixoY := {}

//Local lGraphColor := ( GetNewPar("MV_ICEGRAP","2") == "1" )
Local lGraphColor := .F.

Local nPX5Filial:= 1
Local nPX5Descr	:= 4
Local aRetSX5I3 := FWGetSX5("I3")
Local aRetSX5I4 := FWGetSX5("I4")
Local cFilSX5	:= xFilial("SX5")

aGraphAux := {}

// Verifica se o diretorio do grafico é  um  diretorio Local
If !QA_VerQDir(cDir) 
	Return
EndIf 

If !Empty(aRetSX5I3) .AND. aScan(aRetSX5I3,{|x| x[nPX5Filial]==cFilSX5})>0
	For nX := 1 to Len(aRetSX5I3)
		If  aRetSX5I3[nX][nPX5Filial] == cFilSX5
			AADD(aEixoY,AllTrim(aRetSX5I3[nX][nPX5Descr]))
		EndIf
	Next nX
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao das cores para utilizacao do objeto oGraphic...      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aColors,  CLR_BLACK     )
AAdd( aColors,  CLR_BLUE      )
AAdd( aColors,  CLR_GREEN     )
AAdd( aColors,  CLR_CYAN      )
AAdd( aColors,  CLR_RED       )
AAdd( aColors,  CLR_MAGENTA   )
AAdd( aColors,  CLR_BROWN     )
AAdd( aColors,  CLR_HGRAY     )
AAdd( aColors,  CLR_LIGHTGRAY )
AAdd( aColors,  CLR_GRAY      )
AAdd( aColors,  CLR_HBLUE     )
AAdd( aColors,  CLR_HGREEN    )
AAdd( aColors,  CLR_HCYAN     )
AAdd( aColors,  CLR_HRED      )
AAdd( aColors,  CLR_HMAGENTA  )
AAdd( aColors,  CLR_YELLOW    )
AAdd( aColors,  CLR_WHITE     )

DbSelectArea("ICJ")
DbSetOrder(1)
If DbSeek(xFilial("ICJ")+ICH->ICH_EVENTO)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr arquivo ICJ para montar para ordenado com Probabilidade |
	//| e Impactos                                                     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nColor := 0
	lRiskClass := .T.
	While !Eof() .AND. ICJ_FILIAL == xFilial("ICJ");
		.AND. ICJ_EVENTO == ICH->ICH_EVENTO
			
		If nColor > 17
			nColor := 0
		EndIf
		nColor ++
			
		If Empty(ICJ_PROBAB) .AND. Empty(ICJ_IMPACT)
			lRiskClass := .F.
//			Exit
		EndIf
		
		If lRiskClass
			AADD(aMatriz,{AllTrim(ICJ_ITEM),ICJ_PROBAB,ICJ_IMPACT,aColors[nColor]})
		EndIf

		DbSelectArea("ICJ")
		DbSkip()
		lRiskClass := .T.
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao das coordenadas X,Y para usar no metodo ADD(nSerie... |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aXY := {{1,"0%"},;
{2,"25%"},;
{3,"50%"},;
{4,"75%"},;
{5,"100%"}}

aMsGraph := AClone(aXY)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialogo para apresentacao da imagem ou grafico...               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgGraph FROM 0,0 TO 450,700 PIXEL TITLE STR0072	//Matriz de Vulnerabilidade

DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

// Layout da janela
@ 000, 000 BITMAP oBmp RESNAME "ProjetoAP" oF oDlgGraph SIZE 50, 250 NOBORDER WHEN .F. PIXEL

@ 003, 035 SAY STR0073 FONT oBold PIXEL //"Classificao de Riscos"

@ 014, 035 TO 16 ,400 LABEL '' OF oDlgGraph  PIXEL
@ 014, 035 TO 16 ,400 LABEL '' OF oDlgGraph  PIXEL

cPanel := " "
@ 020, 015 MSPANEL oPanel PROMPT cPanel OF oDlgGraph CENTERED ;
	  	COLOR  CLR_WHITE,CLR_WHITE  SIZE 320,158 RAISED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pinta grafico no Dialogo...                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If __language == "ENGLISH"
	If lGraphColor .AND. File("GR_RISKENC.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKENC.BMP" SIZE 320, 158 OF oPanel PIXEL
	ElseIf File("GR_RISKENG.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKENG.BMP" SIZE 320, 158 OF oPanel PIXEL
	EndIf
ElseIf __language == "SPANISH"
	If lGraphColor .AND. File("GR_RISKSPC.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKSPC.BMP" SIZE 320, 158 OF oPanel PIXEL
	ElseIf File("GR_RISKSPA.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKSPA.BMP" SIZE 320, 158 OF oPanel PIXEL
	EndIf
Else
	If lGraphColor .AND. File("GR_RISKPOC.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKPOC.BMP" SIZE 320, 158 OF oPanel PIXEL
	ElseIf File("GR_RISKPOR.BMP")
		@ 000, 000 BITMAP oBmpGraph RESOURCE "GR_RISKPOR.BMP" SIZE 320, 158 OF oPanel PIXEL
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime as coordenadas do Eixo Y. (Impactos)...                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 038, 262 SAY  aEixoY[5] OF oDlgGraph PIXEL FONT oBold		SIZE 45,12
@ 063, 262 SAY  aEixoY[4] OF oDlgGraph PIXEL FONT oBold		SIZE 45,12
@ 088, 262 SAY  aEixoY[3] OF oDlgGraph PIXEL FONT oBold		SIZE 45,12
@ 112, 262 SAY  aEixoY[2] OF oDlgGraph PIXEL FONT oBold		SIZE 45,12
@ 137, 262 SAY  aEixoY[1] OF oDlgGraph PIXEL FONT oBold		SIZE 45,12

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime os titulos dos eixos X e Y (Probabilidade x Impactos)... |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 207, 050 TO 209 ,400 LABEL '' OF oDlgGraph  PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de botoes para impressao, envio de email ao Dialogo.    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//@ 190, 211 	BUTTON STR0074 SIZE 40,12 OF oDlgGraph PIXEL ACTION CtbGrafPrint(oGraphic) WHEN .F.
//@ 190, 253 	BUTTON STR0075 SIZE 40,12 OF oDlgGraph PIXEL ACTION PmsGrafMail(oGraphic)  WHEN .F.
@ 190, 295  BUTTON STR0076 SIZE 40,12 OF oDlgGraph PIXEL  ACTION ICESaveGraphic(oDlgGraph,oPanel,"MOSLER") //"&Sair"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Plota os paineis, representado cada Risco nos Quadrantes...      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ICEA201PP(oPanel,aMatriz)

ACTIVATE MSDIALOG oDlgGraph CENTER
                      
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA201GoBack³ Autor ³ Lucas             ³ Data ³ 08/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apresentar tela para avaliacao dos criterios Mosler.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201GoBack()  		                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA201GoBack(nPanel,oDlgRisk)
Local aFuncao  := {}
Local aSubstit := {}
Local aProfund := {}
Local aExtensao := {}
Local aProbab  := {}
Local aImpacto := {}

Local oFuncao  := ""
Local oSubsTit := ""
Local oProfund := ""
Local oExtensao := ""
Local oProbab  := ""
Local oImpacto := ""

Local aCriterio := { STR0050, STR0051, STR0052, STR0053, STR0054, STR0055, STR0056 }

//Criterios de Impactos
aImpacto := {STR0015,;		//Muito Alto
STR0016,;		//Alto
STR0017,;    	//Normal
STR0018,;    	//Baixo
STR0019}		//Muito Baixo

//Criterios da Probabilidade
aProbab	 := {STR0020,;		//Muito Alta
STR0021,;		//Alta
STR0022,;    	//Normal
STR0023,;    	//Baixa
STR0024}		//Muito Baixa

//Criterios da Funcao - "F"
aFuncao := {STR0030,;		//Muito Gravamente
STR0031,;		//Gravamente
STR0032,;    	//Medianamente
STR0033,;    	//Levemente
STR0034}		//Muito Levemente

//Criterios da Substituicao - "S"
aSubstit := {STR0035,;		//Muito Dificilmente
STR0036,;		//Dificilmente
STR0037,;    	//Sem muitas Dificuldades
STR0038,;    	//Facilmente
STR0039}		//Muito Facilmente

//Criterios da Profundidade - "P"
aProfund := {STR0040,;		//Muito Graves
STR0041,;		//Graves
STR0042,;    	//Limitadas
STR0043,;    	//Leves
STR0044}		//Muito Leves

//Criterios da Extensao - "E"
aExtensao := {STR0045,; 	//Carater Internacional
STR0046,;		//Carater Nacional
STR0047,;    	//Regional
STR0048,;    	//Local
STR0049}		//Carater Individual

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o Scrool na tela de criterios...   					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oScrollBox := TScrollBox():New(oDlgRisk,055,002, 087,274,.T.,.T.,.T.)

nPanel--

If nPanel == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 1. Criterio "F"-Funcionalidade/Mosler...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[1]   OF oScrollBox PIXEL SIZE 120,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oFuncao VAR nFuncao 3D SIZE 90,12 ;
	PROMPT aFuncao[1],aFuncao[2],aFuncao[3],aFuncao[4],aFuncao[5];
	OF oScrollBox PIXEL ON CHANGE (oFuncao:Refresh(.F.)) WHEN lChange
	SetFocus(oFuncao:hWnd)
ElseIf nPanel == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 2. Criterio "S"-Substituicao/Mosler...                 ³
	//À0ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[2]   OF oScrollBox PIXEL SIZE 120,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oSubstit VAR nSubstit 3D SIZE 90,12 ;
	PROMPT aSubstit[1],aSubstit[2],aSubstit[3],aSubstit[4],aSubstit[5];
	OF oScrollBox PIXEL ON CHANGE (oSubstit:Refresh(.F.)) WHEN lChange
	SetFocus(oSubstit:hWnd)  
	
ElseIf nPanel == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 3. Criterio "P"-Profundidade/Mosler...                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[3]   OF oScrollBox PIXEL SIZE 120,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oProfund VAR nProfund 3D SIZE 90,12 ;
	PROMPT aProfund[1],aProfund[2],aProfund[3],aProfund[4],aProfund[5];
	OF oScrollBox PIXEL ON CHANGE (oProfund:Refresh(.F.)) WHEN lChange
	SetFocus(oProfund:hWnd)
ElseIf nPanel == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 4. Criterio "E"-Extensao/Mosler...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[4]   OF oScrollBox PIXEL SIZE 120,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oExtensao VAR nExtensao 3D SIZE 90,12 ;
	PROMPT aExtensao[1],aExtensao[2],aExtensao[3],aExtensao[4],aExtensao[5];
	OF oScrollBox PIXEL ON CHANGE (oExtensao:Refresh(.F.)) WHEN lChange
	SetFocus(oExtensao:hWnd)
ElseIf nPanel == 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 5. Criterio "Pb"-Probabilidade/Mosler...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[5]   OF oScrollBox PIXEL SIZE 120,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oProbab VAR nProbab 3D SIZE 90,12 ;
	PROMPT aProbab[1],aProbab[2],aProbab[3],aProbab[4],aProbab[5];
	OF oScrollBox PIXEL ON CHANGE (oProbab:Refresh(.F.)) WHEN lChange
	SetFocus(oProbab:hWnd)
ElseIf nPanel == 6
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 6. Criterio "If"-Impacto Financeiro/Mosler...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[6]   OF oScrollBox PIXEL SIZE 120,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oImpacto VAR nImpacto 3D SIZE 90,12 ;
	PROMPT aImpacto[1],aImpacto[2],aImpacto[3],aImpacto[4],aImpacto[5];
	OF oScrollBox PIXEL ON CHANGE (oImpacto:Refresh(.F.)) WHEN lChange
	SetFocus(oImpacto:hWnd)
	
	DEFINE SBUTTON FROM 70, 177 TYPE 1 ACTION ( nOpcMosler := 1, oDlgRisk:End()) ENABLE OF oDlgRisk
	DEFINE SBUTTON FROM 70, 216 TYPE 2 ACTION ( nOpcMosler := 2, oDlgRisk:End()) ENABLE OF oDlgRisk
	
EndIf
Return(nPanel)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA201Next  ³ Autor ³ Lucas             ³ Data ³ 08/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apresentar tela para avaliacao dos criterios Mosler.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201Next()     		                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA201Next(nPanel,oDlgRisk)
Local aFuncao  := {}
Local aSubstit := {}
Local aProfund := {}
Local aExtensao := {}
Local aProbab  := {}
Local aImpacto := {}

Local cFuncao  := ""
Local cSubsTit := ""
Local cProfund := ""
Local cExtensao := ""
Local cProbab  := ""
Local cImpacto := "'

Local oFuncao  := ""
Local oSubsTit := ""
Local oProfund := ""
Local oExtensao := ""
Local oProbab  := ""
Local oImpacto := ""

Local aCriterio := { STR0050, STR0051, STR0052, STR0053, STR0054, STR0055, STR0056 }

//Criterios de Impactos
aImpacto := {STR0015,;		//Muito Alto
STR0016,;		//Alto
STR0017,;    	//Normal
STR0018,;    	//Baixo
STR0019}		//Muito Baixo

//Criterios da Probabilidade
aProbab	 := {STR0020,;		//Muito Alta
STR0021,;		//Alta
STR0022,;    	//Normal
STR0023,;    	//Baixa
STR0024}		//Muito Baixa

//Criterios da Funcao - "F"
aFuncao := {STR0030,;		//Muito Gravamente
STR0031,;		//Gravamente
STR0032,;    	//Medianamente
STR0033,;    	//Levemente
STR0034}		//Muito Levemente

//Criterios da Substituicao - "S"
aSubstit := {STR0035,;		//Muito Dificilmente
STR0036,;		//Dificilmente
STR0037,;    	//Sem muitas Dificuldades
STR0038,;    	//Facilmente
STR0039}		//Muito Facilmente

//Criterios da Profundidade - "P"
aProfund := {STR0040,;		//Muito Graves
STR0041,;		//Graves
STR0042,;    	//Limitadas
STR0043,;    	//Leves
STR0044}		//Muito Leves

//Criterios da Extensao - "E"
aExtensao := {STR0045,; 	//Carater Internacional
STR0046,;		//Carater Nacional
STR0047,;    	//Regional
STR0048,;    	//Local
STR0049}		//Carater Individual

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o Scrool na tela de criterios...   					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oScrollBox := TScrollBox():New(oDlgRisk,055,002, 087,274,.T.,.T.,.T.)

nPanel++

If nPanel == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 1. Criterio "F"-Funcionalidade/Mosler...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[1]	OF oScrollBox PIXEL SIZE 120,18 COLOR CLR_HBLUE
	
	@  23,015	RADIO oFuncao VAR nFuncao 3D SIZE 90,12 ;
	PROMPT aFuncao[1],aFuncao[2],aFuncao[3],aFuncao[4],aFuncao[5];
	OF oScrollBox PIXEL ON CHANGE (oFuncao:Refresh(.F.)) WHEN lChange
	SetFocus(oFuncao:hWnd)
ElseIf nPanel == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 2. Criterio "S"-Substituicao/Mosler...                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[2]   OF oScrollBox PIXEL SIZE 120,18 COLOR CLR_HBLUE
	
	@  23,015	RADIO oSubstit VAR nSubstit 3D SIZE 90,12 ;
	PROMPT aSubstit[1],aSubstit[2],aSubstit[3],aSubstit[4],aSubstit[5];
	OF oScrollBox PIXEL ON CHANGE (oSubstit:Refresh(.F.)) WHEN lChange
	SetFocus(oSubstit:hWnd)
ElseIf nPanel == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 3. Criterio "P"-Profundidade/Mosler...                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[3]   OF oScrollBox PIXEL SIZE 120,18 COLOR CLR_HBLUE
	
	@  23,015	RADIO oProfund VAR nProfund 3D SIZE 90,12 ;
	PROMPT aProfund[1],aProfund[2],aProfund[3],aProfund[4],aProfund[5];
	OF oScrollBox PIXEL ON CHANGE (oProfund:Refresh(.F.)) WHEN lChange
	SetFocus(oProfund:hWnd)
ElseIf nPanel == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 4. Criterio "E"-Extensao/Mosler...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[4]   OF oScrollBox PIXEL SIZE 120,18 COLOR CLR_HBLUE
	
	@  23,015	RADIO oExtensao VAR nExtensao 3D SIZE 90,12 ;
	PROMPT aExtensao[1],aExtensao[2],aExtensao[3],aExtensao[4],aExtensao[5];
	OF oScrollBox PIXEL ON CHANGE (oExtensao:Refresh(.F.)) WHEN lChange
	SetFocus(oExtensao:hWnd)
ElseIf nPanel == 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 5. Criterio "Pb"-Probabilidade/Mosler...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[5]   OF oScrollBox PIXEL SIZE 120,18 COLOR CLR_HBLUE
	
	@  23,015	RADIO oProbab VAR nProbab 3D SIZE 90,12 ;
	PROMPT aProbab[1],aProbab[2],aProbab[3],aProbab[4],aProbab[5];
	OF oScrollBox PIXEL ON CHANGE (oProbab:Refresh(.F.)) WHEN lChange
	SetFocus(oProbab:hWnd)
ElseIf nPanel == 6
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 6. Criterio "If"-Impacto Financeiro/Mosler...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[6]   OF oScrollBox PIXEL SIZE 120,18 COLOR CLR_HBLUE
	
	@  23,015	RADIO oImpacto VAR nImpacto 3D SIZE 90,12 ;
	PROMPT aImpacto[1],aImpacto[2],aImpacto[3],aImpacto[4],aImpacto[5];
	OF oScrollBox PIXEL ON CHANGE (oImpacto:Refresh(.F.)) WHEN lChange
	SetFocus(oImpacto:hWnd)
	
	DEFINE SBUTTON FROM 70, 177 TYPE 1 ACTION ( nOpcMosler := 1, oDlgRisk:End()) ENABLE OF oScrollBox
	DEFINE SBUTTON FROM 70, 216 TYPE 2 ACTION ( nOpcMosler := 2, oDlgRisk:End()) ENABLE OF oScrollBox 
	
EndIf
Return(nPanel)  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA201IsPlano ³ Autor ³ Lucas           ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar se ja existe plano de acao associado ao risco.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA201IsPlano(ExpL2)	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL2 := Flag que identica integracao com SIGAQNC.   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := .T. ou .F.                              	   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA201IsPlano(lQNC)
Local aArea := GetArea()
Local lRet := .T.
If lQNC
	QI3->(DbSetOrder(1))
	If !Empty(ICI->ICI_CODACA) .AND. QI3->(DbSeek(xFilial("QI3")+ICI->ICI_CODACA+ICI->ICI_REVACA))
		lRet := .F.
	EndIf
Else
	ICM->(DbSetOrder(1))
	If !Empty(ICI->ICI_CODACA) .AND. ICM->(DbSeek(xFilial("ICM")+ICI->ICI_CODACA+ICI->ICI_REVACA))
		lRet := .F.
	EndIf
EndIf	
RestArea(aArea)
Return(lRet)	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA201Plano   ³ Autor ³ Lucas           ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registrar Plano de Acao qdo nao houver integracao entre o  ³±±
±±³          ³ modulo SIGAQNC ou seja, MV_ICEXQNC == "2".                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA201Plano()       	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NULL                                                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA201Plano()
Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local nLin := 0
Local nOpcA  := 0

Local oCodAcao
Local oMemoAcao
Local oDataPrev
Local oResponsavel
Local oNomeResp
Local aQNC := {}
Local cQNC := GetSXENum("ICM","ICM_QNCTRL")

Local cCodAcao := ICEQNCNum("ICM","ICM_CODIGO",cQNC)
Local cMemoAcao
Local dDataPrev := CtoD("  /  /  ")
Local cResponsavel := CriaVar("ICM_MAT")
Local cNomeResp := CriaVar("IC2_NOME")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro := STR0058+STR0062
Local oDlgAcao

Private aMemos    := {{"ICM_CODACA","ICM_DESCRI"}} // Array resp. pela gravacao dos campos memo

DEFINE MSDIALOG oDlgAcao FROM  05,05 TO 22,95 TITLE cCadastro 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita Código e Revisao do Plano...                      	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 15,005 SAY STR0058 OF oDlgAcao	 PIXEL SIZE 45,09	COLOR CLR_HBLUE
	@ 14,050 MSGET oCodAcao	 VAR cCodAcao		 PICT PesqPict("ICM","ICM_CODIGO") OF oDlgAcao PIXEL SIZE 60,09 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita descricao do plano de acao...                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 26 ,005 SAY STR0059  OF oDlgAcao	PIXEL SIZE 120,09	COLOR CLR_HBLUE
	@ 34 ,005 GET oMemoAcao	  VAR cMemoAcao MEMO SIZE 252,40 PIXEL OF oDlgAcao VALID oMemoAcao:Refresh()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita data prevista de implementacao do plano de acao...   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 76,005 SAY STR0060 OF oDlgAcao		PIXEL SIZE 105,09 COLOR CLR_HBLUE
	@ 76,070 MSGET oDataPrev VAR dDataPrev	PICT "@D" OF oDlgAcao SIZE 060,09 PIXEL 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita codigo do responsavel pelo plano de acao...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 89,005 SAY STR0061 OF oDlgAcao		PIXEL SIZE 45,09 COLOR CLR_HBLUE
	@ 89,040 MSGET oResp VAR cResponsavel	PICT "@!" F3 "IC2" VALID ICEA201Resp(oNomeResp,@cNomeResp) OF oDlgAcao SIZE 060,09 PIXEL 

	@ 89,108 MSGET oNomeResp VAR cNomeResp	PICT "@!" OF oDlgAcao SIZE 151,09 PIXEL 

ACTIVATE MSDIALOG oDlgAcao	ON INIT EnchoiceBar(oDlgAcao,{||nOpcA := 1,If(ICEA201POk() ,oDlgAcao:End(),nOpcA:=0)},{||oDlgAcao:End()})

If 	nOpcA == 1
	DbSelectArea("ICM")
	DbSetOrder(1)
	If ! DbSeek(xFilial("ICM")+cCodAcao+"00")
		RecLock("ICM",.T.)
		Replace ICM_FILIAL		With xFilial("ICM")
		Replace ICM_CODIGO		With cCodAcao
		Replace ICM_REV			With "00"
		Replace ICM_DTPREV   	With dDataPrev
		Replace ICM_ABERTU		With dDataBase
		Replace ICM_MAT			With cResponsavel
		Replace ICM_STATUS		With "1"	//Registrada...
		MsUnLock()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza descricao do plano de acao atraves de MEMO. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSMM(ICM->ICM_CODACA,,,cMemoAcao,1,,,"ICM","ICM_CODACA") 

		ConfirmSX8()
		MsUnLock()
	EndIf
EndIf
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA201PE  |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcular Perda Esperada com base no Impacto/Probabilidade. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201PE(ExpN1,ExpN2,ExpN3,ExpO1)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 := Valor do Impacto Financeiro.                      ³±±
±±³          ³ ExpN2 := Percentual da Probabilidade.                      ³±±
±±³          ³ ExpN3 := Perda Esperada (Passagem por Referencia)          ³±± 
±±³          ³ ExpO1 := Objeto oPerda                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA201PE(nImpFin,nImpPb,nPerda,oPerda)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcular Perda Esperada:                                      ³
//³ PE := (Impacto Financeirto * Probabilidade )            	  ³
//³ Onde: Impacto Financeiro (Definido pelo Gestor de Riscos)     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPerda := nImpFin * nImpPb
oPerda:Refresh()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA201Resp|Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Responsavel                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201Resp(ExpO,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Objeto oNomeResp                                  ³±± 
±±³          ³ ExpC1 := Variavel com Nome do Responsavel                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA201Resp(oNomeResp,cNomeResp)
Local lRet := .T.
QAA->(dbSetOrder(1))
QAA->(dbSeek(xFilial("QAA")+IC2->IC2_MAT))
cNomeResp := QAA->QAA_NOME
oNomeResp:Refresh()
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA201POk |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Dialogo do Plano de Acao.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201POk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA201POk()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA201OkMosler|Autor  ³ Lucas		  	| Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Dialogo do Plano de Acao.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201POk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA201OkMosler(oDlgRisk)
oDlgRisk:End()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA201PP³ Autor ³ Lucas                 ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara coordenadas para plotagem do pontos no grafico.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201PP(ExpO1,ExpA1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Revisao do Produto                                  ³±±
±±³          ³ ExpA1: Indica se montou o browse para escolha dos ensaios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201,ICEA202,ICEA203                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA201PP(oPanel,aMatriz)

aEval(aMatriz,{|e| ICEA201Ploter(e,oPanel,aMatriz)})

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA201Ploter ³ Autor ³ Lucas            ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Plotar os pontos no grafico de Riscos (GR_ITEM.BMP).      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA201Ploter(ExpA1,ExpO1,ExpA2)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1:= Array usado no metood o Code Block.                ³±±
±±³          ³ ExpO1:= Objeto do Dialogo oDlgGraph.                       ³±±
±±³          ³ ExpA2:= Array com os pontos da matriz de riscos.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201,ICEA202,ICEA203                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA201Ploter(e,oPanel,aMatriz)

Local oBmp
Local cBmp
Local nX := 0
Local nY := 0
//Local aLin := { 135,  108,  83,  60,  34 }
Local aLin := { 115, 088,  63,  40,  14 } 
Local aCol := {  16, 232 } 
Local Z := e[1]
//Local cProcName	:= Upper( AllTrim( ProcName(3) ) )

//Private lIsAlpha	:= !( cProcName == "ICEA202GRA" )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Calcular coordenada da probabilidade, elemento e[2] esta em % de 0 a 100 |
//| Aplicar regra de tres    100  --> 116                                    |
//|                          e[2] -->  x                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If e[2] == 0
	nX := 16
ElseIf e[2] == 100
	nX := 232
ElseIf e[2] < 50		
	nX := (e[2] * aCol[2])/100
	nX := nX + 06
ElseIf e[2] == 50
	nX := (e[2] * aCol[2])/100
	nX := 124
ElseIf e[2] > 50 .AND. e[2] < 75
	nX := (e[2] * 124)/50    //aCol[2]
   //nX := nX - 4
ElseIf e[2] >= 75		
	nX := (e[2] * aCol[2])/100
	nX := nX + 06
EndIf	
//IF lIsAlpha
	nY := aLin[Val(e[3])]
//Else
//	nY := aLin[e[3]]
//EndIf
if 	nY >= 116 // Impede que o ponto  saia  do  grafico
	nY := 115
EndIf

// Plota  os  pontos coincidentes (Maximo 5 pontos) em volta  do primeiro ponto
nAuxPB := nX
nAuxIMP:= nY   
nX := Ascan(aGraphAux,{|x| x[2] == nAuxPB .AND. x[3] == nAuxIMP } ) 
nY := 0
While !( nX == 0)
	If aGraphAux[nX,4] == 0
		nAuxPB  := nAuxPB  + 13 
	    nY := 1
	EndIf
	If aGraphAux[nX,4] == 1                      
		nAuxPB  := nAuxPB  - 06
		nAuxIMP := nAuxIMP - 12
		nY := 2
	EndIf  
	If aGraphAux[nX,4] == 2   
		nAuxPB  := nAuxPB  - 14  //-15
		nY := 3
	EndIf
	If aGraphAux[nX,4] == 3     
		nAuxPB  := nAuxPB  - 6
		nAuxIMP := nAuxIMP + 12
	    nY := 0
	EndIf  
    nX := Ascan(aGraphAux,{|x| x[2] == nAuxPB .AND. x[3] == nAuxIMP } ) 
	If nY==0
		nX := 0 //Para  mais de 5 pontos eu saio
	EndIf
EndDo
aAdd(aGraphAux,{Z,nAuxPB,nAuxIMP,nY})

nX := nAuxPB	//Probabilidade
nY := nAuxIMP	//Impactos



cBmp := "GR_BLUE"+AllTrim(StrZero(Val(e[1]),2))+".BMP"
cPanel := Str(Val(e[1]),Len(e[1]))

@ nY, nX BITMAP oBmp FILENAME cBmp SIZE 16, 16 OF oPanel PIXEL NOBORDER
oBmp:LTRANSPARENT := .T. 

Return
