#INCLUDE "LEDES98.ch"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE "VKEY.CH" 

#DEFINE _DESCR_ 1
#DEFINE _TIPO_  2
#DEFINE _TAMAN_ 3
#DEFINE _DECIM_ 4
#DEFINE _CAMPO_ 5
#DEFINE _CONTE_ 6

#DEFINE EMP_EBI 1 // Identificador da critica Empresa E-billing
#DEFINE CAT_EBI 2 // Identificador da critica Categoria E-billing
#DEFINE FAS_EBI 3 // Identificador da critica Fase E-billing
#DEFINE TAF_EBI 4 // Identificador da critica Tarefa E-billing
#DEFINE TIP_EBI 5 // Identificador da critica Ativida; Tipo Despesa/ServiÁo Tabela E-billing
#DEFINE ESC_EBI 6 // Identificador da critica EscritÛrio E-billing

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥SISJURI01 ∫ Autor ≥ Luiz Enrique		 ∫ Data ≥  06/03/2010 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Geracao de Arquivos TXT - Modelo: LEDES1998B			      ∫±±
±±∫          ≥ HONORARIOS x  DESPESAS                                     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ SISJURI                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/ 
Function LEDES98()

Local oDlg
Local oNArquivo
Local oDArquivo
Local oEscri
Local oFatura
Local oMoeda
Local aButtons     := {}
Local cDArquivo    := GetTempPath ( .T. ) //GetSrvProfString( "RootPath", "" ) //Alterado pois o client muitas vezes nao possui acesso para gravacao na pasta do servidor
Local cNArquivo    := cEmpAnt + cFilAnt + __cUserId
Local oLayer       := FWLayer():new()
Local oCmb1998BI
Local aCmb1998BI   := {STR0037, STR0036} //N„o, Sim

Private cPathArq   := ""
Private aCabecHon  := {}
Private aCabecDes  := {}
Private aCabecTab  := {}
Private aCabecAju  := {}
Private aCabecImp  := {}
Private aCabecArq  := {}
Private cEscri     := Space(TamSx3('NXA_CESCR')[1])

DEFINE MSDIALOG oDlg TITLE STR0001 FROM 010,0 TO 250,500 PIXEL //"GeraÁ„o de Arquivo XML LEDES2000"

//Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
oLayer:init(oDlg,.F.)

//Cria as colunas do Layer
oLayer:addCollumn("MainColl",100,.F.)

oDlg:lEscClose := .F.

oNArquivo := TJurPnlCampo():New(10,20,215,20,oLayer:GetColPanel( 'MainColl' ),STR0002,,{|| },{|| cNArquivo := oNArquivo:GetValue() },Space(50),,,) //"Nome do Arquivo:"
oNArquivo:SetHelp(STR0039) //"Indique o nome do arquivo a ser gerado."
oDArquivo := TJurPnlCampo():New(37,20,130,20,oLayer:GetColPanel( 'MainColl' ),STR0003,,{|| },{|| cDArquivo := oDArquivo:GetValue() },Space(100),,,) //"Informe o caminho"
oDArquivo:SetHelp(STR0040) //"Indique o caminho para geraÁ„o do arquivo."

@ 68, 170 Say STR0038 Size 080, 010 Color CLR_BLUE Pixel Of oDlg //"Internacional (1998BI)?"
oCmb1998BI := TJurCmbBox():New(47,170,60,11,oLayer:GetColPanel( 'MainColl' ),aCmb1998BI,{||}) //Sim;N„o

oEscri    := TJurPnlCampo():New(64,20,40,20,oLayer:GetColPanel( 'MainColl' ),STR0004,'NS7_COD',{|| },{|| cEscri := oEscri:GetValue()},,,,'NS7')      //"Cod.Escrit.:"
oEscri:SetValid( {|| Empty(oEscri:GetValue()) .Or. ExistCpo('NS7', oEscri:GetValue(),1) .And. JEBillMoe(oEscri, oFatura, oMoeda) } )
oEscri:SetHelp(STR0041) //"CÛdigo do escritÛrio da fatura para a qual ser· gerado o arquivo e-billing."

oFatura := TJurPnlCampo():New(64,90,60,20,oLayer:GetColPanel( 'MainColl' ),STR0005,'NXA_COD',{|| },{|| },,,,'NXA1') //"Fatura:"
oFatura:SetValid( {|| Empty(oFatura:GetValue()) .Or. (ExistCpo('NXA', oEscri:GetValue()+oFatura:GetValue(),1) .And. JEBillFatCanc(oEscri,oFatura) .And. JEBILLMOE(oEscri, oFatura, oMoeda)) } )
oFatura:oCampo:bWhen   := {|| !Empty(oEscri:GetValue())}
oFatura:SetHelp(STR0042) //"CÛdigo da fatura para a qual ser· gerado o arquivo e-billing."
oFatura:Refresh()

oMoeda := TJurPnlCampo():New(64,180,40,20,oLayer:GetColPanel( 'MainColl' ),STR0035,'CTO_MOEDA',{|| },{|| },,,,'CTO') //"Moeda E-billing:"		
oMoeda:SetHelp(STR0043) //"CÛdigo da moeda com a qual ser· gerado o arquivo e-billing."
oMoeda:SetValid( {|| Empty(oMoeda:GetValue()) .Or. ExistCpo('CTO',oMoeda:GetValue(),1) } )

oBtDir :=	TButton():New( 47,150,"...",oLayer:GetColPanel( 'MainColl' ),{||oDArquivo:SetValue(AllTrim(cGetFile("*.*",STR0008,0,,.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_NETWORKDRIVE)))},10,10,,,,.T.)//"Selecione o Diretorio p/ gerar o Arquivo"

ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{|| Iif(!Empty(oEscri:GetValue()).And.!Empty(oFatura:GetValue()).And.!Empty(oMoeda:GetValue()),;
MsgRun( STR0009, STR0010, {|| RunQuery( oFatura:GetValue(), cEscri, oMoeda:GetValue(), oNArquivo:GetValue(), oDArquivo:GetValue(), oCmb1998BI:cValor ) } ) ,Alert(STR0006,STR0007) )},{||oDlg:End()},,aButtons) //"Processando arquivo TXT"###"Aguarde..."

RETURN NIL

//-----------------------------------------------------------------------------
/*/{Protheus.doc} MontaCabec()
Rotina para fazer a  montagem dos cabeÁalhos do arquivo e-billing.

@Params		l1998BI  - Indica se foi solicitada a geraÁ„o no modelo 1998BI

@author Cristina Cintra Santos
@since 18/04/2016
@version 1.0
/*/
//----------------------------------------------------------------------------
Static Function MontaCabec(l1998BI)
Local lPoNumber := .F.
Local lCodISO   := .F.

Default l1998BI := .F.

aCabecHon  := {}
aCabecDes  := {}
aCabecTab  := {}
aCabecAju  := {}
aCabecImp  := {}

//CABEC PARA HONORARIOS
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 
//               Tipo = F		representa uma Formula com retorno numerico  
//               Tipo = " " 	representa uma Expressao com retorno Alfa
//
//                 Cabecalho                      Tipo,   Tam, Deci   ,Campos       ,Conteudo Especificos
AADD( aCabecHon, { "INVOICE_DATE"                , "C",    08, 00		,"NXA_DTEMI"	, ""									}	)
AADD( aCabecHon, { "INVOICE_NUMBER"              , "C",    20, 00		,"NXA_COD"		, ""									}	)
AADD( aCabecHon, { "CLIENT_ID"                   , "C",    20, 00		,"NXA_CCLIEN"	, "NXA_CCLIEN||NXA_CLOJA"				}	)
AADD( aCabecHon, { "LAW_FIRM_MATTER_ID"          , "C",    20, 00		,"NVE_MATTER"	, ""									}	)
AADD( aCabecHon, { "INVOICE_TOTAL"               , "F",    12, 04		,"EXP2"       , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)"	}	)
AADD( aCabecHon, { "BILLING_START_DATE"          , " ",    08, 00		,"EXP15"      , "''"								}	)
AADD( aCabecHon, { "BILLING_END_DATE"            , " ",    08, 00		,"EXP16"      , "''"								}	)
AADD( aCabecHon, { "INVOICE_DESCRIPTION"         , " ", 15360, 00		,"EXP3"			, "NUE_CCLIEN||NUE_CLOJA||NUE_CCASO"		}	)
AADD( aCabecHon, { "LINE_ITEM_NUMBER"            , " ",    20, 00		,"EXP6"			, "''"									}	)
AADD( aCabecHon, { "EXP/FEE/INV_ADJ_TYPE"        , " ",    02, 00		,"TIPO"			, "'F'"									}	)
AADD( aCabecHon, { "LINE_ITEM_NUMBER_OF_UNITS"   , "F",    10, 04		,"NUE_TEMPOR" , "ROUND(NUE_TEMPOR * (NXA_PERFAT / 100), 4)" }	)
AADD( aCabecHon, { "LINE_ITEM_ADJUSTMENT_AMOUNT" , " ",    10, 04		,"EXP4"			, "'0'"									}	)
AADD( aCabecHon, { "LINE_ITEM_TOTAL"             , "F",    10, 04		,"NUE_VALOR"  , "(NUE_VALOR * (NXA_PERFAT / 100))"		}	) //Fazer o Round depois para n„o perder precis„o
AADD( aCabecHon, { "LINE_ITEM_DATE"              , "C",    08, 00		,"NUE_DATATS"	, ""									}	)
AADD( aCabecHon, { "LINE_ITEM_TASK_CODE"         , "C",    20, 00		,"NRZ_CTAREF"	, ""									}	)   //chamado 3966 NRY_CFASE codigo da tarefa
AADD( aCabecHon, { "LINE_ITEM_EXPENSE_CODE"      , " ",    20, 00		,"EXP5"			, "''"									}	)
AADD( aCabecHon, { "LINE_ITEM_ACTIVITY_CODE"     , "C",    20, 00		,"NS0_CATIV"	, ""									}	)
AADD( aCabecHon, { "TIMEKEEPER_ID"               , "C",    20, 00		,"NUE_CPART2"	, ""									}	)
AADD( aCabecHon, { "LINE_ITEM_DESCRIPTION"       , "C", 15360, 00		,"NUE_DESC"		, ""									}	)	
AADD( aCabecHon, { "LAW_FIRM_ID"                 , "C",    20, 00		,"NTQ_CODIGO"	, ""									}	)
AADD( aCabecHon, { "LINE_ITEM_UNIT_COST"         , "F",    10, 04		,"NUE_VALORH" , "NUE_VALORH"						}	)
AADD( aCabecHon, { "TIMEKEEPER_NAME"             , "C",    30, 00		,"RD0_NOME"		, ""									}	)
AADD( aCabecHon, { "TIMEKEEPER_CLASSIFICATION"   , "C",    10, 00		,"NRV_CCATE"	, ""									}	)
AADD( aCabecHon, { "CLIENT_MATTER_ID"            , "C",    20, 00		,"NVE_CPGEBI"   , ""									}	) 

If l1998BI //Campos do 1998BI
	If lPoNumber := (NXA->( FieldPos( "NXA_PONUMB" )) > 0 )
		AADD( aCabecHon, { "PO_NUMBER"                   , "C",    05, 00		,"NXA_PONUMB" , ""							}	)	
	Else	
		AADD( aCabecHon, { "PO_NUMBER"                   , " ",    05, 00		,"EXP17"      , "''"							}	)
	EndIf
	AADD( aCabecHon, { "CLIENT_TAX_ID"               , "C",    20, 00		,"NXA_CGCCPF" , ""								}	)
	AADD( aCabecHon, { "MATTER_NAME"                 , " ",   255, 00		,"EXP18"      , "''"								}	)
	AADD( aCabecHon, { "INVOICE_TAX_TOTAL"           , " ",    12, 04		,"EXP19"      , "'0'"							}	)
	AADD( aCabecHon, { "INVOICE_NET_TOTAL"           , "F",    12, 04		,"EXP20"      , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)"							}	)
	If lCodISO := (CTO->( FieldPos( "CTO_CODISO" )) > 0 )
		AADD( aCabecHon, { "INVOICE_CURRENCY"            , "C",    03, 00		,"CTO_CODISO" , ""								}	)
	Else
		AADD( aCabecHon, { "INVOICE_CURRENCY"            , " ",    03, 00		,"EXP35" , "''"								}	)
	EndIf
	AADD( aCabecHon, { "TIMEKEEPER_LAST_NAME"        , " ",    30, 00		,"EXP21"      , "''"								}	)
	AADD( aCabecHon, { "TIMEKEEPER_FIRST_NAME"       , " ",    30, 00		,"EXP22"      , "''"								}	)
	AADD( aCabecHon, { "ACCOUNT_TYPE"                , " ",    01, 00		,"EXP23"      , "'O'"							}	)
	AADD( aCabecHon, { "LAW_FIRM_NAME"               , "C",    60, 00		,"NS7_NOME"   , ""								}	)
	AADD( aCabecHon, { "LAW_FIRM_ADDRESS_1"          , " ",    60, 00		,"EXP24"      , "NS7_END||NS7_BAIRRO"			}	)
	AADD( aCabecHon, { "LAW_FIRM_ADDRESS_2"          , " ",    60, 00		,"EXP25"      , "''"								}	)
	AADD( aCabecHon, { "LAW_FIRM_CITY"               , " ",    40, 00		,"EXP26"      , "NS7_ESTADO||NS7_CMUNIC"		}	)
	AADD( aCabecHon, { "LAW_FIRM_STATEorREGION"      , " ",    40, 00		,"EXP27"      , "NS7_ESTADO"					}	)
	AADD( aCabecHon, { "LAW_FIRM_POSTCODE"           , "C",    20, 00		,"NS7_CEP"    , ""								}	)
	AADD( aCabecHon, { "LAW_FIRM_COUNTRY"            , " ",    03, 00		,"EXP36"      , "NS7_CPAIS"						}	)
	AADD( aCabecHon, { "CLIENT_NAME"                 , "C",    60, 00		,"NXA_RAZSOC" , ""								}	)
	AADD( aCabecHon, { "CLIENT_ADDRESS_1"            , " ",    60, 00		,"EXP28"      , "NXA_LOGRAD||NXA_BAIRRO"		}	)
	AADD( aCabecHon, { "CLIENT_ADDRESS_2"            , " ",    60, 00		,"EXP29"      , "''"								}	)
	AADD( aCabecHon, { "CLIENT_CITY"                 , "C",    40, 00		,"NXA_CIDADE" , ""								}	)
	AADD( aCabecHon, { "CLIENT_STATEorREGION"        , "C",    40, 00		,"NXA_ESTADO" , ""								}	)
	AADD( aCabecHon, { "CLIENT_POSTCODE"             , "C",    20, 00		,"NXA_CEP"    , ""								}	)
	AADD( aCabecHon, { "CLIENT_COUNTRY"              , " ",    03, 00		,"EXP37"      , "NXA_CCLIEN||NXA_CLOJA"		}	)
	AADD( aCabecHon, { "LINE_ITEM_TAX_RATE"          , " ",    00, 04		,"EXP30"      , "'0'"							}	)
	AADD( aCabecHon, { "LINE_ITEM_TAX_TOTAL"         , " ",    10, 04		,"EXP31"      , "'0'"							}	)
	AADD( aCabecHon, { "LINE_ITEM_TAX_TYPE"          , " ",    20, 00		,"EXP32"      , "''"								}	)
	AADD( aCabecHon, { "INVOICE_REPORTED_TAX_TOTAL"  , " ",    12, 04		,"EXP33"      , "''"								}	)
	AADD( aCabecHon, { "INVOICE_TAX_CURRENCY"        , " ",    03, 00		,"EXP34"      , "''"								}	)
EndIf

//CABEC PARA DESPESAS 
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 
//               Tipo = F		representa uma Formula com retorno numerico 
//               Tipo = " "		representa uma Expressao com retorno Alfa
//
//                 Cabecalho						 	         Tipo, Tam, Deci Campos			    Conteudo Especificos
AADD( aCabecDes, { "INVOICE_DATE"                , "C",      08,00	,"NXA_DTEMI"  , ""				}	)
AADD( aCabecDes, { "INVOICE_NUMBER"              , "C",      20,00	,"NXA_COD"    , ""				}	)
AADD( aCabecDes, { "CLIENT_ID"                   , "C",      20,00	,"NXA_CCLIEN" , "NXA_CCLIEN||NXA_CLOJA"	}	)
AADD( aCabecDes, { "LAW_FIRM_MATTER_ID"          , "C",      20,00	,"NVE_MATTER" , ""				}	)
AADD( aCabecDes, { "INVOICE_TOTAL"               , "F",      12,04	,"EXP2"       , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)"	}	)
AADD( aCabecDes, { "BILLING_START_DATE"          , " ",      08,00	,"EXP15"      , "''"			}	)
AADD( aCabecDes, { "BILLING_END_DATE"            , " ",      08,00	,"EXP16"      , "''"			}	)
AADD( aCabecDes, { "INVOICE_DESCRIPTION"         , " ",   15360,00	,"EXP3"       , "NVY_CCLIEN||NVY_CLOJA||NVY_CCASO" }	)
AADD( aCabecDes, { "LINE_ITEM_NUMBER"            , " ",      20,00	,"EXP4"       , "''"				}	)
AADD( aCabecDes, { "EXP/FEE/INV_ADJ_TYPE"        , " ",      02,00	,"TIPO"       , "'E'"			}	)
AADD( aCabecDes, { "LINE_ITEM_NUMBER_OF_UNITS"   , "F",      10,04	,"NVY_QTD"    , "NVY_QTD"		}	)
AADD( aCabecDes, { "LINE_ITEM_ADJUSTMENT_AMOUNT" , " ",      10,04	,"EXP5"       , "'0'"			}	)
AADD( aCabecDes, { "LINE_ITEM_TOTAL"             , "F",      10,04	,"EXP6"       , "(NVY_VALOR * (NXA_PERFAT / 100))"		}	) //Fazer o Round depois para n„o perder precis„o
AADD( aCabecDes, { "LINE_ITEM_DATE"              , "C",      08,00	,"NVY_DATA "  , ""				}	)
AADD( aCabecDes, { "LINE_ITEM_TASK_CODE"         , " ",      20,00	,"EXP7"       , "''"			}	)
AADD( aCabecDes, { "LINE_ITEM_EXPENSE_CODE"      , "C",      20,00	,"NS3_CDESP"  , ""				}	)
AADD( aCabecDes, { "LINE_ITEM_ACTIVITY_CODE"     , " ",      20,00	,"EXP8"       , "''"			}	)
AADD( aCabecDes, { "TIMEKEEPER_ID"               , "C",      20,00	,"NVY_CPART"  , ""				}	)
AADD( aCabecDes, { "LINE_ITEM_DESCRIPTION"       , "C",   15360,00	,"NVY_DESCRI" , ""				}	)
AADD( aCabecDes, { "LAW_FIRM_ID"                 , "C",      20,00	,"NTQ_CODIGO" , ""				}	)
AADD( aCabecDes, { "LINE_ITEM_UNIT_COST"         , "F",      10,04	,"EXP9"       , "((NVY_VALOR * (NXA_PERFAT / 100)) / NVY_QTD)" } )
AADD( aCabecDes, { "TIMEKEEPER_NAME"             , "C",      30,00	,"RD0_NOME"   , ""				}	)
AADD( aCabecDes, { "TIMEKEEPER_CLASSIFICATION"   , " ",      10,00	,"EXP13"  	  , "''" 			}	)
AADD( aCabecDes, { "CLIENT_MATTER_ID"            , "C",      20,00	,"NVE_CPGEBI" , ""				}	)

If l1998BI //Campos do 1998BI
	If lPoNumber
		AADD( aCabecDes, { "PO_NUMBER"                   , "C",    05, 00		,"NXA_PONUMB" , ""							}	)	
	Else	
		AADD( aCabecDes, { "PO_NUMBER"                   , " ",    05, 00		,"EXP17"      , "''"							}	)
	EndIf
	AADD( aCabecDes, { "CLIENT_TAX_ID"               , "C",    20, 00		,"NXA_CGCCPF" , ""								}	)
	AADD( aCabecDes, { "MATTER_NAME"                 , " ",   255, 00		,"EXP18"      , "''"								}	)
	AADD( aCabecDes, { "INVOICE_TAX_TOTAL"           , " ",    12, 04		,"EXP19"      , "'0'"							}	)
	AADD( aCabecDes, { "INVOICE_NET_TOTAL"           , "F",    12, 04		,"EXP20"      , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)"							}	)
	If lCodISO
		AADD( aCabecDes, { "INVOICE_CURRENCY"            , "C",    03, 00		,"CTO_CODISO" , ""								}	)
	Else
		AADD( aCabecDes, { "INVOICE_CURRENCY"            , " ",    03, 00		,"EXP35" , "''"								}	)
	EndIf
	AADD( aCabecDes, { "TIMEKEEPER_LAST_NAME"        , " ",    30, 00		,"EXP21"      , "''"								}	)
	AADD( aCabecDes, { "TIMEKEEPER_FIRST_NAME"       , " ",    30, 00		,"EXP22"      , "''"								}	)
	AADD( aCabecDes, { "ACCOUNT_TYPE"                , " ",    01, 00		,"EXP23"      , "'O'"							}	)
	AADD( aCabecDes, { "LAW_FIRM_NAME"               , "C",    60, 00		,"NS7_NOME"   , ""								}	)
	AADD( aCabecDes, { "LAW_FIRM_ADDRESS_1"          , " ",    60, 00		,"EXP24"      , "NS7_END||NS7_BAIRRO"			}	)
	AADD( aCabecDes, { "LAW_FIRM_ADDRESS_2"          , " ",    60, 00		,"EXP25"      , "''"								}	)
	AADD( aCabecDes, { "LAW_FIRM_CITY"               , " ",    40, 00		,"EXP26"      , "NS7_ESTADO||NS7_CMUNIC"		}	)
	AADD( aCabecDes, { "LAW_FIRM_STATEorREGION"      , " ",    40, 00		,"EXP27"      , "NS7_ESTADO"					}	)
	AADD( aCabecDes, { "LAW_FIRM_POSTCODE"           , "C",    20, 00		,"NS7_CEP"    , ""								}	)
	AADD( aCabecDes, { "LAW_FIRM_COUNTRY"            , " ",    03, 00		,"EXP36"      , "NS7_CPAIS"						}	)
	AADD( aCabecDes, { "CLIENT_NAME"                 , "C",    60, 00		,"NXA_RAZSOC" , ""								}	)
	AADD( aCabecDes, { "CLIENT_ADDRESS_1"            , " ",    60, 00		,"EXP28"      , "NXA_LOGRAD||NXA_BAIRRO"		}	)
	AADD( aCabecDes, { "CLIENT_ADDRESS_2"            , " ",    60, 00		,"EXP29"      , "''"								}	)
	AADD( aCabecDes, { "CLIENT_CITY"                 , "C",    40, 00		,"NXA_CIDADE" , ""								}	)
	AADD( aCabecDes, { "CLIENT_STATEorREGION"        , "C",    40, 00		,"NXA_ESTADO" , ""								}	)
	AADD( aCabecDes, { "CLIENT_POSTCODE"             , "C",    20, 00		,"NXA_CEP"    , ""								}	)
	AADD( aCabecDes, { "CLIENT_COUNTRY"              , " ",    03, 00		,"EXP37"      , "NXA_CCLIEN||NXA_CLOJA"		}	)
	AADD( aCabecDes, { "LINE_ITEM_TAX_RATE"          , " ",    00, 04		,"EXP30"      , "'0'"							}	)
	AADD( aCabecDes, { "LINE_ITEM_TAX_TOTAL"         , " ",    10, 04		,"EXP31"      , "'0'"							}	)
	AADD( aCabecDes, { "LINE_ITEM_TAX_TYPE"          , " ",    20, 00		,"EXP32"      , "''"								}	)
	AADD( aCabecDes, { "INVOICE_REPORTED_TAX_TOTAL"  , " ",    12, 04		,"EXP33"      , "''"								}	)
	AADD( aCabecDes, { "INVOICE_TAX_CURRENCY"        , " ",    03, 00		,"EXP34"      , "''"								}	)
EndIf

//CABEC PARA SERVICOS TABELADOS 
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 
//               Tipo = F		representa uma Formula com retorno numerico 
//               Tipo = " "		representa uma Expressao com retorno Alfa
//
//                 Cabecalho						 	         Tipo, Tam, Deci Campos			    Conteudo Especificos 
AADD( aCabecTab, { "INVOICE_DATE"                , "C",      08,00	,"NXA_DTEMI"  , ""					}	)
AADD( aCabecTab, { "INVOICE_NUMBER"              , "C",      20,00	,"NXA_COD"    , ""					}	)
AADD( aCabecTab, { "CLIENT_ID"                   , "C",      20,00	,"NXA_CCLIEN" , "NXA_CCLIEN||NXA_CLOJA"	}	)
AADD( aCabecTab, { "LAW_FIRM_MATTER_ID"          , "C",      20,00	,"NVE_MATTER" , ""					}	)
AADD( aCabecTab, { "INVOICE_TOTAL"               , "F",      12,04	,"EXP2"       , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)"	}	)
AADD( aCabecTab, { "BILLING_START_DATE"          , " ",      08,00	,"EXP15"      , "''"				}	)
AADD( aCabecTab, { "BILLING_END_DATE"            , " ",      08,00	,"EXP16"      , "''"				}	)
AADD( aCabecTab, { "INVOICE_DESCRIPTION"         , " ",   15360,00	,"EXP3"       , "NV4_CCLIEN||NV4_CLOJA||NV4_CCASO" }	)
AADD( aCabecTab, { "LINE_ITEM_NUMBER"            , " ",      20,00	,"EXP4"       , "''"				}	)
AADD( aCabecTab, { "EXP/FEE/INV_ADJ_TYPE"        , " ",      02,00	,"TIPO"       , "'E'"				}	)
AADD( aCabecTab, { "LINE_ITEM_NUMBER_OF_UNITS"   , "F",      10,04	,"NV4_QUANT"  , "NV4_QUANT"			}	)
AADD( aCabecTab, { "LINE_ITEM_ADJUSTMENT_AMOUNT" , " ",      10,04	,"EXP5"       , "'0'"				}	)
AADD( aCabecTab, { "LINE_ITEM_TOTAL"             , "F",      10,04	,"EXP6"       , "(NV4_VLHFAT * (NXA_PERFAT / 100))"		}	)
AADD( aCabecTab, { "LINE_ITEM_DATE"              , "C",      08,00	,"NV4_DTLANC" , ""					}	)
AADD( aCabecTab, { "LINE_ITEM_TASK_CODE"         , " ",      20,00	,"EXP7"       , "''"				}	)
AADD( aCabecTab, { "LINE_ITEM_EXPENSE_CODE"      , "C",      20,00	,"NXN_CSRVTB" , ""					}	)
AADD( aCabecTab, { "LINE_ITEM_ACTIVITY_CODE"     , " ",      20,00	,"EXP8"       , "''"				}	)
AADD( aCabecTab, { "TIMEKEEPER_ID"               , "C",      20,00	,"NV4_CPART"  , ""					}	)
AADD( aCabecTab, { "LINE_ITEM_DESCRIPTION"       , "C",   15360,00	,"NV4_DESCRI" , ""					}	)
AADD( aCabecTab, { "LAW_FIRM_ID"                 , "C",      20,00	,"NTQ_CODIGO" , ""					}	)
AADD( aCabecTab, { "LINE_ITEM_UNIT_COST"         , "F",      10,04	,"EXP9"       , "((NV4_VLHFAT * (NXA_PERFAT / 100)) / NV4_QUANT)"		}	)
AADD( aCabecTab, { "TIMEKEEPER_NAME"             , "C",      30,00	,"RD0_NOME"   , ""					}	)
AADD( aCabecTab, { "TIMEKEEPER_CLASSIFICATION"   , " ",      10,00	,"EXP13"  	  , "''" 			}	)
AADD( aCabecTab, { "CLIENT_MATTER_ID"            , "C",      20,00	,"NVE_CPGEBI" , ""					}	)

If l1998BI //Campos do 1998BI
	If lPoNumber
		AADD( aCabecTab, { "PO_NUMBER"                   , "C",    05, 00		,"NXA_PONUMB" , ""							}	)	
	Else	
		AADD( aCabecTab, { "PO_NUMBER"                   , " ",    05, 00		,"EXP17"      , "''"							}	)
	EndIf
	AADD( aCabecTab, { "CLIENT_TAX_ID"               , "C",    20, 00		,"NXA_CGCCPF" , ""								}	)
	AADD( aCabecTab, { "MATTER_NAME"                 , " ",   255, 00		,"EXP18"      , "''"								}	)
	AADD( aCabecTab, { "INVOICE_TAX_TOTAL"           , " ",    12, 04		,"EXP19"      , "'0'"							}	)
	AADD( aCabecTab, { "INVOICE_NET_TOTAL"           , "F",    12, 04		,"EXP20"      , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)"							}	)
	If lCodISO
		AADD( aCabecTab, { "INVOICE_CURRENCY"            , "C",    03, 00		,"CTO_CODISO" , ""								}	)
	Else
		AADD( aCabecTab, { "INVOICE_CURRENCY"            , " ",    03, 00		,"EXP35" , "''"								}	)
	EndIf
	AADD( aCabecTab, { "TIMEKEEPER_LAST_NAME"        , " ",    30, 00		,"EXP21"      , "''"								}	)
	AADD( aCabecTab, { "TIMEKEEPER_FIRST_NAME"       , " ",    30, 00		,"EXP22"      , "''"								}	)
	AADD( aCabecTab, { "ACCOUNT_TYPE"                , " ",    01, 00		,"EXP23"      , "'O'"							}	)
	AADD( aCabecTab, { "LAW_FIRM_NAME"               , "C",    60, 00		,"NS7_NOME"   , ""								}	)
	AADD( aCabecTab, { "LAW_FIRM_ADDRESS_1"          , " ",    60, 00		,"EXP24"      , "NS7_END||NS7_BAIRRO"			}	)
	AADD( aCabecTab, { "LAW_FIRM_ADDRESS_2"          , " ",    60, 00		,"EXP25"      , "''"								}	)
	AADD( aCabecTab, { "LAW_FIRM_CITY"               , " ",    40, 00		,"EXP26"      , "NS7_ESTADO||NS7_CMUNIC"		}	)
	AADD( aCabecTab, { "LAW_FIRM_STATEorREGION"      , " ",    40, 00		,"EXP27"      , "NS7_ESTADO"					}	)
	AADD( aCabecTab, { "LAW_FIRM_POSTCODE"           , "C",    20, 00		,"NS7_CEP"    , ""								}	)
	AADD( aCabecTab, { "LAW_FIRM_COUNTRY"            , " ",    03, 00		,"EXP36"      , "NS7_CPAIS"						}	)
	AADD( aCabecTab, { "CLIENT_NAME"                 , "C",    60, 00		,"NXA_RAZSOC" , ""								}	)
	AADD( aCabecTab, { "CLIENT_ADDRESS_1"            , " ",    60, 00		,"EXP28"      , "NXA_LOGRAD||NXA_BAIRRO"		}	)
	AADD( aCabecTab, { "CLIENT_ADDRESS_2"            , " ",    60, 00		,"EXP29"      , "''"								}	)
	AADD( aCabecTab, { "CLIENT_CITY"                 , "C",    40, 00		,"NXA_CIDADE" , ""								}	)
	AADD( aCabecTab, { "CLIENT_STATEorREGION"        , "C",    40, 00		,"NXA_ESTADO" , ""								}	)
	AADD( aCabecTab, { "CLIENT_POSTCODE"             , "C",    20, 00		,"NXA_CEP"    , ""								}	)
	AADD( aCabecTab, { "CLIENT_COUNTRY"              , " ",    03, 00		,"EXP37"      , "NXA_CCLIEN||NXA_CLOJA"		}	)
	AADD( aCabecTab, { "LINE_ITEM_TAX_RATE"          , " ",    00, 04		,"EXP30"      , "'0'"							}	)
	AADD( aCabecTab, { "LINE_ITEM_TAX_TOTAL"         , " ",    10, 04		,"EXP31"      , "'0'"							}	)
	AADD( aCabecTab, { "LINE_ITEM_TAX_TYPE"          , " ",    20, 00		,"EXP32"      , "''"								}	)
	AADD( aCabecTab, { "INVOICE_REPORTED_TAX_TOTAL"  , " ",    12, 04		,"EXP33"      , "''"								}	)
	AADD( aCabecTab, { "INVOICE_TAX_CURRENCY"        , " ",    03, 00		,"EXP34"      , "''"								}	)
EndIf

//CABEC PARA DESCONTO OU ACR…SCIMO NA FATURA
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 
//               Tipo = F		representa uma Formula com retorno numerico  
//               Tipo = " " 	representa uma Expressao com retorno Alfa
//
//CabeÁalho                                      ,Tipo,   Tam, Dec, Campos      , Conteudo EspecÌficos
AADD( aCabecAju, { "INVOICE_DATE"                , "C",    08, 00	,"NXA_DTEMI"	, ""								}	)
AADD( aCabecAju, { "INVOICE_NUMBER"              , "C",    20, 00	,"NXA_COD"		, ""								}	)
AADD( aCabecAju, { "CLIENT_ID"                   , "C",    20, 00	,"NXA_CCLIEN"	, "NXA_CCLIEN||NXA_CLOJA"			}	)
AADD( aCabecAju, { "LAW_FIRM_MATTER_ID"          , " ",    20, 00	,"EXP1"			, "'0'"								}	)
AADD( aCabecAju, { "INVOICE_TOTAL"               , "F",    12, 04	,"EXP2"       , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)" } )
AADD( aCabecAju, { "BILLING_START_DATE"          , " ",    08, 00	,"EXP15"      , "''"							}	)
AADD( aCabecAju, { "BILLING_END_DATE"            , " ",    08, 00	,"EXP16"      , "''"							}	)
AADD( aCabecAju, { "INVOICE_DESCRIPTION"         , " ", 15360, 00	,"EXP3"			, "''"								}	)
AADD( aCabecAju, { "LINE_ITEM_NUMBER"            , " ",    20, 00	,"EXP4"			, "''"								}	)
AADD( aCabecAju, { "EXP/FEE/INV_ADJ_TYPE"        , " ",    02, 00	,"TIPO"			, "'IF'"							}	)
AADD( aCabecAju, { "LINE_ITEM_NUMBER_OF_UNITS"   , " ",    10, 04	,"EXP5"			, "'1'"								}	)
AADD( aCabecAju, { "LINE_ITEM_ADJUSTMENT_AMOUNT" , "N",    10, 04	,"AJUSTE"		, ""  								}	)
AADD( aCabecAju, { "LINE_ITEM_TOTAL"             , "N",    10, 04	,"AJUSTE"		, ""								}	)
AADD( aCabecAju, { "LINE_ITEM_DATE"              , "C",    08, 00	,"NXA_DTEMI"	, ""								}	)
AADD( aCabecAju, { "LINE_ITEM_TASK_CODE"         , " ",    20, 00	,"EXP7"			, "''"								}	)
AADD( aCabecAju, { "LINE_ITEM_EXPENSE_CODE"      , " ",    20, 00	,"EXP8"			, "''"								}	)
AADD( aCabecAju, { "LINE_ITEM_ACTIVITY_CODE"     , " ",    20, 00	,"EXP9"			, "''"								}	)
AADD( aCabecAju, { "TIMEKEEPER_ID"               , " ",    20, 00	,"EXP10"		, "''"								}	)
AADD( aCabecAju, { "LINE_ITEM_DESCRIPTION"       , " ", 15360, 00	,"EXP3"			, "''"								}	)
AADD( aCabecAju, { "LAW_FIRM_ID"                 , "C",    20, 00	,"NTQ_CODIGO"	, ""								}	)
AADD( aCabecAju, { "LINE_ITEM_UNIT_COST"         , "F",    10, 04	,"EXP11"      , "0"								}	) 
AADD( aCabecAju, { "TIMEKEEPER_NAME"             , " ",    30, 00	,"EXP12"		, "''"								}	)
AADD( aCabecAju, { "TIMEKEEPER_CLASSIFICATION"   , " ",    10, 00	,"EXP13"		, "''"								}	)
AADD( aCabecAju, { "CLIENT_MATTER_ID"            , " ",    20, 00	,"EXP14"        , "''"								}	)

If l1998BI //Campos do 1998BI
	If lPoNumber
		AADD( aCabecAju, { "PO_NUMBER"                   , "C",    05, 00		,"NXA_PONUMB" , ""							}	)	
	Else	
		AADD( aCabecAju, { "PO_NUMBER"                   , " ",    05, 00		,"EXP17"      , "''"							}	)
	EndIf
	AADD( aCabecAju, { "CLIENT_TAX_ID"               , "C",    20, 00		,"NXA_CGCCPF" , ""								}	)
	AADD( aCabecAju, { "MATTER_NAME"                 , " ",   255, 00		,"EXP18"      , "''"								}	)
	AADD( aCabecAju, { "INVOICE_TAX_TOTAL"           , " ",    12, 04		,"EXP19"      , "'0'"							}	)
	AADD( aCabecAju, { "INVOICE_NET_TOTAL"           , "F",    12, 04		,"EXP20"      , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)"							}	)
	If lCodISO
		AADD( aCabecAju, { "INVOICE_CURRENCY"            , "C",    03, 00		,"CTO_CODISO" , ""								}	)
	Else
		AADD( aCabecAju, { "INVOICE_CURRENCY"            , " ",    03, 00		,"EXP35" , "''"								}	)
	EndIf
	AADD( aCabecAju, { "TIMEKEEPER_LAST_NAME"        , " ",    30, 00		,"EXP21"      , "''"								}	)
	AADD( aCabecAju, { "TIMEKEEPER_FIRST_NAME"       , " ",    30, 00		,"EXP22"      , "''"								}	)
	AADD( aCabecAju, { "ACCOUNT_TYPE"                , " ",    01, 00		,"EXP23"      , "'O'"							}	)
	AADD( aCabecAju, { "LAW_FIRM_NAME"               , "C",    60, 00		,"NS7_NOME"   , ""								}	)
	AADD( aCabecAju, { "LAW_FIRM_ADDRESS_1"          , " ",    60, 00		,"EXP24"      , "NS7_END||NS7_BAIRRO"			}	)
	AADD( aCabecAju, { "LAW_FIRM_ADDRESS_2"          , " ",    60, 00		,"EXP25"      , "''"								}	)
	AADD( aCabecAju, { "LAW_FIRM_CITY"               , " ",    40, 00		,"EXP26"      , "NS7_ESTADO||NS7_CMUNIC"		}	)
	AADD( aCabecAju, { "LAW_FIRM_STATEorREGION"      , " ",    40, 00		,"EXP27"      , "NS7_ESTADO"					}	)
	AADD( aCabecAju, { "LAW_FIRM_POSTCODE"           , "C",    20, 00		,"NS7_CEP"    , ""								}	)
	AADD( aCabecAju, { "LAW_FIRM_COUNTRY"            , " ",    03, 00		,"EXP36"      , "NS7_CPAIS"						}	)
	AADD( aCabecAju, { "CLIENT_NAME"                 , "C",    60, 00		,"NXA_RAZSOC" , ""								}	)
	AADD( aCabecAju, { "CLIENT_ADDRESS_1"            , " ",    60, 00		,"EXP28"      , "NXA_LOGRAD||NXA_BAIRRO"		}	)
	AADD( aCabecAju, { "CLIENT_ADDRESS_2"            , " ",    60, 00		,"EXP29"      , "''"								}	)
	AADD( aCabecAju, { "CLIENT_CITY"                 , "C",    40, 00		,"NXA_CIDADE" , ""								}	)
	AADD( aCabecAju, { "CLIENT_STATEorREGION"        , "C",    40, 00		,"NXA_ESTADO" , ""								}	)
	AADD( aCabecAju, { "CLIENT_POSTCODE"             , "C",    20, 00		,"NXA_CEP"    , ""								}	)
	AADD( aCabecAju, { "CLIENT_COUNTRY"              , " ",    03, 00		,"EXP37"      , "NXA_CCLIEN||NXA_CLOJA"		}	)
	AADD( aCabecAju, { "LINE_ITEM_TAX_RATE"          , " ",    00, 04		,"EXP30"      , "'0'"							}	)
	AADD( aCabecAju, { "LINE_ITEM_TAX_TOTAL"         , " ",    10, 04		,"EXP31"      , "'0'"							}	)
	AADD( aCabecAju, { "LINE_ITEM_TAX_TYPE"          , " ",    20, 00		,"EXP32"      , "''"								}	)
	AADD( aCabecAju, { "INVOICE_REPORTED_TAX_TOTAL"  , " ",    12, 04		,"EXP33"      , "''"								}	)
	AADD( aCabecAju, { "INVOICE_TAX_CURRENCY"        , " ",    03, 00		,"EXP34"      , "''"								}	)
EndIf

//CABEC PARA IMPOSTOS
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 
//               Tipo = F		representa uma Formula com retorno numerico  
//               Tipo = " " 	representa uma Expressao com retorno Alfa
//
//								 CabeÁalho                       Tipo,	Tam, Deci, Campos		      Conteudo EspecÌficos
AADD( aCabecImp, { "INVOICE_DATE"                , "C",    08, 00	,"NXA_DTEMI"	, ""									}	)
AADD( aCabecImp, { "INVOICE_NUMBER"              , "C",    20, 00	,"NXA_COD"		, ""									}	)
AADD( aCabecImp, { "CLIENT_ID"                   , "C",    20, 00	,"NXA_CCLIEN"	, "NXA_CCLIEN||NXA_CLOJA"				}	)
AADD( aCabecImp, { "LAW_FIRM_MATTER_ID"          , " ",    20, 00	,"EXP1"			, "'0'"									}	)
AADD( aCabecImp, { "INVOICE_TOTAL"               , "F",    12, 04	,"EXP2"       , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)" } )
AADD( aCabecImp, { "BILLING_START_DATE"          , " ",    08, 00	,"EXP15"      , "''"								}	)
AADD( aCabecImp, { "BILLING_END_DATE"            , " ",    08, 00	,"EXP16"      , "''"								}	)
AADD( aCabecImp, { "INVOICE_DESCRIPTION"         , " ", 15360, 00	,"IMPOSTO"		, "''"									}	)
AADD( aCabecImp, { "LINE_ITEM_NUMBER"            , " ",    20, 00	,"EXP4"			, "''"									}	)
AADD( aCabecImp, { "EXP/FEE/INV_ADJ_TYPE"        , " ",    02, 00	,"TIPO"			, "'IF'"								}	)
AADD( aCabecImp, { "LINE_ITEM_NUMBER_OF_UNITS"   , " ",    10, 04	,"EXP5"			, "'1'"									}	)
AADD( aCabecImp, { "LINE_ITEM_ADJUSTMENT_AMOUNT" , "N",    10, 04	,"VALORIMP"   , ""									}	)
AADD( aCabecImp, { "LINE_ITEM_TOTAL"             , "N",    10, 04	,"VALORIMP"   , ""									}	)
AADD( aCabecImp, { "LINE_ITEM_DATE"              , "C",    08, 00	,"NXA_DTEMI"	, ""									}	)
AADD( aCabecImp, { "LINE_ITEM_TASK_CODE"         , " ",    20, 00	,"EXP7"			, "''"									}	)
AADD( aCabecImp, { "LINE_ITEM_EXPENSE_CODE"      , " ",    20, 00	,"EXP8"			, "''"									}	)
AADD( aCabecImp, { "LINE_ITEM_ACTIVITY_CODE"     , " ",    20, 00	,"EXP9"			, "''"									}	)
AADD( aCabecImp, { "TIMEKEEPER_ID"               , " ",    20, 00	,"EXP10"		, "''"									}	)
AADD( aCabecImp, { "LINE_ITEM_DESCRIPTION"       , " ", 15360, 00	,"IMPOSTO" 		, "''"									}	)
AADD( aCabecImp, { "LAW_FIRM_ID"                 , "C",    20, 00	,"NTQ_CODIGO"	, ""									}	)
AADD( aCabecImp, { "LINE_ITEM_UNIT_COST"         , " ",    10, 04	,"EXP11"      , "0"									}	) 
AADD( aCabecImp, { "TIMEKEEPER_NAME"             , " ",    30, 00	,"EXP12"		, "''"									}	)
AADD( aCabecImp, { "TIMEKEEPER_CLASSIFICATION"   , " ",    10, 00	,"EXP13"		, "''"									}	)
AADD( aCabecImp, { "CLIENT_MATTER_ID"            , " ",    20, 00	,"EXP14"        , "''"									}	)

If l1998BI //Campos do 1998BI
	If lPoNumber
		AADD( aCabecImp, { "PO_NUMBER"                   , "C",    05, 00		,"NXA_PONUMB" , ""							}	)	
	Else	
		AADD( aCabecImp, { "PO_NUMBER"                   , " ",    05, 00		,"EXP17"      , "''"							}	)
	EndIf
	AADD( aCabecImp, { "CLIENT_TAX_ID"               , "C",    20, 00		,"NXA_CGCCPF" , ""								}	)
	AADD( aCabecImp, { "MATTER_NAME"                 , " ",   255, 00		,"IMPOSTO"    , "''"								}	)
	AADD( aCabecImp, { "INVOICE_TAX_TOTAL"           , " ",    12, 04		,"EXP19"      , "'0'"							}	)
	AADD( aCabecImp, { "INVOICE_NET_TOTAL"           , "F",    12, 04		,"EXP20"      , "(NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS)"							}	)
	If lCodISO
		AADD( aCabecImp, { "INVOICE_CURRENCY"            , "C",    03, 00		,"CTO_CODISO" , ""								}	)
	Else
		AADD( aCabecImp, { "INVOICE_CURRENCY"            , " ",    03, 00		,"EXP35" , "''"								}	)
	EndIf
	AADD( aCabecImp, { "TIMEKEEPER_LAST_NAME"        , " ",    30, 00		,"EXP21"      , "''"								}	)
	AADD( aCabecImp, { "TIMEKEEPER_FIRST_NAME"       , " ",    30, 00		,"EXP22"      , "''"								}	)
	AADD( aCabecImp, { "ACCOUNT_TYPE"                , " ",    01, 00		,"EXP23"      , "'O'"							}	)
	AADD( aCabecImp, { "LAW_FIRM_NAME"               , "C",    60, 00		,"NS7_NOME"   , ""								}	)
	AADD( aCabecImp, { "LAW_FIRM_ADDRESS_1"          , " ",    60, 00		,"EXP24"      , "NS7_END||NS7_BAIRRO"			}	)
	AADD( aCabecImp, { "LAW_FIRM_ADDRESS_2"          , " ",    60, 00		,"EXP25"      , "''"								}	)
	AADD( aCabecImp, { "LAW_FIRM_CITY"               , " ",    40, 00		,"EXP26"      , "NS7_ESTADO||NS7_CMUNIC"		}	)
	AADD( aCabecImp, { "LAW_FIRM_STATEorREGION"      , " ",    40, 00		,"EXP27"      , "NS7_ESTADO"					}	)
	AADD( aCabecImp, { "LAW_FIRM_POSTCODE"           , "C",    20, 00		,"NS7_CEP"    , ""								}	)
	AADD( aCabecImp, { "LAW_FIRM_COUNTRY"            , " ",    03, 00		,"EXP36"      , "NS7_CPAIS"						}	)
	AADD( aCabecImp, { "CLIENT_NAME"                 , "C",    60, 00		,"NXA_RAZSOC" , ""								}	)
	AADD( aCabecImp, { "CLIENT_ADDRESS_1"            , " ",    60, 00		,"EXP28"      , "NXA_LOGRAD||NXA_BAIRRO"		}	)
	AADD( aCabecImp, { "CLIENT_ADDRESS_2"            , " ",    60, 00		,"EXP29"      , "''"								}	)
	AADD( aCabecImp, { "CLIENT_CITY"                 , "C",    40, 00		,"NXA_CIDADE" , ""								}	)
	AADD( aCabecImp, { "CLIENT_STATEorREGION"        , "C",    40, 00		,"NXA_ESTADO" , ""								}	)
	AADD( aCabecImp, { "CLIENT_POSTCODE"             , "C",    20, 00		,"NXA_CEP"    , ""								}	)
	AADD( aCabecImp, { "CLIENT_COUNTRY"              , " ",    03, 00		,"EXP37"      , "NXA_CCLIEN||NXA_CLOJA"		}	)
	AADD( aCabecImp, { "LINE_ITEM_TAX_RATE"          , " ",    00, 04		,"EXP30"      , "'0'"							}	)
	AADD( aCabecImp, { "LINE_ITEM_TAX_TOTAL"         , " ",    10, 04		,"EXP31"      , "'0'"							}	)
	AADD( aCabecImp, { "LINE_ITEM_TAX_TYPE"          , " ",    20, 00		,"EXP32"      , "''"								}	)
	AADD( aCabecImp, { "INVOICE_REPORTED_TAX_TOTAL"  , " ",    12, 04		,"EXP33"      , "''"								}	)
	AADD( aCabecImp, { "INVOICE_TAX_CURRENCY"        , " ",    03, 00		,"EXP34"      , "''"								}	)
EndIf

RETURN NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫FunáÑo    ≥ RunQuery ∫ Autor ≥ Luiz Enrique       ∫ Data ≥  06/03/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫DescriáÑo ≥ MOTAGEM DAS QUERY COM CAMPOS DINAMICOS.					  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ SISJURI						                              ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

Static Function RunQuery(cFat,cCodEsc,cMoeEbi,cNArq,cDArq,l1998BI)
Local nx		       := 0
Local ny          := 0
Local cQuery     := ""
Local cMsg	       := ""
Local lRet	       := .T.
Local TRAB        := ""
Local lNoData	   := .T. //Flag de verificacao de dados para geracao do arquivo
Local lArqCria   := .T. //Controla a criaÁ„o ou reabertura do arquivo
Local cQryCabec  := ""
Local cQryCorpo  := ""
Local aLog		     := {}
Local aRet		     := {.T.,aLog,0}
Local cMemolog	   := ""
Local nPosL_I_T_ := 13 // PosiÁ„o do da coluna "LINE_ITEM_TOTAL" - pos 13
Local nSomaItem  := 0  //Totaliza o campo "LINE_ITEM_TOTAL" - pos 13
Local nCount     := 0  // contador da posiÁ„o LINE_ITEM_NUMBER (Impostos, Ajuste de Acrescimo, Descontos e Arredondamento )
Local cMoeFat    := JurGetDados('NXA',1,xFilial('NXA')+ cCodEsc + cFat,'NXA_CMOEDA')
Local aPerFat    := JGetPerFT(cFat,cCodEsc )
//Por padr„o a moeda do Ebilling È a moeda da fatura
Default cMoeEbi  := cMoeFat
Default l1998BI  := .F.

IIf(l1998BI == "Sim", l1998BI := .T., l1998BI := .F.)
//Executa a montagem dos cabeÁalhos do arquivo
MontaCabec(l1998BI)

//QUERY PARA HONORARIOS
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 
//Monta colunas Dinamicas para a Query 
aCabecArq := aClone( aCabecHon )

cQuery := " select" + CRLF
cQuery += "     NUE.R_E_C_N_O_ as RECNO_NUE, NUH_CLIEBI, NUE_COD, NUE_CCLIEN, NUE_CLOJA, NUE_CCASO, NUH_CEMP, NRY_CFASE, NUR_CCAT, NUE_CMOEDA CMOEDA, " + CRLF

For nx := 1 to Len( aCabecArq )	
	cQuery += IIf( aCabecArq[ nx ][ _TIPO_ ] $ " F", aCabecArq[ nx ][ _CONTE_ ] + " AS " + aCabecArq[ nx ][ _CAMPO_ ], aCabecArq[ nx][ _CAMPO_ ] )
	If nx < Len( aCabecArq )
		cQuery += ","
	Endif
	cQuery += CRLF
Next 

cQuery += " from" + CRLF
cQuery +=     " " + RetSqlName("NXA") + " NXA (nolock)" + CRLF

cQuery +=     " inner join " + RetSqlName("NW0") + " NW0 (nolock)" + CRLF
cQuery +=         " on( NW0.NW0_FILIAL     = '" + xFilial("NW0") + "'" + CRLF
cQuery +=             " and NW0.NW0_CESCR  = NXA.NXA_CESCR" + CRLF
cQuery +=             " and NW0.NW0_CFATUR = NXA.NXA_COD" + CRLF
cQuery +=             " and NW0.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NUE") + " NUE (nolock)" + CRLF
cQuery +=         " on( NUE.NUE_FILIAL     = '" + xFilial("NUE") + "'" + CRLF
cQuery +=             " and NUE.NUE_COD    = NW0.NW0_CTS" + CRLF
cQuery +=             " and NUE.NUE_VALOR1 > 0" + CRLF
cQuery +=             " and NUE.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NVE") + " NVE (nolock)" + CRLF
cQuery +=         " on( NVE.NVE_FILIAL     = '" + xFilial("NVE") + "'" + CRLF
cQuery +=         " and NVE.NVE_CCLIEN = NUE.NUE_CCLIEN"  + CRLF
cQuery +=         " and NVE.NVE_LCLIEN = NUE.NUE_CLOJA" + CRLF
cQuery +=         " and NVE.NVE_NUMCAS = NUE.NUE_CCASO" + CRLF
cQuery +=         " and NVE.D_E_L_E_T_ = ' ' )" + CRLF


cQuery +=     " inner join " + RetSqlName("NUR") + " NUR (nolock)" + CRLF
cQuery +=         " on( NUR.NUR_FILIAL     = '" + xFilial("NUR") + "'" + CRLF
cQuery +=             " and NUR.NUR_CPART  = NUE.NUE_CPART2" + CRLF
cQuery +=             " and NUR.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("RD0") + " RD0 (nolock)" + CRLF
cQuery +=         " on( RD0.RD0_FILIAL     = '" + xFilial("RD0") + "'" + CRLF
cQuery +=             " and RD0.RD0_CODIGO = NUR.NUR_CPART" + CRLF
cQuery +=             " and RD0.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NUH") + " NUH (nolock)" + CRLF
cQuery +=         " on( NUH.NUH_FILIAL = '" + xFilial("NUH") + "'" + CRLF
cQuery +=             " and NUH.NUH_COD = NXA.NXA_CLIPG" + CRLF 
cQuery +=             " and NUH.NUH_LOJA =  NXA.NXA_LOJPG" + CRLF 
cQuery +=             " and NUH.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NRX") + " NRX (nolock)" + CRLF
cQuery +=         " on( NRX.NRX_FILIAL     = '" + xFilial("NRX") + "'" + CRLF
cQuery +=             " and NRX.NRX_COD    = NUH.NUH_CEMP" + CRLF
cQuery +=             " and NRX.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("CTO") + " CTO (nolock)" + CRLF
cQuery +=         " on( CTO.CTO_FILIAL     = '" + xFilial("CTO") + "'" + CRLF
cQuery +=             " and CTO.CTO_MOEDA = NXA.NXA_CMOEDA" + CRLF
cQuery +=             " and CTO.D_E_L_E_T_ = ' ' )" + CRLF 

cQuery +=     " left join " + RetSqlName("NTQ") + " NTQ (nolock)" + CRLF
cQuery +=         " on( NTQ.NTQ_FILIAL     = '" + xFilial("NTQ") + "'" + CRLF
cQuery +=             " and NTQ.NTQ_CEMP   = NRX.NRX_COD" + CRLF
cQuery +=             " and NTQ.NTQ_CESCR  = NXA.NXA_CESCR" + CRLF
cQuery +=             " and NTQ.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("NS7") + " NS7 (nolock)" + CRLF
cQuery +=         " on( NS7.NS7_FILIAL     = '" + xFilial("NS7") + "'" + CRLF
cQuery +=             " and NS7.NS7_COD = NTQ.NTQ_CESCR " + CRLF
cQuery +=             " and NS7.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("SYA") + " SYA (nolock)" + CRLF
cQuery +=         " on( SYA.YA_FILIAL     = '" + xFilial("SYA") + "'" + CRLF
cQuery +=             " and SYA.YA_CODGI = NXA.NXA_PAIS " + CRLF
cQuery +=             " and SYA.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("NS2") + " NS2 (nolock)" + CRLF
cQuery +=         " on( NS2.NS2_FILIAL     = '" + xFilial("NS2") + "'" + CRLF
cQuery +=             " and NS2.NS2_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NS2.NS2_CCATEJ = NUR.NUR_CCAT" + CRLF
cQuery +=             " and NS2.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("NRV") + " NRV (nolock)" + CRLF
cQuery +=         " on( NRV.NRV_FILIAL     = '" + xFilial("NRV") + "'" + CRLF
cQuery +=             " and NRV.NRV_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NRV.NRV_COD    = NS2.NS2_CCATE" + CRLF
cQuery +=             " and NRV.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("NS0") + " NS0 (nolock)" + CRLF
cQuery +=         " on( NS0.NS0_FILIAL     = '" + xFilial("NS0") + "'" + CRLF
cQuery +=             " and NS0.NS0_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NS0.NS0_CATIV  = NUE.NUE_CTAREB" + CRLF
cQuery +=             " and NS0.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("NRY") + " NRY (nolock)" + CRLF
cQuery +=         " on( NRY.NRY_FILIAL     = '" + xFilial("NRY") + "'" + CRLF
cQuery +=             " and NRY.NRY_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NRY.NRY_CFASE  = NUE.NUE_CFASE" + CRLF
cQuery +=             " and NRY.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("NRZ") + " NRZ (nolock)" + CRLF
cQuery +=         " on( NRZ.NRZ_FILIAL     = '" + xFilial("NRZ") + "'" + CRLF
cQuery +=             " and NRZ.NRZ_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NRZ.NRZ_CTAREF = NUE.NUE_CTAREF" + CRLF
cQuery +=             " and NRZ.NRZ_CFASE = NRY.NRY_COD" + CRLF
cQuery +=             " and NRZ.D_E_L_E_T_ = ' ' )" + CRLF

cQuery += " where NXA.NXA_FILIAL = '" + xFilial("NXA") + "'" + CRLF
cQuery +=     " and NXA.NXA_CESCR  = '" + cCodEsc  + "' " + CRLF
cQuery +=     " and NXA.NXA_COD    = '" + cFat + "' " + CRLF
cQuery +=     " and NXA.D_E_L_E_T_ = ' '" + CRLF
cQuery += " order by" + CRLF
cQuery +=     " NUE.NUE_DATATS, NUE.NUE_COD" + CRLF


//QOut(cQuery)
 	
cQuery := ChangeQuery( cQuery )
TRAB   := GetNextAlias()

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), (TRAB), .T., .T. )

aRet[3] := 0

If !(TRAB)->( Eof() )
	
	MsgRun( STR0011, , { || aRet := GerarArq( lArqCria, cDArq, cNArq, TRAB, cFat, cCodEsc, "H" ,alog, @nCount, cMoeFat, cMoeEbi, @nSomaItem, aPerFat) } )		//Passo 1 //"Processando Honorarios"
	(TRAB)->( DbCloseArea() )  

	lNoData	 := .F.	
	lArqCria := .F.
Endif

If !aRet[1]
	Return 	
Else
	alog 		:= aRet[2]
	nSomaItem 	+= aRet[3]
Endif

//QUERY PARA DESPESAS
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
//Monta colunas Dinamicas para a Query
aCabecArq:= aClone( aCabecDes )

cQuery := " select" + CRLF
cQuery += "     NVY.R_E_C_N_O_ as RECNO_NVY, NUH_CLIEBI, NVY_COD, NVY_CCLIEN, NVY_CLOJA, NVY_CCASO, NUH.NUH_CEMP, NUR_CCAT, NVY_CMOEDA CMOEDA, " + CRLF

For nx:= 1 to Len( aCabecArq )	
	cQuery += If( aCabecArq[ nx ][ _TIPO_ ] $ " F", aCabecArq[ nx ][ _CONTE_ ] + " AS " + aCabecArq[ nx ][ _CAMPO_ ], aCabecArq[ nx ][ _CAMPO_ ] )
	If nx < Len( aCabecArq )
		cQuery += ","
	Endif
	cQuery += CRLF
Next 

cQuery += " from" + CRLF
cQuery +=    " " + RetSqlName("NXA") + " NXA (nolock)" + CRLF

cQuery +=     " inner join " + RetSqlName("NVZ") + " NVZ (nolock)" + CRLF
cQuery +=         " on( NVZ.NVZ_FILIAL     = '" + xFilial("NVZ") + "'" + CRLF
cQuery +=             " and NVZ.NVZ_CESCR  = NXA.NXA_CESCR" + CRLF
cQuery +=             " and NVZ.NVZ_CFATUR = NXA.NXA_COD" + CRLF
cQuery +=             " and NVZ.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NVY") + " NVY (nolock)" + CRLF
cQuery +=         " on( NVY.NVY_FILIAL     = '" + xFilial("NVY") + "'" + CRLF
cQuery +=             " and NVY.NVY_COD    = NVZ.NVZ_CDESP" + CRLF
cQuery +=             " and NVY.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NVE") + " NVE (nolock)" + CRLF
cQuery +=         " on( NVE.NVE_FILIAL     = '" + xFilial("NVE") + "'" + CRLF
cQuery +=         " and NVE.NVE_CCLIEN = NVY.NVY_CCLIEN"  + CRLF
cQuery +=         " and NVE.NVE_LCLIEN = NVY.NVY_CLOJA" + CRLF
cQuery +=         " and NVE.NVE_NUMCAS = NVY.NVY_CCASO" + CRLF
cQuery +=         " and NVE.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NUR") + " NUR (nolock)" + CRLF
cQuery +=         " on( NUR.NUR_FILIAL     = '" + xFilial("NUR") + "'" + CRLF
cQuery +=             " and NUR.NUR_CPART  = NVY.NVY_CPART" + CRLF
cQuery +=             " and NUR.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("RD0") + " RD0 (nolock)" + CRLF
cQuery +=         " on( RD0.RD0_FILIAL     = '" + xFilial("RD0") + "'" + CRLF
cQuery +=             " and RD0.RD0_CODIGO = NUR.NUR_CPART" + CRLF
cQuery +=             " and RD0.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NUH") + " NUH (nolock)" + CRLF
cQuery +=         " on( NUH.NUH_FILIAL = '" + xFilial("NUH") + "'" + CRLF
cQuery +=             " and NUH.NUH_COD = NXA.NXA_CLIPG" + CRLF 
cQuery +=             " and NUH.NUH_LOJA =  NXA.NXA_LOJPG" + CRLF 
cQuery +=             " and NUH.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " inner join " + RetSqlName("NRX") + " NRX (nolock)" + CRLF
cQuery +=         " on( NRX.NRX_FILIAL     = '" + xFilial("NRX") + "'" + CRLF
cQuery +=             " and NRX.NRX_COD    = NUH.NUH_CEMP" + CRLF
cQuery +=             " and NRX.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("CTO") + " CTO (nolock)" + CRLF
cQuery +=         " on( CTO.CTO_FILIAL     = '" + xFilial("CTO") + "'" + CRLF
cQuery +=             " and CTO.CTO_MOEDA = NXA.NXA_CMOEDA" + CRLF
cQuery +=             " and CTO.D_E_L_E_T_ = ' ' )" + CRLF 

cQuery +=      " left join " + RetSqlName("NTQ") + " NTQ (nolock)" + CRLF
cQuery +=         " on( NTQ.NTQ_FILIAL     = '" + xFilial("NTQ") + "'" + CRLF
cQuery +=             " and NTQ.NTQ_CEMP   = NRX.NRX_COD" + CRLF
cQuery +=             " and NTQ.NTQ_CESCR  = NXA.NXA_CESCR" + CRLF
cQuery +=             " and NTQ.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("NS7") + " NS7 (nolock)" + CRLF
cQuery +=         " on( NS7.NS7_FILIAL     = '" + xFilial("NS7") + "'" + CRLF
cQuery +=             " and NS7.NS7_COD = NTQ.NTQ_CESCR " + CRLF
cQuery +=             " and NS7.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("SYA") + " SYA (nolock)" + CRLF
cQuery +=         " on( SYA.YA_FILIAL     = '" + xFilial("SYA") + "'" + CRLF
cQuery +=             " and SYA.YA_CODGI = NXA.NXA_PAIS " + CRLF
cQuery +=             " and SYA.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " left join " + RetSqlName("NS2") + " NS2 (nolock)" + CRLF
cQuery +=         " on( NS2.NS2_FILIAL     = '" + xFilial("NS2") + "'" + CRLF
cQuery +=             " and NS2.NS2_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NS2.NS2_CCATEJ = NUR.NUR_CCAT" + CRLF
cQuery +=             " and NS2.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " left join " + RetSqlName("NRV") + " NRV (nolock)" + CRLF
cQuery +=         " on( NRV.NRV_FILIAL     = '" + xFilial("NRV") + "'" + CRLF
cQuery +=             " and NRV.NRV_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NRV.NRV_COD    = NS2.NS2_CCATE" + CRLF
cQuery +=             " and NRV.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " left join " + RetSqlName("NS4") + " NS4 (nolock)" + CRLF
cQuery +=         " on( NS4.NS4_FILIAL     = '" + xFilial("NS4") + "'" + CRLF
cQuery +=             " and NS4.NS4_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NS4.NS4_CDESPJ = NVY.NVY_CTPDSP" + CRLF
cQuery +=             " and NS4.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " left join " + RetSqlName("NS3") + " NS3 (nolock)" + CRLF
cQuery +=         " on( NS3.NS3_FILIAL     = '" + xFilial("NS3") + "'" + CRLF
cQuery +=             " and NS3.NS3_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NS3.NS3_COD    = NS4.NS4_CDESP" + CRLF
cQuery +=             " and NS3.D_E_L_E_T_ = ' ' )" + CRLF

cQuery += " where NXA.NXA_FILIAL = '" + xFilial("NXA") + "'" + CRLF
cQuery +=     " and NXA.NXA_CESCR  = '" + cCodEsc + "' " + CRLF
cQuery +=     " and NXA.NXA_COD    = '" + cFat + "' " + CRLF
cQuery +=     " and NXA.D_E_L_E_T_ = ' '" + CRLF
cQuery += " order by" + CRLF
cQuery +=     " NVY.NVY_DATA, NVY.NVY_COD" + CRLF

//QOut(cQuery)
 	
cQuery := ChangeQuery( cQuery )

TRAB := GetNextAlias()

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), (TRAB), .T., .T. )
aRet[3] := 0
If !(TRAB)->( Eof() )
	MsgRun( STR0013, , { || aRet := GerarArq(lArqCria, cDArq, cNArq, TRAB, cFat, cCodEsc, "D" ,alog, @nCount, cMoeFat, cMoeEbi, @nSomaItem, aPerFat) } )		//Passo 2 //"Processando Despesas"

	(TRAB)->(DbCloseArea())

	lNoData	 := .F.
	lArqCria := .F.
	
Endif

If !aRet[1]
	Return 	
Else
	alog 		:= aRet[2]
	nSomaItem 	+= aRet[3]
Endif

//QUERY PARA LAN«AMENTOS TABELADOS
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
//Monta colunas Dinamicas para a Query
aCabecArq:= aClone( aCabecTab )

cQuery := " select" + CRLF
cQuery += "     NV4.R_E_C_N_O_ as RECNO_NV4, NUH_CLIEBI, NV4_COD, NV4_CCLIEN, NV4_CLOJA, NV4_CCASO, NUH_CEMP, NUR_CCAT, NV4_CMOEH CMOEDA, " + CRLF

For nx:= 1 to Len( aCabecArq )	
	cQuery += If( aCabecArq[ nx ][ _TIPO_ ] $ " F", aCabecArq[ nx ][ _CONTE_ ] + " AS " + aCabecArq[ nx ][ _CAMPO_ ], aCabecArq[ nx ][ _CAMPO_ ] )
	If nx < Len( aCabecArq )
		cQuery += ","
	Endif
	cQuery += CRLF
Next 

cQuery += " from" + CRLF
cQuery +=     " " + RetSqlName("NXA") + " NXA (nolock)" + CRLF

cQuery +=     " inner join " + RetSqlName("NW4") + " NW4 (nolock)" + CRLF
cQuery +=         " on( NW4.NW4_FILIAL     = '" + xFilial("NW4") + "'" + CRLF
cQuery +=             " and NW4.NW4_CESCR  = NXA.NXA_CESCR" + CRLF
cQuery +=             " and NW4.NW4_CFATUR = NXA.NXA_COD" + CRLF
cQuery +=             " and NW4.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NV4") + " NV4 (nolock)" + CRLF
cQuery +=         " on( NV4.NV4_FILIAL     = '" + xFilial("NV4") + "'" + CRLF
cQuery +=             " and NV4.NV4_COD    = NW4.NW4_CLTAB" + CRLF
cQuery +=             " and NV4.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NVE") + " NVE (nolock)" + CRLF
cQuery +=         " on( NVE.NVE_FILIAL     = '" + xFilial("NVE") + "'" + CRLF
cQuery +=         " and NVE.NVE_CCLIEN = NV4.NV4_CCLIEN"  + CRLF
cQuery +=         " and NVE.NVE_LCLIEN = NV4.NV4_CLOJA" + CRLF
cQuery +=         " and NVE.NVE_NUMCAS = NV4.NV4_CCASO" + CRLF
cQuery +=         " and NVE.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NUR") + " NUR (nolock)" + CRLF
cQuery +=         " on( NUR.NUR_FILIAL     = '" + xFilial("NUR") + "'" + CRLF
cQuery +=             " and NUR.NUR_CPART  = NV4.NV4_CPART" + CRLF
cQuery +=             " and NUR.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("RD0") + " RD0 (nolock)" + CRLF
cQuery +=         " on( RD0.RD0_FILIAL     = '" + xFilial("RD0") + "'" + CRLF
cQuery +=             " and RD0.RD0_CODIGO = NUR.NUR_CPART" + CRLF
cQuery +=             " and RD0.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("NUH") + " NUH (nolock)" + CRLF
cQuery +=         " on( NUH.NUH_FILIAL = '" + xFilial("NUH") + "'" + CRLF
cQuery +=             " and NUH.NUH_COD = NXA.NXA_CLIPG" + CRLF 
cQuery +=             " and NUH.NUH_LOJA =  NXA.NXA_LOJPG" + CRLF 
cQuery +=             " and NUH.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " inner join " + RetSqlName("NRX") + " NRX (nolock)" + CRLF
cQuery +=         " on( NRX.NRX_FILIAL     = '" + xFilial("NRX") + "'" + CRLF
cQuery +=             " and NRX.NRX_COD    = NUH.NUH_CEMP" + CRLF
cQuery +=             " and NRX.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " inner join " + RetSqlName("CTO") + " CTO (nolock)" + CRLF
cQuery +=         " on( CTO.CTO_FILIAL     = '" + xFilial("CTO") + "'" + CRLF
cQuery +=             " and CTO.CTO_MOEDA = NXA.NXA_CMOEDA" + CRLF
cQuery +=             " and CTO.D_E_L_E_T_ = ' ' )" + CRLF 

cQuery +=      " left join " + RetSqlName("NTQ") + " NTQ (nolock)" + CRLF
cQuery +=         " on( NTQ.NTQ_FILIAL     = '" + xFilial("NTQ") + "'" + CRLF
cQuery +=             " and NTQ.NTQ_CEMP   = NRX.NRX_COD" + CRLF
cQuery +=             " and NTQ.NTQ_CESCR  = NXA.NXA_CESCR" + CRLF
cQuery +=             " and NTQ.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("NS7") + " NS7 (nolock)" + CRLF
cQuery +=         " on( NS7.NS7_FILIAL     = '" + xFilial("NS7") + "'" + CRLF
cQuery +=             " and NS7.NS7_COD = NTQ.NTQ_CESCR " + CRLF
cQuery +=             " and NS7.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=     " left join " + RetSqlName("SYA") + " SYA (nolock)" + CRLF
cQuery +=         " on( SYA.YA_FILIAL     = '" + xFilial("SYA") + "'" + CRLF
cQuery +=             " and SYA.YA_CODGI = NXA.NXA_PAIS " + CRLF
cQuery +=             " and SYA.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " left join " + RetSqlName("NS2") + " NS2 (nolock)" + CRLF
cQuery +=         " on( NS2.NS2_FILIAL     = '" + xFilial("NS2") + "'" + CRLF
cQuery +=             " and NS2.NS2_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NS2.NS2_CCATEJ = NUR.NUR_CCAT" + CRLF
cQuery +=             " and NS2.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " left join " + RetSqlName("NRV") + " NRV (nolock)" + CRLF
cQuery +=         " on( NRV.NRV_FILIAL     = '" + xFilial("NRV") + "'" + CRLF
cQuery +=             " and NRV.NRV_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NRV.NRV_COD    = NS2.NS2_CCATE" + CRLF
cQuery +=             " and NRV.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " left join " + RetSqlName("NXO") + " NXO (nolock)" + CRLF
cQuery +=         " on( NXO.NXO_FILIAL     = '" + xFilial("NXO") + "'" + CRLF
cQuery +=             " and NXO.NXO_CDOC   = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NXO.NXO_CSRVTJ = NV4.NV4_CTPSRV" + CRLF
cQuery +=             " and NXO.D_E_L_E_T_ = ' ' )" + CRLF

cQuery +=      " left join " + RetSqlName("NXN") + " NXN (nolock)" + CRLF
cQuery +=         " on( NXN.NXN_FILIAL   = '" + xFilial("NXN") + "'" + CRLF
cQuery +=             " and NXN.NXN_CDOC = NRX.NRX_CDOC" + CRLF
cQuery +=             " and NXN.NXN_COD  = NXO.NXO_CSRVTB" + CRLF
cQuery +=             " and NXN.D_E_L_E_T_ = ' ' )" + CRLF

cQuery += " where NXA.NXA_FILIAL = '" + xFilial("NXA") + "'" + CRLF
cQuery +=     " and NXA.NXA_CESCR  = '" + cCodEsc + "' " + CRLF
cQuery +=     " and NXA.NXA_COD    = '" + cFat + "' " + CRLF
cQuery += "     and NXA.D_E_L_E_T_ = ' '" + CRLF
cQuery += " order by" + CRLF
cQuery +=     " NV4.NV4_DTLANC, NV4.NV4_COD" + CRLF

//QOut(cQuery)
 	
cQuery := ChangeQuery( cQuery )

TRAB := GetNextAlias()

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), (TRAB), .T., .T. )
aRet[3]		:= 0
If !(TRAB)->( Eof() )
	
	MsgRun( STR0023, , { || aRet := GerarArq(lArqCria, cDArq, cNArq, TRAB, cFat, cCodEsc, "T" ,alog, @nCount, cMoeFat, cMoeEbi, @nSomaItem, aPerFat) } )		//Passo 2 //"Processando Despesas"
	
	(TRAB)->(DbCloseArea())
	
	lNoData	 := .F.
	lArqCria := .F.
	
Endif

If !aRet[1]
	Return 	
Else
	alog 		:= aRet[2]
	nSomaItem 	+= aRet[3]
Endif

//QUERY PARA DESCONTO OU ACR…CIMO NA FATURA
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 
//Monta colunas Dinamicas para a Query 
aCabecArq := aClone( aCabecAju )

cQryCabec := " select" + CRLF
cQryCabec += "     NXA.R_E_C_N_O_ as RECNO_NXA, NUH_CLIEBI, " + CRLF

For nx := 1 to Len( aCabecArq )
	If Upper(aCabecArq[ nx ][ _CAMPO_ ]) <> "AJUSTE"
		cQryCabec += IIf( aCabecArq[ nx ][ _TIPO_ ] $ " F", aCabecArq[ nx ][ _CONTE_ ] + " AS " + aCabecArq[ nx ][ _CAMPO_ ], aCabecArq[ nx][ _CAMPO_ ] )
		If nx < Len( aCabecArq )
			cQryCabec += ","
		Endif
		cQryCabec += CRLF
	EndIf
Next

cQryCorpo := " FROM " + CRLF
cQryCorpo += " " + RetSqlName("NXA") + " NXA (nolock)" + CRLF
cQryCorpo += " INNER JOIN " + RetSqlName("RD0") + " RD0 (NOLOCK)" + CRLF
cQryCorpo +=    " ON (RD0.RD0_FILIAL = '" + xFilial("RD0") + "' " + CRLF
cQryCorpo +=    " AND RD0.RD0_CODIGO = NXA.NXA_CPART " + CRLF
cQryCorpo +=    " AND RD0.D_E_L_E_T_ = ' ' ) " + CRLF
cQryCorpo += " INNER JOIN " + RetSqlName("NUH") + " NUH (NOLOCK) " + CRLF
cQryCorpo +=    " ON (NUH.NUH_FILIAL = '" + xFilial("NUH") + "' " + CRLF
cQryCorpo +=    " AND NUH.NUH_COD    = NXA.NXA_CLIPG " + CRLF
cQryCorpo +=    " AND NUH.NUH_LOJA   = NXA.NXA_LOJPG " + CRLF
cQryCorpo +=    " AND NUH.D_E_L_E_T_ = ' ' ) " + CRLF
cQryCorpo += " INNER JOIN " + RetSqlName("NRX") + " NRX (NOLOCK) " + CRLF
cQryCorpo +=     " ON (NRX.NRX_FILIAL = '" + xFilial("NRX") + "' " + CRLF
cQryCorpo +=     " AND NRX.NRX_COD    = NUH.NUH_CEMP " + CRLF
cQryCorpo +=     " AND NRX.D_E_L_E_T_ = ' ' ) " + CRLF
cQryCorpo += " INNER JOIN " + RetSqlName("CTO") + " CTO (nolock)" + CRLF
cQryCorpo +=     " ON( CTO.CTO_FILIAL     = '" + xFilial("CTO") + "'" + CRLF
cQryCorpo +=     " AND CTO.CTO_MOEDA = NXA.NXA_CMOEDA" + CRLF
cQryCorpo +=     " AND CTO.D_E_L_E_T_ = ' ' )" + CRLF 
cQryCorpo += " INNER JOIN " + RetSqlName("NTQ") + " NTQ (NOLOCK) " + CRLF
cQryCorpo +=     " ON (NTQ.NTQ_FILIAL = '" + xFilial("NTQ") + "' " + CRLF
cQryCorpo +=     " AND NTQ.NTQ_CEMP   = NRX.NRX_COD " + CRLF
cQryCorpo +=     " AND NTQ.NTQ_CESCR  = NXA.NXA_CESCR " + CRLF
cQryCorpo +=     " AND NTQ.D_E_L_E_T_ = ' ' ) " + CRLF
cQryCorpo += " LEFT JOIN " + RetSqlName("NS7") + " NS7 (nolock)" + CRLF
cQryCorpo +=     " ON( NS7.NS7_FILIAL     = '" + xFilial("NS7") + "'" + CRLF
cQryCorpo +=     " AND NS7.NS7_COD = NTQ.NTQ_CESCR " + CRLF
cQryCorpo +=     " AND NS7.D_E_L_E_T_ = ' ' )" + CRLF
cQryCorpo += " LEFT JOIN " + RetSqlName("SYA") + " SYA (nolock)" + CRLF
cQryCorpo +=     " ON( SYA.YA_FILIAL     = '" + xFilial("SYA") + "'" + CRLF
cQryCorpo +=     " AND SYA.YA_CODGI = NXA.NXA_PAIS " + CRLF
cQryCorpo +=     " AND SYA.D_E_L_E_T_ = ' ' )" + CRLF

cQryCorpo += " where NXA.NXA_FILIAL = '" + xFilial("NXA") + "'" + CRLF
cQryCorpo +=     " and NXA.NXA_CESCR  = '" + cCodEsc + "' " + CRLF
cQryCorpo +=     " and NXA.NXA_COD    = '" + cFat + "' " + CRLF
cQryCorpo += " and NXA.D_E_L_E_T_ = ' '" + CRLF

cQuery := cQryCabec + CRLF + ", NXA_VLACRE AS AJUSTE "                + cQryCorpo + " AND NXA.NXA_VLACRE > 0 " + CRLF
cQuery += "UNION ALL" + CRLF
cQuery += cQryCabec + CRLF + ", -(NXA_VLDESC) AS AJUSTE " + cQryCorpo + " AND NXA.NXA_VLDESC > 0 " + CRLF


//QOut(cQuery)
 	
cQuery := ChangeQuery( cQuery )
TRAB   := GetNextAlias()

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), (TRAB), .T., .T. )
aRet[3]		:= 0
If !(TRAB)->( Eof() )
	
	MsgRun( STR0022, , { || aRet := GerarArq( lArqCria, cDArq, cNArq, TRAB, cFat, cCodEsc, "A", aLog, @nCount, cMoeFat, cMoeEbi, @nSomaItem, aPerFat) } )		//Passo 1 //"Processando Ajuste"
	(TRAB)->( DbCloseArea() )  

	lNoData	 := .F.	
	lArqCria := .F.
endif

If !aRet[1]
	Return 	
Else
	alog 		:= aRet[2]
	nSomaItem 	+= aRet[3]
Endif

//QUERY PARA IMPOSTOS
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ 
//Monta colunas Dinamicas para a Query 
aCabecArq := aClone( aCabecImp )

cQryCabec := " select" + CRLF
cQryCabec += "     NXA.R_E_C_N_O_ as RECNO_NXA, NUH_CLIEBI, " + CRLF

For nx := 1 to Len( aCabecArq )
	If Upper(aCabecArq[ nx ][ _CAMPO_ ]) <> "IMPOSTO" .And. Upper(aCabecArq[ nx ][ _CAMPO_ ]) <> "VALORIMP"
		cQryCabec += IIf( aCabecArq[ nx ][ _TIPO_ ] $ " F", aCabecArq[ nx ][ _CONTE_ ] + " AS " + aCabecArq[ nx ][ _CAMPO_ ], aCabecArq[ nx][ _CAMPO_ ] )
		If nx < Len( aCabecArq )
			cQryCabec += ","
		Endif
		cQryCabec += CRLF
	EndIf
Next

cQryCorpo := " FROM " + CRLF
cQryCorpo +=      " " + RetSqlName("NXA") + " NXA (nolock)" + CRLF
cQryCorpo += " INNER JOIN " + RetSqlName("RD0") + " RD0 (NOLOCK)" + CRLF
cQryCorpo +=    " ON (RD0.RD0_FILIAL = '" + xFilial("RD0") + "' " + CRLF
cQryCorpo +=    " AND RD0.RD0_CODIGO = NXA.NXA_CPART " + CRLF
cQryCorpo +=    " AND RD0.D_E_L_E_T_ = ' ' ) " + CRLF
cQryCorpo += " INNER JOIN " + RetSqlName("NUH") + " NUH (NOLOCK) " + CRLF
cQryCorpo +=       " ON (NUH.NUH_FILIAL = '" + xFilial("NUH") + "' " + CRLF
cQryCorpo +=       " AND NUH.NUH_COD    = NXA.NXA_CLIPG " + CRLF
cQryCorpo +=       " AND NUH.NUH_LOJA   = NXA.NXA_LOJPG " + CRLF
cQryCorpo +=       " AND NUH.D_E_L_E_T_ = ' ' ) " + CRLF
cQryCorpo += " INNER JOIN " + RetSqlName("NRX") + " NRX (NOLOCK) " + CRLF
cQryCorpo +=       " ON (NRX.NRX_FILIAL = '" + xFilial("NRX") + "' " + CRLF
cQryCorpo +=       " AND NRX.NRX_COD    = NUH.NUH_CEMP " + CRLF
cQryCorpo +=       " AND NRX.D_E_L_E_T_ = ' ' ) " + CRLF
cQryCorpo += " INNER JOIN " + RetSqlName("CTO") + " CTO (nolock)" + CRLF
cQryCorpo +=       " ON ( CTO.CTO_FILIAL     = '" + xFilial("CTO") + "'" + CRLF
cQryCorpo +=       " AND CTO.CTO_MOEDA = NXA.NXA_CMOEDA" + CRLF
cQryCorpo +=       " AND CTO.D_E_L_E_T_ = ' ' )" + CRLF 
cQryCorpo += " INNER JOIN " + RetSqlName("NTQ") + " NTQ (NOLOCK) " + CRLF
cQryCorpo +=       " ON (NTQ.NTQ_FILIAL = '" + xFilial("NTQ") + "' " + CRLF
cQryCorpo +=       " AND NTQ.NTQ_CEMP   = NRX.NRX_COD " + CRLF
cQryCorpo +=       " AND NTQ.NTQ_CESCR  = NXA.NXA_CESCR " + CRLF
cQryCorpo +=       " AND NTQ.D_E_L_E_T_ = ' ' ) " + CRLF
cQryCorpo += " LEFT JOIN " + RetSqlName("NS7") + " NS7 (nolock)" + CRLF
cQryCorpo +=       " ON( NS7.NS7_FILIAL     = '" + xFilial("NS7") + "'" + CRLF
cQryCorpo +=       " AND NS7.NS7_COD = NTQ.NTQ_CESCR " + CRLF
cQryCorpo +=       " AND NS7.D_E_L_E_T_ = ' ' )" + CRLF
cQryCorpo += " LEFT JOIN " + RetSqlName("SYA") + " SYA (nolock)" + CRLF
cQryCorpo +=       " ON( SYA.YA_FILIAL     = '" + xFilial("SYA") + "'" + CRLF
cQryCorpo +=       " AND SYA.YA_CODGI = NXA.NXA_PAIS " + CRLF
cQryCorpo +=       " AND SYA.D_E_L_E_T_ = ' ' )" + CRLF

cQryCorpo += " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") + "'" + CRLF
cQryCorpo +=     " AND NXA.NXA_CESCR  = '" + cCodEsc + "' " + CRLF
cQryCorpo +=     " AND NXA.NXA_COD    = '" + cFat + "' " + CRLF
cQryCorpo += " and NXA.D_E_L_E_T_ = ' '" + CRLF

cQuery := cQryCabec + CRLF + ", -(NXA_IRRF) AS VALORIMP, 'IRRF' AS IMPOSTO " + cQryCorpo + " AND NXA.NXA_IRRF > 0 " + CRLF
cQuery += "UNION ALL" + CRLF
cQuery += cQryCabec + CRLF + ", -(NXA_PIS) AS VALORIMP, 'PIS' AS IMPOSTO " + cQryCorpo + " AND NXA.NXA_PIS > 0 " + CRLF
cQuery += "UNION ALL" + CRLF
cQuery += cQryCabec + CRLF + ", -(NXA_COFINS) AS VALORIMP, 'COFINS' AS IMPOSTO " + cQryCorpo + " AND NXA.NXA_COFINS > 0 " + CRLF
cQuery += "UNION ALL" + CRLF
cQuery += cQryCabec + CRLF + ", -(NXA_CSLL) AS VALORIMP, 'CSLL' AS IMPOSTO " + cQryCorpo + " AND NXA.NXA_CSLL > 0 " + CRLF
cQuery += "UNION ALL" + CRLF
cQuery += cQryCabec + CRLF + ", -(NXA_INSS) AS VALORIMP, 'INSS' AS IMPOSTO " + cQryCorpo + " AND NXA.NXA_INSS > 0 " + CRLF
cQuery += "UNION ALL" + CRLF
cQuery += cQryCabec + CRLF + ", -(NXA_ISS) AS VALORIMP, 'ISS' AS IMPOSTO " + cQryCorpo + " AND NXA.NXA_ISS > 0 " + CRLF

//QOut(cQuery)
 	
cQuery := ChangeQuery( cQuery )
TRAB   := GetNextAlias()

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), (TRAB), .T., .T. )
aRet[3]		:= 0
If !(TRAB)->( Eof() )
	
	MsgRun( STR0023, , { || aRet := GerarArq( lArqCria, cDArq, cNArq, TRAB, cFat, cCodEsc, "I", aLog, @nCount, cMoeFat, cMoeEbi, @nSomaItem, aPerFat) } )		//Passo 1 //"Processando Impostos"
	(TRAB)->( DbCloseArea() )  

	lNoData	 := .F.	
	lArqCria := .F.
endif

If lNoData
	MsgStop( STR0012 )	 //"N„o foram encontrados dados para geraÁ„o do arquivo."
Else
	alog 		:= aRet[2]
	nSomaItem 	+= aRet[3]
	
	//QUERY PARA AJUSTAR AS DIFEREN«AS DE ARREDONDAMENTO
	//Monta colunas Dinamicas para a Query 
	aCabecArq := aClone( aCabecAju )
	
	cQryCabec := " select" + CRLF
	cQryCabec += "     NXA.R_E_C_N_O_ as RECNO_NXA, NUH_CLIEBI, " + CRLF
	
	For nx := 1 to Len( aCabecArq )
		If Upper(aCabecArq[ nx ][ _CAMPO_ ]) <> "AJUSTE"
			cQryCabec += IIf( aCabecArq[ nx ][ _TIPO_ ] $ " F", aCabecArq[ nx ][ _CONTE_ ] + " AS " + aCabecArq[ nx ][ _CAMPO_ ], aCabecArq[ nx][ _CAMPO_ ] )
			If nx < Len( aCabecArq )
				cQryCabec += ","
			Endif
			cQryCabec += CRLF
		EndIf
	Next
	
	cQryCorpo := " FROM " + CRLF
	cQryCorpo += " " + RetSqlName("NXA") + " NXA (nolock)" + CRLF
	cQryCorpo += " INNER JOIN " + RetSqlName("RD0") + " RD0 (NOLOCK)" + CRLF
	cQryCorpo +=    " ON (RD0.RD0_FILIAL = '" + xFilial("RD0") + "' " + CRLF
	cQryCorpo +=    " AND RD0.RD0_CODIGO = NXA.NXA_CPART " + CRLF
	cQryCorpo +=    " AND RD0.D_E_L_E_T_ = ' ' ) " + CRLF
	cQryCorpo += " INNER JOIN " + RetSqlName("NUH") + " NUH (NOLOCK) " + CRLF
	cQryCorpo +=    " ON (NUH.NUH_FILIAL = '" + xFilial("NUH") + "' " + CRLF
	cQryCorpo +=    " AND NUH.NUH_COD    = NXA.NXA_CLIPG " + CRLF
	cQryCorpo +=    " AND NUH.NUH_LOJA   = NXA.NXA_LOJPG " + CRLF
	cQryCorpo +=    " AND NUH.D_E_L_E_T_ = ' ' ) " + CRLF
	cQryCorpo += " INNER JOIN " + RetSqlName("NRX") + " NRX (NOLOCK) " + CRLF
	cQryCorpo +=     " ON (NRX.NRX_FILIAL = '" + xFilial("NRX") + "' " + CRLF
	cQryCorpo +=     " AND NRX.NRX_COD    = NUH.NUH_CEMP " + CRLF
	cQryCorpo +=     " AND NRX.D_E_L_E_T_ = ' ' ) " + CRLF
	cQryCorpo += " INNER JOIN " + RetSqlName("CTO") + " CTO (nolock)" + CRLF
	cQryCorpo +=       " ON ( CTO.CTO_FILIAL     = '" + xFilial("CTO") + "'" + CRLF
	cQryCorpo +=       " AND CTO.CTO_MOEDA = NXA.NXA_CMOEDA" + CRLF
	cQryCorpo +=       " AND CTO.D_E_L_E_T_ = ' ' )" + CRLF 
	cQryCorpo += " INNER JOIN " + RetSqlName("NTQ") + " NTQ (NOLOCK) " + CRLF
	cQryCorpo +=     " ON (NTQ.NTQ_FILIAL = '" + xFilial("NTQ") + "' " + CRLF
	cQryCorpo +=     " AND NTQ.NTQ_CEMP   = NRX.NRX_COD " + CRLF
	cQryCorpo +=     " AND NTQ.NTQ_CESCR  = NXA.NXA_CESCR " + CRLF
	cQryCorpo +=     " AND NTQ.D_E_L_E_T_ = ' ' ) " + CRLF
	cQryCorpo += " LEFT JOIN " + RetSqlName("NS7") + " NS7 (nolock)" + CRLF
	cQryCorpo +=       " ON( NS7.NS7_FILIAL     = '" + xFilial("NS7") + "'" + CRLF
	cQryCorpo +=       " AND NS7.NS7_COD = NTQ.NTQ_CESCR " + CRLF
	cQryCorpo +=       " AND NS7.D_E_L_E_T_ = ' ' )" + CRLF
	cQryCorpo += " LEFT JOIN " + RetSqlName("SYA") + " SYA (nolock)" + CRLF
	cQryCorpo +=       " ON( SYA.YA_FILIAL     = '" + xFilial("SYA") + "'" + CRLF
	cQryCorpo +=       " AND SYA.YA_CODGI = NXA.NXA_PAIS " + CRLF
	cQryCorpo +=       " AND SYA.D_E_L_E_T_ = ' ' )" + CRLF
	cQryCorpo += " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") + "'" + CRLF
	cQryCorpo +=     " AND NXA.NXA_CESCR  = '" + cCodEsc + "' " + CRLF
	cQryCorpo +=     " AND NXA.NXA_COD    = '" + cFat + "' " + CRLF
	cQryCorpo += " and NXA.D_E_L_E_T_ = ' '" + CRLF

	cQuery := cQryCabec + CRLF + ", (NXA_VLFATH-NXA_VLDESC+NXA_VLFATD+NXA_VLACRE-NXA_IRRF-NXA_PIS-NXA_COFINS-NXA_CSLL-NXA_INSS-NXA_ISS) AS AJUSTE " + cQryCorpo + CRLF
	 	
	cQuery := ChangeQuery( cQuery )
	TRAB   := GetNextAlias()
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), (TRAB), .T., .T. )
	aRet[3]		:= 0
	If !(TRAB)->( Eof() ) 
		                  
		MsgRun( STR0022, , { || aRet := GerarArq( lArqCria, cDArq, cNArq, TRAB, cFat, cCodEsc, "R", aLog, @nCount, cMoeFat, cMoeEbi, @nSomaItem, aPerFat) } )		//Passo 1 //"Processando Ajuste"
		(TRAB)->( DbCloseArea() )  
	
		lNoData	 := .F.	
		lArqCria := .F.
	EndIf
	If !aRet[1]
		Return
	Else
		alog 		:= aRet[2]
		nSomaItem 	+= aRet[3]
	EndIf

//////////////
	For nx := 1 to len(aLog)
		For ny := 1 to len(aLog[nx])
			cMemolog += aLog[nx][ny][2] + CRLF
		Next ny
	Next nx
	
	If !Empty(cMemolog)
		cFat := "'"+cCodEsc+cFat+"'"
		cMemolog := STR0025 +Alltrim(cDArq)+Alltrim(cNArq)+".txt"+ STR0024 +cFat+ STR0026 + CRLF + CRLF + cMemolog //"O Arquivo " ## " da fatura " ### " foi gerado com as seguintes inconsistÍncias:"
		JurErrLog(cMemolog, STR0001 ) //"GeraÁ„o de Arquivo Texto LEDES1998B"
	Else
		MsgInfo( STR0014, STR0015 )  //"Arquivo processado com sucesso." ## "Arquivo Gerado"
	EndIf
//////////////
EndIf
			
Return NIL

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫FunáÑo    ≥ GerarArq ∫ Autor ≥ Luiz Enrique       ∫ Data ≥  06/03/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫DescriáÑo ≥ GERACAO DO ARQUIVO TEXTO.              					  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ SISJURI						                              ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

Static Function GerarArq( lArqCria, cPath, cNome, TRAB, cFat, cCodEsc, cTipo, aLog, nCount, cMoeFat, cMoeEbi, nSomaItem, aPerFat)
Local nx         := 0
Local ctxtCabec  := ""
Local cDetalhe   := ""
Local VALOR      := Nil
Local lRet       := .T.
Local cSigla     := ""
Local cNomePart  := ""
Local nVtot      := 0
Local nPosL_I_T_ := 13
Local nTamEndEsc := TamSx3("NS7_END")[1]
Local nTamEndCli := TamSx3("NXA_LOGRAD")[1]
Local aValor     := {}
Local dEmiFat    := JurGetDados('NXA',1,xFilial('NXA')+ cCodEsc + cFat, 'NXA_DTEMI')
Local lGrava     := .T. //vari·vel de controle para gravar

Default alog     := {}
Default nCount   := 0

If lArqCria //ARQUIVO TEXTO AINDA NAO FOI CRIADO, NECESSITA INICIALIZA-LO
	
	If Empty( cPath )
		MsgInfo( STR0020, STR0007 )  //"Informe o caminho onde deseja gravar o arquivo!" "###"Atencao"
		Return {.F.,{}}
	Endif
	
	cPathArq := AllTrim( cPath ) + Alltrim ( cNome ) + ".txt"
	
	// Verifica se o Arquivo ja existe
	If File( cPathArq )
		If ! MSGYESNO( STR0016, STR0007 )	 //"Ja existe um arquivo com este nome. Deseja sobrepor ?"###"Atencao"
			Return {.F.,{}}
		Else
			FErase( cPathArq )
		Endif
	Endif
	
	nHandle := FCREATE( cPathArq, 0 )
	
	If ! FERROR() == 0
		Alert( STR0017 + cPathArq ) //"N„o foi possÌvel criar o arquivo: "
		Return {.F.,{}}
	Endif
	
	//GRAVA LINHA FIXA E CABECALHO DOS CAMPOS
	ctxtCabec:= "LEDES1998B" + "[]" + CRLF
	For nx:= 1 to Len ( aCabecArq )
		ctxtCabec += aCabecArq[ nx ][ _DESCR_ ] + If( nx == Len( aCabecArq ), "[]" + CRLF, "|" )
	Next
	
	If FWRITE( nHandle, ctxtCabec ) == 0
		Alert( STR0018 )  //"N„o foi possÌvel gravar cabecalho do arquivo!"
		Return {.F.,{}}
	Endif
	
Else	// Inclusao de novos Dados no mesmo arquivo
	nHandle	:= FOpen( cPathArq, 2 )
	FSeek( nHandle, 0, 2 )
Endif

//GRAVA LINHAS DE DADOS
do while (TRAB)->( ! Eof() ) .And. lRet
	
	cDetalhe	:= ""
	
	For nx:= 1 to Len( aCabecArq )
		
		If aCabecArq [ nx ][ _TIPO_ ] == "D"
		
			cDetalhe += Dtos( (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ) )
		
		Else
			
			If cTipo == "H"
				
				Do Case
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'NUE_DESC'
					NUE->( dbGoTo( (TRAB)->RECNO_NUE ) )
					VALOR := StrTran(NUE->NUE_DESC, CRLF, " ")
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP3'
					VALOR := GetDescCasos( (TRAB)->EXP3, cFat, cCodEsc )
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP6'
					nCount++
					VALOR := AllTrim(Str(nCount))
					
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'NUE_CPART2'
					VALOR := Posicione('RD0',1,xFilial('RD0')+(TRAB)->NUE_CPART2,'RD0_SIGLA')
					cSigla := Alltrim(VALOR)
					
					//Efetua a convers„o dos valores para a moeda e-billing
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP2' .Or. aCabecArq[ nx ][ _CAMPO_ ] == 'EXP20' //"INVOICE_TOTAL/INVOICE_NET_TOTAL na moeda da fatura"
					aValor := JA201FConv( cMoeEbi, cMoeFat, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						VALOR  := Round(aValor[1],2)
					EndIf
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP21'
					cNomePart := Alltrim(Posicione('RD0',1,xFilial('RD0')+(TRAB)->NUE_CPART2,'RD0_NOME'))
					VALOR := Substr(cNomePart,Rat(" ", cNomePart)+1,Len(cNomePart))
				
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP22'
					cNomePart := Alltrim(Posicione('RD0',1,xFilial('RD0')+(TRAB)->NUE_CPART2,'RD0_NOME'))
					VALOR := Substr(cNomePart,1,At(" ", cNomePart)-1)
				
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP26'
					VALOR := Posicione('CC2',1,xFilial('CC2')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'CC2_MUN')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP27'
					VALOR := Posicione('SX5',1,xFilial('SX5')+'12'+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'X5_DESCRI')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP36'
					VALOR := Posicione('SYA',1,xFilial('SYA')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'YA_SIGLA')
				
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP37'
					VALOR := Posicione('SA1',1,xFilial('SA1')+(TRAB)->EXP37,'A1_PAIS')
					VALOR := Posicione('SYA',1,xFilial('SYA') + VALOR,'YA_SIGLA')
				
				Case aCabecArq[ nx ][ _CAMPO_ ] $ 'NUE_VALOR|NUE_VALORH' // 'LINE_ITEM_TOTAL|LINE_ITEM_UNIT_COST' na moeda do lanÁamento
					aValor := JA201FConv( cMoeEbi, (TRAB)->CMOEDA, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						nDecimal := Iif(aCabecArq[nx][_CAMPO_] == 'NUE_VALORH', 4, 2)
						VALOR  := Round(aValor[1],nDecimal)
						
						If aCabecArq[ nx ][ _DESCR_ ] == 'LINE_ITEM_TOTAL'
							nVtot	+= VALOR
						EndIf
						
					EndIf
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP15'
					cDetalhe += Dtos( aPerFat[1])
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP16'
					cDetalhe += Dtos( aPerFat[2])
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP18'
					VALOR := GetDescCasos( (TRAB)->EXP3, cFat, cCodEsc )
				
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP24'
					VALOR := Alltrim(Substr((TRAB)->EXP24, 1, nTamEndEsc)) + " " + Alltrim(Substr((TRAB)->EXP24, nTamEndEsc + 1, Len((TRAB)->EXP24)))

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP28'
					VALOR := Alltrim(Substr((TRAB)->EXP28, 1, nTamEndCli)) + " " + Alltrim(Substr((TRAB)->EXP28, nTamEndCli + 1, Len((TRAB)->EXP28)))
					
				Otherwise
					VALOR := (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] )
					
				EndCase
				
			ElseIf cTipo == "D"
				
				Do Case
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'NVY_DESCRI'
					NVY->( dbGoTo( (TRAB)->RECNO_NVY ) )
					VALOR := StrTran(NVY->NVY_DESCRI, CRLF, " ")
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP3'
					VALOR := GetDescCasos( (TRAB)->EXP3, cFat, cCodEsc )
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP4'
					nCount++
					VALOR := AllTrim(Str(nCount))
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'NVY_CPART'
					VALOR := Posicione('RD0',1,xFilial('RD0')+(TRAB)->NVY_CPART,'RD0_SIGLA')
					
					//Efetua a convers„o dos valores para a moeda e-billing
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP2' .Or. aCabecArq[ nx ][ _CAMPO_ ] == 'EXP20' //"INVOICE_TOTAL/INVOICE_NET_TOTAL na moeda da fatura"
					aValor := JA201FConv( cMoeEbi, cMoeFat, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						VALOR  := Round(aValor[1],2)
					EndIf
					
				Case aCabecArq[ nx ][ _CAMPO_ ] $ 'EXP6|EXP9' // 'LINE_ITEM_TOTAL|LINE_ITEM_UNIT_COST' na moeda do lanÁamento
					aValor := JA201FConv( cMoeEbi, (TRAB)->CMOEDA, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						nDecimal := Iif(aCabecArq[nx][_CAMPO_] == 'EXP9', 4, 2)
						VALOR  := Round(aValor[1],nDecimal)
						
						If aCabecArq[ nx ][ _DESCR_ ] == 'LINE_ITEM_TOTAL'
							nVtot	+= VALOR
						EndIf
						
					EndIf
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP15'
					cDetalhe += Dtos( aPerFat[1])
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP16'
					cDetalhe += Dtos( aPerFat[2])
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP18'
					VALOR := GetDescCasos( (TRAB)->EXP3, cFat, cCodEsc )

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP21'
					cNomePart := Alltrim(Posicione('RD0',1,xFilial('RD0')+(TRAB)->NVY_CPART,'RD0_NOME'))
					VALOR := Substr(cNomePart,Rat(" ", cNomePart)+1,Len(cNomePart))
				
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP22'
					cNomePart := Alltrim(Posicione('RD0',1,xFilial('RD0')+(TRAB)->NVY_CPART,'RD0_NOME'))
					VALOR := Substr(cNomePart,1,At(" ", cNomePart)-1)
				
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP26'
					VALOR := Posicione('CC2',1,xFilial('CC2')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'CC2_MUN')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP27'
					VALOR := Posicione('SX5',1,xFilial('SX5')+'12'+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'X5_DESCRI')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP36'
					VALOR := Posicione('SYA',1,xFilial('SYA')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'YA_SIGLA')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP37'
					VALOR := Posicione('SA1',1,xFilial('SA1')+(TRAB)->EXP37,'A1_PAIS')
					VALOR := Posicione('SYA',1,xFilial('SYA') + VALOR,'YA_SIGLA')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP24'
					VALOR := Alltrim(Substr((TRAB)->EXP24, 1, nTamEndEsc)) + " " + Alltrim(Substr((TRAB)->EXP24, nTamEndEsc + 1, Len((TRAB)->EXP24)))

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP28'
					VALOR := Alltrim(Substr((TRAB)->EXP28, 1, nTamEndCli)) + " " + Alltrim(Substr((TRAB)->EXP28, nTamEndCli + 1, Len((TRAB)->EXP28)))
					
				Otherwise
					VALOR := (TRAB)->&(aCabecArq[ nx ][ _CAMPO_ ] )
					
				EndCase
				
			ElseIf cTipo == "T"
				
				Do Case
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'NV4_DESCRI'
					NV4->( dbGoTo( (TRAB)->RECNO_NV4 ) )
					VALOR := StrTran(NV4->NV4_DESCRI, CRLF, " ")
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP3'
					VALOR := GetDescCasos( (TRAB)->EXP3, cFat, cCodEsc )
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP4'
					nCount++
					VALOR := AllTrim(Str(nCount))
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'NV4_CPART'
					VALOR := Posicione('RD0',1,xFilial('RD0')+(TRAB)->NV4_CPART,'RD0_SIGLA')
					
					//Efetua a convers„o dos valores para a moeda e-billing
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP2' .Or. aCabecArq[ nx ][ _CAMPO_ ] == 'EXP20' //"INVOICE_TOTAL/INVOICE_NET_TOTAL na moeda da fatura"
					aValor := JA201FConv( cMoeEbi, cMoeFat, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						VALOR  := Round(aValor[1],2)
					EndIf
					
				Case aCabecArq[ nx ][ _CAMPO_ ] $ 'EXP6|EXP9' // 'LINE_ITEM_TOTAL|LINE_ITEM_UNIT_COST' na moeda do lanÁamento
					aValor := JA201FConv( cMoeEbi, (TRAB)->CMOEDA, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						nDecimal := Iif(aCabecArq[nx][_CAMPO_] == 'EXP9', 4, 2)
						VALOR  := Round(aValor[1],nDecimal)
						
						If aCabecArq[ nx ][ _DESCR_ ] == 'LINE_ITEM_TOTAL'
							nVtot	+= VALOR
						EndIf
						
					EndIf
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP15'
					cDetalhe += Dtos( aPerFat[1])
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP16'
					cDetalhe += Dtos( aPerFat[2])
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP18'
					VALOR := GetDescCasos( (TRAB)->EXP3, cFat, cCodEsc )
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP21'
					cNomePart := Alltrim(Posicione('RD0',1,xFilial('RD0')+(TRAB)->NV4_CPART,'RD0_NOME'))
					VALOR := Substr(cNomePart,Rat(" ", cNomePart)+1,Len(cNomePart))
				
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP22'
					cNomePart := Alltrim(Posicione('RD0',1,xFilial('RD0')+(TRAB)->NV4_CPART,'RD0_NOME'))
					VALOR := Substr(cNomePart,1,At(" ", cNomePart)-1)
				
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP26'
					VALOR := Posicione('CC2',1,xFilial('CC2')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'CC2_MUN')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP27'
					VALOR := Posicione('SX5',1,xFilial('SX5')+'12'+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'X5_DESCRI')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP36'
					VALOR := Posicione('SYA',1,xFilial('SYA')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'YA_SIGLA')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP37'
					VALOR := Posicione('SA1',1,xFilial('SA1')+(TRAB)->EXP37,'A1_PAIS')
					VALOR := Posicione('SYA',1,xFilial('SYA') + VALOR,'YA_SIGLA')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP24'
					VALOR := Alltrim(Substr((TRAB)->EXP24, 1, nTamEndEsc)) + " " + Alltrim(Substr((TRAB)->EXP24, nTamEndEsc + 1, Len((TRAB)->EXP24)))

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP28'
					VALOR := Alltrim(Substr((TRAB)->EXP28, 1, nTamEndCli)) + " " + Alltrim(Substr((TRAB)->EXP28, nTamEndCli + 1, Len((TRAB)->EXP28)))
					
				Otherwise
					VALOR := (TRAB)->&(aCabecArq[ nx ][ _CAMPO_ ] )
					
				EndCase
				
			ElseIf cTipo $ "A|R"
				
				Do Case
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'AJUSTE'
					aValor := JA201FConv( cMoeEbi, cMoeFat, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						If cTipo == "A"
							VALOR  := aValor[1] //Desconto/AcrÈscimo Linear
							nVtot  := VALOR
						ElseIf cTipo == "R" // Ajustar as diferenÁas de arredondamento
							VALOR  := Round((aValor[1] - nSomaItem),2)
						EndIf

						If VALOR == 0
							lGrava := .F.
							Exit
						EndIf
					EndIf
					
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP1'
					VALOR := LDMatterId("", cCodEsc, cFat)
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP3' .Or. aCabecArq[ nx ][ _CAMPO_ ] == 'EXP18'
					//Trata a descriÁ„o do AcrÈscimo / Desconto / Ajuste
					//Se o idioma da fatura for '01' (portuguÍs) exibir em portuguÍs, para qualquer outro, em inglÍs.
					cIdiFat := JurGetDados("NXA",1,xFilial("NXA")+cCodEsc+cFat,"NXA_CIDIO")
					If cIdiFat == '01'
						If cTipo == "A"
							If (TRAB)->AJUSTE > 0
								VALOR := 'AcrÈscimo Linear'
							Else
								VALOR := 'Desconto Linear'
							EndIf
						ElseIf cTipo == "R"
							VALOR := 'Ajuste'
						EndIf
					Else
						If cTipo == "A"
							If (TRAB)->AJUSTE > 0
								VALOR := 'Linear Accrued'
							Else
								VALOR := 'Linear Discount'
							EndIf
						ElseIf cTipo == "R"
							VALOR := 'Adjust'
						EndIf
					EndIf
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP4'
					nCount++
					VALOR := AllTrim(Str(nCount))
					
					//Efetua a convers„o dos valores para a moeda e-billing
				Case aCabecArq[ nx ][ _CAMPO_ ] $ 'EXP2|EXP11|EXP20'
					aValor := JA201FConv( cMoeEbi, cMoeFat, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						VALOR  := Round(aValor[1],2)
					EndIf
					
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP14'
					VALOR := LDMatterId("", cCodEsc, cFat, "C")
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP15'
					cDetalhe += Dtos( aPerFat[1])
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP16'
					cDetalhe += Dtos( aPerFat[2])
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP26'
					VALOR := Posicione('CC2',1,xFilial('CC2')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'CC2_MUN')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP27'
					VALOR := Posicione('SX5',1,xFilial('SX5')+'12'+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'X5_DESCRI')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP36'
					VALOR := Posicione('SYA',1,xFilial('SYA')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'YA_SIGLA')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP37'
					VALOR := Posicione('SA1',1,xFilial('SA1')+(TRAB)->EXP37,'A1_PAIS')
					VALOR := Posicione('SYA',1,xFilial('SYA') + VALOR,'YA_SIGLA')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP24'
					VALOR := Alltrim(Substr((TRAB)->EXP24, 1, nTamEndEsc)) + " " + Alltrim(Substr((TRAB)->EXP24, nTamEndEsc + 1, Len((TRAB)->EXP24)))

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP28'
					VALOR := Alltrim(Substr((TRAB)->EXP28, 1, nTamEndCli)) + " " + Alltrim(Substr((TRAB)->EXP28, nTamEndCli + 1, Len((TRAB)->EXP28)))
					
				Otherwise
					VALOR := (TRAB)->&(aCabecArq[ nx ][ _CAMPO_ ] )
					
				EndCase
				
			ElseIf cTipo == "I"
				
				Do Case
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP1'
					VALOR := LDMatterId("", cCodEsc, cFat)
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP4'
					nCount++
					VALOR := AllTrim(Str(nCount))
					
					//Efetua a convers„o dos valores para a moeda e-billing
				Case aCabecArq[ nx ][ _CAMPO_ ] $ 'EXP2|EXP11|VALORIMP|EXP20'
					aValor := JA201FConv( cMoeEbi, cMoeFat, (TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ), '8', dEmiFat, , , , cCodEsc, cFat )
					If !Empty(aValor[4])
						Alert(aValor[4])
						lRet := .F.
						Exit
					Else
						VALOR  := Round(aValor[1],2)
						If aCabecArq[ nx ][ _DESCR_ ] == 'LINE_ITEM_TOTAL'
							nVtot	+= VALOR
						EndIf
					EndIf
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP14'
					VALOR := LDMatterId("", cCodEsc, cFat, "C")
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP15'
					cDetalhe += Dtos( aPerFat[1])
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP16'
					cDetalhe += Dtos( aPerFat[2])
					
				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP26'
					VALOR := Posicione('CC2',1,xFilial('CC2')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'CC2_MUN')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP27'
					VALOR := Posicione('SX5',1,xFilial('SX5')+'12'+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'X5_DESCRI')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP36'
					VALOR := Posicione('SYA',1,xFilial('SYA')+(TRAB)->&( aCabecArq[ nx ][ _CAMPO_ ] ),'YA_SIGLA')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP37'
					VALOR := Posicione('SA1',1,xFilial('SA1')+(TRAB)->EXP37,'A1_PAIS')
					VALOR := Posicione('SYA',1,xFilial('SYA') + VALOR,'YA_SIGLA')

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP24'
					VALOR := Alltrim(Substr((TRAB)->EXP24, 1, nTamEndEsc)) + " " + Alltrim(Substr((TRAB)->EXP24, nTamEndEsc + 1, Len((TRAB)->EXP24)))

				Case aCabecArq[ nx ][ _CAMPO_ ] == 'EXP28'
					VALOR := Alltrim(Substr((TRAB)->EXP28, 1, nTamEndCli)) + " " + Alltrim(Substr((TRAB)->EXP28, nTamEndCli + 1, Len((TRAB)->EXP28)))

				Otherwise
					VALOR := (TRAB)->&(aCabecArq[ nx ][ _CAMPO_ ] )
					
				EndCase
				
			EndIf
			
			
			If lRet
				
				If aCabecArq[ nx ][ _CAMPO_ ] == "NXA_CCLIEN"
					VALOR := IIF( Empty((TRAB)->NUH_CLIEBI), (TRAB)->NXA_CCLIEN, (TRAB)->NUH_CLIEBI)
				EndIf
				
				If aCabecArq[ nx ][ _TIPO_ ] $ "NF" .And. Valtype(VALOR) $ "NF"
					cDetalhe += Alltrim( Str( VALOR ) )
				Else
					cDetalhe += Alltrim( VALOR )
				Endif
				
			EndIf
			
		Endif
		
		cDetalhe += If( nx == Len( aCabecArq ), "[]" + CRLF, "|" )
		
	Next
	
	If lRet
		If     cTipo == "H"
			aLog := LD98VlLanc((TRAB)->NUE_COD, (TRAB)->NUE_CCLIEN, (TRAB)->NUE_CLOJA, (TRAB)->NUE_CCASO, (TRAB)->NUH_CEMP, (TRAB)->NRV_CCATE, (TRAB)->NUR_CCAT, cSigla, (TRAB)->NRY_CFASE, (TRAB)->NRZ_CTAREF, (TRAB)->NS0_CATIV, "TS", aLog, (TRAB)->NTQ_CODIGO, cCodEsc)
		ElseIf cTipo == "D"
			aLog := LD98VlLanc((TRAB)->NVY_COD, (TRAB)->NVY_CCLIEN, (TRAB)->NVY_CLOJA, (TRAB)->NVY_CCASO, (TRAB)->NUH_CEMP, "NValdCat", "NValdCat", "NValdSigla", "NtemFase", "NtemTarefa", (TRAB)->NS3_CDESP, "DP", aLog, (TRAB)->NTQ_CODIGO, cCodEsc)
		ElseIf cTipo == "T"
			aLog := LD98VlLanc((TRAB)->NV4_COD, (TRAB)->NV4_CCLIEN, (TRAB)->NV4_CLOJA, (TRAB)->NV4_CCASO, (TRAB)->NUH_CEMP, "NValdCat", "NValdCat", "NValdSigla", "NtemFase", "NtemTarefa", (TRAB)->NXN_CSRVTB, "TB", aLog, (TRAB)->NTQ_CODIGO, cCodEsc)
		EndIf
	Else
		Exit
	EndIf
	
	If lGrava
		If FWRITE( nHandle, cDetalhe ) == 0
			Alert( STR0019 )  //"N„o foi possÌvel gravar o arquivo!"
			lRet:=.F.
			Exit
		EndIf
	Endif
	
	(TRAB)->( dbSkip() )
	
EndDo


FCLOSE( nHandle )

Return {lRet,aLog, nVtot}

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDescCasos
Busca a descriÁ„o dos casos 

@param 	cCliLojaCaso  String contendo Cliente, Loja e Caso
@param	cEscri		Cod Escritorio
@param	cFatura		Cod Fatura
@Return cRet		DescriÁ„o do tÌtulo do caso

@author Daniel Magalhaes
@since 09/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetDescCasos(cCliLojaCaso, cFatura, cEscri)
Local cRet 		:= ""
Local cSQL 		:= ""   
Local cIdiFat := ""
Local aResult   

	cIdiFat := JurGetDados("NXA",1,xFilial("NXA")+cEscri+cFatura,"NXA_CIDIO")

	cSQL += " SELECT NVE.NVE_TITULO, NVE.NVE_TITEBI, NT7.NT7_TITULO "
	cSQL += " FROM "+RetSqlName("NVE")+" NVE "
	cSQL += " LEFT OUTER JOIN "+RetSqlName("NT7")+" NT7 "
	cSQL +=  " ON (NT7.NT7_FILIAL = '" + xFilial("NT7") + "' "
	cSQL +=    " AND  NVE.NVE_CCLIEN = NT7.NT7_CCLIEN "
	cSQL +=    " AND  NVE.NVE_LCLIEN = NT7.NT7_CLOJA  "
	cSQL +=    " AND  NVE.NVE_NUMCAS = NT7.NT7_CCASO  "
	cSQL +=    " AND  NT7.NT7_CIDIOM = '" + cIdiFat + "' " 
	cSQL +=    " AND  NT7.NT7_REV    = '1'  "
	cSQL +=    " AND  NT7.D_E_L_E_T_ = ' ')  "
	cSQL += " WHERE NVE.NVE_CCLIEN||NVE.NVE_LCLIEN||NVE.NVE_NUMCAS = '"+cCliLojaCaso+"'"
	cSQL +=    " AND NVE.D_E_L_E_T_ = ' ' "
	cSQL +=    " AND NVE.NVE_FILIAL = '" + xFilial("NVE") + "' "
	aResult := JurSQL(cSQL, {"NVE_TITULO", "NVE_TITEBI", "NT7_TITULO"})
	
	If !Empty(aResult)
		If !Empty(aResult[1][2])
			cRet := aResult[1][2] // NVE_TITEBI
		Else
			If !Empty(aResult[1][3])
				cRet := aResult[1][3] // NT7_TITULO
			Else
				cRet := aResult[1][1] // NVE_TITULO
			EndIf
		EndIf	
	EndIF

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LDMatterId
Valida o campo LAW_FIRM_MATTER_ID

@param 	cValAtu		Valor atual
@param	cEscri		Cod Escritorio
@param	cFatura		Cod Fatura
@param	cTipo		Tipo de retono
					"A" - Assunto E-billing
					"C" - Cliente Apagador

@Return cRet		Cod Matter Id

@author Daniel Magalhaes
@since 09/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function LDMatterId( cValAtu, cEscri, cFatura, cTipo )
Local aArea := GetArea()
Local cRet  := ""
Local cSQL    := ""
Local aResult := {}

Default cValAtu := ""
Default  cTipo  := "A"

If Empty(cValAtu)
	cSQL := " SELECT NVE.NVE_MATTER, NVE.NVE_CPGEBI "
	cSQL +=    " FROM "+RetSqlName("NXC")+" NXC "
	cSQL +=    " INNER JOIN " + RetSqlName("NVE") + " NVE " + CRLF
	cSQL +=         " ON( NVE.NVE_FILIAL     = '" + xFilial("NVE") + "'" + CRLF
	cSQL +=         " AND NVE.NVE_CCLIEN = NXC.NXC_CCLIEN"  + CRLF
	cSQL +=         " AND NVE.NVE_LCLIEN = NXC.NXC_CLOJA" + CRLF
	cSQL +=         " AND NVE.NVE_NUMCAS = NXC.NXC_CCASO" + CRLF
	cSQL +=         " AND NVE.D_E_L_E_T_ = ' ' )" + CRLF
	cSQL +=     " WHERE NXC.NXC_FILIAL = '" + xFilial("NXC") + "' "
	cSQL +=     " AND NXC.NXC_CFATUR = '"+cFatura+"'"
	cSQL +=     " AND NXC.NXC_CESCR  = '"+cEscri+"'"
	cSQL +=     " AND NXC.D_E_L_E_T_ = ' ' "
	cSQL +=     " ORDER BY NXC.NXC_CCLIEN, NXC.NXC_CLOJA, NXC.NXC_CCASO "

	aResult := JurSQL(cSQL, {"NVE_MATTER","NVE_CPGEBI"} )

	IF !Empty( aResult )
		cRet := Iif(cTipo=="A",aResult[ 1 ][ 1 ],aResult[ 1 ][ 2 ])  
		EndIf
Else
	cRet := cValAtu
EndIf

RestArea(aArea)

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} LD98VlLanc
FunÁ„o utilizada para gerar o log de criticas na geraÁ„o no arquivo E-Billing.

@Params  cCod		- Codogo do lanÁamento
@Params  cClient	- Cliente do lanÁamento 
@Params  cLoja		- Loja do lanÁamento
@Params  cCaso		- Caso do lanÁamento
@Params  cEmpEbi	- Empresa E-billing
@Params  cCateg		- Cateriga E-billing 
@Params  cCatPar	- Categoria do participante
@Params  cSiga		- Sigla do Participante 
@Params  cFase		- Fase E-billing do TimeSheet 
@Params  cTafera	- Tarefa E-billing do TimeSheet 
@Params  cTIpo		- Tipo (Atividade/Despesa/ServiÁo) E-billing
@Params  cLanc		- TS = TimeSheet; DP = Despesa; TB = Tabelado
@Params  aLog   	- Array com a estrutura e informaÁıes anteriores para adicionar ao aLog
@Params  cEscEbi	- Escritorio E-billing
@Params  cEscrit	- Escritorio da Fatura

@Retuns	 aLog		- Array com o Retorno do log 
					- [EMP_EBI][1] Identificador da critica Empresa E-billing
					    	   [2] Mensagem de critica
					- [CAT_EBI][1] Identificador da critica Categoria E-billing
					           [2] Mensagem de critica				
					- [FAS_EBI][1] Identificador da critica Fase E-billing
					           [2] Mensagem de critica
					- [TAF_EBI][1] Identificador da critica Tarefa E-billing
					           [2] Mensagem de critica		
					- [TIP_EBI][1] Identificador da critica Ativida; Tipo Despesa/ServiÁo Tabela E-billing
					           [2] Mensagem de critica
					- [ESC_EBI][1] Identificador da critica EscritÛrio E-billing
					           [2] Mensagem de critica

@author Luciano Pereira dos Santos
@since 02/11/12
@version 1.0
/*/
//-------------------------------------------------------------------

Function LD98VlLanc(cCod, cClient, cLoja, cCaso, cEmpEbi, cCateg, cCatPart, cSigla, cFase, cTarefa, cTipo, cLanc, aLog, cEscEbi, cEscrit)
Local lErro		:= .F.
Local cMsg  	:= ""
Local cDocEbi	:= ""
Local nI		:= 0
Default cClient := "" 
Default cLoja   := ""
Default cCaso   := ""
Default cCateg  := ""
Default cTipo   := ""
Default cEmpEbi := ""
Default aLog    := {}

If Empty(aLog)
	For nI := 1 to 6
		aAdd (aLog, {})
	Next nI
EndIf

If !Empty(cEmpEbi) .and. cLanc $ "TS|DP|TB"
	If cEmpEbi != JurGetDados("NUH", 1 , xFilial("NUH")+cClient+cLoja, "NUH_CEMP" ) 
		If !Empty(aLog[EMP_EBI])  
			If ( aScan( aLog[EMP_EBI] , {  |x|  x[1] == cClient+cLoja+cCaso } ) == 0 )
				aAdd ( aLog[EMP_EBI], {cClient+cLoja+cCaso , I18N(STR0027 , {cClient+"/"+cLoja ,cCaso}) }) //"A empresa e-billing do cliente '#1' referente ao caso '#2' È diferente da empresa e-billing do cliente da fatura."
			Endif
		Else
			aAdd ( aLog[EMP_EBI], {cClient+cLoja+cCaso , I18N(STR0027 , {cClient+"/"+cLoja ,cCaso}) })
		EndIf
		lErro := .T.
	EndIf
EndIf

If !lErro .and. Empty(cEscEbi) .and. cLanc $ "TS|DP|TB"
	If !Empty(aLog[ESC_EBI])  
		If ( aScan( aLog[ESC_EBI] , { |x|  x[1] == cEscrit } ) == 0 )
			aAdd ( aLog[ESC_EBI], {cEscrit, I18N(STR0028 , {cEmpEbi, cEscrit}) }) //"N„o existe escritÛrio e-billing relacionado a empresa e-billing #1 para o escritÛrio da fatura '#2'."
		Endif
	Else
		aAdd ( aLog[ESC_EBI], {cEscrit, I18N(STR0028 , {cEmpEbi, cEscrit}) })
	EndIf
	lErro := .T.
EndIf


If !lErro .and. Empty(cCateg) .and. cLanc $ "TS|DP|TB"
	cDocEbi :=  Alltrim(JurGetDados("NRX", 1 , xFilial("NRX") + cEmpEbi, "NRX_CDOC" )) 
	If !Empty(aLog[CAT_EBI])  
		If ( aScan( aLog[CAT_EBI] , {  |x|  x[1] == cCatPart+cSigla } ) == 0 )
			aAdd ( aLog[CAT_EBI], {cCatPart+cSigla, I18N(STR0029 , {cCatPart, cSigla, cDocEbi}) }) //"A categoria '#1' do participante '#2' n„o est· relacionada ao documento e-billing '#3'."
		Endif
	Else
		aAdd ( aLog[CAT_EBI], {cCatPart+cSigla, I18N(STR0029 , {cCatPart, cSigla, cDocEbi}) })
	EndIf
	lErro := .T.
EndIf

If !lErro .and. Empty(cFase) .and. cLanc == "TS"
	cDocEbi :=  Alltrim(JurGetDados("NRX", 1 , xFilial("NRX") + cEmpEbi, "NRX_CDOC" ))
	cFase   :=  Alltrim(JurGetDados("NUE", 1 , xFilial("NUE") + cCod, "NUE_CFASE" ))
	
	aAdd ( aLog[FAS_EBI], {cFase, I18N(STR0030 , {cFase, cCod, cDocEbi})}) //"A fase '#1' do TimeSheet '#2' n„o est· relacionada ao documento e-billing '#3'."
	
	lErro := .T.
EndIf

If !lErro .and. Empty(cTarefa) .and. cLanc == "TS"
	cDocEbi :=  Alltrim(JurGetDados("NRX", 1 , xFilial("NRX") + cEmpEbi, "NRX_CDOC" ))
	cTarefa :=  Alltrim(JurGetDados("NUE", 1 , xFilial("NUE") + cCod, "NUE_CTAREF" ))

	aAdd ( aLog[TAF_EBI], {cTarefa, I18N(STR0031 , {cTarefa, cCod, cDocEbi})}) //"A tarefa '#1' do TimeSheet '#2' n„o est· relacionada ao documento e-billing '#3'."

	lErro := .T.
EndIf

If !lErro .and. Empty(cTipo)
	cDocEbi :=  Alltrim(JurGetDados("NRX", 1 , xFilial("NRX") + cEmpEbi, "NRX_CDOC" ))
	cCod	:=  Alltrim(cCod)
	Do Case
		Case cLanc == "TS"
			cTipo :=  Alltrim(JurGetDados("NUE", 1 , xFilial("NUE") + cCod, "NUE_CATIVI" ))
			cMsg := I18N(STR0032 , {cTipo, cCod, cDocEbi}) //"A atividade '#1' do TimeSheet '#2' n„o est· relacionada ao documento e-billing '#3'."
		Case cLanc == "DP"
			cTipo :=  Alltrim(JurGetDados("NVY", 1 , xFilial("NVY") + cCod, "NVY_CTPDSP" ))
			cMsg := I18N(STR0033 , {cTipo, cCod, cDocEbi}) //"O tipo de despesa '#1' da despesa '#2' n„o est· relacionada ao documento e-billing '#3'."
		Case cLanc == "TB"
			cTipo :=  Alltrim(JurGetDados("NV4", 1 , xFilial("NV4") + cCod, "NV4_CTPSRV" ))
			cMsg := I18N(STR0034 , {cTipo, cCod, cDocEbi}) //"O tipo de serviÁo tabelado '#1' do ServiÁo Tabelado '#2' n„o est· relacionada ao documento e-billing '#3'."
	EndCase
	
	aAdd ( aLog[TIP_EBI], {cCod+cLanc, cMsg })
	
EndIf

Return aLog

