// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Controller
// Fonte  : mvcController - Definição básica da classe controller
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

#define IDX_PROP_NAME    1
#define IDX_PROP_TYPE    2
#define IDX_PROP_CHANGE  3
#define IDX_PROP_VALUE   4


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCController
Definição da classe para definição de controladores.

@author   0548 - Alan Cândido
@version  P11
@since    15/07/2009

/*/
//-------------------------------------------------------------------------------------
class MVCController from MVCObject
  data FCallback
	data FConfigViews
	data FCaptures

	data Name        as property
	data ModelName   as property
	data ViewName    as property
	data CRUDName    as property
	data WizardName  as property
	data Model       as property

	data FPropList
	data FLastLK
	data FView

	method MVCController() constructor
	method _new() constructor
	method _endMVCController()

	method getFieldsMap()
	method dispatch()
	method sendNotify()
	method notify()

	method evCloseView(oEvent)
	method evNavigation(oEvent)
	method evNewRecord(oEvent)
	method evChangeData(oEvent)
	method evEditRecord(oEvent)
	method evDeleteRecord(oEvent)
	method evRefresh(oEvent)
	method evSaveData(oEvent)
	method evSaveAddData(oEvent)
	method evDeleteData(oEvent)
	method evApplyFilter(oEvent)
	method evSendData(aoEvent)
	method evUpdModel(aoEvent)
	method evChangePage(aoEvent)
	method evLookup(aoEvent)
	method evSetLookup(aoEvent) 
	
	method sendData()

	method getView()
	method getViewCollection()
	method getViewLookup()
	method defProperty()
	method setPropValue()
	method getPropValue()
  method getPresentation()
  method newPresentation()

  method addCapture()
  method addCallback()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCController
Inicializa uma nova instância de definição do controlador.

@author    0548 - Alan Cândido
@version   P11
@since     15/07/2009
@return    Instância do objeto
@paramater aoDAO, "interface" de acesso a dados
@see       IDAO
@sample

/*/
//-------------------------------------------------------------------------------------
//method MVCController(acID, acModelName, acViewName, acCRUDName, acWizardName) class MVCController
method MVCController(acID) class MVCController

	paramtype 0 var acID         as character

	::MVCObject()
	aAdd(::FClassesName, "MVCCONTROLLER")

	::FName     := acID
	::FPropList := BIFWProps():BIFWProps(self)
	::FCaptures := {}
	::FCallback := {}
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCController
Finaliza o objeto.

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
@sample
	...
	oModel:_end()
	oModel := nil
/*/
//-------------------------------------------------------------------------------------
method _endMVCController() class MVCController

	if !isNull(::FView)
	  biDelView(::FView)
  endif

	if !isNull(::FModel)
	  biDelModel(::FModel)
  endif
    
	::FModelName := nil
	::FViewName := nil
	::FModel := nil
	::FView := nil
	::FConfigViews := nil
  ::FPropList := nil
	::FCaptures := nil
	::FCallback := nil

	::_endMVCObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getModel
Recupera a instancia do modelo.

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getModel() class MVCController

	if isNull(::FModel)
		::FModel := biGetModel(::getModelName())
		::FModel:setController(self)
	endif

return ::FModel

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getView
Recupera a instancia da view atual.

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
@sample
/*/
//-------------------------------------------------------------------------------------
method getView() class MVCController

  if isNull(::FView)
    ::FView := biGetView(::getViewName(), self)
  endif  

return ::FView 

method getModelName() class MVCController

return ::FModelName

method getViewName() class MVCController

return ::FViewName

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getFieldsMap
Recupera o mapa de campos.

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method getFieldsMap() class MVCController
	local oModel := ::getModel()

return oModel:getFieldsMap()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evCloseView
Processa o evento EV_CLOSE_VIEW

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009

/*/
//-------------------------------------------------------------------------------------
method evCloseView(aoEvent) class MVCController
  local oPresentation := ::getPresentation()
  
  oPresentation:close(aoEvent:getParam())

	if wiIsWeb() 
	  if oPresentation:instanceOf("MVCPANEL")
	    if oPresentation:getWithTagForm()
	      ::getView():removePresentation(oPresentation)
	      oPresentation := oPresentation:getParent()
      endif
    endif
    ::getApp():addFree(oPresentation)
  endif
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evNavigation
processa o evento EV_NAVIGATION

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evNavigation(aoEvent) class MVCController
	local aRet := {}, aParams := aoEvent:getParam()

	aRet := ::getModel():doNavigation(aParams[1], aParams[2], aParams[3])
                          
  ::sendNotify(aoEvent:getView(), NC_NAVIGATION, aRet)
  ::sendNotify(::getView(), NC_STATUS_MSG, "")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evNewRecord
processa o evento EV_NEW_RECORD

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evNewRecord(aoEvent) class MVCController
	local oView := ::getView(), oPresentation
	local aParams := aoEvent:getParam()

	if !isArray(aParams)
	  aParams := { nil, nil }
	elseif len(aParams) < 2
	  aAdd(aParams, nil)
	endif  

	if ::getModel():newRecord(aParams[1])
    ::sendNotify(oView, NC_STATUS_MSG, "")
		if !empty(::getWizardName() )
			oPresentation := ::getView():getPresentation(::getWizardName(), aParams[2])
		elseif !empty(::getCRUDName() )
			oPresentation := ::getView():getPresentation(::getCRUDName(), aParams[2])
		endif
    ::sendNotify(oPresentation, NC_CHANGE_DATA)
		oPresentation:activate()
//      oPresentation:_end() //TODO: Verificar o encerramento
    oPresentation := NIL
	else
    ::sendNotify(oView, NC_STATUS_MSG, "Falha na inicialização de 'NOVO REGISTRO'")
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evSendData
processa o evento EV_SEND_DATA

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evSendData(aoEvent) class MVCController
  local cMsg := ""

  if ::sendData(aoEvent, .t. )
    ::sendNotify(aoEvent:getSourceObject(), NC_DATA_OK)
    ::sendNotify(aoEvent:getSourceObject():getView(), NC_CHANGE_DATA)
  	cMsg := "Operação efetuada com sucesso"
 	else
  	cMsg := "Dados inválidos"
    ::sendNotify(aoEvent:getSourceObject(), NC_DATA_ERROR, ::getModel():getErrors() )
 	endif

  ::sendNotify(aoEvent:getSourceObject():getView(), NC_STATUS_MSG, cMsg)

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evUpdModel
processa o evento EV_UPD_MODEL

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evUpdModel(aoEvent) class MVCController

  ::sendData(aoEvent, .f.)
 
  ::sendNotify(aoEvent:getSourceObject(), NC_CHANGE_DATA) //TODO: Pode causar lentidão
  ::sendNotify(aoEvent:getSourceObject(), NC_STATUS_MSG, "")

return 

//-------------------------------------------------------------------------------------
method sendData(aoEvent, alValid) class MVCController
	local oSrcObj    := aoEvent:getSourceObject()
	local oWidMap    := oSrcObj:getWidMap()
	local oModel     := ::getModel()
	local oFldsModel := oModel:getFieldsMap()
	local nLen       := 0
	local nInd       := 0
	local cName      := ""

	oModel:beginEdit()
	
	nLen := oFldsModel:childCount()
	for nInd := 1 to nLen
		cName := oFldsModel:childByPos( nInd ):getName()
		oModel:setValue( cName, oWidMap:getValue( cName ) )  //AQUI
	next

return oModel:endEdit(alValid)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evChangeData
processa o evento EV_CHANGE_DATA

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evChangeData(aoEvent) class MVCController
  
  ::sendNotify(::getView(), NC_CHANGE_DATA)
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evEditRecord
processa o evento EV_EDIT_RECORD

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evEditRecord(aoEvent) class MVCController
	local oSrcObj := aoEvent:getSourceObject()
	local oView := oSrcObj:getView()
	local oModel := ::getModel(), oCRUD
	local aPK :=  { iif(empty(aoEvent:getParam()), oModel:getValue("ID"), aoEvent:getParam()[1]) } //TODO: Usar a lista toda como PK

	if oModel:seekByPk(aPK) 
		oModel:editRecord()
    ::sendNotify(oView, NC_STATUS_MSG, "")
		if !empty(::getCRUDName() ) .and. !empty(aoEvent:getParam())
			oCRUD := ::getView():getPresentation(::getCRUDName())
			::sendNotify(oCRUD, NC_CHANGE_DATA)
			oCRUD:activate()
//      oCRUD:_end() //TODO: Verificar o encerramento
			oCRUD := NIL
		endif
	else
		bifwMsgStop("A solitação não pode ser atendida."+CRLF+"Favor efetuar uma atualização dos dados apresentados")
    ::sendNotify(oView, NC_STATUS_MSG, "Falha na inicialização de 'EDIÇÃO DE REGISTRO'")
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evDeleteRecord
processa o evento EV_DELETE_RECORD

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evDeleteRecord(aoEvent) class MVCController
	local oModel := ::getModel(), oCRUD
	local oView := ::getView()

	if oModel:seekByPk({ aoEvent:getParam()[1] }) //TODO: Usar a lista toda como PK
		oModel:deleteRecord()
    ::sendNotify(oView, NC_STATUS_MSG, "")
		if !empty(::getCRUDName() )
			oCRUD := ::getView():getPresentation(::getCRUDName())
		  ::sendNotify(oCRUD, NC_CHANGE_DATA)
		  ::sendNotify(oCRUD, NC_DELETE_RECORD)
			oCRUD:activate()
//      oCRUD:_end() //TODO: Verificar o encerramento
			oCRUD := NIL
		endif
	else
		bifwMsgStop("A solitação não pode ser atendida."+CRLF+"Favor efetuar uma atualização dos dados apresentados")
		oView:setStatusMsg("Falha na inicialização de 'EXCLUSÃO DE REGISTRO'")
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evRefresh
processa o evento EV_REFRESH

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evRefresh(aoEvent) class MVCController
	local oModel := ::getModel()                

	if oModel:seekByPk({ aoEvent:getParam()[1] }) //TODO: Usar a lista toda como PK
		oModel:refresh()     
	  ::sendNotify(aoEvent:getView(), NC_CHANGE_DATA)
	endif
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evSaveData
processa o evento EV_SAVE_DATA

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evSaveData( aoEvent ) class MVCController
	 local lOk := .T., cMsg := ""
   local oView := aoEvent:getSourceObject():getView()
   
   ::sendNotify(oView, NC_STATUS_MSG, "Processando")
	 lOk := ::sendData( aoEvent )
	 if lOk
			lOk := ::getModel():doProcOper()
	 endif

	 if lOk
      ::sendNotify(aoEvent:getSourceObject(), NC_DATA_OK)
      ::sendNotify(oView, NC_CHANGE_DATA)
	 else
			cMsg := "Dados inválidos ou não modificados"
		  ::sendNotify(aoEvent:getSourceObject(), NC_DATA_ERROR, ::getModel():getErrors() )
	 endif
   ::sendNotify(oView, NC_STATUS_MSG, cMsg)
	 
return lOk

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evDeleteData
processa o evento EV_DELETE_DATA

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evDeleteData(aoEvent) class MVCController
	 local oModel := ::getModel()
	 local oView := aoEvent:getSourceObject()
	 local lOk := .T.

	 lOk := oModel:canDelete()

	 if lOk
			lOk := oModel:doProcOper()
	 endif
		
	 if lOk
			::sendNotify(oView, NC_STATUS_MSG, "Processo finalizado com sucesso")
			oView:close()
	 else                 
  	  ::sendNotify(oView, NC_STATUS_MSG, "Ocorreu uma falha durante o processo")
		  ::sendNotify(aoEvent:getSourceObject(), NC_DATA_ERROR, oModel:getErrors() )
	 endif

return lOk

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evSaveAddData
processa o evento EV_SAVE_ADD_DATA

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evSaveAddData( aoEvent ) class MVCController

	 if ::evSaveData( aoEvent )
			::getView():close()                 //TODO: Melhorar
			::evNewRecord( aoEvent )
	 endif

return

//-------------------------------------------------------------------------------------
method getName() class MVCController

return ::FName

//-------------------------------------------------------------------------------------
method getCRUDName() class MVCController

return ::FCRUDName

//-------------------------------------------------------------------------------------
method setCRUDName(acValue) class MVCController
  
  ::FCRUDName := acValue

return 


//-------------------------------------------------------------------------------------
method getWizardName() class MVCController

return ::FWizardName

//-------------------------------------------------------------------------------------
method setWizardName(acValue) class MVCController

  ::FWizardName := acValue

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dispatch
Trata eventos

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method dispatch(aoSender, anEventCode, axParam) class MVCController
	local oEvent := MVCEvent():MVCEvent(anEventCode, aoSender)
	local nPos

  ::sendNotify(aoSender, NC_STATUS_MSG, "Favor aguardar. Processando...")
	oEvent:setParam(axParam)

  // verifica se há pré-processamento pelo controle
  nPos := ascan(::FCaptures, { |x| x[1] == anEventCode })
  if nPos > 0
	  if !eval(::FCaptures[nPos, 2], oEvent, ::FCaptures[nPos, 3])
	    anEventCode := EV_ABORT_EVENT
	  endif  
  endif
  
	if anEventCode == EV_CHANGE_DATA
		::evChangeData(oEvent)
	elseif anEventCode == EV_CLOSE_VIEW
		::evCloseView(oEvent)     
	elseif anEventCode == EV_NAVIGATION
		::evNavigation(oEvent)
	elseif anEventCode == EV_EDIT_RECORD
		::evEditRecord(oEvent)
	elseif anEventCode == EV_DELETE_RECORD
		::evDeleteRecord(oEvent)
	elseif anEventCode == EV_NEW_RECORD
		::evNewRecord(oEvent)
	elseif anEventCode == EV_REFRESH
		::evRefresh(oEvent)
	elseif anEventCode == EV_SAVE_DATA
		::evSaveData(oEvent)
	elseif anEventCode == EV_DELETE_DATA
		::evDeleteData(oEvent)
	elseif anEventCode == EV_SAVE_ADD_DATA
		::evSaveAddData(oEvent)
	elseif anEventCode == EV_APPLY_FILTER
		::evApplyFilter(oEvent)
	elseif anEventCode == EV_SEND_DATA
		::evSendData(oEvent)
	elseif anEventCode == EV_UPD_MODEL
		::evUpdModel(oEvent)
	elseif anEventCode == EV_CHANGE_PAGE
		::evChangePage(oEvent)
	elseif anEventCode == EV_LOOKUP
		::evLookup(oEvent)
	elseif anEventCode == EV_SET_LOOKUP
		::evSetLookup(oEvent)
	elseif anEventCode == EV_ABORT_EVENT
	else
		evento_desconhecido()
	endif

	oEvent:_end()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} notify()
Envia uma notificação.

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method notify() class MVCController

return

method sendNotify(aoTarget, anNotifyCode, axParams) class MVCController
  local nInd, nLen, aProcs 

  aoTarget:notify(anNotifyCode, axParams)
                       
  nLen := len(::FCallback)
  if nLen > 0
    aProcs := {}
    for nInd := 1 to nLen
      aCallback := ::FCallback[nInd]
      if aCallback[1] == anNotifyCode
        eval(aCallback[3], aCallback[2], self)
        aAdd(aProcs, nInd)
      endif
    next
  
    nLen := len(aProcs)
    for nInd := nLen to 1 step -1
      aDel(::FCallback, aProcs[nInd])
    next
    aSize(::FCallback, len(::FCallback) - nLen)
  endif
  
return
  
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evApplyFilter
Processa o evento EV_APPLY_FILTER

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evApplyFilter(aoEvent) class MVCController
	local oModel := ::getModel()
	local oFilterList := oModel:getFilterList()
	local cFilterName := aoEvent:getParam()
	local oFilter, lChange := .f.

	if cFilterName == "__0" // nenhum
		oModel:clearFilter()
		lChange := .t.
	elseif cFilterName == "__1" // personalizado
		msgStop("Desculpe. Opção ainda não implementada")
	elseif !empty(cFilterName)
		oFilter := oFilterList:getFilter(cFilterName)
		oModel:setFilter(oFilter:getExp())
		lChange := .t.
	endif

	if lChange
		aoEvent:getView():notify(NC_CHANGE_DATA)
	endif

return

//-------------------------------------------------------------------------------------
method getViewCollection( acId ) class MVCController
	 local nPos, aViews, oAux

	 acId := upper( acId )

	 if isNull( ::FConfigViews )
			::ConfigView()
	 endif

	 aViews := ::FConfigViews[IDX_CFG_COLLECTIONS]
	 nPos := aScan( aViews, {|x| x[1] == acId } )

   if aViews[nPos][4]
     oAux := biGetController(aViews[nPos][2])
     oAux := oAux:execCommand(aViews[nPos][3])
   else
     oAux := biGetView( aViews[nPos][2] + ":" + aViews[nPos][3], self )
   endif
     
return oAux

//-------------------------------------------------------------------------------------
method getViewLookup( acId ) class MVCController
	 local nPos, aViews

	 acId := upper( acId )

	 if isNull( ::FConfigViews )
			::ConfigView()
	 endif

	 aViews := ::FConfigViews[IDX_CFG_LOOKUPS]
	 nPos := aScan( aViews, {|x| x[1] == acId } )


return { biGetController(aViews[nPos][2]), aViews[nPos][3] }

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evChangePage
processa o evento EV_CHANGE_PAGE

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evChangePage(aoEvent) class MVCController
  local oView := ::getView()
  local nOldPage := aoEvent:getParam()[1]
  local nNewPage := aoEvent:getParam()[2]

	oView:notify(NC_CHANGE_PAGE, { nOldPage, nNewPage })

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evLookup
processa o evento EV_LOOKUP

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evLookup(aoEvent) class MVCController
	local oLookupDef := aoEvent:getSourceObject():getLookupDef()
	local aLookup := ::getViewLookup(oLookupDef:getTargetModel()) //TODO: Melhorar a estrurura lookup toda
	local bCmd := &("{|c, oDef| c:execCommand('" + aLookup[2] + "', oDef)}")

	eval(bCmd, aLookup[1], aoEvent:getSourceObject())

	::FLastLK := nil

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} evSetLookup
processa o evento EV_SET_LOOKUP

@author    0548 - Alan Cândido
@version  P11
@since    15/07/2009
@return
/*/
//-------------------------------------------------------------------------------------
method evSetLookup(aoEvent) class MVCController

//::getView():setNewValue(aoEvent:getParam()) 

return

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
method _new() class MVCController

return

method defProperty(acName, acType, axDefault, abChange) class MVCController

return ::FPropList:addProp(acName, acType, axDefault, abChange)
             
method setPropValue(acName, axValue) class MVCController

  ::FPropList:setValue(acName, axValue)
    
return    
  
method getPropValue(acName) class MVCController
  
return ::FPropList:getValue(acName)

method getPresentation(acPresentation, acName, alBeNotified) class MVCController

return ::getView():getPresentation(acPresentation, acName)

method newPresentation(acPresentation) class MVCController

return ::getView():newPresentation(acPresentation)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addCapture
Adiciona códigos de notificações a serem capturados.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method addCapture(anCode, acbAction) class MVCController

	paramtype 0 var anCode as numeric, character
	paramtype 1 var acbAction as character, block
	
	aAdd(::FCaptures, { anCode, acbAction, self } )

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addCallback
Adiciona "callbacks" entre controles

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method addCallback(anCode, aoTargetControl, abAction) class MVCController

	paramtype 0 var anCode as numeric, character
	paramtype 1 var aoTargetControl as object
	paramtype 2 var abAction as block
	
	aAdd(::FCallback, { anCode, aoTargetControl, abAction } )

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCController()

	if .f.
		_MVCController()
	endif

return