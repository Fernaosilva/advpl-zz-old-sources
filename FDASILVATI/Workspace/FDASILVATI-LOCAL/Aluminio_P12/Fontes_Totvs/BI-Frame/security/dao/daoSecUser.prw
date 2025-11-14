// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecUser
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"
#include "bifsecuser.ch"

// ======================================================================================
// dao SECUSER
// ======================================================================================

register dao SECUSER type table
  tablename HN020000
  description STR0001		//###"USER - Informações de usuários da aplicação"

  add char field ID          size 10
  add char field NAME        size 60
  add char field ID_PROFILE  size 10
  add char field EMAIL       size 120
  add char field LOGIN       size 32
  add char field PASSWORD    size 32
  add boolean field ACTIVE

  paranoid mode

  primary key ID
  unique key LOGIN
  unique key EMAIL accept empty key
  index NAME

  event after open doAfterOpen()

  command doAfterOpen()

    if !::seek(2, { "SA" })
      ::append( { { "ID", "0000000001" },  {"LOGIN", "SA" }, { "PASSWORD", md5("SA") }, { "NAME", "SUPER-ADMIN" }, { "ID_PROFILE", "0000000001" }, { "ACTIVE", .T. } } )
    endif

  end command

end dao