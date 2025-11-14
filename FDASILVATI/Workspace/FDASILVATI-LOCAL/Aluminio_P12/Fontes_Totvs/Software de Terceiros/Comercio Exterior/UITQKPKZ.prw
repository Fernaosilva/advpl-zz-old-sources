#Include 'Protheus.ch'
#define ENTER CHR(13)+CHR(10)
/*
Funcao      : UITQKPKZ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 26/08/2014 - 07:49
*/
*----------------------*
User Function UITQKPKZ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITQKPKZ(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EIC0050"
   oUpd:cDescricao  := "Criação do parâmetro MV_EIC0050 para a rotina de Integração de NF via TXT, onde permite que o usuário escolha se o Sistema deve enviar o valor total do item " +;
                       "já calculado, Quantidade x Preço unitário, ou se o Sistema deve enviar o valor apenas do Preço unitário." + ENTER +;
                       "Para enviar o valor já calculado, este parâmetro deve possuir conteúdo .T." + ENTER +;
                       "Para enviar o valor Preço unitário, este parâmetro deve possuir conteúdo .F."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITQKPKZ(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                            ,"X6_DSCSPA"                             ,"X6_DSCENG"                             ,"X6_DESC1"                          ,"X6_DSCSPA1"                        ,"X6_DSCENG1"                        ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0050" ,"L"      ,"Efetua o calculo Qtde x Preço do item ","Efetua o calculo Qtde x Preço do item ","Efetua o calculo Qtde x Preço do item ","durante a integração de NF via TXT","durante a integração de NF via TXT","durante a integração de NF via TXT",""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"S"      })
   
Return NIL