/*
Funcao      : UI082031
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos campos de Centro de Custo do EIC
Autor       : Nilson César C. Filho
Data/Hora   : 21/06/2010 - 17:00hrs
Revisao     : 14/07/2010 - 14:00hrs
Obs.        : 
*/

*----------------------*
User Function UI082031(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI082031(o)}} }
   oUpd:cTitulo    := "Inclusão do campo de centro de custo"
   oUpd:cDescricao := "Este Update implementa a melhoria nas rotinas de Solicitação de Importação (EICSI400) e Purchase Order (EICPO400) com a criação dos campos referente ao Centro de Custo (W1_CTCUSTO) e (W3_CTCUSTO) que serão utilizados em Compras (SIGACOM) que tem como objetivo a gravação do código do centro de custo, originário de Estoques (SIGAEST) na tabela de itens da Nota Fiscal (SD1) que será utilizado para validação do centro de custo na geração do Documento de Entrada no Compras (SIGACOM)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI082031(o)
*-------------------------*

    //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   
   //                   "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"      ,"X3_DESCSPA"      ,"X3_DESCENG"      ,"X3_PICTURE" ,"X3_VALID"        ,"X3_USADO"    ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL"  ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA" 
   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"      ,"X3_DESCSPA"      ,"X3_DESCENG"      ,"X3_PICTURE" ,"X3_VALID"        ,"X3_USADO"    ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL"  ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW1"        ,"30"       ,"W1_CTCUSTO" ,"C"       ,9            ,0            ,"Cent.Custo"   ,"Cent.Custo"   ,"Cent.Custo"  ,"Centro de Custo" ,"Centro de Custo" ,"Centro de Custo" , "@!"        ,'ExistCpo("CTT")' ,TODOS_MODULOS ,""               ,"CTT"   ,0          ,""          ,""         ,""           ,""          ,"S"         ,"A"          ,"R"          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,"004"        ,"1"         ,""         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW3"        ,"56"       ,"W3_CTCUSTO" ,"C"       ,9            ,0            ,"Cent.Custo"   ,"Cent.Custo"   ,"Cent.Custo"  ,"Centro de Custo" ,"Centro de Custo" ,"Centro de Custo" , "@!"        ,'ExistCpo("CTT")' ,TODOS_MODULOS ,""               ,"CTT"   ,0          ,""          ,""         ,""           ,""          ,"S"         ,"A"          ,"R"          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,"004"        ,"1"         ,""         ,            ,           ,           ,            ,           ,         })
  

   ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
      Aadd(o:aHelpProb ,{"W1_CTCUSTO",{'Centro de Custo'}})
      Aadd(o:aHelpSol,  {"W1_CTCUSTO",{'Informe um Centro de Custo referente ao'      ,; 
                                       'cadastro de Centros de Custo da Tabela CTT do',;
                                       'Módulo de Estoques'}})
                                       
      Aadd(o:aHelpProb, {"W3_CTCUSTO",{'Centro de Custo'}})  
      Aadd(o:aHelpSol,  {"W3_CTCUSTO",{'Informe um Centro de Custo referente ao'      ,; 
                                       'cadastro de Centros de Custo da Tabela CTT do',;
                                       'Módulo de Estoques'}})   

   Return o:cTexto 
   
