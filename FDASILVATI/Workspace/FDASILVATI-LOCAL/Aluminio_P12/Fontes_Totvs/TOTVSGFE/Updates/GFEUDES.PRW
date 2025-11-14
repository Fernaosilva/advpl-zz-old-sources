#INCLUDE "PROTHEUS.CH"

/*
{Protheus.doc} GFEUDES
Programa para mostrar as funções de update em um grid dinamicamente
sdf
@sample
GFEUDES()
 
@author Octávio Augusto Felippe de Macedo
@since 11/11/2011
@version 1.0
*/

User Function GFEUDES()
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

					    If !GFEUDESVER()

							dbCloseAll()

							RpcClearEnv()

							U_GFE11530(cEmp, cFil, .F.)

							RpcSetType( 3 )
							RpcSetEnv( cEmp, cFil )

							GFEUDESDAT()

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

							If FindFunction("U_GFE"+aVer[nVer,1]+"00")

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

								&("cDe"+cVers) := "U_GFE" + cVers + "00"
								&("cAte"+cVers) := Space(10)

								oPanel3 := tPanel():New(0,0,, oFolder:aDialogs[nVer],,,,,,31,15,.F.,.F.)
								oPanel3:Align := CONTROL_ALIGN_TOP

								TSay():New(4, 2,{||"De"},oPanel3,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,50,20)
								&('TGet():New(3, 13,{|u| If(PCount()>0,cDe'+cVers+':=u,cDe'+cVers+')},oPanel3,40,8,"@! U_GFE' + cVers + 'XX",,,,,,,.T.,,,{|| .T.},,,,,,,cDe'+cVers+')')

								TSay():New(4, 56,{||"Até"},oPanel3,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,50,20)
								&('TGet():New(3, 69,{|u| If(PCount()>0,cAte'+cVers+':=u,cAte'+cVers+')},oPanel3,40,8,"@! U_GFE' + cVers + 'XX",,,,,,,.T.,,,{|| .T.},,,,,,,cAte'+cVers+')')

							    &('TBtnBmp2():New(6, 228, 20, 20, "CHECKED"  , "CHECKED"  ,,,{|| TABLESEL(1, "' + cVers + '")}, oPanel3, "Selecionar"   ,, .T.)')
							    &('TBtnBmp2():New(6, 253, 20, 20, "UNCHECKED", "UNCHECKED",,,{|| TABLESEL(2, "' + cVers + '")}, oPanel3, "Desselecionar",, .T.)')
							    &('TBtnBmp2():New(4, 420, 25, 25, "SDUERASE" , "SDUERASE" ,,,{|| TABLEDEL("' + cVers + '")}, oPanel3, "Limpar",, .T.)')

							 	TSay():New(4, 162, {|| "Limpar histórico"}, oPanel3,, TFont():New('Arial',,-12,,.T.),,,, .T., CLR_BLACK, CLR_WHITE, 50, 100)

								&("oMark"+cVers) := MsSelect():New( &("cAli"+cVers) ,'OK',,aCpMKB,,@cMarca,{0,0,0,0},,,oFolder:aDialogs[nVer])
								&("oMark"+cVers):oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
								&("oMark"+cVers+":oBrowse:bLDblClick := {|x,nCol| IIf(nCol == 4, TABLEMEMO('" + cVers + "'), TABLECHK('" + cVers + "'))}")

								&("oMark"+cVers+":oBrowse:SetBlkBackColor({|| GFEUDESCLR('" + cVers + "')})")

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

Static Function GFEUDESCLR(cVers)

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

	If !GFEUDESVLD(aFunc, @cMsg)
		Tone()

		If MsgYesNo(cMsg + " Deseja selecionar os compatibilizadores não selecionados anteriores para que o processo de continuidade?", "Aviso")
			GFEUDESCHK(@aFunc)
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
	Local cTabela  := PadR("GFEUMAN", TamSX3("GW0_TABELA")[1])
	Local cFilGW0  := Space(Len(xFilial("GW0")))
	Local cAli := &("cAli" + cVers)
	Local nVer

	If MsgYesNo("Deseja eliminar TODOS os históricos de execução (datas de execução) do compatibilizador selecionado em diante para poder reprocessá-los? " + ;
				"Este processo não desfaz as alterações de dicionário.", "Aviso")

		dbSelectArea("GW0")
		GW0->( dbSetOrder(1) )
		GW0->( dbSeek(cFilGW0 + cTabela + (cAli)->FUN) )
		While !GW0->( Eof() ) .And. GW0->GW0_FILIAL == cFilGW0 .And. GW0->GW0_TABELA == cTabela

			If AllTrim(GW0->GW0_CHAVE) != "U_GFE11530"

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

	cFun := "U_GFE" + cVers + "00"

	If !cVers == "11I"
		lNext := FindFunction(cFun)
	EndIf

	While lNext

		dbSelectArea("GW0")
		GW0->( dbSetOrder(1) )
		If GW0->( dbSeek(Space(Len(xFilial("GW0"))) + PadR("GFEUMAN", TamSX3("GW0_TABELA")[1]) + PadR(cFun, TamSX3("GW0_CHAVE")[1])) )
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
				(cAli)->USU   := IIf(cFun=="U_GFE11530", "Sistema", cUsu)
				(cAli)->MEMO  := "Memo"
				(cAli)->CLR   := IIf((nIni % 2) == 0, "1", "2")
				(cAli)->VER   := cVers
				(cAli)->CHECK := IIf(aVer[nFolder,3], .T., .F.)
			MsUnlock(cAli)
		EndIf

		&("cAte"+cVers) := cFun

		nIni++

		If nIni > 99
			cFun := "U_GFE" + cVers + RetAsc(nIni, 2, .T.)
		Else
			cFun := "U_GFE" + cVers + RetAsc(StrZero(nIni, 2), 2, .T.)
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

	If cVers == "11I" // Descrições das versões para integração

		If cFun == "00"

			cDesc := "Criação   11-Abr-2013   Criação dos perguntes para os relatórios GFER083, GFER084, GFER085, GFER086, GFER087."

		ElseIf cFun == "01"

			cDesc := "Criação   28-Mai-2013   Criação dos perguntes para as consultas GFEC021, GFEC022, GFEC023, GFEC024."

		ElseIf cFun == "02"

			cDesc := "Criação   05-Jun-2013   Criação do pergunte para a consulta GFEC010."

		ElseIf cFun == "03"

			cDesc := "Criação   05-Jun-2013   Criação dos perguntes para as consultas GFEC011 e GFEC012."

		ElseIf cFun == "04"

			cDesc := "Criação   06-Jun-2013   Criação do parametro MV_XMLDIR referente a importação de CT-e."

		ElseIf cFun == "05"

			cDesc := "Criação   25-Jun-2013   Criação do pergunte para a consulta GFEC001."

		ElseIf cFun == "06"

			cDesc := "Criação   27-Jun-2013   Criação dos perguntes para os relatórios GFER058 e GFER059."

		ElseIf cFun == "07"

			cDesc := "Criação   28-Jun-2013   Criação de parâmetros e alteração de campos."

		ElseIf cFun == "08"

			cDesc := "Criação   04-Jul-2013   Criação do pergunte para a consulta GFEC002."

		ElseIf cFun == "09"

			cDesc := "Criação   08-Jul-2013   Criação do pergunte para a consulta GFEC003."

		ElseIf cFun == "10"

			cDesc := "Criação   08-Jul-2013   Criação do pergunte para o relatório GFER052."

		ElseIf cFun == "11"

			cDesc := "Criação   17-Jul-2013   Criação do pergunte para o relatório GFER150."

		ElseIf cFun == "12"

			cDesc := "Criação   18-Jul-2013   Criação do pergunte para a consulta GFEC041."

		ElseIf cFun == "13"

			cDesc := "Criação   29-Jul-2013   Criação dos perguntes para os relatórios GFER151, GFER152, GFER153 E GFER154."

		ElseIf cFun == "14"

			cDesc := "Criação   01-Ago-2013   Alteração do pergunte para o relatório GFER034."

		ElseIf cFun == "15"

			cDesc := "Criação   05-Ago-2013   Alteração dos perguntes para os relatórios GFER051, GFER053 e GFER054."

		ElseIf cFun == "16"

			cDesc := "Criação   26-Ago-2013   Criação do parâmetro MV_ESCTBAT e campos referente ao cálculo automático, liberação automática e entrega automática"

		ElseIf cFun == "17"

			cDesc := "Alteração 05-Sep-2013   Aumentado tamanho do campo GUJ_VALOR para 250 caracteres"

		ElseIf cFun == "18"

			cDesc := "Alteração 12-Sep-2013   Criação do pergunte para o relatório GFER253 e campos referente ao vale pedágio"

		ElseIf cFun == "19"

			cDesc := "Criação 13-Sep-2013   Criação dos campos GU3_CDERP, GU3_CDCERP, GU3_CDTERP. Criação de índices da tabela GU3 para os novos campos. Criação do prâmetro MV_EMITMP. Alteração das Consultas Padrão GU3, GU3AUT, GU3GUC, GU3GVA, GU3TR2, GU3TRP para aceitar os novos campos."

		ElseIf cFun == "20"

			cDesc := "Alteração 18-Sep-2013   Alteração das tabelas, índices e consultas padrões do módulo de Pátios e Portarias"

		ElseIf cFun == "21"

			cDesc := "Alteração 25-Sep-2013   Alteração dos campos filial, dest, transportador e operador vale pedágio do pergunte"+;
					  "das telas GFEC001, GFEC003, GFEC010, GFEC011, GFEC012, GFEC021, GFEC022, GFEC023, GFEC024, GFEC041, GFER034, " +;
					  "GFER051, GFER052, GFER053, GFER054, GFER058, GFER059, GFER083, GFER084, GFER085, GFER086, GFER087, GFER150, " +;
					  "GFER151, GFER152, GFER153, GFER154, GFER253 ."
		ElseIf cFun == "22"

			cDesc := "Alteração 17-Oct-2013 Alteração e criação dos campos para a negociação com franquias e cotas" 
		
		ElseIf cFun == "24"
		
			cDesc := "Criação 25-Oct-2013 Criação dos campos GW1_ROMTO, GW1_ROMTV e GW1_ROMCF" 		
		
		ElseIf cFun == "25"

			cDesc := "Criação 15-Oct-2013 Incluidos a tabela GWE, os campos GWN_NRCIDO GWN_NMCIDO e GWN_CEPO e alterados os campos GW1_ORIGEM e GWN_ORI" 
		
		ElseIf cFun == "26"
	
			cDesc := "Criação 30-Oct-2013 Criação dos campos GW1_MOTFT e GW1_SITFT" 
			
		ElseIf cFun == "27"
	
			cDesc := "Criação 30-Oct-2013 Alteração no campo GU5_EVENTO , Inclusão dos campos GU5_INTTMS, GU5_OCOTMS, GWD_SITTMS, "+;
					  "GWD_DTTMS, GWD_MOTTMS, GWD_QTDVOL, GXL_CDTIPO, GXL_CDMOT , Inclusão de indices na GXL e GWE, Inclusão de par"+;
					  "âmetros MV_TMS2GFE, MV_REGOCO, MV_CDTIPOE - Integração Ocorrências SIGAGFE x SIGATMS"
					  
		ElseIf cFun == "28"
	
			cDesc := "Criação 03-Jan-2014 Alteração dos campos GWF_TPCALC, GWM_TPDOC, GWA_TPDOC, GXF_DATA, GXE_FILIAL, GXE_CODLOT, GXE_DTCRIA, " +;
					 "GXE_FILDE, GXE_FILATE, GXE_PERIOD, GXE_CDEMIT, GXE_DTDE, GXE_DTATE, GXE_SIT, GXE_RESUM, GXE_TPREF, GXE_PROV, " +;
					 "criação da tabela GXD e campos GXD_FILIAL, GXD_CODLOT, GXD_FILCAL, GXD_NRCALC, GXE_DTSIT, GXE_MOTIVO, GXF_CCUSTO, GXF_UNINEG, " +; 
					 "criação do pergunte GFEA088,GFEA094,GFEA096,GFEA104 "
		
		ElseIf cFun == "29"
			
			cDesc := "Criação 13-Jan-2014 Alteração no Modo Edição dos campos GU1_SIT, GU3_SIT, GU7_SIT,"+;
					  " GUG_SIT, GUE_SIT, GUH_SIT, GUU_SIT e Gv3_SIT, Função de validação GFEX000VAC "
					  
		ElseIf cFun == "30"
			
			cDesc := "Criação 13-Jan-2014 Criação de novo campo para otimizar a pesquisa de documentos "+;
					  "de frete pela data de emissão do Documento de Carga"
		
		ElseIf cFun == "31"
		
			cDesc := "Criação 15-Jan-2014 Criação de quatro novos campos na tabela GXG send eles GXG_QTVOL, "+;
					  "GXG_VLCARG, GXG_VOLUM, GXG_QTDCS"
		ElseIf cFun == "32"
		
			cDesc := "Criação 22-Jan-2014 Criação do campo GU5_RECOR na tabela GU5, alteração do valor inicial "+;
					  "dos campos GWD_DTOCOR e GWD_HROCOR da tabela GWD"
		ElseIf cFun == "33"
		
			cDesc := "Criação 30-Jan-2014 Criação dos campos GV8_VLMINR e GV8_TRPREE da tabela GV8, dos campos "+;
					 "GU5_SERV1, GU5_SERV2, GU5_SERV3 e GU5_PRESTS da tabela GU5, dos campos GWD_ PRESTS e GWD_DESPRE "+;
					 "da tabela GWD. Criação do parâmetro MV_SERVTO - Serviço por Tipo de Ocorrência. Alteração "+;
					 "do campo GWD_QTPERN da tabela GWD para permitir duas casas decimais, e do campo GV2_ATRCAL "+;
					 "da tabela GV2 para incluir a opção Qtde. Serviço "
		
		ElseIf cFun == "34"
			
			cDesc := "Alteração 14-Mar-2014 - Alteração do campo GWF_ORIGEM para nova origem 'simulação'"

		ElseIf cFun == "35"
			
			cDesc := "Criação 31-Mar-2014 - Criação do Pergunte GFEA050A, Alteração do Pergunte GFEA081, adicionado opção de liberar romaneios calculados "+;
					  "e GFEA052, alterado pergunta 'Romaneio' para 'Romaneio de' e adicionado 'Romaneio até'. "
					  
		ElseIf cFun == "36"
		
			cDesc := "Criação 31-Mar-2014 - Alteração do pergunte GFEA070A, adicionado nova pergunta 'Ordenar pelo campo?'"
				
		ElseIf cFun == "37"
			
			cDesc := "Criação 18-Abr-2014 - Criação de índices por chave de CT-e nas tabelas GW3 e GXG. "

		ElseIf cFun == "38"
			
			cDesc := "Criação 07-Mai-2014 - Criação do campo GVT_CHVCTE e alteração do VALID do campo GW3_CTE"
		
		ElseIf cFun == "39"
			
			cDesc := "Criação 07-Mai-2014 - Criação do parametro MV_GFETRP e alteração do VALID do Transportador no pergunte GFEA050A"
		
		ElseIf cFun == "40"
			
			cDesc := "Criação 11-Jul-2014 - Alteração do parametro MV_PROVCON e do uso de campos da tabela GUS"
			
		ElseIf cFun == "41"
			
			cDesc := "Criação 28-ago-2014 - Inclusão do campo GU5_RECVAL"

		ElseIf cFun == "42"
			
			cDesc := "Criação 15-Sep-2014 - Criação do parâmetro MV_GFEOCO e do campo GU3_OCORET"
			
		ElseIf cFun == "43"
			
			cDesc := "Criação 04-dez-2014 - Melhorias na integração Fiscais do GFE com o ERP Protheus"
			
		ElseIf cFun == "44"

			cDesc := "[29-Jun-2016] Criação do campo devolução total para uso em status retornado." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=235593721 e consulte o Documento Técnico DT_Status_Retornado_Documento_Carga."
		
		EndIf

	EndIf

Return cDesc

//----------------------------------------------

Function GFEUDESATU(cFun)

	If !GFEUDESVER()
		Return Nil
	EndIf

	dbSelectArea("GW0")
	GW0->( dbSetOrder(1) )
	If !GW0->( dbSeek(Space(Len(xFilial("GW0"))) + PadR("GFEUMAN", TamSX3("GW0_TABELA")[1]) + PadR(cFun, TamSX3("GW0_CHAVE")[1])) )

		RecLock("GW0", .T.)
			GW0->GW0_TABELA := "GFEUMAN"
			GW0->GW0_CHAVE  := cFun
			GW0->GW0_CHAR01 := GetComputerName()
			GW0->GW0_DATA01 := Date()
		GW0->( MSUnlock() )

	EndIf

Return Nil

//----------------------------------------------

Static Function GFEUDESVLD(aFunc, cMsg)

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

Static Function GFEUDESCHK(aFunc)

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

Function GFEUDESVER()

	Local aStruct

	dbSelectArea("GW0")

	aStruct := GW0->( dbStruct() )

	If AScan(aStruct, {|x| x[1] == "GW0_DATA01"}) == 0

		Return .F.

	EndIf

Return .T.

//----------------------------------------------

Function GFEUDESCAD(cFunc, cMsg)

	Local cTabela
	Local cFilGW0
	Local nRecNo

	If Empty(Select("GW0"))
		dbSelectArea("GW0")
	EndIf

	cTabela  := PadR("GFEUMAN", TamSX3("GW0_TABELA")[1])
	cFilGW0  := Space(Len(xFilial("GW0")))
	nRecNo   := 0

	dbSelectArea("GW0")
	GW0->( dbSetOrder(1) )
	GW0->( dbSeek(cFilGW0 + cTabela) )
	While !GW0->( Eof() ) .And. GW0->GW0_FILIAL == cFilGW0 .And. GW0->GW0_TABELA == cTabela .And. GW0->GW0_CHAVE < cFunc

		nRecNo := GW0->( RecNo() )

		GW0->( dbSkip() )
	EndDo

	If AllTrim(GW0->GW0_CHAVE) == cFunc
		cMsg := "O compatibilizador já foi executado."
		Return .F.
	EndIf

	If cFunc == "U_GFE11530" .Or. cFunc == "U_GFE11500"
		Return .T.
	EndIf

	GW0->( dbGoTo(nRecNo) )

	If SubStr(AllTrim(GW0->GW0_CHAVE), 9) != StrZero(Val(SubStr(cFunc, 9)) - 1, 2)
		cMsg := "Há compatibilizadores anteriores não executados. Operação cancelada."
		Return .F.
	EndIf

Return .T.

//----------------------------------------------

Static Function GFEUDESDAT()

	Local aFun := GFEUDESFUN()
	Local nI

	For nI := 1 To Len(aFun)

		RecLock("GW0", .T.)
			GW0->GW0_TABELA := "GFEUMAN"
			GW0->GW0_CHAVE  := aFun[nI]
			GW0->GW0_CHAR01 := "Não informado"
			GW0->GW0_DATA01 := Date()
		GW0->( MSUnlock() )

	Next nI

Return

//----------------------------------------------

Static Function GFEUDESFUN()

	Local aAtu := {}

	//GFE11500

	dbSelectArea("SX7")
	SX7->( dbSetOrder(1) )
	If SX7->( dbSeek("GUM_CTACTB" + "001") ) .And. AllTrim(SX7->X7_REGRA) == 'Posicione("GUE",1,xFilial("GUE")+M->GUM_CTACTB,"GUE_TITULO")'

		AAdd(aAtu, "U_GFE11500")

	Else

		Return aAtu

	EndIf

	//GFE11501

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GW6_DSESPF") ) .And. SX3->X3_VISUAL == "V" .And. SX3->( dbSeek("GW7_VLMOV") ) .And. SX3->X3_DECIMAL == 2

		AAdd(aAtu, "U_GFE11501")

	Else

		Return aAtu

	EndIf

	//GFE11502

	dbSelectArea("SXG")
	SXG->( dbSetOrder(1) )
	If dbSeek("059")

		AAdd(aAtu, "U_GFE11502")

	Else

		Return aAtu

	EndIf

	//GFE11503

	If GFEUSADO("GUS_CTFRET") .And. GFEUSADO("GUS_CCFRET") .And. GFEUSADO("GUS_DSCTFR") .And. GFEUSADO("GUS_DSCCFR")

		AAdd(aAtu, "U_GFE11503")

	Else

		Return aAtu

	EndIf

	//GFE11504

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GWH_NRDC  ") ) .And. AllTrim(SX3->X3_VALID) == 'ExistCpo("GW1",,8)' .And. ;
	   SX3->( dbSeek("GWH_CDTPDC") ) .And. AllTrim(SX3->X3_VALID) == 'ExistCpo("GV5")'

		AAdd(aAtu, "U_GFE11504")

	Else

		Return aAtu

	EndIf

	//GFE11505

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	If SX1->( dbSeek("GFEA067   " + "19") ) .And. AllTrim(SX1->X1_PERGUNT) == "Acao ?" .And. AllTrim(SX1->X1_DEF01) == "Atualizar"

		AAdd(aAtu, "U_GFE11505")

	Else

		Return aAtu

	EndIf

	//GFE11506

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	If SX1->( dbSeek("GFEA050   " + "07") ) .And. AllTrim(SX1->X1_GRPSXG) == "052" .And. ;
	   SX1->( dbSeek("GFEA050   " + "08") ) .And. AllTrim(SX1->X1_GRPSXG) == "052"

		AAdd(aAtu, "U_GFE11506")

	Else

		Return aAtu

	EndIf

	//GFE11507

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GWF_NROCO ") )

		AAdd(aAtu, "U_GFE11507")

	Else

		Return aAtu

	EndIf

	//GFE11508

	dbSelectArea("SX6")
	SX6->( dbSetOrder(1) )
	If !SX6->( dbSeek("  MV_PRNAT  ") ) .And. SX6->( dbSeek("  MV_CFAGRUP") ) .And. SX6->( dbSeek("  MV_CFCONPG") ) .And. ;
	   SX6->( dbSeek("  MV_CFVLFAT") )

		AAdd(aAtu, "U_GFE11508")

	Else

		Return aAtu

	EndIf

	//GFE11509

	dbSelectArea("SIX")
	SIX->( dbSetOrder(1) )
	If SIX->( dbSeek("GWD" + "4") )

		AAdd(aAtu, "U_GFE11509")

	Else

		Return aAtu

	EndIf

	//GFE11510

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GWJ_DSEPRE") ) .And. SX3->X3_VISUAL == "V" .And. SX3->( dbSeek("GWJ_DSEPRO") ) .And. SX3->X3_VISUAL == "V"

		AAdd(aAtu, "U_GFE11510")

	Else

		Return aAtu

	EndIf

	//GFE11511

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	If (SX1->( dbSeek("GFEA050   " + "09") ) .And. AllTrim(SX1->X1_PERGUNT) == "Transportador de ?" .And. ;
	    SX1->( dbSeek("GFEA050   " + "10") ) .And. AllTrim(SX1->X1_PERGUNT) == "Transportador ate ?") .Or. ;
	   (SX1->( dbSeek("GFEA050   " + "11") ) .And. AllTrim(SX1->X1_PERGUNT) == "Transportador de ?" .And. ;
	    SX1->( dbSeek("GFEA050   " + "12") ) .And. AllTrim(SX1->X1_PERGUNT) == "Transportador ate ?")

		AAdd(aAtu, "U_GFE11511")

	Else

		Return aAtu

	EndIf

	//GFE11512

	dbSelectArea("SXB")
	SXB->( dbSetOrder(1) )
	If SXB->( dbSeek("GU3   " + "4" + "02" + "01") ) .And. AllTrim(SXB->XB_CONTEM) == "GU3_NMEMIT" .And. ;
	   SXB->( dbSeek("GU3AUT" + "4" + "02" + "01") ) .And. AllTrim(SXB->XB_CONTEM) == "GU3_NMEMIT" .And. ;
	   SXB->( dbSeek("GU7   " + "4" + "02" + "01") ) .And. AllTrim(SXB->XB_CONTEM) == "GU7_NMCID" .And. ;
	   SXB->( dbSeek("GU7GUA" + "4" + "02" + "01") ) .And. AllTrim(SXB->XB_CONTEM) == "GU7_NMCID"

		AAdd(aAtu, "U_GFE11512")

	Else

		Return aAtu

	EndIf

	//GFE11513

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GWN_DISTAN") ) .And. SX3->X3_DECIMAL == 1

		AAdd(aAtu, "U_GFE11513")

	Else

		Return aAtu

	EndIf

	//GFE11514

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	If SX1->( dbSeek("GFEBI00   ") )

		AAdd(aAtu, "U_GFE11514")

	Else

		Return aAtu

	EndIf

	//GFE11515

	dbSelectArea("SX6")
	SX6->( dbSetOrder(1) )
	If SX6->( dbSeek("  MV_MATREX ") )

		AAdd(aAtu, "U_GFE11515")

	Else

		Return aAtu

	EndIf

	//GFE11516

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GW8_QTDALT") )

		AAdd(aAtu, "U_GFE11516")

	Else

		Return aAtu

	EndIf

	//GFE11517

	dbSelectArea("SX6")
	SX6->( dbSetOrder(1) )
	If SX6->( dbSeek("  MV_DSESCT ") )

		AAdd(aAtu, "U_GFE11517")

	Else

		Return aAtu

	EndIf

	//GFE11518

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	If SX1->( dbSeek("GFEX100   ") )

		AAdd(aAtu, "U_GFE11518")

	Else

		Return aAtu

	EndIf

	//GFE11519

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GV6_INFFXA") ) .And. SX3->X3_BROWSE == "S" .And. AllTrim(SX3->X3_INIBRW) == "GFEASEQFX(GV6->GV6_CDEMIT,GV6->GV6_NRTAB,GV6->GV6_NRNEG,GV6->GV6_CDFXTV)" .And. ;
	   SX3->( dbSeek("GV6_INFROT") ) .And. SX3->X3_BROWSE == "S" .And. AllTrim(SX3->X3_INIBRW) == "GFEAINFROT(GV6->GV6_CDEMIT,GV6->GV6_NRTAB,GV6->GV6_NRNEG,GV6->GV6_NRROTA)"

		AAdd(aAtu, "U_GFE11519")

	Else

		Return aAtu

	EndIf

	//GFE11520

	dbSelectArea("SXB")
	SXB->( dbSetOrder(1) )
	If SXB->( dbSeek("GU8FIL") )

		AAdd(aAtu, "U_GFE11520")

	Else

		Return aAtu

	EndIf

	//GFE11521

	dbSelectArea("SXB")
	SXB->( dbSetOrder(1) )
	If SXB->( dbSeek("GUUMTR") )

		AAdd(aAtu, "U_GFE11521")

	Else

		Return aAtu

	EndIf

	//GFE11522

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GUG_VOLUME") ) .And. SX3->X3_TAMANHO == 10 .And. SX3->X3_DECIMAL == 5 .And. ;
	   SX3->( dbSeek("GUG_VOLOCU") ) .And. SX3->X3_TAMANHO == 10 .And. SX3->X3_DECIMAL == 5

		AAdd(aAtu, "U_GFE11522")

	Else

		Return aAtu

	EndIf

	//GFE11523

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	If SX1->( dbSeek("GFER060   ") ) .And. SX1->( dbSeek("GFER080   ") )

		AAdd(aAtu, "U_GFE11523")

	Else

		Return aAtu

	EndIf

	//GFE11524

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GW3_DTVNFT") )

		AAdd(aAtu, "U_GFE11524")

	Else

		Return aAtu

	EndIf

	//GFE11525

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GVT_CALCN") )

		AAdd(aAtu, "U_GFE11525")

	Else

		Return aAtu

	EndIf

	//GFE11526

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	If SX1->( dbSeek("GFEX100   " + "05") ) .And. AllTrim(SX1->X1_PERGUNT) == "Filial de" .And. ;
	   SX1->( dbSeek("GFEX100   " + "06") ) .And. AllTrim(SX1->X1_PERGUNT) == "Filial ate"

		AAdd(aAtu, "U_GFE11526")

	Else

		Return aAtu

	EndIf

	//GFE11527

	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	If (SX1->( dbSeek("GFEA050   " + "05") ) .And. AllTrim(SX1->X1_PERGUNT) != "Nr Região de ?" .And. ;
	    SX1->( dbSeek("GFEA050   " + "06") ) .And. AllTrim(SX1->X1_PERGUNT) != "Nr Região até ?")

		AAdd(aAtu, "U_GFE11527")

	Else

		Return aAtu

	EndIf

	//GFE11528

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GW3_DTEMIS") ) .And. AllTrim(SX3->X3_WHEN) == 'inclui'

		AAdd(aAtu, "U_GFE11528")

	Else

		Return aAtu

	EndIf

	//GFE11529

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("GWD_DSOCOR") ) .And. SX3->X3_TAMANHO == 70

		AAdd(aAtu, "U_GFE11529")

	Else

		Return aAtu

	EndIf

Return aAtu

 