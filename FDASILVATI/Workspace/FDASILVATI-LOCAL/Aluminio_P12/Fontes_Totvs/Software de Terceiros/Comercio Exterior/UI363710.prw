/*
Funcao      : UI363710
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização do 'X3_GRPSXG"
Autor       : Tamires Daglio Ferreira
Data/Hora   : 14/04/2010 
Revisao     : 
Obs.        : 
*/

*--------------------------*
User Function UI363710(o)
*--------------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI363710(o)}} }
   oUpd:cTitulo    := "Alteração no Grupo de Campos X3_GRPSXG"
   oUpd:cDescricao := "Este Update implementa uma melhoria no campo X3_GRPSXG do dicionário de dados SX3 possibilitando que os campos W6_ BCOPGTO (Banco) e W6_AGENCIA (Agência) , WB_ BANCO (Banco) e WB_ AGENCIA (Agência), EEQ_BANC (Código do Banco) e EEQ_AGEN (Agência do Banco), W2_BANCO (Banco) e W2_AGENCIA (Agência) sejam inclusos em um grupo de campos."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*----------------------------*
Static Function UI363710(o)
*----------------------------*

   //            "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"    ,"X3_TIPO" ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"SW2"         ,           ,"W2_BANCO"    ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"007"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SW2"         ,           ,"W2_AGENCIA"  ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"008"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SW6"         ,           ,"W6_BCOPGTO"  ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"007-"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SW6"         ,           ,"W6_AGEPGTO"  ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"008"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SWB"         ,           ,"WB_BANCO"    ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"007"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SWB"         ,           ,"WB_AGENCIA"  ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"008"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SWB"         ,           ,"WB_BCO_REC"  ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"007"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SWB"         ,           ,"WB_AGENREC"  ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"008"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EEQ"         ,           ,"EEQ_BANC"    ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"007"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EEQ"         ,           ,"EEQ_AGEN"    ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"008"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EEQ"         ,           ,"EEQ_BCOCR"   ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"007"         ,            ,           ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"EEQ"         ,           ,"EEQ_AGCR"    ,          ,            ,            ,           ,           ,           ,            ,            ,            ,            ,          ,          ,            ,       ,          ,           ,          ,            ,           ,            ,            ,            ,             ,            ,          ,             ,             ,             ,          ,            ,"008"         ,            ,           ,            ,           ,           ,            ,           ,         })
   
Return NIL