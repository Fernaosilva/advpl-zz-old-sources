#INCLUDE "BPMMENSAGEM.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShMensagemบAutor  ณMarcello            บFecha ณ 28/03/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                  บฑฑ
ฑฑบ          ณEvento/Intermediario/Mensagem                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                              บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShMensagem From BPMShape
	Method New(oDocument,cImagem,cShape)
	Method DefBtn(oBarBtn)
	Method SelecUsr()
	Method VerShape()
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShMensagem
:New(oDocument,cImagem,cShape)

	::cTipo    := "02"
	::cSubTipo := "02001"
	::cTitTipo := "MENSAGEM"
Return

Method DefBtn(oBarBtn) Class BPMShMensagem
	Local oBtn
	
	oBtn := TButton():New(01,01,STR0001,oBarBtn,{||::SelecUsr()},30,10,,,,.T.,,,,,,) //"Usuแrios"
	oBtn:Align := CONTROL_ALIGN_LEFT
	oBtn:cToolTip := STR0002 //"Exibe lista com os usuแrios do sistema para sele็ใo dos destinatแrios."
Return(Nil)

Method SelecUsr() Class BPMShMensagem
	Local oDlg
	Local oBrwUsr
	Local oOk
	Local oNok
	Local oBarBtn
	Local oBtnOK
	Local oBtnCan
	Local aUsuar  := {}
	Local aBrwUsr := {}
	Local aDest   := {}
	Local cDest   := ""
	Local nG      := 0
	Local nPos    := 0
	Local lOk     := .T.
	
	cDest := AllTrim(::RetValProp("DESTINAT"))
	aDest := {}
	While !Empty(cDest)
		nPos := At(";",cDest)
		If nPos == 0
			nPos := Len(cDest) + 1
		Endif
		Aadd(aDest,AllTrim(Substr(cDest,1,nPos-1)))
		cDest := AllTrim(Substr(cDest,nPos+1))
	Enddo
	aUsuar := AllUsers()
	For nG := 1 To Len(aUsuar)
		cDest := Alltrim(aUsuar[nG,1,14])
		nPos := Ascan(aDest,cDest)
		lOk := (nPos > 0)
		Aadd(aBrwUsr,{lOK,aUsuar[nG,1,1],aUsuar[nG,1,2],cDest,nPos})
	Next
	oOk	 := LoadBitmap(GetResources(),"LBOK")
	oNOk := LoadBitmap(GetResources(),"LBNO")
	lOk  := .F.
	oDlg:=TDialog():New(00,00,400,400,STR0003,,,,,,RGB(166,202,240),,Self,.T.,,,,350,300) //"Usuแrios do Sistema"
		oBrwUsr := TWBrowse():New(0,0,100,100,,{" ",STR0004,STR0005},,oDlg,"",,,,,,,,,,,,"",.T.,,,,.T.,) //"C๓digo"###"Nome"
		oBrwUsr:Align := CONTROL_ALIGN_ALLCLIENT
		oBrwUsr:SetArray(aBrwUsr)
		oBrwUsr:bLine := {|| {If(aBrwUsr[oBrwUsr:nAt,1],oOk,oNok),aBrwUsr[oBrwUsr:nAt,2],aBrwUsr[oBrwUsr:nAt,3]}}
		oBrwUsr:blDblClick := {|| aBrwUsr[oBrwUsr:nAt,1] := !aBrwUsr[oBrwUsr:nAt,1]}
		oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(206,206,206),5,15,.F.,.F.)
		oBarBtn:Align := CONTROL_ALIGN_BOTTOM
		oBarBtn:nHeight := 20
		oBtnOK := TButton():New(01,01,STR0006,oBarBtn,{||lOk := .T.,oDlg:End()},30,10,,,,.T.,,,,,,) //"Confirmar"
		oBtnOk:Align := CONTROL_ALIGN_LEFT
		oBtnOk:cToolTip := STR0007 //"Atualiza os endere็os dos destinatแrios."
		oBtnCan:= TButton():New(01,01,STR0008,oBarBtn,{||lOk := .F.,oDlg:End()},30,10,,,,.T.,,,,,,) //"Cancelar"
		oBtnCan:Align := CONTROL_ALIGN_LEFT
		oBtnCan:cToolTip := STR0009 //"Mant้m os atuais destinatแrios."
	oDlg:Activate(,,,.T.)
	If lOK
		For nG := 1 To Len(aBrwUsr)
			If aBrwUsr[nG,1]
				If aBrwUsr[nG,5] == 0
					Aadd(aDest,aBrwUsr[nG,4])
				Endif
			Else
				If aBrwUsr[nG,5] > 0
					Adel(aDest,aBrwUsr[nG,5])
					Asize(aDest,Len(aDest)-1)
				Endif
			Endif
		Next
		cDest := ""
		For nG := 1 To Len(aDest)
			If !Empty(aDest[nG])
				If !Empty(cDest)
					cDest += "; "
				Endif
				cDest += aDest[nG]
			Endif
		Next
		If !Empty(cDest)
			cDest += "; "
		Endif
		::AltValProp("DESTINAT",cDest,.F.)
	Endif
Return(Nil)

Method VerShape() Class BPMShMensagem
	Local aMsg  := {}
	Local cDest  := ""
	Local cVisao := ""
	
	cTit := AllTrim(::cText)
	If Empty(cTit)
		cTit := AllTrim(::cTitTipo)
	Endif
	cDest  := ::RetValProp("DESTINAT")
	cVisao := ::RetValProp("VISAO")
	If Empty(cVisao) .And. Empty(cDest)
		Aadd(aMsg,{::nID,cTit,STR0010,2}) //"Nใo existem destinatแrios para a mensagem."
	Else
		If !Empty(cVisao)
			If !(RDK->(DbSeek(xFilial("RDK") + cVisao)))
				Aadd(aMsg,{::nID,cTit,STR0011 + AllTrim(cVisao) + STR0012,2}) //"A visใo "###" nใo existe."
			Endif
		Endif
	Endif
Return(aMsg)

//--Icone Atividade/Tarefa --
Class BPMIcMensagem From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcMensagem
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcMensagem
	Local oShape
	
	oShape := BPMShMensagem():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShMensagemFLXบAutor  ณMarcello            บFecha ณ 28/03/2007  บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                     บฑฑ
ฑฑบ          ณEvento/Intermediario/Mensagem                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShMensagemFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
	Method Executar(oAtiv)
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShMensagemFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	::cTipo    := "02"
	::cSubTipo := "02001"
	::cTitTipo := "MENSAGEM"
Return

Method Executar(oAtiv) Class BPMShMensagemFlx
	Local aAnexos   := {}
	Local aDest     := {}
	Local aArea     := {}
	Local cVisao    := ""
	Local cTitulo   := ""
	Local cMsg      := ""
	Local cCodEnt   := ""
	Local cQuery    := ""
	Local cAliasACB := ""
	Local cDestinat := ""
	Local nPos      := 0
	
	If oAtiv <> Nil
		aArea := GetArea()
		cVisao  := ::RetValProp("VISAO")
		cTitulo := AllTrim(::RetValProp("TITULOMSG"))
		cMsg    := AllTrim(::RetValProp("MENSAGEM"))
		//Buscando os arquivos anexos
		cCodEnt := xFilial("IP5") + ::cProc + ::cVersao + StrZero(::nID,TamSX3("IP5_ATIVID")[1])
		cQuery := "select ACB_OBJETO,ACB_CODOBJ,AC9_CODOBJ from " + RetSQLName("ACB") + " ACB," + RetSQLName("AC9") + " AC9"
		cQuery += " where  ACB_CODOBJ=AC9_CODOBJ"
		cQuery += " and ACB.D_E_L_E_T_=''"
		cQuery += " and AC9.D_E_L_E_T_=''"
		cQuery += " and AC9_CODENT='" + cCodEnt + "'"
		cQuery := ChangeQuery(cQuery)
		cAliasACB := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasACB,.F.,.T.)
		While (cAliasACB)->(!Eof())
			Aadd(aAnexos,(cAliasACB)->ACB_OBJETO)
			(cAliasACB)->(DbSkip())
		Enddo
		DbSelectArea(cAliasACB)
		DbCloseArea()
		RestArea(aArea)
		//Buscando os destinatarios
		cDestinat := AllTrim(::RetValProp("DESTINAT"))
		While !Empty(cDestinat)
			nPos := At(";",cDestinat)
			If nPos == 0
				nPos := Len(cDestinat) + 1
			Endif
			Aadd(aDest,AllTrim(Substr(cDestinat,1,nPos-1)))
			cDestinat := AllTrim(Substr(cDestinat,nPos+1))
		Enddo
		//Executando o metodo do engine para envio de mensagens
		oAtiv:SendMail(aDest,cVisao,cTitulo,cMsg,aAnexos)
	Endif
Return(.T.)