#Include "Protheus.ch"
#include "AVERAGE.CH"


/*
Funcao      : UI??????()
Objetivos   : Update para Integração EEC via Mensagem Única 
Autor       :       
Data/Hora   :
*/

*-----------------------*
User Function UIEICEAI(o)
*-----------------------*
If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| UIEICEAI(o)  }}}
   oUpd:aDados    := { {|o| CargaTab(o) } }
   oUpd:cTitulo   := "Integração do Easy Import Control (módulo SIGAEIC - Protheus) via Mensagem Única."
   oUpd:cDescricao:= "Implementação da funcionalidade de integração via mensagem única  - EAI - para o Easy Import Control " +;
                     "(Protheus), com o objetivo de flexibilizar a comunicação entre as soluções TOTVS com a utilização da " +;
                     "tecnologia de WEB Services, o que ocorrerá com a troca de informações (mensagens) no formato XML entre " +;
                     "esses sistemas."
   //oUpd:lBoletim:= .T.
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte.")
EndIf

Return .T. 


*---------------------------*
Static Function UIEICEAI(o)
*---------------------------*
Local	cReserv		:=	""	//CAMPO NORMAL		-	X3_RESERV
/*----------------------------------------------------------*/
/*               ROTINA - MENSAGEM UNICA                    */
/*----------------------------------------------------------*/

   /*===================================== *
   *************** HELP ******************
   * ===================================== */
// Aadd(o:aHelpProb,{"EF3_RELACA",{"Número de Relacionamento da Integração"}}) 
// Aadd(o:aHelpSol ,{"EF3_RELACA",{"Número de Relacionamento da Integração"}})

   Aadd(o:aHelpProb,{"W1_STATUS" ,{"Status da Solicitação de Importação / Ordem de Compra"}}) 
   Aadd(o:aHelpProb,{"W1_NR_CONC",{"Número da concorrência vencedora (cotação de preços)"}}) 
   Aadd(o:aHelpProb,{"W1_DT_CANC",{"Data do cancelamento da ordem de compra"}}) 
   Aadd(o:aHelpProb,{"W1_MOTCANC",{"Motivo do cancelamento da ordem de compra, vindo da integração com o ERP."}}) 
   Aadd(o:aHelpProb,{"W1_COMPLEM",{"Dados complementares do item. Informações complementares referente à descrição e observações para compra quando tratar-se de item de débito direto (produto genérico)."}})
   Aadd(o:aHelpProb,{"ELD_SI_NUM",{"Número da Solicitação de Importação"}})                
   Aadd(o:aHelpProb,{"ELD_PRGENT",{"Número da programação de entrega recebida do ERP"}})
   Aadd(o:aHelpProb,{"ELD_DTPREV",{"Data de entrega prevista, recebida do ERP"}})
   Aadd(o:aHelpProb,{"ELD_QTSOLI",{"Quantidade solicitada/ programada para a data prevista."}})
   Aadd(o:aHelpProb,{"ELD_OBSERV",{"Observações diversas recebidas do ERP"}})
   Aadd(o:aHelpProb,{"ELD_CC"    ,{"Unidade requisitante, representando a área solicitante, responsável pelo registro da necessidade."}}) 
   Aadd(o:aHelpProb,{"W2_PO_SIGA",{"Número do pedido de compra no ERP com o qual o módulo Easy Import Control está integrado"}})    
   //SSS - 24/06/2014     - REQ 6.2 - Unidade de Medida do Fornecedor no processo de importação         
   Aadd(o:aHelpProb,{"W1_UM"     ,{"Unidade de medida. Para os cenários de negócios Integração SIGACOM e via Mensagem Única, esta unidade refere-se ao cadastro de Produto."}}) 
   Aadd(o:aHelpProb,{"W3_UM"     ,{"Unidade de Medida.Para o cenário de negócio via Mensagem Única, esta unidade refere-se ao cadastro de produto."}}) 
   Aadd(o:aHelpProb,{"W3_QTSEGUM",{"Quantidade na segunda unidade de medida.Para o cenário de negócio integração via Mensagem Única, esta é a quantidade do Fornecedor."}})          
   Aadd(o:aHelpProb,{"W3_SEGUM"  ,{"Segunda unidade de medida.Para o cenário de negócio integração via Mensagem Única,esta unidade refere-se ao cadastro Produto x Fornecedor."}})
   //Aadd(o:aHelpProb,{"W8_QTSEGUM",{"Quantidade na segunda unidade de medida.Para o cenário de negócio integração via Mensagem Única, esta é a quantidade do Fornecedor."}})
   //Aadd(o:aHelpProb,{"W8_SEGUM"  ,{"Segunda unidade de medida.Para o cenário de negócio integração via Mensagem Única,esta unidade refere-se ao cadastro Produto x Fornecedor."}}) 
   //SSS - 24/06/2014     - REQ 6.2 - Unidade de Medida do Fornecedor no processo de importação 

   
   
//AHAC - REQ 5.5 - 04/07/2014
   AAdd(o:aHelpProb,{"WD_BANCO"  ,{"Conta para débito do Importador/ Consignatário"}})
   AAdd(o:aHelpProb,{"WD_AGENCIA",{"Agência para débito do Importador/ Consignatário"}})
   AAdd(o:aHelpProb,{"WD_CONTA"  ,{"Conta para débito do Importador/ Consignatário"}})
   AAdd(o:aHelpProb,{"WD_DT_VENC",{"Data de vencimento da despesa. Usado no cenário de integração com o financeiro de outro ERP."}})
   AAdd(o:aHelpProb,{"WD_VL_COMP",{"O valor informado neste campo refere-se a quantia compensada da despesa. Quando for uma despesa do tipo adiantamento ao despachante (9.01) e complemento do adiantamento ao despachante (9.02), será o saldo utilizado com relação ao valor original (campo Valor R$ - WD_VALOR_R). Quando for uma despesa base de adiantamento, será a quantia usada para compensar o valor da despesa, podendo ser igual ou menor ao campo Valor R$ (WD_VALOR_R)."}})
   AAdd(o:aHelpProb,{"WD_VLLIQ"  ,{"O valor líquido refere-se ao valor total da despesa abatido dos impostos e taxas retidos pelo tomador do serviço. Este cálculo é realizado pelo módulo financeiro ERP. O valor líquido será usado para condicionar o montante de adiantamentos que podem ser usados para a compensação/ baixa do documento efetivo. Este dado existirá apenas para despesas base de adiantamento."}})
   AAdd(o:aHelpProb,{"YT_BANCO"  ,{"Conta para débito do Importador/ Consignatário"}})
   AAdd(o:aHelpProb,{"YT_AGENCIA",{"Agência para débito do Importador/ Consignatário"}})
   AAdd(o:aHelpProb,{"YT_CONTA"  ,{"Conta para débito do Importador/ Consignatário"}})
   
   AAdd(o:aHelpProb,{"EW7_SEQBX"  ,{"Sequencia da baixa/ compensação retornada pelo ERP"}})
   AAdd(o:aHelpProb,{"EW7_PO_NUM" ,{"Número do Purchase Order que originou a previsão de despesas"}})
   AAdd(o:aHelpProb,{"EW7_TPTIT"  ,{"Tipo do título gerado no ERP"}})
   AAdd(o:aHelpProb,{"EW7_FORN"   ,{"Código do Fornecedor"}})
   AAdd(o:aHelpProb,{"EW7_LOJA"   ,{"Código da loja do Fornecedor"}})
   AAdd(o:aHelpProb,{"EW7_HAWB"   ,{"Número do processo de embarque/ desembaraço"}})
   AAdd(o:aHelpProb,{"EW7_PROFOR" ,{"Número da proforma que oficializa a negociação"}})
   AAdd(o:aHelpProb,{"EW7_CTRERP" ,{"Número de controle de integração com o ERP"}})
   AAdd(o:aHelpProb,{"EW7_TITERP" ,{"Número do documento/ título gerado no ERP"}})
   AAdd(o:aHelpProb,{"EW7_VALOR"  ,{"Valor da despesa"}})
   AAdd(o:aHelpProb,{"EW7_DESPES" ,{"Código da despesa"}})
   AAdd(o:aHelpProb,{"EW7_INVOIC" ,{"Número da Commercial Invoice"}})
   AAdd(o:aHelpProb,{"EW7_MOEDA"  ,{"Código da moeda do documento de cobrança"}})
   AAdd(o:aHelpProb,{"EW7_DT_VEN" ,{"Data de vencimento do documento/ título financeiro"}})
   AAdd(o:aHelpProb,{"EW7_DT_EMI" ,{"Data de emissão do documento/ título financeiro"}})
   
   /*===================================== *
   ***************** SXA *****************
   * ===================================== */
   //Estrutura do SXA:
// o:TableStruct("SXA",{"XA_ALIAS","XA_ORDEM","XA_DESCRIC"  ,"XA_DESCSPA"  ,"XA_DESCENG"  ,"XA_PROPRI"})
   
   //Aba Integracao na tabela EYI
// o:TableData("SXA"  ,{"EYI"      ,"2"        ,"Integracao"        ,"Integracao"        ,"Integracao"        ,"S"        })

  
   /*===================================== *
   ***************** SXB *****************
   * ===================================== */

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"     ,"XB_DESCSPA"   ,"XB_DESCENG" ,"XB_CONTEM"    })
   o:TableData("SXB"  ,{"AVI002"  ,"3"      ,"01"    ,"01"       ,"Cadastra Novo" ,"Incluye Nuevo","Add New"    ,"#CadFabSxb()" })
   o:TableData("SXB"  ,{"AVI002"  ,"6"      ,"01"    ,""         ,""              ,""             ,""           ,"SA5->A5_FORNECE == M->W2_FORN .AND. SA5->A5_PRODUTO == M->W3_COD_I .And. !Empty(SA5->A5_FABR)" })


   /*===================================== *
   ***************** SIX *****************
   * ===================================== */
   //Estrutura do SIX:
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                    ,"DESCRICAO"                                    ,"DESCSPA","DESCENG","PROPRI"}) 

   //Indice da tabelas ELD – Programação de Entregas
   o:TableData("SIX"  ,{"ELD"    ,"1"     ,"ELD_FILIAL+ELD_CC+ELD_SI_NUM+ELD_PRGENT" ,"FILIAL+Unidade Requisitante+ Nr SI+Prog.Entr.",""       ,""       ,""      })
   //AWF - 15/05/2014
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                              ,"DESCRICAO"}) 
   o:TableData("SIX"  ,{"SJ5"    ,"1"     ,"J5_FILIAL+J5_DE+J5_PARA+J5_COD_I+J5_FORN+J5_FORLOJ","Unidade de + Unidade para + Produto + Fornecedor + Loja"})
   //AWF - 15/05/2014

   //IGOR CHIBA 26/05/14
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                              ,"DESCRICAO"}) 
   o:TableData("SIX"  ,{"SWT"    ,"4"     ,"WT_FILIAL+WT_ID"                                   ,"ID Concorrencia"})
   o:TableData("SIX"  ,{"SWT"    ,"5"     ,"WT_FILIAL+WT_COD_I+WT_FORN+WT_FORLOJ+WT_NUMERP"  ,"Item + Fornecedor + Loja + Cotacao ERP"})
   
   //FIM IGOR CHIBA     
   
   //IGOR CHIBA ef7 25/06/14
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                                        ,"DESCRICAO"}) 
   o:TableData("SIX"  ,{"ECF"   ,"C"    ,"ECF_FILIAL+ECF_TPMODU+ECF_HAWB+ECF_NR_CON+ECF_LANCAM"     ,"FILIAL+MODULO+PROCESSO+LOTE+LANCAMENTO"})
   o:TableData("SIX"  ,{"ECF"   ,"D"    ,"ECF_FILIAL+ECF_TPMODU+ECF_NR_CON+ECF_LANCAM"               ,"FILIAL+MODULO+LOTE+LANCAMENTO"})
   
   //FIM IGOR CHIBA
   
   //SSS - 19/05/2014
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                                                                     ,"DESCRICAO"                                                                               }) 
   o:TableData("SIX"  ,{"SWS"    ,"1"     ,"WS_FILIAL+WS_NR_CONC+WS__CC+WS_SI_NUM+WS_COD_I+WS_REG"                                    ,"Concorrencia+Unid. Req.+No. S.I.+Codigo Item+Parcela No."                                })
   o:TableData("SIX"  ,{"SWT"    ,"3"     ,"WT_FILIAL+WT_NR_CONC+WT__CC+WT_SI_NUM+WT_COD_I+WT_REG+WT_FORN+WT_FORLOJ+WT_FABR+WT_FABLOJ","Concorrencia+Unid. Req.+No. S.I.+Codigo Item+Parcela No.+Fornecedor+Loja+Fabricante+loja"})
   //SSS - 19/05/2014

   //Jacomo Lisa - 30/06/2014 - Indice da Tabela EW7
   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                           ,"DESCRICAO"                         })
   o:TableData("SIX"  ,{"EW7"   ,"1"     ,"EW7_FILIAL+EW7_TPTIT+EW7_PO_NUM"                 ,"Filial+Tp.Tit+Po.Num."             })
   o:TableData("SIX"  ,{"EW7"   ,"2"     ,"EW7_FILIAL+EW7_TPTIT+EW7_HAWB"                   ,"Filial+Tp.Tit+Processo"            })
   o:TableData("SIX"  ,{"EW7"   ,"3"     ,"EW7_FILIAL+EW7_FORN+EW7_LOJA+EW7_INVOIC"         ,"Filial+Forn.+Loja+Invoice"         })
   o:TableData("SIX"  ,{"EW7"   ,"4"     ,"EW7_FILIAL+EW7_PO_NUM+EW7_HAWB+EW7_FORN+EW7_LOJA","Filial+Po.Num.+Processo+Forn.+Loja"})
   // JL
   /*===================================== *
   ***************** SX1 *****************
   * ===================================== */
   //Estrutura do SX1:
// o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT"     ,"X1_PERSPA"      ,"X1_PERENG"       ,"X1_VARIAVL","X1_TIPO"  ,"X1_TAMANHO" ,"X1_DECIMAL" ,"X1_PRESEL" ,"X1_GSC"    ,"X1_VALID"    ,"X1_VAR01"  ,"X1_DEF01"    ,"X1_DEFSPA1"  ,"X1_DEFENG1"   ,"X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
   
   //Criação do Pergunte EX103                                                                                                                                                                                          //Esses valores do campo X1_VAR02 sao usados No programa EICPO400.PRW na funcao FilPergunte()
   o:TableStruct("SX1",{"X1_GRUPO" ,"X1_ORDEM","X1_PERGUNT"        ,"X1_VARIAVL","X1_TIPO"  ,"X1_TAMANHO" ,"X1_DECIMAL" ,"X1_PRESEL" ,"X1_GSC","X1_VALID"                                     ,"X1_VAR01","X1_DEF01"    ,"X1_VAR02"  ,"X1_DEF02","X1_F3","X1_PICTURE","X1_GRPSXG" })
   o:TableData("SX1"  ,{"PO400FIL" ,"01"      ,"Cotacao Aprovada?" ,"MV_CH1"    ,"C"        ,1            ,0            ,2           ,"C"     ,""                                             ,"MV_PAR01","Sim"         ,""          ,"Nao"     ,""      ,""         ,"" })//No programa EICPO400.PRW na funcao FilPergunte() essa linha é alteracada conforme nececidade 
   o:TableData("SX1"  ,{"PO400FIL" ,"02"      ,"Item?"             ,"MV_CH2"    ,"C"        ,15           ,0            ,0           ,"G"     ,"Vazio() .OR. ExistCpo('SB1')"                 ,"MV_PAR02",""            ,""          ,""        ,"SB1"   ,"@!"       ,"" })
   o:TableData("SX1"  ,{"PO400FIL" ,"03"      ,"Nr SI?"            ,"MV_CH3"    ,"C"        ,6            ,0            ,0           ,"G"     ,"Vazio() .OR. ExistCpo('SW0',AvKey('99999','W1_CC')+MV_PAR03)","MV_PAR03",""            ,""          ,""        ,"SW0"   ,""         ,"083"})
   o:TableData("SX1"  ,{"PO400FIL" ,"04"      ,"Incoterm?"         ,"MV_CH4"    ,"C"        ,3            ,0            ,0           ,"S"     ,""                                             ,"MV_PAR04",""            ,"W2_INCOTER",""        ,""      ,"@!"       ,"" })//Esses valores do campo X1_VAR02 sao usados No programa EICPO400.PRW na funcao FilPergunte()
   o:TableData("SX1"  ,{"PO400FIL" ,"05"      ,"Cod Forn?"         ,"MV_CH5"    ,"C"        ,6            ,0            ,0           ,"S"     ,""                                             ,"MV_PAR05",""            ,"W2_FORN"   ,""        ,""      ,"@!"       ,"" })//Esses valores do campo X1_VAR02 sao usados No programa EICPO400.PRW na funcao FilPergunte()
   o:TableData("SX1"  ,{"PO400FIL" ,"06"      ,"Loja?"             ,"MV_CH6"    ,"C"        ,2            ,0            ,0           ,"S"     ,""                                             ,"MV_PAR06",""            ,"W2_FORLOJ" ,""        ,""      ,"@!"       ,"" })//Esses valores do campo X1_VAR02 sao usados No programa EICPO400.PRW na funcao FilPergunte()
   o:TableData("SX1"  ,{"PO400FIL" ,"07"      ,"Cond Pagamento?"   ,"MV_CH7"    ,"C"        ,5            ,0            ,0           ,"S"     ,""                                             ,"MV_PAR07",""            ,"W2_COND_PA",""        ,""      ,""         ,"" })//Esses valores do campo X1_VAR02 sao usados No programa EICPO400.PRW na funcao FilPergunte()
   o:TableData("SX1"  ,{"PO400FIL" ,"08"      ,"Dias de Pagamento?","MV_CH8"    ,"C"        ,2            ,0            ,0           ,"S"     ,""                                             ,"MV_PAR08",""            ,"W2_DIAS_PA",""        ,""      ,""         ,"" })//Esses valores do campo X1_VAR02 sao usados No programa EICPO400.PRW na funcao FilPergunte()
   o:TableData("SX1"  ,{"PO400FIL" ,"09"      ,"Moeda?"            ,"MV_CH9"    ,"C"        ,3            ,0            ,0           ,"S"     ,""                                             ,"MV_PAR09",""            ,"W2_MOEDA"  ,""        ,""      ,""         ,"" })//Esses valores do campo X1_VAR02 sao usados No programa EICPO400.PRW na funcao FilPergunte()


// o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT"     ,"X1_PERSPA"      ,"X1_PERENG"       ,"X1_VARIAVL","X1_TIPO"  ,"X1_TAMANHO" ,"X1_DECIMAL" ,"X1_PRESEL" ,"X1_GSC"    ,"X1_VALID"    ,"X1_VAR01"  ,"X1_DEF01"    ,"X1_DEFSPA1"  ,"X1_DEFENG1"   ,"X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04","X1_DEF04" ,"X1_DEFSPA4"  ,"X1_DEFENG4" ,"X1_CNT04" ,"X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5" ,"X1_DEFENG5"  ,"X1_CNT05" ,"X1_F3" ,"X1_PYME" ,"X1_GRPSXG" ,"X1_HELP" ,"X1_PICTURE" ,"X1_IDFIL" })
// o:TableData("SX1"  ,{"EX104    " ,"01"      ,"Data Inicial"   ,"Data Inicial"   ,"Data Inicial"    ,"MV_CH2"    ,"D"        ,"08"         ,"0"          ,""          ,"G"    	 ,""            ,"MV_PAR02"  ,"Data Inicial","Data Inicial","Data Inicial" ,"/  /"    ,""        ,""        ,""          ,""          ,""        ,""        ,""        ,""          ,""          ,""         ,""         ,""         ,""            ,""           ,""         ,""          ,""         ,""           ,""            ,""         ,""      ,""        ,""          ,""        ,""           ,""         })
   
  
   //igor chiba EF7
   o:TableStruct("SX1",{"X1_GRUPO" ,"X1_ORDEM","X1_PERGUNT"                          ,"X1_VARIAVL","X1_TIPO"  ,"X1_TAMANHO" ,"X1_DECIMAL" ,"X1_PRESEL" ,"X1_GSC","X1_VALID"                            ,"X1_VAR01","X1_DEF01","X1_VAR02"  ,"X1_DEF02","X1_F3","X1_PICTURE" })
   o:TableData("SX1"  ,{"EICLC500" ,"01"      ,"Data da contabilizacao?"             ,"MV_CH1"    ,"D"        ,8            ,0            ,2           ,"G"     ,""                                    ,"MV_PAR01",""        ,""          ,""        ,""      ,""  })
   o:TableData("SX1"  ,{"EICLC500" ,"02"      ,"Ger.lanc. de ini. de transito?"      ,"MV_CH2"    ,"C"        ,1            ,0            ,2           ,"C"     ,""                                    ,"MV_PAR02","Sim"     ,""          ,"Nao"     ,""      ,""  })
   o:TableData("SX1"  ,{"EICLC500" ,"03"      ,"Ger. lanc. de fim de transito?"      ,"MV_CH3"    ,"C"        ,1            ,0            ,2           ,"C"     ,""                                    ,"MV_PAR03","Sim"     ,""          ,"Nao"     ,""      ,""  })
   o:TableData("SX1"  ,{"EICLC500" ,"04"      ,"Gerar lanc. variacao cambial?"       ,"MV_CH4"    ,"C"        ,1            ,0            ,2           ,"C"     ,""                                    ,"MV_PAR04","Sim"     ,""          ,"Nao"     ,""      ,""  })
   o:TableData("SX1"  ,{"EICLC500" ,"05"      ,"Integrar Lancamentos?"               ,"MV_CH5"    ,"C"        ,1            ,0            ,2           ,"C"     ,""                                    ,"MV_PAR05","Sim"     ,""          ,"Nao"     ,""      ,""  })
   o:TableData("SX1"  ,{"EICLC500" ,"06"      ,"Efetivar lancamentos?"               ,"MV_CH6"    ,"C"        ,1            ,0            ,2           ,"C"     ,""                                    ,"MV_PAR06","Sim"     ,""          ,"Nao"     ,""      ,""  })
   
   /*===================================== *
   ***************** SX2 *****************
   * ===================================== */  
   SX2->(DBSETORDER(1))   
   SX2->(DBSEEK("SW1"))
   cPath   := SX2->X2_PATH
   cModo   := SX2->X2_MODO
   cModoUN := SX2->X2_MODOUN
   cModoEmp:= SX2->X2_MODOEMP

   o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                            ,"X2_NOMESPA" ,"X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO"})
   o:TableData("SX2"  ,{"ELD"     ,cPath    ,"ELD"+SM0->M0_CODIGO+"0" ,"Programacao de Entregas"            ,""           ,""          ,""         ,cModo    ,cModoUN    ,cModoEmp    ,0         ,""      ,""        ,"S"      ,17         })
   o:TableData("SX2"  ,{"EW7"     ,cPath    ,"EW7"+SM0->M0_CODIGO+"0" ,"Titulos das Despesas de Importacao.",""           ,""          ,""         ,cModo    ,cModoUN    ,cModoEmp    ,0         ,""      ,""        ,"S"      ,17         })

   /*===================================== *
   ***************** SX3 *****************
   * ===================================== */
   //Estrutura do SX3:
   
   //IGOR CHIBA 02/07/14 EF 5.4
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID"},2)
   o:TableData("SX3"  ,{"WD_GERFIN"  ,"PERTENCE('12') .AND. DI500Crit('WD_GERFIN')"})
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"     ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"  ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"     ,"X3_VALID"                ,"X3_USADO" ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWD"       ,"46"      ,"WD_DT_VENC"   ,"D"      ,08          ,0           ,"Data Venc."  ,""         ,""          ,"Data.Venc."  ,""           ,""          ,""               ,"DI500Crit('WD_DT_VENC')" ,EIC_USADO  ,""          ,""      ,0        ,           ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""        ,""       ,            ,           ,           ,            ,           ,         })
   
   //FIM IGOR CHIBA
   
   //IGOR CHIBA 26/05/2014
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_USADO"},2)
   o:TableData("SX3"  ,{"Y6_CODERP" ,TODOS_MODULOS})
   //wfs
   o:TableData("SX3"  ,{"YF_CODCERP",TODOS_AVG  })
   o:TableData("SX3"  ,{"YF_CODVERP",TODOS_AVG  })
   o:TableData("SX3"  ,{"YF_CODFERP",TODOS_AVG  })
   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"  ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"     ,"X3_VALID" ,"X3_USADO" ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWT"       ,"38"      ,"WT_ID"     ,"C"      ,10          ,0           ,"ID"          ,""         ,""          ,"ID"          ,""           ,""          ,""               ,           ,EIC_USADO  ,""          ,""      ,0        ,           ,""        ,""          ,""          ,"N"         ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""        ,""       ,            ,           ,           ,            ,           ,         })
  
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VISUAL"})
   o:TableData("SX3"  ,{"WT_FABR"   ,"V" }) 
   o:TableData("SX3"  ,{"WT_FABLOJ" ,"V" }) 
   o:TableData("SX3"  ,{"WT_FORN"   ,"V" })    
   o:TableData("SX3"  ,{"WT_FORLOJ" ,"V" })    
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_GRPSXG"})
   o:TableData("SX3"  ,{"WT_FABR"   ,"001" })
   o:TableData("SX3"  ,{"WT_FABLOJ" ,"002" })
   o:TableData("SX3"  ,{"WT_FORN"   ,"001" })
   o:TableData("SX3"  ,{"WT_FORLOJ" ,"002" })
   o:TableData("SX3"  ,{"WV_FORN"   ,"001" })
   o:TableData("SX3"  ,{"WV_FORLOJ" ,"002" })
   
   //AAF 22/08/2014 - Ajustar tamanho do fornecedor do cadastro de agentes
   o:TableData("SX3"  ,{"Y4_FORN"   ,"001" })
   
   //FIM IGOR CHIBA
   
   //AWF - 05/05/2014
   //o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_RESERV"},2)   
   //o:TableData("SX3"  ,{"W3_FABR"    , 0         })//Zero desativa todas as alteracoes (/*lAltNome*/,/*lAltTipo*/,/*lAltTam*/,/*lAltDec*/,/*lAltOrdem*/,/*lObrigat*/,/*lAltUso*/) inclusive o obrigatorio
   //o:TableData("SX3"  ,{"W3_FABLOJ"  , 0         })//Zero desativa todas as alteracoes (/*lAltNome*/,/*lAltTipo*/,/*lAltTam*/,/*lAltDec*/,/*lAltOrdem*/,/*lObrigat*/,/*lAltUso*/) inclusive o obrigatorio
   //AWF - 05/05/2014           
   
   //4.1 IGOR CHIUBA 23/07/14
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RESERV"},2)   
   o:TableData("SX3"  ,{"W3_FABR"   ,OBRIGAT}) 
   o:TableData("SX3"  ,{"W3_FABLOJ" ,OBRIGAT})
   //IGOR CHIUBA 23/07/14
                         
   
   //IGOR CHIBA COLOCANDO OS CAMPOS NA ORDEM NECESSAIRA
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_ORDEM"},2)
   o:TableData("SX3"  ,{"WT_DT_FORN" ,'31'})
   o:TableData("SX3"  ,{"WT_ORIGEM"  ,'32'})   
   o:TableData("SX3"  ,{"WT_COD_PAG" ,'33'})   
   o:TableData("SX3"  ,{"WT_DIASPAG" ,'34'})   
   o:TableData("SX3"  ,{"WT_INCOTER" ,'35'})   
   o:TableData("SX3"  ,{"WT_MOEDA"   ,'36'})   
   o:TableData("SX3"  ,{"WT_VL_UNIT" ,'37'})  
   o:TableData("SX3"  ,{"WT_MOE_FRE" ,'40'})   
   o:TableData("SX3"  ,{"WT_FRE_KG"  ,'41'})   
   o:TableData("SX3"  ,{"WT_SEGURO"  ,'42'})   
  
  
   //JL
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_TITULO"},2)
   o:TableData("SX3"  ,{"YS_CC"     ,'C.Custo'})
   o:TableData("SX3"  ,{"YS_PERC"   ,'Perc. CC.'}) 
   o:TableData("SX3"  ,{"W6_DT_ETD" ,"ETD"})
   o:TableData("SX3"  ,{"W2_PO_SIGA","Ped.Compra"})

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_DESCRIC"},2)
   o:TableData("SX3"  ,{"W2_PO_SIGA","Pedido de compra no ERP"})
   o:TableData("SX3"  ,{"W6_DT_ETD" ,"Previsao de Embarque"})
      
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VISUAL"},2)
   o:TableData("SX3"  ,{"W2_PO_SIGA","V"        })  

   //AWF - 21/07/2014
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_FOLDER"},2)
   o:TableData("SX3"  ,{"W2_PO_SIGA","1"        })  
   o:TableData("SX3"  ,{"Y6_CODERP" ,"1"})
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)
   o:TableData("SX3"  ,{"W2_PO_SIGA",EIC_USADO }) 
   o:TableData("SX3"  ,{"AH_CODERP" ,TODOS_AVG })

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_PICTURE"},2)
   o:TableData("SX3"  ,{"W2_PO_SIGA","" })  
   //AWF - 21/07/2014
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_RESERV"},2)   
   o:TableData("SX3"  ,{"W6_DT_ETD" ,OBRIGAT})
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_ORDEM"},2)                                                     
   o:TableData("SX3"  ,{"W6_PRVENTR","B5"})
  
   SX3->(DBSETORDER(2))   
   IF SX3->(DBSEEK("W9_FORN"))
      cUsado:= SX3->X3_USADO
      o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)                                                     
      o:TableData("SX3"  ,{"W9_FORLOJ",cUsado})  
   ENDIF
   //JL
  
   //IGOR CHIBA REQ 7 20/06/14
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"                        ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"    ,"X3_VALID" ,"X3_USADO" ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"ECF"       ,"42"      ,"ECF_LANCAM" ,"C"      ,6           ,0           ,"Lancamento" ,""         ,""          ,"Status da S.I. / Ordem de Compra"  ,""           ,""          ,""              ,           ,TODOS_AVG ,""           ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ECF"       ,"43"      ,"ECF_RELACA" ,"C"      ,15          ,0           ,"Nr.Relacao" ,""         ,""          ,"Status da S.I. / Ordem de Compra"  ,""           ,""          ,""              ,           ,TODOS_AVG ,""           ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ECF"       ,"44"      ,"ECF_CC"     ,"C"      ,05          ,0           ,"C. Custo"   ,""         ,""          ,"Status da S.I. / Ordem de Compra"  ,""           ,""          ,""              ,           ,TODOS_AVG ,""           ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,"A"         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"084"      ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ECF"       ,"45"      ,"ECF_LOTERP" ,"C"      ,10          ,0           ,"Lote ERP"   ,""         ,""          ,"Status da S.I. / Ordem de Compra"  ,""           ,""          ,""              ,           ,TODOS_AVG ,""           ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,"A"         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ECF"       ,"46"      ,"ECF_OK"     ,"C"      ,02          ,0           ,"Marca"      ,""         ,""          ,"Marca/Desmarca"                    ,""           ,""          ,""              ,           ,TODOS_AVG ,""           ,""     ,0         ,           ,""        ,""          ,""         ,"N"        ,"A"         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   
   
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_CBOX"},2)   
   o:TableData("SX3"  ,{"ECF_CONTAB" ,"1=Sim;2=Nao;3=Sol.Canc.;4=Cancelado"})
 
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_VALID"},2)   
   o:TableData("SX3"  ,{"ECF_CONTAB" ,"PERTENCE('1234')"})
  
   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_USADO"},2)   
   o:TableData("SX3"  ,{"ECF_CONTAB" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_ORIGEM" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_HAWB"   ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_IDENTC" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_INVOIC" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_FORN"   ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_DI_NUM" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_ID_CAM" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_CAM_DE" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_SEQ"    ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_DTCONT" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_MOEDA"  ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_PARIDA" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_FLUTUA" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_VL_MOE" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_VALOR"  ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_DESCR"  ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_NR_CON" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_LINK"   ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_CTA_CR" ,TODOS_AVG})
   o:TableData("SX3"  ,{"ECF_CTA_DB" ,TODOS_AVG})
   o:TableData("SX3"  ,{"EC6_PREFIX" ,TODOS_AVG})
   o:TableData("SX3"  ,{"EC6_CCUSTO" ,TODOS_AVG})   
   o:TableData("SX3"  ,{"YA_CODERP"  ,TODOS_AVG})

   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_ORDEM"},2)   
   o:TableData("SX3"  ,{"ECF_CONTAB" ,"02"})      
   o:TableData("SX3"  ,{"ECF_ORIGEM" ,"03"}) 
   o:TableData("SX3"  ,{"ECF_HAWB"   ,"04"}) 
   o:TableData("SX3"  ,{"ECF_IDENTC" ,"05"})
   o:TableData("SX3"  ,{"ECF_INVOIC" ,"06"}) 
   o:TableData("SX3"  ,{"ECF_FORN"   ,"07"})
   o:TableData("SX3"  ,{"ECF_DI_NUM" ,"08"})   
   o:TableData("SX3"  ,{"ECF_ID_CAM" ,"09"})
   o:TableData("SX3"  ,{"ECF_CAM_DE" ,"10"})
   o:TableData("SX3"  ,{"ECF_SEQ"    ,"11"})
   o:TableData("SX3"  ,{"ECF_DTCONT" ,"12"})               
   o:TableData("SX3"  ,{"ECF_MOEDA"  ,"13"})
   o:TableData("SX3"  ,{"ECF_PARIDA" ,"14"})
   o:TableData("SX3"  ,{"ECF_FLUTUA" ,"15"})
   o:TableData("SX3"  ,{"ECF_VL_MOE" ,"16"})
   o:TableData("SX3"  ,{"ECF_VALOR"  ,"17"}) 
   o:TableData("SX3"  ,{"ECF_DESCR"  ,"18"})
   o:TableData("SX3"  ,{"ECF_NR_CON" ,"19"})
   o:TableData("SX3"  ,{"ECF_LINK"   ,"20"})
   o:TableData("SX3"  ,{"ECF_CTA_CR" ,"24"})
   o:TableData("SX3"  ,{"ECF_CTA_DB" ,"26"})
 
   o:TableStruct("SX3",{"X3_CAMPO" ,"X3_BROWSE"},2)   
   o:TableData("SX3"  ,{"ECF_CONTAB" ,"S"})
   o:TableData("SX3"  ,{"ECF_ORIGEM" ,"S"})
   o:TableData("SX3"  ,{"ECF_HAWB"   ,"S"})
   o:TableData("SX3"  ,{"ECF_IDENTC" ,"S"})
   o:TableData("SX3"  ,{"ECF_INVOIC" ,"S"})
   o:TableData("SX3"  ,{"ECF_FORN"   ,"S"})
   o:TableData("SX3"  ,{"ECF_DI_NUM" ,"S"})
   o:TableData("SX3"  ,{"ECF_ID_CAM" ,"S"})
   o:TableData("SX3"  ,{"ECF_CAM_DE" ,"S"})
   o:TableData("SX3"  ,{"ECF_SEQ"    ,"S"})
   o:TableData("SX3"  ,{"ECF_DTCONT" ,"S"})
   o:TableData("SX3"  ,{"ECF_MOEDA"  ,"S"})
   o:TableData("SX3"  ,{"ECF_PARIDA" ,"S"})
   o:TableData("SX3"  ,{"ECF_FLUTUA" ,"S"})
   o:TableData("SX3"  ,{"ECF_VL_MOE" ,"S"})
   o:TableData("SX3"  ,{"ECF_VALOR"  ,"S"})
   o:TableData("SX3"  ,{"ECF_DESCR"  ,"S"})
   o:TableData("SX3"  ,{"ECF_NR_CON" ,"S"})
   o:TableData("SX3"  ,{"ECF_LINK"   ,"S"})
   o:TableData("SX3"  ,{"ECF_CTA_CR" ,"S"})
   o:TableData("SX3"  ,{"ECF_CTA_DB" ,"S"})
   o:TableData("SX3"  ,{"W2_PO_SIGA" ,"S"})
   //IGOR CHIBA                           

   //AWF - 15/08/2014
   o:TableData("SX3"  ,{"ECF_INVEXP" ,"N"})
   o:TableData("SX3"  ,{"ECF_PREEMB" ,"N"})
   o:TableData("SX3"  ,{"ECF_DTCONV" ,"N"})
   o:TableData("SX3"  ,{"ECF_INVORI" ,"N"})
   o:TableData("SX3"  ,{"ECF_PROCOR" ,"N"})
   o:TableData("SX3"  ,{"ECF_CONTRA" ,"N"})
   o:TableData("SX3"  ,{"ECF_BANCO " ,"N"})
   o:TableData("SX3"  ,{"ECF_PRACA " ,"N"})
   //AWF - 15/08/2014

   //AWF - 05/08/2014
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_INIBRW"},2)   
   o:TableData("SX3"  ,{"WR_IMPNOME",'SWR->WR_IMPOR +" "+Posicione("SYT",1,xFilial("SYT")+SWR->WR_IMPOR ,"YT_NOME_RE")'})
   o:TableData("SX3"  ,{"WR_VIADESC",'Posicione("SYQ",1,xFilial("SYQ")+SWR->WR_VIA   ,"YQ_DESCR")  '})
   o:TableData("SX3"  ,{"WR_COMPRAN",'SWR->WR_COMPRA+" "+Posicione("SY1",1,xFilial("SY1")+SWR->WR_COMPRA,"Y1_NOME")   '})
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_VISUAL"},2)
   o:TableData("SX3"  ,{"ECF_TPMODU" ,"V"})

   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_ORDEM"},2)
   o:TableData("SX3"  ,{"WR_VIADESC","05"})  //Tem que ser fixo senao dá certo
   o:TableData("SX3"  ,{"WR_DESTINO","06"})  //Tem que ser fixo senao dá certo
   //AWF - 05/08/2014
  
   //JL
   //Estrutura do SX3: (SW1)
   //JL
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"                        ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"    ,"X3_VALID" ,"X3_USADO" ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SW1"       ,"31"      ,"W1_STATUS" ,"C"      ,1           ,0           ,"Status"      ,""         ,""          ,"Status da S.I. / Ordem de Compra"  ,""           ,""          ,""              ,           ,NAO_USADO ,""           ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SW1"       ,"32"      ,"W1_NR_CONC","C"      ,6           ,0           ,"Concorrência",""         ,""          ,"Número da concorrência"            ,""           ,""          ,"@!"            ,           ,EIC_USADO ,""           ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{"SW1"       ,"33"      ,"W1_DT_CANC","D"      ,8           ,0           ,"DT. Cancel"  ,""         ,""          ,"Data do cancelamento"              ,""           ,""          ,"@D"            ,           ,EIC_USADO,""           ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{"SW1"       ,"34"      ,"W1_MOTCANC","C"      ,50          ,0           ,"Motivo Canc.",""         ,""          ,"Motivo do cancelamento"            ,""           ,""          ,"@!"            ,           ,EIC_USADO,""           ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })   
   //JL

   //Estrutura do SX3: (ELD)
// o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"                        ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"    ,"X3_VALID" ,"X3_USADO" ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   //JL
   o:TableData("SX3"  ,{"ELD"       ,"01"      ,"ELD_FILIAL","C"      ,2           ,0           ,"Filial"      ,""         ,""          ,"Filial do Sistema"                 ,""           ,""          ,""              ,           ,NAO_USADO ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"033"      ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ELD"       ,"02"      ,"ELD_SI_NUM","C"      ,6           ,0           ,"No. da S.I." ,""         ,""          ,"Numero da Solic. Importacao"       ,""           ,""          ,"@!"            ,           ,NAO_USADO ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"083"      ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ELD"       ,"03"      ,"ELD_PRGENT","C"      ,3           ,0           ,"Prog.Entr."  ,""         ,""          ,"Número da programação de entrega"  ,""           ,""          ,"@999"          ,           ,EIC_USADO  ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ELD"       ,"04"      ,"ELD_DTPREV","D"      ,8           ,0           ,"Dt. Prev."   ,""         ,""          ,"Data de entrega prevista"          ,""           ,""          ,"@D"            ,           ,EIC_USADO  ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ELD"       ,"05"      ,"ELD_QTSOLI","N"      ,13          ,3           ,"Qtd.Solic."  ,""         ,""          ,"Quantidade Solicitada"             ,""           ,""          ,"@E 999,999,999.999",       ,EIC_USADO  ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ELD"       ,"06"      ,"ELD_OBSERV","C"      ,50          ,0           ,"Observ."     ,""         ,""          ,"Observacoes"                       ,""           ,""          ,"@!"            ,           ,EIC_USADO  ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"ELD"       ,"07"      ,"ELD_CC"    ,"C"      ,5           ,0           ,"Unid.Requis.",""         ,""          ,"Unidade Requisitante"              ,""           ,""          ,"@!"            ,           ,NAO_USADO ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"084"      ,"1"        ,""       ,            ,           ,           ,            ,           ,         })
   //JL
   cReserv:= NOME+TIPO 
   //Estrutura do SX3: (EW7) -- Jacomo Lisa 0 30/06/2014
// o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"               ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"          ,"X3_VALID" ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{'EW7'       ,'01'      ,'EW7_FILIAL','C'      ,002         ,0           ,'Filial'		,''			,''          ,'Filial'                   ,''           ,''          ,                      ,           ,NAO_USADO ,            ,       ,0         ,	          ,          ,            ,'S'        ,'N'        ,           ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'02'      ,'EW7_TPTIT' ,'C'      ,003         ,0           ,'Tipo Título'	,''			,''          ,'Tp. Tit.'                 ,''           ,''          ,                      ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'N'        ,           ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'03'      ,'EW7_PO_NUM','C'      ,015         ,0           ,'No.P.O.'		,''			,''          ,'No. P.O.'                 ,''           ,''          ,'@!'                  ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'04'      ,'EW7_PROFOR','C'      ,015         ,0           ,'No.Proforma'	,''			,''          ,'No. Proforma'             ,''           ,''          ,'@!'                  ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'05'      ,'EW7_HAWB'  ,'C'      ,017         ,0           ,'Processo'		,''			,''          ,'Processo'                 ,''           ,''          ,                      ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'06'      ,'EW7_FORN'  ,'C'      ,006         ,0           ,'Fornecedor'	,''			,''          ,'Fornecedor'               ,''           ,''          ,'@!'                  ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,      "001",           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'07'      ,'EW7_LOJA'  ,'C'      ,002         ,0           ,'Loja'			,''			,''          ,'Loja'                     ,''           ,''          ,'@!'                  ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,      "002",           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'08'      ,'EW7_INVOIC','C'      ,015         ,0           ,'Invoice'		,''			,''          ,'Invoice'                  ,''           ,''          ,'@!'                  ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'09'      ,'EW7_DESPES','C'      ,003         ,0           ,'Despesa'		,''			,''          ,'Despesa'                  ,''           ,''          ,'@R 9.99'             ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'10'      ,'EW7_DT_EMI','D'      ,008         ,0           ,'DT Emissao'	,''			,''          ,'Data de Emissao do Titulo',''           ,''          ,'@D'                  ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'11'      ,'EW7_DT_VEN','D'      ,008         ,0           ,'Vencimento'	,''			,''          ,'Vencimento'               ,''           ,''          ,'@D'                  ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'12'      ,'EW7_MOEDA' ,'C'      ,003         ,0           ,'Moeda'		,''			,''          ,'Moeda'                    ,''           ,''          ,'@!'                  ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'13'      ,'EW7_VALOR' ,'N'      ,015         ,2           ,'Vlr. Desp.'	,''			,''          ,'Valor da Despesa'        ,''           ,''          ,"@E 99,999,999,999.99",           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'14'      ,'EW7_TITERP','C'      ,020         ,0           ,'Titulo ERP'	,''			,''          ,'No.Titulo no ERP'         ,''           ,''          ,                      ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'15'      ,'EW7_CTRERP','C'      ,030         ,0           ,'Ctrl ERP'		,''			,''          ,'Controle Integração c/ERP',''           ,''          ,                      ,           ,EIC_USADO ,            ,       ,0         ,cReserv    ,          ,            ,'S'        ,'S'        ,'V'        ,            ,""          ,            ,         ,            ,            ,            ,         ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EW7'       ,'16'      ,'EW7_SEQBX' ,'C'      ,001         ,0           ,'Seq. Baixa'   ,''			,''          ,'Sequencia de Baixa'       ,''           ,''          ,                      ,           ,NAO_USADO ,            ,       ,0         ,           ,          ,            ,'S'        ,'N'        ,'V'        ,'R'         ,""          ,            ,              ,            ,            ,            ,            ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})

   // JL 04/07/2014 -- REQ 5.6
   o:TableData("SX3"  ,{'SW6'       ,'L1'      ,'W6_TITOK'  ,'C'      ,001         ,0           ,'Titulos OK'	,''			,''          ,'Titulos Int. EAI OK?'     ,''           ,''          ,                      ,           ,EIC_USADO ,"'2'"       ,       ,0         ,           ,          ,            ,'S'        ,'S'        ,'V'        ,'R'         ,""          ,            ,'1=Sim;2=Não' ,            ,            ,            ,            ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'SWB'       ,'71'      ,'WB_TITADI' ,'C'      ,009         ,0           ,'Tit.Adiant'   ,''			,''          ,'Titulo Adiantamento'      ,''           ,''          ,                      ,           ,EIC_USADO ,            ,       ,0         ,           ,          ,            ,'S'        ,'N'        ,''         ,'R'         ,""          ,            ,              ,            ,            ,            ,'nManut = 3',           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'SWB'       ,'72'      ,'WB_TPBXFI' ,'C'      ,002         ,0           ,'Tp. Bx.Fin'   ,''			,''          ,'Tipo Baixa Financeira'    ,''           ,''          ,                      ,           ,EIC_USADO ,            ,       ,0         ,           ,          ,            ,'S'        ,'S'        ,'A'        ,'R'         ,""          ,            ,              ,            ,            ,            ,'AP100When("WB_TPBXFI")'            ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'SWB'       ,'73'      ,'WB_SEQBX'  ,'C'      ,002         ,0           ,'Seq. Baixa'   ,''			,''          ,'Sequencia de Baixa'       ,''           ,''          ,                      ,           ,EIC_USADO ,            ,       ,0         ,           ,          ,            ,'S'        ,'S'        ,'V'        ,'R'         ,""          ,            ,              ,            ,            ,            ,            ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   o:TableData("SX3"  ,{'EF7'       ,'10'      ,'EF7_TPBXFI','C'      ,002         ,0           ,'Tp. Bx.Fin'   ,''			,''          ,'Tipo Baixa Financeira'    ,''           ,''          ,                      ,           ,EIC_USADO ,            ,       ,0         ,           ,          ,            ,'S'        ,'S'        ,'A'        ,'R'         ,""          ,            ,              ,            ,            ,            ,            ,           ,           ,           ,'N'      ,            ,           ,           ,'N'         ,'N'       ,})
   //JL

   //AWF - 14/05/2014
// o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"               ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"          ,"X3_VALID" ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   //o:TableData("SX3"  ,{"SY1"       ,"13"      ,"Y1_CODERP" ,"C"      ,3           ,0           ,"Cod. ERP"    ,""         ,""          ,"Codigo do Comprador para a ERP." ,""           ,""          ,""              ,           ,TODOS_AVG  ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,            ,           ,           ,            ,           ,         }) //definido que não será enviada na integração
   cValid:="Vazio() .OR. ExistCpo('SA2',M->J5_FORN)"
   o:TableData("SX3"  ,{"SJ5"       ,"06"      ,"J5_FORN"   ,"C"      ,6           ,0           ,"Cod.Forneced",""         ,""          ,"Codigo do Fornecedor"            ,""           ,""          ,""              ,cValid     ,TODOS_AVG  ,""          ,"FOR"  ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"001"      ,""         ,""       ,            ,           ,           ,            ,           ,         })
   cValid:="EMPTY(M->J5_FORN+M->J5_FORLOJ) .OR. ExistCpo('SA2',M->J5_FORN+M->J5_FORLOJ)"
   o:TableData("SX3"  ,{"SJ5"       ,"07"      ,"J5_FORLOJ" ,"C"      ,2           ,0           ,"Loja"        ,""         ,""          ,"Loja do Fornecedor"              ,""           ,""          ,""              ,cValid     ,TODOS_AVG  ,""          ,""     ,0         ,           ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"N"         ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"002"      ,""         ,""       ,            ,           ,           ,            ,           ,         })
   //AWF - 14/05/2014

   //AWF - 31/07/2014
// o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG" ,"X3_DESCRIC"               ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"          ,"X3_VALID" ,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SWN"       ,"03"      ,"WN_DOCORI" ,"C"      ,9           ,0           ,"NF Origem"    ,""         ,""          ,"NF Origem"                ,""           ,""          ,"@!"                  ,""         ,TODOS_AVG ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,"018"      ,""         ,"N"      ,""          ,""         ,"S"        ,"N"         ,"N"        ,""       })
   o:TableData("SX3"  ,{"SWN"       ,"04"      ,"WN_SERORI" ,"C"      ,3           ,0           ,"Serie Origem" ,""         ,""          ,"Serie Origem"             ,""           ,""          ,"@!"                  ,""         ,TODOS_AVG ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,""         ,""          ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,"N"      ,""          ,""         ,"S"        ,"N"         ,"N"        ,""       })
   //AWF - 31/07/2014

   //SSS - 19/05/2014     - REQ03 - COTAÇÕES

   //o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG"   ,"X3_DESCRIC"                 ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"           ,"X3_VALID"        ,"X3_USADO"       ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                           ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{ "SWR"        ,"13"      ,"WR_INIVAL" ,"D"      ,8           ,0           ,"Inic. Val."   ,""         ,""            ,"Data inic valid. dos preços",""           ,""          ,"@D"                   ,                  ,EIC_USADO        ,""          ,""     ,1         ,OBRIGAT    ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"S"         ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWR"        ,"14"      ,"WR_FIMVAL" ,"D"      ,8           ,0           ,"Final Val."   ,""         ,""            ,"Data final valid.dos preços",""           ,""          ,"@D"                   ,                  ,EIC_USADO        ,""          ,""     ,1         ,OBRIGAT    ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,"S"         ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWR"        ,"15"      ,"WR_ID"     ,"C"      ,6           ,0           ,"ID"           ,""         ,""            ,"Ultimo ID do item"          ,""           ,""          ,""                     ,                  ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,"N"         ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })

   o:TableData("SX3"  ,{ "SWS"        ,"10"      ,"WS_REG"    ,"N"      ,4           ,0           ,"Parcela No"   ,""         ,""            ,"Parcela No"                 ,""           ,""          ,"99"                   ,                  ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,""         ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWS"        ,"11"      ,"WS_NECES"  ,"C"      ,60          ,0           ,"Desc.Necess." ,""         ,""            ,"Desc.Necess."               ,""           ,""          ,"@!"                   ,                  ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,""         ,"V"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })

   o:TableData("SX3"  ,{ "SWT"        ,"24"      ,"WT__CC"    ,"C"      ,5           ,0           ,"Unid. Req."   ,""         ,""            ,"Unidade Requisitante"       ,""           ,""          ,"@!"                   ,""                ,EIC_USADO        ,""          ,"SY3"  ,1         ,""         ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,"084"         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"25"      ,"WT_SI_NUM" ,"C"      ,6           ,0           ,"No. S.I."     ,""         ,""            ,"No. S.I."                   ,""           ,""          ,"@!"                   ,""                ,EIC_USADO        ,""          ,"SW0"  ,1         ,""         ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,"083"         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"26"      ,"WT_REG"    ,"N"      ,4           ,0           ,"Parcela No"   ,""         ,""            ,"Parcela No"                 ,""           ,""          ,"99"                   ,                  ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"50"      ,"WT_NUMERP" ,"C"      ,6           ,0           ,"Cotação ERP"  ,""         ,""            ,"Cotação ERP"                ,""           ,""          ,"999999"               ,""                ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"N"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })

   o:TableData("SX3"  ,{ "SWT"        ,"01"      ,"WT_STATUS" ,"C"      ,1           ,0           ,"Situaçao"     ,""         ,""            ,"Situacao da Cotacao"        ,""           ,""          ,""                     ,"Pertence('1234')",EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,"1=Em Cotação;2=Em Avaliacao;3=Aprovada;4=Reprovada",""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"29"      ,"WT_UM"     ,"C"      ,2           ,0           ,"Unid.Forn."   ,""         ,""            ,"Unidade medida fornecedor"  ,""           ,""          ,""                     ,"ExistCpo('SAH')" ,EIC_USADO        ,""          ,"SAH"  ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"30"      ,"WT_QTDE"   ,"N"      ,13          ,3           ,"Quantidade"   ,""         ,""            ,"Qtde unid. medida fornec."  ,""           ,""          ,"@E 999,999,999.999"   ,"Positivo()"      ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"38"      ,"WT_TOTMVC" ,"N"      ,15          ,5           ,"Vl.Tot.Cond.V",""         ,""            ,"Valor total Cond. Venda   " ,""           ,""          ,"@E 999,999,999.99999" ,""                ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"39"      ,"WT_DESPIN" ,"N"      ,15          ,2           ,"Desp. Int."   ,""         ,""            ,"Despesas Internacionais"    ,""           ,""          ,"@E 999,999,999,999.99","Positivo()"      ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,"S"         ,""         ,"S"        ,"A"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"43"      ,"WT_CIFRS"  ,"N"      ,15          ,5           ,"Vl.CIF R$"    ,""         ,""            ,"Valor total CIF reais"      ,""           ,""          ,"@E 999,999,999.99999" ,""                ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"44"      ,"WT_DESPRS" ,"N"      ,15          ,2           ,"Desp. Nac.  " ,""         ,""            ,"Despesas nacionais"         ,""           ,""          ,"@E 999,999,999,999.99","Positivo()"      ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,"S"         ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"45"      ,"WT_TOTRS"  ,"N"      ,15          ,5           ,"Cust.Total"   ,""         ,""            ,"Vlr.Custo total Item cotado",""           ,""          ,"@E 999,999,999.99999" ,""                ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWT"        ,"46"      ,"WT_TOTURS" ,"N"      ,15          ,5           ,"Cust.Un.R$  " ,""         ,""            ,"Vlr.Custo Unit. item cotado",""           ,""          ,"@E 999,999,999.99999" ,"Positivo()"      ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
  //SSS - 20/05/2014

  //SSS - 24/06/2014     - REQ 6.2 - Unidade de Medida do Fornecedor no processo de importação
   
   //o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG"   ,"X3_DESCRIC"                             ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"           ,"X3_VALID"        ,"X3_USADO"       ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                           ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}) 
   SX3->(DBSETORDER(2))   
   SX3->(DBSEEK("W1_QTDE   "))
   cOrd:=SX3->X3_ORDEM
   o:TableData("SX3"  ,{ "SW1"        ,"35" /*cOrd*/      ,"W1_UM"      ,"C"      ,2           ,0           ,"Unidade"      ,""         ,""            ,"Unidade de Medida          "            ,""           ,""          ,"@!"                   ,"ExistCpo('SAH')" ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   SX3->(DBSEEK("W3_QTDE   "))
   cOrd:=SX3->X3_ORDEM
   o:TableData("SX3"  ,{ "SW3"        ,cOrd      ,"W3_UM"      ,"C"      ,2           ,0           ,"Unidade"      ,""         ,""            ,"Unidade de Medida          "            ,""           ,""          ,"@!"                   ,"ExistCpo('SAH')" ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })   
   o:TableData("SX3"  ,{ "SW3"        ,cOrd      ,"W3_QTSEGUM" ,"N"      ,13          ,3           ,"Qtde.Seg.UM"  ,""         ,""            ,"Quantidade na segunda unidade de Medida",""           ,""          ,"@E 999,999,999.999"   ,                  ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })    
   o:TableData("SX3"  ,{ "SW3"        ,cOrd      ,"W3_SEGUM"   ,"C"      ,2           ,0           ,"Seg.Unid."    ,""         ,""            ,"Segunda Unidade de Medida"              ,""           ,""          ,"@!"                   ,"ExistCpo('SAH')" ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   //o:TableData("SX3"  ,{ "SW8"        ,"93"      ,"W8_QTSEGUM" ,"N"      ,13          ,3           ,"Qtde.Seg.UM"  ,""         ,""            ,"Quantidade na segunda unidade de Medida",""           ,""          ,"@E 999,999,999.999"   ,                  ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })   
   //o:TableData("SX3"  ,{ "SW8"        ,"94"      ,"W8_SEGUM"   ,"C"      ,2           ,0           ,"Seg.Unid."    ,""         ,""            ,"Segunda Unidade de Medida"              ,""           ,""          ,"@!"                   ,"ExistCpo('SAH')" ,EIC_USADO        ,""          ,""     ,1         ,""         ,""        ,""          ,""         ,"S"        ,"V"        ,"R"         ,""          ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })   
                                                                                                                                                                                                                                                                                                            
  //SSS - 24/06/2014     - REQ 6.2 - Unidade de Medida do Fornecedor no processo de importação

   //IGOR CHIBA REQ. 2.2 - 11/06/2014
  //o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG"   ,"X3_DESCRIC"                  ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE"           ,"X3_VALID"        ,"X3_USADO"       ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                           ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}) 
   o:TableData("SX3"  ,{ "SW1"        ,"36"      ,"W1_COMPLEM","C"      ,150         ,0           ,"Dados Comp"   ,""         ,""            ,"Dados complementares do item",""          ,""          ,"@!"                   ,                  ,TODOS_AVG        ,""          ,""     ,1         ,""         ,""        ,""          ,""        ,"N"        ,""         ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   //IGOR CHIBA REQ. 2.2 - 11/06/2014     
   
   
   //IGOR CHIBA REQ. 5.8 - 14/07/2014
   o:TableData("SX3"  ,{ "SWD"        ,"50"      ,"WD_VL_COMP","N"      ,15          ,2           ,"Valor Comp."   ,""         ,""            ,"Valor Compensado"           ,""          ,""          ,"@E 99,999,999,999.99" ,                  ,TODOS_AVG        ,""          ,""     ,1         ,""         ,""        ,""          ,""        ,"N"        ,"A"        ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData("SX3"  ,{ "SWD"        ,"59"      ,"WD_VLLIQ"  ,"N"      ,15          ,2           ,"Valor Líq."    ,""         ,""            ,"Valor líquido da despesa"   ,""          ,""          ,"@E 99,999,999,999.99" ,                  ,TODOS_AVG        ,""          ,""     ,1         ,""         ,""        ,""          ,""        ,"N"        ,"V"        ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
// o:TableStruct("SX2",{"X2_CHAVE","X2_NOME"                        }) //AWF - Ja ta la EM CIMA
// o:TableData("SX2"  ,{"EW7"     ,"Títulos das Despesas de Importação."        })
   
   //IGOR CHIBA REQ. 5.8 - 14/07/2014     
   
   

   //IGOR CHIBA 04/07/14
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"})
   o:TableData("SX3"  ,{ "WS_NR_CONC"        ,EIC_USADO})
   o:TableData("SX3"  ,{ "WT_NR_CONC"        ,EIC_USADO})
  //FIM IGOR CHIBA 04/07/14   

   //AHAC - REQ 5.5 - 04/07/2014
   o:TableStruct("SX3",{"X3_ARQUIVO"  ,"X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"   ,"X3_TITSPA","X3_TITENG"   ,"X3_DESCRIC"                  ,"X3_DESCSPA","X3_DESCENG" ,"X3_PICTURE"           ,"X3_VALID"          ,"X3_USADO"       ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                           ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData  ("SX3",{"SWD"         ,"47"      ,"WD_BANCO"  ,"C"      ,3           ,0           ,"Banco"       ,""         ,""            ,"Banco do Importador"         ,""          ,""           ,"@!"                   ,"DI500CRIT('BCO')"  ,NAO_USADO        ,""          ,"SA6"  ,0         ,""         ,""        ,""          ,"A"        ,"N"        ,""         ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,"007"     ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData  ("SX3",{"SWD"         ,"48"      ,"WD_AGENCIA","C"      ,5           ,0           ,"Agência"     ,""         ,""            ,"Código da Agência"           ,""          ,""           ,"@!"                   ,"DI500CRIT('AGE')"  ,NAO_USADO        ,""          ,""     ,0         ,""         ,""        ,""          ,"A"        ,"N"        ,""         ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,"008"     ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData  ("SX3",{"SWD"         ,"49"      ,"WD_CONTA"  ,"C"      ,10          ,0           ,"Conta"       ,""         ,""            ,"Conta do Importador"         ,""          ,""           ,"@!"                   ,"DI500CRIT('CONTA')",NAO_USADO        ,""          ,""     ,0         ,""         ,""        ,""          ,"A"        ,"N"        ,""         ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,"009"     ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData  ("SX3",{"SYT"         ,"40"      ,"YT_BANCO"  ,"C"      ,3           ,0           ,"Banco"       ,""         ,""            ,"Banco do Importador"         ,""          ,""           ,"@!"                   ,""                  ,EIC_USADO        ,""          ,"SA6"  ,0         ,""         ,""        ,""          ,"A"        ,"N"        ,""         ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,"007"     ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData  ("SX3",{"SYT"         ,"41"      ,"YT_AGENCIA","C"      ,5           ,0           ,"Agência"     ,""         ,""            ,"Código da Agência"           ,""          ,""           ,"@!"                   ,""                  ,EIC_USADO        ,""          ,""     ,0         ,""         ,""        ,""          ,"A"        ,"N"        ,""         ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,"008"     ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   o:TableData  ("SX3",{"SYT"         ,"42"      ,"YT_CONTA"  ,"C"      ,10          ,0           ,"Conta"       ,""         ,""            ,"Conta do Importador"         ,""          ,""           ,"@!"                   ,""                  ,EIC_USADO        ,""          ,""     ,0         ,""         ,""        ,""          ,"A"        ,"N"        ,""         ,"R"         ,""           ,""          ,""                                                                  ,""          ,""          ,""          ,""       ,""         ,"009"     ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
   
   
   /*===================================== *
   ***************** XNU *****************
   * ===================================== */   
   //igor chiba EF7 20/06/14 
//Estrutura padrao:   MODULO   ,FUNÇÃO    ,CAMINHO           ,FUNÇÃO SUPERIOR   , TITULO PORT.             ,TITULO ESP.             ,TITULO ENG.              ,TIPO,TABELAS       ,ACCESS      ,OWNER
o:TableData("MENU",{"SIGAEIC"  ,"EICLC500",{"Miscelanea"}    ,""                ,{"Lanc. Contab."          ,"Lanc. Contab."         ,"Lanc. Contab."}         ,"1" ,{"ECF"}       ,"xxxxxxxxxx","0"  })


/* o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO"  ,"X3_RESERV"   ,"X3_OBRIGAT"},2)   
     
   //FSM - Corrigir error log na inclusao de encargos
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)   

   o:TableData("SX3"  ,{"EF8_FORN"  ,TODOS_MODULOS  })
   o:TableData("SX3"  ,{"EF8_LOJA"  ,TODOS_MODULOS  })
   
   /*===================================== *
   ***************** SX7 *****************
   * ===================================== */
   //Estrutura do SX7:
// o:TableStruct("SX7",{"X7_CAMPO"    ,"X7_SEQUENC" ,"X7_REGRA"                       ,"X7_CDOMIN"  ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"    , "X7_CONDIC"            ,"X7_PROPRI"})
   
   //Gatilho do Campo - FSM - 26/12/2011
// o:TableData("SX7"  ,{"EE7_IMPORT"  ,"008"        ,"AP100FobImport('EE7_INCOTE')" ,"EE7_INCOTE" ,"P"       , "N"       , ""         , 0         , " "           , "Empty(M->EE7_INCOTE)" ,  "S"      })
   
   //AAF 30/01/2012 - Não sobrescrever a embalagem e quantidade digitada no pedido.
// o:TableStruct("SX7",{"X7_CAMPO"    , "X7_SEQUENC","X7_CONDIC"})
// o:TableData("SX7"  ,{"EE8_COD_I"  ,"002"        ,"Empty(M->EE8_EMBAL1)"})   

   //SSS  REQ. 6.2 - 24/06/2014 - Unidade de Medida do Fornecedor no processo de importação
   o:TableStruct("SX7",{"X7_CAMPO"    ,"X7_SEQUENC" ,"X7_REGRA"      ,"X7_CDOMIN"  ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"                  , "X7_CONDIC"                         ,"X7_PROPRI"})
   o:TableData("SX7"  ,{"W1_COD_I"    ,"003"        ,"SB1->B1_UM"    ,"W1_UM"      ,"P"      , "S"       , "SB1"    , 1         , "xFilial('SB1')+M->W1_COD_I", "SUPERGETMV('MV_EIC_EAI', .F., .F.)", "S"       })   
   o:TableData("SX7"  ,{"W1_FORN"     ,"001"        ,Nil             ,Nil          ,Nil      , "N"       , " "      , Nil       , Nil                         , Nil                                 , Nil       })
   
   o:TableData("SX7"  ,{"WT_FORN"    ,"002"        ,"SA2->A2_NREDUZ"    ,"WT_FORNOME"      ,"P"      , "S"       , "SA2"    , 1         , "xFilial('SA2')+M->WT_FORN+M->WT_FORLOJ", "", "S"       })   
   o:TableData("SX7"  ,{"WT_FORLOJ"  ,"001"        ,'AvField("WT_FORN+WT_FORLOJ","A2_NREDUZ","G")',"WT_FORNOME"      ,"P"      , "N"       , ""    ,          , "", "", "S"       })   

   o:TableData("SX7"  ,{"WT_FABR"    ,"002"        ,"SA2->A2_NREDUZ"    ,"WT_FABRNOM"      ,"P"      , "S"       , "SA2"    , 1         , "xFilial('SA2')+M->WT_FABR+M->WT_FABLOJ", "", "S"       })   
   o:TableData("SX7"  ,{"WT_FABLOJ"  ,"001"        ,'AvField("WT_FABR+WT_FABLOJ","A2_NREDUZ","G")',"WT_FABRNOM"      ,"P"      , "N"       , ""    ,          , "", "", "S"       })   

   o:TableData("SX7"  ,{"J5_FORN"		,"001"			,"SA2->A2_LOJA"										,"J5_FORLOJ"	,"P"    	, "S"       	, "SA2"     	, 1        	, "SA2->(xFilial()) + M->J5_FORN"				, ""										, "S"       })

   o:TableData("SX7"  ,{"EC6_TPESDB"  ,"001"        ,Nil             ,Nil          ,Nil      , "N"       , Nil      , Nil       , Nil                         , Nil                                 , Nil       })

   //SSS  REQ. 6.2 - 24/06/2014 - Unidade de Medida do Fornecedor no processo de importação
   
   /*===================================== *
   **************** MENU******************
   * ===================================== */
   //Criação de chamada de Menu - SIGAEFF
   //Estrutura padrao:   MODULO   ,FUNÇÃO    ,CAMINHO           ,FUNÇÃO SUPERIOR   , TITULO PORT.             ,TITULO ESP.             ,TITULO ENG.              ,TIPO,TABELAS       ,ACCESS      ,OWNER
// o:TableData("MENU",{"SIGAEFF"  ,"EFFEX103",{"Miscelanea"}    ,""                ,{"Lctos para Contab"      ,"Lctos para Contab"     ,"Lctos para Contab"}     ,"1" ,{"EF1"}       ,"xxxxxxxxxx","0"  })
// o:TableData("MENU",{"SIGAEFF"  ,"EFFEX104",{"Miscelanea"}    ,""                ,{"Cancelam. Contab"       ,"Cancelam. Contab"      ,"Cancelam. Contab"}      ,"1" ,{"EF1","EF3"} ,"xxxxxxxxxx","0"  })
// o:TableData("MENU",{"SIGAEEC"  ,"EECREG85",{"Miscelanea"}    ,""                ,{"Registro 85"            ,"Registro 85"           ,"Registro 85"}           ,"1" ,{"EEC"}       ,"xxxxxxxxxx","0"  })
// o:TableData("MENU",{"SIGAEEC"  ,"EECNF400",{"Atualizações"}  ,""                ,{"Notas Fiscais de Saida" ,"Notas Fiscais de Saida","Notas Fiscais de Saida"},"1" ,{"EEM","EES"} ,"xxxxxxxxxx","0"  })
  
   /*===================================== *
   **************** SX6 ******************
   * ===================================== */   

   //AWF - 05/05/2014
   o:TableStruct("SX6",{"X6_FIL"       ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DESC1"                                           ,"X6_DESC2"                                           ,"X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EIC_EAI" ,"L"      ,"Indica se o Easy Import Control esta integrado com","outro ERP via Mensagem Unica atravs do EAI."        ,""                                                   ,""          ,""          ,".T."       ,".T."       ,".T."       ,"S"        ,"S"      })
   //AWF - 05/05/2014
   // JL0 - 22/05/2014
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EIC0044" ,"C"      ,"Indica como apresentar a tela de Selecao do itens ","do PO 1=Filtro Por Unid.Req+Nro. SI;"               ," 2=Tela de filtros por item da S.I"                 ,""          ,""          ,"2"         ,"2"         ,"2"         ,"S"        ,"S"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EIC0045" ,"C"      ,"Permitir item sem cotação no PO:1=Permitir item "  ,"apenas com cotação de preço;2=Permitir itens sem"   ," cotação;3=Permitir escolha do filtro pelo usuário" ,""          ,""          ,"1"         ,"1"         ,"1"         ,"S"        ,"S"      })
   //JL0 - 04/07/2014 -- Req5.6
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EIC0049" ,"L"      ,"Indica se pagamentos da NF são considerados "      ,"adiantamentos"                                      ,""                                                   ,""          ,""          ,".F."       ,""          ,""          ,"S"        ,"S"      })


   //IGOR CHIBA 20/06/14 REQ7.0
   o:TableStruct("SX6",{"X6_FIL"       ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DESC1"                                                              ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EIC0047," ,"L"      ,"Determina se será controlada a geração de eventos" ,"contábeis de embarque em transito."                                   ,""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,"S"        ,"S"      })
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EIC0048," ,"L"      ,"Indica se serão realizadas integrações contábeis " ,"via EAI durante a manutenção de embarque e nota fiscal de importação.",""        ,""          ,""          ,".T."       ,".T."       ,".T."       ,"S"        ,"S"      })
   //IGOR CHIBA                            
   
   

   // AWF - 16/06/2014 - Req 6 NF
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_EIC0046" ,"C"      ,"Conta contábil para importação em andamento para " ,"nota fiscal em caso de integração via EAI." ,""        ,""          ,""          ,"MV_EIC0046","MV_EIC0046","MV_EIC0046","S"        ,"S"      })
   // AWF - 16/06/2014 - Req 6 NF

// o:TableData("SX6"  ,{xFilial("SX6") ,"MV_AVG0205" ,"C"      ,"Tipo do Documento para Emb. de exportacao"               ,""                                                  ,""                                               ,""          ,""          ,"XP"        ,"XP"        ,"XP"        ,"S"        ,"S"      })

   /*===================================== *
   **************** SX5 ******************
   * ===================================== */   
// o:TableStruct("SX5",{"X5_FILIAL"   ,"X5_TABELA","X5_CHAVE","X5_DESCRI"  },1)
   //o:TableData("SX5"  ,{xFilial('SX5'),"C0"       ,"A"       ,"Adiantamento (Inclusao)"})
   //o:TableData("SX5"  ,{xFilial('SX5'),"C0"       ,"B"       ,"Adiantamento (Compensacao)"})
   
   /*===================================== *
   **************** SXG ******************
   * ===================================== */   
   //JL
   o:TableStruct("SXG",{"XG_GRUPO", "XG_DESCRI"                      , "XG_DESSPA", "XG_DESENG", "XG_SIZEMAX", "XG_SIZEMIN", "XG_SIZE", "XG_PICTURE"})
   o:TableData("SXG"  ,{"083"     , "Num. Solicitação de Importação" ,            ,            , "15"        , "6"         , "6"      , "@!"  })
   o:TableData("SXG"  ,{"084"     , "Unidade Requisitante"           ,            ,            , "15"        , "5"         , "5"      , "@!"  })
   
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_GRPSXG"},2)
   // Grupo 083
   o:TableData("SX3"  ,{"W1_SI_NUM" ,"083"  })
   o:TableData("SX3"  ,{"EI2_SI_NUM","083"  })
   o:TableData("SX3"  ,{"EI5_SI_NUM","083"  })
   o:TableData("SX3"  ,{"EIS_SI_NUM","083"  })
   o:TableData("SX3"  ,{"EW5_SI_NUM","083"  })
   o:TableData("SX3"  ,{"W0__NUM"   ,"083"  })
   o:TableData("SX3"  ,{"W3_SI_NUM" ,"083"  })
   o:TableData("SX3"  ,{"W5_SI_NUM" ,"083"  })
   o:TableData("SX3"  ,{"W7_SI_NUM" ,"083"  })
   o:TableData("SX3"  ,{"W8_SI_NUM" ,"083"  })
   o:TableData("SX3"  ,{"WE_SI_NUM" ,"083"  })
   o:TableData("SX3"  ,{"WN_SI_NUM" ,"083"  })
   o:TableData("SX3"  ,{"WS_SI_NUM" ,"083"  })
   o:TableData("SX3"  ,{"WV_SI_NUM" ,"083"  })
   // Grupo 084
   o:TableData("SX3"  ,{"Y3_COD", "084"  })
   o:TableData("SX3"  ,{"EE9_CC", "084"  })
   o:TableData("SX3"  ,{"EF1_CC", "084"  })
   o:TableData("SX3"  ,{"EFA_CC", "084"  })
   o:TableData("SX3"  ,{"EI2_CC", "084"  })
   o:TableData("SX3"  ,{"EI5_CC", "084"  })
   o:TableData("SX3"  ,{"EIS_CC", "084"  })
   o:TableData("SX3"  ,{"EW5_CC", "084"  })
   o:TableData("SX3"  ,{"W0__CC", "084"  })
   o:TableData("SX3"  ,{"W1_CC" , "084"  })
   o:TableData("SX3"  ,{"W3_CC" , "084"  })
   o:TableData("SX3"  ,{"W5_CC" , "084"  })
   o:TableData("SX3"  ,{"W7_CC" , "084"  })
   o:TableData("SX3"  ,{"W8_CC" , "084"  })
   o:TableData("SX3"  ,{"WE_CC" , "084"  })
   o:TableData("SX3"  ,{"WG_CC" , "084"  })
   o:TableData("SX3"  ,{"WN_CC" , "084"  })
   o:TableData("SX3"  ,{"WS__CC", "084"  })
   o:TableData("SX3"  ,{"WU__CC", "084"  })
   o:TableData("SX3"  ,{"WV_CC" , "084"  })
   o:TableData("SX3"  ,{"YS_CC" , "084"  })
   //JL         
    
   //WFS - ajuste da consulta padrão do evento contábil para as despesas de importação
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_F3"})
   o:TableData("SX3"  ,{"YB_EVENT" , "E21"  })
   
   //WFS - Critérios de edição dos campos da invoice
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_WHEN"})
   o:TableData("SX3"  ,{"W9_TX_FOB" , "DI400ENC(6)"  })
   o:TableData("SX3"  ,{"W9_FRETEIN", "DI400ENC(6)"  })
   o:TableData("SX3"  ,{"W9_SEGURO" , "DI400ENC(6)"  })
Return 

Static Function CargaTab(o)
o:CargaSX("CC2") //Carrega tabela de municipios/ibge para possibilitar a integração de transportadora.
o:CargaSX("SYD") //Carrega tabela de NCM para possibilitar a integração de produto.
o:CargaSX("EC6") //Carrega a EC6 caso tenha sido criada vazia.

If ChkFile("EC6") //Ajuste nas descrições padrões da EC6 para não causar error.log na integração via EAI (Irá causar rejeição do Logix enquanto não for configurada as contas contabeis).
   EC6->(dbSetOrder(1))
   EC6->(dbSeek(xFilial("EC6")+"IMPORT"))
   Do While EC6->( !Eof() .AND. EC6_FILIAL+EC6_TPMODU == xFilial("EC6")+"IMPORT")
      
	  If "‡" $ EC6->EC6_CTA_DB .OR. "‡" $ EC6->EC6_CTA_CR .OR. "Æ" $ EC6->EC6_CTA_DB .OR. "Æ" $ EC6->EC6_CTA_CR
	     RecLock("EC6",.F.)
	     EC6->EC6_CTA_DB := StrTran(StrTran(EC6->EC6_CTA_DB,"‡",""),"Æ","")
	     EC6->EC6_CTA_CR := StrTran(StrTran(EC6->EC6_CTA_CR,"‡",""),"Æ","")
         EC6->(MsUnLock())
	  EndIf
	  
      EC6->(dbSkip())
   EndDo
EndIf

Return .T.
