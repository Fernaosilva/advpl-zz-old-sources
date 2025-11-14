#Include "Average.ch"

/*
Funcao      : UITVTCNQ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Permitir a subtração do valor do D1_II do D1_TOTAL
Autor       : Laercio G Souza Jr
Data/Hora   : 23/03/2016 - 09:15
*/
*------------------------*
User Function UITVTCNQ(o)
*------------------------*
	If FindFunction("AVUpdate01")
	   oUpd           := AVUpdate01():New()
	   oUpd:aChamados := { {EIC, {|o| UITVTCNQ(o) }} }
	   oUpd:cTitulo := "Criação de novo parametro para permitir a subtração do valor do II (D1_II) do valor total (D1_TOTAL) na geração da nota de importação"
	   oUpd:cDescricao := "Esta rotina fará a atualização do ambiente para possibilitar a utilização do novo parametro MV_EIC0064 que habilita a subtração do valor do II (D1_II) do valor total do item (D1_TOTAL) na geração da nota fiscal de importação."
	   oUpd:Init(o)
	Else
	   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
	EndIf
Return .T.

*--------------------------*
Static Function UITVTCNQ(o)
*--------------------------*

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"      ,"X6_TIPO","X6_DESCRIC"                                       ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1"                                         ,"X6_DSCSPA1" ,"X6_DSCENG1"  ,"X6_DESC2"           ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI","X6_PYME"})
   o:TableData(  "SX6",{"  "       ,"MV_EIC0064"  ,"L"      ,"Permite a subtração do valor do II (D1_II) do   " ,            ,""          ,"valor total do item (D1_TOTAL). Habilitado (.T.)" ,""           ,""            ,"Desabilitado (.F.)" ,""          ,""          ,".F."        ,".F."        ,".F."        ,"S"        ,"S"      })
Return
