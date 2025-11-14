// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCGroup - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCGroup
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCGroup from MVCContainer
  data Caption  as property

  method MVCGroup() constructor
	method _new() constructor
  method _endMVCGroup()

  method doRender()
  method initRender()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCGroup
Cria uma nova instância de MVCGroup

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCGroup( cName ) class MVCGroup

  paramtype 0 var cName as character

  ::MVCContainer( cName )
  aAdd(::FClassesName, "MVCGROUP" )
  ::FIntPad := { 0, 0, 0, 0 }

  ::FCaption := ""

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCGroup
Finaliza a instância de MVCGroup

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCGroup() class MVCGroup

  ::_endMVCContainer()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCGroup
   if isNull(::FRender)
     ::FRender := ::getFactory():newGroup(self)
   endif
return

method doRender() class MVCGroup

   ::applyLayout()
   ::getWidShow():applyAlign()

   ::getRender():render()   

   ::getWidShow():render()

return
     
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getCaption
Recupera a propriedade 'Caption'

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getCaption() class MVCGroup
   
return ::FCaption

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setCaption
Recupera a propriedade 'Caption'

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setCaption(acValue) class MVCGroup

  ::FCaption := acValue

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
method _new() class MVCGroup

return
      
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCGroup()

   if .F.
      _MVCGroup()
   endif

return