#INCLUDE "acar830.ch" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR830	³ Autor ³ Airton Nakamura       ³ Data ³ 21/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de distribuicao do numero de                     ³±±
±±³          ³ candidatos/alunos novos(ingressantes)   					  ³±±
±±³          ³ Censo - Q16 e Q20                        				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³              						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR830()
Local cDiurno  := GetMv("MV_ACDIURN")
Local cNoturno := GetMv("MV_ACNOTUR")

cArqTmp		:= ""
cString		:= "JBE"
wnrel		:= "ACAR830"
cDesc1		:= STR0001 //"Emite a listagem dos alunos de acordo com os "
cDesc2		:= STR0002 //"parametros informados"
cDesc3		:= ""
nLastKey	:= 0
m_pag   := 1
cTitulo		:= STR0003 //"CENSO - ALUNOS INGRESSANTES NO CURSO"
aReturn		:= {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
cPerg		:= "ACR830"
nomeprog	:= "ACAR830"
cTamanho	:= "M"
nCount      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

// Variaveis utilizadas para parametros
// mv_par01    Curso Padrao De         ?
// mv_par02    Curso Padrao Ate        ?
// mv_par03    Ano Letivo De           ?
// mv_par04    Ano Letivo Ate          ?
// mv_par05    Periodo do Ano De       ?
// mv_par06    Periodo do Ano Ate      ?
// mv_par07    Unidade De              ?
// mv_par08    Unidade Ate             ?
// mv_par09    Turno De                ?
// mv_par10    Turno Ate               ?
// mv_par11    Area De                 ?
// mv_par12    Area Ate                ?
// mv_par13    Tipo de Ingresso        ?

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,,.T., cTamanho)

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
Processa( {|| ACATRB830(cDiurno,cNoturno) } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| PROCREL830( @lEnd, wnrel, cString,cDiurno,cNoturno ) } )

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
±±³Fun‡„o	 ³ ACATRB830³ Autor ³ Airton Nakamura       ³ Data ³ 21/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico              				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB830(cDiurno,cNoturno)

Local cQuery     := ""
Local cStrTurno  := StrTran(cDiurno,"/","','")+"','"+StrTran(cNoturno,"/","','")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT   "
cQuery += "JAR.JAR_PERIOD PERIOD , JAR.JAR_ANOLET ANO    , JBE.JBE_NUMRA NUMRA  , JBE.JBE_ATIVO  ATIVO , JBE.JBE_TPTRAN TPTRAN, "
cQuery += "JAH.JAH_CURSO  CURSO  , JAH.JAH_TURNO  TURNO  , JAH.JAH_UNIDAD LOC   , JA2.JA2_SEXO   SEXO  , "
cQuery += "JAF.JAF_DESC   DCURSO , JAF.JAF_AREA   AREA   "

cQuery += "From  "+RetSQLName("JAR")+" JAR, " + RetSQLName("JAH") + " JAH, "  + RetSQLName("JBE") + " JBE, "
cQuery += +RetSQLName("JAF")+" JAF, " + RetSQLName("JA2") + " JA2 "

cQuery += " Where JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and "
cQuery += " JBE.JBE_FILIAL  = '" + xFilial("JBE") +"' and "

cQuery += " JAR.JAR_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JAR.JAR_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += " and JAF.JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAF.JAF_AREA   Between '" + mv_par11+ "' and '" + mv_par12 + "' "
cQuery += " and JBE.JBE_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JBE.JBE_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JBE.JBE_ATIVO IN ('1','2','5') "
cQuery += " and JAH.JAH_TURNO IN ('"+cStrTurno+"') "

If mv_par13 == 1
	cQuery += " and JBE.JBE_TPTRAN = '' "
ElseIf mv_par13 == 2
	cQuery += " and JBE.JBE_TPTRAN <> '' "
EndIf

cQuery += " and JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " and JAR.JAR_PERLET = JBE.JBE_PERLET "
cQuery += " and JAR.JAR_HABILI = JBE.JBE_HABILI "
cQuery += " and JAR.JAR_PERIOD = JBE.JBE_PERIOD "
cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO  "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "

cQuery += " and JAR.D_E_L_E_T_ <> '*' "
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JBE.D_E_L_E_T_ <> '*' "

cQuery += " Order by JAH.JAH_CURSO,JAR.JAR_ANOLET,JAR.JAR_PERIOD,JBE.JBE_TPTRAN"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
                                                                
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL830³ Autor ³ Airton Nakamura       ³ Data ³ 21/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso   	 ³ PADRAO									                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL830(lEnd,wnrel,cString,cDiurno,cNoturno)
Local cCurso     := ""
Local cAno		  := ""
Local cPeriod	  := ""
Local cTpTran	  := ""
Local li         := 80
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

Local nFemD		 := 0 // numero sexo feminino diurno
Local nFemN		 := 0 // numero sexo feminino noturno
Local nTCFemD	 := 0 // Total por curso de feminino diurno
Local nTCFemN	 := 0 // Total por curso de feminino noturno
Local nTGFemD	 := 0 // Total geral de feminino diurno
Local nTGFemN	 := 0 // Total geral de feminino noturno
Local nMasD		 := 0 // numero sexo masculino diurno
Local nMasN		 := 0 // numero sexo masculino noturno
Local nTCMasN	 := 0 // Total por curso de masculino diurno
Local nTCMasD	 := 0 // Total por curso de masculino diurno
Local nTGMasN	 := 0 // Total geral de masculino diurno
Local nTGMasD	 := 0 // Total geral de masculino diurno
Local nTotSexF	 := 0 // numero total do sexo feminino
Local nTCSexF	 := 0 // Total por curso do sexo feminino
Local nTGSexF	 := 0 // Total geral do sexo feminino
Local nTotSexM	 := 0 // numero total do sexo masculino
Local nTCSexM	 := 0 // Total por curso do sexo masculino
Local nTGSexM	 := 0 // Total geral do sexo masculino
Local nTotGeral  := 0 // total geral
Local nTCGeral   := 0 // Total geral por curso
Local nTGeral    := 0 // Total geral da listagem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGoTop()

count to nCount
DbGoTop()

if nCount == 0
	Return
endif

SetRegua( nCount )

While TRB->(!Eof())
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0011 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	cCurso 	:= TRB->CURSO
	
	Cabec(cTitulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->LOC),NIL))
	
	li := 06
	
	
	li+=2
	@ li,000 PSAY STR0012 + TRB->CURSO + STR0013 + TRB->DCURSO //"Curso: "###" - "
	li++
	
	cCurso := TRB->CURSO
	
	While cCurso == TRB->CURSO .And. TRB->(!Eof())
		
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0014
		@ li,030 PSAY STR0015
		li++
		@ li,030 PSAY STR0016
		li++
		@ li,000 PSAY __PrtThinLine()
		
		li++
		
		cAno := TRB->ANO
		
		While cCurso == TRB->CURSO .And. cAno == TRB->ANO .And. TRB->(!Eof()) .And. li < 56
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Contadores de registros por UNIDADE,AREA,CURSO,ANO,PERIODO   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			cPeriod:= TRB->PERIOD
			cTpTran:= TRB->TPTRAN
			
			While cCurso == TRB->CURSO .And. cAno == TRB->ANO .And. cPeriod == TRB->PERIOD .And. cTpTran == TRB->TPTRAN .And. TRB->(!Eof())
				
				IncRegua()
				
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
				
			EndDo
			
			nTotSexF := (nFemD + nFemN)
			nTotSexM := (nMasD + nMasN)
			nTotGeral:= (nTotSexF+nTotSexM)
			
			@ li,000 PSAY cAno + "/" + cPeriod
			
			If !Empty(cTpTran)
				If AllTrim(Tabela("FL",cTpTran,.F.)) <> ""
					@ li,010 PSAY AllTrim(Tabela("FL",cTpTran,.F.))//A descricao vem da tabela sx5
				EndIf
			EndIf
			
			@ li,067 PSAY nFemD Picture "@E 99,999"
			@ li,075 PSAY nMasD Picture "@E 99,999"
			@ li,084 PSAY nFemN Picture "@E 99,999"
			@ li,092 PSAY nMasN Picture "@E 99,999"
			@ li,102 PSAY nTotSexF  Picture "@E 99,999"
			@ li,110 PSAY nTotSexM  Picture "@E 99,999"
			@ li,121 PSAY nTotGeral Picture "@E 999,999"
			li++
			
			nTCFemD	 += nFemD
			nTCFemN	 += nFemN
			nTCMasN	 += nMasN
			nTCMasD	 += nMasD
			nTCSexF	 += nTotSexF
			nTCSexM	 += nTotSexM
			nTCGeral += nTotGeral
			
			nTGFemD	 += nFemD
			nTGFemN	 += nFemN
			nTGMasN	 += nMasN
			nTGMasD	 += nMasD
			nTGSexF	 += nTotSexF
			nTGSexM	 += nTotSexM
			nTGeral  += nTotGeral
			
			nFemD := 0
			nFemN := 0
			nMasD := 0
			nMasN := 0
			nTotSexF := 0
			nTotSexM := 0
			nTotGeral:= 0
			
		EndDo
		
		cAno   := TRB->ANO
		cPeriod:= TRB->PERIOD
		cTpTran:= TRB->TPTRAN
		
	EndDo
	
	If li < 56 .or. TRB->(Eof())
		
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0017
		@ li,067 PSAY nTCFemD  Picture "@E 99,999"
		@ li,075 PSAY nTCMasD  Picture "@E 99,999"
		@ li,084 PSAY nTCFemN  Picture "@E 99,999"
		@ li,092 PSAY nTCMasN  Picture "@E 99,999"
		@ li,102 PSAY nTCSexF  Picture "@E 99,999"
		@ li,110 PSAY nTCSexM  Picture "@E 99,999"
		@ li,121 PSAY nTCGeral Picture "@E 999,999"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		
		nTCFemD	 := 0
		nTCFemN	 := 0
		nTCMasN	 := 0
		nTCMasD	 := 0
		nTCSexF	 := 0
		nTCSexM	 := 0
		nTCGeral := 0
		
	EndIf
	
	
Enddo

If !Empty(nTGeral)

	@ li,000 PSAY STR0018
	@ li,067 PSAY nTGFemD  Picture "@E 99,999"
	@ li,075 PSAY nTGMasD  Picture "@E 99,999"
	@ li,084 PSAY nTGFemN  Picture "@E 99,999"
	@ li,092 PSAY nTCMasN  Picture "@E 99,999"
	@ li,102 PSAY nTGSexF  Picture "@E 99,999"
	@ li,110 PSAY nTGSexM  Picture "@E 99,999"
	@ li,121 PSAY nTGeral Picture "@E 999,999"
	li++
	@ li,000 PSAY __PrtThinLine()

EndIf

If Li <> 80
	roda( 0, Space(10), cTamanho )
EndIf

Return Nil
