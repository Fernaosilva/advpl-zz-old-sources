/*
Funcao      : UETFZPFQ
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 22/10/2012 - 13:59
*/
*----------------------*
User Function UETFZPFQ(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETFZPFQ(o)}} }

   oUpd:cTitulo     := "Ajuste nos campos Y9_SIGLA e Y9_PAIS"
   oUpd:cDescricao  := "Efetuado ajuste nos campos Y9_SIGLA e Y9_PAIS com o objetivo de não permitir alteração "+;
                       "quando o registro estiver vinculado a uma ou mais vias de transportes"
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETFZPFQ(o)
*-------------------------*

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_WHEN"       },2)
   o:TableData("SX3"  ,{"Y9_SIGLA"  ,"CV100VAL(4)"  })
   o:TableData("SX3"  ,{"Y9_PAIS"   ,"CV100VAL(4)"  })
   
Return Nil