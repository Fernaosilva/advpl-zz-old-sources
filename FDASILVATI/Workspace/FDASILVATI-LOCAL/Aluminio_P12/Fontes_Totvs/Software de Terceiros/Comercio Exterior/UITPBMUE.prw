/*
Funcao      : UITPBMUE
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 25/04/2014 :: 16:10
*/
*----------------------*
User Function UITPBMUE(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITPBMUE(o)}} }
   oUpd:cTitulo     := "Criação de Helps para a rotina de Purchase Order"
   oUpd:cDescricao  := "Criação de Helps para a rotina de Purchase Order (EICPO400) para que sejam utilizados "+;
                       "nas validações de modificação dos processos, quando estes possuírem Lis e/ou Embarques vinculados."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITPBMUE(o)
*-------------------------*
  
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                           ,"SOLUCAO"                                              })
   o:TableData("HELP"   ,{"AVG0005383","Condição não pode ser Alterada - P.O.   possui embarque vinculado." ,"Para efetuar tal alteração, favor estor-nar embarque."})
   o:TableData("HELP"   ,{"AVG0005384","Condição não pode ser Alterada, pois    P.O. possui L.I."           ,"Para efetuar tal alteração, favor estor-nar L.I."     })
   
Return NIL