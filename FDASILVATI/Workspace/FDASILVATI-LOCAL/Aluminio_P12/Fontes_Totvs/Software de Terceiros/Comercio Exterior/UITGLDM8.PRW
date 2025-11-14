/*
Funcao      : UITGLDM8
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 10/01/2013 - 16:40
*/
*----------------------*
User Function UITGLDM8(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITGLDM8(o)}} }
   oUpd:cTitulo     := "Alteração do campo YG_FABRICA"
   oUpd:cDescricao  := "Alterado validação do campo YG_FABRICA para que o sistema efetue tratamento de registros bloqueados corretamente."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITGLDM8(o)
*-------------------------*
  
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID" ,"X3_F3" },2)
   o:TableData("SX3"  ,{"YG_FABRICA","Ca200Val()" ,"FABLOJ"})

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VALID" },2)
   o:TableData("SX3"  ,{"YG_FABLOJ","Ca200Val()"})
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"       ,"X7_CDOMIN"  ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                                                                                     ,"X7_CONDIC"                              ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"YG_FABRICA", "001"      , "SA2->A2_NREDUZ","YG_NOMFABR" , "P"     , "S"     , "SA2"    , 1        , 'xFilial("SA2")+M->YG_FABRICA+If(nModulo==17 .Or. nModulo==29,EicRetLoja("M","YG_FABLOJ"),"")',""                                       , "S"       })

Return 