#Include 'Protheus.ch'
/*
Funcao      : UETIGOF8
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 24/01/2014 :: 13:27
*/
*----------------------*
User Function UETIGOF8(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETIGOF8(o)}} }
   oUpd:cTitulo     := "Ajustes nos campos EEC_TPDESC e EE7_TPDESC"
   oUpd:cDescricao  := "Efetuado ajuste na validação dos campos 'Tipo Desconto' (EEC_TPDESC e EE7_TPDESC) do Pedido de Exportação " +;
                         "(EECAP100) para que o sistema efetue a correta utilização deste campo, somando ou subtraindo o valor de desconto "+;
                         "concedido no processo."   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETIGOF8(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID"                  ,"X3_VLDUSER"},2)
   o:TableData("SX3"  ,{"EE7_TPDESC","AE100CRIT('EE7_TPDESC')" ,""            })
   o:TableData("SX3"  ,{"EEC_TPDESC","AE100CRIT('EEC_TPDESC')" ,""            })
  
Return NIL