#INCLUDE "protheus.ch"
#INCLUDE "BPMCTRLOBJ.CH"

Function BPMObjetos(lSemCtrls)
	Local oObj
	Local aRet  := {}
	Local aObjs := {}
	
	Default lSemCtrls := .T.
	
	//Formularios
	oObj := BPMCtrlForms():New()
	If lSemCtrls .Or. !Empty(oObj:cValor)
		Aadd(aObjs,oObj)
	Endif
	//Desenho de fluxos
	oObj := BPMCtrlFluxo():New()
	If lSemCtrls .Or. !Empty(oObj:cValor)
		Aadd(aObjs,oObj)
	Endif
	//Execucao de processos
	oObj := BPMCtrlExec():New()
	If lSemCtrls .Or. !Empty(oObj:cValor)
		Aadd(aObjs,oObj)
	Endif
	//Consulta a pendencias
	oObj := BPMCtrlCPend():New()
	If lSemCtrls .Or. !Empty(oObj:cValor)
		Aadd(aObjs,oObj)
	Endif
	//Consulta a estatistica
	oObj := BPMCtrlCEstat():New()
	If lSemCtrls .Or. !Empty(oObj:cValor)
		Aadd(aObjs,oObj)
	Endif
	/**/
	aRet := Aclone(Asort(aObjs,,,{|x,y| Upper(x:cID) < Upper(y:cID)}))
Return(aClone(aRet))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMCtrlObjºAutor  ³Marcello            ºFecha ³ 29/06/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Classe para manutencao dos controles sobre os objetos do    º±±
±±º          ³BPM.                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Permissoes                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMCtrlObj
	Data cID
	Data cDesc
	Data cValor
	Data cVlrInicial
	Data cProced
	Data nRegIPM
	
	Method New() Constructor
	Method Free()
	Method InicObj()
	Method RetCtrlObj()
	Method RetObjTitulo()
	Method ExcCtrlObj()
	Method AltCtrlObj()
	Method VisCtrlObj()
	Method ListaObjs()
	Method RegInicial()
	Method TelValor(lLeitura)
	Method TrataErro(e)
EndClass
/**/
Method New() Class BPMCtrlObj
	::InicObj()
Return
/**/
Method Free() Class BPMCtrlObj
	::cID         := Nil
	::cDesc       := Nil
	::cValor      := Nil
	::cVlrInicial := Nil
	::cProced     := Nil
	::nRegIPM     := Nil
Return
/**/
Method InicObj() Class BPMCtrlObj
	::cID         := ""
	::cDesc       := ""
	::cProced     := ""
	::cValor      := ""
	::cVlrInicial := ""
	::nRegIPM     := 0
Return
/**/
Method RetCtrlObj() Class BPMCtrlObj
	Local cRet
	
	cRet := If(Empty(::cValor),::cVlrInicial,::cValor)
Return(cRet)
/**/
Method RetObjTitulo() Class BPMCtrlObj
Return(::cDesc)
/**/
Method TrataErro(e) Class BPMCtrlObj
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		MsgStop(STR0001 + AllTrim(Str(nErro)) + " - " + AllTrim(e:description)) //"Ocorreu um erro durante a alteração do arquivo de controles: "
		Break
	Endif
Return
/**/
Method VisCtrlObj() Class BPMCtrlObj
	Local lOk := .F.
	
	IPM->(DbGoto(::nRegIPM))
	If !(IPM->(Eof()))
		::cID    := IPM->IPM_ID
		::cDesc  := IPM->IPM_DESC
		::cValor := AllTrim(IPM->IPM_VALOR)
		::TelValor(.T.)
		lOk := .T.
	Else
		MsgAlert(STR0002,STR0003) //"Não existe o registro para visualização."###"BPM - Controles"
		lOk := .F.
	Endif
Return(lOk)
/**/
Method ExcCtrlObj() Class BPMCtrlObj
	Local aArea := {}
	Local aIPN  := {}
	Local lOk   := .F.
	Local bErro := {|| }

	bErro := ErrorBlock({|e| ::TrataErro(e)})
	Begin Sequence
		If ::nRegIPM <> 0
			If IPM->(Recno()) <> ::nRegIPM
				IPM->(DbGoto(::nRegIPM))
			Endif
			If IPM->(Eof())
				MsgAlert(STR0004,STR0003) //"Não existe o registro para exclusão."###"BPM - Controles"
				lOk := .F.
			Else
				aIPN := GetArea()
				IPN->(DbSetOrder(3))
				If IPN->(DbSeek(xFilial("IPN") + IPM->IPM_ID))
					MsgStop(STR0005,STR0003) //"Este controle não pode ser apagado, pois foi utilizado para definir acessos para usuários."
					lOk := .F.
				Else
					If MsgYesNo(STR0006 + '"' + IPM->IPM_ID + " - " + AllTrim(IPM->IPM_DESC) + '"',STR0003) //'Confirma a exclusão do controle "'
						If IPM->(RecLock("IPM",.F.))
							IPM->(DbDelete())
							IPM->(MsUnLock())
							IPM->(DbCommit())
							::nRegIPM := 0
							::cValor  := ""
							lOk := .T.
						Endif
					Endif
				Endif
			Endif
		Endif
	End Sequence
	ErrorBlock(bErro)
Return(lOk)
/**/
Method AltCtrlObj() Class BPMCtrlObj
	Local aArea := {}
	Local lOk   := .T.
	Local bErro := {|| }
	
	lOk   := .T.
	bErro := ErrorBlock({|e| ::TrataErro(e)})
	aArea := GetArea()
	Begin Sequence
		If ::nRegIPM > 0
			If IPM->(Recno()) <> ::nRegIPM
				IPM->(DbGoto(::nRegIPM))
			Endif
			If IPM->(Eof())
				MsgAlert(STR0007,STR0003) //"Não existe o registro para alteração."
				lOk := .F.
			Else
				lOk := 	RecLock("IPM",.F.)
			Endif
		Endif

		If lOk
			lOk := ::TelValor(.T.)
			If lOk
				If Empty(::cValor)
					lOk := ::ExcCtrlObj()
				Else
					lOk := .F.
					If ::nRegIPM == 0
						RecLock("IPM",.T.)
						Replace IPM->IPM_FILIAL		With xFilial("IPM")
						Replace IPM->IPM_ID 		With ::cID
					Endif
					Replace IPM->IPM_DESC	With ::cDesc
					Replace IPM->IPM_VALOR	With ::cValor
					IPM->(MsUnLock())
					IPM->(DbCommit())
					::nRegIPM := IPM->(Recno())
					lOk := .T.
				Endif
			Endif
			If !lOk
				If ::nRegIPM > 0
					::cDesc  := Alltrim(IPM->IPM_DESC)
					::cValor := Alltrim(IPM->IPM_VALOR)
				Endif
			Endif
		Endif
	End Sequence
	ErrorBlock(bErro)
	RestArea(aArea)
Return(lOk)
/**/
Method TelValor(lLeitura) Class BPMCtrlObj
	Local oDlg
	Local oPnl
	Local oBarBtn
	Local oBtnCan
	Local oBtnOk
	Local oBrw
	Local oID
	Local oDesc
	Local oFtArial8b
	Local oChk
	Local oNChk
	Local oCtrls
	Local M->IPM_ID    := ""
	Local M->IPM_DESC  := ""
	Local M->IPM_VALOR := ""
	Local cVlr         := ""
	Local nG           := 0
	Local nPos         := 0
	Local lOk          := .F.
	Local aCtrl        := {}
	Local aValor       := {}
	
	Default lLeitura := .T.
	
	M->IPM_ID   := ::cID
	M->IPM_DESC := ::cDesc
	oCtrls := BPMCtrls():New()
	aCtrl  := oCtrls:RetCtrls("DES")
	For nG := 1 To Len(aCtrl)
		Aadd(aValor,{.F.,aCtrl[nG],""})
	Next
	aCtrl := oCtrls:RetCtrls("COD")
	For nG := 1 To Len(aCtrl)
		aValor[nG,3] := aCtrl[nG]
	Next
	For nG := 1 To Len(::cValor)
		cVlr := Substr(::cValor,nG,1)
		nPos := Ascan(aValor,{|aVlr| aVlr[3] == cVlr})
		aValor[nPos,1] := (nPos > 0)
	Next	
	oFtArial8b := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
	oChk    := LoadBitmap(GetResources(),"wfchk")
	oNChk   := LoadBitmap(GetResources(),"wfunchk")
	lOk :=.F.
	oDlg := TDialog():New(0,0,400,300,STR0003,,,,,,,,,.T.,,,,400,300)
		oPnl := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
			oPnl:Align := CONTROL_ALIGN_TOP
			oPnl:nHeight := 55
			TSay():New(02,02,{|| RetTitle("IPM_ID")},oPnl,,,,,,.T.,,,30,10,,,,,,)
			oID := TGet():New(02,32,{|u| If(PCount()>0,M->IPM_ID:=u,M->IPM_ID)},oPnl,20,08,PesqPict("IPM","IPM_ID"),,,,oFtArial8B,,,.T.,,,{|| .F.},,,,,,,("M->IPM_ID"))
			TSay():New(15,02,{|| RetTitle("IPM_DESC")},oPnl,,,,,,.T.,,,130,10,,,,,,)
			oDesc := TGet():New(15,32,{|u| If(PCount()>0,M->IPM_DESC:=u,M->IPM_DESC)},oPnl,170,08,PesqPict("IPM","IPM_DESC"),,,,oFtArial8B,,,.T.,,,{|| !lLeitura},,,,,,,("M->IPM_DESC"))
		oBrw := TWBrowse():New(0,0,100,100,,{" ",STR0008},,oDlg,,,,,,,,,,,,,,.T.,,,,.T.,) //"Descrição"
			oBrw:Align := CONTROL_ALIGN_ALLCLIENT
			oBrw:lAutoEdit      := .F.
			oBrw:lReadOnly      := .F.
			oBrw:SetArray(aValor)
			oBrw:bLine := {|| {If(aValor[oBrw:nAt,1],oChk,oNChk),aValor[oBrw:nAt,2]}}
			oBrw:bLDblClick := If(lLeitura,{|| },{|| aValor[oBrw:nAt,1] := !aValor[oBrw:nAt,1]})
		oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
			oBarBtn:Align := CONTROL_ALIGN_BOTTOM
			oBarBtn:nHeight := 25
			If lLeitura
				oBtnCan:= TButton():New(03,02,STR0009 ,oBarBtn,{||lOk := .F.,oDlg:End()},30,08,,,,.T.,,,,,,) //"Fechar"
			Else
				oBtnOK := TButton():New(03,02,STR0010,oBarBtn,{||lOk := .T.,oDlg:End()},30,08,,,,.T.,,,,,,) //"Atualizar"
					oBtnOk:cToolTip := STR0011 //"Atualiza os controles para o objeto."
				oBtnCan:= TButton():New(03,37,STR0012 ,oBarBtn,{||lOk := .F.,oDlg:End()},30,08,,,,.T.,,,,,,) //"Cancelar"
					oBtnCan:cToolTip := STR0013 //"Restaura os valores anteriores."
			Endif
	oDlg:Activate(,,,.T.)
	If lOk
		::cID    := M->IPM_ID
		::cDesc  := M->IPM_DESC
		::cValor := ""
		For nG := 1 To Len(aValor)
			If aValor[nG,1]
				::cValor += aValor[nG,3]
			Endif
		Next
	Endif
	oFtArial8B := Nil
	oCtrls:New()
Return(lOk)
/**/
Method ListaObjs() Class BPMCtrlObj
	Local cQuery    := ""
	Local cAliasIPM := ""
	Local aArea     := {}
	Local aRet      := {}

	aArea := GetArea()
	cQuery := "select IPM_ID,IPM_DESC,R_E_C_N_O_ as REGISTRO from " + RetSqlName("IPM")
	cQuery += " where IPM_FILIAL = '" + xFilial("IPM") + "'"
	cQuery += " and D_E_L_E_T_=''"
	cQuery += " order by IPM_ID"
	cAliasIPM := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPM,.F.,.T.)
	DbSelectArea(cAliasIPM)
	While !((cAliasIPM)->(Eof()))
		Aadd(aRet,{(cAliasIPM)->IPM_ID,(cAliasIPM)->IPM_DESC,(cAliasIPM)->REGISTRO})
		(cAliasIPM)->(DbSkip())
	Enddo
	DbSelectArea(cAliasIPM)
	DbCloseArea()
	RestArea(aArea)
Return(Aclone(aRet))
/**/
Method RegInicial() Class BPMCtrlObj
	Local lRet    := .F.
	Local aArea   := {}
	Local bErro   := {|| }

	If ::nRegIPM == 0
		aArea := GetArea()
		bErro := ErrorBlock({|e| ::TrataErro(e)})
		Begin Sequence
			RecLock("IPM",.T.)
			Replace IPM->IPM_FILIAL		With xFilial("IPM")
			Replace IPM->IPM_ID			With ::cID
			Replace IPM->IPM_DESC		With ::cDesc
			Replace IPM->IPM_VALOR		With ::cVlrInicial
			IPM->(MsUnLock())
			IPM->(DbCommit())
			::cValor  := ::cVlrInicial
			::nRegIPM := IPM->(Recno())
			lRet := .T.
		End Sequence
		ErrorBlock(bErro)
		RestArea(aArea)
	Endif
Return lRet