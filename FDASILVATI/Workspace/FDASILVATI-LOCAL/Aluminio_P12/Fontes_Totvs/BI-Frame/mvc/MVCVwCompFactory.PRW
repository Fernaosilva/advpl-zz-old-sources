// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCVwCompFactory - Fábrica abstrata de componentes visuais
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

static __bifwWFactory

function biWidgetFactory()
	if !( valtype( __bifwWFactory ) == "O" )
		if wiIsWeb() // é Web?
		  __bifwWFactory := MVCVwHtmlFactory():MVCVwHtmlFactory()
		else
		  __bifwWFactory := MVCVwAdvplFactory():MVCVwAdvplFactory()
    endif
	endif

return __bifwWFactory

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCVwCompFactory
Fábrica abstrata de componentes visuais

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCVwCompFactory from MVCObject
	method MVCVwCompFactory() constructor
	method _new() constructor

   method newDialog()
	method newPanel()
	method newLabel()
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

	method newImage()
endclass    

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCVwCompFactory
Inicializa uma nova instância do objeto.

@param		oOwner Owner da nova instância
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCVwCompFactory(oOwner) class MVCVwCompFactory
  paramtype 0 var oOwner as object optional

  ::MVCObject(oOwner)
  aAdd(::FClassesName, "MVCVWCOMPFACTORY")
  	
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
method newTextBox( aoRendered ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newCheckBox
Cria um widget para campos de dados

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newCheckBox( aoRendered ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newComboBox
Cria um widget do tipo combobox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newComboBox( aoRendered ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newListBox
Cria um widget do tipo listbox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newListBox( aoRendered ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newLabel
Cria um widget do tipo Label

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newLabel( aoRendered ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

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
method newPanel( oRendered ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newStatusBar
Cria um widget "StatusBar"

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newStatusBar( oRendered ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newButton
Cria um widget do tipo Button

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newButton( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newGrid
Cria um widget do tipo Grid

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newGrid( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTree
Cria um widget do tipo Tree

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newTree( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return                   


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTreeItem
Cria um widget "newTreeItem"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newTreeItem( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return                   


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTreeNode
Cria um widget do tipo "TreeNode"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newTreeNode( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return                   
                                             

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newIFrame
Cria um widget do tipo I-Frame

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newIFrame( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return  


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newChart
Cria um widget do tipo Gráfico

@param		oObject Nome do widget
@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------   
method newChart( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return  

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTable
Cria um widget do tipo I-Frame

@param		oObject Nome do widget
@author		2481 - Paulo R Vieira
@version	P11 
@since		08/12/2009
/*/
//-------------------------------------------------------------------------------------   
method newTable( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return  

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
method newDialog(oRendered) class MVCVwCompFactory
   	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
method newLayer(oRendered) class MVCVwCompFactory
   	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
method newLayPanel(oRendered) class MVCVwCompFactory
   	RAISE ABSTRACT METHOD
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
method _new() class MVCVwCompFactory

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newImage
Cria um widget do tipo Button

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newImage( aoRenderer ) class MVCVwCompFactory
	RAISE ABSTRACT METHOD
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCVwCompFactory() 

  if .F.
    _MVCVwCompFactory()
  endif  

return
