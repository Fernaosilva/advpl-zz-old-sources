#Include 'Protheus.ch'

/*
Funcao      : UI102132
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 20/09/2013 :: 15:00
*/
*----------------------*
User Function UI102132(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI102132(o)}} }
   oUpd:cTitulo     := 'Adequações ao Novo Layout NF-e'
   oUpd:cDescricao  := 'Adequações efetuadas nos módulos "Easy Import Control" (SIGAEIC) e "Easy Export Control" (SIGAEEC) '+;
                          'em conformidade com o Novo Layout NF-e (Nota técnica da NFe - 2013-005)'
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI102132(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"      ,"X3_DESCSPA"      ,"X3_DESCENG"        ,"X3_PICTURE"            ,"X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWN"        ,"D0"       ,"WN_NVE"    ,"C"       ,3             ,0             ,"Tab N.V.E."  ,"Tab N.V.E."   ,"Tab N.V.E."  ,"Tabela N.V.E."   ,"Tabela N.V.E."  ,"Tabela N.V.E."     ,"@!"                     ,""         ,TODOS_AVG ,""           ,""      ,1          ,TAM+DEC     ,""         ,""            ,""          ,"S"         ,"V"         ,"R"          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWN"        ,"D1"       ,"WN_AC"     ,"C"       ,13            ,0             ,"Ato Concess.","Ato Concess.","Ato Concess.","Ato Concessorio" ,"Ato Concessorio","Ato Concessorio"  ,"9999999999999"         ,""         ,TODOS_AVG ,""           ,""      ,1          ,TAM+DEC     ,""         ,""            ,""          ,"S"         ,""          ,"R"          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SWN"        ,"D2"       ,"WN_AFRMM"  ,"N"      ,14            ,2             ,"Valor AFRMM"  ,"Valor AFRMM" ,"Valor AFRMM" ,"Valor A.F.R.M.M.","Valor A.F.R.M.M.","Valor A.F.R.M.M.","@E 99,999,999,999.99" ,""         ,TODOS_AVG ,""           ,""      ,1          ,TAM+DEC     ,""         ,""            ,""          ,"S"         ,""          ,"R"          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                 ,"X6_DSCSPA"                                   ,"X6_DSCENG"                                    ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_CODAFRM" ,"C"      ,"Define o codigo da despesa de A.F.R.M.M.","Define o codigo da despesa de A.F.R.M.M.","Define o codigo da despesa de A.F.R.M.M.",""         ,""            ,""           ,""         ,""           ,""           ,"405"         ,"405"        ,"405"        ,".T."       ,".T."    })

   o:TableStruct("HELP" ,{"NOME"    ,"PROBLEMA"                                     ,"SOLUCAO"})
   o:TableData("HELP"   ,{"WN_NVE"  ,"N.V.E."                                       ,""       })
   o:TableData("HELP"   ,{"WN_AC"   ,"Ato Concessório"                             ,""       })
   o:TableData("HELP"   ,{"WN_AFRMM","Valor rateado da despesa de A.F.R.M.M. " ,""       }) 

Return
