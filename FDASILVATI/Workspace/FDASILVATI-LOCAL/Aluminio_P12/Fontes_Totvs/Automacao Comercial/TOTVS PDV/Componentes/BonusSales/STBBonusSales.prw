#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//--------------------------------------------------------
/*{Protheus.doc} STBBonusSales
Verifica se a bonificacao passada por parametro sera contemplada
@param		cRegraBon		Codigo da regra de bonificacao
@param		cTesBonus		TES para Bonificacao
@param		cCodProd		Codigo do produto
@author  Varejo
@version P11.8
@since   23/07/2012
@return  .T. se a bonificacao se aplica / .F. Se houve falha em algum processo
@obs     
@sample
*/
//--------------------------------------------------------
Function STBBonusSales(cRegraBon,cTesBonus,cCodProd)

Local aArea 		:= GetArea()                                               // Guarda area corrente
Local lContinua		:= .T.                                                     // Verifica se continua o processamento
Local lBonifica 	:= .T.                                                     // Retorno da funcao - Verifica se a regra de bonificao sera aplicada
Local cCliente		:= STDGPBasket( "SL1" , "L1_CLIENTE" )                     // Codigo do cliente na venda
Local cLoja			:= STDGPBasket( "SL1" , "L1_LOJA" )                        // Codigo da loja do cliente na venda
Local cCondPag		:= STDGPBasket( "SL1" , "L1_CONDPG" )                      // Condicao de pagamento da venda
Local cFormPg		:= STDGPBasket( "SL1" , "L1_FORMPG" )                      // Forma de pagamento da venda
Local nQuantTotal	:= 0                                                       // Quantidade total do item
Local nQuantItem    := STDGPBasket( "SL2" , "L2_QUANT", STDPBLength( "SL2" ) ) // Quantidade do item lancado
Local nQuantVerf    := 0                                                       // Quantidade ja existente na venda
Local cGrpClient	:= ""                                                      // Grupo de clientes
Local lAccBonus     := SuperGetMv("MV_TPBONUS",.F.,.T.)                        // Indica se a regra de bonificacao sera acumulada ou nao
Local aUsedRules    := STDBSGetRules( )                                        // Array contendo as regras de bonificacao ja utilizadas na venda
Local nPosRegra     := 0                                                       // Posicao da regra dentro do array de regras utilizadas
Local nTimesUsed    := 0                                                       // Numero de vezes que a regra foi utilizada
Local nLote         := 0                                                       // numero de produtos que devem ser comprados para validar a regra
Local nX			:= 0                                                       // Contador do For

Default cRegraBon	:= ""	// Codigo da regra de bonificacao
Default cTesBonus	:= SuperGetMv("MV_BONUSTS")	// Codigo da regra de bonificacao
Default cCodProd	:= ""	// Codigo do produto que esta sendo registrado.

ParamType 0 Var cRegraBon 	AS Character	Default ""
ParamType 1 Var cTesBonus 	AS Character	Default SuperGetMv("MV_BONUSTS")
ParamType 2 Var cCodProd   	AS Character	Default ""

If Len(aUsedRules) > 0
	nPosRegra := aScan(aUsedRules,{|x| AllTrim(x[1]) == AllTrim(cRegraBon)})
	If nPosRegra > 0
		If !lAccBonus // Caso a bonificacao nao seja cumulativa, verifico se a regra ja foi utilizada.
			lContinua := .F.
		Else
			nTimesUsed := aUsedRules[nPosRegra,2]
		EndIf
	EndIf
EndIf

If lContinua
	//Verifica se a tes eh valida
	If Empty(cTesBonus)
		lContinua := .F.
	Else
		//Trata se parâmetro for numerico
		If ValType(cTesBonus) == "N"
			cTesBonus := AllTrim(cValToChar(cTesBonus))
		ElseIf ValType(cTesBonus) == "C"
			cTesBonus := AllTrim(cTesBonus)
		EndIf
		
		dbSelectArea("SF4")
		dbSetOrder(1)
		If SubStr(cTesBonus,1,3) <= "500" .Or. !DbSeek(xFilial("SF4")+cTesBonus)
			lContinua := .F.	
		EndIf
	EndIf
EndIf

If lContinua
	DbSelectArea("ACQ")
	ACQ->(DbSetOrder(1))
	If ACQ->(DbSeek(xFilial("ACQ")+cRegraBon))
		
		// Verifico se a venda se enquadra nos parametros mais basicos da regra de bonificacao
		If ((AllTrim(ACQ->ACQ_CODCLI) == AllTrim(cCliente) .Or. Empty(ACQ->ACQ_CODCLI) ).And.;
				(AllTrim(ACQ->ACQ_LOJA) == AllTrim(cLoja) .Or. Empty(ACQ->ACQ_LOJA) ) .And.;
				(AllTrim(ACQ->ACQ_CONDPG) == AllTrim(cCondPag) .Or. Empty(ACQ->ACQ_CONDPG) ) .And.;
				(AllTrim(ACQ->ACQ_FORMPG) == AllTrim(cFormPg) .Or. Empty(ACQ->ACQ_FORMPG)))
				
			cGrpClient := ACQ->ACQ_GRPVEN
				
			If !Empty(cGrpClient)
				// Avalio se o Grupo de clientes esta preenchido na regra de bonificacao e se o cliente se enquadra
				If cGrpClient != Posicione("SA1",1,xFilial("ACQ")+cCliente+cLoja,"A1_GRPVEN")
					lBonifica := .F.
				EndIf
			EndIf
						
			If lBonifica
				// Verificacao da data e hora
				lBonifica := STBVldDateBonus()
			EndIf
			
			If lBonifica
				// Verificacao de quantidade	
				
				If !Empty(ACQ->ACQ_LOTE)
					nLote := ACQ->ACQ_LOTE
				EndIf
				
				If ACQ->ACQ_TPRGBN == "1" 
					/* 
					Verifica se todos os itens da regra de bonificacao estao na venda e se atende a regra.			
					*/	
				
					// Caso ACQ_LOTE esteja preenchido no cabecalho, somente ele sera considerado.
					// Caso contrario, sera feita a busca pelo lote de cada item.
					lBonifica := STBItensBonus( cRegraBon, ACQ->ACQ_LOTE, nTimesUsed )
					
				ElseIf ACQ->ACQ_TPRGBN == "2"   
					// Caso haja a necessidade de comprar Somente Um dos produtos bonificadores.			
					nQuantTotal := STDQuantProd(cCodProd)				
					
					If Empty(nLote) // Caso o lote de quantidade do cabecalho nao tenha sido preenchido
						nLote := STDBSGtQtd( cRegraBon, cCodProd )
					EndIf
					
					If nLote > nQuantTotal
						lBonifica := .F.
					ElseIf nQuantTotal > nLote  // Caso a quantidade total do produto seja maior que o numero do lote, verifico se a regra foi contemplada novamente.
					
						/*
							Abaixo, nQuantVerf recebe o resto (caso exista) da regra de bonificacao, mais os itens recem lancados.
							Isso é necessario para reavaliar se a regra sera aplicada.
						*/
						nQuantVerf := ((nQuantTotal - nQuantItem)%nLote)+nQuantItem 
						lBonifica := .F.
						For nX := 1 To nQuantVerf
							If	nX % nLote == 0
								lBonifica := .T.
								Exit
							EndIf					
						Next nX
					EndIf
				EndIf
			EndIf		
		Else
			lBonifica := .F.			
		EndIf
	EndIf
Else
	lBonifica := .F.
EndIf

If lBonifica

	If nPosRegra > 0 // Caso a regra ja tenha sido utilizada na venda, incrementa o contador do numero de vezes que a regra foi aplicada
		aUsedRules[nPosRegra,2] := nTimesUsed+1
	Else
		Aadd(aUsedRules,{cRegraBon,1,cCodProd})
	EndIf
	
	STDBS7Rules( aUsedRules )

EndIf

RestArea(aArea)

Return lBonifica


//--------------------------------------------------------
/*{Protheus.doc} STBVldDateBonus
Avalia se a venda esta dentro da data e hora especificada para contemplar a regra da bonificacao.
@author  Varejo
@version P11.8
@since   21/08/2012
@return  lRet - retorna se Validou a bonificacaoa bonificacao 
@obs     
@sample
*/
//--------------------------------------------------------
Static Function STBVldDateBonus()

Local lRet 		:= .F.						// Retorno
Local cHoraAtual	:= SUBSTR(Time(), 1, 5) // Pego apenas as horas e minutos atuais.

//Caso o tipo de horario seja unico (Regra eh valida da hora inicial do primeiro dia até a hora final do último dia)	
If ACQ->ACQ_TPHORA == "1" 	
	
	// Caso a data atual esteja entre a Data Inicial e a Data Final da Regra de Bonificacao
	If dDataBase > ACQ->ACQ_DATDE .And. (dDataBase < ACQ->ACQ_DATATE .Or. Empty(ACQ->ACQ_DATATE)) 	
		lRet := .T.
	
	//Caso a data atual seja maior que a data inicial e a data final esteja em branco.
	ElseIf dDataBase > ACQ->ACQ_DATDE .AND. Empty(ACQ->ACQ_DATATE) 				
		lRet := .T.
	
	// Caso a Data atual seja igual a Data Inicial da Regra de Bonificacao	
	ElseIf dDataBase == ACQ->ACQ_DATDE 
	
		//Se a hora atual for maior ou igual que a hora inicial da Regra de Bonificacao
		If cHoraAtual >= ACQ->ACQ_HORADE 	
			lRet := .T.
		EndIf
		
	// Caso a Data atual seja igual a Data Final da Regra de Bonificacao
	ElseIf dDataBase == ACQ->ACQ_DATATE 	
	
		//Se a hora atual for menor ou igual que a hora final da Regra de Bonificacao
		If cHoraAtual <= ACQ->ACQ_HORATE 	
			lRet := .T.
		EndIf	
	EndIf

/* 
	Caso o tipo de horario seja recorrente (Regra valida do dia inicial ao final, somente durante os horarios
	que estiverem entre o horario inicial e o horario final).
*/	
ElseIf ACQ->ACQ_TPHORA == "2"
			
	// Caso a data atual seja maior ou igual a data inicial da regra da bonificacao
	If dDataBase >= ACQ->ACQ_DATDE 
											
		// Caso a data atual seja menor ou igual a data final da regra da bonificacao, ou caso a data final esteja vazia
		If dDataBase <= ACQ->ACQ_DATATE .OR. Empty(ACQ->ACQ_DATATE)	
													
			// Caso a hora atual seja maior ou igual que a hora inicial E menor ou igual que a hora final da regra da bonificacao	
			If cHoraAtual >= ACQ->ACQ_HORADE .AND. cHoraAtual <= ACQ->ACQ_HORATE																				
				lRet := .T.
			EndIf				
		EndIf
	EndIf													
EndIf

Return lRet


//--------------------------------------------------------
/*{Protheus.doc} STBItensBonus
Verifica se todos os produtos foram comprados e se a quantidade atende a regra de bonificacao

@param   cRegraBon - Codigo da regra da bonificacao
@param   nLoteCab  - Conteudo do campo lote do cabecalho. Se vier zerado, sera considerado o lote de cada item.
@author  Varejo
@version P11.8
@since   22/08/2012
@return  .T. se atende a bonificacao / .F. Se nao atende a bonificacao
@obs     
@sample
*/
//--------------------------------------------------------
Function STBItensBonus( cRegraBon, nLoteCab, nTimesUsed )

Local aArea		        := GetArea()	// Guarda area
Local lRet 		        := .T.			// Retorno
Local nQuant	        := 0			// Quantidade
Local nLote		        := 0			// Lote
Local lLoteCab	        := .F.			// Lote Cabechalho
Local nX                := 0            // Contador do For
Local lAchou            := .F.          // Verifica se o item foi encontrado

DEFAULT cRegraBon	:= ""
DEFAULT nLoteCab	:= 0

ParamType 0 Var cRegraBon AS Character	Default ""
ParamType 1 Var nLoteCab  AS Numeric	Default 0

If !Empty(nLoteCab) //Se algum valor for passado, somente o nLoteCab sera considerado.
	lLoteCab := .T.
EndIf

DbSelectArea("ACR")
ACR->(DbSetOrder(1))
If ACR->(MsSeek(xFilial("ACR")+cRegraBon))

	// Quando o cabecalho esta preenchido, a quantidade de todos os itens que fazem parte da regra
	// de bonificacao devem ser maior do que o lote do cabecalho.	
	If lLoteCab 
				 
		While !EOF() .AND. ACR->ACR_FILIAL == xFilial("ACR") .AND. ACR->ACR_CODREG == cRegraBon
			
			lAchou := .F.
			
			For nX := 1 To STDPBLength("SL2")
				
				If ACR->ACR_CODPRO == STDGPBasket( "SL2" , "L2_PRODUTO" , nX ) // Verifica se o produto existe na cesta
					lAchou := .T.
					nQuant += STDQuantProd(ACR->ACR_CODPRO)
					Exit
				EndIf
				
			Next nX
			
			If !lAchou
				Exit
			EndIf
			
			ACR->(DbSkip())
		EndDo
		
		If !lAchou	
			lRet := .F.
		EndIf
		
		If lRet .AND. nLoteCab > nQuant
			lRet := .F.
		EndIf
		
	Else
		While !EOF() .AND. ACR->ACR_FILIAL == xFilial("ACR") .AND. ACR->ACR_CODREG == cRegraBon
		
			nQuant := STDQuantProd(ACR->ACR_CODPRO)
			nLote  := ACR->ACR_LOTE
			
			If nTimesUsed > 0
				nLote := nLote * (nTimesUsed+1)
			EndIf
			
			If nLote > nQuant
				lRet := .F.
				Exit
			EndIf
			ACR->(DbSkip())
			
		EndDo 
	EndIf
EndIf

RestArea(aArea)

Return lRet
