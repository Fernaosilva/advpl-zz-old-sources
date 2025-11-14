#INCLUDE "acar870.ch" 
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR870  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 24/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatório com o número de alunos novos no curso por³±±
±±³          ³ ano letivo, período do ano, sexo e faixa etária.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR870()              					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR870()

Local cString := "JAR"
Local titulo  := STR0001 //"Censo - Distr. Alunos Novos/Curso"
Local cDesc1  := STR0002 //"Emite o relatório com o número de alunos novos no curso por "
Local cDesc2  := STR0003 //"ano letivo, período do ano, sexo e faixa etária, conforme "
Local cDesc3  := STR0004 //"os parâmetros informados."
Local Tamanho := "P"

Private aReturn  := {STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg    := "ACR870"
Private wnrel    := "ACAR870"
Private nomeprog := "ACAR870"
Private nLastKey := 0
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
//³ mv_par09	 // Area De                                      ³
//³ mv_par10	 // Area Ate                                     ³
//³ mv_par11	 // Faixa Etaria                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,{},,Tamanho)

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
Processa({||ACATRB870() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL870(@lEnd,titulo,wnRel,tamanho)})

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

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACATRB870 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 25/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB870()

Local cQuery     := ""

ProcRegua(2)

IncProc()

cQuery := "SELECT "
cQuery += "JAF.JAF_COD CURSO, JAF.JAF_DESC DCURSO, JAR.JAR_ANOLET ANO, JAR.JAR_PERIOD PERIOD, "
cQuery += "JBE.JBE_DTMATR DTMATR, JA2.JA2_DTNASC DTNASC, 0 IDADE, JA2.JA2_SEXO SEXO "

cQuery += "FROM  "+RetSQLName("JAR")+" JAR, " + RetSQLName("JBE") + " JBE, "
cQuery += +RetSQLName("JAF")+" JAF, " + RetSQLName("JA2") + " JA2, " + RetSQLName("JAH") + " JAH "

cQuery += " WHERE JAR.D_E_L_E_T_ <> '*' "
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JBE.D_E_L_E_T_ <> '*' "

cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'"
cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'"
cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"
cQuery += " and JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'"
cQuery += " and JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'"

cQuery += " and JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "

cQuery += " and JAR.JAR_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JAR.JAR_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += " and JAF.JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAF.JAF_AREA   Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += " and JBE.JBE_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JBE.JBE_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JAR.JAR_PERLET = '01' "
cQuery += " and JBE.JBE_ATIVO IN ('1','2','5')  "
cQuery += " and JA2.JA2_ALUNOV = '1' "

cQuery += " ORDER BY JAF.JAF_COD, JAR.JAR_ANOLET, JAR.JAR_PERIOD, JBE.JBE_DTMATR, JA2.JA2_DTNASC, JA2.JA2_SEXO "

cQuery := ChangeQuery(cQuery)

If Select("TRB") > 0
	TRB->(dbCloseArea())
Endif

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","DTMATR","D",8,0)
TcSetField("TRB","DTNASC","D",8,0)

IncProc()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PROCREL870³ Autor ³ Priscila Arruda Prado ³ Data ³ 18/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL870()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR870   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL870(lEnd,titulo,wnRel,tamanho)

Local aFaixas := AC870Faixa(MV_PAR11)
Local aTotais := {0,0,0,0,0,0} // nTotFem, nTotMasc, nTotCur, nTotGFem, nTotGMasc, nTotGCur
Local cCurso  := ""
Local cDCurso := ""
Local cAno    := ""
Local cPeriod := ""
Local cabec1  := ""
Local cabec2  := ""
Local li      := 80
Local nPos    := 0
Local nCntFor := 0
Local nIdade  := 0

If Len(aFaixas) = 0
 	MsgStop(STR0024) //"Faixa Etária informada nâo foi encontrada."
	Return
Endif

dbSelectArea("TRB")
SetRegua(TRB->(RecCount()))
TRB->(dbGoTop())    
Do While TRB->(!Eof())
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0014 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	If Li > 55
		Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(ExistBlock("ACALogo"), U_ACALogo(""),Nil))
    	Li := 6
	Endif

	If TRB->CURSO <> cCurso
		If !Empty(cCurso)
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(ExistBlock("ACALogo"), U_ACALogo(""),Nil))
	    	Li := 6
	  	Endif
		@ li,000 PSAY STR0015 + Alltrim(TRB->CURSO) + " - " + Alltrim(TRB->DCURSO) //"Curso: "
		li++
		@ li,000 PSAY __PrtThinLine()
	Endif

	If TRB->CURSO <> cCurso .or. TRB->ANO <> cAno
		li++       
		@ li,000 PSAY STR0016 //"Ano/Período   Faixa Etária            Total por Sexo              Total"
		li++
		@ li,000 PSAY STR0017 //"                                         Fem.  Masc.              Geral"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
	Endif

	cCurso  := TRB->CURSO
	cDCurso := TRB->DCURSO
	cAno    := TRB->ANO
	cPeriod := TRB->PERIOD
	aEval( aFaixas, { |x| x[3] := 0, x[4] := 0 } )
                      
	Do While TRB->(!Eof()) .and. TRB->CURSO + TRB->ANO + TRB->PERIOD = cCurso + cAno + cPeriod
	
		IncRegua()
		
		nIdade := Int( ( TRB->DTMATR - TRB->DTNASC ) / 365 )
		nPos := aScan(aFaixas, {|x| nIdade >= x[1] .and. nIdade <= x[2] })
		
		If nPos > 0
			If TRB->SEXO == '2'
				aFaixas[nPos][3]++
			ElseIf TRB->SEXO == '1'
				aFaixas[nPos][4]++
			Endif
		Endif

		TRB->(dbSkip())
	EndDo
	
	For nCntFor := 1 To Len(aFaixas)

		@ li,000 PSAY cAno + "/" + cPeriod
	
		If aFaixas[nCntFor][1] == 0
			@ li,013 PSAY STR0018 //" Até          "
			@ li,020 PSAY aFaixas[nCntFor][2] Picture "999"
		Else
			@ li,013 PSAY STR0019 //" Entre "
			@ li,020 PSAY aFaixas[nCntFor][1] Picture "999"
		Endif
				
		If aFaixas[nCntFor][2] == 999
			@ li,025 PSAY STR0020 //" ou mais "
		ElseIf aFaixas[nCntFor][1] <> 0
			@ li,025 PSAY STR0021  //" e "
			@ li,030 PSAY aFaixas[nCntFor][2] Picture "999"
		Endif
			
		@ li,035 PSAY aFaixas[nCntFor][3] Picture "@E 999,999"
		@ li,043 PSAY aFaixas[nCntFor][4] Picture "@E 999,999"
		@ li,062 PSAY (aFaixas[nCntFor][3]+aFaixas[nCntFor][4]) Picture "@E 999,999"
			
		li++
		aTotais[1] += aFaixas[nCntFor][3]  //Total Feminino
		aTotais[2] += aFaixas[nCntFor][4]  //Total Masculino
		aTotais[3] += aFaixas[nCntFor][3] + aFaixas[nCntFor][4]

		If Li > 55
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(ExistBlock("ACALogo"), U_ACALogo(""),Nil))
	    	Li := 6
		Endif

	Next nCntFor

	aTotais[4] += aTotais[1] //Total Geral Feminino
	aTotais[5] += aTotais[2] //Total Geral Masculino
	aTotais[6] += aTotais[3] //Total Geral Cursos
	
	If TRB->CURSO <> cCurso .or. TRB->ANO <> cAno

		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0022
		@ li,035 PSAY aTotais[1] Picture "@E 999,999"
		@ li,043 PSAY aTotais[2] Picture "@E 999,999"
		@ li,062 PSAY aTotais[3] Picture "@E 999,999"
		li++
		aTotais[1] := 0
		aTotais[2] := 0
		aTotais[3] := 0
		@ li,000 PSAY __PrtThinLine()
		li+=2
	Endif
EndDo

If aTotais[6] > 0
	@ li,000 PSAY STR0023
	@ li,035 PSAY aTotais[4] Picture "@E 999,999"
	@ li,043 PSAY aTotais[5] Picture "@E 999,999"
	@ li,062 PSAY aTotais[6] Picture "@E 999,999"
	li++
	@ li,000 PSAY __PrtThinLine()
Endif

Roda(0,"",Tamanho)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AC870Faixa³ Autor ³ Ivan Morelatto Tore   ³ Data ³ 21/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca Faixa Etaria no JB6  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC870Faixa(cCodFaixa)  								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR870   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC870Faixa(cCodFaixa)

Local aFaixas := {}

JB6->( dbSetOrder(1) )
JB6->( dbGoTop() )
JB6->( dbSeek(xFilial("JB6") + cCodFaixa) )
While JB6->( !Eof() ) .and. JB6->JB6_COD = cCodFaixa
	aAdd( aFaixas, { JB6->JB6_FAIXA1, JB6->JB6_FAIXA2, 0, 0 } )
	JB6->( dbSkip() )
End
If Len(aFaixas) > 0
	aFaixas[Len(aFaixas)][2] := 999
Endif

Return aFaixas