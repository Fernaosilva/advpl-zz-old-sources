/*
Funcao      : UI737272
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Flavio D. Ricardo
Data/Hora   : 18/11/2011 as 10:45hs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI737272(o)//Nao retire o parametro. No lugar de M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO) e no lugar de xxxxxx = Chamado Average
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI737272(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Atualização do campo WN_FORNECE"
   oUpd:cDescricao := "Este Update implementa a inclusão do campo Fornecedor(WN_FORNECE) ao grupo de campo Cliente/Fornecedor, onde o campo Fornecedor(WN_FORNECE) mantém a mesma configuração dos demais campos do grupo."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI737272(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_CAMPO"  , "X3_GRPSXG"},2)
   o:TableData("SX3"  ,{"WN_FORNECE", "001" })
   
   
Return 