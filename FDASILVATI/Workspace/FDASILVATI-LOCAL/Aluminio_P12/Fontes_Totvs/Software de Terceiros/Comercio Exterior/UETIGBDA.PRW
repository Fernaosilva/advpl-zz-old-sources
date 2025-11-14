/*
Funcao      : UETIGBDA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Rodrigo Mendes Diaz
Data/Hora   : 
*/
*----------------------*
User Function UETIGBDA(o)
*----------------------*
	If FindFunction("AVUpdate01")
	   oUpd           := AVUpdate01():New()
	   oUpd:aChamados := { {EEC,{|o| UETIGBDA(o) }} }
	   oUpd:cTitulo := "Destaque do frete embutido no valor do item e criação dos parametros MV_EEC0038 e MV_EEC0039"
	   oUpd:cDescricao := "Este update tem como objetivo criar campo para destaque do valor de frete (na moeda do processo) já embutido no preco negociado dos itens de exportação,"
	   oUpd:cDescricao += " além do paramento MV_EEC0038 que controla se no faturamento da NF os valores de Frete/Seguro/Outras Despesas irão ser integrados"
	   oUpd:cDescricao += " e o parametro MV_EEC0039 que controla a exibição na tela dos novos campos criados EEC_FREEMB"
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf

Return .T.

*-------------------------*
Static Function UETIGBDA(o)
*-------------------------*
   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"  ,"X3_DESCRIC"     ,"X3_DESCSPA"     ,"X3_DESCENG"     , "X3_PICTURE"             ,"X3_VALID"                 ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EE7"       ,"71"      ,"EE7_FREEMB","N"      ,15          ,2           ,"Fre. Embut.","Fre. Embut.","Fre. Embut.","Frete Embutido" ,"Frete Embutido" ,"Frete Embutido" , "@E 999,999,999,999.99"  ,"Vazio() .Or. Positivo()"  ,TODOS_AVG ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,"lAltera",""         ,""         ,"2"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EEC"       ,"68"      ,"EEC_FREEMB","N"      ,15          ,2           ,"Fre. Embut.","Fre. Embut.","Fre. Embut.","Frete Embutido" ,"Frete Embutido" ,"Frete Embutido" , "@E 999,999,999,999.99"  ,"Vazio() .Or. Positivo()"  ,TODOS_AVG ,""          ,""     ,0         ,TAM+DEC        ,""        ,""          ,""         ,"N"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,"lAltera",""         ,""         ,"2"        ,""       ,            ,           ,           ,            ,           ,         })
   
   //Parametro: Tipo Lógico (T/F) Padrão: .F. Descrição: Considera os valores de Frete/Seguro/Outras Despesas na emissão da nota Fiscal
   //Parametro: Tipo Lógico (T/F) Padrão: .F. Descrição: Exibe campo para registrar o Frete Embutido no valor dos itens (Pré-Requisito: Parametro acima)

   o:TableStruct("HELP" ,{"NOME"  ,"PROBLEMA"                                                                           ,"SOLUCAO"})
   o:TableData("HELP"   ,{"EE7_FREEMB","Valor do frete já incluso no valor das mercadorias (valor informado em Reais)." ,""       })
   o:TableData("HELP"   ,{"EEC_FREEMB","Valor do frete já incluso no valor das mercadorias (valor informado em Reais)." ,""       })
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                ,"X6_DSCSPA"                                 ,"X6_DSCENG"                                 ,"X6_DESC1"                               ,"X6_DSCSPA1"                             ,"X6_DSCENG1"                             ,"X6_DESC2"           ,"X6_DSCSPA2"         ,"X6_DSCENG2"         ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0038" ,"L"      ,"Possibilita utilizar os valores de Frete/" ,"Possibilita utilizar os valores de Frete/" ,"Possibilita utilizar os valores de Frete/" ,"Seguro/Outras Despesas dos embarques associados " ,"Seguro/Outras Despesas dos embarques associados " ,"Seguro/Outras Despesas dos embarques associados " ,"ao pedido ao emitir a Nota Fiscal (.T.) ou não (.F.)" ,"ao pedido ao emitir a Nota Fiscal (.T.) ou não (.F.)" ,"ao pedido ao emitir a Nota Fiscal (.T.) ou não (.F.)" ,".F."        ,".F."        ,".F."        ,".F."       ,"S"      })
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0039" ,"L"      ,"Possibilita informar o valor de frete já " ,"Possibilita informar o valor de frete já " ,"Possibilita informar o valor de frete já " ,"embutido no valor negociado dos itens " ,"embutido no valor negociado dos itens " ,"embutido no valor negociado dos itens " ,"(.T.) ou não (.F.)" ,"(.T.) ou não (.F.)" ,"(.T.) ou não (.F.)" ,".F."        ,".F."        ,".F."        ,".F."       ,"S"      })
Return Nil