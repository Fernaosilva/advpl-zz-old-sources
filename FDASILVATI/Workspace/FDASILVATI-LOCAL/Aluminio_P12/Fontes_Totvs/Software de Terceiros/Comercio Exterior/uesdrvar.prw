/*
Funcao      : UESDRVAR
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Bruno Akyo Kubagawa - BAK
Data/Hora   : 10/06/2011
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UESDRVAR(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o| UESDRVAR(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)/xxxxxx=Chamado Average
   oUpd:cTitulo    := "Melhoria da rotina de Mensagens"
   oUpd:cDescricao := "Este Update implementa uma melhoria para permitir a inclusão do cadastro de mensagens e exibir somente um campo de texto da mensagem."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UESDRVAR(o)
*-------------------------*
 
   ///////////////////////////
   //Exclusões de dicionário//
   ///////////////////////////
   o:TableStruct("SX3",{"X3_CAMPO"},2)
   o:DelTableData("SX3",{"EE4_VMTEXT"})
  
  
Return nil 