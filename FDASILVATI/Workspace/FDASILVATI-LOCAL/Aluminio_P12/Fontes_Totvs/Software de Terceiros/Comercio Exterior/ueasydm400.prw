#INCLUDE "Average.ch"

#define FO_READWRITE  2
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)
#define BLOCK_READ 1024
#define TAB CHR(9)+CHR(9)+CHR(9)+CHR(9)
#define TA2 CHR(9)+CHR(9)+CHR(9)


/*
Funcao      : UEasyDM400
Parametros  : Objeto de update PAI
Retorno     : Nenhum
Objetivos   : Atualização de dicionários e helps
Autor       : Felipe Sales Martinez
Data/Hora   : 30/06/2011
Revisao     : 
Obs.        : 
*/

User Function UEasyDM400(o)

If FindFunction("AVUpdate01")
   oUpd            := AVUpdate01():New()
   oUpd:aChamados  := { {EEC,{|o| AtuMenuEEC(o)}}, {EIC,{|o| UEasyDM400(o)}} }
   oUpd:aChkFlags  := {{"AVFLAGS","DEMURRAGE"}}
   oUpd:cTitulo    := "Tabela de Tarifas do Armador e Controle de Demurrage / Detention"
   oUpd:cDescricao := "Adequando os dicionários para as rotinas de 'Tabelas de Tarifas do Armador' (EECAC176) e 'Controle de Demurrage / Detention' (EASYDM400)."
   oUpd:Init(o)
Else
   MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o helpdesk Average.")
EndIf

Return .T.

*============================*
Static Function UEasyDM400(o)
*============================*

///////////////////////////
//// Inclusão de Menu  ////
/////////////////////////// 
//Estrutura padrao:   MODULO    ,FUNÇÃO     ,CAMINHO                        ,FUNÇÃO SUPERIOR, TITULO PORT.              ,TITULO ESP.             ,TITULO ENG.          ,TIPO ,TABELAS       ,ACCESS      ,OWNER
o:TableData("MENU"   ,{"SIGAEIC","EasyDM400",{"Atualizações","Desembaraco"} ,"EICDI410"     ,{"Controle de Demurrage"  ,"Estadía de control"     ,"Demurrage Control"} ,"1"  ,{"EJ5","EJ6"} ,"xxxxxxxxxx","0"     })
o:DelTableData("MENU",{"SIGAEIC","EICDI450" ,{"Atualizações","Desembaraco"} ,               ,{"Rel. demurrage"         ,"Rel. demurrage"         ,"Demurrage Rel."}    ,"3"  ,{}            ,"xxxxxxxxxx","0"     })


/////////////////////
//Criação de Helps///
////////////////////
  //Helps EWU
  Aadd(o:aHelpProb,{"EWU_FILIAL",{"Filial do Sistema."}}) 
  Aadd(o:aHelpSol ,{"EWU_FILIAL",{"Filial do Sistema."}})

  Aadd(o:aHelpProb,{"EWU_CODTAB",{"Código da tabela de tarifas ","do armador."}}) 
  Aadd(o:aHelpSol ,{"EWU_CODTAB",{"Código da tabela de tarifas ","do armador."}})

  Aadd(o:aHelpProb,{"EWU_ARMADO",{"Codigo do Armador."}}) 
  Aadd(o:aHelpSol ,{"EWU_ARMADO",{"Codigo do Armador."}})

  Aadd(o:aHelpProb,{"EWU_DESARM",{"Descrição do Armador."}})
  Aadd(o:aHelpSol ,{"EWU_DESARM",{"Descrição do Armador."}})

  Aadd(o:aHelpProb,{"EWU_TARIFA",{"Tipo de tarifa (Demurrage ou ","Detention)."}}) 
  Aadd(o:aHelpSol ,{"EWU_TARIFA",{"Tipo de tarifa (Demurrage ou ","Detention)."}})

  Aadd(o:aHelpProb,{"EWU_TIPO"  ,{"Tipo da tarifa"}}) 
  Aadd(o:aHelpSol ,{"EWU_TIPO"  ,{"Tipo da tarifa"}})

  Aadd(o:aHelpProb,{"EWU_COBRAN",{"Tipo de cobrança dos custos."}}) 
  Aadd(o:aHelpSol ,{"EWU_COBRAN",{"Tipo de cobrança dos custos."}})

  Aadd(o:aHelpProb,{"EWU_Y9COD" ,{"Codigo do porto/aeroporto de ","carga/descarga."}}) 
  Aadd(o:aHelpSol ,{"EWU_Y9COD" ,{"Codigo do porto/aeroporto de ","carga/descarga."}})

  Aadd(o:aHelpProb,{"EWU_DESPOR",{"Descrição do porto/aeroporto ","de carga/descarga."}}) 
  Aadd(o:aHelpSol ,{"EWU_DESPOR",{"Descrição do porto/aeroporto ","de carga/descarga."}})

  Aadd(o:aHelpProb,{"EWU_DTINIV",{"Data de inicio da validade de ","cobrança."}}) 
  Aadd(o:aHelpSol ,{"EWU_DTINIV",{"Data de inicio da validade de ","cobrança."}})

  Aadd(o:aHelpProb,{"EWU_DTFINV",{"Data final da validade de ","cobrança."}}) 
  Aadd(o:aHelpSol ,{"EWU_DTFINV",{"Data final da validade de ","cobrança."}})

  Aadd(o:aHelpProb,{"EWU_CONDIA",{"Contagem dos dias para"," contabilização de custos."}}) 
  Aadd(o:aHelpSol ,{"EWU_CONDIA",{"Contagem dos dias para"," contabilização de custos."}})

  Aadd(o:aHelpProb,{"EWU_MOEDA" ,{"Codigo da moeda a ser ","utilizada"}}) 
  Aadd(o:aHelpSol ,{"EWU_MOEDA" ,{"Codigo da moeda a ser ","utilizada"}}) 

  Aadd(o:aHelpProb,{"EWU_DES_SI",{"Moeda a ser utilizada"}}) 
  Aadd(o:aHelpSol ,{"EWU_DES_SI",{"Moeda a ser utilizada"}})

  //Helps EWV:
  Aadd(o:aHelpProb,{"EWV_FILIAL",{"Filial do Sistema."}}) 
  Aadd(o:aHelpSol ,{"EWV_FILIAL",{"Filial do Sistema."}})

  Aadd(o:aHelpProb,{"EWV_ARMADO",{"Codigo do Armador."}}) 
  Aadd(o:aHelpSol ,{"EWV_ARMADO",{"Codigo do Armador."}})

  Aadd(o:aHelpProb,{"EWV_CODTAB",{"Código da tabela de preço ","do armador capa."}}) 
  Aadd(o:aHelpSol ,{"EWV_CODTAB",{"Código da tabela de preço ","do armador capa."}})

  Aadd(o:aHelpProb,{"EWV_CODCON",{"Codigo do Tipo de Container."}}) 
  Aadd(o:aHelpSol ,{"EWV_CODCON",{"Codigo do Tipo de Container."}})

  Aadd(o:aHelpProb,{"EWV_CONTAI",{"Descrição do tipo de ","container."}}) 
  Aadd(o:aHelpSol ,{"EWV_CONTAI",{"Descrição do tipo de ","container."}})

  Aadd(o:aHelpProb,{"EWV_PERINI",{"Periodo inicial de tempo ","para calculo."}})
  Aadd(o:aHelpSol ,{"EWV_PERINI",{"Periodo inicial de tempo ","para calculo."}})

  Aadd(o:aHelpProb,{"EWV_PERFIN",{"Periodo final de tempo para"," calculo."}})
  Aadd(o:aHelpSol ,{"EWV_PERFIN",{"Periodo final de tempo para"," calculo."}})

  Aadd(o:aHelpProb,{"EWV_TARIFA",{"Custo do container pelo ","periodo."}})
  Aadd(o:aHelpSol ,{"EWV_TARIFA",{"Custo do container pelo ","periodo."}})

  //helps EJ5
  Aadd(o:aHelpProb,{"EJ5_FILIAL",{"Filial do Sistema"}}) 
  Aadd(o:aHelpSol ,{"EJ5_FILIAL",{"Filial do Sistema"}})

  Aadd(o:aHelpProb,{"EJ5_CODDEM",{"Codigo do Demurrage"}}) 
  Aadd(o:aHelpSol ,{"EJ5_CODDEM",{"Codigo do Demurrage"}})

  Aadd(o:aHelpProb,{"EJ5_CODARM",{"Codigo do Armador"}}) 
  Aadd(o:aHelpSol ,{"EJ5_CODARM",{"Codigo do Armador"}})

  Aadd(o:aHelpProb,{"EJ5_ARMADO",{"Descricao do Armador"}}) 
  Aadd(o:aHelpSol ,{"EJ5_ARMADO",{"Descricao do Armador"}})

  Aadd(o:aHelpProb,{"EJ5_CODPOR",{"Codigo do porto/aeroporto"," de carga/descarga."}}) 
  Aadd(o:aHelpSol ,{"EJ5_CODPOR",{"Codigo do porto/aeroporto"," de carga/descarga."}}) 

  Aadd(o:aHelpProb,{"EJ5_DESPOR",{"Descrição do porto/aeroporto"," de carga/descarga."}}) 
  Aadd(o:aHelpSol ,{"EJ5_DESPOR",{"Descrição do porto/aeroporto"," de carga/descarga."}})

  Aadd(o:aHelpProb,{"EJ5_TABPRE",{"Tabela de Preço Container"}}) 
  Aadd(o:aHelpSol ,{"EJ5_TABPRE",{"Tabela de Preço Container"}})  

  Aadd(o:aHelpProb,{"EJ5_MOEDA",{"Cod. Moeda utilizada"}}) 
  Aadd(o:aHelpSol ,{"EJ5_MOEDA",{"Cod. Moeda utilizada"}})  

  Aadd(o:aHelpProb,{"EJ5_DESMOE",{"Descrição da moeda utilizada"}})
  Aadd(o:aHelpSol ,{"EJ5_DESMOE",{"Descrição da moeda utilizada"}})

  Aadd(o:aHelpProb,{"EJ5_TARIFA",{"Tipo da Tarifa"}})
  Aadd(o:aHelpSol ,{"EJ5_TARIFA",{"Tipo da Tarifa"}})

  Aadd(o:aHelpProb,{"EJ5_FATURA",{"Numero da fatura da tarifa"}})
  Aadd(o:aHelpSol ,{"EJ5_FATURA",{"Numero da fatura da tarifa"}})

  Aadd(o:aHelpProb,{"EJ5_VENCIM",{"Data de vencimento da fatura"," do tarifa"}})
  Aadd(o:aHelpSol ,{"EJ5_VENCIM",{"Data de vencimento da fatura"," do tarifa"}})

  Aadd(o:aHelpProb,{"EJ5_VATUAL",{"Valor atual do processo"}})
  Aadd(o:aHelpSol ,{"EJ5_VATUAL",{"Valor atual do processo"}})

  Aadd(o:aHelpProb,{"EJ5_VPREVI",{"Valor previsto do processo de"," Demurrage/Detention"}})
  Aadd(o:aHelpSol ,{"EJ5_VPREVI",{"Valor previsto do processo de"," Demurrage/Detention"}})

  Aadd(o:aHelpProb,{"EJ5_VTOTAL",{"Valor total do Demurrage/Detention"}}) 
  Aadd(o:aHelpSol ,{"EJ5_VTOTAL",{"Valor total do Demurrage/Detention"}}) 

  Aadd(o:aHelpProb,{"EJ5_VNEGOC",{"Valor Negociado Demurrage/Detention"}})
  Aadd(o:aHelpSol ,{"EJ5_VNEGOC",{"Valor Negociado Demurrage/Detention"}})

  Aadd(o:aHelpProb,{"EJ5_VFECHA",{"Valor Fechado do Demurrage/Detention"}})
  Aadd(o:aHelpSol ,{"EJ5_VFECHA",{"Valor Fechado do Demurrage/Detention"}})

  Aadd(o:aHelpProb,{"EJ5_MODULO",{"Modulo (EIC/EEC)"}})
  Aadd(o:aHelpSol ,{"EJ5_MODULO",{"Modulo (EIC/EEC)"}})

  //FSM - 13/03/2012 - Inclusao do help
  Aadd(o:aHelpProb,{"EJ5_COBRAN",{"Tipo de cobrança dos custos."}})
  Aadd(o:aHelpSol ,{"EJ5_COBRAN",{"Tipo de cobrança dos custos."}})
  Aadd(o:aHelpProb,{"EJ5_CONDIA",{"Contagem dos dias para"," contabilização de custos."}}) 
  Aadd(o:aHelpSol ,{"EJ5_CONDIA",{"Contagem dos dias para"," contabilização de custos."}})

  //helps EJ6
  Aadd(o:aHelpProb,{"EJ6_FILIAL",{"Filial do Sistema"}})
  Aadd(o:aHelpSol ,{"EJ6_FILIAL",{"Filial do Sistema"}})

  Aadd(o:aHelpProb,{"EJ6_CODDEM",{"Codigo da tabela de capa"}})
  Aadd(o:aHelpSol ,{"EJ6_CODDEM",{"Codigo da tabela de capa"}})

  Aadd(o:aHelpProb,{"EJ6_CODPRO",{"Codigo do processo"}})
  Aadd(o:aHelpSol ,{"EJ6_CODPRO",{"Codigo do processo"}})

  Aadd(o:aHelpProb,{"EJ6_NCONTA",{"Numero do Container"}})
  Aadd(o:aHelpSol ,{"EJ6_NCONTA",{"Numero do Container"}})

  Aadd(o:aHelpProb,{"EJ6_CODCON",{"Codigo do Container"}})
  Aadd(o:aHelpSol ,{"EJ6_CODCON",{"Codigo do Container"}})

  Aadd(o:aHelpProb,{"EJ6_DESCON",{"Descrição de Container"}})
  Aadd(o:aHelpSol ,{"EJ6_DESCON",{"Descrição de Container"}})

  Aadd(o:aHelpProb,{"EJ6_DTRETI",{"Data de retirada"}})
  Aadd(o:aHelpSol ,{"EJ6_DTRETI",{"Data de retirada"}})

  Aadd(o:aHelpProb,{"EJ6_DTPREV",{"Dt prevista de devolução"}})
  Aadd(o:aHelpSol ,{"EJ6_DTPREV",{"Dt prevista de devolução"}})

  Aadd(o:aHelpProb,{"EJ6_DTDEVO",{"Data de devolução"}})
  Aadd(o:aHelpSol ,{"EJ6_DTDEVO",{"Data de devolução"}})

  Aadd(o:aHelpProb,{"EJ6_QTDPRE",{"Quantidade de dias previsto"}})
  Aadd(o:aHelpSol ,{"EJ6_QTDPRE",{"Quantidade de dias previsto"}})

  //FSM - 13/03/2012 - Alterado o Help
  Aadd(o:aHelpProb,{"EJ6_VTARPR",{"Valor Medio previsto da tarifa"}})
  Aadd(o:aHelpSol ,{"EJ6_VTARPR",{"Valor Medio previsto da tarifa"}})

  Aadd(o:aHelpProb,{"EJ6_VLPREV",{"Valor previsto do Demurrage"}})
  Aadd(o:aHelpSol ,{"EJ6_VLPREV",{"Valor previsto do Demurrage"}})

  Aadd(o:aHelpProb,{"EJ6_QTDATU",{"Quantidade atual de dias"}})
  Aadd(o:aHelpSol ,{"EJ6_QTDATU",{"Quantidade atual de dias"}})

  //FSM - 13/03/2012 - Alterado o Help
  Aadd(o:aHelpProb,{"EJ6_VTARAT",{"Valor atual Medio da tarifa"}})
  Aadd(o:aHelpSol ,{"EJ6_VTARAT",{"Valor atual Medio da tarifa"}})

  Aadd(o:aHelpProb,{"EJ6_VLATUA",{"Valor atual do Demurrage"}})
  Aadd(o:aHelpSol ,{"EJ6_VLATUA",{"Valor atual do Demurrage"}})

  Aadd(o:aHelpProb,{"EJ6_QTDFIN",{"Quantidade final de dias"}})
  Aadd(o:aHelpSol ,{"EJ6_QTDFIN",{"Quantidade final de dias"}})

  //FSM - 13/03/2012 - Alterado o Help
  Aadd(o:aHelpProb,{"EJ6_VTARFI",{"Valor Medio da tarifa final"}})
  Aadd(o:aHelpSol ,{"EJ6_VTARFI",{"Valor Medio da tarifa final"}})

  Aadd(o:aHelpProb,{"EJ6_VLFINA",{"Valor final do Demurrage"}})
  Aadd(o:aHelpSol ,{"EJ6_VLFINA",{"Valor final do Demurrage"}})

  Aadd(o:aHelpProb,{"EJ6_CHAVE",{"Chave Unica"}})
  Aadd(o:aHelpSol ,{"EJ6_CHAVE",{"Chave Unica"}})

  Aadd(o:aHelpProb,{"EJ6_MODULO",{"Modulo (EIC/EEC)"}})
  Aadd(o:aHelpSol ,{"EJ6_MODULO",{"Modulo (EIC/EEC)"}}) 


  //EXL:
  Aadd(o:aHelpProb,{"EXL_ARMADO",{"Codigo do Armador"}})
  Aadd(o:aHelpSol ,{"EXL_ARMADO",{"Codigo do Armador"}})


  //SJD:
  Aadd(o:aHelpProb,{"JD_DTPREVI",{"Dt.prevista de devolução"}})
  Aadd(o:aHelpSol ,{"JD_DTPREVI",{"Dt.prevista de devolução"}})


   //EX9:
  Aadd(o:aHelpProb,{"EX9_DTRETI",{"Data de retirada"}})
  Aadd(o:aHelpSol ,{"EX9_DTRETI",{"Data de retirada"}})

  Aadd(o:aHelpProb,{"EX9_DTPREV",{"Dt prevista devolução"}})
  Aadd(o:aHelpSol ,{"EX9_DTPREV",{"Dt prevista devolução"}})

  Aadd(o:aHelpProb,{"EX9_DTDEVO",{"Data de devolução"}})
  Aadd(o:aHelpSol ,{"EX9_DTDEVO",{"Data de devolução"}})


//////////////////////
//Criação de Indices//
//////////////////////
//SIX 
   //o:TableStruct("SIX",{ "INDICE","ORDEM" ,"CHAVE"                                                  ,"DESCRICAO"                             ,"DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ" })
   //EWU
     o:TableData("SIX"  ,{"EWU"    ,"1"     ,"EWU_FILIAL+EWU_ARMADO+EWU_CODTAB"                       ,"Cod.Armador + Codigo"                  ,""       ,""       ,"S"     ,""  ,""        ,"S"        })
     o:TableData("SIX"  ,{"EWU"    ,"2"     ,"EWU_FILIAL+EWU_ARMADO+EWU_Y9COD"                        ,"Cod.Armador + Porto"                   ,""       ,""       ,"S"     ,""  ,""        ,"S"        })

   //EWV
     o:TableData("SIX"  ,{"EWV"    ,"1"     ,"EWV_FILIAL+EWV_ARMADO+EWV_CODTAB+EWV_CODCON+EWV_PERINI" ,"Cod Armador+Cod Capa+Cod.Cont+Per Ini.",""       ,""       ,"S"     ,""  ,""        ,"S"        })

   //EJ5
     o:TableData("SIX"  ,{"EJ5"    ,"1"     ,"EJ5_FILIAL+EJ5_CODDEM"                                  ,"Filial+Codigo"                         ,""       ,""       ,"S"     ,""  ,""        ,"S"        })
     o:TableData("SIX"  ,{"EJ5"    ,"2"     ,"EJ5_FILIAL+EJ5_TABPRE"                                  ,"Filial+Cod.Tab.Tarifa"                 ,""       ,""       ,"S"     ,""  ,""        ,"S"        })

   //EJ6
     o:TableData("SIX"  ,{"EJ6"    ,"1"     ,"EJ6_FILIAL+EJ6_CODDEM+EJ6_CODPRO+EJ6_CODCON+EJ6_NCONTA" ,"Cod+Processo+CodCont+NCont"            ,""       ,""       ,"S"     ,""  ,""        ,"S"        })
     o:TableData("SIX"  ,{"EJ6"    ,"2"     ,"EJ6_FILIAL+EJ6_CHAVE"                                   ,"Campo Chave"                           ,""       ,""       ,"S"     ,""  ,""        ,"S"        })
     o:TableData("SIX"  ,{"EJ6"    ,"3"     ,"EJ6_FILIAL+EJ6_CODDEM+EJ6_CODCON"                       ,"Cod+Processo+CodCont"                  ,""       ,""       ,"S"     ,""  ,""        ,"S"        })



   ////////////////////////
   //Criação dos Pergunte//
   ////////////////////////
   //o:TableStruct("SX1",{"X1_GRUPO","X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"             ,"X1_TAMANHO"          ,"X1_DECIMAL"          ,"X1_PRESEL" ,"X1_GSC","X1_VALID"                       ,"X1_VAR01" ,"X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL"})
   //EIC:
     o:TableData("SX1"  ,{"EICDEM"   ,"01"            ,"Processo ?",           ,           ,"MV_CH1"    ,AVSX3("W6_HAWB",2) ,AVSX3("W6_HAWB",3) ,AVSX3("W6_HAWB",4) ,0          ,"G"  	 ,"NaoVazio().And.ExistCpo('SW6') " ,"MV_PAR01" ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"SW6"  ,"S"      ,           ,         ,            ,        })

   //EEC:
     o:TableData("SX1"  ,{"EECDEM"  ,"01"            ,"Processo ?",           ,           ,"MV_CH1"    ,AVSX3("EEC_PREEMB",2) ,AVSX3("EEC_PREEMB",3) ,AVSX3("EEC_PREEMB",4) ,0          ,"G"  	 ,"NaoVazio().And.ExistCpo('EEC')"   ,"MV_PAR01" ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,"EEC"  ,"S"      ,           ,         ,            ,        })
     
//////////////////////
//Criação das Tabelas//
//////////////////////

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
MsSeek("SA1") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
  //SX2:
  //o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME"                        ,"X2_NOMESPA","X2_NOMEENG" ,"X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO"                                               ,"X2_PYME","X2_MODULO","X2_DISPLAY"})
  
  //RMD - 16/11/12 - Incluída a chave única das tabelas EWU e EWV
  
  //EWU:
    o:TableData("SX2"  ,{"EWU"     , cPath   ,"EWU"+cNome ,"Tabela Tarifas do Armador Capa" ,""          ,""           ,""         ,"C"      ,"E"        ,"E"         ,0         ,""      ,"EWU_FILIAL+EWU_ARMADO+EWU_CODTAB"                       ,"S"      ,           ,            })
  //EWV
    o:TableData("SX2"  ,{"EWV"     , cPath   ,"EWV"+cNome ,"Tab Tarifas do Armador Detalhe" ,""          ,""           ,""         ,"C"      ,"E"        ,"E"         ,0         ,""      ,"EWV_FILIAL+EWV_ARMADO+EWV_CODTAB+EWV_CODCON+EWV_PERINI" ,"S"      ,           ,            })
  //EJ5
    o:TableData("SX2"  ,{"EJ5"     , cPath   ,"EJ5"+cNome ,"Controle de Demurrage Capa"     ,""          ,""           ,""         ,"C"      ,"E"        ,"E"         ,0         ,""      ,"EJ5_FILIAL+EJ5_CODDEM"                                  ,"S"      ,           ,            })   
  //EJ6
    o:TableData("SX2"  ,{"EJ6"     , cPath   ,"EJ6"+cNome ,"Controle de Demurrage Detalhes" ,""          ,""           ,""         ,"C"      ,"E"        ,"E"         ,0         ,""      ,"EJ6_FILIAL+EJ6_CODDEM+EJ6_CODPRO+EJ6_CODCON+EJ6_NCONTA" ,"S"      ,           ,            })
                                                                                                                                                                                        
//////////////////////
//Criação dos Campos//
//////////////////////  
//***USADO***
//Caso seja alterar USADO, seguir regra de no campo X3_USADO usar:
//TODOS_MODULOS = Todos os modulos.
//TODOS_AVG     = Modulos EIC, EEC, EDC, EFF, ECO
//BASICO_AVG    = Modulos EIC, EEC, EDC  
//EIC_USADO     = EIC
//EEC_USADO     = EEC
//EDC_USADO     = EDC
//NAO_USADO     = Não usado  
//***RESERVADO*** // inserir os nomes das defines que deseja colocar no reservado, por exemplo NOME+TIPO+TAM+DEC+OBRIGAT
//NOME
//TIPO
//TAM 
//DEC 
//ORDEM
//OBRIGAT
//USO

//SX3:
//EWU:
//o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EWU"      ,"01"      ,"EWU_FILIAL" ,"C"       ,2            ,0           ,"Filial"        ,""          ,""          ,"Filial do Sistema"         ,""          ,""           ,              ,                                                                   ,NAO_USADO    ,                                                               ,        ,           ,                       ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                                       ,             ,             ,             ,                       ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"02"      ,"EWU_CODTAB" ,"C"       ,15           ,0           ,"Codigo"        ,""          ,""          ,"Cod. Tarifas do Armador"   ,""          ,""           ,"@!"          ,"NaoVazio() .And. ExistChav('EWU').And.AC176ValCampo('EWU_CODTAB')",TODOS_MODULOS,                                                               ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,                                       ,             ,             ,             ,"lInclui"              ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"03"      ,"EWU_ARMADO" ,"C"       ,3            ,0           ,"Cod. Armador"  ,""          ,""          ,"Codigo do Armador"         ,""          ,""           ,              ,                                                                   ,NAO_USADO    ,                                                               ,        ,           ,                       ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                                       ,             ,             ,             ,                       ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"04"      ,"EWU_DESARM" ,"C"       ,40           ,0           ,"Desc Armador"  ,""          ,""          ,"Descricao do Armador"      ,""          ,""           ,              ,                                                                   ,NAO_USADO    ,                                                               ,        ,           ,                       ,           ,             ,            ,"S"         ,            ,"V"         ,             ,            ,                                       ,             ,             ,             ,                       ,"Posicione('SY5',1,xFilial('EWU') + EWU->EWU_ARMADO ,'Y5_NOME')"  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"05"      ,"EWU_TARIFA" ,"C"       ,1            ,0           ,"Tarifa"        ,""          ,""          ,"Tarifa"                    ,""          ,""           ,              ,                                                                   ,TODOS_MODULOS,"'1'"                                                          ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,"1=Demurrage;2=Detention"              ,             ,             ,             ,"lInclui .Or. lAltera" ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"06"      ,"EWU_TIPO"   ,"C"       ,1            ,0           ,"Tipo tarifa"   ,""          ,""          ,"Tipo da Tarifa"            ,""          ,""           ,              ,                                                                   ,TODOS_MODULOS,"'1'"                                                          ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,"1=Merchant Haulage;2=Carrier Haulage" ,             ,             ,             ,"lInclui .Or. lAltera" ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"07"      ,"EWU_COBRAN" ,"C"       ,1            ,0           ,"Cob.Free Tim"  ,""          ,""          ,"Cobrança free time"        ,""          ,""           ,              ,                                                                   ,TODOS_MODULOS,"'1'"                                                          ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,"1=Normal;2=Retroativa"                ,             ,             ,             ,"lInclui .Or. lAltera" ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"08"      ,"EWU_Y9COD"  ,"C"       ,5            ,0           ,"Cod. Porto"    ,""          ,""          ,"Cod porto de carga/descar" ,""          ,""           ,"@!"          ,"AC176ValCampo('EWU_Y9COD')"                                       ,TODOS_MODULOS,                                                               ,"SY9"   ,           ,NOME+ORDEM+USO         ,           ,"S"          ,            ,"S"         ,            ,"R"         ,             ,            ,                                       ,             ,             ,             ,"lInclui .Or. lAltera" ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"09"      ,"EWU_DESPOR" ,"C"       ,25           ,0           ,"Descr. porto"  ,""          ,""          ,"Desc porto de carga/desca" ,""          ,""           ,"@!"          ,                                                                   ,TODOS_MODULOS,"Posicione('SY9',1,xFilial('SY9') + M->EWU_Y9COD ,'Y9_DESCR')" ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"V"         ,             ,            ,                                       ,             ,             ,             ,".F."                  ,"Posicione('SY9',1,xFilial('SY9') + EWU->EWU_Y9COD ,'Y9_DESCR')"  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"10"      ,"EWU_DTINIV" ,"D"       ,8            ,0           ,"Dt.Ini.Valid"  ,""          ,""          ,"Data inicial da validade"  ,""          ,""           ,"@D"          ,                                                                   ,TODOS_MODULOS,                                                               ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                                       ,             ,             ,             ,"lInclui .Or. lAltera" ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"11"      ,"EWU_DTFINV" ,"D"       ,8            ,0           ,"Dt.Fin.Valid"  ,""          ,""          ,"Data final da validade"    ,""          ,""           ,"@D"          ,"AC176ValCampo('EWU_DTFINV')"                                      ,TODOS_MODULOS,                                                               ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                                       ,             ,             ,             ,"lInclui .Or. lAltera" ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"12"      ,"EWU_CONDIA" ,"C"       ,1            ,0           ,"Cont. Dias"    ,""          ,""          ,"Contagem de dias"          ,""          ,""           ,              ,                                                                   ,TODOS_MODULOS,"'1'"                                                          ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,"1=Dias Corridos;2=De Seg. à Sex."     ,             ,             ,             ,"lInclui .Or. lAltera" ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"13"      ,"EWU_MOEDA"  ,"C"       ,3            ,0           ,"Cod. Moeda"    ,""          ,""          ,"Cod. Moeda utilizada"      ,""          ,""           ,"@!"          ,"ExistCpo('SYF')"                                                  ,TODOS_MODULOS,                                                               ,"SYF"   ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,"S"          ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,                                       ,             ,             ,             ,"lInclui .Or. lAltera" ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWU"      ,"14"      ,"EWU_DES_SI" ,"C"       ,30           ,0           ,"Moeda"         ,""          ,""          ,"Moeda utilizada"           ,""          ,""           ,"@!"          ,                                                                   ,TODOS_MODULOS,"Posicione('SYF',1,xFilial('SYF')+ M->EWU_MOEDA ,'YF_DESC_SI')",        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"V"         ,             ,            ,                                       ,             ,             ,             ,".F."                  ,"Posicione('SYF',1,xFilial('SYF')+ EWU->EWU_MOEDA ,'YF_DESC_SI')" ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//EWV:
//o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EWV"   ,"01"      ,"EWV_FILIAL" ,"C"       ,2            ,0           ,"Filial"              ,""          ,""          ,"Filial do Sistema"         ,""          ,""           ,               ,            ,NAO_USADO    ,             ,        ,           ,""                     ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,         ,             ,             ,             ,                       ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWV"   ,"02"      ,"EWV_ARMADO" ,"C"       ,3            ,0           ,"Cod. Armador"        ,""          ,""          ,"Codigo do Armador"         ,""          ,""           ,               ,            ,NAO_USADO    ,             ,        ,           ,""                     ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,         ,             ,             ,             ,                       ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWV"   ,"03"      ,"EWV_CODTAB" ,"C"       ,15           ,0           ,"Codigo Capa"         ,""          ,""          ,"Cod. Tab. de tarifas capa" ,""          ,""           ,"@!"           ,            ,NAO_USADO    ,             ,        ,           ,""                     ,           ,             ,            ,"N"         ,            ,"R"         ,             ,            ,         ,             ,             ,             ,                       ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWV"   ,"04"      ,"EWV_CODCON" ,"C"       ,6            ,0           ,"Cod Containe"        ,""          ,""          ,"Codigo do Container"       ,""          ,""           ,               ,            ,TODOS_MODULOS,             ,"C3"    ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,"S"          ,            ,"S"         ,            ,"R"         ,             ,            ,         ,             ,             ,             ,"lInclui .Or. lAltera" ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWV"   ,"05"      ,"EWV_CONTAI" ,"C"       ,55           ,0           ,"Desc Contain"        ,""          ,""          ,"Descrição de Container"    ,""          ,""           ,               ,            ,NAO_USADO    ,             ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"V"         ,             ,            ,         ,             ,             ,             ,".F."                  ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWV"   ,"06"      ,"EWV_PERINI" ,"C"       ,3            ,0           ,"Period Ini."         ,""          ,""          ,"Periodo inicial"           ,""          ,""           ,"@E 999"       ,            ,TODOS_MODULOS,             ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,         ,             ,             ,             ,"lInclui .Or. lAltera" ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWV"   ,"07"      ,"EWV_PERFIN" ,"C"       ,3            ,0           ,"Period Fin."         ,""          ,""          ,"Periodo final"             ,""          ,""           ,"@E 999"       ,            ,TODOS_MODULOS,             ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,         ,             ,             ,             ,"lInclui .Or. lAltera" ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EWV"   ,"08"      ,"EWV_TARIFA" ,"N"       ,10           ,2           ,"Tarifa"              ,""          ,""          ,"Custo do periodo (Tarifa)" ,""          ,""           ,"@E 999,999.99","Positivo()",TODOS_MODULOS,             ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,         ,             ,             ,             ,"lInclui .Or. lAltera" ,            ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//EJ5:
//o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL","X3_TITULO" ,"X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EJ5"   ,"01"      ,"EJ5_FILIAL" ,"C"       ,2            ,0           ,"Filial"       ,""          ,""          ,"Filial do Sistema"         ,""          ,""           ,                            ,                                                                   ,NAO_USADO    ,                                                                            ,        ,           ,                       ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"02"      ,"EJ5_CODDEM" ,"C"       ,15           ,0           ,"Cod. Demurra" ,""          ,""          ,"Codigo do Demurrage"       ,""          ,""           ,"@!"                        ,"NaoVazio() .And. ExistChav('EJ5') "                               ,TODOS_MODULOS,                                                                            ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,                           ,             ,             ,             ,"Inclui"                  ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"03"      ,"EJ5_CODARM" ,"C"       ,3            ,0           ,"Cod. Armador" ,""          ,""          ,"Codigo do Armador"         ,""          ,""           ,                            ,"ExistCpo('SY5').And.DM400ValDado(A,B,C,D)"                        ,TODOS_MODULOS,                                                                            ,"SY5"   ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,"S"          ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,                           ,             ,             ,             ,"Inclui"                  ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"04"      ,"EJ5_ARMADO" ,"C"       ,40           ,0           ,"Desc Armador" ,""          ,""          ,"Descricao do Armador"      ,""          ,""           ,                            ,                                                                   ,TODOS_MODULOS,"Posicione('SY5',1,xFilial('EJ5') + M->EJ5_CODARM ,'Y5_NOME')"              ,        ,           ,                       ,           ,             ,            ,"S"         ,"V"         ,"V"         ,             ,            ,                           ,             ,             ,             ,                          ,"Posicione('SY5',1,xFilial('EJ5') + EJ5->EJ5_CODARM ,'Y5_NOME')"  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"05"      ,"EJ5_CODPOR" ,"C"       ,5            ,0           ,"Cod. Porto"   ,""          ,""          ,"Cod porto de carga/descar" ,""          ,""           ,                            ,"ExistCpo('SY9').And.DM400ValDado(A,B,C,D)"                        ,TODOS_MODULOS,                                                                            ,"SY9"   ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,"S"          ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,                           ,             ,             ,             ,"Inclui"                  ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"06"      ,"EJ5_DESPOR" ,"C"       ,25           ,0           ,"Descr. porto" ,""          ,""          ,"Desc porto de carga/desca" ,""          ,""           ,"@!"                        ,                                                                   ,TODOS_MODULOS,"Posicione('SY9',1,xFilial('SY9') + M->EJ5_CODPOR ,'Y9_DESCR')"             ,        ,           ,                       ,           ,             ,            ,"S"         ,"V"         ,"V"         ,             ,            ,                           ,             ,             ,             ,                          ,"Posicione('SY9',1,xFilial('SY9') + EJ5->EJ5_CODPOR ,'Y9_DESCR')" ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"07"      ,"EJ5_TABPRE" ,"C"       ,15           ,0           ,"Tab. Preco"   ,""          ,""          ,"Tabela de Preco Container" ,""          ,""           ,                            ,"DM400ValDado(A,B,C,D)"                                            ,TODOS_MODULOS,                                                                            ,"EWU"   ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,"S"          ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"08"      ,"EJ5_MOEDA"  ,"C"       ,3            ,0           ,"Cod. Moeda"   ,""          ,""          ,"Cod. Moeda utilizada"      ,""          ,""           ,"@!"                        ,                                                                   ,TODOS_MODULOS,                                                                            ,        ,           ,NOME+ORDEM+USO         ,           ,"S"          ,            ,"S"         ,"V"         ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"09"      ,"EJ5_DESMOE" ,"C"       ,30           ,0           ,"Moeda"        ,""          ,""          ,"Moeda utilizada"           ,""          ,""           ,"@!"                        ,                                                                   ,TODOS_MODULOS,"Posicione('SYF',1,xFilial('SYF')+ M->EJ5_MOEDA ,'YF_DESC_SI')"             ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"V"         ,             ,            ,                           ,             ,             ,             ,                          ,"Posicione('SYF',1,xFilial('SYF')+ EJ5->EJ5_MOEDA ,'YF_DESC_SI')" ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"10"      ,"EJ5_TARIFA" ,"C"       ,1            ,0           ,"Tarifa"       ,""          ,""          ,"Tipo da Tarifa"            ,""          ,""           ,                            ,                                                                   ,TODOS_MODULOS,"IIf(nModulo==17,1,2)"                                                      ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,"1=Demurrage;2=Detention"  ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"11"      ,"EJ5_FATURA" ,"C"       ,30           ,0           ,"Nº Fatura"    ,""          ,""          ,"Nº Fatura"                 ,""          ,""           ,"@!"                        ,                                                                   ,TODOS_MODULOS,                                                                            ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"12"      ,"EJ5_VENCIM" ,"D"       ,8            ,0           ,"Dt. Vencimen" ,""          ,""          ,"Data de vencimento"        ,""          ,""           ,"@D"                        ,"DM400ValDado(A,B,C,D)"                                            ,TODOS_MODULOS,                                                                            ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"13"      ,"EJ5_VATUAL" ,"N"       ,16           ,2           ,"Valor atual"  ,""          ,""          ,"Valor atual"               ,""          ,""           ,"@E 9,999,999,999,999.99"  ,                                                                   ,TODOS_MODULOS,                                                                            ,        ,           ,                       ,           ,             ,            ,"N"         ,"V"         ,"V"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"14"      ,"EJ5_VPREVI" ,"N"       ,16           ,2           ,"Valor previ"  ,""          ,""          ,"Valor previsto"            ,""          ,""           ,"@E 9,999,999,999,999.99"  ,                                                                   ,TODOS_MODULOS,                                                                            ,        ,           ,                       ,           ,             ,            ,"N"         ,"V"         ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"15"      ,"EJ5_VTOTAL" ,"N"       ,16           ,2           ,"Valor Total"  ,""          ,""          ,"Valor Total"               ,""          ,""           ,"@E 9,999,999,999,999.99"  ,                                                                   ,TODOS_MODULOS,                                                                            ,        ,           ,                       ,           ,             ,            ,"N"         ,"V"         ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"16"      ,"EJ5_VNEGOC" ,"N"       ,16           ,2           ,"Vl.Negocio"   ,""          ,""          ,"Valor Negociado"           ,""          ,""           ,"@E 9,999,999,999,999.99"  ,"Positivo()"                                                       ,TODOS_MODULOS,                                                                            ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"17"      ,"EJ5_VFECHA" ,"N"       ,16           ,2           ,"Vl. Fechado"  ,""          ,""          ,"Valor Fechado"             ,""          ,""           ,"@E 9,999,999,999,999.99"  ,"Positivo()"                                                       ,TODOS_MODULOS,                                                                            ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"18"      ,"EJ5_MODULO" ,"C"       ,3            ,0           ,"Modulo"       ,""          ,""          ,"Modulo (EIC/EEC)"          ,""          ,""           ,"@!"                        ,                                                                   ,NAO_USADO    ,                                                                            ,        ,           ,                       ,           ,             ,            ,"N"         ,            ,"R"         ,             ,            ,                           ,             ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   //FSM - 13/03/2012 - Inclusao dos campos
   o:TableData("SX3"  ,{"EJ5"   ,"19"      ,"EJ5_COBRAN" ,"C"       ,1            ,0           ,"Tipo Cobran"  ,""         ,""           ,"Tipo de Cobrança"          ,""          ,""           ,                            ,                                                                   ,TODOS_MODULOS,"Posicione('EWU',1,xFilial('EWU')+M->EJ5_CODARM+M->EJ5_TABPRE,'EWU_COBRAN')",        ,           ,                       ,           ,             ,            ,"N"         ,"V"         ,"V"         ,             ,            ,"1=Normal;2=Retroativa"             ,    ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ5"   ,"20"      ,"EJ5_CONDIA" ,"C"       ,1            ,0           ,"Cont. Dias"   ,""         ,""           ,"Contagem dos dias"         ,""          ,""           ,                            ,                                                                   ,TODOS_MODULOS,"Posicione('EWU',1,xFilial('EWU')+M->EJ5_CODARM+M->EJ5_TABPRE,'EWU_CONDIA')",        ,           ,                       ,           ,             ,            ,"N"         ,"V"         ,"V"         ,             ,            ,"1=Dias Corridos;2=De Seg. à Sex."  ,    ,             ,             ,                          ,                                                                  ,            ,            ,           ,            ,           ,           ,            ,           ,         })


//EJ6:
//o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG"    ,"X3_DESCRIC"                 ,"X3_DESCSPA","X3_DESCENG","X3_PICTURE"                 ,"X3_VALID"                           ,"X3_USADO"   ,"X3_RELACAO"                                                                                             ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"            ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EJ6"   ,"01"      ,"EJ6_FILIAL" ,"C"       ,2            ,0           ,"Filial"        ,""          ,""          ,"Filial do Sistema"          ,""          ,""           ,                            ,                                     ,NAO_USADO    ,                                                                                                         ,        ,           ,                       ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"02"      ,"EJ6_CODDEM" ,"C"       ,15           ,0           ,"Cod. Capa"     ,""          ,""          ,"Codigo da tabela de capa"   ,""          ,""           ,"@!"                        ,"NaoVazio() .And. ExistChav('EJ6') " ,NAO_USADO    ,                                                                                                         ,        ,           ,                       ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"03"      ,"EJ6_CODPRO" ,"C"       ,30           ,0           ,"Processo"      ,""          ,""          ,"Codigo do processo"         ,""          ,""           ,"@!"                        ,"NaoVazio()"                         ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"04"      ,"EJ6_NCONTA" ,"C"       ,20           ,0           ,"Nr.Container"  ,""          ,""          ,"Nr do Container"            ,""          ,""           ,"@R XXXX-XXXXXX/X"          ,                                     ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"05"      ,"EJ6_CODCON" ,"C"       ,6            ,0           ,"Cod Containe"  ,""          ,""          ,"Codigo do Container"        ,""          ,""           ,                            ,                                     ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,"S"          ,            ,"S"         ,"V"         ,"R"         ,"Ç"          ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"06"      ,"EJ6_DESCON" ,"C"       ,55           ,0           ,"Desc Contain"  ,""          ,""          ,"Descrição de Container"     ,""          ,""           ,                            ,                                     ,TODOS_MODULOS,"IIF(!Inclui,Posicione('SX5',1,xFilial('SX5')+'C3'+AvKey(EJ6->EJ6_CODCON,'EJ6_CODCON'),'X5_DESCRI'),'')" ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"V"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"07"      ,"EJ6_DTRETI" ,"D"       ,8            ,0           ,"Dt. Retirada"  ,""          ,""          ,"Data de retirada"           ,""          ,""           ,"@D"                        ,                                     ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"08"      ,"EJ6_DTPREV" ,"D"       ,8            ,0           ,"Dt.Prev.Devo"  ,""          ,""          ,"Dt prevista de devolução "  ,""          ,""           ,"@D"                        ,""                                   ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"09"      ,"EJ6_DTDEVO" ,"D"       ,8            ,0           ,"Dt. Devoluc"   ,""          ,""          ,"Data de devolução"          ,""          ,""           ,"@D"                        ,"DM400ValDado(A,B,C,D)"              ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"10"      ,"EJ6_QTDPRE" ,"N"       ,7            ,0           ,"Qnt.Dias Pre"  ,""          ,""          ,"Qnt de dias previsto"       ,""          ,""           ,"@E 9,999,999"              ,"Positivo()"                         ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   //FSM - 13/03/2012 - Alterado o nome/descricao do campo:
   o:TableData("SX3"  ,{"EJ6"   ,"11"      ,"EJ6_VTARPR" ,"N"       ,10           ,2           ,"Tar.Med.Prev"  ,""          ,""          ,"Valor Medio tarifa previs"  ,""          ,""           ,"@E 9,999,999.99"           ,"Positivo()"                         ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"12"      ,"EJ6_VLPREV" ,"N"       ,16           ,2           ,"Vl. Previsto"  ,""          ,""          ,"Valor previsto Demurrage"   ,""          ,""           ,"@E 9,999,999,999,999.99"  ,"Positivo()"                         ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{"EJ6"   ,"13"      ,"EJ6_QTDATU" ,"N"       ,7            ,0           ,"Qnt.Dias Atu"  ,""          ,""          ,"Qnt atual de dias"          ,""          ,""           ,"@E 9,999,999"              ,"Positivo()"                         ,TODOS_MODULOS,"DM400AtuTarifa()"                                                                                       ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"V"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   //FSM - 13/03/2012 - Alterado o nome/descricao do campo:   
   o:TableData("SX3"  ,{"EJ6"   ,"14"      ,"EJ6_VTARAT" ,"N"       ,10           ,2           ,"Tar.Med.Atua"  ,""          ,""          ,"Valor Medio atual da tari"  ,""          ,""           ,"@E 9,999,999.99"           ,"Positivo()"                         ,TODOS_MODULOS,"DM400AtuTarifa()"                                                                                       ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"V"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })   
   o:TableData("SX3"  ,{"EJ6"   ,"15"      ,"EJ6_VLATUA" ,"N"       ,16           ,2           ,"Vl. Atual"     ,""          ,""          ,"Valor atual do Demurrage"   ,""          ,""           ,"@E 9,999,999,999,999.99"  ,"Positivo()"                         ,TODOS_MODULOS,"DM400AtuTarifa()"                                                                                       ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"V"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"16"      ,"EJ6_QTDFIN" ,"N"       ,7            ,0           ,"Qnt.Dias Fin"  ,""          ,""          ,"Qnt final de dias"          ,""          ,""           ,"@E 999,999"                ,"Positivo()"                         ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   //FSM - 13/03/2012 - Alterado o nome/descricao do campo:
   o:TableData("SX3"  ,{"EJ6"   ,"17"      ,"EJ6_VTARFI" ,"N"       ,10           ,2           ,"Tar.Med.Fin"   ,""          ,""          ,"Valor Medio da tarifa fin"  ,""          ,""           ,"@E 9,999,999.99"           ,"Positivo()"                         ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"18"      ,"EJ6_VLFINA" ,"N"       ,16           ,2           ,"Vl. Final"     ,""          ,""          ,"Valor final do Demurrage"   ,""          ,""           ,"@E 9,999,999,999,999.99"  ,"Positivo()"                         ,TODOS_MODULOS,                                                                                                         ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,"V"         ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"19"      ,"EJ6_CHAVE"  ,"C"       ,56           ,0           ,"Chave"         ,""          ,""          ,"Chave Unica"                ,""          ,""           ,""                          ,                                     ,NAO_USADO    ,                                                                                                         ,        ,           ,                       ,           ,             ,            ,"N"         ,            ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EJ6"   ,"20"      ,"EJ6_MODULO" ,"C"       ,3            ,0           ,"Modulo"        ,""          ,""          ,"Modulo (EIC/EEC)"           ,""          ,""           ,"@!"                        ,                                     ,NAO_USADO    ,                                                                                                         ,        ,           ,                       ,           ,             ,            ,"N"         ,            ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })


//EXL:
//o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG"        ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV"    ,"X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EXL"      ,"AJ"      ,"EXL_ARMADO" ,"C"       ,3            ,0           ,"Cod. Armador"  ,""          ,""          ,"Codigo do Armador"          ,""          ,""           ,                ,"ExistCpo('SY5')" ,TODOS_MODULOS,             ,"SY5"   ,           ,NOME+ORDEM+USO ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//SJD:
//o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC"                 ,"X3_DESCSPA","X3_DESCENG" ,"X3_PICTURE"    ,"X3_VALID"                                   ,"X3_USADO"   ,"X3_RELACAO"   ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"            ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"  ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"SJD"      ,          ,"JD_DT_ENT"  ,          ,             ,            ,                ,            ,            ,                             ,            ,             ,                ,                                             ,             ,               ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,            ,            ,            ,"Ç"          ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SJD"      ,          ,"JD_CONTAIN" ,          ,20           ,            ,                ,            ,            ,                             ,            ,             ,                ,                                             ,             ,               ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,            ,            ,            ,"Ç"          ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"SJD"      ,"11"      ,"JD_DTPREVI" ,"D"       ,8            ,0           ,"Dt.Prev.Devo"  ,""          ,""          ,"Dt.prevista de devolução"   ,""          ,""           ,"@D"            ,"ExecBlock('EICDI410',.F.,.F.,'JD_DTPREVI')" ,TODOS_MODULOS,               ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })

//EX9:
//o:TableStruct("SX3",{"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL","X3_TITULO"     ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC"              ,"X3_DESCSPA","X3_DESCENG" ,"X3_PICTURE"    ,"X3_VALID"                            ,"X3_USADO"   ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV"            ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA","X3_CBOXENG"  ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW"  ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"})
   o:TableData("SX3"  ,{"EX9"      ,          ,"EX9_TIPCON" ,          ,             ,            ,                ,            ,            ,                          ,            ,             ,                ,"ExistCpo('SX5','C3'+M->EX9_TIPCON)"  ,             ,""           ,"C3"    ,           ,                       ,           ,             ,            ,            ,            ,            ,             ,            ,""        ,""           ,""           ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EX9"      ,"20"      ,"EX9_DTRETI" ,"D"       ,8            ,0           ,"Dt. Retirada"  ,""          ,""          ,"Data de retirada"        ,""          ,""           ,"@D"            ,"AE104VCampo('EX9_DTRETI')"           ,TODOS_MODULOS,             ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EX9"      ,"21"      ,"EX9_DTPREV" ,"D"       ,8            ,0           ,"Dt.Prev.Devo"  ,""          ,""          ,"Dt prevista devolução"   ,""          ,""           ,"@D"            ,"AE104VCampo('EX9_DTPREV')"           ,TODOS_MODULOS,             ,        ,           ,NOME+ORDEM+USO+OBRIGAT ,           ,             ,            ,"S"         ,            ,"R"         ,"Ç"          ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })
   o:TableData("SX3"  ,{"EX9"      ,"22"      ,"EX9_DTDEVO" ,"D"       ,8            ,0           ,"Dt.Devolucao"  ,""          ,""          ,"Data de devolução"       ,""          ,""           ,"@D"            ,"AE104VCampo('EX9_DTDEVO')"           ,TODOS_MODULOS,             ,        ,           ,NOME+ORDEM+USO         ,           ,             ,            ,"S"         ,            ,"R"         ,             ,            ,          ,             ,             ,             ,          ,             ,            ,            ,           ,            ,           ,           ,            ,           ,         })


///////////////////////
//Criação de Gatilhos//
///////////////////////
//SX7
//EWU:
   //o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC" ,"X7_REGRA"           ,"X7_CDOMIN"     ,"X7_TIPO","X7_SEEK","X7_ALIAS" ,"X7_ORDEM" ,"X7_CHAVE"                               ,"X7_CONDIC"  ,"X7_PROPRI"})
    o:TableData("SX7"  ,{"EWU_Y9COD"  ,"001"        ,"SY9->Y9_DESCR"      ,"EWU_DESPOR"   ,"P"      , "S"      , "SY9"     , "1"       , "xfilial('SY9')+M->EWU_Y9COD"           , ""          ,  "S"     })
    o:TableData("SX7"  ,{"EWU_MOEDA"  ,"001"        ,"SYF->YF_DESC_SI"    ,"EWU_DES_SI"   ,"P"      , "S"      , "SYF"     , "1"       , "xFilial('SYF')+M->EWU_MOEDA"           , ""          ,  "S"     })

//EWV
   //o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC" ,"X7_REGRA"           ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"              ,"X7_CONDIC"           ,"X7_PROPRI"})
    o:TableData("SX7"  ,{"EWV_CODCON" ,"001"        ,"SX5->X5_DESCRI"     ,"EWV_CONTAI"   ,"P"      , "S"      , "SX5"     , "1"       , "xfilial('SX5')+'C3'+M->EWV_CODCON"     , ""          ,  "S"     })

//EJ5:
   //o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC" ,"X7_REGRA"           ,"X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"              ,"X7_CONDIC"           ,"X7_PROPRI"})
    o:TableData("SX7"  ,{"EJ5_CODARM" ,"001"        ,"SY5->Y5_NOME"     ,"EJ5_ARMADO"   ,"P"      , "S"      , "SY5"     , "1"       , "xfilial('SY5')+M->EJ5_CODARM"          , ""           ,  "S"     })
    o:TableData("SX7"  ,{"EJ5_CODPOR" ,"001"        ,"SY9->Y9_DESCR"    ,"EJ5_DESPOR"   ,"P"      , "S"      , "SY9"     , "1"       , "xFilial('SY9')+M->EJ5_CODPOR"          , ""           ,  "S"     })
    o:TableData("SX7"  ,{"EJ5_TABPRE" ,"001"        ,"EWU->EWU_MOEDA"   ,"EJ5_MOEDA"    ,"P"      , "S"      , "EWU"     , "1"       , "xFilial('EWU')+M->EJ5_CODARM+M->EJ5_TABPRE" , ""      ,  "S"     })    
    o:TableData("SX7"  ,{"EJ5_MOEDA"  ,"001"        ,"SYF->YF_DESC_SI"  ,"EJ5_DESMOE"   ,"P"      , "S"      , "SYF"     , "1"       , "xFilial('SYF')+M->EJ5_MOEDA"           , ""           ,  "S"     })

//EJ6:
   //o:TableStruct("SX7",{"X7_CAMPO"  ,"X7_SEQUENC" ,"X7_REGRA"           ,"X7_CDOMIN"    ,"X7_TIPO","X7_SEEK" ,"X7_ALIAS" ,"X7_ORDEM" ,"X7_CHAVE"                               ,"X7_CONDIC"    ,"X7_PROPRI"})
    o:TableData("SX7"  ,{"EJ6_CODCON" ,"001"        ,"SX5->X5_DESCRI"     ,"EJ6_DESCON"   ,"P"      , "S"      , "SX5"     , "1"       , "xFilial('SX5')+'C3'+M->EJ6_CODCON"     , ""            ,  "S"     })


///////////////////////////////
//Criação de Consultas Padrão//
///////////////////////////////
//SXB
  //o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO" ,"XB_SEQ" ,"XB_COLUNA" ,"XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                                      ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{ "EWU"     , "1"      ,"01"     ,"DB"        ,"Tab. Tarifa Armador" ,""                    ,""                    ,"EWU"                                                            ,  ""        })
   o:TableData("SXB"  ,{ "EWU"     , "2"      ,"01"     ,"01"        ,"Cod.Tab+Cod.Por+Port",                      ,                      ,""                                                               ,  ""        })
   o:TableData("SXB"  ,{ "EWU"     , "4"      ,"01"     ,"01"        ,"Cod. Tabela Tarifa"  ,                      ,                      ,"EWU->EWU_CODTAB"                                                ,  ""        })
   o:TableData("SXB"  ,{ "EWU"     , "4"      ,"01"     ,"02"        ,"Cod. Armador"        ,                      ,                      ,"EWU->EWU_ARMADO"                                                ,  ""        })
   o:TableData("SXB"  ,{ "EWU"     , "4"      ,"01"     ,"03"        ,"Armador"             ,                      ,                      ,"Posicione('SY5',1,xFilial('SY5')+EWU->EWU_ARMADO,'Y5_NOME')"    ,  ""        })
   o:TableData("SXB"  ,{ "EWU"     , "4"      ,"01"     ,"04"        ,"Cod. Porto"          ,                      ,                      ,"EWU->EWU_Y9COD"                                                 ,  ""        })
   o:TableData("SXB"  ,{ "EWU"     , "4"      ,"01"     ,"05"        ,"Porto"               ,                      ,                      ,"Posicione('SY9',1,xFilial('SY9') + EWU->EWU_Y9COD ,'Y9_DESCR')" ,  ""        })
   o:TableData("SXB"  ,{ "EWU"     , "4"      ,"01"     ,"06"        ,"Dt Validade"         ,                      ,                      ,"EWU->EWU_DTFINV"                                                ,  ""        })
   o:TableData("SXB"  ,{ "EWU"     , "5"      ,"01"     ,""          ,""                    ,""                    ,""                    ,"EWU->EWU_CODTAB"                                                ,  ""        })


/////////////////////////
//Criação de Parametros//
////////////////////////
   //o:TableStruct("SX6",{"X6_FIL"      ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                    ,"X6_DSCSPA" ,"X6_DSCENG" ,"X6_DESC1" ,"X6_DSCSPA1" ,"X6_DSCENG1" ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME" ,"X6_VALID","X6_INIT","X6_DEFPOR","X6_DEFSPA","X6_DEFENG" })
   o:TableData("SX6"  ,{ xFilial("SX6") ,"MV_AVG0202" ,"L"       ,"Habilita a rotina de 'Controle de Demurrage'"  ,""          ,""          ,""         ,""           ,""           ,""          ,""           ,""           ,".T."        ,".T."        ,".T."        ,"S"         ,"N"       ,          ,         ,           ,           ,            })

Return


*---------------------------*
Static Function AtuMenuEEC(o)
*---------------------------*
Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0
Local nInc 
Local cLine      := ""
Local aMenu      := {}
Local nLidos     := 0
Local cRet       := ""
Local aNewMenu      := ""

Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   
   cModulo := "sigaeec" //Exportação

   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"

   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   Do While nLidos < nSize
      
      nLidos += LerLinha(hFile,@cLine,nSize)
    
      //cLine := StrTran(cLine,CHR(9),"")
      
      //cLine := StrTran(cLine,CHR(13),"")

      IF Empty(cLine)
         Loop
      Endif
      
      aAdd(aMenu,Alltrim(cLine)) 
   EndDo
   
   //Fecha arquivo
   FClose(hFile)

   aNewMenu := {}
   AAdd(aNewMenu,TA2+'</Menu>')
   AAdd(aNewMenu,TA2+'<Menu Status="Enable">')
   AAdd(aNewMenu,TA2+'<Title lang="pt">Detention</Title>')
   AAdd(aNewMenu,TA2+'<Title lang="es">Detention</Title>')
   AAdd(aNewMenu,TA2+'<Title lang="en">Detention</Title>')
         AAdd(aNewMenu,TA2+'<MenuItem Status="Enable">')
         AAdd(aNewMenu,TAB + '<Title lang="pt">Controle Detention</Title>')
         AAdd(aNewMenu,TAB + '<Function>EasyDM400</Function>')
         AAdd(aNewMenu,TAB + '<Type>1</Type>')
         AAdd(aNewMenu,TAB + '<Tables>EJ5</Tables>')
         AAdd(aNewMenu,TAB + '<Tables>EJ6</Tables>')
         AAdd(aNewMenu,TAB + '<Access>xxxxxxxxxx</Access>')
         AAdd(aNewMenu,TAB + '<Module>29</Module>')
         AAdd(aNewMenu,TA2+'</MenuItem>')

   AddMenu(@aMenu,"<Function>EasyDM400</Function>","<Function>AVGDE150</Function>",aNewMenu,@cRet,"Manutenção")

   hFile2 := FCreate(cFile,0)
      
   //Renomeia o menu antigo
   FRename(cFile, cModulo + "_OLD.XNU")

   For nInc := 1 to Len(aMenu)
      cBuffer += aMenu[nInc] + ENTER
   Next    

   Fwrite(hFile2,cBuffer,Len(cBuffer))  

   fClose(hFile2)         
End Sequence

If Empty(cRet)
   cRet := "Menu do módulo sigaeec atualizado." + ENTER
EndIf

Return cRet

*=====================================================================*
Static Function AddMenu(aMenu,cFunction,cFuncApos,aNewMenu,cRet,cDescr)
*=====================================================================*
Local nPos, i

Begin Sequence

   If aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFunction)}) == 0
      nPos := aScan(aMenu,{|e| Upper(StrTran(e,CHR(9),"")) == Upper(cFuncApos)})
      If nPos > 0
         While nPos <= Len(aMenu) .And. !("</MENUITEM>" $ Upper(aMenu[nPos]))
            ++nPos
         EndDo
         For i := 1 To Len(aNewMenu)
            aAdd(aMenu, Nil)
            aIns(aMenu, nPos+i)
            aMenu[nPos+i] := aNewMenu[i]
         Next
      Else
         cRet += "Erro na inclusão da opção '"+AllTrim(cDescr)+"': "
         cRet += "A opção '"+cFuncApos+"' não foi encontrada no menu " + ENTER
      EndIf
   EndIf

End Sequence

Return


*=========================================*
Static Function LerLinha(hFile,cVar,nSize)
*=========================================*
local cBuffer := ""
local cAux    := ""

local nBytes   := 1024
local nEndLine := 0
local nPos     := 0
   
While (nEndLine := At(CRLF,cAux)) == 0 .And. (nPos:=fSeek(hFile,0,1))<nSize
    IF nBytes > (nSize-nPos)
       nBytes := (nSize-nPos)
    Endif
    cBuffer := Space(nBytes)
    fRead(hFile,@cBuffer,nBytes)
    cAux += cBuffer
Enddo
   
IF nPos < nSize
   nVolta := (Len(cAux)+1) - nEndLine
   nVolta -= 2
   fSeek(hFile,-nVolta,1)
   cVar := Substr(cAux,1,nEndLine-1)
ELSE
   cVar := cAux
ENDIF
   
Return Len(cVar)+2