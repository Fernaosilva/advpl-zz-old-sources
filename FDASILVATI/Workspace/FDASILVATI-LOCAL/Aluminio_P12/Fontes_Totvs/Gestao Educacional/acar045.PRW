#INCLUDE "ACAR045.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR045  ³ Autor ³ Regiane Rocha Barreira ³ Data ³21/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório - Listagem das Respostas dos Alunos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR045()

Local cDesc1  := STR0002 //"Emite a listagem das Respostas dos Alunos"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "JEE"
Local aOrd	  := {STR0003,STR0004}	//"Nome do Aluno"###"Matricula"

Private cTitulo	  := STR0001 //"Listagem das Respostas dos Alunos"
Private cTamanho  := "G"
Private wnrel	  := "ACAR045"
Private nomeprog  := "ACAR045"			
Private cPerg     := "ACR045"
Private aReturn   := { STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1( cPerg, "01", STR0007, "", "", "mv_ch1", "C",                      6,0,0,"G",""                                                    ,""   ,""   ,"","mv_par01") //"Periodo do Ano / Ano Letivo"
PutSx1( cPerg, "02", STR0008, "", "", "mv_ch2", "C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JEB')"                        ,"JEB",""   ,"","mv_par02") //"Simulado De  ?"
PutSx1( cPerg, "03", STR0009, "", "", "mv_ch3", "C",                      6,0,0,"G","'Z' $ mv_par03 .Or. ExistCpo('JEB')"                 ,"JEB",""   ,"","mv_par03") //"Simulado Ate ?"
PutSx1( cPerg, "04", STR0010, "", "", "mv_ch4", "C",                      2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par04") //"Prova De ?"
PutSx1( cPerg, "05", STR0011, "", "", "mv_ch5", "C",                      2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par05") //"Prova Ate ?"
PutSx1( cPerg, "06", STR0012, "", "", "mv_ch6", "C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JAF')"                        ,"JAF",""   ,"","mv_par06") //"Curso Padrao De ?"
PutSx1( cPerg, "07", STR0013, "", "", "mv_ch7", "C",                      6,0,0,"G","'Z' $ mv_par07 .Or. ExistCpo('JAF')"                 ,"JAF",""   ,"","mv_par07") //"Curso Padrao Ate ?"
PutSx1( cPerg, "08", STR0014, "", "", "mv_ch8", "C",TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .Or. ExistCpo('JAH')"                        ,"JAH","015","","mv_par08") //"Curso Vigente De ?"
PutSx1( cPerg, "09", STR0015, "", "", "mv_ch9", "C",TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ mv_par09 .Or. ExistCpo('JAH')"                 ,"JAH","015","","mv_par09") //"Curso Vigente Ate ?"
PutSx1( cPerg, "10", STR0016, "", "", "mv_cha", "C",                      2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par10") //"Periodo Letivo De ?"
PutSx1( cPerg, "11", STR0017, "", "", "mv_chb", "C",                      2,0,0,"G",""                                                    ,""   ,""   ,"","mv_par11") //"Periodo Letivo Ate ?"
PutSx1( cPerg, "12", STR0018, "", "", "mv_chc", "C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JDK')"                        ,"J50",""   ,"","mv_par12") //"Habilitacao De ?"
PutSx1( cPerg, "13", STR0019, "", "", "mv_chd", "C",                      6,0,0,"G","'Z' $ mv_par13 .Or. ExistCpo('JDK')"                 ,"J50",""   ,"","mv_par13") //"Habilitacao Ate ?"
PutSx1( cPerg, "14", STR0020, "", "", "mv_che", "C",TamSX3("JBO_TURMA")[1] ,0,0,"G",""                                                    ,""   ,"016","","mv_par14") //"Turma De ?"
PutSx1( cPerg, "15", STR0021, "", "", "mv_chf", "C",TamSX3("JBO_TURMA")[1] ,0,0,"G",""                                                    ,""   ,"016","","mv_par15") //"Turma Ate ?"
PutSx1( cPerg, "16", STR0022, "", "", "mv_chg", "C",                      3,0,0,"G","Vazio() .Or. ExistCpo('SX5', 'F5' + mv_par16)"       ,"F5" ,""   ,"","mv_par16") //"Turno De ?"
PutSx1( cPerg, "17", STR0023, "", "", "mv_chh", "C",                      3,0,0,"G","'Z' $ mv_par17 .Or. ExistCpo('SX5', 'F5' + mv_par17)","F5" ,""   ,"","mv_par17") //"Turno Ate ?"
PutSx1( cPerg, "18", STR0024, "", "", "mv_chi", "C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JA3')"                        ,"JA3",""   ,"","mv_par18") //"Unidade De ?"
PutSx1( cPerg, "19", STR0025, "", "", "mv_chj", "C",                      6,0,0,"G","'Z' $ mv_par19 .Or. ExistCpo('JA3')"                 ,"JA3",""   ,"","mv_par19") //"Unidade Ate ?"
                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte( cPerg, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a função SETPRINT.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de armazenamento de dados.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||ACATRB045() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL045(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB045³ Autor ³ Regiane Rocha Barreira³ Data ³ 21/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB045()

Local cOrder := ""
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrder := "JEB.JEB_CODSIM,JEC.JEC_PROVA,"

If aReturn[8]== 1
	cOrder += "JA2.JA2_NOME"
Else
	cOrder += "JED.JED_NUMRA"
Endif

cQuery := "SELECT "
cQuery += " JEB.JEB_CODSIM CODSIM, JEB.JEB_DESSIM DESSIM, JEC.JEC_PROVA PROVA, JEB.JEB_PERIOD PERIOD, "
cQuery += " JEB.JEB_ANOLET ANOLET, JEC.JEC_CURVIG CURVIG, JEC.JEC_PERLET PERLET, JEC.JEC_HABILI HABILI, "
cQuery += " JEC.JEC_TURMA TURMA, JEC.JEC_DATA DTPROVA, JEC.JEC_CODGAB CODGAB, JED.JED_NUMRA NUMRA, "
cQuery += " JA2.JA2_NOME NOME, JEE.JEE_RESPOS RESPOS "

cQuery += " From  " + RetSQLName("JA2") + " JA2, " + RetSqlName("JAH") + " JAH, " + RetSqlName("JEB") + " JEB, "
cQuery += + RetSQLName("JEC") + " JEC, " + RetSQLName("JED") + " JED, " + RetSQLName("JEE") + " JEE "

cQuery += " Where JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND"
cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQuery += " JEB.JEB_FILIAL = '" + xFilial("JEB") + "' AND"
cQuery += " JEC.JEC_FILIAL = '" + xFilial("JEC") + "' AND"
cQuery += " JED.JED_FILIAL = '" + xFilial("JED") + "' AND"
cQuery += " JEE.JEE_FILIAL = '" + xFilial("JEE") + "' AND"

cQuery += " JEB.JEB_PERIOD = '" + Left( mv_par01, 2 ) + "' AND"
cQuery += " JEB.JEB_ANOLET = '" + SubStr( mv_par01, 3, 4 ) + "' AND"
cQuery += " JEB.JEB_CODSIM >= '" + mv_par02 + "' AND"
cQuery += " JEB.JEB_CODSIM <= '" + mv_par03 + "' AND"
cQuery += " JEB.JEB_CURPAD >= '" + mv_par06 + "' AND"
cQuery += " JEB.JEB_CURPAD <= '" + mv_par07 + "' AND"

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

cQuery += " JAH.JAH_CODIGO = JEC.JEC_CURVIG AND"
cQuery += " JAH.JAH_TURNO >= '" + mv_par16 + "' AND"
cQuery += " JAH.JAH_TURNO <= '" + mv_par17 + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par18 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par19 + "' AND"

cQuery += " JED.JED_CODSIM = JEC.JEC_CODSIM AND"
cQuery += " JED.JED_NUMPRO = JEC.JEC_PROVA  AND"

cQuery += " JA2.JA2_NUMRA = JED.JED_NUMRA AND"

cQuery += " JEE.JEE_CODSIM = JED.JED_CODSIM AND"
cQuery += " JEE.JEE_NUMPRO = JED.JED_NUMPRO AND"
cQuery += " JEE.JEE_NUMRA  = JED.JED_NUMRA AND"

cQuery += " JA2.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
cQuery += " JEB.D_E_L_E_T_ = ' ' AND"
cQuery += " JEC.D_E_L_E_T_ = ' ' AND"
cQuery += " JED.D_E_L_E_T_ = ' ' AND"
cQuery += " JEE.D_E_L_E_T_ = ' '"

cQuery += "	Order by " + cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )
TcSetField("TRB","DTPROVA","D",8,0)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL045³ Autor ³ Regiane Rocha Barreira³ Data ³ 21/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL045(lEnd,wnrel,cString)

Local nTipo		 := 0
Local cSimulado  := ""
Local cProva	 := ""
Local cNumRA	 := ""
Local nCont		 := 0	//Variavel auxiliar para exibir o contador de alunos por Simulado + Prova
Local cabec1	 := ""
Local cabec2	 := ""
Local nCntFor	 := 0
Local nResp		 := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha/coluna e pagina					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li	   := 80
nCol   := 00
m_pag  := 1
cbTxt  := Space(10)
cbCont := 00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())

cSimulado := TRB->CODSIM
cProva    := TRB->PROVA
cNumRA    := TRB->NUMRA
 
While !Eof()
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0036 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cSimulado <> TRB->CODSIM .or. cProva <> TRB->PROVA
		If	cSimulado <> TRB->CODSIM .or. cProva <> TRB->PROVA
			li+=5
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0035 + Alltrim(Str(nCont))	//"Total de Alunos: "
			li++
			@ li,000 PSAY __PrtThinLine()
			li:= 80
			nCont := 0
		EndIf

		If li > 55 
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
		EndIf			

		@ li,000 PSAY STR0026  + TRB->CODSIM + " - " + TRB->DESSIM //"Simulado      "
		@ li,085 PSAY STR0027  + TRB->PROVA //"Prova          "
		li++
		@ li,000 PSAY STR0028 + TRB->PERIOD + "/" + TRB->ANOLET	//"Periodo       "
		li++
		@ li,000 PSAY STR0029 + TRB->CURVIG + " - " + Posicione("JAH",1,xFilial("JAH")+TRB->CURVIG,"JAH_DESC")	//"Curso Vigente "
		@ li,085 PSAY STR0030 + TRB->PERLET //"Periodo Letivo "
		li++
		@ li,000 PSAY STR0031 + TRB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK")+TRB->HABILI,"JDK_DESC")//"Habilitação   "
		@ li,085 PSAY STR0032 + TRB->TURMA	//"Turma          "
		li++
		@ li,000 PSAY STR0033 + DTOC(TRB->DTPROVA)	//"Data da Prova "
		li+=2
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0034	//"Matricula            Nome do Aluno                                                     Questões/Respostas"
		li++

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime os códigos das questões.							 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCol := 082


		cQuery := "SELECT COUNT(*) AS nTotQuesta FROM " + RetSqlName("JEE") + " JEE WHERE JEE.JEE_CODSIM = '" + TRB->CODSIM + "' AND "
		cQuery += " JEE.JEE_NUMPRO = '" + TRB->PROVA + "' AND JEE.D_E_L_E_T_ = ' ' AND JEE.JEE_FILIAL = '" + xFilial("JEE") + "'"
		cQuery += " GROUP BY JEE.JEE_CODSIM, JEE.JEE_NUMPRO, JEE.JEE_NUMRA "
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERYQUE", .F., .T.)
		dbSelectArea("QUERYQUE")
		nTotQues := QUERYQUE->nTotQuesta				
		
		QUERYQUE->(DbCloseArea())
		
		For nCntFor	:= 1 To nTotQues
			if nCntFor == 40
				@ li,nCol PSAY StrZero(nCntFor,2)		
				li++
				nCol := 082
			Else
				@ li,nCol PSAY StrZero(nCntFor,2)		
				nCol+=3
			Endif
        Next nCntFor

		li++
		@ li,000 PSAY __PrtThinLine()		

		cSimulado := TRB->CODSIM
		cProva    := TRB->PROVA
	Endif

	li+=2       
	nCol := 083
	nResp := 1
	nCont+=1

	dbSelectArea("TRB")
	
	@ li,000 PSAY TRB->NUMRA
	@ li,021 PSAY TRB->NOME

	While cSimulado == TRB->CODSIM .AND. cProva == TRB->PROVA .AND. cNumRA == TRB->NUMRA .AND. nResp <= 40
		@ li,nCol PSAY TRB->RESPOS
		If nResp = 40
			nCol := 083
			nResp := 1
			li++
		Else
			nCol+=3
			nResp+=1
        EndIf
		TRB->( dbSkip() )	
	EndDo

	cNumRA := TRB->NUMRA
EndDo

If nCont > 0
	li+=5
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0035 + Alltrim(Str(nCont))	//"Total de Alunos: "
	li++
	@ li,000 PSAY __PrtThinLine()

	roda(CbCont,cbtxt,cTamanho)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("TRB")
dbCloseArea()

Return Nil
