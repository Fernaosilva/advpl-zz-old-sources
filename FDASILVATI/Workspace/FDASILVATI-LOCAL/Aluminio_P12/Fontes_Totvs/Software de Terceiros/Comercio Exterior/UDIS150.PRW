/*
Funcao      : UDIS150
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : Guilherme Fernandes Pilan (GFP) - 27/09/2011
Obs.        : 
*/

*----------------------*
User Function UDIS150(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UDIS150(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo   := "Relatórios de comprovação de insumos"
   oUpd:cDescricao:= "Este Update implementa a melhoria com a finalidade de alterar os dicionários de perguntas(SX1- EDCCI01 ), de consultas padrão (SXB- ED4C) e o Menu(CFGX013) para utilização da rotina de relatórios de comprovação de insumos(EDCFO150)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf
Return .T.                 

*-------------------------*
Static Function UDIS150(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   ////////////////////////
   //Criação dos Pergunte//
   ////////////////////////
   o:TableStruct("SX1",{"X1_GRUPO" ,"X1_ORDEM"  ,"X1_PERGUNT"       ,"X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL" ,"X1_GSC","X1_VALID"       ,"X1_VAR01","X1_DEF01"  ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02"  ,"X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"    ,"X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
   o:TableData("SX1"  ,{"EDCCI01   " ,"01"      ,"Ato Concessório"  ,           ,            ,"MV_CH0"    ,"C"       ,13          ,0           ,            ,"G"     ,                 ,"MV_PAR01",            ,            ,            ,          ,          ,            ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"ED4C"     ,"N"      ,           ,"ED0_AC" ,            ,        })
   o:TableData("SX1"  ,{"EDCCI01   " ,"02"      ,"Tipo Relatório "  ,           ,            ,"MV_CH1"    ,"N"       ,01          ,0           ,            ,"C"     ,                 ,"MV_PAR02","Sintetico" ,            ,            ,          ,          ,"Analitico" ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,           ,"N"      ,           ,         ,            ,        })
   o:TableData("SX1"  ,{"EDCCI01   " ,"03"      ,"Insumos c/ Saldos",           ,            ,"MV_CH2"    ,"N"       ,01          ,0           ,            ,"C"     ,                 ,"MV_PAR03","Nao"       ,            ,            ,          ,          ,"Sim"       ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,           ,"N"      ,           ,         ,            ,        })
   
   
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"       ,"XB_DESCENG"          ,"XB_CONTEM"                         })
   o:TableData("SXB"  ,{"ED4C"     , "1"     ,"01"    ,"DB"       ,"Atos Concessórios"  ,"Atos Concessórios","Atos Concessórios"   ,"ED0"                               })
   o:TableData("SXB"  ,{"ED4C"     , "2"     ,"01"    ,"01"       ,"Atos Concessório"   ,"Atos Concessório" ,"Atos Concessório"    ,"ED0_AC"                            })
   o:TableData("SXB"  ,{"ED4C"     , "4"     ,"01"    ,"01"       ,"Atos Concessório"   ,"Atos Concessório" ,"Atos Concessório"    ,"ED0_AC"                            })
   o:TableData("SXB"  ,{"ED4C"     , "4"     ,"01"    ,"02"       ,"Ped. Drawback"      ,"Ped. Drawback"    ,"Ped. Drawback"       ,"ED0_PD"                            })
   o:TableData("SXB"  ,{"ED4C"     , "5"     ,"01"    ,""         ,""                    ,""                    ,""                ,"ED0_AC"                            })
   o:TableData("SXB"  ,{"ED4C"     , "6"     ,"01"    ,""         ,""                    ,""                    ,""                ,"!Empty(ED0_AC)"})   

        //              MODULO   ,FUNÇÃO    ,CAMINHO                   ,FUNÇÃO SUPERIOR, TITULO PORT.      ,TITULO ESP.        ,TITULO ENG.       ,TIPO,TABELAS            ,ACCESS      ,OWNER
   o:TableData("MENU",{"SIGAEDC","EDCIS151",{"Relatorios","Rel. A.c."},"EDCRU150"      ,{"Comprov. Insumos","Comprov. Insumos","Comprov. Insumos"},"1" ,{"ED0","ED4","EDD"},"xxxxxxxxxx","0"  })
   
Return NIL