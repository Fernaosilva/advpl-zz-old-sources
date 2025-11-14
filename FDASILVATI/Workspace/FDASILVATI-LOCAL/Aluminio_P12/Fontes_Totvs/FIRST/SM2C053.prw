#INCLUDE "SM2C053.ch"
#Include "Protheus.ch"
#INCLUDE "SDIC.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2C053  ³ Autor ³ Wilson Jorge Tedokon   ³ Data ³22.09.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄnpuÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de COMPRA Gráfico                       ³±±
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
Function SM2C053(cPedIniAux,cPedFinAux,dDataIni,dDataFim,nImpEmpAux)

Private cPedIni   := cPedIniAux
Private cPedFin   := cPedFinAux
Private nImpImp   := 1
Private nImpEmp   := nImpEmpAux
Private nX1Box    := 0 //Posição Horizontal Inicial do Box
Private nY1Box    := 0 //Posição Vertical Inicial do Box
Private nX2Box    := 0 //Posição Horizontal Final do Box
Private nY2Box    := 0 //Posição Vertical Final do Box
Private nLin      := 0
Private oFont     := TFont():New("Courier New",,10,,.F.,,,,,.F.)
Private oFont2    := TFont():New("Courier New",,10,,.T.,,,,,.F.)
Private oFontTit  := TFont():New("Arial",,12,,.T.,,,,,.T.)
Private oFontTit2 := TFont():New("Courier New",,10,,.T.,,,,,.F.)
Private oPrint
Private	nTotalMerc:= 0
Private	nTotDesc  := 0
Private	nTotDesp  := 0  
Private	nTotFrete := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta configurações gráficas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:= TMSPrinter():New( "Emissão do Pedido de COMPRA" )
oPrint:SetPortrait() //Seta como retrato

If	oPrint:Setup()

	Processa({|lEnd| FImpRel(@lEnd,dDataIni,dDatafim)},STR0001,"Aguarde...") //"Impressao do Pedido de COMPRA"

	oPrint:Preview()
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FImpRel ³ Autor ³ Daniel Matos         ³ Data ³25.05.2008³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de COMPRA                               ³±±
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
Local nPuloRoda     := 2160 //Determina o salto da página qdo os itens forem impresso no espaço do rodapé
Local nPuloPag      := 2560 //Determina o salto da página qdo os itens ultrapassar o tamanho da página
Local nItens        := 0    //Número de Itens (produtos) impressos
Local nItensQuebra  := 0    //Números de quebras dos produtos
Local nNCM          := 1
Local nLinbak       := 0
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
Local aImpostos  := {}
Local aObs       := {}
Local nPos       := 0
Local nTipo   := GetMv("MV_RELPEDC")

Private cCodNCM       := " "
Private aNCM          := {}
Private aIss		:= {}
Private aRefNCM		:= {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","Y","Z"}
Private cAliasCab	:= "SC7"
Private cAliasIt	:= "SC8"
Private cPrefixCab	:= "C7"
Private cPrefixIt	:= "C8"
Private nPagina    := 0
Private nTotPag    := 0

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
While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_NUMPED") <= mv_par02 .And. RetVal(cAliasCab,cPrefixCab+"_FILIAL") == xFilial(cAliasCab)
	
	IncRegua()
	If SC7->C7_EMISSAO < dDataIni .Or. SC7->C7_EMISSAO > dDataFim
		(cAliasCab)->( DbSkip() )
		Loop
	EndIf	
	aNCM := {}
	aIss := {}
	aImpsInc := {0,0}
	aImpsDisc:= {0,0}
	SA1->(dbSeek(xFilial("SA1")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no primeiro item da Pedido de COMPRA        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAliasIt)->(dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_NUMPED")))
	
	SF4->(dbSeek(xFilial("SF4")+RetVal(cAliasIt,cPrefixIt+"_TES")))

	nLin:=0	
	nItens:=0
	nItensQuebra:=0
	aDescCFOP:={}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impime Cabeçalho do Pedido de COMPRA                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPagina := 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens do Pedido COMPRA         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea(cAliasIt)
	dbSetOrder(1)
	dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_NUMPED"))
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
	aImpostos  := {}
	
	nLinbak := nLin
	
	nTotPag := TotalPag(cAliasCab, cPrefixCab, cAliasIt, cPrefixIt)
	
	nLin   := nLinbak

	FImpCab(cAliasCab, cPrefixCab)
	
	While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_NUMPED") == RetVal(cAliasIt,cPrefixIt+"_NUMPED") .And. ;
		RetVal(cAliasCab,cPrefixCab+"_FILIAL") == RetVal(cAliasIt,cPrefixIt+"_FILIAL")
		If cPaisLoc == "BRA"
			aAdd(aIss,RetVal(cAliasIt,cPrefixIt+"_ALIQISS"))
		EndIf
					
		SB1->(dbSeek(xFilial("SB1")+RetVal(cAliasIt,cPrefixIt+"_CODPROD")))
		
		If nTipo > 3
			aDescPro := QuebraTexto(SC8->C8_DESCRI + " NCM = " + SB1->B1_NCM, 30, Space(1))
		Else
			aDescPro := QuebraTexto(SC8->C8_DESCRI, 30, Space(1))
		EndIf
		
		nLin+=70
		nItens++
		
		If nLin > nPuloPag .Or. nLin==nPuloPag
								
			//BoxItens		
			nX1Box:=nX2Box
			nX2Box:=nX1Box+(70*nItens)+(50*nItensQuebra) //70 é o espaço qdo é impresso outro item ### 50 é o espaço quando é impresso a quebra do item
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box,nX2Box,nY2Box) //Linha Vertical Diretita
						
			If nLin < 2400
				oPrint:Line(nlin+90,nY1Box,nX2Box,nY2Box) //Linha para inutilização do espaço em branco
			EndIf
			
			//Box Próxima Pág.
			nX1Box:=nX2Box
			nX2Box:=nX1Box+100
			oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
			
			nLin+=90
			oPrint:Say(nLin,970,Alltrim(STR0034),oFontTit2,100)  // "Pedido Continua na Proxima Pagina"
			
			nPagina += 1
			FImpCab(cAliasCab, cPrefixCab)
			nLin+=70
			
			nItens:=1
			nItensQuebra:=0
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Início da impressão dos itens                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		//oPrint:Say(nLin,55,RetVal(cAliasIt,cPrefixIt+"_CODPROD"),oFont,100)
		oPrint:Say(nLin,100,RetVal(cAliasIt,cPrefixIt+"_ITEM"),oFont,100)
		oPrint:Say(nLin,200,aDescPro[1],oFont,100)
		//oPrint:Say(nLin,1240,cCodNCM,oFont,100)        
		
		oPrint:Say(nLin,900,RetVal(cAliasIt,cPrefixIt+"_CODUM"),oFont,100)
		oPrint:Say(nLin,935,Transform(RetVal(cAliasIt,cPrefixIt+"_QUANT"),"@E 99,999,999.99"),oFont,100)
		nValUnit:= RetVal(cAliasIt,cPrefixIt+"_PRCUNI")
		oPrint:Say(nLin,1260,Transform(nValUnit, "@E 999,999.99999"),oFont,100) // Preco Unitario
				
		nTotal:= RetVal(cAliasIt,cPrefixIt+"_TOTAL")
		oPrint:Say(nLin,1505,Transform(nTotal,"@E 999,999,999.99"),oFont,100)// Total da mercadoria
		oPrint:Say(nLin,1840,DTOC(RetVal(cAliasIt,cPrefixIt+"_DATPRF")),oFont,100)
		oPrint:Say(nLin,2200,RetVal(cAliasIt,cPrefixIt+"_NUMSC"),oFont,100)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializacao da Observacao do Pedido.                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SC8->C8_OBS)
			If Empty(aObs)
				aAdd(aObs, "Item "+SC8->C8_ITEM+": "+alltrim(SC8->C8_OBS)+". ")
			Else        
				nPos := Len(aObs)
				If Len(aObs[nPos]+"Item "+SC8->C8_ITEM+": "+alltrim(SC8->C8_OBS)+". ") > 828
					aAdd(aObs, "Item "+SC8->C8_ITEM+": "+alltrim(SC8->C8_OBS)+". ")
				Else
					aObs[nPos] += "Item "+SC8->C8_ITEM+": "+alltrim(SC8->C8_OBS)+". "
				EndIf
			EndIf
		EndIf		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime primeira quebra da descrição do produto      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If Len(aDescPro) > 1
			For nI := 2 to Len(aDescPro)
				nLin+=50
				nItensQuebra++
				oPrint:Say(nLin,200,aDescPro[nI],oFont,100)
			Next nI
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressão de impostos nos itens                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		If cPaisLoc == "BRA"
		   	nTotalMerc += RetVal(cAliasIt,cPrefixIt+"_TOTAL")
		   	nTotDesc   += RetVal(cAliasIt,cPrefixIt+"_VALDESC")
			nTotDesp   += RetVal(cAliasIt,cPrefixIt+"_DESPESA")
			nTotFrete  += RetVal(cAliasIt,cPrefixIt+"_FRETE")
			nValIPI	 := RetVal(cAliasIt,cPrefixIt+"_VALIPI")
			nBaseICMS  += RetVal(cAliasIt,cPrefixIt+"_BASEICM")
			nValIcm    += RetVal(cAliasIt,cPrefixIt+"_VALICM")
			nValIcmRet +=	RetVal(cAliasIt,cPrefixIt+"_ICMSRET")
			nBaseIcsn  += RetVal(cAliasIt,cPrefixIt+"_BASICSN")
			nValIcsn   += RetVal(cAliasIt,cPrefixIt+"_VALICSN")				
			nTotalIPI  += nValIPI
			nMerc      += nTotal + nValIpi 
		EndIf
		dbSelectArea(cAliasIt)
		dbSkip()
	End
	
	nMerc  += nTotFrete + nTotDesp - nTotDesc
	
	AADD(aImpostos, nBaseICMS) 
	AADD(aImpostos, nValIcm) 
	AADD(aImpostos, nBaseIcsn)
	AADD(aImpostos, nValIcsn)
	AADD(aImpostos, nBasIcmRet)
	AADD(aImpostos, nValIcmRet)
	AADD(aImpostos, nTotalIPI)
	AADD(aImpostos, nMerc)
	
   If nLin > nPuloRoda .And. nLin <= nPuloPag
		//BoxItens
		nX1Box:=nX2Box			
		nX2Box:=3050
		oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
		oPrint:Line(nX1Box,nY2Box,nX2Box,nY2Box) //Linha Vertical Diretita
		
		If nLin < 2400
			oPrint:Line(nlin+90,nY1Box,nX2Box,nY2Box) //Linha para inutilização do espaço em branco
		EndIf
			
		//Box Próxima Pág.
		nlin+=90
		nX2Box:=3050
		nX1Box:=nX2Box
		nX2Box:=nX1Box+100
		oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
		//oPrint:Say(/*nLin*/3070,003,PadL(STR0034,90),oFontTit2,100)  // "Pedido Continua na Proxima Pagina"
		oPrint:Say(3070,970,Alltrim(STR0034),oFontTit2,100)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impime Cabeçalho do Pedido de COMPRA                  ³		
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
		nPagina += 1
		FImpCab(cAliasCab, cPrefixCab)
		
		//BoxItens nova pág.
		nX2Box:=2620
		//nX2Box:=2420
		oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
		oPrint:Line(nX1Box,nY2Box,nX2Box,nY2Box) //Linha Vertical Diretita
		
	Else
		//BoxItens
		nX1Box:=nX2Box
		nX2Box:=2620
		oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
		oPrint:Line(nX1Box,nY2Box,nX2Box,nY2Box) //Linha Vertical Diretita
		
	EndIf	
	//EndIf	

	cMsg := RetVal(cAliasCab,cPrefixCab+"_MENNOTA")
	
	//Tratamento para mensagens com múltiplas linhas
	//força que cada linha tenha 104 caracteres para que
	//A função quebratexto trate-as corretamente
	cMsg := StrTran(cMsg, CHR(10), CHR(13))
	cMsg := StrTran(cMsg, CHR(13) + CHR(13), CHR(13))
	aMsg := StrTokArr(cMsg, chr(13))
	cMsg := Join(aMsg, "", {|cTpt| cTpt + Space(IIF(Len(cTpt) % 104 > 0, 104 - Len(cTpt) % 104, 1)) })
	//Quebra o texto em um array com as linhas a imprimir
	aMsg := QuebraTexto(cMsg, 104, Space(1))
	
	If Len(aObs) > 0
		aObs := QuebraTexto(aObs[1], 104, Space(1))
	EndIf
	
	nLinMsg := 50 * Len(aMsg)
	nLinMsg += 50 * Len(aObs)	

	If (nLin + nLinMsg) > nPuloRoda .Or. (nLin + nLinMsg) >= nPuloPag
			//BoxItens
			nX1Box:=nX2Box			
			nX2Box:=2850
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box,nX2Box,nY2Box) //Linha Vertical Diretita
			
			If nLin < 2400
				oPrint:Line(nlin+90,nY1Box,nX2Box,nY2Box) //Linha para inutilização do espaço em branco
			EndIf
			
			//Box Próxima Pág.
			nlin+=90
			//nX2Box:=28650
			nX2Box:=2850
			nX1Box:=nX2Box
			nX2Box:=nX1Box+100
			oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
			//oPrint:Say(/*nLin*/2870,003,PadL(STR0034,90),oFontTit2,100) // "Pedido Continua na Proxima Pagina"
			oPrint:Say(/*nLin*/2870,970,Alltrim(STR0034),oFontTit2,100) // "Pedido Continua na Proxima Pagina"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impime Cabeçalho do Pedido de COMPRA                  ³		
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
			nPagina += 1
			FImpCab(cAliasCab, cPrefixCab)
			
			//BoxItens nova pág.
			nX2Box:=2620
			oPrint:Line(nX1Box,nY1Box,nX2Box,nY1Box) //Linha Vertical Esquerda
			oPrint:Line(nX1Box,nY2Box,nX2Box,nY2Box) //Linha Vertical Diretita
	EndIf
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impime Rodapé do Pedido de COMPRA                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	FImpRod(nLinMsg, aMsg, aObs, aImpostos)
			
	dbSelectArea(cAliasCab)
	dbSkip()
End

Return



Static Function FImpCab(cAliasCab, cPrefixCab)
Local aArea      := GetArea()
Local cDescCNPJ  := FieldDic("A1_CGC",SD_FTITLE,"SA1")
Local cPagina    := ""

If !Empty(nPagina)
	cPagina    := AllTrim(Str(nPagina))
EndIf

If !Empty(nTotPag)
 	cPagina += "/" + AllTrim(Str(nTotPag))
EndIf

If Len(aDescCFOP) == 0
	aDescCFOP:=QuebraTexto(FDescCfIt("SC8",xFilial("SC7")+RetVal(cAliasCab,cPrefixCab+"_NUMPED"),"SC8->C8_FILIAL+SC8->C8_NUMPED"),85,Space(1))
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
If Empty(GetMv("MV_LOGPDC"))
	oPrint:SayBitmap(0100,0100,GetLogoFst(), 0360, 0260)
Else
	oPrint:SayBitmap(0100,0100,GetMv("MV_LOGPDC"), 0360, 0260)
EndIf

//Imprime Título
oPrint:Say(nLin,970,"P E D I D O  D E  C O M P R A",oFontTit,100)


If !Empty(cPagina)
	oPrint:Say(nLin,2000,"Página : " + cPagina,oFontTit2,100)
EndIf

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

nLin+=100
nX1Box+=400  
If !EMPTY(SC7->C7_Transp)
	nX2Box+=610
Else
	nX2Box+=580
EndIf
//Box Cabeçalho PDV
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
oPrint:Say(nLin,55,STR0003,oFont2,100)
oPrint:Say(nLin,500,RetVal(cAliasCab,cPrefixCab+"_NUMPED"),oFont,100)
oPrint:Say(nLin,1690,STR0004,oFont2,100)
oPrint:Say(nLin,1935,DTOC(RetVal(cAliasCab,cPrefixCab+"_EMISSAO")),oFont,100)

nLin+=100
oPrint:Say(nLin,55,STR0006,oFont2,100)
oPrint:Say(nLin,350,SubStr(Posicione("SA1",1,SC7->C7_PESSOA,"A1_NOME"),1,60),oFont,100) 

oPrint:Say(nLin,1690,"Contato:",oFont2,100)
oPrint:Say(nLin,1935,SC7->C7_CONTATO,oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0007,oFont2,100)
oPrint:Say(nLin,350,SA1->A1_END,oFont,100)
oPrint:Say(nLin,1690,STR0096,oFont2,100)
oPrint:Say(nLin,1800,SubStr(Posicione("SA1",1,SC7->C7_PESSOA,"A1_EMAIL"),1,50),oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0042,oFont2,100)
oPrint:Say(nLin,350,SA1->A1_BAIRRO,oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0008,oFont2,100)
oPrint:Say(nLin,350,SA1->A1_MUN,oFont,100)

oPrint:Say(nLin,1690,STR0009,oFont2,100)
oPrint:Say(nLin,1935,Transform(SA1->A1_EST, PesqPict("SA1","A1_EST")),oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0010,oFont2,100)
oPrint:Say(nLin,350,Transform(SA1->A1_CEP, PesqPict("SA1","A1_CEP")),oFont,100)

oPrint:Say(nLin,1690,STR0011,oFont2,100)
oPrint:Say(nLin,1935,Transform(SA1->A1_FONE, PesqPict("SA1","A1_FONE")),oFont,100)

nLin+=50
oPrint:Say(nLin,55,cDescCNPJ+":",oFont2,100)
oPrint:Say(nLin,350,Transform(SA1->A1_CGC,PesqPict("SA1","A1_CGC")),oFont,100)

If cPaisLoc == "BRA"
	oPrint:Say(nLin,1690,STR0013,oFont2,100)
	oPrint:Say(nLin,1935,Transform(SA1->A1_INSCR, PesqPict("SA1","A1_INSCR")),oFont,100)
EndIf
nLin+=50
If !EMPTY(SC7->C7_Transp)
	nLin+=50
	oPrint:Say(nLin,55,STR0044,oFont2,100)
	oPrint:Say(nLin,400,SubStr(Posicione("SA1",1,SC7->C7_TRANSP,"A1_NOME"),1,60),oFont,60)
	nLin+=50
	oPrint:Say(nLin,55,"Telefone:",oFont2,100)
	oPrint:Say(nLin,350,SubStr(Posicione("SA1",1,SC7->C7_TRANSP,"A1_FONE"),1,60),oFont,60)
	oPrint:Say(nLin,1690,"Contato:",oFont2,100)
	oPrint:Say(nLin,1935,SubStr(Posicione("SA1",1,SC7->C7_TRANSP,"A1_CONTATO"),1,60),oFont,60)
	nLin+=80
EndIf
oPrint:Say(nLin,55,"Cond Pagto:",oFont2,100)
oPrint:Say(nLin,350,SC7->C7_COND + " - " + Posicione("SE6",1,SC7->C7_COND,"E6_DESCRI"),oFont,60)
oPrint:Say(nLin,1690,"Tipo de Frete:",oFont2,100)
oPrint:Say(nLin,2010,Iif(SC7->C7_TPFRETE == "1","CIF",Iif(SC7->C7_TPFRETE == "2","FOB","")),oFont,100)

If EMPTY(SC7->C7_Transp)
	nLin+=150
EndIf

nLin+=80
nX2Box+=60
//Box Itens
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
// Verificar a impressão do cabeçalho do item
//oPrint:Say(nLin,55,STR0015,oFont2,100) 				// "CODIGO"
oPrint:Say(nLin,55,"Item",oFont2,100) 		 	       // "Item"
oPrint:Say(nLin,200,STR0016,oFont2,100)				// "DESCRICAO"
oPrint:Say(nLin,900,STR0018,oFont2,100)				// "UM"
oPrint:Say(nLin,1130,STR0019,oFont2,100)				// "QTDE"
oPrint:Say(nLin,1325,STR0020,oFont2,100)				// "PRC.UNIT."
oPrint:Say(nLin,1570,STR0021,oFont2,100)				// "PRC.TOTAL"
oPrint:Say(nLin,1855,"Entrega",oFont2,100)
oPrint:Say(nLin,2045,"Sol. Compra",oFont2,100)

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
Static Function FImpRod(nLinMsg, aMsg, aObs, aImpostos)
Local nI         := 0
Local cNomeEnt   := ""								
Local cEnderEnt  := ""   
Local cBairroEnt := ""
Local cCidEnt    := ""
Local cEstadoEnt := ""
Local cFoneEnt   := ""
Local cContatoEnt := ""
Local cCEPEnt    := ""
Local cNomeCob   := ""								
Local cEnderCob  := ""
Local cBairroCob := ""
Local cCidCob    := ""
Local cEstadoCob := ""
Local cFoneCob   := ""
Local cCEPCob    := ""
Local lSolid     := IIF(Empty(aImpostos[6]),.F.,.T.)

If (nLin + nLinMsg + 90) < 2400
	oPrint:Line(nlin+90,nY1Box,2550-nLinMsg-90,nY2Box) //Linha para inutilização do espaço em branco
EndIf

//Box Rodapé
nX1Box:=nX2Box
nX2Box:=nX1Box+630
oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
nLin:=2550 - nLinMsg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime a mensagem na Nota Fiscal ( Saida )          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nI := 1 to Len(aObs)
	@ nLin,003 PSAY UPPER(aObs[nI])			
	oPrint:Say(nLin,055,UPPER(aObs[nI])	,oFont,100)
	nLin+=50
Next nI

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

	//oPrint:Say(nLin,1300,STR0025,oFont2,100)
	//oPrint:Say(nLin,1650,Transform(aImpostos[8],"@E 999,999,999.99"),oFont,100)
EndIf
	
// Verifica se a Filial de Entrega e diferente da Filial que Solicitou o Pedido
If !Empty(SC7->C7_ENTREG) 
	nLin+=30
	DbSelectArea("SA2")
	DbSetOrder(1)
	If DbSeek(xFilial("SA2")+SC7->C7_ENTREG+"2"+SC7->C7_SEQUEN)
		cNomeEnt   := AllTrim(A2_CONTATO)								
		cEnderEnt  := AllTrim(A2_END)
		cBairroEnt := AllTrim(A2_BAIRRO)
		cCidEnt    := AllTrim(A2_MUN)
		cEstadoEnt := AllTrim(A2_EST)
		cCEPEnt    := AllTrim(A2_CEP)
		cFoneEnt   := AllTrim(A2_FONE)
		cContatoEnt := AllTrim(A2_CONTATO)
		DbSelectArea("SA1")
		DbSetOrder(1)
		
		If DBSeek( xFilial("SA1")+SC7->C7_ENTREG )
			cNomeEnt   := AllTrim(A1_NOME)
		EndIf	
	EndIf

	nLin+=50
	oPrint:Say(nLin,055,"Local de Entrega : ",oFont2,100)
	oPrint:Say(nLin,450,cNomeEnt + " - Tel: " + cFoneEnt + " - Contato: " + cContatoEnt,oFont,100)

	nLin+=50
	oPrint:Say(nLin,450,cEnderEnt + " - " + cBairroEnt + " - " + cCidEnt + " - " + cEstadoEnt + " - CEP: " + cCEPEnt,oFont,100)
	oPrint:Line(nLin+50,0035,nLin+50,2350)
Else	
	nLin+=50
EndIf

If !Empty(SC7->C7_COBRAN)
	DbSelectArea("SA2")
	DbSetOrder(1)
	If DbSeek(xFilial("SA2")+SC7->C7_COBRAN+"1")
		cNomeCob   := AllTrim(A2_CONTATO)								
		cEnderCob  := AllTrim(A2_END)
		cBairroCob := AllTrim(A2_BAIRRO)
		cCidCob    := AllTrim(A2_MUN)
		cEstadoCob := AllTrim(A2_EST)
		cCEPCob    := AllTrim(A2_CEP)
		cFoneCob   := AllTrim(A2_FONE)
		DbSelectArea("SA1")
		DbSetOrder(1)
		
		If DBSeek( xFilial("SA1")+SC7->C7_COBRAN ) 
			cNomeCob   := AllTrim(A1_NOME)
		EndIf	
	EndIf

	nLin+=70
	oPrint:Say(nLin,055,"Local de Cobrança: ",oFont2,100)
	oPrint:Say(nLin,450,cNomeCob + " - Tel: " + cFoneCob,oFont,100)

	nLin+=50
	oPrint:Say(nLin,450,cEnderCob + " - " + cBairroCob + " - " + cCidCob + " - " + cEstadoCob + " - CEP: " + cCEPCob,oFont,100)

	oPrint:Line(nLin+50,0035,nLin+50,2350)
Else	
	nLin+=50
EndIf

nLin+=50	
oPrint:Say(nLin,055,STR0027,oFont2,100)
If !Empty(SC7->C7_VALICSN) //optante do simples nacional
	oPrint:Say(nLin,400,Transform(RetVal(cAliasCab,cPrefixCab+"_VALICSN"), "@E 999,999,999.99"),oFont,100)
Else
	oPrint:Say(nLin,400,Transform(RetVal(cAliasCab,cPrefixCab+"_VALICM"), "@E 999,999,999.99"),oFont,100)
EndIf
oPrint:Say(nLin,1300,STR0032,oFont2,100)
oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_VALIPI"), "@E 999,999,999.99"),oFont,100)		

nLin+=50
oPrint:Say(nLin,055,STR0030,oFont2,100)
oPrint:Say(nLin,400,Transform(nTotalMerc, "@E 999,999,999.99"),oFont,100)
oPrint:Say(nLin,1300,STR0040,oFont2,100)
oPrint:Say(nLin,1650,Transform(nTotDesc, "@E 999,999,999.99"),oFont,100)		
nLin+=50
oPrint:Say(nLin,055,STR0031,oFont2,100)
oPrint:Say(nLin,400,Transform(nTotFrete, "@E 999,999,999.99"),oFont,100)		
oPrint:Say(nLin,1300,STR0043,oFont2,100)
oPrint:Say(nLin,1650,Transform(nTotDesp, "@E 999,999,999.99"),oFont,100)	
nLin+=50
oPrint:Say(nLin,1300,STR0025,oFont2,100)
oPrint:Say(nLin,1650,Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"), "@E 999,999,999.99"),oFont,100)
If lSolid
	oPrint:Say(nLin,055,STR0095,oFont2,100)
	oPrint:Say(nLin,400,Transform(aImpostos[6], "@E 999,999,999.99"),oFont,100)
	nLin+=50
EndIf

nLin+=80
nCol1:=55
nCol2:=120

oPrint:Line(nLin+20,0055,nLin+20,0800)

If lSolid
	nlin-=50
EndIf

//nLin+=Iif(Empty(aNCM),120,70)
//nX1Box:=nX2Box
//nX2Box:=nX1Box+100
//oPrint:Box(nX1Box,nY1Box,nX2Box,nY2Box)
oPrint:Say(nLin,1300,STR0041,oFontTit2,100)
oPrint:Say(nLin,1815,RetVal(cAliasCab,cPrefixCab+"_NUMPED"),oFont,100)
nLin+=Iif(lSolid,80,30)
oPrint:Say(nLin,0300,"Aprovado Por:"	,oFont)

Return Nil

Static Function TotalPag(cAliasCab, cPrefixCab, cAliasIt, cPrefixIt)
Local nRet       := 1
Local nPuloRoda  := 2160 //Determina o salto da página qdo os itens forem impresso no espaço do rodapé
Local nPuloPag   := 2560 //Determina o salto da página qdo os itens ultrapassar o tamanho da páginaLocal nItens     := 0
Local nItensQuebra := 0
Local nLinMsg    := 0
Local cMsg       := ""
Local aObs       := {}
Local aArea      := GetArea()
Local nTipo   := GetMv("MV_RELPEDC")

nLin:=1000 //Criado para considerar o cabeçalho na contagem de páginas

While !Eof() .And. RetVal(cAliasCab,cPrefixCab+"_NUMPED") == RetVal(cAliasIt,cPrefixIt+"_NUMPED") .And. ;
	RetVal(cAliasCab,cPrefixCab+"_FILIAL") == RetVal(cAliasIt,cPrefixIt+"_FILIAL")

	SB1->(dbSeek(xFilial("SB1")+RetVal(cAliasIt,cPrefixIt+"_CODPROD")))
	
	If nTipo > 3
		aDescPro := QuebraTexto(SC8->C8_DESCRI + " NCM = " + SB1->B1_NCM, 30, Space(1))
	Else
		aDescPro := QuebraTexto(SC8->C8_DESCRI, 30, Space(1))
	EndIf
	
	nLin+=70
	
	If nLin > nPuloPag .Or. nLin==nPuloPag
		nItensQuebra:=0
		nRet++
	EndIf
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime primeira quebra da descrição do produto      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
	If Len(aDescPro) > 1
		nLin += 50 * (Len(aDescPro) - 1)
		nItensQuebra++
	EndIf

	If !Empty(SC8->C8_OBS)
		If Empty(aObs)
			aAdd(aObs, "Item "+SC8->C8_ITEM+": "+alltrim(SC8->C8_OBS)+". ")
		Else        
			nPos := Len(aObs)
			If Len(aObs[nPos]+"Item "+SC8->C8_ITEM+": "+alltrim(SC8->C8_OBS)+". ") > 828
				aAdd(aObs, "Item "+SC8->C8_ITEM+": "+alltrim(SC8->C8_OBS)+". ")
			Else
				aObs[nPos] += "Item "+SC8->C8_ITEM+": "+alltrim(SC8->C8_OBS)+". "
			EndIf
		EndIf
	EndIf		
	
	If Len(aObs) > 0
		aObs := QuebraTexto(aObs[1], 104, Space(1))
	EndIf
	
	cMsg := RetVal(cAliasCab,cPrefixCab+"_MENNOTA")
	
	//Tratamento para mensagens com múltiplas linhas
	//força que cada linha tenha 104 caracteres para que
	//A função quebratexto trate-as corretamente
	cMsg := StrTran(cMsg, CHR(10), CHR(13))
	cMsg := StrTran(cMsg, CHR(13) + CHR(13), CHR(13))
	aMsg := StrTokArr(cMsg, chr(13))
	cMsg := Join(aMsg, "", {|cTpt| cTpt + Space(IIF(Len(cTpt) % 104 > 0, 104 - Len(cTpt) % 104, 1)) })
	//Quebra o texto em um array com as linhas a imprimir
	aMsg := QuebraTexto(cMsg, 104, Space(1))
	
	nLinMsg := 50 * (Len(aMsg) + Len(aObs))
	
	If (nLin + nLinMsg) > nPuloRoda .Or. (nLin + nLinMsg) >= nPuloPag
						//Box Próxima Pág.
			nlin:=1000
							
			nRet++
	EndIf
				
	dbSkip()
End

RestArea( aArea )
Return nRet