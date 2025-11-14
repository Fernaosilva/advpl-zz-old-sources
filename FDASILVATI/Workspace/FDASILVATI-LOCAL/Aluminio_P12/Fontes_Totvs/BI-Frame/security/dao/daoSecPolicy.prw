// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecPolicy
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// dao SECPOLICY
// ======================================================================================

register dao SECPOLICY type table 
  description "POLICY - Informações de política de segurança"

  add char    field ID          size 10
  add boolean field CHGPWD
  add boolean field CHGPWDFST
  add numeric field QTDAYS      size 4 decimals 0
  add numeric field NTFDAYS     size 4 decimals 0
  add numeric field SZMINPWD    size 2 decimals 0
  add numeric field SZMAXPWD    size 2 decimals 0
  add char    field MASKPWD     size 32
  add boolean field DLGTACCESS
  add numeric field TRYACCESS   size 2 decimals 0
  add numeric field QTLASTPWD   size 2 decimals 0
  add boolean field CASEUSER
  add boolean field BLQSEQNUM

  paranoid mode

  primary key ID
/*
  event after open doAfterOpen()

  command doAfterOpen()

    if !::seek(1, { "0000000001" })
      ::append( { { "ID", "0000000001" }, { "CHGPWD", .T. }, { "CHGPWDFST", .T. }, { "QTDAYS", 0 }, { "NTFDAYS", 7 }, { "SZMINPWD", 6 }, { "SZMAXPWD", 15 }, { "MASKPWD", "" }, { "DLGTACCESS", .T. }, { "TRYACCESS", 0 }, { "QTLASTPWD", 0 }, { "CASEUSER", .F. }, { "BLQSEQNUM", .F. } } )
    endif
  */
  end command
  
end dao