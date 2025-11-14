// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCComboBox - Widget ComboBox
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCComboBox
Componente visual ComboBox

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCComboBox from MVCWidget
	data VO    as property
	data items as property

	//Construtor
	method MVCComboBox() constructor 
	method _new() constructor

	//Destrutor
	method _endMVCComboBox()
	
	//Métodos
	method doRender()

	method add()
	method remove()  
	method Count()
	method doChangeValue()

	method getValue()
	method setValue()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCComboBox
Cria uma nova instância de MVCComboBox

@param     cName Nome do widget

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCComboBox( cName ) class MVCComboBox

	paramtype 0 var cName     as character

	::MVCWidget( cName )
	aAdd( ::FClassesName, "MVCCOMBOBOX" )

	::fItems := {} 
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCComboBox
Destrói o objeto

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCComboBox() class MVCComboBox

	::FItems := nil
  ::_endMVCWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCComboBox
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newComboBox( self )
  endif
  ::FRender:render()  

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} add
Adiciona um novo item na lista

@param     xItem valor a ser adicionado
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method add( xItem ) class MVCComboBox
	local nPos := 0

	paramtype 0 var xItem as array, character

	if len( ::fItems ) > 0
		testParam(xItem, valtype( ::fItems[1] ), .F. )
		
		nPos := aScan( ::fItems, {|x| iif( valtype(x) == "A", x[1] == xItem[1] .AND. x[2] == xItem[2], x == xItem ) } )		
		if nPos > 0
			RAISE DUPLICATE OBJECT
		endif
	endif

	aAdd( ::fItems, xItem )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} remove
Remove um item da lista

@param     xId Chave
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method remove( xId ) class MVCComboBox
	local nPos := 0

	paramtype 0 var xId as character

	nPos := aScan( ::fItems, {|x| iif( valtype(x) == "A", x[1] == xId, x == xId ) } )

	if nPos > 0
		aDel( ::fItems, nPos )
		aSize( ::fItems , len( ::fItems ) - 1 )
	else 
		RAISE NOT FOUND
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} count
Retorna a quantidade de itens na lista

@return    quantidade de itens na lista
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method count() class MVCComboBox

return len( ::fItems )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setItems
Define a lista de dados

@param     aaItems array com os dados
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setItems( aaItems ) class MVCComboBox

	paramtype 0 var aaItems as array

	::fItems := aaItems
	::refresh()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getItems
Retorna a lista de itens

@return    array com os dados da lista
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getItems() class MVCComboBox

return ::fItems

//-------------------------------------------------------------------------------------
method getValue() class MVCComboBox

return ::FVO:getValue()

//-------------------------------------------------------------------------------------
method setValue(axValue) class MVCComboBox
  local xOldValue := ::FVO:getValue()
  
  ::FVO:setValue( axValue )
  ::doChangeValue(xOldValue, axValue)
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doChangeValue
Evento de tratamento do changeValue

@param      xOldValue, xNewValue
@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doChangeValue(xOldValue, xNewValue) class MVCComboBox

  if !(xOldValue == xNewValue)
    ::event(EV_CHANGE_VALUE, { xOldValue, xNewValue })
  endif  
   
return 

// --------------------------------------------------------------------------------------
method setVO(aoVO) class MVCComboBox

  ::FVO := aoVO

return

// --------------------------------------------------------------------------------------
method getVO() class MVCComboBox

return ::FVO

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
method _new() class MVCComboBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCComboBox()
	if .F.
    	_MVCComboBox()
	endif
return