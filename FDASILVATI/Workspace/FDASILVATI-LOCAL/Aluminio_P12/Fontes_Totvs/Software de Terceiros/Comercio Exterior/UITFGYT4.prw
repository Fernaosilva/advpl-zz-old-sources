#include 'totvs.ch'
#include "average.ch"
#include "EEC.CH" 

/*
Funcao      : UITFGYT4
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : 
Data/Hora   : 
Revisao     : 
Obs.        : 
*/

*----------------------*
User Function UITFGYT4(o)
*----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UITFGYT4(o)}}}
   oUpd:aDados    := { {|o| CargaEJC(o)},{|o| CargaSJB(o)} }      //NCF - 17/01/2012 - Ajuste na carga padrão
   oUpd:cTitulo   := "DAI - Declaração Amazonense de Importação"
   oUpd:cDescricao:= " Implementada melhoria na rotina de Importadores adicionando uma nova funcionalidade denominada Matriz de Tributação." + CHR(10) + CHR(13) + ;
                     " Tambem foi implementada melhoria na rotina de Manutenção do Desembaraço adicionando uma nova funcionalidade denominada DAI (Declaração Amazonense de  Importação)." + CHR(10) + CHR(13) + ;
                     " Ambas para clientes que atuam na Zona Franca de Manaus, com base no Decreto Estadual nº 32.128/2012. Essas duas novas funcionalidades têm como objetivo gerar um arquivo com extensão XML, para que o mesmo seja importado manualmente no site do Sefaz." + CHR(10) + CHR(13) + ;
                     " O arquivo de Matriz de Tributação contem todas as matrizes de tributação vinculado ao importador e da DAI contem todas as informações necessárias do seu processo de importação."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Trade-Easy.") 
EndIf
Return .T.                 

*-------------------------*
Static Function UITFGYT4(o)
*-------------------------*
Local aTpDec := {}
Local i

   o:TableStruct("SX3" ,{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO"  ,"X3_DECIMAL" ,"X3_TITULO"   ,"X3_DESCRIC"             ,"X3_PICTURE"    ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                                             ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"   ,{"SYZ"        ,"04"       ,"YZ_POSIPI"  ,"C"       ,10            ,0            ,"Pos.IPI/NCM" ,"Pos.IPI/NCM"            ,"@R 9999.99.99" ,""          ,EIC_USADO   ,""               ,"SYD"   ,1          ,TAM+DEC         ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })    
   
   o:TableStruct("HELP" ,{"NOME"       ,"PROBLEMA"                                  })
   o:TableData("HELP"   ,{"YZ_POSIPI"  ,"NCM"                                       })

   o:TableStruct("SIX" ,{"INDICE" ,"ORDEM" ,"CHAVE"                                  ,"DESCRICAO"                                  ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"   ,{"EJB"    ,"1"     ,"EJB_FILIAL + EJB_IMPORT + EJB_CODMAT"   ,"Importador + Codigo Matriz de Tributacao"   , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"   ,{"EJB"    ,"2"     ,"EJB_FILIAL + EJB_CODMAT"                ,"Codigo Matriz de Tributacao"                , ""      , ""  , ""        , "S"      }) 

   o:TableStruct("SX2" ,{"X2_CHAVE","X2_PATH","X2_ARQUIVO"                ,"X2_NOME"                   ,"X2_ROTINA" ,"X2_MODO","X2_DELET" ,"X2_TTS" ,"X2_UNICO"                             ,"X2_PYME" ,"X2_MODULO"})
   o:TableData("SX2"   ,{"EJB"     ,"\Data\" , "EJB"+SM0->M0_CODIGO+"0"   ,"Matriz de Tributação"      ,""          ,"C"      ,0          ,""       ,"EJB_FILIAL + EJB_IMPORT + EJB_CODMAT" ,"S"       ,17         })

   o:TableStruct("SX3" ,{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO"                   ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_DESCRIC"                                ,"X3_PICTURE"    ,"X3_VALID"                                                 ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                                              ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN"                  ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"   ,{"EJB"        ,"01"       ,"EJB_FILIAL" ,"C"       ,02                             ,0            ,"Filial"       ,"Filial"                                    ,""              ,""                                                         ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""           ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJB"        ,"02"       ,"EJB_CODMAT" ,"C"       ,10                             ,0            ,"Cod Matriz"   ,"Codigo da Matriz"                          ,"9999999999"    ,"MAT100Valid('CODMAT')"                                    ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,""                                                                     ,""             ,""            ,""           ,"INCLUI"                   ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJB"        ,"03"       ,"EJB_IMPORT" ,"C"       ,02                             ,0            ,"Importador"   ,"Importador da Matriz"                      ,""              ,""                                                         ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""           ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJB"        ,"04"       ,"EJB_ATIVO"  ,"C"       ,01                             ,0            ,"Ativo?"       ,"Ativo ou Inativo"                          ,""              ,""                                                         ,EIC_USADO   ,"1"              ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""           ,""          ,"1=Ativo;2=Inativo"                                                    ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJB"        ,"05"       ,"EJB_PRDSUF" ,"C"       ,11                             ,0            ,"Cod Produto"  ,"Codigo Produto Suframa"                    ,""              ,"ExistCpo('SYZ')"                                          ,EIC_USADO   ,""               ,"SYZ002",0          ,""              ,""         ,"S"          ,""          ,"S"         ,""          ,""          ,""           ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJB"        ,"06"       ,"EJB_NCM"    ,"C"       ,10                             ,0            ,"NCM"          ,"NCM do Produto Suframa"                    ,"@R 9999.99.99" ,""                                                         ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""           ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJB"        ,"07"       ,"EJB_DESTIN" ,"C"       ,02                             ,0            ,"Destinacao"   ,"Destinação"                                ,"99"            ,"MAT100VldSX5('ZT','EJB') .And. MAT100Valid('CODTRIBUTA')" ,EIC_USADO   ,""               ,"ZT"    ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"   ,{"EJB"        ,"08"       ,"EJB_UTILIZ" ,"C"       ,02                             ,0            ,"Utilizacao"   ,"Utilização"                                ,"99"            ,"MAT100VldSX5('ZU','EJB')"                                 ,EIC_USADO   ,""               ,"ZU"    ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })      
   o:TableData("SX3"   ,{"EJB"        ,"09"       ,"EJB_CODTRI" ,"C"       ,04                             ,0            ,"Cod Tributa"  ,"Codigo Tributação"                         ,""              ,"If(!Empty(M->EJB_CODTRI),ExistCpo('EJC').And.MAT100Valid('CODTRIBUTA'),.T.)"          ,EIC_USADO   ,""               ,"EJC"   ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })      
   o:TableData("SX3"   ,{"EJB"        ,"10"       ,"EJB_NUMDEC" ,"C"       ,09                             ,0            ,"Dec.Conces."  ,"Decreto concessivo"                        ,"999999999"     ,""                                                         ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })      
   o:TableData("SX3"   ,{"EJB"        ,"11"       ,"EJB_TPDOC"  ,"C"       ,01                             ,0            ,"Doc.Conces."  ,"Documento concessivo"                      ,""              ,""                                                         ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,"1=Laudo Técnico;2=Ato Declaratório;3=Certificado de Credenciamento"   ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })         
   o:TableData("SX3"   ,{"EJB"        ,"12"       ,"EJB_NUMDOC" ,"C"       ,09                             ,0            ,"Num Doc Con"  ,"Número do documento concessivo"            ,"999999999"     ,""                                                         ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })         
   o:TableData("SX3"   ,{"EJB"        ,"13"       ,"EJB_DTINI"  ,"D"       ,08                             ,0            ,"Dt Ini Ben"   ,"Data inicial do benefício"                 ,""              ,"MAT100Valid('DATA')"                                      ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })         
   o:TableData("SX3"   ,{"EJB"        ,"14"       ,"EJB_DTFIM"  ,"D"       ,08                             ,0            ,"Vig Benefic"  ,"Vigência do benefício"                     ,""              ,"MAT100Valid('DATA')"                                      ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"          ,""          ,""                                                                     ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })         
   o:TableData("SX3"   ,{"EJB"        ,"15"       ,"EJB_COEFIC" ,"C"       ,01                             ,0            ,"Coeficiente?" ,"Coeficiente utilizado"                     ,""              ,""                                                         ,EIC_USADO   ,"1"              ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""           ,""          ,"1=Coefeciente Normal;2=Optante - Lei 2.826"                           ,""             ,""            ,""           ,""                         ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })      
   
   o:TableStruct("HELP" ,{"NOME"       ,"PROBLEMA"                                  })
   o:TableData("HELP"   ,{"EJB_FILIAL" ,"Filial"                                    })
   o:TableData("HELP"   ,{"EJB_CODMAT" ,"Codigo da Matriz"                          })
   o:TableData("HELP"   ,{"EJB_IMPORT" ,"Importador da Matriz"                      })
   o:TableData("HELP"   ,{"EJB_ATIVO"  ,"Ativo ou Inativo"                          })
   o:TableData("HELP"   ,{"EJB_PRDSUF" ,"Codigo SUFRAMA do Produto a ser fabricado" })
   o:TableData("HELP"   ,{"EJB_NCM"    ,"NCM do Produto a ser fabricado"            })
   o:TableData("HELP"   ,{"EJB_DESTIN" ,"Destinação"                                })
   o:TableData("HELP"   ,{"EJB_UTILIZ" ,"Utilização"                                })
   o:TableData("HELP"   ,{"EJB_CODTRI" ,"Codigo Tributação"                         })
   o:TableData("HELP"   ,{"EJB_NUMDEC" ,"Decreto concessivo"                        })
   o:TableData("HELP"   ,{"EJB_TPDOC"  ,"Documento concessivo"                      })
   o:TableData("HELP"   ,{"EJB_NUMDOC" ,"Número do documento concessivo"            })
   o:TableData("HELP"   ,{"EJB_DTINI"  ,"Data inicial do benefício"                 })
   o:TableData("HELP"   ,{"EJB_DTFIM"  ,"Vigência do benefício"                     })
   o:TableData("HELP"   ,{"EJB_COEFIC" ,"Coeficiente que será utilizado, normal ou optante pela Lei 2.826" })
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"       ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"               ,"X7_CONDIC"           ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"EJB_PRDSUF","001"       ,"SYZ->YZ_POSIPI" ,"EJB_NCM","P"      ,"S"      ,"SYZ"     ,"1"       ,"xFilial()+M->EJB_PRDSUF","!Empty(M->EJB_PRDSUF)","S"        })

   o:TableStruct("SIX" ,{"INDICE" ,"ORDEM" ,"CHAVE"                    ,"DESCRICAO"         ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"   ,{"EJC"    ,"1"     ,"EJC_FILIAL + EJC_CODTRI"  ,"Codigo Tributacao" , ""      , ""  , ""        , "S"      })

   o:TableStruct("SX2" ,{"X2_CHAVE","X2_PATH","X2_ARQUIVO"                ,"X2_NOME"                   ,"X2_ROTINA" ,"X2_MODO","X2_DELET" ,"X2_TTS" ,"X2_UNICO"                           ,"X2_PYME" ,"X2_MODULO"})
   o:TableData("SX2"   ,{"EJC"     ,"\Data\" , "EJC"+SM0->M0_CODIGO+"0"   ,"Cadastro de Tributos SUFRAMA"    ,""          ,"C"      ,0          ,""       ,"EJC_FILIAL + EJC_CODTRI"            ,"S"       ,17         })

   o:TableStruct("SX3" ,{"X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO"  ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_DESCRIC"            ,"X3_PICTURE"    ,"X3_VALID"                  ,"X3_USADO"        ,"X3_RELACAO"                          ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX"                                                             ,"X3_CBOXSPA"   ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"   ,{"EJC"        ,"01"       ,"EJC_FILIAL" ,"C"       ,02            ,0            ,"Filial"       ,"Filial"                ,""              ,""                          ,NAO_USADO         ,""                                    ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""                                                                     ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJC"        ,"02"       ,"EJC_CODTRI" ,"C"       ,04            ,0            ,"Cod Tributa"  ,"Codigo da Tributação"  ,""              ,""                          ,EIC_USADO         ,""                                    ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,"Ç"         ,""          ,""                                                                     ,""             ,""            ,""           ,"INCLUI"  ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJC"        ,"03"       ,"EJC_DESCRI" ,"M"       ,60            ,0            ,"Descrição"    ,"Descrição"             ,""              ,""                          ,EIC_USADO         ,""                                    ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,"A"         ,"R"         ,""          ,""          ,""                                                                     ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,"N"     ,            ,           ,           ,            ,           ,         }) //NCF - 17/01/2013
   o:TableData("SX3"   ,{"EJC"        ,"04"       ,"EJC_DESTIN" ,"C"       ,02            ,0            ,"Destinacao"   ,"Destinação"            ,"99"            ,"MAT100VldSX5('ZT','EJC')"  ,EIC_USADO         ,""                                    ,"ZT"    ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                                                     ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })      
   o:TableData("SX3"   ,{"EJC"        ,"05"       ,"EJC_COFNOR" ,"N"       ,09            ,6            ,"Coef Normal"  ,"Coefeciente Normal"    ,"@E 99.999999"  ,""                          ,EIC_USADO         ,""                                    ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                                                     ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJC"        ,"06"       ,"EJC_COFLEI" ,"N"       ,09            ,6            ,"Coef Lei2826" ,"Optante - Lei 2.826"   ,"@E 99.999999"  ,""                          ,EIC_USADO         ,""                                    ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                                                     ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJC"        ,"07"       ,"EJC_ALIQUO" ,"N"       ,06            ,2            ,"Alíquota %"   ,"Alíquota %"            ,"@E 999.99"     ,""                          ,EIC_USADO         ,""                                    ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                                                     ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJC"        ,"08"       ,"EJC_REDUCA" ,"N"       ,06            ,2            ,"Redução %"    ,"Redução %"             ,"@E 999.99"     ,""                          ,EIC_USADO         ,""                                    ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                                                     ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"   ,{"EJC"        ,"09"       ,"EJC_MVA"    ,"N"       ,06            ,2            ,"MVA %"        ,"MVA %"                 ,"@E 999.99"     ,""                          ,EIC_USADO         ,""                                    ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                                                     ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })      
   
   o:TableStruct("HELP" ,{"NOME"       ,"PROBLEMA"                                                         })
   o:TableData("HELP"   ,{"EJC_FILIAL" ,"Filial"                                                           })
   o:TableData("HELP"   ,{"EJC_CODTRI" ,"Codigo da Tributação"                                             })
   o:TableData("HELP"   ,{"EJC_DESCRI" ,"Descrição"                                                        })
   o:TableData("HELP"   ,{"EJC_DESTIN" ,"Destinação"                                                       })
   o:TableData("HELP"   ,{"EJC_COFNOR" ,"Coef. Multipl. Normal"                                            })
   o:TableData("HELP"   ,{"EJC_COFLEI" ,"Coef. Multipl. Optante pela Lei 2.826"                            })
   o:TableData("HELP"   ,{"EJC_ALIQUO" ,"Alíquota %"                                                       })
   o:TableData("HELP"   ,{"EJC_REDUCA" ,"Redução %"                                                        })
   o:TableData("HELP"   ,{"EJC_MVA"    ,"MVA %"                                                            })
   
   o:TableData("MENU",{"SIGAEIC","EICTRI100",{"Atualizações","Cadastros"},"EIYZ100",{"Tributos SUFRAMA","Tributos SUFRAMA","Tributos SUFRAMA"},"1" ,{"EJC"},"xxxxxxxxxx","0"  })

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                         ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"EJC"     , "1"     ,"01"    ,"DB"       ,"Codigo de Tributação","Codigo de Tributação","Codigo de Tributação","EJC"                               ,            })
   o:TableData("SXB"  ,{"EJC"     , "2"     ,"01"    ,"01"       ,"Codigo de Tributação","Codigo de Tributação","Codigo de Tributação",""                                  ,            })
   o:TableData("SXB"  ,{"EJC"     , "4"     ,"01"    ,"01"       ,"Codigo de Tributação","Codigo de Tributação","Codigo de Tributação","EJC_CODTRI"                        ,            })
   o:TableData("SXB"  ,{"EJC"     , "4"     ,"01"    ,"02"       ,"Destinação"          ,"Destinação"          ,"Destinação"          ,"EJC_DESTIN"                        ,            })
   o:TableData("SXB"  ,{"EJC"     , "4"     ,"01"    ,"03"       ,"Descrição"           ,"Descrição"           ,"Descrição"           ,"EJC_DESCRI"                        ,            })
   o:TableData("SXB"  ,{"EJC"     , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"EJC->EJC_CODTRI"                   ,            })
   
   o:TableStruct("SX5",{"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI"                                            ,"X5_DESCSPA"                                            ,"X5_DESCENG"    })
   o:TableData("SX5"  ,{""         ,"00"       ,"ZT"      ,"Destinação"                                           ,"Destino"                                               ,"Destination"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"01"      ,"Uso e Consumo"                                        ,"Uso y Consumo"                                         ,"Use and Consumption"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"02"      ,"Ativo Permanente aplicado no processo produtivo"      ,"Los activos utilizados en el proceso de producción"    ,"Assets used in the production process"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"03"      ,"Ativo Permanente não aplicado no processo produtivo"  ,"Los activos no utilizados en el proceso de producción" ,"Assets not used in the production process"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"04"      ,"Comercialização"                                      ,"Comercialización"                                      ,"Commercialization"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"05"      ,"Industrialização"                                     ,"Industrialización"                                     ,"Industrialization"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"06"      ,"Corredor de Importação"                               ,"Las importaciones Runner"                              ,"Runner Imports"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"07"      ,"PEXPAM"                                               ,"PEXPAM"                                                ,"PEXPAM"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"08"      ,"Petrobrás"                                            ,"Petrobrás"                                             ,"Petrobrás"})
   o:TableData("SX5"  ,{""         ,"ZT"       ,"09"      ,"Outras"                                               ,"Otro"                                                  ,"Other"})

   o:TableStruct("SX5",{"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI"           ,"X5_DESCSPA"                ,"X5_DESCENG"    })
   o:TableData("SX5"  ,{""         ,"00"       ,"ZU"      ,"Utilização"          ,"Utilizar"                  ,"Use"})
   o:TableData("SX5"  ,{""         ,"ZU"       ,"00"      ,"Não se aplica"       ,"No es aplicable"           ,"Not applicable"})
   o:TableData("SX5"  ,{""         ,"ZU"       ,"01"      ,"Bens de Informática" ,"Productos de informática"  ,"Computer Goods"})
   o:TableData("SX5"  ,{""         ,"ZU"       ,"02"      ,"Bens Intermediários" ,"Los Bienes Intermedios"    ,"Intermediate Goods"})
   o:TableData("SX5"  ,{""         ,"ZU"       ,"03"      ,"Bens Finais"         ,"Productos Terminados"      ,"Finished Goods"})

   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                                         ,"X6_DSCSPA" ,"X6_DSCENG"    ,"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_MTVERSA" ,"C"      ,"Versão do XSD para a Matriz de Tributação do"                       ,""          ,""             ," Importador no SIGAEIC."        ,""          ,""          ,""        ,""          ,""          ,""          ,""          ,""          ,""         ,""       })

   o:TableStruct("SIX" ,{"INDICE" ,"ORDEM" ,"CHAVE"                                                              ,"DESCRICAO"                                     ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ"})
   o:TableData("SIX"   ,{"EJD"    ,"1"     ,"EJD_FILIAL + EJD_INTEG + EJD_SERVIC + EJD_STATUS + EJD_CHAVE + EJD_ARQUIV"   ,"Integ + Servico + Status + Chave + Arquivo"    , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"   ,{"EJD"    ,"2"     ,"EJD_FILIAL + EJD_INTEG + EJD_CHAVE + EJD_ARQUIV"                             ,"Integ + Chave + Arquivo"                       , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"   ,{"EJD"    ,"3"     ,"EJD_FILIAL + EJD_INTEG + EJD_ID"                                             ,"Integ + Id"                                    , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"   ,{"EWQ"    ,"1"     ,"EWQ_FILIAL + EWQ_USER + EWQ_ROTORI + EWQ_PARAM"                              ,"Usuário + Origem + Parâmetro"                  , ""      , ""  , ""        , "S"      })
   o:TableData("SIX"   ,{"EWQ"    ,"2"     ,"EWQ_FILIAL + EWQ_ROTORI + EWQ_PARAM"                                         ,"Origem + Parâmetro"                            , ""      , ""  , ""        , "S"      })

   o:TableStruct("SX2" ,{"X2_CHAVE","X2_PATH","X2_ARQUIVO"       ,"X2_NOME"                                     ,"X2_ROTINA" ,"X2_MODO","X2_DELET" ,"X2_TTS" ,"X2_UNICO"                                        ,"X2_PYME" ,"X2_MODULO"})
   o:TableData("SX2"   ,{"EJD"     ,"\Data\" , "EJD"+SM0->M0_CODIGO+"0"   ,"Integ. Declaração Amazonense"                ,""          ,"E"      ,0          ,""       ,"EJD_FILIAL + EJD_SERVIC + EJD_ARQUIV"            ,"S"       ,17         })
   o:TableData("SX2"   ,{"EWQ"     ,"\Data\" , "EWQ"+SM0->M0_CODIGO+"0"   ,"Parâmetros - Módulos Easy"                   ,""          ,"E"      ,""         , ""      ,"EWQ_FILIAL + EWQ_USER + EWQ_ROTORI + EWQ_PARAM"  ,"N"       ,17         })

   //////////////////////
   //Criação dos Campos//                                                                                                                    
   //////////////////////  
   o:TableStruct("SX3" ,{"X3_ARQUIVO"  ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO"          ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_DESCRIC"              ,"X3_PICTURE"      ,"X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO"     ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"     ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA"   ,"X3_CBOXENG"   ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"   ,{"EJD"        ,"01"       ,"EJD_FILIAL" ,"C"       ,2                      ,0            ,"Filial"       ,"Filial"                  ,""                ,""          ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"02"       ,"EJD_INTEG"  ,"C"       ,3                      ,0            ,"Integracao"   ,"Integracao"              ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"03"       ,"EJD_SERVIC" ,"C"       ,3                      ,0            ,"Servico"      ,"Servico"                 ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"04"       ,"EJD_STATUS" ,"C"       ,3                      ,0            ,"Status"       ,"Status"                  ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"N"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"05"       ,"EJD_ARQUIV" ,"C"       ,50                     ,0            ,"Arquivo"      ,"Arquivo"                 ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"06"       ,"EJD_USERGE" ,"C"       ,25                     ,0            ,"Usuario Ger." ,"Usuario geracao"         ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"07"       ,"EJD_DATAGE" ,"D"       ,8                      ,0            ,"Data da Ger." ,"Data da geracao"         ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"08"       ,"EJD_HORAGE" ,"C"       ,8                      ,0            ,"Hora da Ger." ,"Hora da geracao"         ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"09"       ,"EJD_USEREN" ,"C"       ,25                     ,0            ,"Usuario Env." ,"Usuario envio"           ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"10"       ,"EJD_DATAEN" ,"D"       ,8                      ,0            ,"Data do Env." ,"Data do envio"           ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"11"       ,"EJD_HORAEN" ,"C"       ,8                      ,0            ,"Hora do Env." ,"Hora do envio"           ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"12"       ,"EJD_USERCA" ,"C"       ,25                     ,0            ,"Usuario Can." ,"Usuario do cancelamento" ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"13"       ,"EJD_DATACA" ,"D"       ,8                      ,0            ,"Data do Can." ,"Data do cancelamento"    ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"14"       ,"EJD_HORACA" ,"C"       ,8                      ,0            ,"Hora do Can." ,"Hora do cancelamento"    ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"15"       ,"EJD_USERPR" ,"C"       ,25                     ,0            ,"Usuario Prc." ,"Usuario do processamento",""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"16"       ,"EJD_DATAPR" ,"D"       ,8                      ,0            ,"Data do Prc." ,"Data do processamento"   ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"17"       ,"EJD_HORAPR" ,"C"       ,8                      ,0            ,"Hora do Prc." ,"Hora do processamento"   ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"18"       ,"EJD_CHAVE"  ,"C"       ,20                     ,0            ,"Chave"        ,"Chave"                   ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EJD"        ,"19"       ,"EJD_RETIFI" ,"C"       ,1                      ,0            ,"Retificacao"  ,"Retificacao"             ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })    
   o:TableData("SX3"   ,{"EJD"        ,"20"       ,"EJD_DI_NUM" ,"C"       ,10                     ,0            ,"No. da DI"    ,"No. da DI"               ,"@R 99/9999999-9" ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })    
   o:TableData("SX3"   ,{"EJD"        ,"21"       ,"EJD_INSCRI" ,"C"       ,15                     ,0            ,"No.Recibo"    ,"No. do recibo"           ,""                ,""          ,EIC_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })    
   o:TableData("SX3"   ,{"EJD"        ,"22"       ,"EJD_ID"     ,"C"       ,14                     ,0            ,"Id interno"   ,"Id interno XSD"          ,""                ,""          ,NAO_USADO   ,""               ,""      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""        ,""             ,""            ,""           ,""        ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })    

   o:TableData("SX3"   ,{"EWQ"        ,"01"       ,"EWQ_FILIAL" ,"C"       ,2                      ,0            ,"Filial"       ,"Filial do sistema"     ,""                ,""          ,TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "N" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   o:TableData("SX3"   ,{"EWQ"        ,"02"       ,"EWQ_USER"   ,"C"       ,25                     ,0            ,"Usuário Ger." ,"Usuário geração"       ,""                ,""          ,TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   o:TableData("SX3"   ,{"EWQ"        ,"03"       ,"EWQ_ROTORI" ,"C"       ,10                     ,0            ,"Origem"       ,"Origem"                ,""                ,""          ,TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   o:TableData("SX3"   ,{"EWQ"        ,"04"       ,"EWQ_PARAM"  ,"C"       ,20                     ,0            ,"Parâmetro"    ,"Parâmetro"             ,""                ,""          ,TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   o:TableData("SX3"   ,{"EWQ"        ,"05"       ,"EWQ_TIPO"   ,"C"       ,1                      ,0            ,"Tipo"         ,"Tipo"                  ,""                ,""          ,TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})
   o:TableData("SX3"   ,{"EWQ"        ,"06"       ,"EWQ_XCONT"  ,"C"       ,200                    ,0            ,"Conteúdo"     ,"Conteúdo"              ,""                ,""          ,TODOS_AVG , "" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})

   o:TableData("SX3"   ,{"SJB"        ,"04"       ,"JB_CODERP"  ,"C"       ,2                      ,0            ,"Cod ERP"      ,"Codigo do ERP"         ,""                ,""                                            ,EIC_USADO ,"" , "" , "1" , ""                 , "" , "" , "" , "S" , "A" , "R" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "S" , "" , "" , "N" , "N" , "N" , ""})   
   o:TableData("SX3"   ,{"SW8"        ,           ,"W8_CODMAT"  ,"C"       ,10                     ,0            ,"Cod Matriz"   ,"Codigo da Matriz"      ,"9999999999"      ,"ExistCpo('EJB',M->W6_IMPORT+M->W8_CODMAT,1)" ,EIC_USADO ,""               ,"EJB"      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""      ,""             ,""            ,""           ,""  ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"SW1"        ,           ,"W1_CODMAT"  ,"C"       ,10                     ,0            ,"Cod Matriz"   ,"Codigo da Matriz"      ,"9999999999"      ,"ExistCpo('EJB',M->W1_CODMAT,2)"              ,EIC_USADO ,""               ,"EJB"      ,0          ,""              ,""         ,""           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""      ,""             ,""            ,""           ,""  ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"EIJ"        ,           ,"EIJ_CODMAT" ,"C"       ,10                     ,0            ,"Cod Matriz"   ,"Codigo da Matriz"      ,"9999999999"      ,"ExistCpo('EJB',M->W6_IMPORT+M->EIJ_CODMAT,1)",EIC_USADO ,""               ,"EJB"      ,0          ,""              ,""         ,""           ,""          ,"S"         ,"V"         ,""          ,""          ,""          ,""      ,""             ,""            ,""           ,""  ,""          ,""          ,"1"            ,""      ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"   ,{"SYT"        ,           ,"YT_CODMUN"  ,"C"       ,5                      ,0            ,"Codigo IBGE"  ,"Cod.municipio IBGE"    ,""                ,"VldCodMun()"                                 ,EIC_USADO ,"", "CC2SYT", 0, "", "", "", "", "S", "A", "R", "", "", "", "", "", "", "", "", "", "", "S", "", "", "N", "N", "N", ""})
  
   o:TableStruct("SX3" ,{"X3_CAMPO"   ,"X3_USADO"},2)
   o:TableData("SX3"   ,{"YA_SISEXP"  ,BASICO_AVG})
   
   o:TableStruct("SX6",{"X6_FIL"   ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                                             ,"X6_DSCSPA" ,"X6_DSCENG"    ,"X6_DESC1"                       ,"X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{"  "       ,"MV_DAIVERS" ,"C"      ,"Versão do XSD para a Declaração de Amazonense de"                       ,""          ,""             ," Importação no SIGAEIC."        ,""          ,""          ,""        ,""          ,""          ,""          ,""          ,""          ,""         ,""       })

   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                         })
   o:TableData("HELP"   ,{"EJD_FILIAL","Filial"                           })
   o:TableData("HELP"   ,{"EJD_INTEG" ,"Integracao"                       })
   o:TableData("HELP"   ,{"EJD_SERVIC","Servicos"                         })
   o:TableData("HELP"   ,{"EJD_STATUS","Status do arquivo integrado."     })
   o:TableData("HELP"   ,{"EJD_ARQUIV","Arquivo Integrado."               })
   o:TableData("HELP"   ,{"EJD_USERGE","Usuario geracao."                 })
   o:TableData("HELP"   ,{"EJD_DATAGE","Data da geracao do arq."          })
   o:TableData("HELP"   ,{"EJD_HORAGE","Hora da geracao do arq."          })
   o:TableData("HELP"   ,{"EJD_USEREN","Usuario Envio."                   })
   o:TableData("HELP"   ,{"EJD_DATAEN","Data do envio do arq."            })
   o:TableData("HELP"   ,{"EJD_HORAEN","Hora do envio do arq."            })
   o:TableData("HELP"   ,{"EJD_USERCA","Usuario Cancelamento."            })
   o:TableData("HELP"   ,{"EJD_DATACA","Data do cancelamento do arq."     })
   o:TableData("HELP"   ,{"EJD_HORACA","Hora do cancelamento do arq."     })
   o:TableData("HELP"   ,{"EJD_USERPR","Usuario Processamento."           })
   o:TableData("HELP"   ,{"EJD_DATAPR","Data do processamento do arq."    })
   o:TableData("HELP"   ,{"EJD_HORAPR","Hora do processamento do arq."    })
   o:TableData("HELP"   ,{"EJD_CHAVE" ,"Chave"                            })
   o:TableData("HELP"   ,{"EJD_RETIFI","Retificacao"                      })
   o:TableData("HELP"   ,{"EJD_DI_NUM","No. da DI"                        })
   o:TableData("HELP"   ,{"EJD_INSCRI","No. do recibo de entrega da DI via internet" })
   o:TableData("HELP"   ,{"EJD_ID"    ,"Id interno XSD"                   })

   o:TableData("HELP"   ,{"EWQ_FILIAL","Filial do sistema"})
   o:TableData("HELP"   ,{"EWQ_USER"  ,"Usuário geração"  })
   o:TableData("HELP"   ,{"EWQ_ROTORI","Origem"           })
   o:TableData("HELP"   ,{"EWQ_PARAM" ,"Parâmetro"        })
   o:TableData("HELP"   ,{"EWQ_TIPO"  ,"Tipo"             })
   o:TableData("HELP"   ,{"EWQ_XCONT" ,"Conteúdo"         })
   o:TableData("HELP"   ,{"JB_CODERP" ,"Codigo do ERP"    })
   o:TableData("HELP"   ,{"W1_CODMAT" ,"Codigo da Matriz de Tributação"    })
   o:TableData("HELP"   ,{"W8_CODMAT" ,"Codigo da Matriz de Tributação"    })
   o:TableData("HELP"   ,{"EIJ_CODMAT","Codigo da Matriz de Tributação"    })   
   o:TableData("HELP"   ,{"YT_CODMUN" ,"Cod.municipio IBGE"                })   

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"            ,"XB_CONTEM"                    ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"EJB"     , "1"     ,"01"    ,"DB"       ,"Codigo de Matriz"     ,"EJB"                          ,            })
   o:TableData("SXB"  ,{"EJB"     , "2"     ,"01"    ,"01"       ,"Codigo de Matriz"     ,""                             ,            })
   o:TableData("SXB"  ,{"EJB"     , "4"     ,"01"    ,"01"       ,"Codigo de Matriz"     ,"EJB_CODMAT"                   ,            })
   o:TableData("SXB"  ,{"EJB"     , "4"     ,"01"    ,"02"       ,"Importador"           ,"EJB_IMPORT"                   ,            })
   o:TableData("SXB"  ,{"EJB"     , "4"     ,"01"    ,"03"       ,"Destinação"           ,"EJB_DESTIN"                   ,            })
   o:TableData("SXB"  ,{"EJB"     , "4"     ,"01"    ,"04"       ,"Utilização"           ,"EJB_UTILIZ"                   ,            })   
   o:TableData("SXB"  ,{"EJB"     , "4"     ,"01"    ,"05"       ,"Codigo de Tributação" ,"EJB_CODTRI"                   ,            })
   o:TableData("SXB"  ,{"EJB"     , "5"     ,"01"    ,""         ,""                     ,"EJB->EJB_CODMAT"              ,            })
   o:TableData("SXB"  ,{"EJB"     , "6"     ,"01"    ,""         ,""                     ,"EJB->EJB_ATIVO == '1'"        ,            })

   o:TableStruct("SXB",{"XB_ALIAS"   ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"             ,"XB_CONTEM"                    ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"CC2SYT"     , "1"     ,"01"    ,"DB"       ,"Municipios Importador" ,"CC2"                          ,            })
   o:TableData("SXB"  ,{"CC2SYT"     , "2"     ,"01"    ,"01"       ,"Municipio"             ,""                             ,            })
   o:TableData("SXB"  ,{"CC2SYT"     , "4"     ,"01"    ,"01"       ,"Estado"                ,"CC2_EST"                      ,            })
   o:TableData("SXB"  ,{"CC2SYT"     , "4"     ,"01"    ,"02"       ,"Cod. IBGE"             ,"CC2_CODMUN"                   ,            })
   o:TableData("SXB"  ,{"CC2SYT"     , "4"     ,"01"    ,"03"       ,"Municipio"             ,"CC2_MUN"                      ,            })
   o:TableData("SXB"  ,{"CC2SYT"     , "5"     ,"01"    ,""         ,""                      ,"CC2->CC2_CODMUN"              ,            })
   o:TableData("SXB"  ,{"CC2SYT"     , "6"     ,"01"    ,""         ,""                      ,"CC2->CC2_EST==M->YT_ESTADO"   ,            })     
   
   o:TableStruct("SXB",{"XB_ALIAS"   ,"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"             ,"XB_CONTEM"                    ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"SYZ002"     , "1"     ,"01"    ,"DB"       ,"Itens da Zona Franca"  ,"SYZ"                          ,            })
   o:TableData("SXB"  ,{"SYZ002"     , "2"     ,"01"    ,"01"       ,"Produto ZFM"           ,""                             ,            })
   o:TableData("SXB"  ,{"SYZ002"     , "2"     ,"02"    ,"02"       ,"Descrição"             ,""                             ,            })
   o:TableData("SXB"  ,{"SYZ002"     , "4"     ,"01"    ,"01"       ,"Produto"               ,"YZ_CODIGO"                    ,            })
   o:TableData("SXB"  ,{"SYZ002"     , "4"     ,"01"    ,"02"       ,"Descrição"             ,"YZ_DESCR"                     ,            })
   o:TableData("SXB"  ,{"SYZ002"     , "4"     ,"02"    ,"01"       ,"Descrição"             ,"YZ_DESCR"                     ,            })
   o:TableData("SXB"  ,{"SYZ002"     , "4"     ,"02"    ,"02"       ,"Produto"               ,"YZ_CODIGO"                    ,            })
   o:TableData("SXB"  ,{"SYZ002"     , "5"     ,"01"    ,""         ,""                      ,"SYZ->YZ_CODIGO"               ,            })
    
   o:TableStruct("SX3" ,{"X3_CAMPO"   ,"X3_USADO"},2)
   o:TableData("SX3"   ,{"YA_SISEXP"  ,BASICO_AVG})
   
Return NIL

//NCF - 17/01/2013
*-------------------------*
Static Function CargaEJC(o)
*-------------------------*

   o:TableStruct("EJC",{"EJC_FILIAL","EJC_CODTRI","EJC_DESCRI","EJC_DESTIN","EJC_COFNOR","EJC_COFLEI","EJC_ALIQUO","EJC_REDUCA","EJC_MVA"},1)
   o:TableData("EJC" ,{xFilial("EJC"),"N501" ,"Mercadorias Doadas para distribuição gratuita Conv ICMS 55/89 e Decreto 12.316/89", "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N502" ,"Missões diplomáticas e congêneres Conv ICMS 32/90, AE 04/70 e Decreto 13.378/90"  , "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N503" ,"PEXPAM Decreto 23.994/03, art. 20, I e também Conv ICMS 27/90, Decreto 13.378/90" , "07" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N504" ,"Administração Pública, sem similar nacional Conv ICMS 48/93 e Decreto 15.393/93" , "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N505" ,"Mercadoria destinada a outra Unidade da Federação Conv ICMS 85/09 e Decreto 29.347/09" , "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N506" ,"Imunidade Tributária, livros, periódicos e afins, papel; art. 150, VI, 'd' da CF/88 e art. 8º, I, da LC 19/99" , "04" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N507" ,"Entidades sem fins lucrativos; art. 150, VI, 'b' e 'c' da CF/88" , "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N508" ,"Mercadoria em retorno para substituição; art. 4º, II combinado com art. 30 §1º, I, e art. 299 do RICMS/AM" , "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N509" ,"Embrapa Conv. ICMS 64/95" , "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N510" ,"Ativo Fixo de uso direto e exclusivo na produção; art. 4º, XI do RICMS/AM e art. 20, II, do Decreto 23.994/03" , "02" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N511" ,"Mercadorias aplicadas pela Indústria Naval Conv. ICMS 33/77 e Conv. 102/96" , "05" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N512" ,"Bagagem desacompanhada (IN SRF 117/98)" , "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N513" ,"Insumo Industrial Importado (Bens Intermediários); art. 18, I, 'a', do Decreto 23.994/03" , "05" , 0       ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N514" ,"Insumo Industrial Importado (Celular e Informática); art. 18, I, 'd' e 'e', do Decreto 23.994/03" , "05" , 0       ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N515" ,"Corredor de Importação (não tributado); Lei 3.022/05" , "06" , 0       ,         , 6  ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N516" ,"Inceticidas, pulverizadores e outros Conv ICMS 28/09 e Ato Declaratório 03/09" , "09" , 0       ,         ,    ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N517" ,"Insumo Industrial Importado (Dispositivo de LCD); art. 18, I, 'a', combinado com art. 22, XIII, 'c', 7 (FTI de 5%), do Decreto 23.994/03" , "05" , 0       ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N518" ,"Insumo Industrial Importado Diferido; art. 18 do Decreto 23.994/03" , "05" , 0       ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"N519" ,"Uso e Consumo Videolar, conforme TC 129/2011" , "01" , 0       ,         , 17 , 100   , })
   o:TableData("EJC" ,{xFilial("EJC"),"R502" ,"Insumo Industrial Importado (BC reduzida 64,5%)" , "05" , 0.07271 ,         , 17 , 64.50 , })
   o:TableData("EJC" ,{xFilial("EJC"),"R503" ,"Insumo Industrial Importado (BC reduzida 90,0%)" , "05" , 0.02048 ,         , 17 , 90.00 , })
   o:TableData("EJC" ,{xFilial("EJC"),"R504" ,"Insumo Industrial Importado (BC reduzida 82,0%)" , "05" , 0.03687 ,         , 17 , 82.00 , })
   o:TableData("EJC" ,{xFilial("EJC"),"R505" ,"Insumo Industrial Importado (BC reduzida 45,0%)" , "05" , 0.11265 ,         , 17 , 45.00 , })
   o:TableData("EJC" ,{xFilial("EJC"),"R506" ,"Insumo Industrial Importado (BC reduzida 80,0%)" , "05" , 0.04096 ,         , 17 , 80.00 , })
   o:TableData("EJC" ,{xFilial("EJC"),"R507" ,"Insumo Industrial Importado com BC reduzida p/ pci de áudio e vídeo); art. 21, I, do Decreto 23.994/03" , "05" , 0.09217 ,         , 17 , 55.00 , })
   o:TableData("EJC" ,{xFilial("EJC"),"R508" ,"Insumo Industrial Importado (BC reduzida 60,0%); Decreto 30.918/11, Pólo Duas Rodas" , "05" , 0.08193 ,         , 17 , 60.00 , })
   o:TableData("EJC" ,{xFilial("EJC"),"S501" ,"Extrato Concentrado para Refrigerante. Anexo II do RICMS/AM" , "04" , 0.30723 , 0.1129  , 17 ,       , 50})
   o:TableData("EJC" ,{xFilial("EJC"),"S502" ,"Bebidas Isotônicas e Repositor Energético. Anexo II do RICMS/AM" , "04" , 0.30723 , 0.1129  , 17 ,       , 50})
   o:TableData("EJC" ,{xFilial("EJC"),"S504" ,"Farinha de Trigo, Semolina, Subprodutos do trigo. Anexo II do RICMS/AM" , "04" , 0.26627 ,         , 17 ,       , 30})
   o:TableData("EJC" ,{xFilial("EJC"),"S505" ,"Produtos farmacêuticos. Anexo II do RICMS/AM" , "04" , 0.32566 , 0.11968 , 17 ,       , 59})
   o:TableData("EJC" ,{xFilial("EJC"),"S506" ,"Peças, partes, componentes e acessórios, de uso especificamente automotivo. Anexo II do RICMS/AM" , "04" , 0.28675 , 0.10538 , 17 ,       , 40})
   o:TableData("EJC" ,{xFilial("EJC"),"S509" ,"Cimento. Anexo II do RICMS/AM" , "04" , 0.26627 , 0.09785 , 17 ,       , 30})
   o:TableData("EJC" ,{xFilial("EJC"),"S510" ,"Motocicletas novas; art. 4º do Decreto 29.263/09. Anexo II do RICMS/AM" , "04" , 0.18273 ,         , 12 ,       , 34})
   o:TableData("EJC" ,{xFilial("EJC"),"S511" ,"Lubrificantes, derivados ou não de petróleo, etc. Anexo II do RICMS/AM" , "04" , 0.26627 ,         , 17 ,       , 30})
   o:TableData("EJC" ,{xFilial("EJC"),"S512" ,"Bebidas Alcoólicas, inclusive cervejas e chopes. Anexo II do RICMS/AM" , "04" , 0.94286 ,         , 30 ,       , 120})
   o:TableData("EJC" ,{xFilial("EJC"),"S513" ,"Água Mineral. Anexo II do RICMS/AM" , "04" , 0.24578 , 0.09032 , 17 ,       , 20})
   o:TableData("EJC" ,{xFilial("EJC"),"S514" ,"Cigarro, papel para cigarros, fumos industrializados. Anexo II do RICMS/AM" , "04" , 0.64286 ,         , 30 ,       , 50})
   o:TableData("EJC" ,{xFilial("EJC"),"S515" ,"Discos, Fitas Virgens ou Gravada, CD, DVD. Anexo II do RICMS/AM" , "04" , 0.25602 , 0.09409 , 17 ,       , 25})
   o:TableData("EJC" ,{xFilial("EJC"),"S516" ,"Filmes fotográficos e cinematográficos e “slides”. Anexo II do RICMS/AM" , "04" , 0.28675 , 0.10538 , 17 ,       , 40})
   o:TableData("EJC" ,{xFilial("EJC"),"S519" ,"Isqueiro, lâmina e aparelho de barbear descartáveis. Anexo II do RICMS/AM" , "04" , 0.26627 , 0.09785 , 17 ,       , 30})
   o:TableData("EJC" ,{xFilial("EJC"),"S520" ,"Lâmpadas elétricas, reatores e starters. Anexo II do RICMS/AM" , "04" , 0.28675 , 0.10538 , 17 ,       , 40})
   o:TableData("EJC" ,{xFilial("EJC"),"S521" ,"Venda Porta a Porta. Anexo II do RICMS/AM" , "04" , 0.30723 , 0.1129  , 17 ,       , 50})
   o:TableData("EJC" ,{xFilial("EJC"),"S522" ,"Pilhas e baterias elétricas. Anexo II do RICMS/AM" , "04" , 0.28675 , 0.10538 , 17 ,       , 40})
   o:TableData("EJC" ,{xFilial("EJC"),"S523" ,"Pneu para automóveis. Anexo II do RICMS/AM" , "04" , 0.29084 , 0.10688 , 17 ,       , 42})
   o:TableData("EJC" ,{xFilial("EJC"),"S524" ,"Pneu para ônibus e caminhões. Anexo II do RICMS/AM" , "04" , 0.27036 , 0.09935 , 17 ,       , 32})
   o:TableData("EJC" ,{xFilial("EJC"),"S525" ,"Pneu para motocicletas. Anexo II do RICMS/AM" , "04" , 0.32771 , 0.12043 , 17 ,       , 60})
   o:TableData("EJC" ,{xFilial("EJC"),"S526" ,"Câmaras de ar e protetores de borracha. Anexo II do RICMS/AM" , "04" , 0.29699 , 0.10914 , 17 ,       , 45})
   o:TableData("EJC" ,{xFilial("EJC"),"S527" ,"Refrigerantes. Anexo II do RICMS/AM" , "04" , 0.30723 , 0.1129  , 17 ,       , 50})
   o:TableData("EJC" ,{xFilial("EJC"),"S528" ,"Tintas, vernizes. Anexo II do RICMS/AM" , "04" , 0.27651 , 0.10161 , 17 ,       , 35})
   o:TableData("EJC" ,{xFilial("EJC"),"S530" ,"Vinhos e Bebidas Espirituosas (2208 da NCM). Anexo II do RICMS/AM" , "04" , 0.68571 ,         , 30 ,       , 60})
   o:TableData("EJC" ,{xFilial("EJC"),"S531" ,"Gás natural veicular. Anexo II do RICMS/AM" , "04" , 0.5     ,         , 25 ,       , 50})
   o:TableData("EJC" ,{xFilial("EJC"),"S532" ,"Gelo. Anexo II do RICMS/AM" , "04" , 0.40964 , 0.15054 , 17 ,       , 100})
   o:TableData("EJC" ,{xFilial("EJC"),"S533" ,"Asfalto. Anexo II do RICMS/AM" , "04" , 0.26627 ,         , 17 ,       , 30})
   o:TableData("EJC" ,{xFilial("EJC"),"S535" ,"Veículo automotor terrestre novo; art. 4º do Decreto 29.263/09. Anexo II do RICMS/AM" , "04" , 0.17727 ,         , 12 ,       , 30})
   o:TableData("EJC" ,{xFilial("EJC"),"S536" ,"Ração PET p/ Animais Domésticos. Anexo II do RICMS/AM" , "04" , 0.29904 , 0.10989 , 17 ,       , 46})
   o:TableData("EJC" ,{xFilial("EJC"),"S537" ,"Sorvete, sanduíche de sorvete, picolé. Anexo II do RICMS/AM" , "04" , 0.34819 , 0.12796 , 17 ,       , 70})
   o:TableData("EJC" ,{xFilial("EJC"),"S538" ,"Preparado p/ fabricação de sorvete em máquina. Anexo II do RICMS/AM" , "04" , 0.87663 , 0.32215 , 17 ,       , 328})
   o:TableData("EJC" ,{xFilial("EJC"),"S539" ,"Acessórios p/ sorvetes (casquinhas, coberturas, etc.). Anexo II do RICMS/AM" , "04" , 0.24578 , 0.09032 , 17 ,       , 20})
   o:TableData("EJC" ,{xFilial("EJC"),"S540" ,"Eletrodomésticos e Eletroportáteis. Anexo II do RICMS/AM" , "04" , 0.34819 , 0.12796 , 17 ,       , 70})
   o:TableData("EJC" ,{xFilial("EJC"),"S541" ,"Cosmético, Perfumaria, Higiene Pessoal e Toucador. Anexo II do RICMS/AM" , "04" , 0.34819 , 0.12796 , 17 ,       , 70})
   o:TableData("EJC" ,{xFilial("EJC"),"S542" ,"Material de Construção. Anexo II do RICMS/AM" , "04" , 0.34819 , 0.12796 , 17 ,       , 70})
   o:TableData("EJC" ,{xFilial("EJC"),"T501" ,"Aeronaves, partes e peças (notificado com cód. 1389) Conv ICMS 75/91 (até 31/12/12 cfe Conv. ICMS 01/10) e Ato Cotepe 27/99" , "09" , 0.04167 ,         , 4  ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T502" ,"Corredor de Importação (tributado); art. 27 do Decreto 23.994/03" , "06" , 0.06383 ,         , 6  ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T503" ,"Corredor de Importação (uso, consumo, ativo); art. 27 §5º do Decreto 23.994/03" , "06" , 0.20482 ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T504" ,"Mercadoria Importada p/ comercialização 7% (Farinha de Trigo, Dec. 28.894/09, até 31/12/11)" , "04" , 0.07527 ,         , 7  ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T505" ,"Mercadoria Importada p/ comercialização 12% (veículos importados) excluído 1352 Subgrupo 09; art. 4º Decreto 29.263/09" , "04" , 0.13636 ,         , 12 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T506" ,"Mercadoria Importada p/ comercialização 17%; não optantes da Lei 2.826/03" , "04" , 0.20482 ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T507" ,"Insumo Industrial Importado (não incentivado); art. 12, §1º, III do RICMS/AM" , "05" , 0.20482 ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T508" ,"Ativo Permanente; art. 12, §3º, do RICMS/AM" , "03" , 0.07527 ,         , 7  ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T509" ,"Mercadoria Importada para uso e consumo; art. 12, §1º, III do RICMS/AM" , "01" , 0.20482 ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T510" ,"Insumo Industrial Importado (ind. Incentivada); Decreto 23.994/03" , "05" , 0.20482 ,         , 17 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T511" ,"Mercadoria Importada 25% (Armas, Embarcações, etc); art. 12, I, 'a' do RICMS/AM" , "04" , 0.33333 ,         , 25 ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T512" ,"Mercadoria Importada p/ comercialização; optante pela Lei 2826/03; art. 35, I, 'b' do Decreto 23.994/03" , "04" , 0.07527 ,         , 7  ,       , })
   o:TableData("EJC" ,{xFilial("EJC"),"T513" ,"Mercadoria Importada 30% (Fumo, bebidas alcóolicas, etc.); art. 12, I, 'e' da LC 19/97" , "09" , 0.42857 ,         , 30 ,       , })

Return NIL 

//NCF - 17/01/2013
*-------------------------*
Static Function CargaSJB(o)
*-------------------------*
Local aTpDec := {}
Local i
 
   aAdd(aTpDec,{"06","01"})
   aAdd(aTpDec,{"01","02"})
   aAdd(aTpDec,{"03","03"})
   aAdd(aTpDec,{"15","04"})
   aAdd(aTpDec,{"05","05"})
   aAdd(aTpDec,{"12","06"})
   aAdd(aTpDec,{"13","07"})
   //aAdd(aTpDec,{"28","08"})
   o:TableStruct("SJB" ,{"JB_FILIAL"   , "JB_COD" , "JB_DESCR" , "JB_CODERP"},1)
   o:TableData("SJB" ,  {xFilial('SJB'),"28"      , "DSI"      , "08"       })
        
   SJB->(DbSetOrder(1))
   o:TableStruct("SJB" ,{"JB_FILIAL"  ,"JB_COD" ,"JB_CODERP"},1)
   For i := 1 To Len(aTpDec)
      If SJB->(DbSeek(xFilial("SJB")+aTpDec[i][1]))
         o:TableData("SJB" ,{xFilial('SJB')  ,aTpDec[i][1] ,aTpDec[i][2]})
      EndIf
   Next

Return Nil
   