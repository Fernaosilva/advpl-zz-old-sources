/*
Funcao      : UE736360
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UE736360(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE736360(o)}} }
   oUpd:cTitulo    := "Alteração do valid do campo EE9_GPCOD Cod Grupo"
   oUpd:cDescricao := "Este Update implementa a melhoria na rotina do 'Embarque' (EECAE100) para que o sistema realize a correta vinculação entre o itens do embarque e um grupo de produtos devidamente cadastrados , para tal se fez necessária a alteração da validadção do campo 'Cod. Grupo' (EE9_GPCOD)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE736360(o)
*-------------------------*
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_VALID"})
   o:TableData(  "SX3",{"EE9"       ,"EE9_GPCOD",'ae100crit("EE9_GPCOD")'})
Return