#INCLUDE "PROTHEUS.CH"

/* 
{Protheus.doc} GFEUMAN
Programa para mostrar as funções de update em um grid dinamicamente
sdf
@sample
GFEUMAN()

@author Octávio Augusto Felippe de Macedo
@since 11/11/2011
@version 1.0
*/
User Function GFEUMAN()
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
	//array
	Private aVer    := { {"118", "11.8"    , .T.} ;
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

						 If !GFEUMANVER()

							dbCloseAll()

							RpcClearEnv()

							RpcSetType( 3 )
							RpcSetEnv( cEmp, cFil )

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

								&("oMark"+cVers+":oBrowse:SetBlkBackColor({|| GFEUMANCLR('" + cVers + "')})")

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

Static Function GFEUMANCLR(cVers)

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

	If !GFEUMANVLD(aFunc, @cMsg)
		Tone()

		If MsgYesNo(cMsg + " Deseja selecionar os compatibilizadores não selecionados anteriores para que o processo de continuidade?", "Aviso")
			GFEUMANCHK(@aFunc)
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
				RecLock("GW0")
					dbDelete()
				GW0->( MSUnlock() )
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

	Local nIni     := 0
	Local cFun
	Local dExec
	Local cUsu
	Local lAtual   := .T.
	Local cAli     := &("cAli" + cVers)
	Local nFolder  := AScan(aVer, {|x| x[1] == cVers})
	Local lNext    := .T.
	Local lRecLock := .T.
	Local cSeq     := ''

	dbSelectArea(cAli)
	ZAP

	cFun := "U_GFE" + cVers + "00"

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

		If lRecLock
			RecLock(cAli, .T.)
				(cAli)->FUN   := cFun
				(cAli)->EXEC  := dExec
				(cAli)->USU   := cUsu
				(cAli)->MEMO  := "Memo"
				(cAli)->CLR   := IIf((nIni % 2) == 0, "1", "2")
				(cAli)->VER   := cVers
				(cAli)->CHECK := IIf(aVer[nFolder,3], .T., .F.)
			MsUnlock(cAli)
		EndIf

		&("cAte"+cVers) := cFun

		If nIni >= 99
			cSeq := Soma1(cSeq)
			cFun := "U_GFE" + cVers + cSeq
		Else
			nIni++
			cSeq := RetAsc(StrZero(nIni, 2), 2, .T.)
			cFun := "U_GFE" + cVers + cSeq
		EndIf

		lNext := FindFunction(cFun)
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


	If cVers == "118" // Descrições da versão 11.8

		If cFun == "00"

			cDesc := 'Criação   05-Abr-2013   Criação do campo GW8_CFOP.'

		ElseIf cFun == "01"

			cDesc := "Alteração 05-Abr-2013   Alteração do campo GWU_SERDC e GW1_SERDC X3_VALID."

		ElseIf cFun == "02"

			cDesc := "Alteração/Inclusão	   09-Abr-2013	   Criação da Consulta padrão GW2 para o pergunte de impressão de Contrato Autônomo, alteração do campo Reimpressao? Para Tipo Impressao."

		ElseIf cFun == "03"

			cDesc := "Alteração/Inclusão	   24-Abr-2013	   Update em branco, Criação dos perguntes passados para o update GFE11809."

		ElseIf cFun == "04"

			cDesc := "Alteração	   11-Abr-2013	   Alteração do X3_RELAÇÃO do campo GW3_DSOFIT"

		ElseIf cFun == "05"

			cDesc := "Inclusão	   		11-Abr-2013	   Alteração dos campos de endereço do emitente e endereço de entrega do documento de carga."

		ElseIf cFun == "06"

			cDesc := "Alteração	   23-Abr-2013	   Alteração consulta padrão GU3TRP, removido índice de busca 'Transportador?'"

		ElseIf cFun == "07"

			cDesc := "Alteração	   22-Abr-2013	   Alteração do when do campo GU3_CAUTPF"

		ElseIf cFun == "08"

			cDesc := "Alteração	   22-Abr-2013	   Alteração nos campos e gatilhos GUV_UNIDE e GUV_UNIPAR"

		ElseIf cFun == "10"

			cDesc := "Alteração  25-Abr-2013		Criação do Parâmetro MV_GFECEE que verifica se no calculo do romaneio sera utilizado o endereço da NF ou do emitente."

		ElseIf cFun == "11"

			cDesc := "Alteração  30-Abr-2013		Alteração do tamanho do campo GUG_VOLUME e GUG_VOLOCU para 13, sendo 8 casas decimais."

		ElseIf cFun == "12"

			cDesc := "Alteração/Criação  30-Abr-2013		Alteração do campo GV2_ATRCAL e criação do campo virtual GV2_DATCAL."

		ElseIf cFun == "13"

			cDesc := "Alteração  30-Abr-2013		Alteração do Pergunte GFEA093."

		ElseIf cFun == "14"

			cDesc := "Alteração  02-Mai-2013		Alteração do tamanho do campo GW1_QTVOL."

		ElseIf cFun == "15"

			cDesc := "Alteração  03-Mai-2013		Alteração no inicializador padrão do campo GW6_DSESPF."

		ElseIf cFun == "16"

			cDesc := "Alteração  06-Mai-2013		Alteração no tamanho do campo GWO_MOTAJU."

		ElseIf cFun == "17"

			cDesc := "Alteração  09-Mai-2013		Alteração na validação do campo GW1_SERDC."

		ElseIf cFun == "18"

			cDesc := "Alteração  13-Mai-2013		Alteração no pergunte da tela de envio Notfis."

		ElseIf cFun == "19"

			cDesc := "Alteração  23-Mai-2013		Alteração no pergunte da tela de geração de nota fiscal, inclusão da opção 'Romaneio de ?' e 'Romaneio ate ?'."

		ElseIf cFun == "20"

			cDesc := "Alteração  27-Mai-2013		Alteração na validação do campo GW1_SERDC."

		ElseIf cFun == "21"

			cDesc := "Alteração  03-Jun-2013		Alteração na validação do campo GU3_CAUTPF. Coluna X3_WHEN."

		ElseIf cFun == "22"

			cDesc := "Alteração  14-Jun-2013		Alteração na validação do campo GW6_DTEMIS, X3_WHEN. Adicionada a condição de habilitar o campo somente na inclusão."

		ElseIf cFun == "23"

			cDesc := "Alteração  19-Jun-2013		Retirada a validação do campo GW1_SERDC, coluna X3_VALID, retirada a opção consulta em serie, coluna X3_F3, GWU_SERDC,retirada a opção consulta em serie, coluna X3_F3."

		ElseIf cFun == "24"

			cDesc := "Alteração  27-Jun-2013		Reformulação do Pergunte GFEA081."

		ElseIf cFun == "25"

			cDesc := "Alteração  23-Jul-2013		Alteração do campo GWA_CDTRAN e criação do campo virtual GWA_DSTRAN, para que a descrição da transação seja exibida em tela."

		ElseIf cFun == "26"

			cDesc := "Alteração  12-Ago-2013		Alteração do campo GW3_CTE, para chamado de função no campo xWhen. E criado um gatilho no campo GW3_CDESP, 03."

		ElseIf cFun == "27"

			cDesc := "Alteração  19-Ago-2013		Alteração na consulta padrão GWUFC, retirado chamado de função."

		ElseIf cFun == "28"

			cDesc := "Inclusão   29-Ago-2013		Inclusão dos campos GW8_DIFICM e GW8_CRDICM."

		ElseIf cFun == "29"

			cDesc := "Inclusão   03-Set-2013		Criação dos campos GWM_PEDAG, GWM_PEDAG1, GWM_PEDAG2 e GWM_PEDAG3."

		  ElseIf cFun == "30"

				cDesc := "Inclusão   11-Set-2013       Criação do parametro MV_SENHA."

		  ElseIf cFun == "31"

				cDesc := "Alteração   23-Set-2013       Alteração dos campos filial, remet, dest, transportador do pergunte das telas GFEA050,"+;
								" GFEA052,  GFEA056, GFEA057,GFEA062, GFEA064, GFEA065, GFEA067, GFEA070,GFEA070A, GFEA081, GFEA082, GFEA094, GFEA095,"+;
								" GFEA096,GFEA097,GFEA098,GFEA099,GFEA101,  GFEA110,GFEA111,GFEA116,GFEA117,GFEA517,GFEC055,GFER032,GFER061,GFER065,"+;
								" GFER081,GFER082,GFER091,GFER094,GFER100,GFER510,GFEX100 ."

		  ElseIf cFun == "32"

				cDesc := "Inclusão   26-Set-2013      Inclusão do gatilho no campo valor do pedágio(GW3_PEDAG)."

		  ElseIf cFun == "33"

				cDesc := "Alteração   03-Out-2013     Alteração dos campos filial, remet, dest, transportador do pergunte das tela GFER081(01,02), GFEA067(01,02,03) e GFEA111(14,15)."

		ElseIf cFun == "34"

				cDesc := "Inclusão   26-Set-2013      Criação dos campos GUN_CDCLFR (gatilho) e GUN_DSCLFR."

		  ElseIf cFun == "35"

				cDesc := "Inclusão   08-Out-2013      Criação do campo GV2_IDVLAG ."

		  ElseIf cFun == "36"

				cDesc := "Inclusão   16-Out-2013      Alteração no valid do campo GWD_CDTIPO ."

		  ElseIf cFun == "37"

				cDesc := "Inclusão   22-Out-2013      Alteração para que o campo GW1_NMDEST seja mostrado no browse da consulta de Documentos de Carga ."

		  ElseIf cFun == "38"

				cDesc := "Inclusão   08-Out-2013      Alteração do campo X_RELACAO ."

		  ElseIf cFun == "39"

				cDesc := "Inclusão   08-Out-2013      INclusão do índice GU3 (E) na SIX."

		  ElseIf cFun == "40"

			cDesc := "Inclusão   23-Dez-2013      Inclusão do gatilho no campo(GW3_PCIMP)."

		  ElseIf cFun == "41"

			cDesc := "Inclusão   27-Dez-2013      Inclusão de índice 3, tabela GW8."

		  ElseIf cFun == "42"

			cDesc := "Inclusão   10-Jan-2014      Inclusão de índice D, tabela GW3."

		  ElseIf cFun == "43"

			cDesc := "Alteração   14-Jan-2014     Alteração dos campos GW3_CDREM e GW3_CDDEST para que não sejam mais obrigatórios no dicionário de dados"

		ElseIf cFun == "44"

			cDesc := "Alteração   15-Jan-2014     Inclusão de campos no Pergunte SX1."

			ElseIf cFun == "45"
			cDesc := "Inclusão    23-Jan-2014     Inclusão de campo 22 no Pergunte SX1, grupo GFEA110."

			ElseIf cFun == "46"
			cDesc := "Alteração    14-Fev-2014    	Modificação da SXI indice GU3 (E),PROPRI = S."

		ElseIf cFun == "47"

			cDesc := "Inclusão/Alteração    21-Fev-2014    	Inclusão da Consulta SVA5 e modificação do campo FX3 do grupo GFEA062."

		ElseIf cFun == "48"

			cDesc := "[11-Mar-2014]  Inclusão dos campos GWN_MOTREA, GWN_DTREAB, GWN_HRREAB e GWN_USUREA." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TIKZNW."

		ElseIf cFun == "49"

			cDesc := "[12-Mar-2014]  Alteração na validação do campo Filial dos perguntes GFEA116 e GFEA117." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TILAB5."

		ElseIf cFun == "50"

			cDesc := "[13-Mar-2014]  Alteração na Consulta Padrão GU3TRP." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TIGZYM."

		ElseIf cFun == "51"

			cDesc := "[18-Mar-2014]  Alteração no campo Descrição Motivo." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TILYIJ."

		ElseIf cFun == "52"

			cDesc := "[27-Mar-2014]  Alteração no campo Codigo do Unitizador." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TICZLJ."

		ElseIf cFun == "53"

			cDesc := "[31-Mar-2014]  Inclusão dos helps nos campos da tela de parâmentros (GFEA110)." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TIHV68."

		ElseIf cFun == "54"

			cDesc := "[01-Abr-2014]  Inclusão do índice 6 na tabela GWU." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TIJYBI."

		ElseIf cFun == "55"

			cDesc := "[03-Abr-2014]  Inclusão de coluna na tabela GW2." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPEQQQ."

		ElseIf cFun == "56"

			cDesc := "[07-Abr-2014]  Inclusão dos helps nos campos da tela de parâmentros (GFEA101)." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPBMVG."

		ElseIf cFun == "57"

			cDesc := "[11-Abr-2014]  Inclusão do campo Tipo CT-e nas tabelas GW3 e GXG." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TIJOQR."

		ElseIf cFun == "58"

			cDesc := "[23-Abr-2014]  Inclusão do pergunte GFEA021." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TIMBSH."

		ElseIf cFun == "59"

			cDesc := "[29-Abr-2014]  Alteração do campo filial dos perguntes GFEA116 e GFEA117." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPKARQ."

		ElseIf cFun == "60"

			cDesc := "[07-Mai-2014]  Alteração do tamanho do campo GU3_NMCID e GU7_NMCID." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TILGCK."

		ElseIf cFun == "61"

			cDesc := "[12-Mai-2014]  Alteração do tamanho dos campos GW3_FILFAT, GWB_FILIAL e do Filial de e Filial Até do pergunte GFEA110." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPMNIB."

		ElseIf cFun == "62"

			cDesc := "[16-Mai-2014]  Desfaz a alteração do update GFE11841. Remoção do índice 3 da tabela GW8." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPNKV4."

		ElseIf cFun == "63"

			cDesc := "[20-Mai-2014]  Criação de Índice no Campo Série." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPOVCX."

		ElseIf cFun == "64"

			cDesc := "[16-Jun-2014]  Exclusão do gatilho do campo GW3_CDEMIS e GW3_CDREM." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPPVFL."

		ElseIf cFun == "65"

			cDesc := "[20-Jun-2014]  Inclusão do campo GUT_ICMPDG e de gatilho no campo GW3_CDREM." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPREPL."

		ElseIf cFun == "66"

			cDesc := "[16-Jun-2014]  Inclusão do campo Lista DC no pergunte GFER093." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPLGZG."

		ElseIf cFun == "67"

			cDesc := "[14-Jul-2014]  Inclusão do pergunte, exibida ao pressionar a tecla de atalho F12 da tela de romaneio de carga." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPQP90."

		ElseIf cFun == "68"

			cDesc := "[15-Jul-2014]  Inclusão do gatilho do campo GW2_CDPROP." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPY672."

		ElseIf cFun == "69"

			cDesc := "[25-Jul-2014]  Exclusão do de validações da tabela GU8." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQDOTB."

		ElseIf cFun == "70"

			cDesc := "[04-Ago-2014]  Alteração de validações do pergunte GFEA081 parametro MV_PAR12." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQEFCG."

		ElseIf cFun == "71"

			cDesc := "[12-Ago-2014]  Ajustado para o que o sistema habilite a edição do campo GU3_ENTOBR no cadastro de Emitentes." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQDR76."

		ElseIf cFun == "72"

			cDesc := "[26-Ago-2014]  Inclusão do campo tipo de imposto no pergunte GFEA082." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQFCLF."

		ElseIf cFun == "73"

			cDesc := "[02-Set-2014]  Alteração dos índices no banco de dados (GW8, correção para o update GFE11862)." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQDOTE."

		ElseIf cFun == "74"

			cDesc := "[03-Set-2014]  Criação do campo GVT_CRDPC." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TPREH6."

		ElseIf cFun == "75"

			cDesc := "[04-Set-2014]  Alteração tamanho do campo GXG_FRPESO." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQIAO2."

		ElseIf cFun == "76"

			cDesc := "[25-Set-2014]  Alteração valid do campo GW3_TPDF." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQHV31."

		ElseIf cFun == "77"

			cDesc := "[08-Out-2014]  Criação índice 6(GXL_MARKBR) da tabela GXL" + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQOQOV."

		ElseIf cFun == "78"

			cDesc := "[13-Out-2014]  Ajuste da Consulta GU3TRP." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQQFCU."

		ElseIf cFun == "79"

			cDesc := "[13-Out-2014]  Exclusão das consultas GV9P e GVAP. Alteração das consultas GFEGW4 e GU8RPL." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQRABJ."

		ElseIf cFun == "80"

			cDesc := "[16-Out-2014]  Ajuste no Help de campos da tabela GU7." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQOYQ1."

		ElseIf cFun == "81"

			cDesc := "[20-Out-2014]  Criação dos grupos de campo 091, 092 e 093, atribuição dos grupos nos campos GU3_ENDER, GU3_BAIRRO e GU3_EMAIL respectivamente." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQHATH."

		ElseIf cFun == "82"

			cDesc := "[20-Out-2014]  EDI NotFis 5.0: Alteração no pergunte GFEA110, criação dos perguntes GFEA110B e GFEA110X." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQLFRU."

		ElseIf cFun == "83"

			cDesc := "[03-Nov-2014]  Setar a tabela GU5 na consulta padrao GU5ENT." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQWGAD."

		ElseIf cFun == "84"

			cDesc := "[10-Nov-2014]  Cadastrar a consulta padrão por CNPJ/CPF para a tabela GU3." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQQEOQ."

		ElseIf cFun == "85"

			cDesc := "[14-Nov-2014]  Alteração do Pergunte GFEA081." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQTDMB."

		ElseIf cFun == "86"

			cDesc := "[17-Nov-2014]  Alteração da consulta GU3TRP." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQVPXZ."

		ElseIf cFun == "87"

			cDesc := "[18-Nov-2014]  Alteração no tamanho do campo GXL_CODOCO para 3 posições." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TR8627."

		ElseIf cFun == "88"

			cDesc := "[19-Nov-2014]  Inclusão da consulta GU3IN e ajuste do campo GW3_CDDEST, X3_VALID ==> GFEExistC(" + '"GU3",,,"GU3->GU3_SIT==' + "'1' .Or. GU3->GU3_SIT=='2'" + '") e X3_F3 == GU3INA.' + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQQFQ8."

		ElseIf cFun == "89"

			cDesc := "[20-Nov-2014]  Alteração do inicializador padrão do campo GW3_PDGPIS para que verifique o valor do parâmetro MV_PDGPIS. " + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQQFQ8."

		ElseIf cFun == "90"

			cDesc := "[24-Nov-2014]  Alteração no índice E da tabela GW1, caso tenha o valor GW1_STIFT alterar para o GW1_CARREG. " + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQWRQF."

		ElseIf cFun == "91"

			cDesc := "[27-Nov-2014]  Inclusão do campo GU3_PCISS. " + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQVQL1."

		ElseIf cFun == "92"

			cDesc := "[05-Dez-2014]  Alteração do tamanho e grupo de campos dos campos A1_END, A1_BAIRRO, A1_EMAIL, A2_END, A2_BAIRRO e A2_EMAIL." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRER84."

		ElseIf cFun == "93"

			cDesc := "[09-Dez-2014]  Inclusão dos campos GUF_CTPROV, GUF_CCPROV, GUF_DSCTPR e GUF_DSCCPR. Criação da consulta padrão GUMPPR e dos gatilhos para os campos GUF_CTPROV e GUF_CCPROV." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado ."

		ElseIf cFun == "94"

			cDesc := "[09-Dez-2014]  Inclusão de consulta rapida para transportador na tela de agrupamento de Cálculos" + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQSBZ4."

		ElseIf cFun == "95"

			cDesc := "[16-Dez-2014]  Inclusão do campo GXH_CNPJEM" + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQWOHG."

		ElseIf cFun == "96"

			cDesc := "[22-Dez-2014]  Alteração do tamanho dos campos GUA_NMCID, GV8_DSCIOR, GV8_DSCIDS, GVE_NMCID, GW1_ENTCID, GW2_NMCIDO, GW2_NMCIDT, GWF_NMCIOR, GWF_NMCIDE, GWN_NMCIDD e GWU_NMCIDD." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRBEXO."

		ElseIf cFun == "97"

			cDesc := "[30-Dez-2014]  Inclusão do Grupo de campos 090 tamanho da Pré-Fatura" + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRIGT3."

		ElseIf cFun == "98"

			cDesc := "[02-Jan-2015]  Inclusão do campo 'Tipo Imposto' (GU5_TPIMP) no cadastro de tipo da ocorrência." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TREDN0."

		ElseIf cFun == "99"

			cDesc := "[12-Jan-2015]  Inclusão do campo Data Base Filtro no pergunte GFER093." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQMA47."

		ElseIf cFun == "9A"

			cDesc := "[21-Jan-2015] Alteração do inicializador de browse do campo GV2_FILIAL." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRLDV4."

		ElseIf cFun == "9B"

			cDesc := "[29-Jan-2015] Inclusão de consulta padrão (F3) nos campos 'Transportadora de' e 'Transportadora até' do pergunte GFEA056." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRKEKQ."

		ElseIf cFun == "9C"

			cDesc := "[30-Jan-2015] Alteração do pergunte  GFEA082 no campo tipo de documento tem que ser obrigatório." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRMEJE."

		ElseIf cFun == "9D"

			cDesc := "[05-Fev-2015] Exclusão de integridade referencial de campo inexistente ao excluir registro no GFEA047." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRNEMN."

		ElseIf cFun == "9E"

			cDesc := "[12-Fev-2015] Ajuste da máscara (X3_PICTURE) dos seguinte campos: GWN_PLACAD, GWN_PLACAT, GWN_PLAAM, GW2_PLACA1, GW2_PLACA2, GW2_PLACA3, GU8_PLACA e GX6_PLACA." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRHMLZ."

		ElseIf cFun == "9F"

			cDesc := "[20-Fev-2015] Ajuste da máscara (X1_PICTURE) do Pergunte GFEA052, Horario Saída e alteração nas validações dos campos para que se referenciem ao campo correto." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TQPZ55."

		ElseIf cFun == "9G"

			cDesc := "[10-Mar-2015] Alteração de tamanho dos campos GXG_QTVOL e GW3_QTVOL." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRSPJ0."

		ElseIf cFun == "9H"

			cDesc := "[06-Mar-2015] Criação do campo GXG_OBS." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRPBZC."

		ElseIf cFun == "9I"

			cDesc := "[06-Mar-2015] Alterar o tamanhao dos campo gxg nas posições 32, 33, 34 ,35 do tam 9 para 12." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRXDHM."

		ElseIf cFun == "9J"

			cDesc := "[25-Mar-2015] Alteração do tamanho dos campos 'Filial de' e 'Filial até' do pergunte GFEA055 para que fiquem de acordo com seu respectivo grupo de campos." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRXZRC."

		ElseIf cFun == "9K"

			cDesc := "[25-Mar-2015] Criação do pergunte GFEA065C e alteração do Pergunte GFEA095." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRBNJZ ."

		ElseIf cFun == "9L"

			cDesc := "[26-Mar-2015] Criação da tabela GXM com campos, índice e gatilho." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TRXDHM."

		ElseIf cFun == "9M"

			cDesc := "[27-Abr-2015] Alteração do tamanho máximo dos grupos de campos 091, 092 e 093 para 254." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TSCIX2."

		ElseIf cFun == "9N"

			cDesc := "[30-Abr-2015] Exclusão dos parâmetros Diretório de entrada e saída do Totvs Colaboração 2.0 do GFE, substituídos pelos NGINN e NGOUT." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TSFC70."

		ElseIf cFun == "9O"
			
			cDesc := "[29-Abr-2015] Alteração do pergunte GFEA088, incluindo as faixas de Número de Docto Carga e Código do Transportador." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TSDMNI."

		ElseIf cFun == "9P"

			cDesc := "[22-Mai-2015] Criação do pergunte GFEA093SCH e inclusão dos campos de filiais no pergunte GFEA093." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TSAINZ."

		ElseIf cFun == "9Q"

			cDesc := "[22-Mai-2015] Criação do pergunte GFEA096A." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TSMFNV."

		ElseIf cFun == "9R"

			cDesc := "[17-Jun-2015] Criação do índice 3 na tabela GWL." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TSJZB3."

		ElseIf cFun == "9S"

			cDesc := "[22-Jul-2015] Alteração do gatilho GW3_PCRET." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TSVGBX."

		ElseIf cFun == "9T"

			cDesc := "[07-Ago-2015] Alteração no campo GU5_CANCDC.." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TSVFFL."

		ElseIf cFun == "9U"

			cDesc := "[07-Ago-2015] Criação no campo GWH_TRECHO." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=6783886 e consulte o Boletim Técnico do chamado TTBK05."

		ElseIf cFun == "9V"

			cDesc := "[19-Ago-2015] Criação gatilho GVM_TPEMIT." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=198952706 e consulte o Boletim Técnico do chamado TTDKO9."

		ElseIf cFun == "9W"

			cDesc := "[01-Set-2015] Alteração dos campos GW8_ITEM e GUK_ITEM." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=201727467 e consulte o Documento Técnico do chamado TSXLMT."

		ElseIf cFun == "9X"

			cDesc := "[16-Out-2015] Criação do campo 'Enviar e-mail ao transportador?' no pergunte GFEA110B." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=201727467 e consulte o Documento Técnico do chamado TTESUR."

		ElseIf cFun == "9Y"

			cDesc := "[10-Nov-2015] Criação do campo GWJ_MARK." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=201727467 e consulte o Documento Técnico do chamado TSROD8."

		ElseIf cFun == "9Z"

			cDesc := "[18-Nov-2015] Criação da pergunta Gerar Arquivo no pergunte GFEBI00." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=201727467 e consulte o Documento Técnico do chamado TTJBMK."
		
		ElseIf cFun == "A0"

			cDesc := "[08-Dez-2015] Criação do índice 3 da GWG." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=201727467 e consulte o Documento Técnico do chamado TTPGD3."
		
		ElseIf cFun == "A1"

			cDesc := "[14-Dez-2015] Alteração do pergunte GFEA094." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=201727467 e consulte o Documento Técnico do chamado TSCCPZ."

		ElseIf cFun == "A2"

			cDesc := "[05-Jan-2016] Alteração do pergunte GFEA087." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=201727467 e consulte o Documento Técnico do chamado TTMHBF."

		ElseIf cFun == "A3"

			cDesc := "[02-Fev-2016] Alteração da consulta padrão GU3TRP." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=201727467 e consulte o Documento Técnico do chamado TUIGB6."

		ElseIf cFun == "A4"

			cDesc := "" + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=223176373 e consulte o Documento Técnico do chamado TUEVYH."

		ElseIf cFun == "A5"

			cDesc := "[16-Fev-2016] Alteração no nome dos campos das tabelas GVP, GVH, GVF." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=223176373 e consulte o Documento Técnico do chamado TUM958."

		ElseIf cFun == "A6"

			cDesc := "[28-Abr-2016] Alteração de validação dos campos GX4_HRENTR, GX4_HRCHEN, GX4_HRINCA, GX4_HRFICA, GX4_HRLIEN, GX4_HRSAEM e GX4_HRSAI." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=229769355 e consulte o Documento Técnico do chamado TUYMKN."

		ElseIf cFun == "A7"

			cDesc := "[16-Fev-2016] Inclusao dos filtros nos pergunte GFEA065C - Classificação de Frete, Tipo de Operação, Tipo Documento de Carga." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=235593721 e consulte o Documento Técnico do chamado TUDBLJ."

		ElseIf cFun == "A8"

			cDesc := "[01-Jun-2016] Alteração do X3_RELACAO do campo GU3_NMEMFT." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=235593721 e consulte o Documento Técnico do chamado TUDBLJ."

		ElseIf cFun == "A9"

			cDesc := "[17-Jun-2016] Alteração do X3_VALID do campo GXL_CDTIPO." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=235593721 e consulte o Documento Técnico do chamado TVGSC8."

		ElseIf cFun == "AA"

			cDesc := "[28-Jun-2016] Alteração do pergunte GFEA517." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=236423403 e consulte o Documento Técnico do chamado TVKWOU."

		ElseIf cFun == "AB"

			cDesc := "[11-Jul-2016] Criação do campo GU3_ESEXIC e da consulta UFF3." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=243012165 e consulte o Documento Técnico do chamado TUTBEU."

		ElseIf cFun == "AC"

			cDesc := "[29-Jul-2016] Criação da pergunta 'Manter zeros esquerda nr fat?' no pergunte GFEA116." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=243012165 e consulte o Documento Técnico do chamado TVJGNZ."

		ElseIf cFun == "AD"

			cDesc := "[15-Set-2016] Criação do parâmetro que indica quando o calendário para seleção da data de vencimento da fatura avulsa deve ser apresentado." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=247171217 e consulte o Documento Técnico do chamado TVOMCC."

		ElseIf cFun == "AE"

			cDesc := "[31-Out-2016] Alteração do relacionamento da GW3 com a GWF." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=247171217 e consulte o Documento Técnico do chamado TWIZR3."

		ElseIf cFun == "AF"

			cDesc := "[20-Dez-2016] Inclusão de novos campos no pergunte GFER087." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com.br/pages/viewpage.action?pageId=268596099 e consulte o Documento Técnico da issue MLOG-957."

		ElseIf cFun == "AG"

			cDesc := "[13-Jan-2017] Alteração do X3_VALID dos campos GWV_CDEMIT, GWX_CDENDE, GWZ_CDVISI, GX1_CDMTR, GX3_CDEMIT, GX7_CDVISI, GX8_CDMTR." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com.br/pages/viewpage.action?pageId=268596099 e consulte o Documento Técnico da issue MLOG-1372."

		ElseIf cFun == "AH"

			cDesc := "[16-Fev-2017] Melhoria da performance do filtro da consulta padrão GW1RID." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=271648813 e consulte o Documento Técnico da issue MLOG-1713."

		ElseIf cFun == "AI"

			cDesc := "[18-Abr-2017] Ajuste no Valid do campo GX8_CDMTR." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=271648813 e consulte o Documento Técnico da issue DLOGGFE-105."

		ElseIf cFun == "AJ"

			cDesc := "[27-Abr-2017] Ajuste no ComboBox do campo GV2_ATRCAL." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com/pages/viewpage.action?pageId=273981950 e consulte o Documento Técnico da issue DLOGGFE-166."
		
		ElseIf cFun == "AK"

			cDesc := "[05-Jul-2017] Ajuste na obrigatoriedade do campo GW3_VLDF." + CHR(10) + CHR(13) + CHR(10) + CHR(13) + "Para mais informações acesse - http://tdn.totvs.com.br/display/PROT/712313+DLOGGFE2-35+Melhoria+Incluir+Doc+Frete+Complementar+Imposto+Zerado+BRA e consulte o Documento Técnico da issue DLOGGFE2-35."

		EndIf

	EndIf

Return cDesc


//----------------------------------------------

Function GFEUMANATU(cFun)

	If !GFEUMANVER()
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

Static Function GFEUMANVLD(aFunc, cMsg)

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

Static Function GFEUMANCHK(aFunc)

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

Function GFEUMANVER()

	Local aStruct

	dbSelectArea("GW0")

	aStruct := GW0->( dbStruct() )

	If AScan(aStruct, {|x| x[1] == "GW0_DATA01"}) == 0

		Return .F.

	EndIf

Return .T.

//----------------------------------------------

Function GFEUMANCAD(cFunc, cMsg)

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

	GW0->( dbGoTo(nRecNo) )

	If Soma1(SubStr(AllTrim(GW0->GW0_CHAVE), 9)) != (SubStr(cFunc, 9))
		cMsg := "Há compatibilizadores anteriores não executados. Operação cancelada."
		Return .F.
	EndIf

Return .T.