// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecProcess
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// dao SECPROCESS
// ======================================================================================

register dao SECPROCESS type table
   description "PROCESS - Processo de um determinado módulo"

   add char field ID          size 10
   add char field NAME        size 10
   add char field DESCR       size 30
   add char field ID_MODULE   size 3
   add char field ID_PROCESS  size 10

   paranoid mode

   primary key ID     
   unique key ID_MODULE, NAME
   index NAME
   index ID_MODULE
   index ID_PROCESS

end dao