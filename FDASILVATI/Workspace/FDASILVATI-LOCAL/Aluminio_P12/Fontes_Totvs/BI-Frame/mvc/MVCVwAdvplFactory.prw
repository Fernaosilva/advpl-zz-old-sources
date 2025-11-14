// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCVwAdvplFactory - Fábrica de componentes visuais (ADVPL)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCVwAdvplFactory
Fábrica abstrata de componentes visuais

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCVwAdvplFactory from MVCVwCompFactory
	method MVCVwAdvplFactory() constructor
	method _new() constructor

  method newDialog()
	method newPanel()
	method newLabel()
	method newTitle()
	method newTextBox()
	method newCheckBox()
	method newButton()
	method newComboBox()
	method newListBox()

	method newStatusBar()

	method newGrid()
	method newGroup()

	method newTree()
  method newTreeItem()
  method newTreeNode()

	method newLayer()
	method newLayPanel()
	method newImage()

endclass    

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCVwAdvplFactory
Inicializa uma nova instância do objeto.

@param		oOwner Owner da nova instância
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCVwAdvplFactory(oOwner) class MVCVwAdvplFactory
  paramtype 0 var oOwner as object optional

  ::MVCVwCompFactory(oOwner)
  aAdd(::FClassesName, "MVCVWADVPLFACTORY")
  	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTextBox
Cria um widget para campos de dados

@param		cName Nome do widget
@param		cFldType Tipo do campo
@param		nFldLen Tamanho do campo
@param		nFldDec Casas decimais
@param		aMultiValues Array para campos multivalorados
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newTextBox( aoRendered ) class MVCVwAdvplFactory

return ADVTextBox():ADVTextBox(aoRendered)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newCheckBox
Cria um widget para campos de dados

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newCheckBox( aoRendered ) class MVCVwAdvplFactory

return ADVCheckBox():ADVCheckBox(aoRendered)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newComboBox
Cria um widget do tipo combobox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newComboBox( aoRendered ) class MVCVwAdvplFactory

return ADVComboBox():ADVComboBox( aoRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newListBox
Cria um widget do tipo listbox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newListBox( aoRendered ) class MVCVwAdvplFactory

return ADVListBox():ADVListBox( aoRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newLabel
Cria um widget do tipo Label

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newLabel( aoRendered ) class MVCVwAdvplFactory

return ADVLabel():ADVLabel( aoRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTitle
Cria um widget do tipo Title

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newTitle( aoRendered ) class MVCVwAdvplFactory

return ADVTitle():ADVTitle( aoRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newPanel
Cria um widget container

@param		cName Nome do widget
@param		nTop coordenada vertical superior
@param		nLeft coordenada horizontal esquerda
@param		nWidth largura do objeto
@param		nHeight altura do objeto
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newPanel( oRendered ) class MVCVwAdvplFactory

return ADVPanel():ADVPanel( oRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newStatusBar
Cria um widget "StatusBar"

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newStatusBar( oRendered ) class MVCVwAdvplFactory

return ADVStatusBar():ADVStatusBar( oRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newVSpacer
Cria um widget de espaçador vertical

@param		cName Nome do widget
@param		nWidth largura do objeto
@author		0548 - Alan Cândido
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
/*
method newVSpacer( acName, anWidth) class MVCVwAdvplFactory
  local oRet 
  
  paramtype 0 var acName as character optional default ""
  paramtype 1 var anWidth as numeric optional default 15
  
  oRet := ::newPanel(acName, 0, 0, anWidth, 0)
  oRet:setAlign(VW_ALIGN_LEFT)

return oRet
*/
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newHSpacer
Cria um widget de espaçador horizontal

@param		cName Nome do widget
@param		nWidth largura do objeto
@author		0548 - Alan Cândido
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------   
/*
method newHSpacer( acName, anHeight) class MVCVwAdvplFactory
  local oRet 
  
  paramtype 0 var acName as character optional
  paramtype 1 var anHeight as numeric optional default 15
  
  oRet := ::newPanel(acName, 0, 0, 0, anHeight)
  oRet:setAlign(VW_ALIGN_TOP)

return oRet
*/
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newButton
Cria um widget do tipo Button

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newButton( aoRenderer ) class MVCVwAdvplFactory

return ADVButton():ADVButton( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newGrid
Cria um widget do tipo Grid

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newGrid( aoRenderer ) class MVCVwAdvplFactory

return ADVGrid():ADVGrid( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTree
Cria um widget do tipo Tree

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newTree( aoRenderer ) class MVCVwAdvplFactory

return ADVTree():ADVTree( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTreeItem
Cria um widget "newTreeItem"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newTreeItem( aoRenderer ) class MVCVwAdvplFactory

return ADVTreeItem():ADVTreeItem( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTreeNode
Cria um widget "newTreeNode"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newTreeNode( aoRenderer ) class MVCVwAdvplFactory

return ADVTreeItem():ADVTreeItem( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newDialog
Cria um widget do tipo Dialog

@param		
@param		oContainer Container do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newDialog(oRendered) class MVCVwAdvplFactory
    
return ADVDialog():ADVDialog(oRendered)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newGroup
Cria um widget container

@param		cName Nome do widget
@param		nTop coordenada vertical superior
@param		nLeft coordenada horizontal esquerda
@param		nWidth largura do objeto
@param		nHeight altura do objeto
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newGroup( oRendered ) class MVCVwAdvplFactory

return ADVGroup():ADVGroup( oRendered )

//-------------------------------------------------------------------------------------
method newLayer( oRendered ) class MVCVwAdvplFactory

return ADVLayer():ADVLayer( oRendered )

//-------------------------------------------------------------------------------------
method newLayPanel( oRendered ) class MVCVwAdvplFactory

return ADVLayPanel():ADVLayPanel( oRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newImage
Cria um widget do tipo Image

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newImage( aoRenderer ) class MVCVwAdvplFactory

return ADVImage():ADVImage( aoRenderer )

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCVwAdvplFactory() 

  if .F.
    _MVCVwAdvplFactory()
  endif  

return
