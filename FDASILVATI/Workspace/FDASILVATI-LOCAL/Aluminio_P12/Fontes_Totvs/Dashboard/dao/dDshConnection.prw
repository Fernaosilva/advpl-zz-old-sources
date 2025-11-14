#include "rptIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshConnection
Definição do DAO DshConnection

@author    2481 - Paulo R Vieira
@version   P11
@since     14/12/2009
/*/
//-------------------------------------------------------------------------------------
register dao DshConnection type table
	tablename   HN220000
	description "Conexões - Dashboard"
	
  	add char field ID 				size 10
  	add char field NAME 			size 60
   	add char field DESCRIPT			size 120
   	add char field CONNECTOR		size 10
   	add char field USERNAME    		size 32
   	add char field PASSWORD 		size 32
   	add char field SERV_NAME	 	size 60
   	add char field SERV_ENTRY	 	size 40
   	
  	paranoid mode
  	
  	primary key ID
  	unique key ID, NAME
  
end dao