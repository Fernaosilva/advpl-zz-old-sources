// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : mvcLayCol - Layout em colunas
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLayCol
Classe de definição de Layout em colunas

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLayCol from MVCLayout

  method mvcLayCol() constructor
	method _new() constructor

  method layout()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLayCol
Cria uma nova instância de MVCLayCol

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLayCol() class MVCLayCol

   ::MVCLayout()
   aAdd( ::FClassesName, "MVCLAYCOL" )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} layout
Ajusta a posição dos componentes em colunas

@param      nWidth largura
@param      nHeight altura
@param      aWidgets widgets que serão ajustados pelo layout
@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method layout(aoContainer, anColumns) class MVCLayCol
   local nCountWid := 0
   local nMaxWidth := 0
   local nX := 0
   local nY := 0
   local nAuxX := 0
   local nAuxY := 0
   local nLen := 0
   local nCol := 0
   local oWidget := nil
   local nAlign := 0
   local aColSize := {}
   local nWidth := 0
   local nHeight := 0
   local oWidgets := nil
   local aIntPad := {}

   paramtype 0 var aoContainer as object
   paramtype 1 var anColumns   as numeric

   _Super:layout(aoContainer)

   nWidth := aoContainer:getPxWidth()
   nHeight := aoContainer:getPxHeight()
   oWidgets := aoContainer:getWidShow()
   aIntPad := aoContainer:getIntPad() //1top, 2left, 3right, 4bottom

   if anColumns == 0
      anColumns := 1
   endif

   nMaxWidth := nWidth - ::fPadRight - ::fPadLeft - aIntPad[2] - aIntPad[3]

   aSize( aColSize, anColumns )
   aFill( aColSize, int(nMaxWidth / anColumns) )
   aColSize[anColumns] = aColSize[anColumns] + mod(nMaxWidth, anColumns)

   nLen := oWidgets:childCount()   
   
   nX := ::fPadLeft
   nY := ::fPadTop
   
   nAuxX := 0
   nAuxY := 0
   
   nCol := 1

   for nCountWid := 1 to nLen
      oWidget := oWidgets:childByPos(nCountWid)
      nAlign := oWidget:getAlign()
      if !(nAlign  == VW_ALIGN_NONE )
         loop
      endif

      if nCol > anColumns
         nCol := 1
         nX := ::fPadLeft
         nY += nAuxY + VW_LAYOUTCOL_SPACEY

         nAuxY := 0
      endif

      oWidget:setWidth( aColSize[nCol] )

      if oWidget:getPxHeight() == 0
         oWidget:setHeight( VW_WIDGET_HEIGHT )
      endif

      if oWidget:getPxHeight() > nAuxY
         nAuxY := oWidget:getPxHeight()
      endif

      oWidget:setLeft( nX )
      oWidget:setTop( nY )

      nX += aColSize[nCol]

      nCol++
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
method _new() class mvcLayCol

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _mvcLayCol()
   if .F.
      _mvcLayCol()
   endif
return