/*
Funcao      : UD104760
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
*/
*----------------------*
User Function UD104760(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UD104760(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo := "Filial de Origem - Drawback Isenção"
   oUpd:cDescricao := "Criação dos campos Filial de Origem para tratamento de Drawback Isenção"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UD104760(o)
*-------------------------*
  
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC"     ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"ED1"        ,"ED1_FILORI","C"       ,2             ,0            ,"Filial Ori","Fil Origem","Fil Origem", "Filial de Origem","Filial"    ,"Filial"    , ""         ,""        ,NAO_USADO ,""          ,""     ,0         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{"ED2"        ,"ED2_FILORI","C"       ,2             ,0            ,"Filial Ori","Fil Origem","Fil Origem", "Filial de Origem","Filial"    ,"Filial"    , ""         ,""        ,NAO_USADO ,""          ,""     ,0         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EDD"        ,"EDD_FILEXP","C"       ,2             ,0            ,"Fil. EXP","Fil Origem","Fil Origem", "Filial de origem EXP","Filial"    ,"Filial"    , ""         ,""        ,NAO_USADO ,""          ,""     ,0         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EDD"        ,"EDD_FILIMP","C"       ,2             ,0            ,"Fil. IMP","Fil Origem","Fil Origem", "Filial de origem IMP","Filial"    ,"Filial"    , ""         ,""        ,NAO_USADO ,""          ,""     ,0         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"                                              ,"SOLUCAO"})
   o:TableData("HELP"   ,{"ED1_FILORI","Filial de Origem" ,""       })
   o:TableData("HELP"   ,{"ED2_FILORI","Filial de Origem" ,""       })
   o:TableData("HELP"   ,{"EDD_FILEXP","Filial de origem de Exportação" ,""       })
   o:TableData("HELP"   ,{"EDD_FILIMP","Filial de origem de Importação" ,""       })

Return