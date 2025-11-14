/*
Funcao      : UI082956 
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do parametro MV_EIC0003
Autor       : Saimon Vinicius Gava
Data/Hora   : 08/09/2010 - 10:43:15
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UI082956(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd             := AVUpdate01():New()
   oUpd:aChamados   := { {EIC,{|o|UI082956(o)}} }
   oUpd:cTitulo     := "Inclusão do parâmetro MV_EIC0003"
   oUpd:cDescricao  := "Este Update implementa a inclusão do parâmetro MV_EIC0003 no SX6 que possibilitará manter ou não o titulo provisório referente ao Purchase Order (EICPO400), esta melhoria é pertinente para clientes que possuam outras rotinas no módulo Financeiro (SIGAFIN)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI082956(o)//M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
*-------------------------*

   
   /////////////////////////
   //Criação de Parâmetros//
   /////////////////////////
   //             "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA"                                     ,"X6_DSCENG"                                      ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
   Aadd(o:aSX6,{ "  "       ,"MV_EIC0003" ,"C"       ,"Nova validação referente aos provisórios, 1   ","não apaga o referente ao adto, 2 apaga.       ","                                              " ,""         ,""           ,""           ,""          ,""           ,""           ,"1"          ,"1"          ,"1"          ,".T."         ,".T.","",""   ,".T.",".T.",".T."   })
   
Return NIL