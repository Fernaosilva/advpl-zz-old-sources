/*
Funcao      : UETSTGLI
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Nilson César
Data/Hora   : 21/07/2015 - 08:30 hrs
Revisao     : 
Obs.        : 
*/
*----------------------*
User Function UETSTGLI(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o|UETSTGLI(o)}} }
   oUpd:cTitulo    := "Câmbio de exportação a pagar com movimento no exterior"
   oUpd:cDescricao := "Disponibilização dos campos 'Moeda Bco'(EEQ_MOEBCO), 'Paridade'(EEQ_PRINBC) e 'Vlr.Moed.Bco'(EEQ_VLMBCO) na rotina de câmbio de exportação a pagar com movimento no exterior."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UETSTGLI(o)
*-------------------------*

 
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE"           ,"X3_VALID"                                  ,"X3_USADO" ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"       ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"              ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EEQ"       ,"A6"      ,"EEQ_MOEBCO","C"      ,3           ,0           ,"Moeda Bco."  ,"Moeda Bco."  ,"Moeda Bco."   ,"Moeda do Banco"           ,"Moeda do Banco"           ,"Moeda do Banco"           ,"@!"                   ,"AF200Valid('EEQ_MOEBCO')"                  ,TODOS_AVG  ,""          ,""     ,0         ,ORDEM+USO         ,""        ,""          ,""         ,"S"        ,"V"        ,"V"         ,""          ,""          ,""       ,""          ,""          ,""          ,"AF200W('EEQ_MOEBCO')" ,""         ,""         ,"4"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EEQ"       ,"A7"      ,"EEQ_PRINBC","N"      ,15          ,6           ,"Paridade IxB","Paridade IxB","Paridade IxB" ,"Paridade Invoice x Banco" ,"Paridade Invoice x Banco" ,"Paridade Invoice x Banco" ,"@E 99,999,999.999999" ,"POSITIVO() .and. AF200Valid('EEQ_PRINBC')" ,TODOS_AVG  ,""          ,""     ,0         ,TAM+DEC+ORDEM+USO ,""        ,""          ,""         ,"S"        ,"A"        ,"V"         ,""          ,""          ,""       ,""          ,""          ,""          ,"AF200W('EEQ_PRINBC')" ,""         ,""         ,"4"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EEQ"       ,"A8"      ,"EEQ_VLMBCO","N"      ,15          ,2           ,"Vlr.Moed.Bco","Vlr.Moed.Bco","Vlr.Moed.Bco" ,"Valor na moeda do banco"  ,"Valor na moeda do banco"  ,"Valor na moeda do banco"  ,"@E 999,999,999,999.99","POSITIVO() .and. AF200Valid('EEQ_VLMBCO')" ,TODOS_AVG  ,""          ,""     ,0         ,TAM+DEC+ORDEM+USO ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"AF200W('EEQ_VLMBCO')" ,""         ,""         ,"4"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_WHEN"              },2)
   o:TableData("SX3"  ,{"EEQ_SOL"     ,"AF200W('EEQ_SOL')"      })
   o:TableData("SX3"  ,{"EEQ_DTNEGO"  ,"AF200W('EEQ_DTNEGO')"   })
   o:TableData("SX3"  ,{"EEQ_PGT"     ,"AF200W('EEQ_PGT')"      })
   o:TableData("SX3"  ,{"EEQ_TX"      ,"AF200W('EEQ_TX')"       })
   o:TableData("SX3"  ,{"EEQ_EQVL"    ,"AF200W('EEQ_EQVL')"     })
   o:TableData("SX3"  ,{"EEQ_DTCE"    ,"AF200W('EEQ_DTCE')"     })
   
   o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_VALID"               },2)
   o:TableData("SX3"  ,{"EEQ_MODAL"   ,"AF200VALID('EEQ_MODAL')"  })   
   o:TableData("SX3"  ,{"EEQ_DTCE"    ,"AF200VALID('EEQ_DTCE')"   })

   o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC","X7_REGRA"                                                                                    ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"                                ,"X7_PROPRI"},1)
   o:TableData("SX7"  ,{"EEQ_BCOEXT" ,"001"       ,'BCOAGE(M->EEQ_BCOEXT)'                                                                       ,            ,         ,         ,          ,          ,          ,                                           ,           }  )

   o:TableData("SX7"  ,{"EEQ_PGT"    ,"001"       ,'BUSCATAXA(EEC->EEC_MOEDA,M->EEQ_PGT)'                                                        ,'EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsEmb")="L" .And. lIsEmb = .T.'    ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"002"       ,'BuscaTaxa(Posicione("EXJ",1,xFilial("EXJ")+SA1->A1_COD+SA1->A1_LOJA,"EXJ_MOEDA"),M->EEQ_PGT)','EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("cTipoCad")="C" .AND. cTipoCad="I"'  ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"003"       ,'BUSCATAXA(EE7->EE7_MOEDA,M->EEQ_PGT)'                                                        ,'EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsPed")="L" .AND. lIsPed = .T.'    ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"004"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'TYPE("LISEMB")="U"'                       ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"005"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'TYPE("LISEMB")<>"U" .AND. LISEMB'         ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"006"       ,"0"                                                                                           ,"EEQ_TX"    ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"                        ,"S"        }  ) 
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"007"       ,"0"                                                                                           ,"EEQ_EQVL"  ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"                        ,"S"        }  ) 

   o:TableStruct("SX5",{"X5_FILIAL"     ,"X5_TABELA","X5_CHAVE","X5_DESCRI"                                ,"X5_DESCSPA"                                ,"X5_DESCENG"                                }) 
   o:TableData(  "SX5",{xFilial("SX5")  ,"YC"       , "R     " ,"Câmbio com Movimento em banco no Exterior","Câmbio com Movimento em banco no Exterior" ,"Câmbio com Movimento em banco no Exterior" }) 
 
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                                                                        ,"SOLUCAO"})
   o:TableData(  "HELP" ,{"EEQ_MOEBCO",'Moeda do banco no exterior no qual haverá a movimentação financeira relativo à invoice.'                         ,       ""})//633104
                                       
   o:TableData(  "HELP" ,{"EEQ_PRINBC",'Paridade entre a moeda da invoice e a moeda do banco no exterior selecionado para a movimentação financeira. '+;            
                                       'É necessário informar esta paridade manualmente quando a moeda da invoice divergir da moeda do banco pelo'+; 
                                       'fato desta taxa ser negociada entre as partes. Desta forma o sistema poderá obter o valor da invoice na moeda'+;
                                       'do banco.'                                                                                                       ,""       })//633106
                                       
   o:TableData(  "HELP" ,{"EEQ_VLMBCO",'Valor da invoice na moeda do banco no exterior conforme a paridade.'                                             ,""       })//633107
 
Return     
//Return cTexto - Pode ser retornado texto para o log do update.