#Include 'Protheus.ch'
#DEFINE ENTER CHR(13)+CHR(10)
/*
Funcao      : UI743816
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 05/11/2013 :: 17:23
*/
*----------------------*
User Function UI743816(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI743816(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro 'MV_EIC0038'"
   oUpd:cDescricao  := "Criação do parâmetro 'MV_EIC0038' para a rotina de Receb. Importação que permite ao usuário efetuar o rateio das " +;
                         "Despesas Base Imposto por CIF ou por FOB, respeitando a configuração do parâmetro 'MV_RATCIF'." + ENTER +;
                         "O conteúdo deste parâmetro deve obedecer a seguinte regra: Para ratear por CIF (.T.) e para ratear por FOB (.F.)." + ENTER +;
                         "Vale lembrar que esta configuração apenas será considerada caso o parâmetro 'MV_RATCIF' estiver habilitado."
                         
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI743816(o)
*-------------------------*
  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                   ,"X6_DSCSPA"                                      ,"X6_DSCENG"                                      ,"X6_DESC1"                                  ,"X6_DSCSPA1"                                ,"X6_DSCENG1"                                ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0038" ,"L"      ,"O Sistema deve ratear as Despesas Base de ","O Sistema deve ratear as Despesas Base de ","O Sistema deve ratear as Despesas Base de ","Imposto por CIF (.T.) ou por FOB (.F.)","Imposto por CIF (.T.) ou por FOB (.F.)","Imposto por CIF (.T.) ou por FOB (.F.)",""         ,""            ,""           ,".T."        ,".T."        ,".T."        ,"S"         ,"S"       })

Return NIL

