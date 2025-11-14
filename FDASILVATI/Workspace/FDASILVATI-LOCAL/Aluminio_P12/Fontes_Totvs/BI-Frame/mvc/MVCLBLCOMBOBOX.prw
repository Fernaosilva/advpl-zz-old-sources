// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCLblComboBox - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblComboBox
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLblComboBox from MVCLabeled

  method MVCLblComboBox() constructor
	method _new() constructor
  method initWidget()

  method add()
  method remove()
  method count()   
  method setItems()
  method getItems()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblComboBox
Cria uma nova instância de MVCLblComboBox

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLblComboBox( cName ) class MVCLblComboBox

   ::MVCLabeled( cName, {})

   aAdd( ::FClassesName, "MVCLBLCOMBOBOX" )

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
method add( axItem ) class MVCLblComboBox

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
method remove( axId ) class MVCLblComboBox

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
method count() class MVCLblComboBox   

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
method setItems( aaItems ) class MVCLblComboBox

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
method getItems() class MVCLblComboBox

return ::FWidget:getItems()


// --------------------------------------------------------------------------------------
method initWidget(aaParams) class MVCLblComboBox

return MVCComboBox():MVCComboBox( "_CBO_" + ::FName )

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
method _new() class MVCLblComboBox

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLblComboBox()
   if .F.
      _MVCLblComboBox()
   endif
return