/*
Funcao      : UITHBPNB
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo - FDR
Data/Hora   : 18/04/2013 as 17hs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITHBPNB(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHBPNB(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo := "Ajuste nos campos WD_DA e WD_DA_ORI"
   oUpd:cDescricao := "Criado o campo Origem de DA (WD_DA_ORI) na rotina Manutenção Desembaraço (EICDI502) que irá registrar se a despesa foi gerada da DA(Pedido de Nacionalização).";
                      +"Ajustado o inicializador padrão do campo Despesa DA (WD_DA) para que o sistema apresente o conteúdo que foi gravado nele na rotina Manutenção Desembaraço (EICDI502)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHBPNB(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"          ,"X3_DESCENG"          ,"X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"    ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWD"       ,"43"      ,"WD_DA_ORI" ,"C"      ,1           ,0           ,"Origem da DA","Origem da DA","Origem da DA","Origem da despesa DA","Origem da despesa DA","Origem da despesa DA",""          ,""        ,NAO_USADO ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,"1=Sim;2=Nao",""          ,""          ,""          ,""       ,""         ,""         ,""         ,"N"      ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO" ,"X3_RELACAO"})
   o:TableData("SX3"  ,{"SWD"       ,"WD_DA"    ,"ValFaseDesp()"})  
   
Return