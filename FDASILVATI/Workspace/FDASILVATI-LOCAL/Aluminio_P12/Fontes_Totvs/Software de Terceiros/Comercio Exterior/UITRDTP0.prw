/*
Funcao      : UITRDTP0
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Nilson César
Data/Hora   : 21/07/2015 - 08:30 hrs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UITRDTP0(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UITRDTP0(o)}} }
   oUpd:cTitulo    := "Geração de Câmbio e Títulos do embarque com base na(s) Invoice(s) Antecipada(s)"
   oUpd:cDescricao := "Atualização do dicionário de dados para que a geração do câmbio e títulos de invoice aconteçam a partir da Invoice Antecipada."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITRDTP0(o)
*-------------------------*
 

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"              ,"X3_DESCSPA"               ,"X3_DESCENG"                ,"X3_PICTURE" ,"X3_VALID"                                    ,"X3_USADO"     ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"    ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW6"       ,          ,"W6_TITINAN","C"      ,1           ,0           ,"Tit.Inv.Ant?" ,"Tit.Inv.Ant?","Tit.Inv.Ant?","Tít.FIN.sob Invoice Ant.","Tít.FIN.sob Invoice Ant." ,"Tít.FIN.sob Invoice Ant."  ,"@!"         ,'Pertence("12") .And. DI_Valid("W6_TITINAN")' ,TODOS_MODULOS  ,"'2'"       ,""     ,0         ,ORDEM+USO   ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,"1=Sim;2=Não",""          ,""          ,""          ,'DI501WHEN("W6_TITINAN")',""         ,""         ,"7"        ,         ,            ,           ,           ,            ,           ,         })
   
//   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                 ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                         ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                   ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
//   o:TableData(  "SX6",{"  "       ,"MV_EIC0060" ,"L"      ,"Ativa a geração de câmbio e títulos no "    ,            ,""          ,"SIGAFIN com base na Invoice Antecipada "          ,""          ,""          ,""                                           ,""          ,""          ,".F."       ,".F."       ,".F."       ,".T."      ,".T."    })

   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                                                     ,"SOLUCAO"})
   o:TableData(  "HELP" ,{"W6_TITINAN",'Este campo define se os títulos financeiros relativos às invoices serão gerados com base '     +; 
                                        'nos valores das invoices antecipadas da fase de Pedido (1=Sim) ou se os valores serão '        +;
                                        'baseados nas invoices do processo de Embarque\Desembaraço (2=Nao). Este campo é utilizado '    +;
                                        'nos casos em que hajam alterações em fatores (peso, quantidade, etc) que alteram os '          +;
                                        'valores da mercadoria para efeitos da Declaração de Importação mas que não deveriam alterar '  +;
                                        'os valores efetivamente a serem pagos ao fornecedor através dos títulos financeiros gerados '  +;
                                        'com base nas invoices do processo.'                                                           ,      ""})   

Return     
