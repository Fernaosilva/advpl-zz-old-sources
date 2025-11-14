/*
Funcao      : UI057695
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Consulta padrao EOD
Autor       : Tamires Daglio Ferreira - TDF	
Data/Hora   : 12/04/2011 
Revisao     : Guilherme Fernandes Pilan - GFP
Data/Hora   : 02/10/2012 - 14:13
Obs.        : Ajuste no filtro para que o mesmo apenas exiba a Origem/Destino correta.
*/

*----------------------*
User Function UI057695(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI057695(o)}} }
   oUpd:cTitulo    := "Alteração na Consulta Padrão EOD" 
   oUpd:cDescricao := "Este Update implementa uma correção nas propriedades da Consulta Padrão – EOD, na rotina Purchase Order (EICPO400) com o objetivo de filtrar as informações trazidas pela consulta, permitindo assim correto funcionamento da mesma."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI057695(o)
*-------------------------*
 
   ///////////////////////////////
   //Criação de Consultas Padrão//
   ///////////////////////////////
   //           "XB_ALIAS" ,"XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"  ,"XB_DESCSPA"   ,"XB_DESCENG"   ,"XB_CONTEM"                                                                               ,"XB_WCONTEM"
   Aadd(o:aSXB,{ "EOD"     , "6"      ,"01"     ,""          ,""           ,""             ,""             ,"SYR->YR_VIA = M->W2_TIPO_EM .AND. !EMPTY(SYR->YR_PAIS_OR) .AND. SYR->YR_PAIS_OR <> '105'", ""         })
   

Return NIL
