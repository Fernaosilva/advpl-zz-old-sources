/*
Funcao      : UETQCIUA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Marcos Cavini Filho
Data/Hora   : 30/07/2014
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UETQCIUA(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETQCIUA(o)}} }
   oUpd:cTitulo := "Criação do Campo EEU_POSIC"
   oUpd:cDescricao := "Esse campo foi criado para ser utilizado como indíce na despesa, permitindo assim a inclusão de duas despesas com o mesmo código"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETQCIUA(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC"     ,"X3_DESCSPA"     ,"X3_DESCENG"     ,"X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EEU"       ,"26"      ,"EEU_POSIC" ,"N"      ,4           ,0           ,"Posicao"  ,"Posicao"  ,"Posicao"  ,"Posicao Despesa","Posicao Despesa","Posicao Despesa","@E9999"    ,""        ,""        ,""          ,""     ,0         ,""          ,""        ,""          ,""         ,"N"        ,"A"        ,"R"          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableData("SIX",{"EEU","1","EEU_FILIAL+EEU_PREEMB+EEU_DESPES+EEU_POSIC","Embarque + Despesa + Posicao","Embarque + Gasto + Posicao","Shipment + Expense + Posicao","S","","",""})

   o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_UNICO"                                  })
   o:TableData("SX2"  ,{"EEU"     ,"\DATA\" ,"EEU_FILIAL+EEU_PREEMB+EEU_DESPES+EEU_POSIC"})  
   
Return