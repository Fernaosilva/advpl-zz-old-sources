#INCLUDE "ACAR620.CH"
#INCLUDE "PROTHEUS.CH"
   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR620	³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a relacao de alunos que estao na resolucao de DPs.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³02/10/02³------³ Revisao 								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR620()
Local cString := "JA2"
Local aOrd    := {}
Local wnrel   := "ACAR620"
Local cDesc1  := STR0002 //"Emite a listagem dos alunos que estao na resolucao DPs,"
Local cDesc2  := STR0003 //"conforme os parametros informados"
Local cDesc3  := ""

Private nLastKey  := 0
Private titulo    := STR0001 //"Projecao Resolucao DPs"
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg     := "ACR620"
Private nomeprog  := "ACAR620"			
Private _cTamanho := "G"
Private _cArqTmp  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Unidade de ?         ³
//³ mv_par02 Unidade ate ?        ³
//³ mv_par03 Curso Padrao de ?    ³
//³ mv_par04 Curso Padrao ate ?   ³
//³ mv_par05 Serie de ?           ³
//³ mv_par06 Serie ate?           ³
//³ mv_par07 Turma de ?           ³
//³ mv_par08 Turma ate ?    	  ³
//³ mv_par09 RA de ?              ³
//³ mv_par10 RA ate ?             ³
//³ mv_par11 Ano Letivo de ?      ³
//³ mv_par12 Ano Letivo ate ?     ³
//³ mv_par13 Periodo do Ano de ?  ³
//³ mv_par14 Periodo do Ano ate ? ³
//³ mv_par15 Area de ?            ³
//³ mv_par16 Area ate ?   	      ³
//³ mv_par17 Turno de ?           ³
//³ mv_par18 Turno ate ?   	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Processa( {|| ACATRB620() })

// Chamada da rotina de impressao do relat¢rio...
Processa( {|lEnd| PROCREL620(@lEnd,wnrel,cString) }, Titulo )

dbSelectArea("JA2")
RetIndex("JA2")
dbSelectArea("JA3")
RetIndex("JA3")
dbSelectArea("JAH")
RetIndex("JAH")
dbSelectArea("JAE")
RetIndex("JAE")
dbSelectArea("JBE")
RetIndex("JBE")

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB620³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ Especifico Academico                  				      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB620()
Local cQuery	:= ""

cQuery := "SELECT JBE_ANOLET ANO    , JBE_PERIOD PERIODO, JAH_UNIDAD UNIDADE, "
cQuery += "       JBE_CODCUR CURSO  , JBE_TURMA  TURMA  , JA2_NUMRA  ALUNO  , "
cQuery += "       JAH_DESC   DCURSO , JA2_NOME   NOME   , JA2_FRESID FONE1  , "
cQuery += "       JA2_FCELUL FONE2  , JAR_DPMAX  QTDMAX , JA3_DESLOC DESUNI , "
cQuery += "       JBE_PERLET PERLET , JBE_HABILI HABILI,  JAF_COD    CURPAD , JAF_VERSAO VERSAO , "
cQuery += "       JAF_DESC   DCURPAD "

cQuery += "  From "
cQuery += RetSQLName("JAR")+" JAR, " 	// Periodo Letivo
cQuery += RetSQLName("JAH")+" JAH, "	// Curso Vigente
cQuery += RetSQLName("JA2")+" JA2, "	// Alunos
cQuery += RetSQLName("JA3")+" JA3, "	// Locais
cQuery += RetSQLName("JBE")+" JBE, "	// Header da Grade do Aluno
cQuery += RetSQLName("JAF")+" JAF, "	// Curso Padrao
cQuery += RetSQLName("JAY")+" JAY "		// Disciplinas do Curso Padrao

cQuery += " Where JAR_FILIAL  = '" + xFilial("JAR") +"' "
cQuery += "   and JAH_FILIAL  = '" + xFilial("JAH") +"' "
cQuery += "   and JA2_FILIAL  = '" + xFilial("JA2") +"' "
cQuery += "   and JA3_FILIAL  = '" + xFilial("JA3") +"' "
cQuery += "   and JBE_FILIAL  = '" + xFilial("JBE") +"' "
cQuery += "   and JAF_FILIAL  = '" + xFilial("JAF") +"' "
cQuery += "   and JAY_FILIAL  = '" + xFilial("JAY") + "' "

cQuery += "   and JAF_COD    Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += "   and JAF_AREA   Between '" + mv_par15+ "' and '" + mv_par16 + "' "
cQuery += "   and JAH_TURNO  Between '" + mv_par17+ "' and '" + mv_par18 + "' "
cQuery += "   and JAH_UNIDAD Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += "   and JBE_PERLET Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += "   and JBE_TURMA  Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += "   and JBE_NUMRA  Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += "   and JA2_NUMRA  Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += "   and JA3_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += "   and JAR_ANOLET Between '" + mv_par11+ "' and '" + mv_par12 + "' "
cQuery += "   and JAR_PERIOD Between '" + mv_par13+ "' and '" + mv_par14 + "' "
cQuery += "   and JAY_CURSO  = JAF_COD "
cQuery += "   and JAY_VERSAO = JAF_VERSAO "
cQuery += "   and JAY_PERLET <= JBE_PERLET "
cQuery += "   and JAH_CURSO  = JAF_COD "
cQuery += "   and JAH_VERSAO = JAF_VERSAO "
cQuery += "   and JAR_CODCUR = JAH_CODIGO "
cQuery += "   and JAR_CODCUR = JBE_CODCUR "
cQuery += "   and JAR_PERLET = JBE_PERLET "
cQuery += "   and JAH_UNIDAD = JA3_CODLOC "
cQuery += "   and JBE_NUMRA  = JA2_NUMRA "
cQuery += "   and JBE_CODCUR = JAH_CODIGO "
cQuery += "   and JAY_STATUS = '1' "
cQuery += "   and JBE_ATIVO  = '1' "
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
cQuery += "   and JAF.D_E_L_E_T_ <> '*' "
cQuery += "   and JAY.D_E_L_E_T_ <> '*' "
cQuery += " group by "
cQuery += "       JBE_ANOLET, JBE_PERIOD, JAH_UNIDAD, JBE_CODCUR, JBE_TURMA, JA2_NUMRA, JAH_DESC, JA2_NOME, "
cQuery += "       JA2_FRESID, JA2_FCELUL, JAR_DPMAX, JA3_DESLOC, JBE_PERLET, JBE_HABILI, JAF_COD, JAF_VERSAO, JAF_DESC "
cQuery += "having count( distinct JAY_CODDIS ) > JAR_DPMAX "
cQuery += " order by JBE_ANOLET, JBE_PERIOD, JAH_UNIDAD, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JA2_NUMRA"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","QTDMAX","N",2,0)

	dbSelectArea("TRB")
	dbGoTop()

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL620³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PADRAO												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL620(lEnd,wnrel,cString)
Local lAcaLogo   := ExistBlock("ACALogo") 	// Verifica a existencia do Ponto de Entrada para o Logo.
Local nContAlu   := 0 						// Contador de DPs por aluno
Local nCont	     := 0 						// Contador de aluno por Serie
Local nContGer   := 0 						// Totalizador de aluno
Local cAno       := ""
Local cPeriodo   := ""
Local cUnidade   := ""
Local cCurso     := ""        
Local cPerlet    := ""
Local cHabilitacao := ""
Local cTurma     := ""
Local cabec1     := ""
Local cabec2     := ""
Local aDisBloq   := {}
Local nA         := 0
Local lImpCab    := .F.
Local cbCont
Local nQtdReg	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li	   := 80
m_pag  := 1
cbTxt  := Space(10)
cbCont := 00

*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

TRB->( dbGoTop() )
While TRB->( !eof() )
	nQtdReg++
	TRB->( dbSkip() )
End

TRB->( dbGoTop() )

ProcRegua( nQtdReg )

While TRB->( !eof() )
	
	If ( lEnd )
		@Prow()+1,001 PSAY STR0025 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	cAno     := TRB->ANO
	cPeriodo := TRB->PERIODO
	cUnidade := TRB->UNIDADE
	cCurso   := TRB->CURSO
	cPerLet  := TRB->PERLET
	cHabilitacao := TRB->HABILI
	cTurma   := TRB->TURMA
	lImpCab  := .T.
	nCont    := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quebra por Ano/Periodo/Unidade/Curso/Periodo Letivo/Turma.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While TRB->( !eof() .and. ANO+PERIODO+UNIDADE+CURSO+PERLET+HABILI+TURMA == cAno+cPeriodo+cUnidade+cCurso+cPerLet+cHabilitacao+cTurma )
		
		IncProc(STR0027+Alltrim(Str(nContGer+1))+'/'+Alltrim(Str(nQtdReg)))
		
		aDisBloq := {}

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aluno esta bloqueado pelo numero maximo de DPs.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AcBloq(TRB->ALUNO, TRB->CURSO, TRB->PERLET, cHabilitacao, TRB->QTDMAX, @aDisBloq)
		
			nContAlu := 0
			nCont    ++
			nContGer ++

			Asort(aDisBloq,,, { |x,y| x[1] + x[2] + x[3] + x[5] < y[1] + y[2] + y[3] + y[5] })

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do cabecalho do Curso.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lImpCab
			
				cCabec1 := PadC(AllTrim(STR0013+"- "+TRB->(ANO+PERIODO)+" - "+Alltrim(SM0->M0_NOME)+TRB->DESUNI),220) //"RELACAO DE ALUNOS x RESOLUCAO DPs"###" - "

				If lAcaLogo
					Cabec(titulo,cCabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
				Else
					Cabec(titulo,cCabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
				EndIf

				li := 08
				@ li,000 PSAY STR0026+"("+AllTrim(TRB->CURPAD)+"/"+TRB->VERSAO+")"+" - "+TRB->DCURPAD // "Curso Padrao/Versao: "
				li++
				@ li,000 PSAY STR0015+TRB->CURSO+" - "+TRB->DCURSO //"Curso Vigente: "
				li++
				@ li,000 PSAY STR0016+TRB->PERLET+"/"+TRB->TURMA //"Serie/Turma: "

				If !Empty(TRB->HABILI)
					@ li,025 PSAY STR0027 + TRB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")
				EndIf

				lImpCab := .f.
				
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do cabecalho do Aluno.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0017+AllTrim(TRB->ALUNO)+" - "+AllTrim(TRB->NOME) //"Aluno: "
			@ li,080 PSAY STR0018 //"Telefone: "
			@ li,091 PSAY Transform(TRB->FONE1,Iif(Empty(TRB->FONE1),"@!","@R (99)9999-9999"))
			@ li,117 PSAY Transform(TRB->FONE2,Iif(Empty(TRB->FONE2),"@!","@R (99)9999-9999"))

			li+=2
			@ li,000 PSAY STR0019 //"Serie   Disciplina                                                                      C.H.   "
			li++
			@ li,000 PSAY __PrtThinLine()
			li++

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao das disciplinas em Dependencia.                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nA := 1 To Len(aDisBloq)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao do cabecalho padrao.                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If li > 56
					
					If lAcaLogo
						Cabec(titulo,cCabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
					Else
						Cabec(titulo,cCabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
					EndIf
	
					li := 08
					
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao dos dados da disciplina.                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				@ li,000 PSAY aDisBloq[nA][3]  // Serie
				@ li,008 PSAY aDisBloq[nA][5]  // Codigo da Disciplina
				@ li,020 PSAY Alltrim(Posicione("JAE",1,xFilial("JAE") + aDisBloq[nA][5],"JAE_DESC"))
				@ li,89 PSAY Posicione("JAE",1,xFilial("JAE") + aDisBloq[nA][5],"JAE_CARGA")
				@ li,97 PSAY Iif(aDisBloq[nA][6]=="A",STR0021,STR0020) //"A CURSAR"#"DP"

				li++
				
				nContAlu++
	
			Next nA

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do Numero de DPs do aluno x Numero maximo de DPs.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			li++
			@ li,081 PSAY STR0022 + StrZero(nContAlu,2)+"x"+StrZero(TRB->QTDMAX,2) // Qtd. de Disciplinas do Aluno x Resolucao Dps: 
			
		EndIf

		TRB->( dbSkip() )
	End  // Quebra por Ano/Periodo/Unidade/Curso/Periodo Letivo/Turma.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do total de alunos do Periodo Letivo.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(nCont)
		li++
		@ li,101 PSAY STR0023+StrZero(nCont,3) //"Total de Alunos da Serie: "
		li++
	EndIf
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do total geral de alunos.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(nContGer)

	li++
	@ li,101 PSAY STR0024+StrZero(nContGer,3) //"Total Geral de Alunos: "

	roda(CbCont,cbtxt,_cTamanho)
	
EndIf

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
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("TRB")
dbCloseArea()

Return Nil
