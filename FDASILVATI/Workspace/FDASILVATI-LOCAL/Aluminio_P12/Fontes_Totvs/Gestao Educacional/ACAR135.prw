#INCLUDE "ACAR135.ch" 
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ACAR135  ³ Autor ³ Cristiane Moreto      ³ Data ³ 26/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Alunos Matriculados por Origem                ³±±
±±³          ³                                                            ³±±
±±³          ³ Emitir a relacao de alunos matriculados nos Cursos / Even- ³±±
±±³          ³ tos de Extensao por Origem de ingresso a Instituicao.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR135                                                    ³±±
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
Function ACAR135()
Private cPerg     := "ACR135"

// Parametros utilizados na rotina
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01         Curso Padrao De                  ³
//³ mv_par02         Curso Padrao Ate                 ³
//³ mv_par03         Periodo Letivo De                ³
//³ mv_par04         Periodo Letivo Ate               ³
//³ mv_par05         Turma De                         ³
//³ mv_par06         Turma Ate                        ³
//³ mv_par07         Ano Letivo De                    ³
//³ mv_par08         Ano Letivo Ate                   ³
//³ mv_par09         Periodo do Ano De                ³
//³ mv_par10         Periodo do Ano Ate               ³
//³ mv_par11         Unidade De                       ³
//³ mv_par12         Unidade Ate                      ³
//³ mv_par13         Turno De                         ³
//³ mv_par14         Turno Ate                        ³
//³ mv_par15         Area De                          ³
//³ mv_par16         Area Ate                         ³
//³ mv_par17         Situacao do Aluno De             ³
//³ mv_par18         Situacao do Aluno Ate            ³
//³ mv_par19         Regime De                        ³
//³ mv_par20         Regime Ate                       ³
//³ mv_par21         Tipo de Relatorio                ³
//³ mv_par22         Status Alunos                    ³
//³ mv_par23         Origem do Aluno                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1(cPerg)
If Pergunte(cPerg,.T.)
	PROCESSA({|| AC135TRB()},STR0001)   //"Selecionando..."
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC135TRB ³ Autor ³ Cristiane Moreto      ³ Data ³ 26/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC135TRB()

Local cString := "JA2"
Local cDesc1  := STR0002 //"Emite a relação de alunos matriculados por origem."
Local cDesc2  := ""
Local cDesc3  := ""
Local aOrd	  := {} 
Local cOrder := ""
Local cQuery := ""

Private cTitulo 	:= STR0003 //"Alunos matriculados por Origem"
Private cTamanho  := "G"
Private wnrel	    := "ACAR135"
Private nomeprog  := "ACAR135"			 
Private aReturn   := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 } 
Private nLastKey  := 0
Private limite := 132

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

/*
SELECT  JBE.JBE_NUMRA NUMRA, 
        JA2.JA2_NOME NOME, 
        JBE.JBE_SITUAC SITUAC, 
        JA2.JA2_EMAIL EMAIL, 
        JA2.JA2_FRESID FONERES,
        JBE.JBE_CODCUR CURVIG, 
        JAH.JAH_DESC DESCURVIG,
        JAH.JAH_UNIDAD CODLOC,
        JA3.JA3_DESLOC DESLOC,
        JBE.JBE_TURMA TURMA,
        JBO.JBO_CODPRE PREDIO,
        JBO.JBO_ANDAR ANDAR,
        JAH.JAH_TURNO TURNO,
        JAR.JAR_DPERLE SERIE,
        JAR.JAR_DATA1 INICIO,
        JAR.JAR_DATA2 TERMINO,
        JAR.JAR_PERIOD PERIODO,
        JAR.JAR_ANOLET ANO
FROM    JBE990 JBE, 
        JA2990 JA2,
        JAH990 JAH,
        JA3990 JA3,
        JBO990 JBO,
        JAR990 JAR
WHERE   JBE.JBE_FILIAL = '  '
AND     JA2.JA2_FILIAL = '  '
AND     JAH.JAH_FILIAL = '  '
AND     JA3.JA3_FILIAL = '  '
AND     JBO.JBO_FILIAL = '  '
AND     JAR.JAR_FILIAL = '  '
AND     JA2.D_E_L_E_T_ = ' ' 
AND     JBE.D_E_L_E_T_ = ' ' 
AND     JAH.D_E_L_E_T_ = ' ' 
AND     JA3.D_E_L_E_T_ = ' ' 
AND     JBO.D_E_L_E_T_ = ' ' 
AND     JAR.D_E_L_E_T_ = ' ' 
AND     JA2.JA2_NUMRA = JBE.JBE_NUMRA
AND     JBE.JBE_CODCUR = JAH.JAH_CODIGO
AND     JA3.JA3_CODLOC = JAH.JAH_UNIDAD
AND     JBE.JBE_CODCUR = JBO.JBO_CODCUR
AND     JBE.JBE_PERLET = JBO.JBO_PERLET
AND     JBE.JBE_TURMA = JBO.JBO_TURMA
AND     JAR.JAR_CODCUR = JBE.JBE_CODCUR
AND     JAR.JAR_PERLET = JBE.JBE_PERLET
*/
// C A M P O S 
cQuery := "SELECT JAH.JAH_UNIDAD CODLOC,"            
cQuery += " JA3.JA3_DESLOC DESLOC,"
cQuery += " JBE.JBE_TURMA TURMA,"
cQuery += " JBE.JBE_CODCUR CURVIG,"
cQuery += " JAH.JAH_DESC DESCURVIG,"
cQuery += " JBO.JBO_CODPRE PREDIO,"
cQuery += " JAH.JAH_TURNO TURNO,"
cQuery += " JBO.JBO_ANDAR ANDAR,"
cQuery += " JBO.JBO_CODSAL SALA,"
cQuery += " JAR.JAR_PERLET PERLET,"
cQuery += " JAR.JAR_DPERLE SERIE,"
cQuery += " JAR.JAR_DATA1 INICIO,"
cQuery += " JAR.JAR_PERIOD PERIODO,"
cQuery += " JAR.JAR_ANOLET ANO,"
cQuery += " JAR.JAR_DATA2 TERMINO,"
cQuery += " JA2.JA2_ORIALU ORIALU,"
cQuery += " JBE.JBE_NUMRA NUMRA,"
cQuery += " JA2.JA2_NOME NOME,"
cQuery += " JBE.JBE_SITUAC SITUAC,"
cQuery += " JBE.JBE_ATIVO ATIVO,"
cQuery += " JA2.JA2_EMAIL EMAIL,"
cQuery += " JA2.JA2_FRESID FONERES,"
cQuery += " JAF.JAF_AREA AREA"
// T A B E L A S 
cQuery += " FROM " + RetSqlName("JBE") + " JBE, "
cQuery +=            RetSqlName("JA2") + " JA2, "
cQuery +=            RetSqlName("JAH") + " JAH, "
cQuery +=            RetSqlName("JA3") + " JA3, "
cQuery +=            RetSqlName("JBO") + " JBO, "
cQuery +=            RetSqlName("JAR") + " JAR, "
cQuery +=            RetSqlName("JAF") + " JAF "
// F I L I A L
cQuery += " WHERE 	JBE.JBE_FILIAL = '" + xFilial("JBE") + "'"
cQuery += " AND 	JA2.JA2_FILIAL = '" + xFilial("JA2") + "'"
cQuery += " AND   	JAH.JAH_FILIAL = '" + xFilial("JAH") + "'"
cQuery += " AND   	JA3.JA3_FILIAL = '" + xFilial("JA3") + "'"
cQuery += " AND   	JBO.JBO_FILIAL = '" + xFilial("JBO") + "'"
cQuery += " AND   	JAR.JAR_FILIAL = '" + xFilial("JAR") + "'"
cQuery += " AND   	JAF.JAF_FILIAL = '" + xFilial("JAF") + "'"
// D E L E T A D O S
cQuery += " AND		JA2.D_E_L_E_T_ = ' '"
cQuery += " AND		JBE.D_E_L_E_T_ = ' '"
cQuery += " AND		JAH.D_E_L_E_T_ = ' '"
cQuery += " AND		JA3.D_E_L_E_T_ = ' '"
cQuery += " AND		JBO.D_E_L_E_T_ = ' '"
cQuery += " AND		JAR.D_E_L_E_T_ = ' '"
cQuery += " AND		JAF.D_E_L_E_T_ = ' '"
// A M A R R A C O E S 
cQuery += " AND 	JA2.JA2_NUMRA = JBE.JBE_NUMRA"
cQuery += " AND 	JBE.JBE_CODCUR = JAH.JAH_CODIGO"
cQuery += " AND		JA3.JA3_CODLOC = JAH.JAH_UNIDAD"
cQuery += " AND 	JBE.JBE_CODCUR = JBO.JBO_CODCUR"
cQuery += " AND		JBE.JBE_PERLET = JBO.JBO_PERLET"
cQuery += " AND		JBE.JBE_TURMA = JBO.JBO_TURMA"
cQuery += " AND		JAR.JAR_CODCUR = JBE.JBE_CODCUR"
cQuery += " AND		JAR.JAR_PERLET = JBE.JBE_PERLET"
cQuery += " AND		JAF.JAF_COD = JAH.JAH_CURSO"
// F I L T R A   S O M E N T E   C U R S O S   D E   E X T E N S A O
cQuery += " AND 	JAH.JAH_GRUPO = '010'"
// P A R A M E T R O S
cQuery += " AND 	JAH.JAH_CURSO BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
cQuery += " AND 	JBE.JBE_PERLET BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
cQuery += " AND 	JBE.JBE_TURMA BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
cQuery += " AND 	JBE.JBE_ANOLET BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "'"
cQuery += " AND 	JBE.JBE_PERIOD BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "'"
cQuery += " AND 	JAH.JAH_UNIDAD BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "'"
cQuery += " AND 	JAH.JAH_TURNO BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "'"
cQuery += " AND 	JAF.JAF_AREA BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "'"
cQuery += " AND 	(JBE.JBE_SITUAC = '1'"
cQuery += " OR 		(JBE.JBE_SITUAC = '2' AND JBE_ATIVO BETWEEN '" + mv_par17 +"' AND '" + mv_par18 +"'))"
cQuery += " AND 	JAF.JAF_REGIME BETWEEN '" + mv_par19 + "' AND '" + mv_par20 + "'"
// STATUS DO ALUNO
If mv_par22 = 1 .Or. mv_par22 = 2
	cQuery += " AND 	JA2.JA2_STATUS = '" + alltrim(str(mv_par22)) + "' "
Endif
cQuery += " AND 	JA2.JA2_ORIALU = '" + AllTrim(Str(mv_par23)) + "'"
cQuery += " ORDER BY "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL135(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³PROCREL135³ Autor ³ Cristiane Moreto      ³ Data ³ 26/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL135(lEnd,wnrel,cString)

Local nTipo		 := 0
Local nCont		 := 0	
Local cabec1	 := ""
Local cabec2	 := ""
Local cCursoOri  := ""
Local cDescOri	 := ""
Local cChave     := ""
Local nTotAlu    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								                 ³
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

cChave := TRB->ORIALU + TRB->CODLOC + TRB->TURMA + TRB->CURVIG
While !Eof() 
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 
		Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		li := 06
	EndIf			

	cCursoOri := A135CurOri(TRB->NUMRA)
	cDescOri  := Posicione("JAH",1,xFilial("JAH")+cCursoOri,"JAH_DESC")	 

	
	@ li,000 PSAY "Unidade         "  + TRB->CODLOC + " - " + TRB->DESLOC
	@ li,070 PSAY "Turma           " + TRB->TURMA
	li++
	@ li,000 PSAY "Curso           " + TRB->CURVIG + " - " + TRB->DESCURVIG
	@ li,070 PSAY "Predio          " + TRB->PREDIO  
	li++
	@ li,000 PSAY "Turno           " + TRB->TURNO + " - " + Tabela("F5",TRB->TURNO,.F.)
	@ li,070 PSAY "Andar/Sala      " + TRB->ANDAR + " / " + TRB->SALA
	li++
	@ li,000 PSAY "Serie           " + TRB->SERIE  
	@ li,070 PSAY "Inicio          " + 	RIGHT(TRB->INICIO,2)+ "/" +SUBSTR(TRB->INICIO,5,2)+ "/" + LEFT(TRB->INICIO,4)
	li++
	@ li,000 PSAY "Periodo/Ano     " + TRB->PERIODO + " / " + TRB->ANO
	@ li,070 PSAY "Termino         " + RIGHT(TRB->TERMINO,2)+ "/" +SUBSTR(TRB->TERMINO,5,2)+ "/" + LEFT(TRB->TERMINO,4)
	li++                  
	@ li,000 PSAY "Origem do Aluno " +  AcaX3Combo("JA2_ORIALU",TRB->ORIALU)
	li++                  
	@ li,000 PSAY __PrtThinLine()
	li++
//	@ li,000 PSAY "0         10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160       170       180       190       200       210"
//	li++
//	@ li,000 PSAY "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789"
	@ li,000 PSAY "No.      RA                Nome                                                               Situacao           E-mail                                         Telefone            Curso Origem"
	li+=2
	nCont+=1

	While !Eof() .And. TRB->ORIALU + TRB->CODLOC + TRB->TURMA + TRB->CURVIG == cChave
		If mv_par21 = 2 // Analitico
		    @ li,009 PSAY TRB->NUMRA
		    @ li,027 PSAY TRB->NOME
		    @ li,094 PSAY AcaX3Combo("JBE_SITUAC",TRB->SITUAC)
		    @ li,113 PSAY TRB->EMAIL
		    @ li,160 PSAY TRB->FONERES
		    @ li,180 PSAY cCursoOri + " - " + Left(cDescOri,35)
		    li++    
		Endif
	    nTotAlu ++
		DbSelectArea("TRB")
	    DbSkip()
    End
	cChave := TRB->ORIALU + TRB->CODLOC + TRB->TURMA + TRB->CURVIG
	li ++ 
	@ li+2,010 PSAY "Total de Alunos : " + Alltrim(Str(nTotAlu))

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
//³ Apaga arquivos tempor rios							                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("TRB")
dbCloseArea()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Cristiane Moreto       ³ Data ³26.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()

PutSx1( cPerg, "01", "Curso Padrao de ?"       ,"","","MV_CH1","C",6,0,0,"G","Vazio() .Or. ExistCpo('JAF')"                      ,"JAF","","","mv_par01") 
PutSx1( cPerg, "02", "Curso Padrao ate ?"      ,"","","MV_CH2","C",6,0,0,"G","'Z' $ mv_par02 .Or. ExistCpo('JAF')"               ,"JAF","","","mv_par02") 
PutSx1( cPerg, "03", "Periodo Letivo de ?"     ,"","","MV_CH3","C",2,0,0,"G",""                                                  ,""   ,"","","mv_par03") 
PutSx1( cPerg, "04", "Periodo Letivo ate ?"    ,"","","MV_CH4","C",2,0,0,"G","naovazio"                                          ,""   ,"","","mv_par04") 
PutSx1( cPerg, "05", "Turma de ?"              ,"","","MV_CH5","C",TamSX3("JBO_TURMA")[1],0,0,"G",""                                                  ,""   ,"","","mv_par05") 
PutSx1( cPerg, "06", "Turma ate ?"             ,"","","MV_CH6","C",TamSX3("JBO_TURMA")[1],0,0,"G","naovazio"                                          ,""   ,"","","mv_par06") 
PutSx1( cPerg, "07", "Ano Letivo de ? "        ,"","","MV_CH7","C",4,0,0,"G",""                                                  ,""   ,"","","mv_par07") 
PutSx1( cPerg, "08", "Ano Letivo ate ? "       ,"","","MV_CH8","C",4,0,0,"G","naovazio"                                          ,""   ,"","","mv_par08") 
PutSx1( cPerg, "09", "Periodo do Ano de ?"     ,"","","MV_CH9","C",2,0,0,"G",""                                                  ,""   ,"","","mv_par09") 
PutSx1( cPerg, "10", "Periodo do Ano ate ?"    ,"","","MV_CHA","C",2,0,0,"G","naovazio"                                          ,""   ,"","","mv_par10") 
PutSx1( cPerg, "11", "Unidade de ?"            ,"","","MV_CHB","C",6,0,0,"G","Vazio() .Or. ExistCpo('JA3')"                      ,"JA3","","","mv_par11") 
PutSx1( cPerg, "12", "Unidade ate ?"           ,"","","MV_CHC","C",6,0,0,"G","'Z' $ mv_par12 .Or. ExistCpo('JA3')"               ,"JA3","","","mv_par12") 
PutSx1( cPerg, "13", "Turno de ?"              ,"","","MV_CHD","C",3,0,0,"G","Vazio() .Or. ExistCpo('SX5','F5'+mv_par13)"        ,"F5" ,"","","mv_par13") 
PutSx1( cPerg, "14", "Turno ate ?"             ,"","","MV_CHE","C",3,0,0,"G","'Z' $ mv_par14 .Or. ExistCpo('SX5','F5'+mv_par14)" ,"F5" ,"","","mv_par14") 
PutSx1( cPerg, "15", "Area de ?"               ,"","","MV_CHF","C",6,0,0,"G","Vazio() .Or. ExistCpo('JAG')"                      ,"JAG","","","mv_par15") 
PutSx1( cPerg, "16", "Area ate ?"              ,"","","MV_CHG","C",6,0,0,"G","'Z' $ mv_par16 .Or. ExistCpo('JAG')"               ,"JAG","","","mv_par16") 
PutSx1( cPerg, "17", "Situacao do Aluno de ?"  ,"","","MV_CHH","C",1,0,0,"G","Vazio() .Or. ExistCpo('SX5','FR'+mv_par17)"        ,"FR" ,"","","mv_par17") 
PutSx1( cPerg, "18", "Situacao do Aluno ate ?" ,"","","MV_CHI","C",1,0,0,"G","'Z' $ mv_par18 .Or. ExistCpo('SX5','FR'+mv_par18)" ,"FR" ,"","","mv_par18") 
PutSx1( cPerg, "19", "Regime de ?"             ,"","","MV_CHJ","C",3,0,0,"G","Vazio() .Or. ExistCpo('SX5','FI'+mv_par19)"        ,"FI" ,"","","mv_par19") 
PutSx1( cPerg, "20", "Regime ate ?"            ,"","","MV_CHK","C",3,0,0,"G","'Z' $ mv_par20 .Or. ExistCpo('SX5','FI'+mv_par20)" ,"FI" ,"","","mv_par20") 
PutSx1( cPerg, "21", "Tipo de Relatorio ?"     ,"","","MV_CHL","N",1,0,0,"C","naovazio"                                          ,""   ,"","","mv_par21","Sintetico","","","","Analitico","","") 
PutSx1( cPerg, "22", "Status Alunos ?"         ,"","","MV_CHM","N",1,0,0,"C","naovazio"                                          ,""   ,"","","mv_par22","Efetivo","","",,"Provisorio","","","Todos","","") 
PutSx1( cPerg, "23", "Origem do Aluno ?"       ,"","","MV_CHN","N",1,0,0,"C","naovazio"                                          ,""   ,"","","mv_par23","Normal","","",,"Comunidade","","","Outros","","")  


Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A135CurOri³ Autor ³Cristiane Moreto       ³ Data ³28.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Busca curso de Origem do Aluno                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A135CurOri(cNumRA)
Local cCursoOri := " "
Local aArea := GetArea()

DbSelectArea("JBE")
DbSetOrder(1)
If MsSeek(xFilial("JBE")+cNumRA)
	cCursoOri := JBE_CODCUR
Endif

RestArea(aArea)
Return(cCursoOri)
