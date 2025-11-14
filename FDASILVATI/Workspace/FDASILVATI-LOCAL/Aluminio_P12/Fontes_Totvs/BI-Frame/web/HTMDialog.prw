// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : HTML
// Fonte  : HTMDialog - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMDialog
Classe base que representa um componente visual HTML

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMDialog from HTMWidget

	//Construtor
	method HTMDialog() constructor

	method _new() constructor

	//Destrutor
	method _endHTMDialog()

	//Métodos
	method initControl()
	method doRender()
	method doRefresh()
	
	method activate()
	method close()
	
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMDialog
Cria uma nova instância de HTMDialog

@param     oOwner objeto pai
@param     cCaption título da janela
@param     nTop coordenada vertical superior
@param     nLeft coordenada horizontal esquerda
@param     nWidth largura da janela
@param     nHeight altura da janela
@param     oContainer objeto container
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMDialog(aoRendered) class HTMDialog

	paramtype 0 var aoRendered as object
	
	::HTMWidget(aoRendered)
	aAdd(::FClassesName, "HTMDIALOG")
 
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMDialog
Finaliza a instância de HTMDialog

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMDialog class HTMDialog

	::_endHTMWidget()
 
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMDialog

	::FControl := JQDialog():JQDialog(self)

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} activate
Ativa o objeto visual

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method activate() class HTMDialog 

  ::FControl:activate()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} close
Fecha o objeto visual

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method close() class HTMDialog 

	oControl := ::getControl()

	oControl:close()
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class HTMDialog
  ::FControl:lPopUp    := ::FRendered:getPopUp()
  ::FControl:FIDController := ::FRendered:getController():getName()    
  
  //Especifico para Dialog  
  
  ::FControl:nTop      := ::FRendered:getTop()
  ::FControl:nBottom   := ::FRendered:getbottom()
  ::FControl:nLeft     := ::FRendered:getLeft()
  ::FControl:nright    := ::FRendered:getRight()
  ::FControl:nWidth    := ::FRendered:getWidth()
  ::FControl:nHeight   := ::FRendered:getHeight()
  
return  


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMDialog
  ::getControl():cCaption  := ::FRendered:getCaption()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0000 - BI Team
@version	P11 
@since		26/11/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class HTMDialog

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMDialog()
	if .F.
    	_HTMDialog()
	endif
return