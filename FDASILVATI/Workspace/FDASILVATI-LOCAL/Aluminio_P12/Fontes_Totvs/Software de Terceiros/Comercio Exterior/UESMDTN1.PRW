/*
Funcao      : UESMDTN1
Objetivos   : Alterar o Inicializador Browse do campo relacionado à Consignatário
Autor       : Diogo Felipe dos Santos - DFS
Data/Hora   : 14/06/2011 - 12:25
*/

*----------------------*
User Function UESMDTN1(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UESMDTN1(o)}} }
   oUpd:cTitulo   := "Descrição do campo Consignatário no Pedido e Embarque"
   oUpd:cDescricao := "Este Update implementa a correção no sistema, para que, ao escolher um consignatário, o sistema mostre corretamente o campo no Browse do Pedido e do Embarque."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UESMDTN1(o)
*-------------------------*

   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"   ,"X3_TITENG"  ,"X3_DESCRIC"             ,"X3_DESCSPA"                  ,"X3_DESCENG"        ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"                                                               ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"                                                                   ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"EEC"        ,"38"       ,"EEC_CONSDE" ,"C"       ,"30"         ,"0"          ,"Consignee"    ,"Consignat."  ,"Consignee"  ,"Nome do consignatario"  ,"Nombre del consignatario"    ,"Consignee's Name"  ,""           ,""          ,EEC_USADO   ,'POSICIONE("SA1",1,XFILIAL("SA1")+M->EEC_CONSIG+M->EEC_COLOJA,"A1_NOME")'  ,""      ,"1"        ,TAM+ORDEM+USO   ,""         ,""           ,""          ,"S"         ,"V"         ,"V"         ,""           ,""          ,""        ,""             ,""             ,""           ,"lALTERA" ,'POSICIONE("SA1",1,XFILIAL("SA1")+EEC->EEC_CONSIG+EEC->EEC_COLOJA,"A1_NOME")' ,""          ,"1"         ,"N"        ,""          ,""         ,"N"        ,"N"         ,"N"        ,""       })
   
Return NIL


