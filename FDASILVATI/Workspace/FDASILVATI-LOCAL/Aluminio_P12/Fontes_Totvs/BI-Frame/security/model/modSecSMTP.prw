// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : Model
// Fonte  : modSecSMTP
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// model SECSMTP
// ======================================================================================

register model SECSMTP 
  with dao SECSMTP

  add field ID label "Código"
    required

  add field EMAIL label "E-Mail"
    required

  add field SERVER label "Servidor SMTP"
    required

  add field PORT label "Porta SMTP"
    required

  add field LOGIN label "Usuário"
    required

  add field PASSWORD label "Senha"
    required

end model