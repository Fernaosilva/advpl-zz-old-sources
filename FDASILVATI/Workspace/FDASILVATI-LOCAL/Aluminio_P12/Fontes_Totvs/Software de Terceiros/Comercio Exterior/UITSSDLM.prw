#Include 'Protheus.ch'
/*
Funcao      : UITSSDLM 
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários
Autor       : Marcos Roberto Ramos Cavini Filho - MCF
Data/Hora   : 27/06/2015 - 08:20
*/
*----------------------*
User Function UITSSDLM(o)	
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UITSSDLM(o)}} }
   oUpd:cTitulo     := "Alteração do relacionamentos da tabela SYE com as tabelas SW2, SW6 e SW9"
   oUpd:cDescricao  := "Criação do update para alterar os relacionamentos da tabela SYE com as tabelas SW2, SW6 e SW9." 
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITSSDLM(o)
*-------------------------*
  
  o:TableStruct("SX9",{"X9_DOM","X9_IDENT"  ,"X9_CDOM" ,"X9_EXPDOM"        ,"X9_EXPCDOM"      ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR"})
  o:TableData  ("SX9",{"SYE"   ,"001"       ,"SW2"     ,"YE_MOEDA"         ,"W2_MOEDA"        ,"S"        ,"1"        ,"N"         ,""          ,"N"        ,"N"        ,           ,           })
  o:TableData  ("SX9",{"SYE"   ,"002"       ,"SW6"     ,"YE_MOEDA"         ,"W6_FREMOED"      ,"S"        ,"1"        ,"N"         ,""          ,"N"        ,"N"        ,           ,           })
  o:TableData  ("SX9",{"SYE"   ,"003"       ,"SW6"     ,"YE_MOEDA"         ,"W6_SEGMOED"      ,"S"        ,"1"        ,"N"         ,""          ,"N"        ,"N"        ,           ,           })
  o:TableData  ("SX9",{"SYE"   ,"004"       ,"SW9"     ,"YE_MOEDA"         ,"W9_MOE_FOB"      ,"S"        ,"1"        ,"N"         ,""          ,"N"        ,"N"        ,           ,           })
	
Return NIL
