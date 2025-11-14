// ######################################################################################
// Projeto: TOTVS Report
// Modulo : DAO
// Fonte  : daoLanguages - DAO de idiomas
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao do DAO Languages - Idioma
// ======================================================================================

register dao LANGUAGES type table
  tablename   HN010000
  description "Idiomas"

  add char    field ID         size 10 label "Identificador"
  add char    field LANGUAGE   size 03 label "Idioma" //Ver notas abaixo
  add char    field COUNTRY    size 02 label "País"   //Ver notas abaixo
  add char    field DESCR      size 30 label "Descrição"
  
  paranoid mode
  
  primary key ID
  unique key LANGUAGE, COUNTRY
  
  event after create doAfterCreate()

  command doAfterCreate()
    local aLang := {}, aPaises, cID
    local nInd, nLen, nInd2, nLen2

    // NOTAS:
    // Para o preenchimento desta tabela, recomenda-se:
    // . campo LANGUAGE - use codificação ISO 639-2, http://www.loc.gov/standards/iso639-2/php/code_list.php
    // . campo COUNTRY - use codificação ISO 3166, http://www.iso.org/iso/country_codes/iso_3166_code_lists/english_country_names_and_code_elements.htm
    //   Não especificando o pais, isso indica que o idioma não esta regionalizado.
    // . campo DESCR - use o idioma inglês, informando primerio o idioma e depois o pais.
    // Em http://people.w3.org/rishida/utils/subtags/ encontra-se uma ferramenta que ajuda a localizar os valores
  
    aAdd(aLang, { "por", { { "", "Portuguese" }, ;
                           { "BR", "Portuguese/Brasil" }, ;
                           { "PT", "Portuguese/Portugal" },;
                           { "MZ", "Portuguese/Mozambique" } ;
                         } } )

    aAdd(aLang, { "eng", { { "", "English" }, ;
                         } } )

    aAdd(aLang, { "spa", { { "", "Spanish" }, ;
                         } } )
  
    nLen := len(aLang)
    for nInd := 1 to nLen
      aPaises := aLang[nInd, 2]
      nLen2 := len(aPaises)
      for nInd2 := 1 to nLen2
        if !::seek(2, { aLang[nInd, 1], aPaises[nInd2, 1] })
          cID := aLang[nInd, 1] //TODO: Utilizar a geração sequencial
          if !empty(aPaises[nInd2, 1])
            cID += "_" + aPaises[nInd2, 1]
          endif  
          ::append( { { "ID", cID }, {"LANGUAGE", aLang[nInd, 1] }, {"COUNTRY", aPaises[nInd2, 1]}, { "DESCR", aPaises[nInd2, 2] } } )
        endif
      next
    next    

  end command
  
end dao