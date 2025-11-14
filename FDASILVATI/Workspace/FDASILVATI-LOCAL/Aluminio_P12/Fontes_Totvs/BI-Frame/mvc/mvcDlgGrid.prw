// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : MVCDlgGrid
// Fonte   : MVCDlgGrid - Definição de 'Dialog View' com botões OK/Cancel pré-definidos
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgGrid
Definição de 'Dialog View' com botões OK/Cancel pré-definidos

@author    0548 - Alan Cândido
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCDlgGrid from MVCDialog
  data FDataGrid

  method MVCDlgGrid() constructor
	method _new() constructor
  method _endMVCDlgGrid()
  method init()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDialog
Cria uma nova instância de MVCDlgGrid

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
method MVCDlgGrid(cName ) class MVCDlgGrid

   ::MVCDialog(cName )

   aAdd( ::FClassesName, "MVCDLGGRID")

return

method init() class MVCDlgGrid
  local oButton, oWidgetsMap, nInd

  _Super:init()

  oWidgetsMap := ::getWidMap()

	oWidget	:= oWidgetsMap:newWidget("WNavigator", "_TOPBAR")
  oWidget:setParent(self)
  oWidget:setController(::getController())

	oWidget	:= oWidgetsMap:newWidget("WPanelButton", "_BOTBAR")
  oWidget:setParent(self)

	::FDataGrid := oWidgetsMap:newGrid( "_DATAGRID" )
	::FDataGrid:setAlign(VW_ALIGN_ALLCLIENT)
  ::FDataGrid:setParent(self)

  ::FDataGrid:addAction('editable.png', EV_EDIT_RECORD)
  ::FDataGrid:addAction('excluir.png', EV_DELETE_RECORD)
  
  ::addCapture( NC_NAVIGATION , {|notify| ::FDataGrid:setData(notify:getParam()) })
  ::FDataGrid:addCapture( NC_CHANGE_DATA, {|notify| ::FDataGrid:dispatch(EV_NAVIGATION, { DAO_FIRST, 0, 10 } ) })

  if ::getAutoMap()
    oFieldsMap := ::getController():getFieldsMap()
    nLen :=  oFieldsMap:childCount()
    for nInd := 1 to nLen 
      oField := oFieldsMap:childByPos(nInd)
      if oField:getType() $ "DL"
        nColAlign := VW_GRDALIGN_CENTER
      elseif oField:getType() == "N"
        nColAlign := VW_GRDALIGN_RIGHT
      else
        nColAlign := VW_GRDALIGN_LEFT
      endif                        
      cCB := "{|nRow,aData| aData[nRow, " + bifwStr(nInd) + "] }"
      ::FDataGrid:addColumn( &(cCB), oField:getName(), oField:getLen(), "", nColAlign, .f. ) 
    next
//    oWidgetsMap:getWidget("_TOPBAR"):setRowsPage(15) //TODO: definir constante e/ou configuração
  endif  

  ::dispatch(EV_NAVIGATION, { DAO_FIRST, 0, 10 } )
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCDlgGrid
Destrói o objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCDlgGrid() class MVCDlgGrid

  ::FDataGrid := nil
  ::_endMVCDialog()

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
method _new() class MVCDlgGrid

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCDlgGrid()

   if .f.
      _MVCDlgGrid()
   endif   

return