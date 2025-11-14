#include "protheus.ch"
#include "bpmshapeinc.ch"
#INCLUDE "bpmlooping.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShLoopingบAutor  ณMarcello            บFecha ณ 20/03/2007  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                 บฑฑ
ฑฑบ          ณAtividade/Looping                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShLooping From BPMShape
	Method New(oDocument,cImagem,cShape)
	Method VerConex()
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura)
	Method VerShape()
	Method DesAdic(oPainter, nWidth, nHeight)
	Method InitProp()
	Method CarrPropAdic()
	Method AoAlterarProp(oGet)
	Method ListaTarefas()
	Method ComplTelaProp(oGet,nLin,lLeitura)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShLooping
:New(oDocument,cImagem)

	::cTipo    := "01"
	::cSubTipo := "03000"
	::cTitTipo := "LOOPING"
	::aCnxSai  := {}
	::aValCnx  := {"F","T"}
	::nCnxPad  := 1
	::cShape   := cShape
Return

Method ComplTelaProp(oGet,nLin,lLeitura) Class BPMShLooping
	Local oBtn
	
	If !lLeitura
		If oGet:cVariable == "REFERENCIA"
			oBtn := TBtnBmp2():New(oGet:nTop,oGet:nWidth + 10,25,oGet:nHeight,"bpm_ico_zoom_mais" ,"bpm_ico_zoom_mais" ,,,{|| ::ListaTarefas()},oGet:oParent,STR0024,,.T.)		//"Exibe lista com as tarefas do fluxo."
		Endif
	Endif
Return(Nil)

Method ListaTarefas() Class BPMShLooping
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
		oDlg := TDialog():New(03,03,03,03,STR0023,,,,,,,,,.T.,,,,450,350)		//"Tarefas"
			oBrw := TCBrowse():New(0,0,100,300,,,,oDlg,cTarefa,,,,,,,,,,,,,.T.,,,,.T.,)
			oBrw:AddColumn(TCColumn():New("ID",{|| aTarefas[oBrw:nAt,1]},,,,,20,.F.,.F.,,,,,))
			oBrw:AddColumn(TCColumn():New(STR0001,{|| aTarefas[oBrw:nAt,2]},,,,,50,.F.,.F.,,,,,)) //"Tํtulo"
			oBrw:AddColumn(TCColumn():New(STR0002,{|| aTarefas[oBrw:nAt,3]},,,,,20,.F.,.F.,,,,,)) //"Formulแrio"
			oBrw:AddColumn(TCColumn():New(STR0003,{|| If(!Empty(aTarefas[oBrw:nAt,3]),aTarefas[oBrw:nAt,4]," ")},,,,,80,.F.,.F.,,,,,)) //"Nome Formulแrio"
			oBrw:SetArray(aTarefas)
			oBrw:bLDblClick := {|| (nPos := oBrw:nAt),oDlg:End()}
			oBrw:Align      := CONTROL_ALIGN_ALLCLIENT
			oBrw:lAutoEdit  := .F.
			oBrw:lReadOnly  := .F.
			oBrw:Refresh()
			oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
				oBarBtn:Align := CONTROL_ALIGN_BOTTOM
				oBarBtn:nHeight := 20
					oBtnOK := TButton():New(03,02,STR0004,oBarBtn,{||nPos := oBrw:nAt,oDlg:End()},30,08,,,,.T.,,,,,,) //"Atualizar"
						oBtnOk:cToolTip := STR0005 //"Atualiza a tarefa de refer๊ncia"
						oBtnOk:Align := CONTROL_ALIGN_LEFT
					oBtnCan:= TButton():New(03,37,STR0006 ,oBarBtn,{||nPos := 0,oDlg:End()},30,08,,,,.T.,,,,,,) //"Cancelar"
						oBtnCan:cToolTip := STR0007 //"Nใ atualiza a tarefa de refer๊ncia"
						oBtnCan:Align := CONTROL_ALIGN_LEFT
			
		oDlg:Activate(,,,.T.)
		If nPos > 0
			::AltValProp("REFERENCIA",aTarefas[nPos,1],.T.)
			::AltValProp("TITREFEREN",aTarefas[nPos,2],.T.)
		Endif
	Endif
Return(Nil)

Method DesAdic(oPainter, nWidth, nHeight) Class BPMShLooping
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

Method VerConex() Class BPMShLooping
	Local aConecs := {}
	Local nG      := 0
	Local nH      := 0
	
	::aCnxSai := {}
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPara simular o looping, cria-se uma "conexao verdadeira" para   ณ
	//ณa propria atividade e para as demais, somente "conexoes falsas".ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(::aCnxSai,{::nID,2})		//conexao verdadeira
	For nH := 1 To Len(::aPtoCnx)
		aConecs := ::GetDestShapes(nH)
		For nG := 1 To Len(aConecs)
			If aConecs[nG]:lSequFlux
				Aadd(::aCnxSai,{aConecs[nG]:nID,1})		//conexao falsa
			Endif
		Next
	Next
Return(.T.)

Method VerShape() Class BPMShLooping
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
		Aadd(aMsg,{::nID,cTit,STR0008,1}) //"Nใo foi informado o responsแvel pela tarefa."
	Else
		If !Empty(cResp)
			PswOrder(1)
			If !PswSeek(cResp,.T.)
				Aadd(aMsg,{::nID,cTit,STR0009 + AllTrim(cResp) + STR0010,2}) //"O responsแvel "###" nใo existe."
				lOK := .F.
			Endif
		Endif
		If !Empty(cVisao)
			If !(RDK->(MsSeek(xFilial("RDK") + cVisao)))
				Aadd(aMsg,{::nID,cTit,STR0011 + AllTrim(cVisao) + STR0010,2}) //"A visใo "###" nใo existe."
				lOk := .F.
			Endif
		Endif
	Endif
	//Verificando o formulario
	If Empty(::cForm)
		Aadd(aMsg,{::nID,cTit,STR0012,1}) //"Nใo foi informado o formulแrio para a tarefa."
	Else
		If !(IPB->(DbSeek(xFilial("IPB") + ::cForm)))
			Aadd(aMsg,{::nID,cTit,STR0013 + AllTrim(::cForm) + STR0010,2}) //"O Formulแrio de c๓digo "###" nใo existe."
		Endif
		//Verificando a atividade de referencia
		nID := Val(::RetValProp("REFERENCIA"))
		If nID == 0
			Aadd(aMsg,{::nID,cTit,STR0014,1}) //"Nใo foi informada a atividade refer๊ncia para preenchimento do formulแrio."
		Else
			aShapes := ::oDoc:GetShapes()
			nPos := Ascan(aShapes,{|ash| ash:nID == nID})
			If nPos == 0
				Aadd(aMsg,{::nID,cTit,STR0015,2}) //"A atividade de referencia informada nใo existe."
			Else
			    If Empty(aShapes[nPos]:cForm)
					Aadd(aMsg,{::nID,cTit,STR0016,2}) //"A atividade de referencia informada nใo possui formulแrio associado."
				Endif
		    Endif
		Endif
	Endif
Return(aMsg)

Method InitProp() Class BPMShLooping
	Local cResp := ""
	Local cNome := ""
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
			cNome := STR0019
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
			cNome := STR0020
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
			cNome := STR0017 //"Visใo nใo encontrada."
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
			cNome := STR0022		//"ATIVIDADE NรO ENCONTRADA."
		Endif
		cNome := AllTrim(cNome)
	Endif
	::AltValProp("TITREFEREN",cNome,.T.)
Return

Method CarrPropAdic() Class BPMShLooping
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

Method AoAlterarProp(oGet) Class BPMShLooping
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

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShLooping
Return(Nil)

//--Icone Atividade/Looping --
Class BPMIcLooping From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcLooping
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcLooping
	Local oShape
	
	oShape := BPMShLooping():New(oDocument,::cImagem,::cShape)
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
ฑฑบPrograma  ณBPMShLoopingFLXบAutor  ณMarcello            บFecha ณ 20/03/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape atividade/Looping  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                         บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShLoopingFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
	Method Executar(oAtiv)
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShLoopingFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	::cTipo    := "01"
	::cSubTipo := "03000"
	::cTitTipo := "LOOPING"
Return

Method Executar(oAtiv) Class BPMShLoopingFlx
	Local xRet    := Nil
	Local cFuncao := ""
	Local nDias, nHoras, nMinutos, cTempoAgenda

	cFuncao := AllTrim(::RetValProp("CONDICAO"))
	xRet    := ::ExecFunc("LOOPING",cFuncao)

	if(xRet) //se for true, a condicao de loop eh valida (faca enquanto), sera feito o agendamento
		cTempoAgenda := AllTrim(::RetValProp("TEMPOAGENDA")) //DD:HH:MM:SS
		nDias := val(subs(cTempoAgenda,1,2))
		nHoras :=val(subs(cTempoAgenda,4,2))
		nMinutos := val(subs(cTempoAgenda,7,2))
		oAtiv:addSchedJob(nDias, nHoras, nMinutos)
	endif
Return(xRet)