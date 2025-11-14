/*
Funcao      : UCTEBR77
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 21/11/2011 - 11:27
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UCTEBR77(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {ECO,{|o|UCTEBR77(o)}} }
   oUpd:cTitulo     := "Alteração do Pergunte MC150"
   oUpd:cDescricao := "Este Update implementa uma melhoria na rotina Mov. Contábil (ECOMC150) com a alteração do pergunte MC150, retirando a validação dos campos Data Inicial? e Data Final? que possibilitará ao usuário informar a data de início e data final corretamente."
// oUpd:aChkFlags  := {{"EECFLAGS","NOVA_ROTINA"},;
//                    {"AVFLAGS" ,"NOVA_ROTINA"}}
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UCTEBR77(o)
*-------------------------*
   
     o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM"  ,"X1_VALID"},1)
     o:TableData("SX1"  ,{"MC150"     ,"03"        ,""        })
     o:TableData("SX1"  ,{"MC150"     ,"04"        ,""        })

Return Nil