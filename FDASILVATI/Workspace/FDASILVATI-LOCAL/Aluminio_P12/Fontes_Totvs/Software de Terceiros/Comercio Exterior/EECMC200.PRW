//LRS - 02/06/2015 - Fonte salvo para atualização de data dentro do TFS
#INCLUDE "EECMC200.ch"
/*    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ EECMC200 ³ Autor ³ Cristiano A. Ferreira ³ Data ³17/06/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Conversao dos dados do EMEX para SIGAEEC                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamado a partir do .MNU                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAEEC                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#include "EEC.CH"

// ***** Idiomas ***** \\
#define INGLES      IncSpace(GetMv("MV_AVG0037",,"INGLES"), 6, .F.)+"-INGLES            "
#define PORTUGUES   IncSpace(GetMv("MV_AVG0035",,"PORT. "), 6, .F.)+"-PORTUGUES         "
#define CASTELHANO  "CAST. -CASTELHANO        "
#define ALEMAO      "ALEMAO-ALEMAO            "
#define ITALIANO    "ITALIA-ITALIANO          "
#define ESPANHOL    "ESP.  -ESPANHOL          "
#define JAPONES     "JAP.  -JAPONES           "
#define RUSSO       "RUSSO -RUSSO             "
#define SUECO       "SUECO -SUECO             "
#define FRANCES     "FRANE -FRANCES           "
// ***** /////// ***** \\

#define TIPO_MENSAGEM STR0001 //"6-GENERICA               "
        
*-----------------------------------------------------------------*
FUNCTION EECMC200()
*-----------------------------------------------------------------*

Local cFileTemp := CriaTrab(,.f.)
Local bItem, bProc, oDlgProc, nProcTot
Local cDirArq

*---------------------------------------------------------------------*
* INICIO - RELACAO DE ARQUIVOS SIGAEEC x EMEX                         *
*---------------------------------------------------------------------*
// Array aRelacao por dimensao:
//   1. Alias do Arquivo do SIGAEEC
//   2. Nome do Arquivo do EMEX
//   3. Array com a Relacao de campos SIGAEEC x EMEX
//   4. Code Block com a chave do alias do SIGAEEC

// Array com a Relacao de campos SIGAEEC x EMEX por dimensao:
//   1. Campo no SIGAEEC (opicional)
//   2. Campo no EMEX, ou code block retornando um valor, ou code block

*---------------------------------------*
*          T  A  B  E  L  A  S          *
*---------------------------------------*
// ***** TEC/NCM ***** \\

Local aTEC := { {"YD_FILIAL" , {|| xFilial("SYD") }},;
                {            , {|| MC200TEC(TECCODI) } },;
                {"YD_TEC"    , {||STRTRAN(TECCODI,".","")}},;
                {"YD_DESC_P" , "TECDESCP" } }

// ***** Mensagens ***** \\
Local aMensagens := { {"EE4_FILIAL" , {|| xFilial("EE4") }},;
                      {"EE4_COD"    , "MENCODI"           },;
                      {"EE4_TIPMEN" , {|| TIPO_MENSAGEM } },;
                      {"EE4_IDIOMA" , {|| PORTUGUES }     },;
                      {             , {|| MSMM(,60,,MC200Obrigat(MENDESC),INCMEMO,,,"EE4","EE4_TEXTO") } } }
// ***** ///////// ***** \\

// ***** Condicao de Pagamento ***** \\
Local aIdiCondPag := { { {|| AllTrim(CPADESCC1)+" "+AllTrim(CPADESCC2) },,CASTELHANO },;
                       { {|| AllTrim(CPADESCI1)+" "+AllTrim(CPADESCI2) },,INGLES } }           

Local aCondPag := { {"Y6_FILIAL"  , {|| xFilial("SY6") } },;
                    {"Y6_COD"     , "CPACODI"            },;
                    {"Y6_TIPO"    , {|| "1" }            },;
                    {"Y6_DIAS_PA" , "CPADIAS"            },;
                    {"Y6_MDPGEXP" , {|| IF(CPAESQMOD = "   ","003",CPAESQMOD) }          },;
                    {"Y6_COM_LC"  , {|| NAO }            },;
                    {             , {|| MC200AddIdioma(aIdiCondPag,CPACODI+STR(CPADIAS,3),MC_TCPG,TM_GER) } },;
                    {             , {|| MSMM(,60,,AllTrim(CPADESC1)+" "+AllTrim(CPADESC2),INCMEMO,,,"SY6","Y6_DESC_P")}} }
// ***** ///////////////////// ***** \\

// ***** Moedas ***** \\
Local aIndMoedas := { {"INDSINGI","INDPLURI",INGLES},;
                      {"INDSINGC","INDPLURC",CASTELHANO} }
                   
Local aMoedas := { {"YF_FILIAL" , {|| xFilial("SYF")} },;
                   {"YF_MOEDA"  , "INDCODI"           },;
                   {"YF_COD_GI" , "INDCODI"           },;
                   {"YF_DESC_SI", "INDSINGP"          },;
                   {"YF_DESC_PL", "INDPLURP"          },;
                   {            , {|| MC200AddIdioma(aIndMoedas,INDCODI,MC_TMOE,TM_GER) } } }
// ***** ////// ***** \\

// ***** Cotacoes Moedas ***** \\
Local aCotacoes  := { {"YE_FILIAL" , {|| xFilial("SYE")} },;
                      {"YE_DATA"   ,"VARDATA"            },;
                      {"YE_MOEDA"  ,"VARINDI"            },;
                      {"YE_VLCON_C","VARVALOR"           } }
// ***** /////////////// ***** \\

// ***** Divisao de Produtos ***** \\
Local aDivProd := { {"EEG_FILIAL" , {|| xFilial("EEG") } },;
                    {"EEG_COD"    , "DIVCODI"            },;
                    {"EEG_IDIOMA" , {|| PORTUGUES }      },;
                    {"EEG_NOME"   , "DIVDESC"            } }
// ***** /////////////////// ***** \\

// ***** Grupos de Produtos ***** \\
Local aGrpProd := { {"EEH_FILIAL" , {|| xFilial("EEH") } },;
                    {"EEH_COD"    , "GRUCODI"            },;
                    {"EEH_IDIOMA" , {|| PORTUGUES }      },;
                    {"EEH_NOME"   , "GRUDESC"            },;
                    {"EEH_COD_RL" , "GRUDIVISAO"         } }
// ***** ////////////////// ***** \\

// ***** Familia Produtos ***** \\
Local aFamProdPort := { {"YC_FILIAL" , {|| xFilial("SYC") } },;
                        {"YC_COD"    , "FAMCODI"            },;
                        {"YC_IDIOMA" , {|| PORTUGUES }      },;
                        {"YC_NOME"   , {|| ALLTRIM(FAMDESC1) + " " + ALLTRIM(FAMDESC2)+ " " + ALLTRIM(FAMDESC3)+ " " + ALLTRIM(FAMDESC4) } },;
                        {"YC_COD_RL" , "FAMGRUPO"           } }
                        
Local aFamProdIngl := { {"YC_FILIAL" , {|| xFilial("SYC") } },;
                        {"YC_COD"    , "FAMCODI"            },;
                        {"YC_IDIOMA" , {|| INGLES }         },;
                        {"YC_NOME"   , {|| ALLTRIM(FAMDESCI1) + " " + ALLTRIM(FAMDESCI2)+ " " + ALLTRIM(FAMDESCI3)+ " " + ALLTRIM(FAMDESCI4) } },;
                        {"YC_COD_RL" , "FAMGRUPO"           } }
                        
Local aFamProdCast := { {"YC_FILIAL" , {|| xFilial("SYC") } },;
                        {"YC_COD"    , "FAMCODI"            },;
                        {"YC_IDIOMA" , {|| CASTELHANO }     },;
                        {"YC_NOME"   , {|| ALLTRIM(FAMDESCC1) + " " + ALLTRIM(FAMDESCC2)+ " " + ALLTRIM(FAMDESCC3)+ " " + ALLTRIM(FAMDESCC4) } },;
                        {"YC_COD_RL" , "FAMGRUPO"           } }
// ***** //////////////// ***** \\

// ***** Embarcacoes ***** \\
Local aEmbarcacoes := { {"EE6_FILIAL" , {|| xFilial("EE6") } },;
                        {"EE6_COD"    , "NAVCODI"            },;
                        {"EE6_NOME"   , {|| AllTrim(NAVDESC1)+" "+AllTrim(NAVDESC2) } } }
// ***** /////////// ***** \\

// ***** Origens/Destinos ***** \\
Local aOrigens := { {"Y9_FILIAL" , {|| xFilial("SY9") } },;
                  {"Y9_COD"    , "PORCODI"            },;
                  {"Y9_DESCR"  , "PORDESC"            },;
                  {"Y9_ESTADO" , "PORESTADO"          },;
                  {"Y9_URF"    , "PORNUM"             },;
                  {"Y9_PAIS"   , {|| MC200BuscaPais(PORPAIS) } } }
// ***** /////////// ***** \\

// ***** Paises ***** \\
Local aPaises  := { {"YA_FILIAL" , {|| xFilial("SYA") } },;
                  {"YA_CODGI"   , "PAISNUM"             },;
                  {"YA_DESCR"   , {|| ALLTRIM(PAISDESC1) +" "+ ALLTRIM(PAISDESC2) } },;
                  {"YA_IDIOMA"  , {|| IF(PAISLING = "C",CASTELHANO,INGLES) } },;
                  {"YA_NOIDIOM" , "PAISCODI"            },;
                  {"YA_NALADI"  , "PAISALADI"           },;
                  {"YA_ALADI"   , {|| IF(PAISALADI $ cSim,SIM,NAO)} },;
                  {"YA_COMUM"   , {|| IF(PAISALADI $ cSim,SIM,NAO)} },;
                  {"YA_MERCOSU" , {|| IF(PAISMERCO $ cSim,SIM,NAO)} },;
                  {"YA_LI"      , {|| NAO }             },;
                  {"YA_SGPC"    , {|| IF(PAISSGP $ cSim,SIM,NAO)} } }
// ***** /////////// ***** \\


// ***** Instr. Negociacao ***** \\
Local aInsNeg  := { {"EEE_FILIAL" , {|| xFilial("EEE") } },;
                  {"EEE_INSCOD" , "INSCOD"   },;
                  {"EEE_DESC"   , "INSDESC"  },;
                  {"EEE_DCRED"  , "INSDESC"  },;
                  {             , {|| MC200InstNeg() } } }
// ***** /////////// ***** \\

*---------------------------------------*
*         C A D A S T R O S             *
*---------------------------------------*
// ***** Cadastro de Clientes/Consig ***** \\
Local blockmarc  := {|| MSMM(,60,,AllTrim(CONMARK1)+CRLF+AllTrim(CONMARK2)+CRLF+AllTrim(CONMARK3)+CRLF+;
                        AllTrim(CONMARK4)+CRLF+AllTrim(CONMARK5)+CRLF+AllTrim(CONMARK6)+CRLF+AllTrim(CONMARK7),1,,,"SA1","A1_CODMARC") }
                           
Local blockobs   := {|| MSMM(,60,,AllTrim(CONOBS1)+CRLF+AllTrim(CONOBS2)+CRLF+AllTrim(CONOBS3),1,,,"SA1","A1_OBS") }

Local aContCli  := { {"CONCONT1", { || ALLTRIM(CONTEL) + " / " + ALLTRIM(CONTEL1) }, "CONFAX" },;
                     {"CONCONT2", { || ALLTRIM(CONTEL) + " / " + ALLTRIM(CONTEL1) }, "CONFAX" } }               

Local aClientes := { {"A1_FILIAL" , {|| xFilial("SA1")} },;
                     {"A1_COD"    , "CONCODI"           },;
                     {"A1_LOJA"   , {|| "." }           },;
                     {"A1_NOME"   , "CONNOME"           },;
                     {"A1_NREDUZ" , "CONCODI"           },;
                     {"A1_TIPO"   , {|| "X" }           },;
                     {"A1_END"    , {|| ALLTRIM(CONEND) } },;
                     {"A1_MUN"    , "CONCIDADE"         },;
                     {"A1_ESTADO" , "CONESTADO"         },;
                     {"A1_PAIS"   , {|| MC200BuscaPais(CONPAIS) } },;
                     {"A1_CXPOSTA", "CONCP"             },;
                     {"A1_CEP"    , "CONCEP"            },;
                     {"A1_TEL"    , { || ALLTRIM(CONTEL) + " / " + ALLTRIM(CONTEL1) }  },;
                     {"A1_FAX"    , "CONFAX"            },;
                     {"A1_TELEX"  , "CONTLX"            },;
                     {"A1_BCO1"   , "CONBANCO"          },;
                     {"A1_CODAGE" , "CONAGENTE"         },;
                     {"A1_COMAGE" ,{|| IF(!Empty(CONAGENTE),CONCOMISS,0)} },;
                     {"A1_TIPCLI" , {|| "4" }           },;
                     {            , blockmarc           },;
                     {            , blockobs            },;
                     {            , {|| MC200AddContato(aContCli,CONCODI,CD_SA1) } } }
// ***** /////////////////////////// ***** \\

// ***** Cadastro de Empresas ***** \\
Local blockdesp := {|| MSMM(,60,,AllTrim(DESOBS1)+CRLF+AllTrim(DESOBS2)+CRLF+AllTrim(DESOBS3),1,,,"SY5","Y5_OBS") }
Local aContDesp := { {"DESCONT1",{|| ALLTRIM(DESTEL1) + " / " + ALLTRIM(DESTEL2) },"DESFAX"},;
                     {"DESCONT2",{|| ALLTRIM(DESTEL1) + " / " + ALLTRIM(DESTEL2) },"DESFAX"} }

Local aEmpDesp := { {"Y5_FILIAL" , {|| xFilial("SY5")}},;
                    {"Y5_COD"    , "DESCODI"          },;
                    {"Y5_NOME"   , "DESNOME"          },;
                    {"Y5_END"    , "DESEND"           },;
                    {"Y5_CIDADE" , "DESCIDADE"        },;
                    {"Y5_EST"    , "DESESTADO"        },;
                    {"Y5_PAIS"   , {|| MC200BuscaPais(DESPAIS)}},;
                    {"Y5_CX_POST", "DESCP"            },;
                    {"Y5_CEP"    , {|| StrTran(DESCEP,"-","")}},;
                    {"Y5_FONE"   , {|| ALLTRIM(DESTEL1) + " / " + ALLTRIM(DESTEL2) }  },;
                    {"Y5_FAX"    , "DESFAX"           },;
                    {"Y5_NRCPFCG", {|| StrTran(StrTran(DESCGC,"-",""),".","")} },;
                    {"Y5_INSCR"  , {|| StrTran(StrTran(DESINSCR,"-",""),".","")} },;
                    {"Y5_TIPOAGE", {|| STR0002 } },; //"6-DESPACHANTE"
                    {            , blockdesp          },;
                    {            , {|| MC200AddContato(aContDesp,DESCODI,CD_SY5)}}}

Local blockagenc:= {|| MSMM(,60,,AllTrim(AGEOBS1)+CRLF+AllTrim(AGEOBS2)+CRLF+AllTrim(AGEOBS3),1,,,"SY5","Y5_OBS") }
Local aContAgenc := { {"AGECONT1",{|| ALLTRIM(AGETEL1) + " / " + ALLTRIM(AGETEL2) },"AGEFAX"},;
                      {"AGECONT2",{|| ALLTRIM(AGETEL1) + " / " + ALLTRIM(AGETEL2) },"AGEFAX"} }

Local aEmpAgenc:= { {"Y5_FILIAL" , {|| xFilial("SY5")}},;
                    {"Y5_COD"    , "AGECODI"          },;
                    {"Y5_NOME"   , "AGENOME"          },;
                    {"Y5_END"    , "AGEEND"           },;
                    {"Y5_CIDADE" , "AGECIDADE"        },;
                    {"Y5_EST"    , "AGEESTADO"        },;
                    {"Y5_PAIS"   , {|| MC200BuscaPais(AGEPAIS)}},;
                    {"Y5_CX_POST", "AGECP"            },;
                    {"Y5_CEP"    , {|| StrTran(AGECEP,"-","")}},;
                    {"Y5_FONE"   , {|| ALLTRIM(AGETEL1) + " / " + ALLTRIM(AGETEL2) }  },;
                    {"Y5_FAX"    , "AGEFAX"           },;
                    {"Y5_NRCPFCG", {|| StrTran(StrTran(AGECGC,"-",""),".","")} },;
                    {"Y5_INSCR"  , {|| StrTran(StrTran(AGEINSCR,"-",""),".","")} },;
                    {"Y5_TIPOAGE", {|| STR0003 } },; //"1-AGENTE EMBARCADOR"
                    {            , blockagenc         },;
                    {            , {|| MC200AddContato(aContAgenc,AGECODI,CD_SY5)}}}

Local aContArmad := { {"ARMCONT1",{|| ALLTRIM(ARMTEL1) + " / " + ALLTRIM(ARMTEL2) },"ARMFAX"},;
                      {"ARMCONT2",{|| ALLTRIM(ARMTEL1) + " / " + ALLTRIM(ARMTEL2) },"ARMFAX"} }

Local aEmpArmad:= { {"Y5_FILIAL" , {|| xFilial("SY5")}},;
                    {"Y5_COD"    , "ARMCODI"          },;
                    {"Y5_NOME"   , "ARMNOME"          },;
                    {"Y5_END"    , "ARMEND"           },;
                    {"Y5_CIDADE" , "ARMCIDADE"        },;
                    {"Y5_EST"    , "ARMESTADO"        },;
                    {"Y5_PAIS"   , {|| MC200BuscaPais(ARMPAIS)}},;
                    {"Y5_CX_POST", "ARMCP"            },;
                    {"Y5_CEP"    , {|| StrTran(ARMCEP,"-","")}},;
                    {"Y5_FONE"   , {|| ALLTRIM(ARMTEL1) + " / " + ALLTRIM(ARMTEL2) }  },;
                    {"Y5_FAX"    , "ARMFAX"           },;
                    {"Y5_NRCPFCG", {|| StrTran(StrTran(ARMCGC,"-",""),".","")} },;
                    {"Y5_INSCR"  , {|| StrTran(StrTran(ARMINSCR,"-",""),".","")} },;
                    {"Y5_TIPOAGE", {|| STR0004 } },; //"4-ARMADOR"
                    {            , {|| MC200AddContato(aContArmad,ARMCODI,CD_SY5)}}}
                    
Local aContTrans := { {"TRACONT1",{|| ALLTRIM(TRATEL1) + " / " + ALLTRIM(TRATEL2) },"TRAFAX"},;
                      {"TRACONT2",{|| ALLTRIM(TRATEL1) + " / " + ALLTRIM(TRATEL2) },"TRAFAX"} }

Local aEmpTrans:= { {"Y5_FILIAL" , {|| xFilial("SY5")}},;
                    {"Y5_COD"    , "TRACODI"          },;
                    {"Y5_NOME"   , "TRANOME"          },;
                    {"Y5_END"    , "TRAEND"           },;
                    {"Y5_CIDADE" , "TRACIDADE"        },;
                    {"Y5_EST"    , "TRAESTADO"        },;
                    {"Y5_PAIS"   , {|| MC200BuscaPais(TRAPAIS)}},;
                    {"Y5_CX_POST", "TRACP"            },;
                    {"Y5_CEP"    , {|| StrTran(TRACEP,"-","")}},;
                    {"Y5_FONE"   , {|| ALLTRIM(TRATEL1) + " / " + ALLTRIM(TRATEL2) }  },;
                    {"Y5_FAX"    , "TRAFAX"           },;
                    {"Y5_NRCPFCG", {|| StrTran(StrTran(TRACGC,"-",""),".","")} },;
                    {"Y5_INSCR"  , {|| StrTran(StrTran(TRAINSCR,"-",""),".","")} },;
                    {"Y5_TIPOAGE", {|| STR0005 } },; //"B-TRANSPORTADORA"
                    {            , {|| MC200AddContato(aContTrans,TRACODI,CD_SY5)}}}
                    
Local aContRepre := { {"REPCONT1",{|| ALLTRIM(REPTEL1) + " / " + ALLTRIM(REPTEL2) },"REPFAX"},;
                      {"REPCONT2",{|| ALLTRIM(REPTEL1) + " / " + ALLTRIM(REPTEL2) },"REPFAX"} }

Local aEmpRepre:= { {"Y5_FILIAL" , {|| xFilial("SY5")}},;
                    {"Y5_COD"    , "REPCODI"          },;
                    {"Y5_NOME"   , "REPNOME"          },;
                    {"Y5_END"    , "REPEND"           },;
                    {"Y5_CIDADE" , "REPCIDADE"        },;
                    {"Y5_EST"    , "REPESTADO"        },;
                    {"Y5_PAIS"   , {|| MC200BuscaPais(REPPAIS)}},;
                    {"Y5_CX_POST", "REPCP"            },;
                    {"Y5_CEP"    , {|| StrTran(REPCEP,"-","")}},;
                    {"Y5_FONE"   , {|| ALLTRIM(REPTEL1) + " / " + ALLTRIM(REPTEL2) }  },;
                    {"Y5_FAX"    , "REPFAX"           },;
                    {"Y5_BANCO"    , "REPBANCO"       },;
                    {"Y5_CONTA"    , "REPCC"          },;
                    {"Y5_TIPOAGE", {|| STR0006 } },; //"3-AGENTE (RECEBEDOR COMISSAO)"
                    {            , {|| MC200AddContato(aContRepre,REPCODI,CD_SY5)}}}
// ***** //////////////////// ***** \\

// ***** Cadastro de Bancos ***** \\
Local aContBan := { {"BANCONT1",{|| ALLTRIM(BANTEL1) + " / " + ALLTRIM(BANTEL2) }, "BANFAX"},;
                    {"BANCONT2",{|| ALLTRIM(BANTEL1) + " / " + ALLTRIM(BANTEL2) }, "BANFAX"} }

Local aBancos := { {"A6_FILIAL" , {|| xFilial("SA6")} },;
                   {"A6_COD"    , "BANCODI"           },;
                   {"A6_AGENCIA",                     },;
                   {"A6_NUMCON" ,                     },;
                   {"A6_NOME"   , "BANNOME"           },;
                   {"A6_NREDUZ" , "BANCODI"           },;
                   {"A6_END"    , {|| ALLTRIM(BANEND) } },;
                   {"A6_BAIRRO" ,                     },;
                   {"A6_MUN"    , "BANCIDADE"         },;
                   {"A6_CEP"    , {|| StrTran(BANCEP,"-","")}},;
                   {"A6_UNIDFED", "BANESTADO"         },;
                   {"A6_EST"    ,                     },;
                   {"A6_TEL"    , {|| ALLTRIM(BANTEL1) + " / " + ALLTRIM(BANTEL2) }  },;
                   {"A6_FAX"    , "BANFAX"            },;
                   {"A6_TELEX"  , "BANTELEX"          },;
                   {"A6_COD_P"  , {|| MC200BuscaPais(BANPAIS) }  },;
                   {            , {|| MC200AddContato(aContBan,BANCODI,CD_SA6) } }  }
// ***** ////////////////// ***** \\

// ***** Cadastro de Forn./Export./Fabric. ***** \\
Local aContExp := { {"EXPCONT1",{|| ALLTRIM(EXPTEL1) + " / " + ALLTRIM(EXPTEL2) }, "EXPFAX"},;
                    {"EXPCONT2",{|| ALLTRIM(EXPTEL1) + " / " + ALLTRIM(EXPTEL2) }, "EXPFAX"} }

Local aExport := { {"A2_FILIAL" , {|| xFilial("SA2") } },;
                   {"A2_COD"    , "EXPCODI"            },;
                   {"A2_LOJA"   , {|| "." }            },;
                   {"A2_NOME"   , "EXPNOME"            },;
                   {"A2_NREDUZ" , "EXPNOME"            },;
                   {"A2_END"    , {|| ALLTRIM(EXPEND)  } },;
                   {"A2_MUN"    , "EXPCIDADE"          },;
                   {"A2_EST" , "EXPESTADO"          },;
                   {"A2_CEP"    , {|| StrTran(EXPCEP,"-","")} },;
                   {"A2_CX_POST", "EXPCP"              },;
                   {"A2_PAIS"   , {|| MC200BuscaPais(EXPPAIS) } },;
                   {"A2_FAX"    , "EXPFAX"             },;
                   {"A2_TEL"    , {|| ALLTRIM(EXPTEL1) + " / " + ALLTRIM(EXPTEL2) }  },;
                   {"A2_TELEX"  , "EXPTELEX"           },;
                   {"A2_CGC"    , {|| StrTran(StrTran(StrTran(EXPCGC,".",""),"/",""),"-","")}},;
                   {"A2_INSCR"  , "EXPINSCR"           },;
                   {"A2_ID_FBFN", {|| If(!SX5->(DBSEEK(xFilial("SX5")+"48"+"3")),"3",X5DESCRI()) }  },;
                   {"A2_STATUS" , {|| "1" }            },;
                   {            , {|| MC200AddContato(aContExp,EXPCODI,CD_SA2) }} }
//                 {"A2_ID_FBFN", {|| "3-Todos" }      },;
// ***** ///////////////////////////////// ***** \\


// ***** Cadastro de Forn./Export./Fabric. ***** \\
Local aContFab := { {"FABCONT1",{|| ALLTRIM(FABTEL1) + " / " + ALLTRIM(FABTEL2) }, "FABFAX"},;
                    {"FABCONT2",{|| ALLTRIM(FABTEL1) + " / " + ALLTRIM(FABTEL2) }, "FABFAX"} }

Local aFabric := { {"A2_FILIAL" , {|| xFilial("SA2") } },;
                   {"A2_COD"    , "FABCODI"            },;
                   {"A2_LOJA"   , {|| "." }            },;
                   {"A2_NOME"   , "FABNOME"            },;
                   {"A2_NREDUZ" , "FABNOME"            },;
                   {"A2_END"    , {|| ALLTRIM(FABEND) +" "+ ALLTRIM(FABEND2) } },;
                   {"A2_MUN"    , "FABCIDADE"          },;
                   {"A2_EST" , "FABESTADO"          },;
                   {"A2_CEP"    , {|| StrTran(FABCEP,"-","")} },;
                   {"A2_CX_POST", "FABCP"              },;
                   {"A2_PAIS"   , {|| MC200BuscaPais(FABPAIS) } },;
                   {"A2_FAX"    , "FABFAX"             },;
                   {"A2_TEL"    , {|| ALLTRIM(FABTEL1) + " / " + ALLTRIM(FABTEL2) }  },;
                   {"A2_TELEX"  , "FABTELEX"           },;
                   {"A2_CGC"    , {|| StrTran(StrTran(StrTran(FABCGC,".",""),"/",""),"-","")}},;
                   {"A2_INSCR"  , "FABINSCR"           },;
                   {"A2_ID_FBFN", {|| If(!SX5->(DBSEEK(xFilial("SX5")+"48"+"1")),"1",X5DESCRI()) }      },;
                   {"A2_STATUS" , {|| "1" }            },;
                   {            , {|| MC200AddContato(aContFab,FABCODI,CD_SA2) }} }
//                 {"A2_ID_FBFN", {|| "1-Fabr" }      },;
// ***** ///////////////////////////////// ***** \\

// ***** Cadastro de Embalagens ***** \\
Local aIdEmbal := { {"EMBDESCI1","",INGLES},;
                    {"EMBDESCC1","",CASTELHANO} }

Local aEmbalag := { {"EE5_FILIAL" , {|| xFilial("EE5") } },;
                    {"EE5_CODEMB" , "EMBCODI"            },;
                    {"EE5_DESC"   , "EMBDESC1"           },;
                    {"EE5_DIMENS" , "EMBDIM"             },;
                    {"EE5_PESO"   , "EMBPESO"            },;
                    {"EE5_HALT"   , {|| Val(StrTran(Substr(EMBDIM,1,AT("X",EMBDIM)-1),",",".")) } },;
                    {"EE5_LLARG"  , {|a,b| a:=At("X",EMBDIM),;
                                           b:=Rat("X",EMBDIM),; 
                                           Val(StrTran(Substr(EMBDIM,a+1,b-a),",",".")) } },;
                    {"EE5_CCOM"   , {|| Val(StrTran(Substr(EMBDIM,Rat("X",EMBDIM)+1),",",".")) } },;
                    {             , {|| MC200AddIdioma(aIdEmbal,EMBCODI,MC_TEMB,TM_GER) } } }
                    
// Este array serve para executar uma rotina apos ter executado
// a conversao das embalagens
Local aEmb2    := { { , {|| MC200GrvEmb(), Origem->(dbGoBottom()) } } }
// ***** ////////////////////// ***** \\

// ***** Cadastro de Produtos ***** \\
Local aIdProd := { { {|| ALLTRIM(PRODESCI1) +" "+ ALLTRIM(PRODESCI2) +" "+ ALLTRIM(PRODESCI3) }, "", INGLES},;
                   { {|| ALLTRIM(PRODESCC1) +" "+ ALLTRIM(PRODESCC2) +" "+ ALLTRIM(PRODESCC3) }, "", CASTELHANO} ,;
                   { {|| ALLTRIM(PRODESC1)  +" "+ ALLTRIM(PRODESC2)  +" "+ ALLTRIM(PRODESC3)  }, "", PORTUGUES} }

Local aProdut := { {"B1_FILIAL" , {|| xFilial("SB1") } },;
                   {"B1_COD"    , "PROCODI"            },;
                   {"B1_DESC"   , {|| ALLTRIM(PRODESC1) +" "+ ALLTRIM(PRODESC2) +" "+ ALLTRIM(PRODESC3) } },;
                   {"B1_LOCPAD" , {|| "." }            },;
                   {"B1_FPCOD"  , "PROFAMILIA"         },;
                   {"B1_CODEMB" , "PROEMB"             },;
                   {"B1_NALNCCA", "PRONALADI"          },;
                   {"B1_POSIPI" , {|| StrTran(PROMERSUL,".","") } },;
                   {"B1_NALSH"  , "PROMERSH"           },;
                   {"B1_PESO"   , {|| 0 }              },;
                   {"B1_UM"     , "PROUNI"             },;
                   {"B1_QE"     , {|| 0 }              },;
                   {"B1_ORIGEM" , {|| MC200PROCRIT(PROCRIT)} },;
                   {            , {|| MC200AddIdioma(aIdProd,PROCODI,MC_CPRO,TM_GER) } } }
// ***** //////////////////// ***** \\

// ***** Produtos x Fornecedor ***** \\
// Alterado por Heder M Oliveira - 1/21/2000
Local aProdForn := { {"A5_FILIAL" , {|| xFilial("SA5") } },;
                     {"A5_FORNECE", "PROFORNEC"          },;
                     {"A5_PRODUTO", "PROCODI"            },;
                     {"A5_LOJA"   , {|| "." }            },;
                     {"A5_FALOJA" , {|| "." }            },;
                     {"A5_CODPRF" , "PROREFFOR"          },;
                     {"A5_MOE_US" , "PROMOEDA"           },;
                     {"A5_VLCOTUS", "PROFOBUNCO"         },;
                     {"A5_UNID"   , "PROUNI"             },;
                     {"A5_FABR"   , "PROFORNEC"          } }
// ***** ///////////////////// ***** \\

*---------------------------------------*
*    T  A  B  E  L  A  S  - SISCOMEX    *
*---------------------------------------*
// ***** Unidades de Medidas ***** \\
Local aUnidMedid := { {"AH_FILIAL" , {|| xFilial("SAH")} },;
                      {"AH_UNIMED" , "UNISIGLA"          },;
                      {"AH_DESCPO" , "UNIDESC"           },;
                      {"AH_COD_SIS", "UNICODI"           } }
// ***** /////////////////// ***** \\

// ***** Incoterms ***** \\
Local aIncoterms := { {"YJ_FILIAL" , {|| xFilial("SYJ")} },;
                      {"YJ_COD"    ,"INCCOD"             },;
                      {"YJ_DESCR"  ,"INCDESC"            },;
                      {"YJ_CLFRETE", {|| NAO }           },;
                      {"YJ_CLSEGUR", {|| NAO }           } }
// ***** ///////// ***** \\

// ***** Enquadramento ***** \\
Local aEnquadra := { {"EED_FILIAL", {|| xFilial("EED")} },;
                     {"EED_ENQCOD", "ENQCOD"            },;
                     {"EED_DESC"  , "ENQDESC1"          }  }
// ***** ///////////// ***** \\

// ***** Modalidade de Pagto ***** \\
Local aModPagtos := { {"EEF_FILIAL", {|| xFilial("EEF")} },;
                      {"EEF_COD"   , "MODCOD"            },;
                      {"EEF_DESC"  , "MODDESC"           } }
// ***** /////////////////// ***** \\

// ***** Naladi NCCA ***** \\
Local aNaladNCCA := { {"J2_FILIAL" , {|| xFilial("SJ2")} },;
                      {"J2_CODIGO" ,"NALCODI"            },;
                      {"J2_DESC"   ,"NALDESC"            } }

// ***** NAladi ***** \\
Local aNaladi := { {"J1_FILIAL" , {|| xFilial("SJ1")} },;
                      {"J1_CODIGO" ,"SHNCODI"            },;
                      {"J1_DESC"   ,{||MC200NALSH(SHNNAL)}            } }
// ***** /////////// ***** \\
                    
Local aRelacao := { {"SYA","PAIS"    , aPaises   , {|| AVKey(Origem->PAISCODI,"YA_CODGI") } },;
                    {"SA6","BANCOS"  , aBancos   , {|| AVKey(Origem->BANCODI,"A6_COD") } },;
                    {"SA1","CONSIG"  , aClientes , {|| AVKey(Origem->CONCODI,"A1_COD") } },;
                    {"EEF","MODTRAN" , aModPagtos, {|| AVKey(Origem->MODCOD,"EEF_COD") } },;
                    {"EED","ENQUADRA", aEnquadra , {|| AVKey(Origem->ENQCOD,"EED_ENQCOD")} },;
                    {"EEE","INSTNEG" , aInsNeg   , {|| AVKey(Origem->INSCOD,"EEE_INSCOD")} },;
                    {"SYF","INDICES" , aMoedas   , {|| AVKey(Origem->INDCODI,"YF_MOEDA")}},;
                    {"SYJ","INCOTERM", aIncoterms, {|| AVKey(Origem->INCCOD,"YJ_COD") }  },;
                    {"SYE","VARINDI" , aCotacoes , {|| Origem->(Dtos(VARDATA)+AVKey(VARINDI,"YE_MOEDA")) } },;
                    {"SYD","CADTEC"  , aTEC      , {|| AVKey(Origem->TECCODI,"YD_TEC")}},;
                    {"SJ2","NALADI"  , aNaladNCCA, {|| AVKey(Origem->NALCODI,"J2_CODIGO") } },;
                    {"SJ1","SHNALA"  , aNaladI   , {|| AVKey(Origem->SHNCODI,"J1_CODIGO") } },;
                    ;
                    {"EE5","EMBALAG" , aEmbalag  , {|| AVKey(Origem->EMBCODI,"EE5_CODEMB")}, IsVazio("EE5") },;
                    {"EE5","EMBALAG" , aEmb2     , {|| AVKey(" __xx","EE5_CODEMB")}, IsVazio("EE5") },;
                    ; 
                    {"SAH","UNIDMED" , aUnidMedid, {|| AVKey(Origem->UNISIGLA,"AH_UNIMED")}},;
                    {"SB1","PRODUTOS", aProdut   , {|| AVKey(Origem->PROCODI,"B1_COD")} },;
                    {"EE4","MENSAGEM", aMensagens, {|| AVKey(Origem->MENCODI,"EE4_COD")+TIPO_MENSAGEM+PORTUGUES}},;
                    {"EEG","DIVISAO" , aDivProd  , {|| PORTUGUES+AVKey(Origem->DIVCODI,"EEG_COD")} },;
                    {"EEH","GRUPO"   , aGrpProd  , {|| PORTUGUES+AVKey(Origem->GRUCODI,"EEH_COD")} },;
                    ;
                    {"SYC","FAMILIA" , aFamProdPort, {|| PORTUGUES+AVKey(Origem->FAMCODI,"YC_COD")}, IsVazio("SYC") },;
                    {"SYC","FAMILIA" , aFamProdIngl, {|| INGLES+AVKey(Origem->FAMCODI,"YC_COD")}, IsVazio("SYC") },;
                    {"SYC","FAMILIA" , aFamProdCast, {|| CASTELHANO+AVKey(Origem->FAMCODI,"YC_COD")}, IsVazio("SYC") },;
                    ;
                    {"SY6","CONDPAG" , aCondPag    , {|| AVKey(Origem->CPACODI,"Y6_COD") } },;
                    {"SA2","EXPORT"  , aExport     , {|| AVKey(Origem->EXPCODI,"A2_COD") }, IsVazio("SYC") },;
                    {"SA2","FABRIC"  , aFabric     , {|| AVKey(Origem->FABCODI,"A2_COD") }, IsVazio("SYC") },;
                    {"SA5","PRODUTOS", aProdForn   , {|| AVKey(Origem->PROFORNEC,"A5_FORNEC")+AVKey(".","A5_LOJA")+AVKey(Origem->PROCODI,"A5_PRODUTO") } },;
                    {"EE6","NAVIO"   , aEmbarcacoes, {|| AVKey(Origem->NAVCODI,"EE6_COD") } },;
                    {"SY9","PORTOS"   , aOrigens, {|| AVKey(Origem->PORCODI,"Y9_COD") } },;
                    ;
                    {"SY5","TRANSPO" , aEmpTrans   , {|| AVKey(Origem->TRACODI,"Y5_COD")}, IsVazio("SYC") },;
                    {"SY5","DESPACH" , aEmpDesp    , {|| AVKey(Origem->DESCODI,"Y5_COD")}, IsVazio("SYC") },;
                    {"SY5","AGENCIAS", aEmpAgenc   , {|| AVKey(Origem->AGECODI,"Y5_COD")}, IsVazio("SYC") },;
                    {"SY5","ARMADOR" , aEmpArmad   , {|| AVKey(Origem->ARMCODI,"Y5_COD")}, IsVazio("SYC") },;
                    {"SY5","REPRES"  , aEmpRepre   , {|| AVKey(Origem->REPCODI,"Y5_COD")}, IsVazio("SYC") } }

EE2->(dbSetOrder(2))

*---------------------------------------------------------------------*
* FIM - RELACAO DE ARQUIVOS SIGAEEC x EMEX                            *
*---------------------------------------------------------------------*

Private cDir := Space(50), lPaises
Private cDir1:= cDir

While .T.
   IF ! MC200Get()
      Exit
   Endif
   
   IF ! File((cDirArq:=cDir)+"PAISES" + GetDBExtension())
      IF Empty(cDir1) .Or. ! File((cDirArq:=cDir1)+"PAISES" + GetDBExtension())
         cDirArq := MC200GetFile("PAISES","SYA")
         IF Empty(cDirArq)
            Loop
         Endif
      Endif
   Endif
   
   dbUseArea(.T.,,cDirArq+"PAISES","Paises",.F.,.F.)
   
   IF !Used()
      HELP(" ",1,"AVG0005038") //MsgStop("Erro na abertura do arquivo de Países.","Atenção")
      Exit
   Endif
   
   lPaises := .F.
   IndRegua("Paises",cFileTemp+OrdBagExt(),"PAISCODI")
   
   Paises->(dbGoTop())
   IF Paises->(!Eof() .And. !Bof())
      lPaises := .T.
      Paises->(dbEval({||lPaises := !Empty(PAISNUM)}, {|| lPaises } ) )
   Endif
   
   IF ! lPaises
      cMessag := STR0007+CRLF //"Existem registros na tabela de pais, em que o campo do "
      cMessag := cMessag+STR0008+CRLF //"código do país no SISCOMEX, não está preenchido."
      cMessag := cMessag+CRLF+STR0009+CRLF //"O processo de migração perderá as referencias à países,"
      cMessag := cMessag+STR0010+CRLF //"será necessário restabelecer à relação."
      cMessag += CRLF
      cMessag := cMessag+STR0011 //"Continua com o processo de migração ?"
      cTitulo := STR0012 //"Migração de Dados"
      
      IF ! MsgYesNo(cMessag,cTitulo)
         Paises->(dbCloseArea())
         FErase(cFileTemp+OrdBagExt())
         Exit
      Endif      
   Endif
      
   bItem := {|arg,n,x| SX2->(dbSeek(arg[1])),;
                       x:=Capital(SX2->X2_NOME),;
                       MC200Converte(arg[1],arg[2],arg[3],arg[4],{oDlgProc,x,n,nProcTot},if(len(arg)>=5,arg[5],)) }
                       
   bProc := {|| oDlgProc:=GetWndDefault(), nProcTot:=Len(aRelacao),;
                aEval(aRelacao,bItem) }

   Processa( bProc, AnsiToOem(STR0013)) //"Atualizando informações. Aguarde ..."
   
   Paises->(dbCloseArea())
   FErase(cFileTemp+OrdBagExt())
   
   HELP(" ",1,"AVG0005040") //MsgInfo("Migração concluida !","Informação")

   Exit
Enddo

dbSelectArea("SX3")

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Converte  ³ Autor ³Cristiano A. Ferreira ³ Data ³17/06/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte dados do EMEX para o SIGAEEC                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Converte( cEEC, cOrig, bGrv, bKey )                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cEEC  := Alias do SIGAEEC                                  ³±±
±±³          ³ cOrig := Origem dos Dados                                  ³±±
±±³          ³ aCpo  := Code Block para gravacao dos registros            ³±±
±±³          ³ bKey  := expressao da chave                                ³±±
±±³          ³ aProcessa[1] := MSDialog do Processa                       ³±±
±±³          ³ aProcessa[2] := Descricao do Processamento                 ³±±
±±³          ³ aProcessa[3] := Item a ser processando                     ³±±
±±³          ³ aProcessa[4] := Total de itens a serem processados         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CONUNIO                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION MC200Converte( cEEC, cOrig, aCpos, bKey, aProcessa, lVazio )

// ***** Integridade dos dados ***** \\
Local aConverte := { Select() }, nOpcao, i
Local nField_Origem, nField_Destino
Local cFileTrab
// ***** ///////////////////// ***** \\

Private aDadosNCM[2][2] // Capitulo + Paragrafo da NCM

Private cDirArq

aProcessa[1]:SetText(STR0014+AllTrim(Str(200*aProcessa[3]/aProcessa[4],3,0))+STR0015) //"Migração em andamento - "###"% concluído."

Private lReplace

While .T.
   IF ! File((cDirArq:=cDir)+cOrig+GetDBExtension())
      IF Empty(cDir1) .Or. ! File((cDirArq:=cDir1)+cOrig+GetDBExtension())
         cDirArq := MC200GetFile(cOrig,cEEC)
         cOrig   := ""
         IF Empty(cDirArq)
            Exit
         Endif
      Endif
   Endif

   dbUseArea(.T.,,cDirArq+cOrig+GetDBExtension(),"Origem",.F.,.F.)

   IF !Used()
      MsgStop(STR0016+cDirArq+cOrig+GetDBExtension(),STR0017) //"Erro na abertura do arquivo "###"Atenção"
      Exit
   Endif
   
   IF cOrig == "CADTEC"
      cFileTrab := CriaTrab(,.f.)+OrdBagExt()
      IndRegua(STR0018,cFileTrab,"TECCODI") //"Origem"
   ELSEIF cORIG == "SHNALA"
      dbUseArea(.T.,,cDirArq+"NALADI" + GetDBExtension(),"ORNALADI",.F.,.F.)
      IF !Used()
         MsgStop(STR0016+cDirArq+STR0019 + GetDBExtension(),STR0017) //"Erro na abertura do arquivo "###"NALADI"###"Atenção"
         Exit
      Endif
      cFileTrab := CriaTrab(,.f.)+OrdBagExt()
      IndRegua(STR0020,cFileTrab,"NALCODI") //"ORNALADI"
   Endif

   lReplace := .F.
   
   dbSelectArea(cEEC)
   dbSetOrder(1)
                          
   IF lVazio == NIL .Or. ! lVazio
      IF dbSeek(xFilial(cEEC))
         SX2->(dbSeek(cEEC))
         nOpcao := Alert(Capital(AllTrim(SX2->X2_NOME))+AnsiToOem(STR0021),; //" já contém dados."
                      {STR0022,STR0023, STR0024 },; //"&Adicionar Dados"###"&Regravar Dados"###"&Proximo Arquivo"
                       AnsiToOem(STR0017)) //"Atenção"
                       
         IF nOpcao == 1
            lReplace := .F.
         Elseif nOpcao == 2
            lReplace := .T.
         Else
            Origem->(dbCloseArea())
            Exit
         Endif
      Endif
   Endif
   
   ProcRegua(Origem->(LastRec()))
    
   Origem->(dbGoTop())
   
   While ! Origem->(Eof())
      IncProc(aProcessa[2]+STR0025+AllTrim(Str(Origem->(Recno())))+STR0026+AllTrim(Str(Origem->(LastRec())))) //" - Registro "###" de "

      IF (cEEC)->(dbSeek(xFilial()+Eval(bKey)))
         IF ! lReplace
            Origem->(dbSkip())
            Loop
         Endif
         
         RecLock(cEEC,.F.)
      Else
         RecLock(cEEC,.T.) // Append
      Endif
      
      For i := 1 To Len(aCpos)
         
         IF aCpos[i][2] == Nil
            IF MC200IsObrig(aCpos[i][1])
               nField_Destino := FieldPos(aCpos[i][1])
         
               IF nField_Destino <= 0
                  SX2->(dbSeek(cEEC))
                  MsgStop(STR0027+aCpos[i][1]+STR0028+Capital(SX2->X2_NOME),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
                  Loop
               Endif
            
               FieldPut(nField_Destino,".")
            Endif
         
            Loop
         Endif
                          
         IF ValType(aCpos[i][2]) == "B"
            IF aCpos[i][1] == Nil
               Origem->(Eval(aCpos[i][2]))
               Loop
            Endif
            
            xValue := Origem->(Eval(aCpos[i][2]))
         Else
            nField_Origem := Origem->(FieldPos(aCpos[i][2]))
            
            IF nField_Origem <= 0
               MsgStop(STR0027+aCpos[i][2]+STR0028+cDirArq+cOrig+GetDBExtension(),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
               Loop
            Endif
            xValue := Origem->(FieldGet(nField_Origem))
         Endif
         
         nField_Destino := FieldPos(aCpos[i][1])
         
         IF nField_Destino <= 0
            SX2->(dbSeek(cEEC))
            MsgStop(STR0027+aCpos[i][1]+STR0028+Capital(SX2->X2_NOME),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
            Loop
         Endif
         
         IF Empty(xValue)
            IF MC200IsObrig(aCpos[i][1])
               xValue := "."
            Endif
         Endif

         xValue := IF(ValType(xValue) == "C", OemToAnsi(xValue), xValue)
            
         FieldPut(nField_Destino,xValue)
      Next
      
      MSUnlock()
      
      Origem->(dbSkip())
   Enddo

   Origem->(dbCloseArea())
   
   IF !Empty(cFileTrab)
      fErase(cFileTrab)
   Endif
              
   Exit
Enddo

Select(aConverte[1])
      
Return NIL

*----------------------------------------------------------*
FUNCTION MC200AddContato(aCntt, cCodCntt, cTipCntt)
*----------------------------------------------------------*
Local i, nField
Local cCompl := Space(2)

IF cTipCntt == CD_SA1 .Or. cTipCntt == CD_SA2
   cCompl := ". "
Endif

IF EE3->(dbSeek( xFilial()+cTipCntt+AVKey(cCodCntt,"EE3_CONTAT")+cLoja))
   While EE3->(!Eof()) .And. EE3->EE3_FILIAL == xFilial("EE3") .And.;
         EE3->EE3_CODCAD == cTipCntt .And. ;
         EE3->EE3_CONTAT == AVKey(cCodCntt,"EE3_CONTAT") .AND. EE3->EE3_COMPL==cCompl
      
      EE3->(RecLock("EE3",.F.))
      EE3->(dbDelete())
      EE3->(MSUnlock())
      EE3->(dbSkip())
   Enddo
Endif

For i:=1 To Len(aCntt)
   
   IF Empty(Origem->(FieldGet(FieldPos(aCntt[i][1]))))
      Loop
   Endif

   EE3->(RecLock("EE3",.T.))
   
   EE3->EE3_FILIAL := xFilial("EE3")
   EE3->EE3_CODCAD := cTipCntt
   EE3->EE3_CONTAT := cCodCntt
   EE3->EE3_SEQ    := AllTrim(Str(i,6))
   EE3->EE3_COMPL  := cCompl

   nField := Origem->(FieldPos(aCntt[i][1]))
   IF nField <= 0 .And. !Empty(aCntt[i][1])
      MsgStop(STR0027+aCntt[i][1]+STR0028+cDirArq+cOrig+GetDBExtension(),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
   Endif
   EE3->EE3_NOME   := OemToAnsi(Origem->(FieldGet(nField)))
   
   IF ValType(aCntt[i][2]) == "C"
      nField := Origem->(FieldPos(aCntt[i][2]))
      IF nField <= 0 .And. !Empty(aCntt[i][2])
         MsgStop(STR0027+aCntt[i][2]+STR0028+cDirArq+cOrig+GetDBExtension(),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
      Endif
      EE3->EE3_FONE   := Origem->(FieldGet(nField))
   Else
      EE3->EE3_FONE := Origem->(Eval(aCntt[i][2]))
   Endif

   IF ValType(aCntt[i][3]) == "C"
      nField := Origem->(FieldPos(aCntt[i][3]))
      IF nField <= 0 .And. !Empty(aCntt[i][3])
         MsgStop(STR0027+aCntt[i][3]+STR0028+cDirArq+cOrig+GetDBExtension(),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
      Endif
      EE3->EE3_FAX   := Origem->(FieldGet(nField))
   Else
      EE3->EE3_FAX := Origem->(Eval(aCntt[i][3]))
   Endif

   EE3->(MSUnlock())
Next i
      
Return NIL

*---------------------------------------------------------------*
Function MC200AddIdioma(aIdiomas,cCod,cCodCad,cTipo)
*---------------------------------------------------------------*
Local i, nField
Local xValue

IF EE2->(dbSeek(xFilial()+cCodCad+cTipo+AVKey(cCod,"EE2_COD")))
   While !EE2->(Eof()) .And. EE2->EE2_FILIAL == xFilial("EE2") .And.;
          EE2->EE2_CODCAD == cCodCad .And. EE2->EE2_TIPMEN == cTipo .And.;
          EE2->EE2_COD == AVKey(cCod,"EE2_COD")
      
      
      MSMM(EE2->EE2_TEXTO,,,,2)
      EE2->(RecLock("EE2",.F.))
      EE2->(dbDelete())
      EE2->(MSUnlock())
      
      EE2->(dbSkip())
   Enddo
Endif

For i:=1 To Len(aIdiomas)

   IF ValType(aIdiomas[i][1]) == "C"
      IF Empty(Origem->(FieldGet(FieldPos(aIdiomas[i][1]))))
         IF ValType(aIdiomas[i][2]) == "C"
            IF Empty(Origem->(FieldGet(FieldPos(aIdiomas[i][2]))))
               Loop
            Endif
         Elseif ValType(aIdiomas[i][2]) == "B"
            IF Empty(Origem->(Eval(aIdiomas[i][2])))
               Loop
            Endif
         Else
            Loop
         Endif
      Endif
   Else
      IF Empty(Origem->(Eval(aIdiomas[i][1])))
         IF ValType(aIdiomas[i][2]) == "C"
            IF Empty(Origem->(FieldGet(FieldPos(aIdiomas[i][2]))))
               Loop
            Endif
         Elseif ValType(aIdiomas[i][2]) == "B"
            IF Empty(Origem->(Eval(aIdiomas[i][2])))
               Loop
            Endif
         Else
            Loop
         Endif
      Endif
   Endif
   
   EE2->(RecLock("EE2",.T.))
   
   EE2->EE2_FILIAL := xFilial("EE2")
   EE2->EE2_CODCAD := cCodCad
   EE2->EE2_COD    := cCod
   EE2->EE2_TIPMEN := cTipo
   
   EE2->EE2_IDIOMA := aIdiomas[i][3]
   
   IF cCodCad == MC_TMOE
      // Grava Descricoes Singular e Plural ...
      nField := Origem->(FieldPos(aIdiomas[i][1]))
      IF nField <= 0 .And. !Empty(aIdiomas[i][1])
         MsgStop(STR0027+aIdiomas[i][1]+STR0028+cDirArq+cOrig+GetDBExtension(),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
      Endif
      IF nField > 0
         EE2->EE2_DESC_S := OemToAnsi(Origem->(FieldGet(nField)))
      Endif

      nField := Origem->(FieldPos(aIdiomas[i][2]))
      IF nField <= 0 .And. !Empty(aIdiomas[i][2])
         MsgStop(STR0027+aIdiomas[i][2]+STR0028+cDirArq+cOrig+GetDBExtension(),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
      Endif
      IF nField > 0
         EE2->EE2_DESC_P := OemToAnsi(Origem->(FieldGet(nField)))
      Endif
   Elseif (cCodCad == MC_TEMB .Or. cCodCad == MC_CPRO .Or. cCodCad == MC_TCPG .OR. cCODCAD== MC_TTEC)
      // Grava a Descricao no Texto
      IF ValType(aIdiomas[i][1]) == "C"
         nField := Origem->(FieldPos(aIdiomas[i][1]))
         IF nField <= 0 .And. !Empty(aIdiomas[i][1])
            MsgStop(STR0027+aIdiomas[i][1]+STR0028+cDirArq+cOrig+GetDBExtension(),STR0029) //"O campo "###" não foi encontrado no "###"Erro na Migração"
         Endif
         IF nField <= 0
            Loop
         Endif
         xValue := Origem->(FieldGet(nField))
      ElseIf ValType(aIdiomas[i][1]) == "B"
         xValue := Origem->(Eval(aIdiomas[i][1]))
      Else
         Loop
      Endif
      
      MSMM(,60,,OemToAnsi(xValue),1,,,"EE2","EE2_TEXTO")
   Endif
   
   EE2->(MSUnlock())
Next y
      
Return NIL

*-----------------------------------------------*
FUNCTION MC200BuscaPais( cCodPais )
*-----------------------------------------------*
Local cRet := Space(3)

Begin Sequence
   IF ! lPaises .Or. Empty(cCodPais)
      Break
   Endif

   // lPaises - Os codigos Siscomex da Tabela de Pais estao preenchidos

   IF Paises->(dbSeek(cCodPais))
      cRet := Left(Paises->PAISNUM,3)
   Else
      MsgStop(STR0030+cCodPais+STR0031,STR0017) //"Erro de integridade, país: "###" não cadastrado no Cadastro de Países."###"Atenção"
   Endif
End Sequence

Return cRet

*---------------------------------*
FUNCTION MC200Obrigat( cValue )
*---------------------------------*
Local cRet := xValue

IF Empty(xValue)
   cRet := "."
Endif

Return cRet

*---------------------------------*
FUNCTION MC200IsObrig( cCpo )
*---------------------------------*
Local lRet

Begin Sequence
   IF Empty(cCpo)
      lRet := .f.
      Break
   Endif
   
   AVSX3(cCpo) // Para posicionar o SX3

   IF SX3->(!Eof())
      // lRet := !Empty(Substr(X3RESERV(SX3->X3_RESERV),7,1))
      lRet := VerByte(SX3->X3_RESERV,7) .Or. (SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x")
      lRet := lRet .And. (SX3->X3_TIPO == "C" .Or. SX3->X3_TIPO == "M")
   Else
      lRet := .F.
   Endif
End Sequence

Return lRet

*--------------------------------------*
FUNCTION MC200Get()
*--------------------------------------*
Local oDlg
Local bOk, bCancel
Local nOpcao := 0

DEFINE MSDIALOG oDlg FROM 9,10 TO 16,60  TITLE STR0012 OF oMainWnd //"Migração de Dados"

@ 01.5, 01 SAY STR0032 //"Diretório Principal "
@ 01.5, 07.2 MSGET cDir PICTURE "@!" VALID MC200GetValid(1) SIZE 130,8

@ 2.7, 1 SAY STR0033 //"Diretório Alternativo"
@ 2.7, 7.2 MSGET cDir1 PICTURE "@!" VALID MC200GetValid(2) SIZE 130,8

bOk := {|| nOpcao := 1, IF(MC200GetValid(),oDlg:End(),nOpcao:=0) }
bCancel := {|| oDlg:End() }

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOk,bCancel)

cDir := AllTrim(cDir)
cDir1:= AllTrim(cDir1)

IF Right(cDir,1) != "\"
   cDir := cDir + "\"
Endif

IF Right(cDir1,1) != "\"
   cDir1 := cDir1 + "\"
Endif
        
Return (nOpcao == 1)
                    
*--------------------------------------*
FUNCTION MC200GetValid(nCpo)
*--------------------------------------*
Local lRet := .T., aFiles

Begin Sequence
   IF Empty(nCpo) .Or. nCpo == 1 
      IF Empty(cDir)
         HELP(" ",1,"AVG0005039") //MsgStop("O diretório principal deve ser preenchido !","Atenção")
         lRet := .F.
         Break 
      Endif

      cDir := AllTrim(cDir)
      IF Right(cDir,1) != "\"
         cDir := cDir + "\"
      Endif

      aFiles := aDir(cDir+"*" + GetDBExtension())

      IF Empty(aFiles)
         MsgStop(STR0034 + GetDBExtension() + " !",STR0017) //"Diretório principal não contêm arquivos "###"Atenção"
         lRet := .F.
         Break
      Endif
   Endif
   
   IF Empty(nCpo) .Or. nCpo == 2
      IF Empty(cDir1)
         Break
      Endif
   
      cDir1 := AllTrim(cDir1)
      IF Right(cDir1,1) != "\"
         cDir1 := cDir1 + "\"
      Endif

      aFiles := aDir(cDir1+"*" + GetDBExtension())

      IF Empty(aFiles)
         MsgStop(STR0035 + GetDBExtension() + " !",STR0017) //"Diretório alternativo não contêm arquivos "###"Atenção"
         lRet := .F.
         Break
      Endif
   Endif

End Sequence

cDir += Space(50-Len(cDir))
cDir1+= Space(50-Len(cDir1))

Return lRet

*--------------------------------------*
FUNCTION MC200GetFile(cFile,cAlias)
*--------------------------------------*
Local oDlg
Local bOk, bCancel
Local bValid := {|| if(!File(alltrim(cFile)),(MsgStop(STR0036+AllTrim(cFile)+STR0037,STR0017),.f.),.T.) } //"Arquivo "###" não encontrado !"###"Atenção"
Local nOpcao := 0
Local cDescrAlias := "" 

IF SX2->(dbSeek(cAlias))
   cDescrAlias := Capital(SX2->X2_NOME)
Endif

cFile := Padr(cDir+cFile+GetDBExtension(),100)
  
DEFINE MSDIALOG oDlg FROM 9,10 TO 19,70  TITLE STR0012 OF oMainWnd //"Migração de Dados"

@ 01.5, 01 SAY STR0036+AllTrim(cFile)+STR0038 OF oDlg //"Arquivo "###" não encontrado nos diretórios: "
@ 02.2, 01 SAY cDir  OF oDlg
@ 02.9, 01 SAY cDir1 OF oDlg

@ 03.8, 01 SAY cDescrAlias
@ 04.4, 01 MSGET cFile PICTURE "@!S100" SIZE 160,8
          
bOk := {|| nOpcao := 1, IF(Eval(bValid),oDlg:End(),nOpcao:=0) }
bCancel := {|| oDlg:End() }

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOk,bCancel)

IF nOpcao == 0
   cFile := ""
Endif

cFile := AllTrim(cFile)

Return (cFile)

*-----------------------------------------------*
FUNCTION MC200InstNeg()
*-----------------------------------------------*
Local i, cVar, cBuffer

Begin Sequence
   For i:=1 To 10
      
      cVar := "INSPAIS"+LTrim(Str(i))
      
      IF At("U",Type(cVar)) != 0
         Loop
      Endif
      
      cBuffer := FieldGet(FieldPos(cVar))
      
      IF Empty(cBuffer) .Or. cBuffer == "0000"
         Loop
      Endif
      
      EE1->(RecLock("EE1",.T.))
      EE1->EE1_FILIAL:= xFilial("EE1")
      EE1->EE1_TIPREL:= TR_INS
      EE1->EE1_DOCUM := INSCOD
      EE1->EE1_PAIS  := cBuffer
      EE1->(MsUnlock())
  Next
End Sequence

Return NIL

*-----------------------------------------------*
FUNCTION MC200GrvEmb
*-----------------------------------------------*

Local cCad := Capital(SX2->X2_NOME)

Begin Sequence

   EE5->(dbDelete())

   Origem->(dbGoBottom())
   
   While Origem->(!Eof())
      IncProc(cCad+STR0025+AllTrim(Str(Origem->(Recno())))+STR0026+AllTrim(Str(Origem->(LastRec())))) //" - Registro "###" de "
      
      IF Empty(EMBPALLET)
         Origem->(dbSkip())
         Loop
      Endif
      
      EEK->(RecLock("EEK",.T.))
      EEK->EEK_FILIAL := xFilial("EEK")
      EEK->EEK_TIPO   := OC_EMBA
      EEK->EEK_CODIGO := EMBCODI
      EEK->EEK_SEQ    := "01"
      EEK->EEK_EMB    := "PL"+Padl(EMBPALLET,2,"0")
      EEK->EEK_QTDE   := EMBPALLET
      EEK->(MSUnlock())
      
      Origem->(dbSkip())
   Enddo
End Sequence

Return NIL


/*
    Funcao   : MC200TEC(cCOD)
    Autor    : Heder M Oliveira    
    Data     : 21/11/99 15:02
    Revisao  : 21/11/99 15:02
    Uso      : Gravar TEc
    Recebe   :
    Retorna  :

*/
FUNCTION MC200TEC(cCod)
   Local lRET:=.T.,nOLDAREA:=SELECT(),cYD_VM_TEXT:=""
   Local bCap := {|x| Left(x,At(".",x)-1) }
   Local bPar := {|x| Eval(bCap,x)+"."+Eval(bCap,Subs(x,At(".",x)+1)) }
   Begin Sequence
      While ! Origem->(Eof()) .And. Origem->TECCODI == cCod
         cYD_VM_TEXT+=ALLTRIM(TECDESCP)
         ORIGEM->(DBSKIP())
      Enddo
      MSMM(,60,,AllTrim(cYD_VM_TEXT),INCMEMO,,,"SYD","YD_TEXTO")
      ORIGEM->(DBSKIP(-1))
      SYD->(RecLock("SYD",.F.))
   END SEQUENCE
   DBSELECTAREA(nOLDAREA)
RETURN lRET

/*
    Funcao   : MC200PROCRIT(cPROCRIT)
    Autor    : Heder M Oliveira     
    Data     : 21/01/00 14:27
    Revisao  : 21/01/00 14:27
    Uso      : Selecionar origem
    Recebe   :
    Retorna  :

*/
FUNCTION MC200PROCRIT(cPROCRIT)
   LOCAL cRET:="1",nOLDAREA:=SELECT()
   /*
    1 - NACIONAL
    2 - IMPORTADOR
    3 - SEM CLASSIFICACAO
    4 - IMPORTADO 1
    5 - INCISO D
    6 - PROIBIDO
   */
   BEGIN SEQUENCE
      cPROCRIT := ALLTRIM(cPROCRIT)
      /*
      IF ( cPROCRIT = "IMPORTADO")
         cRET:="2"
      ELSEIF ( cPROCRIT = "IMPORTADO1")
         cRET:="4"
      ELSEIF ( cPROCRIT = "INCISO D" )
         cRET:="5"
      ELSEIF ( cPROCRIT = "SEM")
         cRET:="3"
      ELSEIF ( cPROCRIT = "PROIBIDO")
         cRET:="6"
      ENDIF
       */
      IF ( cPROCRIT$"IMPORTADO/IMPORTADO1/INCISO D" )
         cRET:="2"
      ELSEIF (cPROCRIT$"SEM/PROIBIDO")
             cRET:=" "
      ENDIF

   END SEQUENCE
   DBSELECTAREA(nOLDAREA)
RETURN cRET


/*
    Funcao   : MC200NALSH(cSHNNAL)
    Autor    : Heder M Oliveira    
    Data     : 10/02/00 11:11
    Revisao  : 10/02/00 11:11
    Uso      : Retornar descricao Naladi SH
    Recebe   :
    Retorna  :
   
*/
FUNCTION MC200NALSH(cSHNNAL)
   LOCAL cRET:="",nOLDAREA:=SELECT()
   BEGIN SEQUENCE
      IF (ORNALADI->(DBSEEK(cSHNNAL)  ) )
         cRET:=ORNALADI->NALDESC 
      ENDIF
   END SEQUENCE
   DBSELECTAREA(nOLDAREA)
RETURN cRET

*-------------------------------------------------------------------------*
* FIM DO PROGRAMA EECMC200.PRW                                            *
*-------------------------------------------------------------------------*
