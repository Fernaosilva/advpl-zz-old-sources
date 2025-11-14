#INCLUDE "acar055.ch"
#include "Protheus.ch"
#Include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±ºPrograma  ³ ACAR055  ³ Autor ³ Alessandro Eric       ³ Data ³  17/03/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio - Percentual de Acertos por Turma                ³±±
±±³          ³                                                            ³±±
±±³          ³ Imprimir o Percentual de acerto total do Simulado + Prova  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR055                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR055()                                                 

Local cMens   := ""
Local cQuery  := ""
Local nFaixa1 := 0
Local nFaixa2 := 0
Local nFaixa3 := 0
Local nFaixa4 := 0
Local nFaixa5 := 0
Local nCertas := 0
Local cChave  := ""
Local lCancel :=  .T.
Private nTotGaba := 0
Private aResult := {}
Private cPerg  := "ACR055"
Private nCount := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - PERIODO DO ANO/ANO LETIVO                         ³
//³ mv_par02 - SIMULADO DE     ?                                 ³
//³ mv_par03 - SIMULADO ATE    ?                                 ³
//³ mv_par04 - PROVA DE        ?                                 ³
//³ mv_par05 - PROVA ATE       ?                                 ³
//³ mv_par06 - CURSO PADRAO DE ?                                 ³
//³ mv_par07 - CURSO PADRAO ATE?                                 ³
//³ mv_par08 - CURSO VIGENTE DE?                                 ³
//³ mv_par09 - CURSO VIGENTA ATE                                 ³
//³ mv_par10 - PERIODO LETIVO DE                                 ³
//³ mv_par11 - PERIODO LETIVO ATE                                ³
//³ mv_par12 - HABILITACAO DE  ?                                 ³
//³ mv_par13 - HABILITACAO ATE ?                                 ³
//³ mv_par14 - Turma de        ?                                 ³
//³ mv_par15 - Turma ate       ?                                 ³
//³ mv_par16 - Turno de        ?                                 ³
//³ mv_par17 - Turno ate       ?                                 ³
//³ mv_par18 - Unidade de      ?                                 ³
//³ mv_par19 - Unidade ate     ?                                 ³
//³ mv_par20 - Percentual 1 de ?                                 ³
//³ mv_par21 - Percentual 1 ate?                                 ³
//³ mv_par22 - Percentual 2 de ?                                 ³
//³ mv_par23 - Percentual 2 ate?                                 ³
//³ mv_par24 - Percentual 3 de ?                                 ³
//³ mv_par25 - Percentual 3 ate?                                 ³
//³ mv_par26 - Percentual 4 de ?                                 ³
//³ mv_par27 - Percentual 4 ate?                                 ³
//³ mv_par28 - Percentual 5 de ?                                 ³
//³ mv_par29 - Percentual 5 ate?                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf
cMens := " "

While Len(cMens) > 0

	cMens := ""

	If mv_par29 < mv_par28 .or. mv_par29 == mv_par28
		cMens := STR0001 //"Percentual 5 até não pode ser menor ou igual que percentual 5 de."
	Endif
	
	If mv_par28 < mv_par27 .or. mv_par28 == mv_par27
		cMens := STR0002 //"Percentual 5 de não pode ser menor ou igual que percentual 4 até."
	Endif
	
	If mv_par27 < mv_par26 .or. mv_par27 == mv_par26
		cMens := STR0003 //"Percentual 4 até não pode ser menor ou igual que percentual 4 de."
	Endif
	
	If mv_par26 < mv_par25 .or. mv_par26 == mv_par25
		cMens := STR0004 //"Percentual 4 de não pode ser menor ou igual que percentual 3 até."
	Endif
	
	If mv_par25 < mv_par24 .or. mv_par25 == mv_par24
		cMens := STR0005 //"Percentual 3 até não pode ser menor ou igual que percentual 3 de."
	Endif
	
	If mv_par24 < mv_par23 .or. mv_par24 == mv_par23
		cMens := STR0006 //"Percentual 3 de não pode ser menor ou igual que percentual 2 até."
	Endif
	
	If mv_par23 < mv_par22 .or. mv_par23 == mv_par22
		cMens := STR0007 //"Percentual 2 até não pode ser menor ou igual que percentual 2 de."
	Endif
	
	If mv_par22 < mv_par21 .or. mv_par22 == mv_par21
		cMens := STR0008 //"Percentual 2 de não pode ser menor ou igual que percentual 1 até."
	Endif
	
	If mv_par21 < mv_par20 .or. mv_par21 == mv_par20
		cMens := STR0009 //"Percentual 1 de não pode ser menor ou igual que percentual 1 até."
	Endif

    If Len(cMens) > 0
		MsgAlert(cMens)
		lCancel := Pergunte(cPerg,.T.)
	Endif

 	If !lCancel
		Return Nil
	Endif	

End

cQuery := "SELECT JEB.JEB_CODSIM, JEC.JEC_CODGAB, JEB.JEB_DESSIM, JEB.JEB_PERIOD, "
cQuery += "       JEB.JEB_ANOLET, JEC.JEC_PROVA,  JEC.JEC_CURVIG, JAH.JAH_DESC, "
cQuery += "       JEC.JEC_PERLET, JEC.JEC_HABILI, JDK.JDK_DESC,   JEC.JEC_TURMA "
cQuery += " FROM      "       + RetSqlName("JEB") + " JEB "
cQuery += "      INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODSIM = JEB.JEB_CODSIM "
cQuery += "      INNER JOIN " + RetSqlName("JAH") + " JAH ON JAH.JAH_CODIGO = JEC.JEC_CURVIG "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK ON JDK.JDK_CODIGO = JEC.JEC_HABILI "
cQuery += " WHERE "
cQuery += "     JEB.JEB_PERIOD = '" + SubStr(MV_PAR01,1,2) + "' "
cQuery += " AND JEB.JEB_ANOLET = '" + SubStr(MV_PAR01,3,4) + "' "
cQuery += " AND JEB.JEB_CODSIM BETWEEN '" + MV_PAR02 + "' AND '" + MV_PAR03 + "' "
cQuery += " AND JEC.JEC_PROVA  BETWEEN '" + MV_PAR04 + "' AND '" + MV_PAR05 + "' "
cQuery += " AND JEB.JEB_CURPAD BETWEEN '" + MV_PAR06 + "' AND '" + MV_PAR07 + "' "
cQuery += " AND JEC.JEC_CURVIG BETWEEN '" + MV_PAR08 + "' AND '" + MV_PAR09 + "' "
cQuery += " AND JEC.JEC_PERLET BETWEEN '" + MV_PAR10 + "' AND '" + MV_PAR11 + "' "
cQuery += " AND JEC.JEC_HABILI BETWEEN '" + MV_PAR12 + "' AND '" + MV_PAR13 + "' "
cQuery += " AND JEC.JEC_TURMA  BETWEEN '" + MV_PAR14 + "' AND '" + MV_PAR15 + "' "
cQuery += " AND JAH.JAH_TURNO  BETWEEN '" + MV_PAR16 + "' AND '" + MV_PAR17 + "' "
cQuery += " AND JAH.JAH_UNIDAD BETWEEN '" + MV_PAR18 + "' AND '" + MV_PAR19 + "' "
cQuery += " AND JEB.D_E_L_E_T_ = ' ' "
cQuery += " AND JEC.D_E_L_E_T_ = ' ' "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " AND JDK.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
dbSelectArea("QUERY")

While !QUERY->(EOF())
   
	cQuery := "SELECT COUNT(*) AS questoes FROM " + RetSqlName("JEA") + " JEA WHERE JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "' and JEA.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYQUES", .F., .T.)
	dbSelectArea("QUERYQUES")
	nTotGaba := QUERYQUES->QUESTOES
	dbCloseArea()

	cQuery := "SELECT JEA.JEA_CODDIS, JEC.JEC_CODSIM, JEC.JEC_PROVA,  JEE.JEE_NUMRA, "
	cQuery += "       JEE.JEE_CODQUE, JEE.JEE_RESPOS, JEA.JEA_PONTOS, JEA.JEA_PESO, "
	cQuery += "       JEA.JEA_RESPOS, JEA.JEA_ANULA "
	cQuery += "      FROM " + RetSqlName("JEA") + " JEA "
	cQuery += "INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODGAB = JEA.JEA_CODGAB INNER JOIN " + RetSqlName("JEE") + " JEE "
	cQuery += " ON JEE.JEE_CODSIM = JEC.JEC_CODSIM AND JEE.JEE_NUMPRO = JEC.JEC_PROVA AND JEE.JEE_CODQUE = JEA.JEA_CODQUE "
	cQuery += " WHERE JEC.JEC_CODSIM = '" + Query->JEB_CODSIM + "'"
	cQuery += "   AND JEA.D_E_L_E_T_ = ' ' "
	cQuery += "   AND JEC.D_E_L_E_T_ = ' ' "
	cQuery += "   AND JEE.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JEC.JEC_CODSIM, JEC.JEC_PROVA, JEE.JEE_NUMRA, JEE.JEE_CODQUE "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYRESP", .F., .T.)
	dbSelectArea("QUERYRESP")
	While !QUERYRESP->(EOF())
		cChave := QUERYRESP->JEE_NUMRA
		While cChave == QUERYRESP->JEE_NUMRA //Enquanto nao mudar de aluno, conta quantas respostas certas o aluno teve.
			If QUERYRESP->JEA_RESPOS == QUERYRESP->JEE_RESPOS .OR. QUERYRESP->JEA_ANULA == "1" //Acertou
				nCertas += 1
		    Endif
			dbSkip()
		End
 		nAcertos := (nCertas / nTotGaba) * 100 // Percentual de acertos deste aluno
		Do CASE
			CASE MV_PAR20 <= nAcertos .AND. nAcertos <= MV_PAR21
				nFaixa1 += 1
			CASE MV_PAR22 <= nAcertos .AND. nAcertos <= MV_PAR23
				nFaixa2 += 1
			CASE MV_PAR24 <= nAcertos .AND. nAcertos <= MV_PAR25
				nFaixa3 += 1
			CASE MV_PAR26 <= nAcertos .AND. nAcertos <= MV_PAR27
				nFaixa4 += 1
			CASE MV_PAR28 <= nAcertos .AND. nAcertos <= MV_PAR29
				nFaixa5 += 1
		End Select
		nCertas := 0
	EndDo

//                 SIMULADO,           DES SIMULADO,      PROVA,             CURVIG,            DES CURVIG,      PERLET,             HABILI,             DESHABILI,        TURMA,            TOTAL DE QUETOES, FAIXA1, FAIXA2, FAIXA3, FAIXA4, FAIXA5
	aadd(aResult,{QUERY->JEB_CODSIM,QUERY->JEB_DESSIM,QUERY->JEC_PROVA, QUERY->JEC_CURVIG,QUERY->JAH_DESC,QUERY->JEC_PERLET, QUERY->JEC_HABILI, QUERY->JDK_DESC,QUERY->JEC_TURMA, nTotGaba,nFaixa1,nFaixa2,nFaixa3,nFaixa4,nFaixa5})
    nCount  += 1
	nFaixa1 := 0
	nFaixa2 := 0
	nFaixa3 := 0
	nFaixa4 := 0
	nFaixa5 := 0

	dbCloseArea()
	QUERY->(DbSkip())
End

QUERY->(dbCloseArea())

A055Print()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A055Print º Autor ³ Alessandro Eric    º Data ³  21/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR055 - Relatorio Percentual de Acertos por Turma        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A055Print()

Local cDesc1         := STR0010 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0011 //"de Percentual de acertos por turma de acordo com os "
Local cDesc3         := STR0012 //"parametros informados pelo usuario."
Local cPict          := ""
Local titulo       := STR0013 //"PERCENTUAL DE ACERTOS POR TURMA"
Local nLin         := 80

Local Cabec1       := ""
Local Cabec2       := ""

Local imprime      := .T.
Local aOrd := {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 220 
Private tamanho          := "M"
Private nomeprog         := "ACAR055" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ACAR055" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Alessandro Eric    º Data ³  21/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR055 - Relatorio Percentual de Acertos por Turma        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cChave := ""
Local i := 0

SetRegua(Len(aResult))

IF Len(aResult) > 0
	cChave := aResult[1][1]

	For i = 1 to len(aResult)
	   If lAbortPrint
	      @nLin,00 PSAY STR0014 //"*** CANCELADO PELO OPERADOR ***"
	      Exit
	   Endif
		If cChave <> aResult[i][1]
			cChave := aResult[i][1]
			nLin := 55
		Endif
	
	   If nLin > 54
	      @ nLin, 000 PSAY replicate("_",limite)
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 8
	      nLin += 1
	      @nLin,00 PSAY STR0015 + aResult[i][1] + " - " + aResult[i][2] + STR0016 + substr(mv_par01,1,2) + "/" + substr(mv_par01,3,6) //"Simulado: "###"                                        Período: "
	      nLin += 5
	      @nlin,00 PSAY STR0017 + LTrim(Str(mv_par20)) + "% a " + LTrim(Str(mv_par21)) + "%   " + LTrim(Str(mv_par22)) + "% a " + LTrim(Str(mv_par23)) + "%   " + LTrim(Str(mv_par24)) + "% a " + LTrim(Str(mv_par25)) + "%   " + LTrim(Str(mv_par26)) + "% a " + LTrim(Str(mv_par27)) + "%   " + LTrim(Str(mv_par28)) + "% a " + LTrim(Str(mv_par29)) + "%" //"Prova  Curso Vigente                                                    Per.Letivo  Habilitação                                                Turma    Nº de Questões     "
	      nLin += 1
	      @ nLin, 000 PSAY replicate("_",limite)
	      nLin += 1
	   Endif
	//				 0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
	//        		 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//          	 Prova  Curso Vigente                                                     Per.Letivo  Habilitação                                               Turma    Nº de Questões     0% a 10%   11% a 20%   21% a 50%   51% a 70%   71% a 100%
	
		@ nLin,000 PSAY aResult[i][3]
		@ nLin,007 PSAY aResult[i][04] + " - " + SubStr(aResult[i][5],1,45)
		@ nLin,073 PSAY aResult[i][06]
		@ nLin,085 PSAY aResult[i][07] + " - " + SubStr(aResult[i][8],1,45)
		@ nLin,143 PSAY aResult[i][09]
		@ nLin,152 PSAY aResult[i][10]
		@ nLin,171 PSAY aResult[i][11]
		@ nLin,182 PSAY aResult[i][12]
		@ nLin,194 PSAY aResult[i][13]
		@ nLin,206 PSAY aResult[i][14]
		@ nLin,218 PSAY aResult[i][15]
	
	//                 SIMULADO,           DES SIMULADO,      PROVA,             CURVIG,            DES CURVIG,      PERLET,             HABILI,             DESHABILI,        TURMA,            TOTAL DE QUETOES, FAIXA1, FAIXA2, FAIXA3, FAIXA4, FAIXA5
	//                    1                    2                 3                  4                 5                6                  7                   8                  9           10      11      12        13     14       15
	//	aadd(aResult,{QUERY->JEB_CODSIM,QUERY->JEB_DESSIM,QUERY->JEC_PROVA, QUERY->JEC_CURVIG,QUERY->JAH_DESC,QUERY->JEC_PERLET, QUERY->JEC_HABILI, QUERY->JDK_DESC,QUERY->JEC_TURMA, nTotGaba,nFaixa1,nFaixa2,nFaixa3,nFaixa4,nFaixa5})
	
	   nLin += 1
	
	Next
Endif

SET DEVICE TO SCREEN

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Alessandro Eric        ³ Data ³10.05.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)
PutSx1(cPerg,"01",STR0018 ," "," ","mv_ch0","C",                     06,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par01") //"Periodo do Ano/Ano Letivo ?"
PutSx1(cPerg,"02",STR0019 ," "," ","mv_ch1","C",                     06,0,0,"G","Vazio() .OR. ExistCpo('JEB')"                      ,"JEB" ,     ,,"mv_par02") //"Simulado de?"
PutSx1(cPerg,"03",STR0020 ," "," ","mv_ch2","C",                     06,0,0,"G","'Z' $ MV_PAR03 .OR. ExistCpo('JEB')"               ,"JEB" ,     ,,"mv_par03") //"Simulado ate ?"
PutSx1(cPerg,"04",STR0021 ," "," ","mv_ch3","C",                     02,0,0,"G",""                                                  ,""    ,     ,,"mv_par04") //"Prova de ?"
PutSx1(cPerg,"05",STR0022 ," "," ","mv_ch4","C",                     02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par05") //"Prova ate ?"
PutSx1(cPerg,"06",STR0023 ," "," ","mv_ch5","C",                     06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"                      ,"JAF" ,     ,,"mv_par06") //"Curso Padrao de ?"
PutSx1(cPerg,"07",STR0024 ," "," ","mv_ch6","C",                     06,0,0,"G","'Z' $ MV_PAR07 .OR. ExistCpo('JAF')"               ,"JAF" ,     ,,"mv_par07") //"Curso Padrao ate ?"
PutSx1(cPerg,"08",STR0025 ," "," ","mv_ch7","C",TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .OR. ExistCpo('JAH')"                      ,"JAH" ,"015",,"mv_par08") //"Curso Vigente de ?"
PutSx1(cPerg,"09",STR0026 ," "," ","mv_ch8","C",TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ MV_PAR09 .OR. ExistCpo('JAH')"               ,"JAH" ,"015",,"mv_par09") //"Curso Vigente ate ?"
PutSx1(cPerg,"10",STR0027 ," "," ","mv_ch9","C",                     02,0,0,"G",""                                                  ,""    ,     ,,"mv_par10") //"Periodo Letivo de ?"
PutSx1(cPerg,"11",STR0028 ," "," ","mv_cha","C",                     02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par11") //"Periodo Letivo ate ?"
PutSx1(cPerg,"12",STR0029 ," "," ","mv_chb","C",                     06,0,0,"G","Vazio().Or. ExistCpo('JDK')"                       ,"J50" ,     ,,"mv_par12") //"Habilitacao de ?"
PutSx1(cPerg,"13",STR0030 ," "," ","mv_chc","C",                     06,0,0,"G","'Z' $ MV_PAR13 .OR. ExistCpo('JDK')"               ,"J50" ,     ,,"mv_par13") //"Habilitacao ate ?"
PutSx1(cPerg,"14",STR0031 ," "," ","mv_chd","C",TamSX3("JBO_TURMA")[1] ,0,0,"G",""                                                  ,""    ,"016",,"mv_par14") //"Turma de ?"
PutSx1(cPerg,"15",STR0032 ," "," ","mv_che","C",TamSX3("JBO_TURMA")[1] ,0,0,"G","naovazio()"                                        ,""    ,"016",,"mv_par15") //"Turma ate ?"
PutSx1(cPerg,"16",STR0033 ," "," ","mv_chf","C",                     03,0,0,"G","Vazio() .OR. ExistCpo('SX5','F5'+MV_PAR16)"        ,"F5"  ,     ,,"mv_par16") //"Turno de ?"
PutSx1(cPerg,"17",STR0034 ," "," ","mv_chg","C",                     03,0,0,"G","'Z' $ MV_PAR17 .OR. ExistCpo('SX5','F5'+MV_PAR17)" ,"F5"  ,     ,,"mv_par17") //"Turno ate ?"
PutSx1(cPerg,"18",STR0035 ," "," ","mv_chh","C",                     06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"                      ,"JA3" ,     ,,"mv_par18") //"Unidade de ?"
PutSx1(cPerg,"19",STR0036 ," "," ","mv_chi","C",                     06,0,0,"G","'Z' $ MV_PAR19 .OR. ExistCpo('JA3')"               ,"JA3" ,     ,,"mv_par19") //"Unidade ate ?"
PutSx1(cPerg,"20",STR0037 ," "," ","mv_chj","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par20") //"Percentual 1 de ?"
PutSx1(cPerg,"21",STR0038 ," "," ","mv_chk","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par21") //"Percentual 1 ate ?"
PutSx1(cPerg,"22",STR0039 ," "," ","mv_chl","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par22") //"Percentual 2 de ?"
PutSx1(cPerg,"23",STR0040 ," "," ","mv_chm","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par23") //"Percentual 2 ate ?"
PutSx1(cPerg,"24",STR0041 ," "," ","mv_chn","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par24") //"Percentual 3 de ?"
PutSx1(cPerg,"25",STR0042 ," "," ","mv_cho","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par25") //"Percentual 3 ate ?"
PutSx1(cPerg,"26",STR0043 ," "," ","mv_chp","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par26") //"Percentual 4 de ?"
PutSx1(cPerg,"27",STR0044 ," "," ","mv_chq","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par27") //"Percentual 4 ate ?"
PutSx1(cPerg,"28",STR0045 ," "," ","mv_chr","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par28") //"Percentual 5 de ?"
PutSx1(cPerg,"29",STR0046 ," "," ","mv_chs","N",                     03,0,0,"G",""                                                  ,""    ,     ,,"mv_par29") //"Percentual 5 ate ?"

Return
