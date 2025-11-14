/*
Funcao      : UE730102
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps - criar parametro para enviar seguro e               frete para o faturamento
Autor       : 
Data/Hora   : 
Revisao     : Allan Oliveira Monteiro
Obs.        : 
*/

*----------------------*
User Function UE730102(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE730102(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Inclusão do Parâmetro MV_AVG0196"
   oUpd:cDescricao := "Este Update implementa a inclusão do parâmetro 'MV_AVG0196' para enviar Seguro e Frete do Pedido de Exportação (EECAp100) quando o campo destino da via que é representado pelo campo 'Destino' (EE7_DEST) for preenchido com o porto 'UGA – Uruguaiana.'"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UE730102(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

 
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //           "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                         ,"X6_DSCSPA"                                          ,"X6_DSCENG"                                          ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME", X6_VALID, X6_INIT, X6_DEFPOR, X6_DEFSPA, X6_DEFENG
   Aadd(o:aSX6,{ "  "       ,"MV_AVG0196" ,"L"       ,"Envia dados de Seg. e Frete do SIGAEEC para SIGAFAT","Envia dados de Seg. e Frete do SIGAEEC para SIGAFAT","Envia dados de Seg. e Frete do SIGAEEC para SIGAFAT",""         ,""           ,""           ,""          ,""           ,""           ,".F."        ,".F."        ,".F."        ,"S"         ,"N"      ,""       ,""      ,""        ,""        ,""         })
   
   
Return NIL
