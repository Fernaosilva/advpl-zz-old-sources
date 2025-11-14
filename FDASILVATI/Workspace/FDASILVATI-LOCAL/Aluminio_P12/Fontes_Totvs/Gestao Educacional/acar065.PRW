#INCLUDE "ACAR065.ch"
#include  	"Protheus.ch"
#Include 	"TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR065  บ Autor ณ Alessandro Eric    บ Data ณ  17/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio de percentual de acertos por turma.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR065
Local cQuery  := ""
Local nCertas := 0
Local cChave  := ""
Local nTotQues := 0
Local cJEE_CODQUE
Local cDisc
Local cCodDisc
Private nTotAlu := 0
Private aResult  := {}
Private cPerg        := "ACR065"

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf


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
//ณ mv_par20 - Percentual Minimo ?                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


cQuery := "SELECT DISTINCT JEB.JEB_CODSIM, JEC.JEC_CODGAB, JEB.JEB_DESSIM, JEB.JEB_PERIOD, "
cQuery += "                JEB.JEB_ANOLET, JEC.JEC_PROVA,  JEC.JEC_CURVIG, JAH.JAH_DESC, "
cQuery += "                JEC.JEC_PERLET, JEC.JEC_HABILI, JDK.JDK_DESC  , JEC.JEC_TURMA, "
cQuery += "                JEC.JEC_CODDIS, JAE.JAE_DESC,   SRA.RA_MAT    , SRA.RA_NOME"
cQuery += "            FROM " + RetSqlName("JEB") + " JEB "
cQuery += "      INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODSIM = JEB.JEB_CODSIM "
cQuery += "      INNER JOIN " + RetSqlName("JAH") + " JAH ON JAH.JAH_CODIGO = JEC.JEC_CURVIG "
cQuery += "      INNER JOIN " + RetSqlName("JBL") + " JBL ON JBL.JBL_CODCUR = JEC.JEC_CURVIG AND JBL.JBL_PERLET = JEC.JEC_PERLET AND JBL.JBL_HABILI = JEC.JEC_HABILI 	AND JBL.JBL_TURMA = JEC.JEC_TURMA "
cQuery += "      INNER JOIN " + RetSqlName("SRA") + " SRA ON JBL.JBL_MATPRF = SRA.RA_MAT "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK ON JDK.JDK_CODIGO = JEC.JEC_HABILI AND JDK.JDK_FILIAL = '" + xFilial("JDK") + "' AND JDK.D_E_L_E_T_ = ' ' "
cQuery += " LEFT OUTER JOIN " + RetSqlName("JAE") + " JAE ON JAE.JAE_CODIGO = JEC.JEC_CODDIS AND JAE.JAE_FILIAL = '" + xFilial("JAE") + "' AND JAE.D_E_L_E_T_ = ' ' "
cQuery += " WHERE JEB.D_E_L_E_T_ = ' ' "
cQuery += "   AND JEC.D_E_L_E_T_ = ' ' " 
cQuery += "   AND JAH.D_E_L_E_T_ = ' ' "
cQuery += "   AND SRA.D_E_L_E_T_ = ' ' "
cQuery += "   AND JBL.D_E_L_E_T_ = ' ' "
cQuery += "   AND JEB.JEB_FILIAL = '" + xFilial("JEB") + "' "
cQuery += "   AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' "
cQuery += "   AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += "   AND SRA.RA_FILIAL  = '" + xFilial("SRA") + "' "
cQuery += "   AND JBL.JBL_FILIAL = '" + xFilial("JBL") + "' "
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
cQuery += " ORDER BY JEB.JEB_CODSIM "
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
dbSelectArea("QUERY")


While !QUERY->(EOF())

	cQuery := "SELECT COUNT(*) AS nTotAluno FROM " + RetSqlName("JED") + " JED WHERE JED.JED_FILIAL = '" + xFilial("JED") + "' AND D_E_L_E_T_ = ' ' " 
	cQuery += " AND JED.JED_CODSIM = '" + Query->JEB_CODSIM + "' AND JED.JED_NUMPRO = '" + Query->JEC_PROVA + "'"
	
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYALU", .F., .T.)
	dbSelectArea("QUERYALU")
	nTotAlu := QUERYALU->nTotAluno

	cQuery := "SELECT COUNT(*) AS nTotQuesta FROM " + RetSqlName("JEE") + " JEE WHERE JEE.JEE_CODSIM = '" + Query->JEB_CODSIM + "' AND "
	cQuery += " JEE.JEE_NUMPRO = '" + Query->JEC_PROVA + "' AND JEE.D_E_L_E_T_ = ' ' AND JEE.JEE_FILIAL = '" + xFilial("JEE") + "'"
	cQuery += " GROUP BY JEE.JEE_CODSIM, JEE.JEE_NUMPRO, JEE.JEE_NUMRA "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYQUE", .F., .T.)
	dbSelectArea("QUERYQUE")
	nTotQues := QUERYQUE->nTotQuesta
	
	cQuery := "SELECT JEA.JEA_CODDIS, JEC.JEC_CODSIM, JEC.JEC_PROVA , JEE.JEE_NUMRA, "
	cQuery += "       JEE.JEE_CODQUE, JEE.JEE_RESPOS, JEA.JEA_PONTOS, JEA.JEA_PESO , "
	cQuery += "       JEA.JEA_RESPOS, JEA.JEA_ANULA,  JAE.JAE_DESC "
	cQuery += "       FROM " + RetSqlName("JEA") + " JEA "
	cQuery += " INNER JOIN " + RetSqlName("JEC") + " JEC ON JEC.JEC_CODGAB = JEA.JEA_CODGAB "
	cQuery += " INNER JOIN " + RetSqlName("JEE") + " JEE ON JEE.JEE_CODSIM = JEC.JEC_CODSIM AND JEE.JEE_NUMPRO = JEC.JEC_PROVA AND JEE.JEE_CODQUE = JEA.JEA_CODQUE "
	cQuery += " LEFT OUTER  JOIN " + RetSqlName("JAE") + " JAE ON JEA.JEA_CODDIS = JAE.JAE_CODIGO AND JAE.JAE_FILIAL = '" + xFilial("JAE") + "' AND JAE.D_E_L_E_T_ = ' '"
	cQuery += " WHERE "
	cQuery += "      JEC.JEC_CODSIM = '" + Query->JEB_CODSIM + "' "
	cQuery += "  AND JEA.D_E_L_E_T_ = ' ' "
	cQuery += "  AND JEC.D_E_L_E_T_ = ' ' "
	cQuery += "  AND JEE.D_E_L_E_T_ = ' ' "
	cQuery += "  AND JEA.JEA_FILIAL = '" + xFilial("JEA") + "' "
	cQuery += "  AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "' "
	cQuery += "  AND JEE.JEE_FILIAL = '" + xFilial("JEE") + "' "
	cQuery += "  AND JEA.JEA_CODGAB = '" + Query->JEC_CODGAB + "'"
	cQuery += " ORDER BY JEC.JEC_CODSIM, JEC.JEC_PROVA, JEE.JEE_CODQUE, JEE.JEE_NUMRA"
	
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYRESP", .F., .T.)
	dbSelectArea("QUERYRESP")

	While !QUERYRESP->(EOF())
		cChave := QUERYRESP->JEC_CODSIM+QUERYRESP->JEC_PROVA+QUERYRESP->JEE_CODQUE
		While cChave == QUERYRESP->JEC_CODSIM+QUERYRESP->JEC_PROVA+QUERYRESP->JEE_CODQUE //Enquanto nao mudar de questใo, conta quantos alunos acertaram a respostas.
			cJEE_CODQUE := QUERYRESP->JEE_CODQUE
			cDisc       := QUERYRESP->JAE_DESC
			cCodDisc    := QUERYRESP->JEA_CODDIS
			cAnula      := QUERYRESP->JEA_ANULA
			If QUERYRESP->JEA_RESPOS == QUERYRESP->JEE_RESPOS .OR. QUERYRESP->JEA_ANULA == "1"//Acertou ou esta anulada
				nCertas += 1
		    Endif
			dbSkip()
		End
		nAcertos := (nCertas / nTotAlu) * 100 // Percentual de acertos desta questใo

		If nAcertos <= mv_par20
			aadd(aResult,{QUERY->JEB_CODSIM,QUERY->JEB_DESSIM,QUERY->JEC_PROVA, QUERY->JEC_CURVIG,QUERY->JAH_DESC,QUERY->JEC_PERLET, QUERY->JEC_HABILI, QUERY->JDK_DESC,QUERY->JEC_TURMA, nTotAlu, cJEE_CODQUE, nCertas,   nAcertos, cCodDisc, cDisc, QUERY->RA_MAT, QUERY->RA_NOME, cAnula})
		Endif
		nCertas := 0
	End
	dbCloseArea()
	QUERY->(DbSkip())
	QUERYALU->(dbCloseArea())
	QUERYQUE->(dbCloseArea())
	
End
QUERY->(dbCloseArea())

A065Print()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR0551  บ Autor ณ AP6 IDE            บ Data ณ  21/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function A065Print()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de Rela็ใo de quest๕es com ํdice de acerto de acordo "
Local cDesc3         := STR0003 //"com os parametros informados pelo usuario."
Local cPict          := ""
Local titulo       := STR0004 //"RELAวรO DE QUESTีES COM อNDICE DE ACERTOS"
Local nLin         := 80

Local Cabec1       := ""
Local Cabec2       := ""

Local imprime      := .T.
Local aOrd := {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 220 
Private tamanho          := "G"
Private nomeprog         := "ACAR065" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ACAR065" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  21/03/05   บฑฑ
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
Local i := 0

Local cCab //Cabecalho

SetRegua(Len(aResult))
aResult := aSort( aResult,,, { |x,y| x[1] + x[3] + x[11] < y[1] + y[3] + y[11] } )

IF Len(aResult) > 0
	cChave := aResult[1][1]   + aresult[1][3]     +aResult[1][04]  +aResult[1][07]  +aResult[1][09]
	
	aDisciAnt := aResult[1][14]
	For i = 1 to len(aResult)
	   If lAbortPrint
	      @nLin,00 PSAY STR0005 //"*** CANCELADO PELO OPERADOR ***"
	      Exit
	   Endif
		If cChave <> aResult[i][1] + aResult[i][3] + aResult[i][04]+aResult[i][07]+aResult[i][09]
			cChave := aResult[i][1] + aResult[i][3] + aResult[i][04]+aResult[i][07]+aResult[i][09]
			nLin := 55
		Endif
	
	   If nLin > 54 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
	      @ 0, 000 PSAY replicate("_",limite)
	
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 8
	      nLin += 1 
	
	      cCab:=STR0006 + aResult[i][1] + " - " + aResult[i][2] + space(41) + STR0034 + substr(mv_par01,1,2) + "/" + substr(mv_par01,3,6) //"Simulado: "###"                                        Perํodo: "
	      @nLin,00 PSAY  cCab		      
	      nLin +=1
   	      
   	      cCab := STR0007 + aResult[i][3] + space(79) + STR0008 + aResult[i][6]
	      @nLin,00 PSAY  cCab
	      nLin += 1   
	      
    	  cCab:= STR0029 + aResult[i][4] +  " - " +aResult[i][5] 
    	  cCab += space(8) + STR0030 + aResult[i][7] + " - " + AllTrim(aResult[i][8]) 
    
    	  @nlin,00 PSAY cCab
	      nLin += 1
    	  cCab:=STR0031 + aResult[i][9] + space(77) +   STR0032 +  TransForm(aResult[i][10], "@E 9999" )    				
        
          @nlin,00 PSAY cCab
          nLin +=2      
	      cCab:=STR0033	
	    
	      @nlin,00 PSAY cCab  
	      nLin += 1
	
	      @ nLin, 000 PSAY replicate("_",limite)
	      nLin += 1
		  aDisciAnt := aResult[i][14]

	   Endif
	//				 0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
	//        		 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//          	 Prova  Curso Vigente                               Per.Letivo  Habilita็ใo                            Turma Nบ de Quest๕es Questใo Nบ Acertos Percentual Disciplina                        Professor
	
		If aResult[i][14] <> aDisciAnt
			nLin += 1
			aDisciAnt := aResult[i][14]
		Endif
		
		@ nLin,000 PSAY aResult[i][11] 														   	//  Questoes         
		
		IF aResult[i][18]=="1"		
			@ nLin,011 PSAY STR0035 //"Anulada"
		ELSE
			@ nLin,014 PSAY	TransForm(aResult[i][12], "@E 9999") 	//  Acertos
		END IF
			
		IF aResult[i][18]=="1"	
			@ nLin,026 PSAY "-"
		ELSE
			@ nLin,023 PSAY TransForm(aResult[i][13], "@E 999.99")   //  %Acertos        
		ENDIF	
			
		@ nLin,034 PSAY aResult[i][14] + " - " + Substr(aResult[i][15],1,45)  					//  Cod. Disciplina        
	    @ nLin,098 PSAY aResult[i][16] + " - "	+ Substr(aResult[i][17],1,45)					// 	Cod. Professor
   
			nLin += 1 // Avanca a linha de impressao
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
PutSx1(cPerg,"01",STR0009," "," ","mv_ch0","C",                     06,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par01") //"Periodo do Ano/Ano Letivo ?"
PutSx1(cPerg,"02",STR0010," "," ","mv_ch1","C",                     06,0,0,"G","Vazio() .OR. ExistCpo('JEB')"                      ,"JEB" ,     ,,"mv_par02") //"Simulado de?"
PutSx1(cPerg,"03",STR0011," "," ","mv_ch2","C",                     06,0,0,"G","'Z' $ MV_PAR03 .OR. ExistCpo('JEB')"               ,"JEB" ,     ,,"mv_par03") //"Simulado ate ?"
PutSx1(cPerg,"04",STR0012," "," ","mv_ch3","C",                     02,0,0,"G",""                                                  ,""    ,     ,,"mv_par04") //"Prova de ?"
PutSx1(cPerg,"05",STR0013," "," ","mv_ch4","C",                     02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par05") //"Prova ate ?"
PutSx1(cPerg,"06",STR0014," "," ","mv_ch5","C",                     06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"                      ,"JAF" ,     ,,"mv_par06") //"Curso Padrao de ?"
PutSx1(cPerg,"07",STR0015," "," ","mv_ch6","C",                     06,0,0,"G","'Z' $ MV_PAR07 .OR. ExistCpo('JAF')"               ,"JAF" ,     ,,"mv_par07") //"Curso Padrao ate ?"
PutSx1(cPerg,"08",STR0016," "," ","mv_ch7","C",TamSx3("JAH_CODIGO")[1],0,0,"G","Vazio() .OR. ExistCpo('JAH')"                      ,"JAH" ,"015",,"mv_par08") //"Curso Vigente de ?"
PutSx1(cPerg,"09",STR0017," "," ","mv_ch8","C",TamSx3("JAH_CODIGO")[1],0,0,"G","'Z' $ MV_PAR09 .OR. ExistCpo('JAH')"               ,"JAH" ,"015",,"mv_par09") //"Curso Vigente ate ?"
PutSx1(cPerg,"10",STR0018," "," ","mv_ch9","C",                     02,0,0,"G",""                                                  ,""    ,     ,,"mv_par10") //"Periodo Letivo de ?"
PutSx1(cPerg,"11",STR0019," "," ","mv_cha","C",                     02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par11") //"Periodo Letivo ate ?"
PutSx1(cPerg,"12",STR0020," "," ","mv_chb","C",                     06,0,0,"G","Vazio().Or. ExistCpo('JDK')"                       ,"J50" ,     ,,"mv_par12") //"Habilitacao de ?"
PutSx1(cPerg,"13",STR0021," "," ","mv_chc","C",                     06,0,0,"G","'Z' $ MV_PAR13 .OR. ExistCpo('JDK')"               ,"J50" ,     ,,"mv_par13") //"Habilitacao ate ?"
PutSx1(cPerg,"14",STR0022," "," ","mv_chd","C",TamSx3("JBO_TURMA")[1] ,0,0,"G",""                                                  ,""    ,"016",,"mv_par14") //"Turma de ?"
PutSx1(cPerg,"15",STR0023," "," ","mv_che","C",TamSx3("JBO_TURMA")[1] ,0,0,"G","naovazio()"                                        ,""    ,"016",,"mv_par15") //"Turma ate ?"
PutSx1(cPerg,"16",STR0024," "," ","mv_chf","C",                     03,0,0,"G","Vazio() .OR. ExistCpo('SX5','F5'+MV_PAR16)"        ,"F5"  ,     ,,"mv_par16") //"Turno de ?"
PutSx1(cPerg,"17",STR0025," "," ","mv_chg","C",                     03,0,0,"G","'Z' $ MV_PAR17 .OR. ExistCpo('SX5','F5'+MV_PAR17)" ,"F5"  ,     ,,"mv_par17") //"Turno ate ?"
PutSx1(cPerg,"18",STR0026," "," ","mv_chh","C",                     06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"                      ,"JA3" ,     ,,"mv_par18") //"Unidade de ?"
PutSx1(cPerg,"19",STR0027," "," ","mv_chi","C",                     06,0,0,"G","'Z' $ MV_PAR19 .OR. ExistCpo('JA3')"               ,"JA3" ,     ,,"mv_par19") //"Unidade ate ?"
PutSx1(cPerg,"20",STR0028," "," ","mv_chj","N",                     03,0,0,"G","(MV_PAR20>0.AND.MV_PAR20<=100)"                    ,""    ,     ,,"mv_par20") //"Percentual Minimo ?"
Return
