// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : mvcDlgWizard
// Fonte  : MVCDlgWizard - Definição de 'Dialog View' tipo "wizard"
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgWizard
Definição de 'Dialog View' tipo "wizard"

@author    0548 - Alan Cândido
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCDlgWizard from MVCContainer

	data FButtonPanel
	data FBtnCancel
	data FBtnNext
	data FBtnPrior
	data FBtnFinish
	data FPageArea
	data FPages
	data FDescription
	
	data CurrentPage as property
	
	method MVCDlgWizard() constructor
	method _new() constructor
	method _endMVCDlgWizard()
	method init()
	
	method addPage()
	method ncDataError()
  method beforeAct()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgWizard
Cria uma nova instância de MVCDlgWizard

@param       cName nome da janela
@param       oOwner Owner da nova instância
@param       oContainer container dos objetos visuais
@param       lMapFields Indica se deve haver mapeamento automático model-widget
@param       cCaption título da janela
@param       nTop coordenada vertical superior
@param       nLeft coordenada horizontal esquerda
@param       nWidth largura da janela
@param       nHeight altura da janela
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCDlgWizard(cName) class MVCDlgWizard

  ::MVCContainer(cName)

  aAdd( ::FClassesName, "MVCDLGWIZARD")

  ::FPages := {}             
  ::FCurrentPage := nil

return

method init() class MVCDlgWizard
  local oButton, oWidgetsMap, oPage
  local oPanel

  _Super:init()

  oWidgetsMap := ::getWidMap()
             
  ::FButtonPanel := oWidgetsMap:newPanel( "_PANBUTTON")
  ::FButtonPanel:setHeight( 30 )
  ::FButtonPanel:setAlign( VW_ALIGN_BOTTOM )
  ::FButtonPanel:setParent(self)
	
	::FBtnCancel := oWidgetsMap:newButton( "_BTCANCEL" )
	::FBtnCancel:setCaption("&Cancelar")
	::FBtnCancel:setWidth(80)
	::FBtnCancel:setAlign(VW_ALIGN_RIGHT)
	::FBtnCancel:setParent(::FButtonPanel)
	::FBtnCancel:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:dispatch(EV_CLOSE_VIEW, RC_CANCEL)}, self)

	::FBtnNext := oWidgetsMap:newButton( "_BTNEXT" )
	::FBtnNext:setCaption("&Próximo")
	::FBtnNext:setWidth(80)
	::FBtnNext:setAlign(VW_ALIGN_RIGHT)
	::FBtnNext:setParent(::FButtonPanel)
	::FBtnNext:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:setCurrentPage(ctx:getCurrentPage() + 1) }, self)

	::FBtnPrior := oWidgetsMap:newButton( "_BTPRIOR" )
	::FBtnPrior:setCaption("&Voltar")
	::FBtnPrior:setWidth(80)
	::FBtnPrior:setAlign(VW_ALIGN_RIGHT)
	::FBtnPrior:setParent(::FButtonPanel)
	::FBtnPrior:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:setCurrentPage(ctx:getCurrentPage() - 1)}, self)

	::FBtnFinish := oWidgetsMap:newButton( "_BTFINISH" )
	::FBtnFinish:setCaption("&Finalizar")
	::FBtnFinish:setWidth(80)
	::FBtnFinish:setAlign(VW_ALIGN_RIGHT)
	::FBtnFinish:setParent(::FButtonPanel)
	::FBtnFinish:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:dispatch(EV_CLOSE_VIEW, RC_NO_PROCESS)}, self)

	oPanel := oWidgetsMap:newPanel()
	oPanel:setWidth(180)
	oPanel:setAlign(VW_ALIGN_LEFT)
	oPanel:setParent(self)  

  ::FDescription := oWidgetsMap:newLabel("_LBDESC" )
  ::FDescription:setAlign(VW_ALIGN_BOTTOM)
  ::FDescription:setHeight(0.5)
  ::FDescription:setParent(oPanel)
  ::FDescription:setCaption("")

  ::FBtnPrior:setOrder(4)
  ::FBtnNext:setOrder(3)
  ::FBtnCancel:setOrder(1)
  ::FBtnFinish:setOrder(2)

  ::FPageArea := oWidgetsMap:newPanel( "_PANPAGEAREA")
  ::FPageArea:setAlign( VW_ALIGN_ALLCLIENT )
  ::FPageArea:setParent(self)
  aEval(::FPages, {|x| x:setParent(::FPageArea) } )
  
  ::addCapture(NC_DATA_OK, { |notify| ::dispatch(EV_CLOSE_VIEW, RC_OK) })
  ::addCapture(NC_DATA_ERROR, { |notify| ::ncDataError(notify) })

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCDlgWizard()
Destrói o objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCDlgWizard() class MVCDlgWizard

  ::FButtonPanel := nil
  ::_endMVCContainer()
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addPage
Adiciona uma nova página

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method addPage(aoPage, anPos) class MVCDlgWizard

  paramtype 0 var aoPage as object
  paramtype 1 var anPos as numeric optional default 0

  aAdd(::FPages, nil)
  if anPos == 0
    anPos := len(::FPages)
  else
    aIns(::FPages, anPos)
  endif  
  ::FPages[anPos] := aoPage
  aoPage:setParent(::FPageArea)
    
return aoPage
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ncDataError
Processamento padrão para a notificação NC_DATA_ERROR

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ncDataError(aoNotify) class MVCDlgWizard

  bifwMsgStop("Há erros" + chr(13) + bifwConcatWSep(chr(13), aoNotify:getParam()))
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ncDataOK
Processamento padrão para a notificação NC_DATA_OK

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ncDataOK(aoNotify) class MVCDlgWizard
 
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getCurrentPage
Recupera a propriedade CurrentPage

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getCurrentPage() class MVCDlgWizard
  
return ::FCurrentPage

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setCurrentPage
Ajusta a propriedade CurrentPage

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setCurrentPage(anValue) class MVCDlgWizard
  local cAux, nLast, nOldPage
    
  paramtype 0 var anValue as numeric

  if !::FCurrentPage == anValue 
    nOldPage := ::FCurrentPage
    ::FCurrentPage := anValue
    nLast := len(::FPages)
  
    if ::FCurrentPage < 1 
      ::FCurrentPage := 1
    elseif ::FCurrentPage > nLast
      ::FCurrentPage := nLast
    endif  
       
    cAux := ::FPages[::FCurrentPage]:getDescription()
    if !isNull(cAux)
      ::FDescription:setCaption(cAux)
    else  
      ::FDescription:setCaption("")
    endif
    aEval(::FPages, { |x, i| x:setVisible(i == ::FCurrentPage) } )
                                                 
  	::FBtnCancel:setEnabled(::FCurrentPage <> nLast)
  	::FBtnNext:setEnabled(::FCurrentPage < nLast)
  	::FBtnPrior:setEnabled(::FCurrentPage > 1 .and. ::FCurrentPage < nLast)
  	::FBtnFinish:setEnabled(::FCurrentPage == nLast)

//    if anValue <> 0
//    ::dispatch(EV_CHANGE_PAGE, { nOldPage, ::FCurrentPage })
//    endif  
  endif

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
method _new() class MVCDlgWizard

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} beforeAct
Executa procedimentos antes da ativação

@author     0548 - Alan Cândido
@version    P11 
@since      15/07/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method beforeAct() class MVCDlgWizard

  _Super:beforeAct()
  
  ::setCurrentPage(0)

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCDlgWizard()

   if .f.
      _MVCDlgWizard()
   endif   

return