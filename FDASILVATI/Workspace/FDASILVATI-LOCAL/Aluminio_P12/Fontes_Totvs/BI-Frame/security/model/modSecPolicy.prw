// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : Model
// Fonte  : modSecPolicy
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// model SECPOLICY
// ======================================================================================

register model SECPOLICY 
  with dao SECPOLICY

  add field ID         label "Código"
    autoinc

  add field CHGPWD     label "Usuário pode alterar a própria senha"

  add field CHGPWDFST  label "Alterar a senha no primeiro login"

  add field QTDAYS     label "Validade da senha"

  add field NTFDAYS    label "Notificação de vencimento de senha"

  add field SZMINPWD   label "Tamanho mínimo da senha"

  add field SZMAXPWD   label "Tamanho máximo da senha"

  add field MASKPWD    label "Máscara da senha"

  add field TRYACCESS  label "Tentativas de acesso"

  add field QTLASTPWD  label "Não repetir as últimas"

  add field CASEUSER   label "Considerar maiúsc./minusc. no nome do usuário"

  add field BLQSEQNUM  label "Bloquear sequência numérica (3 dígitos ou mais)"

end model