/*
Funcao      : UETGRTTN
Autor       : Diogo Felipe dos Santos 
Data/Hora   : 19/02/13 - 17:55
*/
*----------------------*
User Function UETGRTTN(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETGRTTN(o)}} }
   oUpd:cTitulo    := "Inclusão de Filtro de Processos de Embarque por Data Decrescente."
   oUpd:cDescricao := "Disponibilização de filtro na rotina de Embarque (EECAE100) para que, seja possível ajustar os processos por data decrescente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETGRTTN(o)
*-------------------------*
   
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                          ,"DESCRICAO"                ,"DESCSPA"                    ,"DESCENG"              ,"PROPRI","F3","NICKNAME","SHOWPESQ"}) 
   o:TableData("SIX"  ,{"EEC"    ,"2"     ,"EEC_FILIAL+DTOS(EEC_DTPROC)"    ,"Dt.Processo (Crescente)"  ,"Fecha Proceso (Creciente)"  ,"Dt.Case (Ascending)"  ,"S"     ,""  ,""        ,"S"       })
   o:TableData("SIX"  ,{"EEC"    ,"D"     ,"EEC_FILIAL+STR(EEC_VLNFC,10,0)" ,"Dt.Processo (Decrescente)","Fecha Proceso (Decreciente)","Dt.Case (Descending)" ,"S"     ,""  ,""        ,"S"       })
                                                                                                                 
  