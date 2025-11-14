#INCLUDE "acaa591.ch" 
#Include "PROTHEUS.ch"
#Include "FILEIO.ch"

Static cFileName 	:= Alltrim(Subs(cUsuario,7,15))+".fal"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA591   ºAutor  ³Denis D. Almeida    º Data ³  10/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela para Manutenção e Visualização de Faltas		  		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA591()

Local aDeptos	:= {}
Local aBrowse	:= {}
Local i
Local nHeigth       := 0
Local lPeRet        := .F.
Local oBtnVis

Private Inclui		:= .F.
Private Altera		:= .F.
Private oDlgFal
Private oGrid
Private aOrder		:= {}
Private cCodFil		:= Space(TamSx3("JAH_CODIGO")[1])
Private cNomeFil	:= Space(TamSx3("JAH_DESC")[1])
Private aDados 		:= {}
Private aCampos		:= {}
Private aSizes		:= {}
Private aSX3		:= {}
Private cCadastro	:= STR0001 //"Atendimento / Consulta de Faltas"
Private aMemos 	  := 	{{ "JCH_MEMO1", "JCH_JUSTIF" }}
Private aSize	  	:= MsAdvSize(,.F.,430)
Private aObjects  	:= {}
Private aPosObj   	:= {}
Private aSizeAut  	:= MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aTelas    	:= {}
Private aRotina 	:= 	{ 	{ STR0002, "AxPesqui" , 0, 1},;	 //"Pesquisar"
							{ STR0003, "ACA590Man", 0, 2},; //"Visualizar"
							{ STR0004, "ACA590Man", 0, 3, 81},; //"Incluir"
							{ STR0005, "ACA590Man", 0, 4, 82},;   							 //"Alterar"
							{ STR0006, "ACA590Man", 0, 5, 3}}   	 	  //"Excluir"
Private oGrp1,oBtnFil,oSCurso,oSDesCur,oGetCodCur,oGetDesCur,oSPerlet,oGetPerlet,oGetTurma,oSHabili,oSDesHab,oGetHabili,oGetDesHab,oSTurno,oGetDesTurn,oSAvalia,oSDesAvali,oGetAvalia,oGetDesAva,oSTipAva,oCombTpAva,oSDisciplina,oGetDisciplin,oSDisDescr,oGetDisDesc
Private cDisciplina	:= Space(Tamsx3("JAE_CODIGO")[1])
Private cTipoAvalia	:= Space(Tamsx3("JCG_TIPO")[1])
Private cAvaliacao	:= Space(Tamsx3("JCG_CODAVA")[1])
Private cTurno		:= Space(Tamsx3("JAH_TURNO")[1])
Private cHabilitacao:= Space(Tamsx3("JBE_HABILI")[1])
Private cTurma		:= Space(Tamsx3("JBE_TURMA")[1])
Private cPerlet		:= Space(Tamsx3("JCG_PERLET")[1])
Private cCurso 		:= Space(Tamsx3("JAH_CODIGO")[1])
Private cDesCurso   := Space(30)
Private aTipAval    := {}

AjustaSX()

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

RegToMemory("JCG")
// Verifica quais campos exibir no browse
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JCG") )
while SX3->( !eof() .and. X3_ARQUIVO == "JCG" )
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
MsgRun(STR0007 ,STR0008 , { || LoadData() } ) //"Processando seleção de Cursos"###"Aguarde"

oDlgFal := MSDIALOG():Create()
oDlgFal:cName := "oDlgFal"
oDlgFal:cCaption := STR0001   //"Atendimento / Consulta de Faltas"
oDlgFal:nLeft := 0
oDlgFal:nTop := 0
oDlgFal:nWidth := aSize[5]
oDlgFal:nHeight := aSize[6]+40
oDlgFal:lShowHint := .F.
oDlgFal:lCentered := .T.
oDlgFal:bInit  := {|| SaveIni() }
oDlgFal:bValid := {|| SaveIni() }

oGrp1 := TGROUP():Create(oDlgFal)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := STR0009  //"Filtros"
oGrp1:nLeft := 4
oGrp1:nTop := 4
oGrp1:nWidth := oDlgFal:nClientWidth -10
oGrp1:nHeight := 176
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

oSCurso := TSAY():Create(oDlgFal)
oSCurso:cName := "oSCurso"
oSCurso:cCaption := STR0010 //"Cod.Curso"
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

oSDesCur := TSAY():Create(oDlgFal)
oSDesCur:cName := "oSDesCur"
oSDesCur:cCaption := STR0011 //"Descrição"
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

oGetCodCur := TGET():Create(oDlgFal)
oGetCodCur:cF3 := "JBK"
oGetCodCur:cName := "oGetCodCur"
oGetCodCur:nLeft := 12
oGetCodCur:nTop := 35
oGetCodCur:nWidth := 65
oGetCodCur:nHeight := 19
oGetCodCur:lShowHint := .F.
oGetCodCur:lReadOnly := .F.
oGetCodCur:Align := 0
oGetCodCur:cVariable := STR0012 //"cCurso"
oGetCodCur:bSetGet := {|u| If(PCount()>0,cCurso:=u,cCurso) }
oGetCodCur:lVisibleControl := .T.
oGetCodCur:lPassword := .F.
oGetCodCur:lHasButton := .F.
oGetCodCur:bvalid := {|| if(empty(cCurso),ACLimpCamp(),),(iif(!empty(cCurso),(cPerlet:=JBK->JBK_PERLET,oGetPerlet:Refresh(),cTurma:=JBK->JBK_TURMA,oGetTurma:Refresh(),cHabilitacao:=JBK->JBK_HABILI,oGetHabili:Refresh()),)),ACMMemory() }

oGetDesCur := TGET():Create(oDlgFal)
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

oSPerlet := TSAY():Create(oDlgFal)
oSPerlet:cName := "oSPerlet"
oSPerlet:cCaption := STR0013 //"PerLet/Turma"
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

oGetPerlet := TGET():Create(oDlgFal)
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

oGetTurma := TGET():Create(oDlgFal)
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

oSHabili := TSAY():Create(oDlgFal)
oSHabili:cName := "oSHabili"
oSHabili:cCaption := STR0014 //"Habilitacação"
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

oSDesHab := TSAY():Create(oDlgFal)
oSDesHab:cName := "oSDesHab"
oSDesHab:cCaption := STR0011 //"Descrição"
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

oGetHabili := TGET():Create(oDlgFal)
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

oGetDesHab := TGET():Create(oDlgFal)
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

oSTurno := TSAY():Create(oDlgFal)
oSTurno:cName := "oSTurno"
oSTurno:cCaption := STR0015 //"Turno"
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

oGetDesTurn := TGET():Create(oDlgFal)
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

oSDisciplina := TSAY():Create(oDlgFal)
oSDisciplina:cName := "oSDisciplina"
oSDisciplina:cCaption := STR0016 //"Disciplina"
oSDisciplina:nLeft := 12
oSDisciplina:nTop := 98
oSDisciplina:nWidth := 65
oSDisciplina:nHeight := 13
oSDisciplina:lShowHint := .F.
oSDisciplina:lReadOnly := .F.
oSDisciplina:Align := 0
oSDisciplina:lVisibleControl := .T.
oSDisciplina:lWordWrap := .F.
oSDisciplina:lTransparent := .F.

oSDisDescr := TSAY():Create(oDlgFal)
oSDisDescr:cName := "oSDisDescr"
oSDisDescr:cCaption := STR0011 //"Descrição"
oSDisDescr:nLeft := 119
oSDisDescr:nTop := 98
oSDisDescr:nWidth := 65
oSDisDescr:nHeight := 13
oSDisDescr:lShowHint := .F.
oSDisDescr:lReadOnly := .F.
oSDisDescr:Align := 0
oSDisDescr:lVisibleControl := .T.
oSDisDescr:lWordWrap := .F.
oSDisDescr:lTransparent := .F.

oGetDisciplin := TGET():Create(oDlgFal)
oGetDisciplin:cF3 := "J30"
oGetDisciplin:cName := "oGetDisciplin"
oGetDisciplin:nLeft := 12
oGetDisciplin:nTop := 113
oGetDisciplin:nWidth := 106
oGetDisciplin:nHeight := 19
oGetDisciplin:lShowHint := .F.
oGetDisciplin:lReadOnly := .F.
oGetDisciplin:Align := 0
oGetDisciplin:cVariable := "cDisciplina"
oGetDisciplin:bSetGet := {|u| If(PCount()>0,cDisciplina:=u,cDisciplina) }
oGetDisciplin:lVisibleControl := .T.
oGetDisciplin:lPassword := .F.
oGetDisciplin:lHasButton := .F.
oGetDisciplin:bvalid := {|| iif(cTipoAvalia==STR0017,(oGetAvalia:bWhen:={||.T.},oGetAvalia:Refresh()),(oGetAvalia:bWhen:={||.F.},oGetAvalia:Refresh())),ACMMemory() } //"Avaliacao"
oGetDisciplin:bWhen:={|| .T.}

oGetDisDesc := TGET():Create(oDlgFal)
oGetDisDesc:cName := "oGetDisDesc"
oGetDisDesc:nLeft := 119
oGetDisDesc:nTop := 113
oGetDisDesc:nWidth := 194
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

oSAvalia := TSAY():Create(oDlgFal)
oSAvalia:cName := "oSAvalia"
oSAvalia:cCaption := STR0018 //"Avaliação"
oSAvalia:nLeft := 461
oSAvalia:nTop := 98
oSAvalia:nWidth := 55
oSAvalia:nHeight := 13
oSAvalia:lShowHint := .F.
oSAvalia:lReadOnly := .F.
oSAvalia:Align := 0
oSAvalia:lVisibleControl := .T.
oSAvalia:lWordWrap := .F.
oSAvalia:lTransparent := .F.

oSDesAvali := TSAY():Create(oDlgFal)
oSDesAvali:cName := "oSDesAvali"
oSDesAvali:cCaption := STR0011 //"Descrição"
oSDesAvali:nLeft := 12
oSDesAvali:nTop := 135
oSDesAvali:nWidth := 65
oSDesAvali:nHeight := 13
oSDesAvali:lShowHint := .F.
oSDesAvali:lReadOnly := .F.
oSDesAvali:Align := 0
oSDesAvali:lVisibleControl := .T.
oSDesAvali:lWordWrap := .F.
oSDesAvali:lTransparent := .F.

oGetAvalia := TGET():Create(oDlgFal)
oGetAvalia:cF3 := "JBQ"
oGetAvalia:cName := "oGetAvalia"
oGetAvalia:nLeft := 459
oGetAvalia:nTop := 113
oGetAvalia:nWidth := 26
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
oGetAvalia:bvalid := {|| iif(!empty(cCurso) .and. !empty(cPerlet) .and. !empty(cTurma),(oCombTpAva:Refresh(),ACMMemory(),.T.),(cAvaliacao:=Space(2),oGetAvalia:Refresh(),cTipoAvalia:=Space(10),oCombTpAva:Refresh(),.T.)) }

oGetDesAva := TGET():Create(oDlgFal)
oGetDesAva:cName := "oGetDesAva"
oGetDesAva:nLeft := 12
oGetDesAva:nTop := 149
oGetDesAva:nWidth := 301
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

oSTipAva := TSAY():Create(oDlgFal)
oSTipAva:cName := "oSTipAva"
oSTipAva:cCaption := STR0019 //"Tipo Apontamento"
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

oCombTpAva := TGET():Create(oDlgFal)
oCombTpAva:cName := "oCombTpAva"
oCombTpAva:nLeft := 321
oCombTpAva:nTop := 113
oCombTpAva:nWidth := 116
oCombTpAva:nHeight := 19
oCombTpAva:lShowHint := .F.
oCombTpAva:lReadOnly := .F.
oCombTpAva:Align := 0
oCombTpAva:cVariable := "cTipoAvalia"
oCombTpAva:bSetGet := {|u| If(PCount()>0,ACaX3Combo("JCG_TIPO",Posicione("JAR",1,xFilial("JAR")+cCurso+cPerlet+cHabilitacao,"JAR_APFALT")):=u,ACaX3Combo("JCG_TIPO",Posicione("JAR",1,xFilial("JAR")+cCurso+cPerlet+cHabilitacao,"JAR_APFALT"))) }
oCombTpAva:lVisibleControl := .T.
oCombTpAva:bWhen:={||.F.}
oCombTpAva:bvalid := {|| ACMMemory() }

oBtnVis := TButton():Create(oDlgFal)
oBtnVis:cName := "oBtnVis"
oBtnVis:cCaption := "&Visualizar"
oBtnVis:nLeft := 4
oBtnVis:nTop := oDlgFal:nClientHeight-61
oBtnVis:nHeight := 20
oBtnVis:nWidth := 90
oBtnVis:lShowHint := .F.
oBtnVis:lReadOnly := .F.
oBtnVis:Align := 0
oBtnVis:bAction := {|| JCG->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA590Man("JCG",JCG->(Recno()),2,{}) }

oBtnAlt := TButton():Create(oDlgFal)
oBtnAlt:cName := "oBtnMan"
oBtnAlt:cCaption := "&Alterar"
oBtnAlt:nLeft := 100
oBtnAlt:nTop := oDlgFal:nClientHeight-61
oBtnAlt:nHeight := 20
oBtnAlt:nWidth := 90
oBtnAlt:lShowHint := .F.
oBtnAlt:lReadOnly := .F.
oBtnAlt:Align := 0
oBtnAlt:bAction := {|| JCG->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), ACA590Man("JCG",JCG->(Recno()),4,{}) } 

oBtnFil := TButton():Create(oDlgFal)
oBtnFil:cName := "oBtnFil"
oBtnFil:cCaption := STR0020 //"Atualizar dados"
oBtnFil:nLeft := 680
oBtnFil:nTop := 56
oBtnFil:nHeight := 20
oBtnFil:nWidth := 90
oBtnFil:lShowHint := .F.
oBtnFil:lReadOnly := .F.
oBtnFil:Align := 0
oBtnFil:bAction := {|| MsgRun(STR0007 ,STR0008 , { || LoadData() } ), AC591Sort() } //"Processando seleção de Cursos"###"Aguarde"

oGrid := TWBrowse():New( 94/*<nRow>*/, 2/*<nCol>*/, (oDlgFal:nClientWidth/2)-6/*<nWidth>*/, (oDlgFal:nClientHeight/2)-128/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, aCampos/*[\{<aHeaders>\}]*/, aSizes/*[\{<aColSizes>\}]*/, oDlgFal/*<oDlgFal>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ )
oGrid:bHeaderClick := {|x,y| AC5911rd(y) }
SetGrid()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada que retorna botões definidos pelo usuário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock("Ac591But")//                     nTop                      nleft
	nHeigth := ExecBlock( "Ac591But",.F.,.F., { oDlgFal:nClientHeight-52, 192 })
	lPeRet  := .T.
endif
//Botão Sair
oBtnSair := TButton():Create(oDlgFal)
oBtnSair:cName := "oBtnSair"
oBtnSair:cCaption := "&Sair e Salvar Filtros"
if lPeRet
	oBtnSair:nLeft := (nHeigth+10)
else
	oBtnSair:nLeft := 676
endif
oBtnSair:nTop := oDlgFal:nClientHeight-61
oBtnSair:nHeight := 20
oBtnSair:nWidth := 130
oBtnSair:lShowHint := .F.
oBtnSair:lReadOnly := .F.
oBtnSair:Align := 0
oBtnSair:bAction := {|| SaveIni(),oDlgFal:End() }

oDlgFal:Activate()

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
//AcaLog( cFileName, "dDAta	:= '"+cProfessor+"'" )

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
Local cQry      := ""

if empty(cCurso) .and. empty(cPerlet) .and. empty(cTurma) .and. empty(cHabilitacao) .and. empty(cDisciplina) .and. empty(cAvaliacao)
	Aviso("Aviso","Como não foram informados parâmetros iniciais para a execução dos filtros, o Ano Base considerado será "+Alltrim(Str(Year(dDatabase)))+" ",{"OK"})
	cQry += " and jar.jar_anolet = '"+Alltrim(Str(Year(dDatabase)))+"' "
endif

cQuery := " select "
cquery += " 	jcg.r_e_c_n_o_ rec, "
cquery += " 	jcg.jcg_codcur, "
cquery += " 	jah.jah_desc, "
cquery += " 	jcg.jcg_perlet, "
cquery += " 	jcg.jcg_habili,	 "
cquery += " 	jcg.jcg_turma, "
cquery += " 	jcg.jcg_codava, "
cquery += " 	jbq.jbq_desc, "
cquery += " 	jcg.jcg_discip, "
cquery += " 	jae.jae_desc, "
cquery += " 	jcg.jcg_data, "
cquery += " 	jcg.jcg_tipo "
cQuery += "    from "+RetSqlName("JCG")+" jcg left join  "
cQuery += " 	"+RetSqlName("JBQ")+" jbq on jcg.jcg_codcur = jbq.jbq_codcur "
cQuery += "     and jcg.jcg_perlet = jbq.jbq_perlet "
cQuery += "     and jcg.jcg_codava = jbq.jbq_codava "
cQuery += "     and jbq.jbq_filial='"+xFilial("JBQ")+"' "
cQuery += "     and jbq.d_e_l_e_t_<>'*', "
cQuery += " 	"+RetSqlName("JAE")+" jae, "
cQuery += " 	"+RetSqlName("JAH")+" jah, "
cQuery += " 	"+RetSqlName("JAR")+" jar "
cQuery += "   where jcg.jcg_filial='"+xFilial("JCG")+"' "
cQuery += "     and jcg.d_e_l_e_t_<>'*' "
cQuery += "     and jae.jae_filial='"+xFilial("JAE")+"' "
cQuery += "     and jae.d_e_l_e_t_<>'*'   "
cQuery += "     and jar.jar_filial='"+xFilial("JAR")+"' "
cQuery += "     and jar.d_e_l_e_t_<>'*'   "
cQuery += "     and jah.jah_filial='"+xFilial("JAH")+"' "
cQuery += "     and jah.d_e_l_e_t_<>'*' "
cQuery += "     and jcg.jcg_codcur = jah.jah_codigo "
cQuery += "     and jcg.jcg_codcur = jar.jar_codcur "
cQuery += "     and jcg.jcg_perlet = jar.jar_perlet "
cQuery += "     and jcg.jcg_habili = jar.jar_habili "
cQuery += "     and jcg.jcg_discip = jae.jae_codigo "
cQuery += "     and jah.jah_status = '1' "
if !empty(cCurso)
	cQuery += "     and jcg.jcg_codcur='"+cCurso+"' "
endif
if !empty(cPerlet)
	cQuery += "     and jcg.jcg_perlet='"+cPerlet+"' "
endif
if !empty(cTurma)
	cQuery += "     and jcg.jcg_turma='"+cTurma+"' "
endif
if !empty(cHabilitacao)
	cQuery += "     and jcg.jcg_habili='"+cHabilitacao+"' "
endif
if !empty(cDisciplina)
	cQuery += "     and jcg.jcg_discip='"+cDisciplina+"' "
endif
if !empty(cAvaliacao)
	cQuery += "     and jcg.jcg_codava='"+cAvaliacao+"' "
endif
if !empty(cQry)
	cQuery += cQry
endif
cQuery += " group by "
cQuery += " 	jcg.r_e_c_n_o_, "
cQuery += " 	jcg.jcg_codcur, "
cQuery += " 	jah.jah_desc, "
cQuery += " 	jcg.jcg_perlet, "
cQuery += " 	jcg.jcg_habili, "
cQuery += " 	jcg.jcg_turma, "
cQuery += " 	jcg.jcg_codava, "
cQuery += " 	jbq.jbq_desc, "
cQuery += " 	jcg.jcg_discip, "
cQuery += " 	jae.jae_desc, "
cQuery += " 	jcg.jcg_data, "
cQuery += " 	jcg.jcg_tipo "
cQuery += " order by "
cQuery += " 	jcg.jcg_codcur, "
cQuery += " 	jcg.jcg_perlet "

cQuery := ChangeQuery( cQuery )
if Select("QRY591") > 0
	QRY591->( dbCloseArea() )
endif
dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery),"QRY591",.F.,.F.)
//Carrega variáveis de Memória
ACMMemory()

aDados := {}
QRY591->( dbGoTop() )

while QRY591->( !eof() )
	if nRECNOAT <> QRY591->REC+Val(QRY591->JCG_CODCUR)
		JCG->( dbGoTo( QRY591->REC ) )
		aAdd( aDados, Array(len(aSX3)+1) )
		for i := 1 to len( aSX3 ) 			
			if aSX3[i,2] == "V"
				aDados[len(aDados),i] := &(aSX3[i,3])			
			else
				aDados[len(aDados),i] := JCG->( FieldGet(FieldPos(aSX3[i,1])) )
			endif
			                                         
			if Alltrim(aSX3[i,1]) $ "JCG_DCODAV"
				aDados[len(aDados),i] := Posicione("JBQ",3,xFilial("JBQ")+QRY591->JCG_CODCUR+QRY591->JCG_PERLET+QRY591->JCG_HABILI+QRY591->JCG_CODAVA,"JBQ_DESC")
			endif
			// Trata combobox
			if !Empty(aSX3[i,4])
				aCBox := RetSx3Box(aSX3[i,4],,,1)
				if ( nPos := aScan( aCBox, {|x| x[2] == aDados[len(aDados),i] } ) ) > 0
					aDados[len(aDados),i] := aCBox[nPos,3]
				endif
			endif 			
		next i
		aDados[len(aDados),len(aSX3)+1] := QRY591->REC
		nRECNOAT := QRY591->REC+Val(QRY591->JCG_CODCUR)
	endif
	QRY591->( dbSkip() )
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

QRY591->( dbCloseArea() )
dbSelectArea("JCG")

Return


//
//
Static Function AC5911rd(nCol)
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

AC591Sort()
Return

//
//
//
Static Function AC591Sort()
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACMMemory ºAutor  ³Denis D. Almeida    º Data ³  10/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de Variáveis de Memória                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACMMemory()
//Carrega variáveis de Memória para posterior validação nas rotinas
//SXB do sistema
M->JCG_CODCUR := iif(!empty(cCurso)			,cCurso		 	,"")
M->JCG_PERLET := iif(!empty(cPerlet)		,cPerlet		,"")
M->JCG_TURMA  := iif(!empty(cTurma)			,cTurma			,"")
M->JCG_HABILI := iif(!empty(cHabilitacao)	,cHabilitacao	,Space(Tamsx3("JBE_HABILI")[1]))
M->JCG_CODAVA := iif(!empty(cAvaliacao)		,cAvaliacao		,"")
M->JCG_DISCIP := iif(!empty(cDisciplina)	,cDisciplina	,"")
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACLimpCampºAutor  ³Denis D. Almeida    º Data ³  10/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limpa campos ao efetuar a troca de curso                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACLimpCamp()
cDesCurso   := Space(30)
oGetDesCur:Refresh()
cPerlet		:= Space(Tamsx3("JCG_PERLET")[1])
oGetPerlet:Refresh()
cTurma		:= Space(Tamsx3("JBE_TURMA")[1])
oGetTurma:Refresh()
cHabilitacao:= Space(Tamsx3("JBE_HABILI")[1])
oGetHabili:Refresh()
cTurno		:= Space(Tamsx3("JAH_TURNO")[1])
oGetDesTurn:Refresh()
cAvaliacao	:= Space(Tamsx3("JCG_CODAVA")[1])
oGetAvalia:Refresh()
cTipoAvalia	:= Space(Tamsx3("JCG_TIPO")[1])
oCombTpAva:Refresh()
cDisciplina	:= Space(Tamsx3("JAE_CODIGO")[1])
oGetDisciplin:Refresh()
cDesAva 	:= Space(Tamsx3("JBQ_DESC")[1])
oGetDesAva:Refresh()
cDesDisc 	:= Space(Tamsx3("JAE_DESC")[1])
oGetDisDesc:Refresh()
cDesHab 	:= Space(Tamsx3("JDK_DESC")[1])
oGetDesHab:Refresh()
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Denis D. Almeida    º Data ³  11/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste de Discionario de Dados                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza X3_VALID do campo JDA_EXASUB           	                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->( dbSetOrder(2) )  
If SX3->( dbSeek( "JCG_DCURSO" ) )                                                                             
	if !AllTrim(SX3->X3_BROWSE) == "S" .or. !AllTrim(SX3->X3_INIBRW) == 'Posicione("JAH",1,xFilial("JAH") + JCG->JCG_CODCUR,"JAH_DESC")'
		RecLock( "SX3", .F. )
		SX3->X3_BROWSE := "S"
		SX3->X3_INIBRW := 'Posicione("JAH",1,xFilial("JAH") + JCG->JCG_CODCUR,"JAH_DESC")'
 		SX3->( MsUnlock() )
 	endif    
EndIf                          

If SX3->( dbSeek( "JCG_DDISCI" ) )                                                                             
	if !AllTrim(SX3->X3_BROWSE) == "S" .or. !AllTrim(SX3->X3_INIBRW) == 'Posicione("JAE",1,xFilial("JAE") + JCG->JCG_DISCIP,"JAE_DESC")'
		RecLock( "SX3", .F. )
		SX3->X3_BROWSE := "S"
		SX3->X3_INIBRW := 'Posicione("JAE",1,xFilial("JAE") + JCG->JCG_DISCIP,"JAE_DESC")'
 		SX3->( MsUnlock() )
 	endif    
EndIf    

If SX3->( dbSeek( "JCG_DCODAV" ) )                                                                             
	if !AllTrim(SX3->X3_BROWSE) == "S" .or. !AllTrim(SX3->X3_INIBRW) == 'AC590Posic()'
		RecLock( "SX3", .F. )
		SX3->X3_BROWSE := "S"
		SX3->X3_INIBRW := "AC590Posic()"
 		SX3->( MsUnlock() )
 	endif    
EndIf                
	
Return (.T.)     