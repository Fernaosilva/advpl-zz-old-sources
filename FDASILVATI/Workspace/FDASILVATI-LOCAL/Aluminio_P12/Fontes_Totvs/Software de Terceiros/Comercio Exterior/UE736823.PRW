/*
Funcao      : UE736823
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Allan Oliveira Monteiro
Data/Hora   : 12/09/2011
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UE736823(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UE736823(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
//   oUpd:aChkFlags := {{"EECFLAGS","NOVA_ROTINA"},; //Chama o EECFlags ou AvFlags para checar se a rotina está ligada e mostra no log do update.
//                      {"AVFLAGS" ,"NOVA_ROTINA"}}
  oUpd:cTitulo    := "Apropriação automática com saldos de Exportação"
  oUpd:cDescricao := "Este Update acrescenta na rotina de Embarque de exportação (EECAE100), onde se efetua apropriação automática do ato concessório aos itens do embarque de exportação, a opção de apropriação considerando o melhor saldo a exportar do insumo, conforme a necessidade do item a exportar, disponível no ato concessório."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE736823(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Trade-Easy/Chamado TOTVS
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
   

   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                                            ,"DESCRICAO"                                                       ,"DESCSPA"                                                         ,"DESCENG"                                                         ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"EDD"    ,"3"     ,"EDD_FILIAL+EDD_PREEMB+EDD_PEDIDO+EDD_SEQUEN+EDD_PROD+EDD_AC+EDD_SEQSIE+EDD_SEQEMB","Proc.Emb.Exp + Ped. Venda + Pos. Exp. + Prod. Exp. + AC + SeqEmb","Proc.Emb.Exp + Ped. Venda + Pos. Exp. + Prod. Exp. + AC + SeqEmb","Proc.Emb.Exp + Ped. Venda + Pos. Exp. + Prod. Exp. + AC + SeqEmb","S"      ,""   ,""         ,"S"       })
  
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"        ,"X3_DESCRIC"               ,"X3_DESCSPA"           ,"X3_DESCENG"           ,"X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EDD"       ,"24"      ,"EDD_SEQEMB","C"      ,6           ,0           ,"Seq.Embarq."   ,"Seq.Embarq."   ,"Seq.Embarq."      ,"Sequencia no embarque"    ,"Sequencia no embarque","Sequencia no embarque","@R"        ,""        ,TODOS_AVG ,""          ,""     ,0         ,TAM+DEC+USO    ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RELACAO"})
   o:TableData("SX3"  ,{"ED0_ENQCOD","If(left(cModal,1) == '1','81101','80000')"})
   
   Aadd(o:aHelpProb,{"EDD_SEQEMB",{"Sequencia no embarque"}}) 

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                     ,"X6_DSCSPA"                                      ,"X6_DSCENG"                                      ,"X6_DESC1"                                       ,"X6_DSCSPA1"                                      ,"X6_DSCENG1"                                       ,"X6_DESC2"                          ,"X6_DSCSPA2"                         ,"X6_DSCENG2"                       ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0004" ,"N"      ,"Define o saldo a utilizar na Apropriacao do Ato","Define o saldo a utilizar na Apropriacao do Ato","Define o saldo a utilizar na Apropriacao do Ato","1= saldo a exp. do compromisso de exportacao "  ,"1= saldo a exp. do compromisso de exportacao "   ,"1= saldo a exp. do compromisso de exportacao "    ,"2 = saldo a exp. do insumo no AC"  ,"2 = saldo a exp. do insumo no AC"   ,"2 = saldo a exp. do insumo no AC" ,"0"         ,"0"         ,"0"         ,"S"        ,"S"      })
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0005" ,"N"      ,"Define regra de aprop. do AC aos itens de emb.:","Define regra de aprop. do AC aos itens de emb.:","Define regra de aprop. do AC aos itens de emb.:","1,2,3 ou 4(ver tela de aprop. aut. para opcoes)","1,2,3 ou 4(ver tela de aprop. aut. para opcoes)" ,"1,2,3 ou 4(ver tela de aprop. aut. para opcoes)"  ,""                                  ,""                                   ,""                                 ,"0"         ,"0"         ,"0"         ,"S"        ,"S"      })
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0006" ,"C"      ,"Define qual(is) a(s) TES utilizadas nos itens"  ,"Define qual(is) a(s) TES utilizadas nos itens"  ,"Define qual(is) a(s) TES utilizadas nos itens"  ," vendidos na modalidade de Drawback"            ," vendidos na modalidade de Drawback"             ," vendidos na modalidade de Drawback"              ,""                                  ,""                                   ,""                                 ,""          ,""          ,""          ,"S"        ,"S"      })   
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0007" ,"C"      ,"Define a CFOP padrao utilizada para os itens"   ,"Define a CFOP padrao utilizada para os itens"   ,"Define a CFOP padrao utilizada para os itens"   ," vendidos na modalidade de Drawback"            ," vendidos na modalidade de Drawback"             ," vendidos na modalidade de Drawback"              ,""                                  ,""                                   ,""                                 ,"7127"      ,"7127"      ,"7127"      ,"S"        ,"S"      })     
  
     
Return 