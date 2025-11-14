#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DASHBOARD
Definição do modelo DASHBOARD

@author    2481 - Paulo R Vieira
@version   P11
@since     17/12/2009
/*/
//-------------------------------------------------------------------------------------
register view DshDashboard
	
// ======================================== NEW DASHBOARD =======================================================
	presentation NEW_DSH type dialog
		title "Dashboard"
		center screen
		dimension 450, 400
		status bar off
		message NC_DATA_OK process newDsh_onClickOk
	    
		add presentation dshForm
			align client
	
	end presentation
	
	presentation dshForm type crud automap no show
		dimension 100%, 100%
		layout default 
	
		show NAME
		show DESCRIPT
	end presentation
// ==============================================================================================================

	command newDsh_onClickOk(aoNotify)
    local oContMain := bigetControl("DshMain")
		presentation:dispatch( EV_CLOSE_VIEW, RC_OK )
		
		oContMain:execCommand("reLoadTree")
	end command 

end view