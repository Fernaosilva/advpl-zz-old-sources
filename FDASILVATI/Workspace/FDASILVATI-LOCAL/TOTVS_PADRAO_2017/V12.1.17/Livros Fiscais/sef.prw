#INCLUDE "PROTHEUS.CH"
#Include "Sef.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Sef       ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Preparacao do meio-magnetico para o SEF de Pernambuco       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Sef(cTipo,cAliasSF3)

Local aArea	:= GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Durante o While do SF3                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "1"	.And. (cAliasSF3)->F3_TIPO <> "L" .And. Empty((cAliasSF3)->F3_DTCANC)
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/25 - Aquisicao de bens para uso/consumo ou ativo fixo       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX25(cAliasSF3)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/80 - RAICMS - Entradas                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX80(cAliasSF3)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/82 - RAICMS - Saida                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX82(cAliasSF3)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Final do While SF3                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTipo == "2"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/74/00 - Totais do Inventario                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If R74->(LastRec()) > 0
		RegX74()
	Endif
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Final da funcao Sintegra()                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cTipo == "3"	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/10 - Identificacao                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX10()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/30 - Credito Acumulado                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX30()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/60 - Mapa-Resumo ECF                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M60->(LastRec()) > 0
		RegX60()
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/61 - Resumo Diario                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If R61->(LastRec()) > 0
		RegX61()
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/77/00 - Detalhamento de Ajustes da Apuracao	          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX77()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/85 - RAICMS - Apuracao                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX85()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro Tipo 50 - Inclui os Totais                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reg50()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro Tipo 76 - Inclui os Totais                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reg76()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/15 - Informacoes Gerais                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX15()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/35 - PRODEPE Frete na Saida - Industria               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Val(aRetCfp[19][1]) == 1
		RegX35()
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro 88/89 - Observacao                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegX89()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera Registros em branco 88-80 e 88-82                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GeraReg()

Endif

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SefTrb     ³ Autor ³Gustavo G. Rueda       ³ Data ³ 07.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria TRB's do Registro 88                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: aRet - Alias dos arquivos abertos.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: nInvent - 1-Gera inventario/2-Nao.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SefTrb()

Local nI		:= 0
Local aArea 	:= GetArea()
Local cArqX10	:= ""
Local cArqX15	:= ""
Local cArqX25	:= ""
Local cArqX30	:= ""
Local cArqX35	:= ""
Local cArqX60	:= ""
Local cArqX61	:= ""
Local cArqX74	:= ""
Local cArqX77	:= ""
Local cArqX80	:= ""
Local cArqX82	:= ""
Local cArqX85	:= ""
Local cArqX89	:= ""
Local aStruX10	:= {}
Local aStruX15	:= {}
Local aStruX25	:= {}
Local aStruX30	:= {}
Local aStruX35	:= {}
Local aStruX60	:= {}
Local aStruX61	:= {}
Local aStruX74	:= {}
Local aStruX77	:= {}
Local aStruX80	:= {}
Local aStruX82	:= {}
Local aStruX85	:= {}
Local aStruX89	:= {}
Local aRet		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/10/00 - Dados do Documento                                  ³
//³               10 - Contribuinte                                        ³
//³               20 - Responsavel                                         ³
//³               30 - Contador                                            ³
//³               40 - Identificacao do Cliente ou do Fornecedor           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX10,{"X10_TIPO"	,"C",002,0})
AADD(aStruX10,{"X10_SUBTIP"	,"C",002,0})
AADD(aStruX10,{"X10_DETAL"	,"C",002,0})
AADD(aStruX10,{"X10_IE"		,"C",014,0})
AADD(aStruX10,{"X10_CNPJ"	,"C",014,0})
AADD(aStruX10,{"X10_TEL1"	,"C",012,0})
AADD(aStruX10,{"X10_TEL2"	,"C",012,0})
AADD(aStruX10,{"X10_FAX"	,"C",012,0})
AADD(aStruX10,{"X10_CPF"	,"C",011,0})
AADD(aStruX10,{"X10_MAIL"	,"C",050,0})
AADD(aStruX10,{"X10_NOMEMP"	,"C",035,0})
AADD(aStruX10,{"X10_CXPOST"	,"C",006,0})
AADD(aStruX10,{"X10_PEFI00"	,"C",006,0})
AADD(aStruX10,{"X10_DCSU00"	,"C",001,0})
AADD(aStruX10,{"X10_MOVI00"	,"C",001,0})
AADD(aStruX10,{"X10_ALCA00"	,"C",001,0})
AADD(aStruX10,{"X10_CEP10"	,"C",008,0})
AADD(aStruX10,{"X10_NOME20"	,"C",040,0})
AADD(aStruX10,{"X10_NOME30"	,"C",050,0})
AADD(aStruX10,{"X10_CRC30"	,"C",010,0})
AADD(aStruX10,{"X10_UF40"	,"C",002,0})
AADD(aStruX10,{"X10_DTIN40"	,"D",008,0})	//Dt. Inicial 88-10-40
AADD(aStruX10,{"X10_DTFI40"	,"D",008,0})	//Dt. Final 88-10-40
AADD(aStruX10,{"X10_SITU40"	,"C",001,0})

cArqX10	:=	CriaTrab (aStruX10)
DbUseArea (.T., __LocalDriver, cArqX10, "X10")
IndRegua ("X10", cArqX10, "X10_TIPO+X10_SUBTIP+X10_DETAL+X10_IE+X10_CNPJ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/15/00 - Informacoes Gerais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX15,{"X15_TIPO"	,"C",002,0})
AADD(aStruX15,{"X15_SUBTIP"	,"C",002,0})
AADD(aStruX15,{"X15_DETAL"	,"C",002,0})
AADD(aStruX15,{"X15_DTEX"	,"D",008,0})
AADD(aStruX15,{"X15_CONSUM"	,"N",006,0})
AADD(aStruX15,{"X15_VLRADI"	,"N",014,2})

cArqX15 := CriaTrab(aStruX15)
dbUseArea(.T., __LocalDriver, cArqX15, "X15")
IndRegua("X15", cArqX15, "X15_TIPO+X15_SUBTIP+X15_DETAL+DTOS(X15_DTEX)")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/25/00 - Aquisicao de bens para uso/consumo ou ativo fixo      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX25,{"X25_TIPO"	,"C",002,0})
AADD(aStruX25,{"X25_SUBTIP"	,"C",002,0})
AADD(aStruX25,{"X25_DETAL"	,"C",002,0})
AADD(aStruX25,{"X25_ORIGEM"	,"C",001,0})
AADD(aStruX25,{"X25_ENELET"	,"N",014,2})	//Energia Eletrica
AADD(aStruX25,{"X25_COMUNI"	,"N",014,2})	//Comunicacoes
AADD(aStruX25,{"X25_OUTROS"	,"N",014,2})	//Outros
AADD(aStruX25,{"X25_ATIFIX"	,"N",014,2})	//Ativo Fixo

cArqX25	:=	CriaTrab (aStruX25)
dbUseArea(.T., __LocalDriver, cArqX25, "X25")
IndRegua("X25", cArqX25, "X25_TIPO+X25_SUBTIP+X25_DETAL+X25_ORIGEM")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/25/00 - Aquisicao de bens para uso/consumo ou ativo fixo.     ³
//³               10 - Compensacao de debito.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX30,{"X30_TIPO"	,"C",002,0})
AADD(aStruX30,{"X30_SUBTIP"	,"C",002,0})
AADD(aStruX30,{"X30_DETAL"	,"C",002,0})
AADD(aStruX30,{"X30_CTCR00"	,"N",002,0})
AADD(aStruX30,{"X30_UTCR00"	,"N",003,0})
AADD(aStruX30,{"X30_RECO00"	,"C",001,0})
AADD(aStruX30,{"X30_NPRO00"	,"C",030,0})
AADD(aStruX30,{"X30_VCRE00"	,"N",014,2})

cArqX30	:=	CriaTrab (aStruX30)
DbUseArea (.T., __LocalDriver, cArqX30, "X30")
IndRegua ("X30", cArqX30, "X30_TIPO+X30_SUBTIP+X30_DETAL")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/35/00 - Prodepe industria - credito presumido                 ³
//³               10 - Prodepe importacao - credito presumido                ³
//³               11 - Prodepe importacao - Diferimento no entrada e credito |
//|                    resumido na saida subsequente                         ³
//³               12 - Prodepe importacao - Saidas internas por faixa de     ³
//|                    aliquotas                                             |
//³               20 - Prodepe central de distribuicao - Entradas/Saidas     ³
//³               30 - Prodepe-frete na saida (industria)                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX35,{"X35_TIPO"	,"C",002,0})
AADD(aStruX35,{"X35_SUBTIP"	,"C",002,0})
AADD(aStruX35,{"X35_DETAL"	,"C",002,0})
AADD(aStruX35,{"X35_CODAPU"	,"C",002,0})	//00-Codigo da Apuracao
AADD(aStruX35,{"X35_PECR00"	,"N",005,2})	//00-Percentual de Incentivos
AADD(aStruX35,{"X35_SANI00"	,"N",014,2})	//00-Saidas Nao Incentivadas de Produtos Incentivados
AADD(aStruX35,{"X35_SAII00"	,"N",014,2})	//00-Saidas Incentivadas de Produtos Incentivados
AADD(aStruX35,{"X35_SAIN00"	,"N",014,2})	//00-Saidas Incentivadas de Produtos Incentivados para fora do Nordeste
AADD(aStruX35,{"X35_SDD100"	,"N",014,2})	//00-Saldo Devedor do ICMS antes da Deducao do PRODEPE
AADD(aStruX35,{"X35_SDD200"	,"N",014,2})	//00-Saldo Devedor do ICMS Relativo a Faixa Incentivada de Produtos Incentivados
AADD(aStruX35,{"X35_CRPR00"	,"N",014,2})	//00-Credito Presumido nas Saidas Incentivadas de Produtos Incentivados para fora do Nordeste
AADD(aStruX35,{"X35_SDD300"	,"N",014,2})	//00-Saldo Devedor Relativo a Faixa Incentivada de Produtos Incentivados apos Credito Presumido nas Saidas para fora do Nordeste
AADD(aStruX35,{"X35_CPCP00"	,"N",014,2})	//00-Credito Presumido PRODEPE
AADD(aStruX35,{"X35_TOTI00"	,"N",014,2})	//00-Total Incentivos PRODEPE
AADD(aStruX35,{"X35_SDD400"	,"N",014,2})	//00-Saldo Devedor do ICMS apos Deducoes PRODEPE
AADD(aStruX35,{"X35_IMP110"	,"N",014,2})
AADD(aStruX35,{"X35_IMP210"	,"N",014,2})
AADD(aStruX35,{"X35_ICM110"	,"N",014,2})
AADD(aStruX35,{"X35_ICM210"	,"N",014,2})
AADD(aStruX35,{"X35_CRPR10"	,"N",014,2})
AADD(aStruX35,{"X35_ICM310"	,"N",014,2})
AADD(aStruX35,{"X35_IMP111"	,"N",014,2})
AADD(aStruX35,{"X35_IMP211"	,"N",014,2})
AADD(aStruX35,{"X35_SAI111"	,"N",014,2})
AADD(aStruX35,{"X35_PERC11"	,"N",005,2})
AADD(aStruX35,{"X35_SAI211"	,"N",014,2})
AADD(aStruX35,{"X35_ICMD11"	,"N",014,2})
AADD(aStruX35,{"X35_CRED11"	,"N",014,2})
AADD(aStruX35,{"X35_SLD111"	,"N",014,2})
AADD(aStruX35,{"X35_SLD211"	,"N",014,2})
AADD(aStruX35,{"X35_FXIN12"	,"N",014,2})
AADD(aStruX35,{"X35_SAIN12"	,"N",014,2})
AADD(aStruX35,{"X35_IMPO12"	,"N",014,2})
AADD(aStruX35,{"X35_CRED12"	,"N",014,2})
AADD(aStruX35,{"X35_ENT120"	,"N",005,2})	//Entrada-Percentual de Incentivo
AADD(aStruX35,{"X35_ENT220"	,"N",014,2})
AADD(aStruX35,{"X35_ENT320"	,"N",014,2})
AADD(aStruX35,{"X35_SAI120"	,"N",005,2})	//Saida-Percentual de Incentivo
AADD(aStruX35,{"X35_SAI220"	,"N",014,2})
AADD(aStruX35,{"X35_SAI320"	,"N",014,2})
AADD(aStruX35,{"X35_SLD120"	,"N",014,2})
AADD(aStruX35,{"X35_CRE120"	,"N",014,2})
AADD(aStruX35,{"X35_CRE220"	,"N",014,2})
AADD(aStruX35,{"X35_TOTA20"	,"N",014,2})
AADD(aStruX35,{"X35_SLD220"	,"N",014,2})
AADD(aStruX35,{"X35_INDI20"	,"N",014,2})
AADD(aStruX35,{"X35_CIF20"	,"N",014,2})
AADD(aStruX35,{"X35_FOB20"	,"N",014,2})
AADD(aStruX35,{"X35_CIF30"	,"N",014,2})	//30-Valor do Frete CIF - Saida do Nordeste
AADD(aStruX35,{"X35_FOB30"	,"N",014,2})	//30-Valor do Frete FOB - Saida do Nordeste

cArqX35	:=	CriaTrab (aStruX35)
dbUseArea(.T., __LocalDriver, cArqX35, "X35")
IndRegua("X35", cArqX35, "X35_TIPO+X35_SUBTIP+X35_DETAL+X35_CODAPU")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88-60-00: Totais por Data de Emissao                             ³
//³               10: Compensacao de Debito                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX60,{"X60_TIPO"	,"C",002,0})
AADD(aStruX60,{"X60_SUBTIP"	,"C",002,0})
AADD(aStruX60,{"X60_DETAL"	,"C",002,0})
AADD(aStruX60,{"X60_QUALIF"	,"C",001,0})
AADD(aStruX60,{"X60_EMISS"	,"D",008,0})
AADD(aStruX60,{"X60_NUEQ00"	,"N",003,0})
AADD(aStruX60,{"X60_NUUL00"	,"N",003,0})
AADD(aStruX60,{"X60_VBRU00"	,"N",014,2})
AADD(aStruX60,{"X60_VLIQ00"	,"N",014,2})
AADD(aStruX60,{"X60_ICMD00"	,"N",014,2})
AADD(aStruX60,{"X60_LANC00"	,"C",012,0})
AADD(aStruX60,{"X60_CFOP00"	,"C",004,0})
AADD(aStruX60,{"X60_OBS00"	,"C",001,0})
AADD(aStruX60,{"X60_SITT10"	,"C",004,0})
AADD(aStruX60,{"X60_VLRA10"	,"N",014,2})
AADD(aStruX60,{"X60_DEB10"	,"N",014,2})

cArqX60	:=	CriaTrab (aStruX60)
dbUseArea(.T., __LocalDriver, cArqX60, "X60")
IndRegua("X60", cArqX60, "X60_TIPO+X60_SUBTIP+X60_DETAL+X60_QUALIF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88-61-00: Resumo Diario                                          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX61,{"X61_TIPO"	,"C",002,0})
AADD(aStruX61,{"X61_SUBTIP"	,"C",002,0})
AADD(aStruX61,{"X61_DETAL"	,"C",002,0})
AADD(aStruX61,{"X61_EMISS"	,"D",008,0})
AADD(aStruX61,{"X61_MODELO"	,"C",002,0})
AADD(aStruX61,{"X61_SERIE"	,"C",003,0})
AADD(aStruX61,{"X61_SUBSER"	,"C",002,0})
AADD(aStruX61,{"X61_ORDINI"	,"C",TamSX3("F2_DOC")[1],0})
AADD(aStruX61,{"X61_ORDFIM"	,"C",TamSX3("F2_DOC")[1],0})
AADD(aStruX61,{"X61_CODPRO"	,"C",014,0})
AADD(aStruX61,{"X61_QTDPRO"	,"N",011,3})
AADD(aStruX61,{"X61_VLRPRO"	,"N",013,2})
AADD(aStruX61,{"X61_BSICMS"	,"N",013,2})
AADD(aStruX61,{"X61_ALQPRO"	,"N",005,2})
AADD(aStruX61,{"X61_VLRICM"	,"N",013,2})
AADD(aStruX61,{"X61_SDOC"	,"C",SerieNfId("SF1",6,"F1_SERIE"),0})

cArqX61 := CriaTrab(aStruX61)
dbUseArea(.T.,__LocalDriver,cArqX61,"X61")
IndRegua("X61",cArqX61,"X61_CODPRO")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88-74-00: Totais do Inventario                                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX74,{"X74_TIPO"	,"C",002,0})
AADD(aStruX74,{"X74_SUBTIP"	,"C",002,0})
AADD(aStruX74,{"X74_DETAL"	,"C",002,0})
AADD(aStruX74,{"X74_CODPOS"	,"C",001,0})
AADD(aStruX74,{"X74_CODNBM"	,"C",008,0})
AADD(aStruX74,{"X74_CODITE"	,"C",001,0})
AADD(aStruX74,{"X74_QUALIF"	,"C",001,0})
AADD(aStruX74,{"X74_VLRSIT"	,"N",014,2})

cArqX74	:= CriaTrab(aStruX74)
dbUseArea(.T.,__LocalDriver,cArqX74,"X74")
IndRegua("X74",cArqX74,"X74_CODPOS+X74_CODNBM")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88-77-00: Detalhamento de Ajustes da Apuracao                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX77,{"X77_TIPO"	,"C",002,0})
AADD(aStruX77,{"X77_SUBTIP"	,"C",002,0})
AADD(aStruX77,{"X77_DETAL"	,"C",002,0})
AADD(aStruX77,{"X77_QUALIF"	,"C",002,0})
AADD(aStruX77,{"X77_DESCRI"	,"C",003,0})
AADD(aStruX77,{"X77_VLR"	,"N",014,2})
AADD(aStruX77,{"X77_PERFIS"	,"C",006,0})	//Periodo Fiscal Referencia
AADD(aStruX77,{"X77_NUMPRO"	,"C",030,0})
AADD(aStruX77,{"X77_ORIPRO"	,"N",001,0})
AADD(aStruX77,{"X77_CODAPU"	,"N",002,0})
AADD(aStruX77,{"X77_OBS"	,"N",005,0})

cArqX77	:=	CriaTrab (aStruX77)
DbUseArea (.T., __LocalDriver, cArqX77, "X77")
IndRegua ("X77", cArqX77, "X77_TIPO+X77_SUBTIP+X77_DETAL+X77_QUALIF+X77_DESCRI+STRZERO(X77_CODAPU,2)")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/80/00 - RAICMS Entradas                                       |
//³               01 - Interestadual                                         |
//³               02 - Exterior                                              |
//³               10 - Totais Entradas                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX80,{"X80_TIPO"	,"C",002,0})
AADD(aStruX80,{"X80_SUBTIP"	,"C",002,0})
AADD(aStruX80,{"X80_DETAL"	,"C",002,0})
AADD(aStruX80,{"X80_QUALIF"	,"C",002,0})
AADD(aStruX80,{"X80_CFOP"	,"C",004,0})
AADD(aStruX80,{"X80_VLCONT"	,"N",014,2})
AADD(aStruX80,{"X80_BSCALC"	,"N",014,2})
AADD(aStruX80,{"X80_ICMNOR"	,"N",014,2})
AADD(aStruX80,{"X80_ICMFTE"	,"N",014,2})
AADD(aStruX80,{"X80_ICMENT"	,"N",014,2})
AADD(aStruX80,{"X80_ISENTO"	,"N",014,2})
AADD(aStruX80,{"X80_OUTROS"	,"N",014,2})
AADD(aStruX80,{"X80_BASIPI"	,"N",014,2})
AADD(aStruX80,{"X80_IPICRE"	,"N",014,2})
AADD(aStruX80,{"X80_IPIISE"	,"N",014,2})
AADD(aStruX80,{"X80_IPIOUT"	,"N",014,2})
AADD(aStruX80,{"X80_ESPECI","C",005,0})

cArqX80 := CriaTrab (aStruX80)
dbUseArea(.T., __LocalDriver, cArqX80, "X80")
IndRegua("X80", cArqX80, "X80_TIPO+X80_SUBTIP+X80_DETAL+X80_QUALIF+X80_CFOP")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/82/00 - RAICMS Saidas                                         |
//³               01 - Interestadual                                         |
//³               02 - Exterior                                              |
//³               10 - Totais Saidas                                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX82,{"X82_TIPO"	,"C",002,0})
AADD(aStruX82,{"X82_SUBTIP"	,"C",002,0})
AADD(aStruX82,{"X82_DETAL"	,"C",002,0})
AADD(aStruX82,{"X82_QUALIF"	,"C",002,0})
AADD(aStruX82,{"X82_CFOP"	,"C",004,0})
AADD(aStruX82,{"X82_VLCONT"	,"N",014,2})
AADD(aStruX82,{"X82_BSCALC"	,"N",014,2})
AADD(aStruX82,{"X82_ICMNOR"	,"N",014,2})
AADD(aStruX82,{"X82_ICMFTE"	,"N",014,2})
AADD(aStruX82,{"X82_ICMENT"	,"N",014,2})
AADD(aStruX82,{"X82_ISENTO"	,"N",014,2})
AADD(aStruX82,{"X82_OUTROS"	,"N",014,2})
AADD(aStruX82,{"X82_BASIPI"	,"N",014,2})
AADD(aStruX82,{"X82_IPICRE"	,"N",014,2})
AADD(aStruX82,{"X82_IPIISE"	,"N",014,2})
AADD(aStruX82,{"X82_IPIOUT"	,"N",014,2})

cArqX82	:=	CriaTrab (aStruX82)
dbUseArea(.T., __LocalDriver, cArqX82, "X82")
IndRegua("X82", cArqX82, "X82_TIPO+X82_SUBTIP+X82_DETAL+X82_QUALIF+X82_CFOP")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/85/00 - Debito do Imposto                                     |
//³               10 - Credito do Imposto                                    |
//³               20 - Apuracao dos Saldos                                   |
//³               30 - Obrigacoes a Recolher                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX85,{"X85_TIPO"	,"C",002,0})
AADD(aStruX85,{"X85_SUBTIP"	,"C",002,0})
AADD(aStruX85,{"X85_DETAL"	,"C",002,0})
AADD(aStruX85,{"X85_SAID00"	,"N",014,2})
AADD(aStruX85,{"X85_OTDB00"	,"N",014,2})
AADD(aStruX85,{"X85_ESTC00"	,"N",014,2})
AADD(aStruX85,{"X85_TOTD00"	,"N",014,2})
AADD(aStruX85,{"X85_ENTR10"	,"N",014,2})
AADD(aStruX85,{"X85_OTDC10"	,"N",014,2})
AADD(aStruX85,{"X85_ESTD10"	,"N",014,2})
AADD(aStruX85,{"X85_SBCR10"	,"N",014,2})
AADD(aStruX85,{"X85_SLCR10"	,"N",014,2})
AADD(aStruX85,{"X85_TOTC10"	,"N",014,2})
AADD(aStruX85,{"X85_SLDC20"	,"N",014,2})
AADD(aStruX85,{"X85_SLDD20"	,"N",014,2})
AADD(aStruX85,{"X85_DEDU20"	,"N",014,2})
AADD(aStruX85,{"X85_ICMR20"	,"N",014,2})
AADD(aStruX85,{"X85_ICET30"	,"N",014,2})
AADD(aStruX85,{"X85_ICSD30"	,"N",014,2})
AADD(aStruX85,{"X85_ICAL30"	,"N",014,2})
AADD(aStruX85,{"X85_ICIP30"	,"N",014,2})
AADD(aStruX85,{"X85_OTOB30"	,"N",014,2})
AADD(aStruX85,{"X85_TOOB30"	,"N",014,2})

cArqX85	:=	CriaTrab (aStruX85)
dbUseArea(.T., __LocalDriver, cArqX85, "X85")
IndRegua("X85", cArqX85, "X85_TIPO+X85_SUBTIP+X85_DETAL")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/89/00 - Observacao                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStruX89,{"X89_TIPO"	,"C",002,0})
AADD(aStruX89,{"X89_SUBTIP"	,"C",002,0})
AADD(aStruX89,{"X89_DETAL"	,"C",002,0})
AADD(aStruX89,{"X89_PERFIS"	,"C",006,0})
AADD(aStruX89,{"X89_SEQUEN"	,"N",005,0})
AADD(aStruX89,{"X89_LIVRO"	,"C",002,0})
AADD(aStruX89,{"X89_IEREF"	,"C",014,0})
AADD(aStruX89,{"X89_DOCREF"	,"N",012,0})
AADD(aStruX89,{"X89_MODREF"	,"C",002,0})
AADD(aStruX89,{"X89_DATREF"	,"D",008,0})
AADD(aStruX89,{"X89_ATONOR"	,"C",020,0})
AADD(aStruX89,{"X89_NATNOR"	,"N",005,0})
AADD(aStruX89,{"X89_ANONOR"	,"N",004,0})
AADD(aStruX89,{"X89_CAPNOR"	,"C",030,0})
AADD(aStruX89,{"X89_TEXLIV"	,"C",070,0})

cArqX89 := CriaTrab (aStruX89)
dbUseArea(.T., __LocalDriver, cArqX89, "X89")
IndRegua("X89", cArqX89, "X89_TIPO+X89_SUBTIP+X89_DETAL+X89_PERFIS")

AADD(aRet,{cArqX10,"X10"})
AADD(aRet,{cArqX15,"X15"})
AADD(aRet,{cArqX25,"X25"})
AADD(aRet,{cArqX30,"X30"})
AADD(aRet,{cArqX60,"X60"})
AADD(aRet,{cArqX61,"X61"})
AADD(aRet,{cArqX74,"X74"})
AADD(aRet,{cArqX77,"X77"})
AADD(aRet,{cArqX80,"X80"})
AADD(aRet,{cArqX82,"X82"})
AADD(aRet,{cArqX85,"X85"})
AADD(aRet,{cArqX89,"X89"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/25/00 - Geracao de Registros                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("X25")
For nI:=1 To 4
	RecLock("X25",.T.)
	X25->X25_TIPO	:=	"88"
	X25->X25_SUBTIP	:=	"25"
	X25->X25_DETAL	:=	"00"		
	X25->X25_ORIGEM	:=  Str(nI-1,1)
	X25->X25_ENELET	:=	0
	X25->X25_COMUNI	:=	0
	X25->X25_ATIFIX	:=	0
	X25->X25_OUTROS	:=	0
	X25->(MsUnLock())
Next	

RestArea(aArea)
	
Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SefCfp     ³ Autor ³Gustavo G. Rueda       ³ Data ³ 07.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Parametros usados na geracao do INI                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SefCfp()

Local cValid := ""
Local nI	 := 1
Local nOpcA	 := 2
Local nTraco := 120
Local oDlgGet
Local cArqIni:= "SEF"+SM0->M0_CODIGO+cFilAnt+".CFP"	//Arquivo .CFP por Empresa e Filial

Private	aSel		:= {}
Private aListBox	:= {}
Private	aMsg	  	:= {}
Private	aValid	  	:= {}
Private	aConteudo 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	10 - Mestre do Estabelecimento - Identificacao do Declarante ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aListBox, Upper(OemToAnsi(STR0011)))	; AADD(aSel, .F.); AADD(aMsg, "")					; aAdd (aValid, "")
AADD(aListBox, Replicate("-", nTraco))		; AADD(aSel, .F.); AADD(aMsg, "")					; aAdd (aValid, "")
AADD(aListBox, OemToAnsi(STR0012))			; AADD(aSel, .T.); AADD(aMsg, OemToAnsi(STR0012))	; aAdd (aValid, "CfpValid('','12ADG')")		//"0001 - Finalidade: 1-2-A-D-G"
AADD(aListBox, "") 	  	 					; AADD(aSel, .F.); AADD(aMsg, "")                	; aAdd (aValid, "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	88/10/00 - Dados do documento                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aListBox, Upper(OemToAnsi(STR0013)))	; AADD(aSel, .F.); AADD(aMsg, "")					; aAdd (aValid, "")
AADD(aListBox, Replicate("-", nTraco))		; AADD(aSel, .F.); AADD(aMsg, "")					; aAdd (aValid, "")
AADD(aListBox, OemToAnsi(STR0014))			; AADD(aSel, .T.); AADD(aMsg, OemToAnsi(STR0014))	; aAdd (aValid, "CfpValid('','SN')") 		//"0002 - Com movimento? (S/N)"
AADD(aListBox, OemToAnsi(STR0015))			; AADD(aSel, .T.); AADD(aMsg, OemToAnsi(STR0015))	; aAdd (aValid, "CfpValid('','SN')") 		//"0003 - Alteracao de cadastro? (S/N)"
AADD(aListBox, "") 	  	 					; AADD(aSel, .F.); AADD(aMsg, "")                	; aAdd (aValid, "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	88/10/10 - Dados do Contribuinte                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aListBox, Upper(OemToAnsi(STR0016)))	; AADD(aSel, .F.); AADD(aMsg, "")					; aAdd (aValid, "")
AADD(aListBox, Replicate("-", nTraco))		; AADD(aSel, .F.); AADD(aMsg, "")					; aAdd (aValid, "")
AADD(aListBox, OemToAnsi(STR0017))			; AADD(aSel, .T.); AADD(aMsg, OemToAnsi(STR0017))	; aAdd (aValid, "") 						//"0004 - E-mail do contribuinte"
AADD(aListBox, "") 		   					; AADD(aSel, .F.); AADD(aMsg, "")             		; aAdd (aValid, "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	88/10/20 - Dados do Responsavel                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd (aListBox, Upper(OemToAnsi(STR0018)))	; aAdd (aSel, .F.); aAdd (aMsg, "")		   			; aAdd (aValid, "")
aAdd (aListBox, Replicate("-", nTraco))		; aAdd (aSel, .F.); aAdd (aMsg, "")					; aAdd (aValid, "") 
aAdd (aListBox, OemToAnsi(STR0019))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0019))	; aAdd (aValid, "") 			   		//"0005 - Nome:"
aAdd (aListBox, OemToAnsi(STR0020))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0020))	; aAdd (aValid, "CfpValid('N','')")		//"0006 - CPF/MF:"
aAdd (aListBox, OemToAnsi(STR0021))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0021))	; aAdd (aValid, "CfpValid('N','')")		//"0007 - Telefone:"
aAdd (aListBox, OemToAnsi(STR0022))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0022))	; aAdd (aValid, "")						//"0008 - E-Mail:"
aAdd (aListBox, "")	    					; aAdd (aSel, .F.); aAdd (aMsg, "")            		; aAdd (aValid, "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	88/10/30 - Dados do Contador/Contabilista          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd (aListBox, Upper(OemToAnsi(STR0023)))	; aAdd (aSel, .F.); aAdd (aMsg, "")           	    	; aAdd (aValid, "")
aAdd (aListBox, Replicate("-", nTraco))		; aAdd (aSel, .F.); aAdd (aMsg, "")                	; aAdd (aValid, "")
aAdd (aListBox, OemToAnsi(STR0024))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0024))	; aAdd (aValid, "") 					//"0009 - Nome:"
aAdd (aListBox, OemToAnsi(STR0025))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0025))	; aAdd (aValid, "CfpValid('N','')") 	//"0010 - CPF/MF:"
aAdd (aListBox, OemToAnsi(STR0026))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0026))	; aAdd (aValid, "") 					//"0011 - CRC:"
aAdd (aListBox, OemToAnsi(STR0027))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0027))	; aAdd (aValid, "CfpValid('N','')") 	//"0012 - Telefone 1:"
aAdd (aListBox, OemToAnsi(STR0028))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0028))	; aAdd (aValid, "CfpValid('N','')") 	//"0013 - Telefone 2:"
aAdd (aListBox, OemToAnsi(STR0029))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0029))	; aAdd (aValid, "CfpValid('N','')") 	//"0014 - Fax:"
aAdd (aListBox, OemToAnsi(STR0030))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0030))	; aAdd (aValid, "CfpValid('N','')") 	//"0015 - Caixa postal:"
aAdd (aListBox, OemToAnsi(STR0031))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0031))	; aAdd (aValid, "")						//"0016 - E-Mail:"
aAdd (aListBox, "")   		 				; aAdd (aSel, .F.); aAdd (aMsg, "")                	; aAdd (aValid, "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	88/15/00 - Informacoes Gerais                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd (aListBox, Upper(OemToAnsi(STR0032)))	; aAdd (aSel, .F.); aAdd (aMsg, "")           			; aAdd (aValid, "")
aAdd (aListBox, Replicate("-", nTraco))		; aAdd (aSel, .F.); aAdd (aMsg, "")                 	; aAdd (aValid, "")
aAdd (aListBox, OemToAnsi(STR0033))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0033))	; aAdd (aValid, "CfpValid('D','')") 	//"0017 - Data Exercicio Financeiro (DD/MM/AA):"
aAdd (aListBox, OemToAnsi(STR0034))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0034))	; aAdd (aValid, "CfpValid('','KWH')") 	//"0018 - Consumo de Energia(KWH):"
aAdd (aListBox, "")   			 			; aAdd (aSel, .F.); aAdd (aMsg, "")             		; aAdd (aValid, "")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	88/35 - PRODEPE - Incentivos Fiscais e Financeiros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd (aListBox, Upper(OemToAnsi(STR0035)))	; aAdd (aSel, .F.); aAdd (aMsg, "")           			; aAdd (aValid, "")
aAdd (aListBox, Replicate("-", nTraco))		; aAdd (aSel, .F.); aAdd (aMsg, "")                 	; aAdd (aValid, "")
aAdd (aListBox, OemToAnsi(STR0036))			; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0036))	; aAdd (aValid, "CfpValid('','01')") 	//"0019 - (0) Sem Incentivo / (1) Industria"
aAdd (aListBox, "")   			 			; aAdd (aSel, .F.); aAdd (aMsg, "")             		; aAdd (aValid, "")

For nI := 1 To (Len (aListBox))
	aListBox [nI]	:=	OemToAnsi (aListBox [nI])
	aMsg [nI]		:=	OemToAnsi (aMsg [nI])
Next (nI)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le informacoes do arquivo de configuracao SEF.CFP    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SefLoad(cArqIni)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa ListBox com opcoes para o array da configuracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Define MSDialog oDlgGet Title OemToAnsi(STR0009) From  180, 110 To 550, 700 Pixel Of oMainWnd 	//"Instrucao Normativa - SEF"
@ 010, 020 Say OemToAnsi(STR0010) Size 140, 007 Of oDlgGet Pixel	//"Configuracao dos parametros a serem usados no SEF"
@ 026, 018 To 155, 277 LABEL "" OF oDlgGet Pixel
@ 033, 022 ListBox oListBox Var cVar Fields Header "" On DBLCLICK (SefList (oListBox)) Size 250, 115 Pixel

oListBox:SetArray (aListBox)
oListBox:bLine := {||{aListBox[oListBox:nAt]}}

Define SButton From 165, 220 Type 1 Action (nOpca := 1, oDlgGet:End ()) Enable Of oDlgGet
Define SButton From 165, 248 Type 2 Action (nOpca := 2, oDlgGet:End ()) Enable Of oDlgGet

Activate MSDialog oDlgGet Centered
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava itens no arquivo de configuracao SEF.CFP    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpcA==1)
	GravaIt(cArqIni)
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SefLoad    ³ Autor ³Gustavo G. Rueda       ³ Data ³07.07.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega conteudo do arquivo ini passado como parametro.      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SefLoad(cArqIni)

Local i			:=	0
Local cConteudo	:=	""
Local lRet		:=	.T.

If File (cArqIni)
	For i	:=	1 to Len(aListBox)
		cConteudo	:=	""
		If IsDigit(Substr(aListBox[i],2,4))
			cConteudo	:=	SefLer (Substr(aListBox[i],2,4),,cArqIni)
			If Len(cConteudo)<254
				cConteudo	:=	cConteudo+Space(254-Len(cConteudo))
			EndIf
		Endif
		AADD(aConteudo,cConteudo)
	Next
Else
	For i:=1 to Len(aListBox)
		AADD(aConteudo,Space(254))
	Next
Endif

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SefList    ³ Autor ³Gustavo G. Rueda       ³ Data ³ 07.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza parametro clicado.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SefList (oListBox)

Local oDlgGet2
Local nOpcaGet	:=	2
Local lUpdated	:=	.F.
Local bValid
Local lRet		:=	.T.
Private cCampo	:=	"cCpoItem"

nAt	:=	oListBox:nAt

Private cValid	:=	"{||"+aValid[nAt]+"}"

If aSel[nAt]
	&cCampo	:=	aConteudo[nAt]
	bValid	:=	&(cValid)
	DEFINE MSDIALOG oDlgGet2 TITLE aMsg[nAt] FROM  300,100 TO 400,620 PIXEL OF oListBox
	@ 08, 20 TO 27, 237 LABEL "" OF oDlgGet2 PIXEL
	@ 15, 24 MSGET &cCampo PICTURE "@!" VALID Eval(bValid) SIZE 210, 08 OF oDlgGet2 PIXEL

	DEFINE SBUTTON FROM 032, 182 TYPE 1 ACTION (lUpdated:=.t.,oDlgGet2:End()) ENABLE OF oDlgGet2
	DEFINE SBUTTON FROM 032, 210 TYPE 2 ACTION (lUpdated:=.f.,oDlgGet2:End()) ENABLE OF oDlgGet2

	ACTIVATE MSDIALOG oDlgGet2

	If lUpdated
		aConteudo[nAt]	:=	StrTran(&cCampo,'"',"'")
	Endif
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GravaIt    ³ Autor ³Gustavo G. Rueda       ³ Data ³ 07.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Grava arquivo INI     								       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaIt(cArqIni)

Local	cArqBkp
Local	aGravar	:=	{}
Local	i
Local	lRet	:=	.T.

cArqBkp	:=	StrTran (cArqIni,".CFP",".#CF")
If File(cArqBkp)
	Ferase(cArqBkp)
Endif
FRename(cArqIni,cArqBkp)
nHandle	:=	MSFCREATE(cArqIni)

For i	:=	1 to Len(aListBox)
	If IsDigit(Substr(aListBox[i],2,4))
		AADD(aGravar,"["+Substr(aListBox[i],2,4)+"]="+Rtrim(aConteudo[i])+Chr(13)+Chr(10))
	EndIf
Next
For i	:=	1 to Len(aGravar)
	FWrite(nHandle,aGravar[i],Len(aGravar[i]))
Next
FClose(nHandle)

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SefLer     ³ Autor ³Gustavo G. Rueda       ³ Data ³07.07.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Le o arquivo SEF.CFP                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SefLer(cCPO,lEnd,cArqIni)

Local cIni		:=	""
Local cConteudo	:=	""
Local i			:=	0

lEnd := If(lEnd==NIL,.F.,lEnd)
cCPO := "["+cCPO+"]="

If !File(cArqIni)
	Help(" ",1,cArqIni)
	lContinua	:=	.f.
	lEnd		:=	.T.
	Return(cIni)
Else
	cConteudo	:=	MemoRead(cArqIni)
	nLinhas		:=	MlCount(cConteudo,254)
	For i:=1 to nLinhas
		cLinha	:=	AllTrim(MemoLine(cConteudo,254,i))
		If cCPO$cLinha
			cIni := Substr(cLinha,8)
			Exit
		Endif
	Next
Endif

Return(cIni)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RetCfp     ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna em Array os dados do arquivo SEF.CFP                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RetCfp(lVazio)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³lVazio = .T. - Gera aRetCfp Vazio, para compatibilizacao com o SINTEGRA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cConteudo	:= ""
Local nLinhas	:= 0
Local nI		:= 0
Local cLinha	:= ""
Local aRet		:= {}
Local cItens	:= ""
Local cArqIni	:= "SEF"+SM0->M0_CODIGO+cFilAnt+".CFP"	//Arquivo .CFP por Empresa e Filial

Default lVazio := .F.

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³10: IDENTIFICACAO DO DECLARANTE                                                 ³
³--------------------------------------------------------------------------------³
³0001 - Finalidade: 1-2-A-G-D                                                    ³
³================================================================================³
³88-10-00: DADOS DO DOCUMENTO                                                    ³
³--------------------------------------------------------------------------------³
³0002 - com Movimento? (S/N)	                                                 ³
³0003 - Alteracao de Cadastro? (S/N)                                             ³
³================================================================================³
³88-10-10: DADOS DO CONTRIBUINTE                                                 ³
³--------------------------------------------------------------------------------³
³0004 - E-mail do Contribuinte                                                   ³
³================================================================================³
³88-10-20: DADOS DO RESPONSAVEL                                                  ³
³--------------------------------------------------------------------------------³
³0005 - Nome:                                                                    ³
³0006 - CPF/MF:                                                                  ³
³0007 - Telefone:                                                                ³
³0008 - E-Mail:                                                                  ³
³0009 - Nome:                                                                    ³
³0010 - CPF/MF:                                                                  ³
³0011 - CRC:                                                                     ³
³0012 - Telefone 1:                                                              ³
³0013 - Telefone 2:                                                              ³
³0014 - Fax:                                                                     ³
³0015 - Caixa Postal:                                                            ³
³0016 - E-Mail:                                                                  ³
³================================================================================³
³88-15-00: INFORMACOES GERAIS                                                    ³
³--------------------------------------------------------------------------------³
³0017 - Data Exercicio Financeiro: (DD/MM/AA)                                    ³
³0018 - Consumo de Energia(KWH):                                                 ³
³================================================================================³
³88-35: PRODEPE - Incentivos Fiscais e Financeiros                               ³
³--------------------------------------------------------------------------------³
³0019 - (0) Sem Incentivo / (1) Industria                                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/

cConteudo	:= MemoRead(cArqIni)
nLinhas		:= MlCount(cConteudo, 254)
cItens		:= "001/002/003/004/005/006/007/008/009/010/011/012/013/014/015/016/017/018/019"

For nI := 1 To nLinhas
	cLinha	:=	AllTrim (MemoLine (cConteudo, 254, nI))
	If SubStr(cLinha,2,3) $ cItens
		If lVazio
			AADD(aRet,{""})	
		Else
			AADD(aRet,{SubStr(cLinha,8)})	
		Endif			
	Endif	
Next

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX10    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-10: Identificacao                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX10()

Local aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/10/00 - Dados do Documento       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea ("X10")
X10->(RecLock ("X10",.T.))
X10->X10_TIPO	:=	"88"
X10->X10_SUBTIP	:=	"10"
X10->X10_DETAL	:=	"00"
X10->X10_PEFI00	:=	StrZero (Year (MV_PAR01), 4)+StrZero (Month (MV_PAR01), 2)
X10->X10_DCSU00	:=	IIf(Left(Alltrim(aRetCfp[1][1]),1)=="2","S","N")				//Documento Substituto
X10->X10_MOVI00	:=	IIf(Empty(aRetCfp[2][1]),"S",Left(Alltrim(aRetCfp[2][1]),1))	//Com Movimento
X10->X10_ALCA00	:=	IIf(Empty(aRetCfp[3][1]),"N",Left(Alltrim(aRetCfp[3][1]),1))	//Alteracao de Cadastro
X10->(MsUnLock ())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/10/10 - Contribuinte             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea ("X10")
X10->(RecLock ("X10",.T.))
X10->X10_TIPO	:= "88"
X10->X10_SUBTIP	:= "10"
X10->X10_DETAL	:= "10"
X10->X10_NOMEMP	:= aFisFill (Alltrim(SM0->M0_NOMECOM), 35)
X10->X10_IE		:= aFisFill (aRetDig (SM0->M0_INSC,.F.),14)
X10->X10_CNPJ	:= aFisFill (Num2Chr (Val (SM0->M0_CGC), 14, 0), 14)
X10->X10_TEL1	:= aFisFill (Num2Chr (FisGetTel (SM0->M0_TEL)[3], 12, 0), 12)
X10->X10_FAX	:= aFisFill (Num2Chr (FisGetTel (SM0->M0_FAX)[3], 12, 0), 12)
X10->X10_CXPOST	:= Replicate ("0", 6)
X10->X10_CEP10	:= aFisFill (Num2Chr (Val (SM0->M0_CEPENT), 8, 0), 8)
X10->X10_MAIL	:= aFisFill (aRetCfp[4][1], 50)
X10->(MsUnLock ())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/10/20 - Responsavel              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea ("X10")
X10->(RecLock ("X10",.T.))
X10->X10_TIPO	:=	"88"
X10->X10_SUBTIP	:=	"10"
X10->X10_DETAL	:=	"20"
X10->X10_NOME20	:=	aFisFill(aRetCfp[5][1],40)
X10->X10_CPF	:=	aFisFill(aRetCfp[6][1],11)
X10->X10_TEL1	:=	aFisFill(Num2Chr(FisGetTel(aRetCfp[7][1])[3],12,0),12)
X10->X10_MAIL	:=	aFisFill(aRetCfp[8][1],50)		
X10->(MsUnLock ())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/10/30 - Contador/Contabilista    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea ("X10")
X10->(RecLock ("X10",.T.))
X10->X10_TIPO	:=	"88"
X10->X10_SUBTIP	:=	"10"
X10->X10_DETAL	:=	"30"
X10->X10_NOME30	:=	aFisFill (aRetCfp[09][1], 50)
X10->X10_CPF	:=	aFisFill (aRetDig(aRetCfp[10][1],.F.), 11)
X10->X10_CRC30	:=	aFisFill (aRetCfp[11][1], 11)
X10->X10_TEL1	:=	aFisFill (Num2Chr (FisGetTel (aRetCfp[12][1])[3], 12, 0), 12)
X10->X10_TEL2	:=	aFisFill (Num2Chr (FisGetTel (aRetCfp[13][1])[3], 12, 0), 12)
X10->X10_FAX	:=	aFisFill (Num2Chr (FisGetTel (aRetCfp[14][1])[3], 12, 0), 12)
X10->X10_CXPOST	:=	StrZero(Val(aRetCfp[15][1]),6)
X10->X10_MAIL	:=	aFisFill (aRetCfp[16][1], 50)
X10->(MsUnLock ())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/10/40 - Identificacao do Cliente e do Fornecedor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("R50")
dbGoTop()
While !Eof()
	If R50->A50_UF <> "EX" .And. !(Left(R50->A50_CFOP,1)$"37") .And. ;
		!Empty(Val(R50->A50_CNPJ))
		dbSelectArea("X10")
		If !MsSeek("881040"+R50->A50_IE+R50->A50_CNPJ)
			RecLock("X10",.T.)
			X10_TIPO	:=	"88"
			X10_SUBTIP	:=	"10"
			X10_DETAL	:=	"40"
			X10_CNPJ	:=	R50->A50_CNPJ
			X10_IE		:=	R50->A50_IE
			X10_UF40	:=  R50->A50_UF
			X10_NOMEMP	:=	Upper(R50->A50_NOME)
			X10_DTIN40	:=	MV_PAR01
			X10_DTFI40	:=	MV_PAR02
			X10_SITU40	:=	If(Left(R50->A50_CFOP,1)<"5","2","1")
			MsUnLock()
		Else
			If (("1"$X10->X10_SITU40) .And. Left(R50->A50_CFOP,1)<"5") .Or.;
				(("2"$X10->X10_SITU40) .And. Left(R50->A50_CFOP,1)>="5")
				RecLock("X10",.f.)
					X10->X10_SITU40	:=	"3"
				MsUnLock()
			EndIf
		Endif	
	Endif
	dbSelectArea("R50")
	dbSkip()
Enddo
     
dbSelectArea("R70")
dbGoTop()
While !Eof()
	If R70->A70_UF <> "EX" .And. !(Left(R70->A70_CFOP,1)$"37") .And. ;
		!Empty(Val(R70->A70_CNPJ))
		dbSelectArea("X10")
		If !MsSeek("881040"+R70->A70_IE+R70->A70_CNPJ)
			RecLock("X10",.T.)
			X10_TIPO	:=	"88"
			X10_SUBTIP	:=	"10"
			X10_DETAL	:=	"40"
			X10_CNPJ	:=	R70->A70_CNPJ
			X10_IE		:=	R70->A70_IE
			X10_UF40	:=  R70->A70_UF
			X10_NOMEMP	:=	Upper(R70->A70_NOME)
			X10_DTIN40	:=	MV_PAR01
			X10_DTFI40	:=	MV_PAR02
			X10_SITU40	:=	If(Left(R70->A70_CFOP,1)<"5","2","1")
			MsUnLock()
	Else
			If (("1"$X10->X10_SITU40) .And. Left(R70->A70_CFOP,1)<"5") .Or.;
				(("2"$X10->X10_SITU40) .And. Left(R70->A70_CFOP,1)>="5")
				RecLock("X10",.f.)
					X10->X10_SITU40	:=	"3"
				MsUnLock()
			EndIf
		Endif	
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O aplicativo SEF não esta preparado para recepcionar os registros no modleo 57,                                           ³
	//³a orientação é que seja digitato no SEF como modelo 8 e coloque no campo observação a que documento se faz referencia.    ³
	//³Orientação: SEF/DEF/SINTEGRA - UGST-DRT/SEFAZ - PE                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(R70->A70_OBS) .And. R70->A70_OBS > 0
	   dbSelectArea("X89")
	   RecLock("X89",.T.)
	   X89->X89_TIPO	:=	"88"
	   X89->X89_SUBTIP	:=	"89"
	   X89->X89_DETAL	:=	"00"		
	   X89->X89_PERFIS	:=	StrZero(Year(MV_PAR01),4)+StrZero(Month(MV_PAR01),2)
	   X89->X89_SEQUEN	:= R70->A70_OBS
	   If Left(R70->A70_CFOP,1)<"5"
	      X89->X89_LIVRO:=	"10"
	   ElseIf Left(R70->A70_CFOP,1)>="5"
	      X89->X89_LIVRO:=	"25"                                               
	   Endif   
	   X89->X89_IEREF	:=	R70->A70_IE
	   X89->X89_DOCREF	:=	Val(R70->A70_NFISC)
	   X89->X89_MODREF	:=	R70->A70_MODELO
	   X89->X89_DATREF	:=	R70->A70_EMISS
	   X89->X89_ATONOR	:=	""
	   X89->X89_NATNOR	:=	0
	   X89->X89_ANONOR	:=	0
	   X89->X89_CAPNOR	:=	""
	   X89->X89_TEXLIV	:=	"Referencia ao Modelo CTE 57"
	   MsUnLock()
	EndIf

	dbSelectArea("R70")
	dbSkip()
Enddo

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX15    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-15: Informacoes Gerais                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX15()

Local aArea		:= GetArea()
Local aAreaX80	:= X80->(GetArea())
Local aAreaX82	:= X82->(GetArea())
Local nTotEnt	:= 0
Local nEntCfop	:= 0
Local nTotSai	:= 0
Local nSaiCfop	:= 0
Local nVlrAdic	:= 0
Local nVA		:= 0

dbSelectArea("X80")		//Entrada
dbGoTop()
While !Eof()
	If X80->X80_QUALIF=="00" .And. X80->X80_DETAL<>"10"
		nTotEnt += X80->X80_VLCONT
		If (X80->X80_CFOP$"1111/2111/1113/2113/1406/2406/1551/2551/3551/1552/2552/1553/2553/3553/1554/2554/1555/2555/1601/1602/1603/2603/1604/1919/2919/1923/2923/1924/2924/1933")
			nEntCfop += X80->X80_VLCONT
		Endif
	Endif
	dbSelectArea("X80")
	dbSkip()
Enddo

dbSelectArea("X82")		//Saida
dbGoTop()
While !Eof()
	If X82->X82_QUALIF=="00" .And. X82->X82_DETAL<>"10"
		nTotSai += X82->X82_VLCONT
		If (X82->X82_CFOP$"5111/6111/5112/6112/5113/6113/5114/6114/5122/6122/5123/6123/5412/6412/5551/6551/7551/5552/6552/5553/6553/7553/5554/6554/5555/6555/5601/5602/5603/6603/5919/6919/5922/6922/5923/6923/5924/6924/5929/6929/5932/6932/5933")
			nSaiCfop +=X82->X82_VLCONT
		Endif
	Endif
	dbSelectArea("X82")
	dbSkip()
Enddo

nVA      := ((nTotSai-nSaiCfop)-(nTotEnt-nEntCfop))
nVlrAdic := IIf(nVA<0,88888888888.88,nVA)

X15->(RecLock ("X15",.T.))
X15->X15_TIPO	:=	"88"
X15->X15_SUBTIP	:=	"15"
X15->X15_DETAL	:=	"00"
X15->X15_DTEX	:=	CToD(aRetCfp[17][1]) 	//Data Exercicio Financeiro
X15->X15_CONSUM	:=	Val(aRetCfp[18][1]) 	//Consumo de Energia (kwh)
X15->X15_VLRADI	:=	nVlrAdic
X15->(MsUnLock())

RestArea(aAreaX82)
RestArea(aAreaX80)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX25    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-25: Aquisicao de Bens para Uso/Consumo ou Ativo ³±±
±±³          ³                Fixo                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX25(cAliasSF3)

Local aArea    := GetArea()
Local cOrigem  := ""
Local nEnergia := 0
Local nComunic := 0
Local nAtivFix := 0

If Left(AllTrim((cAliasSF3)->F3_CFO),1)<"5" .And. ;
	(aModNot((cAliasSF3)->F3_ESPECIE)$"06/21" .Or. ;
	AllTrim((cAliasSF3)->F3_CFO)$"1551/1553/2551/2553/3551/3553")

	If Left(AllTrim((cAliasSF3)->F3_CFO),1)=="1" .And. ;
		(cAliasSF3)->F3_ESTADO==SM0->M0_ESTENT //Internas
		cOrigem	:= "0"
    ElseIf Left(AllTrim((cAliasSF3)->F3_CFO),1)=="2" .And. ;
   		Upper((cAliasSF3)->F3_ESTADO)$"SP/RJ/MG/PR/SC/RS" //Sul/Sudeste exceto ES
	 	cOrigem	:= "1"	
	ElseIf Left(AllTrim((cAliasSF3)->F3_CFO),1)=="3"
		cOrigem	:= "3"	
	ElseIf Left(AllTrim((cAliasSF3)->F3_CFO),1)=="2"
		cOrigem	:= "2"	
	Else
		cOrigem	:= "0"	
	Endif			    

	//Conta de Energia Eletrica
	nEnergia := IIf(aModNot((cAliasSF3)->F3_ESPECIE)=="06",(cAliasSF3)->F3_VALICM,0)
	//Servico de Comunicacao	
	nComunic := IIf(aModNot((cAliasSF3)->F3_ESPECIE)=="21",(cAliasSF3)->F3_VALICM+(cAliasSF3)->F3_ICMSCOM,0)
	//Ativo Fixo / Ativo Imobilizado
	nAtivFix := IIf(AllTrim((cAliasSF3)->F3_CFO)$"1551/1553/2551/2553/3551/3553",(cAliasSF3)->F3_VALICM+(cAliasSF3)->F3_ICMSCOM,0)

	dbSelectArea("X25")
	If dbSeek("882500"+cOrigem)	
		RecLock("X25",.F.)
		X25->X25_ENELET	+= nEnergia
		X25->X25_COMUNI	+= nComunic
		X25->X25_ATIFIX	+= nAtivFix
		X25->(MsUnLock())
	Endif
Endif
    
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX30    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-30: Credito Acumulado                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX30()

Local aArea := GetArea()
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/30/00 - Detalhamento da atualizacao do credito ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("APU")
dbGoTop()
While !Eof() 
	If Alltrim(APU->CODIGO) == "009" .And. AllTrim(APU->SUBCOD) == "009.00" .And. APU->VALOR > 0
		RecLock("X30",.T.)
		X30->X30_TIPO	:=	"88"
		X30->X30_SUBTIP	:=	"30"
		X30->X30_DETAL	:=	"00"
		X30->X30_CTCR00	:=	1
		X30->X30_UTCR00	:=	0		
		X30->X30_RECO00	:=	""
		X30->X30_NPRO00	:=	Space(30)
		X30->X30_VCRE00	:=	APU->VALOR
		MsUnLock()
	Endif

	If Alltrim(APU->CODIGO) == "006" .And. AllTrim(APU->SUBCOD) == "006.00" .And. APU->VALOR > 0
		RecLock("X30",.T.)
		X30->X30_TIPO	:=	"88"
		X30->X30_SUBTIP	:=	"30"
		X30->X30_DETAL	:=	"00"
		X30->X30_CTCR00	:=	3
		X30->X30_UTCR00	:=	0		
		X30->X30_RECO00	:=	"N"
		X30->X30_NPRO00	:=	Space(30)
		X30->X30_VCRE00	:=	APU->VALOR
		MsUnLock()
	Endif

	dbSelectArea("APU")	
	dbSkip()
Enddo

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SefRegX35 ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 05.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-35: Incentivos Fiscais e Financeiros            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SefRegX35(nCodApu)

Local aArea		:= GetArea()
Local cTabApu	:= Left(AllTrim(SuperGetMv("MV_SEF02")),2)		//Tabela de Apuracao PRODEPE cadastrada pelo Cliente no SX5
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/35/00 - PRODEPE Industria - Credito Presumido  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("X35")
dbSetOrder(1)
If !dbSeek("883500"+StrZero(nCodApu,2))
	X35->(RecLock ("X35",.T.))
	X35->X35_TIPO	:= "88"
	X35->X35_SUBTIP	:= "35"
	X35->X35_DETAL	:= "00"
	X35->X35_CODAPU	:= StrZero(nCodApu,2)
	X35->X35_PECR00	:= Val(Tabela(cTabApu,StrZero(nCodApu,2)))	//Percentual de Incentivo (Tabela do SX5 - Tabela de Apuracoes (PRODEPE))
Else
	X35->(RecLock ("X35",.F.))
Endif
X35->X35_SANI00	+= 0				//Saidas Nao Incentivadas de Produtos Incentivados
X35->X35_SAII00	+= 0				//Saidas Incentivadas de Produtos Incentivados
X35->X35_SAIN00	+= 0				//Saidas Incentivadas de Produtos Incentivados para fora do Nordeste
X35->(MsUnLock())

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX35    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 05.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-35: Incentivos Fiscais e Financeiros            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX35()

Local aArea 	:= GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro 88/35/30 - PRODEPE Frete na Saida - Industria     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea ("X35")
X35->(RecLock ("X35",.T.))
X35->X35_TIPO	:= "88"
X35->X35_SUBTIP	:= "35"
X35->X35_DETAL	:= "30"
X35->X35_CIF30	:= 0		//Valor do Frete CIF - Saida do Nordeste
X35->X35_FOB30	:= 0		//Valor do Frete FOB - Saida do Nordeste
X35->(MsUnLock())

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Regx60        ³ Autor ³Sergio S. Fuzinaka ³ Data ³ 01.08.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-60: Mapa Resumo - ECF                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX60()

Local aArea		:= GetArea()
Local aAreaM60	:= M60->(GetArea())
Local aAreaA60	:= A60->(GetArea())
Local nIniEquip	:= 0
Local nFimEquip := 0
Local nVbru00	:= 0
Local nVliq00	:= 0
Local nTIcmD00	:= 0
Local aRegX60	:= {}
Local nPosX60	:= 0
Local nX		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Registro Tipo 88-60-00  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("M60")
dbGoTop()
nIniEquip := Val(M60->M60_PDV)
While !Eof()
	dbSelectArea("X60")
	RecLock("X60",.T.)
	X60->X60_TIPO	:=	"88"
	X60->X60_SUBTIP	:=	"60"
	X60->X60_DETAL	:=	"00"
	X60->X60_QUALIF	:=	"0"
	X60->X60_EMISS	:=	M60->M60_EMISS
	X60->X60_NUEQ00	:=	nIniEquip
	X60->X60_NUUL00	:=	0
	X60->X60_VBRU00	:=	M60->M60_VENDA
	X60->X60_VLIQ00	:=	M60->M60_VLIQ
	X60->X60_ICMD00	:=	M60->M60_ICMSD
	X60->X60_LANC00	:=	Space(12)
	X60->X60_CFOP00	:=	"5101"
	X60->X60_OBS00	:=	"N"
	MsUnLock()

	nVbru00  += M60->M60_VENDA
	nVliq00	 += M60->M60_VLIQ
	nTIcmD00 += M60->M60_ICMSD

	dbSelectArea("M60")
	nFimEquip := Val(M60->M60_PDV)
	dbSkip()
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totalizando Registro Tipo 88-60-00  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea ("X60")
RecLock("X60",.T.)
X60->X60_TIPO	:=	"88"
X60->X60_SUBTIP	:=	"60"
X60->X60_DETAL	:=	"00"
X60->X60_QUALIF	:=	"1"
X60->X60_NUEQ00	:=	nIniEquip
X60->X60_NUUL00	:=	0
X60->X60_VBRU00	:=	nVbru00
X60->X60_VLIQ00	:=	nVliq00
X60->X60_ICMD00	:=	nTIcmD00
X60->X60_LANC00	:=	Space(12)
X60->X60_CFOP00	:=	"0000"
X60->X60_OBS00	:=	""
MsUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Registro Tipo 88-60-10  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("A60")
dbGoTop()
While !Eof()
	If IsAlpha(Left(A60->A60_SITTRI,1))
		dbSelectArea ("X60")
		RecLock("X60",.T.)
		X60->X60_TIPO	:= "88"
		X60->X60_SUBTIP	:= "60"
		X60->X60_DETAL	:= "10"
		X60->X60_QUALIF	:= "0"
		X60->X60_EMISS	:= A60->A60_EMISS
		X60->X60_SITT10	:= A60->A60_SITTRI
		X60->X60_VLRA10	:= A60->A60_VALOR
		X60->X60_DEB10	:= 0
		MsUnLock()

		nPosX60 := Ascan(aRegX60, {|x| x[1]==A60->A60_SITTRI})
		If nPosX60 == 0
			AADD(aRegX60,{A60->A60_SITTRI,A60->A60_VALOR,0})
		Else
			aRegX60[nPosX60][2] += A60->A60_VALOR
			aRegX60[nPosX60][3] += 0
		Endif			
	Endif

	If IsDigit(Left(A60->A60_SITTRI,1))
		dbSelectArea ("X60")
		RecLock("X60",.T.)
		X60->X60_TIPO	:= "88"
		X60->X60_SUBTIP	:= "60"
		X60->X60_DETAL	:= "10"
		X60->X60_QUALIF	:= "0"
		X60->X60_EMISS	:= A60->A60_EMISS
		X60->X60_SITT10	:= A60->A60_SITTRI
		X60->X60_VLRA10	:= A60->A60_VALOR
		X60->X60_DEB10	:= NoRound(A60->A60_VALOR * (Val(A60->A60_SITTRI)/10000))
		MsUnLock()

		nPosX60 := Ascan(aRegX60, {|x| x[1]==A60->A60_SITTRI})
		If nPosX60 == 0
			AADD(aRegX60,{A60->A60_SITTRI,A60->A60_VALOR,NoRound(A60->A60_VALOR * (Val(A60->A60_SITTRI)/10000))})
		Else
			aRegX60[nPosX60][2] += A60->A60_VALOR
			aRegX60[nPosX60][3] += NoRound(A60->A60_VALOR * (Val(A60->A60_SITTRI)/10000))
		Endif
	Endif
	
	dbSelectArea("A60")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totalizando Registro Tipo 88-60-10  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aRegX60)
	dbSelectArea ("X60")
	RecLock("X60",.T.)
	X60->X60_TIPO	:= "88"
	X60->X60_SUBTIP	:= "60"
	X60->X60_DETAL	:= "10"
	X60->X60_QUALIF	:= "1"
	X60->X60_SITT10	:= aRegX60[nX][1]
	X60->X60_VLRA10	:= aRegX60[nX][2]
	X60->X60_DEB10	:= aRegX60[nX][3]
	MsUnLock()
Next

dbSelectArea("X60")
dbGoTop()
While X60->(!Eof())
	Reclock("X60",.F.)
	X60->X60_NUUL00 := nFimEquip
	MsUnlock()
	dbSkip()
EndDo

RestArea(aAreaA60)
RestArea(aAreaM60)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX61    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-61-00: Resumo Diario                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX61()

Local aArea     := GetArea()
Local aAreaSD2  := SD2->(GetArea())
Local aAreaSB1  := SB1->(GetArea())
Local aAreaR61  := R61->(GetArea())
Local cProd   	:= ""
Local cNcm      := ""

If (Mv_Par11==2 .Or. Mv_Par11==3)
	dbSelectArea("R61")
	dbGoTop()
	While R61->(!Eof())
		If R61->A61_MODELO <> "18"
			dbSelectArea("SD2")
			dbSetOrder(3)
		    If SD2->(MsSeek(xFilial("SD2")+R61->A61_NUMINI+R61->A61_SERIE))
			    While SD2->(!Eof() .And. D2_DOC+D2_SERIE == R61->A61_NUMINI+R61->A61_SERIE)
			    	If SD2->D2_EMISSAO == R61->A61_EMISS
						SB1->(MsSeek(xFilial("SB1")+SD2->D2_COD))
						A940LoadPro("S",@cNcm,@cProd,,.T.)						
			            dbSelectArea("X61")
			            If !MsSeek(cProd)
			            	RecLock("X61",.T.)
						    X61->X61_TIPO	:= "88"
						    X61->X61_SUBTIP	:= "61"
						    X61->X61_DETAL	:= "00"		
						    X61->X61_EMISS	:= R61->A61_EMISS	
						    X61->X61_MODELO	:= R61->A61_MODELO
						    X61->X61_SERIE	:= FisGetSer(R61->A61_SERIE,"61")
						    X61->X61_SUBSER	:= Space(02)
						    X61->X61_ORDINI	:= R61->A61_NUMINI 	
						    X61->X61_ORDFIM	:= R61->A61_NUMFIM	
						    X61->X61_CODPRO	:= cProd
						    X61->X61_SDOC	:= R61->A61_SDOC
						Else
						    RecLock("X61",.F.)    
						Endif    
					    X61->X61_QTDPRO	+= SD2->D2_QUANT	
					    X61->X61_VLRPRO	+= SD2->D2_TOTAL	
					    X61->X61_BSICMS	+= SD2->D2_BASEICM	
					    X61->X61_ALQPRO	:= SD2->D2_PICM	
					    X61->X61_VLRICM	+= SD2->D2_VALICM	
					    MsUnLock()
			    	Endif
			    	dbSelectArea("SD2")
			    	dbSkip()
			    EndDo	
			Endif
		Endif
		dbSelectArea("R61")
		dbSkip()
	Enddo
Endif

RestArea(aAreaSB1)
RestArea(aAreaSD2)
RestArea(aAreaR61)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX74    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-74-00: Totais do Inventario                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RegX74()

Local aArea    := GetArea()
Local aAreaR74 := R74->(GetArea())
Local cCodNBM  := ""

dbSelectArea ("R74")
dbGoTop()
While !Eof()
    
	If SB1->(MsSeek(xFilial("SB1")+R74->CODIGO))
    	cCodNBM := STRTRAN(ALLTRIM(SB1->B1_POSIPI),".","")
    Else
		cCodNBM := ""
    Endif	

	dbSelectArea("X74")
	If !MsSeek(R74->SITUACA+cCodNBM)
		RecLock("X74",.T.)
		X74->X74_TIPO	:= "88"
		X74->X74_SUBTIP	:= "74"
		X74->X74_DETAL	:= "00"
		X74->X74_CODPOS	:= R74->SITUACA
		X74->X74_CODNBM	:= cCodNBM
		X74->X74_CODITE	:= "1"
		X74->X74_QUALIF	:= "2"
	Else
		RecLock("X74",.F.)
	Endif
	X74->X74_VLRSIT	+= R74->CUSTO	
	MsUnLock()
	dbSelectArea("R74")
	dbSkip()
Enddo

RestArea(aAreaR74)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX77    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-77-00: Detalhamento de Ajustes da Apuracao      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX77()

Local aArea 	:= GetArea()
Local nSldDev	:= 0
Local cCodigo	:= "002/003/006/007/012"
Local cSubCod	:= "002.00/003.00/006.00/007.00/012.00"

dbSelectArea("APU")
dbGoTop()  
While !Eof()
	If APU->CODIGO=="011"	///Saldo Devedor (Debito - Credito)
		nSldDev := APU->VALOR
	Endif 
	If APU->CODIGO $ cCodigo .And. Alltrim(APU->SUBCOD) $ cSubCod .And. !Empty(APU->VALOR)
		dbSelectArea ("X77")
		RecLock("X77",.T.)
		X77->X77_TIPO	:=	"88"
		X77->X77_SUBTIP	:=	"77"
		X77->X77_DETAL	:=	"00"
		Do Case
			//Outros Debitos
			Case APU->CODIGO=="002" .And. Alltrim(APU->SUBCOD)=="002.00"
				X77->X77_QUALIF	:=	"02"
				X77->X77_DESCRI	:=	"02Z"
			//Estorno de Creditos
			Case APU->CODIGO=="003" .And. Alltrim(APU->SUBCOD)=="003.00"
				X77->X77_QUALIF	:=	"03"
				X77->X77_DESCRI	:=	"03Z"				
			//Outros Creditos
			Case APU->CODIGO=="006" .And. Alltrim(APU->SUBCOD)=="006.00"
				X77->X77_QUALIF	:=	"06"
				X77->X77_DESCRI	:=	"06Z"
			//Estorno de Debitos
			Case APU->CODIGO=="007" .And. Alltrim(APU->SUBCOD)=="007.00"
				X77->X77_QUALIF	:=	"07"
				X77->X77_DESCRI	:=	"07Z"
			//Deducoes
			Case APU->CODIGO=="012" .And. Alltrim(APU->SUBCOD)=="012.00"
				X77->X77_QUALIF	:=	"13"
				X77->X77_DESCRI	:=	"13Z"
		EndCase
		X77->X77_VLR   	:=	APU->VALOR
		X77->X77_PERFIS	:=	StrZero(Year(MV_PAR01),4)+StrZero(Month(MV_PAR01),2)
		X77->X77_NUMPRO	:=	Replicate("0",30)
		X77->X77_CODAPU :=	IIf(Val(aRetCfp[19][1])==1,2,0)	//Codigo de Apuracao PRODEPE
		MsUnLock()
	Endif
	dbSelectArea("APU")
	dbSkip()
Enddo

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX80    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-80: RAICMS - Entradas                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX80(cAliasSF3)

Local aArea  := GetArea()
Local cCfop  := StrZero(Val((cAliasSF3)->F3_CFO),4)
Local lImpSt := GetNewPar("MV_IMPST",.F.)
	
If Left(cCfop,1)$"123" .And. (Mv_Par11==1 .Or. Mv_Par11==3)		//Movimento de Entradas
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 88/80/00 - RAICMS - Entradas Internas               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Left(cCfop,1) == "1"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais por CFO                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (X80->(MsSeek ("888000"+"00"+cCfop)))
			X80->(RecLock ("X80", .F.)) 
		Else
			X80->(RecLock ("X80", .T.))
			X80->X80_TIPO	:=	"88"
			X80->X80_SUBTIP	:=	"80"
			X80->X80_DETAL	:=	"00"
			X80->X80_QUALIF	:=	"00"
			X80->X80_CFOP	:=	cCfop
			X80->X80_ESPECI	:=	(cAliasSF3)->F3_ESPECIE
	  	EndIf
		X80->X80_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X80->X80_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X80->X80_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		If !lImpSt		
			X80->X80_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		Endif
		X80->X80_ICMENT	+=	0
		X80->X80_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X80->X80_OUTROS	+=	(cAliasSF3)->F3_OUTRICM
     	
		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X80->X80_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X80->X80_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X80->X80_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X80->X80_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X80->(MsUnLock())		  	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais por Entradas Internas                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	If X80->(MsSeek ("888000"+"01"+"0000"))
			X80->(RecLock ("X80", .F.)) 
		Else
			X80->(RecLock ("X80", .T.))
			X80->X80_TIPO	:=	"88"
			X80->X80_SUBTIP	:=	"80"
			X80->X80_DETAL	:=	"00"
			X80->X80_QUALIF	:=	"01"
			X80->X80_CFOP	:=	"0000"
		EndIf
		X80->X80_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X80->X80_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X80->X80_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		If !lImpSt		
			X80->X80_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		Endif
		X80->X80_ICMENT	+=	0
		X80->X80_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X80->X80_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X80->X80_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X80->X80_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X80->X80_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X80->X80_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		MsUnLock()			
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 88/80/01 - RAICMS - Entradas Interestaduais         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Left(cCfop,1) == "2"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais por CFO                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (X80->(MsSeek ("888001"+"00"+cCfop)))
			X80->(RecLock ("X80", .F.)) 
		Else
			X80->(RecLock ("X80", .T.))
			X80->X80_TIPO	:=	"88"
			X80->X80_SUBTIP	:=	"80"
			X80->X80_DETAL	:=	"01"
			X80->X80_QUALIF	:=	"00"
			X80->X80_CFOP	:=	cCfop
			X80->X80_ESPECI	:=	(cAliasSF3)->F3_ESPECIE			
	  	EndIf
		X80->X80_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X80->X80_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X80->X80_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		If !lImpSt		
			X80->X80_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		Endif
		X80->X80_ICMENT	+=	0
		X80->X80_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X80->X80_OUTROS	+=	(cAliasSF3)->F3_OUTRICM 
		
		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X80->X80_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X80->X80_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X80->X80_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X80->X80_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X80->(MsUnLock())		  	
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Sul/Suldeste                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    	
		If Upper((cAliasSF3)->F3_ESTADO) $ "SP/RJ/MG/PR/SC/RS" //Sul/Sudeste exceto ES
		  	If X80->(MsSeek ("888001"+"02"+"0000"))
				X80->(RecLock ("X80", .F.)) 
			Else
				X80->(RecLock ("X80", .T.))
				X80->X80_TIPO	:=	"88"
				X80->X80_SUBTIP	:=	"80"
				X80->X80_DETAL	:=	"01"
				X80->X80_QUALIF	:=	"02"
				X80->X80_CFOP	:=	"0000"
				X80->X80_ESPECI	:=	(cAliasSF3)->F3_ESPECIE	
			EndIf
			X80->X80_VLCONT	+=	(cAliasSF3)->F3_VALCONT
			X80->X80_BSCALC	+=	(cAliasSF3)->F3_BASEICM
			X80->X80_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
			If !lImpSt		
				X80->X80_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
			Endif
			X80->X80_ICMENT	+=	0
			X80->X80_ISENTO	+=	(cAliasSF3)->F3_ISENICM
			X80->X80_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

			If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
				X80->X80_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
				X80->X80_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
				X80->X80_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
				X80->X80_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
			Endif
			X80->(MsUnLock())			
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais por Entradas Interestaduais                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	If X80->(MsSeek ("888001"+"01"+"0000"))
			X80->(RecLock ("X80", .F.)) 
		Else
			X80->(RecLock ("X80", .T.))
			X80->X80_TIPO	:=	"88"
			X80->X80_SUBTIP	:=	"80"
			X80->X80_DETAL	:=	"01"
			X80->X80_QUALIF	:=	"01"
			X80->X80_CFOP	:=	"0000"
		EndIf
		X80->X80_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X80->X80_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X80->X80_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		If !lImpSt		
			X80->X80_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		Endif
		X80->X80_ICMENT	+=	0
		X80->X80_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X80->X80_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X80->X80_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X80->X80_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X80->X80_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X80->X80_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X80->(MsUnLock ())			
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 88/80/02 - RAICMS - Entradas do Exterior            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Left(cCfop,1) == "3"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais por CFO                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (X80->(MsSeek ("888002"+"00"+cCfop)))
			X80->(RecLock ("X80", .F.)) 
		Else
			X80->(RecLock ("X80", .T.))
			X80->X80_TIPO	:=	"88"
			X80->X80_SUBTIP	:=	"80"
			X80->X80_DETAL	:=	"02"
			X80->X80_QUALIF	:=	"00"
			X80->X80_CFOP	:=	cCfop
			X80->X80_ESPECI	:=	(cAliasSF3)->F3_ESPECIE			
	  	EndIf
		X80->X80_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X80->X80_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X80->X80_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		If !lImpSt		
			X80->X80_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		Endif
		X80->X80_ICMENT	+=	0
		X80->X80_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X80->X80_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X80->X80_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X80->X80_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X80->X80_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X80->X80_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
    	Endif
		X80->(MsUnLock ())		  	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais das Entradas do Exterior                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	If X80->(MsSeek ("888002"+"01"+"0000"))
			X80->(RecLock ("X80", .F.)) 
		Else
			X80->(RecLock ("X80", .T.))
			X80->X80_TIPO	:=	"88"
			X80->X80_SUBTIP	:=	"80"
			X80->X80_DETAL	:=	"02"
			X80->X80_QUALIF	:=	"01"
			X80->X80_CFOP	:=	"0000"
		EndIf
		X80->X80_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X80->X80_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X80->X80_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		If !lImpSt		
			X80->X80_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		Endif
		X80->X80_ICMENT	+=	0
		X80->X80_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X80->X80_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X80->X80_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X80->X80_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X80->X80_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X80->X80_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X80->(MsUnLock())
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 88/80/10 - RAICMS - Total Geral                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
    If Left(cCfop,1) $ "123"
   	  	If X80->(MsSeek ("888010"+"00"+"0000"))
			X80->(RecLock ("X80", .F.)) 
		Else
			X80->(RecLock ("X80", .T.))
			X80->X80_TIPO	:=	"88"
			X80->X80_SUBTIP	:=	"80"
			X80->X80_DETAL	:=	"10"
			X80->X80_QUALIF	:=	"00"
			X80->X80_CFOP	:=	"0000"
		EndIf
		X80->X80_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X80->X80_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X80->X80_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		If !lImpSt		
			X80->X80_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET   
		Endif
		X80->X80_ICMENT	+=	0
		X80->X80_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X80->X80_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X80->X80_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X80->X80_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X80->X80_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X80->X80_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X80->(MsUnLock())
	Endif
EndIf

RestArea (aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX82    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-82: RAICMS - Saidas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX82(cAliasSF3)

Local aArea   := GetArea()
Local cCfop   := StrZero(Val((cAliasSF3)->F3_CFO),4)
	
If Left(cCfop,1)$"567" .And. (Mv_Par11==2 .Or. Mv_Par11==3)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 88/82/00 - RAICMS - Saidas Internas                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Left(cCfop,1) == "5"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais por CFO                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (X82->(MsSeek ("888200"+"00"+cCfop)))
			X82->(RecLock ("X82", .F.)) 
		Else
			X82->(RecLock ("X82", .T.))
			X82->X82_TIPO	:=	"88"
			X82->X82_SUBTIP	:=	"82"
			X82->X82_DETAL	:=	"00"
			X82->X82_QUALIF	:=	"00"
			X82->X82_CFOP	:=	cCfop
	  	EndIf
		X82->X82_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X82->X82_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X82->X82_ICMNOR	+=	IIf ((cAliasSF3)->F3_VALCONT >0,(cAliasSF3)->F3_VALICM,0) 
		X82->X82_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		X82->X82_ICMENT	+=	0
		X82->X82_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X82->X82_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X82->X82_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X82->X82_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X82->X82_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X82->X82_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X82->(MsUnLock())		  	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	If X82->(MsSeek ("888200"+"01"+"0000"))
			X82->(RecLock ("X82", .F.)) 
		Else
			X82->(RecLock ("X82", .T.))
			X82->X82_TIPO	:=	"88"
			X82->X82_SUBTIP	:=	"82"
			X82->X82_DETAL	:=	"00"
			X82->X82_QUALIF	:=	"01"
			X82->X82_CFOP	:=	"0000"
		EndIf
		X82->X82_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X82->X82_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X82->X82_ICMNOR	+=	IIf ((cAliasSF3)->F3_VALCONT >0,(cAliasSF3)->F3_VALICM,0)
		X82->X82_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		X82->X82_ICMENT	+=	0
		X82->X82_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X82->X82_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X82->X82_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X82->X82_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X82->X82_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X82->X82_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X82->(MsUnLock())
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 88/82/01 - RAICMS - Saida Interestaduais            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Left(cCfop,1) == "6"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais por CFO                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (X82->(MsSeek ("888201"+"00"+cCfop)))
			X82->(RecLock ("X82", .F.)) 
		Else
			X82->(RecLock ("X82", .T.))
			X82->X82_TIPO	:=	"88"
			X82->X82_SUBTIP	:=	"82"
			X82->X82_DETAL	:=	"01"
			X82->X82_QUALIF	:=	"00"
			X82->X82_CFOP	:=	cCfop
	  	EndIf
		X82->X82_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X82->X82_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X82->X82_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		X82->X82_ICMFTE	+=	0
		X82->X82_ICMENT	+=	(cAliasSF3)->F3_ICMSRET
		X82->X82_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X82->X82_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X82->X82_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X82->X82_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X82->X82_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X82->X82_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X82->(MsUnLock())		  	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	If X82->(MsSeek ("888201"+"01"+"0000"))
			X82->(RecLock ("X82", .F.)) 
		Else
			X82->(RecLock ("X82", .T.))
			X82->X82_TIPO	:=	"88"
			X82->X82_SUBTIP	:=	"82"
			X82->X82_DETAL	:=	"01"
			X82->X82_QUALIF	:=	"01"
			X82->X82_CFOP	:=	"0000"
		EndIf
		X82->X82_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X82->X82_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X82->X82_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		X82->X82_ICMFTE	+=	0
		X82->X82_ICMENT	+=	(cAliasSF3)->F3_ICMSRET
		X82->X82_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X82->X82_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X82->X82_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X82->X82_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X82->X82_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X82->X82_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X82->(MsUnLock ())
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 88/82/02 - RAICMS - Saida do Exterior               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Left(cCfop,1) == "7"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais por CFO                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (X82->(MsSeek ("888202"+"00"+cCfop)))
			X82->(RecLock ("X82", .F.)) 
		Else
			X82->(RecLock ("X82", .T.))
			X82->X82_TIPO	:=	"88"
			X82->X82_SUBTIP	:=	"82"
			X82->X82_DETAL	:=	"02"
			X82->X82_QUALIF	:=	"00"
			X82->X82_CFOP	:=	cCfop
	  	EndIf
		X82->X82_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X82->X82_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X82->X82_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		X82->X82_ICMFTE	+=	0
		X82->X82_ICMENT	+=	0
		X82->X82_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X82->X82_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X82->X82_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X82->X82_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X82->X82_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X82->X82_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X82->(MsUnLock())		  	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totais                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	If X82->(MsSeek ("888202"+"01"+"0000"))
			X82->(RecLock ("X82", .F.)) 
		Else
			X82->(RecLock ("X82", .T.))
			X82->X82_TIPO	:=	"88"
			X82->X82_SUBTIP	:=	"82"
			X82->X82_DETAL	:=	"02"
			X82->X82_QUALIF	:=	"01"
			X82->X82_CFOP	:=	"0000"
		EndIf
		X82->X82_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X82->X82_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X82->X82_ICMNOR	+=	(cAliasSF3)->F3_VALICM 
		X82->X82_ICMFTE	+=	0
		X82->X82_ICMENT	+=	0
		X82->X82_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X82->X82_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X82->X82_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X82->X82_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X82->X82_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X82->X82_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X82->(MsUnLock())
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro 88/82/10 - RAICMS - Total Geral                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
    If Left(cCfop,1) $ "567"
   	  	If X82->(MsSeek ("888210"+"00"+"0000"))
			X82->(RecLock ("X82", .F.)) 
		Else
			X82->(RecLock ("X82", .T.))
			X82->X82_TIPO	:=	"88"
			X82->X82_SUBTIP	:=	"82"
			X82->X82_DETAL	:=	"10"
			X82->X82_QUALIF	:=	"00"
			X82->X82_CFOP	:=	"0000"
		EndIf
		X82->X82_VLCONT	+=	(cAliasSF3)->F3_VALCONT
		X82->X82_BSCALC	+=	(cAliasSF3)->F3_BASEICM
		X82->X82_ICMNOR	+=	IIf ((cAliasSF3)->F3_VALCONT >0,(cAliasSF3)->F3_VALICM,0)
		
		If Left(Alltrim((cAliasSF3)->F3_CFO),1) == "5"
			X82->X82_ICMFTE	+=	(cAliasSF3)->F3_ICMSRET
		ElseIf Left(Alltrim((cAliasSF3)->F3_CFO),1) == "6"
			X82->X82_ICMENT	+=	(cAliasSF3)->F3_ICMSRET
		Endif
		
		X82->X82_ISENTO	+=	(cAliasSF3)->F3_ISENICM
		X82->X82_OUTROS	+=	(cAliasSF3)->F3_OUTRICM

		If !(AModNot((cAliasSF3)->F3_ESPECIE)$"07#08#09#10#11")
			X82->X82_BASIPI	+=	(cAliasSF3)->F3_BASEIPI
			X82->X82_IPICRE	+=	(cAliasSF3)->F3_VALIPI 
			X82->X82_IPIISE	+=	(cAliasSF3)->F3_ISENIPI
			X82->X82_IPIOUT	+=	(cAliasSF3)->F3_OUTRIPI
		Endif
		X82->(MsUnLock())
    EndIf
EndIf

RestArea (aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX85    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-85 - RAICMS - Apuracao  e 88-82 - ECF           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX85()

Local aArea      := GetArea()
Local aAreaX60   := X60->(GetArea())
Local nTotCre    := 0
Local nTotDeb    := 0
Local nCpo8X8520 := 0
Local nTotVlr    := 0
Local nTotIsen   := 0
Local nTotOut    := 0
Local nTotIcms   := 0
Local nTotST     := 0
Local nTotISS    := 0
Local nICSD30    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravando Notas Fiscais de Saida - ECF               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
dbSelectArea("X60")
dbGoTop()
While !Eof()
	If  X60->X60_SUBTIP+X60->X60_DETAL+X60->X60_QUALIF=="60100"
		If Left(Alltrim(X60->X60_SITT10),1)=="I"
			nTotVlr  += X60->X60_VLRA10		
			nTotIsen += X60->X60_VLRA10
		Endif

		If Left(Alltrim(X60->X60_SITT10),1)=="N"
			nTotVlr  += X60->X60_VLRA10		
			nTotOut  += X60->X60_VLRA10
		Endif
		If Left(Alltrim(X60->X60_SITT10),1)=="F"
			nTotVlr  += X60->X60_VLRA10		
			nTotST   += X60->X60_VLRA10
		Endif

		If Alltrim(X60->X60_SITT10)=="ISS"
			nTotVlr  += X60->X60_VLRA10		
			nTotISS  += X60->X60_VLRA10
		Endif

		If IsDigit(Left(Alltrim(X60->X60_SITT10),1))
			nTotVlr  += X60->X60_VLRA10		
			nTotIcms += NoRound(X60->X60_VLRA10 * (Val(X60->X60_SITT10)/10000))
		Endif
	Endif
	dbSelectArea("X60")
	dbSkip()
Enddo

If nTotVlr > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registros de Saidas - Total Detalhe 00              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	dbSelectArea("X82")
	If !MsSeek("888200005101")	//Saida Interna
		RecLock("X82",.T.)	
		X82->X82_TIPO	:=	"88"
		X82->X82_SUBTIP	:=	"82"
		X82->X82_DETAL	:=	"00"
		X82->X82_QUALIF	:=	"00"
		X82->X82_CFOP	:=	"5101"
	Else
		RecLock("X82",.F.)	
	Endif			
	X82->X82_VLCONT	+=	nTotVlr
	X82->X82_BSCALC	+=	nTotVlr - (nTotST+nTotIsen+nTotOut)
	X82->X82_ICMNOR	+=	nTotIcms
	X82->X82_ICMFTE	+=	0
	X82->X82_ICMENT	+=	0
	X82->X82_ISENTO	+=	nTotIsen + nTotOut
	X82->X82_OUTROS	+=	0
	X82->X82_BASIPI	+=	0
	X82->X82_IPICRE	+=	0
	X82->X82_IPIISE	+=	0
	X82->X82_IPIOUT	+=	0
	MsUnLock()			
		
	If !MsSeek("88820001")
		RecLock("X82",.T.)	
		X82->X82_TIPO	:=	"88"
		X82->X82_SUBTIP	:=	"82"
		X82->X82_DETAL	:=	"00"
		X82->X82_QUALIF	:=	"01"
		X82->X82_CFOP	:=	"0000"
	Else
		RecLock("X82",.F.)	
	Endif	
	X82->X82_VLCONT	+=	nTotVlr
	X82->X82_BSCALC	+=	nTotVlr - (nTotST+nTotIsen+nTotOut)
	X82->X82_ICMNOR	+=	nTotIcms
	X82->X82_ICMFTE	+=	0
	X82->X82_ICMENT	+=	0
	X82->X82_ISENTO	+=	nTotIsen + nTotOut
	X82->X82_OUTROS	+=	0
	X82->X82_BASIPI	+=	0
	X82->X82_IPICRE	+=	0
	X82->X82_IPIISE	+=	0
	X82->X82_IPIOUT	+=	0
	MsUnLock()

	If !MsSeek("888210")		//Total Geral das Saidas
		RecLock("X82",.T.)
		X82->X82_TIPO	:=	"88"
		X82->X82_SUBTIP	:=	"82"
		X82->X82_DETAL	:=	"10"
		X82->X82_QUALIF	:=	"00"
		X82->X82_CFOP	:=	"0000"
	Else
		RecLock("X82",.F.)	
	Endif
	X82->X82_VLCONT	+=	nTotVlr
	X82->X82_BSCALC	+=	nTotVlr - (nTotST+nTotIsen+nTotOut)
	X82->X82_ICMNOR	+=	nTotIcms
	X82->X82_ICMFTE	+=	0
	X82->X82_ICMENT	+=	0
	X82->X82_ISENTO	+=	nTotIsen + nTotOut
	X82->X82_OUTROS	+=	0
	X82->X82_BASIPI	+=	0
	X82->X82_IPICRE	+=	0
	X82->X82_IPIISE	+=	0
	X82->X82_IPIOUT	+=	0
	MsUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Registro 88/85/00 - Debito do Imposto                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("X85")
RecLock("X85",.T.)
X85->X85_TIPO	:=	"88"
X85->X85_SUBTIP	:=	"85"
X85->X85_DETAL	:=	"00"

If X82->(MsSeek("888210"))	//Por Saidas/Prestacoes com Debito do Imposto
	X85->X85_SAID00	:=	X82->X82_ICMNOR
Else	
	X85->X85_SAID00	:=	0
Endif	

dbSelectArea("X77")
dbGoTop()
While !Eof()
	If X77_QUALIF == "02"	//Outros Debitos
		X85->X85_OTDB00	+= X77->X77_VLR
	Endif

	If X77_QUALIF == "03"	//Estorno de Creditos
		X85->X85_ESTC00	+= X77->X77_VLR
	Endif

	dbSelectArea("X77")
	dbSkip()
Enddo

//Total dos Debitos
X85->X85_TOTD00	:= NoRound(X85->X85_SAID00+X85->X85_OTDB00+X85->X85_ESTC00)
nTotDeb			:= NoRound(X85->X85_SAID00+X85->X85_OTDB00+X85->X85_ESTC00)

dbSelectArea("X85")
MsUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Registro 88/85/10 - Credito do Imposto                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("X85")
RecLock("X85",.T.)
X85->X85_TIPO	:=	"88"
X85->X85_SUBTIP	:=	"85"
X85->X85_DETAL	:=	"10"

If X80->(MsSeek("888010"))	//Por Entradas/Aquisicoes com Credito do Imposto
	X85->X85_ENTR10 := NoRound(X80->X80_ICMNOR+X80->X80_ICMFTE+X80->X80_ICMENT)
Else
	X85->X85_ENTR10 := 0
Endif

dbSelectArea("X77")
dbGoTop()
While !Eof()
	If X77_QUALIF == "06"	//Outros Creditos
		X85->X85_OTDC10	+= X77->X77_VLR
	Endif

	If X77_QUALIF == "07"	//Estorno de Debitos
		X85->X85_ESTD10	+= X77->X77_VLR
	Endif

	dbSelectArea("X77")
	dbSkip()
Enddo

//Sub-Total dos Creditos
X85->X85_SBCR10	:= NoRound(X85->X85_ENTR10+X85->X85_OTDC10+X85->X85_ESTD10)

//Saldo Credor do Periodo Anterior
If Apu->(MsSeek("009"))
	X85->X85_SLCR10	:=	Apu->VALOR
Endif

//Sub-Total dos Creditos
X85->X85_TOTC10	:= NoRound(X85->X85_SBCR10+X85->X85_SLCR10)
nTotCre			:= NoRound(X85->X85_SBCR10+X85->X85_SLCR10)

dbSelectArea("X85")
MsUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Registro 88/85/20 - Apuracao dos Saldos                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("X85")
RecLock("X85",.T.)
X85->X85_TIPO	:=	"88"
X85->X85_SUBTIP	:=	"85"
X85->X85_DETAL	:=	"20"

If (nTotCre - nTotDeb) > 0
	//Campo 05 - Saldo Credor a Transportar Periodo Seguinte
	X85->X85_SLDC20	:= Abs(NoRound(nTotCre - nTotDeb))
	//Campo 06 - Saldo Devedor
	X85->X85_SLDD20	:= 0
Else
	//Campo 05 - Saldo Credor a Transportar Periodo Seguinte
	X85->X85_SLDC20	:= 0
	//Campo 06 - Saldo Devedor
	X85->X85_SLDD20	:= Abs(NoRound(nTotCre - nTotDeb))
Endif

//Campo 07 - Deducoes
dbSelectArea("X77")
dbGoTop()
While !Eof()
	If X77_QUALIF == "13"	//Deducoes
		X85->X85_DEDU20	+= X77->X77_VLR
	Endif

	dbSelectArea("X77")
	dbSkip()
Enddo

//Campo 08 - ICMS a Recolher
X85->X85_ICMR20	:= Abs(NoRound(X85->X85_SLDD20 - X85->X85_DEDU20))
nCpo8X8520		:= Abs(NoRound(X85->X85_SLDD20 - X85->X85_DEDU20))

dbSelectArea("X85")
MsUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Registro 88/85/30 - Obrigacoes a Recolher                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Campo 06 - ICMS Substituto pelas Saidas para o Estado
dbSelectArea("X82")
dbGoTop()
While !Eof()
	If X82->X82_SUBTIP == "82" .And. X82->X82_DETAL == "10"
		nICSD30	+= X82->X82_ICMFTE
	Endif
	dbSkip()
Enddo

dbSelectArea("X85")
RecLock("X85",.T.)
X85->X85_TIPO	:=	"88"
X85->X85_SUBTIP	:=	"85"
X85->X85_DETAL	:=	"30"

//Campo 05 - ICMS Substituto pelas Entradas
X85->X85_ICET30	:=	0

//Campo 06 - ICMS Substituto pelas Saidas para o Estado
X85->X85_ICSD30	:=	nICSD30
		
//Campo 07 - ICMS Diferenca de Aliquotas
X85->X85_ICAL30	:=	0

//Campo 08 - ICMS Importacao
X85->X85_ICIP30	:=	0

//Campo 09 - Outras Obrigacoes
dbSelectArea("R55")
dbGoTop()
While !Eof()
	X85->X85_OTOB30	+= R55->X78_VLRDAE
	dbSkip()
Enddo

//Campo 10 - Total das Obrigacoes a Recolher
X85->X85_TOOB30	:= NoRound((X85->X85_ICET30+X85->X85_ICSD30+X85->X85_ICAL30+X85->X85_ICIP30+X85->X85_OTOB30) + nCpo8X8520)

dbSelectArea("X85")
MsUnLock()

RestArea(aAreaX60)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³RegX89    ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 18.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro 88-89 - Observacao                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RegX89()

Local aArea		:= GetArea() 
Local aAreaR50	:= R50->(GetArea())

dbSelectArea("R50")
dbGoTop()
While !Eof()

	If !Empty(R50->A50_OBSERV)
	   dbSelectArea("X89")
	   RecLock("X89",.T.)
	   X89->X89_TIPO	:=	"88"
	   X89->X89_SUBTIP	:=	"89"
	   X89->X89_DETAL	:=	"00"		
	   X89->X89_PERFIS	:=	StrZero(Year(MV_PAR01),4)+StrZero(Month(MV_PAR01),2)
	   X89->X89_SEQUEN	:= R50->A50_OBS
	   If Left(R50->A50_CFOP,1)<"5"
	      X89->X89_LIVRO:=	"10"
	   ElseIf Left(R50->A50_CFOP,1)>="5"
	      X89->X89_LIVRO:=	"25"                                               
	   Endif   
	   X89->X89_IEREF	:=	R50->A50_IE
	   X89->X89_DOCREF	:=	Val(R50->A50_NFISC)
	   X89->X89_MODREF	:=	R50->A50_MODELO
	   X89->X89_DATREF	:=	R50->A50_EMISS
	   X89->X89_ATONOR	:=	""
	   X89->X89_NATNOR	:=	0
	   X89->X89_ANONOR	:=	0
	   X89->X89_CAPNOR	:=	""
	   X89->X89_TEXLIV	:=	R50->A50_OBSERV
	   MsUnLock()
	Endif        
	
	dbSelectArea("R50")	
	dbSkip()
Enddo	

RestArea(aAreaR50)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CfpValid      ³ Autor ³Sergio S. Fuzinaka ³ Data ³ 24.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida itens do ListBox                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CfpValid(cTipo,cCampo)
Local lRet	    := .T.
LOCAL cConteudo	:= Alltrim(&(ReadVar()))
Local nX        := 0

cCampo := (IIf(cCampo==NIL,"",cCampo))
cTipo  := (IIf(cTipo==NIL,"",cTipo))

If !Empty(cConteudo)

	If cTipo=="N"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Avalia valores numericos                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(cConteudo)
			If !Isdigit(Subs(cConteudo,nX,1))
				lRet := .F.
				Exit
			Endif
		Next

	ElseIf cTipo=="D"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Avalia datas                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		If Ctod(cConteudo)==cTod(Space(8))
		   lRet := .F.
		Endif
	Endif
	
	If cCampo=="SN"
		If !(cConteudo$"SN")
			lRet := .F.
		Endif
	Endif

	If cCampo=="01"
		If !(Left(Alltrim(cConteudo),1)$"01")
			lRet := .F.
		Endif
	Endif

	If cCampo=="012"
		If !(Left(Alltrim(cConteudo),1)$"012")
			lRet := .F.
		Endif
	Endif

	If cCampo=="12ADG"
		If !(Left(Alltrim(cConteudo),1)$"12ADG")
			lRet := .F.
		Endif
	Endif

	If cCampo=="KWH"
		If Len(cConteudo)<=6
			For nX := 1 To Len(cConteudo)
				If !Isdigit(Subs(cConteudo,nX,1))
					lRet := .F.
					Exit
				Endif
			Next
		Else
			lRet := .F.
		Endif
	Endif

Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg50     ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 08.09.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro Tipo 50 - Totais campos: 28-29-30-31-32            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Reg50()

Local aArea		:= GetArea()
Local aArea50	:= R50->(GetArea())
Local cChave	:= ""
Local nRecnoI	:= 0
Local nRecnoF	:= 0
Local nTotNf	:= 0	//Campo 28 - Valor Total
Local nTbsIcm	:= 0	//Campo 29 - Base de Calc. do ICMS Total
Local nTValIc	:= 0	//Campo 30 - Montante Total do Imposto
Local nTIsent	:= 0	//Campo 31 - Oper./Prest. Isentas ou Nao Trib. - Total
Local nTOutra	:= 0	//Campo 32 - Valor Total que nao confira deb. ou cred. do ICMS

dbSelectArea("R50")
dbGoTop()
cChave  := R50->A50_NFISC+R50->A50_SERIE+R50->A50_CODIGO+R50->A50_LOJA
nRecnoI := Recno()
While !Eof()
	If R50->A50_NFISC+R50->A50_SERIE+R50->A50_CODIGO+R50->A50_LOJA == cChave
		nTotNf	+= R50->A50_VALTOT
		nTbsIcm	+= R50->A50_BSICM
		nTValIc	+= R50->A50_VALICM
		nTIsent	+= R50->A50_ISENTO
		nTOutra	+= R50->A50_OUTRAS
	Else
		Reg50Inc(nRecnoI,nRecnoF,nTotNf,nTbsIcm,nTValIc,nTIsent,nTOutra)
		cChave	:= R50->A50_NFISC+R50->A50_SERIE+R50->A50_CODIGO+R50->A50_LOJA		
		nRecnoI	:= Recno()
		nTotNf	:= R50->A50_VALTOT
		nTbsIcm	:= R50->A50_BSICM
		nTValIc	:= R50->A50_VALICM
		nTIsent	:= R50->A50_ISENTO
		nTOutra	:= R50->A50_OUTRAS
	Endif
	nRecnoF	:= Recno()	
	dbSkip()
Enddo	
Reg50Inc(nRecnoI,nRecnoF,nTotNf,nTbsIcm,nTValIc,nTIsent,nTOutra)

RestArea(aArea50)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg50Inc  ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 08.09.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro Tipo 50 - Grava Totais                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Reg50Inc(nRecnoI,nRecnoF,nTotNf,nTbsIcm,nTValIc,nTIsent,nTOutra)

Local aArea := GetArea()

dbGoTo(nRecnoI)
While !Eof() .And. Recno() <= nRecnoF 
	RecLock("R50",.F.)
	R50->A50_TOTNF	:= nTotNf
	R50->A50_TBSICM	:= nTbsIcm
	R50->A50_TVALIC	:= nTValIc
	R50->A50_TISENT	:= nTIsent
	R50->A50_TOUTRA	:= nTOutra
	MsUnLock()
	dbSkip()
Enddo
RestArea(aArea)

Return Nil
          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg76     ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 08.09.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro Tipo 76 - Totais campos: 25-26-27-28-29            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Reg76()

Local aArea		:= GetArea()
Local aArea76	:= R76->(GetArea())
Local cChave	:= ""
Local nRecnoI	:= 0
Local nRecnoF	:= 0
Local nTVlTot	:= 0	//Campo 25 - Valor Total
Local nTbIcms	:= 0	//Campo 26 - Base de Calc. do ICMS Total
Local nTotIcm	:= 0	//Campo 27 - Valor do ICMS Total
Local nTIsent	:= 0	//Campo 28 - Oper./Prest. Isentas ou Nao Trib. - Total
Local nTOutra	:= 0	//Campo 29 - Valor Total que nao confira deb. ou cred. do ICMS

dbSelectArea("R76")
dbGoTop()
cChave  := R76->A76_NFISC+R76->A76_SERIE+R76->A76_CODIGO+R76->A76_LOJA
nRecnoI := Recno()
While !Eof()
	If R76->A76_NFISC+R76->A76_SERIE+R76->A76_CODIGO+R76->A76_LOJA == cChave
		nTVlTot	+= R76->A76_VALTOT
		nTbIcms	+= R76->A76_BRICMS
		nTotIcm	+= R76->A76_VALICM
		nTIsent	+= R76->A76_ISENTA
		nTOutra	+= R76->A76_OUTRAS
	Else
		Reg76Inc(nRecnoI,nRecnoF,nTVlTot,nTbIcms,nTotIcm,nTIsent,nTOutra)
		cChave  := R76->A76_NFISC+R76->A76_SERIE+R76->A76_CODIGO+R76->A76_LOJA
		nRecnoI	:= Recno()
		nTVlTot	:= R76->A76_VALTOT
		nTbIcms	:= R76->A76_BRICMS
		nTotIcm	:= R76->A76_VALICM
		nTIsent	:= R76->A76_ISENTA
		nTOutra	:= R76->A76_OUTRAS
	Endif
	nRecnoF	:= Recno()	
	dbSkip()
Enddo	
Reg76Inc(nRecnoI,nRecnoF,nTVlTot,nTbIcms,nTotIcm,nTIsent,nTOutra)

RestArea(aArea76)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Reg76Inc  ³Autor  ³ Sergio S. Fuzinaka    ³ Data ³ 08.09.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Registro Tipo 76 - Grava Totais                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Reg76Inc(nRecnoI,nRecnoF,nTVlTot,nTbIcms,nTotIcm,nTIsent,nTOutra)

Local aArea := GetArea()

dbGoTo(nRecnoI)
While !Eof() .And. Recno() <= nRecnoF 
	RecLock("R76",.F.)
	R76->A76_TVLTOT	:= nTVlTot
	R76->A76_TBICMS	:= nTbIcms
	R76->A76_TOTICM	:= nTotIcm
	R76->A76_TISENT	:= nTIsent
	R76->A76_TOUTRA	:= nTOutra
	MsUnLock()
	dbSkip()
Enddo
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GeraReg   ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 08.08.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera registros em branco para os Registros 88-80 e 88-82    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraReg()

Local aArea		:= GetArea()
Local aAreaX80	:= X80->(GetArea())
Local aAreaX82	:= X82->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros de Entradas                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
dbSelectArea("X80")
If !MsSeek("888000")		//Entrada Interna
	RecLock("X80",.T.)
	X80->X80_TIPO	:=	"88"
	X80->X80_SUBTIP	:=	"80"
	X80->X80_DETAL	:=	"00"
	X80->X80_QUALIF	:=	"01"
	X80->X80_CFOP	:=	"0000"
	X80->X80_VLCONT	:=	0
	X80->X80_BSCALC	:=	0
	X80->X80_ICMNOR	:=	0
	X80->X80_ICMFTE	:=	0
	X80->X80_ICMENT	:=	0
	X80->X80_ISENTO	:=	0
	X80->X80_OUTROS	:=	0
	X80->X80_BASIPI	:=	0
	X80->X80_IPICRE	:=	0
	X80->X80_IPIISE	:=	0
	X80->X80_IPIOUT	:=	0
	MsUnLock()
Endif

If !MsSeek("888001")		//Entrada Interestadual
	RecLock("X80",.T.)
	X80->X80_TIPO	:=	"88"
	X80->X80_SUBTIP	:=	"80"
	X80->X80_DETAL	:=	"01"
	X80->X80_QUALIF	:=	"01"
	X80->X80_CFOP	:=	"0000"
	X80->X80_VLCONT	:=	0
	X80->X80_BSCALC	:=	0
	X80->X80_ICMNOR	:=	0
	X80->X80_ICMFTE	:=	0
	X80->X80_ICMENT	:=	0
	X80->X80_ISENTO	:=	0
	X80->X80_OUTROS	:=	0
	X80->X80_BASIPI	:=	0
	X80->X80_IPICRE	:=	0
	X80->X80_IPIISE	:=	0
	X80->X80_IPIOUT	:=	0
	MsUnLock()
Endif

If !MsSeek("888002")		//Entrada do Exterior
	RecLock("X80",.T.)
	X80->X80_TIPO	:=	"88"
	X80->X80_SUBTIP	:=	"80"
	X80->X80_DETAL	:=	"02"
	X80->X80_QUALIF	:=	"01"
	X80->X80_CFOP	:=	"0000"
	X80->X80_VLCONT	:=	0
	X80->X80_BSCALC	:=	0
	X80->X80_ICMNOR	:=	0
	X80->X80_ICMFTE	:=	0
	X80->X80_ICMENT	:=	0
	X80->X80_ISENTO	:=	0
	X80->X80_OUTROS	:=	0
	X80->X80_BASIPI	:=	0
	X80->X80_IPICRE	:=	0
	X80->X80_IPIISE	:=	0
	X80->X80_IPIOUT	:=	0
	MsUnLock()
Endif

If !MsSeek("888010")		//Total Geral das Entradas
	RecLock("X80",.T.)
	X80->X80_TIPO	:=	"88"
	X80->X80_SUBTIP	:=	"80"
	X80->X80_DETAL	:=	"10"
	X80->X80_QUALIF	:=	"00"
	X80->X80_CFOP	:=	"0000"
	X80->X80_VLCONT	:=	0
	X80->X80_BSCALC	:=	0
	X80->X80_ICMNOR	:=	0
	X80->X80_ICMFTE	:=	0
	X80->X80_ICMENT	:=	0
	X80->X80_ISENTO	:=	0
	X80->X80_OUTROS	:=	0
	X80->X80_BASIPI	:=	0
	X80->X80_IPICRE	:=	0
	X80->X80_IPIISE	:=	0
	X80->X80_IPIOUT	:=	0
	MsUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros de Saidas                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
dbSelectArea("X82")
If !MsSeek("888200")		//Saida Interna
	RecLock("X82",.T.)
	X82->X82_TIPO	:=	"88"
	X82->X82_SUBTIP	:=	"82"
	X82->X82_DETAL	:=	"00"
	X82->X82_QUALIF	:=	"01"
	X82->X82_CFOP	:=	"0000"
	X82->X82_VLCONT	:=	0
	X82->X82_BSCALC	:=	0
	X82->X82_ICMNOR	:=	0
	X82->X82_ICMFTE	:=	0
	X82->X82_ICMENT	:=	0
	X82->X82_ISENTO	:=	0
	X82->X82_OUTROS	:=	0
	X82->X82_BASIPI :=	0
	X82->X82_IPICRE	:=	0
	X82->X82_IPIISE	:=	0
	X82->X82_IPIOUT	:=	0
	MsUnLock()
Endif

If !MsSeek("888201")		//Saida Interestadual
	RecLock("X82",.T.)
	X82->X82_TIPO	:=	"88"
	X82->X82_SUBTIP	:=	"82"
	X82->X82_DETAL	:=	"01"
	X82->X82_QUALIF	:=	"01"
	X82->X82_CFOP	:=	"0000"
	X82->X82_VLCONT	:=	0
	X82->X82_BSCALC	:=	0
	X82->X82_ICMNOR	:=	0
	X82->X82_ICMFTE	:=	0
	X82->X82_ICMENT	:=	0
	X82->X82_ISENTO	:=	0
	X82->X82_OUTROS	:=	0
	X82->X82_BASIPI :=	0
	X82->X82_IPICRE	:=	0
	X82->X82_IPIISE	:=	0
	X82->X82_IPIOUT	:=	0
	MsUnLock()
Endif

If !MsSeek("888202")		//Saida para Exterior
	RecLock("X82",.T.)
	X82->X82_TIPO	:=	"88"
	X82->X82_SUBTIP	:=	"82"
	X82->X82_DETAL	:=	"02"
	X82->X82_QUALIF	:=	"01"
	X82->X82_CFOP	:=	"0000"
	X82->X82_VLCONT	:=	0
	X82->X82_BSCALC	:=	0
	X82->X82_ICMNOR	:=	0
	X82->X82_ICMFTE	:=	0
	X82->X82_ICMENT	:=	0
	X82->X82_ISENTO	:=	0
	X82->X82_OUTROS	:=	0
	X82->X82_BASIPI :=	0
	X82->X82_IPICRE	:=	0
	X82->X82_IPIISE	:=	0
	X82->X82_IPIOUT	:=	0
	MsUnLock()
Endif

If !MsSeek("888210")		//Total Geral das Saidas
	RecLock("X82",.T.)
	X82->X82_TIPO	:=	"88"
	X82->X82_SUBTIP	:=	"82"
	X82->X82_DETAL	:=	"10"
	X82->X82_QUALIF	:=	"00"
	X82->X82_CFOP	:=	"0000"
	X82->X82_VLCONT	:=	0
	X82->X82_BSCALC	:=	0
	X82->X82_ICMNOR	:=	0
	X82->X82_ICMFTE	:=	0
	X82->X82_ICMENT	:=	0
	X82->X82_ISENTO	:=	0
	X82->X82_OUTROS	:=	0
	X82->X82_BASIPI :=	0
	X82->X82_IPICRE	:=	0
	X82->X82_IPIISE	:=	0
	X82->X82_IPIOUT	:=	0
	MsUnLock()
Endif

RestArea(aAreaX82)
RestArea(aAreaX80)
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SefProd54 ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 11.09.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna Codigo do Produto                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SefProd54(aArrayF3,cAliasSF3,nPar)

Local cProd		:= ""
Local cNcm		:= ""
Local aArea		:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())

Default nPar	:=	1

dbSelectArea("SB1")
dbSetOrder(1)

If Left(aArrayF3[1][5],1) < "5"	
	dbSelectArea("SD1")
	dbSetOrder(1)
	If dbSeek(F3Filial("SD1",cAliasSF3)+aArrayF3[1][1]+aArrayF3[1][2]+aArrayF3[1][3]+aArrayF3[1][4]) 
		SB1->(dbSeek(F3Filial("SB1",cAliasSF3)+SD1->D1_COD))
		If nPar==1
			A940LoadPro("E",cNcm,@cProd,SD1->D1_TEC,.T.)	
		ElseIf nPar==2
			cProd	:=	SB1->B1_COD
		EndIf
    Endif
Else
	dbSelectArea("SD2")
	dbSetOrder(3)
	If dbSeek(F3Filial("SD2",cAliasSF3)+aArrayF3[1][1]+aArrayF3[1][2]+aArrayF3[1][3]+aArrayF3[1][4]) 
		SB1->(dbSeek(F3Filial("SB1",cAliasSF3)+SD2->D2_COD))
		If nPar==1
			A940LoadPro("S",cNcm,@cProd,,.T.)
		ElseIf nPar==2
			cProd	:=	SB1->B1_COD
		EndIf
    Endif
Endif

RestArea(aAreaSB1)
RestArea(aAreaSD2)
RestArea(aAreaSD1)
RestArea(aArea)

Return(cProd)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Prodepe   ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 05.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna Codigo da Apuracao e Indicador Especial (PRODEPE)   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Prodepe(cProduto,cAliasSF3)

Local aRet		:= {0,0}
Local aArea		:= GetArea()
Local cCodApu	:= Alltrim(SuperGetMv("MV_SEF03"))		//Campo do SB5 que contem o Codigo de Apuracao
Local cIndEsp	:= Alltrim(SuperGetMv("MV_SEF04"))		//Campo do SB5 que contem o Indicador Especial

If !Empty(cCodApu)
	dbSelectArea("SB5")
	dbSetOrder(1)
	If SB5->(FieldPos(cCodApu)) > 0
		If SB5->(dbSeek(F3Filial("SB5",cAliasSF3)+cProduto))
			aRet[1] := Val(SB5->&(cCodApu))
		Endif
	Endif
Endif

If !Empty(cIndEsp)
	dbSelectArea("SB5")
	dbSetOrder(1)
	If SB5->(FieldPos(cIndEsp)) > 0
		If SB5->(dbSeek(F3Filial("SB5",cAliasSF3)+cProduto))
			aRet[2] := Val(SB5->&(cIndEsp))
		Endif
	Endif
Endif

RestArea(aArea)

Return(aRet)

