#INCLUDE "acar880.ch"
#INCLUDE "PROTHEUS.CH"

Static lMSSQL := "MSSQL"$Upper( TCGetDB() )
Static lMySQL := "MYSQL"$Upper( TCGetDB() )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR880	³ Autor ³ Airton Nakamura       ³ Data ³ 24/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de número total de alunos matriculados no curso  ³±±
±±³          ³ Censo - Q24                            					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³27/09/06³106111³Feito o tratamento e exibicao dos dados ³±±
±±³              ³        ³      ³referente ao campo JA2_RACACO - que in- ³±±
±±³              ³        ³      ³forma a Raca/Cor do Aluno.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR880()

Local cString		:= "JBE"
Local Titulo		:= STR0003 //"CENSO - ALUNOS MATRICULADOS NO CURSO"
Local Tamanho		:= "M"

Private cArqTmp		:= ""
Private wnrel		:= "ACAR880"
Private aReturn		:= {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR880"
Private nomeprog	:= "ACAR880"
Private nLastKey	:= 0
Private m_pag   	:= 1
Private lRACACOR 	:= JA2->( FieldPos("JA2_RACACO") ) > 0 //Variavel logica que verificara se existe o campo JA2_RACACO - Raca - Cor

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Variaveis utilizadas para parametros
//³ mv_par01    Processo Seletivo De    ?
//³ mv_par02    Processo Seletivo Ate   ?
//³ mv_par03    Curso Padrao De         ?
//³ mv_par04    Curso Padrao Ate        ?
//³ mv_par05    Ano Letivo De           ?
//³ mv_par06    Ano Letivo Ate          ?
//³ mv_par07    Periodo do Ano De       ?
//³ mv_par08    Periodo do Ano Ate      ?
//³ mv_par09    Unidade De              ?
//³ mv_par10    Unidade Ate             ?
//³ mv_par11    Turno De                ?
//³ mv_par12    Turno Ate               ?
//³ mv_par13    Area De                 ?
//³ mv_par14    Area Ate                ?
//³ mv_par15    Data Base de Comparacao ?
//³ mv_par16    Curso com Habilitacao   ?
//³ mv_par17    Habilitacao De          ?
//³ mv_par18    Habilitacao Ate         ?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AjustaSX1( cPerg )

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@Titulo,STR0001,STR0002,"",.F.,,.T., Tamanho) //"Emite a listagem dos alunos de acordo com os "###"parametros informados"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for selecionada a opcao para exibir cursos com habilitacao (1=sim) e nao for preenchido    ³
//³o parametro mv_par18 (habilitacao ate), atribui "zzzzzz" no parametro mv_par18                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if mv_par16 == 1 .and. mv_par18 == "      "
	mv_par18 := "zzzzzz"
endif

if mv_par16 == 2 .and. (mv_par17 <> "      " .or. mv_par18 <> "      ")
   mv_par17 := ""
   mv_par18 := ""
endif  

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

if Select( "TRB" ) > 0
	dbSelectArea( "TRB" )
	dbCloseArea()
endif

// Chamada da rotina de armazenamento de dados...
Processa( {|| ACATRB880() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| PROCREL880( @lEnd, titulo, wnrel, Tamanho ) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()

#IFNDEF TOP
	Ferase(cArqTmp+GetDbExtension())
	Ferase(cArqTmp+OrdBagExt())
#ENDIF

DbSelectArea("JA2")
RetIndex("JA2")
DbSelectArea("JAF")
RetIndex("JAF")
DbSelectArea("JAH")
RetIndex("JAH")
DbSelectArea("JBE")
RetIndex("JBE")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB880³ Autor ³ Airton Nakamura       ³ Data ³ 24/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			       	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico              				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³27/09/06³106111³Alterada a query para verificar se existe±±
±±³              ³        ³      ³o campo JA2_RACACO - Caso exista sera   ³±±
±±³              ³        ³      ³incluida na query.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB880()
Local cQuery     := ""

JAR->(DbSetOrder(1))
JAH->(DbSetOrder(1))
JAF->(DbSetOrder(1))
JBE->(DbSetOrder(2))
JA2->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := "SELECT DISTINCT   "
cQuery += "' "+dtoc(mv_par15)+"'  ANOPER, JBE.JBE_NUMRA RA, JBE.JBE_ANOLET ANO, JBE.JBE_PERIOD PERIOD, JBE.JBE_ATIVO  ATIVO , "
cQuery += "JAH.JAH_CURSO  CURSO  , JAH.JAH_TURNO  TURNO  , JAH.JAH_UNIDAD LOC   , JA2.JA2_SEXO   SEXO  , JAF.JAF_DESC   DCURSO , JAF.JAF_AREA   AREA "
If lRACACOR
	cQuery += ", JA2.JA2_RACACO   RACACOR  "
EndIf
//Se for selecionada a opcao para exibir "Curso com habilitacao" (1=sim), faz a QUERY incluindo a habilitacao 
if mv_par16 == 1
	cQuery += ", JAR.JAR_HABILI HABILI , JDK.JDK_DESC DHABILI  "
endif

cQuery += "From  "+RetSQLName("JAR")+" JAR, " + RetSQLName("JAH") + " JAH, "  + RetSQLName("JBE") + " JBE, "
cQuery += +RetSQLName("JAF")+" JAF, " + RetSQLName("JA2") + " JA2, " + RetSQLName("JDK") + " JDK "

cQuery += " Where JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and "
cQuery += " JBE.JBE_FILIAL  = '" + xFilial("JBE") +"' and "
cQuery += " JDK.JDK_FILIAL  = '" + xFilial("JDK") +"' and "

cQuery += " JA2.JA2_PROSEL 	 Between '" + mv_par01 	+ "' and '" + mv_par02 + "' "
cQuery += " and JAR.JAR_ANOLET = '" + Str( Year( mv_par15 ), 4 ) + "' "
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par03 	+ "' and '" + mv_par04 + "' "
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par09	+ "' and '" + mv_par10 + "' "
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par11	+ "' and '" + mv_par12 + "' "
cQuery += " and JAF.JAF_COD    Between '" + mv_par03	+ "' and '" + mv_par04 + "' "
cQuery += " and JAF.JAF_AREA   Between '" + mv_par13	+ "' and '" + mv_par14 + "' "
cQuery += " and JBE.JBE_ANOLET = '" + Str( Year( mv_par15 ), 4 ) + "' "
cQuery += " and JBE.JBE_DTMATR <= '" + dtos( mv_par15 )	+ "' " 
cQuery += " and JBE.JBE_ATIVO IN ('1','2','5') "

if mv_par16 == 1 
	cQuery += " and JAR.JAR_HABILI Between '" + mv_par17	+ "' and '" + mv_par18 + "' "
endif

If mv_par19 == 1
	cQuery += " and JBE.JBE_SITUAC = '2' "
ElseIf mv_par19 == 2
	cQuery += " and JBE.JBE_SITUAC = '1' "
ElseIf mv_par19 == 3
	cQuery += " and JBE.JBE_SITUAC IN ('1','2') "
EndIf

cQuery += " and JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " and JAR.JAR_PERLET = JBE.JBE_PERLET "
cQuery += " and JAR.JAR_PERIOD = JBE.JBE_PERIOD "
cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO  "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "
if mv_par16 == 1
	cQuery += " and JAR.JAR_HABILI = JDK.JDK_CODIGO "
endif

cQuery += " and JAR.D_E_L_E_T_ <> '*' "
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JBE.D_E_L_E_T_ <> '*' "
if mv_par16 == 1
	cQuery += " and JDK.D_E_L_E_T_ <> '*' "
endif

cQuery += " Union "

cQuery += "SELECT DISTINCT   "
if lMSSQL
	cQuery += "JAR.JAR_ANOLET + '/' + JAR.JAR_PERIOD  ANOPER, JBE.JBE_NUMRA RA, JBE.JBE_ANOLET ANO, JBE.JBE_PERIOD PERIOD, JBE.JBE_ATIVO  ATIVO , "
elseif lMySQL
	cQuery += " Concat( JAR.JAR_ANOLET, '/', JAR.JAR_PERIOD )  ANOPER, JBE.JBE_NUMRA RA, JBE.JBE_ANOLET ANO, JBE.JBE_PERIOD PERIOD, JBE.JBE_ATIVO  ATIVO , "
else
	cQuery += "JAR.JAR_ANOLET || '/' || JAR.JAR_PERIOD  ANOPER, JBE.JBE_NUMRA RA, JBE.JBE_ANOLET ANO, JBE.JBE_PERIOD PERIOD, JBE.JBE_ATIVO  ATIVO , "
endif
cQuery += "JAH.JAH_CURSO  CURSO  , JAH.JAH_TURNO  TURNO  , JAH.JAH_UNIDAD LOC   , JA2.JA2_SEXO   SEXO  , JAF.JAF_DESC   DCURSO , JAF.JAF_AREA   AREA  "
If lRACACOR
	cQuery += " , JA2.JA2_RACACO   RACACOR "
EndIf

if mv_par16 == 1
	cQuery += ", JAR.JAR_HABILI HABILI, JDK.JDK_DESC DHABILI   "
endif

cQuery += "From  "+RetSQLName("JAR")+" JAR, " + RetSQLName("JAH") + " JAH, "  + RetSQLName("JBE") + " JBE, "
cQuery += +RetSQLName("JAF")+" JAF, " + RetSQLName("JA2") + " JA2, " + RetSQLName("JDK") + " JDK "

cQuery += " Where JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and "
cQuery += " JBE.JBE_FILIAL  = '" + xFilial("JBE") +"' and "

cQuery += " JA2.JA2_PROSEL 	 Between '" + mv_par01 	+ "' and '" + mv_par02 + "' "
cQuery += " and JAR.JAR_ANOLET Between '" + mv_par05 	+ "' and '" + mv_par06 + "' "
cQuery += " and JAR.JAR_PERIOD Between '" + mv_par07	+ "' and '" + mv_par08 + "' "
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par03 	+ "' and '" + mv_par04 + "' "
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par09	+ "' and '" + mv_par10 + "' "
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par11	+ "' and '" + mv_par12 + "' "
cQuery += " and JAF.JAF_COD    Between '" + mv_par03	+ "' and '" + mv_par04 + "' "
cQuery += " and JAF.JAF_AREA   Between '" + mv_par13	+ "' and '" + mv_par14 + "' "
cQuery += " and JBE.JBE_ANOLET Between '" + mv_par05	+ "' and '" + mv_par06 + "' "
cQuery += " and JBE.JBE_PERIOD Between '" + mv_par07	+ "' and '" + mv_par08 + "' "
cQuery += " and JBE.JBE_ATIVO IN ('1','2','5') "
cQuery += " and JBE.JBE_DTMATR >= '" + dtos( mv_par15 )	+ "' " 

if mv_par16 == 1 
	cQuery += " and JAR.JAR_HABILI Between '" + mv_par17	+ "' and '" + mv_par18 + "' "
endif

If mv_par19 == 1
	cQuery += " and JBE.JBE_SITUAC = '2' "
ElseIf mv_par19 == 2
	cQuery += " and JBE.JBE_SITUAC = '1' "
ElseIf mv_par19 == 3
	cQuery += " and JBE.JBE_SITUAC IN ('1','2') "
EndIf

cQuery += " and JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " and JAR.JAR_PERLET = JBE.JBE_PERLET "
cQuery += " and JAR.JAR_PERIOD = JBE.JBE_PERIOD "
cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO  "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "
if mv_par16 == 1
	cQuery += " and JAR.JAR_HABILI = JDK.JDK_CODIGO "
endif	

cQuery += " and JAR.D_E_L_E_T_ <> '*' "
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JBE.D_E_L_E_T_ <> '*' "
if mv_par16 == 1
	cQuery += " and JDK.D_E_L_E_T_ <> '*' "
endif
                                  
cQuery += " ORDER BY LOC, AREA,CURSO, ANOPER, RA "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL880³ Autor ³ Airton Nakamura       ³ Data ³ 24/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso   	 ³ PADRAO									                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³27/09/06³106111³Faz a chamada do relatorio e caso exista³±±
±±³              ³        ³      ³o campo JA2_RACACO - Sera feito o calculo±±
±±³              ³        ³      ³e apresentado no Relatorio os dados refe-±±
±±³              ³        ³      ³rente aos aluno - RACA/COR.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PROCREL880(lEnd,titulo,wnrel,Tamanho)
Local cLocal     := ""
Local cArea      := ""
Local cCurso     := ""
Local cAno		 := ""
Local cPeriod	 := ""
Local li         := 80
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local cTamanho   := ""

//Variaveis de retorno da tabela F5(Turno) - MV_ACDIURN / MV_ACNOTUR
Local cDiurno    := GetMv("MV_ACDIURN") //retorno uma string com os turnos parametrizados diurno separados por virgula
Local cNoturno   := GetMv("MV_ACNOTUR") //retorno uma string com os turnos parametrizados noturno separados por virgula

Local nFemD		 := 0  	//numero sexo feminino diurno
Local nFemN		 := 0	//numero sexo feminino noturno
Local nMasD		 := 0 	//numero sexo masculino diurno
Local nMasN		 := 0	//numerado sexo masculino noturno
Local nTotSexF	 := 0	//numero total do sexo feminino no ano/periodo
Local nTotSexM	 := 0	//numero total do sexo masculino no ano/periodo
Local nTotGeral  := 0	//numero total geral no ano/periodo
Local nTotD		 := 0	//numero total diurno
Local nTotN      := 0	//numero total noturno
Local nTotF      := 0	//numero total sexo feminino
Local nTotM      := 0	//numero total sexo masculino
Local nTot       := 0	//Total geral
Local nCont      := 0
              
//Raca-Cor - Branca
Local nBcaFD 		:= 0  	//numero sexo feminino diurno
Local nBcaFN		:= 0	//numero sexo feminino noturno
Local nBcaMD		:= 0 	//numero sexo masculino diurno
Local nBcaMN		:= 0	//numero sexo masculino noturno
Local nTotBcaSF	 	:= 0	//numero total do sexo feminino no ano/periodo
Local nTotBcaSM		:= 0	//numero total do sexo masculino no ano/periodo
Local nTotBcaG 		:= 0	//numero total geral no ano/periodo
Local nTotBcaD		:= 0	//numero total diurno
Local nTotBcaN      := 0	//numero total noturno
Local nTotBcaF      := 0	//numero total sexo feminino
Local nTotBcaM      := 0	//numero total sexo masculino
Local nTotBca    	:= 0	//Total geral

//Raca-Cor - Preta
Local nPtaFD 		:= 0  	//numero sexo feminino diurno
Local nPtaFN		:= 0	//numero sexo feminino noturno
Local nPtaMD		:= 0 	//numero sexo masculino diurno
Local nPtaMN		:= 0	//numero sexo masculino noturno
Local nTotPtaSF	 	:= 0	//numero total do sexo feminino no ano/periodo
Local nTotPtaSM		:= 0	//numero total do sexo masculino no ano/periodo	
Local nTotPtaG 		:= 0	//numero total geral no ano/periodo
Local nTotPtaD		:= 0	//numero total diurno
Local nTotPtaN      := 0	//numero total noturno
Local nTotPtaF      := 0	//numero total sexo feminino
Local nTotPtaM      := 0	//numero total sexo masculino
Local nTotPta    	:= 0	//Total geral

//Raca-Cor - Parda
Local nPdaFD 		:= 0  	//numero sexo feminino diurno
Local nPdaFN		:= 0	//numero sexo feminino noturno
Local nPdaMD		:= 0 	//numero sexo masculino diurno
Local nPdaMN		:= 0	//numero sexo masculino noturno
Local nTotPdaSF	 	:= 0	//numero total do sexo feminino no ano/periodo
Local nTotPdaSM		:= 0	//numero total do sexo masculino no ano/periodo	
Local nTotPdaG 		:= 0	//numero total geral no ano/periodo
Local nTotPdaD		:= 0	//numero total diurno
Local nTotPdaN      := 0	//numero total noturno
Local nTotPdaF      := 0	//numero total sexo feminino
Local nTotPdaM      := 0	//numero total sexo masculino
Local nTotPda    	:= 0	//Total geral

//Raca-Cor - Amarela
Local nAmaFD 		:= 0  	//numero sexo feminino diurno
Local nAmaFN		:= 0	//numero sexo feminino noturno
Local nAmaMD		:= 0 	//numero sexo masculino diurno
Local nAmaMN		:= 0	//numero sexo masculino noturno
Local nTotAmaSF	 	:= 0	//numero total do sexo feminino no ano/periodo
Local nTotAmaSM		:= 0	//numero total do sexo masculino no ano/periodo		
Local nTotAmaG 		:= 0	//numero total geral no ano/periodo
Local nTotAmaD		:= 0	//numero total diurno
Local nTotAmaN      := 0	//numero total noturno
Local nTotAmaF      := 0	//numero total sexo feminino
Local nTotAmaM      := 0	//numero total sexo masculino
Local nTotAma    	:= 0	//Total geral

//Raca-Cor - Indigena
Local nIndFD 		:= 0  	//numero sexo feminino diurno
Local nIndFN		:= 0	//numero sexo feminino noturno
Local nIndMD		:= 0 	//numero sexo masculino diurno
Local nIndMN		:= 0	//numero sexo masculino noturno
Local nTotIndSF	 	:= 0	//numero total do sexo feminino no ano/periodo
Local nTotIndSM		:= 0	//numero total do sexo masculino no ano/periodo
Local nTotIndG 		:= 0	//numero total geral no ano/periodo
Local nTotIndD		:= 0	//numero total diurno
Local nTotIndN      := 0	//numero total noturno
Local nTotIndF      := 0	//numero total sexo feminino
Local nTotIndM      := 0	//numero total sexo masculino
Local nTotInd    	:= 0	//Total geral

//Raca-Cor - Nao declarada
Local nNDaFD 		:= 0  	//numero sexo feminino diurno
Local nNDaFN		:= 0	//numero sexo feminino noturno
Local nNdaMD		:= 0 	//numero sexo masculino diurno
Local nNdaMN		:= 0	//numero sexo masculino noturno
Local nTotNdaSF	 	:= 0	//numero total do sexo feminino no ano/periodo
Local nTotNdaSM		:= 0	//numero total do sexo masculino no ano/periodo	
Local nTotNdaG 		:= 0	//numero total geral no ano/periodo
Local nTotNdaD		:= 0	//numero total diurno
Local nTotNdaN      := 0	//numero total noturno
Local nTotNdaF      := 0	//numero total sexo feminino
Local nTotNdaM      := 0	//numero total sexo masculino
Local nTotNda    	:= 0	//Total geral


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")

dbGoTop()
dbEval( { || nCont ++ } )
Count to nCount
dbGoTop()

if nCount == 0
	Return
endif

SetRegua( nCount )

While TRB->(!Eof())
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	cLocal 	:= TRB->LOC
	cArea  	:= TRB->AREA
	cCurso 	:= TRB->CURSO
	
	Cabec(Titulo,"","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->LOC),NIL))
	
	li := 06
	
	While cLocal == TRB->LOC .And. cArea == TRB->AREA .And. TRB->(!Eof()) .And. li < 60
		li+=2
		@ li,000 PSAY STR0013 + TRB->CURSO + STR0014 + TRB->DCURSO //"Curso: "###" - "
		if mv_par16 == 1
			@ li,070 PSAY STR0020 + TRB->HABILI + STR0014 + TRB->DHABILI //"Habilitação: "###" - " ###
		endif 
		li++
		
		cCurso := TRB->CURSO
		
		While cLocal == TRB->LOC .And. cArea == TRB->AREA .And. cCurso == TRB->CURSO .And. TRB->(!Eof())
			
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0015 //"Ano/Período"
			@ li,022 PSAY STR0016 //"   Diurno          Noturno        Total por Sexo      Total"
			li++
			@ li,022 PSAY STR0017 //"Fem.    Masc.    Fem.    Masc.     Fem.    Masc.      Geral"
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			
			cAno   := TRB->ANO
			
			While cLocal == TRB->LOC .And. cArea == TRB->AREA .And. cCurso == TRB->CURSO .And. cAno == TRB->ANO .And. TRB->(!Eof())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Contadores de registros por UNIDADE,AREA,CURSO,ANO,PERIODO   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				cPeriod:= TRB->ANOPER
				
				While cLocal == TRB->LOC .And. cArea == TRB->AREA .And. cCurso == TRB->CURSO .And. cAno == TRB->ANO .And. cPeriod == TRB->ANOPER .And. TRB->(!Eof())
					
					If TRB->SEXO == '2'
						If TRB->TURNO $ cDiurno
							nFemD++
							nTotD++
							nTotF++
							If lRACACOR
								If RTrim( TRB->RACACOR ) == "1"
									nBcaFD++
									nTotBcaD++
									nTotBcaF++
								ElseIf RTrim( TRB->RACACOR ) == "2"
									nPtaFD++
									nTotPtaD++
									nTotPtaF++
								ElseIf RTrim( TRB->RACACOR ) == "3"
									nPdaFD++
									nTotPdaD++
									nTotPdaF++
								ElseIf RTrim( TRB->RACACOR ) == "4"
									nAmaFD++
									nTotAmaD++
									nTotAmaF++
								ElseIf RTrim( TRB->RACACOR ) == "5"
									nIndFD++
									nTotIndD++
									nTotIndF++
								Else
									nNDaFD++
									nTotNDaD++
									nTotNDaF++
								EndIf
							EndIf
						ElseIF TRB->TURNO $ cNoturno
							nFemN++
							nTotN++
							nTotF++
							If lRACACOR
								If RTrim( TRB->RACACOR ) == "1"
									nBcaFN++
									nTotBcaN++
									nTotBcaF++
								ElseIf RTrim( TRB->RACACOR ) == "2"
									nPtaFN++  
									nTotPtaN++
									nTotPtaF++
								ElseIf RTrim( TRB->RACACOR ) == "3"
									nPdaFN++
									nTotPdaN++
									nTotPdaF++
								ElseIf RTrim( TRB->RACACOR ) == "4"
									nAmaFN++
									nTotAmaN++
									nTotAmaF++
								ElseIf RTrim( TRB->RACACOR ) == "5"
									nIndFN++
									nTotIndN++
									nTotIndF++
								Else
									nNDaFN++
									nTotNDaN++
									nTotNDaF++
								EndIf
							EndIf		
						Endif
					Elseif TRB->SEXO == '1'
						If TRB->TURNO $ cDiurno
							nMasD++
							nTotD++
							nTotM++ 
							If lRACACOR
								If RTrim( TRB->RACACOR ) == "1"
									nBcaMD++
									nTotBcaD++
									nTotBcaM++ 
								ElseIf RTrim( TRB->RACACOR ) == "2"
									nPtaMD++
									nTotPtaD++
									nTotPtaM++ 
								ElseIf RTrim( TRB->RACACOR ) == "3"
									nPdaMD++
									nTotPdaD++
									nTotPdaM++ 
								ElseIf RTrim( TRB->RACACOR ) == "4"
									nAmaMD++
									nTotAmaD++
									nTotAmaM++ 
								ElseIf RTrim( TRB->RACACOR ) == "5"
									nIndMD++
									nTotIndD++
									nTotIndM++ 
								Else
									nNDaMD++
									nTotNDaD++
									nTotNDaM++ 
								EndIf
							EndIf
						ElseIF TRB->TURNO $ cNoturno
							nMasN++
							nTotN++
							nTotM++
							If lRACACOR
								If RTrim( TRB->RACACOR ) == "1"
									nBcaMN++
									nTotBcaN++
									nTotBcaM++
								ElseIf RTrim( TRB->RACACOR ) == "2"
									nPtaMN++
									nTotPtaN++
									nTotPtaM++
								ElseIf RTrim( TRB->RACACOR ) == "3"
									nPdaMN++
									nTotPdaN++
									nTotPdaM++
								ElseIf RTrim( TRB->RACACOR ) == "4"
									nAmaMN++
									nTotAmaN++
									nTotAmaM++
								ElseIf RTrim( TRB->RACACOR ) == "5"
									nIndMN++
									nTotIndN++
									nTotIndM++
								Else
									nNDaMN++
									nTotNDaN++
									nTotNDaM++
								EndIf
							EndIf
						Endif
					Endif
					
					TRB->(dbSkip())
					
				EndDo
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao dos registros   								     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				nTotSexF  := (nFemD + nFemN)
				nTotSexM  := (nMasD + nMasN)
				nTotGeral := (nTotSexF+nTotSexM)
				nTot 	  := nTot + nTotGeral
				@ li,000 PSAY Alltrim( cPeriod )
				@ li,021 PSAY nFemD Picture "@E 99,999"
				@ li,029 PSAY nMasD Picture "@E 99,999"
				@ li,038 PSAY nFemN Picture "@E 99,999"
				@ li,046 PSAY nMasN Picture "@E 99,999"
				@ li,056 PSAY nTotSexF  Picture "@E 99,999"
				@ li,064 PSAY nTotSexM  Picture "@E 99,999"
				@ li,075 PSAY nTotGeral Picture "@E 999,999"
				li++
				If lRACACOR
					nTotBcaSF  := (nBcaFD + nBcaFN)
					nTotBcaSM  := (nBcaMD + nBcaMN)
					nTotBcaG   := (nTotBcaSF+nTotBcaSM)
					nTotBca    := nTotBca + nTotBcaG
	
					nTotPtaSF  := (nPtaFD + nPtaFN)
					nTotPtaSM  := (nPtaMD + nPtaMN)
					nTotPtaG   := (nTotPtaSF+nTotPtaSM)
					nTotPta    := nTotPta + nTotPtaG
	
					nTotPdaSF  := (nPdaFD + nPdaFN)
					nTotPdaSM  := (nPdaMD + nPdaMN)
					nTotPdaG   := (nTotPdaSF+nTotPdaSM)
					nTotPda    := nTotPda + nTotPdaG
	
					nTotAmaSF  := (nAmaFD + nAmaFN)
					nTotAmaSM  := (nAmaMD + nAmaMN)
					nTotAmaG   := (nTotAmaSF+nTotAmaSM)
					nTotAma    := nTotAma + nTotAmaG
	
					nTotIndSF  := (nIndFD + nIndFN)
					nTotIndSM  := (nIndMD + nIndMN)
					nTotIndG   := (nTotIndSF+nTotIndSM)
					nTotInd    := nTotInd + nTotIndG
	
					nTotNDaSF  := (nNDaFD + nNDaFN)
					nTotNDaSM  := (nNDaMD + nNDaMN)
					nTotNDaG   := (nTotNDaSF+nTotNDaSM)
					nTotNDa    := nTotNDa + nTotNDaG
	
									
					nFemD := 0; nBcaFD := 0; nPtaFD := 0; nPdaFD := 0; nAmaFD := 0; nIndFD := 0; nNDaFD := 0
					nFemN := 0; nBcaFN := 0; nPtaFN := 0; nPdaFN := 0; nAmaFN := 0; nIndFN := 0; nNDaFN := 0
					nMasD := 0; nBcaMD := 0; nPtaMD := 0; nPdaMD := 0; nAmaMD := 0; nIndMD := 0; nNDaMD := 0
					nMasN := 0; nBcaMN := 0; nPtaMN := 0; nPdaMN := 0; nAmaMN := 0; nIndMN := 0; nNDaMN := 0
	
					nTotSexF := 0; nTotBcaSF := 0; nTotPtaSF := 0; nTotPdaSF := 0; nTotAmaSF := 0; nTotIndSF := 0; nTotNDaSF := 0
					nTotSexM := 0; nTotBcaSM := 0; nTotPtaSM := 0; nTotPdaSM := 0; nTotAmaSM := 0; nTotIndSM := 0; nTotNDaSM := 0
					nTotGeral:= 0; nTotBcaG  := 0; nTotPtaG  := 0; nTotPdaG  := 0; nTotAmaG  := 0; nTotIndG  := 0; nTotNDaG  := 0
				Else
					nFemD := 0; nFemN := 0; nMasD := 0; nMasN := 0
					nTotSexF := 0; nTotSexM := 0; nTotGeral:= 0
				EndIf	                                          
				
			EndDo
			
			@ li,000 PSAY __PrtThinLine()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao dos totais gerais								     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRACACOR
				li++
				@ li,000 PSAY "Branca"
				@ li,024 PSAY nTotBcaD Picture "@E 999,999"
				@ li,041 PSAY nTotBcaN Picture "@E 999,999"
				@ li,055 PSAY nTotBcaF Picture "@E 999,999"
				@ li,063 PSAY nTotBcaM Picture "@E 999,999"
				@ li,075 PSAY nTotBca  Picture "@E 999,999"
				li++
				@ li,000 PSAY "Preta"                   
				@ li,024 PSAY nTotPtaD Picture "@E 999,999"
				@ li,041 PSAY nTotPtaN Picture "@E 999,999"
				@ li,055 PSAY nTotPtaF Picture "@E 999,999"
				@ li,063 PSAY nTotPtaM Picture "@E 999,999"
				@ li,075 PSAY nTotPta  Picture "@E 999,999"
				li++
				@ li,000 PSAY "Parda"
				@ li,024 PSAY nTotPdaD Picture "@E 999,999"
				@ li,041 PSAY nTotPdaN Picture "@E 999,999"
				@ li,055 PSAY nTotPdaF Picture "@E 999,999"
				@ li,063 PSAY nTotPdaM Picture "@E 999,999"
				@ li,075 PSAY nTotPda  Picture "@E 999,999"
				li++
				@ li,000 PSAY "Amarela"
				@ li,024 PSAY nTotAmaD Picture "@E 999,999"
				@ li,041 PSAY nTotAmaN Picture "@E 999,999"
				@ li,055 PSAY nTotAmaF Picture "@E 999,999"
				@ li,063 PSAY nTotAmaM Picture "@E 999,999"
				@ li,075 PSAY nTotAma  Picture "@E 999,999"
				li++
				@ li,000 PSAY "Indigena"
				@ li,024 PSAY nTotIndD Picture "@E 999,999"
				@ li,041 PSAY nTotIndN Picture "@E 999,999"
				@ li,055 PSAY nTotIndF Picture "@E 999,999"
				@ li,063 PSAY nTotIndM Picture "@E 999,999"
				@ li,075 PSAY nTotInd  Picture "@E 999,999"
				li++
				@ li,000 PSAY "Nao Declarada"
				@ li,024 PSAY nTotNDaD Picture "@E 999,999"
				@ li,041 PSAY nTotNDaN Picture "@E 999,999"
				@ li,055 PSAY nTotNDaF Picture "@E 999,999"
				@ li,063 PSAY nTotNDaM Picture "@E 999,999"
				@ li,075 PSAY nTotNda  Picture "@E 999,999"
			EndIf

			li++
			@ li,000 PSAY STR0018 //"Total"
			@ li,024 PSAY nTotD Picture "@E 999,999"
			@ li,041 PSAY nTotN Picture "@E 999,999"
			@ li,055 PSAY nTotF Picture "@E 999,999"
			@ li,063 PSAY nTotM Picture "@E 999,999"
			@ li,075 PSAY nTot  Picture "@E 999,999"
			li++

			@ li,000 PSAY __PrtThinLine()
			If lRACACOR
				nTotD	:= 0; nTotBcaD	:= 0; nTotPtaD	:= 0; nTotPdaD	:= 0; nTotAmaD	:= 0; nTotIndD	:= 0; nTotNDaD	:= 0
				nTotN	:= 0; nTotBcaN	:= 0; nTotPtaN	:= 0; nTotPdaN	:= 0; nTotAmaN	:= 0; nTotIndN	:= 0; nTotNDaN	:= 0
				nTotF	:= 0; nTotBcaF	:= 0; nTotPtaF	:= 0; nTotPdaF	:= 0; nTotAmaF	:= 0; nTotIndF	:= 0; nTotNDaF	:= 0
				nTotM	:= 0; nTotBcaM	:= 0; nTotPtaM	:= 0; nTotPdaM	:= 0; nTotAmaM	:= 0; nTotIndM	:= 0; nTotNDaM	:= 0
				nTot 	:= 0; nTotBca 	:= 0; nTotPta 	:= 0; nTotPda 	:= 0; nTotAma 	:= 0; nTotInd	:= 0; nTotNDa 	:= 0
			Else
				nTotD	:= 0; nTotN	:= 0; nTotF	:= 0; nTotM	:= 0; nTot 	:= 0
			EndIf

			cAno   := TRB->ANO
			cPeriod:= TRB->PERIOD

		EndDo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Salta a pagina.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if li > 40
   			roda( 00, Space(10), cTamanho )
   			Cabec(Titulo,"","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->LOC),NIL))
   			li := 06
   		endif
	Enddo

Enddo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX1 ºAutor  ³Microsiga           º Data ³  02/26/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Crie perguntas novas no SX1                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1( cPerg )
Local nTam:= 0
SX1->( DbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
If SX1->( !MsSeek( Padr(cPerg,nTam)+"15" ) )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO	:= cPerg
	SX1->X1_ORDEM	:= "15"
	SX1->X1_PERGUNT	:= "Data Base de Comparacao ?"
	SX1->X1_VARIAVL	:= "mv_chf"
	SX1->X1_TIPO	:= "D"
	SX1->X1_TAMANHO	:= 8
	SX1->X1_PRESEL	:= 0
	SX1->X1_GSC		:= "G"
	SX1->X1_VAR01	:= "mv_par15"
	MsUnlock()
Endif

//Se nao existir, cria o mv_par16
If SX1->( !MsSeek( Padr(cPerg,nTam)+"16" ) )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO	:= cPerg
	SX1->X1_ORDEM	:= "16"
	SX1->X1_PERGUNT	:= "Curso com Habilitação ?"
	SX1->X1_VARIAVL	:= "mv_chg"
	SX1->X1_TIPO	:= "N"
	SX1->X1_TAMANHO	:= 1
	SX1->X1_PRESEL	:= 1	
	SX1->X1_GSC		:= "C"
	SX1->X1_VAR01	:= "mv_par16"
	SX1->X1_DEF01	:= "Sim"
	SX1->X1_DEF02	:= "Todos Cursos"
	SX1->X1_PYME	:= "S"
	MsUnlock()
	
Endif

//Se nao existir, cria o mv_par17
If SX1->( !MsSeek( Padr(cPerg,nTam)+"17" ) )
	RecLock("SX1",.T.)
	SX1->X1_GRUPO	:= cPerg
	SX1->X1_ORDEM	:= "17"
	SX1->X1_PERGUNT	:= "Habilitacao de ?"
	SX1->X1_VARIAVL	:= "mv_chh"
	SX1->X1_TIPO	:= "C"
	SX1->X1_TAMANHO	:= 6
	SX1->X1_PRESEL	:= 0
	SX1->X1_GSC		:= "G"
	SX1->X1_VAR01	:= "mv_par17"
	SX1->X1_F3		:= "JDK"
	SX1->X1_PYME	:= "S"
	MsUnlock()
Endif

//Se nao existir, cria o mv_par18
If SX1->( !MsSeek( Padr(cPerg,nTam)+"18" ) )	
	RecLock("SX1",.T.)
	SX1->X1_GRUPO	:= cPerg
	SX1->X1_ORDEM	:= "18"
	SX1->X1_PERGUNT	:= "Habilitacao ate ?"
	SX1->X1_VARIAVL	:= "mv_chi"
	SX1->X1_TIPO	:= "C"
	SX1->X1_TAMANHO	:= 6
	SX1->X1_PRESEL	:= 0
	SX1->X1_GSC		:= "G"
	SX1->X1_VAR01	:= "mv_par18"
	SX1->X1_F3		:= "JDK"
	SX1->X1_PYME	:= "S"
	MsUnlock()
Endif

If SX1->( !MsSeek( Padr(cPerg,nTam)+"19" ) )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO	:= cPerg
	SX1->X1_ORDEM	:= "19"
	SX1->X1_PERGUNT	:= "Considera aluno com status: "
	SX1->X1_VARIAVL	:= "mv_chj"
	SX1->X1_TIPO	:= "N"
	SX1->X1_TAMANHO	:= 1
	SX1->X1_PRESEL	:= 1
	SX1->X1_GSC		:= "C"
	SX1->X1_VAR01	:= "mv_par19"
	SX1->X1_DEF01	:= "Matriculado"
	SX1->X1_DEF02	:= "Pre-matriculado"
	SX1->X1_DEF03	:= "Ambos"
	SX1->X1_PYME	:= "S"
	MsUnlock()
Endif

Return
