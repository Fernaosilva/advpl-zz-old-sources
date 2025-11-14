/*
Funcao      : UE508035
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Criação do parâmetro MV_EEC0052
Autor       : Lucas Raminelli 
Data/Hora   : 21/2/2017
*/
*--------------------------*
User Function UE508035(o)
*--------------------------*

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UE508035(o)}} }
   oUpd:cTitulo     := "Criação do parâmetro MV_EEC0052"
   oUpd:cDescricao  := "Parâmetro que possibilitar o calculo do peso bruto das notas fiscais de saída(exportação) sem considerar a quebra por lotes no Faturamento."
                  
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-----------------------------*
Static Function UE508035(o)
*-----------------------------*

   o:TableStruct("SX6",{"X6_FIL" ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                       ,"X6_DESC1"                                        ,"X6_DESC2"                                       ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{""       ,"MV_EEC0052" ,"N"      ,"Configura como será calculado peso bruto da NFS " ,"sem considerar quebra por lote 1-Por Item da NF" ,"2-Por Nota Fiscal 3-Por Item pedido ",""          ,""          ,"1"         ,""          ,""          ,"S"        ,"S"      })
   
Return NIL