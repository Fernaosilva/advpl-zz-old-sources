#Include 'Protheus.ch'
/*
Funcao      : UETIGX05
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 30/01/2014 :: 16:58
*/
*------------------------*
User Function UETIGX05(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETIGX05(o)}} }
   oUpd:cTitulo     := "Ajuste no X3_WHEN dos campos EEM_NRNF, EEM_SERIE e EEM_DTNF"
   oUpd:cDescricao  := "Efetuado ajuste no X3_WHEN dos campos EEM_NRNF, EEM_SERIE e EEM_DTNF para a rotina de Embarque (EECAE100) no "+;
                          "módulo 'Easy Export Control' (SIGAEEC) para que o usuário possa incluir as Notas Fiscais faturadas referente "+;
                          "ao processo de embarque corrente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETIGX05(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_WHEN"                 })
   o:TableData("SX3"  ,{"EEM_NRNF"  ,"AE101WHEN('EEM_NRNF')" })
   o:TableData("SX3"  ,{"EEM_SERIE" ,"AE101WHEN('EEM_SERIE')"})
   o:TableData("SX3"  ,{"EEM_DTNF"  ,"AE101WHEN('EEM_DTNF')" })
   
Return NIL