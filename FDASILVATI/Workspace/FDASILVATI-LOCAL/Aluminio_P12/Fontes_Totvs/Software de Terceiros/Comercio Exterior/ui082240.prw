/*
Funcao      : UI082240
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização do X2_UNICO da tabela EIH
Autor       : André C. Balieiro
Data/Hora   : 22/07/2010 - 11:10
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI082240(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI082240(o)}} }
   oUpd:cTitulo    := "Ajuste na rotina de desembaraço"
   oUpd:cDescricao := "Este Update implementa um ajuste na rotina de Desembaraço (EICDI500), na pasta D.I o campo Volumes(W6_VOLUMES), onde agora é possível incluir mais de um registro com o mesmo código de embalagem."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf
Return .T.                 

*-------------------------*
Static Function UI082240(o)
*-------------------------*
   ///////////////////////
   //Criação das tabelas//
   ///////////////////////  
   //             "X2_CHAVE","X2_PATH","X2_ARQUIVO"        ,"X2_NOME"      ,"X2_NOMESPA"        ,"X2_NOMEENG"      ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO"   ,"X2_PYME" ,"X2_MODULO"
      o:TableStruct("SX2",{ "X2_CHAVE"  ,"X2_PATH","X2_ARQUIVO"        ,"X2_NOME"      ,"X2_NOMESPA","X2_NOMEENG","X2_ROTINA" ,"X2_MODO" ,"X2_MODOUN","X2_MODOEMP","X2_DELET"  ,"X2_TTS"    ,"X2_UNICO"})
              Aadd(o:aSX2,{"EIH"        ,         ,                    ,               ,            ,            ,            ,          ,           ,            ,""           ,           ,          })

Return NIL