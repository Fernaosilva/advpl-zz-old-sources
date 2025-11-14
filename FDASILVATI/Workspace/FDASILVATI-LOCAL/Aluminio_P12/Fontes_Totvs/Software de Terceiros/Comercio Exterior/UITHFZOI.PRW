/*
Funcao      : UITHFZOI
Parametros  : 
Retorno     : 
Objetivos   : 
Autores     : Fabio Satoru Yamamoto
Data/Hora   : 15/05/2013 
Revisao     : 
*/
*------------------------*
User Function UITHFZOI(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITHFZOI(o)}} }
   oUpd:cTitulo   := "Ajustes no campo Currier 'W6_CURRIER' da rotina de Desembaraço"
   oUpd:cDescricao:= "Este compatibilizador tem o objetivo de efetuar ajustes na rotina de Desembaraço do módulo Easy Import Control (SIGAEIC) " +;
                     "inserindo está condição onde o campo 'NO.DIRE' que deve ser habilitada pelo campo Currier 'W6_CURRIER' com o valor '1 - Sim' e o 'No.DI/DA' que será habilitada com o valor '2- Não' do campo Currier 'W6_CURRIER'."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*--------------------------*
Static Function UITHFZOI(o)
*--------------------------*
Local cTexto := ""

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"                                                     ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW6"       ,          ,"W6_CURRIER","C"      ,            ,            ,"Currier"  ,           ,                   ,            ,            ,            ,            ,          ,          ,            ,       ,          ,               ,          ,"S"         ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,                                                              ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW6"       ,          ,"W6_DI_NUM" ,"C"      ,            ,            ,           ,           ,                   ,            ,            ,            ,            ,          ,          ,            ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,"DI400ENC(3).AND.(M->W6_CURRIER=='2'.OR.EMPTY(M->W6_CURRIER))",           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW6"       ,          ,"W6_DIRE"   ,"C"      ,            ,            ,           ,           ,                   ,            ,            ,            ,            ,          ,          ,            ,       ,          ,               ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,"M->W6_CURRIER == '1'"                                        ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                    ,"X7_CDOMIN"         ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"              ,"X7_CONDIC"           ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"W6_CURRIER","001"       ,"SPACE(AvSx3('W6_DI_NUM',3))" ,"W6_DI_NUM"         ,"P"      ,"N"      ,""        ,""        ,""                      ,"M->W6_CURRIER=='1'"                    ,           })
   o:TableData("SX7"  ,{"W6_CURRIER","002"       ,"SPACE(AvSx3('W6_DIRE',3))"   ,"W6_DIRE"           ,"P"      ,"N"      ,""        ,""        ,""                      ,"M->W6_CURRIER=='2'"                    ,           })
Return cTexto                                                                                                        