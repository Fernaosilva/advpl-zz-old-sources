#include "protheus.ch"
#include "bpmshapeinc.ch"
#include "bpmshape.ch"

#DEFINE DVERTICAL	 0
#DEFINE DHORIZONTAL	 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMSHAPE  ºAutor  ³Marcello            ºFecha ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Definicao da classe SHAPE (tdgShape), seus atributos e      º±±
±±º          ³metodos.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Desenhador                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMShape From TDGiShape
	Data oDoc
	Data nID
	Data nMyColor
	Data nRegIP5
	Data nCnxPad
	Data cImagem
	Data cShape
	Data cTipo
	Data cSubTipo
	Data cTitTipo
	Data cForm
	Data cProc
	Data cVersao
	Data aProps
	Data aCnxSai
	Data aValCnx
	Data aRecAnx
	Data aColsAnx
	Data aHeadAnx
	Data aPtoCnx
	Data lSequFlux
	
	Method New(oControl,cImagem,cShape) CONSTRUCTOR
	Method DrawShape(oPainter, nWidth, nHeight)
	Method ConnectPoints(nWidth, nHeight)
	Method PointsDirection()

	Method OnClick(nX, nY)
	Method OnDblClick(nX, nY)
	Method OnRightClick(nX, nY)
	Method OnProperties()
    /**/
	Method LimpaProp()
	Method AdicProp(cTexto,nLin,oDlg,oFont)
	Method ConvCar(nProp)
	Method ConvVlr(xVlr,nProp)
	Method CarrProps()
	Method CarrPropAdic()
	Method AltValProp(xProp,xVlr,lConv)
	Method AltVAntProp(xProp,xVlr,lConv)
	Method AltRIP8Prop(xProp,nReg)
	Method RetOrdProp(xProp)
	Method RetCarProp(xProp)
	Method RetValProp(xProp)
	Method RetVAntProp(xProp)
	Method RetItemProp(xProp)
	Method RetPropItem(cItem)
	Method RetRIP8Prop(xProp)
	Method RetObjProp(xProp)
	Method DefConex(oFolder,lLeitura)
	Method VerConex()
	Method DefAnexos(oPnlBtn,oFolder,oBrwAnx,lLeitura)
	Method DefBtn(oBarBtn,lLeitura)
	Method DefPnl(oFolder,lLeitura)
	Method DefValSh()
	Method GrvShape()
	Method ExcShape()
	Method VerShape()
	Method InitProp()
	Method AoAlterarProp()
	Method ComplTelaProp(oGet,nLin)
	Method VerExec(oPainter, nWidth, nHeight)
	Method DesAdic(oPainter, nWidth, nHeight)
	/**/
	Method GrvPropsSh()
	Method RetPropsSh()
	Method ExcPropsSh()
EndClass

Method New(oControl,cImagem,cShape) Class BPMShape
:New(oControl)

	Local oBmp

	::oDoc         := oControl
	::nID          := ::nIDObj //oControl:GerIDSh()
	::cProc        := oControl:cProc
	::cVersao      := oControl:cVersao
	::nMyColor     := CLR_WHITE
	::nBorderColor := CLR_BLACK
	::nBorderSize  := 1
	::nBorderStyle := 0
	::nBackColor   := CLR_WHITE
	::nBackStyle   := 1
	::nRegIP5      := 0
	::cTipo        := ""
	::cSubTipo     := ""
	::cTitTipo     := ""
	::cText        := ""
	::cForm        := CriaVar("IPB_CODIGO")
	::cShape       := ""
	::cImagem      := Alltrim(cImagem)
	::aProps       := {}
	::aCnxSai      := {}
	::aValCnx      := {"F","T"}
	::nCnxPad      := 2
	::aRecAnx      := {}
	::aColsAnx     := {}
	::aHeadAnx     := {}
	::aPtoCnx      := {}
	::lSequFlux    := .T.
	oBmp := TBitmap():New(00,00,100,100,,,.T.,oControl,,,,.F.,,,,,.T.,,)
	oBmp:Hide()
	oBmp:SetBmp(cImagem)
	If Empty(oBmp:cResName)
		cImagem := "ger_canc_vermelho.png"
		oBmp:SetBmp(::cImagem)
	Endif
	oBmp:lAutoSize    := .T.
	oBmp:lTransparent := .T.
	::nWidth  := oBmp:nClientWidth
	::nHeight := oBmp:nClientHeight
	oBmp := Nil
	/**/
	If !Empty(cShape)
		::cShape := cShape
		::RetPropsSh()
	Endif
Return(Self)

Method DrawShape(oPainter, nWidth, nHeight) Class BPMShape
	// Inicio
	oPainter:nBorderColor := RGB(0,0,0)
	oPainter:nBorderSize  := 1
	oPainter:nBorderStyle := 1
	oPainter:nBackStyle   := 1
	oPainter:nBackColor   := RGB(221,221,221)
	// Imagem
	oPainter:DrawImage(0,0,nWidth,nHeight,::cImagem)
	//
	If ::oDoc <> Nil
		If (::oDoc:oParent:cClasse == "BPMVIEWER")
			If ::oDoc:oParent:lVerExec
				::VerExec(oPainter, nWidth, nHeight)
			Endif
		Endif
	Endif
	::DesAdic(oPainter,nWidth,nHeight)
Return

Method VerExec(oPainter, nWidth, nHeight) Class BPMShape
	Local oBmp
	Local oAtiv
	Local oProc
	Local cAtiv := ""
	Local cImag := ""
	Local nLar  := 0
	Local nAlt  := 0
	
	cAtiv := StrZero(::nID,TamSX3("IP5_ATIVID")[1])
	oAtiv := ::oDoc:oParent:oAtividades:getActivity(cAtiv)
	oProc := oAtiv:GetProcess()
	Do Case
		Case oProc:isCanceled() .And. oAtiv:isStarted() .And. !oAtiv:flEnded
			cImag := "br_vermelho.png"
		Case oProc:isLocked() .And. oAtiv:isStarted() .And. !oAtiv:flEnded
			cImag := "br_cinza.png"
		Case oAtiv:flEnded
			cImag := "br_verde.png"
		Case oAtiv:isStarted()
			cImag := "br_amarelo.png"
		OtherWise
			cImag := ""
	EndCase
	/**/
	oBmp := TBitmap():New(00,00,100,100,,,.T.,,,,,.F.,,,,,.T.,,)
	oBmp:Hide()
	oBmp:SetBmp(cImag)
	If Empty(oBmp:cResName) .and. oAtiv:isStarted()
		cImag := "ger_canc_vermelho.png"
		oBmp:SetBmp(cImag)
	Endif
	oBmp:lAutoSize := .T.
	oBmp:lTransparent := .T.
	nLar := oBmp:nClientWidth
	nAlt := oBmp:nClientHeight
	oBmp := Nil
	oPainter:DrawImage(nWidth-nLar,0,nLar,nAlt,cImag)
Return

Method ConnectPoints(nWidth, nHeight) Class BPMShape
	Local aPoints := {}

	aAdd(aPoints, {nWidth/2, 0})
	aAdd(aPoints, {0, nHeight/2})
	aAdd(aPoints, {nWidth/2, nHeight-2})
	aAdd(aPoints, {nWidth-2, (nHeight/2)})
	::aPtoCnx := aClone(aPoints)
Return aPoints

Method PointsDirection() Class BPMShape
	Local aPoints := {}

	aAdd(aPoints, DVERTICAL)
	aAdd(aPoints, DHORIZONTAL)
	aAdd(aPoints, DVERTICAL)
	aAdd(aPoints, DHORIZONTAL)
Return aPoints

Method OnClick(nX, nY) Class BPMShape
//	msgstop("VISUALIZADOR: OnClick ok. X:"+str(nX)+" Y:"+str(nY))
Return

Method OnDblClick(nX, nY) Class BPMShape
//	msgstop("VISUALIZADOR: OnDblClick ok. X:"+str(nX)+" Y:"+str(nY))
Return

Method OnRightClick(nX, nY) Class BPMShape
//	msgstop("VISUALIZADOR: OnRightClick ok. X:"+str(nX)+" Y:"+str(nY))
//	msgstop("VISUALIZADOR: " + ::oDoc:oParent:cClasse)
	::OnProperties(.T.)
Return

// Eventos
Method OnProperties(lLeitura) Class BPMShape
	Local oDlg
	Local oBrwAnx
	Local oPnlVar
	Local oScrPad
	Local oBarBtn
	Local oBtnOk
	Local oBtnCan
	Local oFtArial8 
	Local oFtArial8b
	Local oFolder
	Local aValores := {}
	Local aAnexos  := {}
	Local aIP6     := {}
	Local lOk      := .F.
	Local nLin     := 0
	Local nG       := 0
	Local cTitulo  := ""
	
	
	Default lLeitura := .F.
	
	INCLUI:=.F.		//para uso das funcoes do banco de conhecimento
	aIP6 := IP6->(GetArea())
	IP6->(DbSetORder(1))
	If IP6->(DbSeek(xFilial("IP6") + ::cShape))
		cTitulo := AllTrim(IP6->IP6_NOME)
	Else
		cTitulo := STR0001 //"Shape não encontrado"
	Endif
	RestArea(aIP6)
	/**/
	If Empty(::aProps)
		::RetPropsSh()
	Endif
	/**/
	oFtArial8 := TFont():New("Arial",,,,.F.,,,8,.F.,,,,,,,)
	oFtArial8b:= TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
	oDlg:=TDialog():New(00,00,400,400,cTitulo,,,,,,RGB(166,202,240),,Self,.T.,,,,400,350)
		oDlg:bResized := {|| .F.}
		oFolder := BPMMultPnl():New(oDlg)
		oFolder:AdicPnl("PROPR",STR0002) //"Propriedades"
		oScrPad := TScrollBox():New(oFolder:RetPnl("PROPR"),00,00,170,200,.T.,.F.,.F.)
		oScrPad:nClrPane := RGB(206,206,206)
		oScrPad:Align := CONTROL_ALIGN_ALLCLIENT
		oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(206,206,206),5,15,.F.,.F.)
		oBarBtn:Align := CONTROL_ALIGN_BOTTOM
		oBarBtn:nHeight := 20
		oPnlVar := TPanel():New(00,00,,oScrPad,,,,,RGB(221,221,221),210,20,.F.,.F.)
		nLin := 0
		For nG := 1 To Len(::aProps)
			If !lLeitura
				Aadd(aValores,::aProps[nG,APROP_VAL])
			Endif
			If Upper(AllTrim(::aProps[nG,APROP_PROP])) == "ID"
				::aProps[nG,APROP_VAL] := ::nID
			Endif
			nLin := ::AdicProp(nG,nLin,oPnlVar,oFtArial8,oFtArial8B,lLeitura)
		Next
		oPnlVar:nHeight := Max(oPnlVar:nHeight,(oScrPad:nHeight+20))
		//Conexoes
		::DefConex(oFolder,lLeitura)
		//Documentos anexos
		::DefAnexos(oBarBtn,oFolder,@oBrwAnx,lLeitura)
		aAnexos := aClone(::aColsAnx)
		//
		::DefPnl(oFolder,lLeitura)
		//
		::DefBtn(oBarBtn,lLeitura)
		//
		If lLeitura
			oBtnCan:= TButton():New(01,01,STR0003 ,oBarBtn,{||lOk := .F.,oDlg:End()},30,10,,,,.T.,,,,,,) //"Fechar"
			oBtnCan:Align := CONTROL_ALIGN_LEFT
			oBtnCan:cToolTip := STR0004 //"Fecha a janela de propriedades."
		Else
			oBtnOK := TButton():New(01,01,STR0005,oBarBtn,{||lOk := .T.,oDlg:End()},30,10,,,,.T.,,,,,,) //"Atualizar"
			oBtnOk:Align := CONTROL_ALIGN_LEFT
			oBtnOk:cToolTip := STR0006 //"Altera as propriedades do shape para serem atualizadas na gravação do fluxo."
			oBtnCan:= TButton():New(01,01,STR0007 ,oBarBtn,{||lOk := .F.,oDlg:End()},30,10,,,,.T.,,,,,,) //"Cancelar"
			oBtnCan:Align := CONTROL_ALIGN_LEFT
			oBtnCan:cToolTip := STR0008 //"Restaura os valores anteriores das propriedades do shape."
		Endif
		oFolder:AtivaPnl("PROPR")
	oDlg:Activate(,,,.T.)
	oFtArial8 := Nil
	oFtArial8b:= Nil
	If !lLeitura
		If !lOk
			For nG := 1 To Len(::aProps)
				::aProps[nG,APROP_VAL] := aValores[nG]
			Next
			::aColsAnx := Aclone(aAnexos)
		Else
			If oBrwAnx <> Nil
				::aColsAnx := {}
				For nG := 1 To Len(oBrwAnx:aCols)
					If !Empty(oBrwAnx:aCols[nG,1])
						Aadd(::aColsAnx,Aclone(oBrwAnx:aCols[nG]))
					Endif
				Next
			Endif
		Endif
		::DefValSh()
	Endif
Return

Method AdicProp(nG,nLin,oPnlVar,oFont,oFontVar,lLeitura) Class BPMShape
	Local oCbx
	Local oObj
	Local cTexto := ""
	Local cOpcoes:= ""
	Local cPict  := ""
	Local cF3    := ""
	Local nPos   := 0
	Local nTam   := 0
	Local nTamWnd:= 0
	Local aTamFts:= {}
	Local aOpcoes:= {}

	aTamFts := GetFontPixWidths("Arial",8,.T.,.F.,.F.)
	nTamWnd := 190
	Do Case
		Case ::aProps[nG,APROP_TIPO] == "1"		//caracter
			::aProps[nG,APROP_VAL] := PadR(::aProps[nG,APROP_VAL],::aProps[nG,APROP_TAM])
			nTam := aTamFts[Asc("A")]
			nTam := (nTam * ::aProps[nG,APROP_TAM])
			If !Empty(::aProps[nG,APROP_PICT])
				cPict := AllTrim(::aProps[nG,APROP_PICT])
			Endif
//			nTam := 190
		Case ::aProps[nG,APROP_TIPO] == "2"		//numerico
			If Empty(::aProps[nG,APROP_VAL])
				::aProps[nG,APROP_VAL] = 0
			Endif 
			If Empty(::aProps[nG,APROP_PICT])
				cPict := Replicate("9",::aProps[nG,APROP_TAM] - ::aProps[nG,APROP_DEC] - 1)		// (-1) referente ao separador de decimais
				If ::aProps[nG,APROP_DEC] > 0
					cPict += "." + Replicate("9",::aProps[nG,APROP_DEC])
				Endif
			Else
				cPict := AllTrim(::aProps[nG,APROP_PICT])
			Endif
			nTam := aTamFts[Asc("9")]
			nTam := (nTam * Len(cPict))
		Case ::aProps[nG,APROP_TIPO] == "3"		//Logico
			If Empty(::aProps[nG,APROP_VAL])
				::aProps[nG,APROP_VAL] = .F.
			Endif
			nTam := aTamFts[Asc("*")]
			nTam := (nTam * Len(cPict))
		Case ::aProps[nG,APROP_TIPO] == "4"		//Data
			If Empty(::aProps[nG,APROP_VAL])
				::aProps[nG,APROP_VAL] = Ctod("//")
			Endif
			nTam := aTamFts[Asc("0")]
			nTam := (nTam * 10)		// dd/mm/aaaa
	EndCase
	nTam := Min(nTamWnd-4,nTam)
	cTexto := AllTrim(::aProps[nG,APROP_TIT])
	If ::aProps[nG,APROP_TIPO] <> "3"
		TSay():New(nLin,02,{|| cTexto},oPnlVar,,oFont,,,,.T.,RGB(0,0,0),RGB(166,202,240),200,10,,,,,,)
	Endif
	Do Case
		Case ::aProps[nG,APROP_OBJ] == "1"		//get
			If ::aProps[nG,APROP_TIPO] == "3"
				//para campo tipo "logico" cria uma checkbox
				oObj := TCheckBox():New(nLin+2,02,cTexto,{|u| If(Pcount()>0,::aProps[nG,APROP_VAL]:=u,::aProps[nG,APROP_VAL])},oPnlVar,195,10,,,oFontVar,,,oPnlVar:nClrPane,,.T.,,,{|| !lLeitura})
				::ComplTelaProp(oObj,nLin+2,lLeitura)
				nLin += 15
			Else
				If ::aProps[nG,APROP_TAM] > 50
					oObj := TMultiGet():New(nLin+8,02,{|u| If(PCount()>0,::aProps[nG,APROP_VAL]:=u,::aProps[nG,APROP_VAL])},oPnlVar,nTam,50,oFontVar,.F.,,,,.T.,,,{|| !lLeitura},,,.F.,,,,,)
					oObj:nClrPane := RGB(166,202,240)
					oObj:nClrText := RGB(0,0,0)
					oObj:nStyle   := 0
					oObj:EnableHScroll(.F.)
					oObj:EnableVScroll(.T.)
					oPnlVar:nHeight += 120
					::ComplTelaProp(oObj,nLin+8,lLeitura)
					nLin +=60
				Else
					cF3 := ::aProps[nG,APROP_F3]
					cF3 := If(!Empty(cF3),cF3,Nil)
					oObj := TGet():New(nLin+8,2,{|u| If(PCount()>0,::aProps[nG,APROP_VAL]:=u,::aProps[nG,APROP_VAL])},oPnlVar,nTam,5,cPict,,,,oFontVar,,,.T.,,,{|| !lLeitura},,,,,,cF3,"::aProps[nG,APROP_VAL]",,,)
					oObj:bValid    := {|o| ::AoAlterarProp(o)}
					oObj:cVariable := AllTrim(::aProps[nG,APROP_PROP])
					::ComplTelaProp(oObj,nLin+8,lLeitura)
					nLin += 20
				Endif
			Endif
		Case ::aProps[nG,APROP_OBJ] == "2"		//say
			oObj := TGet():New(nLin+8,2,{|u| If(PCount()>0,::aProps[nG,APROP_VAL]:=u,::aProps[nG,APROP_VAL])},oPnlVar,nTam,5,cPict,,,,oFontVar,,,.T.,,,{|| .F.},,,,,,,"::aProps[nG,APROP_VAL]",,,)
			oObj:cVariable := AllTrim(::aProps[nG,APROP_PROP])
			::ComplTelaProp(oObj,nLin+8,lLeitura)
			nLin += 20
		Case ::aProps[nG,APROP_OBJ] == "3"		//combobox
			//montando array com as opcoes--------------
			aOpcoes := {"  "}
			cOpcoes := AllTrim(::aProps[nG,APROP_CBOX])
			nPos := At(";",cOpcoes)
			While !Empty(cOpcoes)
				If nPos == 0
					Aadd(aOpcoes,cOpcoes)
					cOpcoes := ""
				Else
					Aadd(aOpcoes,Substr(cOpcoes,1,nPos-1))
					cOpcoes := Substr(cOpcoes,nPos+1)
					nPos := At(";",cOpcoes)
				Endif
			Enddo
			//------------------------------------------
			oCbx := TComboBox():New(nLin+8,02,{|u| If(PCount()>0,::aProps[nG,APROP_VAL]:=u,::aProps[nG,APROP_VAL])},aOpcoes,nTamWnd - 10,5,oPnlVar,,,,,,.T.,oFontVar,,,,!lLeitura,,,,::aProps[nG,APROP_VAL])
			::ComplTelaProp(oCbx,nLin+8,lLeitura)
			nLin += 20
	EndCase
  	oPnlVar:nHeight += 40
Return nLin

Method LimpaProp() Class BPMShape
	::aProps   := {}
	::aCnxsai  := {}
	::aRecAnx  := {}
	::aColsAnx := {}
	::aHeadAnx := {}
	::aPtoCnx  := {}
	::oDoc     := Nil
Return

Method AltValProp(xProp,xVal,lConv) Class BPMShape
	Local nPos := 0
	Local lRet := .F.

	Default xVal  := ""
	Default lConv := .T.

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		lRet := .T.
		::aProps[nPos,APROP_VAL] := If(lConv,::ConvVlr(xVal,nPos),xVal)
	Endif
Return(lRet)

Method AltVAntProp(xProp,xVal,lConv) Class BPMShape
	Local nPos := 0
	Local lRet := .F.

	Default xVal  := ""
	Default lConv := .T.

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		lRet := .T.
		::aProps[nPos,APROP_VLANT]   := If(lConv,::ConvVlr(xVal,nPos),xVal)
	Endif
Return(lRet)

Method AltRIP8Prop(xProp,nReg) Class BPMShape
	Local nPos := 0
	Local lRet := .F.

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		lRet := .T.
		::aProps[nPos,APROP_NREG]   := nReg
	Endif
Return(lRet)

Method RetCarProp(xProp) Class BPMShape
	Local cRet := ""
	Local nPos := 0

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		cRet := ::ConvCar(nPos)
	Endif
Return(cRet)

Method RetValProp(xProp) Class BPMShape
	Local xRet := Nil
	Local nPos := 0

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		xRet := ::aProps[nPos,APROP_VAL]
	Endif
Return(xRet)

Method RetVAntProp(xProp) Class BPMShape
	Local xRet := Nil
	Local nPos := 0

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		xRet := ::aProps[nPos,APROP_VLANT]
	Endif
Return(xRet)

Method RetItemProp(xProp) Class BPMShape
	Local cRet := Nil
	Local nPos := 0

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		cRet := ::aProps[nPos,APROP_ITEM]
	Endif
Return(cRet)

Method RetPropItem(xItem) Class BPMShape
	Local cRet := Nil
	Local nPos := 0

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xItem) == "N"
		nPos := xItem
	Else
		If ValType(xItem) == "C"
			xItem := Upper(AllTrim(xItem))
			If !Empty(xItem)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_ITEM])) == xItem})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		cRet := ::aProps[nPos,APROP_PROP]
	Endif
Return(cRet)

Method RetRIP8Prop(xProp) Class BPMShape
	Local nRet := Nil
	Local nPos := 0

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		nRet := ::aProps[nPos,APROP_NREG]
	Endif
Return(nRet)

Method RetObjProp(xProp) Class BPMShape
	Local cRet := ""
	Local cObj := ""
	Local nPos := 0

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	If Valtype(xProp) == "N"
		nPos := xProp
	Else
		If ValType(xProp) == "C"
			xProp := Upper(AllTrim(xProp))
			If !Empty(xProp)
				nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == xProp})
			Endif
		Endif
	Endif
	If nPos > 0 .And. nPos <= Len(::aProps)
		cObj := ::aProps[nPos,APROP_OBJ]
		Do Case
			Case cObj == "1"
				cRet := "GET"
			Case cObj == "2"
				cRet := "SAY"
			Case cObj == "3"
				cRet := "CBO"
		EndCase
	Endif
Return(cRet)

Method RetOrdProp(cProp) Class BPMShape
	Local nPos := 0

	If Empty(::aProps)
		::RetPropsSh()
	Endif
	cProp := Upper(AllTrim(cProp))
	If !Empty(cProp)
		nPos  := Ascan(::aProps,{|aprop| Upper(AllTrim(aprop[APROP_PROP])) == cProp})
	Endif
Return(nPos)
				
Method ConvCar(nProp) Class BPMShape
	Local cRet      := ""
	Local nLenProps := 0
	
	If ValType(nProp) == "N"
		If Empty(::aProps)
			::RetPropsSh()
		Endif
		nLenProps := Len(::aProps)
		If (nProp <= nLenProps .And. nProp <= nLenProps)
			Do Case
				Case ::aProps[nProp,APROP_TIPO] == "2"		//Numerico
					cRet := AllTrim(Str(::aProps[nProp,APROP_VAL]))
				Case ::aProps[nProp,APROP_TIPO] == "3"		//Logico
					cRet := If(::aProps[nProp,APROP_VAL],"1","0")
				Case ::aProps[nProp,APROP_TIPO] == "4"		//Data
					cRet := Dtoc(::aProps[nProp,APROP_VAL])
			OtherWise
				cRet := ::aProps[nProp,APROP_VAL]
			EndCase
		Endif
	Endif
Return cRet

Method ConvVlr(xVlr,nProp) Class BPMShape
	Local xRet
	Local nLenProps := 0
	
	If ValType(nProp) == "N" .And. ValType(xVlr) == "C"
		If Empty(::aProps)
			::RetPropsSh()
		Endif
		nLenProps := Len(::aProps)
		If (nProp <= nLenProps .And. nProp <= nLenProps)
			Do Case
				Case ::aProps[nProp,APROP_TIPO] == "2"		//Numerico
					xRet := Val(AllTrim(xVlr))
				Case ::aProps[nProp,APROP_TIPO] == "3"		//Logico
					xRet := (AllTrim(xVlr) == "1")
				Case ::aProps[nProp,APROP_TIPO] == "4"		//Data
					xRet := Ctod(AllTrim(xVlr))
			OtherWise
				xRet := xVlr
			EndCase
		Endif
	Endif
Return xRet

Method CarrProps() Class BPMShape
	Local nLenAProp := 0
	Local cQuery    := ""
	Local cAliasIP  := ""
	Local aArea     := {}

	If !Empty(::cShape)
		aArea := GetArea()
		cAliasIP := GetNextAlias()
		cQuery := "select IP7_PROPR,IP7_ITEM,IP7_TITULO,IP7_TIPO,IP7_TAM,IP7_DEC,IP7_PICT,IP7_OBJETO,IP7_CBOX,IP7_F3"
		cQuery += " from " + RetSqlName("IP7") + " where"
		cQuery += " IP7_FILIAL = '" + xFilial("IP7") + "'"
		cQuery += " and IP7_SHAPE = '" + ::cShape + "'"
		cquery += " and IP7_PROPR <> 'VISAO      '"
		cquery += " and IP7_PROPR <> 'DESCRVISAO '"
		cQuery += " and D_E_L_E_T_ = ''"
		If IP7->(FieldPos("IP7_ORDEM")) > 0
			cQuery += " order by IP7_ORDEM"
		Else
			cQuery += " order by IP7_ITEM"
		Endif
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP,.F.,.T.)
		::aProps := {}
		While (cAliasIP)->(!Eof())
			Aadd(::aProps,Array(APROP_NTAM))
			nLenAProp := Len(::aProps)
			::aProps[nLenAProp,APROP_ITEM] := (cAliasIP)->IP7_ITEM
			::aProps[nLenAProp,APROP_PROP] := AllTrim((cAliasIP)->IP7_PROPR)
			::aProps[nLenAProp,APROP_TIT]  := (cAliasIP)->IP7_TITULO
			::aProps[nLenAProp,APROP_TIPO] := (cAliasIP)->IP7_TIPO
			::aProps[nLenAProp,APROP_TAM]  := (cAliasIP)->IP7_TAM
			::aProps[nLenAProp,APROP_DEC]  := (cAliasIP)->IP7_DEC
			::aProps[nLenAProp,APROP_PICT] := AllTrim((cAliasIP)->IP7_PICT)
			::aProps[nLenAProp,APROP_VAL]  := ::ConvVlr("",nLenAProp)
			::aProps[nLenAProp,APROP_OBJ]  := (cAliasIP)->IP7_OBJETO
			::aProps[nLenAProp,APROP_CBOX] := (cAliasIP)->IP7_CBOX
			::aProps[nLenAProp,APROP_F3]   := (cAliasIP)->IP7_F3
			::aProps[nLenAProp,APROP_NREG] := 0
			(cAliasIP)->(DbSkip())
		Enddo
		DbSelectArea(cAliasIP)
		DbCloseArea()
		::CarrPropAdic()
		RestArea(aArea)
	Endif
Return

Method DefConex(oFolder,lLeitura) Class BPMShape
Return(Nil)

Method VerConex() Class BPMShape
	Local aConecs := {}
	Local aCnxSai := {}
	Local nG      := 0
	Local nH      := 0
	Local nPos    := 0
	
	aCnxSai := AClone(::aCnxSai)
	::aCnxSai := {}
	For nH := 1 To Len(::aPtoCnx)
		aConecs := ::GetDestShapes(nH)
		For nG := 1 To Len(aConecs)
			If aConecs[nG] <> Nil
				If aConecs[nG]:lSequFlux
					nPos := Ascan(aCnxSai,{|cnx| cnx[1] == aConecs[nG]:nID})
					If nPos == 0
						Aadd(::aCnxSai,{aConecs[nG]:nID,::nCnxPad})
					Else
						Aadd(::aCnxSai,{aConecs[nG]:nID,aCnxSai[nPos,2]})
					Endif
				Endif
			Endif
		Next
	Next
Return(.T.)

Method DefValSh() Class BPMShape
	::cText := AllTrim(::RetValProp("TITULO"))
	::Update()
Return(Nil)

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShape
	Local oBtnAnx
	Local aSX3     := {}
	Local cCpo     := ""
	Local nG       := 0
	Local nH       := 0
	Local nUsado   := 0
	
	Default lLeitura := .F.
	
	If Empty(::aHeadAnx)
		DbSelectArea("SX3")
		aSX3 := GetArea()
		DbSetOrder(1)
		DbSeek("AC9")
		While X3_ARQUIVO == "AC9"
			cCpo := AllTrim(SX3->X3_CAMPO)
			If (cCpo $ "AC9_CODOBJ,AC9_OBJETO,AC9_DESCRI")
				If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
					AADD(::aHeadAnx,{ AllTrim(x3titulo()),;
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
		::aColsAnx := {}
		nUsado   := Len(::aHeadAnx)
		If Empty(::aRecAnx)
			AAdd(::aColsAnx,Array(nUsado+1))
			For nH := 1 To nUsado
				::aColsAnx[Len(::aColsAnx)][nH] := CriaVar(::aHeadAnx[nH,2],.F.)
			Next
			::aColsAnx[Len(::aColsAnx)][nUsado+1] := .F.
		Else
			For nG := 1 To Len(::aRecAnx)
			    AC9->(DbGoto(::aRecAnx[nG]))
				AAdd(::aColsAnx,Array(nUsado+1))
				For nH := 1 To nUsado
					If ( ::aHeadAnx[nH][10] != "V" )
						::aColsAnx[Len(::aColsAnx)][nH] := AC9->(FieldGet(FieldPos(::aHeadAnx[nH][2])))
					Else
						::aColsAnx[Len(::aColsAnx)][nH] := CriaVar(::aHeadAnx[nH,2])
					EndIf
				Next
				::aColsAnx[Len(::aColsAnx)][nUsado+1] := .F.
			Next
		Endif
	Endif
	oFolder:AdicPnl("ANEXO","Documentos")
	oBrwAnx := MsNewGetDados():New(0,0,100,100,If(lLeitura,,GD_INSERT+GD_DELETE+GD_UPDATE),"AllwaysTrue()","AllwaysTrue()","",,,,,,,oFolder:RetPnl("ANEXO"),::aHeadAnx,::aColsAnx)
	oBrwAnx:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oBrwAnx:oBrowse:nClrPane := RGB(221,221,221)
	oBrwAnx:ForceRefresh()
	If !lLeitura
		oBtnAnx := TButton():New(01,01,"Documentos",oBarBtn,{|| oFolder:AtivaPnl("ANEXO"),aCols:=oBrwAnx:aCols,aHeader:=oBrwAnx:aHeader,n:=Len(aCols),MsDocWizard(oBrwAnx)},30,10,,,,.T.,,,,,,)
		oBtnAnx:Align := CONTROL_ALIGN_LEFT
		oBtnAnx:cToolTip := "Inclui novos arquivos à base de conhecimento para serem anexados à lista de documentos."
	Endif
Return(Nil)

Method DefBtn(oBarBtn,lLeitura) Class BPMShape
Return(Nil)

Method DefPnl(oFolder,lLeitura) Class BPMShape
Return(Nil)

Method GrvShape() Class BPMShape
Return(Nil)

Method ExcShape() Class BPMShape
Return(Nil)

Method VerShape() Class BPMShape
Return ("")

Method DesAdic(oPainter, nWidth, nHeight) Class BPMShape
Return()

Method CarrPropAdic() Class BPMShape
Return

Method InitProp() Class BPMShape
Return             	

Method AoAlterarProp() Class BPMShape
Return(.T.)

Method ComplTelaProp(oGet,nLin) Class BPMShape
Return(Nil)

Method GrvPropsSh() Class BPMShape
	Local cCodEnt := ""
	Local nH      := 0
	Local nRegIP8 := 0
	
	If !Empty(::aProps)
		For nH := 1 To Len(::aProps)
			nRegIP8 := ::RetRIP8Prop(nH)
			If nRegIP8 >= 0
				If ::RetObjProp(nH) <> "SAY"
					If nRegIP8 == 0
						If !Empty(::RetValProp(nH))
							RecLock("IP8",.T.)
							Replace IP8_FILIAL	With xFilial("IP8")
							Replace IP8_PROC	With ::cProc
							Replace IP8_VRPROC	With ::cVersao
							Replace IP8_SHAPE	With ::cShape
							Replace IP8_ATIVID	With StrZero(::nID,TamSX3("IP8_ATIVID")[1])
							Replace IP8_ITEM	With ::RetItemProp(nH)
							Replace IP8_VALOR	With ::RetCarProp(nH)
						Endif
					Else
						IP8->(DbGoTo(nRegIP8))
						RecLock("IP8",.F.)
						If Empty(::RetValPropVal(nH))
							IP8->(DbDelete())
						Else
							Replace IP8_VALOR With ::RetCarProp(nH)
						Endif
					Endif
					IP8->(MsUnLock())
				Endif
			Endif
		Next
		IP8->(DbCommit())
	Endif
	If !Empty(::aColsAnx)
		cCodEnt := xFilial("IP8") + ::cProc + ::cVersao + StrZero(::nID,TamSX3("IP8_ATIVID")[1])
		aCols   := ::aColsAnx
		aHeader := ::aHeadAnx
		MsDocGrv("IP8",cCodEnt,::aRecAnx)
	Endif
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Executa o metodo do shape para atualizacao pertinentes ³
	³somente ao shape                                       ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	::GrvShape()
Return()
/**/
Method ExcPropsSh() Class BPMShape
	Local nH      := 0
	Local nRegIP8 := 0
	If Empty(::aProps)
		::RetPropsSh()
	Endif
	For nH := 1 To Len(::aProps)
		nRegIP8 := ::RetRIP8Prop(nH)
		If nRegIP8 > 0
			IP8->(DbGoTo(nRegIP8))
			RecLock("IP8",.F.)
			DbDelete()
		Endif
	Next
	//anexos
	cCodEnt := xFilial("IP8") + ::cProc + ::cVersao + StrZero(::nID,TamSX3("IP8_ATIVID")[1])
	MsDocGrv("IP8",cCodEnt,,.T.)
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Executa o metodo do shape para atualizacao pertinente  ³
	³somente ao shape                                       ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	::ExcShape()
Return()
/**/
Method RetPropsSh() Class BPMShape
	Local cAliasIP8 := ""
	Local cCodEnt   := ""
	Local cProp     := ""
	Local cQuery    := ""
	Local aArea     := {}
	Local aRecAC9   := {}

	aArea := GetArea()
	If Empty(::aProps)
		::CarrProps()
	Endif
	cAliasIP8 := GetNextAlias()
	cQuery := "select IP8_ITEM,IP8_VALOR,R_E_C_N_O_"
	cQuery += " from " + RetSqlName("IP8") + " where"
	cQuery += " IP8_FILIAL = '" + xFilial("IP8") + "'"
	cQuery += " and IP8_PROC = '" + ::cProc + "'"
	cQuery += " and IP8_VRPROC = '" + ::cVersao + "'"
	cQuery += " and IP8_ATIVID = '" + StrZero(::nID,TamSX3("IP8_ATIVID")[1]) + "'"
  	cQuery += " and D_E_L_E_T_ = ''"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP8,.F.,.T.)
	While (cAliasIP8)->(!Eof())
		cProp := ::RetPropItem((cAliasIP8)->IP8_ITEM)
		::AltValProp(cProp,AllTrim((cAliasIP8)->IP8_VALOR),.T.)
		::AltVAntProp(cProp,AllTrim((cAliasIP8)->IP8_VALOR),.T.)
		::AltRIP8Prop(cProp,(cAliasIP8)->R_E_C_N_O_)
		(cAliasIP8)->(DbSkip())
	Enddo
	If !Empty(::cShape)
		::InitProp()
	Endif
	DbSelectArea(cAliasIP8)
	DbCloseArea()
	aRecAC9 := {}
	cCodEnt := xFilial("IP8") + ::cProc + ::cVersao + StrZero(::nID,TamSX3("IP8_ATIVID")[1])
	MsDocArray("IP8",cCodEnt,,,@aRecAC9,0)
	::aRecAnx := aClone(aRecAC9)
	RestArea(aArea)
Return()