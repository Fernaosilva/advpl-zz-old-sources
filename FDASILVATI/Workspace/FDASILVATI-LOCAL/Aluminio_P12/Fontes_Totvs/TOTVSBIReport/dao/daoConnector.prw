// ######################################################################################
// Projeto: TOTVS Report
// Modulo : DAO
// Fonte  : daoConnector - DAO Conectores
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"
#include "rptconnect.ch"

// ======================================================================================
// Definicao do DAO CONNECTOR - Conectores
// ======================================================================================

register dao CONNECTOR type table
  tablename   HN110000
  description STR0001	//###"Conectores"

  add char field ID         	size  10
  add char field TYPE       	size   2
  add char field NAME       	size  15
  add char field DESCR     		size  30

  add char field SERVER     	size 120
  add char field PROTOCOL   	size  10
  add char field ALIAS      	size  20
  add char field USERNAME  		size  40
  add char field PASSWORD  		size  20
  add char field SGDB       	size  10
  
  add char field SIGA_ENV   	size  30 
  add char field EMP		    	size  2
  add char field FIL		    	size  12
  add char field PATH       	size  50
                 
  add char field UDF_CAT    	size  10
  add char field UDF_STR    	size  10
  add char field UDF_DATA   	size  10

  add char field WS_CLIENT  	size  60
  add char field WS_CAT     	size  30
  add char field WS_STR     	size  30
  add char field WS_DATA    	size  30

  add char field RPT_ENV    	size  05
  
  add char field APPSCLIENT		size  04
  
  paranoid mode
  
  primary key ID
  unique key TYPE, NAME
  
end dao