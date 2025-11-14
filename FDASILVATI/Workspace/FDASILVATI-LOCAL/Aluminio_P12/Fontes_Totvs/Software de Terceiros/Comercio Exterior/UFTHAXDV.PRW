/*
Funcao      : UFTHAXDV
Objetivos   : Ajustes nas rotinas de Pre-Vinculação, Contrato e Cambio.
Autores     : Fabio Satoru Yamamoto
Data/Hora   : 18/06/2013 
Revisao     : 
*/
*------------------------*
User Function UFTHAXDV(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EFF,{|o| UFTHAXDV(o)}} }
   oUpd:cTitulo   := "Ajustes nas rotinas de Pre-Vinculação, Contrato e Cambio."
   oUpd:cDescricao:= "Este compatibilizador tem o objetivo de efetuar ajustes nas rotinas de Vinculação de invoice a contrato de financiamento "+;
                     "adicionando campo 'data de entrega de documentos', "  +;
                     "validação no campo de 'data de credito exterior' e 'Data de Vinculação' "       +;
                     "no Easy Financing SIGAEFF)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*--------------------------*
Static Function UFTHAXDV(o)
*--------------------------*

o:TableStruct('SX3',{'X3_ARQUIVO','X3_ORDEM','X3_CAMPO' ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO'  ,'X3_TITSPA','X3_TITENG','X3_DESCRIC'             ,'X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID'              ,'X3_USADO'   ,'X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'})
o:TableData  ('SX3',{'EEQ'       ,'14'      ,'EEQ_DTCE' ,         ,            ,            ,             ,           ,           ,                         ,            ,            ,            ,'AF200VALID("EEQ_DTCE")',             ,            ,       ,          ,           ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
o:TableData  ('SX3',{'EF3'       ,          ,'EF3_DTDOC',"D"      ,"8"         ,            ,"Dt.Ent.Doc.",           ,           ,"Data da entrega credito",            ,            ,"@D"        ,                        ,TODOS_MODULOS,            ,       ,1         ,           ,          ,            ,           ,"S"        ,"A"	     ,"R"         ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
o:TableData  ('SX3',{'EF6'       ,'28'      ,'EF6_DTDOC',"D"      ,"8"         ,            ,"Dt.Ent.Doc.",           ,           ,"Data da entrega credito",            ,            ,"@D"        ,                        ,TODOS_MODULOS,            ,       ,1         ,           ,          ,            ,           ,"S"        ,"A"	     ,"R"         ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })

o:TableStruct("SX6",{"X6_FIL","X6_VAR"    ,"X6_TIPO","X6_DESCRIC"                                      ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                           ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                          ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
o:TableData("SX6"  ,{""      ,"MV_EFF0008","C"      ,"Indica que deve provisionar juros após credito n",""         ,""         ,"o exterior e estorna-lo na liquidacao;2=Indica que ",""          ,""          ,"não deve provisionar jutos apos credito no exterio",""          ,""          ,"1"         ,"1"         ,"1"         ,"1"        ,"N"      })

o:TableStruct('HELP',{'NOME','PROBLEMA'})
o:TableData('HELP',{'EF3_DTDOC','Data da entrega de documentos para o banco.'})
o:TableData('HELP',{'EF6_DTDOC','Data da entrega de documentos para o banco.'})

Return Nil