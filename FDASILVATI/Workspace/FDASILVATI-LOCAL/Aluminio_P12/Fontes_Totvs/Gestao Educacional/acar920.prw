#INCLUDE "acar920.ch"
#include "TOPCONN.CH"
#include "ACADEF.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR920  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 10/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a relação de alunos matriculados em dependencia,     ³±±
±±³          ³ conforme parametros informados.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR920()

Local cString:= "JC7"
Local aOrd	 := {}
Local titulo := STR0001 //"Relação de Alunos Matriculados em Dependencia"
Local cDesc1 := STR0002 //"Emite a relação de alunos matriculados em dependência, "
Local cDesc2 := STR0003 //"conforme os parâmetros informados."
Local cDesc3 := ""
Local cTamanho:= "G"
              
Private lExistJH3 := TCCanOpen(RetSqlName( "JH3" ))
Private cArqTmp := ""
Private aReturn := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "ACR920"
Private wnrel   := "ACAR920"
Private nomeprog:= "ACAR920"
Private nLastKey:= 0
Private m_pag   := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Unidade De                                   ³
//³ mv_par02	 // Unidade Ate                                  ³
//³ mv_par03	 // Curso Padrao De                              ³
//³ mv_par04	 // Curso Padrao Ate                             ³
//³ mv_par05	 // Ano Letivo De                                ³
//³ mv_par06	 // Ano Letivo Ate                               ³
//³ mv_par07	 // Periodo do Ano De                            ³
//³ mv_par08	 // Periodo do Ano Ate                           ³
//³ mv_par09	 // Periodo Letivo De                            ³
//³ mv_par10	 // Periodo Letivo Ate                           ³
//³ mv_par11	 // Turno De                                     ³
//³ mv_par12	 // Turno Ate                                    ³
//³ mv_par13	 // Turma De                                     ³
//³ mv_par14	 // Turma Ate                                    ³
//³ mv_par15     // Disciplina De                                ³
//³ mv_par16     // Disciplina Ate                               ³
//³ mv_par17     // Professor De                                 ³
//³ mv_par18     // Professor Ate                                ³
//³ mv_par19     // Analitico/Sintetico                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRB920() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL920(@lEnd,titulo,wnRel,cTamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACATRB920 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 11/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB920()

Local cQuery     := ""

ProcRegua(2)

IncProc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho	       					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT "
cQuery += "JC7.JC7_OUTPER SERIE   , JC7.JC7_DISCIP DISCIP , JC7.JC7_OUTTUR TURMA   , "
cQuery += "JC7.JC7_CODPRF PROFES  , JC7.JC7_OUTCUR CURSO  , JC7.JC7_OUTHAB HABILI, JAE.JAE_CARGA  CARGA   , "
cQuery += "JAR.JAR_ANOLET ANO     , JC7.JC7_NUMRA  RA     , JA3.JA3_DESLOC DESLOC  , "
If lExistJH3
	cQuery += "JAH.JAH_UNIDAD LOC     , JAH.JAH_TURNO  TURNO  , JH3.JH3_NOME   DPROFES , "
Else
	cQuery += "JAH.JAH_UNIDAD LOC     , JAH.JAH_TURNO  TURNO  , SRA.RA_NOME    DPROFES , "
EndIf
cQuery += "JA2.JA2_NOME   NOME    , JA2.JA2_FRESID FONE   , JA2.JA2_EMAIL  EMAIL   , "
cQuery += "JAR.JAR_DATA1  DTINI1  , JAR.JAR_DATA2  DTFIM1 , JA2.JA2_CLIENT CLIENTE , "
cQuery += "JA2.JA2_LOJA   LOJA    , JAE.JAE_DESC   DDISCIP "

cQuery += "From  "
cQuery += RetSQLName("JA2") + " JA2, "
cQuery += RetSQLName("JA3") + " JA3, "
cQuery += RetSQLName("JAE") + " JAE, "
cQuery += RetSQLName("JAF") + " JAF, "
cQuery += RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JAR") + " JAR, "
cQuery += RetSQLName("JBE") + " JBE, "
cQuery += RetSQLName("JC7") + " JC7 LEFT JOIN "
If lExistJH3
	cQuery += RetSQLName("JH3") + " JH3 ON "
	cQuery += " JH3.JH3_FILIAL   = '" + xFilial("JH3") +"' "
	cQuery += " and JH3.D_E_L_E_T_ <> '*' "
	cQuery += " and JC7.JC7_CODPRF = JH3.JH3_MATFUN     "
	cQuery += " and JH3.JH3_MATFUN Between '" + mv_par17+ "' and '" + mv_par18 + "' "	
Else
	cQuery += RetSQLName("SRA") + " SRA ON "
	cQuery += " SRA.RA_FILIAL   = '" + xFilial("SRA") +"' "
	cQuery += " and SRA.D_E_L_E_T_ <> '*' "
	cQuery += " and JC7.JC7_CODPRF = SRA.RA_MAT     "
	cQuery += " and SRA.RA_MAT Between '" + mv_par17+ "' and '" + mv_par18 + "' "	
EndIF

cQuery += " Where JC7.JC7_FILIAL  = '" + xFilial("JC7") +"' "
cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' "
cQuery += " and JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' "
cQuery += " and JBE.JBE_FILIAL  = '" + xFilial("JBE") +"' "
cQuery += " and JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' "
cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' "
cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' "
cQuery += " and JAE.JAE_FILIAL  = '" + xFilial("JAE") +"' "
cQuery += " and JAR.JAR_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JAR.JAR_PERIOD Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += " and JAR.JAR_PERLET Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par11+ "' and '" + mv_par12 + "' "
cQuery += " and JAF.JAF_COD    Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JBE.JBE_PERLET Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += " and JC7.JC7_PERLET Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += " and JC7.JC7_TURMA  Between '" + mv_par13+ "' and '" + mv_par14 + "' "
cQuery += " and JC7.JC7_DISCIP Between '" + mv_par15+ "' and '" + mv_par16 + "' "
cQuery += " and JC7.JC7_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JC7.JC7_CODPRF Between '" + mv_par17+ "' and '" + mv_par18 + "' "
cQuery += " and JAE.JAE_CODIGO Between '" + mv_par15+ "' and '" + mv_par16 + "' "
cQuery += " and JA3.JA3_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 + "' "

cQuery += " and JBE.JBE_NUMRA = JC7.JC7_NUMRA "
cQuery += " and JBE.JBE_NUMRA = JA2.JA2_NUMRA "
cQuery += " and JC7.JC7_NUMRA = JA2.JA2_NUMRA "

cQuery += " and JAR.JAR_CODCUR = JC7.JC7_OUTCUR "
cQuery += " and JAH.JAH_CODIGO = JC7.JC7_OUTCUR "
cQuery += " and JAR.JAR_PERLET = JC7.JC7_OUTPER "
cQuery += " and JAR.JAR_HABILI = JC7.JC7_OUTHAB "
cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JC7.JC7_CODCUR = JBE.JBE_CODCUR	"
cQuery += " and JC7.JC7_PERLET = JBE.JBE_PERLET	"
cQuery += " and JC7.JC7_HABILI = JBE.JBE_HABILI	"
cQuery += " and JC7.JC7_TURMA  = JBE.JBE_TURMA  "
cQuery += " and JC7.JC7_DISCIP = JAE.JAE_CODIGO "
cQuery += " and JAH.JAH_UNIDAD = JA3.JA3_CODLOC	"
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JA3.D_E_L_E_T_ <> '*' "
cQuery += " and JAE.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JAR.D_E_L_E_T_ <> '*' "
cQuery += " and JBE.D_E_L_E_T_ <> '*' "
cQuery += " and JC7.D_E_L_E_T_ <> '*' "

cQuery += " Order by JAH.JAH_UNIDAD, JC7.JC7_OUTCUR, JC7.JC7_OUTPER, JC7.JC7_OUTHAB, JC7.JC7_OUTTUR, JC7.JC7_DISCIP, JC7.JC7_CODPRF, JC7.JC7_NUMRA"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","DTINI1","D",8,0)
TcSetField("TRB","DTFIM1","D",8,0)
TcSetField("TRB","CARGA","N",3,0)

IncProc()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PROCREL920³ Autor ³ Priscila Arruda Prado ³ Data ³ 28/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL920()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR920   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL920(lEnd,titulo,wnRel,cTamanho)
Local cLocal     := ""
Local cCurso     := ""
Local cSerie     := ""
Local cHabilitacao := ""
Local cTurma     := ""
Local cDesloc    := ""
Local cDcurso    := ""
Local cTurno     := ""
Local cDdiscip   := ""
Local cDiscip    := ""
Local cProfe     := ""
Local cDprofe    := ""
Local cabec1     := ""
Local cabec2     := ""
Local nCarga     := 0
Local nCont      := 0     //Contador de registros
Local li         := 80
Local nMatric    := 0
Local nPago      := 0
Local nNaoPag    := 0
Local nTotMatCur := 0  // Total Matriculados por curso
Local nTotPagCur := 0  // Total Pagantes por curso
Local nTotNPagCur:= 0  // Total Não Pagantes por curso
Local nTotMatLoc := 0  // Total Matriculados por Local
Local nTotPagLoc := 0  // Total Pagantes por Local
Local nTotNPagLoc:= 0  // Total Nao Pagantes por Local
Local nTotMatGer := 0  // Total Matriculados geral
Local nTotPagGer := 0  // Total Pagantes geral
Local nTotNPagGer:= 0  // Total Nao Pagantes geral
Local dData1     := Ctod("  /  /  ")
Local dData2     := Ctod("  /  /  ")
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local aAlunos    := {}
Local nInd       := 0

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())
	
While TRB->(!Eof())
	IncRegua()

	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0016 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	cLocal  := TRB->LOC
	cCurso  := TRB->CURSO
	
	if li > 58
		If lACALogo
			Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->LOC))
		Else
			Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		Endif
		li := 06
	endif
	
	cLocal   := TRB->LOC
	
	While cLocal == TRB->LOC .And. TRB->(!Eof())
		
		if li <= 56
			@ li++,000 PSAY  STR0017 //"Unidade                         Curso                                          Série Turma Disciplina                          C.H. Matric. Pagos  Não Pagos  Professor                                 Dt.Inicial Dt.Final"
			@ li++,000 PSAY __PrtThinLine()
		endif

		cCurso   :=	TRB->CURSO
		
		While cLocal+cCurso == TRB->LOC+TRB->CURSO .And. TRB->(!Eof())
			cSerie   := TRB->SERIE
			cHabilitacao := TRB->HABILI
			cTurma   := TRB->TURMA
			cDesloc  := TRB->DESLOC
			cDcurso  := Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_DESC")
			cTurno   := Tabela("F5",TRB->TURNO,.F.)
			cDdiscip := TRB->DDISCIP
			cDiscip  := TRB->DISCIP
			cProfe   := TRB->PROFES
			cDprofe  := TRB->DPROFES
			nCarga   := TRB->CARGA
			dData1  := Posicione("JBL",1,xFilial("JBL")+TRB->CURSO+TRB->SERIE+TRB->HABILI+TRB->TURMA+TRB->DISCIP,"JBL_DATA1")
			dData2  := Posicione("JBL",1,xFilial("JBL")+TRB->CURSO+TRB->SERIE+TRB->HABILI+TRB->TURMA+TRB->DISCIP,"JBL_DATA2")

			if li > 58
				If lACALogo
					Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->LOC))
				Else
					Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
				Endif
				li := 06
				@ li++,000 PSAY  STR0017 //"Unidade                         Curso                                          Série Turma Disciplina                          C.H. Matric. Pagos  Não Pagos  Professor                                 Dt.Inicial Dt.Final"
				@ li++,000 PSAY __PrtThinLine()
			endif
			
			If Empty(dData1)
				dData1 := TRB->DTINI1
			Endif
			
			If Empty(dData2)
				dData2 := TRB->DTFIM1
			Endif
			
			While cLocal+cCurso+cSerie+cTurma+cDiscip+cProfe == TRB->(LOC+CURSO+SERIE+TURMA+DISCIP+PROFES) .And. TRB->(!Eof())
				nMatric++
				If TRB->( ACR920Pago( RA, CURSO, SERIE, HABILI, TURMA, DISCIP ) )
					nPago++
					aAdd( aAlunos, { TRB->RA, TRB->NOME, TRB->FONE, TRB->EMAIL, STR0018 }) //"Sim"
				Else
					nNaoPag++
					aAdd( aAlunos, { TRB->RA, TRB->NOME, TRB->FONE, TRB->EMAIL, STR0019 }) //"Não"
				Endif
				TRB->(dbSkip())
			Enddo
			
			If !Empty(aAlunos)
				@ li  ,000 PSAY Left(cDesloc,25)
				@ li  ,027 PSAY AllTrim(cCurso) + " - " + Alltrim(Left(cDcurso,30)) + " (" + cTurno + ")"
				@ li  ,084 PSAY cSerie
				@ li  ,092 PSAY cTurma
				@ li  ,096 PSAY Alltrim(Left(cDdiscip,30-Len(Alltrim(cDiscip)))) + " - " + Alltrim(cDiscip)
				@ li  ,131 PSAY nCarga  Picture "999"
				@ li  ,137 PSAY nMatric Picture "999"
				@ li  ,145 PSAY nPago   Picture "999"
				@ li  ,153 PSAY nNaoPag Picture "999"
				@ li  ,163 PSAY Left(Alltrim(cDProfe),35)
				@ li  ,200 PSAY dData1
				@ li++,211 PSAY dData2

				nTotMatCur  += nMatric
				nTotPagCur  += nPago
				nTotNPagCur += nNaoPag
				nMatric := 0
				nPago   := 0
				nNaoPag := 0
				nCont++
				If mv_par19 == 1
					li++                            
					if li <= 56
						@ li++,010 PSAY STR0020 //"Aluno                                                     Telefone        E-mail                          Pago Situacao     Curso Origem                               Serie Turma Turno      Unidade"
						@ li++,010 PSAY Replicate("-",217)
					endif	

					For nInd := 1 to Len(aAlunos)
						if li > 58
							If lACALogo
								Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->LOC))
							Else
								Cabec(Titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
							Endif
							li := 06
							@ li++,000 PSAY  STR0017 //"Unidade                         Curso                                          Série Turma Disciplina                          C.H. Matric. Pagos  Não Pagos  Professor                                 Dt.Inicial Dt.Final"
							@ li++,000 PSAY __PrtThinLine()
							
							@ li  ,000 PSAY Alltrim(cDesloc)
							@ li  ,027 PSAY AllTrim(cCurso) + " - " + Alltrim(Left(cDcurso,30)) + " (" + cTurno + ")"
							@ li  ,084 PSAY cSerie
							@ li  ,092 PSAY cTurma
							@ li  ,096 PSAY Alltrim(Left(cDdiscip,30-Len(Alltrim(cDiscip)))) + " - " + Alltrim(cDiscip)
							@ li  ,131 PSAY nCarga  Picture "999"
							@ li  ,137 PSAY nMatric Picture "999"
							@ li  ,145 PSAY nPago   Picture "999"
							@ li  ,153 PSAY nNaoPag Picture "999"
							@ li  ,163 PSAY Left(Alltrim(cDProfe),31) + " - " + cProfe
							@ li  ,200 PSAY dData1
							@ li++,211 PSAY dData2
							li++
							@ li++,010 PSAY STR0020 //"Aluno                                                                                     Telefone                      E-mail                                            Pago"
							@ li++,010 PSAY Replicate("-",184)
						endif
					
						@ li  ,010 PSAY aAlunos[nInd][1] //RA
						@ li  ,030 PSAY Left(aAlunos[nInd][2],68) //NOME
						@ li  ,100 PSAY aAlunos[nInd][3] Picture PesqPict("JA2","JA2_FRESID")
						@ li  ,130 PSAY Left(aAlunos[nInd][4],48) //EMAIL
						@ li++,180 PSAY aAlunos[nInd][5] //TRB->PAGO
					Next nInd
					@ li++,000 PSAY __PrtThinLine()
				Endif
				aAlunos := {}
			Endif
		Enddo
		If nTotMatCur > 0                              
			if mv_par19 == 2
				@ li++,000 PSAY __PrtThinLine()
			endif	
			@ li  ,000 PSAY STR0022 //"Total por Curso: "
			@ li  ,137 PSAY nTotMatCur  Picture "999"
			@ li  ,145 PSAY nTotPagCur  Picture "999"
			@ li++,153 PSAY nTotNPagCur Picture "999"
			if cLocal == TRB->LOC .And. TRB->(!Eof()) 
				@ li++,000 PSAY __PrtThinLine()			
			endif	
			nTotMatLoc  += nTotMatCur
			nTotPagLoc  += nTotPagCur
			nTotNPagLoc += nTotNPagCur
			nTotMatCur := 0
			nTotPagCur := 0
			nTotNPagCur:= 0
		Endif
	Enddo
	
	@ li++,000 PSAY __PrtThinLine()
	@ li  ,000 PSAY STR0021 //"Total por Unidade: "
	@ li  ,137 PSAY nTotMatLoc  Picture "999"
	@ li  ,145 PSAY nTotPagLoc  Picture "999"
	@ li++,153 PSAY nTotNPagLoc Picture "999"
	
	nTotMatGer  += nTotMatLoc
	nTotPagGer  += nTotPagLoc
	nTotNPagGer += nTotNPagLoc
	nTotMatLoc  := 0
	nTotPagLoc  := 0
	nTotNPagLoc := 0
	
	@ li++,000 PSAY __PrtThinLine()
Enddo

If nCont > 0
	
	@ li  ,000 PSAY STR0023 //"Total Geral: "
	@ li  ,137 PSAY nTotMatGer  Picture "999"
	@ li  ,145 PSAY nTotPagGer  Picture "999"
	@ li++,153 PSAY nTotNPagGer Picture "999"
	@ li++,000 PSAY __PrtThinLine()
	
	roda(0,"",cTamanho)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACR920PagoºAutor  ³Rafael Rodrigues    º Data ³ 14/JUL/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para verificar se o aluno ja pagou algum titulo da   º±±
±±º          ³dependencia da disciplina informada.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAR920                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACR920Pago( cRA, cCodCur, cPerLet, cHabili,cTurma, cDiscip )
Local lRet := .F.
Local cArqTrb := CriaTrab(,.F.)
Local cQuery := ""
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())             
Local lMySQL	:= "MySQL"$Upper(TCGetDB())   


JC7->( dbSetOrder(8) )
if JC7->( dbSeek( xFilial("JC7")+cRA+cCodCur+cPerLet+cHabili+cTurma+cDiscip ) )
	if ExistBlock("AC680DP")
		cQuery += "select count(*) quant "
		cQuery += "  from "
		cQuery += RetSQLName("SE1")+" SE1, "
		cQuery += RetSQLName("JBA")+" JBA "
		cQuery += " where E1_FILIAL  = '"+xFilial("SE1")+"' "
		cQuery += "   and JBA_FILIAL = '"+xFilial("JBA")+"' "
		cQuery += "   and E1_NUMRA   = '"+cRA+"' "
		cQuery += "   and JBA_CODDIS = '"+cDiscip+"' "
		cQuery += "   and E1_SALDO   = 0 "
		if lMSSQL
			cQuery += "   and E1_NRDOC   = '"+JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI )+"'+JBA_COD "
		elseif lMySQL
			cQuery += "   and E1_NRDOC   = Concat( '"+JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI )+"', JBA_COD ) "
		else
			cQuery += "   and E1_NRDOC   = '"+JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI )+"'||JBA_COD "
		endif
		cQuery += "   and JBA.D_E_L_E_T_ <> '*' "
		cQuery += "   and SE1.D_E_L_E_T_ <> '*' "
	else
		cQuery += "select count(*) quant "
		cQuery += "  from "
		cQuery += RetSQLName("SE1")+" SE1 "
		cQuery += " where E1_FILIAL  = '"+xFilial("SE1")+"' "
		cQuery += "   and E1_NUMRA   = '"+cRA+"' "
		cQuery += "   and E1_SALDO   = 0 "
		cQuery += "   and E1_NRDOC   = '"+JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_DISCIP )+"' "
		cQuery += "   and D_E_L_E_T_ <> '*' "
	endif
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "QUANT", "N", 10, 0 )

lRet := (cArqTrb)->QUANT > 0

(cArqTrb)->( dbCloseArea() )

Return lRet
