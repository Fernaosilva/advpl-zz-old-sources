#INCLUDE "ACAR580.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR580	³ Autor ³ Priscila Arruda Prado ³ Data ³ 27/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite relatorio de alocacao do professor.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 						          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³02/10/02³------³ Revisao 								  ³±±
±±³Fabiana Leal  ³10/01/06³------³ Inclusao Sub-Turma					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR580()
Local cString		:= "JBK"
Local wnrel			:= "ACAR580"
Local cDesc1		:= OemtoAnsi(STR0002) //"Emite a listagem da alocacao do professor em uma disciplina"
Local cDesc2		:= ""
Local cDesc3		:= ""
Private nLastKey		:= 0
Private aReturn	:= {OemtoAnsi(STR0003), 1,OemtoAnsi(STR0004), 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR580"
Private cOrder		:= ""
Private nomeprog	:= "ACAR580"
Private _cTamanho	:= "G"
Private titulo		:= OemtoAnsi(STR0001) //"Relatorio de Alocacao do Professor por Disciplina"
Private _cArqTmp	:= ""
Private lTabJH3 	:= TCCanOpen(RetSqlName('JH3'))	// Valida Existencia da Tabela JH3 - Cad. de Professores
Private lSubTurma   := JBL->( FieldPos( "JBL_SUBTUR" ) > 0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Professor De ?       ³
//³ mv_par02 Professor Ate ?      ³
//³ mv_par03 Area De ?            ³
//³ mv_par04 Area Ate ?    	      ³
//³ mv_par05 Curso Vigente De ?   ³
//³ mv_par06 Curso Vigente Ate ?  ³
//³ mv_par07 Periodo Letivo De ?  ³
//³ mv_par08 Periodo Letivo Ate?  ³
//³ mv_par09 Turma De ?           ³
//³ mv_par10 Turma Ate ?   	      ³
//³ mv_par11 Turno De ?           ³
//³ mv_par12 Turno Ate ?          ³
//³ mv_par13 Disciplina De ?      ³
//³ mv_par14 Disciplina Ate ?     ³
//³ mv_par15 Unidade De ?         ³
//³ mv_par16 Unidade Ate ?        ³
//³ mv_par17 Inclui Projetos?     ³
//³ mv_par18 Ano Letivo De ?      ³
//³ mv_par19 Ano Letivo Ate ?     ³
//³ mv_par20 Periodo do Ano De ?  ³
//³ mv_par21 Periodo do Ano Ate ? ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1(cPerg)

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,_cTamanho)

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
Processa({||ACATRB580() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| PROCREL580(@lEnd,wnrel,cString)},Titulo)

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB580³ Autor ³ Priscila Arruda Prado ³ Data ³ 27/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados      	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Especifico Academico         				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB580()

Local cQuery	:= ""
Local cOrder	:= "AREA, UNIDADE, MATRIC, CURSO, SERIE, HABILI, TURMA, TURNO, DISCIP "
//Local cOrder	:= "JAF.JAF_AREA, JAH.JAH_UNIDAD, SRA.RA_MAT, JBK.JBK_CODCUR, JBK.JBK_PERLET, JBK.JBK_HABILI, JBK.JBK_TURMA, JAH.JAH_TURNO, JBL.JBL_CODDIS"//+JCJ.JCJ_COD"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT " 
cQuery += " JBK.JBK_CODCUR CURSO, " 
cQuery += " JBK.JBK_PERLET SERIE, " 
cQuery += " JBK.JBK_HABILI HABILI, "
cQuery += " JBK.JBK_TURMA  TURMA, " 
cQuery += " JAH.JAH_TURNO  TURNO, " 
cQuery += " JBL.JBL_CODDIS DISCIP, " 
cQuery += " JAE.JAE_DESC   DESDISCIP, " 
cQuery += " JAF.JAF_AREA   AREA, " 
cQuery += " JAG.JAG_DESC   DESCAREA, " 

If lTabJH3
   cQuery += " JH3.JH3_IDTPRO MATRIC, " 
   cQuery += " JH3.JH3_NOME   NOME, " 
Else
   cQuery += " SRA.RA_MAT     MATRIC, " 
   cQuery += " SRA.RA_NOME    NOME, " 
EndIf

If lSubTurma
	cQuery += "JBL.JBL_SUBTUR SUBTUR, "
Else
	cQuery += "''             SUBTUR, "
EndIF

cQuery += " JA3.JA3_DESLOC DESCUNI, " 
cQuery += " JBL.JBL_DIASEM DIASEM, " 
cQuery += " JBL.JBL_HORA2  HORA1, "  
cQuery += " JAH.JAH_UNIDAD UNIDADE, " 
cQuery += " JAH.JAH_DESC   DESCURSO, " 
cQuery += " JAE.JAE_CARGA  CARGA, " 

If mv_par17 == 1
	cQuery += " JBL.JBL_HORA1 HORA2, " 
	cQuery += "	JCJ.JCJ_COD   PROJETO " 
else
	cQuery += " JBL.JBL_HORA1 HORA2, "  
	cQuery += "	''            PROJETO " 	
endif

cQuery += "FROM " 
cQuery += "	" + RetSQLName("JBK") + " JBK, "  
cQuery += "	" + RetSQLName("JBL") + " JBL "  

If mv_par17 == 1
	cQuery += "	LEFT JOIN " + RetSQLName("JCJ") + " JCJ ON " 
	cQuery += " JCJ.JCJ_FILIAL = '" + xFilial("JCJ") + "' " 
	cQuery += " and JBL.JBL_MATPRF = JCJ.JCJ_MATPRF " 
	cQuery += " and JCJ.D_E_L_E_T_ <> '*' " 
Endif	

If lTabJH3
   cQuery += ",	" + RetSQLName( "JH3" ) + " JH3, " 
Else
   cQuery += ", " + RetSQLName( "SRA" ) + " SRA, "  
EndIf   

cQuery += "	" + RetSQLName("JAF") + " JAF, " 
cQuery += "	" + RetSQLName("JAH") + " JAH, "  
cQuery += "	" + RetSQLName("JA3") + " JA3, "  
cQuery += "	" + RetSQLName("JAE") + " JAE, "  
cQuery += " " + RetSQLName("JAR") + " JAR, "
cQuery += "	" + RetSQLName("JAG") + " JAG " 

cQuery += "WHERE " 
cQuery += " JBK.JBK_FILIAL  = '" + xFilial("JBK") +"' and" 
cQuery += " JBL.JBL_FILIAL  = '" + xFilial("JBL") +"' and" 

If lTabJH3
   cQuery += " JH3.JH3_FILIAL  = '" + xFilial( "JH3" ) +"' and"
Else
   cQuery += " SRA.RA_FILIAL   = '" + xFilial( "SRA" ) +"' and" 
EndIf   

cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and" 
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and" 
cQuery += " JAG.JAG_FILIAL  = '" + xFilial("JAG") +"' and" 
cQuery += " JAE.JAE_FILIAL  = '" + xFilial("JAE") +"' and" 
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and" 
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and"

cQuery += " JBK.JBK_CODCUR      Between '" + mv_par05+ "' and '" + mv_par06 + "'" 
cQuery += " and JBK.JBK_PERLET  Between '" + mv_par07+ "' and '" + mv_par08 + "'" 
cQuery += " and JBK.JBK_TURMA   Between '" + mv_par09+ "' and '" + mv_par10 + "'" 
cQuery += " and JBL.JBL_MATPRF  Between '" + mv_par01+ "' and '" + mv_par02 + "'" 
cQuery += " and JBL.JBL_CODCUR  Between '" + mv_par05+ "' and '" + mv_par06 + "'" 
cQuery += " and JBL.JBL_PERLET  Between '" + mv_par07+ "' and '" + mv_par08 + "'" 
cQuery += " and JBL.JBL_TURMA   Between '" + mv_par09+ "' and '" + mv_par10 + "'" 
cQuery += " and JBL.JBL_CODDIS  Between '" + mv_par13+ "' and '" + mv_par14 + "'" 
cQuery += " and JBL.JBL_CODLOC  Between '" + mv_par15+ "' and '" + mv_par16 + "'" 

If lTabJH3
   cQuery += " and JH3.JH3_IDTPRO Between '" + mv_par01+ "' and '" + mv_par02 + "'" 
Else
   cQuery += " and SRA.RA_MAT Between '" + mv_par01+ "' and '" + mv_par02 + "'" 
EndIf   

cQuery += " and JA3.JA3_CODLOC  Between '" + mv_par15+ "' and '" + mv_par16 + "'" 
cQuery += " and JAH.JAH_CODIGO  Between '" + mv_par05+ "' and '" + mv_par06 + "'" 
cQuery += " and JAE.JAE_CODIGO  Between '" + mv_par13+ "' and '" + mv_par14 + "'" 
cQuery += " and JAG.JAG_CODIGO  Between '" + mv_par03+ "' and '" + mv_par04 + "'" 
cQuery += " and JAF.JAF_AREA    Between '" + mv_par03+ "' and '" + mv_par04 + "'" 
cQuery += " and JAR.JAR_ANOLET  Between '" + mv_par18+ "' and '" + mv_par19 + "'"
cQuery += " and JAR.JAR_PERIOD  Between '" + mv_par20+ "' and '" + mv_par21 + "'"
cQuery += " and JBK.JBK_ATIVO = '1' " 
cQuery += " and JBK.JBK_CODCUR = JAH.JAH_CODIGO "  
cQuery += " and JAH.JAH_UNIDAD = JA3.JA3_CODLOC "  
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD "  
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "  
cQuery += " and JAF.JAF_AREA   = JAG.JAG_CODIGO "  
cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JAR.JAR_PERLET = JBL.JBL_PERLET "
cQuery += " and JAR.JAR_HABILI = JBL.JBL_HABILI "
cQuery += " and JBK.JBK_CODCUR = JBL.JBL_CODCUR "  
cQuery += " and JBK.JBK_PERLET = JBL.JBL_PERLET " 
cQuery += " and JBK.JBK_HABILI = JBL.JBL_HABILI "
cQuery += " and JBK.JBK_TURMA  = JBL.JBL_TURMA " 
cQuery += " and JBL.JBL_CODDIS = JAE.JAE_CODIGO " 

If lTabJH3
   cQuery += " and JBL.JBL_MATPRF = JH3.JH3_IDTPRO "  
Else
   cQuery += " and JBL.JBL_MATPRF = SRA.RA_MAT "  
EndIf   

cQuery += " and JBK.D_E_L_E_T_ <> '*'" 
cQuery += " and JBL.D_E_L_E_T_ <> '*'" 

If JAF->( FieldPos( "JAF_TIPGRD" ) > 0 )

	cQuery += " and JAF.JAF_TIPGRD <> '2' "

	If lTabJH3
		cQuery += " and JH3.D_E_L_E_T_ <> '*'" 
	Else
		cQuery += " and SRA.D_E_L_E_T_ <> '*'" 
	EndIf   

	cQuery += " and JAH.D_E_L_E_T_ <> '*'" 
	cQuery += " and JA3.D_E_L_E_T_ <> '*'" 
	cQuery += " and JAG.D_E_L_E_T_ <> '*'" 
	cQuery += " and JAE.D_E_L_E_T_ <> '*'" 
	cQuery += " and JAF.D_E_L_E_T_ <> '*'" 
	cQuery += " and JAR.D_E_L_E_T_ <> '*'"
	
	cQuery += " union all "
	
	cQuery += "SELECT DISTINCT "
	cQuery += " JBK.JBK_CODCUR CURSO, "
	cQuery += " JBK.JBK_PERLET SERIE, "
	cQuery += " JBK.JBK_HABILI HABILI, "
	cQuery += " JBK.JBK_TURMA  TURMA, "
	cQuery += " JAH.JAH_TURNO  TURNO, "
	cQuery += " JD2.JD2_CODDIS DISCIP, "
	cQuery += " JAE.JAE_DESC   DESDISCIP, "
	cQuery += " JAF.JAF_AREA   AREA, "
	cQuery += " JAG.JAG_DESC   DESCAREA, "

    If lTabJH3
       cQuery += " JH3.JH3_IDTPRO MATRIC, " 
       cQuery += " JH3.JH3_NOME   NOME, " 
	Else
	   cQuery += " SRA.RA_MAT     MATRIC, "
	   cQuery += " SRA.RA_NOME    NOME, "
    EndIf 
    
	cQuery += " ''             SUBTUR, "

	cQuery += " JA3.JA3_DESLOC DESCUNI, "
	cQuery += " JD2.JD2_DIASEM DIASEM, "
	cQuery += " JD2.JD2_HORA2  HORA1, "
	cQuery += " JAH.JAH_UNIDAD UNIDADE, "
	cQuery += " JAH.JAH_DESC   DESCURSO, "
	cQuery += " JAE.JAE_CARGA  CARGA, "

	If mv_par17 == 1
		cQuery += " JD2.JD2_HORA1 HORA2, "
		cQuery += "	JCJ.JCJ_COD   PROJETO "
	else
		cQuery += " JD2.JD2_HORA1 HORA2, "
		cQuery += "	''            PROJETO " 
	endif
	
	cQuery += "FROM "
	cQuery += "	" + RetSQLName("JBK") + " JBK, "
	cQuery += "	" + RetSQLName("JD2") + " JD2 "
	
	If mv_par17 == 1
		cQuery += "	LEFT JOIN " + RetSQLName("JCJ") + " JCJ ON "
		cQuery += " JCJ.JCJ_FILIAL = '" + xFilial("JCJ") + "' "
		cQuery += " and JD2.JD2_MATPRF = JCJ.JCJ_MATPRF "
		cQuery += " and JCJ.D_E_L_E_T_ <> '*' "
	endif	
	
    If lTabJH3
       cQuery += ",	" + RetSQLName( "JH3" ) + " JH3, " 
    Else
	   cQuery += ", " + RetSQLName( "SRA" ) + " SRA, "
    EndIf   

	cQuery += "	" + RetSQLName("JAF") + " JAF, "
	cQuery += "	" + RetSQLName("JAH") + " JAH, "
	cQuery += "	" + RetSQLName("JA3") + " JA3, "
	cQuery += "	" + RetSQLName("JAE") + " JAE, "
	cQuery += " " + RetSQLName("JAR") + " JAR, "
	cQuery += "	" + RetSQLName("JAG") + " JAG "
	
	cQuery += "WHERE "
	cQuery += " JBK.JBK_FILIAL  = '" + xFilial("JBK") +"' and"
	cQuery += " JD2.JD2_FILIAL  = '" + xFilial("JD2") +"' and"

    If lTabJH3
	   cQuery += " JH3.JH3_FILIAL  = '" + xFilial( "JH3" ) +"' and"
    Else
	   cQuery += " SRA.RA_FILIAL   = '" + xFilial( "SRA" ) +"' and"
    EndIf   

	cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and"
	cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and"
	cQuery += " JAG.JAG_FILIAL  = '" + xFilial("JAG") +"' and"
	cQuery += " JAE.JAE_FILIAL  = '" + xFilial("JAE") +"' and"
	cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and"
	cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and"
	
	cQuery += " JBK.JBK_CODCUR      Between '" + mv_par05+ "' and '" + mv_par06 + "'"
	cQuery += " and JBK.JBK_PERLET  Between '" + mv_par07+ "' and '" + mv_par08 + "'"
	cQuery += " and JBK.JBK_TURMA   Between '" + mv_par09+ "' and '" + mv_par10 + "'"
	cQuery += " and JD2.JD2_MATPRF  Between '" + mv_par01+ "' and '" + mv_par02 + "'"
	cQuery += " and JD2.JD2_CODCUR  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
	cQuery += " and JD2.JD2_PERLET  Between '" + mv_par07+ "' and '" + mv_par08 + "'"
	cQuery += " and JD2.JD2_TURMA   Between '" + mv_par09+ "' and '" + mv_par10 + "'"
	cQuery += " and JD2.JD2_CODDIS  Between '" + mv_par13+ "' and '" + mv_par14 + "'"
	cQuery += " and JD2.JD2_CODLOC  Between '" + mv_par15+ "' and '" + mv_par16 + "'"

	If lTabJH3
	   cQuery += " and JH3.JH3_IDTPRO Between '" + mv_par01+ "' and '" + mv_par02 + "'" 
	Else
	   cQuery += " and SRA.RA_MAT Between '" + mv_par01+ "' and '" + mv_par02 + "'" 
	EndIf   

	cQuery += " and JA3.JA3_CODLOC  Between '" + mv_par15+ "' and '" + mv_par16 + "'"
	cQuery += " and JAH.JAH_CODIGO  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
	cQuery += " and JAE.JAE_CODIGO  Between '" + mv_par13+ "' and '" + mv_par14 + "'"
	cQuery += " and JAG.JAG_CODIGO  Between '" + mv_par03+ "' and '" + mv_par04 + "'"
	cQuery += " and JAF.JAF_AREA    Between '" + mv_par03+ "' and '" + mv_par04 + "'"
	cQuery += " and JAR.JAR_ANOLET  Between '" + mv_par18+ "' and '" + mv_par19 + "'"
	cQuery += " and JAR.JAR_PERIOD  Between '" + mv_par20+ "' and '" + mv_par21 + "'"
	cQuery += " and JBK.JBK_ATIVO = '1' "
	cQuery += " and JBK.JBK_CODCUR = JAH.JAH_CODIGO "
	cQuery += " and JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
	cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD "
	cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
	cQuery += " and JAF.JAF_AREA   = JAG.JAG_CODIGO "
	cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO "
	cQuery += " and JAR.JAR_PERLET = JD2.JD2_PERLET "
	cQuery += " and JAR.JAR_HABILI = JD2.JD2_HABILI "
	cQuery += " and JBK.JBK_CODCUR = JD2.JD2_CODCUR "
	cQuery += " and JBK.JBK_PERLET = JD2.JD2_PERLET "
	cQuery += " and JBK.JBK_HABILI = JD2.JD2_HABILI "
	cQuery += " and JBK.JBK_TURMA  = JD2.JD2_TURMA "
	cQuery += " and JD2.JD2_CODDIS = JAE.JAE_CODIGO "

	If lTabJH3
	   cQuery += " and JD2.JD2_MATPRF = JH3.JH3_IDTPRO "
	Else
	   cQuery += " and JD2.JD2_MATPRF = SRA.RA_MAT "
	EndIf   
	
	cQuery += " and JBK.D_E_L_E_T_ <> '*'"
	cQuery += " and JD2.D_E_L_E_T_ <> '*'"

EndIf

If lTabJH3
   cQuery += " and JH3.D_E_L_E_T_ <> '*'"
Else
   cQuery += " and SRA.D_E_L_E_T_ <> '*'" 
EndIf   

cQuery += " and JAH.D_E_L_E_T_ <> '*'" 
cQuery += " and JA3.D_E_L_E_T_ <> '*'" 
cQuery += " and JAG.D_E_L_E_T_ <> '*'" 
cQuery += " and JAE.D_E_L_E_T_ <> '*'" 
cQuery += " and JAF.D_E_L_E_T_ <> '*'" 
cQuery += " and JAR.D_E_L_E_T_ <> '*'"

cQuery += "	Order by "+ cOrder
cQuery := ChangeQuery(cQuery)

// Para validacao da query
memowrite("c:\acar580.sql",cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","CARGA","N",4,0)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL580³ Autor ³ Priscila Arruda Prado ³ Data ³ 27/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 	   					                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso   	 ³ PADRAO												                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL580(lEnd,wnrel,cString)
Local cArea			:= ""
Local cMatr			:= ""
Local cNoturno		:= "0"
Local cabec1		:= " "
Local cabec2		:= " "
Local aSx3Box		:= 	RetSx3Box( Posicione("SX3", 2, "JBL_DIASEM", "X3CBox()" ),,, 1 )
Local cUnidade		:= ""
Local cFolderName	:= ""
Local CbCont        := 0
Local lAcaLogo      := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local nCont         := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li			:= 80
m_pag		:= 1
cbTxt		:= Space(10)
cbCont	    := 00

*****    XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
DbSelectArea("TRB")

dbGoTop()
TRB->( dbEval( {|| nCont++ } ) )
dbGoTop()

SetRegua(nCont)

Do While !Eof()
	IncRegua()
	IF ( lEnd )
		@Prow()+1,001 PSAY STR0018 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cArea <> TRB->AREA .Or. cUnidade <> TRB->UNIDADE .Or. cMatr <> 	TRB->MATRIC
		If lAcaLogo
			Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		
		li := 08
	
		@ li,000 PSAY OemtoAnsi(STR0009) + TRB->AREA //"AREA     : "
		@ li,020 PSAY OemtoAnsi(STR0010) + TRB->DESCAREA //"Descricao: "
		li++
		@ li,000 PSAY OemtoAnsi(STR0011) + TRB->UNIDADE //"Unidade  : "
		@ li,020 PSAY OemtoAnsi(STR0010) + TRB->DESCUNI //"Descricao: "
		li++
		@ li,000 PSAY OemtoAnsi(STR0012) + TRB->MATRIC //"Professor: "
		@ li,020 PSAY OemtoAnsi(STR0013) + AcNomeProf( TRB->MATRIC ) //"Nome     : "
		li+=2		
	    @ li,000 PSAY TRB->HABILI +"  "
	    @ li,000 PSAY Left(Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC"), 34)
	    li++
  
		@li,000 PSAY __PrtThinLine()
		li++
		If mv_par17 = 1
			@ li,000 PSAY OemtoAnsi(STR0014) // "Curso                                   Serie  Turma  Sub-Turma Turno      Dia            Disciplina                                            CH        Ad.Noturna    Eventos"
		Else
			@ li,000 PSAY OemtoAnsi(STR0016) // "Curso                                   Serie  Turma  Sub-Turma Turno      Dia            Disciplina                                            CH        Ad.Noturna"
		Endif
		li++
		@li,000 PSAY __PrtThinLine()
		li+=2
	Endif
	
	cArea   := TRB->AREA
	cUnidade:= TRB->UNIDADE
	cMatr   := TRB->MATRIC
  
	
	cFolderName := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->DIASEM } )][3] ))   

	@ li,000 PSAY TRB->CURSO
	@ li,008 PSAY Substr(TRB->DESCURSO,1,30)
	@ li,042 PSAY TRB->SERIE
	@ li,048 PSAY TRB->TURMA
	If len(AllTrim(TRB->SUBTUR)) > 0
		@ li,054 PSAY AllTrim(TRB->SUBTUR) //Sub-Turma
	EndIf	
	@ li,064 PSAY Alltrim( Left( Tabela( "F5", TRB->TURNO, .F.), 10 ) )
	@ li,075 PSAY cFolderName // Dia da Semana //TRB->DIASEM											 /*
	@ li,090 PSAY Alltrim(TRB->DISCIP)+Space(1)+"-"+Alltrim(Substr(TRB->DESDISCIP,1,30))	   	
	@ li,144 PSAY TRB->CARGA
	
	If TRB->HORA1 >= "21:10"
		If TRB->HORA2 <=  "23:00"
			cNoturno := '1'
		Else
			If TRB->HORA2 <=  "24:00"
				cNoturno := '2'
			Endif
		Endif
	Endif
	
	@ li,154 PSAY cNoturno + "  " + OemtoAnsi(STR0017)
	cNoturno := '0'
    
    if TRB->PROJETO<>" "
	   If mv_par17 = 1
		 @ li,168 PSAY TRB->PROJETO +" - "+ SUBSTR(Posicione( "JCI", 1, xFilial("JCI")+TRB->PROJETO, "JCI_DESC" ),1,30)
	    Endif
	Endif

	
	li++
	DbSkip()
Enddo
	
If Li != 80
	roda(CbCont,cbtxt,_cTamanho)
EnDif
	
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
	
Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX1 º Autor ³ Gustavo Henrique  º Data ³ 25/05/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria algumas perguntas a mais caso elas nao existam        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR580                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0
Local nTam   := 0    

Aadd(aPerg,{"18","Ano De             ?","C",04,0,"G","","","","","","",""})
Aadd(aPerg,{"19","Ano Ate            ?","C",04,0,"G","","ZZZZ","","","","",""})
Aadd(aPerg,{"20","Periodo do Ano De  ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"21","Periodo do Ano Ate ?","C",02,0,"G","","ZZ","","","","",""})

nLen := Len( aPerg )            

SX1->( dbSetOrder(1) )          
nTam:=Len(SX1->X1_GRUPO)
                  
for nInd := 1 To nLen        
	if SX1->( ! dbSeek( Padr(cPerg,nTam) + aPerg[nInd,1], .F. ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_DEF01	:= aPerg[nInd,7]
		SX1->X1_CNT01	:= aPerg[nInd,8]
		SX1->X1_DEF02	:= aPerg[nInd,9]
		SX1->X1_DEF03	:= aPerg[nInd,10]
		SX1->X1_DEF04	:= aPerg[nInd,11]
		SX1->X1_DEF05	:= aPerg[nInd,12]
		SX1->X1_F3		:= aPerg[nInd,13]
		SX1->( msUnlock() )
	endif
next nInd

Return( .T. )
