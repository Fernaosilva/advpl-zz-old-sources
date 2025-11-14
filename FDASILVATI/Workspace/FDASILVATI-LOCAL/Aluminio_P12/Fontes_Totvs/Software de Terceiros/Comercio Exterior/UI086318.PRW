/*
Funcao      : UI086318
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : INCLUSÃO DA TABELA EJ9 - DES MERCOSUL
Autor       : TDF - TAMIRES DAGLIO FERREIRA
Data/Hora   : 01/12/11
Revisao     : 16/05/12 - Nilson César C. Filho - 09:30hs
Obs.        : alteração em tamanho de campos (EJ9_ADICAO,EJ9_HAWB e EJ9_QTDCER)
              alteração de When dos campos (EIJ_DEMERC e W6_DEMERCO)
*/

*-----------------------*
User Function UI086318(o)
*-----------------------*
If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EIC,{|o|UI086318(o)}} }
   oUpd:cTitulo    := "Inclusão da tabela EJ9 – Des Mercosul"
   oUpd:cDescricao := "Este Update implementa uma melhoria no módulo de Importação (SIGAEIC) na rotina Manutenção do Desembaraço (EICDI502) com a inclusão da tabela EJ9 – Des Mercosul, permitindo que na capa do desembaraço seja informado mais de um número de DE no campo DE Mercosul (W6_DEMERCO) e nas adições do desembaraço seja informado mais de um número de DE no campo DE Mercosul (EIJ_DEMERC). Desta forma é possível enviar mais de uma DE Mercosul por capa ou por adição, tratamento que já é aceito pelo SISCOMEX."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.")
EndIf 

Return .T.                 

*-------------------------*
Static Function UI086318(o)
*-------------------------*
   /////////////////////////
   //Criação da tabela EJ9//
   /////////////////////////  
   
   o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"          ,"X2_NOMESPA"      ,"X2_NOMEENG"          ,"X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO"                                  ,"X2_PYME","X2_MODULO"})
   o:TableData("SX2"  ,{"EJ9"     ,"\DATA\" ,"EJ9"+SM0->M0_CODIGO+"0" ,"DEs Mercosul"     ,"DEs Mercosul"    ,"DEs Mercosul"        ,""         ,"E"      ,0         ,""      ,"EJ9_FILIAL+EJ9_HAWB+EJ9_ADICAO+EJ9_DEMERC" ,"S"      , 17        })
   
   ///////////////////////////////////////                                         	
   //Criação de Indice para a tabela EJ9//
   ///////////////////////////////////////
    
   o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                      ,"DESCRICAO"                     ,"DESCSPA"                        ,"DESCENG"                        ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"  ,{"EJ9"    ,"1"     ,"EJ9_FILIAL+EJ9_HAWB+EJ9_ADICAO+EJ9_DEMERC"  ,"Processo + Adicao + DE"        ,"Processo + Adicao + DE"         ,"Processo + Adicao + DE"         ,"S"      ,""   ,""         ,"S"        })
   
   ////////////////////////////////////////////
   //Alteração dos Campos da tabela EIJ e SW6//                                                                                                                    
   ////////////////////////////////////////////  
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_WHEN"})
   o:TableData("SX3"  ,{"EIJ"       ,"EIJ_REINIC",".F."    })
   o:TableData("SX3"  ,{"EIJ"       ,"EIJ_REFINA",".F."    })
   o:TableData("SX3"  ,{"EIJ"       ,"EIJ_PAISEM",".F."    })
   o:TableData("SX3"  ,{"EIJ"       ,"EIJ_DICERT",".F."    })
   o:TableData("SX3"  ,{"EIJ"       ,"EIJ_ITDICE",".F."    })
   o:TableData("SX3"  ,{"EIJ"       ,"EIJ_QTDCER",".F."    })    	
   o:TableData("SX3"  ,{"SW6"       ,"W6_REINIC" ,".F."    })
   o:TableData("SX3"  ,{"SW6"       ,"W6_REFINAL",".F."    })
      
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_F3","X3_WHEN"                                              })
   o:TableData("SX3"  ,{"EIJ"       ,"EIJ_DEMERC", "EIF" ,"!(M->W6_TIPODES $ '02,03,05')"                        })
   o:TableData("SX3"  ,{"SW6"       ,"W6_DEMERCO", "EIF" ,"DI400ENC(1) .And. !(M->W6_TIPODES $ '16,17,20,21,22')"})
         
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_USADO" })
   o:TableData  ("SX3",{"SW6"       ,"W6_DEMERCO",EIC_USADO  })
   o:TableData  ("SX3",{"SW6"       ,"W6_REINIC" ,EIC_USADO  })
   o:TableData  ("SX3",{"SW6"       ,"W6_REFINAL",EIC_USADO  })
   
   ////////////////////////////////////
   //Criação dos Campos da tabela EJ9//                                                                                                                    
   ////////////////////////////////////  
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA"     ,"X3_TITENG"        ,"X3_DESCRIC"                   ,"X3_DESCSPA"                   ,"X3_DESCENG"                   ,"X3_PICTURE"          ,"X3_VALID"      ,"X3_USADO"       ,"X3_RELACAO"                        ,"X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"            ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EJ9"       ,"01"      ,"EJ9_FILIAL" ,"C"      ,2           ,0           ,"Filial"        ,"Sucursal"      ,"Branch Offic"     ,"Filial do Sistema"            ,"Sucursal del Sistema"         ,"Brach Office"                 ,"@!"                  ,""              ,TODOS_MODULOS    ,""                                  ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""                   ,""         ,""         ,""         ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EJ9"       ,"02"      ,"EJ9_HAWB"   ,"C"      ,17          ,0           ,"Processo"      ,"Proceso"       ,"Process"          ,"Processo"                     ,"Proceso"                      ,"Process"                      ,"@!"                  ,""              ,TODOS_MODULOS    ,'DI500GrvCpoVisual("EJ9_HAWB")'     ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""                   ,""         ,""         ,""         ,"N"      ,            ,           ,"S"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EJ9"       ,"03"      ,"EJ9_ADICAO" ,"C"      ,3           ,0           ,"No.Adicao"     ,"Nro. Adicion"  ,"Addition No."     ,"No. da Adicao da D.I."        ,"Nro. de Adicion de D.I."      ,"I.S. Addition Number"         ,"@!"                  ,""              ,TODOS_MODULOS    ,'DI500GrvCpoVisual("EJ9_ADICAO")'   ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"S"        ,"V"        ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""                   ,""         ,""         ,""         ,"N"      ,            ,           ,"S"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EJ9"       ,"04"      ,"EJ9_DEMERC" ,"C"      ,16          ,0           ,"DE Mercosul"   ,"De Mercorsur"  ,"Mercorsul DE"     ,"DE Mercosul"                  ,"DE Mercosur"                  ,"Mercosul DE"                  ,"@!"                  ,"DI_VAL_EIJ()"  ,TODOS_MODULOS    ,""                                  ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""                   ,""         ,""         ,""         ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })
   o:TableData("SX3"  ,{"EJ9"       ,"05"      ,"EJ9_REINIC" ,"C"      ,4           ,0           ,"RE Inicial"    ,"RE Inicial"    ,"Ini.RE"           ,"RE Inicial"                   ,"RE Inicial"                   ,"Ini.RE"                       ,"@!"                  ,"DI_VAL_EIJ()"  ,TODOS_MODULOS    ,""                                  ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""                   ,""         ,""         ,""         ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })   
   o:TableData("SX3"  ,{"EJ9"       ,"06"      ,"EJ9_REFINA" ,"C"      ,4           ,0           ,"RE Final"      ,"RE Final"      ,"Final RE"         ,"RE Final"                     ,"RE Final"                     ,"Final RE"                     ,"@!"                  ,"DI_VAL_EIJ()"  ,TODOS_MODULOS    ,""                                  ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""                   ,""         ,""         ,""         ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })   
   o:TableData("SX3"  ,{"EJ9"       ,"07"      ,"EJ9_PAISEM" ,"C"      ,3           ,0           ,"Pais Emissor"  ,"Pais emisor"   ,"Issuer Cntr"      ,"Pais emissor certificado"     ,"Pais emisor certificado"      ,"Issue Country Certificat."    ,"@!"                  ,"DI_VAL_EIJ()"  ,TODOS_MODULOS    ,""                                  ,"SYA"  ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"DI_VAL_EIJ(,,.F.,)" ,""         ,""         ,""         ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })    
   o:TableData("SX3"  ,{"EJ9"       ,"08"      ,"EJ9_DICERT" ,"C"      ,16          ,0           ,"DI Certific."  ,"DI Certific."  ,"Certif.DI"        ,"DI Certificado Mercosul"      ,"DI Certificado Mercosur"      ,"Mercosul Certificate DI"      ,"@!"                  ,"DI_VAL_EIJ()"  ,TODOS_MODULOS    ,""                                  ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"DI_VAL_EIJ(,,.F.,)" ,""         ,""         ,""         ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })    
   o:TableData("SX3"  ,{"EJ9"       ,"09"      ,"EJ9_ITDICE" ,"C"      ,4           ,0           ,"Item da DI"    ,"Item de DI"    ,"DI Item"          ,"Item da DI do Certificado"    ,"Item de DI del Certific."     ,"Certificate DI Item"          ,"@!"                  ,"DI_VAL_EIJ()"  ,TODOS_MODULOS    ,""                                  ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"DI_VAL_EIJ(,,.F.,)" ,""         ,""         ,""         ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })    
   o:TableData("SX3"  ,{"EJ9"       ,"10"      ,"EJ9_QTDCER" ,"N"      ,15          ,5           ,"Quantidade"    ,"Cantidad"      ,"Quantity"         ,"Quantidade do item da DI"     ,"Cantidad del item de DI"      ,"DI Item Quantity"             ,"@E 999,999,999.99999","DI_VAL_EIJ()"  ,TODOS_MODULOS    ,""                                  ,""     ,1         ,TAM+DEC+OBRIGAT,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,"DI_VAL_EIJ(,,.F.,)" ,""         ,""         ,""         ,"N"      ,            ,           ,"N"        ,"N"         ,"N"        ,         })

      
   ///////////////////////////////////
   //Carregamento do Help de Campos //                                                                                                                                                                                                                                                                                                                   
   ///////////////////////////////////                                                                                                                                                                                                            
   
   Aadd(o:aHelpProb,{"EJ9_FILIAL",{"Filial do Sistema"}}) 
   Aadd(o:aHelpSol ,{"EJ9_FILIAL",{"Filial do Sistema"}})
   
   Aadd(o:aHelpProb,{"EJ9_HAWB",{"Número do Processo"}}) 
   Aadd(o:aHelpSol ,{"EJ9_HAWB",{"Número do Processo"}})
                                        
   Aadd(o:aHelpProb,{"EJ9_ADICAO",{"Número da Adição"}}) 
   Aadd(o:aHelpSol ,{"EJ9_ADICAO",{"Número da Adição"}})  
   
   Aadd(o:aHelpProb,{"EJ9_DEMERC",{"DE Mercosul"}}) 
   Aadd(o:aHelpSol ,{"EJ9_DEMERC",{"DE Mercosul"}})
   
   Aadd(o:aHelpProb,{"EJ9_REINIC",{"RE Inicial"}}) 
   Aadd(o:aHelpSol ,{"EJ9_REINIC",{"RE Inicial"}})
   
   Aadd(o:aHelpProb,{"EJ9_REFINA",{"RE Final"}}) 
   Aadd(o:aHelpSol ,{"EJ9_REFINA",{"RE Final"}}) 
   
   Aadd(o:aHelpProb,{"EJ9_PAISEM",{"País Emissor"}}) 
   Aadd(o:aHelpSol ,{"EJ9_PAISEM",{"País Emissor"}})
   
   Aadd(o:aHelpProb,{"EJ9_DICERT",{"DI Certific"}}) 
   Aadd(o:aHelpSol ,{"EJ9_DICERT",{"DI Certific"}})
   
   Aadd(o:aHelpProb,{"EJ9_ITDICE",{"Item da DI"}}) 
   Aadd(o:aHelpSol ,{"EJ9_ITDICE",{"Item da DI"}})
   
   Aadd(o:aHelpProb,{"EJ9_QTDCER",{"Quantidade"}}) 
   Aadd(o:aHelpSol ,{"EJ9_QTDCER",{"Quantidade"}})    
   										   																																  				       
Return NIL
