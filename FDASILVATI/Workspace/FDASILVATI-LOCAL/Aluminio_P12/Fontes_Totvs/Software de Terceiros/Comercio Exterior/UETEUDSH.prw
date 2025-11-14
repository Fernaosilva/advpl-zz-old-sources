/*
Funcao      : UETEUDSH
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Ajuste na Consulta Padrão EE6 - Embarcações
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 09/04/2012 - 10h54
*/
*----------------------*
User Function UETEUDSH(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETEUDSH(o)}} }
   oUpd:cTitulo    := "Ajuste na Consulta Padrão EE6 - Embarcações"
   oUpd:cDescricao := "Este Update implementa um ajuste na Consulta Padrão EE6 - Embarcações, que possibilita ao usuário visualizar corretamente as informações do cadastro de Navios(EECAC170A) através da Manutenção de Embarque(EECAE100)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETEUDSH(o)
*-------------------------*
  
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"  ,"XB_DESCSPA" ,"XB_DESCENG"  ,"XB_CONTEM"   ,"XB_WCONTEM"},1)
   o:TableData("SXB"  ,{"EE6"     , "3"     ,"01"    ,"01"       ,             ,             ,              ,"01"          ,            }  )

Return