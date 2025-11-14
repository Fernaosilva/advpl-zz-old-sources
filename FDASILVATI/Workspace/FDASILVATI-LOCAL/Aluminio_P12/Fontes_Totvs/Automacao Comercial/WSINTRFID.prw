#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH" 
#INCLUDE "WSINTRFID.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} WSINTRFID
Web Service para integração RFID

@author  Varejo
@version P11.8
@since   22/07/2014
@return  Nil			
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function WSINTRFID
Return Nil

// Struct para Busca de produtos
WSSTRUCT WSRetProd
	WSDATA cCodProd		AS String           //01 - Codigo do produto 
	WSDATA nCustoRepo		AS Float            //02 - Custo Unitario Reposicao		
	WSDATA nEtqAtual		AS Float            //03 - Saldo atual do produto 
ENDWSSTRUCT

// Struct de produtos para parametros
WSStruct WsProdParm
	WSData Codigo		as String          		//01 - Codigo do produto
EndWSStruct

// Struct de entrada de inventario
WSStruct WsIventParm
	WSData Codigo			as String           //01 - Codigo do produto
	WSDATA Quantidade		as Float            //02 - Quantidade
EndWSStruct

// Struct de entrada de parametros do produto
WSStruct WsParmProd
	WSData VerArray as Array of WsProdParm
EndWSStruct

// Array para entrada de parametros de inventario
WSStruct WsParmInvent
	WSData VerArray as Array of WsIventParm
EndWSStruct

// Struct de entrada de inventario
WSStruct WsContagParm
	WSData Codigo			as String           //01 - Codigo do produto
	WSDATA Quantidade		as Float            //02 - Quantidade
EndWSStruct

// Array para entrada de parametros da contagem de nota de entrada
WSStruct WsParmContag
	WSData VerArray as Array of WsContagParm
EndWSStruct


// Struct de nota de entrada
WSStruct WSRetNE
	WSData NumeroItem		as String       	 	//01 - Numero do Item
	WSData Codigo			as String           	//02 - Codigo do produto
	WSDATA Quantidade		as Float            	//03 - Quantidade
EndWSStruct

// Struct Generico de produtos
WSStruct WSProd
	WSData Codigo			as String           	//01 - Codigo do produto
	WSDATA Quantidade		as Float            	//02 - Quantidade
EndWSStruct

// Struct de Filiais
WSStruct WSFil
	WSData Codigo			as String           		//01 - Codigo da filial
	WSDATA Filial			as String            	//02 - Descricao da filial
	WSDATA Cidade			as String            	//02 - Cidade da filial	
EndWSStruct

// Struct dos Armazens
WSStruct WSArmz
	WSData Codigo			as String           		//01 - Codigo do armazem
	WSDATA Descricao		as String            	//02 - Descricao do armazem
EndWSStruct



WSSERVICE INTRFID    DESCRIPTION STR0001 		//"Integração Protheus x WinThor"
    
	WSMETHOD WSAtivo   		DESCRIPTION STR0002 		//"Válida conexão com WebService" 
	WSMETHOD ConsProd    	DESCRIPTION STR0003 		//"Consulta informações dos produtos" 
	WSMETHOD Inventario 		DESCRIPTION STR0005 		//"Entrada de inventário dos produtos"
	WSMETHOD Contagem   		DESCRIPTION STR0006 		//"Contagem da nota de entrada"  
	WSMETHOD NotaEntrada		DESCRIPTION STR0010 		//"Nota de Entrada"
	WSMETHOD RetornaProdutos DESCRIPTION STR0023 		//"RetornaProdutos"
	WSMETHOD RetFiliais		 DESCRIPTION STR0024		//"Retorna Filiais"
	WSMETHOD RetArmazens		 DESCRIPTION STR0025		//"Retorna Armazéns"
	
	
	WSDATA cEmpresa	   	AS String 		OPTIONAL      // Empresa
	WSDATA cFil			AS String  			    	// Filial 
	WSDATA cChave			AS String  			     	// Chave de busca	
	WSDATA cTipo			AS String  			     	// Tipo de busca podendo ser venda, pedido etc		
	WSDATA cLocalProd  	AS String 		OPTIONAL      // Local Padrao	
	WSDATA cConn			AS String  	OPTIONAL     	// Connection
	WSDATA lSend			AS Boolean 	OPTIONAL	   	// Status ws
	WSDATA lRet			AS Boolean 	OPTIONAL	   	// Retorno 
	WSDATA aProdInfo	   	AS Array OF 	WSRetProd    	// Array para retorno do estoque do produto
	WSDATA aParmProd	   	AS WsParmProd    				// Array para entrada de parametros do produto
	WSDATA aParmInvent  	AS WsParmInvent    			// Array para entrada de parametros de inventario
	WSDATA aParmContag  	AS WsParmContag    			// Array para entrada de parametros de contagem de Nota de entrada
	WSDATA aParmNE	  	AS Array OF 	WSRetNE		// Array para retorno da Nota de entrada
	WSDATA aRetProd	  	AS Array OF 	WSProd			// Array para retorno da Nota de entrada
	WSDATA aRetFil	  	AS Array OF 	WSFil			// Array para retorno das filiais
	WSDATA aRetArmz	  	AS Array OF 	WSArmz			// Array para retorno dos armazens
	
	
ENDWSSERVICE


//-------------------------------------------------------------------
/*/{Protheus.doc} WSAtivo
Valida se existe conexao com webservice

@param   ExpC1  Connection
@author  Varejo
@version P11.8
@since   22/07/2014
@return  ExpL1		Retorna se a conexao esta ativa (.T.) ou nao (.F.) 	
@obs     
@sample
/*/
//-------------------------------------------------------------------
WSMETHOD WSAtivo WSRECEIVE cConn WSSEND lSend WSSERVICE INTRFID

STLogInt( ProcName() , STR0007 ) 	//"Entrou na rotina"

//Retorna que o Web service esta ativo
Self:lSend := .T.

STLogInt( ProcName() , STR0008 ) 	//"Saiu na rotina"

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} ConsProd
Consulta informacoes dos produtos

@param   ExpC1 - Filial
@param   ExpC1 - Local armazem do produto 
@param   ExpA2 - Arrays de Codigos do produtos
@author  Varejo
@version P11.8
@since   22/07/2014
@return  ExpA1 - Estrutura contendo informacoes do produto	
@obs     
@sample
/*/
//-------------------------------------------------------------------
WSMETHOD ConsProd WSRECEIVE cFil , cLocalProd , aParmProd WSSEND aProdInfo WSSERVICE INTRFID

Local aArea	    	:= GetArea() 		// Guarda area atual
Local aRetorno		:= {}			   	// Retorno de funcao
Local nX				:= 0				// Contador
Local aParam			:= {}				// Produtos a Consultar

Private lMsErroAuto := .F.      	    // Controle de mensagem de erro

STLogInt( ProcName() , STR0007 ) 	//"Entrou na rotina"

For nX := 1 to Len( ::aParmProd:VerArray )
	AAdd( aParam , Array( 1 ))
	aParam[nX][1] := ::aParmProd:VerArray[nX]:Codigo
Next nX	

If FindFunction('LjPreparaWs')
	Self:cEmpresa := LJ742FndEmp()
	LjPreparaWs( Self:cEmpresa , Self:cFil )
EndIf

If Len(aParam) > 0 
	aRetorno := {}
	//Executa funcao de consulta informacoes dos produtos e retorna um array
	If FindFunction('LJRFIDProd')
		aRetorno := LJRFIDProd( Self:cFil, aParam , Self:cLocalProd )
	EndIf
		
	//Retorna o array com estoque do produto  
	Self:aProdInfo		:={}  // Retorno de funcao
	If Len(aRetorno) > 0
		For nX := 1 To Len(aRetorno)
			AAdd( Self:aProdInfo, WSClassNew("WSRetProd") )	
			Self:aProdInfo[nX]:cCodProd  		:= aRetorno[nX][1]			  	//01 - Codigo do produto
			Self:aProdInfo[nX]:nCustoRepo		:= aRetorno[nX][2]           	//02 - Custo de reposicao				 
			Self:aProdInfo[nX]:nEtqAtual		:= aRetorno[nX][3]           	//03 - Estoque atual	
		Next nX	
	EndIf
Else
	STLogInt( ProcName() , STR0011 ) 	//"Produtos não Informados"
EndIf	


//Restaura area anterior
RestArea( aArea )

STLogInt( ProcName() , STR0008 ) 	//"Saiu na rotina"
	
Return .T.      


//-------------------------------------------------------------------
/*/{Protheus.doc} Inventario
Entrada de inventario de produtos

@param   ExpC1 - Filial 
@param   ExpA2 - Arrays de Codigos do produtos
@author  Varejo
@version P11.8
@since   22/07/2014
@return  ExpL1 - Retorna se gravou corretamente o inventario dos produtos	
@obs     
@sample
/*/
//-------------------------------------------------------------------
WSMETHOD Inventario WSRECEIVE cFil , cLocalProd , aParmInvent WSSEND lSend WSSERVICE INTRFID

Local aArea	    	:= GetArea() 		// Guarda area atual
Local aRetorno		:= {}			   	// Retorno de funcao
Local nX				:= 0				// Contador
Local aInvent			:= {}				// Array de inventario
Local aParam			:= {}				// Parametros recebidos
Local cDOC				:= ""				// Numero do Documento do inventario
Local cCodProd		:= ""				// Codigo do produto
Local lLJRFIDSB7     := ExistBlock("LJRFIDSB7")		// Verifica se existe o Ponto de entrada   

Private lMsErroAuto := .F.      	    // Controle de mensagem de erro

STLogInt( ProcName() , STR0007 ) 	//"Entrou na rotina"

For nX := 1 to Len( ::aParmInvent:VerArray )
	AAdd( aParam , Array( 2 ))
	aParam[nX][1] := ::aParmInvent:VerArray[nX]:Codigo
	aParam[nX][2] := ::aParmInvent:VerArray[nX]:Quantidade
Next nX	

If FindFunction('LjPreparaWs')
	Self:cEmpresa := LJ742FndEmp()
	LjPreparaWs( Self:cEmpresa , Self:cFil )   
EndIf

If Len(aParam) > 0
	
	If lLJRFIDSB7 
		cDOC :=  ExecBlock( "LJRFIDSB7",.F.,.F.,{aParam} )
	EndIf
	
	If Empty(cDOC)  
		cDOC := NextNumero('SB7',3,'B7_DOC',.T.)
	EndIf

	For nX := 1 To Len(aParam)

		cCodProd      :=	PadL( AllTrim( aParam[nX][1] ) + Space(TamSX3("B1_COD")[1]), TamSX3("B1_COD")[1] )

		DbSelectArea("SB1")
		DbSetOrder(1)//B1_FILIAL+B1_COD
		If DbSeek(xFilial("SB1") + cCodProd )

			//Procura o armazem na SB2 se nao existir cria com saldo zerado
			DbSelectArea("SB2")
			DbSetOrder(1)//B2_FILIAL+B2_COD+B2_LOCAL
			If !DbSeek(xFilial("SB2")+ cCodProd + Self:cLocalProd )
				If RecLock("SB2",.T.)
					SB2->B2_FILIAL 	:= xFilial("SB2") 
					SB2->B2_COD    	:=  cCodProd  
					SB2->B2_LOCAL  	:=  Self:cLocalProd
					SB2->B2_QATU  	:=  0
					SB2->(MsUnlock())
				Endif
			Endif

			aInvent := {}
			Aadd(aInvent,{"B7_COD"		,cCodProd				,Nil}) 
			Aadd(aInvent,{"B7_LOCAL"		,Self:cLocalProd		,Nil})
			Aadd(aInvent,{"B7_TIPO"		,SB1->B1_TIPO			,Nil})
			Aadd(aInvent,{"B7_DOC"		,cDOC					,Nil})
			Aadd(aInvent,{"B7_QUANT"		,aParam[nX][2] 		,Nil})
			Aadd(aInvent,{"B7_QTSEGUM"	,0						,Nil})
			Aadd(aInvent,{"B7_DATA"		,dDataBase				,Nil})
			Aadd(aInvent,{"B7_LOTECTL"	,""						,Nil})
			Aadd(aInvent,{"B7_NUMLOTE"	,""						,Nil})
			Aadd(aInvent,{"B7_DTVALID"	,CTOD("  /  /  ")		,Nil})
			Aadd(aInvent,{"B7_LOCALIZ"	,""						,Nil})
			Aadd(aInvent,{"B7_NUMSERIE"	,SB1->B1_SERIE		,Nil})
			Aadd(aInvent,{"B7_TPESTR"	,""						,Nil})
			
			MSExecAuto({|x| Mata270(x)},aInvent)
					
			//Verifica se houveram erros durante a execucao da rotina automatica.
			If lMsErroAuto
				DisarmTransaction()
				MostraErro()
				STLogInt( ProcName() , MostraErro() )
				Self:lSend := .F.
				STLogInt( ProcName()  , STR0012 + ": " + cCodProd + STR0013 + " Qtd: " + STR(aParam[nX][2]) )//"Produto" ### "não Inventariado"
			Else
				Self:lSend := .T.
				STLogInt( ProcName()  , STR0012 + ": " + cCodProd + STR0014 + " Qtd: " + STR(aParam[nX][2]) )//"Produto" ### "Inventariado com sucesso"
			EndIf
		
		Else
			STLogInt( ProcName()  , STR0012 + ": " + cCodProd + STR0015 + " Qtd: " + STR(aParam[nX][2]) )//"Produto" ### "não encontrado"
		EndIf	

	Next nX	
	
EndIf

//Restaura area anterior
RestArea( aArea )
	
STLogInt( ProcName() , STR0008 ) 	//"Saiu na rotina"
	
Return .T.      




//-------------------------------------------------------------------
/*/{Protheus.doc} Contagem
Entrada da contagem de produtos da nota de entrada via RFID

@param   ExpC1 - Chave de pesquisa 
@param   ExpA2 - Arrays de Codigos do produtos e Quantidade
@author  Varejo
@version P11.8
@since   22/07/2014
@return  ExpL1 - Retorna se gravou corretamente o inventario dos produtos	
@obs     
@sample
/*/
//-------------------------------------------------------------------
WSMETHOD Contagem WSRECEIVE cFil , cChave , aParmContag WSSEND lSend WSSERVICE INTRFID

Local aArea	    	:= GetArea() 		// Guarda area atual
Local nX				:= 0				// Contador
Local aParam			:= {}				// Parametros recebidos
Local nPosDoc			:= 0				// Posicao do delimitador do fim do DOC
Local cDOC				:= ""				// Numero do DOC
Local cSERIE			:= ""				// Numero da serie
Local lContagOK		:= .F.				// Guarda se a Contagem realizada via RFID está de acordo com a nota

STLogInt( ProcName() , STR0007 ) 	//"Entrou na rotina"

self:lSend := .F.

cChave 			:= AllTrim(cChave)
nPosDoc			:= AT("-",cChave)
If nPosDoc > 0
	cDOC				:= SubStr( cChave , 1 ,nPosDoc-1 	)
	cSERIE				:= SubStr( cChave , nPosDoc+1 		)	
	cChave 			:= PadL( cDOC + Space(TamSX3("D1_DOC")[1]), TamSX3("D1_DOC")[1] )   + PadL( cSERIE + Space(TamSX3("D1_SERIE")[1]), TamSX3("D1_SERIE")[1] )
EndIf

For nX := 1 to Len( ::aParmContag:VerArray )
	AAdd( aParam , Array( 2 ))
	aParam[nX][1] := ::aParmContag:VerArray[nX]:Codigo
	aParam[nX][2] := ::aParmContag:VerArray[nX]:Quantidade
Next nX	

If FindFunction('LjPreparaWs')
	Self:cEmpresa := LJ742FndEmp()
	LjPreparaWs( Self:cEmpresa , Self:cFil )
EndIf

If Len(aParam) > 0

	For nX := 1 To Len(aParam)
	
			DbSelectArea("SD1")
			DbSetOrder(1)//D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
			If DbSeek( xFilial("SD1") + cChave )
				STLogInt( ProcName() , STR0016 + ": " + cChave ) 	//"Nota Encontrada"
				While ( SD1->(!Eof()) .AND. xFilial("SD1")+SD1->D1_DOC+SD1->D1_SERIE == xFilial("SD1") + cChave )
			
					If AllTrim(SD1->D1_COD) == AllTrim(aParam[nX][1])
						//Grava a Qtde lida por RFID
						RecLock( "SD1", .F. )
						SD1->D1_QTDCONF := aParam[nX][2]
						lContagOK := SD1->D1_QUANT == aParam[nX][2]
						dbCommit()
						MsUnLock()
						STLogInt( ProcName() , STR0017 + ": " + aParam[nX][1] + " " + STR0018 + ": " + AllTrim(STR(aParam[nX][2] ) ) )	//"Gravou contagem. Produto: " ### " Quantidade: "
						self:lSend := .T.
					EndIf
				
					SD1->(DbSkip())
				End	
				
				DbSelectArea("SF1")
				DbSetOrder(1)//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
				If DbSeek( xFilial("SF1") + cChave )
					RecLock( "SF1", .F. )
					SF1->F1_STATCON := IIf(lContagOK,"1","2")
					dbCommit()
					MsUnLock()
				EndIf
				
			Else
				STLogInt( ProcName() , STR0019 + ": " + cChave ) 	//"Nota não Encontrada: "
			EndIf	
			
	Next nX		
Else
	STLogInt( ProcName() , STR0020 ) 	//"Nota não Encontrada: "
EndIf

//Restaura area anterior
RestArea( aArea )

STLogInt( ProcName() , STR0008 ) 	//"Saiu na rotina"
	
Return .T.      


//-------------------------------------------------------------------
/*/{Protheus.doc} NotaEntrada
Retorna itens da nota de entrada do parametro

@param   ExpC1 - Filial
@param   ExpC2 - Chave de pesquisa (DOC+SERIE)
@author  Varejo
@version P11.8
@since   22/07/2014
@return  aParmNE - Itens da Nota de entrada	
@obs     
@sample
/*/
//-------------------------------------------------------------------
WSMETHOD NotaEntrada WSRECEIVE cFil , cChave  WSSEND aParmNE WSSERVICE INTRFID

Local aArea	    	:= GetArea() 		// Guarda area atual
Local aRetorno		:= {}			   	// Retorno de funcao
Local nX				:= 0				// Contador
Local nPosDoc			:= 0				// Posicao do delimitador do fim do DOC
Local cDOC				:= ""				// Numero do DOC
Local cSERIE			:= ""				// Numero da serie

STLogInt( ProcName() , STR0007 ) 	//"Entrou na rotina"

If FindFunction('LjPreparaWs')
	Self:cEmpresa := LJ742FndEmp()
	LjPreparaWs( Self:cEmpresa , Self:cFil )
EndIf

cChave 			:= AllTrim(cChave)
nPosDoc			:= AT("-",cChave)
If nPosDoc > 0
	cDOC				:= SubStr( cChave , 1 ,nPosDoc-1 	)
	cSERIE				:= SubStr( cChave , nPosDoc+1 		)	
	cChave := PadL( cDOC + Space(TamSX3("D1_DOC")[1]), TamSX3("D1_DOC")[1] )   + PadL( cSERIE + Space(TamSX3("D1_SERIE")[1]), TamSX3("D1_SERIE")[1] )
EndIf

DbSelectArea("SD1")
DbSetOrder(1)//D1_FILIAL+D1_DOC+D1_SERIE
If DbSeek( xFilial("SD1") + cChave )

	While ( SD1->(!Eof()) .AND. xFilial("SD1")+SD1->D1_DOC+SD1->D1_SERIE == xFilial("SD1") + cChave )

		Aadd(aRetorno,{;
						SD1->D1_ITEM			,;	//01 - Numero do item
						SD1->D1_COD			,;	//02 - Codigo do produto
						SD1->D1_QUANT			})	//03 - Quantidade do Item

		SD1->(DbSkip())
	End	

Else
	STLogInt( ProcName() , STR0019 ) 	//"Nota não encontrada"
EndIf	

//Retorna o array com os Itens da nota 
Self:aParmNE		:={}  // Retorno de funcao
If Len(aRetorno) > 0
	For nX := 1 To Len(aRetorno)
		AAdd( Self:aParmNE, WSClassNew("WSRetNE") )	
		Self:aParmNE[nX]:NumeroItem	  	:= aRetorno[nX][1]			  //01 - Numero do item
		Self:aParmNE[nX]:Codigo		  	:= aRetorno[nX][2]			  //02 - Código produto
		Self:aParmNE[nX]:Quantidade		:= aRetorno[nX][3]			  //03 - Quantidade do Item
	Next nX
Else
	STLogInt( ProcName() , STR0021 + " : " + xFilial("SD1") + cChave ) 	//"Nota não encontrada"	
EndIf

//Restaura area anterior
RestArea( aArea )

STLogInt( ProcName() , STR0008 ) 	//"Saiu na rotina"
	
Return .T.      


//-------------------------------------------------------------------
/*/{Protheus.doc} RetornaProdutos
Retorna itens de acordo com o parametro c

@param   ExpC1 - Filial
@param   ExpC2 - Tipo de pesquisa (Vendas, Pedidos, etc)
@param   ExpC3 - Chave de pesquisa 
@author  Varejo
@version P11.8
@since   22/07/2014
@return  aParmNE - Itens da Nota de entrada	
@obs     
@sample
/*/
//-------------------------------------------------------------------
WSMETHOD RetornaProdutos WSRECEIVE cFil , cTipo , cChave WSSEND aRetProd WSSERVICE INTRFID

Local aArea	    	:= GetArea() 		// Guarda area atual
Local aRetorno		:= {}			   	// Retorno de funcao
Local nX				:= 0				// Contador

STLogInt( ProcName() , STR0007 ) 	//"Entrou na rotina"

If FindFunction('LjPreparaWs')
	Self:cEmpresa := LJ742FndEmp()
	LjPreparaWs( Self:cEmpresa , Self:cFil )
EndIf

Do Case
	Case UPPER(AllTrim(cTipo)) == "VENDA"
		aRetorno := LJRFIDVend( cChave )
	OtherWise	
		STLogInt( ProcName() , cTipo + STR0022 ) 	//" método não implementado."
		aRetorno := {}	
EndCase



//Retorna o array com os Itens 
Self:aRetProd		:={}  // Retorno de funcao
If Len(aRetorno) > 0
	For nX := 1 To Len(aRetorno)
		AAdd( Self:aRetProd, WSClassNew("WSProd") )	
		Self:aRetProd[nX]:Codigo		  		:= aRetorno[nX][2]			  //01 - Código produto
		Self:aRetProd[nX]:Quantidade		:= aRetorno[nX][3]			  //02 - Quantidade do Item
	Next nX
Else
	STLogInt( ProcName() , cTipo + STR0015 ) 	//" Não Encontrado"	
EndIf

//Restaura area anterior
RestArea( aArea )

STLogInt( ProcName() , STR0008 ) 	//"Saiu na rotina"
	
Return .T.    


//-------------------------------------------------------------------
/*/{Protheus.doc} LJ742FndEmp
Retorna empresa do arquivo ini

@author  Varejo
@version P11.8
@since   22/07/2014
@return  Expc1 - Retorna empresa do arquivo ini
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJ742FndEmp()

Local cEmpRFID	:= ""		// Empresa
Local cArqWS		:= ""		// Arquivo com os enderecos dos WSs
Local cConfig		:= ""		// Configuracao do .ini
Local nHandle		:= 0		// Handle do arquivo de config. dos WSs

cArqWS := StrTran(GetSrvProfString("Startpath","") + "\INTENDWS3.ini","\\","\")

If File(cArqWS)

	// Abre o arquivo .ini e cria o array com as configuracoes 
	nHandle := FOPEN(cArqWS, 0)

	If  ( FError() == 0 ) .AND. ( nHandle >= 0 ) 
		cConfig := FReadStr(nHandle, 65000)
	   FClose(nHandle)
	   cEmpRFID := SubStr(AllTrim(cConfig),11,2)
	EndIf

EndIf

Return cEmpRFID


//-------------------------------------------------------------------
/*/{Protheus.doc} LJ742FndEnd
Retorna endereco do WS do arquivo ini

@author  Varejo
@version P11.8
@since   22/07/2014
@return  Expc1 - Retorna endereco do WS do arquivo ini
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJ742FndEnd()

Local cEndRFID	:= ""		// Empresa
Local cArqWS		:= ""		// Arquivo com os enderecos dos WSs
Local cConfig		:= ""		// Configuracao do .ini
Local nHandle		:= 0		// Handle do arquivo de config. dos WSs
Local nPosEnd		:= 0		// Guarda Posicao inical do delimitador do endereço WS

cArqWS := StrTran(GetSrvProfString("Startpath","") + "\INTENDWS3.ini","\\","\")

If File(cArqWS)

	// Abre o arquivo .ini e cria o array com as configuracoes 
	nHandle := FOPEN(cArqWS, 0)

	If  ( FError() == 0 ) .AND. ( nHandle >= 0 ) 
		cConfig := FReadStr(nHandle, 65000)
	   FClose(nHandle)
	   
	   nPosEnd := At("=", cConfig)
	   
	   cEndRFID := AllTrim (SubStr(AllTrim(cConfig),nPosEnd+1,Len(cConfig)) )
	EndIf

EndIf

Return cEndRFID



//-------------------------------------------------------------------
/*/{Protheus.doc} RetFiliais
Retorna filiais do prothes para a empresa atual

@author  Varejo
@version P11.8
@since   12/12/2014
@return  aRetFil - Retorna filiais do prothes 
@obs     
@sample
/*/
//-------------------------------------------------------------------
WSMETHOD RetFiliais WSRECEIVE cFil  WSSEND aRetFil WSSERVICE INTRFID

Local aRetorno 	:= {}  // Retorna Array de filiais
Local nX			:= 0	// Contador

STLogInt( ProcName() , STR0007 ) 	//"Entrou na rotina"

If FindFunction('LjPreparaWs')
	Self:cEmpresa := LJ742FndEmp()
	LjPreparaWs( Self:cEmpresa , Self:cFil )
EndIf

aRetorno := LJXGetFil()

//Retorna o array com oa filiais
Self:aRetFil		:={}  // Retorno de funcao
If Len(aRetorno) > 0
	For nX := 1 To Len(aRetorno)
		AAdd( Self:aRetFil, WSClassNew("WSFil") )
		Self:aRetFil[nX]:Codigo		  	:= aRetorno[nX][1]			  //01 - Código da filial
		Self:aRetFil[nX]:Filial			:= aRetorno[nX][2]			  //02 - Descricao da filial
		Self:aRetFil[nX]:Cidade			:= aRetorno[nX][3]			  //03 - Cidade da filial
	Next nX
Else
	STLogInt( ProcName() , STR0015 ) 	//" Não Encontrado"	
EndIf

STLogInt( ProcName() , STR0008 ) 	//"Saiu na rotina"
	
Return .T. 


//-------------------------------------------------------------------
/*/{Protheus.doc} RetArmazens
Retorna armazens do prothes para a empresa atual

@author  Varejo
@version P11.8
@since   12/12/2014
@return  aRetArmz - Retorna armazens do prothes	
@obs     
@sample
/*/
//-------------------------------------------------------------------
WSMETHOD RetArmazens WSRECEIVE cFil  WSSEND aRetArmz WSSERVICE INTRFID

Local aArea	    	:= GetArea() 		// Guarda area atual
Local aRetorno 	:= {}  // Retorna Array de armazens
Local nX			:= 0	// Contador

STLogInt( ProcName() , STR0007 ) 	//"Entrou na rotina"

If FindFunction('LjPreparaWs')
	Self:cEmpresa := LJ742FndEmp()
	LjPreparaWs( Self:cEmpresa , Self:cFil )
EndIf

DbSelectArea("NNR")//NNR
DbSetOrder(1)//NNR_FILIAL+NNR_CODIGO
If DbSeek(xFilial("NNR"))

	While !( Eof() )          
		Aadd(aRetorno, {NNR_CODIGO, NNR_DESCRI})
	  	DbSkip()
	End 

EndIf

//Retorna o array com oa filiais
Self:aRetArmz		:={}  // Retorno de funcao
If Len(aRetorno) > 0
	For nX := 1 To Len(aRetorno)
		AAdd( Self:aRetArmz, WSClassNew("WSArmz") )
		Self:aRetArmz[nX]:Codigo		  	:= aRetorno[nX][1]			  //01 - Código do armazem 
		Self:aRetArmz[nX]:Descricao		:= aRetorno[nX][2]			  //02 - Descricao do armazem
	Next nX
Else
	STLogInt( ProcName() , STR0015 ) 	//" Não Encontrado"	
EndIf

STLogInt( ProcName() , STR0008 ) 	//"Saiu na rotina"

//Restaura area anterior
RestArea( aArea )
	
Return .T. 
  

