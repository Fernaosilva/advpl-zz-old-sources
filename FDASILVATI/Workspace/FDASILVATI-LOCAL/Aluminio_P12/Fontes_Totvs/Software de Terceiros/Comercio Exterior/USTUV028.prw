/*
Funcao      : USTUV028
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do parâmetro MV_ESS0026
Autor       : Marcos Roberto Ramos Cavini Filho - MCF
Data/Hora   : 24/03/2016 :: 14:48
*/
*--------------------------*
User Function USTUV028(o)
*--------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|USTUV028(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_ESS0026"
   oUpd:cDescricao  := "Parâmetro que define o diretório de Importação dos arquivos CSV via Schedule na rotina Integração CSV (EICIN100)."
                  
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-----------------------------*
Static Function USTUV028(o)
*-----------------------------*

   o:TableStruct("SX6",{"X6_FIL"       ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                            ,"X6_DESC1"                     ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_ESS0026" ,"C"      ,"Diretorio de Importação de arquivos CSV na rotina de " ,"Integração CSV via Schedule." ,""        ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })
   
Return NIL