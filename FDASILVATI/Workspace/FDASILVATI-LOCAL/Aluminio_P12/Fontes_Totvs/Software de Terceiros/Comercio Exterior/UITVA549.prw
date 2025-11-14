#Include "Average.ch"

/*
Funcao      : UITUJXG5
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Permitir geração do complemento de valor de despesas base de custo
Autor       : Laercio G Souza Jr
Data/Hora   : 23/03/2016 - 09:15
*/
*------------------------*
User Function UITVA549(o)
*------------------------*
	If FindFunction("AVUpdate01")
	   oUpd           := AVUpdate01():New()
	   oUpd:aChamados := { {EIC, {|o| UITVA549(o) }} }
	   oUpd:cTitulo := "Complemento de valor dos itens - CAT06"
	   oUpd:cDescricao := "Esta rotina fará a atualização do ambiente para possibilitar a utilização da nova rotina de geração do complemento de valor dos itens atendendo a portaria CAT06"
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf
Return .T.

*--------------------------*
Static Function UITVA549(o)
*--------------------------*

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"    ,"X3_DESCRIC"             ,"X3_DESCSPA"              ,"X3_DESCENG"             ,"X3_PICTURE"          ,"X3_VALID"  ,"X3_USADO"   ,"X3_RELACAO"  ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME" ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData( "SX3", {"SD3"       ,"99"       ,"D3_HAWB"    ,"C"       ,17           ,0            ,"Proc.Import.","Proc.Import.","Proc.Import." ,"Processo de importação" ,"Processo de importação"  ,"Processo de importação" ,"@!"                  ,""          ,EIC_USADO    ,""            ,""      ,1          ,""          ,""         ,""           ,""          ,"N"         ,"V"         ,"R"         ,""           ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,"S"       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_ARQUIVO"  ,"X3_CAMPO"   ,"X3_USADO"},2)
   o:TableData( "SX3", {"SD3"         ,"D3_ITEMSWN" ,EIC_USADO })

   o:TableStruct("HELP",{"NOME"      ,"PROBLEMA" ,"SOLUCAO"})
   o:TableData  ("HELP",{"DI161HAWB" ,"Esta movimentação foi originada pelo módulo Easy Import Control",'Para estorná-la, acesse a rotina de "Recebimento de Importação" do módulo Easy Import Control'})

   PutHelp("PDI161HAWB",{"Esta movimentação foi originada pelo módulo Easy Import Control"},{"Esta movimentação foi originada pelo módulo Easy Import Control"},{"Esta movimentação foi originada pelo módulo Easy Import Control"},.T.)
   PutHelp("SDI161HAWB",{'Para estorná-la, acesse a rotina de "Recebimento de Importação" do módulo Easy Import Control'},{'Para estorná-la, acesse a rotina de "Recebimento de Importação" do módulo Easy Import Control'},{'Para estorná-lo, acesse a rotina de "Recebimento de Importação" do módulo Easy Import Control'},.T.)

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"      ,"X6_TIPO","X6_DESCRIC"                                ,"X6_DSCSPA"                                ,"X6_DSCENG"                               ,"X6_DESC1"                                    ,"X6_DSCSPA1"                              ,"X6_DSCENG1"                                  ,"X6_DESC2"                                    ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI","X6_PYME"})
   o:TableData(  "SX6",{"  "       ,"MV_EIC0062"  ,"L"      ,"Geração do complemento de valor dos itens" ,                                           ,""                                        ,"de importação com despesas base de custo via",""                                        ,""                                            ,"rotina de Movimentações Internas MATA241"    ,""          ,""          ,".F."        ,".F."        ,".F."        ,"S"        ,"S"      })
   o:TableData(  "SX6",{"  "       ,"MV_EIC0063"  ,"C"      ,"Siglas dos estados que farão uso da rotina",                                          ,""                                        ,"de complemento de valor (MV_EIC0062) para os",""                                        ,""                                            ,"processos de importação. Ex.: SP/RJ/MG"      ,""          ,""          ,"SP"         ,"SP"         ,"SP"         ,"S"        ,"S"      })
Return
