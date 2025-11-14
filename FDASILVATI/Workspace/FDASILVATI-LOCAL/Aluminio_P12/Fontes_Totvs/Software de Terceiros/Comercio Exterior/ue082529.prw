/*
Funcao      : UE082529
Parametros  : Objeto de update PAI
Retorno     : Saldo Eliminado/Restaurado
Objetivos   : Criação de campo para receber o saldo eliminado 
Autor       : Diogo Felipe dos Santos
Data/Hora   : 27/07/2010
Revisao     : Saimon Vinicius Gava
Obs.        : 
*/

*----------------------*
User Function UE082529(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE082529(o)}} }
   oUpd:cTitulo    := "Inclusão do botão “Elimina/Restaura Saldo” no Adiantamento"
   oUpd:cDescricao := "Este Update implementa a inclusão do botão 'Elimina/ Restaura Saldo' na opção de Adiantamento que se encontra no Cadastro de 'Import./Clientes' (EECAC100) e também na rotina de 'Pedido de Exportação' (EECAP100). Com isso, houve a inclusão do campo 'Saldo Eliminado' (EEQ_SLDELI) que possibilitará a eliminação ou restauração dos resíduos dos adiantamentos criados tanto no Cadastro de 'Import./Clientes' (EECAC100) como no 'Pedido de Exportação' (EECAP100)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UE082529(o)
*-------------------------*

   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO"  ,"X3_DECIMAL" ,"X3_TITULO"        ,"X3_TITSPA"            ,"X3_TITENG"           ,"X3_DESCRIC"                        ,"X3_DESCSPA"                        ,"X3_DESCENG"                       ,"X3_PICTURE"              ,"X3_VALID"  ,"X3_USADO"      ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"       ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
	   Aadd(o:aSX3,{"EEQ"        ,"80"       ,"EEQ_SLDELI" ,"N"       ,15            ,2            ,"Saldo Eliminado"  ,"Balance de Avance"    ,"Balance of Advance"  , "Saldo Eliminado no Adiantamento"  ,"Balance Eliminado por Adelantado"  ,"Balance Eliminated in Advance"    , "@E 999,999,999,999.99"  ,""          ,TODOS_MODULOS   ,""               ,""      ,1          ,TAM+DEC+ORDEM+USO ,""         ,""           ,""          ,"S"         ,""          ,""         ,""            ,""          ,""        ,""             ,""             ,""           ,""        ,""          ,""          ,"1"        ,"N"         ,            ,           ,           ,            ,           ,         })
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
   Return Nil
