#INCLUDE "sm4c150.ch"
#Include "Protheus.ch"
#INCLUDE "SDIC.CH"
#DEFINE SEPARADOR Space(1)

Static aDescCFOP := ""

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM4C090  ³ Autor ³ Daniel Matos          ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de Venda Gráfico                       ³±±
±±³          ³ Layout idêntico ao IMPRPED                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM4C090(cPedIniAux,cPedFinAux,dDataIni,dDataFim,nImpImpAux,nImpEmpAux,lAutoAux)

Private cPedIni   := cPedIniAux
Private cPedFin   := cPedFinAux
Private nImpImp   := nImpImpAux
Private nImpEmp   := nImpEmpAux
Private nX1Box    := 0 //Posição Horizontal Inicial do Box
Private nY1Box    := 0 //Posição Vertical Inicial do Box
Private nX2Box    := 0 //Posição Horizontal Final do Box
Private nY2Box    := 0 //Posição Vertical Final do Box
Private nLin      := 0
Private lAuto     := lAutoAux
Private oFont     := TFont():New("Courier New",,10,,.F.,,,,,.F.)
Private oFont2    := TFont():New("Courier New",,10,,.T.,,,,,.F.)
Private oFontTit  := TFont():New("Arial",,14,,.T.,,,,,.T.)
Private oFontTit2 := TFont():New("Courier New",,11,,.T.,,,,,.F.)
Private oPrint

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta configurações gráficas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:= TMSPrinter():New( "Emissão do Pedido de Venda" )
oPrint:SetPortrait() //Seta como retrato
//oPrint:SetPaperSize(1)
//oPrint:SetLandscape() //Seta como paisagem
If	oPrint:Setup()

	Processa({|lEnd| FImpRel(@lEnd,dDataIni,dDatafim)},STR0001,"Aguarde...") //"Impressao do Pedido de Venda"

	oPrint:Preview()
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FImpRel ³ Autor ³ Daniel Matos         ³ Data ³25.05.2008³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de Venda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ First                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FImpRel(lEnd,dDataIni,dDataFim)

Local nz
Local lContinua 	:= .T.
Local aInfImps  	:= {}
Local nI        	:= 0
Local nX 			:= 0
Local nLinMsg       := 0
//Local nCont 		:= 0
Local nPuloRoda     := 2400 //Determina o salto da página qdo os itens forem impresso no espaço do rodapé
Local nPuloPag      := 2800 //Determina o salto da página qdo os itens ultrapassar o tamanho da página
Local nItens        := 0    //Número de Itens (produtos) impressos
Local nItensQuebra  := 0    //Números de quebras dos produtos
Local nNCM          := 1
Local cCodNCM2      := ""
Local cMsg          := ""
Local aMsg          := {}
Local nValUnit   := 0
Local nTotal     := 0
Local nValIpi    := 0
Local nValIcsn   := 0
Local nValIcm    := 0
Local nTotalIpi  := 0
Local nBaseICMS  := 0
Local nBaseIcsn  := 0
Local nBasIcmRet := 0
Local nValIcmRet := 0
Local nMerc      := 0
Local nTotalBrut := 0
Local lDescalc   := .F. 
Local aImpostos  := {}

Private cCodNCM       := " "
Private aNCM          := {}
Private aIss		:= {}
Private aRefNCM		:= {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","Y","Z"}
Private cAliasCab	:= "SC5"
Private cAliasIt	:= "SC6"
Private cPrefixCab	:= "C5"
Private cPrefixIt	:= "C6"

Private cArray   := {}
Private aImpsInc := {0,0}
Private aImpsDisc:= {0,0}

(cAliasCab)->(SetRegua(LastRec()))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta a ordem utilizada no processamento              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->(dbSetOrder(1))
SB1->(dbSetOrder(1))
(cAliasIt)->(dbSetOrder(1))

dbSelectArea(cAliasCab)
dbSetOrder(1)
dbSeek(xFilial(cAliasCab)+mv_par01,.T.)
While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_NUM") <= mv_par02 .And. RetVal(cAliasCab,cPrefixCab+"_FILIAL") == xFilial(cAliasCab)
	
	IncRegua()
	If SC5->C5_EMISSAO < dDataIni .Or. SC5->C5_EMISSAO > dDataFim
		(cAliasCab)->( DbSkip() )
		Loop
	EndIf	
	aNCM := {}
	aIss := {}
	aImpsInc := {0,0}
	aImpsDisc:= {0,0}
	SA1->(dbSeek(xFilial("SA1")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no primeiro item da Pedido de Venda        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAliasIt)->(dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_NUM")))
	
	SF4->(dbSeek(xFilial("SF4")+RetVal(cAliasIt,cPrefixIt+"_TES")))

	nLin:=0	
	nItens:=0
	nItensQuebra:=0
	aDescCFOP:={}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impime Cabeçalho do Pedido de Venda                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	FImpCab(cAliasCab, cPrefixCab)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens do Pedido Venda         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea(cAliasIt)
	dbSetOrder(1)
	dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_NUM"))
	nValUnit   := 0
	nTotal     := 0
	nValIpi    := 0
	nValIcsn   := 0
	nValIcm    := 0
	nTotalIpi  := 0
	nBaseICMS  := 0
	nBaseIcsn  := 0
	nBasIcmRet := 0
	nValIcmRet := 0
	nMerc      := 0
	lDescalc   := .F.
	aImpostos  := {}
	
	While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_NUM") == RetVal(cAliasIt,cPrefixIt+"_NUM") .And. ;
		RetVal(cAliasCab,cPrefixCab+"_FILIAL") == RetVal(cAliasIt,cPrefixIt+"_FILIAL")
		If cPaisLoc == "BRA"
			aAdd(aIss,RetVal(cAliasIt,cPrefixIt+"_ALIQISS"))
		EndIf
					
		SB1->(dbSeek(xFilial("SB1")+RetVal(cAliasIt,cPrefixIt+"_CODPROD")))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o codigo da NCM para impressao              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SB1->B1_NCM)
			If (nz := aScan(aNCM,{|x|x[2]==SB1->B1_NCM})) > 0
				cCodNCM := aNCM[nz][1]
			Else
				If nNCM > 25
					If Len(cCodNCM2) == 0
						cCodNCM2 := cCodNCM2 + aRefNCM[1]
					ElseIf Len(cCodNCM2) == 1
						nPos     := aScan(aRefNCM,{|x|x == cCodNCM2 }) > 0
						cCodNCM2 := aRefNCM[nPos + 1]
					EndIf
					
					nNCM := 1
					cCodNCM := aRefNCM[nNCM]
				Else
					cCodNCM := aRefNCM[nNCM]
				EndIf
				cCodNCM := cCodNCM2 + cCodNCM
				aAdd(aNCM,{cCodNCM,SB1->B1_NCM})
				nNCM++
			EndIf
		Else
			cCodNCM	:= " "
		EndIf
		
		If MV_PAR08 == 1 //Imprime Auxiliar
			aDescPro := QuebraTexto(Alltrim(SC6->C6_DESCRI)+" "+Alltrim(SB1->B1_DESCAUX), 35, Space(1))
		Else
			aDescPro := QuebraTexto(SC6->C6_DESCRI, 35, Space(1))
		EndIf
		
		nLin+=70
		nItens++
		
		If nLin > nPuloPag .Or. ;
		   (nLin==nPuloPag .And. (Len(aDescPro) > 1 .Or. nImpImp==1))
								
			//BoxItens		
			nX1Box:=nX2Box
			nX2Box:=nX1Box+(70*nItens)+(50*nItensQuebra) //70 é o espaço qdo é impresso outro item ### 50 é o espaço quando é impresso a quebra do item
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
			
			//Box Próxima Pág.
			nX1Box:=nX2Box
			nX2Box:=nX1Box+100
			oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
			
			nLin+=90
			oPrint:Say(nLin,003,PadL(STR0034,90),oFontTit2,100)  // "Pedido Continua na Proxima Pagina"
			FImpCab(cAliasCab, cPrefixCab)
			nLin+=70
			
			nItens:=1
			nItensQuebra:=0
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Início da impressão dos itens                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		oPrint:Say(nLin,55,RetVal(cAliasIt,cPrefixIt+"_CODPROD"),oFont,100)
		oPrint:Say(nLin,400,aDescPro[1],oFont,100)
		oPrint:Say(nLin,1240,cCodNCM,oFont,100)        
		If MV_PAR09 == 2 .And. !Empty(SB1->B1_SEGUM)                           
			oPrint:Say(nLin,1330,RetVal(cAliasIt,cPrefixIt+"_SEGUM"),oFont,100)                              
			oPrint:Say(nLin,1415,Transform(RetVal(cAliasIt,cPrefixIt+"_UNSVEN"),"@E 99,999,999.99"),oFont,100)
		
			If SB1->B1_TIPCONV == "M"	                              
				If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
					nValUnit:= RetVal(cAliasIt,cPrefixIt+"_PRCUNI")/SB1->B1_CONV                              
					oPrint:Say(nLin,1720,Transform(nValUnit, "@E 999,999.99999"),oFont,100) // Preco Unitario
				Else
					nValUnit:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI")/SB1->B1_CONV)                              
					oPrint:Say(nLin,1720,Transform(nValUnit, "@E 999,999.99999"),oFont,100) // Preco Unitario
				EndIf
			Else
				If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
					nValUnit:= RetVal(cAliasIt,cPrefixIt+"_PRCUNI")*SB1->B1_CONV
					oPrint:Say(nLin,1720,Transform(nValUnit, "@E 999,999.99999"),oFont,100)					
				Else
					nValUnit:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI")*SB1->B1_CONV)
					oPrint:Say(nLin,1720,Transform(nValUnit, "@E 999,999.99999"),oFont,100)				
				EndIf				
			EndIf                  
			
		Else		
			oPrint:Say(nLin,1330,RetVal(cAliasIt,cPrefixIt+"_CODUM"),oFont,100)
			oPrint:Say(nLin,1415,Transform(RetVal(cAliasIt,cPrefixIt+"_QUANT"),"@E 99,999,999.99"),oFont,100)
			If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
				nValUnit:= RetVal(cAliasIt,cPrefixIt+"_PRCUNI")
				oPrint:Say(nLin,1720,Transform(nValUnit, "@E 999,999.99999"),oFont,100)
			Else
				nValUnit:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI"))
				oPrint:Say(nLin,1720,Transform(nValUnit, "@E 999,999.99999"),oFont,100) // Preco Unitario
			EndIf				
		EndIf
		
		If MV_PAR11 == 2 .And. !Empty(SC6->C6_DESCALC)
			nTotal:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_TOTAL"))
			oPrint:Say(nLin,2035,Transform(nTotal,"@E 999,999,999.99"),oFont,100)// Total da mercadoria
		Else
			oPrint:Say(nLin,2035,Transform(RetVal(cAliasIt,cPrefixIt+"_TOTAL"),"@E 999,999,999.99"),oFont,100)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime primeira quebra da descrição do produto      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If Len(aDescPro) > 1
			nLin+=50
			nItensQuebra++
			oPrint:Say(nLin,400,aDescPro[2],oFont,100)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressão de impostos nos itens                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		If cPaisLoc == "BRA"
			If nImpImp == 1
				nLin+=If(Len(aDescPro) > 1 , 0, 50)
				nItensQuebra+=If(Len(aDescPro) > 1 , 0, 1)
				oPrint:Say(nLin,1660,Transform(RetVal(cAliasIt,cPrefixIt+"_IPI"),"99"),oFont,100)
				If !Empty(SC5->C5_VALICSN) //optante do simples nacional
					oPrint:Say(nLin,1930,Transform(GetMV("MV_ALICMSN"),"@E"),oFont,100)
				Else
					oPrint:Say(nLin,1930,Transform(RetVal(cAliasIt,cPrefixIt+"_PICM"),"99"),oFont,100)
				EndIf
				If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
					oPrint:Say(nLin,2030,Transform(RetVal(cAliasIt,cPrefixIt+"_VALIPI"),"@E 99,999,999.99"),oFont,100)
				Else
					nValIPI:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIPI"))
					oPrint:Say(nLin,2030,Transform(nValIPI, "@E 99,999,999.99"),oFont,100)
				EndIf
			EndIf
			If MV_PAR11 == 2 .And. !Empty(SC6->C6_DESCALC)
				nValIPI:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIPI"))
				nBaseICMS  += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BASEICM"))
				nValIcm    += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALICM"))
				nBaseIcsn  += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BASICSN"))
				nValIcsn   += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALICSN"))				
				nBasIcmRet += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BRICMS"))
				nValIcmRet += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_ICMSRET"))
				nTotalIPI  += nValIPI
				nMerc      += nTotal + nValIpi
				If POSICIONE("SF4", 1, SC6->C6_TES,"F4_AGREG")	== "I"
					nTotalBrut += nMerc + nValIcm
				ElseIf POSICIONE("SF4", 1, SC6->C6_TES,"F4_AGREG")	== "N"
					nTotalBrut += nValIcm
				Endif 	
			EndIf	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressão de outras quebras da descrição do produto  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			For nX := 3 TO Len(aDescPro)
				nLin+=50
				nItensQuebra++
				oPrint:Say(nLin,400,aDescPro[nX],oFont,100)				
            
				If MV_PAR08 == 1 //Imprime Auxiliar
					// Se número de linhas impressas nos itens é maior que o inicio da impressao do rodapé E
					// Se número de linhas impressas nos itens é menor ou igual ao limite de impressão da página
					// Ou seja, a próxima página não terá paginação
					If nLin > nPuloPag
						//BoxItens
						nX1Box:=nX2Box
						nX2Box:=nX1Box+430
						oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
						oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
						
						//Box Próxima Pág.
						nlin+=90
						nX1Box:=nX2Box
						nX2Box:=nX1Box+100
						oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
						oPrint:Say(/*nLin*/3070,003,PadL(STR0034,90),oFontTit2,100)  // "Pedido Continua na Proxima Pagina"
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Impime Cabeçalho do Pedido de Venda                  ³		
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								
						FImpCab(cAliasCab, cPrefixCab)
						
						//BoxItens nova pág.
						nX2Box:=2620
						oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
						oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
						
					Else
						//BoxItens
						nX1Box:=nX2Box
						nX2Box:=2620
						oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
						oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
						
					EndIf
				EndIf	
			Next
		Else
			aInfImps := TesImpInf(&(cPrefixIt+"_TES"))
			For nI := 1 To Len(aInfImps)
				cArray   := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
					&(cArray)[01] += RetVal(cAliasIt,cPrefixIt+"_BASIMP"+aInfImps[nI][5])
					&(cArray)[02] += RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5])
				Else
					&(cArray)[01] += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BASIMP"+aInfImps[nI][5]))
					&(cArray)[02] += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]))
				EndIf

				If RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]) > 0
					nLin+=50
					oPrint:Say(nLin,1660,aInfImps[nI][1],oFont,100)
					If(aInfImps[nI][2]=="1")
						oPrint:Say(nLin,1930,Transform(RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]),PesqPict("SD1","D1_ALQIMP1")),oFont,100)
						oPrint:Say(nLin,1980,Transform(RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]),"@E 9,999,999.99"),oFont,100)
					If MV_PAR11 == 1 .Or. Empty(SC6->C6_DESCALC)
							nValIPI:= RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5])
							oPrint:Say(nLin,1980,Transform(nValIPI, "@E 9,999,999.99"),oFont,100)
						Else
							nValIPI:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]))
							oPrint:Say(nLin,1980,Transform(nValIPI, "@E 9,999,999.99"),oFont,100)
						EndIf					
					Else
						oPrint:Say(nLin,1930,Transform(RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]),PesqPict("SD1","D1_ALQIMP1")),oFont,100)
					EndIf
				EndIf
			Next nI
			nLin+=50
		EndIf
		If !EmPty(SC6->C6_DESCALC)
			lDescalc:= .T.
		EndIf
		dbSelectArea(cAliasIt)
		dbSkip()
	End
	
	AADD(aImpostos, nBaseICMS) 
	AADD(aImpostos, nValIcm) 
	AADD(aImpostos, nBaseIcsn)
	AADD(aImpostos, nValIcsn)
	AADD(aImpostos, nBasIcmRet)
	AADD(aImpostos, nValIcmRet)
	AADD(aImpostos, nTotalIPI)
	AADD(aImpostos, nMerc)
	AADD(aImpostos, nTotalBrut)
	AADD(aImpostos, lDescalc)
	
	// Se número de linhas impressas nos itens é maior que o inicio da impressao do rodapé E
	// Se número de linhas impressas nos itens é menor ou igual ao limite de impressão da página
	// Ou seja, a próxima página não terá paginação
	If MV_PAR08 == 1 //Imprime Auxiliar
	   If nLin > nPuloRoda .And. nLin <= nPuloPag
			//BoxItens
			nX1Box:=nX2Box
			nX2Box:=nX1Box+1650//(70*nItens)+(50*nItensQuebra)
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
			
			//Box Próxima Pág.
			nlin+=260
			nX2Box:=3050
			nX1Box:=nX2Box
			nX2Box:=nX1Box+100
			oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
			oPrint:Say(/*nLin*/3070,003,PadL(STR0034,90),oFontTit2,100)  // "Pedido Continua na Proxima Pagina"
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impime Cabeçalho do Pedido de Venda                  ³		
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
			FImpCab(cAliasCab, cPrefixCab)
			
			//BoxItens nova pág.
			nX2Box:=2620
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
			
		Else
			//BoxItens
			nX1Box:=nX2Box
			nX2Box:=2620
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
			
		EndIf		
	Else
	   If nLin > nPuloRoda .And. nLin <= nPuloPag
			//BoxItens
			nX1Box:=nX2Box			
			nX2Box:=3050
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
			
			//Box Próxima Pág.
			nlin+=90
			nX2Box:=3050
			nX1Box:=nX2Box
			nX2Box:=nX1Box+100
			oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
			oPrint:Say(/*nLin*/3070,003,PadL(STR0034,90),oFontTit2,100)  // "Pedido Continua na Proxima Pagina"
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impime Cabeçalho do Pedido de Venda                  ³		
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
			FImpCab(cAliasCab, cPrefixCab)
			
			//BoxItens nova pág.
			nX2Box:=2620
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
			
		Else
			//BoxItens
			nX1Box:=nX2Box
			nX2Box:=2620
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
			
		EndIf	
	EndIf	

	cMsg := RetVal(cAliasCab,cPrefixCab+"_MENNOTA")

	If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD1"))
		If !Empty(cMsg)
			cMsg += CHR(13)
		EndIf
		cMsg += Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD1"))
	EndIf
	
	If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD2"))
		If !Empty(cMsg)
			cMsg += CHR(13)
		EndIf
		cMsg += Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD2"))
	EndIf
	
	If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD3"))
		If !Empty(cMsg)
			cMsg += CHR(13)
		EndIf
		cMsg += Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD3"))
	EndIf

	If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD4"))
		If !Empty(cMsg)
			cMsg += CHR(13)
		EndIf
		cMsg += Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD4"))
	EndIf
	
	If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD5"))
		If !Empty(cMsg)
			cMsg += CHR(13)
		EndIf
		cMsg += Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD5"))
	EndIf
	
	//Tratamento para mensagens com múltiplas linhas
	//força que cada linha tenha 104 caracteres para que
	//A função quebratexto trate-as corretamente
	cMsg := StrTran(cMsg, CHR(10), CHR(13))
	cMsg := StrTran(cMsg, CHR(13) + CHR(13), CHR(13))
	aMsg := StrTokArr(cMsg, chr(13))
	cMsg := Join(aMsg, "", {|cTpt| cTpt + Space(IIF(Len(cTpt) % 104 > 0, 104 - Len(cTpt) % 104, 1)) })
	//Quebra o texto em um array com as linhas a imprimir
	aMsg := QuebraTexto(cMsg, 104, Space(1))
	
	nLinMsg := 50 * Len(aMsg)	

	If (nLin + nLinMsg) > nPuloRoda .Or. (nLin + nLinMsg) >= nPuloPag
			//BoxItens
			nX1Box:=nX2Box			
			nX2Box:=3050
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
			
			//Box Próxima Pág.
			nlin+=90
			nX2Box:=3050
			nX1Box:=nX2Box
			nX2Box:=nX1Box+100
			oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
			oPrint:Say(/*nLin*/3070,003,PadL(STR0034,90),oFontTit2,100)  // "Pedido Continua na Proxima Pagina"
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impime Cabeçalho do Pedido de Venda                  ³		
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
			FImpCab(cAliasCab, cPrefixCab)
			
			//BoxItens nova pág.
			nX2Box:=2620
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box-3,nX2Box,nY2Box-3) //Linha Vertical Diretita
	EndIf
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impime Rodapé do Pedido de Venda                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	FImpRod(nLinMsg, aMsg, aImpostos)
   			
	dbSelectArea(cAliasCab)
	dbSkip()
End

Return



Static Function FImpCab(cAliasCab, cPrefixCab)
Local aArea      := GetArea()
Local aDuplicata := {}
Local cDescCNPJ  := FieldDic("A1_CGC",SD_FTITLE,"SA1")
Local nXi        := 0
Local nValDup    := 0
Local nParcela   := 0
Local lDescCalc  := .F.
Local nValue
Local nItemDesp

If Len(aDescCFOP) == 0
	aDescCFOP:=QuebraTexto(FDescCfIt("SC6",xFilial("SC5")+RetVal(cAliasCab,cPrefixCab+"_NUM"),"SC6->C6_FILIAL+SC6->C6_NUM"),85,Space(1))
EndIf

nX1Box := 40   //Posição Horizontal Inicial do Box
nY1Box := 35   //Posição Vertical Inicial do Box
nX2Box := 490  //Posição Horizontal Final do Box
nY2Box := 2350 //Posição Vertical Final do Box 4850
nLin   := 50

oPrint:EndPage()
oPrint:StartPage()

//Box Cabeçalho
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)

//Imprime Logotipo
If Empty(GetMv("MV_LOGPDV"))
	oPrint:SayBitmap(0100,0100,GetLogoFst(), 0360, 0260)
Else
	oPrint:SayBitmap(0100,0100,GetMv("MV_LOGPDV"), 0360, 0260)
EndIf

//Imprime Título
oPrint:Say(nLin,1000,Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',"O R Ç A M E N T O","P E D I D O  D E  V E N D A"),oFontTit,100)

//Imprime Empresa
If nImpEmp == 1
	aCadFil := FWFilManut( cFilAnt )
	nLin+=100
	oPrint:Say(nLin,380,PadC(AllTrim(aCadFil[3][1][1]),80),oFontTit2,100)
	nLin+=50
	oPrint:Say(nLin,380,PadC(AllTrim(aCadFil[3][1][3])+" "+AllTrim(aCadFil[3][1][9]),80),oFontTit2,100)
	nLin+=50
	oPrint:Say(nLin,380,PadC(AllTrim(aCadFil[3][1][7])+"/"+AllTrim(aCadFil[3][1][8])+" "+AllTrim("CEP: "+aCadFil[3][1][10]),80),oFontTit2,100)
	nLin+=50
	oPrint:Say(nLin,380,PadC(AllTrim("CNPJ/CPF: "+aCadFil[3][1][4])+" "+AllTrim("INSC.EST.:"+aCadFil[3][1][11]),80),oFontTit2,100)
	nLin+=50
	oPrint:Say(nLin,380,PadC(AllTrim("TEL: "+aCadFil[3][1][5])+" "+AllTrim("FAX:"+aCadFil[3][1][12])+" "+AllTrim("EMAIL:"+POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.)),80),oFontTit2,100)
Else
	nLin+=300
EndIf

nLin+=110
nX1Box+=400  
If !EMPTY(SC5->C5_Transp)
	nX2Box+=610
Else
	nX2Box+=580
EndIf
//Box Cabeçalho PDV
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
oPrint:Say(nLin,55,Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003),oFont2,100)
oPrint:Say(nLin,500,RetVal(cAliasCab,cPrefixCab+"_NUM"),oFont,100)
oPrint:Say(nLin,1555,STR0004,oFont2,100)
oPrint:Say(nLin,1800,DTOC(RetVal(cAliasCab,cPrefixCab+"_EMISSAO")),oFont,100)


nLin+=100
   
oPrint:Say(nLin,55,STR0005,oFont2,100)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime a descrição dos CFOP´s³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
If Len(aDescCFOP) > 0
	oPrint:Say(nLin,500,aDescCFOP[1],oFont,100)
	nLin+=50	
EndIf
If Len(aDescCFOP) > 1
	oPrint:Say(nLin,500,aDescCFOP[2],oFont,100)
EndIf

//oPrint:Say(nLin,500,SF4->F4_DESCRI,oFont,100)
//oPrint:Say(nLin,2000,SF4->F4_CF,oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0006,oFont2,100)
oPrint:Say(nLin,500,SubStr(Posicione("SA1",1,SC5->C5_PESSOA,"A1_NOME"),1,60),oFont,100) 

nLin+=50
oPrint:Say(nLin,55,STR0007,oFont2,100)
oPrint:Say(nLin,500,SA1->A1_END,oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0042,oFont2,100)
oPrint:Say(nLin,500,SA1->A1_BAIRRO,oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0008,oFont2,100)
oPrint:Say(nLin,500,SA1->A1_MUN,oFont,100)

oPrint:Say(nLin,1555,STR0009,oFont2,100)
oPrint:Say(nLin,1800,Transform(SA1->A1_EST, PesqPict("SA1","A1_EST")),oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0010,oFont2,100)
oPrint:Say(nLin,500,Transform(SA1->A1_CEP, PesqPict("SA1","A1_CEP")),oFont,100)

oPrint:Say(nLin,1555,STR0011,oFont2,100)
oPrint:Say(nLin,1800,Transform(SA1->A1_FONE, PesqPict("SA1","A1_FONE")),oFont,100)

nLin+=50
oPrint:Say(nLin,55,cDescCNPJ+":",oFont2,100)
oPrint:Say(nLin,500,Transform(SmJustDig(SA1->A1_CGC), SmDocPict(SA1->A1_TPCGC)),oFont,100)

If cPaisLoc == "BRA"
	oPrint:Say(nLin,1555,STR0013,oFont2,100)
	oPrint:Say(nLin,1800,Transform(SA1->A1_INSCR, PesqPict("SA1","A1_INSCR")),oFont,100)
EndIf
nLin+=50
If !EMPTY(SC5->C5_Transp)
	oPrint:Say(nLin,55,STR0044,oFont2,100)
	oPrint:Say(nLin,500,SubStr(Posicione("SA1",1,SC5->C5_TRANSP,"A1_NOME"),1,60),oFont,60)
	nLin+=50
EndIf
oPrint:Say(nLin,55,STR0090+":",oFont2,100)
oPrint:Say(nLin,500,SC5->C5_COND + " - " + Posicione("SE6",1,SC5->C5_COND,"E6_DESCRI"),oFont,60)
oPrint:Say(nLin,1555,STR0089+":",oFont2,100)
oPrint:Say(nLin,1800,Iif(SC5->C5_TPFRETE == "1","CIF",Iif(SC5->C5_TPFRETE == "2","FOB","")),oFont,100)

nLin+=50
If SC5->C5_STATUS $ '4/A'
	oPrint:Say(nLin,55,STR0093+":",oFont2,100)
	oPrint:Say(nLin,500,"BLOQUEADO",oFont,60)
EndIf
nLin+=90

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao das Previsoes de Duplicatas  					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValDup   := 0
	If SC6->(DbSeek(xFilial("SC6")+SC5->C5_NUM))
		While SC6->(!Eof()) .And. SC5->C5_NUM == SC6->C6_NUM .And. SC6->C6_FILIAL == xFilial("SC6")
			nItemDesp := SC6->(C6_FRETE + C6_DESPESA)
			nValue := SC6->C6_BASEDUP + nItemDesp
			If !Empty(SC6->C6_DESCALC)//Condição pra ver se existe desconto calculado
				lDescCalc := .T.
				nValue := (CalcDesc(SC6->C6_DESCALC, nValue))
			EndIf
			nValDup += nValue - nItemDesp
			SC6->(dbSkip())
		EndDo
	EndIf
		
	DbSelectArea("SEA")
	DbSetOrder(1)
	dbSeek(xFilial("SEA")+RetVal(cAliasCab,cPrefixCab+"_NUM"))
	If lDescCalc //Imprimir a mesma quantidade de duplicatas mas recalculando o valor das parcelas em cima de nValDup
		While !Eof() .And. SEA->EA_NUM ==	RetVal(cAliasCab,cPrefixCab+"_NUM") .And. ;
											RetVal(cAliasCab,cPrefixCab+"_FILIAL") == RetVal("SEA","EA"+"_FILIAL")
			nParcela ++ 
			DbSkip()			
		EndDo
		nValDup:= nValDup / nParcela
		dbSelectArea("SEA")
		dbSetOrder(1)
		dbSeek(xFilial("SEA")+RetVal(cAliasCab,cPrefixCab+"_NUM"))

		While !Eof() .And. SEA->EA_NUM == RetVal(cAliasCab,cPrefixCab+"_NUM") .And. ;
										  RetVal(cAliasCab,cPrefixCab+"_FILIAL") == RetVal("SEA","EA"+"_FILIAL")
			AADD(aDuplicata,{SEA->EA_NUM,SEA->EA_PARCELA,SEA->EA_VENCREA, nValDup})
			dbSelectArea("SEA")
			dbSkip()
		End		
	Else
		dbSelectArea("SEA")
		dbSetOrder(1)
		dbSeek(xFilial("SEA")+RetVal(cAliasCab,cPrefixCab+"_NUM"))
		While !Eof() .And. SEA->EA_NUM ==	RetVal(cAliasCab,cPrefixCab+"_NUM") .And. ;
											RetVal(cAliasCab,cPrefixCab+"_FILIAL") == RetVal("SEA","EA"+"_FILIAL")
			
			AADD(aDuplicata,{SEA->EA_NUM,SEA->EA_PARCELA,SEA->EA_VENCREA,SEA->EA_VALOR})
			dbSelectArea("SEA")
			dbSkip()
		End
	EndIf

nX1Box:=nX2Box
nX2Box:=nX1Box+140+(50*Len(aDuplicata)) //140 por causa da STR0014 ### 50 é o tamanho para cada duplicada ### Len(aDuplicata) é o número de duplicatas

//If Len(aDuplicata) > 0
	//Box Duplicatas
	oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
	oPrint:Say(nLin,55,STR0014,oFont2,100)
	For nXi:=1 To Len(aDuplicata)
		nLin+=50
		oPrint:Say(nLin,155,aDuplicata[nXi][1]+"/"+aDuplicata[nXi][2],oFont,100)
		oPrint:Say(nLin,455,DTOC(aDuplicata[nXi][3]),oFont,100)
		oPrint:Say(nLin,655,Transform(aDuplicata[nXi][4],"@E 9,999,999.99"),oFont,100)
	Next nXi
//EndIf

nLin+=110
nX1Box:=nX2Box
If !EMPTY(SC5->C5_Transp)
	nX2Box+=110
Else
	nX2Box+=100
EndIf
//Box Itens
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
// Verificar a impressão do cabeçalho do item
oPrint:Say(nLin,55,STR0015,oFont2,100) 				// "CODIGO"
oPrint:Say(nLin,400,STR0016,oFont2,100)				// "DESCRICAO"
oPrint:Say(nLin,1240,STR0017,oFont2,100)			// "NCM"
oPrint:Say(nLin,1330,STR0018,oFont2,100)			// "UM"
oPrint:Say(nLin,1415,STR0019,oFont2,100)			// "QTDE"
oPrint:Say(nLin,1720,STR0020,oFont2,100)			// "PRC.UNIT."
oPrint:Say(nLin,2035,STR0021,oFont2,100)			// "PRC.TOTAL"

//Impressão de Impostos
nLin+=40
If nImpImp == 1
	If cPaisLoc == "BRA"
		oPrint:Say(nLin,1415,STR0022,oFont2,100)	// "Aliq.IPI "
		oPrint:Say(nLin,1720,STR0023,oFont2,100)	// "Aliq.ICMS"
		oPrint:Say(nLin,2035,STR0024,oFont2,100)	// "Valor IPI"
	Else
		oPrint:Say(nLin,1415,STR0035,oFont2,100)	// "Aliq. Imposto"
		oPrint:Say(nLin,1720,STR0036,oFont2,100)	// "Valor Imposto"
	EndIf
EndIf

RestArea(aArea)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   RetVal   ³ Autor ³ Edson Maricate      ³ Data ³09.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o conteudo do campo.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetVal(cAlias,cCampo)

Return (cAlias)->(FieldGet(FieldPos(cCampo)))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FImpRel ³ Autor ³ Daniel Matos         ³ Data ³25.05.2008³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Rodapé                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ First                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FImpRod(nLinMsg, aMsg, aImpostos)

Local nCont     := 0
Local nXi       := 0
Local nI        := 0
Local nTotDesp

//Box Rodapé
nX1Box:=nX2Box
nX2Box:=nX1Box+430
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
nLin:=2550 - nLinMsg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime a mensagem na Nota Fiscal ( Saida )          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	Empty(aIss) .or. cPaisLoc <> "BRA"
	oPrint:Say(nLin,055,UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),1,104)),oFont,100)
	nLin+=50
	oPrint:Say(nLin,055,UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),105,104)),oFont,100)
EndIf

If !Empty(aIss)
	
	For nI := 1 to Len(aMsg)
		@ nLin,003 PSAY UPPER(aMsg[nI])			
		oPrint:Say(nLin,055,UPPER(aMsg[nI])	,oFont,100)
		nLin+=50
	Next nI	

	oPrint:Say(nLin,1300,STR0025,oFont2,100)
	If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
		oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"),"@E 999,999,999.99"),oFont,100)
	Else
		oPrint:Say(nLin,1650,Transform(aImpostos[9],"@E 999,999,999.99"),oFont,100)
	EndIf	
EndIf

nLin+=100	
If cPaisLoc == "BRA" .And. Mv_Par05 == 1
	oPrint:Say(nLin,055,STR0026,oFont2,100)
	If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
		oPrint:Say(nLin,400,Transform(RetVal(cAliasCab,cPrefixCab+"_BASEICM"), "@E 999,999,999.99"),oFont,100)
	Else
		oPrint:Say(nLin,400,Transform(aImpostos[1], "@E 999,999,999.99"),oFont,100)
	EndIf
	oPrint:Say(nLin,1300,STR0027,oFont2,100)
	If !Empty(SC5->C5_VALICSN) //optante do simples nacional
		If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
			oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_VALICSN"), "@E 999,999,999.99"),oFont,100)
		Else
			oPrint:Say(nLin,1650,Transform(aImpostos[4], "@E 999,999,999.99"),oFont,100)
		EndIf
	Else
		If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
			oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_VALICM"), "@E 999,999,999.99"),oFont,100)
		Else
			oPrint:Say(nLin,1650,Transform(aImpostos[2], "@E 999,999,999.99"),oFont,100)
		EndIf
	EndIf
	nLin+=50
	oPrint:Say(nLin,055,STR0028,oFont2,100)
	If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
		oPrint:Say(nLin,400,Transform(RetVal(cAliasCab,cPrefixCab+"_BRICMS"), "@E 999,999,999.99"),oFont,100)
	Else
		oPrint:Say(nLin,400,Transform(aImpostos[5], "@E 999,999,999.99"),oFont,100)
	EndIf
	oPrint:Say(nLin,1300,STR0029,oFont2,100)
	If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
		oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_ICMSRET"),"@E 999,999,999.99"),oFont,100)
	Else
		oPrint:Say(nLin,1650,Transform(aImpostos[6],"@E 999,999,999.99"),oFont,100)
	EndIf
	nLin+=50
Else
	nLin+=100
EndIf

oPrint:Say(nLin,055,STR0030,oFont2,100)
If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
	oPrint:Say(nLin,400,Transform(RetVal(cAliasCab,cPrefixCab+"_VALMERC"), "@E 999,999,999.99"),oFont,100)
Else
	oPrint:Say(nLin,400,Transform(aImpostos[8]-aImpostos[7], "@E 999,999,999.99"),oFont,100)
EndIf
oPrint:Say(nLin,1300,STR0040,oFont2,100)
oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_VALDESC"), "@E 999,999,999.99"),oFont,100)		
nLin+=50
oPrint:Say(nLin,055,STR0031,oFont2,100)
oPrint:Say(nLin,400,Transform(RetVal(cAliasCab,cPrefixCab+"_FRETE"), "@E 999,999,999.99"),oFont,100)		
oPrint:Say(nLin,1300,STR0043,oFont2,100)
oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_DESPESA"), "@E 999,999,999.99"),oFont,100)		

If cPaisLoc == "BRA"
	nLin+=50
	If Mv_Par05 == 1
		oPrint:Say(nLin,055,STR0032,oFont2,100)
		If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
			oPrint:Say(nLin,400,Transform(RetVal(cAliasCab,cPrefixCab+"_VALIPI"), "@E 999,999,999.99"),oFont,100)		
		Else
			oPrint:Say(nLin,400,Transform(aImpostos[7], "@E 999,999,999.99"),oFont,100)		
		EndIf
	EndIf	
	oPrint:Say(nLin,1300,STR0025,oFont2,100)
	If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
		oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"), "@E 999,999,999.99"),oFont,100)		
	Else
		nTotDesp  := SC5->(C5_FRETE + C5_DESPESA)
		oPrint:Say(nLin,1650,Transform(aImpostos[9] + nTotDesp, "@E 999,999,999.99"),oFont,100)		
	EndIf
Else
	nLin+=50
	oPrint:Say(nLin,055,STR0039,oFont2,100)
	oPrint:Say(nLin,400,Transform(aImpsDisc[2],"@E 999,999,999.99"),oFont,100)	
	nLin+=50
	oPrint:Say(nLin,055,STR0038,oFont2,100)
	oPrint:Say(nLin,400,Transform(aImpsInc[2],"@E 999,999,999.99"),oFont,100)	
	nLin+=50
	oPrint:Say(nLin,055,STR0025,oFont2,100)
	If MV_PAR11 == 1 .Or. aImpostos[10] == .F.
		oPrint:Say(nLin,400,Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"), "@E 999,999,999.99"),oFont,100)	
	Else
		oPrint:Say(nLin,400,Transform(aImpostos[9], "@E 999,999,999.99"),oFont,100)	
	EndIf
EndIf

nLin+=90
nCol1:=55
nCol2:=120
If !Empty(aNCM)
	If Len(aNCM) > 7 
		FImpCabNCM(cAliasCab, cPrefixCab)
		nX1Box:=nX2Box
		nX2Box:=nX1Box+(100*Round(Len(aNcm)/7+0.5,0))
		oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
	EndIf                                
	oPrint:Say(nLin,055,STR0033,oFont2,100)      
	nLin+=50  
	For nCont := 1 To Len(aNCM) Step 7
		For nXi:= 1 To 7              
			If nCont+(nXi-1) <= Len(aNCM)
				oPrint:Say(nLin,nCol1,aNCM[nCont+(nXi-1)][1]+"-",oFont,100)
				oPrint:Say(nLin,nCol2,Transform(aNCM[nCont+(nXi-1)][2],"@R 9999.99.99"),oFont,100)		
				nCol1+=300
				nCol2+=300        
			EndIf
		Next 
		nLin+=50
		nCol1:=55
		nCol2:=120

	Next
EndIf

//Box Número PDV
nLin+=Iif(Empty(aNCM),120,70)
nX1Box:=nX2Box
nX2Box:=nX1Box+100
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
oPrint:Say(nLin,1600,Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003),oFontTit2,100)
oPrint:Say(nLin,2100,RetVal(cAliasCab,cPrefixCab+"_NUM"),oFont,100)

Return Nil


Static Function FImpCabNCM(cAliasCab, cPrefixCab)

Local cDescCNPJ  := FieldDic("A1_CGC",SD_FTITLE,"SA1")


If Len(aDescCFOP) == 0
	aDescCFOP:=QuebraTexto(FDescCfIt("SC6",xFilial("SC5")+RetVal(cAliasCab,cPrefixCab+"_NUM"),"SC6->C6_FILIAL+SC6->C6_NUM"),85,Space(1))
EndIf

nX1Box := 40   //Posição Horizontal Inicial do Box
nY1Box := 35   //Posição Vertical Inicial do Box
nX2Box := 440  //Posição Horizontal Final do Box
nY2Box := 2350 //Posição Vertical Final do Box 4850
nLin   := 50

oPrint:EndPage()
oPrint:StartPage()

//Box Cabeçalho
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)

//Imprime Logotipo
If Empty(GetMv("MV_LOGPDV"))
	oPrint:SayBitmap(0100,0100,"lgrl"+cEmpAnt+".bmp", 0360, 0260)
Else
	oPrint:SayBitmap(0100,0100,GetMv("MV_LOGPDV"), 0360, 0260)
EndIf

//Imprime Título
oPrint:Say(nLin,1000,Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',"O R Ç A M E N T O","P E D I D O  D E  V E N D A"),oFontTit,100)

//Imprime Empresa
If nImpEmp == 1
	aCadFil := FWFilManut( cFilAnt )
	nLin+=100
	oPrint:Say(nLin,380,PadC(AllTrim(aCadFil[3][1][1]),80),oFontTit2,100)
	nLin+=50
	oPrint:Say(nLin,380,PadC(AllTrim(aCadFil[3][1][3])+" "+AllTrim(aCadFil[3][1][9]),80),oFontTit2,100)
	nLin+=50
	oPrint:Say(nLin,380,PadC(AllTrim(aCadFil[3][1][7])+"/"+AllTrim(aCadFil[3][1][8])+" "+AllTrim("CEP: "+aCadFil[3][1][10]),80),oFontTit2,100)
	nLin+=50
	oPrint:Say(nLin,380,PadC(AllTrim("CNPJ/CPF: "+aCadFil[3][1][4])+" "+AllTrim("INSC.EST.:"+aCadFil[3][1][11]),80),oFontTit2,100)
	nLin+=50
	oPrint:Say(nLin,380,PadC(AllTrim("TEL: "+aCadFil[3][1][5])+" "+AllTrim("FAX:"+aCadFil[3][1][12])+" "+AllTrim("EMAIL:"+POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.)),80),oFontTit2,100)
Else
	nLin+=300
EndIf

nLin+=110
nX1Box+=400
nX2Box+=480

//Box Cabeçalho PDV
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
oPrint:Say(nLin,55,Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003),oFont2,100)
oPrint:Say(nLin,500,RetVal(cAliasCab,cPrefixCab+"_NUM"),oFont,100)
oPrint:Say(nLin,1555,STR0004,oFont2,100)
oPrint:Say(nLin,2000,DTOC(RetVal(cAliasCab,cPrefixCab+"_EMISSAO")),oFont,100)

nLin+=100
oPrint:Say(nLin,55,STR0005,oFont2,100)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime a descrição dos CFOP´s³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
If Len(aDescCFOP) > 0
	oPrint:Say(nLin,500,aDescCFOP[1],oFont,100)
	nLin+=50	
EndIf
If Len(aDescCFOP) > 1
	oPrint:Say(nLin,500,aDescCFOP[2],oFont,100)
EndIf

//oPrint:Say(nLin,500,SF4->F4_DESCRI,oFont,100)
//oPrint:Say(nLin,2000,SF4->F4_CF,oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0006,oFont2,100)
oPrint:Say(nLin,500,SA1->A1_NOME,oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0007,oFont2,100)
oPrint:Say(nLin,500,SA1->A1_END,oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0008,oFont2,100)
oPrint:Say(nLin,500,SA1->A1_MUN,oFont,100)

oPrint:Say(nLin,1555,STR0009,oFont2,100)
oPrint:Say(nLin,2000,Transform(SA1->A1_EST, PesqPict("SA1","A1_EST")),oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0010,oFont2,100)
oPrint:Say(nLin,500,Transform(SA1->A1_CEP, PesqPict("SA1","A1_CEP")),oFont,100)

oPrint:Say(nLin,1555,STR0011,oFont2,100)
oPrint:Say(nLin,2000,Transform(SA1->A1_FONE, PesqPict("SA1","A1_FONE")),oFont,100)

nLin+=50
oPrint:Say(nLin,55,cDescCNPJ+":",oFont2,100)
oPrint:Say(nLin,500,Transform(SmJustDig(SA1->A1_CGC), SmDocPict(SA1->A1_TPCGC)),oFont,100)

If cPaisLoc == "BRA"
	oPrint:Say(nLin,1555,STR0013,oFont2,100)
	oPrint:Say(nLin,2000,Transform(SA1->A1_INSCR, PesqPict("SA1","A1_INSCR")),oFont,100)
EndIf

nLin+=90

Return NIL
