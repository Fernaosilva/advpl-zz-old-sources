#INCLUDE "PROTHEUS.CH" 
#INCLUDE "MSMGADD.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "SIGAWIN.CH"
#INCLUDE "ACAA683.CH"
#INCLUDE "ACADEF.CH"

Static nTamGrupo	:= TamSx3("JAH_GRUPO")[1]
Static nTamCurso	:= TamSx3("JAF_COD")[1]
Static nTamDesc		:= TamSx3("JAF_DESC")[1]
Static nTamUnid		:= TamSx3("JAH_UNIDAD")[1]
Static nTamTurno	:= TamSx3("JAH_TURNO")[1]
Static nTamAno		:= TamSx3("JAR_ANOLET")[1]
Static nTamPeriod	:= TamSx3("JAR_PERIOD")[1]
Static nTamPerlet	:= TamSx3("JBK_PERLET")[1]
Static nTamTurma	:= TamSx3("JBK_TURMA")[1]
// variaveis para emissao do boleto ( SE1 )
Static cMV1DUP, cMVSIMB1, nMV_ACMULTA, nMV_TXPER, cMVACMXDIS, aPrefixo, cMVACTVENC, cSE1NUM
// :: legenda
Static oVerde		:= LoadBitmap( GetResources(), "BR_VERDE" )
Static oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO" )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA683   บAutor  ณWilker Valladares   บ Data ณ  05/07/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriar uma rotina de geracao antecipada de titulos de re-    บฑฑ
ฑฑบ          ณtricula, que possibilite a geracao dos titulos antes mesmo  บฑฑ
ฑฑบ          ณda promocao dos alunos, sempre com valor cheio e sem ava-   บฑฑ
ฑฑบ          ณliacao de percentual de frequencia ou desempenho academico  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA683()
Local cTitTela      := STR0001						// Variavel recebe o Nome da Tela

Local cGrupoFil		:= Space(nTamGrupo)
Local cCursoFil		:= Space(nTamCurso)
Local cDescFil		:= Space(nTamDesc)
Local cUnidFil		:= Space(nTamUnid)
Local cTurnoFil		:= Space(nTamTurno)
Local cPerLetFil	:= Space(nTamPerlet)
Local cTurmaFil		:= Space(nTamTurma)
Local nValor        := 0
Local dDtVct		:= dDatabase + 15
Local cBtn1         := Space(01)
Local cBtn2         := Space(01)
Local cBtn3         := Space(01)

Local oGrp1,oSay1,oCursoFil,oSay4,oUnidFil,oSay5,oTurnoFil,oDescFil,oSay2,oSay3,oAnoFil,oPeriodFil,oSay6,oPerLetFil,oSay0,oGrupoFil,oSay8,oTurmaFil,oMark,oChkAll,oList
Local aGrupos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FC"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_GRUPO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aTurnos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "F5"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_TURNO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aUnidades		:= aSort( ACToArray( "JA3" /*cAlias*/, 1/*nIndex*/,     /*cChave sem filial*/, {|| PadR(JA3->JA3_DESLOC,200)+JA3->JA3_CODLOC }/*bRet*/, .T./*lBranco*/, {|| JA3->JA3_TIPO == "1" }/*bFiltro*/) )

Local aCampos       := {} // utilizado para definir campos que serao exibidos no MsMark
Local aButtons      := {	{ 'VERDE'   , { || AC683Legend()  }, STR0029 } }	//"Legenda"
Local aHeaderAlu    := { "", STR0024, STR0025, STR0026, STR0027, STR0028 } //  "", "RA", "Nome do Aluno", "Curso Vigente", "Ano", "Perํodo"

//******************************************************************************************************************
// O Ano Letivo e o Periodo do Ano sao obtidos atraves de um parametro, onde o usuario informa o periodo corrente
//******************************************************************************************************************
Local cAnoLet := GetNewPar( "MV_ACANOCR", Space(4) )  //Parametro que controla o Ano Letivo corrente
Local cPerAno := GetNewPar( "MV_ACPERCR", Space(2) )  //Parametro que controla o Periodo do Ano corrente

Private oDlgOpcao									 	// Variavel Objeto da Tela
Private cMarca 	 	:= GetMark()      				   	// Variavel marca MsSelect()
Private aAlunos     := {}                             	// Alunos envolvidos na selecao que serao mostrados no TLISTBOX	 	  
Private lChk          := .F.						   	// Guarda o valor do objeto - marcar todos os alunos ?

aCampos := { 	{ "TRB_OK"		, , "  "           	, " "            	},;
				{ "JAH_CODIGO" 	, ,	STR0002			, "@!"  	  		},;// codigo
				{ "JAH_DESC"	, ,	STR0003		    , "@!"  	  		},;// descricao
				{ "JA3_DESLOC"	, ,	STR0041		    , "@!"  	  	 	},;// unidade
				{ "X5_DESCRI"	, ,	STR0042		    , "@!"  	  	 	},;// turno
				{ "JAR_ANOLET"	, ,	STR0043		    , "@!"  	  	 	},;// ano
				{ "JAR_PERLET"	, ,	STR0044 		, "@!"  	  	 	}} // periodo


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarregar TRB para sele็ใo de cursosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AC683Cursos( oMark, cAnoLet, cPerAno )

oDlgOpcao := MSDIALOG():Create()
oDlgOpcao:cName := "oDlgOpcao"
oDlgOpcao:cCaption := cTitTela
oDlgOpcao:nLeft := 0
oDlgOpcao:nTop := 0
oDlgOpcao:nWidth := 750
oDlgOpcao:nHeight := 550
oDlgOpcao:lShowHint := .F.
oDlgOpcao:lCentered := .T.
oDlgOpcao:bInit := {|| EnchoiceBar ( oDlgOpcao , {||AC683Bolet( cAnoLet,cPerAno,dDtVct,nValor)} , {||oDlgOpcao:End()} , , aButtons ,  ,  )  }

oGrp1 := TGROUP():Create(oDlgOpcao)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := STR0004
oGrp1:nLeft := 4
oGrp1:nTop := 25
oGrp1:nWidth := 730
oGrp1:nHeight := 115
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

TSay():New( 22/*<nRow>*/, 007/*<nCol>*/, {|| STR0005 }			/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 22/*<nRow>*/, 087/*<nCol>*/, {|| STR0006 }	   		/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 22/*<nRow>*/, 122/*<nCol>*/, {|| STR0007 } 		/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 25/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 22/*<nRow>*/, 272/*<nCol>*/, {|| STR0008 }			/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 90/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 44/*<nRow>*/, 007/*<nCol>*/, {|| STR0009 }			/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 25/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 44/*<nRow>*/, 150/*<nCol>*/, {|| STR0010 }			/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

//grupos
oGrupoFil := TCOMBOBOX():Create(oDlgOpcao)
oGrupoFil:cName := "oGrupoFil"
oGrupoFil:nLeft := 14
oGrupoFil:nTop := 60
oGrupoFil:nWidth := 150
oGrupoFil:nHeight := 21
oGrupoFil:lShowHint := .F.
oGrupoFil:lReadOnly := .F.
oGrupoFil:Align := 0
oGrupoFil:cVariable := "cGrupoFil"
oGrupoFil:bSetGet := {|u| If(PCount()>0,cGrupoFil:=u,cGrupoFil) }
oGrupoFil:lVisibleControl := .T.
oGrupoFil:aItems := aGrupos
oGrupoFil:nAt := 0
oGrupoFil:bChange := {|| AC683Cursos( oMark, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, oList ) }

//cursos
oCursoFil := TGET():Create(oDlgOpcao)
oCursoFil:cF3 := "JAF"
oCursoFil:cName := "oCursoFil"
oCursoFil:nLeft := 174
oCursoFil:nTop := 60
oCursoFil:nWidth := 66
oCursoFil:nHeight := 21
oCursoFil:lShowHint := .F.
oCursoFil:lReadOnly := .F.
oCursoFil:Align := 0
oCursoFil:cVariable := "cCursoFil"
oCursoFil:bSetGet := {|u| If(PCount()>0,cCursoFil:=u,cCursoFil) }
oCursoFil:lVisibleControl := .T.
oCursoFil:lPassword := .F.
oCursoFil:lHasButton := .F.
oCursoFil:bValid := {|| (Empty(cCursoFil) .or. ExistCpo("JAF",cCursoFil,1)) .and. Eval( {|| cDescFil := if( Empty(cCursoFil), "", Posicione("JAF",1,xFilial("JAF")+cCursoFil,"JAF_DESC") ) , .T.} ) .and. AC683Cursos( oMark, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, oList ) }

//descricao do curso
oDescFil := TGET():Create(oDlgOpcao)
oDescFil:cName := "oDescFil"
oDescFil:nLeft := 244
oDescFil:nTop := 60
oDescFil:nWidth := 290
oDescFil:nHeight := 21
oDescFil:lShowHint := .F.
oDescFil:lReadOnly := .T.
oDescFil:Align := 0
oDescFil:cVariable := "cDescFil"
oDescFil:bSetGet := {|u| If(PCount()>0,cDescFil:=u,cDescFil) }
oDescFil:lVisibleControl := .T.
oDescFil:lPassword := .F.
oDescFil:lHasButton := .F.
oDescFil:bWhen := { || .F. }

//ano letivo
oAnoFil := TGET():Create(oDlgOpcao)
oAnoFil:cName := "oAnoFil"
oAnoFil:nLeft := 544
oAnoFil:nTop := 60
oAnoFil:nWidth := 32
oAnoFil:nHeight := 21
oAnoFil:lShowHint := .F.
oAnoFil:lReadOnly := .F.
oAnoFil:Align := 0
oAnoFil:cVariable := "cAnoLet"
oAnoFil:bSetGet := {|u| If(PCount()>0,cAnoLet:=u,cAnoLet) }
oAnoFil:lVisibleControl := .T.
oAnoFil:lPassword := .F.
oAnoFil:lHasButton := .F.
oAnoFil:bChange := {|| AC683Cursos( oMark, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, oList ) }

//periodo letivo
oPeriodFil := TGET():Create(oDlgOpcao)
oPeriodFil:cName := "oPeriodFil"
oPeriodFil:nLeft := 593
oPeriodFil:nTop := 60
oPeriodFil:nWidth := 12
oPeriodFil:nHeight := 21
oPeriodFil:lShowHint := .F.
oPeriodFil:lReadOnly := .F.
oPeriodFil:Align := 0
oPeriodFil:cVariable := "cPerAno"
oPeriodFil:bSetGet := {|u| If(PCount()>0,cPerAno:=u,cPerAno) }
oPeriodFil:lVisibleControl := .T.
oPeriodFil:lPassword := .F.
oPeriodFil:lHasButton := .F.
oPeriodFil:bChange := {|| AC683Cursos( oMark, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, oList ) }

//unidades
oUnidFil := TCOMBOBOX():Create(oDlgOpcao)
oUnidFil:cName := "oUnidFil"
oUnidFil:nLeft := 14
oUnidFil:nTop := 104
oUnidFil:nWidth := 275
oUnidFil:nHeight := 21
oUnidFil:lShowHint := .F.
oUnidFil:lReadOnly := .F.
oUnidFil:Align := 0
oUnidFil:cVariable := "cUnidFil"
oUnidFil:bSetGet := {|u| If(PCount()>0,cUnidFil:=u,cUnidFil) }
oUnidFil:lVisibleControl := .T.
oUnidFil:aItems := aUnidades
oUnidFil:nAt := 0
oUnidFil:bChange := {|| AC683Cursos( oMark, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, oList ) }

//turno
oTurnoFil := TCOMBOBOX():Create(oDlgOpcao)
oTurnoFil:cName := "oTurnoFil"
oTurnoFil:nLeft := 300
oTurnoFil:nTop := 104
oTurnoFil:nWidth := 190
oTurnoFil:nHeight := 21
oTurnoFil:lShowHint := .F.
oTurnoFil:lReadOnly := .F.
oTurnoFil:Align := 0
oTurnoFil:cVariable := "cTurnoFil"
oTurnoFil:bSetGet := {|u| If(PCount()>0,cTurnoFil:=u,cTurnoFil) }
oTurnoFil:lVisibleControl := .T.
oTurnoFil:aItems := aTurnos
oTurnoFil:nAt := 0
oTurnoFil:bChange := {|| AC683Cursos( oMark, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, oList ) }

oChkAll := TCHECKBOX():Create(oDlgOpcao)
oChkAll:cName := "oChkAll"
oChkAll:cCaption := STR0012 // Marcar todos os cursos
oChkAll:nLeft := 4
oChkAll:nTop := 140
oChkAll:nWidth := 200
oChkAll:nHeight := 17
oChkAll:lShowHint := .F.
oChkAll:lReadOnly := .F.
oChkAll:cVariable := "lChk"
oChkAll:bSetGet := {|u| If(PCount()>0,lChk:=u,lChk) }
oChkAll:Align := 0
oChkAll:lVisibleControl := .T.
oChkAll:bChange := {|| AC683MarkAll(lChk), oMark:oBrowse:Refresh(), AC683AllAlu( oList, cAnoLet, cPerAno ) }

//selecao de cursos
oMark:= MsSelect():New("TRB","TRB_OK","TRB_STATUS <> '1'",aCampos,,cMarca,{80, 3 , 150, 365 },,,oDlgOpcao)
oMark:bAval               := { || AC683Mark(cMarca, oMark), AC683Alunos( oList, cAnoLet, cPerAno )   }
oMark:oBrowse:lhasMark    := .T.
oMark:oBrowse:lCanAllmark := .T.     
oMark:oBrowse:bAllMark :={ || AC683AllAlu( oList, cAnoLet, cPerAno ) }

oSayAlunos := TSAY():Create(oDlgOpcao)
oSayAlunos:cName := "oSayAlunos"
oSayAlunos:cCaption := STR0030 //"Alunos envolvidos com a sele็ใo acima:" 
oSayAlunos:nLeft := 4
oSayAlunos:nTop := 310
oSayAlunos:nWidth := 550
oSayAlunos:nHeight := 17
oSayAlunos:lShowHint := .F.
oSayAlunos:lReadOnly := .F.
oSayAlunos:Align := 0
oSayAlunos:lVisibleControl := .T.
oSayAlunos:lWordWrap := .F.
oSayAlunos:lTransparent := .F.

oList := TWBrowse():New( 165/*<nRow>*/, 3/*<nCol>*/, 362/*<nWidth>*/, 75/*<nHeigth>*/, /*[\{|| \{<Flds> \} \}]*/, aHeaderAlu /*[\{<aHeaders>\}]*/, /*[\{<aColSizes>\}]*/, oDlgOpcao/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ )

aAdd( aAlunos, { oVermelho, "", "", "", "", "" } )
oList:SetArray(aAlunos)
oList:bLine := { || {       aAlunos[oList:nAt,01],;    // Objeto
                             aAlunos[oList:nAt,02],;    // C๓digo do Numero do Ra
                             aAlunos[oList:nAt,03],;    // Nome
                             aAlunos[oList:nAt,04],;    // Curso Vigente
                             aAlunos[oList:nAt,05],;    // Ano Letivo
                             aAlunos[oList:nAt,06] }}   // Periodo Letivo

oAnoFil:Refresh()
oPeriodFil:Refresh()

//botao gerar boletos
oSBtn1:= TBUTTON():Create(oDlgOpcao)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := STR0013 // "Gerar Boletos"
oSBtn1:nLeft := 4
oSBtn1:nTop := 500
oSBtn1:nWidth := 132
oSBtn1:nHeight := 22
oSBtn1:lShowHint := .F.
oSBtn1:lReadOnly := .F.
oSBtn1:Align := 0
oSBtn1:cVariable := "cBtn1"
oSBtn1:bSetGet := {|u| If(PCount()>0,cBtn1:=u,cBtn1) }
oSBtn1:lVisibleControl := .T.
oSBtn1:bLClicked := {|| AC683Bolet( cAnoLet,cPerAno,dDtVct,nValor) }

//botao ver valores
oSBtn2:= TBUTTON():Create(oDlgOpcao)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := STR0047 // Ver Valores
oSBtn2:nLeft := 140
oSBtn2:nTop := 500
oSBtn2:nWidth := 132
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:cVariable := "cBtn2"
oSBtn2:bSetGet := {|u| If(PCount()>0,cBtn2:=u,cBtn2) }
oSBtn2:lVisibleControl := .T.
oSBtn2:bLClicked := {|| AC683ValJB5() }

//botao cancelar
oSBtn3:= TBUTTON():Create(oDlgOpcao)
oSBtn3:cName := "oSBtn3"
oSBtn3:cCaption := STR0014 // "Cancelar"
oSBtn3:nLeft := 275
oSBtn3:nTop := 500
oSBtn3:nWidth := 132
oSBtn3:nHeight := 22
oSBtn3:lShowHint := .F.
oSBtn3:lReadOnly := .F.
oSBtn3:Align := 0
oSBtn3:cVariable := "cBtn3"
oSBtn3:bSetGet := {|u| If(PCount()>0,cBtn3:=u,cBtn3) }
oSBtn3:lVisibleControl := .T.
oSBtn3:bLClicked := {|| oDlgOpcao:End() }
                        
ACTIVATE MSDIALOG oDlgOpcao

if Select("TRB") > 0
	TRB->( dbCloseArea() )
endif
dbselectarea("JA2")
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683CursosบAutor  ณWilker Valladares   บ Data ณ  06/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณComponente para filtrar os cursos vigentes conforme para-    บฑฑ
ฑฑบ          ณmetros informados na tela de geracao de boletos antecipados  บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpO1 : Objeto do MsSelect de sele็ใo de cursos             บฑฑ
ฑฑบ          ณ ExpC1 : Ano Letivo Atual                                    บฑฑ
ฑฑบ          ณ ExpC2 : Perํodo Letivo Atual                                บฑฑ
ฑฑบ          ณ ExpC3 : Grupo de Cursos                                     บฑฑ
ฑฑบ          ณ ExpC4 : Curso Padrใo                                        บฑฑ
ฑฑบ          ณ ExpC5 : Unidade                                             บฑฑ
ฑฑบ          ณ ExpC6 : Turno                                               บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC683Cursos( oMark, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, oList  )
Local aStruct  := {}
Local cQuery   := ""
Local _cArqAux
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDesativar o objeto - marcar todos os cursos.                      ณ
//ณA variavel lChk ้ uma private que esta associada ao objeto oChkAllณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lChk := .F.

CursorWait()

cGrupoFil := iif( !Empty(cGrupoFil), Substr(cGrupoFil,201)	, "" )
cUnidFil  := iif( !Empty(cUnidFil),  Substr(cUnidFil,201)	, "" )
cTurnoFil := iif( !Empty(cTurnoFil), Substr(cTurnoFil,201)	, "" )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta array com os cursos vigentes ativos do ano e periodo passado como parametroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT JAH_CODIGO, JAH_DESC, JAF_REGIME, JAH_STATUS, JAR_PERLET, JAR_HABILI, JA3_DESLOC, JAR_ANOLET, JAR_PERLET, X5_DESCRI "
cQuery += " FROM " + RetSqlName("JAR") + " JAR, " 
cQuery += RetSqlName("JAH")+ " JAH, " 
cQuery += RetSqlName("JAF")+ " JAF, "  
cQuery += RetSqlName("JA3")+ " JA3, "
cQuery += RetSqlName("SX5")+ " SX5  "
cQuery += "  WHERE JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += "  AND JAR_ANOLET = '" + cAnoLet  + "'"
cQuery += "  AND JAR_PERIOD = '" + cPerAno  + "'"
cQuery += "  AND JAR.D_E_L_E_T_ = ' ' "
cQuery += "  AND JAH_FILIAL = '" + xFilial("JAH") + "'"
cQuery += "  AND JAH_CODIGO = JAR_CODCUR "
cQuery += "  AND JA3_FILIAL = '" + xFilial("JA3") + "'"
cQuery += "  AND JA3_CODLOC = JAH_UNIDAD "
cQuery += "  AND JA3.D_E_L_E_T_ = ' ' "
cQuery += "  AND X5_FILIAL = '" + xFilial("SX5") + "'"
cQuery += "  AND X5_TABELA = 'F5' "
cQuery += "  AND X5_CHAVE = JAH_TURNO "
cQuery += "  AND SX5.D_E_L_E_T_ = ' ' "
                                       
if ! Empty( cGrupoFil )
	cQuery += "  AND JAH_GRUPO = '" + cGrupoFil + "'"
endif

if ! Empty( cCursoFil )
	cQuery += "  AND JAH_CURSO = '" + cCursoFil + "'"
endif

if ! Empty( cTurnoFil )
	cQuery += "  AND JAH_TURNO = '" + cTurnoFil + "'"
endif

if ! Empty( cUnidFil )
	cQuery += "  AND JAH_UNIDAD = '" + cUnidFil + "'"
endif

cQuery += "  AND JAH_STATUS = '1' "
cQuery += "  AND JAH.D_E_L_E_T_ = ' ' "

cQuery += "  AND JAF_FILIAL = '" + xFilial("JAF") + "' "
cQuery += "  AND JAF_COD = JAH_CURSO "
cQuery += "  AND JAF_VERSAO = JAH_VERSAO "
cQuery += "  AND JAF.D_E_L_E_T_ = ' ' "

cQuery += "  ORDER BY JAH_DESC "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYCUR", .F., .T.)

aStruct := QRYCUR->( dbStruct() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona o campo TRB_OK para receber a marca็ใo do usuแrioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aStruct,{"TRB_OK","C",2,0} )
aAdd( aStruct,{"TRB_STATUS","C",1,0} )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o arquivo de trabalho para selecao de usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cArqAux := CriaTrab(aStruct,.T.)

if Select("TRB") > 0
	TRB->( dbCloseArea() )
endif
dbUseArea( .T.,, _cArqAux, "TRB", .F., .F. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega o TRB que alimenta a grid de sele็ใo com o ณ
//ณresultado da sele็ใo do usuแrio                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
while QRYCUR->( !eof() )
	RecLock("TRB",.T.)
	TRB->JAH_CODIGO	:=	QRYCUR->JAH_CODIGO
	TRB->JAH_DESC	:=	QRYCUR->JAH_DESC
	TRB->JAF_REGIME :=	QRYCUR->JAF_REGIME
	TRB->JA3_DESLOC :=	QRYCUR->JA3_DESLOC
	TRB->X5_DESCRI  :=	QRYCUR->X5_DESCRI
	TRB->JAR_ANOLET :=	QRYCUR->JAR_ANOLET
	TRB->JAR_PERLET :=	QRYCUR->JAR_PERLET
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCaso existe calendario financeiro para este curso, periodo permitir a selecao do cursoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	TRB->TRB_STATUS :=	iif( AC683TFina( QRYCUR->JAH_CODIGO, QRYCUR->JAR_PERLET, QRYCUR->JAR_HABILI ), "1"," " )
	TRB->( msUnlock() )
	
	QRYCUR->( dbSkip() )
end

TRB->( dbgotop() )
QRYCUR->( dbCloseArea() )
dbselectarea("JA2")
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza o componente refresh do MsSelect()ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if oMark <> nil
	oMark:oBrowse:Refresh()
endif
                             
if oList <> nil
	aAlunos := {}
	aAdd( aAlunos, { oVermelho, "", "", "", "", "" } )
	oList:SetArray(aAlunos)
	oList:bLine := { || {     	aAlunos[oList:nAt,01],;    // Objeto
								aAlunos[oList:nAt,02],;    // C๓digo do Numero do Ra
								aAlunos[oList:nAt,03],;    // Nome
								aAlunos[oList:nAt,04],;    // Curso Vigente
								aAlunos[oList:nAt,05],;    // Ano Letivo
								aAlunos[oList:nAt,06] }}   // Periodo Letivo
	oList:Refresh()
endif

CursorArrow()
dbselectarea("JA2")                      
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683Mark  บAutor  ณWilker Valladares   บ Data ณ  06/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a marcacao da selecao do usuario no arquivo temporario   บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Selecao do usuแrio                                  บฑฑ
ฑฑบ          ณ ExpO1 : Objeto MsSelect de selecao de cursos vigentes       บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC683Mark(cMarca, oMark)
if Reclock("TRB",.F.)
	iif(cMarca <> TRB->TRB_OK, TRB->TRB_OK := cMarca,TRB->TRB_OK := " ")
	TRB->( msUnlock() )
endif
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683MarkAllบAutor  ณWilker Valladares   บ Data ณ  06/07/2006 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que dispara a marcacao de todos os cursos vigentes     บฑฑ
ฑฑบ          ณgerados no processo de filtro                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpL1 : Status do checkbox de marcacao de todos os cursos    บฑฑ
ฑฑบ          ณ         ( .T. - Marcar todos / .F. - Nใo marcar              บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()	 						                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC683MarkAll( lChk )
Local nRec := TRB->( Recno() )
if Select("TRB") > 0       
    TRB->( dbgotop() )
	While ! TRB->( Eof() )
		Reclock("TRB",.F.)
		TRB->TRB_OK := if( lChk, cMarca, "")
		TRB->( MsUnlock() )
		TRB->( dbskip() )
	End
endif
TRB->( dbgoto( nRec ) ) 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683Bolet  บAutor  ณWilker Valladares   บ Data ณ  07/07/2006 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que inicializa o processo de geracao de boletos        บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Ano Letivo a ser gerado                              บฑฑ
ฑฑบ          ณ ExpC2 : Periodo do Ano a ser gerado                          บฑฑ
ฑฑบ          ณ ExpD1 : Data de Vencimento                                   บฑฑ
ฑฑบ          ณ ExpN1 : Valor do Boleto                                      บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC683Bolet(cAno,cPeriodo,dDtVcto,nValor)

If MsgYesNo(STR0016,STR0017) //"Voc๊ tem certeza que deseja iniciar o processo de gera็ใo de boletos ?","Aten็ใo"
	Processa( {|| AC683GerBol(cAno,cPeriodo) }, STR0036, STR0037) // Gerando titulos...#Analisando os alunos
else
	MsgAlert(STR0018) //"Processo Cancelado !"
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683GerBolบAutor  ณWilker Valladares   บ Data ณ  09/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcedimento de gera็ใo dos boletos - gravacao no SE1        บฑฑ
ฑฑบ          ณBOLETOS DO TIPO MES                                          บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Ano Letivo a ser gerado                             บฑฑ
ฑฑบ          ณ ExpC2 : Periodo do Ano a ser gerado                         บฑฑ
ฑฑบ          ณ ExpD1 : Data de Vencimento                                  บฑฑ
ฑฑบ          ณ ExpN1 : Valor do Boleto                                     บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function  AC683GerBol(cAno,cPeriodo)
Local cQuery   := ""
Local nCount   := 0              
Local cPath    := __RelDir
Local cNomeArq := "AC683-"+dtos(dDatabase)+substr(time(),1,2)+substr(time(),4,2)
Local cExt     := ".##R"
Local cLog     := cPath + cNomeArq + cExt             
Local cNumBol  := ""
Local cCalFin  := "" // calendario financeiro
Local cBoleto  := ""
Local dDtVcto  

CursorWait()
TRB->( dbGoTop() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega parโmetros para gera็ใo de boletoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cMV1DUP == NIL
	cMV1DUP	:= GETMV("MV_1DUP")
EndIf

If cMVSIMB1 == NIL
	cMVSIMB1 := GETMV("MV_SIMB1")
EndIf

If nMV_ACMULTA == NIL
	nMV_ACMULTA	:= GETMV("MV_ACMULTA")
EndIf

If nMV_TXPER == NIL
	nMV_TXPER 	:= GETMV("MV_TXPER")
EndIf

If cMVACMXDIS == NIL
	cMVACMXDIS  := GETMV("MV_ACMXDIS")
EndIf

If cMVACTVENC == NIL
	cMVACTVENC  := GetMV("MV_ACTVENC")
EndIf

If aPrefixo == NIL
	aPrefixo 	:= ACPrefixo()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNavegar nas op็๕es selecionadas pelo usuแrio para gerar boletoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While ! TRB->( Eof() )

	if !Empty( TRB->TRB_OK ) .AND. TRB->TRB_STATUS == "1" // gerar boleto
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSelecionar os alunos que estao ativos no periodo informado na tela de gera็ใoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery := " SELECT JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_TURMA, JBE_HABILI, JBE_TURMA, A1_COD, A1_LOJA, A1_NOME "
		cQuery += " FROM " + RetSqlName("JBE")+ " JBE, " + RetSqlName("JA2")+ " JA2, " + RetSqlName("SA1")+ " SA1 "
		cQuery += " WHERE JBE_FILIAL = '" + xFilial("JBE") + "' "
		cQuery += " AND JBE_CODCUR = '" + TRB->JAH_CODIGO + "' "
		cQuery += " AND JBE_ANOLET = '" + cAno + "'"
		cQuery += " AND JBE_PERIOD = '" + cPeriodo + "'"
		cQuery += " AND JBE_ATIVO = '1'   "
		cQuery += " AND JBE.D_E_L_E_T_ = ' '  "
		cQuery += " AND JA2_FILIAL = '" + xFilial("JA2") + "'"
		cQuery += " AND JA2_NUMRA = JBE_NUMRA "
		cQuery += " AND JA2.D_E_L_E_T_ = ' '  "
		cQuery += " AND A1_FILIAL = '" + xFilial("SA1") + "'"
		cQuery += " AND A1_COD = JA2_CLIENT  "
		cQuery += " AND A1_LOJA = JA2_LOJA   "
		cQuery += " AND SA1.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		if Select("QRYALUNOS") > 0
			QRYALUNOS->( dbclosearea() )
		endif
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYALUNOS", .F., .T.)
		                            
		nCount := 0
		QRYALUNOS->( dbEval( {|| nCount++ } ) )
		QRYALUNOS->( dbGoTop() )
		
		ProcRegua( nCount )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPara cada aluno ativo no periodo anterior, gerar a parcela de MATณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		While ! QRYALUNOS->( Eof() )

			IncProc( STR0038 + " [ " +	QRYALUNOS->JBE_NUMRA + " ] " + STR0039 + " [ " + QRYALUNOS->JBE_CODCUR + " ] " ) // Aluno # Curso

			JB5->( dbsetorder(1) )                                                     
			if JB5->( dbseek( xFilial("JB5") + 	QRYALUNOS->(JBE_CODCUR+JBE_PERLET+JBE_HABILI ) ) )		                        
				While ! JB5->( Eof() ) .AND. JB5->( JB5_FILIAL+JB5_CODCUR+JB5_PERLET+JB5_HABILI ) == xFilial("JB5")+QRYALUNOS->(JBE_CODCUR+JBE_PERLET+JBE_HABILI )

					cSE1PARCELA := IF( cMV1DUP=="1", if( Val(JB5->JB5_PARCEL) < 10 , Str(Val(JB5->JB5_PARCEL),1) , CHR(55+Val(JB5->JB5_PARCEL)) ), CHR( Asc(cMV1DUP) + Val(JB5->JB5_PARCEL)-1 ) )
 					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณVerificar se o  mesmo titulo jแ foi geradoณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					cBoleto := AC683TemBol( QRYALUNOS->JBE_NUMRA, QRYALUNOS->JBE_CODCUR, QRYALUNOS->JBE_PERLET, cSE1PARCELA )
					if Empty(cBoleto) .AND. Val( JB5->JB5_PARCEL) > 1 // nao foi gerado nenhum titulo para esta parcela
				
						cSE1NUM     := GETSX8NUM("SE1","E1_NUM")
						cSE1TIPO    := "BOL"
						cSE1PREFIXO := aPrefixo[__MES]
						
						dDtVcto 	:= Posicione("JCC",4,xFilial("JCC")+JB5->JB5_CODFIN+JB5->JB5_PARCEL,"JCC_DATA")
				
						SE1->(dbSetOrder(1))	// Filial + Prefixo + Titulo + Parcela + Tipo
						Do While SE1->( dbSeek( xFilial( "SE1" ) + cSE1PREFIXO + cSE1NUM + cSE1PARCELA + cSE1TIPO ) )
							ConfirmSx8()
							cSE1NUM     := GETSX8NUM("SE1","E1_NUM")
						Enddo
				
						if SE1->(RecLock("SE1",.T.))
							SE1->E1_FILIAL  	:= xFilial("SE1")
							SE1->E1_PREFIXO 	:= cSE1PREFIXO
							SE1->E1_NUM     	:= cSE1NUM
							SE1->E1_PARCELA 	:= cSE1PARCELA
							SE1->E1_TIPO    	:= cSE1TIPO
							SE1->E1_CLIENTE 	:= QRYALUNOS->A1_COD
							SE1->E1_LOJA    	:= QRYALUNOS->A1_LOJA
							SE1->E1_NATUREZ 	:= &(GetMV("MV_ACNATMT"))
							SE1->E1_NOMCLI 		:= QRYALUNOS->A1_NOME
							SE1->E1_EMISSAO		:= dDataBase
							SE1->E1_VENCTO 		:= dDtVcto
							SE1->E1_VENCREA		:= DataValida( SE1->E1_VENCTO, .T. )
							SE1->E1_EMIS1  		:= SE1->E1_EMISSAO
							SE1->E1_VENCORI		:= SE1->E1_VENCTO
							SE1->E1_NUMRA  		:= QRYALUNOS->JBE_NUMRA
							SE1->E1_NRDOC  		:= QRYALUNOS->JBE_CODCUR+QRYALUNOS->JBE_PERLET
							SE1->E1_MOEDA  		:= 1
							SE1->E1_OCORREN		:= '01'
							SE1->E1_STATUS 		:= 'A'
							SE1->E1_ORIGEM 		:= 'ACAA683'
							SE1->E1_FLUXO  		:= 'S'
							SE1->E1_SITUACA		:= '0'
							SE1->E1_MULTNAT		:= "2"
							SE1->E1_PORTADO		:= ""
							SE1->E1_AGEDEP		:= ""
							SE1->E1_CONTA		:= ""
							SE1->E1_SITUACA 	:= "0"
							SE1->E1_VALOR	    := JB5->JB5_VALOR
							SE1->E1_VLMULTA		:= ((nMV_ACMULTA / 100) * JB5->JB5_VALOR )
							SE1->E1_VALJUR		:= ((nMV_TXPER / 100) * JB5->JB5_VALOR )
							SE1->E1_SALDO		:= JB5->JB5_VALOR
							SE1->E1_VLCRUZ		:= JB5->JB5_VALOR
							SE1->(MsUnlock())
					
							ConfirmSx8()
						endif
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณAtualizar o controle da JBE_BOLETOณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						JBE->( dbsetorder(3) )
						if JBE->( dbseek( xFilial("JBE") + "1" + QRYALUNOS->( JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI  ) ) )
							if Reclock("JBE",.F.) 
								JBE->JBE_BOLETO := Substr(JBE->JBE_BOLETO,1,Val(JB5->JB5_PARCEL)-1)+"X"+Substr(JBE->JBE_BOLETO,Val(JB5->JB5_PARCEL)+1)			
								JBE->( MsUnlock() )
							endif
						endif
					else  
              		  if Val( JB5->JB5_PARCEL ) > 1
	  					 Acalog(cLog,STR0031 + " " + QRYALUNOS->JBE_NUMRA + STR0045 + cBoleto + STR0046 + cSE1PARCELA ) //"O aluno # " jแ possui boleto MES para a chave " #" para a parcela "
	  		          endif
					endif
				 JB5->( dbskip() )	
				End	
			else // # nao existe calendario financeiro para este curso (jb5)
				Acalog(cLog, STR0040 + QRYALUNOS->JBE_CODCUR + " / " +  QRYALUNOS->JBE_PERLET + " / " +QRYALUNOS->JBE_HABILI ) // "Nใo existe calendแrio financeiro para o curso"
			endif
			QRYALUNOS->( dbskip() )
		End
	endif
	TRB->( dbskip() )
End

if Select("QRYALUNOS") > 0
	QRYALUNOS->( dbclosearea() )
endif
dbselectarea("JA2")

if Select("TRB") > 0
	TRB->( dbgotop() )
endif

CursorArrow()                                          

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Mostra o arquivo de Log.               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if File( cLog )
	if MsgYesNo(STR0023)  // "O sistema gerou um log de informa็๕es, visualiza o arquivo agora ?"
		OurSpool(cNomeArq)
	endif
else
	MsgInfo(STR0021) 	// Processo Finalizado!!
endif
                                    
dbselectarea("JA2")                      
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683TemBolบAutor  ณWilker Valladares   บ Data ณ  09/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe boleto de matricula para o aluno, no      บฑฑ
ฑฑบ          ณperiodo especificado pelo parametro                          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Numero do RA                                        บฑฑ
ฑฑบ          ณ ExpC2 : C๓digo do Curso Vigente                             บฑฑ
ฑฑบ          ณ ExpC3 : Perํodo Letivo                                      บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC683TemBol( cNumra, cCodCur, cPerlet, cParcela )
Local cBoleto := ""
Local cQuery  := ""                                    

cQuery := " SELECT E1_NUM "
cQuery += "  FROM " + RetSqlName("SE1")
cQuery += "   WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
cQuery += "   AND E1_PREFIXO = '" + aPrefixo[__MES] + "'"
cQuery += "   AND E1_NUMRA = '" + cNumra + "' "
cQuery += "   AND E1_NRDOC = '" + alltrim(cCodCur+cPerlet) + "'"
cQuery += "   AND E1_PARCELA = '" + cParcela + "'"
cQuery += "   AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRYBOL", .F., .T. )

cBoleto := QRYBOL->E1_NUM
QRYBOL->( dbclosearea() )      
dbselectarea("JA2")                      
Return cBoleto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683AlunosบAutor  ณWilker Valladares   บ Data ณ  11/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega o array de alunos afetados pela sele็ใo do usuario.  บฑฑ
ฑฑบ          ณO objetivo da rotina ้ permitir a atualizacao dinamica do    บฑฑ
ฑฑบ          ณlistbox atraves do evento de selecao do usuario              บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpO1 : Ojeto TLIST que devera ser atualizado na tela       บฑฑ
ฑฑบ          ณ ExpC2 : Ano que sera gerado                                 บฑฑ
ฑฑบ          ณ ExpC3 : Periodo que sera gerado                             บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC683Alunos( oList, cAnoLet, cPerAno )
Local   cQuery := ""
Local   nPos   := 0

if !Empty( TRB->TRB_OK ) .AND. TRB->TRB_STATUS == "1" // esta com o msselect selecionada
	
	cQuery := " SELECT JBE_NUMRA, JA2_NOME, JBE_CODCUR, JBE_ANOLET, JBE_PERIOD "
	cQuery += " FROM " + RetSqlName("JBE") + " JBE, " + RetSqlName("JA2") + " JA2, " + RetSqlName("SA1") + " SA1 "
	cQuery += "  WHERE JBE_FILIAL = '" + xFilial("JBE") + "'"
	cQuery += "  AND JBE_CODCUR = '" + TRB->JAH_CODIGO + "'"
	cQuery += "  AND JBE_ANOLET = '" + cAnoLet + "'"
	cQuery += "  AND JBE_PERIOD = '" + cPerAno + "'"
	cQuery += "  AND JBE_ATIVO  = '1' "
	cQuery += "  AND JBE.D_E_L_E_T_ = ' ' "
	cQuery += "  AND JA2_FILIAL = '" + xFilial("JA2") + "'"
	cQuery += "  AND JA2_NUMRA = JBE_NUMRA "
	cQuery += "  AND JA2.D_E_L_E_T_ = ' ' "
	cQuery += "  AND A1_FILIAL = '" + xFilial("SA1") + "'"
	cQuery += "  AND A1_COD = JA2_CLIENT  "
	cQuery += "  AND A1_LOJA = JA2_LOJA   "
	cQuery += "  AND SA1.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JA2_NOME "
	
	if Select("QRYALUNO") > 0
		QRYALUNO->( dbclosearea() )
	endif
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN",TCGENQRY(,,cQuery),"QRYALUNO", .F., .T. )
	
	While ! QRYALUNO->( Eof() )
		aAdd( aAlunos, { oVerde, QRYALUNO->JBE_NUMRA, QRYALUNO->JA2_NOME, QRYALUNO->JBE_CODCUR, QRYALUNO->JBE_ANOLET, QRYALUNO->JBE_PERIOD } )
		QRYALUNO->( dbskip() )
	End
	
else // verificar se o curso foi desmarcado e retirar do array
	
	nPos := aScan( aAlunos, { |x| x[4] == TRB->JAH_CODIGO } )
	While nPos > 0
		aDel(aAlunos, nPos)
		aSize(aAlunos,len(aAlunos)-1)
		nPos := aScan( aAlunos, { |x| x[4] == TRB->JAH_CODIGO })
	End
	
endif

if len(aAlunos) == 0
	aAdd( aAlunos, { oVermelho, "", "", "", "", "" } )
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRemove a linha com a cor vermelha, pois existem alunos a serem listados no LISTBOXณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nPos := aScan( aAlunos, { |x| x[1] == oVermelho  })
	if nPos > 0
		aDel(aAlunos, nPos)
		aSize(aAlunos,len(aAlunos)-1)
	endif
endif



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณOrdenar por nome o array do LISTBOXณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if len(aAlunos) > 0
	aAlunos  := aSort( aAlunos,,, {|x,y| x[3] < y[3]} )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFazer o refresh no objeto LISTBOX de alunos com o novo array calculadoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oList:SetArray(aAlunos)
	oList:bLine := { || {      		aAlunos[oList:nAt,01],;    // Objeto
									aAlunos[oList:nAt,02],;    // Ra do Aluno
									aAlunos[oList:nAt,03],;    // Nome do Aluno
									aAlunos[oList:nAt,04],;    // Curso Vigente
									aAlunos[oList:nAt,05],;    // Ano Periodo
									aAlunos[oList:nAt,06] }}   // Periodo Letivo
	oList:Refresh()
endif

dbselectarea("JA2")                      
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683LegendบAutor  ณWilker Valladares   บ Data ณ  11/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMostra a legenda com os valores validos do MsSelect          บฑฑ
ฑฑบ          ณdo curso vigente.           tir a atualizacao dinamica do    บฑฑ
ฑฑบ          ณlistbox atraves do evento de selecao do usuario              บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpO1 : Ojeto TLIST que devera ser atualizado na tela       บฑฑ
ฑฑบ          ณ ExpC2 : Ano que sera gerado                                 บฑฑ
ฑฑบ          ณ ExpC3 : Periodo que sera gerado                             บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC683Legend()

BrwLegenda(STR0029, STR0032,{	{ "BR_VERDE"   , STR0033 },;	 	//"Legenda"###"Cursos Vigentes"###"Curso c/calendario financeiro"
								{ "BR_VERMELHO", STR0034}} )  		//"Curso s/calendario financeiro"
Return                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683TFina บAutor  ณWilker Valladares   บ Data ณ  11/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que verifica se para o curso vigente, periodo e habi- บฑฑ
ฑฑบ          ณlitacao passada existe calendario financeiro associado. O    บฑฑ
ฑฑบ          ณuso desta funcionalidade sera utilizada no componente        บฑฑ
ฑฑบ          ณMsSelect de curso vigente. Caso o curso nao tenha calendario บฑฑ
ฑฑบ          ณfinanceiro, nao sera permitido a selecao do curso.           บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Codigo do Curso Vigente                             บฑฑ
ฑฑบ          ณ ExpC2 : Periodo Letivo do Ano                               บฑฑ
ฑฑบ          ณ ExpC3 : Habilitacao                                         บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC683TFina( cCodCur, cPerlet, cHabili )
Local cQuery := ""
Local lRet   := .T.
                   
cQuery := " SELECT COUNT(*) AS CONTA "
cQuery += " FROM " + RetSqlName("JB5")
cQuery += "  WHERE JB5_FILIAL = '" + xFilial("JB5")+"'"
cQuery += "  AND JB5_CODCUR = '" + cCodCur + "'"
cQuery += "  AND JB5_PERLET = '" + cPerlet + "'"
cQuery += "  AND JB5_HABILI = '"+ cHabili + "'"
cQuery += "  AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )     
dbusearea( .T., "TOPCONN", TcGenQry(,,cQuery), "QRYCTA", .F., .T. )
   
lRet := QRYCTA->CONTA > 0

QRYCTA->( dbclosearea() )
dbselectarea("JA2")                      
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683AllAluบAutor  ณWilker Valladares   บ Data ณ  11/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega o array de alunos afetados pela sele็ใo do usuario.  บฑฑ
ฑฑบ          ณO objetivo da rotina ้ permitir a atualizacao dinamica do    บฑฑ
ฑฑบ          ณlistbox atraves do evento de selecao do usuario.Esta rotina  บฑฑ
ฑฑบ          ณpercorre todo o TRB para verificar as selecoes	           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpO1 : Ojeto TLIST que devera ser atualizado na tela       บฑฑ
ฑฑบ          ณ ExpC2 : Ano que sera gerado                                 บฑฑ
ฑฑบ          ณ ExpC3 : Periodo que sera gerado                             บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC683AllAlu( oList, cAnoLet, cPerAno )
Local   cQuery  := ""
Local   nPos    := 0
Local   nRecTRB := TRB->( Recno() )

CursorWait()
                      
aAlunos := {}

TRB->( dbgotop() )                                                                
While ! TRB->( Eof() )

	if !Empty( TRB->TRB_OK ) .AND. TRB->TRB_STATUS == "1" // esta com o msselect selecionada
	
		cQuery := " SELECT JBE_NUMRA, JA2_NOME, JBE_CODCUR, JBE_ANOLET, JBE_PERIOD "
		cQuery += " FROM " + RetSqlName("JBE") + " JBE, " + RetSqlName("JA2") + " JA2 "
		cQuery += "  WHERE JBE_FILIAL = '" + xFilial("JBE") + "'"
		cQuery += "  AND JBE_CODCUR = '" + TRB->JAH_CODIGO + "'"
		cQuery += "  AND JBE_ANOLET = '" + cAnoLet + "'"
		cQuery += "  AND JBE_PERIOD = '" + cPerAno + "'"
		cQuery += "  AND JBE.D_E_L_E_T_ = ' ' "
		cQuery += "  AND JA2_FILIAL = '" + xFilial("JA2") + "'"
		cQuery += "  AND JA2_NUMRA = JBE_NUMRA "
		cQuery += "  AND JA2.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY JA2_NOME "
	
		if Select("QRYALUNO") > 0
			QRYALUNO->( dbclosearea() )
		endif
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN",TCGENQRY(,,cQuery),"QRYALUNO", .F., .T. )
	
		While ! QRYALUNO->( Eof() )
			aAdd( aAlunos, { oVerde, QRYALUNO->JBE_NUMRA, QRYALUNO->JA2_NOME, QRYALUNO->JBE_CODCUR, QRYALUNO->JBE_ANOLET, QRYALUNO->JBE_PERIOD } )
			QRYALUNO->( dbskip() )
		End
	
	else // verificar se o curso foi desmarcado e retirar do array
	
		nPos := aScan( aAlunos, { |x| x[4] == TRB->JAH_CODIGO } )
		While nPos > 0
			aDel(aAlunos, nPos)
			aSize(aAlunos,len(aAlunos)-1)
			nPos := aScan( aAlunos, { |x| x[4] == TRB->JAH_CODIGO })
		End
	
	endif
   
  TRB->( dbskip() )
end
                   
TRB->( dbgoto( nRecTRB ) )

if len(aAlunos) == 0
	aAdd( aAlunos, { oVermelho, "", "", "", "", "" } )
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRemove a linha com a cor vermelha, pois existem alunos a serem listados no LISTBOXณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nPos := aScan( aAlunos, { |x| x[1] == oVermelho  })
	if nPos > 0
		aDel(aAlunos, nPos)
		aSize(aAlunos,len(aAlunos)-1)
	endif
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณOrdenar por nome o array do LISTBOXณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if len(aAlunos) > 0
	aAlunos  := aSort( aAlunos,,, {|x,y| x[3] < y[3]} )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFazer o refresh no objeto LISTBOX de alunos com o novo array calculadoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oList:SetArray(aAlunos)
	oList:bLine := { || {      		aAlunos[oList:nAt,01],;    // Objeto
									aAlunos[oList:nAt,02],;    // Ra do Aluno
									aAlunos[oList:nAt,03],;    // Nome do Aluno
									aAlunos[oList:nAt,04],;    // Curso Vigente
									aAlunos[oList:nAt,05],;    // Ano Periodo
									aAlunos[oList:nAt,06] }}   // Periodo Letivo
	oList:Refresh()
endif

CursorArrow()

dbselectarea("JA2")                      
Return
                           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC683ValJB5บAutor  ณWilker Valladares   บ Data ณ  13/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta uma dialog para apresentacao das parcelas do curso     บฑฑ
ฑฑบ          ณvigente passada como parametro                               บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ nenhum                                                      บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa683()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC683ValJB5()
Local cCodCur 		:= TRB->JAH_CODIGO
Local cPerlet 		:= TRB->JAR_PERLET
Local cTexto        := "Curso Vigente " + TRB->JAH_CODIGO + " / " + TRB->JAR_PERLET
Local cQuery  		:= ""
Private aValores 	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca os valores das parcelas para o item selecionadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT JB5_PARCEL, JB5_VALOR FROM " + RetSqlName("JB5")
cQuery += " WHERE JB5_FILIAL = '" + xFilial("JB5") + "'"
cQuery += " AND JB5_CODCUR = '" + cCodCur + "'"
cQuery += " AND JB5_PERLET = '" + cPerlet + "'"
cQuery += " AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), "QRYJB5", .F., .T. )
TCSetField( "QRYJB5", "JB5_VALOR", "N", 12, 2 )

While ! QRYJB5->( Eof() )
	AADD( aValores, { QRYJB5->JB5_PARCEL , Transform(QRYJB5->JB5_VALOR,"@E 999,999,999.99") } )
	QRYJB5->( dbskip() )
End

QRYJB5->( dbclosearea() )         
dbselectarea("JA2")                     

if len(aValores) > 0
	oDlgValores := MSDIALOG():Create()
	oDlgValores:cName := "oDlgValores"
	oDlgValores:cCaption := STR0048 // "Valores do Boleto"
	oDlgValores:nLeft := 0
	oDlgValores:nTop := 0
	oDlgValores:nWidth := 266
	oDlgValores:nHeight := 260
	oDlgValores:lShowHint := .F.
	oDlgValores:lCentered := .T.
	
	oSayLabel := TSAY():Create(oDlgValores)
	oSayLabel:cName := "oSayLabel"
	oSayLabel:cCaption := cTexto
	oSayLabel:nLeft := 10
	oSayLabel:nTop := 5
	oSayLabel:nWidth := 200
	oSayLabel:nHeight := 17
	oSayLabel:lShowHint := .F.
	oSayLabel:lReadOnly := .F.
	oSayLabel:Align := 0
	oSayLabel:bSetGet := {|u| If(PCount()>0,cTexto:=u,cTexto) }
	oSayLabel:lVisibleControl := .T.
	oSayLabel:lWordWrap := .F.
	oSayLabel:lTransparent := .F.
	
	oList := TWBrowse():New( 15/*<nRow>*/, 6/*<nCol>*/, 120/*<nWidth>*/, 90/*<nHeigth>*/, /*[\{|| \{<Flds> \} \}]*/, { "Parcela", "Valor"}  /*[\{<aHeaders>\}]*/, /*[\{<aColSizes>\}]*/, oDlgValores/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ )
	oList:SetArray(aValores)
	oList:bLine := { || {       	aValores[oList:nAt,01],;    // Parcela
									aValores[oList:nAt,02]}}    // Valor
	
	ACTIVATE MSDIALOG oDlgValores
else
	MsgAlert(STR0049)
endif

dbselectarea("JA2")
Return
