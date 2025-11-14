/*
Funcao      : UDTGZS69
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 25/03/2013 :: 16:52
*/
*----------------------*
User Function UDTGZS69(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EDC,{|o|UDTGZS69(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro 'MV_EDC00011'"
   oUpd:cDescricao  := "Criação do parâmetro 'MV_EDC00011' que controla se o Sistema buscará a descrição dos itens através da tabela EE2 (Idiomas) ou através da tabela SB1 (Produtos)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UDTGZS69(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"      ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA"  ,"X6_DSCENG"  ,"X6_DESC1"                                   ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                                  ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EDC0011"  ,"L"      ,"Controla se o Sistema buscará a descrição dos ",""           ,""           ,"itens através da tabela EE2 - Idiomas (.T.)",""          ,""          ," ou através da tabela SB1 - Produtos (.F.)",""          ,""          ,".F."       ,".F."       ,".F."       ,".T."      ,".T."    })
   
Return