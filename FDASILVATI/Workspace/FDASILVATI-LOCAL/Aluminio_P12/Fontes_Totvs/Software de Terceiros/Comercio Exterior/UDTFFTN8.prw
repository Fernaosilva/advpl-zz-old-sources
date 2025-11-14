/*
Funcao      : UDTFFTN8
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização para as rotinas de Drawback de Devolução, Sinistro, Nacionalização e Destruição 
Autor       : Rafael Ramos Capuano
Data/Hora   : 21/06/2012
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UDTFFTN8(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EDC,{|o|UDTFFTN8(o)}}}//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Tratamento que permite alterar DI na rotina de Itens Comprados"
   oUpd:cDescricao := "Foi desenvolvida uma melhoria no sistema para casos de importações sem cobertura cambial que necessitam cadastrar uma ocorrência (Devolução, Sinistro, Nacionalização ou Destruição) e utilizar o mesmo número da DI para criar um novo processo. O número da DI sofre uma pequena alteração durante a ocorrência e seu valor original é gravado em um novo campo para ser reutilizado no sistema. Criado um campo que permite a opção de baixar ou não o saldo do item da ocorrência no Ato Concessório."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf

Return .T.                 

*-------------------------*
Static Function UDTFFTN8(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------* 
   
   ////////////////////////
   //Criação e Alteração de Campos//
   ////////////////////////
   
   o:TableStruct("SX3",{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"     ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC"             ,"X3_DESCSPA" ,"X3_DESCENG" ,"X3_PICTURE"      ,"X3_VALID" ,"X3_USADO"    ,"X3_RELACAO","X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT" ,"X3_OBRIGAT" ,"X3_VLDUSER" ,"X3_CBOX"     ,"X3_CBOXSPA" ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW","X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" ,"X3_CONDSQL" ,"X3_CHKSQL" ,"X3_IDXSRV" ,"X3_ORTOGRA" ,"X3_IDXFLD"})
   o:TableData("SX3"  ,{"SW6"        ,"L7"       ,"W6_DI_HIS"  ,"C"       ,10           ,0            ,"No. Hist. DI"  ,            ,            ,"No. da DI original"     ,             ,             ,"@R 99/9999999-9" ,           ,TODOS_MODULOS ,            ,        ,1          ,TAM+DEC     ,           ,             ,            ,"N"         ,"V"         ,"R"          ,""           ,             ,""            ,             ,              ,             ,          ,           ,            ,"6"         ,          ,             ,            ,            ,             ,           }) 
   o:TableData("SX3"  ,{"EDH"        ,"49"       ,"EDH_ESTSLD" ,"C"       ,1            ,0            ,"Abate Saldo?"  ,            ,            ,"Atualiza saldo no ato." ,             ,             ,                  ,"!Vazio()" ,TODOS_MODULOS ,            ,        ,1          ,TAM+DEC     ,           ,             ,            ,"N"         ,"A"         ,"R"          ,"Ç"          ,             ,"S=Sim;N=Nao" ,             ,              ,             ,          ,           ,            ,"1"         ,          ,             ,            ,            ,             ,           }) 
  
   //Altera campo EDH_DI_NUM
   o:TableData("SX3"  ,{"EDH"        ,"10"       ,"EDH_DI_NUM" ,          ,             ,             ,                ,            ,            ,                         ,             ,             ,                  ,           ,TODOS_MODULOS ,            ,        ,           ,            ,           ,             ,            ,            ,"V"         ,             ,             ,             ,              ,             ,              ,             ,          ,           ,            ,            ,          ,             ,            ,            ,             ,           }) 
                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
   ////////////////////////
   //Criação dos Parâmetros//
   ////////////////////////
   o:TableStruct("SX6",{"X6_FIL" ,"X6_VAR"      ,"X6_TIPO","X6_DESCRIC"                                   ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"  ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG"})
   o:TableData("SX6"  ,{" "      ,"MV_DI_HIS"   ,"L"      ,"Habilita campo DI Historico para o EDC e EIC" ,""          , ""         ,""          ,""          ,""          ,""        ,""          ,""          ,".T."       ,""          ,""          ,"S"        ,"S"      ,""        ,""       ,""         ,""         ,""      })                                                                                                                                                                                 
   
    ////////////////////////
   //Criação de Helps//
   ////////////////////////
   o:TableStruct("HELP",{"NOME"       ,"PROBLEMA"                                                 ,"SOLUCAO" })
   o:TableData("HELP"  ,{"W6_DI_HIS"  ,"Este campo irá armazenar o número original da DI quando houver a necessidade de registrar este mesmo número de DI em alguma ocorrência (Devolução, Sinistro, Nacionalização ou Destruição) no módulo Easy Drawback Control."      ,""        })
   o:TableData("HELP"  ,{"EDH_ESTSLD" ,"Este campo tem a funcionalidade de atualizar ou não o saldo do ato concessório. Se estiver como 'Sim' o sistema irá atualizar o saldo do ato voltando o valor preenchido no campo 'EDH_QTDOCO', se estiver como 'Não', a informação preenchida no campo 'EDH_QTDOCO' será apenas informativa." ,""        })

Return Nil