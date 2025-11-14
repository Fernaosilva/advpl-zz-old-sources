// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecOperation
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// dao SECOPERATION
// ======================================================================================

register dao SECOPERATION type table
   description "OPERATION - Operações existentes em um determinado processo"

   add char field ID          size 10
   add char field NAME        size 10
   add char field DESCR       size 30
   add char field ID_PROCESS  size 10 
   
   paranoid mode    
   
   primary key ID
   unique key ID_PROCESS,NAME
   index NAME
   index ID_PROCESS

end dao