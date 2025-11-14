#INCLUDE "ACAR105.ch"
#include "Protheus.ch"
#Include "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR105  บ Autor ณ Alessandro Eric    บ Data ณ  31/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio de botetim no simulado.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ACAR105()
Local cQuery  := ""
Local nAcertos := 0
Local cChave  := ""
Local nAnuladas := 0
Local aStru         := {}
Local aNotas := {}
Local aArea
Local nTotProva := 0
Local nAcertoPro := 0
Local cCodDis := ""
Local nNota := 0
Private nTotSim := 0
Private aResult := {}

Private cPerg        := "ACR105"

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf

AADD(aStru,{ "JED_NUMRA" , "C",TamSx3("JED_NUMRA") [1],0})
AADD(aStru,{ "JEB_CODSIM", "C",TamSx3("JEB_CODSIM")[1],0})
AADD(aStru,{ "JEC_PROVA" , "C",TamSx3("JEC_PROVA") [1],0})
AADD(aStru,{ "JEA_CODDIS", "C",TamSx3("JEA_CODDIS")[1],0})
AADD(aStru,{ "nTotProva" , "N",03,0})
AADD(aStru,{ "nAcerto"   , "N",03,0})
AADD(aStru,{ "nPerAcerto", "N",06,2})
cFileTRB3 := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cFileTRB3,"TRES",.F.,.F.)

IndRegua("TRES",cFileTRB3,"JED_NUMRA+JEB_CODSIM+JEA_CODDIS",,,STR0001) //"Indexando Arquivo de Trabalho"
dbClearIndex()

cFileTRB4 := CriaTrab(aStru,.T.)
IndRegua("TRES",cFileTRB4,"JEB_CODSIM+JEC_PROVA",,,STR0001) //"Indexando Arquivo de Trabalho"
dbClearIndex()

dbSetIndex(cFileTRB3 + OrdBagExt())
dbSetIndex(cFileTRB4 + OrdBagExt())

aStru := {}
AADD(aStru,{ "JED_NUMRA" , "C",TamSx3("JED_NUMRA") [1],0})
AADD(aStru,{ "JEB_PERIOD", "C",TamSx3("JEB_PERIOD")[1],0})
AADD(aStru,{ "JEB_ANOLET", "C",TamSx3("JEB_ANOLET")[1],0})
AADD(aStru,{ "JEB_CODSIM", "C",TamSx3("JEB_CODSIM")[1],0})
AADD(aStru,{ "JEB_DESSIM", "C",TamSx3("JEB_DESSIM")[1],0})
AADD(aStru,{ "JEC_PROVA" , "C",TamSx3("JEC_PROVA") [1],0})
AADD(aStru,{ "JEC_DATA"  , "D",TamSx3("JEC_DATA")  [1],0})
AADD(aStru,{ "JEB_TIPO"  , "C",TamSx3("JEB_TIPO")  [1],0})
AADD(aStru,{ "JED_NOTA"  , "N",05,2})
AADD(aStru,{ "nPerAcerto", "N",06,2})
AADD(aStru,{ "nCoeficien", "N",06,2})
AADD(aStru,{ "nTotSimu"  , "N",03,0})
AADD(aStru,{ "nAcerto"   , "N",03,0})
AADD(aStru,{ "cConceito" , "C",01,0})

cFileTRB1 := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cFileTRB1,"TPRO",.F.,.F.)

IndRegua("TPRO",cFileTRB1,"JEB_CODSIM+JEC_PROVA+JED_NUMRA",,,STR0001) //"Indexando Arquivo de Trabalho"
dbClearIndex()


cFileTRB2 := CriaTrab(aStru,.T.)
IndRegua("TPRO",cFileTRB2,"JEB_CODSIM+JEC_PROVA",,,STR0001) //"Indexando Arquivo de Trabalho"
dbClearIndex()

cFileTRB0 := CriaTrab(aStru,.T.)
IndRegua("TPRO",cFileTRB0,"JED_NUMRA+JEB_CODSIM+JEC_PROVA",,,STR0001) //"Indexando Arquivo de Trabalho"
dbClearIndex()

dbSetIndex(cFileTRB1 + OrdBagExt())
dbSetIndex(cFileTRB2 + OrdBagExt())
dbSetIndex(cFileTRB0 + OrdBagExt())

DbSetOrder(1)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01 - PERIODO DO ANO/ANO LETIVO                         ณ
//ณ mv_par02 - SIMULADO DE     ?                                 ณ
//ณ mv_par03 - SIMULADO ATE    ?                                 ณ
//ณ mv_par04 - PROVA DE        ?                                 ณ
//ณ mv_par05 - PROVA ATE       ?                                 ณ
//ณ mv_par06 - CURSO PADRAO DE ?                                 ณ
//ณ mv_par07 - CURSO PADRAO ATE?                                 ณ
//ณ mv_par08 - CURSO VIGENTE DE?                                 ณ
//ณ mv_par09 - CURSO VIGENTA ATE                                 ณ
//ณ mv_par10 - PERIODO LETIVO DE                                 ณ
//ณ mv_par11 - PERIODO LETIVO ATE                                ณ
//ณ mv_par12 - HABILITACAO DE  ?                                 ณ
//ณ mv_par13 - HABILITACAO ATE ?                                 ณ
//ณ mv_par14 - Turma de        ?                                 ณ
//ณ mv_par15 - Turma ate       ?                                 ณ
//ณ mv_par16 - Turno de        ?                                 ณ
//ณ mv_par17 - Turno ate       ?                                 ณ
//ณ mv_par18 - Unidade de      ?                                 ณ
//ณ mv_par19 - Unidade ate     ?                                 ณ
//ณ mv_par20 - Aluno de        ?                                 ณ
//ณ mv_par21 - Aluno ate       ?                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


cQuery := "SELECT DISTINCT JED.JED_NUMRA,  JEB.JEB_CODSIM, JEB.JEB_TIPO,  JEC.JEC_CODGAB,  "
cQuery += "                JEB.JEB_DESSIM, JEB.JEB_PERIOD, JEB.JEB_ANOLET, JEC.JEC_PROVA,  "
cQuery += "                JEC.JEC_CURVIG, JAH.JAH_DESC,   JEC.JEC_PERLET, JEC.JEC_HABILI, " 
cQuery += "                JDK.JDK_DESC,   JEC.JEC_TURMA,  JAE.JAE_DESC,   JEC.JEC_DATA,   "
cQuery += "                JBL.JBL_MATPRF, JED.JED_NOTA"
cQuery += "            FROM " + RetSqlName("JEB") + " JEB "
cQuery += "      INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODSIM = JEB.JEB_CODSIM "
cQuery += "      INNER JOIN " + RetSqlName("JAH") + " JAH ON JAH.JAH_CODIGO = JEC.JEC_CURVIG "
cQuery += "      INNER JOIN " + RetSqlName("JBL") + " JBL ON JBL.JBL_CODCUR = JEC.JEC_CURVIG AND JBL.JBL_PERLET = JEC.JEC_PERLET AND JBL.JBL_HABILI = JEC.JEC_HABILI 	AND JBL.JBL_TURMA = JEC.JEC_TURMA "
cQuery += "      INNER JOIN " + RetSqlName("JED") + " JED ON JED.JED_CODSIM = JEB.JEB_CODSIM AND JED.JED_NUMPRO = JEC.JEC_PROVA "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK ON JDK.JDK_CODIGO = JEC.JEC_HABILI AND JDK.JDK_FILIAL = '" + xFilial("JDK") + "' AND JDK.D_E_L_E_T_ = ' ' "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JAE") + " JAE ON JAE.JAE_CODIGO = JEC.JEC_CODDIS AND JAE.JAE_FILIAL = '" + xFilial("JAE") + "' AND JAE.D_E_L_E_T_ = ' ' "
cQuery += " WHERE JED.D_E_L_E_T_ = ' ' "
cQuery += "   AND JEB.D_E_L_E_T_ = ' ' "
cQuery += "   AND JEC.D_E_L_E_T_ = ' ' "
cQuery += "   AND JAH.D_E_L_E_T_ = ' ' "
cQuery += "   AND JBL.D_E_L_E_T_ = ' ' "
cQuery += "   AND JED.JED_FILIAL = '" + xFilial("JED") + "' "
cQuery += "   AND JEB.JEB_FILIAL = '" + xFilial("JEB") + "' "
cQuery += "   AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' "
cQuery += "   AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += "   AND JBL.JBL_FILIAL = '" + xFilial("JBL") + "' " 
cQuery += "   AND JEB.JEB_FILIAL = '" + xFilial("JEB") + "' "
cQuery += "   AND JEB.JEB_PERIOD = '" + SubStr(MV_PAR01,1,2) + "' "
cQuery += "   AND JEB.JEB_ANOLET = '" + SubStr(MV_PAR01,3,4) + "' "
cQuery += "   AND JEB.JEB_CODSIM BETWEEN '" + MV_PAR02 + "' AND '" + MV_PAR03 + "' "
cQuery += "   AND JEC.JEC_PROVA  BETWEEN '" + MV_PAR04 + "' AND '" + MV_PAR05 + "' "
cQuery += "   AND JEB.JEB_CURPAD BETWEEN '" + MV_PAR06 + "' AND '" + MV_PAR07 + "' "
cQuery += "   AND JEC.JEC_CURVIG BETWEEN '" + MV_PAR08 + "' AND '" + MV_PAR09 + "' "
cQuery += "   AND JEC.JEC_PERLET BETWEEN '" + MV_PAR10 + "' AND '" + MV_PAR11 + "' "
cQuery += "   AND JEC.JEC_HABILI BETWEEN '" + MV_PAR12 + "' AND '" + MV_PAR13 + "' "
cQuery += "   AND JEC.JEC_TURMA  BETWEEN '" + MV_PAR14 + "' AND '" + MV_PAR15 + "' "
cQuery += "   AND JAH.JAH_TURNO  BETWEEN '" + MV_PAR16 + "' AND '" + MV_PAR17 + "' "
cQuery += "   AND JAH.JAH_UNIDAD BETWEEN '" + MV_PAR18 + "' AND '" + MV_PAR19 + "' "
cQuery += "   AND JED.JED_NUMRA  BETWEEN '" + MV_PAR20 + "' AND '" + MV_PAR21 + "' "
cQuery += " ORDER BY JED.JED_NUMRA"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
MemoWrite( "ACAR105_1.SQL", cQuery )
dbSelectArea("QUERY")

While !QUERY->(EOF())

	cQuery := "SELECT COUNT(*) AS TOTQUEST FROM " + RetSqlName("JEA") + " JEA "
	cQuery += " WHERE JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND "
	cQuery += " D_E_L_E_T_ = ' ' AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"
	
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYSIMU", .F., .T.)
	dbSelectArea("QUERYSIMU")
	nTotSim := QUERYSIMU->TOTQUEST
	QUERYSIMU->(dbCloseArea())
	dbSelectArea("QUERY")

	cQuery := "SELECT JEA.JEA_CODGAB, JEA.JEA_CODDIS, JEC.JEC_CODSIM, JEC.JEC_PROVA, "
	cQuery += "       JEE.JEE_NUMRA,  JEE.JEE_CODQUE, JEE.JEE_RESPOS, JEA.JEA_PONTOS, "
	cQuery += "       JEA.JEA_PESO,   JEA.JEA_RESPOS, JEA.JEA_ANULA "
	cQuery += "       FROM " + RetSqlName("JEA") + " JEA "
	cQuery += " INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODGAB = JEA.JEA_CODGAB "
	cQuery += " INNER JOIN " + RetSqlName("JEE") + " JEE ON JEE.JEE_CODSIM = JEC.JEC_CODSIM	 AND JEE.JEE_NUMPRO = JEC.JEC_PROVA AND JEE.JEE_CODQUE = JEA.JEA_CODQUE "
	cQuery += " WHERE JEC.JEC_CODSIM = '" + Query->JEB_CODSIM + "' "
	cQuery += " AND JEA.D_E_L_E_T_ = ' ' "
	cQuery += " AND JEC.D_E_L_E_T_ = ' ' "
	cQuery += " AND JEE.D_E_L_E_T_ = ' ' "
	cQuery += " AND JEA.JEA_FILIAL = '" + xFilial("JEA") + "' "
	cQuery += " AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' "
	cQuery += " AND JEE.JEE_FILIAL = '" + xFilial("JEE") + "' "
	cQuery += " AND JEE.JEE_NUMRA  = '" + QUERY->JED_NUMRA + "' "
	cQuery += " AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"
	cQuery += " ORDER BY JEC.JEC_CODSIM, JEC.JEC_PROVA, JEE.JEE_CODQUE, JEE.JEE_NUMRA"

	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYRESP", .F., .T.)
	dbSelectArea("QUERYRESP")

	While !QUERYRESP->(EOF())

 		cQuery := "SELECT COUNT(*) AS TOTQUEST FROM " + RetSqlName("JEA") + " JEA "
		cQuery += " WHERE JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND "
		cQuery += " D_E_L_E_T_ = ' ' AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"
		
		cQuery := ChangeQuery(cQuery)
 		
 		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYQUES", .F., .T.)
		dbSelectArea("QUERYQUES")

		cChave := QUERYRESP->JEC_CODSIM+QUERYRESP->JEC_PROVA
		While cChave == QUERYRESP->JEC_CODSIM+QUERYRESP->JEC_PROVA

			If QUERYRESP->JEA_ANULA == "1"
	        	nAcertos += 1
		 	Else
		        If QUERYRESP->JEE_RESPOS == QUERYRESP->JEA_RESPOS
		        	nAcertos += 1
		        Endif
		 	Endif
   			QUERYRESP->(DbSkip())
   		End
   		aCoefi := AcCoefRend(QUERY->JED_NUMRA,QUERY->JEC_CURVIG , "  ","ZZ",.T.)
		
   		RecLock("TPRO",.T.)
		TPRO->JED_NUMRA  := QUERY->JED_NUMRA
		TPRO->JEB_PERIOD := QUERY->JEB_PERIOD
		TPRO->JEB_ANOLET := QUERY->JEB_ANOLET
		TPRO->JEB_CODSIM := QUERY->JEB_CODSIM
		TPRO->JEB_DESSIM := QUERY->JEB_DESSIM
		TPRO->JEC_PROVA  := QUERY->JEC_PROVA
		TPRO->JEC_DATA   := StoD(QUERY->JEC_DATA)
		TPRO->JEB_TIPO   := QUERY->JEB_TIPO
		TPRO->JED_NOTA   := QUERY->JED_NOTA
		TPRO->nAcerto    := nAcertos
		TPRO->nPerAcerto := (nAcertos / QUERYQUES->TOTQUEST)*100
		TPRO->nCoeficien := aCoefi[Len(aCoefi)][2]
		TPRO->nTotSimu   := QUERYQUES->TOTQUEST
		MsUnlock()
		nAcertos := 0
		nAnuladas := 0
		QUERYQUES->(dbCloseArea())
	End
	QUERYRESP->(dbCloseArea())

	QUERY->(DbSkip())
End


QUERY->(dbGoTop())

While !QUERY->(EOF())

	cQuery := "SELECT JEA.JEA_CODGAB, JEA.JEA_CODDIS, JEC.JEC_CODSIM, JEC.JEC_PROVA, "
	cQuery += "       JEE.JEE_NUMRA,  JEE.JEE_CODQUE, JEE.JEE_RESPOS, JEA.JEA_PONTOS, "
	cQuery += "       JEA.JEA_PESO,   JEA.JEA_RESPOS, JEA.JEA_ANULA "
	cQuery += "      FROM " + RetSqlName("JEA") + " JEA "
	cQuery += " INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODGAB = JEA.JEA_CODGAB "
	cQuery += " INNER JOIN " + RetSqlName("JEE") + " JEE ON JEE.JEE_CODSIM = JEC.JEC_CODSIM	 AND JEE.JEE_NUMPRO = JEC.JEC_PROVA AND JEE.JEE_CODQUE = JEA.JEA_CODQUE "
	cQuery += " WHERE JEC.JEC_CODSIM = '" + Query->JEB_CODSIM + "' "
	cQuery += "   AND JEA.D_E_L_E_T_ = ' ' "
	cQuery += "   AND JEC.D_E_L_E_T_ = ' ' "
	cQuery += "   AND JEE.D_E_L_E_T_ = ' ' "
	cQuery += "   AND JEA.JEA_FILIAL = '" + xFilial("JEA") + "' "
	cQuery += "   AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' "
	cQuery += "   AND JEE.JEE_FILIAL = '" + xFilial("JEE") + "' "
	cQuery += "   AND JEE.JEE_NUMRA = '" + QUERY->JED_NUMRA + "' "
	cQuery += "   AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"
	cQuery += " ORDER BY JEC.JEC_CODSIM, JEC.JEC_PROVA, JEE.JEE_CODQUE, JEE.JEE_NUMRA"

	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYRESP", .F., .T.)
	dbSelectArea("QUERYRESP")
	
	QUERYRESP->(dbGoTop())
	
	While !QUERYRESP->(EOF())
	
		cQuery := "SELECT COUNT(*) AS TOTQUEST FROM " + RetSqlName("JEA") + " JEA "
		cQuery += " WHERE JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND JEA.JEA_CODDIS = '" + QUERYRESP->JEA_CODDIS  + "' AND "
		cQuery += " D_E_L_E_T_ = ' ' AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"
	
		cQuery := ChangeQuery(cQuery)

		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYQUES", .F., .T.)
		dbSelectArea("QUERYQUES")
	
		cChave := QUERYRESP->JEC_CODSIM+QUERYRESP->JEC_PROVA+QUERYRESP->JEA_CODDIS+QUERYRESP->JEE_NUMRA
		While cChave == QUERYRESP->JEC_CODSIM+QUERYRESP->JEC_PROVA+QUERYRESP->JEA_CODDIS+QUERYRESP->JEE_NUMRA
	            nTotProva += 1
	            cCodDis := QUERYRESP->JEA_CODDIS
			If QUERYRESP->JEA_ANULA == "1"
	        	nAcertoPro += 1
		 	Else
		        If QUERYRESP->JEE_RESPOS == QUERYRESP->JEA_RESPOS
		        	nAcertoPro += 1
		        Endif
		 	Endif
	   			QUERYRESP->(DbSkip())
	   		End
	
	   	RecLock("TRES",.T.)
		TRES->JED_NUMRA  := QUERY->JED_NUMRA
		TRES->JEB_CODSIM := QUERY->JEB_CODSIM
		TRES->JEA_CODDIS := cCodDis
	 	TRES->nTotProva  := QUERYQUES->TOTQUEST
		TRES->nAcerto    := nAcertoPro
		TRES->nPerAcerto := (nAcertoPro / nTotProva)*100
		MsUnlock()
		nAcertoPro := 0
		nTotProva := 0
		QUERYQUES->(dbCloseArea())
	
	End
	QUERYRESP->(dbCloseArea())
	QUERY->(dbSkip())
End	
QUERY->(dbCloseArea())

DbSelectArea("TPRO")
DbSetOrder(2)
dbGoTop()
cChave := TPRO->JEB_CODSIM + TPRO->JEC_PROVA
While !EOF()
	While !EOF() .AND. cChave == TPRO->JEB_CODSIM + TPRO->JEC_PROVA
	    aadd(aNotas,TPRO->nAcerto)
		dbSkip()
	End

	aResult := QA_CalcDV(aNotas)

	aArea := TPRO->(GetArea())

	DbSelectArea("TPRO")
	dbGoTop()
	dbSeek(cChave)
	While !EOF() .AND. cChave == TPRO->JEB_CODSIM + TPRO->JEC_PROVA
	    Reclock("TPRO",.F.)
	    TPRO->cConceito := Conceito(aResult[1]+aResult[2], aResult[2], TPRO->nAcerto)
	    MsUnlock()
		dbSkip()
	End
	TPRO->(RestArea(aArea))
	cChave := TPRO->JEB_CODSIM + TPRO->JEC_PROVA
	aNotas := {}
End

aNotas := {}
aResult := {}

DbSelectArea("TRES")
DbSetOrder(1)
dbGoTop()
While !EOF()
	cChave := TRES->JED_NUMRA
	While !EOF() .AND. cChave == TRES->JED_NUMRA
		nNota += TRES->nAcerto
		dbSkip()
	End
	aadd(aNotas,nNota)
	nNota := 0
End
aResult := QA_CalcDV(aNotas)

aNotas := {}

u_A105Print()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR0951  บ Autor ณ Alessandro Eric    บ Data ณ  24/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressใo do relat๓rio.                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function A105Print()
Local cDesc1         := STR0002 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0003 //"de boletim do aluno no simulado "
Local cDesc3         := STR0004 //"com os parametros informados pelo usuario."
Local cPict          := ""
Local titulo       := STR0005 //"BOLETIM DO ALUNO NO SIMULADO"

Local Cabec1       := ""
Local Cabec2       := ""

Local imprime      := .T.
Local aOrd := {}

Local nLin         := 80
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 132
Private tamanho          := "M"
Private nomeprog         := "ACAR105"
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 2}
Private nLastKey        := 0
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ACAR105"

Private cString := ""

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	TPRO->(DbCloseArea())
	TRES->(DbCloseArea())
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	TPRO->(DbCloseArea())
	TRES->(DbCloseArea())
   Return
Endif

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
TPRO->(DbCloseArea())
TRES->(DbCloseArea())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  24/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local cChave := ""
Local nAcertos := 0
Local nTotQuest := 0
Local nProva := 0
Local cMens := ""
Local cMens2 := ""     
Local cTipo := ""
Local cNota := ""
//Local aResult := {}

SetRegua(TPRO->(RecCount()))
dbSelectArea("JAE")
dbSelectArea("JA2")
dbSelectArea("TPRO")
dbSetOrder(3)
dbGoTop()
cChave := TPRO->JED_NUMRA
While !Eof()
	
	If lAbortPrint
		@nLin,00 PSAY STR0006 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	If cChave <> TPRO->JED_NUMRA
		cChave := TPRO->JED_NUMRA
		nLin := 55
	Endif
	If nLin > 54
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 6
		nLin += 1
		@nLin,00 PSAY STR0042 + POSICIONE("JA2",1,xFilial("JA2")+TPRO->JED_NUMRA,"JA2_NOME") //"Aluno      "
		nLin += 1
		@nLin,00 PSAY STR0007 + TPRO->JED_NUMRA //"Matrํcula  "
		nLin += 2
		@nLin,00 PSAY STR0008 + TPRO->JEB_PERIOD + "/" + TPRO->JEB_ANOLET + STR0009 + TransForm(TPRO->nCoeficien,"@E 999.99") + "." //" Seu coeficiente de rendimento em "###" foi de "
		nLin += 1
		@ nLin, 000 PSAY replicate("_",limite)
		nLin += 1
//		               0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
//                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		@nLin,00 PSAY STR0010 //"Simulado/Prova                 Qtde Quest๕es     Data          Acertos      % Acertos     Conceito"
		nLin += 1
	Endif

	While !EOF() .AND. cChave == TPRO->JED_NUMRA
		If nLin > 54
			@ nLin, 000 PSAY replicate("_",limite)
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 6
			nLin += 1
			@nLin,00 PSAY "Aluno      " + POSICIONE("JA2",1,xFilial("JA2")+TPRO->JED_NUMRA,"JA2_NOME")
			nLin += 1
			@nLin,00 PSAY STR0007 + TPRO->JED_NUMRA //"Matrํcula  "
			nLin += 2
			@nLin,00 PSAY STR0008 + TPRO->JEB_PERIOD + "/" + TPRO->JEB_ANOLET + STR0009 + TransForm(TPRO->nCoeficien,"@E 999.99") + "." //" Seu coeficiente de rendimento em "###" foi de "
			nLin += 1
			@ nLin, 000 PSAY replicate("_",limite)
			nLin += 1
			@nLin,00 PSAY STR0010 //"Simulado/Prova                 Qtde Quest๕es     Data          Acertos      % Acertos     Conceito"
			nLin += 1
		Endif
		@ nLin,000 PSAY TPRO->JEB_CODSIM + "/" + TPRO->JEC_PROVA
		@ nLin,031 PSAY TransForm(TPRO->nTotSimu, "@E 999")
		@ nLin,049 PSAY TPRO->JEC_DATA
		@ nLin,063 PSAY TransForm(TPRO->nAcerto, "@E 999")
		@ nLin,077 PSAY TransForm(TPRO->nPerAcerto,"@E 999.99")
		@ nLin,090 PSAY TPRO->cConceito
		nProva += 1
		nAcertos += TPRO->nAcerto
		nTotQuest += TPRO->nTotSimu
		cTipo := TPRO->JEB_TIPO
		cNota := TPRO->JED_NOTA

		nLin += 1
		IncRegua()	
		dbSkip()
	End
	nLin += 1
	IF cTipo = "2"
		@ nLin,60 PSAY "Nota: " + TransForm(cNota, "@E 999.99")
		nLin += 1
	Endif
	@ nLin, 000 PSAY replicate("_",(limite/2 - 15)) + STR0011 + replicate("_",(limite/2 - 15)) //"Totais do Aluno"
	nLin += 1
	@ nLin, 000 PSAY STR0012 + Transform(nAcertos / nProva, "@E 999.99") //"M้dia de acertos: "
	nLin += 1
	@ nLin, 000 PSAY STR0013 + Transform(nAcertos, "@E 999") //"Total de acertos: "
	nLin += 1
	@ nLin, 000 PSAY STR0014 + Transform((nAcertos / nTotQuest) * 100, "@E 999.99") //"Percentual m้dio: "
	nLin += 2
	@ nLin, 000 PSAY replicate("_",(limite/2 - 15)) + STR0015 + replicate("_",(limite/2 - 15)) //"Totais por disciplina"
	nLin += 2
//                  0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
//                  01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789

	@ nLin,000 PSAY STR0016 //"Disciplina                                                 Qtde Quest๕es   Acertos   % Acertos"
    

	DbSelectArea("TRES")
	DbSetOrder(1)
	dbGoTop()
	
	DbSeek(cChave)
	
	While !EOF() .AND. TRES->JED_NUMRA  == cChave
		nLIn += 1
		@ nLin,000 PSAY TRES->JEA_CODDIS + " - " + Substr(POSICIONE("JAE",1,xFilial("JAE")+TRES->JEA_CODDIS,"JAE->JAE_DESC"),1,40)
		@ nLin,060 PSAY TransForm(TRES->nTotProva, "@E 999")
		@ nLin,076 PSAY TransForm(TRES->nAcerto, "@E 999")
		@ nLin,086 PSAY TransForm(TRES->nPerAcerto,"@E 999.99")
		dbSkip()
	End
	DbSelectArea("TPRO")
	
	nLin += 4   
	cMens := ""
	cMens2 := ""
	If cTipo == "1"
		cConGeral := Conceito(aResult[1]+aResult[2], aResult[2], nAcertos)	
		If cConGeral == "A"
			cMens := STR0017 //"Parab้ns! Voc๊ demonstrou um desempenho EXCELENTE. Lembre-se que sua dedica็ใo o tornarแ um profissional de SUCESSO!"
			cmens2 := ""
		ElseIf cConGeral == "B" .OR. cConGeral == "C"
			cMens := STR0018 //"Parab้ns! Voc๊ demonstrou um desempenho SATISFATำRIO. Lembre-se que sua dedica็ใo o tornara um profissional de SUCESSO!"
			cmens2 := ""
		ElseIf cConGeral == "D" .OR. cConGeral == "E"
			cMens := STR0019 //"Seu desempenho indicou que voc๊ NใO conseguiu demonstrar toda a capacidade que possui. Temos certeza que voce pode conseguir muito mais!"
			cMens2:= STR0020 //"Esperamos que no pr๓ximo Simulado, voce consiga vencer as barreiras e atingir um desempenho SUPERIOR. INVISTA em VOCส"
		Endif
	EndIf
	
	@ nLin,00 PSAY cMens
	nLin += 1
	@ nLin,00 PSAY cMens2

	nAcertos := 0
	nTotQuest := 0
	nProva := 0
	
End
	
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ CONCEITO บ Autor ณ Alessandro Eric    บ Data ณ  05/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao que calcula o conceito do aluno baseado na media    บฑฑ
ฑฑบ          ณ ponderada                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ cConceito := Conceito(nMedia, nDesvio, nNota)              บฑฑ
ฑฑฬฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤนฑฑ
ฑฑบParametrosณ nMedia  = Media geral dos alunos no simulado               บฑฑ
ฑฑบ          ณ nDesvio = Desvio padrใo das notas no simulado              บฑฑ
ฑฑบ          ณ nNota   = Nota do Aluno no simulado                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function Conceito(nMedia, nDesvio, nNota)
Local cConceito := ""
If nNota < nMedia - nDesvio
	cConceito := "E"
ElseIf nNota < nMedia - 0.5*nDesvio .AND. nNota >= nMedia - nDesvio
	cConceito := "D"
ElseIf nNota < nMedia + 0.5*nDesvio .AND. nNota >= nMedia - 0.5*nDesvio
	cConceito := "C"
ElseIf nNota < nMedia + nDesvio .AND. nNota >= nMedia + 0.5*nDesvio
	cConceito := "B"
ElseIf nNota > nMedia + nDesvio .OR. nNota = nMedia + nDesvio
	cConceito := "A"
EndIf

Return cConceito


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณAjustaSX1 ณ Autor ณAlessandro Eric        ณ Data ณ10.05.2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณMonta perguntas no SX1.                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSx1(cPerg)
PutSx1(cPerg,"01",STR0021," "," ","mv_ch0","C",					 06,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par01") //"Periodo do Ano/Ano Letivo ?"
PutSx1(cPerg,"02",STR0022," "," ","mv_ch1","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JEB')"                      ,"JEB" ,     ,,"mv_par02") //"Simulado de?"
PutSx1(cPerg,"03",STR0023," "," ","mv_ch2","C",					 06,0,0,"G","'Z' $ MV_PAR03 .OR. ExistCpo('JEB')"               ,"JEB" ,     ,,"mv_par03") //"Simulado ate ?"
PutSx1(cPerg,"04",STR0024," "," ","mv_ch3","C",					 02,0,0,"G",""                                                  ,""    ,     ,,"mv_par04") //"Prova de ?"
PutSx1(cPerg,"05",STR0025," "," ","mv_ch4","C",					 02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par05") //"Prova ate ?"
PutSx1(cPerg,"06",STR0026," "," ","mv_ch5","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"                      ,"JAF" ,     ,,"mv_par06") //"Curso Padrao de ?"
PutSx1(cPerg,"07",STR0027," "," ","mv_ch6","C",					 06,0,0,"G","'Z' $ MV_PAR07 .OR. ExistCpo('JAF')"               ,"JAF" ,     ,,"mv_par07") //"Curso Padrao ate ?"
PutSx1(cPerg,"08",STR0028," "," ","mv_ch7","C",TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .OR. ExistCpo('JAH')"                      ,"JAH" ,"015",,"mv_par08") //"Curso Vigente de ?"
PutSx1(cPerg,"09",STR0029," "," ","mv_ch8","C",TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ MV_PAR09 .OR. ExistCpo('JAH')"               ,"JAH" ,"015",,"mv_par09") //"Curso Vigente ate ?"
PutSx1(cPerg,"10",STR0030," "," ","mv_ch9","C",					 02,0,0,"G",""                                                  ,""    ,     ,,"mv_par10") //"Periodo Letivo de ?"
PutSx1(cPerg,"11",STR0031," "," ","mv_cha","C",					 02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par11") //"Periodo Letivo ate ?"
PutSx1(cPerg,"12",STR0032," "," ","mv_chb","C",					 06,0,0,"G","Vazio().Or. ExistCpo('JDK')"                       ,"J50" ,     ,,"mv_par12") //"Habilitacao de ?"
PutSx1(cPerg,"13",STR0033," "," ","mv_chc","C",					 06,0,0,"G","'Z' $ MV_PAR13 .OR. ExistCpo('JDK')"               ,"J50" ,     ,,"mv_par13") //"Habilitacao ate ?"
PutSx1(cPerg,"14",STR0034," "," ","mv_chd","C",TamSX3("JBO_TURMA")[1] ,0,0,"G",""                                                  ,""    ,"016",,"mv_par14") //"Turma de ?"
PutSx1(cPerg,"15",STR0035," "," ","mv_che","C",TamSX3("JBO_TURMA")[1] ,0,0,"G","naovazio()"                                        ,""    ,"016",,"mv_par15") //"Turma ate ?"
PutSx1(cPerg,"16",STR0036," "," ","mv_chf","C",					 03,0,0,"G","Vazio() .OR. ExistCpo('SX5','F5'+MV_PAR16)"        ,"F5"  ,     ,,"mv_par16") //"Turno de ?"
PutSx1(cPerg,"17",STR0037," "," ","mv_chg","C",					 03,0,0,"G","'Z' $ MV_PAR17 .OR. ExistCpo('SX5','F5'+MV_PAR17)" ,"F5"  ,     ,,"mv_par17") //"Turno ate ?"
PutSx1(cPerg,"18",STR0038," "," ","mv_chh","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"                      ,"JA3" ,     ,,"mv_par18") //"Unidade de ?"
PutSx1(cPerg,"19",STR0039," "," ","mv_chi","C",					 06,0,0,"G","'Z' $ MV_PAR19 .OR. ExistCpo('JA3')"               ,"JA3" ,     ,,"mv_par19") //"Unidade ate ?"
PutSx1(cPerg,"20",STR0040," "," ","mv_chj","C",					 15,0,0,"G","Vazio() .OR. Vazio() .OR. ExistCpo('JA2')"                      ,"JA2" ,     ,,"mv_par20") //"Aluno de ?"
PutSx1(cPerg,"21",STR0041," "," ","mv_chk","C",					 15,0,0,"G","'Z' $ MV_PAR21 .OR. ExistCpo('JA2')"               ,"JA2" ,     ,,"mv_par21") //"Aluno ate ?"
Return