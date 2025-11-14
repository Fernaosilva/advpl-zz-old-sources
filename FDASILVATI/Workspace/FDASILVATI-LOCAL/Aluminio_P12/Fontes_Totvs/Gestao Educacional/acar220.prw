#INCLUDE "Acar220.ch"
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR220	³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a grade curricular dos cursos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Priscila Prado³26/10/02³------³Impressao do logo, conforme a unidade   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acar220()

Private lTpHrAula := JAR->( FieldPos("JAR_TIPHOR") ) > 0 //Verifica se existe o campo na base hora aula por periodo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cArqTmp  := ""
cString   := "JAR"
aOrd	  := {}
nLastKey  := 0
m_pag     := 1
wnrel	  := "ACAR220"
titulo	  := STR0001 //"Grade Curricular"
cDesc1	  := STR0002 //"Emite a listagem da grade curricular dos cursos"
cDesc2	  := ""
cDesc3    := ""
aReturn   := {STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
cPerg     := "ACR220"
cOrder    := ""
nomeprog  := "ACAR220"
_cTamanho := "M"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Curso Padrao de ?   ³
//³ mv_par02 Curso Padrao ate ?  ³
//³ mv_par03 Periodo Letivo de ? ³
//³ mv_par04 Periodo Letivo ate? ³
//³ mv_par05 Ano Letivo de ?     ³
//³ mv_par06 Ano Letivo ate ?    ³
//³ mv_par07 Periodo do Ano de ? ³
//³ mv_par08 Periodo do Ano ate ?³
//³ mv_par09 Area de ?           ³
//³ mv_par10 Area ate ?          ³
//³ mv_par11 Unidade de ?        ³
//³ mv_par12 Unidade ate ?       ³
//³ mv_par13 Turno de ?          ³
//³ mv_par14 Turno ate ?         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,_cTamanho)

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
Processa( { || AcaTrb220() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel220(@lEnd,wnrel,cString) }, Titulo)


dbSelectArea("JAF")
RetIndex("JAF")

dbSelectArea("JAH")
RetIndex("JAH")

dbSelectArea("JAR")
RetIndex("JAR")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB220³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico              			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³						                    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AcaTrb220()

Local cQuery := ""                

cOrder := "JAH.JAH_CODIGO, JAY.JAY_PERLET, JAY.JAY_HABILI, JAY.JAY_CODDIS"

cQuery := "SELECT DISTINCT "
cQuery += " JAH.JAH_CODIGO CURSO  , JAY.JAY_CODDIS DISCIP, JAY.JAY_PERLET SERIE , JAY.JAY_HABILI HABILI, JAR.JAR_PERIOD SEMESTRE, "
cQuery += " JAE.JAE_DESC   DDISCIP, JAH.JAH_DESC   DCURSO, JAY.JAY_CARGA  CARGAH, JAR.JAR_ANOLET ANO, "
cQuery += " JAF.JAF_TIPHOR TIPHORA, JAF.JAF_COD    CURPAD, JAF.JAF_VERSAO VERSAO, JAF.JAF_DESC   DCURPAD , JAH.JAH_UNIDAD UNIDAD "
If lTpHrAula
	cQuery += " ,JAR.JAR_TIPHOR TPHRAULA "
EndIf
cQuery += "From  "+RetSQLName("JAY")+" JAY, "  + RetSQLName("JAH")+ " JAH, " +  RetSQLName("JAR")+ " JAR, "
cQuery += + RetSQLName("JAF")+ " JAF, " + RetSQLName("JAE")+ " JAE "

cQuery += " Where JAY.JAY_FILIAL  = '" + xFilial("JAY") +"'and"
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'and"
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'and"
cQuery += " JAE.JAE_FILIAL  = '" + xFilial("JAE") +"'and"
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'and"

cQuery += " JAF.JAF_COD Between '" + mv_par01 + "' and '" + mv_par02 + "'"
cQuery += " and JAY.JAY_CURSO Between '" + mv_par01 + "' and '" + mv_par02 + "'"
cQuery += " and JAH.JAH_CURSO Between '" + mv_par01 + "' and '" + mv_par02 + "'"
cQuery += " and JAF.JAF_AREA Between '" + mv_par09 + "' and '" + mv_par10 + "'"
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD"
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO"
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par11 + "' and '" + mv_par12 + "'"
cQuery += " and JAH.JAH_TURNO Between '" + mv_par13 + "' and '" + mv_par14 + "'"
cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO"
cQuery += " and JAY.JAY_PERLET Between '" + mv_par03 + "' and '" + mv_par04 + "'"
cQuery += " and JAR.JAR_PERLET Between '" + mv_par03 + "' and '" + mv_par04 + "'"
cQuery += " and JAR.JAR_ANOLET Between '" + mv_par05 + "' and '" + mv_par06 + "'"
cQuery += " and JAR.JAR_PERIOD Between '" + mv_par07 + "' and '" + mv_par08 + "'"
cQuery += " and JAY.JAY_CURSO  = JAF.JAF_COD"
cQuery += " and JAY.JAY_VERSAO = JAF.JAF_VERSAO"
cQuery += " and JAY.JAY_CURSO  = JAH.JAH_CURSO"
cQuery += " and JAY.JAY_VERSAO = JAH.JAH_VERSAO"
cQuery += " and JAY.JAY_PERLET = JAR.JAR_PERLET"
cQuery += " and JAY.JAY_HABILI = JAR.JAR_HABILI"
cQuery += " and JAY.JAY_CODDIS = JAE.JAE_CODIGO"

cQuery += " and JAY.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JAE.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"

cQuery += "	Order by "+ cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL220³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio				 			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcRel220(lEnd,wnrel,cString)

Local nTipo	     := 0
Local cCurso     := ""
Local cSerie     := ""
Local cHabilitacao := ""
Local nContCH    := 0     //Acumulador de C.H. por periodo letivo (carga horaria)
Local nTotCH     := 0     //Acumulador de C.H. por curso (carga horaria)
Local nX         := 0     //Variavel auxiliar para exibir o total de C.H. por Periodo letivo
local cTipHora	 := ""
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
cabec1 := " "
cabec2 := " "
cabec3 := " "
*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//           1         2         3         4         5         6         7         8
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890
//   Ano /  Periodo Disciplina                                                 C.H.
// Semestre Letivo
// 9999/99    99    xxxxxxxxxxxxxxx-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  9.999
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())

While !Eof()
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSAY "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If (cCurso <> TRB->CURSO)
		If nX == 1
			li+=2
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,042 PSAY PadL( STR0011+Transform(nContCH, "@E 99,999")+" "+Alltrim(cTipHora), 90 )
			li++
			
			nTotCH += nContCh
			
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,042 PSAY PadL( STR0018+Transform(nTotCH, "@E 99,999")+" "+Alltrim(cTipHora), 90 )
			li++
			@ li,000 PSAY __PrtThinLine()
			nContCH := 0
			nTotCH := 0
			nX      := 0
			
			If lTpHrAula
				If !Empty(TRB->TPHRAULA)
					cTipHora := Iif(TRB->TPHRAULA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"
				Else
					cTipHora := Iif(TRB->TIPHORA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"	
				EndIf	                                                                                    
			Else
				cTipHora := Iif(TRB->TIPHORA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"	
			EndIf
			
			
		Endif
		
		li := 60
	Endif
	
	If li > 55
		If lACALogo
			Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDAD))
		Else
			Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
		Endif
		
		li := 06
		
		If (cCurso <> TRB->CURSO) .Or. cHabilitacao <> TRB->HABILI
			@ li,000 PSAY STR0009 + TRB->CURSO //"CURSO VIGENTE: "
			@ li,031 PSAY STR0025 + Alltrim(TRB->DCURSO) //"Descricao: "
			li++
			@ li,000 PSAY STR0026 + TRB->CURPAD + "/" + TRB->VERSAO //"CURSO PADRAO/VERSAO: "
			@ li,032 PSAY STR0025 + Alltrim(TRB->DCURPAD) //"Descricao: "
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
		Endif
		
		@ li,000 PSAY STR0019  //"  Ano /     Periodo     Disciplina		                    				   				               C.H."
		li++
		@ li,000 PSAY STR0020 //"Semestre    Letivo"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++

		If lTpHrAula
			If !Empty(TRB->TPHRAULA)
				cTipHora := Iif(TRB->TPHRAULA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"
			Else
				cTipHora := Iif(TRB->TIPHORA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"	
			EndIf	                                                                                    
		Else
			cTipHora := Iif(TRB->TIPHORA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"	
		EndIf
		
	Endif
	
	If (cCurso <> TRB->CURSO .Or. cSerie <> TRB->SERIE .Or. cHabilitacao <> TRB->HABILI)
		If nX == 1
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,042 PSAY PadL( STR0011 + Transform(nContCH, "@E 99,999")+" "+Alltrim(cTipHora), 90 )
			li++
			@ li,000 PSAY __PrtThinLine()
			
			li+=1
			nTotCH += nContCh
			nContCH := 0
			If lTpHrAula
				If !Empty(TRB->TPHRAULA)
					cTipHora := Iif(TRB->TPHRAULA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"
				Else
					cTipHora := Iif(TRB->TIPHORA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"	
				EndIf	                                                                                    
			Else
				cTipHora := Iif(TRB->TIPHORA == '1', STR0023, STR0024) //"Hora Aula"###"Hora Relogio"	
			EndIf
			
		Endif
		
		cCurso  := TRB->CURSO
		cSerie  := TRB->SERIE
		cHabilitacao := TRB->HABILI
	Endif
	
	If !Empty(TRB->HABILI)
		@ li,000 PSAY STR0027 + TRB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")  // "Habilitação : "
		li+= 2
	EndIf
	
	@ li,000 PSAY TRB->ANO + "/" + TRB->SEMESTRE
	@ li,011 PSAY TRB->SERIE
	@ li,017 PSAY TRB->DISCIP + " " + Alltrim(TRB->DDISCIP) + Repl('.', 109 - Len(TRB->DISCIP + " " + Alltrim(TRB->DDISCIP)) )
	@ li,127 PSAY TRB->CARGAH Picture "@E 9,999"
	li++
	nContCH += TRB->CARGAH
	
	nX := 1
	dbskip()
EndDo

li+=2
@ li,000 PSAY __PrtThinLine()
li++
@ li,042 PSAY PadL( STR0011 + Transform(nContCH, "@E 99,999")+" "+Alltrim(cTipHora), 90 )
li++
@ li,000 PSAY __PrtThinLine()
li++
nTotCH += nContCh
@ li,042 PSAY PadL( STR0021 + Transform(nTotCH, "@E 99,999")+" "+Alltrim(cTipHora), 90 )
li++
@ li,000 PSAY __PrtThinLine()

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
//³ Apaga arquivos tempor rios.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("TRB")
dbCloseArea()

Return Nil
