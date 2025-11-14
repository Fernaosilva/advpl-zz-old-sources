#include "Protheus.ch"
#include "UPDNGCH.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMNTFA ³ Autor ³ Roger Rodrigues       ³ Data ³20/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria novos campos das rotinas de Facilities                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMNTFA()

	Local cModulo := "MNT"
	Local bPrepar := {|| fMNTFAINI() }
	Local nVersao := 01
	Local bFinish := {|| fMNTFAFIM() }
	Local bVerEmp := {|| fVerUpdFA() }
		
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMNTFAINI ³ Autor ³ Roger Rodrigues       ³ Data ³20/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNTFA												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNTFAINI()
Local nTamST6 := If((TAMSX3("T6_CODFAMI")[1]) > 0,TAMSX3("T6_CODFAMI")[1], 06)
Local nTamST8 := If((TAMSX3("T8_CODOCOR")[1]) > 0,TAMSX3("T8_CODOCOR")[1], 06)
Local nTamTQ3 := If((TAMSX3("TQ3_CDSERV")[1]) > 0,TAMSX3("TQ3_CDSERV")[1], 06)
Local nTamTQB := If((TAMSX3("TQB_SOLICI")[1]) > 0,TAMSX3("TQB_SOLICI")[1], 06)
Local nTamTQR := If((TAMSX3("TQR_TIPMOD")[1]) > 0,TAMSX3("TQR_TIPMOD")[1], 10)
Local nTamCTT := If((TAMSX3("CTT_CUSTO")[1]) > 0,TAMSX3("CTT_CUSTO")[1], 9)
Local nTamIns := If((TAMSX3("TL_CODIGO")[1]) > 0,TAMSX3("TL_CODIGO")[1], 2)
Local nTamLoj := If((TAMSX3("A2_LOJA")[1]) > 0,TAMSX3("A2_LOJA")[1], 2)
Local nTamAlm := If((TAMSX3("B1_LOCPAD")[1]) > 0,TAMSX3("B1_LOCPAD")[1], 2)
Local nTamDoc := If((TAMSX3("D1_DOC")[1]) > 0,TAMSX3("D1_DOC")[1], 9)
Local nTamSer := If((TAMSX3("D1_SERIE")[1]) > 0,TAMSX3("D1_SERIE")[1], 3)
Local nTamSeq := If((TAMSX3("D3_NUMSEQ")[1]) > 0,TAMSX3("D3_NUMSEQ")[1], 2)
Local nTamSC  := If((TAMSX3("C1_NUM")[1]) > 0,TAMSX3("C1_NUM")[1], 2)
Local nTamSCi := If((TAMSX3("C1_ITEM")[1]) > 0,TAMSX3("C1_ITEM")[1], 2)
Local nTamSA  := If((TAMSX3("CP_NUM")[1]) > 0,TAMSX3("CP_NUM")[1], 2)
Local nTamSAi := If((TAMSX3("CP_ITEM")[1]) > 0,TAMSX3("CP_ITEM")[1], 2)
Local cCombo := ""

***************************************************
// -- Preparando SX2
***************************************************
aSX2 := {}
/*
aAdd(aSX2,{"SCP"})
aAdd(aSX2,{"SD1"})
aAdd(aSX2,{"SD3"})
*/
aAdd(aSX2,{"ST1"})
aAdd(aSX2,{"ST6"})
aAdd(aSX2,{"ST8"})
/*
aAdd(aSX2,{"STK",Nil,,,,,"TK_FILIAL+TK_ORDEM+TK_PLANO+TK_TAREFA+TK_CODFUNC+DTOS(TK_DATAINI)+TK_HORAINI+TK_SOLICI"})
*/
aAdd(aSX2,{"TAF"})
aAdd(aSX2,{"TQB"})
aAdd(aSX2,{"TU2",Nil,STR1051,STR1051,STR1051,; //"Questionário de Sintomas"
			"E","TU2_FILIAL+TU2_CODFAM+TU2_TIPMOD"})
aAdd(aSX2,{"TU3",Nil,STR1052,STR1052,STR1052,; //"Itens do Questionário"
			"E","TU3_FILIAL+TU3_CODFAM+TU3_TIPMOD+TU3_CODNIV"})
aAdd(aSX2,{"TU7",Nil,STR1053,STR1053,STR1053,; // "Definição Criticidade"
			"E","TU7_FILIAL+TU7_OPCAO+TU7_CODIGO"})
aAdd(aSX2,{"TU9",Nil,STR1054,STR1054,STR1054,"E","TU9_FILIAL+TU9_CODIGO"}) //"Criticidade"
aAdd(aSX2,{"TUA"})

aAdd(aSX2,{"TUC",Nil,STR1055,STR1055,STR1055,; //"Criticidade por Sazonalidade"
			"E","TUC_FILIAL+TUC_OPCAO+TUC_CODIGO+TUC_PERINI"})

aAdd(aSX2,{"TUD",Nil,STR1056,STR1056,STR1056,"E","TUD_FILIAL+TUD_CODIGO"}) //"Regras de Distribuição Autom."

aAdd(aSX2,{"TUE",Nil,STR1057,STR1057,STR1057,"E",; //"Param. de Distribuição Autom."
			"TUE_FILIAL+TUE_CODREG+TUE_TIPO+TUE_CODIGO+TUE_PERINI"})

aAdd(aSX2,{"TUF",Nil,STR1058,STR1058,STR1058,"C","TUF_FILIAL+TUF_CODUSR"}) //"Complemento Usuários"

aAdd(aSX2,{"TUG",Nil,STR1059,STR1059,STR1059,; //"Definições de Atendimento"
			"E","TUG_FILIAL+TUG_CODFAM+TUG_CDSERV"})

aAdd(aSX2,{"TUH",Nil,STR1060,STR1060,STR1060,"E",; //"Itens de Definições de Atend."
			"TUH_FILIAL+TUH_CODFAM+TUH_CDSERV+TUH_TIPATE+TUH_FILATE+TUH_CODATE+TUH_LOJATE+TUH_CCUSTO"})

aAdd(aSX2,{"TUM",Nil,STR1061,STR1061,STR1061,"E",; //"Follow-up Solicitação de Serv."
			"TUM_FILIAL+TUM_SOLICI+DTOS(TUM_DTINIC)+TUM_HRINIC+DTOS(TUM_DTFIM)+TUM_HRFIM+TUM_CODFOL+TUM_USUARI"})
										
aAdd(aSX2,{"TUN",Nil,STR1062,STR1062,STR1062,"E",; //"Grupo de Perguntas Pesquisa"
			"TUN_FILIAL+TUN_CODIGO"})
										
aAdd(aSX2,{"TUO",Nil,STR1063,STR1063,STR1063,"E",; //"Pesquisa de Satisfação"
			"TUO_FILIAL+TUO_TIPO+TUO_CODIGO+TUO_LOJA"})
																				
aAdd(aSX2,{"TUP",Nil,STR1064,STR1064,STR1064,"E",; // "Perguntas Pesquisa"
			"TUP_FILIAL+TUP_TIPO+TUP_QUESTI+TUP_LOJA+TUP_QUESTA+TUP_PERGUN+TUP_CODGRU"})

aAdd(aSX2,{"TUQ",Nil,STR1065,STR1065,STR1065,"E",; // "Questionário da Solicitação"
			"TUQ_FILIAL+TUQ_SEQUEN+TUQ_TIPO+TUQ_QUESTI+TUQ_LOJA+TUQ_QUESTA+TUQ_RESPOS"})
										
aAdd(aSX2,{"TUR",Nil,STR1066,STR1066,STR1066,"E",; //"Executantes da Solicitação"
			"TUR_FILIAL+TUR_SOLICI+TUR_TIPO+TUR_FILATE+TUR_CODATE+TUR_LOJATE+DTOS(TUR_DTRECE)+TUR_HRRECE"})
/*
aAdd(aSX2,{"TUU",Nil,STR1067,STR1067,STR1067,"E",; //"Insumos da Solicitação"
			"TUU_FILIAL + TUU_SOLICI + TUU_ITEM"})
*/
aAdd(aSX2,{"TUW",Nil,STR1068,STR1068,STR1068,"E",; //"Limiares da Pesquisa"
			"TUW_FILIAL+TUW_CODIGO"})

aAdd(aSX2,{"TUY",Nil,STR1069,STR1069,STR1069,"E",; //"Limiares do Questionário"
			"TUY_FILIAL+TUY_TIPO+TUY_QUESTI+TUY_LOJA+TUY_LIMIAR"})

***************************************************
// -- Alteracao do SIX
***************************************************
aSix := {}

aAdd(aSix,{"ST1","6","T1_FILIAL+T1_CODUSU",STR1070,STR1070,STR1070,"S","S"}) //"Cód. Usuário"

aAdd(aSix,{"ST6","1","T6_FILIAL+T6_CODFAMI+T6_TIPOFAM",STR1071,STR1071,STR1071,"S","S"}) //"Família + Tp. Família"
/*
aAdd(aSix,{"STK","1","TK_FILIAL+TK_ORDEM+TK_PLANO+TK_TAREFA+TK_CODFUNC+DTOS(TK_DATAINI)+TK_HORAINI+TK_SOLICI",;
			STR1072,STR1072,STR1072,"S","S"})//"Ordem Serv. + Plano Manut. + Tarefa + Matricula + Dt. Ini. + Hr. Ini. + S.S."
*/
aAdd(aSix,{"TU2","1","TU2_FILIAL+TU2_CODFAM+TU2_TIPMOD",STR1073,STR1073,STR1073,"S","S"}) //"Família + Tipo Modelo"

aAdd(aSix,{"TU3","1","TU3_FILIAL+TU3_CODFAM+TU3_TIPMOD+TU3_CODNIV",STR1074,STR1074,STR1074,"S","S"}) //"Família + Tipo Modelo + Código Item"

aAdd(aSix,{"TU3","2","TU3_FILIAL+TU3_CODFAM+TU3_TIPMOD+TU3_NIVSUP+TU3_ORDEM",STR1075,STR1075,STR1075,"S","S"}) //"Família + Tipo Modelo + Nível Superior"

aAdd(aSix,{"TU3","3","TU3_FILIAL+TU3_CODFAM+TU3_TIPMOD+TU3_TIPO",STR1076,STR1076,STR1076,"S","S"}) //"Família + Tipo Modelo + Tipo"

aAdd(aSix,{"TU7","1","TU7_FILIAL+TU7_OPCAO+TU7_CODIGO",STR1077,STR1077,STR1077,"S","S"}) //"Opção + Código"

aAdd(aSix,{"TU9","1","TU9_FILIAL+TU9_CODIGO",STR0116,STR0116,STR0116,"S","S"}) //"Código"
aAdd(aSix,{"TU9","2","TU9_FILIAL+TU9_CORLEG",STR1078,STR1078,STR1078,"S","S"}) //"Cor Legenda"

aAdd(aSix,{"TUC","1","TUC_FILIAL+TUC_OPCAO+TUC_CODIGO+TUC_PERINI",STR1079,STR1079,STR1079,"S","S"}) //"Opção + Código + Período Ini."

aAdd(aSix,{"TUC","2","TUC_FILIAL+TUC_OPCAO+TUC_CODIGO+TUC_PERFIM",STR1080,STR1080,STR1080,"S","S"}) //"Opção + Código + Período Fim"

aAdd(aSix,{"TUD","1","TUD_FILIAL+TUD_CODIGO",STR0116,STR0116,STR0116,"S","S"}) //"Código"

aAdd(aSix,{"TUD","2","TUD_FILIAL+TUD_FILATE+TUD_TIPATE+TUD_CODATE",STR1081,	STR1081,STR1081,"S","S"}) // "Filial Atend. + Tipo Atend. + Atendente"
											
aAdd(aSix,{"TUE","1","TUE_FILIAL+TUE_CODREG+TUE_TIPO+TUE_CODIGO+TUE_PERINI",STR1082,STR1082,STR1082,"S","S"}) // "Código Regra + Tipo + Código + Período Ini."

aAdd(aSix,{"TUE","2","TUE_FILIAL+TUE_TIPO+TUE_CODIGO+TUE_PERINI",STR1083,STR1083,STR1083,"S","S"}) //"Tipo + Código + Período Ini."

aAdd(aSix,{"TUF","1","TUF_FILIAL+TUF_CODUSR",STR1084,STR1084,STR1084,"S","S"}) //"Usuário"

aAdd(aSix,{"TUG","1","TUG_FILIAL+TUG_CODFAM+TUG_CDSERV",STR1085,STR1085,STR1085,"S","S"}) //"Família + Tipo Serviço"

aAdd(aSix,{"TUH","1","TUH_FILIAL+TUH_CODFAM+TUH_CDSERV+TUH_TIPATE+TUH_FILATE+TUH_CODATE+TUH_LOJATE+TUH_CCUSTO",;
			STR1086,STR1086,STR1086,"S","S"}) //"Família + Tipo Serviço + Tipo Atend. + Filial Atend. + Atendente + Loja Atend. + Centro Custo"

//Follow-up
aAdd(aSix,{"TUM","1","TUM_FILIAL+TUM_SOLICI+DTOS(TUM_DTINIC)+TUM_HRINIC+DTOS(TUM_DTFIM)+TUM_HRFIM+TUM_CODFOL+TUM_USUARI",;
			STR1087,STR1087,STR1087,"S","S"}) //"Solicitação + Data Inic. + Hora Inic. + Data Fim + Hora Fim + Código Follow-Up + Usuário"

aAdd(aSix,{"TUM","2","TUM_FILIAL+TUM_CODFOL+TUM_SOLICI",STR1088,STR1088,STR1088,"S","S"}) //"Código Follow-Up + Solicitação"

aAdd(aSix,{"TUM","3","TUM_FILIAL+TUM_SOLICI+DTOS(TUM_DTINIC)+TUM_HRINIC+TUM_USUARI",;
			STR1089,STR1089,STR1089,"S","S"}) //"Solicitação + Data Inic. + Hora Inic. + Usuário"

aAdd(aSix,{"TUM","4","TUM_FILIAL+TUM_USUARI",STR1084,STR1084,STR1084,"S","S"}) //"Usuário"

aAdd(aSix,{"TUM","5","TUM_FILIAL+DTOS(TUM_DTINIC)+TUM_HRINIC",STR1090,STR1090,STR1090,"S","S"}) //"Solicitação + Data Inic. + Hora Inic."

aAdd(aSix,{"TUM","6","TUM_FILIAL+TUM_FILATE+TUM_ATENDE",STR1091,STR1091,STR1091,"S","S"}) //"Filial Atend. + Atendente"

//Grupo de Perguntas Pesquisa
aAdd(aSix,{"TUN","1","TUN_FILIAL+TUN_CODIGO",STR0116,STR0116,STR0116,"S","S"}) //"Código"

//Pesquisa de Satisfação
aAdd(aSix,{"TUO","1","TUO_FILIAL+TUO_TIPO+TUO_CODIGO+TUO_LOJA",STR1092,STR1092,STR1092,"S","S"}) //"Tipo + Código + Loja"

//Perguntas Pesquisa
aAdd(aSix,{"TUP","1","TUP_FILIAL+TUP_TIPO+TUP_QUESTI+TUP_LOJA+TUP_QUESTA+TUP_PERGUN+TUP_CODGRU",;
			STR1093,STR1093,STR1093,"S","S"}) //"Tipo + Questionario + Loja + Questão + Pergunta + Grupo"

aAdd(aSix,{"TUP","2","TUP_FILIAL+TUP_TIPO+TUP_QUESTI+TUP_LOJA+TUP_QUESTA+TUP_CODGRU",;
			STR1094,STR1094,STR1094,"S","S"}) //"Tipo + Questionario + Loja + Questão + Grupo"
											
aAdd(aSix,{"TUP","3","TUP_FILIAL+TUP_TIPO+TUP_QUESTI+TUP_LOJA+TUP_QUESTA+TUP_PERGUN+TUP_ORDEM",;
			STR1095,STR1095,STR1095,"S","S"}) //"Tipo + Questionario + Loja + Questão + Pergunta + Ordem"

//Questinário da Solicitação
aAdd(aSix,{"TUQ","1","TUQ_FILIAL+TUQ_SEQUEN+TUQ_TIPO+TUQ_QUESTI+TUQ_LOJA+TUQ_QUESTA+TUQ_RESPOS",;
			STR1096,STR1096,STR1096,"S","S"}) //"Sequencia + Tipo + Questionario + Loja + Questao + Resposta"

aAdd(aSix,{"TUQ","2","TUQ_FILIAL+TUQ_TIPO+TUQ_QUESTI+TUQ_LOJA+TUQ_QUESTA+TUQ_RESPOS+TUQ_SEQUEN",;
			STR1097,STR1097,STR1097,"S","S"}) //"Tipo + Questionario + Loja + Questao + Resposta + Sequencia"
											
//Solicitação
aAdd(aSix,{"TQB","E","TQB_FILIAL+TQB_SEQQUE",STR1098,STR1098,STR1098,"S","S"}) //"Sequência Questinario"

// Executantes da SS
aAdd(aSix,{"TUR","1","TUR_FILIAL+TUR_SOLICI+TUR_TIPO+TUR_FILATE+TUR_CODATE+TUR_LOJATE+DTOS(TUR_DTRECE)+TUR_HRRECE",;
			STR1099,STR1099,STR1099,"S","S"}) //"Tp. Executante + Código + Loja + Data Receb. + Hora Receb."
											
aAdd(aSix,{"TUR","2","TUR_FILIAL+TUR_SOLICI+DTOS(TUR_DTRECE)+TUR_HRRECE",STR1100,STR1100,STR1100,"S","S"}) //"Solicitação + Data Receb. + Hora Receb."

aAdd(aSix,{"TUR","3","TUR_TIPO+TUR_FILATE+TUR_CODATE+TUR_LOJATE+DTOS(TUR_DTFINA)+TUR_HRFINA+TUR_FILIAL+TUR_SOLICI",;
			STR1101,STR1101,STR1101,,"S","S"}) //"Tp. Executante + Código + Loja + Data Fim + Hora Fim + Filial + Solicitação"

/*
// Insumos da SS
aAdd(aSix,{"TUU","1","TUU_FILIAL + TUU_SOLICI + TUU_ITEM",STR1102,STR1102,STR1102,"S","S"}) //"Solicitação + Item"

aAdd(aSix,{"TUU","2","TUU_FILIAL + TUU_SOLICI + TUU_TIPO + TUU_CODINS + TUU_LOJINS + TUU_SITUAC",STR1103,STR1103,STR1103,"S","S"}) //"Solicitação + Tipo Insumo + Còdigo + Loja + Situação"

aAdd(aSix,{"TUU","3","TUU_FILIAL + TUU_SOLICI + TUU_SITUAC + TUU_TIPO + TUU_CODINS + TUU_LOJINS",;
			STR1104,STR1104,STR1104,"S","S"}) //"Solicitação + Situação + Tipo Insumo + Còdigo + Loja"

aAdd(aSix,{"TUU","4","TUU_FILIAL + TUU_SITUAC + TUU_TIPO + TUU_CODINS + TUU_LOJINS + TUU_SOLICI",;
			STR1105,STR1105,STR1105,"S","S"}) //"Situação + Tipo Insumo + Còdigo + Loja + Solicitação"
*/

// Limiares da Pesquisa de Satisfação
aAdd(aSix,{"TUW","1","TUW_FILIAL + TUW_CODIGO",STR0116,STR0116,STR0116,"S","S"}) //"Código"

// Limiares do Questionário
aAdd(aSix,{"TUY", "1", "TUY_FILIAL + TUY_TIPO + TUY_QUESTI + TUY_LOJA + TUY_LIMIAR",;
			STR1106,STR1106,STR1106,"S","S"}) //"Tipo + Questionário + Loja + Limiar"

***************************************************
// -- Alteracao do SX3
***************************************************
aSX3Alter := {}

aAdd(aSx3Alter,{"TQB","TQB_CDSOLI","X3_F3","USR"})
aAdd(aSx3Alter,{"TQB","TQB_CDSOLI","X3_TAMANHO",6})
aAdd(aSx3Alter,{"TQB","TQB_CDSOLI","X3_VISUAL","A"})
aAdd(aSx3Alter,{"TQB","TQB_CDSOLI","X3_VALID","MNT280VAL()"})
aAdd(aSx3Alter,{"TQB","TQB_CDSOLI","X3_WHEN","MNT280WHEN('TQB_CDSOLI')"})

aAdd(aSx3Alter,{"TQB","TQB_TIPOSS","X3_TITULO",STR1107}) //"Tipo Item"
aAdd(aSx3Alter,{"TQB","TQB_TIPOSS","X3_TITSPA",STR1107})
aAdd(aSx3Alter,{"TQB","TQB_TIPOSS","X3_TITENG",STR1107})
aAdd(aSx3Alter,{"TQB","TQB_TIPOSS","X3_DESCRIC",STR1108}) //"Tipo Item"
aAdd(aSx3Alter,{"TQB","TQB_TIPOSS","X3_DESCSPA",STR1108})
aAdd(aSx3Alter,{"TQB","TQB_TIPOSS","X3_DESCENG",STR1108})

aAdd(aSx3Alter,{"TQB","TQB_TEMPO","X3_TAMANHO",10})
aAdd(aSx3Alter,{"TQB","TQB_TEMPO","X3_PICTURE","9999:99:99"})

aAdd(aSx3Alter,{"TQB","TQB_SOLUCA","X3_CBOX"   ,STR1109}) //"A=Aguardando Analise;D=Distribuida;E=Encerrada;C=Cancelada"
aAdd(aSx3Alter,{"TQB","TQB_SOLUCA","X3_CBOXSPA",STR1109})
aAdd(aSx3Alter,{"TQB","TQB_SOLUCA","X3_CBOXENG",STR1109})

aAdd(aSx3Alter,{"TQ3","TQ3_CDRESP","X3_TAMANHO",25})

aSX3 := {}

/*
//-----------------------------------//
//SCP - SOLICITAÇÕES AO ARMAZÉM      //
//-----------------------------------//
aAdd(aSX3,{	"SCP",Nil,"CP_MNTSS","C",nTamTQB,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Solicitação"
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Solicitação"
				"@!",;//Picture
				'NGSDCHKSS(M->CP_MNTSS)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TQBOP",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//SD1 - NOTAS FISCAIS DE ENTRADA     //
//-----------------------------------//
aAdd(aSX3,{	"SD1",Nil,"D1_MNTSS","C",nTamTQB,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Solicitação"
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Solicitação"
				"@!",;//Picture
				'NGSDCHKSS(M->D1_MNTSS)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TQBOP",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//SD3 - MOVIMENTAÇÕES INTERNAS       //
//-----------------------------------//
aAdd(aSX3,{	"SD3",Nil,"D3_MNTSS","C",nTamTQB,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Solicitação"
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Solicitação"
				"@!",;//Picture
				'NGSDCHKSS(M->D3_MNTSS)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TQBOP",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
*/
//-----------------------------------//
//ST1 - FUNCIONARIOS DA MANUTENCAO   //
//-----------------------------------//
aAdd(aSX3,{	"ST1",Nil,"T1_CODUSU","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1070,STR1070,STR1070,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cód. Usuário"
				STR1070,STR1070,STR1070,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cód. Usuário"
				"@!",;//Picture
				"MNT020VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"USR",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"ST1",Nil,"T1_NOMUSU","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing. # 	"Nome"
				STR1111,STR1111,STR1111,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Nome Usuário"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT020REL("T1_NOMUSU")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"ST1",Nil,"T1_TIPATE","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1112,STR1112,STR1112,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Atendimento"
				STR1113,STR1113,STR1113,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tipo de Atendimento"
				"@!",;//Picture
				"NaoVazio()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1114,STR1114,STR1114,;//Box Port.,Box Esp.,Box Ing. # "1=Manutenção;2=Facilities;3=Ambos"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//ST6 - FAMILIAS DE BEM/LOCALIZACAO  //
//-----------------------------------//
aAdd(aSX3,{	"ST6",Nil,"T6_TIPOFAM","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1115,STR1115,STR1115,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tp. Família"
				STR1115,STR1115,STR1115,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tp. Família"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(Inclui,"1",ST6->T6_TIPOFAM)',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1116,STR1116,STR1116,;//Box Port.,Box Esp.,Box Ing. # "1=Bem;2=Localização"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

/*
//-----------------------------------//
//STK - BLOQUEIO DE FUNCIONÁRIOS     //
//-----------------------------------//
aAdd(aSX3,{	"STK",Nil,"TK_SOLICI","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# 	"Solicitação"
				STR1117,STR1117,STR1117,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Solicitação de Serviço"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
*/
//-----------------------------------//
//TAF - ESTRUTUTA ORGANIZACIONAL     //
//-----------------------------------//
aAdd(aSX3,{	"TAF",Nil,"TAF_CODFAM","C",nTamST6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1118,STR1118,STR1118,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		#		"Família"
				STR1119,STR1119,STR1119,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Família Local."
				"@!",;//Picture
				'ExistCpo("ST6",M->TAF_CODFAM+"2",1)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"ST6LOC",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TAF",Nil,"TAF_DESFAM","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# 	"Descrição"
				STR1120,STR1120,STR1120,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Descrição Fam."
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'ST6->(VDISP(M->TAF_CODFAM,"ST6->T6_NOME"))',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TQB - SOLICITACAO DE SERVICO       //
//-----------------------------------//
aAdd(aSX3,{	"TQB",Nil,"TQB_MEMODG","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1121,STR1121,STR1121,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Q. Sintomas"
				STR1121,STR1121,STR1121,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Q. Sintomas"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TQB",Nil,"TQB_TPSERV","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1122,STR1122,STR1122,; //Tit. Port.,Tit.Esp.,Tit.Ing.  	# "Tipo Solicit"
				STR1123,STR1123,STR1123,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Tipo de Solicitação"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"If(Inclui,'1',TQB->TQB_TPSERV)",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1124,STR1124,STR1124,;//Box Port.,Box Esp.,Box Ing.  # "1=Incidente;2=Melhoria"
				"",'MNT280WHEN("TQB_TPSERV")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TQB",Nil,"TQB_CRITIC","N",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1054,STR1054,STR1054,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Criticidade"
				STR1054,STR1054,STR1054,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Criticidade"
				"@E 99,999,999,999",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"If(Inclui,1,TQB->TQB_CRITIC)",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TQB",Nil,"TQB_SEQQUE","C",9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1125,STR1125,STR1125,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Seq. Quest."
				STR1126,STR1126,STR1126,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Sequência do Questionário"
				"@!",;//Picture
				"ExistCPO('TUQ',M->TQB_SEQQUE)",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TQB",Nil,"TQB_SATISF","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1127,STR1127,STR1127,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Pesq. Resp.?"
				STR1128,STR1128,STR1128,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Pesquisa Respondida?"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR0451,STR0451,STR0451,;//Box Port.,Box Esp.,Box Ing. # "1=Sim;2=Não"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TQB",Nil,"TQB_DTCANC","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1129,STR1129,STR1129,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# "Dt. Canc."
				STR1130,STR1130,STR1130,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Data de Cancelamento"
				"99/99/9999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT280REL("TQB_DTCANC")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TQB",Nil,"TQB_HRCANC","C",5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1131,STR1131,STR1131,; //Tit. Port.,Tit.Esp.,Tit.Ing.		#	"Hr. Canc."
				STR1132,STR1132,STR1132,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Hora de Cancelamento"
				"99:99",;//Picture
				'NGVALHORA(M->TQB_HRCANC, .T.)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT280REL("TQB_HRCANC")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TQB",Nil,"TQB_CDCANC","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1133,STR1133,STR1133,; //Tit. Port.,Tit.Esp.,Tit.Ing.   # "Mot. Canc."
				STR1134,STR1134,STR1134,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Motivo do Cancelamento"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TQB",Nil,"TQB_MECANC","M",80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1133,STR1133,STR1133,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Mot. Canc."
				STR1134,STR1134,STR1134,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Motivo do Cancelamento"
				"",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"If(INCLUI,'',MSMM(TQB->TQB_CDCANC,80))",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","V",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TUA - RESTRICAO ARVORE LOGICA      //
//-----------------------------------//
cCombo := STR0451 //"1=Sim;2=Não"
aAdd(aSX3,{	"TUA",Nil,"TUA_INFSER","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1135,STR1135,STR1135,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Inf. Serviço"
				STR1136,STR1136,STR1136,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Informa Serviço"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUA",Nil,"TUA_INCTER","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1137,STR1137,STR1137,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Outro Usuár."
				STR1138,STR1138,STR1138,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Inclui Para Outro Usuário"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUA",Nil,"TUA_INFTPS","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1139,STR1139,STR1139,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Inf. Tp. Ser."
				STR1139,STR1139,STR1139,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Inf. Tp. Ser."
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUA",Nil,"TUA_VISBEM","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1140,STR1140,STR1140,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Vis. Td. Bens"
				STR1140,STR1140,STR1140,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Vis. Td. Bens"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUA",Nil,"TUA_DISTSS","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1141,STR1141,STR1141,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Distrib. SS?"
				STR1141,STR1141,STR1141,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Distrib. SS?"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUA",Nil,"TUA_TRANSS","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1142,STR1142,STR1142,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Transf. SS?"
				STR1142,STR1142,STR1142,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Transf. SS?"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUA",Nil,"TUA_CANCSS","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1143,STR1143,STR1143,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cancela SS?"
				STR1143,STR1143,STR1143,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cancela SS?"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				

aAdd(aSX3,{	"TUA",Nil,"TUA_FECHSS","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1144,STR1144,STR1144,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Fecha SS?"
				STR1144,STR1144,STR1144,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Fecha SS?"
				"@!",;//Picture
				'Pertence("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
																															
//-----------------------------------//
//TU2 - QUESTIONARIO PROBLEMA/SOLUCAO//
//-----------------------------------//
aAdd(aSX3,{	"TU2",Nil,"TU2_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU2",Nil,"TU2_CODFAM","C",nTamST6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1118,STR1118,STR1118,; //Tit. Port.,Tit.Esp.,Tit.Ing.   	# 	"Família"
				STR1145,STR1145,STR1145,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Família Bem/Loc."
				"@!",;//Picture
				"MNT299VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"ST6",1,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU2",Nil,"TU2_DESFAM","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.			# 	"Descrição"
				STR1120,STR1120,STR1120,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Descrição Fam."
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'ST6->(VDISP(M->TU2_CODFAM,"ST6->T6_NOME"))',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'ST6->(VDISP(TU2->TU2_CODFAM,"ST6->T6_NOME"))',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU2",Nil,"TU2_TIPMOD","C",nTamTQR,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0075,STR0075,STR0075,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Tipo Modelo"
				STR0075,STR0075,STR0075,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo Modelo"
				"@!",;//Picture
				"MNT299VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"TQR",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU2",Nil,"TU2_DESMOD","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.			#	"Dscrição"
				STR1146,STR1146,STR1146,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Descrição Tipo"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'TQR->(VDISP(M->TU2_TIPMOD,"TQR->TQR_DESMOD"))',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'TQR->(VDISP(TU2->TU2_TIPMOD,"TQR->TQR_DESMOD"))',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TU3 - ITENS QUESTIONARIO           //
//-----------------------------------//
aAdd(aSX3,{	"TU3",Nil,"TU3_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_CODFAM","C",nTamST6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1118,STR1118,STR1118,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Família" 
				STR1145,STR1145,STR1145,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Família Bem/Loc."
				"@!",;//Picture
				'ExistCpo("ST6",M->TU3_CODFAM)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"ST6",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_TIPMOD","C",nTamTQR,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0075,STR0075,STR0075,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tipo Modelo"
				STR0075,STR0075,STR0075,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo Modelo"
				"@!",;//Picture
				'ExistCpo("TQR",M->TU3_TIPMOD)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"TQR",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_CODNIV","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1147,STR1147,STR1147,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Código Item"
				STR1147,STR1147,STR1147,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código Item"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_NIVSUP","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1148,STR1148,STR1148,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Item Superior"
				STR1148,STR1148,STR1148,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Item Superior"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_ORDEM","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0113,STR0113,STR0113,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Ordem"
				STR0113,STR0113,STR0113,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Ordem"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
												
aAdd(aSX3,{	"TU3",Nil,"TU3_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1149,STR1149,STR1149,; //Tit. Port.,Tit.Esp.,Tit.Ing.  	# "Tipo"
				STR1107,STR1107,STR1107,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Tipo Item"
				"@!",;//Picture
				"MNT299VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1150,STR1150,STR1150,;//Box Port., Box Esp., Box Ing. # "1=Problema;2=Pergunta;3=Tipo Serviço"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_CODOCO","C",nTamST8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0688,STR0688,STR0688,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Ocorrência"
				STR0688,STR0688,STR0688,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Ocorrência"
				"@!",;//Picture
				"MNT299VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"ST8299",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT299WHEN("M->TU3_CODOCO")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_DESOCO","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.		#	 "Descrição"
				STR1151,STR1151,STR1151,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Descrição Ocorrência"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'ST8->(VDISP(M->TU3_CODOCO,"ST8->T8_NOME"))',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'ST8->(VDISP(TU3->TU3_CODOCO,"ST8->T8_NOME"))',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_CDSERV","C",nTamTQ3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1152,STR1152,STR1152,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tipo Serviço"
				STR1153,STR1153,STR1153,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Código do Tipo Serviço"
				"@!",;//Picture
				"MNT299VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"TQ3",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT299WHEN("M->TU3_CDSERV")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TU3",Nil,"TU3_NMSERV","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1154,STR1154,STR1154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Nome Serviço"
				STR1155,STR1155,STR1155,;//Desc. Port.,Desc.Esp.,Desc.Ing.   # "Nome do Tipo Serviço"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'TQ3->(VDISP(TU3->TU3_CDSERV,"TQ3->TQ3_NMSERV"))',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'TQ3->(VDISP(TU3->TU3_CDSERV,"TQ3->TQ3_NMSERV"))',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
								
aAdd(aSX3,{	"TU3",Nil,"TU3_PERGUN","C",50,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1156,STR1156,STR1156,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Pergunta"
				STR1156,STR1156,STR1156,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Pergunta"
				"@!",;//Picture
				"MNT299VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT299WHEN("M->TU3_PERGUN")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_COMBO","C",250,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1157,STR1157,STR1157,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Opções"
				STR1157,STR1157,STR1157,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Opções"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT299WHEN("M->TU3_COMBO")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

cBox := STR1158 //"1=Opção Exclusiva;2=Várias Opções"	
aAdd(aSX3,{	"TU3",Nil,"TU3_TPLIST","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1159,STR1159,STR1159,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Tipo Respost"
				STR1482,STR1482,STR1482,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo Resposta"
				"@!",;//Picture
				"Pertence('12')",;//Valid
				X3_EMUSO_USADO,;//Usado
				'"1"',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cBox,cBox,cBox,;//Box Port.,Box Esp.,Box Ing.
				"",'MNT299WHEN("M->TU3_TPLIST")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU3",Nil,"TU3_PERGOP","C",100,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1160,STR1160,STR1160,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Opção Perg."
				STR1160,STR1160,STR1160,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Opção Perg."
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT299WHEN("M->TU3_PERGOP")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TU7 - DEFINICAO CRITICADE          //
//-----------------------------------//
aAdd(aSX3,{	"TU7",Nil,"TU7_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU7",Nil,"TU7_OPCAO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1161,STR1161,STR1161,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Opção"
				STR1161,STR1161,STR1161,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Opção"
				"@!",;//Picture
				"Pertence('1234')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1168,STR1168,STR1168,;//Box Port.,Box Esp.,Box Ing. # "1=CC;2=FAM;3=BEM;4=LOC"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU7",Nil,"TU7_CODIGO","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Código"
 				STR0116,STR0116,STR0116,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU7",Nil,"TU7_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# 	"Descrição"
				STR1044,STR1044,STR1044,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Descrição"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TU7",Nil,"TU7_CRITIC","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1054,STR1054,STR1054,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Criticidade"
				STR1054,STR1054,STR1054,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Criticidade"
				"999",;//Picture
				"MNT297VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","Type('lALTERA') != 'U' .and. lALTERA","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
//-----------------------------------//
//TU9 - CRITICIDADE                  //
//-----------------------------------//
aAdd(aSX3,{	"TU9",Nil,"TU9_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU9",Nil,"TU9_CODIGO","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Código"
				STR0116,STR0116,STR0116,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código"
				"@!",;//Picture
				'ExistChav("TU9",M->TU9_CODIGO) .and. FreeForUse("TU9")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'IF(INCLUI,GETSXENUM("TU9","TU9_CODIGO"),TU9->TU9_CODIGO)',;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU9",Nil,"TU9_PERCIN","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1162,STR1162,STR1162,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "% Inicial"
				STR1162,STR1162,STR1162,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "% Inicial"
				"999",;//Picture
				"MNT293VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TU9",Nil,"TU9_PERCFI","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1163,STR1163,STR1163,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "% Final"
				STR1163,STR1163,STR1163,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "% Final"
				"999",;//Picture
				"MNT293VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TU9",Nil,"TU9_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.  	#  "Descrição"
				STR1044,STR1044,STR1044,;//Desc. Port.,Desc.Esp.,Desc.Ing.  #  "Descrição"
				"@!",;//Picture
				"NaoVazio()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				

aAdd(aSX3,{	"TU9",Nil,"TU9_OBSERV","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Observação"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Observação"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TU9",Nil,"TU9_MEMO","M",80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Observação"
				STR0411,STR0411,STR0411,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Observação"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'If(INCLUI,"",MSMM(TU9->TU9_OBSERV,80))',;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU9",Nil,"TU9_CORLEG","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1078,STR1078,STR1078,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Cor Legenda"
				STR1078,STR1078,STR1078,;//Desc. Port.,Desc.Esp.,Desc.Ing.  #  "Cor Legenda"
				"@!",;//Picture
				"MNT293VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT293CBOX()","#MNT293CBOX()","#MNT293CBOX()",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU9",Nil,"TU9_DESLEG","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1164,STR1164,STR1164,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Desc. Leg."
				STR1164,STR1164,STR1164,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Desc. Leg."
				"@!",;//Picture
				"NaoVazio()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU9",Nil,"TU9_TMPMAX","C",7,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1165,STR1165,STR1165,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tempo Máx."
				STR1165,STR1165,STR1165,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tempo Máx."
				"9999:99",;//Picture
				"MNT293VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TU9",Nil,"TU9_PRIORI","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1166,STR1166,STR1166,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Prioridade"
				STR1166,STR1166,STR1166,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Prioridade"
				"9999:99",;//Picture
				"MNT293VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1167,STR1167,STR1167,;//Box Port.,Box Esp.,Box Ing. # "1=Alta;2=Média;3=Baixa"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
																								
//-----------------------------------//
//TUC - CRITICIDADE POR SAZONALIDADE //
//-----------------------------------//
aAdd(aSX3,{	"TUC",Nil,"TUC_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing.
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUC",Nil,"TUC_OPCAO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1161,STR1161,STR1161,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Opção"
				STR1161,STR1161,STR1161,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Opção"
				"@!",;//Picture
				"Pertence('1234')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1168,STR1168,STR1168,;//Box Port.,Box Esp.,Box Ing.  # "1=CC;2=FAM;3=BEM;4=LOC"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUC",Nil,"TUC_CODIGO","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Código"
				STR0116,STR0116,STR0116,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUC",Nil,"TUC_PERINI","C",5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1169,STR1169,STR1169,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Período Ini."
				STR1485,STR1485,STR1485,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Período Início"
				"99/99",;//Picture
				"MNT297VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUC",Nil,"TUC_PERFIM","C",5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1170,STR1170,STR1170,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Período Fim"
				STR1170,STR1170,STR1170,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Período Fim"
				"99/99",;//Picture
				"MNT297VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUC",Nil,"TUC_CRITIC","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1054,STR1054,STR1054,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Criticidade"
				STR1054,STR1054,STR1054,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Criticidade"
				"999",;//Picture
				"MNT297VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TUD - CRITERIOS DE DISTRIBUICAO    //
//-----------------------------------//
aAdd(aSX3,{	"TUD",Nil,"TUD_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   #"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUD",Nil,"TUD_CODIGO","C",06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Código"
				STR0116,STR0116,STR0116,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Código"
				"@!",;//Picture
				'ExistChav("TUD",M->TUD_CODIGO) .and. FreeForUse("TUD")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'IF(INCLUI,GETSXENUM("TUD","TUD_CODIGO"),TUD->TUD_CODIGO)',;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUD",Nil,"TUD_TIPATE","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1171,STR1171,STR1171,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tipo Atend."
				STR1487,STR1487,STR1487,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo Atendente"
				"@!",;//Picture
				'MNT298VAL()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'IF(INCLUI,"1",TUD->TUD_TIPATE)',;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1172,STR1172,STR1172,;//Box Port.,Box Esp.,Box Ing. # "1=Equipe;2=Atendente;"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUD",Nil,"TUD_FILATE","C",02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1173,STR1173,STR1173,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Filial Atend."
				STR1483,STR1483,STR1483,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Atendente"
				"@!",;//Picture
				'MNT298VAL()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				"XM0",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT298WHEN("TUD_FILATE")',"","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUD",Nil,"TUD_CODATE","C",06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1174,STR1174,STR1174,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Atendente"
				STR1174,STR1174,STR1174,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Atendente"
				"@!",;//Picture
				'MNT298VAL()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"TP4",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT298WHEN("TUD_CODATE")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUD",Nil,"TUD_DESATE","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing.  		# "Nome"
				STR1175,STR1175,STR1175,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Nome do Atendente" 
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT298REL("TUD_DESATE")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'MNT298REL("TUD_DESATE",.T.)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUD",Nil,"TUD_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing. #  "Descrição"
				STR1044,STR1044,STR1044,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Descrição"
				"@!",;//Picture
				"NaoVazio()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUD",Nil,"TUD_LOGICA","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1176,STR1176,STR1176,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Lógica Val."
				STR1486,STR1486,STR1486,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Lógica de Validação"
				"@!",;//Picture
				"MNT298VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'If(Inclui,"1",TUD->TUD_LOGICA)',;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1177,STR1177,STR1177,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TUE - CRITERIOS DE DISTRIBUICAO    //
//-----------------------------------//
aAdd(aSX3,{	"TUE",Nil,"TUE_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUE",Nil,"TUE_CODREG","C",06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1178,STR1178,STR1178,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Código Regra"
				STR1178,STR1178,STR1178,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código Regra"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

cCombo := STR1179 //"1=C. de Custo;2=C. de Trabalho;3=Família;4=Tipo Modelo;5=Local. Lógica;6=Bem;7=Local. Física;8=Tipo Serviço;9=Sazonalidade"
aAdd(aSX3,{	"TUE",Nil,"TUE_TIPO","C",01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1149,STR1149,STR1149,; //Tit. Port.,Tit.Esp.,Tit.Ing.   			# 	"Tipo"
				STR1180,STR1180,STR1180,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo Parâmetro"
				"@!",;//Picture
				"MNT298VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUE",Nil,"TUE_CODIGO","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Código"
				STR0116,STR0116,STR0116,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Código"
				"@!",;//Picture
				"MNT298VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"CTT",0,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT298WHEN("TUE_CODIGO")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUE",Nil,"TUE_DESCRI","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing. #  "Descrição"
				STR1044,STR1044,STR1044,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Descrição"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"If(!Inclui,MNT298REL('TUE_DESCRI'),'')",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUE",Nil,"TUE_PERINI","C",5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1169,STR1169,STR1169,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Período Ini."
				STR1485,STR1485,STR1485,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Período Inicio"
				"99/99",;//Picture
				"MNT298VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT298WHEN("TUE_PERINI")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUE",Nil,"TUE_PERFIM","C",5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1170,STR1170,STR1170,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Período Fim"
				STR1170,STR1170,STR1170,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Período Fim"
				"99/99",;//Picture
				"MNT298VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT298WHEN("TUE_PERFIM")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


//-----------------------------------//
//TUF - COMPLEMENTO USUARIOS         //
//-----------------------------------//
aAdd(aSX3,{	"TUF",Nil,"TUF_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUF",Nil,"TUF_CODUSR","C",06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1084,STR1084,STR1084,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Usuário"
				STR1084,STR1084,STR1084,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Usuário"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"USR",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUF",Nil,"TUF_LOGUSR","C",25,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1181,STR1181,STR1181,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Login"
				STR1181,STR1181,STR1181,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Login"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"MNT909REL('TUF_LOGUSR')",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","MNT909REL('TUF_LOGUSR',.T.)","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUF",Nil,"TUF_NOMUSR","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing.  #  "Nome"
				STR0201,STR0201,STR0201,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Nome"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"MNT909REL('TUF_NOMUSR')",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","MNT909REL('TUF_NOMUSR',.T.)","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUF",Nil,"TUF_DEPUSR","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1182,STR1182,STR1182,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Departamento"
				STR1182,STR1182,STR1182,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Departamento"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"MNT909REL('TUF_DEPUSR')",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","MNT909REL('TUF_DEPUSR',.T.)","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUF",Nil,"TUF_CARUSR","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1183,STR1183,STR1183,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cargo"
				STR1183,STR1183,STR1183,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Cargo"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"MNT909REL('TUF_CARUSR')",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","MNT909REL('TUF_CARUSR',.T.)","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUF",Nil,"TUF_EMAUSR","C",80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1184,STR1184,STR1184,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "E-mail"
				STR1184,STR1184,STR1184,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "E-mail"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"MNT909REL('TUF_EMAUSR')",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","MNT909REL('TUF_EMAUSR',.T.)","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUF",Nil,"TUF_RAMUSR","C",04,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1185,STR1185,STR1185,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Ramal"
				STR1185,STR1185,STR1185,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Ramal"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"MNT909REL('TUF_RAMUSR')",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUF",Nil,"TUF_TE1USR","C",14,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1186,STR1186,STR1186,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Contato 1"
				STR1186,STR1186,STR1186,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Contato 1" 
				"(99) 9999-9999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUF",Nil,"TUF_TE2USR","C",14,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1187,STR1187,STR1187,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Contato 2"
				STR1187,STR1187,STR1187,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Contato 2"
				"(99) 9999-9999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-----------------------------------//
//TUG - PRE-FILTRO DE DISTRIBUICAO   //
//-----------------------------------//
aAdd(aSX3,{	"TUG",Nil,"TUG_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUG",Nil,"TUG_CODFAM","C",nTamST6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1118,STR1118,STR1118,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Família"
				STR1145,STR1145,STR1145,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Família Bem/Loc."
				"@!",;//Picture
				"MNT294VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"ST6",1,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUG",Nil,"TUG_DESFAM","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing. #  "Descrição"
				STR1120,STR1120,STR1120,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Descrição Fam."
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'ST6->(VDISP(M->TUG_CODFAM,"ST6->T6_NOME"))',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'ST6->(VDISP(TUG->TUG_CODFAM,"ST6->T6_NOME"))',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUG",Nil,"TUG_CDSERV","C",nTamTQ3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1152,STR1152,STR1152,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# "Tipo Serviço"
				STR1153,STR1153,STR1153,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Código do Tipo Serviço"
				"@!",;//Picture
				"MNT294VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"TQ3",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUG",Nil,"TUG_NMSERV","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1154,STR1154,STR1154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  			# "Nome Serviço"
				STR1155,STR1155,STR1155,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Nome do Tipo Serviço"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'TQ3->(VDISP(M->TUG_CDSERV,"TQ3->TQ3_NMSERV"))',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'TQ3->(VDISP(TUG->TUG_CDSERV,"TQ3->TQ3_NMSERV"))',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUG",Nil,"TUG_QTDREI","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1188,STR1188,STR1188,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Tempo Reinc."
				STR1189,STR1189,STR1189,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tempo Reincidência"
				"999",;//Picture
				"MNT294VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	"TUG",Nil,"TUG_UNIREI","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1190,STR1190,STR1190,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Un. Reincid."
				STR1191,STR1191,STR1191,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Unidade Reincidência"
				"@!",;//Picture
				"MNT294VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1196,STR1196,STR1196,;//Box Port.,Box Esp.,Box Ing.   # "1=Dia;2=Mês;3=Ano;"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
								
aAdd(aSX3,{	"TUG",Nil,"TUG_TMPMAX","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1165,STR1165,STR1165,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tempo Máx."
				STR1192,STR1192,STR1192,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Tempo Máx. Atendimento"
				"999:99",;//Picture
				"MNT294VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

//-----------------------------------//
//TUH - ITENS DO PRE-FILTRO DE DIST. //
//-----------------------------------//
aAdd(aSX3,{	"TUH",Nil,"TUH_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUH",Nil,"TUH_CODFAM","C",nTamST6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1118,STR1118,STR1118,; //Tit. Port.,Tit.Esp.,Tit.Ing.  		# "Família"
				STR1145,STR1145,STR1145,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Família Bem/Loc."
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUH",Nil,"TUH_CDSERV","C",nTamTQ3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1152,STR1152,STR1152,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tipo Serviço"
				STR1153,STR1153,STR1153,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Tipo Serviço"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	"TUH",Nil,"TUH_TIPATE","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1171,STR1171,STR1171,; //Tit. Port.,Tit.Esp.,Tit.Ing.	# "Tipo Atend."
				STR1487,STR1487,STR1487,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo Atendente"
				"@!",;//Picture
				"MNT294VAL()",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1193,STR1193,STR1193,;//Box Port.,Box Esp.,Box Ing. // "1=Equipe;2=Atendente;3=Terceiros;"
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUH",Nil,"TUH_FILATE","C",02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1173,STR1173,STR1173,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Filial Atend."
				STR1483,STR1483,STR1483,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Atendente"
				"@!",;//Picture
				'MNT294VAL()',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				"XM0",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT294WHEN("TUH_FILATE")',"","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUH",Nil,"TUH_CODATE","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1174,STR1174,STR1174,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Atendente"
				STR1174,STR1174,STR1174,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Atendente"
				"@!",;//Picture
				'MNT294VAL()',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"TP4",0,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNT294WHEN("TUH_CODATE")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUH",Nil,"TUH_LOJATE","C",nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
 				STR1194,STR1194,STR1194,; //Tit. Port.,Tit.Esp.,Tit.Ing.   # "Loja Atend."
				STR1484,STR1484,STR1484,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Loja do Atendente"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUH",Nil,"TUH_DESATE","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Nome"
				STR1175,STR1175,STR1175,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Nome do Atendente"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT294REL("TUH_DESATE")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUH",Nil,"TUH_CCUSTO","C",nTamCTT,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0278,STR0278,STR0278,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Centro Custo"
				STR0278,STR0278,STR0278,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Centro Custo"
				"@!",;//Picture
				"MNT294VAL()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"CTT",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","004","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUH",Nil,"TUH_DESCC","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.  #  "Descrição"
				STR1044,STR1044,STR1044,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Descrição"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT294REL("TUH_DESCC")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//Follow up
aAdd(aSX3,{	"TUM",Nil,"TUM_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUM",Nil,"TUM_SOLICI","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Solicitação"
				STR1195,STR1195,STR1195,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Número da Solicitação"
				"@!",;//Picture
				"ExistCpo('TQB',M->TUM_SOLICI)",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUM",Nil,"TUM_CODFOL","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1197,STR1197,STR1197,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Follow-up"
				STR1198,STR1198,STR1198,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Número do Follow-up"
				"@!",;//Picture
				"ExistCpo('SX5','RQ'+M->TUM_CODFOL)",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"RQ",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUM",Nil,"TUM_NOMFOL","C",25,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.  #  "Descrição"
				STR1044,STR1044,STR1044,;//Desc. Port.,Desc.Esp.,Desc.Ing.  #  "Descrição"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"If(INCLUI,Space(55),NGSEEK('SX5','RQ'+TUM->TUM_CODFOL,1,'X5_DESCRI'))",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","NGSEEK('SX5','RQ'+TUM->TUM_CODFOL,1,'X5_DESCRI')","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUM",Nil,"TUM_USUARI","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1084,STR1084,STR1084,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Usuário"
				STR1199,STR1199,STR1199,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Usuário da Ação"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"If(INCLUI,RetCodUsr(),TUM->TUM_USUARI)",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	"TUM",Nil,"TUM_NOMUSU","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Nome"
				STR1200,STR1200,STR1200,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Nome do Usuário"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT280REL("TUM_NOMUSU")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'MNT280REL("TUM_NOMUSU",.T.)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
								
aAdd(aSX3,{	"TUM",Nil,"TUM_DTINIC","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1201,STR1201,STR1201,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Dt. Inic."
				STR1202,STR1202,STR1202,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Data de Início do Follw-up"
				"99/99/9999",;//Picture
				'A291VldTUM("TUM_DTINIC")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao // If(INCLUI,dDataBase,TUM->TUM_DTINIC)
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUM",Nil,"TUM_HRINIC","C",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1203,STR1203,STR1203,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Hr. Inic."
				STR1204,STR1204,STR1204,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Hora de Início do Follw-up"
				"99:99:99",;//Picture
				'A291VldTUM("TUM_HRINIC")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao // If(INCLUI,Time(),TUM->TUM_HRINIC)
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUM",Nil,"TUM_DTFIM","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1205,STR1205,STR1205,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Dt. Fim"
				STR1206,STR1206,STR1206,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Data de Term. do Follw-up"
				"99/99/9999",;//Picture
				'A291VldTUM("TUM_DTFIM")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao // If(INCLUI,dDataBase,TUM->TUM_DTFIM)
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUM",Nil,"TUM_HRFIM","C",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1207,STR1207,STR1207,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Hr. Fim"
				STR1208,STR1208,STR1208,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Hora de Term. do Follw-up"
				"99:99:99",;//Picture
				'A291VldTUM("TUM_HRFIM")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao // If(INCLUI,Time(),TUM->TUM_HRFIM)
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUM",Nil,"TUM_HRTOTA","C",9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1209,STR1209,STR1209,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Hora Total"
				STR1210,STR1210,STR1210,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Hora Total Atendimento"
				"999:99:99",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUM",Nil,"TUM_FILATE","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1173,STR1173,STR1173,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Filial Atend."
				STR1483,STR1483,STR1483,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Atendente"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				"XM0",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				""," ","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUM",Nil,"TUM_ATENDE","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1174,STR1174,STR1174,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Atendente"
				STR1211,STR1211,STR1211,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Atendente da Ação"
				"@!",;//Picture
				"ExistCpo('ST1',M->TUM_ATENDE,1)",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				"ST1",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
				
aAdd(aSX3,{	"TUM",Nil,"TUM_NOMATE","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Nome"
				STR1212,STR1212,STR1212,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Nome do Atendente"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT280REL("TUM_NOMATE")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'MNT280REL("TUM_NOMATE",.T.)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
								

aAdd(aSX3,{	"TUM",Nil,"TUM_OBSERV","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Observação"
				STR1213,STR1213,STR1213,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Observação do Follow-Up"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUM",Nil,"TUM_MEMO1","M",80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Observação"
				STR1213,STR1213,STR1213,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Observação do Follow-Up"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"If(INCLUI,'',MSMM(TUM->TUM_OBSERV,80))",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//Grupo de Perguntas Pesquisa
aAdd(aSX3,{	"TUN",Nil,"TUN_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUN",Nil,"TUN_CODIGO","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Código"
				STR1214,STR1214,STR1214,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Grupo"
				"@!",;//Picture
				"EXISTCHAV('TUN',M->TUN_CODIGO)",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUN",Nil,"TUN_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.  #  "Descrição"
				STR1215,STR1215,STR1215,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Descrição do Grupo"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		


//Pesquisa de Satisfação
aAdd(aSX3,{	"TUO",Nil,"TUO_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUO",Nil,"TUO_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1161,STR1161,STR1161,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Opção"
				STR1161,STR1161,STR1161,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Opção"
				"@!",;//Picture
				"MNT307VAL('TUO_TIPO')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUO_TIPO')","#MNT307BOX('TUO_TIPO')","#MNT307BOX('TUO_TIPO')",;//Box Port.,Box Esp.,Box Ing.
				"","MNT307WHEN('TUO_TIPO')","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUO",Nil,"TUO_CODIGO","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Código"
				STR0116,STR0116,STR0116,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código"
				"@!",;//Picture
				"MNT307VAL('TUO_CODIGO')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"ST6",1,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","MNT307WHEN('TUO_CODIGO')",""," ","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUO",Nil,"TUO_LOJA","C",nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0067,STR0067,STR0067,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Loja"
				STR0067,STR0067,STR0067,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Loja"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",".F.","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
								
aAdd(aSX3,{	"TUO",Nil,"TUO_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.   #  "Descrição"
				STR1044,STR1044,STR1044,;//Desc. Port.,Desc.Esp.,Desc.Ing.  #  "Descrição"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"IF(INCLUI,SPACE(40),MNT307REL('TUO_DESCRI'))",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","MNT307REL('TUO_DESCRI',.T.)"," ","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUO",Nil,"TUO_DESABI","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1216,STR1216,STR1216,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Desabilita?"
				STR1217,STR1217,STR1217,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Questionário desabilita?"
				"@!",;//Picture
				"MNT307VAL('TUO_DESABI')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"IF(INCLUI,'2',TUO->TUO_DESABI)",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUO_DESABI')","#MNT307BOX('TUO_DESABI')","#MNT307BOX('TUO_DESABI')",;//Box Port.,Box Esp.,Box Ing.
				"","MNT307WHEN('TUO_DESABI')",""," ","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
//Perguntas Pesquisa
aAdd(aSX3,{	"TUP",Nil,"TUP_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial" 
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUP",Nil,"TUP_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1161,STR1161,STR1161,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Opção"
				STR1161,STR1161,STR1161,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Opção"
				"@!",;//Picture
				"MNT307VAL('TUP_TIPO')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUO_TIPO')","#MNT307BOX('TUO_TIPO')","#MNT307BOX('TUO_TIPO')",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
								
aAdd(aSX3,{	"TUP",Nil,"TUP_QUESTI","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1218,STR1218,STR1218,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Questionário"
				STR1219,STR1219,STR1219,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Questionário"
				"@!",;//Picture                                                                                              
				"MNT307VAL('TUP_QUESTI')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUP",Nil,"TUP_LOJA","C",nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0067,STR0067,STR0067,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Loja"
				STR0067,STR0067,STR0067,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Loja"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				" ",1,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",".F.","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
								
aAdd(aSX3,{	"TUP",Nil,"TUP_NOMQUE","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.  #  "Descrição"
				STR1220,STR1220,STR1220,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Descrição do Questionário"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"IF(INCLUI,SPACE(40),MNT307REL('TUP_NOMQUE'))",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","MNT307REL('TUP_NOMQUE',.T.)"," ","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUP",Nil,"TUP_QUESTA","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1221,STR1221,STR1221,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Questão"
				STR1222,STR1222,STR1222,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código da Questão"
				"999",;//Picture
				"MNT307VAL('TUP_QUESTA')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUP",Nil,"TUP_PERGUN","C",60,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1156,STR1156,STR1156,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Pergunta"
				STR1223,STR1223,STR1223,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Pergunta da Questão"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUP",Nil,"TUP_CODGRU","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1224,STR1224,STR1224,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Grupo"
				STR1225,STR1225,STR1225,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Grupo Pergunta"
				"@!",;//Picture
				"MNT307VAL('TUP_CODGRU')",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TUN",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUP",Nil,"TUP_NOMGRU","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1226,STR1226,STR1226,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Nome Grupo"
				STR1227,STR1227,STR1227,;//Desc. Port.,Desc.Esp.,Desc.Ing. #"Nome Grupo Pergunta"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUP",Nil,"TUP_ORDEM","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0113,STR0113,STR0113,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Ordem"
				STR0113,STR0113,STR0113,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Ordem"
				"999999",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUP",Nil,"TUP_TPLIST","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1228,STR1228,STR1228,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tipo Respos."
				STR1229,STR1229,STR1229,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Tipo Resposta" 
				"@!",;//Picture
				"MNT307VAL('TUP_TPLIST')",;//Valid
				X3_EMUSO_USADO,;//Usado
				"'1'",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUP_TPLIST')","#MNT307BOX('TUP_TPLIST')","#MNT307BOX('TUP_TPLIST')",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUP",Nil,"TUP_ONMEMO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0752,STR0752,STR0752,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Campo Obs."
				STR0752,STR0752,STR0752,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Campo Obs."
				"@!",;//Picture
				"MNT307VAL('TUP_ONMEMO')",;//Valid
				X3_EMUSO_USADO,;//Usado
				"'2'",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUP_ONMEMO')","#MNT307BOX('TUP_ONMEMO')","#MNT307BOX('TUP_ONMEMO')",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUP",Nil,"TUP_PERGUT","C",205,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1230,STR1230,STR1230,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Respostas"
				STR1231,STR1231,STR1231,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Respostas Pergunta"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				"","MNT307WHEN('TUP_PERGUT')","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUP",Nil,"TUP_2PERGU","C",205,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1232,STR1232,STR1232,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cont. Respostas"
				STR1233,STR1233,STR1233,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Cont. Respostas Pergunta"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				"","MNT307WHEN('TUP_2PERGU')","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUP",Nil,"TUP_VALORE","C",205,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1234,STR1234,STR1234,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Valores"
				STR1235,STR1235,STR1235,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Valores das Respostas"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//Questinário da Solicitação
aAdd(aSX3,{	"TUQ",Nil,"TUQ_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUQ",Nil,"TUQ_SEQUEN","C",9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0117,STR0117,STR0117,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Sequência"
				STR1126,STR1126,STR1126,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Sequência do Questionário"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",""," ","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUQ",Nil,"TUQ_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1161,STR1161,STR1161,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Opção"
				STR1161,STR1161,STR1161,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Opção"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUO_TIPO')","#MNT307BOX('TUO_TIPO')","#MNT307BOX('TUO_TIPO')",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
								
aAdd(aSX3,{	"TUQ",Nil,"TUQ_QUESTI","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1218,STR1218,STR1218,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Questionário"
				STR1219,STR1219,STR1219,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Questinário"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUQ",Nil,"TUQ_LOJA","C",nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0067,STR0067,STR0067,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Loja"
				STR0067,STR0067,STR0067,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Loja"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				" ",1,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",".F.","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
												
aAdd(aSX3,{	"TUQ",Nil,"TUQ_QUESTA","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1221,STR1221,STR1221,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Questão"
				STR1222,STR1222,STR1222,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código da Questão"
				"999",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUQ",Nil,"TUQ_RESPOS","C",205,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1236,STR1236,STR1236,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Resposta"
				STR1237,STR1237,STR1237,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Resposta Pergunta"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				"","MNT307WHEN('TUQ_RESPOS')","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUQ",Nil,"TUQ_VALOR","N",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1238,STR1238,STR1238,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Valor da Resp."
				STR1239,STR1239,STR1239,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Valor da Resposta" 
				"99",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUQ",Nil,"TUQ_CODCOM","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1240,STR1240,STR1240,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cod. Comp."
				STR1241,STR1241,STR1241,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código Complemento"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUQ",Nil,"TUQ_COMPLE","M",80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1242,STR1242,STR1242,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Complemento"
				STR1243,STR1243,STR1243,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Complemento da Resposta"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"If(INCLUI,'',MSMM(TUQ->TUQ_CODCOM,80))",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUQ",Nil,"TUQ_PERGUN","C",60,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1156,STR1156,STR1156,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Pergunta"
				STR1223,STR1223,STR1223,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Pergunta da Questão"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
	
aAdd(aSX3,{	"TUQ",Nil,"TUQ_ORDEM","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0113,STR0113,STR0113,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Ordem"
				STR0113,STR0113,STR0113,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Ordem"
				"999999",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUQ",Nil,"TUQ_CODGRU","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1224,STR1224,STR1224,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Grupo"
				STR1225,STR1225,STR1225,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Grupo Pergunta"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"TUN",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUQ",Nil,"TUQ_TPLIST","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1228,STR1228,STR1228,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tipo Respos."
				STR1229,STR1229,STR1229,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo Resposta"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"'1'",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUP_TPLIST')","#MNT307BOX('TUP_TPLIST')","#MNT307BOX('TUP_TPLIST')",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUQ",Nil,"TUQ_ONMEMO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0752,STR0752,STR0752,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Campo Obs."
				STR0752,STR0752,STR0752,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Campo Obs."
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"'2'",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUP_ONMEMO')","#MNT307BOX('TUP_ONMEMO')","#MNT307BOX('TUP_ONMEMO')",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
				
aAdd(aSX3,{	"TUQ",Nil,"TUQ_PERGUT","C",205,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1230,STR1230,STR1230,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Respostas"
				STR1231,STR1231,STR1231,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Respostas Pergunta"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUQ",Nil,"TUQ_2PERGU","C",205,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1232,STR1232,STR1232,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cont. Respostas"
				STR1233,STR1233,STR1233,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Cont. Respostas Pergunta"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				" ",;//Relacao
				" ",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

// Executantes da SS
aAdd(aSX3,{	"TUR",Nil,"TUR_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUR",Nil,"TUR_SOLICI","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Solicitação"
				STR1195,STR1195,STR1195,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Número da Solicitação"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
								
aAdd(aSX3,{	"TUR",Nil,"TUR_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1244,STR1244,STR1244,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tp. Exec."
				STR1245,STR1245,STR1245,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo do Executante"
				"@!",;//Picture                                                                                     
				"Pertence('123')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1246,STR1246,STR1246,;//Box Port.,Box Esp.,Box Ing. # "1=Equipe;2=Atendente;3=Terceiro;"
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUR",Nil,"TUR_FILATE","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1173,STR1173,STR1173,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Filial Atend."
				STR1483,STR1483,STR1483,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Atendente"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'',;//Relacao
				"XM0",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				""," ","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
												
aAdd(aSX3,{	"TUR",Nil,"TUR_CODATE","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1174,STR1174,STR1174,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Atendente"
				STR1247,STR1247,STR1247,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Atendente"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUR",Nil,"TUR_LOJATE","C",nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1194,STR1194,STR1194,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Loja Atend."
				STR1484,STR1484,STR1484,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Loja do Atendente"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				" ",1,X3_OBRIGAT_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				""," ","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUR",Nil,"TUR_DESATE","C",30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Nome"
 				STR1175,STR1175,STR1175,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Nome do Atendente"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT280REL("TUR_DESATE")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'MNT280REL("TUR_DESATE",.T.)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TUR",Nil,"TUR_DTRECE","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1248,STR1248,STR1248,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Data Receb."
				STR1249,STR1249,STR1249,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Data de Recebimento"
				"99/99/9999",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				" ",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUR",Nil,"TUR_HRRECE","C",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1250,STR1250,STR1250,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Hora Receb."
				STR1251,STR1251,STR1251,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Hora de Recebimento" 
				"99:99:99",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				" ",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUR",Nil,"TUR_DTFINA","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0208,STR0208,STR0208,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Data Fim"
				STR1252,STR1252,STR1252,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Data Fim Atendimento"
				"99/99/9999",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUR",Nil,"TUR_HRFINA","C",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0226,STR0226,STR0226,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Hora Fim"
				STR1253,STR1253,STR1253,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Hora Fim Atendimento"
				"99:99:99",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

aAdd(aSX3,{	"TUR",Nil,"TUR_HRREAL","C",9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1254,STR1254,STR1254,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Hr. Real."
				STR1255,STR1255,STR1255,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Horas Realizadas"
				"999:99:99",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				" ",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr

/*
// Insumos da SS
aAdd(aSX3,{	"TUU",Nil,"TUU_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUU",Nil,"TUU_SOLICI","C",6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1110,STR1110,STR1110,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Solicitação"
				STR1195,STR1195,STR1195,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Número da Solicitação"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'MNTA291REL("TUU_SOLICI")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_ITEM","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0488,STR0488,STR0488,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Item"
				STR1256,STR1256,STR1256,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Número do Item"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'MNTA291REL("TUU_ITEM")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_SITUAC","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1257,STR1257,STR1257,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Situação"
				STR1258,STR1258,STR1258,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Situação do Insumo"
				"@!",;//Picture
				'MNTA291VLD("TUU_SITUAC")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				'MNTA291REL("TUU_SITUAC")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1259,STR1259,STR1259,;//Box Port.,Box Esp.,Box Ing. # "1=Previsto;2=Realizado"
				"",'MNTA291WHE("TUU_SITUAC")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
								
aAdd(aSX3,{	"TUU",Nil,"TUU_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1260,STR1260,STR1260,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tp. Insumo"
				STR1261,STR1261,STR1261,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Tipo do Insumo"
				"@!",;//Picture
				'MNTA291VLD("TUU_TIPO")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1262,STR1262,STR1262,;//Box Port.,Box Esp.,Box Ing. # "1=Ferramenta;2=Mão de Obra;3=Produto;4=Terceiro"
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUU",Nil,"TUU_CODINS","C",nTamIns,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1263,STR1263,STR1263,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Cód. Insumo"
				STR1264,STR1264,STR1264,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Insumo"
				"@!",;//Picture
				'MNTA291VLD("TUU_CODINS")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"ST1",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","030","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_LOJINS","C",nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1265,STR1265,STR1265,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Loja Insumo"
				STR1266,STR1266,STR1266,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Loja do Insumo"
				"@!",;//Picture
				'MNTA291VLD("TUU_LOJINS")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				" ",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNTA291WHE("TUU_LOJINS")',"","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_DESINS","C",040,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1267,STR1267,STR1267,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Desc. Insumo"
				STR1268,STR1268,STR1268,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Descrição do Insumo"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNTA291REL("TUU_DESINS")',;//Relacao
				" ",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'MNTA291REL("TUU_DESINS", .T.)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_USACAL","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1269,STR1269,STR1269,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Usa Calend.?"
				STR1270,STR1270,STR1270,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Usa Calendário?"
				"@!",;//Picture
				'MNTA291VLD("TUU_USACAL")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				" ",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR0451,STR0451,STR0451,;//Box Port.,Box Esp.,Box Ing. # "1=Sim;2=Não"
				"",'MNTA291WHE("TUU_USACAL")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_QTDREC","N",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1271,STR1271,STR1271,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Recursos"
				STR1272,STR1272,STR1272,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Quantidade de Recursos"
				"999",;//Picture
				'MNT307VAL("TUU_QTDREC")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				"",'MNTA291WHE("TUU_QTDREC")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_QUANTI","N",9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1045,STR1045,STR1045,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Quantidade"
				STR1273,STR1273,STR1273,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Quantidade do Insumo"
				"999,999.99",;//Picture
				'MNTA291VLD("TUU_QUANTI")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_UNIDAD","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1274,STR1274,STR1274,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Unidade"
				STR1275,STR1275,STR1275,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Unidade do Insumo"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_TIPHOR","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1276,STR1276,STR1276,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Tipo Hora"
				STR1276 + STR1277,STR1276 + STR1277,STR1276 + STR1277,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Tipo Hora" + " (MV_NGUNIDT)"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNTA291REL("TUU_TIPHOR")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_CUSTO","N",10,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1278,STR1278,STR1278,; //Tit. Port.,Tit.Esp.,Tit.Ing.  			#  "Custo"
				STR1279,STR1279,STR1279,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Custo do Insumo"
				"@E 9,999,999.99",;//Picture
				'MNTA291VLD("TUU_CUSTO")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				" "," "," ",;//Box Port.,Box Esp.,Box Ing.
				"",'MNTA291WHE("TUU_CUSTO")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_DESTIN","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1280,STR1280,STR1280,; //Tit. Port.,Tit.Esp.,Tit.Ing.  		# "Destino"
				STR1281,STR1281,STR1281,;//Desc. Port.,Desc.Esp.,Desc.Ing. #  "Destino do Insumo"
				"@!",;//Picture
				'MNTA291VLD("TUU_DESTIN")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				STR1282,STR1282,STR1282,;//Box Port.,Box Esp.,Box Ing. # "1=Apoio;2=Substituição;3=Troca"
				"",'MNTA291WHE("TUU_DESTIN")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_DTINI","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1283,STR1283,STR1283,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Dt. Início"
				STR1284,STR1284,STR1284,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Data de Início"
				"99/99/9999",;//Picture
				'MNTA291VLD("TUU_DTINI")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_HRINI","C",5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1285,STR1285,STR1285,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# "Hr. Início"
				STR1286,STR1286,STR1286,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Hora de Início"
				"99:99",;//Picture
				'MNTA291VLD("TUU_HRINI")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_DTFIM","D",8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1287,STR1287,STR1287,; //Tit. Port.,Tit.Esp.,Tit.Ing. 	# "Dt. Término"
				STR1288,STR1288,STR1288,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Data de Término"
				"99/99/9999",;//Picture
				'MNTA291VLD("TUU_DTFIM")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNTA291WHE("TUU_DTFIM")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_HRFIM","C",5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1289,STR1289,STR1289,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# "Hr. Término"
				STR1290,STR1290,STR1290,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Hora de Término"
				"99:99",;//Picture
				'MNTA291VLD("TUU_HRFIM")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNTA291WHE("TUU_HRFIM")',"","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_LOCAL","C",nTamAlm,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0465,STR0465,STR0465,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# 	"Almoxarifado"
				STR1291,STR1291,STR1291,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Almoxarifado"
				"@!",;//Picture
				'MNTA291VLD("TUU_LOCAL")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"",'MNTA291WHE("TUU_LOCAL")',"","024","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_CALEND","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0721,STR0721,STR0721,; //Tit. Port.,Tit.Esp.,Tit.Ing.  # "Calendário"
				STR1292,STR1292,STR1292,;//Desc. Port.,Desc.Esp.,Desc.Ing.  # "Código do Calendário"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_NUMSEQ","C",nTamSeq,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1293,STR1293,STR1293,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# 	"Sequen. SD3"
				STR1294,STR1294,STR1294,;//Desc. Port.,Desc.Esp.,Desc.Ing.	# "Sequência Moviment. SD3"
				"",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_DOCNUM","C",nTamDoc,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1295,STR1295,STR1295,; //Tit. Port.,Tit.Esp.,Tit.Ing.  		# "Número SD1"
				STR1296,STR1296,STR1296,;//Desc. Port.,Desc.Esp.,Desc.Ing.	# "Número Documento SD1"
				"",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_DOCSER","C",nTamSer,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1297,STR1297,STR1297,; //Tit. Port.,Tit.Esp.,Tit.Ing.		# 	"Série SD1"
				STR1298,STR1298,STR1298,;//Desc. Port.,Desc.Esp.,Desc.Ing.	# "Série Documento SD1"
				"",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_NUMSA","C",nTamSA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1299,STR1299,STR1299,; //Tit. Port.,Tit.Esp.,Tit.Ing.		# "Número SA"
				STR1300,STR1300,STR1300,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Número da S.A."
				"",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_ITEMSA","C",nTamSAi,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1301,STR1301,STR1301,; //Tit. Port.,Tit.Esp.,Tit.Ing.			# "Item SA"
				STR1302,STR1302,STR1302,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Item da S.A."
				"",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_NUMSC","C",nTamSC,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1303,STR1303,STR1303,; //Tit. Port.,Tit.Esp.,Tit.Ing.		# "Número SC"
				STR1304,STR1304,STR1304,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Número da S.C."
				"",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUU",Nil,"TUU_ITEMSC","C",nTamSCi,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1305,STR1305,STR1305,; //Tit. Port.,Tit.Esp.,Tit.Ing.  	# "Item SC"
				STR1306,STR1306,STR1306,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Item da S.C."
				"",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
*/
// Limiares da Pesquisa de Satisfação
aAdd(aSX3,{	"TUW",Nil,"TUW_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUW",Nil,"TUW_CODIGO","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing. 		# "Código"
				STR1307,STR1307,STR1307,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Limiar"
				"@!",;//Picture
				'MNT307VAL("TUW_CODIGO")',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUW",Nil,"TUW_DESCRI","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1044,STR1044,STR1044,; //Tit. Port.,Tit.Esp.,Tit.Ing.  #  "Descrição"
				STR1308,STR1308,STR1308,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Descrição do Limiar"
				"@!",;//Picture
				" ",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

// Limiares do Questionário
aAdd(aSX3,{	"TUY",Nil,"TUY_FILIAL","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0123,STR0123,STR0123,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //#"Filial"#"Filial"
				STR1008,STR1008,STR1008,;//Desc. Port.,Desc.Esp.,Desc.Ing.	# "Filial do Sistema"
				"@!",;//Picture
				"",;//Valid
				X3_NAOUSADO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","N"," "," "," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","033","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUY",Nil,"TUY_TIPO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1161,STR1161,STR1161,; //Tit. Port.,Tit.Esp.,Tit.Ing.	# "Opção" 
				STR1161,STR1161,STR1161,;//Desc. Port.,Desc.Esp.,Desc.Ing.	# "Opção"
				"@!",;//Picture
				"Pertence('123456789A')",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"#MNT307BOX('TUO_TIPO')","#MNT307BOX('TUO_TIPO')","#MNT307BOX('TUO_TIPO')",;//Box Port.,Box Esp.,Box Ing.
				""," ","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

aAdd(aSX3,{	"TUY",Nil,"TUY_QUESTI","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1309,STR1309,STR1309,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Questionário"
				STR1309,STR1309,STR1309,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Questionário"
				"@!",;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUY",Nil,"TUY_LOJA","C",nTamLoj,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0067,STR0067,STR0067,; //Tit. Port.,Tit.Esp.,Tit.Ing.	# "Loja"
				STR0067,STR0067,STR0067,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Loja"
				"@!",;//Picture
				" ",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				" ",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUY",Nil,"TUY_LIMIAR","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1310,STR1310,STR1310,; //Tit. Port.,Tit.Esp.,Tit.Ing.		# "Limiar"
				STR1307,STR1307,STR1307,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Código do Limiar"
				"@!",;//Picture
				'MNT307VAL("TUY_LIMIAR")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"TUW",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUY",Nil,"TUY_DESLIM","C",40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1311,STR1311,STR1311,; //Tit. Port.,Tit.Esp.,Tit.Ing.		# "Des. Limiar"
				STR1308,STR1308,STR1308,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Descrição do Limiar"
				"",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				'MNT307REL("TUY_DESLIM")',;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","V","V","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","",'MNT307REL("TUY_DESLIM",.T.)',"","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUY",Nil,"TUY_LIMDE","N",4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1312,STR1312,STR1312,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "De Valor"
				STR1312,STR1312,STR1312,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "De Valor"
				"@E 9,999",;//Picture
				'MNT307VAL("TUY_LIMDE")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{	"TUY",Nil,"TUY_LIMATE","N",4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1313,STR1313,STR1313,; //Tit. Port.,Tit.Esp.,Tit.Ing. # "Até Valor"
				STR1313,STR1313,STR1313,;//Desc. Port.,Desc.Esp.,Desc.Ing. # "Até Valor"
				"@E 9,999",;//Picture
				'MNT307VAL("TUY_LIMATE")',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

***************************************************
// -- Alteracao do SX6
***************************************************
aSX6 := {}

aAdd(aSX6, {"MV_NGPESST","C",STR1314,STR1314,STR1314,;//"Indica a ordem de importância dos questionários "
				 			STR1315,STR1315,STR1315,;//"de satisfação da solicitação, para envio ao "
				 			STR1316,STR1316,STR1316,"1/2/3/4/5/6/7/8/9/A","1/2/3/4/5/6/7/8/9/A","1/2/3/4/5/6/7/8/9/A","S"})//"solicitante."

aAdd(aSX6, {"MV_NG1FAC","C",STR1317,STR1317,STR1317,;//"Indica se utiliza Facilities ou Solicitação"
							STR1318,STR1318,STR1318,;//" serviço. 1=Facilities;2=Solicitação "
					 		STR1319,STR1319,STR1319,"1","1","1","S"})//"de serviço"

***************************************************
// -- Alteracao do SX7
***************************************************
aSX7 := {}

aAdd(aSX7,{"TAF_CODFAM","001","ST6->T6_NOME","TAF_DESFAM","P","S","TAF", 1,'xFilial("ST6")+M->TAF_CODFAM',"",'S'})
aAdd(aSX7,{"TU2_CODFAM","001","ST6->T6_NOME","TU2_DESFAM","P","S","ST6", 1,'xFilial("ST6")+M->TU2_CODFAM',"",'S'})
aAdd(aSX7,{"TU2_TIPMOD","001","TQR->TQR_DESMOD","TU2_DESMOD","P","S","TQR", 1,'xFilial("TQR")+M->TU2_TIPMOD',"",'S'})

aAdd(aSX7,{"TU3_CODOCO","001","ST8->T8_NOME","TU3_DESOCO","P","S","ST8", 1,'xFilial("ST8")+M->TU3_CODOCO+cTipoOco','','S'})
aAdd(aSX7,{"TU3_CDSERV","001","TQ3->TQ3_NMSERV","TU3_NMSERV","P","S","TQ3", 1,'xFilial("TQ3")+M->TU3_CDSERV',"",'S'})

aAdd(aSX7,{"TUE_CODIGO","001",'MNT298REL("TUE_DESCRI")',"TUE_DESCRI","P","N","", 0,"","",'S'})

aAdd(aSX7,{"TUG_CODFAM","001","ST6->T6_NOME","TUG_DESFAM","P","S","ST6", 1,'xFilial("ST6")+M->TUG_CODFAM',"",'S'})
aAdd(aSX7,{"TUG_CDSERV","001","TQ3->TQ3_NMSERV","TUG_NMSERV","P","S","TQ3", 1,'xFilial("TQ3")+M->TUG_CDSERV',"",'S'})

aAdd(aSX7,{"TUH_CODATE","001",'MNT294REL("TUH_DESATE")',"TUH_DESATE","P","N","", 0,"","",'S'})
aAdd(aSX7,{"TUH_CCUSTO","001","CTT->CTT_DESC01","TUH_DESCC","P","S","CTT", 1,'xFilial("CTT")+M->TUH_CCUSTO',"",'S'})

//Follow-up
aAdd(aSX7,{"TUM_CODFOL" , "001" , "SX5->X5_DESCRI"             , "TUM_NOMFOL" , "P" , "S" ,"SX5" , 1 ,"xFilial('SX5')+'RQ'+M->TUM_CODFOL" , "" , "S" })
aAdd(aSX7,{"TUM_USUARI" , "001" , "RetFullName(M->TUM_USUARI)" , "TUM_NOMUSU" , "P" , "N" ,""    ,   ,""                                  , "" , "S" })
aAdd(aSX7,{"TUM_ATENDE" , "001" , "ST1->T1_NOME"               , "TUM_NOMATE" , "P" , "S" ,"ST1" , 1 ,"xFilial('ST1',TUM->TUM_FILATE)+M->TUM_ATENDE", "" , "S" })

// Insumos da SS
/*
aAdd(aSX7,{"TUU_TIPO","001",'MNTA291GAT("TUU_TIPO", "TUU_CODINS")',"TUU_CODINS","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","002",'MNTA291GAT("TUU_TIPO", "TUU_LOJINS")',"TUU_LOJINS","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","003",'MNTA291GAT("TUU_TIPO", "TUU_DESINS")',"TUU_DESINS","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","004",'MNTA291GAT("TUU_TIPO", "TUU_QTDREC")',"TUU_QTDREC","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","005",'MNTA291GAT("TUU_TIPO", "TUU_QUANTI")',"TUU_QUANTI","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","006",'MNTA291GAT("TUU_TIPO", "TUU_UNIDAD")',"TUU_UNIDAD","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","007",'MNTA291GAT("TUU_TIPO", "TUU_LOCAL")' ,"TUU_LOCAL" ,"P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","008",'MNTA291GAT("TUU_TIPO", "TUU_CUSTO")' ,"TUU_CUSTO" ,"P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","009",'MNTA291GAT("TUU_TIPO", "TUU_DESTIN")',"TUU_DESTIN","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","010",'MNTA291GAT("TUU_TIPO", "TUU_DTINI")' ,"TUU_DTINI" ,"P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","011",'MNTA291GAT("TUU_TIPO", "TUU_HRINI")' ,"TUU_HRINI" ,"P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","012",'MNTA291GAT("TUU_TIPO", "TUU_DTFIM")' ,"TUU_DTFIM" ,"P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_TIPO","013",'MNTA291GAT("TUU_TIPO", "TUU_HRFIM")' ,"TUU_HRFIM" ,"P","N","", 0,"","","S"})

aAdd(aSX7,{"TUU_CODINS","001",'MNTA291GAT("TUU_CODINS", "TUU_LOJINS")',"TUU_LOJINS","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_CODINS","002",'MNTA291GAT("TUU_CODINS", "TUU_DESINS")',"TUU_DESINS","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_CODINS","004",'MNTA291GAT("TUU_CODINS", "TUU_USACAL")',"TUU_USACAL","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_CODINS","005",'MNTA291GAT("TUU_CODINS", "TUU_CALEND")',"TUU_CALEND","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_CODINS","006",'MNTA291GAT("TUU_CODINS", "TUU_DESTIN")',"TUU_DESTIN","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_CODINS","007",'MNTA291GAT("TUU_CODINS", "TUU_LOCAL")' ,"TUU_LOCAL" ,"P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_CODINS","008",'MNTA291GAT("TUU_CODINS", "TUU_CUSTO")' ,"TUU_CUSTO" ,"P","N","", 0,"","","S"})

aAdd(aSX7,{"TUU_USACAL","001",'MNTA291GAT("TUU_USACAL", "TUU_CALEND")',"TUU_CALEND","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_USACAL","002",'MNTA291GAT("TUU_USACAL", "TUU_DTFIM")' ,"TUU_DTFIM" ,"P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_USACAL","003",'MNTA291GAT("TUU_USACAL", "TUU_HRFIM")' ,"TUU_HRFIM" ,"P","N","", 0,"","","S"})

aAdd(aSX7,{"TUU_QTDREC","001",'MNTA291GAT("TUU_QTDREC", "TUU_CUSTO")',"TUU_CUSTO","P","N","", 0,"","","S"})

aAdd(aSX7,{"TUU_QUANTI","001",'MNTA291GAT("TUU_QUANTI", "TUU_DTFIM")' ,"TUU_DTFIM","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_QUANTI","002",'MNTA291GAT("TUU_QUANTI", "TUU_HRFIM")' ,"TUU_HRFIM","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_QUANTI","003",'MNTA291GAT("TUU_QUANTI", "TUU_CUSTO")' ,"TUU_CUSTO","P","N","", 0,"","","S"})

aAdd(aSX7,{"TUU_DTINI","001",'MNTA291GAT("TUU_DTINI", "TUU_DTFIM")',"TUU_DTFIM","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_DTINI","002",'MNTA291GAT("TUU_DTINI", "TUU_HRFIM")',"TUU_HRFIM","P","N","", 0,"","","S"})

aAdd(aSX7,{"TUU_HRINI","001",'MNTA291GAT("TUU_HRINI", "TUU_DTFIM")',"TUU_DTFIM","P","N","", 0,"","","S"})
aAdd(aSX7,{"TUU_HRINI","002",'MNTA291GAT("TUU_HRINI", "TUU_HRFIM")',"TUU_HRFIM","P","N","", 0,"","","S"})

aAdd(aSX7,{"TUU_DTFIM","001",'MNTA291GAT("TUU_DTFIM", "TUU_QUANTI")',"TUU_QUANTI","P","N","", 0,"","","S"})

aAdd(aSX7,{"TUU_HRFIM","001",'MNTA291GAT("TUU_HRFIM", "TUU_QUANTI")',"TUU_QUANTI","P","N","", 0,"","","S"})
*/
// Limiares do Questionário
aAdd(aSX7,{"TUY_LIMIAR","001",'MNT307GAT("TUY_LIMIAR", "TUY_DESLIM")',"TUY_DESLIM","P","N","", 0,"","","S"})

***************************************************
// -- Alteracao do SX9
***************************************************
aSX9 := {}
aADD(aSX9, {"TQ3","","TQB","TQ3_CDSERV"	,"TQB_CDSERV" ,"S","1","N"," ","S","S"})

aADD(aSX9, {"TU2","","TU3","TU2_CODFAM+TU2_TIPMOD"	,"TU3_CODFAM+TU3_TIPMOD" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"ST8","","TU3","T8_CODOCOR"				,"TU3_CODOCO"	 ,"S","1","N","#TU3_TIPO='1'","S","S"})
aADD(aSX9, {"TQ3","","TU3","TQ3_CDSERV"				,"TU3_CDSERV"	 ,"S","1","N","#TU3_TIPO='3'","S","S"})

//Follow-up
aADD(aSX9, {"ST1","","TUM","T1_CODFUNC"	,"TUM_ATENDE" ,"S","1","N"," ","S","S"})

//Questionario
aADD(aSX9, {"TUN","","TUP","TUN_CODIGO"	         ,"TUP_CODGRU"          ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TUO","","TUP","TUO_TIPO+TUO_CODIGO","TUP_TIPO+TUP_QUESTI" ,"S","1","N"," ","S","S"})

aADD(aSX9, {"TUP","","TUQ","TUP_TIPO+TUP_CODIGO","TUQ_TIPO+TUQ_QUESTI" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TQB","","TUQ","TQB_SEQQUE","TUQ_SEQUEN" ,"S","1","N"," ","S","S"})

// Insumos da SS
//aADD(aSX9, {"TUU","","TQB","TUU_FILIAL+TUU_SOLICI","TQB_FILIAL+TQB_SOLICI","S","1","N"," ","S","S"})

//---------------
//aADD(aSX9, {"TQB","","SCP","TQB_SOLICI"	,"CP_MNTSS" ,"S","1","N"," ","S","S"})
//aADD(aSX9, {"TQB","","SD1","TQB_SOLICI"	,"D1_MNTSS" ,"S","1","N"," ","S","S"})
//aADD(aSX9, {"TQB","","SD3","TQB_SOLICI"	,"D3_MNTSS" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"USR","","ST1","USR_CODIGO"	,"T1_CODUSU" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"ST6","","TAF","T6_CODFAMI"	,"TAF_CODFAM" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"ST6","","TU2","T6_CODFAMI"	,"TU2_CODFAM" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TQR","","TU2","TQR_TIPMOD"	,"TU2_TIPMOD" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"ST6","","TU3","T6_CODFAMI"	,"TU3_CODFAM" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TQR","","TU3","TQR_TIPMOD"	,"TU3_TIPMOD" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"XM0","","TUD","M0_CODFIL"	,"TUD_FILATE" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TP4","","TUD","TP4_CODIGO"	,"TUD_CODATE" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"CTT","","TUE","CTT_CUSTO"	,"TUE_CODIGO" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"USR","","TUF","USR_CODIGO"	,"TUF_CODUSR" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"ST6","","TUG","T6_CODFAMI"	,"TUG_CODFAM" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TQ3","","TUG","TQ3_CDSERV"	,"TUG_CDSERV" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"XM0","","TUH","M0_CODFIL"	,"TUH_FILATE" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TP4","","TUH","TP4_CODIGO"	,"TUH_CODATE" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"CTT","","TUH","CTT_CUSTO"	,"TUH_CCUSTO" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SX5","","TUM","X5_TABELA+X5_CHAVE","'RQ'+TUM_CODFOL" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"XM0","","TUM","M0_CODFIL"	,"TUM_FILATE" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"ST6","","TUO","T6_CODFAMI"	,"TUO_CODIGO" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TUN","","TUQ","TUN_CODIGO"	,"TUQ_CODGRU" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"XM0","","TUR","M0_CODFIL"	,"TUR_FILATE" ,"S","1","N"," ","S","S"})
//aADD(aSX9, {"ST1","","TUU","T1_CODFUNC"	,"TUU_CODINS" ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TUW","","TUY","TUW_CODIGO"	,"TUY_LIMIAR" ,"S","1","N"," ","S","S"})
//---------------

***************************************************
// -- Alteracao do SXB
***************************************************
aSXB := {}
//Consulta ST8299
aADD(aSXB,{"ST8299","1","01","DB",STR1320,STR1320,STR1320,"ST8"			}) //"Ocorrências"
aADD(aSXB,{"ST8299","2","01","01",STR0688,STR0688,STR0688,"   "			}) //"Ocorrência"
aADD(aSXB,{"ST8299","2","02","02",STR0201,STR0201,STR0201,"   " 			}) //"Nome"
aADD(aSXB,{"ST8299","3","01","01",STR0337,STR0337,STR0337,"01"}) //"Cadastra Novo"
aADD(aSXB,{"ST8299","4","01","01",STR0688,STR0688,STR0688,"T8_CODOCOR"	}) //"Ocorrência"
aADD(aSXB,{"ST8299","4","01","02",STR0201,STR0201,STR0201,"T8_NOME"		}) //"Nome"
aADD(aSXB,{"ST8299","4","02","01",STR0201,STR0201,STR0201,"T8_NOME"		}) //"Nome"
aADD(aSXB,{"ST8299","4","02","02",STR0688,STR0688,STR0688,"T8_CODOCOR"	}) //"Ocorrência"
aADD(aSXB,{"ST8299","5","01","  "," "		," "		," "	,"ST8->T8_CODOCOR"})
aADD(aSXB,{"ST8299","6","01","  "," "		," "		," "	,"Type('cTipoOco')=='U' .or. ST8->T8_TIPO==cTipoOco"})

aADD(aSXB,{"ST6   ","6","01","  "," "		," "		," "		,"ST6->T6_TIPOFAM == '1'"})

aADD(aSXB,{"ST6LOC","1","01","DB",STR1321,STR1321,STR1321,"ST6"			}) //"Famílias"
aADD(aSXB,{"ST6LOC","2","01","01",STR0116,STR0116,STR0116,"   "			}) //"Código"
aADD(aSXB,{"ST6LOC","2","02","02",STR0201,STR0201,STR0201,"   " 			}) //"Nome"
aADD(aSXB,{"ST6LOC","3","01","01",STR0337,STR0337,STR0337,"01"}) //"Cadastra Novo" 
aADD(aSXB,{"ST6LOC","4","01","01",STR0116,STR0116,STR0116,"T6_CODFAMI"	}) //"Código"
aADD(aSXB,{"ST6LOC","4","01","02",STR0201,STR0201,STR0201,"T6_NOME"		}) //"Nome"
aADD(aSXB,{"ST6LOC","4","02","01",STR0201,STR0201,STR0201,"T6_NOME"		}) //"Nome"
aADD(aSXB,{"ST6LOC","4","02","02",STR0116,STR0116,STR0116,"T6_CODFAMI"	}) //"Código"
aADD(aSXB,{"ST6LOC","5","01","  "," "		," "		," "		,"ST6->T6_CODFAMI"})
aADD(aSXB,{"ST6LOC","6","01","  "," "		," "		," "		,"ST6->T6_TIPOFAM == '2'"})

//Questinário
aADD(aSXB,{"TUN","1","01","DB",STR1322,STR1322,STR1322,"TUN"			}) //"Grupos"
aADD(aSXB,{"TUN","2","01","01",STR0116,STR0116,STR0116,"   "			}) //"Código"
aADD(aSXB,{"TUN","2","02","02",STR0201,STR0201,STR0201,"   " 			}) //"Nome"
aADD(aSXB,{"TUN","3","01","01",STR0337,STR0337,STR0337,"01"}) //"Cadastra Novo"
aADD(aSXB,{"TUN","4","01","01",STR0116,STR0116,STR0116,"TUN_CODIGO"	}) //"Código"
aADD(aSXB,{"TUN","4","01","02",STR0201,STR0201,STR0201,"TUN_DESCRI"	}) //"Nome"
aADD(aSXB,{"TUN","4","02","01",STR0201,STR0201,STR0201,"TUN_DESCRI"	}) //"Nome"
aADD(aSXB,{"TUN","4","02","02",STR0116,STR0116,STR0116,"TUN_CODIGO"	}) //"Código"
aADD(aSXB,{"TUN","5","01","  "," "		," "		," "		,"TUN->TUN_CODIGO"})

// Solicitações de Serviço Distribuídas e que possuem OP Gerada
aADD(aSXB,{"TQBOP","1","01","DB",STR1323,STR1323,STR1323,"TQB"}) //"Solicitações"
aADD(aSXB,{"TQBOP","2","01","01",STR0116,STR0116,STR0116,"   "}) //"Código"
aADD(aSXB,{"TQBOP","4","02","01",STR0116,STR0116,STR0116,"TQB_SOLICI"}) //"Código"
aADD(aSXB,{"TQBOP","4","02","02",STR1324,STR1324,STR1324,"TQB_CODBEM"}) //"Bem/Localização"
aADD(aSXB,{"TQBOP","5","01"," "," "," "," ","TQB->TQB_SOLICI"})
aADD(aSXB,{"TQBOP","6","01"," "," "," "," ","NGIFDBSEEK('SC2', TQB->TQB_SOLICI, 1) .And. TQB->TQB_SOLUCA == 'D'"})

// Limiares da Pesquisa de Satisfação
aADD(aSXB,{"TUW","1","01","DB",STR1325,STR1325,STR1325,"TUW"}) //"Limiares"
aADD(aSXB,{"TUW","2","01","01",STR1310,STR1310,STR1310," "}) //"Limiar"
aADD(aSXB,{"TUW","2","02","02",STR1044,STR1044,STR1044," "}) // "Descrição"
aADD(aSXB,{"TUW","3","01","01",STR0337,STR0337,STR0337,"01"}) //"Cadastra Novo"
aADD(aSXB,{"TUW","4","01","01",STR1310,STR1310,STR1310,"TUW_CODIGO"}) //"Limiar"
aADD(aSXB,{"TUW","4","01","02",STR1044,STR1044,STR1044,"TUW_DESCRI"}) // "Descrição"
aADD(aSXB,{"TUW","4","02","01",STR1044,STR1044,STR1044,"TUW_DESCRI"}) // "Descrição"
aADD(aSXB,{"TUW","4","02","02",STR1310,STR1310,STR1310,"TUW_CODIGO"}) //"Limiar"
aADD(aSXB,{"TUW","5","01"," "," "," "," ","TUW->TUW_CODIGO"})

***************************************************
// -- Inclusao de Helps
***************************************************
aHelp := {}
//aAdd(aHelp,{"CP_MNTSS"	,STR1335}) //"Informe a Solicitação."
//aAdd(aHelp,{"D1_MNTSS"	,STR1335}) //"Informe a Solicitação."
//aAdd(aHelp,{"D3_MNTSS"	,STR1335}) //"Informe a Solicitação."
aAdd(aHelp,{"T1_CODUSU"	,STR1336}) //"Informe o Código do Usuário."
aAdd(aHelp,{"T1_NOMUSU"	,STR1337}) //"Informe o Nome Usuário."
aAdd(aHelp,{"T1_TIPATE"	,STR1338}) //"Informe o Tipo de Atendimento."
aAdd(aHelp,{"T6_TIPOFAM",STR1339}) //"Informe o Tipo da Família."
//aAdd(aHelp,{"TK_SOLICI"	,STR1340}) //"Informe a Solicitação de Serviço."
aAdd(aHelp,{"TAF_CODFAM",STR1341}) //"Informe a Família Local."
aAdd(aHelp,{"TAF_DESFAM",STR1342}) //"Informe a Descrição da Familia."
aAdd(aHelp,{"TQB_MEMODG",STR1343}) //"Informe Quais Sintomas."
aAdd(aHelp,{"TQB_TPSERV",STR1344}) //"Informe o Tipo de Solicitação."
aAdd(aHelp,{"TQB_CRITIC",STR1345}) //"Informe a Criticidade."
aAdd(aHelp,{"TQB_SEQQUE",STR1346}) //"Informe a Sequência do Questionário."
aAdd(aHelp,{"TQB_SATISF",STR1347}) //"Informe a Pesquisa Respondida."
aAdd(aHelp,{"TQB_DTCANC",STR1348}) //"Informe a Data de Cancelamento."
aAdd(aHelp,{"TQB_HRCANC",STR1349}) //"Informe a Hora de Cancelamento."
aAdd(aHelp,{"TQB_CDCANC",STR1350}) //"Informe o Motivo do Cancelamento."
aAdd(aHelp,{"TQB_MECANC",STR1350}) //"Informe o Motivo do Cancelamento."
aAdd(aHelp,{"TUA_INFSER",STR1351}) //"Informe o Serviço."
aAdd(aHelp,{"TUA_INCTER",STR1352}) //"Informe se Inclui Para Outro Usuário."
aAdd(aHelp,{"TUA_INFTPS",STR1353}) //"Informar o Tipo de Serviço?"
aAdd(aHelp,{"TUA_VISBEM",STR1354}) //"Informe se Visualiza Todos os Bens."
aAdd(aHelp,{"TUA_DISTSS",STR1355}) //"Informe se Distribruir a SS."
aAdd(aHelp,{"TUA_TRANSS",STR1356}) //"Informe se Transferir a SS."
aAdd(aHelp,{"TUA_CANCSS",STR1357}) //"Informe se Cancela a SS."
aAdd(aHelp,{"TUA_FECHSS",STR1358}) //"Informe se Fecha a SS."
aAdd(aHelp,{"TU2_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TU2_CODFAM",STR1360}) //"Informe o código de identificação da família de bens."
aAdd(aHelp,{"TU2_DESFAM",STR1361}) //"Descrição da família de bens."
aAdd(aHelp,{"TU2_TIPMOD",STR1362}) //"Informe o código do tipo de modelo do bem."
aAdd(aHelp,{"TU2_DESMOD",STR1363}) //"Descrição do tipo de modelo do bem."
aAdd(aHelp,{"TU3_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TU3_CODFAM",STR1360}) //"Informe o código de identificação da família de bens."
aAdd(aHelp,{"TU3_TIPMOD",STR1362}) //"Informe o código do tipo de modelo do bem."
aAdd(aHelp,{"TU3_CODNIV",STR1364}) //"Informe o Código do Item."
aAdd(aHelp,{"TU3_NIVSUP",STR1365}) //"Informe o Item Superior."
aAdd(aHelp,{"TU3_ORDEM"	,STR1366}) //"Informe a Ordem."
aAdd(aHelp,{"TU3_TIPO"	,STR1367}) //"Informe o Tipo Item. 1=Problema,2=Pergunta e 3=Tipo Serviço."
aAdd(aHelp,{"TU3_CODOCO",STR1368}) //"Informe a Ocorrência."
aAdd(aHelp,{"TU3_DESOCO",STR1369}) //"Informe a Descrição da Ocorrência."
aAdd(aHelp,{"TU3_CDSERV",STR1370}) //"Informe o Código do Tipo de Serviço."
aAdd(aHelp,{"TU3_NMSERV",STR1371}) //"Informe o Nome do Tipo Serviço."
aAdd(aHelp,{"TU3_PERGUN",STR1372}) //"Informe a Pergunta."
aAdd(aHelp,{"TU3_COMBO"	,STR1373}) //"Informe as Opções."
aAdd(aHelp,{"TU3_TPLIST",STR1374}) //"Informe o Tipo de Resposta."
aAdd(aHelp,{"TU3_PERGOP",STR1375}) //"Informe a Opção de Pergunta."
aAdd(aHelp,{"TU7_FILIAL",STR1376}) //"Informe a Filial."
aAdd(aHelp,{"TU7_OPCAO"	,STR1377}) //"Informe a Opção."
aAdd(aHelp,{"TU7_CODIGO",STR1378}) //"Informe o Código."
aAdd(aHelp,{"TU7_DESCRI",STR1379}) //"Informe a Descrição."
aAdd(aHelp,{"TU7_CRITIC",STR1345}) //"Informe a Criticidade."
aAdd(aHelp,{"TU9_FILIAL",STR1376}) //"Informe a Filial."
aAdd(aHelp,{"TU9_CODIGO",STR1378}) //"Informe o Código"
aAdd(aHelp,{"TU9_PERCIN",STR1380}) //"Informe um valor de 1 até 100 para a porcentagem inicial."
aAdd(aHelp,{"TU9_PERCFI",STR1381}) //"Informe um valor de 1 até 100 para a porcentagem final."
aAdd(aHelp,{"TU9_DESCRI",STR1379}) //"Informe a Descrição"
aAdd(aHelp,{"TU9_OBSERV",STR1382}) //"Informe a Observação."
aAdd(aHelp,{"TU9_MEMO"	,STR1382}) //"Informe a Observação."
aAdd(aHelp,{"TU9_CORLEG",STR1383}) //"Informe a cor que será apresentada na legenda de criticidade."
aAdd(aHelp,{"TU9_DESLEG",STR1384}) //"Informe a Descrição da Legenda."
aAdd(aHelp,{"TU9_TMPMAX",STR1385}) //"Informe o Tempo Máximo."
aAdd(aHelp,{"TU9_PRIORI",STR1386}) //"Informe a Prioridade."
aAdd(aHelp,{"TUC_FILIAL",STR1376}) //"Informe a Filial."
aAdd(aHelp,{"TUC_OPCAO"	,STR1377}) //"Informe a Opção."
aAdd(aHelp,{"TUC_CODIGO",STR1378}) //"Informe o Código."
aAdd(aHelp,{"TUC_PERINI",STR1387}) //"Informe o Período Inicio."
aAdd(aHelp,{"TUC_PERFIM",STR1388}) //"Informe o Período Fim."
aAdd(aHelp,{"TUC_CRITIC",STR1345}) //"Informe a Criticidade."
aAdd(aHelp,{"TUD_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUD_CODIGO",STR1378}) //"Informe o Código."
aAdd(aHelp,{"TUD_TIPATE",STR1338}) //"Informe o Tipo de Atendimento."
aAdd(aHelp,{"TUD_FILATE",STR1389}) //"Informe a Filial de Atendimento."
aAdd(aHelp,{"TUD_CODATE",STR1390}) //"Informe o Atendente."
aAdd(aHelp,{"TUD_DESATE",STR1391}) //"Informe o Nome do Atendente." 
aAdd(aHelp,{"TUD_DESCRI",STR1379}) //"Informe a Descrição."
aAdd(aHelp,{"TUD_LOGICA",STR1392}) //"Informe a Lógica de Validação. Onde 'Ou' indica se existe outra regra com pelo menos um parametro igual no critério de distribuição. Já 'E' somente irá indicar duplicidade se todos os parâmetros estiverem iguais. "
aAdd(aHelp,{"TUE_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUE_CODREG",STR1393}) //"Informe o Código da Regra."
aAdd(aHelp,{"TUE_TIPO"	,STR1394}) //"Informe o Tipo de Parâmetro."
aAdd(aHelp,{"TUE_CODIGO",STR1378}) //"Informe o Código."
aAdd(aHelp,{"TUE_DESCRI",STR1379}) //"Informe a Descrição."
aAdd(aHelp,{"TUE_PERINI",STR1387}) //"Informe o Período Inicio."
aAdd(aHelp,{"TUE_PERFIM",STR1388}) //"Informe o Período Fim."
aAdd(aHelp,{"TUF_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUF_CODUSR",STR1395}) //"Informe o Usuário."
aAdd(aHelp,{"TUF_LOGUSR",STR1396}) //"Informe o Login."
aAdd(aHelp,{"TUF_NOMUSR",STR1397}) //"Informe o Nome."
aAdd(aHelp,{"TUF_DEPUSR",STR1398}) //"Informe o Departamento."
aAdd(aHelp,{"TUF_CARUSR",STR1399}) //"Informe o Cargo."
aAdd(aHelp,{"TUF_EMAUSR",STR1400}) //"Informe o E-mail."
aAdd(aHelp,{"TUF_RAMUSR",STR1401}) //"Informe o Ramal."
aAdd(aHelp,{"TUF_TE1USR",STR1402}) //"Informe o Contato 1."
aAdd(aHelp,{"TUF_TE2USR",STR1403}) //"Informe o Contato 2."
aAdd(aHelp,{"TUG_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUG_CODFAM",STR1360}) //"Informe o código de identificação da família de bens."
aAdd(aHelp,{"TUG_DESFAM",STR1361}) //"Descrição da família de bens."
aAdd(aHelp,{"TUG_CDSERV",STR1404}) //"Informe o Código do Tipo Serviço."
aAdd(aHelp,{"TUG_NMSERV",STR1371}) //"Informe o Nome do Tipo Serviço."
aAdd(aHelp,{"TUG_QTDREI",STR1405}) //"Informe o Tempo de Reincidência."
aAdd(aHelp,{"TUG_UNIREI",STR1406}) //"Informe a Unidade de Reincidência."
aAdd(aHelp,{"TUG_TMPMAX",STR1407}) //"Informe o Tempo Máximo de Atendimento."
aAdd(aHelp,{"TUH_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUH_CODFAM",STR1360}) //"Informe o código de identificação da família de bens."
aAdd(aHelp,{"TUH_CDSERV",STR1404}) //"Informe o Código do Tipo Serviço."
aAdd(aHelp,{"TUH_CODFAM",STR1360}) //"Informe o código de identificação da família de bens."
aAdd(aHelp,{"TUH_TIPATE",STR1338}) //"Informe o Tipo de Atendimento."
aAdd(aHelp,{"TUH_FILATE",STR1389}) //"Informe a Filial de Atendimento."
aAdd(aHelp,{"TUH_CODATE",STR1390}) //"Informe o Atendente."
aAdd(aHelp,{"TUH_LOJATE",STR1408}) //"Informe a Loja Atendente."
aAdd(aHelp,{"TUH_DESATE",STR1409}) //"Informe o Nome Atendente."
aAdd(aHelp,{"TUH_CCUSTO",STR1410}) //"Informe o Centro de Custo."
aAdd(aHelp,{"TUH_DESCC"	,STR1379}) //"Informe a Descrição."
aAdd(aHelp,{"TUM_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUM_SOLICI",STR1411}) //"Informe o Número da Solicitação."
aAdd(aHelp,{"TUM_CODFOL",STR1412}) //"Informe o Número do Follow-up."
aAdd(aHelp,{"TUM_NOMFOL",STR1379}) //"Informe a Descrição."
aAdd(aHelp,{"TUM_USUARI",STR1413}) //"Informe o Usuário da Ação."
aAdd(aHelp,{"TUM_NOMUSU",STR1414}) //"Informe o Nome do Usuário."
aAdd(aHelp,{"TUM_DTINIC",STR1415}) //"Informe a Data de Início do Follw-up."
aAdd(aHelp,{"TUM_HRINIC",STR1416}) //"Informe a Hora de Início do Follw-up."
aAdd(aHelp,{"TUM_DTFIM"	,STR1417}) //"Informe a Data de Termino do Follw-up."
aAdd(aHelp,{"TUM_HRFIM"	,STR1418}) //"Informe a Hora de Termino do Follw-up."
aAdd(aHelp,{"TUM_HRTOTA",STR1419}) //"Informe a Hora Total de Atendimento."
aAdd(aHelp,{"TUM_FILATE",STR1389}) //"Informe a Filial de Atendimento."
aAdd(aHelp,{"TUM_ATENDE",STR1420}) //"Informe o Atendente da Ação."
aAdd(aHelp,{"TUM_NOMATE",STR1421}) //"Informe o Nome do Atendente."
aAdd(aHelp,{"TUM_OBSERV",STR1422}) //"Informe a Observação do Follow-Up."
aAdd(aHelp,{"TUM_MEMO1"	,STR1422}) //"Informe a Observação do Follow-Up."
aAdd(aHelp,{"TUN_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUN_CODIGO",STR1423}) //"Informe o Código do Grupo."
aAdd(aHelp,{"TUN_DESCRI",STR1424}) //"Informe a Descrição do Grupo."
aAdd(aHelp,{"TUO_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUO_TIPO"	,STR1488}) //"Informe o tipo a ser considerado na pesquisa de satisfação."
aAdd(aHelp,{"TUO_CODIGO",STR1378}) //"Informe o Código."
aAdd(aHelp,{"TUO_LOJA"	,STR1425}) //"Informe a Loja."
aAdd(aHelp,{"TUO_DESCRI",STR1379}) //"Informe a Descrição."
aAdd(aHelp,{"TUO_DESABI",STR1426}) //"Informe se o Questionário desabilita."
aAdd(aHelp,{"TUP_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUP_TIPO"	,STR1377}) //"Informe o Opção."
aAdd(aHelp,{"TUP_QUESTI",STR1427}) //"Informe o Código do Questinário."
aAdd(aHelp,{"TUP_LOJA"	,STR1425}) //"Informe a Loja."
aAdd(aHelp,{"TUP_NOMQUE",STR1428}) //"Informe a Descrição do Questinário."
aAdd(aHelp,{"TUP_QUESTA",STR1429}) //"Informe o Código da Questão."
aAdd(aHelp,{"TUP_PERGUN",STR1430}) //"Informe a Pergunta da Questão."
aAdd(aHelp,{"TUP_CODGRU",STR1431}) //"Informe o Grupo de Pergunta."
aAdd(aHelp,{"TUP_NOMGRU",STR1432}) //"Informe o Nome do Grupo de Pergunta."
aAdd(aHelp,{"TUP_ORDEM"	,STR1366}) //"Informe a Ordem."
aAdd(aHelp,{"TUP_TPLIST",STR1433}) //"Informe o Tipo de Resposta." 
aAdd(aHelp,{"TUP_ONMEMO",STR1434}) //"Informe o Campo de Observação."
aAdd(aHelp,{"TUP_PERGUT",STR1435}) //"Informe as Respostas da Pergunta."
aAdd(aHelp,{"TUP_2PERGU",STR1440}) //"Informe a Continuação das Respostas da Pergunta."
aAdd(aHelp,{"TUP_VALORE",STR1441}) //"Informe os Valores das Respostas."
aAdd(aHelp,{"TUQ_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUQ_SEQUEN",STR1345}) //"Informe a Sequência do Questionário."
aAdd(aHelp,{"TUQ_TIPO"	,STR1377}) //"Informe a Opção."
aAdd(aHelp,{"TUQ_QUESTI",STR1427}) //"Informe o Código do Questinário."
aAdd(aHelp,{"TUQ_LOJA"	,STR1425}) //"Informe a Loja."
aAdd(aHelp,{"TUQ_QUESTA",STR1429}) //"Informe o Código da Questão."
aAdd(aHelp,{"TUQ_PERGUN",STR1430}) //"Informe a Pergunta da Questão."
aAdd(aHelp,{"TUQ_RESPOS",STR1436}) //"Informe a Resposta da Pergunta."
aAdd(aHelp,{"TUQ_VALOR"	,STR1437}) //"Informe o Valor da Resposta." 
aAdd(aHelp,{"TUQ_CODCOM",STR1438}) //"Informe o Código do Complemento."
aAdd(aHelp,{"TUQ_COMPLE",STR1439}) //"Informe o Complemento da Resposta."
aAdd(aHelp,{"TUQ_PERGUN",STR1430}) //"Informe a Pergunta da Questão." 
aAdd(aHelp,{"TUQ_ORDEM"	,STR1366}) //"Informe a Ordem."
aAdd(aHelp,{"TUQ_CODGRU",STR1431}) //"Informe o Grupo de Pergunta."
aAdd(aHelp,{"TUQ_TPLIST",STR1433}) //"Informe o Tipo da Resposta."
aAdd(aHelp,{"TUQ_ONMEMO",STR1434}) //"Informe o Campo de Observação."
aAdd(aHelp,{"TUQ_PERGUT",STR1435}) //"Informe a Respostas da Pergunta."
aAdd(aHelp,{"TUQ_2PERGU",STR1440}) //"Informe o Conteúdo das Respostas da Pergunta."
aAdd(aHelp,{"TUR_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUR_SOLICI",STR1411}) //"Informe o Número da Solicitação."
aAdd(aHelp,{"TUR_TIPO"	,STR1442}) //"Informe o Tipo do Executante."
aAdd(aHelp,{"TUR_FILATE",STR1443}) //"Informe a Filial Atendente."
aAdd(aHelp,{"TUR_CODATE",STR1444}) //"Informe o Código do Atendente."
aAdd(aHelp,{"TUR_LOJATE",STR1445}) //"Informe a Loja do Atendente."
aAdd(aHelp,{"TUR_DESATE",STR1446}) //"Informe o Nome do Atendente."
aAdd(aHelp,{"TUR_DTRECE",STR1447}) //"Informe a Data de Recebimento."
aAdd(aHelp,{"TUR_HRRECE",STR1448}) //"Informe a Hora de Recebimento." 
aAdd(aHelp,{"TUR_DTFINA",STR1449}) //"Informe a Data Fim do Atendendimento."
aAdd(aHelp,{"TUR_HRFINA",STR1450}) //"Informe a Hora Fim do Atendimento."
aAdd(aHelp,{"TUR_HRREAL",STR1451}) //"Informe as Horas Realizadas."
/*
aAdd(aHelp,{"TUU_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUU_SOLICI",STR1411}) //"Informe o Número da Solicitação."
aAdd(aHelp,{"TUU_ITEM"	,STR1452}) //"Informe o Número do Item."
aAdd(aHelp,{"TUU_SITUAC",STR1453}) //"Informe a Situação do Insumo."
aAdd(aHelp,{"TUU_TIPO"	,STR1454}) //"Informe o Tipo do Insumo."
aAdd(aHelp,{"TUU_CODINS",STR1455}) //"Informe o Código do Insumo."
aAdd(aHelp,{"TUU_LOJINS",STR1456}) //"Informe a Loja do Insumo."
aAdd(aHelp,{"TUU_DESINS",STR1457}) //"Informe a Descrição do Insumo."
aAdd(aHelp,{"TUU_USACAL",STR1458}) //"Informe se Usa Calendário."
aAdd(aHelp,{"TUU_QTDREC",STR1458}) //"Informe a Quantiade de Recursos."
aAdd(aHelp,{"TUU_QUANTI",STR1459}) //"Informe a Quantiade do Insumo."
aAdd(aHelp,{"TUU_UNIDAD",STR1460}) //"Informe a Unidade do Insumo."
aAdd(aHelp,{"TUU_TIPHOR",STR1461 + STR1277}) //"Informe o Tipo Hora"+" (MV_NGUNIDT)."
aAdd(aHelp,{"TUU_CUSTO"	,STR1462}) //"Informe o Custo do Insumo."
aAdd(aHelp,{"TUU_DESTIN",STR1463}) //"Informe o Destino do Insumo."
aAdd(aHelp,{"TUU_DTINI"	,STR1464}) //"Informe a Data de Início."
aAdd(aHelp,{"TUU_HRINI"	,STR1465}) //"Informe a Hora de Início."
aAdd(aHelp,{"TUU_DTFIM"	,STR1466}) //"Informe a Data de Término."
aAdd(aHelp,{"TUU_HRFIM"	,STR1467}) //"Informe a Hora de Término."
aAdd(aHelp,{"TUU_LOCAL"	,STR1468}) //"Informe o Código do Almoxarifado."
aAdd(aHelp,{"TUU_CALEND",STR1469}) //"Informe o Código do Calendário."
aAdd(aHelp,{"TUU_NUMSEQ",STR1470}) //"Informe a Sequência Moviment. SD3."
aAdd(aHelp,{"TUU_DOCNUM",STR1471}) //"Informe o Número do Documento SD1"
aAdd(aHelp,{"TUU_DOCSER",STR1472}) //"Informe a Série do Documento SD1."
aAdd(aHelp,{"TUU_NUMSA"	,STR1473}) //"Informe o Número da S.A."
aAdd(aHelp,{"TUU_ITEMSA",STR1474}) //"Informe o Item da S.A."
aAdd(aHelp,{"TUU_NUMSC"	,STR1475}) //"Informe o Número da S.C."
aAdd(aHelp,{"TUU_ITEMSC",STR1476}) //"Informe o Item da S.C."
*/
aAdd(aHelp,{"TUW_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUW_CODIGO",STR1477}) //"Informe o Código do Limiar."
aAdd(aHelp,{"TUW_DESCRI",STR1478}) //"Informe a Descrição do Limiar."
aAdd(aHelp,{"TUY_FILIAL",STR1359}) //"Informe a Filial do Sistema."
aAdd(aHelp,{"TUY_TIPO"	,STR1377}) //"Informe a Opção."
aAdd(aHelp,{"TUY_QUESTI",STR1479}) //"Informe o Questionário."
aAdd(aHelp,{"TUY_LOJA"	,STR1425}) //"Informe a Loja."
aAdd(aHelp,{"TUY_LIMIAR",STR1477}) //"Informe o Código do Limiar."
aAdd(aHelp,{"TUY_DESLIM",STR1478}) //"Informe a Descrição do Limiar."
aAdd(aHelp,{"TUY_LIMDE"	,STR1480}) //"Informe De Valor."
aAdd(aHelp,{"TUY_LIMATE",STR1481}) //"Informe Até Valor."

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fMNTFAFIM ºAutor  ³Roger Rodrigues     º Data ³  20/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Finaliza mudanças a serem efetuadas na base de dados        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDMNTFA                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNTFAFIM()
Local nX, aSX5
Local nPosCri := TQB->(FieldPos("TQB_CRITIC")), nPosTp := TQB->(FieldPos("TQB_TPSERV")), nPos
Local aUsers := AllUsers()//Retorna todos usuarios
Local cSMCOD := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)
Local cSMFIL := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)
Local cCodUsu
Local cTQBTempo := "", nTamTempo := TAMSX3("TQB_TEMPO")[1]
Local lST1CodUsu := ( ST1->(FieldPos("T1_CODUSU")) > 0 .And. AllTrim(GetNewPar("MV_NGMNTRH"," ")) $ "SX" )

//Preenche as Familias
dbSelectArea("ST6")
dbSetOrder(1)
dbGoTop()
If ST6->(FieldPos("T6_TIPOFAM")) > 0
	While !eof()
		If Empty(ST6->T6_TIPOFAM)
			RecLock("ST6",.F.)
			ST6->T6_TIPOFAM := "1"
			MsUnlock("ST6")
		Endif
		dbSelectArea("ST6")
		dbSkip()
	End
Endif

dbSelectArea("TQB")
dbSetOrder(1)
dbGoTop()
While !Eof()
	cTQBTempo := AllTrim(TQB->TQB_TEMPO)
	If !Empty(cTQBTempo) .And. Len(cTQBTempo) < nTamTempo .And. AT(":",cTQBTempo) > 0
		cTQBTempo := NTOH( HTON(cTQBTempo) ) // Tem a certeza de converter apenas para HH:MM, pois os segundos são acrescidos abaixo
		cTQBTempo := PADL(cTQBTempo+":00",nTamTempo,"0")
		RecLock("TQB",.F.)
		TQB->TQB_TEMPO := cTQBTempo
		MsUnlock("TQB")
	EndIf
	If nPosCri > 0 .and. Empty(TQB->TQB_CRITIC)
		RecLock("TQB",.F.)
		TQB->TQB_CRITIC := 1
		MsUnlock("TQB")
	Endif
	If nPosTp > 0 .and. Empty(TQB->TQB_TPSERV)
		RecLock("TQB",.F.)
		TQB->TQB_TPSERV := "1"
		MsUnlock("TQB")
	Endif
	dbSelectArea("TQB")
	dbSkip()
End

//Preenche usuarios
dbSelectArea("ST1")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If lST1CodUsu
		If Empty(ST1->T1_CODUSU) .and. (nPos := aScan(aUsers, {|x| x[1][22] == cSMCOD+cSMFIL+ST1->T1_CODFUNC } )) > 0
			cCodUsu := aUsers[nPos][1][1]
			RecLock("ST1",.F.)
			ST1->T1_CODUSU := cCodUsu
			MsUnlock("ST1")
		EndIf
	EndIf
	If Empty(ST1->T1_TIPATE)
		RecLock("ST1",.F.)
		ST1->T1_TIPATE := "1" // 1=Manutenção
		MsUnlock("ST1")
	EndIf
	dbSelectArea("ST1")
	dbSkip()
End

// Preencha STJ, campo TJ_SOLICI, o qual indica se a O.S. é proveniente de uma S.S.
// Também atualiza os campos de Situação e Término da O.S.
If AliasInDic("TT7")
	dbSelectArea("TT7")
	dbSetOrder(1)
	dbGoTop()
	While !Eof()
		dbSelectArea("STJ")
		dbSetOrder(1)
		If dbSeek(If(xFilial("STJ") == xFilial("TT7"),TT7->TT7_FILIAL, xFilial("STJ")) + TT7->TT7_ORDEM)
			If Empty(STJ->TJ_SOLICI)
				RecLock("STJ", .F.)
				STJ->TJ_SOLICI := TT7->TT7_SOLICI
				MsUnlock("STJ")
			EndIf
			If TT7->TT7_SITUAC <> STJ->TJ_SITUACA .Or. TT7->TT7_TERMIN <> STJ->TJ_TERMINO
				RecLock("TT7", .F.)
				TT7->TT7_SITUAC := STJ->TJ_SITUACA
				TT7->TT7_TERMIN := STJ->TJ_TERMINO
				MsUnlock("TT7")
			EndIf
		EndIf
		dbSelectArea("TT7")
		dbSkip()
	End
EndIf
dbSelectArea("TQB")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If !Empty(TQB->TQB_ORDEM)
		dbSelectArea("STJ")
		dbSetOrder(1)
		If dbSeek(If(xFilial("STJ") == xFilial("TQB"),TQB->TQB_FILIAL, xFilial("STJ")) + TQB->TQB_ORDEM)
			If Empty(STJ->TJ_SOLICI)
				RecLock("STJ", .F.)
				STJ->TJ_SOLICI := TQB->TQB_ORDEM
				MsUnlock("STJ")
			EndIf
		EndIf
	EndIf
	dbSelectArea("TQB")
	dbSkip()
End

//Reordena Campos
NGSX3ORDER("TQB_SOLUCA","TQB","TQB_DESCSS",,.T.)
NGSX3ORDER("TQB_TPSERV","TQB","TQB_SOLUCA",,.T.)
NGSX3ORDER("TQB_CDSERV","TQB","TQB_TPSERV",,.T.)
NGSX3ORDER("TQB_NMSERV","TQB","TQB_CDSERV",,.T.)
NGSX3ORDER("TQB_DTCANC","TQB","TQB_DESCSO",,.T.)
NGSX3ORDER("TQB_HRCANC","TQB","TQB_DTCANC",,.T.)
NGSX3ORDER("TQB_CDCANC","TQB","TQB_HRCANC",,.T.)
NGSX3ORDER("TQB_MECANC","TQB","TQB_CDCANC",,.T.)

aSX5 := {}
aAdd(aSX5,{xFilial("SX5"),"RQ","01",STR1326,STR1326,STR1326}) //"Inclusão"
aAdd(aSX5,{xFilial("SX5"),"RQ","02",STR1327,STR1327,STR1327}) //"Alteração"
aAdd(aSX5,{xFilial("SX5"),"RQ","03",STR1328,STR1328,STR1328}) //"Exclusão"
aAdd(aSX5,{xFilial("SX5"),"RQ","04",STR1329,STR1329,STR1329}) //"Distribuição"
aAdd(aSX5,{xFilial("SX5"),"RQ","05",STR1330,STR1330,STR1330}) //"Transferência"
aAdd(aSX5,{xFilial("SX5"),"RQ","06",STR1331,STR1331,STR1331}) //"Fechamento"
aAdd(aSX5,{xFilial("SX5"),"RQ","07",STR1332,STR1332,STR1332}) //"Cancelamento"
aAdd(aSX5,{xFilial("SX5"),"RQ","08",STR1333,STR1333,STR1333}) //"Geração de O.S."
aAdd(aSX5,{xFilial("SX5"),"RQ","09",STR1112,STR1112,STR1112}) //"Atendimento"
aAdd(aSX5,{xFilial("SX5"),"RQ","10",STR1063,STR1063,STR1063}) //"Pesquisa de Satisfação"
dbSelectArea("SX5")
dbSetOrder(1)
For nX := 1 To Len(aSX5)
	If !dbSeek(aSX5[nX][1]+aSX5[nX][2]+aSX5[nX][3])
		RecLock("SX5",.T.)
		SX5->X5_FILIAL  := aSX5[nX][1]
		SX5->X5_TABELA  := aSX5[nX][2]
		SX5->X5_CHAVE   := aSX5[nX][3]
		SX5->X5_DESCRI  := aSX5[nX][4]
		SX5->X5_DESCSPA := aSX5[nX][5]
		SX5->X5_DESCENG := aSX5[nX][6] 
		SX5->(MsUnLock())
	Endif
Next nX
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fVerUpdFa ºAutor  ³Roger Rodrigues     º Data ³  24/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o update de Restricao da Arvore Logica esta     º±±
±±º          ³aplicado                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDMNTFA                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fVerUpdFa()
Local lOk := NGCADICBASE('TUA_TIPO','A','TUA',.F.)

//Nao permite a execucao do update se ainda nao foi executado update da arvore logica
If IsInCallStack("NGCRIAUPD") .and. !lOk
	NGUpdObserv(STR1334,.F.) //"Antes de este update ser aplicado, deverá ser executado o UPDMNT69."
EndIf
	
Return lOk