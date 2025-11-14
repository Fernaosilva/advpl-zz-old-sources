// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVComboBox - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVComboBox
Classe base que representa um componente visual container ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVComboBox from ADVWidget
   //Construtor
   method ADVComboBox() constructor

   //Destrutor
   method _endADVComboBox()
   
   method doRefresh()
   method initControl()

   method getValue()
   method setValue()

   method getDispValue()
   method setDispValue()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVComboBox
Cria uma nova instância de ADVComboBox

@param     oOwner objeto pai
@param     cCaption título da janela
@param     nTop coordenada vertical superior
@param     nLeft coordenada horizontal esquerda
@param     nWidth largura da janela
@param     nHeight altura da janela
@param     oContainer objeto container
@author    0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVComboBox(aoRendered) class ADVComboBox
   
   paramtype 0 var aoRendered as object
   
   ::ADVWidget(aoRendered)
   aAdd(::FClassesName, "ADVCOMBOBOX")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVComboBox()
Destrói o objeto

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVComboBox() class ADVComboBox

  ::_endADVWidget()
  
return

// --------------------------------------------------------------------------------------     
method getValue() class ADVComboBox
	local aItems := ::FRendered:getItems()
	local oControl := ::getControl()
	local cValue := ""
	local nPos
	
	if len( aItems ) > 0
		if oControl:nAt > 0
			if valtype( aItems[1] ) == "A"
				cValue := aItems[oControl:nAt][1]
			else
				cValue := aItems[oControl:nAt]
			endif
		else
			cValue := ::FRendered:getValue()
			if valtype( aItems[1] ) == "A"
				nPos := ascan(aItems, {|x| x[1] == cValue})
				if nPos == 0
					cValue := ""
				endif  
			else
				nPos := ascan(aItems, {|x| x == cValue})
				if nPos == 0
					cValue := ""
				endif  
			endif
		endif
	else
		cValue := ""
	endif

return cValue

// --------------------------------------------------------------------------------------     
method getDispValue() class ADVComboBox
	local aItems := ::FRendered:getItems()
	local oControl := ::getControl()
	local cValue := ""
	local cDispValue := ""
	local nPos

  cValue := ::FRendered:getValue()

	if !empty( cValue )
		if valtype( aItems[1] ) == "A"
			nPos := ascan(aItems, {|x| x[1] == cValue})
			if nPos > 0
				cValue := aItems[nPos][2]
			endif  
		else
			nPos := ascan(aItems, {|x| x == cValue})
			if nPos > 0
				cValue := aItems[nPos]
			endif  
		endif
	endif

return cValue

// --------------------------------------------------------------------------------------
method setValue(axValue) class ADVComboBox

  ::FRendered:setValue(axValue)  
  
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVComboBox
   local oControl := ::getControl()
   local aItems := {}, xAux
   local aItemsAux := ::FRendered:getItems()

   if len( aItemsAux ) > 0
      aEval( aItemsAux, { |x| aAdd( aItems, iif( valtype(x) == "A", x[2], x ) ) } )
   else
      aItems := {""}
   endif
  
   oControl:bWhen := {|| iif( len( ::FRendered:getItems() ) > 0, .T., .F.)}

   if len( aItemsAux ) == 0
      oControl:disable()
   endif
                   
   xAux := ::FRendered:getValue()
   oControl:setItems( aItems )

   if !empty(xAux)
     ::setValue( xAux )
   endif
   
return
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVComboBox

  ::FControl := TComboBox():Create(::getRendered():getParent():getRender():getControl())
  ::FControl:bsetGet := { |x| iif( pCount() == 0, ::getDispValue() , ::setDispValue(x) ) }

return

method setDispValue(axValue) class ADVComboBox
	local nPos := 0
	local aItems := ::FRendered:getItems()
	local xValue 
	
	nPos := aScan( aItems, {|x| iif( valtype(x) == "A", x[2] == axValue, x == axValue ) } )
		
	if nPos > 0
//		::getControl():select( nPos )
		xValue := iif( valtype(aItems[nPos]) == "A", aItems[nPos, 1], aItems[nPos] )
	endif
		
//	::refresh()

  ::setValue(xValue)
  
return 

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVComboBox()
   if .F.
      _ADVComboBox()
   endif
return