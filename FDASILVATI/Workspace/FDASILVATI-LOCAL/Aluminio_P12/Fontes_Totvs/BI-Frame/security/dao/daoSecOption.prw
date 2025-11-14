// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecOption
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// dao SECOPTION
// ======================================================================================

register dao SECOPTION type table
   description "OPTION - Operações existentes em um determinado processo"

   add char field ID          size 10
   add char field NAME        size 10
   add char field ID_OPERATI  size 10 
   
   paranoid mode     
   
   primary key ID  
   unique key ID_OPERATI, NAME
   index NAME
   index ID_OPERATI

end dao