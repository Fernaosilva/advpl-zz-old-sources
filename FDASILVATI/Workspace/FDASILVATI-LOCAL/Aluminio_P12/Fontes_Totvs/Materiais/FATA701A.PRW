#INCLUDE "LOJA701A.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSMGADD.CH"
#INCLUDE "TCBROWSE.CH"

Static aMoeda
Static lFreteAlt := .F.								//Indica que ocorreu alteracao no valor do frete, despesa ou seguro.
Static lCenVenda := SuperGetMv("MV_LJCNVDA",,.F.)
Static nDescAnt										//Bkp do valor de desconto Global

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDProd  ºAutor  ³ Vendas Clientes    º Data ³  01/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o produto inserido no aCols                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpL1: Indica se a chamada foi a partir de um X3_VALID     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpL1: Valida se o produto informado e valido              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDProd( lValid, lBonus )

Local aArea	  		:= GetArea()															// Armazena area atual (alias, order e recno)
Local lRet			:= .T.																	// Retorno da funcao
Local nItem 		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_ITEM"})][2]	// Posicao da coluna Item
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]// Posicao da codigo do produto
Local nPosDescri	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESCRI"})][2]	// Posicao da Descricao do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]	// Posicao da Quantidade
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]	// Posicao do Valor unitario do item
Local nPosUM		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_UM"})][2]		// Posicao da Unidade de Medida
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESC"})][2]	// Posicao do percentual de desconto
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]// Posicao do valor de desconto
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_RESERVA"})			// Posicao do codigo da reserva
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCAL"})			// Posicao do local (armazem)
Local nPosValePre	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALEPRE"})			// Posicao do codigo do Vale Presente
Local nMoedaPrv     := 1																	// Armazena a moeda usada no Prc. Venda
Local lEstNeg 		:= (SuperGetMV("MV_ESTNEG",,"S") == "S")								// Indica se permite vender com estoque negativo
Local lTrcMoeda     := SuperGetMV("MV_TRCMOED",,.T.)										// Indica se permite escolha de moeda
Local cLocal 		:= ""																	// Armazena o local padrao
Local cProduto 		:= Space(TamSx3("LR_PRODUTO")[1])										// Armazena cod. do produto
Local lVAssConc	 	:= FTVDVassConc()															// Indica se o cliente utiliza a Vda Assistida Concomitante
Local lFTVD7036		:= ExistBlock("FTVD7036")													// Ponto de entrada antes da impressao concomitante
Local lTFTVD7036		:= ExistTemplate( "FTVD7036" )											// Ponto de entrada antes da impressao concomitante
Local lRetPE		:= .T.																	// Retorno do ponto de entrada
Local lValEst		:= .F.																	// Retorno da funcao FTVDVerEst (Verifica se o item tem etoque)
Local lFTVD7041		:= ExistBlock("FTVD7041")													// Verifica a existencia do P.E.
Local cValePre		:= Space(15)															// Variavel para auxiliar na captura de codigo de vale presente
Local xLocal		:= ""																	// Variavel auxiliar ao P.E. FTVD7041 que permite personalizar o almoxarifado de saida do produto
Local nBkpVlruni   	:= 0      	 	  				 				 	   					// Backup do campo Valor Unitario do Produto no aCols
Local nBkpQuant     := 0	   	  					 		 		 						// Backup do campo Quantidade o Item no aCols
Local nBkpDesc      := 0	  		   			   					  						// Backup do campo Desconto do produto no aCols
Local nBkpValDesc   := 0	 											 					// Backup do campo Valor de Desconto  no aCols
Local cBkpDescri	:= Space( TamSx3("LR_DESCRI")[1] )										// Backup do campo Descricao do Produto no aCols
Local cBkpUm   		:= ""	 											 					// Backup do campo Unidade de Medida do Produto no aCols
Local cBkpProd		:= ""	 											 					// Backup do campo Produto no aCols
Local lPcMult       := .F.																	// Verifica se o produto digitado na consulta existe.
Local nPrecoTab		:= 0
Local nRet			:= 0
Local cRetorno		:= "" 
Local lDescCab      := .F.																	// Indica se houve desconto no total pela regra de desconto cenario de venda 

Default lValid		:= .T.																	// Indica se a chamada foi a partir de um X3_VALID
Default lBonus      := .F.                                                                  // Indica se a Bonus
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso a Consulta Multimida estaja ativada nao vai usar ³
//³essa funcao.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If HasTemplate("DRO")
	If T_DroSendPCM() 
		lPcMult :=  ExistCPO("SB1",M->LR_PRODUTO,1)
		Return (lPcMult)
	EndIf
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUS_V") .AND. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
If !(FindFunction("SIGACUSA_V") .AND. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
If !(FindFunction("SIGACUSB_V") .AND. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe reserva para o produto. Se existir nao  	 ³
//³ deixar fazer altaracao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aColsDet) >= n .AND. !Empty(aColsDet[n][nPosDtReserva]) .AND. !isBlind()
	Aviso( STR0001, STR0002, {STR0003} ) //"Aviso"###"Já existe uma reserva para esse produto, não é possível ser alterado."###"Ok"
	lRet := .F.
	
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Confirma a existencia do codigo digitado ja efetuando busca	 ³
	//³ pelo codigo de barras										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If "LR_PRODUTO" $ ReadVar()
		cProduto := &(ReadVar())
	Else
		cProduto := aCols[n][nPosProd]
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche com 1 caso a quantidade seja zero³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCols[n][nPosQuant] == 0
		aCols[n][nPosQuant] := 1
	Endif

	lRet := FTVDSB1SLK( @cProduto, @aCols[n][nPosQuant] ) //Faz a pesquisa do codigo de produto digitado
	
	If lRet
		lRet := FTVDxeValPre (@nPrecoTab, cProduto, M->LQ_CLIENTE, M->LQ_LOJA )
	EndIf
    // Nesses estados nao e permitido preco zerado.
	If lRet .AND. LjAnalisaLeg(2)[1]    
		//Verifica se tem Tab. de preco
		  if nPrecoTab == 0
			If !isBlind()     
				LjMsgLeg(LjAnalisaLeg(2))
				Help( " ", 1, "NOPRECO" )
			Else
				Conout(STR0073 +cProduto) //"ATENCAO -->> PRODUTO SEM PRECO:  "					
			EndIf
						
			lRet := .F.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Deleta o item porque o produto nao tem preco. Na concomitancia ³
			//³ nao eh permitido produto sem preco                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVAssConc
				aCols[n][nPosProd]   := Space(TamSX3("LR_PRODUTO")[1])
				aCols[n][nPosDescri] := Space(TamSX3("LR_DESCRI")[1])
				aCols[n][nPosQuant]  := 1
			Endif
		EndIf
	EndIf 

	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o produto for diferente do informado, 'reseta' a linha    ³
		//³ do aCols. Apenas quando nao for concomitancia                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lVAssConc
			If "LR_PRODUTO" $ ReadVar() .AND. gdFieldGet("LR_PRODUTO") <> &(ReadVar())
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se for alterar um produto que ja existe no aCols faz o Backup , ³
				//³ pois se no caso desse produto nao for valido reestaurar o aCols ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    If !Empty(gdFieldGet("LR_PRODUTO"))
		 	   		nBkpQuant		:=	aCols[n][nPosQuant] 	
			   		nBkpVlruni		:=	aCols[n][nPosVlUnit]	
			  		cBkpDescri 		:=	aCols[n][nPosDescri]		
			  		nBkpDesc 		:=	aCols[n][nPosDesc]		
			  		nBkpValDesc		:=	aCols[n][nPosValDesc]
					cBkpUm	  		:=	aCols[n][nPosUM]
					cBkpProd   		:=	aCols[n][nPosProd]
			  	EndIf
				aCols[n][nPosQuant] 	:= IIf(aCols[n][nPosQuant] == 0,1,aCols[n][nPosQuant])
				aCols[n][nPosVlUnit]	:= nPrecoTab
				aCols[n][nPosDesc]		:= 0
				aCols[n][nPosValDesc]	:= 0

		    	If lTrcMoeda .AND. !lCenVenda
				   nMoedaPrv := Max(&("SB0->B0_MOEDA" + FTVDDefTab()),1)
				   aCols[n][nPosVlUnit]	:= Round(xMoeda(&("SB0->B0_PRV" + FTVDDefTab()),nMoedaPrv,nMoedaCor,dDataBase,nDecimais+1,,nTxMoeda),nDecimais)
				EndIf   			
			Endif
		Endif	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o codigo do produto no aCols                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[n][nPosProd] := cProduto

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se permite vender com estoque negativo. Se a venda  ³
		//³ assistida estiver concomitante, nao deixara registrar o item ³
		//³ sem estoque.										         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lEstNeg
			If Len(aColsDet) >= n .And. !Empty(aColsDet[n][nPosDtLocal])
				cLocal := aColsDet[n][nPosDtLocal]
			Else
				cLocal := RetFldProd(SB1->B1_COD, "B1_LOCPAD")
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chamada do Ponto de Entrada para personalizacao do almoxarifado da venda ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFTVD7041
				xLocal := Execblock( "FTVD7041", .F., .F., { cLocal, aColsDet } )
				If ValType(xLocal) == "C" .AND. !Empty(xlocal)
					cLocal := xLocal
					If IsBlind() .AND. !Empty(xLocal)        
						Conout("<<<<LJ7PROD CRIASB2[" + Alltrim(aCols[n][nPosProd]) + Alltrim(xLocal) + "]")
						criaSB2(aCols[n][nPosProd], xLocal)
					Endif						
				Endif
			Endif

			lValEst := FTVDVerEst( aCols[n][nPosProd], cLocal, aCols[n][nPosQuant], .T. )
		    If !lValEst .AND. SuperGetMV("MV_LJVACC", ,.F.)
		    	lRet := .F.
		    EndIf
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acerta as colunas da aCols                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			If Empty( cProduto )
				cProduto := IIf(lValid, &(ReadVar()), M->LR_PRODUTO)
			EndIf
			aCols[n][nPosProd]   := cProduto
			aCols[n][nPosDescri] := SB1->B1_DESC
			aCols[n][nPosUM]     := SB1->B1_UM
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta a quantidade sempre para valor default "1". 			 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aCols[n][nPosQuant] == 0
			   aCols[n][nPosQuant] :=  1
			EndIf   

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³E necessario preencher a variavel de memoria para armazenar  ³
			//³o codigo do produto e nao o codigo de barras quando utilizado|
			//|leitor de codigo de barras.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M->LR_PRODUTO := cProduto

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o valor do item e verifica se ha desconto proveniente³
			//³das regras de desconto.                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			lRet := FTVDRegDesc(	cProduto			, lVAssConc	, @aCols	, @aHeader	,;
								aCols[n][nPosQuant]	, lBonus	, @lDescCab) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula o valor do item 									 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .AND. !lCenVenda
				lRet := FTVDVlItem( Nil, Nil, Nil, lDescCab) 
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de entrada antes da impressao concomitante do item     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFTVD7036 .AND. lRet
				lRetPE := ExecBlock( "FTVD7036", .F., .F. )
				If ValType( lRetPE ) == "L"
					lRet := lRetPE
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se nao aceitar a digitacao do produto, desconsidera o valor  ³
				//³ que foi informano na aCols                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lRet
					aCols[n][nPosQuant]  := 0
					aCols[n][nPosVlUnit] := 0
					aCols[n][nPosDescri] := Space( TamSx3("LR_DESCRI")[1] )
				EndIf
			EndIf
			If lTFTVD7036 .AND. lRet
				lRetPE := ExecTemplate( "FTVD7036", .F., .F.,{ M->LQ_NUM, M->LQ_DOC, M->LQ_SERIE, aCols[n][nItem],;
															  cProduto	, aCols[n][nPosQuant] } )

				If ValType( lRetPE ) == "L"
					lRet := lRetPE 
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se nao aceitar a digitacao do produto, desconsidera o valor  ³
				//³ que foi informano na aCols                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lRet
					aCols[n][nPosQuant] 	:= 0
					aCols[n][nPosVlUnit]	:= 0
					aCols[n][nPosDescri]	:= Space( TamSx3("LR_DESCRI")[1] )
				EndIf
			EndIf  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Captura o codigo do vale presente, quando aplicavel			 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nPosValePre > 0 .AND. lRet
				If SB1->( FieldPos("B1_VALEPRE") > 0 .AND. B1_VALEPRE == "1" )
					cValePre := aColsDet[n][nPosValePre]
					lRet := FTVDGetVlPre( M->LR_PRODUTO, @cValePre, nPosValePre )			                                    
				       
					If lRet
						aColsDet[n][nPosValePre] := cValePre
					EndIf
				Else
					aColsDet[n][nPosValePre] := ""
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se a alteração for no LR_PRODUTO e o produto nao for valido , desconsidera o valor  ³
			//³ que foi informado no aCols e volta os campos com os dados do produto que era antes  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( !lRet ) .AND. ( "LR_PRODUTO" $ ReadVar() )
				aCols[n][nPosVlUnit]	:=	nBkpVlruni 	
				aCols[n][nPosQuant]		:=	nBkpQuant	
	 		   	aCols[n][nPosDescri]	:=	cBkpDescri	
	 		   	aCols[n][nPosDesc]		:=  nBkpDesc
				aCols[n][nPosValDesc]	:=  nBkpValDesc
				aCols[n][nPosUM]		:=  cBkpUm		
				aCols[n][nPosProd]    	:=  cBkpProd
            EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Venda assistida Concomitante. Faz a impressao do item no ECF ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVAssConc .AND. lRet
    			FTVDImpItCC( n )
    		ElseIf FindFunction("FTVDHOMTEF") .AND. FTVDMSSM0(SM0->M0_CGC)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Nao concomitante abre o cupom fiscal                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nRet := IFStatus( nHdlECF, '5', @cRetorno )  
				If LjAnalisaLeg(42)[1]
					If !FTVDCxAberto(.T.,xNumCaixa())
						nRet := 1
					Else
						nRet := IFAbreCup(nHdlECF ,Nil ,Nil ,Nil ,.F. )
					EndIf
				
				Else
					nRet := IFAbreCup(nHdlECF,Nil ,Nil, Nil ,.F.)
				EndIf
    		Endif   	
		Endif
    EndIf
Endif
                                                             
RestArea(aArea)		// Restaura area anterior

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjVlItem  ºAutor  ³ Vendas Clientes    º Data ³  04/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula o Valor do Item                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³ ExpN1:  Indica qual campo chamou esta funcao               º±±
±±º          ³ 0 - Chamado a partir de um fonte							  º±±
±±º          ³ 1 - Foi chamada a partir do X3_VALID do campo LR_QUANT     º±±
±±º          ³ 2 - Foi chamada a partir do X3_VALID do campo LR_VRUNIT	  º±±
±±º          ³ 3 - Foi chamada a partir do X3_VALID do campo LR_DESC      º±±
±±º          ³ 4 - Foi chamada a partir do X3_VALID do campo LR_VALDESC   º±±
±±º          ³ 5 - Chamado a partir de um Gatilho                         º±±
±±º          ³ ExpL2:  Indica se houve desconto pela regra de desconto    º±±
±±º          ³ ExpL4:  Indica se houve desconto pela reg. desc. no total  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVlItem( nField , lRegrDesc, lBonus, lDescCab )

Local aArea			:= GetArea()																		// Armazena area atual (alias, order e recno)
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]			// Posicao da codigo do produto
Local nPosDescri	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESCRI"})][2]			// Posicao da codigo do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]				// Posicao da Quantidade
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]				// Posicao do Valor unitario do item
Local nPosVlItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]			// Posicao do Valor do item
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESC"})][2]				// Posicao do percentual de desconto
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]			// Posicao do valor de desconto
Local nPosPrcTab	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PRCTAB"})						// Posicao do Preco de Tabela
Local nPosDtDProp	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESCPRO"})						// Posicao do Desconto proporcional
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_RESERVA"})						// Posicao do codigo da reserva
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCAL"})						// Posicao do local (armazem)
Local nPosLoteCtl	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOTECTL"})						// Posicao do lote do produto
Local nPosSubLote	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_NLOTE"})						// Posicao do sublote do produto
Local nTamB8_NUMLOTE:= TamSx3("B8_NUMLOTE")[1]															// Tamanho do campo B8_NUMLOTE
Local nTamB8_LOTECTL:= TamSx3("B8_LOTECTL")[1]															// Tamanho do campo B8_LOTECTL
Local nVlUnit 		:= 0																				// Valor unitario do produto (conf. tabela)
Local nQuant 		:= 0																				// Quantidade do produto
Local nAuxTotal		:= 0																				// Auxiliar para calculo do subtotal e total
Local nVlrDesc		:= 0																				// Auxiliar para calculo do valor do desconto
Local nVlrPDesc		:= 0																				// Auxiliar para calculo do valor do percentual do desconto
Local nValUnitAnt   := 0                                												// Valor Unitario atual                      
Local nDescPer      := FTVDGetProfile("DESCPER")															// Percentual de Desconto do Caixa Atual
Local nDescVal      := FTVDGetProfile("DESCVAL")          												// Valor de desconto do Caixa Atual
Local lEstNeg 		:= ( SuperGetMV("MV_ESTNEG",,"S") == "S" )											// Indica se permite vender com estoque negativo
Local lTrcMoeda     := SuperGetMV("MV_TRCMOED",,.T.)													// Indica se permite escolha de moeda
Local cFormDesc  	:= SuperGetMV("MV_LJFORMD",.F.,"1" ) 												// Tipo de validacao do desconto (valor ou % / valor e %)
Local aDesc			:= {"V", 0}																			// Array com o Desconto
Local nDescP		:= 0																				// Utilizada para validacao do Percentual do Desconto
Local nDescV		:= 0																				// Utilizada para validacao do Valor do Desconto
Local cLocal 		:= ""                               												// Armazena o local padrao
Local nAuxPrItem    := 0	                               												// Valor do percentual (para o calculo do desconto)
Local nMoedaPrv     := 1   	                            												// Moeda da tabela de preco selecionada
Local nX            := 0	                               												// Variav. usada em lacos For...Next
Local cProd_cpo0    := ""                               												// Produto digitado 			Venda assistida concomitante
Local nQtd_cpo1     := 0      																			// Quantidade digitada          Venda assistida concomitante
Local nVlUn_cpo2    := 0																				// Valor unitario do Item		 
Local nVlPd_cpo3    := 0                                												// Percentual desconto digitado  Venda assistida concomitante
Local nVDes_cpo4    := 0                                												// Valor desconto digitado       Venda assistida concomitante
Local lVAssConc     := FTVDVassConc()																		// Indica se o cliente utiliza a Vda Assistida Concomitante
Local aTamL2DESC	:= TamSx3("L2_DESC")																// Array com os dados do campo L2_DESC
Local lAlterPre 	:= .F.																				// Se permite alteracao de preco
Local oDesconto																							// Instancia o objeto que fara o desconto
Local nMvLjTpDes	:= SuperGetMv( "MV_LJTPDES", , 0 )													// Indica qual desconto sera' utilizado 0 - Antigo / 1 - Novo (objeto)
Local cRastro  		:= SuperGetMV("MV_RASTRO")															// Verifica se a rastreabilidade esta' habilitada
Local nValorItem	:= 0																				// Valor do item que sera utilizado no calculo do desconto se MV_LJTPDES = 1
Local aDescBkp		:= {}																				// Armazena a linha do item atual antes de conceder descontos
Local lPcMult       := .F.																				// Verifica se o Produto digitado na consulta existe.
Local aColsTmp		:= {}																				// Acols temporario utilizado pela regra de descontos
Local lPrimItem		:= .T.																				// Indica se e o primeiro item nao deletado - zera o total para recalcular o imposto
Local nPosDtMont	:= Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_FDTMONT"})
Local nPosDtEntr	:= Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_FDTENTR"})
Local nTotal		:= 0																				// Total da venda sem descontos
Local nValDscIt		:= 0																				// Valor total de descontos nos itens
Local nPosDelet		:= Len(aHeader)+1																	// Posicao do controle de delecao de linha
Local nRegDesc		:= 0																				// Desconto proveniente da regra
Local nPrecoTab		:= 0																				// Variavel para armazenar o preco da tabela
Local nPosaCols     := n                                                                                // Bkp da linha possicionada no acols
Local nSuframa      := 0                                                                                // Variavel para armazenar o valor de suframa
Local nY            := 0                                                                                // Variavel auxiliar usada em lacos For...Next

Default nField 		:= 0
Default lRegrDesc	:= .F.																				// Indica se a funcao foi acionada para preenchimento de desconto por regra
Default lBonus		:= .F.																				// Define se o item se refere a bonificacao
Default lDescCab    := .F.  					                                                        // Indica se houve desconto pela regra de desconto no total da venda

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso a Consulta Multimida estaja ativada nao vai usar ³
//³essa funcao.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If HasTemplate("DRO")
	If T_DroSendPCM() 
		lPcMult :=  ExistCPO("SB1",M->LR_PRODUTO,1)
		Return (lPcMult)
	EndIf
Endif	

If ReadVar() == "M->LR_PRODUTO"
	If nPosDtMont > 0
		M->LR_FDTMONT 			:= FTVDPegMon( &( ReadVar() ) )
		aCols[n][nPosDtMont] 	:= M->LR_FDTMONT
	EndIf
	If nPosDtEntr > 0
		M->LR_FDTENTR 			:= FTVDPegEnt( &( ReadVar() ) )
		aCols[n][nPosDtEntr] 	:= M->LR_FDTENTR
	EndIf
	cTES := Posicione("SB1",1,xFilial("SB1") + M->LR_PRODUTO,"SB1->B1_TS")
	If !Empty(cTES)
		cTES := Posicione("SF4",1,xFilial("SF4") + cTES,"SF4->F4_CODIGO")
		If !RegistroOk("SF4")
			return .F.
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se chamada pelo valid do LR_DESC ou LR_VALDESC e o    ³
//³valor atual e o anterior for igual a zero retorna .T. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nField == 3 .OR. nField == 4 ) .AND.;
	 M->LR_DESC == 0 .AND.;
	 M->LR_VALDESC == 0 .AND.;
	 aCols[n][nPosDesc] == 0 .AND.;
	 aCols[n][nPosValDesc] == 0
	Return .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o parametro esteja com 1, inicializa o objeto de ³
//³desconto.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nMvLjTpDes == 1 .OR. nMvLjTpDes == 2
	oDesconto := Desconto():New()
Endif
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for concomitante pego o valor a Variavel que acabou de receber a digitacao da quantidade          ³
//³ Se For Concomitante, entao pega o valor do Acols que recebeu a digitacao  								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVAssConc
   cProd_cpo0 := Iif( lVAssConc .AND. nField==0, IiF( "LR_PRODUTO" $ ReadVar(),M->LR_PRODUTO,"") , gdFieldGet("LR_PRODUTO")) 
   nQtd_cpo1  := Iif( lVAssConc .AND. nField==0, gdFieldGet("LR_QUANT")  , IiF( "LR_QUANT" $ ReadVar(),M->LR_QUANT,0      ))
   nVlUn_cpo2 := Iif( lVAssConc .AND. nField==0, gdFieldGet("LR_VRUNIT") , IiF( "LR_VRUNIT" $ ReadVar(),M->LR_VRUNIT,0    ))
   nVlPd_cpo3 := Iif( lVAssConc .AND. nField==0, gdFieldGet("LR_DESC")   , IiF( "LR_DESC" $ ReadVar(),M->LR_DESC,0        ))
   nVDes_cpo4 := Iif( lVAssConc .AND. nField==0, gdFieldGet("LR_VALDESC"), IiF( "LR_VALDESC" $ ReadVar(),M->LR_VALDESC,0  ))
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .AND. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .AND. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .AND. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

lAlterPre := IIF(isBlind(),.T.,FTVDCanAtuPr(SM0->M0_CGC))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conforme legislacao, em alguns estados nao poderah alterar o valor do Produto. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nField == 2 .AND. !lAlterPre .AND. cPaisLoc == "BRA"
	Return .F.
EndIf
	
If lCenVenda
	If (nField == 3 .OR. nField == 4) .AND. !lRegrDesc .AND. !FTVDOpcDesc()
		If !isBlind()     
			MsgStop(STR0053) //"Não é permitido alterar o desconto atribuido pela regra de descontos, conforme a configuração do caixa atual."
		Else
			ConOut(STR0053) //"Não é permitido alterar o desconto atribuido pela regra de descontos, conforme a configuração do caixa atual."
		EndIf		
		Return .F.
	EndIf
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite valor negativo no campo quantidade quando nao ha concomitancia     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lVAssConc
	If nField == 1 .AND. M->LR_QUANT <= 0
		If !isBlind()     
			MsgStop(STR0038) // Valor nao permitido para esse campo.
		Else
			ConOut(STR0038) // Valor nao permitido para esse campo.
		EndIf				
		Return .F.
	EndIf      
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite efetuar alteracoes nos campos se jah foi efetuada³
//³ a reserva                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aColsDet) >= n .AND. !Empty(aColsDet[n][nPosDtReserva]) .AND. !isBlind()
	Aviso( STR0001, STR0002, {STR0003} ) //"Aviso"###"Já existe uma reserva para esse produto, não é possível ser alterado."###"Ok"
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena a linha atual (aCols e aColsDet). Quando o caixa nao³
//³teve sucesso na tentativa de conceder descontos, os valores  ³
//³antigos serao restaurados, mesmo que ja tenham sofrido algum ³
//³desconto                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aDescBkp,aClone(aCols[n]))
If Len(aColsDet) >= N
	AAdd(aDescBkp,aClone(aColsDet[n]))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se o Profile do usuario permite que execute descontos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nField == 3 .OR. nField == 4)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso queira alterar o desconto, volta o preco da venda para ³
	//³o original.                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !Empty(aCols[n][nPosProd])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Altera desconto percentual.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nField == 3 .AND. aCols[n][nPosDesc] <> 0 
			aCols[n][nPosVlUnit]	:= aColsDet[n][nPosPrcTab]  
			aCols[n][nPosVlItem]	:= A410Arred(aCols[n][nPosVlUnit] * aCols[n][nPosQuant],"LR_VLRITEM")
			aCols[n][nPosValDesc]	:= 0
			M->LR_VALDESC			:= 0
		EndIf   
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Altera desconto valor.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nField == 4 .AND. aCols[n][nPosValDesc] <> 0
			aCols[n][nPosVlUnit]	:= aColsDet[n][nPosPrcTab]  
			aCols[n][nPosVlItem]	:= A410Arred(aCols[n][nPosVlUnit] * aCols[n][nPosQuant],"LR_VLRITEM") 
			aCols[n][nPosDesc]		:= 0 
			aCols[n][nPosValDesc]	:= 0
			M->LR_DESC				:= 0
		EndIf                                        
	Endif
		
	If (nField == 3)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//| Venda assistia concomitante, entao limpa o campo do Vlr.desconto qdo for digitado em Perc.Desconto  |
 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   	
		If lVAssConc  // Quando e venda concomitante
           aCols[n][nPosValDesc] := 0
	       Return .T.
	    Else
			If !Empty(aCols[n][nPosProd])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Validacao do Desconto. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	           	nDescP := &(ReadVar())
				nDescV := aCols[n][nPosQuant] * aColsDet[n][nPosPrcTab] * &(ReadVar()) / 100
		    	aDesc := {"P", nDescP}
	    	Endif
		EndIf
	Else
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//| Venda assistia concomitante, entao limpa o campo do Perc.desconto qdo for digitado em Vlr.Desconto  |
 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   	
	    If lVAssConc
           aCols[n][nPosDesc] := 0
	       Return .T.
	    Else
			If !Empty(aCols[n][nPosProd])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Validacao do Desconto. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nDescP := &(ReadVar()) * 100 / (aCols[n][nPosQuant] * aColsDet[n][nPosPrcTab])
	            nDescV := &(ReadVar())
				aDesc := {"V",nDescV}        
			Endif
		EndIf
	EndIf
	If !lRegrDesc .AND. !FTVDProfile(	11		, Nil	, aDesc		, nDescP	,;
				  					nDescV	, Nil	, M->LQ_NUM )
		nDescP		:= 0
		nDescV		:= 0
		aDesc		:= {"V", 0}
		aCols[n]	:= aClone(aDescBkp[1])
		If Len(aDescBkp) > 1
			aColsDet[n]	:= aClone(aDescBkp[2])
		EndIf
 		Return .F.
	EndIf
ElseIf nField == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida se o produto existe no SB1 e SB0                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea( "SB1" )
	DbSetOrder( 1 )
	If !DbSeek( xFilial("SB1") + aCols[n][nPosProd] )
		RestArea(aArea)
		Return .F.
	EndIf
	
	If !FTVDxeValPre (@nPrecoTab, aCols[n][nPosProd], M->LQ_CLIENTE, M->LQ_LOJA)	
		Return .F.
	EndIf

EndIf
	
If !aCols[n][Len(aHeader)+1]
   nAuxTotal := FTVDT_Subtotal(2) - If( MaFisFound("IT",n),MaFisRet( n, "IT_TOTAL" ),aCols[n][nPosVlItem] )
EndIf

DbSelectArea( "SB1" )
DbSetOrder( 1 )
If DbSeek( xFilial("SB1") + aCols[n][nPosProd] )
	
	If !FTVDxeValPre (@nPrecoTab, aCols[n][nPosProd], M->LQ_CLIENTE, M->LQ_LOJA)	
	    Return .F.
	EndIf
   
	If SB1->( FieldPos("B1_VALEPRE") > 0 .AND. B1_VALEPRE == "1" )
		If Iif( nField == 1, &(ReadVar()), aCols[N][nPosQuant] ) <> 1
			If nField == 1
				If !isBlind()     
					Aviso( STR0004,STR0052, {STR0003} ) //"Atenção"#"Vales presentes devem ser vendidos de 1 em 1 para que se possa controlar sua rastreabilidade."#"OK"
				Else
					ConOut(STR0052)
				EndIf				
				Return .F.
			Else
				aCols[N][nPosQuant] := 1
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o produto utiliza controle por lote, valida a quantidade³
	//³solicitada                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  ((cRastro == "S") .AND. ((Len(aColsDet) >= N) .AND. (!Empty(aColsDet[n][nPosLoteCtl]))))		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o lote selecionado corresponde ao produto corrente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB8->(DbSetOrder(3)) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)		
		If SB8->(DbSeek(xFilial("SB8") + aCols[N][nPosProd] + aColsDet[N][nPosDtLocal] + aColsDet[N][nPosLoteCtl] + aColsDet[N][nPosSubLote]))	
			nQuant	:= If( nField == 1, &(ReadVar()), aCols[N][nPosQuant] )					
			If !FTVDLote(aColsDet[N][nPosDtLocal], aColsDet[N][nPosLoteCtl], aColsDet[N][nPosSubLote], nQuant )
				RestArea(aArea)
				Return .F.
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o produto do lote indicado nao corresponde, os dados do³
			//³lote sao limpos                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aColsDet[n][nPosLoteCtl] := Space(nTamB8_NUMLOTE)
			aColsDet[N][nPosSubLote] := Space(nTamB8_LOTECTL)
		EndIf		
	EndIf
   
   	If nField == 3 .OR. nField == 4
   		If nMvLjTpDes == 0
	   		nVlUnit := (aCols[n][nPosVlItem] + aCols[n][nPosValDesc]) / aCols[n][nPosQuant]
	   	ElseIf nMvLjTpDes == 2 
	   	    nValorItem := aColsDet[n][nPosPrcTab]	   	    
   	    	nVlUnit := nValorItem 	
	   	Else	
			FTVDxeValPre (@nValorItem, aCols[n][nPosProd], M->LQ_CLIENTE, M->LQ_LOJA)
	   		nVlUnit	:= oDesconto:DescontoValor( nValorItem, aCols[n][nPosQuant], aCols[n][nPosValDesc] )    
	   	Endif	
	ElseIf nField == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Só permite alterar o preco unitario se o usuario escolher uma tabela de preco  ³
		//³ zerada. Este é um conceito do SIGALOJA.                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nField == 2 .AND. nPrecoTab > 0 .AND. !lAlterPre
			Help( " ", 1, "LJ010NOVAL" )
			Return .F.
		EndIf
		
		nVlUnit := &(ReadVar())
	Else 
		If ReadVar() == 'M->LR_TES' .And. nField == 0
			nVlUnit := aCols[n][nPosVlUnit]
		Else
			FTVDxeValPre (@nVlUnit, aCols[n][nPosProd], M->LQ_CLIENTE, M->LQ_LOJA)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o preço da tabela for zero e a funcao for chamada da digita-³
		//³ cao do campo quantidade (nField = 1) entao traz o valor digita-³
		//³ do previamente, caso contrario, traz o valor da tabela         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nVlUnit == 0 .AND. nField = 1
			nVlUnit := (aCols[n][nPosVlItem] + aCols[n][nPosValDesc]) / aCols[n][nPosQuant]
		EndIf
		               
	    If lTrcMoeda .AND. !lCenVenda
	       nMoedaPrv := Max(&("SB0->B0_MOEDA" + FTVDDefTab()),1)
		   nVlUnit   := Round(xMoeda(&("SB0->B0_PRV" + FTVDDefTab()),nMoedaPrv,nMoedaCor,dDataBase,nDecimais+1,,nTxMoeda),nDecimais)
	    EndIf   					
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for finalizacao de Lay-Away considerar o valor ja preenchido no aCols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	If cPaisLoc$"EUA|POR" .AND. lLayAway    
	   nVlUnit  := aCols[n][nPosVlUnit]
	Endif

	//Checar se o valor digitado no desconto por valor, eh maior que o B0_PRV mais a tabela selecionada
	If ( nField == 4 ) .AND. ( &(ReadVar()) >= (A410Arred(nVlUnit * aCols[n][nPosQuant],"LR_VLRITEM")) )
		If !isBlind()     
			Aviso(STR0004,STR0005,{STR0003} ) //"Atenção"###"O valor do desconto é maior ou igual ao valor do item, verifique !"###"Ok"
		Else
			ConOut(STR0005)
		EndIf		
		RestArea(aArea)
		Return .F.
	EndIf       
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se o valor unitário foi alterado, zera os descontos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lCenVenda 
		If ReadVar()$"M->LR_QUANT|M->LR_VRUNIT|M->LR_PRODUTO"
			 FTVDT_DscP(2,0)
			FTVDT_DscV(2,0)
			If "M->LR_PRODUTO"$ReadVar()
				aCols[n][nPosDesc]		:= 0
				aCols[n][nPosValDesc]	:= 0
			Endif
		Endif
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atribui valor unitario										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValUnitAnt          := aCols[n][nPosVlUnit]
	aCols[n][nPosVlUnit] := nVlUnit
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula valor do item										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nQuant					:= If( nField=1, &(ReadVar()), aCols[n][nPosQuant] )
	aCols[n][nPosVlItem]	:= a410Arred( nQuant * aCols[n][nPosVlUnit], "D2_TOTAL")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se permite vender com estoque negativo. Aqui soh    ³
	//³ faz um alerta e não trava a operacao, pois poderah se tratar ³
	//³ de um orcamento ou de uma reserva para outra loja.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nField == 1 .AND. !lEstNeg
		If Len(aColsDet) >= n
			cLocal := aColsDet[n][nPosDtLocal]
		Else
			cLocal := RetFldProd(SB1->B1_COD,"B1_LOCPAD")
		Endif
		FTVDVerEst( aCols[n][nPosProd], cLocal, nQuant, .T. )
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha desconto (valor e ou percentual)              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nField == 1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a regra de descontos de acordo com a quantidade³
		//³vendida - Cenario de vendas                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCenVenda
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o desconto a partir da regra de descontos - ITENS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRegDesc := FTVDRgrDesc(aCols[n][nPosProd],M->LQ_CLIENTE,M->LQ_LOJA,cTabPad,M->LR_QUANT ,1)
			
			aCols[n][nPosDesc] := nRegDesc
			
		EndIf
		
		nAuxPrItem := aCols[n][nPosDesc]
		
		If aCols[n][nPosValDesc] > 0 .OR. lCenVenda
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se o percentual de desconto for maior que 0, refaz o cálculo do valor do desconto. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If nMvLjTpDes == 0
			    nVlrDesc := Round( aCols[n,nPosDesc] * aCols[n][nPosVlItem] / 100, nDecimais )
			ElseIf nMvLjTpDes == 2
    		   If  aCols[n][nPosValDesc] > 0 
    				nVlUnit := ACOLSDET[N][nPosPrcTab]
	    			nVlrPDesc := oDesconto:CalcPerDes(@nVlUnit, @nVlrDesc ,nQuant ) 	
    	   		EndIf	
	    		If aCols[n][nPosDesc] > 0   
	    			nVlUnit := aColsDet[n][nPosPrcTab]
	    			nVlrDesc := oDesconto:CalcValDes( @nVlUnit , aCols[n][nPosDesc], nQuant )
	    		EndIf
			Else
				nVlrDesc := oDesconto:ValidaValor( aCols[n][nPosDesc], nVlUnit, nQuant )
			Endif
		    aCols[n][nPosValDesc] 	:= nVlrDesc
		    
		    aCols[n][nPosVlItem]	-= nVlrDesc

 		    If nMvLjTpDes <> 2
 		       	aCols[n][nPosVlUnit] := ( aCols[n][nPosVlItem] / &(ReadVar()) )  
 		    Else
 		       	aCols[n][nPosVlUnit] := nVlUnit
		    EndIf
		    
			aDesconto				:= { 0, 0, 0 }

		EndIf   

	ElseIf nField == 2
		If aCols[n][nPosValDesc] > 0 .AND. nValUnitAnt <> &(ReadVar()) 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se alterar o valor do item unitario, zera os descontos                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    nVlrDesc 				:= 0
		    aCols[n][nPosValDesc] 	:= 0
		    aCols[n][nPosDesc] 		:= 0
			aDesconto				:= { 0, 0, 0 }
			
		EndIf		

	ElseIf nField == 3
	    If nMvLjTpDes == 0																														
			nVlrDesc 	:= Round( M->LR_DESC * aCols[n][nPosVlItem] / 100, nDecimais )
	    	nVlrPDesc 	:= Round( nVlrDesc * 100 / aCols[n][nPosVlItem], aTamL2DESC[2] )
	    ElseIf nMvljTpDes == 2
	    	If !Empty ( M->LR_VALDESC ) .AND.  M->LR_VALDESC > 0 
	    		nVlrPDesc := oDesconto:CalcPerDes(@nVlUnit, nVlrDesc , nQuant )
	    	EndIf	
	    	If !Empty ( M->LR_DESC ) .AND. M->LR_DESC > 0
	    		nVlrDesc := oDesconto:CalcValDes( @nVlUnit , M->LR_DESC , nQuant )
	    		nVlrPDesc 	:= &(ReadVar())
	    	EndIf
	    Else	
		    If Empty( M->LR_DESC )
		    	nVlrPDesc := oDesconto:ValidaPercent( nVlrDesc, nVlUnit, nQuant )
		    Else
		    	nVlrPDesc 	:= &(ReadVar())
		    EndIf
		    
		    If Empty( M->LR_VALDESC )
		    	nVlrDesc := oDesconto:ValidaValor( M->LR_DESC, nVlUnit, nQuant ) 
		    Endif
		    	 
		EndIf    
	    
		// Ajusta o Valor de desconto
	    aCols[n][nPosDesc]		:= nVlrPDesc
	    aCols[n][nPosValDesc] 	:= nVlrDesc
	ElseIf nField == 4
		If !nMvLjTpDes == 2	
			nVlrDesc 			:= M->LR_VALDESC                                                                               
			nVlrPDesc 			:= Round( nVlrDesc * 100 / aCols[n][nPosVlItem], aTamL2DESC[2] )
			// Ajusta o Percentual de desconto
			aCols[n][nPosDesc]	:= nVlrPDesc
			
		Else
		    If M->LR_VALDESC > 0
		    	nVlrDesc :=	M->LR_VALDESC
		    EndIf
		    If nVlrDesc > 0  
				nVlrPDesc := oDesconto:CalcPerDes(@nVlUnit, nVlrDesc , nQuant )  	 
				aCols[n][nPosDesc] := nVlrPDesc 			
			EndIf	
		EndIf
	Endif
	// Ajusta os valores de preco unitario e total do item
	If nField == 3 .OR. nField == 4
		If nMvLjTpDes == 0  .OR. nMvLjTpDes == 1
		    aCols[n][nPosVlItem]	-= nVlrDesc												
		    aCols[n][nPosVlUnit]	:= aCols[n][nPosVlItem] / aCols[n][nPosQuant]
    	Else
    	    aCols[n][nPosVlItem] 	-= nVlrDesc  
       		aCols[n][nPosVlUnit]	:= nVlUnit 
    	EndIf	
	Endif		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o ajuste do array de Detalhe dos produtos e chama as     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lVAssConc .AND. nField==0   // Quando e venda concomitante
       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifico os valores dos descontos digitados ou percentual ou valor   ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nVlPd_cpo3 <> 0  
			nVlrDesc 			:= Round( nVlPd_cpo3 * aCols[n][nPosVlItem] / 100, nDecimais )
			nVlrPDesc			:= nVlPd_cpo3
			aCols[n][nPosDesc]	:= nVlPd_cpo3 
		ElseIf nVDes_cpo4 <> 0  
			nVlrDesc			:= nVDes_cpo4
			nVlrPDesc 			:= Round( nVlrDesc * 100 / aCols[n][nPosVlItem], aTamL2DESC[2] )
			aCols[n][nPosDesc]	:= nVlrPDesc
		Else
			nVlrDesc := 0
		Endif   

  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o considera % OU valor de desconto, ou, ³
		//³% E valor de desconto                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cFormDesc == "1"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chamado a partir do GET da porcentagem.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nVlPd_cpo3<>0             
				aDesc := { "P", nVlrPDesc }
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chamado a partir do GET do valor.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf nVDes_cpo4<>0        
				aDesc := { "V", nVlrDesc }
			EndIf

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o caixa nao puder conceder o desconto informado no acols, desfaz³
		//³todas as alteracoes realizadas no item ate este ponto da funcao.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lRegrDesc .AND. !FTVDProfile(11, Nil, aDesc, nVlrPDesc, nVlrDesc)

			If Len(aDescBkp) > 1
				aColsDet[n]			:= aClone(aDescBkp[2])
			EndIf

			aCols[n]   		   		:= aClone(aDescBkp[1])
			aCols[n][nPosProd] 		:= ""
			aCols[n][nPosDescri]	:= ""
			M->LR_PRODUTO 			:= ""
			
			RestArea(aArea)
			Return .F.
	
		EndIf	
		
		If nVlrDesc <> 0
			//somente atualizo o Valor Unitario, caso valor de desconto <> 0
			aCols[n][nPosVlItem]	-= nVlrDesc
			aCols[n][nPosVlUnit]	:= aCols[n][nPosVlItem] / aCols[n][nPosQuant]
			aCols[n][nPosValDesc]	:= nVlrDesc
		EndIf
	Endif
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o ajuste do array de Detalhe dos produtos e chama as     ³
	//³ funcoes fiscais para calcular os impostos                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDDetalhe(, ,ReadVar())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz ajuste do acols, porque a rotina está zerando mesmo ³
	//³quando é chamada da validação do Item com desconto.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nMvljTpDes == 2 .AND. ReadVar()=="M->LR_DESC") .AND. (nVlrDesc > 0)
		aCols[n][nPosDesc] 	:= &(ReadVar())
	EndIf   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza o calculo do Suframa, quando o cliente for Apto a recebe-lo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA" .AND. MaFisRet(,"NF_SUFRAMA")
		nSuframa := FTVDSuframa()
	EndIf 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o valor de desconto do suframa     				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If Len(aTotais) > 6
		FTVDT_SUFR( 2, nSuframa	)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Subtotal e Total jah com os impostos calculados     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nAuxTotal := MaFisRet(, "NF_TOTAL" )

    For nY := 1 To Len(aCols)
		If !aCols[nY][Len(aCols[nY])]
		// Significa que o usuario incluiu um novo produto ou alterou algum item após determinar
		// um desconto no total. Nesse caso é necessário recalcular os impostos para todos os itens.		
		If cPaisLoc <> "BRA"
			FTVDT_Total( 2, 0 )
			FTVDT_Subtotal( 2, 0 )               
			For nX := 1 To Len(aCols)           
				If !aCols[nX][Len(aCols[nX])]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso encotre um item com desconto proporcional , antes de zerar modifica o valor total de mercadorias ,        ³
					//³	isto pq na funcao FTVDDetalhe somente é realizado isto para  o iten N e eh necessario fazer para todos os itens ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aColsDet[nX][nPosDtDProp] > 0
						MaFisAlt("IT_VALMERC",aCols[nX][nPosVlItem],nX)
						aColsDet[nX][nPosDtDProp] := 0     
					EndIf	
					FTVDRecalImp(nX,1, nil, nil, nil, nil,lPrimItem)
					lPrimItem := .F.
				EndIf	
			Next nX
		Else
			FTVDT_Subtotal	( 2, nAuxTotal )
            
			If !lCenVenda .And. !lDescCab
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso possua desconto no total e foi informado desconto no item,                           ³
				//³O desconto no total eh zerado pois não pode ser recalculado, o que implicaria em verificar³
				//³a pemissao do usuario. Neste caso deve ser informado novamente o desconto no total.       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If FTVDT_DscV(2)>0 .AND. nVlrDesc>0
					FTVDT_DscV(2, 0)
					 FTVDT_DscP(2, 0)
				EndIf
			EndIf
			FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ao alterar o produto, verifica se novo total eh menor ou igual a 0 ³
			//³(devido aos descontos) se for, zera os descontos e refaz o calculo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aTotais[4][2] <= 0
				FTVDT_DscV(2, 0)
				 FTVDT_DscP(2, 0)				
				FTVDT_Total	( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )
			Endif

			FTVDZeraPgtos( NIL, NIL, .F. )
			aDesconto := { 0, 0, 0 }
		EndIf              
	Endif
	Next nY
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o desconto da venda a partir das regras de desconto³
	//³do cenario de vendas                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nField == 1 .AND. lCenVenda
	
		aColsTmp	:= aClone(aCols)  
		aColsTmp[n][nPosQuant] := M->LR_QUANT
	                                        
  		nValDscIt	:= 0
		aEval( aCols, { |x| nValDscIt += If(x[nPosDelet],0,x[nPosValDesc])} )
		nTotal		:= FTVDT_Subtotal(2) + FTVDT_DscV(2) + nValDscIt
	
		FTVdescCab(	aColsTmp[n][nPosProd]	, M->LQ_CLIENTE	, M->LQ_LOJA	, @aColsTmp	,;
					@aHeader				, nTotal		)
		
	EndIf
EndIf

Eval(bRefresh) 

If lCenVenda .AND. nPosaCols <> n 
	n := nPosaCols
EndIf	

RestArea(aArea)											// Restaura area anterior

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDT_VlTp ³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se o tipo do total que sera manipulado e valido	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDT_VlTp(nExp1, cExp2, uExp3)		                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Tipo que deve ser validado						  ³±±
±±³          ³ cExp2 - Nome do titulo (alterado SOMENTE pela equipe de	  ³±±
±±³          ³ desenvolvimento)											  ³±±
±±³          ³ uExp3 - Qual valor deve conter							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDT_VlTp( nTipo, cNome, uValor )

Local lRet := .T.									// Retorno da funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O valor 4 representa o total de colunas do array aTotais	 ³
//³ Esta quantidade SOMENTE deve ser alterada pela equipe de 	 ³
//³ desenvolvimento.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo <= 0 .OR. nTipo > 6
	If !isBlind()     
		Aviso(	STR0006,; //"Inconsistencia"
				STR0007 + cNome + STR0008 + CRLF +; //"Esta sendo enviado para a funcao "###" um TIPO que nao existe."
				STR0009	+ CRLF +; //"Isto podera ocasionar um erro no sistema."
				STR0010, {STR0003}) //"Verifique o 1o parametro dessa funcao"###"OK"
	Else
		ConOut(STR0007 + cNome + STR0008 + CRLF + STR0009 + CRLF + STR0010)
	EndIf			
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o parametro para atualizacao nao e NIL entao precisa ser	 ³
//³ avaliado se o tipo X parametro sao compativeis				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If uValor <> Nil
	Do Case
		Case (nTipo == 1 .OR. nTipo = 4) .AND. ValType( uValor ) <> "C"
			lRet := .F.

		Case nTipo == 2 .AND. ValType( uValor ) <> "N"
			lRet := .F.

		Case nTipo == 3 .AND. ValType( uValor ) <> "O"
			lRet := .F.
	EndCase
	
EndIf

If !lRet
	If !isBlind()     
		Aviso(	STR0006,; //"Inconsistencia"
				STR0007 + cNome + STR0011 + CRLF +; //"Esta sendo enviado para a funcao "###" um TIPO incompativel"
				STR0012 + CRLF +; //"com o valor a ser recebido."
				STR0009 + CRLF +; //"Isto podera ocasionar um erro no sistema."
				STR0013, {STR0003}) //"Verifique o - 2o parametro dessa funcao"###"OK"
	Else
		ConOut(STR0007 + cNome + STR0011 + CRLF + STR0012 + CRLF + STR0009 + CRLF + STR0013)
	EndIf			
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7T_Subtot³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Totais, tem como		  ³±±
±±³          ³ objetivo manipular o sub-total da venda				  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj7T_Subtot(nExp1, uExp2)				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - O que se deseja manipular o valor 		 		  ³±±
±±³          ³ uExp1 - Qual valor deve conter (em caso de alteracao)	  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do sub-total				  		  ³±±
±±³          ³ Lj7T_Subtot(1, "Valor bruto")							  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do sub-total						  ³±±
±±³          ³ Lj7T_Subtot(1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDT_Subtotal( nTipo, uParam )

If !FTVDT_VlTp(nTipo, "FTVDT_Subtotal", uParam)
	Return .F.
EndIf
     
Return FTVDT_Array( 1, nTipo, uParam )  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDT_DscP ³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Totais, tem como		  ³±±
±±³          ³ objetivo manipular o desconto em percentual da venda	  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  FTVDT_DscP(nExp1, uExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - O que se deseja manipular o valor 		 		  ³±±
±±³          ³ uExp1 - Qual valor deve conter (em caso de alteracao)	  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do desconto em percentual			  ³±±
±±³          ³  FTVDT_DscP(1, "Desconto em percentual")					  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do desconto em percentual			  ³±±
±±³          ³  FTVDT_DscP(1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  FTVDT_DscP( nTipo, uParam )

If !FTVDT_VlTp(nTipo, " FTVDT_DscP", uParam)
	Return .F.
EndIf

Return FTVDT_Array( 2, nTipo, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDT_DscV ³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Totais, tem como		  ³±±
±±³          ³ objetivo manipular o desconto em valor da venda	  	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDT_DscV(nExp1, uExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - O que se deseja manipular o valor 		 		  ³±±
±±³          ³ uExp1 - Qual valor deve conter (em caso de alteracao)	  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do desconto em valor				  ³±±
±±³          ³  FTVDT_DscP(1, "Desconto em valor")						  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do desconto em valor				  ³±±
±±³          ³ FTVDT_DscV(1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDT_DscV( nTipo, uParam )

If !FTVDT_VlTp(nTipo, "FTVDT_DscV", uParam)
	Return .F.
EndIf

Return FTVDT_Array( 3, nTipo, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDT_Total ³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Totais, tem como		  ³±±
±±³          ³ objetivo manipular o valor total da venda	 		 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDT_Total(nExp1, uExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - O que se deseja manipular o valor 		 		  ³±±
±±³          ³ uExp1 - Qual valor deve conter (em caso de alteracao)	  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do valor total						  ³±±
±±³          ³ FTVDT_Total(1, "Valor total da venda")					  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do valor total						  ³±±
±±³          ³ FTVDT_Total(1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDT_Total( nTipo, uParam )

If !FTVDT_VlTp(nTipo, "Lj7Total", uParam)
	Return .F.
EndIf

Return FTVDT_Array( 4, nTipo, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDT_TotPar³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Totais, tem como		  ³±±
±±³          ³ objetivo manipular o total das parcelas da venda	  	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDT_TotPar(nExp1, uExp2)				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - O que se deseja manipular o valor 		 		  ³±±
±±³          ³ uExp1 - Qual valor deve conter (em caso de alteracao)	  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do total da parcela 				  ³±±
±±³          ³ FTVDT_TotPar(1, "Total Parc.")						      ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do total das parcelas				  ³±±
±±³          ³ FTVDT_TotPar(1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDT_TotPar( nTipo, uParam )

If !FTVDT_VlTp(nTipo, "FTVDT_TotPar", uParam)
	Return .F.
EndIf

Return FTVDT_Array( 5, nTipo, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDT_Troco ³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Totais, tem como		  ³±±
±±³          ³ objetivo manipular o troco da venda	  	 	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDT_TotPar(nExp1, uExp2)				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - O que se deseja manipular o valor 		 		  ³±±
±±³          ³ uExp1 - Qual valor deve conter (em caso de alteracao)	  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do troco 							  ³±±
±±³          ³ FTVDT_Troco(1, "Troco") 								      ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o troco 									  ³±±
±±³          ³ FTVDT_Troco(1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDT_Troco( nTipo, uParam )

If !FTVDT_VlTp(nTipo, "FTVDT_Troco", uParam)
	Return .F.
EndIf

Return FTVDT_Array( 6, nTipo, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDT_SUFR ³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Totais, tem como		  ³±±
±±³          ³ objetivo manipular o valor total da venda	 		 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDT_SUFR(nExp1, uExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - O que se deseja manipular o valor 		 		  ³±±
±±³          ³ uExp1 - Qual valor deve conter (em caso de alteracao)	  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do valor total						  ³±±
±±³          ³ FTVDT_Total(1, "Valor total da venda")					  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do valor total						  ³±±
±±³          ³ FTVDT_SUFR(1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDT_SUFR( nTipo, uParam )

If !FTVDT_VlTp(nTipo, "Lj7Total", uParam)
	Return .F.
EndIf

Return FTVDT_Array( 7, nTipo, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDT_Array ³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Totais, tem como		  ³±±
±±³          ³ objetivo manipular o array aTotais					  	  ³±±
±±³          ³ 														  	  ³±±
±±³          ³ Esta e a unica funcao que deve ALTERAR diretamente o array ³±±
±±³          ³ aTotais.												  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDT_Array(nExp1, nExp2, uExp3)		                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Linha a ser manipulada					 		  ³±±
±±³          ³ nExp2 - Coluna ser manipulada					 		  ³±±
±±³          ³ uExp3 - Valor a ser recebido								  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Sub-total										  	  ³±±
±±³          ³ 2 - Desconto %										  	  ³±±
±±³          ³ 3 - Desconto $										  	  ³±±
±±³          ³ 4 - Total da venda									  	  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp2, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do sub-total				  		  ³±±
±±³          ³ FTVDT_Array(1, 1, "Valor bruto")							  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do sub-total:						  ³±±
±±³          ³ FTVDT_Array(1, 1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDT_Array( nLinha, nColuna, uParam )

If uParam = Nil
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna os valores											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Return aTotais[nLinha, nColuna]
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera os valores e da o refresh							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTotais[nLinha, nColuna] := uParam
	
	If nColuna = 1
		If aTotais[nLinha, 5] <> Nil
			aTotais[nLinha, 5]:Refresh()
		Endif
	ElseIf nColuna <> 3
		If aTotais[nLinha, 3] <> Nil
			aTotais[nLinha, 3]:Refresh()
		Endif
	EndIf
EndIf
Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDR_Rodape³ Autor ³ Vendas Clientes      ³ Data ³ 11/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Mensagem no Rodape da tela de venda                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1 - Mensagem do Rodape   		                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDR_Rodape(cMensagem)

If ValType( cMensagem ) == "C"
	aRodape[1, 1] := cMensagem
	aRodape[1, 2]:Refresh()
EndIf

Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_VlTp ³ Autor ³ Vendas Clientes      ³ Data ³ 04/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se o tipo do total que sera manipulado e valido	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_VlTp(nExp1, cExp2, uExp3)		                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Tipo que deve ser validado						  ³±±
±±³          ³ cExp2 - Nome da funcao									  ³±±
±±³          ³ uExp3 - Qual valor deve conter							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_VlTp( nIndice, cNomFun, uValor )
Local lRet	:= .T.									// Retorno da funcao
Local cFunc	:= Substr( cNomFun, 7, Len(cNomFun) )	// Nome reduzido da funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total de opcoes disponiveis.								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nIndice <= 0 .OR. nIndice > Len(aFuncoes)
	If !isBlind()     
		Aviso(	STR0006,; //"Inconsistencia"
				STR0007 + cNomFun + STR0014 + "[" + AllTrim(str(nIndice)) + "]" + CRLF +; //"Esta sendo enviado para a funcao "###" um INDICE que nao existe."
				STR0009 + CRLF +; //"Isto podera ocasionar um erro no sistema."
				STR0010, {STR0003}) //"Verifique o 1o parametro dessa funcao"###"OK"
	Else
		ConOut(STR0007 + cNomFun + STR0014 + "[" + AllTrim(str(nIndice)) + "]" + CRLF + STR0009 + CRLF + STR0010)
	EndIf			
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o parametro para atualizacao nao e NIL entao precisa ser	 ³
//³ avaliado se o tipo X parametro sao compativeis				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If uValor <> Nil
	Do Case
		Case Upper(cFunc) $ "TITU|DICA|IMAG|FUNC"	.AND. ValType( uValor ) <> "C"
			lRet := .F.

		Case Upper(cFunc) $ "GRUP"				.AND. ValType( uValor ) <> "N"
			lRet := .F.

		Case Upper(cFunc) $ "TBAR|MENU"			.AND. ValType( uValor ) <> "L"
			lRet := .F.

		Case Upper(cFunc) $ "SKEY" .AND. ValType( uValor ) <> "A" .AND. len(uValor) <> 2
			lRet := .F.
	EndCase
EndIf

If !lRet              
	If !isBlind()     
		Aviso(	STR0006,; //"Inconsistencia"
				STR0007 + cNomFun + STR0011 + CRLF+; //"Esta sendo enviado para a funcao "###" um TIPO incompativel"
				STR0012 + CRLF +; //"com o valor a ser recebido."
				STR0009 + CRLF +; //"Isto podera ocasionar um erro no sistema."
				STR0013, {STR0003}) //"Verifique o - 2o parametro dessa funcao"###"OK"
	Else
		ConOut(STR0007 + cNomFun + STR0011 + CRLF+ STR0012 + CRLF + STR0009 + CRLF + STR0013)
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_Titu ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Popup Menu, tem como	  ³±±
±±³          ³ objetivo manipular o titulo das opcoes de menu. 		 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_Titu(nExp1, cExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Indice da opcao 					 		 		  ³±±
±±³          ³ cExp2 - Titulo desejado									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_Titu( nIndice, uParam )

If !FTVDF_VlTp ( nIndice, "FTVDF_Titu", uParam )
	Return .F.
EndIf

Return FTVDF_Array( nIndice, 1, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_Dica ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Popup Menu, tem como	  ³±±
±±³          ³ objetivo manipular a Dica (tip) do botao. 			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_Dica(nExp1, cExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Indice da opcao 					 		 		  ³±±
±±³          ³ cExp2 - Dica (mensagem) desejada							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_Dica( nIndice, uParam )

If !FTVDF_VlTp ( nIndice, "FTVDF_Dica", uParam )
	Return .F.
EndIf

Return FTVDF_Array( nIndice, 2, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_Imag ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Popup Menu, tem como	  ³±±
±±³          ³ objetivo manipular a imagem (resource) do botao. 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_Imag(nExp1, cExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Indice da opcao 					 		 		  ³±±
±±³          ³ cExp2 - Nome da imagem desejada							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_Imag( nIndice, uParam )

If !FTVDF_VlTp ( nIndice, "FTVDF_Imag", uParam )
	Return .F.
EndIf

Return FTVDF_Array( nIndice, 3, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_Func ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Popup Menu, tem como	  ³±±
±±³          ³ objetivo manipular a funcao (resource) a ser executada.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_Func(nExp1, cExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Indice da opcao 					 		 		  ³±±
±±³          ³ cExp2 - Nome e parametros a ser executado				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_Func( nIndice, uParam )

If !FTVDF_VlTp ( nIndice, "FTVDF_Func", uParam )
	Return .F.
EndIf

Return FTVDF_Array( nIndice, 4, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_TBar ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Popup Menu, tem como	  ³±±
±±³          ³ objetivo habilitar ou desabilitar a apresentacao da 		  ³±±
±±³          ³ funcao na Toolbar										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_TBar(nExp1, lExp2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Indice da opcao                                    ³±±
±±³          ³ lExp2 -                                                    ³±±
±±³          ³ .T. - Habilita na toolbar                                  ³±±
±±³          ³ .F. - Desabilita na toolbar                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_TBar( nIndice, uParam )

If !FTVDF_VlTp ( nIndice, "FTVDF_TBar", uParam )
	Return .F.
EndIf

Return FTVDF_Array( nIndice, 6, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_Menu ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Popup Menu, tem como	  ³±±
±±³          ³ objetivo habilitar ou desabilitar a apresentacao da 		  ³±±
±±³          ³ funcao no menu											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_Menu(nExp1, lExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Indice da opcao 					 		 		  ³±±
±±³          ³ lExp2 - 													  ³±±
±±³          ³ .T. - Habilita opcao no menu								  ³±±
±±³          ³ .F. - Desabilita opcao no menu							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_Menu( nIndice, uParam )

If !FTVDF_VlTp ( nIndice, "FTVDF_Menu", uParam )
	Return .F.
EndIf

Return FTVDF_Array( nIndice, 6, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_Grup ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Popup Menu, tem como	  ³±±
±±³          ³ objetivo manipular o grupo o qual a funcao pertence.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_Menu(nExp1, nExp2)				                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Indice da opcao 					 		 		  ³±±
±±³          ³ nExp2 - No do grupo 										  ³±±
±±³          ³ 1 - Salvar												  ³±±
±±³          ³ 2 - Detalhar												  ³±±
±±³          ³ 3 - Produtos												  ³±±
±±³          ³ 4 - Util													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_Grup( nIndice, uParam )

If !FTVDF_VlTp ( nIndice, "FTVDF_Grup", uParam )
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O valor 4 representa o total de grupos de opcao do menu.	 ³
//³ Esta quantidade SOMENTE deve ser alterada pela equipe de 	 ³
//³ desenvolvimento.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
If uParam <> NIL .AND. uParam >= 5
	If !lRet
		If !isBlind()     
			Aviso(	STR0006,; //"Inconsistencia"
					STR0015 + CRLF +; //"Esta sendo enviado para a funcao Lj7F_Grup um VALOR maior"
					STR0016 + CRLF +; //"do que o total de grupos disponiveis para o menu."
					STR0009 + CRLF +; //"Isto podera ocasionar um erro no sistema."
					STR0013, {STR0003}) //"Verifique o - 2o parametro dessa funcao"###"OK"
		Else
			ConOut(STR0015 + CRLF + STR0016 + CRLF + STR0009 + CRLF + STR0013)
		EndIf	
		Return .F.
	EndIf
EndIf

Return FTVDF_Array( nIndice, 7, uParam )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7F_SetKeºAutor  ³ Vendas Clientes    º Data ³  05/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera o array aFuncoes                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Tipo que deve ser validado                          º±±
±±º          ³ExpU2 - Qual valor deve conter                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_SetKey( nIndice, uParam )

If !FTVDF_VlTp ( nIndice, "LJ7F_SKey", uParam )
	Return .F.
EndIf

FTVDF_Array( nIndice, 8, uParam )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDF_Salva³ Autor ³ Vendas Clientes      ³ Data ³ 17/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Salvar ou restaurar o conteudo original do array aFuncoes. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_Salva(lExp1)					                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lExp1 - 				 					 		 		  ³±±
±±³          ³ T - Salva a posicao atual								  ³±±
±±³          ³ F - Restaura a posicao atual								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_Salva( lSalva )
Static aFuncOri						// Contem o array aFuncoes original
Default lSalva := .T.

If lSalva
	aFuncOri := aClone(aFuncoes)		// Salva
Else
	aFuncoes := aClone(aFuncOri)		// Restaura
EndIf
Return Nil
          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDF_Array ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pertencente ao grupo das funcoes de Popup Menu, tem como	  ³±±
±±³          ³ objetivo manipular o array aFuncoes					  	  ³±±
±±³          ³ 														  	  ³±±
±±³          ³ Esta e a unica funcao que deve ALTERAR diretamente o array ³±±
±±³          ³ aFuncoes.												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDF_Array(nExp1, nExp2, uExp3)		                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1 - Linha a ser manipulada					 		  ³±±
±±³          ³ nExp2 - Coluna ser manipulada					 		  ³±±
±±³          ³ uExp3 - Valor a ser recebido								  ³±±
±±³          ³ 															  ³±±
±±³          ³ Consulte FATA701.prw para verificar o aFuncoes PADRAO	  ³±±
±±³          ³ Para nExp1, tem-se										  ³±±
±±³          ³ 															  ³±±
±±³          ³  1 - Gravar como orcamento								  ³±±
±±³          ³  2 - Como venda											  ³±±
±±³          ³  3 - Sair												  ³±±
±±³          ³  4 - Pagamento											  ³±±
±±³          ³  5 - Item												  ³±±
±±³          ³  6 - Frete												  ³±±
±±³          ³  7 - Cliente												  ³±±
±±³          ³  8 - Efetuar reserva										  ³±±
±±³          ³  9 - Consultar reserva									  ³±±
±±³          ³ 10 - Consultar estoque									  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp2, tem-se:										  ³±±
±±³          ³ 1 - Titulo para o menu									  ³±±
±±³          ³ 2 - Titulo para botao (tip)                                ³±±
±±³          ³ 3 - Resource										  		  ³±±
±±³          ³ 4 - Funcao a ser executada								  ³±±
±±³          ³ 5 - Aparece na toolbar lateral ? (TRUE / FALSE)			  ³±±
±±³          ³ 6 - Habilitada ? (TRUE / FALSE)							  ³±±
±±³          ³ 7 - Grupo	(1- Gravacao, 2- Detalhes, 					  ³±±
±±³          ³ 				 3- Estoque, 4- Outros)						  ³±±
±±³          ³ 8 - Array com: [1] - o atalho (setkey) do botao            ³±±
±±³          ³                [2] - Texto do atalho                       ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do Gravar como Orcamento	  		  ³±±
±±³          ³ FTVDF_Array(1, 1, "Orcamento")							  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do sub-total:						  ³±±
±±³          ³ FTVDT_Array(1, 1)				  			  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDF_Array( nLinha, nColuna, uParam )
Local nCount1	:= 0			// Contador 1
Local nCount2 	:= 0			// Contador 2
Local aFunc		:= {}			// Array que contem o No do botao correspondente a funcao
Local nLinBot	:= 0			// Linha do botao

If uParam == Nil
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna os valores											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nColuna == 1 .OR. nColuna == 2) .AND. !(" ("+ aFuncoes[nLinha][8][2] + ")" $ aFuncoes[nLinha, nColuna] )     
		Return aFuncoes[nLinha, nColuna] + " (" + aFuncoes[nLinha][8][2] + ")"
	Else
		Return aFuncoes[nLinha, nColuna]
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera os valores 											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aFuncoes[nLinha, nColuna] := uParam
	If nColuna == 2 .OR. nColuna == 6
		nCount2 := Len(aFuncoes)
		For nCount1 := 1 To nCount2
			aAdd(aFunc, 0)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Aparece na toolbar, entao incrementa a posicao do botao		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aFuncoes[nCount1, 5]
				nLinBot ++
				aFunc[nCount1] := nLinBot
			EndIf
		Next nCount1
		
		If nColuna == 2			// Dica do botao
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o tip do botao										 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aFunc[nLinha] > 0
				aBotTB[aFunc[nLinha]]:cToolTip := uParam
			EndIf
		
		ElseIf nColuna == 6		// Habilita funcao no menu
			Default uParam := .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Habilita ou desabilita as funcoes de atalho.                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !uParam
				// Desabilita a tecla de atalho
				SetKey(aFuncoes[nLinha][8][1], {|| nil})
			Else
				// Habilita a tecla de atalho
				SetKey(aFuncoes[nLinha][8][1], aFuncoes[nLinha][4])
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ A opcao aparece na toolbar ? Entao o botao deve ser  		 ³
			//³ manipulado tambem										 	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aFuncoes[nLinha][5] .AND. ValType(aBotTB[aFunc[nLinha]]) == "O"
				If !uParam
					aBotTB[aFunc[nLinha]]:Disable()
				Else
					aBotTB[aFunc[nLinha]]:Enable()
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDAliqIcmsºAutor ³ Vendas Clientes    º Data ³  19/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a aliquota de ICMS                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpN1 := FTVDAliqIcms( ExpC1, ExpA1, ExpC2 )                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Codigo do produto                                   º±±
±±º          ³ExpA1 - Array com as informacoes do cliente                 º±±
±±º          ³        [1] - Codigo do cliente                             º±±
±±º          ³        [2] - Loja                                          º±±
±±º          ³ExpC2 - Codigo do TES que estah sendo utilizado             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpN1 - Aliquota de ICMS                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAliqIcms( cProduto, aCliente, cTes )
Local nPerRet 	:= 0											// Percentual de ICMS (aliquota)

Default cTes	:= SuperGetMV("MV_TESSAI",,"501")				// Pega do parametro o TES padrao para saida

SB1->(DbSeek(xFilial("SB1")+cProduto))
SA1->(DbSeek(xFilial("SA1")+aCliente[1]+aCliente[2]))
SF4->(DbSeek(xFilial("SF4")+cTES))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso Calcule Icms  Chama a Funcao do FISXFUN.PRX para retornar ³
//³ a Aliquota correta para c lculo do Icms                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF SF4->F4_ICM == "S"
	nPerRet := AliqIcms("N","S",SA1->A1_TIPO,"I")
EndIf

Return nPerRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGetAreaºAutor  ³ Vendas Clientes    º Data ³  19/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Guarda a area de trabalho                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpA1 := FTVDGetArea( ExpA2 )                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA2 - Array com os aliases que devem ser guardados.       º±±
±±º          ³        Exemplo: {"SL1","SL2"}                              º±±
±±º          ³                                                            º±±
±±º          ³        Se ExpA2 == Nil ira guardar apenas da area corrente º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpA1 - Array com a area de trabalho                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGetArea( aArea )
Local aRet 		:= {}				// Array de retorno com os dados das areas de trabalho
Local nX		:= 0				// Auxiliar de loop
Default aArea	:= { Alias() }		// Area de trabalho atual

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena os aliases solicitados e por ultimo o alias corrente  ³
//³ para sempre manter a area de trabalho mesmo se o alias corrente³
//³ nao for passado como parametro                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len( aArea )
	aAdd( aRet, { aArea[nX], &(aArea[nX]+"->(IndexOrd())"), &(aArea[nX]+"->(Recno())") } )
Next nX
aAdd( aRet, { Alias(), IndexOrd(), Recno() } )

Return aRet
                    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRestAreaºAutor ³ Vendas Clientes    º Data ³  19/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Restaura a area de trabalho                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Void FTVDRestArea( ExpA1 )                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA1 - Array contendo as informacoes para restaurar a area º±±
±±º          ³        de trabalho.                                        º±±
±±º          ³        A variavel ExpA1 e alimentada atraves da FTVDGetAreaº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRestArea( aArea )
Local nX := 0	// controle de loop

If aArea <> Nil
	For nX := 1 to Len(aArea)
		&(aArea[nX][1]+"->(DbSetOrder( "+StrZero(aArea[nX][2],2,0)+" ))")
		If &(aArea[nX][1]+"->(Recno())") <> aArea[nX][3]
			&(aArea[nX][1]+"->(dbGoTo( "+AllTrim(Str(aArea[nX][3]))+" ))")
		Endif	
	Next nX	
	
	DbSelectArea( aArea[Len(aArea)][1] )
	DbSetOrder( aArea[Len(aArea)][2] )
	If aArea[Len(aArea)][3] <> Recno()
		dbGoTo( aArea[Len(aArea)][3] )
	Endif
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVldDescºAutor  ³ Vendas Clientes    º Data ³  03/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a validacao do desconto no total da venda               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpL1 := FTVDVldDesc()                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1 - Objeto do painel de recebimentos                    º±±
±±º          ³ExpN2 - Valor do desconto a ser considerado sem interface   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL1 - Permite ou nao efetuar o desconto                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldDesc( oPanVA3, nPercDesc, nValorDesc )
Local lRet 			:= .T.				// Indica o retorno da funcao
Local lConfirma		:= .F.				// Indica se o usuario confirmou ou nao o descto
Local nPerDesc	 	:= 0 				// Percentual de Desconto
Local nVlrDesc		:= 0 				// Valor do desconto
Local nX			:= 0				// Usada em lacos For...Next
Local nVlrAux 		:= 0				// Usada para totalizar o valor das parcelas
Local nVlrMerc		:= 0				// Valor total das mercadorias
Local nIpiLiq		:= 0				// Valor do IPI Liquido
Local nPosVlItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]	    // Posicao do Valor Total do Item

Local oDlgDesconto						// Objeto de montagem de desconto no total
Local oPerDesc							// Objeto para receber o desconto percentual no total
Local oVlrDesc							// Objeto para receber o desconto em valor no toal
Local nValTot   := 0 					// Variavel utilizada para guardar o valor total da venda antes do desconto
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]		// Posicao da codigo do produto
Local oDesconto							// Instancia o objeto que fara o desconto
Local nMvLjTpDes	:= SuperGetMv("MV_LJTPDES", , 0)		// Indica qual desconto sera' utilizado 0 - Antigo / 1 - Novo (objeto)
Local cTipoDesc     := SuperGetMV("MV_LJTIPOD",.F.,"1")  	// Tipo do Desconto para validacao da permissao
Local cTesSai  		:= SuperGetMV("MV_TESSAI",,"501")												// Pega do parametro o TES padrao para saida
Local cTesPad       := ""	     	 	 															// Codigo da TES
Local nValSol		:= 0																			// Recebe o Valor total da substituição tributária
Local nPosDtTes		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})						// Posicao do Codigo do TES
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]	// Posicao do valor de desconto
Local nVlrDescBkp	:= 0 																			// Valor Backup do desconto
Local cTesInt		:= ""																			// Codigo do Tes de saida
Local lExibeTela	:= .T.				// Indica se a tela de desconto sera exibida
Local lMvAjstDes 	:= SuperGetMV( "MV_LJAJDES",,.F. )												// Verifica parametro ajuste de desconto no total da venda 
Local nPosVrUnit	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VRUNIT"})][2]		// Posicao do Valor unitario

DEFAULT nPercDesc   := 0                // Percentual de desconto
DEFAULT nValorDesc  := 0                // Valor de desconto

If Empty(aCols[n][nPosProd]) .OR. aCols[n][nPosVrUnit] == 0
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a rotina foi acionada atraves de outra funcao,³
//³recebendo o percentual do desconto como parametro         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If lCenVenda

	If (nPercDesc <> Nil) .AND. nPercDesc > 0 .AND. ValType(nPercDesc) == "N"
		lExibeTela		:= .F.
		nPerDesc		:= nPercDesc
		lConfirma		:= .T.
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a rotina foi acionada atraves de outra funcao,³
	//³recebendo o valor do desconto como parametro              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nValorDesc <> Nil) .AND. nValorDesc > 0 .AND. ValType(nValorDesc) == "N"
		lExibeTela		:= .F.
		nVlrDesc		:= nValorDesc
		lConfirma		:= .T.
	EndIf

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o parametro esteja com 1, inicializa o objeto de ³
//³desconto.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nMvLjTpDes == 1 .OR. nMvLjTpDes == 2
	oDesconto := Desconto():New()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico se o Profile do usuario permite que execute descontos           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExibeTela .AND. ( !FTVDProfile( 11 ) )
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o caixa pode executar descontos quando a integracao³
//³com o cenario de vendas esta ativa                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
If lRet .AND. lExibeTela .AND. lCenVenda .AND. !FTVDOpcDesc()
	If isBlind()     
		Conout(STR0053)	
	Else
		MsgStop(STR0053) //"Não é permitido alterar o desconto atribuido pela regra de descontos, conforme a configuração do caixa atual."
	Endif
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Desabilita o desconto na tela de pagamentos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    
If oPanVA3 == Nil 
	lExibeTela := .F.
Endif                    

If lExibeTela .AND. ValType(oPanVA3) == "O" .AND. oPanVA3:lVisibleControl
	lRet := .F.
EndIf

If LJAnalisaLeg(41)[1]
	For nX := 1 to Len( aCols )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a linha nao estiver deletada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aCols[nX][Len(aCols[nx])]
			If aCols[nX][nPosValDesc] > 0
				If lExibeTela .AND. !isBlind()				
					LJMsgLeg( LJAnalisaLeg(41) )
				EndIf
				Return lRet
			EndIf
		EndIf
	Next nX	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite efetuar desconto caso o valor da da venda        ³
//³ seja = 0 (zero)                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FTVDT_Total( 2 ) <> 0 .AND. lRet
	If MaFisRet(,"NF_VALIPI") > 0
		For nX := 1 to Len( aCols )
			If !aCols[nX, Len(aHeader)+1] .AND. !Empty(aCols[nX, nPosProd])
				If MaFisRet( nX, "IT_VALIPI" ) > 0
					MaFisAlt("IT_BASEIPI", aCols[nX][nPosVlItem], nX )
					SF4->( DbSetOrder( 1 ) )
					If SF4->( DbSeek( xFilial( "SF4" ) + MaFisRet( nX, "IT_TES" ) ) )
						If SF4->F4_TPIPI == "L"
							nIpiLiq := nIpiLiq + MaFisRet(nX,"IT_VALIPI")
						Endif
					Endif
				Endif
				nValtot := nValtot + aCols[nX][nPosVlItem]
		    EndIf
		Next nX
	
		
		If nIpiLiq > 0
			MaFisAlt("NF_BASEIPI", FTVDT_Total(2) )
			FTVDT_Subtotal( 2, nValtot + nIpiLiq )
			FTVDT_DscV(2, 0)
			 FTVDT_DscP(2, 0)
			FTVDT_Total( 2, nValtot )
		Endif
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita as teclas de atalho                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetKeys(.F.)
                    
 	If lExibeTela
	DEFINE MSDIALOG oDlgDesconto FROM 0,0 TO 113,285 TITLE STR0017 PIXEL //"Desconto no Total da Venda"
	@ 6, 04 BITMAP RESOURCE "DISCOUNT" OF oDlgDesconto PIXEL SIZE 32,32 ADJUST When .F. NOBORDER
	@ 04, 40 TO 38, 140 PIXEL OF oDlgDesconto
	
	@ 11, 45 SAY STR0018 PIXEL OF oDlgDesconto //"% Desconto"
	@ 21, 45 MSGET oPerDesc VAR nPerDesc 	SIZE 35,10 ;
											OF oDlgDesconto PICTURE "@E 99.99" RIGHT PIXEL ;
											VALID IIf( nPerDesc < 0, ( MsgStop(STR0038), .F. ), .T. ) //"Valor não permitido para esse campo."
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Laco para ler todos os itens do aCols e somar o imposto solidario caso seja agregado |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a linha nao estiver deletada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aCols[nX][Len(aCols[nx])]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Parametro da funcao MaTesInt               ³
			//³ExpN1 = Documento de 1-Entrada / 2-Saida   ³
			//³ExpC1 = Tipo de Operacao Tabela "DF" do SX5³
			//³ExpC2 = Codigo do Cliente ou Fornecedor    ³
			//³ExpC3 = Codigo do gracao E-Entrada         ³
			//³ExpC4 = Tipo de Operacao E-Entrada         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTesInt := MaTesInt( 2	,"01"				,M->LQ_CLIENTE,M->LQ_LOJA,;
								 "C",aCols[nX][nPosProd],NIL)
								 
			If !Empty(cTesInt)
				cTesPad := cTesInt
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se o TES agrega a substituição tributaria ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ValType( aColsDet ) == "A" .AND. Len( aColsDet ) >= nX .AND. !("LR_PRODUTO"$ReadVar())
					cTesPad := aColsDet[nX][nPosDtTes]
				Else
					cTesPad := If( Empty( RetFldProd( SB1->B1_COD,"B1_TS" ) ), cTesSai, RetFldProd( SB1->B1_COD,"B1_TS" ) )
				Endif
			
				DbSelectArea("SF4")
				DbSetOrder(1)
				If DbSeek(xFilial("SF4")+cTesPad)			                          	    
					If SF4->F4_INCSOL == "S"
						nValSol	+= MaFisRet(nX,"IT_VALSOL")
					EndIf
				EndIf 	
			Endif
		Endif	
	Next nX
	
	If cPaisLoc == "BRA"
		If lExibeTela
			If nMvLjTpDes == 0
				oPerDesc:bLostFocus := { || nVlrDescBkp	:= nVlrDesc := Round((FTVDT_Total(2) + FTVDT_DscV(2) - nValSol) * nPerDesc / 100, nDecimais ), oVlrDesc:Refresh(), lConfirma := .F.}
			Else
				If lMvAjstDes
					oPerDesc:bLostFocus := { || nVlrDescBkp	:= nVlrDesc := oDesconto:TotalValor( FTVDT_Total(2), FTVDT_DscV(2), nPerDesc ), nPerDesc := oDesconto:TotalPercent( FTVDT_Total(2), FTVDT_DscV(2), nVlrDesc)  }   
				Else
					oPerDesc:bLostFocus := { || nVlrDescBkp	:= nVlrDesc := oDesconto:TotalValor( FTVDT_Total(2), FTVDT_DscV(2), nPerDesc )} 					
				EndIf
			Endif	
		EndIf
	Else
		nVlrMerc := FTVDT_Total(2) - FTVDT_ImpsV("1",2) + FTVDT_DscV(2)
		If lExibeTela
			oPerDesc:bLostFocus := { || nVlrDesc := Round(nVlrMerc*nPerDesc/100,nDecimais), oVlrDesc:Refresh(), lConfirma := .F. }
		EndIf
	EndIf
	
	If lExibeTela
	@ 11, 87 SAY STR0019 PIXEL OF oDlgDesconto //"Vlr.Desconto"
	@ 21, 87 MSGET oVlrDesc VAR nVlrDesc SIZE 50,10 OF oDlgDesconto PICTURE "@E 999,999,999.99" RIGHT PIXEL ;
	VALID IIf( nVlrDesc < 0, ( MsgStop(STR0038), .F. ), .T. ) .AND. ; 		//"Valor não permitido para esse campo."
	      IIf( nVlrDesc >= FTVDT_Total( 2 ), ( MsgStop(STR0043), .F. ), .T. )//"O valor do desconto é maior ou igual ao valor da venda, favor verificar!"
	Endif
	      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³So' recalcula caso o percentual do desconto for zerado. ³
	//³E se o valor de desconto for modificado pelo o usuario. ³
	//³Evita que por problemas de arredondamento exiba valor   ³
	//³percentual incorreto.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cPaisLoc == "BRA"
		If lExibeTela
			If nMvLjTpDes == 0
				oVlrDesc:bLostFocus := { || If( nPerDesc == 0 .OR. ( nVlrDescBkp <> nVlrDesc ), (nPerDesc := Round(nVlrDesc*100/(FTVDT_Total(2) +FTVDT_DscV(2)),nDecimais),;
													nVlrDescBkp := nVlrDesc, oPerDesc:Refresh(), lConfirma := .F.), Nil )}
			Else
				If lMvAjstDes
					oVlrDesc:bLostFocus := { || If( nPerDesc == 0 .OR. ( nVlrDescBkp <> nVlrDesc ), (nPerDesc := oDesconto:TotalPercent( FTVDT_Total(2), FTVDT_DscV(2), nVlrDesc),;
													nVlrDescBkp := nVlrDesc, oPerDesc:Refresh(), nVlrDescBkp := nVlrDesc := oDesconto:TotalValor( FTVDT_Total(2), FTVDT_DscV(2), nPerDesc ), lConfirma := .F.), Nil ) }    
				Else
					oVlrDesc:bLostFocus := { || If( nPerDesc == 0 .OR. ( nVlrDescBkp <> nVlrDesc ), (nPerDesc := oDesconto:TotalPercent( FTVDT_Total(2), FTVDT_DscV(2), nVlrDesc),;
													nVlrDescBkp := nVlrDesc, oPerDesc:Refresh(), lConfirma := .F.), Nil ) } 
				EndIf
			EndIf	
		EndIf
	Else
		If lExibeTela
			nVlrMerc := FTVDT_Total(2) - FTVDT_ImpsV("1",2) + FTVDT_DscV(2)
			If nMvLjTpDes == 0
				oVlrDesc:bLostFocus := { || If( nPerDesc == 0, ( nPerDesc := Round(nVlrDesc*100/nVlrMerc,nDecimais), oPerDesc:Refresh(), lConfirma := .F.,;
												nVlrDescBkp := nVlrDesc ,	oPerDesc:Refresh(), lConfirma := .F.     ) , Nil ) } 
			Else
				oVlrDesc:bLostFocus := { || If( nPerDesc == 0 .OR. ( nVlrDescBkp <> nVlrDesc ), ( nPerDesc := oDesconto:TotalPercent( FTVDT_Total(2) - FTVDT_ImpsV("1",2), FTVDT_DscV(2), nVlrDesc ),;
												nVlrDescBkp := nVlrDesc ,	oPerDesc:Refresh(), lConfirma := .F.     ) , Nil ) }
			EndIf
		EndIf
	EndIf

	If lExibeTela
	
	DEFINE SBUTTON FROM 40, 083 TYPE 1 ENABLE OF oDlgDesconto ;
	ACTION (lConfirma := .T., oDlgDesconto:End()) PIXEL
	
	DEFINE SBUTTON FROM 40, 113 TYPE 2 ENABLE OF oDlgDesconto ;
	ACTION (lConfirma := .F., oDlgDesconto:End()) PIXEL
	
	ACTIVATE MSDIALOG oDlgDesconto ;
	VALID FTVD_ValDesc(Val(cTipoDesc), nPerDesc, nVlrDesc);
	CENTERED
	
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o valor do desconto quando nao ha interface³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		If nPercDesc > 0 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo a partir do percentual³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc == "BRA"
				If nMvLjTpDes == 0
					nVlrDesc := Round((FTVDT_Total(2) + FTVDT_DscV(2) - nValSol) * nPerDesc / 100, nDecimais )
				Else
					nVlrDesc := oDesconto:TotalValor( FTVDT_Total(2), FTVDT_DscV(2), nPerDesc )
				Endif	
			Else
				nVlrMerc := FTVDT_Total(2) - FTVDT_ImpsV("1",2) + FTVDT_DscV(2)
				nVlrDesc := Round(nVlrMerc*nPerDesc/100,nDecimais)
			EndIf

		Else 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo a partir do valor ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc == "BRA"
				If nMvLjTpDes == 0				
					If nPerDesc == 0 .OR. ( nVlrDescBkp <> nVlrDesc )
						nPerDesc := Round(nVlrDesc*100/(FTVDT_Total(2) +FTVDT_DscV(2)),nDecimais)
						nVlrDescBkp := nVlrDesc
					EndIf
				Else
					If nPerDesc == 0 .OR. ( nVlrDescBkp <> nVlrDesc )
						nPerDesc := oDesconto:TotalPercent( FTVDT_Total(2), FTVDT_DscV(2), nVlrDesc)
						nVlrDescBkp := nVlrDesc
					EndIf
				EndIf	
			Else
				nVlrMerc := FTVDT_Total(2) - FTVDT_ImpsV("1",2) + FTVDT_DscV(2)
				If nPerDesc == 0
					nPerDesc := Round(nVlrDesc*100/nVlrMerc,nDecimais)
				EndIf
			EndIf

		EndIf

	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita as teclas de atalho                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetKeys(.T.)
Endif

If lConfirma 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera o desconto no total apenas se foi informado depois da condicao ³
	//³ de pagamento                                                        ³
	//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
	//³ Verifica se o desconto esta sendo chamado antes ou depois de        ³
	//³ informar a condicao de pagamento                                    ³
	//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
	//³ aDesconto[1] := 0	// Nao tem desconto                             ³
	//³ aDesconto[1] := 1	// Antes da condicao de pagamento               ³
	//³ aDesconto[1] := 2	// Depois da condicao de pagamento              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrAux := 0
	aEval( aPgtos, { |x| nVlrAux += x[2] } )
	
	If nVlrDesc > 0
		If lExibeTela .AND. oPanVA3:lVisibleControl .AND. nVlrAux > 0
			aDesconto[1] := 2	// Depois da condicao de pagamento
		Else
			aDesconto[1] := 1	// Antes da condicao de pagamento
		Endif
	Else
		aDesconto[1] := 0		// Nao tem desconto
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz um bkp do valor de desconto antigo que sera usado na    ³
	//³gravacao do SL2, caso seja uma gravacao de orcamento. nOpc=4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    FTVDSetDescAnt( aDesconto[3] )
	aDesconto[2] := nPerDesc
	aDesconto[3] := nVlrDesc

	If cPaisLoc == "BRA"    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta o valor Total da venda                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDT_Total( 2, FTVDT_Total(2) + FTVDT_DscV(2) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta os valores de desconto (valor e percentual)           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    FTVDT_DscV( 2, nVlrDesc )
	     FTVDT_DscP( 2, nPerDesc )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta o valor Total da venda                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDT_Total( 2, FTVDT_Total(2) - nVlrDesc )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Recalcula o IPI LIQUIDO caso exista desconto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nIpiLiq > 0
			FTVDT_Subtotal( 2, FTVDT_Subtotal(2) - nIpiLiq )
			For nX := 1 to Len( aCols )
				If !aCols[nX, Len(aHeader)+1] .AND. !Empty(aCols[nX, nPosProd])
					If MaFisRet( nX, "IT_VALIPI" ) > 0
						SF4->( DbSetOrder( 1 ) )
						If SF4->( DbSeek( xFilial( "SF4" ) + MaFisRet( nX, "IT_TES" ) ) )
							If SF4->F4_TPIPI == "L"

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Calcula nova base do IPI com o desconto concedido³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								MaFisAlt("IT_BASEIPI", aCols[nX][nPosVlItem] - ( ( aCols[nX][nPosVlItem] * nPerDesc ) / 100 ), nX )
								
								FTVDT_Subtotal( 2, FTVDT_Subtotal(2) + MaFisRet( nX, "IT_VALIPI" ) )
								FTVDT_Total( 2, FTVDT_Total(2) + MaFisRet( nX, "IT_VALIPI" ) )
							Endif
					    EndIf
					Endif
				Endif
			Next nX
			
			MaFisAlt("NF_BASEIPI", FTVDT_Total(2) )
		Endif
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta os valores de desconto (valor e percentual)           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    FTVDT_DscV( 2, nVlrDesc )
	     FTVDT_DscP( 2, nPerDesc )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera o total, pois dentro da funcao FTVDDescPro ira reconstruir³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDT_Total ( 2, 0 )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Proporcionaliza o desconto total nos produtos para que seja realizado³
		//³o recalculo dos impostos variaveis                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDDescPro(nVlrDesc, nVlrMerc)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajusta o valor do SubTotal.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDT_Subtotal (2, FTVDT_Total(2))
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta o array aPgtos, qdo necessario, e atualiza a exibicao das parcelas.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nVlrAux > 0
		aRet := FTVD7CalcPgt( FTVDT_Total(2), "CN", {1,aPgtos[1][1],0,0,Len(aPgtos),30,.T.},,,,,MAFisRet(, "NF_VALSOL") )
		For nX := 1 to Len(aRet)
			aPgtos[nX][2] := aRet[nX][2]
			If lVisuSint .AND. !Empty(aPgtosSint)
				If nX <= Len( aPgtosSint )
					aPgtosSint[nX][3] := TransForm(aRet[nX][2],PesqPict("SL4","L4_VALOR",,nMoedaCor))
				Endif	
			EndIf
		Next nX
		If lVisuSint
			If ValType(oPgtosSint) == "O"
				oPgtosSint:Refresh()
			EndIf
		Else
			If ValType(oPgtos) == "O"
				oPgtos:Refresh()
			EndIf
		EndIf
	Endif	
	If LjAnalisaLeg(22)[1] .AND. nVlrDesc > 0
		IfDescTot(nHdlECF, Str(nVlrDesc, 10, 2))
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta o Valor das Parcelas e o Valor do Troco               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDAjustaTroco()		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o desconto no total foi ajustado manualmente, nao havera    ³
	//³mais controle de desconto por regra nos totais para esta venda.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExibeTela
		FTVdescOff()
	EndIf
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDDetalheºAutor  ³ Vendas Clientes    º Data ³  11/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava as informacoes de detalhe do produto                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ExpL1 - Determina se os impostos variaveis devem ser        º±±
±±º          ³recalculados                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³void FTVDDetalhe()                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDDetalhe(lCalcImpsV, lValidCli, cCpoOrigem)
Local nPosItem		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_ITEM"})][2]		   		// Posicao do numero do item
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]			// Posicao da codigo do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]			// Posicao da Quantidade
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]			// Posicao do Valor unitario do item
Local nPosVlItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]			// Posicao do Valor do item
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]			// Posicao do valor de desconto
Local nPosDtItem	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_ITEM"})		// Posicao do numero do item
Local nPosDtProd	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})	// Posicao do Codigo do produto
Local nPosDtTes		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})		// Posicao do Codigo do TES
Local nPosDtCF		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_CF"})			// Posicao do Codigo do CF 
Local nPosDtBIcm	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_BASEICM"})	// Posicao da Base de ICM
Local nPosDtVIcm	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALICM"})		// Posicao do Valor do ICM
Local nPosDtVIpi	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALIPI" })	// Posicao do Valor do IPI
Local nPosDtVIss 	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALISS" })	// Posicao do Valor do ISS
Local nPosDtTabela	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TABELA" })	// Posicao da Tabela de precos
Local nPosDtDProp	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESCPRO" })	// Posicao do Desconto proporcional
Local nPosDtPrcTab  := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PRCTAB"})		// Posicao do Preco de Tabela
Local nPosDtFrete	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALFRE" })	// Posicao do Valor do frete do item
Local nPosDtSeguro 	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_SEGURO"})		// Posicao do Valor do Seguro do item
Local nPosDtDespesa	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESPESA"})	// Posicao do Valor das desepesas acessorias do item
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_RESERVA"})	// Posicao do codigo da reserva
Local nPosDtLojaRes	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOJARES"})	// Posicao do Loja da reserva
Local nPosDtOrcRes 	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_ORCRES" })	// Posicao do orcamento da reserva
Local nPosDtEmpRes 	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_EMPRES" })	// Posicao do codigo da empresa da reserva
Local nPosDtFilRes 	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_FILRES" })	// Posicao do codigo da filial da empresa da reserva
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCAL" })		// Posicao do local (armazem)
Local nPosNSerie   	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_NSERIE" })	// Posicao do Numero de serie
Local nPosLoteCTL  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOTECTL" })	// Posicao do Sub Lotermazem)
Local nPosNLote    	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_NLOTE" })		// Posicao do Lote            
Local nPosLocaliz  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCALIZ"})	// Posicao do Localizacao    
Local nPosValePre  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALPRE"})	// Posicao do Vale Presente
Local nPosTurno	 	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TURNO"})						// Posicao do codigo da reserva
Local nPos			:= 0							  													// Auxiliar para localizacao em arrays
Local cTesPad		:= ""																				// Codigo do Tes de saida
Local cEstado 		:= SuperGetMv("MV_ESTADO")			       									   		// Identifica o estado da empresa//filial
Local lLinOk        := .F.                 			   											   		// Identifica se a funcao foi chamada pela LINOK ou pela DELOK.
Local nMoedaPrv		:= 0																		   		// Moeda da tabela de preco selecionada
Local cTesSai		:= SuperGetMV("MV_TESSAI",,"501")											   		// Pega do parametro o TES padrao para saida
Local cTesInt		:= ""																				// Codigo do Tes de saida
Local nPrecoTab		:= 0																				// Varivel para armazenar o preco da tabela
Local lAlterProd	:= .F.																				// Indica que eh alteracao do produto
Local cTurnoPad		:= SuperGetMv("MV_LJTURNO",,"M")                                                    // Pega o turno padrao
Local aDadosCfo     	:= {}
Local nRecSF4			:= 0	
Local lCalcIPI      	:=  .T.
Local lIntGC			:= Iif(lAutoExec .AND. (SuperGetMV("MV_VEICULO",,"N")) == "S" .AND. SL1->(FieldPos("L1_ORIGEM")) > 0 .AND. ValType(aTesConces) == "A",.T.,.F.) //esta integrado com GC
Local lTesConces		:= .F.

Default lCalcImpsV := .T.                              											  		// Determina se os impostos variaveis devem ser recalculados 
Default lValidCli  := .F. 
Default cCpoOrigem := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento da funcao que podera ser chamada pela LinOk() ³
//³A funcao &(Readvar()) nao pode ser executada n LinOk().  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ("FTVDLinOk" $ ProcName(1)) .OR. ("FTVDValDel" $ ProcName(1)) .OR. ("LINHAOK" $ ProcName(4))
	lLinOk	:= .T.
Endif	
																
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .AND. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .AND. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .AND. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiona os arquivos para a rotina                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB1->(DbSetOrder( 1 ))
SB1->(DbSeek( xFilial("SB1") + aCols[n][nPosProd] ))

SB0->(DbSetOrder( 1 ))
SB0->(DbSeek( xFilial("SB0") + aCols[n][nPosProd] ))

If lIntGC .AND. Len(aTesConces) > 0	// Integração ativada
	cTesPad := aTesConces[n]
	If !Empty(cTesPad) .AND. SF4->(DbSeek(xFilial("SF4")+cTesPad)) // Verifica se a TES existe
		lTesConces := .T.
	EndIf	
EndIf
If (lIntGC	.AND. !lTesConces) .OR. (!lIntGC	 .AND. !lTesConces) 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametro da funcao MaTesInt               ³
	//³ExpN1 = Documento de 1-Entrada / 2-Saida   ³
	//³ExpC1 = Tipo de Operacao Tabela "DF" do SX5³
	//³ExpC2 = Codigo do Cliente ou Fornecedor    ³
	//³ExpC3 = Codigo do gracao E-Entrada         ³
	//³ExpC4 = Tipo de Operacao E-Entrada         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTesInt := MaTesInt( 2	,"01"				,M->LQ_CLIENTE,M->LQ_LOJA,;
						 "C",aCols[n][nPosProd]	,NIL)
								 
	If !Empty(cTesInt)
		cTesPad := cTesInt
	Else
		//Tratamento ExecAuto: Se TES informada, considera TES recebida 
		If lAutoExec .AND. !(n > Len(aColsDet)) .AND. !Empty(aColsDet[n][nPosDtTes])
			cTesPad := aColsDet[n][nPosDtTes]
		Else
			cTesPad := If( Empty( RetFldProd( SB1->B1_COD,"B1_TS" ) ), cTesSai, RetFldProd( SB1->B1_COD,"B1_TS" ) )
		EndIf
	Endif	
EndIf
SA1->(DbSetOrder( 1 ))
SA1->(DbSeek( xFilial("SA1") + M->LQ_CLIENTE + M->LQ_LOJA ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o produto ja esta no array de detalhes                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPos := If( n>Len(aColsDet), nPos:=0, nPos:=n )
If nPos == 0  
	
	SF4->(DbSeek(xFilial("SF4")+cTesPad))
	
	If !(MafisFound())
		lCalcIPI    := Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_VALIPI"})	 > 0
	
		MaFisIni( M->LQ_CLIENTE, M->LQ_LOJA, "C" , "S" , ;
		          NIL          , NIL        , NIL , .F., ;
		          "SB1"        , "FATA701"  , NIL , NIL, ;
		          NIL          , NIL        , NIL , NIL, ;
  		          NIL          , NIL        , NIL , lCalcIPI)
	EndIf

	aAdd( aColsDet, Array( Len(aHeaderDet)+1 ) )
	nPos	:= Len( aColsDet )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando for inclusao de um novo item chama a funcao MafisAdd              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conforme não-conformidade do chamado SDIPFM                              ³
	//³ Foi necessario inserir esta consistencia pois o sistema estava chamando  ³
	//³ MaFisIniLoad apos alterar o cliente, sendo que ainda não havia nenhum    ³
	//³ item digitado na getdados. Desta forma preenchia os arrays da MATXFIS    ³
	//³ com informações da TES referente ao parâmetro MV_TESSAI, cujo codigo     ³
	//³ de TES não era cadastrado automaticamente pelo sistema com campo         ³
	//³ F4_IPI como NAO. Apos informar um produto, como o sistema ja havia feito ³
	//³ o MAFISINILOAD do primeiro com com TES incorreta, nao executava          ³
	//³ novamente.                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If n > 1			
		MaFisIniLoad(	n							,;	//Numero do Item no Acols
						{aCols[n][nPosProd]			,;	//IT_PRODUTO
						cTesPad						,; 	//IT_TES
						SB1->B1_CODISS				,; 	//IT_CODISS
						aCols[n][nPosQuant]			,;	//IT_QUANT
						""							,; 	//IT_NFORI
						""							,; 	//IT_SERIORI
						SB1->(RecNo())				,;	//IT_RECNOSB1
						SF4->(RecNo())				,;	//IT_RECNOSF4
						0  							}) 	//IT_RECORI
		
		
		MaFisLoad("IT_VALMERC"	,aCols[n][nPosVlItem] + IIf(cPaisLoc == "BRA", aCols[n][nPosValDesc], 0)	, n) 
		MaFisLoad("IT_PRCUNI"	,aCols[n][nPosVlUnit] , n)        
		MaFisLoad("IT_DESCONTO"	,aCols[n][nPosValDesc], n)
		MaFisLoad("IT_FRETE"	,0	,n)			
		MaFisLoad("IT_SEGURO"	,0	,n)
		MaFisLoad("IT_DESPESA"	,0	,n)			
	
		MaFisRecal("",n)
		
		MaFisEndLoad(n,2)	 
	EndIf

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao MaFisAlt somente quando for alteracao de algum produto.   ³
	//³ Cuidado com a alteracao destas linhas pois afeta diretamente quando eh   ³
	//³ utilizado descontos no item e total dos produtos                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	cTesPad := IIf("LR_PRODUTO" $ ReadVar() .OR. "LQ_CLIENTE" $ ReadVar(),cTesPad,aColsDet[nPos][nPosDtTes])
	
	SF4->(DbSeek(xFilial("SF4")+cTesPad))
	
   	nRecSF4	:= SF4->( RecNo() )
   	
	If lAutoExec .or. n == 1 
		
		If lAutoExec .And. !(MafisFound())
		
			lCalcIPI    := Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_VALIPI"})	 > 0
		
			MaFisIni( M->LQ_CLIENTE, M->LQ_LOJA, "C" , "S" , ;
			          NIL          , NIL        , NIL , .F., ;
			          "SB1"        , "FATA701"  , NIL , NIL, ;
			          NIL          , NIL        , NIL , NIL, ;
	  		          NIL          , NIL        , NIL , lCalcIPI)
		EndIf
		
		
		If !Empty(aCols[n][nPosProd])
			MaFisIniLoad(	n							,;	//Numero do Item no Acols
							{aCols[n][nPosProd]			,;	//IT_PRODUTO
							cTesPad						,; 	//IT_TES
							SB1->B1_CODISS				,; 	//IT_CODISS
							aCols[n][nPosQuant]			,;	//IT_QUANT
							""							,; 	//IT_NFORI
							""							,; 	//IT_SERIORI
							SB1->(RecNo())				,;	//IT_RECNOSB1
							nRecSF4						,;	//IT_RECNOSF4
							0  							}) 	//IT_RECORI
		EndIf
			
		
	EndIf
 	If MaFisFound("IT",n) .AND. ( lCalcImpsV .OR. cPaisLoc == "BRA" )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³A funcao FTVDTotImpsV() eh chamada nesse ponto para que o os impostos do produto anterior ³
		//³sejam subtraidos do array com o total dos impostos variaveis...                          ³
		//³A funcao InInCallStack verifica se a rotina FTVDDetalhe foi acionada a partir da troca de ³
		//³tabela de precos (FTVDTabela)                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc <> "BRA" .AND.;
			( (ReadVar() $ "M->LR_PRODUTO|M->LR_QUANT|M->LR_VRUNIT|M->LR_VLRITEM|M->LR_DESC|M->LR_VALDESC" .AND. FTVDT_DscV(2) == 0) .OR.;
			IsInCallStack("FTVDTabela") )
		   	FTVDTotImpsV(n,4)
		EndIf

 		If "LR_PRODUTO" $ ReadVar()
	 		lAlterProd	:= .T.    
			MaFisAlt("IT_PRODUTO"	,If("LR_PRODUTO"$ReadVar(), if(!lLinOk,IIf(!lValidCli,&(ReadVar()),aCols[n][nPosProd]),aCols[n][nPosProd])	,aCols[n][nPosProd])	,n)
		ElseIf "LR_QUANT" $ ReadVar()
	 		lAlterProd	:= .T.
			MaFisAlt("IT_QUANT"		,If("LR_QUANT"	$ReadVar()	,If(!lLinOk,&(ReadVar()),aCols[n][nPosQuant])	,aCols[n][nPosQuant])	,n)
		ElseIf "LR_VRUNIT" $ ReadVar()
			MaFisAlt("IT_PRCUNI"	,If("LR_VRUNIT"	$ReadVar()	,If(!lLinOk,&(ReadVar()),aCols[n][nPosVlUnit]),aCols[n][nPosVlUnit])	,n)
		ElseIF "LR_VALDESC" $ ReadVar()
			aCols[n][nPosValDesc] := If(!lLinOk,&(ReadVar()),aCols[n][nPosValDesc])
			MaFisAlt("IT_DESCONTO"	, aCols[n][nPosValDesc], n)
		ElseIF "LR_DESC" $ ReadVar()
			MaFisAlt("IT_DESCONTO"	, aCols[n][nPosValDesc], n)
		Endif
		If !("LR_VALDESC" $ ReadVar()) .AND. !("LR_DESC" $ ReadVar())
			MaFisAlt("IT_DESCONTO", aCols[n][nPosValDesc], n)
		Endif
		
		MaFisAlt("IT_TES", 	If("LR_PRODUTO" $ ReadVar(),cTesPad,aColsDet[nPos][nPosDtTes]),n)
		MaFisAlt("IT_RECNOSF4",nRecSF4,n)
		
		If SB1->(FieldPos("B1_IPI")) > 0		
			MaFisAlt("IT_ALIQIPI",SB1->B1_IPI,n)
		EndIf

		MaFisAlt("IT_PRCUNI",	If("LR_VLRITEM"$ReadVar(),If(!lLinOk,&(ReadVar()),aCols[n][nPosVlItem]+aCols[n][nPosValDesc]),aCols[n][nPosVlItem]+aCols[n][nPosValDesc]),n)
		MaFisAlt("IT_VALMERC",	If("LR_VLRITEM"$ReadVar(),If(!lLinOk,&(ReadVar()),aCols[n][nPosVlItem]+aCols[n][nPosValDesc]),aCols[n][nPosVlItem]+ aCols[n][nPosValDesc]),n)
		MaFisLoad("IT_DESCONTO"	,aCols[n][nPosValDesc], n)
		MaFisLoad("IT_FRETE"	,0	,n)			
		MaFisLoad("IT_SEGURO"	,0	,n)
		MaFisLoad("IT_DESPESA"	,0	,n)			
	
		MaFisRecal("",n)		
	Endif
	
Endif

aColsDet[nPos][nPosDtItem] 	    := aCols[n][nPosItem]
aColsDet[nPos][nPosDtProd] 	    := aCols[n][nPosProd]
aColsDet[nPos][nPosDtTes]	 	 := If(Empty(aColsDet[nPos][nPosDtTes]),cTesPad,IIf("LR_PRODUTO" $ ReadVar() .OR. "LQ_CLIENTE" $ ReadVar(),cTesPad,aColsDet[nPos][nPosDtTes]))

If cPaisLoc=="BRA"		
 	Aadd(aDadosCfo,{"OPERNF","S"})
 	Aadd(aDadosCfo,{"TPCLIFOR",SA1->A1_TIPO})
 	Aadd(aDadosCfo,{"UFDEST",SA1->A1_EST})
 	Aadd(aDadosCfo,{"INSCR", SA1->A1_INSCR})
	If SA1->(FieldPos("A1_CONTRIB")) > 0 		 	
		Aadd(aDadosCfo,{"CONTR", SA1->A1_CONTRIB})
	EndIf	
	aColsDet[nPos][nPosDtCF]	 := MaFisCfo(,SF4->F4_CF,aDadosCfo)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza CFO de devido a nao correspondencia do CFO estadual  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Left(aColsDet[nPos][nPosDtCF],4) == "6405"
		aColsDet[nPos][nPosDtCF] := "6404"+SubStr(aColsDet[nPos][nPosDtCF],5,Len(aColsDet[nPos][nPosDtCF])-4)
	Endif	
Else 		
	aColsDet[nPos][nPosDtCF]	:= If(MaFisFound("IT",n),MaFisRet(n,"IT_CF"),aColsDet[nPos][nPosDtCF])
Endif

If cPaisLoc == "BRA"
   If MaFisFound("IT",n)
		If nPosDtVIpi > 0
			aColsDet[nPos][nPosDtVIpi]	:= MaFisRet(n,"IT_VALIPI")
		EndIf
		aColsDet[nPos][nPosDtBIcm]	:= MaFisRet(n,"IT_BASEICM")
		aColsDet[nPos][nPosDtVIcm]	:= MaFisRet(n,"IT_VALICM")
		aColsDet[nPos][nPosDtVIss]  := MaFisRet(n,"IT_VALISS")
   Endif   
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a busca do Armazem somente quando se digita o codigo³
//³do produto.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( "M->LR_PRODUTO" $ Readvar() .And. cCpoOrigem == "M->LR_PRODUTO")
	aColsDet[nPos][nPosDtLocal]	    := Iif(Empty(SB1->B1_COD),aColsDet[nPos][nPosDtLocal],RetFldProd( SB1->B1_COD,"B1_LOCPAD"))  
EndIf                        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para localizacoes, somente zera o desconto quando for alteracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA" .OR. lCalcImpsV	
	aColsDet[nPos][nPosDtDProp]	    := 0 //*** Implementar o desconto proporcional
EndIf

If IsInCallStack("FTVDTabela") .OR. Empty(aColsDet[nPos][nPosDtTabela])
	aColsDet[nPos][nPosDtTabela]  := cTabPad
	cTabPreco := cTabPad
Else
	cTabPreco := aColsDet[nPos][nPosDtTabela]
EndIf

If lCenVenda
	If !Empty(aCols[n][nPosProd])
		FTVDxeValPre (@nPrecoTab, aCols[n][nPosProd], M->LQ_CLIENTE, M->LQ_LOJA)
		aColsDet[nPos][nPosDtPrcTab]	:= nPrecoTab
	EndIf
Else
	If SB0->(FieldPos("B0_MOEDA" + cTabPreco)) > 0
		nMoedaPrv := Max(&("SB0->B0_MOEDA" + cTabPreco),1)
		aColsDet[nPos][nPosDtPrcTab]	:= A410Arred(xMoeda(&("SB0->B0_PRV" + cTabPreco),nMoedaPrv,nMoedaCor,dDataBase,nDecimais+1,,nTxMoeda),"L2_PRCTAB")
	Else
		If aColsDet[nPos][nPosDtPrcTab] == NIL .OR. lAlterProd .OR. IsInCallStack("FTVDTabela")
			aColsDet[nPos][nPosDtPrcTab]	:= SB0->&("B0_PRV"+cTabPreco)
		EndIf	
	EndIf
Endif

If aColsDet[nPos][Len(aColsDet[nPos])] == NIL
   aColsDet[nPos][Len(aColsDet[nPos])] := .F.
EndIf   
aColsDet[nPos][nPosDtFrete]	    := If(MaFisFound("IT",n),MaFisRet(n,"IT_FRETE"),Nil)
aColsDet[nPos][nPosDtSeguro]	:= If(MaFisFound("IT",n),MaFisRet(n,"IT_SEGURO"),Nil)
aColsDet[nPos][nPosDtDespesa]	:= If(MaFisFound("IT",n),MaFisRet(n,"IT_DESPESA"),Nil)
aColsDet[nPos][nPosDtReserva]	:= If(Empty(aColsDet[nPos][nPosDtReserva]),Space(TamSx3("L2_RESERVA")[1]),aColsDet[nPos][nPosDtReserva])
aColsDet[nPos][nPosDtLojaRes]	:= If(Empty(aColsDet[nPos][nPosDtLojaRes]),Space(TamSx3("L2_LOJARES")[1]),aColsDet[nPos][nPosDtLojaRes])
aColsDet[nPos][nPosDtOrcRes]	:= If(Empty(aColsDet[nPos][nPosDtOrcRes]),Space(TamSx3("L2_ORCRES")[1]),aColsDet[nPos][nPosDtOrcRes])
aColsDet[nPos][nPosDtFilRes]	:= If(Empty(aColsDet[nPos][nPosDtFilRes]),Space(TamSx3("L2_FILRES")[1]),aColsDet[nPos][nPosDtFilRes])
aColsDet[nPos][nPosDtEmpRes]	:= If(Empty(aColsDet[nPos][nPosDtEmpRes]),Space(TamSx3("L2_EMPRES")[1]),aColsDet[nPos][nPosDtEmpRes])

//Campos da aColsDet que sao alterados durante o processamento
aColsDet[nPos][nPosNSerie]		:= If( Empty(aColsDet[nPos][nPosNSerie]),Space(TamSx3("L2_NSERIE")[1]),aColsDet[nPos][nPosNSerie])
aColsDet[nPos][nPosLoteCTL]	    := If( Empty(aColsDet[nPos][nPosLoteCTL]),Space(TamSx3("L2_LOTECTL")[1]),aColsDet[nPos][nPosLoteCTL])
aColsDet[nPos][nPosNLote]		:= If( Empty(aColsDet[nPos][nPosNLote]),Space(TamSx3("L2_NLOTE")[1]),aColsDet[nPos][nPosNLote])
aColsDet[nPos][nPosLocaliz]	    := If( Empty(aColsDet[nPos][nPosLocaliz]),Space(TamSx3("L2_LOCALIZ")[1]),aColsDet[nPos][nPosLocaliz])

If nPosValePre > 0
	aColsDet[nPos][nPosValePre]	:= If( Empty(aColsDet[nPos][nPosValePre]),Space(TamSx3("L2_VALEPRE")[1]),aColsDet[nPos][nPosValePre])
EndIf
If nPosTurno > 0 .AND. LJAnalisaLeg(47)[1]
	If Empty(aColsDet[nPos][nPosTurno])
		M->LR_TURNO 				:= cTurnoPad
		aColsDet[nPos][nPosTurno] 	:= cTurnoPad
	EndIf	
EndIf

// Valoriza os campos de impostos no aColsDet e atualiza interface com o usuario...
If lCalcImpsV .AND. cPaisLoc <> "BRA" .AND. !aTail(aCols[nPos])
	FTVDRecalImp(nPos,3)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjFrete   ºAutor  ³ Vendas Clientes     º Data ³  16/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Solicita ao usuario as informacoes do frete.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1: Opcao para utilizacao na tela                        º±±
±±º          ³ ExpC1: Guarda o ultimo tipo de frete usado                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDFrete( nOpc )

Local nX			:= 0								// Contador
Local nItem         := 0								// Quantidade de campos auxiliares utilizados
Local aCampos	 	:= {}								// Array com os campos para o Msmget
Local aFolders		:= { STR0020, STR0021, STR0022 }	// "Transporte"###"Dados Complementares"###"Valores"
Local aDadosFrete	:= {}								// Array com os dados do frete
Local aCpoDefault	:= {}								// Array com os campos padrões tratados
Local aCpoUser		:= {}								// Array com os campos de usuário que serão tratados
Local lContinua		:= .F.								// Variável para controlar se o usuário clicou em OK
Local lAltDados 	:= .T.								// Variavel para o controle da alteracao da enchoice com os dados do frete
Local aButtons      := {}								// Array com os botões exibidos na EnchoiceBar
Local oDlgFrete		:= Nil								// Objeto DIALOG usado na tela do frete
Local oEncFrete 	:= Nil								// Objeto ENCHOICE usado na tela do frete
Local nFrete	:= M->LQ_FRETE							// Valor M->LQ_FRETE para verificar se o valor foi alterado
Local nDespesa	:= M->LQ_DESPESA						// Valor M->LQ_DESPESA para verificar se o valor foi alterado
Local nSeguro	:= M->LQ_SEGURO							// Valor M->LQ_SEGURO para verificar se o valor foi alterado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura da array aCamposAux                                ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ [01] - Nome do campo                                         ³
//³ [02] - Folder                                                ³
//³ [03] - Combo box                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao MaFisAlt quando for alteracao de algum produto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCamposAux	:= { { 	"LQ_TRANSP"		, 1, NIL, 1 }	,;
						  { "LQ_ENDCOB"		, 1, NIL, 2 }	,;
						  { "LQ_BAIRROC"	, 1, NIL, 3 }	,;
						  { "LQ_MUNC"		, 1, NIL, 4 }	,;
						  { "LQ_CEPC"		, 1, NIL, 5 }	,;
						  { "LQ_ESTC"		, 1, NIL, 6 }	,;
						  { "LQ_ENDENT"		, 1, NIL, 7 }	,;
						  { "LQ_BAIRROE"	, 1, NIL, 8 }	,;
						  { "LQ_MUNE"		, 1, NIL, 9 }	,;
						  { "LQ_CEPE"		, 1, NIL, 10 }	,;
						  { "LQ_ESTE"		, 1, NIL, 11 }	,;
						  { "LQ_VOLUME"		, 2, NIL, 12 }	,;
						  { "LQ_ESPECIE"	, 2, NIL, 13 }	,;
						  { "LQ_MARCA" 		, 2, NIL, 14 }	,;
						  { "LQ_NUMERO"		, 2, NIL, 15 }	,;
						  { "LQ_PLIQUI"		, 2, NIL, 16 }	,;
						  { "LQ_PBRUTO"		, 2, NIL, 17 }	,;
						  { "LQ_TPFRET"		, 2, "1=CIF;2=FOB", 18 },;
						  { "LQ_PLACA"		, 2, NIL, 19 }	,;
						  { "LQ_UFPLACA"	, 2, NIL, 20 }	,;
						  { "LQ_FRETE"		, 3, NIL, 21 }	,;
						  { "LQ_SEGURO"		, 3, NIL, 22 }	,;
						  { "LQ_DESPESA"	, 3, NIL, 23 } }
						  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o parametro nOpc nao for informado serah inicializado com 3 (inclusao)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT	 nOpc 			:= 3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita as teclas de atalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDSetKeys( .F. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita as teclas de atalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOldTpFrete := M->LQ_TPFRET

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a variavel nItem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nItem := Len( aCamposAux )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa o ponto de entrada para o tratamento dos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "FTVD7006", .F., .F. )
	aCpoUser := ExecBlock( "FTVD7006", .F., .F. )

	If ValType( aCpoUser ) == "A"
		For nX := 1 To Len( aCpoUser )
			If aScan( aCamposAux, { |x| AllTrim( Upper( x[1] ) ) == AllTrim( Upper( aCpoUser[nX][1] ) ) } ) == 0
			    If Len( aCpoUser[nX] ) == 2
					AAdd( aCamposAux, { aCpoUser[nX][1], aCpoUser[nX][2], NIL, ( nItem += 1 ) } )
				Else 
					AAdd( aCamposAux, { aCpoUser[nX][1], aCpoUser[nX][2], aCpoUser[nX][3], ( nItem += 1 ) } )
				EndIf
			Endif
		Next nX	   

		aCamposAux := aSort( aCamposAux,,, { |x, y| StrZero( x[2], 2, 0 ) + StrZero( x[4], 2, 0 ) < StrZero( y[2], 2, 0 ) + StrZero( y[4], 2, 0 ) } )
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao MaFisAlt quando for alteracao de algum produto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len( aCamposAux )
	SX3->( DbSetOrder( 2 ) )

	If SX3->( DbSeek( PadR( aCamposAux[nX][1], 10 ) ) )
		ADD FIELD aCampos TITULO X3TITULO() CAMPO SX3->X3_CAMPO ;
		TIPO SX3->X3_TIPO TAMANHO SX3->X3_TAMANHO DECIMAL SX3->X3_DECIMAL ;
		VALID FTVDExecGatilhos() PICTURE PesqPict( "SLQ", SX3->X3_CAMPO ) NIVEL 1 F3 SX3->X3_F3 ;
		BOX aCamposAux[nX][3] FOLDER aCamposAux[nX][2]WHEN &(SX3->X3_WHEN) 

 

		If M->&( SX3->X3_CAMPO ) == Nil
			M->&( SX3->X3_CAMPO ) := CriaVar( SX3->X3_CAMPO )
		Endif

		AAdd( aDadosFrete, { SX3->X3_CAMPO, M->&( SX3->X3_CAMPO ) } )
	Endif
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os dados de entrega. Pega o default do cadastro de clientes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDefault := {	"ENDCOB"	, "BAIRROC"	, "MUNC"	, "CEPC",;
					"ESTC"		, "ENDENT"	, "BAIRROE"	, "MUNE",;
					"CEPE"		, "ESTE" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se não for a primeira vez que entra nos dados do frete³
//³ Mantem as informacoes digitadas anteriormente         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len( aCamposAux )
	If SA1->( FieldPos( "A1_" + AllTrim( Substr( aCamposAux[nX][1], 4, 7 ) ) ) ) > 0
		If Empty( M->&( aCamposAux[nX][1] ) )
			M->&( aCamposAux[nX][1] ) := &( "SA1->A1_" + AllTrim( Substr( aCamposAux[nX][1], 4, 7 ) ) )
		Endif
	Endif
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variavel para controle de alteracao na enchoice e ³
//³ getdados. Quando for um orcamento criado pela rotina de³
//³ reserva nao poderah permitir alteracoes nos dados.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lAltDados := !( nOpc == 4 .AND. !Empty( SL1->L1_ORCRES ) .AND. !Empty( SL1->L1_FILRES ))

AAdd( aButtons, { "WEB", { || fGeoWizard( "SLQ", M->LQ_CLIENTE + M->LQ_LOJA, { "M->LQ_ENDENT", "M->LQ_MUNE", "M->LQ_ESTE", "M->LQ_CEPE", "M->LQ_BAIRROE" }, { || CodGeoRev( aCoor )[6] <> M->LQ_CEPE } ) }, STR0039, STR0039 } )//"Geoprocessamento"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a tela para interface com usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFrete TITLE STR0023 FROM 0,0 TO 285,631 OF oDlgVA PIXEL //"Frete"

oEncFrete := MsMGet():New( "SLQ"	, NIL, IIF( !lAltDados, 2, nOpc )	, NIL	,;
							NIL		, NIL, NIL							, NIL	,;
							NIL		, NIL, NIL							, NIL	,;
							NIL		, NIL, NIL							, NIL	,;
							NIL		, NIL, NIL							, .T.	,;
							aCampos	, aFolders )

ACTIVATE DIALOG oDlgFrete CENTERED ON INIT EnchoiceBar( oDlgFrete, { || ( lContinua := .T., oDlgFrete:End() ) }, { || ( oDlgFrete:End() ) },, aButtons )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz os tratamentos das informacoes do frete³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua
    If nOpc == 3
		aAcrescimo[1] := 0					// Valor do acrescimo
		aAcrescimo[2] := 0					// Percentual do acrescimo
		M->LQ_JUROS   := 0 
	EndIf

	//Se o inicializador padrao for uma letra (C ou F), gravamos 1 ou 2, pois toda rotina espera esses valores
	If M->LQ_TPFRET == "S"
		M->LQ_TPFRET := "0"
	ElseIf M->LQ_TPFRET == "C"
		M->LQ_TPFRET := "1"
	ElseIf M->LQ_TPFRET == "F"
		M->LQ_TPFRET := "2"
	EndIf
	
	//Define o tipo de frete padrão como "FOB", caso não tenha sido informado e haja valores de frete, despesa ou seguro.
	If Empty(M->LQ_TPFRET)
		If M->LQ_FRETE + M->LQ_DESPESA + M->LQ_SEGURO > 0
			M->LQ_TPFRET := "2"
		EndIf
	EndIf 
	
	If MaFisFound("NF") 
		If M->LQ_TPFRET == "0" //Forço a atualização do tipo de frete quando igual a "Sem frete"
			MafisAlt("NF_TPFRETE", "S")		
		ElseIf MafisRet(Nil,"NF_TPFRETE") == "S"	//Caso ja tenha feito a alteração e jude para outro tipo, limpo, pois a verificação e feita no moento do recalculo fiscal no LOJA701C
			MafisAlt("NF_TPFRETE", "")			
		EndIf
	EndIf
	
	For nX := 1 To Len( aDadosFrete )
		aDadosFrete[nX][2] := M->&( aDadosFrete[nX][1] )
	Next nX
	//Verifica se ocorreu alguma mudanca de valores em frete, despesa ou seguro.
	If nOpc == 4 .AND. ((nFrete <> M->LQ_FRETE) .OR. (nDespesa <> M->LQ_DESPESA) .OR. (nSeguro <> M->LQ_SEGURO))
		lFreteAlt := .T.
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se foi cancelada a tela restaura as informacoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len( aDadosFrete )
		M->&( aDadosFrete[nX][1] ) := aDadosFrete[nX][2]
	Next nX
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita as teclas de atalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDSetKeys( .T. )

Return ( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDTabela ºAutor  ³ Vendas Clientes    º Data ³  18/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define a tabela de preco que sera utilizada                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³void FTVDTabela()                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDTabela()
Local cSvAlias 		:= Alias()					// Area original
Local nSvRecno 		:= Recno()                	// Recno da area
Local nX 			:= 0						// Usada em lacos For...Next
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESC"})][2]		// Posicao do percentual de desconto
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]	// Posicao do valor de desconto
Local nTabela 		:= 1						// Tabela selecionada no browse
Local aTabelas 		:= {}						// Array com as informacoes do TCBROWSE
Local bTabDlbClick	:= {|| }					// Evento do double click 
Local lContinua 	:= .F.						// Indica se continua a execucao da funcao
Local lTrcMoeda     := SuperGetMV("MV_TRCMOED",,.T.)											// Indica se permite escolha de moeda
Local lLJ7043		:= FindFunction("U_FTVD7043")	// Ponto de entrada para validar a tabela de preco selecionada
Local lLJ7044		:= FindFunction("U_FTVD7044")	// Ponto de entrada para filtrar as tabelas de preco 
Local oDlgTabela								// Objeto dialog principal
Local oTabelas									// Objeto Browse com a listagem de tabelas
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]		// Posicao do Valor unitario do item
Local nMoedaPrv     := 1						// Moeda do Preco de Venda
Local cTabAnt		:= cTabPad					// Guarda a Tabela de preco anterior 
Local xRet                                      // Retorno dos pontos de entrada
Local lVAssConc     := FTVDVassConc()				// Indica se o cliente utiliza a Vda Assistida Concomitante
Local nPrecoTab		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verica Permissões do Usuário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(ChkPsw( 32 ))
	Return .F.
Endif

          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array aTabelas                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lCenVenda
DbSelectArea("SB0")
DbSetOrder(1)	// Filial + Cod
If DbSeek( xFilial("SB0") + aCols[n][nPosProd] )
	For nX := 1 to 9	    
	    If lLJ7044
	       xRet := U_FTVD7044(nX)
		   If ValType(xRet) == "L"							
		      If !xRet
		          Loop
		      Endif   
	       Endif	       
	    Endif
	    
		DbSelectArea("SX3")
		DbSetOrder(2)
		// Checar se o campo da tabela de preços esta 'usado' e o nivel do usuario permite ver o campo
		If DbSeek( PadR("B0_PRV"+Str(nX,1,0),10," ") ) .AND. X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
			If Empty(SB0->&("B0_DATA"+Str(nX,1,0))) .OR. SB0->&("B0_DATA"+Str(nX,1,0)) >= dDatabase
				aAdd( aTabelas, { StrZero(nX,2,0), SB0->&("B0_PRV"+Str(nX,1,0)) } )
				If cPaisLoc <> "BRA"
				   AAdd(aTabelas[Len(aTabelas)],Capital(SuperGetMV("MV_MOEDA"+LTrim(Str(Max(SB0->&("B0_MOEDA"+Str(nX,1,0)),1))))))   
				EndIf
			Endif
		Endif
	Next nX
Endif
EndIf

If Len(aTabelas) > 0 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita as teclas de atalho                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetKeys(.F.)

	DEFINE MSDIALOG oDlgTabela TITLE STR0024	FROM 0,0 TO 14.5,35 OF oDlgVA //"Tabela de Preços"
	
	oTabelas := TCBROWSE():New(5,5,100,100, Nil, Nil, {30,30}, oDlgTabela, Nil, Nil, Nil, Nil, ;
	bTabDlbClick,,,,,,,,, .T. )
	
	oTabelas:SetArray( aTabelas )
	ADD COLUMN TO oTabelas HEADER STR0025 	OEM DATA {|| aTabelas[oTabelas:nAt,1] } SIZE 30 PIXELS //"Tabela"
	ADD COLUMN TO oTabelas HEADER STR0026 	OEM DATA {|| Transform(aTabelas[oTabelas:nAt,2],PesqPict("SB0","B0_PRV1")) } SIZE 30 PIXELS //"Preço"
	If cPaisLoc <> "BRA"
	   ADD COLUMN TO oTabelas HEADER STR0032 OEM DATA {|| aTabelas[oTabelas:nAt,3] } SIZE 30 PIXELS //"Moeda"
	EndIf
	oTabelas:nFreeze := 1
	
	DEFINE SBUTTON FROM 006,108 TYPE 1 ACTION (lContinua := .T. , nTabela := Val(aTabelas[oTabelas:nAt,1]) , ;
	                                           oDlgTabela:End()) ENABLE OF oDlgTabela
	DEFINE SBUTTON FROM 020,108 TYPE 2 ACTION (oDlgTabela:End()) ENABLE OF oDlgTabela

	ACTIVATE MSDIALOG oDlgTabela CENTERED

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita as teclas de atalho                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetKeys(.T.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada para validar a tabela de preco selecionada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua .AND. lLJ7043
	xRet := U_FTVD7043(nTabela)
	If ValType(xRet) == "L"							
		lContinua := xRet							
	Endif
Endif

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta a variavel que indica a tabela padrao                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTabPad := Str( nTabela, 1, 0 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e permitido tabela de preco zerada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (LJAnalisaLeg(2)[1] .AND. (&("SB0->B0_PRV"+cTabPad)) == 0)
		If !isBlind()     
			LjMsgLeg(LjAnalisaLeg(2))			
		EndIf		
		cTabPad := cTabAnt
    Else
		If lVAssConc
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ No caso de venda concomitante nao altera o valor do item que ja ³
			//³ foi registrado e somente os proximos a serem registrados 		³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !isBlind()     
				MsgAlert(STR0049+Chr(13)+STR0050)	//"Para a venda concomitante a mudanca de preco "##"somente influenciara no registro do próximo item"
			Else
				ConOut(STR0049+Chr(13)+STR0050)	//"Para a venda concomitante a mudanca de preco "##"somente influenciara no registro do próximo item"
			EndIf			
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acerto das colunas da aCols                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[n][nPosVlUnit] 	:= &("SB0->B0_PRV"+cTabPad)
			aCols[n][nPosDesc]		:= 0
			aCols[n][nPosValDesc]	:= 0

			If lTrcMoeda .AND. !lCenVenda
			   nMoedaPrv := Max(&("SB0->B0_MOEDA" + cTabPad),1)
			   aCols[n][nPosVlUnit]	:= Round(xMoeda(&("SB0->B0_PRV" + cTabPad), nMoedaPrv, nMoedaCor, dDataBase ,;
			                                         nDecimais+1, NIL, nTxMoeda), nDecimais)
			EndIf   				
			FTVDDefTab(.T.)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama a FTVDVlItem para acerto dos totais na tela                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDVlItem()
		EndIf	
	EndIf
Endif

If !Empty(cSvAlias)
	DbSelectArea(cSvAlias)
	DbGoto(nSvRecno)
EndIf

cTabPad := cTabAnt
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³LJ7ExecGatºAutor  ³ Vendas Clientes    º Data ³  11/19/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa gatilhos da tela de frete                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701B - Funcao FTVDFrete                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDExecGatilhos()

If ExistTrigger(SubStr(ReadVar(),4))
	RunTrigger(1)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVerEst ºAutor  ³ Vendas Clientes    º Data ³  09/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a checagem do estoque do produto.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpL1 := FTVDVerEst( ExpC2, ExpC3, ExpN4, ExpL5 )            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL1 := Tem ou nao saldo suficiente                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC2 := Codigo do produto                                  º±±
±±º          ³ExpC3 := Local do produto                                   º±±
±±º          ³ExpN4 := Quantidade a pesquisar                             º±±
±±º          ³ExpL5 := Mostrar ou nao as mensagens. Default = true        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservacao³Faz a checagem do valor informado com o saldo em estoque.   º±±
±±º          ³Retorna true se houver saldo disponivel e falso se nao      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVerEst( cProduto, cLocal, nQuant, lMens,;
					nLinha )
Local lRet 			:= .T.								// Retorno da funcao
Local aArea			:= GetArea()						// Salva a area de trabalho
Local cTesPad		:= ""								// Codigo do TES
Local nPosDtTes		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})		// Posicao do Codigo do TES
Local cTesSai  		:= SuperGetMV("MV_TESSAI",,"501")	// Pega do parametro o TES padrao para saida
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]			// Posicao do codigo de produto no aCols
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]			// Posicao da quantidade no aCols
Local nPosDtLocal	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCAL"})		// Posicao do armazem no aColsDet
Local nQuanTotal	:= 0								// Soma a Quant. do produto em todas as linhas para ser conferido com o saldo em estoque
Local nX			:= 0								// Contador para o For que varre o aCols
Local cTesInt		:= ""								// Codigo do Tes de saida

Default lMens		:= .T.								// Mostra ou nao msg durante o processamento
Default nLinha		:= n								// Linha da aCols do produto a ser processado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .AND. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .AND. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .AND. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro da funcao MaTesInt               ³
//³ExpN1 = Documento de 1-Entrada / 2-Saida   ³
//³ExpC1 = Tipo de Operacao Tabela "DF" do SX5³
//³ExpC2 = Codigo do Cliente ou Fornecedor    ³
//³ExpC3 = Codigo do gracao E-Entrada         ³
//³ExpC4 = Tipo de Operacao E-Entrada         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTesInt := MaTesInt( 2	,"01"						,M->LQ_CLIENTE,M->LQ_LOJA,;
					 "C",aCols[nLinha][nPosProd] 	,NIL)
					 
If !Empty(cTesInt)
	cTesPad := cTesInt
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o TES utilizado movimenta ou nao o estoque                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType( aColsDet ) == "A" .AND. Len( aColsDet ) >= nLinha .AND. !("LR_PRODUTO"$ReadVar())
		cTesPad := aColsDet[nLinha][nPosDtTes]
	Else
		cTesPad := If( Empty( RetFldProd( SB1->B1_COD,"B1_TS" ) ), cTesSai, RetFldProd( SB1->B1_COD,"B1_TS" ) )
	Endif
Endif

SF4->(DbSeek(xFilial("SF4")+cTesPad))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a validacao da quantidade em estoque                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SF4->F4_ESTOQUE == "S"
	DbSelectArea("SB2")
	DbSetOrder(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Laco para ler todos os itens do aCols e somar as quantidades do produto do parametro cProduto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a linha nao estiver deletada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aCols[nX][Len(aCols[nx])]
			If aCols[nX][nPosProd] == cProduto
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Parametro da funcao MaTesInt               ³
				//³ExpN1 = Documento de 1-Entrada / 2-Saida   ³
				//³ExpC1 = Tipo de Operacao Tabela "DF" do SX5³
				//³ExpC2 = Codigo do Cliente ou Fornecedor    ³
				//³ExpC3 = Codigo do gracao E-Entrada         ³
				//³ExpC4 = Tipo de Operacao E-Entrada         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTesInt := MaTesInt( 2	,"01"				 	,M->LQ_CLIENTE,M->LQ_LOJA,;
									 "C",aCols[nX][nPosProd]	,NIL)
									 
				If !Empty(cTesInt)
					cTesPad := cTesInt
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se o TES utilizado movimenta ou nao o estoque                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ValType( aColsDet ) == "A" .AND. Len( aColsDet ) >= nX .AND. !("LR_PRODUTO"$ReadVar())
						cTesPad := aColsDet[nX][nPosDtTes]
					Else
						cTesPad := If( Empty( RetFldProd( SB1->B1_COD,"B1_TS" ) ), cTesSai, RetFldProd( SB1->B1_COD,"B1_TS" ) )
					Endif
				Endif
				
				SF4->(DbSeek(xFilial("SF4")+cTesPad))			                          	    
				If SF4->F4_ESTOQUE == "S"
					If nLinha == nX				// A ultima linha da acols ainda nao esta replicada no aColsDet nesta parte do programa
						nQuanTotal += nQuant	// Na linha atual incremento com a quantidade passada como parametro pois a aCols ainda nao foi atualizada devido a validacao do get.
					Else
						If aColsDet[nX][nPosDtLocal] == cLocal
							nQuanTotal += aCols[nX][nPosQuant]
						Endif
					Endif
				EndIf
			Endif
		Endif
	Next nX
    
	If DbSeek(xFilial("SB2")+cProduto+cLocal)
		If SaldoSB2() < nQuanTotal
			If lMens        
				If !isBlind()     
					Aviso( STR0027, STR0028 + cProduto, {STR0003} ) //"Saldo em estoque","Saldo insuficiente em estoque para o produto ","Ok"
				Else
					ConOut(STR0028 + cProduto)
				EndIf			
			Endif
			lRet := .F.
		Endif
	Else
		If lMens
			Help(" ", 1, "B2PROD")
		Endif
		lRet := .F.
	Endif
Endif
           
RestArea( aArea )
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDValCli ºAutor  ³ Vendas Clientes    º Data ³  27/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a validacao do codigo do cliente informado na enchoice  º±±
±±º          ³da venda assistida                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³FTVDValCli(ExpL1)											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpL1 - determina se inicializa o array aCrdCliente         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDValCli(lIniCliCRD)
Local lRet 			:= .T.
Local aCpoDefault	:= {}
Local nX 			:= 0					// Variavel de controle de for
Local lRecalImp     := .F.
Local nPosDtCF		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_CF"})	// Posicao do Codigo do CF 
Local nPosDtTES		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})	// Posicao do Codigo do TES
Local cSA1Est 		:= ""					// Sigla do estado do cliente
Local cSM0Est 		:= ""					// Sigla da filial corrente do sistema
Local cMV_CLIPAD	:= SuperGetMV("MV_CLIPAD")		//Cliente Padrao
Local cMV_LOJAPAD	:= SuperGetMV("MV_LOJAPAD")		//Loja Padrao
Local nPosProd		:= 0                            // Posicao do Produto
Local lLjvacc		:= SuperGetMV("MV_LJVACC",,.F.)	// Verifica se esta configurado para impressao concomitante
Local lExistCli		:= .F.							// Controla se existe o cliente digitado
Local cMensagem     := IIF(lCenVenda, STR0051, STR0054) //Mensagem	 //STR0054	//"Para as configurações de Venda e autorização para emissão de Nota Fiscal por AIDF, não será permitida a alteração do Cliente, após  a inclusão de produtos na venda."
Local nPosaCols		:= 0								//Salva a posicao do acols
Local cBkpReadVar	:= ""								//salva a variavel contida no ReadVar()

DEFAULT lIniCliCRD  := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A variavel abaixo (cLQCliente) foi criada para controlar a alteracao do  ³
//³ cliente para os casos em que for digitado F3 e for escolhido o mesmo     ³
//³ cliente.                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static cLQCliente := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o operador pode alterar o cliente, devido as regras³
//³do cenario de vendas ou por emitir nota em venda concomitante  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ((FTVDConcNota() .OR. !lFiscal) .AND. lLjvacc) .OR. lCenVenda
	If Len(aCols) > 0
		nPosProd := Ascan( aHeader, { |x| AllTrim(x[2]) == "LR_PRODUTO" } )
		If nPosProd > 0
			If !Empty(aCols[1][nPosProd])
				If !isBlind()     
					Aviso(	STR0004,;	//"Atenção"
							cMensagem,;	
							{STR0003})	//"OK"
				Else
					ConOut(cMensagem)
				EndIf						
				lRet := .F.
				If "LQ_CLIENTE" $ ReadVar()
					M->LQ_CLIENTE := SUBS(cLQCliente,1,TamSX3("LQ_CLIENTE")[1])
				EndIf	
			EndIf
		EndIf
	EndIf
EndIf

If lRet

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se foi realmente alterado o cliente.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cLQCliente <> M->LQ_CLIENTE + M->LQ_LOJA
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Na validacao do Cod.Cli (M->LQ_LOJA ou M->LQ_CLIENTE ) trato tambem a loja    ³
		//³se a loja atual for valida, mantenho-a.                                       ³
		//³se a loja for invalida atualizo-a com a filial do cliente.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SA1->(DbSetOrder(1))

		If EMPTY(M->LQ_LOJA) .OR. ( SUBS(cLQCliente,1,6) <> M->LQ_CLIENTE ) .OR. "LQ_LOJA" $ ReadVar()
			If !( SA1->(DbSeek(xfilial("SA1")+ M->LQ_CLIENTE + M->LQ_LOJA )))
				If SA1->( (DbSeek(xfilial("SA1")+ M->LQ_CLIENTE )) )
					M->LQ_LOJA := SA1->A1_LOJA
					lExistCli	:= .T.
				Endif
			Else
				lExistCli	:= .T.	
			EndIf
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se tem permissao para emitir NF ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If cPaisLoc == "BRA" .AND. lExistCli   
			If M->LQ_CLIENTE + M->LQ_LOJA <> (cMV_CLIPAD + cMV_LOJAPAD) .OR. LJNFFimVd()
				LJNFFimVd(.T. , NIL, NIL , SA1->A1_EST , ;
						  SA1->A1_PESSOA)
			EndIf
		EndIf	 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Checa a chamada das funcoes fiscais. Se não foi digitado nenhum item     ³
		//³ finaliza com a MafisEnd e inicializa novamente. Se jah existir algum     ³
		//³ item, não permite a troca do cliente.                                    ³
		//³                                                                          ³
		//³ ***** estudar aqui uma forma de recalculo chamando a FTVDDetalhe() ****** ³
		//³ ***** mas serah necessario avaliar se nao vai ficar mto lento     ****** ³
		//³ ***** devido ao numero de itens vendidos                          ****** ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( FTVDT_Total(2) > 0 .OR. Len(aCols) > 1 .OR. !( Len(aCols) == 1 ) .And. ( aTail( aCols[1] ) .Or. Empty(aCols[1][nPosProd]) ) ) .AND. cPaisLoc == "BRA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alimenta a variavel cLQCliente com o codigo atual                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLQCliente := M->LQ_CLIENTE + M->LQ_LOJA
			MaFisAlt("NF_CODCLIFOR", M->LQ_CLIENTE, NIL, NIL, NIL, NIL, "FATA701") 
			MaFisAlt("NF_LOJA",      M->LQ_LOJA   , NIL, NIL, NIL, NIL, "FATA701")
			
			//Grava um backup da variavel N do acols
			nPosaCols	:= n
			cBkpReadVar	:= ReadVar()
			__ReadVar	:= "M->LR_PRODUTO"
			FTVDT_Subtotal( 2, 0)
			For nX := 1 To Len(aColsDet)	
				//Altera a variavel N para a posicao do laco
				n	:= nX
							
				//Chama a rotina que atualiza os impostos
				FTVDDetalhe(Nil,.T., cBkpReadVar)
				//FTVDT_Subtotal( 2, FTVDT_Subtotal(2) + MaFisRet( nX, "IT_TOTAL" ) + MaFisRet(nX,"IT_VALSOL"))
				FTVDT_Subtotal( 2, FTVDT_Subtotal(2) + MaFisRet( nX, "IT_TOTAL" ))
			Next nX
			FTVDT_Total(2,FTVDT_SubTotal(2))

			//Retorna o conteudo da variavel
			n			:= nPosaCols
			__ReadVar	:= cBkpReadVar

		Else
			If cPaisLoc == "BRA"
				If MaFisFound("NF") .And. (cLQCliente <> M->LQ_CLIENTE + M->LQ_LOJA) .And. !("LQ_LOJA" $ ReadVar())
					MaFisEnd()
				Else
					MaFisIni( M->LQ_CLIENTE, M->LQ_LOJA, "C" , "S" , ;
					          NIL          , NIL        , NIL , .F., ;
					          "SB1"        , "FATA701"  )
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Limpa as variaveis do frete quando for alterado o cliente                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aCpoDefault := {"ENDCOB" , "BAIRROC" , "MUNC"   , "CEPC" , ;
				                "ESTC"   , "ENDENT"  , "BAIRROE", "MUNE" , ;
				                "CEPE"   , "ESTE"    }
				
				For nX := 1 to Len(aCpoDefault)
					If SA1->(FieldPos("A1_"+AllTrim(aCpoDefault[nX])) > 0)
						M->&("LQ_"+aCpoDefault[nX]) := Space(TamSx3("A1_"+aCpoDefault[nX])[1])
					Endif
				Next nX
			Else
				If SubStr(cLQCliente,1,TamSX3("LQ_CLIENTE")[1]) <> M->LQ_CLIENTE
					If !isBlind()     
						LjMsgRun( STR0030,, {|| MaFisRef("NF_CODCLIFOR","FATA701",M->LQ_CLIENTE) } ) //"Aguarde ... Recalculando impostos ...." 
					Else
						MaFisRef("NF_CODCLIFOR","FATA701",M->LQ_CLIENTE)
					EndIf				
					lRecalImp := .T.
				EndIf
				
				If SubStr(cLQCliente,TamSX3("LQ_CLIENTE")[1]+1,TamSX3("LQ_LOJA")[1]) <> M->LQ_LOJA 
						If !isBlind()     
							LjMsgRun( STR0030,, {|| MaFisRef("NF_LOJA","FATA701",M->LQ_LOJA) } ) //"Aguarde ... Recalculando impostos ...." 
						Else
							MaFisRef("NF_LOJA","FATA701",M->LQ_LOJA)
						EndIf					
					lRecalImp := .T.
				EndIf
			  	If MaFisFound("NF")			// Caso encontre a NF atualiza a provincia do cliente - Localizacoes
					MaFisAlt("NF_PROVENT",SA1->A1_EST)
				EndIf	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Foi realizado o recalculo dos impostos.      ³
				//³Valoriza os campos de impostos no aColsDet e ³
				//³atualiza interface com o usuario...          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRecalImp
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Zera os desconto da tela, para realizar o novo recalculo³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FTVDT_DscV(2,0)
					For nX := 1 To Len(aColsDet) 
						If !aColsDet[nX][Len(aColsDet[nX])]  		// Verifica se a linha esta deletada
							MaFisAlt("IT_PROVENT",SA1->A1_EST,nX)   // Atualiza a provincia do cliente - Localizacoes
							FTVDRecalImp(nX,1)
						EndIf	
					Next nX
				EndIf			
			EndIf 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alimenta a variavel cLQCliente com o codigo atual                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLQCliente := M->LQ_CLIENTE + M->LQ_LOJA
		Endif
		If LjNfPafEcf(SM0->M0_CGC) 
		If FTVDConcNota() .AND. cLQCliente <> (cMV_CLIPAD + cMV_LOJAPAD)
			LJNFFimVd(.T., NIL, NIL)
		Else
			LJNFFimVd(.T., .T., NIL)
			EndIf
		EndIf
		If CrdxInt() .AND. lIniCliCRD
	       FTVDSetCRDClie()    //Inicializa o array aCrdCliente para forcar a selecao do cartao ou CNPJ/CPF - integracao SIGACRD
	    Endif   
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando o cliente é alterado e tenha produto no aCols e no aClosDet,              ³
		//valida os itens novamente para recalcular o valor dos impostos                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	    If MaFisFound()
	    	If cPaisLoc == "BRA" .AND. MaFisRet(,"NF_SUFRAMA") .AND. Len(aColsDet) > 0
	    		FTVDVlItem()
	    	Else
			    FTVDDetalhe ()
	    		//Zera o valor do Suframa, quando o cliente não for Suframa
	    		If Len(aTotais) > 6
	    			If FTVDT_SUFR(2) > 0
	    			FTVDT_SUFR( 2, 0 )       	
	    		EndIf		
	    	EndIf 
	    	EndIf 
		Else
	    	FTVDDetalhe ()
		EndIf
		      
	Endif
EndIf


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDMoeda ºAutor  ³ Vendas Clientes    º Data ³  07/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Permite selecionar a moeda da venda                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDMoeda()

Local nX
Local nMoedaSel   := nMoedaCor
Local nTxMoedaSel := nTxMoeda
Local nBckMoeda   := nMoedaCor
Local nBckTxMoeda := nTxMoeda
Local lEditavel   := SuperGetMV("MV_L1TXMOE",,.T.)						// Indica se a taxa da moeda pode ser alterada na V.Radida
Local lTrcMoeda	  := SuperGetMV("MV_TRCMOED",,.T.)						// Indica se permite escolha de moeda
Local cMoeda      := ""
Local oCBX
Local oTxMoedaSel

If Empty(M->LQ_MOEDA)
   M->LQ_MOEDA  := nMoedaCor
EndIf
If Empty(M->LQ_TXMOEDA)
   M->LQ_TXMOEDA  := nTxMoeda
EndIf
If MaFisFound("NF")
   MaFisAlt("NF_MOEDA",M->LQ_MOEDA)
   MaFisAlt("NF_TXMOEDA",M->LQ_TXMOEDA)
EndIf

If (aMoeda == Nil)
   aMoeda := {}
   For nX := 1	To MoedFin()
      If(!(Empty(SuperGetMV("MV_MOEDA"+Ltrim(STR(nX))))))
         AAdd(aMoeda,SuperGetMV("MV_MOEDA"+Ltrim(STR(nX))))
      Else
         Exit
      Endif
   Next nX   
EndIf
                  
If Len(aMoeda) > 1
    cMoeda := aMoeda[nMoedaCor]
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita as teclas de atalho                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetKeys(.F.)
	
	DEFINE MSDIALOG oDlgMoeda TITLE STR0031 FROM 0,0 TO 06,25 OF oDlgVA  //"Moedas"
	
	@ 003,010 SAY STR0032 SIZE 22, 07 OF oDlgMoeda PIXEL          //"Moeda"
	@ 003,035 COMBOBOX oCBX VAR cMoeda ITEMS aMoeda ON CHANGE ( nTxMoedaSel := RecMoeda(dDataBase,oCBX:nAt),;
              nMoedaSel := oCBX:nAt,;
              Iif(lTrcMoeda,RecMoeda(dDataBase,oCbx:nAt) > 0,.T.));               
	          WHEN lEditavel;
	          SIZE 50,50 OF oDlgMoeda PIXEL          
    oCBX:cSx1Hlp:="L1_MOEDA"

	@ 015,010 SAY STR0033 SIZE 20, 07 OF oDlgMoeda PIXEL         //"Taxa"
	@ 015,035 MSGET oTxMoedaSel VAR nTxMoedaSel SIZE 50,07 OF oDlgMoeda Picture PesqPict("SL1","L1_TXMOEDA") ;
	           VALID nTxMoedaSel > 0 WHEN lEditavel PIXEL                                                	           
	oTxMoedaSel:cSx1Hlp:="L1_TXMOEDA"
	
	DEFINE SBUTTON FROM 030,015 TYPE 1 ACTION ( nMoedaCor := nMoedaSel , nDecimais := MsDecimais(nMoedaCor),;
    											nTxMoeda  := nTxMoedaSel, L7ChgMoeda( nBckMoeda , nBckTxMoeda , lTrcMoeda ),;
    											oDlgMoeda:End()) ENABLE OF oDlgMoeda 
	DEFINE SBUTTON FROM 030,050 TYPE 2 ACTION (oDlgMoeda:End()) ENABLE OF oDlgMoeda 
	
	ACTIVATE MSDIALOG oDlgMoeda CENTERED
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita as teclas de atalho                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDSetKeys(.T.)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³L7ChgMoeda   ³Autor  ³ Vendas Clientes   ³ Data ³ 08/01/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³ Recalcula todo aCols, quando ha alteracao na moeda corrente³±±
±±³          ³ da venda.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Moeda anteriormente utilizada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FATA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function L7ChgMoeda(nMoedaAnt, nTxMoedaAnt, lTrcMoeda)

Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]		// Posicao do Valor unitario do item
Local nPosVlrIt 	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]	    // Posicao do Valor Total do Item
Local nPosNumTab	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TABELA"})	// Posicao da tabela
Local nPosPrcTab	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PRCTAB"})	// Posicao do preco de tabela
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESC"})][2]		// Posicao do percentual de desconto
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]	// Posicao do valor de desconto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]		// Posicao da Quantidade
Local nLin      	:= 0
Local nDesc     	:= 0
Local nIndTab   
Local nRegTab   
Local nIndSX3   	:= SX3->(IndexOrd())
Local nRegSX3   	:= SX3->(RecNo())
Local nMoedaPrv 	:= 1
Local nLinAux   	:= n
Local cCampo    	:= ""
Local aArea     	:= GetArea()

If (nMoedaCor <> nMoedaAnt .OR. nTxMoeda <> nTxMoedaAnt)
    FTVDSetMoeda(nMoedaCor,nTxMoeda)	
	
	If lTrcMoeda .AND. aTotais[4, 2] > 0
		DbSelectArea("SB0")
		nIndTab := IndexOrd()
		nRegTab := RecNo()
		DbSetOrder(1)
		
		For nLin := 1 To Len(aCols)
			If !aCols[nLin][Len(aCols[nLin])] .AND. !Empty(aCols[nLin][nPosProd])
				//Valoria a variavel n com a posicao do aCols que esta sendo lida, para que
				//a funcao RunTrigger funcione corretamente
				n := nLin
				
				DbSeek(xFilial("SB0")+aCols[nLin][nPosProd])
				
				cCampo := '"'+"B0_MOEDA"+aColsDet[nLin][nPosNumTab]+'"'
				If FieldPos(&(cCampo)) > 0
					nMoedaPrv := Max(&(SubStr(cCampo,2,9)),1)
				EndIf
				
				If (nMoedaCor <> nMoedaPrv) .AND. (nTxMoeda > 0)
					//Calcula o novo valor unitario
					aCols[nLin][nPosVlUnit] := Round(xMoeda(&("B0_PRV"+aColsDet[nLin][nPosNumTab]) , ;
															 nMoedaPrv , nMoedaCor , dDataBase , nDecimais+1 , ;
															 NIL       , nTxMoeda  ),nDecimais)
				Else
					aCols[nLin][nPosVlUnit] := &("B0_PRV"+aColsDet[nLin][nPosNumTab])
				EndIf
				M->LR_VRUNIT := aCols[nLin][nPosVlUnit]
				
				//Acerta o preco de tabela, para a moeda corrente
				aColsDet[nLin][nPosPrcTab] := aCols[nLin][nPosVlUnit]
				M->LR_PRCTAB := aColsDet[nLin][nPosPrcTab]
				
				nDesc := aCols[nLin][nPosDesc]
				If nDesc > 0
					aCols[nLin][nPosVlUnit] := NoRound(aColsDet[nLin][nPosPrcTab]-((aColsDet[nLin][nPosPrcTab]*;
												nDesc)/100),nDecimais)
					M->LR_VRUNIT := aCols[nLin][nPosVlUnit]
					aCols[nLin][nPosValDesc] := Round((aColsDet[nLin][nPosPrcTab]*aCols[nLin][nPosQuant])*;
												 nDesc/100,nDecimais)
					M->LR_VALDESC := aCols[nLin][nPosValDesc]
				EndIf
				aCols[nLin][nPosVlrIt] := Round(aColsDet[nLin][nPosPrcTab]*aCols[nLin][nPosQuant],nDecimais)-;
				aCols[nLin][nPosValDesc]
				M->LR_VLRITEM := aCols[nLin][nPosVlrIt]
				
				If MaFisFound("IT",nLin)                                                              				
				   MaFisAlt( "IT_PRCUNI" , aCols[nLin][nPosVlUnit] , nLin )                                
				   FTVDRecalImp( nLin , 2 , "IT_VALMERC" , aCols[nLin][nPosVlrIt] )   //Recalcular os impostos										   				   
				   MaFisAlt( "IT_DESCONTO" , aCols[nLin][nPosValDesc] , nLin )				   				   
				EndIf   
			EndIf
		Next nLin
	    	    	    
		//Retorna para o indice e registro originais do SX3
		SX3->(DbSetOrder(nIndSX3))
		SX3->(dbGoTo(nRegSX3))
		
		//Retorna para o indice e registro originais do SB0
		DbSetOrder(nIndTab)
		dbGoTo(nRegTab)
		
		n := nLinAux
		
		FTVDSetPicture()
				
		Eval(bRefresh)
        		
		//Retorna para a area ativa antes da execucao do rdmake
		RestArea(aArea)
	EndIf
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FTVDSetPicture³Autor  ³ Vendas Clientes   ³ Data ³ 138/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³ Atualiza a Picture considerando a nova moeda da venda      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FATA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSetPicture()  		

Local nX		 := 0	// controle de loop
Local cCampoPict := ""

For nX := 1 to 6 //6 - qtde de campos mostrados no aTotais
   If nX == 2
      cCampoPict  := "L1_DESCNF"
   ElseIf nX == 3               
      cCampoPict  := "L1_DESCONT"           
   Else
      cCampoPict  := "L1_VLRTOT"
   EndIf   
   aTotais[nX, 4] := PesqPict("SL1", cCampoPict,,nMoedaCor)
Next nX		   

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDT_ImpsVºAutor  ³ Vendas Clientes    º Data ³  12/01/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o total de um determinado tipo ou imposto variavel º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Tipo de Imposto                                    º±±
±±º          ³         1 - Discriminado                                   º±±
±±º          ³         2 - Subtrai                                        º±±
±±º          ³         3 - Incluido                                       º±±
±±º          ³ ExpN2 - Tipo de Valor que sera retornado                   º±±
±±º          ³         1 - Base do Imposto                                º±±
±±º          ³         2 - Valor do Imposto                               º±±
±±º          ³ ExpC3 - Nome do Imposto que se deseja as informacoes.      º±±
±±º          ³         Ex: "IVA"                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                           
Function FTVDT_ImpsV(cTipoImp, nTipoVal, cImp)
// cTipoImp	=> Tipo de Imposto:
//			   1 - Discriminado (Soma no total da Nota)
//             2 - Subtrai do Total da Nota
//             3 - Incluido (Indiferente)
// nTipoVal	=> Tipo de Valor
//			   1 - Base do Imposto
//			   2 - Valor do Imposto
// cImp     => Codigo do Imposto (Ex: IVA, IV1, etc)	

Local nTotal := 0
Local nPos   := 0
Local nX     := 0	//controle de loop

If cImp <> Nil
	nPos := aScan(aTotImpsV,{|x| Trim(x[1]) == cImp})
	If nPos <> 0
		If nTipoVal == 1
			nTotal := aTotImpsV[nPos][Iif(nTipoVal==1,03,04)]
		Else
			nTotal += aTotImpsV[nPos][Iif(nTipoVal==1,03,04)]		
		EndIf
	EndIf
Else
	For nX := 1 To Len(aTotImpsV)
		If aTotImpsV[nX][05] == cTipoImp
			If nTipoVal == 1
				nTotal := aTotImpsV[nX][Iif(nTipoVal==1,03,04)]
			Else
				nTotal += aTotImpsV[nX][Iif(nTipoVal==1,03,04)]
			EndIf
		EndIf
	Next nX
EndIf	

Return( nTotal )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDDescProºAutor  ³ Vendas Clientes    º Data ³  13/01/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula o desconto proporcional aos itens da venda e       º±±
±±º          ³ executa funcao para recalculo dos impostos variaveis       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 - Valor do desconto no total da venda                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                           
Function FTVDDescPro(nVlrDesc, nVlrMerc)

Local nX 		   := 0																			// Controle de loop
Local nPercProduto := 0                                                           				// Desconto Produto
Local nVlDescProp  := 0																			// Desconto proporcional
Local nVlUnit      := 0           																// Valor unitario
Local nVlItem      := 0																			// Valor item
Local nValDescAux  := nVlrDesc																	// Valor desconto
Local nPosVlUnit   := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]		// Posicao do Valor unitario do item
Local nPosVlItem   := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]	   	// Posicao do Valor Total do Item
Local nPosQuant	   := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]		// Posicao da Quantidade
Local nPosDtDProp  := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESCPRO"})				// Posicao do Desconto proporcional
Local nDecsDescPro := TamSX3("L2_DESCPRO")[2]													// Tamanho desconto proporcionalizado
Local aItens       := {}																		// Itens
Local nMvLjTpDes	:= SuperGetMv( "MV_LJTPDES", , 0 )											// Indica qual desconto sera' utilizado 0 - Antigo / 1 - Novo (objeto)                    
Local nVlrItDesc	:= 0                                                                    	// Valor de desconto no item
Local nLinDelCols 	:= 0																		// Contador de linhas que nao estao deletadas
Local nJ			:= 0																			
// Calcula o valor total das mercadorias ja com o desconto...
nVlrMerc -= nVlrDesc

// Conta o numero de linhas deletadas
For nX := 1 To Len(aCols)
	If aCols[nX][Len(aCols[nX])]
		nLinDelCols++
	EndIf	
End 

For nX := 1 To Len(aCols)
	If !aColsDet[nX][Len(aColsDet[nX])]
		nJ++ 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a proporcao ref. a cada item da venda                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPercProduto := ( aCols[nX][nPosVlItem] /  (FTVDT_Subtotal(2)-FTVDT_ImpsV("1",2)) ) * 100
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faco a proporcao do desconto no total para cada item da venda          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlDescProp := (nVlrDesc * nPercProduto) / 100
		nValDescAux -= nVlDescProp
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se todo o desconto foi realmente aplicado											  ³
		//³ Considera a quantidade de linhas deletadas , pois precisa ajustar a diferença na ultima linha ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	If nJ == Len(aCols) - nLinDelCols .AND. nValDescAux <> 0
			nVlDescProp += nValDescAux
		EndIf 		                                         
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Por problemas de arredondamento , o sistema nao deve arredondar os valores no desconto proporcional ,isso ocasiona³
		//³ uma divergencia nos valores de mercadorias quando o campo quantidade era modificado apos ter concedido um desconto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlUnit  := Round((aCols[nX][nPosVlUnit] * aCols[nX][nPosQuant] - nVlDescProp) / aCols[nX][nPosQuant],nDecimais)
		nVlItem  := nVlUnit * aCols[nX][nPosQuant]	
		nVlrMerc -= nVlItem
			
		// Soma a diferenca ao último item para que o valor gravado na base coincida com o valor informado na tela...
		If nJ == Len(aCols)- nLinDelCols .AND. nVlrMerc <> 0
			nVlItem += nVlrMerc
		EndIf
			
		AAdd(aItens,{nVlUnit,nVlItem,nVlDescProp,nX})
	EndIf	
Next nX

For nX := 1 To Len(aItens)
	// Acerta o array aColsDet com  o valor do desconto proporcional...	
	aColsDet[aItens[nX][04]][nPosDtDProp] := aItens[nX][03]

	// Acerta o valor unitario nas funcoes fiscais...	
	MaFisAlt("IT_PRCUNI",aItens[nX][01],aItens[nX][04])	
	nVlrItDesc := MaFisRet(aItens[nX][04], "IT_DESCONTO")
	If nVlrItDesc > 0		
	   MaFisAlt("IT_DESCONTO",0,aItens[nX][04])		
	Endif                       
	
	// Executa o recalculo dos impostos variaveis...                                    
	FTVDRecalImp(aItens[nX][04]	,6			,"IT_VALMERC",aItens[nX][02],;
						NIL		,nVlrItDesc )		
Next nX

Return( Nil )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³FTVDSerieArg ³ Autor ³ Vendas Clientes       ³Data  ³15/01/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Indica a serie da fatura/cupom fiscal dependendo do tipo de   ³±±
±±³          ³ cliente(Loc. Argentina)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpC1 := FTVDSerieArg()                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 := Serie                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Venda Assistida	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDSerieArg()

Local cTipoCli   := ""             // Tipo do cliente
Local cSerieDoc                    // Serie do documento

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Relacao Tipo de Cliente x Serie  ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³Tipo Cliente      ³ Serie        ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³E(Exportacao)   	 ³ E		    ³
//³F(Cons. Final)    ³ B            ³
//³M(Monotrib.)      ³ B            ³
//³N(Resp.Nao Insc.) ³ B            ³
//³S(Nap Sujeito)    ³ B            ³
//³X(Isento) 	     ³ B            ³
//³I(Inscrito)       ³ A            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipoCli  := SA1->A1_TIPO 
If cTipoCli == "E"	        
   cSerieDoc := "E"	   
ElseIf cTipoCli $ "F|M|N|S|X"
   cSerieDoc := "B"	   
Else
   cSerieDoc := "A"	   	      
EndIf   

Return (cSerieDoc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDLayAwayºAutor  ³ Vendas Clientes    º Data ³  16/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a consulta de lay-away                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDLayAway(aCpoGDaDet)

Local oDlgLay
Local lAllLay	:= .T.
Local lItemaCols:= .F.
Local aArea 	:= GetArea()
Local cFilSLO 	:= xFilial("SLO")
Local aLays		:= {}
Local cCliente 	:= M->LQ_CLIENTE
Local cLoja		:= M->LQ_LOJA
Local aCab		:= { RetTitle("LO_NUMLAY"), RetTitle("LO_ITEM"), RetTitle("LO_PRODUTO"), RetTitle("B1_DESC"),;
                     RetTitle("LO_QUANT") }
Local aSizes	:= {}
Local bLine		:= { || {aLays[oLBx:nAT][1],aLays[oLBx:nAT][2],aLays[oLbx:nAT][3],aLays[oLbx:nAt][4],Transform(aLays[oLbx:nAt][5],PesqPict("SLO","LO_QUANT"))}}
Local lMvLwParc	:= SuperGetMV("MV_LWPARC",,.F.)					     // Controla se permite entrega parcial do Lay-Away

Private cNumLay := ""                                                    // Numero do Lay-Away
                     
aAdd(aSizes,Max(Len(aCab[1]),TamSx3("LO_NUMLAY")[1]) *4.1)
aAdd(aSizes,Max(Len(aCab[2]),TamSx3("LO_ITEM")[1])   *4.1)
aAdd(aSizes,Max(Len(aCab[3]),TamSx3("LO_PRODUTO")[1])*4.1)
aAdd(aSizes,Max(Len(aCab[4]),TamSx3("B1_DESC")[1])   *4.1)
aAdd(aSizes,Max(Len(aCab[5]),TamSx3("LO_QUANT")[1])  *4.1)
	
If Empty(cCliente) .OR. Empty(cLoja)
	Return( Nil )
EndIf

// Monta array com as informacoes
DbSelectArea("SLO")
DbSetOrder(2)
DbSeek(cFilSLO+cCliente+cLoja,.T.)
While !Eof() .AND. LO_FILIAL+LO_CLIENTE+LO_LOJA == cFilSLO+cCliente+cLoja

	// A variavel cNumLay e usada no a800Total(). Nao retire.
	cNumLay := LO_NUMLAY      
	
	// Filtra os vencidos, encerrados, excluidos e aqueles que ainda tem saldo
	If LO_STATUS <> "1" .OR. LO_DTENT < dDataBase .OR. LO_VALPAG < a800Total(.T.)
		DbSkip()
		Loop
	EndIf
	
	//Verifica se o item ja esta no aCols
    lItemaCols := FTVDItemLay(cNumLay,LO_ITEM)	
        
    If lItemaCols
	   DbSkip()
	   Loop        
    EndIf
	
	AADD(aLays,{LO_NUMLAY,LO_ITEM,LO_PRODUTO,a800DescB1(LO_PRODUTO),(LO_QUANT-LO_QUJE)})
	DbSkip()
End

RestArea(aArea)

// Monta Dialog
If !Empty(aLays)
	DEFINE MSDIALOG oDlgLay FROM 02,10 To 18,82.5 of oDlgVA
	oLbx := TWBrowse():New(0.5, 0.5,280,90,,aCab,aSizes,oDlgLay,,,,,,,,,,,, .F.,, .F.,, .F.,,, )
	oLbx:SetArray(aLays)
	oLbx:bLine := bLine
	IF lMvLwParc
		// Somente permite a escolha se o parametro permitir layaway parcial
		@ 105,25 CHECKBOX oItem VAR lAllLay PROMPT STR0034 SIZE 90,8 OF oDlgLay   //"Utiliza todo o Lay-Away"
    EndIF
	DEFINE  SButton FROM 100,215 TYPE 1 Action (FTVDFillLay(oLbx,lAllLay,aCpoGDaDet),oDlgLay:End() ) ENABLE OF oDlgLay  PIXEL
	DEFINE  SButton FROM 100,250 TYPE 2 Action (oDlgLay:End() ) ENABLE OF oDlgLay  PIXEL
	ACTIVATE DIALOG oDlgLay
Else                 
	If !isBlind()     
	    Aviso(STR0035,STR0036 + CRLF +; //"Atencao"###"Nao foram encontrados registros de Lay-Away com os dados especificados."
	          STR0037,{STR0003})   //"Verifique o cliente e o status do Lay-Away."###"Ok"
	Else
		ConOut(STR0036 + CRLF + STR0037)
	EndIf
Endif

Return( Nil )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³FTVDItemLay   ³ Autor ³ Vendas Clientes       ³Data  ³16/01/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se o item do Lay-Away ja esta no aCols               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := FTVDItemLay(ExpC2,ExpC3)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - Controla se o item do LY esta no aCols				 ³±±
±±³          ³ ExpC2 - Numero do Lay-Away                                    ³±±
±±³          ³ ExpC3 - Item do Lay-Away                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Venda Assistida	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDItemLay(cNumLay, cItemLay)

Local lItemaCols := .F.                                                     // Controla se o item do Lay-Away ja estah no aCols
Local nX         := 1                                                       // Controle do loop
Local nPosLay    := Ascan(aPosCpoDet,{|x| AllTrim(x[1]) == "LR_NUMLAY"}) 	// Posicao do numero do Lay-Away
Local nPosItLay  := Ascan(aPosCpoDet,{|x| x[1] == "LR_ITEMLAY"})	        // Posicao do item do Lay-Away		
Local nPosProd	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]      // Posicao do Codigo do produto

While nX <= Len(aCols) .AND. !lItemaCols
   If (aCols[nX][Len(aCols[nX])]) .OR. Empty(aCols[nX][nPosProd])
      nX++
	  Loop
   EndIf		      
   If nPosLay > 0 .AND. nPosItLay > 0
      If cNumLay == aColsDet[nX][nPosLay] .AND. cItemLay == aColsDet[nX][nPosItLay]
         lItemaCols := .T.
      EndIf
   EndIf
   nX++
End

Return (lItemaCols)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDFillLayºAutor  ³ Vendas Clientes    º Data ³  16/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o preenchimento do aCols com  os itens do Lay-Away sele-º±±
±±º          ³cionado                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDFillLay(oLbx, lAllLay, aCpoGDaDet)

Local aArea 	    := GetArea()              // Area atual  
Local aColsTmp	    := {}                     // aCols temporario para fins de backup
Local aColsDetTmp   := {}                     // aColsDet temporario para fins de backup
Local nLinTmp       := n                      // Linha corrente temporaria para fins de backup
Local naCols        := 0                      // Indice do item no aCols
Local nX            := 0                      // Controle de loop                                 
Local nPosItem		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_ITEM"})][2]	   		// Posicao do numero do item
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2] 		// Posicao da codigo do produto
Local nPosDescri	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESCRI"})][2]  		// Posicao da Descricao do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]   		// Posicao da Quantidade
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]		// Posicao do Valor unitario do item
Local nPosVlItem    := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]		// Posicao do Valor Total do Item
Local nPosUM		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_UM"})][2]			// Posicao da Unidade de Medida
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESC"})][2]			// Posicao do percentual de desconto
Local nPosTES       := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})	// Posicao do TES
Local nPosCF        := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_CF"})		// Posicao do CF
Local nPosTabela    := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TABELA"})	// Posicao da tabela
Local nPosLocal     := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCAL"})	// Posicao do Local
Local nPosLay       := Ascan(aPosCpoDet,{|x| AllTrim(x[1]) == "LR_NUMLAY"}) 		// Posicao do numero do Lay-Away
Local nPosItLay     := Ascan(aPosCpoDet,{|x| x[1] == "LR_ITEMLAY"})	            // Posicao do item do Lay-Away		
Local nVlrSubTotal  := 0                        // Valor a ser apresentado no sub-total
Local nItem         := 0                        // Item da venda
Local nTamItem      := TamSX3("LR_ITEM")[1]     // Tamanho do campo LR_ITEM
Local cItem		    := oLbx:aArray[oLbx:nAt][2] // Item do Lay-Away 
Local cCampo        := ""                        // Nome do campo para carregar aColsDet
Local lItemaCols    := .F.                      // Controla se o item do Lay-Away ja estah no aCols
Local lInsLinha     := .F.                      // Controla se deve inserir linha no aCols

Private cNumLay	:= oLbx:aArray[oLbx:nAt][1]    // Numero do Lay-Away

SLO->(DbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o aColsDet                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aColsDet, Array( Len(aCpoGDaDet) + 1 ) )
For	nX := 1 to Len(aCpoGDaDet)
   cCampo := "L2_" + AllTrim(Substr(aCpoGDaDet[nX],4,Len(aCpoGDaDet[nX])))
   aColsDet[Len(aColsDet)][nX] := FieldGet(FieldPos(cCampo))
Next nX
aColsDet[Len(aColsDet)][Len(aCpoGDaDet) + 1] := .F.
lLayAway     := .T.
M->LQ_CONDPG := "LAY"
	
If lAllLay
	SLO->(DbSeek(xFilial("SLO")+cNumLay,.T.))

    If !MaFisFound("NF")
       MaFisIni( SLO->LO_CLIENTE, SLO->LO_LOJA, "C", "S", Nil, Nil, Nil, .F., "SB1", "FATA701" )
    Endif

    SA1->(DbSetOrder(1))
    SA1->(DbSeek(xFilial("SA1")+SLO->LO_CLIENTE+SLO->LO_LOJA))
	
	naCols      := Len(aCols)
	aColsTmp    := aClone(aCols[1])	
	aColsDetTmp := aClone(aColsDet[1])		
	nItem       := naCols
	
	// Preenche o aCols
	While !(SLO->(EOF())) .AND. xFilial("SLO")+cNumLay == SLO->LO_FILIAL+SLO->LO_NUMLAY
		// Filtra os vencidos, encerrados, excluidos e aqueles que ainda tem saldo
		If SLO->LO_STATUS <> "1" .OR. SLO->LO_DTENT < dDataBase .OR. SLO->LO_VALPAG < a800Total(.T.)
			SLO->(DbSkip())
			Loop
		EndIf

        lItemaCols  := FTVDItemLay(SLO->LO_NUMLAY,SLO->LO_ITEM)

        If lItemaCols
	       SLO->(DbSkip())
	       Loop        
        EndIf
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama as funcoes fiscais                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MaFisFound("NF")
			MaFisAdd( SLO->LO_PRODUTO,;		    	// Produto
						SLO->LO_TES,;				// Tes
						SLO->LO_QUANT,;	    		// Quantidade
						SLO->LO_VUNIT,;  			// Preco unitario
						SLO->LO_VALDESC,;			// Valor do desconto
						"",; 						// Numero da NF original
						"",; 						// Serie da NF original
						0,;							// Recno da NF original
						0,; 						// Valor do frete do item
						0,; 						// Valor da despesa do item
						0,; 						// Valor do seguro do item
						0,; 						// Valor do frete autonomo
						SLO->LO_TOTAL + IIf(cPaisLoc == "BRA", SLO->LO_VALDESC, 0),; //SL2->L2_PRCTAB * SL2->L2_QUANT,;			// Valor da mercadoria
						0 )							// Valor da embalagem			
		Endif
        nVlrSubTotal += MaFisRet( nItem, "IT_TOTAL" )			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizacao do aCols                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
		If nPosItem > 0
			aCols[naCols][nPosItem ]:= StrZero(nItem,nTamItem)
			M->LR_ITEM	            := StrZero(nItem,nTamItem)
		EndIf
		
		If nPosProd > 0
			aCols[naCols][nPosProd]	:= SLO->LO_PRODUTO
			M->LR_PRODUTO	        := SLO->LO_PRODUTO
		EndIf

		If nPosDescri > 0  
		    SB1->(DbSetOrder(1))
		    If SB1->(DbSeek(xFilial("SB1")+SLO->LO_PRODUTO))		    
			   aCols[naCols][nPosDescri] := SB1->B1_DESC
		 	   M->LR_DESCRI	             := SB1->B1_DESC
		 	EndIf   
		EndIf
                                                               
		If nPosQuant > 0
			aCols[naCols][nPosQuant]:= SLO->LO_QUANT - SLO->LO_QUJE
			M->LR_QUANT			     := SLO->LO_QUANT - SLO->LO_QUJE
		EndIf
                                                             
		If nPosVlUnit > 0
			aCols[naCols][nPosVlUnit]:= SLO->LO_VUNIT
			M->LR_VRUNIT	          := SLO->LO_VUNIT
		EndIf
                                                              
		If nPosVlItem > 0
			aCols[naCols][nPosVlItem] := SLO->LO_TOTAL
			M->LR_VLRITEM	           := SLO->LO_TOTAL       
		EndIf
                                                                                                                            
		If nPosUM > 0
			aCols[naCols][nPosUM] := SLO->LO_UM
			M->LR_UM		       := SLO->LO_UM          
		EndIf
                                                          
		If nPosDesc > 0
			aCols[naCols][nPosDesc]	:= SLO->LO_DESC
			M->LR_DESC		        := SLO->LO_DESC
		EndIf
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizacao do aColsDet                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPosItem > 0
			aColsDet[naCols][nPosItem]	:= StrZero(nItem,nTamItem)
		EndIf

		If nPosProd > 0
			aColsDet[naCols][nPosProd]	:= SLO->LO_PRODUTO
		EndIf
		
		If nPosLocal > 0
			aColsDet[naCols][nPosLocal]	:= SLO->LO_LOCAL
			M->LR_LOCAL					:= SLO->LO_LOCAL       
		EndIf
		
		If nPosTES > 0
			aColsDet[naCols][nPosTES]	:= SLO->LO_TES
			M->LR_TES					:= SLO->LO_TES
		EndIf
			 
		If nPosCF > 0
		    SF4->(DbSetOrder(1))
		    If SF4->(DbSeek(xFilial("SF4")+SLO->LO_TES))		    		
			   aColsDet[naCols][nPosCF]	:= SF4->F4_CF
			   M->LR_CF					:= SF4->F4_CF
		    EndIf	   
		EndIf

		If nPosTabela > 0
			aColsDet[naCols][nPosTabela]	:= cTabPad
			M->LR_TABELA					:= cTabPad
		EndIf
		                                                             
		If nPosLay > 0
			aColsDet[naCols][nPosLay]	:= SLO->LO_NUMLAY
			M->LR_NUMLAY				:= SLO->LO_NUMLAY
		EndIf
					                                                     
    	If nPosItLay > 0
			aColsDet[naCols][nPosItLay] := SLO->LO_ITEM
			M->LR_ITEMLAY	             := SLO->LO_ITEM
		EndIf
		//Certificar que o item selecionado do Lay-Away esteja como nao-deletado no aCols
		aCols[naCols][Len(aCols[naCols])]	          := .F.
		aColsDet[naCols][Len(aColsDet[naCols])]      := .F.		        		
		AADD( aCols   , aClone( aColsTmp ) )
		AADD( aColsDet, aClone( aColsDetTmp ) )		
		
        FTVDRecalImp(naCols,2,"IT_TES",SLO->LO_TES)   //Recalcular os impostos										   				   				
		
		naCols++
        //Validacao do produto
		FTVDProd(.F.)		
		n		  := naCols
		lInsLinha := .T.		
        nItem++
        
		DbSelectArea("SLO")
		DbSkip()
	End
	If lInsLinha
       naCols    := Len(aCols)-1
	   Asize(aCols,naCols)
	   Asize(aColsDet,naCols)	   
	   
	   FTVDSetMoeda(SLO->LO_MOEDA,SLO->LO_TXMOEDA)
	EndIf   
Else
	SLO->(DbSeek(xFilial("SLO")+cNumLay+cItem))
    
    If !MaFisFound("NF")
       MaFisIni( SLO->LO_CLIENTE, SLO->LO_LOJA, "C", "S", Nil, Nil, Nil, .F., "SB1", "FATA701" )
    Endif

    SA1->(DbSetOrder(1))
    SA1->(DbSeek(xFilial("SA1")+SLO->LO_CLIENTE+SLO->LO_LOJA))
	
	naCols := Len(aCols)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama as funcoes fiscais                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaFisFound("NF")
	   MaFisAdd( SLO->LO_PRODUTO,;		    // Produto
	             SLO->LO_TES,;				// Tes
				 SLO->LO_QUANT,;	    	// Quantidade
				 SLO->LO_VUNIT,;  			// Preco unitario
				 SLO->LO_VALDESC,;			// Valor do desconto
				 "",; 						// Numero da NF original
				 "",; 						// Serie da NF original
				 0,;						// Recno da NF original
				 0,; 						// Valor do frete do item
				 0,; 						// Valor da despesa do item
				 0,; 						// Valor do seguro do item
				 0,; 						// Valor do frete autonomo
				 SLO->LO_TOTAL + IIf(cPaisLoc == "BRA", SLO->LO_VALDESC, 0),; 	// Valor da mercadoria
				 0 )						// Valor da embalagem			
	Endif
	FTVDSetMoeda(SLO->LO_MOEDA,SLO->LO_TXMOEDA)

    nVlrSubTotal := MaFisRet( naCols, "IT_VALMERC" )				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao do aCols                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If nPosItem > 0
	   aCols[naCols][nPosItem ]:= StrZero(naCols,nTamItem)
	   M->LR_ITEM	            := StrZero(naCols,nTamItem)
	EndIf
			
	If nPosProd > 0
		aCols[naCols][nPosProd]	:= SLO->LO_PRODUTO
		M->LR_PRODUTO	        := SLO->LO_PRODUTO
	EndIf

	If nPosDescri > 0  
	   SB1->(DbSetOrder(1))
	   If SB1->(DbSeek(xFilial("SB1")+SLO->LO_PRODUTO))		    
	      aCols[naCols][nPosDescri]:= SB1->B1_DESC
		  M->LR_DESCRI	            := SB1->B1_DESC
	   EndIf   
	EndIf
                                                               
	If nPosQuant > 0
		aCols[naCols][nPosQuant] := SLO->LO_QUANT - SLO->LO_QUJE
		M->LR_QUANT			      := SLO->LO_QUANT - SLO->LO_QUJE
	EndIf
                                                             
	If nPosVlUnit > 0
		aCols[naCols][nPosVlUnit] := SLO->LO_VUNIT
		M->LR_VRUNIT	           := SLO->LO_VUNIT
	EndIf
                                                              
	If nPosVlItem > 0
		aCols[naCols][nPosVlItem] := SLO->LO_TOTAL
		M->LR_VLRITEM	           := SLO->LO_TOTAL       
	EndIf

	If nPosUM > 0
		aCols[naCols][nPosUM] := SLO->LO_UM
		M->LR_UM		       := SLO->LO_UM          
	EndIf

	If nPosDesc > 0
		aCols[naCols][nPosDesc]	:= SLO->LO_DESC
		M->LR_DESC		        := SLO->LO_DESC
	EndIf

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao do aColsDet                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                               
	If nPosItem > 0
	   aColsDet[naCols][nPosItem ]:= StrZero(naCols,nTamItem)
	EndIf

    If nPosProd > 0
	   aColsDet[naCols][nPosProd] := SLO->LO_PRODUTO
    EndIf
	
	If nPosLocal > 0
		aColsDet[naCols][nPosLocal] := SLO->LO_LOCAL
		M->LR_LOCAL		             := SLO->LO_LOCAL       
	EndIf
                                                                                                                       			 
	If nPosTES > 0
		aColsDet[naCols][nPosTES] := SLO->LO_TES
		M->LR_TES		           := SLO->LO_TES
	EndIf

    If nPosCF > 0
	   SF4->(DbSetOrder(1))
	   If SF4->(DbSeek(xFilial("SF4")+SLO->LO_TES))		    		
	      aColsDet[naCols][nPosCF]  := SF4->F4_CF
		  M->LR_CF		             := SF4->F4_CF
	   EndIf	   
    EndIf

    If nPosTabela > 0
	   aColsDet[naCols][nPosTabela] := cTabPad
	   M->LR_TABELA                  := cTabPad
	EndIf
		                                                             
	If nPosLay > 0
		aColsDet[naCols][nPosLay] := SLO->LO_NUMLAY
		M->LR_NUMLAY	           := SLO->LO_NUMLAY
	EndIf
				                                                     
   	If nPosItLay > 0
		aColsDet[naCols][nPosItLay] := SLO->LO_ITEM
		M->LR_ITEMLAY	             := SLO->LO_ITEM
	EndIf
	
    //Validacao do produto
	FTVDProd(.F.)				
	
	For nX := 1 to Len(aCols)-1
	   If aCols[nX][Len(aCols[nX])]
	      Loop
	   EndIf
	   nVlrSubTotal += aCols[nX][nPosVlItem] 
	Next nX
	nVlrSubTotal += FTVDT_ImpsV("1",2)
EndIf

FTVDT_Subtotal( 2, nVlrSubTotal )
FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )     

RestArea(aArea)
n := nLinTmp

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7SetMoedºAutor  ³ Vendas Clientes    º Data ³  20/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza as variaveis de moeda e sua taxa correspondente    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSetMoeda(nMoedaAtu, nTxMoedaAtu)
	
M->LQ_MOEDA  := Max(nMoedaAtu,1)
M->LQ_TXMOEDA:= nTxMoedaAtu
nMoedaCor    := M->LQ_MOEDA 
nTxMoeda     := M->LQ_TXMOEDA
nDecimais    := MsDecimais(nMoedaCor)
If MaFisFound("NF")
   MaFisAlt("NF_MOEDA",M->LQ_MOEDA)
   MaFisAlt("NF_TXMOEDA",M->LQ_TXMOEDA)
EndIf	   

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVD_ValDesc ³ Autor ³ Vendas Clientes      ³ Data ³ 19/05/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se o vendedor pode dar desconto, caso contrário pede a ³±±
±±³          ³ senha do supervisor para liberação do desconto                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVD_ValDesc(nTipo, nPerDesc, nVlrDesc)

Local lRet       := .T.										// Retorno da funcao
Local cAutorDesc := ""										// Autor do desconto
Local aDesc      := {"V", 0}								// Desconto
Local lFTVD7018    := ExistBlock("FTVD7018")					// Verifica se tem ponto de entrada.
Local nX		 := 0										// Contador
Local cFormDesc  := SuperGetMV( "MV_LJFORMD", .F., "1" )	// Caso nao exista o parametro assume "1" como DEFAULT
Local nPosPerDes := GdFieldPos("LR_DESC")					// Guarda posicao do campo LR_QUANT para procura no aCols										// Posicao do percentual de desconto
Local nPosVlrDes := GdFieldPos("LR_VALDESC")				// Posicao do valor do desconto
Local nPercAux   := 0

If (nPerDesc > 0) .OR. (nVlrDesc > 0)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Considera os descontos efetuados no aCols qdo realizado³
	//³no total                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aCols ) > 0 .AND. ( nPosPerDes > 0 .AND. nPosVlrDes > 0 )

		For nX := 1 To Len(aCols)
			If !aCols[nX][Len(aCols[nx])]
				If aCols[nX][nPosPerDes] > nPercAux
					nPercAux := aCols[nX][nPosPerDes]
				EndIf
				nVlrDesc += aCols[nX][nPosVlrDes]
			EndIf	
	    Next nX
   	    
   	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma maior percentual de desconto do item com o percentual de desconto global.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPerDesc += nPercAux

	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Com a soma dos percentuais , valida o maximo permitido ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If nPerDesc > 99.99 
			nPerDesc := 99.99
		EndIf	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valor do desconto nao permitido para o caixa atual / Desconto nao autorizado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFTVD7018

		lRet := ExecBlock("FTVD7018",.F.,.F.,{ nPerDesc , nVlrDesc, nTipo })

	Else
		                                                        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o considera % OU valor de desconto, ou, ³
		//³% E valor de desconto                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cFormDesc == "1"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tipo de validacao determinado pelo parametro MV_LJTPDES³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nTipo == 1             
				aDesc := { "P", nPerDesc }
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tipo de validacao determinado pelo parametro MV_LJTPDES ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf nTipo == 2         
				aDesc := { "V", nVlrDesc }
			EndIf
		
			lRet := FTVDProfile(11, @cAutorDesc, aDesc, nPerDesc, nVlrDesc)
		
		ElseIf cFormDesc == "2"
		
			lRet := FTVDProfile(11, @cAutorDesc, aDesc, nPerDesc, nVlrDesc)
	    
    	EndIf
	Endif 
	
EndIf
                                   
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDCancIT ºAutor  ³ Vendas Clientes    º Data ³  05/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Possibilita o cancelamento do item ao pressionar a tecla    º±±
±±º          ³delete sobre o item do aCols                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA - Venda Assistida Concomitante                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCancIT()
Local lRet 			:= .F.					// Variaval que retorna status da exclusao do item 
Local aArea			:= GetArea()
Local nIndSB0		:= 0			        // Para guardar o nr do indice atual SB0
Local nIndSB1		:= 0				    // Para guardar o nr do indice atual SB1 
Local nIndSF4		:= 0					// Para guardar o nr do indice atual SF4
Local nIndSL1		:= 0					// Para guardar o nr do indice atual SL1
Local nIndSA1		:= 0					// Para guardar o nr do indice atual SA1
Local nRegSB0		:= 0 					// Para guardar o nr do registro no arq  SB0
Local nRegSB1		:= 0					// Para guardar o nr do registro no arq  SB1
Local nRegSF4		:= 0					// Para guardar o nr do registro no arq  SF4
Local nRegSL1		:= 0					// Para guardar o nr do registro no arq  SL1
Local nRegSA1		:= 0					// Para guardar o nr do registro no arq  SA1
Local cSup 			:= Space(15)
Local cQualItem 	:= ""
Local nCancItem		:= 0
Local nPosProd  	:= GdFieldPos("LR_PRODUTO")
Local nPosQuant 	:= GdFieldPos("LR_QUANT")
Local nPosDesU  	:= GdFieldPos("LR_VALDESC")
Local nPosTotIt 	:= GdFieldPos("LR_VLRITEM")
Local nPosTes		:= GdFieldPos("LR_TES", aHeaderDet)   
Local nPosValIpi	:= GdFieldPos("LR_VALIPI", aHeaderDet)  
Local cCodProd  	:= ""
Local cDescProd 	:= ""
Local cQuant		:= ""
Local cUnit	  		:= ""
Local cTotIt		:= "" 	
Local cDesconto 	:= ""
Local cElemen		:= ""
Local nPerRet		:= 0
Local iRetorno  	:= 0
Local cRet			:= " "
Local nFor			:= 1										// controle de loop
Local aSeqImp		:= {}            			
Local nItemCanc		:= 0
Local nItemImpr		:= 0     
Local lMvDescISS	:= SuperGetMV("MV_DESCISS",,.F.)			// Indica se ha desconto do iss no financeiro
Local nMvAliqISS	:= SuperGetMV("MV_ALIQISS",,5)				// Aliquota do ISS
Local cMvCodBar		:= SuperGetMV("MV_CODBAR",,"S")				// Define se imprime o cod de barra no cupom fiscal
Local cMvTpSolCf	:= SuperGetMV("MV_TPSOLCF",,"S,F")			// Tipos de clientes que possuem icms solidario
Local aIcmsSol      := {}                                       // Aramzena nBaseRet, nValRet e nPerSol
Local nBaseRet      := 0                                        // Retorno da Base do ICMS Solidario
Local nValRet       := 0                                        // Retorno do Valor do ICMS Solidario
Local nPerSol       := 0                                        // Percentaual da aliquota do ICMS Solidario
Local nVlrIPI       := 0
Local aTamL2QUANT	:= TamSX3("L2_QUANT")						// Tamanho e decimal do campo L2_QUANT
Local aTamL2VrUnit  := TamSx3("L2_VRUNIT")						// Tamanho e decimal do campo L2_VRUNIT
Local aTamL2VlrItem	:= TamSx3("L2_VLRITEM")						// Tamanho e decimal do campo L2_VLRITEM
Local aLjExcecao	 := {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica os itens que nao estao deletados para enviar o item correto para cancelamento  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 To Len(aCols)
	If !aCols[nFor][Len(aCols[nFor])]
		nItemImpr++
		Aadd(aSeqImp,{nFor,nItemImpr})
	Else
		Aadd(aSeqImp,{nFor,0})
	EndIf
Next nFor

nItemCanc := Ascan( aSeqImp, {|Z| Z[1] == N})
If aSeqImp[nItemCanc][2] == 0
	lRet := .T.
Else  
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|Obtem qual item deverá ser cancelado no ECF 		    			 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCancItem := aSeqImp[nItemCanc][1]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se é possivel cancelar todos ou só o ultimo item         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iRetorno 	:= IfStatus(nHdlECF, "4", @cQualItem)
	If Upper(AllTrim(cQualItem))<>"TODOS"			//Posso cancelar qualquer item da impressora
		If nCancItem < Len(aSeqItem)
			If !isBlind()     
				MsgAlert( STR0041 ) //"Esta impressora só permite o cancelamento do último item, para cancelar o cupom fiscal, Cancele ou Salve o orçamento."
			Else
				ConOut( STR0041 ) //"Esta impressora só permite o cancelamento do último item, para cancelar o cupom fiscal, Cancele ou Salve o orçamento."
			EndIf		
		EndIf
	EndIF
	
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o status do ECF                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iRetorno := IFStatus(nHdlECF, "9", @cRet)
	If iRetorno <> 0
		lRet := .F.
	Else
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona os arquivos                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SB1")
		nIndSB1:=IndexOrd()
		nRegSB1:=Recno()
		DbSetOrder(1)
		SB1->( DbSeek( xFilial("SB1") + aCols[n][nPosProd]) )
		
		DbSelectArea("SB0")
		nIndSB0:=IndexOrd()
		nRegSB0:=Recno()
		DbSetOrder(1)
		SB0->( DbSeek( xFilial("SB0") + aCols[n][nPosProd]) )
		
		DbSelectArea("SF4")
		nIndSF4:=IndexOrd()
		nRegSF4:=Recno()
		DbSetOrder(1)
		SF4->( DbSeek( xFilial("SF4") + aColsDet[n][nPosTes] ) )
		
		aLjExcecao := MaFisRet(nCancItem,"IT_EXCECAO")
		
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a situacao tributaria do item                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ISS == "S" .AND. ( ( ( SA1->A1_RECISS == "1" .AND. lMvDescIss ) .OR. ( SA1->A1_RECISS <> "1" ) ) )
			cSitTrib := "S" + AllTrim (Str( IIF( SB1->B1_ALIQISS > 0, SB1->B1_ALIQISS, nMvAliqISS ),5,2 ) )

		ElseIf ((SB1->B1_PICMRET > 0 .OR. SB1->B1_PICMENT > 0) .OR. (Len(aLjExcecao) > 0 .AND. (aLjExcecao[3] > 0 .OR. aLjExcecao[16] > 0 )) );
				.AND. SA1->A1_TIPO $ cMvTpSolCf .AND. SF4->F4_BSICMST <> 100
			cSitTrib := "F"										// Substituicao tributaria (Icms Solidario)

		ElseIf SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100
			If lCenVenda
				nAliqRed := SF4->F4_BASEICM			
			Else	
				nAliqRed := SB0->B0_ALIQRED							// Considero a alíquota de redução do cadastro de produtos
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Foi aberto um ponto de entrada para que o cliente possa utilizar ³
			//³a aliquota de redução que cadastrou na tabela SL4 ao invés de    ³
			//³utilizar a do SB0					                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("FTVD7017")
				nAliqRed := ExecBlock("FTVD7017",.F.,.F.)
				If Valtype(nAliqRed) <> "N" .OR. nAliqRed >= 100
					If lCenVenda
						nAliqRed := SF4->F4_BASEICM			
					Else	
						nAliqRed := SB0->B0_ALIQRED							// Considero a alíquota de redução do cadastro de produtos
					EndIf
				Endif
			Endif
			cSitTrib := "T" + AllTrim(Str(nAliqRed,5,2))		// Com redução de Icms na Base de Cálculo do Imposto
		
		ElseIf SF4->F4_LFICM == "I"								// Isento
			cSitTrib := "I"
		
		ElseIf SF4->F4_LFICM == "N"								// N„o sujeito a ICMS
			cSitTrib := "N"
		
		Else													// Com ICMS
			nAliquota := AliqIcms("N","S",SA1->A1_TIPO,"I")
			cSitTrib := "T" + AllTrim(Str(nAliquota,5,2))
		
		EndIf
		
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta o codigo do produto                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cMvCodBar == "S"  .AND. !Empty(SB1->B1_CODBAR)
			cCodProd  := Substr(SB1->B1_CODBAR,1,13)
		Else
			cCodProd  := aCols[n][nPosProd]
		EndIF
    
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta as variaveis para enviar o comando de cancelamento    ³
		//³ para o ECF                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPosValIpi > 0   
		   nVlrIPI := aColsDet[n][nPosValIpi]
		EndIf
		
		cDescProd := SB1->B1_DESC
		cQuant    := StrZero(aCols[n][nPosQuant],aTamL2QUANT[1], aTamL2QUANT[2])
		cUnit     := Str((aCols[n][nPosTotIt]+ aCols[n][nPosDesU]+nVlrIPI)/aCols[n][nPosQuant],aTamL2VrUnit[1] ,nDecimais)
		cTotIt    := Str((aCols[n][nPosTotIt]+ aCols[n][nPosDesU]+nVlrIPI),aTamL2VlrItem[1] ,nDecimais)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Segundo a legislacao o cliente quando estiver configurado como solidario³
		//³A1_TIPO = 'S' deverá sempre ser tributado, independente da configuracao ³
		//³do TES.                                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SA1->A1_TIPO $ cMvTpSolCf .OR. ( SA1->A1_TIPO == "S" )) .AND. (SF4->F4_INCSOL <> "N")
		    If SB1->B1_PICMRET > 0 .OR. SB1->B1_VLR_ICM > 0 .OR. !Empty( SB1->B1_GRTRIB )			
			   nBaseRet := MaFisRet(1,"IT_BASESOL")
			   nValRet  := MaFisRet(1,"IT_VALSOL")
			   nPerSol  := MaFisRet(1,"IT_ALIQSOL")
			EndIf   
			aIcmsSol := { nBaseRet ,nValRet ,nPerSol }
			cUnit    := Str(Val(cUnit) + (aIcmsSol[2]/Val(cQuant)),aTamL2VrUnit[1], aTamL2VrUnit[2] )
			cTotIt   := Str(Val(cUnit) * Val(cQuant),aTamL2VlrItem[1] ,nDecimais)
		EndIf
		
		cDesconto := Str(aCols[n][nPosDesU],8,2)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Envia o comando de cancelamento para o ECF                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iRetorno := IFCancItem(nHdlECF,Str(nCancItem,3),cCodProd,cDescProd,cQuant,cUnit,cDesconto,cSitTrib)
		If iRetorno == 0
			lRet := .T.
		Else
			lRet := .F.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retornando as posições originais do arquivo                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SA1")
		If nIndSA1 > 0
			DbSetOrder(nIndSA1)
		EndIf
		If nRegSA1 > 0
			GoTo(nRegSA1)
		EndIF
		
		DbSelectArea("SB1")
		If nIndSB1 > 0
			DbSetOrder(nIndSB1)
		EndIf
		If nRegSB1 > 0
			GoTo(nRegSB1)
		EndIF
		
		DbSelectArea("SB0")
		If nIndSB0 > 0
			DbSetOrder(nIndSB0)
		EndIf
		If nRegSB0 > 0
			GoTo(nRegSB0)
		EndIF
		
		DbSelectArea("SF4")
		If nIndSF4 > 0
			DbSetOrder(nIndSF4)
		EndIf
		If nRegSF4 > 0
			GoTo(nRegSF4)
		EndIF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retornando à área original do arquivo                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aArea) > 0
			RestArea(aArea)
		EndIf
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDDefTab ºAutor  ³ Vendas Clientes    º Data ³  22/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao gerada para controlar a tabela em uso por linha.    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAplicacao ³ Funcao de uso generico                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDDefTab(lGravaTab) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTabela     := cTabPad
Local nPosTabela  := aScan(aPosCpoDet, {|x| Trim(Upper(x[1])) == "LR_TABELA"})  // Posicao da tabela de precos.
Default lGravaTab := .F.

If Len(aColsDet) >= n
	If !lGravaTab
		If !Empty(aColsDet[n][nPosTabela])
			cTabela := aColsDet[n][nPosTabela]
		Endif
	Else
		aColsDet[n][nPosTabela] := cTabPad
	Endif
Endif

Return (cTabela)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVassConcºAutor³ Vendas Clientes    º Data ³  24/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Indica se utiliza Impressao do Cupom Fiscal Concomitante.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 - Determina qual o tipo do documento da Venda.       º±±
±±º          ³     0 - Apenas retorna a variavel estatica lImpConc        º±±
±±º          ³     1 - Altera o Tipo de Impressao para Cupom Fiscal       º±±
±±º          ³     2 - Altera o Tipo de Impressao para Nota Fiscal        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVassConc(nTipoDoc)
Local	lVassConc	:= .F.					//Utiliza Venda Concomitante
Local 	cCNPJ := SM0->M0_CGC               //Cnpj da Loja 

DEFAULT	nTipoDoc	:= 0					//Tipo de documento para emissao

Static	lImpConc	:= .F.					//Determina se deve efetuar a impressao Concomitante

If nTipoDoc <> 0

	cLQCliente := ""						//Reinicializa o cliente

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se eh usuario Fiscal.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFiscal
		//Verifica se e necessario verificar o CNPJ para nao concomitancia
		If LJAnalisaLeg(32)[1]
			If LjNVCC(cCNPJ)
				lVassConc := .F.
			Else
				lVassConc := .T.
			EndIf	
		Else
			lVassConc := SuperGetMV("MV_LJVACC",,.F.)
		EndIf	
	EndIf
	
	If lVassConc .AND. FTVDConcNota()
		If nTipoDoc == 1		//Cupom Fiscal
			lVassConc := .T.
		ElseIf nTipoDoc == 2	//Nota Fiscal
			lVassConc := .F.
		EndIf
	EndIf
	lImpConc := lVassConc
EndIf

Return lImpConc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDConcNota ºAutor  ³ Vendas Clientes         º Data ³ 14/09/07 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verificar se a empresa logada utiliza ECF concomitante e      º±±
±±º          ³ possui autorizacao para emitir nota                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T. - filial pode utilizar ECF concomitante e nota            º±±
±±º          ³ .F. - filial nao pode utilizar                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDConcNota()
Local lFisNota	:= SuperGetMV("MV_FISNOTA",,.F.)	// Verifica se esta configurado para emissao de NF
Local lLjvacc	:= SuperGetMV("MV_LJVACC",, .F.)	// Verifica se esta configurado para impressao concomitante
Local lRet		:= .F. 								// Retorno da funcao

If LjNfPafEcf(SM0->M0_CGC) 
	If lFisNota .AND. lFiscal .AND. lLjvacc
		lRet := .T.
    EndIf
Else
If lFisNota .AND. lFiscal
	lRet := .T.
EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGetFret ºAutor  ³ Vendas Clientes         º Data ³ 02/02/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna a variavel logica (static) lFreteAlt				     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Logico											             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGetFret()
Return lFreteAlt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDSetFret ºAutor  ³ Vendas Clientes         º Data ³ 02/02/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atribui valor a variavel logica (static) lFreteAlt			 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ 													             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSetFret(lAlterado)
	lFreteAlt := lAlterado
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDSetDescAnt ºAutor  ³ Vendas Clientes      º Data ³ 02/02/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atribui valor a variavel logica (static) nDescAnt			 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ 													             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSetDescAnt( nValor )
nDescAnt := nValor
Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGetDescAnt ºAutor  ³ Vendas Clientes      º Data ³ 02/02/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna o valor da variavel logica (static) nDescAnt			 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ 													             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGetDescAnt()
Return (nDescAnt)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRegDescºAutor  ³Vendas CRM          º Data ³  30/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula o valor do item, aplicando descontos da regra de    º±±
±±º          ³descontos, quando houver regras cadastradas.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Codigo do produto digitado                          º±±
±±º          ³ExpL2 - Indica se utiliza venda concomitante                º±±
±±º          ³ExpA3 - aCols da Venda assistida                            º±±
±±º          ³ExpA4 - aHeader da Venda assistida                          º±±
±±º          ³ExpN5 - Quantidade vendida                                  º±±
±±º          ³ExpL6 - Indica se eh um produto bonificado                  º±±
±±º          ³ExpL7 - Indica se houve desconto no total pela reg. de desc.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDRegDesc(     cProduto, lVAssConc     , aCols , aHeader       ,;
							nQuant	, lBonus	, lDescCab)   
Local lRet		:= .T.
Local nTotal	:= 0
Local nPValDsc	:= aScan(aHeader,{|x|AllTrim(x[2]) == "LR_VALDESC" })
Local nPDelet	:= Len(aHeader)+1
Local nValDscIt	:= 0
Local bSomaDsc	:= { |x| nValDscIt += If(x[nPDelet],0,x[nPValDsc])}
Local lDescRegr	:= .F.  
Local nPosCodReg  := Ascan(aHeaderDet,{|x|AllTrim(x[2])=="LR_CODREG"})	    // Posicao do campo do codigo da Regra de desconto              
Local nPosVlDesR  := Ascan(aHeaderDet,{|x|AllTrim(x[2])=="LR_VLDESRE"})     // Posicao do campo do valor consedido pela regra de desconto   
Local cCodRegDe   := ""                                                     // Codigo da Regra de desconto usada        				
Local nVlDesReg   := 0                                                      // Valor de desconto consedido pela regra de desconto      

DEFAULT lDescCab:= .F. 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o valor do item 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
If lVAssConc

	If lCenVenda
		lDescRegr := FTVdescItem(cProduto  , M->LQ_CLIENTE	, M->LQ_LOJA, nQuant,;
								@cCodRegDe, @nVlDesReg ) 
	EndIf
		
	lRet   		:= FTVDVlItem(Nil,lDescRegr,lBonus)	
	
	If lCenVenda
		aEval( aCols, bSomaDsc )
		nTotal		:= FTVDT_Subtotal(2) + FTVDT_DscV(2) + nValDscIt
		lDescCab    := FTVdescCab(	cProduto, M->LQ_CLIENTE	, M->LQ_LOJA	, @aCols	,;
					             	@aHeader, nTotal		) 
		
		If nPosCodReg > 0 			             	
			aColsDet[n][nPosCodReg] := cCodRegDe
		EndIf
		
		If nPosVlDesR > 0
			aColsDet[n][nPosVlDesR] := nVlDesReg
		EndIf	
	EndIf
	
Else    

	If (lRet := FTVDVlItem(Nil,lDescRegr,lBonus))
		If lCenVenda
			lDescRegr := FTVdescItem(cProduto, M->LQ_CLIENTE	, M->LQ_LOJA, nQuant,; 
									@cCodRegDe, @nVlDesReg ) 
										
			aEval( aCols, bSomaDsc )
			nTotal	:= FTVDT_Subtotal(2) + FTVDT_DscV(2) + nValDscIt
			lDescCab:=FTVdescCab(	cProduto, M->LQ_CLIENTE	, M->LQ_LOJA	, @aCols	,;
					            	@aHeader, nTotal		) 
					            	
			If nPosCodReg > 0 			             	
				aColsDet[n][nPosCodReg] := cCodRegDe
			EndIf				
				
			If nPosVlDesR > 0				
				aColsDet[n][nPosVlDesR] := nVlDesReg
			EndIf
		EndIf		
	EndIf

EndIf

Return lRet               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FATA701A  ºAutor  ³Vendas CRM           º Data ³  08/16/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inicializa as variaveis fiscais para o correto calculo     º±±
±±º          ³ do Suframa                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Valor de Suframa											  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍº±±
±±ºUso       ³ Fata701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FTVDSuframa()

Local aArea			:= GetArea()
Local aAreaSA1      := SA1->(GetArea())
Local aAreaSF4      := SF4->(GetArea())
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]			// Posicao da codigo do produto
Local nPosDescri	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESCRI"})][2]				// Posicao da codigo do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]				// Posicao da Quantidade
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]				// Posicao do Valor unitario do item
Local nPosVlItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]			// Posicao do Valor do item
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESC"})][2]				// Posicao do percentual de desconto
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]			// Posicao do valor de desconto
Local nPosPrcTab	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PRCTAB"})						// Posicao do Preco de Tabela
Local nPosDtDProp	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESCPRO"})						// Posicao do Desconto proporcional
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_RESERVA"})						// Posicao do codigo da reserva
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCAL"})						// Posicao do local (armazem)
Local nPosLoteCtl	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOTECTL"})						// Posicao do lote do produto
Local nPosSubLote	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_NLOTE"})						// Posicao do sublote do produto
Local nPosDtTes		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})							// Posicao do Codigo do TES  
Local nPosDtCF		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_CF"})							// Posicao do Codigo do CF 
Local nX        	:= 0                                                                                // Variavel a ser utilizada no FOR
Local nPrcLista 	:= 0                                                                                // Variavel para armazenar o preço de lista
Local nValMerc  	:= 0                                                                                // Variavel para armazenar o valor de mercado do item
Local nDesconto 	:= 0                                                                                // Variavel para armazenar o valor de desconto
Local cProduto  	:= ""                                                                               // Variavel para armazenar o codigo do produto
Local nSuframa  	:= 0                                                                                // Variavel para armazenar e retornar o valor de suframa

SA1->(DbSetOrder(1))
If SA1->(MsSeek(xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA))

	MaFisSave()
	MaFisEnd() 
	MaFisIni(M->LQ_CLIENTE,;	// 1-Codigo Cliente/Fornecedor
		M->LQ_LOJA,;			// 2-Loja do Cliente/Fornecedor
		"C",;					// 3-C:Cliente , F:Fornecedor
		"S",;					// 4-Tipo da NF
		SA1->A1_TIPO,;			// 5-Tipo do Cliente/Fornecedor
		Nil,;					// 06-Relacao de Impostos que suportados no arquivo
		Nil,;					// 07-Tipo de complemento
		Nil,;					// 08-Permite Incluir Impostos no Rodape .T./.F.
		Nil,;					// 09-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
		"MATA461",;				// 10-Nome da rotina que esta utilizando a funcao
		Nil,;					// 11-Tipo de documento
		Nil,;					// 12-Especie do documento
		Nil,;					// 13-Codigo e Loja do Prospect 
		Nil,;					// 14-Grupo Cliente
		Nil,;					// 15-Recolhe ISS
		Nil,;					// 16-Codigo do cliente de entrega na nota fiscal de saida
		Nil,;					// 17-Loja do cliente de entrega na nota fiscal de saida
		Nil)					// 18-Informacoes do transportador [01]-UF,[02]-TPTRANS
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Agrega os itens para a funcao fiscal         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosProd > 0 .And. nPosValDesc > 0 .And. nPosVlUnit > 0 .And. nPosQuant > 0 .And. nPosDtTes > 0
		For nX := 1 To Len(aCols)
	
			If !aTail(aColsDet[nX]) .AND. !Empty(aCols[nX][nPosProd])		
				
				cProduto := aCols[nX][nPosProd]
				MatGrdPrRf(@cProduto)
	
	            SF4->(dbSetOrder(1))
	            SF4->(MsSeek(xFilial("SF4")+aColsDet[nX][nPosDtTes]))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Armazena os valores para inicializar a MATXFIS     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nValMerc  := aCols[nX][nPosVlItem]
				nPrcLista := aCols[nX][nPosVlUnit]
				nDesconto := aCols[nX][nPosValDesc]
				
				//Para os outros paises, este tratamento e feito no programas que calculam os impostos.
				If cPaisLoc=="BRA" .or. GetNewPar('MV_DESCSAI','1') == "2"
					nValMerc  += nDesconto
				Endif
									
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Agrega os itens para a funcao fiscal         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisAdd(cProduto,;   				// 1-Codigo do Produto ( Obrigatorio )
					aColsDet[nX][nPosDtTes],;	   	// 2-Codigo do TES ( Opcional )
					aCols[nX][nPosQuant],;  		// 3-Quantidade ( Obrigatorio )
					nPrcLista,;		  				// 4-Preco Unitario ( Obrigatorio )
					nDesconto,; 					// 5-Valor do Desconto ( Opcional )
					"",;	   						// 6-Numero da NF Original ( Devolucao/Benef )
					"",;							// 7-Serie da NF Original ( Devolucao/Benef )
					0,;								// 8-RecNo da NF Original no arq SD1/SD2
					0,;								// 9-Valor do Frete do Item ( Opcional )
					0,;								// 10-Valor da Despesa do item ( Opcional )
					0,;								// 11-Valor do Seguro do item ( Opcional )
					0,;								// 12-Valor do Frete Autonomo ( Opcional )
					nValMerc,;						// 13-Valor da Mercadoria ( Obrigatorio )
					0)
			EndIf
	   	Next nX
	   	
	EndIf
		
	nSuframa:= MaFisRet(, "NF_DESCZF")
	
EndIf	

RestArea(aAreaSA1)
RestArea(aAreaSF4)
RestArea(aArea)


Return(nSuframa)	
