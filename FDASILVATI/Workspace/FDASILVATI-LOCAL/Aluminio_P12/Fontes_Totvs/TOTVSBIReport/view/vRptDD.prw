// ######################################################################################
// Projeto: TOTVSBIReport
// Modulo : View
// Fonte  : vRptDD - Definição de views para dicionário de dados TotvsReport
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"
//#include "defConnector.ch"

// ======================================================================================
// Definicao da visão RPTDD - Dicionário de dados
// ======================================================================================

static IMG_TABLE
static _ATABLES

register view RPTDD

presentation impTables type dialog automap
  title "Auxiliar para importação de estruturas"
  width 600
  height 500

  add wizard

    pages

      add page
        caption "Conector"
        description page "Selecione o conector para indicar a origem dos dados"

          show ID_CONNECT
            align top
          show MASCARA
            align top

      end page

      add page
        caption "Selecione tabela"
        description page "Selecione uma ou mais tabelas"

        add group
          align top
          caption "Conexão"
          dimension 0%, 30%

        end group

        add group
          align bottom
          dimension 0%, 70%
          caption "Selecione um ou mais itens"

          add markbrowse name lstSource headers "Tipo", "Nome", "Descrição"
            align client
            on show getSrcList(event)

        end group

      end page
    
  
//  image //TODO: Implementar
      add page
        caption "Selecione os campos"
        description page "Selecione um ou mais campos a serem utilizados"

        add group
          align top
          caption "Conexão/Tabela"
          dimension 0%, 30%

        end group

        add group
          align bottom
          dimension 0%, 70%
          caption "Selecione um ou mais itens"

          add markbrowse name lstFields headers "Nome", "Tipo", "Tamanho"
            align client
            on show getSrcFlds(event)
            on row data rowSrcFlds(event)
            on double click dblSrcFlds(event)

        end group
      end page

      add page
        caption "Relacionamento"
        description page "Informe o relacionamento entre as tabelas"
        on show fillRel(event)

        add group
          caption "Tabelas"
          height 200
          align top

          add panel
            align top
            height 40

            add combobox name masterTbl
              caption "Tabela Mestre"
              width 40%
              align left
              on change updMasterFld(event)

            add combobox name detailTbl
              caption "Tabela Detalhe"
              width 40%
              align right
              on change updDetailFld(event)

          end panel

          add panel
            align top
            height 40

            add combobox name masterFld no caption
              align left
              width 40%

            add combobox name condFld no caption
              align client
              add item "=" , "="
              add item "<>", "<>"
              add item "<" , "<"
              add item "<=", "<="
              add item ">" , ">"
              add item ">=", ">="

            add combobox name detailFld no caption
              align right
              width 40%

          end panel

          add panel
            align top
            height 40

            add checkbox name masterAll
              caption "Todas as linhas"
//          label align right
              width 40%
              align left

            add checkbox name detailAll
              caption "Todas as linhas"
//          label align right
              width 40%
              align right

          end panel

          add panel
            align bottom
            height 25

            add button
              caption "Adicionar"
              width 80
              align right
              on click addRel(event)

          end panel
      
        end group
    
        add group
          align client
          caption "Relacionamento"

          add markbrowse name lstRel headers "Condição" no filter
            align client

          add panel
            align bottom
            height 25

            add button
              caption "Limpar"
              width 80
              align right
              on click clearRel(event)

            add button
              caption "Remover"
              width 80
              align right
              on click delRel(event)

          end panel

        end group

      end page

      add page
        caption "Dados essênciais"
        description page "Informe os dados solicitados"

        add collection tables
      end page

      add page
        caption "Completado"
        description page "Procedimentos de importação de estruturas finalizado com sucesso"

        add group
          align top
          caption "Resumo"
          dimension 0%, 100%

        end group

      end page

    end pages

  end wizard

end presentation

command getSrcList(oEvent)
  local oController, oSrc, oView, aCatalog := {}

  if isNull(IMG_TABLE)
    IMG_TABLE := LoadBitmap( GetResources(), "bmptable.png" )
  endif
  if oEvent:getParam()
    oController := ::getController()
    oSrc := oEvent:getSourceObjetc()
    oView := oSrc:getView()
    oView:notify(NC_STATUS_MSG, "Obtendo catalogo...")
    cursorWait()
    aCatalog := call loadCatalog(presentation:getWidget("ID_CONNECT"):getValue()) of oController
    oSrc:beginUpdate()
    oSrc:clearItems()
    aEval(aCatalog, { |x| oSrc:add( { x[2], x[1], x[3] }) })
    oSrc:endUpdate()
    cursorArrow()
    oView:notify(NC_STATUS_MSG, "")
  endif

end command

command getSrcFlds(oEvent)
  local oController, oSrc, oView, aCatalog
  local aSelected, nInd, nLen, oLstSource

  if oEvent:getParam()
    oController := ::getController()
    oSrc := oEvent:getSourceObjetc()
    oView := oSrc:getView()
    oView:notify(NC_STATUS_MSG, "Obtendo estrutura de dados...")
    cursorWait()
    oLstSource := presentation:getWidget("lstSource")
    aSelected := oLstSource:getSelecteds()
    aItems := oLstSource:getItems()

    nLen := len(aSelected)
    oSrc:beginUpdate()
    oSrc:clearItems()
    for nInd := 1 to nLen
      aAux := call loadFields(aItems[aSelected[nInd], 1]) of oController //, aSelected[nInd, 2]) //TODO:HABILITAR TYPE
      oSrc:add( { aItems[aSelected[nInd], 1], "", "Campos " + biFwStr(len(aAux)) })
      aEval(aAux, { |x| oSrc:add( { aItems[aSelected[nInd], 1] + "." + x[1], x[2], biFwStr(x[3]) + "." + biFwStr(x[4]) }) })
    next
    oSrc:endUpdate()
    cursorArrow()
    oView:notify(NC_STATUS_MSG, "")
  endif

end command

command rowSrcFlds(oEvent)
  local aRow := oEvent:getParam()[1]

  if empty(aRow[3])
    aRow[1] := IMG_TABLE
  endif

end command

command dblSrcFlds(oEvent)
  local aRow := oEvent:getParam()[1]
  local oView := oEvent:getView()
  local oSrc := oEvent:getSourceObjetc()
  local aSelected := oSrc:getSelecteds()
  local aItems := oSrc:getItems()
  local nInd, nPos

  if empty(aRow[3])
    nLen2 := len(aRow[2])
    nLen := len(aItems)
    if aRow[1]
      for nInd := 1 to nLen
        if left(aItems[nInd, 1], nLen2) == aRow[2]
          if ascan(aSelected, { |x| x == nInd }) == 0
            aAdd(aSelected, nInd)
          endif
        endif
      next
    else
      for nInd := 1 to nLen
        if left(aItems[nInd, 1], nLen2) == aRow[2]
          nPos := ascan(aSelected, { |x| x == nInd })
          if nPos > 0
            aSelected[nPos] := 0
          endif
        endif
      next
      while (nPos := ascan(aSelected, { |x| x == 0 })) > 0
        aDel(aSelected,nPos)
        aSize(aSelected, len(aSelected) - 1)
      enddo
    endif
    oSrc:refresh()
  endif

end command

command fillRel(oEvent)
  local nInd, nLen, aAux
  local oLstFields, aSelected, aItems
  local aTables := {}, cTable, nPos
  local oMaster, oDetail

  if oEvent:getParam()
    oLstFields := presentation:getWidget("lstFields")
    aSelected := oLstFields:getSelecteds()
    aItems := oLstFields:getItems()

    nLen := len(aSelected)
    for nInd := 1 to nLen
      aAux := aItems[aSelected[nInd]]
      if !empty(aAux[2])
        cTable := left(aAux[1], at(".", aAux[1]) -1)
        nPos := ascan(aTables, { |x| x[1] == cTable })
        if nPos == 0
          aAdd(aTables, { cTable, { "" } })
          nPos := len(aTables)
        endif
        aAdd(aTables[nPos,2], substr(aAux[1], at(".", aAux[1]) + 1))
      endif
    next

    oMaster := presentation:getWidget("masterTbl")
    oDetail := presentation:getWidget("detailTbl")

    oMaster:setItems({})
    oDetail:setItems({})

    oMaster:add("")
    oDetail:add("")

    aEval(aTables, { |x| oMaster:add(x[1]), ;
                         oDetail:add(x[1]) } )
    oMaster:refresh()
    oDetail:refresh()
  endif

  _ATABLES := aTables
end command

command updMasterFld(oEvent)
  local aTables := _ATABLES, cTable, nPos
  local oLstFields := presentation:getWidget("masterFld")
  local aAux

  nPos := ascan(aTables, { |x| x[1] == oEvent:getParam()[2]})
  if nPos > 0
    oLstFields:setItems(aTables[nPos,2])
  endif

end command

command updDetailFld(oEvent)
  local aTables := _ATABLES, cTable, nPos
  local oLstFields := presentation:getWidget("detailFld")
  local aAux

  nPos := ascan(aTables, { |x| x[1] == oEvent:getParam()[2]})
  if nPos > 0
    oLstFields:setItems(aTables[nPos,2])
  endif

end command

command addRel(oEvent)
  local oMaster := presentation:getWidget("masterTbl")
  local oDetail := presentation:getWidget("detailTbl")
  local oFldMaster := presentation:getWidget("masterFld")
  local oFldDetail := presentation:getWidget("detailFld")
  local oCond := presentation:getWidget("condFld")
  local oRelac := presentation:getWidget("lstRel")

  if oMaster:getValue() == ""
    msgStop("Selecione uma tabela mestre")
  elseif oDetail:getValue() == ""
    msgStop("Selecione uma tabela detalhe")
  elseif oFldMaster:getValue() == ""
    msgStop("Selecione um campo da tabela mestre")
  elseif oFldDetail:getValue() == ""
    msgStop("Selecione um campo da tabela detalhe")
  elseif oCond:getValue() == ""
    msgStop("Selecione uma condição")
  else
    oRelac:add({ oMaster:getValue() + "->" + oFldMaster:getValue() + " " + oCond:getValue() + " " + ;
                 oDetail:getValue() + "->" + oFldDetail:getValue() } )
  endif

end command

command delRel(oEvent)
  local oRelac := presentation:getWidget("lstRel")
  local aSelecteds := oRelac:getSelecteds()
  local aItems := aClone(oRelac:getItems())
  local nInd, nLen

  nLen := len(aSelecteds)
  for nInd := 1 to nLen
//    aItems[aSelected[nInd]] := nil
  next

end command

command clearRel(oEvent)
  local oRelac := presentation:getWidget("lstRel")

  oRelac:clearItems()

end command

end view