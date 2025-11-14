#INCLUDE "ACAA035.ch"
#Include "Protheus.ch"   
//PHOENIX
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA035   ºAutor  ³Robson Alves        º Data ³  07/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de Selecao de Alunos.                           	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Academico - SigaGe                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA035()
Local nOpca         := 0
Local aSays         := {}
Local aButtons      := {}
Local cCadastro   := OemToAnsi( STR0001 ) //"Seleção de Alunos"
Local cPerg       := "ACA035"

//-- Cria as perguntas.

PutSx1( cPerg, "01", STR0002, "", "", "mv_ch1", "C",						6,0,0,"G",""                                                    ,""   ,""   ,"","mv_par01") //"Periodo / Ano Letivo ?"
PutSx1( cPerg, "02", STR0003, "", "", "mv_ch2", "C",						6,0,0,"G","Vazio() .Or. ExistCpo('JEB')"                        ,"JEB",""   ,"","mv_par02") //"Simulado De  ?"
PutSx1( cPerg, "03", STR0004, "", "", "mv_ch3", "C",						6,0,0,"G","'Z' $ mv_par03 .Or. ExistCpo('JEB')"                 ,"JEB",""   ,"","mv_par03") //"Simulado Ate ?"
PutSx1( cPerg, "04", STR0005, "", "", "mv_ch4", "C",						2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par04") //"Prova De ?"
PutSx1( cPerg, "05", STR0006, "", "", "mv_ch5", "C",						2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par05") //"Prova Ate ?"
PutSx1( cPerg, "06", STR0007, "", "", "mv_ch6", "C",						6,0,0,"G","Vazio() .Or. ExistCpo('JAF')"                        ,"JAF",""   ,"","mv_par06") //"Curso Padrao De ?"
PutSx1( cPerg, "07", STR0008, "", "", "mv_ch7", "C",						6,0,0,"G","'Z' $ mv_par07 .Or. ExistCpo('JAF')"                 ,"JAF",""   ,"","mv_par07") //"Curso Padrao Ate ?"
PutSx1( cPerg, "08", STR0009, "", "", "mv_ch8", "C",TamSX3("JAH_CODIGO")[1] ,0,0,"G","Vazio() .Or. ExistCpo('JAH')"                        ,"JAH","015","","mv_par08") //"Curso Vigente De ?"
PutSx1( cPerg, "09", STR0010, "", "", "mv_ch9", "C",TamSX3("JAH_CODIGO")[1] ,0,0,"G","'Z' $ mv_par09 .Or. ExistCpo('JAH')"                 ,"JAH","015","","mv_par09") //"Curso Vigente Ate ?"
PutSx1( cPerg, "10", STR0011, "", "", "mv_cha", "C",						2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par10") //"Periodo Letivo De ?"
PutSx1( cPerg, "11", STR0012, "", "", "mv_chb", "C",						2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par11") //"Periodo Letivo Ate ?"
PutSx1( cPerg, "12", STR0013, "", "", "mv_chc", "C",						6,0,0,"G","Vazio() .Or. ExistCpo('JDK')"                        ,"J50",""   ,"","mv_par12") //"Habilitacao De ?"
PutSx1( cPerg, "13", STR0014, "", "", "mv_chd", "C",						6,0,0,"G","'Z' $ mv_par13 .Or. ExistCpo('JDK')"                 ,"J50",""   ,"","mv_par13") //"Habilitacao Ate ?"
PutSx1( cPerg, "14", STR0015, "", "", "mv_che", "C",TamSX3("JBO_TURMA")[1]  ,0,0,"G",""                                                    ,""   ,"016","","mv_par14") //"Turma De ?"
PutSx1( cPerg, "15", STR0016, "", "", "mv_chf", "C",TamSX3("JBO_TURMA")[1]  ,0,0,"G",""                                                    ,""   ,"016","","mv_par15") //"Turma Ate ?"
PutSx1( cPerg, "16", STR0017, "", "", "mv_chg", "C",						3,0,0,"G","Vazio() .Or. ExistCpo('SX5', 'F5' + mv_par16)"       ,"F5" ,""   ,"","mv_par16") //"Turno De ?"
PutSx1( cPerg, "17", STR0018, "", "", "mv_chh", "C",						3,0,0,"G","'Z' $ mv_par17 .Or. ExistCpo('SX5', 'F5' + mv_par17)","F5" ,""   ,"","mv_par17") //"Turno Ate ?"
PutSx1( cPerg, "18", STR0019, "", "", "mv_chi", "C",						6,0,0,"G","Vazio() .Or. ExistCpo('JA3')"                        ,"JA3",""   ,"","mv_par18") //"Unidade De ?"
PutSx1( cPerg, "19", STR0020, "", "", "mv_chj", "C",						6,0,0,"G","'Z' $ mv_par19 .Or. ExistCpo('JA3')"                 ,"JA3",""   ,"","mv_par19") //"Unidade Ate ?"

//-- Carrega Perguntas.
Pergunte( cPerg, .F. )

AADD( aSays, OemToAnsi( STR0021  ) ) //"Esta rotina seleciona os alunos que participarão da Prova"
AADD( aSays, OemToAnsi( STR0022 ) ) //"Simulada, conforme os parâmetros informados."
	
AADD(aButtons, { 5,.T.,{| | Pergunte( cPerg, .T.) } } )        //-- Botao Parametros    					
AADD(aButtons, { 1,.T.,{| | ( FechaBatch(), nOpca := 1 ) } } ) //-- Botao OK - Processa
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )                  //-- Botao Cancelar 

FormBatch( cCadastro, aSays, aButtons,,200,425 ) //-- Monta Tela de Processamento

If nOpca == 1
	Begin Transaction
		CursorWait()
		MsgRun( OemToAnsi( STR0023 ),, { || ACAA035Prc() } ) //"Aguarde, processando a Seleção de Alunos..."
		CursorArrow()
	End Transaction
EndIf

Return Nil                                  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA035Prc     ºAutor  ³Robson Alves        º Data ³  07/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Processamento para Selecao dos Alunos.                     	    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo Academico - SigaGe                                  	    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACAA035Prc()
Local cQuery := ""
Local cAlias := GetNextAlias()

//--  Select para obter os alunos da mesma turma que deverao participar do Simulado - Tipo Simulado.
cQuery := "SELECT DISTINCT JEB.JEB_TIPO, JEC.JEC_CODSIM, JEC.JEC_PROVA, JEC.JEC_CURVIG, JEC.JEC_PERLET, JEC.JEC_HABILI, JEC.JEC_TURMA, JBE.JBE_NUMRA"
cQuery += " FROM " + RetSqlName("JEB" ) + " JEB, " + RetSqlName("JEC") + " JEC, " + RetSqlName("JBE") + " JBE, " + RetSqlName("JAH") + " JAH"
cQuery += " WHERE JEB.JEB_FILIAL = '" + xFilial("JEB") + "' AND"
cQuery += " JEB.JEB_PERIOD = '" + Left( mv_par01, 2 ) + "' AND"
cQuery += " JEB.JEB_ANOLET = '" + SubStr( mv_par01, 3, 4 ) + "' AND"
cQuery += " JEB.JEB_CODSIM >= '" + mv_par02 + "' AND"
cQuery += " JEB.JEB_CODSIM <= '" + mv_par03 + "' AND"
cQuery += " JEB.JEB_TIPO   = '1' AND"
cQuery += " JEB.JEB_CURPAD >= '" + mv_par06 + "' AND"
cQuery += " JEB.JEB_CURPAD <= '" + mv_par07 + "' AND"
cQuery += " JEC.JEC_FILIAL = '" + xFilial("JEC") + "' AND"
cQuery += " JEC.JEC_CODSIM = JEB.JEB_CODSIM  AND"
cQuery += " JEC.JEC_PROVA >= '" + mv_par04 + "' AND"
cQuery += " JEC.JEC_PROVA <= '" + mv_par05 + "' AND"
cQuery += " JEC.JEC_CURVIG >= '" + mv_par08 + "' AND"
cQuery += " JEC.JEC_CURVIG <= '" + mv_par09 + "' AND"
cQuery += " JEC.JEC_PERLET >= '" + mv_par10 + "' AND"
cQuery += " JEC.JEC_PERLET <= '" + mv_par11 + "' AND"
cQuery += " JEC.JEC_HABILI >= '" + mv_par12 + "' AND"
cQuery += " JEC.JEC_HABILI <= '" + mv_par13 + "' AND"
cQuery += " JEC.JEC_TURMA >= '" + mv_par14 + "'  AND"
cQuery += " JEC.JEC_TURMA <= '" + mv_par15 + "'  AND"
cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_CODIGO = JEC.JEC_CURVIG AND"
cQuery += " JAH.JAH_TURNO >= '" + mv_par16 + "' AND"
cQuery += " JAH.JAH_TURNO <= '" + mv_par17 + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par18 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par19 + "' AND"
cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
cQuery += " JBE.JBE_CODCUR = JEC.JEC_CURVIG AND"
cQuery += " JBE.JBE_PERLET = JEC.JEC_PERLET AND"
cQuery += " JBE.JBE_HABILI = JEC.JEC_HABILI AND"
cQuery += " JBE.JBE_TURMA  = JEC.JEC_TURMA AND"
cQuery += " JBE.JBE_ATIVO IN( '1','2','5','9' )  AND"
cQuery += " JBE.JBE_SITUAC = '2' AND "
cQuery += " JBE.D_E_L_E_T_ = ' ' AND"
cQuery += " JEB.D_E_L_E_T_ = ' ' AND"
cQuery += " JEC.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' '"

cQuery += " UNION"

//--  Select para obter os alunos da mesma turma que deverao participar do Simulado - Tipo Avaliacao.
cQuery += " SELECT DISTINCT JEB.JEB_TIPO , JEC.JEC_CODSIM, JEC.JEC_PROVA, JEC.JEC_CURVIG, JEC.JEC_PERLET, JEC.JEC_HABILI,"
cQuery += " JEC.JEC_TURMA, JC7.JC7_NUMRA"
cQuery += " FROM " + RetSqlName("JEB") + " JEB, " + RetSqlName("JEC") + " JEC, " + RetSqlName("JBE") + " JBE, "+ RetSqlName("JC7") + " JC7, " + RetSqlName("JAH") + " JAH"
cQuery += " WHERE JEB.JEB_FILIAL = '" + xFilial("JEB") + "' AND"
cQuery += " JEB.JEB_PERIOD = '" + Left( mv_par01, 2 ) + "' AND"
cQuery += " JEB.JEB_ANOLET = '" + SubStr( mv_par01, 3, 4 ) + "' AND"
cQuery += " JEB.JEB_CODSIM >= '" + mv_par02 + "' AND"
cQuery += " JEB.JEB_CODSIM <= '" + mv_par03 + "' AND"
cQuery += " JEB.JEB_TIPO   = '2' AND"
cQuery += " JEB.JEB_CURPAD >= '" + mv_par06 + "' AND"
cQuery += " JEB.JEB_CURPAD <= '" + mv_par07 + "' AND"
cQuery += " JEC.JEC_FILIAL = '" + xFilial("JEC") + "' AND"
cQuery += " JEC.JEC_CODSIM = JEB.JEB_CODSIM  AND"
cQuery += " JEC.JEC_PROVA >= '" + mv_par04 + "' AND"
cQuery += " JEC.JEC_PROVA <= '" + mv_par05 + "' AND"
cQuery += " JEC.JEC_CURVIG >= '" + mv_par08 + "' AND"
cQuery += " JEC.JEC_CURVIG <= '" + mv_par09 + "' AND"
cQuery += " JEC.JEC_PERLET >= '" + mv_par10 + "' AND"
cQuery += " JEC.JEC_PERLET <= '" + mv_par11 + "' AND"
cQuery += " JEC.JEC_HABILI >= '" + mv_par12 + "' AND"
cQuery += " JEC.JEC_HABILI <= '" + mv_par13 + "' AND"
cQuery += " JEC.JEC_TURMA >= '" + mv_par14 + "'  AND"
cQuery += " JEC.JEC_TURMA <= '" + mv_par15 + "'  AND"
cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_CODIGO = JEC.JEC_CURVIG AND"
cQuery += " JAH.JAH_TURNO >= '" + mv_par16 + "' AND"
cQuery += " JAH.JAH_TURNO <= '" + mv_par17 + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par18 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par19 + "' AND"
cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
cQuery += " JBE.JBE_CODCUR = JEC.JEC_CURVIG AND"
cQuery += " JBE.JBE_PERLET = JEC.JEC_PERLET AND"
cQuery += " JBE.JBE_HABILI = JEC.JEC_HABILI AND"
cQuery += " JBE.JBE_TURMA  = JEC.JEC_TURMA AND"
cQuery += " JBE.JBE_ATIVO IN( '1','2','5','9' )  AND"
cQuery += " JBE.JBE_SITUAC = '2' AND "
cQuery += " JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND"
cQuery += " JC7.JC7_CODCUR = JBE.JBE_CODCUR AND"
cQuery += " JC7.JC7_PERLET = JBE.JBE_PERLET AND"
cQuery += " JC7.JC7_HABILI = JBE.JBE_HABILI AND"
cQuery += " JC7.JC7_TURMA  = JBE.JBE_TURMA AND"
cQuery += " JC7.JC7_SITDIS IN( '001', '002', '006', '010' ) AND"
cQuery += " JC7.JC7_SITUAC IN( '1', '2', '3', '4', '5', '6' ) AND"
cQuery += " JC7.JC7_OUTCUR = ' ' AND"
cQuery += " JBE.D_E_L_E_T_ = ' ' AND"
cQuery += " JEB.D_E_L_E_T_ = ' ' AND"
cQuery += " JEC.D_E_L_E_T_ = ' ' AND"
cQuery += " JC7.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' '"

cQuery += " UNION"

//--  Select para obter os alunos que nao sao da mesma turma, porem cursam disciplinas na turma de origem e que deverao participar do Simulado - Tipo Avaliacao.
cQuery += " SELECT DISTINCT JEB.JEB_TIPO , JEC.JEC_CODSIM, JEC.JEC_PROVA, JEC.JEC_CURVIG, JEC.JEC_PERLET, JEC.JEC_HABILI,"
cQuery += " JEC.JEC_TURMA, JC7.JC7_NUMRA"
cQuery += " FROM " + RetSqlName("JEB") + " JEB, " + RetSqlName("JEC") + " JEC, " + RetSqlName("JBE") + " JBE, "+ RetSqlName("JC7") + " JC7, " + RetSqlName("JAH") + " JAH"
cQuery += " WHERE JEB.JEB_FILIAL = '" + xFilial("JEB") + "' AND"
cQuery += " JEB.JEB_PERIOD = '" + Left( mv_par01, 2 ) + "' AND"
cQuery += " JEB.JEB_ANOLET = '" + SubStr( mv_par01, 3, 4 ) + "' AND"
cQuery += " JEB.JEB_CODSIM >= '" + mv_par02 + "' AND"
cQuery += " JEB.JEB_CODSIM <= '" + mv_par03 + "' AND"
cQuery += " JEB.JEB_TIPO   = '2' AND"
cQuery += " JEB.JEB_CURPAD >= '" + mv_par06 + "' AND"
cQuery += " JEB.JEB_CURPAD <= '" + mv_par07 + "' AND"
cQuery += " JEC.JEC_FILIAL = '" + xFilial("JEC") + "' AND"
cQuery += " JEC.JEC_CODSIM = JEB.JEB_CODSIM  AND"
cQuery += " JEC.JEC_PROVA >= '" + mv_par04 + "' AND"
cQuery += " JEC.JEC_PROVA <= '" + mv_par05 + "' AND"
cQuery += " JEC.JEC_CURVIG >= '" + mv_par08 + "' AND"
cQuery += " JEC.JEC_CURVIG <= '" + mv_par09 + "' AND"
cQuery += " JEC.JEC_PERLET >= '" + mv_par10 + "' AND"
cQuery += " JEC.JEC_PERLET <= '" + mv_par11 + "' AND"
cQuery += " JEC.JEC_HABILI >= '" + mv_par12 + "' AND"
cQuery += " JEC.JEC_HABILI <= '" + mv_par13 + "' AND"
cQuery += " JEC.JEC_TURMA >= '" + mv_par14 + "'  AND"
cQuery += " JEC.JEC_TURMA <= '" + mv_par15 + "'  AND"
cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_CODIGO = JEC.JEC_CURVIG AND"
cQuery += " JAH.JAH_TURNO >= '" + mv_par16 + "' AND"
cQuery += " JAH.JAH_TURNO <= '" + mv_par17 + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par18 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par19 + "' AND"
cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
cQuery += " JBE.JBE_CODCUR = JEC.JEC_CURVIG AND"
cQuery += " JBE.JBE_PERLET = JEC.JEC_PERLET AND"
cQuery += " JBE.JBE_HABILI = JEC.JEC_HABILI AND"
cQuery += " JBE.JBE_TURMA  = JEC.JEC_TURMA AND"
cQuery += " JBE.JBE_ATIVO IN( '1','2','5','9' )  AND"
cQuery += " JBE.JBE_SITUAC = '2' AND "
cQuery += " JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND"
cQuery += " JC7.JC7_OUTCUR = JBE.JBE_CODCUR AND"
cQuery += " JC7.JC7_OUTPER = JBE.JBE_PERLET AND"
cQuery += " JC7.JC7_OUTHAB = JBE.JBE_HABILI AND"
cQuery += " JC7.JC7_OUTTUR = JBE.JBE_TURMA AND"
cQuery += " JC7_SITDIS IN( '001', '002', '006', '010' ) AND"
cQuery += " JC7_SITUAC IN( '1', '2', '3', '4', '5', '6' ) AND"
cQuery += " JBE.D_E_L_E_T_ = ' ' AND"
cQuery += " JEB.D_E_L_E_T_ = ' ' AND"
cQuery += " JEC.D_E_L_E_T_ = ' ' AND"
cQuery += " JC7.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

MemoWrite( "ACAA035.SQL", cQuery )

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )

If (cAlias)->( Eof() )
	MsgStop( STR0024 ) //"Não existem dados para os parâmetros informados."
EndIf

dbSelectArea("JED")
dbSetOrder(1)

While (cAlias)->( !Eof() )
	
	If !JED->( MsSeek( xFilial("JED") + (cAlias)->( JEC_CODSIM + JEC_PROVA + JBE_NUMRA ) ) )
		RecLock( "JED", .T. )
		JED->JED_FILIAL :=  xFilial("JED")
		JED->JED_CODSIM := (cAlias)->JEC_CODSIM //-- Codigo do Simulado
		JED->JED_NUMPRO := (cAlias)->JEC_PROVA  //-- Numero da Prova
		JED->JED_NUMRA  := (cAlias)->JBE_NUMRA  //-- RA do Aluno
		JED->JED_INSCRI := GetSx8Num("JED","JED_INSCRI") //-- Inscricao do Aluno no Simulado
		JED->JED_FALTA := "2" //-- Indica que aluno nao faltou no Simulado
		JED->( MsUnLock() )
	EndIf

	(cAlias)->( dbSkip() )	
EndDo

(cAlias)->( dbCloseArea() )	

Return Nil
