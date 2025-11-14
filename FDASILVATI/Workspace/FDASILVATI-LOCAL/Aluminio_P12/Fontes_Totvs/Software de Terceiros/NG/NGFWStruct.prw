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
	METHOD classToMemory()
	
	METHOD setValue(cField,xValue)
	METHOD getValue(cField)
	
	METHOD setUniqueField(cField)
	
	METHOD getMemory()
	METHOD getStruct()
	METHOD getUnique()
	METHOD getIndex()
	
	METHOD setRecNo(cAlias)
	METHOD getRecNo(cAlias)
	
	//METODOS PRIVADOS
	//--
	
	//ATRIBUTOS PUBLICOS
	//--
	
	//ATRIBUTOS PRIVADOS
	DATA aMemory  AS Array INIT {}
	DATA aStruct AS Array INIT {}
	DATA aUnique AS Array INIT {}
	DATA aAlias AS Array INIT {}
	DATA aIndex AS Array INIT {}
	DATA aRecNo AS Array INIT {}
	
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
	::aIndex   := {}
	::aRecNo   := {}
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
			
			If !Empty(aUseFields) .and. asCan(aUseFields, {|x| x == AllTrim(SX3->X3_CAMPO)}) == 0
				SX3->(dbSkip())
				Loop
			EndIf
			
			aAdd(::aStruct,Array(10))
					
			aTail(::aStruct)[ARQUIVO_STRUCT] := SX3->X3_ARQUIVO
			aTail(::aStruct)[  CAMPO_STRUCT] := AllTrim(SX3->X3_CAMPO)
			aTail(::aStruct)[   TIPO_STRUCT] := SX3->X3_TIPO
			aTail(::aStruct)[TAMANHO_STRUCT] := SX3->X3_TAMANHO
			aTail(::aStruct)[DECIMAL_STRUCT] := SX3->X3_DECIMAL
			aTail(::aStruct)[ TITULO_STRUCT] := SX3->X3_TITULO
			aTail(::aStruct)[DESCRIC_STRUCT] := SX3->X3_DESCRIC
			aTail(::aStruct)[PICTURE_STRUCT] := SX3->X3_PICTURE
			aTail(::aStruct)[CONTEXT_STRUCT] := SX3->X3_CONTEXT
			aTail(::aStruct)[OBRIGAT_STRUCT] := If(X3OBRIGAT(SX3->X3_CAMPO),"S","N")
			
			//experimentos indicam que ao descriptografar o campo X3_USADO:
			// - as primeiras 99 posicioes indicam os modulos
			// - a 100a posicao indica o 'todos os modulos'
			// - a 101a posicao indica campo chave e nao-alteravel
			// - a 102a posicao indica campo nao-alteravel
			cUsado := FirstBitOff( Bin2Str( SX3->X3_USADO ))
			If !Empty(SubStr(cUsado,101,1)) .Or. !Empty(SubStr(cUsado,102,1))
				aAdd(aFields,AllTrim(SX3->X3_CAMPO))
			EndIf
			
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
		aAdd(::aUnique,{cAlias, SX2->X2_UNICO, aFields})
		
		//-------------------------------------------
		// Inicializa o numero do registro
		//-------------------------------------------
		aAdd(::aRecNo,{cAlias,0})
		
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
				If lInclui
					If "_FILIAL" $ SX3->X3_CAMPO
						::aMemory[nMemory][VALUE_MEMORY] := xFilial(SX3->X3_ARQUIVO)
					Else
						::aMemory[nMemory][VALUE_MEMORY] := &(SX3->X3_RELACAO)	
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
			::aRecNo[nAlias][2] := &(::aAlias[nAlias]+"->(RecNo())")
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

	Local nAlias
	Local nMemory

	//------------------------------------------------------
	// Carrega memoria para todas as Alias pre-definidas
	//------------------------------------------------------	
	For nAlias := 1 to Len(::aAlias)
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek(::aAlias[nAlias])
		While !Eof() .And. SX3->X3_ARQUIVO == ::aAlias[nAlias]

			//--------------------------------------------------------------------
			// Garante que memoria foi inicializada para ser carregada no aMemory
			//--------------------------------------------------------------------		
			If Type("M->"+SX3->X3_CAMPO) <> "U"
				
				//----------------------------------------------------------
				// Verifica se campo da estrutura esta carregado na memoria
				//----------------------------------------------------------
				nMemory := aScan(::aMemory,{|a| a[FIELD_MEMORY] == AllTrim(SX3->X3_CAMPO)})

				//-------------------------------------------------------------------
				// Se nao estiver, cria estrutura na array aMemory, senao reutiliza
				//-------------------------------------------------------------------
				If nMemory == 0
					 aAdd(::aMemory,Array(TOTAL_MEMORY))
					 nMemory := Len(::aMemory)
				EndIf
			
				::aMemory[nMemory][TABLE_MEMORY] := SX3->X3_ARQUIVO
				::aMemory[nMemory][FIELD_MEMORY] := AllTrim(SX3->X3_CAMPO)
				::aMemory[nMemory][VALUE_MEMORY] := &("M->"+SX3->X3_CAMPO)
				
			EndIf
			
			dbSelectArea("SX3")
			dbSkip()
		EndDo
	Next nAlias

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
METHOD getUnique() Class NGFWStruct
Return ::aUnique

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