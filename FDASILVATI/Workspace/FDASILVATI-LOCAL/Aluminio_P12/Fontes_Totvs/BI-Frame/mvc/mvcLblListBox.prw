// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCLblListBox - Widget ListBox com "caption"
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblListBox
Componente visual LisBox com "caption"

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLblListBox from MVCLabeled

	method MVCLblListBox() constructor
	method _new() constructor
  method initWidget()

	method add()
	method remove()
	method count()
	method setItems()
	method getItems()
	
	method getHeaders()
	method setHeaders()

  method getCanMark()
  method setCanMark()

  method getQuickFilter()
  method setQuickFilter()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblListBox
Cria uma nova instância de MVCLblListBox

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLblListBox(cName, aaParams) class MVCLblListBox

	::MVCLabeled( cName, aaParams )
	
	aAdd( ::FClassesName, "MVCLBLLISTBOX" )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} add
Adiciona um novo item na lista

@param     xItem valor a ser adicionado
@author    0000 - BI TEAM            
@version   P11 
@since	  05/08/2009
/*/
//-------------------------------------------------------------------------------------
method add( axItem ) class MVCLblListBox

   ::FWidget:add( axItem )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} remove
Remove um item da lista

@param     xId Chave
@author    0000 - BI TEAM            
@version   P11 
@since	  05/08/2009
/*/
//-------------------------------------------------------------------------------------
method remove( axId ) class MVCLblListBox

   ::FWidget:remove( axId )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} count
Retorna a quantidade de itens na lista

@return    quantidade de itens na lista
@author    0000 - BI TEAM            
@version   P11 
@since	  05/08/2009
/*/
//-------------------------------------------------------------------------------------
method count() class MVCLblListBox   

return ::FWidget:count()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setItems
Define a lista de dados

@param     aaItems array com os dados
@author    0000 - BI TEAM            
@version   P11 
@since	  05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setItems( aaItems ) class MVCLblListBox

   ::FWidget:setItems( aaItems )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getItems
Retorna a lista de itens

@return    array com os dados da lista
@author    0000 - BI TEAM            
@version   P11 
@since	  05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getItems() class MVCLblListBox

return ::FWidget:getItems()

//-------------------------------------------------------------------------------------
method getHeaders() class MVCLblListBox

return ::FWidget:getHeaders()

//-------------------------------------------------------------------------------------
method setHeaders(aaValue) class MVCLblListBox

  ::FWidget:setHeaders(aaValue)
  
return

// --------------------------------------------------------------------------------------
method initWidget(aaParams) class MVCLblListBox
  
return MVCListBox():MVCListBox( "_LST_" + ::FName, aaParams[1])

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
method _new() class MVCLblListBox

return

//-------------------------------------------------------------------------------------
method getCanMark() class MVCLblListBox

return ::FWidget:getCanMark()

//-------------------------------------------------------------------------------------
method setCanMark(alValue) class MVCLblListBox

  ::FWidget:setCanMark(alValue)
  
return

//-------------------------------------------------------------------------------------
method getQuickFilter() class MVCLblListBox

return ::FWidget:getQuickFilter()

//-------------------------------------------------------------------------------------
method setQuickFilter(alValue) class MVCLblListBox

  ::FWidget:setQuickFilter(alValue)
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLblListBox()
   if .F.
      _MVCLblListBox()
   endif
return