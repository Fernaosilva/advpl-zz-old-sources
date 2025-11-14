#include  	"Protheus.ch"
#Include 	"TopConn.ch"
#include 	"ACAR075.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR075  บ Autor ณ Alessandro Eric    บ Data ณ  06/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio de rela็ใo de acertos.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR075
Local cQuery   := ""
Local cChave   := ""
Local nAcertos := 0
Local aStru    := {}
Local aNotas   := {}
Local aCoefi   := {}
Local aArea
Private nTotSim := 0
Private aResult := {}

Private cPerg        := "ACR075"

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf

aStru := {}
AADD(aStru,{ "JED_NUMRA" , "C",TamSx3("JED_NUMRA") [1],0})
AADD(aStru,{ "JEB_PERIOD", "C",TamSx3("JEB_PERIOD") [1],0})
AADD(aStru,{ "JEB_ANOLET", "C",TamSx3("JEB_ANOLET") [1],0})
AADD(aStru,{ "JEB_CODSIM", "C",TamSx3("JEB_CODSIM")[1],0})
AADD(aStru,{ "JEB_DESSIM", "C",TamSx3("JEB_DESSIM")[1],0})
AADD(aStru,{ "JEC_PROVA" , "C",TamSx3("JEC_PROVA") [1],0})
AADD(aStru,{ "JEC_DATA"  , "D",TamSx3("JEC_DATA")  [1],0})
AADD(aStru,{ "JEB_TIPO"  , "C",TamSx3("JEB_TIPO")[1],0})
AADD(aStru,{ "JEC_TURMA" , "C",TamSx3("JEC_TURMA")[1],0})
AADD(aStru,{ "nPerAcerto", "N",06,2})
AADD(aStru,{ "nCoeficien", "N",06,2})
AADD(aStru,{ "nTotSimu"  , "N",03,0})
AADD(aStru,{ "nAcerto"   , "N",03,0})
AADD(aStru,{ "cConceito" , "C",01,0})

cFileTRB1 := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cFileTRB1,"TPRO",.F.,.F.)

IndRegua("TPRO",cFileTRB1,"JEB_CODSIM+JEC_PROVA+JEC_TURMA",,,STR0044)//"Indexando Arquivo de Trabalho"
dbClearIndex()


cFileTRB2 := CriaTrab(aStru,.T.)
IndRegua("TPRO",cFileTRB2,"JEB_CODSIM+JEC_PROVA",,,STR0044)//"Indexando Arquivo de Trabalho"
dbClearIndex()

dbSetIndex(cFileTRB1 + OrdBagExt())
dbSetIndex(cFileTRB2 + OrdBagExt())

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
//ณ mv_par20 - Conceito        ?                                 ณ
//ณ mv_par21 - Media Geral     ?                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQuery := "SELECT DISTINCT JED.JED_NUMRA,  JEB.JEB_CODSIM, JEB.JEB_TIPO,   JEC.JEC_CODGAB, "
cQuery += "                JEB.JEB_DESSIM, JEB.JEB_PERIOD, JEB.JEB_ANOLET, JEC.JEC_PROVA, "
cQuery += "                JEC.JEC_CURVIG, JAH.JAH_DESC,   JEC.JEC_PERLET, JEC.JEC_HABILI, "
cQuery += "                JDK.JDK_DESC,   JEC.JEC_TURMA,  JAE.JAE_DESC,   JEC.JEC_DATA, "
cQuery += "                JBL.JBL_MATPRF "
cQuery += "            FROM " + RetSqlName("JEB") + " JEB "
cQuery += "      INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODSIM = JEB.JEB_CODSIM "
cQuery += "      INNER JOIN " + RetSqlName("JAH") + " JAH ON JAH.JAH_CODIGO = JEC.JEC_CURVIG "
cQuery += "      INNER JOIN " + RetSqlName("JBL") + " JBL ON JBL.JBL_CODCUR = JEC.JEC_CURVIG AND JBL.JBL_PERLET = JEC.JEC_PERLET AND JBL.JBL_HABILI = JEC.JEC_HABILI AND JBL.JBL_TURMA = JEC.JEC_TURMA "
cQuery += "      INNER JOIN " + RetSqlName("JED") + " JED ON JED.JED_CODSIM = JEB.JEB_CODSIM AND JED.JED_NUMPRO = JEC.JEC_PROVA "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK ON JDK.JDK_CODIGO = JEC.JEC_HABILI AND JDK.JDK_FILIAL = '" + xFilial("JDK") + "' AND JDK.D_E_L_E_T_ = ' ' "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JAE") + " JAE ON JAE.JAE_CODIGO = JEC.JEC_CODDIS AND JAE.JAE_FILIAL = '" + xFilial("JAE") + "' AND JAE.D_E_L_E_T_ = ' ' "
cQuery += " WHERE "
cQuery += "     JED.D_E_L_E_T_ = ' ' "
cQuery += " AND JEB.D_E_L_E_T_ = ' ' "
cQuery += " AND JEC.D_E_L_E_T_ = ' ' "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " AND JBL.D_E_L_E_T_ = ' ' "

cQuery += " AND JED.JED_FILIAL = '" + xFilial("JED") + "' "
cQuery += " AND JEB.JEB_FILIAL = '" + xFilial("JEB") + "' "
cQuery += " AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' "
cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += " AND JBL.JBL_FILIAL = '" + xFilial("JBL") + "' "

cQuery += " AND JEB.JEB_PERIOD = '" + SubStr(MV_PAR01,1,2) + "' "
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
cQuery += " ORDER BY JEB.JEB_CODSIM, JEC.JEC_PROVA, JEC.JEC_TURMA"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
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
	cQuery += "       JEE.JEE_NUMRA , JEE.JEE_CODQUE, JEE.JEE_RESPOS, JEA.JEA_PONTOS,"
	cQuery += "       JEA.JEA_PESO, JEA.JEA_RESPOS, JEA.JEA_ANULA "
	cQuery += " FROM " + RetSqlName("JEA") + " JEA INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODGAB = JEA.JEA_CODGAB INNER JOIN " + RetSqlName("JEE") + " JEE "
	cQuery += " ON JEE.JEE_CODSIM = JEC.JEC_CODSIM	AND JEE.JEE_NUMPRO = JEC.JEC_PROVA AND JEE.JEE_CODQUE = JEA.JEA_CODQUE WHERE JEC.JEC_CODSIM = '" + Query->JEB_CODSIM + "' AND "
	cQuery += " JEA.D_E_L_E_T_ = ' ' AND JEC.D_E_L_E_T_ = ' ' AND JEE.D_E_L_E_T_ = ' ' AND JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' AND "
	cQuery += " JEE.JEE_FILIAL = '" + xFilial("JEE") + "' AND JEE.JEE_NUMRA = '" + QUERY->JED_NUMRA + "' AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"
	cQuery += " ORDER BY JEC.JEC_CODSIM, JEC.JEC_PROVA, JEE.JEE_CODQUE, JEE.JEE_NUMRA"
	
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYRESP", .F., .T.)
	dbSelectArea("QUERYRESP")

	While !QUERYRESP->(EOF())

		cChave := QUERYRESP->JEC_CODSIM+QUERYRESP->JEC_PROVA
		While cChave == QUERYRESP->JEC_CODSIM+QUERYRESP->JEC_PROVA

			If QUERYRESP->JEA_ANULA == "1" //Questao anulada
	        	nAcertos += 1
		 	Else //Questao anulada
		        If QUERYRESP->JEE_RESPOS == QUERYRESP->JEA_RESPOS //ACERTOU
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
		TPRO->JEC_TURMA  := QUERY->JEC_TURMA
		TPRO->JEC_DATA   := StoD(QUERY->JEC_DATA)
		TPRO->JEB_TIPO   := QUERY->JEB_TIPO
	 	TPRO->NPERACERTO := (nAcertos / nTotSim) * 100
		TPRO->nTotSimu   := nTotSim
		TPRO->nAcerto    := nAcertos
		TPRO->nCoeficien := aCoefi[Len(aCoefi)][2]
		MsUnlock()
		nAcertos := 0
	End
	QUERYRESP->(dbCloseArea())

	QUERY->(DbSkip())
End

DbSelectArea("TPRO")
DbSetOrder(2)
dbGoTop()

cChave := TPRO->JEB_CODSIM + TPRO->JEC_PROVA
While !EOF()
	While !EOF() .AND. cChave == TPRO->JEB_CODSIM + TPRO->JEC_PROVA //Montar array para calcular a media e o desvio padrao
	    aadd(aNotas,TPRO->nAcerto)
		dbSkip()
	End

	aResult := QA_CalcDV(aNotas) // funcao para calcular a media e o desvio padrao. Retorno {media, desvio padrao}

	If MV_PAR21 > 0
		aResult[1] := MV_PAR21
	Endif
	aArea := TPRO->(GetArea())

	DbSelectArea("TPRO")
	dbGoTop()
	dbSeek(cChave)
	While !EOF() .AND. cChave == TPRO->JEB_CODSIM + TPRO->JEC_PROVA// gravar no TPRO->conceito o conceito do aluno de acordo com sua nota.
	    Reclock("TPRO",.F.)
	    TPRO->cConceito := Conceito(aResult[1]+aResult[2], aResult[2], TPRO->nAcerto)
	    MsUnlock()
		dbSkip()
	End
	
	TPRO->(RestArea(aArea))
	cChave := TPRO->JEB_CODSIM + TPRO->JEC_PROVA
	aNotas := {}
End

dbSelectArea("TPRO")
dbGoTop()
While !Eof()

   		IF MV_PAR20 == 3 //D e E
   			If !(TPRO->cConceito == "D" .OR. TPRO->cConceito == "E")
		    Reclock("TPRO",.F.,.T.)
		    dbDelete()
		    MsUnlock()
   			Endif
   		ElseIF MV_PAR20 == 2 //B e C
   			If !(TPRO->cConceito == "B" .OR. TPRO->cConceito == "C")
		    Reclock("TPRO",.F.,.T.)
		    dbDelete()
		    MsUnlock()
   			Endif
   		ElseIF MV_PAR20 == 1 //A
   			If TPRO->cConceito <> "A"
		    Reclock("TPRO",.F.,.T.)
		    dbDelete()
		    MsUnlock()
   			Endif
   		Endif
    dbSkip()
End

QUERY->(dbCloseArea())

A75Print()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR0751  บ Autor ณ Alessandro Eric    บ Data ณ  24/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressใo do relat๓rio.                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function A75Print()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de boletim do aluno no simulado "
Local cDesc3         := STR0003 //"com os parametros informados pelo usuario."
Local cPict          := ""
Local titulo       := STR0004 //"RELAวรO DE ACERTOS NO SIMULADO"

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
Private nomeprog         := "ACAR075" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 2}
Private nLastKey        := 0
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ACAR075" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := ""

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	TPRO->(DbCloseArea())
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	TPRO->(DbCloseArea())
   Return
Endif

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
TPRO->(DbCloseArea())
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
Local cChave    := ""
Local cMens     := ""
Local nAlunos   := 0
Local aConceito := {}
Local aNotas    := {}

aadd(aConceito,0)
aadd(aConceito,0)
aadd(aConceito,0)
aadd(aConceito,0)
aadd(aConceito,0)
SetRegua(TPRO->(RecCount()))
dbSelectArea("TPRO")
dbSetOrder(1)
dbGoTop()
cChave := TPRO->JEB_CODSIM+TPRO->JEC_PROVA+TPRO->JEC_TURMA
While !Eof()
	aNotas := {}	
	If lAbortPrint
		@nLin,00 PSAY STR0005 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	If cChave <> TPRO->JEB_CODSIM+TPRO->JEC_PROVA+TPRO->JEC_TURMA // mudou de aluno
		cChave := TPRO->JEB_CODSIM+TPRO->JEC_PROVA+TPRO->JEC_TURMA
		nLin := 55
	Endif
	If nLin > 54
		Titulo := STR0006
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 6
		nLin += 1
		@ nLin,000 PSAY replicate("_",limite)
		nLin += 1
		@ nLin,000 PSAY STR0009 + TPRO->JEC_TURMA + "                          Qtde de Quest๕es: " + allTrim(STR(TPRO->nTotSimu)) + "                         Data da Prova: " + dtoc(TPRO->JEC_DATA) //"Turma: "
		nLin += 1
		@ nLin,000 PSAY replicate("_",limite)
        If MV_PAR20 == 1
        	cMens := STR0010 //"Letra A"
        ElseIf MV_PAR20 == 2
        	cMens := STR0011 //"Letra B e C"
        ElseIf MV_PAR20 == 3
        	cMens := STR0012 //"Letra D e E"
        ElseIF MV_PAR20 == 4
        	cMens := STR0013 //"Todas as Letras"
        Endif
		nLin += 1
		@ nLin,000 PSAY STR0014 + cMens //"Conceito Selecionado: "
		nLin += 1
		@ nLin,000 PSAY replicate("_",limite)
		nLin += 2
//		               0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
//                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		@nLin,00 PSAY STR0015 //"Matrํcula        Nome                                      Acertos    Percentual   Conc.     Coef."
		nLin += 2
		@ nLin, 000 PSAY replicate("_",limite)
		nLin += 1
	Endif

	While !EOF() .AND. cChave == TPRO->JEB_CODSIM+TPRO->JEC_PROVA+TPRO->JEC_TURMA
		If nLin > 54
			Titulo := STR0006 + TPRO->JEB_CODSIM + STR0007 + TPRO->JEC_PROVA + STR0008 + TPRO->JEB_PERIOD + "/" + TPRO->JEB_ANOLET //"RELAวรO DE ACERTOS DO SIMULADO Nบ "###" PROVA "###" DE "
			@ nLin, 000 PSAY replicate("_",limite)
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 6
			nLin += 1
			@ nLin,000 PSAY replicate("_",limite)
			nLin += 1
			@ nLin,000 PSAY STR0009 + TPRO->JEC_TURMA + "                          Qtde de Quest๕es: " + allTrim(STR(TPRO->nTotSimu)) + "                         Data da Prova: " + dtoc(TPRO->JEC_DATA) //"Turma: "
			nLin += 1
			@ nLin,000 PSAY replicate("_",limite)
	        If MV_PAR20 == 1
	        	cMens := STR0010 //"Letra A"
	        ElseIf MV_PAR20 == 2
	        	cMens := STR0011 //"Letra B e C"
	        ElseIf MV_PAR20 == 3
	        	cMens := STR0012 //"Letra D e E"
	        ElseIF MV_PAR20 == 4
	        	cMens := STR0013 //"Todas as Letras"
	        Endif
			nLin += 1
			@ nLin,000 PSAY STR0014 + cMens //"Conceito Selecionado: "
			nLin += 1
			@ nLin,000 PSAY replicate("_",limite)
			nLin += 2
	//		               0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
	//                     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
			@nLin,00 PSAY STR0015 //"Matrํcula        Nome                                      Acertos    Percentual   Conc.     Coef."
			nLin += 2
			@ nLin, 000 PSAY replicate("_",limite)
			nLin += 1
			Endif
		@ nLin,000 PSAY TPRO->JED_NUMRA
		@ nLin,017 PSAY SUBSTR(POSICIONE("JA2",1,xFilial("JA2")+TPRO->JED_NUMRA,"JA2_NOME"),1,35)
		@ nLin,059 PSAY TPRO->NACERTO
		@ nLin,069 PSAY Transform(TPRO->NPERACERTO, "@E 999.99") + "%"
		@ nLin,083 PSAY TPRO->cCONCEITO
		@ nLin,091 PSAY Transform(TPRO->nCoeficien, "@E 999.99")
		nLin += 1
		nAlunos += 1
		If TPRO->cCONCEITO == "A"
			aConceito[1] += 1
		ELSEIF TPRO->cCONCEITO == "B"
			aConceito[2] += 1
		ELSEIF TPRO->cCONCEITO == "C"
			aConceito[3] += 1
		ELSEIF TPRO->cCONCEITO == "D"
			aConceito[4] += 1
		ELSEIF TPRO->cCONCEITO == "E"
			aConceito[5] += 1
		ENDIF
		cMens := TPRO->JEB_CODSIM + STR0007 + TPRO->JEC_PROVA //" Prova "
		IncRegua()	
	    aadd(aNotas,TPRO->nAcerto)

	
		dbSkip()
	End

	aResult := QA_CalcDV(aNotas) // funcao para calcular a media e o desvio padrao. Retorno {media, desvio padrao}

	If MV_PAR21 > 0
		aResult[1] := MV_PAR21
	Endif
	
//                  0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
//                  01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	nLin += 2
	@ nLin,000 PSAY STR0016 + cMens + " " + Str(nAlunos) //"TOTAL DE ALUNOS DO SIMULADO "
	nLin += 2
	@ nLin,000 PSAY STR0041 +          "   A  " + AllTrim(Str(aConceito[1])) + "     " + Transform((aConceito[1] / nAlunos) * 100, "@E 999.99") + "%" + IF(Len(str((aConceito[1] / nAlunos) * 100))==3,space(7),space(10)) + ImprimeCon("A",aResult[1] + aResult[2],aResult[2] ) // TOTAIS POR CONCEITO
	nLin += 1
	@ nLin,000 PSAY "                      B  " + AllTrim(Str(aConceito[2])) + "     " + Transform((aConceito[2] / nAlunos) * 100, "@E 999.99") + "%" + IF(Len(str((aConceito[2] / nAlunos) * 100))==3,space(7),space(10)) + ImprimeCon("B",aResult[1] + aResult[2],aResult[2] ) 
	nLin += 1                                                                                                                                                                                                  
	@ nLin,000 PSAY "                      C  " + AllTrim(Str(aConceito[3])) + "     " + Transform((aConceito[3] / nAlunos) * 100, "@E 999.99") + "%" + IF(Len(str((aConceito[3] / nAlunos) * 100))==3,space(7),space(10)) + ImprimeCon("C",aResult[1] + aResult[2],aResult[2] )
	nLin += 1
	@ nLin,000 PSAY "                      D  " + AllTrim(Str(aConceito[4])) + "     " + Transform((aConceito[4] / nAlunos) * 100, "@E 999.99") + "%" + IF(Len(str((aConceito[4] / nAlunos) * 100))==3,space(7),space(10)) + ImprimeCon("D",aResult[1] + aResult[2],aResult[2] ) 
	nLin += 1
	@ nLin,000 PSAY "                      E  " + AllTrim(Str(aConceito[5])) + "     " + Transform((aConceito[5] / nAlunos) * 100, "@E 999.99") + "%" + IF(Len(str((aConceito[5] / nAlunos) * 100))==3,space(7),space(10)) + ImprimeCon("E",aResult[1] + aResult[2],aResult[2] ) 
	nLin += 1
	
	//Imprimir totais por conceito
	nLin += 2
    
    @ nLin,000 PSAY STR0017 + Transform(aResult[1] + aResult[2], "@E 999.99") + STR0018 + Transform(aResult[2] * aResult[2], "@E 999.99") + STR0019 + Transform(aResult[2], "@E 999.99") //"MษDIA GERAL: "###"       VARIANCIA: "###"       DESVIO: "
	nLin += 1
	nAlunos := 0
	aConceito[1] := 0
	aConceito[2] := 0
	aConceito[3] := 0
	aConceito[4] := 0
	aConceito[5] := 0
	DbSelectArea("TPRO")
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
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ CONCEITO บ Autor ณ Fernando Fonseca   บ Data ณ  28/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao que retorna uma string contendo a mensagem de um    บฑฑ
ฑฑบ          ณ determinado conceito passado como parametro.			      บฑฑ
ฑฑบ          ณ                     										  บฑฑ
ฑฑบ  		 ณ								                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ cConceito := Conceito(nMedia, nDesvio, nNota)              บฑฑ
ฑฑฬฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤนฑฑ
ฑฑบParametrosณ cConceito = Tipo de Conceito							      บฑฑ
ฑฑบ			 ณ nMediaGeral = Media geral dos alunos no simulado           บฑฑ
ฑฑบ          ณ nDesvio = Desvio padrใo das notas no simulado              บฑฑ
ฑฑบ          ณ cMens = Mensagem de Retorno da Funcao					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ImprimeCon(cConceito,nMediaGeral, nDesvio)

Local cMens :=""
Local nFormula :=0
Local nCalcDesvio:=0

Do Case 

	Case cConceito == "A"   
        
    	nFormula:= (nMediaGeral + nDesvio) //Media Geral + Desvio Padrao
		
		If nFormula >0 
			cMens:= STR0042 + Transform(nFormula, "@E 999.99")  //"Acima de  : "
		else
			cMens:= STR0043 //"Nใo se Aplica"	
        EndIf            
        
    Case cConceito == "B"

    	nCalcDesvio:= 0.5 * nDesvio

    	nformula:= (nMediaGeral)  + ncalcDesvio //Media Geral + 0,5 Desvio Padrao 	
    
		If nCalcDesvio >0 
			cMens:= STR0042 + Transform(nFormula, "@E 999.99")   //"Acima de  : " 
		else
			cMens:= STR0043 //"Nใo se Aplica"
	    EndIf          

		    
    Case cConceito == "C"    
         
        nCalcDesvio:= 0.5 * nDesvio
        
		nFormula:=(nMediaGeral) - nCalcDesvio //Media Geral - 0,5 Desvio Padrao

       	If nCalcDesvio >0 
			cMens:= STR0042 + Transform(nFormula, "@E 999.99")    //"Acima de  : "
		else
			cMens:= STR0043 //"Nใo se Aplica"
        EndIf          
		
    Case cConceito == "D"
        
		nCalcDesvio := nDesvio
		nFormula:= nMediaGeral - nDesvio //Media Geral - Desvio Padrao

       	If nCalcDesvio >0 
			cMens:= STR0042 + Transform(nFormula, "@E 999.99")    //"Acima de  : "
		else
			cMens:= STR0043 //"Nใo se Aplica"
        EndIf            
        
    Case cConceito == "E"
	
		nCalcDesvio := nDesvio
		nFormula:= nMediaGeral- nDesvio //Media Geral - Desvio Padrao

       	If nCalcDesvio >0 
			cMens:= STR0042 + Transform(nFormula, "@E 999.99")    //"Acima de  : "
		else
			cMens:= STR0043 //"Nใo se Aplica"
        EndIf              

End Case  

return cMens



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
PutSx1(cPerg,"01",STR0020," "," ","mv_ch0","C",					 06,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par01") //"Periodo do Ano/Ano Letivo ?"
PutSx1(cPerg,"02",STR0021," "," ","mv_ch1","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JEB')"                      ,"JEB" ,     ,,"mv_par02") //"Simulado de?"
PutSx1(cPerg,"03",STR0022," "," ","mv_ch2","C",					 06,0,0,"G","'Z' $ MV_PAR03 .OR. ExistCpo('JEB')"               ,"JEB" ,     ,,"mv_par03") //"Simulado ate ?"
PutSx1(cPerg,"04",STR0023," "," ","mv_ch3","C",					 02,0,0,"G",""                                                  ,""    ,     ,,"mv_par04") //"Prova de ?"
PutSx1(cPerg,"05",STR0024," "," ","mv_ch4","C",					 02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par05") //"Prova ate ?"
PutSx1(cPerg,"06",STR0025," "," ","mv_ch5","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"                      ,"JAF" ,     ,,"mv_par06") //"Curso Padrao de ?"
PutSx1(cPerg,"07",STR0026," "," ","mv_ch6","C",					 06,0,0,"G","'Z' $ MV_PAR07 .OR. ExistCpo('JAF')"               ,"JAF" ,     ,,"mv_par07") //"Curso Padrao ate ?"
PutSx1(cPerg,"08",STR0027," "," ","mv_ch7","C",TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .OR. ExistCpo('JAH')"                      ,"JAH" ,"015",,"mv_par08") //"Curso Vigente de ?"
PutSx1(cPerg,"09",STR0028," "," ","mv_ch8","C",TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ MV_PAR09 .OR. ExistCpo('JAH')"               ,"JAH" ,"015",,"mv_par09") //"Curso Vigente ate ?"
PutSx1(cPerg,"10",STR0029," "," ","mv_ch9","C",					 02,0,0,"G",""                                                  ,""    ,     ,,"mv_par10") //"Periodo Letivo de ?"
PutSx1(cPerg,"11",STR0030," "," ","mv_cha","C",					 02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par11") //"Periodo Letivo ate ?"
PutSx1(cPerg,"12",STR0031," "," ","mv_chb","C",					 06,0,0,"G","Vazio().Or. ExistCpo('JDK')"                       ,"J50" ,     ,,"mv_par12") //"Habilitacao de ?"
PutSx1(cPerg,"13",STR0032," "," ","mv_chc","C",					 06,0,0,"G","'Z' $ MV_PAR13 .OR. ExistCpo('JDK')"               ,"J50" ,     ,,"mv_par13") //"Habilitacao ate ?"
PutSx1(cPerg,"14",STR0033," "," ","mv_chd","C",TamSX3("JBO_TURMA")[1] ,0,0,"G",""                                                  ,""    ,"016",,"mv_par14") //"Turma de ?"
PutSx1(cPerg,"15",STR0034," "," ","mv_che","C",TamSX3("JBO_TURMA")[1] ,0,0,"G","naovazio()"                                        ,""    ,"016",,"mv_par15") //"Turma ate ?"
PutSx1(cPerg,"16",STR0035," "," ","mv_chf","C",					 03,0,0,"G","Vazio() .OR. ExistCpo('SX5','F5'+MV_PAR16)"        ,"F5"  ,     ,,"mv_par16") //"Turno de ?"
PutSx1(cPerg,"17",STR0036," "," ","mv_chg","C",					 03,0,0,"G","'Z' $ MV_PAR17 .OR. ExistCpo('SX5','F5'+MV_PAR17)" ,"F5"  ,     ,,"mv_par17") //"Turno ate ?"
PutSx1(cPerg,"18",STR0037," "," ","mv_chh","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"                      ,"JA3" ,     ,,"mv_par18") //"Unidade de ?"
PutSx1(cPerg,"19",STR0038," "," ","mv_chi","C",					 06,0,0,"G","'Z' $ MV_PAR19 .OR. ExistCpo('JA3')"               ,"JA3" ,     ,,"mv_par19") //"Unidade ate ?"
PutSx1(cPerg,"20",STR0039," "," ","mv_chj","N",					 01,0,0,"C","(MV_PAR20 > 0 .AND. MV_PAR20 < 5)"                 ,""    ,     ,  ,"mv_par20","1=A","","",,"2=B e C","","","3=D e E","","","4=Todos","","") //"Conceito ?"
PutSx1(cPerg,"21",STR0040," "," ","mv_chk","N",					 06,2,0,"G","(MV_PAR21 > 0 .OR. MV_PAR21 == 0)"                 ,""    ,     ,,"mv_par21") //"Media Geral ?"
Return
