#INCLUDE "ACAR185.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR185  ³ Autor ³ Regiane Rocha Barreira ³ Data ³11/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório - Listagem de Alunos para Assinatura 	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR185()

Local cDesc1  := STR0002 //"Emite a Listagem de Alunos para Assinatura"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "JEP"

Private cTitulo	  := STR0001 //"Listagem de Alunos para Assinatura"
Private cTamanho  := "G"
Private wnrel	  := "ACAR185"
Private nomeprog  := "ACAR185"			
Private cPerg     := "ACR185"
Private aReturn   := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1( cPerg, "01", STR0005, "", "", "mv_ch1", "C",06,0,0,"G","Vazio() .Or. ExistCpo('JEH')"       , "JEH"	,"","","mv_par01","","","","","","","","","","","","","","","","" ) //"Concurso De  ?"
PutSx1( cPerg, "02", STR0006, "", "", "mv_ch2", "C",06,0,0,"G","'Z' $ mv_par02 .Or. ExistCpo('JEH')", "JEH"	,"","","mv_par02","","","","","","","","","","","","","","","","" ) //"Concurso Ate ?"
PutSx1( cPerg, "03", STR0007, "", "", "mv_ch3", "C",15,0,0,"G","Vazio() .Or. ExistCpo('JA2')"       , "JEP"	,"","","mv_par03","","","","","","","","","","","","","","","","" ) //"R.A. De ?"
PutSx1( cPerg, "04", STR0008, "", "", "mv_ch4", "C",15,0,0,"G","'Z' $ mv_par04 .Or. ExistCpo('JA2')", "JEP"   ,"","","mv_par04","","","","","","","","","","","","","","","","" ) //"R.A. Ate ?"
PutSx1( cPerg, "05", STR0009, "", "", "mv_ch5", "C",06,0,0,"G","Vazio() .Or. ExistCpo('JAH')"       , "JGP001"	,"","","mv_par05","","","","","","","","","","","","","","","","" ) //"Curso Vigente De ?"
PutSx1( cPerg, "06", STR0010, "", "", "mv_ch6", "C",06,0,0,"G","'Z' $ mv_par06 .Or. ExistCpo('JAH')", "JGP001"	,"","","mv_par06","","","","","","","","","","","","","","","","" ) //"Curso Vigente Ate ?"
PutSx1( cPerg, "07", STR0011, "", "", "mv_ch7", "C",06,0,0,"G","Vazio() .Or. ExistCpo('JDK')"       , "JGP002"	,"","","mv_par07","","","","","","","","","","","","","","","","" ) //"Habilitacao De ?"
PutSx1( cPerg, "08", STR0012, "", "", "mv_ch8", "C",06,0,0,"G","'Z' $ mv_par08 .Or. ExistCpo('JDK')", "JGP002"	,"","","mv_par08","","","","","","","","","","","","","","","","" ) //"Habilitacao Ate ?"
PutSx1( cPerg, "09", STR0013, "", "", "mv_ch9", "C",02,0,0,"G",""                                   , ""		,"","","mv_par09","","","","","","","","","","","","","","","","" ) //"Periodo Letivo De ?"
PutSx1( cPerg, "10", STR0014, "", "", "mv_cha", "C",02,0,0,"G",""                                   , ""		,"","","mv_par10","","","","","","","","","","","","","","","","" ) //"Periodo Letivo Ate ?"
PutSx1( cPerg, "11", STR0015, "", "", "mv_chb", "C",15,0,0,"G","Vazio() .Or. ExistCpo('JAE')"       , "JEL"	,"","","mv_par11","","","","","","","","","","","","","","","","" ) //"Disciplina De ?"
PutSx1( cPerg, "12", STR0016, "", "", "mv_chc", "C",15,0,0,"G","'Z' $ mv_par12 .Or. ExistCpo('JAE')", "JEL"	,"","","mv_par12","","","","","","","","","","","","","","","","" ) //"Disciplina Ate ?"
PutSx1( cPerg, "13", STR0017, "", "", "mv_chd", "N",01,0,0,"C",""                                   , ""   	,"","","mv_par13",STR0018,STR0018,STR0018,"",STR0019,STR0019,STR0019,STR0020,STR0020,STR0020,STR0021,STR0021,STR0021,"","","" ) //"Tipo de Prova ?" ### "Objetiva"/"Discursiva"/"Entrevista/Todos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte( cPerg, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a função SETPRINT.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,cTamanho)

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
Processa({||ACATRB185() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL185(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB185³ Autor ³ Regiane Rocha Barreira³ Data ³ 11/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB185()

Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT"
cQuery += " JEH.JEH_CODCON CODCON, JEH.JEH_DESCON DESCON, JEH.JEH_ANOLET ANOLET, JEH.JEH_PERANO PERANO, "
cQuery += " JGP.JGP_CODCUR CODCURJGP, JGP.JGP_PERLET PERLET, JGP.JGP_CODHAB CODHAB, JEL.JEL_CODDIS CODDIS, "
cQuery += " JEO.JEO_TIPPRO TIPPRO, JEO.JEO_DTPRO DTPRO, JEP.JEP_NUMINS NUMINS, JEP.JEP_NUMRA NUMRA, "
cQuery += " JA2.JA2_NOME NOME, JBE.JBE_CODCUR CODCURJBE, JBE.JBE_HABILI HABILI"

cQuery += " FROM  "  + RetSQLName("JEP") + " JEP, "  + RetSQLName("JEQ") + " JEQ, " + RetSqlName("JEH") + " JEH, "
cQuery +=  + RetSqlName("JEL") + " JEL, " + RetSQLName("JGP") + " JGP, " + RetSQLName("JEO") + " JEO, "
cQuery +=  + RetSQLName("JA2") + " JA2, " + RetSqlName("JBE") + " JBE "

cQuery += " WHERE JEP.JEP_FILIAL = '" + xFilial("JEP") + "' AND"
cQuery += " JEP.JEP_CODCON >= '" + mv_par01 + "' AND"
cQuery += " JEP.JEP_CODCON <= '" + mv_par02 + "' AND"

cQuery += " JEP.JEP_NUMRA >= '" + mv_par03 + "' AND"
cQuery += " JEP.JEP_NUMRA <= '" + mv_par04 + "' AND"

cQuery += " JEP.JEP_CODCUR >= '" + mv_par05 + "' AND"
cQuery += " JEP.JEP_CODCUR <= '" + mv_par06 + "' AND"
                                                     
cQuery += " JEP.JEP_CODHAB >= '" + mv_par07 + "' AND"
cQuery += " JEP.JEP_CODHAB <= '" + mv_par08 + "' AND"

cQuery += " JEP.JEP_PERLET >= '" + mv_par09 + "' AND"
cQuery += " JEP.JEP_PERLET <= '" + mv_par10 + "' AND"

cQuery += " JEP.JEP_CODDIS >= '" + mv_par11 + "' AND"
cQuery += " JEP.JEP_CODDIS <= '" + mv_par12 + "' AND"

cQuery += " JEQ.JEQ_FILIAL = '" + xFilial("JEQ") + "' AND"
cQuery += " JEQ.JEQ_NUMINS  = JEP.JEP_NUMINS  AND"
cQuery += " JEQ.JEQ_SITPR  <> '3'  AND"

If mv_par13 <> 4
	cQuery += " JEQ.JEQ_TIPPRO  = '" + Str(mv_par13,1) + "' AND"    
EndIf

cQuery += " JEH.JEH_FILIAL = '" + xFilial("JEH") + "' AND"
cQuery += " JEH.JEH_CODCON = JEP.JEP_CODCON AND"

cQuery += " JEL.JEL_FILIAL = '" + xFilial("JEL") + "' AND"
cQuery += " JEL.JEL_CODCON = JEP.JEP_CODCON AND"
cQuery += " JEL.JEL_CODDIS = JEP.JEP_CODDIS AND"

cQuery += " JGP.JGP_FILIAL = '" + xFilial("JGP") + "' AND"
cQuery += " JGP.JGP_CODCON = JEL.JEL_CODCON AND"
cQuery += " JGP.JGP_CODDIS = JEL.JEL_CODDIS AND"

cQuery += " JEO.JEO_FILIAL = '" + xFilial("JEO") + "' AND"
cQuery += " JEO.JEO_CODCON = JEP.JEP_CODCON AND"
cQuery += " JEO.JEO_CODCUR = JEP.JEP_CODCUR AND"
cQuery += " JEO.JEO_PERLET = JEP.JEP_PERLET AND"
cQuery += " JEO.JEO_CODHAB = JEP.JEP_CODHAB AND"
cQuery += " JEO.JEO_CODDIS = JEP.JEP_CODDIS AND"
cQuery += " JEO.JEO_TIPPRO = JEQ.JEQ_TIPPRO AND"

cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND"
cQuery += " JA2.JA2_NUMRA = JEP.JEP_NUMRA AND"

cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
cQuery += " JBE.JBE_NUMRA = JEP.JEP_NUMRA AND"

cQuery += " JEP.D_E_L_E_T_ = ' ' AND"
cQuery += " JEQ.D_E_L_E_T_ = ' ' AND"
cQuery += " JEH.D_E_L_E_T_ = ' ' AND"
cQuery += " JEL.D_E_L_E_T_ = ' ' AND"
cQuery += " JGP.D_E_L_E_T_ = ' ' AND"
cQuery += " JEO.D_E_L_E_T_ = ' ' AND"
cQuery += " JA2.D_E_L_E_T_ = ' ' AND"
cQuery += " JBE.D_E_L_E_T_ = ' ' "

cQuery += "	ORDER BY JEH.JEH_CODCON, JGP.JGP_CODCUR, JEL.JEL_CODDIS, JEO.JEO_TIPPRO, JEP.JEP_NUMINS"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )
TcSetField("TRB","DTPRO","D",8,0)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL185³ Autor ³ Regiane Rocha Barreira³ Data ³ 11/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL185(lEnd,wnrel,cString)

Local nTipo		:= 0
Local cCodCon	:= ""
Local cCodCur	:= ""
Local cCodDis	:= ""
Local cTipPro	:= ""
Local cabec1	:= ""
Local cabec2	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li		:= 80
m_pag	:= 1
cbTxt	:= Space(10)
cbCont	:= 00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())

cCodCon := TRB->CODCON
cCodCur := TRB->CODCURJGP
cCodDis := TRB->CODDIS
cTipPro := TRB->TIPPRO

While !Eof()
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0032 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cCodCon <> TRB->CODCON .or. cCodCur <> TRB->CODCURJGP .or. cCodDis <> TRB->CODDIS .or. cTipPro <> TRB->TIPPRO

		If cCodCon <> TRB->CODCON .or. cCodCur <> TRB->CODCURJGP .or. cCodDis <> TRB->CODDIS .or. cTipPro <> TRB->TIPPRO		
			li := 80
		EndIf

		If li > 55
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
		EndIf

		@ li,000 PSAY STR0022 + AllTrim(TRB->CODCON) + " - " + AllTrim(TRB->DESCON) //"Concurso: "
		@ li,045 PSAY STR0023 + TRB->ANOLET //"Ano Letivo: "
		@ li,065 PSAY STR0024 + TRB->PERANO //"Periodo do Ano: "
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2

		@ li,000 PSAY STR0025 + AllTrim(TRB->CODCURJGP) + " - " + AllTrim(Posicione("JAH",1,xFilial("JAH")+TRB->CODCURJGP,"JAH_DESC"))	//"Curso Vigente: "
		@ li,080 PSAY STR0026 + TRB->PERLET //"Periodo Letivo: "

		li++
		@ li,000 PSAY STR0027 + AllTrim(TRB->CODHAB) + " - " + AllTrim(Posicione("JDK",1,xFilial("JDK")+TRB->CODHAB,"JDK_DESC"))	//"Habilitação: "

		li++
		@ li,000 PSAY STR0028 + AllTrim(TRB->CODDIS) + " - " + AllTrim(Posicione("JAE",1,xFilial("JAE")+TRB->CODDIS,"JAE_DESC"))	//"Disciplina: "

		li++
		@ li,000 PSAY STR0029 + TRB->TIPPRO + " - " + If(TRB->TIPPRO = '1', STR0018, If(TRB->TIPPRO = '2', STR0019, STR0020))	//"Tipo da Prova"###"Objetiva"/"Discursiva"/"Entrevista"
		@ li,040 PSAY STR0030 + DTOC(TRB->DTPRO)	//"Data: "
		li++
		@ li,000 PSAY __PrtThinLine()

		li+=2
		@ li,000 PSAY STR0031	//"No. Inscricao       R.A. do Aluno      Nome do Aluno                               Curso Vigente Origem                                  Habilitacao                                          Assinatura do Aluno"
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2
				
		cCodCon := TRB->CODCON
		cCodCur := TRB->CODCURJGP
		cCodDis := TRB->CODDIS
		cTipPro := TRB->TIPPRO
	Endif

	@ li,000 PSAY AllTrim(TRB->NUMINS)
	@ li,020 PSAY AllTrim(TRB->NUMRA)
	@ li,039 PSAY Left(TRB->NOME,40)
	@ li,083 PSAY AllTrim(TRB->CODCURJBE) + " - " + Left(Posicione("JAH",1,xFilial("JAH")+TRB->CODCURJBE,"JAH_DESC"),40)	//"Curso Vigente Origem"
	@ li,137 PSAY AllTrim(TRB->HABILI)	+ " - " + Left(Posicione("JDK",1,xFilial("JDK")+TRB->HABILI,"JDK_DESC"),40)	//"Habilitação"
	@ li,190 PSAY "______________________________"
	li++
	dbSkip()
EndDo

roda(CbCont,cbtxt,cTamanho)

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