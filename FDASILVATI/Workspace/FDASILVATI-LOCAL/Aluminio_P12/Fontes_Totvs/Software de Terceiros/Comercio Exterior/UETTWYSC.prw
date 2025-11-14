#INCLUDE "Average.ch"
/*
Funcao      : UETTWYSC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps - Integração de despesas nacionais com o módulo de compras (Pedido de Compras)
Autor       : Rodrigo Mendes Diaz - RMD
Data/Hora   : 16/01/2015
*/
*-------------------------*
User Function UETTWYSC(o)
*-------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UETTWYSC(o),AjustaEYC(o)   }}}  
   oUpd:cTitulo   := "Geração de Pedido de Compras de Despesas Nacionais do Embarque de Exportação"
   oUpd:cDescricao:= "Integração de dados de Despesas Nacionais do Embarque de Exportação (EECAE100) para a criação de um " +;
                     "Pedido de Compras (MATA121), onde para cada despesa informada no processo será criado um pedido de compra diferente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.
  
*-------------------------*
Static Function UETTWYSC(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"      ,"X6_VAR"    ,"X6_TIPO"  ,"X6_DESCRIC"                                    ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                     ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                 ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6"),"MV_EEC0043","L"        ,"Caso habilitado, cria um pedido de compras  "  ,""          ,""          ,"para cada despesa nacional e desabilita a  "  ,""          ,""          ,"criação de um titulo no financeiro."      ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6"),"MV_EEC0044","C"        ,"Define a condição de pagamento padrão para  "  ,""          ,""          ,"os pedidos de compras criados para as      "  ,""          ,""          ,"despesas nacionais (módulo de compras)."  ,""          ,""          ,""          ,""          ,""          ,"S"        ,"N"      })
	
   o:TableStruct('SX3',{'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'    ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'       ,'X3_DESCSPA'       ,'X3_DESCENG'       ,'X3_PICTURE','X3_VALID','X3_USADO'     ,'X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD'})
   o:TableData("SX3"  ,{"EET"       ,"43"      ,"EET_PEDCOM"  ,"C"      ,6           ,0           ,"Ped.Com." ,"Ped.Com." ,"Ped.Com." ,"Pedido de Compras","Pedido de Compras","Pedido de Compras",            ,          , TODOS_MODULOS ,            ,       ,          ,           ,          ,            ,           ,           , "V"       ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,           ,         ,            ,           ,           ,            ,           }) 

   o:TableData("SX3"  ,{'SYB'       ,'62'      ,'YB_PRODUTO'  ,'C'      ,AVSX3("B1_COD",3) ,0     ,'Cod.Produto','Cod.Produto','Cod.Produto','Codigo do Produto','Codigo del Producto','Product Code','@!'     ,'ExistCpo("SB1")',TODOS_MODULOS,''     ,'PRT'  ,1         ,NOME+TIPO+TAM+DEC+OBRIGAT,''       ,''           ,''          ,'S'         ,'A'          ,'R'         ,''            ,''          ,''                             ,''          ,''          ,''           ,''        ,''          ,'030'       ,''          ,'S'        ,''          ,''         ,'S'        ,'N'        ,'N'       })
	
Return nil

*----------------------------*
Static Function AjustaEYC(o)
*----------------------------*

   o:TableStruct("EYC",{"EYC_FILIAL"   ,"EYC_CODAC","EYC_CODINT","EYC_CODEVE","EYC_CODSRV","EYC_CONDIC"                },1) 
   o:TableData("EYC"  ,{xFilial("EYC") ,"015"      ,"001"       ,"001"       ,"012"       ,"!GetMv('MV_EEC0043',,.F.)" })
   o:TableData("EYC"  ,{xFilial("EYC") ,"016"      ,"001"       ,"001"       ,"013"       ,"!GetMv('MV_EEC0043',,.F.)" })
   o:TableData("EYC"  ,{xFilial("EYC") ,"015"      ,"001"       ,"002"       ,"017"       ,"GetMv('MV_EEC0043',,.F.)"  })
   o:TableData("EYC"  ,{xFilial("EYC") ,"016"      ,"001"       ,"002"       ,"018"       ,"GetMv('MV_EEC0043',,.F.)"  })


Return nil