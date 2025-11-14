#Include "Acaa725.ch" 
#Include "Protheus.ch"
#INCLUDE "apwizard.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACAA725  ณ Autor ณ Alberto Deviciente    ณ Data ณ28/Nov/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Assistente de Forma de Pagamento em Lote                   ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAGE                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA725()
	
	//Funcao de processamento do Assistente de Forma de Pagamento em Lote.
	Ac725Proc()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc725Proc บAutor  ณ Alberto Deviciente บ Data ณ 28/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao de processamento do Assistente de Forma de Pagamentoบฑฑ
ฑฑบ          ณ em Lote.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cCodCur = Cur. Vigente	                                  บฑฑ
ฑฑบ          ณ cPerLet = Periodo Letivo                                   บฑฑ
ฑฑบ          ณ cHabili = Habilitacao                                      บฑฑ
ฑฑบ          ณ cTurma  = Turma                                            บฑฑ
ฑฑบ          ณ aAluLote= Array contendo os alunos                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ SIGAGE - ACAA725 / ACAA810                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac725Proc(cCodCur, cPerLet, cHabili, cTurma, aAluLote)
Local oWizard
Local oGrp1
Local oGrp2
Local oGrp3
Local oGrp4
Local oCursoFil
Local oDCursoFil
Local oPerLetFil
Local oHabiliFil
Local oDHabiliFil
Local oTurmaFil
Local oBtnLeg
Local oListServ
Local aServicos 	:= {}
Local aServsAnt  	:= {}
Local cChvCurAnt  	:= ""
Local aCodFor		:= {}
Local aGets			:= {}
Local cTexto 		:= ""
Local lMatrLote     := FunName() == "ACAA810" //Se a chamada foi feita pela rotina [Matricula em Lote]

Private cCodCurFil	:= Space(TamSx3("JAH_CODIGO")[1])
Private cDCursoFil	:= Space(TamSx3("JAH_DESC")[1])
Private cPerLetFil	:= Space(TamSx3("JBE_PERLET")[1])
Private cHabiliFil	:= Space(TamSx3("JDK_CODIGO")[1])
Private cDHabiliFil	:= Space(TamSx3("JDK_DESC")[1])
Private cTurmaFil	:= Space(TamSx3("JBE_TURMA")[1])
Private oCmbAluno
Private cCmbAluno   := ""
Private oCmbDescBol
Private cCmbDescBol := ""
Private oCmbBolsa
Private cCmbBolsa   := ""
Private oNoMarked  	:= LoadBitmap( GetResources(),'LBNO')
Private oMarked	  	:= LoadBitmap( GetResources(),'LBOK')
Private oVerde		:= LoadBitmap( GetResources(), "BR_VERDE"    )
Private oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO"  )
Private oListAlu
Private aAlunos  	:= {}
Private aAlunAnt  	:= {}
Private aHeader 	:= {}
Private oCmbFor
Private nFolder 	:= 1

if lMatrLote //Se a chamada foi feita pela rotina [Matricula em Lote]
	cCodCurFil := cCodCur
	cPerLetFil := cPerLet
	cHabiliFil := cHabili
	cTurmaFil  := cTurma
	aAlunos    := aClone(aAluLote)
	cDCursoFil := Posicione("JAH",1,xFilial("JAH")+cCodCurFil, "JAH_DESC")
	cDHabiliFil:= Posicione("JDK",1,xFilial("JDK")+cHabiliFil, "JDK_DESC")
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjuste de Dicionario de Dadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX()


cTexto := STR0001+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10) //"O assistente irแ auxiliแ-lo no processo de associa็ใo de plano de pagamento em lote para alunos."
cTexto += STR0002 //"O(s) servi็o(s) e a(s) forma(s) de pagamento escolhido(s) serใo associados a todos os responsแveis dos alunos selecionados."

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrimeiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard := APWizard():New( STR0003/*<chTitle>*/, ""/*<chMsg>*/, STR0004/*<cTitle>*/, cTexto/*<cText>*/, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ ) //"Assistente de plano de pagamento em lote"###"Plano de Pagamento em Lote"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSegundo painel ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0005/*<chTitle>*/, STR0006/*<chMsg>*/,{ ||.T.}/*<bBack>*/, {|| if(A725VerDif(cChvCurAnt,aServsAnt,aServicos),A725VlPan2(@oListServ, @aServicos, lMatrLote),.T.) }/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) //"Curso e Servi็os"###"Passo 01 - Selecione o curso e o(s) servi็o(s) que serใo considerados no processamento, e clique em <Avan็ar>"


    //------- Curso -------------------------------------
	oGrp1 := TGROUP():Create(oWizard:oMPanel[2])
	oGrp1:cName := "oGrp1"
	oGrp1:cCaption := " "+STR0007+" " //Curso
	oGrp1:nLeft := 0
	oGrp1:nTop := 0
	oGrp1:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
	oGrp1:nHeight := 100
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.

	TSay():New( 05/*<nRow>*/, 007/*<nCol>*/, {|| STR0008 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"C๓d. Curso"
	TSay():New( 05/*<nRow>*/, 050/*<nCol>*/, {|| STR0009 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Desc. Curso"
	TSay():New( 05/*<nRow>*/, 250/*<nCol>*/, {|| STR0010 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Per. Letivo"
	TSay():New( 25/*<nRow>*/, 007/*<nCol>*/, {|| STR0011 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Habilita็ใo"
	TSay():New( 25/*<nRow>*/, 050/*<nCol>*/, {|| STR0012 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Desc. Habilita็ใo"
	TSay():New( 25/*<nRow>*/, 250/*<nCol>*/, {|| STR0013 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) ///"Turma"

	//Campo - Cod. Curso
	oCursoFil := TGET():Create(oWizard:oMPanel[2])
	oCursoFil:cName := "oCursoFil"
	oCursoFil:nLeft := 13
	oCursoFil:nTop := 24
	oCursoFil:nWidth := 65
	oCursoFil:nHeight := 21
	oCursoFil:lShowHint := .F.
	oCursoFil:lReadOnly := .F.
	oCursoFil:Align := 0
	oCursoFil:cVariable := "cCodCurFil"
	oCursoFil:bSetGet := {|u| If(PCount()>0,cCodCurFil:=u,cCodCurFil) }
	oCursoFil:lVisibleControl := .T.
	oCursoFil:lPassword := .F.
	oCursoFil:lHasButton := .F.
	oCursoFil:PICTURE := "@!"
	oCursoFil:cF3 := "JBK001"
	oCursoFil:bValid := {|| A725VlCur() }
	oCursoFil:bLostFocus := {|| A725Trigger("cCodCurFil") }
	oCursoFil:bWhen := {|| !lMatrLote}
	

	//Campo - Desc. Curso
	oDCursoFil := TGET():Create(oWizard:oMPanel[2])
	oDCursoFil:cName := "oDCursoFil"
	oDCursoFil:nLeft := 100
	oDCursoFil:nTop := 24
	oDCursoFil:nWidth := 380
	oDCursoFil:nHeight := 21
	oDCursoFil:lShowHint := .F.
	oDCursoFil:lReadOnly := .F.
	oDCursoFil:Align := 0
	oDCursoFil:cVariable := "cDCursoFil"
	oDCursoFil:bSetGet := {|u| If(PCount()>0,cDCursoFil:=u,cDCursoFil) }
	oDCursoFil:lVisibleControl := .T.
	oDCursoFil:lPassword := .F.
	oDCursoFil:lHasButton := .F.
	oDCursoFil:PICTURE := "@!"
	oDCursoFil:bWhen := {|| .F.}
	
	//Campo - Per. Letivo
	oPerLetFil := TGET():Create(oWizard:oMPanel[2])
	oPerLetFil:cName := "oPerLetFil"
	oPerLetFil:nLeft := 500
	oPerLetFil:nTop := 24
	oPerLetFil:nWidth := 20
	oPerLetFil:nHeight := 21
	oPerLetFil:lShowHint := .F.
	oPerLetFil:lReadOnly := .F.
	oPerLetFil:Align := 0
	oPerLetFil:cVariable := "cPerLetFil"
	oPerLetFil:bSetGet := {|u| If(PCount()>0,cPerLetFil:=u,cPerLetFil) }
	oPerLetFil:lVisibleControl := .T.
	oPerLetFil:lPassword := .F.
	oPerLetFil:lHasButton := .F.
	oPerLetFil:PICTURE := "@!"
	oPerLetFil:bValid := {|| A725VlPer() }
	oPerLetFil:bWhen := {|| !lMatrLote .and. !Empty(cCodCurFil) }
	
	//Campo - Habilitacao
	oHabiliFil := TGET():Create(oWizard:oMPanel[2])
	oHabiliFil:cName := "oHabiliFil"
	oHabiliFil:nLeft := 13
	oHabiliFil:nTop := 65
	oHabiliFil:nWidth := 65
	oHabiliFil:nHeight := 21
	oHabiliFil:lShowHint := .F.
	oHabiliFil:lReadOnly := .F.
	oHabiliFil:Align := 0
	oHabiliFil:cVariable := "cHabiliFil"
	oHabiliFil:bSetGet := {|u| If(PCount()>0,cHabiliFil:=u,cHabiliFil) }
	oHabiliFil:lVisibleControl := .T.
	oHabiliFil:lPassword := .F.
	oHabiliFil:lHasButton := .F.
	oHabiliFil:PICTURE := "@!"
	oHabiliFil:cF3 := "JDK002"
	oHabiliFil:bValid := {|| A725VlHab() }
	oHabiliFil:bWhen := {|| !lMatrLote .and. !Empty(cCodCurFil) }
	oHabiliFil:bLostFocus := {|| A725Trigger("cHabiliFil") }
	
	//Campo - Desc. Habilitacao
	oDHabiliFil := TGET():Create(oWizard:oMPanel[2])
	oDHabiliFil:cName := "oDHabiliFil"
	oDHabiliFil:nLeft := 100
	oDHabiliFil:nTop := 65
	oDHabiliFil:nWidth := 380
	oDHabiliFil:nHeight := 21
	oDHabiliFil:lShowHint := .F.
	oDHabiliFil:lReadOnly := .F.
	oDHabiliFil:Align := 0
	oDHabiliFil:cVariable := "cDHabiliFil"
	oDHabiliFil:bSetGet := {|u| If(PCount()>0,cDHabiliFil:=u,cDHabiliFil) }
	oDHabiliFil:lVisibleControl := .T.
	oDHabiliFil:lPassword := .F.
	oDHabiliFil:lHasButton := .F.
	oDHabiliFil:PICTURE := "@!"
	oDHabiliFil:bWhen := {|| .F.}
	
	//Campo - Turma
	oTurmaFil := TGET():Create(oWizard:oMPanel[2])
	oTurmaFil:cName := "oTurmaFil"
	oTurmaFil:nLeft := 500
	oTurmaFil:nTop := 65
	oTurmaFil:nWidth := 30
	oTurmaFil:nHeight := 21
	oTurmaFil:lShowHint := .F.
	oTurmaFil:lReadOnly := .F.
	oTurmaFil:Align := 0
	oTurmaFil:cVariable := "cTurmaFil"
	oTurmaFil:bSetGet := {|u| If(PCount()>0,cTurmaFil:=u,cTurmaFil) }
	oTurmaFil:lVisibleControl := .T.
	oTurmaFil:lPassword := .F.
	oTurmaFil:lHasButton := .F.
	oTurmaFil:PICTURE := "@!"
	oTurmaFil:bWhen := {|| !lMatrLote .and. !Empty(cCodCurFil) }
	oTurmaFil:bValid := {|| A725VlTur() }
	
	
    //------- Servicos -------------------------------------
	oGrp2 := TGROUP():Create(oWizard:oMPanel[2])
	oGrp2:cName := "oGrp2"
	oGrp2:cCaption := " "+STR0014+" " //"Servi็os"
	oGrp2:nLeft := 0
	oGrp2:nTop := 110
	oGrp2:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
	oGrp2:nHeight := 160
	oGrp2:lShowHint := .F.
	oGrp2:lReadOnly := .F.
	oGrp2:Align := 0
	oGrp2:lVisibleControl := .T.
	
	TSay():New( 62/*<nRow>*/, 007/*<nCol>*/, {|| STR0015 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Selecione os servi็os a serem associados no plano de pagamento"
	
	//Alimenta o Array com os servicos disponiveis
    aServicos := Ac725Servs()
    
    //ListBox - Servicos
    oListServ := TWBrowse():New( 70, 7, oWizard:oMPanel[2]:nClientHeight-3, 060, {|| }, {"",STR0016, STR0017}, {}, oWizard:oMPanel[2],,,,,,,,,,,,,,.T.,,,,,) //"Codigo"###"Descri็ใo"
	
	if Len(aServicos) == 0
		aAdd(aServicos, {.F., "", ""} )
	endif
	oListServ:SetArray( aServicos )
	oListServ:bLine := {||	{if(aServicos[oListServ:nAt, 1], oMarked, oNoMarked),;	// Flag de marcacao
								aServicos[oListServ:nAt, 2], ;	// Cod. Servico
								aServicos[oListServ:nAt, 3]} }	// Desc. Servico

    oListServ:blDblClick := { || A725MkServ(@oListServ, @aServicos) }

    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTerceiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    
oWizard:NewPanel( STR0018/*<chTitle>*/, STR0019/*<chMsg>*/, { || A725AtuVar(@cChvCurAnt,@aServsAnt,aServicos) }/*<bBack>*/, {|| A725VlPan3(@aServicos,@oListServ) .and. A725Folder(@oWizard,@aServicos,@aCodFor,@aGets) }/*<bNext>*/, {|| .F. }/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) //"Sele็ใo de alunos"###"Passo 02 - Selecione o(s) aluno(s) desejado(s), e clique em <Avan็ar>"

    //------- Alunos -------------------------------------
	oGrp3 := TGROUP():Create(oWizard:oMPanel[3])
	oGrp3:cName := "oGrp3"
	oGrp3:cCaption := " "+STR0020+" " //"Alunos"
	oGrp3:nLeft := 0
	oGrp3:nTop := 0
	oGrp3:nWidth := oWizard:oMPanel[3]:nClientWidth - 4
	oGrp3:nHeight := 275
	oGrp3:lShowHint := .F.
	oGrp3:lReadOnly := .F.
	oGrp3:Align := 0
	oGrp3:lVisibleControl := .T.

	//"Ordenar por:"
	TSay():New( 07/*<nRow>*/, 007/*<nCol>*/, {|| STR0021 }/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 40/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Ordenar por:"
	
	//Combo - "Ordenar por"
	oCmbAluno:= TCOMBOBOX():Create(oWizard:oMPanel[3])
	oCmbAluno:cName := "oCmbAluno"
	oCmbAluno:nLeft := 14
	oCmbAluno:nTop := 29
	oCmbAluno:nWidth := 70
	oCmbAluno:nHeight := 21
	oCmbAluno:lShowHint := .F.
	oCmbAluno:lReadOnly := .F.
	oCmbAluno:Align := 0
	oCmbAluno:cVariable := "cCmbAluno"
	oCmbAluno:bSetGet := {|u| If(PCount()>0,cCmbAluno:=u,cCmbAluno) }
	oCmbAluno:lVisibleControl := .T.
	oCmbAluno:aItems := {STR0022, STR0023} //"1=R.A."###"2=Nome"
	oCmbAluno:bChange := {|| A725OrdAlu(Subs(cCmbAluno,1,1)) }
	
	//"Calcula desconto de bolsa de estudo?"
	TSay():New( 07/*<nRow>*/, 50/*<nCol>*/, {|| STR0024 }/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 100/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Calcula desc. de bolsa de estudo?"

	//Combo - "Calcula desconto de bolsa de estudo?"
	oCmbDescBol:= TCOMBOBOX():Create(oWizard:oMPanel[3])
	oCmbDescBol:cName := "oCmbDescBol"
	oCmbDescBol:nLeft := 100
	oCmbDescBol:nTop := 29
	oCmbDescBol:nWidth := 100
	oCmbDescBol:nHeight := 21
	oCmbDescBol:lShowHint := .F.
	oCmbDescBol:lReadOnly := .F.
	oCmbDescBol:Align := 0
	oCmbDescBol:cVariable := "cCmbDescBol"
	oCmbDescBol:bSetGet := {|u| If(PCount()>0,cCmbDescBol:=u,cCmbDescBol) }
	oCmbDescBol:lVisibleControl := .T.
	oCmbDescBol:aItems := {"", STR0025, STR0026} //"1=Sim"###"2=Nใo"
	oCmbDescBol:bChange := {|| A725ChngCmb() }
	
	//"Questiona desconto de bolsa de estudo?"
	TSay():New( 07/*<nRow>*/, 145/*<nCol>*/, {|| STR0027 }/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 100/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Questiona desc. de bolsa de estudo?"

	//Combo - "Questiona desconto de bolsa de estudo?"
	oCmbBolsa:= TCOMBOBOX():Create(oWizard:oMPanel[3])
	oCmbBolsa:cName := "oCmbBolsa"
	oCmbBolsa:nLeft := 290
	oCmbBolsa:nTop := 29
	oCmbBolsa:nWidth := 100
	oCmbBolsa:nHeight := 21
	oCmbBolsa:lShowHint := .F.
	oCmbBolsa:lReadOnly := .F.
	oCmbBolsa:Align := 0
	oCmbBolsa:cVariable := "cCmbBolsa"
	oCmbBolsa:bSetGet := {|u| If(PCount()>0,cCmbBolsa:=u,cCmbBolsa) }
	oCmbBolsa:lVisibleControl := .T.
	oCmbBolsa:aItems := {"", STR0025, STR0026} //"1=Sim"###"2=Nใo"
	oCmbBolsa:bWhen := {|| cCmbDescBol == "1" }
	
	//Botao - Legenda
	oBtnLeg := TButton():Create(oWizard:oMPanel[3])
	oBtnLeg:cName := "oBtnLeg"
	oBtnLeg:cCaption := STR0028 //"Legenda" 
	oBtnLeg:nLeft := 490
	oBtnLeg:nTop  := 29
	oBtnLeg:nHeight := 22
	oBtnLeg:nWidth := 70
	oBtnLeg:lShowHint := .F.
	oBtnLeg:lReadOnly := .F.
	oBtnLeg:Align := 0
	oBtnLeg:bAction := {|| A725LegAlu() } 

	TSay():New( 28/*<nRow>*/, 007/*<nCol>*/, {|| STR0029 }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 100/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Selecione o(s) aluno(s) desejado(s):"
    
    //ListBox - Alunos
    oListAlu := TWBrowse():New( 35, 7, oWizard:oMPanel[3]:nClientHeight-3, 98, {|| }, {"","", STR0030, STR0031}, {}, oWizard:oMPanel[3],,,,,,,,,,,,,,.T.,,,,,) //"RA"###"Nome"
    oListAlu:bHeaderClick := {|x,y| if(y==2, A725MkAll(),nil) }
    
    if !lMatrLote
		aAlunos:= {}
	endif
	if Len(aAlunos) == 0
		aAdd(aAlunos, {oVerde, .F., "", ""} )
	endif
	oListAlu:SetArray( aAlunos )
	oListAlu:bLine := {||	{ aAlunos[oListAlu:nAt,1],;								//SITUAC
								if(aAlunos[oListAlu:nAt,2], oMarked, oNoMarked),;	//Flag de marcacao
								aAlunos[oListAlu:nAt,3],;							//RA
								aAlunos[oListAlu:nAt,4]} }							//NOME

    oListAlu:blDblClick := { || A725MkAlun() }


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuarto painel  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    
oWizard:NewPanel( STR0032/*<chTitle>*/, STR0033/*<chMsg>*/, /*<bBack>*/, {|| A725VlPan4(@aServicos,@aCodFor,@aGets) }/*<bNext>*/, {|| .F. }/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) //"Sele็ใo da forma de pagamento"###"Passo 03 - Selecione a forma de pagamento desejada, e clique em <Avan็ar>"
	
    //------- Formas de Pagamento -------------------------------------
	oGrp4 := TGROUP():Create(oWizard:oMPanel[4])
	oGrp4:cName := "oGrp4"
	oGrp4:cCaption := " "+STR0034+" " //"Formas de Pagamento"
	oGrp4:nLeft := 0
	oGrp4:nTop := 0
	oGrp4:nWidth := oWizard:oMPanel[4]:nClientWidth - 4
	oGrp4:nHeight := 275
	oGrp4:lShowHint := .F.
	oGrp4:lReadOnly := .F.
	oGrp4:Align := 0
	oGrp4:lVisibleControl := .T.

	TSay():New( 07/*<nRow>*/, 007/*<nCol>*/, {|| STR0035 }	/*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 170/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Selecione a forma de pagamento desejada para cada servi็o abaixo:"
	
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuinto painel  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0036/*<chTitle>*/, ""/*<chMsg>*/, {|| .F.}/*<bBack>*/, /*<bNext>*/, /*<bFinish>*/, /*<.lPanel.>*/, {|| A725Botoes(@oWizard) }/*<bExecute>*/ ) //"Concluํdo"

	TSay():New( 25/*<nRow>*/, 007/*<nCol>*/, {|| STR0037 }	/*<{cText}>*/, oWizard:oMPanel[5]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	 //"Processamento finalizado com sucesso. Clique em <Finalizar>"

oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725MkServบAutor  ณ Alberto Deviciente บ Data ณ 28/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a marcacao do servico selecionado.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725MkServ(oListServ, aServicos)

if !empty(aServicos[oListServ:nAt,2])
	aServicos[oListServ:nAt,1] := !aServicos[oListServ:nAt,1]
	oListServ:Refresh()
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AjustaSX บAutor  ณ Alberto Deviciente บ Data ณ 28/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua manutencao no dicionario de dados.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()
Local aEstrut 	:= {}
Local aSXB 		:= {}
Local i 		:= 0
Local j 		:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine estrutura do arrayณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEstrut:= {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM", "XB_WCONTEM"}


dbSelectArea("SXB")
SXB->(dbSetOrder(1)) //XB_ALIAS+XB_TIPO+XB_SEQ	

if SXB->( !dbSeek("JBK001") )

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria a consulta padrao JBK001ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aSXB,{	"JBK001","1","01","DB",; 	// ALIAS, TIPO, SEQ, COLUNA
				"Cur. Vig. X Per. Let",;	// DESCRI
				"Cur. Vig. X Per. Let",;	// DESC SPA
				"Cur. Vig. X Per. Let",;	// DESC ENG
				"JBK", "" })				// CONTEM, WCONTEM

	aAdd(aSXB,{	"JBK001","2","01","01",;	// ALIAS, TIPO, SEQ, COLUNA
				"Codigo",;					// DESCRI
				"Codigo",;					// DESC SPA
				"Codigo",;					// DESC ENG
				"", "" })					// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","4","01","01",;	// ALIAS, TIPO, SEQ, COLUNA
				"Cod Curso",;				// DESCRI
				"Cod Curso",;				// DESC SPA
				"Cod Curso",;				// DESC ENG
				"JBK->JBK_CODCUR", "" })	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","4","01","02",;	// ALIAS, TIPO, SEQ, COLUNA
				"Desc. Curso",;				// DESCRI
				"Desc. Curso",;				// DESC SPA
				"Desc. Curso",;				// DESC ENG
				'Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR,"JAH_DESC")', "" }) // CONTEM, WCONTEM

	aAdd(aSXB,{	"JBK001","4","01","03",;	// ALIAS, TIPO, SEQ, COLUNA
				"Per. Letivo",;			   	// DESCRI
				"Per. Letivo",;				// DESC SPA
				"Per. Letivo",;	   			// DESC ENG
				"JBK->JBK_PERLET", "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","4","01","04",;	// ALIAS, TIPO, SEQ, COLUNA
				"Cod. Habilitacao",;		// DESCRI
				"Cod. Habilitacao",;		// DESC SPA
				"Cod. Habilitacao",;		// DESC ENG
				"JBK->JBK_HABILI", "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","4","01","05",;	// ALIAS, TIPO, SEQ, COLUNA
				"Desc. Habilitacao",;		// DESCRI
				"Desc. Habilitacao",;		// DESC SPA
				"Desc. Habilitacao",;		// DESC ENG
				'Posicione("JDK",1,xFilial("JDK")+JBK->JBK_HABILI,"JDK_DESC")', "" }) // CONTEM, WCONTEM
	
	aAdd(aSXB,{	"JBK001","4","01","06",;	// ALIAS, TIPO, SEQ, COLUNA
				"Turma",;					// DESCRI
				"Turma",;					// DESC SPA
				"Turma",;					// DESC ENG
				"JBK->JBK_TURMA", "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","4","01","07",;	// ALIAS, TIPO, SEQ, COLUNA
				"Ano Letivo",;				// DESCRI
				"Ano Letivo",;				// DESC SPA
				"Ano Letivo",;				// DESC ENG
				'Posicione("JAR",1,xFilial("JAR") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI,"JAR_ANOLET")', "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","4","01","08",;	// ALIAS, TIPO, SEQ, COLUNA
				"Periodo do Ano",;			// DESCRI
				"Periodo do Ano",;			// DESC SPA
				"Periodo do Ano",;			// DESC ENG
				'Posicione("JAR",1,xFilial("JAR") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI,"JAR_PERIOD")', "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","5","01","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				"JBK->JBK_CODCUR", "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","5","02","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				'Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR,"JAH_DESC")', "" }) // CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","5","03","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				"JBK->JBK_PERLET", "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","5","04","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				"JBK->JBK_HABILI", "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","5","05","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				'Posicione("JDK",1,xFilial("JDK")+JBK->JBK_HABILI,"JDK_DESC")', "" }) // CONTEM, WCONTEM

	aAdd(aSXB,{	"JBK001","5","06","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				"JBK->JBK_TURMA", "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JBK001","6","01","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				"A725FilCur()", "" }) 		// CONTEM, WCONTEM
					
endif


if SXB->( !dbSeek("JDK002") )

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria a consulta padrao JBK001ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aSXB,{	"JDK002","1","01","DB",; 	// ALIAS, TIPO, SEQ, COLUNA
				"Habilitacao",;				// DESCRI
				"Habilitacao",;				// DESC SPA
				"Habilitacao",;				// DESC ENG
				"JDK", "" })				// CONTEM, WCONTEM

	aAdd(aSXB,{	"JDK002","2","01","01",;	// ALIAS, TIPO, SEQ, COLUNA
				"Codigo",;					// DESCRI
				"Codigo",;					// DESC SPA
				"Codigo",;					// DESC ENG
				"", "" })					// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JDK002","4","01","01",;	// ALIAS, TIPO, SEQ, COLUNA
				"Codigo",;				// DESCRI
				"Codigo",;				// DESC SPA
				"Codigo",;				// DESC ENG
				"JDK->JDK_CODIGO", "" })	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JDK002","4","01","02",;	// ALIAS, TIPO, SEQ, COLUNA
				"Descricao",;				// DESCRI
				"Descricao",;				// DESC SPA
				"Descricao",;				// DESC ENG
				"JDK->JDK_DESC", "" }) // CONTEM, WCONTEM

	aAdd(aSXB,{	"JDK002","5","01","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				"JDK->JDK_CODIGO", "" }) 	// CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JDK002","5","02","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				"JDK->JDK_DESC", "" }) // CONTEM, WCONTEM
				
	aAdd(aSXB,{	"JDK002","6","01","",;		// ALIAS, TIPO, SEQ, COLUNA
				"",;						// DESCRI
				"",;						// DESC SPA
				"",;						// DESC ENG
				"A725FilHab()", "" }) 	// CONTEM, WCONTEM
				
endif


For i := 1 To Len(aSXB)
	RecLock("SXB",.T.)
	For j:=1 To Len(aSXB[i])
		If FieldPos(aEstrut[j]) > 0
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	SXB->( MsUnLock() )
Next i

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725FilCurบAutor  ณ Alberto Deviciente บ Data ณ 28/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltro utilizado na consulta padrao JBK001                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A725FilCur()
Local lRet 		:= .F.
Local aAreaAnt 	:= GetArea()

dbSelectArea("JAH")
JAH->( dbSetOrder(1) ) //JAH_FILIAL+JAH_CODIGO
lRet :=  JAH->( dbSeek(xFilial("JAH")+JBK->JBK_CODCUR ) ) .and. JAH->JAH_TPPARC == "2" .and. JAH->JAH_VALOR == "1"
 
RestArea(aAreaAnt)

dbSelectArea("JBK")

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725FilHabบAutor  ณ Alberto Deviciente บ Data ณ 28/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltro utilizado na consulta padrao JDK002                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A725FilHab()
Local lRet 		:= .F.
Local aAreaAnt 	:= GetArea()

dbSelectArea("JAR")
JAR->( dbSetOrder(1) ) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
lRet :=  JAR->( dbSeek(xFilial("JAR")+cCodCurFil+cPerLetFil+JDK->JDK_CODIGO) )
 
RestArea(aAreaAnt)

dbSelectArea("JDK")

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725VlCur บAutor  ณ Alberto Deviciente บ Data ณ 28/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a validacao do cod. do curso informado.             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725VlCur()
Local lRet := .T.

dbSelectArea("JAH")

if !empty(cCodCurFil)
	lRet := ExistCpo("JAH",cCodCurFil,1)
	if lRet
		JAH->( dbSetOrder(1) ) //JAH_FILIAL+JAH_CODIGO
		JAH->( dbSeek(xFilial("JAH")+cCodCurFil ) )
		if JAH->JAH_TPPARC <> "2" //Verifica se nao eh um curso configurado como FORMAS DE PAGAMENTO
			Aviso(STR0038, STR0039, {"Ok"}) //"Aten็ใo"###"Somente ้ possํvel selecionar cursos cujo parcelamento esteja configurado como Formas de Pagamento."
			lRet := .F.
		endif
	endif
	if lRet .and. JAH->JAH_VALOR == "2" //Verifica se o curso cobra valor ou nao
		Aviso(STR0038, STR0040, {"Ok"}) //"Aten็ใo"###"O curso informado nใo estแ configurado para cobrar valor."
		lRet := .F.	
	endif
else
	cDCursoFil	:= Space(TamSx3("JAH_DESC")[1])
	cPerLetFil	:= Space(TamSx3("JBE_PERLET")[1])
	cHabiliFil	:= Space(TamSx3("JDK_CODIGO")[1])
	cDHabiliFil	:= Space(TamSx3("JDK_DESC")[1])
	cTurmaFil	:= Space(TamSx3("JBE_TURMA")[1])
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725VlPer บAutor  ณ Alberto Deviciente บ Data ณ 29/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a validacao do periodo letivo informado.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725VlPer()
Local aAreaAnt 	:= GetArea()
Local lRet 		:= .T.

if !empty(cPerLetFil)
	dbSelectArea("JAR")
	JAR->( dbSetOrder(1) ) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
	lRet := JAR->( dbSeek(xFilial("JAR")+cCodCurFil+cPerLetFil) )
	if !lRet
		Aviso(STR0038, STR0041, {"Ok"}) //"Aten็ใo"###"Nใo existe este perํodo letivo para o curso informado."
	endif
endif

RestArea(aAreaAnt)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725VlHab บAutor  ณ Alberto Deviciente บ Data ณ 29/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a validacao da habilitacao informada.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725VlHab()
Local lRet 		:= .T.

if !empty(cHabiliFil)
	dbSelectArea("JAR")
	JAR->( dbSetOrder(1) ) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
	lRet :=  JAR->( dbSeek(xFilial("JAR")+cCodCurFil+cPerLetFil+cHabiliFil) )
endif

if !lRet
	Aviso(STR0038, STR0042, {"Ok"}) //"Aten็ใo"###"Nใo existe esta habilita็ใo para o curso e perํodo letivo informado."
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725VlTur บAutor  ณ Alberto Deviciente บ Data ณ 29/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a validacao da turma informada.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725VlTur()
Local aAreaAnt 	:= GetArea()
Local lRet 		:= .T.
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()

if !empty(cTurmaFil)
	cQuery := " SELECT JBO_TURMA "
	cQuery += "   FROM "+RetSQLName("JBO")
	cQuery += "  WHERE JBO_FILIAL = '"+xFilial("JBO")+"' "
	cQuery += "    AND JBO_CODCUR = '"+cCodCurFil+"' "
	cQuery += "    AND JBO_PERLET = '"+cPerLetFil+"' "
	cQuery += "    AND JBO_TURMA  = '"+cTurmaFil+"' "
	cQuery += "    AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	lRet := (cAlias)->( !EoF() )
	
	if !lRet
		Aviso(STR0038, STR0043, {"Ok"}) //"Aten็ใo"###"Nใo existe esta turma para o curso e perํodo letivo informado."
	endif
	
	(cAlias)->( dbCloseArea() )

endif

RestArea(aAreaAnt)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725TriggerบAutor ณ Alberto Deviciente บ Data ณ 29/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Trigger para atualizar os campos de Descricao              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725Trigger(cCampo)

if cCampo == "cCodCurFil"
	cDCursoFil := Posicione("JAH",1,xFilial("JAH")+cCodCurFil, "JAH_DESC")
elseif cCampo == "cHabiliFil"
	cDHabiliFil := Posicione("JDK",1,xFilial("JDK")+cHabiliFil, "JDK_DESC")
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc725ServsบAutor  ณ Alberto Deviciente บ Data ณ 29/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca os servicos disponiveis para montar a lista          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ac725Servs()
Local aAreaAnt 	:= GetArea()
Local aRet 		:= {}
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()

cQuery := " SELECT JI7_CODSER, JI7_DESSER, JI7_TIPO "
cQuery += "   FROM "+RetSQLName("JI7")+" JI7 "
cQuery += "  WHERE JI7_FILIAL = '"+xFilial("JI7")+"' "
cQuery += "   AND (JI7_CODSER = '001' OR JI7_CODSER > '499') " //Servico: 001=Mensalidade;    >499=Outros
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JI7_CODSER "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

while (cAlias)->( !EoF() )
	aAdd(aRet, { .F., (cAlias)->JI7_CODSER, (cAlias)->JI7_DESSER } )
	(cAlias)->( dbSkip() )
end

(cAlias)->( dbCloseArea() )

RestArea(aAreaAnt)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725VlPan2บAutor  ณ Alberto Deviciente บ Data ณ 29/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida dados informados no painel 02                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725VlPan2(oListServ, aServicos, lMatrLote)
Local lRet 	:= .F.
Local nInd 	:= 0

if empty(cCodCurFil)
	Aviso(STR0038, STR0044, {"Ok"}) //"Aten็ใo"###"Informe o curso desejado."
	Return .F.
endif

if empty(cPerLetFil)
	Aviso(STR0038, STR0045, {"Ok"}) //"Aten็ใo"###"Informe o perํodo letivo desejado."
	Return .F.
endif

if empty(cTurmaFil)
	Aviso(STR0038, STR0046, {"Ok"}) //"Aten็ใo"###"Informe a turma desejada."
	Return .F.
endif

//Verifica se foi selecionado pelo menos um servico
for nInd:=1 to len(aServicos)
	if aServicos[nInd,1]
		lRet := .T.
		exit
	endif
next nInd

if !lRet
	Aviso(STR0038, STR0047, {"Ok"}) //"Aten็ใo"###"Deve ser selecionado pelo menos um servi็o."
else
	if !lMatrLote
		//Busca os alunos do curso informado
		Processa( { |lEnd| lRet := Ac725Alu(@aServicos, @oListServ) }, STR0048 ) //"Buscando alunos..."
	endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Ac725Alu บAutor  ณ Alberto Deviciente บ Data ณ 29/Nov/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca os alunos matriculados e pre-matriculados no curso   บฑฑ
ฑฑบ          ณ informado                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ac725Alu(aServicos,oListServ)
Local aAreaAnt 	:= GetArea()
Local lRet 		:= .F.
Local nInd 		:= 0
Local nCount 	:= 0
Local cQuery 	:= ""
Local cCodServ  := ""
Local cDescServ := ""
Local cServs 	:= ""
Local lTemAlunos:= .F.

//Busca os alunos do curso, periodo letivo, habilitacao e turma informados
cQuery := " SELECT JBE_SITUAC, JBE_NUMRA, JA2_NOME "
cQuery += "  FROM "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JA2")+" JA2 "
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   AND JA2_FILIAL = '"+xFilial("JA2")+"' "
cQuery += "   AND JBE_NUMRA  = JA2_NUMRA "
cQuery += "   AND JBE_CODCUR = '"+cCodCurFil+"' "
cQuery += "   AND JBE_PERLET = '"+cPerLetFil+"' "
cQuery += "   AND JBE_HABILI = '"+cHabiliFil+"' "
cQuery += "   AND JBE_TURMA  = '"+cTurmaFil+"' "
cQuery += "   AND ((JBE_ATIVO = '1' AND JBE_SITUAC = '2') OR (JBE_ATIVO = '2' AND JBE_SITUAC = '1')) " //Matriculado ou Pre-Matriculado
cQuery += "   AND JBE.D_E_L_E_T_ = ' ' "
cQuery += "   AND JA2.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY JBE_NUMRA "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYA725", .F., .F. )

QRYA725->( dbEval( {|| nCount++ } ) )
QRYA725->( dbGoTop() )

if nCount > 0
	lTemAlunos := .T. //Somente para indicar que existem alunos no curso
endif

ProcRegua( nCount )

aAlunos := {}

while QRYA725->( !Eof() )       
	
	IncProc()
	
	for nInd:=1 to len(aServicos)
		if aServicos[nInd][1] //Verifica se o servico foi selecionado
			
			cCodServ := aServicos[nInd][2]
			
			//Verifica se o aluno jah possui o servico contratado
			cQuery := " SELECT JIG_CODPLA "
			cQuery += "   FROM " + RetSQLName("JIE") + " JIE, "
			cQuery +=              RetSQLName("JIG") + " JIG "
			cQuery += "  WHERE JIE_FILIAL = '"+xFilial("JIE")+"' "
			cQuery += "    AND JIG_FILIAL = '"+xFilial("JIG")+"' "
			cQuery += "    AND JIE_NUMRA  = '"+QRYA725->JBE_NUMRA+"' "
			cQuery += "    AND JIE_CODPLA = JIG_CODPLA "
			cQuery += "    AND JIG_CODCUR = '"+cCodCurFil+"' "
			cQuery += "    AND JIG_PERLET = '"+cPerLetFil+"' "
			cQuery += "    AND JIG_HABILI = '"+cHabiliFil+"' "
			cQuery += "    AND JIG_CODSER = '"+cCodServ+"' "
			cQuery += "    AND JIE.D_E_L_E_T_ = ' ' "
			cQuery += "    AND JIG.D_E_L_E_T_ = ' ' "
	
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYSERV", .F., .F. )
			
			if QRYSERV->( EoF() ) //Somente adiciona o aluno e o servico se ainda nao existir o servico contratado para o aluno
				
				if !cCodServ $ cServs
					cServs += "|"+cCodServ+"|" //Adiciona o servico para indicar que existe aluno para associar este servico
				endif
				
				if aScan( aAlunos, { |x| x[3] == QRYA725->JBE_NUMRA } ) == 0 
					aAdd( aAlunos, {if( QRYA725->JBE_SITUAC == "1", oAmarelo, oVerde ),;//SITUAC
			 				.F.,; 														//Flag de Marcacao (Selecao do aluno)
					 		QRYA725->JBE_NUMRA,;										//RA
					 		QRYA725->JA2_NOME } )										//NOME
				endif
		  	endif
			
			QRYSERV->( dbCloseArea() )
			dbSelectArea("JIG")
			
		endif
	next nInd
	
	QRYA725->( dbSkip() )
end

lRet := len(aAlunos) > 0

if !lTemAlunos
	Aviso(STR0038, STR0049, {"Ok"}) //"Aten็ใo"###"Nใo foram encontrados alunos para os dados informados."
elseif !lRet //Nao encontrou alunos a serem processados para o curso informado
	Aviso(STR0038, STR0050, {"Ok"}) //"Aten็ใo"###"Nใo foram encontrados alunos que ainda nใo possuem o(s) servi็o(s) selecionado(s)."
else
	
	//Atualiza o array aServicos verificando se nao existe aluno para algum dos servicos selecionados
	//para que nao seja montada a Folder deste Servico
	for nInd:=1 to len(aServicos)
		if aServicos[nInd][1] //Verifica se o servico foi selecionado
			if !aServicos[nInd][2] $ cServs //Se nao encontrou
				cCodServ 	:= aServicos[nInd][2]
				cDescServ 	:= AllTrim(Posicione("JI7",1,xFilial("JI7")+cCodServ, "JI7_DESSER"))
				Aviso(STR0038, STR0051+cDescServ+STR0052, {"Ok"}) //"Aten็ใo"###"A sele็ใo do servi็o "###" serแ desconsiderada, pois nใo foram encontrados alunos que ainda nใo possuem este servi็o."
				aServicos[nInd][1] := .F. //Tira a selecao do Servico
				oListServ:Refresh()
			endif
		endif
	next nInd
	
	
	//Atualiza o ListBox - Alunos
	oListAlu:SetArray( aAlunos )
	oListAlu:bLine := {||	{ aAlunos[oListAlu:nAt,1],;								//SITUAC
								if(aAlunos[oListAlu:nAt,2], oMarked, oNoMarked),;	//Flag de marcacao
								aAlunos[oListAlu:nAt,3],;							//RA
								aAlunos[oListAlu:nAt,4]} }							//NOME
								
    oListAlu:Refresh()
    cCmbDescBol	:= ""	//Limpa a opcao escolhida no combo [Calcula desc. de bolsa de estudo]
	cCmbBolsa 	:= ""  	//Limpa a opcao escolhida no combo [Questiona desconto de bolsa de estudo]
	cCmbAluno 	:= "1" 	//Seta o combo para ordenar os alunos por R.A.

endif

QRYA725->( dbCloseArea() )

RestArea(aAreaAnt)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725BotoesบAutor  ณ Alberto Deviciente บ Data ณ 03/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Desativa os botoes CANCELAR e VOLTAR                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725Botoes(oWizard)

oWizard:OBACK:LVISIBLE := .F.	//Botao VOLTAR
oWizard:OCANCEL:LACTIVE := .F.	//Botao CANCELAR

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725MkAlunบAutor  ณ Alberto Deviciente บ Data ณ 03/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a marcacao do aluno selecionado.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725MkAlun()

if !empty(aAlunos[oListAlu:nAt,3])
	aAlunos[oListAlu:nAt,2] := !aAlunos[oListAlu:nAt,2]
	oListAlu:Refresh()
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725OrdAluบAutor  ณ Alberto Deviciente บ Data ณ 03/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณOrdena a lista de alunos de acordo com a opcao selecionada  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725OrdAlu(cOrd)
Local nOrd := 1

if cOrd == "1" //Ordena por RA
	nOrd := 3
else //Ordena por Nome
	nOrd := 4
endif

Asort(aAlunos,,, { |x,y| x[nOrd] < y[nOrd]  })

oListAlu:AARRAY := aClone(aAlunos)
oListAlu:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725MkAll บAutor  ณ Alberto Deviciente บ Data ณ 04/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a marcacao de todos os alunos.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725MkAll()
Local nCont := 0

aEval( aAlunos, { |x| nCont += iif( x[2] , 1, 0 ) } )

if nCont == len(aAlunos)
	aEval( aAlunos, {|x| x[2] := .F.} )
else
	aEval( aAlunos, {|x| x[2] := .T.} )
endif

oListAlu:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725VerDifบAutor  ณ Alberto Deviciente บ Data ณ 04/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se houve mudanca de curso selecionado qdo. Voltar  บฑฑ
ฑฑบ          ณe depois Avancar a tela, para buscar novamente os alunos.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725VerDif(cChvCurAnt,aServsAnt,aServicos)
Local lRet	 	:= .F.
Local cServicos := ""
Local cServsAnt := ""

//Verifica se foi escolhido outro curso, periodo letivo, habilitacao ou turma diferente do escolhido anteriormente
if cCodCurFil+cPerLetFil+cHabiliFil+cTurmaFil <> cChvCurAnt
	lRet := .T.
endif

//Verifica se foi escolhido outro servico diferente do(s) escolhido(s) anteriormente
aEval( aServsAnt, { |x| cServsAnt += iif( x[1] , "|"+x[2]+"|", "" ) } )
aEval( aServicos, { |x| cServicos += iif( x[1] , "|"+x[2]+"|", "" ) } )

if .NOT. cServsAnt == cServicos
  	lRet := .T.
endif

if !lRet
	aAlunos := aClone(aAlunAnt)
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725AtuVarบAutor  ณ Alberto Deviciente บ Data ณ 04/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza as variaveis do curso e servicos selecionados      บฑฑ
ฑฑบ          ณanteriormente                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725AtuVar(cChvCurAnt,aServsAnt,aServicos)

cChvCurAnt	:=(cCodCurFil+cPerLetFil+cHabiliFil+cTurmaFil)
aServsAnt	:=aClone(aServicos)
aAlunAnt	:=aClone(aAlunos)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725VlPan3บAutor  ณ Alberto Deviciente บ Data ณ 05/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida dados informados no painel 03                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725VlPan3(aServicos,oListServ)
Local lRet 		:= .T.
Local nCont 	:= 0
Local nX 		:= 0
Local cRAs   	:= ""
Local cCodServ 	:= ""
Local cDescServ := ""
Local nAlun 	:= 0
Local nCount  	:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se foi informada alguma opcao nos combos referente a questao da Bolsaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if empty(cCmbDescBol)
	Aviso(STR0038, STR0053, {"Ok"}) //"Aten็ใo"###"Informe se deve calcular o desconto de bolsa de estudo."
	Return .F.
endif

if cCmbDescBol == "1" //1=Sim
	if empty(cCmbBolsa)
		Aviso(STR0038, STR0054, {"Ok"}) //"Aten็ใo"###"Informe se deve questionar sobre desconto de bolsa de estudo."
		Return .F.
	endif
endif

//Verifica se pelo menos um aluno foi selecionado
aEval( aAlunos, { |x| nCont += iif( x[2] , 1, 0 ) } )

if nCont == 0
	Aviso(STR0038, STR0055, {"Ok"}) //"Aten็ใo"###"Deve ser selecionado pelo menos um aluno."
	Return .F.
endif

//Acumula todos os RAs dos alunos selecionados
for nX:=1 to len(aAlunos)
	if aAlunos[nX][2] //Se aluno foi selecionado
		if empty(cRAs)
			cRAs += "'"+aAlunos[nX][3]+"'"
		else
			cRAs += ",'"+aAlunos[nX][3]+"'"
		endif
		nAlun++
	endif
next nX

//Verifica se pelo menos um dos alunos selecionados necessariamente ainda nao possuem um dos servicos selecionados
//para que nao seja montada a Folder deste Servico
for nX:=1 to len(aServicos)
	if aServicos[nX][1] //Verifica se o servico foi selecionado
		
		cCodServ := aServicos[nX][2]
		
		//Verifica se o aluno jah possui o servico contratado
		cQuery := " SELECT DISTINCT JIE_NUMRA "
		cQuery += "   FROM " + RetSQLName("JIE") + " JIE, "
		cQuery +=              RetSQLName("JIG") + " JIG "
		cQuery += "  WHERE JIE_FILIAL = '"+xFilial("JIE")+"' "
		cQuery += "    AND JIG_FILIAL = '"+xFilial("JIG")+"' "
		cQuery += "    AND JIE_NUMRA  IN (" +cRAs+ ") "
		cQuery += "    AND JIE_CODPLA = JIG_CODPLA "
		cQuery += "    AND JIG_CODCUR = '"+cCodCurFil+"' "
		cQuery += "    AND JIG_PERLET = '"+cPerLetFil+"' "
		cQuery += "    AND JIG_HABILI = '"+cHabiliFil+"' "
		cQuery += "    AND JIG_CODSER = '"+cCodServ+"' "
		cQuery += "    AND JIE.D_E_L_E_T_ = ' ' "
		cQuery += "    AND JIG.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYSERV", .F., .F. )
		
		nCount := 0
		QRYSERV->( dbEval( {|| nCount++ } ) )
		
		if nAlun == nCount
			//Atualiza o array aServicos, pois nao existe aluno selecionado a ser considerado para este servico selecionado
			//para que nao seja montada a Folder deste Servico			
			cDescServ := AllTrim(Posicione("JI7",1,xFilial("JI7")+cCodServ, "JI7_DESSER"))
			Aviso(STR0038, STR0051+cDescServ+STR0056, {"Ok"}) //"Aten็ใo"###"A sele็ใo do servi็o "###" serแ desconsiderada, pois todos os alunos selecionados jแ possuem este servi็o."
			aServicos[nX][1] := .F. //Tira a selecao do Servico
			oListServ:Refresh()
	  	endif
		
		QRYSERV->( dbCloseArea() )
		dbSelectArea("JIG")

	endif
next nX

nCont := 0
aEval( aServicos, { |x| nCont += iif( x[1] , 1, 0 ) } )

if nCont == 0
	Aviso(STR0038, STR0057, {"Ok"}) //"Aten็ใo"###"Retorne e selecione pelo menos um servi็o."
	lRet := .F.
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725FolderบAutor  ณ Alberto Deviciente บ Data ณ 06/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria as Folders de acordo com os servicos selecionados     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725Folder(oWizard, aServicos, aCodFor, aGets)
Local cCampos 		:= "JIF_PARCEL|JIF_VENCTO|JIF_VALOR" //Campos a serem exibidos na GetDados
Local aTitles 		:= {}
Local aPages  		:= {}
Local nInd 			:= 0
Local i	 			:= 0
Local aCols 		:= {}
Local aCmbForma 	:= {}
Local cX3Valid		:= ""
Local aNaoExitForma	:= {}

aHeader := {}
aCols 	:= {}

//aHeader
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JIF") )
while !SX3->( eof() ) .and. SX3->X3_ARQUIVO == "JIF"
	if X3Uso( SX3->X3_USADO ) .and. SX3->X3_NIVEL <= cNivel .and. Trim(SX3->X3_CAMPO) $ cCampos
		
		//Adequa o X3_VALID dos campos JIF_VENCTO e JIF_VALOR
		if AllTrim(SX3->X3_CAMPO) == "JIF_VENCTO"
			cX3Valid := ""
		elseif AllTrim(SX3->X3_CAMPO) == "JIF_VALOR"
			cX3Valid := "Positivo()"
		else
			cX3Valid := SX3->X3_VALID
		endif
		
		aAdd( aHeader, {	Alltrim(SX3->( X3Titulo() ))	,;
							SX3->X3_CAMPO					,;
							SX3->X3_PICTURE					,;
							SX3->X3_TAMANHO					,;
							SX3->X3_DECIMAL					,;
							cX3Valid						,;
							SX3->X3_USADO					,;
							SX3->X3_TIPO					,;
							SX3->X3_ARQUIVO 				,;
							SX3->X3_CONTEXT 				} )
	endif
	SX3->( dbSkip() )
end


	
//Cria um aCols vazio
aAdd( aCols, Array( len(aHeader)+1 ) )
aCols[1,len(aCols[1])] := .F.
for i := 1 to len( aHeader )
	if aHeader[i,2] == "JIF_PARCEL"
		aCols[1,i] := StrZero(1,TamSX3("JIF_PARCEL")[1])
	else
		aCols[1,i] := CriaVar( aHeader[i,2] )
	endif
next i



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca as Formas de Pagamento para cada Servico selecionadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for nInd := 1 to len( aServicos )
	if aServicos[nInd,1] //Se o Servico foi selecionado
		aAdd( aTitles, Capital( aServicos[nInd,3] ) )
		aAdd( aPages, "HEADER" )
		
		//Adiciona as Formas de Pagamento ao COMBO
		aAdd( aCmbForma, { aServicos[nInd,2], A725Formas(aServicos[nInd,2],cCodCurFil,cPerLetFil,cHabiliFil) } )
		if len(aCmbForma[len(aCmbForma)][2]) == 0 //Verifica se existe forma de pagamento cadastrada para o servico
			aAdd( aNaoExitForma, aServicos[nInd,2] )
		endif
	endif
next nInd

if len(aCmbForma) == len(aNaoExitForma)
	Aviso(STR0038, STR0058, {"Ok"}) //"Aten็ใo"###"Nใo existe Formas de Pagamento disponํveis para o(s) servi็o(s) selecionado(s)."
	Return .F.
elseif len(aNaoExitForma) > 0
	for nInd:=1 to len(aNaoExitForma)
		Aviso(STR0038, STR0059+aNaoExitForma[nInd]+" - "+AllTrim(Posicione("JI7",1,xFilial("JI7")+aNaoExitForma[nInd], "JI7_DESSER"))+".", {"Ok"}) //"Aten็ใo"###"Nใo existe Formas de Pagamento disponํveis para o servi็o "
	next nInd
	Return .F.
endif


oFolder := TFolder():New( 15, 3, aTitles, aPages, oWizard:oMPanel[4],,,,.T.,.T., 280, 119 )
oFolder:bSetOption := { |nAtu| .T.,nFolder:=nAtu }

JF7->( dbSetOrder(1) ) //JF7_FILIAL+JF7_CODFOR+JF7_PARCEL+JF7_ITEMPA

aGets	:= {}
aCodFor := {}

if oCmbFor <> NIL
	//Destroi o objeto caso o mesmo ja tenha sido criado antes. Se nao destruir ocorre erro ao recriar o objeto com alguma propriedade diferente
	MsFreeObj(oCmbFor)
endif

for nInd := 1 to len( aCmbForma )
	
	aAdd( aGets, {} )
	aAdd( aCodFor, "" ) //Adiciona posicao para enderecamento de memoria da vfariavel a ser utilizada no COMBO da selecao da forma de pagamento
	
	TSay():New( 08/*<nRow>*/, 004/*<nCol>*/, {|| STR0060+":" } /*<{cText}>*/, oFolder:aDialogs[nInd]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 100/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Forma de pagamento"
	
	aGets[nInd]:=MsNewGetDados():New(21,1,103,278,GD_UPDATE,,,"JIF_PARCEL",/*alteraveis*/,/*freeze*/,120,/*fieldok*/,/*superdel*/,/*delok*/, oFolder:aDialogs[nInd], aHeader, aClone( aCols ))	
	
	oCmbFor:= TCOMBOBOX():Create(oFolder:aDialogs[nInd])
	oCmbFor:cName := "oCmbFor"+Alltrim(Str(nInd))
	oCmbFor:nLeft := 120
	oCmbFor:nTop := 13
	oCmbFor:nWidth := 240
	oCmbFor:nHeight := 21
	oCmbFor:lShowHint := .F.
	oCmbFor:lReadOnly := .F.
	oCmbFor:Align := 0
	oCmbFor:cVariable := "aCodFor["+Alltrim(Str(nInd))+"]"
	oCmbFor:bSetGet := &( "{|u| If(PCount()>0,aCodFor["+Alltrim(Str(nInd))+"]:=u,aCodFor["+Alltrim(Str(nInd))+"]) }" )
	oCmbFor:lVisibleControl := .T.
	oCmbFor:aItems := aCmbForma[nInd][2]
	oCmbFor:nAt := 0
	oCmbFor:bChange := &( "{|| A725SetPg( @aGets["+Alltrim(Str(nInd))+"], aCodFor["+Alltrim(Str(nInd))+"] ) }" )

	
	//Alimenta os valores iniciais da getdados
	A725SetPg( @aGets[nInd], aCodFor[nInd] )
	aGets[nInd]:Refresh()
	
next nInd
			
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725FormasบAutor  ณ Alberto Deviciente บ Data ณ 20/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna as formas de pagamentos existentes para um determi-บฑฑ
ฑฑบ          ณ nado servico 											  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//Retorna as formas de pagamentos existentes para o servico
Static Function A725Formas(cCodServ, cCodCur, cPerLet, cHabili)
Local aArea		:= GetArea()
Local aRet 		:= {}
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()

//Verifica se existe alguma forma de pagamento padrao para o curso
if cCodServ == "001" //Se for servico relativo a curso
	cQuery := "SELECT DISTINCT JF6_CODFOR, JF6_DESFOR, JIX_FORPAD, JIX_VALOR VALTOT"
	cQuery += "  FROM "+RetSQLName("JF6")+" JF6, "+RetSQLName("JIX")+" JIX"
	cQuery += " WHERE JF6_FILIAL = '"+xFilial("JF6")+"'"
	cQuery += "   AND JIX_FILIAL = '"+xFilial("JIX")+"'"
	cQuery += "   AND JIX_CODCUR = '"+cCodCur+"'"
	cQuery += "   AND JIX_PERLET = '"+cPerLet+"'"
	cQuery += "   AND JIX_HABILI = '"+cHabili+"'"
	cQuery += "   AND JF6_CODFOR = JIX_CODFOR"
	cQuery += "   AND JF6_CODSER = '"+cCodServ+"'"
	cQuery += "   AND JF6_STATUS = '1'" //1=Disponivel
	cQuery += "   AND JF6.D_E_L_E_T_ = ' '"
	cQuery += "   AND JIX.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY JIX_FORPAD, JF6_CODFOR"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	//Se nao encontrou, busca todas as formas de pagamento atreladas ao servico em questao
	if (cAlias)->( EoF() )
		(cAlias)->( dbCloseArea() )
		dbSelectArea("JF6")
		
		cQuery := "SELECT DISTINCT JF6_CODFOR, JF6_DESFOR, JF6_VALTOT VALTOT"
		cQuery += "  FROM "+RetSQLName("JF6")+" JF6"
		cQuery += " WHERE JF6_FILIAL = '"+xFilial("JF6")+"'"
		cQuery += "   AND JF6_CODSER = '"+cCodServ+"'"
		cQuery += "   AND JF6_STATUS = '1'" //1=Disponivel
		cQuery += "   AND JF6.D_E_L_E_T_ = ' '"
	
		cQuery := ChangeQuery( cQuery )	
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. ) 
		
	endif
	
else
	
	//Seleciona outros Servicos especificos da instituicao
	cQuery := "SELECT DISTINCT JF6_CODFOR, JF6_DESFOR, JF6_VALTOT VALTOT"
	cQuery += "  FROM "+RetSQLName("JF6")+" JF6"
	cQuery += " WHERE JF6_FILIAL = '"+xFilial("JF6")+"'"
	cQuery += "   AND JF6_CODSER = '"+cCodServ+"'"
	cQuery += "   AND JF6_STATUS = '1'" //1=Disponivel
	cQuery += "   AND JF6.D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery( cQuery )	
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
endif

while (cAlias)->( !EoF() )
	aAdd( aRet, (cAlias)->JF6_CODFOR+" - ($ "+Alltrim(Transform((cAlias)->VALTOT,"@E 999,999,999.99"))+") - "+(cAlias)->JF6_DESFOR )
	(cAlias)->( dbSkip() )
end

(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725SetPg บAutor  ณAlberto Deviciente  บ Data ณ 21/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณObtem os valores iniciais da forma de pagamento.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGE - ACAA725                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A725SetPg( oGetD, cForma )
Local nVlrTotal := 0
Local nValorCalc:= 0
Local i 		:= 0
Local dData 	:= dDataBase
Local dDtAnt 	:= dDataBase
Local cCodFor	:= Left(cForma,TamSX3("JF6_CODFOR")[1])
Local cCalend   := ""

dbSelectArea("JF7")
JF7->( dbSetOrder(1) )

if JF7->( dbSeek( xFilial("JF7")+cCodFor ) )
	
	//Obtem o Valor total da Forma de Pagamento
	nVlrTotal	:= Val( StrTran( StrTran( Left( Subs( cForma, At("$", cForma)+2 ), At(")",Subs( cForma, At("$", cForma)+2 ))- 1 ), ".", "" ), ",", ".") )

	oGetD:aCols := {}
	
	while JF7->( !EoF() .and. JF7_FILIAL+JF7_CODFOR == xFilial("JF7")+cCodFor )

		aAdd( oGetD:aCols, Array( len(aHeader)+1 ) )
		oGetD:aCols[len(oGetD:aCols),len(aHeader)+1] := .F.
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera o valor para todos os itens do aHeaderณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		for i := 1 to len( aHeader )
			
			//Obtem a descricao do campo
			cCampo := Alltrim( aHeader[i,2] )
			
			If Alltrim(cCampo) == "JIF_PARCEL"
			
				oGetD:aCols[Len(oGetD:aCols),i] := JF7->JF7_PARCEL
				
			elseif Alltrim(cCampo) == "JIF_VALOR"
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณObtem o valor ja calculado da parcelaณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				nValorCalc := ( JF7->JF7_PERPAR / 100 ) * nVlrTotal
				oGetD:aCols[len(oGetD:aCols),i]	 := nValorCalc
				
			elseif Alltrim(cCampo) == "JIF_VENCTO"
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณObtem a data de vencimento da parcelaณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
                cCalend := Posicione("JAR",1,xFilial("JAR")+cCodCurFil+cPerLetFil+cHabiliFil,"JAR_CALACA")

				dData   := AcDtVtoPar(JF7->JF7_TIPINT,JF7->JF7_DIACOB,JF7->JF7_INTERV,dData,dDtAnt,cCalend)
			
				dDtAnt := dData
				oGetD:aCols[len(oGetD:aCols),i]	:= dData

			else
				oGetD:aCols[len(oGetD:aCols),i] := CriaVar( cCampo )
			endif

		next i
		
		JF7->( dbSkip() )
	end

endif

oGetD:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725VlPan4บAutor  ณ Alberto Deviciente บ Data ณ 21/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida dados informados no painel 04                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725VlPan4(aServicos,aCodFor,aGets)
Local lRet := .T.

//Efetua a gravacao dos dados
Processa( { |lEnd| lRet := Ac725Grava(@aServicos,@aCodFor,@aGets) }, STR0061 ) //"Aguarde o processamento..."
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc725GravaบAutor  ณ Alberto Deviciente บ Data ณ 21/Dez/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a gravacao dos dados                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAA725                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ac725Grava(aServicos,aCodFor,aGets)
Local lRet 			:= .T.
Local nX 			:= 0
Local nY 			:= 0
Local nZ 			:= 0
Local nJ 			:= 0
Local nSaveSX8		:= GetSX8Len()
Local aResp			:= {}
Local cNumRA		:= ""
Local cForma        := ""
Local cCodFor 		:= ""
Local cClient 		:= ""
Local cLoja 		:= ""
Local nPerc 		:= 0
Local cCodPlano 	:= ""
Local nItem 		:= 0
Local cItem  		:= ""
Local cServico  	:= ""
Local cDescServ    	:= ""
Local nVlrTotal 	:= 0
Local nValorCalc	:= 0
Local nVlrBolsa 	:= 0
Local dDtVenc
Local oGetD
Local nPosVencPa	:= aScan( aHeader, { |x| Alltrim(x[2]) == "JIF_VENCTO" } )
Local nPosVlParc	:= aScan( aHeader, { |x| Alltrim(x[2]) == "JIF_VALOR" } )
Local lGravaJIF 	:= .F.
Local nLinha 		:= 0
Local aBolsa 		:= {}
Local nTxBolsa 		:= 0
Local nVlrTmpBolsa	:= 0
Local lServMENSAL 	:= .F.
Local lTaxa       	:= .F.
Local lImpMsg 		:= .T.
Local aAux 			:= {}
Local aEfetivaAlu  	:= {}
Local lAtivouAlu 	:= .F.

//Verifica se questiona ou nao sobre o desconto da bolsa
//Se nao questionar (exibir a mensagem), sera calculado o desconto da bolsa automaticamente
lImpMsg	:= cCmbBolsa == "1"

dbSelectArea("JF6")
dbSelectArea("JF7")
dbSelectArea("JIE")
dbSelectArea("JIF")
dbSelectArea("JIG")

JF6->( dbSetOrder(1) ) //JF6_FILIAL+JF6_CODFOR
JI7->( dbSetOrder(1) ) //JF7_FILIAL+JF7_CODFOR+JF7_PARCEL+JF7_ITEMPA
JIE->( dbSetOrder(2) ) //JIE_FILIAL+JIE_NUMRA+JIE_CLIENT+JIE_LOJA
JIF->( dbSetOrder(1) ) //JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
JIG->( dbSetOrder(2) ) //JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE

//Considera somente os alunos selecionados
aEval( aAlunos, { |x| iif( x[2] , Aadd(aAux,x), NIL ) } )
aAlunos := aClone(aAux)

ProcRegua( len(aAlunos) )

//Percorre todos os alunos
for nX:=1 to len(aAlunos)
	
	IncProc(STR0062) //"Gravando dados..."
	
	cNumRA := aAlunos[nX][3]
	
	//Busca os responsaveis financeiros do aluno
	aResp := AC725Resp(cNumRA)
	
	Begin Transaction
		
	//Grava o Plano de Pagamento para os Responsaveis
	for nZ:=1 to len(aResp)
		cClient 	:= aResp[nZ][1] //Cliente
		cLoja 		:= aResp[nZ][2] //Loja
		nPerc 		:= aResp[nZ][3] //Percentual
		cNomeResp 	:= aResp[nZ][4] //Nome do Responsavel
		
		//Grava o Plano de Pagamento (JIE)
		if !JIE->( dbSeek(xFilial("JIE")+cNumRA+cClient+cLoja) )
			cCodPlano := GetSXENum( "JIE", "JIE_CODPLA" )
			RecLock("JIE",.T.)
			JIE->JIE_FILIAL	:= xFilial("JIE")
			JIE->JIE_CODPLA	:= cCodPlano
			JIE->JIE_NUMRA	:= cNumRa
			JIE->JIE_CLIENT	:= cClient
			JIE->JIE_LOJA 	:= cLoja
			JIE->( MsUnLock() )
		else
			cCodPlano 	:= JIE->JIE_CODPLA
		endif

		//Busca o maior item existente dos campos (JIG_ITEM e JIF_ITEM)		
		nItem := A725NxtIte(cCodPlano)
		
		JIG->( dbSetOrder(2) ) //JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE
		
		//Percorre todas as Formas de Pagamento selecionadas
		for nY:=1 to len(aCodFor)
			
			cForma 	:= aCodFor[nY]
			cCodFor := Left(cForma,TamSX3("JF6_CODFOR")[1])
			
			JF6->( dbSeek(xFilial("JF6")+cCodFor) )
			if JF6->JF6_CODSER == "001" .and. JF6->JF6_MATPAG == "2" //2=Nao
				//Adiciona aluno para efetivar a matricula
				if aScan( aEfetivaAlu, cNumRa ) == 0 
					aAdd( aEfetivaAlu, cNumRa )
				endif
			endif
			cServico	:= JF6->JF6_CODSER
			cDescServ 	:= AllTrim(Posicione("JI7",1,xFilial("JI7")+cServico, "JI7_DESSER"))
			oGetD 		:= aGets[nY]

			//Grava o Servico (JIG)
			if !JIG->( dbSeek(xFilial("JIG")+cCodPlano+cCodCurFil+cPerLetFil+cHabiliFil+cServico) )
				nItem++
				cItem 	:= StrZero(nItem,TamSX3("JIG_ITEM")[1])
				
				RecLock("JIG",.T.)
				JIG->JIG_FILIAL	:= xFilial("JIG")
				JIG->JIG_CODPLA	:= cCodPlano
				JIG->JIG_CODCUR	:= cCodCurFil
				JIG->JIG_PERLET	:= cPerLetFil
				JIG->JIG_HABILI	:= cHabiliFil
				JIG->JIG_CODSER	:= cServico
				JIG->JIG_CHAVE	:= cCodCurFil+cPerLetFil+cHabiliFil
				JIG->JIG_CODFOR	:= cCodFor
				JIG->JIG_ITEM	:= cItem
				JIG->( MsUnLock() )
				
				lGravaJIF := .T. //Somente grava as parcelas da JIF se o aluno ainda nao possuir esse servico associado
			else
				cItem := JIG->JIG_ITEM
				lGravaJIF := .F.
			endif

			//Grava as Parcelas (JIF)
			if lGravaJIF .and. JF7->( dbSeek(xFilial("JF7")+cCodFor) )
				
				JF6->( dbSeek( xFilial("JF6")+cCodFor ) )
				
				//Valor total da Forma de Pagamento
				nVlrTotal := Val( StrTran( StrTran( Left( Subs( cForma, At("$", cForma)+2 ), At(")",Subs( cForma, At("$", cForma)+2 ))- 1 ), ".", "" ), ",", ".") )
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณObtem o valor Taxa da bolsa de estudo do alunoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if cCmbDescBol == "1" //Calcula desconto de bolsa de estudos?  (1=Sim)
					aBolsa := ACTxBolsa(nVlrTotal, cNumRA, cCodCurFil, cDescServ, , , .T., cNomeResp, lImpMsg)[2]
				endif
				
				nLinha := 0
				
				while JF7->( !EoF() .and. JF7_FILIAL+JF7_CODFOR == xFilial("JF7")+cCodFor )
					
					nLinha++
					
					dDtVenc 	:= oGetD:aCols[nLinha][nPosVencPa] //Vencimento da parcela
					nValorCalc 	:= oGetD:aCols[nLinha][nPosVlParc] //Valor Normal da parcela
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณObtem o valor ja calculado da parcela (percentual do responsavel financeiro)    ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					nValorCalc := nValorCalc * ( nPerc / 100 ) //Valor da parcela a ser cobrado para o responsavel
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณCalcula o valor da Bolsa para a parcelaณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					nVlrTmpBolsa:= 0
					lServMENSAL := cServico == "001" //Verifica se eh servico de mensalidade "001"
					    
				   	//           1          2         3          4          5          6           7         8       9
				   	//aBolsa{JC5_CURSO,JC5_TIPBOL,JC5_BOLSA,JC5_PERBOL,JC5_VLRBOL,JC5_DTVAL1,JC5_DTVAL2,JC4_VALEDC,JC5_MATR}
				   	For nJ:=1 To Len(aBolsa)
				    	
					   	//Verifica se Aplica bolsa para a parcela
				    	if Val(JF7->JF7_PARCEL) > 1 .or. !lServMENSAL .or. (lServMENSAL .and. JF6->JF6_COBMAT == "1" .and. Val(JF7->JF7_PARCEL) == 1 .and. aBolsa[nJ][9] == "1")  //"1"=Sim (Aplica desconto relacionado a bolsa tambem no titulo de MAT)
				    		
				    		//Se estiver dentro da vigencia da bolsa
					    	IF (dDtVenc >= stod(aBolsa[nJ][6])) .and. (dDtVenc <= stod(aBolsa[nJ][7]))
					    	   	if ! Empty(aBolsa[nJ][4])
						    		nTxBolsa := aBolsa[nJ][4]/100
						    	Else
						    	    nTxBolsa := aBolsa[nJ][5]
						    	Endif
						    	lTaxa:=.T.
						    	
								if aBolsa[nJ][4] > 0  .and. nVlrTmpBolsa == 0
									nVlrTmpBolsa := nValorCalc * nTxBolsa
								elseif aBolsa[nJ][4] > 0
									nVlrTmpBolsa += (nValorCalc-nVlrTmpBolsa) * nTxBolsa
								elseif nVlrTmpBolsa == 0
									nVlrTmpBolsa := nTxBolsa
								else 
									nVlrTmpBolsa += nTxBolsa
								endif
						    Endif
					    	
					    endif
					Next nJ
					
					if lTaxa
						nTxBolsa   := 0				
					Endif
					
					if nVlrTmpBolsa > nValorCalc //Se o valor da bolsa for maior que o valor da parcela, considera o valor da parcela
						nVlrTmpBolsa := nValorCalc
					endif
					
					//Valor de desconto da bolsa calculado para a parcela
					nVlrBolsa  := nVlrTmpBolsa
					
					
					//JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
					if !JIF->( dbSeek(xFilial("JIF")+cCodPlano+cServico+cCodCurFil+cPerLetFil+cHabiliFil+JF7->JF7_PARCEL+JF7->JF7_ITEMPA) )
						RecLock("JIF",.T.)
						JIF->JIF_FILIAL	:= xFilial("JIF")
						JIF->JIF_CODPLA	:= cCodPlano
						JIF->JIF_PARCEL	:= JF7->JF7_PARCEL
						JIF->JIF_VENCTO	:= dDtVenc
						JIF->JIF_VALOR	:= nValorCalc
						JIF->JIF_CODSER	:= cServico
						JIF->JIF_CHAVE	:= cCodCurFil+cPerLetFil+cHabiliFil
						JIF->JIF_ITEM	:= cItem
						JIF->JIF_VBOLSA	:= nVlrBolsa
						JIF->JIF_ITEMPA	:= JF7->JF7_ITEMPA
						JIF->( MsUnLock() )
					endif
					
					JF7->( dbSkip() )
				end
			
            endif
			
		next nY
	
	next nZ
    
   	
	While (GetSX8Len() > nSaveSX8)
		ConfirmSX8()
	End
   	
	End Transaction
	
next nX

//Atualiza o status dos alunos de Pr้-Matriculado para Matriculado
//se o servico associado for "001-Mensalidade" e nao exigir a baixa do titulo de MAT na forma de pagamento
dbSelectArea("JA2")
dbSelectArea("JBE")
JA2->( dbSetOrder(1) ) //JA2_FILIAL+JA2_NUMRA
JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA

for nX:=1 to len(aEfetivaAlu)
	cNumRA := aEfetivaAlu[nX]
	//Altera o Status do aluno no curso para (Ativo/Matriculado)
	if JBE->( dbSeek( xFilial("JBE")+"2"+cNumRA+cCodCurFil+cPerLetFil+cHabiliFil+cTurmaFil ) ) .and. JBE->JBE_SITUAC == "1" //Pre-matriculado
		RecLock("JBE",.F.)
		JBE->JBE_ATIVO 	:= "1" //Ativo
		JBE->JBE_SITUAC := "2" //Matriculado
		JBE->( MsUnLock() )
		
		lAtivouAlu := .T. //Para indicar que ativou aluno(s)
		
		//Altera o Status do aluno para (1=Efetivo)
		if JA2->( dbSeek(xFilial("JA2")+cNumRA) ) 
			RecLock("JA2",.F.)
			JA2->JA2_STATUS := "1" //1=Efetivo
			JA2->( MsUnLock() )
		endif
	endif
next nX

if lAtivouAlu
	Aviso(STR0038, STR0063, {"Ok"}) //"Aten็ใo"###"A situa็ใo dos alunos selecionados que estavam como PRษ-MATRICULADOS foi alterada para MATRICULADO"
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC725Resp บAutor  ณ Alberto Deviciente บ Data ณ 26/Dez/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca os responsaveis financeiros do aluno e o aluno,      บฑฑ
ฑฑบ          ณ caso os responsaveis nao completem 100%.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGE - ACAA725                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC725Resp( cNumRA )
Local aRet		:= {}
Local cQuery   	:= ""
Local aArea		:= GetArea()
Local cAlias	:= GetNextAlias()
Local nPerc		:= 0

cQuery := "SELECT DISTINCT JC1_CLIENT, JC1_LOJA, JC1_PERC, JC1_NOME"
cQuery += "  FROM "+RetSQLName("JC1")+" JC1"
cQuery += " WHERE JC1_FILIAL = '"+xFilial("JC1")+"'"
cQuery += "   AND JC1_NUMRA  = '"+cNumRA+"'"
cQuery += "   AND JC1_TIPO IN ('2','3')" //2=Financeiro;3=Ambos
cQuery += "   AND D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
TCSetField( cAlias, "JC1_PERC", "N", TamSX3("JC1_PERC")[1], TamSX3("JC1_PERC")[2] )

while (cAlias)->( !eof() )
	nPerc += (cAlias)->JC1_PERC
	(cAlias)->( aAdd( aRet, { JC1_CLIENT, JC1_LOJA, JC1_PERC, JC1_NOME } ) )
	(cAlias)->( dbSkip() )
end

(cAlias)->( dbCloseArea() )

dbSelectArea("JA2")

if nPerc < 100 //Se a soma do percentual dos responsaveis nao totalizar 100%, completa o restante para o aluno
	JA2->( dbSetOrder(1) )
	if JA2->( dbSeek( xFilial("JA2")+cNumRA ) )
		JA2->( aAdd( aRet, { JA2_CLIENT, JA2_LOJA, 100-nPerc, "" } ) )
	endif
endif

RestArea(aArea)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725NxtIteบAutor  ณ Alberto Deviciente บ Data ณ 26/Dez/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o maior item existente dos campos                  บฑฑ
ฑฑบ          ณ (JIG_ITEM e JIF_ITEM)                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGE - ACAA725                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725NxtIte(cPlano)
Local nItem 	:= 0
Local aAreaJIG 	:= JIG->( GetArea() )


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz a busca na tabela de planos de pagamentos X servicos (JIG)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JIG")
JIG->( dbSetOrder(1) )//JIG_FILIAL+JIG_CODPLA+JIG_ITEM+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE
JIG->( dbSeek(xFilial("JIG")+cPlano) )
while JIG->( !EoF() .and. JIG_FILIAL+JIG_CODPLA == xFilial("JIG")+cPlano )
	nItem := Val(JIG->JIG_ITEM)
	JIG->( dbSkip() )
end

JIG->( RestArea(aAreaJIG) )

Return nItem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA725LegAluบAutor  ณ Alberto Deviciente บ Data ณ 27/Dez/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de legenda da situacao do aluno                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGE - ACAA725                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725LegAlu()

BrwLegenda(STR0028,STR0064,	{{ "BR_VERDE"  , STR0065},;  //"Legenda"###"Aluno"###"Matriculado"
							{ "BR_AMARELO" , STR0066}})  //"Prด้-Matriculado"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณA725ChngCmbบAutor  ณ Alberto Deviciente บ Data ณ 28/Dez/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua validacao na troca de opcao do combo                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGE - ACAA725                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A725ChngCmb()
Local lRet := .T.

if empty(cCmbDescBol) .or. cCmbDescBol == "2"
	cCmbBolsa := ""
endif

Return lRet
