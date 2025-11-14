// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCDialogRmt - Definição básica da classe de componentes visuais dialog no remote
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDialogRmt
Definição básica da classe de componentes visuais dialog no remote

@author     0000 - BI TEAM            
@version    P11
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCDialogRmt from MVCDialog

  //Construtor
  method MVCDialogRmt() constructor
	method _new() constructor

  //Destrutor
  method _endMVCDialogRmt()

  //Métodos    
  method doInit()
  method getClient()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDialogRmt
Cria uma nova instância de MVCDialog

@param       oOwner objeto pai
@param       oWidget container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCDialogRmt( cName ) class MVCDialogRmt

   paramtype 0 var cName as character

   ::MVCDialog( cName )
   aAdd(::FClassesName, "MVCDIALOGRMT")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCDialogRmt
Destrói o objeto

@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCDialogRmt() class MVCDialogRmt

   ::_endMVCDialog()
   
return

//-------------------------------------------------------------------------------------
method doInit() class MVCDialogRmt
  local oWidMap := ::getWidMap()
  local oLayer, oLayerBottom
  
  oLayer := oWidMap:newLayer()
  oLayer:setParent(self) 
                                                         
  oLayerBottom := oLayer:enableLayer( LAYER_LAYOUT_SOUTH )
  oLayerBottom:setHeight(23)
  ::FObjBar := oWidMap:newStatusBar("_STATUSBAR")
  ::FObjBar:setParent(self)
  ::FObjBar:setHeight(23)
//  ::FIntPad[4] := ::FIntPad[4] + ::FObjBar:getHeight()
  ::addCapture(NC_STATUS_MSG  , { |notify, ctx| ctx:updStatusMsg(notify, .f.) })
  ::addCapture(NC_STATUS_RESET, { |notify, ctx| ctx:updStatusMsg(notify, .t.) })
  ::addCapture(NC_CHANGE_DATA , { |notify, ctx| ctx:ncChangeData() })

  ::FClient := oLayer:getLayer( LAYER_LAYOUT_CENTER )

return

method getClient() class MVCDialogRmt

return ::FClient

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCDlgRmt()
   if .F.
      _MVCDlgRmt()
   endif
return