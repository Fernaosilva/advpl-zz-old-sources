#Include 'Protheus.ch'
/*
Funcao      : UI744479
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 29/10/2013 :: 09:22
*/
*------------------------*
User Function UI744479(o)
*------------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UI744479(o)}} }
   oUpd:cTitulo     := "Ajuste na validação do campo 'W2_DESP'"
   oUpd:cDescricao  := "Ajuste na validação do campo 'Despachante' (W2_DESP) para a rotina de Purchase Order (EICPO400) para que o Sistema "+;
                          "não permita a vinculação de um Despachante que possua o mesmo Fornecedor do processo, impactando assim, na geração de "+;
                          "Títulos no módulo Financeiro (SIGAFIN)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI744479(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"                                                                              })
   o:TableData("SX3"  ,{"W2_DESP"   ,'(EMPTY(M->W2_DESP) .OR. ExistCpo("SY5",M->W2_DESP)) .AND. PO420VAL("W2_DESP")'})

Return