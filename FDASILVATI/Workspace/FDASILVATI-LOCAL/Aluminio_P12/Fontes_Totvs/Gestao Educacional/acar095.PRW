#INCLUDE "ACAR095.ch"
#include  	"Protheus.ch"
#Include 	"TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR095  บ Autor ณ Alessandro Eric    บ Data ณ  24/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio de rela็ใo de acertos por disciplina.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR095
Local cQuery  := ""
Local nAcertos := 0
Local cChave  := ""
Local nAnuladas := 0
Local aStru         := {}
Private nTotSim := 0
Private aResult  := {}
Private cPerg        := "ACR095"

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf

AADD(aStru,{ "JEB_CODSIM", "C",TamSx3("JEB_CODSIM")[1],0})
AADD(aStru,{ "JEB_DESSIM", "C",TamSx3("JEB_DESSIM")[1],0})
AADD(aStru,{ "JEB_PERIOD", "C",TamSx3("JEB_PERIOD") [1],0})
AADD(aStru,{ "JEB_ANOLET", "C",TamSx3("JEB_ANOLET") [1],0})
AADD(aStru,{ "JEC_PROVA" , "C",TamSx3("JEC_PROVA") [1],0})
AADD(aStru,{ "JEC_CURVIG", "C",TamSx3("JEC_CURVIG")[1],0})
AADD(aStru,{ "JAH_DESC"  , "C",TamSx3("JAH_DESC")  [1],0})
AADD(aStru,{ "JEC_PERLET", "C",TamSx3("JEC_PERLET")[1],0})
AADD(aStru,{ "JEC_HABILI", "C",TamSx3("JEC_HABILI")[1],0})
AADD(aStru,{ "JDK_DESC"  , "C",TamSx3("JDK_DESC")  [1],0})
AADD(aStru,{ "JEC_TURMA" , "C",TamSx3("JEC_TURMA") [1],0})
AADD(aStru,{ "JEA_CODDIS", "C",TamSx3("JEA_CODDIS")[1],0})
AADD(aStru,{ "JED_NUMRA" , "C",TamSx3("JED_NUMRA") [1],0})
AADD(aStru,{ "JBL_MATPRF", "C",TamSx3("JBL_MATPRF") [1],0})
AADD(aStru,{ "JEC_DATA"  , "D",08,0})
AADD(aStru,{ "nAnuladas" , "N",03,0})
AADD(aStru,{ "TOTQUEST"  , "N",03,0})
AADD(aStru,{ "Percen"    , "N",06,2})
AADD(aStru,{ "nAcertos"  , "N",03,0})
AADD(aStru,{ "nTotSimu"  , "N",03,0})
cFileTRB1 := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cFileTRB1,"TSA1",.F.,.F.)


IndRegua("TSA1",cFileTRB1,"JEB_CODSIM+JED_NUMRA",,,STR0001) //"Indexando Arquivo de Trabalho"
dbClearIndex()

cFileTRB2 := CriaTrab(aStru,.T.)
IndRegua("TSA1",cFileTRB2,"JEB_CODSIM+JEC_PROVA+JEA_CODDIS",,,STR0001) //"Indexando Arquivo de Trabalho"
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
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


cQuery := "SELECT DISTINCT JEB.JEB_CODSIM, JEC.JEC_CODGAB, JEB.JEB_DESSIM, JEB.JEB_PERIOD, "
cQuery += "                JEB.JEB_ANOLET, JEC.JEC_PROVA , JEC.JEC_CURVIG, JAH.JAH_DESC, "
cQuery += "                JEC.JEC_PERLET, JEC.JEC_HABILI, JDK.JDK_DESC,   JEC.JEC_TURMA, "
cQuery += "                JEC.JEC_CODDIS, JAE.JAE_DESC,   JEC.JEC_DATA,   JBL.JBL_MATPRF " 
cQuery += "            FROM " + RetSqlName("JEB") + " JEB "
cQuery += "      INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODSIM = JEB.JEB_CODSIM "
cQuery += "      INNER JOIN " + RetSqlName("JAH") + " JAH ON JAH.JAH_CODIGO = JEC.JEC_CURVIG "
cQuery += "      INNER JOIN " + RetSqlName("JBL") + " JBL ON JBL.JBL_CODCUR = JEC.JEC_CURVIG AND JBL.JBL_PERLET = JEC.JEC_PERLET AND JBL.JBL_HABILI = JEC.JEC_HABILI AND JBL.JBL_TURMA = JEC.JEC_TURMA "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK ON JDK.JDK_CODIGO = JEC.JEC_HABILI AND JDK.JDK_FILIAL = '" + xFilial("JDK") + "' AND JDK.D_E_L_E_T_ = ' ' "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JAE") + " JAE ON JAE.JAE_CODIGO = JEC.JEC_CODDIS AND JAE.JAE_FILIAL = '" + xFilial("JAE") + "' AND JAE.D_E_L_E_T_ = ' ' "
cQuery += " WHERE "
cQuery += "     JEB.D_E_L_E_T_ = ' ' "
cQuery += " AND JEC.D_E_L_E_T_ = ' ' "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " AND JBL.D_E_L_E_T_ = ' ' "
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
cQuery += " ORDER BY JEB.JEB_CODSIM "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
dbSelectArea("QUERY")


While !QUERY->(EOF())

	cQuery := "SELECT COUNT(*) AS TOTQUEST FROM " + RetSqlName("JEA") + " JEA "
	cQuery += " WHERE JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND "
	cQuery += " D_E_L_E_T_ = ' ' AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"

	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYSIMU", .F., .T.)
	dbSelectArea("QUERYSIMU") //Total de quest๕es do Simulado
	nTotSim := QUERYSIMU->TOTQUEST
	QUERYSIMU->(dbCloseArea())
	dbSelectArea("QUERY")
	
	cQuery := "SELECT DISTINCT JED.JED_NUMRA FROM " + RetSqlName("JED") + " JED WHERE JED.JED_FILIAL = '" + xFilial("JED") + "' AND D_E_L_E_T_ = ' ' " 
	cQuery += " AND JED.JED_CODSIM = '" + Query->JEB_CODSIM + "' AND JED.JED_NUMPRO = '" + Query->JEC_PROVA + "' AND JED.JED_FALTA = '2'"

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYALU", .F., .T.)
	dbSelectArea("QUERYALU")

	While !QUERYALU->(EOF())

		cQuery := "SELECT JEA.JEA_CODGAB, JEA.JEA_CODDIS, JEC.JEC_CODSIM, JEC.JEC_PROVA, "
		cQuery += "       JEE.JEE_NUMRA , JEE.JEE_CODQUE, JEE.JEE_RESPOS, JEA.JEA_PONTOS, "
		cQuery += "       JEA.JEA_PESO  , JEA.JEA_RESPOS, JEA.JEA_ANULA "
		cQuery += "       FROM " + RetSqlName("JEA") + " JEA "
		cQuery += " INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODGAB = JEA.JEA_CODGAB "
		cQuery += " INNER JOIN " + RetSqlName("JEE") + " JEE ON JEE.JEE_CODSIM = JEC.JEC_CODSIM	AND JEE.JEE_NUMPRO = JEC.JEC_PROVA AND JEE.JEE_CODQUE = JEA.JEA_CODQUE "
		cQuery += " WHERE JEC.JEC_CODSIM = '" + Query->JEB_CODSIM + "' AND "
		cQuery += " JEA.D_E_L_E_T_ = ' ' AND JEC.D_E_L_E_T_ = ' ' AND JEE.D_E_L_E_T_ = ' ' AND JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' AND "
		cQuery += " JEE.JEE_FILIAL = '" + xFilial("JEE") + "' AND JEE.JEE_NUMRA = '" + QUERYALU->JED_NUMRA + "' AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"
		cQuery += " ORDER BY JEA.JEA_CODDIS, JEC.JEC_CODSIM, JEC.JEC_PROVA, JEE.JEE_CODQUE, JEE.JEE_NUMRA"
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYRESP", .F., .T.)
		dbSelectArea("QUERYRESP")

		While !QUERYRESP->(EOF()) 

			cQuery := "SELECT COUNT(*) AS TOTQUEST FROM " + RetSqlName("JEA") + " JEA "
			cQuery += " WHERE JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND JEA.JEA_CODDIS = '" + QUERYRESP->JEA_CODDIS  + "' AND "
			cQuery += " D_E_L_E_T_ = ' ' AND JEA.JEA_CODGAB = '" + QUERY->JEC_CODGAB + "'"

			cQuery := ChangeQuery(cQuery)
			
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYQUES", .F., .T.)
			dbSelectArea("QUERYQUES") //Total de quest๕es na disciplina
	
			cChave := QUERYRESP->JEA_CODDIS
			While cChave == QUERYRESP->JEA_CODDIS
			
				If QUERYRESP->JEA_ANULA == "2" //Questao Valida
			        If QUERYRESP->JEE_RESPOS == QUERYRESP->JEA_RESPOS //ACERTOU
			        	nAcertos += 1
			        Endif
			 	Else //Questao anulada
			 		nAnuladas += 1
			 		nAcertos  += 1
			 	Endif
   				QUERYRESP->(DbSkip())
   			End
   			RecLock("TSA1",.T.)
			TSA1->JEB_CODSIM := QUERY->JEB_CODSIM
			TSA1->JEB_DESSIM := QUERY->JEB_DESSIM
			TSA1->JEB_PERIOD := QUERY->JEB_PERIOD
			TSA1->JEB_ANOLET := QUERY->JEB_ANOLET
			TSA1->JEC_PROVA  := QUERY->JEC_PROVA
			TSA1->JEC_CURVIG := QUERY->JEC_CURVIG
			TSA1->JAH_DESC   := QUERY->JAH_DESC
			TSA1->JEC_PERLET := QUERY->JEC_PERLET
			TSA1->JEC_HABILI := QUERY->JEC_HABILI
			TSA1->JDK_DESC   := QUERY->JDK_DESC
			TSA1->JEC_TURMA  := QUERY->JEC_TURMA
			TSA1->JBL_MATPRF := QUERY->JBL_MATPRF
			TSA1->JEA_CODDIS := cChave
			TSA1->JED_NUMRA  := QUERYALU->JED_NUMRA
			TSA1->JEC_DATA   := StoD(QUERY->JEC_DATA)
			TSA1->NANULADAS  := nAnuladas
			TSA1->TOTQUEST   := QUERYQUES->TOTQUEST
			TSA1->PERCEN     := (nAcertos/QUERYQUES->TOTQUEST)*100
			TSA1->NACERTOS   := nAcertos
			TSA1->nTotSimu   := nTotSim
			MsUnlock()
			nAcertos := 0
			nAnuladas := 0
			QUERYQUES->(dbCloseArea())		
		End
		QUERYRESP->(dbCloseArea())
		QUERYALU->(dbSkip())
	End
	QUERY->(DbSkip())
	QUERYALU->(dbCloseArea())
End
QUERY->(dbCloseArea())

A095Print()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA095Print บ Autor ณ Alessandro Eric    บ Data ณ  24/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressใo do relat๓rio.                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function A095Print
Local cDesc1         := STR0002 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0003 //"de acertos por disciplina de acordo "
Local cDesc3         := STR0004 //"com os parametros informados pelo usuario."
Local cPict          := ""


Local imprime      := .T.
Local aOrd := {}

Local nLin         := 80
Private titulo       := STR0005 //"RELACAO DE ACERTOS POR DISCIPLINA"

Private Cabec1       := ""
Private Cabec2       := ""
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 132
Private tamanho          := "M"
Private nomeprog         := "ACAR095" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
//Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 0}
Private nLastKey        := 0
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ACAR095" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := ""

//wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho)

If nLastKey == 27
	TSA1->(DbCloseArea())
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	TSA1->(DbCloseArea())
   Return
Endif

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
TSA1->(DbCloseArea())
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
Local cChaveAlu := ""
Private cChave := ""

SetRegua(TSA1->(RecCount()) * 2)
dbSelectArea("JAE")
dbSelectArea("JA2")
dbSelectArea("TSA1")
dbGoTop()
cChave := TSA1->JEB_CODSIM + TSA1->JEC_PROVA
While !Eof()
	
	If lAbortPrint
		@nLin,00 PSAY STR0006 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	If cChave <> TSA1->(JEB_CODSIM+JEC_PROVA)
		AcarResumo(nLin,.F.)
		cChave := TSA1->(JEB_CODSIM+JEC_PROVA)
		nLin := 55
	Endif
	If nLin > 54
//		@ nLin, 000 PSAY replicate("_",limite)
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 6
		nLin += 1
		@nLin,00 PSAY STR0007 + TSA1->JEB_CODSIM + " - " + TSA1->JEB_DESSIM + space(90 - Len(STR0007 + TSA1->JEB_CODSIM + " - " + TSA1->JEB_DESSIM)) + STR0008 +  TSA1->JEC_PROVA //"Simulado      "###"Simulado      "###" Prova     "
		nLin += 1
		@nLin,00 PSAY STR0009 + TSA1->JEB_PERIOD + "/" + TSA1->JEB_ANOLET //"Periodo       "
		nLin += 1
		@nLin,00 PSAY STR0010 + TSA1->JEC_CURVIG + " - " + TSA1->JAH_DESC + space(90 - Len(STR0010 + TSA1->JEC_CURVIG + " - " + TSA1->JAH_DESC)) + STR0011 +  TSA1->JEC_PERLET //"Curso Vigente "###"Curso Vigente "###" Periodo Letivo   "
		nLin += 1
		@nLin,00 PSAY STR0012 + TSA1->JEC_HABILI + " - " + TSA1->JDK_DESC + space(90 - Len(STR0012 + TSA1->JEC_HABILI + " - " + TSA1->JDK_DESC)) + " Turma " +  TSA1->JEC_TURMA //"Habilitacao   "###"Habilitacao   "
		nLin += 1
		@nLin,00 PSAY STR0013 + DtoC(TSA1->JEC_DATA) + Space(90 - Len(STR0013) - 8) + STR0014 +  STR(TSA1->NTOTSIMU) //"Data da Prova "###"Data da Prova "###" Numero de Questoes "
		nLin += 1
		@ nLin, 000 PSAY replicate("_",limite)
		nLin += 1
		@nLin,00 PSAY STR0015 //"Disciplina                                                  Total de  Total de Questoes   Acertos    % Acertos"
		nLin += 1
		@nLin,00 PSAY "                                                            Questoes      Anuladas"
		nLin += 1
	Endif
	cChaveAlu := TSA1->JED_NUMRA
	@nLin,00 PSAY STR0016 + TSA1->JED_NUMRA + " - " + POSICIONE("JA2",1,xFilial("JA2")+TSA1->JED_NUMRA,"JA2_NOME") //"Aluno "
	nLin += 1
	While !EOF() .AND. cChaveAlu == TSA1->JED_NUMRA .AND. cChave == TSA1->(JEB_CODSIM+JEC_PROVA)
		
		If nLin > 54
			@ nLin, 000 PSAY replicate("_",limite)
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 6
			nLin += 1
			@nLin,00 PSAY STR0007 + TSA1->JEB_CODSIM + " - " + TSA1->JEB_DESSIM + space(80 - Len(STR0007 + TSA1->JEB_CODSIM + " - " + TSA1->JEB_DESSIM)) + STR0008 +  TSA1->JEC_PROVA //"Simulado      "###"Simulado      "###" Prova     "
			nLin += 1
			@nLin,00 PSAY STR0009 + TSA1->JEB_PERIOD + "/" + TSA1->JEB_ANOLET //"Periodo       "
			nLin += 1
			@nLin,00 PSAY STR0010 + TSA1->JEC_CURVIG + " - " + TSA1->JAH_DESC + space(80 - Len(STR0010 + TSA1->JEC_CURVIG + " - " + TSA1->JAH_DESC)) + STR0011 +  TSA1->JEC_PERLET //"Curso Vigente "###"Curso Vigente "###" Periodo Letivo   "
			nLin += 1
			@nLin,00 PSAY STR0012 + TSA1->JEC_HABILI + " - " + TSA1->JDK_DESC + space(80 - Len(STR0012 + TSA1->JEC_HABILI + " - " + TSA1->JDK_DESC)) + STR0017 +  TSA1->JEC_TURMA //"Habilitacao   "###"Habilitacao   "###" Turma "
			nLin += 1
			@nLin,00 PSAY STR0013 + DtoC(TSA1->JEC_DATA) + Space(80 - Len(STR0013) - 8) + STR0014 +  STR(TSA1->TOTQUEST) //"Data da Prova "###"Data da Prova "###" Numero de Questoes "
			nLin += 1
			@ nLin, 000 PSAY replicate("_",limite)
			nLin += 1
			//				         0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
			//        		         01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
			
			@nLin,00 PSAY STR0015 //"Disciplina                                                  Total de  Total de Questoes   Acertos    % Acertos"
			nLin += 1
			@nLin,00 PSAY STR0038 //"                                                            Questoes      Anuladas"
			nLin += 1
		Endif
		
		@ nLin,000 PSAY TSA1->JEA_CODDIS + " - " + Substr(POSICIONE("JAE",1,xFilial("JAE")+TSA1->JEA_CODDIS,"JAE->JAE_DESC"),1,40)
		@ nLin,065 PSAY TransForm(TSA1->TOTQUEST ,"@E 999")
		@ nLin,084 PSAY TransForm(TSA1->NANULADAS,"@E 999")
		@ nLin,094 PSAY TransForm(TSA1->NACERTOS ,"@E 999")
		@ nLin,103 PSAY TransForm(TSA1->PERCEN   ,"@E 999.99")
		nLin += 1
		IncRegua()	
		dbSkip()
	End
	nLin += 2
End

DbSelectArea("TSA1")
DbGoTop()

IF !TSA1->(EOF())
	AcarResumo(nLin,.F.)
	AcarResumo(nLin,.T.)  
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณAcarResumoบ Autor ณ Alessandro Eric    บ Data ณ  30/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Auxiliar para impressใo do rodap้ do relat๓rio.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GE                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function AcarResumo(nLin,lFim)
Local cChaveAux := ""
Local nTotAcertos := 0
Local nPerAcertos := 0
Local nAlunos := 0
Local nQuestoes := 0
LOCAL aArea := TSA1->(GetArea())
Local aTotal := {}
Local i := 0
Local cDisci := ""

If lFim //Total Geral
	TSA1->(dbGoTop())
	TSA1->(dbSetOrder(2))
	
	Cabec(Titulo + STR0039,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)//" - Total Geral"
	nLin := 7

	@nLin,00 PSAY STR0040 //"Simula Pr. Disciplina                                            Tot. Acertos   % Acertos Geral     Professor"
	nLin += 1
	
	While TSA1->(!EOF())	
		
		cChaveAux := TSA1->(JEB_CODSIM+JEC_PROVA+JEA_CODDIS)
		
		While TSA1->(!EOF()) .AND. TSA1->(JEB_CODSIM+JEC_PROVA+JEA_CODDIS) == cChaveAux
			nTotAcertos += TSA1->NACERTOS
			nAlunos     += 1
			nQuestoes   += TSA1->TOTQUEST
			TSA1->(DbSkip())
		End
		TSA1->(DbSkip(-1))

		nPerAcertos := (nTotAcertos / nQuestoes) * 100

		Aadd(aTotal, { TSA1->JEB_CODSIM, TSA1->JEC_PROVA, TSA1->JEA_CODDIS, nTotAcertos, nPerAcertos, TSA1->JBL_MATPRF })
		nTotAcertos := 0
		nPerAcertos := 0
		nQuestoes   := 0
		nAlunos     := 0
		TSA1->(DbSkip())

	End
	cDisci := aTotal[1][3]
	For i = 1 to len(aTotal)
	    If cDisci <> aTotal[i][3]
			cDisci := aTotal[i][3]
			@ nLin, 000 PSAY replicate("_",limite)	    	
	    	nLin += 1
	    Endif
		@nLin,000 PSAY aTotal[i][1] + "-" + aTotal[i][2]
		@nLin,011 PSAY SubStr(Alltrim(aTotal[i][3] + " - " + Substr(POSICIONE("JAE",1,xFilial("JAE")+aTotal[i][3],"JAE->JAE_DESC"),1,40)),1,48)
		@nLin,070 PSAY TransForm(aTotal[i][4], "@E 999.99")
		@nLin,089 PSAY TransForm(aTotal[i][5], "@E 999.99")
		@nLin,100 PSAY aTotal[i][6] + " - " + SubStr(POSICIONE("SRA",1,xFilial("SRA")+aTotal[i][6],"RA_NOME"),1,23)
		nLin += 1
		IncRegua()
		
	Next i

Else // Total Intermediario

	@nLin,00 PSAY STR0018 //"Disciplina                                                  Total de Acertos    % Acertos Geral     Professor"
	nLin += 1
	dbSelectArea("TSA1")
	DbSetOrder(2)
	dbSeek(cChave)
	cChaveAux := cChave + TSA1->JEA_CODDIS
	While !EOF() .AND. cChave == TSA1->(JEB_CODSIM+JEC_PROVA)
		cChaveAux := cChave + TSA1->JEA_CODDIS
		While !Eof() .AND. cChaveAux == TSA1->(JEB_CODSIM + JEC_PROVA + JEA_CODDIS)
			nTotAcertos += TSA1->NACERTOS
			nAlunos     += 1
			nQuestoes   += TSA1->TOTQUEST
			DbSkip()
		End
		DbSkip(-1)
		nPerAcertos := (nTotAcertos / nQuestoes) * 100
	
		@nLin,000 PSAY SubStr(Alltrim(TSA1->JEA_CODDIS + " - " + Substr(POSICIONE("JAE",1,xFilial("JAE")+TSA1->JEA_CODDIS,"JAE->JAE_DESC"),1,40)),1,55)
		@nLin,073 PSAY TransForm(nTotAcertos, "@E 999")
		@nLin,089 PSAY TransForm(nPerAcertos, "@E 999.99")
		@nLin,100 PSAY TSA1->JBL_MATPRF + " - " + SubStr(POSICIONE("SRA",1,xFilial("SRA")+TSA1->JBL_MATPRF,"RA_NOME"),1,25)
		nTotAcertos := 0
		nPerAcertos := 0
		nQuestoes   := 0
		nAlunos     := 0
		nLin += 1
		IncRegua()
		DbSkip()
	End
Endif
	
TSA1->(RestArea(aArea))

Return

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
PutSx1(cPerg,"01",STR0019," "," ","mv_ch0","C",					 06,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par01") //"Periodo do Ano/Ano Letivo ?"
PutSx1(cPerg,"02",STR0020," "," ","mv_ch1","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JEB')"                      ,"JEB" ,     ,,"mv_par02") //"Simulado de?"
PutSx1(cPerg,"03",STR0021," "," ","mv_ch2","C",					 06,0,0,"G","'Z' $ MV_PAR03 .OR. ExistCpo('JEB')"               ,"JEB" ,     ,,"mv_par03") //"Simulado ate ?"
PutSx1(cPerg,"04",STR0022," "," ","mv_ch3","C",					 02,0,0,"G",""                                                  ,""    ,     ,,"mv_par04") //"Prova de ?"
PutSx1(cPerg,"05",STR0023," "," ","mv_ch4","C",					 02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par05") //"Prova ate ?"
PutSx1(cPerg,"06",STR0024," "," ","mv_ch5","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"                      ,"JAF" ,     ,,"mv_par06") //"Curso Padrao de ?"
PutSx1(cPerg,"07",STR0025," "," ","mv_ch6","C",					 06,0,0,"G","'Z' $ MV_PAR07 .OR. ExistCpo('JAF')"               ,"JAF" ,     ,,"mv_par07") //"Curso Padrao ate ?"
PutSx1(cPerg,"08",STR0026," "," ","mv_ch7","C",TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .OR. ExistCpo('JAH')"                      ,"JAH" ,"015",,"mv_par08") //"Curso Vigente de ?"
PutSx1(cPerg,"09",STR0027," "," ","mv_ch8","C",TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ MV_PAR09 .OR. ExistCpo('JAH')"               ,"JAH" ,"015",,"mv_par09") //"Curso Vigente ate ?"
PutSx1(cPerg,"10",STR0028," "," ","mv_ch9","C",					 02,0,0,"G",""                                                  ,""    ,     ,,"mv_par10") //"Periodo Letivo de ?"
PutSx1(cPerg,"11",STR0029," "," ","mv_cha","C",					 02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par11") //"Periodo Letivo ate ?"
PutSx1(cPerg,"12",STR0030," "," ","mv_chb","C",					 06,0,0,"G","Vazio().Or. ExistCpo('JDK')"                       ,"J50" ,     ,,"mv_par12") //"Habilitacao de ?"
PutSx1(cPerg,"13",STR0031," "," ","mv_chc","C",					 06,0,0,"G","'Z' $ MV_PAR13 .OR. ExistCpo('JDK')"               ,"J50" ,     ,,"mv_par13") //"Habilitacao ate ?"
PutSx1(cPerg,"14",STR0032," "," ","mv_chd","C",TamSX3("JBO_TURMA")[1] ,0,0,"G",""                                                  ,""    ,"016",,"mv_par14") //"Turma de ?"
PutSx1(cPerg,"15",STR0033," "," ","mv_che","C",TamSX3("JBO_TURMA")[1] ,0,0,"G","naovazio()"                                        ,""    ,"016",,"mv_par15") //"Turma ate ?"
PutSx1(cPerg,"16",STR0034," "," ","mv_chf","C",					 03,0,0,"G","Vazio() .OR. ExistCpo('SX5','F5'+MV_PAR16)"        ,"F5"  ,     ,,"mv_par16") //"Turno de ?"
PutSx1(cPerg,"17",STR0035," "," ","mv_chg","C",					 03,0,0,"G","'Z' $ MV_PAR17 .OR. ExistCpo('SX5','F5'+MV_PAR17)" ,"F5"  ,     ,,"mv_par17") //"Turno ate ?"
PutSx1(cPerg,"18",STR0036," "," ","mv_chh","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"                      ,"JA3" ,     ,,"mv_par18") //"Unidade de ?"
PutSx1(cPerg,"19",STR0037," "," ","mv_chi","C",					 06,0,0,"G","'Z' $ MV_PAR19 .OR. ExistCpo('JA3')"               ,"JA3" ,     ,,"mv_par19") //"Unidade ate ?"
Return
