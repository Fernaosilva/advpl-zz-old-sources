/*
Funcao      : UITHDHRM
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 30/04/2013 :: 10:05
*/
*----------------------*
User Function UITHDHRM(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITHDHRM(o)}} }
   oUpd:cTitulo     := "Ajuste no campo 'EIJ_ALUIPI'"
   oUpd:cDescricao  := "Implementado ajuste no campo 'Vlr Uni Esp' (EIJ_ALUIPI) na rotina de Declaração de Importação (EICDI500), " +;
                       "onde concede-se permissão para alterar Tamanho e Decimal do mesmo, sendo possível ajusta-lo conforme necessidade do cliente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITHDHRM(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RESERV"},2)
   o:TableData("SX3"  ,{"EIJ_ALUIPI",TAM+DEC    })
   
Return NIL