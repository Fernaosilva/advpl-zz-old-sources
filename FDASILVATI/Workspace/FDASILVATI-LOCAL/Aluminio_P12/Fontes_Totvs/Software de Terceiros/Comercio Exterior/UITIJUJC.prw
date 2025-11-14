/*
Funcao      : UITIJUJC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Laercio G. de Souza Junior - LGS
Data/Hora   : 19/05/2014 :: 14:01
*/
*----------------------*
User Function UITIJUJC(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITIJUJC(o)}} }
   oUpd:cTitulo     := "Criação do parametro MV_EIC0042"
   oUpd:cDescricao  := "Criação do parametro MV_EIC0042 que controla se o sistema deve enviar a soma de todas as taxas siscomex "
   oUpd:cDescricao  += "informadas no processo de nacionalização para o Compras (SIGACOM) quando ligado a integração SIGAEIC x SIGACOM."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITIJUJC(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                     ,"X6_DSCSPA"                                      ,"X6_DSCENG"                                      ,"X6_DESC1"                                        ,"X6_DSCSPA1"                                      ,"X6_DSCENG1"                                      ,"X6_DESC2"                 ,"X6_DSCSPA2"               ,"X6_DSCENG2"               ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0042" ,"L"      ,"Envia para o compras o total das taxas siscomex","Envia para o compras o total das taxas siscomex","Envia para o compras o total das taxas siscomex","informadas no processo de nacionalização, enviar","informadas no processo de nacionalização, enviar","informadas no processo de nacionalização, enviar","(.T.) ou não enviar (.F.)","(.T.) ou não enviar (.F.)","(.T.) ou não enviar (.F.)",".F."       ,".F."       ,".F."       ,".F."      ,"S"      })

Return 