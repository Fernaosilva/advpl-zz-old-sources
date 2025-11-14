#include 'totvs.ch'
#include 'parmtype.ch'

//redefined in frameworkng.ch **************
#DEFINE __VALID_OBRIGAT__  'O'
#DEFINE __VALID_UNIQUE__   'U'
#DEFINE __VALID_FIELDS__   'F'
#DEFINE __VALID_BUSINESS__ 'B'
#DEFINE __VALID_ALL__      'OUFB'
#DEFINE __VALID_NONE__     ''
//******************************************

#DEFINE ARQUIVO_STRUCT 1
#DEFINE   CAMPO_STRUCT 2
#DEFINE    TIPO_STRUCT 3
#DEFINE TAMANHO_STRUCT 4
#DEFINE DECIMAL_STRUCT 5
#DEFINE  TITULO_STRUCT 6
#DEFINE DESCRIC_STRUCT 7
#DEFINE PICTURE_STRUCT 8
#DEFINE CONTEXT_STRUCT 9
#DEFINE OBRIGAT_STRUCT 10
#DEFINE   VALID_STRUCT 11
#DEFINE VLDUSER_STRUCT 12
#DEFINE    CBOX_STRUCT 13

#DEFINE  TITULO_HEADER 1
#DEFINE   CAMPO_HEADER 2
#DEFINE PICTURE_HEADER 3
#DEFINE TAMANHO_HEADER 4
#DEFINE DECIMAL_HEADER 5
#DEFINE   VALID_HEADER 6
#DEFINE   USADO_HEADER 7
#DEFINE    TIPO_HEADER 8
#DEFINE      F3_HEADER 9
#DEFINE CONTEXT_HEADER 10
#DEFINE    CBOX_HEADER 11
#DEFINE RELACAO_HEADER 12
#DEFINE    WHEN_HEADER 13

#DEFINE TABLE_MEMORY 1
#DEFINE FIELD_MEMORY 2
#DEFINE VALUE_MEMORY 3
#DEFINE TOTAL_MEMORY 3

//------------------------------
// Força a publicação do fonte
//------------------------------
Function _NGFWStruct()
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} NGFWStruct
Classe utilizada para armazenar estruturas de dados e permitir operacao
na base atraves de objetos instanciados.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
/*/
//---------------------------------------------------------------------
CLASS NGFWStruct
	
	//METODOS PUBLICOS
	METHOD New() CONSTRUCTOR
	
	Method setAlias(cAlias, aFields)
	Method getAlias()
	
	METHOD initFields(lInclui)
	METHOD memoryToClass()
	METHOD SubModel(oAuxModel)
	METHOD GridToClass(oAuxModel)
	METHOD classToMemory()
	
	METHOD setValue(cField,xValue,nLine)
	METHOD getValue(cField)
	
	METHOD setAliasGrid(cAlias, aFields)
	METHOD getAliasGrid()
	
	METHOD setHeader(cAlias,aGrid)
	METHOD getHeader(cAlias)
	
	METHOD setCols(cAlias,aGrid)
	METHOD getCols(cAlias)
	
	METHOD setRelation(cAlias,aRelation)
	METHOD getRelation(cAlias)
	
	METHOD setNoDelete(cAlias)
	METHOD getNoDelete()
	
	METHOD setUnique(cAlias,aUnique)
	METHOD getUnique(cAlias)
	
	METHOD setUniqueField(cField)
	
	METHOD getMemory()
	METHOD getStruct()
	METHOD getIndex()
	
	METHOD setRecNo(cAlias)
	METHOD getRecNo(cAlias)
	
	Method SetOptional()
	Method IsOptional()
	Method IsFilled()
	
	//METODOS PRIVADOS
	//--
	
	//ATRIBUTOS PUBLICOS
	//--
	
	//ATRIBUTOS PRIVADOS
	DATA aMemory  AS Array INIT {}
	DATA aStruct AS Array INIT {}
	DATA aUnique AS Array INIT {}
	DATA aAlias AS Array INIT {}
	DATA aAliasGRID AS Array INIT {}
	DATA aIndex AS Array INIT {}
	DATA aRecNo AS Array INIT {}
	DATA aHeader AS Array INIT {}
	DATA aCols AS Array INIT {}
	DATA aRelation AS Array INIT {}
	DATA aNoDelete AS Array INIT {}
	DATA aFilled AS Array INIT {}
	DATA aOptional AS Array INIT {}
	
ENDCLASS

//---------------------------------------------------------------------
/*/{Protheus.doc} New
Método inicializador da classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
METHOD New() CLASS NGFWStruct
	::aMemory  := {}
	::aStruct  := {}
	::aUnique  := {}
	::aAlias   := {}
	::aAliasGrid := {}
	::aIndex   := {}
	::aRecNo   := {}
	::aHeader  :=	{}
	::aCols    :=	{}
	::aRelation := {}
	::aNoDelete := {}
	::aFilled := {}
	::aOptional := {}
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} setAlias
Método para identificar a Alias que sera utilizada, carregando a 
estrutura inteira da tabela.

@param cAlias Alias a ser carregado na estrutura.
@param aUseFields [opcional, default={}] Campos a considerar no carregamento.
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
METHOD setAlias(cAlias,aUseFields) CLASS NGFWStruct
	
	Local nX := 0
	Local aPK := {}
	Local aIndexList := {}
	Local aFields := {}
	
	Default aUseFields := {}
	
	paramtype 0 var cAlias as character
	
	//------------------------------------
	// Verifica se Alias ja foi carregada
	//------------------------------------
	If aScan(::aAlias,cAlias) == 0
		aAdd(::aAlias,cAlias)
		
		aFields := {}
		
		//-------------------------------------------
		// Carrega estrutura e inicializa no aStruct
		//-------------------------------------------
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek(cAlias)
		While !Eof() .And. SX3->X3_ARQUIVO == cAlias
			
			aFields := {}
			
			If ( !Empty(aUseFields) .and. asCan(aUseFields, {|x| x == AllTrim(SX3->X3_CAMPO)}) == 0 ) .Or.;
					SX3->X3_CONTEXT == "V"
				SX3->(dbSkip())
				Loop
			EndIf
			
			aAdd(::aStruct,Array(13))
					
			aTail(::aStruct)[ARQUIVO_STRUCT] := SX3->X3_ARQUIVO
			aTail(::aStruct)[  CAMPO_STRUCT] := AllTrim(SX3->X3_CAMPO)
			aTail(::aStruct)[   TIPO_STRUCT] := SX3->X3_TIPO
			aTail(::aStruct)[TAMANHO_STRUCT] := SX3->X3_TAMANHO
			aTail(::aStruct)[DECIMAL_STRUCT] := SX3->X3_DECIMAL
			aTail(::aStruct)[ TITULO_STRUCT] := X3Titulo()
			aTail(::aStruct)[DESCRIC_STRUCT] := X3Descric()
			aTail(::aStruct)[PICTURE_STRUCT] := SX3->X3_PICTURE
			aTail(::aStruct)[CONTEXT_STRUCT] := SX3->X3_CONTEXT
			aTail(::aStruct)[OBRIGAT_STRUCT] := If(X3OBRIGAT(SX3->X3_CAMPO),"S","N")
			aTail(::aStruct)[  VALID_STRUCT] := SX3->X3_VALID
			aTail(::aStruct)[VLDUSER_STRUCT] := SX3->X3_VLDUSER
			aTail(::aStruct)[   CBOX_STRUCT] := X3CBox()
			
			dbSelectArea("SX3")
			dbSkip()
		EndDo
		
		//-------------------------------------------
		// Carrega os indicies da estrutura
		//-------------------------------------------
		dbSelectArea("SIX")
		dbSetOrder(01)
		dbSeek(cAlias)
		While !Eof() .And. SIX->INDICE == cAlias
			aAdd(aIndexList,SIX->CHAVE)
			SIX->(dbSkip())
		EndDo
		aAdd(::aIndex,{cAlias,aIndexList})
		
		//-------------------------------------------
		// Carrega a chave unica
		//-------------------------------------------
		dbSelectArea("SX2")
		dbSetOrder(01)
		dbSeek(cAlias)
		
		aPK := StrTokArr( SX2->X2_UNICO , '+' )
		For nX := 1 To Len( aPK )
			aAdd( aFields , AllTrim(StrTran(SubStr(aPK[nX], At('(',aPK[nX])+1) ,')','')) )
		Next nX
		
		aAdd(::aUnique,{cAlias, SX2->X2_UNICO, aFields})
		
		//-------------------------------------------
		// Inicializa o numero do registro
		//-------------------------------------------
		aAdd(::aRecNo,{cAlias,0})
		
		aAdd(::aOptional,{cAlias,.F.})
		aAdd(::aFilled	,{cAlias,.F.})
	EndIf

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} getAlias
Retorna array da Alias

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return array
/*/
//---------------------------------------------------------------------
METHOD getAlias() CLASS NGFWStruct
Return ::aAlias

//---------------------------------------------------------------------
/*/{Protheus.doc} initFields
Metodo que carrega os campos da estrutura.

@param lInclui indica se e' inclusão (X3_RELACAO) ou não (base de dados)
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
METHOD initFields(lInclui) CLASS NGFWStruct
	Local nAlias, nX
	Local nMemory
	
	Default lInclui := .T.

	//------------------------------------------------------
	// Carrega memoria para todas as Alias pre-definidas
	//------------------------------------------------------
	For nAlias := 1 to Len(::aAlias)
		
		For nX := 1 To Len(::aStruct)
			
			If ::aStruct[nX,ARQUIVO_STRUCT] == ::aAlias[nAlias]
				dbSelectArea("SX3")
				dbSetOrder(2)
				dbSeek(::aStruct[nX,CAMPO_STRUCT])
				
				//----------------------------------------------------------
				// Verifica se campo da estrutura esta carregado na memoria
				//----------------------------------------------------------	
				nMemory := aScan(::aMemory,{|a| a[FIELD_MEMORY] == AllTrim(SX3->X3_CAMPO)})
				
				If nMemory == 0
					aAdd(::aMemory,Array(TOTAL_MEMORY))
					
					nMemory := Len(::aMemory)
					
					::aMemory[nMemory][TABLE_MEMORY] := SX3->X3_ARQUIVO
					::aMemory[nMemory][FIELD_MEMORY] := AllTrim(SX3->X3_CAMPO)
				EndIf
				
				//----------------------------------------------------------
				// Se for inclusao carrega Inicializador Padrao
				// Se for alteracao carrega conteudo da tabela
				//----------------------------------------------------------
				If lInclui .Or. ( ::IsOptional( SX3->X3_ARQUIVO ) .And. (SX3->X3_ARQUIVO)->( Eof() ) )
					If "_FILIAL" $ SX3->X3_CAMPO
						::aMemory[nMemory][VALUE_MEMORY] := xFilial(SX3->X3_ARQUIVO)
					Else
						If Empty( SX3->X3_RELACAO )
							If ::aStruct[nX][TIPO_STRUCT] == "C" 
								::aMemory[nMemory][VALUE_MEMORY] := Space( ::aStruct[nX][TAMANHO_STRUCT] )
							ElseIf ::aStruct[nX][TIPO_STRUCT] == "N" 
								::aMemory[nMemory][VALUE_MEMORY] := 0
							ElseIf ::aStruct[nX][TIPO_STRUCT] == "D"
								::aMemory[nMemory][VALUE_MEMORY] := CToD(" / /   ")
							Else
								::aMemory[nMemory][VALUE_MEMORY] := ""
							EndIf
						Else
							::aMemory[nMemory][VALUE_MEMORY] := &(SX3->X3_RELACAO)	
						EndIf
					EndIf
				Else
					::aMemory[nMemory][VALUE_MEMORY] := &(SX3->X3_ARQUIVO+"->"+SX3->X3_CAMPO)
				EndIf
				
				dbSelectArea("SX3")
				dbSkip()
				
			EndIf
			
		Next nX

		//----------------------------------------------------------
		// Carrega o numero do registro (quando nao for inclusão)
		//----------------------------------------------------------
		If !lInclui
			::SetRecNo( ::aAlias[nAlias] , &(::aAlias[nAlias]+"->(RecNo())") )
		EndIf
		
	Next nAlias
	
	
Return Nil
//---------------------------------------------------------------------
/*/{Protheus.doc} memoryToClass
Metodo para carregar conteudo da memoria de trabalho para a estrutura
da classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
Method memoryToClass() Class NGFWStruct

	Local nAlias, cFieldName, nMemory, xContent, nAliasPos, aRelatAux
	
	//------------------------------------------------------
	// Carrega memoria para todas as Alias pre-definidas
	//------------------------------------------------------	
	For nAlias := 1 to Len(::aAlias)
		
		aRelatAux := ::GetRelation( ::aAlias[nAlias] )
	
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek(::aAlias[nAlias])
		While !Eof() .And. SX3->X3_ARQUIVO == ::aAlias[nAlias]

			//--------------------------------------------------------------------
			// Garante que memoria foi inicializada para ser carregada no aMemory
			//--------------------------------------------------------------------		
			If Type("M->"+SX3->X3_CAMPO) <> "U"
				
				cFieldName := AllTrim(SX3->X3_CAMPO)
				
				//----------------------------------------------------------
				// Verifica se campo da estrutura esta carregado na memoria
				//----------------------------------------------------------
				nMemory := aScan(::aMemory,{|a| a[FIELD_MEMORY] == cFieldName})

				//-------------------------------------------------------------------
				// Se nao estiver, cria estrutura na array aMemory, senao reutiliza
				//-------------------------------------------------------------------
				If nMemory == 0
					 aAdd(::aMemory,Array(TOTAL_MEMORY))
					 nMemory := Len(::aMemory)
				EndIf
				
				xContent := &("M->"+SX3->X3_CAMPO)
				
				If aScan( aRelatAux , {|x| Trim(x[1]) == cFieldName }) == 0
					//Indica que foi preenchido o cadastro
					If .Not. Empty( xContent ) .And. Empty( SX3->X3_RELACAO ) .And. Empty( SX3->X3_CBOX )
						nAliasPos := aScan( ::aFilled , {|x| x[1] == SX3->X3_ARQUIVO } )
						::aFilled[nAliasPos][2] := .T.
		 			EndIf
	 			EndIf
				
				::aMemory[nMemory][TABLE_MEMORY] := SX3->X3_ARQUIVO
				::aMemory[nMemory][FIELD_MEMORY] := cFieldName
				::aMemory[nMemory][VALUE_MEMORY] := xContent
				
			EndIf
			
			dbSelectArea("SX3")
			dbSkip()
		EndDo
	Next nAlias

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} SubModel
Metodo para carregar conteudo do sub model para a estrutura da classe.

@author NG Informática Ltda.
@since 10/11/2014
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
Method SubModel( oAuxModel ) Class NGFWStruct
	
	Local nAlias, xContent, nMemory, cFieldName, aRelatAux, nAliasPos
	Local cAlias  := oAuxModel:oFormModelStruct:aTable[1]
	Local oStruct := oAuxModel:GetStruct()
	Local aCampos := oStruct:GetFields()
	
	nAlias := aScan(::aAlias,{|x| x == cAlias})
	If nAlias > 0
		
		::SetRelation( cAlias , oAuxModel:aRelation )
		aRelatAux := ::GetRelation( cAlias )
		
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek( cAlias )
		While !Eof() .And. SX3->X3_ARQUIVO == cAlias
			
			cFieldName := AllTrim(SX3->X3_CAMPO)
			
			If aScan(aCampos,{|x| AllTrim( x[3] )== cFieldName } ) == 0
				SX3->( dbSkip() )
				Loop
			EndIf
			
			//----------------------------------------------------------
			// Verifica se campo da estrutura esta carregado na memoria
			//----------------------------------------------------------
			nMemory := aScan(::aMemory,{|a| a[FIELD_MEMORY] == cFieldName})
			
			//-------------------------------------------------------------------
			// Se nao estiver, cria estrutura na array aMemory, senao reutiliza
			//-------------------------------------------------------------------
			If nMemory == 0
				aAdd(::aMemory,Array(TOTAL_MEMORY))
				nMemory := Len(::aMemory)
			EndIf
			
			nPosField := aScan( aRelatAux , {|x| Trim(x[1]) == cFieldName })
			If '_FILIAL' $ cFieldName
				xContent := xFilial( SX3->X3_ARQUIVO )
			ElseIf nPosField > 0
				xContent := fContent( aRelatAux[nPosField][2] , Self )
			Else
				xContent := oAuxModel:GetValue(cFieldName)
				
				//Indica que foi preenchido o cadastro
				If .Not. Empty( xContent ) .And. Empty( SX3->X3_RELACAO ) .And. Empty( SX3->X3_CBOX )
					nAliasPos := aScan( ::aFilled , {|x| x[1] == cAlias } )
					::aFilled[nAliasPos][2] := .T.
	 			EndIf
				
			EndIf
			
			::aMemory[nMemory][TABLE_MEMORY] := cAlias
			::aMemory[nMemory][FIELD_MEMORY] := cFieldName
			::aMemory[nMemory][VALUE_MEMORY] := xContent
		
			SX3->( dbSkip() )
		EndDo
		
		::SetRecNo( cAlias , oAuxModel:nDataId )
		
	EndIf
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} classToMemory
Carrega as informacoes da estrutura para a memoria de trabalho.

@author Felipe Nathan Welter
@since 13/02/2013
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
Method classToMemory() Class NGFWStruct

	Local nX
	
	For nX := 1 To Len(::aMemory)	
		_SetNamedPrvt(::aMemory[nX][FIELD_MEMORY],::aMemory[nX][VALUE_MEMORY],ProcName(2))
	Next nX
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} setValue
Carrega informacao em um campo especifico da estrutura de dados.

@param cField Campo da estrutura de dados.
@param xValue Conteúdo para o campo.
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 13/02/2013
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
Method setValue(cField,xValue) Class NGFWStruct

	Local nMemory
	
	nMemory := aScan(::aMemory,{|a| a[FIELD_MEMORY] == AllTrim(cField)})
	If nMemory > 0
	
		//tratamentos especificos conforme o tipo do campo
		nX := aSCan(::aStruct,{|x| x[CAMPO_STRUCT] == AllTrim(cField)})
		If ::aStruct[nX][TIPO_STRUCT] == "C"
			xValue := SubStr(xValue,1,::aStruct[nX][TAMANHO_STRUCT])
		EndIf
		
		::aMemory[nMemory][VALUE_MEMORY] := xValue
		
		//Indica que foi preenchido o cadastro
		If .Not. Empty( xValue )
			nAliasPos := aScan( ::aFilled , {|x| x[1] == ::aStruct[nX][ARQUIVO_STRUCT]} )
	 		::aFilled[nAliasPos][2] := .T.
		EndIf
	EndIf

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} getValue
Retorna o conteúdo de um campo da estrutura de dados.

@param cField Campo da estrutura de dados.
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 13/02/2013
@version P12
@return xValue Conteúdo do campo.
/*/
//---------------------------------------------------------------------
METHOD getValue(cField) Class NGFWStruct
	Local nMemory
	
	paramtype 0 var cField as character
	
	nMemory := aScan(::aMemory,{|a| a[FIELD_MEMORY] == AllTrim(cField)})
	
	If nMemory == 0
		ExUserException("GetValue error: "+cField) //Erro
	EndIf
	
Return ::aMemory[nMemory][VALUE_MEMORY]

//---------------------------------------------------------------------
/*/{Protheus.doc} setUniqueField
Referencia um campo como "não-alterável" na estrutura do objeto.

@param cField Nome do campo na estrutura.
@author Felipe Nathan Welter
@since 25/04/2013
@version P12
@return lAdded Indica se o campo foi adicionado ou não.
@sample oObj:setUniqueField("CAMPO")
@obs Sempre manter compatíveis as regras de campos não-alteráveis com
     as regras de negócio definidas em validBusiness. Ex: aplicar regras
     de validação de contador na -alteração- de um registro de histórico
     de movimentação de bens (TPN) sendo que não é possível alterá-lo.
/*/
//---------------------------------------------------------------------
METHOD setUniqueField(cField) Class NGFWStruct
	Local lAdded := .F.
	Local nPos := 0
	
	nPos := asCan(::aStruct, { |x| x[CAMPO_STRUCT] == cField} )
	
	If nPos > 0
		nPos := asCan(::aUnique, { |x| x[1] == ::aStruct[nPos,ARQUIVO_STRUCT] })
		If nPos > 0
			If asCan(::aUnique[nPos,3], { |x| x == cField }) == 0
				aAdd(::aUnique[nPos,3],cField)
				lAdded := .T.
			EndIf
		EndIf
	EndIf	
	
Return lAdded

//---------------------------------------------------------------------
/*/{Protheus.doc} getStruct
Retorna array com a estrutura.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return array
/*/
//---------------------------------------------------------------------
METHOD getStruct() Class NGFWStruct
Return ::aStruct

//---------------------------------------------------------------------
/*/{Protheus.doc} getUnique
Retorna array com as chaves únicas.

@author Felipe Nathan Welter
@since 24/04/2013
@version P12
@return array
/*/
//---------------------------------------------------------------------
METHOD getUnique( cAlias , lKey ) Class NGFWStruct

	Local nUnique := 0
	Local xUniqueAux := {}
	
	Default lKey := .F. 
	
	If ValType( cAlias ) == 'C'
		nUnique := aScan( ::aUnique , {|x| x[1] == cAlias })
		If nUnique > 0
			If lKey
				//Chave de unica concatenada
				xUniqueAux := ::aUnique[nUnique][2]
			Else
				// Array de campo da chave unica
				xUniqueAux := aClone( ::aUnique[nUnique][3] )
			EndIf
		EndIf
	Else
		xUniqueAux := aClone( ::aUnique )
	EndIf

Return xUniqueAux

//---------------------------------------------------------------------
/*/{Protheus.doc} getMemory
Retorna array com o conteudo na memoria da classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return array
/*/
//---------------------------------------------------------------------
METHOD getMemory() Class NGFWStruct
Return ::aMemory

//---------------------------------------------------------------------
/*/{Protheus.doc} getMemory
Retorna array com os indices da classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 18/02/2013
@version P12
@return array
/*/
//---------------------------------------------------------------------
METHOD getIndex() Class NGFWStruct
Return ::aIndex

//---------------------------------------------------------------------
/*/{Protheus.doc} setRecNo
Seta o RecNo() de um alias especificado.

@param cAlias [opcional] Alias especificado para retornar o RecNo()
@param nRecNo RecNo()
@author Felipe Nathan Welter
@since 19/02/2013
@version P12
@return nRecNo
/*/
//---------------------------------------------------------------------
METHOD setRecNo(cAlias,nRecNo) Class NGFWStruct
	Local nPos := 0
	Default cAlias := Alias()
	Default nRecNo := (Alias())->(RecNo())
	nPos := asCan(::aRecNo,{|x| x[1] == cAlias })
	If nPos > 0
		::aRecNo[nPos][2] := nRecNo
	EndIf
Return nRecNo

//---------------------------------------------------------------------
/*/{Protheus.doc} getRecNo
Retorna o RecNo() de um alias especificado, ou o alias atual por default.

@param cAlias Alias especificado para retornar o RecNo()
@author Felipe Nathan Welter
@since 19/02/2013
@version P12
@return nRecNo
/*/
//---------------------------------------------------------------------
METHOD getRecNo(cAlias) Class NGFWStruct
	Local nPos := 0
	Default cAlias := Alias()
	nPos := asCan(::aRecNo,{|x| x[1] == cAlias })
	If nPos > 0
		nPos := ::aRecNo[nPos][2]
	EndIf
Return nPos

//---------------------------------------------------------------------
/*/{Protheus.doc} setAlias
Método para identificar a Alias de Grid que sera utilizada, carregando a 
estrutura inteira da tabela.

@param cAlias Alias a ser carregado na estrutura.
@param aUseFields [opcional, default={}] Campos a considerar no carregamento.
@author NG Informática Ltda.
@since 22/06/2012
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
METHOD setAliasGrid(cAlias,aUseFields) CLASS NGFWStruct
	
	Local nX := 0
	Local aPK := {}
	Local aIndexList := {}
	Local aHeaderAux := {}
	Local aFields := {}
	
	Default aUseFields := {}
	
	paramtype 0 var cAlias as character
	
	//------------------------------------
	// Verifica se Alias ja foi carregada
	//------------------------------------
	If aScan(::aAliasGrid,cAlias) == 0
		aAdd(::aAliasGrid,cAlias)
		
		aFields := {}
		
		aAdd( ::aHeader , { cAlias , {} } )
		
		//-------------------------------------------
		// Carrega estrutura e inicializa no aStruct
		//-------------------------------------------
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek(cAlias)
		While !Eof() .And. SX3->X3_ARQUIVO == cAlias
			
			If ( !Empty(aUseFields) .and. asCan(aUseFields, {|x| x == AllTrim(SX3->X3_CAMPO)}) == 0 ) .Or.;
					SX3->X3_CONTEXT == "V"
				SX3->(dbSkip())
				Loop
			EndIf
			
			aHeaderAux := Array( 13 )
			aHeaderAux[ TITULO_HEADER] := X3Titulo()
			aHeaderAux[  CAMPO_HEADER] := AllTrim(SX3->X3_CAMPO)
			aHeaderAux[PICTURE_HEADER] := SX3->X3_PICTURE
			aHeaderAux[TAMANHO_HEADER] := SX3->X3_TAMANHO
			aHeaderAux[DECIMAL_HEADER] := SX3->X3_DECIMAL
			aHeaderAux[  VALID_HEADER] := SX3->X3_VALID
			aHeaderAux[  USADO_HEADER] := SX3->X3_USADO
			aHeaderAux[   TIPO_HEADER] := SX3->X3_TIPO
			aHeaderAux[     F3_HEADER] := SX3->X3_F3
			aHeaderAux[CONTEXT_HEADER] := SX3->X3_CONTEXT
			aHeaderAux[   CBOX_HEADER] := X3CBox()		
			aHeaderAux[RELACAO_HEADER] := SX3->X3_RELACAO
			aHeaderAux[   WHEN_HEADER] := SX3->X3_WHEN		
			
			aAdd( aTail(::aHeader)[2] , aHeaderAux )
			
			dbSelectArea("SX3")
			dbSkip()
		EndDo
		
		//-------------------------------------------
		// Carrega os indicies da estrutura
		//-------------------------------------------
		dbSelectArea("SIX")
		dbSetOrder(01)
		dbSeek(cAlias)
		While !Eof() .And. SIX->INDICE == cAlias
			aAdd(aIndexList,SIX->CHAVE)
			SIX->(dbSkip())
		EndDo
		aAdd(::aIndex,{cAlias,aIndexList})
		
		//-------------------------------------------
		// Carrega a chave unica
		//-------------------------------------------
		dbSelectArea("SX2")
		dbSetOrder(01)
		dbSeek(cAlias)
		
		aPK := StrTokArr( SX2->X2_UNICO , '+' )
		For nX := 1 To Len( aPK )
			aAdd( aFields , AllTrim(StrTran(SubStr(aPK[nX], At('(',aPK[nX])+1) ,')','')) )
		Next nX
		
		aAdd(::aUnique,{cAlias, SX2->X2_UNICO, aFields})
		
		//-------------------------------------------
		// Inicializa o numero do registro
		//-------------------------------------------
		aAdd(::aRecNo,{cAlias,0})
		
	EndIf

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} memoryToClass
Metodo para carregar conteudo da grid para a estrutura da classe.

@author NG Informática Ltda.
@since 10/11/2014
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
Method gridToClass( oAuxModel ) Class NGFWStruct
	
	Local cAlias
	
	If ValType( oAuxModel:oFormModelStruct:aTable[1] ) == 'C'
		
		cAlias := oAuxModel:oFormModelStruct:aTable[1]
		
		::SetAliasGrid( cAlias )
		::SetRelation( cAlias , oAuxModel:aRelation )
		//::SetUnique( cAlias , oAuxModel:aUnique )
		::SetHeader( cAlias , oAuxModel:aHeader )
		::SetCols( cAlias , oAuxModel:aCols )
		
	EndIf
	
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} setaHeader
Metodo para carregar conteudo do Header da grid para a estrutura
da classe.

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return Nil
/*/
//--------------------------------------------------------------------
Method setHeader( cAlias , aGrid ) Class NGFWStruct
	
	Local nPos := 0
	
	nPos := aScan( ::aHeader , {|x| x[1] == cAlias })
	
	If nPos > 0
		::aHeader[nPos] := { cAlias , aClone( aGrid ) }
	Else
		aAdd( ::aHeader , { cAlias , aClone( aGrid ) } )
	EndIf
	
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} setaCols
Metodo para carregar conteudo do aCols da grid para a estrutura
da classe.

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return Nil
/*/
//--------------------------------------------------------------------
Method setCols( cAlias , aGrid ) Class NGFWStruct
	
	Local nPos := 0
	
	nPos := aScan( ::aCols , {|x| x[1] == cAlias })
	
	If nPos > 0
		::aCols[nPos] := { cAlias , aClone( aGrid ) }
	Else
		aAdd( ::aCols , { cAlias , aClone( aGrid ) } )
	EndIf
	
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} setRelation
Metodo para carregar relacionamento da grid para a estrutura
da classe.

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return Nil
/*/
//--------------------------------------------------------------------
Method setRelation( cAlias , aRelation ) Class NGFWStruct
	
	Local nPos := 0
	
	nPos := aScan( ::aRelation , {|x| x[1] == cAlias })
	
	If nPos > 0
		::aRelation[nPos] := { cAlias , aRelation }
	Else
		aAdd( ::aRelation , { cAlias , aRelation } )
	EndIf
	
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} setNoDelete
Metodo que define quais tabelas não são relacionadas aos alias 
carregados na clase, assim, no momento da exclusão tais registros
relacionados que são pertinentes as tableas definidas serão 
desconsiderados

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return Nil
/*/
//--------------------------------------------------------------------
Method setNoDelete( cAlias ) Class NGFWStruct
	
	If aScan(::aNoDelete , cAlias ) == 0
		aAdd(::aNoDelete , cAlias )
	EndIf
	
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} getNoDelete
Retorna array com as tabelas não relacionadas

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return array
/*/
//--------------------------------------------------------------------
METHOD getNoDelete() Class NGFWStruct
Return ::aNoDelete

//--------------------------------------------------------------------
/*/{Protheus.doc} setRelation
Metodo para carregar o unico da grid para a estrutura da classe.

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return Nil
/*/
//--------------------------------------------------------------------
Method setUnique( cAlias , aUnique ) Class NGFWStruct
	
	Local nPos := 0
	Local aArea := GetArea()
	
	dbSelectArea( 'SX2' )
	dbSetOrder( 1 )
	dbSeek( cAlias )
	
	nPos := aScan( ::aUnique , {|x| x[1] == cAlias })
	
	If nPos > 0
		::aUnique[nPos] := { cAlias , SX2->X2_UNICO , aUnique }
	Else
		aAdd( ::aUnique , { cAlias , SX2->X2_UNICO , aUnique } )
	EndIf
	
	RestArea( aArea )
	
Return Nil

//--------------------------------------------------------------------
/*/{Protheus.doc} getaHeader
Retorna array com o cabeçalho da grid.

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return array
/*/
//--------------------------------------------------------------------
METHOD getAliasGrid() Class NGFWStruct
Return ::aAliasGrid

//--------------------------------------------------------------------
/*/{Protheus.doc} getaHeader
Retorna array com o cabeçalho da grid.

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return array
/*/
//--------------------------------------------------------------------
METHOD getHeader( cAlias ) Class NGFWStruct

	Local nHeader := 0
	Local aHeaderAux := {}
	
	If ValType( cAlias ) == 'C'
		nHeader := aScan( ::aHeader , {|x| x[1] == cAlias })
		If nHeader > 0
			aHeaderAux := aClone( ::aHeader[nHeader][2] )
		EndIf
	Else
		aHeaderAux := aClone( ::aHeader )
	EndIf

Return aHeaderAux

//--------------------------------------------------------------------
/*/{Protheus.doc} getMemory
Retorna array com o conteudo da grid.

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return array
/*/
//---------------------------------------------------------------------
METHOD getCols( cAlias ) Class NGFWStruct

	Local nCols := 0
	Local aColsAux := {}
	
	If ValType( cAlias ) == 'C'
		nCols := aScan( ::aCols , {|x| x[1] == cAlias })
		If nCols > 0
			aColsAux := aClone( ::aCols[nCols][2] )
		EndIf
	Else
		aColsAux := aClone( ::aCols )
	EndIf


Return aColsAux

//---------------------------------------------------------------------
/*/{Protheus.doc} getaRelation
Retorna array com o relacionamento da grid.

@author NG Informática Ltda.
@since 28/10/2014
@version P12
@return array
/*/
//---------------------------------------------------------------------
METHOD getRelation( cAlias ) Class NGFWStruct

	Local nRelation := 0
	Local aRelatAux := {}
	
	If ValType( cAlias ) == 'C'
		nRelation := aScan( ::aRelation , {|x| x[1] == cAlias })
		If nRelation > 0
			aRelatAux := aClone( ::aRelation[nRelation][2] )
		EndIf
	Else
		aRelatAux := aClone( ::aRelation )
	EndIf

Return aRelatAux

//---------------------------------------------------------------------
/*/{Protheus.doc} SetOptional
Indica se o preenchimento do Alias é opcional

@author NG Informática Ltda.
@since 01/01/2015
/*/
//---------------------------------------------------------------------
Method SetOptional( cAlias ) Class NGFWStruct
	Local nAliasPos
	nAliasPos := aScan( ::aOptional , {|x| x[1] == cAlias} )
	::aOptional[nAliasPos][2] := .T.
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} IsOptional
Retorna se o preenchimento do Alias é opcional

@author NG Informática Ltda.
@since 01/01/2015
/*/
//---------------------------------------------------------------------
Method IsOptional( cAlias ) Class NGFWStruct
	Local nAliasPos
	nAliasPos := aScan( ::aOptional , {|x| x[1] == cAlias} )
Return ::aOptional[nAliasPos][2]

//---------------------------------------------------------------------
/*/{Protheus.doc} IsFilled
Indica se o cadastro foi preenchido

@author NG Informática Ltda.
@since 01/01/2015
/*/
//---------------------------------------------------------------------
Method IsFilled( cAlias ) Class NGFWStruct
	Local nAliasPos
	nAliasPos := aScan( ::aFilled , {|x| x[1] == cAlias} )
Return ::aFilled[nAliasPos][2]

//------------------------------------------------------------------------------
/*/{Protheus.doc} fContent
Retorna conteudo de um relacionamento

@param cContent - Conteudo(Campo, função...)
oObj - Objeto do qual será verificado a existencia do campo
@author NG Informática Ltda.
@since 01/01/2015
/*/
//------------------------------------------------------------------------------
Static Function fContent( cContent , oObj )

	Local xContent
	Local aStruct := oObj:GetStruct()
	
	If aScan( aStruct , { |x| x[CAMPO_STRUCT] == cContent} ) > 0
		xContent := oObj:GetValue( cContent )
	Else 
		xContent := &( cContent )
	EndIf

Return xContent
