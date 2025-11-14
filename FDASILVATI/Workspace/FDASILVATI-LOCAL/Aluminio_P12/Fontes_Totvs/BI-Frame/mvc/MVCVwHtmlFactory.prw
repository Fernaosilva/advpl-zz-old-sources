// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCVwHtmlFactory - Fábrica de componentes visuais (ADVPL)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCVwHtmlFactory
Fábrica abstrata de componentes visuais

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCVwHtmlFactory from MVCVwCompFactory
	method MVCVwHtmlFactory() constructor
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
	method newTree()
	method newTreeItem()
	method newTreeNode()
	method newIFrame()
	method newChart()
	method newTable()
	
	method newLayer()
	method newLayPanel()
	
	method newGroup()
	method newImage()

endclass    

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCVwHtmlFactory
Inicializa uma nova instância do objeto.

@param		oOwner Owner da nova instância
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCVwHtmlFactory(oOwner) class MVCVwHtmlFactory
  paramtype 0 var oOwner as object optional

  ::MVCVwCompFactory(oOwner)
  aAdd(::FClassesName, "MVCVwHtmlFactory")
  	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTitle
Cria um widget do tipo Title

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newTitle( aoRendered ) class MVCVwHtmlFactory

return HTMLabel():HTMLabel( aoRendered )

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
method newTextBox( aoRendered ) class MVCVwHtmlFactory

return HTMTextBox():HTMTextBox(aoRendered)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newCheckBox
Cria um widget para campos de dados

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newCheckBox( aoRendered ) class MVCVwHtmlFactory

return HTMCheckBox():HTMCheckBox(aoRendered)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newComboBox
Cria um widget do tipo combobox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newComboBox( aoRendered ) class MVCVwHtmlFactory

return HTMComboBox():HTMComboBox( aoRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newListBox
Cria um widget do tipo listbox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newListBox( aoRendered ) class MVCVwHtmlFactory

return HTMListBox():HTMListBox( aoRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newLabel
Cria um widget do tipo Label

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newLabel( aoRendered ) class MVCVwHtmlFactory

return HTMLabel():HTMLabel( aoRendered )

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
method newPanel( oRendered ) class MVCVwHtmlFactory

return HTMPanel():HTMPanel( oRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newStatusBar
Cria um widget "StatusBar"

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newStatusBar( oRendered ) class MVCVwHtmlFactory

return HTMStatusBar():HTMStatusBar( oRendered )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newButton
Cria um widget do tipo Button

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newButton( aoRenderer ) class MVCVwHtmlFactory

return HTMButton():HTMButton( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newGrid
Cria um widget do tipo Grid

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newGrid( aoRenderer ) class MVCVwHtmlFactory

return HTMGrid():HTMGrid( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTree
Cria um widget do tipo Tree

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newTree( aoRenderer ) class MVCVwHtmlFactory
return HTMTree():HTMTree( aoRenderer )


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTreeItem
Cria um widget "newTreeItem"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newTreeItem( aoRenderer ) class MVCVwHtmlFactory
return HTMTreeItem():HTMTreeItem( aoRenderer )                   


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTreeNode
Cria um widget "newTreeNode"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newTreeNode( aoRenderer ) class MVCVwHtmlFactory
return HTMTreeNode():HTMTreeNode( aoRenderer )


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newChart
Cria um widget gráfico EJSChart

@param		
@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------   
method newChart( aoRenderer ) class MVCVwHtmlFactory
return HTMEJSChart():HTMEJSChart( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTable
Cria um widget do tipo Tabela Flexigrid

@param		oObject Nome do widget
@author		2481 - Paulo R Vieira
@version	P11 
@since		08/12/2009
/*/
//-------------------------------------------------------------------------------------   
method newTable( aoRenderer ) class MVCVwHtmlFactory
return HTMFlexigrid():HTMFlexigrid( aoRenderer )


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newIFrame
Cria um widget "newIFrame"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newIFrame( aoRenderer ) class MVCVwHtmlFactory
return HTMIFrame():HTMIFrame( aoRenderer )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newLayer
Cria um widget do tipo Layer

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newLayer( aoRenderer ) class MVCVwHtmlFactory

return HTMLayer():HTMLayer( aoRenderer )



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newLayPanel
Cria um widget do tipo LayPanel

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newLayPanel( aoRenderer ) class MVCVwHtmlFactory

return HTMLayPanel():HTMLayPanel( aoRenderer )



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
method newDialog(oRendered) class MVCVwHtmlFactory
    
return HTMDialog():HTMDialog(oRendered)


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newGroup
Cria um widget do tipo Group

@param		
@param		oContainer Container do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newGroup(oRendered) class MVCVwHtmlFactory
    
return HTMGroup():HTMGroup(oRendered)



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
method _new() class MVCVwHtmlFactory

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newImage
Cria um widget do tipo Image

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newImage( aoRenderer ) class MVCVwHtmlFactory

return HTMImage():HTMImage( aoRenderer )

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCVwHtmlFactory() 

  if .F.
    _MVCVwHtmlFactory()
  endif  

return
