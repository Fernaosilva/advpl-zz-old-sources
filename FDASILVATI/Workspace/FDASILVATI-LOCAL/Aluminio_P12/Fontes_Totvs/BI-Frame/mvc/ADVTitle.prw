// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVTitle - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTitle
Classe base que representa um componente visual container ADVPL

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVTitle from ADVLabel

	//Construtor
	method ADVTitle() constructor

	//Destrutor
	method _endADVTitle()

	//Métodos
  method initControl()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVTitle
Cria uma nova instância de ADVTitle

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
method ADVTitle(aoRendered) class ADVTitle

	paramtype 0 var aoRendered as object
	
	::ADVLabel(aoRendered)
	aAdd(::FClassesName, "ADVTITLE")

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVTitle
Finaliza a instância de ADVTitle

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVTitle(aoRendered) class ADVTitle

	::_endADVLabel()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVTitle
  local oFont := TFont():New( /*cName*/, /*uPar2*/, 26/*nHeight*/, /*uPar4*/, .T./*lBold*/, /*uPar6*/, /*uPar7*/, /*uPar8*/, /*uPar9*/, /*lUnderline*/, /*lItalic*/)

  ::FControl := TSay():Create( ::getRendered():getParent():getRender():getControl(), , , , , oFont)
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVTitle()
	if .F.
    	_ADVTitle()
	endif
return