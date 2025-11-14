#include "ACAR630.CH"
#include "PROTHEUS.CH"
#include "ACADEF.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR630	³ Autor ³ Priscila Arruda Prado ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a relacao de alunos que estao na resolucao 63 e      ³±±
±±³          ³ pagaram a re-matricula.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR630()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn   := { STR0004, 1, STR0005, 2, 2, 1, "",1 }	// Zebrado | Administracao
titulo    := STR0001								// Resolucao 63 Pagos
cDesc1    := STR0002								// Emite a listagem dos alunos que estao na resolucao 63 e
cDesc2    := STR0003								// pagaram a re-matricula, conforme os parametros informados
cString   := "JA2"
aOrd	  := {}
nLastKey  := 0
m_pag     := 1
wnrel	  := "ACAR630"
cDesc3    := ""
cPerg     := "ACR630"
nomeprog  := "ACAR630"
_cTamanho := "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Unidade De ?  ³
//³ mv_par02 Unidade Ate ? ³
//³ mv_par03 Curso De ?    ³
//³ mv_par04 Curso Ate ?   ³
//³ mv_par05 Serie De ?    ³
//³ mv_par06 Serie Ate?    ³
//³ mv_par07 Turma De ?    ³
//³ mv_par18 Turma Ate ?   ³
//³ mv_par09 RA De ?       ³
//³ mv_par10 RA Ate ?      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ajuste no dicionário para alterar descrição de pergunte()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX(cPerg)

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

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRB630() })

// Chamada da rotina de impressao do relat¢rio...
Processa({||PROCREL630() })

DbSelectArea("JA2")
RetIndex("JA2")
DbSelectArea("JA3")
RetIndex("JA3")
DbSelectArea("JAH")
RetIndex("JAH")
DbSelectArea("JBE")
RetIndex("JBE")
DbSelectArea("JAR")
RetIndex("JAR")
DbSelectArea("SE1")
RetIndex("SE1")

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB630³ Autor ³ Priscila Arruda Prado ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Especifico Academico              				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								            ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB630()
Local cQuery     := ""

cQuery := "SELECT "
cQuery += " JAR_ANOLET ANO   , JAR_PERIOD PERIODO , JAH_UNIDAD UNIDADE, "
cQuery += " JBE_CODCUR CURSO , JBE_TURMA  TURMA   , JA2_NUMRA  ALUNO  , "
cQuery += " JAH_DESC   DCURSO, JA2_NOME   NOME    , JA2_FRESID FONE1  , "
cQuery += " JA2_FCELUL FONE2 , JAR_DPMAX  QTDMAX  , JA3_DESLOC DESUNI , "
cQuery += " JBE_PERLET PERLET, JBE_HABILI HABILI "

cQuery += "From "
cQuery += RetSQLName("JAR")+" JAR, " 	// Periodo Letivo
cQuery += RetSQLName("JAH")+" JAH, "	// Curso Vigente
cQuery += RetSQLName("JA2")+" JA2, "	// Alunos
cQuery += RetSQLName("JA3")+" JA3, "	// Locais
cQuery += RetSQLName("JBE")+" JBE, "	// Header da Grade do Aluno
cQuery += RetSQLName("JAY")+" JAY  "

cQuery += " Where JAR_FILIAL  = '" + xFilial("JAR") +"' "
cQuery += "   and JAH_FILIAL  = '" + xFilial("JAH") +"' "
cQuery += "   and JA2_FILIAL  = '" + xFilial("JA2") +"' "
cQuery += "   and JA3_FILIAL  = '" + xFilial("JA3") +"' "
cQuery += "   and JBE_FILIAL  = '" + xFilial("JBE") +"' "
cQuery += "   and JAY_FILIAL  = '" + xFilial("JAY") +"' "

cQuery += "   and JAR_PERLET Between '" + mv_par05+ "' and '" + mv_par06 +"' "
cQuery += "   and JBE_TURMA  Between '" + mv_par07+ "' and '" + mv_par08 +"' "
cQuery += "   and JAH_CURSO  Between '" + mv_par03+ "' and '" + mv_par04 +"' "
cQuery += "   and JA2_NUMRA  Between '" + mv_par09+ "' and '" + mv_par10 +"' "
cQuery += "   and JA3_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 +"' "
cQuery += "   and JAR_ANOLET = '" + mv_par11+ "' "
cQuery += "   and JAR_PERIOD = '" + mv_par12+ "' "

cQuery += "   and JAH_CODIGO = JAR_CODCUR "
cQuery += "   and JBE_CODCUR = JAR_CODCUR "
cQuery += "   and JBE_PERLET = JAR_PERLET "
cQuery += "   and JBE_HABILI = JAR_HABILI "
cQuery += "   and JBE_NUMRA  = JA2_NUMRA "
cQuery += "   and JAH_UNIDAD = JA3_CODLOC "
cQuery += "   and JAH_CURSO  = JAY_CURSO "
cQuery += "   and JAH_VERSAO = JAY_VERSAO "
cQuery += "   and JBE_ATIVO  = '1' "
cQuery += "   and JBE_SITUAC = '2' "
cQuery += "   and JAY_STATUS = '1' "
cQuery += "   and JAY_CODDIS not in ( Select JCO_DISCIP  "
cQuery += "                             from "+RetSqlName("JCO")+" JCO "
cQuery += "                            where JCO_FILIAL = '"+xFilial("JCO")+"' "
cQuery += "                              and JCO_NUMRA  = JBE_NUMRA "
cQuery += "                              and JCO_CODCUR = JBE_CODCUR "
cQuery += "                              and JCO_DISCIP = JAY_CODDIS "
cQuery += "                              and JCO.D_E_L_E_T_ <> '*' ) "
cQuery += "   and JAY_CODDIS not in ( Select JC7_DISCIP  "
cQuery += "                             from "+RetSqlName("JC7")+" JC7 "
cQuery += "                            where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "                              and JC7_NUMRA  = JBE_NUMRA "
cQuery += "                              and JC7_CODCUR = JBE_CODCUR "
cQuery += "                              and JC7_DISCIP = JAY_CODDIS "
cQuery += "                              and JC7_SITUAC in ('1','2','8') "
cQuery += "                              and JC7.D_E_L_E_T_ <> '*' ) "

cQuery += "   and JAR.D_E_L_E_T_ <> '*' "
cQuery += "   and JAH.D_E_L_E_T_ <> '*' "
cQuery += "   and JA2.D_E_L_E_T_ <> '*' "
cQuery += "   and JA3.D_E_L_E_T_ <> '*' "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
cQuery += "   and JAY.D_E_L_E_T_ <> '*' "

cQuery += " Group by JAR_ANOLET, JAR_PERIOD , JAH_UNIDAD, JBE_CODCUR, JBE_TURMA, JA2_NUMRA, JAH_DESC, JA2_NOME, JA2_FRESID, JA2_FCELUL, JAR_DPMAX, JA3_DESLOC, JBE_PERLET, JBE_HABILI "

cQuery += " Having Count( distinct JAY_CODDIS ) > JAR_DPMAX "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

TcSetField("TRB","QTDMAX","N",2,0)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL630³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ PADRAO												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION PROCREL630()
Local cUnidade   := ""
Local cCurso     := ""
Local cPerlet    := ""
Local cHabilitacao := ""
Local cTurma     := ""
Local nContAlu   := 0 // Contador de DPs por aluno
Local nCont      := 0 // Contador de aluno por Serie
Local nContGer   := 0 // Totalizador de aluno
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local aDisBloq   := {}
Local lImpCurso  := .F.
Local nA         := 0
Local lImpPerLet := .F.
Local nQtdReg	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
cabec1 := " "
cabec2 := " "
cabec3 := " "
*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->( dbGoTop() )
While TRB->( !eof() )
	nQtdReg++
	TRB->( dbSkip() )
End

TRB->( dbGoTop() )

ProcRegua( nQtdReg )

While TRB->( !eof() )
	
	cUnidade  := TRB->UNIDADE
	cCurso    := TRB->CURSO
	lImpCurso := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quebra por Unidade/Curso. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While TRB->( !eof() .and. UNIDADE+CURSO == cUnidade+cCurso )
		
		cPerLet    := TRB->PERLET
		cHabilitacao := TRB->HABILI
		cTurma       := TRB->TURMA
		nCont       := 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por Unidade/Curso/Periodo Letivo/Turma.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While TRB->( !eof() .and. UNIDADE+CURSO+PERLET+HABILI+TURMA == cUnidade+cCurso+cPerLet+cHabilitacao+cTurma )
			
			IncProc(STR0028+Alltrim(Str(nContGer++))+'/'+Alltrim(Str(nQtdReg)))
			
			aDisBloq := {}
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o aluno esta bloqueado pelo numero maximo de DPs.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If AcBloq(TRB->ALUNO, TRB->CURSO, StrZero( Val( TRB->PERLET )-1, TamSX3("JBE_PERLET")[1] ), cHabilitacao, TRB->QTDMAX, @aDisBloq)
				
				nContAlu := 0
				nCont++
				
				// JAY (ordem 3) - JAY_FILIAL+JAY_CODDIS+JAY_CURSO+JAY_VERSAO
				aEval( aDisBloq, {|x| if( Empty( x[3] ), x[3] := Posicione("JAY",3,xFilial("JAY")+x[5]+Posicione("JAH",1,xFilial("JAH")+TRB->CURSO,"JAH_CURSO")+JAH->JAH_VERSAO,"JAY_PERLET"), nil ) } )
								
				Asort(aDisBloq,,, { |x,y| x[1] + x[2] + x[3] + x[5] < y[1] + y[2] + y[3] + y[5] })
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao dos cabecalhos do Curso ou Periodo Letivo/Turma.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lImpCurso
					If lAcaLogo
						Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
					Else
						Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
					EndIf
					
					li := 06
					
					@ li,000 PSAY STR0024 + TRB->DESUNI  // Unidade
					@ li,080 PSAY STR0025 + TRB->ANO + TRB->PERIODO  // Ano/Periodo:
					
					li+=2
					@ li,000 PSAY STR0013 + TRB->CURSO  // Curso
					@ li,014 PSAY TRB->DCURSO
					@ li,080 PSAY STR0014 + TRB->PERLET + "/" + TRB->TURMA  // Serie/Turma:
					
					If !Empty(TRB->HABILI)
						@ li,102 PSAY STR0026 + TRB->HABILI + " " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")  // "Habilitação: "
					EndIf
					
					lImpCurso := .F.
					
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao do cabecalho do Aluno.                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				li+=2
				@ li,000 PSAY STR0015 + TRB->ALUNO
				@ li,022 PSAY AllTrim(TRB->NOME)
				@ li,080 PSAY STR0016
				@ li,091 PSAY TRB->FONE1 Picture "@R (99)9999-9999"
				@ li,117 PSAY TRB->FONE2 Picture "@R (99)9999-9999"
				
				li+=2
				@ li,106 PSAY STR0017  // Matricula de DP
				li++
				@ li,000 PSAY STR0018  // Serie   Disciplina                                                                      C.H.   Situacao  Disciplina                                                                       C.H.    AASS
				li++
				@ li,000 PSAY Replicate ("_",220)
				li++
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao das disciplinas em Dependencia.                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nA := 1 To Len(aDisBloq)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Impressao do cabecalho padrao.                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If li > 60
						If lAcaLogo
							Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
						Else
							Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
						EndIf
						
						li := 08
					Endif
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Impressao dos dados da disciplina.                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					@ li,002 PSAY aDisBloq[nA][3]
					@ li,008 PSAY aDisBloq[nA][5]
					@ li,025 PSAY Left(Posicione("JAE",1,xFilial("JAE") + aDisBloq[nA][5],"JAE_DESC"), 60)
					@ li,088 PSAY Posicione("JAE",1,xFilial("JAE") + aDisBloq[nA][5],"JAE_CARGA")
					
					If aDisBloq[nA][6] $ '345'
						@ li,095 PSAY STR0019  // DP
					Else
						@ li,095 PSAY STR0020  // A CURSAR
					Endif
					
					/*/
					
					Somente serah tratado quando implementar conceito de concomitancia - AcBloq()
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se a DP esta sendo cursada.                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC7->(dbSetOrder(1))
					If JC7->(dbSeek(xFilial("JC7") + TRB->ALUNO + TRB->CURSO + TRB->PERLET + TRB->TURMA + aDisBloq[nA][5]))
						@ li,106 PSAY JC7->JC7_DISCIP
						@ li,124 PSAY Left(Posicione("JAE",1,xFilial("JAE") + JC7->JC7_DISCIP,"JAE_DESC"), 60)
						@ li,187 PSAY Posicione("JAE",1,xFilial("JAE") + JC7->JC7_DISCIP,"JAE_CARGA")
						@ li,195 PSAY Posicione("JBE",1,xFilial("JBE") + TRB->ALUNO + JC7->JC7_OUTCUR + JC7->JC7_OUTPER + JC7->JC7_OUTTUR,"JBE_ANOLET")
						@ li,199 PSAY Posicione("JBE",1,xFilial("JBE") + TRB->ALUNO + JC7->JC7_OUTCUR + JC7->JC7_OUTPER + JC7->JC7_OUTTUR,"JBE_PERIOD")
					EndIf
					
					/*/
					
					li++
					nContAlu++
					
				Next nA
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao do Numero de DPs do aluno x Numero maximo de DPs.  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				li++
				@ li,060 PSAY STR0021 + Substr(StrZero(nContAlu,2,0),1,2) + "x" + Substr(StrZero(TRB->QTDMAX,2,0),1,2)
				
			EndIf
			
			TRB->( dbSkip() )
		End  // Quebra por Unidade/Curso/Periodo Letivo/Turma.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do total de alunos do Periodo Letivo.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if nCont > 0
			li++
			@ li,079 PSAY STR0022 + Substr(StrZero(nCont,3,0),1,3)
			li++
		endif
	End  // Quebra por Unidade/Curso
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do total geral de alunos.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nContGer > 0 .and. nContAlu > 0
	li++
	@ li,082 PSAY STR0023 + Substr(StrZero(nContGer,3,0),1,3)
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectarea("TRB")
dbCloseArea()

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³WILKER VALLADARES   º Data ³ 07/OUT/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alterada a descricao do parametro mv_par12                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cPerg - Código do Pergunte                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX( cPerg )
Local nTam:= 0
SX1->( dbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
if SX1->( dbSeek( Padr(cPerg,nTam)+"12") ) // x1_grupo + x1_ordem
	if Alltrim( SX1->X1_PERGUNT ) <> STR0027
		RecLock("SX1", .F. )
		SX1->X1_PERGUNT := STR0027
		SX1->( msUnlock() )
	endif
endif

Return
