#Include "Protheus.ch"
#include "AVERAGE.CH"


/*
Funcao      : USESSEAI()
Objetivos   : Update para Integração EEC via Mensagem Única 
Autor       :       
Data/Hora   : 01/12/11
*/

User Function  USESSEAI(o)

If FindFunction("AVUpdate01")
   oUpd           := AVUpdate01():New()
   oUpd:aChamados := { {EIC,{|o| USESSEAI(o)  }}}
// oUpd:aDados    := { {|o| AjustAVINT(o)} }
   oUpd:cTitulo   := "Integração Easy Siscoserv (módulo SIGAESS - Protheus) via Mensagem Única."
   oUpd:cDescricao:= "Foi implementada a funcionalidade de integração com ERP via mensagem única  - EAI - para o Easy Siscoserv " +;
                     "(módulo 85, SIGAESS Protheus), com o objetivo de flexibilizar a comunicação entre as soluções TOTVS com a " +;
                     "utilização da tecnologia de WEB Services, o que ocorrerá com a troca de informações (mensagens) no formato "+;
                     "XML entre esses sistemas."
   //oUpd:lBoletim:= .T.
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   
EndIf

Return .T. 


*---------------------------*
Static Function USESSEAI(o)
*---------------------------*

/*----------------------------------------------------------*/
/*               ROTINA - MENSAGEM UNICA                    */
/*----------------------------------------------------------*/

   /*===================================== *
   *************** HELP ******************
   * ===================================== */
// Aadd(o:aHelpProb,{"EF3_RELACA",{"Número de Relacionamento da Integração"}}) 
// Aadd(o:aHelpSol ,{"EF3_RELACA",{"Número de Relacionamento da Integração"}})    

   Aadd(o:aHelpProb,{"EJX_UM",{"Unidade de medida do servico."}})
   Aadd(o:aHelpProb,{"EJZ_UM",{"Unidade de medida do servico."}})
   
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
   /*
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"     ,"XB_DESCSPA"   ,"XB_DESCENG" ,"XB_CONTEM"    })
   o:TableData("SXB"  ,{"AVI002"  ,"3"      ,"01"    ,"01"       ,"Cadastra Novo" ,"Incluye Nuevo","Add New"    ,"#CadFabSxb()" })
   */

   /*===================================== *
   ***************** SIX *****************
   * ===================================== */
   //Estrutura do SIX:
   //o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                    ,"DESCRICAO"                                    ,"DESCSPA","DESCENG","PROPRI"})                                            
   
   /*===================================== *
   ***************** SX1 *****************
   * ===================================== */
   //Estrutura do SX1:
   //o:TableStruct("SX1",{"X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT"     ,"X1_PERSPA"      ,"X1_PERENG"       ,"X1_VARIAVL","X1_TIPO"  ,"X1_TAMANHO" ,"X1_DECIMAL" ,"X1_PRESEL" ,"X1_GSC"    ,"X1_VALID"    ,"X1_VAR01"  ,"X1_DEF01"    ,"X1_DEFSPA1"  ,"X1_DEFENG1"   ,"X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
 
   /*===================================== *
   ***************** SX2 *****************
   * ===================================== */  
   SX2->(DBSETORDER(1))   
   SX2->(DBSEEK("SW1"))
   cPath   := SX2->X2_PATH
   cModo   := SX2->X2_MODO
   cModoUN := SX2->X2_MODOUN
   cModoEmp:= SX2->X2_MODOEMP
   
   /*===================================== *
   ***************** SX3 *****************
   * ===================================== */
   //Estrutura do SX3:     
   
   //SSS  REQ. 8 - 11/06/2014   
   o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO"    ,"X3_TITSPA","X3_TITENG"   ,"X3_DESCRIC"                 ,"X3_DESCSPA" ,"X3_DESCENG","X3_PICTURE"           ,"X3_VALID"        ,"X3_USADO"         ,"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"                                                           ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}) 
   o:TableData("SX3"  ,{ "EJX"        ,"06"      ,"EJX_UM "   ,"C"      ,2           ,0           ,"Unidade"      ,""         ,""            ,"Unidade de medida          ",""           ,""          ,"@!"                 ,"ExistCpo('SAH')" ,TODOS_AVG        ,""          ,"SAH"  ,1         ,"€À"       ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,"",""                                                             ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })   
   o:TableData("SX3"  ,{ "EJZ"        ,"08"      ,"EJZ_UM"    ,"C"      ,2           ,0           ,"Unidade"      ,""         ,""            ,"Unidade de medida          ",""           ,""          ,"@!"                 ,"ExistCpo('SAH')" ,TODOS_AVG        ,""          ,"SAH"  ,1         ,"€À"       ,""        ,""          ,""         ,"N"        ,""         ,"R"         ,""          ,"",""                                                             ,""          ,""          ,""          ,""       ,""         ,""         ,""         ,""       ,""          ,""         ,""         ,""          ,""         ,""       })
 
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)   
   o:TableData("SX3"  ,{"YF_CODCERP",TODOS_AVG  })
   o:TableData("SX3"  ,{"YF_CODVERP",TODOS_AVG  })
   o:TableData("SX3"  ,{"YF_CODFERP",TODOS_AVG  })
   o:TableData("SX3"  ,{"ECI_PORTAD",TODOS_AVG  })
   o:TableData("SX3"  ,{"ECI_TPPORT",TODOS_AVG  })
  //SSS  REQ. 8 - 11/06/2014

   //IGOR CHIBA REQ. 8 - 11/06/2014 
   o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_CBOX"},2)   
   o:TableData("SX3"  ,{"EJW_STTPED","1=Aguardando registro;2=Parcialmente em fase de registro;3=Em fase de registro;4=Encerrado;5=Cancelado" })
   //IGOR CHIBA REQ. 8 - 11/06/2014 

   /*===================================== *
   ***************** SX7 *****************
   * ===================================== */
   //SSS  REQ. 8 - 11/06/2014
   o:TableStruct("SX7",{"X7_CAMPO"    ,"X7_SEQUENC" ,"X7_REGRA"      ,"X7_CDOMIN"  ,"X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM", "X7_CHAVE"                  , "X7_CONDIC","X7_PROPRI"})
   
   //SSS  REQ. 8 - 11/06/2014
   o:TableData("SX7"  ,{"EJX_ITEM"    ,"005"        ,"SB1->B1_UM"    ,"EJX_UM"     ,"P"      , "S"       , "SB1"    , 1       , "xFilial('SB1')+M->EJX_ITEM", ""         , "S"       })
   
   /*===================================== *
   **************** MENU******************
   * ===================================== */  
   
   /*===================================== *
   **************** SX6 ******************
   * ===================================== */   

   //SSS  REQ. 8 - 11/06/2014
   o:TableStruct("SX6",{"X6_FIL"       ,"X6_VAR"     ,"X6_TIPO","X6_DESCRIC"                                        ,"X6_DESC1"                                   ,"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"})
   o:TableData("SX6"  ,{xFilial("SX6") ,"MV_ESS_EAI" ,"L"      ,"Indica se o Easy Siscoserv esta integrado com outro","ERP via Mensagem Única, através do EAI.   ",""        ,""          ,""          ,".F."       ,".F."       ,".F."       ,"S"        ,"S"      })
   //SSS  REQ. 8 - 11/06/2014
      
   /*===================================== *
   **************** VARIOS ******************
   * ===================================== */   

// o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_F3"},2)
// o:TableData("SX3"  ,{"EEA_CLADOC","CU"})
   
// o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_USADO"},2)
// o:TableData(  "SX3",{"Y9_DAP"    ,TODOS_MODULOS})
// o:TableData(  "SX3",{"EE8_DSCQUA",NAO_USADO})

// o:TableStruct("SX3",{"X3_CAMPO"  ,"X3_GRPSXG"},2)
// o:TableData("SX3"  ,{"EE7_IMPORT"  ,"001"  })
        
   
// o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                                         ,"DESCRICAO"                                   ,"DESCSPA"                                     ,"DESCENG","PROPRI"})
// o:TableData("SIX"  ,{"EES"   ,"1"     ,"EES_FILIAL+EES_PREEMB+EES_NRNF+EES_SERIE+EES_PEDIDO+EES_SEQUEN","Embarque + Nota + Serie + Pedido + Sequencia","Embarque + Nota + Serie + Pedido + Sequencia","Embarque + Nota + Serie + Pedido + Sequencia","S"})
// o:TableData("SIX"  ,{"EES"   ,"4"     ,"EES_FILIAL+EES_PEDIDO+EES_SEQUEN+EES_NRNF"                     ,"Pedido + Sequencia + Nota"                   ,"Pedido + Sequencia + Nota"                   ,"Pedido + Sequencia + Nota","S"})   

// o:TableStruct("SX3",{"X3_ARQUIVO","X3_CAMPO","X3_TRIGGER", "X3_RESERV"})
// o:TableData(  "SX3",{"EES"       ,"EES_QTDE","S"         , TAM+DEC}) 

// o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                                      ,"XB_WCONTEM"})
/* o:TableData("SXB"  ,{"EE8"     , "1"     ,"01"    ,"DB"       ,"Itens do pedido"     ,"Itens do pedido"     ,"Itens do pedido"     ,"EE8"                                                            ,            })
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

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"         ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                                      ,"XB_WCONTEM"})
   o:DelTableData("SXB"  ,{"EF3A"    , "1"     ,"01"    ,"DB"       ,"Eventos"           ,"Eventos"             ,"Eventos"             ,"EF3"                                                            ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "2"     ,"01"    ,"01"       ,"Evento"            ,"Evento"              ,"Evento"              ,""                                                               ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "4"     ,"01"    ,"01"       ,"Lote Contab."      ,"Lote Contab."        ,"Lote Contab."        ,"EF3_NRLOTE"                                                     ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "4"     ,"01"    ,"02"       ,"Dt. Evento"        ,"Dt. Evento"          ,"Dt. Evento"          ,"EF3_DT_EVE"                                                     ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "4"     ,"01"    ,"03"       ,"Evento"            ,"Evento"              ,"Evento"              ,"EF3_CODEVE"                                                     ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "5"     ,"01"    ,""         ,""                  ,""                    ,""                    ,"EF3_NRLOTE"                                                     ,            })
   o:DelTableData("SXB"  ,{"EF3A"    , "6"     ,"01"    ,""         ,""                  ,""                    ,""                    ,"EX104FtrLt(MV_PAR01,MV_PAR02,MV_PAR03)"                         ,            })
*/ 
// o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC","X7_REGRA"                                          ,"X7_CDOMIN"  ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"              ,"X7_CONDIC"                                        ,"X7_PROPRI"})
// o:TableData("SX7"  ,{"EES_SEQUEN","001"       ,"If(FindFunction('NF400Gatilho'),NF400Gatilho(),'')","EES_COD_I"  ,"P"      ,"N"      ,""        ,""        ,""                      ,"Alltrim(M->EES_PEDIDO) <> '0'"                    ,"S"        })
// o:TableData("SX7"  ,{"EES_PEDIDO","001"       ,"If(FindFunction('NF400Gatilho'),NF400Gatilho(),'')","EES_SEQUEN" ,"P"      ,"N"      ,""        ,""        ,""                      ,"Alltrim(M->EES_PEDIDO) <> '0'"                    ,"S"        })           

         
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
/*---------------------------*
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

Return .T.*/
