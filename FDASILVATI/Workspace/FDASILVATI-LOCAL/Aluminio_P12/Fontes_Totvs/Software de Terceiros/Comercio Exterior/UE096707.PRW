/*
Funcao      : UE096707
Objetivos   : Gatilho no campo EEQ_PGT para que, quando não estiver preenchido, apague o conteúdo do campo EEQ_TX
Autor       : Diogo Felipe dos Santos 
Data/Hora   : 13/11/12 - 12:30
*/
*----------------------*
User Function UE096707(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE096707(o)}} }
   oUpd:cTitulo    := "Gatilho no campo EEQ_PGT."
   oUpd:cDescricao := "Foi incluído gatilho no campo 'Dt.Liq.Cont'(EEQ_PGT) para que, ao estornar uma liquidação de adiantamento, sistema apague o conteúdo do campo 'Taxa Cambio' (EEQ_TX)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE096707(o)
*-------------------------*
   
   o:TableStruct("SX7",{"X7_CAMPO" ,"X7_SEQUENC","X7_REGRA"            ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"           ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"EEQ_PGT"  ,"004"       ,"0"                   ,"EEQ_TX"   ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"   ,"S"        }) 
   o:TableData("SX7"  ,{"EEQ_PGT"  ,"005"       ,"M->EEQ_TX*M->EEQ_VL" ,"EEQ_EQVL" ,"P"      ,"N"      ,""        ,"0"       ,""        ,"TYPE('LISEMB')='U'"  ,"S"        })
