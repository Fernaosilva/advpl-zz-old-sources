/*
Funcao      : UETQWVIO
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Nilson César
Data/Hora   : 21/07/2015 - 08:30 hrs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UETQWVIO(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETQWVIO(o)}} }
   oUpd:cTitulo    := "Campos de acréscimo, decréscimo, desconto, multa e juros na manutençao de câmbio de Exportação"
   oUpd:cDescricao := "Disponibilização dos campos de acréscimo e decréscimo, para integração do câmbio de exportação (SIGAEEC) com o contas a receber (SIGAFIN) e campos de desconto, multas e juros, para integração da liquidação do câmbio de exportação (SIGAEEC) com a baixa do título, tanto a pagar quanto a receber (SIGAFIN)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETQWVIO(o)
*-------------------------*

 
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG"  ,"X3_DESCRIC" ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE"           ,"X3_VALID"                                 ,"X3_USADO" ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"       ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"              ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EEQ"       ,"A2"      ,"EEQ_ACRESC","N"      ,15          ,2           ,"Acrescimo" ,"Acrescimo" ,"Acrescimo"  ,"Acrescimo"  ,"Acrescimo"  ,"Acrescimo"  ,"@E 999,999,999,999.99",'POSITIVO() .AND. AF200VALID("EEQ_ACRESC")',TODOS_AVG  ,""          ,""     ,0         ,TAM+DEC+ORDEM+USO ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"AF200W('EEQ_ACRESC')" ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EEQ"       ,"A3"      ,"EEQ_DECRES","N"      ,15          ,2           ,"Decrescimo","Decrescimo","Decrescimo" ,"Decrescimo" ,"Decrescimo" ,"Decrescimo" ,"@E 999,999,999,999.99",'POSITIVO() .AND. AF200VALID("EEQ_DECRES")',TODOS_AVG  ,""          ,""     ,0         ,TAM+DEC+ORDEM+USO ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"AF200W('EEQ_DECRES')" ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EEQ"       ,"A4"      ,"EEQ_MULTA" ,"N"      ,15          ,2           ,"Multa"     ,"Multa"     ,"Multa"      ,"Multa"      ,"Multa"      ,"Multa"      ,"@E 999,999,999,999.99",'POSITIVO() .AND. AF200VALID("EEQ_MULTA")' ,TODOS_AVG  ,""          ,""     ,0         ,TAM+DEC+ORDEM+USO ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"AF200W('EEQ_MULTA')"  ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EEQ"       ,"A5"      ,"EEQ_JUROS" ,"N"      ,15          ,2           ,"Juros"     ,"Juros"     ,"Juros"      ,"Juros"      ,"Juros"      ,"Juros"      ,"@E 999,999,999,999.99",'POSITIVO() .AND. AF200VALID("EEQ_JUROS")' ,TODOS_AVG  ,""          ,""     ,0         ,TAM+DEC+ORDEM+USO ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"AF200W('EEQ_JUROS')"  ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                                                     ,"SOLUCAO"})
   o:TableData(  "HELP" ,{"EEQ_ACRESC",'Valor do acréscimo, na moeda do processo, a ser somado ao valor do fechamento de câmbio.'     +; 
                                       'Quando integrado ao financeiro do Protheus e se tratar de câmbio efetivo, esta informação'    +;
                                       'será enviada para o campo "Acréscimo" no contas a receber '                                  ,        ""}) //614577
                                       
   o:TableData(  "HELP" ,{"EEQ_DECRES",'Valor do decréscimo, na moeda do processo, a ser subtraído do valor do fechamento de câmbio. '+;
                                       'Em caso de câmbio de adiantamento, o valor informado apenas registrará o valor já abatido do '+; 
                                       'total informado.Quando integrado ao financeiro do Protheus, esta informação será enviada '    +;
                                       'para o campo "Desconto Ctr" no contas a receber quando se tratar de adiantamento. Quando '    +;
                                       'se tratar de câmbio efetivo, a correspondência será feita com o campo "Decréscimo".'          ,""       }) //614583
                                       
   o:TableData(  "HELP" ,{"EEQ_MULTA" ,'Valor da multa, na moeda do processo, a ser subtraído do valor do fechamento de câmbio.'+;
                                       'Quando integrado ao financeiro do Protheus, esta informação será enviada como multa '   +;
                                       'agregada ao valor de fechamento de câmbio para baixa do título no financeiro.'                ,""       }) //614591
                                       
   o:TableData(  "HELP" ,{"EEQ_JUROS" ,'Valor do juros, na moeda do processo, a ser subtraído do valor do fechamento de câmbio. '     +;
   	                                    'Quando integrado ao financeiro do Protheus, esta informação será enviada como acréscimos '    +;
   	                                    'agregados ao valor de fechamento de câmbio para baixa do título no financeiro.'        	    ,""       }) //614593
   
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                 ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                         ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                   ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData(  "SX6",{"  "       ,"MV_EEC0046" ,"L"      ,"Ativa a exibiçao e controle dos campos de " ,            ,""          ,"acréscimos, decréscimos, multa, juros e desconto ",""          ,""          ,"no controle de câmbio de exportação"        ,""          ,""          ,".F."       ,".F."       ,".F."       ,".T."      ,".T."    })
  

/*
   o:TableStruct("SX3",{"X3_CAMPO"})
   o:DelTableData("SX3",{"EEQ_ACRESC"})
   o:DelTableData("SX3",{"EYG_DECRES"})
   o:DelTableData("SX3",{"EYG_MULTA"})
   o:DelTableData("SX3",{"EYG_JUROS"})
*/  
Return     
//Return cTexto - Pode ser retornado texto para o log do update.