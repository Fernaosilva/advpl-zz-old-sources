#INCLUDE "Average.ch"
/*
Funcao      : UDINTEDC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão de campos e helps para Impostos na rotina de Manutenção de DI's
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 24/08/2011
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UDINTEDC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd             := AVUpdate01():New()
   oUpd:aChamados   := {{EDC,{|o|UDINTEDC(o)}},{EDC,{|o|U_UDINTEGR(o)}} }
   oUpd:cTitulo     := "Reajuste Integração Drawback"
   oUpd:cDescricao  := "Inclusão de campos para Impostos na rotina de Manutenção de DI's"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UDINTEDC(o)
*-------------------------*
o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"   ,"X3_USADO" },2)
o:TableData("SX3"  ,{"SB1"       ,"B1_PESBRU"  ,TODOS_AVG  }  ) 

o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"    ,"X3_DESCRIC"  ,"X3_DESCSPA"  ,"X3_DESCENG"  ,"X3_PICTURE"              ,"X3_VALID"    ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
o:TableData("SX3"  ,{"ED8"       ,"57"      ,"ED8_VLII"   ,"N"      ,15          ,2           ,"I.I. R$"     ,"I.I. R$"     ,"I.I. R$"      ,"Valor II"    ,"Valor II"    ,"Valor II"    , "@E 999,999,999,999.99"  ,"Positivo()"  ,TODOS_AVG ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
o:TableData("SX3"  ,{"ED8"       ,"58"      ,"ED8_VLIPI"  ,"N"      ,15          ,2           ,"I.P.I. R$"   ,"I.P.I. R$"   ,"I.P.I. R$"    ,"Valor IPI"   ,"Valor IPI"   ,"Valor IPI"   , "@E 999,999,999,999.99"  ,"Positivo()"  ,TODOS_AVG ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
o:TableData("SX3"  ,{"ED8"       ,"59"      ,"ED8_VLICMS" ,"N"      ,15          ,2           ,"I.C.M.S. R$" ,"I.C.M.S. R$" ,"I.C.M.S. R$"  ,"Valor ICMS"  ,"Valor ICMS"  ,"Valor ICMS"  , "@E 999,999,999,999.99"  ,"Positivo()"  ,TODOS_AVG ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
o:TableData("SX3"  ,{"ED8"       ,"60"      ,"ED8_VLRPIS" ,"N"      ,15          ,2           ,"Valor PIS"   ,"Valor PIS"   ,"Valor PIS"    ,"Valor PIS"   ,"Valor PIS"   ,"Valor PIS"   , "@E 999,999,999,999.99"  ,"Positivo()"  ,TODOS_AVG ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
o:TableData("SX3"  ,{"ED8"       ,"61"      ,"ED8_VLRCOF" ,"N"      ,15          ,2           ,"Valor COFINS","Valor COFINS","Valor COFINS" ,"Valor COFINS","Valor COFINS","Valor COFINS", "@E 999,999,999,999.99"  ,"Positivo()"  ,TODOS_AVG ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"3"        ,""       ,""          ,""         ,""         ,""          ,""         ,""       })

Aadd(o:aHelpProb,{"ED8_VLII"  ,{"Valor I.I."   }}) 
Aadd(o:aHelpProb,{"ED8_VLIPI" ,{"Valor IPI"    }})
Aadd(o:aHelpProb,{"ED8_VLICMS",{"Valor ICMS"   }})
Aadd(o:aHelpProb,{"ED8_VLRPIS",{"Valor PIS"    }})
Aadd(o:aHelpProb,{"ED8_VLRCOF",{"Valor COFINS" }})

Return Nil       