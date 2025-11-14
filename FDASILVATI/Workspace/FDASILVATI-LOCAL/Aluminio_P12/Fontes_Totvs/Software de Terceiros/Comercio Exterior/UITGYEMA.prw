/*
Funcao      : UITGYEMA
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 27/03/2013 :: 12:00
*/
*----------------------*
User Function UITGYEMA(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGYEMA(o)}} }
   oUpd:cTitulo     := "Criação do parametro 'MV_EIC0027'"
   oUpd:cDescricao  := "Criação do parametro 'MV_EIC0027' para que o sistema calcule os valores de PIS e COFINS na NF de Transferencia em cenários de Conta e Ordem - Adquirente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGYEMA(o)
*-------------------------*
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                ,"X6_DSCSPA"                                 ,"X6_DSCENG"                                 ,"X6_DESC1"                      ,"X6_DSCSPA1"                    ,"X6_DSCENG1"                     ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0027" ,"L"      ,"Sistema deve calcular PIS e COFINS na NFT ","Sistema deve calcular PIS e COFINS na NFT ","Sistema deve calcular PIS e COFINS na NFT ","no processo de Conta e Ordem"  ,"no processo de Conta e Ordem"  ,"no processo de Conta e Ordem"   ,""        ,""          ,""          ,".F."       ,".T."       ,".T."       ,".T."      ,".T."    })
  
Return