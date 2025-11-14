#Define TAM_CAMPO	10 //Tamanho do campo "NOME DO CAMPO" no SX3
#Define TAM_CODSXB	06 //Tamanho do campo código no SXB
#Define TAM_TIPSXB	01 //Tamanho do campo tipo no SXB
#Define TAM_SEQSXB	02 //Tamanho do campo coluna no SXB
#Define TAM_ASX3	42 //Tamanho do array utilizado no update de SX3
#Define TAM_ASXB	09 //Tamanho do array utilizado no update de SXB
#Define TAM_ASX7	11 //Tamanho do array utilizado no update de SX7

/*
Funcao      : UILOJAEIC
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Habilita os tratamentos de Loja para o cadastro de Fabricante/Fornecedor e Clientes no SigaEIC
Autor       : Rodrigo Mendes
Data/Hora   : 28/04/10
Revisao     : Alessandro Alves Ferreira - AAF
Data/Hora   : 28/01/2014 - 13:58
Objetivos   : Melhora de performance
*/

*---------------------------*
User Function UILOJAEIC(o)
*---------------------------*
Local lTop := .F.

#IFDEF TOP
   lTop := .T.
#ENDIF

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC, {|o| UILOJAEIC(o) }} }
   oUpd:aDados := { {|o| AtuDados(o) } } //SVG - 21/03/2011 - Carga nos campos de loja
   oUpd:cPaises:= BRASIL
   oUpd:cTitulo    := "Tratamentos de Loja"
   oUpd:cDescricao := "Este Update implementa uma melhoria no 'Easy Import Control' (SIGAEIC) para considerar os campos Loja dos cadastros de 'Fornecedor' (SA2), 'Fabricante' (SA2) e 'Cliente' (SA1), permitindo assim o uso de um mesmo código de cadastro para mais de uma loja de uma mesma empresa. Foram alteradas todas as rotinas que aceitam como entrada informações dos cadastros supracitados. Com isso, todas as tabelas do módulo relacionadas com estes cadastros tiveram o campo 'Loja' adicionado."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf

Return .T.                 

*----------------------------*
Static Function UILOJAEIC(o)
*----------------------------*
Local aCposLoja := {}

aAdd(aCposLoja, {"W2_FORN", "W2_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W1_FABR", "W1_FABLOJ", "SI400Valid()", "SA2"})
aAdd(aCposLoja, {"W1_FORN", "W1_FORLOJ", "SI400Valid()", "SA2"})
aAdd(aCposLoja, {"EI4_CLIENT", "EI4_CLILOJ", Nil, "SA1"})
aAdd(aCposLoja, {"EI4_FORN", "EI4_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EI4_EXPORT", "EI4_EXPLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EI5_FABR", "EI5_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EI5_FORN", "EI5_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EID_FORN", "EID_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EIJ_FABR", "EIJ_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EIJ_FORN", "EIJ_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EIS_FABR", "EIS_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EIS_FORN", "EIS_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EZZ_FORN", "EZZ_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W0_FORN", "W0_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W2_CLIENTE", "W2_CLILOJ", Nil, "SA1"})
aAdd(aCposLoja, {"W2_EXPORTA", "W2_EXPLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W3_FABR", "W3_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W3_FABR_01", "W3_FAB1LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W3_FABR_02", "W3_FAB2LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W3_FABR_03", "W3_FAB3LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W3_FABR_04", "W3_FAB4LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W3_FABR_05", "W3_FAB5LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W3_FORN", "W3_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W5_FABR", "W5_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W5_FABR_01", "W5_FAB1LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W5_FABR_02", "W5_FAB2LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W5_FABR_03", "W5_FAB3LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W5_FABR_04", "W5_FAB4LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W5_FABR_05", "W5_FAB5LOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W5_FORN", "W5_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W7_FABR", "W7_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W7_FORN", "W7_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W8_FABR", "W8_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W8_FORN", "W8_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WG_EXPORTA", "WG_EXPLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WG_FORN", "WG_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WJ_FORN", "WJ_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WK_CODIGO", "WK_CODLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WP_FABR", "WP_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WT_FABR", "WT_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WT_FORN", "WT_FORLOJ", 'QC210Val("9")', "SA2"})
aAdd(aCposLoja, {"WU_FABR", "WU_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WU_FORN", "WU_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"WV_FORN", "WV_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"YG_FABRICA", "YG_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"YS_FORN", "YS_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EW4_FORN", "EW4_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EW5_FORN", "EW5_FORLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"EW5_FABR", "EW5_FABLOJ", Nil, "SA2"})
aAdd(aCposLoja, {"W9_FORN", "W9_FORLOJ", Nil, "SA2"})


   AtuSX3(o, aCposLoja)
   AtuSIX(o)
   AtuSX7(o, aClone(aCposLoja))
   //AtuSXB(o)
   AtuSX1(o)

o:TableStruct("SXB",{"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM"                                    ,"XB_WCONTEM"},1)
o:TableData("SXB"  ,{"AVI002"  , "4"      , "01"    , "01"       , "Código"   , "Codigo"    , "Code"      , "A5_FABR"                                      ,""          })
o:TableData("SXB"  ,{"AVI002"  , "4"      , "01"    , "02"       , "Loja"     , "Tienda"    , "Unit"      , "A5_FALOJA"                                    ,""          }) 
o:TableData("SXB"  ,{"AVI002"  , "4"      , "01"    , "03"       , "Nome"     , "Nombre"    , "Name"      , 'Substr(E_FIELD("A5_FABR"  ,"A2_NREDUZ"),1,20)',""          })
o:TableData("SXB"  ,{"AVI002"  , "4"      , "02"    , "01"       , "Nome"     , "Nombre"    , "Name"      , 'Substr(E_FIELD("A5_FABR"  ,"A2_NREDUZ"),1,20)',""          })
o:TableData("SXB"  ,{"AVI002"  , "4"      , "02"    , "02"       , "Código"   , "Codigo"    , "Code"      , "A5_FABR"                                      ,""          })
o:TableData("SXB"  ,{"AVI002"  , "4"      , "02"    , "03"       , "Loja"     , "Tienda"    , "Unit"      , "A5_FALOJA"                                    ,""          })
o:TableData("SXB"  ,{"AVI002"  , "5"      , "01"    , ""         , ""         , ""          , ""          , "SA5->A5_FABR"                                 ,""          })
o:TableData("SXB"  ,{"AVI002"  , "5"      , "02"    , ""         , ""         , ""          , ""          , "SA5->A5_FALOJA"                               ,""          })

o:TableData("SXB"  ,{"E92"  , "4" , "01" , "01" , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""})
o:TableData("SXB"  ,{"E92"  , "4" , "01" , "02" , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""})
o:TableData("SXB"  ,{"E92"  , "4" , "01" , "03" , "Identificacao", "Identificacion", "Identification", "A2_ID_FBFN"          ,""})
o:TableData("SXB"  ,{"E92"  , "4" , "01" , "04" , "Nome"         , "Nombre"        , "Name"          , "Substr(A2_NOME,1,30)",""})
o:TableData("SXB"  ,{"E92"  , "4" , "02" , "01" , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""})
o:TableData("SXB"  ,{"E92"  , "4" , "02" , "02" , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""})
o:TableData("SXB"  ,{"E92"  , "4" , "02" , "03" , "Nome"         , "Nombre"        , "Name"          , "Substr(A2_NOME,1,30)",""})
o:TableData("SXB"  ,{"E92"  , "4" , "02" , "04" , "Identificacao", "Identificacion", "Identification", "A2_ID_FBFN"          ,""})
o:TableData("SXB"  ,{"E92"  , "4" , "03" , "01" , "Identificacao", "Identificacion", "Identification", "A2_ID_FBFN"          ,""})
o:TableData("SXB"  ,{"E92"  , "4" , "03" , "02" , "Nome"         , "Nombre"        , "Name"          , "Substr(A2_NOME,1,30)",""})
o:TableData("SXB"  ,{"E92"  , "4" , "03" , "03" , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""})
o:TableData("SXB"  ,{"E92"  , "4" , "03" , "04" , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""})
o:TableData("SXB"  ,{"E92"  , "5" , "01" , ""   , ""             ,""               , ""              , "SA2->A2_COD"         ,""})
o:TableData("SXB"  ,{"E92"  , "5" , "02" , ""   , ""             ,""               , ""              , "SA2->A2_LOJA"        ,""})
  
o:TableData("SXB"  ,{"EA1"  , "4" , "01" , "01" , "Codigo", "Codigo" , "Code" , "SA1->A1_COD"   ,""})
o:TableData("SXB"  ,{"EA1"  , "4" , "01" , "02" , "Loja"  , "Tienda" , "Unit" , "A2_LOJA"       ,""})
o:TableData("SXB"  ,{"EA1"  , "4" , "01" , "03" , "Nome"  , "Nombre" , "Name" , "SA1->A1_NOME"  ,""})
o:TableData("SXB"  ,{"EA1"  , "4" , "02" , "01" , "Nome"  , "Nombre" , "Name" , "SA1->A1_NOME"  ,""})
o:TableData("SXB"  ,{"EA1"  , "4" , "02" , "02" , "Codigo", "Codigo" , "Code" , "SA1->A1_COD"   ,""})
o:TableData("SXB"  ,{"EA1"  , "4" , "02" , "03" , "Loja"  , "Tienda" , "Unit" , "A2_LOJA"       ,""})
o:TableData("SXB"  ,{"EA1"  , "5" , "01" , ""   , ""      , ""       , ""     , "SA1->A1_COD"   ,""})
o:TableData("SXB"  ,{"EA1"  , "5" , "02" , ""   , ""      , ""       , ""     , "SA1->A1_LOJA"  ,""})
o:TableData("SXB"  ,{"EA1"  , "5" , "03" , ""   , ""      , ""       , ""     , "SA1->A1_NREDUZ",""})

o:TableData("SXB"  ,{"EXP"  , "4" , "01" , "01" , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "01" , "02" , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "01" , "03" , "Nome"         , "Nombre"        , "Name"          , "SUBSTR(A2_NOME,1,30)",""})
o:TableData("SXB"  ,{"EXP"  , "4" , "01" , "04" , "Identificação", "Identificacion", "Identification", "A2_ID_FBFN"          ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "02" , "01" , "Nome"         , "Nombre"        , "Name"          , "SUBSTR(A2_NOME,1,30)",""})
o:TableData("SXB"  ,{"EXP"  , "4" , "02" , "02" , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "02" , "03" , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "02" , "04" , "Identificação", "Identificacion", "Identification", "A2_ID_FBFN"          ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "03" , "01" , "Identificação", "Identificacion", "Identification", "A2_ID_FBFN"          ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "03" , "02" , "Código"       , "Codigo"        , "Code"          , "A2_COD"              ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "03" , "03" , "Loja"         , "Tienda"        , "Unit"          , "A2_LOJA"             ,""})
o:TableData("SXB"  ,{"EXP"  , "4" , "03" , "04" , "Nome"         , "Nombre"        , "Name"          , "SUBSTR(A2_NOME,1,30)",""})
o:TableData("SXB"  ,{"EXP"  , "5" , "01" , ""   , ""             , ""              , ""              , "SA2->A2_COD"         ,""})
o:TableData("SXB"  ,{"EXP"  , "5" , "02" , ""   , ""             , ""              , ""              , "SA2->A2_LOJA"        ,""})

o:TableData("SXB"  ,{"FABR"  , "4" , "01" , "01" , "Codigo"    , "Codigo"    , "Code"        , "A2_COD"      ,""})
o:TableData("SXB"  ,{"FABR"  , "4" , "01" , "02" , "Loja"      , "Tienda"    , "Unit"        , "A2_LOJA"     ,""})
o:TableData("SXB"  ,{"FABR"  , "4" , "01" , "03" , "Fabricante", "Fabricante", "Manufacturer", "A2_NOME"     ,""})
o:TableData("SXB"  ,{"FABR"  , "5" , "01" , ""   , ""          , ""          ,""             , "SA2->A2_COD" ,""})
o:TableData("SXB"  ,{"FABR"  , "5" , "02" , ""   , ""          , ""          ,""             , "SA2->A2_LOJA",""})

o:TableData("SXB"  ,{"MA8"  , "4" , "01" , "01" , "Codigo"  , "Codigo"  , "Code", "A1_COD"              ,""})
o:TableData("SXB"  ,{"MA8"  , "4" , "01" , "02" , "Loja"    , "Tienda"  , "Unit", "A1_LOJA"             ,""})
o:TableData("SXB"  ,{"MA8"  , "4" , "01" , "03" , "Nome"    , "Nombre"  , "Name", "Substr(A1_NOME,1,30)",""})
o:TableData("SXB"  ,{"MA8"  , "4" , "02" , "01" , "Codigo"  , "Codigo"  , "Code", "A1_COD"              ,""})
o:TableData("SXB"  ,{"MA8"  , "4" , "02" , "02" , "Loja"    , "Tienda"  , "Unit", "A1_LOJA"             ,""})
o:TableData("SXB"  ,{"MA8"  , "4" , "02" , "03" , "Nome"    , "Nombre"  , "Name", "Substr(A1_NOME,1,30)",""})
o:TableData("SXB"  ,{"MA8"  , "4" , "03" , "01" , "CNPJ/CPF", "CNPJ/CPF", "CNPJ", "A1_CGC"              ,""})
o:TableData("SXB"  ,{"MA8"  , "4" , "03" , "02" , "Loja"    , "Tienda"  , "Unit", "A1_LOJA"             ,""})
o:TableData("SXB"  ,{"MA8"  , "4" , "03" , "03" , "Nome"    , "Nombre"  , "Name", "Substr(A1_NOME,1,30)",""})
o:TableData("SXB"  ,{"MA8"  , "5" , "01" , ""   , ""        , ""        , ""    , "SA1->A1_COD"         ,""})
o:TableData("SXB"  ,{"MA8"  , "5" , "02" , ""   , ""        , ""        , ""    , "SA1->A1_LOJA"        ,""})
o:TableData("SXB"  ,{"MA8"  , "5" , "03" , ""   , ""        , ""        , ""    , "SSA1->A1_NOME"       ,""})

o:TableData("SXB"  ,{"VSB"  , "4" , "01" , "01" , "Codigo", "Codigo" , "Code" , "A1_COD"      ,""})
o:TableData("SXB"  ,{"VSB"  , "4" , "01" , "02" , "Loja"  , "Tienda" , "Unit" , "A1_LOJA"     ,""})
o:TableData("SXB"  ,{"VSB"  , "4" , "01" , "03" , "Nome"  , "Nombre" , "Name" , "A1_NOME"     ,""})
o:TableData("SXB"  ,{"VSB"  , "4" , "02" , "01" , "Codigo", "Codigo" , "Code" , "A1_COD"      ,""})
o:TableData("SXB"  ,{"VSB"  , "4" , "02" , "02" , "Loja"  , "Tienda" , "Unit" , "A1_LOJA"     ,""})
o:TableData("SXB"  ,{"VSB"  , "4" , "02" , "03" , "Nome"  , "Nombre" , "Name" , "A1_NOME"     ,""})
o:TableData("SXB"  ,{"VSB"  , "5" , "01" , ""   , ""      , ""       , ""     , "SA1->A1_COD" ,""})
o:TableData("SXB"  ,{"VSB"  , "5" , "02" , ""   , ""      , ""       , ""     , "SA1->A1_LOJA",""})
                                                                                
o:TableData("SXB"  ,{"W11"  , "4" , "01" , "01" , "Codigo"         , "Codigo"           , "Code"               , "A5_FABR"              ,""})
o:TableData("SXB"  ,{"W11"  , "4" , "01" , "02" , "Loja"           , "Tienda"           , "Unit"               , "A5_FALOJA"            ,""})
o:TableData("SXB"  ,{"W11"  , "4" , "01" , "03" , "Nome Fabricante", "Nombre Fabricante", "Manufacturer's Name", "Subs(A5_NOMEFOR,1,15)",""})
o:TableData("SXB"  ,{"W11"  , "4" , "01" , "04" , "Produto"        , "Producto"         , "Product"            , "A5_PRODUTO"           ,""})
o:TableData("SXB"  ,{"W11"  , "4" , "01" , "05" , "Part-Number"    , "Part-Number"      , "Part Number"        , "A5_CODPRF"            ,""})
o:TableData("SXB"  ,{"W11"  , "5" , "01" , ""   , ""               , ""                 , ""                   , "SA5->A5_FABR"         ,""})
o:TableData("SXB"  ,{"W11"  , "5" , "02" , ""   , ""               , ""                 , ""                   , "SA5->A5_FALOJA"       ,""})

o:TableData("SXB"  ,{"W13"  , "4" , "01" , "01" , "Codigo"    , "Codigo"    , "Code"        , "A5_FABR"              ,""})
o:TableData("SXB"  ,{"W13"  , "4" , "01" , "02" , "Loja"      , "Tienda"    , "Unit"        , "A5_FALOJA"            ,""})
o:TableData("SXB"  ,{"W13"  , "4" , "01" , "03" , "Fabricante", "Fabricante", "Manufacturer", "Subs(A5_NOMEFOR,1,15)",""})
o:TableData("SXB"  ,{"W13"  , "5" , "01" , ""   , ""          , ""          , ""            , "SA5->A5_FABR"         ,""})
o:TableData("SXB"  ,{"W13"  , "5" , "02" , ""   , ""          , ""          , ""            , "SA5->A5_FALOJA"       ,""})

//o:TableData("SXB"  ,{"E00"     , "5"      ,"01"     ,""          ,""              ,""              ,""              ,"SA5->A5_FABR"  ,""   })
o:TableData("SXB"  ,{"E00"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA5->A5_FALOJA",""   })

//o:TableData("SXB"  ,{"E01"     , "5"      ,"01"     ,""          ,""              ,""              ,""              ,"SA5->A5_FORNECE"  , ""   })
o:TableData("SXB"  ,{"E01"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA5->A5_LOJA"     , ""   })

o:TableData("SXB"  ,{"SA2"     , "5"      ,"01"     ,""          ,""              ,""              ,""              ,"SA2->A2_COD"   , ""   })  
o:TableData("SXB"  ,{"SA2"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  , ""   })  

o:TableData("SXB"  ,{"YA2"     , "5"      ,"01"     ,""          ,""              ,""              ,""              ,"SA2->A2_COD"    , ""   })  
o:TableData("SXB"  ,{"YA2"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"   , ""   })  
o:TableData("SXB"  ,{"YA2"     , "5"      ,"03"     ,""          ,""              ,""              ,""              ,"SA2->A2_NREDUZ"  , ""   })  

o:TableData("SXB"  ,{"A2A"     , "5"      ,"01"     ,""          ,""              ,""              ,""              ,"SA2->A2_COD"   , ""   })
o:TableData("SXB"  ,{"A2A"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  , ""   })

o:TableData("SXB"  ,{"CLF"  , "5"         ,"01"     ,""          ,""              ,""              ,""              ,'If(Alias()=="SA2"  ,SA2->A2_COD,SA1->A1_COD)'   ,  ""    })
o:TableData("SXB"  ,{"CLF"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,'If(Alias()=="SA1"  , SA1->A1_LOJA,SA2->A2_LOJA)',  ""    })

o:TableData("SXB"  ,{"CNC"  , "5"         ,"01"     ,""          ,""              ,""              ,""              ,"SA2->A2_COD" ,   ""   })
o:TableData("SXB"  ,{"CNC"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  ,   ""   })


o:TableData("SXB"  ,{"DL2"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,'If(Alias()=="SA1"  , SA1->A1_LOJA,SA2->A2_LOJA)', ""     })

o:TableData("SXB"  ,{"FTGFTE"  , "5"       ,"01"     ,""          ,""              ,""              ,""              ,"SA2->A2_COD" ,   ""   })
o:TableData("SXB"  ,{"FTGFTE"  , "5"       ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  ,   ""   })

o:TableData("SXB"  ,{"LINK"  , "5"         ,"01"     ,""          ,""              ,""              ,""              ,"SA2->A2_COD"   , ""   })
o:TableData("SXB"  ,{"LINK"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  , ""   })

o:TableData("SXB"  ,{"WA2"   , "5"         ,"01"     ,""          ,""              ,""              ,""              ,"SA2->A2_COD"  ,  ""   })
o:TableData("SXB"  ,{"WA2"   , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA" ,  ""   })

o:TableData("SXB"  ,{"CLI"   , "5"         ,"01"     ,""          ,""              ,""              ,""              ,"SA1->A1_COD"   , ""   })
o:TableData("SXB"  ,{"CLI"   , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA1->A1_LOJA"  , ""   })

o:TableData("SXB"  ,{"OF1"   , "5"         ,"01"     ,""          ,""              ,""              ,""              ,"SA1->A1_COD"    ,""   })
o:TableData("SXB"  ,{"OF1"   , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA1->A1_LOJA"   ,""   })

Return 

Static Function AtuSX1(o)

aAdd(o:aSX1,{"EICCC5   ","02"            , "Loja ?"           ,           ,           , "MV_CH0"   ,"C"      , 2          , 0          , 0         ,"G"     ,""  ,"MV_PAR02",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,        })
aAdd(o:aSX1,{"EIC153   ","05"            , "Loja ?"           ,           ,           , "MV_CH0"   ,"C"      , 2          , 0          , 0         ,"G"     ,""  ,"MV_PAR05",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,        })
aAdd(o:aSX1,{"EIR500   ","05"            , "Loja ?"           ,           ,           , "MV_CH0"   ,"C"      , 2          , 0          , 0         ,"G"     ,""  ,"MV_PAR05",          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,        })
   
Return

Static Function AtuSIX(o)

cDesc := "Processo + Invoice + Fornecedor + Loja + Vencimento"
Aadd(o:aSIX,{"EID", "2", "EID_FILIAL+EID_HAWB+EID_INVOIC+EID_FORN+EID_FORLOJ+DTOS(EID_DT_VEN)", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Processo + Invoice + Fornecedor + Loja"
Aadd(o:aSIX,{"EZZ", "1", "EZZ_FILIAL+EZZ_HAWB+EZZ_INVOIC+EZZ_FORN+EZZ_FORLOJ", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Invoice + Fornecedor + Loja"
Aadd(o:aSIX,{"EZZ", "2", "EZZ_FILIAL+EZZ_INVOIC+EZZ_FORN+EZZ_FORLOJ", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Cod.Forneced + Loja + Data P.O."
Aadd(o:aSIX,{"SW2", "2", "W2_FILIAL+W2_FORN+W2_FORLOJ+DTOS(W2_PO_DT)", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Processo + Invoice + Fornecedor + Loja"
Aadd(o:aSIX,{"SW8", "1", "W8_FILIAL+W8_HAWB+W8_INVOICE+W8_FORN+W8_FORLOJ", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Invoice + Fornecedor + Loja"
Aadd(o:aSIX,{"SW8", "2", "W8_FILIAL+W8_INVOICE+W8_FORN+W8_FORLOJ", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Invoice + Fornecedor + Loja + Processo" //TDF - 09/12/2010 - Acrescenta o Hawb na chave de busca
Aadd(o:aSIX,{"SW9", "1", "W9_FILIAL+W9_INVOICE+W9_FORN+W9_FORLOJ+W9_HAWB", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Fornecedor + Loja"
Aadd(o:aSIX,{"SW9", "2", "W9_FILIAL+W9_FORN+W9_FORLOJ", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Tipo + Ano + Codigo + Fornecedor + Loja"
Aadd(o:aSIX,{"SWJ", "1", "WJ_FILIAL+WJ_TIPO+WJ_ANO+WJ_CODIGO+WJ_FORN+WJ_FORLOJ", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Tipo + Ano + Codigo + Loja"
Aadd(o:aSIX,{"SWK", "1", "WK_FILIAL+WK_TIPO+WK_ANO+WK_CODIGO+WK_CODLOJ", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Cotacao + Codigo Item + Cod. Forn. + Loja"
Aadd(o:aSIX,{"SWT", "1"/*"2"*/, "WT_FILIAL+WT_NR_CONC+WT_COD_I+WT_FORN+WT_FORLOJ", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})  // GFP - 14/06/2013 - Duplicação de indice na SWT.

cDesc := "Importador + Fabricante + Loja + Item"
Aadd(o:aSIX,{"SYG", "1", "YG_FILIAL+YG_IMPORTA+YG_FABRICA+YG_FABLOJ+YG_ITEM", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Tipo Modulo + Tipo + Processo + Fornecedor + Loja + Moeda + Invoice + Unid.Re"
Aadd(o:aSIX,{"SYS", "1", "YS_FILIAL+YS_TPMODU+YS_TIPO+YS_HAWB+YS_FORN+YS_FORLOJ+YS_MOEDA+YS_INVOICE+YS_CC", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Tipo Modulo + Tipo + Processo + Fornecedor + Loja + Moeda + Invoice + Unid.Re"
Aadd(o:aSIX,{"SYS", "2", "YS_FILIAL+YS_TPMODU+YS_TIPO+YS_PREEMB+YS_FORN+YS_FORLOJ+YS_MOEDA+YS_INVEXP+YS_CC", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Despachante + Tipo Cadast. + Codigo Easy + Loja"
Aadd(o:aSIX,{"SYU", "1", "YU_FILIAL+YU_DESP+YU_TIP_CAD+YU_EASY+YU_LOJA", cDesc, cDesc, cDesc, Nil, Nil, Nil, Nil})

cDesc := "Invoice + Fornecedor + Loja"
Aadd(o:aSIX,{"EW4","1","EW4_FILIAL+EW4_INVOIC+EW4_FORN+EW4_FORLOJ",cDesc,cDesc,cDesc,Nil,Nil,Nil,Nil})

cDesc := "Processo + Invoice + Fornecedor + Loja"
Aadd(o:aSIX,{"EW4","2","EW4_FILIAL+EW4_HAWB+EW4_INVOIC+EW4_FORN+EW4_FORLOJ",cDesc,cDesc,cDesc,Nil,Nil,Nil,Nil})

cDesc := "Invoice + Fornecedor + Loja"
AADD(o:aSIX,{"EW5","1","EW5_FILIAL+EW5_INVOIC+EW5_FORN+EW5_FORLOJ",cDesc,cDesc,cDesc,Nil,Nil,Nil,Nil})

cDesc := "Numero do PO + Item + Invoice + Fornecedor + Loja"
AADD(o:aSIX,{"EW5","2","EW5_FILIAL+EW5_PO_NUM+EW5_POSICA+EW5_INVOIC+EW5_FORN+EW5_FORLOJ",cDesc,cDesc,cDesc,Nil,Nil,Nil,Nil})

cDesc := "PLI + Invoice + Fornecedor + Loja + Numero do PO + Item"
AADD(o:aSIX,{"EW5","3","EW5_FILIAL+EW5_PGI_NU+EW5_INVOIC+EW5_FORN+EW5_FORLOJ+EW5_PO_NUM+EW5_POSICA",cDesc,cDesc,cDesc,Nil,Nil,Nil,Nil})


Return

Static Function AtuSX3(o, aCampos)
Local aAltOrdem := {}, aCampo
Local nInc, nInc1, nInc2, nPos1, nPos2
Local nTamLoja, cGrupoLoja, cOrdem, cAlias
Local lRet := .F.
Local aValid:= {}   
   
   //A partir daqui todo o programa considera a área corrente sendo o SX3
   DbSelectArea("SX3")
   DbSetOrder(2)

   //Copia o tamanho e grupo de campos do campo Loja no SA2
   DbSeek("A1_LOJA")
   nTamLoja		:= X3_TAMANHO
   cGrupoLoja	:= X3_GRPSXG

   //FDR - 30/11/2011
   o:TableStruct("SX3",{"X3_CAMPO","X3_VALID"},2)
   o:TableData("SX3",{"W2_FORN"  ,"ExistCpo('SA2', M->W2_FORN+If(Empty(EicRetLoja('M', 'W2_FORLOJ')),'',M->W2_FORLOJ)) .And. PO420VAL('W2_FORN')"}) 
   //o:TableData("SX3",{"W2_FORN","ExistCpo('SA2', M->(W2_FORN+If(EicLoja(),W2_FORLOJ,''))) .And. PO420VAL('W2_FORN')"}) 

   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"                ,"X3_PICTURE"            ,"X3_VALID"                     ,"X3_USADO"   ,"X3_RELACAO"                                                                                  ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER"                                                       ,"X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"                                                                    ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"},2)

   For nInc1 := 1 To Len(aCampos)
      
      //Acerta o tamanho do nome dos campos
      cCampoFOR	:= IncSpace(aCampos[nInc1][1], TAM_CAMPO, .F.)
      cCampoLJ	:= IncSpace(aCampos[nInc1][2], TAM_CAMPO, .F.)
      cValidLJ	:= aCampos[nInc1][3]
      cAliCad   := aCampos[nInc1][4]
      
      If DbSeek(cCampoLJ)
         Loop
      EndIf
      
      //Posiciona no campo "Código" (base para o campo Loja)
      If !DbSeek(cCampoLJ) .And. DbSeek(cCampoFOR)
      
         cAlias := X3_ARQUIVO
         
         //Cria array na estrutura da exigida pelo objeto de update
         aCampo := Array(TAM_ASX3)
         
         //A ordem dos campos Loja será sempre a ordem após o campo Código correspondente
         If (nPos1 := aScan(aAltOrdem, {|x| x[1] == cAlias})) > 0 .And. (nPos2 := aScan(aAltOrdem[nPos1][2], {|x| AllTrim(x[1]) == Alltrim(cCampoFOR)})) > 0
            cOrdem := SomaIt(aAltOrdem[nPos1][2][nPos2][3])
         Else
            cOrdem := SomaIt(X3_ORDEM)
         EndIf
         
         //*** Copia as informações base do campo Código
         aCampo[1]  := X3_ARQUIVO		//"X3_ARQUIVO"
         aCampo[2]  := cOrdem			//"X3_ORDEM"
         aCampo[4]  := "C"				//X3_TIPO
         aCampo[5]  := nTamLoja			//X3_TAMANHO
         aCampo[6]  := 0				//X3_DECIMAL
         aCampo[10] := "Código da Loja"	//"X3_DESCRIC"
         aCampo[11] := "Código da Loja"	//"X3_DESCSPA"
         aCampo[12] := "Código da Loja"	//"X3_DESCENG"
         aCampo[13] := ""				//"X3_PICTURE"
         aCampo[15] := X3_USADO			//"X3_USADO"
         aCampo[16] := ""				//"X3_RELACAO"
         aCampo[17] := ""				//"X3_F3"
         aCampo[18] := X3_NIVEL			//"X3_NIVEL"
         aCampo[19] := X3_RESERV		//"X3_RESERV"
         aCampo[20] := X3_CHECK			//"X3_CHECK"
         aCampo[21] := X3_TRIGGER		//"X3_TRIGGER"
         aCampo[22] := X3_PROPRI		//"X3_PROPRI"
         aCampo[23] := X3_BROWSE		//"X3_BROWSE"
         aCampo[24] := X3_VISUAL		//"X3_VISUAL"
         aCampo[25] := X3_CONTEXT		//"X3_CONTEXT"
         aCampo[26] := X3_OBRIGAT		//"X3_OBRIGAT"
         aCampo[27] := ""				//"X3_VLDUSER"
         aCampo[28] := ""				//"X3_CBOX"
         aCampo[29] := ""				//"X3_CBOXSPA"
         aCampo[30] := ""				//"X3_CBOXENG"
         aCampo[31] := ""				//"X3_PICTVAR"
         aCampo[32] := X3_WHEN			//"X3_WHEN"
         aCampo[33] := ""				//"X3_INIBRW"
         aCampo[34] := cGrupoLoja		//"X3_GRPSXG"
         aCampo[35] := X3_FOLDER		//"X3_FOLDER"
         aCampo[36] := X3_PYME			//"X3_PYME"
         aCampo[37] := ""				//"X3_CONDSQL"
         aCampo[38] := ""				//"X3_CHKSQL"
         aCampo[39] := ""				//"X3_IDXSRV"
         aCampo[40] := ""				//"X3_ORTOGRA"
         aCampo[41] := ""				//"X3_IDXFLD"
         aCampo[42] := ""				//"X3_TELA"
         //***
         
         //*** Insere as informações específicas do novo campo Loja
         aCampo[3]  := cCampoLJ	//"X3_CAMPO"
         cNome := "Loja"
         If "FAB" $ cCampoLJ
            cNome := "Loja Fa."
         ElseIf "FOR" $ cCampoLJ
            cNome := "Loja Fo."
         EndIf
         aCampo[7]  := cNome			//"X3_TITULO"
         aCampo[8]  := cNome			//"X3_TITSPA"
         aCampo[9]  := cNome			//"X3_TITENG"
         //Define o "X3_VALID" default ou o que for informado no array
         If cValidLJ == Nil
            aCampo[14] := "ExistCpo('" + cAliCad + "', M->(" + AllTrim(cCampoFOR) + "+" + AllTrim(cCampoLJ) + "))"
         Else
            aCampo[14] := cValidLJ
         EndIf
         //***
         
         //Adiciona no objeto de update o novo campo
         Aadd(o:aSX3, aClone(aCampo))
         
         //Ajusta a ordem dos demais campos
         If (nPos1 := aScan(aAltOrdem, {|x| x[1] == X3_ARQUIVO})) == 0
            //Guarda no array a definição de todos os campos da tabela
            aAdd(aAltOrdem, {X3_ARQUIVO, RetAllSX3(X3_ARQUIVO)})
            nPos1 := Len(aAltOrdem)
         EndIf
         
         //Se o campo novo não afetar a ordem da tabela (final), somente adiciona no final do array
         If (nPos2 := aScan(aAltOrdem[nPos1][2], {|x| x[3] == cOrdem })) == 0
            aAdd(aAltOrdem[nPos1][2], {cCampoLJ, cOrdem, cOrdem})
         Else
            //Soma 1 na ordem de todos os campos que vierem após o campo novo
            Soma1SX3(aAltOrdem[nPos1][2], nPos2)
            //Adiciona o campo novo
            aAltOrdem[nPos1][2][nPos2] := {cCampoLJ, cOrdem, cOrdem}
         EndIf
      EndIf
   Next
   
   //Verifica quais campos sofreram alteração e inclui a alteração no objeto de update.
   SX3->(DbSetOrder(2))
   For nInc1 := 1 To Len(aAltOrdem)
      For nInc2 := 1 To Len(aAltOrdem[nInc1][2])
         If DbSeek(aAltOrdem[nInc1][2][nInc2][1])
            If X3_ORDEM <> aAltOrdem[nInc1][2][nInc2][3]
               aCampo := Array(TAM_ASX3)
               aCampo[1] := aAltOrdem[nInc1][1]	 			//ALIAS
               aCampo[2] := aAltOrdem[nInc1][2][nInc2][3]	//NOVA ORDEM
               aCampo[3] := aAltOrdem[nInc1][2][nInc2][1]	//CAMPO
               //Adiciona no objeto de update o campo que terá a ordem alterada
               Aadd(o:aSX3, aClone(aCampo))
            EndIf
         //Verifica se o novo campo teve a ordem alterada devido aos ajustes (caso tenha mais de uma nova 
         //loja na mesma tabela)
         ElseIf (nPos1 := aScan(o:aSX3, {|x| AllTrim(Upper(x[3])) == AllTrim(Upper(aAltOrdem[nInc1][2][nInc2][1])) })) > 0
            If o:aSX3[nPos1][2] <> aAltOrdem[nInc1][2][nInc2][3]
               o:aSX3[nPos1][2] := aAltOrdem[nInc1][2][nInc2][3]
            EndIf
         EndIf
      Next
   Next
   
   //TDF - 05/08/2011 - Permitir a atualização do X3_ORDEM para reordenar a tabela após inclusão de campos da loja.
   //o:aDics[7][6][1]:= {}
   
   //*** Acerta os iniializadores padrão e browse
   aInicializador := {}
   aAdd(aInicializador, {"EI4_CLINOM", "AvField('EI4_CLIENT+EI4_CLILOJ','A1_NREDUZ')"})
   aAdd(aInicializador, {"W2_CLINOME", "AvField('W2_CLIENTE+W2_CLILOJ','A1_NREDUZ')"})
   aAdd(aInicializador, {"EI4_CLINOM", "AvField('EI4_CLIENT+EI4_CLILOJ','A1_NREDUZ')"})
   aAdd(aInicializador, {"W2_CLINOME", "AvField('W2_CLIENTE+W2_CLILOJ','A1_NREDUZ')"})
   aAdd(aInicializador, {"EG0_VM_FOR", "AvField('EG0_FORNEC+EG0_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"EI4_FORNDE", "AvField('EI4_FORN+EI4_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"EI4_EXPNOM", "AvField('EI4_EXPORT+EI4_EXPLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"EIJ_FORNVM", "AvField('EIJ_FORN+EIJ_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"EIJ_FABRVM", "AvField('EIJ_FABR+EIJ_FABLOJ','A2_NREDUZ')"})
   //aAdd(aInicializador, {"A5_NOMERED", "AvField('A5_FORNECE+A5_LOJA','A2_NREDUZ')"})
 //  aAdd(aInicializador, {"A5_FABRRED", "AvField('A5_FABR+A5_FALOJA','A2_NREDUZ')"})
   aAdd(aInicializador, {"W0_FORNDES", "AvField('W0_FORN+W0_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W1_FAB_NOM", "AvField('W1_FABR+W1_FABLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W1_FOR_NOM", "AvField('W1_FORN+W1_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W2_FORNDES", "AvField('W2_FORN+W2_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W2_EXPNOME", "AvField('W2_EXPORTA+W2_EXPLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W3_FAB_DES", "AvField('W3_FABR+W3_FABLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"WB_FORNDES", "AvField('WB_FORN+WB_LOJA','A2_NREDUZ')"})
   aAdd(aInicializador, {"WP_FABRDES", "AvField('WP_FABR+WP_FABLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"YG_NOMFABR", "AvField('YG_FABRICA+YG_FABLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"EI4_EXPNOM", "AvField('EI4_EXPORT+EI4_EXPLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"EI4_FORNDE", "AvField('EI4_FORN+EI4_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"EIJ_FABRVM", "AvField('EIJ_FABR+EIJ_FABLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"EIJ_FORNVM", "AvField('EIJ_FORN+EIJ_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W0_FORNDES", "AvField('W0_FORN+W0_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W1_FAB_NOM", "AvField('W1_FABR+W1_FABLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W1_FOR_NOM", "AvField('W1_FORN+W1_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W2_EXPNOME", "AvField('W2_EXPORTA+W2_EXPLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W2_FORNDES", "AvField('W2_FORN+W2_FORLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"W3_FAB_DES", "AvField('W3_FABR+W3_FABLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"WP_FABRDES", "AvField('WP_FABR+WP_FABLOJ','A2_NREDUZ')"})
   aAdd(aInicializador, {"YG_NOMFABR", "AvField('YG_FABRICA+YG_FABLOJ','A2_NREDUZ')"})
   For nInc := 1 To Len(aInicializador)
      If (nPos := aScan(o:aSX3, {|x| x[3] == aInicializador[nInc][1] })) == 0
         aAdd(o:aSX3, Array(TAM_ASX3))
         nPos := Len(o:aSX3)
         o:aSX3[nPos][3] := aInicializador[nInc][1]
      EndIf
      o:aSX3[nPos][16] := aInicializador[nInc][2]
      o:aSX3[nPos][33] := aInicializador[nInc][2]
   Next
   //***

   //Inclusão de Valid (amarração produto x fornecedor)
   aValid:= {}
   AAdd(aValid, {"A5_FALOJA", 'ExistCpo("SA2", M->A5_FABR+M->A5_FALOJA) .And. A060Valid("A5_FALOJA")'})
   For nInc := 1 To Len(aValid)
      If (nPos := aScan(o:aSX3, {|x| x[3] == aValid[nInc][1] })) == 0
         aAdd(o:aSX3, Array(TAM_ASX3))
         nPos := Len(o:aSX3)
         o:aSX3[nPos][3] := aValid[nInc][1]
      EndIf
      o:aSX3[nPos][14] := aValid[nInc][2]
   Next


Return Nil

Static Function AtuSX7(o, aCposLoja)
Local aOrd		:= SaveOrd("SX3")
Local cArea 	:= Alias(), nInc
Local aRemover 	:= {"A1_NOME", "A2_NOME", "A1_NREDUZ", "A2_NREDUZ"}
Local aNaoCriar := {"W1_FABR", "W1_FORN"}
   
   SX3->(DbSetOrder(2))
   DbSelectArea("SX7")
   
   //aAdd(aCposLoja, {"A5_FORNECE", "A5_LOJA", Nil, "SA2"})
   //aAdd(aCposLoja, {"A5_FABR", "A5_FALOJA", Nil, "SA2"})

   aCposLoja := RetirarGatilho(aCposLoja,"W2_CLIENTE")
   aCposLoja := RetirarGatilho(aCposLoja,"W2_FORN")

   For nInc := 1 To Len(aCposLoja)
      cCpoFor		:= aCposLoja[nInc][1]
      cCpoLoj		:= aCposLoja[nInc][2]
      cCpoDesc		:= ""
      cAlias		:= aCposLoja[nInc][4]
      cChaveValid	:= 'AvCpo("' + cAlias + '", ' + cCpoFor + '+' + cCpoLoj + ')'
      cChaveBusca	:= 'xFILIAL("' + cAlias + '")+' + cCpoFor + "+" + cCpoLoj
      lFound		:= SX7->(DbSeek(cCpoFor))
      
      //Somente trata os gatilhos se o campo loja ainda não existir no dicionário (ou seja, será incluído nesta execução)
      //Checa também o campo do fornecedor pois se ele não existir (ex. EW5), a loja também não será incluída
      If SX3->(DbSeek(cCpoLoj)) .Or. !SX3->(DbSeek(cCpoFor))
         Loop
      EndIf
      
      //Verifica se existem gatilhos para o campo código do fornecedor que atualizem o campo descrição
      While !Eof() .And. X7_CAMPO == cCpoFor
         If (nPos := aScan(aRemover, {|x| x $ X7_REGRA})) > 0
            //Se encontrar, inclui condição no gatilho para só preencher o nome se a loja for válida
            aAdd(o:aSX7, {X7_CAMPO, X7_SEQUENC, cAlias + "->" + aRemover[nPos], X7_CDOMIN, "P", "S",  cAlias, 1, cChaveBusca, cChaveValid, X7_PROPRI})
            cCpoDesc := X7_CDOMIN
            cCpoNome := aRemover[nPos]
         EndIf
         DbSkip()
      EndDo
      If lFound
         SX7->(DbSkip(-1))
         cLastSeq := SomaIt(X7_SEQUENC)
      Else
         cLastSeq := "001"
      EndIf
      //Se foi encontrado um gatilho no campo código para preencher o nome, inclui um no campo loja com o mesmo propósito
      If !Empty(cCpoDesc)
         aAdd(o:aSX7, {cCpoLoj, cLastSeq, cAlias + "->" + cCpoNome, cCpoDesc, "P", "S", cAlias, 1, cChaveBusca, cChaveValid, "S"})
         cLastSeq := SomaIt(cLastSeq)
      ElseIf cCpoFor == "W2_FORN"
         aAdd(o:aSX7, {cCpoLoj, cLastSeq, cAlias + "->A2_NREDUZ", "W2_FORNDES", "P", "S", cAlias, 1, cChaveBusca, cChaveValid, "S"})
         cLastSeq := SomaIt(cLastSeq)
      EndIf
      If aScan(aNaoCriar, cCpoFor) == 0
         //Inclui gatilho no campo Código para apagar o campo Loja caso a nova chave seja inválida
         aAdd(o:aSX7, {cCpoFor, cLastSeq, "''", cCpoLoj, "P", "N", "", 0, "", "!" + cChaveValid, "S"})
         If !Empty(cCpoDesc)
            cLastSeq := SomaIt(cLastSeq)
            //Caso o campo código preencha a descrição, cria campo para apagar a descrição quando apagar a Loja
            aAdd(o:aSX7, {cCpoFor, cLastSeq, "''", cCpoDesc, "P", "N", "", 0, "", "!" + cChaveValid, "S"})
         EndIf
      EndIf
   Next

   aAltSX7 := {}
   aAdd(aAltSX7, {"EIJ_FABR", "001", 'AvField("EIJ_FABR+EIJ_FABLOJ","A2_NOME","G")'})
   aAdd(aAltSX7, {"EIJ_FORN", "001", 'AvField("EIJ_FORN+EIJ_FORLOJ","A2_NOME","G")'})
   aAdd(aAltSX7, {"W0_FORN"	, "001", 'AvField("W0_FORN+W0_FORLOJ","A2_NREDUZ","G")'})
   //aAdd(aAltSX7, {"W2_FORN"	, "001", 'AvField("W2_FORN+W2_FORLOJ","A2_NOME","G")'})
   aAdd(aAltSX7, {"WP_FABR"	, "001", 'AvField("WP_FABR+WP_FABLOJ","A2_NREDUZ","G")'})

   For nInc := 1 To Len(aAltSx7)
      If (nPos := aScan(o:aSX7, {|x| x[1]+x[2] == aAltSX7[nInc][1]+aAltSX7[nInc][2] })) == 0
         aAdd(o:aSX7, Array(TAM_ASX7))
         nPos := Len(o:aSX7)
         o:aSX7[nPos][1] := aAltSX7[nInc][1]
         o:aSX7[nPos][2] := aAltSX7[nInc][2]
      EndIf
      o:aSX7[nPos][3] := aAltSX7[nInc][3]
   Next
   
   //Tratamentos produto x fornecedor
   aAdd(o:aSX7, {"A5_FORNECE", "004", "SA2->A2_NREDUZ", "A5_NOMERED", "P", "S", "SA2", 1, 'xFilial("SA2")+M->A5_FORNECE+If(nModulo==17 .Or. nModulo==29,EicRetLoja("M","A5_LOJA"),"")', "nModulo<>21", "S"})
   aAdd(o:aSX7, {"A5_FABR", "001", "SA2->A2_NREDUZ", "A5_FABRRED", "P", "S", "SA2", 1, 'xFilial("SA2")+M->A5_FABR+If(nModulo==17 .Or. nModulo==29,EicRetLoja("M","A5_FALOJA"),"")',"", "S"})
   aAdd(o:aSX7, {"A5_FABR", "002", "SA2->A2_LOJA"  , "A5_FALOJA" , "P", "S", "SA2", 1, 'xFilial("SA2")+M->A5_FABR+If(nModulo==17,EicRetLoja("M","A5_FALOJA"),"")', "nModulo=17.or.nModulo=30.or.nModulo=31", "S"})
   
   //AOM - 16/12/10
   aAdd(o:aSX7, {"W9_FORN"   , "001", "SA2->A2_NREDUZ" , "W9_NOM_FOR" , "P", "S", "SA2", 1, 'xFilial("SA2")+M->W9_FORN +M->W9_FORLOJ'                                                    , ""                                      , "S"})   
   aAdd(o:aSX7, {"EIC_FORN"  , "001", "SA2->A2_LOJA"   , "EIC_LOJA"   , "P", "S", "SA2", 1, 'xFilial("SA2")+M->EIC_FORN+M->EIC_LOJA'                                                     , ""                                      , "S"})

   //TDF - 08/12/11
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"       ,"X7_CDOMIN"   ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                                                                        ,"X7_CONDIC"   ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"W2_FORN"   , "001"      ,"SA2->A2_LOJA"   , "W2_FORLOJ"  , "P"     , "S"     , "SA2"    , 1        , 'xFilial()+M->W2_FORN + If(Empty(EicRetLoja("M", "W2_FORLOJ")),"",M->W2_FORLOJ)' , ""           , "S"       })
   o:TableData("SX7"  ,{"W2_FORN"   , "002"      ,"SA2->A2_NREDUZ" , "W2_FORNDES" , "P"     , "S"     , "SA2"    , 1        , 'xFilial("SA2")+M->W2_FORN+M->W2_FORLOJ'                                         , ""           , "S"       })   
   
   //FDR - 14/12/11  
   o:TableData("SX7"  ,{"W2_CLIENTE"   , "001"      , "SA1->A1_LOJA"     , "W2_CLILOJ"   , "P"     , "S"     , "SA1"    , 1        , 'xFILIAL("SA1")+W2_CLIENTE+If(Empty(EicRetLoja("M", "W2_CLILOJ")),"",M->W2_CLILOJ)'        , ""                                    , "S"       })   
   o:TableData("SX7"  ,{"W2_CLIENTE"   , "002"      , "SA1->A1_NREDUZ"   , "W2_CLINOME"  , "P"     , "S"     , "SA1"    , 1        , 'xFILIAL("SA1")+W2_CLIENTE+If(Empty(EicRetLoja("M", "W2_CLILOJ")),"",M->W2_CLILOJ)'        , "AvCpo('SA1', W2_CLIENTE+W2_CLILOJ)"  , "S"       })   
   
   
DbSelectArea(cArea)
Restord(aOrd, .T.)
Return

Static Function RetirarGatilho(aCpos,cCampo)
Local nPos := 0

   nPos := aScan(aCpos,{|X| AllTrim(Upper(X[1])) == Alltrim(Upper(cCampo))})
   aDel(aCpos,nPos)
   aSize(aCpos,Len(aCpos)-1)

Return aClone(aCpos)

Static Function AtuSXB(o)
Local nInc
Local aColSXB := {}
/*
   //*** Define as novas colunas loja no SXB
   //    F3       COD LOJA  COD
   aAdd(aColSXB, {"AVI002","A5_FALOJA","A5_FABR"})
   aAdd(aColSXB, {"E92","A2_LOJA","A2_COD"})
   aAdd(aColSXB, {"EA1","A1_LOJA","A1_COD"})
   aAdd(aColSXB, {"EXP","A2_LOJA","A2_COD"})
   aAdd(aColSXB, {"FABR","A2_LOJA","A2_COD"})
   aAdd(aColSXB, {"MA8","A1_LOJA","A1_COD"})
   aAdd(aColSXB, {"VSB","A1_LOJA","A1_COD"})
   aAdd(aColSXB, {"W11","A5_FALOJA","A5_FABR"})
   aAdd(aColSXB, {"W13","A5_FALOJA","A5_FABR"})

   For nInc := 1 To Len(aColSXB)
      AddSXB4(aColSXB[nInc][1], aColSXB[nInc][2], aColSXB[nInc][3], o:aSXB, o:aDel)
   Next   

   o:TableStruct("SXB",{"XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"     ,"XB_DESCSPA"    ,"XB_DESCENG"    ,"XB_CONTEM","XB_WCONTEM"},1)
   AddSXB5("A5_FABR", o:aSXB, o:aDel,    { "AVI002"  , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA5->A5_FALOJA", ""   })
   AddSXB5("A5_FABR", o:aSXB, o:aDel,    { "E00"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA5->A5_FALOJA", ""   })   //Tipo RE
   AddSXB5("A5_FORNECE", o:aSXB, o:aDel, { "E01"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA5->A5_LOJA"  , ""   })   //Tipo RE
   AddSXB5("A1_COD", o:aSXB, o:aDel,     { "EA1"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA1->A1_LOJA"  , ""   })
   AddSXB5("A2_COD", o:aSXB, o:aDel,     { "EXP"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  , ""   })
   AddSXB5("A2_COD", o:aSXB, o:aDel,     { "SA2"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  , ""   })
    */
   //TDF - 08/12/11
  // AddSXB5("A2_COD", o:aSXB, {}/*o:aDel*/,     { "YA2"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"   , ""   })  
  // AddSXB5("A2_COD", o:aSXB, {}/*o:aDel*/,     { "YA2"     , "5"      ,"03"     ,""          ,""              ,""              ,""              ,"SA2->A2_NREDUZ"  , ""   })  
   
/*   AddSXB5("A2_COD", o:aSXB, o:aDel,     { "A2A"     , "5"      ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  , ""   }) 
   AddSXB5('If(Alias()=="SA2",A2_COD,A1_COD)', o:aSXB, o:aDel, { "CLF"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,'If(Alias()=="SA1", SA1->A1_LOJA,SA2->A2_LOJA)',  ""    })  //Tipo RE
   AddSXB5("A2_COD", o:aSXB, o:aDel, { "CNC"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA",   ""   })
   AddSXB5('Iif(Alias()=="SA1",SA1->A1_COD,SA2->A2_COD)', o:aSXB, o:aDel, { "DL2"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,'If(Alias()=="SA1", SA1->A1_LOJA,SA2->A2_LOJA)', ""     })  //Tipo RE
   AddSXB5("A2_COD", o:aSXB, o:aDel, { "E92"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA",  ""    })
   AddSXB5("A2_COD", o:aSXB, o:aDel, { "FABR"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  , ""   })
   AddSXB5("A2_COD", o:aSXB, o:aDel, { "FTGFTE"  , "5"       ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA",   ""   })  //Tipo RE
   AddSXB5("A2_COD", o:aSXB, o:aDel, { "LINK"  , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA"  , ""   })  //Tipo RE
   AddSXB5("A2_COD", o:aSXB, o:aDel, { "WA2"   , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA2->A2_LOJA" ,  ""   })
   AddSXB5("A1_COD", o:aSXB, o:aDel, { "CLI"   , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA1->A1_LOJA"  , ""   })
   AddSXB5("A1_COD", o:aSXB, o:aDel, { "MA8"  , "5"          ,"03"     ,""          ,""              ,""              ,""              ,"SA1->A1_LOJA"   ,""   })
   AddSXB5("A1_COD", o:aSXB, o:aDel, { "OF1"   , "5"         ,"02"     ,""          ,""              ,""              ,""              ,"SA1->A1_LOJA"   ,""   })
   AddSXB5("A1_COD", o:aSXB, o:aDel, { "VSB"  , "5"          ,"02"     ,""          ,""              ,""              ,""              ,"SA1->A1_LOJA"    ,""  })
   AddSXB5("A5_FABR", o:aSXB, o:aDel, { "W11"  , "5"          ,"02"     ,""          ,""              ,""              ,""              ,"SA5->A5_FALOJA"  ,""    })
   AddSXB5("A5_FABR", o:aSXB, o:aDel, { "W13"  , "5"          ,"02"     ,""          ,""              ,""              ,""              ,"SA5->A5_FALOJA"    ,""  })*/

Return 

/*
Função	: RetAllSX3(cAlias)
Objetivo: Retornar array com todos os campos de determinada tabela e sua respectiva ordem
Parâmet.: cAlias - Alias da tabela
Retorno	: aFields -> Array contendo todos os campos encontrados, com a estrutura:
                     {CAMPO, ORDEM, ORDEM}, sendo a posicição 2 a ordem do dicionário, e a posição 3 será a 
                     ordem que será incrementada posteriormente conforme necessidade.
Autor	: Rodrigo Mendes
Data	: 29/04/10
*/
Static Function RetAllSX3(cAlias)
Local aFields := {}
Local aOrd := SaveOrd("SX3")

   DbSetOrder(1)
   DbSeek(cAlias)
   While !Eof() .And. X3_ARQUIVO == cAlias
      aAdd(aFields, {X3_CAMPO, X3_ORDEM, X3_ORDEM})
      DbSkip()
   EndDo

RestOrd(aOrd, .T.)
Return aFields

/*
Função	: Soma1SX3(aCampos, nStart)
Objetivo: Incluir uma nova posição no array (para um novo campo) e incrementar a ordem dos campos.
Parâmet.: aCampos -> Array com todos os campos da tabela, conforme estrutura de retorno da estática RetAllSX3.
					 Tratado por referência.
		  nStart  -> Ordem do campo que será incluido e a partir do qual os campos em sequência serão incrementados
Retorno	: Nenhum, as informações são alteradas diretamente no array forncecido como parâmetro.
Autor	: Rodrigo Mendes
Data	: 29/04/10
*/
Static Function Soma1SX3(aCampos, nStart)
Local nInc

   aAdd(aCampos, Nil)
   For nInc := Len(aCampos) - 1 To nStart Step -1
      aCampos[nInc+1]		:= aClone(aCampos[nInc])
      aCampos[nInc+1][3]	:= SomaIt(aCampos[nInc+1][3])
   Next
   aCampos[nStart] := Array(3)

Return Nil

Static Function AddSXB5(cCodFor, aSXB, aDelSXB, aNewSXB)
Local cAlias	:= Alias()
Local cTipo		:= "5", cF3
Local aAltSXB	:= {}
Local nInc1, nInc2

Begin Sequence
   
   DbSelectArea("SXB")
   If SXB->(DbSeek(Avkey(aNewSXB[1], "XB_ALIAS")+Avkey(aNewSXB[2], "XB_TIPO")+Avkey(aNewSXB[3], "XB_SEQ")+Avkey(aNewSXB[4], "XB_COLUNA")))
      // BAK - 14/12/2011 - Alteração para verificar o conteudo novo com o cadastrado
      If Len(aNewSXB) > 8 .And. AvKey(aNewSXB[8],"XB_CONTEM") == SXB->XB_CONTEM
         Break
      EndIf 
   EndIf                           

   cF3		:= IncSpace(aNewSXB[1], TAM_CODSXB, .F.)
   cTipo	:= IncSpace(cTipo, TAM_TIPSXB, .F.)
      
   If (nPos1 := aScan(aAltSXB, {|x| x[1]+x[2] == cF3+cTipo })) == 0
      aAdd(aAltSXB, {cF3, cTipo, "", RetAllSXB(cF3+cTipo,aNewSXB)}) // FDR - 14/12/2011 - Alteração para verificar o conteudo novo com o cadastrado
      nPos1 := Len(aAltSXB)
   EndIf
      
   If (nPos2 := aScan(aAltSXB[nPos1][4], {|x| cCodFor $ AllTrim(x[8]) })) > 0
      cCol := SomaIt(aAltSXB[nPos1][4][nPos2][3])
      Soma1SXB(aAltSXB[nPos1][4], aDelSXB, nPos2 + 1, 3)
      aNewSXB[3] := cCol
      aAltSXB[nPos1][4][nPos2 + 1] := aNewSXB
   Else
      aAdd(aAltSXB[nPos1][4], aNewSXB)
   EndIf
   
   For nInc1 := 1 To Len(aAltSXB)
      For nInc2 := 1 To Len(aAltSXB[nInc1][4])
         aAdd(aSXB, aClone(aAltSXB[nInc1][4][nInc2]))
      Next
   Next

End Sequence

DbSelectArea(cAlias)
Return Nil

Static Function AddSXB4(cF3, cCodLoja, cCodFor, aSXB, aDelSXB)
Local cAlias	:= Alias()
Local cTipo		:= "4"
Local aAltSXB	:= {}
Local nInc1, nInc2

   DbSelectArea("SXB")

   cF3		:= IncSpace(cF3, TAM_CODSXB, .F.)
   cTipo	:= IncSpace(cTipo, TAM_TIPSXB, .F.)
   
   For nInc1 := 1 To 30

      cSeq := StrZero(nInc1, TAM_SEQSXB)

      If DbSeek(cF3+cTipo+cSeq) .And. ExistColLoja(cF3+cTipo+cSeq, cCodLoja)
         Exit
      EndIf
      
      If (nPos1 := aScan(aAltSXB, {|x| x[1]+x[2]+x[3] == cF3+cTipo+cSeq })) == 0
         aAdd(aAltSXB, {cF3, cTipo, cSeq, RetAllSXB(cF3+cTipo+cSeq)})
         nPos1 := Len(aAltSXB)
      EndIf
      
      If (nPos2 := aScan(aAltSXB[nPos1][4], {|x| cCodFor == AllTrim(x[8]) })) > 0
         cCol := SomaIt(aAltSXB[nPos1][4][nPos2][4])
         Soma1SXB(aAltSXB[nPos1][4], aDelSXB, nPos2 + 1, 4)
                                       // XB_ALIAS, XB_TIPO, XB_SEQ, XB_COLUNA, XB_DESCRI, XB_DESCSPA, XB_DESCENG, XB_CONTEM, XB_WCONTEM
         aAltSXB[nPos1][4][nPos2 + 1] := {cF3     , cTipo  , cSeq  , cCol     , "Loja"   , "Tienda"  , "Store"   , cCodLoja ,           }
      EndIf
   Next
   
   For nInc1 := 1 To Len(aAltSXB)
      For nInc2 := 1 To Len(aAltSXB[nInc1][4])
         aAdd(aSXB, aClone(aAltSXB[nInc1][4][nInc2]))
      Next
   Next

DbSelectArea(cAlias)
Return

Static Function ExistColLoja(cChave, cCodLoja)
Local lRet := .F.

   While SXB->(!Eof() .And. XB_ALIAS+XB_TIPO+XB_SEQ == cChave)
      If AllTrim(cCodLoja) $ SXB->XB_CONTEM
         lRet := .T.
         Exit
      EndIf
      SXB->(DbSkip())
   EndDo

Return lRet

/*
Função	: RetAllSXB(cAlias)
Objetivo: Retornar array com todas as colunas de determinada sequência do SXB
Parâmet.: cAlias - Alias da tabela
Retorno	: aFields -> Array contendo todos os registros encontrados, com a estrutura:
                     
Autor	: Rodrigo Mendes
Data	: 29/04/10
*/
Static Function RetAllSXB(cChave,aNewSXB)
Local aFields := {}
Local aOrd := SaveOrd("SXB")
Local nLenChave := Len(cChave)

   SXB->(DbSetOrder(1))
   SXB->(DbSeek(cChave))
   While SXB->(!Eof()) .And. Left(SXB->(XB_ALIAS+XB_TIPO+XB_SEQ), nLenChave) == cChave
      // FDR - 14/12/2011 - Alteração para verificar o conteudo novo com o cadastrado
      If Empty(aNewSXB)
         aAdd(aFields, {SXB->XB_ALIAS, SXB->XB_TIPO, SXB->XB_SEQ, SXB->XB_COLUNA, SXB->XB_DESCRI, SXB->XB_DESCSPA, SXB->XB_DESCENG, SXB->XB_CONTEM, SXB->XB_WCONTEM})
      Else
         If SXB->XB_CONTEM == aNewSXB[8]
            aAdd(aFields, {SXB->XB_ALIAS, SXB->XB_TIPO, SXB->XB_SEQ, SXB->XB_COLUNA, SXB->XB_DESCRI, SXB->XB_DESCSPA, SXB->XB_DESCENG, SXB->XB_CONTEM, SXB->XB_WCONTEM})      
         Else
            aAdd(aFields, aNewSXB)      
         EndIf
      EndIf
      DbSkip()
   EndDo

RestOrd(aOrd, .T.)
Return aFields

/*
Função	: Soma1SXB(aCampos, aDel, nStart)
Objetivo: 
Parâmet.: 
Retorno	: Nenhum, as informações são alteradas diretamente nos arrays forncecidos como parâmetros.
Autor	: Rodrigo Mendes
Data	: 29/04/10
*/
Static Function Soma1SXB(aCampos, aDel, nStart, nPosSoma)
Local nInc
                         
   aAdd(aCampos, Nil)
   For nInc := Len(aCampos) - 1 To nStart Step -1
      aCampos[nInc+1]		:= aClone(aCampos[nInc])
      aCampos[nInc+1][nPosSoma]	:= SomaIt(aCampos[nInc+1][nPosSoma])
      /*
      If (nPos := aScan(aDel, {|x| x[1] == "SXB" })) == 0
         aAdd(aDel , {"SXB", {}})
         nPos := Len(aDel)
      EndIf
      If aScan(aDel[nPos][2], {|x| x[1]+x[2]+x[3]+x[4] ==  aCampos[nInc][1]+aCampos[nInc][2]+aCampos[nInc][3]+aCampos[nInc][4]}) == 0
         aAdd(aDel[nPos][2], aClone(aCampos[nInc]))
      EndIf
      */
      aAdd(aDel , {"SXB", aClone(aCampos[nInc])})
   Next
   aCampos[nStart] := Array(TAM_ASXB)

Return Nil


/*
Funcao      : AtuDados
Parametros  : Nenhum
Retorno     : String de tabelas atualizadas
Objetivos   : Efetuar a Carga nos campos de loja
Autor       : Saimon  Vinicius Gava
Data/Hora   : 21/03/2011
Revisao     : 
Obs.        : 
*/

Static Function AtuDados(o,oBar)
Local lTop := .F.
Local aCposLoja := {}, i:= 1 ,cDescCarga:="", j, k
Local lAtu := .F.

#IFDEF TOP
   lTop := .T.
#ENDIF

aAdd(aCposLoja, {"W2_FORN"   , "W2_FORLOJ" , "SW2", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W1_FABR"   , "W1_FABLOJ" , "SW1", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W1_FORN"   , "W1_FORLOJ" , "SW1", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EI4_CLIENT", "EI4_CLILOJ", "EI4", "SA1" , "A1_LOJA", "A1_COD"})
aAdd(aCposLoja, {"EI4_FORN"  , "EI4_FORLOJ", "EI4", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EI4_EXPORT", "EI4_EXPLOJ", "EI4", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EI5_FABR"  , "EI5_FABLOJ", "EI5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EI5_FORN"  , "EI5_FORLOJ", "EI5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EID_FORN"  , "EID_FORLOJ", "EID", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EIJ_FABR"  , "EIJ_FABLOJ", "EIJ", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EIJ_FORN"  , "EIJ_FORLOJ", "EIJ", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EIS_FABR"  , "EIS_FABLOJ", "EIS", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EIS_FORN"  , "EIS_FORLOJ", "EIS", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EZZ_FORN"  , "EZZ_FORLOJ", "EZZ", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W0_FORN"   , "W0_FORLOJ" , "SW0", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W2_CLIENTE", "W2_CLILOJ" , "SW2", "SA1" , "A1_LOJA", "A1_COD"})
aAdd(aCposLoja, {"W2_EXPORTA", "W2_EXPLOJ" , "SW2", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W3_FABR"   , "W3_FABLOJ" , "SW3", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W3_FABR_01", "W3_FAB1LOJ", "SW3", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W3_FABR_02", "W3_FAB2LOJ", "SW3", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W3_FABR_03", "W3_FAB3LOJ", "SW3", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W3_FABR_04", "W3_FAB4LOJ", "SW3", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W3_FABR_05", "W3_FAB5LOJ", "SW3", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W3_FORN"   , "W3_FORLOJ" , "SW3", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W5_FABR"   , "W5_FABLOJ" , "SW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W5_FABR_01", "W5_FAB1LOJ", "SW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W5_FABR_02", "W5_FAB2LOJ", "SW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W5_FABR_03", "W5_FAB3LOJ", "SW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W5_FABR_04", "W5_FAB4LOJ", "SW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W5_FABR_05", "W5_FAB5LOJ", "SW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W5_FORN"   , "W5_FORLOJ" , "SW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W7_FABR"   , "W7_FABLOJ" , "SW7", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W7_FORN"   , "W7_FORLOJ" , "SW7", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W8_FABR"   , "W8_FABLOJ" , "SW8", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W8_FORN"   , "W8_FORLOJ" , "SW8", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WG_EXPORTA", "WG_EXPLOJ" , "SWG", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WG_FORN"   , "WG_FORLOJ" , "SWG", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WJ_FORN"   , "WJ_FORLOJ" , "SWJ", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WK_CODIGO" , "WK_CODLOJ" , "SWK", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WP_FABR"   , "WP_FABLOJ" , "SWP", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WT_FABR"   , "WT_FABLOJ" , "SWT", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WT_FORN"   , "WT_FORLOJ" , "SWT", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WU_FABR"   , "WU_FABLOJ" , "SWU", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WU_FORN"   , "WU_FORLOJ" , "SWU", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"WV_FORN"   , "WV_FORLOJ" , "SWV", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"YG_FABRICA", "YG_FABLOJ" , "SYG", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"YS_FORN"   , "YS_FORLOJ" , "SYS", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EW4_FORN"  , "EW4_FORLOJ", "EW4", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EW5_FORN"  , "EW5_FORLOJ", "EW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"EW5_FABR"  , "EW5_FABLOJ", "EW5", "SA2" , "A2_LOJA", "A2_COD"})
aAdd(aCposLoja, {"W9_FORN"   , "W9_FORLOJ" , "SW9", "SA2" , "A2_LOJA", "A2_COD"})

ChkFile("SA2")  // GFP - 22/01/2013 - Forçar abertura da tabela SA2 para carga de dados.

aCposOk := {}
For i := 1 To Len(aCposLoja)
   cCampoCod := aCposLoja[i][1]
   cCampoLoja:= aCposLoja[i][2]
   cAlias    := aCposLoja[i][3]
   cAliasCad := aCposLoja[i][4]
   cCampoCh  := aCposLoja[i][5] 
   cCodCh    := aCposLoja[i][6]
      
   If (nPos := aScan(aCposOk,{|X| X[1] == cAlias})) == 0
      aAdd(aCposOk,{cAlias,{{cCampoCod, cCampoLoja, cAliasCad, cCampoCh, cCodCh }}})
   Else
      aAdd(aCposOk[nPos][2],{cCampoCod, cCampoLoja, cAliasCad, cCampoCh, cCodCh })
   EndIf
   
Next i

If lTop
   ProcRegua(Len(aCposOk))
Else
   nTot := Len(aCposLoja)
   For i := 1 To Len(aCposOk)
      nTot += (aCposOk[i][1])->(RecCount())
   Next i
   
   ProcRegua(nTot)
EndIf

For i:= 1 To Len(aCposOk)
   
   cAlias    := aCposOk[i][1]
      
   If SX2->(DBSEEK(cAlias)) .AND. ChkFile(cAlias)
   
      dbSelectArea(cAlias)      
      If !lTop
      
         (cAlias)->(DbSeek(xFilial()))
         While (cAlias)->(!Eof() .And. &(If(Left(cAlias, 1) == "S", Right(calias, 2), cAlias)+"_FILIAL") == xFilial() )
            IncProc("Efetuando carga na base de dados...")

            Reclock(cAlias)
            For j := 1 To Len(aCposOk[i][2])
               cCampoCod := aCposOk[i][2][j][1]
               cCampoLoja:= aCposOk[i][2][j][2]
               cAliasCad := aCposOk[i][2][j][3]
               cCampoCh  := aCposOk[i][2][j][4]
                     
               If Empty(&(cAlias+"->"+cCampoLoja))
                 (cAlias)->&(cCampoLoja) := Posicione(cAliasCad,1, xFilial(cAliasCad)+(cAlias)->&(cCampoCod), cCampoCh)
                 lAtu := .T.
               EndIf
            Next j
            MsUnlock()
         
            (cAlias)->(DbSkip())
         EndDo
      Else   
               
         cSet := ""
         For j := 1 To Len(aCposOk[i][2])
            cCampoCod := aCposOk[i][2][j][1]
            cCampoLoja:= aCposOk[i][2][j][2]
            cAliasCad := aCposOk[i][2][j][3]
            cCampoCh  := aCposOk[i][2][j][4]
            cCodCh    := aCposOk[i][2][j][5]
            
            aOrd := EasyQuebraChave((cAliasCad)->(IndexKey(1)),.T.)
            cOrder := ""
            For k := 1 To Len(aOrd)
               cOrder += aOrd[k]+","
            Next k
            cOrder := Left(cOrder,Len(cOrder)-1)
            
            cSet += cCampoLoja+" = COALESCE((select "+cCampoCh+" from (select ROW_NUMBER() OVER(ORDER BY "+cOrder+" ASC) AS NUM, "+cCampoCh+" from "+RetSQLName(cAliasCad)+" where "+cCodCh+" = "+cCampoCod+") A where NUM = 1),''),"
         
         Next j
 
         cUpd := "update "+RetSQLName(cAlias)+" set "+Left(cSet,Len(cSet)-1)+" where D_E_L_E_T_ = '' AND "+cCampoLoja+" = ''"
         IncProc("Efetuando carga na base de dados...")
         
         If (nRet := TCSQLExec(cUpd)) <> 0
            Alert(" Erro "+str(nRet,3)+": "+TCSQLERROR())
         Else
            lAtu := .T.
         EndIf
      Endif
      
      If lAtu .And. !(cAlias $ cDescCarga)
         cDescCarga+="Efetuada carga na tabela "  +cAlias+ENTER
      EndIf
   EndIf
Next i
Return cDescCarga