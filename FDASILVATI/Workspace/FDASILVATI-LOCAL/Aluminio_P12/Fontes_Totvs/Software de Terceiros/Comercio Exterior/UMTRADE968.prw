#Include "TOPCONN.ch"
/*
Funcao      : UMTRADE968
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos parâmetros MV_EEC0052 e MV_EIC0067
Autor       : Nilson César C. Filho
Data/Hora   : 01/06/2017 14:00
Revisao     :
Obs.        :
*/
*---------------------------*
User Function UMTRADE968(o)
*---------------------------*

If FindFunction("AVUpdate01")

   oUpd           	:= AVUpdate01():New()
   oUpd:aChamados 	:= { {EEC,{|o|UMTRADE968(o)}} }
   oUpd:aDados      := { {|o| CargaELO(o)},{|o| AtuStatusDUE(o) }}
   oUpd:cTitulo     := "Implementação da D.U-E (Declaração única de exportação)"
   oUpd:cDescricao  := "Este update tem por objetivo a atualização dos dicionários de dados para condicionar o sistema na geração e transmissão da Declaração Única de Exportação (D.U-E)"+;
                       "ao portal único do Siscomex."
   oUpd:Init(o)

Else

   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")

EndIf

Return .T.

*-----------------------------*
Static Function UMTRADE968(o)
*-----------------------------*

o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                           ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_VALID", "X6_INIT", "X6_DEFPOR", "X6_DEFSPA", "X6_DEFENG"})
o:TableData("SX6"  ,{""         ,"MV_EEC0053" ,"L"      ,"Define se utiliza a Declaracao Unica de Exportacao",""          ,""          ,""                                                   ,            ,            ,""        ,""          ,""          ,".T."       ,            ,            ,"S"        ,"S"      ,""        , ""       , ""         , ""         , ""         })
o:TableData("SX6"  ,{""         ,"MV_EEC0054" ,"N"      ,"Integrador deve efetuar integracao com a          ",""          ,""          ,"base de Testes (1) ou com a base de Producao (2)  " ,            ,            ,""        ,""          ,""          ,"1"         ,            ,            ,"S"        ,"S"      ,""        , ""       , ""         , ""         , ""         })

o:TableStruct('SX2',{'X2_CHAVE','X2_ARQUIVO','X2_NOME'                       ,'X2_NOMESPA'     ,'X2_NOMEENG'     ,'X2_ROTINA','X2_MODO','X2_MODOUN','X2_MODOEMP','X2_DELET','X2_TTS','X2_UNICO','X2_PYME','X2_MODULO','X2_DISPLAY','X2_SYSOBJ','X2_USROBJ'})
o:TableData('SX2'  ,{'ELO'     ,            ,'Cod.País Orig.Item Com.ISO3166',                 ,                 ,           ,'C'      ,'C'        ,'C'         ,          ,        ,'ELO_FILIAL+ELO_COD',,,,,})

o:TableStruct('SX3',{'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO'    ,'X3_TITSPA' ,'X3_TITENG' ,'X3_DESCRIC'               ,'X3_DESCSPA'              ,'X3_DESCENG'              ,'X3_PICTURE'     ,'X3_VALID'                      ,'X3_USADO'   ,'X3_RELACAO'                 ,'X3_F3','X3_NIVEL','X3_RESERV'  ,'X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL'   ,'X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX'                                         ,'X3_CBOXSPA' ,'X3_CBOXENG' ,'X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'})
o:TableData('SX3',  {'ELO'       ,'01'      ,'ELO_FILIAL','C'      ,2           ,0           ,'Filial'       ,            ,            ,'Filial do Sistema'        ,                          ,                          ,                 ,                                ,NAO_USADO    ,                             ,       ,          ,             ,          ,            ,           ,           ,'A'           ,'R'         ,            ,            ,                                                  ,             ,             ,            ,         ,           ,'033'      ,           ,         ,            ,           ,           ,            ,           ,         })
o:TableData('SX3',  {'ELO'       ,'02'      ,'ELO_COD'   ,'C'      ,2           ,0           ,'Código'       ,            ,            ,'Código do país ISO 3166'  ,                          ,                          ,                 ,'ExistChav("ELO",M->ELO_COD)'   ,TODOS_MODULOS,                             ,       ,          ,OBRIGAT      ,          ,            ,           ,'S'        ,'A'           ,'R'         ,            ,            ,                                                  ,             ,             ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
o:TableData('SX3',  {'ELO'       ,'03'      ,'ELO_DESC'  ,'C'      ,60          ,0           ,'Descrição'    ,            ,            ,'Descrição do País'        ,                          ,                          ,'@!'             ,                                ,TODOS_MODULOS,                             ,       ,          ,TAM          ,          ,            ,           ,'S'        ,'A'           ,'R'         ,            ,            ,                                                  ,             ,             ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
o:TableData('SX3',  {'EEC'       ,'LE'      ,'EEC_EMFRRC','C'      ,3           ,0           ,'Tipo Despacho',            ,            ,'Tipo do Despacho Export.' ,                          ,                          ,                 ,                                ,EEC_USADO    ,                             ,       ,          ,ORDEM+USO    ,          ,            ,           ,'S'        ,'A'           ,'R'         ,            ,            ,"22=Despacho fora Recinto;281=Recinto Alfandegado",             ,             ,            ,         ,           ,           ,'5'        ,         ,            ,           ,           ,            ,           ,         })
o:TableData('SX3',  {'EEC'       ,'LF'      ,'EEC_RECALF','C'      ,7           ,0           ,'Recinto Alf.' ,            ,            ,'Recinto Alfandegado'      ,                          ,                          ,                 ,'ExistCpo("SJA",M->EEC_RECALF)' ,EEC_USADO    ,                             ,'SJA'  ,          ,TAM+ORDEM+USO,          ,            ,           ,'S'        ,'A'           ,'R'         ,            ,            ,                                                  ,             ,             ,            ,         ,           ,           ,'5'        ,         ,            ,           ,           ,            ,           ,         })
o:TableData('SX3',  {'EEC'       ,'LG'      ,'EEC_STTDUE','C'      ,1           ,0           ,'Status DU-E'  ,            ,            ,'Status de integração DU-E',                          ,                          ,                 ,                                ,EEC_USADO    ,'DU400Relacao("EEC_STTDUE") ',       ,          ,TAM+ORDEM+USO,          ,            ,           ,'S'        ,'V'           ,'R'         ,            ,            ,"#DU400StDue()"                                   ,             ,             ,            ,         ,           ,           ,'5'        ,         ,            ,           ,           ,            ,           ,         })
o:TableData('SX3',  {'SYA'       ,'22'      ,'YA_PAISDUE','C'      ,2           ,0           ,'Cód.País DUE' ,            ,            ,'Código do país para D.U-E',                          ,                          ,                 ,'ExistCpo("ELO",M->YA_PAISDUE)' ,TODOS_MODULOS,                             ,'ELO'  ,          ,ORDEM+USO    ,          ,            ,           ,'S'        ,'A'           ,'R'         ,            ,            ,                                                  ,             ,             ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
o:TableData("SX3",  {"EEM"       ,"30"      ,"EEM_CHVNFE","C"      ,44          ,0           ,"Chave NFe"    ,"Chave NFe" ,"Chave NFe" ,"Chave da NFe SEFAZ"       ,"Chave da NFe SEFAZ"      ,"Chave da NFe SEFAZ"      , "@!"            ,""                              ,TODOS_AVG    ,""                           ,""     ,"1"       ,TAM+ORDEM+USO,""        ,""          ,""         ,"N"        ,"A"           ,"R"         ,""          ,""          ,""                                                ,""           ,""           ,""          ,""       ,""         ,""         ,""         ,"S"      ,""          ,""         ,"N"        ,"N"         ,"N"        ,         })
//adição dos campos do update UETPRDT9 
o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"       ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"     ,"X3_DESCRIC"           ,"X3_DESCSPA"           ,"X3_DESCENG"             ,"X3_PICTURE","X3_VALID","X3_USADO"     ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"EEC"       , "L7"     , "EEC_INFGER"    , "C"     , 6          , 0          , "Inf. Gerais" , "Inf. Gerais" , "Inf. Gerais"  , "Informações Gerais"  , "Informações Gerais"  , "Informações Gerais"    , ""         , ""       , TODOS_MODULOS , ""         , ""    , 1        , ""            , ""       , ""         , ""        , "N"       , "V"       , "R"        , ""         , ""         , ""      , ""         , ""         , ""         , ""      , ""        , ""        , "5"       , "S"     , ""         , ""        , "N"       , "N"        , "N"       ,""       }) 
o:TableData("SX3"  ,{"EEC"       , "L8"     , "EEC_VMINGE"    , "M"     , 200        , 0          , "Inf. Gerais" , "Desc. Det"   , "Inf. Gerais"  , "Informações Gerais"  , "Informações Gerais"  , "Informações Gerais"    , ""         , ""       , TODOS_MODULOS , ""         , ""    , 1        , ""            , ""       , ""         , ""        , "N"       , "V"       , "V"        , ""         , ""         , ""      , ""         , ""         , ""         , ""      , ""        , ""        , "5"       , "S"     , ""         , ""        , "N"       , "N"        , "N"       ,""       }) 
   
o:TableStruct("SIX"  ,{ 'INDICE' , 'ORDEM' , 'CHAVE'              , 'DESCRICAO' , 'DESCSPA'  , 'DESCENG'  , 'PROPRI' , 'F3' , 'NICKNAME' , 'SHOWPESQ'})
o:TableData(  "SIX"  ,{ 'ELO'    , '1'     , 'ELO_FILIAL+ELO_COD' , 'Código'    , 'Código'   , 'Código'   , 'S'      , ''   , ''         , 'S'})
o:TableData(  "SIX"  ,{ 'ELO'    , '2'     , 'ELO_FILIAL+ELO_DESC', 'Descrição' , 'Descrição', 'Descrição', 'S'      , ''   , ''         , 'S'})

o:TableStruct("SX9",{"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"})
o:TableData(  "SX9",{"ELO"   ,"001"     ,"SYA"    ,"ELO_COD"  ,"YA_PAISDUE","S"        ,"1"        ,"1"         ,""          ,"S"        ,"S"        })
o:TableData(  "SX9",{"SJA"   ,"001"     ,"EEC"    ,"JA_RECALF","EEC_RECALF","S"        ,"1"        ,"1"         ,""          ,"S"        ,"S"        })

o:TableStruct('SXB',{'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI'        ,'XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'})
o:TableData(  'SXB',{'ELO'     ,'1'      ,'01'    ,'DB'       ,'Cod.País ISO 3166',            ,            ,'ELO'      ,            })
o:TableData(  'SXB',{'ELO'     ,'2'      ,'01'    ,'01'       ,'Código'           ,            ,            ,'ELO_COD'  ,            })
o:TableData(  'SXB',{'ELO'     ,'2'      ,'02'    ,'02'       ,'Descrição'        ,            ,            ,'ELO_DESC' ,            })
o:TableData(  'SXB',{'ELO'     ,'4'      ,'01'    ,'01'       ,'Código País'      ,            ,            ,'ELO_COD'  ,            })
o:TableData(  'SXB',{'ELO'     ,'4'      ,'01'    ,'02'       ,'Descrição'        ,            ,            ,'ELO_DESC' ,            })
o:TableData(  'SXB',{'ELO'     ,'4'      ,'02'    ,'01'       ,'Descrição'        ,            ,            ,'ELO_DESC' ,            })
o:TableData(  'SXB',{'ELO'     ,'4'      ,'02'    ,'02'       ,'Código do País'   ,            ,            ,'ELO_COD'  ,            })
o:TableData(  'SXB',{'ELO'     ,'5'      ,'01'    ,'01'       ,                   ,            ,            ,'ELO_COD'  ,            })

o:TableStruct("HELP" ,{"NOME"       ,"PROBLEMA"                                                                                                                                ,"SOLUCAO"})
o:TableData("HELP"   ,{"ELO_FILAL"  ,"Filial do sistema"                                                                                                                       ,""       })
o:TableData("HELP"   ,{"ELO_COD"    ,"Código do País de Origem de um Item Comercial formato ISO 3166"                                                                          ,""       })
o:TableData("HELP"   ,{"ELO_DESC"   ,"Descrição do país conforme o código"                                                                                                     ,""       })
o:TableData("HELP"   ,{"EEC_EMFRRC" ,"Tipo do Despacho Aduaneiro para efeitos da declaraçao única de exportaçao (D.U.E)"                                                       ,""       })
o:TableData("HELP"   ,{"EEC_RECALF" ,"Recinto Alfandegado para efeitos da declaração única de exportação (D.U.E)"                                                              ,""       })
o:TableData("HELP"   ,{"EEC_STTDUE" ,"Status de integração da Declaração Única de Exportação (DU-E)"                                                                           ,""       })
o:TableData("HELP"   ,{"YA_PAISDUE" ,"Código do país para D.U-E em formato ISO 3166"                                                                                           ,""       })
o:TableData("HELP"   ,{"EEM_CHVNFE" ,"Numero da chave de acesso da Nfe"                                                                                                        ,""       })
o:TableData("HELP"   ,{"EEC_INFGER" ,"Informações Gerais do processo"                                                                                                          ,""       })
o:TableData("HELP"   ,{"EEC_VMINGE" ,"Informações Gerais do processo"                                                                                                          ,""       })
Return Nil


*-------------------------*
Static Function CargaELO(o)
*-------------------------*

   o:TableStruct("ELO",{"ELO_COD" ,"ELO_DESC"  },1)
   o:TableData( 'ELO',{ 'AD','ANDORRA'})
   o:TableData( 'ELO',{ 'AE','UNITED ARAB EMIRATES'})
   o:TableData( 'ELO',{ 'AF','AFGHANISTAN'})
   o:TableData( 'ELO',{ 'AG','ANTIGUA AND BARBUDA'})
   o:TableData( 'ELO',{ 'AI','ANGUILLA'})
   o:TableData( 'ELO',{ 'AL','ALBANIA'})
   o:TableData( 'ELO',{ 'AM','ARMENIA'})
   o:TableData( 'ELO',{ 'AN','NETHERLANDS ANTILLES'})
   o:TableData( 'ELO',{ 'AO','ANGOLA'})
   o:TableData( 'ELO',{ 'AQ','ANTARCTICA'})
   o:TableData( 'ELO',{ 'AR','ARGENTINA'})
   o:TableData( 'ELO',{ 'AS','AMERICAN SAMOA'})
   o:TableData( 'ELO',{ 'AT','AUSTRIA'})
   o:TableData( 'ELO',{ 'AU','AUSTRALIA'})
   o:TableData( 'ELO',{ 'AW','ARUBA'})
   o:TableData( 'ELO',{ 'AZ','AZERBAIJAN'})
   o:TableData( 'ELO',{ 'BA','BOSNIA AND HERZEGOVINA'})
   o:TableData( 'ELO',{ 'BB','BARBADOS'})
   o:TableData( 'ELO',{ 'BD','BANGLADESH'})
   o:TableData( 'ELO',{ 'BE','BELGIUM'})
   o:TableData( 'ELO',{ 'BF','BURKINA FASO'})
   o:TableData( 'ELO',{ 'BG','BULGARIA'})
   o:TableData( 'ELO',{ 'BH','BAHRAIN'})
   o:TableData( 'ELO',{ 'BI','BURUNDI'})
   o:TableData( 'ELO',{ 'BJ','BENIN'})
   o:TableData( 'ELO',{ 'BM','BERMUDA'})
   o:TableData( 'ELO',{ 'BN','BRUNEI DARUSSALAM'})
   o:TableData( 'ELO',{ 'BO','BOLIVIA'})
   o:TableData( 'ELO',{ 'BR','BRAZIL'})
   o:TableData( 'ELO',{ 'BS','BAHAMAS'})
   o:TableData( 'ELO',{ 'BT','BHUTAN'})
   o:TableData( 'ELO',{ 'BW','BOTSWANA'})
   o:TableData( 'ELO',{ 'BY','BELARUS'})
   o:TableData( 'ELO',{ 'BZ','BELIZE'})
   o:TableData( 'ELO',{ 'CA','CANADA'})
   o:TableData( 'ELO',{ 'CC','COCOS {KEELING) ISLANDS'})
   o:TableData( 'ELO',{ 'CD','CONGO, THE DEMOCRATIC REPUBLIC OF THE'})
   o:TableData( 'ELO',{ 'CF','CENTRAL AFRICAN REPUBLIC'})
   o:TableData( 'ELO',{ 'CG','CONGO'})
   o:TableData( 'ELO',{ 'CH','SWITZERLAND'})
   o:TableData( 'ELO',{ 'CI',"CÈTE D'IVOIRE"})
   o:TableData( 'ELO',{ 'CK','COOK ISLANDS'})
   o:TableData( 'ELO',{ 'CL','CHILE'})
   o:TableData( 'ELO',{ 'CM','CAMEROON'})
   o:TableData( 'ELO',{ 'CN','CHINA'})
   o:TableData( 'ELO',{ 'CO','COLOMBIA'})
   o:TableData( 'ELO',{ 'CR','COSTA RICA'})
   o:TableData( 'ELO',{ 'CS','SERBIA AND MONTENEGRO'})
   o:TableData( 'ELO',{ 'CU','CUBA'})
   o:TableData( 'ELO',{ 'CV','CAPE VERDE'})
   o:TableData( 'ELO',{ 'CX','CHRISTMAS ISLAND'})
   o:TableData( 'ELO',{ 'CY','CYPRUS'})
   o:TableData( 'ELO',{ 'CZ','CZECH REPUBLIC'})
   o:TableData( 'ELO',{ 'DE','GERMANY'})
   o:TableData( 'ELO',{ 'DJ','DJIBOUTI'})
   o:TableData( 'ELO',{ 'DK','DENMARK'})
   o:TableData( 'ELO',{ 'DM','DOMINICA'})
   o:TableData( 'ELO',{ 'DO','DOMINICAN REPUBLIC'})
   o:TableData( 'ELO',{ 'DZ','ALGERIA'})
   o:TableData( 'ELO',{ 'EC','ECUADOR'})
   o:TableData( 'ELO',{ 'EE','ESTONIA'})
   o:TableData( 'ELO',{ 'EG','EGYPT'})
   o:TableData( 'ELO',{ 'EH','WESTERN SAHARA'})
   o:TableData( 'ELO',{ 'ER','ERITREA'})
   o:TableData( 'ELO',{ 'ES','SPAIN'})
   o:TableData( 'ELO',{ 'ET','ETHIOPIA'})
   o:TableData( 'ELO',{ 'FI','FINLAND'})
   o:TableData( 'ELO',{ 'FJ','FIJI'})
   o:TableData( 'ELO',{ 'FK','FALKLAND ISLANDS {MALVINAS)'})
   o:TableData( 'ELO',{ 'FM','MICRONESIA, FEDERATED STATES OF'})
   o:TableData( 'ELO',{ 'FO','FAROE ISLANDS'})
   o:TableData( 'ELO',{ 'FR','FRANCE'})
   o:TableData( 'ELO',{ 'GA','GABON'})
   o:TableData( 'ELO',{ 'GB','UNITED KINGDOM'})
   o:TableData( 'ELO',{ 'GD','GRENADA'})
   o:TableData( 'ELO',{ 'GE','GEORGIA'})
   o:TableData( 'ELO',{ 'GF','FRENCH GUIANA'})
   o:TableData( 'ELO',{ 'GG','GUERNSEY'})
   o:TableData( 'ELO',{ 'GH','GHANA'})
   o:TableData( 'ELO',{ 'GI','GIBRALTAR'})
   o:TableData( 'ELO',{ 'GL','GREENLAND'})
   o:TableData( 'ELO',{ 'GM','GAMBIA'})
   o:TableData( 'ELO',{ 'GN','GUINEA'})
   o:TableData( 'ELO',{ 'GP','GUADELOUPE'})
   o:TableData( 'ELO',{ 'GQ','EQUATORIAL GUINEA'})
   o:TableData( 'ELO',{ 'GR','GREECE'})
   o:TableData( 'ELO',{ 'GS','SOUTH GEORGIA AND THE SOUTH SANDWICH ISLANDS'})
   o:TableData( 'ELO',{ 'GT','GUATEMALA'})
   o:TableData( 'ELO',{ 'GU','GUAM'})
   o:TableData( 'ELO',{ 'GW','GUINEA-BISSAU'})
   o:TableData( 'ELO',{ 'GY','GUYANA'})
   o:TableData( 'ELO',{ 'HK','HONG KONG'})
   o:TableData( 'ELO',{ 'HM','HEARD ISLAND AND MCDONALD ISLANDS'})
   o:TableData( 'ELO',{ 'HN','HONDURAS'})
   o:TableData( 'ELO',{ 'HR','CROATIA'})
   o:TableData( 'ELO',{ 'HT','HAITI'})
   o:TableData( 'ELO',{ 'HU','HUNGARY'})
   o:TableData( 'ELO',{ 'ID','INDONESIA'})
   o:TableData( 'ELO',{ 'IE','IRELAND'})
   o:TableData( 'ELO',{ 'IL','ISRAEL'})
   o:TableData( 'ELO',{ 'IM','ISLE OF MAN'})
   o:TableData( 'ELO',{ 'IN','INDIA'})
   o:TableData( 'ELO',{ 'IO','BRITISH INDIAN OCEAN TERRITORY'})
   o:TableData( 'ELO',{ 'IQ','IRAQ'})
   o:TableData( 'ELO',{ 'IR','IRAN, ISLAMIC REPUBLIC OF'})
   o:TableData( 'ELO',{ 'IS','ICELAND'})
   o:TableData( 'ELO',{ 'IT','ITALY'})
   o:TableData( 'ELO',{ 'JE','JERSEY'})
   o:TableData( 'ELO',{ 'JM','JAMAICA'})
   o:TableData( 'ELO',{ 'JO','JORDAN'})
   o:TableData( 'ELO',{ 'JP','JAPAN'})
   o:TableData( 'ELO',{ 'KE','KENYA'})
   o:TableData( 'ELO',{ 'KG','KYRGYZSTAN'})
   o:TableData( 'ELO',{ 'KH','CAMBODIA'})
   o:TableData( 'ELO',{ 'KI','KIRIBATI'})
   o:TableData( 'ELO',{ 'KM','COMOROS'})
   o:TableData( 'ELO',{ 'KN','SAINT KITTS AND NEVIS'})
   o:TableData( 'ELO',{ 'KP',"KOREA, DEMOCRATIC PEOPLE'S REPUBLIC OF"})
   o:TableData( 'ELO',{ 'KR','KOREA, REPUBLIC OF'})
   o:TableData( 'ELO',{ 'KW','KUWAIT'})
   o:TableData( 'ELO',{ 'KY','CAYMAN ISLANDS'})
   o:TableData( 'ELO',{ 'KZ','KAZAKHSTAN'})
   o:TableData( 'ELO',{ 'LA',"LAO PEOPLE'S DEMOCRATIC REPUBLIC"})
   o:TableData( 'ELO',{ 'LB','LEBANON'})
   o:TableData( 'ELO',{ 'LC','SAINT LUCIA'})
   o:TableData( 'ELO',{ 'LI','LIECHTENSTEIN'})
   o:TableData( 'ELO',{ 'LK','SRI LANKA'})
   o:TableData( 'ELO',{ 'LR','LIBERIA'})
   o:TableData( 'ELO',{ 'LS','LESOTHO'})
   o:TableData( 'ELO',{ 'LT','LITHUANIA'})
   o:TableData( 'ELO',{ 'LU','LUXEMBOURG'})
   o:TableData( 'ELO',{ 'LV','LATVIA'})
   o:TableData( 'ELO',{ 'LY','LIBYAN ARAB JAMAHIRIYA'})
   o:TableData( 'ELO',{ 'MA','MOROCCO'})
   o:TableData( 'ELO',{ 'MC','MONACO'})
   o:TableData( 'ELO',{ 'MD','MOLDOVA, REPUBLIC OF'})
   o:TableData( 'ELO',{ 'ME','MONTENEGRO'})
   o:TableData( 'ELO',{ 'MG','MADAGASCAR'})
   o:TableData( 'ELO',{ 'MH','MARSHALL ISLANDS'})
   o:TableData( 'ELO',{ 'MK','MACEDONIA, THE FORMER YUGOSLAV REPUBLIC OF'})
   o:TableData( 'ELO',{ 'ML','MALI'})
   o:TableData( 'ELO',{ 'MM','MYANMAR'})
   o:TableData( 'ELO',{ 'MN','MONGOLIA'})
   o:TableData( 'ELO',{ 'MO','MACAO'})
   o:TableData( 'ELO',{ 'MP','NORTHERN MARIANA ISLANDS'})
   o:TableData( 'ELO',{ 'MQ','MARTINIQUE'})
   o:TableData( 'ELO',{ 'MR','MAURITANIA'})
   o:TableData( 'ELO',{ 'MS','MONTSERRAT'})
   o:TableData( 'ELO',{ 'MT','MALTA'})
   o:TableData( 'ELO',{ 'MU','MAURITIUS'})
   o:TableData( 'ELO',{ 'MV','MALDIVES'})
   o:TableData( 'ELO',{ 'MW','MALAWI'})
   o:TableData( 'ELO',{ 'MX','MEXICO'})
   o:TableData( 'ELO',{ 'MY','MALAYSIA'})
   o:TableData( 'ELO',{ 'MZ','MOZAMBIQUE'})
   o:TableData( 'ELO',{ 'NA','NAMIBIA'})
   o:TableData( 'ELO',{ 'NC','NEW CALEDONIA'})
   o:TableData( 'ELO',{ 'NE','NIGER'})
   o:TableData( 'ELO',{ 'NF','NORFOLK ISLAND'})
   o:TableData( 'ELO',{ 'NG','NIGERIA'})
   o:TableData( 'ELO',{ 'NI','NICARAGUA'})
   o:TableData( 'ELO',{ 'NL','NETHERLANDS'})
   o:TableData( 'ELO',{ 'NO','NORWAY'})
   o:TableData( 'ELO',{ 'NP','NEPAL'})
   o:TableData( 'ELO',{ 'NR','NAURU'})
   o:TableData( 'ELO',{ 'NU','NIUE'})
   o:TableData( 'ELO',{ 'NZ','NEW ZEALAND'})
   o:TableData( 'ELO',{ 'OM','OMAN'})
   o:TableData( 'ELO',{ 'PA','PANAMA'})
   o:TableData( 'ELO',{ 'PE','PERU'})
   o:TableData( 'ELO',{ 'PF','FRENCH POLYNESIA'})
   o:TableData( 'ELO',{ 'PG','PAPUA NEW GUINEA'})
   o:TableData( 'ELO',{ 'PH','PHILIPPINES'})
   o:TableData( 'ELO',{ 'PK','PAKISTAN'})
   o:TableData( 'ELO',{ 'PL','POLAND'})
   o:TableData( 'ELO',{ 'PM','SAINT PIERRE AND MIQUELON'})
   o:TableData( 'ELO',{ 'PN','PITCAIRN'})
   o:TableData( 'ELO',{ 'PR','PUERTO RICO'})
   o:TableData( 'ELO',{ 'PT','PORTUGAL'})
   o:TableData( 'ELO',{ 'PW','PALAU'})
   o:TableData( 'ELO',{ 'PY','PARAGUAY'})
   o:TableData( 'ELO',{ 'QA','QATAR'})
   o:TableData( 'ELO',{ 'RE','R UNION'})
   o:TableData( 'ELO',{ 'RO','ROMANIA'})
   o:TableData( 'ELO',{ 'RS','SERBIA'})
   o:TableData( 'ELO',{ 'RU','RUSSIAN FEDERATION'})
   o:TableData( 'ELO',{ 'RW','RWANDA'})
   o:TableData( 'ELO',{ 'SA','SAUDI ARABIA'})
   o:TableData( 'ELO',{ 'SB','SOLOMON ISLANDS'})
   o:TableData( 'ELO',{ 'SC','SEYCHELLES'})
   o:TableData( 'ELO',{ 'SD','SUDAN'})
   o:TableData( 'ELO',{ 'SE','SWEDEN'})
   o:TableData( 'ELO',{ 'SG','SINGAPORE'})
   o:TableData( 'ELO',{ 'SH','SAINT HELENA'})
   o:TableData( 'ELO',{ 'SI','SLOVENIA'})
   o:TableData( 'ELO',{ 'SJ','SVALBARD AND JAN MAYEN'})
   o:TableData( 'ELO',{ 'SK','SLOVAKIA'})
   o:TableData( 'ELO',{ 'SL','SIERRA LEONE'})
   o:TableData( 'ELO',{ 'SM','SAN MARINO'})
   o:TableData( 'ELO',{ 'SN','SENEGAL'})
   o:TableData( 'ELO',{ 'SO','SOMALIA'})
   o:TableData( 'ELO',{ 'SR','SURINAME'})
   o:TableData( 'ELO',{ 'ST','SAO TOME AND PRINCIPE'})
   o:TableData( 'ELO',{ 'SV','EL SALVADOR'})
   o:TableData( 'ELO',{ 'SY','SYRIAN ARAB REPUBLIC'})
   o:TableData( 'ELO',{ 'SZ','SWAZILAND'})
   o:TableData( 'ELO',{ 'TC','TURKS AND CAICOS ISLANDS'})
   o:TableData( 'ELO',{ 'TD','CHAD'})
   o:TableData( 'ELO',{ 'TG','TOGO'})
   o:TableData( 'ELO',{ 'TH','THAILAND'})
   o:TableData( 'ELO',{ 'TJ','TAJIKISTAN'})
   o:TableData( 'ELO',{ 'TK','TOKELAU'})
   o:TableData( 'ELO',{ 'TL','TIMOR-LESTE'})
   o:TableData( 'ELO',{ 'TM','TURKMENISTAN'})
   o:TableData( 'ELO',{ 'TN','TUNISIA'})
   o:TableData( 'ELO',{ 'TO','TONGA'})
   o:TableData( 'ELO',{ 'TR','TURKEY'})
   o:TableData( 'ELO',{ 'TT','TRINIDAD AND TOBAGO'})
   o:TableData( 'ELO',{ 'TV','TUVALU'})
   o:TableData( 'ELO',{ 'TW','TAIWAN, PROVINCE OF CHINA'})
   o:TableData( 'ELO',{ 'TZ','TANZANIA, UNITED REPUBLIC OF'})
   o:TableData( 'ELO',{ 'UA','UKRAINE'})
   o:TableData( 'ELO',{ 'UG','UGANDA'})
   o:TableData( 'ELO',{ 'UM','UNITED STATES MINOR OUTLYING ISLANDS'})
   o:TableData( 'ELO',{ 'US','UNITED STATES'})
   o:TableData( 'ELO',{ 'UY','URUGUAY'})
   o:TableData( 'ELO',{ 'UZ','UZBEKISTAN'})
   o:TableData( 'ELO',{ 'VA','HOLY SEE {VATICAN CITY STATE)'})
   o:TableData( 'ELO',{ 'VC','SAINT VINCENT AND THE GRENADINES'})
   o:TableData( 'ELO',{ 'VE','VENEZUELA'})
   o:TableData( 'ELO',{ 'VG','VIRGIN ISLANDS, BRITISH'})
   o:TableData( 'ELO',{ 'VI','VIRGIN ISLANDS, US'})
   o:TableData( 'ELO',{ 'VN','VIET NAM'})
   o:TableData( 'ELO',{ 'VU','VANUATU'})
   o:TableData( 'ELO',{ 'WF','WALLIS AND FUTUNA'})
   o:TableData( 'ELO',{ 'WS','SAMOA'})
   o:TableData( 'ELO',{ 'XZ','INSTALLATIONS IN INTERNATIONAL WATERS'})
   o:TableData( 'ELO',{ 'YE','YEMEN'})
   o:TableData( 'ELO',{ 'YT','MAYOTTE'})
   o:TableData( 'ELO',{ 'ZA','SOUTH AFRICA'})
   o:TableData( 'ELO',{ 'ZM','ZAMBIA'})
   o:TableData( 'ELO',{ 'ZW','ZIMBABWE'})
   o:TableData( 'ELO',{ 'TF','FRENCH SOUTHERN TERRITORIES'})

Return Nil

/*
Função     : AtuStatusDUE()
Objetivo   : Atualização do Status da DUE por filiais do sistema
Retorno    : 
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Static Function AtuStatusDUE()
Local aSM0:= {}
Local nCont, cOldFilial

Begin Sequence

   If !AvFlags("DU-E")
      Break
   EndIf
   
   cOldFilial:= cFilAnt
   aSM0:= FWLoadSM0()
   
   For nCont:= 1 To Len(aSM0)
      If aSm0[nCont][1] == cEmpAnt
         cFilAnt:= aSm0[nCont][2]
         AtuStFilial(cFilAnt)
      EndIf
   Next

   cFilAnt:= cOldFilial
End Sequence
Return

/*
Função     : AtuStFilial()
Objetivo   : Query para atualização, por filial
Retorno    : 
Autor      : WFS - Wilsimar Fabrício da Silva
Data       : 26/05/2017
*/
Static Function AtuStFilial(cFil)
Local cQuery

   cQuery:= "Select R_E_C_N_O_ RECNO From " + RetSqlName("EEC") + " Where EEC_FILIAL = '" + cFil + "' And EEC_STTDUE = ''"
   If TcSrvType() <> "AS/400"
      cQuery += " And D_E_L_E_T_ <> '*'"
   EndIf

   cQuery:= ChangeQuery(cQuery)
   TcQuery cQuery Alias "TMPDUE" New

   TMPDUE->(DBGoTop())
   
   While TMPDUE->(!Eof())
      EEC->(DBGoTo(TMPDUE->(RECNO)))
   
      EEC->(RecLock("EEC", .F.))
      EEC->EEC_STTDUE:= DU400Status()
      EEC->(MsUnlock())
   
      TMPDUE->(DBSkip())      
   EndDo

   TMPDUE->(DBCloseArea())
Return