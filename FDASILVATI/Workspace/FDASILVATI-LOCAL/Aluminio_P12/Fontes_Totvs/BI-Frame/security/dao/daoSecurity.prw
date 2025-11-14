// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecurity
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"
#include "bifsec.ch"

// ======================================================================================
// dao SECURITY
// ======================================================================================

register dao SECURITY type memory
   description STR0001		//###"SEGURANÇA - Armazenamento temporário"

   add char field LOGIN size 15
   add char field PASSWORD size 15
   add logical field AUTHENTIC

end dao
