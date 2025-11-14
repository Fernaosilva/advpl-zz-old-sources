#INCLUDE "acar090.ch" 
#INCLUDE "PROTHEUS.ch"

Static cLocal		:= ""
Static cDloc		:= ""
Static cOpcao		:= ""
Static cProcSel		:= ""
Static cDesProc		:= ""

Static nTotM		:= 0
Static nTotF		:= 0
Static nTotS		:= 0
Static nTotP		:= 0
Static nTotNP		:= 0
Static nTotPNP		:= 0

Static nTotMOpc		:= 0
Static nTotFOpc		:= 0
Static nTotSOpc		:= 0
Static nTotPOpc		:= 0
Static nTotNPOpc	:= 0
Static nTotPNPOpc	:= 0

Static nTotMPS		:= 0
Static nTotFPS		:= 0
Static nTotSPS		:= 0
Static nTotPPS		:= 0
Static nTotNPPS		:= 0
Static nTotPNPPS	:= 0

Static li			:= 80

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR090	³ Autor ³ Priscila Arruda Prado ³ Data ³ 16/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem estatistica dos processos seletivos por   ³±±
±±³          ³ curso, conforme parametros informados.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 	 	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Gustavo Henrique				            ³ Data ³ 26/04/02 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ DATA     ³ BOPS ³Programador³ALTERACAO                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³31/07/02  ³xxxxxx³Fernando S.³Inclusao de Quebra por Processo Seletivo.³±±
±±³06/08/02  ³xxxxxx³Priscila P.³Alteracao dos Totalizadores.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
Function ACAR090()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cArqTmp		:= ""
Private cString		:= "JA1"
Private nLastKey	:= 0
Private m_pag		:= 1
Private wnrel		:= "ACAR090"
Private titulo		:= STR0001
Private aReturn		:= { STR0004, 1,STR0005, 2, 2, 1, "",1 }
Private cPerg		:= "ACAR09"
Private nomeprog	:= "ACAR090"
Private cTamanho	:= "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Local De                                     ³
//³ mv_par02	 // Local Ate                                    ³
//³ mv_par03	 // Processo Seletivo De                         ³
//³ mv_par04	 // Processo Seletivo Ate                        ³
//³ mv_par05	 // Com Treineiros                               ³
//³ mv_par06	 // Pagantes            		                 ³
//³ mv_par07	 // Local Inscricao De                           ³
//³ mv_par08	 // Local Inscricao Ate                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,STR0002,STR0003,"",.F.)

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
Processa({||ACATRB9() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL9(@lEnd,titulo,wnRel,cTamanho)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB9  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 16/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Gustavo Henrique			                ³ Data ³ 26/04/02 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

STATIC FUNCTION ACATRB9()
Local cQuery     := ""
Local cOrder := "JA31.JA3_CODLOC,JAX.JAX_ITEM,JA1.JA1_PROSEL,JAH.JAH_CODIGO,JAH.JAH_TURNO"

cQuery := "SELECT "
cQuery += "JA1.JA1_CODINS  CODIGO , JA1.JA1_SEXO   SEXO, "
cQuery += "JAH.JAH_CODIGO  CURSO  , JAH.JAH_DESC   DESCURSO, "
cQuery += "JA31.JA3_CODLOC LOC    , JA31.JA3_DESLOC DESLOC , "
cQuery += "JA1.JA1_LOCINS  LOCINS , JA32.JA3_DESLOC DLOCINS , "
cQuery += "JAX.JAX_ITEM    OPCAO  , JAH.JAH_TURNO  TURNO , "
cQuery += "JA1.JA1_DESCON DESCON  , JA1.JA1_PROSEL PROSEL , "
cQuery += "JA6.JA6_DESC DPROSEL "

If mv_par05 == 2
	cQuery += "From  "+RetSQLName("JA1")+" JA1, " + RetSQLName("JA3") + " JA31, " + RetSQLName("JA3") + " JA32, " + RetSQLName("JAH")+ " JAH, "+ RetSQLName("JA6")+ " JA6, "+ RetSQLName("JAX")+ " JAX "
	cQuery += " Where JA1.JA1_FILIAL  = '" + xFilial("JA1") +"'and"
	cQuery += " JA31.JA3_FILIAL  = '" + xFilial("JA3") +"'and"
	cQuery += " JA32.JA3_FILIAL  = '" + xFilial("JA3") +"'and"
	cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'and"
	cQuery += " JA6.JA6_FILIAL  = '" + xFilial("JA6") +"'and"
	cQuery += " JA31.JA3_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 + "'"
	cQuery += " and JA32.JA3_CODLOC Between '" + mv_par07+ "' and '" + mv_par08 + "'"
	cQuery += " and JA6.JA6_CODIGO Between '" + mv_par03+ "' and '" + mv_par04+ "'"
	cQuery += " and JA1.JA1_TIPO <> '1'  "
	cQuery += " and JA1.JA1_LOCAL = JA31.JA3_CODLOC "
	cQuery += " and JA1.JA1_LOCINS = JA32.JA3_CODLOC "
	cQuery += " and JA1.JA1_PROSEL = JA6.JA6_CODIGO "
	cQuery += " and JA1.JA1_CODINS = JAX.JAX_CODCAN "
	cQuery += " and JAX.JAX_CODCUR = JAH.JAH_CODIGO "
	
	If mv_par06 == 1
		cQuery += " and JA1_DESCON < 100"
	EndIf
	
	If mv_par06 == 2
		cQuery += " and JA1_DESCON = 100"
	EndIf
	
	cQuery += " and JA1.D_E_L_E_T_ <> '*' "
	cQuery += " and JA31.D_E_L_E_T_ <> '*' "
	cQuery += " and JA32.D_E_L_E_T_ <> '*' "
	cQuery += " and JAH.D_E_L_E_T_ <> '*' "
	cQuery += " and JA6.D_E_L_E_T_ <> '*' "
	
	cQuery += "GROUP BY "
	cQuery += "JA1.JA1_CODINS  , JA1.JA1_SEXO   , "
	cQuery += "JAH.JAH_CODIGO  , JAH.JAH_DESC   , "
	cQuery += "JA31.JA3_CODLOC , JA31.JA3_DESLOC , "
	cQuery += "JA1.JA1_LOCINS , JA32.JA3_DESLOC , "
	cQuery += "JAX.JAX_ITEM    , JAH.JAH_TURNO  , "
	cQuery += "JA1.JA1_DESCON , JA1.JA1_PROSEL , "
	cQuery += "JA6.JA6_DESC "
	
	cQuery += " Order by "+ cOrder
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
Else
	cQuery += "From  "+RetSQLName("JA1")+" JA1, " + RetSQLName("JA3") + " JA31, " + RetSQLName("JA3") + " JA32, "  + RetSQLName("JAH")+ " JAH, "+ RetSQLName("JA6")+ " JA6, " + RetSQLName("JAX")+ " JAX "
	cQuery += " Where JA1.JA1_FILIAL  = '" + xFilial("JA1") +"'and"
	cQuery += " JA31.JA3_FILIAL  = '" + xFilial("JA3") +"'and"
	cQuery += " JA32.JA3_FILIAL  = '" + xFilial("JA3") +"'and"
	cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'and"
	cQuery += " JA6.JA6_FILIAL  = '" + xFilial("JA6") +"'and"
	cQuery += " JA31.JA3_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 + "'"
	cQuery += " and JA32.JA3_CODLOC Between '" + mv_par07+ "' and '" + mv_par08 + "'"
	cQuery += " and JA6.JA6_CODIGO Between '" + mv_par03+ "' and '" + mv_par04 + "'"
	cQuery += " and JA1.JA1_LOCAL = JA31.JA3_CODLOC "
	cQuery += " and JA1.JA1_LOCINS = JA32.JA3_CODLOC "
	cQuery += " and JA1.JA1_PROSEL = JA6.JA6_CODIGO "
	cQuery += " and JA1.JA1_CODINS = JAX.JAX_CODCAN "
	cQuery += " and JAX.JAX_CODCUR = JAH.JAH_CODIGO "
	
	If mv_par06 == 1
		cQuery += " and JA1_DESCON < 100"
	EndIf
	
	If mv_par06 == 2
		cQuery += " and JA1_DESCON = 100"
	EndIf
	
	cQuery += " and JA1.D_E_L_E_T_ <> '*' "
	cQuery += " and JA31.D_E_L_E_T_ <> '*' "
	cQuery += " and JA32.D_E_L_E_T_ <> '*' "
	cQuery += " and JAH.D_E_L_E_T_ <> '*' "
	cQuery += " and JA6.D_E_L_E_T_ <> '*' "
	
	cQuery += "GROUP BY "
	cQuery += "JA1.JA1_CODINS  , JA1.JA1_SEXO    , "
	cQuery += "JAH.JAH_CODIGO  , JAH.JAH_DESC    , "
	cQuery += "JA31.JA3_CODLOC , JA31.JA3_DESLOC , "
	cQuery += "JA1.JA1_LOCINS  , JA32.JA3_DESLOC , "
	cQuery += "JAX.JAX_ITEM    , JAH.JAH_TURNO   , "
	cQuery += "JA1.JA1_DESCON  , JA1.JA1_PROSEL  , "
	cQuery += "JA6.JA6_DESC "
	
	cQuery += " Order by "+ cOrder
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PROCREL9	³ Autor ³ Priscila Arruda Prado ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO								                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION PROCREL9(lEnd,titulo,wnRel,cTamanho)

Local cCurso    := ""
Local cDescurso := ""
Local cTurno    := ""

Local nMasc     := 0
Local nFem      := 0
Local nSexTot   := 0
Local nPag      := 0
Local nNPag     := 0
Local nPagTot	:= 0

Local nTotMG	:= 0
Local nTotFG	:= 0
Local nTotSG	:= 0
Local nTotPG	:= 0
Local nTotNPG	:= 0
Local nTotPNPG	:= 0

Local cabec1	:= ""
Local cabec2	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

// Variaveis para quebra
cOpcao   := TRB->OPCAO
cLocal   := TRB->LOC
cDLoc    := TRB->DESLOC
cProcSel := TRB->PROSEL
cDesProc := TRB->DPROSEL

cCurso   := TRB->CURSO
cTurno   := Tabela("F5",TRB->TURNO,.F.)

While !Eof()
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0020 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cOpcao <> TRB->OPCAO .or. cLocal <> TRB->LOC .or. cProcSel <> TRB->PROSEL
		
		If cProcSel <> TRB->PROSEL .or. cLocal <> TRB->LOC .or. cOpcao <> TRB->OPCAO
			
			ACR90SUBT()
			
		EndIf
		
		cabec1 := STR0017 + TRB->LOCINS + " - " + TRB->DLOCINS		// Local Inscricao :
		cabec2 := STR0011 + TRB->LOC + " - " + TRB->DESLOC + Space(5) + STR0015 + TRB->OPCAO    	// Local e Opção de curso
		Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		li := 9
		
		cOpcao    := TRB->OPCAO
		cLocal    := TRB->LOC
		cDLoc     := TRB->DESLOC
		cCurso    := TRB->CURSO
		cProcSel  := TRB->PROSEL
		cDesProc  := TRB->DPROSEL
		cDescurso := TRB->DESCURSO
		cTurno    := Tabela("F5",TRB->TURNO,.F.) //TRB->TURNO
		
		@ li,000 PSAY STR0019 + cProcSel + " - " + cDesProc //TRB->DPROSEL
		li++
		@ li,075 PSAY STR0009
		li+=2
		@ li,000 PSAY STR0010
		li++
		@ li,000 PSAY __PrtFatLine()
		li++
	Endif
	
	cOpcao    := TRB->OPCAO
	cLocal    := TRB->LOC
	cDLoc     := TRB->DESLOC
	cCurso    := TRB->CURSO
	cProcSel  := TRB->PROSEL
	cDesProc  := TRB->DPROSEL
	cDescurso := TRB->DESCURSO
	cTurno    := Tabela("F5",TRB->TURNO,.F.) //TRB->TURNO
	
	While TRB->(! EoF() .and. cLocal == TRB->LOC .and. cOpcao == TRB->OPCAO .and. cCurso == TRB->CURSO .and. cProcSel == TRB->PROSEL )
		
		If TRB->SEXO == "2"
			nFem ++
		Else
			nMasc ++
		Endif
		
		If TRB->DESCON = 100
			nNPag ++
		Else
			nPag ++
		EndIf
		
		TRB->(DbSkip())
		
	Enddo
	
	nSexTot := nFem + nMasc
	nPagTot := nPag + nNPag
	
	@ li,000 PSAY PADR(cDescurso,40)
	@ li,041 PSAY PADR(cTurno,40)
	@ li,082 PSAY nMasc   Picture "99999"
	@ li,090 PSAY nFem    Picture "99999"
	@ li,098 PSAY nSexTot Picture "99999"
	@ li,106 PSAY nPag    Picture "99999"
	@ li,114 PSAY nNPag   Picture "99999"
	@ li,122 PSAY nPagTot Picture "99999"
	
	li ++
	
	nTotMPS		+= nMasc
	nTotFPS		+= nFem
	nTotSPS		+= nSexTot
	nTotPPS		+= nPag
	nTotNPPS	+= nNPag
	nTotPNPPS	+= nPagTot
	
	nTotMOpc	+= nMasc
	nTotFOpc	+= nFem
	nTotSOpc	+= nSexTot
	nTotPOpc	+= nPag
	nTotNPOpc	+= nNPag
	nTotPNPOpc	+= nPagTot
	
	nTotM		+= nMasc
	nTotF		+= nFem
	nTotS		+= nSexTot
	nTotP		+= nPag
	nTotNP		+= nNPag
	nTotPNP		+= nPagTot
	
	nTotMG		+= nMasc
	nTotFG		+= nFem
	nTotSG		+= nSexTot
	nTotPG		+= nPag
	nTotNPG		+= nNPag
	nTotPNPG	+= nPagTot
	
	nMasc		:= 0
	nFem		:= 0
	nSexTot		:= 0
	nPag		:= 0
	nNPag		:= 0
	nPagTot		:= 0
	
Enddo

If nTotPNPG > 0
	
	ACR90SUBT()
	
	//Total Geral
	
	li++
	@ li,000 PSAY STR0013
	@ li,080 PSAY nTotMG   Picture "9999999"
	@ li,088 PSAY nTotFG   Picture "9999999"
	@ li,096 PSAY nTotSG   Picture "9999999"
	@ li,104 PSAY nTotPG   Picture "9999999"
	@ li,112 PSAY nTotNPG  Picture "9999999"
	@ li,120 PSAY nTotPNPG Picture "9999999"
	li++
	@ li,000 PSAY __PrtThinLine()
	
	roda(0,Space(10),cTamanho)
EndIf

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
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ACR90SUBT ºAutor  ³Edney Souza         º Data ³  12/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime os subtotais do relatorio                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacionao - ACAR090 - Estat. Proc.Sel. por Curso  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ACR90SUBT()

If cProcSel <> TRB->PROSEL .or. cLocal <> TRB->LOC .or. cOpcao <> TRB->OPCAO
	
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0016
	@ li,017 PSAY cOpcao
	@ li,082 PSAY nTotMOpc   Picture "99999"
	@ li,090 PSAY nTotFOpc   Picture "99999"
	@ li,098 PSAY nTotSOpc   Picture "99999"
	@ li,106 PSAY nTotPOpc   Picture "99999"
	@ li,114 PSAY nTotNPOpc  Picture "99999"
	@ li,122 PSAY nTotPNPOpc Picture "99999"
	li++
	@ li,000 PSAY __PrtThinLine()
	
	nTotMOpc   := 0
	nTotFOpc   := 0
	nTotSOpc   := 0
	nTotPOpc   := 0
	nTotNPOpc  := 0
	nTotPNPOpc := 0
	
EndIf

If cProcSel <> TRB->PROSEL
	
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0018	// "Total do processo seletivo : "
	@ li,033 PSAY cProcSel + " - " + cDesProc //TRB->DPROSEL
	@ li,082 PSAY nTotMPS   Picture "99999"
	@ li,090 PSAY nTotFPS   Picture "99999"
	@ li,098 PSAY nTotSPS   Picture "99999"
	@ li,106 PSAY nTotPPS   Picture "99999"
	@ li,114 PSAY nTotNPPS  Picture "99999"
	@ li,122 PSAY nTotPNPPS Picture "99999"
	li++
	@ li,000 PSAY __PrtThinLine()
	
	nTotMPS	  := 0
	nTotFPS	  := 0
	nTotSPS	  := 0
	nTotPPS	  := 0
	nTotNPPS   := 0
	nTotPNPPS  := 0
	
EndIf

If cLocal <> TRB->LOC
	
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0012
	@ li,017 PSAY cLocal + " - " + cDloc
	@ li,082 PSAY nTotM   Picture "99999"
	@ li,090 PSAY nTotF   Picture "99999"
	@ li,098 PSAY nTotS   Picture "99999"
	@ li,106 PSAY nTotP   Picture "99999"
	@ li,114 PSAY nTotNP  Picture "99999"
	@ li,122 PSAY nTotPNP Picture "99999"
	li++
	@ li,000 PSAY __PrtThinLine()
	
	nTotM	  := 0
	nTotF	  := 0
	nTotS	  := 0
	nTotP	  := 0
	nTotNPs	  := 0
	nTotPNP	  := 0
	
EndIf
Return NIL