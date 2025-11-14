#include "PROTHEUS.CH"
#include "FONT.CH"
#include "COLORS.CH"
#include "ICEA203.CH"
#include "MSGRAPHI.CH"

#define IMPACTO		1
#define PROBABILIDADE	2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA203    ³Autor  ³ Lucas		                  ³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Avaliacao de Riscos, Metodo Estatistico...             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cicero C. ³03/12/05³8.11  ³- Realizada melhoria  no Metodo e revisado o programa ³±±
±±³          ³091937  ³      ³                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA203StatClick  |Autor  ³ Lucas			| Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar criterios de cada risco (HistoricoxProbabilidade)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203StatClick(ExpO1,ExpN1,ExpN2,ExpA1)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oMark                                       ³±±
±±³          ³ ExpN1 = Posicao do elemento do MarkBrowse                  ³±±
±±³          ³ ExpN2 = Numero do Folder                                   ³±±
±±³          ³ ExpA1 = Array com riscos a avaliar                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA203StatisClick(oMark,nPosElem,nFolder,aRiscos, dData)

Local aArea 	 := GetArea()
Local aImpacto 	 := {}
Local aPosFato   := {}
Local aLbx 		 := {}    

Local nX         := 0
Local nI         := 0
Local nC 		 := 0
Local nImpacto   := 0
Local nOpcStatic := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosDesvio := 0
Local nPosCoeVar := 0
Local nPosMedia  := 0
Local nPosProbab := 0
Local nPosImpact := 0
Local nPosTipo := 0
Local nPanel := 1
Local nPosIRisco := 0
Local nPosRRisco := 0
Local nCnt := 0
Local nMedia := 0
Local nDesvio := 0
Local nCV := 0
Local nProbab := 0
Local nIcePer := VAL(GETMV("MV_QICEMEP",.F.,"5"))   

Local oRisco
Local oDscRisco
Local oTipoRisco
Local oDscTpRisc     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oDlgRisk 
Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")
Local oMedia
Local oDesvio
Local oCV
Local oProbab  
Local oLbx
Local oImpacto

Local cCadastro := STR0001	//"Classificao de criterios"
Local cRisco     := ""
Local cCodRisco  := ""
Local cDscRisco  := ""
Local cTipoRisco := CriaVar("ICL_TIPO")
Local cDscTpRisc := Space(80)
Local cProbab    := STR0002		//"1. Probabilidade"
Local cImpactos  := STR0003		//"2. Impacto"


Local lNewCpos := .F. // Indica a  Presença  de Novos Campos para Estatistica

Default dData := dDataBase

Private aGraphAux  := {}   
Private oObjGet
Private nQtdClick := 0
Private lChange := If(lVisual,.F.,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento da variavel nIcePer                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nIcePer := IIf ( Empty( nIcePer ), 5, nIcePer )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregar o posicionamento dos campos principais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosDesvio := Ascan(aHeadICL,"ICL_DESVIO")
nPosCoeVar := Ascan(aHeadICL,"ICL_COEVAR")
nPosMedia  := Ascan(aHeadICL,"ICL_MEDIA")
nPosProbab := Ascan(aHeadICL,"ICL_PROBAB")
nPosImpact := Ascan(aHeadICL,"ICL_IMPACT")
nPosTipo   := Ascan(aHeadICL,"ICL_TIPO")
nPosIRisco := Ascan(aHeadICL,"ICL_ITEM")
nPosRRisco := Ascan(aHeadICL,"ICL_DESC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregar o array de impactos                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aImpacto := {STR0004,;		//"Muito Alto"
			 STR0005,;		//"Alto"
			 STR0006,;    	//"Normal"
			 STR0007,;    	//"Baixo"
			 STR0008}		//"Muito Baixo"

If Len(aRiscos) == 0
	Return
EndIf

ICL->(DbSetOrder(1))
ICL->(DbSeek(xFilial("ICL")+ICH->ICH_EVENTO+aRiscos[nPosElem][nPosIRisco]))

If !Empty(ICL->ICL_TIPO)
	cTipoRisco := ICL->ICL_TIPO
	cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrego os Dados  Invertidos no Array de modo que  o Fato01       ³
//³seja  o  ultimo item do Array. Lembrar  que  Fato01 é o fato mais ³
//³recente                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := nIcePer 
nC := 1
While nX > 0			
	AADD(aLbx,{STRZERO(val(StrZero(Year(dData),4))-nX,4),0})  
	If !Empty(&("ICL->ICL_FATO"+STRZERO(nX,2)))
		aLbx[nC][2] := &("ICL->ICL_FATO"+STRZERO(nX,2))
	EndIf
	nX--  
	nC++
End

// Posicao dos Fatos disponiveis para analise
For nX := 0 To Len(aLbx)-1
	AADD(aPosFato,{Ascan(aHeadICL,"ICL_FATO"+STRZERO(nX+1,2))})
Next nX

If !Empty(ICL->ICL_PROBAB)
	nProbab := ICL->ICL_PROBAB
EndIf
If !Empty(ICL->ICL_MEDIA)
	nMedia  := ICL->ICL_MEDIA
EndIf
If !Empty(ICL->ICL_DESVIO)
	nDesvio := ICL->ICL_DESVIO
EndIf
If !Empty(ICL->ICL_COEVAR)
	nCV := ICL->ICL_COEVAR
EndIf	
If !Empty(ICL->ICL_IMPACT)
	nImpacto := Abs(Val(ICL->ICL_IMPACT)-6)
EndIf

If aRiscos[nPosElem][1] == 1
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

DEFINE MSDIALOG oDlgRisk FROM  05,05 TO 28,90 TITLE cCadastro //"Classificacao de criteiros"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza o Scrool na tela de criterios...   					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oScrollBox := TScrollBox():New(oDlgRisk,055,002, 087,325,.T.,.T.,.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe codigo e descricao do Risco...                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 05,002 SAY STR0009 OF oDlgRisk	PIXEL SIZE 45,09  // "Risco"
	@ 05,040 MSGET oRisco	 VAR cCodRisco	PICT "@!" OF oDlgRisk PIXEL SIZE 20,09 	WHEN .F.

	@ 17,002 SAY STR0010 OF oDlgRisk	PIXEL SIZE 45,09 // "Descricao"
	@ 17,040 MSGET oDscRisco VAR cDscRisco	PICT "@!" OF oDlgRisk SIZE 206,20 PIXEL when .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe codigo e descricao do Risco...                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 40,002 SAY STR0011 OF oDlgRisk	PIXEL SIZE 45,09 COLOR CLR_HBLUE	//"Tipo de Risco"
	@ 40,040 MSGET oTipoRisco VAR cTipoRisco PICT "@!" F3 "I1" OF oDlgRisk	PIXEL SIZE 19,09;
				VALID ICEA200Tp(cTipoRisco,oDscTpRisc,@cDscTpRisc)
	@ 40,075 MSGET oDscTpRisc VAR cDscTpRisc PICT "@!" OF oDlgRisk PIXEL SIZE 171,09

    @ 23, 120 SAY STR0012 OF oScrollBox PIXEL SIZE 70,09		//"Media Aritmetica"
    @ 23, 175 MSGET oMedia	VAR nMedia PICT "9999" OF oScrollBox PIXEL SIZE 40,09 WHEN .F.

    @ 36, 120 SAY STR0013 OF oScrollBox PIXEL SIZE 70,09	//"Desvio Padrao"
    @ 36, 175 MSGET oDesvio	VAR nDesvio PICT "@E 999.99" OF oScrollBox PIXEL SIZE 40,09 WHEN .F.

    // CV = Coeficiente de Variacao
    @ 49, 120 SAY STR0014 OF oScrollBox PIXEL SIZE 70,09		//"CV"
    @ 49, 175 MSGET oCV	VAR nCV		PICT "@E 999.99" OF oScrollBox PIXEL SIZE 40,09 WHEN .F.

    @ 62, 120 SAY STR0015  OF oScrollBox PIXEL SIZE 70,09	//"Probabilidade"
    @ 62, 175 MSGET oProbab	VAR nProbab		PICT "@E 999.99" OF oScrollBox PIXEL SIZE 40,09 WHEN .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Browse com Ocorrencias nos 5 ultimos Fatos, Ano ou Mes...       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@  05,010 SAY STR0002  OF oScrollBox PIXEL SIZE 120,09 COLOR CLR_HBLUE	//"1. Probabilidade"
	
	// Dados Historicos
	@  18,010 LISTBOX oLbx FIELDS HEADER STR0016,STR0018 ;
 						   COLSIZES 30,30 ;
	                       SIZE 80,065 ; 
	                       OF oScrollBox PIXEL  //"Ano"#"Avaliacao"
                      
	oLbx:SetArray(aLbx)
	oLbx:bLine := {|| {aLbx[oLbx:nAt,1],aLbx[oLbx:nAT,2]}}
	oLbx:bLDblClick := {|| ICEA203Edit(@aLbx,oLbx:nAt,NIL,NIL,oLbx,oMedia,oDesvio,;
	                                   oCV,oProbab,@nMedia,@nDesvio,@nCV,@nProbab),oLbx:Refresh()}
	oLbx:lAutoEdit:=lChange
	
	@  05,250	SAY cImpactos OF oScrollBox PIXEL SIZE 45,18	COLOR CLR_HBLUE

	@  23,250	RADIO oImpacto VAR nImpacto 3D SIZE 50,12 ;
	PROMPT aImpacto[1],aImpacto[2],aImpacto[3],aImpacto[4],aImpacto[5];
	OF oScrollBox PIXEL ON CHANGE (oImpacto:Refresh(.F.)) WHEN lChange
	SetFocus(oImpacto:hWnd)
    
	DEFINE SBUTTON FROM 152, 260 TYPE 1 ACTION ( nOpcStatic := 1, If(ICEA200Tp(cTipoRisco,oDscTpRisc,@cDscTpRisc),oDlgRisk:End(),) ) ENABLE OF oDlgRisk
	DEFINE SBUTTON FROM 152, 298 TYPE 2 ACTION ( nOpcStatic := 2, oDlgRisk:End()) ENABLE OF oDlgRisk

ACTIVATE MSDIALOG oDlgRisk CENTERED

If 	nOpcStatic == 1 .AND. lChange

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Marca do elemento do Objeto oMark               			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRiscos[nPosElem][1] := 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtencao dos criterios para calcular Probabilidade e Impacto       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosTipo > 0
		aRiscos[nPosElem][nPosTipo] := cTipoRisco
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrego os Dados Invertidos do Array aLbx para o aRiscos, pois o ³
	//³ aLbx esta carregado invertido.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nX := nIcePer 
	nC := 1
	While nX > 0			
	    If aPosFato[nX][1]>0
			aRiscos[nPosElem][aPosFato[nX][1]] := aLbx[nC][2]
		EndIf  	    
		nX--
		nC++
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar criterios e calcular variaveis                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("ICL")
	DbSetOrder(1)
	If DbSeek(xFilial("ICL")+ICH->ICH_EVENTO+aRiscos[nPosElem][nPosIRisco])
		If nPosElem > 0
			RecLock("ICL",.F.)
			If nPosTipo > 0
				ICL_TIPO := aRiscos[nPosElem][nPosTipo] 
			EndIf
			// Gravo os Fatos
			For nX := 0 To Len(aLbx)-1
				If aPosFato[nX+1][1]>0
					&("ICL_FATO"+STRZERO(nX+1,2)) := aRiscos[nPosElem][aPosFato[nX+1][1]]
				EndIf          
			Next nX

			aRiscos[nPosElem][nPosImpact] := ICEInvProb(nImpacto)
			Replace ICL_IMPACT	With aRiscos[nPosElem][nPosImpact]    

            MsUnLock()
            
			//                FORMULAS DE CALCULOS A SEREM REALIZADOS
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ a.0) Calcular a Media de Ocorrencias nos ultimos eventos               ³
			//| Onde: Media = (Fato1...FatoN)/5 -> M = (Fato1+Fato2+Fato3+Faton)/5    |                                      
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			// nTotal := (ICL_FATO01+...+ICL_FATO99) 
			nTotal := 0
			For nX := 0 To Len(aLbx)-1
				nTotal += 	&("ICL_FATO"+STRZERO(nX+1,2))
			Next nX
			
            // nMedia := (nTotal/<Tamanho do array de Fatos>)
			nMedia := (nTotal/Len(aLbx)-1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ b.) Calcular Desvio Padrao                                            ³
			//| Onde: Desvio Padrao -> S =                                            |
			//| Raiz Quadrada ((Fato01-Media)*2 + (Fato02-Media)*2+(FatoN-Media)2)/5  |
			//|       If = Criterio do Impacto Financeiro                             |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			// 
			// nValorOperando = (Fato01-Media)*2 + ... +(FatoN-Media)*2)
			// nValorRaiz = (nValorOperando/<Tamanho do array de Fatos>)
			// nDesvio = (nValorRaiz)**(1/2) 
			//
			If nMedia != 0
	
		        nValorOperando := 0
				// nValorOperando = (Fato01-Media)*2 + (Fato02-Media)*2+(FatoN-Media)*2)
				For nX := 0 To Len(aLbx)-1
					nValorOperando +=  (&("ICL_FATO"+STRZERO(nX+1,2))  - nMedia)**2
				Next nX		        

		        // nValorRaiz = (nValorOperando/<Tamanho do array de Fatos>)
		        nValorRaiz := (nValorOperando/Len(aLbx)-1)
				// nDesvio = (nValorRaiz)**(1/2) 
	    	    nDesvio := (nValorRaiz)**(1/2)
		
	        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ c.) Calcular Coeficiente de Variacao e Probabilidade                  ³
				//| Onde: CV = Desvio / Media -> CV = S/X  -> CV = (nDesvio/nMedia)       |                   
				//|       P  = (1 - Coeficiente de Varicao)*100 -> P = (1-CV)*100         |                   
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// nCV = nDesvio / nMedia 
				nCV := ( nDesvio/nMedia )
				// P  = (1 - Coeficiente de Varicao)*100
				nProbab := (1-If(nCV!=0,nCV,1))*100
				
				RecLock("ICL",.F.)
				Replace ICL_DESVIO	With Round(if(nDesvio<=99.99,nDesvio,99.99),2) // Impede  que a estouro de mascara
				aRiscos[nPosElem][nPosDesvio] := Round(if(nDesvio<=99.99,nDesvio,99.99),2)
				
				Replace ICL_MEDIA	With Round(if(nMedia<=99.99,nMedia,99.99),2) // Impede  que a estouro de mascara
				aRiscos[nPosElem][nPosMedia] :=  Round(if(nMedia<=99.99,nMedia,99.99),2)
			   
				Replace ICL_COEVAR	With Round(if(nCV<=99.99,nCV,99.99),2) // Impede  que a estouro de mascara
				aRiscos[nPosElem][nPosCoeVar] := Round(if(nCV<=99.99,nCV,99.99),2)
				
				Replace ICL_PROBAB	With Round(if(nProbab<=0,0,nProbab),2) // Nao existe eixo negativo no grafico
				aRiscos[nPosElem][nPosProbab] := Round(if(nProbab<=0,0,nProbab),2)
				
				MsUnLock()
			EndIf	
		EndIf	
	EndIf
EndIf
RestArea(aArea)
Return( aRiscos )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA203Imp |Autor  ³ Lucas		  		³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avaliar o Impacto dos Riscos x Perda Esperada...           ³±±
±±³          ³ Metodo Mosler.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203Imp() 			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                   							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA203Imp(oMark,nPosElem,aRiscos)

Local aArea 	  	:= GetArea()
Local aClassRisco 	:= {}     
Local aImpacto 		:= {}     
Local aImpN := {}

Local oRisco
Local oDscRisco
Local oTipoRisco
Local oImpacto
Local oImpPb
Local oImpFin
Local oPerda
Local oImpClass
Local oDlgImp

Local nOpcA  	 	:= 0
Local nPosProbab 	:= Ascan(aHeadICL,"ICL_PROBAB")
Local nPosImpact 	:= Ascan(aHeadICL,"ICL_IMAPCT")
Local nPosIRisco 	:= Ascan(aHeadICL,"ICL_ITEM")
Local nPosRRisco 	:= Ascan(aHeadICL,"ICL_DESC")
Local nPosTipo	 	:= Ascan(aHeadICL,"ICL_TIPO")
Local nImpPb     	:= 0
Local nImpacto      := 0
Local nImpFin    	:= 0
Local nPerda     	:= 0
Local nQuadrante 	:= 0

Local cCadastro 	:= STR0019	//"Avaliacao de Impactos"
Local cImpacto  	:= ""
Local cImpClass 	:= ""
Local cCodRisco  	:= ""
Local cDscRisco  	:= ""
Local cTipoRisco 	:= Space(06)
Local cDscTpRisc 	:= Space(80)
Local cFNC 			:= CriaVar("ICK_FNC")
Local cPlanoAcao 	:= CriaVar("ICK_CODACA")
Local cRevAcao 		:= CriaVar("ICK_REVACA")

Local lIntQNC 			:= GetNewPar("MV_ICEXQNC","2") == "1"
Local lPlanAllMethod 	:= ( GetNewPar("MV_ICEACAO","2") == "1" )

Local nPX5Filial:= 1
Local nPX5Chave	:= 3
Local nPX5Descr	:= 4
Local aRetSX5I3 := FWGetSX5("I3")
Local aRetSX5I4 := FWGetSX5("I4")
Local cFilSX5	:= xFilial("SX5")
Local nX

Private oObjGet
Private nQtdClick 	:= 0
Private lChange 	:= .T.

If Len(aRiscos) == 0
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inverter a Marca do elemento do Objeto oMark.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aRiscos[nPosElem][1] == -1
	aRiscos[nPosElem][1] := 1
Else
	If nPosProbab > 0
		nProbab  := aRiscos[nPosElem][nPosProbab]
	EndIf
	If nPosImpact > 0
		nImpacto :=	Val(aRiscos[nPosElem][nPosImpact])
	EndIf
	If nPosTipo > 0
		cTipoRisco := aRiscos[nPosElem][nPosTipo]
		cDscTpRisc := QAXDescSX5("I1",cTipoRisco,"")
	EndIf
EndIf

cCodRisco := aRiscos[nPosElem][nPosIRisco]
cDscRisco := aRiscos[nPosElem][nPosRRisco]

ICL->(DbSetOrder(1))
ICL->(DbSeek(xFilial("ICL")+ICH->ICH_EVENTO+cCodRisco))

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

nImpPB := ICL->ICL_PROBAB
nPerda := ICL->ICL_PERDA

aImpN := { 0, 25, 50, 75, 100 }
nImpacto := 0
If !Empty(ICL->ICL_IMPACT)
	cImpacto := aImpacto[Val(ICL->ICL_IMPACT)]
	nImpacto := aImpN[Val(ICL->ICL_IMPACT)]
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

If ICL->ICL_PROBAB >= 50 .AND. VAL(ICL->ICL_IMPACT) >= 3
	nQuadrante := 4
ElseIf ICL->ICL_PROBAB < 50  .AND. VAL(ICL->ICL_IMPACT) >= 3
    nQuadrante := 2
ElseIf ICL->ICL_PROBAB >= 50 .AND. VAL(ICL->ICL_IMPACT) < 3
    nQuadrante := 3
ElseIf ICL->ICL_PROBAB < 50  .AND. VAL(ICL->ICL_IMPACT) < 3
	nQuadrante := 1
EndIf   

If nQuadrante > 0
	cImpClass := aClassRisco[nQuadrante]
EndIf

nPerda := nImpFin * nImpPb

DEFINE MSDIALOG oDlgImp FROM  05,10 TO 27,74 TITLE cCadastro //"Avaliacao de Impactos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,002 SAY STR0009 OF oDlgImp	 PIXEL SIZE 45,09 //"Risco"
@ 05,040 MSGET oRisco	 VAR cCodRisco	PICT "@!" OF oDlgImp PIXEL SIZE 20,09 	WHEN .F.

@ 17,002 SAY STR0010 OF oDlgImp	 PIXEL SIZE 45,09 //"Descricao."
@ 17,040 MSGET oDscRisco VAR cDscRisco	PICT "@!" OF oDlgImp SIZE 206,20 PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe codigo e descricao do Risco...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 40,002 SAY STR0011 OF oDlgImp	PIXEL SIZE 45,09 COLOR CLR_HBLUE	//"Tipo de Risco"
@ 40,040 MSGET oTipoRisco VAR cTipoRisco PICT "@!" OF oDlgImp	PIXEL SIZE 19,09 WHEN .F.
@ 40,075 MSGET oDscTpRisc VAR cDscTpRisc PICT "@!" OF oDlgImp PIXEL SIZE 171,09 WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obter Impactos e Probabilidades para compor a Perda Esperada.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 57,002 TO 140, 246 LABEL STR0020 OF oDlgImp PIXEL // "Impactos"

@ 67,005 SAY STR0021  OF oDlgImp	PIXEL SIZE 70,09 COLOR CLR_HBLUE	//"Impacto Vulnerabilidade"
@ 75,005 COMBOBOX oImpacto VAR cImpacto ITEMS aImpacto OF oDlgImp	PIXEL SIZE 70,40

@ 67,105 SAY STR0015 OF oDlgImp	PIXEL SIZE 50,09 COLOR CLR_HBLUE	//"Probabilidade"
@ 75,105 MSGET oImpPb VAR nImpPb	 PICT "@E 999.99" OF oDlgImp	PIXEL SIZE 50,09	WHEN .F.

@ 67,180 SAY STR0023 OF oDlgImp	PIXEL SIZE 55,09 COLOR CLR_HBLUE	//"Impacto Financeiro"
@ 75,180 MSGET oImpFin VAR nImpFin	 PICT "@E 9,999,999.99" OF oDlgImp VALID ICEA203PE(nImpFin,nImpPb,@nPerda,oPerda) PIXEL SIZE 50,09

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perda Esperada e Classificacao...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 090,005 SAY STR0024 OF oDlgImp PIXEL SIZE 70,09 COLOR CLR_HBLUE	//"Perda Esperada"
@ 098,005 MSGET oPerda VAR nPerda   	 PICT "@E 9,999,999.99" OF oDlgImp	PIXEL SIZE 70,09

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar FNC, Plano de Acao e gravar dados na tab de Riscos.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPlanAllMethod
	@ 090,105 SAY STR0025 OF oDlgImp	PIXEL SIZE 90,09 COLOR CLR_HBLUE	//"Plano de Acao"
	If lIntQNC 
		@ 098, 105 BUTTON STR0026   SIZE 55,11 FONT oDlgImp:oFont ; //"Plano de Acao >>"
			ACTION ( If(ICE200IsPlano(.T.),QNC030Alt("QI3",0,3),MsgStop(STR0035))) OF oDlgImp PIXEL  // "Plano de Acao ja Gravado"
	Else
		@ 098, 105 BUTTON STR0026   SIZE 55,11 FONT oDlgImp:oFont ; //"Plano de Acao >>"
			ACTION ( If(ICE200IsPlano(.F.),ICEA200Plano(),MsgStop(STR0035))) OF oDlgImp PIXEL // "Plano de Acao ja Gravado"
	EndIf
EndIf

@ 115,005 SAY STR0027 OF oDlgImp	PIXEL SIZE 90,09 COLOR CLR_HBLUE	//"Classificacao"
@ 123,005 MSGET oImpClass VAR cImpClass	 PICT "@!" OF oDlgImp	PIXEL SIZE 226,09 WHEN .F.

DEFINE SBUTTON FROM 147, 177 TYPE 1 ACTION ( nOpcA := 1, If(ICEA200IOk(cImpacto),oDlgImp:End(),.F.)) ENABLE OF oDlgImp
DEFINE SBUTTON FROM 147, 216 TYPE 2 ACTION ( nOpcA := 2, oDlgImp:End()) ENABLE OF oDlgImp

ACTIVATE MSDIALOG oDlgImp CENTERED

If 	nOpcA == 1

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
    
	DbSelectArea("ICL")
	DbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar Impactos e Perda Esperada                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If DbSeek(xFilial("ICL")+ICH->ICH_EVENTO+aRiscos[nPosElem][nPosIRisco])
		RecLock("ICL",.F.)
		Replace ICL_IMPVUL	With cImpacto
		Replace ICL_IMPFIN	With nImpFin
		Replace ICL_PERDA	With nPerda
		Replace ICL_CLASSE	With StrZero(nQuadrante,1) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar codigo da PLANO DE AÇÃO e Revisao, somente qdo MV_ICEXQNC=="1"... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lIntQNC
			Replace ICL_FNC		With cFNC
			Replace ICL_REV		With cRevFNC
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar codigo do Plano de Acao e Revisao da QNC...     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Replace ICL_CODACA	With cPlanoAcao
		Replace ICL_REVACA	With cRevAcao
		MsUnLock()
	EndIf
EndIf
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA203Gra ³ Autor ³ Lucas                ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibir Grafico de Risco (Matriz de Vulnerabilidade).       ³±±
±±³          ³ Metodo Estatistico.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203Gra()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Revisao do Produto                                  ³±±
±±³          ³ ExpA1: Indica se montou o browse para escolha dos ensaios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA203Gra()

Local aArea 		:= GetArea()
Local aMatriz 		:= {}
Local aColors 		:= {}
Local aMsGraph		:= {}
Local aXY			:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribuir coordenadas do Eixo Y para uso no grafico...          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aEixoY 		:= {}

Local oDlgGraph
Local oBmpGraph    
Local oBmp
Local oPanel

Local cArqSPC 		:= ""
Local cPanel 		:= " "
Local cDir 			:= GetMV("MV_QDIRGRA")

Local lRiskClass 	:= .T.
Local lGraphColor 	:= .F.

Local nPX5Filial:= 1
Local nPX5Descr	:= 4
Local aRetSX5I3 := FWGetSX5("I3")
Local aRetSX5I4 := FWGetSX5("I4")
Local cFilSX5	:= xFilial("SX5")
Local nX

aGraphAux 	:= {}

// Verifica se o diretorio do grafico é  um  diretorio Local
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

DbSelectArea("ICL")
DbSetOrder(1)
If DbSeek(xFilial("ICL")+ICH->ICH_EVENTO)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr arquivo ICL para montar para ordenado com Probabilidade |
	//| e Impactos                                                     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nColor := 0
	lRiskClass := .T.
	While !Eof() .AND. ICL_FILIAL == xFilial("ICL");
		.AND. ICL_EVENTO == ICH->ICH_EVENTO
			
		If nColor > 17
			nColor := 0
		EndIf
		nColor ++
			
		If Empty(ICL_PROBAB) .AND. Empty(ICL_IMPACT)
			lRiskClass := .F.
			Exit
		EndIf

		AADD(aMatriz,{AllTrim(ICL_ITEM),ICL_PROBAB,ICL_IMPACT,aColors[nColor]})
		DbSelectArea("ICL")
		DbSkip()
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao das coordenadas X,Y para usar no metodo ADD(nSerie... |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aXY := {	{1,"0%"},;
		 	{2,"25%"},;
			{3,"50%"},;
			{4,"75%"},;
			{5,"100%"}}

aMsGraph := AClone(aXY)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialogo para apresentacao da imagem ou grafico...               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgGraph FROM 0,0 TO 450,700 PIXEL TITLE STR0028	//"Matriz de Vulnerabilidade"

DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

// Layout da janela
@ 000, 000 BITMAP oBmp RESNAME "ProjetoAP" oF oDlgGraph SIZE 50, 250 NOBORDER WHEN .F. PIXEL

@ 003, 035 SAY STR0029 FONT oBold PIXEL //"Classificacao de Riscos - Metodo Estatistico"

@ 014, 035 TO 16 ,400 LABEL '' OF oDlgGraph  PIXEL
@ 014, 035 TO 16 ,400 LABEL '' OF oDlgGraph  PIXEL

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
@ 038, 262 SAY  aEixoY[5] OF oDlgGraph PIXEL FONT oBold			SIZE 45,12
@ 063, 262 SAY  aEixoY[4] OF oDlgGraph PIXEL FONT oBold			SIZE 45,12
@ 088, 262 SAY  aEixoY[3] OF oDlgGraph PIXEL FONT oBold			SIZE 45,12
@ 112, 262 SAY  aEixoY[2] OF oDlgGraph PIXEL FONT oBold			SIZE 45,12
@ 137, 262 SAY  aEixoY[1] OF oDlgGraph PIXEL FONT oBold			SIZE 45,12

@ 207, 050 TO 209 ,400 LABEL '' OF oDlgGraph  PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de botoes para impressao, envio de email ao Dialogo.    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 190, 295  BUTTON STR0032 SIZE 40,12 OF oDlgGraph PIXEL ACTION ICESaveGraphic(oDlgGraph,oPanel,"STATISC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Plota os paineis, representado cada Risco nos Quadrantes...      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ICEA203PP(oPanel,aMatriz)

ACTIVATE MSDIALOG oDlgGraph CENTER

RestArea(aArea)

Return Nil               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA203IsPlano ³ Autor ³ Lucas           ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar se ja existe plano de acao associado ao risco.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA203IsPlano(ExpL2)	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL2 := Flag que identica integracao com SIGAQNC.   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := .T. ou .F.                              	   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA203IsPlano(lQNC)
Local aArea := GetArea()
Local lRet := .T.
If lQNC
	QI3->(DbSetOrder(1))
	If !Empty(ICL->ICL_CODACA) .AND. QI3->(DbSeek(xFilial("QI3")+ICL->ICL_CODACA+ICL->ICL_REVACA))
		lRet := .F.
	EndIf
Else
	ICM->(DbSetOrder(1))
	If !Empty(ICL->ICL_CODACA) .AND. ICM->(DbSeek(xFilial("ICM")+ICL->ICL_CODACA+ICL->ICL_REVACA))
		lRet := .F.
	EndIf
EndIf	
RestArea(aArea)
Return(lRet)	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA203Plano   ³ Autor ³ Lucas           ³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Registrar Plano de Acao qdo nao houver integracao entre o  ³±±
±±³          ³ modulo SIGAQNC ou seja, MV_ICEXQNC == "2".                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA203Plano()       	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NULL                                                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA203Plano()

Local aArea 		:= GetArea()

Local oDlgAcao
Local oCodAcao
Local oMemoAcao
Local oDataPrev
Local oResponsavel
Local oNomeResp

Local nOpcA  		:= 0

Local cCadastro 	:= STR0025 // "Plano de Acao"
Local cQNC 			:= GetSXENum("ICM","ICM_QNCTRL")
Local cCodAcao 		:= ICEQNCNum("ICM","ICM_CODIGO",cQNC)
Local cMemoAcao
Local cResponsavel 	:= CriaVar("ICM_MAT")
Local cNomeResp 	:= CriaVar("IC2_NOME")

Local dDataPrev 	:= CtoD("  /  /  ")

Private aMemos    := {{"ICM_CODACA","ICM_DESCRI"}} // Array resp. pela gravacao dos campos memo

DEFINE MSDIALOG oDlgAcao FROM  05,05 TO 22,95 TITLE cCadastro 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita Código e Revisao do Plano...                      	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 15,005 SAY STR0025 OF oDlgAcao	 PIXEL SIZE 45,09	COLOR CLR_HBLUE // "Plano de Acao No"
	@ 14,050 MSGET oCodAcao	 VAR cCodAcao		 PICT PesqPict("ICM","ICM_CODIGO") OF oDlgAcao PIXEL SIZE 60,09 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita descricao do plano de acao...                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 26 ,005 SAY STR0010  OF oDlgAcao	PIXEL SIZE 120,09	COLOR CLR_HBLUE  //"Descricao"
	@ 34 ,005 GET oMemoAcao	  VAR cMemoAcao MEMO SIZE 252,40 PIXEL OF oDlgAcao VALID oMemoAcao:Refresh()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita data prevista de implementacao do plano de acao...   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 76,005 SAY STR0033 OF oDlgAcao		PIXEL SIZE 105,09 COLOR CLR_HBLUE // "Data Prevista"
	@ 76,070 MSGET oDataPrev VAR dDataPrev	PICT "@D" OF oDlgAcao SIZE 060,09 PIXEL 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita codigo do responsavel pelo plano de acao...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 89,005 SAY STR0034 OF oDlgAcao		PIXEL SIZE 45,09 COLOR CLR_HBLUE // "Codigo Responsavel"
	@ 89,040 MSGET oResp VAR cResponsavel	PICT "@!" F3 "IC2" VALID ICEA203Resp(oNomeResp,@cNomeResp) OF oDlgAcao SIZE 060,09 PIXEL 

	@ 89,108 MSGET oNomeResp VAR cNomeResp	PICT "@!" OF oDlgAcao SIZE 151,09 PIXEL 

ACTIVATE MSDIALOG oDlgAcao	ON INIT EnchoiceBar(oDlgAcao,{||nOpcA := 1,If(ICEA203POk() ,oDlgAcao:End(),nOpcA:=0)},{||oDlgAcao:End()})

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
±±³Fun‡…o    ³ICEA203PE  |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcular Perda Esperada com base no Impacto/Probabilidade. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203PE(ExpN1,ExpN2,ExpN3,ExpO1)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 := Valor do Impacto Financeiro.                      ³±±
±±³          ³ ExpN2 := Percentual da Probabilidade.                      ³±±
±±³          ³ ExpN3 := Perda Esperada (Passagem por Referencia)          ³±± 
±±³          ³ ExpO1 := Objeto oPerda                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA203PE(nImpFin,nImpPb,nPerda,oPerda)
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
±±³Fun‡…o    ³ICEA203Resp|Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Responsavel                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203Resp(ExpO,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Objeto oNomeResp                                  ³±± 
±±³          ³ ExpC1 := Variavel com Nome do Responsavel                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA203Resp(oNomeResp,cNomeResp)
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
±±³Fun‡…o    ³ICEA203POk |Autor  ³ Lucas		  		³ Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Dialogo do Plano de Acao.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203POk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA203POk()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA203OkTFine |Autor  ³ Lucas		  	| Data ³ 25/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar Dialogo do Plano de Acao.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203POk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA203/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA203OkStatic(oDlgRisk)
oDlgRisk:End()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICEA203Edit³ Autor ³Lucas                 ³ Data ³25.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Edita celula no ListBox.     			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array aLbx                                           ³±±
±±³          ³ExpN2: Item da Nota de Saida                                ³±±
±±³          ³ExpO3: Objeto Timer                                         ³±±
±±³          ³ExpN4: Time Out.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA203Edit(aLbx,nItem,oTimer,nTimeOut,oLbx,oMedia,oDesvio,oCV,oProbab,nMedia,nDesvio,nCV,nProbab)

     
Local aDim      		:= {}        

Local oOwner    		:= oLbx:oWnd 
Local oDlg1      
Local oGet1                      
Local oRect           
Local oBtn 

Local lContinua 		:= .T.
Local lValid    		:= .F. 

Local nX 				:= 0
Local nCol      		:= 2 
Local nRow      		:= oLbx:nAt
Local nTotal 			:= 0
Local nValorOperando 	:= 0
Local nValorRaiz 		:= 0
Local nQtdOcorr 		:= aLbx[nItem][2]

Local cCadastro 		:= OemToAnsi(STR0022)

oRect:= tRect():New(0,0,0,0)     // Obtem as coordenadas da celula (lugar onde
oLbx:GetCellRect(nCol,,oRect)    // a janela de edicao deve ficar)
aDim:= {oRect:nTop,oRect:nLeft,oRect:nBottom,oRect:nRight}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria uma janela invisivel para permitir a edicao do campo sobre o browse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 OF oOwner  FROM 0, 0 TO 0, 0 STYLE nOR( WS_VISIBLE, WS_POPUP ) PIXEL

@ 0,0 MSGET oGet1 VAR nQtdOcorr SIZE 0,0 OF oDlg1 FONT oOwner:oFont PICTURE "9999" PIXEL ;
			HASBUTTON WHEN .T. 
			
oGet1:Move(-2,-2, (aDim[ 4 ] - aDim[ 2 ]) + 4, aDim[ 3 ] - aDim[ 1 ] + 4 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botao criado para receber o foco - nao retirar                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 0,0 BUTTON oBtn PROMPT "X" SIZE 0,0 OF oDlg1
oBtn:bGotFocus := {|| oDlg1:nLastKey := VK_RETURN, If( lValid := .T. , oDlg1:End(0), oGet1:SetFocus() ) }

ACTIVATE MSDIALOG oDlg1 ON INIT oDlg1:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o Objeto Listbox                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oLbx:nAt := nRow
SetFocus(oLbx:hWnd)
oLbx:Refresh()

If lValid 
	aLbx[nItem][2] := nQtdOcorr
EndIf 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se ultimo elemento, calcula Media, Desvio e CV para mostrar na tela.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oLbx:nAt == Len(aLbx)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ a.) Calcular a Media de Ocorrencias nos ultimos eventos               ³
	//| Onde: Media = (Fato1...FatoN)/5 -> M = (Fato1+Fato2+Fato3+Faton)/5    |                                      
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotal := 0
	For nX := 0 To Len(aLbx)-1
		nTotal += 	aLbx[nX+1][2]
	Next nX
	nMedia := (nTotal/Len(aLbx)-1)

	If nMedia != 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ b.) Calcular Desvio Padrao                                            ³
		//| Onde: Desvio Padrao -> S =                                            |
		//| Raiz Quadrada ((Fato01-Media)*2 + (Fato02-Media)*2+(FatoN-Media)2)/5  |
		//|       If = Criterio do Impacto Financeiro                             |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValorOperando := 0
		For nX := 0 To Len(aLbx)-1
			nValorOperando +=  (aLbx[nX+1][2] - nMedia)**2
		Next nX	
		nValorRaiz := (nValorOperando/Len(aLbx))
		nDesvio := (nValorRaiz)**(1/2)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ c.) Calcular Coeficiente de Variacao e Probabilidade                  ³
		//| Onde: CV = Desvio / Media -> CV = S/X  -> CV = (nDesvio/nMedia)       |                   
		//|       P  = (1 - Coeficiente de Varicao)*100 -> P = (1-CV)*100         |                   
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCV := ( nDesvio/nMedia )
		nProbab := (1-If(nCV!=0,nCV,1))*100
			
		oDesvio:Refresh()
		oMedia:Refresh()
		oCV:Refresh()
		oProbab:Refresh()
    EndIf
EndIf
Return(lContinua)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA203PP³ Autor ³ Lucas                 ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara coordenadas para plotagem do pontos no grafico.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203PP(ExpO1,ExpA1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Revisao do Produto                                  ³±±
±±³          ³ ExpA1: Indica se montou o browse para escolha dos ensaios  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA201,ICEA202,ICEA203                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA203PP(oPanel,aMatriz)

aEval(aMatriz,{|e| ICEA203Ploter(e,oPanel,aMatriz)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA203Ploter ³ Autor ³ Lucas            ³ Data ³ 10/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Plotar os pontos no grafico de Riscos (GR_ITEM.BMP).      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA203Ploter(ExpA1,ExpO1,ExpA2)                           ³±±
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
Function ICEA203Ploter(e,oPanel,aMatriz)

Local aLin := { 115, 088,  63,  40,  14 } 
Local aCol := {  18, 228 }

Local oBmp

Local cBmp

Local nX := 0
Local I := 0
Local nY := 0

Local Z := e[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Calcular coordenada da probabilidade, elemento e[2] esta em % de 0 a 100 |
//| Aplicar regra de tres    100  --> 116                                    |
//|                          e[2] -->  x                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
I := (124-18)/50
nX := 18 + ( I * e[2])  
If Val(e[3]) > 0
	nY := aLin[Val(e[3])]
	cBmp := "GR_BLUE"+AllTrim(StrZero(Val(e[1]),2))+".BMP"
	cPanel := Str(Val(e[1]),Len(e[1]))
Else
	nY := aLin[1]
	cBmp := "GR_BLUE"+AllTrim(StrZero(Val(e[1]),2))+".BMP"
	cPanel := Str(Val(e[1]),Len(e[1]))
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

@ nY, nX BITMAP oBmp FILENAME cBmp SIZE 16, 16 OF oPanel PIXEL NOBORDER
oBmp:LTRANSPARENT := .T. 

Return
