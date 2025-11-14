#INCLUDE "acaa411.ch"
#Include "PROTHEUS.ch"
#Include "FILEIO.ch" 

Static cFileName 	:= Alltrim(Subs(cUsuario,7,15))+".req" 
//Montagem das Legendas utilizadas durante prévia de manutenções
Static oGreen    	:= LoadBitmap( GetResources(), "BR_VERDE" )    //Deferido
Static oYellow     	:= LoadBitmap( GetResources(), "BR_AMARELO" )  //Pendente
Static oBlack     	:= LoadBitmap( GetResources(), "BR_PRETO" )    //Indeferido
Static oRed     	:= LoadBitmap( GetResources(), "BR_VERMELHO" ) //Atrasado
Static oBlue     	:= LoadBitmap( GetResources(), "BR_AZUL" )     //Aguardando Vaga
Static oGray     	:= LoadBitmap( GetResources(), "BR_CINZA" )    //Cancelado
Static oBrown     	:= LoadBitmap( GetResources(), "BR_MARRON" )   //Pagamento Pendente   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA411   ºAutor  ³Rafael Rodrigues    º Data ³  27/12/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela para manutencao de requerimentos						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA411( cNumRa, lVisualiza )
Local aSize		:= MsAdvSize()					// Array contendo Tamanho da Tela
Local aDeptos	:= {}
Local aBrowse	:= {}
Local aCores	:= {{"JBH_STATUS == '3'", "BR_AMARELO"},{"JBH_STATUS == '4'", "BR_VERMELHO" }}		// Atrasado###Pendente
Local i
Local aTipos		:= aSort( ACToArray( "JBF" /*cAlias*/, 1/*nIndex*/, /*cChave sem filial*/, {|| PadR(JBF->JBF_DESC,200)+JBF->JBF_COD }/*bRet*/, .T./*lBranco*/, {|| JBF->JBF_VERATU == "1" }/*bFiltro*/) )
Local aGrupos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FC"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_GRUPO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aCursos		:= aSort( ACToArray( "JAF" /*cAlias*/, 6/*nIndex*/, "1"/*cChave sem filial*/, {|| PadR(JAF->JAF_DESC,200)+JAF->JAF_COD }/*bRet*/, .T./*lBranco*/, /*bFiltro*/) )
Local aUnidades		:= aSort( ACToArray( "JA3" /*cAlias*/, 1/*nIndex*/, /*cChave sem filial*/, {|| PadR(JA3->JA3_DESLOC,200)+JA3->JA3_CODLOC }/*bRet*/, .T./*lBranco*/, {|| JA3->JA3_TIPO == "1" }/*bFiltro*/) )
Local oGrp1,oCursoFil,oUnidFil,oGrupoFil,oTipoFil,oStatus1,oStatus2,oStatus3,oStatus4,oStatus5,oStatus6,oStatus7,oRAFil,oNomeFil
Local oBtnFil,oBtnVis,oBtnMan,oBtnDoc,oBtnSair
Local nHeigth       := 0
Local lPeRet        := .F.
Local lSeek 		:= .F.

Default lVisualiza  := .F.
         
Private lExistJHS 	:= TCCanOpen(RetSqlName("JHS"))
Private lExistJHR 	:= TCCanOpen(RetSqlName("JHR"))
Private Inclui		:= .F.
Private Altera		:= .F.
Private oDlgReq
Private oGrid
Private aOrder		:= {}
Private cTipoFil	:= Space(TamSx3("JAH_TIPO")[1])
Private cCursoFil	:= Space(TamSx3("JAF_COD")[1])
Private cUnidFil	:= Space(TamSx3("JAH_UNIDAD")[1])
Private cRAFil		:= Space(TamSx3("JA2_NUMRA")[1])
Private cNomeFil	:= Space(TamSx3("JA2_NOME")[1])
Private cGrupoFil	:= Space(TamSx3("JAH_GRUPO")[1])
Private lStatus1	:= .T.
Private lStatus2	:= .T.
Private lStatus3	:= .T.
Private lStatus4	:= .T.
Private lStatus5	:= .T.
Private lStatus6	:= .T.
Private lStatus7	:= .T.
Private aDados 		:= {}
Private aCampos		:= {}
Private aSizes		:= {}
Private aSX3		:= {}
Private cCadastro	:= STR0001 //"Atendimento de requerimentos"

// Este aRotina eh mantido aqui para que as funcoes do ACAA410 funcionem
Private aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia o Array para montagem de Legenda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aCampos, "" )
aAdd( aSX3, { STR0034, "", "S", "", "C" } ) //"Legend"

// Verifica quais campos exibir no browse
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JBH") )
while SX3->( !eof() .and. X3_ARQUIVO == "JBH" )
	if X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. SX3->X3_BROWSE == "S"
		aAdd( aCampos, Alltrim(SX3->X3_TITULO) )
		aAdd( aSX3, { SX3->X3_CAMPO, SX3->X3_CONTEXT, SX3->X3_INIBRW, SX3->X3_CBOX, SX3->X3_TIPO } )
		aAdd( aSizes, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )
	endif
	SX3->( dbSkip() )
end  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a adição dos campos de Log caso existam as tabelas ³
//³correspondentes para tal finalidade.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lExistJHS .and. lExistJHR
	aAdd( aCampos, Alltrim(STR0035) ) //"Usuario Log."
	aAdd( aCampos, Alltrim(STR0036) ) //"Data Log."
	aAdd( aCampos, Alltrim(STR0037) ) //"Hora Log."
	aAdd( aCampos, Alltrim(STR0038) ) //"Tipo Operação"
	aAdd( aSX3, { "JHS_USERLO", "", "", "", "C" } )
	aAdd( aSX3, { "JHS_DATA"  , "", "", "", "D" } )
	aAdd( aSX3, { "JHS_HORA"  , "", "", "", "C" } )
	aAdd( aSX3, { "JHS_TPOPER"  , "", "", "", "C" } )
	aAdd( aSizes, 8+Max( 15 * 4, Len(Alltrim(STR0035)) * 3 ) ) //"Usuario Log."
	aAdd( aSizes, 8+Max( 8 * 4 , Len(Alltrim(STR0036)) * 3 ) ) //"Data Log."
	aAdd( aSizes, 8+Max( 5 * 4 , Len(Alltrim(STR0037)) * 3 ) ) //"Hora Log."
	aAdd( aSizes, 8+Max( 10 * 4 , Len(Alltrim(STR0038)) * 3 ) ) //"Tipo Operação"
endif
// Le filtros e ordenacao do usuario
ReadIni()

// Gera query com os dados para exibicao
LoadData()

oDlgReq := MSDIALOG():Create()
oDlgReq:cName := "oDlgReq"
oDlgReq:cCaption := STR0001 //"Atendimento de requerimentos"
oDlgReq:nLeft := 0
oDlgReq:nTop := 0
oDlgReq:nWidth := aSize[5]
oDlgReq:nHeight := aSize[6]+40
oDlgReq:lShowHint := .F.
oDlgReq:lCentered := .T.
oDlgReq:bInit  := {|| SaveIni() }
oDlgReq:bValid := {|| SaveIni() }

oGrp1 := TGROUP():Create(oDlgReq)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := STR0012 //"Filtros"
oGrp1:nLeft := 4
oGrp1:nTop := 4
oGrp1:nWidth := oDlgReq:nClientWidth - 10
oGrp1:nHeight := 152
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

TSay():New( 10/*<nRow>*/, 007/*<nCol>*/, {|| STR0013 }	/*<{cText}>*/, oDlgReq/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Tipo de Requerimento"
TSay():New( 10/*<nRow>*/, 150/*<nCol>*/, {|| STR0014 }	   			/*<{cText}>*/, oDlgReq/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Unidade"
TSay():New( 32/*<nRow>*/, 007/*<nCol>*/, {|| STR0015 } 		/*<{cText}>*/, oDlgReq/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Grupo de Cursos"
TSay():New( 32/*<nRow>*/, 150/*<nCol>*/, {|| STR0016 }					/*<{cText}>*/, oDlgReq/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Curso"
TSay():New( 54/*<nRow>*/, 007/*<nCol>*/, {|| STR0017 }					/*<{cText}>*/, oDlgReq/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Identificação"
TSay():New( 54/*<nRow>*/, 150/*<nCol>*/, {|| STR0018 }					/*<{cText}>*/, oDlgReq/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Nome"

oTipoFil := TCOMBOBOX():Create(oDlgReq)
oTipoFil:cName := "oGrupoFil"
oTipoFil:nLeft := 14
oTipoFil:nTop := 36
oTipoFil:nWidth := 276
oTipoFil:nHeight := 21
oTipoFil:lShowHint := .F.
oTipoFil:lReadOnly := .F.
oTipoFil:Align := 0
oTipoFil:cVariable := "cTipoFil"
oTipoFil:bSetGet := {|u| If(PCount()>0,cTipoFil:=u,cTipoFil) }
oTipoFil:lVisibleControl := .T.
oTipoFil:aItems := aTipos
oTipoFil:nAt := aScan( aTipos, cTipoFil )
//oTipoFil:bChange := {|| AC060FilCr(@aListCur, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil) }

oUnidFil := TCOMBOBOX():Create(oDlgReq)
oUnidFil:cName := "oUnidFil"
oUnidFil:nLeft := 300
oUnidFil:nTop := 36
oUnidFil:nWidth := 276
oUnidFil:nHeight := 21
oUnidFil:lShowHint := .F.
oUnidFil:lReadOnly := .F.
oUnidFil:Align := 0
oUnidFil:cVariable := "cUnidFil"
oUnidFil:bSetGet := {|u| If(PCount()>0,cUnidFil:=u,cUnidFil) }
oUnidFil:lVisibleControl := .T.
oUnidFil:aItems := aUnidades
oUnidFil:nAt := aScan( aUnidades, cUnidFil )
//oUnidFil:bChange := {|| AC060FilCr(@aListCur, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil) }

oGrupoFil := TCOMBOBOX():Create(oDlgReq)
oGrupoFil:cName := "oGrupoFil"
oGrupoFil:nLeft := 14
oGrupoFil:nTop := 80
oGrupoFil:nWidth := 276
oGrupoFil:nHeight := 21
oGrupoFil:lShowHint := .F.
oGrupoFil:lReadOnly := .F.
oGrupoFil:Align := 0
oGrupoFil:cVariable := "cGrupoFil"
oGrupoFil:bSetGet := {|u| If(PCount()>0,cGrupoFil:=u,cGrupoFil) }
oGrupoFil:lVisibleControl := .T.
oGrupoFil:aItems := aGrupos
oGrupoFil:nAt := aScan( aGrupos, cGrupoFil )
//oGrupoFil:bChange := {|| AC060FilCr(@aListCur, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil) }

oCursoFil := TCOMBOBOX():Create(oDlgReq)
oCursoFil:cName := "oCursoFil"
oCursoFil:nLeft := 300
oCursoFil:nTop := 80
oCursoFil:nWidth := 276
oCursoFil:nHeight := 21
oCursoFil:lShowHint := .F.
oCursoFil:lReadOnly := .F.
oCursoFil:Align := 0
oCursoFil:cVariable := "cCursoFil"
oCursoFil:bSetGet := {|u| If(PCount()>0,cCursoFil:=u,cCursoFil) }
oCursoFil:lVisibleControl := .T.
oCursoFil:aItems := aCursos
oCursoFil:nAt := aScan( aCursos, cCursoFil )
//oCursoFil:bChange := {|| AC060FilCr(@aListCur, cGrupoFil, cCursoFil, cAnoFil, cPeriodFil, cUnidFil, cTurnoFil, cPerLetFil, cTurmaFil) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada de rotina pelo Dossiê do Aluno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !Empty(cNumRa)   
	cRAFil   := cNumRa
	cNomeFil := Posicione("JA2",1,xFilial("JA2")+cRAFil,"JA2_NOME") 
endif

//Filtra por RA                                             
oRAFil := TGET():Create(oDlgReq)
oRAFil:cF3 := "JA2"
oRAFil:cName := "oRAFil"
oRAFil:nLeft := 14
oRAFil:nTop := 121
oRAFil:nWidth := 120
oRAFil:nHeight := 20
oRAFil:lShowHint := .F.
oRAFil:lReadOnly := .F.
oRAFil:Align := 0
oRAFil:cVariable := "cRAFil"
oRAFil:bSetGet := {|u| If(PCount()>0,cRAFil:=u,cRAFil) }
oRAFil:lVisibleControl := .T.
oRAFil:lPassword := .F.
oRAFil:Picture := PesqPict("JA2","JA2_NUMRA")
oRAFil:lHasButton := .F.
oRAFil:bValid := {|| cNomeFil := Posicione("JA2",1,xFilial("JA2")+cRAFil,"JA2_NOME")  }

//Filtra por Curso
oNomeFil := TGET():Create(oDlgReq)
oNomeFil:cName := "oNomeFil"
oNomeFil:nLeft := 300
oNomeFil:nTop := 121
oNomeFil:nWidth := 270
oNomeFil:nHeight := 20
oNomeFil:lShowHint := .F.
oNomeFil:lReadOnly := .F.
oNomeFil:Align := 0
oNomeFil:cVariable := "cNomeFil"
oNomeFil:bSetGet := {|u| If(PCount()>0,cNomeFil:=u,cNomeFil) }
oNomeFil:lVisibleControl := .T.
oNomeFil:lPassword := .F.
oNomeFil:Picture := PesqPict("JA2","JA2_NOME")
oNomeFil:lHasButton := .F.

oStatus1 := TCHECKBOX():Create(oDlgReq)
oStatus1:cName := "oStatus1"
oStatus1:cCaption := STR0019 //"Deferidos"
oStatus1:nLeft := 600
oStatus1:nTop := 20
oStatus1:nWidth := 100
oStatus1:nHeight := 17
oStatus1:lShowHint := .F.
oStatus1:lReadOnly := .F.
oStatus1:Align := 0
oStatus1:cVariable := "lStatus1"
oStatus1:bSetGet := {|u| If(PCount()>0,lStatus1:=u,lStatus1) }
oStatus1:lVisibleControl := .T.
//oStatus1:bChange := {|| AC060FilCr() }

oStatus2 := TCHECKBOX():Create(oDlgReq)
oStatus2:cName := "oStatus2"
oStatus2:cCaption := STR0020 //"Indeferidos"
oStatus2:nLeft := 600
oStatus2:nTop := 40
oStatus2:nWidth := 100
oStatus2:nHeight := 17
oStatus2:lShowHint := .F.
oStatus2:lReadOnly := .F.
oStatus2:Align := 0
oStatus2:cVariable := "lStatus2"
oStatus2:bSetGet := {|u| If(PCount()>0,lStatus2:=u,lStatus2) }
oStatus2:lVisibleControl := .T.
//oStatus2:bChange := {|| AC060FilCr() }

oStatus3 := TCHECKBOX():Create(oDlgReq)
oStatus3:cName := "oStatus3"
oStatus3:cCaption := STR0021 //"Pendentes"
oStatus3:nLeft := 600
oStatus3:nTop := 60
oStatus3:nWidth := 100
oStatus3:nHeight := 17
oStatus3:lShowHint := .F.
oStatus3:lReadOnly := .F.
oStatus3:Align := 0
oStatus3:cVariable := "lStatus3"
oStatus3:bSetGet := {|u| If(PCount()>0,lStatus3:=u,lStatus3) }
oStatus3:lVisibleControl := .T.
//oStatus3:bChange := {|| AC060FilCr() }

oStatus4 := TCHECKBOX():Create(oDlgReq)
oStatus4:cName := "oStatus4"
oStatus4:cCaption := STR0022 //"Atrasados"
oStatus4:nLeft := 600
oStatus4:nTop := 80
oStatus4:nWidth := 100
oStatus4:nHeight := 17
oStatus4:lShowHint := .F.
oStatus4:lReadOnly := .F.
oStatus4:Align := 0
oStatus4:cVariable := "lStatus4"
oStatus4:bSetGet := {|u| If(PCount()>0,lStatus4:=u,lStatus4) }
oStatus4:lVisibleControl := .T.
//oStatus4:bChange := {|| AC060FilCr() }

oStatus5 := TCHECKBOX():Create(oDlgReq)
oStatus5:cName := "oStatus5"
oStatus5:cCaption := STR0023 //"Aguardando vaga"
oStatus5:nLeft := 700
oStatus5:nTop := 20
oStatus5:nWidth := 150
oStatus5:nHeight := 17
oStatus5:lShowHint := .F.
oStatus5:lReadOnly := .F.
oStatus5:Align := 0
oStatus5:cVariable := "lStatus5"
oStatus5:bSetGet := {|u| If(PCount()>0,lStatus5:=u,lStatus5) }
oStatus5:lVisibleControl := .T.
//oStatus5:bChange := {|| AC060FilCr() }

oStatus6 := TCHECKBOX():Create(oDlgReq)
oStatus6:cName := "oStatus6"
oStatus6:cCaption := STR0024 //"Cancelados"
oStatus6:nLeft := 700
oStatus6:nTop := 40
oStatus6:nWidth := 150
oStatus6:nHeight := 17
oStatus6:lShowHint := .F.
oStatus6:lReadOnly := .F.
oStatus6:Align := 0
oStatus6:cVariable := "lStatus6"
oStatus6:bSetGet := {|u| If(PCount()>0,lStatus6:=u,lStatus6) }
oStatus6:lVisibleControl := .T.
//oStatus6:bChange := {|| AC060FilCr() }

oStatus7 := TCHECKBOX():Create(oDlgReq)
oStatus7:cName := "oStatus7"
oStatus7:cCaption := STR0025 //"Aguardando pagamento"
oStatus7:nLeft := 700
oStatus7:nTop := 60
oStatus7:nWidth := 150
oStatus7:nHeight := 17
oStatus7:lShowHint := .F.
oStatus7:lReadOnly := .F.
oStatus7:Align := 0
oStatus7:cVariable := "lStatus7"
oStatus7:bSetGet := {|u| If(PCount()>0,lStatus7:=u,lStatus7) }
oStatus7:lVisibleControl := .T.
//oStatus7:bChange := {|| AC060FilCr() }
// 1=Deferido;2=Indeferido;3=Pendente;4=Atrasado;5=Aguardando Vaga;6=Cancelado;7=Pagamento Pendente

oBtnFil := TButton():Create(oDlgReq)
oBtnFil:cName := "oBtnFil"
oBtnFil:cCaption := STR0026 //"Atualiza dados"
oBtnFil:nLeft := 700
oBtnFil:nTop := 80
oBtnFil:nHeight := 20
oBtnFil:nWidth := 90
oBtnFil:lShowHint := .F.
oBtnFil:lReadOnly := .F.
oBtnFil:Align := 0
oBtnFil:bAction := {|| LoadData(), AC411Sort() }

oGrid := TWBrowse():New( 80/*<nRow>*/, 2/*<nCol>*/, (oDlgReq:nClientWidth/2)-6/*<nWidth>*/, (oDlgReq:nClientHeight/2)-110/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, aCampos/*[\{<aHeaders>\}]*/, aSizes/*[\{<aColSizes>\}]*/, oDlgReq/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ )
oGrid:bHeaderClick := {|x,y| AC441Ord(y) }
SetGrid()

oBtnVis := TButton():Create(oDlgReq)
oBtnVis:cName := "oBtnVis"
oBtnVis:cCaption := "&Visualizar"
oBtnVis:nLeft := 4
oBtnVis:nTop := oDlgReq:nClientHeight-52
oBtnVis:nHeight := 20
oBtnVis:nWidth := 90
oBtnVis:lShowHint := .F.
oBtnVis:lReadOnly := .F.
oBtnVis:Align := 0
oBtnVis:bAction := {|| lSeek:=aDados[oGrid:nAt,len(aCampos)+1]>0, JBH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), if(lSeek,ACA410Inc("JBH",JBH->(Recno()),2,{}),nil) }

oBtnMan := TButton():Create(oDlgReq)
oBtnMan:cName := "oBtnMan"
oBtnMan:cCaption := "&Manutenção"
oBtnMan:nLeft := 98
oBtnMan:nTop := oDlgReq:nClientHeight-52
oBtnMan:nHeight := 20
oBtnMan:nWidth := 90
oBtnMan:lShowHint := .F.
oBtnMan:lReadOnly := .F.
oBtnMan:Align := 0
if !lVisualiza
	oBtnMan:bAction := {|| lSeek:=aDados[oGrid:nAt,len(aCampos)+1]>0, JBH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), if(lSeek,ACA410Inc("JBH",JBH->(Recno()),6,{}),nil), if(lSeek,JBH->( dbCommit() ),nil), if(lSeek,LoadData(),nil), if(lSeek,AC411Sort(),nil) }
else   
	oBtnMan:bAction := {|| Aviso(STR0039,STR0040,{"OK"}) } //"Aviso"###"Sua permissão é somente de Visualização, não serão permitidas alterações no registro selecionado !"
endif
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Comentario adicionado por resoluções tomadas em demonstraçao ao cliente         ³
//³Anhembi Morumbi, onde, ficou de comum acordo entre as partes (Microsiga Anhembi)³
//³que seria retirado o botão Documentos para adição do botão Painel do Aluno.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Caso exista a necessidade retirar o comentário 
oBtnDoc := TButton():Create(oDlgReq)
oBtnDoc:cName := "oBtnDoc"
oBtnDoc:cCaption := "&Documentos"
oBtnDoc:nLeft := 192
oBtnDoc:nTop := oDlgReq:nClientHeight-52
oBtnDoc:nHeight := 20
oBtnDoc:nWidth := 90
oBtnDoc:lShowHint := .F.
oBtnDoc:lReadOnly := .F.
oBtnDoc:Align := 0
oBtnDoc:bAction := {|| JBH->(dbGoTo(aDados[oGrid:nAt,len(aCampos)+1])), AC411Doc() }    
*/
//Botão Legenda
oBtnLeg := TButton():Create(oDlgReq)
oBtnLeg:cName := "oBtnLeg"
oBtnLeg:cCaption := "&Legenda"
oBtnLeg:nLeft := 192
oBtnLeg:nTop := oDlgReq:nClientHeight-52
oBtnLeg:nHeight := 20
oBtnLeg:nWidth := 90
oBtnLeg:lShowHint := .F.
oBtnLeg:lReadOnly := .F.
oBtnLeg:Align := 0
oBtnLeg:bAction := {|| ACA411Leg() }    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada que retorna botões definidos pelo usuário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock("Ac411But")//                     nTop                      nleft
	nHeigth := ExecBlock( "Ac411But",.F.,.F., { oDlgReq:nClientHeight-52, 192 })	
	lPeRet  := .T.
endif
//Botão Sair
oBtnSair := TButton():Create(oDlgReq)
oBtnSair:cName := "oBtnSair"
oBtnSair:cCaption := "&Sair e Salvar Filtros" 
if lPeRet
	oBtnSair:nLeft := (nHeigth+10)
else
	oBtnSair:nLeft := 289
endif
oBtnSair:nTop := oDlgReq:nClientHeight-52
oBtnSair:nHeight := 20
oBtnSair:nWidth := 130
oBtnSair:lShowHint := .F.
oBtnSair:lReadOnly := .F.
oBtnSair:Align := 0
oBtnSair:bAction := {|| SaveIni(),oDlgReq:End() }   

if !Empty(cNumra)
	//Atualizando os dados automaticamente quando a chamada for efetuada pelo Painel do Aluno
	LoadData() 
	AC411Sort()
endif

oDlgReq:Activate()

Return .T.

//
//
//
Static Function SaveIni()

if File( cFileName )
	FErase( cFileName )
endif

AcaLog( cFileName, "cTipoFil	:= '"+cTipoFil+"'" )
AcaLog( cFileName, "cCursoFil	:= '"+cCursoFil+"'" )
AcaLog( cFileName, "cUnidFil	:= '"+cUnidFil+"'" )
AcaLog( cFileName, "cGrupoFil	:= '"+cGrupoFil+"'" )
AcaLog( cFileName, "cRAFil		:= '"+cRAFil+"'" )
AcaLog( cFileName, "cNomeFil	:= '"+cNomeFil+"'" )

AcaLog( cFileName, "lStatus1	:= "+if(lStatus1, ".T.", ".F.") )
AcaLog( cFileName, "lStatus2	:= "+if(lStatus2, ".T.", ".F.") )
AcaLog( cFileName, "lStatus3	:= "+if(lStatus3, ".T.", ".F.") )
AcaLog( cFileName, "lStatus4	:= "+if(lStatus4, ".T.", ".F.") )
AcaLog( cFileName, "lStatus5	:= "+if(lStatus5, ".T.", ".F.") )
AcaLog( cFileName, "lStatus6	:= "+if(lStatus6, ".T.", ".F.") )
AcaLog( cFileName, "lStatus7	:= "+if(lStatus7, ".T.", ".F.") )

Return .T.

//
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
Local cQuery    := ""   
Local cQuery2   := ""
Local i, nPos
Local aCBox
Local cTipo		:= Subs( cTipoFil	, 201 )
Local cCurso	:= Subs( cCursoFil	, 201)
Local cUnid		:= Subs( cUnidFil	, 201)
Local cGrupo	:= Subs( cGrupoFil	, 201)  
Local cRA	    := Subs( cRAFil	 ,1, Tamsx3("JA2_NUMRA")[1]) 
Local cNome     := Subs( cNomeFil,1, Tamsx3("JA2_NOME")[1]) 
Local cRECNOAT  := ""
Local cIn		:= if(lStatus1, "'1',","")+if(lStatus2, "'2',","")+if(lStatus3, "'3',","")+if(lStatus4, "'4',","")+if(lStatus5, "'5',","")+if(lStatus6, "'6',","")+if(lStatus7, "'7',","")
cIn := Left( cIn, Len(cIn)-1 )

cQuery := "select distinct JBH.R_E_C_N_O_ REC,JBH.JBH_NUM NUM"
cQuery += "  from "
cQuery += RetSQLName("JBH")+" JBH, "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JA2")+" JA2 "
cQuery += " where JBH_FILIAL = '"+xFilial("JBH")+"' and JBH.D_E_L_E_T_ = ' ' "
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' ' "
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' ' "
cQuery += "   and JA2_FILIAL = '"+xFilial("JA2")+"' and JA2.D_E_L_E_T_ = ' ' "
cQuery += "   and JBE_NUMRA  = JBH_CODIDE "
cQuery += "   and JA2_NUMRA  = JBE_NUMRA "
cQuery += "   and JBE_CODCUR = JAH_CODIGO "
if lStatus1 .or. lStatus2 .or. lStatus3 .or. lStatus4 .or. lStatus5 .or. lStatus6 .or. lStatus7
	cQuery += "   and JBH_STATUS in ("+cIn+") "
endif
if !Empty( cTipo )
	cQuery += "   and JBH_TIPO = '"+cTipo+"' "
endif
if !Empty( cCurso )
	cQuery += "   and JAH_CURSO = '"+cCurso+"' "
endif
if !Empty( cUnid )
	cQuery += "   and JAH_UNIDAD = '"+cUnid+"' "
endif
if !Empty( cGrupo )
	cQuery += "   and JAH_GRUPO = '"+cGrupo+"' "
endif
if !Empty( cRA )
	cQuery += "   and JBE_NUMRA = '"+cRA+"' "
endif
if !Empty( cNome )
	cQuery += "   and JA2_NOME LIKE '"+Upper(Alltrim(cNome))+"%' "
endif

cQuery := ChangeQuery( cQuery )
if Select("QRY411") > 0
	QRY411->( dbCloseArea() )
endif
dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery),"QRY411",.F.,.F.)

aDados := {}
QRY411->( DbGotop() )
while QRY411->( !eof() )
	if cRECNOAT <> Str(QRY411->REC)+QRY411->NUM 			   	    	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Lista a possibilidade de existirem solicitações de Log de Requerimento³
		//³trazendo a última ocorrencia do mesmo.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery2 := " select "  
		cQuery2 += "	 max(jhs.r_e_c_n_o_) rec "		
		cQuery2 += "  from "+RetSqlName("JHS")+" jhs "
		cQuery2 += " where jhs.jhs_filial = '"+xFilial("JHS")+"' "
		cQuery2 += "  and  jhs.d_e_l_e_t_ <> '*' "
		cQuery2 += "  and  jhs.jhs_nreque = '"+QRY411->NUM+"' "		
		cQuery2 := ChangeQuery( cQuery2 )
		if Select("QryLog") > 0
			QryLog->( dbCloseArea() )
		endif
		dbUseArea(.T.,"TopConn",TCGenQry(,,cQuery2),"QryLog",.F.,.F.)
		//Informações relativas a ultimo registro de Log encontrado        
		QryLog->( DbGotop() ) 
		JHS->( dbGoTo( QryLog->REC ) )
		cDataLog := Substr(DtoS(JHS->JHS_DATA),7,2)+"/"+Substr(DtoS(JHS->JHS_DATA),5,2)+"/"+Substr(DtoS(JHS->JHS_DATA),1,4)
		//Alimentação Total
		JBH->( dbGoTo( QRY411->REC ) )
		aAdd( aDados, Array(len(aSX3)+1) )
		for i := 1 to len( aSX3 )
			if aSX3[i,2] == "V"
				aDados[len(aDados),i] := &(aSX3[i,3])
			elseif Alltrim(aSX3[i,1]) == "Legend"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Montagem de Legenda³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Do Case
					Case JBH->JBH_STATUS == "1"
						aDados[len(aDados),i] := oGreen		// Deferido
					Case JBH->JBH_STATUS == "2"
						aDados[len(aDados),i] := oBlack		// Indeferido
					Case JBH->JBH_STATUS == "3"
						aDados[len(aDados),i] := oYellow	// Pendente
					Case JBH->JBH_STATUS == "4"
						aDados[len(aDados),i] := oRed		// Atrasado
					Case JBH->JBH_STATUS == "5"
						aDados[len(aDados),i] := oBlue		// Aguardando Vaga
					Case JBH->JBH_STATUS == "6"
						aDados[len(aDados),i] := oGray		// Cancelado
					Case JBH->JBH_STATUS == "7"
						aDados[len(aDados),i] := oBrown		// Pagamento Pendente
				EndCase
			elseif Alltrim(aSX3[i,1]) == "JHS_USERLO"
				aDados[len(aDados),i] := JHS->JHS_USERLO
			elseif Alltrim(aSX3[i,1]) == "JHS_DATA"
				aDados[len(aDados),i] := iif(Empty(JHS->JHS_DATA),CtoD("  /  /  "),cDataLog)
			elseif Alltrim(aSX3[i,1]) == "JHS_HORA"
				aDados[len(aDados),i] := iif(Empty(JHS->JHS_HORA),CriaVar("JHS_HORA"),JHS->JHS_HORA)
			elseif Alltrim(aSX3[i,1]) == "JHS_TPOPER"
				aDados[len(aDados),i] := JHS->JHS_TPOPER
			else
				aDados[len(aDados),i] := JBH->( FieldGet(FieldPos(aSX3[i,1])) )
			endif
			
			// Trata combobox
			if !Empty(aSX3[i,4])
				aCBox := RetSx3Box(aSX3[i,4],,,1)
				if ( nPos := aScan( aCBox, {|x| x[2] == aDados[len(aDados),i] } ) ) > 0
					aDados[len(aDados),i] := aCBox[nPos,3]
				endif
			endif
		next i
		aDados[len(aDados),len(aSX3)+1] := QRY411->REC
		cRECNOAT := Str(QRY411->REC)+QRY411->NUM
	endif 
	QryLog->( dbCloseArea() )
	QRY411->( dbSkip() )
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

QRY411->( dbCloseArea() )
dbSelectArea("JBH")

Return


//
//
//
Static Function AC441Ord(nCol)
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

AC411Sort()
Return

//
//
//
Static Function AC411Sort()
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

//
//
//
Function AC411Doc()
Local oMenu
Local aMenu			:= {}
Local nFor			:= 0
Local cQuery
Local cAlias		:= GetNextAlias()

cQuery := "Select JIY_CODDOC, JIY_DESDOC"
cQuery += "  from "+RetSQLName("JIY")
cQuery += " where JIY_FILIAL = '"+xFilial("JIY")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JIY_STATUS = '1'"
cQuery += " order by JIY_DESDOC"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

while (cAlias)->( !eof() )
	aAdd( aMenu, { Alltrim((cAlias)->JIY_DESDOC), &("{|| AC695Emite('"+(cAlias)->JIY_CODDOC+"') }") } ) 
	(cAlias)->( dbSkip() )
end
(cAlias)->( dbCloseArea() )
dbSelectArea("JA2")

MENU oMenu POPUP

For nFor:= 1 To Len(aMenu)

        MenuAddItem( aMenu[nFor,1] ,;
	   			 /*<cMsg>*/ , ;
 		       	 /*<.checked.>*/,;
 		       	 .T.,;
	             /*aMenu[nFor,2]*/,;
	             /*<cBmpFile>*/,;
	             /*<cResource>*/,;
	             oMenu,;
	             aMenu[nFor,2],;
	             /*<nState>*/,;
	             /*<nVirtKey>*/,;
	             /*<.help.>*/,;
	             /*<nHelpId>*/,;
	             /*[<{uWhen}>]*/,;
	             /*<.break.>*/ )
Next nFor

ENDMENU

ACTIVATE POPUP oMenu AT MouseX(), MouseY()

Return

Static Function MouseX()
Return oDlgReq:oCtlFocus:nLeft+2

Static Function MouseY()
Return oDlgReq:nTop+oDlgReq:oCtlFocus:nTop+oDlgReq:oCtlFocus:nHeight+100  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Aca411Leg ºAutor  ³Denis D. Almeida    º Data ³  08/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de Legenda para apresentação na tela de Manutenção º±±
±±º          ³de Requerimentos                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Aca411Leg 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de variáveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aLegenda	:= { {"BR_VERDE"	, STR0027 },; //"Deferido"
					 {"BR_AMARELO"	, STR0028 },; //"Pendente"
					 {"BR_PRETO"	, STR0029 },; //"Indeferido"
					 {"BR_VERMELHO"	, STR0030 },; //"Atrasado"
					 {"BR_AZUL"		, STR0023 },; //"Aguardando Vaga"
					 {"BR_CINZA"	, STR0031 },; //"Cacelado"
					 {"BR_MARRON"	, STR0032 }}  //"Pagamento Pendente"
//Efetua montagem de Legenda
BrwLegenda(STR0033,STR0010,aLegenda) //"Curso Padrão"###"Legenda" //"Atendimento - Requerimentos"###"Legenda"
Return .T.
                                                                                                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aRotina   := {	{ STR0002	, "AXPESQUI"  ,  0, 1 },; //"Pesquisar"
						{ STR0003	, "ACA410Inc" ,  0, 2 },; //"Visualizar"
						{ STR0004		, "ACA410Inc" ,  0, 3 },; //"Incluir"
						{ STR0005		, "ACA410Inc" ,  0, 4 },; //"Alterar"
						{ STR0006		, "ACA410Inc" ,  0, 5 },; //"Excluir"
						{ STR0007	, "ACA410Inc" ,  0, 6 },; //"Manutencao"
						{ STR0008	, "MsDocument",  0, 7 },; //"Conheciment"
						{ STR0009		, "ACA410Bol" ,  0, 8 },; //"Boleto"
						{ STR0010		, "ACA410Leg" ,  0, 9 },; //"Legenda"
						{ STR0011		, "ACA410Fil" ,  0,10 } } //"Filtro"


Return aRotina