/*
Funcao      : UITGTX49
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 02/03/2013 - 08:50
*/
*----------------------*
User Function UITGTX49(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGTX49(o)}} }
   oUpd:cTitulo     := "Criação do campo WP_FOB_TOT e ajuste da chave única da tabela EIG"
   oUpd:cDescricao  := "Criação do campo WP_FOB_TOT que exibirá o total do processo na fase de LI para que o usuário não precise acessar outras rotinas para visualizar tal informação. Ajustado a chave única da tabela EIG - Processos Vinculados para que o sistema permita a inclusão de vários processos na rotina de Desembaraco."

   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGTX49(o)
*-------------------------*
  
   o:TableStruct("SX2",{"X2_CHAVE","X2_UNICO"                                 },1)
   o:TableData("SX2"  ,{"EIG"     ,"EIG_FILIAL+EIG_HAWB+EIG_CODIGO+EIG_NUMERO"})
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE"            ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWP"       ,"46"      ,"WP_FOB_TOT","N"      ,15          ,4           ,"FOB"      ,"FOB"      ,"FOB"      ,"FOB"       ,"FOB"       ,"FOB"       ,"@E 999,999,999,999.99" ,""        ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC    ,""        ,""          ,""         ,"S"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
  
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"         ,"SOLUCAO"})
   o:TableData("HELP"   ,{"WP_FOB_TOT","Total FOB"        ,""       })
   
Return NIL