#include "rptIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshSlideshow
Definição do DAO DshSlideshow

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register dao DshSlideshow type table
	tablename HN240000
	description "Dashboard"
	
  	add char field ID 			size 10
  	add char field NAME 		size 60
   	add char field DESCRIPT		size 120
   	
  	paranoid mode
  	
  	primary key ID
  	index NAME
  
end dao