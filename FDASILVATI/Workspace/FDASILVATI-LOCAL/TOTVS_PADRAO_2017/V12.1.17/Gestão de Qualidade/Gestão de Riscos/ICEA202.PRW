#include "PROTHEUS.CH"
#include "FONT.CH"
#include "COLORS.CH"
#include "ICEA202.CH"
#include "MSGRAPHI.CH"

#define IMPACTO			1
#define PROBABILIDADE	2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA202    ³Autor  ³ Lucas				³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Avaliacao de Riscos, Metodo T. Fine...       ³±±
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
±±³Fun‡…o    ³ICEA202TFineClick |Autor  ³ Lucas			| Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar criterios de cada risco (ProbabilidadexImpactos)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202TFineClick(ExpO1,ExpN1,ExpN2,ExpA1)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMark                                       ³±±
±±³          ³ ExpN1 = Posicao do elemento do MarkBrowse                  ³±±
±±³          ³ ExpN2 = Numero do Folder                                   ³±±
±±³          ³ ExpA1 = Array com riscos a avaliar                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA202TFineClick(oMark,nPosElem,nFolder,aRiscos)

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
Local cDscTpRisc := Space(80)
Local cProbab    := STR0025		//"Probalidade"
Local cImpactos  := STR0026		//"Impacto"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro := STR0013	//"Classificao de criterios"
Local nControl  := 0
Local oDlgRisk

Local aCriterio := { STR0015, STR0016, STR0017, STR0063 }
Local aConseq := {}
Local aExposicao := {}
Local aProbab := {}
Local aImpacto := {}

Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")

Local nPosConsec := 0
Local nPosExposi := 0
Local nPosGC := 0
Local nPosProbab := 0
Local nPosPb := 0

Local nPosTipo := 0
Local nPanel := 1  

Local nPosIRisco := 0
Local nPosRRisco := 0

Local cFuncao
Local oFuncao

Local nK := 5.56
Local nFaixa := 0
Local nPercProb := 0
Local aTabelaGC := {}
Local aTabelaPB := {}
Local aNotaPb := {0.1,0.5,1,3,6,10}

If Len(aRiscos) == 0
	Return
EndIf

ICK->(DbSetOrder(1))
ICK->(DbSeek(xFilial("ICK")+ICH->ICH_EVENTO+aRiscos[nPosElem][2]))

PRIVATE lChange    := If(lVisual,.F.,.T.)
PRIVATE nQtdClick  := 0
PRIVATE oObjGet
PRIVATE nOpcTFine  := 0
PRIVATE nConseq    := 1
PRIVATE nExposicao := 1
PRIVATE nGrauCriti := 1
PRIVATE nProbab    := 1
PRIVATE nPB 	   := 1
PRIVATE nImpacto   := 1
PRIVATE cTipoRisco := CriaVar("ICK_TIPO")

aGraphAux 	:= {}

If !Empty(ICK->ICK_TIPO)
	cTipoRisco := ICK->ICK_TIPO
	cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
EndIf
If !Empty(ICK->ICK_CONS)
	nConseq    := ABS(Val(ICK->ICK_CONS)-7)
EndIf
If !Empty(ICK->ICK_EXP)
	nExposicao := ABS(Val(ICK->ICK_EXP)-7)
EndIf	
//If !Empty(ICK->ICK_PROBAB)
//	nProbab := ICK->ICK_PROBAB
//EndIf
//If !Empty(ICK->ICK_GC)
//	nGrauCriti := ICK->ICK_GC
//EndIf	
If !Empty(ICK->ICK_PB)
	nPB := Abs(Val(ICK->ICK_PB)-7)
EndIf	
If !Empty(ICK->ICK_IMPACT)
	nImpacto := abs(Val(ICK->ICK_IMPACT)-6)
EndIf	

nPosTipo   := Ascan(aHeadICK,"ICK_TIPO")
nPosConsec := Ascan(aHeadICK,"ICK_CONS")
nPosExposicao := Ascan(aHeadICK,"ICK_EXP")
nPosProbab := Ascan(aHeadICK,"ICK_PROBAB")
nPosGC     := Ascan(aHeadICK,"ICK_GC")
nPosPB     := Ascan(aHeadICK,"ICK_PB")
nPosImpact := Ascan(aHeadICK,"ICK_IMPACT")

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

nPosIRisco := Ascan(aHeadICK,"ICK_ITEM")
nPosRRisco := Ascan(aHeadICK,"ICK_DESC")

cCodRisco := aRiscos[nPosElem][nPosIRisco]
cDscRisco := aRiscos[nPosElem][nPosRRisco]

nPanel  := 1
nOption := 1
nUsado  := 0

//Criterios de Consequencia
aConseq := {STR0018,;		//Catastrofico 
			STR0019,;		//Severo        
			STR0020,;    	//Grave         
			STR0021,;    	//Moderado      
			STR0022,;       //Leve          
			STR0023}		//Nenhum        

//Criterios de Exposicao
aExposicao := {STR0024,;	//Varias Vezes ao Dia 			 				
		       STR0025,;	//Uma Vez ao Dia, Frequentemente 				
			   STR0026,;    //Uma Vez Por Semana ou ao Mes, Ocasionalmente  
			   STR0027,;    //Uma Vez ao Ano ou ao Mes, Irregularmente      
			   STR0028,;	//Raramente Possivel, sabe-se que ocorre,mas nao com frequencia 
			   STR0029}		//Remotamente Possivel, Nao Sabe se ja Ocorreu   

//Criterios da Probabilidade
aProbab := {STR0030,;		//Espera-se que aconteca					     
			STR0031,;		//Completamnete Possivel, 50% de chance		      
			STR0032,;    	//Coincidencia se ocorrer                         
			STR0033,;    	//Coincidencia remota, sabe-se que ja ocorreu     
			STR0034,;		//Extremamente remota, porem, possivel            
			STR0035}		//Praticamente impossivel,uma chance em um milhao 

//Criterios de Impactos
aImpacto := {STR0064,;		//Muito Alto
			 STR0065,;		//Alto
			 STR0066,;    	//Normal
			 STR0067,;    	//Baixo
			 STR0068}		//Muito Baixo

DEFINE MSDIALOG oDlgRisk FROM  05,10 TO 28,80 TITLE cCadastro //"Classificacao de criteiros"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define botoes para navegacao das perguntas.					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 157, 105 BUTTON STR0036 SIZE 35,10 FONT oDlgRisk:oFont ;
	ACTION (nPanel := ICEA202GoBack(nPanel,oDlgRisk));
	OF oDlgRisk PIXEL   WHEN (nPanel != 1)				//"<<Anterior"

	@ 157, 145 BUTTON STR0037 SIZE 35,10 FONT oDlgRisk:oFont ;
	ACTION ( If(ICEA200Tp(cTipoRisco,oDscTpRisc,@cDscTpRisc),nPanel:=ICEA202Next(nPanel,oDlgRisk),) );
	OF oDlgRisk PIXEL   WHEN (nPanel != 4)				//"Proxima>>"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza o Scrool na tela de criterios...   					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oScrollBox := TScrollBox():New(oDlgRisk,055,002, 095,274,.T.,.T.,.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe codigo e descricao do Risco...                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 05,002 SAY STR0038 OF oDlgRisk	PIXEL SIZE 45,09					//"Risco"
	@ 05,040 MSGET oRisco	 VAR cCodRisco	PICT "@!" OF oDlgRisk PIXEL SIZE 20,09 	WHEN .F.

	@ 17,002 SAY STR0039 OF oDlgRisk	PIXEL SIZE 45,09					//"Descricao"
	@ 17,040 MSGET oDscRisco VAR cDscRisco	PICT "@!" OF oDlgRisk SIZE 206,20 PIXEL when .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe codigo e descricao do Risco...                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 40,002 SAY STR0040 OF oDlgRisk	PIXEL SIZE 45,09 COLOR CLR_HBLUE	//"Tipo de Risco"
	@ 40,040 MSGET oTipoRisco VAR cTipoRisco PICT "@!" F3 "I1" OF oDlgRisk	PIXEL SIZE 19,09;
	VALID ICEA200Tp(cTipoRisco,oDscTpRisc,@cDscTpRisc)  
	@ 40,075 MSGET oDscTpRisc VAR cDscTpRisc PICT "@!" OF oDlgRisk PIXEL SIZE 171,09

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 1. Criterio da Consequencia/Willian T. Fine...         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[1]  OF oScrollBox	 PIXEL SIZE 120,09 COLOR CLR_HBLUE

	@  23,015	RADIO oConseq VAR nConseq    3D SIZE 120,12 ;
	PROMPT aConseq[1],aConseq[2],aConseq[3],aConseq[4],aConseq[5],aConseq[6];
	OF oScrollBox PIXEL ON CHANGE (oConseq:Refresh(.F.)) WHEN lChange
	SetFocus(oConseq:hWnd)

ACTIVATE MSDIALOG oDlgRisk CENTERED

If 	nOpcTFine == 1 .AND. lChange
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtencao dos criterios para calcular Probabilidade e Impacto       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 To Len(aHeadICK)
		If AllTrim(aHeadICK [nI]) == "ICK_TIPO"
			aRiscos[nPosElem][nI] := cTipoRisco
		EndIf
		If AllTrim(aHeadICK [nI]) == "ICK_CONS"
			aRiscos[nPosElem][nI] := STRZERO(ABS(nConseq-7),2)
		EndIf
		If AllTrim(aHeadICK[nI]) == "ICK_EXP"
			aRiscos[nPosElem][nI] := STRZERO(ABS(nExposicao-7),2)
		EndIf
		If AllTrim(aHeadICK[nI]) == "ICK_PB"
			aRiscos[nPosElem][nI] := STRZERO(ABS(nPb-7),2)
		EndIf
		If AllTrim(aHeadICK[nI]) == "ICK_IMPACT"
			aRiscos[nPosElem][nI] := ICEInvProb(nImpacto)
		EndIf
	Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar criterios e calcular variaveis                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("ICK")
	DbSetOrder(1)
	If DbSeek(xFilial("ICK")+ICH->ICH_EVENTO+aRiscos[nPosElem][nPosIRisco])
		If nPosElem > 0
			RecLock("ICK",.F.)
			If nPosTipo > 0
				Replace ICK_TIPO	With aRiscos[nPosElem][nPosTipo]
			EndIf
			If nPosConsec > 0
				Replace ICK_CONS	With aRiscos[nPosElem][nPosConsec]
			EndIf	
			If nPosExposi > 0
				Replace ICK_EXP		With aRiscos[nPosElem][nPosExposi]
			EndIf
			If nPosPb > 0
				Replace ICK_PB		With Strzero(Val(aRiscos[nPosElem][nPosPb]),2)
			EndIf
			If nPosImpact > 0
				Replace ICK_IMPACT	With Strzero(Val(aRiscos[nPosElem][nPosImpact]),2)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ a.) Calcular Grau de Criticidade [ GC = C * E * Pb ]                  ³
			//| Onde: C = Consequencia, E = Exposicao e Pb = Probabilidade            |                                      
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Replace ICK_GC		With (Val(ICK_CONS) * Val(ICK_EXP) * Val(ICK_PB))   
		    aRiscos[nPosElem][nPosGC] := (Val(ICK_CONS) * Val(ICK_EXP) * Val(ICK_PB))   

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ b.) Calcular a Perda Esperada [ Pe = Pb * If ]                        ³
			//| Onde: Pb = Criterio da Probabilidade                                  |
			//|       If = Criterio do Impacto Financeiro                             |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ c.) Calcular Probabilidade [ P = I + M ] 		                      ³
			//| Onde: I = Importancia do FCS, M = Magnitude                           |                   
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ c.) Calcular  Probabilidade.                                          |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quantificacao do Risco| Grau de Criticidade  | Probabilidade  (Pb%)    | 		                      
			//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//|        >= 201        | Correcao Imediata    |         66,68-100       |
            //ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//|      85 - 200        | Correcao Urgente     |         33,34-66,67     |
            //ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//|      0  -  84        | Monitoramento        |             0-33,33     |
          	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            aTabelaPB := {{    0,33.33},;
                          {33.34,66.67},;
                          {66.68,100}}
                          
            aTabelaGC := {{  0,   84},;
                          { 85,  200},;
                          {201,99999}}
            
            aNotaPb := {0.1,0.5,1,3,6,10}
                    
            nK := 5.56 //(Constante)
            nFaixa := 0
            If ICK_GC > 0
	            If ICK_GC >= 0 .AND. ICK_GC < 85
    	         	nFaixa := 0
        	    ElseIf ICK_GC >= 85 .AND. ICK_GC < 200
            	 	nFaixa := 33.34
	            ElseIf ICK_GC >= 200
    	         	nFaixa := 66.68
  	    	    EndIf
  	    	    
	  	        If nPosPb > 0
			        nPercProb := nFaixa + (nK * Val(ICK_PB))
					Replace ICK_PROBAB	With Round(nPercProb,2)
		    		aRiscos[nPosElem][nPosProbab] := Round(nPercProb,2) 
				EndIf
			EndIf			         	
			MsUnLock()
		EndIf	
	EndIf
EndIf
RestArea(aArea)
Return( aRiscos )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA202GoBack³ Autor ³ Lucas             ³ Data ³ 08/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apresentar tela para avaliacao dos criterios Mosler.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202GoBack()  		                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA202GoBack(nPanel,oDlgRisk)

Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")

Local aCriterio := { STR0015, STR0016, STR0017, STR0063 }

Local aConseq := {}
Local aExposicao := {}
Local aProbab := {}
Local aImpacto := {}

Local oConseq
Local oExposicao
Local oProbab 
Local oImpacto

Local nPosConsec := 0
Local nPosExposi := 0
Local nPosGC := 0
Local nPosProbab := 0
Local nPosPb := 0
Local nImpact := 0

//Criterios de Consequencia
aConseq := {STR0018,;		//Catastrofico 100
			STR0019,;		//Severo        50
			STR0020,;    	//Grave         25
			STR0021,;    	//Moderado      15
			STR0022,;       //Leve           5
			STR0023}		//Nenhum         1

//Criterios de Exposicao
aExposicao := {STR0024,;		//Varias Vezes ao Dia 			 				( 10)
			STR0025,;		//Uma Vez ao Dia, Frequentemente 				(  5)
			STR0026,;    	//Uma Vez Por Semana ou ao Mes, Ocasionalmente  (  3)
			STR0027,;    	//Uma Vez ao Ano ou ao Mes, Irregularmente      (  2)
			STR0028,;		//Raramente Possivel, sabe-se que ocorre,mas nao com frequencia ( 1)
			STR0029}		//Remotamente Possivel, Nao Sabe se ja Ocorreu  (0,5) 

//Criterios da Probabilidade
aProbab := {STR0030,;		//Espera-se que aconteca					      ( 10)
			STR0031,;		//Completamnete Possivel, 50% de chance		      (  6)
			STR0032,;    	//Coincidencia se ocorrer                         (  3)
			STR0033,;    	//Coincidencia remota, sabe-se que ja ocorreu     (  1)
			STR0034,;		//Extremamente remota, porem, possivel            (0,5)
			STR0035}		//Praticamente impossivel,uma chance em um milhao (0,1)

//Criterios de Impactos
aImpacto := {STR0064,;		//Muito Alto
			 STR0065,;		//Alto
			 STR0066,;    	//Normal
			 STR0067,;    	//Baixo
			 STR0068}		//Muito Baixo
			 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o Scrool na tela de criterios...   					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oScrollBox := TScrollBox():New(oDlgRisk,055,002, 095,274,.T.,.T.,.T.)

nPanel--

If nPanel == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 1. Criterio "C"-Consequencia/Willian T. Fine...        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[1]   OF oScrollBox PIXEL SIZE 150,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oConseq VAR nConseq 3D SIZE 180,12 ;
	PROMPT aConseq[1],aConseq[2],aConseq[3],aConseq[4],aConseq[5],aConseq[6];
	OF oScrollBox PIXEL ON CHANGE (oConseq:Refresh(.F.)) WHEN lChange
	SetFocus(oConseq:hWnd)
ElseIf nPanel == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 2. Criterio "E"-Exposicao/Willian T. Fine...           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[2]   OF oScrollBox PIXEL SIZE 150,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oExposicao VAR nExposicao 3D SIZE 180,12 ;
	PROMPT aExposicao[1],aExposicao[2],aExposicao[3],aExposicao[4],aExposicao[5],aExposicao[6];
	OF oScrollBox PIXEL ON CHANGE (oExposicao:Refresh(.F.)) WHEN lChange
	SetFocus(oExposicao:hWnd)
ElseIf nPanel == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 3. Criterio "P"-Probabilidade/Willian T. Fine...       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[3]   OF oScrollBox PIXEL SIZE 150,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oProbab VAR nPb 3D SIZE 180,12 ;
	PROMPT aProbab[1],aProbab[2],aProbab[3],aProbab[4],aProbab[5],aProbab[6];
	OF oScrollBox PIXEL ON CHANGE (oProbab:Refresh(.F.)) WHEN lChange
	SetFocus(oProbab:hWnd)
ElseIf nPanel == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 3. Criterio do Impacto/Willian T. Fine...              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[4]   OF oScrollBox PIXEL SIZE 150,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oImpacto VAR nImpacto 3D SIZE 180,12 ;
	PROMPT aImpacto[1],aImpacto[2],aImpacto[3],aImpacto[4],aImpacto[5];
	OF oScrollBox PIXEL ON CHANGE (oImpacto:Refresh(.F.)) WHEN lChange
	SetFocus(oImpacto:hWnd)
	
	DEFINE SBUTTON FROM 80, 177 TYPE 1 ACTION ( nOpcTFine := 1, oDlgRisk:End()) ENABLE OF oScrollBox
	DEFINE SBUTTON FROM 80, 216 TYPE 2 ACTION ( nOpcTFine := 2, oDlgRisk:End()) ENABLE OF oScrollBox
EndIf
Return(nPanel)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA202Next  ³ Autor ³ Lucas             ³ Data ³ 08/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apresentar tela para avaliacao dos criterios Mosler.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202Next()     		                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA202Next(nPanel,oDlgRisk)
Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")

Local aCriterio := { STR0015, STR0016, STR0017, STR0063 }

Local aConseq := {}
Local aExposicao := {}
Local aProbab := {}
Local aImpacto := {}

Local oConseq
Local oExposicao
Local oProbab 
Local oImpacto

Local nPosConsec := 0
Local nPosExposi := 0
Local nPosGC := 0
Local nPosProbab := 0
Local nPosPb := 0
Local nImpact := 0

//Criterios de Consequencia
aConseq := {STR0018,;		//Catastrofico 100
			STR0019,;		//Severo        50
			STR0020,;    	//Grave         25
			STR0021,;    	//Moderado      15
			STR0022,;       //Leve           5
			STR0023}		//Nenhum         1

//Criterios de Exposicao
aExposicao	:= {STR0024,;		//Varias Vezes ao Dia 			 				( 10)
			    STR0025,;		//Uma Vez ao Dia, Frequentemente 				(  5)
			    STR0026,;    	//Uma Vez Por Semana ou ao Mes, Ocasionalmente  (  3)
			    STR0027,;    	//Uma Vez ao Ano ou ao Mes, Irregularmente      (  2)
			    STR0028,;		//Raramente Possivel, sabe-se que ocorre,mas nao com frequencia ( 1)
			    STR0029}		//Remotamente Possivel, Nao Sabe se ja Ocorreu  (0,5) 

//Criterios da Probabilidade
aProbab := {STR0030,;		//Espera-se que aconteca					      ( 10)
			STR0031,;		//Completamnete Possivel, 50% de chance		      (  6)
			STR0032,;    	//Coincidencia se ocorrer                         (  3)
			STR0033,;    	//Coincidencia remota, sabe-se que ja ocorreu     (  1)
			STR0034,;		//Extremamente remota, porem, possivel            (0,5)
			STR0035}		//Praticamente impossivel,uma chance em um milhao (0,1)

//Criterios de Impactos
aImpacto := {STR0064,;		//Muito Alto
			 STR0065,;		//Alto
			 STR0066,;    	//Normal
			 STR0067,;    	//Baixo
			 STR0068}		//Muito Baixo
			 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o Scrool na tela de criterios...   					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oScrollBox := TScrollBox():New(oDlgRisk,055,002, 095,274,.T.,.T.,.T.)

nPanel++

If nPanel == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 1. Criterio "C"-Consequencia/Willian T. Fine...        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[1]   OF oScrollBox PIXEL SIZE 150,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oConseq VAR nConseq 3D SIZE 180,12 ;
	PROMPT aConseq[1],aConseq[2],aConseq[3],aConseq[4],aConseq[5],aConseq[6];
	OF oScrollBox PIXEL ON CHANGE (oConseq:Refresh(.F.)) WHEN lChange
	SetFocus(oConseq:hWnd)
ElseIf nPanel == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 2. Criterio "E"-Exposicao/Willian T. Fine...           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[2]   OF oScrollBox PIXEL SIZE 150,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oExposicao VAR nExposicao 3D SIZE 180,12 ;
	PROMPT aExposicao[1],aExposicao[2],aExposicao[3],aExposicao[4],aExposicao[5],aExposicao[6];
	OF oScrollBox PIXEL ON CHANGE (oExposicao:Refresh(.F.)) WHEN lChange
	SetFocus(oExposicao:hWnd)
ElseIf nPanel == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 3. Criterio "P"-Probabilidade/Willian T. Fine...       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[3]   OF oScrollBox PIXEL SIZE 150,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oProbab VAR nPb 3D SIZE 180,12 ;
	PROMPT aProbab[1],aProbab[2],aProbab[3],aProbab[4],aProbab[5],aProbab[6];
	OF oScrollBox PIXEL ON CHANGE (oProbab:Refresh(.F.)) WHEN lChange
	SetFocus(oProbab:hWnd)
ElseIf nPanel == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 3. Criterio do Impacto/Willian T. Fine...              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,008 	SAY aCriterio[4]   OF oScrollBox PIXEL SIZE 150,09 COLOR CLR_HBLUE
	
	@  23,015	RADIO oImpacto VAR nImpacto 3D SIZE 180,12 ;
	PROMPT aImpacto[1],aImpacto[2],aImpacto[3],aImpacto[4],aImpacto[5];
	OF oScrollBox PIXEL ON CHANGE (oImpacto:Refresh(.F.)) WHEN lChange
	SetFocus(oImpacto:hWnd)
	
	DEFINE SBUTTON FROM 80, 177 TYPE 1 ACTION ( nOpcTFine := 1, oDlgRisk:End()) ENABLE OF oScrollBox
	DEFINE SBUTTON FROM 80, 216 TYPE 2 ACTION ( nOpcTFine := 2, oDlgRisk:End()) ENABLE OF oScrollBox
EndIf
Return(nPanel)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA202Imp |Autor  ³ Lucas		  		³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar o Impacto dos Riscos x Perda Esperada...           ³±±
±±³          ³ Metodo Mosler.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202Imp() 			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                   							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA202Imp(oMark,nPosElem,aRiscos)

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

Local nPosTipo:= Ascan(aHeadICK,"ICK_TIPO")
Local lIntQNC := GetNewPar("MV_ICEXQNC","2") == "1"

Local cFNC := CriaVar("ICK_FNC")
Local cRev := CriaVar("ICK_REV")
Local cPlanoAcao := CriaVar("ICK_CODACA")
Local cRevAcao := CriaVar("ICK_REVACA")

Local lPlanAllMethod := ( GetNewPar("MV_ICEACAO","2") == "1" )

Local aClassRisco := {}
Local oClassRisco
Local nQuadrante := 0
Local nPosIRisco := Ascan(aHeadICK,"ICK_ITEM")
Local nPosRRisco := Ascan(aHeadICK,"ICK_DESC")

Local nPX5Filial:= 1
Local nPX5Chave	:= 3
Local nPX5Descr	:= 4
Local aRetSX5I3 := FWGetSX5("I3")
Local aRetSX5I4 := FWGetSX5("I4")
Local cFilSX5	:= xFilial("SX5")

PRIVATE lChange := .T.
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

ICK->(DbSetOrder(1))
ICK->(DbSeek(xFilial("ICK")+ICH->ICH_EVENTO+cCodRisco))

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

nImpPB := ICK->ICK_PROBAB
nPerda := ICK->ICK_PERDA

aImpN := { 0, 25, 50, 75, 100 }
nImpacto := 0
If !Empty(ICK->ICK_IMPACT)
	cImpacto := aImpacto[Val(ICK->ICK_IMPACT)]
	nImpacto := aImpN[Val(ICK->ICK_IMPACT)]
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

If 	   ICK->ICK_PROBAB >= 50 .AND. VAL(ICK->ICK_IMPACT) >= 3
	nQuadrante := 4
ElseIf ICK->ICK_PROBAB < 50  .AND. VAL(ICK->ICK_IMPACT) >= 3
    nQuadrante := 2
ElseIf ICK->ICK_PROBAB >= 50 .AND. VAL(ICK->ICK_IMPACT) < 3
    nQuadrante := 3
ElseIf ICK->ICK_PROBAB < 50  .AND. VAL(ICK->ICK_IMPACT) < 3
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
@ 05,002 SAY STR0038 OF oDlgImp	 PIXEL SIZE 45,09
@ 05,040 MSGET oRisco	 VAR cCodRisco	PICT "@!" OF oDlgImp PIXEL SIZE 20,09 	WHEN .F.

@ 17,002 SAY STR0039 OF oDlgImp	 PIXEL SIZE 45,09
@ 17,040 MSGET oDscRisco VAR cDscRisco	PICT "@!" OF oDlgImp SIZE 206,20 PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 40,002 SAY STR0040 OF oDlgImp	PIXEL SIZE 45,09 COLOR CLR_HBLUE	//"Tipo de Risco"
@ 40,040 MSGET oTipoRisco VAR cTipoRisco PICT "@!" OF oDlgImp	PIXEL SIZE 19,09 WHEN .F.
@ 40,075 MSGET oDscTpRisc VAR cDscTpRisc PICT "@!" OF oDlgImp PIXEL SIZE 171,09 WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Impactos e Probabilidades para compor a Perda Esperada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 57,002 TO 140, 246 LABEL STR0041 OF oDlgImp PIXEL   //Impactos

@ 67,005 SAY STR0042  OF oDlgImp	PIXEL SIZE 70,09 COLOR CLR_HBLUE	//"Impacto Vulnerabilidade"
@ 75,005 COMBOBOX oImpacto VAR cImpacto ITEMS aImpacto OF oDlgImp	PIXEL SIZE 70,40

@ 67,105 SAY STR0043 OF oDlgImp	PIXEL SIZE 50,09 COLOR CLR_HBLUE		//"Impacto da Probabilidade"
//@ 75,105 MSGET oImpPb VAR nImpPb	 PICT PesqPict("ICK","ICK_PROBAB") OF oDlgImp	PIXEL SIZE 50,09	WHEN .F.
@ 75,105 MSGET oImpPb VAR nImpPb	 PICT "@E 999.99" OF oDlgImp	PIXEL SIZE 50,09	WHEN .F.

@ 67,180 SAY STR0044 OF oDlgImp	PIXEL SIZE 55,09 COLOR CLR_HBLUE		//"Impacto Financeiro"
@ 75,180 MSGET oImpFin VAR nImpFin	 PICT "@E 9,999,999.99" OF oDlgImp VALID ICEA202PE(nImpFin,nImpPb,@nPerda,oPerda) PIXEL SIZE 50,09 WHEN lChange

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perda Esperada e Classificacao...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 090,005 SAY STR0045 OF oDlgImp PIXEL SIZE 70,09 COLOR CLR_HBLUE	//"Perda Esperada"
@ 098,005 MSGET oPerda VAR nPerda   	 PICT "@E 9,999,999.99" OF oDlgImp	PIXEL SIZE 70,09 	WHEN lChange

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar FNC, Plano de Acao e gravar dados na tab de Riscos.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPlanAllMethod
	@ 090,105 SAY STR0046 OF oDlgImp	PIXEL SIZE 90,09 COLOR CLR_HBLUE	//"Plano de Acao"
	If lIntQNC 
		@ 098, 105 BUTTON STR0047   SIZE 55,11 FONT oDlgImp:oFont ;
			ACTION ( If(ICE200IsPlano(.T.),QNC030Alt("QI3",0,3),MsgStop(STR0048))) OF oDlgImp PIXEL   //"Plano de Acao>>"
	Else
		@ 098, 105 BUTTON STR0047   SIZE 55,11 FONT oDlgImp:oFont ;
			ACTION ( If(ICE200IsPlano(.F.),ICEA200Plano(),MsgStop(STR0048))) OF oDlgImp PIXEL   //"Plano de Acao>>"
	EndIf
EndIf

@ 115,005 SAY STR0049 OF oDlgImp	PIXEL SIZE 90,09 COLOR CLR_HBLUE	//"Classificacao"
@ 123,005 MSGET oImpClass VAR cImpClass	 PICT "@!" OF oDlgImp	PIXEL SIZE 226,09    WHEN .F.

DEFINE SBUTTON FROM 147, 177 TYPE 1 ACTION ( nOpcA := 1, If(ICEA200IOk(cImpacto),oDlgImp:End(),.F.)) ENABLE OF oDlgImp
DEFINE SBUTTON FROM 147, 216 TYPE 2 ACTION ( nOpcA := 2, oDlgImp:End()) ENABLE OF oDlgImp

ACTIVATE MSDIALOG oDlgImp CENTERED //VALID (nOpcA == 1 .And. ICEA200IOk())

If 	nOpcA == 1  .AND. lChange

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
    
	DbSelectArea("ICK")
	DbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar Impactos e Perda Esperada                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If DbSeek(xFilial("ICK")+ICH->ICH_EVENTO+aRiscos[nPosElem][2])
		RecLock("ICK",.F.)
		Replace ICK_IMPVUL	With cImpacto
		Replace ICK_PERDA	With nPerda
		Replace ICK_IMPFIN	With nImpFin
		Replace ICK_CLASSE	With StrZero(nQuadrante,1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar codigo da FNC e Revisao, somente qdo MV_EICXQNC=="1"... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lIntQNC 
			Replace ICK_FNC		With cFNC
			Replace ICK_REV		With cRevFNC
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar codigo do Plano de Acao e Revisao da QNC...     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Replace ICK_CODACA	With cPlanoAcao
		Replace ICK_REVACA	With cRevAcao
		MsUnLock()
	EndIf
EndIf
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA202Gra ³ Autor ³ Lucas                ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibir Grafico de Risco (Matriz de Vulnerabilidade).       ³±±
±±³          ³ Metodo Mosler.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202Gra(ExpO1,ExpA1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Revisao do Produto                                  ³±±
±±³          ³ ExpA1: Indica se montou o browse para escolha dos ensaios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA202Gra()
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribuir coordenadas do Eixo Y para uso no grafico...          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aEixoY := {}
//Local lGraphColor := ( GetNewPar("MV_ICEGRAP","2") == "1" )
Local lGraphColor := .F.

Local nPX5Filial:= 1
Local nPX5Descr	:= 4
Local aRetSX5I3 := FWGetSX5("I3")
Local aRetSX5I4 := FWGetSX5("I4")
Local cFilSX5	:= xFilial("SX5")


// Verifica se o diretorio do grafico e um  diretorio Local
If !QA_VerQDir(cDir) 
	Return
EndIf

aGraphAux 	:= {}                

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

DbSelectArea("ICK")
DbSetOrder(1)
If DbSeek(xFilial("ICK")+ICH->ICH_EVENTO)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr arquivo ICK para montar para ordenado com Probabilidade |
	//| e Impactos                                                     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nColor := 0
	lRiskClass := .T.
	While !Eof() .AND. ICK_FILIAL == xFilial("ICJ");
		.AND. ICK_EVENTO == ICH->ICH_EVENTO
			
		If nColor > 17
			nColor := 0
		EndIf
		nColor ++
			
		If Empty(ICK_PROBAB) .AND. Empty(ICK_IMPACT)
			lRiskClass := .F.
			Exit
		EndIf

		AADD(aMatriz,{AllTrim(ICK_ITEM),ICK_PROBAB,ICK_IMPACT,aColors[nColor]})
		DbSelectArea("ICK")
		DbSkip()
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
DEFINE MSDIALOG oDlgGraph FROM 0,0 TO 450,700 PIXEL TITLE STR0050	//Matriz de Vulnerabilidade

DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

// Layout da janela
@ 000, 000 BITMAP oBmp RESNAME "ProjetoAP" oF oDlgGraph SIZE 50, 250 NOBORDER WHEN .F. PIXEL

@ 003, 035 SAY STR0051 FONT oBold PIXEL //"Classificao de Riscos"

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
@ 038, 262 SAY  aEixoY[5] 	OF oDlgGraph PIXEL FONT oBold		SIZE 45,12
@ 063, 262 SAY  aEixoY[4]	OF oDlgGraph PIXEL FONT oBold		SIZE 45,12
@ 088, 262 SAY  aEixoY[3]	OF oDlgGraph PIXEL FONT oBold		SIZE 45,12
@ 112, 262 SAY  aEixoY[2]	OF oDlgGraph PIXEL FONT oBold		SIZE 45,12
@ 137, 262 SAY  aEixoY[1]	OF oDlgGraph PIXEL FONT oBold		SIZE 45,12


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime os titulos dos eixos X e Y (Probabilidade x Impactos)... |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//@ 025, 260 SAY STR0052 OF oDlgGraph PIXEL FONT oBold COLOR CLR_HRED
//@ 157, 147 SAY STR0053 OF oDlgGraph PIXEL FONT oBold COLOR CLR_HBLUE

@ 207, 050 TO 209 ,400 LABEL '' OF oDlgGraph  PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de botoes para impressao, envio de email ao Dialogo.    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//@ 190, 211 	BUTTON STR0052 SIZE 40,12 OF oDlgGraph PIXEL ACTION CtbGrafPrint(oGraphic) WHEN .F.
//@ 190, 253 	BUTTON STR0053 SIZE 40,12 OF oDlgGraph PIXEL ACTION PmsGrafMail(oGraphic)  WHEN .F.
@ 190, 295  BUTTON STR0054 SIZE 40,12 OF oDlgGraph PIXEL ACTION ICESaveGraphic(oDlgGraph,oPanel,"WT-FINE")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Plota os paineis, representado cada Risco nos Quadrantes...      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ICEA202PP(oPanel,aMatriz)

ACTIVATE MSDIALOG oDlgGraph CENTER

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA202IsPlano ³ Autor ³ Lucas           ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar se ja existe plano de acao associado ao risco.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA202IsPlano(ExpL2)	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL2 := Flag que identica integracao com SIGAQNC.   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := .T. ou .F.                              	   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA202IsPlano(lQNC)
Local aArea := GetArea()
Local lRet := .T.
If lQNC
	QI3->(DbSetOrder(1))
	If !Empty(ICK->ICK_CODACA) .AND. QI3->(DbSeek(xFilial("QI3")+ICK->ICK_CODACA+ICK->ICK_REVACA))
		lRet := .F.
	EndIf
Else
	ICM->(DbSetOrder(1))
	If !Empty(ICK->ICK_CODACA) .AND. ICM->(DbSeek(xFilial("ICM")+ICK->ICK_CODACA+ICK->ICK_REVACA))
		lRet := .F.
	EndIf
EndIf	
RestArea(aArea)
Return(lRet)	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA202Plano   ³ Autor ³ Lucas           ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registrar Plano de Acao qdo nao houver integracao entre o  ³±±
±±³          ³ modulo SIGAQNC ou seja, MV_ICEXQNC == "2".                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA202Plano()       	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NULL                                                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA202Plano()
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
	@ 89,040 MSGET oResp VAR cResponsavel	PICT "@!" F3 "IC2" VALID ICEA202Resp(oNomeResp,@cNomeResp) OF oDlgAcao SIZE 060,09 PIXEL 

	@ 89,108 MSGET oNomeResp VAR cNomeResp	PICT "@!" OF oDlgAcao SIZE 151,09 PIXEL 

ACTIVATE MSDIALOG oDlgAcao	ON INIT EnchoiceBar(oDlgAcao,{||nOpcA := 1,If(ICEA202POk() ,oDlgAcao:End(),nOpcA:=0)},{||oDlgAcao:End()})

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
±±³Fun‡…o    ³ICEA202PE  |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcular Perda Esperada com base no Impacto/Probabilidade. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202PE(ExpN1,ExpN2,ExpN3,ExpO1)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 := Valor do Impacto Financeiro.                      ³±±
±±³          ³ ExpN2 := Percentual da Probabilidade.                      ³±±
±±³          ³ ExpN3 := Perda Esperada (Passagem por Referencia)          ³±± 
±±³          ³ ExpO1 := Objeto oPerda                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA202PE(nImpFin,nImpPb,nPerda,oPerda)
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
±±³Fun‡…o    ³ICEA202Resp|Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Responsavel                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202Resp(ExpO,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Objeto oNomeResp                                  ³±± 
±±³          ³ ExpC1 := Variavel com Nome do Responsavel                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA202Resp(oNomeResp,cNomeResp)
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
±±³Fun‡…o    ³ICEA202POk |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Dialogo do Plano de Acao.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202POk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA202POk()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA202OkTFine |Autor  ³ Lucas		  	| Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Dialogo do Plano de Acao.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA202POk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA202/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA202OkTFine(oDlgRisk)
oDlgRisk:End()
Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA202PP³ Autor ³ Lucas                 ³ Data ³ 10/11/04 ³±±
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
Function ICEA202PP(oPanel,aMatriz)

aEval(aMatriz,{|e| ICEA201Ploter(e,oPanel,aMatriz)})

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA202Ploter ³ Autor ³ Lucas            ³ Data ³ 10/11/04 ³±±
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
Function ICEA202Ploter(e,oPanel,aMatriz)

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
