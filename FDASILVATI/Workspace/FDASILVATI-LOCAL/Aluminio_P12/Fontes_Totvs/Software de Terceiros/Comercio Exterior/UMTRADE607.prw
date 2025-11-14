/*
Funcao      : UMTRADE607
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação dos parâmetros MV_EEC0055 e MV_EIC0067
Autor       : Wanderson Reliquias
Data/Hora   : 04/04/2017 14:00
Revisao     :
Obs.        :
*/
*----------------------*
User Function UMTRADE607(o)
*----------------------*

If FindFunction("AVUpdate01")

   oUpd           	:= AVUpdate01():New()
   oUpd:aChamados 	:= { {EEC,{|o|UMTRADE607(o)}} }
   oUpd:cTitulo     := "Criação dos parâmetros MV_EEC0055 e MV_EIC0067"
   oUpd:cDescricao  := "Os parâmetros MV_EEC0055 e MV_EIC0067 possibilitam definir se as cotações informadas nos módulos de Easy Import Control e/ ou Easy Export Control devem ser integradas à cotação de moedas do ERP."
   oUpd:Init(o)

Else

   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")

EndIf

Return .T.

*-------------------------*
Static Function UMTRADE607(o)
*-------------------------*


//WHRS - 31/03/2017 TE-4966 507485 / 506246 / MTRADE-607 - Cotação de moedas
o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                      ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                       ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","X6_VALID", "X6_INIT", "X6_DEFPOR", "X6_DEFSPA", "X6_DEFENG"},1)
o:TableData("SX6"  ,{"  "       ,"MV_EEC0055" ,"C"      ,"Sincronizar a cotação de moedas entre os módulos",""          ,""          ,"SIGAEEC e SIGAFIN. S=Sim N=Não" ,            ,            ,""        ,""          ,""          ,""          ,            ,            ,"S"        ,"N"      ,""        , ""       , ""         , ""         , ""         })
o:TableData("SX6"  ,{"  "       ,"MV_EIC0067" ,"C"      ,"Sincronizar a cotação de moedas entre os módulos",""          ,""          ,"SIGAEIC e SIGAFIN. S=Sim N=Não" ,            ,            ,""        ,""          ,""          ,""          ,            ,            ,"S"        ,"N"      ,""        , ""       , ""         , ""         , ""         })


Return Nil