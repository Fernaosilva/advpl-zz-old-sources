// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVGrid - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
                 
//TODO: Implementar VO

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVGrid
Classe base que representa um componente visual Grid ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVGrid from ADVWidget
   data fBmpsAction

   //Construtor
   method ADVGrid() constructor

   //Destrutor
   method _endADVGrid()
   
   method doRefresh()
   method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVGrid
Cria uma nova instância de ADVGrid

@param       aoRendered objeto container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVGrid(aoRendered) class ADVGrid

   paramtype 0 var aoRendered as object

   ::ADVWidget(aoRendered)
   aAdd(::FClassesName, "ADVGRID")

   ::fBmpsAction := {}

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVGrid
Finaliza a instância de ADVGrid

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVGrid() class ADVGrid

  ::fBmpsAction := nil
  ::_endADVWidget()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Método que força a atualização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVGrid 

  ::getControl():SetArray( ::FRendered:getData() )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVGrid
  local oRendered := ::getRendered()
  local nLenAct, nCount, oColumn, aAuxCol
  
	::FControl := TCBrowse():New(,,,,,,,oRendered:getParent():getRender():getControl(),,,,,,,,,,,,,,.T.)
	
	nLenAct := oRendered:actionCount()
	for nCount := 1 to nLenAct
		aAuxCol := oRendered:getAction( nCount )
		aAdd( ::fBmpsAction, LoadBitmap( GetResources(), aAuxCol[1] ) )
		
		oColumn := TCColumn():New()
		oColumn:nAlign := 1
		oColumn:cHeading := ""
		oColumn:lBitmap := .T.
		oColumn:bData := &("{|| self:fBmpsAction[" + Alltrim( str( nCount ) ) + "]}")
		
		::FControl:AddColumn( oColumn )
	next
	
	//{bData, cCaption, nWidth, cPicture, nAlign, lBitMap}
	nLen := oRendered:columnCount()
	for nCount := 1 to nLen
		aAuxCol := oRendered:getColumn( nCount )
		
		oColumn := TCColumn():New()
		oColumn:cHeading := aAuxCol[2]
		oColumn:lBitmap := aAuxCol[6]
		
		oColumn:nWidth := aAuxCol[3]
		oColumn:cPicture := aAuxCol[4]
		
		do case
			case aAuxCol[5] == VW_GRDALIGN_LEFT
				oColumn:nAlign := 0
				
			case aAuxCol[5] == VW_GRDALIGN_CENTER
				oColumn:nAlign := 1
				
			case aAuxCol[5] == VW_GRDALIGN_RIGHT
				oColumn:nAlign := 2
				
		endcase
		
		oColumn:bData := &("{|| self:FRendered:doGetVal( self:FControl:nAt, " + Alltrim( str( nCount ) ) + ") }")
		
		::FControl:AddColumn( oColumn )
	next
	
	::FControl:blDblClick := &("{|a,b| iif(b<=" + Alltrim( str( nLenAct ) ) ;
                            	+ ",self:FRendered:doActClick(self:fControl:nAt, b)" ;
                            	+ ",self:FRendered:doDblClick(self:fControl:nAt, b - " + ;
                            	Alltrim( str( nLenAct ) ) + ") )}")
	
	::FControl:bHeaderClick := &("{|a,b| iif(b<=" + Alltrim( str( nLenAct ) ) ;
                              	+ ",self:FRendered:doActHeader(b)" ;
                              	+ ",self:FRendered:doHeaderClick( b - " + ;
                              	Alltrim( str( nLenAct ) ) + ") )}")
 
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVGrid()
   if .F.
      _ADVGrid()
   endif
return