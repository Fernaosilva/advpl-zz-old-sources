#INCLUDE "ACAR005.CH"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR005  ³ Autor ³ Cristiane Moreto      ³ Data ³ 12/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Listagem do Gabarito                                       ³±±
±±³          ³                                                            ³±±
±±³          ³ Imprimir as questoes de um gabarito relacionado a um Simu- ³±±
±±³          ³ lado + Prova                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR005                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR005()
Private cPerg := "ACR005"                                          

// Parametros utilizados na rotina
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01         Periodo do Ano/Ano Letivo        ³  
//³ mv_par02         Simulado De                      ³
//³ mv_par03         Simulado Ate                     ³
//³ mv_par04         Prova De                         ³
//³ mv_par05         Prova Ate                        ³
//³ mv_par06         Curso Padrao De                  ³
//³ mv_par07         Curso Padrao Ate                 ³
//³ mv_par08         Curso Vigente De                 ³
//³ mv_par09         Curso Vigente Ate                ³
//³ mv_par10         Periodo Letivo De                ³
//³ mv_par11         Periodo Letivo Ate               ³
//³ mv_par12         Habilitacao De                   ³
//³ mv_par13         Habilitacao Ate                  ³
//³ mv_par14         Turma De                         ³
//³ mv_par15         Turma Ate                        ³
//³ mv_par16         Turno De                         ³
//³ mv_par17         Turno Ate                        ³
//³ mv_par18         Unidade De                       ³
//³ mv_par19         Unidade Ate                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSX1(cPerg)
If Pergunte(cPerg,.T.)
	PROCESSA({|| A005Print()},STR0001) //"Gerando a Listagem do Gabarito ..."
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A005Print³ Autor ³ Cristiane Moreto      ³ Data ³ 12/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geracao da Listagem do Gabarito                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A005Print                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAR005                                                    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A005Print()

Local cDesc1    := STR0002 //"Listagem do Gabarito"
Local cDesc2    := ""
Local cDesc3    := ""
Local cString   := "JA2"

Private cTitulo   := STR0002 //"Listagem do Gabarito"
Private cTamanho  := "P"
Private wnrel	  := "ACAR005"
Private nomeprog  := "ACAR005"			
Private aReturn   := { STR0003, 1,STR0004, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private nLastKey  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a função SETPRINT.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := AllTrim(SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2," ",.F.,,,cTamanho))

If nLastKey == 27
	Set Filter To
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de armazenamento de dados.					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||ACATRB005() })
	
SetDefault(aReturn,cString)
RptStatus({|lEnd| PROCREL005(@lEnd,cTitulo,wnRel,cTamanho) })

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB005³ Autor ³ Cristiane Moreto      ³ Data ³ 17/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB005()
Local cQuery := ""

cQuery := " SELECT JEB.JEB_CODSIM CODSIM, JEB.JEB_DESSIM DESSIM, JEC.JEC_PROVA PROVA, JEB.JEB_PERIOD PERIOD, "
cQuery += " JEB.JEB_ANOLET ANOLET, JEC.JEC_CURVIG CURVIG, JAH.JAH_DESC DCURSO, JEC.JEC_PERLET PERLET, JEC.JEC_HABILI HABILI, JEC.JEC_TURMA TURMA, "
cQuery += " JEC.JEC_DATA DTPROVA, JEA.JEA_CODQUE CODQUE, JEA.JEA_RESPOS RESPOS, JEA.JEA_ANULA ANULA, JEA.JEA_CODDIS CODDIS,"
cQuery += "	(SELECT COUNT(*) FROM "+ RetSqlName("JEA") + " JEA"
cQuery += "	WHERE JEA.D_E_L_E_T_ = ' '"
cQuery += "	AND JEA.JEA_FILIAL = '" + xFilial("JEA") + "'"
cQuery += "	AND JEC.JEC_CODGAB = JEA.JEA_CODGAB) AS CONTADOR "
cQuery += " FROM "+ RetSqlName("JAH") + " JAH, "
cQuery +=           RetSqlName("JEA") + " JEA, "
cQuery +=           RetSqlName("JEB") + " JEB, "
cQuery +=           RetSqlName("JEC") + " JEC "
cQuery += " WHERE JAH.D_E_L_E_T_ = ' '"
cQuery += " AND JEA.D_E_L_E_T_ = ' '"
cQuery += " AND JEB.D_E_L_E_T_ = ' '"
cQuery += " AND JEC.D_E_L_E_T_ = ' '"
cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "'"
cQuery += " AND JEA.JEA_FILIAL = '" + xFilial("JEA") + "'"
cQuery += " AND JEB.JEB_FILIAL = '" + xFilial("JEB") + "'"
cQuery += " AND JEC.JEC_FILIAL = '" + xFilial("JEC") + "'"            
cQuery += " AND JEB.JEB_CODSIM = JEC.JEC_CODSIM"
cQuery += " AND JAH.JAH_CODIGO = JEC.JEC_CURVIG"
cQuery += " AND JEC.JEC_CODGAB = JEA.JEA_CODGAB"
cQuery += " AND JEB.JEB_PERIOD = '"       + Left( mv_par01, 2 ) + "'"
cQuery += " AND JEB.JEB_ANOLET = '"       + Right( mv_par01, 4 ) + "'"
cQuery += " AND JEB.JEB_CODSIM BETWEEN '" + mv_par02 + "' AND '" + mv_par03 + "'"
cQuery += " AND JEB.JEB_CURPAD BETWEEN '" + mv_par06 + "' AND '" + mv_par07 + "'"
cQuery += " AND JEC.JEC_PROVA BETWEEN '"  + mv_par04 + "' AND '" + mv_par05 + "'"
cQuery += " AND JEC.JEC_CURVIG BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "'"
cQuery += " AND JEC.JEC_PERLET BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "'"
cQuery += " AND JEC.JEC_HABILI BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "'"
cQuery += " AND JEC.JEC_TURMA BETWEEN '"  + mv_par14 + "' AND '" + mv_par15 + "'"
cQuery += " AND JAH.JAH_TURNO BETWEEN '"  + mv_par16 + "' AND '" + mv_par17 + "'"
cQuery += " AND JAH.JAH_UNIDAD BETWEEN '" + mv_par18 + "' AND '" + mv_par19 + "'"
cQuery += " ORDER BY CODSIM, PROVA, ANOLET, PERIOD, CODQUE"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )
TcSetField("TRB","DTPROVA","D",8,0)
TcSetField("TRB","CONTADOR","N",3,0)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL005³ Autor ³ Cristiane Moreto      ³ Data ³ 17/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL005(lEnd,wnrel,cString)

Local nTipo		 := 0
Local cSimulado  := ""
Local cProva	 := ""
Local cabec1	 := ""
Local cabec2	 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li		 := 80
m_pag	 := 1
cbTxt	 := Space(10)
cbCont := 00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()       
SetRegua(RecCount())

cSimulado := TRB->CODSIM
cProva    := TRB->PROVA

While TRB->(!Eof())
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0005 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cSimulado <> TRB->CODSIM .or. cProva <> TRB->PROVA
		If	cSimulado <> TRB->CODSIM .or. cProva <> TRB->PROVA
			li:= 80
		EndIf

		If li > 55 
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
		EndIf			

		@ li,000 PSAY STR0006   //"Simulado"
		@ li,015 PSAY TRB->CODSIM + " - " + TRB->DESSIM 
		@ li,059 PSAY STR0007   //"Prova  "
		@ li,074 PSAY TRB->PROVA 
		li++
		@ li,000 PSAY STR0008  //"Periodo"
		@ li,015 PSAY TRB->PERIOD + "/" + TRB->ANOLET	
		li++
		@ li,000 PSAY STR0009  //"Curso Vigente "
		@ li,015 PSAY TRB->CURVIG + " - " + Left(TRB->DCURSO,25)
		@ li,059 PSAY STR0010 //"Periodo Letivo  "
		@ li,074 PSAY TRB->PERLET
		li++
		@ li,000 PSAY STR0011  //"Habilitacao"
    	@ li,015 PSAY If(Empty(TRB->HABILI),Space(Len(TRB->HABILI)),TRB->HABILI) + " - "
		@ li,028 PSAY Left(Posicione("JDK",1,xFilial("JDK")+TRB->HABILI,"JDK_DESC"),30)
		@ li,059 PSAY STR0012   //"Turma "
		@ li,074 PSAY TRB->TURMA
		li++                        
		@ li,000 PSAY STR0013 //"Qtd. Questoes"
		@ li,015 PSAY Alltrim(Str(TRB->CONTADOR))
		@ li,059 PSAY STR0014   //"Data da Prova "
		@ li,074 PSAY TRB->DTPROVA
		li++
		@ li,000 PSAY __PrtThinLine()

		li++
		@ li,000 PSAY STR0015 //"Questao       Letra         Anulada          Disciplina               "
		li++           
		@ li,000 PSAY __PrtThinLine()		
		
		cSimulado := TRB->CODSIM
		cProva    := TRB->PROVA
	Endif

	li++                          
	@ li,000 PSAY TRB->CODQUE
	@ li,015 PSAY TRB->RESPOS
	@ li,030 PSAY If(TRB->ANULA="1",STR0016,STR0017) //"Sim"###"Nao"
	@ li,046 PSAY Posicione("JAE",1,xFilial("JAE")+TRB->CODDIS,"JAE_DESC")

	TRB->(dbSkip())   

EndDo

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
//³ Fecha arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("TRB")
dbCloseArea()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Cristiane Moreto       ³ Data ³12.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1 (cPerg)

PutSx1(cPerg,"01",STR0018,"","","mv_ch1","C",                      6,0,0,"G","naovazio"                                           ,""   ,""   ,"","mv_par01") //"Periodo do Ano/Ano Letivo"
PutSx1(cPerg,"02",STR0019,"","","mv_ch2","C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JEB')"                       ,"JEB",""   ,"","mv_par02") //"Simulado De"
PutSx1(cPerg,"03",STR0020,"","","mv_ch3","C",                      6,0,0,"G","'Z' $ mv_par03 .Or. ExistCpo('JEB')"                ,"JEB",""   ,"","mv_par03") //"Simulado Ate"
PutSx1(cPerg,"04",STR0021,"","","mv_ch4","C",                      2,0,0,"G",                                                     ,""   ,""   ,"","mv_par04") //"Prova De"
PutSx1(cPerg,"05",STR0022,"","","mv_ch5","C",                      2,0,0,"G","naovazio"                                           ,""   ,""   ,"","mv_par05") //"Prova Ate"
PutSx1(cPerg,"06",STR0023,"","","mv_ch6","C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JAF')"                       ,"JAF","",   "","mv_par06") //"Curso Padrao De"
PutSx1(cPerg,"07",STR0024,"","","mv_ch7","C",                      6,0,0,"G","'Z' $ mv_par07 .Or. ExistCpo('JAF')"                ,"JAF",""   ,"","mv_par07") //"Curso Padrao Ate"
PutSx1(cPerg,"08",STR0025,"","","mv_ch8","C",TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .Or. ExistCpo('JAH')"                       ,"JAH","015","","mv_par08") //"Curso Vigente De"
PutSx1(cPerg,"09",STR0026,"","","mv_ch9","C",TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ mv_par09 .Or. ExistCpo('JAH')"                ,"JAH","015","","mv_par09") //"Curso Vigente Ate"
PutSx1(cPerg,"10",STR0027,"","","mv_cha","C",                      2,0,0,"G",                                                     ,""   ,""   ,"","mv_par10") //"Periodo Letivo De"
PutSx1(cPerg,"11",STR0028,"","","mv_chb","C",                      2,0,0,"G","naovazio"                                           ,""   ,""   ,"","mv_par11") //"Periodo Letivo Ate"
PutSx1(cPerg,"12",STR0029,"","","mv_chc","C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JDK')"                       ,"J50",""   ,"","mv_par12") //"Habilitacao De"
PutSx1(cPerg,"13",STR0030,"","","mv_chd","C",                      6,0,0,"G","'Z' $ mv_par13 .Or. ExistCpo('JDK')"                ,"J50",""   ,"","mv_par13") //"Habilitacao Ate"
PutSx1(cPerg,"14",STR0031,"","","mv_che","C",TamSX3("JBO_TURMA")[1] ,0,0,"G",                                                     ,""   ,"016",  ,"mv_par14") //"Turma De"
PutSx1(cPerg,"15",STR0032,"","","mv_chf","C",TamSX3("JBO_TURMA")[1] ,0,0,"G","naovazio"                                           ,""   ,"016","","mv_par15") //"Turma Ate"
PutSx1(cPerg,"16",STR0033,"","","mv_chg","C",                      3,0,0,"G","Vazio() .Or. ExistCpo('SX5','F5'+mv_par16)"         ,"F5" ,""   ,"","mv_par16") //"Turno De"
PutSx1(cPerg,"17",STR0034,"","","mv_chh","C",                      3,0,0,"G","'Z' $ mv_par17 .Or. ExistCpo('SX5','F5'+mv_par17)"  ,"F5" ,""   ,"","mv_par17") //"Turno Ate"
PutSx1(cPerg,"18",STR0035,"","","mv_chi","C",                      6,0,0,"G","Vazio() .Or. ExistCpo('JA3')"                       ,"JA3",""   ,"","mv_par18") //"Unidade De"
PutSx1(cPerg,"19",STR0036,"","","mv_chj","C",                      6,0,0,"G","'Z' $ mv_par19 .Or. ExistCpo('JA3')"                ,"JA3",""   ,"","mv_par19") //"Unidade Ate"

Return
