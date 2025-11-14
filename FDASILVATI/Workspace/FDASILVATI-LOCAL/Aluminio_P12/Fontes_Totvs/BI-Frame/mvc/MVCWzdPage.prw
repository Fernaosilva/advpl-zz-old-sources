// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCWzdPage - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWzdPage
Componente visual Pagina de Wizard

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCWzdPage from MVCPanel
  data Caption     as property
  data When        as property
  data Valid       as property
  data Execute     as property
  data Description as property
  data UpdModel    as property

  method MVCWzdPage() constructor
  method _new() constructor
  method _endMVCWzdPage()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWzdPage
Cria uma nova instância de MVCWzdPage

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCWzdPage( cName ) class MVCWzdPage

  paramtype 0 var cName      as character

  ::MVCPanel(cName)

  aAdd( ::FClassesName, "MVCWZDPAGE" )

  ::FIntPad := {0,0,10,0}

  ::setScroll(SCROLL_AUTO)
  ::setAlign(VW_ALIGN_NONE)
  ::setLayout(LAYOUT_COL, 1)

  ::setTop( 5 )
  ::setLeft( 5 )
  ::setRight( 5 )
  ::setBottom( 5 )
  
  ::FUpdModel := .f.
  
  ::FCaption := ""
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCWzdPage()
Finaliza a instância de MVCWzdPage

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCWzdPage() class MVCWzdPage

  ::FWhen := nil
  ::FValid := nil
  ::_endMVCPanel()
  
return

//-------------------------------------------------------------------------------------
method getWhen() class MVCWzdPage 

return ::FWhen

//-------------------------------------------------------------------------------------
method setWhen(abCondicional) class MVCWzdPage 

   ::FWhen := abCondicional

return

//-------------------------------------------------------------------------------------
method getValid() class MVCWzdPage 

return ::FValid

//-------------------------------------------------------------------------------------
method setValid(abCondicional) class MVCWzdPage 

   ::FValid := abCondicional

return

//-------------------------------------------------------------------------------------
method getDescription() class MVCWzdPage 

return ::FDescription

//-------------------------------------------------------------------------------------
method setDescription(acValue) class MVCWzdPage 

   ::FDescription := acValue

return

//-------------------------------------------------------------------------------------
method getCaption() class MVCWzdPage 

return ::FCaption

//-------------------------------------------------------------------------------------
method setCaption(acCaption) class MVCWzdPage 

   ::FCaption := acCaption

return

//-------------------------------------------------------------------------------------
method getExecute() class MVCWzdPage 

return ::FExecute

//-------------------------------------------------------------------------------------
method setExecute(abValue) class MVCWzdPage 

   ::FExecute := abValue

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
method _new() class MVCWzdPage

return

//-------------------------------------------------------------------------------------
method getUpdModel() class MVCWzdPage 

return ::FUpdModel

//-------------------------------------------------------------------------------------
method setUpdModel(alValue) class MVCWzdPage 

   ::FUpdModel := alValue

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCWzdPage()
   if .F.
      _MVCWzdPage()
   endif
return