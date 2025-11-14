// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Web
// Fonte  : HTMLabel - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMLabel
Classe base que representa um componente visual HTML

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMLabel from HTMWidget

	//Construtor
	method HTMLabel() constructor
	method _new() constructor

	//Destrutor
	method _endHTMLabel()

	//Métodos
	method doRefresh() 
	method initControl()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMLabel
Cria uma nova instância de HTMLabel

@param     oOwner objeto pai
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method HTMLabel(aoRendered) class HTMLabel

	paramtype 0 var aoRendered as object
	
	::HTMWidget(aoRendered)
	aAdd(::FClassesName, "HTMLABEL")

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMLabel
Finaliza a instância de HTMLabel

@param     oOwner objeto pai
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMLabel class HTMLabel

	::_endHTMWidget()

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI Team
@version   P11 
@since     18/11/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMLabel
	::FControl := JQSay():JQSay(self)
return



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMLabel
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
method _new() class HTMLabel

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMLabel()
	if .F.
    	_HTMLabel()
	endif
return