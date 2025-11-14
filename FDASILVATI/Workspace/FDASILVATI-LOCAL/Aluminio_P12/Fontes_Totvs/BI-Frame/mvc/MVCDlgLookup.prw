// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCDlgLookup - Widget Grid
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgLookup
Componente visual Grid

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCDlgLookup from MVCDialog 
  data FCurrent

  data NewValue as property
  data TargetLk as property

  //Construtor
  method MVCDlgLookup() constructor
	method _new() constructor

  //Destrutor
  method _endMVCDlgLookup()
  method doInit() 
  method doLookupSel()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDlgLookup
Cria uma nova instância de MVCDlgLookup

@param      oOwner objeto pai
@param      oContainer container
@param      cFldType tipo do campo
@param      nFldLen tamanho do campo
@param      nFldDec número de casas decimais
@author     0000 - BI TEAM            
@version    P11
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCDlgLookup( cName ) class MVCDlgLookup

   paramtype 0 var cName as character

   ::MVCDialog( cName )
   aAdd( ::FClassesName, "MVCDLGLOOKUP" )
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCDlgLookup
Finaliza a instância de MVCStatusBar

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCDlgLookup() class MVCDlgLookup

   ::_endMVCDialog()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} init
Inicializa o component

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doInit() class MVCDlgLookup
  local oWidgetsMap, oWidget, oLabel

  oWidgetsMap := ::getWidMap()

  oWidget := oWidgetsMap:newGroup("_TARGET")
  oWidget:setAlign(VW_ALIGN_TOP)
  oWidget:setHeight(50)
  oWidget:setCaption("Atual")
  oWidget:setParent(self)
  
  ::FCurrent := oWidgetsMap:newLblField(, "C", 30, 0, nil, "")
  ::FCurrent:setAlign(VW_ALIGN_LEFT)
  ::FCurrent:setLblAlign(VW_ALIGN_LEFT)
  ::FCurrent:setParent(oWidget)  
  ::FCurrent:setAlign(VW_ALIGN_TOP)

  oWidget  := oWidgetsMap:newWidget("WPanelButton", "_BOTBAR")
  oWidget:setParent(self)
  call eventButtons({ { "OK", { |event,ctx | ctx:doLookupSel() } } , ;
                      { "CLOSE", { |event, ctx| ctx:getPresentation():dispatch(EV_CLOSE_VIEW, RC_NO_PROCESS) } };
  							} ) of oWidget //TODO: executar no contexto web

return                                          

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} lookupSel
Processa a seleção de "lookup"

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doLookupSel() class MVCDlgLookup
  local oWidget := Self:FTargetLk:getParent()
                                  
  if !isNull(::getNewValue())
    oWidget:setValue(::getNewValue())
  endif
  
  ::dispatch(EV_CLOSE_VIEW, RC_OK)

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setTargetLk
Ajusta a propriedade "TargetLk"

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setTargetLk(aoValue) class MVCDlgLookup
  local oWidget

  ::FTargetLk := aoValue

  if !isNull(aoValue)
    oWidget := ::FTargetLk:getParent()
    ::FCurrent:setCaption(oWidget:getCaption())
    ::FCurrent:setValue(oWidget:getValue())
  else
    ::FCurrent:setCaption("<destino não especificado>")
    ::FCurrent:setValue("")
  endif  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getTargetLk
Recupera a propriedade "TargetLk"

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getTargetLk() class MVCDlgLookup

return ::FTargetLk

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setNewValue
Ajusta o novo valor selecionado

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setNewValue(axValue) class MVCDlgLookup

  ::FNewValue := axValue

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} GetNewValue
Recupera o valor selecionado

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getNewValue(axValue) class MVCDlgLookup

return ::FNewValue


// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCDlgLookup()
   if .F.
      _MVCDlgLookup()
   endif
return