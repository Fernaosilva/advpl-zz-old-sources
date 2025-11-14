	// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : HTMGrid
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMGrid
Classe base que representa um componente visual Grid

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMGrid from HTMWidget
  data fBmpsAction

  //Construtor
  method HTMGrid() constructor
	method _new() constructor
  method _endHTMGrid()
   
   method doRender()
   method refresh()
   method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMGrid
Cria uma nova instância de HTMGrid

@param       aoRendered objeto container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMGrid(aoRendered) class HTMGrid

   paramtype 0 var aoRendered as object

   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMGRID")

   ::fBmpsAction := {}

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMGrid
Finaliza a instância de HTMGrid

@param       aoRendered objeto container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMGrid() class HTMGrid

   ::fBmpsAction := nil

   ::_endHTMWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMGrid
   ::refresh()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method refresh() class HTMGrid 
  local nRow, nCol, nRowLen, nColLen, aData := ::FRendered:getData()
  local aCol, aAuxData := {}

  nRowLen := len(aData)   
  if nRowLen > 0
    nColLen := len(aData[1])
  endif  
  for nRow := 1 to nRowLen
    aCol := {}
    for nCol := 1 to nColLen
      aAdd(aCol, ::FRendered:doGetVal(nRow, nCol))
    next
    aAdd(aAuxData, aCol)
  next    
  
  ::getControl():setData(aAuxData)
  _Super:refresh()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMGrid
	local oRendered := ::getRendered()
	local oCol   	:= array(6)
	local nLenAct   := 0
	local nCount    := 0
	local aAuxCol   := {}
	
	::FControl := JQFlexigrid():JQFlexigrid(self)
	
	nLenAct := oRendered:actionCount()
	for nCount := 1 to nLenAct
		aAuxCol := oRendered:getAction( nCount )
		::FControl:AddButton(aAuxCol[1], "", "")
	next
	
	nLen := oRendered:columnCount()
	for nCount := 1 to nLen
		aAuxCol := oRendered:getColumn( nCount )
		
		oCol := BIDshColumnView():BIDshColumnView() //TODO: Não é do dsh é do MVC
		oCol:id 		:= oCol:title 		:= aAuxCol[2]
		oCol:size		:= wiStr2Js(iif(aAuxCol[7] == "M", aAuxCol[3] * 2, aAuxCol[3]))
		oCol:sorteable 	:= "true"
		oCol:searchable	:= "false"
		
		do case
			case aAuxCol[5] == VW_GRDALIGN_LEFT
				oCol:align  	:= "LEFT"
				
			case aAuxCol[5] == VW_GRDALIGN_CENTER
				oCol:align  	:= "CENTER"
				
			case aAuxCol[5] == VW_GRDALIGN_RIGHT
				oCol:align  	:= "RIGHT"
				
		endcase
		
		::FControl:AddColumn( oCol )
	next
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0000 - BI Team
@version	P11 
@since		26/11/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class HTMGrid

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMGrid()
   if .F.
      _HTMGrid()
   endif
return