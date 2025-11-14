#include "protheus.ch"
#include "bpmshapeinc.ch"
#INCLUDE "bpmtimeout.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMSHTIMEOUTFLXบAutor  ณMarcello            บFecha ณ 14/03/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                    บฑฑ
ฑฑบ          ณatividade/tarefa - timeout                                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShTimeOut From BPMShape
	Method New(oDocument,cImagem,cShape) CONSTRUCTOR
	Method DefConex(oFolder,lLeitura)
	Method AdicConex()
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura)
	Method DesAdic(oPainter, nWidth, nHeight)
	Method VerShape()
	Method InitProp()
	Method CarrPropAdic()
	Method AoAlterarProp(oGet)
	Method ListaTarefas()
	Method ComplTelaProp(oGet,nLin,lLeitura)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShTimeOut
:New(oDocument,cImagem)

	::cTipo    := "01"
	::cSubTipo := "04000"
	::cTitTipo := "TIMEOUT"
	::aCnxSai  := {}
	::aValCnx  := {"F","T"}
	::nCnxPad  := 2
	::cShape   := cShape
Return

Method ComplTelaProp(oGet,nLin,lLeitura) Class BPMShTimeOut
	Local oBtn
	
	If !lLeitura
		If oGet:cVariable == "REFERENCIA"
			oBtn := TBtnBmp2():New(oGet:nTop,oGet:nWidth + 10,25,oGet:nHeight,"bpm_ico_zoom_mais" ,"bpm_ico_zoom_mais" ,,,{|| ::ListaTarefas()},oGet:oParent,STR0030,,.T.)		//"Exibe lista com as tarefas do fluxo."
		Endif
	Endif
Return(Nil)

Method ListaTarefas() Class BPMShTimeOut
	Local oDlg
	Local oBrw
	Local oBarBtn
	Local oBtnOk
	Local oBtnCan
	Local aArea     := {}
	Local aTarefas  := {}
	Local aShapes   := {}
	Local nG        := 0
	Local nTamTar   := 0
	Local nPos      := 0
	Local cTarefa   := ""
	Local cQuery    := ""
	Local cAliasIPB := ""
	Local cForms    := ""
	
	aShapes := ::oDoc:GetShapes()
	nTamTar := TamSX3("IP5_ATIVID")[1]
	For nG := 1 To Len(aShapes)
		If aShapes[nG]:nID <> ::nID
			If aShapes[nG]:RetOrdProp("CFORMULARIO") > 0
				Aadd(aTarefas,{StrZero(aShapes[nG]:nID,nTamTar),aShapes[nG]:cText,aShapes[nG]:cForm,"???"})
				If !Empty(aShapes[nG]:cForm)
					If !Empty(cForms)
						cForms += ","
					Endif
					cForms += "'" + aShapes[nG]:cForm + "'"
				Endif
			Endif
		Endif
	Next
	If !Empty(cForms)
		aArea := GetArea()
		cForms := "(" + cForms + ")"
		cQuery := "select IPB_CODIGO,IPB_NOME from " + RetSqlName("IPB")
		cQuery += " where IPB_CODIGO in " + cForms
		cQuery += " and D_E_L_E_T_ = ''"
		cAliasIPB := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPB,.F.,.T.)
		While !((cAliasIPB)->(Eof()))
			nPos := Ascan(aTarefas,{|tarefa| tarefa[3] == (cAliasIPB)->IPB_CODIGO})
			While nPos > 0
				aTarefas[nPos,4] := (cAliasIPB)->IPB_NOME
				nPos := Ascan(aTarefas,{|tarefa| tarefa[3] == (cAliasIPB)->IPB_CODIGO},nPos + 1)
			Enddo
			(cAliasIPB)->(DbSkip())
		Enddo
		DbSelectArea(cAliasIPB)
		DbCloseArea()
		RestArea(aArea)
	Endif
	nPos := 0
	If Len(aTarefas) > 0
		oDlg := TDialog():New(03,03,03,03,STR0001,,,,,,,,,.T.,,,,450,350) //"Tarefas"
			oBrw := TCBrowse():New(0,0,100,300,,,,oDlg,cTarefa,,,,,,,,,,,,,.T.,,,,.T.,)
			oBrw:AddColumn(TCColumn():New("ID",{|| aTarefas[oBrw:nAt,1]},,,,,20,.F.,.F.,,,,,))
			oBrw:AddColumn(TCColumn():New(STR0002,{|| aTarefas[oBrw:nAt,2]},,,,,50,.F.,.F.,,,,,)) //"Tํtulo"
			oBrw:AddColumn(TCColumn():New(STR0003,{|| aTarefas[oBrw:nAt,3]},,,,,20,.F.,.F.,,,,,)) //"Formulแrio"
			oBrw:AddColumn(TCColumn():New(STR0004,{|| If(!Empty(aTarefas[oBrw:nAt,3]),aTarefas[oBrw:nAt,4]," ")},,,,,80,.F.,.F.,,,,,)) //"Nome Formulแrio"
			oBrw:SetArray(aTarefas)
			oBrw:bLDblClick := {|| (nPos := oBrw:nAt),oDlg:End()}
			oBrw:Align      := CONTROL_ALIGN_ALLCLIENT
			oBrw:lAutoEdit  := .F.
			oBrw:lReadOnly  := .F.
			oBrw:Refresh()
			oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
				oBarBtn:Align := CONTROL_ALIGN_BOTTOM
				oBarBtn:nHeight := 20
					oBtnOK := TButton():New(03,02,STR0005,oBarBtn,{||nPos := oBrw:nAt,oDlg:End()},30,08,,,,.T.,,,,,,) //"Atualizar"
						oBtnOk:cToolTip := STR0006 //"Atualiza a tarefa de refer๊ncia"
						oBtnOk:Align := CONTROL_ALIGN_LEFT
					oBtnCan:= TButton():New(03,37,STR0007 ,oBarBtn,{||nPos := 0,oDlg:End()},30,08,,,,.T.,,,,,,) //"Cancelar"
						oBtnCan:cToolTip := STR0008 //"Nใ atualiza a tarefa de refer๊ncia"
						oBtnCan:Align := CONTROL_ALIGN_LEFT
			
		oDlg:Activate(,,,.T.)
		If nPos > 0
			::AltValProp("REFERENCIA",aTarefas[nPos,1],.T.)
			::AltValProp("TITREFEREN",aTarefas[nPos,2],.T.)
		Endif
	Endif
Return(Nil)

Method DesAdic(oPainter, nWidth, nHeight) Class BPMShTimeOut
	Local oBmp
	Local nLar  := 0
	Local nAlt  := 0
	Local cImag := ""
	
	If !Empty(::cForm)
		cImag := "bpm_ico_formulario.png"
		oBmp := TBitmap():New(00,00,100,100,,,.T.,,,,,.F.,,,,,.T.,,)
		oBmp:Hide()
		oBmp:SetBmp(cImag)
		If Empty(oBmp:cResName)
			cImag := "ger_canc_vermelho.png"
			oBmp:SetBmp(cImag)
		Endif
		oBmp:lAutoSize := .T.
		oBmp:lTransparent := .T.
		nLar := oBmp:nClientWidth
		nAlt := oBmp:nClientHeight
		oBmp := Nil
		oPainter:DrawImage(0,nHeight-nAlt,nLar,nAlt,cImag)
	Endif
Return(Nil)

Method DefConex(oFolder,lLeitura) Class BPMShTimeOut
	Local oScrCnx
	Local oPnlCnx
    Local oPnl
    Local aArea   := {}
    Local aIP6    := {}
	Local aConecs := {}
	Local aCnxSai := {}
	Local nG      := 0
	Local nH      := 0
	Local nCnx    := 0
	Local nPos    := 0
	Local cTexto  := ""
	
	Default lLeitura := (::oDoc:oParent:cClasse == "BPMVIEWER")
	
	oFolder:AdicPnl("CONEX","Conex๕es")
	oScrCnx := TScrollBox():New(oFolder:RetPnl("CONEX"),00,00,170,200,.T.,.F.,.F.)
	oScrCnx:nClrPane := RGB(206,206,206)
	oScrCnx:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlCnx := TPanel():New(00,00,,oScrCnx,,,,,RGB(221,221,221),210,20,.F.,.F.)
	aCnxSai := AClone(::aCnxSai)
	::aCnxSai := {}
	nLin := 01
	For nH := 1 To Len(::aPtoCnx)
		aConecs := ::GetDestShapes(nH)
		For nG := 1 To Len(aConecs)
		    If aConecs[nG] <> Nil
				cTexto := AllTrim(aConecs[nG]:cText)
				If Empty(cTexto)
					aArea := GetArea()
					aIP6 := IP6->(GetArea())
					IP6->(DbSetORder(1))
					If IP6->(MsSeek(xFilial("IP6") + aConecs[nG]:cShape))
						cTexto := AllTrim(IP6->IP6_NOME) + " (ID " + AllTrim(Str(aConecs[nG]:nID)) + ")"
					Else
						cTexto := STR0009 //"Sem denomina็ใo"
					Endif
					RestArea(aIP6)
					RestArea(aArea)
				Endif
				nPos := Ascan(aCnxSai,{|cnx| cnx[1] == aConecs[nG]:nID})
				If nPos == 0
					Aadd(::aCnxSai,{aConecs[nG]:nID,0})
				Else
					Aadd(::aCnxSai,{aConecs[nG]:nID,aCnxSai[nPos,2]})
				Endif
				nCnx++
				oPnl := TPanel():New(nLin,01,,oScrCnx,,,,,If(nCnx%2 == 1,RGB(206,206,206),RGB(221,221,221)),5,5,.F.,.F.)
					oPnl:Align := CONTROL_ALIGN_TOP
					oPnl:nHeight := 60
				nLin += 30
				::AdicConex(oPnl,Len(::aCnxSai),cTexto,lLeitura)
			Endif
		Next
	Next
	oPnlCnx:nHeight := Max(oPnlCnx:nHeight,(oScrCnx:nHeight+20))
	oPnlCnx:Align := CONTROL_ALIGN_TOP
Return(nCnx)

Method AdicConex(oPnl,nG,cTexto,lLeitura) Class BPMShTimeOut
	Local oSay
	Local oRadio
	
	oSay   := TSay():New(02,02,{|| cTexto},oPnl,,,,,,.T.,RGB(0,0,0),RGB(166,202,240),200,10,,,,,,)
	oRadio := TRadMenu():New(10,02,{STR0010,STR0011},{|u| If(PCount()>0,::aCnxSai[nG,2]:=u,::aCnxSai[nG,2])},oPnl,,,,,,,{|| !lLeitura},100,10,,,.T.,.T.) //"Tempo Normal"###"Excedeu o Tempo"
Return

Method VerShape() Class BPMShTimeOut
	Local aMsg    := {}
	Local aConecs := {}
	Local aCnx    := {}
	Local cTit    := ""
	Local cResp   := ""
	Local cVisao  := ""
	Local nH      := 0
	Local nLenCnx := 0
	Local nCnx    := 0
	
	cTit := AllTrim(::cText)
	If Empty(cTit)
		cTit := AllTrim(::cTitTipo)
	Endif
	//Verificando o responsavel pela atividade
	cResp  := ::RetValProp("RESPONSAVEL")
	cVisao := ::RetValProp("VISAO")
	If Empty(cResp) .And. Empty(cVisao)
		Aadd(aMsg,{::nID,cTit,STR0012,1}) //"Nใo foi informado o responsแvel pela tarefa."
	Else
		If !Empty(cResp)
			PswOrder(1)
			If !PswSeek(cResp,.T.)
				Aadd(aMsg,{::nID,cTit,STR0013 + AllTrim(cResp) + STR0014,2}) //"O responsแvel "###" nใo existe."
				lOK := .F.
			Endif
		Endif
		If !Empty(cVisao)
			If !(RDK->(MsSeek(xFilial("RDK") + cVisao)))
				Aadd(aMsg,{::nID,cTit,STR0015 + AllTrim(cVisao) + STR0014,2}) //"A visใo "###" nใo existe."
				lOk := .F.
			Endif
		Endif
	Endif
	//Verificando o formulario
	If Empty(::cForm)
		Aadd(aMsg,{::nID,cTit,STR0016,1}) //"Nใo foi informado o formulแrio para a tarefa."
	Else
		If !(IPB->(DbSeek(xFilial("IPB") + ::cForm)))
			Aadd(aMsg,{::nID,cTit,STR0017 + ::cForm + STR0014,2}) //"O Formulแrio de c๓digo "###" nใo existe."
		Endif
		//Verificando a atividade de referencia
		nID := Val(::RetValProp("REFERENCIA"))
		If nID == 0
			Aadd(aMsg,{::nID,cTit,STR0018,1}) //"Nใo foi informada a atividade refer๊ncia para preenchimento do formulแrio."
		Else
			aShapes := ::oDoc:GetShapes()
			nPos := Ascan(aShapes,{|ash| ash:nID == nID})
			If nPos == 0
				Aadd(aMsg,{::nID,cTit,STR0019,2}) //"A atividade de referencia informada nใo existe."
			Else
			    If Empty(aShapes[nPos]:cForm)
					Aadd(aMsg,{::nID,cTit,STR0020,2}) //"A atividade de referencia informada nใo possui formulแrio associado."
				Endif
		    Endif
		Endif
	Endif
	//Verificando as conexoes	
	For nH := 1 To Len(::aPtoCnx)
		aCnx := ::GetDestShapes(nH)
		If !Empty(aCnx)
			Aadd(aConecs,aClone(aCnx))
		Endif
	Next
	If Empty(aConecs)
		Aadd(aMsg,{::nID,cTit,STR0021,3}) //"Nใo hแ conex๕es (saํdas) para continua็ใo do fluxo."
	Else
		nH   := 0
		nCnx :=0
		aCnx := Array(Len(::aValCnx)+1)	// +1 para a conexao sem definicao
		Afill(aCnx,0)
		nLenCnx := Len(::aCnxSai)
		While nH < nLenCnx
			nH++
			aCnx[::aCnxSai[nH,2]+1]++
		Enddo
		If aCnx[1] > 0
			Aadd(aMsg,{::nID,cTit,STR0022,3}) //"Hแ conex๕es sem defini็ใo do seu valor (verdadeiro/falso)"
		Endif
		nH := Ascan(aCnx,nLenCnx)
		If nH > 0 .And. nH <> 1
			Aadd(aMsg,{::nID,cTit,STR0023,3}) //"Todas as conex๕es estใo definidas com o mesmo valor"
		Endif
	Endif
Return(aMsg)

Method InitProp() Class BPMShTimeOut
	Local cResp := ""
	Local cNome := ""
	
	/* 	Nome do responsavel	*/
	cNome := ""
	cResp := ::RetValProp("RESPONSAVEL")
	If !Empty(cResp)
		PswOrder(1)
		If PswSeek(cResp,.T.)
			cNome := PswRet(1)[1,2]
		Else
			cNome := STR0028		//"RESPONSมVEL NรO ENCONTRADO"
		Endif
	Endif
	cNome := AllTrim(cNome)
	::AltValProp("NOMERESPONS",cNome,.T.)
	/*
	Nome do formulario 	*/
	cNome := ""
	::AltValProp("CFORMULARIO",::cForm,.T.)
	::AltVAntProp("CFORMULARIO",::cForm,.T.)
	If !Empty(::cForm)
		If IPB->(MsSeek(xFilial("IPB") + ::cForm))
			cNome := IPB->IPB_NOME
		Else
			cNome := STR0024 //"FORMULมRIO NรO ENCONTRADO"
		Endif
	Endif
	cNome := AllTrim(cNome)
	::AltValProp("CNOMEFORM",cNome,.T.)
	/*
	Nome da visao 	*/
	cNome := ""
	cResp := ::RetValProp("VISAO")
	If !Empty(cResp)
		If RDK->(MsSeek(xFilial("RDK") + cResp))
			cNome := AllTrim(RDK->RDK_DESC)
		Else
			cNome := STR0025 //"VISรO NรO ENCONTRADA"
		Endif
	Endif
	cNome := AllTrim(cNome)
	::AltValProp("DESCRVISAO",cNome,.T.)
	/*
	Titulo da tarefa referencia	*/
	nID     := Val(::RetValProp("REFERENCIA"))
	cNome := ""
	If nID > 0
		aShapes := ::oDoc:GetShapes()
		nPos := Ascan(aShapes,{|ash| ash:nID == nID})
		If nPos > 0
			cNome := aShapes[nPos]:cText
		Else
			cNome := STR0026 //"ATIVIDADE NรO ENCONTRADA."
		Endif
		cNome := AllTrim(cNome)
	Endif
	::AltValProp("TITREFEREN",cNome,.T.)
Return

Method CarrPropAdic() Class BPMShTimeOut
	Local nOrdSX3   := 0
	Local nLenAProp := 0
	Local cF3       := ""
	
	nOrdSX3 := SX3->(IndexOrd())
	SX3->(DbSetOrder(2))
	//codigo do formulario
	SX3->(MsSeek("IPB_CODIGO"))
	cF3 := AllTrim(SX3->X3_F3)
	cF3 := If(!Empty(cF3),cF3,Nil)
	cF3 := "IPB"
	Aadd(::aProps,Array(APROP_NTAM))
	nLenAProp := Len(::aProps)
	::aProps[nLenAProp,APROP_ITEM] := "000000"
	::aProps[nLenAProp,APROP_PROP] := "CFORMULARIO"
	::aProps[nLenAProp,APROP_TIT]  := AllTrim(X3Descric())
	::aProps[nLenAProp,APROP_TIPO] := "1"
	::aProps[nLenAProp,APROP_TAM]  := SX3->X3_TAMANHO
	::aProps[nLenAProp,APROP_DEC]  := SX3->X3_DECIMAL
	::aProps[nLenAProp,APROP_VAL]  := ::ConvVlr("",nLenAProp)
	::aProps[nLenAProp,APROP_OBJ]  := "1"
	::aProps[nLenAProp,APROP_CBOX] := ""
	::aProps[nLenAProp,APROP_F3]   := cF3
	::aProps[nLenAProp,APROP_NREG] := -1
	//nome do formulario
	SX3->(MsSeek("IPB_NOME"))
	Aadd(::aProps,Array(APROP_NTAM))
	nLenAProp := Len(::aProps)
	::aProps[nLenAProp,APROP_ITEM] := "000000"
	::aProps[nLenAProp,APROP_PROP] := "CNOMEFORM"
	::aProps[nLenAProp,APROP_TIT]  := AllTrim(X3Descric())
	::aProps[nLenAProp,APROP_TIPO] := "1"
	::aProps[nLenAProp,APROP_TAM]  := SX3->X3_TAMANHO
	::aProps[nLenAProp,APROP_DEC]  := SX3->X3_DECIMAL
	::aProps[nLenAProp,APROP_VAL]  := ::ConvVlr("",nLenAProp)
	::aProps[nLenAProp,APROP_OBJ]  := "2"
	::aProps[nLenAProp,APROP_CBOX] := ""
	::aProps[nLenAProp,APROP_F3]   := ""
	::aProps[nLenAProp,APROP_NREG] := -1
	//titulo da tarefa de referencia
	nLenAProp := ::RetOrdProp("REFERENCIA")
	If nLenAProp > 0
		nLenAProp++
		Asize(::aProps,Len(::aProps)+1)
		Ains(::aProps,nLenAProp)
		::aProps[nLenAProp] := Array(APROP_NTAM)
		::aProps[nLenAProp,APROP_ITEM] := "000000"
		::aProps[nLenAProp,APROP_PROP] := "TITREFEREN"
		::aProps[nLenAProp,APROP_TIT]  := STR0027 //"Titulo da atividade referencia"
		::aProps[nLenAProp,APROP_TIPO] := "1"
		::aProps[nLenAProp,APROP_TAM]  := 15
		::aProps[nLenAProp,APROP_DEC]  := 0
		::aProps[nLenAProp,APROP_VAL]  := ::ConvVlr("",nLenAProp)
		::aProps[nLenAProp,APROP_OBJ]  := "2"
		::aProps[nLenAProp,APROP_CBOX] := ""
		::aProps[nLenAProp,APROP_F3]   := ""
		::aProps[nLenAProp,APROP_NREG] := -1
	Endif
	//
	SX3->(DbSetOrder(nOrdSX3))
Return

Method AoAlterarProp(oGet) Class BPMShTimeOut
	Local cNome := ""
	Local cResp := ""
	Local cVar  := ""
	
	cVar := Upper(AllTrim(oGet:cVariable))
	Do Case
		Case cVar =="RESPONSAVEL"
			cNome := ""
			cResp := ::RetValProp("RESPONSAVEL")
			If !Empty(cResp)
				PswOrder(1)
				If PswSeek(cResp,.T.)
					cNome := PswRet(1)[1,2]
					cVar := ::RetValProp("VISAO")
					If cVar <> Nil
						::AltValProp("VISAO",Space(Len(cVar)),.T.)
						::AltValProp("DESCRVISAO","",.T.)
					Endif
				Else
					cNome := STR0028 //"RESPONSมVEL NรO ENCONTRADO"
				Endif
				cNome := AllTrim(cNome)
			Endif
			::AltValProp("NOMERESPONS",cNome,.T.)
		Case cVar == "CFORMULARIO"
			cResp   := ::RetValProp("CFORMULARIO")
			cNome   := ""
			::cForm := cResp
			If !Empty(cResp)
				If IPB->(MsSeek(xFilial("IPB") + cResp))
					cNome := AllTrim(IPB->IPB_NOME)
				Else
					cNome := STR0024 //"FORMULมRIO NรO ENCONTRADO"
				Endif
				cNome := AllTrim(cNome)
			Endif
			::AltValProp("CNOMEFORM",cNome,.T.)
		Case cVar == "VISAO"
			cResp   := ::RetValProp("VISAO")
			cNome   := ""
			If !Empty(cResp)
				If RDK->(MsSeek(xFilial("RDK") + cResp))
					cNome := AllTrim(RDK->RDK_DESC)
					cVar := ::RetValProp("RESPONSAVEL")
					::AltValProp("RESPONSAVEL",Space(Len(cVar)),.T.)
					::AltValProp("NOMERESPONS","",.T.)
				Else
					cNome := STR0025 //"VISรO NรO ENCONTRADA"
				Endif
				cNome := AllTrim(cNome)
			Endif
			::AltValProp("DESCRVISAO",cNome,.T.)
		Case cVar == "REFERENCIA"
			aShapes := ::oDoc:GetShapes()
			nID     := Val(::RetValProp("REFERENCIA"))
			cNome := ""
			If nID > 0
				nPos := Ascan(aShapes,{|ash| ash:nID == nID})
				If nPos > 0
					cNome := AllTrim(aShapes[nPos]:cText)
				Else
					cNome := STR0029 //"ATIVIDADE NรO ENCONTRADA"
				Endif
			Endif
			::AltValProp("TITREFEREN",cNome,.T.)
	EndCase
Return

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShTimeOut
Return(Nil)

//--Icone Atividade/Timeout --
Class BPMIcTimeOut From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcTimeOut
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcTimeOut
	Local oShape
	
	oShape := BPMShTimeOut():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:cText := "ID " + Alltrim(Str(oShape:nID))
	oShape:AltValProp("TITULO",oShape:cText,.F.)
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMSHTIMEOUTFLXบAutor  ณMarcello            บFecha ณ 14/03/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                    บฑฑ
ฑฑบ          ณatividade/tarefa - timeout                                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                         บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShTimeOutFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
	Method Executar(oAtiv)
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShTimeOutFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	::cTipo    := "01"
	::cSubTipo := "04000"
	::cTitTipo := "TIMEOUT"
Return

Method Executar(oAtiv) Class BPMShTimeOutFlx
	Local xRet    := Nil
	Local cFuncao := ""

	cFuncao := AllTrim(::RetValProp("TIMEOUT"))
	xRet    := ::ExecFunc("TIMEOUT",cFuncao)

/*
	Local nDias, nHoras, nMinutos, cTempoAgenda
	if(!xRet) //se nao ultrapassou o tempo maximo para realiza a tarefa, sera feito o agendamento
		cTempoAgenda := AllTrim(::RetValProp("TEMPOAGENDA")) //DD:HH:MM:SS
		nDias := val(subs(cTempoAgenda,1,2))
		nHoras :=val(subs(cTempoAgenda,4,2))
		nMinutos := val(subs(cTempoAgenda,7,2))
		oAtiv:addSchedJob(nDias, nHoras, nMinutos)
	else
		oAtiv:delSchedJob(nDias, nHoras, nMinutos, oAtiv)
	endif
*/

Return(xRet)