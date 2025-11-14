// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecUsrGrp
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// dao SECUSRGRP
// ======================================================================================

register dao SECUSRGRP type table
   description "USRGRP - Relacionameto entre usuários e grupos"

   add char field ID       size 10
   add char field ID_USER  size 10
   add char field ID_GROUP size 10
   
   paranoid mode
   
   primary key ID
   unique key ID_USER, ID_GROUP
   index ID_USER
   index ID_GROUP

end dao