#include "rptIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshDashSlide
Definição do DAO DshDashSlide

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register dao DshDashSlide type table
	tablename   HN232000
	description "Apresentações de Dashboard"
	
	add char field ID				size 10
	add char field DASHBOARD		size 10
	add char field SLIDESHOW		size 10
  	add char field SLIDEORDER		size 2
  	add char field TIMER 			size 4
   	add char field EFFECT			size 20
   	
  	paranoid mode
  	
  	primary key ID
  	index DASHBOARD 
  	index SLIDESHOW 
  	unique key DASHBOARD, SLIDESHOW, SLIDEORDER
  	
end dao