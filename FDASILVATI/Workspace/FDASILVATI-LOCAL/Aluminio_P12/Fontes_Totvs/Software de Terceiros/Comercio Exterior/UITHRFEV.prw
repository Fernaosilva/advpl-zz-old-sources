#Include 'Protheus.ch'
/*
Funcao      : UITHRFEV
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

User Function UITHRFEV(o)
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHRFEV(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EIC0031"
   oUpd:cDescricao  := "Criação do parâmetro MV_EIC0031 que definirá se o campo 'Descr.Local' (W6_LOCALN) será preenchido durante a integração padrão (.T.) ou não (.F.)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHRFEV(o)
*-------------------------*
  
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                    ,"X6_DSCSPA","X6_DSCENG","X6_DESC1"                                 ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2"                     ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_EIC0031" ,"L"      ,"Define se o campo 'Descr.Local' (W6_LOCALN)",""          ,""          ,"será preenchido durante a integração ",""           ,""            ,"padrão (.T.) ou não (.F.).",""            ,""           ,".F."        ,".F."        ,".F."        ,".F."       ,".F."    })
   
Return NIL