#INCLUDE "ACAR155.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR155  ³ Autor ³ Priscila A. Prado      ³ Data ³19/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatório - Lista de frequencia (Por dia e origem)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR155()

Local cDesc1  := STR0001 //"Emite a listagem de frequencia (por dia e origem)"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "JC7"
Local aOrd	  := {STR0002,STR0003} //"Nome do Aluno"###"Número do RA"

Private cTitulo   := STR0004 //"Lista de Frequencia (Por Dia e Origem)"
Private cTamanho  := "G"
Private wnrel	  := "ACAR155"
Private nomeprog  := "ACAR155"			
Private cPerg     := "ACR155"
Private aReturn   := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 } 
Private nLastKey  := 0  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.	   						                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PutSx1( cPerg, "01", STR0005, "", "", "mv_ch1", "C",6,0,0,"G","Vazio() .Or. ExistCpo('JAF')"                        ,"JAF","","","mv_par01","","","","","","","","","","","","","","","","" )  //"Curso Padrao De ?"
PutSx1( cPerg, "02", STR0006, "", "", "mv_ch2", "C",6,0,0,"G","'Z' $ mv_par02 .Or. ExistCpo('JAF')"                 ,"JAF","","","mv_par02","","","","","","","","","","","","","","","","" )  //"Curso Padrao Ate ?"
PutSx1( cPerg, "03", STR0007, "", "", "mv_ch3", "C",2,0,0,"G",""                                                    ,""   ,"","","mv_par03","","","","","","","","","","","","","","","","" )  //"PerÍodo Letivo De ?"
PutSx1( cPerg, "04", STR0008, "", "", "mv_ch4", "C",2,0,0,"G",""                                                    ,""   ,"","","mv_par04","","","","","","","","","","","","","","","","" )  //"PerÍodo Letivo Ate ?"
PutSx1( cPerg, "05", STR0009, "", "", "mv_ch5", "C",4,0,0,"G",""                 ,"","","","mv_par05","","","","","","","","","","","","","","","","" )  //"Ano De ? "
PutSx1( cPerg, "06", STR0010, "", "", "mv_ch6", "C",4,0,0,"G",""                 ,"","","","mv_par06","","","","","","","","","","","","","","","","" )  //"Ano Ate ? "
PutSx1( cPerg, "07", STR0011, "", "", "mv_ch7", "C",6,0,0,"G","Vazio() .Or. ExistCpo('JA3')"                        ,"JA3","","","mv_par07","","","","","","","","","","","","","","","","" )  //"Unidade De ?"
PutSx1( cPerg, "08", STR0012, "", "", "mv_ch8", "C",6,0,0,"G","'Z' $ mv_par08 .Or. ExistCpo('JA3')"                 ,"JA3","","","mv_par08","","","","","","","","","","","","","","","","" )  //"Unidade Ate ?"
PutSx1( cPerg, "09", STR0013, "", "", "mv_ch9", "C",3,0,0,"G","Vazio() .Or. ExistCpo('SX5', 'F5' + mv_par09)"       ,"F5" ,"","","mv_par09","","","","","","","","","","","","","","","","" )  //"Turno De ?"
PutSx1( cPerg, "10", STR0014, "", "", "mv_cha", "C",3,0,0,"G","'Z' $ mv_par10 .Or. ExistCpo('SX5', 'F5' + mv_par10)","F5" ,"","","mv_par10","","","","","","","","","","","","","","","","" )  //"Turno Ate ?"
PutSx1( cPerg, "11", STR0015, "", "", "mv_chb", "C",15,0,0,"G","Vazio() .Or. ExistCpo('JAE')"                        ,"JAE","","","mv_par11","","","","","","","","","","","","","","","","" )  //"Disciplina De ?"
PutSx1( cPerg, "12", STR0016, "", "", "mv_chc", "C",15,0,0,"G","'Z' $ mv_par12 .Or. ExistCpo('JAE')"                 ,"JAE","","","mv_par12","","","","","","","","","","","","","","","","" )  //"Disciplina Ate ?"
PutSx1( cPerg, "13", STR0017, "", "", "mv_chd", "C",6,0,0,"G","Vazio() .Or. ExistCpo('J2B')"                        ,"J2B","","","mv_par13","","","","","","","","","","","","","","","","" )  //"Professor De ?"
PutSx1( cPerg, "14", STR0018, "", "", "mv_che", "C",6,0,0,"G","'Z' $ mv_par14 .Or. ExistCpo('J2B')"                 ,"J2B","","","mv_par14","","","","","","","","","","","","","","","","" )  //"Professor Ate ?"
PutSx1( cPerg, "15", STR0019, "", "", "mv_chf", "C",2,0,0,"G",""                                                    ,""   ,"","","mv_par15","","","","","","","","","","","","","","","","" )  //"Periodo do Ano De ?"
PutSx1( cPerg, "16", STR0020, "", "", "mv_chg", "C",2,0,0,"G",""                                                    ,""   ,"","","mv_par16","","","","","","","","","","","","","","","","" )  //"Periodo do Ano Ate ?"
PutSx1( cPerg, "17", STR0021, "", "", "mv_chh", "C",3,0,0,"G",""                                                    ,""   ,"","","mv_par17","","","","","","","","","","","","","","","","" )  //"Turma De ?"
PutSx1( cPerg, "18", STR0022, "", "", "mv_chi", "C",3,0,0,"G",""                                                    ,""   ,"","","mv_par18","","","","","","","","","","","","","","","","" )  //"Turma Ate ?"
PutSx1( cPerg, "19", STR0023, "", "", "mv_chj", "C",3,0,0,"G","ExistCpo('SX5', 'FC' + mv_par19)","FC" ,"","","mv_par19","","","","","","","","","","","","","","","","" )  //"Grupo de Cursos ?"
PutSx1( cPerg, "20", STR0024, "", "", "mv_chl", "N",1,0,0,"C","","" ,"","","mv_par20",STR0025,STR0025,STR0025,STR0026,STR0026,STR0026,STR0027,STR0027,STR0027,"","","","","","","" )  //"Origem do Aluno ?"###"1=Aluno"###"2=Comunidade"###"3=Outros"
PutSx1( cPerg, "21", STR0028, "", "", "mv_chm", "D",8,0,0,"G",""                                                    ,""   ,"","","mv_par21","","","","","","","","","","","","","","","","" )  //"Data De ?"
PutSx1( cPerg, "22", STR0029, "", "", "mv_chn", "D",8,0,0,"G",""                                                    ,""   ,"","","mv_par22","","","","","","","","","","","","","","","","" )  //"Data Ate ?"
                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas.							             ³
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
//³ Chamada da rotina de armazenamento de dados.			     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||ACATRB155() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL155(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB155³ Autor ³ Priscila A. Prado     ³ Data ³ 19/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB155()

Local cOrder := ""
Local cQuery := ""
Local cOriAlu := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrder := " JAH.JAH_UNIDAD, JAH.JAH_CODIGO,  JA2.JA2_ORIALU, JAH.JAH_GRUPO, JAR.JAR_HABILI, "
cOrder += " JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAR.JAR_PERLET, JC7.JC7_TURMA , JAE.JAE_CODIGO, SRA.RA_MAT,  "

If aReturn[8]== 1
	cOrder += " JA2.JA2_NOME "
Else
	cOrder += " JA2.JA2_NUMRA "
Endif

cQuery := "SELECT "
cQuery += " JAH.JAH_UNIDAD UNIDAD, JA3.JA3_DESLOC DESLOC , JA2.JA2_ORIALU ORIALU , JAH.JAH_GRUPO GRUPO  ,  "
cQuery += " JAR.JAR_HABILI HABILI, JAH.JAH_CODIGO  CURSO  , JAF.JAF_DESC  DESCR  ,  "
cQuery += " JAR.JAR_ANOLET ANOLET, JAR.JAR_PERIOD PERIOD , JAR.JAR_PERLET PERLET , JC7.JC7_TURMA TURMA  ,  "
cQuery += " SRA.RA_MAT     MAT   , SRA.RA_NOME    NOME   , JAE.JAE_CODIGO CODDIS , JAE.JAE_DESC  DESCDIS,  "
cQuery += " JC7.JC7_CODSAL CODSAL, JC7.JC7_CODPRE CODPRE , JAH.JAH_TURNO  TURNO  , JC7.JC7_ANDAR ANDAR, "
cQuery += " JA2.JA2_NUMRA NUMRA  , JA2.JA2_NOME ALUNO "

cQuery += " From  " + RetSQLName("JAF") + " JAF, " + RetSqlName("JAH") + " JAH, " + RetSqlName("JAR") + " JAR, "
cQuery += + RetSQLName("JC7") + " JC7, " + RetSQLName("JA2") + " JA2, "+ RetSQLName("JA3") + " JA3," + RetSQLName("JDK") + " JDK, " + RetSQLName("SRA") + " SRA, " + RetSQLName("JAE") + " JAE "

cQuery += " Where "
cQuery += " JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND"
cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQuery += " JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND"
cQuery += " JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND"
cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND"
cQuery += " JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND"
cQuery += " SRA.RA_FILIAL = '" + xFilial("SRA") + "' AND"
cQuery += " JAE.JAE_FILIAL = '" + xFilial("JAE") + "' AND"

cQuery += " JAF.JAF_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND"

cQuery += " JAH.JAH_CURSO  BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND"
cQuery += " JAH.JAH_TURNO BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND"
cQuery += " JAH.JAH_GRUPO   = '" + mv_par19 + "' AND "
cQuery += " JAH.JAH_UNIDAD BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND"

cQuery += " JAR.JAR_PERLET BETWEEN '" + mv_par03 + "' AND '" +  mv_par04 + "' AND"
cQuery += " JAR.JAR_ANOLET BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND"
cQuery += " JAR.JAR_PERIOD BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' AND"


cQuery += " JC7.JC7_PERLET BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND"
cQuery += " JC7.JC7_TURMA  BETWEEN '" + mv_par17 + "' AND '" + mv_par18 + "' AND"
cQuery += " JC7.JC7_DISCIP BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND"
cQuery += " JC7.JC7_CODPRF BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' AND"
                                                            
cOriAlu := Str(mv_par20)
cQuery += " JA2.JA2_ORIALU  = '" + AllTrim(cOriAlu) + "' AND "

cQuery += " JAF.JAF_COD = JAH.JAH_CURSO AND"
cQuery += " JAH.JAH_CODIGO = JAR.JAR_CODCUR AND"
cQuery += " JAH.JAH_CODIGO = JC7.JC7_CODCUR AND"
cQuery += " JAR.JAR_PERLET = JC7.JC7_PERLET AND"
cQuery += " JC7.JC7_CODLOC = JA3.JA3_CODLOC AND"
cQuery += " JC7.JC7_DISCIP = JAE.JAE_CODIGO AND"
cQuery += " JC7.JC7_CODPRF = SRA.RA_MAT AND"
cQuery += " JA2.JA2_NUMRA = JC7.JC7_NUMRA AND"

cQuery += " JAF.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
cQuery += " JAR.D_E_L_E_T_ = ' ' AND"
cQuery += " JC7.D_E_L_E_T_ = ' ' AND"
cQuery += " JA2.D_E_L_E_T_ = ' ' "   
cQuery += " JA3.D_E_L_E_T_ = ' ' "   
cQuery += " SRA.D_E_L_E_T_ = ' ' "   
cQuery += " JAE.D_E_L_E_T_ = ' ' "   

cQuery += " Group by JAH.JAH_UNIDAD , JA3.JA3_DESLOC , JA2.JA2_ORIALU , JAH.JAH_GRUPO ,  "
cQuery += " JAR.JAR_HABILI , JAH.JAH_CODIGO  , JAF.JAF_DESC  ,  "
cQuery += " JAR.JAR_ANOLET , JAR.JAR_PERIOD , JAR.JAR_PERLET , JC7.JC7_TURMA ,  "
cQuery += " SRA.RA_MAT     , SRA.RA_NOME    , JAE.JAE_CODIGO , JAE.JAE_DESC  ,  "
cQuery += " JC7.JC7_CODSAL , JC7.JC7_CODPRE , JAH.JAH_TURNO  , JC7.JC7_ANDAR , "
cQuery += " JA2.JA2_NUMRA  , JA2.JA2_NOME  "

cQuery += "	Order by " + cOrder
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL155³ Autor ³ Priscila A. Prado     ³ Data ³ 19/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo  / Modificada por Thiago dos Reis em 17/05/05     ³±±
±±³          ³ IMPRESSAO DE DATAS DE AULAS                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL155(lEnd,wnrel,cString)
Local nTipo		 := 0
Local cQuebra 	  := ""
Private aAlunos   := {}
Private aCabec    := {}
Private aAulImp   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								 ³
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

While !TRB->(Eof())
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0030 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf 
	
	aCabec := {}
	aAlunos := {}
	aAulImp := {}
	
	cQuebra := TRB->( TURNO+ANOLET+PERIOD+CURSO+PERLET+HABILI+TURMA+CODDIS+MAT )
	
	//Chamada da funcao de populacao do array de datas que será impresso (aAulImp)
	Acr155Data()

	//Inclusao das informacoes que aparecerao no cabecalho da lista no array aCabec
	//			 1            2           3           4           5           6             7          8          9            10          11           12         13        14        15          16           17           18          19
	aadd(aCabec,{TRB->UNIDAD,TRB->DESLOC,TRB->ORIALU,TRB->GRUPO,TRB->HABILI,Posicione("JDK",1,xFilial("JDK")+TRB->HABILI,"JDK_DESC"),TRB->CURSO,TRB->DESCR,TRB->ANOLET,TRB->PERIOD,TRB->PERLET,TRB->TURMA,TRB->MAT,TRB->NOME,TRB->CODDIS,TRB->DESCDIS,TRB->CODSAL,TRB->CODPRE,TRB->ANDAR})
	
	WHILE !TRB->(Eof()) .and. cQuebra == TRB->( TURNO+ANOLET+PERIOD+CURSO+PERLET+HABILI+TURMA+CODDIS+MAT )
		
		aadd(aAlunos, {TRB->NUMRA,TRB->ALUNO})
	
		TRB->(dbSkip())

	EndDo 

	//Chamada da funcao de impressao de array de Alunos e Datas, fazendo quebra horizontal e vertical
	Acr155Impr()

EndDo   

li+=3
@ li,000 PSAY __PrtThinLine()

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

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acr155Impr  ³ Autor ³ Thiago dos Reis     ³ Data ³ 18/05/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime os array com os alunos e as datas, fazendo a quebra  ³±±
±±³          ³ horizontal(data) e vertical(aluno)              				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Acr155Impr()
Local nTam := 0
Local nFor := 0
Local nI   := 0
Local nX   := 0
Local nCol := 0

While Len(aAulImp) > 0
	//Imprime os cabecalhos
	Acr155Cab()

	//Imprime as Datas	
	nCol := 91
	nTam := Len(aAulImp)
	IIf(nTam > 10, nFor := 10, nFor := nTam)

	For nI := 1 to nFor
		@ li,nCol PSAY aAulImp[nI]
		nCol := nCol+13
	Next
	
	li++  
	@ li,000 PSAY __PrtThinLine()
    
	//Imprime todos os alunos fazendo quebra de pagina para as mesmas datas
	For nX:= 1 To Len(aAlunos)
		If li > 55
			//Imprime os cabecalhos
			Acr155Cab()

			//Imprime as Datas	
			nCol := 91
			nTam := Len(aAulImp)
			IIf(nTam > 10, nFor := 10, nFor := nTam)

			For nI := 1 to nFor
				@ li,nCol PSAY aAulImp[nI]
				nCol := nCol+13               
			Next
			
			li++  
			@ li,000 PSAY __PrtThinLine()
		EndIf
			
		li+=2
		@ li,000 PSAY aAlunos[nX][1]
		@ li,020 PSAY Substr(aAlunos[nX][2],1,60)	
		@ li+1,000 PSAY __PrtThinLine()

	Next      
	
	//decrementa o array com as datas
	nTam := Len(aAulImp)
	IIf(nTam > 10, nFor := 10, nFor := nTam)

	For nI := 1 to nFor
		aDel( aAulImp, 1 )
	Next
	aAulImp := APack( aAulImp )

EndDo

Return Nil


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acr155Cab   ³ Autor ³ Thiago dos Reis     ³ Data ³ 18/05/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime o cabecalho da lista de presenca com o dados forneci ³±±
±±³          ³ dos pelo array (aCabec)                         				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Acr155Cab() 
Local cabec1	 := ""
Local cabec2	 := ""

	Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))	
	li := 6

	@ li,000 PSAY STR0031  + aCabec[1][1] + " - " + Alltrim(aCabec[1][2]) //"Unidade                "
	@ li,100 PSAY STR0032 + aCabec[1][3] + " - " + AcaX3Combo("JA2_ORIALU",aCabec[1][3]) //"Origem          "
	li++
	@ li,000 PSAY STR0033 + aCabec[1][4] + " - " + Posicione("SX5",1,xFilial("SX5") + "FC" + mv_par19,"X5_DESCRI")// DESC GRUPO //"Grupo de Cursos        "
	@ li,100 PSAY STR0034 + aCabec[1][5] + " - " + Alltrim(aCabec[1][6]) //"Habilitacao     "
    li++
	@ li,000 PSAY STR0035 + aCabec[1][7] + " - " + aCabec[1][8] //"Curso                  "
	@ li,100 PSAY STR0036 + aCabec[1][9] + " / " +  aCabec[1][10] //"Ano / Período   "
	li++
	@ li,000 PSAY STR0037 + aCabec[1][11] + " / " + aCabec[1][12] //"Período Letivo / Turma  "
	@ li,100 PSAY STR0038 + aCabec[1][13] + " - " +  Alltrim(aCabec[1][14]) //"Professor       "
    li++
	@ li,000 PSAY STR0039 + aCabec[1][15] + " - " + Alltrim(aCabec[1][16]) //"Disciplina             "
	@ li,100 PSAY STR0040 + aCabec[1][17] //"Sala            "
	li++
	@ li,000 PSAY STR0041 + aCabec[1][18] //"Predio                 "
	@ li,100 PSAY STR0042  // DESC TURNO //"Turno          "
	li++
	@ li,000 PSAY STR0043 + aCabec[1][19] //"Andar                  "
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY "RA                  Nome do Aluno "	  

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acr155Data  ³ Autor ³ Thiago dos Reis     ³ Data ³ 13/05/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula a data que havera aula no período informado pelos    ³±±
±±³          ³ parametros e desconta do Calendario de excecoes 				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ mv_par24 e mv_par23                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Acr155Data()
local aDayOff
local aAulas := {}
local nI
local aArea := GetArea()          
local cDia

aAulImp := {}         


DbSelectArea("JAR")
DbSelectArea("JBL")
DbSelectArea("JBV")
JAR->( dbSetOrder(1) )	// Filial + Curso Vigente + Periodo Letivo
JBL->( dbSetOrder(4) )	// JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA
JBV->( dbSetOrder(1) )	// JBV_FILIAL+JBV_COD+JBV_ITEM


If JAR->( dbSeek(xFilial("JAR")+TRB->CURSO+TRB->PERLET+TRB->HABILI) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array aDayOut com os feriados do calendario academico em uso.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JBV->( dbSeek(xFilial("JBV")+JAR->JAR_CALACA) )
	
		aDayOff := {}
		
		While JBV->( !eof() .and. JBV_FILIAL+JBV_COD == xFilial("JBV")+JAR->JAR_CALACA )
                                                           
            dAux := JBV->JBV_DTINI
            For nI := 1 To  (JBV->JBV_DTFIM - JBV->JBV_DTINI ) +1
            
                If aScan(aDayOff, dAux) == 0
     			  aAdd( aDayOff, dAux )
     			EndIf
     			  
	     		dAux := dAux + 1
			Next
			JBV->( dbSkip() )
		End
		        
	   	aSort( aDayOff )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Percorre a grade de aulas do curso vigente em uso.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JBL->( dbSeek(xFilial("JBL")+TRB->CODDIS+TRB->CURSO+TRB->PERLET+TRB->HABILI) )
	        
			While JBL->( !eof() .and. JBL->JBL_FILIAL+JBL->JBL_CODDIS+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA == xFilial("JBL")+TRB->CODDIS+TRB->CURSO+TRB->PERLET+TRB->HABILI+TRB->TURMA )
           		cDia := JBL->JBL_DIASEM
           		
				If !empty(JBL->JBL_DATA1) .and. !empty(JBL->JBL_DATA2)
					dDtIni := JBL->JBL_DATA1
					dDtFin := JBL->JBL_DATA2
				Else				
					dDtIni := JAR->JAR_DATA1
					dDtFin := JAR->JAR_DATA2
				EndIf			
			
			    For nI := 1 To  (dDtFin - dDtINI) +1
            
                	If aScan(aAulas, dDtIni) == 0 .and. Dow( dDtIni ) == val(cDia)
     			  		aAdd( aAulas, dDtIni )
     				EndIf
     			  
	     			dDtIni := dDtIni + 1
				Next

				JBL->( dbSkip() )
			EndDo

			aSort( aAulas )
			                          
			dAux := mv_par21
			For nI:= 1 To (mv_par22 - mv_par21) +1
				If aScan( aAulas, dAux ) > 0    
					If aScan( aDayOff, dAux ) == 0
						aAdd( aAulImp, dAux )
					EndIf
				EndIf   
                dAux := dAux + 1			        
			Next

		EndIf
	EndIf       
EndIf
                        
RestArea(aArea)

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³ APACK    ºAutor  ³Norbert / Ernani    º Data ³  25/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Remove os deletados de um array ou os nao selecionados de  º±±
±±º          ³ um aCols                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function APack( aArray, laCols )
Local nX   := 0
Local aRet := {}

laCols := IIf( laCols == NIL, .F., laCols )

If laCols
	
	// aPack para aCols
	For nX := 1 To Len( aArray )
		//Se a linha nao foi deletada
		If !aTail( aArray[nX] )
			aAdd( aRet, aArray[nX] )
		EndIf
	Next nX
	
Else
	
	// aPack para qualquer Array
	For nX := 1 To Len( aArray )
		
		//Se a linha nao foi deletada
		If aArray[nX] <> NIL
			If ValType( aArray[nX] ) == "A"
				aArray[nX] := aPack( aArray[nX] )
				If !Empty( aArray[nX] )
					aAdd( aRet, aArray[nX] )
				EndIf
			Else
				aAdd( aRet, aArray[nX] )                                                          
			EndIf
		EndIf
	Next nX
	
EndIf

Return aRet

