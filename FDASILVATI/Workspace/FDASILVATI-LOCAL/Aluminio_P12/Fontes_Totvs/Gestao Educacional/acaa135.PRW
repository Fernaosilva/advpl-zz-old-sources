#INCLUDE "acaa135.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ACAA135  ³ Autor ³ Alessandro Eric       ³ Data ³ 20/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcular a media final, aprovando ou reprovando o aluno a  ³±±
±±³          ³ partir da media obtida, comparada a Media Minima informada ³±±
±±³          ³ no campo JEL_MEDMIN                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA135                                                    ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function acaa135()

Private cCadastro := STR0001 //"Médias"
Private aRotina := { {STR0002,"AxPesqui" ,0,1} ,; //"Pesquisar"
		             {STR0003,"AxVisual" ,0,2} ,; //"Visualizar"
        		     {STR0004,"ac135Calc",0,3}} //"Calcular Média"

Private cString := "JEP"

dbSelectArea("JEP")
dbSetOrder(2)

mBrowse( 6,1,22,75,cString)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ACA135Calc³ Autor ³ Alessandro Eric ³ Data ³ 31/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo da media.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PADRAO		    					  				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ac135Calc()
Local nMedia   := 0
Local nMateria := 0
Local aCoefi   := {}
Local cQuery   := ""
Local cNumra   := ""
Local cCodcon  := ""
Local cCoddis  := ""
Local cPerlet  := ""
Local cCodcur  := ""
Local cCodHab  := ""

Private cPerg  := "ACA135"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - CONCURSO ?                                        ³
//³ mv_par02 - RA DE ?                                           ³
//³ mv_par03 - RA ATE ?                                          ³
//³ mv_par04 - UNIDADE DE ?                                      ³
//³ mv_par05 - UNIDADE ATE ?                                     ³
//³ mv_par06 - DISCIPLINA DE ?                                   ³
//³ mv_par07 - DISCIPLINA ATE ?                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Select para filtrar os alunos inscritos no concurso conforme parametros selecionados. ³
//³Serao desconsiderados os alunos que nao tiveram notas apontadas.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += "JEP.JEP_CODCON, JEP.JEP_CODDIS, JEP.JEP_NUMRA, JEP.JEP_CODCUR, JEP.JEP_PERLET, JEP.JEP_CODHAB, "
cQuery += "JEQ.JEQ_NOTPRO "

cQuery += "FROM " +	RetSqlName("JEP") + " JEP, "   									// Alunos Inscritos no concurso
cQuery += 			RetSqlName("JEQ") + " JEQ, "									// Alunos X Provas
cQuery +=  			RetSqlName("JAH") + " JAH  "									// Curso Vigente

cQuery += "WHERE "
cQuery += "JEP.JEP_CODCON = '" + MV_PAR01 + "' AND "								// Concurso
cQuery += "JEP.JEP_NUMRA  BETWEEN '" + MV_PAR02 + "' AND '" + MV_PAR03 + "' AND "	// RA De/Ate
cQuery += "JEP.JEP_CODDIS BETWEEN '" + MV_PAR06 + "' AND '" + MV_PAR07 + "' AND "	// Disciplina De/Ate
cQuery += "JAH.JAH_UNIDAD BETWEEN '" + MV_PAR04 + "' AND '" + MV_PAR05 + "' AND "	// Unidade De/Ate
cQuery += "JEP.JEP_FILIAL = '" + xFilial("JEP") + "' AND "
cQuery += "JEQ.JEQ_FILIAL = '" + xFilial("JEQ") + "' AND "
cQuery += "JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND "
cQuery += "JEP.D_E_L_E_T_ = ' ' AND "
cQuery += "JEQ.D_E_L_E_T_ = ' ' AND "
cQuery += "JAH.D_E_L_E_T_ = ' ' AND " 
cQuery += "JEP.JEP_NUMINS = JEQ.JEQ_NUMINS AND "
cQuery += "JEQ.JEQ_SITPR <> '3' AND "      											// Situacao=3(Nota nao apontada)
cQuery += "JAH.JAH_CODIGO = JEP.JEP_CODCUR "

cQuery += "ORDER BY JEP.JEP_NUMINS, JEP.JEP_CODDIS"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.) 

dbSelectArea("TRB")

If TRB->(EOF())
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Não existe dados para o cálculo da média de acordo com os parâmetros informados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgInfo(STR0013)
	
	TRB->(dbCloseArea())
	
	Return()
	
Endif

TRB->(dbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Loop para efetuar o calculo das medias. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !TRB->(EOF())

	nMateria := 0
	nMedia   := 0
	cCodcon  := TRB->JEP_CODCON
	cCoddis  := TRB->JEP_CODDIS
	cNumra   := TRB->JEP_NUMRA
	cPerlet  := TRB->JEP_PERLET
	cCodcur  := TRB->JEP_CODCUR
	cCodHab  := TRB->JEP_CODHAB

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Loop para apurar a media por aluno. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While cCodcon+cCoddis+cNumra == TRB->(JEP_CODCON+JEP_CODDIS+JEP_NUMRA)
		
		nMateria += 1
		nMedia   += TRB->JEQ_NOTPRO

		TRB->(dbSkip())
		
	End
	nMedia := ( nMedia / nMateria ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Select para pegar dados referentes a disciplina cuja media esta sendo calculada. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT JEL.JEL_CODCON, JEL.JEL_CODDIS, JEL.JEL_MEDMIN "
	cQuery += " FROM " + RetSqlName("JEL") + " JEL "
	cQuery += " WHERE JEL.JEL_CODCON =  '" + cCodcon + "' "
	cQuery += "   AND JEL.JEL_CODDIS =  '" + cCoddis + "' "
	cQuery += "   AND JEL.JEL_FILIAL =  '" + xFilial("JEL")    + "' "
	cQuery += "   AND JEL.D_E_L_E_T_ =  ' ' "
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRN", .F., .T.)
	dbSelectArea("TRN")

	If ! TRN->(EOF())
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza situacao do aluno em relacao a media apurada. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JEP->(dbSetOrder(2))
		If JEP->(dbSeek(xFilial("JEP")+cCodcon+cNumra+cCodcur+cPerlet+cCodHab+cCoddis))
			RecLock("JEP",.F.)
			JEP->JEP_MEDPRO := nMedia
			IF nMedia >= TRN->JEL_MEDMIN //Aprovado
				JEP->JEP_SITPRO := "1"
			Else //Reprovado
				JEP->JEP_SITPRO := "2"
			Endif
			MsUnlock()
	  	Endif

    Endif
	
	TRN->(dbCloseArea())
	JC7->(dbSetOrder(1)) //JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o aluno cursou a disciplina que se propoe a ser monitor. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT DISTINCT JBE.JBE_CODCUR "
	cQuery += "FROM " +	RetSqlName("JBE") + " JBE, " 	// Header de alocacao dos alunos
	cQuery += 			RetSqlName("JC7") + " JC7"		// Itens de alocacao dos alunos
	cQuery += "WHERE "
	cQuery += "JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND "
	cQuery += "JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND "
	cQuery += "JBE.JBE_ATIVO  = '1' AND "				// Ativo = "Sim"			
	cQuery += "JBE.JBE_NUMRA  = '" + cNumra + "' AND "
	cQuery += "JC7.JC7_NUMRA  = JBE.JBE_NUMRA AND "
	cQuery += "JC7.JC7_DISCIP = '" + cCoddis + "' AND ( "
	cQuery += "JC7.JC7_SITUAC = '2' OR "				// Situacao 2=Aprovado 
	cQuery += "JC7.JC7_SITUAC = '8' ) AND "				// Situacao 8=Dispensado
	cQuery += "JBE.D_E_L_E_T_ <> '*' AND "
	cQuery += "JC7.D_E_L_E_T_ <> '*'"
	
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRO", .T., .T. )
	
	If TRO->(Eof())

		TRO->(dbCloseArea())
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso nao seja encontrada a disciplina disponivel, verifica se o aluno cursou uma ³
		//³ disciplina equivalente a disciplina que se propoe a ser monitor.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT DISTINCT JBE.JBE_CODCUR "
		cQuery += "FROM " +	RetSqlName("JBE") + " JBE, " 	// Header de alocacao dos alunos
		cQuery += 			RetSqlName("JC7") + " JC7, "	// Itens de alocacao dos alunos
		cQuery += 			RetSqlName("JC8") + " JC8"		// Grupo de equivalencia
		cQuery += "WHERE "
		cQuery += "JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND "
		cQuery += "JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND "
		cQuery += "JC8.JC8_FILIAL = '" + xFilial("JC8") + "' AND "
		cQuery += "JBE.JBE_ATIVO  = '1' AND "				// Ativo = "Sim"			
		cQuery += "JBE.JBE_NUMRA  = '" + cNumra + "' AND "
		cQuery += "JC7.JC7_NUMRA  = JBE.JBE_NUMRA AND "
		cQuery += "JC8.JC8_DISC2 = '" + cCoddis + "' AND ( "
		cQuery += "JC8.JC8_TIPO = '1' OR "					// Tipo=1 ( Disciplina-1 igual a disciplina-2 )
		cQuery += "JC8.JC8_TIPO = '2' )  AND "				// Tipo=2 ( Disciplina-1 equivale a disciplina-2 )
		cQuery += "JC7.JC7_NUMRA  = JBE.JBE_NUMRA AND ( "
		cQuery += "JC7.JC7_SITUAC = '2' OR "
		cQuery += "JC7.JC7_SITUAC = '8' ) AND "
		cQuery += "JBE.D_E_L_E_T_ <> '*' AND "
		cQuery += "JC8.D_E_L_E_T_ <> '*' AND "
		cQuery += "JC7.D_E_L_E_T_ <> '*'"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRO", .T., .T. )
	EndIf

   	aCoefi := AcCoefRend(cNumra, TRO->JBE_CODCUR, "  ", "ZZ", .T.)

	TRO->(dbCloseArea())

	RecLock("JEP",.F.)
	JEP->JEP_CRAACA := aCoefi[1][2]
    MsUnlock()

	If JC7->(dbSeek(xFilial("JC7")+cNumra+cCodcur+cPerlet+cCodhab))
		RecLock("JEP",.F.)
		JEP->JEP_MEDDIS := JC7->JC7_MEDFIM
	    MsUnlock()
	Endif

	cQuery := "SELECT count(JES.JES_NUMRA) AS NMONITORIA "
		cQuery += " FROM " + RetSqlName("JES") + " JES "
	cQuery += " WHERE    JES.D_E_L_E_T_ = ' ' "
	cQuery += "      AND JES.JES_NUMRA  = '" + cNumra + "' "
	cQuery += " GROUP BY JES.JES_NUMRA"
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRM", .F., .T.)
	dbSelectArea("TRM")

	RecLock("JEP",.F.)
	If TRM->(EOF())
		JEP->JEP_NUMMON := 0
	Else
		JEP->JEP_NUMMON := TRM->NMONITORIA
	Endif
    MsUnlock()

	TRM->(dbCloseArea())
END

TRB->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cálculo da média realizado com sucesso.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgInfo(STR0014)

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

PutSx1(cPerg,"01",STR0006 ," "," ","mv_ch0","C",06,0,0,"G","!Vazio() .OR. ExistCpo('JEH')"        ,"JEH" ,,,"mv_par01") //"Concurso"
PutSx1(cPerg,"02",STR0007 ," "," ","mv_ch1","C",15,0,0,"G","Vazio() .OR. ExistCpo('JA2')"         ,"JA2" ,,,"mv_par02") //"Aluno de ?"
PutSx1(cPerg,"03",STR0008 ," "," ","mv_ch2","C",15,0,0,"G","'Z' $ MV_PAR03 .OR. ExistCpo('JA2')"  ,"JA2" ,,,"mv_par03") //"Aluno ate ?"
PutSx1(cPerg,"04",STR0009 ," "," ","mv_ch3","C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         ,"JA3" ,,,"mv_par04") //"Unidade de ?"
PutSx1(cPerg,"05",STR0010 ," "," ","mv_ch4","C",06,0,0,"G","'Z' $ MV_PAR05 .OR. ExistCpo('JA3')"  ,"JA3" ,,,"mv_par05") //"Unidade ate ?"
PutSx1(cPerg,"06",STR0011 ," "," ","mv_ch5","C",15,0,0,"G","Vazio() .OR. ExistCpo('JAE')"         ,"JAE" ,,,"mv_par06") //"Disciplina de ?"
PutSx1(cPerg,"07",STR0012 ," "," ","mv_ch6","C",15,0,0,"G","'Z' $ MV_PAR07 .OR. ExistCpo('JAE')"  ,"JAE" ,,,"mv_par07") //"Disciplina ate ?"

Return