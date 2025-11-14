/*
Funcao      : UIADTMP
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação de campo para Percentual da Admissão Temporária
Autor       : Thiago Rinaldi Pinto
Data/Hora   : 21/07/2010 - 17:00hrs
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UIADTMP(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UIADTMP(o)}} }
   oUpd:cTitulo    := "Inclusão do campo EIJ_ALPROP para Tratamento de Admissão Temporária"
   oUpd:cDescricao := "Este Update implementa uma melhoria nas rotinas de Desembaraço (EICDI500) e Nota Fiscal (EICDI154) com a criação do campo Al. Proporcional (EIJ_ALPROP) para tratar os casos de Admissão Temporária no módulo de Importação (SIGAEIC)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UIADTMP(o)
*-------------------------*

    //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   
   //           "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"    ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"    ,"X3_DESCRIC"         ,"X3_DESCSPA"         ,"X3_DESCENG"         ,"X3_PICTURE"        ,"X3_VALID"    ,"X3_USADO"    ,"X3_RELACAO"    ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL"  ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"EIJ"        ,""         ,"EIJ_ALPROP"  ,"N"       ,6            ,2            ,"Aliq. Prop."   ,"Aliq. Prop."   ,"Aliq. Prop."  ,"Aliq. Proporcional" ,"Aliq. Proporcional" ,"Aliq. Proporcional" , "@E 999.99"        ,'Positivo()' ,TODOS_MODULOS ,""               ,""      ,1          ,ORDEM       ,""         ,""           ,""          ,"S"         ,"A"          ,"R"          ,""          ,""          ,""        ,""             ,""            ,""           ,"DI_VAL_EIJ(,,.T.,)"        ,""          ,"3"        ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
  
  
    ///////////////////////////////////
   //Carregamento do Help de Campos //
   ///////////////////////////////////
   //   **Em caso de Help de campo (F1) somente usar o aHelpProb com o Nome do campo**
      Aadd(o:aHelpProb ,{"EIJ_ALPROP",{'Aliq. Proporcional'}})
      Aadd(o:aHelpSol,  {"EIJ_ALPROP",{'Alíquota Proporcional de'      ,; 
                                       'permanência no País'}})
                                     
                                       
      
   Return o:cTexto 
   
