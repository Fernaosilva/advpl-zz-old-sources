/*
Funcao      : UETEWJXM
Objetivos   : Atualização de dicionários e helps
Autor       : Diogo Felipe dos Santos
Data/Hora   : 
*/

User Function UETEWJXM(o)

If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o| UETEWJXM(o)}} }
   oUpd:cTitulo    := "Alteração dos gatilhos dos campos da Rotina de Importadores/Clientes/Pedido/Câmbio"
   oUpd:cDescricao := "Este Update implementa a melhoria nas rotinas de 'Import./Clientes' (EECAC100.PRW), 'Pedido de Exportação (EECAP100)' e 'Manutenção de Câmbio' (EECAF200.PRW) para que os Gatilhos de Taxa e Valor preencham corretamente os valores com as suas devidas conversões."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf

Return .T.

Static Function UETEWJXM(o)

Local cTexto := ""


   //Alteração de Gatilho
   o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC","X7_REGRA"                                                                                    ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"                                ,"X7_PROPRI"},1)
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"001"       ,'BUSCATAXA(EEC->EEC_MOEDA,M->EEQ_PGT)'                                                        ,'EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsEmb")="L" .And. lIsEmb = .T.'    ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"002"       ,'BuscaTaxa(Posicione("EXJ",1,xFilial("EXJ")+SA1->A1_COD+SA1->A1_LOJA,"EXJ_MOEDA"),M->EEQ_PGT)','EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("cTipoCad")="C" .AND. cTipoCad="I"'  ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"003"       ,'BUSCATAXA(EE7->EE7_MOEDA,M->EEQ_PGT)'                                                        ,'EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsPed")="L" .AND. lIsPed = .T.'    ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"004"       ,'M->EEQ_TX*M->EEQ_VL'                                                                         ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'TYPE("LISEMB")="U"'                       ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"005"       ,'M->EEQ_TX*IF(Type("nTotFFC")="N",nTotFFC,M->EEQ_VLFCAM)'                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'TYPE("LISEMB")<>"U" .AND. LISEMB'         ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"006"       ,"0"                                                                                           ,"EEQ_TX"    ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"                        ,"S"        }  ) 
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"007"       ,"0"                                                                                           ,"EEQ_EQVL"  ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"                        ,"S"        }  ) 
   o:TableData("SX7"  ,{"EEQ_TX"     ,"001"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,                                           ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_TX"     ,"002"       ,"M->EEQ_TX*M->EEQ_VLFCAM"                                                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'lFinanciamento'                           ,"S"        }  )  
   o:TableData("SX7"  ,{"EEQ_TX"     ,"003"       ,"0"                                                                                           ,"EEQ_EQVL"  ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_TX)"                         ,"S"        }  ) 
   o:TableData("SX7"  ,{"EEQ_VL"     ,"001"       ,"M->EEQ_VL-M->EEQ_DESCON"                                                                     ,'EEQ_VM_REC','P'      ,'N'      ,          ,          ,          ,'!lFinanciamento'                          ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_VL"     ,"002"       ,"M->EEQ_TX*M->EEQ_VL"                                                                         ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsEmb")="U" .and. !lFinanciamento' ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_DESCON" ,"001"       ,"M->EEQ_VL-M->EEQ_DESCON"                                                                     ,'EEQ_VM_REC','P'      ,'N'      ,          ,          ,          ,'Type("lTelaVincula")="U".Or.lTelaVincula' ,"S"        }  )
   
Return cTexto