/*
Funcao      : UI089579
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 30/09/2011 - 15h25
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UI089579(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd             := AVUpdate01():New()
   oUpd:aChamados   := { {EIC,{|o|UI089579(o)}} }
   oUpd:cTitulo     := "Criação de Gatilhos dos campos W6_AGENTE e W6_CORRETO"
   oUpd:cDescricao := "Este Update implementa ajustes na rotina de Manutenção de Embarque (EICDI501) de modo que o sistema vincule o fornecedor e loja do Agente e do Corretor a partir de seus respectivos cadastros automaticamente." 

   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UI089579(o)
*-------------------------*

   // SX3  
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"   ,"X3_VALID"                                                                  ,"X3_TRIGGER","X3_F3","X3_WHEN"},2)
   o:TableData("SX3"  ,{"SW6"       ,"W6_FORNECF" ,                                                                            ,            ,""     ,".F."    }  )
   o:TableData("SX3"  ,{"SW6"       ,"W6_LOJAF"   ,                                                                            ,            ,       ,".F."    }  )
   o:TableData("SX3"  ,{"SW6"       ,"W6_FORNECS" ,                                                                            ,            ,""     ,".F."    }  )
   o:TableData("SX3"  ,{"SW6"       ,"W6_LOJAS"   ,                                                                            ,            ,       ,".F."    }  )
   o:TableData("SX3"  ,{"SW6"       ,"W6_AGENTE"  ,                                                                            ,"S"         ,       ,         }  )
   o:TableData("SX3"  ,{"SW6"       ,"W6_CORRETO" ,"DI_VALID() .AND. (EMPTY(M->W6_CORRETO).OR.ExistCpo('SYW',M->W6_CORRETO))"  ,"S"         ,       ,         }  )
   
   
   // SX7
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"       ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                   ,"X7_CONDIC"   ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"W6_AGENTE" ,"002"       ,"SY4->Y4_FORN"   ,"W6_FORNECF","P"      ,"S"      ,"SY4"     ,"1"       ,"xFilial('SY4')+M->W6_AGENTE",""            ,"S"        })
   o:TableData("SX7"  ,{"W6_AGENTE" ,"003"       ,"SY4->Y4_LOJA"   ,"W6_LOJAF"  ,"P"      ,"S"      ,"SY4"     ,"1"       ,"xFilial('SY4')+M->W6_AGENTE",""            ,"S"        })
   
   o:TableData("SX7"  ,{"W6_CORRETO","001"      ,"SYW->YW_FORN"   ,"W6_FORNECS","P"      ,"S"      ,"SYW"     ,"1"       ,"xFilial('SYW')+M->W6_CORRETO",""           ,"S"        })
   o:TableData("SX7"  ,{"W6_CORRETO","002"      ,"SYW->YW_LOJA"   ,"W6_LOJAS"  ,"P"      ,"S"      ,"SYW"     ,"1"       ,"xFilial('SYW')+M->W6_CORRETO",""           ,"S"        })
   
Return Nil