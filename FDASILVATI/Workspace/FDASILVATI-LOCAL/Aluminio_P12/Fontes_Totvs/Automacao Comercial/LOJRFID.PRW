#INCLUDE "PROTHEUS.CH" 
#INCLUDE "LOJRFID.CH" 
#INCLUDE "POSCSS.CH"
#INCLUDE "STPOS.CH" 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} LJRFIDProd
Consulta informacoes dos produtos

@param   ExpC1 - Filial
@param   ExpA2 - Array com Codigos dos produtos
@param   ExpC3 - Local do produto
@author  Varejo
@version P11.5
@since   22/07/2014
@return  ExpA1 - Estrutura contendo informacoes do produto	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJRFIDProd( cFil , aProds , cLocalProd )

Local aArea	    	:= GetArea() 		// Guarda area atual
Local aRet				:= {}		 		// Array de retorno da funcao com informacoes do estoque do produto
Local lContinua 		:= .T. 			// Retorno
Local cDescProd		:= ""				// Descricao do Produto
Local cCodBar			:= ""				// Codigo de barras
Local nCustoUniR		:= 0				// Custo Unitario Reposicao	
Local nSaldoEtq		:= 0				// Saldo atual do produto
Local cCodProd		:= ""				// Descricao do Produto 
Local nX				:= 0				// Contador
                                            
Default cFil	 		:= xFilial("SB1")	// Codigo da Filial
Default aProds		:= {}    	 		// Codigo do Produto De
Default cLocalProd	:= ""    	 		// Codigo do Local


If Len(aProds) > 0

	For nX := 1 to Len(aProds)

		lContinua		:= .T.
		cCodProd      :=	PadL( AllTrim( aProds[nX][1] ) + Space(TamSX3("B1_COD")[1]), TamSX3("B1_COD")[1] )
		cDescProd		:= ""				// Descricao do Produto
		cCodBar		:= ""				// Codigo de barras
		nCustoUniR		:= 0				// Custo Unitario Reposicao	
		nSaldoEtq		:= 0				// Saldo atual do produto
		
		DbSelectArea("SB1")
		DbSetOrder(1)//B1_FILIAL+B1_COD
		If !DbSeek(xFilial("SB1") + cCodProd,.T.)
			lContinua	:= .F.	
			STLogInt( ProcName() , cCodProd + ": " + STR0001 )	//"Não encontrou produto na tabela de produtos SB1"
			aRet				:= {}
		Else
			cDescProd		:= SB1->B1_DESC
		
			If Empty(cLocalProd)
				cLocalProd := SB1->B1_LOCPAD
			EndIf	
	
			DbSelectArea("SB2")
			DbSetOrder(1)//B2_FILIAL+B2_COD+B2_LOCAL  
			If !DbSeek(xFilial("SB2")  + cCodProd + cLocalProd,.T.)
				lContinua	:= .F.	
				STLogInt( ProcName() , cCodProd + ": " + STR0002 ) 	//"Não encontrou produto na tabela de estoque"
			Else
				nSaldoEtq 		:= LJ742ESTQ( cCodProd , .T. , cLocalProd  )
				nCustoUniR 	:= SB2->&(SuperGetMv("MV_RFIDCM",.F.,"B2_CM1"))			//Custo Unitario Reposicao 
			EndIf
		
		
		EndIf

		If lContinua
			Aadd(aRet,{;
							cCodProd			,;	//01 - Codigo do produto 
							nCustoUniR			,;	//02 - Custo Unitario Reposicao			
							nSaldoEtq			})	//03 - Saldo atual do produto 
		EndIf					
						
		Next nX
		
	EndIf							

//Restaura area anterior
RestArea( aArea )

Return aRet 


//-------------------------------------------------------------------
/*/{Protheus.doc} LJRFPesqProd
Consulta informacoes dos produtos

@author  Varejo
@version P11.5
@since   22/07/2014
@return  ExpA1 - Estrutura contendo informacoes do produto	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJRFPesqProd()

Local aItensErro 		:= {} 		//Itens com erro 
Local aItens			:= {} 		//Itens recebidos via WS 
Local cMsg		 		:= ""		//Mensagem
Local lOk		 		:= .F.		//Controle
Local nX				:= 0		//Contador
Local oSvc	    		:= Nil		//Objeto para WebService
Local oRetWs    		:= Nil		//Retorno Objeto WebService
Local nTimeOut		:= Val( SuperGetMv("MV_TERFID",,"3000") )	//Timeout padrão em milessegundos
Local lWSAtivo		:= .F.		//Guarda se o WS esta ativo
Local lPOS 			:= FindFunction("STFIsPOS") .AND. STFIsPOS() //Se é TOTVS PDV? 
Local cIdRFID			:= "1"		//ID do Leitor RFID cadastrado no sistema TOTVS RFID da PC Sistemas
Local nTotalSale		:= 0		//Valor total da venda
Local oTotal			:= Nil		//Objeto total
Local nRet 			:= 0		//Retorno da pergunta ao usuario

If SLG->(FieldPos("LG_IDRFID") > 0)  

	If lPOS
		cIdRFID := STFGetStation("IDRFID")
	Else
		cIdRFID := LJGetStation("IDRFID")
	EndIf
	
	If Empty(cIdRFID)
		cIdRFID	:= "1"
	EndIf
	
EndIf

If lPOS
	oTotal		:= STFGetTot()
	nTotalSale := oTotal:GetValue("L1_VLRTOT") 
Else
	nTotalSale := Lj7T_Total(2)
EndIf

If nTotalSale > 0

	nRet := STMsgRFID( 	STR0010 	, STR0011  + Chr(13) + Chr(10) 		+ ;  	//"RFID" ### "Já foram lançados itens na venda atual."
							STR0012  	+ Chr(13)  + Chr(10)				 	+ ; 	//"   - Você pode Incluir novos Itens na venda,"
							STR0013 											) 		//  "     ou pode substituir os Itens da venda."
								
	If	nRet == 0
		//se clicou em cancelar sai da rotina
		Return Nil
	ElseIf nRet == 2
		//Cancela os itens da venda
		If lPOS
			STBDelAllItens()
		Else
			LjDelAllItens()
		EndIf	
	EndIf						
EndIf

oSvc      := WSrfidService():New()                 
oSvc:_URL := LJ742FndEnd()

oSvc:CCODIGOFILIAL   	:= FWCodFil()
oSvc:NIDLEITOR		   	:= Val(cIdRFID)	   //ID do Leitor RFID cadastrado no sistema TOTVS RFID da PC Sistemas
oSvc:NTIMEOUT		   		:= nTimeOut  

If oSvc:iniciarAntena()
	cc := .T.
	oRetWs := OSVC:OWSCONFERENCIA:OWSITENS:OWSITEM
	If Len(oRetWs) > 0
	
		For nX := 1 To Len(oRetWs)
			Aadd(aItens, { oRetWs[nX]:CCODIGO 	, oRetWs[nX]:NQUANTIDADE  })
			STLogInt( ProcName() , STR0006 + ": " + AllTrim(oRetWs[nX]:CCODIGO )	, STR0007 + ": " +AllTrim(STR(oRetWs[nX]:NQUANTIDADE) ) ) //"Produto"###"Quantidade"
		Next nX
	EndIf
Else
	Conout(GetWSCError())
	STLogInt( ProcName() , GetWSCError() )
	Alert(STR0004 + ". " + STR0008 + CRLF + GetWSCError()) //"Atenção" ###"Sem conexão com WebService. Verifique o servidor e as configurações."
EndIf

If Len(aItens) > 0
	For nX := 1 To Len(aItens)
	
		If lPOS
			lOk := STRFIDProd( aItens[nX][1] , aItens[nX][2])
		Else
			lOk := Lj7LancItem( aItens[nX][1] , aItens[nX][2] )
		EndIf
		
		If !lOk
			Aadd( aItensErro , { aItens[nX][1] } )	
		EndIf			 
		
	Next nX
ElseIf lWSAtivo
	Alert(STR0009)//"Nenhum Item econtrado na leitura RFID, Aproxime os Itens da Antena e tente novamente!"
EndIf	

If Len(aItensErro) > 0

	cMsg := STR0004 + ", " + STR0005	//"Atenção" ### " O(s) iten(s) abaixo não puderam ser registrados. Verifique Manualmente."
	For nX := 1 To Len(aItensErro)		
		cMsg += CRLF + STR0006 + ": " + aItensErro[nX][1] //"Produto"
	Next nX	
	
	Alert(cMsg)
	
EndIf	
	
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} STRFIDProd
Adiciona produto na venda atual 

@param   ExpC1 - Codigo do produto
@param   ExpN2 - Quantidade do produto
@author  Varejo
@version P11.5
@since   22/07/2014
@return  ExpL1 - Retorna se adicionou ou produto	
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STRFIDProd( cCodProd , nQuant )

Local nItemLine   	:= 0				// Linha do item
Local oModelSale  	:= STDGPBModel() 	// Model de venda
Local lRet				:= .F.				// Retorno

Default cCodProd		:= ""
Default nQuant		:= 1


//Seta a quantidade 
STBSetQuant( nQuant )

If oModelSale:GetModel("SL2DETAIL"):Length() == 1 .AND. Empty(STDGPBasket("SL2","L2_NUM",1))
	nItemLine := 1
Else
	nItemLine := oModelSale:GetModel("SL2DETAIL"):Length()+1
EndIf

// Dispara o registro de item
lRet	:= STWItemReg( nItemLine, cCodProd )

//Atualiza interface
STIGridCupRefresh()

STIExchangePanel( { || STIPanItemRegister() } )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STBDelAllItens
Function Exclui item da venda atual Totvs PDV

@author  Varejo
@version P11.8
@since   22/07/2014
@return  lRet				Retorna se deletou com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBDelAllItens() 

Local nX 		 		:= 0   // contador
Local lRet 		 	:= .F.	// Retorna se deletou
Local oModelSale  	:= STDGPBModel() 	// Model de venda

If oModelSale:GetModel("SL2DETAIL"):Length() > 0

	For nX := 1 to  oModelSale:GetModel("SL2DETAIL"):Length()
	   	STWItemCancel( STDGPBasket("SL2","L2_PRODUTO",nX) )	   
	   	lRet 		 := .T.		
	Next nX 

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} LjDelAllItens
Function Exclui itens da venda atual venda assistida

@author  Varejo
@version P11.8
@since   22/07/2014
@return  lRet				Retorna se deletou com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjDelAllItens() 

Local nX 		 	:= 0   	// contador
Local lRet 		 := .F.	// Retorna se deletou

If Len(aCols) > 0

	For nX := 1 to  Len(aCols)
	
		oGetVA:GoTo(nX)
		Lj7ValDel(, ,  , ,.T.)	
		
		aCols[nX][Len(aCols[nX])]		:= .T.
		If Len(aColsDet) >= nX
		   aColsDet[nX][Len(aColsDet[nX])] 	:= .T.
		EndIf   

	   	lRet 		 := .T.		
	Next nX 

EndIf

Return lRet

//-------------------------------------------------------------------	
/*/{Protheus.doc} STLogInt
Grava LOG da integracao se estiver habilitado no arquivo ini
@param cRotina	 	Rotina que está gravando a msg no LOG
@param cMsg	 	Mensagem a ser gravada no Log

@author  Varejo
@version P11.8
@since   29/05/2014
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------	
Function STLogInt( cRotina, cMsg )

Local cMsgLog		:= ""			//Mensagem montada
Local cFile		:= ""  		//Gravado a partir do RootPath
Local nHnd			:=	0			//Controle arquivo txt

Default cRotina	:= "" 
Default cMsg		:= "" 

If SuperGetMv("MV_RFIDLOG",, .F.)

	If !ExistDir("LOG\LOGINT\")
		MakeDir("LOG\LOGINT\")
	EndIf
	
	cMsgLog := DToc(Date()) + " - " + Left(Time(),8)	 + " " + cRotina  + " : " + cMsg + Chr(13) + Chr(10)
	Conout(cMsgLog)
	
	cFile		:= "LOG\LOGINT\LOGINT.LOG"
	If !File(cFile)
		nHnd	:= FCreate( cFile )
	Else
		nHnd	:= FOpen( cFile, 2 )
	EndIf
	
	FSeek(  nHnd , 0       , 2 )
	FWrite( nHnd , cMsgLog )	
	FClose( nHnd )
	
EndIf	

Return Nil

//-------------------------------------------------------------------	
/*/{Protheus.doc} STMsgRFID
Exibe mensagem de tela para o usuario com opçoes
@param cTitulo	 	Titulo da janela
@param cMsg	 	Mensagem a ser exibida

@author  Varejo
@version P11.8
@since   29/05/2014
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------	
Function STMsgRFID( cTitulo , cMsg )  
      
Local oBtnInserir			:=	Nil				//Obj botao inserir
Local oBtnSubstituir		:=	Nil				//Obj botao substituir
Local oBtnCancelar		:=	Nil				//Obj botao cancelar
Local oSayMsg				:=	Nil				//Obj say mensagem
Local oDlg					:=	Nil				//Obj tela
Local nRet 				:= 0
Local lPOS 				:= FindFunction("STFIsPOS") .AND. STFIsPOS() //Se é TOTVS PDV?

Default cTitulo 	:= ""
Default cMsg		:= ""

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 000, 000  TO 155, 460 COLORS 0, 16777215 PIXEL

oSayMsg 	:= tSay():New(003,004,{|| cMsg },oDlg,/*pict*/,/*fonte*/,,,,.T.,,,222,050) 

oBtnInserir  		:= TButton():New( 057,003, STR0014 ,oDlg,{|| nRet := 1 , oDlg:End() },; //"Incluir"
                              		59,15,,,.F.,.T.,.F.,,.F.,,,.F. )	
oBtnSubstituir  	:= TButton():New( 057,063, STR0015 ,oDlg,{|| nRet := 2 , oDlg:End() },; //"Substituir"
                              		59,15,,,.F.,.T.,.F.,,.F.,,,.F. )	
oBtnCancelar 		:= TButton():New( 057,169, STR0016 ,oDlg,{|| nRet := 0 , oDlg:End() },; //"Cancelar"
                              		59,15,,,.F.,.T.,.F.,,.F.,,,.F. )	

If lPOS
	oSayMsg:SetCSS( POSCSS (GetClassName(oSayMsg), CSS_LABEL_FOCAL )) 
	
	oBtnInserir:SetCSS( 		POSCSS (GetClassName(oBtnInserir), CSS_BTN_FOCAL )) 
	oBtnSubstituir:SetCSS( 	POSCSS (GetClassName(oBtnInserir), CSS_BTN_FOCAL )) 
	oBtnCancelar:SetCSS( 	POSCSS (GetClassName(oBtnInserir), CSS_BTN_FOCAL )) 
EndIf

ACTIVATE MSDIALOG oDlg CENTERED

Return nRet


//-------------------------------------------------------------------	
/*/{Protheus.doc} LJRFIDVend
Busca venda e retorna os itens 
@param cChave	 	Chave de Busca da venda

@author  Varejo
@version P11.8
@since   29/05/2014
@return  aRetorno  Retorna itens encontrados
@obs     
@sample
/*/
//-------------------------------------------------------------------	
Function LJRFIDVend( cChave )

Local aArea	    	:= GetArea() 		// Guarda area atual
Local aRetorno		:= {}			   	// Retorno de funcao
Local nX				:= 0				// Contador
Local nPosDoc			:= 0				// Posicao do delimitador do fim do DOC
Local cDOC				:= ""				// Numero do DOC
Local cSERIE			:= ""				// Numero da serie 
 
Default cChave 	:= ""

cChave 			:= AllTrim(cChave)
nPosDoc			:= AT("-",cChave)
If nPosDoc > 0
	cDOC				:= SubStr( cChave , 1 ,nPosDoc-1 	) 
	cSERIE				:= SubStr( cChave , nPosDoc+1 		)	
	cChave 			:= PadL( cSERIE + Space(TamSX3("L2_SERIE")[1]), TamSX3("L2_SERIE")[1] ) + PadL( cDOC + Space(TamSX3("L2_DOC")[1]), TamSX3("L2_DOC")[1] ) 
EndIf

DbSelectArea("SL2")
DbSetOrder(3)//L2_FILIAL+L2_SERIE+L2_DOC+L2_PRODUTO
If DbSeek( xFilial("SL2") + cChave )

	While ( SL2->(!Eof()) .AND. xFilial("SL2")+SL2->L2_SERIE+SL2->L2_DOC == xFilial("SL2") + cChave .AND. SL2->L2_VENDIDO == "S" )

		Aadd(aRetorno,{;
						SL2->L2_ITEM			,;	//01 - Numero do item
						SL2->L2_PRODUTO		,;	//02 - Codigo do produto
						SL2->L2_QUANT			})	//03 - Quantidade do Item

		SL2->(DbSkip())
	End	
Else
	STLogInt( ProcName() , STR0017 + cChave ) 	//" Venda Não encontrada com a chave de busca informada: "
EndIf	

//Restaura area anterior
RestArea( aArea )

Return aRetorno



