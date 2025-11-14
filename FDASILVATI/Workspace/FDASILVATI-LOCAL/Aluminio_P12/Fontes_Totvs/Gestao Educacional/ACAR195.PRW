#INCLUDE "ACAR195.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR195  ³ Autor ³ Regiane Rocha Barreira ³ Data ³16/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório - Listagem de Notas				 	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR195()

Local cDesc1  := STR0002 //"Emite a Listagem de Notas"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "JEP"

Private cTitulo	  := STR0001 //"Listagem de Notas"
Private cTamanho  := "G"
Private wnrel	  := "ACAR195"
Private nomeprog  := "ACAR195"			
Private cPerg     := "ACR195"
Private aReturn   := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1( cPerg, "01", STR0005, "", "", "mv_ch1", "C",06,0,0,"G","Vazio() .Or. ExistCpo('JEH')"       , "JEH","","","mv_par01","","","","","","","","","","","","","","","","" ) //"Concurso De  ?"
PutSx1( cPerg, "02", STR0006, "", "", "mv_ch2", "C",06,0,0,"G","'Z' $ mv_par02 .Or. ExistCpo('JEH')", "JEH","","","mv_par02","","","","","","","","","","","","","","","","" ) //"Concurso Ate ?"
PutSx1( cPerg, "03", STR0007, "", "", "mv_ch3", "C",15,0,0,"G","Vazio() .Or. ExistCpo('JA2')"       , "JEP","","","mv_par03","","","","","","","","","","","","","","","","" ) //"R.A. De ?"
PutSx1( cPerg, "04", STR0008, "", "", "mv_ch4", "C",15,0,0,"G","'Z' $ mv_par04 .Or. ExistCpo('JA2')", "JEP","","","mv_par04","","","","","","","","","","","","","","","","" ) //"R.A. Ate ?"
PutSx1( cPerg, "05", STR0009, "", "", "mv_ch5", "C",15,0,0,"G","Vazio() .Or. ExistCpo('JAE')"       , "JEL","","","mv_par05","","","","","","","","","","","","","","","","" ) //"Disciplina De ?"
PutSx1( cPerg, "06", STR0010, "", "", "mv_ch6", "C",15,0,0,"G","'Z' $ mv_par06 .Or. ExistCpo('JAE')", "JEL","","","mv_par06","","","","","","","","","","","","","","","","" ) //"Disciplina Ate ?"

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
Processa({||ACATRB195() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL195(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB195³ Autor ³ Regiane Rocha Barreira³ Data ³ 16/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB195()

Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT"
cQuery += " JEH.JEH_CODCON CODCON, JEH.JEH_DESCON DESCON, JEH.JEH_ANOLET ANOLETJEH, JEH.JEH_PERANO PERANO, "
cQuery += " JEL.JEL_CODDIS CODDIS, "
cQuery += " JEP.JEP_NUMINS NUMINS, JEP.JEP_NUMRA NUMRA, JEP.JEP_MEDPRO MEDPRO, JEP.JEP_SITPRO SITPRO, "
cQuery += " JEP.JEP_CRAACA CRAACA, JEP.JEP_MEDDIS MEDDIS, " 
cQuery += " JA2.JA2_NOME NOME, "
cQuery += " JC7.JC7_PERLET PERLET, "
cQuery += " JAR.JAR_ANOLET ANOLETJAR, "

cQuery += " ( SELECT JEQ.JEQ_NOTPRO FROM " + RetSQLName("JEQ") + " JEQ "  
cQuery += " WHERE JEQ.JEQ_FILIAL = '" + xFilial("JEQ") + "' AND"
cQuery += " JEQ.JEQ_NUMINS = JEP.JEP_NUMINS AND"
cQuery += " JEQ.JEQ_TIPPRO  = '1' AND "
cQuery += " JEQ.JEQ_SITPR  <> '3' AND"
cQuery += " JEQ.D_E_L_E_T_ = ' ' ) NOTPROO, "

cQuery += " ( SELECT JEQ.JEQ_NOTPRO FROM " + RetSQLName("JEQ") + " JEQ "  
cQuery += " WHERE JEQ.JEQ_FILIAL = '" + xFilial("JEQ") + "' AND"
cQuery += " JEQ.JEQ_NUMINS = JEP.JEP_NUMINS AND"
cQuery += " JEQ.JEQ_TIPPRO  = '2' AND "
cQuery += " JEQ.JEQ_SITPR  <> '3' AND"
cQuery += " JEQ.D_E_L_E_T_ = ' ' ) NOTPROD, "

cQuery += " ( SELECT JEQ.JEQ_NOTPRO FROM " + RetSQLName("JEQ") + " JEQ "  
cQuery += " WHERE JEQ.JEQ_FILIAL = '" + xFilial("JEQ") + "' AND"
cQuery += " JEQ.JEQ_NUMINS = JEP.JEP_NUMINS AND"
cQuery += " JEQ.JEQ_TIPPRO  = '3' AND "
cQuery += " JEQ.JEQ_SITPR  <> '3' AND"
cQuery += " JEQ.D_E_L_E_T_ = ' ' ) NOTPROE "

cQuery += " FROM  "  + RetSQLName("JEP") + " JEP, "  + RetSqlName("JEH") + " JEH, " + RetSqlName("JEL") + " JEL, "
cQuery += + RetSQLName("JA2") + " JA2, " + RetSQLName("JC7") + " JC7, "  + RetSQLName("JAR") + " JAR "

cQuery += " WHERE JEP.JEP_FILIAL = '" + xFilial("JEP") + "' AND"
cQuery += " JEP.JEP_CODCON >= '" + mv_par01 + "' AND"
cQuery += " JEP.JEP_CODCON <= '" + mv_par02 + "' AND"

cQuery += " JEP.JEP_NUMRA >= '" + mv_par03 + "' AND"
cQuery += " JEP.JEP_NUMRA <= '" + mv_par04 + "' AND"

cQuery += " JEP.JEP_CODDIS >= '" + mv_par05 + "' AND"
cQuery += " JEP.JEP_CODDIS <= '" + mv_par06 + "' AND"

cQuery += " JEH.JEH_FILIAL = '" + xFilial("JEH") + "' AND"
cQuery += " JEH.JEH_CODCON = JEP.JEP_CODCON AND"

cQuery += " JEL.JEL_FILIAL = '" + xFilial("JEL") + "' AND"
cQuery += " JEL.JEL_CODCON = JEP.JEP_CODCON AND"
cQuery += " JEL.JEL_CODDIS = JEP.JEP_CODDIS AND"

cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND"
cQuery += " JA2.JA2_NUMRA = JEP.JEP_NUMRA AND"

cQuery += " JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND"
cQuery += " JC7.JC7_NUMRA  = JEP.JEP_NUMRA AND"
cQuery += " JC7.JC7_DISCIP = JEP.JEP_CODDIS AND"

cQuery += " JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND"
cQuery += " JAR.JAR_CODCUR = JC7.JC7_CODCUR AND"
cQuery += " JAR.JAR_PERLET = JC7.JC7_PERLET AND"


cQuery += " JEP.JEP_NUMINS IN ( SELECT JEQ.JEQ_NUMINS FROM " + RetSQLName("JEQ") + " JEQ "
cQuery += " 		            WHERE JEQ.JEQ_FILIAL = '" + xFilial("JEQ") + "' AND" 
cQuery += " 					      JEQ.JEQ_SITPR  <> '3' AND"
cQuery += " 						  JEQ.D_E_L_E_T_ = ' ' ) AND "

cQuery += " JEP.D_E_L_E_T_ = ' ' AND"
cQuery += " JEH.D_E_L_E_T_ = ' ' AND"
cQuery += " JEL.D_E_L_E_T_ = ' ' AND"
cQuery += " JA2.D_E_L_E_T_ = ' ' AND"
cQuery += " JC7.D_E_L_E_T_ = ' ' AND"
cQuery += " JAR.D_E_L_E_T_ = ' ' "

cQuery += "	ORDER BY JEH.JEH_CODCON, JEL.JEL_CODDIS, JEP.JEP_MEDPRO DESC"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )
TcSetField("TRB","NOTPRO","N",5,2)
TcSetField("TRB","MEDPRO","N",5,2)
TcSetField("TRB","CRAACA","N",5,2)
TcSetField("TRB","MEDDIS","N",5,2)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL195³ Autor ³ Regiane Rocha Barreira³ Data ³ 16/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL195(lEnd,wnrel,cString)

Local nTipo		:= 0
Local cCodCon	:= ""
Local cCodDis	:= ""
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

While !Eof()
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0020		//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cCodCon <> TRB->CODCON .or. cCodDis <> TRB->CODDIS

		If cCodCon <> TRB->CODCON .or. cCodDis <> TRB->CODDIS
			li := 80
		EndIf

		If li > 55
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
		EndIf

		@ li,000 PSAY STR0011 + AllTrim(TRB->CODCON) + " - " + AllTrim(TRB->DESCON) //"Concurso: "
		@ li,045 PSAY STR0012 + TRB->ANOLETJEH //"Ano Letivo: "
		@ li,065 PSAY STR0013 + TRB->PERANO //"Periodo do Ano: "
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2

		@ li,000 PSAY STR0014 + AllTrim(TRB->CODDIS) + " - " + AllTrim(Posicione("JAE",1,xFilial("JAE")+TRB->CODDIS,"JAE_DESC"))	//"Disciplina: "
		li++
		@ li,000 PSAY __PrtThinLine()

		li+=2
		@ li,107 PSAY STR0015	//"Nota          Nota           Nota        Media                                 Media"
		li++
		@ li,000 PSAY STR0016	//"No. Inscricao       R.A. do Aluno       Nome do Aluno                                                    Objetiva     Discursiva     Entrevista     Geral     Situacao      C.R.A.     Disciplina     Periodo Cursado"
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2
				
		cCodCon := TRB->CODCON
		cCodDis := TRB->CODDIS
	Endif

	@ li,000 PSAY TRB->NUMINS
	@ li,020 PSAY TRB->NUMRA
	@ li,040 PSAY TRB->NOME
	@ li,107 PSAY TRB->NOTPROO Picture "@E 99.99"	//Objetiva
	@ li,121 PSAY TRB->NOTPROD Picture "@E 99.99"	//Discursiva
	@ li,136 PSAY TRB->NOTPROE Picture "@E 99.99"	//Entrevista
	@ li,148 PSAY TRB->MEDPRO  Picture "@E 99.99"
	@ li,158 PSAY If(TRB->SITPRO = '1', STR0017, If(TRB->SITPRO = '2', STR0018, STR0019))	//Aprovado###Reprovado###Em Aberto
	If TRB->SITPRO = '1'	//Aprovado
		@ li,173 PSAY TRB->CRAACA Picture "@E 99.99"
		@ li,186 PSAY TRB->MEDDIS Picture "@E 99.99"
		@ li,202 PSAY TRB->PERLET + "/" + TRB->ANOLETJAR
	EndIf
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