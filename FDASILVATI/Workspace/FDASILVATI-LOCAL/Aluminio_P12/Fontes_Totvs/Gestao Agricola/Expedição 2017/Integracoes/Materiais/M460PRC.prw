#include 'protheus.ch'
#include 'parmtype.ch'

/*
	If	!lTotZero
		aadd(aPvlNfs,{; 
		    C9_PEDIDO,;
			C9_ITEM,;
			C9_SEQUEN,;
			C9_QTDLIB,;
			nPrcVen,;
			C9_PRODUTO,;
			If(lQuery,F4ISS=="S",SF4->F4_ISS=="S"),;
			If(lQuery,C9RECNO,SC9->(RecNo())),;
			If(lQuery,C5RECNO,SC5->(RecNo())),;
			If(lQuery,C6RECNO,SC6->(RecNo())),;
			If(lQuery,E4RECNO,SE4->(RecNo())),;
			If(lQuery,B1RECNO,SB1->(RecNo())),;
			If(lQuery,B2RECNO,SB2->(RecNo())),;
			If(lQuery,F4RECNO,SF4->(RecNo())),;
			If(lQuery,B2_LOCAL,SB2->B2_LOCAL),;
			If(cTabela<>"DAK",0,If(lQuery,DAKRECNO,DAK->(RecNo()))),;
			C9_QTDLIB2})
	Endif

	IF lEhTroca		// Verifica se é contrato de troca
		// -- Vars Utilizada durante a emissao da nf. de Trocas, no MATA461, na Função MaPvPrcIt() ,
		// -- Para conversão da Moeda pela Taxa negociada do Trocas
		Private lOGNFTRC 	:= .t.
		Private nTRCTotMER	:= 	0
		Private nOgTxTroca	:=  nVrMoedNeg
		Private nTRCTotDoc	:=  A410ARRED( nTotDocOM * nOgTxTroca, 'D2_TOTAL' )
		Private cDocUltIt	:=  aPvlNfs[len(aPvlnfs), 1 ] + aPvlNfs[len(aPvlnfs), 2 ]  //Identifica o ultimo item que compoe a NF ( SC9->C9_PEDIDO,SC9->C9_ITEM )
		// --------------------------------------------------------------------------------------
	EndIF

	nTotDocOM += a410Arred( SC9->C9_PRCVEN * SC9->C9_QTDLIB,"C6_VALOR")


*/

User function M460PRC()

	Local nPrcVen	:= PARAMIXB[1]
	Local nPrUnit	:= PARAMIXB[2]
	Local aVar	 	:= {}
	Local x1        := 0
	Local aLPvlNfs  := PARAMIXB[3]
	Local lUltimo   := .F.
	Local lAdd      := .T.
	Local Dolly     := {}

	Private nTam       := len(aLPvlNfs)
	Private nTamI1     := len(aLPvlNfs[1])    
	Private nOgTxTroca := 0
	Private nTotDocOM  := 0

	If !(IsInCallStack("AGRA900"))
	   Private lOGNFTRC := (SuperGetMV("MV_AGRUBS"))
	EndIf 

    nTotDocOM += a410Arred( SC9->C9_PRCVEN   *  SC9->C9_QTDLIB    ,"C6_VALOR")
    
    For x1 := 1 to nTamI1
        If ValType(aLPvlNfs[1, x1]) = 'A' .AND. Len(aLPvlNfs[1, x1]) = 3 
           lAdd := !(aLPvlNfs[1, x1, 1] == "nTRCTotMER")
        EndIf
    Next x1 

    If lAdd  
		//Adiciono um novo elemento no ponteiro do Array que deve guardar
		//a somatória do valor das mercadorias como a variável nTRCTotMER (agra900)
		aAdd( aLPvlNfs[1], {"nTRCTotMER", 0, 0} )
		nTamI1 := nTamI1 + 1
	EndIF
		
	//---- Agroindustria
	// Para Levar para o padrão devo  Copiar o IF Inteiro e ajustar na altura o m460prc, para averiguar se é do trocas
	If FindFunction("OGXUtlOrig") 		//Encontra a função
		If OGXUtlOrig()					// Retorna se tem integração com Agro/originação modulo 67
			If (FindFunction("fOGTxBart1"))	//Encontra a função
				aVar 	 := fOGTxBart1(PARAMIXB[1], PARAMIXB[2], aLPvlNfs )   // preço de venda e  preço unitario
				nPrcVen  := aVar[1]
				nPrUnit  := aVar[2]
				aLPvlNfs := aVar[3]
				lUltimo  := aVar[4]
			EndIf
		EndIf
	EndIf
	//------
			
	If lUltimo
		//Como o Array aLPvlNfs[]1] foi descaracterizado para guardar o total das mercadorias,
		//este elemento é eliminado voltando ao tamanho original
		Dolly := aClone(aLPvlNfs[1])
		aLPvlNfs[1] := {}
		x1 := 0
		For x1 := 1 to nTamI1 - 1
		   aAdd(aLPvlNfs[1], Dolly[x1])
		Next x1
	EndIf

Return( aVar )


/** {Protheus.doc} OGX
Rotina para Calculo da Conversão utilizando a
Taxa de moeda especifica do Acordo de Trocas

@param:		-   Preço de Venda
-	Preço Unitario
@Retorno: 	-	Array com 2 posicoes
-	Array[1]	-> Preço de    Venda Convertido pela Txa do Acordo Trocas
-	Array[2]	-> Preço 	Unitario Convertido pela Txa do Acordo Trocas
@author: 	-	Equipe AgroIndustria
@since: 	-	10/08/2016
@Uso: 		-	SIGAARM - Originação de Grãos
*/
Function fOGTxBart1(pPrcVenda, pPrcUnit, pPvlNfs)
    
    Local nMenorVrUn	:= 0
	Local nPrcVenda	 := pPrcVenda
	Local nPrcUnit	 := pPrcUnit

	Local nC6Qtdven	 := SC6->C6_QTDVEN
	Local nC6VALOR	 := SC6->C6_VALOR
	Local nTotItem   := A410ARRED(xMoeda(nC6VALOR,SC5->C5_MOEDA,1,ddatabase,8) ,'D2_TOTAL')
	Local cDocUltIt	 :=  pPvlNfs[nTam, 1 ] + pPvlNfs[nTam, 2 ]  //Identifica o ultimo item que compoe a NF ( SC9->C9_PEDIDO,SC9->C9_ITEM )
	Local lUltimo    := .F.
	Local nTRCTotMER := pPvlNfs[1, nTamI1, 2 ]	
	Local nTRCTotDoc := pPvlNfs[1, nTamI1, 3 ]

 	If FindFunction("OGX225MOE") .AND. (SuperGetMV("MV_AGRUBS"))
		nOgTxTroca := OGX225MOE()
		nTotItem   := A410ARRED(nC6Valor * nOgTxTroca, 'D2_TOTAL')
	EndIf

    nTRCTotDoc +=  A410ARRED( nTotDocOM * nOgTxTroca, 'D2_TOTAL' )
    pPvlNfs[1, nTamI1, 3 ]	:= nTRCTotDoc

	//----Variavel Private Agra900 -----

	If Type("lOGNFTRC") == "L" .and.  lOGNFTRC == .t. // Indica que é um processo do Trocas
	 
	/*	IF ! Type("nTRCTotMER") == "N"    // tem q vir do AGRA900
			_SetNamedPrvt( "nTRCTotMER" 	, 0 										, "MAPVLNFS" )   	// Total das Mercadorias Pela NF
			_SetNamedPrvt( "nOgTxTroca" 	, 61									, "MAPVLNFS" )   		// Txa Utilizada no Acordo de Trocas
			_SetNamedPrvt( "nTrcTotDoc"		, A410ARRED( 1834.25 * nOgTxTroca, 'D2_TOTAL' )	, "MAPVLNFS" )	// total das Mercadorias Pelo PV
			_SetNamedPrvt(  "cDocUltIt"		, '01488105' 								, "MAPVLNFS" )   	// identifica o Ultimo item Do Docto SC6->(C6_PEDIDO + C6_ITEM)
		EndIF
*/		

		nPrcVenda	:=  a410arred(nTotItem / nC6Qtdven, 'D2_PRCVEN')

		nPrcVenda 	:=  fOGChkBar1(nPrcVenda , nOgTxTroca,.F. )

		nTotItem   	:= A410ARRED( nPrcVenda * SC9->C9_QTDLIB, 'D2_TOTAL') 	//Total Calc. do Item
		
		nTotDocOM += a410Arred( SC9->C9_PRCVEN   *  SC9->C9_QTDLIB    ,"C6_VALOR")

		IF SC6->(C6_NUM + C6_ITEM ) == cDocUltIt // É o Ultimo item do Faturamento da Troca					
			lUltimo    := .T.
			IF ! ( nTRCTotMER +  nTotItem ) = nTrcTotDoc	// Indica que o Total da NF. em Moeda 1, NAO Bate com o 
															// Total de Moeda 1 encontrado pelo total dos itens que compoe a NF x pela taxa do trocas
															// Ex total Doc (Baseando em um PV) = 256,24 * Taxa Troca = 66,436 = (256,24 * 66,436 = 17023,56)
															// Tenho que ter o total da NF. exatamente Igual para garantir a Taxa do Trocas 
				//Ajustando o Arredondamento
				nMenorVrUn := 1/VAL('1'+STRZERO(0,TamSx3('C6_PRCVEN')[2]))	// Menor unidade a Adicionar no Vr. Unitario
				IF ( nTRCTotMER +  nTotItem ) > nTrcTotDoc    				// Indica que o Total Calc. na NF. está maior entao tenho q diminuir o Vr. unitario
					nMenorVrUN *= (-1 ) 	//Tenho q Subtrair
				EndIF
				nCalc := ( nTRCTotMER +  nTotItem ) - nTrcTotDoc
				
				While (nCalc  != 0)//( nTRCTotMER +  nTotItem ) = nTrcTotDoc	
					/*If ABS(nCalc) > 0.1
					   nMenorVrUN := 0.1
					
					ElseIf ABS(nCalc) > 0.01
					   nMenorVrUN := 0.01
					
					ElseIf ABS(nCalc) > 0.001
					   nMenorVrUN := 0.001
					
					ElseIf ABS(nCalc) > 0.0001
					   nMenorVrUN := 0.0001
					
					Else*/
					If ABS(nCalc) > 0.00001
					   nMenorVrUN := 0.00001
					
					ElseIf ABS(nCalc) > 0.000001
					   nMenorVrUN := 0.000001
					EndIf
					
					IF nCalc > 0
						nMenorVrUN *= (-1 )
					Else
						nMenorVrUN *= ( 1 )
					EndIF			
					
					nPrcVenda += nMenorVrUN
					nTotItem  := A410ARRED( nPrcVenda * SC9->C9_QTDLIB, 'D2_TOTAL') 	
					
					nCalc := ( nTRCTotMER +  nTotItem ) - nTrcTotDoc
				EndDO

				nPrcVenda 	:=  fOGChkBar1(nPrcVenda , nOgTxTroca,.T. )

			EndIF
			
		ELSE
			nTRCTotMER   += nTotItem
			pPvlNfs[1, nTamI1, 2] := nTRCTotMER 
		EndIF
		nPrcUnit := nPrcVenda
	Else // Mesmo não sendo de troca tenho q converter pois estou utilizando o PE, para o padrao devo tirar fora
		nPrcVen	:= xMoeda(nPrcVen,SC5->C5_MOEDA,1,dDataBase,8)
        nPrUnit	:= xMoeda(nPrUnit,SC5->C5_MOEDA,1,dDataBase,8)
	EndIF

	
return ( {nPrcvenda, nPrcunit, pPvlNfs, lUltimo  } )



/** {Protheus.doc} OGX
Função Auxiliar para Averiguar que o vr. de venda/unitario
encontrado na conversão; Se dividido pela taxa de conversão 
resulte no valor unitario do PV;

@param:		-   nPrcVenda	-	Preço de Venda
-	nOgTxTroca	-	Txa de Conversão
-   lUltimItem	-	Indica se é o ultimo Item do docto fiscal
@Retorno: 	-	Preço de Venda
@author: 	-	Equipe AgroIndustria
@since: 	-	10/08/2016
@Uso: 		-	SIGAARM - Originação de Grãos
*/
Function fOGChkBar1(nPrcVenda , nOgTxTroca, lUltimItem )
	Local nMenorVrUn	:= 0
	Local nTotitem		:= 0
	Local nPrcVndAux	:= 0
	Local nValor        := 0

	nMenorVrUn := 1/VAL('1'+STRZERO(0,TamSx3('C6_PRCVEN')[2]))			// Menor unidade a Adicionar no Vr. Unitario

	IF ! a410arred(nPrcVenda / nOgTxTroca, 'C6_PRCVEN') = SC9->C9_PRCVEN .and. ! lUltimItem 	// Indica que o Vr. Unitario encontrado convertido para
		// a Moeda do PV não está correspondente ao do PV
		//Garanto q o Vr. unitario encontrato , qdo convertido para MOEDA do PV
		// Fique igual ao do PV
		IF a410arred(nPrcVenda / nOgTxTroca, 'C6_PRCVEN') > SC9->C9_PRCVEN  // Indica que o Vr. Unitario na Moeda do PV esta <  que o Vr. que está no PV
			nMenorVrUN *= (-1 ) 	//Tenho q Subtrair
		EndIF

		nValor := A410ARRED( nPrcVenda / nOgTxTroca, 'C6_PRCVEN') 
		While ! nValor  = SC9->C9_PRCVEN
			/*If (SC9->C9_PRCVEN - nValor ) > 0.001
			   nMenorVrUN := 0.001
			ElseIf (SC9->C9_PRCVEN - nValor) > 0.0001
			   nMenorVrUN := 0.0001
			Else*/If (SC9->C9_PRCVEN - nValor) > 0.00001
			   nMenorVrUN := 0.00001
			ElseIf (SC9->C9_PRCVEN - nValor) > 0.000001
			   nMenorVrUN := 0.000001
			EndIf

			nPrcVenda += nMenorVrUN
			nValor := A410ARRED( nPrcVenda / nOgTxTroca, 'C6_PRCVEN')
		EndDO

		IF nMenorVrUn > 0
			nMenorVrUN *= (-1 )
		Else
			nMenorVrUN *= ( 1 )
		EndIF

		nTotItem   	:= A410ARRED( nPrcVenda * SC9->C9_QTDLIB, 'D2_TOTAL') 	//Total Calc. do Item

		nPrcVndAux := nPrcVenda
		While (.t.)
			IF A410ARRED( nPrcVndAux * SC9->C9_QTDLIB, 'D2_TOTAL') == nTotItem .and.;
			A410ARRED( nPrcVndAux / nOgTxTroca, 'C6_PRCVEN') == SC9->C9_PRCVEN
				nPrcVenda := nPrcVndAux
				nPrcVndAux += nMenorVrUN
			Else
				Exit
			EndIF
		EndDO
	ElseIF lUltimItem // Quando é o Ultimo 
		nTotItem   	:= A410ARRED( nPrcVenda * SC9->C9_QTDLIB, 'D2_TOTAL') 	//Total Calc. do Item

		nPrcVndAux := nPrcVenda
		While (.t.)
			nPrcVndAux += nMenorVrUN
			IF A410ARRED( nPrcVndAux * SC9->C9_QTDLIB, 'D2_TOTAL') == nTotItem
				Exit
			Else
				nPrcVenda := nPrcVndAux
			EndIF
		EndDO
	EndIF

Return( nPrcVenda )		


