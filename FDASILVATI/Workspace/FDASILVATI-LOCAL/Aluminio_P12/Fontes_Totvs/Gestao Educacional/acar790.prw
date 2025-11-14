#INCLUDE "acar790.ch"
#include "TOPCONN.CH"
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR790	³ Autor ³ Airton Nakamura	     ³ Data ³ 16/01/03³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ relatorio de log de alteracao de notas baseado no arquivo  ³±±
±±³          ³ JD7.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico                        		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Fabiana Leal Pereira (Inclusao Sub-Turma)³ Data ³ 10/01/06 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR790()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cString:= "JD7"
private aOrd := {STR0001,STR0002}  //"RA do Aluno"###"Nome do Aluno"
Private titulo := STR0003 //"RELATORIO DE LOG DE ALTERACOES DE NOTAS"
Private cDesc1 := STR0004 //"Emite o relatorio de log de alteracoes das notas,"
Private cDesc2 := STR0005 //"conforme os parametros informados"
Private cDesc3 := ""
Private Tamanho:= "G"

Private cArqTmp := ""
Private aReturn := { STR0006, 1,STR0007, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "ACR790"
Private wnrel   := "ACAR790"
Private nomeprog:= "ACAR790"
Private nLastKey:= 0
Private m_pag:= 1
Private lSubTurma := JBL->( FieldPos( "JBL_SUBTUR" ) > 0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³fazer ajustes no dicionario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Variaveis utilizadas para parametros
//³ mv_par01    Curso Padrao De    ?
//³ mv_par02    Curso Padrao Ate   ?
//³ mv_par03    Periodo Letivo De  ?
//³ mv_par04    Periodo Letivo Ate ?
//³ mv_par05    Turma De           ?
//³ mv_par06    Turma Ate          ?
//³ mv_par07    Ano Letivo De      ?
//³ mv_par08    Ano Letivo Ate     ?
//³ mv_par09    Periodo do Ano De  ?
//³ mv_par10    Periodo do Ano Ate ?
//³ mv_par11    Unidade De         ?
//³ mv_par12    Unidade Ate        ?
//³ mv_par13    Turno De           ?
//³ mv_par14    Turno Ate          ?
//³ mv_par15    Area De            ?
//³ mv_par16    Area Ate           ?
//³ mv_par17    Disciplina De      ?
//³ mv_par18    Disciplina Ate     ?
//³ mv_par19    RA De              ?
//³ mv_par20    RA Ate         	  ?
//³ mv_par21    Professor De    	  ?
//³ mv_par22    Professor Ate   	  ?
//³ mv_par23    Mais de um registro?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
Processa({||ACATRB790() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL5(@lEnd,titulo,wnRel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACATRB790³ Autor ³ Airton Nakamura       ³ Data ³ 17/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB790()

Local aCampos	:= {}
Local cQuery 	:= ""
Local lOracle	:= "ORACLE"$Upper( TCGetDB() )
Local nCont		:= 0
Local nField	:= 0
Local aTRA		:= {}
	
cQuery := "SELECT DISTINCT "
cQuery += " JAH.JAH_CODIGO CODCURVIG, JAH.JAH_CURSO CURSO    ,"
cQuery += " JD7.JD7_TURMA TURMA     , JD7.JD7_PERLET SERIE   ,"
cQuery += " JD7.JD7_NUMRA RA        , JA2.JA2_NOME NOME      ,"
cQuery += " JD7.JD7_CODDIS DISCIP   , JAE.JAE_DESC DDISCIP   ,"
cQuery += " JD7.JD7_NOTA NOTA       , JD7.JD7_DTALTE DTALTERA,"
cQuery += " JD7.JD7_HORA HORA       , JBE.JBE_ANOLET ANOLET  ,"
cQuery += " JBE.JBE_PERIOD PERIOD   , JAH.JAH_TURNO TURNO    ,"
cQuery += " JD7.JD7_CODMOT CODMOTIVO, JAH.JAH_UNIDAD UNIDADE ,"
cQuery += " JD7.JD7_MATPRF CODPROF	, JAF.JAF_AREA AREA      ,"
cQuery += " JAF.JAF_DESC DCURSO		, JAH.JAH_DESC DCURVIG	 ,"
cQuery += " JD7.JD7_CODAVA AVAL		, JBQ.JBQ_DESC DAVAL 	 ,"
cQuery += " JAG.JAG_DESC DAREA		, JA3.JA3_DESLOC DESLOC	 ,"
cQuery += " JD7.JD7_ATIVID ATIVID	, JDA.JDA_DESC DATIVID   ,"
cQuery += " JD7.JD7_HABILI HABILI,   " 

If lSubTurma
	cQuery += "JBL.JBL_SUBTUR  SUBTUR "
Else
	cQuery += "''              SUBTUR "
EndIF

cQuery += " FROM "
cQuery += RetSQLName("JA2")+" JA2, "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JD7")+" JD7 LEFT JOIN "
cQuery += RetSQLName("JDA")+" JDA ON "
cQuery += " JD7.JD7_CODAVA  = JDA.JDA_CODAVA "
cQuery += " AND JD7.JD7_CODCUR  = JDA.JDA_CODCUR "
cQuery += " AND JD7.JD7_PERLET  = JDA.JDA_PERLET "
cQuery += " AND JD7.JD7_HABILI  = JDA.JDA_HABILI "
cQuery += " AND JD7.JD7_ATIVID  = JDA.JDA_ATIVID "
cQuery += " AND JD7.JD7_TURMA   = JDA.JDA_TURMA  "
cQuery += " AND JD7.JD7_CODDIS  = JDA.JDA_CODDIS "
cQuery += " AND JDA.JDA_FILIAL = '"+ xFilial("JDA") +"'"	
cQuery += " AND JDA.D_E_L_E_T_ <> '*', "
cQuery += RetSQLName("JAE")+" JAE, "
cQuery += RetSQLName("JAG")+" JAG, "
cQuery += RetSQLName("JA3")+" JA3, "
cQuery += RetSQLName("JAF")+" JAF, "
cQuery += RetSQLName("JBQ")+" JBQ "

if lSubTurma
	cQuery += ", " + RetSQLName("JBL") + " JBL "
EndIf

cQuery += " WHERE "
cQuery += " JA2.JA2_FILIAL = '"+ xFilial("JA2") +"'"
cQuery += " AND JBE.JBE_FILIAL = '"+ xFilial("JBE") +"'"
cQuery += " AND JAH.JAH_FILIAL = '"+ xFilial("JAH") +"'"
cQuery += " AND JD7.JD7_FILIAL = '"+ xFilial("JD7") +"'"
cQuery += " AND JAE.JAE_FILIAL = '"+ xFilial("JAE") +"'"
cQuery += " AND JAG.JAG_FILIAL = '"+ xFilial("JAG") +"'"
cQuery += " AND JA3.JA3_FILIAL = '"+ xFilial("JA3") +"'"
cQuery += " AND JAF.JAF_FILIAL = '"+ xFilial("JAF") +"'"
cQuery += " AND JBQ.JBQ_FILIAL = '"+ xFilial("JBQ") +"'"

cQuery += " AND JAH.JAH_CURSO  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery += " AND JAH.JAH_TURNO  BETWEEN '"+mv_par13+"' AND '"+mv_par14+"'"
cQuery += " AND JAH.JAH_UNIDAD BETWEEN '"+mv_par11+"' AND '"+mv_par12+"'"
cQuery += " AND JA3.JA3_CODLOC BETWEEN '"+mv_par11+"' AND '"+mv_par12+"'"

cQuery += " AND JD7.JD7_PERLET BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
cQuery += " AND JD7.JD7_TURMA  BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
cQuery += " AND JD7.JD7_NUMRA  BETWEEN '"+mv_par19+"' AND '"+mv_par20+"'"
cQuery += " AND JD7.JD7_MATPRF BETWEEN '"+mv_par21+"' AND '"+mv_par22+"'"
cQuery += " AND JAE.JAE_CODIGO BETWEEN '"+mv_par17+"' AND '"+mv_par18+"'"
cQuery += " AND JAG.JAG_CODIGO BETWEEN '"+mv_par15+"' AND '"+mv_par16+"'"

cQuery += " AND JBE.JBE_PERLET BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
cQuery += " AND JBE.JBE_TURMA  BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
cQuery += " AND JBE.JBE_ANOLET BETWEEN '"+mv_par07+"' AND '"+mv_par08+"'"
cQuery += " AND JBE.JBE_PERIOD BETWEEN '"+mv_par09+"' AND '"+mv_par10+"'"

cQuery += " AND JA3.JA3_CODLOC  = JAH.JAH_UNIDAD "
cQuery += " AND JAH.JAH_CODIGO  = JD7.JD7_CODCUR "
cQuery += " AND JAH.JAH_CODIGO  = JBE.JBE_CODCUR "
cQuery += " AND JAE.JAE_CODIGO  = JD7.JD7_CODDIS "
cQuery += " AND JBE.JBE_NUMRA   = JD7.JD7_NUMRA  "
cQuery += " AND JBE.JBE_CODCUR  = JD7.JD7_CODCUR "
cQuery += " AND JBE.JBE_PERLET  = JD7.JD7_PERLET "
cQuery += " AND JBE.JBE_HABILI  = JD7.JD7_HABILI "
cQuery += " AND JBE.JBE_TURMA   = JD7.JD7_TURMA  "
cQuery += " AND JAH.JAH_CURSO   = JAF.JAF_COD    "
cQuery += " AND JAH.JAH_VERSAO  = JAF.JAF_VERSAO "
cQuery += " AND JAF.JAF_AREA    = JAG.JAG_CODIGO "
cQuery += " AND JA2.JA2_NUMRA   = JD7.JD7_NUMRA  "
cQuery += " AND JD7.JD7_CODAVA  = JBQ.JBQ_CODAVA "
cQuery += " AND JD7.JD7_CODCUR  = JBQ.JBQ_CODCUR "
cQuery += " AND JD7.JD7_PERLET  = JBQ.JBQ_PERLET "
cQuery += " AND JD7.JD7_HABILI  = JBQ.JBQ_HABILI "

cQuery += " AND JA2.D_E_L_E_T_ <> '*'"
cQuery += " AND JBE.D_E_L_E_T_ <> '*'"
cQuery += " AND JAH.D_E_L_E_T_ <> '*'"
cQuery += " AND JD7.D_E_L_E_T_ <> '*'"
cQuery += " AND JAE.D_E_L_E_T_ <> '*'"
cQuery += " AND JAG.D_E_L_E_T_ <> '*'"
cQuery += " AND JA3.D_E_L_E_T_ <> '*'"
cQuery += " AND JAF.D_E_L_E_T_ <> '*'"
cQuery += " AND JBQ.D_E_L_E_T_ <> '*'" 

if lSubTurma
	cQuery += " AND JBL.JBL_FILIAL  = '" + xFilial("JBL") +"' "
	cQuery += " AND JBL.JBL_CODCUR = JAH.JAH_CODIGO "
	cQuery += " AND JBL.JBL_PERLET = JD7.JD7_PERLET "
	cQuery += " AND JBL.JBL_HABILI = JD7.JD7_HABILI " 
	cQuery += " AND JBL.JBL_TURMA = JD7.JD7_TURMA "
	cQuery += " AND JBL.JBL_CODDIS = JD7.JD7_CODDIS "
	cQuery += " AND JBL.JBL_MATPRF = JD7.JD7_MATPRF "	
	cQuery += " AND JBL.JBL_SUBTUR  Between '" + mv_par24 + "' and '" + mv_par25 + "'"	
	cQuery += " AND JBL.D_E_L_E_T_ <> '*'"
EndIf

If aReturn[8]== 1
	cQuery += " ORDER BY JAH.JAH_UNIDAD,JAF.JAF_AREA,JAH.JAH_CURSO,JAH.JAH_CODIGO,JD7.JD7_PERLET,JD7.JD7_HABILI,JD7.JD7_TURMA,JD7.JD7_CODDIS,SUBTUR,JD7.JD7_MATPRF,JD7.JD7_NUMRA,JD7.JD7_CODAVA,JD7.JD7_ATIVID, JD7.JD7_DTALTE, JD7.JD7_HORA"  //UNIDADE+AREA+CURSO PADRAO+CURSO VIGENTE+SERIE+TURMA+DISCIPLINA+SUBTUR+PROFESSOR+RA
Else
	cQuery += " ORDER BY JAH.JAH_UNIDAD,JAF.JAF_AREA,JAH.JAH_CURSO,JAH.JAH_CODIGO,JD7.JD7_PERLET,JD7.JD7_HABILI,JD7.JD7_TURMA,JD7.JD7_CODDIS,SUBTUR,JD7.JD7_MATPRF,JA2.JA2_NOME,JD7.JD7_NUMRA,JD7.JD7_CODAVA,JD7.JD7_ATIVID, JD7.JD7_DTALTE, JD7.JD7_HORA" //UNIDADE+AREA+CURSO PADRAO+CURSO VIGENTE+SERIE+TURMA+DISCIPLINA+SUBTUR+PROFESSOR+NOME
Endif

cQuery := ChangeQuery(cQuery)

If mv_par23 <> 1

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

	TcSetField("TRB","DTALTERA","D")
	TcSetField("TRB","CONT","N",3,0)

Else
                                                                    
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB001", .F., .T.)

	TcSetField("TRB001","DTALTERA","D")
	TcSetField("TRB001","CONT","N",3,0)

	Aadd(aCampos,{"CODCURVIG"   	,"C",TamSX3("JAH_CODIGO")[1],0})
	Aadd(aCampos,{"DCURVIG"  		,"C",TamSX3("JAH_DESC")[1],0})
	Aadd(aCampos,{"CURSO"       	,"C",TamSX3("JAH_CURSO")[1],0})
	Aadd(aCampos,{"DCURSO"  		,"C",TamSX3("JAF_DESC")[1],0})
	Aadd(aCampos,{"TURMA"       	,"C",TamSX3("JD7_TURMA")[1],0})
	Aadd(aCampos,{"SERIE"       	,"C",TamSX3("JD7_PERLET")[1],0})
	Aadd(aCampos,{"HABILI"          ,"C",TamSX3("JD7_HABILI")[1],0})
	Aadd(aCampos,{"RA"          	,"C",TamSX3("JD7_NUMRA")[1],0})
	Aadd(aCampos,{"NOME"        	,"C",TamSX3("JA2_NOME")[1],0})
	Aadd(aCampos,{"DISCIP"      	,"C",TamSX3("JAE_CODIGO")[1],0})
	Aadd(aCampos,{"DDISCIP"     	,"C",TamSX3("JAE_DESC")[1],0})
	Aadd(aCampos,{"NOTA"        	,"N",TamSX3("JD7_NOTA")[1],TamSX3("JD7_NOTA")[2]})
	Aadd(aCampos,{"DTALTERA"    	,"D",TamSX3("JD7_DTALTE")[1],0})
	Aadd(aCampos,{"HORA"        	,"C",TamSX3("JD7_HORA")[1],0})
	Aadd(aCampos,{"ANOLET"      	,"C",TamSX3("JBE_ANOLET")[1],0})
	Aadd(aCampos,{"PERIOD"      	,"C",TamSX3("JBE_PERIOD")[1],0})
	Aadd(aCampos,{"TURNO"       	,"C",TamSX3("JAH_TURNO")[1],0})
	Aadd(aCampos,{"CODMOTIVO"		,"C",TamSx3("YP_CHAVE")[1],0})
	Aadd(aCampos,{"UNIDADE"     	,"C",TamSX3("JAH_UNIDAD")[1], 0 })
	Aadd(aCampos,{"CODPROF"     	,"C",TamSX3("JD7_MATPRF")[1], 0 })
	Aadd(aCampos,{"AREA"   			,"C",TamSX3("JAG_CODIGO")[1],0})
	Aadd(aCampos,{"DAREA"  			,"C",TamSX3("JAG_DESC")[1],0})
	Aadd(aCampos,{"AVAL"        	,"C",TamSX3("JD7_CODAVA")[1],0})
	Aadd(aCampos,{"DAVAL"       	,"C",TamSX3("JBQ_DESC")[1],0})
	Aadd(aCampos,{"ATIVID"      	,"C",TamSX3("JD7_ATIVID")[1],0})
	Aadd(aCampos,{"DATIVID"     	,"C",TamSX3("JDA_DESC")[1],0})
	Aadd(aCampos,{"DESLOC"     		,"C",TamSX3("JA3_DESLOC")[1],0})
	If lSubTurma
		Aadd(aCampos,{"SUBTUR"     	,"C",TamSX3("JBL_SUBTUR")[1],0})
	Else
		Aadd(aCampos,{"SUBTUR"     	,"C",04,0})	
	EndIF
	
	cArqTmp := CriaTrab(aCampos,.T.)
	dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )
    
	If aReturn[8] = 1
		IndRegua ( "TRB",cArqTmp,"UNIDADE+AREA+CURSO+CODCURVIG+SERIE+HABILI+TURMA+DISCIP+SUBTUR+CODPROF+RA+AVAL+ATIVID+DTOS(DTALTERA)+HORA",,,STR0009) //"Selecionando Registros TRB... "
	Else
		IndRegua ( "TRB",cArqTmp,"UNIDADE+AREA+CURSO+CODCURVIG+SERIE+HABILI+TURMA+DISCIP+SUBTUR+CODPROF+NOME+AVAL+ATIVID+DTOS(DTALTERA)+HORA",,,STR0009) //"Selecionando Registros TRB... "
	Endif
	
	TRB001->( dbGoTop() )
			                                          
	while TRB001->( !Eof() )
	    
		if aReturn[8] = 1
			cChave := TRB001->( UNIDADE+AREA+CURSO+CODCURVIG+SERIE+HABILI+TURMA+DISCIP+SUBTUR+CODPROF+RA+AVAL+ATIVID )
			bWhile := {|| TRB001->( UNIDADE+AREA+CURSO+CODCURVIG+SERIE+HABILI+TURMA+DISCIP+SUBTUR+CODPROF+RA+AVAL+ATIVID ) == cChave }
		else
			cChave := TRB001->( UNIDADE+AREA+CURSO+CODCURVIG+SERIE+HABILI+TURMA+DISCIP+SUBTUR+CODPROF+NOME+AVAL+ATIVID )
			bWhile := {|| TRB001->( UNIDADE+AREA+CURSO+CODCURVIG+SERIE+HABILI+TURMA+DISCIP+SUBTUR+CODPROF+NOME+AVAL+ATIVID ) == cChave }
		endif

		aTRA := {}
		while Eval( bWhile ) .and. TRB001->( !Eof() )
			aAdd( aTRA, Array( TRB->( fCount() ) ) )
			for nCont := 1 to TRB->( fCount() )
				aTRA[len(aTRA)][nCont] := TRB001->( FieldGet(FieldPos(TRB->(Field(nCont)))) )
			next nCont
			TRB001->( dbSkip() )
		end
		
		if len( aTRA ) > 1
			for nCont := 1 to len( aTRA )

				RecLock( "TRB",.T. )
				for nField := 1 to TRB->( fCount() )
					TRB->( FieldPut(nField, aTra[nCont][nField]) )
				next nField
				MsUnlock()
	
			next nCont
		endif
	end
	
	dbSelectarea("TRB001")
	dbCloseArea()

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PROCREL5 ³ Autor ³ Airton Nakamura	    ³ Data ³ 20/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL5()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR050       											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL5(lEnd,titulo,wnRel,tamanho)

Local cCurso     	:= ""
Local cSerie     	:= ""
Local cHabilitacao  := ""
Local cTurma     	:= ""
Local cCurVig 		:= ""
Local cDiscip 		:= ""
Local cProf      	:= ""
Local cSubTur    	:= ""
Local nLinha		:= 0
Local aMemo			:= {}
Local nInd			:= 0
Local cUnidade		:= ""
Local cArea			:= ""
Local cAno			:= ""
Local cPeriodo		:= ""
Local cRA			:= ""
Local li			:= 80
Local CbCont		:= 0
Local cbTxt			:= Space(10)

Private m_pag		:= 1

dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())

While !Eof()
	IncRegua()
	
	If (lEnd)
		@Prow()+1,001 PSAY STR0016 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	cUnidade	:= TRB->UNIDADE
	cArea		:= TRB->AREA
	cAno		:= TRB->ANOLET
	cPeriodo	:= TRB->PERIOD
	cCurso  	:= TRB->CURSO
	cCurVig 	:= TRB->CODCURVIG
	cSerie  	:= TRB->SERIE
	cHabilitacao := TRB->HABILI
	cTurma  	:= TRB->TURMA
	cDiscip 	:= TRB->DISCIP
	cProf		:= TRB->CODPROF
	cSubTur     := TRB->SUBTUR
	
	While TRB->( !eof() ) .and. cUnidade == TRB->UNIDADE .And. cArea == TRB->AREA .And. cCurso == TRB->CURSO .And. ;
		cCurVig == TRB->CODCURVIG .And. cSerie == TRB->SERIE .And. cHabilitacao == TRB->HABILI .And. ;
		cTurma == TRB->TURMA .And. cAno == TRB->ANOLET .And. cPeriodo == TRB->PERIOD .And. cDiscip == TRB->DISCIP .And. ;
		cProf == TRB->CODPROF .And. cSubTur == TRB->SUBTUR
		
		if cRA <> TRB->RA
			cRA	:= TRB->RA
			nLinha := 0
		endif

		aMemo := ACBrkLin( MSMM( TRB->CODMOTIVO ), 57 )
		For nInd := 1 to Len(aMemo)
			if li > 55
				ImpCab( titulo, @li )
				nLinha := 0
			endif
			
			If nInd == 1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso o mesmo aluno estiver sendo impresso pela segunda vez,  ³
				//³ nao imprimo o nome e o RA dele novamente                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLinha == 0
					@ li,000 PSAY TRB->RA
					@ li,015 PSAY AllTrim(TRB->NOME)
					nLinha++
				EndIf
				@ li,075 PSAY TRB->DAVAL
				@ li,105 PSAY TRB->ATIVID
				@ li,135 PSAY TRB->DTALTERA
				@ li,148 PSAY TRB->HORA
				@ li,154 PSAY transform(TRB->NOTA,PesqPict("JD7","JD7_NOTA"))
			EndIf
			@ li,163 PSAY aMemo[nInd]
			li++
		Next nInd
		
		TRB->( dbSkip() )
		
	EndDo
	
	li := 80
	
EndDo

If Li != 80
	roda(CbCont,cbtxt,Tamanho)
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

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpCab    ºAutor  ³Rafael Rodrigues    º Data ³  01/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o cabecalho das paginas.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAR790                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpCab( cTitulo, li )

Cabec( cTitulo + " - " + TRB->DESLOC,"","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,if(ExistBlock("ACALogo"),U_ACALogo(TRB->UNIDADE),NIL))

li := 6

@ li,000 PSAY STR0018 + Alltrim(TRB->UNIDADE) + " - " + PadR( TRB->DESLOC, 40) //"Unidade: "
@ li,070 PSAY STR0019 + Alltrim(TRB->AREA) + " - " + PadR( TRB->DAREA, 40 )  //"Área: "
li++
@ li,000 PSAY STR0020 + Alltrim(TRB->CURSO) + " - " + PadR( TRB->DCURSO, 40 ) //"Curso PadrÃo: "
@ li,070 PSAY STR0021 + Alltrim(TRB->CODCURVIG) + " - " + PadR( TRB->DCURVIG, 40 ) //"Curso Vigente: "
@ li,150 PSAY STR0022 + TRB->SERIE + " / " + TRB->TURMA  //"SÉrie/Turma: "

If !Empty(TRB->HABILI)
	li++
	@ li,000 PSAY STR0027 + TRB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")  //"Habilitação: "
EndIf

li++
@ li,000 PSAY STR0023 + TRB->ANOLET + "/" + TRB->PERIOD //"Ano/PerÍodo: "
@ li,030 PSAY STR0024 + Alltrim(TRB->DISCIP) + " - " + PadR( TRB->DDISCIP, 50 ) //"Disciplina: "               
@ li,130 PSAY STR0028 + Alltrim(TRB->SUBTUR) //"Sub-Turma: "
@ li,146 PSAY STR0025 + Alltrim(TRB->CODPROF) + " - " + PadR( ACNomeProf(TRB->CODPROF), 45 ) //"Professor(a): "
li++
@ li,000 PSAY __PrtThinLine()
li++
@ li,000 PSAY " "
li++
@ li,000 PSAY STR0026 //"RA             Nome do Aluno                                               Avaliação                     Atividade                     Dt.Alteração Hora   Nota Motivo da Alteração"
li++
@ li,000 PSAY __PrtThinLine()
li++

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Denis Dias          º Data ³ 06/04/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SX1                                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³RELATORIO DE HISTORICO DE NOTAS                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX() 
Local nTam:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a pesquisa F3 com o codigo dos Alnos             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
if SX1->( dbSeek( Padr("ACR790",nTam)+"19" ) ) .and. SX1->X1_F3 <> 'JA2'
	RecLock("SX1", .F.)
	SX1->X1_F3 := 'JA2'
	SX1->( msUnlock() )
endif

if SX1->( dbSeek(Padr("ACR790",nTam)+"20" ) ) .and. SX1->X1_F3 <> 'JA2'
	RecLock("SX1", .F.)
	SX1->X1_F3 := 'JA2'
	SX1->( msUnlock() )
endif

Return
