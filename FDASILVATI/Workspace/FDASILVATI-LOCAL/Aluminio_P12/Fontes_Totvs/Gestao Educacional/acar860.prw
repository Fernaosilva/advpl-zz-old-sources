#INCLUDE "acar860.ch"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR860  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 20/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatório com distribuição do número de candidatos,³±±
±±³          ³ por curso, ano letivo, período do ano, tipo de processo    ³±±
±±³          ³ seletivo, turno e sexo.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR860()              					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR860()

Local cString:= "JA6"
Local titulo := STR0001 //"Censo - Distribuição de candidatos por curso"
Local cDesc1 := STR0002 //"Emite o relatório com a distribuição do número de candidatos, "
Local cDesc2 := STR0003 //"por curso, ano letivo, período do ano, tipo de processo "
Local cDesc3 := STR0004 //"seletivo, turno e sexo, conforme os parâmetros informados."
Local Tamanho:= "M"

Private cArqTmp := ""
Private aReturn := {STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "ACR860"
Private wnrel   := "ACAR860"
Private nomeprog:= "ACAR860"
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
//³ mv_par01	 // Processo Seletivo De                         ³
//³ mv_par02	 // Processo Seletivo Ate                        ³
//³ mv_par03	 // Curso Padrao De                              ³
//³ mv_par04	 // Curso Padrao Ate                             ³
//³ mv_par05	 // Ano Letivo De                                ³
//³ mv_par06	 // Ano Letivo Ate                               ³
//³ mv_par07	 // Periodo do Ano De                            ³
//³ mv_par08	 // Periodo do Ano Ate                           ³
//³ mv_par09	 // Unidade De                                   ³
//³ mv_par10	 // Unidade Ate                                  ³
//³ mv_par11	 // Turno De                                     ³
//³ mv_par12	 // Turno Ate                                    ³
//³ mv_par13	 // Area De                                      ³
//³ mv_par14	 // Area Ate                                     ³
//³ mv_par15	 // Tipo De                                      ³
//³ mv_par16	 // Tipo Ate                                     ³
//³ mv_par17	 // Habilitacao De                               ³
//³ mv_par18	 // Habilitacao Ate                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ajustaSX()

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
Processa({||ACATRB860() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL860(@lEnd,titulo,wnRel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACATRB860 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 20/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB860()

Local cQuery     := ""

JA1->(DbSetOrder(1))
JA6->(DbSetOrder(1))
JA7->(DbSetOrder(1))
JAH->(DbSetOrder(1))
JAF->(DbSetOrder(1))
JAX->(DbSetOrder(3))
JAW->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho	       					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT   "
cQuery += "JAH.JAH_CURSO  CURSO , JA1.JA1_CODINS CODINS , JA6.JA6_ANOLET ANO  , JA6.JA6_PERLET PERIOD ,  JA6.JA6_TIPO TIPO , "
cQuery += "JAH.JAH_TURNO  TURNO , JA1.JA1_SEXO   SEXO   , JAF.JAF_DESC   DCURSO "

cQuery += "From  "
cQuery += RetSQLName("JA6")+" JA6, " 
cQuery += RetSQLName("JA1")+" JA1, "
cQuery += RetSQLName("JA7")+" JA7, "
cQuery += RetSQLName("JAF")+" JAF, "
cQuery += RetSQLName("JAX")+" JAX, "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAW")+" JAW  "

cQuery += " Where "
cQuery += " JA6.JA6_FILIAL  = '" + xFilial("JA6") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "
cQuery += " JA1.JA1_FILIAL  = '" + xFilial("JA1") +"' and "
cQuery += " JA7.JA7_FILIAL  = '" + xFilial("JA7") +"' and "
cQuery += " JAX.JAX_FILIAL  = '" + xFilial("JAX") +"' and "
cQuery += " JAW.JAW_FILIAL  = '" + xFilial("JAW") +"' and "

cQuery += "     JA6.JA6_CODIGO Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JA6.JA6_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JA6.JA6_PERLET Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += " and JA6.JA6_TIPO   Between '" + mv_par15+ "' and '" + mv_par16 + "' "
cQuery += " AND JAH.JAH_CURSO  Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par11+ "' and '" + mv_par12 + "' "
cQuery += " and JAF.JAF_COD    Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JAF.JAF_AREA   Between '" + mv_par13+ "' and '" + mv_par14 + "' "
cQuery += " and JAW.JAW_HABILI Between '" + mv_par17+ "' and '" + mv_par18 + "' "

cQuery += " and JA6.JA6_CODIGO = JA7.JA7_CODIGO  "
cQuery += " and JA7.JA7_CODCUR = JAH.JAH_CODIGO  "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD     "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO  "
cQuery += " and JAH.JAH_CODIGO = JAX.JAX_CODCUR  "
cQuery += " and JAX.JAX_CODCAN = JA1.JA1_CODINS  "
cQuery += " and JAX.JAX_ITEM = '01' "
cQuery += " and JAW.JAW_CURSO  = JAF.JAF_COD     "
cQuery += " and JAW.JAW_VERSAO = JAF.JAF_VERSAO  "
cQuery += " and JAW.JAW_PERLET = JA6.JA6_PERLET  "

cQuery += " and JA6.D_E_L_E_T_ = ' ' "
cQuery += " and JAH.D_E_L_E_T_ = ' ' "
cQuery += " and JA7.D_E_L_E_T_ = ' ' "
cQuery += " and JAF.D_E_L_E_T_ = ' ' "
cQuery += " and JAX.D_E_L_E_T_ = ' ' "
cQuery += " and JAW.D_E_L_E_T_ = ' ' "

cQuery += " Order by JAH.JAH_CURSO,JA1.JA1_CODINS,JA6.JA6_ANOLET,JA6.JA6_PERLET,JAH.JAH_TURNO"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PROCREL860³ Autor ³ Priscila Arruda Prado ³ Data ³ 18/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL860()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR860   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL860(lEnd,titulo,wnRel,tamanho)

Local cCurso      := ""
Local li          := 80
Local lACALogo    := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local cDiurno     := GetMv("MV_ACDIURN")
Local cNoturno    := GetMv("MV_ACNOTUR")
Local nFemD       := 0	// Total de alunos do sexo feminino no Diurno
Local nMasD       := 0 	// Total de alunos do sexo feminino no Diurno
Local nFemN       := 0	// Total de alunos do sexo feminino no Noturno
Local nMasN       := 0 	// Total de alunos do sexo feminino no Noturno
Local cTipo       := ""
Local nTotSexF    := 0
Local nTotSexM    := 0
Local nTotGeral   := 0
Local nTotFemD	  := 0
Local nTotFemN	  := 0
Local nTotMasD    := 0
Local nTotMasN	  := 0
Local nTCurSexF   := 0
Local nTCurSexM   := 0
Local nTotGeral2  := 0
Local nTotGFemD   := 0
Local nTotGFemN   := 0
Local nTotGMasD   := 0
Local nTotGMasN   := 0
Local nTGCurSexF  := 0
Local nTGCurSexM  := 0
Local nTotGeral3  := 0

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

While TRB->(!Eof())
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0013 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	if li > 50 .or. cCurso # TRB->CURSO	
		if li > 50
			Cabec(Titulo,"","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(""),NIL))
			li := 06
		endif
		li += 2
		@ li,000 PSAY STR0014 + TRB->CURSO + " - " + TRB->DCURSO  //"Curso: "
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0015 + TRB->ANO  //"Ano "
		@ li,030 PSAY STR0016 //"                      Diurno               Noturno                Total por Sexo              Total"
		li++
		@ li,030 PSAY STR0017 //"                     Fem.  Masc.          Fem.  Masc.               Fem.  Masc.               Geral"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
	endif
	
	cCurso  := TRB->CURSO
	cAno    := TRB->ANO
	cPeriod := TRB->PERIOD
	
	While TRB->( ! EoF() .And. cCurso + cAno + cPeriod == CURSO + ANO + PERIOD )
		IncRegua()
		cTipo := TRB->TIPO
		If TRB->SEXO == '2'
			If TRB->TURNO $ cDiurno
				nFemD++
			ElseIF TRB->TURNO $ cNoturno
				nFemN++
			Endif
		Else
			If TRB->TURNO $ cDiurno
				nMasD++
			ElseIF TRB->TURNO $ cNoturno
				nMasN++
			Endif
		Endif
		TRB->(dbSkip())
	Enddo     
		
	nTotSexF  := (nFemD + nFemN)
	nTotSexM  := (nMasD + nMasN)
	nTotGeral := (nTotSexF+nTotSexM)

	@ li,000 PSAY cAno + "/" + cPeriod
	@ li,009 PSAY AllTrim(Tabela("FV",cTipo,.F.))
	@ li,045 PSAY nFemD Picture "@E 999,999"
	@ li,052 PSAY nMasD Picture "@E 999,999"
	@ li,064 PSAY nFemN Picture "@E 999,999"
	@ li,073 PSAY nMasN Picture "@E 999,999"
	@ li,086 PSAY nTotSexF Picture "@E 999,999"
	@ li,095 PSAY nTotSexM Picture "@E 999,999"
	@ li++,120 PSAY nTotGeral Picture "@E 999,999"

	nTotFemD    += nFemD
	nTotFemN    += nFemN
	nTotMasD    += nMasD
	nTotMasN    += nMasN
	nTCurSexF   += nTotSexF
	nTCurSexM   += nTotSexM
	nTotGeral2  += nTotGeral

	nFemD  		:= 0
	nMasD 		:= 0
	nFemN  		:= 0
	nMasN 		:= 0
	
	if cCurso # TRB->CURSO

		@ li,000 PSAY __PrtThinLine()
		li ++
		@ li,000 PSAY STR0018 //"Total "
		@ li,045 PSAY nTotFemD Picture "@E 999,999"
		@ li,052 PSAY nTotMasD Picture "@E 999,999"
		@ li,064 PSAY nTotFemN Picture "@E 999,999"
		@ li,073 PSAY nTotMasN Picture "@E 999,999"
		@ li,086 PSAY nTCurSexF Picture "@E 999,999"
		@ li,095 PSAY nTCurSexM Picture "@E 999,999"
		@ li,120 PSAY nTotGeral2 Picture "@E 999,999"
		li++
		@ li,000 PSAY __PrtThinLine() 
		li++

		nTotGFemD   += nTotFemD 
		nTotGFemN	+= nTotFemN
		nTotGMasD	+= nTotMasD
		nTotGMasN	+= nTotMasN
		nTGCurSexF  += nTCurSexF
		nTGCurSexM  += nTCurSexM
		nTotGeral3  += nTotGeral2

		nTotFemD    := 0
		nTotFemN    := 0
		nTotMasD    := 0
		nTotMasN    := 0
		nTCurSexF   := 0
		nTCurSexM   := 0
		nTotGeral2  := 0

	endif

Enddo

If li <> 80
	@ li,000 PSAY STR0019 //"Total Geral"
	@ li,045 PSAY nTotGFemD Picture "@E 999,999"
	@ li,052 PSAY nTotGMasD Picture "@E 999,999"
	@ li,064 PSAY nTotGFemN Picture "@E 999,999"
	@ li,073 PSAY nTotGMasN Picture "@E 999,999"
	@ li,086 PSAY nTGCurSexF Picture "@E 999,999"
	@ li,095 PSAY nTGCurSexM Picture "@E 999,999"
	@ li,120 PSAY nTotGeral3 Picture "@E 999,999"
	li++
	@ li,000 PSAY __PrtThinLine()
	roda(0,"",Tamanho)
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
±±ºPrograma  ³ AJUSTASX ºAutor  ³ Otacilio A. Junior º Data ³ 06/02/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclusao de duas perguntas ao relatorio, referente a Habi- º±±
±±º          ³ litação do curso.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX()

//PutSx1(cPerg,"17","Habilitacao De" ," "," ","mv_chh" ,"C",006,0,0,"G","","",,,"mv_par17","","","","","","","")
//PutSx1(cPerg,"18","Habilitacao Até"," "," ","mv_chi" ,"C",006,0,0,"G","","",,,"mv_par18","","","","","","","")

Local aRegs:=	{}
Local _i   := 0
Local _j   := 0
Local nTam := 0

aadd(aRegs,{cPerg,"17","Habilitacao De" ,"","","mv_chh","C",006,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","JDK","S","","","",""})
aadd(aRegs,{cPerg,"18","Habilitacao Até","","","mv_chi","C",006,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","JDK","S","","","",""})

SX1->(dbSetOrder(1))  
nTam:= Len(SX1->X1_GRUPO)
For _i:=1 to Len(aRegs)
	IF SX1->( !dbSeek( Padr(aRegs[_i,1],nTam)+aRegs[_i,2] ) )
		SX1->(RecLock("SX1", .T. ))
		For _j:=1 to SX1->(FCount())
			If _j <= Len(aRegs[_i])
				SX1->(FieldPut(_j,aRegs[_i,_j]))
			Endif
		Next _J
		SX1->(MsUnlock())
	END
NEXT _I

Return
