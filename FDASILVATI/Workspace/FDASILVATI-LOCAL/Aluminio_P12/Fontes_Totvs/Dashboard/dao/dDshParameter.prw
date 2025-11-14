#include "mvcIncs.ch"
#include "dshparm.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshParameter
Definição do DAO DshParameter

@author    2481 - Paulo R Vieira
@version   P11
@since     17/12/2009
/*/
//-------------------------------------------------------------------------------------
register dao DshParameter type table
	tablename   HN221000
	description STR0001 //###"Parâmetros da conexão entre um widget e uma aplicação externa"
	
  	add char field ID 			size 10
  	add char field WIDGET		size 10
  	add char field NAME 		size 60
   	add char field PVALUE		size 250
   	
  	paranoid mode
  	
  	primary key ID
  	unique key WIDGET, NAME
  	index WIDGET
  
end dao