#INCLUDE "acar840.ch" 
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR840  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 18/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatório com a perda de alunos do curso por turno,³±±
±±³          ³ sexo e período do ano.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR840()              					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR840()

Local cString:= "JA2"
Local aOrd	 := {}
Local titulo := STR0001 //"Censo - Perda de Alunos por Curso"
Local cDesc1 := STR0002 //"Emite o relatório com a perda de alunos do curso por turno,"
Local cDesc2 := STR0003 //"sexo e período do ano, conforme os parâmetros informados. "
Local Tamanho:= "M"

Private aReturn := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "ACR840"
Private wnrel   := "ACAR840"
Private nomeprog:= "ACAR840"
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
//³ mv_par01	 // Curso Padrao De                              ³
//³ mv_par02	 // Curso Padrao Ate                             ³
//³ mv_par03	 // Ano Letivo De                                ³
//³ mv_par04	 // Ano Letivo Ate                               ³
//³ mv_par05	 // Periodo do Ano De                            ³
//³ mv_par06	 // Periodo do Ano Ate                           ³
//³ mv_par07	 // Unidade De                                   ³
//³ mv_par08	 // Unidade Ate                                  ³
//³ mv_par09	 // Turno De                                     ³
//³ mv_par10	 // Turno Ate                                    ³
//³ mv_par11	 // Area De                                      ³
//³ mv_par12	 // Area Ate                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2," ",.F.,aOrd,,Tamanho)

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
Processa({||ACATRB840() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL840(@lEnd,titulo,wnRel,tamanho)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACATRB840 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 18/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB840()

Local cQuery     := ""

ProcRegua(2)

IncProc()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho	       					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT "
cQuery += "JBE.JBE_NUMRA NUMRA, JAH.JAH_CURSO CURSO, JAF.JAF_DESC DCURSO, JAR.JAR_ANOLET ANO, JBE.JBE_ATIVO ATIVO, "
cQuery += "JBE.JBE_TPTRAN TPTRAN, JAR.JAR_PERIOD PERIOD, JAH.JAH_TURNO TURNO, JA2.JA2_SEXO SEXO "

cQuery += "FROM  "+ RetSQLName("JAR") + " JAR , " + RetSQLName("JAH") + " JAH, "  + RetSQLName("JBE") + " JBE, "
cQuery += +RetSQLName("JAF")+" JAF, " + RetSQLName("JA2") + " JA2 "
	
cQuery += " WHERE JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JBE.D_E_L_E_T_ <> '*' "
cQuery += " and JAR.D_E_L_E_T_ <> '*' "

cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'"
cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"
cQuery += " and JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'"
cQuery += " and JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'"
cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'"

cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "
cQuery += " and JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " and JAR.JAR_PERLET = JBE.JBE_PERLET "
cQuery += " and JAR.JAR_HABILI = JBE.JBE_HABILI "

cQuery += " and JAH.JAH_CURSO  Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += " and JAF.JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAF.JAF_AREA   Between '" + mv_par11+ "' and '" + mv_par12 + "' "
cQuery += " and JBE.JBE_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JBE.JBE_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JBE.JBE_ATIVO IN ('3','6','7') "
	
cQuery += "Order by JAH.JAH_CURSO, JAR.JAR_ANOLET, JAR.JAR_PERIOD, JBE.JBE_ATIVO, "
cQuery += "JBE.JBE_TPTRAN, JAH.JAH_TURNO, JA2.JA2_SEXO"
	
cQuery := ChangeQuery(cQuery)

If Select("TRB") > 0
	TRB->(dbCloseArea)
Endif

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

IncProc()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PROCREL840³ Autor ³ Priscila Arruda Prado ³ Data ³ 18/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL840()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR840   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL840(lEnd,titulo,wnRel,tamanho)

Local cCurso     := ""
Local cDCurso    := ""
Local cAno       := ""
Local aTipos     := { STR0016, STR0017, STR0018 } 
Local li         := 80
Local nPos       := 0
Local nCntFor    := 0
Local nCont		 := 0
Local cabec1     := ""
Local cabec2     := ""
Local cDiurno    := GetMv("MV_ACDIURN")
Local cNoturno   := GetMv("MV_ACNOTUR")
Local aDados   := {}  

dbSelectArea("TRB")
TRB->(dbGoTop())
TRB->(dbEval( { || nCont ++ } ) )
TRB->(dbGoTop())    

SetRegua(nCont)

Do While TRB->(!Eof())

	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0008 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	If Li > 55
		Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(ExistBlock("ACALogo"), U_ACALogo(""),Nil))
    	Li := 6
	Endif
	
	If TRB->CURSO <> cCurso
		@ li,000 PSAY STR0012 + Alltrim(TRB->CURSO) + " - " + Alltrim(TRB->DCURSO) //"Curso: "
		li++
		@ li,000 PSAY __PrtThinLine()
	Endif

	Li++
	@ li,000 PSAY STR0013 + TRB->ANO //"Ano "
	@ li,030 PSAY STR0014 //"                      Diurno               Noturno                Total por Sexo              Total"
	li++
	@ li,030 PSAY STR0015 //"                     Fem.  Masc.          Fem.  Masc.               Fem.  Masc.               Geral"
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	
	cCurso  := TRB->CURSO
	cDCurso := TRB->DCURSO
	cAno    := TRB->ANO
	aDados  := {}

	do while TRB->(!Eof()) .and. TRB->CURSO + TRB->ANO = cCurso + cAno
	
		IncRegua()
		
		nPos := aScan( aDados, { |x| x[1] + x[2] = ;
		              If( TRB->ATIVO $ "6|7", "1", If( TRB->ATIVO = "3" .and. TRB->TPTRAN = "001", "2", "3")) + ;
		              TRB->PERIOD } )

		if nPos = 0
			aAdd( aDados, { If( TRB->ATIVO $ "6|7", "1", If( TRB->ATIVO = "3" .and. TRB->TPTRAN = "001", "2", "3")), ;
			                  TRB->PERIOD, ;
			                  If( TRB->TURNO $ cDiurno .and. TRB->SEXO = "2", 1, 0 ), ;
			                  If( TRB->TURNO $ cDiurno .and. TRB->SEXO = "1", 1, 0 ), ;
			                  If( TRB->TURNO $ cNoturno .and. TRB->SEXO = "2", 1, 0 ), ;
			                  If( TRB->TURNO $ cNoturno .and. TRB->SEXO = "1", 1, 0 ) } )
		else                         
			aDados[nPos][3] += If( TRB->TURNO $ cDiurno .and. TRB->SEXO = "2", 1, 0 )
			aDados[nPos][4] += If( TRB->TURNO $ cDiurno .and. TRB->SEXO = "1", 1, 0 )
			aDados[nPos][5] += If( TRB->TURNO $ cNoturno .and. TRB->SEXO = "2", 1, 0 )
			aDados[nPos][6] += If( TRB->TURNO $ cNoturno .and. TRB->SEXO = "1", 1, 0 )
		endif
	
		TRB->(dbSkip())
	enddo

    aSort( aDados,,,{ |x,y| x[1] + x[2] < y[1] + y[2] } )

	For nCntFor := 1 To Len(aDados)
		@ li,000 PSAY cAno + "/" + aDados[nCntFor][2]
		@ li,010 PSAY aTipos[Val(aDados[nCntFor][1])]
		@ li,047 PSAY aDados[nCntFor][3] Picture "@E 999,999"  //Diurno Feminino
		@ li,056 PSAY aDados[nCntFor][4] Picture "@E 999,999"  //Diurno Masculino
		@ li,071 PSAY aDados[nCntFor][5] Picture "@E 999,999"  //Noturno Feminino
		@ li,080 PSAY aDados[nCntFor][6] Picture "@E 999,999"  //Noturno Masculino
		@ li,099 PSAY aDados[nCntFor][3] + aDados[nCntFor][5] Picture "@E 999,999"
		@ li,108 PSAY aDados[nCntFor][4] + aDados[nCntFor][6] Picture "@E 999,999"
		@ li,123 PSAY aDados[nCntFor][3] + aDados[nCntFor][4] + aDados[nCntFor][5] + aDados[nCntFor][6] Picture "@E 999,999"
	    Li++
	Next nCntFor
	@ li,000 PSAY __PrtThinLine()
	li+=2
EndDo

if li # 80
	Roda(0,"",Tamanho)
endif	

Return Nil