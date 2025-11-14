#INCLUDE "acar800.ch" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR800	³ Autor ³ Airton Nakamura	     ³ Data ³ 22/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ relatorio de alunos jubilados                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico                        		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                                          ³ Data ³ 		     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR800()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cString:= "JA2"
private aOrd := {STR0001,STR0002} //"RA do Aluno"###"Nome do Aluno"
Private cTitulo := STR0003 //"RELATORIO DE ALUNOS JUBILADOS"
Private cDesc1 := STR0004 //"Emite o relatorio de alunos jubilados,"
Private cDesc2 := STR0005 //"conforme os parametros informados"
Private cDesc3 := ""
Private cTamanho:= "M"

Private cArqTmp := ""
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "ACR800"
Private wnrel   := "ACAR800"
Private nomeprog:= "ACAR800"
Private nLastKey:= 0
Private m_pag:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Variaveis utilizadas para parametros
//³ mv_par01    Curso Padrao De    ?
//³ mv_par02    Curso Padrao Ate   ?
//³ mv_par03    Periodo Letivo De  ?
//³ mv_par04    Periodo Letivo Ate ?
//³ mv_par05    Turma De           ?
//³ mv_par06    Turma Ate          ?
//³ mv_par07    Unidade De         ?
//³ mv_par08    Unidade Ate        ?
//³ mv_par09    Turno De           ?
//³ mv_par10    Turno Ate          ?
//³ mv_par11    Area De            ?
//³ mv_par12    Area Ate           ?
//³ mv_par13    Data               ?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,"",.F.,aOrd,,cTamanho)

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
Processa({||ACATRB800() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| PROCREL800( @lEnd, wnrel, cString ) } )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACATRB800³ Autor ³ Airton Nakamura       ³ Data ³ 22/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB800()

Local _aCampos	:= {}
Local dDtPar    := dDataBase

#IFDEF TOP
	Local cQuery 	:= ""
	Local cOrder 	:= ""
#ENDIF

if empty(mv_par13)
	dDtPar := MsDate()
else
	dDtPar := mv_par13
EndIf

Aadd(_aCampos,{"AREA"        	,"C",006,0})
Aadd(_aCampos,{"DAREA"      	,"C",060,0})
Aadd(_aCampos,{"CURSO"      	,"C",TamSX3("JBE_CODCUR")[1],0})
Aadd(_aCampos,{"DCURSO"     	,"C",050,0})
Aadd(_aCampos,{"TURMA"      	,"C",TamSX3("JBE_TURMA")[1],0})
Aadd(_aCampos,{"SERIE"      	,"C",002,0})
Aadd(_aCampos,{"HABILI"         ,"C",006,0})
Aadd(_aCampos,{"TURNO"      	,"C",020,0})
Aadd(_aCampos,{"DLOCAL"     	,"C",030,0})
Aadd(_aCampos,{"RA"         	,"C",015,0})
Aadd(_aCampos,{"NOME"        	,"C",060,0})
Aadd(_aCampos,{"UNIDADE"    	,"C",006,0})
Aadd(_aCampos,{"CURPAD"     	,"C",006,0})
Aadd(_aCampos,{"DCURPAD"     	,"C",050,0})
Aadd(_aCampos,{"VERSAO"      	,"C",003,0})
Aadd(_aCampos,{"DSERIE"    	,"C",TamSX3("JAR_DPERLE")[1], 0 })
Aadd(_aCampos,{"EMAIL"      	,"C", TamSX3("JA2_EMAIL")[1], 0 })
Aadd(_aCampos,{"FONE"       	,"C", TamSX3("JA2_FRESID")[1], 0 })
Aadd(_aCampos,{"PERIOD"       ,"C",TamSX3("JBE_PERIOD")[1], 0 })
Aadd(_aCampos,{"ANO"          ,"C",004,0})
Aadd(_aCampos,{"DTINI"        ,"D",TamSX3("JAR_DATA1")[1], 0 })
Aadd(_aCampos,{"DTFIM"        ,"D",TamSX3("JAR_DATA2")[1], 0 })

cArqTmp := CriaTrab(_aCampos,.T.)
dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )

If aReturn[8] = 1
	IndRegua ( "TRB",cArqTmp,"CURSO+SERIE+HABILI+TURMA+RA",,,STR0006) //"Selecionando Registros TRB... "
Else
	IndRegua ( "TRB",cArqTmp,"CURSO+SERIE+HABILI+TURMA+NOME",,,STR0006) //"Selecionando Registros TRB... "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF TOP
	DbSelectArea("JA2")
	DbSetOrder(1)
	DbGoTop()
	DbSelectArea("JBE")
	DbSetOrder(2)
	DbGoTop()
	DbSelectArea("JAH")
	DbSetOrder(1)
	DbGoTop()
	DbSelectArea("JA3")
	DbSetOrder(1)
	DbGoTop()
	DbSelectArea("JC7")
	DbSetOrder(1)
	DbGoTop()
	DbSelectArea("JAF")
	DbSetOrder(1)
	DbGoTop()
	DbSelectArea("JAG")
	DbSetOrder(1)
	DbGoTop()
	dbSelectArea("JAR")
	dbSetOrder(1)   // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
	DbGoTop()
	
	
	cInd := Criatrab(Nil,.F.)
	dbSelectArea("JBE")
	cKey	:= IndexKey()
	cFiltro := "AcaCurPad(JBE_CODCUR) >= '"+mv_par01+"' .And. AcaCurPad(JBE_CODCUR) <= '"+ mv_par02+"' .And. "
	cFiltro += "JBE_PERLET >= '"+mv_par03+"' .And. JBE_PERLET <= '"+ mv_par04+"' .And. "
	cFiltro += "JBE_TURMA  >= '"+mv_par05+"' .And. JBE_TURMA  <= '"+ mv_par06+"' "
	IndRegua("JBE",cInd,cKey,,cFiltro,STR0007)  //"Selecionando Registros JBE...   "
	dbGotop()
	
	cInd2   := Criatrab(Nil,.F.)
	dbSelectArea("JC7")
	cKeyJC7 := IndexKey()
	cFiltro := "AcaCurPad(JC7_CODCUR) >= '"+mv_par01+"' .And. AcaCurPad(JC7_CODCUR) <= '"+ mv_par02+"' .And. "
	cFiltro += "JC7_PERLET >= '"+mv_par03+"' .And. JC7_PERLET <= '"+ mv_par04+"' .And. "
	cFiltro += "JC7_CODLOC >= '"+mv_par07+"' .And. JC7_CODLOC <= '"+ mv_par08+"' .And. "
	cFiltro += "JC7_TURMA  >= '"+mv_par05+"' .And. JC7_TURMA  <= '"+ mv_par06+"' "
	IndRegua("JC7",cInd2,cKeyJC7,,cFiltro,STR0007)  //"Selecionando Registros JBE...   "
	dbGotop()
	
	cInd3   := Criatrab(Nil,.F.)
	dbSelectArea("JAR")
	cKeyJAR := IndexKey()
	cFiltro := "JAR_CODCUR >= '"+mv_par01+"' .And. JAR_CODCUR <= '"+ mv_par02+"' .And. "
	cFiltro += "JAR_PERLET >= '"+mv_par03+"' .And. JAR_PERLET <= '"+ mv_par04+"' "
	IndRegua("JAR",cInd3,cKeyJar,,cFiltro,STR0008) //"Selecionando Registros JAR...   "
	dbGotop()
	
	cInd1 := Criatrab(Nil,.F.)
	dbSelectArea("JAH")
	cKeyJAH	:= IndexKey()
	cFiltro := "JAH_CURSO >= '"+mv_par01+"' .And. JAH_CURSO <= '"+ mv_par02+"' .And. "
	cFiltro += "JAH_TURNO  >= '"+mv_par09+"' .And. JAH_TURNO  <= '"+ mv_par10+"' "
	IndRegua("JAH",cInd1,cKeyJAH,,cFiltro,STR0009)  //"Selecionando Registros JAH...   "
	dbGotop()
	
	While !Eof() .And. xFilial("JAH") == JAH_FILIAL
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Jubilamento somente para os cursos que ultrapassaram a data        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JBE")
		dbSeek( xFilial("JBE")+JAH->JAH_CODIGO )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa todos alunos do curso.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While xFilial("JBE")+JAH->JAH_CODIGO == JBE->JBE_FILIAL+JBE->JBE_CODCUR .And. !Eof()
			
			If JBE->JBE_ATIVO == "1"    // Grade ativa do aluno
				If (JA2->(dbSeek(xFilial("JA2")+JBE->JBE_NUMRA)))
					If (JC7->(dbSeek(xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA)))
						If (JA3->(dbSeek(xFilial("JA3")+JC7->JC7_CODLOC)))
							If (JAF->(dbSeek(xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO)))
								If (JAR->(dbSeek(xFilial("JAR")+JAH->JAH_CODIGO+JBE->JBE_PERLET+JBE->JBE_HABILI)))
									If AcJubila(JBE->JBE_NUMRA, JAH->JAH_CODIGO, dDtPar)
										DbSelectArea( "TRB" )
										RecLock( "TRB",.T. )
										TRB->AREA          	:= JAF->JAF_AREA
										TRB->DAREA          	:= JAG->JAG_DESC
										TRB->CURSO				:= JBE->JBE_CODCUR
										TRB->DCURSO				:= JAH->JAH_DESC
										TRB->SERIE         	:= JBE->JBE_PERLET
										TRB->HABILI         := JBE->JBE_HABILI
										TRB->DSERIE  		 	:= JAR->JAR_DPERLE
										TRB->TURMA				:= JBE->JBE_TURMA
										TRB->TURNO				:= JAH->JAH_TURNO
										TRB->DLOCAL				:= JA3->JA3_DESLOC
										TRB->RA					:= JA2->JA2_NUMRA
										TRB->NOME				:= JA2->JA2_NOME
										TRB->UNIDADE        	:= JAH->JAH_UNIDAD
										TRB->CURPAD  	     	:= JAH->JAH_CURSO
										TRB->DCURPAD 		 	:= JAF->JAF_DESC
										TRB->VERSAO 		 	:= JAH->JAH_VERSAO
										TRB->EMAIL         	:= JA2->JA2_EMAIL
										TRB->FONE         	:= JA2->JA2_FRESID
										TRB->PERIOD  	 		:= JBE->JBE_PERIOD
										TRB->ANO            	:= JBE->JBE_ANOLET
										TRB->DTINI			 := JAR->JAR_DATA1
										TRB->DTFIM			 := JAR->JAR_DATA2
										
										MsUnlock()
									EndIf
								Endif
							Endif
						Endif
					Endif
				Endif
			Endif
			DbSelectArea("JBE")
			DbSkip()
		EndDo
		
		dbSelectArea("JAH")
		dbSkip()
	EndDo
	
	dbSelectArea("JA2")
	RetIndex("JA2")
	dbSelectArea("JBE")
	RetIndex("JBE")
	dbSelectArea("JAH")
	RetIndex("JAH")
	dbSelectArea("JA3")
	RetIndex("JA3")
	dbSelectArea("JC7")
	RetIndex("JC7")
	dbSelectArea("JAF")
	RetIndex("JAF")
	dbSelectArea("JAG")
	RetIndex("JAG")
	dbSelectArea("JAR")
	RetIndex("JAR")
	
#ELSE
	If aReturn[8] = 1
		cOrder := "JAH.JAH_UNIDAD, JAF.JAF_AREA, JBE.JBE_PERLET, JBE.JBE_HABILI, JAH.JAH_TURNO, JAH.JAH_CURSO, JBE.JBE_CODCUR, JBE.JBE_TURMA, JA2.JA2_NUMRA "
	Else
		cOrder := "JAH.JAH_UNIDAD, JAF.JAF_AREA, JBE.JBE_PERLET, JBE.JBE_HABILI, JAH.JAH_TURNO, JAH.JAH_CURSO, JBE.JBE_CODCUR, JBE.JBE_TURMA, JA2.JA2_NOME "
	Endif
	
	cQuery := "SELECT DISTINCT "
	cQuery += "	JBE.JBE_CODCUR	CURSO, "
	cQuery += "	JBE.JBE_PERLET	SERIE, "
	cQuery += "	JBE.JBE_HABILI  HABILI, "
	cQuery += "	JAR.JAR_DPERLE	DSERIE, "
	cQuery += "	JAR.JAR_DATA1	DTINI, "
	cQuery += "	JAR.JAR_DATA2	DTFIM, "
	cQuery += "	JBE.JBE_TURMA	TURMA, "
	cQuery += "	JAH.JAH_TURNO	TURNO, "
	cQuery += "	JAH.JAH_DESC	DCURSO, "
	cQuery += "	JA2.JA2_NUMRA	RA, "
	cQuery += "	JA2.JA2_NOME	NOME, "
	cQuery += "	JA2.JA2_EMAIL	EMAIL, "
	cQuery += "	JA2.JA2_FRESID	FONE, "
	cQuery += "	JA3.JA3_DESLOC	DLOCAL, "
	cQuery += "	JBE.JBE_ANOLET	ANO, "
	cQuery += "	JBE.JBE_PERIOD	PERIOD, "
	cQuery += "	JBE.JBE_ATIVO	SITUACAO, "
	cQuery += "	JAH.JAH_CURSO	CURPAD, "
	cQuery += "	JAF.JAF_DESC	DCURPAD, "
	cQuery += "	JAF.JAF_AREA	AREA, "
	cQuery += "	JAG.JAG_DESC	DAREA, "
	cQuery += "	JAH.JAH_UNIDAD	UNIDADE, "
	cQuery += "	JBE.JBE_DTMATR	DTMATR, "
	cQuery += "	JAH.JAH_VERSAO VERSAO "
	
	cQuery += "FROM  "
	cQuery += "	" + RetSQLName("JBE") + " JBE, "
	cQuery += "	" + RetSQLName("JA2") + " JA2, "
	cQuery += "	" + RetSQLName("JAH") + " JAH, "
	cQuery += "	" + RetSQLName("JAR") + " JAR, "
	cQuery += "	" + RetSQLName("JA3") + " JA3, "
	cQuery += "	" + RetSQLName("JAF") + " JAF, "
	cQuery += "	" + RetSQLName("JAG") + " JAG "
	
	cQuery += "WHERE "
	cQuery += "	    JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'"
	cQuery += " and JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'"
	cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'"
	cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'"
	cQuery += " and JA3.JA3_FILIAL  = '" + xFilial("JA3") +"'"
	cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"
	cQuery += " and JAG.JAG_FILIAL  = '" + xFilial("JAG") +"'"
	
	cQuery += " and JBE.JBE_PERLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
	cQuery += " and JBE.JBE_TURMA  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
	
	cQuery += " and JAH.JAH_CURSO  Between '" + mv_par01+ "' and '" + mv_par02 + "'"
	cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par07+ "' and '" + mv_par08 + "'"
	cQuery += " and JAH.JAH_TURNO  Between '" + mv_par09+ "' and '" + mv_par10 + "'"
	
	cQuery += " and JAR.JAR_PERLET Between '" + mv_par03+ "' and '" + mv_par04 + "'"
	
	cQuery += " and JAF.JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02 + "'"
	cQuery += " and JAF.JAF_AREA   Between '" + mv_par11+ "' and '" + mv_par12 + "'"
	
	cQuery += " and JAG.JAG_CODIGO Between '" + mv_par11+ "' and '" + mv_par12 + "'"
	
	cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO"
	cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA"
	cQuery += " and JBE.JBE_PERLET = JAR.JAR_PERLET"
	cQuery += " and JBE.JBE_HABILI = JAR.JAR_HABILI"
	cQuery += " and JBE.JBE_ANOLET = JAR.JAR_ANOLET"
	cQuery += " and JBE.JBE_PERIOD = JAR.JAR_PERIOD"
	cQuery += " and JBE.JBE_ATIVO = '1'"
	
	cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD"
	cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO"
	
	cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO"
	
	cQuery += " and JAH.JAH_UNIDAD = JA3.JA3_CODLOC"
	
	cQuery += " and JAF.JAF_AREA   = JAG.JAG_CODIGO"
	
	cQuery += " and JA2.JA2_STATUS = '1' "
	
	cQuery += " and JBE.D_E_L_E_T_ <> '*'"
	cQuery += " and JA2.D_E_L_E_T_ <> '*'"
	cQuery += " and JAH.D_E_L_E_T_ <> '*'"
	cQuery += " and JAR.D_E_L_E_T_ <> '*'"
	cQuery += " and JA3.D_E_L_E_T_ <> '*'"
	cQuery += " and JAF.D_E_L_E_T_ <> '*'"
	cQuery += " and JAG.D_E_L_E_T_ <> '*'"
	
	cQuery += "	Order by "  + cOrder
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRBSQL", .F., .T.)
	
	TCSetField( "TRBSQL", "DTINI", "D", 8, 0 )
	TCSetField( "TRBSQL", "DTFIM", "D", 8, 0 )
	
	dbSelectArea("TRBSQL")
	ProcRegua(LastRec())
	dbGoTop()
	
	While !Eof()
		IncProc()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aluno esta jubilado.                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AcJubila(TRBSQL->RA, TRBSQL->CURSO, dDtPar)
			DbSelectArea( "TRB" )
			RecLock( "TRB",.T. )
			TRB->AREA    := TRBSQL->AREA
			TRB->DAREA   := TRBSQL->DAREA
			TRB->CURSO   := TRBSQL->CURSO
			TRB->DCURSO  := TRBSQL->DCURSO
			TRB->SERIE   := TRBSQL->SERIE
			TRB->HABILI  := TRBSQL->HABILI
			TRB->DSERIE  := TRBSQL->DSERIE
			TRB->TURMA   := TRBSQL->TURMA
			TRB->TURNO   := TRBSQL->TURNO
			TRB->DLOCAL  := TRBSQL->DLOCAL
			TRB->RA      := TRBSQL->RA
			TRB->NOME    := TRBSQL->NOME
			TRB->UNIDADE := TRBSQL->UNIDADE
			TRB->CURPAD  := TRBSQL->CURPAD
			TRB->DCURPAD := TRBSQL->DCURPAD
			TRB->VERSAO  := TRBSQL->VERSAO
			TRB->EMAIL   := TRBSQL->EMAIL
			TRB->FONE    := TRBSQL->FONE
			TRB->PERIOD  := TRBSQL->PERIOD
			TRB->ANO     := TRBSQL->ANO
			TRB->DTINI   := TRBSQL->DTINI
			TRB->DTFIM   := TRBSQL->DTFIM
			
			MsUnlock()
		Endif
		
		dbSelectArea("TRBSQL")
		dbSkip()
	EndDo

	TRBSQL->(DbCloseArea())
#ENDIF

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PROCREL5 ³ Autor ³ Airton Nakamura	     ³ Data ³ 22/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL5()    										                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ ACAR800   											                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL800(lEnd,wnrel,cString)
Local nTipo		:= 0
Local CbCont
local nGeral
local nUnidade
local cUnidade
local cDUnidade
local cArea
local cDArea
local cCurso
local cDCurso
local cCurVig
local cDCurVig
local cSerie
Local cHabilitacao
local cDSerie
local cTurno
local cDTurno
local cTurma
local cDTurma
local nAluno 	:= 0
local aUnidade := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li			:= 80
cbTxt		:= Space(10)
CbCont	:= 00

*****	   0	       1		     2		   3		    4		     5		   6		    7		     8		   9		   10	       11	     12		   13	       14	     15	      16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
*****   No. RA              Nome                                     Curso                                            E-Mail                                   Telefone
*****   999 999999999999999 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX (99)9999-9999
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nGeral	:= 0

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da impressao...    												      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While TRB->( !eof() )
	
	cUnidade	:= TRB->UNIDADE
	cDUnidade	:= Alltrim( TRB->DLOCAL )
	nUnidade	:= 0
	aUnidade	:= {}
	
	li := 80
	
	while TRB->( !eof() ) .and. TRB->UNIDADE == cUnidade
		
		cArea	:= TRB->AREA
		cDArea	:= Alltrim( TRB->DAREA )
		cCurso	:= TRB->CURPAD
		cDCurso	:= Alltrim( TRB->DCURPAD )
		cSerie	:= TRB->SERIE
		cHabilitacao := TRB->HABILI
		cDSerie	:= Alltrim( TRB->SERIE )
		cTurno	:= TRB->TURNO
		cDTurno	:= Alltrim( Tabela( "F5", TRB->TURNO, .F. ) )
		cCurVig	:= TRB->CURSO
		cDCurVig	:= TRB->DCURSO
		cTurma	:= TRB->TURMA
		cDTurma	:= Alltrim( TRB->TURMA )
		nAluno	:= 1
		
		If li < 50
			
			CabecTur()
			
		Else
			
			li := 80
			
		EndIf
		
		while TRB->( !eof() ) .and. TRB->UNIDADE == cUnidade .and. TRB->AREA == cArea .and. TRB->CURPAD == cCurso .and. TRB->SERIE == cSerie .And. TRB->HABILI == cHabilitacao .and. TRB->TURNO == cTurno .and. TRB->CURSO == cCurVig .and. TRB->TURMA == cTurma
			
			IncRegua()
			
			If li > 55
				
				li := 80
				CabecTur()
				
			EndIf
			
			if aScan( aUnidade, TRB->RA ) == 0
				aAdd( aUnidade, TRB->RA )
				nUnidade++
			endif
			
			@ ++li,000 psay StrZero( nAluno, 3 )
			@ li  ,004 psay TRB->RA
			@ li  ,020 psay Left( TRB->NOME, 56 )
			@ li  ,077 psay lower( left( TRB->EMAIL, 40 ) )
			@ li  ,118 psay Transform( TRB->FONE, "@R (99)9999-9999" )
			
			TRB->( dbskip() )
			
			nAluno++
			
		EndDo
		
	EndDo
	
	li++
	@ li++,000 psay __PrtThinLine()
	@ li++,000 psay STR0010 + Transform( nUnidade, "@E 999,999" ) + STR0011 + " (" + cUnidade + ' - ' + cDUnidade + ")" //"Total da Unidade.: "###" alunos"
	
EndDo

If Li != 80
	roda(CbCont,cbtxt,cTamanho)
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
DbSelectarea("TRB")
DbCloseArea()

Ferase(cArqTmp+GetDbExtension())
Ferase(cArqTmp+OrdBagExt())

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CabecTur ³ Autor ³ Airton Nakamura       ³ Data ³ 10/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime o cabecalho                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	    ³ ACAR800.                          				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CabecTur( lCont )
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
default lCont := .F.

if li > 60
	
	titulo := STR0012 + " - " + AllTrim(SM0->M0_NOME) + " - " + Posicione("JA3",1,xFilial("JA3") + TRB->UNIDADE,"JA3_DESLOC") //"RELATÓRIO DE ALUNOS JUBILADOS"
	Cabec(Titulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,if(lAcaLogo,U_ACALogo(TRB->UNIDADE),NIL))
	
	li := 5
endif

li++
@ li++,000 psay __PrtThinLine()
@ ++li,000 psay STR0013 + Alltrim( TRB->UNIDADE ) + ' - ' + Alltrim( TRB->DLOCAL )   //"Unidade: "
@ ++li,000 psay STR0014 + '(' + Alltrim( TRB->DAREA ) + ') ' + Alltrim( TRB->CURPAD ) + '/' + Alltrim( TRB->CURSO ) + ' - ' + Alltrim( TRB->DCURPAD ) //"Curso...: "
@ ++li,000 psay STR0015 + Left( Alltrim( TRB->TURNO ) + ' - ' + Tabela( "F5", TRB->TURNO, .F. ), 40 ) //"Turno...: "
@ li  ,040 psay STR0016 + TRB->PERIOD + '/' + TRB->ANO //"Período/Ano.: "
@ li  ,110 psay STR0017 + TrataData( TRB->DTINI ) //"Início..: "
@ ++li,000 psay STR0018 + Left( TRB->DSERIE, 25 ) //"Série...: "
@ li  ,040 psay STR0019 + Alltrim( TRB->TURMA ) //"Turma.......: "
@ li  ,110 psay STR0020 + TrataData( TRB->DTFIM ) //"Término.: "

If !Empty(TRB->HABILI)
	@ ++li,000 psay STR0023 + TRB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC") //"Data de jubilamento ate: "
EndIf

@ ++li,000 psay STR0021 + DTOC(mv_par13) //"Data de jubilamento ate: "
@ ++li,000 psay __PrtThinLine()
@ ++li,000 psay STR0022 //"No. RA              Nome                                                     E-Mail                                   Telefone"
@ ++li,000 psay __PrtThinLine()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ TrataData³ Autor ³ Rafael Rodrigues      ³ Data ³ 13/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a data com 2 casas para o ano...                   ³±±
±±³          ³ Fiz isso pois nem CTOD nem TRANSFORM estavam funcionando.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ ACAR250.                       				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TrataData( dData )
Return StrZero( Day( dData ), 2 ,0 ) + '/' + StrZero( Month( dData), 2, 0 ) + '/' + Subs( StrZero( Year( dData ), 4, 0 ), 3, 2 )
