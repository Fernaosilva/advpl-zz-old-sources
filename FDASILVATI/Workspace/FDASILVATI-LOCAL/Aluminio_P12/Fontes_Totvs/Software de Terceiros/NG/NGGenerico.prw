#include 'totvs.ch'
#INCLUDE "totvs.ch"
//#INCLUDE "frameworkng.ch"
#INCLUDE "NGGenerico.ch"

//TODO: NGFWSTRUCT.PRW(410) warning W0012 Function ExUserException is deprecated.
//TODO: Help( " ",1,"NAO CONFORMIDADE",,oTPN:getErrorList()[1],3,1 ) vira oTPN:ShowHelp() ou algo do tipo.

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

#DEFINE INTEG_MVNGINTMU 1
#DEFINE INTEG_MVPIMSINT 2
//------------------------------
// Força a publicação do fonte
//------------------------------
Function _NGGenerico()
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} NGGenerico
Esta classe tem por objetivo centralizar métodos e atributos de forma a
permitir a criação e utilização de classes específicas, com forte regra
de negócio.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@protected
@since 11/06/2012
@version P12
/*/
//---------------------------------------------------------------------
CLASS NGGenerico
	
	METHOD New() CONSTRUCTOR
	
	//METODOS PUBLICOS	
	METHOD setOperation(nOp)
	METHOD setValue(cField,xValue)
	
	METHOD ableInteg( nIdInt,lAble )
	METHOD getOperation()
	METHOD getValue(cField)
	METHOD getErrorList()
	METHOD getRecNo()
	METHOD isValid()
	
	METHOD upsert()
	METHOD delete()
	METHOD load(aKey)
	METHOD valid()
	METHOD addError()
	METHOD Free()
	
	//METODOS PRIVADOS
	METHOD setAlias()
	METHOD initFields(lInclui)
	METHOD setUniqueField(cField)
	METHOD memoryToClass()
	METHOD classToMemory()
	METHOD validFields()
	METHOD validUnique()
	METHOD validObrigat()
	METHOD validBusiness()
	METHOD setValidationType(cValidType)

	//ATRIBUTOS PUBLICOS
	//--
	
	//ATRIBUTOS PRIVADOS	
	DATA cProduct AS String
	DATA cBranch AS String
	DATA cClassName AS String
	DATA oError As Object
	DATA oStruct As Object
	DATA nOperation AS Integer
	DATA lIsValid As Boolean
	DATA cValidType As String
	DATA aInteg AS Array

ENDCLASS

//---------------------------------------------------------------------
/*/{Protheus.doc} New
Método inicializador da classe NGGenerico.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@protected
@since 22/06/2012
@version P12
@return Nil Sem retorno.
/*/
//---------------------------------------------------------------------
METHOD New() CLASS NGGenerico
	
	::cProduct := ''
	::cBranch  := '01'
	::cClassName := ''
	::oError   := NGFWError():New()
	::oStruct  := NGFWStruct():New()
	::lIsValid := .F.
	::setValidationType(__VALID_ALL__)
	
	//---------------------
	//integracoes
	//---------------------
	::aInteg := {}
	
	aAdd( ::aInteg,{ INTEG_MVNGINTMU, .T. } )
	aAdd( ::aInteg,{ INTEG_MVPIMSINT, .F. } )
	
	If SuperGetMV( "MV_PIMSINT",.F.,.F. ) .And. FindFunction( "NGIntPIMS" )
		nPos := asCan(::aInteg, {|x| x[1] == INTEG_MVPIMSINT})
		::aInteg[nPos][2] := .T.
	EndIf
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} upsert
Método para inclusão e alteração dos alias definidos para a classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@see delete, load
@return lUpsert Confirmação da operação.
@sample If oObj:valid()
           oObj:upsert()
        Else
           Help(,,'HELP',, oTPN:getErrorList()[1],1,0)
        EndIf
/*/
//---------------------------------------------------------------------
METHOD upsert() CLASS NGGenerico

	Local nAlias, nMemory
	Local cKey, lInsert
	Local lOk := .T.
	
	Local aAlias  := ::oStruct:GetAlias()
	Local aMemory := ::oStruct:GetMemory()
	Local aStruct := ::oStruct:GetStruct()
	
	If !::isValid()
		::addError('Objeto não está validado!')
		lOk := .F.
	EndIf
	
	If lOk
		//------------------------------------------------------
		// Executa inclusao para todas as Alias pre-definidas
		//------------------------------------------------------
		For nAlias := 1 To Len(aAlias)
			
			cKey := fGetPK(aAlias[nAlias],Self)
			
			//verifica se o registro ja existe (update) ou nao (insert)
			dbSelectArea(aAlias[nAlias])
			dbSetOrder(01)
			lInsert := !dbSeek(cKey)
			
			//------------------------------------------------------
			RecLock(aAlias[nAlias],lInsert)
			//------------------------------------------------------
			// Grava na tabela todos os campos carregados na memoria
			//------------------------------------------------------
			For nMemory := aScan(aMemory,{|a| a[TABLE_MEMORY] == aAlias[nAlias]}) to Len(aMemory)
			
				//--------------------------------------------------
				// Garante que ira gravar campo da respectiva Alias
				//--------------------------------------------------
				If aMemory[nMemory][TABLE_MEMORY] <> aAlias[nAlias]
					Exit
				EndIf
				
				//------------------------------------------------------------
				// Garante que campo da memoria existe da estrutura da tabela
				//------------------------------------------------------------
				nStruct := aScan(aStruct,{|a| a[CAMPO_STRUCT] == aMemory[nMemory][FIELD_MEMORY]})
	
				//-------------------------------------------
				// Grava campos que existam no banco (Reais)
				//-------------------------------------------
				If !Empty(nStruct) .And. aStruct[nStruct][CONTEXT_STRUCT] <> "V"
					cField  := aMemory[nMemory][TABLE_MEMORY] + "->" + aMemory[nMemory][FIELD_MEMORY]
					//Não deve preencher campos de log de inclusão e alteração
                    //Estes campos são preenchidos automaticamente pelo framework da TOTVS
					If !(('_USERLGI' $ cField .Or. '_USERLGA' $ cField) .Or. ;
						('_USERGI' $ cField .Or. '_USERGA' $ cField))
						&(cField) := aMemory[nMemory][VALUE_MEMORY]
					Endif
				EndIf
				
			Next nMemory
			
			MsUnLock()
			
			::oStruct:setRecNo()
			
		Next nAlias
		
	EndIf

Return lOk

//---------------------------------------------------------------------
/*/{Protheus.doc} delete
Método para exclusão dos alias definidos para a classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@see upsert, load
@return lDeleted Confirmação da operação.
@sample If oObj:valid()
           oObj:delete()
        Else
           Help(,,'HELP',, oTPN:getErrorList()[1],1,0)
        EndIf
/*/
//---------------------------------------------------------------------
METHOD delete() CLASS NGGenerico
	
	Local nAlias
	Local lOk := .T.
	Local aAlias := ::oStruct:GetAlias()
	
	If !::isValid()
		::addError('Objeto não está validado!')
		lOk := .F.
	EndIf
	
	If lOk
		//------------------------------------------------------
		// Verifica integridade relacional
		//------------------------------------------------------
		For nAlias := 1 To Len(aAlias)
			lOk := NGVALSX9(aAlias[nAlias])
			If !lOk
				::addError('Integridade referencial para alias '+aAlias[nAlias]+' não permite exclusão.'+;
										'Foram localizados registros relacionados ao registro que se está tentando excluir.')
			EndIf
		Next nAlias
	EndIf
		
	//------------------------------------------------------
	// Executa exclusao para todas as Alias pre-definidas
	//------------------------------------------------------
	If lOk
		For nAlias := 1 To Len(aAlias)
			
			cAlias := aAlias[nAlias]
			
			//----------------------------------------------------------------------
			// Exclui tabela pré-definida
			//----------------------------------------------------------------------
			DbSelectArea( cAlias )
			DbGoTo( ::GetRecno( cAlias ) )
			If .Not. ( cAlias )->( Eof() )
				RecLock(cAlias,.F.)
				DBDelete()
				MsUnLock(cAlias)
			EndIf
		Next nAlias
	EndIf
	
Return lOk

//---------------------------------------------------------------------
/*/{Protheus.doc} Load
Método para carregar registros da base para os alias definidos.

@param aKey Array que contém a chave para carregar o registro de um alias
            determinado conforme os Alias do objeto.
@author Felipe Nathan Welter
@since 18/02/2013
@version P12
@see upsert, delete
@return lLoaded Confirmação do carregamento.
@sample oObj:Load( { xFilial("TBL") + cCod } }
/*/
//---------------------------------------------------------------------
METHOD Load(aKey) CLASS NGGenerico
	Local nAlias, lRet := .T.
	Local aAlias := ::oStruct:GetAlias()
	
	For nAlias := 1 To Len(aAlias)
		dbSelectArea(aAlias[nAlias])
		dbSetOrder(01)
		If !dbSeek(aKey[nAlias])
			lRet := .F.
			::addError('Problema ao carregar registro '+aAlias[nAlias]+'->('+aKey[nAlias]+')')
		EndIf
	Next nAlias
	
	If lRet
		::InitFields(.F.)
	EndIf
	
Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} setOperation
Prepara a classe para trabalhar em determinada operação.

@param nOp Operação, sendo 3(insert)/4(update)=upsert ou 5=delete.
@author Felipe Nathan Welter
@since 18/02/2013
@version P12
@see getOperation
@return Nil Sem retorno.
@sample oObj:setOperation(3)
/*/
//---------------------------------------------------------------------
METHOD setOperation(nOp) CLASS NGGenerico
	::nOperation := nOp
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} getOperation
Retorna a operação para qual o objeto está sendo usado.

@author Felipe Nathan Welter
@since 18/02/2013
@version P12
@see setOperation
@return nInteger Operação da classe (3(insert)/4(update)=upsert; 5=delete).
/*/
//---------------------------------------------------------------------
METHOD getOperation() CLASS NGGenerico
Return ::nOperation

//---------------------------------------------------------------------
/*/{Protheus.doc} initFields
Método que carrega os campos da estrutura.

@param lInclui Indica se prepara os campos para inclusao (.T.) ou para
       alteração (.F.).
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@protected
@since 22/06/2012
@version P12
@return Nil Sem retorno.
/*/
//---------------------------------------------------------------------
METHOD initFields(lInclui) CLASS NGGenerico
Return ::oStruct:initFields(lInclui)

//---------------------------------------------------------------------
/*/{Protheus.doc} memoryToClass
Método para carregar conteúdo da memória de trabalho para a estrutura
da classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@protected
@since 22/06/2012
@version P12
@see classToMemory
@return Nil Sem retorno.
/*/
//---------------------------------------------------------------------
Method memoryToClass() Class NGGenerico
Return ::oStruct:MemoryToClass()

//---------------------------------------------------------------------
/*/{Protheus.doc} classToMemory
Carrega as informações da estrutura para a memória de trabalho.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@protected
@since 13/02/2013
@version P12
@see memoryToClass
@return Nil Sem retorno.
/*/
//---------------------------------------------------------------------
Method classToMemory() Class NGGenerico
Return ::oStruct:ClassToMemory()

//---------------------------------------------------------------------
/*/{Protheus.doc} getValue
Retorna o conteúdo de um campo da estrutura de dados.

@param cField campo da estrutura de dados
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return xValue Conteúdo do campo.
@sample cValue := oObj:getValue("CAMPO")
/*/
//---------------------------------------------------------------------
Method getValue(cField) Class NGGenerico
Return ::oStruct:GetValue(cField)

//---------------------------------------------------------------------
/*/{Protheus.doc} getErrorList
Retorna lista com erros gerados durante operações com a classe.

@author Felipe Nathan Welter
@since 14/02/2012
@version P12
@return aArray Lista de erros.
@sample aList := oObj:getErrorList()
        If !Empty(aList)
           MsgInfo(aList[1])
        EndIf
/*/
//---------------------------------------------------------------------
Method getErrorList() Class NGGenerico
Return ::oError:getErrorList()

//---------------------------------------------------------------------
/*/{Protheus.doc} getRecNo
Retorna o RecNo() de um alias especificado.

@param cAlias [opcional, default=Alias()] Alias especificado para retornar o RecNo().
@author Felipe Nathan Welter
@since 19/02/2013
@version P12
@return nRecNo Número do registro.
@sample nRecNo := oObj:getRecNo()
/*/
//---------------------------------------------------------------------
Method getRecNo(cAlias) Class NGGenerico
Return ::oStruct:getRecNo(cAlias)

//---------------------------------------------------------------------
/*/{Protheus.doc} valid
Método que realiza a validação completa da classe (obrigatório, campos
e regra de negócio).

@author Felipe Nathan Welter
@since 14/02/2012
@version P12
@return lBool Retorno da validação.
@see isValid
@sample lValid := oObj:valid()
/*/
//---------------------------------------------------------------------
METHOD valid() CLASS NGGenerico
	Local lOk := .T.
	
	//limpa lista de erros
	::oError:clearList()
	
	If ::getOperation() == Nil
		::addError('Operação não definida para o objeto.')
		
	Else
		::ClassToMemory()
		
		If __VALID_OBRIGAT__ $ ::cValidType
			lOk := ::validObrigat()
		EndIf
		
		If __VALID_UNIQUE__ $ ::cValidType
			If ::getOperation() == 4
				lOk := If(lOk,::validUnique(),.F.)
			EndIf
		EndIf
		
		If __VALID_FIELDS__ $ ::cValidType
			lOk := If(lOk,::validFields(),.F.)
		EndIf
		
		If __VALID_BUSINESS__ $ ::cValidType
			lOk := If(lOk,::validBusiness(::nOperation),.F.)
		EndIf
		
		::lIsValid := lOk
	EndIf
	
Return lOk

//---------------------------------------------------------------------
/*/{Protheus.doc} isValid
Verifica se a classe está validada para a operação em questão.

@author Felipe Nathan Welter
@since 14/02/2012
@version P12
@return lBool Identifica se a classe está validada.
@sample lIsValid := oObj:isValid()
/*/
//---------------------------------------------------------------------
METHOD isValid() CLASS NGGenerico
Return ::lIsValid

//---------------------------------------------------------------------
/*/{Protheus.doc} addError
Método que adiciona um erro no objeto de erro da classe.

@param cError Descrição do erro.
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return aArray Array com os erros.
@sample oObj:addErro("Erro 041.")
/*/
//---------------------------------------------------------------------
METHOD addError(cError) CLASS NGGenerico
Return ::oError:addError(cError)

//---------------------------------------------------------------------
/*/{Protheus.doc} validFields
Método que realiza a validação dos campos em memória conforme as
validações do dicionário.

@author Felipe Nathan Welter
@protected
@since 14/02/2012
@version P12
@return lOk Validação ok.
/*/
//---------------------------------------------------------------------
METHOD validFields() CLASS NGGenerico
	
	Local nX, lOk := .T.
	Local aStruct := ::oStruct:getStruct()
	
	For nX := 1 To Len(aStruct)
		
		If !lOk
			Exit
		EndIf
		
		dbSelectArea("SX3")
		dbSetOrder(02)
		dbSeek(aStruct[nX][CAMPO_STRUCT])
		
		cValidS := SX3->X3_VALID
		cValidU := SX3->X3_VLDUSER
		
		If !Empty(cValidS) .And. !(&(cValidS))
			::addError('Problema na validação (X3_VALID) do campo '+aStruct[nX][CAMPO_STRUCT])
			lOk := .F.
		Else
			If !Empty(cValidU) .And. !(&(cValidU))
				::addError('Problema na validação (X3_VLDUSER) do campo '+aStruct[nX][CAMPO_STRUCT])
				lOk := .F.
			EndIf
		EndIf
		
	Next nX	
	
Return lOk

//---------------------------------------------------------------------
/*/{Protheus.doc} validUnique
Método que realiza a validação de alteracao da chave única.

@author Felipe Nathan Welter
@protected
@since 24/04/2013
@version P12
@return lOk Validação ok.
/*/
//---------------------------------------------------------------------
METHOD validUnique() CLASS NGGenerico
	
	Local nX, nY, lOk := .T.
	Local aArea := GetArea()
	Local aAlias  := ::oStruct:GetAlias()
	Local aUnique := ::oStruct:getUnique()
	
	For nX := 1 To Len(aAlias)
		
		If !lOk
			Exit
		EndIf
		
		aArea := (aAlias[nX])->(GetArea())
		dbSelectArea(aAlias[nX])
		dbSetOrder(01)
		dbGoTo(::getRecNo(aAlias[nX]))
		
		//valida se a chave nica for alterada
		cDBa := aAlias[nX]+"->("+(aUnique[nX,2])+")"
		cMem := "M->("+aUnique[nX,2]+")"
		
		If &( cDBa ) <> &( cMem )
			::addError('Tentativa de alteração da chave única para a tabela ('+aAlias[nX]+')')
			lOk := .F.
		EndIf
		
		//valida se algum campo nao-alteravel foi alterado.
		For nY := 1 To Len(aUnique[nX,3])
			cDBa := aAlias[nX]+"->"+(aUnique[nX,3,nY])
			cMem := "M->"+aUnique[nX,3,nY]
			
			If &( cDBa ) <> &( cMem )
				::addError('Tentativa de alteração da campo não-alterável ('+aUnique[nX,3,nY]+')')
				lOk := .F.
			EndIf		
		Next nY
		
		(aAlias[nX])->(RestArea(aArea))
		
	Next nX
	
	RestArea(aArea)
	
Return lOk

//---------------------------------------------------------------------
/*/{Protheus.doc} validObrigat
Método que realiza a validação de obrigatoriedade dos campos na classe.

@author Felipe Nathan Welter
@protected
@since 14/02/2012
@version P12
@return lOk Validação ok.
/*/
//---------------------------------------------------------------------
METHOD validObrigat() CLASS NGGenerico
	Local nX, lOk := .T.
	Local aStruct := ::oStruct:GetStruct()
	Local aMemory := ::oStruct:GetMemory()
	
	For nX := 1 To Len(aStruct)
		
		If !lOk
			Exit
		EndIf
		
		If aStruct[nX][OBRIGAT_STRUCT] == "S"
			nMemory := aSCan(aMemory,{|x| x[FIELD_MEMORY] == aStruct[nX][CAMPO_STRUCT] })
			If Empty(aMemory[nMemory][VALUE_MEMORY])
				::addError('Campo obrigatório não preenchido ('+aStruct[nX][CAMPO_STRUCT]+')')
				lOk := .F.
			EndIf
		EndIf
		
	Next nX	
	
Return lOk

//---------------------------------------------------------------------
/*/{Protheus.doc} validBusiness
Método que valida a regra de negócio. Deve ser implementado na classe
filha.

@author Felipe Nathan Welter
@protected
@since 14/02/2012
@version P12
@return .T. Fixo.
@obs Metodo deve ser implementado na classe filha.
/*/
//---------------------------------------------------------------------
METHOD validBusiness() CLASS NGGenerico
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} setValidationType
Método que permite definir os tipos de validação a ser realizada pela
classe filha.

@author Felipe Nathan Welter
@protected
@param cValidType soma dos tipos de validação (__VALID_OBRIGAT__,
__VALID_UNIQUE__, __VALID_FIELDS__, __VALID_BUSINESS__) ou apenas
a opção __VALID_ALL__ (default) ou __VALID_NONE__.
@since 15/05/2013
@version P12
@return .T. Fixo.
@obs Não se recomenda o uso desse método pela possibilidade de abrir
falhas em validacoes e inconsistencia na base de dados. Seu uso é restrito
a classes não-cadastrais.
/*/
//---------------------------------------------------------------------
METHOD setValidationType(cValidType) CLASS NGGenerico
	::cValidType := cValidType
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} Free
Método que elimina o objeto da memória.

@author Felipe Nathan Welter
@since 14/02/2012
@version P12
@return Nil Sem retorno.
@sample oObj:Free()
/*/
//---------------------------------------------------------------------
METHOD Free() CLASS NGGenerico
	Self := Nil
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} setAlias
Método que identifica a alias que será utilizada, carregando estrutura
inteira da tabela.

@param cAlias Alias a ser carregado na estrutura.
@param aUseFields [opcional, default={}] Campos a considerar no carregamento.
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@protected
@since 22/06/2012
@version P12
@return Nil Sem retorno.
/*/
//---------------------------------------------------------------------
METHOD setAlias(cAlias,aUseFields) CLASS NGGenerico
Return ::oStruct:SetAlias(cAlias,aUseFields)

//---------------------------------------------------------------------
/*/{Protheus.doc} setValue
Carrega conteúdo para um campo na classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return Nil Sem retorno.
@sample oObj:setValue("CAMPO",xConteudo)
/*/
//---------------------------------------------------------------------
METHOD setValue(cField,xValue) CLASS NGGenerico
	::lIsValid := .F.
	::oStruct:setValue(cField,xValue)
Return Nil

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
     de validação de contador na 'alteração' de um registro de histórico
     de movimentação de bens (TPN) sendo que não é possível alterá-lo.
/*/
//---------------------------------------------------------------------
METHOD setUniqueField(cField) CLASS NGGenerico
Return ::oStruct:setUniqueField(cField)

//---------------------------------------------------------------------
/*/{Protheus.doc} ableInteg
Configura array de integrações da classe (::aInteg) que servirá pra informar
quais tipos de integrações que o objeto deverá executar no processo
de persistência de dados na base.

Integer ::aInteg[x][1]: Define id da integração
Boolean ::aInteg[x][2]: Liga/Desliga processo de Integração

@param Integer nIdInt: id integração ( 1 = Mensagem única,2 = Pims )
@param Boolean lAble: liga/desliga integração relacionado ao id
@author André Felipe Joriatti
@since 19/07/2013
@version P11
@return Nil
@sample oObj:ableContador( 1,.T. )
/*/
//---------------------------------------------------------------------

Method ableInteg( nIdInt, lAble ) Class NGGenerico

	Local nPos := 0

	nPos := aScan( ::aInteg,{ |x| x[1] == nIdInt } )
	If nPos > 0
		::aInteg[nPos][2] := lAble
	EndIf
	
Return Nil

/*********************************************************************/
/*///////////////////////////////////////////////////////////////////*/
/*                         FUNCOES AUXILIARES                        */
/*///////////////////////////////////////////////////////////////////*/
/*********************************************************************/

Static Function fGetPK(cAlias,oObj)
	
	Local nX, nIndex, aPK, cKey := ''
	Local aAlias  := oObj:oStruct:GetAlias()
	Local aMemory := oObj:oStruct:GetMemory()
	Local aStruct := oObj:oStruct:GetStruct()
	Local aIndex  := oObj:oStruct:GetIndex()
	
	//localiza chave primaria da tabela
	nAlias := aSCan(aAlias,{|x| x == cAlias})
	nIndex := aScan(aIndex,{|x| x[1] == aAlias[nAlias]})
	aPK := StrTokArr(aIndex[nIndex,2][1],'+')
	
	//monta o indice do registro em memoria para pesquisa
	cKey := ''
	For nX := 1 To Len(aPK)
		//deixa apenas o campo, remove as funcoes DTOS() e outras do indice
		nMemory := aScan(aMemory,{|x| x[FIELD_MEMORY] == AllTrim(StrTran(SubStr(aPK[nX], At('(',aPK[nX])+1) ,')','')) })
		cValue := If(ValType(aMemory[nMemory,VALUE_MEMORY]) == "D",DTOS(aMemory[nMemory,VALUE_MEMORY]),aMemory[nMemory,VALUE_MEMORY])
		cKey += cValue
	Next nX
	
Return cKey