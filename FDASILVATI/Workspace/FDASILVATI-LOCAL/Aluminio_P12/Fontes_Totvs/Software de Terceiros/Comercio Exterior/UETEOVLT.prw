#Include "Protheus.ch"
#include "AVERAGE.CH"


/*
Funcao      : UETEOVLT()
Objetivos   : Update para Integração EEC via Mensagem Única 
Autor       : Allan Oliveira Monteiro - AOM
              Bruno Akyo Kubagawa - BAK
              Felipe Sales Martinez - FSM
              Guilherme Fernandes Pilan - GFP      
Data/Hora   : 01/12/11
*/

User Function UETEOVLT(o)

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EEC,{|o|UETEOVLT(o)  }}}
   oUpd:aDados    := { {|o|AjustAVINT(o)} }
   oUpd:cTitulo   := "Integração do Easy Export Control (módulo SIGAEEC Protheus) com ERP via Mensagem Única"
   oUpd:cDescricao:= "Este compatibilizador habilita o ambiente para integração do Easy Export Control com ERP diferente de Protheus (Logix, por exemplo), "+;
                     "utilizando Mensagem Única (via EAI Protheus)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte.")
   
EndIf

Return .T.


*---------------------------*
Static Function UETEOVLT(o)
*---------------------------*

/*----------------------------------------------------------*/
/*               ROTINA - MENSAGEM UNICA                    */
/*----------------------------------------------------------*/

   /*===================================== *
   *************** HELP ******************
   * ===================================== */
   Aadd(o:aHelpProb,{"AH_CODERP" ,{"Codigo ERP"}}) 
   Aadd(o:aHelpSol ,{"AH_CODERP" ,{"Codigo ERP"}})
   Aadd(o:aHelpProb,{"EEQ_HVCT",{"Vencimento Original"}}) 
   Aadd(o:aHelpSol ,{"EEQ_HVCT",{"Vencimento Original"}})
   Aadd(o:aHelpProb,{"YF_CODCERP",{"Codigo Taxa de Compra ERP"}}) 
   Aadd(o:aHelpSol ,{"YF_CODCERP",{"Codigo Taxa de Compra ERP"}})
   Aadd(o:aHelpProb,{"YF_CODVERP",{"Codigo Taxa de Venda ERP"}}) 
   Aadd(o:aHelpSol ,{"YF_CODVERP",{"Codigo Taxa de Venda ERP"}})
   Aadd(o:aHelpProb,{"YF_CODFERP",{"Codigo Taxa Fiscal ERP"}}) 
   Aadd(o:aHelpSol ,{"YF_CODFERP",{"Codigo Taxa Fiscal ERP"}})
   Aadd(o:aHelpProb,{"EEC_CODERP" ,{"Codigo ERP"}}) 
   Aadd(o:aHelpSol ,{"EEC_CODERP" ,{"Codigo ERP"}})
   Aadd(o:aHelpProb,{"YA_CODERP" ,{"Codigo ERP"}}) 
   Aadd(o:aHelpSol ,{"YA_CODERP" ,{"Codigo ERP"}})
   Aadd(o:aHelpProb,{"Y6_CODERP" ,{"Codigo ERP"}}) 
   Aadd(o:aHelpSol ,{"Y6_CODERP" ,{"Codigo ERP"}})
   Aadd(o:aHelpProb,{"EC6_PREFIX",{"Prefixo do Evento Contabil"}}) 
   Aadd(o:aHelpSol ,{"EC6_PREFIX",{"Prefixo do Evento Contabil"}})
   Aadd(o:aHelpProb,{"EXJ_INCOTE",{"Condicao de Venda"}}) 
   Aadd(o:aHelpSol ,{"EXJ_INCOTE",{"Condicao de Venda"}})
   Aadd(o:aHelpProb,{"EXJ_VIA",{"Via de Transporte"}}) 
   Aadd(o:aHelpSol ,{"EXJ_VIA",{"Via de Transporte"}})
   Aadd(o:aHelpProb,{"EYJ_CCERP",{"Centro de Custo ERP"}}) 
   Aadd(o:aHelpSol ,{"EYJ_CCERP",{"Centro de Custo ERP"}})
   Aadd(o:aHelpProb,{"EC6_CCUSTO",{"Centro de Custo"}}) 
   Aadd(o:aHelpSol ,{"EC6_CCUSTO",{"Centro de Custo"}})  
   Aadd(o:aHelpProb,{"EYI_EMPEXE",{"Codigo da Empresa Execução"}}) 
   Aadd(o:aHelpSol ,{"EYI_EMPEXE",{"Codigo da Empresa Execução"}})
   Aadd(o:aHelpProb,{"EYI_FILEXE",{"Codigo da Filial Execução"}}) 
   Aadd(o:aHelpSol ,{"EYI_FILEXE",{"Codigo da Filial Execução"}})
   Aadd(o:aHelpProb,{"EEQ_SEQBX",{"Sequencia da Baixa"}}) 
   Aadd(o:aHelpSol ,{"EEQ_SEQBX",{"Sequencia da Baixa"}})
   Aadd(o:aHelpProb,{"EXL_LOTCON",{"Numero do Lote Contabil"}}) 
   Aadd(o:aHelpSol ,{"EXL_LOTCON",{"Numero do Lote Contabil"}})
   Aadd(o:aHelpProb,{"EF3_RELACA",{"Número de Relacionamento da Integração"}}) 
   Aadd(o:aHelpSol ,{"EF3_RELACA",{"Número de Relacionamento da Integração"}})
   Aadd(o:aHelpProb,{"ECE_RELACA",{"Número de Relacionamento da Integração"}}) 
   Aadd(o:aHelpSol ,{"ECE_RELACA",{"Número de Relacionamento da Integração"}})
   Aadd(o:aHelpProb,{"EF3_SEQBX",{"Sequencia da Baixa"}}) 
   Aadd(o:aHelpSol ,{"EF3_SEQBX",{"Sequencia da Baixa"}})
   Aadd(o:aHelpProb,{"ECI_PORTAD",{"Portador da Baixa"}}) 
   Aadd(o:aHelpSol ,{"ECI_PORTAD",{"Portador da Baixa"}})
   Aadd(o:aHelpProb,{"ECI_TPPORT",{"Tipo do Portador da Baixa"}}) 
   Aadd(o:aHelpSol ,{"ECI_TPPORT",{"Tipo do Portador da Baixa"}})
   Aadd(o:aHelpProb,{"YB_TXCV",{"Taxa Venda/Compra"}}) 
   Aadd(o:aHelpSol ,{"YB_TXCV",{"Favor selecionar taxa correta"}})
   Aadd(o:aHelpProb,{"YB_NATURE",{"Natureza"}}) 
   Aadd(o:aHelpSol ,{"YB_NATURE",{"Natureza"}})
   Aadd(o:aHelpProb,{"YB_TPTIT",{"Tipo titulos no Financeiro"}}) 
   Aadd(o:aHelpSol ,{"YB_TPTIT",{"Tipo titulos no Financeiro"}})
   Aadd(o:aHelpProb,{"EF3_TPTIT",{"Tipo titulos no Financeiro"}}) 
   Aadd(o:aHelpSol ,{"EF3_TPTIT",{"Tipo titulos no Financeiro"}})
   Aadd(o:aHelpProb,{"EEQ_TPTIT",{"Tipo titulos no Financeiro"}}) 
   Aadd(o:aHelpSol ,{"EEQ_TPTIT",{"Tipo titulos no Financeiro"}})
   Aadd(o:aHelpProb,{"EF3_PREFIX",{"Prefixo"}}) 
   Aadd(o:aHelpSol ,{"EF3_PREFIX",{"Prefixo"}})
   Aadd(o:aHelpProb,{"EEQ_PREFIX",{"Prefixo"}}) 
   Aadd(o:aHelpSol ,{"EEQ_PREFIX",{"Prefixo"}})
   Aadd(o:aHelpProb,{"EET_PREFIX",{"Prefixo"}}) 
   Aadd(o:aHelpSol ,{"EET_PREFIX",{"Prefixo"}})
   Aadd(o:aHelpProb,{"YB_PREFIX",{"Prefixo"}}) 
   Aadd(o:aHelpSol ,{"YB_PREFIX",{"Prefixo"}})
   Aadd(o:aHelpProb,{"EEM_RELACA",{"Numero de Relacionamento"}}) 
   Aadd(o:aHelpSol ,{"EEM_RELACA",{"Numero de Relacionamento"}})
   Aadd(o:aHelpProb,{"EEM_LANCAM",{"Lancamento"}}) 
   Aadd(o:aHelpSol ,{"EEM_LANCAM",{"Lancamento"}})
   Aadd(o:aHelpProb,{"EET_SEQ",{"Sequencia das Despesas"}}) 
   Aadd(o:aHelpSol ,{"EET_SEQ",{"Sequencia das Despesas"}})
   Aadd(o:aHelpProb,{"EF3_NRLOTE",{"Numero Lote Contabil"}}) 
   Aadd(o:aHelpSol ,{"EF3_NRLOTE",{"Numero Lote Contabil"}})
   Aadd(o:aHelpProb,{"EE5_PRODUT",{"Codigo do Produto que foi relacionado a embalagem pela integração"}}) 
   Aadd(o:aHelpSol ,{"EE5_PRODUT",{"Codigo do Produto que foi relacionado a embalagem pela integração"}}) 
   Aadd(o:aHelpProb,{"EF7_PORTAD",{"Portador da Baixa"}}) 
   Aadd(o:aHelpSol ,{"EF7_PORTAD",{"Este campo se refere ao Portador para baixa dos títulos financeiros referente a eventos do contrato quando a baixa for relacionada ao Contrato"}})
   Aadd(o:aHelpProb,{"EF7_TPPORT",{"Tipo do Portador da Baixa"}}) 
   Aadd(o:aHelpSol ,{"EF7_TPPORT",{"Este campo se refere ao tipo de Portador para baixa dos títulos financeiros referente a eventos do contrato quando a baixa for relacionada ao Contrato"}})
   Aadd(o:aHelpProb,{"EF3_DTEMTT",{"Data de emissão do título"}}) 
   Aadd(o:aHelpSol ,{"EF3_DTEMTT",{"Este campo se refere à Data de emissão do título referente a este evento no ERP Externo"}})
   Aadd(o:aHelpProb,{"EES_RELACA",{"Numero do relacionamento"}}) 
   Aadd(o:aHelpSol ,{"EES_RELACA",{"Este campos se refere ao numero de relacionamento da contabilização deste regsitro em ERP Externo"}})
   Aadd(o:aHelpProb,{"EEM_NFCS"  ,{"Nota Fiscal Complementar"}}) 
     
   /*===================================== *
   ***************** SXA *****************
   * ===================================== */
   //Estrutura do SXA:
   o:TableStruct("SXA",{"XA_ALIAS","XA_ORDEM","XA_DESCRIC"  ,"XA_DESCSPA"  ,"XA_DESCENG"  ,"XA_PROPRI"})
   
   //Aba Integracao na tabela EYI
   o:TableData("SXA"  ,{"EYI"      ,"2"        ,"Integracao"        ,"Integracao"        ,"Integracao"        ,"S"        })

   /*===================================== *
   ***************** SIX *****************
   * ===================================== */
   //Estrutura do SIX:
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                ,"DESCRICAO","DESCSPA","DESCENG","PROPRI"})

   //Indice da tabelas EE5
   o:TableData("SIX"  ,{"EE5"    ,"3"     ,"EE5_FILIAL+EE5_PRODUT","Codigo do Produto"   ,"Codigo do Produto","Codigo do Produto",""     })
   
   //Indice da tabelas SAH
   o:TableData("SIX"  ,{"SAH"    ,"2"     ,"AH_FILIAL+AH_CODERP","Cod.ERP"   ,"Cod.ERP","Cod.ERP",""     })
   
   //Indice da tabelas SY6 - FSM - 28/12/2011
   o:TableData("SIX"  ,{"SY6"    ,"2"     ,"Y6_FILIAL+Y6_CODERP","Cod.ERP"   ,"Cod.ERP","Cod.ERP",""     })

   //Indice da tabela SYF
   o:TableData("SIX"  ,{"SYF"    ,"4"     ,"YF_FILIAL+YF_CODCERP","Cod.C.ERP" ,"Cod.C.ERP","Cod.C.ERP","" })
   o:TableData("SIX"  ,{"SYF"    ,"5"     ,"YF_FILIAL+YF_CODVERP","Cod.V.ERP" ,"Cod.V.ERP","Cod.V.ERP","" })
   o:TableData("SIX"  ,{"SYF"    ,"6"     ,"YF_FILIAL+YF_CODFERP","Cod.F.ERP" ,"Cod.F.ERP","Cod.F.ERP","" })
   
   //Indice da tabelas SYA
   o:TableData("SIX"  ,{"SYA"    ,"3"     ,"YA_FILIAL+YA_CODERP","Cod.ERP"   ,"Cod.ERP","Cod.ERP",""     })
   
   //Indice da tabelas SYI
   o:TableData("SIX"  ,{"EYI"    ,"2"     ,"EYI_FILIAL+EYI_EMPEXE","Cod.Emp.Exec.","Cod.Emp.Exec.","Cod.Emp.Exec.","" })
   
   //Indice da tabela Despesas de Exportação
   o:TableData("SIX"  ,{"EET"    ,"1"     ,"EET_FILIAL+EET_PEDIDO+EET_OCORRE+EET_SEQ+EET_DESPES","Processo + Ocorrencia + Sequencia + Despesa ","Processo + Ocorrencia + Sequencia + Despesa ","Processo + Ocorrencia + Sequencia + Despesa ","S" })
   
   //Indice da tabelas ECE
   o:TableData("SIX"  ,{"ECE"    ,"5"     ,"ECE_FILIAL+ECE_TPMODU+ECE_CONTRA+ECE_BANCO+ECE_PRACA+ECE_SEQCNT+ECE_NR_CON","Mod.+Contrato+Banco+Praca+Seq.Contrato+Nr.Contabil","Mod.+Contrato+Banco+Praca+Seq.Contrato+Nr.Contabil","Mod.+Contrato+Banco+Praca+Seq.Contrato+Nr.Contabil","" }) 

   //Indice da tabelas EF3
   o:TableData("SIX"  ,{"EF3"    ,"8"     ,"EF3_FILIAL+EF3_TPMODU+EF3_CONTRA+EF3_BAN_FI+EF3_PRACA+EF3_SEQCNT+EF3_NR_CON","Mod.+Contrato+Banco+Praca+Seq.Contrato+Nr.Contabil","Mod.+Contrato+Banco+Praca+Seq.Contrato+Nr.Contabil","Mod.+Contrato+Banco+Praca+Seq.Contrato+Nr.Contabil","" }) 
   o:TableData("SIX"  ,{"EF3"    ,"9"     ,"EF3_FILIAL+EF3_PREFIX+EF3_TPTIT+EF3_TITFIN+EF3_PARC","Prefixo+Tipo Tit+Tit.Finan+Parcela" ,"Prefixo+Tipo Tit+Tit.Finan+Parcela","Prefixo+Tipo Tit+Tit.Finan+Parcela","" })
   
   //Indice da Tabela EEQ
   o:TableData("SIX"  ,{"EEQ"    ,"C"     ,"EEQ_FILIAL+EEQ_PREFIX+EEQ_TPTIT+EEQ_FINNUM+EEQ_PARC"  ,"Prefixo+Tipo Titulo+Numero Financeiro+Parcela"  ,"Prefixo+Tipo Titulo+Numero Financeiro+Parcela"  ,"Prefixo+Tipo Titulo+Numero Financeiro+Parcela","" })   
   
   //Indice da tabela EE7
   o:TableData("SIX"  ,{"EE7"    ,"B"     ,"EE7_FILIAL+EE7_PEDERP"                                 ,"Pedido ERP"                                    ,"Pedido ERP"                                     ,"Pedido ERP"                                   ,"" }) 
   
   //Indica da tabela EEM necessário para exclusao de NF
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                              ,"DESCRICAO"                                ,"DESCSPA"                                  ,"DESCENG"                                  ,"PROPRI"})
   o:TableData('SIX'  ,{'EEM'   ,'4'     ,'EEM_FILIAL+EEM_NRNF+EEM_SERIE+EEM_TIPOCA+EEM_TIPONF','Nota Fiscal + Serie + Tipo Cad. + Tipo NF','Nota Fiscal + Serie + Tipo Cad. + Tipo NF','Nota Fiscal + Serie + Tipo Cad. + Tipo NF','S'     })
   
   /*===================================== *
   ***************** SX1 *****************
   * ===================================== */
   //Estrutura do SX1:
   o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT"     ,"X1_PERSPA"      ,"X1_PERENG"       ,"X1_VARIAVL","X1_TIPO"  ,"X1_TAMANHO" ,"X1_DECIMAL" ,"X1_PRESEL" ,"X1_GSC"    ,"X1_VALID"    ,"X1_VAR01"  ,"X1_DEF01"    ,"X1_DEFSPA1"  ,"X1_DEFENG1"   ,"X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
   
   //Criação do Pergunte EX103
   o:TableData("SX1"  ,{"EX103    " ,"01"      ,"Data Final"     ,"Data Final"     ,"Data Final"      ,"MV_CH1"    ,"D"        ,"08"         ,"0"          ,""          ,"G"    	 ,"NaoVazio()"  ,"MV_PAR01"  ,"Data Final"  ,"Data Final"  ,"Data Final"   ,"/  /"    ,""        ,""         ,""           ,""            ,""         ,""         ,""         ,""            ,""           ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,""      ,""        ,""          ,""        ,""           ,""         })

   o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT"     ,"X1_PERSPA"      ,"X1_PERENG"       ,"X1_VARIAVL","X1_TIPO"  ,"X1_TAMANHO" ,"X1_DECIMAL" ,"X1_PRESEL" ,"X1_GSC"    ,"X1_VALID"    ,"X1_VAR01"  ,"X1_DEF01"    ,"X1_DEFSPA1"  ,"X1_DEFENG1"   ,"X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04","X1_DEF04" ,"X1_DEFSPA4"  ,"X1_DEFENG4" ,"X1_CNT04" ,"X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5" ,"X1_DEFENG5"  ,"X1_CNT05" ,"X1_F3" ,"X1_PYME" ,"X1_GRPSXG" ,"X1_HELP" ,"X1_PICTURE" ,"X1_IDFIL" })
   o:TableData("SX1"  ,{"EX104    " ,"01"      ,"Data Inicial"   ,"Data Inicial"   ,"Data Inicial"    ,"MV_CH2"    ,"D"        ,"08"         ,"0"          ,""          ,"G"    	 ,""            ,"MV_PAR02"  ,"Data Inicial","Data Inicial","Data Inicial" ,"/  /"    ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,""      ,""        ,""          ,""        ,""           ,""         })
   o:TableData("SX1"  ,{"EX104    " ,"02"      ,"Data Final"     ,"Data Final"     ,"Data Final"      ,"MV_CH3"    ,"D"        ,"08"         ,"0"          ,""          ,"G"    	 ,""            ,"MV_PAR03"  ,"Data Final"  ,"Data Final"  ,"Data Final"   ,"/  /"    ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,""      ,""        ,""          ,""        ,""           ,""         })
   o:TableData("SX1"  ,{"EX104    " ,"03"      ,"Lote a Cancelar","Lote a Cancelar","Lote a Cancelar" ,"MV_CH1"    ,"C"        ,"10"         ,"0"          ,""          ,"G"    	 ,""            ,"MV_PAR01"  ,""            ,""            ,""             ,""        ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,"F3G"  ,""        ,""          ,""        ,""           ,""         })
   
   
   /*===================================== *
   ***************** SX3 *****************
   * ===================================== */
   //Estrutura do SX3:
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_RESERV"   ,"X3_OBRIGAT"},2)   
   //Retirada de obrigatoriedade do campo - NCF - 06/01/2012   
   o:TableData("SX3"  ,{"SAH"       ,"AH_COD_SIS",TAM           ,"N"}) 
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_VALID"},2)  
   //Retirada de validação do campo       - NCF - 04/10/2013
   o:TableData(  "SX3",{"SY5"       ,"Y5_BANCO"  ,""        })
   
   //Estrutura do SX3:
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA","X3_TITENG"       ,"X3_DESCRIC"         ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"                                 ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"   ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
    
   //Campos Natureza,Tipo de Titulo e Taxa de Compra/Venda - SYB
   o:TableData("SX3"  ,{"SYB"        ,"64"      ,"YB_TXCV"    ,"C"       ,1            ,0            ,"Tx.Vda/Comp."   ,"Tx.Vda/Comp."  ,"Tx.Vda/Comp."    ,"Taxa Venda/Compra"      ,""            ,""           , ""      ,"Pertence('12')"               ,EEC_USADO ,"'1'"        ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,"1=Venda;2=Compra","" ,""            ,""           ,""        ,""           ,""          ,"1"         ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"SYB"        ,"65"      ,"YB_NATURE"  ,"C"       ,4            ,0            ,"Natureza"       ,"Natureza"       ,"Natureza"        ,"Natureza"                 ,""            ,""           , ""      ,""                               ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,"1"         ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"SYB"        ,"66"      ,"YB_TPTIT"   ,"C"       ,3            ,0            ,"Tipo Fina."     ,"Tipo Fina."     ,"Tipo Fina."     ,"Tipo titulos Financeiro",""         ,""           , ""      ,""                               ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,"1"         ,""        ,              ,            ,             ,              ,            ,         })

   //Campos Prefixo - GFP - 23/02/2012
   o:TableData("SX3"  ,{"SYB"        ,"67"      ,"YB_PREFIX","C"       ,3            ,0            ,"Prefixo"       ,"Prefixo"          ,"Prefixo"        ,"Prefixo"                   ,""          ,""           , ""      ,""                               ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""           ,""           ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""           ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campo Numero de Lote Contabil - EXL
   o:TableData("SX3"  ,{"EXL"        ,"C1"      ,"EXL_LOTCON"  ,"C"       ,10           ,0            ,"Nr.Lote Cont" ,"Nr.Lote Cont"  ,"Nr.Lote Cont"  ,"Numero Lote Contabil"   ,""            ,""           , "@!"      ,""                               ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campos Relação de Integração / Tipo de Titulos - EF3
   o:TableData("SX3"  ,{"EF3"        ,"66"      ,"EF3_RELACA"  ,"C"       ,15           ,0            ,"Nr.Relacao"    ,"Nr.Relacao"      ,"Nr.Relacao"     ,"Numero de Relacionamento",""          ,""           , "@!"      ,""                               ,TODOS_MODULOS ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,"V"         ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""           ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"EF3"        ,"64"      ,"EF3_TPTIT"   ,"C"       ,3            ,0            ,"Tipo Fina."    ,"Tipo Fina."      ,"Tipo Fina."     ,"Tipo Titulos Financeiro" ,""          ,""           , "@!"      ,""                               ,TODOS_MODULOS ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""           ,""           ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""           ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"EF3"        ,"65"      ,"EF3_PREFIX"  ,"C"       ,3            ,0            ,"Prefixo"       ,"Prefixo"         ,"Prefixo"        ,"Prefixo"                 ,""          ,""           , "@!"      ,""                               ,TODOS_MODULOS ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""           ,""           ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""           ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"EF3"        ,"13"/*"69"*/,"EF3_DTOREV","D"       ,8            ,0            ,"Dt.Liq.Eve"    ,"Dt.Liq.Eve"      ,"Dt.Liq.Eve"     ,"Data Liquidação Evento"  ,""          ,""           , "@D"      ,""                               ,TODOS_MODULOS ,""           ,""      ,0          ,USO            ,""         ,""           ,""          ,"S"          ,"A"          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""           ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"EF3"        ,"13"/*"70"*/,"EF3_DTEMTT","D"       ,8            ,0            ,"Dt.Ems.Tit"    ,"Dt.Ems.Tit"      ,"Dt.Ems.Tit"     ,"Data de Emissão Título"  ,""          ,""           ,"@D"       ,""                               ,TODOS_MODULOS ,""           ,""      ,0          ,USO            ,""         ,""           ,""          ,"S"          ,"V"          ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RESERV"})
   o:TableData("SX3"  ,{"EF3_VL_MOE",TAM+DEC+ORDEM}) //AAF 23/07/2015 - Retirar a obrigatoriedade do valor do evento.
   
   //Campo de Relação de Integração - ECE
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA","X3_TITENG"       ,"X3_DESCRIC"         ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"                                 ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"   ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"ECE"        ,"51"      ,"ECE_RELACA"  ,"C"       ,15           ,0            ,"Nr.Relacao"    ,"Nr.Relacao"      ,"Nr.Relacao"     ,"Numero de Relacionamento",""          ,""           , "@!"      ,""                               ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,"V"         ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
       
   //Campo CodERP da Unidade de Medida
   o:TableData("SX3"  ,{"SAH"        ,"12"      ,"AH_CODERP"  ,"C"       ,6             ,0            ,"Cod ERP"    ,"Cod ERP"  ,"Cod ERP"         ,"Codigo ERP"         ,""            ,""           , ""          ,"ExistChav('SAH', M->AH_CODERP,2)"     ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC          ,""         ,""           ,""          ,"N"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campo Incoterm na rotina de Cadastro de Import./Clientes - FSM - 26/12/2011
   o:TableData("SX3"  ,{"EXJ"        ,"06"      ,"EXJ_INCOTE" ,"C"       ,3             ,0            ,"Incoterm"   ,"Incoterm" ,"Incoterm"        ,"Incoterm"          ,""            ,""           , "@!"        ,"ExistCpo('SYJ',M->EXJ_INCOTE)"         ,EEC_USADO ,""           ,"SYJ"   ,0          ,TAM+DEC          ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campo Via de Transp. na rotina de Cadastro de Import./Clientes - FSM - 27/12/2011
   o:TableData("SX3"  ,{"EXJ"        ,"07"      ,"EXJ_VIA"    ,"C"       ,2             ,0            ,"Via Transp.","Via Transp." ,"Via Transp." ,"Via Transp."       ,""            ,""           , ""          ,""                                          ,EEC_USADO ,""           ,"SYQ"   ,0          ,TAM+DEC          ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campos CodERP da Cotação de Moedas
   o:TableData("SX3"  ,{"SYF"        ,"08"      ,"YF_CODCERP"  ,"C"      ,3             ,0            ,"Cod.C.ERP" ,"Cod.C.ERP" ,"Cod.C.ERP"    , "Cod. Compra ERP"  ,""            ,""           , "@!"          ,""                                          ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"SYF"        ,"09"      ,"YF_CODVERP"  ,"C"      ,3             ,0            ,"Cod.V.ERP" ,"Cod.V.ERP" ,"Cod.V.ERP"    ,"Cod. Venda ERP"    ,""            ,""           , "@!"          ,""                                          ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"SYF"        ,"10"      ,"YF_CODFERP"  ,"C"      ,3             ,0            ,"Cod.F.ERP" ,"Cod.F.ERP" ,"Cod.F.ERP"    ,"Cod. Fiscal ERP"   ,""            ,""           , "@!"          ,""                                          ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campo CodERP de Países
   o:TableData("SX3"  ,{"SYA"        ,"21"      ,"YA_CODERP"   ,"C"      ,3             ,0            ,"Cod ERP"   ,"Cod ERP"   ,"Cod ERP"       ,"Codigo ERP"         ,""            ,""           , "@!"          ,""                                          ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })

   //Campo Prefixo na tabela de Eventos Contabeis                                                                                                                                                                                                  
   o:TableData("SX3"  ,{"EC6"        ,"27"      ,"EC6_PREFIX"  ,"C"      ,3             ,0            ,"Prefixo"   ,"Prefixo"   ,"Prefixo"       , "Prefixo"           ,""            ,""           , "@!"          ,""                                          ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campo CodERP da Condição de pagamento - FSM - 28/12/2011
   o:TableData("SX3"  ,{"SY6"        ,"46"      ,"Y6_CODERP"  ,"C"       ,3             ,0            ,"Cod ERP"    ,"Cod ERP"  ,"Cod ERP"       ,"Codigo ERP"        ,""            ,""           , "@!"          ,"If(!Empty(M->Y6_CODERP),ExistChav('SY6',M->Y6_CODERP,2),.T.)"     ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC          ,""         ,""           ,""          ,"N"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campo CCERP (Centro de Custos) do Cadastro de Produtos - FSM - 05/01/12 
   o:TableData("SX3"  ,{"EYJ"        ,"16"      ,"EYJ_CCERP"  ,"C"       ,30            ,0            ,"CC ERP"     ,"CC ERP"   ,"CC ERP"        ,"CC ERP"             ,""            ,""           , "@!"          ,                                            ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC          ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campo Moeda do cadastro de Cotação de Moedas. - FSM - 05/01/2012
   o:TableData("SX3"  ,{"SYE"        ,"04"      ,"YE_MOEDA"   ,          ,              ,             ,                ,            ,                ,                      ,               ,             ,              ,"AvgExistCpo('SYF',M->YE_MOEDA) .AND. ExistChav('SYE',DTOS(M->YE_DATA)+M->YE_MOEDA)"     ,  ,          ,      ,          ,          ,         ,           ,          ,         ,        ,          ,         ,           ,        ,           ,            ,           ,        ,           ,          ,          ,       ,              ,            ,             ,              ,            ,         })
  
   //Campo Codigo do produto da Embalagem
   o:TableData("SX3"  ,{"EE5"        ,"11"      ,"EE5_PRODUT" ,"C"       ,15            ,0            ,"Produto" ,            ,                ,"Produto vinculado",               ,             ,              ,     ,EEC_USADO ,          ,      ,          ,TAM+DEC,         ,           ,          ,         , "V"       ,          ,         ,           ,        ,           ,            ,           ,        ,           ,  "030"        ,          ,       ,              ,            ,             ,              ,            ,         })

   //Campo EEQ_VENCTO (Vencimento Original)  - NCF - 10/01/12 
   //Campo EEQ_TPTIT (Tipo de Titulos) - GFP - 06/02/2012
   //o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA","X3_TITENG"       ,"X3_DESCRIC"         ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"                                 ,"X3_USADO","X3_RELACAO","X3_F3"                                           ,"X3_NIVEL" ,"X3_RESERV"      ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE"  ,"X3_VISUAL" ,"X3_CONTEXT" ,"X3_OBRIGAT" ,"X3_VLDUSER"  ,"X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN"    ,"X3_INIBRW"  ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EEQ"        ,"06"      ,"EEQ_HVCT"  ,"D"       ,8            ,0            ,"Vto.Original"  ,"Vto.Original"   ,"Vto.Original"        ,"Vencimento Original"             ,""            ,""           , "@D"          ,                                            ,TODOS_MODULOS ,""           ,""      ,0          ,""               ,""         ,""           ,""          ,"N"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,".F."        ,""           ,""          ,"1"          ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"EEQ"        ,"84"      ,"EEQ_TPTIT" ,"C"       ,3            ,0            ,"Tipo Fina."    ,"Tipo Fina."      ,"Tipo Fina."          ,"Tipo Titulos Financeiro"        ,""            ,""           , "@!"            ,""                                          ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC         ,""         ,""           ,""          ,"S"          ,""          ,""          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   o:TableData("SX3"  ,{"EEQ"        ,"85"      ,"EEQ_PREFIX","C"       ,3            ,0            ,"Prefixo"       ,"Prefixo"          ,"Prefixo"        ,"Prefixo"                   ,""          ,""           , "@!"      ,""                               ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""           ,""           ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""           ,""        ,              ,            ,             ,              ,            ,         })
  
   //Campo Embalagem no cadastro de Produtos - AOM - 09/01/2012
   //o:TableData("SX3"  ,{"SB1"        ,"02"      ,"B1_CODEMB"  ,"C"       ,30            ,0            ,                ,            ,                ,                      ,               ,             ,              , "Existcpo('EE5',M->B1_CODEMB) .Or. Vazio()"                                                                                        ,  ,          ,      ,          ,          ,         ,           ,          ,         ,        ,          ,         ,           ,        ,           ,            ,           ,        ,           ,          ,          ,       ,              ,            ,             ,              ,            ,         })

  
   //Campo centro de Custo - BAK - 12/01/2012
   o:TableData("SX3"  ,{"EC6"        ,"28"      ,"EC6_CCUSTO"  ,"C"       ,08            ,0            ,"C. custo"     ,"C. custo"   ,"C. custo"       ,"Centro de custo"             ,""            ,""           , "@!"          ,                                            ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC          ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //Campo Código ERP no Embarque - AOM - 13/01/2012
   o:TableData("SX3"  ,{"EEC"          ,"XO"        ,"EEC_CODERP","C"      ,10          ,0           ,"Cod. ERP"  ,"Cod. ERP" , "Cod. ERP"       , "Codigo ERP"        ,"Codigo ERP","Codigo ERP","@!"        , ""                                        ,TODOS_MODULOS  ,            ,           ,0         ,TAM+DEC       ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,           ,"1"        ,         ,            ,           ,           ,            ,           ,         })
   
   //Campo Sequência da Baixa - BAK - 17/01/12 
   o:TableData("SX3"  ,{"EEQ"        ,"86"      ,"EEQ_SEQBX"  ,"C"       ,3            ,0            ,"Seq. Baixa"  ,"Seq. Baixa"   ,"Seq. Baixa"        ,"Sequência da Baixa"             ,""            ,""           , "@!"          ,                                            ,EEC_USADO ,""           ,""      ,0          ,""               ,""         ,""           ,""          ,"N"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
   
   //o:TableData("SX3"  ,{"EEQ"        ,"86"      ,"EEQ_SEQBX2"  ,"C"       ,3            ,0            ,"Seq. Baixa2"  ,"Seq. Baixa2"   ,"Seq. Baixa2"        ,"Sequência da Baixa Comissao"             ,""            ,""           , "@!"          ,                                            ,EEC_USADO ,""           ,""      ,0          ,""               ,""         ,""           ,""          ,"N"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
 
   //o:TableData("SX3"  ,{"EEQ"        ,"86"      ,"EEQ_SEQBX3"  ,"C"       ,3            ,0            ,"Seq. Baixa3"  ,"Seq. Baixa3"   ,"Seq. Baixa3"        ,"Sequência da Baixa Comissao"             ,""            ,""           , "@!"          ,                                            ,EEC_USADO ,""           ,""      ,0          ,""               ,""         ,""           ,""          ,"N"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })  
   
   //Campo Sequência da Baixa - FSM - 24/01/12
   o:TableData("SX3"  ,{"EF3"        ,"63"      ,"EF3_SEQBX"  ,"C"       ,3            ,0            ,"Seq. Baixa"  ,"Seq. Baixa"   ,"Seq. Baixa"        ,"Sequência da Baixa"             ,""            ,""           , "@!"          ,                                            ,TODOS_MODULOS ,""           ,""      ,0          ,""               ,""         ,""           ,""          ,"N"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })
  
   //Campos Prefixo - GFP - 23/02/2012
   o:TableData("SX3"  ,{"EET"        ,"42"      ,"EET_PREFIX","C"       ,3            ,0            ,"Prefixo"       ,"Prefixo"          ,"Prefixo"        ,"Prefixo"                   ,""          ,""           , "@!"      ,""                               ,EEC_USADO ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""           ,""           ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""           ,""        ,              ,            ,             ,              ,            ,         })

   //Campos referente ao tratamento tabela EYI - Dados Complementares do Exportador.
   o:TableData("SX3"  ,{"EYI"         ,"06"       ,"EYI_EMPEXE","C"      ,3           ,0           ,"Cod.Emp.Exec."  ,"Cod.Emp.Exec." , "Cod.Emp.Exec."  , "Codigo Empresa Execução","Codigo Empresa Execução","Codigo Empresa Execução","@!", /*"Vazio() .OR. ExistCpo('SY5',M->EYI_EMPEXE)" NAO VALIDAR O CODIGO DO LOGIX*/""        ,TODOS_MODULOS  ,""      ,/*"SY5" NAO VALIDAR CODIGO LOGIX*/""      ,0         ,TAM+DEC       ,""          ,""            ,""           ,"S"         ,"R"         ,""           ,"N"           ,""          ,""         ,""           ,""            ,""           ,""         ,""          ,/*"061" NAO VALIDAR CODIGO LOGIX*/""       ,"2"         ,""        ,""            ,""           ,""           ,""            ,""           ,""         })
   o:TableData("SX3"  ,{"EYI"         ,"07"       ,"EYI_FILEXE","C"      ,2           ,0           ,"Cod.Fil.Exec."  ,"Cod.Fil.Exec." , "Cod.Fil.Exec."  , "Codigo Filial Execução" ,"Codigo Filial Execução" ,"Codigo Filial Execução" ,"@!", "Vazio() .OR. ExistCpo('SM0',cEmpAnt+M->EYI_FILEXE)",TODOS_MODULOS  ,""      ,"SM0"      ,0         ,TAM+DEC       ,""          ,""            ,""           ,"S"         ,"R"         ,""           ,"N"           ,""          ,""         ,""           ,""            ,""           ,""         ,""          ,"033"       ,"2"         ,""        ,""            ,""           ,""           ,""            ,""           ,""         })
   
   //Alteração dos Campos do Cadastro dos Eventos Contabeis. 
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC"                          ,"X3_DESCSPA"                          ,"X3_DESCENG"                          ,"X3_PICTURE"             ,"X3_VALID" ,"X3_USADO"   ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"   ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{'EC6'       ,          ,'EC6_NATFIN','C'      ,10          ,0           ,'Tp.Despesa','Nat. Fina.','Nat. Fina.','Natureza dos títulos'     ,'Natureza dos títulos'     ,'Natureza dos títulos'     ,"@!"                     ,''         ,TODOS_MODULOS,''          ,''  ,0         ,              ,          ,            ,           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,''       ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{'EC6'       ,          ,'EC6_TPTIT' ,'C'      ,3           ,0           ,'Tp. Titulo','Tipo Fina.','Tipo Fina.','Tipo de título  '           ,'Tipo de título'           ,'Tipo título  '           ,"@!"                     ,''         ,TODOS_MODULOS,''          ,''   ,0         ,              ,          ,            ,           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,''       ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{'EC6'       ,          ,'EC6_MOTBX ','C'      ,3           ,0           ,'Mot.Baixa ','Mot.Baixa ','Mot.Baixa ','Mot. baixa no financeiro'            ,'Mot. baixa no financeiro'            ,'Mot. baixa no financeiro'            ,"@!"                     ,''         ,TODOS_MODULOS,''          ,       ,0         ,              ,          ,            ,           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,''       ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })
   

   //Inclusão do campo Sequencia na tabela de Despesas Exportadas.
   o:TableData("SX3"  ,{'EET'       ,"41"      ,'EET_SEQ'   ,'C'      ,3           ,0           ,'Seq. Desp.','Seq. Desp.','Seq. Desp.','Sequencia das Despesas'              ,'Sequencia das Despesas'              ,'Sequencia das Despesas'              ,"@!"                         ,''         ,NAO_USADO    ,''          ,       ,0         ,              ,          ,            ,           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,''       ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })   
  
   //Alteraçao do campo Código de Historico - Eventos Contabeis - AOM 26/01/2012.
   o:TableData("SX3"  ,{'EC6'       ,          ,'EC6_COD_HI','C'      ,3           ,0           ,'Codigo Hist.',                  ,                 ,                         ,                                      ,                                      ,                         ,''         ,TODOS_MODULOS,            ,''     ,0         ,              ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,''       ,           ,           ,           ,         ,            ,           ,           ,            ,           ,         })   
   

   //Campos Relação de Integração - EEM
   
   //** AAF - RELACIONAMENTO PRECISA SER POR ITEM, POIS O LANCAMENTO É FEITO POR CENTRO DE CUSTO.
   //o:TableData("SX3"  ,{"EEM"       ,"32"      ,"EEM_RELACA","C"      ,15          ,0           ,"Nr.Relacao"  ,"Nr.Relacao"      ,"Nr.Relacao"     ,"Numero de Relacionamento",""                                   ,""                                     , "@!"                     ,""         ,NAO_USADO  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })
   //o:TableData("SX3"  ,{"EEM"       ,"33"      ,"EEM_LANCAM","C"      ,03          ,0           ,"Lancamento"  ,"Lancamento"      ,"Lancamento"     ,"Lancamento "             ,""                                   ,""                                     , "@!"                     ,""         ,NAO_USADO  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })
   
   o:TableData("SX3"  ,{"EES"       ,      ,"EES_RELACA","C"      ,15          ,0           ,"Nr.Relacao"  ,"Nr.Relacao"      ,"Nr.Relacao"     ,"Numero de Relacionamento",""                                   ,""                                     , "@!"                     ,""         ,NAO_USADO  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })
   o:TableData("SX3"  ,{"EES"       ,      ,"EES_LANCAM","C"      ,03          ,0           ,"Lancamento"  ,"Lancamento"      ,"Lancamento"     ,"Lancamento "             ,""                                   ,""                                     , "@!"                     ,""         ,NAO_USADO  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })
   //**
   
   o:TableData("SX3"  ,{"EEM"       ,"34"      ,"EEM_NFCS"  ,"C"      ,50          ,0           ,"NF Comp.  "  ,"NF Comp.  "      ,"NF Comp.  "     ,"NF Comp.  "              ,""                                   ,""                                     , "@!"                     ,""         ,EEC_USADO  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })
   o:TableData("SX3"  ,{"EEM"       ,          ,"EEM_TIPONF",         ,            ,            ,              ,                  ,                 ,                          ,                                     ,                                       ,                          ,"Pertence('123') .And. If(FindFunction('NF400Valid'),NF400Valid(),.T.)"         ,              ,          ,            ,           ,           ,           ,            ,            ,            ,         ,            ,            ,            ,         ,           ,            ,          ,         ,            ,          ,           ,             ,            ,          ,           ,             ,           ,         })     //NCF - 16/05/2014
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
   //Inclusao do campo ECI_PORTAD - BAK
   o:TableData("SX3"  ,{"ECI"       ,"09"      ,"ECI_PORTAD","C"      ,04          ,0           ,"Portador"    ,"Portador"        ,"Portador"       ,"Portador da Baixa"       ,""                                   ,""                                     , "@!"                     ,""         ,TODOS_AVG  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })
   o:TableData("SX3"  ,{"ECI"       ,"10"      ,"ECI_TPPORT","C"      ,01          ,0           ,"Tip. Port."    ,"Tip. Port."        ,"Tip. Port."       ,"Tipo Portador da Baixa"       ,""                                   ,""                                     , "@!"                     ,""         ,TODOS_AVG  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })

   //Inclusao dos campos de portador na tabela Tipos de Financiamento
   o:TableData("SX3"  ,{"EF7"       ,          ,"EF7_PORTAD","C"      ,04          ,0           ,"Portador"    ,"Portador"        ,"Portador"       ,"Portador da Baixa"       ,""                                   ,""                                     , "@!"                     ,""         ,TODOS_AVG  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })
   o:TableData("SX3"  ,{"EF7"       ,          ,"EF7_TPPORT","C"      ,01          ,0           ,"Tip. Port."    ,"Tip. Port."        ,"Tip. Port."       ,"Tipo Portador da Baixa"       ,""                                   ,""                                     , "@!"                     ,""         ,TODOS_AVG  ,""           ,""      ,0          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""          ,""        ,""       ,            ,          ,           ,             ,           ,         })

   //Campo Numero de Lote Contabil - EF3
   o:TableData("SX3"  ,{"EF3"        ,"67"     ,"EF3_NRLOTE","C"       ,10           ,0            ,"Nr.Lote Cont" ,"Nr.Lote Cont"  ,"Nr.Lote Cont"  ,"Numero Lote Contabil"   ,""            ,""           , "@!"      ,""                               ,TODOS_MODULOS ,""           ,""      ,0          ,TAM+DEC        ,""         ,""           ,""          ,"S"          ,""          ,"R"          ,"N"          ,""            ,""        ,""           ,""            ,""           ,""        ,""           ,""          ,""          ,""        ,              ,            ,             ,              ,            ,         })


   //Campo Natureza no cadastro de Eventos Contábeis - AOM - 12/01/2012
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO", "X3_DECIMAL","X3_PICTURE","X3_VALID","X3_USADO"      ,"X3_RESERV"},2)
   o:TableData("SX3"  ,{"EC6_NATURE",04           ,0              , "9999"      , ""       ,TODOS_MODULOS   ,TAM+DEC      })
 
   /* FSM - 26/01/2012 - Obrigatoriedade do Campo EF3_TX_MOE */
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_RESERV", "X3_OBRIGAT" },2)   
   o:TableData("SX3"  ,{"EF3_TX_MOE" , TAM+DEC, "N"   })
   o:TableData("SX3"  ,{"EEE_DCRED"  ,        , "N"   })
      
   //FSM - Corrigir error log na inclusao de encargos
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)   
   
   //NCF - Alterar ordem dos campos
   //o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_ORDEM"},2)   
   //o:TableData("SX3"  ,{"EF1_DTCRED" ,"12"  })
   
   //NCF - Implementação do campo que desabilita a integração de título para evento de contrato quando o mesmo for contabilizado.
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA"  ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"          ,"X3_DESCENG"           ,"X3_PICTURE","X3_VALID" ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"    ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})   
   o:TableData(  "SX3",{"EC6"       ,"33"      ,"EC6_DESINT","C"      ,1           ,0           ,"Des.Integ.?","Des.Integ.?","Des.Integ.?" ,"Desativa Integração?","Desativa Integração?","Desativa Integração?" ,""          ,""         ,TODOS_AVG ,""          ,""     ,0         ,USO        ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,"N"         ,""          ,"1=Sim;2=Sem Liquidação;3=Não Desabilita","1=Sim;2=Sem Liquidação;3=Não Desabilita" ,"1=Sim;2=Sem Liquidação;3=Não Desabilita",""          ,""       ,""         ,""         ,"2"        ,""       ,            ,           ,           ,            ,           ,         })
 
   o:TableStruct("HELP" ,{"NOME"      ,"PROBLEMA"                                                                                                                                                                                           ,"SOLUCAO"})
   o:TableData(  "HELP" ,{"EC6_DESINT","Este campo tem por finalidade desativar o disparo da integração que gera título no ERP Externo para este evento. Sua funcionalidade está restrita à integração com outros ERP's via mensagem única" ,""       })   
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)
   o:TableData("SX3"  ,{"EF8_FORN"  ,TODOS_MODULOS  })
   o:TableData("SX3"  ,{"EF8_LOJA"  ,TODOS_MODULOS  })

   /*===================================== *
   ***************** SX7 *****************
   * ===================================== */
   //Estrutura do SX7:
   o:TableStruct("SX7",{"X7_CAMPO"    ,"X7_SEQUENC" ,"X7_REGRA"                       ,"X7_CDOMIN"  ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"    , "X7_CONDIC"            ,"X7_PROPRI"})
   
   //Gatilho do Campo - FSM - 26/12/2011
   o:TableData("SX7"  ,{"EE7_IMPORT"  ,"008"        ,"AP100FobImport('EE7_INCOTE')" ,"EE7_INCOTE" ,"P"       , "N"       , ""         , 0         , " "           , "Empty(M->EE7_INCOTE)" ,  "S"      })
   o:TableData("SX7"  ,{"EE7_IMLOJA"  ,"008"        ,"AP100FobImport('EE7_INCOTE')" ,"EE7_INCOTE" ,"P"       , "N"       , ""         , 0         , " "           , "Empty(M->EE7_INCOTE)" ,  "S"      })
   
   //AAF 30/01/2012 - Não sobrescrever a embalagem e quantidade digitada no pedido.
   o:TableStruct("SX7",{"X7_CAMPO"    , "X7_SEQUENC","X7_CONDIC"})
   o:TableData("SX7"  ,{"EE8_COD_I"   ,"002"        ,"Empty(M->EE8_EMBAL1)"})
   o:TableData("SX7"  ,{"EE8_COD_I"   ,"004"        ,"Empty(M->EE8_QE)"    })
   
   //NCF 30/10/2013 - Permitir gatilho de cálculo do valor pela taxa de câmbio na Integração Logix com EEC/EFF 
   //o:TableData("SX7"  ,{"EEQ_TX"      ,"001"        ,"!lFinanciamento"    })
   //o:TableData("SX7"  ,{"EEQ_TX"      ,"002"        ,""    })
   //NCF 10/07/2014 - Não gatilhar campos chave na alteração de cambial na Integração Logix com EEC/EFF (perde referência ao buscar cambiais na FFC)
   o:TableData("SX7"  ,{"EEQ_CODEMP"  ,"001"        ,'!AVFLAGS("EEC_LOGIX")'})
   o:TableData("SX7"  ,{"EEQ_CODEMP"  ,"002"        ,'!AVFLAGS("EEC_LOGIX")'})   
   
   /*===================================== *
   **************** MENU******************
   * ===================================== */  
   //Criação de chamada de Menu - SIGAEFF
   //Estrutura padrao:   MODULO   ,FUNÇÃO    ,CAMINHO           ,FUNÇÃO SUPERIOR   , TITULO PORT.             ,TITULO ESP.             ,TITULO ENG.              ,TIPO,TABELAS       ,ACCESS      ,OWNER
   o:TableData("MENU",{"SIGAEFF"  ,"EFFEX103",{"Miscelanea"}    ,""                ,{"Lctos para Contab"      ,"Lctos para Contab"     ,"Lctos para Contab"}     ,"1" ,{"EF1"}       ,"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEFF"  ,"EFFEX104",{"Miscelanea"}    ,""                ,{"Cancelam. Contab"       ,"Cancelam. Contab"      ,"Cancelam. Contab"}      ,"1" ,{"EF1","EF3"} ,"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEEC"  ,"EECREG85",{"Miscelanea"}    ,""                ,{"Registro 85"            ,"Registro 85"           ,"Registro 85"}           ,"1" ,{"EEC"}       ,"xxxxxxxxxx","0"  })
   o:TableData("MENU",{"SIGAEEC"  ,"EECNF400",{"Atualizações"}  ,""                ,{"Notas Fiscais de Saida" ,"Notas Fiscais de Saida","Notas Fiscais de Saida"},"1" ,{"EEM","EES"} ,"xxxxxxxxxx","0"  })
  
   /*===================================== *
   **************** SX6 ******************
   * ===================================== */   
   o:TableStruct("SX6",{"X6_FIL"       ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                              ,"X6_DESC1"                                          ,"X6_DESC2"                                       ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EECI010" ,"L"      ,"Habilita integração do Módulo SIGAEEC"                   ," via Mensagem Unica."                              ,""                                               ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"S"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0205" ,"C"      ,"Tipo do Documento para Emb. de exportacao"               ,""                                                  ,""                                               ,""          ,""          ,"XP"        ,"XP"        ,"XP"        ,"S"        ,"S"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0206" ,"C"      ,"Embalagem padrao para pedido de exportacao    "          ,"integrado via Mensagem Unica"                      ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0207" ,"C"      ,"Cond. de Pagto padrao para pedido de exportacao"         ,"integrado via Mensagem Unica"                      ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })      
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0208" ,"C"      ,"Via de Transp. padrao para pedido de exportacao"         ,"integrado via Mensagem Unica"                      ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })      
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0209" ,"C"      ,"Incoterm padrao para pedido de exportacao"               ,"integrado via Mensagem Unica"                      ,""                                               ,""          ,""          ,"INI"       ,"INI"       ,"INI"       ,"S"        ,"S"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0210" ,"C"      ,"Centro de Custo padrao para titulo de adiantam"          ,"ento de exportação integrado por mensagem unica."  ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })         
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0215" ,"C"      ,"Portador da conta para baixa do titulo a "               ,"receber"                                           ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })            
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0216" ,"C"      ,"Tipo do Portador da conta para baixa do titulo "         ,"a receber"                                         ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })         
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0220" ,"C"      ,"Parametro para codigo da embalagem na "                  ,"integracao"                                        ,""                                               ,""          ,""          ,"PRD.:"     ,"PRD.:"     ,"PRD.:"     ,"S"        ,"S"      })         

   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EEC0027" ,"C"      ,"Indica qual valor a ser enviado na integração de v"      ,"ariação cambial de nota fiscal via mensagem única.","1=Variação NF x Embarque;2=Valor atualizado NF" ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EEC0028" ,"C"      ,"Codigo do Portador da Baixa de títulos do tipo"          ,"Comissão a Deduzir da Fatura"                      ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EEC0029" ,"C"      ,"Tipo do Portador da Baixa de títulos do tipo"            ,"Comissão a Deduzir da Fatura"                      ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })         
   //o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EEC0030" ,"C"      ,"Codigo do Portador da Baixa de títulos do tipo"          ,"Comissão por conta Gráfica"                        ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })            
   //o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EEC0031" ,"C"      ,"Tipo do Portador da Baixa de títulos do tipo"            ,"Comissão por conta Gráfica"                        ,""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })         
   //o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EEC0040" ,"C"      ,"Define qual a data a ser exibida no FollowUp de   "      ,"Cambio, onde 1= Data do Embarque                  ",""                                               ,""          ,""          ,""          ,""          ,""          ,"S"        ,"S"      })         
   
   /* AAf 31/07/2015 - parametro duplicado no update.
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0220" ,"C"      ,"Parametro para codigo da embalagem na "                  ,"integracao"                                        ,""                                               ,""          ,""          ,"PRD.:"     ,"PRD.:"     ,"PRD.:"     ,"S"        ,"S"      })         
   */
   /*===================================== *
   **************** SX5 ******************
   * ===================================== */   
   o:TableStruct("SX5",{"X5_FILIAL"   ,"X5_TABELA","X5_CHAVE","X5_DESCRI"  },1)
   //o:TableData("SX5"  ,{xFilial('SX5'),"C0"       ,"A"       ,"Adiantamento (Inclusao)"})
   //o:TableData("SX5"  ,{xFilial('SX5'),"C0"       ,"B"       ,"Adiantamento (Compensacao)"})
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_F3"},2)
   o:TableData("SX3"  ,{"EEA_CLADOC","CU"})
   o:TableData("SX3"  ,{"EEA_TIPDOC","YD"})
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)
   o:TableData(  "SX3",{"Y9_DAP"    ,TODOS_MODULOS})
   o:TableData(  "SX3",{"EE8_DSCQUA",NAO_USADO})

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_GRPSXG"},2)
   o:TableData("SX3"  ,{"EE7_IMPORT"  ,"001"  })
   o:TableData("SX3"  ,{"EE7_CONSIG"  ,"001"  })
   o:TableData("SX3"  ,{"EE7_BENEF"   ,"001"  })
   o:TableData("SX3"  ,{"EE7_CLIENT"  ,"001"  })
   o:TableData("SX3"  ,{"EE7_EXPORT"  ,"001"  })
   o:TableData("SX3"  ,{"EE7_FORN"    ,"001"  })
   o:TableData("SX3"  ,{"EEC_IMPORT"  ,"001"  })
   o:TableData("SX3"  ,{"EEC_CONSIG"  ,"001"  })
   o:TableData("SX3"  ,{"EEC_BENEF"   ,"001"  })
   o:TableData("SX3"  ,{"EEC_FORN"    ,"001"  })
   o:TableData("SX3"  ,{"EEC_CLIENT"  ,"001"  })
   o:TableData("SX3"  ,{"EEC_EXPORT"  ,"001"  })
   o:TableData("SX3"  ,{"EE8_FORN"    ,"001"  })
   o:TableData("SX3"  ,{"EE8_FABR"    ,"001"  })
   o:TableData("SX3"  ,{"EE9_FORN"    ,"001"  })
   o:TableData("SX3"  ,{"EE9_FABR"    ,"001"  })
   o:TableData("SX3"  ,{"Y5_FORNECE"  ,"001"  })
   o:TableData("SX3"  ,{"EEQ_IMPORT"  ,"001"  })
   o:TableData("SX3"  ,{"EEQ_FORN"    ,"001"  })
   o:TableData("SX3"  ,{"EF3_FORN"    ,"001"  })  
   o:TableData("SX3"  ,{"Y5_COD"      ,"001"  })
   o:TableData("SX3"  ,{"EYI_COD"     ,"001"  })
   o:TableData("SX3"  ,{"EET_FORNEC"  ,"001"  })   
   o:TableData("SX3"  ,{"EEB_FORNEC"  ,"001"  })
   o:TableData("SX3"  ,{"EXJ_COD"     ,"001"  })
   
   o:TableData("SX3"  ,{"EEN_IMPORT"  ,"001"  })
   o:TableData("SX3"  ,{"EXL_FODI"    ,"001"  })
   o:TableData("SX3"  ,{"EXL_FOFA"    ,"001"  })     
   o:TableData("SX3"  ,{"EXL_FOFR"    ,"001"  })
   o:TableData("SX3"  ,{"EXL_FOSE"    ,"001"  })   
   
   SX3->(dbSetOrder(2),dbSeek("EEB_CODAGE"))
   
   o:TableStruct("SXG",{"XG_GRUPO", "XG_DESCRI"                      , "XG_DESSPA", "XG_DESENG", "XG_SIZEMAX", "XG_SIZEMIN", "XG_SIZE", "XG_PICTURE"})
   o:TableData("SXG"  ,{"089"     , "Codigo Empresa Export / Despac" ,            ,            , "15"        , "3"         , SX3->X3_TAMANHO    , "@!"  })

   o:TableStruct("SX3",{"X3_CAMPO"    ,"X3_GRPSXG", "X3_TAMANHO"},2)
   o:TableData("SX3"  ,{"EEB_CODAGE"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EE9_CODAGE"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EE8_CODAGE"  ,"089", SX3->X3_TAMANHO  })
   
   o:TableData("SX3"  ,{"EE6_AGENTE"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EE6_AGENT1"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EE6_AGENT2"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EE6_AGENT3"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EE6_AGENT4"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EE6_AGENT5"  ,"089", SX3->X3_TAMANHO  })
   
   o:TableData("SX3"  ,{"EET_CODAGE"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EEU_CODAGE"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EEQ_CODEMP"  ,"089", SX3->X3_TAMANHO  })
   
   o:TableData("SX3"  ,{"EXL_ARMADO"  ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EXL_EMFR"    ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EXL_EMSE"    ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EXL_EMFA"    ,"089", SX3->X3_TAMANHO  })
   o:TableData("SX3"  ,{"EXL_EMDI"    ,"089", SX3->X3_TAMANHO  })

   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_GRPSXG"},2)
   //o:TableData("SX3"  ,{"EEK_CODIGO" ,"030"      })
   //o:TableData("SX3"  ,{"EEK_EMB"    ,"030"      })
   //o:TableData("SX3"  ,{"EE5_CODEMB" ,"030"      })
   //o:TableData("SX3"  ,{"B1_CODEMB"  ,"030"      })
   o:TableData("SX3"  ,{"EYJ_COD"    ,"030"      })  
   
   /* AAF 10/08/2015 - Removido ajuste pois os grupos de campos ja estão corrigidos agora.
   //NCF - Alterações em tamanho de campos não contempladas via inclusão automatica dos campos em um grupo de campos.
   //      Não subir alterações para o ATUSX
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO"         },2)
   o:TableData("SX3"  ,{"EEN_IMPORT", AvSX3("EE7_FORN",3) })
   o:TableData("SX3"  ,{"EXL_FODI"  , AvSX3("EE7_FORN",3) })
   o:TableData("SX3"  ,{"EXL_FOFA"  , AvSX3("EE7_FORN",3) })     
   o:TableData("SX3"  ,{"EXL_FOFR"  , AvSX3("EE7_FORN",3) })
   o:TableData("SX3"  ,{"EXL_FOSE"  , AvSX3("EE7_FORN",3) }) 
   o:TableData("SX3"  ,{"EE9_CODAGE", AvSX3("EE7_FORN",3) })      
   */
   
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                                                    ,"DESCRICAO"                                                  ,"DESCSPA"                                                   ,"DESCENG"                                                   ,"PROPRI"})
   o:TableData("SIX"  ,{"EES"   ,"1"     ,"EES_FILIAL+EES_PREEMB+EES_NRNF+EES_SERIE+EES_PEDIDO+EES_SEQUEN+EES_FATSEQ","Embarque + Nota + Serie + Pedido + Sequencia + Seq. Fatura" ,"Embarque + Nota + Serie + Pedido + Sequencia + Seq. Fatura","Embarque + Nota + Serie + Pedido + Sequencia + Seq. Fatura","S"     })
   o:TableData("SIX"  ,{"EES"   ,"4"     ,"EES_FILIAL+EES_PEDIDO+EES_SEQUEN+EES_NRNF"                                ,"Pedido + Sequencia + Nota"                                  ,"Pedido + Sequencia + Nota"                                 ,"Pedido + Sequencia + Nota"                                 ,"S"     })   

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_DESCRIC"      ,"X3_PICTURE" ,"X3_VALID"      ,"X3_USADO"     ,"X3_RELACAO","X3_F3","X3_RESERV"             ,"X3_TRIGGER","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_CBOX","X3_WHEN"                 ,"X3_INIBRW","X3_FOLDER"},2)
   o:TableData("SX3"  ,{"EEM"        ,"02"       ,"EEM_PREEMB" ,"C"       ,20           ,0             ,"Embarque" ,"Codigo Embarque","@!"          ,""               ,EEC_USADO      ,              ,""      ,NOME+TIPO+ORDEM+USO    ,             ,"S"         ,"V"         ,              ,"N"           ,          ,                           ,             ,             })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_PICTURE"             ,"X3_VALID"      ,"X3_USADO"     ,"X3_RELACAO","X3_F3","X3_RESERV"             ,"X3_TRIGGER","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_CBOX","X3_WHEN"                 ,"X3_INIBRW","X3_FOLDER"},2)
   o:TableData("SX3"  ,{"EEM"       ,"04"      ,"EEM_NRNF"   ,"C"      ,20          ,0           ,"@!"                     ,"If(FindFunction('NF400Valid'),NF400Valid(),NaoVazio())"  ,EEC_USADO      ,            ,       ,NOME+TIPO+USO         ,            ,           ,           ,            ,"Ç"         ,         ,"INCLUI"                  ,""         ,           })
   o:TableData("SX3"  ,{"EEM"       ,"05"      ,"EEM_SERIE"  ,"C"      ,05          ,0           ,"@!"                     ,                ,EEC_USADO      ,            ,       ,NOME+TIPO+USO         ,            ,           ,           ,            ,"Ç"         ,         ,"INCLUI"                  ,""         ,           })
   o:TableData("SX3"  ,{"EEM"       ,"06"      ,"EEM_DTNF"   ,"D"      ,08          ,0           ,""                       ,                ,EEC_USADO      ,            ,       ,NOME+TIPO+USO         ,            ,           ,"A"        ,            ,"Ç"         ,         ,"INCLUI"                  ,""         ,           })
   o:TableData("SX3"  ,{"EEM"       ,"08"      ,"EEM_VLNF"   ,"N"      ,16          ,4           ,"@E 99,999,999,999.9999" ,"If(FindFunction('NF400Valid'),NF400Valid(),NaoVazio())"  ,               ,            ,       ,                      ,            ,           ,           ,            ,            ,         ,                          ,           ,           })
   o:TableData("SX3"  ,{"EEM"       ,"13"      ,"EEM_TXTB"   ,"N"      ,15          ,7           ,                         ,                ,               ,            ,       ,                      ,            ,           ,           ,            ,"Ç"         ,         ,                          ,           ,           })
   o:TableData("SX3"  ,{"EEM"       ,"25"      ,"EEM_CNPJ"   ,"C"      ,14          ,0           ,                         ,"If(FindFunction('NF400Valid'),NF400Valid(),Cgc(M->EEM_CNPJ))"  ,EEC_USADO      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,           ,           ,            ,            ,         ,                          ,           ,           })
   o:TableData("SX3"  ,{"EEM"       ,"24"      ,"EEM_MODNF"  ,"C"      ,2           ,0           ,                         ,""              ,EEC_USADO      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,           ,           ,            ,            ,         ,                          ,           ,           })
   
   o:TableData("SX3"  ,{"EES"       ,"02"      ,"EES_PREEMB" ,"C"      ,20          ,0           ,"@!"                     ,"If(FindFunction('NF400Valid'),(EXISTCHAV('EES') .And. NF400Valid()),EXISTCHAV('EES'))"  ,EEC_USADO      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,"S"        ,""         ,""          ,"N"         ,""       ,""                        ,""         ,""         })
   o:TableData("SX3"  ,{"EES"       ,"03"      ,"EES_NRNF"   ,"C"      ,20          ,0           ,"@!"                     ,"NaoVazio()"              ,EEC_USADO      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,"S"        ,""         ,""          ,"N"         ,""       ,""                        ,""         ,""         })
   o:TableData("SX3"  ,{"EES"       ,"06"      ,"EES_VLNF"   ,"N"      ,16          ,4           ,"@E 99,999,999,999.9999" ,"If(FindFunction('NF400Valid'),(Positivo() .And. NF400Valid()),Positivo())"  ,               ,            ,       ,                      ,            ,           ,           ,            ,""         ,         ,                          ,           ,           })//LGS-28/07/2014
   o:TableData("SX3"  ,{"EES"       ,"09"      ,"EES_VLMERC" ,"N"      ,16          ,4           ,"@E 99,999,999,999.9999" ,                ,               ,            ,       ,                      ,            ,           ,           ,            ,"Ç"         ,         ,                          ,           ,           })              
   o:TableData("SX3"  ,{"EES"       ,"10"      ,"EES_COD_I"  ,"C"      ,15          ,0           ,"@!"                     ,                ,               ,            ,"SB1"  ,                        ,            ,"S"        ,"A"        ,"R"         ,            ,         ,"",           ,           })   
   o:TableData("SX3"  ,{"EES"       ,"11"      ,"EES_PEDIDO" ,"C"      ,20          ,0           ,"@!"                     ,"If(FindFunction('NF400Valid'),NF400Valid(),.T.)"  ,               ,            ,"EE7"  ,                      ,"S"         ,           ,           ,            ,"Ç"         ,         ,""                        ,           ,           })   
   o:TableData("SX3"  ,{"EES"       ,"12"      ,"EES_SEQUEN" ,"C"      ,06          ,0           ,                         ,"If(FindFunction('NF400Valid'),NF400Valid(),.T.)"  ,               ,            ,"EE8"  ,                      ,"S"         ,           ,""         ,"R"         ,"Ç"         ,         ,""                        ,           ,           })   
   o:TableData("SX3"  ,{"EES"       ,"21"      ,"EES_CNPJ"   ,"C"      ,14          ,0           ,                         ,                ,EEC_USADO      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,           ,           ,            ,            ,         ,                          ,           ,           })
   o:TableData("SX3"  ,{"EES"       ,"22"      ,"EES_FATSEQ" ,"C"      ,4           ,0           ,                         ,                ,               ,            ,       ,                      ,            ,           ,           ,            ,            ,         ,                          ,           ,           })

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_TRIGGER", "X3_RESERV"})
   o:TableData(  "SX3",{"EES"       ,"EES_QTDE","S"         , TAM+DEC}) 

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_TAMANHO"})
   o:TableData(  "SX3",{"SA6"       ,"A6_DVAGE","2"         })
   o:TableData(  "SX3",{"SA6"       ,"A6_DVCTA","2"         })
         
   // Campos incluidos
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    , "X3_DESCRIC"         , "X3_PICTURE"                   ,"X3_VALID"        ,"X3_USADO"     ,"X3_RELACAO","X3_F3","X3_RESERV"           ,"X3_TRIGGER","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_CBOX","X3_WHEN"                 ,"X3_INIBRW","X3_FOLDER"})
   o:TableData("SX3"  ,{"EEM"       ,"26"      ,"EEM_DESCON" ,"N"      ,16          ,4           ,"Vl.Desconto"  , "Valor do desconto"  , "@E 99,999,999,999.9999"       ,                  ,EEC_USADO      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,           ,           ,            ,            ,         ,                          ,           ,           })      
   o:TableData("SX3"  ,{"EES"       ,"25"      ,"EES_DESCON" ,"N"      ,16          ,4           ,"Vl.Desconto"  , "Valor do desconto"  , "@E 99,999,999,999.9999"       ,                  ,EEC_USADO      ,            ,       ,NOME+TIPO+ORDEM+USO   ,            ,           ,           ,            ,            ,         ,                          ,           ,           })      
   o:TableData("SX3"  ,{"EES"       ,"26"      ,"EES_QTDORI" ,"N"      ,15          ,3           ,"Qtde. Orig."  , "Quantidade Original", "@E 99,999,999,999.999"        ,                  ,EEC_USADO      ,            ,       ,NOME+TIPO+USO         ,"S"         ,"S"        ,"A"        ,"R"         ,            ,         ,                          ,           ,           })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_TRIGGER","X3_VALID"})
   o:TableData("SX3"  ,{"EES"       ,"EES_QTDDEV" , "S", "If(FindFunction('NF400Valid'),NF400Valid(),.T.)"})
   
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                                      ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"EE8"     , "1"     ,"01"    ,"DB"       ,"Itens do pedido"     ,"Itens do pedido"     ,"Itens do pedido"     ,"EE8"                                                            ,            })
   o:TableData("SXB"  ,{"EE8"     , "2"     ,"01"    ,"01"       ,"Pedido + Sequencia"  ,"Pedido + Sequencia"  ,"Pedido + Sequencia"  ,""                                                               ,            })
   o:TableData("SXB"  ,{"EE8"     , "4"     ,"01"    ,"01"       ,"Seq.Pedido"          ,"Seq.Pedido"          ,"Seq.Pedido"          ,"EE8_SEQUEN"                                                     ,            })
   o:TableData("SXB"  ,{"EE8"     , "4"     ,"01"    ,"02"       ,"Codigo Item"         ,"Codigo Item"         ,"Codigo Item"         ,"EE8_COD_I"                                                      ,            })
   o:TableData("SXB"  ,{"EE8"     , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"EE8->EE8_SEQUEN"                                                ,            })
   o:TableData("SXB"  ,{"EE8"     , "5"     ,"02"    ,""         ,""                    ,""                    ,""                    ,"EE8->EE8_COD_I"                                                 ,            })   
   o:TableData("SXB"  ,{"EE8"     , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"FiltroEE8()"                                                    ,            })   

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                                      ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"EECA"    , "1"     ,"01"    ,"DB"       ,"Processos"           ,"Processos"           ,"Processos"           ,"EEC"                                                            ,            })
   o:TableData("SXB"  ,{"EECA"    , "2"     ,"01"    ,"01"       ,"Embarque"            ,"Embarque"            ,"Embarque"            ,""                                                               ,            })
   o:TableData("SXB"  ,{"EECA"    , "4"     ,"01"    ,"01"       ,"Prep. Embarque"      ,"Prep. Embarque"      ,"Prep. Embarque"      ,"EEC_PREEMB"                                                     ,            })
   o:TableData("SXB"  ,{"EECA"    , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"EEC->EEC_PREEMB"                                                ,            })
   o:TableData("SXB"  ,{"EECA"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"Empty(EEC->EEC_DTEMBA)"                                         ,            })

   /* AAF 10/08/2015 - Não é mais necessário.
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"         ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                                      ,"XB_WCONTEM"})
   o:DelTableData("SXB"  ,{"EF3A"    , "1"     ,"01"    ,"DB"       ,"Eventos"           ,"Eventos"             ,"Eventos"             ,"EF3"                                                            ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "2"     ,"01"    ,"01"       ,"Evento"            ,"Evento"              ,"Evento"              ,""                                                               ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "4"     ,"01"    ,"01"       ,"Lote Contab."      ,"Lote Contab."        ,"Lote Contab."        ,"EF3_NRLOTE"                                                     ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "4"     ,"01"    ,"02"       ,"Dt. Evento"        ,"Dt. Evento"          ,"Dt. Evento"          ,"EF3_DT_EVE"                                                     ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "4"     ,"01"    ,"03"       ,"Evento"            ,"Evento"              ,"Evento"              ,"EF3_CODEVE"                                                     ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "5"     ,"01"    ,""         ,""                  ,""                    ,""                    ,"EF3_NRLOTE"                                                     ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "6"     ,"01"    ,""         ,""                  ,""                    ,""                    ,"EX104FtrLt(MV_PAR01,MV_PAR02,MV_PAR03)"                         ,            })
   */
   
   o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                                          ,"X7_CDOMIN"  ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"              ,"X7_CONDIC"                                        ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"EES_SEQUEN","001"       ,"If(FindFunction('NF400Gatilho'),NF400Gatilho(),'')","EES_COD_I"  ,"P"      ,"N"      ,""        ,""        ,""                      ,"Alltrim(M->EES_PEDIDO) <> '0'"                    ,"S"        })
   o:TableData("SX7"  ,{"EES_PEDIDO","001"       ,"If(FindFunction('NF400Gatilho'),NF400Gatilho(),'')","EES_SEQUEN" ,"P"      ,"N"      ,""        ,""        ,""                      ,"Alltrim(M->EES_PEDIDO) <> '0'"                    ,"S"        })           
   o:TableData("SX7"  ,{"EES_PEDIDO","002"       ,"If(FindFunction('NF400Gatilho'),NF400Gatilho(),'')","EES_COD_I"  ,"P"      ,"N"      ,""        ,""        ,""                      ,"Alltrim(M->EES_PEDIDO) <> '0'"                    ,"S"        })              
   o:TableData("SX7"  ,{"EES_QTDDEV","001"       ,'NF400Info("EES_QTDDEV")'                           ,"EES_QTDE"   ,"P"      ,"N"      ,""        ,""        ,""                      ,""                                                 ,"S"        })              
   o:TableData("SX7"  ,{"EES_QTDDEV","002"       ,'NF400Info("EES_VALDEV")'                           ,"EES_VALDEV" ,"P"      ,"N"      ,""        ,""        ,""                      ,""                                                 ,"S"        })
   o:TableData("SX7"  ,{"EES_QTDE"  ,"001"       ,'NF400Info("EES_QTDE")'                             ,"EES_QTDORI" ,"P"      ,"N"      ,""        ,""        ,""                      ,""                                                 ,"S"        })              

   //o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI" ,"XB_DESCSPA" ,"XB_DESCENG" ,"XB_CONTEM"     ,"XB_WCONTEM"})
   //o:TableData("SXB"  ,{"EYD"     ,"6"      ,"01"    ,"01"       ,            ,             ,             ,"SX5->X5_TABELA = 'YD'", })
   //o:TableData("SXB"  ,{"ECU"     ,"6"      ,"01"    ,"01"       ,            ,             ,             ,"SX5->X5_TABELA = 'CU'", })

   Aadd(o:aHelpProb,{"EES_CCERP" ,{"Codigo ERP para o centro de custo"}}) 
   Aadd(o:aHelpSol ,{"EES_CCERP" ,{"Codigo ERP para o centro de custo"}})
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"  ,"X3_TITSPA" ,"X3_TITENG"       ,"X3_DESCRIC"         ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"       ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"   ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EES"       ,          ,"EES_CCERP" ,"C"      ,8           ,0           ,"C. Custo"   ,"C. Custo"  ,"C. Custo"        ,"Centro de Custo"    ,""          ,""          , "@!"         ,""               ,EEC_USADO ,""          ,""     ,0         ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         })
  
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID"                                                            },2)
   o:TableData("SX3"  ,{"EEQ_MOEDA"  ,"NaoVazio() .And. ExistCpo('SYF') .And. AF200VALID('EEQ_MOEDA')"      }  )
   
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TAMANHO"},2)
   o:TableData("SX3"  ,{"EYE_FUNCT"  ,100         })

   o:TableStruct("SX6",{"X6_FIL" ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                             ,"X6_DESC1"                                        ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD"   ,"X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{         ,"MV_EEC0009" ,"C"      ,"Mascara para o pedido de exportaçao"    ," integrado via Mensagem Unica."                  ,""        ,""          ,""          ,"#EE7_PEDIDO#" ,"#EE7_PEDIDO#","#EE7_PEDIDO#","S"        ,"S"      })
   
   o:TableData("SX6"  ,{         ,"MV_EEC0025" ,"L"      ,"Se ligado, envia valor de título a receber com co"    ,"missão e baixa o valor da comissão."                  ,""        ,""          ,""          ,".T." ,".T.",".T.","S"        ,"S"      })
   
   //Define as empresas de destino das mensagens Financeiras, Contábeis e Bancárias
   o:TableData("SX6"  ,{         ,"MV_EEC0033" ,"C"      ,"Define a empresa de destino das mensagens de conta"    ,"a receber na integração via mensagem única.       "                  ,""        ,""          ,""          ,"" ,"","","S"        ,"S"      })
   o:TableData("SX6"  ,{         ,"MV_EEC0034" ,"C"      ,"Define a empresa de destino das mensagens contábeis"      ,"na integração via mensagem única."                  ,""        ,""          ,""          ,"" ,"","","S"        ,"S"      })
   o:TableData("SX6"  ,{         ,"MV_EEC0035" ,"C"      ,"Define a empresa de destino das mensagens bancárias"      ,"na integração via mensagem única."                  ,""        ,""          ,""          ,"" ,"","","S"        ,"S"      })
   o:TableData("SX6"  ,{         ,"MV_EEC0036" ,"C"      ,"Define a empresa de destino das mensagens de conta"    ,"a pagar na integração via mensagem única.       "                  ,""        ,""          ,""          ,"" ,"","","S"        ,"S"      })   

   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"          ,"X3_DESCENG"          ,"X3_PICTURE","X3_VALID"     ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"   ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EE7"        ,""       ,"EE7_PEDERP" ,"C"      ,20          ,0           ,"Pedido ERP","Pedido ERP","Pedido ERP"  ,"Pedido de origem ERP","Pedido de origem ERP","Pedido de origem ERP","@!"        ,               ,NAO_USADO ,            ,       ,          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EE8"        ,""       ,"EE8_PEDERP" ,"C"      ,20          ,0           ,"Pedido ERP","Pedido ERP","Pedido ERP"  ,"Pedido de origem ERP","Pedido de origem ERP","Pedido de origem ERP","@!"        ,               ,NAO_USADO ,            ,       ,          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EES"        ,""       ,"EES_PEDERP" ,"C"      ,20          ,0           ,"Pedido ERP","Pedido ERP","Pedido ERP"  ,"Pedido de origem ERP","Pedido de origem ERP","Pedido de origem ERP","@!"        ,               ,EEC_USADO ,            ,       ,          ,TAM+DEC       ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   Aadd(o:aHelpProb,{"EE7_PEDERP",{"Pedido de origem ERP"}}) 
   Aadd(o:aHelpSol ,{"EE7_PEDERP",{"Pedido de origem ERP"}})
   Aadd(o:aHelpProb,{"EE8_PEDERP",{"Pedido de origem ERP"}}) 
   Aadd(o:aHelpSol ,{"EE8_PEDERP",{"Pedido de origem ERP"}})
   Aadd(o:aHelpProb,{"EES_PEDERP",{"Pedido de origem ERP"}}) 
   Aadd(o:aHelpSol ,{"EES_PEDERP",{"Pedido de origem ERP"}}) 
   Aadd(o:aHelpProb,{"EES_QTDORI",{"Quantidade Original"}})    
   Aadd(o:aHelpSol ,{"EES_QTDORI",{"Quantidade Original Faturada"}})       
   Aadd(o:aHelpProb,{"EF3_DTOREV",{"Data de Liquidação do Evento"}})
   Aadd(o:aHelpSol ,{"EF3_DTOREV",{"Este campo armazena a data de Liquidação do Evento."}})    
        
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TAMANHO"},2)
   o:TableData("SX3"  ,{"Y9_DSCPAIS" ,25          })
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TAMANHO","X3_DECIMAL","X3_PICTURE"},2)
   o:TableData("SX3"  ,{"EYH_QTDEMB",14           ,3           ,"@E 99,999,999.999" })
   o:TableData("SX3"  ,{"EYH_RELSUP",14           ,3           ,"@E 99,999,999.999" })   
   o:TableData("SX3"  ,{"A1_TEL"    ,20           ,0           ,"" })
   o:TableData("SX3"  ,{"A1_FAX"    ,20           ,0           ,"" })
   
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_RESERV"},2)
   o:TableData(  "SX3",{"EE7_FRPREV" ,USO+DEC    }  )
   o:TableData(  "SX3",{"EE7_FRPCOM" ,USO+DEC    }  )           
   o:TableData(  "SX3",{"EE7_SEGPRE" ,USO+DEC    }  )
   o:TableData(  "SX3",{"EE7_DESPIN" ,USO+DEC    }  )
   o:TableData(  "SX3",{"EE7_DESCON" ,USO+DEC    }  )
   
   o:TableData(  "SX3",{"EXL_VDSE" ,TAM+DEC}  )
   o:TableData(  "SX3",{"EXL_PASE" ,TAM+DEC}  )
   o:TableData(  "SX3",{"EXL_VDFR" ,TAM+DEC}  )
   o:TableData(  "SX3",{"EXL_PAFR" ,TAM+DEC}  )
   o:TableData(  "SX3",{"EXL_VDFA" ,TAM+DEC}  )
   o:TableData(  "SX3",{"EXL_PAFA" ,TAM+DEC}  )
   o:TableData(  "SX3",{"EXL_VDDI" ,TAM+DEC}  )
   o:TableData(  "SX3",{"EXL_PADI" ,TAM+DEC}  )
   
   o:TableStruct("SX7",{"X7_CAMPO"   ,"X7_SEQUENC","X7_REGRA"                                                                                    ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC"                                ,"X7_PROPRI"},1)
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"001"       ,'BUSCATAXA(EEC->EEC_MOEDA,M->EEQ_PGT)'                                                        ,'EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsEmb")="L" .And. lIsEmb = .T.'    ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"002"       ,'BuscaTaxa(Posicione("EXJ",1,xFilial("EXJ")+SA1->A1_COD+SA1->A1_LOJA,"EXJ_MOEDA"),M->EEQ_PGT)','EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("cTipoCad")="C" .AND. cTipoCad="I"'  ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"003"       ,'BUSCATAXA(EE7->EE7_MOEDA,M->EEQ_PGT)'                                                        ,'EEQ_TX'    ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsPed")="L" .AND. lIsPed = .T.'    ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"004"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'TYPE("LISEMB")="U"'                       ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"005"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'TYPE("LISEMB")<>"U" .AND. LISEMB'         ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"006"       ,"0"                                                                                           ,"EEQ_TX"    ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"                        ,"S"        }  ) 
   o:TableData("SX7"  ,{"EEQ_PGT"    ,"007"       ,"0"                                                                                           ,"EEQ_EQVL"  ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_PGT)"                        ,"S"        }  ) 
   
   o:TableData("SX7"  ,{"EEQ_TX"     ,"001"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,' '                                        ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_TX"     ,"002"       ,"0"                                                                                           ,"EEQ_EQVL"  ,"P"      ,"N"      ,""        ,"0"       ,""        ,"Empty(M->EEQ_TX)"                         ,"S"        }  ) 
   o:TableData("SX7"  ,{"EEQ_TX"     ,"003"       ,"M->EEQ_TX*M->EEQ_VM_REC"                                                                     ,"EEQ_EQVL"  ,"P"      ,"N"      ,''        ,''        ,          ,'IsInCallStack("EECAF500")'                ,"S"        }  )
   
   //o:TableData("SX7"  ,{"EEQ_TX"     ,"002"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'lFinanciamento'                           ,"S"        }  )  
   o:TableData("SX7"  ,{"EEQ_VL"     ,"001"       ,"M->EEQ_VL-M->EEQ_DESCON"                                                                     ,'EEQ_VM_REC','P'      ,'N'      ,          ,          ,          ,'!lFinanciamento'                          ,"S"        }  )
   o:TableData("SX7"  ,{"EEQ_VL"     ,"002"       ,"M->EEQ_TX*IF(Type('nTotFFC')='N',nTotFFC,M->EEQ_VLFCAM)"                                     ,'EEQ_EQVL'  ,'P'      ,'N'      ,          ,          ,          ,'Type("lIsEmb")="U" .and. !lFinanciamento' ,"S"        }  )   
   o:TableData("SX7"  ,{"EEQ_DESCON" ,"001"       ,"M->EEQ_VL-M->EEQ_DESCON"                                                                     ,'EEQ_VM_REC','P'      ,'N'      ,          ,          ,          ,'Type("lTelaVincula")="U".Or.lTelaVincula' ,"S"        }  )
   
   //** AAF 10/08/2015 - Unificação do update UELOGIX4 para o fluxo de envio do pedido ao ERP
   o:TableStruct("SX3", {"X3_ARQUIVO"  ,"X3_ORDEM" ,"X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"                    ,"X3_DESCSPA"                    ,"X3_DESCENG"                    ,"X3_PICTURE" ,"X3_VALID"                                                            ,"X3_USADO"         ,"X3_RELACAO"                                                               ,"X3_F3"     ,"X3_NIVEL"  ,"X3_RESERV"        ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                        ,"X3_CBOXSPA"                                                     ,"X3_CBOXENG"                                                     ,"X3_PICTVAR" ,"X3_WHEN"                                        ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"})
   o:TableData(  "SX3", { "EE7"        ,"C4"       ,"EE7_DTSLAP" ,"D"       ,8            ,0            ,"Dt.Sol.Ap.Pr" ,"Dt.Sol.Ap.Pr" ,"Dt.Sol.Ap.Pr" ,"Data Solic. Aprov. Proforma"   ,"Data Solic. Aprov. Proforma"   ,"Data Solic. Aprov. Proforma"   ,""           ,'AP100CRIT("EE7_DTSLAP")'                                             , TODOS_MODULOS     ,""                                                                         ,""          ,1           , ORDEM+USO         ,""         ,"S"           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,'AP100W("EE7_DTSLAP")'                           ,""          ,""          ,"1"         ,"N"     })
   o:TableData(  "SX3", { "EE7"        ,"C5"       ,"EE7_DTAPPE" ,"D"       ,8            ,0            ,"Dt.Aprv.Prof" ,"Dt.Aprv.Prof" ,"Dt.Aprv.Prof" ,"Data de Aprovacao da Proforma" ,"Data de Aprovacao da Proforma" ,"Data de Aprovacao da Proforma" ,""           ,'AP100CRIT("EE7_DTAPPE")'                                             , TODOS_MODULOS     ,""                                                                         ,""          ,1           , ORDEM+USO         ,""         ,"S"           ,""          ,"S"         ,""          ,""          ,""          ,""          ,""                                                               ,""                                                               ,""                                                               ,""           ,"lAPROVAPF"                                      ,""          ,""          ,"1"         ,"N"     })
     
   o:TableStruct("SX5",{"X5_FILIAL"     ,"X5_TABELA","X5_CHAVE","X5_DESCRI"                           ,"X5_DESCSPA"                        ,"X5_DESCENG"                        }) 
   o:TableData(  "SX5",{xFilial("SX5")  , "YC"      , "N     " ,"Aguardando Aprovação da Proforma"    ,"Aguardando Aprovação da Proforma"  ,"Aguardando Aprovação da Proforma"  })
   o:TableData(  "SX5",{xFilial("SX5")  , "YC"      , "O     " ,"Proforma Aprovada"                   ,"Proforma Aprovada"                 ,"Proforma Aprovada"                 })
   o:TableData(  "SX5",{xFilial("SX5")  , "YC"      , "P     " ,"Proforma em Edição"                  ,"Proforma em Edição"                ,"Proforma em Edição"                })
   o:TableData(  "SX5",{xFilial("SX5")  , "YC"      , "Q     " ,"Processo devolvido"                  ,"Processo devolvido"                ,"Processo devolvido"                }) 

   o:TableStruct("SX6",{"X6_FIL"             ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DSCSPA"                                         ,"X6_DSCENG"                                         ,"X6_DESC1"                                        ,"X6_DSCSPA1"                                     ,"X6_DSCENG1"                                     ,"X6_DESC2"                                  ,"X6_DSCSPA2"                                ,"X6_DSCENG2"                                ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0012" ,"L"      ,"Define se irá enviar o Pedido de Exportação       ","Define se irá enviar o Pedido de Exportação       ","Define se irá enviar o Pedido de Exportação       ","por mensagem única para outro ERP"               ,"por mensagem única para outro ERP"              ,"por mensagem única para outro ERP"              ,""                                          ,""                                          ,""                                          ,".F."       ,""          ,""          ,"S"        ,"N"      })
   //o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0013" ,"L"      ,"Define se irá enviar o Frete da capa do Pedido    ","Define se irá enviar o Frete da capa do Pedido    ","Define se irá enviar o Frete da capa do Pedido    ","por mensagem única para outro ERP"               ,"por mensagem única para outro ERP"              ,"por mensagem única para outro ERP"              ,""                                          ,""                                          ,""                                          ,".T."       ,""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0014" ,"L"      ,"Define se irá enviar o Seguro da capa do Pedido   ","Define se irá enviar o Seguro da capa do Pedido   ","Define se irá enviar o Seguro da capa do Pedido   ","por mensagem única para outro ERP"               ,"por mensagem única para outro ERP"              ,"por mensagem única para outro ERP"              ,""                                          ,""                                          ,""                                          ,".T."       ,""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0015" ,"L"      ,"Define se irá enviar o Desconto da capa do        ","Define se irá enviar o Desconto da capa do        ","Define se irá enviar o Desconto da capa do        ","Pedido por mensagem única para outro ERP"        ,"Pedido por mensagem única para outro ERP"       ,"Pedido por mensagem única para outro ERP"       ,""                                          ,""                                          ,""                                          ,".F."       ,""          ,""          ,"S"        ,"N"      })   
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0016" ,"C"      ,"Define a composicao do valor de frete para envio  ","Define a composicao do valor de frete para envio  ","Define a composicao do valor de frete para envio  ","1=Frete Internac.+Frete Nacional.;2=Frete"       ,"1=Frete Internac.+Frete Nacional.;2=Frete"      ,"1=Frete Internac.+Frete Nacional.;2=Frete"      ,"Internac;3=Frete Nac.;4=NaoEnvia"          ,"Internac;3=Frete Nac.;4=NaoEnvia"          ,"Internac;3=Frete Nac.;4=NaoEnvia"          ,"1"         ,""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0017" ,"L"      ,"Define se irá enviar o Frete do item do Pedido    ","Define se irá enviar o Frete do item do Pedido    ","Define se irá enviar o Frete do item do Pedido    ","embutido(T) ou destacado(F) do preco unitario "  ,"embutido(T) ou destacado(F) do preco unitario " ,"embutido(T) ou destacado(F) do preco unitario " ,"por mensagem única para outro ERP"         ,"por mensagem única para outro ERP"         ,"por mensagem única para outro ERP"         ,".F."       ,""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0018" ,"L"      ,"Define se irá enviar o Seguro do item do Pedido   ","Define se irá enviar o Seguro do item do Pedido   ","Define se irá enviar o Seguro do item do Pedido   ","embutido(T) ou destacado(F) do preco unitario "  ,"embutido(T) ou destacado(F) do preco unitario " ,"embutido(T) ou destacado(F) do preco unitario " ,"por mensagem única para outro ERP"         ,"por mensagem única para outro ERP"         ,"por mensagem única para outro ERP"         ,".F."       ,""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0019" ,"L"      ,"Define se irá enviar o Desconto do item do Pedido ","Define se irá enviar o Desconto do item do Pedido ","Define se irá enviar o Desconto do item do Pedido ","embutido(T) ou destacado(F) do preco unitario "  ,"embutido(T) ou destacado(F) do preco unitario " ,"embutido(T) ou destacado(F) do preco unitario " ,"por mensagem única para outro ERP"         ,"por mensagem única para outro ERP"         ,"por mensagem única para outro ERP"         ,".F."       ,""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0020" ,"L"      ,"Define se irá enviar o valor da despesa por item " ,"Define se irá enviar o valor da despesa por item " ,"Define se irá enviar o valor da despesa por item  ","do Pedido embutido no preco unitario "           ,"do Pedido embutido no preco unitario "          ,"do Pedido embutido no preco unitario "          ,"por mensagem única para outro ERP"         ,"por mensagem única para outro ERP"         ,"por mensagem única para outro ERP"         ,".T."       ,""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0021" ,"C"      ,"Define o campo da capa do processo onde sera "     ,"Define o campo ativo no sistema de onde sera"      ,"Define o campo ativo no sistema de onde sera      ","extraida a informacao para mensagem da NF"       ,"extraida a informacao para mensagem da NF"      ,"extraida a informacao para mensagem da NF"      ,"de capa do Pedido no envio a outro ERP"    ,"de capa do Pedido no envio a outro ERP"    ,"de capa do Pedido no envio a outro ERP"    ,"EE7_OBS"   ,""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0022" ,"C"      ,"Define o campo do item do processo onde sera "     ,"Define o campo ativo no sistema de onde sera"      ,"Define o campo ativo no sistema de onde sera      ","extraida a informacao para mensagem da NF"       ,"extraida a informacao para mensagem da NF"      ,"extraida a informacao para mensagem da NF"      ,"de item do Pedido no envio a outro ERP"    ,"de item do Pedido no envio a outro ERP"    ,"de item do Pedido no envio a outro ERP"    ,"EE8_PART_N",""          ,""          ,"S"        ,"N"      })
   o:TableData("SX6"  ,{xFilial("SX6")       ,"MV_EEC0026" ,"L"      ,"Define se enviara o Desconto informado no Pedido"  ,"Define se enviara o Desconto informado no Pedido"  ,"Define se enviara o Desconto informado no Pedido"  ,"de Exportação via Mensagem Única para outro ERP" ,"de Exportação via Mensagem Única para outro ERP","de Exportação via Mensagem Única para outro ERP",""                                          ,""                                          ,""                                          ,".T."       ,""          ,""          ,"S"        ,"N"      })

   o:TableStruct(  "SX7",{ "X7_CAMPO"   ,"X7_SEQUENC" ,"X7_REGRA"                                                          ,"X7_CDOMIN"  ,"X7_TIPO" , "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE","X7_CONDIC"            ,"X7_PROPRI"})
   o:TableData(    "SX7",{ "EE7_DTSLAP" ,"001"        ,'IF(!EMPTY(M->EE7_DTSLAP).AND.M->EE7_STATUS$"M","N",M->EE7_STATUS)' ,"EE7_STATUS" ,"P"       ,"N"       , ""        ,           ,""         ,'!Empty("EE7_DTSLAP")' ,"S"        })
   o:TableData(    "SX7",{ "EE7_DTAPPE" ,"001"        ,'IF(!EMPTY(M->EE7_DTAPPE).AND.M->EE7_STATUS$"N","O",M->EE7_STATUS)' ,"EE7_STATUS" ,"P"       ,"N"       , ""        ,           ,""         ,'!Empty("EE7_DTAPPE")' ,"S"        })
   
   Aadd(o:aHelpProb, {"EE7_DTSLAP"   ,{"Data de Solicitação de Aprovação da Proforma do Cliente"}})
   Aadd(o:aHelpProb, {"EE7_DTAPPE"   ,{"Data de Aprovação da Proforma do Cliente"}})
   //**
   
 Return 

/*
Função     : AjustAVINT
Parâmetros : o - Objeto de Update
Retorno    : True
Objetivos  : Efetuar limpeza e recarga das tabelas do Easylink
             via Atualizações de carga no fonte AVINT100
Autor      : Nilson César C. Filho
Data/Hora  : 08/02/07
Revisao    : 
Obs.       : 
*/
*---------------------------*
Static Function AjustAVINT(o)
*---------------------------*
Local aTabelas := {"EYA","EYB","EYC","EYD","EYE"}
Local i
Local cAlias := ""
Local lBlq := .F.

//Faz a limpeza das tabelas  
For i := 1 To Len(aTabelas)
   cAlias := aTabelas[i]            
   (cAlias)->(DbGotop())
   Do While (cAlias)->(!EOF())   
      If !(lLock := (cAlias)->(IsLocked()))
         lBlq := RecLock(cAlias,.F.)
      EndIf      
      If lBlq
         (cAlias)->(DbDelete())
      EndIf      
      If !lLock
         (cAlias)->(MsUnLock())
      EndIf      
      (cAlias)->(DbSkip())
   EndDo   
Next i
//Executa a chamada da função responsável pela recarga via AVINT100
EasyLinkAtu()

Return .T.                                                                 