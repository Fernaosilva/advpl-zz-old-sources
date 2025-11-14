// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVCDlgCrud
// Fonte   : MVCDlgCrud - Definição de 'Dialog View' com botões OK/Cancel pré-definidos
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifMVCDlgC.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgCrud

@author    0548 - Alan Cândido
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCDlgCrud from MVCPanel
  data state as property

  data FButtonPanel
  data FForDelete

  method MVCDlgCrud() constructor
	method _new() constructor
  method _endMVCDlgCrud()
  method doInit()

  method forDelete()
  method beforeAct() 

  method ncDeleteData()
  method ncDataError()
  method ncDataChange()
  method ncDataOk()

  method execCommand()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgCrud
Cria uma nova instância de MVCDlgCrud

@param       cName nome da janela
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCDlgCrud(cName ) class MVCDlgCrud

   ::MVCPanel(cName )
   aAdd( ::FClassesName, "MVCDLGCRUD" )
   
return

method doInit() class MVCDlgCrud

  ::FButtonPanel := ::getWidMap():newWidget("WPanelButton", "_PANBUTTON", ::getController())
  ::FButtonPanel:setParent(self)

  ::FState := ""

  ::addCapture(NC_DATA_ERROR, { |notify, ctx| ::ncDataError(notify) })
  ::addCapture(NC_DATA_OK, { |notify, ctx| ::ncDataOk(notify) })
  ::addCapture(NC_DELETE_RECORD, { |notify, ctx| ::forDelete() })
  ::addCapture(NC_CHANGE_DATA, { |notify, ctx| ::ncDataChange() })
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCDlgCrud
Destrói o objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCDlgCrud() class MVCDlgCrud

  ::FButtonPanel := nil
  ::_endMVCPanel()

return
                      

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getState
Recupera o 'state' atual

@author   0000 - BI TEAM            
@version  P11
@since    14/09/2009
@return
/*/
//-------------------------------------------------------------------------------------
method getState() class MVCDlgCrud

return ::FState

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setState
Ajusta o 'state' atual

@author   0000 - BI TEAM            
@version  P11
@since    14/09/2009
@return 
/*/
//-------------------------------------------------------------------------------------
method setState(acValue) class MVCDlgCrud
  
   ::FState := acValue
    
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ncDeleteData
Processa a notificação NC_CHANGE_DATA

@author     0548 - Alan Cândido
@version    P11 
@since      15/07/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method ncDeleteData(aoNotify) class MVCDlgCrud
                                              
  bifwMsgStop(STR0001) //"Registro removido com sucesso"
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} forDelete
Prepare para a deleção do registro

@author     0548 - Alan Cândido
@version    P11 
@since      15/07/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method forDelete() class MVCDlgCrud

  ::FForDelete := .t.
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ncDataError
Processamento padrão para a notificação NC_DATA_ERROR

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ncDataError(aoNotify) class MVCDlgCrud

  bifwMsgStop( aoNotify:getParam() )
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ncDataOk
Processamento padrão para a notificação NC_DATA_OK

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ncDataOk(aoNotify) class MVCDlgCrud

  ::dispatch(EV_CLOSE_VIEW, RC_OK)
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ncDataChange
Processamento padrão para a notificação NC_DATA_CHANGE

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ncDataChange(aoNotify) class MVCDlgCrud

  ::getWidMap():values2Widgets()
  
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
method _new() class MVCDlgCrud

return

method execCommand(acCommand, ap1, ap2, ap3, ap4, ap5, ap6, ap7, ap8, ap9, apA) class MVCDlgCrud

return ::getView():execCommand(acCommand, ap1, ap2, ap3, ap4, ap5, ap6, ap7, ap8, ap9, apA)

//-------------------------------------------------------------------------------------
method beforeAct() class MVCDlgCrud
  local oWidgetsShow := ::getWidShow()
  local nInd, nLen

  if ::FForDelete
    call eventButtons({ { "CANCEL", { |event, ctx| ctx:getPresentation():dispatch(EV_CLOSE_VIEW, RC_CANCEL) }, .T. }, ;
                        { "SAVE"  , nil } ,;
                        { "DELETE", { |event, ctx| ctx:getPresentation():dispatch(EV_DELETE_DATA) } } } ) of ::FButtonPanel
  else
    call eventButtons({ { "CANCEL", { |event, ctx| ctx:getPresentation():dispatch(EV_CLOSE_VIEW, RC_CANCEL) }      },;
                        { "SAVE"  , { |event, ctx| ctx:getPresentation():dispatch(EV_SAVE_DATA)             }, .T. },;
                        { "DELETE", nil } } ) of ::FButtonPanel

  endif

  oWidgetsShow := ::getWidShow()
  nLen := oWidgetsShow:childCount()
  for nInd := 1 to nLen
    oWidget := oWidgetsShow::childByPos(nInd)
    if !(oWidget:instanceOf("MVCBUTTON") .or. oWidget:instanceOf("MVCCONTAINER"))
      oWidget:setEnabled(!::FForDelete)
    endif
  next
    
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCDlgCrud()

   if .f.
      _MVCDlgCrud()
   endif   

return