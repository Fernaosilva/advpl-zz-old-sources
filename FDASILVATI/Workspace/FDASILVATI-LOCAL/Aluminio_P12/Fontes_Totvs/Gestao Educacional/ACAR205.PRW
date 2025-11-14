#INCLUDE "ACAR205.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR205  ³ Autor ³ Regiane Rocha Barreira ³ Data ³18/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório - Listagem de Alunos Classificados	 	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR205()

Local cDesc1  := STR0002 //"Emite a Listagem de Alunos Classificados"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "JEP"

Private cTitulo	  := STR0001 //"Listagem de Alunos Classificados"
Private cTamanho  := "G"
Private wnrel	  := "ACAR205"
Private nomeprog  := "ACAR205"			
Private cPerg     := "ACR205"
Private aReturn   := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1( cPerg, "01", STR0005, "", "", "mv_ch1", "C",06,0,0,"G","ExistCpo('JEH')"				       	, "JEH","","","mv_par01","","","","","","","","","","","","","","","","" ) //"Concurso ?"
PutSx1( cPerg, "02", STR0006, "", "", "mv_ch2", "C",15,0,0,"G","Vazio() .Or. ExistCpo('JAE')"       	, "JEL","","","mv_par02","","","","","","","","","","","","","","","","" ) //"Disciplina De ?"
PutSx1( cPerg, "03", STR0007, "", "", "mv_ch3", "C",15,0,0,"G","'Z' $ mv_par03 .Or. ExistCpo('JAE')"	, "JEL","","","mv_par03","","","","","","","","","","","","","","","","" ) //"Disciplina Ate ?"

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
Processa({||ACATRB205() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL205(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB205³ Autor ³ Regiane Rocha Barreira³ Data ³ 18/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB205()

Local cQuery  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                       
cQuery := "SELECT DISTINCT"
cQuery += " JEH.JEH_CODCON CODCON, JEH.JEH_DESCON DESCON, JEH.JEH_ANOLET ANOLET, JEH.JEH_PERANO PERANO, "
cQuery += " JEL.JEL_CODDIS CODDIS, "
cQuery += " JER.JER_NUMCHA NUMCHA, JER.JER_NUMCLA NUMCLA, "
cQuery += " JEJ.JEJ_DTCHA DTCHA, "
cQuery += " JEP.JEP_NUMINS NUMINS, JEP.JEP_NUMRA NUMRA, JEP.JEP_MEDPRO MEDPRO, JEP.JEP_CRAACA CRAACA, "
cQuery += " JEP.JEP_MEDDIS MEDDIS, JEP.JEP_NUMMON NUMMON, " 
cQuery += " JA2.JA2_NOME NOME, "
cQuery += " JBE.JBE_ATIVO ATIVO, "
            
cQuery += " ( CASE WHEN EXISTS (SELECT JC5_BOLSA FROM " + RetSQLName("JC5") + " JC5 "
cQuery += "                     WHERE JC5.JC5_FILIAL = '" + xFilial("JC5") + "' AND "
cQuery += " 					JC5.JC5_NUMRA = JEP.JEP_NUMRA AND"
cQuery += " 					JC5.JC5_DTVAL1 <= '" + DTOS(dDataBase) + "' AND "
cQuery += " 					JC5.JC5_DTVAL2 >= '" + DTOS(dDataBase) + "' AND "
cQuery += "                     JC5.D_E_L_E_T_ = ' ') THEN '1' ELSE '2' END) BOLSA "

cQuery += " FROM  "  + RetSQLName("JEP") + " JEP, "  + RetSQLName("JER") + " JER, " + RetSqlName("JEH") + " JEH, "
cQuery += + RetSqlName("JEL") + " JEL, " + RetSqlName("JEJ") + " JEJ, " + RetSQLName("JA2") + " JA2, " + RetSqlName("JBE") + " JBE "

cQuery += " WHERE JEP.JEP_FILIAL = '" + xFilial("JEP") + "' AND"
cQuery += " JEP.JEP_CODCON = '" + mv_par01 + "' AND"

cQuery += " JEP.JEP_CODDIS >= '" + mv_par02 + "' AND"
cQuery += " JEP.JEP_CODDIS <= '" + mv_par03 + "' AND"

cQuery += " JER.JER_FILIAL = '" + xFilial("JER") + "' AND"
cQuery += " JER.JER_NUMINS = JEP.JEP_NUMINS AND"

cQuery += " JEH.JEH_FILIAL = '" + xFilial("JEH") + "' AND"
cQuery += " JEH.JEH_CODCON = JEP.JEP_CODCON AND"

cQuery += " JEL.JEL_FILIAL = '" + xFilial("JEL") + "' AND"
cQuery += " JEL.JEL_CODCON = JEP.JEP_CODCON AND"
cQuery += " JEL.JEL_CODDIS = JEP.JEP_CODDIS AND"

cQuery += " JEJ.JEJ_FILIAL = '" + xFilial("JEJ") + "' AND"
cQuery += " JEJ.JEJ_CODCON = JEP.JEP_CODCON AND"

cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND"
cQuery += " JA2.JA2_NUMRA = JEP.JEP_NUMRA AND"

cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
cQuery += " JBE.JBE_NUMRA = JEP.JEP_NUMRA AND"

cQuery += " JEP.D_E_L_E_T_ = ' ' AND"
cQuery += " JER.D_E_L_E_T_ = ' ' AND"
cQuery += " JEH.D_E_L_E_T_ = ' ' AND"
cQuery += " JEL.D_E_L_E_T_ = ' ' AND"
cQuery += " JEJ.D_E_L_E_T_ = ' ' AND"
cQuery += " JA2.D_E_L_E_T_ = ' ' AND"
cQuery += " JBE.D_E_L_E_T_ = ' ' "

cQuery += " ORDER BY JEH.JEH_CODCON, JEL.JEL_CODDIS, JER.JER_NUMCHA, JER.JER_NUMCLA"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )
TcSetField("TRB","DTCHA" ,"D",8,0)
TcSetField("TRB","MEDPRO","N",5,2)
TcSetField("TRB","CRAACA","N",5,2)
TcSetField("TRB","MEDDIS","N",5,2)
TcSetField("TRB","NUMMON","N",5,2)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL205³ Autor ³ Regiane Rocha Barreira³ Data ³ 18/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL205(lEnd,wnrel,cString)

Local nTipo		:= 0
Local cCodCon	:= ""
Local cCodDis	:= ""
Local cNumCha	:= ""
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
cNumCha := TRB->NUMCHA

While !Eof()
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0020		//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cCodCon <> TRB->CODCON .or. cCodDis <> TRB->CODDIS .or. cNumCha <> TRB->NUMCHA

		If cCodCon <> TRB->CODCON .or. cCodDis <> TRB->CODDIS .or. cNumCha <> TRB->NUMCHA
			li := 80
		EndIf

		If li > 55
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
		EndIf

		@ li,000 PSAY STR0008 + AllTrim(TRB->CODCON) + " - " + AllTrim(TRB->DESCON) //"Concurso: "
		@ li,045 PSAY STR0009 + TRB->ANOLET //"Ano Letivo: "
		@ li,065 PSAY STR0010 + TRB->PERANO //"Periodo do Ano: "
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2

		@ li,000 PSAY STR0011 + AllTrim(TRB->CODDIS) + " - " + AllTrim(Posicione("JAE",1,xFilial("JAE")+TRB->CODDIS,"JAE_DESC"))	//"Disciplina: "
		li++
		@ li,000 PSAY STR0012 + TRB->NUMCHA			//"Chamada: "
		@ li,030 PSAY STR0013 + DTOC(TRB->DTCHA)	//"Data: "
		li++
		@ li,000 PSAY __PrtThinLine()

		li+=2
		@ li,125 PSAY STR0014	//"Media                Media                                           No."
		li++
		@ li,000 PSAY STR0015	//"Classificacao       No. Inscrição       R.A. do Aluno       Nome do Aluno                                                    Geral     C.R.A.     Disciplina     Situacao Academica     Bolsa     Monitorias"
		li++
		@ li,000 PSAY __PrtThinLine()
		li+=2
				
		cCodCon := TRB->CODCON
		cCodDis := TRB->CODDIS
		cNumCha := TRB->NUMCHA
	Endif

	@ li,005 PSAY TRB->NUMCLA
	@ li,020 PSAY TRB->NUMINS
	@ li,040 PSAY TRB->NUMRA
	@ li,060 PSAY TRB->NOME
	@ li,125 PSAY TRB->MEDPRO Picture "@E 99.99"
	@ li,136 PSAY TRB->CRAACA Picture "@E 99.99"
	@ li,151 PSAY TRB->MEDDIS Picture "@E 99.99"
	@ li,161 PSAY If(TRB->ATIVO = '1', STR0016, STR0017)	//"Matriculado"###"Nao Matriculado"
	@ li,185 PSAY If(TRB->BOLSA = '1', STR0018, STR0019)	//"Sim"###"Nao"
	@ li,199 PSAY TRB->NUMMON Picture "@E 99.99"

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