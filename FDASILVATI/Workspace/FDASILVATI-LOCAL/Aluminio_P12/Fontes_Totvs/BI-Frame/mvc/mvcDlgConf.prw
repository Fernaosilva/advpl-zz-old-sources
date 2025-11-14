// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVCDlgConf
// Fonte   : MVCDlgConf - Definição de 'Dialog View' com botões OK/Cancel pré-definidos
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgConf
Definição de 'Dialog View' com botões OK/Cancel pré-definidos

@author    0548 - Alan Cândido
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCDlgConf from MVCPanel
  data FButtonPanel

  method MVCDlgConf() constructor
	method _new() constructor
  method _endMVCDlgConf()
  method init()

  method ncDataError()
  method ncDataOk()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgConf
Cria uma nova instância de MVCDlgConf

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
method MVCDlgConf(cName ) class MVCDlgConf

   ::MVCPanel(cName )

   aAdd( ::FClassesName, "MVCDLGCONF")

return

method init() class MVCDlgConf

  _Super:init()

  ::FButtonPanel := ::getWidMap():newWidget("WPanelButton", "_PANBUTTON")
  ::FButtonPanel:setParent(self)
  call eventButtons({ { "CANCEL", { |event, ctx| ctx:dispatch(EV_CLOSE_VIEW, RC_CANCEL) } }, ;
                      { "OK", { |event, ctx| ctx:dispatch(EV_SEND_DATA) } }, ;
                      { "CLOSE", nil } } ) of ::FButtonPanel

  ::addCapture(NC_DATA_OK, { |notify| ::ncDataOk(notify) })
  ::addCapture(NC_DATA_ERROR, { |notify| ::ncDataError(notify) })
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCDlgConf()
Destrói o objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCDlgConf() class MVCDlgConf

  ::FButtonPanel := nil
  ::_endMVCPanel()
   
return
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ncDataError
Processamento padrão para a notificação NC_DATA_ERROR

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ncDataError(aoNotify) class MVCDlgConf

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
method ncDataOK(aoNotify) class MVCDlgConf
  
  ::dispatch(EV_CLOSE_VIEW, RC_OK)
  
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
method _new() class MVCDlgConf

return
      
         
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCDlgConf()

   if .f.
      _MVCDlgConf()
   endif   

return