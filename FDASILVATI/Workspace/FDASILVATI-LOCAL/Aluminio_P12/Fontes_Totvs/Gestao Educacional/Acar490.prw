#INCLUDE "Acar490.ch" 
#include "ACAR490.CH"
#include "PROTHEUS.CH"
#include "TBICONN.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR490	³ Autor ³ Regiane Rocha Barreira³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o arquivo com a estatistica de alunos 		   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ACAR490()

Local cQuery := ""
Local cAno 	 := ""

ConOut(STR0001) //"Iniciando a Tarefa Agendada ACAR490..."

cAno := AllTrim(GetMv("MV_ANOEIS"))

cQuery := "TRUNCATE TABLE " + RetSQLName("JCK")

TCSQLEXEC(cQuery)

cQuery := "SELECT JAH.JAH_UNIDAD UNIDAD, JAH.JAH_DESC DCURSO, JA3.JA3_DESLOC DUNIDAD, "
cQuery += "JBK.JBK_CODCUR CURSO, JBK.JBK_PERLET SERIE, JBK.JBK_HABILI HABILI, JBK.JBK_TURMA TURMA, "
cQuery += "JBE.JBE_ATIVO ATIVO, COUNT(*) TOTATIVO "

cQuery += "From  "+RetSQLName("JBK")+" JBK, " + RetSQLName("JBE")+ " JBE, "
cQuery += RetSQLName("JAF")+ " JAF, " + RetSQLName("JAH")+ " JAH, "
cQuery += RetSQLName("JAR")+ " JAR, " + RetSQLName("JA3")+ " JA3 "

cQuery += " Where JBK.JBK_FILIAL  = '" + xFilial("JBK") +"'"
cQuery += " and JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'"
cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"
cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'"
cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'"
cQuery += " and JA3.JA3_FILIAL  = '" + xFilial("JA3") +"'"

cQuery += " and JBK.JBK_ATIVO   = '1'"
cQuery += " and JAR.JAR_ANOLET  = '" + cAno + "'"
cQuery += " and JBE.JBE_ATIVO IN ('1','3','4','5') "

cQuery += " and JAH.JAH_CODIGO = JBK.JBK_CODCUR "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "

cQuery += " and JA3.JA3_CODLOC = JAH.JAH_UNIDAD	"
cQuery += " and JAR.JAR_CODCUR = JBK.JBK_CODCUR "
cQuery += " and JAR.JAR_PERLET = JBK.JBK_PERLET "
cQuery += " and JAR.JAR_HABILI = JBK.JBK_HABILI "
cQuery += " and JBE.JBE_CODCUR = JBK.JBK_CODCUR "
cQuery += " and JBE.JBE_PERLET = JBK.JBK_PERLET "
cQuery += " and JBE.JBE_HABILI = JBK.JBK_HABILI "
cQuery += " and JBE.JBE_TURMA  = JBK.JBK_TURMA "

cQuery += " and JBE.JBE_PERIOD = ( SELECT CASE JAF_REGIME "
cQuery += "	WHEN  '001' THEN ROUND(((MONTH(GETDATE()) - 1))/12,0)+1 "
cQuery += "	WHEN  '002' THEN ROUND(((MONTH(GETDATE()) - 1))/6,0)+1 "
cQuery += "	WHEN  '003' THEN ROUND(((MONTH(GETDATE()) - 1))/3,0)+1 "
cQuery += "	WHEN  '004' THEN ROUND(((MONTH(GETDATE()) - 1))/2,0)+1 "
cQuery += " end CPERIODO FROM JAF010 JAF WHERE JAF.JAF_FILIAL = JBK.JBK_FILIAL AND JAF.JAF_COD = JAH.JAH_CURSO AND JAF.JAF_VERSAO = JAH.JAH_VERSAO) "

cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JBK.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"

cQuery += " Group by JAH.JAH_UNIDAD,JA3.JA3_DESLOC,JBK.JBK_CODCUR,JAH.JAH_DESC,JBK.JBK_PERLET,JBK.JBK_HABILI,JBK.JBK_TURMA,JBE.JBE_ATIVO"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

DbSelectArea ("TRB")

cUNIDADE := TRB->UNIDAD
cCODCUR  := TRB->CURSO
cPERLET  := TRB->SERIE
cHabilitacao := TRB->HABILI
cTURMA   := TRB->TURMA

While TRB->(!Eof())
	While TRB->(!Eof()) .AND. TRB->UNIDAD == cUNIDADE .AND. TRB->CURSO == cCODCUR .AND. TRB->SERIE == cPERLET .And. TRB->HABILI == cHabilitacao .AND. TRB->TURMA == cTURMA
		
		dbSelectArea("JCK")
		dbSetOrder(1)
		
		If (JCK->(dbSeek(xFilial("JCK")+cUNIDADE+cCODCUR+cPERLET+cHabilitacao+cTURMA)))
			RecLock( "JCK",.F. )
		Else
			RecLock( "JCK",.T. )
			JCK->JCK_UNIDAD := TRB->UNIDAD
			JCK->JCK_DUNID  := TRB->DUNIDAD
			JCK->JCK_CODCUR := TRB->CURSO
			JCK->JCK_DCURSO := TRB->DCURSO
			JCK->JCK_PERLET := TRB->SERIE
			JCK->JCK_HABILI := TRB->HABILI
			JCK->JCK_TURMA  := TRB->TURMA
		Endif
		
		JCK->JCK_TOTAL  := JCK->JCK_TOTAL + TRB->TOTATIVO
		
		If TRB->ATIVO == "5"
			JCK->JCK_CANCEL := JCK->JCK_CANCEL + TRB->TOTATIVO
		ElseIf TRB->ATIVO == "3"
			JCK->JCK_TRANC  := JCK->JCK_TRANC  + TRB->TOTATIVO
		ElseIf TRB->ATIVO == "4"
			JCK->JCK_TRANSF := JCK->JCK_TRANSF + TRB->TOTATIVO
		Endif
		
		MsUnlock()
		DbSelectArea("TRB")
		Dbskip()
	Enddo
	
	dbSelectArea("JCK")
	dbSetOrder(1)
	
	JCK->(dbSeek(xFilial("JCK")+cUNIDADE+cCODCUR+cPERLET+cHabilitacao+cTURMA))
	
	RecLock( "JCK",.F. )
	JCK->JCK_MATRIC := JCK->JCK_TOTAL-(JCK->JCK_CANCEL +	JCK->JCK_TRANC + JCK->JCK_TRANSF)
	MsUnlock()
	
	cUNIDADE := TRB->UNIDAD
	cCODCUR  := TRB->CURSO
	cPERLET  := TRB->SERIE
	cHabilitacao := TRB->HABILI
	cTURMA   := TRB->TURMA
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

CONOUT(STR0002) //"Encerrando a Tarefa Agendada ACAR490..."

Return