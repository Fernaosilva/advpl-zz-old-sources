#include "protheus.ch"
#include "bpmshapeinc.ch"
#include "BPMTAREFA.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMSHTAREFAบAutor  ณMarcello            บFecha ณ 14/03/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                บฑฑ
ฑฑบ          ณAtividade/Tarefa                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShTarefa From BPMShape
	Method New(oDocument,cImagem,cShape,lLeitura)
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx)
	Method VerShape()
	Method DesAdic(oPainter, nWidth, nHeight)
	Method InitProp()
	Method CarrPropAdic()
	Method AoAlterarProp(oGet)
	Method ListaTarefas()
	Method ComplTelaProp(oGet,nLin,lLeitura)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShTarefa
:New(oDocument,cImagem)

	::cTipo    := "01"
	::cSubTipo := "02000"
	::cTitTipo := "TAREFA"
	::cShape   := cShape
Return

Method ComplTelaProp(oGet,nLin,lLeitura) Class BPMShTarefa
	Local oBtn
	
	If !lLeitura
		If oGet:cVariable == "REFERENCIA"
			oBtn := TBtnBmp2():New(oGet:nTop,oGet:nWidth + 10,25,oGet:nHeight,"bpm_ico_zoom_mais" ,"bpm_ico_zoom_mais" ,,,{|| ::ListaTarefas()},oGet:oParent,"Exibe lista com as tarefas do fluxo.",,.T.)
		Endif
	Endif
Return(Nil)

Method ListaTarefas() Class BPMShTarefa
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

Method DesAdic(oPainter, nWidth, nHeight) Class BPMShTarefa
	Local oBmp
	Local nLar  := 0
	Local nAlt  := 0
	Local cImag := ""
	Local cForm := ""
	
	cForm := ::cForm
	If Empty(cForm)
		IP5->(DbGoto(::nRegIP5))
		cForm := IP5->IP5_FORM
	Endif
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

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShTarefa
Return(Nil)

Method VerShape() Class BPMShtarefa
	Local aMsg   := {}
	Local cTit   := ""
	Local cResp  := ""
	Local cVisao := ""
	Local aShape := {}
	Local nID    := 0
	Local nPos   := 0
	
	cTit := AllTrim(::cText)
	If Empty(cTit)
		cTit := AllTrim(::cTitTipo)
	Endif
	//Verificando o responsavel
	cResp  := ::RetValProp("RESPONSAVEL")
	cVisao := ::RetValProp("VISAO")
	If Empty(cResp) .And. Empty(cVisao)
		Aadd(aMsg,{::nID,cTit,STR0009,1}) //"Nใo foi informado o responsแvel pela tarefa."
	Else
		If !Empty(cResp)
			PswOrder(1)
			If !PswSeek(cResp,.T.)
				Aadd(aMsg,{::nID,cTit,STR0010 + AllTrim(cResp) + STR0011,2}) //"O responsแvel "###" nใo existe."
				lOK := .F.
			Endif
		Endif
		If !Empty(cVisao)
			If !(RDK->(MsSeek(xFilial("RDK") + cVisao)))
				Aadd(aMsg,{::nID,cTit,STR0012 + AllTrim(cVisao) + STR0011,2}) //"A visใo "###" nใo existe."
				lOk := .F.
			Endif
		Endif
	Endif
	//Verificando o formulario
	If Empty(::cForm)
		Aadd(aMsg,{::nID,cTit,STR0013,1}) //"Nใo foi informado o formulแrio para a tarefa."
	Else
		If !(IPB->(DbSeek(xFilial("IPB") + ::cForm)))
			Aadd(aMsg,{::nID,cTit,STR0014 + AllTrim(::cForm) + STR0011,2}) //"O Formulแrio de c๓digo "###" nใo existe."
		Endif
		//Verificando a atividade de referencia
		nID := Val(::RetValProp("REFERENCIA"))
		If nID == 0
			Aadd(aMsg,{::nID,cTit,STR0015,1}) //"Nใo foi informada a atividade refer๊ncia para preenchimento do formulแrio."
		Else
			aShapes := ::oDoc:GetShapes()
			nPos := Ascan(aShapes,{|ash| ash:nID == nID})
			If nPos == 0
				Aadd(aMsg,{::nID,cTit,STR0016,2}) //"A atividade de referencia informada nใo existe."
			Else
			    If Empty(aShapes[nPos]:cForm)
					Aadd(aMsg,{::nID,cTit,STR0017,2}) //"A atividade de referencia informada nใo possui formulแrio associado."
				Endif
		    Endif
		Endif
	Endif
Return(aMsg)

Method InitProp() Class BPMShTarefa
	Local cResp  := ""
	Local cNome  := ""
	Local aShape := {}
	Local nID    := 0
	Local nPos   := 0
	
	/* 	Nome do responsavel	*/
	cNome := ""
	cResp := ::RetValProp("RESPONSAVEL")
	If !Empty(cResp)
		PswOrder(1)
		If PswSeek(cResp,.T.)
			cNome := PswRet(1)[1,2]
		Else
			cNome := STR0019	//"RESPONSมVEL NรO ENCONTRADO"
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
			cNome := STR0020	//"FORMULมRIO NรO ENCONTRADO"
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
			cNome := STR0021	//"VISรO NรO ENCONTRADA"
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
			cNome := STR0022	//"ATIVIDADE NรO ENCONTRADA."
		Endif
		cNome := AllTrim(cNome)
	Endif
	::AltValProp("TITREFEREN",cNome,.T.)
Return

Method CarrPropAdic() Class BPMShTarefa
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
		::aProps[nLenAProp,APROP_TIT]  := STR0018 //"Titulo da atividade referencia"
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

Method AoAlterarProp(oGet) Class BPMShTarefa
	Local cNome := ""
	Local cResp := ""
	Local cVar  := ""
	Local aShape := {}
	Local nID    := 0
	Local nPos   := 0
	
	cVar := Upper(AllTrim(oGet:cVariable))
	Do Case
		Case cVar =="RESPONSAVEL"
			cNome := ""
			cResp := ::RetValProp("RESPONSAVEL")
			If !Empty(cResp)
				PswOrder(1)
				If PswSeek(cResp,.T.)
					cNome := PswRet(1)[1,2]
					cVar  := ::RetValProp("VISAO")
					If cVar <> Nil
						::AltValProp("VISAO",Space(Len(cVar)),.T.)
						::AltValProp("DESCRVISAO","",.T.)
					Endif
				Else
					cNome := STR0019 //"RESPONSมVEL NรO ENCONTRADO"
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
					cNome := STR0020 //"FORMULมRIO NรO ENCONTRADO"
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
					cNome := STR0021 //"VISรO NรO ENCONTRADA"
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
					cNome := STR0022 //"ATIVIDADE NรO ENCONTRADA"
				Endif
			Endif
			::AltValProp("TITREFEREN",cNome,.T.)
	EndCase
Return

//--Icone Atividade/Tarefa --
Class BPMIcTarefa From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcTarefa
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcTarefa
	Local oShape
	
	oShape := BPMShTarefa():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:cText := "ID " + Alltrim(Str(oShape:nID))
	oShape:AltValProp("TITULO",oShape:cText,.F.)
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMSHTAREFAFLXบAutor  ณMarcello            บFecha ณ 14/03/2007  บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                   บฑฑ
ฑฑบ          ณatividade/tarefa                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShTarefaFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShTarefaFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	::cTipo    := "01"
	::cSubTipo := "02000"
	::cTitTipo := "TAREFA"
Return