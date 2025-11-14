#INCLUDE "ACAC040.ch" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAC040  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 18/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta de Grade de Aulas do Professor                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Gustavo Henrique de A. Prudente          ³ Data ³ 29/08/03 ³±±
±±³          ³                                          ³ Data ³ 19/11/04 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAC040()

Local oDlg                   		   		// Janela de dados
Local nA        := 0
Local nReg		:= 0
Local cCpo		:= ""
Local aCpoBrw   := {}
Local oFolderGrade
Local aCpoEnc	:= {"RA_MAT", "RA_NOME", "RA_CC"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena os dias da semana que cada Folder representa.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aTitles   := {	STR0004,; //"Segunda"
						STR0005,; //"Terca"
						STR0006,; //"Quarta"
						STR0007,; //"Quinta"
						STR0008,; //"Sexta"
						STR0009,; //"Sabado"
						STR0010 } //"Domingo"

Local aDiaSemana :=  {  "2",;  // Segunda
"3",;  // Terca
"4",;  // Quarta
"5",;  // Quinta
"6",;  // Sexta
"7",;  // Sabado
"1" }  // Domingo

Local aPages := { "HEADER","HEADER","HEADER","HEADER","HEADER","HEADER","HEADER" }

Private aHeader 	:= {}
Private aCols 		:= {}
Private aColsSeg	:= {}
Private aColsTer	:= {}
Private aColsQua	:= {}
Private aColsQui	:= {}
Private aColsSex	:= {}
Private aColsSab	:= {}
Private aFolderOK   := {}
Private aColsDom	:= {}
Private aSize	    := MsAdvSize(,.F.,430)
Private aObjects    := {}
Private aPosObj     := {}
Private aTela[0][0],aGets[0]
Private oMarkSegunda
Private oMarkTerca
Private oMarkQuarta
Private oMarkQuinta
Private oMarkSexta
Private oMarkSabado
Private oMarkDomingo
           
// mv_par01      Professor
// mv_par02      Regime do Curso
// mv_par03      Ano Letivo
// mv_par04      Periodo
// mv_par05      Curso Vigente De
// mv_par06      Curso Vigente Ate
// mv_par07      Disciplina De
// mv_par08      Disciplina Ate

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

If ! Pergunte("ACC040")
	Return( .T. )
Endif

SRA->( dbSetOrder( 1 ) )
SRA->( dbSeek( xFilial( "SRA" ) + mv_par01 ) )

nReg := SRA->( Recno() )

// Chamada da rotina de armazenamento de dados...
Processa( { || AC040Proc( SRA->RA_MAT ) }, STR0027 )	// Selecionando Grade de Aulas do Professor

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SRA")
While !Eof() .and. SX3->X3_ARQUIVO == "SRA"
	If x3uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. aScan( aCpoEnc, Alltrim(SX3->X3_CAMPO)) > 0
		DbSelectArea("SRA")
		If SX3->X3_CONTEXT == "V"
			_SetOwnerPrvt(Trim(SX3->X3_CAMPO),CriaVar(Trim(SX3->X3_CAMPO)))
		Else
			cCpo := ("SRA->"+Trim(SX3->X3_CAMPO))
			_SetOwnerPrvt(Trim(SX3->X3_CAMPO),&cCpo)
		EndIf
	EndIf	
	DbSelectArea("SX3")
	DbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos que serao mostrados na MsSelect da Grade Curricular do  ³
//³ Professor.                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoBrw := {{ "HORA1" ,,  STR0017 , "99:99" },; //"Hora 1"
{ "HORA2" ,,  STR0018 , "99:99" },; //"Hora 2"
{ "DISCIP",,  STR0019 , "@!"    },; //"Disciplina"
{ "DDISCIP",, STR0020 , "@!"    },; //"Descricao"
{ "CURSO",,   STR0021 , "@!"    },; //"Curso"
{ "DCURSO" ,, STR0020 , "@!"    },; //"Descricao"
{ "PERIODO",, STR0022 , "@!"    },; //"Periodo Letivo"
{ "HABILI",,  STR0026 , "@!"    },; //"Habilitacao"
{ "DHABIL",,  STR0020 , "@!"    },; //"Descricao"
{ "TURMA",,   STR0023 , "@!"    },; //"Turma"
{ "DATA1",,   STR0024 , "@!"    },; //"Data Inicial"
{ "DATA2",,   STR0025 , "@!"    }}  //"Data Final"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 100, 60,.T.,.T. } )
AAdd( aObjects, { 100,100,.T.,.T.,.T. } )

aInfo   := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects,.T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog principal da Grade Curricular.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0001 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL   //"Grade de Aulas do Professor"

EnChoice( "SRA", nReg, 2,,,, aCpoEnc, aPosObj[1],,,,,,,,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Objeto Folder.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolderGrade := TFolder():New( aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlg,,,,.T.,.T.,aPosObj[2,3],aPosObj[2,4])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consistencia a cada mudanca de pasta do Objeto Folder                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolderGrade:bSetOption := { |nAtu| AC40MdDia(nAtu, oFolderGrade:nOption, oDlg, oFolderGrade, aDiaSemana)}

For nA := 1 To Len(oFolderGrade:aDialogs)
	oFolderGrade:aDialogs[nA]:oFont := oDlg:oFont
Next nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Segunda-feira.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkSegunda := MsSelect():New("TRB",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[1] + "')","A040FiltroGrd( '" + aDiaSemana[1] + "')",oFolderGrade:aDialogs[1])

oMarkSegunda:oBrowse:Refresh()
oMarkSegunda:bAval               := {|| .T. }
oMarkSegunda:oBrowse:lhasMark    := .T.
oMarkSegunda:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Terca-feira.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkTerca := MsSelect():New("TRB",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[2] + "')","A040FiltroGrd( '" + aDiaSemana[2] + "')",oFolderGrade:aDialogs[2])

oMarkTerca:oBrowse:Refresh()
oMarkTerca:bAval               := {|| .T. } 
oMarkTerca:oBrowse:lhasMark    := .T.
oMarkTerca:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Quarta-feira.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkQuarta := MsSelect():New("TRB",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[3] + "')","A040FiltroGrd( '" + aDiaSemana[3] + "')",oFolderGrade:aDialogs[3])

oMarkQuarta:oBrowse:Refresh()
oMarkQuarta:bAval               := {|| .T. }
oMarkQuarta:oBrowse:lhasMark    := .T.
oMarkQuarta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Quinta-feira.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkQuinta := MsSelect():New("TRB",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[4] + "')","A040FiltroGrd( '" + aDiaSemana[4] + "')",oFolderGrade:aDialogs[4])

oMarkQuinta:oBrowse:Refresh()
oMarkQuinta:bAval               := {|| .T. } 
oMarkQuinta:oBrowse:lhasMark    := .T.
oMarkQuinta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Sexta-feira.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkSexta := MsSelect():New("TRB",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[5] + "')","A040FiltroGrd( '" + aDiaSemana[5] + "')",oFolderGrade:aDialogs[5])

oMarkSexta:oBrowse:Refresh()
oMarkSexta:bAval               := {|| .T. }
oMarkSexta:oBrowse:lhasMark    := .T.
oMarkSexta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno no Sabado.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkSabado := MsSelect():New("TRB",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[6] + "')","A040FiltroGrd( '" + aDiaSemana[6] + "')",oFolderGrade:aDialogs[6])

oMarkSabado:oBrowse:Refresh()
oMarkSabado:bAval               := {|| .T. }
oMarkSabado:oBrowse:lhasMark    := .T.
oMarkSabado:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno no Domingo.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkDomingo := MsSelect():New("TRB",,,aCpoBrw,,,{ aPosObj[2,2],aPosObj[2,2], aPosObj[2,4]-10,aPosObj[2,3]-5 },"A040FiltroGrd( '" + aDiaSemana[7] + "')","A040FiltroGrd( '" + aDiaSemana[7] + "')",oFolderGrade:aDialogs[7])

oMarkDomingo:oBrowse:Refresh()
oMarkDomingo:bAval               := {|| .T. }
oMarkDomingo:oBrowse:lhasMark    := .T.
oMarkDomingo:oBrowse:lCanAllmark := .F.

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, { || oDlg:End() }, { || oDlg:End() },,)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectarea("TRB")
DbCloseArea()

RetIndex("JBL")
RetIndex("JAF")
RetIndex("JAH")
RetIndex("JAR")
RetIndex("JAE")
RetIndex("JA3")
RetIndex("JA4")

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC040Proc ³ Autor ³ Priscila Arruda Prado ³Data ³ 18/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta de Grade de Aulas do Professor                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ EXPC1 - Matricula do Professor                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Gustavo Henrique de A. Prudente          ³ Data ³ 29/08/03 ³±±
±±³          ³                                          ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC040Proc( cMat )

Local nA        := 0						// operacao foi confirmada
Local _aCampos	:= {}
Local _cArqTmp	:= ""
Local cQuery    := ""

                                                     
ProcRegua( 3 )

IncProc()

// Cria Arquivo de Trabalho
Aadd(_aCampos,{"DIASEM"       ,"C",006,0})
Aadd(_aCampos,{"HORA1"        ,"C",005,0})
Aadd(_aCampos,{"HORA2"        ,"C",005,0})
Aadd(_aCampos,{"CURSO"        ,"C",TamSX3("JAH_CODIGO")[1],0})
Aadd(_aCampos,{"DCURSO"       ,"C",030,0})
Aadd(_aCampos,{"PERIODO"      ,"C",002,0})
Aadd(_aCampos,{"HABILI"       ,"C",TamSX3("JAR_HABILI")[1],0})
Aadd(_aCampos,{"TURMA"        ,"C",TamSX3("JBL_TURMA")[1],0})
Aadd(_aCampos,{"DISCIP"       ,"C",TamSX3("JAE_CODIGO")[1],0})
Aadd(_aCampos,{"DDISCIP"      ,"C",TamSX3("JAE_DESC")[1],0})
Aadd(_aCampos,{"LOC"          ,"C",006,0})
Aadd(_aCampos,{"DESLOC"       ,"C",030,0})
Aadd(_aCampos,{"PREDIO"       ,"C",006,0})
Aadd(_aCampos,{"DESPRE"       ,"C",030,0})
Aadd(_aCampos,{"ANDAR"        ,"C",003,0})
Aadd(_aCampos,{"SALA"         ,"C",006,0})
Aadd(_aCampos,{"DATA1"        ,"D",TamSX3("JBL_DATA1")[1],0})
Aadd(_aCampos,{"DATA2"        ,"D",TamSX3("JBL_DATA2")[1],0})
Aadd(_aCampos,{"DHABIL"       ,"C",TamSX3("JDK_DESC")[1],0})

_cArqTmp := CriaTrab(_aCampos,.T.)
dbUseArea( .T.,, _cArqTmp, "TRB", .F., .F. )

IndRegua ( "TRB",_cArqTmp,"DIASEM+HORA1+HORA2",,,STR0011)  //"Selecionando Registros TRB... "

IncProc()
	
cQuery := "SELECT DISTINCT "
cQuery += " JBL.JBL_DIASEM DIASEM, JBL.JBL_HORA1  HORA1 , JBL.JBL_HORA2  HORA2  , "
cQuery += " JAH.JAH_CODIGO CURSO , JAH.JAH_DESC   DCURSO, JBL.JBL_PERLET PERIODO, "
cQuery += " JBL.JBL_HABILI HABILI, JBL.JBL_TURMA  TURMA , JBL.JBL_CODDIS DISCIP, JAE.JAE_DESC   DDISCIP, "
cQuery += " JBL.JBL_CODLOC LOC   , JA3.JA3_DESLOC DESLOC, JBL.JBL_CODPRE PREDIO , "
cQuery += " JA4.JA4_DESPRE DESPRE, JBL.JBL_ANDAR  ANDAR , JBL.JBL_CODSAL SALA   , "
cQuery += " JBL.JBL_DATA1 DATA1  , JBL.JBL_DATA2  DATA2 "

cQuery += "From  " + RetSQLName("JAF")+ " JAF,  "
cQuery += + RetSQLName("JAH")+ " JAH, " + RetSQLName("JAR")+ " JAR, "
cQuery += + RetSQLName("JBL")+ " JBL, " + RetSQLName("JAE")+ " JAE, "
cQuery += + RetSQLName("JA3")+ " JA3, " + RetSQLName("JA4")+ " JA4 "

cQuery += " Where JBL.JBL_FILIAL  = '" + xFilial("JBL") +"'and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and "
cQuery += " JAE.JAE_FILIAL  = '" + xFilial("JAE") +"' and "
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and "
cQuery += " JA4.JA4_FILIAL  = '" + xFilial("JA4") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' "

cQuery += " and JBL.JBL_DATA1  <> ' ' "

cQuery += " and JAF.JAF_REGIME  = '" + mv_par02+ "' "
cQuery += " and JAR.JAR_ANOLET  = '" + mv_par03+ "' "
cQuery += " and JBL.JBL_PERLET  = '" + mv_par04+ "' "
cQuery += " and JAR.JAR_PERLET  = '" + mv_par04+ "' "
cQuery += " and JBL.JBL_CODCUR  Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JAR.JAR_CODCUR  Between '" + mv_par05+ "' and '" + mv_par06 +"' "
cQuery += " and JAH.JAH_CODIGO  Between '" + mv_par05+ "' and '" + mv_par06 +"' "
cQuery += " and JBL.JBL_CODDIS  Between '" + mv_par07+ "' and '" + mv_par08 +"' "
cQuery += " and JAE.JAE_CODIGO  Between '" + mv_par07+ "' and '" + mv_par08 +"' "

cQuery += " and JBL.JBL_CODCUR = JAR.JAR_CODCUR "
cQuery += " and JBL.JBL_PERLET = JAR.JAR_PERLET "
cQuery += " and JBL.JBL_HABILI = JAR.JAR_HABILI "
cQuery += " and JBL.JBL_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JBL.JBL_CODDIS = JAE.JAE_CODIGO "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBL.JBL_CODLOC = JA3.JA3_CODLOC "
cQuery += " and JBL.JBL_CODLOC = JA4.JA4_CODLOC "
cQuery += " and JBL.JBL_CODPRE = JA4.JA4_CODPRE "

cQuery += " and (JBL.JBL_MATPRF = '"+cMat+"' or JBL.JBL_MATPR2 = '"+cMat+"' or JBL.JBL_MATPR3 = '"+cMat+"') "

cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JAR.D_E_L_E_T_ <> '*' "
cQuery += " and JBL.D_E_L_E_T_ <> '*' "
cQuery += " and JAE.D_E_L_E_T_ <> '*' "
cQuery += " and JA3.D_E_L_E_T_ <> '*' "
cQuery += " and JA4.D_E_L_E_T_ <> '*' "

cQuery += "UNION SELECT DISTINCT "
cQuery += " JBL.JBL_DIASEM DIASEM, JBL.JBL_HORA1  HORA1 , JBL.JBL_HORA2  HORA2  , "
cQuery += " JAH.JAH_CODIGO CURSO , JAH.JAH_DESC   DCURSO, JBL.JBL_PERLET PERIODO, "
cQuery += " JBL.JBL_HABILI HABILI, JBL.JBL_TURMA  TURMA , JBL.JBL_CODDIS DISCIP, JAE.JAE_DESC   DDISCIP, "
cQuery += " JBL.JBL_CODLOC LOC   , JA3.JA3_DESLOC DESLOC, JBL.JBL_CODPRE PREDIO , "
cQuery += " JA4.JA4_DESPRE DESPRE, JBL.JBL_ANDAR  ANDAR , JBL.JBL_CODSAL SALA   , "
cQuery += " JAR.JAR_DATA1 DATA1  , JAR.JAR_DATA2  DATA2 "

cQuery += "From  " + RetSQLName("JAF")+ " JAF,  "
cQuery += + RetSQLName("JAH")+ " JAH, " + RetSQLName("JAR")+ " JAR, "
cQuery += + RetSQLName("JBL")+ " JBL, " + RetSQLName("JAE")+ " JAE, "
cQuery += + RetSQLName("JA3")+ " JA3, " + RetSQLName("JA4")+ " JA4 "

cQuery += " Where JBL.JBL_FILIAL  = '" + xFilial("JBL") +"'and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and "
cQuery += " JAE.JAE_FILIAL  = '" + xFilial("JAE") +"' and "
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and "
cQuery += " JA4.JA4_FILIAL  = '" + xFilial("JA4") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' "

cQuery += " and JBL.JBL_DATA1  = ' ' "

cQuery += " and JAF.JAF_REGIME  = '" + mv_par02+ "' "
cQuery += " and JAR.JAR_ANOLET  = '" + mv_par03+ "' "
cQuery += " and JBL.JBL_PERLET  = '" + mv_par04+ "' "
cQuery += " and JAR.JAR_PERLET  = '" + mv_par04+ "' "
cQuery += " and JBL.JBL_CODCUR  Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JAR.JAR_CODCUR  Between '" + mv_par05+ "' and '" + mv_par06 +"' "
cQuery += " and JAH.JAH_CODIGO  Between '" + mv_par05+ "' and '" + mv_par06 +"' "
cQuery += " and JBL.JBL_CODDIS  Between '" + mv_par07+ "' and '" + mv_par08 +"' "
cQuery += " and JAE.JAE_CODIGO  Between '" + mv_par07+ "' and '" + mv_par08 +"' "

cQuery += " and JBL.JBL_CODCUR = JAR.JAR_CODCUR "
cQuery += " and JBL.JBL_PERLET = JAR.JAR_PERLET "    
cQuery += " and JBL.JBL_HABILI = JAR.JAR_HABILI "    
cQuery += " and JBL.JBL_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JBL.JBL_CODDIS = JAE.JAE_CODIGO "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBL.JBL_CODLOC = JA3.JA3_CODLOC "
cQuery += " and JBL.JBL_CODLOC = JA4.JA4_CODLOC "
cQuery += " and JBL.JBL_CODPRE = JA4.JA4_CODPRE "

cQuery += " and (JBL.JBL_MATPRF = '"+cMat+"' or JBL.JBL_MATPR2 = '"+cMat+"' or JBL.JBL_MATPR3 = '"+cMat+"') "

cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JAR.D_E_L_E_T_ <> '*' "
cQuery += " and JBL.D_E_L_E_T_ <> '*' "
cQuery += " and JAE.D_E_L_E_T_ <> '*' "
cQuery += " and JA3.D_E_L_E_T_ <> '*' "
cQuery += " and JA4.D_E_L_E_T_ <> '*' "

cQuery += "	Order by DIASEM, HORA1, HORA2 "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)

TcSetField("TMP","DATA1","D")
TcSetField("TMP","DATA2","D")  
         
// Nao e possivel exibir uma query num Browse (mbrowse, msselect, ...)
TMP->(DbGoTop())
While ! TMP->(Eof())
	TRB->(RecLock("TRB",.T.))
	For nA := 1 to TRB->(Fcount())
	   if TRB->(FieldName(nA))=="DHABIL"
	     TRB->DHABIL := Iif(TMP->HABILI # "",Posicione("JDK",1,xFilial("JDK") + TMP->HABILI,"JDK_DESC")," ") 
	   else
		 TRB->(FieldPut(nA,TMP->(FieldGet(nA))))	 
	   endif
	Next nA
	TRB->(MsUnlock())
	TMP->(dbSkip())
End

DbSelectArea("TMP")
DbCloseArea()

IncProc()

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC40MdDia   ³ Autor ³ Marcos Cesar       ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a troca de folders na Grade Curricular.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC40MdDia(ExpN1,ExpN2,ExpO1,ExpO2,ExpA1)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do aRotina.                                  ³±±
±±³          ³ ExpN2 = Pasta do Folder que esta posicionada.              ³±±
±±³          ³ ExpO1 = Objeto da Dialog da Grade Curricular.              ³±±
±±³          ³ ExpO2 = Objeto do Folder da Grade Curricular.              ³±±
±±³          ³ ExpA1 = Array com os dias da semana de cada Folder.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acac040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC40MdDia(nIndo, nEstou, oDlg, oFolderGrade, aDiaSemana)

Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os objetos.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolderGrade:nOption := nIndo

dbSelectArea("TRB")
dbGoTop()

If oFolderGrade:nOption == 1
	oMarkSegunda:oBrowse:SetFilter("DIASEM", aDiaSemana[1], aDiaSemana[1])
	oMarkSegunda:oBrowse:Default()
	oMarkSegunda:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 2
	oMarkTerca:oBrowse:SetFilter("DIASEM", aDiaSemana[2], aDiaSemana[2])
	oMarkTerca:oBrowse:Default()
	oMarkTerca:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 3
	oMarkQuarta:oBrowse:SetFilter("DIASEM",aDiaSemana[3],aDiaSemana[3])
	oMarkQuarta:oBrowse:Default()
	oMarkQuarta:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 4
	oMarkQuinta:oBrowse:SetFilter("DIASEM",aDiaSemana[4],aDiaSemana[4])
	oMarkQuinta:oBrowse:Default()
	oMarkQuinta:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 5
	oMarkSexta:oBrowse:SetFilter("DIASEM",aDiaSemana[5],aDiaSemana[5])
	oMarkSexta:oBrowse:Default()
	oMarkSexta:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 6
	oMarkSabado:oBrowse:SetFilter("DIASEM",aDiaSemana[6],aDiaSemana[6])
	oMarkSabado:oBrowse:Default()
	oMarkSabado:oBrowse:Refresh()
	
ElseIf oFolderGrade:nOption == 7
	oMarkDomingo:oBrowse:SetFilter("DIASEM",aDiaSemana[7],aDiaSemana[7])
	oMarkDomingo:oBrowse:Default()
	oMarkDomingo:oBrowse:Refresh()
EndIf

oFolderGrade:Refresh(.T.)
oDlg:Refresh()

nEstou := nIndo

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A040FiltroGrd ³ Autor ³ Marcos Cesar     ³ Data ³ 16/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro o Arquivo de Trabalho para considerar somente as au-³±±
±±³          ³ las do dia da semana correspondente ao Folder.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040FiltroGrd(ExpC1)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Dia da Semana.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acac040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040FiltroGrd(cDiaSemana)

Return cDiaSemana
