// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCLblLookup - Widget Panel
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblLookup
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLblLookup from MVCLabeled
	data FResult

  method MVCLblLookup() constructor
	method _new() constructor
  method _endMVCLblLookup()

  method setResult()
	method getResult()

  method initWidget()
  method adjIntPos()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLblLookup
Cria uma nova instância de MVCLblLookup

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLblLookup( cName, aaParams) class MVCLblLookup
                              
  ::MVCLabeled(cName, aaParams)

  aAdd(::FClassesName, "MVCLBLLOOKUP")

  ::setHeight(::getHeight() + ::FLabel:getHeight() + ::FResult:getHeight() )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCLblLookup
Finaliza a instância de MVCLblLookup

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCLblLookup() class MVCLblLookup

  release object ::FResult
  ::_endMVCLabeled()
  
return

// --------------------------------------------------------------------------------------
method initWidget(aaParams) class MVCLblLookup
  local oRet, oVO

	oRet := MVCTextBox():MVCTextBox( "_TXT_" + ::FName, aaParams[1], aaParams[2], aaParams[3] )
  oRet:setLookupDef(aaParams[4])

	::FResult := MVCTextBox():MVCTextBox( "_LKP_" + ::FName, "C", 255, 0 )
  ::FResult:setParent(Self)
	::FResult:setHeight( VW_WIDGET_HEIGHT )
	::FResult:setAlign( VW_ALIGN_TOP )
  ::FResult:setEnabled(.F.)

  oVO := BIFWValueObj():BIFWValueObj("")
  ::FResult:setVO(oVO)
  oVO:setText( { || oRet:getLookupDef():getResultText() })
  
return oRet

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
method _new() class MVCLblLookup

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} adjIntPos
Ajusta as dimensões e o posionamento dos componentes internos

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method adjIntPos() class MVCLblLookup
  local nAux
   
  _Super:adjIntPos()
            
  nAux := ::getPxHeight() - ::getLblHeight() - 5
  
  if (::FLblAlign == VW_ALIGN_TOP) .or. (::FLblAlign == VW_ALIGN_BOTTOM)
     ::FWidget:setHeight( int(nAux / 2) )
  endif
  
  ::FWidget:setWidth( ::getPxWidth() - 25)
  ::FResult:setHeight( int(nAux / 2) )
   
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLblLookup()
   if .F.
      _MVCLblLookup()
   endif
return