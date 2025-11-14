/*
Funcao      : UI091589
Objetivos   : Inclusão da função DI_VALID na validação do campo W6_PESO_BR para cálculo de peso cubado
Autor       : Diogo Felipe dos Santos
Data/Hora   : 08/02/2012 - 16:30
*/
*----------------------*
User Function UI091589(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI091589(o)}} }
   oUpd:cTitulo    := "Cálculo de Taxa Prevista por Peso Cubado"
   oUpd:cDescricao := "Este Update implementa a correção na rotina de Desembaraço, para que o sistema calcule corretamente o valor da taxa prevista por peso cubado, quando a via de transporte for Marítima."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI091589(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_VALID"                    })
   o:TableData("SX3"  ,{"SW6"       ,"49"      ,"W6_PESO_BR",'Positivo() .And. DI_Valid()' })
   
   