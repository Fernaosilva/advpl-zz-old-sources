/*
Funcao      : UI102758
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionário para implementar melhoria na integração do despachante, onde incluir os campos EWZ_PO_NUM e EWZ_HAWB e a inclusão do parâmetro MV_AVG0228 que controla o e-mail do remetente por usuário logado ou por parâmetro.
Autor       : Fabio Satoru Yamamoto
Data/Hora   : 24/09/2013
*/
*----------------------*
User Function UI102758(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:cTitulo   := "Ajuste de Envio de e-mail para despachante"
   oUpd:cDescricao:= "Atualização de dicionário para implementar melhoria na integração do despachante, onde incluir os campos EWZ_PO_NUM e EWZ_HAWB e a inclusão do parâmetro MV_AVG0228 que controla o e-mail do remetente por usuário logado ou por parâmetro."
   oUpd:aChamados := { {EIC,{|o|UI102758(o)}} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI102758(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"  ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                ,"X3_DESCSPA"                ,"X3_DESCENG"               ,"X3_PICTURE" ,"X3_VALID","X3_USADO"    ,"X3_RELACAO","X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT" ,"X3_OBRIGAT" ,"X3_VLDUSER" ,"X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN","X3_INIBRW","X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" ,"X3_CONDSQL" ,"X3_CHKSQL" ,"X3_IDXSRV" ,"X3_ORTOGRA" ,"X3_IDXFLD"})
   o:TableData("SX3"  ,{"EWZ"        ,"20"       ,"EWZ_PO_NUM","C"       ,15           ,0            ,"No. P.O."     ,""             ,""             ,"No. P.O."                  ,""                          ,""                         ,""           ,""        ,TODOS_MODULOS ,""          ,""      ,1          ,TAM+DEC         ,""         ,""           ,            ,"S"         ,"A"         ,"R"          ,""           ,""           ,""        ,""           ,""           ,""           ,""       ,""         ,""          ,""          ,"N"       ,             ,            ,            ,             ,           }) 
   o:TableData("SX3"  ,{"EWZ"        ,"21"       ,"EWZ_HAWB"  ,"C"       ,17           ,0            ,"Processo"     ,""             ,""             ,"Processo"                  ,""                          ,""                         ,""           ,""        ,TODOS_MODULOS ,""          ,""      ,1          ,TAM+DEC         ,""         ,""           ,            ,"S"         ,"A"         ,"R"          ,""           ,""           ,""        ,""           ,""           ,""           ,""       ,""         ,""          ,""          ,"N"       ,             ,            ,            ,             ,           })
  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                          ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                        ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_AVG0228" ,"C"      ,"Parâmetro responsável para envio de e-mail pelo si",""         ,""         ,"stema na integração despachante se 1=Envio do e-ma",""          ,""          ,"il por parâmetro, 2=Envio do e-mail por usuário.",""          ,""          ,"2"         ,"2"         ,"2"         ,"S"        ,"N"      }) 

   o:TableStruct('HELP',{'NOME'      ,'PROBLEMA'})
   o:TableData('HELP'  ,{"EWZ_PO_NUM",'Número do pedido de compra (purchase order).'})
   o:TableData('HELP'  ,{"EWZ_HAWB"  ,'Número de controle de embarque adotado pelo departamento de importação.'})   

Return