/*
Funcao      : UITEGNC2
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 21/05/2012 - 10:50
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITEGNC2(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITEGNC2(o)}} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITEGNC2(o)
*-------------------------*
Local cTexto := ""

   Aadd(o:aHelpProb,{"W3_ALTANU",{"Alterada Anuencia?"}}) 
   
   //Criação de campos na tabela EC6
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"              ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"                                                                     ,"X3_USADO"    ,"X3_RELACAO" ,"X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                    ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"},2)
   o:TableData("SX3"  ,{"SW3"       ,"60"      ,"W3_ALTANU"  ,"C"      ,1           ,0           ,"Alt.Anuencia" ,""         ,""          ,"Alterada Anuencia?"      ,""          ,""          ,"@!"        ,''                                                                             ,TODOS_MODULOS ,             ,""     ,1         ,TAM+DEC+ORDEM  ,""        ,            ,""         ,"N"        ,""         ,"R"         ,""          ,""          ,"1=Não Alterado;2=Alterado"  ,""          ,""          ,""          ,""       ,""         ,""         ,           ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{            ,          ,"W6_TIPODES" ,         ,            ,            ,               ,           ,            ,                          ,            ,            ,            ,'(Vazio() .OR.  ExistCpo(IF(lDISimples,"SJV","SJB"))) .AND. DI500ValTipDes()'  ,              ,             ,       ,1         ,               ,          ,            ,           ,           ,           ,            ,            ,            ,                             ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                   ,"X6_DSCSPA"  ,"X6_DSCENG"  ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_AVG0211" ,"L"      ,"Admissao em Entreposto sem LI",""           ,""           ,""        ,""          ,""          ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,".T."      ,""       })
  

Return cTexto