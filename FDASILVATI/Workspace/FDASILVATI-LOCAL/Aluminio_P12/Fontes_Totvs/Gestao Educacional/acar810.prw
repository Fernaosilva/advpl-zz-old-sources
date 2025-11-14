#INCLUDE "acar810.ch"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR810  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 07/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatório estatístico de presença que visa avaliar ³±±
±±³          ³ a quantidade de alunos quanto ao percentual de presença    ³±±
±±³          ³ nas aulas.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR810()              					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR810()

Local cString:= "JBE"
Local aOrd	 := {}
Local titulo := STR0001 //"Projeção Estatística de Presença"
Local cDesc1 := STR0002 //"Emite a projeção estatística de presença nas aulas, "
Local cDesc2 := STR0003 //"conforme os parametros informados"
Local Tamanho:= "M"

Private aReturn := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "ACR810"
Private wnrel   := "ACAR810"
Private nomeprog:= "ACAR810"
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
//³ mv_par01	 // Area De                                      ³
//³ mv_par02	 // Area Ate                                     ³
//³ mv_par03	 // Unidade De                                   ³
//³ mv_par04	 // Unidade Ate                                  ³
//³ mv_par05	 // Curso Padrao De                              ³
//³ mv_par06	 // Curso Padrao Ate                             ³
//³ mv_par07	 // Periodo Letivo De                            ³
//³ mv_par08	 // Periodo Letivo Ate                           ³
//³ mv_par09	 // Ano Letivo De                                ³
//³ mv_par10	 // Ano Letivo Ate                               ³
//³ mv_par11	 // Periodo do Ano De                            ³
//³ mv_par12	 // Periodo do Ano Ate                           ³
//³ mv_par13	 // Turno De                                     ³
//³ mv_par14	 // Turno Ate                                    ³
//³ mv_par15	 // Percentual de Presenca                       ³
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
Processa({||ACATRB810() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL810(@lEnd,titulo,wnRel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACATRB810 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 07/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB810()

Local cQuery  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho	       					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT "
cQuery += "JAH_CURSO  CURSO  , JAH_TURNO  TURNO  , JAH_UNIDAD LOC   , JC7_NUMRA  NUMRA , "
cQuery += "JA3_DESLOC DESLOC , JAF_DESC   DCURSO , JAF_AREA   AREA  , JAG_DESC   DAREA , "

cQuery += " Round( 100 - ( ( ( Select SUM(JCH.JCH_QTD) FALTAS
cQuery += "                 from "+RetSQLName("JCH")+" JCH "
cQuery += "                where JCH_FILIAL = '" + xFilial("JCH") +"' "
cQuery += "                  and JCH_NUMRA  = JC7_NUMRA "
cQuery += "                  and JCH_CODCUR = JC7_CODCUR "
cQuery += "                  and JCH_PERLET = JC7_PERLET "
cQuery += "                  and JCH_HABILI = JC7_HABILI "
cQuery += "                  and JCH_TURMA  = JC7_TURMA "
cQuery += "                  and JCH.D_E_L_E_T_ <> '*' ) / JAR_CARGA ) * 100 ), 1 ) as FREQUE "

cQuery += "  from "
cQuery += RetSQLName("JBE") + " JBE, "
cQuery += RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JA3") + " JA3, "
cQuery += RetSQLName("JAF") + " JAF, "
cQuery += RetSQLName("JAG") + " JAG, "
cQuery += RetSQLName("JAR") + " JAR, "
cQuery += RetSQLName("JC7") + " JC7 "

cQuery += " where JBE_FILIAL  = '" + xFilial("JBE") +"' "
cQuery += "   and JAH_FILIAL  = '" + xFilial("JAH") +"' "
cQuery += "   and JA3_FILIAL  = '" + xFilial("JA3") +"' "
cQuery += "   and JAF_FILIAL  = '" + xFilial("JAF") +"' "
cQuery += "   and JAG_FILIAL  = '" + xFilial("JAG") +"' "
cQuery += "   and JAR_FILIAL  = '" + xFilial("JAR") +"' "
cQuery += "   and JC7_FILIAL  = '" + xFilial("JC7") +"' "
cQuery += "   and JBE_PERLET Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += "   and JBE_ANOLET Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += "   and JBE_PERIOD Between '" + mv_par11+ "' and '" + mv_par12 + "' "
cQuery += "   and JAH_CURSO  Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += "   and JAH_UNIDAD Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += "   and JA3_CODLOC Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += "   and JAF_COD    Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += "   and JAF_AREA   Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += "   and JAG_CODIGO Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += "   and JC7_PERLET Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += "   and JBE_ATIVO  in ('1','2','5') "
cQuery += "   and JBE_CODCUR = JAH_CODIGO "
cQuery += "   and JAH_CURSO  = JAF_COD    "
cQuery += "   and JAH_VERSAO = JAF_VERSAO "
cQuery += "   and JAH_UNIDAD = JA3_CODLOC "
cQuery += "   and JBE_CODCUR = JAR_CODCUR "
cQuery += "   and JBE_PERLET = JAR_PERLET "
cQuery += "   and JBE_NUMRA  = JC7_NUMRA  "
cQuery += "   and JBE_CODCUR = JC7_CODCUR "
cQuery += "   and JBE_PERLET = JC7_PERLET "
cQuery += "   and JBE_HABILI = JC7_HABILI "
cQuery += "   and JBE_TURMA  = JC7_TURMA  "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
cQuery += "   and JAH.D_E_L_E_T_ <> '*' "
cQuery += "   and JA3.D_E_L_E_T_ <> '*' "
cQuery += "   and JAG.D_E_L_E_T_ <> '*' "
cQuery += "   and JAR.D_E_L_E_T_ <> '*' "
cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
cQuery += "   and JAF.D_E_L_E_T_ <> '*' "
cQuery += " order by JAH_UNIDAD, JAF_AREA, JAH_CURSO, JAH_TURNO, JC7_NUMRA "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
//Trabalha com 1 casa decimal para certeza do calculo de arredondamento.
TCSetField("TRB","FREQUE","N",3,1)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PROCREL810³ Autor ³ Priscila Arruda Prado ³ Data ³ 07/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL810()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR810   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL810(lEnd,titulo,wnRel,tamanho)
Local cLocal     := ""						//Codigo do Local
Local cArea      := ""						//Codigo da Area
Local cCurso     := ""						//Codigo do Curso
Local nCont      := 0     					//Contador de registros
Local li         := 80						//Controle de Linha
Local nTotAlu    := 0    					//Total de alunos por curso
Local nTotGer    := 0    					//Total de alunos geral
Local nQtdAlu    := 0						//Total de alunos por curso e turno.
Local lACALogo   := ExistBlock("ACALogo") 	//Verifica a existencia do Ponto de Entrada para o Logo.
Local nPercent   := mv_par15				//Percentual de Frequencia 
Local nMaior     := 0      					//Qtd de maiores ou iguais ao percentual informado
Local nMenor     := 0      					//Qtd de menores ao percentual informado
Local nSem       := 0      					//Qtd de alunos sem faltas

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

cLocal  := TRB->LOC
cArea   := TRB->AREA

while TRB->( !eof() )
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0014 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	cLocal  := TRB->LOC
	cArea   := TRB->AREA
	nCont++
	
	Cabec(Titulo,"Unidade: "+TRB->DESLOC,"Area   : "+Posicione("JAG",1,xFilial("JAG")+TRB->AREA,"JAG_DESC"),nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->LOC),Nil))
	li := 08

	while TRB->( !eof() .and. LOC+AREA == cLocal+cArea )
		
		li++
		@ li,000 PSAY + AllTrim(TRB->CURSO) + " - " + AllTrim(TRB->DCURSO)
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY + STR0015 +Substr(StrZero(mv_par15,3,0),1,3)+STR0016+Substr(StrZero(mv_par15,3,0),1,3)+STR0017 //"Período                               Total de            > "###"% de               < "###"% de                 Sem"
		li++
		@ li,000 PSAY + STR0018 //"                                      Alunos              Presenca                Presenca               Presenca"
		li++
		@ li,000 PSAY __PrtThinLine()
		
		cCurso 	:= TRB->CURSO
		
		While TRB->( !eof() .and. LOC+AREA+CURSO == cLocal+cArea+cCurso )
		
			cTurno  := TRB->TURNO
			nQtdAlu := 0
			nSem	:= 0
			nMaior	:= 0
			nMenor	:= 0
	
			While TRB->( !eof() .and. LOC+AREA+CURSO+TURNO == cLocal+cArea+cCurso+cTurno )
				IncRegua()
				
				nQtdAlu ++
				If TRB->FREQUE == 0
					nSem++
				ElseIf TRB->FREQUE >= nPercent
					nMaior++
				Else
					nMenor++
				Endif
				TRB->( DbSkip() )
			End
			
			li++
			@ li,000 PSAY Tabela("F5",cTurno,.F.)
			@ li,037 PSAY nQtdAlu Picture "999999"
			@ li,060 PSAY nMaior  Picture "999999"
			@ li,083 PSAY nMenor  Picture "999999"
			@ li,107 PSAY nSem    Picture "999999"
			nTotAlu += nQtdAlu
			if li > 55
				Cabec(Titulo,"...continuação","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->LOC),Nil))
				li := 08
			endif
		End
		if li > 08
			li++
			li++
			li++
		endif
		if li > 55
			Cabec(Titulo,"...continuação","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->LOC),Nil))
			li := 08
		endif
	End
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,100 PSAY STR0019 //"Total de Alunos: "
	@ li,121 PSAY nTotAlu Picture "999999"
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	nTotGer += nTotAlu
	nTotAlu := 0
	if li > 55
		Cabec(Titulo,"...continuação","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->LOC),Nil))
		li := 08
	endif
End

If nCont > 0
	@ li,000 PSAY STR0020 //"Total Geral: "
	@ li,020 PSAY nTotGer Picture "999999"
	li++
	@ li,000 PSAY __PrtThinLine()
	roda(0,"",Tamanho)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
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
