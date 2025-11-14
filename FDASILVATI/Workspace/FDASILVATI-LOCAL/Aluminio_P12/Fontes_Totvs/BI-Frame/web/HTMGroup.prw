// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Web
// Fonte  : HTMGroup - Definição básica da classe de componentes HTML
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000-BI Team          | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMGroup
Classe base que representa um componente visual HTML

@author		0000-BI Team
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class HTMGroup from HTMWidget

	//Construtor
	method HTMGroup() constructor

	method _new() constructor

	//Destrutor
	method _endHTMGroup()

	//Métodos
	method doRefresh() 
	method initControl()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMGroup
Cria uma nova instância de HTMGroup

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
method HTMGroup(aoRendered) class HTMGroup

	paramtype 0 var aoRendered as object
	
	::HTMWidget(aoRendered)
	aAdd(::FClassesName, "HTMGROUP")

return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endHTMGroup
Finaliza a instância de HTMGroup

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endHTMGroup() class HTMGroup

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
method initControl() class HTMGroup
	::FControl := JQGroup():JQGroup(self)
return



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMGroup
  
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
method _new() class HTMGroup

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMGroup()
	if .F.
    	_HTMGroup()
	endif
return