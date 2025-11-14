#INCLUDE "ACAR125.ch" 
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR125  ³ Autor ³ Thiago dos Reis	     ³ Data ³10/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório - Valores dos Cursos     				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR125()

Local cDesc1  := STR0001 //"Emite a listagem de valores dos cursos"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "JF6"
Local aOrd	  := {} //{STR0003,STR0004}	//"Nome do Aluno"###"Matricula"
Local cPerg   := "ACR125"

Private cTitulo   := STR0002 //"Valores dos Cursos"
Private cTamanho  := "M"
Private wnrel	  := "ACAR125"
Private nomeprog  := "ACAR125"			
Private aReturn   := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 } 
Private nLastKey  := 0
                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as perguntas existem, senao as cria.			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg(cPerg)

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
Processa({||ACATRB125() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL125(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB125³ Autor ³ 	Thiago dos Reis     ³ Data ³ 10/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB125()
Local cQuery := ""

cQuery := 	"SELECT JAH_UNIDAD, JA3_DESLOC, JAR_ANOLET, JAH_GRUPO, X5_DESCRI, JAH_TURNO, "+; 
        	"(SELECT X5_DESCRI FROM "+RetSQLName("SX5")+" WHERE X5_FILIAL = '"+xFilial("SX5")+"' AND X5_TABELA = 'F5' AND X5_CHAVE = JAH_TURNO) DESCR2, "+;
       		"JAH_CURSO, JAF_DESC, JAR_PERLET, JAR_DPERLE, JAH_CODIGO, JAH_VERSAO, JAH_DESC, JAR_HABILI, JDK_DESC "+;
			"FROM "+RetSQLName("JAH")+", "+RetSQLName("JAR")+", "+RetSQLName("JA3")+", "+RetSQLName("SX5")+", "+RetSQLName("JAF")+", "+RetSQLName("JDK")+" "+;
			"WHERE JAH_FILIAL = '"+xFilial("JAH")+"' "+;
			"      AND JAR_FILIAL = '"+xFilial("JAR")+"' "+;
			"      AND JA3_FILIAL = '"+xFilial("JA3")+"' "+;
			"      AND X5_FILIAL  = '"+xFilial("SX5")+"' "+;
			"      AND JAF_FILIAL = '"+xFilial("JAF")+"' "+;
			"      AND JDK_FILIAL = '"+xFilial("JDK")+"' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RELACIONAMENTO													  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
cQuery += 	"      AND JAH_CODIGO = JAR_CODCUR "+;
			"      AND JAH_UNIDAD = JA3_CODLOC "+;
			"      AND X5_TABELA = 'FC' AND X5_CHAVE = JAH_GRUPO "+;
			"      AND JAH_CURSO = JAF_COD "+;
			"      AND JAR_HABILI = JDK_CODIGO "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
cQuery += 	"      AND JAH_CURSO >=  '" + mv_par01 + "' AND JAH_CURSO  <= '" + mv_par02 + "' "+;
			"      AND JAR_PERLET >= '" + mv_par03 + "' AND JAR_PERLET <= '" + mv_par04 + "' "+;
			"      AND JAR_HABILI >= '" + mv_par05 + "' AND JAR_HABILI <= '" + mv_par06 + "' "+;
			"      AND JAR_ANOLET >= '" + mv_par07 + "' AND JAR_ANOLET <= '" + mv_par08 + "' "+;
			"      AND JAH_UNIDAD >= '" + mv_par09 + "' AND JAH_UNIDAD <= '" + mv_par10 + "' "+;
			"      AND JAH_TURNO  >= '" + mv_par11 + "' AND JAH_TURNO  <= '" + mv_par12 + "' "+;
			"      AND JAH_GRUPO   = '" + mv_par13 + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ DELET      														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
cQuery += 	"      AND "+RetSQLName("JAH")+".D_E_L_E_T_ = ' ' "+;
			"      AND "+RetSQLName("JAR")+".D_E_L_E_T_ = ' ' "+;
			"      AND "+RetSQLName("JA3")+".D_E_L_E_T_ = ' ' "+;
			"      AND "+RetSQLName("SX5")+".D_E_L_E_T_ = ' ' "+;
			"      AND "+RetSQLName("JAF")+".D_E_L_E_T_ = ' ' "+;
			"      AND "+RetSQLName("JDK")+".D_E_L_E_T_ = ' ' "
    
cQuery += 	"ORDER BY JAH_UNIDAD, JAR_ANOLET, JAH_GRUPO, JAH_TURNO, JAH_CURSO, JAR_PERLET"
                                                         
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "CABEC", .T., .T. )

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL125³ Autor ³ Thiago dos Reis       ³ Data ³ 10/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL125(lEnd,wnrel,cString)
//Local nTipo	 := 0
Local cQuery := ""
Local nLin	 := 80
Local cbTxt	 := Space(10)
Local cbCont := 00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contador de pagina											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("CABEC")
dbGoTop()
SetRegua(RecCount())

While CABEC->(!Eof())
	IncRegua()
	
	If lEnd
		nLin++
		@ PROW()+1,001 PSAY STR0003 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	
    If nLin > 78
		Cabec(cTitulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
        nLin := 6
		
		@ nLin,000 PSAY STR0004  + CABEC->JAH_UNIDAD + " - " + substr(CABEC->JA3_DESLOC,1,53)//30 //"Unidade:       "
		@ nLin,079 PSAY STR0005 + CABEC->JAR_ANOLET //" Ano:            "
		nLin++
		@ nLin,000 PSAY STR0006 + CABEC->JAH_GRUPO + " - " + substr(CABEC->X5_DESCRI,1,53)//55 //"Grupo Cursos:     "
		@ nLin,079 PSAY STR0007 + CABEC->JAH_TURNO + " - " + substr(CABEC->DESCR2,1,29) //" Turno:          "
		nLin++
		@ nLin,000 PSAY STR0008 + CABEC->JAH_CURSO + " - " + substr(CABEC->JAF_DESC,1,53)//60 //"Curso Padrao:  "
		@ nLin,079 PSAY STR0009 + CABEC->JAR_PERLET + " - " + substr(CABEC->JAR_DPERLE,1,30) //30 //" Periodo Letivo: "
		nLin++
		@ nLin,000 PSAY STR0010 + CABEC->JAH_CODIGO + " - " + CABEC->JAH_DESC //50 //"Curso Vigente: "
		nLin++
		@ nLin,000 PSAY STR0011 + CABEC->JAR_HABILI + " - " + CABEC->JDK_DESC //60 //"Habilitacao  : "
		nLin+=2
		@ nLin,000 PSAY __PrtThinLine()
		nLin++
		@ nLin,000 PSAY	STR0012 //"    Calendendario Financeiro    |                  Descricao Financeira                  |      (R$) Valor   "
		nLin++		
		@ nLin,000 PSAY __PrtThinLine()		
	Endif

	cQuery := 	" SELECT JF6_COD, JF6_DESC, SUM(JF7_VALOR) AS VALOR "+;
				" FROM "+RetSQLName("JF6")+" INNER JOIN "+RetSQLName("JF7")+;
				" ON JF6_CURSO = JF7_CURSO AND JF6_VERSAO = JF7_VERSAO AND JF6_COD = JF7_COD "+;
				" WHERE JF6_FILIAL = '"+xFilial("JF6")+"'"+;
				" AND JF7_FILIAL  = '"+xFilial("JF7")+"'"+;
				" AND JF6_CURSO   = '"+CABEC->JAH_CURSO + "'"+;
				" AND JF6_VERSAO  = '"+CABEC->JAH_VERSAO + "'"+;								
				" AND "+RetSQLName("JF6")+".D_E_L_E_T_ = ' '"+;
				" AND "+RetSQLName("JF7")+".D_E_L_E_T_ = ' '"+;				
				" GROUP BY JF6_COD, JF6_DESC"         
				
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "DETAL", .T., .T. )

	dbSelectArea("DETAL")
	DETAL->(dbGoTop())

	WHILE DETAL->(!EOF())
		nLin++
			@ nLin,005 PSAY  "      "+DETAL->JF6_COD
			@ nLin,032 PSAY  "|"
			@ nLin,036 PSAY  substr(DETAL->JF6_DESC,1,45)
			@ nLin,089 PSAY  "|"
			@ nLin,092 PSAY  TRANSFORM(DETAL->VALOR, "@E 999,999,999.99")
		DETAL->(dbSkip())
	ENDDO     
	dbCloseArea()
		
	nLin:=80

	CABEC->(dbSkip())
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
dbSelectarea("CABEC")
dbCloseArea()

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ValidPerg ³ Autor ³ Thiago dos Reis       ³ Data ³ 10/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se os parametro foram criados,				      ³±±
±±³          ³ caso nao tenha sido a rotina cria.  				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg(cPerg)
Local j := 0, i := 0
Local aArea := GetArea()

aRegs:={}
aAdd(aRegs,{cPerg, "01", STR0013	, "", "", "mv_ch1", "C",6,0,0,"G","Vazio() .Or. ExistCpo('JAF')"                        ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","JAF",""})  //"Curso Padrao De ?"
aAdd(aRegs,{cPerg, "02", STR0014	, "", "", "mv_ch2", "C",6,0,0,"G","'Z' $ mv_par02 .Or. ExistCpo('JAF')"                 ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","JAF",""}) //"Curso Padrao Ate ?"
aAdd(aRegs,{cPerg, "03", STR0015	, "", "", "mv_ch3", "C",2,0,0,"G",""                                                    ,"mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Periodo Letivo De ?"
aAdd(aRegs,{cPerg, "04", STR0016	, "", "", "mv_ch4", "C",2,0,0,"G",""                                                    ,"mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Periodo Letivo Ate ?"
aAdd(aRegs,{cPerg, "05", STR0017		, "", "", "mv_ch5", "C",6,0,0,"G","Vazio() .Or. ExistCpo('JDK')"                        ,"mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","JDK",""}) //"Habilitacao De ?"
aAdd(aRegs,{cPerg, "06", STR0018	, "", "", "mv_ch6", "C",6,0,0,"G","'Z' $ mv_par06 .Or. ExistCpo('JDK')"                 ,"mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","JDK",""}) //"Habilitacao Ate ?"
aAdd(aRegs,{cPerg, "07", STR0019			, "", "", "mv_ch7", "C",4,0,0,"G",""                 									 ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Ano De ? "
aAdd(aRegs,{cPerg, "08", STR0020			, "", "", "mv_ch8", "C",4,0,0,"G",""                 									 ,"mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Ano Ate ? "
aAdd(aRegs,{cPerg, "09", STR0021			, "", "", "mv_ch9", "C",6,0,0,"G","Vazio() .Or. ExistCpo('JA3')"                        ,"mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","JA3",""}) //"Unidade De ?"
aAdd(aRegs,{cPerg, "10", STR0022		, "", "", "mv_chA", "C",6,0,0,"G","'Z' $ mv_par10 .Or. ExistCpo('JA3')"                 ,"mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","JA3",""}) //"Unidade Ate ?"
aAdd(aRegs,{cPerg, "11", STR0023			, "", "", "mv_chB", "C",3,0,0,"G","Vazio() .Or. ExistCpo('SX5', 'F5' + mv_par11)"       ,"mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","F5" ,""}) //"Turno De ?"
aAdd(aRegs,{cPerg, "12", STR0024			, "", "", "mv_chC", "C",3,0,0,"G","'Z' $ mv_par12 .Or. ExistCpo('SX5', 'F5' + mv_par12)","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","F5" ,""}) //"Turno Ate ?"
aAdd(aRegs,{cPerg, "13", STR0025	, "", "", "mv_chD", "C",3,0,0,"G","ExistCpo('SX5', 'FC' + mv_par13)"					 ,"mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","FC" ,""}) //"Grupo de Cursos ?"

dbSelectArea("SX1")
dbSetOrder(1)
For i:=1 to Len(aRegs)
	If !SX1->(dbSeek(cPerg+aRegs[i,2]))
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		SX1->(MsUnlock())
	Endif
Next  

RestArea(aArea)

Return