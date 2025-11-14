/*
Funcao      : UISDGAG6
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualizar os dicionários de dados da versão 10 para que os campos de peso possam ser alterados pelo configurador.
Autor       : Tamires Daglio Ferreira
Data/Hora   : 22/05/2011 
Revisao     : 
Obs.        : 
*/

*-----------------------*
User Function UISDGAG6(o)
*-----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UISDGAG6(o)}}}
   oUpd:cTitulo   := "Alteração no X3_RESERV de campos de peso"
   oUpd:cDescricao := "Este Update implementa uma alteração da propriedade X3_RESERV no dicionário de dados SX3 para os campos: 'Peso Liquido'(EI1_PESOL),'Peso Liquido' (EI2_PESOL), 'Peso Liquido' (EI3_PESOL), 'Peso Bruto' (EI4_PESO_B), 'Peso Adição' (EIB_PESO), 'Peso Total' (EIJ_PESOL), 'Peso Liquid' (EIS_PESO), 'Peso Bruto' (W2_PESO_B), 'Peso Liquid' (W5_PESO), 'Peso Total' (W6_PESOL), 'Peso Bruto' (W6_PESO_BR), 'Peso Total' (W6_PESO_TO), 'Peso Tax.Rea' (W6_PESOTOT), 'Peso Tax.Pre' (W6_PESO_TX), 'Peso Liq Uni” (W7_PESO), “Peso Liquido” (WN_PESOL), “Peso Total' (WS_PESO) para que seja possível ao usuário alterar o tamanho e decimal dos campos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UISDGAG6(o)
*-------------------------*
   
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA"  ,"X3_TITENG"   ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"   ,"X3_PICTURE" ,"X3_VALID","X3_USADO"  ,"X3_RELACAO"   ,"X3_F3" ,"X3_NIVEL","X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER" ,"X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"EI1"        ,           ,"EI1_PESOL"    ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        }) 
   
   Aadd(o:aSX3,{"EI2"        ,           ,"EI2_PESOL"    ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   
   Aadd(o:aSX3,{"EI3"        ,           ,"EI3_PESOL"    ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   
   Aadd(o:aSX3,{"EI4"        ,           ,"EI4_PESO_B"   ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   
   Aadd(o:aSX3,{"EIB"        ,           ,"EIB_PESO"     ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   
   Aadd(o:aSX3,{"EIJ"        ,           ,"EIJ_PESOL"    ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   
   Aadd(o:aSX3,{"EIS"        ,           ,"EIS_PESO"     ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        }) 
   
   Aadd(o:aSX3,{"SW2"        ,           ,"W2_PESO_B"    ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })   
   
   Aadd(o:aSX3,{"SW5"        ,           ,"W5_PESO"      ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })   
   
   Aadd(o:aSX3,{"SW6"        ,           ,"W6_PESOL"     ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   Aadd(o:aSX3,{"SW6"        ,           ,"W6_PESO_BR"   ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   Aadd(o:aSX3,{"SW6"        ,           ,"W6_PESO_TX"   ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   Aadd(o:aSX3,{"SW6"        ,           ,"W6_PESOTOT"   ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   Aadd(o:aSX3,{"SW6"        ,           ,"W6_PESO_TO"   ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   
   Aadd(o:aSX3,{"SW7"        ,           ,"W7_PESO"      ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   
   Aadd(o:aSX3,{"SWN"        ,           ,"WN_PESOL"     ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })
   
   Aadd(o:aSX3,{"SWS"        ,           ,"WS_PESO"      ,          ,            ,            ,            ,             ,              ,              ,               ,               ,             ,          ,            ,               ,        ,          ,TAM+DEC         ,           ,             ,            ,            ,            ,            ,            ,             ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,        })

Return NIL