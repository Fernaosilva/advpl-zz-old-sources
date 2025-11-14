// ######################################################################################
// Projeto: TOTVS Report
// Modulo : View
// Fonte  : vSecLogin - Dados para login
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"
#include "bifsec.ch"

// ======================================================================================
// Definicao da visão SECLOGIN
// ======================================================================================

register view SECLOGIN

	presentation default_ type dialog
		title STR0005		//###"Identifique-se"
		center screen
		dimension 300, 200

		add presentation form
			align client

	end presentation 
	

	presentation default type dialog no popup automap no show  
		message NC_DATA_OK process ncDataOk
		message NC_DATA_ERROR process ncDataError

		width 100%
		height 100%
		status bar off 

		add panel 
        	add style "containerLogin"
        	height 420
        	width 632
			
			add panel 
        		add style "container_l"  
        		height 420
        		width 45
        		left 0
       		end panel
       		
       		add panel 
        		add style "container_m"  
        		height 420
        		left 45
        		right 45
       		end panel
       		
       		add panel 
        		add style "divisor"  
        		width 2
        		top 50
        		bottom 50
        		left 276
       		end panel
       		
       		add panel 
        		add style "logo_totvs"  
        		width 176
        		height 166
        		top 128
        		right 114
       		end panel
       		
       		add panel 
        		add style "divisor"  
        		width 2
        		top 50
        		bottom 50
        		right 48
       		end panel
       		
			add panel 
        		add style "container_r"  
        		height 420
        		width 45 
        		right 0
       		end panel     
       		
       		
			add label 
				add style "title"
				caption STR0006	//###"Seja bem-vindo"
				top 98
				left 46
				width 230
				height 37
				
				
			add label 
				caption STR0007  //###"Identifique-se por favor para utilizar a linha de produtos <b>DashBoard</b>."
				top 135
				left 46
				width 230
				height 46
			
			show login 
				left 45
				top 180
				width 185
				
			show password
				password
				left 45
				top 230
				width 185
				
	        add button name btOk   
	        	add style "dsh-button-login"
		        caption STR0008		//###"Entrar"
		        left 160
		        bottom 100
		        width 70
		        height 23
				on click doButton(event)	
		        	
		end panel
		
		add label 
			caption STR0009	//###"Copyright © 2009 <b>TOTVS</b> - Todos os direitos reservados."
			width 100%
			add style "login_rodape"
			bottom 15

	end presentation 
	
	presentation form automap no show

		add confirmation
			layout default

			show login 
			show password
				password

		end confirmation

	end presentation

	command doButton(event) 
		presentation:dispatch(EV_SEND_DATA)
	end command
  
	command ncDataError(aoNotify)
		bifwMsgStop( aoNotify:getParam() )
	end command
	
	command ncDataOK(aoNotify)
		presentation:dispatch(EV_CLOSE_VIEW, RC_OK)
	end command
	
end view    

