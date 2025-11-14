#INCLUDE "smImpressaoPedido.ch"
#Include "Protheus.ch"
#INCLUDE "SDIC.CH"
#include "shell.ch"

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
Function SmHtmlImp(cPedIniAux, cPedFinAux, dDataIni, dDataFim, nImpImpAux, nImpEmpAux, lAutoAux)
Local cHtmlModel  := GetMV("MV_JSONPED")
Local cFile       := CriaTrab(, .F.)
Local cBrowser
Local oHtmlModel
Local cError

Private cPedIni   := cPedIniAux
Private cPedFin   := cPedFinAux
Private nImpImp   := nImpImpAux
Private nImpEmp   := nImpEmpAux

If !File(cHtmlModel)
	MsgAlert("Arquivo de layout do relatório não encontrado! Altere o parâmetro MV_JSONPED")
ElseIf !SmJson2Obj(MemoRead(cHtmlModel), @oHtmlModel, @cError)
	MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro:" + CRLF + cError)
Else
	Processa({|lEnd| FImpRel(@lEnd, dDataIni, dDatafim, oHtmlModel, @cFile)}, STR0001,"Aguarde...") //"Impressao do Pedido de Venda"
	
	If !SmIsHtml() .And. !Empty(cFile)
		cBrowser := oHtmlModel:Get("browser")
		If Empty(cBrowser)
			ShellExecute("open", cFile,"","", SW_SHOWNORMAL)
		Else
			ShellExecute("open", cBrowser, cFile,"", SW_SHOWNORMAL)
		EndIf
	EndIf
EndIf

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
Static Function FImpRel(lEnd, dDataIni, dDataFim, oHtmlModel, cFile)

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
Local aImpostos  := {}
Local oAdvplml   := SmAdvpml():New(oHtmlModel)
Local oFil       := FilialHash():New()
Local lItem      := .T.
Local aScope     := {}
Local nQuant     := 0
Local cError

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
	
	aSize(aScope, 0)
	aAdd(aScope, {"oFil", oFil})
	
	If !oAdvplml:OpenSection("PEDIDO", aScope, @cError)
		MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: " + cError)
		lItem := .F.
		Exit
	EndIf
	
	If !oAdvplml:DoSection("CABECALHO", aScope, @cError)
		MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: " + cError)
		lItem := .F.
		Exit
	EndIf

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
	nQuant     := 0
	aImpostos  := {}

	If !oAdvplml:OpenSection("ITENS",, @cError)
		MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: "+cError)
		lItem := .F.
		Exit
	EndIf	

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

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Início da impressão dos itens                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSize(aScope, 0)
		aAdd(aScope, {"oFil", oFil})
		If MV_PAR09 == 2 .And. !Empty(SB1->B1_SEGUM)
			aAdd(aScope, {"cCodUM", RetVal(cAliasIt,cPrefixIt+"_SEGUM")})
			//aAdd(aScope, {"cUnsVen", RetVal(cAliasIt,cPrefixIt+"_UNSVEN")})
			aAdd(aScope, {"nQuant", RetVal(cAliasIt,cPrefixIt+"_UNSVEN")})

			If SB1->B1_TIPCONV == "M"	                              
				If MV_PAR11 == 1
					aAdd(aScope, {"nPrcUni", RetVal(cAliasIt,cPrefixIt+"_PRCUNI")/SB1->B1_CONV})
				Else
					aAdd(aScope, {"nPrcUni", CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI")/SB1->B1_CONV) })
				EndIf
			Else
				If MV_PAR11 == 1
					aAdd(aScope, {"nPrcUni", RetVal(cAliasIt,cPrefixIt+"_PRCUNI")*SB1->B1_CONV})					
				Else
					aAdd(aScope, {"nPrcUni", CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI")*SB1->B1_CONV)})
				EndIf				
			EndIf                  
			
		Else
			aAdd(aScope, {"cCodUM", RetVal(cAliasIt,cPrefixIt+"_CODUM")})
			aAdd(aScope, {"nQuant", RetVal(cAliasIt,cPrefixIt+"_QUANT")})
			If MV_PAR11 == 1
				aAdd(aScope, {"nPrcUni", RetVal(cAliasIt,cPrefixIt+"_PRCUNI")})
			Else
				aAdd(aScope, {"nPrcUni", CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_PRCUNI"))})
			EndIf				
		EndIf

		aAdd(aScope, {"aDescProd", aDescPro})
		aAdd(aScope, {"cNCM", cCodNCM})

		If MV_PAR11 == 2
			aAdd(aScope, {"nTotal", RetVal(cAliasIt,cPrefixIt+"_TOTAL")})
		Else
			aAdd(aScope, {"nTotal", RetVal(cAliasIt,cPrefixIt+"_TOTAL")})
		EndIf

		If nImpImp == 1
			aAdd(aScope, {"nAliqIPI", RetVal(cAliasIt,cPrefixIt+"_IPI")})
			
			If !Empty(SC5->C5_VALICSN) //optante do simples nacional
				aAdd(aScope, {"nAliqICMS", GetMV("MV_ALICMSN")})
			Else
				aAdd(aScope, {"nAliqICMS", RetVal(cAliasIt,cPrefixIt+"_PICM")})
			EndIf

			If MV_PAR11 == 1
				aAdd(aScope, {"nVaIPI", RetVal(cAliasIt,cPrefixIt+"_VALIPI")})
			Else
				nValIPI:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIPI"))
				aAdd(aScope, {"nVaIPI", nValIPI})

				nValIPI:= CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALIPI"))
				nBaseICMS  += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BASEICM"))
				nValIcm    += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALICM"))
				nBaseIcsn  += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BASICSN"))
				nValIcsn   += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_VALICSN"))				
				nBasIcmRet += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_BRICMS"))
				nValIcmRet += CalcDesc(SC6->C6_DESCALC, RetVal(cAliasIt,cPrefixIt+"_ICMSRET"))
				nTotalIPI  += nValIPI
				nMerc      += nTotal + nValIpi
			EndIf
		EndIf

		nQuant     += SC6->C6_QUANT
		If !oAdvplml:DoSection("ITEM", aScope, @cError)
			MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: " + cError)
			lItem := .F.
			Exit
		EndIf	

		dbSelectArea(cAliasIt)
		dbSkip()
	End
	
	If !lItem
		Exit
	EndIf

	aSize(aScope, 0)
	aAdd(aScope, {"oFil", oFil})
	AADD(aScope, {"nBaseICMS", nBaseICMS}) 
	AADD(aScope, {"nValIcm", nValIcm})
	AADD(aScope, {"nBaseIcsn", nBaseIcsn})
	AADD(aScope, {"nValIcsn", nValIcsn})
	AADD(aScope, {"nBasIcmRet", nBasIcmRet})
	AADD(aScope, {"nValIcmRet", nValIcmRet})
	AADD(aScope, {"nTotalIPI", nTotalIPI})
	AADD(aScope, {"nQuant", nQuant})
	AADD(aScope, {"nMerc", nMerc})

	cMsg := RetVal(cAliasCab, cPrefixCab+"_MENNOTA")

	If !Empty(RetVal(cAliasCab, cPrefixCab+"_MENPAD1"))
		If !Empty(cMsg)
			cMsg += CHR(13)
		EndIf
		cMsg += Formula(RetVal(cAliasCab, cPrefixCab+"_MENPAD1"))
	EndIf
	
	If !Empty(RetVal(cAliasCab, cPrefixCab+"_MENPAD2"))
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

	AADD(aScope, {"aMenNota", aMsg})
	AADD(aScope, {"cMenNota", cMsg})

	cMsg := StrTran(SC5->C5_OBS, CHR(10), CHR(13))
	cMsg := StrTran(SC5->C5_OBS, CHR(13) + CHR(13), CHR(13))
	aMsg := StrTokArr(cMsg, chr(13))

	AADD(aScope, {"aObs", aMsg})
	AADD(aScope, {"cObs", cMsg})

	If !oAdvplml:CloseSection("ITENS", aScope, @cError)
		MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: " + cError)
		lItem := .F.
		Exit
	EndIf

	If !oAdvplml:DoSection("RODAPE", aScope, @cError)
		MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: " + cError)
		lItem := .F.
		Exit
	EndIf

	If !oAdvplml:CloseSection("PEDIDO", aScope, @cError)
		MsgAlert("Arquivo de layout do relatório inválido! Corrija o arquivo. Erro: " + cError)
		lItem := .F.
		Exit
	EndIf

	dbSelectArea(cAliasCab)
	dbSkip()
End

cFile := oAdvplml:GenerateHtml(cFile)
If lItem .And. Empty(cFile)
	MsgAlert("Não foi possível gerar o relatório")
EndIf

Return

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