#Include 'Protheus.ch'
/*
Funcao      : UITUKDKS
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Guilherme Fernandes Pilan - GFP
Data/Hora   : 01/02/2016 :: 08:29
*/
*----------------------*
User Function UITUKDKS(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o|UITUKDKS(o)}} }
   oUpd:cTitulo     := "Implementação de rateio de despesas na fase de Purchase Order."
   oUpd:cDescricao  := "Implementação de melhoria na rotina de Purchase Order (EICPO400) que possibilita rateio de despesas de Packing, Inland, " +;
                       "Frete, Seguro e Desconto por item do processo. Desta forma é possível obter e transmitir até a fase de Licença de Importação (EICGI400) " +;
                       "os valores de Frete e Seguro informados na fase anterior, que seja proporcional à quantidade do item selecionado do " +;
                       "próprio Purchase Order ou Invoice Antecipada para a Licença de Importação."   
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf
Return .T.

*-------------------------*
Static Function UITUKDKS(o)
*-------------------------*
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"  ,"X3_DESCRIC"    ,"X3_DESCSPA"    ,"X3_DESCENG"    ,"X3_PICTURE"            ,"X3_VALID"                                    ,"X3_USADO"    ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV" ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                    ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW2"       ,"B9"      ,"W2_RAT_POR" ,"C"      ,1           ,0           ,"Rateado Por","Rateado Por","Rateado Por","Rateado Por"   ,"Rateado Por"   ,"Rateado Por"   ,"@!"                    ,"Pertence('123')"                             ,TODOS_MODULOS ,"'1'"       ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,"1=Peso;2=Preco;3=Quantidade",""          ,""          ,""          ,"PO400When('W2_RAT_POR')",""         ,""         ,"3"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW2"       ,"BA"      ,"W2_SEGINC"  ,"C"      ,1           ,0           ,"Seg. Incl." ,"Seg. Incl." ,"Seg. Incl." ,"Seguro Incluso","Seguro Incluso","Seguro Incluso","@!"                    ,"Pertence('12') .AND. PO420VAL('W2_SEGURIN')" ,TODOS_MODULOS ,"'2'"       ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,"1=Sim;2=Nao"                ,""          ,""          ,""          ,"PO400When('W2_SEGINC')",""         ,""         ,"3"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW2"       ,"BB"      ,"W2_SEGURIN" ,"N"      ,15          ,2           ,"Seguro"     ,"Seguro"     ,"Seguro"     ,"Seguro"        ,"Seguro"        ,"Seguro"        ,"@E 999,999,999,999.99" ,"PO420VAL('W2_SEGURIN')"                      ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,"PO400When('W2_SEGURIN')",""         ,""         ,"3"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{"SW3"       ,"61"      ,"W3_FRETE"   ,"N"      ,15          ,2           ,"Frete"      ,"Frete"      ,"Frete"      ,"Frete"         ,"Frete"         ,"Frete"         ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW3"       ,"62"      ,"W3_SEGURO"  ,"N"      ,15          ,2           ,"Seguro"     ,"Seguro"     ,"Seguro"     ,"Seguro"        ,"Seguro"        ,"Seguro"        ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW3"       ,"63"      ,"W3_INLAND"  ,"N"      ,15          ,2           ,"Inland"     ,"Inland"     ,"Inland"     ,"Inland"        ,"Inland"        ,"Inland"        ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW3"       ,"64"      ,"W3_DESCONT" ,"N"      ,15          ,2           ,"Desconto"   ,"Desconto"   ,"Desconto"   ,"Desconto"      ,"Desconto"      ,"Desconto"      ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW3"       ,"65"      ,"W3_PACKING" ,"N"      ,15          ,2           ,"Packing"    ,"Packing"    ,"Packing"    ,"Packing"       ,"Packing"       ,"Packing"       ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{"EW5"       ,"19"      ,"EW5_FRETE"  ,"N"      ,15          ,2           ,"Frete"      ,"Frete"      ,"Frete"      ,"Frete"         ,"Frete"         ,"Frete"         ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EW5"       ,"20"      ,"EW5_SEGURO" ,"N"      ,15          ,2           ,"Seguro"     ,"Seguro"     ,"Seguro"     ,"Seguro"        ,"Seguro"        ,"Seguro"        ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EW5"       ,"21"      ,"EW5_INLAND" ,"N"      ,15          ,2           ,"Inland"     ,"Inland"     ,"Inland"     ,"Inland"        ,"Inland"        ,"Inland"        ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EW5"       ,"22"      ,"EW5_DESCON" ,"N"      ,15          ,2           ,"Desconto"   ,"Desconto"   ,"Desconto"   ,"Desconto"      ,"Desconto"      ,"Desconto"      ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EW5"       ,"23"      ,"EW5_PACKIN" ,"N"      ,15          ,2           ,"Packing"    ,"Packing"    ,"Packing"    ,"Packing"       ,"Packing"       ,"Packing"       ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{"SW4"       ,"80"      ,"W4_SEGURO"  ,"N"      ,15          ,2           ,"Seguro"     ,"Seguro"     ,"Seguro"     ,"Seguro"        ,"Seguro"        ,"Seguro"        ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,"GI400When('W4_SEGURO')"       ,""         ,""         ,"3"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW4"       ,"81"      ,"W4_SEGINC"  ,"C"      ,1           ,0           ,"Seg. Incl." ,"Seg. Incl." ,"Seg. Incl." ,"Seguro Incluso","Seguro Incluso","Seguro Incluso","@!"                    ,"Pertence('12')"                              ,TODOS_MODULOS ,"'2'"       ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,"1=Sim;2=Nao"                ,""          ,""          ,""          ,"GI400When('W4_SEGINC')",""         ,""         ,"3"        ,""       ,            ,           ,           ,            ,           ,         })

   o:TableData("SX3"  ,{"SW5"       ,"56"      ,"W5_FRETE"   ,"N"      ,15          ,2           ,"Frete"      ,"Frete"      ,"Frete"      ,"Frete"         ,"Frete"         ,"Frete"         ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,".F."    ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW5"       ,"57"      ,"W5_SEGURO"  ,"N"      ,15          ,2           ,"Seguro"     ,"Seguro"     ,"Seguro"     ,"Seguro"        ,"Seguro"        ,"Seguro"        ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,".F."    ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW5"       ,"58"      ,"W5_INLAND"  ,"N"      ,15          ,2           ,"Inland"     ,"Inland"     ,"Inland"     ,"Inland"        ,"Inland"        ,"Inland"        ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,".F."    ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW5"       ,"59"      ,"W5_DESCONT" ,"N"      ,15          ,2           ,"Desconto"   ,"Desconto"   ,"Desconto"   ,"Desconto"      ,"Desconto"      ,"Desconto"      ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,".F."    ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW5"       ,"60"      ,"W5_PACKING" ,"N"      ,15          ,2           ,"Packing"    ,"Packing"    ,"Packing"    ,"Packing"       ,"Packing"       ,"Packing"       ,"@E 999,999,999,999.99" ,"Positivo()"                                  ,TODOS_MODULOS ,""          ,""     ,0         ,TAM+DEC     ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                           ,""          ,""          ,""          ,".F."    ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })

   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID"              ,"X3_WHEN"                 },2)
   o:TableData("SX3"  ,{"W2_FREINC"  ,                        ,"PO400When('W2_FREINC')"  })
   o:TableData("SX3"  ,{"W2_FRETEIN" ,                        ,"PO400When('W2_FRETEIN')" })
   o:TableData("SX3"  ,{"W2_INLAND"  ,"PO420VAL('W2_INLAND')" ,"PO400When('W2_INLAND')"  })
   o:TableData("SX3"  ,{"W2_DESCONT" ,"PO420VAL('W2_DESCONT')","PO400When('W2_DESCONT')" })
   o:TableData("SX3"  ,{"W2_PACKING" ,"PO420VAL('W2_PACKING')","PO400When('W2_PACKING')" })
   o:TableData("SX3"  ,{"W4_FREINC"  ,                        ,"GI400When('W4_FREINC')"  })
   o:TableData("SX3"  ,{"W4_FRETEIN" ,                        ,"GI400When('W4_FRETEIN')" })
   o:TableData("SX3"  ,{"W4_INLAND"  ,                        ,"GI400When('W4_INLAND')"  })
   o:TableData("SX3"  ,{"W4_DESCONT" ,                        ,"GI400When('W4_DESCONT')" })
   o:TableData("SX3"  ,{"W4_PACKING" ,                        ,"GI400When('W4_PACKING')" }) 
   
   o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_WHEN" },2)
   o:TableData("SX3"  ,{"EW4_FRETEI"  ,".F."     })
   o:TableData("SX3"  ,{"EW4_SEGURO"  ,".F."     })
   o:TableData("SX3"  ,{"EW4_INLAND"  ,".F."     })
   o:TableData("SX3"  ,{"EW4_PACKIN"  ,".F."     })
   o:TableData("SX3"  ,{"EW4_DESCON"  ,".F."     })
   o:TableData("SX3"  ,{"EW4_FREINC"  ,".F."     })
   o:TableData("SX3"  ,{"EW4_SEGINC"  ,".F."     })
   o:TableData("SX3"  ,{"EW4_RATPOR"  ,".F."     })
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"         ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"})
   o:TableData("SX7"  ,{"W2_SEGINC" ,"001"       ,"PO400REL('TOTAL')","W2_FOB_GER","P"      ,"N"      ,""       ,""        ,""        ,""         ,"S"        })
   o:TableData("SX7"  ,{"W2_SEGURIN","001"       ,"PO400REL('TOTAL')","W2_FOB_GER","P"      ,"N"      ,""       ,""        ,""        ,""         ,"S"        })
   
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                     })
   o:TableData("HELP"   ,{"PO400SGNEG","Valor do Seguro não pode ser negativo."  })
   
   o:TableData("HELP"   ,{"W2_RAT_POR","Opção de rateio de despesa."  })
   o:TableData("HELP"   ,{"W2_SEGINC" ,"Seguro Incluso?"              })
   o:TableData("HELP"   ,{"W2_SEGURIN","Valor de seguro do processo." })
   o:TableData("HELP"   ,{"W3_FRETE"  ,"Valor de frete rateado."      })
   o:TableData("HELP"   ,{"W3_SEGURO" ,"Valor de seguro rateado."     })
   o:TableData("HELP"   ,{"W3_INLAND" ,"Valor Inland rateado."        })
   o:TableData("HELP"   ,{"W3_DESCONT","Valor de desconto rateado."   })
   o:TableData("HELP"   ,{"W3_PACKING","Valor Packing rateado."       })
   o:TableData("HELP"   ,{"EW5_FRETE" ,"Valor de frete rateado."      })
   o:TableData("HELP"   ,{"EW5_SEGURO","Valor de seguro rateado."     })
   o:TableData("HELP"   ,{"EW5_INLAND","Valor Inland rateado."        })
   o:TableData("HELP"   ,{"EW5_DESCON","Valor de desconto rateado."   })
   o:TableData("HELP"   ,{"EW5_PACKIN","Valor Packing rateado."       })
   o:TableData("HELP"   ,{"W4_SEGINC" ,"Seguro Incluso?"              })
   o:TableData("HELP"   ,{"W4_SEGURO" ,"Valor de seguro do processo." })
   o:TableData("HELP"   ,{"W5_FRETE"  ,"Valor de frete rateado."      })
   o:TableData("HELP"   ,{"W5_SEGURO" ,"Valor de seguro rateado."     })
   o:TableData("HELP"   ,{"W5_INLAND" ,"Valor Inland rateado."        })
   o:TableData("HELP"   ,{"W5_DESCONT","Valor de desconto rateado."   })
   o:TableData("HELP"   ,{"W5_PACKING","Valor Packing rateado."       })
   
Return NIL