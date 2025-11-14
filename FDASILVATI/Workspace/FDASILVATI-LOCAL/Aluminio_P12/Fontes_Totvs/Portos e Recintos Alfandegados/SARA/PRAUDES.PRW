#INCLUDE "PROTHEUS.CH"

/*
{Protheus.doc} PRAUDES
Programa para mostrar as funções de update em um grid dinamicamente
sdf
@sample
PRAUDES()
 
@author Octávio Augusto Felippe de Macedo
@since 11/11/2011
@version 1.0
*/

User Function PRAUDES()
	Local aMarcadas
	Local aSay      := {}
	Local aButton   := {}
	Local cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
	Local cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
	Local cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
	Local cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um"
	Local cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
	Local cDesc5    := "ocorra eventuais falhas, esse backup seja ser restaurado."
	Local lOk       := .F.
	Local aRecnoSM0 := {}
	Local lOpen     := .F.
	Local nI        := 0
	Local cEmp      := ""
	Local cFil      := ""
	Local nVer
	Local aFolder   := {}
	Local cVers

	Private aVer    := {;
						{"11I", "Inovação", .F.};
					   } //Array que indica as versões que devem ser buscadas, pode ser retirado ou acrescentado novas versões para carregar automaticamente.

	Private aVerFold  := {}
	Private oFolder

	Private oMainWnd := NIL
	Private lButOk   := .F.
	Private oFootAtu, oFootDes

	// Mensagens de Tela Inicial
	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )
	aAdd( aSay, cDesc4 )
	aAdd( aSay, cDesc5 )

	// Botoes Tela Inicial
	aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
	aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

	FormBatch(cTitulo, aSay, aButton )

	If !lOk
		Final("Atualização não realizada.")
	EndIf

	aMarcadas := EscEmpresa()

	If !Empty(aMarcadas)

		If ( lOpen := MyOpenSm0(.T.) )

			dbSelectArea( "SM0" )
			dbGoTop()

			While !SM0->( EOF() )
				// So adiciona no aRecnoSM0 se a empresa for diferente
				If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
				   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
					aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
				EndIf
				SM0->( dbSkip() )
			End

			SM0->( dbCloseArea() )

			If lOpen

				For nI := 1 To Len( aRecnoSM0 )

					aFolder  := {}
					aVerFold := {}

					If !( lOpen := MyOpenSm0(.F.) )
						MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
						Exit
					EndIf

					SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

					cEmp := SM0->M0_CODIGO
					cFil := SM0->M0_CODFIL

					RpcSetType( 3 )
					If RpcSetEnv(cEmp, cFil)

					    If !PRAUDESVER()

							dbCloseAll()

							RpcClearEnv()

							U_PRA11530(cEmp, cFil, .F.)

							RpcSetType( 3 )
							RpcSetEnv( cEmp, cFil )

							PRAUDESDAT()

						EndIf

						cMarca := GetMark()

						aMKB := {{"OK"   , "C", 2 , 0}, ;
								 {"FUN"  , "C", 10, 0}, ;
								 {"EXEC" , "D", 8 , 0}, ;
								 {"MEMO" , "C", 5 , 0}, ;
								 {"USU"  , "C", 63, 0}, ;
								 {"CLR"  , "C", 1 , 0}, ;
								 {"VER"  , "C", 3 , 0}, ;
								 {"CHECK", "L", 1 , 0}}

						aCpMKB := {{"OK"  , NIL, ""          , ""  }, ;
								   {"FUN" , NIL, "Função"    , "@!"}, ;
								   {"EXEC", NIL, "Executada?", "@" }, ;
								   {"MEMO", NIL, "Descrição" , ""  }, ;
								   {"USU" , NIL, "Usuário "  , "@" }}

						For nVer := 1 To Len(aVer)

							If FindFunction("U_PRA"+aVer[nVer,1]+"00")

								AAdd(aFolder, aVer[nVer,2])
								AAdd(aVerFold, aVer[nVer,1])

								&("cAli"+aVer[nVer,1]) := GFECriaTab({aMKB,{"FUN"}})

								(&("cAli"+aVer[nVer,1]))->( dbGoTop() )

							EndIf

						Next nVer

						Define MSDialog oDlg Title "Funções de Manutenção" From 0, 0 To 270, 450 Pixel

							oPanel1 := tPanel():New(0,0,, oDlg,,,,,,31,15,.F.,.F.)
							oPanel1:Align := CONTROL_ALIGN_TOP

						    TSay():New(4, 65,{||"Atualização da Empresa : " + SM0->M0_CODIGO},oPanel1,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,200,20)

							oPanel2 := tPanel():New(0,0,, oDlg,,,,,,31,15,.F.,.F.)
							oPanel2:Align := CONTROL_ALIGN_ALLCLIENT

							oFolder := TFolder():New(0, 0, aFolder, aFolder, oPanel2,,,, .T., , 492, 222)
							oFolder:bChange := {|| }
							oFolder:Align := CONTROL_ALIGN_ALLCLIENT

							oPanel5 := tPanel():New(0,0,,oDlg,,,,,,31,15,.F.,.F.)
							oPanel5:Align := CONTROL_ALIGN_BOTTOM

							oFootAtu := TSay():New(4, 5,{|| "Todos os compatibilizadores foram aplicados." },oPanel5,,TFont():New('Arial',,-10,,.F.),,,,.T.,CLR_BLUE,CLR_WHITE,140,20)
							oFootDes := TSay():New(4, 5,{|| "Há compatibilizadores não executados!" },oPanel5,,TFont():New('Arial',,-10,,.T.),,,,.T.,CLR_RED,CLR_WHITE,140,20)
							oFootAtu:Show()
							oFootDes:Hide()
							oBtn  := tButton():New(3,185,"Fechar"  ,oPanel5,{|| oDlg:End()},30,10,,,,.T.)
						   	oBtn  := tButton():New(3,145,"Executar",oPanel5,{|| IIf(GFEMANOK(SM0->M0_CODIGO, SM0->M0_CODFIL), oDlg:End(), Nil)},30,10,,,,.T.)

							For nVer := 1 To Len(aVerFold)

								cVers := aVerFold[nVer]

								&("cDe"+cVers) := "U_PRA" + cVers + "00"
								&("cAte"+cVers) := Space(10)

								oPanel3 := tPanel():New(0,0,, oFolder:aDialogs[nVer],,,,,,31,15,.F.,.F.)
								oPanel3:Align := CONTROL_ALIGN_TOP

								TSay():New(4, 2,{||"De"},oPanel3,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,50,20)
								&('TGet():New(3, 13,{|u| If(PCount()>0,cDe'+cVers+':=u,cDe'+cVers+')},oPanel3,40,8,"@! U_PRA' + cVers + 'XX",,,,,,,.T.,,,{|| .T.},,,,,,,cDe'+cVers+')')

								TSay():New(4, 56,{||"Até"},oPanel3,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,50,20)
								&('TGet():New(3, 69,{|u| If(PCount()>0,cAte'+cVers+':=u,cAte'+cVers+')},oPanel3,40,8,"@! U_PRA' + cVers + 'XX",,,,,,,.T.,,,{|| .T.},,,,,,,cAte'+cVers+')')

							    &('TBtnBmp2():New(6, 228, 20, 20, "CHECKED"  , "CHECKED"  ,,,{|| TABLESEL(1, "' + cVers + '")}, oPanel3, "Selecionar"   ,, .T.)')
							    &('TBtnBmp2():New(6, 253, 20, 20, "UNCHECKED", "UNCHECKED",,,{|| TABLESEL(2, "' + cVers + '")}, oPanel3, "Desselecionar",, .T.)')
							    &('TBtnBmp2():New(4, 420, 25, 25, "SDUERASE" , "SDUERASE" ,,,{|| TABLEDEL("' + cVers + '")}, oPanel3, "Limpar",, .T.)')

							 	TSay():New(4, 162, {|| "Limpar histórico"}, oPanel3,, TFont():New('Arial',,-12,,.T.),,,, .T., CLR_BLACK, CLR_WHITE, 50, 100)

								&("oMark"+cVers) := MsSelect():New( &("cAli"+cVers) ,'OK',,aCpMKB,,@cMarca,{0,0,0,0},,,oFolder:aDialogs[nVer])
								&("oMark"+cVers):oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
								&("oMark"+cVers+":oBrowse:bLDblClick := {|x,nCol| IIf(nCol == 4, TABLEMEMO('" + cVers + "'), TABLECHK('" + cVers + "'))}")

								&("oMark"+cVers+":oBrowse:SetBlkBackColor({|| PRAUDESCLR('" + cVers + "')})")

								&("oMark"+cVers):oBrowse:lHScroll := .F.
								&("oMark"+cVers):oBrowse:Refresh()

							    Processa({|| TABLEFILL(cVers)}, "Carregando updates")

								oFolder:SetOption(nVer, .T.)

						  Next nVer

						Activate MSDialog oDlg Center

						dbCloseAll()

						RpcClearEnv()

					Else

						lMsFinalAuto := .F.
						lMsHelpAuto  := .F.
						Final("Não foi possível abrir o ambiente da empresa " + cEmp + ".")

					EndIf

				Next nI

				If lButOk
					lMsFinalAuto := .F.
					lMsHelpAuto  := .F.
					Final("Atualização realizada com sucesso!")
				EndIf

			EndIf
		EndIf
	Else
		Final("Atualização não Realizada.")
	EndIf

Return

//-------------------------------

Static Function PRAUDESCLR(cVers)

	Local nColor := RGB(183, 216, 255)
	Local cAli := &("cAli" + cVers)

	If !Empty((cAli)->EXEC)

		nColor := RGB(166, 239, 141)

	ElseIf (cAli)->CLR == "1"

		nColor := RGB(254, 254, 254)

	EndIf

Return nColor

//-------------------------------

Static Function TABLEMEMO(cVers)

	Local cTexto
	Local oDlg
	Local cAli := &("cAli" + cVers)

	cTexto := GFE115DS(SubStr((cAli)->FUN,9), (cAli)->VER)

	DEFINE MSDIALOG oDlg TITLE (cAli)->FUN From 0,0 To 18,70 OF oMainWnd
		@ 4, 006 SAY "Alterações realizadas neste update: " SIZE 130,7 PIXEL OF oDlg

	    oTMultiget1 := TMultiget():New(13,06,{|u|If(Pcount()>0,cTexto:=u,cTexto)},;
	                           oDlg,265,105,,,,,,.T.,,,,,,.T.)

		oButtonOK   := tButton():New(125,5,'OK',oDlg,{|| oDlg:End()},25,10,,,,.T.)

	ACTIVATE MSDIALOG oDlg CENTER

Return

//-------------------------------

Static Function GFEMANOK(cCod, cFil)

	Local aFunc := {}
	Local nI
	Local cMsg  := ""
	Local nVer
	Local cAli

	For nVer := 1 To Len(aVerFold)

		cAli := &("cAli" + aVerFold[nVer])

		dbSelectArea(cAli)
		(cAli)->( dbGoTop() )
		While !(cAli)->( Eof() )

			AAdd(aFunc, {(cAli)->FUN, IsMark("OK", cMarca), (cAli)->EXEC, (cAli)->VER, (cAli)->CHECK})

			(cAli)->( dbSkip() )
		EndDo

		(cAli)->( dbGoTop() )

	Next nVer

	If AScan(aFunc, {|x| x[2]}) == 0
		Tone()
		MsgInfo("Não foram selecionadas funções para executar!")
		Return .F.
	EndIf

	If !PRAUDESVLD(aFunc, @cMsg)
		Tone()

		If MsgYesNo(cMsg + " Deseja selecionar os compatibilizadores não selecionados anteriores para que o processo de continuidade?", "Aviso")
			PRAUDESCHK(@aFunc)
		EndIf

		Return .F.
	EndIf

	If MsgYesNo("Deseja executar as funções de update selecionadas?", "Aviso")

		For nVer := 1 To Len(aVerFold)
			GFEDelTab(&("cAli"+aVerFold[nVer]))
		Next nVer

		lButOk := .T.

		For nI := 1 To Len(aFunc)

			dbCloseAll()

			RpcClearEnv()

			If aFunc[nI][2] .And. Empty(aFunc[nI][3])
				&(aFunc[nI][1] + "('" + cCod + "', '" + cFil + "')")
			EndIf

		Next nI
	Else
		Return .F.
	EndIf

Return .T.

//-------------------------------

Static Function TABLESEL(cOp, cVers)

	Local cAli := &("cAli" + cVers)

	dbSelectArea(cAli)
	(cAli)->( dbGoTop() )
	While !(cAli)->( Eof() )

		If IIf(Empty(&("cDe"+cVers)), .T., (cAli)->FUN >= &("cDe"+cVers)) .And. IIf(Empty(&("cAte"+cVers)), .T., (cAli)->FUN <= &("cAte"+cVers)) .And. Empty((cAli)->EXEC)

			RecLock(cAli,.F.)
				(cAli)->OK := IIf(cOp==1, cMarca, " ")
			MsUnlock(cAli)

		EndIf

		dbSelectArea(cAli)
		(cAli)->( dbSkip() )
	EndDo

	(cAli)->( dbGoTop() )

Return

//------------------------------------------

Static Function TABLEDEL(cVers)

	Local aAreaGW0 := GW0->( GetArea() )
	Local cTabela  := PadR("PRAUMAN", TamSX3("GW0_TABELA")[1])
	Local cFilGW0  := Space(Len(xFilial("GW0")))
	Local cAli := &("cAli" + cVers)
	Local nVer

	If MsgYesNo("Deseja eliminar TODOS os históricos de execução (datas de execução) do compatibilizador selecionado em diante para poder reprocessá-los? " + ;
				"Este processo não desfaz as alterações de dicionário.", "Aviso")

		dbSelectArea("GW0")
		GW0->( dbSetOrder(1) )
		GW0->( dbSeek(cFilGW0 + cTabela + (cAli)->FUN) )
		While !GW0->( Eof() ) .And. GW0->GW0_FILIAL == cFilGW0 .And. GW0->GW0_TABELA == cTabela

			If AllTrim(GW0->GW0_CHAVE) != "U_PRA11530"

				RecLock("GW0")
					dbDelete()
				GW0->( MSUnlock() )

			EndIf

			GW0->( dbSkip() )
		EndDo

		RestArea(aAreaGW0)

		For nVer := 1 To Len(aVerFold)

			TABLEFILL(aVerFold[nVer])
			&("oMark"+aVerFold[nVer]):oBrowse:Refresh()

		Next nVer

	EndIf

Return Nil

//-------------------------------

Static Function TABLECHK(cVers)

	Local cAli := &("cAli" + cVers)

	If !Empty((cAli)->EXEC)
		MsgInfo("Esse compatibilizador já foi executado, não poderá ser selecionado!")
		Return .F.
 	EndIf

	RecLock(cAli,.F.)
		(cAli)->OK := If(IsMark("OK",cMarca), " ", cMarca)
	MsUnlock(cAli)

Return

//-------------------------------

Static Function TABLEFILL(cVers)

	Local nIni    := 0
	Local cFun
	Local dExec
	Local cUsu
	Local lAtual  := .T.
	Local cAli    := &("cAli" + cVers)
	Local nFolder := AScan(aVer, {|x| x[1] == cVers})
	Local lNext := .T.
	Local lRecLock := .T.

	dbSelectArea(cAli)
	ZAP

	cFun := "U_PRA" + cVers + "00"

	If !cVers == "11I"
		lNext := FindFunction(cFun)
	EndIf

	While lNext

		dbSelectArea("GW0")
		GW0->( dbSetOrder(1) )
		If GW0->( dbSeek(Space(Len(xFilial("GW0"))) + PadR("PRAUMAN", TamSX3("GW0_TABELA")[1]) + PadR(cFun, TamSX3("GW0_CHAVE")[1])) )
			dExec := GW0->GW0_DATA01
			cUsu  := GW0->GW0_CHAR01
		Else
			dExec  := CToD("  /  /    ")
			cUsu   := "---"
			lAtual := .F.
		EndIf

		if cVers == "11I" .And. !FindFunction(cFun)
			lRecLock := .F.
		EndIf

		If lRecLock
			RecLock(cAli, .T.)
				(cAli)->FUN   := cFun
				(cAli)->EXEC  := dExec
				(cAli)->USU   := IIf(cFun=="U_PRA11530", "Sistema", cUsu)
				(cAli)->MEMO  := "Memo"
				(cAli)->CLR   := IIf((nIni % 2) == 0, "1", "2")
				(cAli)->VER   := cVers
				(cAli)->CHECK := IIf(aVer[nFolder,3], .T., .F.)
			MsUnlock(cAli)
		EndIf

		&("cAte"+cVers) := cFun

		nIni++

		If nIni > 99
			cFun := "U_PRA" + cVers + RetAsc(nIni, 2, .T.)
		Else
			cFun := "U_PRA" + cVers + RetAsc(StrZero(nIni, 2), 2, .T.)
		EndIf

		If !cVers == "11I"
			lNext := FindFunction(cFun)
		Else
			lRecLock := .T.

			If nIni == 99 //Aumentar quando necessario
				Exit
			EndIf
		EndIf

	EndDo

	&("oMark" + cVers):oBrowse:GoTop()

	If !lAtual
		oFootAtu:Hide()
		oFootDes:Show()
	EndIf

Return

//-------------------------------

Static Function EscEmpresa()

	Local   aSalvAmb := GetArea()
	Local   aSalvSM0 := {}
	Local   aRet     := {}
	Local   aVetor   := {}
	Local   oDlg     := NIL
	Local   oChkMar  := NIL
	Local   oLbx     := NIL
	Local   oMascEmp := NIL
	Local   oMascFil := NIL
	Local   oButMarc := NIL
	Local   oButDMar := NIL
	Local   oButInv  := NIL
	Local   oSay     := NIL
	Local   oOk      := LoadBitmap( GetResources(), "LBOK" )
	Local   oNo      := LoadBitmap( GetResources(), "LBNO" )
	Local   lChk     := .F.
	Local   lOk      := .F.
	Local   lTeveMarc:= .F.
	Local   cVar     := ""
	Local   cNomEmp  := ""
	Local   cMascEmp := "  "
	Local   cMascFil := "  "

	Local   aMarcadas  := {}

	If !MyOpenSm0(.F.)
		Return aRet
	EndIf

	dbSelectArea( "SM0" )
	aSalvSM0 := SM0->( GetArea() )

	SM0->( dbSetOrder(1) )
	SM0->( dbGoTop() )

	While !SM0->( Eof() )

		If !SM0->( Deleted() )

			If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
				aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
			EndIf
		EndIf

		SM0->( dbSkip() )
	End

	RestArea( aSalvSM0 )

	If Empty(aVetor)

		Final("Não há empresas cadastradas para atualização.")

	EndIf

	Define MSDialog  oDlg Title "" From 0, 0 To 270, 396 Pixel

	oDlg:cTitle   := "Selecione a Empresa para Atualização"

	@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
	oLbx:SetArray(  aVetor )
	oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
	aVetor[oLbx:nAt, 2], ;
	aVetor[oLbx:nAt, 4]}}
	//oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
	oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], oLbx:Refresh()}

	oLbx:cToolTip   :=  oDlg:cTitle
	oLbx:lHScroll   := .F. // NoScroll


	// Marca/Desmarca por mascara
	@ 113, 10 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
	@ 112, 35 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", " " ), cMascFil := StrTran( cMascFil, " ", " " ), oMascEmp:Refresh(), .T. ) ;
	Message "Digite o código da empresa"  Of oDlg
	@ 123, 10 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. )); //, VerTodos( aVetor, @lChk, oChkMar ) ) ;
	Message "Marcar empresa" Of oDlg
	@ 123, 40 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. )); //,  VerTodos( aVetor, @lChk, oChkMar ) ) ;
	Message "Desmarcar empresa" Of oDlg

	Define SButton From 111, 125 Type 1 Action (RetSelecao(@aRet, aVetor), oDlg:End() ) OnStop "Confirma a Seleção"  Enable Of oDlg
	Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Seleção" Enable Of oDlg
	Activate MSDialog  oDlg Center

	RestArea( aSalvAmb )
	dbSelectArea( "SM0" )
	dbCloseArea()

Return  aRet


//----------------------------------------

Static Function RetSelecao( aRet, aVetor )
	Local  nI    := 0
	Local nCont := 0
	aRet := {}

	For nI := 1 To Len( aVetor )
		If aVetor[nI][1]
			aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
		EndIf

		If aVetor[nI][1] == .T.
		 	nCont++
		EndIf
	Next nI

		If	nCont >= 2
			Final("Selecione somente uma empresa por vez.")
		EndIf

Return NIL

//----------------------------------------

Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
	Local cPos1 := SubStr( cMascEmp, 1, 1 )
	Local cPos2 := SubStr( cMascEmp, 2, 1 )
	Local nPos  := oLbx:nAt
	Local nZ    := 0

	For nZ := 1 To Len( aVetor )
		If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
			If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
				aVetor[nZ][1] :=  lMarDes
			EndIf
		EndIf
	Next

	oLbx:nAt := nPos
	oLbx:Refresh()

Return NIL

//----------------------------------------

Static Function VerTodos( aVetor, lChk, oChkMar )
	Local lTTrue := .T.
	Local nI     := 0

	For nI := 1 To Len( aVetor )
		lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
	Next nI

	lChk := IIf( lTTrue, .T., .F. )
	oChkMar:Refresh()

Return Nil


//----------------------------------------

Static Function MyOpenSM0(lShared)

	Local lOpen := .F.
	Local nLoop := 0

	For nLoop := 1 To 20
		dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )

		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex( "SIGAMAT.IND" )
			Exit
		EndIf

		Sleep( 500 )

	Next nLoop

	If !lOpen
		MsgStop( "Não foi possível a abertura da tabela " + ;
		IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
	EndIf

Return lOpen

//---------------------------------------

Static Function GFE115DS(cFun, cVers)

	Local cDesc := "Não há descrição para esta função!"
	
	If cFun == "00"
		cDesc := "Alteração 03-Jun-2014 - Criação de dicionário para o módulo agendamento."
	EndIf
	
	If cFun == "01"
		cDesc := "Alteração 30-Jun-2014 - Criação de dicionário para o módulo viagem ferroviario."
	EndIf
	
Return cDesc

//----------------------------------------------

Function PRAUDESATU(cFun)

	If !PRAUDESVER()
		Return Nil
	EndIf

	dbSelectArea("GW0")
	GW0->( dbSetOrder(1) )
	If !GW0->( dbSeek(Space(Len(xFilial("GW0"))) + PadR("PRAUMAN", TamSX3("GW0_TABELA")[1]) + PadR(cFun, TamSX3("GW0_CHAVE")[1])) )

		RecLock("GW0", .T.)
			GW0->GW0_TABELA := "PRAUMAN"
			GW0->GW0_CHAVE  := cFun
			GW0->GW0_CHAR01 := GetComputerName()
			GW0->GW0_DATA01 := Date()
		GW0->( MSUnlock() )

	EndIf

Return Nil

//----------------------------------------------

Static Function PRAUDESVLD(aFunc, cMsg)

	Local nI
	Local lErro  := .F.
	Local lEmpty := .F.

	cMsg := "O(s) compatibilizador(es) "

	For nI := 1 To Len(aFunc)

		If !aFunc[nI][2] .And. Empty(aFunc[nI][3]) .And. aFunc[nI][5]

			cMsg += IIf(lEmpty, ", ", "") + aFunc[nI][1]
			lEmpty := .T.

		ElseIf lEmpty .And. Empty(aFunc[nI][3]) .And. aFunc[nI][2]

			cMsg += " não foi(ram) selecionado(s) e está(ão) como não executado(s), "
			cMsg += "sendo que o update " + aFunc[nI][1] + " que é posterior foi selecionado, o processo não será efetuado, pois, "
			cMsg += "deve-se selecionar ou já ter sido executado todos os updates anteriores."
			lErro := .T.
			Return .F.

		EndIf

	Next nI

Return .T.

//----------------------------------------------

Static Function PRAUDESCHK(aFunc)

	Local nI
	Local lChk := .F.
	Local aAreaAli := {}
	Local nVer
	Local cAli

	For nVer := 1 To Len(aVerFold)

		AAdd(aAreaAli, (&("cAli"+aVerFold[nVer]))->( GetArea() ))

	Next nVer

	For nI := Len(aFunc) To 1 Step -1

		If lChk

			If Empty(aFunc[nI][3]) .And. !aFunc[nI][2] .And. aFunc[nI][5]

				aFunc[nI][2] := .T.

				cAli := &("cAli" + aFunc[nI][4])

				dbSelectArea(cAli)
				(cAli)->( dbSetOrder(1) )
				If (cAli)->( dbSeek(aFunc[nI][1]) )

					RecLock(cAli, .F.)
						(cAli)->OK := cMarca
					(cAli)->( MSUnlock() )

				EndIf

			EndIf

		ElseIf aFunc[nI][2]

			lChk := .T.

		EndIf

	Next nI

	For nVer := 1 To Len(aAreaAli)

		RestArea(aAreaAli[nVer])

	Next nVer

	For nVer := 1 To Len(aVerFold)

		&("oMark"+aVerFold[nVer]):oBrowse:Refresh()

	Next nVer

Return Nil

//----------------------------------------------

Function PRAUDESVER()

	Local aStruct

	dbSelectArea("GW0")

	aStruct := GW0->( dbStruct() )

	If AScan(aStruct, {|x| x[1] == "GW0_DATA01"}) == 0

		Return .F.

	EndIf

Return .T.

//----------------------------------------------

Function PRAUDESCAD(cFunc, cMsg)

	Local cTabela
	Local cFilGW0
	Local nRecNo

	If Empty(Select("GW0"))
		dbSelectArea("GW0")
	EndIf

	cTabela  := PadR("PRAUMAN", TamSX3("GW0_TABELA")[1])
	cFilGW0  := Space(Len(xFilial("GW0")))
	nRecNo   := 0

//	dbSelectArea("GW0")
//	GW0->( dbSetOrder(1) )
//	GW0->( dbSeek(cFilGW0 + cTabela) )
//	While !GW0->( Eof() ) .And. GW0->GW0_FILIAL == cFilGW0 .And. GW0->GW0_TABELA == cTabela .And. GW0->GW0_CHAVE < cFunc
//
//		nRecNo := GW0->( RecNo() )
//
//		GW0->( dbSkip() )
//	EndDo
//
//	If AllTrim(GW0->GW0_CHAVE) == cFunc
//		cMsg := "O compatibilizador já foi executado."
//		Return .F.
//	EndIf
//
//	If cFunc == "U_PRA11530" .Or. cFunc == "U_PRA11500"
//		Return .T.
//	EndIf
//
//	GW0->( dbGoTo(nRecNo) )
//
//	If SubStr(AllTrim(GW0->GW0_CHAVE), 9) != StrZero(Val(SubStr(cFunc, 9)) - 1, 2)
//		cMsg := "Há compatibilizadores anteriores não executados. Operação cancelada."
//		Return .F.
//	EndIf

Return .T.

//----------------------------------------------

Static Function PRAUDESDAT()

//	Local aFun := PRAUDESFUN()
//	Local nI
//
//	For nI := 1 To Len(aFun)
//
//		RecLock("GW0", .T.)
//			GW0->GW0_TABELA := "PRAUMAN"
//			GW0->GW0_CHAVE  := aFun[nI]
//			GW0->GW0_CHAR01 := "Não informado"
//			GW0->GW0_DATA01 := Date()
//		GW0->( MSUnlock() )
//
//	Next nI
//
Return

//----------------------------------------------

//Static Function PRAUDESFUN()
//
//	Local aAtu := {}
//
//	//GFE11500
//
//	dbSelectArea("SX7")
//	SX7->( dbSetOrder(1) )
//	If SX7->( dbSeek("GUM_CTACTB" + "001") ) .And. AllTrim(SX7->X7_REGRA) == 'Posicione("GUE",1,xFilial("GUE")+M->GUM_CTACTB,"GUE_TITULO")'
//
//		AAdd(aAtu, "U_PRA11500")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11501
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GW6_DSESPF") ) .And. SX3->X3_VISUAL == "V" .And. SX3->( dbSeek("GW7_VLMOV") ) .And. SX3->X3_DECIMAL == 2
//
//		AAdd(aAtu, "U_PRA11501")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11502
//
//	dbSelectArea("SXG")
//	SXG->( dbSetOrder(1) )
//	If dbSeek("059")
//
//		AAdd(aAtu, "U_PRA11502")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11503
//
//	If GFEUSADO("GUS_CTFRET") .And. GFEUSADO("GUS_CCFRET") .And. GFEUSADO("GUS_DSCTFR") .And. GFEUSADO("GUS_DSCCFR")
//
//		AAdd(aAtu, "U_PRA11503")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11504
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GWH_NRDC  ") ) .And. AllTrim(SX3->X3_VALID) == 'ExistCpo("GW1",,8)' .And. ;
//	   SX3->( dbSeek("GWH_CDTPDC") ) .And. AllTrim(SX3->X3_VALID) == 'ExistCpo("GV5")'
//
//		AAdd(aAtu, "U_PRA11504")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11505
//
//	dbSelectArea("SX1")
//	SX1->( dbSetOrder(1) )
//	If SX1->( dbSeek("GFEA067   " + "19") ) .And. AllTrim(SX1->X1_PERGUNT) == "Acao ?" .And. AllTrim(SX1->X1_DEF01) == "Atualizar"
//
//		AAdd(aAtu, "U_PRA11505")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11506
//
//	dbSelectArea("SX1")
//	SX1->( dbSetOrder(1) )
//	If SX1->( dbSeek("GFEA050   " + "07") ) .And. AllTrim(SX1->X1_GRPSXG) == "052" .And. ;
//	   SX1->( dbSeek("GFEA050   " + "08") ) .And. AllTrim(SX1->X1_GRPSXG) == "052"
//
//		AAdd(aAtu, "U_PRA11506")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11507
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GWF_NROCO ") )
//
//		AAdd(aAtu, "U_PRA11507")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11508
//
//	dbSelectArea("SX6")
//	SX6->( dbSetOrder(1) )
//	If !SX6->( dbSeek("  MV_PRNAT  ") ) .And. SX6->( dbSeek("  MV_CFAGRUP") ) .And. SX6->( dbSeek("  MV_CFCONPG") ) .And. ;
//	   SX6->( dbSeek("  MV_CFVLFAT") )
//
//		AAdd(aAtu, "U_PRA11508")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11509
//
//	dbSelectArea("SIX")
//	SIX->( dbSetOrder(1) )
//	If SIX->( dbSeek("GWD" + "4") )
//
//		AAdd(aAtu, "U_PRA11509")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11510
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GWJ_DSEPRE") ) .And. SX3->X3_VISUAL == "V" .And. SX3->( dbSeek("GWJ_DSEPRO") ) .And. SX3->X3_VISUAL == "V"
//
//		AAdd(aAtu, "U_PRA11510")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11511
//
//	dbSelectArea("SX1")
//	SX1->( dbSetOrder(1) )
//	If (SX1->( dbSeek("GFEA050   " + "09") ) .And. AllTrim(SX1->X1_PERGUNT) == "Transportador de ?" .And. ;
//	    SX1->( dbSeek("GFEA050   " + "10") ) .And. AllTrim(SX1->X1_PERGUNT) == "Transportador ate ?") .Or. ;
//	   (SX1->( dbSeek("GFEA050   " + "11") ) .And. AllTrim(SX1->X1_PERGUNT) == "Transportador de ?" .And. ;
//	    SX1->( dbSeek("GFEA050   " + "12") ) .And. AllTrim(SX1->X1_PERGUNT) == "Transportador ate ?")
//
//		AAdd(aAtu, "U_PRA11511")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11512
//
//	dbSelectArea("SXB")
//	SXB->( dbSetOrder(1) )
//	If SXB->( dbSeek("GU3   " + "4" + "02" + "01") ) .And. AllTrim(SXB->XB_CONTEM) == "GU3_NMEMIT" .And. ;
//	   SXB->( dbSeek("GU3AUT" + "4" + "02" + "01") ) .And. AllTrim(SXB->XB_CONTEM) == "GU3_NMEMIT" .And. ;
//	   SXB->( dbSeek("GU7   " + "4" + "02" + "01") ) .And. AllTrim(SXB->XB_CONTEM) == "GU7_NMCID" .And. ;
//	   SXB->( dbSeek("GU7GUA" + "4" + "02" + "01") ) .And. AllTrim(SXB->XB_CONTEM) == "GU7_NMCID"
//
//		AAdd(aAtu, "U_PRA11512")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11513
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GWN_DISTAN") ) .And. SX3->X3_DECIMAL == 1
//
//		AAdd(aAtu, "U_PRA11513")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11514
//
//	dbSelectArea("SX1")
//	SX1->( dbSetOrder(1) )
//	If SX1->( dbSeek("GFEBI00   ") )
//
//		AAdd(aAtu, "U_PRA11514")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11515
//
//	dbSelectArea("SX6")
//	SX6->( dbSetOrder(1) )
//	If SX6->( dbSeek("  MV_MATREX ") )
//
//		AAdd(aAtu, "U_PRA11515")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11516
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GW8_QTDALT") )
//
//		AAdd(aAtu, "U_PRA11516")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11517
//
//	dbSelectArea("SX6")
//	SX6->( dbSetOrder(1) )
//	If SX6->( dbSeek("  MV_DSESCT ") )
//
//		AAdd(aAtu, "U_PRA11517")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11518
//
//	dbSelectArea("SX1")
//	SX1->( dbSetOrder(1) )
//	If SX1->( dbSeek("GFEX100   ") )
//
//		AAdd(aAtu, "U_PRA11518")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11519
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GV6_INFFXA") ) .And. SX3->X3_BROWSE == "S" .And. AllTrim(SX3->X3_INIBRW) == "GFEASEQFX(GV6->GV6_CDEMIT,GV6->GV6_NRTAB,GV6->GV6_NRNEG,GV6->GV6_CDFXTV)" .And. ;
//	   SX3->( dbSeek("GV6_INFROT") ) .And. SX3->X3_BROWSE == "S" .And. AllTrim(SX3->X3_INIBRW) == "GFEAINFROT(GV6->GV6_CDEMIT,GV6->GV6_NRTAB,GV6->GV6_NRNEG,GV6->GV6_NRROTA)"
//
//		AAdd(aAtu, "U_PRA11519")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11520
//
//	dbSelectArea("SXB")
//	SXB->( dbSetOrder(1) )
//	If SXB->( dbSeek("GU8FIL") )
//
//		AAdd(aAtu, "U_PRA11520")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11521
//
//	dbSelectArea("SXB")
//	SXB->( dbSetOrder(1) )
//	If SXB->( dbSeek("GUUMTR") )
//
//		AAdd(aAtu, "U_PRA11521")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11522
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GUG_VOLUME") ) .And. SX3->X3_TAMANHO == 10 .And. SX3->X3_DECIMAL == 5 .And. ;
//	   SX3->( dbSeek("GUG_VOLOCU") ) .And. SX3->X3_TAMANHO == 10 .And. SX3->X3_DECIMAL == 5
//
//		AAdd(aAtu, "U_PRA11522")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11523
//
//	dbSelectArea("SX1")
//	SX1->( dbSetOrder(1) )
//	If SX1->( dbSeek("GFER060   ") ) .And. SX1->( dbSeek("GFER080   ") )
//
//		AAdd(aAtu, "U_PRA11523")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11524
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GW3_DTVNFT") )
//
//		AAdd(aAtu, "U_PRA11524")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11525
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GVT_CALCN") )
//
//		AAdd(aAtu, "U_PRA11525")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11526
//
//	dbSelectArea("SX1")
//	SX1->( dbSetOrder(1) )
//	If SX1->( dbSeek("GFEX100   " + "05") ) .And. AllTrim(SX1->X1_PERGUNT) == "Filial de" .And. ;
//	   SX1->( dbSeek("GFEX100   " + "06") ) .And. AllTrim(SX1->X1_PERGUNT) == "Filial ate"
//
//		AAdd(aAtu, "U_PRA11526")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11527
//
//	dbSelectArea("SX1")
//	SX1->( dbSetOrder(1) )
//	If (SX1->( dbSeek("GFEA050   " + "05") ) .And. AllTrim(SX1->X1_PERGUNT) != "Nr Região de ?" .And. ;
//	    SX1->( dbSeek("GFEA050   " + "06") ) .And. AllTrim(SX1->X1_PERGUNT) != "Nr Região até ?")
//
//		AAdd(aAtu, "U_PRA11527")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11528
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GW3_DTEMIS") ) .And. AllTrim(SX3->X3_WHEN) == 'inclui'
//
//		AAdd(aAtu, "U_PRA11528")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//	//GFE11529
//
//	dbSelectArea("SX3")
//	SX3->( dbSetOrder(2) )
//	If SX3->( dbSeek("GWD_DSOCOR") ) .And. SX3->X3_TAMANHO == 70
//
//		AAdd(aAtu, "U_PRA11529")
//
//	Else
//
//		Return aAtu
//
//	EndIf
//
//Return aAtu
//