#Include 'Protheus.ch'
/*
Funcao      : UITRYGUS
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do grupo de campos de Unidade Requisitante
Autor       : Marcos Roberto Ramos Cavini Filho
Data/Hora   : 09/06/2015 - 15:00
*/
*----------------------*
User Function UITRYGUS(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITRYGUS(o)}} }
   oUpd:cTitulo     := "Criação do grupo de campos de Unidade Requisitante (084)"
   oUpd:cDescricao  := "Este update faz a criação do grupo de campos de Unidade Requisitante '084' e a inclusão de diversos campos no grupo."+;
                       "Desta forma todos os campos relacionados a Unidade Requisitante estarão no mesmo grupo de campos,sendo possível a padronização do tamanho desses campos." 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITRYGUS(o)
*-------------------------*
   
   o:TableStruct("SXG",{"XG_GRUPO", "XG_DESCRI"            , "XG_DESSPA", "XG_DESENG", "XG_SIZEMAX", "XG_SIZEMIN", "XG_SIZE", "XG_PICTURE"})
   o:TableData  ("SXG",{"084"     , "Unidade Requisitante" ,            ,            , "15"        , "5"         , "5"      , "@!"        })
   
   o:TableStruct("SX3" ,{"X3_CAMPO" ,"X3_GRPSXG"},2)
   o:TableData  ("SX3" ,{"Y3_COD"   ,"084"      })
   o:TableData  ("SX3" ,{"EE9_CC"   ,"084"      })
   o:TableData  ("SX3" ,{"EF1_CC"   ,"084"      })
   o:TableData  ("SX3" ,{"EFA_CC"   ,"084"      })
   o:TableData  ("SX3" ,{"EI2_CC"   ,"084"      })
   o:TableData  ("SX3" ,{"EI5_CC"   ,"084"      })
   o:TableData  ("SX3" ,{"EIS_CC"   ,"084"      })
   o:TableData  ("SX3" ,{"EW5_CC"   ,"084"      })
   o:TableData  ("SX3" ,{"W0__CC"   ,"084"      })
   o:TableData  ("SX3" ,{"W1_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"W3_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"W5_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"W7_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"W8_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"WE_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"WG_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"WN_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"WS__CC"   ,"084"      })
   o:TableData  ("SX3" ,{"WU__CC"   ,"084"      })
   o:TableData  ("SX3" ,{"WV_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"YS_CC"    ,"084"      })
   o:TableData  ("SX3" ,{"C1_UNIDREQ","084"     })
   
Return NIL
