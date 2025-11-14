/*
Funcao      : UETGMC33
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 16/01/2013 :: 14:13
*/
*----------------------*
User Function UETGMC33(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETGMC33(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EEC0008"
   oUpd:cDescricao  := "Criação do parâmetro MV_EEC0008 que controla a geração de titulos referente a despesas internacionais."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETGMC33(o)
*-------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                ,"X6_DSCSPA"                                 ,"X6_DSCENG"                                 ,"X6_DESC1"                               ,"X6_DSCSPA1"                            ,"X6_DSCENG1"                            ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EEC0008" ,"L"      ,"Habilita a geração de titulos referente a ","Habilita a geração de titulos referente a ","Habilita a geração de titulos referente a ","despesas internacionais no Financeiro"  ,"despesas internacionais no Financeiro" ,"despesas internacionais no Financeiro" ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,".T."      ,"S"    })
   

Return