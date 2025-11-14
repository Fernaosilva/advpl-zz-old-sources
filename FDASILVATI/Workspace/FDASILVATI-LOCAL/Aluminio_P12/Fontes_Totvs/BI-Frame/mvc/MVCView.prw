// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCView - Definição básica da classe de visões (View)
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCView
Classe base que representa um componente visual

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCView from MVCContainer
	data FPropList
  data FPresentation
  data FIdxPresent
  data FStack

	//Construtor
	method MVCView() constructor
	method _new() constructor
	
	//Destrutor
	method _endMVCView()

  method defProperty()
  method setPropValue()
  method getPropValue()
  method notify()
  method newPresentation()
  method getPresentation()
  method removePresentation()
  method doWiProcEvent()
  method pushPresentation()
  method popPresentation()
  method optNotify()
	
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCView
Cria uma nova instância de MVCView

@param       oOwner objeto pai
@param       oWidget container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCView( cName ) class MVCView

	paramtype 0 var cName as character optional default ""

	::MVCContainer(cName)

	aAdd(::FClassesName, "MVCVIEW")
	::FPropList := BIFWProps():BIFWProps(self)
  ::FPresentation := {}
  ::FStack := { -1 }
  ::FIdxPresent := -1
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCView()
Destrói o objeto

@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCView() class MVCView

  release object ::FPropList
	::_endMVCContainer()
  
return

//-------------------------------------------------------------------------------------
method defProperty(acName, acType, axDefault, abChange) class MVCView

return ::FPropList:addProp(acName, acType, axDefault, abChange)
             
method setPropValue(acName, axValue) class MVCView

  ::FPropList:setProp(acName, axValue)
    
return    
  
method getPropValue(acName) class MVCView
  
return ::FPropList:getProp(acName)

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
method _new() class MVCView

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} notify
Trata as notificações

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method notify(anNotifyCode, axParam) class MVCView
  local nInd, nLen

  if anNotifyCode == NC_CHANGE_DATA //Lista de notificações que devem ser propagadas a todas as presentations
    nLen := len(::FPresentation)  
    for nInd := 1 to nLen
      if .t. //::FPresentation[nInd, 3]
        ::FPresentation[nInd, 2]:notify(anNotifyCode, axParam)
      endif  
    next
  elseif !(::FIdxPresent == -1)
    ::getPresentation():notify(anNotifyCode, axParam)
  endif
   
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPresentation
Recupera o "controller".

@author      0000 - BI TEAM            
@version   P11
@since      14/09/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method getPresentation(acPresentation, acName, alBeNotified) class MVCView
  local nPos, oRet, cTarget

  paramtype 0 var acPresentation as character optional
  paramtype 1 var acName as character optional default acPresentation

  if valType(acPresentation) == "C"
    cTarget := upper(acPresentation) + "#" + upper(acName)
    nPos := ascan(::FPresentation, { |x| x[1] == cTarget })
    if nPos == 0 
      oRet := ::newPresentation(acPresentation, acName)
      nPos := len(::FPresentation)
    else  
      oRet := ::FPresentation[nPos, 2]
    endif
    ::FIdxPresent := nPos
  elseif ::FIdxPresent == -1
    oRet := ::getPresentation("default")
  else  
    oRet := ::FPresentation[::FIdxPresent, 2]
  endif

return oRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newPresentation
Recupera o "controller".

@author      0000 - BI TEAM            
@version   P11
@since      14/09/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method newPresentation(acPresentation, acName) class MVCView
  local nPos, oRet, cTarget

  paramtype 0 var acPresentation as character 
  paramtype 1 var acName as character 

  cTarget := upper(acPresentation) + "#" + upper(acName)
  nPos := ascan(::FPresentation, { |x| x[1] == cTarget })
  if nPos == 0 
    oRet := ::execCommand(acPresentation) 
    if upper( acName ) == "#UID"
      cTarget := upper(acPresentation) + "#" + oRet:getUID()
    endif
    oRet:FName := cTarget
    aAdd(::FPresentation , { cTarget, oRet, .t. })
    nPos := len(::FPresentation)
    ::FIdxPresent := nPos
  else  
    RAISE DUPLICATE OBJECT ID cTarget
  endif
      
return oRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} removePresentation
Remove uma apresentação

@author      0000 - BI TEAM            
@version   P11
@since      14/09/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method removePresentation(aoPresentation) class MVCView
  local nPos

  paramtype 0 var aoPresentation as object
  
  nPos := ascan(::FPresentation, { |x| x[2]:getUID() == aoPresentation:getUID() })
  if !(nPos == 0 )                                  
    aDel(::FPresentation, nPos)
    aSize(::FPresentation, len(::FPresentation) - 1)
    if ::FIdxPresent == nPos
      ::FIdxPresent := -1
    endif  
  endif
      
return          

method doWiProcEvent(acTarget, anEventCode, xParams) class MVCView

return ::getPresentation():doWiProcEvent(acTarget, anEventCode, xParams)

method pushPresentation() class MVCView

  aAdd(::FStack, ::FIdxPresent )

return

method popPresentation() class MVCView

  aSize(::FStack, len(::FStack) - 1 )
  ::FIdxPresent := atail(::FStack) 

return

method optNotify(acUID, alBeNotified) class MVCView
  local nPos := ascan(::FPresentation, {|x| x[2]:getUID() == acUID })
  
  if nPos > 0
    ::FPresentation[nPos, 3] := .t.  
  endif

return   

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCView()
	if .F.
		_MVCView()
	endif
return
