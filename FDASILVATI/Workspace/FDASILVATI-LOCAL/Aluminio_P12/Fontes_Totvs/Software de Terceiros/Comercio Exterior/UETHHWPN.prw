#Include 'Protheus.ch'
/*
Funcao      : UETHHWPN
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 02/09/2013 - 15:10
*/
*----------------------*
User Function UETHHWPN(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETHHWPN(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro 'MV_EEC0023'"
   oUpd:cDescricao  := "Criação do parâmetro 'MV_EEC0023' para a rotina de 'Pedido de Venda' (MATA140) que habilita a opção "+;
                         "de alterar um Pedido de Venda integrado através do SIGAEEC"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETHHWPN(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                 ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                               ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0023" ,"L"      ,"Habilita a opção de alterar um Pedido de",""          ,""           ,"Venda integrado através do SIGAEEC" ,""           ,""           ,""          ,""           ,""           ,".F."        ,".F."         ,".F."       ,".T."      ,".T."    })

Return NIL
