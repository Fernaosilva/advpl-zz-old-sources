#Include 'Protheus.ch'
/*
Funcao      : UETIEUCA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 07/01/2014 - 15:36
*/
*----------------------*
User Function UETIEUCA(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETIEUCA(o)}} }
   oUpd:cTitulo     := "Criação do campo EEC_QTDEMB e do parâmetro MV_EEC0037"
   oUpd:cDescricao  := "Criação do campo 'EEC_QTDEMB' para que o Sistema permita que o usuário informe a quantidade "+;
                         "da embalagem final na rotina de Embarque (EECAE100). Este campo apenas será exibido para manutenção "+;
                         "caso o parâmetro 'MV_EEC0037' estiver habilitado."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETIEUCA(o)
*-------------------------*
   
   /*************/
   /* ALTERAÇÃO */
   /*************/

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"                                                         },2)
   o:TableData("SX3"  ,{"EEC_EMBAFI",'(Vazio().Or.EXISTCPO("EE5")) .AND. AE100CRIT("EEC_EMBAFI")'})

   /***********/
   /* CRIAÇÃO */
   /***********/

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"      ,"X3_DESCRIC"               ,"X3_DESCSPA"              ,"X3_DESCENG"              ,"X3_PICTURE"  ,"X3_VALID"                  ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EEC"        ,"L5"       ,"EEC_QTDEMB","N"       ,7            ,2             ,"Qtd.Embalag"   ,"Qtd.Embalag"   ,"Qtd.Embalag"   ,"Quantidade Embalagem"   ,"Quantidade Embalagem"   ,"Quantidade Embalagem"   ,"@E 9,999.99" ,'AE100CRIT("EEC_QTDEMB")',TODOS_MODULOS ,""           ,""      ,0         ,TAM+DEC      ,""         ,"S"           ,""          ,"N"         ,""          ,""            ,""           ,""            ,""        ,""           ,""            ,""           ,""        ,""          ,""          ,"3"          ,""        ,             ,             ,             ,             ,             ,         })

   o:TableStruct("HELP" ,{"NOME"       ,"PROBLEMA"                                        ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EEC_QTDEMB","Quantidade de embalagem final do processo." ,""       })

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                ,"X6_DSCSPA"                                  ,"X6_DSCENG"                                  ,"X6_DESC1"                         ,"X6_DSCSPA1"                     ,"X6_DSCENG1"                      ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0037" ,"L"      ,"Soma ao peso bruto total do processo o ","Soma ao peso bruto total do processo o ","Soma ao peso bruto total do processo o ","peso bruto da embalagem final","peso bruto da embalagem final","peso bruto da embalagem final",""         ,""            ,""           ,".F."        ,".F."       ,".F."         ,"S"         ,"S"       })

   
Return NIL