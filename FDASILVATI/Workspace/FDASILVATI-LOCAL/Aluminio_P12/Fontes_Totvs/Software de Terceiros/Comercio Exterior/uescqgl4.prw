/*
Funcao      : UESCQGL4
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*------------------------*
User Function UESCQGL4(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UESCQGL4(o)}} }
   oUpd:cTitulo   := "Inclusão do campo Y6_PROMES"
   oUpd:cDescricao:= "Este Update implementa a inclusão do campo Y6_PROMES (SY6) no dicionário de dados SX3, que possibilitará a inclusão de uma condição de pagamento onde o pagamento será em um dia fixo do mês seguinte."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UESCQGL4(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //               "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"     ,"X3_USADO" ,"X3_RELACAO"      ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"    ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"       ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
	   Aadd(o:aSX3,{"SY6"        ,"45"       ,"Y6_PROMES"  ,"C"       ,1            ,0            ,"Próximo Mês?" ,"Próximo Mês?" ,"Próximo Mês?" ,"Próximo Mês?","Próximo Mês?" ,"Próximo Mês?"  , ""      ,'Pertence("12")'   ,EEC        ,'"2"'             ,""      ,0          ,""             ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""           ,""          ,"1=Sim;2=Nao"   ,"1=Si;2=Na"    ,"1=Yes;2=No"   ,""           ,""        ,""          ,""          ,"1"         ,"S"        ,            ,           ,           ,            ,           ,         })

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   Aadd(o:aHelpProb,{"Y6_PROMES",{ 'Indica se o vencimento da Invoice ',;
                                   'será com base no embarque ou no ',;
                                   'primeiro dia do próximo mês' }}) 
   
   //Return cTexto - Pode ser retornado texto para o log do update.
   
Return NIL 