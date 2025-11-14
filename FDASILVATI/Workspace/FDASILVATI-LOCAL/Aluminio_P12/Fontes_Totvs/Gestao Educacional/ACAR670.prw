#Include "Acar670.ch" 
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR670	³ Autor ³ Marco Aurelio         ³ Data ³ 22/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relacao de alunos sem notas                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR670()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio		        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cString   := "JAR"
Local aOrd	    := {}
Local titulo	 := STR0001 //	"Relatorio de Alunos sem Notas 1º GQ e 2º GQ - "
Local cDesc1	 := STR0002 //	"Emite listagem de alunos sem notas no 1º GQ e 2º GQ conforme "
Local cDesc2	 := STR0003 //	"parametros informados"
Local cDesc3    := ""
Local cTamanho  := "M"

Private cArqTmp  := ""
Private aReturn  := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg    := "ACR670"
Private wnrel	  := "ACAR670"
Private nomeprog := "ACAR670"			
Private nLastKey := 0
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  // Area de                                         ³
//³ mv_par02  // Area ate                                        ³
//³ mv_par03  // Curso Padrao de                                 ³
//³ mv_par04  // Curso Padrao ate                                ³
//³ mv_par05  // Ano	Letivo de                                   ³
//³ mv_par06  // Ano Letivo ate                                  ³
//³ mv_par07  // Periodo do Ano de                               ³
//³ mv_par08  // Periodo do Ano ate                              ³
//³ mv_par09  // Turma de                                        ³          
//³ mv_par10  // Turma ate                                       ³
//³ mv_par11  // Unidade de                                      ³
//³ mv_par12  // Unidade ate                                     ³
//³ mv_par13  // Periodo Letivo de                               ³
//³ mv_par14  // Periodo Letivo ate                              ³
//³ mv_par15  // Turno de                                        ³
//³ mv_par16  // Turno ate                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Processa({||A670GeraTrb() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|ProcRel670(@lEnd,titulo,wnRel,cTamanho)})

Return
       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A670GeraTrb³ Autor ³ Marco Aurelio        ³ Data ³ 18/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera arquivo TRB conforme parametros informados            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A670GeraTrb()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaesp                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A670GeraTrb()
Local aAlunos  := {}
Local aCampos  := {}
Local cArqTmp  := ""
Local cQuery   := ""

Aadd(aCampos, { "CODLOC" , "C", TamSX3("JA5_CODLOC")[1], 0 })
Aadd(aCampos, { "CODCUR" , "C", TamSX3("JAH_CODIGO")[1], 0 })
Aadd(aCampos, { "PERLET" , "C", TamSX3("JAR_PERLET")[1], 0 })
Aadd(aCampos, { "HABILI" , "C", TamSX3("JAR_HABILI")[1], 0 })
Aadd(aCampos, { "TURMA"  , "C", TamSX3("JBO_TURMA")[1] , 0 })
Aadd(aCampos, { "CODAREA", "C", TamSX3("JAG_CODIGO")[1], 0 })
Aadd(aCampos, { "TOTALU" , "N", 6                      , 0 })
Aadd(aCampos, { "CURPAD" , "C", TamSX3("JAF_COD")[1]   , 0 })
Aadd(aCampos, { "VERSAO" , "C", TamSX3("JAF_VERSAO")[1], 0 })
Aadd(aCampos, { "DCURPAD", "C", TamSX3("JAF_DESC")[1]  , 0 })

cArqTmp := CriaTrab(aCampos,.T.)
	
dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )                               
	
IndRegua ("TRB",cArqTmp,"CODLOC+CODAREA+CURPAD+VERSAO+CODCUR+PERLET+HABILI+TURMA")

cQuery := "SELECT JBO.JBO_CODLOC CODLOC, JAR.JAR_CODCUR CODCUR,JAR.JAR_PERLET PERLET,JAR.JAR_HABILI HABILI,JBS.JBS_TURMA TURMA,JAF.JAF_AREA AREA,JBS.JBS_NUMRA NUMRA,JAF.JAF_COD CURPAD,JAF.JAF_VERSAO VERSAO,JAF.JAF_DESC DCURPAD "
cQuery += "FROM " +	RetSQLName("JAR")+" JAR," +;	// Curso Vigente x Periodo Letivo
							RetSQLName("JBS")+" JBS," +;	// Itens de Notas de Alunos
							RetSQLName("JAH")+" JAH," +;	// Curso Vigente - Header
							RetSQLName("JAF")+" JAF," +;	// Curso Padrao - Header
							RetSQLName("JBQ")+" JBQ," +;	// Curso Vigente X Avaliacoes
							RetSQLName("JBO")+" JBO " 		// Curso Vigente x Salas
cQuery += "WHERE JAR.JAR_FILIAL = '" + xFilial( "JAR" ) + "' and "
cQuery += 		"JBS.JBS_FILIAL = '" + xFilial( "JBS" ) + "' and "
cQuery += 		"JAH.JAH_FILIAL = '" + xFilial( "JAH" ) + "' and "
cQuery += 		"JAF.JAF_FILIAL = '" + xFilial( "JAF" ) + "' and "
cQuery += 		"JBQ.JBQ_FILIAL = '" + xFilial( "JBQ" ) + "' and "
cQuery += 		"JBO.JBO_FILIAL = '" + xFilial( "JBO" ) + "' and "

cQuery += "JAF.JAF_COD between '" + mv_par03 + "' and '" + mv_par04 + "' and "
cQuery += "JAR.JAR_ANOLET between '" + mv_par05 + "' and '" + mv_par06 + "' and "
cQuery += "JAR.JAR_PERIOD between '" + mv_par07 + "' and '" + mv_par08 + "' and "
cQuery += "JAR.JAR_PERLET between '" + mv_par13 + "' and '" + mv_par14 + "' and "
cQuery += "JAR.JAR_CODCUR = JAH.JAH_CODIGO and "
cQuery += "JAR.JAR_CODCUR = JBS.JBS_CODCUR and "
cQuery += "JAR.JAR_PERLET = JBS.JBS_PERLET and "
cQuery += "JAR.JAR_HABILI = JBS.JBS_HABILI and "
cQuery += "JAR.JAR_CODCUR = JBO.JBO_CODCUR and "
cQuery += "JAR.JAR_PERLET = JBO.JBO_PERLET and "
cQuery += "JAR.JAR_HABILI = JBO.JBO_HABILI and "
cQuery += "JAR.JAR_CODCUR = JBQ.JBQ_CODCUR and "
cQuery += "JAR.JAR_PERLET = JBQ.JBQ_PERLET and "
cQuery += "JAR.JAR_HABILI = JBQ.JBQ_HABILI and "
cQuery += "JBS.JBS_CODAVA = JBQ.JBQ_CODAVA and "
cQuery += "JBQ.JBQ_TIPO <> '2' and " // 2=Exame
cQuery += "JAH.JAH_CURSO  = JAF.JAF_COD and "
cQuery += "JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
cQuery += "JAH.JAH_TURNO between '" + mv_par15 + "' and '" + mv_par16 + "' and "
cQuery += "JAF.JAF_AREA between '" + mv_par01 + "' and '" + mv_par02 + "' and "
cQuery += "JBS.JBS_NOTA = 0 and JBS.JBS_COMPAR = '2' and "   // 2-Nao compareceu
cQuery += "JBO.JBO_CODLOC between '" + mv_par11 + "' and '" + mv_par12 + "' and "
cQuery += "JBS.JBS_TURMA  between '" + mv_par09 + "' and '" + mv_par10 + "' and "
cQuery += "JAR.D_E_L_E_T_ <> '*' and "
cQuery += "JBS.D_E_L_E_T_ <> '*' and "
cQuery += "JAH.D_E_L_E_T_ <> '*' and "
cQuery += "JAF.D_E_L_E_T_ <> '*' and "
cQuery += "JBQ.D_E_L_E_T_ <> '*' and "
cQuery += "JBO.D_E_L_E_T_ <> '*'"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

dbSelectArea ("SQL")  
dbGoTop()

While SQL->(!Eof())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera somente uma ocorrencia por aluno e curso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aScan( aAlunos, SQL->(CODCUR+PERLET+HABILI+TURMA+NUMRA) ) == 0
             
		AAdd( aAlunos, SQL->(CODCUR+PERLET+HABILI+TURMA+NUMRA))

		If TRB->(dbSeek(SQL->(CODLOC+AREA+CURPAD+VERSAO+CODCUR+PERLET+HABILI+TURMA+NUMRA)))
			RecLock( "TRB", .F. )
		Else	
			RecLock( "TRB", .T. )
		EndIf
			          
		TRB->CODCUR  := SQL->CODCUR
		TRB->CODLOC  := SQL->CODLOC
		TRB->PERLET  := SQL->PERLET
		TRB->HABILI  := SQL->HABILI
		TRB->TURMA   := SQL->TURMA
		TRB->CODAREA := SQL->AREA
		TRB->CURPAD  := SQL->CURPAD
		TRB->VERSAO  := SQL->VERSAO
		TRB->DCURPAD := SQL->DCURPAD
		TRB->TOTALU  += 1

		MsUnlock()
		
	EndIf	

	SQL->(dbSkip())

Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o Arquivo tempor rio criado pela Query.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SQL->(dbCloseArea())

Return        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ProcRel670³ Autor ³ Marco Aurelio         ³ Data ³ 22/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina para impressao da listagem                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ProcRel670()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaesp                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcRel670(lEnd,titulo,wnRel,cTamanho)

Local nTTCurso     := 0   // Total de Alunos por Curso sem notas
Local nTTArea      := 0   // Total de Alunos por Area sem notas
Local nTTLocal     := 0   // Total de Alunos por Local sem notas
Local nTTGeral     := 0   // Total geral de Alunos sem notas
Local cCurso       := ""  // Codigo auxiliar de curso
Local cArea        := ""  // Codigo auxiliar de area
Local cLocal       := ""  // Codigo auxiliar de Local
Local cCursoPadrao := ""
Local lAcaLogo     := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
			
*****	   0   	     1		   2		 3		   4	     5		   6		 7		   8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
*****     CURSO VIGENTE                                                               Serie Turma  TT Alunos
*****     999999999999999  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX                   99    xxx    999999

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())

While !Eof()
	IncRegua()

  	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0013 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf                        

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quebra por local - inicia em uma nova pagina ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cLocal <> TRB->CODLOC
		cLocal := TRB->CODLOC
    	li     := 80
	Endif

  	If li > 55                     
		cabec1 := PadC(AllTrim(Posicione("JA3",1,xFilial("JA3")+TRB->CODLOC,"JA3_DESLOC")),80)
  				            
		If lAcaLogo
	  		Cabec(titulo,cabec1,"",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->CODLOC))
		Else
	  		Cabec(titulo,cabec1,"",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		EndIf

		li := 7
	EndIf

	While (TRB->CODLOC == cLocal) .and. (li <= 55)
		If TRB->CODLOC+TRB->CODAREA # cArea
	    	cArea        := TRB->CODLOC + TRB->CODAREA
	    	cCursoPadrao := TRB->CURPAD + TRB->VERSAO

			li := li + 2
			@ li,000 PSAY STR0008 + Posicione("JAG",1,xFilial("JAG")+ TRB->CODAREA,"JAG_DESC")
			li++
			@ li,000 PSAY OemToAnsi(STR0014) + TRB->CURPAD + "/" + TRB->VERSAO + " - " + TRB->DCURPAD

			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0007
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por Area + Curso Padrao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (TRB->CODLOC+TRB->CODAREA == cArea) .and. (li <= 55)
			cCurso := TRB->CODLOC+TRB->CODAREA+TRB->CURPAD+TRB->VERSAO+TRB->CODCUR

			If TRB->CURPAD+TRB->VERSAO # cCursoPadrao
	   	 	cCursoPadrao := TRB->CURPAD + TRB->VERSAO

				li++
				@ li,000 PSAY OemToAnsi(STR0014) + TRB->CURPAD + "/" + TRB->VERSAO + " - " + TRB->DCURPAD

				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				@ li,000 PSAY STR0007
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
			EndIf	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quebra por Curso ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    	While (TRB->CODLOC+TRB->CODAREA+TRB->CURPAD+TRB->VERSAO+TRB->CODCUR == cCurso) .and. (li <= 55)

				@ li,000 PSAY TRB->CODCUR+"-"+Left(Posicione("JAH",1,xFilial("JAH")+TRB->CODCUR,"JAH_DESC"),50)
//				@ li,017 PSAY Posicione("JAH",1,xFilial("JAH")+TRB->CODCUR,"JAH_DESC")
				@ li,068 PSAY TRB->PERLET
				@ li,073 PSAY TRB->HABILI
				@ li,080 PSAY Left(Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC"), 37)
				@ li,118 PSAY TRB->TURMA
				@ li,125 PSAY Transform(TRB->TOTALU, "@E 999,999")

				li++               
				nTTCurso += TRB->TOTALU
			
				dbSkip()
			Enddo // Quebra curso
			
			If TRB->CODLOC+TRB->CODAREA+TRB->CURPAD+TRB->VERSAO+TRB->CODCUR # cCurso
				@ li,000 PSAY __PrtThinLine()
				li++
				@ li,000 PSAY STR0009+AllTrim(Str(nTTCurso,6)) 
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				
				nTTArea  += nTTCurso
				nTTCurso := 0
			Endif
		Enddo // Quebra area

		If TRB->CODLOC+TRB->CODAREA # cArea
			@ li,000 PSAY STR0010+AllTrim(Str(nTTArea,6)) 
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			
			nTTLocal += nTTArea
			nTTArea  := 0
		Endif
	Enddo // Quebra Local

	If TRB->CODLOC # cLocal
		@ li,000 PSAY STR0011+AllTrim(Str(nTTLocal,6)) 
		li++
		@ li,000 PSAY __PrtThinLine()
		li++

		nTTGeral += nTTLocal
		nTTLocal := 0
	Endif
Enddo 

If nTTGeral > 0

	@ li,000 PSAY STR0012+AllTrim(Str(nTTGeral,6)) 
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
    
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
	TRB->(dbCloseArea())
EndIf

Ferase(cArqTmp+GetDbExtension())
Ferase(cArqTmp+OrdBagExt())

Return Nil
