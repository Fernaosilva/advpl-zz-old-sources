#INCLUDE "ACAR575.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR575  ³ Autor ³ WILKER VALLADARES     ³ Data ³ 13/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de alunos que terao que fazer adaptacao   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAR575                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßNßß
/*/

Function Acar575()
Local cString		:= ""
Local aOrd			:= {}
Local wnrel			:= "ACAR575"
Local cDesc1		:= STR0002	// Emite a listagem dos alunos que necessitam cursar Adaptação por
Local cDesc2		:= STR0003	// curso de acordo com os parametros informados
Local cDesc3		:= ""
Private nLastKey	:= 0
Private titulo		:= STR0001	// Listagem de Alunos que necessitam cursar Adaptação
Private aReturn	:= {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR575"
Private cOrder		:= ""
Private cOrder2	:= ""
Private nomeprog	:= "ACAR575"
Private cTamanho	:= "M"
Private cArqTmp	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 RA de ?             ³
//³ mv_par02 RA ate ?    	 	   ³
//³ mv_par03 Curso Vigente de ?  ³
//³ mv_par04 Curso Vigente ate ? ³
//³ mv_par05 Periodo Letivo de ? ³
//³ mv_par06 Periodo Letivo ate ?³
//³ mv_par07 Turma de ?          ³
//³ mv_par08 Turma ate ?         ³
//³ mv_par09 Periodo do Ano de ? ³
//³ mv_par10 Periodo do Ano ate ?³
//³ mv_par11 Ano Letivo de ?     ³
//³ mv_par12 Ano Letivo até ?    ³
//³ mv_par13 Unidade de ?        ³
//³ mv_par14 Unidade até ?       ³
//³ mv_par15 Turno de ?          ³
//³ mv_par16 Turno até ?         ³
//³ mv_par17 Habilitacao de ?    ³
//³ mv_par18 Habilitacao ate ?   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSX1()

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa( { || AcaTrb575() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel575(@lEnd,wnrel,cString) }, Titulo)

TRB->( dbclosearea() )

dbSelectArea("JAH")
RetIndex("JAH")
dbSelectArea("JAF")
RetIndex("JAF")
dbSelectArea("JC7")
RetIndex("JC7")
dbSelectArea("JBE")
RetIndex("JBE")

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB575³ Autor ³ WILKER VALLADARES     ³ Data ³ 13/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	 	 ³ ACAR575                          				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AcaTrb575()
Local cQuery	:= ""
Local lCumpriu := .F.
Local aCampos  := {}
Local cArqTmp  := ""

// :::::: criacao do arquivo temporario
Aadd( aCampos, { "CODCUR" , "C", TamSX3("JAH_CODIGO")[1], 0 } )
Aadd( aCampos, { "AREA"   , "C", TamSX3("JAF_AREA")[1]  , 0 } )
Aadd( aCampos, { "CURPAD" , "C", TamSX3("JAF_COD")[1]   , 0 } )
Aadd( aCampos, { "VERSAO" , "C", TamSX3("JAF_VERSAO")[1], 0 } )
Aadd( aCampos, { "DCURPAD", "C", TamSX3("JAF_DESC")[1]  , 0 } )
Aadd( aCampos, { "NUMRA"  , "C", TamSX3("JBE_NUMRA")[1] , 0 } )
Aadd( aCampos, { "PERLET" , "C", TamSX3("JAR_PERLET")[1], 0 } )
Aadd( aCampos, { "HABILI" , "C", TamSX3("JAR_HABILI")[1], 0 } )
Aadd( aCampos, { "TURMA"  , "C", TamSX3("JBE_TURMA")[1] , 0 } )
Aadd( aCampos, { "DISCIP" , "C", TamSX3("JAE_CODIGO")[1], 0 } )
Aadd( aCampos, { "ANOLET" , "C", TamSX3("JAR_ANOLET")[1], 0 } )
Aadd( aCampos, { "PERANO" , "C", TamSX3("JAR_PERIOD")[1], 0 } )
Aadd( aCampos, { "CARGA"  , "N", TamSX3("JAE_CARGA")[1] , 0 } )
Aadd( aCampos, { "CARGEX" , "N", TamSX3("JAE_CARGEX")[1], 0 } )
Aadd( aCampos, { "UNIDADE", "C", TamSX3("JAH_UNIDAD")[1], 0 } )
Aadd( aCampos, { "PERDIS" , "C", TamSX3("JAR_PERLET")[1], 0 } )
Aadd( aCampos, { "HABDIS" , "C", TamSX3("JAR_HABILI")[1], 0 } )
Aadd( aCampos, { "TURDIS" , "C", TamSX3("JBE_TURMA")[1] , 0 } )

cArqTmp := CriaTrab(aCampos,.T.)
dbUseArea( .T.,, cArqTmp, "TRB_OK", .F., .F. )

IndRegua ( "TRB_OK",cArqTmp,"UNIDADE+AREA+CODCUR+NUMRA",,,STR0006)	// Selecionando Registros TRB...

// query com o range de alunos informados na interface de parametros
cQuery := "SELECT DISTINCT "
cQuery += " JBE.JBE_CODCUR CODCUR, JAF.JAF_AREA AREA, JBE.JBE_NUMRA NUMRA, JBE.JBE_PERLET PERLET, JBE.JBE_HABILI HABILI, JBE.JBE_TURMA TURMA, JBE.JBE_PERIOD PERIOD, JBE.JBE_ANOLET ANOLET, "
cQuery += " JAY.JAY_CODDIS DISCIP, "
cQuery += " JAH.JAH_UNIDAD UNIDADE, JAF.JAF_COD CURPAD, "
cQuery += " JAF.JAF_VERSAO VERSAO,  JAF.JAF_DESC DCURPAD, "
cQuery += " JC7.JC7_PERLET PERDIS, JC7.JC7_HABILI HABDIS, JC7.JC7_TURMA TURDIS "
cQuery += "FROM "  + RetSqlName("JAH") + " JAH, " + RetSqlName("JAF") + " JAF, "  + RetSqlName("JBE") + " JBE, "+ RetSqlName("JAY") + " JAY, " + RetSqlName("JC7") + " JC7 "
cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial( "JBE" ) + "' AND "
cQuery += " JBE.JBE_NUMRA BETWEEN '"  + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += " JBE.JBE_CODCUR BETWEEN '"  + mv_par03 + "' AND '" + mv_par04 + "' AND "
cQuery += " JBE.JBE_PERLET BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
cQuery += " JBE.JBE_HABILI BETWEEN '" + mv_par17 + "' AND '" + mv_par18 + "' AND "
cQuery += " JBE.JBE_TURMA BETWEEN '"  + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += " JBE.JBE_ANOLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND "
cQuery += " JBE.JBE_PERIOD BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND "
cQuery += " JBE.JBE_ATIVO =  '1' AND "
cQuery += " JBE.D_E_L_E_T_ <> '*' AND "

cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND "
cQuery += " JAH.JAH_CODIGO = JBE.JBE_CODCUR AND "
cQuery += " JAH.JAH_UNIDAD BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' AND "
cQuery += " JAH.JAH_TURNO BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' AND "
cQuery += " JAH.D_E_L_E_T_ <> '*' AND "

cQuery += " JAF.JAF_FILIAL = '" + xFilial( "JAF" ) + "' AND "
cQuery += " JAF.JAF_COD = JAH.JAH_CURSO AND "
cQuery += " JAF.JAF_VERSAO = JAH.JAH_VERSAO AND "
cQuery += " JAF.D_E_L_E_T_ <> '*' "

cQuery += "    AND JAY_FILIAL = '"+xFilial("JAY")+"'"
cQuery += "    AND JAY_STATUS = '1'         "
cQuery += "    AND JAY_CURSO  = JAH_CURSO   "
cQuery += "    AND JAY_VERSAO = JAH_VERSAO  "
cQuery += "    AND JAY_PERLET < JBE_PERLET "
cQuery += "    AND JAY.D_E_L_E_T_ <> '*'    "
cQuery += "    AND JAY_CODDIS not in ( SELECT JCO_DISCIP  "
cQuery += "                            FROM "+RetSqlName("JCO")+" JCO "
cQuery += "                             WHERE JCO_FILIAL = '"+xFilial("JCO")+"' "
cQuery += "                               AND JCO_NUMRA  = JBE_NUMRA  "
cQuery += "                               AND JCO_CODCUR = JBE_CODCUR "
cQuery += "                               AND JCO_DISCIP = JAY_CODDIS "
cQuery += "                               AND JCO.D_E_L_E_T_ <> '*' ) "
cQuery += "		AND JC7.JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "     AND JC7.JC7_NUMRA  = JBE.JBE_NUMRA    "
cQuery += "	    AND JC7.JC7_CODCUR = JBE.JBE_CODCUR  "
cQuery += "     AND JC7.JC7_DISCIP = JAY.JAY_CODDIS   " 
cQuery += " 	AND JC7.JC7_SITDIS = '001' AND JC7.JC7_SITUAC = 'A'  "
cQuery += "		AND JC7.JC7_CURDP = '' "
cQuery += "     AND JC7.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY UNIDADE, AREA, CODCUR, NUMRA,PERDIS "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

dbselectarea("JAR")
dbsetorder(1)

While ! TRB->( Eof() )
	
	lCumpriu := ACEquiv( TRB->NUMRA, TRB->DISCIP, .T., .T., .F. )
	
	if !lCumpriu
		
		RecLock( "TRB_OK", .T. )
		
		TRB_OK->AREA    := TRB->AREA
		TRB_OK->CURPAD  := TRB->CURPAD
		TRB_OK->VERSAO  := TRB->VERSAO
		TRB_OK->DCURPAD := TRB->DCURPAD
		TRB_OK->CODCUR  := TRB->CODCUR
		TRB_OK->NUMRA   := TRB->NUMRA
		TRB_OK->DISCIP  := TRB->DISCIP
		TRB_OK->ANOLET  := TRB->ANOLET
		TRB_OK->PERANO  := TRB->PERIOD
		TRB_OK->CARGA   := Posicione("JAE",1,xFilial("JAE")+TRB->DISCIP,"JAE_CARGA")
		TRB_OK->CARGEX  := Posicione("JAE",1,xFilial("JAE")+TRB->DISCIP,"JAE_CARGEX")
		TRB_OK->UNIDADE := TRB->UNIDADE
		TRB_OK->PERLET  := TRB->PERLET
		TRB_OK->HABILI  := TRB->HABILI
		TRB_OK->TURMA   := TRB->TURMA
		TRB_OK->PERDIS  := TRB->PERDIS
		TRB_OK->HABDIS  := TRB->HABDIS
		TRB_OK->TURDIS  := TRB->TURDIS
		
		TRB_OK->( MsUnlock() )
		
	endif
	
	TRB->( dbskip() )
	
End

TRB_OK->( dbgotop() )

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL999³ Autor ³ WILKER VALLADARES     ³ Data ³ 08/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	 	 ³ ACAR520												  	  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcRel575(lEnd,wnrel,cString)
Local cQuebra  := ""
Local cQuebra2 := ""
Local cQuebraCV:= ""
Local cPerLet  := ""
Local cTurma   := ""
Local nTotDis  := 0		// Total de disciplinas por aluno
Local nTotDis2 := 0		// Total de disciplinas por area
Local nTotDis3 := 0		// Total geral de disciplinas
Local nTotDisCV:= 0		// Total de disciplinas por curso vigente
Local nCarga   := 0
Local CbCont   := 0
Local lAcaLogo := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li		:= 80
m_pag	:= 1
cbTxt	:= Space(10)
cbCont:= 00

/*        1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Série Disciplina                                                 Ano/Periodo   C.H.
99  xxxxxxxxxxxxxxx - xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   9999/99      9.999
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->(dbSetOrder(1))

dbSelectArea("TRB_OK")
dbGoTop()
SetRegua(LastRec())

cQuebraCV := TRB_OK->( UNIDADE + AREA + CODCUR )
cQuebra   := TRB_OK->( UNIDADE + AREA )
cQuebra2  := TRB_OK->NUMRA


if Empty( TRB_OK->CODCUR )
	
	@Prow()+1,001 PSAY STR0038 
	
else
	
	While ! TRB_OK-> ( Eof() )
		IncRegua()
		
		If ( lEnd )
			@Prow()+1,001 PSAY STR0019 //"CANCELADO PELO OPERADOR"
			Exit
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cabec1 := PadR( STR0018 + Posicione("JA3",1,xFilial("JA3")+TRB_OK->UNIDADE,"JA3_DESLOC"), 40 ) + Space(5) + STR0020 + TRB_OK->CURPAD + "/" + TRB_OK->VERSAO + " - " + TRB_OK->DCURPAD
		cabec2 := PadR( STR0016 + TRB_OK->AREA + " - " + AllTrim(Posicione( "JAG", 1, xFilial("JAG") + TRB_OK->AREA  , "JAG_DESC" )), 40 ) +Space(5)+STR0017 + TRB_OK->CODCUR + " - " + Posicione( "JAH", 1, xFilial("JAH") + TRB_OK->CODCUR, "JAH_DESC" )
		
		If lAcaLogo
			Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB_OK->UNIDADE))
		Else
			Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		
		li := 9
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por Unidade e Area.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While TRB_OK->(UNIDADE + AREA ) == cQuebra .And. !Eof()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quebra por Unidade, Area e Curso Vigente.                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While TRB_OK->(UNIDADE + AREA + CODCUR) == cQuebraCV .And. !Eof()
				li++
				@ li,000 PSAY TRB_OK->NUMRA
				@ li,017 PSAY SubStr(Posicione( "JA2", 1, xFilial("JA2")+TRB_OK->NUMRA, "JA2_NOME"),1,43)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao da Serie e Turma do Aluno.                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cPerLet	:= TRB_OK->PERLET
				cHabili := TRB_OK->HABILI
				cTurma	:= TRB_OK->TURMA
				
				@ li,065 PSAY STR0012 + cPerLet + " " + cHabili + " " + cTurma
				li++
				
				@ li,000 PSAY __PrtThinLine()
				li++
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao da Serie e da Disciplina.                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				// Serie     Disciplina                                        Ano/Periodo  Curso DP                                   Período DP   Turma DP   Discip. DP                             Ano/Período DP   C.H.
				@ li,000 PSAY STR0011
				li++
				
				@ li,000 PSAY __PrtThinLine()
				li++
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Quebra por Unidade, Area, Curso Vigente e RA.                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				While TRB_OK->(UNIDADE + AREA + CODCUR) == cQuebraCV .And. TRB_OK->NUMRA == cQuebra2 .And. !Eof()
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Impressao do cabecalho.                                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If li > 55
						cabec1 := PadR( STR0018 + Posicione("JA3",1,xFilial("JA3")+TRB_OK->UNIDADE,"JA3_DESLOC"), 40 ) + Space(5) + STR0020 + TRB_OK->CURPAD + "/" + TRB_OK->VERSAO + " - " + TRB_OK->DCURPAD
						cabec2 := PadR( STR0016 + TRB_OK->AREA + " - " + AllTrim(Posicione( "JAG", 1, xFilial("JAG") + TRB_OK->AREA  , "JAG_DESC" )), 40 ) +Space(5)+STR0017 + TRB_OK->CODCUR + " - " + Posicione( "JAH", 1, xFilial("JAH") + TRB_OK->CODCUR, "JAH_DESC" )
						
						If lAcaLogo
							Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB_OK->UNIDADE))
						Else
							Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
						EndIf
						
						li := 10
					EndIf
					
					@ li,000 PSAY TRB_OK->PERDIS+"/"+TRB_OK->HABDIS
					@ li,010 PSAY RTrim(TRB_OK->DISCIP) + " - " + Substr(Posicione( "JAE", 1, xFilial( "JAE" ) + TRB_OK->DISCIP, "JAE_DESC" ),1,40)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pega o Ano e Periodo da disciplina reprovada.                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If JBE->(dbSeek(xFilial("JBE")+ TRB_OK->NUMRA + TRB_OK->CODCUR + TRB_OK->PERDIS + TRB_OK->HABDIS + TRB_OK->TURDIS))
						@ li,065 PSAY JBE->JBE_ANOLET + "/" + JBE->JBE_PERIOD
					EndIf
					
					nCarga := Iif(TRB_OK->CARGEX > TRB_OK->CARGA,TRB_OK->CARGEX,TRB_OK->CARGA)
					
					@ li,076 PSAY nCarga Picture "@E 9,999"
					li++
					
					nTotDis++		// Atualiza total de disciplinas por aluno
					nTotDis2++		// Atualiza total de disciplinas por area
					nTotDis3++		// Atualiza total geral de disciplinas
					nTotDisCV++		// Atualiza total de disciplinas por curso vigente
					
					dbSelectArea("TRB_OK")
					dbSkip()
				EndDo  // Quebra por Unidade, Area, Curso Vigente e RA
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Total de disciplinas por aluno.                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nTotDis > 0
					@ li,000 PSAY __PrtThinLine()
					li++
					
					@ li,000 PSAY STR0013 + Transform( nTotDis, "999999" )
					li++
					
					nTotDis := 0
				EndIf
				
				cQuebra2 := TRB_OK->NUMRA
				
				dbSelectArea("TRB_OK")
			EndDo  // Quebra por Unidade, Area e Curso Vigente
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Total de disciplinas por Curso Vigente.                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ li,000 PSAY __PrtThinLine()
			li++
			
			@ li,000 PSAY STR0021 + Transform( nTotDisCV, "999999" )
			li++
			
			nTotDisCV := 0
			cQuebraCV := TRB_OK->( UNIDADE + AREA + CODCUR )
			
			dbSelectArea("TRB_OK")
		EndDo  // Quebra por Unidade e Area
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Total de disciplinas por Area.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ li,000 PSAY __PrtThinLine()
		li++
		
		@ li,000 PSAY STR0014 + Transform( nTotDis2, "999999" )
		li++
		
		@ li,000 PSAY __PrtThinLine()
		li++
		
		nTotDis2 := 0
		cQuebra  := TRB_OK->( UNIDADE + AREA )
		
		dbSelectArea("TRB_OK")
	EndDo
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total geral de disciplinas.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ li,000 PSAY STR0015 + Transform( nTotDis3, "999999" )
li++
@ li,000 PSAY __PrtThinLine()

If Li != 80
	roda(CbCont,cbtxt,cTamanho)
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB_OK->( dbCloseArea() )

Return(Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX1 º Autor ³ Wilker Valladares º Data ³  09/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Inclui os parametros no relatorio                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
Local nTam:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³inserir o parametro numero do ra no grupo de perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// RA DE ->   
SX1->( DbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"01" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "01"
	SX1->X1_PERGUNT 		:= STR0022
	SX1->X1_VARIAVL     	:= "mv_ch1"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JA2_NUMRA")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par01"
	SX1->X1_F3				:= "JA2"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JA2_NUMRA")[1])
	
	SX1->( msUnlock() )
endif

// RA ATE ->
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"02" ) )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "02"
	SX1->X1_PERGUNT 		:= STR0023
	SX1->X1_VARIAVL     	:= "mv_ch2"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JA2_NUMRA")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par02"
	SX1->X1_F3				:= "JA2"
	SX1->X1_CNT01        	:= Replicate("z",TamSX3("JA2_NUMRA")[1])
	
	SX1->( msUnlock() )
endif


// CODCUR DE ->
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"03" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "03"
	SX1->X1_PERGUNT 		:= STR0024
	SX1->X1_VARIAVL     	:= "mv_ch3"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JC7_CODCUR")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par03"
	SX1->X1_F3				:= "JAH"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JC7_CODCUR")[1])
	
	SX1->( msUnlock() )
endif

// CODCUR ATE ->
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"04" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "04"
	SX1->X1_PERGUNT 		:= STR0025
	SX1->X1_VARIAVL     	:= "mv_ch4"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JC7_CODCUR")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par04"
	SX1->X1_F3				:= "JAH"
	SX1->X1_CNT01       	:= Replicate("z",TamSX3("JC7_CODCUR")[1])
	
	SX1->( msUnlock() )
endif

// PERLET DE ->
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"05" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "05"
	SX1->X1_PERGUNT 		:= STR0026
	SX1->X1_VARIAVL     	:= "mv_ch5"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JC7_PERLET")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par05"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JC7_PERLET")[1])
	
	SX1->( msUnlock() )
endif

// PERLET ATE ->
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"06" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "06"
	SX1->X1_PERGUNT 		:= STR0027
	SX1->X1_VARIAVL     	:= "mv_ch6"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JC7_PERLET")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par06"
	SX1->X1_CNT01        	:= Replicate("z",TamSX3("JC7_PERLET")[1])
	
	SX1->( msUnlock() )
endif

// TURMA DE
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"07" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "07"
	SX1->X1_PERGUNT 		:= STR0028
	SX1->X1_VARIAVL     	:= "mv_ch7"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JC7_TURMA")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par07"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JC7_TURMA")[1])
	
	SX1->( msUnlock() )
endif


// TURMA ATÉ
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"08" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "08"
	SX1->X1_PERGUNT 		:= STR0029
	SX1->X1_VARIAVL     	:= "mv_ch8"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JC7_TURMA")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par08"
	SX1->X1_CNT01        	:= Replicate("z",TamSX3("JC7_TURMA")[1])
	
	SX1->( msUnlock() )
endif

// PERIODO DO ANO DE
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"09" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "09"
	SX1->X1_PERGUNT 		:= STR0030
	SX1->X1_VARIAVL     	:= "mv_ch9"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JBE_PERIOD")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par09"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JBE_PERIOD")[1])
	
	SX1->( msUnlock() )
endif

// PERIODO DO ANO PARA
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"10" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "10"
	SX1->X1_PERGUNT 		:= STR0031
	SX1->X1_VARIAVL     	:= "mv_cha"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JBE_PERIOD")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par10"
	SX1->X1_CNT01        	:= Replicate("z",TamSX3("JBE_PERIOD")[1])
	
	SX1->( msUnlock() )
endif

// ANOLET DE
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"11" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "11"
	SX1->X1_PERGUNT 		:= STR0032
	SX1->X1_VARIAVL     	:= "mv_chb"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JBE_ANOLET")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par11"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JBE_ANOLET")[1])
	
	SX1->( msUnlock() )
endif

// ANOLET PARA
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"12" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "12"
	SX1->X1_PERGUNT 		:= STR0033
	SX1->X1_VARIAVL     	:= "mv_chc"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JBE_ANOLET")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par12"
	SX1->X1_CNT01        	:= Replicate("z",TamSX3("JBE_ANOLET")[1])
	
	SX1->( msUnlock() )
endif

// UNIDADE DE
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"13" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "13"
	SX1->X1_PERGUNT 		:= STR0034
	SX1->X1_VARIAVL     	:= "mv_chd"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JA3_CODLOC")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par13"
	SX1->X1_F3				:= "JA3"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JA3_CODLOC")[1])
	
	SX1->( msUnlock() )
endif

// UNIDADE para
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"14" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "14"
	SX1->X1_PERGUNT 		:= STR0035
	SX1->X1_VARIAVL     	:= "mv_che"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JA3_CODLOC")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par14"
	SX1->X1_F3				:= "JA3"
	SX1->X1_CNT01        	:= Replicate("z",TamSX3("JA3_CODLOC")[1])
	
	SX1->( msUnlock() )
endif

// TURNO DE
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"15" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "15"
	SX1->X1_PERGUNT 		:= STR0036
	SX1->X1_VARIAVL     	:= "mv_chf"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JAH_TURNO")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par15"
	SX1->X1_F3				:= "F5"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JAH_TURNO")[1])
	
	SX1->( msUnlock() )
endif

// TURNO ATE
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"16" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "16"
	SX1->X1_PERGUNT 		:= STR0037
	SX1->X1_VARIAVL     	:= "mv_chg"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JAH_TURNO")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par16"
	SX1->X1_F3				:= "F5"
	SX1->X1_CNT01        	:= Replicate("z",TamSX3("JAH_TURNO")[1])
	
	SX1->( msUnlock() )
endif


// HABILITACAO DE
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"17" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "17"
	SX1->X1_PERGUNT 		:= STR0039
	SX1->X1_VARIAVL     	:= "mv_chh"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JC7_HABILI")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par17"
	SX1->X1_F3				:= "JDK"
	SX1->X1_CNT01        	:= Replicate(" ",TamSX3("JC7_HABILI")[1])
	
	SX1->( msUnlock() )
endif

// HABILITACAO ATE
if SX1->( ! dbSeek( Padr("ACR575",nTam)+"18" )  )
	RecLock( "SX1", .T. )
	SX1->X1_GRUPO   		:= "ACR575"
	SX1->X1_ORDEM   		:= "18"
	SX1->X1_PERGUNT 		:= STR0039
	SX1->X1_VARIAVL     	:= "mv_chi"
	SX1->X1_TIPO        	:= "C"
	SX1->X1_TAMANHO  		:= TamSX3("JC7_HABILI")[1]
	SX1->X1_GSC	        	:= "G"
	SX1->X1_VAR01			:= "mv_par18"
	SX1->X1_F3				:= "JDK"
	SX1->X1_CNT01        	:= Replicate("z",TamSX3("JC7_HABILI")[1])
	
	SX1->( msUnlock() )
endif

Return
