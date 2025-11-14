#include "mvcIncs.ch"
#include "dshdash.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshDashWidget
Definição do DAO DshDashWidget

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register dao DshDashWidget type table
	tablename   HN231000
	description STR0038 //"Widgets de Dashboard"
	
	add char 	field ID          	size 10
	add char 	field DASHBOARD		size 10
	add char 	field WIDGET		size 10
  	add numeric field POS_X 		size 4 decimals 0
   	add numeric field POS_Y 		size 4 decimals 0
   	add numeric field WIDTH			size 4 decimals 0
   	add numeric field HEIGHT		size 4 decimals 0
   	
  	paranoid mode
  	
  	primary key ID 
  	index DASHBOARD
  	index WIDGET
  	
end dao