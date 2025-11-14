#INCLUDE "BPMDADO.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShDado    บAutor  ณMarcello            บFecha ณ 05/04/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                  บฑฑ
ฑฑบ          ณArtefato/Dado                                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                              บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShDado From BPMShape
	Method New(oDocument,cImagem,cShape)
	Method VerExec(oPainter, nWidth, nHeight)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShDado
:New(oDocument,cImagem,cShape)

	::cTipo     := "05"
	::cSubTipo  := "01000"
	::cTitTipo  := "DADO"
	::lSequFlux := .F.
Return

Method VerExec(oPainter, nWidth, nHeight) Class BPMShDado
Return()

//--Icone Atividade/Tarefa --
Class BPMIcDado From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcDado
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcDado
	Local oShape
	
	oShape := BPMShDado():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShDadoFLX    บAutor  ณMarcello            บFecha ณ 05/04/2007  บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                     บฑฑ
ฑฑบ          ณArtefato/Dado                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShDadoFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
	Method Executar(oAtiv)
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShDadoFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	
	::cTipo     := "05"
	::cSubTipo  := "01000"
	::cTitTipo  := "DADO"
	::lSequFlux := .F.
Return

Method Executar(oAtiv) Class BPMShDadoFlx
	Local oOle
	Local oBtnAnx
	Local oDlg
	Local oBrwAnx
	Local oBarBtn
	Local oBtnVis
	Local oBtnSai
	Local aCopACols  := Nil
	Local aCopAHead  := Nil
	Local aHeadAnx   := {}
	Local aCoslAnx   := {}
	Local aRecAC9    := {}
	Local aSX3       := {}
	Local aExclui    := {}
	Local cCpo       := ""
	Local cCodEnt    := ""
	Local cTitulo    := ""
	Local lOk        := .F.
	Local xCopINCLUI := Nil
         
	//para uso das funcoes do banco de conhecimento
	If Type("INCLUI") <> "U"
		xCopINCLUI := INCLUI
	Endif
	INCLUI:=.F.
	If Type("aCols") == "A"
		aCopACols := Aclone(aCols)
	Endif
	If Type("aHeader") == "A"
		aCopAHead := Aclone(aCols)
	Endif
	aCols   := {}
	aHeader := {}
	//
	DbSelectArea("SX3")
	aSX3 := GetArea()
	DbSetOrder(1)
	DbSeek("AC9")
	While X3_ARQUIVO == "AC9"
		cCpo := AllTrim(SX3->X3_CAMPO)
		If (cCpo $ "AC9_CODOBJ,AC9_OBJETO,AC9_DESCRI")
			If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
				AADD(aHeader,{ AllTrim(x3titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_F3,;
					SX3->X3_CONTEXT,;
					,;
					"CriaVar('" + AllTrim(SX3->X3_CAMPO) + "',.F.)"})
			EndIf
		Endif
		dbSkip()
	Enddo
	RestArea(aSX3)
	aColsAnx := {}
	aRecAC9  := {}
	aTravas  := {}
	aExclui  := {}
	lOk      := .F.
	cTitulo  := STR0001 + ::cProc + " / " + ::cVersao + "  -  " + AllTrim(::RetValProp("TITULO")) + " (ID " + AllTrim(Str(::nID)) + ")" //"Documentos para "
	cCodEnt := xFilial("IP5") + ::cProc + ::cVersao + StrZero(::nID,TamSX3("IP5_ATIVID")[1]) // + oAtiv:GetProcess():GetProcID)
	MsDocArray("IP5",cCodEnt,@aColsAnx,@aTravas,@aRecAC9,2)
	oDlg:=TDialog():New(00,00,400,400,cTitulo,,,,,,RGB(166,202,240),,Self,.T.,,,,400,350)
		oDlg:bResized := {|| .F.}
		oBrwAnx := MsNewGetDados():New(0,0,100,100,,"AllwaysTrue()","AllwaysTrue()","",,,,,,,oDlg,aHeader,aColsAnx)
		oBrwAnx:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oBrwAnx:oBrowse:nClrPane := RGB(221,221,221)
		oBrwAnx:ForceRefresh()
		//
		oOle := TOleContainer():New(0,0,500,500,oDlg,,"")
		oOle:Hide()
		//
		oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(206,206,206),5,15,.F.,.F.)
		oBarBtn:Align := CONTROL_ALIGN_BOTTOM
		oBarBtn:nHeight := 20
		oBtnVis := TButton():New(01,01,"Ver",oBarBtn,{||lOk := .T.,aCols:=aClone(oBrwAnx:aCols),n:=oBrwAnx:nAt,MsDocOpen( @oOle, @aExclui ),oOle:Hide()},30,10,,,,.T.,,,,,,)
//		oBtnVis := TButton():New(01,01,"Visualizar",oBarBtn,{||lOk := .T.,aCols:=aClone(oBrwAnx:aCols),n:=oBrwAnx:nAt,MsFlPreview(oOle,@aExclui),oOle:Hide()},30,10,,,,.T.,,,,,,)
		oBtnVis:Align := CONTROL_ALIGN_LEFT
		oBtnVis:cToolTip := STR0002 //"Exibe o documento selecionado."
		oBtnSai:= TButton():New(01,01,STR0003 ,oBarBtn,{||lOk := .F.,oDlg:End()},30,10,,,,.T.,,,,,,) //"Sair"
		oBtnSai:Align := CONTROL_ALIGN_LEFT
		oBtnSai:cToolTip := STR0004 //"Encerra a consulta dos documentos."
	oDlg:Activate(,,,.T.)
	If !Empty(aExclui)
		MsDocExclui(aExclui,.F.)
	EndIf 			
	If Type("aCopACols") == "A"
		aCols := Aclone(aCopACols)
	Endif
	If Type("aCopAHead") == "A"
		aHeader := Aclone(aCopAHead)
	Endif
	If xCopINCLUI <> Nil
		INCLUI := xCopINCLUI
	Endif
Return(Nil)