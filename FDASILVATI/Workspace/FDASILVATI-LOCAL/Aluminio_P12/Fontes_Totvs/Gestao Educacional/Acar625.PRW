#INCLUDE "ACAR625.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR625	³ Autor ³ Viviane Miam          ³ Data ³ 30/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a situação final dos alunos.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR625()
Local cString		:= "JC7"
Local aOrd			:= {STR0001,STR0002} //"Numero do RA"###"Nome do Aluno"
Local wnrel			:= "ACAR625"
Local cDesc1		:= STR0004 //"Emite a situação final dos alunos"
Local cDesc2		:= ""
Local cDesc3		:= ""   
Private aReturn	    := {STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey	:= 0
Private Titulo		:= STR0003 //"Situação Final"
Private cPerg		:= "ACR625"
Private nomeprog	:= "ACAR625"
Private _cTamanho	:= "M"
Private _cArqTmp	:= ""

AjustaSX1( cPerg )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros :                       ³
//³                                                              ³
//³ mv_par01  // Curso Vigente de                                 ³
//³ mv_par02  // Curso Vigente ate                                ³
//³ mv_par03  // RA de                                           ³
//³ mv_par04  // RA ate                                          ³
//³ mv_par05  // Nome de                                         ³
//³ mv_par06  // Nome ate                                        ³
//³ mv_par07  // Ano Letivo de                                   ³
//³ mv_par08  // Ano Letivo ate                                  ³
//³ mv_par09  // Periodo Letivo de                               ³
//³ mv_par10  // Periodo Letivo ate                              ³
//³ mv_par11  // Unidade de                                      ³
//³ mv_par12  // Unidade ate                                     ³
//³ mv_par13  // Turma de                                        ³
//³ mv_par14  // Turma ate                                       ³
//³ mv_par15  // Habilitacao de                                  ³
//³ mv_par16  // Habilitacao ate                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,_cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

if Select( "TRB" ) > 0
	dbSelectArea( "TRB" )
	dbCloseArea()
endif

// Chamada da rotina de armazenamento de dados...
Processa( { || AcaTrb625() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel625(@lEnd,wnrel,cString) }, Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
±±³Fun‡„o	 ³ ACATRB625³ Autor ³ Viviane Miam          ³ Data ³ 30/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico              				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB625()

Local cQuery := ""               
Local cOrder := ""

If aReturn[8] == 1
	cOrder := "JBE.JBE_CODCUR,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_TURMA,"
	cOrder += "JBE.JBE_NUMRA"
Elseif aReturn[8] == 2
		cOrder := "JBE.JBE_CODCUR,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_TURMA,"
		cOrder += "JA2.JA2_NOME"
Else
		cOrder := "JBE.JBE_CODCUR,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_TURMA,"                    
		cOrder += "JBE.JBE_NUMRA"				
Endif

                       
cQuery := " SELECT DISTINCT JBE.JBE_NUMRA RA , JBE.JBE_CODCUR CURSO , JBE.JBE_PERLET SERIE , JBE.JBE_HABILI HABILI, JBE.JBE_TURMA TURMA, "
cQuery += " JBE.JBE_ANOLET ANO , JA2.JA2_NOME NOME , JAF.JAF_DESC DCURSO , JAH.JAH_UNIDAD UNIDADE, JBE_ATIVO SITU, JAR.JAR_DEPREP DEPREP, JAH.JAH_CURSO CURPAD,"
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '1' AND JC7.D_E_L_E_T_ = ' ' ) CURS, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '2' AND JC7.D_E_L_E_T_ = ' ' ) APRO, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '3' AND JC7.D_E_L_E_T_ = ' ' ) RNOT, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '4' AND JC7.D_E_L_E_T_ = ' ' ) RFAL, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '5' AND JC7.D_E_L_E_T_ = ' ' ) REXA, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '6' AND JC7.D_E_L_E_T_ = ' ' ) EXAM, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '7' AND JC7.D_E_L_E_T_ = ' ' ) TRAN1, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '8' AND JC7.D_E_L_E_T_ = ' ' ) DISP, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = '9' AND JC7.D_E_L_E_T_ = ' ' ) CANC, "
cQuery += " (SELECT COUNT(*) "
cQuery += " FROM "+RetSQLName("JC7")+" JC7 "
cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") +"'"
cQuery += " AND JC7.JC7_NUMRA = JBE.JBE_NUMRA "
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " AND JC7.JC7_TURMA = JBE.JBE_TURMA "
cQuery += " AND JC7.JC7_SITUAC = 'A' AND JC7.D_E_L_E_T_ = ' ' ) ACUR "
cQuery += " From "+RetSQLName("JBE")+" JBE ,"+RetSQLName("JA2")+" JA2 ,"+RetSQLName("JAH")+" JAH ,"+RetSQLName("JAR")+" JAR, "+RetSQLName("JAF")+" JAF "
cQuery += " Where JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'"
cQuery += " and JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'"
cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'"
cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'"       
cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"

cQuery += " and JAH.JAH_CURSO Between '" + mv_par01+ "' and '" + mv_par02+ "'"
cQuery += " and JAR.JAR_PERLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JAR.JAR_HABILI Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JAR.JAR_ANOLET Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10+ "'"
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par11+ "' and '" + mv_par12 + "'"
cQuery += " and JBE.JBE_TURMA  Between '" + mv_par13+ "' and '" + mv_par14 + "'"
cQuery += " and JAF.JAF_AREA   Between '" + mv_par15+ "' and '" + mv_par16 + "'"


cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "
cQuery += " and JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += " and JBE.JBE_ANOLET = JAR.JAR_ANOLET "
cQuery += " and JBE.JBE_PERLET = JAR.JAR_PERLET "
cQuery += " and JBE.JBE_HABILI = JAR.JAR_HABILI "
cQuery += " and JAH.JAH_CURSO = JAF.JAF_COD "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
      
//cQuery += " and JBE.JBE_ATIVO = '1'"
//cQuery += " and JAR.JAR_DEPREP = '2'"//reprovacao

cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JA2.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"    
cQuery += " and JAF.D_E_L_E_T_ <> '*'"

cQuery += "	Order by " + cOrder 
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL625³ Autor ³ Viviane Miam          ³ Data ³ 30/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL625(lEnd,wnrel,cString)
Local nTipo		:= 0
Local cCurso	:= ""	// Variavel auxiliar para quebra de pagina
Local cHabili	:= ""	// Variavel auxiliar para quebra de pagina
Local cTurma 	:= ""	// Variavel auxiliar para quebra de pagina
Local cPerLet 	:= ""	// Variavel auxiliar para quebra de pagina
Local Cabec1	:= ""
Local Cabec2	:= ""
Local CbCont
Local nContS	:= 0     //Contador de alunos no curso
Local nX		:= 0     //Variavel auxiliar para exibir o contador de candidatos por sala
Local lACALogo 	:= ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local nCount	:= 0 // Variavel auxiliar utilizada para a Barra de Progressao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
m_pag:= 1
cbTxt		:= Space(10)
cbCont	:= 00

*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGoTop()

count to nCount

dbGoTop()

if nCount == 0
	Return
endif
SetRegua( nCount )
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

While !Eof()
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSAY STR0015 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
  	If li > 60 .Or. (cCurso <> TRB->CURSO) .Or. cHabili <> TRB->HABILI .Or. cTurma <> TRB->TURMA .Or. cPerLet <> TRB->SERIE
		If nX == 1 .and. (cCurso <> TRB->CURSO .Or. cHabili <> TRB->HABILI .Or. cTurma <> TRB->TURMA .Or. cPerLet <> TRB->SERIE)
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0021  //"Total de Alunos: "
			@ li,025 PSAY nContS Picture "@E 9,999"
			li++
			@ li,000 PSAY __PrtThinLine()

			nContS  := 0
		Endif           
		
		If lACALogo
			Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
		Endif
		
		li := 07
		@ li,000 PSAY STR0018 + Alltrim(TRB->UNIDADE) + " - " + Alltrim(Posicione("JA3",1,xFilial("JA3")+TRB->UNIDADE, "JA3_DESLOC"))  // "Unidade: "
		li++
		@ li,000 PSAY STR0012 + Alltrim(TRB->CURPAD) + "/" + Alltrim(TRB->CURSO) + " - " + Alltrim(TRB->DCURSO)	// "Curso: "
		li++
		@ li,000 PSAY STR0017 + Alltrim(TRB->ANO)  // "Ano Letivo: " 
		@ li,020 PSAY STR0022 + Alltrim(TRB->SERIE)  // "Periodo Letivo: " 		
		If !Empty(TRB->HABILI)
			li++
			@ li,000 PSAY STR0019 + Alltrim(TRB->HABILI) + " - " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")  // "Habilitação: "
		EndIf
		li++
		@ li,000 PSAY STR0020 + Alltrim(TRB->TURMA) // "Turma: "
		
		li+=2
		@ li,000 PSAY STR0011 //"Nº    RA                  NOME DO ALUNO          	                                          SITUACAO"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		
		cCurso 		:= TRB->CURSO
	    cHabili 	:= TRB->HABILI
		cTurma 		:= TRB->TURMA
		cPerLet		:= TRB->SERIE
				
	Endif
	
	nContS++
	@ li,000 PSAY StrZero(nContS,4)
	@ li,006 PSAY TRB->RA
	@ li,026 PSAY Left( Trim(TRB->NOME), 60 )
	if (TRB->DEPREP = "1")  
		@ li,091 PSAY iif(TRB->SITU = "1",STR0023,iif(TRB->SITU = "2",STR0024,AcaX3Combo("JBE_ATIVO",TRB->SITU))) //Matriculado - Pre-Matriculado
	else
		if (TRB->ACUR > 0)
			@ li,091 PSAY iif(Empty(AcaX3Combo("JC7_SITUAC","A")),STR0025,AcaX3Combo("JC7_SITUAC","A")) // A Cursar
		elseif (TRB->CURS > 0)
			@ li,091 PSAY iif(Empty(AcaX3Combo("JC7_SITUAC","1")),STR0026,AcaX3Combo("JC7_SITUAC","1")) // Cursando
		elseif (TRB->RFAL > 0) 
			@ li,091 PSAY iif(Empty(AcaX3Combo("JC7_SITUAC","4")),STR0027,AcaX3Combo("JC7_SITUAC","4")) // Reprov.Falta
		elseif (TRB->REXA > 0)
			@ li,091 PSAY iif(Empty(AcaX3Combo("JC7_SITUAC","5")),STR0028,AcaX3Combo("JC7_SITUAC","5")) // Reprov.Exame
		elseif (TRB->RNOT > 0) 
			@ li,091 PSAY iif(Empty(AcaX3Combo("JC7_SITUAC","3")),STR0029,AcaX3Combo("JC7_SITUAC","3")) // Reprov.Nota				
		elseif (TRB->EXAM > 0)
			@ li,091 PSAY iif(Empty(AcaX3Combo("JC7_SITUAC","6")),STR0030,AcaX3Combo("JC7_SITUAC","6")) // Exame				
		elseif (TRB->APRO > 0)
			@ li,091 PSAY iif(Empty(AcaX3Combo("JC7_SITUAC","2")),STR0031,AcaX3Combo("JC7_SITUAC","2")) // Aprovado		
		else
		  	@ li,091 PSAY iif(TRB->SITU = "1",STR0023,iif(TRB->SITU = "2",STR0024,AcaX3Combo("JBE_ATIVO",TRB->SITU)))	 //Matriculado - Pre-Matriculado			
		endif
	endif
	li++   
	nX := 1	
	Dbskip()
Enddo

If li != 80
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0021  //"Total de Alunos: "
	@ li,025 PSAY nContS Picture "@E 9,999"
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
EnDif

roda(CbCont,cbtxt,_cTamanho)	
Return Nil    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Flavia Monzano         | Data ³13/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01","Curso Padrão De" 	," "," ","mv_ch1" ,tamsx3("JAF_COD")[3]   ,tamsx3("JAF_COD")[1]   ,tamsx3("JAF_COD")[2]   ,0,"G","","JAF" ,,,"mv_par01","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","Curso Padrão Ate?" 	," "," ","mv_ch2" ,tamsx3("JAF_COD")[3]   ,tamsx3("JAF_COD")[1]   ,tamsx3("JAF_COD")[2]   ,0,"G","","JAF" ,,,"mv_par02","","","","","","","","","","","","","","","","")   
PutSx1(cPerg,"03","Período Letivo De?" 	," "," ","mv_ch3" ,"C"                     ,02                     ,0                       ,0,"G","",""   ,,,"mv_par03","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"04","Periodo Letivo Ate?" ," "," ","mv_ch4" ,"C"                     ,02                     ,0                      ,0,"G","",""    ,,,"mv_par04","","","","","","","","","","","","","","","","") 
PutSx1(cPerg,"05","Habilitação De?" 	," "," ","mv_ch5" ,tamsx3("JDK_CODIGO")[3],tamsx3("JDK_CODIGO")[1],tamsx3("JDK_CODIGO")[2],0,"G","","J50" ,,,"mv_par05","","","","","","","","","","","","","","","","") 
PutSx1(cPerg,"06","Habilitação Ate?" 	," "," ","mv_ch6" ,tamsx3("JDK_CODIGO")[3],tamsx3("JDK_CODIGO")[1],tamsx3("JDK_CODIGO")[2],0,"G","","J50" ,,,"mv_par06","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"07","Ano Letivo De?" 		," "," ","mv_ch7" ,"C"                     ,04                     ,0                       ,0,"G","",""    ,,,"mv_par07","","","","","","","","","","","","","","","","") 
PutSx1(cPerg,"08","Ano Letivo Ate?" 	," "," ","mv_ch8" ,"C"                     ,04                     ,0                       ,0,"G","",""    ,,,"mv_par08","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"09","Unidade De?" 		," "," ","mv_ch9" ,tamsx3("JA3_CODLOC")[3],tamsx3("JA3_CODLOC")[1],tamsx3("JA3_CODLOC")[2],0,"G","","JA3" ,,,"mv_par09","","","","","","","","","","","","","","","","") 
PutSx1(cPerg,"10","Unidade Ate?" 		," "," ","mv_cha" ,tamsx3("JA3_CODLOC")[3],tamsx3("JA3_CODLOC")[1],tamsx3("JA3_CODLOC")[2],0,"G","","JA3" ,,,"mv_par10","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"11","Turno De?" 			," "," ","mv_chb" ,tamsx3("JAH_TURNO")[3] ,tamsx3("JAH_TURNO")[1] ,tamsx3("JAH_TURNO")[2] ,0,"G","","F5"  ,,,"mv_par11","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"12","Turno Ate?" 			," "," ","mv_chc" ,tamsx3("JAH_TURNO")[3] ,tamsx3("JAH_TURNO")[1] ,tamsx3("JAH_TURNO")[2] ,0,"G","","F5"  ,,,"mv_par12","","","","","","","","","","","","","","","","") 
PutSx1(cPerg,"13","Turma De" 			," "," ","mv_chd" ,"C"                     ,03                     ,0                       ,0,"G","",""    ,,,"mv_par13","","","","","","","","","","","","","","","","") 
PutSx1(cPerg,"14","Turma Ate ?" 		," "," ","mv_che" ,"C"                     ,03                     ,0                       ,0,"G","",""    ,,,"mv_par14","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"15","Area De" 			," "," ","mv_chf" ,"C"                     ,03                     ,0                       ,0,"G","","JAG" ,,,"mv_par15","","","","","","","","","","","","","","","","") 
PutSx1(cPerg,"16","Area Ate?"  			," "," ","mv_chg" ,"C"                     ,03                     ,0                       ,0,"G","","JAG" ,,,"mv_par16","","","","","","","","","","","","","","","","") 
	
Return