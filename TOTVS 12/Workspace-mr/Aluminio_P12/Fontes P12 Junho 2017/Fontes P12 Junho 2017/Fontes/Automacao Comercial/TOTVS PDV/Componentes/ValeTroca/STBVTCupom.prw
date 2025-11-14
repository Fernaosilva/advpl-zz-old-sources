#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*{Protheus.doc} STBVTCoupon
Faz a impressao do cupom de vale troca

@author Varejo
@since 18/08/2011
@version 1.0
*/
//-------------------------------------------------------------------
Function STBVTCupom( )
Local aArea       := GetArea()													// Salva a area corrente
Local cCupomTroca := ""															// Codigo do cupom de troca
Local cSerie      := PadR(LjGetStation("SERIE"),TamSX3("L1_SERIE")[1])	// Serie da impressora
Local cSerieCVT   := ""															// Serie codificada que sera impressa no cupom de troca
Local nCount      := 1															// Contador
Local nX          := 0															// Contador
Local aCVTs       := {}															// Array contendo os codigos de barras que serao impressos no Cupom de Vale Troca
Local cNumCupom   := STDGPBasket( "SL1" , "L1_DOC" )							// Número do Cupom Fiscal
Local cL1Num      := STDGPBasket( "SL1" , "L1_NUM" )							// Número do Orçamento
Local cCabecalho  := ""															// Cabeçalho para impressão
Local cRodape     := ""															// Rodapé para impressão
Local nHdlECF     := 0															// Handle para ECF
Local cWhile      := ""															// Variável While 
Local lValTroca   := SuperGetMV( "MV_VLTROCA",,.F. )							// Imprime vale-troca
Local aImpItens   := STIGetCVTs()												// Imprime vale-trocas selecionados


cRodape := CRLF
cRodape += "Orçamento         : "+cL1Num+CRLF
cRodape += "Cliente           : "+STDGPBasket( "SL1" , "L1_CLIENTE" )+"/"+STDGPBasket( "SL1", "L1_LOJA" )+CRLF 
cRodape += "Nome do Cliente   : "+Posicione("SA1",1,xFilial("SA1")+STDGPBasket( "SL1" , "L1_CLIENTE" )+STDGPBasket( "SL1", "L1_LOJA" ),"SA1->A1_NOME")+CRLF
cRodape += "Vendedor          : "+STDGPBasket( "SL1", "L1_VEND" )+CRLF
cRodape += "Nome do Vendedor  : "+Posicione("SA3",1,xFilial("SA3")+STDGPBasket( "SL1", "L1_VEND" ),"A3_NOME")+CRLF

While nCount <= Len(cSerie)
	
	If IsDigit(SubStr(cSerie,nCount,1))
		cSerieCVT += "0"+SubStr(cSerie,nCount,1)
	ElseIf Empty(SubStr(cSerie,nCount,1))
		cSerieCVT += "99"
	Else
		cSerieCVT += AllTrim(Str(ASC(SubStr(cSerie,nCount,1))))
	EndIf
	
	nCount++
End

cCupomTroca := AllTrim(cNumCupom)+cSerieCVT

DbSelectArea("SL2")
SL2->(DbSetOrder())

If DbSeek(xFilial("SL2")+cL1Num)
	While xFilial('SL1')+cL1Num == xFilial('SL2')+SL2->L2_NUM
		
		//MV_VLTROCA = .F.: Aparece a opção via F2 para selecionar itens para impressão
		//MV_VLTROCA = .T.: Não há seleção de vale-troca (opção via F2 desabilitado),
		//                  mas são impressos vale-troca em todos os itens
		If !lValTroca .AND. aScan(aImpItens,SL2->L2_ITEM) == 0
			SL2->(DbSkip())
			Loop
		EndIf
		
		For nX := 1 To SL2->L2_QUANT
			cCabecalho := "     C U P O M  D E  T R O C A"+CRLF+CRLF
			cCabecalho += "Item   : "+SL2->L2_ITEM+CRLF
			cCabecalho += "Código : "+SL2->L2_PRODUTO+CRLF
			cCabecalho += "Produto: "+SL2->L2_DESCRI+CRLF
			Aadd(aCVTs,{cCabecalho,cCupomTroca+SL2->L2_ITEM})
		Next nX
		SL2->(DbSkip())
		
	End
EndIf

For nX := 1 To Len( aCVTs )
	STFFireEvent(	ProcName(0)										,;		// Nome do processo
					"STPrntBarCode"									,;		// Nome do evento
					{aCVTs[nX,1]									,;		// 01 - Cabecalho
					Replicate("0",6)+aCVTs[nX,2] 				    ,; 		// 02 - Codigo de barras
					cRodape					     					,;		// 03 - Rodape
					1												})		// 04 - Numero de vias
             
Next nX

RestArea( aArea )

Return


