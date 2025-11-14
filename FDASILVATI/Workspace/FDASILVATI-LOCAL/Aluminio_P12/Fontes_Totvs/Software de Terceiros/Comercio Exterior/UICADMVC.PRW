/*
Funcao      : UICADMVC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Clayton Reis Fernandes
Data/Hora   : 08/04/2011 - 15:45                
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UICADMVC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UICADMVC(o)}} }
   oUpd:cTitulo    := "Adaptação de cadastros do SIGAEIC para o padrão MVC"
   oUpd:cDescricao := "Este Update implementa uma melhoria nas de importação através da criação do parâmetro MV_AVG0203 que com objetivo de ganho de performance, padronização de interface e maior aderência aos novos padrões de desenvolvimento MVC - (Model View Controler)"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UICADMVC(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"           ,"X3_DESCRIC"  ,"X3_DESCSPA"   ,"X3_DESCENG"    ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})     //o:TableStruct(cTable,aTableStruct,nIndex)
   o:TableData("SX3"  ,{             ,           ,"EX7_CODBOL" ,          ,             ,             ,               ,               ,                      ,              ,               ,                ,             ,            ,            ,                 ,        ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,          ,               ,               ,             ,"INCLUI"  ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         }) //o:TableData(cTable,aDados)
   o:TableData("SX3"  ,{             ,           ,"WU_AGENTE"  ,          ,             ,             ,               ,               ,                      ,              ,               ,                ,             ,            ,            ,                 ,"AG1"   ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         }) //o:TableData(cTable,aDados)   
   o:TableData("SX3"  ,{             ,           ,"WU_COND_PA" ,          ,             ,             ,               ,               ,                      ,              ,               ,                ,             ,            ,            ,                 ,"Y6C"   ,           ,                ,           ,             ,            ,            ,            ,            ,             ,            ,          ,               ,               ,             ,          ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         }) //o:TableData(cTable,aDados)   
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                                      ,"X6_DSCSPA"   ,"X6_DSCENG"  ,"X6_DESC1"      ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"})     //o:TableStruct(cTable,aTableStruct,nIndex)
   o:TableData("SX6"  ,{"  "       ,"MV_AVG0203" ,"N"       ,"Parametro que habilita se o programa está adaptado"              ,""            ,""           ," ao padrão MVC",""           ,""           ,""          ,""           ,""           ,"1"          ,""           ,""           ,""          ,"N"      ,""        ,""       ,""         ,""         ,""         }) //o:TableData(cTable,aDados)
   
   o:TableStruct("SXB",{"XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                 })     //o:TableStruct(cTable,aTableStruct,nIndex)
   o:TableData("SXB"  ,{ "Y6C"     , "1"      ,"01"     ,"DB"        ,"Condicao de Pagto"   ,"Condicao de Pagto"   ,"Condicao de Pagto"   ,"SY6"                       })
   o:TableData("SXB"  ,{ "Y6C"     , "2"      ,"01"     ,"01"        ,"Codigo"              ,"Codigo"              ,"Codigo"              ,""                          })
   o:TableData("SXB"  ,{ "Y6C"     , "3"      ,"01"     ,"01"        ,"Cadastra Novo"       ,"Cadastra Novo"       ,"Cadastra Novo"       ,"01#EA060MANUT('SY6',0,3)"  })
   o:TableData("SXB"  ,{ "Y6C"     , "4"      ,"01"     ,"01"        ,"Codigo"              ,"Codigo"              ,"Codigo"              ,"Y6_COD"                    })
   o:TableData("SXB"  ,{ "Y6C"     , "4"      ,"01"     ,"02"        ,"Descricao"           ,"Descricao"           ,"Descricao"           ,"MSMM(Y6_DESC_P,30)"        })
   o:TableData("SXB"  ,{ "Y6C"     , "4"      ,"01"     ,"03"        ,"No. Dias"            ,"No. Dias"            ,"No. Dias"            ,"Y6_DIAS_PA"                })
   o:TableData("SXB"  ,{ "Y6C"     , "5"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"SY6->Y6_COD"               })
   

                          //  X9_DOM  ,X9_IDENT    ,X9_CDOM ,X9_EXPDOM       ,X9_EXPCDOM    ,X9_PROPRI     ,"X9_LIGDOM"   ,"X9_LIGCDOM"  ,X9_CONDSQL       ,X9_USEFIL  ,X9_ENABLE    ,X9_VINFIL    ,X9_CHVFOR
    aAdd(o:aDel,{"SX9"     ,{ "SJV"   ,"001"       ,"SW6"   ,"JV_CODIGO"     ,"W6_TIPODES"  ,"S"           ,1             ,"N"           ,"#W6_DSI = '1'"  ,"S"        ,"S"          ,2            ,2          }})


  
   
Return NIL
