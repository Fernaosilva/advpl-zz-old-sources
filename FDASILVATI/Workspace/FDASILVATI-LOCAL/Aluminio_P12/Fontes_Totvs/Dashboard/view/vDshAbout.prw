// ######################################################################################
// Projeto: DashBoard
// Modulo : View
// Fonte  : vDshAbout - Tela "Sobre"
// ---------+-------------------+--------------------------------------------------------
// Data	 | Autor			 | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "dshIncs.ch"
#include "dshAbout.ch"

// ======================================================================================
// Definicao da visão DSHABOUT
// ======================================================================================

register view DSHABOUT

	presentation default type dialog no popup automap no show
		width 100%
		height 100%
		status bar off 

		add style "bi-dsh-about"
		
		add panel 
			add style "bi-dark-background"
			width 100%
			height 100%
		end panel
		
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
				caption STR0001	//###"Sobre"
				top 46
				left 46
				width 230
				height 37
				
				
			add label 
				caption STR0003 + STR0004 + " " + STR0005 + " " + STR0006	//###"Os Programas desta Aplicação (incluindo tanto o software quanto sua documentação) contém informações proprietárias da TOTVS S/A - eles são licenciados de acordo com um contrato de" licença contendo restrições de uso e confidencialidade" ###", e são também protegidas pela Lei 9609/98 e 9610/98, respectivamente Lei dos Direitos Autorais."  ###"Engenharia reversa, descompilação e desmontagem dos programas são proibidos." ###"Nenhuma parte destes programas pode ser reproduzida ou transmitida de nenhuma forma e por nenhum meio, eletrônico ou mecânico, por motivo algum, sem permissão escrita da TOTVS S/A."
				top 98
				left 46
				width 204
				bottom 46
				
				add style "bi-text-justify"
						
			add button name btOk   
				add style "bi-button-default"
				caption STR0002 //###"Fechar"
				right 55
				bottom 50
				width 70
				height 23
				on click doButton(event)

		end panel
		
	end presentation 
	
	command doButton(event) 
		presentation:dispatch(EV_CLOSE_VIEW, RC_OK)
	end command

end view

