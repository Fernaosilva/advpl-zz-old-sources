#INCLUDE "acaa761.ch"
#Include "PROTHEUS.ch"
#Include "FILEIO.ch"

Static cFileName 	:= Alltrim(Subs(cUsuario,7,15))+"at.not"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA761   บAutor  ณDenis D. Almeida    บ Data ณ  10/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela para Manuten็ใo e Visualiza็ใo de Notas por Atividade  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA761()

Local aDeptos	:= {}
Local aBrowse	:= {}
Local i
Local nHeigth       := 0
Local lPeRet        := .F.
Local oBtnVis

Private Inclui		:= .F.
Private Altera		:= .F.
Private oDlgNot
Private oGrid
Private aOrder		:= {}
Private aDados 		:= {}
Private aCampos		:= {}
Private aSizes		:= {}
Private aSX3		:= {}
Private cCadastro	:= STR0001  //"Atendimento / Consulta de Atividades"
Private aSize	  	:= MsAdvSize(,.F.,430)
Private aObjects  	:= {}
Private aPosObj   	:= {}
Private aSizeAut  	:= MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aTelas    	:= {}
Private aRotina	  	:= 	{ 	{ STR0002, "axPesqui" 	, 0, 1},; 	 //"Pesquisar"
							{ STR0003, "ACA760Man"	, 0, 2},;	 //"Visualizar"
							{ STR0004, "ACA760Man"	, 0, 3, 81},; //"Incluir"
							{ STR0005, "ACA760Man"	, 0, 4, 82},; //"Alterar"
							{ STR0006, "ACA760Man"	, 0, 5, 3}}  //"Excluir"
Private oGrp1,oSTipAti,oCombTpAti,oGetAtivid,oGetDesAti,cDesAtiv,oSDesAtivi,oSAtivid,oBtnFil,oSCurso,oSDesCur,oGetCodCur,oGetDesCur,oSPerlet,oGetPerlet,oGetTurma,oSHabili,oSDesHab,oGetHabili,oGetDesHab,oSTurno,oGetDesTurn,oSAvalia,oSDesAvali,oGetAvalia,oGetDesAva,oSTipAva,oCombTpAva,oSDisciplina,oGetDisciplin,oSDisDescr,oGetDisDesc,oSProf,oGetProfe,oSNome,oGetNome
Private cProfessor	:= Space(Tamsx3("RA_MAT")[1])
Private cDisciplina	:= Space(Tamsx3("JAE_CODIGO")[1])
Private cTipoAvalia	:= Space(Tamsx3("JBQ_TIPO")[1])
Private cTipoAtivid	:= Space(Tamsx3("JDA_TIPO")[1])
Private cAvaliacao	:= Space(Tamsx3("JDB_CODAVA")[1])
Private cAtividade	:= Space(Tamsx3("JDB_ATIVID")[1])
Private cTurno		:= Space(Tamsx3("JAH_TURNO")[1])
Private cHabilitacao:= Space(Tamsx3("JBE_HABILI")[1])
Private cTurma		:= Space(Tamsx3("JBE_TURMA")[1])
Private cPerlet		:= Space(Tamsx3("JDB_PERLET")[1])
Private cCurso 		:= Space(Tamsx3("JAH_CODIGO")[1])
Private cDesCurso   := Space(30) 
Private aTipAval    := {}

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

RegToMemory("JBR")
RegToMemory("JDB")
// Verifica quais campos exibir no browse
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JDB") )
while SX3->( !eof() .and. X3_ARQUIVO == "JDB" )
	if X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. SX3->X3_BROWSE == "S"
		aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
		aAdd( aSX3, { SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO } )
		aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )
	endif
	SX3->( dbSkip() )
end
// Le filtros e ordenacao do usuario
ReadIni()
// Gera query com os dados para exibicao
MsgRun(STR0021 ,STR0022 , { || LoadData() } ) //"Processando sele็ใo de Cursos"###"Aguarde"

oDlgNot := MSDIALOG():Create()
oDlgNot:cName := "oDlgNot"
oDlgNot:cCaption := STR0001  //"Atendimento / Consulta de Atividades"
oDlgNot:nLeft := 0
oDlgNot:nTop := 0
oDlgNot:nWidth := aSize[5]
oDlgNot:nHeight := aSize[6]+40
oDlgNot:lShowHint := .F.
oDlgNot:lCentered := .T.
oDlgNot:bInit  := {|| SaveIni() }
oDlgNot:bValid := {|| SaveIni() }

oGrp1 := TGROUP():Create(oDlgNot)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := "Filtros"  //"Filtros"
oGrp1:nLeft := 4
oGrp1:nTop := 4
oGrp1:nWidth := oDlgNot:nClientWidth -10
oGrp1:nHeight := 211
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

oSCurso := TSAY():Create(oDlgNot)
oSCurso:cName := "oSCurso"
oSCurso:cCaption := STR0008 //"Cod.Curso"
oSCurso:nLeft := 12
oSCurso:nTop := 21
oSCurso:nWidth := 54
oSCurso:nHeight := 13
oSCurso:lShowHint := .F.
oSCurso:lReadOnly := .F.
oSCurso:Align := 0
oSCurso:lVisibleControl := .T.
oSCurso:lWordWrap := .F.
oSCurso:lTransparent := .F.

oSDesCur := TSAY():Create(oDlgNot)
oSDesCur:cName := "oSDesCur"
oSDesCur:cCaption := STR0009 // //"Descri็ใo"
oSDesCur:nLeft := 119
oSDesCur:nTop := 21
oSDesCur:nWidth := 51
oSDesCur:nHeight := 13
oSDesCur:lShowHint := .F.
oSDesCur:lReadOnly := .F.
oSDesCur:Align := 0
oSDesCur:lVisibleControl := .T.
oSDesCur:lWordWrap := .F.
oSDesCur:lTransparent := .F.

oGetCodCur := TGET():Create(oDlgNot)
oGetCodCur:cF3 := "JBK"
oGetCodCur:cName := "oGetCodCur"
oGetCodCur:nLeft := 12
oGetCodCur:nTop := 35
oGetCodCur:nWidth := 65
oGetCodCur:nHeight := 19
oGetCodCur:lShowHint := .F.
oGetCodCur:lReadOnly := .F.
oGetCodCur:Align := 0
oGetCodCur:cVariable := "cCurso"
oGetCodCur:bSetGet := {|u| If(PCount()>0,cCurso:=u,cCurso) }
oGetCodCur:lVisibleControl := .T.
oGetCodCur:lPassword := .F.
oGetCodCur:lHasButton := .F.
oGetCodCur:bvalid := {|| iif(empty(cCurso),ACLimpCamp(),),(iif(!empty(cCurso),(cPerlet:=JBK->JBK_PERLET,oGetPerlet:Refresh(),cTurma:=JBK->JBK_TURMA,oGetTurma:Refresh(),cHabilitacao:=JBK->JBK_HABILI,oGetHabili:Refresh(),oGetAvalia:bWhen:={||.T.},oGetAvalia:Refresh()),)),ACMMemory() }

oGetDesCur := TGET():Create(oDlgNot)
oGetDesCur:cName := "oGetDesCur"
oGetDesCur:nLeft := 119
oGetDesCur:nTop := 35
oGetDesCur:nWidth := 313
oGetDesCur:nHeight := 19
oGetDesCur:lShowHint := .F.
oGetDesCur:lReadOnly := .F.
oGetDesCur:Align := 0
oGetDesCur:cVariable := "cDesCurso"
oGetDesCur:bSetGet := {|u| If(PCount()>0,Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_DESC"):=u,Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_DESC")) }
oGetDesCur:lVisibleControl := .T.
oGetDesCur:lPassword := .F.
oGetDesCur:lHasButton := .F.
oGetDesCur:bWhen := {||.F.}

oSPerlet := TSAY():Create(oDlgNot)
oSPerlet:cName := "oSPerlet"
oSPerlet:cCaption := STR0010 // //"PerLet/Turma"
oSPerlet:nLeft := 459
oSPerlet:nTop := 21
oSPerlet:nWidth := 72
oSPerlet:nHeight := 13
oSPerlet:lShowHint := .F.
oSPerlet:lReadOnly := .F.
oSPerlet:Align := 0
oSPerlet:lVisibleControl := .T.
oSPerlet:lWordWrap := .F.
oSPerlet:lTransparent := .F.

oGetPerlet := TGET():Create(oDlgNot)
oGetPerlet:cName := "oGetPerlet"
oGetPerlet:nLeft := 459
oGetPerlet:nTop := 35
oGetPerlet:nWidth := 38
oGetPerlet:nHeight := 19
oGetPerlet:lShowHint := .F.
oGetPerlet:lReadOnly := .F.
oGetPerlet:Align := 0
oGetPerlet:cVariable := "cPerlet"
oGetPerlet:bSetGet := {|u| If(PCount()>0,cPerlet:=u,cPerlet) }
oGetPerlet:lVisibleControl := .T.
oGetPerlet:lPassword := .F.
oGetPerlet:lHasButton := .F.
oGetPerlet:bvalid := {|| ACMMemory() }
oGetPerlet:bWhen := {||.T.}

oGetTurma := TGET():Create(oDlgNot)
oGetTurma:cName := "oGetTurma"
oGetTurma:nLeft := 502
oGetTurma:nTop := 35
oGetTurma:nWidth := 38
oGetTurma:nHeight := 19
oGetTurma:lShowHint := .F.
oGetTurma:lReadOnly := .F.
oGetTurma:Align := 0
oGetTurma:cVariable := "cTurma"
oGetTurma:bSetGet := {|u| If(PCount()>0,cTurma:=u,cTurma) }
oGetTurma:lVisibleControl := .T.
oGetTurma:lPassword := .F.
oGetTurma:lHasButton := .F.
oGetTurma:bvalid := {|| (oGetHabili:bWhen:={||.T.},oGetHabili:Refresh(),oGetAvalia:bWhen:={||.T.},oGetAvalia:Refresh()),ACMMemory() }
oGetTurma:bWhen := {||.T.}

oSHabili := TSAY():Create(oDlgNot)
oSHabili:cName := "oSHabili"
oSHabili:cCaption := STR0011 // //"Habilitaca็ใo"
oSHabili:nLeft := 12
oSHabili:nTop := 59
oSHabili:nWidth := 68
oSHabili:nHeight := 13
oSHabili:lShowHint := .F.
oSHabili:lReadOnly := .F.
oSHabili:Align := 0
oSHabili:lVisibleControl := .T.
oSHabili:lWordWrap := .F.
oSHabili:lTransparent := .F.

oSDesHab := TSAY():Create(oDlgNot)
oSDesHab:cName := "oSDesHab"
oSDesHab:cCaption := STR0009 // //"Descri็ใo"
oSDesHab:nLeft := 119
oSDesHab:nTop := 59
oSDesHab:nWidth := 65
oSDesHab:nHeight := 13
oSDesHab:lShowHint := .F.
oSDesHab:lReadOnly := .F.
oSDesHab:Align := 0
oSDesHab:lVisibleControl := .T.
oSDesHab:lWordWrap := .F.
oSDesHab:lTransparent := .F.

oGetHabili := TGET():Create(oDlgNot)
oGetHabili:cF3 := "JDK"
oGetHabili:cName := "oGetHabili"
oGetHabili:nLeft := 12
oGetHabili:nTop := 74
oGetHabili:nWidth := 65
oGetHabili:nHeight := 19
oGetHabili:lShowHint := .F.
oGetHabili:lReadOnly := .F.
oGetHabili:Align := 0
oGetHabili:cVariable := "cHabilitacao"
oGetHabili:bSetGet := {|u| If(PCount()>0,cHabilitacao:=u,cHabilitacao) }
oGetHabili:lVisibleControl := .T.
oGetHabili:lPassword := .F.
oGetHabili:lHasButton := .F.
oGetHabili:bvalid := {|| ACMMemory() }
oGetHabili:bwhen:={||.T.}

oGetDesHab := TGET():Create(oDlgNot)
oGetDesHab:cName := "oGetDesHab"
oGetDesHab:nLeft := 119
oGetDesHab:nTop := 74
oGetDesHab:nWidth := 313
oGetDesHab:nHeight := 19
oGetDesHab:lShowHint := .F.
oGetDesHab:lReadOnly := .F.
oGetDesHab:Align := 0
oGetDesHab:cVariable := "cDesHab"
oGetDesHab:bSetGet := {|u| If(PCount()>0,Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC"):=u,Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC")) }
oGetDesHab:lVisibleControl := .T.
oGetDesHab:lPassword := .F.
oGetDesHab:lHasButton := .F.
oGetDesHab:bWhen := {||.F.}

oSTurno := TSAY():Create(oDlgNot)
oSTurno:cName := "oSTurno"
oSTurno:cCaption := STR0012 // //"Turno"
oSTurno:nLeft := 459
oSTurno:nTop := 58
oSTurno:nWidth := 35
oSTurno:nHeight := 13
oSTurno:lShowHint := .F.
oSTurno:lReadOnly := .F.
oSTurno:Align := 0
oSTurno:lVisibleControl := .T.
oSTurno:lWordWrap := .F.
oSTurno:lTransparent := .F.

oGetDesTurn := TGET():Create(oDlgNot)
oGetDesTurn:cName := "oGetDesTurn"
oGetDesTurn:nLeft := 459
oGetDesTurn:nTop := 74
oGetDesTurn:nWidth := 96
oGetDesTurn:nHeight := 19
oGetDesTurn:lShowHint := .F.
oGetDesTurn:lReadOnly := .F.
oGetDesTurn:Align := 0
oGetDesTurn:cVariable := "cTurno"
oGetDesTurn:bSetGet := {|u| If(PCount()>0,Tabela("F5",Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_TURNO"),.F.):=u,Tabela("F5",Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_TURNO"),.F.)) }
oGetDesTurn:lVisibleControl := .T.
oGetDesTurn:lPassword := .F.
oGetDesTurn:lHasButton := .F.
oGetDesTurn:bWhen:={||.F.}
oGetDesTurn:bvalid := {|| ACMMemory() }

oSAvalia := TSAY():Create(oDlgNot)
oSAvalia:cName := "oSAvalia"
oSAvalia:cCaption := STR0013 // //"Avalia็ใo"
oSAvalia:nLeft := 12
oSAvalia:nTop := 98
oSAvalia:nWidth := 65
oSAvalia:nHeight := 13
oSAvalia:lShowHint := .F.
oSAvalia:lReadOnly := .F.
oSAvalia:Align := 0
oSAvalia:lVisibleControl := .T.
oSAvalia:lWordWrap := .F.
oSAvalia:lTransparent := .F.

oSDesAvali := TSAY():Create(oDlgNot)
oSDesAvali:cName := "oSDesAvali"
oSDesAvali:cCaption := STR0009 // //"Descri็ใo"
oSDesAvali:nLeft := 119
oSDesAvali:nTop := 98
oSDesAvali:nWidth := 65
oSDesAvali:nHeight := 13
oSDesAvali:lShowHint := .F.
oSDesAvali:lReadOnly := .F.
oSDesAvali:Align := 0
oSDesAvali:lVisibleControl := .T.
oSDesAvali:lWordWrap := .F.
oSDesAvali:lTransparent := .F.

oGetAvalia := TGET():Create(oDlgNot)
oGetAvalia:cF3 := "JBQ"
oGetAvalia:cName := "oGetAvalia"
oGetAvalia:nLeft := 12
oGetAvalia:nTop := 113
oGetAvalia:nWidth := 65
oGetAvalia:nHeight := 19
oGetAvalia:lShowHint := .F.
oGetAvalia:lReadOnly := .F.
oGetAvalia:Align := 0
oGetAvalia:cVariable := "cAvaliacao"
oGetAvalia:bSetGet := {|u| If(PCount()>0,cAvaliacao:=u,cAvaliacao) }
oGetAvalia:lVisibleControl := .T.
oGetAvalia:lPassword := .F.
oGetAvalia:lHasButton := .F.
oGetAvalia:bWhen:={||.F.}
oGetAvalia:bvalid := {|| iif(!empty(cCurso) .and. !empty(cPerlet) .and. !empty(cTurma),(oCombTpAva:Refresh(),cDisciplina:=Space(Tamsx3("JAE_CODIGO")[1]),oGetDisciplin:bWhen:={||.T.},oGetDisciplin:Refresh(),cProfessor:=Space(Tamsx3("RA_MAT")[1]),oGetProfe:Refresh(),oGetNome:Refresh(),oGetDisDesc:Refresh(),ACMMemory(),.T.),(cAvaliacao:=Space(2),oGetAvalia:Refresh(),cTipoAvalia:=Space(10),oCombTpAva:Refresh(),.T.)) }

oGetDesAva := TGET():Create(oDlgNot)
oGetDesAva:cName := "oGetDesAva"
oGetDesAva:nLeft := 119
oGetDesAva:nTop := 113
oGetDesAva:nWidth := 194
oGetDesAva:nHeight := 19
oGetDesAva:lShowHint := .F.
oGetDesAva:lReadOnly := .F.
oGetDesAva:Align := 0
oGetDesAva:cVariable := "cDesAva"
oGetDesAva:bSetGet := {|u| If(PCount()>0,Posicione("JBQ",3,xFilial("JBQ")+cCurso+cPerlet+cHabilitacao+cAvaliacao,"JBQ_DESC"):=u,Posicione("JBQ",3,xFilial("JBQ")+cCurso+cPerlet+cHabilitacao+cAvaliacao,"JBQ_DESC")) }
oGetDesAva:lVisibleControl := .T.
oGetDesAva:lPassword := .F.
oGetDesAva:lHasButton := .F.
oGetDesAva:bWhen:={||.F.}

oSTipAva := TSAY():Create(oDlgNot)
oSTipAva:cName := "oSTipAva"
oSTipAva:cCaption := STR0014 // //"Tipo Avalia็ใo"
oSTipAva:nLeft := 320
oSTipAva:nTop := 98
oSTipAva:nWidth := 73
oSTipAva:nHeight := 13
oSTipAva:lShowHint := .F.
oSTipAva:lReadOnly := .F.
oSTipAva:Align := 0
oSTipAva:lVisibleControl := .T.
oSTipAva:lWordWrap := .F.
oSTipAva:lTransparent := .F.

oCombTpAva := TGET():Create(oDlgNot)
oCombTpAva:cName := "oCombTpAva"
oCombTpAva:nLeft := 321
oCombTpAva:nTop := 113
oCombTpAva:nWidth := 116
oCombTpAva:nHeight := 19
oCombTpAva:lShowHint := .F.
oCombTpAva:lReadOnly := .F.
oCombTpAva:Align := 0
oCombTpAva:cVariable := "cTipoAvalia"
oCombTpAva:bSetGet := {|u| If(PCount()>0,Lower(ACaX3Combo("JBQ_TIPO",Posicione("JBQ",3,xFilial("JBQ")+cCurso+cPerlet+cHabilitacao+cAvaliacao,"JBQ_TIPO"))):=u,Lower(ACaX3Combo("JBQ_TIPO",Posicione("JBQ",3,xFilial("JBQ")+cCurso+cPerlet+cHabilitacao+cAvaliacao,"JBQ_TIPO")))) }
oCombTpAva:lVisibleControl := .T.
oCombTpAva:bWhen:={||.F.}
oCombTpAva:bvalid := {|| ACMMemory() }

oSDisciplina := TSAY():Create(oDlgNot)
oSDisciplina:cName := "oSDisciplina"
oSDisciplina:cCaption := STR0015 // //"Disciplina"
oSDisciplina:nLeft := 461
oSDisciplina:nTop := 98
oSDisciplina:nWidth := 55
oSDisciplina:nHeight := 13
oSDisciplina:lShowHint := .F.
oSDisciplina:lReadOnly := .F.
oSDisciplina:Align := 0
oSDisciplina:lVisibleControl := .T.
oSDisciplina:lWordWrap := .F.
oSDisciplina:lTransparent := .F.

oGetDisciplin := TGET():Create(oDlgNot)
oGetDisciplin:cF3 := "J12"
oGetDisciplin:cName := "oGetDisciplin"
oGetDisciplin:nLeft := 459
oGetDisciplin:nTop := 113
oGetDisciplin:nWidth := 105
oGetDisciplin:nHeight := 19
oGetDisciplin:lShowHint := .F.
oGetDisciplin:lReadOnly := .F.
oGetDisciplin:Align := 0
oGetDisciplin:cVariable := "cDisciplina"
oGetDisciplin:bSetGet := {|u| If(PCount()>0,cDisciplina:=u,cDisciplina) }
oGetDisciplin:lVisibleControl := .T.
oGetDisciplin:lPassword := .F.
oGetDisciplin:lHasButton := .F.
oGetDisciplin:bvalid := {|| ACMMemory() }
oGetDisciplin:bWhen:={|| (oGetAtivid:bwhen:={||.T.},oGetAtivid:Refresh()),.F.}

oSDisDescr := TSAY():Create(oDlgNot)
oSDisDescr:cName := "oSDisDescr"
oSDisDescr:cCaption := STR0009 // //"Descri็ใo"
oSDisDescr:nLeft := 12
oSDisDescr:nTop := 135
oSDisDescr:nWidth := 65
oSDisDescr:nHeight := 13
oSDisDescr:lShowHint := .F.
oSDisDescr:lReadOnly := .F.
oSDisDescr:Align := 0
oSDisDescr:lVisibleControl := .T.
oSDisDescr:lWordWrap := .F.
oSDisDescr:lTransparent := .F.

oGetDisDesc := TGET():Create(oDlgNot)
oGetDisDesc:cName := "oGetDisDesc"
oGetDisDesc:nLeft := 12
oGetDisDesc:nTop := 149
oGetDisDesc:nWidth := 301
oGetDisDesc:nHeight := 19
oGetDisDesc:lShowHint := .F.
oGetDisDesc:lReadOnly := .F.
oGetDisDesc:Align := 0
oGetDisDesc:cVariable := "cDesDisc"
oGetDisDesc:bSetGet := {|u| If(PCount()>0,Posicione("JAE",1,xFilial("JAE")+cDisciplina,"JAE_DESC"):=u,Posicione("JAE",1,xFilial("JAE")+cDisciplina,"JAE_DESC")) }
oGetDisDesc:lVisibleControl := .T.
oGetDisDesc:lPassword := .F.
oGetDisDesc:lHasButton := .F.
oGetDisDesc:bWhen:={||.F.}

oSProf := TSAY():Create(oDlgNot)
oSProf:cName := "oSProf"
oSProf:cCaption := STR0016 // //"Professor"
oSProf:nLeft := 320
oSProf:nTop := 135
oSProf:nWidth := 65
oSProf:nHeight := 13
oSProf:lShowHint := .F.
oSProf:lReadOnly := .F.
oSProf:Align := 0
oSProf:lVisibleControl := .T.
oSProf:lWordWrap := .F.
oSProf:lTransparent := .F.

oGetProfe := TGET():Create(oDlgNot)
oGetProfe:cName := "oGetProfe"
oGetProfe:nLeft := 321
oGetProfe:nTop := 149
oGetProfe:nWidth := 65
oGetProfe:nHeight := 19
oGetProfe:lShowHint := .F.
oGetProfe:lReadOnly := .F.
oGetProfe:Align := 0
oGetProfe:cVariable := "cProfessor"
oGetProfe:bSetGet := {|u| If(PCount()>0,Posicione("JD9",1,xFilial("JD9")+cCurso+cPerlet+cHabilitacao+cTurma+cDisciplina+cAvaliacao,"JD9_MATPRF"):=u,Posicione("JD9",1,xFilial("JD9")+cCurso+cPerlet+cHabilitacao+cTurma+cDisciplina+cAvaliacao,"JD9_MATPRF")) }
oGetProfe:lVisibleControl := .T.
oGetProfe:lPassword := .F.
oGetProfe:lHasButton := .F.
oGetProfe:bvalid := {|| ACMMemory() }
oGetProfe:bWhen:={||.F.}

oSNome := TSAY():Create(oDlgNot)
oSNome:cName := "oSNome"
oSNome:cCaption := STR0017 // //"Nome"
oSNome:nLeft := 395
oSNome:nTop := 135
oSNome:nWidth := 38
oSNome:nHeight := 13
oSNome:lShowHint := .F.
oSNome:lReadOnly := .F.
oSNome:Align := 0
oSNome:lVisibleControl := .T.
oSNome:lWordWrap := .F.
oSNome:lTransparent := .F.

oGetNome := TGET():Create(oDlgNot)
oGetNome:cName := "oGetNome"
oGetNome:nLeft := 395
oGetNome:nTop := 149
oGetNome:nWidth := 288
oGetNome:nHeight := 19
oGetNome:lShowHint := .F.
oGetNome:lReadOnly := .F.
oGetNome:Align := 0
oGetNome:cVariable := "cNomprof"
oGetNome:bSetGet := {|u| If(PCount()>0,Posicione("SRA",1,xFilial("SRA")+Posicione("JD9",1,xFilial("JD9")+cCurso+cPerlet+cHabilitacao+cTurma+cDisciplina+cAvaliacao,"JD9_MATPRF"),"RA_NOME"):=u,Posicione("SRA",1,xFilial("SRA")+Posicione("JD9",1,xFilial("JD9")+cCurso+cPerlet+cHabilitacao+cTurma+cDisciplina+cAvaliacao,"JD9_MATPRF"),"RA_NOME")) }
oGetNome:lVisibleControl := .T.
oGetNome:lPassword := .F.
oGetNome:lHasButton := .F.
oGetNome:bWhen:={||.F.}

oSAtivid := TSAY():Create(oDlgNot)
oSAtivid:cName := "oSAtivid"
oSAtivid:cCaption := STR0018 //"Atividade"
oSAtivid:nLeft := 12
oSAtivid:nTop := 171
oSAtivid:nWidth := 65
oSAtivid:nHeight := 13
oSAtivid:lShowHint := .F.
oSAtivid:lReadOnly := .F.
oSAtivid:Align := 0
oSAtivid:lVisibleControl := .T.
oSAtivid:lWordWrap := .F.
oSAtivid:lTransparent := .F.

oSDesAtivi := TSAY():Create(oDlgNot)
oSDesAtivi:cName := "oSDesAtivi"
oSDesAtivi:cCaption := STR0009 // //"Descri็ใo"
oSDesAtivi:nLeft := 119
oSDesAtivi:nTop := 171
oSDesAtivi:nWidth := 65
oSDesAtivi:nHeight := 13
oSDesAtivi:lShowHint := .F.
oSDesAtivi:lReadOnly := .F.
oSDesAtivi:Align := 0
oSDesAtivi:lVisibleControl := .T.
oSDesAtivi:lWordWrap := .F.
oSDesAtivi:lTransparent := .F. 

oSTipAti := TSAY():Create(oDlgNot)
oSTipAti:cName := "oSTipAti"
oSTipAti:cCaption := STR0019 //"Tipo Atividade"
oSTipAti:nLeft := 320
oSTipAti:nTop := 171
oSTipAti:nWidth := 73
oSTipAti:nHeight := 13
oSTipAti:lShowHint := .F.
oSTipAti:lReadOnly := .F.
oSTipAti:Align := 0
oSTipAti:lVisibleControl := .T.
oSTipAti:lWordWrap := .F.
oSTipAti:lTransparent := .F.  

oCombTpAti := TGET():Create(oDlgNot)
oCombTpAti:cName := "oCombTpAti"
oCombTpAti:nLeft := 320
oCombTpAti:nTop := 186
oCombTpAti:nWidth := 116
oCombTpAti:nHeight := 19
oCombTpAti:lShowHint := .F.
oCombTpAti:lReadOnly := .F.
oCombTpAti:Align := 0
oCombTpAti:cVariable := "cTipoAtivid"
oCombTpAti:bSetGet := {|u| If(PCount()>0,Lower(ACaX3Combo("JDA_TIPO",Posicione("JDA",1,xFilial("JDA")+cCurso+cPerlet+cHabilitacao+cTurma+cDisciplina+cAvaliacao+cAtividade,"JDA_TIPO"))):=u,Lower(ACaX3Combo("JDA_TIPO",Posicione("JDA",1,xFilial("JDA")+cCurso+cPerlet+cHabilitacao+cTurma+cDisciplina+cAvaliacao+cAtividade,"JDA_TIPO")))) }
oCombTpAti:lVisibleControl := .T.
oCombTpAti:bWhen:={||.F.}
oCombTpAti:bvalid := {|| ACMMemory() }

oGetAtivid := TGET():Create(oDlgNot)
oGetAtivid:cF3 := "J1L"
oGetAtivid:cName := "oGetAtivid"
oGetAtivid:nLeft := 12
oGetAtivid:nTop := 186
oGetAtivid:nWidth := 30
oGetAtivid:nHeight := 19
oGetAtivid:lShowHint := .F.
oGetAtivid:lReadOnly := .F.
oGetAtivid:Align := 0
oGetAtivid:cVariable := "cAtividade"
oGetAtivid:bSetGet := {|u| If(PCount()>0,cAtividade:=u,cAtividade) }
oGetAtivid:lVisibleControl := .T.
oGetAtivid:lPassword := .F.
oGetAtivid:lHasButton := .F.
oGetAtivid:bWhen:={||.F.}
oGetAtivid:bvalid := {|| (ACMMemory(),oGetDesAti:Refresh()),.T. }  

oGetDesAti := TGET():Create(oDlgNot)
oGetDesAti:cName := "oGetDesAti"
oGetDesAti:nLeft := 119
oGetDesAti:nTop := 186
oGetDesAti:nWidth := 194
oGetDesAti:nHeight := 19
oGetDesAti:lShowHint := .F.
oGetDesAti:lReadOnly := .F.
oGetDesAti:Align := 0
oGetDesAti:cVariable := "cDesAtiv"
oGetDesAti:bSetGet := {|u| If(PCount()>0,Posicione("JDA",1,xFilial("JDA")+cCurso+cPerlet+cHabilitacao+cTurma+cDisciplina+cAvaliacao+cAtividade,"JDA_DESC"):=u,Posicione("JDA",1,xFilial("JDA")+cCurso+cPerlet+cHabilitacao+cTurma+cDisciplina+cAvaliacao+cAtividade,"JDA_DESC")) }
oGetDesAti:lVisibleControl := .T.
oGetDesAti:lPassword := .F.
oGetDesAti:lHasButton := .F.
oGetDesAti:bWhen:={||.F.}

oBtnVis := TButton():Create(oDlgNot)
oBtnVis:cName := "oBtnVis"
oBtnVis:cCaption := "&Visualizar"
oBtnVis:nLeft := 4
oBtnVis:nTop := oDlgNot:nClientHeight-61
oBtnVis:nHeight := 20
oBtnVis:nWidth := 90
oBtnVis:lShowHint := .F.
oBtnVis:lReadOnly := .F.
oBtnVis:Align := 0
oBtnVis:bAction := {|| JDB->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA760Man("JDB",JDB->(Recno()),2,{}) }

oBtnAlt := TButton():Create(oDlgNot)
oBtnAlt:cName := "oBtnMan"
oBtnAlt:cCaption := "&Alterar"
oBtnAlt:nLeft := 100
oBtnAlt:nTop := oDlgNot:nClientHeight-61
oBtnAlt:nHeight := 20
oBtnAlt:nWidth := 90
oBtnAlt:lShowHint := .F.
oBtnAlt:lReadOnly := .F.
oBtnAlt:Align := 0
oBtnAlt:bAction := {|| JDB->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA760Man("JDB",JDB->(Recno()),4,{}) } 

oBtnFil := TButton():Create(oDlgNot)
oBtnFil:cName := "oBtnFil"
oBtnFil:cCaption := STR0020 //"Atualizar dados"
oBtnFil:nLeft := 680
oBtnFil:nTop := 56
oBtnFil:nHeight := 20
oBtnFil:nWidth := 90
oBtnFil:lShowHint := .F.
oBtnFil:lReadOnly := .F.
oBtnFil:Align := 0
oBtnFil:bAction := {|| MsgRun(STR0021 ,STR0022 , { || LoadData() } ), AC761Sort() } //"Processando sele็ใo de Cursos"###"Aguarde"

oGrid := TWBrowse():New( 110/*<nRow>*/, 2/*<nCol>*/, (oDlgNot:nClientWidth/2)-6/*<nWidth>*/, (oDlgNot:nClientHeight/2)-143/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, aCampos/*[\{<aHeaders>\}]*/, aSizes/*[\{<aColSizes>\}]*/, oDlgNot/*<oDlgNot>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ )
oGrid:bHeaderClick := {|x,y| AC7611rd(y) }
SetGrid()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de entrada que retorna bot๕es definidos pelo usuแrioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if ExistBlock("Ac761But")//                     nTop                      nleft
	nHeigth := ExecBlock( "Ac761But",.F.,.F., { oDlgNot:nClientHeight-52, 192 })
	lPeRet  := .T.
endif
//Botใo Sair
oBtnSair := TButton():Create(oDlgNot)
oBtnSair:cName := "oBtnSair"
oBtnSair:cCaption := "&Sair e Salvar Filtros"
if lPeRet
	oBtnSair:nLeft := (nHeigth+10)
else
	oBtnSair:nLeft := 676
endif
oBtnSair:nTop := oDlgNot:nClientHeight-61
oBtnSair:nHeight := 20
oBtnSair:nWidth := 130
oBtnSair:lShowHint := .F.
oBtnSair:lReadOnly := .F.
oBtnSair:Align := 0
oBtnSair:bAction := {|| SaveIni(),oDlgNot:End() }

oDlgNot:Activate()

Return .T.

//
//
//
Static Function SaveIni()
if File( cFileName )
	FErase( cFileName )
endif
AcaLog( cFileName, "cCurso	:= '"+cCurso+"'" )
AcaLog( cFileName, "cPerlet	:= '"+cPerlet+"'" )
AcaLog( cFileName, "cTurma	:= '"+cTurma+"'" )
AcaLog( cFileName, "cHabilitacao := '"+cHabilitacao+"'" )
AcaLog( cFileName, "cTurno	:= '"+cTurno+"'" )
AcaLog( cFileName, "cAvaliacao	:= '"+cAvaliacao+"'" )
AcaLog( cFileName, "cTipoAvalia	:= '"+cTipoAvalia+"'" )
AcaLog( cFileName, "cDisciplina	:= '"+cDisciplina+"'" )
AcaLog( cFileName, "cProfessor	:= '"+cProfessor+"'" ) 
AcaLog( cFileName, "cAtividade	:= '"+cAtividade+"'" )
AcaLog( cFileName, "cTipoAtivid	:= '"+cTipoAtivid+"'" )
Return .T.

//
//
Static Function ReadIni()
Local nHdl
Local cBuff	:= ""

if File( cFileName )
	nHdl := FOpen( cFileName, FO_READ )
	if nHdl > -1
		while LeLinha( nHdl, @cBuff ) > 0
			&(cBuff)
		end
		FClose( nHdl )
	endif
endif

Return
//
//
//
Static Function LeLinha( nHdl, cRet )
Local cBuff := " "
cRet  := ""
while FRead( nHdl, @cBuff, 1 ) > 0 .and. cBuff <> Chr(13)
	cRet += cBuff
end
// O chr(13) ja foi ignorado. agora ignora o Chr(10)
FRead( nHdl, @cBuff, 1 )
Return len(cRet)

//
//
//
Static Function LoadData()
Local cQuery := ""
Local i, nPos
Local aCBox
Local nRECNOAT  := 0

cQuery := " select "
cQuery += " 	jdb.r_e_c_n_o_ rec, "
cQuery += " 	jdb.jdb_codcur, "
cQuery += " 	jah.jah_desc, "
cQuery += " 	jdb.jdb_perlet, "
cQuery += " 	jdb.jdb_habili,	 "
cQuery += " 	jdb.jdb_turma, "
cQuery += " 	jdb.jdb_codava, "
cQuery += " 	jbq.jbq_desc, "
cQuery += " 	jdb.jdb_coddis, "
cQuery += " 	jae.jae_desc
cQuery += "    from "+RetSqlName("JDB")+" jdb, "
cQuery += " 	"+RetSqlName("JBQ")+" jbq, "
cQuery += " 	"+RetSqlName("JAE")+" jae, "
cQuery += " 	"+RetSqlName("JAH")+" jah "
cQuery += "   where jdb.jdb_filial='"+xFilial("JDB")+"' "
cQuery += "     and jdb.d_e_l_e_t_<>'*' "
cQuery += "     and jbq.jbq_filial='"+xFilial("JBQ")+"' "
cQuery += "     and jbq.d_e_l_e_t_<>'*' "
cQuery += "     and jae.jae_filial='"+xFilial("JAE")+"' "
cQuery += "     and jae.d_e_l_e_t_<>'*'   "
cQuery += "     and jah.jah_filial='"+xFilial("JAH")+"' "
cQuery += "     and jah.d_e_l_e_t_<>'*' "
cQuery += "     and jdb.jdb_codcur = jbq.jbq_codcur "
cQuery += "     and jdb.jdb_codcur = jah.jah_codigo "
cQuery += "     and jdb.jdb_perlet = jbq.jbq_perlet "
cQuery += "     and jdb.jdb_codava = jbq.jbq_codava	 "
cQuery += "     and jdb.jdb_coddis = jae.jae_codigo    "
if !empty(cCurso)
	cQuery += "     and jdb.jdb_codcur='"+cCurso+"' "
endif
if !empty(cPerlet)
	cQuery += "     and jdb.jdb_perlet='"+cPerlet+"' "
endif
if !empty(cTurma)
	cQuery += "     and jdb.jdb_turma='"+cTurma+"' "
endif
if !empty(cHabilitacao)
	cQuery += "     and jdb.jdb_habili='"+cHabilitacao+"' "
endif
if !empty(cDisciplina)
	cQuery += "     and jdb.jdb_coddis='"+cDisciplina+"' "
endif
if !empty(cProfessor)
	cQuery += "     and jbq.jbq_matprf='"+cProfessor+"' "
endif
if !empty(cAvaliacao)
	cQuery += "     and jdb.jdb_codava='"+cAvaliacao+"' "
endif  
if !empty(cAtividade)
	cQuery += "     and jdb.jdb_ativid='"+cAtividade+"' "
endif
cQuery += " group by "
cQuery += " 	jdb.r_e_c_n_o_, "
cQuery += " 	jdb.jdb_codcur, "
cQuery += " 	jah.jah_desc, "
cQuery += " 	jdb.jdb_perlet, "
cQuery += " 	jdb.jdb_habili, "
cQuery += " 	jdb.jdb_turma, "
cQuery += " 	jdb.jdb_codava, "
cQuery += " 	jbq.jbq_desc, "
cQuery += " 	jdb.jdb_coddis, "
cQuery += " 	jae.jae_desc
cQuery += " order by "
cQuery += " 	jdb.jdb_codcur, "
cQuery += " 	jdb.jdb_perlet "

cQuery := ChangeQuery( cQuery )
if Select("QRY761") > 0
	QRY761->( dbCloseArea() )
endif
dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery),"QRY761",.F.,.F.)
//Carrega variแveis de Mem๓ria
ACMMemory()

aDados := {}
QRY761->( dbGoTop() )

while QRY761->( !eof() )
	if nRECNOAT <> QRY761->REC+Val(QRY761->JDB_CODCUR)
		JDB->( dbGoTo( QRY761->REC ) )
		aAdd( aDados, Array(len(aSX3)+1) )
		for i := 1 to len( aSX3 )
			if aSX3[i,2] == "V"
				aDados[len(aDados),i] := &(aSX3[i,3])
			else
				aDados[len(aDados),i] := JDB->( FieldGet(FieldPos(aSX3[i,1])) )
			endif
			
			// Trata combobox
			if !Empty(aSX3[i,4])
				aCBox := RetSx3Box(aSX3[i,4],,,1)
				if ( nPos := aScan( aCBox, {|x| x[2] == aDados[len(aDados),i] } ) ) > 0
					aDados[len(aDados),i] := aCBox[nPos,3]
				endif
			endif
		next i
		aDados[len(aDados),len(aSX3)+1] := QRY761->REC
		nRECNOAT := QRY761->REC+Val(QRY761->JDB_CODCUR)
	endif
	QRY761->( dbSkip() )
end

if Empty( aDados )
	aAdd( aDados, Array(len(aSX3)+1) )
	for i := 1 to len( aSX3 )
		if aSX3[i,5] == "D"
			aDados[len(aDados),i] := ctod(space(8))
		elseif aSX3[i,5] == "N"
			aDados[len(aDados),i] := 0
		elseif aSX3[i,5] == "L"
			aDados[len(aDados),i] := .F.
		else
			aDados[len(aDados),i] := " "
		endif
	next i
	aDados[len(aDados),len(aSX3)+1] := 0
endif

QRY761->( dbCloseArea() )
dbSelectArea("JDB")

Return


//
//
Static Function AC7611rd(nCol)
Local nPos

nPos := aScan( aOrder, {|x| x[1] == nCol } )
if nPos == 1
	aOrder[nPos,2] := !aOrder[nPos,2]
else
	if nPos > 0
		aOrder := aDel(aOrder,nPos)
		aOrder := aSize(aOrder,Len(aOrder)-1)
	endif
	
	aOrder := aSize(aOrder,Len(aOrder)+1)
	aOrder := aIns(aOrder,1)
	aOrder[1] := {nCol, .T.}
endif

// Limita em 3 ordenacoes encadeadas para nao prejudicar performance
aOrder := aSize(aOrder,Min(Len(aOrder),3))

AC761Sort()
Return

//
//
//
Static Function AC761Sort()
Local i
Local cOrder := ""

for i := 1 to len(aOrder)
	cOrder += "x["+Alltrim(Str(aOrder[i,1]))+"] "+if(aOrder[i,2], " < ", " > ")+"y["+Alltrim(Str(aOrder[i,1]))+"] .or. ( x["+Alltrim(Str(aOrder[i,1]))+"] "+if(aOrder[i,2], " == ", " == ")+"y["+Alltrim(Str(aOrder[i,1]))+"]"
	if i < len(aOrder)
		cOrder += " .and. ( "
	endif
next i
cOrder += Repl( ")", (len(aOrder)*2)-1 )

aDados := aSort( aDados,,,&("{|x,y| "+cOrder+"}") )
SetGrid()

Return

//
//
//
Static Function SetGrid()
Local i
Local cLine
oGrid:SetArray(aDados)

// Monta dinamicamente o bLine do listbox
cLine := "{|| { "
for i := 1 to len(aCampos)
	cLine += "aDados[oGrid:nAt,"+Alltrim(Str(i))+"], "
next i
cLine := Left(cLine, Len(cLine)-2)+" } }"
oGrid:bLine := &cLine
oGrid:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACMMemory บAutor  ณDenis D. Almeida    บ Data ณ  10/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem de Variแveis de Mem๓ria                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACMMemory()
//Carrega variแveis de Mem๓ria para posterior valida็ใo nas rotinas
//SXB do sistema
M->JBR_CODCUR := iif(!empty(cCurso)			,cCurso		 	,"")
M->JBR_PERLET := iif(!empty(cPerlet)		,cPerlet		,"")
M->JBR_TURMA  := iif(!empty(cTurma)			,cTurma			,"")
M->JBR_HABILI := iif(!empty(cHabilitacao)	,cHabilitacao	,Space(Tamsx3("JBE_HABILI")[1]))
M->JBR_CODAVA := iif(!empty(cAvaliacao)		,cAvaliacao		,"")
M->JBR_CODDIS := iif(!empty(cDisciplina)	,cDisciplina	,"")
M->JBR_MATPRF := iif(!empty(cProfessor)		,cProfessor		,"") 
//JDB
M->JDB_CODCUR := iif(!empty(cCurso)			,cCurso		 	,"")
M->JDB_PERLET := iif(!empty(cPerlet)		,cPerlet		,"")
M->JDB_TURMA  := iif(!empty(cTurma)			,cTurma			,"")
M->JDB_HABILI := iif(!empty(cHabilitacao)	,cHabilitacao	,Space(Tamsx3("JBE_HABILI")[1]))
M->JDB_CODAVA := iif(!empty(cAvaliacao)		,cAvaliacao		,"")
M->JDB_CODDIS := iif(!empty(cDisciplina)	,cDisciplina	,"")
M->JDB_ATIVID := iif(!empty(cAtividade)		,cAtividade		,"")
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACLimpCampบAutor  ณDenis D. Almeida    บ Data ณ  10/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa campos ao efetuar a troca de curso                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACLimpCamp()
cDesCurso   := Space(30)
oGetDesCur:Refresh()
cPerlet		:= Space(Tamsx3("JDB_PERLET")[1])
oGetPerlet:Refresh()
cTurma		:= Space(Tamsx3("JBE_TURMA")[1])
oGetTurma:Refresh()
cHabilitacao:= Space(Tamsx3("JBE_HABILI")[1])
oGetHabili:Refresh()
cTurno		:= Space(Tamsx3("JAH_TURNO")[1])
oGetDesTurn:Refresh()
cAvaliacao	:= Space(Tamsx3("JDB_CODAVA")[1])
oGetAvalia:Refresh()
cTipoAvalia	:= Space(Tamsx3("JDB_TIPAVA")[1])
oCombTpAva:Refresh()
cDisciplina	:= Space(Tamsx3("JAE_CODIGO")[1])
oGetDisciplin:Refresh()
cProfessor	:= Space(Tamsx3("RA_MAT")[1])
oGetProfe:Refresh()
cDesAva 	:= Space(Tamsx3("JBQ_DESC")[1])
oGetDesAva:Refresh()
cDesDisc 	:= Space(Tamsx3("JAE_DESC")[1])
oGetDisDesc:Refresh()
cNomprof 	:= Space(Tamsx3("RA_NOME")[1])
oGetNome:Refresh()
cDesHab 	:= Space(Tamsx3("JDK_DESC")[1])
oGetDesHab:Refresh()
cAtividade 	:= Space(Tamsx3("JDB_ATIVID")[1])  
oGetAtivid:Refresh()
cDesAtiv    := Space(30)  
oGetDesAti:Refresh()
Return .T.