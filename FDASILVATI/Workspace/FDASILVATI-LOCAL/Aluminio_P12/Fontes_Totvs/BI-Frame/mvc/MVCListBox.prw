// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCListBox - Widget ListBox
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

static IMG_OK 
static IMG_NO

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCListBox
Componente visual ListBox

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCListBox from MVCWidget
	data VO      as property
	data items   as property
	data headers as property
	data canMark as property
  
  method getImgOk()
  method getImgNo()

  data FCntUpdate

	//Construtor
	method MVCListBox() constructor 
	method _new() constructor

	//Destrutor
	method _endMVCListBox()
	
	//Métodos
	method doRender()
  method initRender()

	method add()
	method remove()  
	method Count()
	method doChangeValue()
	
	method getValue()
	method setValue()

	method clearItems()
	method beginUpdate()
	method endUpdate()

  method doCustomDataRow()
  method doCustomDblClick()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCListBox
Cria uma nova instância de MVCListBox

@param     cName Nome do widget

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCListBox(cName, alHeader) class MVCListBox

	paramtype 0 var cName    as character
	paramtype 1 var alHeader as logical

	::MVCWidget( cName )
	aAdd( ::FClassesName, "MVCLISTBOX" )

	::fItems := {} 
	::FCntUpdate := 0
	::FcanMark := .f.
	
  if alHeader
	  ::FHeaders := {}
	else  
	  ::FHeaders := nil
	endif
	  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCListBox
Destrói o objeto

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCListBox() class MVCListBox

	::fItems := nil
  ::FHeaders := nil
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
method initRender() class MVCListBox
  if isNull(::FRender)
    ::FRender := ::getFactory():newListBox( self )
  endif
return

method doRender() class MVCListBox
  
  ::getRender():render()  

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
method add( xItem ) class MVCListBox
	local nPos := 0
	
	paramtype 0 var xItem as array, character
	
	if len( ::fItems ) > 0
		testParam(xItem, valtype( ::fItems[1] ), .F. )
	endif

	if !(valtype(::FHeaders) == "A")
		nPos := aScan( ::fItems, {|x| iif( valtype(x) == "A", x[1] == xItem[1] .and. x[2] == xItem[2], x == xItem ) } )
		if nPos > 0
			RAISE DUPLICATE OBJECT
		endif
	endif
      		
	aAdd( ::fItems, xItem )
		
	if ::FCntUpdate == 0
		if !isNull(::FRender)
			::refresh()
		endif
	endif
    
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
method remove( xId ) class MVCListBox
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
method count() class MVCListBox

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
method setItems( aaItems ) class MVCListBox
	paramtype 0 var aaItems as array
             
  ::beginUpdate()
  ::fItems := {}
  aEval(aaItems, { |x| ::add(x) })
  ::endUpdate()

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
method getItems() class MVCListBox

return ::fItems

//-------------------------------------------------------------------------------------
method getValue() class MVCListBox

return ::FVO:getValue()

//-------------------------------------------------------------------------------------
method setValue(axValue) class MVCListBox

   ::FVO:setValue( axValue )
  
return

//-------------------------------------------------------------------------------------
method getHeaders() class MVCListBox

return ::FHeaders

//-------------------------------------------------------------------------------------
method setHeaders(aaValue) class MVCListBox

  ::FHeaders := aclone(aaValue)
  
return

//-------------------------------------------------------------------------------------
method getCanMark() class MVCListBox

return ::FCanMark

//-------------------------------------------------------------------------------------
method setCanMark(alValue) class MVCListBox

  ::FCanMark := alValue
  
return
     
//-------------------------------------------------------------------------------------
method doChangeValue(xOldValue, xNewValue) class MVCListBox

  if !(xOldValue == xNewValue)
    ::event(EV_CHANGE_VALUE, { xOldValue, xNewValue })
  endif  
   
return 

// --------------------------------------------------------------------------------------
method setVO(aoVO) class MVCListBox

  ::FVO := aoVO

return

// --------------------------------------------------------------------------------------
method getVO() class MVCListBox

return ::FVO
      
// --------------------------------------------------------------------------------------
method clearItems() class MVCListBox

  ::fItems := {} 
  ::refresh()
  
return

// --------------------------------------------------------------------------------------
method beginUpdate() class MVCListBox

  ::FCntUpdate++
  
return

// --------------------------------------------------------------------------------------
method endUpdate() class MVCListBox
    
  ::FCntUpdate--
  if ::FCntUpdate < 1
    ::refresh() 
    ::FCntUpdate := 0
  endif  
  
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
method _new() class MVCListBox

return

method doCustomDblClick(aaRow) class MVCListBox

  ::event(EV_CUSTOM_DBL_CLICK, { aaRow })

return .t.

method doCustomDataRow(aaRow) class MVCListBox

  ::event(EV_CUSTOM_ROW_DATA, { aaRow })

return .t.

method getImgOk() class MVCListBox

  if isNull(IMG_OK)
    IMG_OK := LoadBitmap( GetResources(), "lbok.png")
  endif

return IMG_OK

method getImgNo() class MVCListBox

  if isNull(IMG_NO)
    IMG_NO := LoadBitmap( GetResources(), "lbno.png")
  endif

return IMG_NO

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCListBox()
	if .F.
    	_MVCListBox()
	endif
return