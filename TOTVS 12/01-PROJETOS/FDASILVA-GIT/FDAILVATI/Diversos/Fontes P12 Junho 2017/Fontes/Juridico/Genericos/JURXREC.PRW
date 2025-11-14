#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURXREC
CLASS JURXREC

@author Felipe Bonvicini Conti
@since 21/03/12
@version 1.0
/*/
//-------------------------------------------------------------------

#DEFINE SERVIDOR "PNASQL2008"
#DEFINE CONTATO  " Favor entrar em contato com: Felipe Conti (felipe.conti@totvs.com.br). "

Main Function JURXREC()
Local oRec := JURXREC():New()

	oRec:Show()

Return Nil

Function __JURXREC() // Function Dummy
	ApMsgInfo( 'JURXREC -> Utilizar Classe ao inves da funcao' )
Return NIL

CLASS JURXREC

	DATA cServer
	DATA cPstEvidencia
	DATA cPasta
	//DATA cCaminhoHTML
	DATA nHdl
	DATA lRec
	DATA lCodec
	DATA CompName
	DATA lPasta
	DATA cRecord
	DATA oSysTray
	DATA oTimer
	DATA lPisca

  METHOD New() CONSTRUCTOR
  METHOD Show()
  METHOD StartRec()
  METHOD StopRec()
	METHOD AtuServer()
	METHOD ShowPlayer()
	METHOD StartSysTray()
	METHOD Browse()

ENDCLASS

Method New() Class JURXREC

	If GetVersao(.F.) == "11"
		::cServer := GetPvProfString("TopConnect", "Server", "ERROR", "appserver.ini" )
	Else
		::cServer := GetPvProfString("TopConnect", "Server", "ERROR", "totvsappserver.ini" )
	EndIf

	If Empty(::cServer)
		::cServer      := SERVIDOR
	EndIf
	::cPstEvidencia:= "evidencias"
	::cPasta       := "\\"+::cServer+"\"+::cPstEvidencia+"\"      // Colocar isso em uma parametro MV_
	//::cCaminhoHTML := "http://"+::cServer+"/"+::cPstEvidencia+"/" // Colocar isso em uma parametro MV_

	::nHdl         := 0
	::lRec         := .F.
	::lCodec       := .F.
	::CompName     := GetComputerName()
	::lPasta       := .T.
	::cRecord      := ""
	::lPisca       := .F.

	If !ExistDir(::cPasta)
		::cPasta := ""
		//Alert("A pasta " + ::cPasta + " não esta disponível!"+CRLF+CONTATO)
		::lPasta := .F.
	EndIf

Return Self

Method Show() Class JURXREC
Local lRet := .T.
Local oDlg, oPnlTot, oPnlBtn
Local oPnlAll, oNome, oBtnOK
Local oBtnStop, oBtnSair, oBmp
Local oGravando, oPasta, oBtDir, oBtnBrowse

	//oDlg := TWindow():New(0,0,0,0,"Gravar tela",,,,,,,,CLR_BLACK,CLR_WHITE,,,,,,,.T.)
	oDlg := MSDialog():New(0,0,160,348,"Gravar tela",,,,,CLR_BLACK,CLR_WHITE,,,.T.)

	oDlg:lEscClose := .F.

	oPnlTot := tPanel():New(0,0,'',oDlg,,,,,,175,80, .T., .T.)
	oPnlBtn := tPanel():New(0,0,'',oPnlTot,,,,,,0,25, .T., .T.)
	oPnlAll := tPanel():New(0,0,'',oPnlTot,,,,,,0, 0, .T., .T.)
	oPnlBtn:Align := CONTROL_ALIGN_BOTTOM
	oPnlAll:Align := CONTROL_ALIGN_ALLCLIENT

	//oPnlAll:BRCLICKED := {|| IIF( !::lRec, oPasta:Visible(oPasta:lVisible := !oPasta:lVisible), )}

	oNome	   := TJurPnlCampo():New(1,1,150,20,oPnlAll,"Nome da gravação","",{|| },{||  },PadR("", 200),/*lVisible*/,/*lEnable*/,/*cF3*/,)
	oNome:SetChange( {|| oNome:SetValue(PadR(TrataNome(oNome:Valor), 200)), .T. } )

	oPasta := TJurPnlCampo():New(22,1,150,20,oPnlAll,"Pasta","",{|| },{|| IIF(!Empty(oPasta:Valor), ::AtuServer(oPasta:Valor), ) },PadR(::cPasta, 200),/*lVisible*/,/*lEnable*/,/*cF3*/, )
	oBtDir	:= TButton():New( 32,150,"...",oDlg,{|| oPasta:SetValue(PadR(GetDir(), 200)), IIF(!Empty(oPasta:Valor), ::AtuServer(oPasta:Valor), ) },10,10,,,,.T.)

	oBmp := TBitmap():New(43,1,10,10,,"BR_VERMELHO.PNG",.T.,oPnlAll,{|| },,.F.,.F.,,,.F.,,.T.,,.F.)
	oBmp:Hide()

	oGravando := tSay():New(43,10,{|| ''},oPnlAll,,,,,,.T.,,,100,10)
	oGravando:SetText("Iniciando...")
	oGravando:Hide()

	@ 5, 4 Button oBtnOK Prompt "Gravar" Size 30, 18 Of oPnlBtn Pixel
	oBtnOK:cToolTip := "Gravar"
	oBtnOK:bAction  := {|| oGravando:SetText("Gravando..."), ;
											   IIF( ::StartRec(TrataNome(oNome:Valor)), ;
												 			Eval( {||oBtnOK:Hide(), oBtnStop:Show(), oBmp:Show(), oGravando:Show(), oNome:Disable(), oPasta:Disable()} ), ;
												 			), oPasta:Hide(), oPasta:SetValue(PadR(::cPasta, 200)), oPasta:Show()}
	oBtnOK:bWhen  := {|| !Empty(AllTrim(oNome:Valor)) }

	@ 5, 37 Button oBtnStop Prompt "Parar" Size 30, 18 Of oPnlBtn Pixel
	oBtnStop:cToolTip := "Parar"
	oBtnStop:bAction  := {|| oGravando:Hide(), oBtnStop:Hide(), oBtnOK:Show(), oBmp:Hide(), oNome:Enable(), oPasta:Enable(), ;
													 oGravando:SetText(""), ::StopRec(TrataNome(oNome:Valor)), ::lRec := .F. }
	oBtnStop:Hide()

	@ 5, 100 Button oBtnBrowse Prompt "Videos" Size 30, 18 Of oPnlBtn Pixel
	oBtnBrowse:cToolTip := "Videos"
	oBtnBrowse:bAction  := {|| IF(!::lPasta, (oPasta:SetValue(PadR(GetDir(), 200)), IIF(!Empty(oPasta:Valor), (::AtuServer(oPasta:Valor), Eval(oBtnBrowse:bAction) ), )), Self:Browse()), }

	@ 5, 140 Button oBtnSair Prompt "Sair" Size 30, 18 Of oPnlBtn Pixel
	oBtnSair:cToolTip := "Sair"
	oBtnSair:bAction  := {|| IIF(::lRec, ;
																					IIF( MsgYesNo("Deseja parar o video e sair?"), Eval(oBtnStop:bAction, oDlg:End()), ) , ;
																					oDlg:End()) }

	//::StartSysTray(oDlg, {|| oDlg:setfocus(), oBtnSair:setfocus(), Eval(oBtnOK:bAction)}, oBtnStop:bAction, oBtnSair:bAction)

	//oDlg:Activate("CENTERED") // TWindow
	oDlg:Activate(,,,.T.,{|| oBtnSair:bAction, .T.},,{||/*msgstop('iniciando…')*/} ) // TDialog

	// Somente para o TWindow
	/*If oDlg:nResult = 2 // Fechou pelo X
		Eval(oBtnSair:bAction)
	EndIf*/

	//::oSysTray:Destroy()

Return lRet

Static Function TrataNome(cNome)
Local cTexto := ""

	cTexto := Lower(AllTrim(cNome))
	cTexto := StrTran(cTexto, " ", "_")
	cTexto := StrTran(cTexto, "\", "")
	cTexto := StrTran(cTexto, "/", "")
	cTexto := StrTran(cTexto, ":", "")
	cTexto := StrTran(cTexto, "*", "")
	cTexto := StrTran(cTexto, "?", "")
	cTexto := StrTran(cTexto, '"', "")
	cTexto := StrTran(cTexto, "<", "")
	cTexto := StrTran(cTexto, ">", "")
	cTexto := StrTran(cTexto, "|", "")

Return cTexto

Method StartRec(cArquivo) Class JURXREC
Local lRet       := .F.
Local cExtencao := ".avi"

	If ::lPasta .Or. ( !Empty(::cPasta := GetDir()) .and. ::AtuServer(::cPasta))

		If LockByName("JURXREC" + ::CompName, .F., .F., /*lMayIUseDisk*/)

			If ExistRec(::cPasta+cArquivo+cExtencao)

				::nHdl := ExecInDLLOpen( "REC.DLL" )
				If ::nHdl > 0

					If !::lCodec
						//::lCodec := ExeDLLRun3( ::nHdl, 1, "" ) == 1 // DESCOBRIR PQ O "ExeDLLRun3" é TãO INSTÁVEL!!!!!
						::lCodec := .T.
					EndIf

					If ::lCodec
						ExecInDllRun( ::nHdl, 2, ::cPasta+cArquivo+cExtencao )
						lRet := CriouArquivo(::cPasta+cArquivo+cExtencao)
						If lRet
							::cRecord := ::cPasta+cArquivo+cExtencao
						EndIf
					EndIf

				Else
					MsgInfo("Não foi possível encontrar a DLL(REC.DLL) junto ao SmartClient!"+CONTATO)
				EndIF

			EndIf

		Else
			ApMsgStop( "Somente é possivel efetuar uma gravação por vez!" ) //"Esta rotina so pode ser executada apenas uma vez por usuário."
		EndIf

	EndIf

	::lRec := lRet

Return lRet

Method StopRec(cNome) Class JURXREC
Local lRet := .T.

	If ::lRec
		ExecInDllRun( ::nHdl, 3, "" )
		//SaveHTML(::cPasta, cNome)

		ExecInDLLClose(::nHdl)

		//AutoGrLog("Caminho web:"+CRLF+::cCaminhoHTML+cNome+".html"+CRLF+CRLF+"Caminho físico:"+CRLF+::cRecord)
		//MostraErro()

	EndIf

	UnLockByName("JURXREC" + ::CompName, .F., .F., /*lMayIUseDisk*/)

Return lRet

Method AtuServer(cValor) Class JURXREC
Local lRet := .T.

	//::cPasta       := "\\"+AllTrim(cValor)+"\"+::cPstEvidencia+"\"      // Colocar isso em um parametro MV_
	//::cCaminhoHTML := "http://"+AllTrim(cValor)+"/"+::cPstEvidencia+"/" // Colocar isso em um parametro MV_

	::cPasta := AllTrim(cValor)

	If SUBSTRING(Self:cPasta,Len(Self:cPasta),1) != "\"
		::cPasta += "\"
	EndIf

	If ExistDir(::cPasta)
		::lPasta := .T.
	Else
		ApMsgStop( "A pasta " + ::cPasta + " não esta disponível!"+CRLF+CONTATO)
		::lPasta := .F.
		lRet := .F.
	EndIf

Return lRet

Method ShowPlayer(cRec) Class JURXREC
Local nLeft   := 1
local nTopBtn := 202
local showBar := .F.
local isMute  := .F.
local nVolume := 70
Local oDlg

Default cRec := ::cRecord

	DEFINE MSDIALOG oDlg TITLE "Gravar tela" FROM 0,0 TO 424,510 PIXEL

	oMedia := TMediaPlayer():New( 1, 1, 255, 200, oDlg, cRec, nVolume, showBar )

	//TButton():New( nTopBtn, nLeft, "Open", oDlg,{|| oMedia:openFile( FWInputBox("Escolha o arquivo", "\\PNASQL2008\evidencias\") ) },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	TButton():New( nTopBtn, nLeft, "Play", oDlg,{|| oMedia:play() },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	TButton():New( nTopBtn, nLeft+=28, "Pause", oDlg,{|| oMedia:pause() },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	TButton():New( nTopBtn, nLeft+=28, "Stop", oDlg,{|| oMedia:stop() },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
//	TButton():New( nTopBtn, nLeft+=28, "SetVolume", oDlg,{|| oMedia:setVolume( Val( FWInputBox("Escolha a altura do volume [0-100]", cValToChar(oMedia:nVolume)) ) ) },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
//	TButton():New( nTopBtn, nLeft+=28, "GetVolume", oDlg,{|| MsgAlert( oMedia:nVolume ) },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	TButton():New( nTopBtn, nLeft+=28, "Mostrar barra", oDlg,{|| showBar:=!showBar, oMedia:setShowBar( showBar ) },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	TButton():New( nTopBtn, nLeft+=56, "Sair", oDlg,{|| oMedia:stop(), oDlg:End() },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
//	TButton():New( nTopBtn, nLeft+=28, "nPlayCount", oDlg,{|| oMedia:nPlayCount := ( Val( FWInputBox("Escolha o numero de repetições", cValToChar(oMedia:nPlayCount)) ) ) },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )
//	TButton():New( nTopBtn, nLeft+=28, "SetMute", oDlg,{|| isMute:=!isMute, oMedia:setMute( isMute ) },28,010,,,.F.,.T.,.F.,,.F.,,,.F. )

	 ACTIVATE MSDIALOG oDlg CENTERED

Return

METHOD StartSysTray(oDlg, bStart, bStop, bExit) Class JURXREC
Local lRet      := .T.
//Local aListCons := GetResArray("*.png")
Local oTMenu, oTItem1, oTItem2, oTItem3, bMsg

	::oSysTray := tSystemTray():New(oDlg , "TOTVS.PNG" )
	::oSysTray:cToolTip := "JURXREC"

	::oTimer := TTimer():New(100, {|| IIF(::lPisca, ::oSysTray:setIcon("BR_VERMELHO.PNG"), ::oSysTray:setIcon("16.PNG")), ::lPisca := !::lPisca}, oDlg )

	// 0 = NoIcon, 1 = Information, 2 = Warning, 3 = Critical
	bMsg := {|| ::oSysTray:setIcon("BR_VERMELHO.PNG"), ::oSysTray:showMessage("Gravando..." , ::cRecord , 1 , 2000, {|| /*Ação*/} ) }

	oTMenu  := TMenu():New(0,0,0,0,.T.,,oDlg)
	oTItem1 := TMenuItem():New(oDlg,'Gravar',,,,{|| Eval(bStart), Eval(bMsg), ::oTimer:Activate(), oDlg:Activate("ICONIZED")},,"BR_VERMELHO",,,,,,,.T.)
	oTItem2 := TMenuItem():New(oDlg,'Parar',,,,{|| Eval(bStop), ::oTimer:DeActivate(), ::oSysTray:setIcon("TOTVS.PNG"), oDlg:Activate("CENTERED")},,/*'AVGLBPAR1'*/,,,,,,,.T.)
	oTItem3 := TMenuItem():New(oDlg,'Sair',,,,bExit,,/*'AVGLBPAR1'*/,,,,,,,.T.)
	oTMenu:Add(oTItem1)
	oTMenu:Add(oTItem2)
	oTMenu:Add(oTItem3)

	::oSysTray:setMenu(oTMenu)

Return lRet

METHOD Browse() Class JURXREC
Local lRet := .T.
Local oBrowse
Local aDirAVI := Directory( ::cPasta + "*.avi", Nil, Nil, .T. )

	ASORT(aDirAVI, , , { | x,y | DtoS(x[3])+x[4] > DtoS(y[3])+y[4] } ) // Ordenado por data e Hora

	DEFINE DIALOG oDlg TITLE "Videos" FROM 180,180 TO 550,700 PIXEL

		oBrowse := TCBrowse():New( 01 , 01, 260, 165, , {'Arquivo','Data','Hora', 'Tamanho'},{100,50,50,50},oDlg,,,,,{|| },,,,,,,.F.,,.T.,,.F.,,, )
	  oBrowse:SetArray(aDirAVI)
	  If !Empty(aDirAVI)
	  	oBrowse:bLine := {||{ aDirAVI[oBrowse:nAt,1], aDirAVI[oBrowse:nAt,3], aDirAVI[oBrowse:nAt,4], Transform(aDirAVI[oBrowse:nAt,2], '99999999') } }
	  EndIf
		oBrowse:bLDblClick   := {|| ::ShowPlayer(::cPasta+aDirAVI[oBrowse:nAt,1]) }

	  TButton():New( 172, 002, "Assitir", oDlg,{|| IF(!Empty(aDirAVI), ::ShowPlayer(::cPasta+aDirAVI[oBrowse:nAt,1]), ) },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	  TButton():New( 172, 050, "Abrir pasta", oDlg,{|| nRet := ShellExecute( 'open', "" , '', ::cPasta, 1 ) },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	  TButton():New( 172, 152, "Sair", oDlg,{|| oDlg:End() },40,010,,,.F.,.T.,.F.,,.F.,,,.F.)

	ACTIVATE DIALOG oDlg CENTERED

Return lRet

// -------------------- Functions --------------------
/*
Static Function SaveHTML(cPasta, cNome)
Local lRet		:= .T.
Local nHdl

Default cNome := ""

	nHdl := FCreate( Alltrim(cPasta)+Alltrim(cNome) + '.html' )
	If nHdl < 0
		ApMsgStop( 'Não foi possível criar o arquivo html!', 'ATENÇÃO' )
		lRet := .F.
	EndIf

	If lRet
		GrvLinha(nHdl, '<html> ')
		GrvLinha(nHdl, '	<body> ')
		GrvLinha(nHdl, '		<p><B>'+cNome+'</B></p> ')
		GrvLinha(nHdl, '		<object type="video/x-ms-wmv" data="'+cNome+'.avi"> ')
		GrvLinha(nHdl, '		  <param name="src" value="'+cNome+'.avi"/> ')
		GrvLinha(nHdl, '		  <param name="autoplay" value="true"> ')
		GrvLinha(nHdl, '		  <param name="autostart" value="1"/> ')
		GrvLinha(nHdl, '		  <param name="controller" value="true"/> ')
		GrvLinha(nHdl, '		</object> ')
		GrvLinha(nHdl, '	</body> ')
		GrvLinha(nHdl, '</html> ')

		FClose(nHdl)
  EndIf

Return lRet

Static Function GrvLinha( nHdl, cLinha )
Local nTam := 0

	cLinha := RTrim( cLinha )
	cLinha += CRLF

	nTam   := Len( cLinha )

	If FWrite( nHdl, cLinha, nTam ) <> nTam
		ApMsgStop( 'Erro na gravação da linha do arquivo!', 'ATENÇÃO')
	EndIf

Return NIL
*/
Static Function ExistRec(cCaminho)
Local lRet := .T.

	If File(cCaminho)// .Or. File(cCaminho+".html")
		lRet := MsgYesNo("Este nome de gravação já existe! Deseja sobrescrever?")
	EndIF

Return lRet

Static Function CriouArquivo(cCaminhoALL)
Local lRet := .F.
Local nI

	for nI := 0 to 40
		IF File(cCaminhoALL)
			lRet := .T.
			Exit
		EndIF
		Sleep(500)
	Next

Return lRet

Static Function GetDir()
Return cGetFile( "*.avi" , "Vides (AVI)", 1, "C:\", .F., nOR( GETF_LOCALHARD, GETF_RETDIRECTORY ),.T., .T. )