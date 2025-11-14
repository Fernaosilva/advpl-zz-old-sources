#INCLUDE "acaa015.ch"
#Include "Protheus.ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA015   บAutor  ณRobson Alves        บ Data ณ  07/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de Apuracao de Resultados                       	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAA015()
Local nOpca       := 0
Local aSays       := {}
Local aButtons    := {}
Local cCadastro   := STR0001 //"Apuracao de Resultados"
Local cPerg       := "ACA015"

//-- Cria as perguntas.
PutSx1( cPerg, "01", STR0002 , "", "", "mv_ch1", "C",                       6,0,0,"G",""                                                    ,""   ,""   ,"","mv_par01") //"Periodo / Ano Letivo ?"
PutSx1( cPerg, "02", STR0003 , "", "", "mv_ch2", "C",                       6,0,0,"G","Vazio() .Or. ExistCpo('JEB')"                        ,"JEB",""   ,"","mv_par02") //"Simulado De  ?"
PutSx1( cPerg, "03", STR0004 , "", "", "mv_ch3", "C",                       6,0,0,"G","'Z' $ mv_par03 .Or. ExistCpo('JEB')"                 ,"JEB",""   ,"","mv_par03") //"Simulado Ate ?"
PutSx1( cPerg, "04", STR0005 , "", "", "mv_ch4", "C",                       2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par04") //"Prova De ?"
PutSx1( cPerg, "05", STR0006 , "", "", "mv_ch5", "C",                       2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par05") //"Prova Ate ?"
PutSx1( cPerg, "06", STR0007 , "", "", "mv_ch6", "C",                       6,0,0,"G","Vazio() .Or. ExistCpo('JAF')"                        ,"JAF",""   ,"","mv_par06") //"Curso Padrao De ?"
PutSx1( cPerg, "07", STR0008 , "", "", "mv_ch7", "C",                       6,0,0,"G","'Z' $ mv_par07 .Or. ExistCpo('JAF')"                 ,"JAF",""   ,"","mv_par07") //"Curso Padrao Ate ?"
PutSx1( cPerg, "08", STR0009 , "", "", "mv_ch8", "C", TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .Or. ExistCpo('JAH')"                        ,"JAH","015","","mv_par08") //"Curso Vigente De ?"
PutSx1( cPerg, "09", STR0010 , "", "", "mv_ch9", "C", TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ mv_par09 .Or. ExistCpo('JAH')"                 ,"JAH","015","","mv_par09") //"Curso Vigente Ate ?"
PutSx1( cPerg, "10", STR0011 , "", "", "mv_cha", "C",                       2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par10") //"Periodo Letivo De ?"
PutSx1( cPerg, "11", STR0012 , "", "", "mv_chb", "C",                       2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par11") //"Periodo Letivo Ate ?"
PutSx1( cPerg, "12", STR0013 , "", "", "mv_chc", "C",                       6,0,0,"G","Vazio() .Or. ExistCpo('JDK')"                        ,"JDK",""   ,"","mv_par12") //"Habilitacao De ?"
PutSx1( cPerg, "13", STR0014 , "", "", "mv_chd", "C",                       6,0,0,"G","'Z' $ mv_par13 .Or. ExistCpo('JDK')"                 ,"JDK",""   ,"","mv_par13") //"Habilitacao Ate ?"
PutSx1( cPerg, "14", STR0015 , "", "", "mv_che", "C", TamSX3("JBO_TURMA")[1],0,0,"G",""                                                    ,""   ,"016","","mv_par14") //"Turma De ?"
PutSx1( cPerg, "15", STR0016 , "", "", "mv_chf", "C", TamSX3("JBO_TURMA")[1],0,0,"G",""                                                    ,""   ,"016","","mv_par15") //"Turma Ate ?"
PutSx1( cPerg, "16", STR0017 , "", "", "mv_chg", "C",                      3,0,0,"G","Vazio() .Or. ExistCpo('SX5', 'F5' + mv_par16)"       ,"F5" ,""   ,"","mv_par16") //"Turno De ?"
PutSx1( cPerg, "17", STR0018 , "", "", "mv_chh", "C",                      3,0,0,"G","'Z' $ mv_par17 .Or. ExistCpo('SX5', 'F5' + mv_par17)","F5" ,""   ,"","mv_par17") //"Turno Ate ?"
PutSx1( cPerg, "18", STR0019 , "", "", "mv_chi", "C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JA3')"                        ,"JA3",""   ,"","mv_par18") //"Unidade De ?"
PutSx1( cPerg, "19", STR0020 , "", "", "mv_chj", "C",                      6,0,0,"G","'Z' $ mv_par19 .Or. ExistCpo('JA3')"                 ,"JA3",""   ,"","mv_par19") //"Unidade Ate ?"
PutSx1( cPerg, "20", STR0021 , "", "", "mv_chk", "C",                     15,0,0,"G","Vazio() .Or. ExistCpo('JA2')"                        ,"JA2",""   ,"","mv_par20") //"Aluno De ?"
PutSx1( cPerg, "21", STR0022 , "", "", "mv_chl", "C",                     15,0,0,"G","'Z' $ mv_par21 .Or. ExistCpo('JA2')"                 ,"JA2",""   ,"","mv_par21") //"Aluno Ate ?"

//-- Carrega Perguntas.
Pergunte( cPerg, .F. )

AADD( aSays, STR0023 )    //"Esta rotina apura as notas dos alunos no Simulado, "
AADD( aSays, STR0024)   //"conforme os parโmetros informados."
	
AADD(aButtons, { 5,.T.,{| | Pergunte( cPerg, .T.) } } )        //-- Botao Parametros    					
AADD(aButtons, { 1,.T.,{| | ( FechaBatch(), nOpca := 1 ) } } ) //-- Botao OK - Processa
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )                  //-- Botao Cancelar 

FormBatch( cCadastro, aSays, aButtons,,200,425 ) //-- Monta Tela de Processamento

If nOpca == 1
	CursorWait()
	MsgRun( STR0025,, { || ACAA015Prc() } )    //"Aguarde, processando a Apura็ใo de Resultado..."
	CursorArrow()
EndIf

Return Nil                                  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA015Prc     บAutor  ณRobson Alves        บ Data ณ  07/05/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processamento para Apuracao do Resultado.                  	    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  	    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAA015Prc()
Local lSimOk := .F.
Local lAvaOk := .F.

//-- Processa Simulados.
ACAA015Sim( @lSimOk )

//-- Processa Avaliacoes.
ACAA015Ava( @lAvaOk )

//-- Processa LOG.
ACAA015Log()

If !lSimOk .And. !lAvaOk
	MsgStop( STR0026 )   //"Nใo existem dados para Apura็ใo dos Resultados."
EndIf

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA015Sim     บAutor  ณRobson Alves        บ Data ณ  07/05/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processa Apuracao dos Simulados do tipo - Simulado.        	    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  	    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA015Sim( lSimOk )
Local cQuery     := ""
Local cAlias     := GetNextAlias()
Local aGabaritos := {}

//-- Select para obter os pontos dos Alunos - Simulado Tipo 1 = Simulado.

cQuery := "SELECT JEC.JEC_CODGAB, JEA.JEA_CODQUE, JEA.JEA_PESO, JEA.JEA_ANULA, JEA.JEA_RESPOS, JEE.JEE_RESPOS, "
cQuery += "JED.JED_CODSIM, JED.JED_NUMPRO, JED.JED_NUMRA, JEA.JEA_PONTOS "
cQuery += "FROM " +	RetSqlName("JEB") + " JEB, " + RetSqlName("JEC") + " JEC, " + RetSqlName("JAH") + " JAH, " +;
                     RetSqlName("JED") + " JED, " + RetSqlName("JEE") + " JEE, " + RetSqlName("JEA") + " JEA"
//-- Cabecalho do Cadastro de Simulados.
cQuery += " WHERE JEB.JEB_FILIAL = '" + xFilial("JEB") + "' AND"
cQuery += " JEB.JEB_PERIOD = '"  + Left( mv_par01, 2 ) + "' AND"
cQuery += " JEB.JEB_ANOLET = '"  + SubStr( mv_par01, 3, 4 ) + "' AND"
cQuery += " JEB.JEB_CODSIM >= '" + mv_par02 + "' AND"
cQuery += " JEB.JEB_CODSIM <= '" + mv_par03 + "' AND"
cQuery += " JEB.JEB_TIPO   = '1' AND"
cQuery += " JEB.JEB_CURPAD >= '" + mv_par06 + "' AND"
cQuery += " JEB.JEB_CURPAD <= '" + mv_par07 + "' AND"
//-- Provas dos Simulados.
cQuery += " JEC.JEC_FILIAL = '"  + xFilial("JEC") + "' AND"
cQuery += " JEC.JEC_CODSIM = JEB.JEB_CODSIM  AND"
cQuery += " JEC.JEC_PROVA >= '"  + mv_par04 + "' AND"
cQuery += " JEC.JEC_PROVA <= '"  + mv_par05 + "' AND"
cQuery += " JEC.JEC_CURVIG >= '" + mv_par08 + "' AND"
cQuery += " JEC.JEC_CURVIG <= '" + mv_par09 + "' AND"
cQuery += " JEC.JEC_PERLET >= '" + mv_par10 + "' AND"
cQuery += " JEC.JEC_PERLET <= '" + mv_par11 + "' AND"
cQuery += " JEC.JEC_HABILI >= '" + mv_par12 + "' AND"
cQuery += " JEC.JEC_HABILI <= '" + mv_par13 + "' AND"
cQuery += " JEC.JEC_TURMA >= '"  + mv_par14 + "'  AND"
cQuery += " JEC.JEC_TURMA <= '"  + mv_par15 + "'  AND"
//-- Cadastro de Curso Vigente.
cQuery += " JAH.JAH_FILIAL = '"  + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_CODIGO = JEC.JEC_CURVIG AND"
cQuery += " JAH.JAH_TURNO >= '"  + mv_par16 + "' AND"
cQuery += " JAH.JAH_TURNO <= '"  + mv_par17 + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par18 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par19 + "' AND"
//-- Simulados X Alunos - Alunos que foram selecinados para fazer as provas.
cQuery += " JED.JED_FILIAL = '"  + xFilial("JED") + "' AND"
cQuery += " JED.JED_CODSIM = JEC.JEC_CODSIM AND"
cQuery += " JED.JED_NUMPRO = JEC.JEC_PROVA AND"
cQuery += " JED.JED_NUMRA >= '"  + mv_par20 + "' AND"
cQuery += " JED.JED_NUMRA <= '"  + mv_par21 + "' AND"
cQuery += " JED.JED_FALTA  <> '1' AND"
//-- Alunos X Respostas.
cQuery += " JEE.JEE_FILIAL = '"  + xFilial("JEE") + "' AND"
cQuery += " JEE.JEE_CODSIM = JED.JED_CODSIM AND"
cQuery += " JEE.JEE_NUMPRO = JED.JED_NUMPRO AND"
cQuery += " JEE.JEE_NUMRA  = JED.JED_NUMRA AND"
//-- Gabarito X Respostas
cQuery += " JEA.JEA_FILIAL = '"  + xFilial("JEA") + "' AND"
cQuery += " JEA.JEA_CODGAB = JEC.JEC_CODGAB AND"
cQuery += " JEA.JEA_CODQUE = JEE.JEE_CODQUE AND"
cQuery += " ( JEA.JEA_RESPOS = JEE.JEE_RESPOS"

cQuery += " OR "
cQuery += " JEA.JEA_ANULA = '1' ) AND"

cQuery += " JEB.D_E_L_E_T_ = ' ' AND"
cQuery += " JEC.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
cQuery += " JED.D_E_L_E_T_ = ' ' AND"
cQuery += " JEE.D_E_L_E_T_ = ' ' AND"
cQuery += " JEA.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY JED.JED_CODSIM, JED.JED_NUMRA"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )

If !(cAlias)->( Eof() )
	lSimOk := .T.
EndIf	

//-- Grava a query executada.
MemoWrite( "ACAA015_1.SQL", cQuery )

JED->( dbSetOrder(1) )

While (cAlias)->( !Eof() )
	cCodSim    := (cAlias)->JED_CODSIM
	cNumPro    := (cAlias)->JED_NUMPRO
	cNumRa     := (cAlias)->JED_NUMRA
	nPontos    := 0
	aGabaritos := {}
	
	//-- Obtem a pontuacao do aluno.
	While (cAlias)->( !Eof() .And. JED_CODSIM + JED_NUMPRO + JED_NUMRA == cCodSim + cNumPro + cNumRa )
		Aadd( aGabaritos, { (cAlias)->JEC_CODGAB, (cAlias)->JEA_CODQUE, (cAlias)->JEA_PESO } )
		nPontos += (cAlias)->JEA_PONTOS
		(cAlias)->( dbSkip() )
	EndDo
	
	//-- Criterios de arredondamento.
	If ExistBlock("ACAA015P")
		nPontos := U_ACAA015P( aGabaritos )
	EndIf

	//-- Grava a pontuacao do aluno.
	If JED->( MsSeek( xFilial("JED") + (cAlias)->( cCodSim + cNumPro + cNumRa  ) ) )
		RecLock("JED", .F.)
		JED->JED_NOTA := nPontos
		JED->( MsUnLock() )
	EndIf
	
EndDo

(cAlias)->( dbCloseArea() )

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA015Ava     บAutor  ณRobson Alves        บ Data ณ  07/05/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processa Apuracao dos Simulados do tipo - Avaliacao.       	    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  	    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA015Ava( lAvaOk )
Local cQuery       := ""
Local cAlias       := GetNextAlias()
Local cCodSim      := ""
Local cCurVig      := ""
Local cPerLet      := ""
Local cHabili      := ""
Local cTurma       := ""
Local cNumPro      := ""
Local cNumRa       := ""
Local cCodAva      := ""
Local cCodAti      := ""
Local nPeso        := 0
Local nAcertos     := 0
Local nTotQue      := 0
Local nNota        := 0
Local aDisciplinas := {}
Local cMatPrf      := ""
Local nA           := 0
Local nOpcao       := 0
Local cCpoGrvJBS   := "M->JBS_FILIAL|M->JBS_NUMRA|M->JBS_CODCUR|M->JBS_PERLET|M->JBS_HABILI|M->JBS_TURMA|M->JBS_CODDIS|M->JBS_MATPRF|M->JBS_CODAVA|M->JBS_OUTRAT|M->JBS_COMPAR|M->JBS_NOTA"
Local cCpoGrvJDC   := "M->JDC_FILIAL|M->JDC_NUMRA|M->JDC_CODCUR|M->JDC_PERLET|M->JDC_HABILI|M->JDC_TURMA|M->JDC_CODDIS|M->JDC_MATPRF|M->JDC_CODAVA|M->JDC_CODATI|M->JDC_OUTRAT|M->JDC_COMPAR|M->JDC_NOTA"
Local aCamposTRB   := {}
Local cArqTRB      := ""
Local cIndTRB      := ""
Local aHeadJBS     := {}
Local aHeadJDC     := {}
Private aHeader    := {}
Private aCols      := {}
Private aColsOri   := {}
Private aColsOriJDC:= {}
Private lConceito  := .F.

//-- Define os campos do Arquivo de Trabalho.
Aadd( aCamposTRB, { "TRB_CODSIM", "C", TamSX3("JEC_CODSIM")[1]  } )
Aadd( aCamposTRB, { "TRB_NUMRA" , "C", TamSX3("JED_NUMRA")[1]  } )
Aadd( aCamposTRB, { "TRB_CURVIG", "C", TamSX3("JEC_CURVIG")[1] } )
Aadd( aCamposTRB, { "TRB_PERLET", "C", TamSX3("JEC_PERLET")[1] } )
Aadd( aCamposTRB, { "TRB_HABILI", "C", TamSX3("JEC_HABILI")[1] } )
Aadd( aCamposTRB, { "TRB_TURMA" , "C", TamSX3("JEC_TURMA")[1]  } )
Aadd( aCamposTRB, { "TRB_CODDIS", "C", TamSX3("JC7_DISCIP")[1] } )
Aadd( aCamposTRB, { "TRB_NOTA"  , "N", TamSX3("JED_NOTA")[1], TamSX3("JED_NOTA")[2] } )
Aadd( aCamposTRB, { "TRB_CODAVA", "C", TamSX3("JEC_CODAVA")[1] } )
Aadd( aCamposTRB, { "TRB_CODATI", "C", TamSX3("JEC_CODATI")[1] } )
Aadd( aCamposTRB, { "TRB_OUTRAT", "C", TamSX3("JBS_OUTRAT")[1]} )

//-- Cria o Arquivo de Trabalho
cArqTRB := CriaTrab( aCamposTRB, .T.)
		
//-- Abre o Arquivo de Trabalho.
dbUseArea(.T.,,cArqTRB,"TRB",.F.)
		
//-- Cria Indice 1 do Arquivo de Trabalho.
cIndTRB := CriaTrab( Nil, .F. )
		
//IndRegua( "TRB",cIndTRB,"TRB_NUMRA + TRB_CODDIS",,, "Indexando Arquivo de Trabalho" )
IndRegua( "TRB",cIndTRB,"TRB_CODSIM + TRB_NUMRA + TRB_CODDIS",,, STR0027 )  //"Indexando Arquivo de Trabalho"

//-- Abre o indice do Arquivo de Trabalho.
dbSetIndex( cIndTRB + OrdBagExt() )

//-- Select para comparar as Respotas Corretas das provas com as Respostas dos Alunos - Simulado Tipo 2 = Avaliacao.

cQuery := "SELECT JEC.JEC_CODSIM, JEC.JEC_CURVIG, JEC.JEC_PERLET, JEC.JEC_HABILI, JEC.JEC_TURMA, JEC.JEC_PROVA, JED.JED_NUMRA, JEC.JEC_CODGAB, JEC.JEC_CODAVA, JEC.JEC_CODATI, "
cQuery += " JC7.JC7_OUTCUR, JC7.JC7_DISCIP, JEA.JEA_CODQUE, JEA.JEA_RESPOS, JEA.JEA_ANULA, JEE.JEE_CODQUE, JEE.JEE_RESPOS, JEC.JEC_CODATI, "

//-- INICIO DO SUBSELECT.
//-- SubSelect para obter o total de questoes do Aluno por Simulado. Esse total e utilizado para calcular o peso de cada questao;
cQuery += "( SELECT COUNT(*) "
cQuery += " FROM " +	RetSqlName("JEB") + " JEB , " + RetSqlName("JEC") + " JEC1, " + RetSqlName("JAH") + " JAH, " +;
                     RetSqlName("JED") + " JED1, " + RetSqlName("JEE") + " JEE , " + RetSqlName("JC7") + " JC7, " +;
                     RetSqlName("JEA") + " JEA"
//-- Cabecalho do Cadastro de Simulados.
cQuery += " WHERE JEB.JEB_FILIAL = '" + xFilial("JEB") + "' AND"
cQuery += " JEB.JEB_PERIOD = '"  + Left( mv_par01, 2 ) + "' AND"
cQuery += " JEB.JEB_ANOLET = '"  + SubStr( mv_par01, 3, 4 ) + "' AND"
cQuery += " JEB.JEB_CODSIM >= '" + mv_par02 + "' AND"
cQuery += " JEB.JEB_CODSIM <= '" + mv_par03 + "' AND"
cQuery += " JEB.JEB_TIPO   = '2' AND"
cQuery += " JEB.JEB_CURPAD >= '" + mv_par06 + "' AND"
cQuery += " JEB.JEB_CURPAD <= '" + mv_par07 + "' AND"
//-- Provas dos Simulados.
cQuery += " JEC1.JEC_FILIAL = '"  + xFilial("JEC") + "' AND"
cQuery += " JEC1.JEC_CODSIM = JEB.JEB_CODSIM  AND"
cQuery += " JEC1.JEC_PROVA >= '"  + mv_par04 + "' AND"
cQuery += " JEC1.JEC_PROVA <= '"  + mv_par05 + "' AND"
cQuery += " JEC1.JEC_CURVIG >= '" + mv_par08 + "' AND"
cQuery += " JEC1.JEC_CURVIG <= '" + mv_par09 + "' AND"
cQuery += " JEC1.JEC_PERLET >= '" + mv_par10 + "' AND"
cQuery += " JEC1.JEC_PERLET <= '" + mv_par11 + "' AND"
cQuery += " JEC1.JEC_HABILI >= '" + mv_par12 + "' AND"
cQuery += " JEC1.JEC_HABILI <= '" + mv_par13 + "' AND"
cQuery += " JEC1.JEC_TURMA >= '"  + mv_par14 + "'  AND"
cQuery += " JEC1.JEC_TURMA <= '"  + mv_par15 + "'  AND"
//-- Cadastro de Curso Vigente.
cQuery += " JAH.JAH_FILIAL = '"  + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_CODIGO = JEC1.JEC_CURVIG AND"
cQuery += " JAH.JAH_TURNO >= '"  + mv_par16 + "' AND"
cQuery += " JAH.JAH_TURNO <= '"  + mv_par17 + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par18 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par19 + "' AND"
//-- Simulados X Alunos - Alunos que foram selecinados para fazer as provas.
cQuery += " JED1.JED_FILIAL = '"  + xFilial("JED") + "' AND"
cQuery += " JED1.JED_CODSIM = JEC1.JEC_CODSIM AND"
cQuery += " JED1.JED_NUMPRO = JEC1.JEC_PROVA AND"
cQuery += " JED1.JED_NUMRA >= '"  + mv_par20 + "' AND"
cQuery += " JED1.JED_NUMRA <= '"  + mv_par21 + "' AND"
cQuery += " JED1.JED_FALTA  <> '1' AND"
//-- Alunos X Respostas.
cQuery += " JEE.JEE_FILIAL = '"  + xFilial("JEE") + "' AND"
cQuery += " JEE.JEE_CODSIM = JED1.JED_CODSIM AND"
cQuery += " JEE.JEE_NUMPRO = JED1.JED_NUMPRO AND"
cQuery += " JEE.JEE_NUMRA  = JED1.JED_NUMRA AND"
//-- Alocacao dos Alunos - Alunos da mesmas turma.
cQuery += " JC7.JC7_FILIAL = '"  + xFilial("JC7") + "' AND"
cQuery += " JC7.JC7_NUMRA  = JED1.JED_NUMRA AND"
cQuery += " (    JC7.JC7_CODCUR = JEC1.JEC_CURVIG AND"
cQuery += " JC7.JC7_PERLET = JEC1.JEC_PERLET AND"
cQuery += " JC7.JC7_HABILI = JEC1.JEC_HABILI AND"
cQuery += " JC7.JC7_TURMA  = JEC1.JEC_TURMA AND"
cQuery += " JC7.JC7_OUTCUR = ' ' AND"
cQuery += " JC7.JC7_OUTPER = ' ' AND"
cQuery += " JC7.JC7_OUTHAB = ' ' AND"
cQuery += " JC7.JC7_OUTTUR = ' '"

cQuery += " OR "

//-- Alocacao dos Alunos - Alunos que cursam disciplinas em outras turmas.
cQuery += " JC7.JC7_OUTCUR = JEC1.JEC_CURVIG AND"
cQuery += " JC7.JC7_OUTPER = JEC1.JEC_PERLET AND"
cQuery += " JC7.JC7_OUTHAB = JEC1.JEC_HABILI AND"
cQuery += " JC7.JC7_OUTTUR = JEC1.JEC_TURMA ) AND"
cQuery += " JC7.JC7_SITDIS IN( '001', '002', '006', '010' ) AND"
cQuery += " JC7.JC7_SITUAC IN( '1', '2', '3', '4', '5', '6' ) AND"
//-- Gabarito X Respostas
cQuery += " JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND"
cQuery += " JEA.JEA_CODGAB = JEC1.JEC_CODGAB AND"
cQuery += " JEA.JEA_CODDIS = JC7.JC7_DISCIP AND"
cQuery += " JEA.JEA_CODQUE = JEE.JEE_CODQUE AND"

//-- Amarracao com o Select principal.
cQuery += " JED1.JED_NUMRA = JED.JED_NUMRA AND"
cQuery += " JEC1.JEC_CODSIM = JEC.JEC_CODSIM AND"

cQuery += " JEB.D_E_L_E_T_ = ' ' AND"
cQuery += " JEC1.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
cQuery += " JED1.D_E_L_E_T_ = ' ' AND"
cQuery += " JEE.D_E_L_E_T_ = ' ' AND"
cQuery += " JC7.D_E_L_E_T_ = ' ' AND
cQuery += " JEA.D_E_L_E_T_ = ' '

cQuery += " GROUP BY JED1.JED_NUMRA ) TOTQUE"

//-- FIM DO SUBSELECT.

cQuery += " FROM " +	RetSqlName("JEB") + " JEB, " + RetSqlName("JEC") + " JEC, " + RetSqlName("JAH") + " JAH, " +;
                     RetSqlName("JED") + " JED, " + RetSqlName("JEE") + " JEE, " + RetSqlName("JC7") + " JC7, " +;
                     RetSqlName("JEA") + " JEA"
//-- Cabecalho do Cadastro de Simulados.
cQuery += " WHERE JEB.JEB_FILIAL = '" + xFilial("JEB") + "' AND"
cQuery += " JEB.JEB_PERIOD = '"  + Left( mv_par01, 2 ) + "' AND"
cQuery += " JEB.JEB_ANOLET = '"  + SubStr( mv_par01, 3, 4 ) + "' AND"
cQuery += " JEB.JEB_CODSIM >= '" + mv_par02 + "' AND"
cQuery += " JEB.JEB_CODSIM <= '" + mv_par03 + "' AND"
cQuery += " JEB.JEB_TIPO   = '2' AND"
cQuery += " JEB.JEB_CURPAD >= '" + mv_par06 + "' AND"
cQuery += " JEB.JEB_CURPAD <= '" + mv_par07 + "' AND"
//-- Provas dos Simulados.
cQuery += " JEC.JEC_FILIAL = '"  + xFilial("JEC") + "' AND"
cQuery += " JEC.JEC_CODSIM = JEB.JEB_CODSIM  AND"
cQuery += " JEC.JEC_PROVA >= '"  + mv_par04 + "' AND"
cQuery += " JEC.JEC_PROVA <= '"  + mv_par05 + "' AND"
cQuery += " JEC.JEC_CURVIG >= '" + mv_par08 + "' AND"
cQuery += " JEC.JEC_CURVIG <= '" + mv_par09 + "' AND"
cQuery += " JEC.JEC_PERLET >= '" + mv_par10 + "' AND"
cQuery += " JEC.JEC_PERLET <= '" + mv_par11 + "' AND"
cQuery += " JEC.JEC_HABILI >= '" + mv_par12 + "' AND"
cQuery += " JEC.JEC_HABILI <= '" + mv_par13 + "' AND"
cQuery += " JEC.JEC_TURMA >= '"  + mv_par14 + "'  AND"
cQuery += " JEC.JEC_TURMA <= '"  + mv_par15 + "'  AND"
//-- Cadastro de Curso Vigente.
cQuery += " JAH.JAH_FILIAL = '"  + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_CODIGO = JEC.JEC_CURVIG AND"
cQuery += " JAH.JAH_TURNO >= '"  + mv_par16 + "' AND"
cQuery += " JAH.JAH_TURNO <= '"  + mv_par17 + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par18 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par19 + "' AND"
//-- Simulados X Alunos - Alunos que foram selecinados para fazer as provas.
cQuery += " JED.JED_FILIAL = '"  + xFilial("JED") + "' AND"
cQuery += " JED.JED_CODSIM = JEC.JEC_CODSIM AND"
cQuery += " JED.JED_NUMPRO = JEC.JEC_PROVA AND"
cQuery += " JED.JED_NUMRA >= '"  + mv_par20 + "' AND"
cQuery += " JED.JED_NUMRA <= '"  + mv_par21 + "' AND"
cQuery += " JED.JED_FALTA  <> '1' AND"
//-- Alunos X Respostas.
cQuery += " JEE.JEE_FILIAL = '"  + xFilial("JEE") + "' AND"
cQuery += " JEE.JEE_CODSIM = JED.JED_CODSIM AND"
cQuery += " JEE.JEE_NUMPRO = JED.JED_NUMPRO AND"
cQuery += " JEE.JEE_NUMRA  = JED.JED_NUMRA AND"
//-- Alocacao dos Alunos - Alunos da mesmas turma.
cQuery += " JC7.JC7_FILIAL = '"  + xFilial("JC7") + "' AND"
cQuery += " JC7.JC7_NUMRA  = JED.JED_NUMRA AND"
cQuery += " (    JC7.JC7_CODCUR = JEC.JEC_CURVIG AND"
cQuery += " JC7.JC7_PERLET = JEC.JEC_PERLET AND"
cQuery += " JC7.JC7_HABILI = JEC.JEC_HABILI AND"
cQuery += " JC7.JC7_TURMA  = JEC.JEC_TURMA AND"
cQuery += " JC7.JC7_OUTCUR = ' ' AND"
cQuery += " JC7.JC7_OUTPER = ' ' AND"
cQuery += " JC7.JC7_OUTHAB = ' ' AND"
cQuery += " JC7.JC7_OUTTUR = ' '"

cQuery += " OR "

//-- Alocacao dos Alunos - Alunos que cursam disciplinas em outras turmas.
cQuery += " JC7.JC7_OUTCUR = JEC.JEC_CURVIG AND"
cQuery += " JC7.JC7_OUTPER = JEC.JEC_PERLET AND"
cQuery += " JC7.JC7_OUTHAB = JEC.JEC_HABILI AND"
cQuery += " JC7.JC7_OUTTUR = JEC.JEC_TURMA ) AND"
cQuery += " JC7.JC7_SITDIS IN( '001', '002', '006', '010' ) AND"
cQuery += " JC7.JC7_SITUAC IN( '1', '2', '3', '4', '5', '6' ) AND"
//-- Gabarito X Respostas
cQuery += " JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND"
cQuery += " JEA.JEA_CODGAB = JEC.JEC_CODGAB AND"
cQuery += " JEA.JEA_CODDIS = JC7.JC7_DISCIP AND"
cQuery += " JEA.JEA_CODQUE = JEE.JEE_CODQUE AND"

cQuery += " JEB.D_E_L_E_T_ = ' ' AND"
cQuery += " JEC.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
cQuery += " JED.D_E_L_E_T_ = ' ' AND"
cQuery += " JEE.D_E_L_E_T_ = ' ' AND"
cQuery += " JC7.D_E_L_E_T_ = ' ' AND
cQuery += " JEA.D_E_L_E_T_ = ' '
cQuery += " ORDER BY JED.JED_NUMRA, JEC.JEC_CODSIM, JEC.JEC_PROVA"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )

If !(cAlias)->( Eof() )
	lAvaOk := .T.
EndIf	

//-- Grava a query executada.
MemoWrite( "ACAA015_2.SQL", cQuery )

JED->( dbSetOrder(1) )

While (cAlias)->( !Eof() )
	cCodSim      := (cAlias)->JEC_CODSIM
	cCurVig      := (cAlias)->JEC_CURVIG
	cPerLet      := (cAlias)->JEC_PERLET
	cHabili      := (cAlias)->JEC_HABILI
	cTurma       := (cAlias)->JEC_TURMA
	cNumPro      := (cAlias)->JEC_PROVA
	cNumRa       := (cAlias)->JED_NUMRA
	cCodAva      := (cAlias)->JEC_CODAVA
	cCodAti      := (cAlias)->JEC_CODATI
	nTotQue      := (cAlias)->TOTQUE //-- Total de questoes consideradas para o aluno.
	nPeso        := 0  //-- Peso de cada questao.
	nAcertos     := 0  //-- Numero de Questoes corretas.
	nNota        := 0  //-- Nota do Aluno.
	aDisciplinas := {} //-- Disciplinas que devem ser consideradas na apuracao do resultado.
	
	While (cAlias)->( !Eof() .And.	JEC_CODSIM + JEC_PROVA + JED_NUMRA == cCodSim + cNumPro + cNumRa )
		//-- Alem das respostas corretas, considera as questoes anuladas como acerto.
		If (cAlias)->JEA_RESPOS == (cAlias)->JEE_RESPOS .Or. (cAlias)->JEA_ANULA == "1"
			nAcertos++
		EndIf
	
		//-- Obtem as disciplinas que devem ser consideradas no Apontamento de Notas.
		If Ascan( aDisciplinas, { |x| x[1] == (cAlias)->JC7_DISCIP } ) == 0
			Aadd( aDisciplinas, { (cAlias)->JC7_DISCIP, !Empty( (cAlias)->JC7_OUTCUR ) } )
		EndIf

		(cAlias)->( dbSkip() )
	EndDo
	
	nPeso := 10 / nTotQue
	nNota := nAcertos * nPeso
	
	//-- Criterios de arredondamento.
	If ExistBlock("ACAA015N")
		nNota := U_ACAA015N( nNota )
	EndIf
	
	//-- Grava a nota do aluno Simulado X Alunos.
	If JED->( MsSeek( xFilial("JED") + cCodSim + cNumPro + cNumRa  ) ) 
		RecLock("JED", .F.)
		JED->JED_NOTA := nNota
		JED->( MsUnLock() )
	EndIf

	//-- Obtem a nota geral do Aluno para cada disciplina. Como se trata de uma avaliacao integrada, 
	//-- a nota sera a mesma para todas as disciplinas.

	If !Empty( cCodAva )
		If TRB->( MsSeek( cCodSim + cNumRa ) )
			//-- Se o Aluno ja existir atualiza sua nota geral para todas disciplinas( Ava. Integrada ), somando a calculo da da ultima nota.
			nNota += TRB->TRB_NOTA

			While TRB->( !Eof() .And. TRB_CODSIM + TRB_NUMRA == cCodSim + cNumRa )
				RecLock( "TRB", .F. )
				TRB->TRB_NOTA := nNota
				TRB->( MsUnLock() )
				
				TRB->( dbSkip() )
			EndDo
		EndIf

		For nA := 1 To Len( aDisciplinas )
			If !TRB->( MsSeek( cCodSim + cNumRa + aDisciplinas[nA, 1] ) )
				RecLock( "TRB", .T. )
				TRB->TRB_CODSIM := cCodSim
				TRB->TRB_NUMRA  := cNumRa
				TRB->TRB_CURVIG := cCurVig
				TRB->TRB_PERLET := cPerLet
				TRB->TRB_HABILI := cHabili
				TRB->TRB_TURMA  := cTurma
				TRB->TRB_CODDIS := aDisciplinas[nA, 1]
				TRB->TRB_NOTA   := nNota
				TRB->TRB_CODAVA := cCodAva
				TRB->TRB_CODATI := cCodAti
				TRB->TRB_OUTRAT := Iif( aDisciplinas[nA, 2], "1", "2" )
				TRB->( MsUnLock() )
			EndIf
		Next nA
   EndIf
EndDo

(cAlias)->( dbCloseArea() )

//-- Efetua o Apontamento de Notas .

TRB->( dbGotop() )

ACAA015Hea( "JBS" )
aHeadJBS := AClone( aHeader )
ACAA015Hea( "JDC" )
aHeadJDC := AClone( aHeader )

While !TRB->( Eof() )
	aCols := {}
	
	//-- Somente Avaliacao
	If !Empty( TRB->TRB_CODAVA ) .And. Empty( TRB->TRB_CODATI )
		aHeader := AClone( aHeadJBS )

		JBR->( dbSetOrder( 1 ) )

		cMatPrf := Posicione( "JBL", 1, xFilial("JBL") + TRB->( TRB_CURVIG + TRB_PERLET + TRB_HABILI + TRB_TURMA ) + TRB->TRB_CODDIS, "JBL_MATPRF" )
			
		If JBR->( MsSeek( xFilial("JBR") + TRB->( TRB_CURVIG + TRB_PERLET + TRB_HABILI + TRB_TURMA ) + TRB->TRB_CODDIS + TRB->TRB_CODAVA ) )
			nOpcao := 4
		Else
			nOpcao := 3
		EndIf
			
		M->JBR_CODCUR := TRB->TRB_CURVIG
		M->JBR_PERLET := TRB->TRB_PERLET
		M->JBR_HABILI := TRB->TRB_HABILI
		M->JBR_TURMA  := TRB->TRB_TURMA
		M->JBR_CODAVA := TRB->TRB_CODAVA
		M->JBR_CODDIS := TRB->TRB_CODDIS
		M->JBR_MATPRF := cMatPrf
		M->JBR_TIPO   := "3"
			
		M->JBS_FILIAL := xFilial("JBS")
		M->JBS_NUMRA  := TRB->TRB_NUMRA
		M->JBS_CODCUR := TRB->TRB_CURVIG
		M->JBS_PERLET := TRB->TRB_PERLET
		M->JBS_HABILI := TRB->TRB_HABILI
		M->JBS_TURMA  := TRB->TRB_TURMA
		M->JBS_CODDIS := TRB->TRB_CODDIS
		M->JBS_MATPRF := cMatPrf
		M->JBS_CODAVA := TRB->TRB_CODAVA
		M->JBS_OUTRAT := TRB->TRB_OUTRAT
		M->JBS_COMPAR := "1"
		M->JBS_NOTA   := TRB->TRB_NOTA
			
		ACAA015Col( cCpoGrvJBS )
			
		//-- Variaveis utilizadas pela rotina de gravacao.
		bWhile   := { || JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP) == xFilial("JC7")+M->( JBS_NUMRA+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS ) }
		cSeekJC7 := xFilial("JC7") + M->( JBS_NUMRA + JBR_CODCUR + JBR_PERLET + JBR_HABILI + JBR_TURMA + JBR_CODDIS )
	   aColsOri := AClone( aCols )

		ACA290Grava( nOpcao, bWhile, cSeekJC7 )
	//-- Avaliacao e Atividade.
	ElseIf !Empty( TRB->TRB_CODAVA ) .And. !Empty( TRB->TRB_CODATI )
		JDB->( dbSetOrder( 1 ) )
		
		aHeader := AClone( aHeadJDC )

		cMatPrf := Posicione( "JBL", 1, xFilial("JBL") + TRB->( TRB_CURVIG + TRB_PERLET + TRB_HABILI + TRB_TURMA ) + TRB->TRB_CODDIS, "JBL_MATPRF" )
		If JDB->( MsSeek( xFilial("JBR") + TRB->( TRB_CURVIG + TRB_PERLET + TRB_HABILI + TRB_TURMA ) + TRB->TRB_CODDIS + TRB->TRB_CODAVA ) )
			nOpcao := 4
		Else
			nOpcao := 3
		EndIf
			
		M->JDB_CODCUR := TRB->TRB_CURVIG
		M->JDB_PERLET := TRB->TRB_PERLET
		M->JDB_HABILI := TRB->TRB_HABILI
		M->JDB_TURMA  := TRB->TRB_TURMA
		M->JDB_CODAVA := TRB->TRB_CODAVA
		M->JDB_CODDIS := TRB->TRB_CODDIS
		M->JDB_MATPRF := cMatPrf
		M->JDB_TIPAVA := "3"
		M->JDB_ATIVID := TRB->TRB_CODATI
		M->JDB_TIPATI := "2"
			
		M->JDC_FILIAL := xFilial("JBS")
		M->JDC_NUMRA  := TRB->TRB_NUMRA
		M->JDC_CODCUR := TRB->TRB_CURVIG
		M->JDC_PERLET := TRB->TRB_PERLET
		M->JDC_HABILI := TRB->TRB_HABILI
		M->JDC_TURMA  := TRB->TRB_TURMA
		M->JDC_CODDIS := TRB->TRB_CODDIS
		M->JDC_MATPRF := cMatPrf
		M->JDC_CODAVA := TRB->TRB_CODAVA
		M->JDC_CODATI := TRB->TRB_CODATI
		M->JDC_OUTRAT := TRB->TRB_OUTRAT
		M->JDC_COMPAR := "1"
		M->JDC_NOTA   := TRB->TRB_NOTA
			
		ACAA015Col( cCpoGrvJDC )
			
		//-- Variaveis utilizadas pela rotina de gravacao.
		lConceito   := Posicione( "JAR", 1, xFilial("JAR") +M->( JDB_CODCUR + JDB_PERLET + JDB_HABILI ), "JAR_CRIAVA" ) == "2" 
	   aColsOriJDC := AClone( aCols )

		ACA760Grv( nOpcao )
	EndIf
	
	TRB->( dbSkip() )
EndDo

TRB->( dbCloseArea() )

FErase( cArqTRB + GetDBExtension() )
FErase( cIndTRB + OrdBagExt() )

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA015Log     บAutor  ณRobson Alves        บ Data ณ  07/05/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica os gabaritos que estao sem questoes cadastradas.  	    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  	    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA015Log()
Local cQuery   := ""
Local cAlias   := GetNextAlias()
Local lShowLog := .F.
Local cNomeArq := "AC015LOG"
Local cArquivo := __RelDir + cNomeArq + ".##R"
//-- Select para obter os gabaritos que estao sem questoes cadastradas.

cQuery := "SELECT DISTINCT JEC.JEC_CODGAB, JEC.JEC_CODSIM FROM " +	RetSqlName("JEB") + " JEB, " + RetSqlName("JEC") + " JEC, " +;
                                                                     RetSqlName("JAH") + " JAH, " + RetSqlName("JED") + " JED"
//-- Cabecalho do Cadastro de Simulados.
cQuery += " WHERE JEB.JEB_FILIAL = '" + xFilial("JEB") + "' AND"
cQuery += " JEB.JEB_PERIOD = '"  + Left( mv_par01, 2 ) + "' AND"
cQuery += " JEB.JEB_ANOLET = '"  + SubStr( mv_par01, 3, 4 ) + "' AND"
cQuery += " JEB.JEB_CODSIM >= '" + mv_par02 + "' AND"
cQuery += " JEB.JEB_CODSIM <= '" + mv_par03 + "' AND"
cQuery += " JEB.JEB_CURPAD >= '" + mv_par06 + "' AND"
cQuery += " JEB.JEB_CURPAD <= '" + mv_par07 + "' AND"
//-- Provas dos Simulados.
cQuery += " JEC.JEC_FILIAL = '"  + xFilial("JEC") + "' AND"
cQuery += " JEC.JEC_CODSIM = JEB.JEB_CODSIM  AND"
cQuery += " JEC.JEC_PROVA >= '"  + mv_par04 + "' AND"
cQuery += " JEC.JEC_PROVA <= '"  + mv_par05 + "' AND"
cQuery += " JEC.JEC_CURVIG >= '" + mv_par08 + "' AND"
cQuery += " JEC.JEC_CURVIG <= '" + mv_par09 + "' AND"
cQuery += " JEC.JEC_PERLET >= '" + mv_par10 + "' AND"
cQuery += " JEC.JEC_PERLET <= '" + mv_par11 + "' AND"
cQuery += " JEC.JEC_HABILI >= '" + mv_par12 + "' AND"
cQuery += " JEC.JEC_HABILI <= '" + mv_par13 + "' AND"
cQuery += " JEC.JEC_TURMA >= '"  + mv_par14 + "'  AND"
cQuery += " JEC.JEC_TURMA <= '"  + mv_par15 + "'  AND"
//-- Cadastro de Curso Vigente.
cQuery += " JAH.JAH_FILIAL = '"  + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_CODIGO = JEC.JEC_CURVIG AND"
cQuery += " JAH.JAH_TURNO >= '"  + mv_par16 + "' AND"
cQuery += " JAH.JAH_TURNO <= '"  + mv_par17 + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par18 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par19 + "' AND"
//-- Simulados X Alunos - Alunos que foram selecinados para fazer as provas.
cQuery += " JED.JED_FILIAL = '"  + xFilial("JED") + "' AND"
cQuery += " JED.JED_CODSIM = JEC.JEC_CODSIM AND"
cQuery += " JED.JED_NUMPRO = JEC.JEC_PROVA AND"
cQuery += " JED.JED_NUMRA >= '"  + mv_par20 + "' AND"
cQuery += " JED.JED_NUMRA <= '"  + mv_par21 + "' AND"
cQuery += " JED.JED_FALTA  <> '1' AND"
//-- Gabarito X Respostas
cQuery += " NOT EXISTS( SELECT * FROM " + RetSqlName("JEA") + " JEA"
cQuery += " WHERE JEA.JEA_FILIAL = '" + xFilial("JEA") + "' AND"
cQuery += " JEA.JEA_CODGAB = JEC.JEC_CODGAB AND"
cQuery += " JEA.D_E_L_E_T_ = ' ' ) AND"
cQuery += " JEB.D_E_L_E_T_ = ' ' AND"
cQuery += " JEC.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
cQuery += " JED.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )

lShowLog := !(cAlias)->( Eof() )

While (cAlias)->( !Eof() )
	AcaLog( cArquivo, STR0028 + (cAlias)->JEC_CODGAB + STR0029 + (cAlias)->JEC_CODSIM )   //"Nใo existem quest๕es cadastradas para o Gabarito: "###" do Simulado : "
	(cAlias)->( dbSkip() )
EndDo

(cAlias)->( dbCloseArea() )

If lShowLog .And. MsgYesNo( STR0030 ) //"Visualiza o Arquivo de Log ?"
	OurSpool( cNomeArq )
Endif

Ferase( cArquivo )

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA015Hea     บAutor  ณRobson Alves        บ Data ณ  07/05/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega o aHeader.                                         	    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  	    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA015Hea( cAlias )

SX3->( dbSetOrder(1) )
SX3->( MsSeek( cAlias ) )

While !Eof() .And. SX3->( X3_ARQUIVO == cAlias )
	
	If X3USO( SX3->X3_USADO ) .And. cNivel >= SX3->X3_NIVEL
		Aadd(aHeader,{ alltrim( X3Titulo() )	,;
		AllTrim( SX3->X3_CAMPO ),;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_ARQUIVO,;
		SX3->X3_CONTEXT } )
	EndIf
	
	SX3->( dbSkip() )
EndDo

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA015Col     บAutor  ณRobson Alves        บ Data ณ  07/05/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega o aCols.                                           	    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  	    บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA015Col( cCpoGrv )
Local cCampo := ""
Local nB     := 0

Aadd( aCols, Array( Len( aHeader ) + 1 ) )

For nB := 1 To Len( aHeader )
	cCampo := Alltrim(aHeader[nB,2])
	If aHeader[nB,10] <> "V" .And. cCampo $ cCpoGrv
		aCols[Len(aCols), nB] := M->&( cCampo )
	Else
		If	    aHeader[nB,8] == "C"
			aCols[Len(aCols),nB] := Space( aHeader[nB,4] )
		ElseIf aHeader[nB,8] == "N"
			aCols[Len(aCols),nB] := 0
		ElseIf aHeader[nB,8] == "D"
			aCols[Len(aCols),nB] := Ctod("")
		EndIf
	Endif
Next nB

aCols[ Len( aCols ), Len(aHeader)+1] := .F.

Return Nil
