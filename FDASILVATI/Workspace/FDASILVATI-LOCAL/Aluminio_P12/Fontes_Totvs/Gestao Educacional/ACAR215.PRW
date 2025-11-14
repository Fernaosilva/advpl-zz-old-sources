#INCLUDE "ACAR215.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR215  ³ Autor ³ Regiane Rocha Barreira ³ Data ³20/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório - Listagem de Classificados Proxima Prova        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR215()

Local cDesc1  := STR0002 //"Emite a Listagem de Classificados Proxima Prova"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "JEP"

Private cTitulo	  := STR0001 //"Listagem de Classificados Proxima Prova"
Private cTamanho  := "M"
Private wnrel	  := "ACAR215"
Private nomeprog  := "ACAR215"			
Private cPerg     := "ACR215"
Private aReturn   := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1( cPerg, "01", STR0005, "", "", "mv_ch1", "C",06,0,0,"G","Vazio() .Or. ExistCpo('JEH')"       , "JEH"	,"","","mv_par01","","","","","","","","","","","","","","","","" ) //"Concurso De  ?"
PutSx1( cPerg, "02", STR0006, "", "", "mv_ch2", "C",06,0,0,"G","'Z' $ mv_par02 .Or. ExistCpo('JEH')", "JEH"	,"","","mv_par02","","","","","","","","","","","","","","","","" ) //"Concurso Ate ?"
PutSx1( cPerg, "03", STR0007, "", "", "mv_ch3", "C",15,0,0,"G","Vazio() .Or. ExistCpo('JAE')"       , "JEL"	,"","","mv_par03","","","","","","","","","","","","","","","","" ) //"Disciplina De ?"
PutSx1( cPerg, "04", STR0008, "", "", "mv_ch4", "C",15,0,0,"G","'Z' $ mv_par04 .Or. ExistCpo('JAE')", "JEL"	,"","","mv_par04","","","","","","","","","","","","","","","","" ) //"Disciplina Ate ?"
PutSx1( cPerg, "05", STR0009, "", "", "mv_ch5", "N",01,0,0,"C",""                                   , ""   	,"","","mv_par05",STR0010,STR0010,STR0010,"",STR0011,STR0011,STR0011,STR0012,STR0012,STR0012,STR0013,STR0013,STR0013,"","","" ) //"Tipo de Prova ?" "Objetiva"###"Discursiva"###"Entrevista"###"Todos"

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
Processa({||ACATRB215() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL215(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB215³ Autor ³ Regiane Rocha Barreira³ Data ³ 20/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB215()

Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT"
cQuery += " JEH.JEH_CODCON CODCON, JEH.JEH_DESCON DESCON, JEH.JEH_ANOLET ANOLET, JEH.JEH_PERANO PERANO, "
cQuery += " JEL.JEL_CODDIS CODDIS, "
cQuery += " JEO.JEO_TIPPRO TIPPRO, JEO.JEO_DTPRO DTPRO, "
cQuery += " JEP.JEP_NUMINS NUMINS, JEP.JEP_NUMRA NUMRA, "
cQuery += " JA2.JA2_NOME NOME "

cQuery += " FROM  "  + RetSQLName("JEP") + " JEP, " + RetSQLName("JEQ") + " JEQ, " + RetSqlName("JEH") + " JEH, "
cQuery += + RetSqlName("JEL") + " JEL, " + RetSQLName("JEO") + " JEO, " + RetSQLName("JA2") + " JA2 "

cQuery += " WHERE JEP.JEP_FILIAL = '" + xFilial("JEP") + "' AND"
cQuery += " JEP.JEP_CODCON >= '" + mv_par01 + "' AND"
cQuery += " JEP.JEP_CODCON <= '" + mv_par02 + "' AND"

cQuery += " JEP.JEP_CODDIS >= '" + mv_par03 + "' AND"
cQuery += " JEP.JEP_CODDIS <= '" + mv_par04 + "' AND"

cQuery += " JEQ.JEQ_FILIAL = '" + xFilial("JEQ") + "' AND"
cQuery += " JEQ.JEQ_NUMINS = JEP.JEP_NUMINS AND"
cQuery += " JEQ.JEQ_SITPR  = '3' AND"

If mv_par05 <> 4
	cQuery += " JEQ.JEQ_TIPPRO  = '" + Str(mv_par05,1) + "' AND"    
EndIf

cQuery += " JEH.JEH_FILIAL = '" + xFilial("JEH") + "' AND"
cQuery += " JEH.JEH_CODCON = JEP.JEP_CODCON AND"

cQuery += " JEL.JEL_FILIAL = '" + xFilial("JEL") + "' AND"
cQuery += " JEL.JEL_CODCON = JEP.JEP_CODCON AND"
cQuery += " JEL.JEL_CODDIS = JEP.JEP_CODDIS AND"

cQuery += " JEO.JEO_FILIAL = '" + xFilial("JEO") + "' AND"
cQuery += " JEO.JEO_CODCON = JEP.JEP_CODCON AND"
cQuery += " JEO.JEO_CODCUR = JEP.JEP_CODCUR AND"
cQuery += " JEO.JEO_PERLET = JEP.JEP_PERLET AND"
cQuery += " JEO.JEO_CODHAB = JEP.JEP_CODHAB AND"
cQuery += " JEO.JEO_CODDIS = JEP.JEP_CODDIS AND"
cQuery += " JEO.JEO_TIPPRO = JEQ.JEQ_TIPPRO AND"

cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND"
cQuery += " JA2.JA2_NUMRA = JEP.JEP_NUMRA AND"

cQuery += " JEP.D_E_L_E_T_ = ' ' AND"
cQuery += " JEQ.D_E_L_E_T_ = ' ' AND"
cQuery += " JEH.D_E_L_E_T_ = ' ' AND"
cQuery += " JEL.D_E_L_E_T_ = ' ' AND"
cQuery += " JEO.D_E_L_E_T_ = ' ' AND"
cQuery += " JA2.D_E_L_E_T_ = ' ' "

cQuery += "	ORDER BY JEH.JEH_CODCON, JEL.JEL_CODDIS, JEO.JEO_TIPPRO, JEP.JEP_NUMINS"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )
TcSetField("TRB","DTPRO","D",8,0)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL215³ Autor ³ Regiane Rocha Barreira³ Data ³ 20/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL215(lEnd,wnrel,cString)

Local nTipo		:= 0
Local cCodCon	:= ""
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
cCodDis := TRB->CODDIS
cTipPro := TRB->TIPPRO

While !Eof()
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0021 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cCodCon <> TRB->CODCON .or. cCodDis <> TRB->CODDIS .or. cTipPro <> TRB->TIPPRO

		If cCodCon <> TRB->CODCON .or. cCodDis <> TRB->CODDIS .or. cTipPro <> TRB->TIPPRO		
			li := 80
		EndIf

		If li > 55
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
		EndIf

		@ li,000 PSAY STR0014 + AllTrim(TRB->CODCON) + " - " + AllTrim(TRB->DESCON) //"Concurso: "
		@ li,055 PSAY STR0015 + TRB->ANOLET //"Ano Letivo: "
		@ li,077 PSAY STR0016 + TRB->PERANO //"Periodo do Ano: "
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2

		@ li,000 PSAY STR0017 + AllTrim(TRB->CODDIS) + " - " + AllTrim(Posicione("JAE",1,xFilial("JAE")+TRB->CODDIS,"JAE_DESC"))	//"Disciplina: "
		li++
		
		@ li,000 PSAY STR0018 + TRB->TIPPRO + " - " + If(TRB->TIPPRO = '1', STR0010, If(TRB->TIPPRO = '2', STR0011, STR0012))	//"Tipo da Prova: " "Objetiva"###"Discursiva"###"Entrevista"
		@ li,040 PSAY STR0019 + DTOC(TRB->DTPRO)	//"Data: "
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2

		@ li,000 PSAY STR0020	//"No. Inscricao            R.A. do Aluno            Nome do Aluno"
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2
				
		cCodCon := TRB->CODCON
		cCodDis := TRB->CODDIS
		cTipPro := TRB->TIPPRO
	Endif

	@ li,000 PSAY TRB->NUMINS
	@ li,025 PSAY TRB->NUMRA
	@ li,050 PSAY TRB->NOME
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