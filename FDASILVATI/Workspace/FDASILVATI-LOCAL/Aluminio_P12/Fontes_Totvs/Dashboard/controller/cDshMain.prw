// Projeto: DashBoard
// Modulo : Controller
// Fonte  : cDshMain - Controle para Dashboard
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 10.12.09 | Lucio Pelinson    | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "dshDash.ch"

#define WID_UID		 1
#define WID_TOP		 2
#define WID_LEFT	 3
#define WID_WIDTH	 4
#define WID_HEIGHT	 5



// ======================================================================================
// Definicao da visão Principal - DashBoard
// ======================================================================================
register controller DshMain 
   model DshDashboard
   view DshMain

//---------------------------------------------------------------------------------------
command DshMain()
  local oDshMain := ::getPresentation()

  oDshMain:activate()

end command 


//---------------------------------------------------------------------------------------
command loadTree() 
	local aDataWid	:= {}
	local aDataDsh	:= {}
	local aDataSld	:= {}

	aDataWid := call getList() of biGetModel("DSHWIDGET")
	aDataDsh := call getDashboards() of self
	aeval(aDataDsh,{|x| aadd(aDataWid,x)} )
	/*aDataSld := call getList() of biGetModel("DshSlideshow")
	aeval(aDataSld,{|x| aadd(aDataWid,x)} )*/
	
return aDataWid


//---------------------------------------------------------------------------------------
command getDashboards()
	Local aRet := call getList() of biGetModel("DSHDASHBOARD")
end command return ( aRet )

//---------------------------------------------------------------------------------------
command reLoadTree()
	local oTree			:= ::getPresentation("default") //presentation:getWidget("TREE1")
	local oTreeParent 	:= oTree:getParent()   

	oTree:dispose() 
	call loadTree() of ::getView()
	oTree:setParent(oTreeParent)
	oTree:render()

end command


//---------------------------------------------------------------------------------------
command newWzd(typeWidget)
	Local oWzd 

	if typeWidget == "DASHBOARD"
		oWzd := biGetController("DSHDASHBOARD")
		call show() of oWzd

	elseif typeWidget == "SLIDESHOW"
		oWzd := biGetController("DSHSLIDESHOW")
		call show() of oWzd
		
	else
		oWzd := biGetController("DSHWIDGET")	
		call show(typeWidget) of oWzd
		
	endif

end command


//---------------------------------------------------------------------------------------
command buildWidget(cWidgetID)
	Local oControl 	:= biGetController("DSHWIDGET")
	Local oPnlView	:= nil

	oPnlView 	:= oControl:execCommand("buildWidget",cWidgetID, self )

end command return (oPnlView)


command closeWidGet(oWidget)
	oWidget:dispose()
	oWidget:setParent(nil)                                 
	::getPresentation():getWidget("EDITOR"):getWidMap():removeWidget( oWidget )
end command   


command closeAllWidGet()
	Local aWidget	:= {}
	Local nPos		:= 0
	aWidget := aClone( ::getPresentation():getWidget("EDITOR"):getWidMap():getChildren() )
	       
	for nPos := 1 to len(aWidget)
		call closeWidGet(aWidget[nPos])	of self
		aWidget[nPos] := nil
		//TODO: Liberar memória
		//aWidget[nPos]:_end()
	next                      
	
	aWidget := nil	

end command  


//---------------------------------------------------------------------------------------
command removeWidget(cIdWidget)
	local lOk 	 := .F.
	local oModel := biGetModel("DshWidget")
	
    //Remove do banco
	lOk := call remove(cIdWidget) of oModel
	if !lOk 
		::getView():notify( NC_DATA_ERROR, oModel:getErrors() )
	endif
end command                              


//---------------------------------------------------------------------------------------
command removeDash(cIdDash)
	local lOk 	 := .F.
	local oModel := biGetModel("DshDashboard")
	
    //Remove do banco
	lOk := call remove(cIdDash) of oModel
	if !lOk 
		::getView():notify( NC_DATA_ERROR, oModel:getErrors() )
	endif
end command


//---------------------------------------------------------------------------------------
command removeSlideShow(cIdSlide)
	local lOk 	 := .F.
	local oCtrl := biGetController("DshSlideshow")

	lOk := call remove(cIdSlide) of oCtrl
end command

//---------------------------------------------------------------------------------------
command saveDshWidget(e) 
	local oParm			:= e:getParam()  //Parametros retornados do JS
	local aWidAt		:= {}            //Lista dos Dshwidgets existentes
	local aWidRet		:= {}            //Lista dos Dshwidgets a ser atualizado
	local aWidPos		:= {}            //Posição do widget
	local oWidget		:= nil           //Objeto widget
	local oModel		:= nil           //Model dshDashWidget
	local oView			:= nil			 //Current View
	local nPos			:= 0     		 //Variavel auxiliar	
	local nAux			:= 0     		 //Variavel auxiliar	
	
	aWidRet := aBIToken(oParm:getCValue("CLIENT_RETURN"),"|", .F.)	
	oView   := ::getView()
	oModel  := biGetModel("DSHDASHWIDGET")
	
	//Array com os Dshwidgets atuais
	aWidAt := oModel:execCommand("getListByDsh",oView:getDshID())

	//Atualizando Dshwidgets
	for nAux := 1 to len(aWidRet)
		aWidPos := aBIToken(aWidRet[nAux], ";", .F.)
		if len(aWidPos) > 0
			oWidget := biUID2Obj( aWidPos[WID_UID] )
					
			if empty(oWidget:getDshWidID()) .or. !oModel:getByPk({ oWidget:getDshWidID() })
	      		oModel:newRecord()
	      	else
	      		oModel:editRecord()	 
			endif
	
			oModel:beginEdit()
			oModel:setValue( "DASHBOARD", oView:getDshID() ) 
			oModel:setValue( "WIDGET", oWidget:getWidID() )
			oModel:setValue( "POS_Y",  val(aWidPos[WID_TOP]) )
			oModel:setValue( "POS_X",  val(aWidPos[WID_LEFT]) )
			oModel:setValue( "WIDTH",  val(aWidPos[WID_WIDTH]) )
			oModel:setValue( "HEIGHT", val(aWidPos[WID_HEIGHT]) )
	      	oModel:endEdit()
	      	oModel:doProcOper()                          
	      	oWidget:setDshWidID(oModel:getValue("ID"))
	      	
	      	//Remove item do array de Dshwidgets atuais           
	      	nPos := ascan(aWidAt, { |x| x[1] == oWidget:getDshWidID() }) 
	      	if nPos > 0
				aDel(aWidAt,nPos)
				aSize(aWidAt, len(aWidAt) - 1)
	      	endif

		endif
	next

    //Remove Dshwigets excluídos
	for nAux := 1 to len(aWidAt)
		oModel:execCommand("removeDshWid",aWidAt[nAux][1])			
	next
	
end command


//---------------------------------------------------------------------------------------
command loadDash(oView,cDshId) 
	Local oWidCtrl 		:= biGetController("DSHWIDGET")
	Local oDshWidMod	:= biGetModel("DSHDASHWIDGET")      
	Local oDshMod 		:= ::getModel()
	Local oPnlView		:= nil
	Local oTitle		:= nil
	Local cDshTitle		:= ""
	default cDshID		:= ""

	if empty(cDshId)     
		oDshMod:goFirst()
	elseif !oDshMod:seek(1, {cDshID})
		RAISE NOT FOUND
	endif
	
	oDshMod:updFromDAO()
	cDshID := oDshMod:getValue("ID")
	::getView():setDshID(cDshID)
    
	//Atribui o Titulo do Dashboard
	cDshTitle := STR0020 + " -" + alltrim(oDshMod:getValue("NAME")) //Dashboard
	oTitle := ::getPresentation():getWidMap():getWidget("DSHTITLE")
	oTitle:setCaption(cDshTitle) 

	if oDshWidMod:seek(2, {cDshID})
		oDshWidMod:updFromDAO()
		
		While !oDshWidMod:eof() .and. oDshWidMod:getValue("DASHBOARD") == cDshID
			oPnlView := oWidCtrl:execCommand("buildWidget", oDshWidMod:getValue("WIDGET"), self )		
			if valtype(oPnlView) == "O"
				oPnlView:setTop( oDshWidMod:getValue("POS_Y") )
				oPnlView:setLeft( oDshWidMod:getValue("POS_X") )
				oPnlView:setWidth( oDshWidMod:getValue("WIDTH") )
				oPnlView:setHeight( oDshWidMod:getValue("HEIGHT") )
				oPnlView:setWidID( oDshWidMod:getValue("WIDGET") )
				oPnlView:setDshWidID( oDshWidMod:getValue("ID") )
			endif
			
	    	oDshWidMod:goNext()
	    	oDshWidMod:updFromDAO()
	  	EndDo
	endif

end command


//---------------------------------------------------------------------------------------
command reLadDash(e) 

end command



end controller
