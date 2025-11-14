// ######################################################################################
// Projeto: TOTVS Report
// Modulo : DAO
// Fonte  : daoFields - DAO Definição de estrutura de tabelas (campos)
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao do DAO Fields - Estrutura de tabelas (campos)
// ======================================================================================

register dao FIELDS type table
  tablename   HN121100
  description "Campos"

  add char    field ID         size 10 label "Identificador"
  add char    field ID_TABLES  size 10 label "Tabela"
  add char    field SEQ        size 03 label "Sequência"
  add char    field NAME       size 15 label "Nome (Físico)"
  add char    field ALIAS      size 30 label "Nome (Lógico)"
  add char    field TYPE       size 01 label "Tipo (Físico)"
  add char    field TYPE_LOG   size 01 label "Tipo (Lógico)"
  add numeric field LEN        size 03 decimals 0 label "Tamanho" 
  add numeric field NDEC       size 02 decimals 0 label "Decimais" 
  add char    field COL_TITLE  size 15 label "Titulo (Coluna)"
  add char    field LNG_TITLE  size 80 label "Titulo (Listagem)"
  add char    field SHR_TITLE  size 20 label "Titulo (Agrupador)"
  add char    field MASK       size 30 label "Mascará"
  add logical field PK                 label "Chave primária"
  
  paranoid mode
  
  primary key ID
  unique key NAME
  
end dao