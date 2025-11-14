// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Model
// Fonte  : mvcModel - Definição básica da classe modelo
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMVCMod.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCModel
Definição da classe para definição de modelos.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCModel from MVCObject
  data FPkFields
  
  data Alias       as property
  data Controller  as property
  data Name        as property
  data DAO         as property
  data FieldsMap   as property
  data Rules       as property
  data Relations   as property
  data State       as property
  data Operation   as property
  data Collections as property
  data Singleton   as property
  data FilterList  as property

  data FFilters
  data FEdit 
  data FModified
  data FModels
  
  data FErrors
	
	method mvcModel(aoDAO) constructor
	method _endmvcModel()
	method _new() constructor
                            
  method newRecord()
  method editRecord()
  method deleteRecord()
  method refresh()

  method seekByPk()
  method getByPk()

  method beginEdit()
  method endEdit()
  method getDataCollection()
  method beginFilter()
  method addFilter()
  method endFilter()
  method isSingleton()
  method setValue()
  method getValue()
  method getField()
  method isValid()
  method getErrors()

  method addAliasModel()  
  method getModelByAlias()
  method createDAO()
 
  method syncDAO()
  method seek()
  method doNavigation()
  method updFromDAO()
  method doProcOper()
  method canDelete()
  method clearFilter()
  method setFilter()
  method addFilters()  

  method getPkFields()
  method eof()
  method goFirst()
  method goNext()
  
  method _next()
  
  method addError()
  method serialize()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} mvcModel
Inicializa uma nova instância de definição de modelo.

@author    0548 - Alan Cândido
@version   P11 
@since	   15/07/2009
@return    Instância do objeto
@paramater aoDAO, "interface" de acesso a dados       
@see       IDAO
@sample
  local oModel := MVCModel():mvcmodel(IDAOXml():IDAOXml())
/*/
//-------------------------------------------------------------------------------------
method mvcModel(acName) class mvcModel

 paramtype 0 var acName as character
     
 ::MVCObject()
  aAdd(::FClassesName, "MVCMODEL")
 
 ::FName := upper(acName)
 ::FFieldsMap := MVCFldsMap():MVCFldsMap()
 ::FCollections := MVCCollectionList():MVCCollectionList(self)
 ::FSingleton := .F.
 ::FModels := {}
 ::FFilterList := MVCFilterList():MVCFilterList()
 ::FErrors := {}

 ::FRules := BIFWList():BIFWList()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endmvcModel
Finaliza o objeto.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
  ...
  oModel:_end()
  oModel := nil
/*/
//-------------------------------------------------------------------------------------
method _endMVCModel() class MVCModel
                            
 ::FDAO := nil
  
 release object ::FFieldsMap
 release object ::FCollections
 release object ::FRules
 
 ::_endMVCObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getFilterList
Recupera a propriedade FilterList

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getFilterList() class MVCModel 
  
  if ::FFilterList:childCount() == 0
    ::addFilters()
  endif
    
return ::FFilterList

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getFieldsMap
Recupera a propriedade FieldsMap

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
@sample
/*/
//-------------------------------------------------------------------------------------
method getFieldsMap() class MVCModel 

return ::FFieldsMap

method getDAO() class MVCModel 

return ::FDAO

method setDAO(aoValue) class MVCModel 

  ::FDAO := aoValue
  ::FFieldsMap:setDAO(aoValue)
  
return
  
method getOperation() class MVCModel 

return ::FOperation

method setOperation(acValue) class MVCModel 

  paramtype 0 var acValue as character
  
  ::FOperation := acValue
  
return  

/* ----------------------------------------------------*/

method setCollections(acID, aaFieldsKey, acModel) class MVCModel

return ::FCollections:addCollection(acID, aaFieldsKey, acModel, self)

method getCollections(acID) class MVCModel

return ::FCollections:getCollection(acID)
      
method getDataCollection(acID) class MVCModel
  local aInfo := nil, oModel, nInd

  paramtype 0 var acID as character

  aInfo := ::getCollections(acID)
  
  if valType(aInfo) == "A"
    oModel := aInfo[3]
    nLen := len(aInfo[2])
    oModel:beginFilter()
    for nInd := 1 to nLen
      oModel:addFilter(aInfo[2, nInd])
    next
    oModel:endFilter()
  endif
  
return oModel
      
method beginFilter() class MVCModel
  
  ::FFilters := {}
  
return

method addFilter(acFilter) class MVCModel

  paramtype 0 var acFilter as character
  
  if valType(::FFilters) == "U"
    RAISE ERROR "FILTER_NOT_INIT" MESSAGE STR0001 + " 'beginFilter'" //"Para adicionar filtros deve-se inicia-lo chamando:"
  endif

  aAdd(::FFilters, acFilter)

return
  
method endFilter() class MVCModel

  if valType(::FFilters) == "U"
    RAISE ERROR "FILTER_NOT_INIT" MESSAGE STR0001 + " 'beginFilter'" //"Para adicionar filtros deve-se inicia-lo chamando:"
  endif

  ::FDAO:setFilter(bifwConcatWSep(".and.", ::FFilters))

return !::FDAO:eof()

method getSingleton() class MVCModel 

return ::FSingleton

method setSingleton(anValue) class MVCModel 

  ::FSingleton := anValue
  
return

method isSingleton() class MVCModel 

return ::FSingleton

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} beginEdit
Inicia a edição dos valores dos campos.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method beginEdit() class MVCModel
  
  ::FEdit := .t.
  ::FModified := .f.
  ::FErrors := {}
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} endEdit
Finaliza a edição dos valores dos campos.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method endEdit(alValid) class MVCModel
  local lRet := .f.
  
  paramtype 0 var alValid as logical optional default .t.

  if ::FEdit
    ::FEdit := .f.
    if alValid
      lRet := ::isValid()
    endif  
  else
    aAdd(::FErrors, STR0002) //"Não foi indicado inicio de edição."
  endif

return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getField
Recupera um campo. 

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method getField(acFieldName)  class MVCModel

return ::getFieldsMap():getField(acFieldName)
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setValue
Atualiza o valor de um campo. 

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method setValue(acFieldName, axValue)  class MVCModel
  local oField

  if !::FEdit
    if ::getDAO():isAutoEdit()
      ::beginEdit()         
      ::setOperation(DAO_OPER_AUTO)
    else
      RAISE NOT EDIT MODE
    endif
  endif

  oField := ::getField(acFieldName)
  
  if isNull(oField:getCalcExp())
    if !(oField:getValue() == axValue)
      oField:setValue(axValue)
      oField:setChanged( .T. )
      ::FModified := .t.
    endif
  endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getValue
Recupera o valor de um campo. 

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method getValue(acFieldName) class MVCModel

return ::getField(acFieldName):getValue()
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} isValid
Indica se o modelo é valido (dados e regras de negócio)

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method isValid() class MVCModel
   local oFieldMap := nil
   local oRules    := nil
   local oRule     := nil
   local lAbort    := .F.
   local lRet      := .T.
   local nInd      := 0
   local nLen      := 0


   //Executa validações de campos
   oFieldMap := ::getFieldsMap()
   lRet      := oFieldMap:isValid()

   if !lRet
      aEval( oFieldMap:getErrors(), { |x| aAdd( ::FErrors, x ) } )
   endif

   //Só executa validações de modelo se validações de campos forem executadas com sucesso
   if lRet
      oRules := ::getRules()
      nLen := oRules:childCount()

      for nInd := 1 to nLen
         oRule := oRules:childByPos( nInd )

         if !oRule:execute() 
            lRet := .F.

            if oRule:getAbort()
               exit
            endif
         endif
      next
   endif

return lRet
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getErrors
Recupera as mensagens de erros dos validadores.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method getErrors() class MVCModel

return ::FErrors     

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addAliasModel
Adiciona relacionamentos a modelos para validações

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method addAliasModel(acAlias, acModel) class MVCModel
  local nPos := -1
  
  paramtype 0 var acAlias as character
  paramtype 1 var acModel as character
                                               
  acModel := upper(acModel)
  acAlias := upper(acAlias)
  nPos := ascan(::FModels, {|x| x[1] == acAlias })

//DBSETNICKNAME   
  if nPos == 0
    aAdd(::FModels, { acAlias, acModel, nil })
    nPos := len(::FModels)
  else
    if !(::FModels[nPos, 2] == acModel)
      ja_existe_alias_com_esse_nome()
    endif  
  endif
  
return nPos

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addAliasModel
Adiciona relacionamentos a modelos para validações

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method getModelByAlias(axAlias) class MVCModel
  local nPos := -1
  
  paramtype 0 var axAlias as character, numeric

  if valType(axAlias) == "C"
    axAlias := upper(axAlias)
    nPos := ascan(::FModels, {|x| x[1] == axAlias })
  else
    nPos := axAlias
  endif
       
  if isNull(::FModels[nPos, 3])
    ::FModels[nPos, 3] := biGetModel(::FModels[nPos, 2], ::FModels[nPos, 1]) 
  endif
    
return ::FModels[nPos, 3]

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} syncDAO
Sincroniza o DAO com o modelo

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method syncDAO() class MVCModel

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} seek
Posiciona em um registro, utilizando indice.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method seek(anIndex, aaKeyData, alSoftseek) class MVCModel
  
return ::getDAO():seek(anIndex, aaKeyData, alSoftseek)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doNavigation
Posiciona em um registro, utilizando a navegação.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method doNavigation(anDirection, anSkips, anRowsPage) class MVCModel
  local aRet := {}, nRecs := anSkips, oDAO := ::getDAO(), nDesl := 1
  local oFldsMap := ::getFieldsMap()

  if anDirection == DAO_FIRST
    oDAO:goFirst()
  elseif anDirection == DAO_LAST
    oDAO:goLast()
  endif
  
  if nRecs < 0
    nDesl := -1
  endif
  
  if anRowsPage == 1
    if anDirection == DAO_SKIP
      oDAO:moveTo(DAO_SKIP, nDesl)
    endif  
    ::updFromDAO()
    aAdd(aRet, oFldsMap:asArray())  
  else
    if anDirection == DAO_LAST
      oDAO:moveTo(DAO_SKIP, -int(anRowsPage*0.7))
    endif  
    while anRowsPage > 0 
      if oDAO:eof() .or. oDAO:bof()
        exit
      endif
      ::updFromDAO()
      aAdd(aRet, oFldsMap:asArray())  
      anRowsPage--
      oDAO:moveTo(DAO_SKIP, nDesl)
    enddo
    oDAO:moveTo(DAO_SKIP, -nDesl)
  endif
  
return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} updFromDAO
Atualiza os dados em mémoria a partir do DAO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method updFromDAO() class MVCModel

return ::getFieldsMap():updFrom(::getDAO())

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getController
Recupera o controle

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method getController() class MVCModel

return ::FController

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setController
Recupera o controle

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method setController(aoController) class MVCModel

  ::FController := aoController
  
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newRecord
Inicializa novo registro

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method newRecord(aaInitValues) class MVCModel

  ::setOperation(DAO_OPER_INSERT)

return ::getFieldsMap():newRecord(aaInitValues)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} editRecord
Inicializa novo registro

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method editRecord() class MVCModel

  ::setOperation(DAO_OPER_UPDATE)

return ::refresh()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} deleteRecord
Inicializa novo registro

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method deleteRecord() class MVCModel

  ::setOperation(DAO_OPER_DELETE)

return ::refresh()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} refresh
Inicializa novo registro

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method refresh() class MVCModel
 
return ::getFieldsMap():updFrom()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getModel
Recupera o nome do modelo

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method getName() class MVCModel

return ::FName

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getAlias
Recupera o apelido do modelo

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method getAlias() class MVCModel

return iif(isNull(::FAlias), ::FName, ::FAlias)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setAlias
Ajusta o apelido do modelo

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method setAlias(acValue) class MVCModel

  ::FAlias := upper(acValue)

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doProcOper
Efetia a operação

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method doProcOper() class MVCModel
  local cOper := ::getOperation()
  local lRet := .t.
  local lDaoError := .F.
  
  if cOper == DAO_OPER_QUERY
  elseif cOper == DAO_OPER_INSERT
    lRet := ::getDAO():append(::getFieldsMap())
    lDaoError := !lRet
  elseif cOper == DAO_OPER_UPDATE
    if ::seekByPk()
      lRet := ::getDAO():update(::getFieldsMap())
      lDaoError := !lRet
    else
      lRet := .F.
      aAdd( ::FErrors, STR0003 ) //"Registro não encontrado para alteração."
    endif  
  elseif cOper == DAO_OPER_DELETE
    if ::seekByPk()
      lRet := ::getDAO():delete()
      lDaoError := !lRet
    else
      lRet := .F.
      aAdd( ::FErrors, STR0004 ) //"Registro não encontrado para exclusão."
    endif  
  elseif cOper == DAO_OPER_AUTO
    if ::seekByPk()
      lRet := ::getDAO():update(::getFieldsMap())
    else  
      lRet := ::getDAO():append(::getFieldsMap())
    endif
    lDaoError := !lRet
  else     
    RAISE INVALID PARAM "::getOperation()" MESSAGE "::getOperation() " + STR0005 //"Retornou valor inesperado"
  endif

  if lRet
    ::setOperation(DAO_OPER_QUERY)
  endif
  
  if lDaoError 
     aAdd( ::FErrors, ::getDAO():getMsg() )
  endif
  
return lRet

//-------------------------------------------------------------------------------------
method addError(acCodeError, acMsgError) class MVCModel

   paramtype 0 var acCodeError as character
   paramtype 1 var acMsgError as character

   aAdd( ::FErrors, { acCodeError, acMsgError } )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} canDelete
Valida se o registro pode ou não ser removido

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method canDelete() class MVCModel //TODO: Implementar procedimento

return .t.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} seekByPk()
Posiciona o DAO utilizando a chave-primaria

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method seekByPk(aaValues) class MVCModel
  local oIdxDef
  local nInd, nLen, aFlds, aTarget := {}
  local lRet := .f.
               
  if ::getDAO():instanceOf("IDAOMemory")
    lRet := ::getDAO():recCount() > 0
  else
    oIdxDef := ::getDAO():getIndexes():childByPos(1)
    if oIdxDef:getPrimary()
      aFlds := oIdxDef:getFieldList()
      nLen := len(aFlds)
      for nInd := 1 to nLen
        if isNull(aaValues)
          aAdd(aTarget, ::getValue(aFlds[nInd]:getName()))
        else  
          aAdd(aTarget, aaValues[nInd])
        endif
      next
      lRet := ::seek(1, aTarget, .f.)
    endif   
  endif
  
return lRet

method getByPk(aaValues) class MVCModel
  local lRet := ::seekByPk(aaValues)

  if lRet
    ::updFromDAO()
  endif
    
return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} clearFilter
Limpa filtro do DAO

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method clearFilter() class MVCModel

  ::getDAO():clearFilter() 
  ::updFromDAO()

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} applyFilter
Aplica filtro no DAO

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method setFilter(acbExp) class MVCModel

  ::getDAO():setFilter(acbExp)
  ::updFromDAO()
  
return

method addFilters() class MVCModel

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} eof
Verifica se acabou os dados ou não

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method eof() class MVCModel
  
return ::getDAO():eof()
      

method _next() class MVCModel

  ::doNavigation(DAO_SKIP, 1, 1)

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPkFields
Recupera a lista de campos da chave primária

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method getPkFields() class MVCModel
  local oIdxDef

  if isNull(::FPkFields)
    oIdxDef := ::getDAO():getIndexes():childByPos(1)
    ::FPkFields := {}
    if oIdxDef:getPrimary()
      aEval(oIdxDef:getFieldList(), {|x| aAdd(::FPkFields, x:getName())}) 
    endif
  endif

return ::FPkFields

//-------------------------------------------------------------------------------------
method getRules() class MVCModel

return ::FRules

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} createDAO
Inicializa o DAO

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method createDAO(acDAOName, acAlias) class MVCModel
  local oRet, oAppMan

  if !isNull(::FDAO)
    raise error "ALREADY_DEFINED" message "DAO is already defined"
  endif

  oAppMan := biGetApp()
  oRet := oAppMan:getDAO(acDAOName, acAlias)

  ::setDAO(oRet)
    
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} goNext
Movimenta ao proximo registro

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method goNext() class MVCModel
  
return ::_next()


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} goFirst
Movimenta ao primeiro registro

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method goFirst() class MVCModel

return ::getDAO():goFirst()


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCModel

return

method serialize(aaObjList) class MVCModel

  if ::FEdit
    if ::getDAO():isAutoEdit()
      if ::endEdit()     
        ::doProcOper()
      endif  
    else
      RAISE PENDDING OPERATION
    endif
  endif

return _Super:serialize(aaObjList)

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcModel()

  if .f.
    _mvcModel()
  endif  

return