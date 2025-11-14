/*
Funcao      : UI081477
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI081477(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI081477(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo   :=  "Inclusão dos campos WX_CFOFILH e DSCCFOF."
   oUpd:cDescricao := "Este Update implementa a inclusão dos Campos 'CFO Filha' (WX_CFOFILH) e 'Desc. CFO Filha' (WX_DSCCFOF) na rotina de CFO."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI081477(o)
*-------------------------*


   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   //***USADO***
   //Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
   //TODOS_MODULOS = Todos os modulos.
   //TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
   //BASICO_AVG    = Modulos EIC, EEC, EDC  
   //EIC_USADO     = EIC
   //EEC_USADO     = EEC
   //EDC_USADO     = EDC
   //NAO_USADO     = Não usado  
   //***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
   //NOME
   //TIPO
   //TAM 
   //DEC 
   //ORDEM
   //OBRIGAT
   //USO
   //             "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"       ,"X3_TITSPA"      ,"X3_TITENG"          ,"X3_DESCRIC"     ,"X3_DESCSPA"      ,"X3_DESCENG"      ,"X3_PICTURE" ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   Aadd(o:aSX3,{"SWX"          ,"04"       ,"WX_CFOFILH" ,"C"       ,5            ,0            ,"CFO Filha"      ,"CFO Filha"       ,"CFO Filha"          ,"CFO Filha"      ,"CFO Filha"       ,"CFO Filha"       , "@R 9.9999" ,""          ,EIC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,""            ,""      ,            ,           ,           ,            ,           ,         })
   Aadd(o:aSX3,{"SWX"          ,"05"       ,"WX_DSCCFOF" ,"C"       ,48           ,0            ,"Desc. CFO Filha","Desc. CFO Filha" ,"Desc. CFO Filha"    ,"Desc. CFO Filha","Desc. CFO Filha" ,"Desc. CFO Filha" , "@!"         ,""         ,EIC_USADO   ,""               ,""      ,0          ,TAM+DEC+OBRIGAT ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,""            ,""      ,            ,           ,           ,            ,           ,         })
   
   aAdd(o:aDel,{"SX3"     ,{         ,       ,"WZ_CFOFILH" ,       ,            ,            ,       ,       ,   ,      ,       ,        ,           ,          ,          ,               ,      ,          ,          ,         ,           ,          ,         ,          ,          ,          ,          ,        ,            ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         }})
   aAdd(o:aDel,{"SX3"     ,{         ,       ,"WZ_DSCCFOF" ,       ,            ,            ,       ,       ,   ,      ,       ,        ,           ,          ,          ,               ,      ,          ,          ,         ,           ,          ,         ,          ,          ,          ,          ,        ,            ,            ,           ,        ,          ,          ,            ,      ,            ,           ,           ,            ,           ,         }})
Return                                                                                                                                                                                                                 
   
