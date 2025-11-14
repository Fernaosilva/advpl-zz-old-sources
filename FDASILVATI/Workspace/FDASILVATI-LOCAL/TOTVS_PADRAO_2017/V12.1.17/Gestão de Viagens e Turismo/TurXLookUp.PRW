#Include "Totvs.ch"
#Include "parmtype.ch"
                     
/*/{Protheus.doc} TurXLookUp
Dummy Function para utilização da TurXLookUp sem necessidade de trabalhar com o objeto, recomendado o uso para F3 simples

@author Anderson Toledo

@version P12

@param cQry			, Caractere	, String com consulta padrão SQL que servirá para busca dos dados 
@param aFieldRet	, Array		, Vetor com o nome dos campos que irão compor o retorno da linha selecionada, ex.: ("A1_COD", "A1_LOJA"}
@param aRetorno		, Array		, Vetor que será retornado com os valores da linha selecionada
@param [aIndices]	, Array		, Vetor multidimensional com indices a serem utilizados no F3 customizado, sendo:
                        	       	[1] - Descrição do índice
                    	           	[2] - Campos do índice
						   			ex.: { { "Código+Loja","A1_COD+A1_LOJA"}, {"Nome", "A1_NOME"} }
								
@param [aButtons]	, Array		, Vetor multidimensional com botões customizados, onde sendo:
						   			[1] - Nome do botão
									[2] - Hint do botão
									[3] - CodeBlock com a ação do botão
 
@return lógico, Informa se a consulta foi confirmada (.T.) ou cancelada (.F.)
/*/
User Function TurXLookUp(cQry, aFieldRet, aRetorno, aIndices, aButtons)
	Local lOk 		:= .F.	
	Local nX		:= 0
	Local oLookUp 	:= TurXLookUp():New(cQry, aFieldRet)  
	
	DEFAULT aIndices := {}
	DEFAULT aButtons := {} 
	                
	For nX := 1 to len(aIndices)
		oLookUp:AddIndice( aIndices[nX,1], aIndices[nX,2] )
	Next                                                 
	
	For nX := 1 to len(aButtons)
		oLookUp:AddButton( aButtons[nX,1], aButtons[nX,2], aButtons[nX,3] )
	Next
	                                                                    
	If oLookUp:Execute()	                                                  
		lOk := .T.
	  	aRetorno := oLookUp:GetReturn()	
	  	oLookUp:Destroy()                    
	EndIf	                                                  

Return lOk

/*/{Protheus.doc} TurXLookUp
Classe para montagem de consultas específicas

@author Anderson Toledo
@version P12

/*/
CLASS TurXLookUp FROM LONGCLASSNAME              
	DATA aInd		AS ARRAY
	DATA aIndices	AS ARRAY
	DATA aSeek		AS ARRAY   
	DATA aSize		AS ARRAY
	DATA aButtons	AS ARRAY
   	DATA aFieldRet	AS ARRAY 
   	DATA aReturn	AS ARRAY

	DATA bOk 		AS CODEBLOCK
	DATA bCancel 	AS CODEBLOCK
	
	DATA cAlias		AS CHARACTER
	DATA cQry		AS CHARACTER

	DATA lOk		AS LOGICAL
	DATA lPesq		AS LOGICAL

	DATA nX		AS NUMERIC
	
	DATA oDlg 			AS OBJECT
	DATA oButtonBar 	AS OBJECT
	DATA oPnlBrw		AS OBJECT
	DATA oBrowse		AS OBJECT
   	DATA oTmpTable	AS OBJECT     
        
	METHOD New() 			CONSTRUCTOR  
	METHOD Execute()                     
	METHOD AddIndice( cName, cFields )
	METHOD AddButton( cName, cDesc, bAction )	         
	METHOD SetReturn()
	METHOD GetReturn()           
	METHOD GetPosLine()    
	METHOD Destroy()
ENDCLASS            


/*/{Protheus.doc} New
Método construtor da classe

@author Anderson Toledo
@version P12
@param cQry			, Caractere	, String com consulta padrão SQL que servirá para busca dos dados 
@param aFieldRet	, Array		, Vetor com o nome dos campos que irão compor o retorno da linha selecionada, ex.: ("A1_COD", "A1_LOJA"}
@param [aIndices]	, Array		, Vetor multidimensional com indices a serem utilizados no F3 customizado, sendo:
                       	        	[1] - Descrição do índice
                        	       	[2] - Campos do índice
									ex.: { { "Código+Loja","A1_COD+A1_LOJA"}, {"Nome", "A1_NOME"} }
/*/
METHOD New( cQry, aFieldRet, aIndices ) CLASS TurXLookUp  
	PARAMTYPE 0 VAR cQry		AS CHARACTER
	PARAMTYPE 1 VAR aFieldRet 	AS ARRAY
	PARAMTYPE 2 VAR aIndices 	AS ARRAY OPTIONAL DEFAULT {}

	::aInd			:= {}
	::aIndices		:= aIndices    
	::aSize 		:= {0,0,390,781}          
	::aFieldRet	:= aFieldRet       
	::aButtons		:= {}    
	::aReturn		:= {}
	::aSeek		:= {}

	::bOk 			:= {|| ::lOk := .T., ::oDlg:End()}
	::bCancel 		:= {|| ::oDlg:End() }

	::cAlias		:= GetNextAlias()
	::cQry			:= cQry

	::lOk			:= .F.

	::nX			:= 0
	
	::oDlg 			:= nil
	::oButtonBar 	:= nil
	::oPnlBrw		:= nil
	::oBrowse		:= nil         
	::oTmpTable	:= nil
	
Return 
        
    
    
/*/{Protheus.doc} Execute
Classe para executar a consulta específica após a configuração e apresentar tela ao usuário

@author Anderson Toledo
@version P12
@return lógico, Informa se a consulta foi confirmada (.T.) ou cancelada (.F.)
/*/ 
METHOD Execute() CLASS TurXLookUp    
	Local aDescInd	:= {}                 
	Local nX		                 
	CreateTable(::cQry, @::oTmpTable, @::cAlias, ::aInd, ::aIndices, ::aSeek)
	    
	aEval(::aIndices,{|x| aAdd(aDescInd,x[1])})
	
	If Empty(aDescInd)
		::lPesq := .F.
		aAdd(aDescInd,"")
	EndIf

	DEFINE MSDIALOG ::oDlg TITLE "Consulta Específica" FROM ::aSize[1],::aSize[2] TO ::aSize[3],::aSize[4] PIXEL

		::oButtonBar := FWButtonBar():new()
		::oButtonBar:Init( ::oDlg, 015, 015, CONTROL_ALIGN_BOTTOM, .T. )

		::oButtonBar:addBtnText( "Confirmar"		, "Confirma a consulta"		, ::bOk	  	,,,CONTROL_ALIGN_RIGHT, .T.)
     	::oButtonBar:addBtnText( "Cancelar" 		, "Cancela a consulta"	 	, ::bCancel	,,,CONTROL_ALIGN_RIGHT, .T.)
		                
    	For nX := 1 to len(::aButtons)
    		::oButtonBar:addBtnText( ::aButtons[nX,1], ::aButtons[nX,2], ::aButtons[nX,3],,,CONTROL_ALIGN_LEFT, .T.)
  		Next                    
 	                                           
		::oPnlBrw 			:= TPanel():New(0,0,"",::oDlg,,,,,,0,0)
		::oPnlBrw:Align 	:= 5
		
		::oBrowse := FWBrowse():New( ::oPnlBrw ) 
		AddColumns( ::oBrowse, ::cAlias, ::bOk )
		
		::oBrowse:SetDataTable(  )
		::oBrowse:SetAlias( ::cAlias )
		
		::aSeek := GetSeekOrder( ::aIndices, ::cAlias ) 
		If len( ::aSeek ) > 0
			::oBrowse:SetSeek( , ::aSeek )
		Else
			::oBrowse:SetSeek()
		EndIf	
		
		::oBrowse:Activate()

	ACTIVATE MSDIALOG ::oDlg CENTERED

	If ::lOk                  
		::SetReturn()
	EndIf

   	CloseTbl( @::oTmpTable )
   	
Return ::lOk          
                  


/*/{Protheus.doc} AddIndice
Metódo para adicionar índices a consulta específica

@author Anderson Toledo
@version P12
@param cName 	, Caractere, Descrição do índice
@param cFields	, Caractere, String contendo os campos do índice "A1_COD+A1_LOJA"
/*/
METHOD AddIndice( cName, cFields ) CLASS TurXLookUp
	PARAMTYPE 0 VAR cName	AS CHARACTER
	PARAMTYPE 1 VAR cFields 	AS CHARACTER
                                        
	aAdd( ::aIndices,{cName, StrTokArr2( cFields, '+' ), cFields } )
Return                 
               
      
      
/*/{Protheus.doc} AddButton
Método para adiciona botões na tela de consulta especícica

@author Anderson Toledo
@version P12
@param cName	, Caractere	, Nome que irá aparecer botão 
@param cDesc	, Caractere	, string contendo o Hint (dica) da funcionabilidade do botão
@param bAction	, CodeBlock	, CodeBlock com a ação do botão
/*/
METHOD AddButton( cName, cDesc, bAction ) CLASS TurXLookUp
	PARAMTYPE 0 VAR cName	AS CHARACTER
	PARAMTYPE 1 VAR cDesc 	AS CHARACTER
	PARAMTYPE 2 VAR bAction	AS BLOCK
                                        
	aAdd( ::aButtons,{cName, cDesc, bAction} )
Return

      

/*/{Protheus.doc} SetReturn
Método para alimentar o vetor de retorno com os valores da linha selecionada

@author Anderson Toledo
@version P12

/*/
METHOD SetReturn() CLASS TurXLookUp
	Local nX := 0
	
	For nX := 1 to len( ::aFieldRet )   
		If FieldPos( ::aFieldRet[nX] ) > 0
			aAdd(::aReturn, (::cAlias)->( FieldGet( FieldPos( ::aFieldRet[nX] ) ) ) )	
		EndIf	
	Next

Return
    
  
  
/*/{Protheus.doc} GetReturn
Método get para o vetor de Retorno

@author Anderson Toledo
@version P12

@return, Array, Vetor com os valores selecionados no Browse (somente os campos informados para retorno na instanciação do objeto)
/*/
METHOD GetReturn() CLASS TurXLookUp
Return ::aReturn            
      
    
/*/{Protheus.doc} GetPosLine
Método para obter os valores de todos os campos da linha posicionada

@author Anderson Toledo
@version P12
@return, Array, Vetor Multidimensional com os todos os valores da linha selecionada, sendo:
					[1] - Nome do campo
					[2] - Valor do campo
/*/  
METHOD GetPosLine() CLASS TurXLookUp
	Local aAux 	:= {}
	Local nX	:= 0 
	
	For nX := 1 to (::cAlias)->( FCount() )	            
		aAdd(aAux,{ (::cAlias)->( FieldName(nX) ), (::cAlias)->( FieldGet(nX) ) } )                                         
	Next	      

Return aClone(aAux)
  
                                        

/*/{Protheus.doc} Destroy
Método destrutor da classe, deve obrigatóriamente ser chamado no final do uso do objeto

@author Anderson Toledo
@version P12
            
/*/  
METHOD Destroy() CLASS TurXLookUp
	If ValType( ::oTmpTable ) == 'O'
		FreeObj( ::oTmpTable )
	EndIf

	If ValType( ::oBrowse ) == 'O'
		FreeObj( ::oTmpTable )
	EndIf
	
	FreeObj(self)
	
Return

         

/*/{Protheus.doc} CreateTable
Static Function de uso interno da classe para alimentar a tabela temporária

@author Anderson Toledo
@version P12
                     
@param cQry			, Caractere	, String com consulta padrão SQL que servirá para busca dos dados 
@param oTmpTable		, Objeto		, Variável passada por referência que irá armazenar o objeto FwTemporaryTable
@param cAlias			, Caractere	, Variável passada por referência que irá armazenar o Alias da tabela temporária
@param aInd			, Array		, Vetor que irá armazenar os arquivos criados para geração de índices da tabela temporária
@param aSearch			, Array		, Vetor multimensional com os índices que serão criados na tabela temporária

/*/  
Static Function CreateTable(cQry,oTmpTable,cAlias,aInd,aSearch)
	Local nX := 0

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QRYF3CUST",.T.,.T.)

	CreateTRB(@oTmpTable,cAlias,aInd,aSearch)

	cAlias := oTmpTable:GetAlias()

	While QRYF3CUST->(!EOF())
		RecLock(cAlias,.T.)
			For nX := 1 to QRYF3CUST->(FCount())
				If ValType(QRYF3CUST->(FieldGet(nX))) == "C"
					If At(")", QRYF3CUST->(FieldGet(nX)))
						(cAlias)->( FieldPut( nX, QRYF3CUST->&( FieldGet(nX) ) ) )			
					Else
						(cAlias)->( FieldPut( nX, QRYF3CUST->( FieldGet(nX) ) ) )
					EndIf
				Else
					(cAlias)->( FieldPut( nX, QRYF3CUST->( FieldGet(nX) ) ) )
				EndIf
			Next
		(cAlias)->(MsUnlock())
		QRYF3CUST->(dbSkip())
	EndDo

	(cAlias)->( dbGoTop() )
	QRYF3CUST->( dbCloseArea() ) 
Return


/*/{Protheus.doc} CreateTRB
Static Function de uso interno da classe para criação da tabela temporária

@author Anderson Toledo
@version P12
@param oTmpTable	, Objeto		, Variável passada por referência que irá armazenar o objeto FwTemporaryTable
@param cAlias		, Caractere	, Variável passada por referência que irá armazenar o Alias da tabela temporária
@param aInd		, Array		, Vetor que irá armazenar os arquivos criados para geração de índices da tabela temporária
@param aSearch		, Array		, Vetor multimensional com os índices que serão criados na tabela temporária
/*/  
Static Function CreateTRB(oTmpTable,cAlias,aInd,aSearch)
	Local aStruQry	:= QRYF3CUST->(dbStruct())
	Local aStru 		:= {}
	Local nX			:= 0

	SX3->(dbSetOrder(2))

	For nX := 1 to QRYF3CUST->( FCount() )
		If SX3->(dbSeek( QRYF3CUST->( FieldName(nX) ) ) )
			aAdd(aStru,{ SX3->X3_CAMPO,	SX3->X3_TIPO, SX3->X3_TAMANHO,	SX3->X3_DECIMAL})
		Else
			aAdd(aStru, aClone( aStruQry[nX] ) )
		EndIf
	Next

	oTmpTable := FWTemporaryTable():New( GetNextAlias() )
	
	oTmpTable:SetFields( aStru )
	
	For nX := 1 to len(aSearch)
		oTmpTable:AddIndex("indice"+cValToChar(nX), aSearch[nX,2] )
	Next
	
	oTmpTable:Create()
	
Return
                                                       


/*/{Protheus.doc} AddColumns
Static Function de uso interno da classe para criação das colunas do Browse

@author Anderson Toledo
@version P12
@param oBrowse		, Objeto		, Objeto TcBrowse utilizado na tela da consulta específica
@param cAlias		, Caractere	, Variável com o Alias da tabela temporária
@param bOK			, CodeBlock	, Codeblock a ser executado no duplo-clique

/*/  
Static Function AddColumns( oBrowse, cAlias, bOK )
	Local aColumn		:= {}
	Local aStruct := ( cAlias )->( dbStruct() )
	Local nX	 		:= 0
	Local nPos			:= 0
	
	SX3->(dbSetOrder(2))
    For nX := 1 to (cAlias)->(FCount())
    	If SX3->(dbSeek( (cAlias)->(FieldName(nX)) ))
    		aColumn := {	AllTrim( x3Titulo() )					,;	//Título da coluna
    						&( '{|| ' + SX3->X3_CAMPO + ' } ' )  	,;	//Code-Block de carga dos dados	
    						SX3->X3_TIPO								,;	//Tipo de dados
    						AllTrim(SX3->X3_PICTURE)					,;	//Máscara
    						Iif(SX3->X3_TIPO=="N",2,1)				,; //Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
    						SX3->X3_TAMANHO							,; //Tamanho
							SX3->X3_DECIMAL							,; //Decimal
    						.F.											,; //Indica se permite a edição
    						{|| .T.}									,; //Code-Block de validação da coluna após a edição					
    						.F.											,; //Indica se exibe imagem
    						bOk											,; //Code-Block de execução do duplo clique
    						nil											,; //Variável a ser utilizada na edição (ReadVar)
							{|| .T.}									,; //Code-Block de execução do clique no header
							.F.											,; //Indica se a coluna está deletada
							.F.											,; //Indica se a coluna será exibida nos detalhes do Browse
																		,; //Opções de carga dos dados (Ex: 1=Sim, 2=Não)
							cValToChar(nX)							,; //Id da coluna
							.F.											;  //Indica se a coluna é virtual
    						}
    						
 	   
	 	Else
	    
	    	nPos := aScan( aStruct, {|x| x[1] == (cAlias)->( FieldName(nX) )  } )
	    
	    	aColumn := {	Capital( aStruct[nPos][1] )		,;	//Título da coluna	    
    						&( '{|| ' + aStruct[nPos][1] + ' } ' )  	,;	//Code-Block de carga dos dados	
    						aStruct[nPos][2]								,;	//Tipo de dados
    																	,;	//Máscara
    						Iif(aStruct[nPos][2]=="N",2,1)			,; //Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
    						aStruct[nPos][3]							,; //Tamanho
							aStruct[nPos][4]							,; //Decimal
    						.F.											,; //Indica se permite a edição
    						{|| .T.}									,; //Code-Block de validação da coluna após a edição					
    						.F.											,; //Indica se exibe imagem
    						bOk											,; //Code-Block de execução do duplo clique
    						nil											,; //Variável a ser utilizada na edição (ReadVar)
							{|| .T.}									,; //Code-Block de execução do clique no header
							.F.											,; //Indica se a coluna está deletada
							.F.											,; //Indica se a coluna será exibida nos detalhes do Browse
																		,; //Opções de carga dos dados (Ex: 1=Sim, 2=Não)
							cValToChar(nX)							,; //Id da coluna
							.F.											;  //Indica se a coluna é virtual
    						}	     	
    	
    	
   		EndIf
 
 		oBrowse:AddColumn( aColumn )
 		   	
    Next
    
Return
                                 
           

/*/{Protheus.doc} CloseTbl
Static Function de uso interno da classe para excluir tabelas e indices criados

@author Anderson Toledo
@version P12
@param oTmpTable	, Objeto		, Variável com o objeto FwTemporaryTable

/*/  
Static Function CloseTbl( oTmpTable )
	
	oTmpTable:Delete()

Return

Static Function GetSeekOrder( aIndices, cAlias )
	Local aAux			:= {}
	Local aAuxDetail	:= {}
	Local aDetail	:= {}
	Local aRet		:= {}
	Local aStruct	:= ( cAlias )->( dbStruct() )
	Local nX 		:= 0 
	Local nY		:= 0
	Local nPos		:= 0

	SX3->( dbSetOrder(2) )
	For nX := 1 to len( aIndices )
		aDetail := {}
			//[n,2,n,1] LookUp
			//[n,2,n,2] Tipo de dados
			//[n,2,n,3] Tamanho
			//[n,2,n,4] Decimal
			//[n,2,n,5] Título do campo
			//[n,2,n,6] Máscara
		For nY := 1 to len( aIndices[nX][2] )
			If SX3->(dbSeek( aIndices[nX][2][nY] ) )	
				aAuxDetail := 	{ 	""								,; // LookUp
										SX3->X3_TIPO					,; // Tipo de dados
										SX3->X3_TAMANHO				,; 	// Tamanho
										SX3->X3_DECIMAL				,; 	// Decimal
										AllTrim( X3Titulo() )		,; 	// Título do campo
										AllTrim(SX3->X3_PICTURE)		;	// Máscara
									}
								
				
				aAdd( aDetail, aAuxDetail )
				
			Else
				nPos := aScan( aStruct, {|x| x[1] == aIndices[nX][2][nY] } )
	
				aAuxDetail := 	{ 	""											,; // LookUp
										aStruct[nPos][2]							,; // Tipo de dados
										aStruct[nPos][3]							,; 	// Tamanho
										aStruct[nPos][4]							,; 	// Decimal
										AllTrim( Capital( aStruct[nPos][1] ) )	,; 	// Título do campo
										""											;	// Máscara
									}
									
				aAdd( aDetail, aAuxDetail )					
				
			EndIf
		Next
	 
		aAux := { aIndices[nX][1], aDetail, nX, .T. }
		
		aAdd( aRet, aClone(aAux) )
	Next	
	
Return aRet 