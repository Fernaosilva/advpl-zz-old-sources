#INCLUDE "ACAR470.CH" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR470	³ Autor ³ Regiane Rocha Barreira³ Data ³ 04/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de alunos matriculados por curso - idade  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³01/10/02³------³ Revisao 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR470()
Local cString		:= "JBE"
Local wnrel			:= "ACAR470"
Local cDesc1		:= STR0002 //"Emite a lista de alunos matriculados por curso - idade"
Local cDesc2	 := ""
Local cDesc3    := ""
Private titulo	 := STR0001+ STR0034 //"Idade"
Private nLastKey  := 0
Private aReturn   := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg     := "ACR470"
Private nomeprog  := "ACAR470"			
Private _cTamanho := "M"
Private _cArqTmp  := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  	        ³
//³                                                              ³
//³ mv_par01  // Unidade de                                      ³
//³ mv_par02  // Unidade ate                                     ³
//³ mv_par03  // Curso Padrao de                                 ³
//³ mv_par04  // Curso Padrao ate                                ³
//³ mv_par05  // Ano Letivo de                                   ³
//³ mv_par06  // Ano Letivo ate                                  ³
//³ mv_par07  // Periodo do Ano de                               ³
//³ mv_par08  // Periodo do Ano ate                              ³
//³ mv_par09  // Periodo Letivo de                               ³
//³ mv_par10  // Periodo Letivo ate                              ³
//³ mv_par11  // Idade de                                        ³
//³ mv_par12  // Idade ate                                       ³
//³ mv_par13  // Turno de                                        ³
//³ mv_par14  // Turno ate                                       ³
//³ mv_par15  // Area de                                         ³
//³ mv_par16  // Area ate                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,_cTamanho)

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
Processa({||ACATRB470() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| PROCREL470(@lEnd,wnrel,cString)},Titulo)

DbSelectArea( "JA2" )
RetIndex("JA2")
DbSelectArea("JAH")
RetIndex("JAH")
DbSelectArea("JBE")
RetIndex("JBE")
DbSelectArea( "JA3" )
RetIndex("JA3")
DbSelectArea( "JC7" )
RetIndex("JC7")

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB470³ Autor ³ Regiane Rocha Barreira³ Data ³ 04/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Especifico Academico              				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								                    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB470()

Local cQuery     := ""

cIdadeI := StrZero(Year(dDataBase) - (mv_par12 + 1),4) + StrZero(Month(dDataBase),2) + StrZero(Day(dDataBase),2)
cIdadeF := StrZero(Year(dDataBase) - (mv_par11    ),4) + StrZero(Month(dDataBase),2) + StrZero(Day(dDataBase),2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += " JBE.JBE_CODCUR CURSO , JBE.JBE_NUMRA RA , JAH.JAH_DESC   DCURSO, JAH.JAH_UNIDAD UNIDADE, JBE.JBE_PERLET PERLET, "
cQuery += " JA2.JA2_NOME   NOME  , JA2.JA2_CPF   CPF, JA2.JA2_DTNASC DTNASC, JA3.JA3_DESLOC DESUNID, JAF.JAF_COD CURPAD, "
cQuery += " JAF.JAF_VERSAO VERSAO, JAF.JAF_DESC  DCURPAD, JBE.JBE_HABILI HABILI "

cQuery += "From  "+RetSQLName("JBE")+" JBE, " + RetSQLName("JA2")+ " JA2, "  //+ RetSQLName("JC7")+ " JC7, "
cQuery +=  + RetSQLName("JA3")+ " JA3, " + RetSQLName("JAH")+ " JAH, " + RetSQLName("JAF")+ " JAF "
cQuery += " Where JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'and"
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'and"
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'and"
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"'and"
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'and"

cQuery += " JAF.JAF_COD Between '" + mv_par03+ "' and '" + mv_par04 +"'"
cQuery += " and JAF.JAF_AREA Between '" + mv_par15+ "' and '" + mv_par16 + "'"
cQuery += " and JAH.JAH_CURSO = JAF.JAF_COD"
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO"
cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO"
cQuery += " and JBE.JBE_PERLET  Between '" + mv_par09+ "' and '" + mv_par10 + "'"
cQuery += " and JBE.JBE_ANOLET  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JBE.JBE_PERIOD  Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JAH.JAH_UNIDAD  Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JAH.JAH_TURNO   Between '" + mv_par13+ "' and '" + mv_par14 + "'"
cQuery += " and JA3.JA3_CODLOC  Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JA2.JA2_DTNASC  Between '" + cIdadeI + "' and '" + cIdadeF + "'"
cQuery += " and JBE.JBE_ATIVO = '1' "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA "
cQuery += " and JAH.JAH_UNIDAD = JA3.JA3_CODLOC "

cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"
cQuery += " and JA2.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*' Order by JAH.JAH_UNIDAD,JAF.JAF_COD,JAF.JAF_VERSAO,JBE.JBE_CODCUR,JA2.JA2_NOME"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB", "DTNASC", "D", 8, 0)	

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL470³ Autor ³ Regiane Rocha Barreira³ Data ³ 04/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ PADRAO												                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL470(lEnd,wnrel,cString)
Local nTipo		:= 0
Local cCurso	:= ""
Local cUnid		:= ""
Local cCurPad  := ""
Local cVersao  := ""
Local nCont		:= 0     //Contador de registros
Local nX			:= 0     //Variavel auxiliar para exibir o contador de alunos por curso
Local cabec1	:= " "
Local cabec2	:= " "
Local aSx3Box	:= {}
Local cSituac	:= ""
Local CbCont
Local lAcaLogo := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
m_pag     := 1
cbTxt		:= Space(10)
cbCont	:= 00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())

While !Eof()
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSAY STR0035 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	If cCurso  <> TRB->CURSO .Or. cUnid <> TRB->UNIDADE .Or. cCurPad <> TRB->CURPAD .Or.;
		cVersao <> TRB->VERSAO
		If !Empty(cCurso)
			li+=2
			@ li,081 PSAY STR0027 + Alltrim(Str(nX))
		EndIf

		cCurso  := TRB->CURSO
		cUnid   := TRB->UNIDADE
		cCurPad := TRB->CURPAD
		cVersao := TRB->VERSAO
		nX      := 0
		li      := 80
	EndIf

	If li > 55
		If lAcaLogo
			Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
		EndIf

		li := 06
		@ li,050 PSAY STR0001+ STR0031 + AllTrim(Str(mv_par11)) + STR0032 + AllTrim(Str(mv_par12)) + STR0033 //" De "###" anos Ate "###" anos"
		li+=3
		@ li,000 PSAY __PrtThinLine()
		li+=1
		@ li,000 PSAY OemToAnsi(STR0036) + TRB->CURPAD + "/" + TRB->VERSAO + " - " + TRB->DCURPAD
		li+=1
		@ li,000 PSAY STR0009 + TRB->CURSO + " - " + TRB->DCURSO
		li+=1
		@ li,000 PSAY __PrtThinLine()
		li+=2
		@ li,000 PSAY STR0010
		li+=2
	Endif

	cSituac     := Posicione("JC7",1,xFilial("JC7") + TRB->RA + TRB->CURSO + TRB->PERLET + TRB->HABILI,"JC7_SITUAC") 	
	aSx3Box     := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
	cFolderName := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cSituac } )][3] ))
	cFolderName := Iif(Empty(cFolderName), " ", Left(cFolderName,23))

	@ li,000 PSAY TRB->RA
	@ li,019 PSAY TRB->NOME
	@ li,081 PSAY cFolderName  // Situacao do aluno
	@ li,105 PSAY TRB->CPF
	@ li,122 PSAY Left(Dtoc(TRB->DTNASC),6) + Alltrim(Str(Year(TRB->DTNASC)))

	li++
	nCont+=1
	nX+=1

	dbSkip()
EndDo

li+=2
@ li,081 PSAY STR0027 + Alltrim(Str(nX))
li+=2
@ li,000 PSAY __PrtThinLine()
li++
@ li,085 PSAY STR0028 + Alltrim(Str(nCont))

If li != 80
	roda(CbCont,cbtxt,_cTamanho)
EndIf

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
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("TRB")
dbCloseArea()

Return Nil