#include "mvcIncs.ch"
#include "dshdash.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshDashboard
Definição do DAO DshDashboard

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register dao DshDashboard type table
  	tablename   HN230000
	description STR0020 //"Dashboard"
	
  	add char field ID 				size 10
  	add char field NAME 			size 60
   	add char field DESCRIPT			size 120
   	
  	paranoid mode
  	
  	primary key ID
  	unique key  NAME
 
	event after open doAfterOpen()

	command doAfterOpen()
		::goFirst()
		if ::eof()
			::append( { { "ID", "0000000001" },  {"NAME", STR0020 + "1" } } ) //"Dashboard1"
		endif

	end command
  
end dao