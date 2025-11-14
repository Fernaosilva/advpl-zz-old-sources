#include "mvcIncs.ch"
#include "dshparm.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshParmOpts
Definição do DAO DshParmOpts

@author    2481 - Paulo R Vieira
@version   P11
@since     17/12/2009
/*/
//-------------------------------------------------------------------------------------
register dao DshParmOpts type table
 	tablename   HN221100
  	description STR0005 //###"Parâmetros - Dashboard"
	
  	add char field ID 			size 10
  	add char field PARAMETER	size 10
   	add char field OPT_LABEL	size 60
   	add char field OPT_VALUE	size 255
   	
  	paranoid mode
  	
  	primary key ID, PARAMETER
  	unique key ID
  
end dao