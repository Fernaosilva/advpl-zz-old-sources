/*
Funcao      : 
Autor       : Leonardo Brisola Leme Ferreira
Data/Hora   : 24/09/2013 - 10:30
*/
*----------------------*
User Function UE098246(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UE098246(o)}} }
   oUpd:cTitulo    := "Inclusão de Filtro de Processos de Pedido de Exportação por Data Decrescente e Crescente."
   oUpd:cDescricao := "Disponibilização de filtro na rotina de Pedido de Exportação para que, seja possível ajustar os processos por data decrescente e crescente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UE098246(o)
*-------------------------*
   
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                          ,"DESCRICAO"                ,"DESCSPA"                    ,"DESCENG"              ,"PROPRI","F3","NICKNAME","SHOWPESQ"}) 
   o:TableData("SIX"  ,{"EE7"    ,"A"     ,"EE7_FILIAL+DTOS(EE7_DTPROC)"    ,"Dt.Processo (Crescente)"  ,"Fecha Proceso (Creciente)"  ,"Dt.Case (Ascending)"  ,"S"     ,""  ,""        ,"S"       })  
   o:TableData("SIX"  ,{"EE7"    ,"9"     ,"EE7_FILIAL+STR(EE7_KEY,10,0)"   ,"Seq.Ord."                 ,"Sec.Ord."                   ,"Ord. Seq."            ,"S"     ,""  ,""        ,"S"       })  
  