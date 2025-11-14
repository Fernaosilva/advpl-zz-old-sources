#include "dshIncs.ch"
#include "dshwidget.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dDshWidget
Definição do DAO de um Widget

@author    2516 - Lucio Pelinson 
@version   P11
@since     28/10/2009
/*/
//-------------------------------------------------------------------------------------
register dao DshWidget type table
	tablename HN210000
	description STR0001 //###"Tabela de Widgets de Dashboard"

	add char field ID          	size 10
	add char field NAME        	size 60
	add char field OBS         	size 250
	add char field TIPO        	size 15  
	add char field URL  	   	size 250
	add char field ID_CONNECT	size 10
   	add char field SERV_NAME 	size 60
   	add char field SERV_ENTRY 	size 60
	
	paranoid mode

	primary key ID
	index NAME
	unique key NAME,TIPO
	
end dao