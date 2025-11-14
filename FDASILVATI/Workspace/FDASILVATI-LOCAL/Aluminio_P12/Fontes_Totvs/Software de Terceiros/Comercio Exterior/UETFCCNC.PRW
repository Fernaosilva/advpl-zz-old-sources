/*
Funcao      : UETFCCNC
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Inclusão de índice na tabela de Unidade de Medida
Autor       : Diogo Felipe dos Santos
Data/Hora   : 29/05/2012 - 17:10
*/
*--------------------------*
User Function UETFCCNC(o)
*--------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETFCCNC(o)}} }
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*----------------------------*
Static Function UETFCCNC(o)
*----------------------------*

   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                 ,"DESCRICAO"      ,"DESCSPA"        ,"DESCENG"      ,"PROPRI"})    
   o:TableData("SIX"  ,{"SAH"   ,"3"     ,"AH_FILIAL+AH_COD_SIS"  ,"Codigo Siscomex","Codigo Siscomex","Siscomex Code","S"     }) 
   
   