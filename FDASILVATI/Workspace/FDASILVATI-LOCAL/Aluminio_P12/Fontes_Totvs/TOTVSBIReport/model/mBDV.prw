// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Model
// Fonte  : mBDV - Modelo Banco de Dados Virtual (BDV)
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao do model BDV - Banco de Dados Virtual
// ======================================================================================

register model BDV
  with dao BDV

  add field ID // label "ID"
    autoinc

  add field NAME
    required

  add field DESCR
    required

  add field ID_BDV
    lookup BDV(NAME, DESCR) as bdvPai

  add collection BDV(ID_BDV) as childBDV

  add collection TABLE(ID_BDV) as tables

command getBDVList(acIDPai)
  local aNodes := {}
  local oListBDV

  paramtype 0 var acIDPai as character optional default ID_ROOT_BDV

  if ::getByPk({ acIDPai })
    oListBDV := ::getCollection("childBDV"):getModel()

    while !oListBDV:eof()
      aAdd(aNodes, { oListBDV:getValue("ID"), oListBDV:getValue("NAME"), acIDPai, nil, nil})
      oListBDV:_next()
    enddo
  endif

return aNodes

command getTables(acIDBdv)
  local aNodes := {}
  local oTables

  paramtype 0 var acIDBdv as character optional default ID_ROOT_BDV

  if ::getByPk({ acIDBdv })
    oTables := ::getCollection("tables"):getModel()

    while !oTables:eof()
      aAdd(aNodes, { oTables:getValue("ID"), oTables:getValue("NAME"), acIDBdv, nil, nil})
      oTables:_next()
    enddo
  endif

return aNodes

end model
