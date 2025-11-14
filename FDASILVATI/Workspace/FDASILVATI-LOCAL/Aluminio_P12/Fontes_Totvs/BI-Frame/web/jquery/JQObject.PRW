// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : JQUERY
// Fonte  : JQObject - Definição básica da classe de componentes JQuery
// ---------+-----------------------+----------------------------------------------------
// Data	 | Autor					 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido	 | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQObject
Definição básica da classe de componentes JQuery

@author		0548-Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class JQObject from bifwObject
	data FObjID
	data FHtmOwner
	data FIDController
	data FEvents
	data FName
	data nTop
	data nBottom
	data nLeft
	data nRight
	data nWidth
	data nHeight
	data cCaption
	data Align
	data lVisible
	data lEnabled
	data lReadOnly
	data aStyle
	data aAllStyle
	
	data lAlignJQ	
	data FToolTip 
	

	data FResizable
	
	data FDroppable	//booleano indicando que objeto pode ou não receber drop
	data FDropScope	//scopo dos objetos que aceitam o drag do objeto atual
	data FDraggable	//booleano indicando que objeto pode ou não gerar drag
	data FDragScope	//scopo dos objetos que aceitam o drop do objeto atual
//	data FDragConstraint	//string 'PARENT' ou array de coordenadas => { x1, y1, x2, y2 }
//	data FDragGrid			//array que indica o tamanho do deslocamento => { x, y }
	data FDragHandleUID		//id do elemento que deve ser utilizado como handle
	data FDragHelper  
	data FDragOnContainer	//Boolean Mover apenas dentro do objeto pai


	//Construtor
	method JQObject() constructor
	method _new() constructor

	//Destrutor
	method _endJQObject()

	method build()
	method refresh()
	method doRefresh()
	method getSelector()
	method remove()

	method afterBuild()
	method getParentControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQObject
Cria uma nova instância de JQObject

@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method JQObject(aoHtmOwner) class JQObject

	paramtype 0 var aoHtmOwner as object

	::bifwObject()

	aAdd(::FClassesName, "JQOBJECT")

	::FHtmOwner 		:= aoHtmOwner
	::FSerializable	:= .F.
	::lAlignJQ			:= .T.
	::Align 				:= CONTROL_ALIGN_NONE
	::aStyle				:= {}
	::aAllStyle			:= {}
	::FDragHelper		:= HELPER_CLONE
	::FResizable		:= .F.
	::lEnabled			:= .T.
	::lVisible			:= .T.
	::FToolTip			:= ""

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQObject
Finaliza a instância de JQObject

@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQObject class JQObject

	::FHtmOwner 		:= nil
	::aStyle				:= nil
	::aAllStyle			:= nil
  ::_endbifwObject()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Cria uma nova instância de JQObject

@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQObject
	local nInd 		:= 0
	local nLen 		:= 0
	
	local aPost 	:= {}
	local nParm 	:= 0
	local cParm 	:= "" 
	local cEventJs	:= ""   
	local cCloseJs	:= ""   
	
	local aJsEvent	:= {} 
    
	nLen := len(::FEvents)

	for nInd := 1 to nLen
		nParm := 0
    	cParm := ""
    	cEventJs := ""
    	cCloseJs := ""
		aPost := {}   
		
		aJsEvent := ::FEvents[nInd][4]

		nEvent := ::FEvents[nInd, 1]				
		aadd(aPost, { "_event", ::FObjID + ":" + int2Hex( abs( nEvent ), 4) })

		//Função do cliente em java script
		if len(aJsEvent) > 0 
			aadd(aPost, { "CLIENT_RETURN", "js:pOut.cReturn" })            
	
			//Parametros
			cParm := "pOut"
			for nParm := 1 to len(aJsEvent[2]) 			
				if valtype(aJsEvent[nParm]) == "N"
					cParm += "," +  bifwStr(aJsEvent[2][nParm])
				elseif valtype(aJsEvent[2][nParm]) == "L" 
					cParm += "," +  iif(aJsEvent[2][nParm],"true","false")
				else
					cParm += ",'" +  bifwStr(aJsEvent[2][nParm]) + "'"
				endif
			next                                               
			
			cEventJs += 'var pOut = {hasPost:true,cReturn:""};' + CRLF
			cEventJs += aJsEvent[1] + "(" +cParm + ")" + CRLF
			cEventJs += "if (pOut.hasPost) {" + CRLF
			
			cCloseJs := "}"
		endif
	   
	   wiHttpSend( ::getSelector() )
	
		if nEvent == EV_MOUSE_CLICK
			wiHttpSend(" .bind('click', function(){")
			wiHttpSend("    if (!$(this).hasClass('disabled')) {")
			wiHttpSend(cEventJs)
			wiHttpSend( wiAjaxPost("postForm", aPost) )			
			wiHttpSend(cCloseJs)
			wiHttpSend("    }")
			wiHttpSend(" })")

			wiHttpSend(" .bind('keydown', function(e){")
			wiHttpSend("    if (!$(this).hasClass('disabled')) {")
			wiHttpSend("       if ((e.keyCode == 13) || (e.keyCode == 32)) {")
			wiHttpSend("          $(this).click();")
			wiHttpSend("       }")
			wiHttpSend("    }")
			wiHttpSend(" })")
		elseif nEvent == EV_CHANGE_VALUE
			wiHttpSend("$('#" + ::FObjID + "').bind('change', function(){")
			wiHttpSend(cEventJs)
			wiHttpSend( wiAjaxPost("postForm", aPost) )
			wiHttpSend(cCloseJs)
			wiHttpSend(" })") 
			
			wiHttpSend( ::getSelector() )
			
		elseif nEvent == EV_DRAG_DROP
			aadd(aPost, { "DRAG_ID", "js:ui.draggable.attr('wiID')" })
			aadd(aPost, { "STYLE", "js:ui.draggable.attr('class')" })
			aadd(aPost, { "POS_X", "js:posX" })
			aadd(aPost, { "POS_Y", "js:posY" })
		
			wiHttpSend(" .bind('drop', function(event, ui){")
	  		wiHttpSend(" var currentPos = getMousePosition(event);")
			wiHttpSend(" var currentRec = this.getClientRects()[0];")     
			wiHttpSend(" var posX = currentPos.x - currentRec.left;")
			wiHttpSend(" var posY = currentPos.y - currentRec.top;")

			wiHttpSend("    if (!$(this).hasClass('disabled')) {")
			wiHttpSend(cEventJs)
			wiHttpSend( wiAjaxPost("postForm", aPost) )			
			wiHttpSend(cCloseJs)											
			wiHttpSend("    }")

			wiHttpSend(" })")
		endif
	next

	if ::FDroppable
		wiHttpSend(" .droppable({scope:'" + ::FDropScope + "' , activeClass:'bi-dragactive', hoverClass:'bi-draghover'})"  )
	endif
	
	if ::lAlignJQ
		wiHttpSend(" .addClass('pos-abs')")
	endif

	if ::FResizable
		wiHttpSend(" .resizable({maxHeight: 3500, " +;
								"maxWidth: 3500, " +;
								"minHeight: 10, " +;
								"minWidth: 10, " +;
								"ghost: false, " +;
								"animate: false, " +;
								"start: function(event, ui) { " +;
									"$(this).append('<div id=\'mask_" + ::FObjID + "\' style=\'z-index:9999;background-color:black;opacity:0.1;filter:alpha(opacity=10);top:0px;left:0px;bottom:0px;right:0px;position:absolute;\'></div>'); " +;
								"}, " +;
								"stop: function(event, ui) { " +;
									"$('#mask_" + ::FObjID + "').remove(); " +;
								"} " +;
								"})")
	endif

	//Atenção! Definir Draggable por ultimo	
	if ::FDraggable              
		wiHttpSend(" .attr('wiID', '" + ::FObjID + "')")
		wiHttpSend(" .draggable({scope: '" + ::FDragScope + "'" +;
					 ", helper: '" + ::FDragHelper + "'" +;
					 iif(empty(::FDragHandleUID),"",", handle: '#" + ::FDragHandleUID + "'") + ;
					 ", zIndex:999999" +;
					 ", appendTo: 'body'" +;
					 ", scroll: true" +;
					 iif(::FDragOnContainer,", containment: 'parent'","")+ "})" )
	endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} refresh
Refresh padrão.

@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method refresh() class JQObject
	local cDom := ::getSelector()
	local i	   := 0
	
	if ::lAlignJQ
	
		if !isNull( ::nLeft )
			wiHttpSend(cDom + ".css('left', '" +  cValToChar(::nLeft) + "px')")
		endif
	
		if !isNull( ::nRight )
			wiHttpSend(cDom + ".css('right', '" +  cValToChar(::nRight) + "px')")
		endif
	
		if !isNull( ::nTop )
			wiHttpSend(cDom + ".css('top', '" + cValToChar(::nTop) + "px')")
		endif
	
		if !isNull( ::nBottom )
			wiHttpSend(cDom + ".css('bottom', '" + cValToChar(::nBottom) + "px')")
		endif
	
		if !isNull( ::nWidth )
			wiHttpSend(cDom + ".css('width', '" + wiBuildMeasure(::nWidth) + "')")
		endif
	
		if !isNull( ::nHeight )
			wiHttpSend(cDom + ".css('height', '" + wiBuildMeasure(::nHeight) + "')")
		endif	 
	endif
			
	//Adicionando classes
	for i := 1 to len(::aStyle[1]) 
		wiHttpSend(cDom + ".addClass('" + ::aStyle[1][i] +"')" )
	next
	
	//Removendo classes
	for i := 1 to len(::aStyle[2]) 
		wiHttpSend(cDom + ".removeClass('" + ::aStyle[2][i] +"')" )
	next

	if ::lVisible
		wiHttpSend(cDom + ".show()" )
	else
		wiHttpSend(cDom + ".hide()" )
	endif  

	wiHttpSend(cDom + ".removeAttr('disabled')" )
	wiHttpSend(cDom + ".removeClass('disabled')" )

	if !::lEnabled
		wiHttpSend(cDom + ".attr('disabled','disabled')" )
		
		wiHttpSend(cDom + ".addClass('disabled')" )
	endif

	wiHttpSend(cDom + ".removeClass('readonly')" )
	if ::lReadOnly
		wiHttpSend(cDom + ".addClass('readonly')" )
	endif


	if !Empty(::FToolTip)
		wiHttpSend(cDom + ".attr('title','" + ::FToolTip + "')" )		
	endif

	::doRefresh()
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Refresh específico dos componentes

@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQObject

return
		

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Retorna objeto DOM
		
@return		String
@version		P11
@since		02/12/2009
/*/
//-------------------------------------------------------------------------------------
method getSelector() class JQObject
return "$('#" + ::FObjID + "')"



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} remove
Remove o objeto
		
@version		P11
@since		02/12/2009
/*/
//-------------------------------------------------------------------------------------
method remove() class JQObject

	wiHttpSend(::getSelector() + ".remove()")

return 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} afterBuild
Método executado após o render

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method afterBuild() class JQObject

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
method _new() class JQObject

return

method getParentControl() class JQObject

return ::FHtmOwner:getRendered():getParent():getRender():getControl()

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQObject()
	if .F.
			_JQObject()
	endif
return