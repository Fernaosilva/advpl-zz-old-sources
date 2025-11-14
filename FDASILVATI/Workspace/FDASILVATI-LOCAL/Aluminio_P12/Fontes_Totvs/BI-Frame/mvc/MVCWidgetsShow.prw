// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCWidgetsShow - Mapa de widgets (componentes visuais)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

#define IDX_ACOORS_TOP     1
#define IDX_ACOORS_LEFT    2
#define IDX_ACOORS_RIGHT   3
#define IDX_ACOORS_BOTTOM  4

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWidgetsShow

Classe para indicação dos 'widgets' que serão apresentados

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCWidgetsShow from BIFWList

	method MVCWidgetsShow() constructor
	method _new() constructor
	method _endMVCWidgetsShow()

	method addWidget()
	method removeWidget()
	method getWidget()
	method widgetCount()
	method setOrder()
	method getOrder()

	method refresh()	
	method render()
	method applyAlign()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWidgetsShow
Método construtor

@param     oOwner Objeto pai                    
@param     oWidgetPai Widget container
@param     oFldsMap Mapa de campos do modelo
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------      
method MVCWidgetsShow() class MVCWidgetsShow

	::BIFWList(.t.)

	aAdd(::FClassesName, "MVCWIDGETSSHOW")
	
  ::FFreeChildren := .F.

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCWidgetsShow()
Método destrutor

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCWidgetsShow() class MVCWidgetsShow
  local nLen, nInd

  nLen := len(::FChildren)
  for nInd := 1 to nLen
    ::FChildren[1]:setParent(nil)
  next

	::_endBIFWList()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addWidget
Adiciona um novo objeto visual

@param     oWidget Objeto visual
@param     cWidgetPai Nome do widget container
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method addWidget( oWidget ) class MVCWidgetsShow

return ::addChild( oWidget )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} removeWidget
Remove um novo objeto visual

@param     oWidget Objeto visual
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    lRet indica se a exclusão foi realizada com sucesso
/*/
//-------------------------------------------------------------------------------------
method removeWidget( oWidget ) class MVCWidgetsShow
 
return ::removeChild( oWidget )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getWidget
Retorna um objeto visual presente no mapa

@param     cName Nome do objeto 
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    oRet Objeto visual solicitado
/*/
//-------------------------------------------------------------------------------------
method getWidget( cName ) class MVCWidgetsShow
	local oRet := nil
	local nPos := 0

	paramtype 0 var cName as character

	cName := upper( cName )
	nPos := ::scan({ |x| cName == x:getName() } )

	if nPos > 0
		oRet := ::childByPos( nPos )
	endif

return oRet  

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} widgetCount()
Retorna a quantidade de widgets

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    nCount Quantidade de widgets adicionados
/*/
//-------------------------------------------------------------------------------------
method widgetCount() class MVCWidgetsShow
return ::childCount()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setOrder()
Ajusta a ordem de apresentacao dos 'widgets'

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    nCount Quantidade de widgets adicionados
/*/
//-------------------------------------------------------------------------------------
method setOrder(aoWidget, anOrder) class MVCWidgetsShow
   local nPos, cName

   paramtype 0 var aoWidget as object
   paramtype 1 var anOrder as numeric

   cName := upper( aoWidget:getName() )
   nPos := ::scan({ |x| cName == upper( x:getName() ) } )

   if nPos > 0
      aDel(::FChildren, nPos)
      aIns(::FChildren, anOrder)
      ::FChildren[anOrder] := aoWidget
   else 
      RAISE NOT FOUND
   endif

return 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setOrder()
Ajusta a ordem de apresentacao dos 'widgets'

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    nCount Quantidade de widgets adicionados
/*/
//-------------------------------------------------------------------------------------
method getOrder(aoWidget) class MVCWidgetsShow
   local nPos, cName
  
   paramtype 0 var aoWidget as object
  
   cName := upper( aoWidget:getName() )
   nPos := ::scan({ |x| cName == upper( x:getName() ) } )

   if nPos == 0
      RAISE NOT FOUND
   endif

return nPos

//-------------------------------------------------------------------------------------
method render() class MVCWidgetsShow
  local nInd, nLen

  nLen := ::widgetCount()
  for nInd := 1 to nLen
    ::childByPos(nInd):render()
  next

return   

//-------------------------------------------------------------------------------------
method refresh() class MVCWidgetsShow
  local nInd, nLen

  nLen := ::widgetCount()
  for nInd := 1 to nLen
    ::childByPos(nInd):refresh()
  next

return

//-------------------------------------------------------------------------------------
method applyAlign() class MVCWidgetsShow
   local nInd := 0
   local nLen := 0
   local oWidGet := nil
   local aCoors := { 0, 0, 0, 0 } //1top, 2left, 3right, 4bottom
   local aAllClient := {}

   local nAlign := 0

   nLen := ::widgetCount()
   for nInd := 1 to nLen
      oWidGet := ::childByPos(nInd)    
          
      nAlign := oWidGet:getAlign()

      if nAlign  == VW_ALIGN_ALLCLIENT
        aAdd( aAllClient, oWidGet )
        loop
      elseif !oWidGet:getVisible()
        loop
      endif  

      do case
         case nAlign  == VW_ALIGN_TOP
            oWidGet:setTop( aCoors[ IDX_ACOORS_TOP ] )
            oWidGet:setLeft( aCoors[ IDX_ACOORS_LEFT ] )
            oWidGet:setRight( aCoors[ IDX_ACOORS_RIGHT ] )

            aCoors[ IDX_ACOORS_TOP ] += oWidGet:getPxHeight()

         case nAlign  == VW_ALIGN_BOTTOM
            oWidGet:setBottom( aCoors[ IDX_ACOORS_BOTTOM ] )
            oWidGet:setLeft( aCoors[ IDX_ACOORS_LEFT ] )
            oWidGet:setRight( aCoors[ IDX_ACOORS_RIGHT ] )

            aCoors[ IDX_ACOORS_BOTTOM ] += oWidGet:getPxHeight()

         case nAlign  == VW_ALIGN_LEFT
            oWidGet:setTop( aCoors[ IDX_ACOORS_TOP ] )
            oWidGet:setLeft( aCoors[ IDX_ACOORS_LEFT ] )
				oWidGet:setBottom( aCoors[ IDX_ACOORS_BOTTOM ] )

            aCoors[ IDX_ACOORS_LEFT ] += oWidGet:getPxWidth()

         case nAlign  == VW_ALIGN_RIGHT
            oWidGet:setTop( aCoors[ IDX_ACOORS_TOP ] )
            oWidGet:setRight( aCoors[ IDX_ACOORS_RIGHT ] )
				oWidGet:setBottom( aCoors[ IDX_ACOORS_BOTTOM ] )

            aCoors[ IDX_ACOORS_RIGHT ] += oWidGet:getPxWidth()

         case nAlign  == VW_ALIGN_NONE

      endcase
   next

   nLen := len( aAllClient )
   for nInd := 1 to nLen
      oWidGet := aAllClient[ nInd ]

      oWidget:setTop( aCoors[ IDX_ACOORS_TOP ] )
      oWidget:setLeft( aCoors[ IDX_ACOORS_LEFT ] )
      oWidget:setRight( aCoors[ IDX_ACOORS_RIGHT ] )
		oWidget:setBottom( aCoors[ IDX_ACOORS_BOTTOM ] )
   next   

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
method _new() class MVCWidgetsShow

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCWidShow()
	if .F.
		_MVCWidShow()
	endif  
return