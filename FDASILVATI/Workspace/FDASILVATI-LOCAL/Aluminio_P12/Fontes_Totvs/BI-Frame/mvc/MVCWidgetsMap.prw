// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCWidgetsMap - Mapa de widgets (componentes visuais)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

#translate BUILD_NAME(<x>) => ( '_IID_' + self:FInternalID + "_" + strZero(::childCount() + 1, 4) )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWidgetsMap

Classe para mapeamento entre componentes visuais e modelo

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCWidgetsMap from BIFWList
  data FFldsMap
  data FFldsValue
  data FView
  
	method MVCWidgetsMap() constructor
	method _new() constructor
	method _endMVCWidgetsMap()

  method setView()
  method getView()

	method addWidget()
	method removeWidget()
	method getWidget()

	method widgetCount()

	method flds2Widgets()
	method fld2Widget()
	method values2Widgets()

  method doWiProcEvent()

	method newField()
	method newLblField()
  method newLookField()
	
	method newTextBox()
	method newCheckBox()
	method newPanel()
	method newButton() 
	method newLabel()
	method newTitle()
	method newStatusBar()

	method newComboBox()
	method newListBox()

	method newGrid()

	method newTree()
	method newTreeItem()
	method newTreeNode()

	method newMarkBrowse()

	method newWidget()

	method newLayer()
	method newLayPanel()
	method newIFrame()
	method newChart()
	method newTable()

  method newVSpacer()
  method newHSpacer()
  method newGroup()
  method newPage() 

 	method newCollection()
 	method newPresentation()

	method newImage() 

 	method getValue()
 	method setValue()
 	
 	method getwidgets()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWidgetsMap
Método construtor

@param     oOwner Objeto pai                    
@param     oWidgetPai Widget container
@param     oFldsMap Mapa de campos do modelo
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------      
method MVCWidgetsMap(oFldsMap, aoView ) class MVCWidgetsMap

	paramtype 0 var oFldsMap	as object optional

	::BIFWList(, { |x,y| x:getName() == y:getName() } )

	aAdd(::FClassesName, "MVCWIDGETSMAP")

  ::FView := aoView
  ::FFldsValue := bifwList():bifwList(, { |x,y| x:getName() == y:getName()})
  
	//se informado o mapa de campos, mapear os campos para objetos visuais automaticamente
	if valtype( oFldsMap ) == "O"
	  ::FFldsMap := oFldsMap
		::Flds2Widgets()
	endif
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCWidgetsMap()
Método destrutor

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCWidgetsMap() class MVCWidgetsMap

  release object ::FFldsValue
  ::FFldsMap := nil
  ::FView := nil

	::_endBIFWList()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addWidget
Adiciona um novo objeto visual

@param     oWidget Objeto visual
@param     cWidgetPai Nome do widget container
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
/*/
//-------------------------------------------------------------------------------------
method addWidget( oWidget, acVOName ) class MVCWidgetsMap
  local nPos
    
  paramtype 0 var oWidget as object 
  paramtype 1 var acVOName as character optional default ""

  oWidget:setView(::getView())
  ::addChild( oWidget )

  if !empty(acVOName)
    acVOName := upper(acVOName)
    nPos := ::FFldsValue:scan({|x| x:getName() == acVOName})
    if nPos  == 0
      oVO := ::FFldsValue:addChild(BIFWValueObj():BIFWValueObj(acVOName))
    else
      oVO := ::FFldsValue:childByPos(nPos)
    endif  
    oWidget:setVO(oVO)
  endif  
  
return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} removeWidget
Remove um novo objeto visual

@param     oWidget Objeto visual
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    lRet indica se a exclusão foi realizada com sucesso
/*/
//-------------------------------------------------------------------------------------
method removeWidget( oWidget ) class MVCWidgetsMap

return ::removeChild(oWidget)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getWidget
Retorna um objeto visual presente no mapa

@param     cName Nome do objeto 
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    oRet Objeto visual solicitado
/*/
//-------------------------------------------------------------------------------------
method getWidget( cName ) class MVCWidgetsMap
	local oRet := nil
	local nPos := 0, nPos2 := 0

	paramtype 0 var cName as character

	cName := upper( cName )
	nPos := ::scan({ |x| cName == upper( x:getName() ) } )

	if nPos > 0
		oRet := ::childByPos( nPos )
	else
	  nPos2 := ::scan({ |x| x:instanceOf("MVCCustomWidget") } )
	  while nPos2 > 0
	    oAux := ::childByPos( nPos2 )
	    oRet := oAux:getWidget(cName)
	    if isNull(oRet)
	      nPos2 := ::scan({ |x| x:instanceOf("MVCCustomWidget") }, nPos2+1 )
	    endif
	  enddo
	endif

return oRet  

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} widgetCount()
Retorna a quantidade de widgets

@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    nCount Quantidade de widgets adicionados
/*/
//-------------------------------------------------------------------------------------
method widgetCount() class MVCWidgetsMap
return ::childCount()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} flds2Widgets
Converte mapeamento de campos em um mapeamento de objetos visuais

@param     oFldsMap Mapa de campos do model
@param     oWidgetPai Widget container
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    oRet Objeto visual solicitado
/*/
//-------------------------------------------------------------------------------------
method flds2Widgets()  class MVCWidgetsMap
	local oField		:= nil
	local aFields		:= {}
	local nLen			:= 0
	local nAux			:= 0

	aFields := ::FFldsMap:getChildren()

	nLen := len( aFields )
	for nAux := 1 to nLen
		oField := aFields[nAux]
    ::fld2Widget(oField:getName())
	next

return                        


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} fld2Widget
Converte o campo em um mapeamento de objeto visuai

@param     oFldsMap Mapa de campos do model
@param     oWidgetPai Widget container
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    oRet Objeto visual solicitado
/*/
//-------------------------------------------------------------------------------------
method fld2Widget(acFieldName, acAlias, alReadOnly)  class MVCWidgetsMap
	local oField		:= nil
	local oWidget		:= nil
	
	local cName			:= ""
	local cFldType		:= ""
	local nFldLen		:= 0
	local nFldDec		:= 0
	
	local aMultiValues	:= {}
	
	local xValue		:= nil
	
	local cLabel      := ""
	
	local oFldsMap	:= ::FFldsMap

	paramtype 2 var alReadOnly as logical optional default .f.
  
	if empty(acAlias)	
		acAlias := nil
	endif  

	if "#" $ acFieldName
		acAlias := substr(acFieldName, rat("#", acFieldName)+1)
		acFieldName := substr(acFieldName, 1, rat("#", acFieldName)-1)
	endif
   
  oField := oFldsMap:getField(acFieldName)
	cName := upper( oField:getName() )
	
	if oField:isMultiValues()
		aMultiValues := oField:getValuesList()
	else
		aMultiValues := {}
	endif

	cLabel := oField:getLabel() + cLabel

	cFldType := oField:getType()
	nFldLen := oField:getLen()
	nFldDec := oField:getNDec()
	
	xValue := oField:getValue()
	
	//Componente
	if !alReadOnly .and. oField:isLookup()
		oWidget := ::newLookField( cName, cFldType, nFldLen, nFldDec, cLabel, acAlias, oField:getLookupDef() )
	else
		oWidget := ::newLblField( cName, cFldType, nFldLen, nFldDec, aMultiValues, cLabel, acAlias )
	endif

  if isNull(oField:getCalcExp())
	  if !( valtype( xValue ) == "U" )
		  oWidget:setValue( xValue )
	  endif
  endif
  
	if oField:isRequired()
		oWidget:addStyle( "bi-field-required" )
	endif

return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} flds2Widgets
Converte mapeamento de campos em um mapeamento de objetos visuais

@param     oFldsMap Mapa de campos do model
@param     oWidgetPai Widget container
@author    0000 - BI TEAM            
@version   P11 
@since	   10/08/2009
@return    oRet Objeto visual solicitado
/*/
//-------------------------------------------------------------------------------------
method values2Widgets() class MVCWidgetsMap
	local oField		:= nil
	local oWidget		:= nil  
	local aFields		:= {}

	local nLen			:= 0
	local nAux			:= 0

	local cName			:= ""
	local xValue		:= nil
  local oFldsMap := ::FFldsMap

  if !isNull(oFldsMap)
  	aFields := oFldsMap:getChildren()

  	nLen := len( aFields )
  	for nAux := 1 to nLen
  		oField := aFields[nAux]

  		cName := upper( oField:getName() )

  		xValue :=  oField:getValue()
		
  		if !( valtype( xValue ) == "U" )
  		   oWidget := ::getWidget(cName)
  			oWidget:setValue( xValue )
  		endif
  	next
  endif
return                        

//-------------------------------------------------------------------------------------
method getwidgets() class MVCWidgetsMap

return ::Fwidgets

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newLblField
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
method newLblField( cName, cFldType, nFldLen, nFldDec, aMultiValues, cCaption, acAlias ) class MVCWidgetsMap
   local oWidget := ::newField( cName, cFldType, nFldLen, nFldDec, aMultiValues, .T., acAlias ) 
   
   oWidget:setCaption( cCaption )

return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newLookField
Cria um widget para campos de dados com lookup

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
method newLookField( cName, cFldType, nFldLen, nFldDec, cCaption, acAlias, aoLookupDef) class MVCWidgetsMap
   local oWidget

   paramtype 0 var cName as character optional
   paramtype 1 var cFldType as character optional default "C"   
   paramtype 2 var nFldLen as numeric optional
   paramtype 3 var nFldDec as numeric optional
   paramtype 4 var cCaption as character optional default cName
   paramtype 5 var acAlias as character optional default cName

   oWidget := ::addWidget(MVCLblLookup():MVCLblLookup( acAlias, { cFldType, nFldLen, nFldDec, aoLookupDef }), cName)
   oWidget:setCaption( cCaption + "#" )

return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newField
Cria um widget para campos de dados

@param		cName Nome do widget
@param		cFldType Tipo do campo
@param		nFldLen Tamanho do campo
@param		nFldDec Casas decimais
@param		aMultiValues Array para campos multivalorados
@param		lLblField Indica que deve ser criado um componente do tipo label
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newField( cName, cFldType, nFldLen, nFldDec, aMultiValues, lLblField, acAlias ) class MVCWidgetsMap
	local oWidget := nil
	local aItems := {}

  paramtype 0 var cName as character optional default BUILD_NAME("_FLD")

	paramtype 0 var cName         as character
	paramtype 1 var cFldType      as character
	paramtype 2 var nFldLen       as numeric
	paramtype 3 var nFldDec       as numeric
	paramtype 4 var aMultiValues  as array optional default {}
	paramtype 5 var lLblField     as logical optional default .F.
	paramtype 6 var acAlias       as character optional default cName

	do case
		case len( aMultiValues ) > 0
			oWidget := ::newComboBox( cName, lLblField, acAlias )
			aEval( aMultiValues, {|x| aAdd( aItems, {x[1], x[2]} ) } )
			oWidget:setItems( aItems )

		case cFldType == "L"
			oWidget := ::newCheckBox( cName, lLblField, acAlias )

		case cFldType == "C" .or. cFldType == "M"
			oWidget := ::newTextBox( cName, cFldType, nFldLen, nil, lLblField, acAlias )
			
		case cFldType == "N"
			oWidget := ::newTextBox( cName , cFldType, nFldLen, nFldDec, lLblField, acAlias )

		case cFldType == "D"
			oWidget := ::newTextBox( cName, cFldType, nil, nil, lLblField, acAlias )

		otherwise
			oWidget := ::newTextBox( cName , cFldType, nFldLen, nil, lLblField, acAlias )
	endcase

return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newCollection
Importa collection view

@param		cName Nome do panel que será criado
@param		cId Id da collection
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newCollection( cName, cId ) class MVCWidgetsMap

  paramtype 0 var cName as character optional default BUILD_NAME("_CLC")

return ::addWidget( ::getView():getController():getViewCollection( cId ) )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newPresentation
Adiciona apresentação

@param		cName Nome do panel que será criado
@param		cId Id da collection
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newPresentation(cName) class MVCWidgetsMap
  local oWidget := nil
  local oWidMap := nil

  oWidget := ::getView():getController():getPresentation(cName)
  oWidMap := oWidget:getWidMap()
  oWidMap:setFreeChildren(.F.)
  ::getView():optNotify(oWidget:getUID(), .f.)
  oWidMap:eval({ |x| self:addWidget(x) })

return ::addWidget( oWidget )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newComboBox
Cria um widget do tipo combobox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newComboBox( cName, lLblField, acAlias ) class MVCWidgetsMap
  local oWidget := nil

  paramtype 0 var cName as character optional default BUILD_NAME("_CBB")
  paramtype 1 var lLblField as logical optional default .F.
  paramtype 2 var acAlias as character optional default cName

  if lLblField
     oWidget := ::addWidget(MVCLblComboBox():MVCLblComboBox( acAlias ), cName)
  else
     oWidget := ::addWidget(MVCComboBox():MVCComboBox( acAlias ), cName)
  endif

return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newListBox
Cria um widget do tipo listbox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newListBox(cName, lLblField, acAlias, alHeader, alSorteable ) class MVCWidgetsMap
  local oWidget := nil

  paramtype 0 var cName as character optional default BUILD_NAME("_LST")
  paramtype 1 var lLblField as logical optional default .F.
  paramtype 2 var acAlias as character optional default cName
  paramtype 3 var alHeader as logical optional default .F.
  paramtype 4 var alSorteable as logical optional default .f.

   if lLblField
      oWidget := ::addWidget(MVCLblListBox():MVCLblListBox(acAlias, { alHeader }, alSorteable), cName)
   else
      oWidget := ::addWidget(MVCListBox():MVCListBox(acAlias, alHeader, alSorteable), cName)
   endif

return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newLabel
Cria um widget do tipo Label

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newLabel( cName ) class MVCWidgetsMap
  paramtype 0 var cName as character optional default BUILD_NAME("_LBL")
return ::addWidget(MVCLabel():MVCLabel( cName ))

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTitle
Cria um widget do tipo Title

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newTitle( cName ) class MVCWidgetsMap
  paramtype 0 var cName as character optional default BUILD_NAME("_LBL")
return ::addWidget(MVCTitle():MVCTitle( cName ))

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newCheckBox
Cria um widget do tipo CheckBox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newCheckBox( cName, lLblField, acAlias ) class MVCWidgetsMap
   local oWidget := nil

   paramtype 0 var cName as character optional
   paramtype 1 var lLblField as logical optional default .F.
   paramtype 2 var acAlias as character optional default cName

   if lLblField
      oWidget := ::addWidget(MVCLblCheckBox():MVCLblCheckBox( acAlias ), cName)
   else
      oWidget := ::addWidget(MVCCheckBox():MVCCheckBox( acAlias ), cName)
   endif

return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTextBox
Cria um widget do tipo TextBox

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newTextBox( cName , cFldType, nFldLen, nFldDec, lLblField, acAlias ) class MVCWidgetsMap
   local oWidget := nil

   paramtype 0 var cName as character optional
   paramtype 1 var cFldType as character optional default "C"   
   paramtype 2 var nFldLen as numeric optional
   paramtype 3 var nFldDec as numeric optional
   paramtype 4 var lLblField as logical optional default .F.
   paramtype 5 var acAlias as character optional default cName

   if lLblField
      oWidget := ::addWidget(MVCLblTextBox():MVCLblTextBox( acAlias, { cFldType, nFldLen, nFldDec } ), cName)
   else
      oWidget := ::addWidget(MVCTextBox():MVCTextBox( acAlias, cFldType, nFldLen, nFldDec ), cName)
   endif

   oWidget:setMultiLine(cFldType == "M")

return oWidget

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newPanel
Cria um widget container

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newPanel( cName ) class MVCWidgetsMap

  paramtype 0 var cName as character optional default BUILD_NAME("_PNL")

return ::addWidget(MVCPanel():MVCPanel(cName))

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newStatusBar
Cria um widget "StatusBar"

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newStatusBar( cName ) class MVCWidgetsMap

return ::addWidget(MVCStatusBar():MVCStatusBar(cName))

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newButton
Cria um widget do tipo Button

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newButton( cName ) class MVCWidgetsMap

  paramtype 0 var cName as character optional default BUILD_NAME("_BTN")

return ::addWidget( MVCButton():MVCButton(cName) )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newGrid
Cria um widget do tipo Grid

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newGrid( cName ) class MVCWidgetsMap

  paramtype 0 var cName as character optional default BUILD_NAME("_GRD")

return ::addWidget( MVCGrid():MVCGrid(cName) )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setView
Ajusta a propriedade View

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method setView( aoValue ) class MVCWidgetsMap
  
  ::FView := aoValue
  
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getView
Recupera a propriedade View

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method getView( ) class MVCWidgetsMap
  
return ::FView
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doWiProcEvent
Processa eventos gerados pela web interface 

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method doWiProcEvent(acTarget, anEventCode, xParams) class MVCWidgetsMap
	local lRet := .f.

	if ::getFreeChildren()
		lRet := ::eval({ |x| lRet .or. x:doWiProcEvent(acTarget, anEventCode, xParams)})  
	endif  

return lRet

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
method newVSpacer( acName, anWidth) class MVCWidgetsMap
  local oRet 
  
  paramtype 0 var acName as character optional default BUILD_NAME("_SPC")
  paramtype 1 var anWidth as numeric optional default 15
  
  oRet := ::newPanel(acName)
  oRet:setWidth(anWidth)
  oRet:setAlign(VW_ALIGN_LEFT)

return oRet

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
method newHSpacer( acName, anHeight) class MVCWidgetsMap
  local oRet 
  
  paramtype 0 var acName as character optional default BUILD_NAME("_SPC")
  paramtype 1 var anHeight as numeric optional default 15
  
  oRet := ::newPanel(acName)
  oRet:setHeight(anHeight)
  oRet:setAlign(VW_ALIGN_TOP)

return oRet
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newGroup
Cria um widget "Group"

@param		cName Nome do widget
@author		0548 - Alan Cândido
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------   
method newGroup(acName) class MVCWidgetsMap
 
  paramtype 0 var acName as character optional default BUILD_NAME("_FLDSET")
  
return ::addWidget(MVCGroup():MVCGroup(acName))


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newGroup
Cria um widget "Group"

@param		cName Nome do widget
@author		0548 - Alan Cândido
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------   
method newPage(acName) class MVCWidgetsMap

  paramtype 0 var acName as character optional default BUILD_NAME("_WZDPAG")

return ::addWidget(MVCWzdPage():MVCWzdPage(acName))

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newWidget
Cria um widget customizado

@param		cName Nome do widget
@author		0548 - Alan Cândido
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------   
method newWidget(acType, acName, aoController) class MVCWidgetsMap
  local cCmd, oRet

  paramtype 0 var acType as character 
  paramtype 1 var acName as character optional default BUILD_NAME("_WDG")
  paramtype 2 var aoController as object 

  cCmd := "{|oController| _w" + acType + "():" + "_w" + acType + "('" + acName + "', oController) }"
  oRet := eval(&cCmd, aoController) 
  oRet:init()

  oWidMap := oRet:getWidMap()
  oWidMap:setFreeChildren(.F.)

  oWidMap:eval({ |x| self:addWidget(x) })

return ::addWidget(oRet)

//-------------------------------------------------------------------------------------   
method newTree(acName) class MVCWidgetsMap
 
  paramtype 0 var acName as character optional default BUILD_NAME("_TREE")
  
return ::addWidget(MVCTree():MVCTree(acName))

//-------------------------------------------------------------------------------------   
method newLayer(acName) class MVCWidgetsMap
 
  paramtype 0 var acName as character optional default BUILD_NAME("_LYR")
  
return ::addWidget( MVCLayer():MVCLayer(acName) )
      
//-------------------------------------------------------------------------------------   
method getValue(acName) class MVCWidgetsMap

return ::getWidget(acName):getValue()

method setValue(acName, axValue) class MVCWidgetsMap

  ::getWidget(acName):setValue(axValue)

return 

//-------------------------------------------------------------------------------------   
method newLayPanel(acName) class MVCWidgetsMap
 
  paramtype 0 var acName as character optional default BUILD_NAME("_LYRPNL")
  
return ::addWidget( MVCLayPanel():MVCLayPanel(acName) )



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTreeItem
Cria um widget "newTreeItem"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newTreeItem(acName) class MVCWidgetsMap

  paramtype 0 var acName as character optional default BUILD_NAME("_LYRPNL")

return ::addWidget( MVCTreeItem():MVCTreeItem(acName) )


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newTreeNode
Cria um widget "newTreeNode"

@param		oObject Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newTreeNode(acName) class MVCWidgetsMap
  paramtype 0 var acName as character optional default BUILD_NAME("_LYRPNL")
return ::addWidget( MVCTreeNode():MVCTreeNode(acName) )
	                                             


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newIFrame
Cria um widget do tipo I-Frame

@param		acName Nome do widget
@author		BI Team
@version	P11 
@since		19/11/2009
/*/
//-------------------------------------------------------------------------------------   
method newIFrame(acName) class MVCWidgetsMap
  paramtype 0 var acName as character optional default BUILD_NAME("_IFRAME")
return ::addWidget( MVCIFrame():MVCIFrame(acName) )


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newChart
Cria um widget do tipo Gráfico / EJSChart

@param		acName Nome do widget
@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------   
method newChart(acName) class MVCWidgetsMap

  paramtype 0 var acName as character optional default BUILD_NAME("_CHART")

return ::addWidget( MVCEJSChart():MVCEJSChart(acName) )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newChart
Cria um widget do tipo Tabela / Flexigrid

@param		acName Nome do widget
@author		2481 - Paulo R Vieira
@version	P11 
@since		08/12/2009
/*/
//-------------------------------------------------------------------------------------   
method newTable(acName) class MVCWidgetsMap

  paramtype 0 var acName as character optional default BUILD_NAME("_TABLE")

return ::addWidget( MVCFlexigrid():MVCFlexigrid(acName) )
	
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
method _new() class MVCWidgetsMap

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newMarkBrowse
Cria um widget do tipo MarkBrowse

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newMarkBrowse(cName, acAlias) class MVCWidgetsMap

  paramtype 0 var cName as character optional default BUILD_NAME("_MBR")
  paramtype 1 var acAlias as character optional default cName

return ::addWidget(MVCMarkBrowse():MVCMarkBrowse(acAlias), cName)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} newImage
Cria um widget do tipo Image

@param		cName Nome do widget
@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method newImage( cName ) class MVCWidgetsMap

  paramtype 0 var cName as character optional default BUILD_NAME("_IMG")

return ::addWidget( MVCImage():MVCImage(cName) )

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCWidMap()
	if .F.
		_MVCWidMap()
	endif  
return