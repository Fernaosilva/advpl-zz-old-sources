// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecSMTP
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// dao SECSMTP
// ======================================================================================

register dao SECSMTP type table
  description "SMTP - Informações de conta SMTP"

  add char field ID          size 10
  add char field EMAIL       size 120
  add char field SERVER      size 120
  add char field PORT        size 5
  add char field LOGIN       size 32
  add char field PASSWORD    size 32

  paranoid mode  

  primary key ID

  event after open doAfterOpen()

  command doAfterOpen()

    if !::seek(1, { "0000000001" })
      ::append( { { "ID", "0000000001" } } )
     endif

  end command
  
end dao