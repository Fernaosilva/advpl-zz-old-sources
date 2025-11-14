// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVDialog - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWidAdvpl
Classe base que representa um componente visual container ADVPL

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVDialog from ADVWidget

	//Construtor
	method ADVDialog() constructor

	//Destrutor
	method _endADVDialog()

	//Métodos
	method doRefresh()
	
	method activate()
	method close()
	method canClose()
  method initControl()
  
  method dispose()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVDialog
Cria uma nova instância de ADVDialog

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
method ADVDialog(aoRendered) class ADVDialog

	paramtype 0 var aoRendered as object
	
	::ADVWidget(aoRendered)
	aAdd(::FClassesName, "ADVDIALOG")
   
return

method _endADVDialog() class ADVDialog

  ::_endADVWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} activate
Ativa o objeto visual

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method activate() class ADVDialog 
  local aAnchor := ::getRendered():getAnchor()
  local lCenter, lMax, oControl
               
  lCenter := iif(isNull(aAnchor[1]), .F., aAnchor[1] == "CENTER") .and. ;
             iif(isNull(aAnchor[2]), .F., aAnchor[2] == "CENTER")
  lMax := iif(isNull(aAnchor[1]), .F., aAnchor[1] == "FULL") .and. ;
          iif(isNull(aAnchor[2]), .F., aAnchor[2] == "FULL")

  //TODO: Tratar os alinhamentos do dialog (left, top...)
  oControl := ::getControl()
  if lMax
    oControl:nWidth := 900
    oControl:nHeight := 550
    oControl:nTop := 75
    oControl:nLeft:= 60
    //oControl:lMaximized := .t.
    lCenter := .F.
  endif

  ::getControl():activate(/*[ uParam1]*/, /*[ uParam2]*/, /*[ uParam3]*/, lCenter, { || ::canClose() } /*[ bValid]*/, /*[ uParam6]*/, ;
                  /*[ bInit]*/, /*[ uParam8]*/, /*[ uParam9]*/ )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} close
Fecha o objeto visual

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method close() class ADVDialog 
  local oControl := ::getControl()
  local nResult

  if !isNull(oControl)   //EV_CLOSE_VIEW com multiplas chamadas
    nResult := oControl:nResult

    if !( nResult == 2)
      oControl:end()
    endif

    ::remove()
  endif
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} canClose
Fecha o objeto visual

@author		0000 - BI TEAM            
@version	P11 
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method canClose() class ADVDialog 
 
 if (::getControl():nResult == 2)
   ::getRendered():close(RC_CANCEL)
 endif
   
return .t.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Método que força a atualização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVDialog
  local oControl := ::getControl()
    
  oControl:nTop      := ::FRendered:getPxTop()
  oControl:nLeft     := ::FRendered:getPxLeft()
  oControl:nWidth    := ::FRendered:getPxWidth()
  oControl:nHeight   := ::FRendered:getPxHeight()

  oControl:cCaption  := ::FRendered:getCaption()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVDialog

  ::FControl := TDialog():New( /*[nTop]*/, ;
								 /*[nLeft]*/, ;
								 /*[nBottom]*/, ;
								 /*[nRight]*/, ;
								 /*[cCaption]*/, ;
								 /*[uParam6]*/, ;
								 /*[uParam7]*/, ;
								 /*[uParam8]*/, ;
								 iif(!::FRendered:getPopUp(),WS_POPUP,nil),;
								 /*[nClrText]*/, ;
								 /*[nClrBack]*/, ;
								 /*[uParam12]*/, ;
								 /*[oWnd]*/, ;
								 .T./*[lPixel]*/, ;
								 /*[uParam15]*/, ;
								 /*[uParam16]*/, ;
								 /*[uParam17]*/, ;
								 /*[nWidth]*/, ;
								 /*[nHeight]*/ )	
 
return
      
method dispose() class ADVDialog
  
  _Super:dispose()
  
return
  
  
  

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVDialog()
	if .F.
    	_ADVDialog()
	endif
return