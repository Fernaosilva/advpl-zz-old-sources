#INCLUDE "PROTHEUS.CH"

/*
{Protheus.doc} GFEU115
Programa para mostrar as funções de update em um grid dinamicamente
sdf
@sample
GFEU115()

@author Octávio Augusto Felippe de Macedo
@since 11/11/2011
@version 1.0
*/

User Function GFEU115()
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

	Private aVer    := {{"115", "11.5"    , .T.}} //Array que indica as versões que devem ser buscadas, pode ser retirado ou acrescentado novas versões para carregar automaticamente.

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

						 If !GFEU115VER()

							dbCloseAll()

							RpcClearEnv()

							U_GFE11530(cEmp, cFil, .F.)

							RpcSetType( 3 )
							RpcSetEnv( cEmp, cFil )

							GFEU115DAT()

						EndIf

						cMarca := GetMark()

						aMKB   := {{"OK"   , "C", 2 , 0}, ;
									  {"ORD"  , "N", 3 , 0}, ;
									  {"FUN"  , "C", 10, 0}, ;
									  {"EXEC" , "D", 8 , 0}, ;
									  {"MEMO" , "C", 5 , 0}, ;
									  {"USU"  , "C", 63, 0}, ;
									  {"CLR"  , "C", 1 , 0}, ;
									  {"VER"  , "C", 3 , 0}, ;
									  {"CHECK", "L", 1 , 0}}

						aCpMKB := {{"OK"  , NIL, ""          , ""   }, ;
									  {"ORD" , NIL, "Ordem"     , "999"}, ;
									  {"FUN" , NIL, "Função"    , "@!" }, ;
									  {"EXEC", NIL, "Executada?", "@"  }, ;
									  {"MEMO", NIL, "Descrição" , ""   }, ;
									  {"USU" , NIL, "Usuário "  , "@"  }}

						For nVer := 1 To Len(aVer)

							If FindFunction("U_GFE"+aVer[nVer,1]+"00")

								AAdd(aFolder, aVer[nVer,2])
								AAdd(aVerFold, aVer[nVer,1])

								&("cAli"+aVer[nVer,1]) := GFECriaTab({aMKB,{"ORD"}})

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

								&("cDe"+cVers ) := "001"
								&("cAte"+cVers) := Space(10)

								oPanel3 := tPanel():New(0,0,, oFolder:aDialogs[nVer],,,,,,31,15,.F.,.F.)
								oPanel3:Align := CONTROL_ALIGN_TOP

								TSay():New(4, 2,{||"De"},oPanel3,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,50,20)
								&('TGet():New(3, 13,{|u| If(PCount()>0,cDe'+cVers+':=u,cDe'+cVers+')},oPanel3,40,8,"999",,,,,,,.T.,,,{|| .T.},,,,,,,cDe'+cVers+')')

								TSay():New(4, 56,{||"Até"},oPanel3,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,50,20)
								&('TGet():New(3, 69,{|u| If(PCount()>0,cAte'+cVers+':=u,cAte'+cVers+')},oPanel3,40,8,"999",,,,,,,.T.,,,{|| .T.},,,,,,,cAte'+cVers+')')

								 &('TBtnBmp2():New(6, 228, 20, 20, "CHECKED"  , "CHECKED"  ,,,{|| TABLESEL(1, "' + cVers + '")}, oPanel3, "Selecionar"   ,, .T.)')
								 &('TBtnBmp2():New(6, 253, 20, 20, "UNCHECKED", "UNCHECKED",,,{|| TABLESEL(2, "' + cVers + '")}, oPanel3, "Desselecionar",, .T.)')
								 &('TBtnBmp2():New(4, 420, 25, 25, "SDUERASE" , "SDUERASE" ,,,{|| TABLEDEL("' + cVers + '")}, oPanel3, "Limpar",, .T.)')

								TSay():New(4, 162, {|| "Limpar histórico"}, oPanel3,, TFont():New('Arial',,-12,,.T.),,,, .T., CLR_BLACK, CLR_WHITE, 50, 100)

								&("oMark"+cVers) := MsSelect():New( &("cAli"+cVers) ,'OK',,aCpMKB,,@cMarca,{0,0,0,0},,,oFolder:aDialogs[nVer])
								&("oMark"+cVers):oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
								&("oMark"+cVers+":oBrowse:bLDblClick := {|x,nCol| IIf(nCol == 5, TABLEMEMO('" + cVers + "'), TABLECHK('" + cVers + "'))}")

								&("oMark"+cVers+":oBrowse:SetBlkBackColor({|| GFEU115CLR('" + cVers + "')})")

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

Static Function GFEU115CLR(cVers)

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

	If !GFEU115VLD(aFunc, @cMsg)
		Tone()

		If MsgYesNo(cMsg + " Deseja selecionar os compatibilizadores não selecionados anteriores para que o processo de continuidade?", "Aviso")
			GFEU115CHK(@aFunc)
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
	Local cTabela  := PadR("GFEUMAN", TamSX3("GW0_TABELA")[1])
	Local cFilGW0  := Space(Len(xFilial("GW0")))
	Local cCont   := 0

	dbSelectArea("GW0")
	GW0->( dbSetOrder(1) )
	GW0->( dbSeek(cFilGW0 + cTabela) )
	While !GW0->( Eof() ) .And. GW0->GW0_FILIAL == cFilGW0 .And. GW0->GW0_TABELA == cTabela 
		if cOp == 1
			cCont := cCont + 1 
		endif
		GW0->( dbSkip() )
	EndDo

	
	If cCont == 0
		dbSelectArea(cAli)
		(cAli)->( dbGoTop() )
		While !(cAli)->( Eof() )
	
			If IIf(Empty(&("cDe"+cVers)), .T., (cAli)->ORD >= Val(&("cDe"+cVers))) .And. IIf(Empty(&("cAte"+cVers)), .T., (cAli)->ORD <= Val(&("cAte"+cVers))) .And. Empty((cAli)->EXEC)
	
				RecLock(cAli,.F.)
					(cAli)->OK := IIf(cOp==1, cMarca, " ")
				MsUnlock(cAli)
	
			EndIf
	
			dbSelectArea(cAli)
			(cAli)->( dbSkip() )
		EndDo
	
		(cAli)->( dbGoTop() )
	ELSE
		If MsgInfo("Somente será possível selecionar estes compatibilizadores para execução caso o histórico de execução seja limpo. Para isso, entre em contato com a equipe do atendimento do módulo.")
			Return .F.
		endif
	EndIf
	
Return

//------------------------------------------

Static Function TABLEDEL(cVers)
	If Msginfo("Não será possível eliminar os compatibilizadores já executados, por favor caso seja necessário aplica-los novamente entrar em contato com a equipe de atendimento.", "Aviso")
		Return .F.
	EndIf

Return Nil

//-------------------------------

Static Function TABLECHK(cVers)

	Local cAli := &("cAli" + cVers)
	Local nOrd := 0
	Local cQuery    := ''
	
	If !Empty((cAli)->EXEC)
		MsgInfo("Esse compatibilizador já foi executado, não poderá ser selecionado!")
		Return .F.
	EndIf
	
	cTabela  := PadR("GFEUMAN", TamSX3("GW0_TABELA")[1])
	cFilGW0  := Space(Len(xFilial("GW0")))
	cCont   := 0

	
	dbSelectArea("GW0")
	GW0->( dbSetOrder(1) )
	GW0->( dbSeek(cFilGW0 + cTabela) )
	
	While !GW0->( Eof() ) .And. GW0->GW0_FILIAL == cFilGW0 .And. GW0->GW0_TABELA == cTabela 

		cCont := cCont + 1 

		GW0->( dbSkip() )
	EndDo

	
	If cCont <> 0
		
		nOrd := (cAli)->ORD
		
		While (cAli)->(!Eof())
			
			
				
				if MsgStop("IMPORTANTE!" + CRLF + CRLF +;
					"- Os compatibilizadores GFEU115A e GFEU115B devem ser executados somente na instalação inicial do GFE, " +;
					"pois eles contém os ajustes iniciais de dicionário necessários para o correto funcionamento do Sistema." + CRLF + CRLF +;
					"- Existem compatibilizadores posteriores já executados. Desta forma, não é recomendado que o GFEU115A e/ou " +;
					"GFEU115B sejam executados, pois esta ação poderá ocasionar em perda de ajustes ou até mesmo INFORMAÇÕES importantes." + CRLF + CRLF +;
					"- Somente será possível selecionar estes compatibilizadores para execução caso o histórico de execução seja limpo. Para isso, entre em contato com a equipe do atendimento do módulo.")
				endif
					(cAli)->(DbGoTop())
					&("oMark" + cVers):oBrowse:GoTop()
					Return .F.
				
			
			(cAli)->(DbSkip())
		EndDo
		
		(cAli)->(DbSeek(nOrd))
	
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
	Local nOrdem   := 1

	dbSelectArea(cAli)
	ZAP

	cFun := "U_GFE" + cVers + "00"

	If !cVers == "11I"
		lNext := FindFunction(cFun)
		IncluiAB(cVers, aVer, nFolder, @lAtual, cAli, @nOrdem)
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

		If cVers == "11I" .And. !FindFunction(cFun)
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
				(cAli)->ORD   := nOrdem++
			MsUnlock(cAli)
		EndIf

		&("cAte"+cVers) := Transform(nOrdem-1,"999")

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

	If cVers == "115" // Descrições da versão 11.5

		If cFun == "5A"

			cDesc := 'Atualizações genéricas iniciais de dicionário de dados:' + CRLF + ;
						'SIX - Índice das tabelas' + CRLF + ;
						'SX1 - Perguntas do usuário' + CRLF + ;
						'SX2 - Tabelas de Dados' + CRLF + ;
						'SX6 - Parâmetros' + CRLF + ;
						'SX7 - Gatilhos de campo' + CRLF + ;
						'SXA - Pastas e agrupamento de campos' + CRLF + ;
						'SXB - Consultas padrão' + CRLF + ;
						'Help dos campos'

		ElseIf cFun == "5B"

			cDesc := 'Complemento das atualizações genéricas iniciais de dicionário de dados'   + CRLF + ;
						'SX3 - Campos das tabelas' + CRLF + ;
						'SX6 - Parâmetros'

		ElseIf cFun == "00"

			cDesc := 'GWN      Alteração   21-set-11   O campo GWN_AGRUP está como não usado, colocar como usado.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
						  'GUM      Criação     21-set-11   Criar o seguinte gatilho: -campo: GUM_CTACTB -contra domin. : GUM_DSCTCB-Regra : Posicione(""GUE"",1,xFilial(""GUE"")+FwFldGet(""GUM_CTACTB""),""GUE_TITULO"")"' + CRLF + ;
						  '---------------------------------------' + CRLF + ;
					 'GUH      Alteração   28-set-11   Alterado o valor do campo when do campo GUH_CCUSTO para :  Inlcui' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GWF      Alteração   28-set-11   Alterar o campo GWF_CRDPC para ser um campo do tipo combobox, 1=Sim;2=Não. Assim como já é feito no campo GWF_CRDICM.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GUJ      Alteração   10-set-11   Adiconar a opção "Libera" ao campo GUJ_ACAO .' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW6      Alteração   17-out-11   Alterado o folder do campo GW6_MOTFIN para "Outros"' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GWF      Alteração   20-out-11   Modificado o folder dos campos de crédito para o folder "Impostos".GWF_CRDPC -> Folder = 2 (impostos)GEF_CRDICM -> Folder = 2 (impostos)"' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW1      Alteração   21-out-11   Criado Folder "Complementar" e adicionados todos os campos que não pertencem a aba geral a aba complementar.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GWL      Alteração   3-nov-11    Adicionado aos índices "1" e "2" da tabela GWL, o campo GWL_TPDC, no índice 1 foi colocado no final e no índice 2 logo antes do campo GWL_NROCO.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GUR      Alteração   7-nov-11    Alterado campo GUR_UFORI para não ser obrigatório.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW6      Alteração   8-nov-11    Corrigido o campo Filial(GW6_FILIAL), ele deve ser não usado como feito anteriormente, mas ele deve ser real e alterar, não obrigatório e tem que aparecer no struct do model. Pode-se tomar como base o campo de filial da tabela GW6_SITAPR da mesma tabela.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GV8      Alteração   8-nov-11    Colocado o campo GV8_PRIROT como não usado.'

		ElseIf cFun == "01"

			cDesc := 'GW9      Alteração    24-nov-11    Alteração para que o campo GW9_VLMOV fique com tamanho 12, decimais 2, e máscara @E 999,999,999.99' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW7      Alteração    25-nov-11    Alteração para que o campo GW7_VLMOV fique com tamanho 12, decimais 2, e máscara @E 999,999,999.99' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW8      Alteração    25-nov-11    Alteração da descrição do campo GW7_VLMOV para "Valor do Movimento"' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GWA      Alteração    26-nov-11    Colocado o campo GWA_CODLOT como não usado.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW6      Alteração    27-nov-11    Colocado o X3_WHEN do campo GW6_DSESPF como .F. para que fique sempre desabilitado. Ou colocá-lo como visualizar.'

		ElseIf cFun == "02"

			cDesc := 'GU3    Alteração    2-dez-11    Alteração para que os campos GU3_NMEMIT e GU3_NMFAN fiquem com tamanho 80 ao invés de 50.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'Tabelas com descrição de emitente    Criação    15-dez-11    Criação do grupo de campos para as descrições dos emitentes.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'Tabelas com descrição de emitente    Alteração    15-dez-11    Informado o grupo de campos para todos os campos de descrição de emitente.'


		ElseIf cFun == "03"

			cDesc := 'GUS    Alteração     5-dez-11    Colocado os campos GUS_CTFRET, GUS_DSCTFR, GUS_CCFRET, GUS_DSCCFR como usados. E modificado o título do campo GUS_CTFRET para "Transit Forn" e do GUS_CCFRET para "CC Transit"'


		ElseIf cFun == "04"

			cDesc := 'GWH    Alteração    16-dez-11     Colcar o lookup do campo GWH_EMISDC como "GU3", atualmente está o GU3GUC, que busca somente os emitentes que sejam clientes, porém, deve-se trazer todos os tipos de emitente.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GWH    Alteração    16-dez-11     Colocar valid nos campos da GWH por causa do programa de frete combinado.'


		ElseIf cFun == "05"

			cDesc := 'GW6    Alteração    22-dez-11    Alteração da situação do financeiro GW6_SITFIN, trocando a opção 5=Excluido para 5=Pendente Desatualização, e acrescentado opção 5 no "pertence" dos valids.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GWJ    Alteração    22-dez-11    Alteração da situação do financeiro GWJ_SITFIN, trocando a opção 5=Cancelada para 5=Pendente Desatualização, e acrescentado opção 5 no "pertence" dos valids.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW3    Alteração    22-dez-11    Alteração da situação do fiscal GW3_SITFIS, adicionando a opção 5=Pendente Desatualização. Alteração do campo GW3_SITREC para que o a situação 5= Não se Aplica seja igual a Pendente Desatualização e adicionado a opção 6=Não se Aplica, e acrescentado opção 5 no "pertence" dos valids.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW2    Alteração    22-dez-11    Alteração da situação do financeiro GW2_SITFIN, alterando a opção 5 para "Pendente Desatualização". Alteração do campo GW2_SITREC adicionando a situação 5= Pendente Desatualização e 6=Não se Aplica. Alteração do campo GW2_SITRH, adicionado opção 5 = Pendente Desatualização, e acrescentado opção 5 no "pertence" dos valids.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'Pergunte - GFEA067    Alteração    22-dez-11    Tipo de Integração não terá mais a opção "Ambos", "Ação" terá as opções Atualizar, Atualizar rejeitados, desatualizar.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'Pergunte - GFEA097    Alteração    22-dez-11    Retirada opções Não Enviados e Rejeitados, padronizado apenas com a pergunta "Ação" com as opções Atualizar, Atualizar rejeitados, desatualizar.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'Pergunte - GFEA098    Alteração    22-dez-11    Retirada opções Não Enviados e Rejeitados, padronizado apenas com a pergunta "Ação" com as opções Atualizar, Atualizar rejeitados, desatualizar.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'Pergunte - GFEA099    Alteração    22-dez-11    Retirada opções Não Enviados e Rejeitados, padronizado apenas com a pergunta "Ação" com as opções Atualizar, Atualizar rejeitados, desatualizar.'

		ElseIf cFun == "06"

			cDesc := 'Incluir no grupo de campos de  Emitente  os emitentes dos  perguntes  - GFEA050,GFEA055,GFEA056,GFEA057,GFEA062,GFEA064,GFEA065,GFEA067,GFEA070,GFEA070A,GFEA081,GFEA082,GFEA083,GFEA094,GFEA095,GFEA097,GFEA098,GFEA099,GFEA101,GFEA110,GFEA111,GFEA115,GFEA116,GFEA117,GFEA517,GFEC050,GFEC055,GFER032,GFER040,GFER050,GFER055,' + CRLF + ;
						'GFER061,GFER065,GFER070,GFER092,GFER100,GFER510'

		ElseIf cFun == "07"

			cDesc := 'GWF    Criação    29-dez-11   Criação do campo GWF_NROCO para relacionamento de ocorrências e Cálculos de Frete.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GWF    Criação    29-dez-11   Criação do índice pelo campo GWF_NROCO: GWF_FILIAL+GWF_NROCO+GWF_NRCALC.'

		ElseIf cFun == "08"

			cDesc := 'Parâmetros do GFE	   Alteração	28-dez-11   Alteradas as descrições dos seguintes parametros: MV_MOTCAN, MV_TPGERA, MV_CALDEV, MV_ISSAPI,  MV_CALREN, MV_CALSER, MV_TIPREG, MV_PFENTR, MV_OBNENT, MV_OBCOMP, MV_OBREEN, MV_OBDEV, MV_OBSERV, MV_DCOUT, MV_DCABE, MV_DCTOT, MV_DCNEG, MV_CFCONPG, MV_CFAGRUP, MV_CFVLFAT, MV_DEDINS,' + CRLF + ;
						'MV_DEDSES, MV_CADERP, MV_CADOMS, MV_CADFRO.'

		ElseIf cFun == "09"

			cDesc := 'Parâmetros do GFE	   Criação  	12-jan-12   Criados parâmetros MV_GFEBI01, MV_GFEBI02, MV_GFEBI03. Criação do pergunte GFEBI01. Criação do índice GWD_FILIAL+DTOS(GWD_DTCRIA). '

		ElseIf cFun == "10"

			cDesc := 'GWJ	Alteração	10-jan-12	Alterar o campo GWJ_DSEPRO  e GWJ_DSEPRE no X3_CONTEXTO e X3_VISUAL para V. '

		ElseIf cFun == "11"

			cDesc := 'Pergunte	Alteração	25-jan-12	Adicionado ao Pergunte GFEA050 os campos Transportador de ? e Transportador até ? . '

		ElseIf cFun == "12"

			cDesc := 'Consultas padrões da GU3 e GU7.	Alteração	30-jan-12	Alteração para que as consultas padrões de emitentes e cidades possuam a opção de busca pelo nome.'

		ElseIf cFun == "13"

			cDesc := 'GWN Alteração 31-jan-2012 Alterado o campo GWN_DISTAN para aceitar casas decimais.'

		ElseIf cFun == "14"

			cDesc := " 01-fev-2012 Criados parâmetros MV_GFEBI00. Criação do pergunte GFEBI00."

		ElseIf cFun == "15"

			cDesc := 'GW6,GWJ Criação 01-fev-2012 Criados os campos GW6_MATREX, GWJ_MATREX, GW2_MATREX. E o parâmetro MV_MATREX. Para ser enviado no XML com as faturas e pré-faturas.'

		ElseIf cFun == "16"

			cDesc := 'GW8  Criação  29-dez-2012   Criação do campo GW8_QTDALT nos Itens dos Documentos de Carga para informar o valor de Peso/Quantidade Alternativa.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
						'GV2  Alteração  29-dez-2012   Alteração para que o campo GV2_ATRCAL fique com as opções : 1=Peso Carg;2=Valor Carg;3=Qtd Itens;4=Volum Carg;5=Qtd Vols;6=Distancia;7=Qtd Entreg;8=Val Inform;9=Val Frete;10=Qtd/Peso Alter. E com validação: Pertence("1 2 3 4 5 6 7 8 9 10").' + CRLF + ;
						'---------------------------------------' + CRLF + ;
						'GV9  Alteração  29-dez-2012   Alteração do Campo GV9_ATRFAI para que fique com a lista de opções: 1=Peso Mercad.;2=Valor Mercad.;3=Qtde Itens;4=Volume Mercad.;5=Qtde Volumes;6=Dist. Percorrida;7=Qtde Entregas;10=Qtd/Peso Alter; E com valid igual a:  Pertence("1 2 3 4 5 6 7 10").'

		ElseIf cFun == "17"

			cDesc := 'GW6, GU3, SX6   Criação/Alteração   01-fev-2012    Criado o campo GU3_FATAUT (Gerar Fatura automaticamente). Alterado o X3_CBOX do campo para adicionar a opção 3=Sistema. E criado o parâmetro MV_DSESCT (Espécie Fatura Avulsa). Alterado o campo GW2_DSESCO para apenas poder visualizá-lo.'

		ElseIf cFun == "18"

			cDesc := 'Pergunte   Criação   15-fev-2012    Criado o pergunte (GFEX100) referente ao Monitor de Integrações.'

		ElseIf cFun == "19"

			cDesc := 'GV6   Alteração   28-fev-12   Alterado o campo GV6_INFFXA (Descrição da faixa), X3_BROWSE trocado de N para S. E no X3_INIBRW inserido o valor : GFEASEQFX(GV6->GV6_CDEMIT,GV6->GV6_NRTAB,GV6->GV6_NRNEG,GV6->GV6_CDFXTV).' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GV6   Alteração   28-fev-12   Alterado o campo GV6_INFROT (Descrição da rota), X3_BROWSE trocado de N para S. E no X3_INIBRW inserido o valor : GFEAINFROT(GV6->GV6_CDEMIT, GV6->GV6_NRTAB, GV6->GV6_NRNEG,GV6->GV6_NRROTA).'

		ElseIf cFun == "20"

			cDesc := 'GWN   Alteração   06-mar-12   Alterados os valids dos campos GWN_CDMTR GWN_CDMTR2 GWN_PLACAD GWN_PLACAT GWN_PLACAM e o Visual e Contexto para V e V' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GFEA052   Alteração   06-mar-12   Alteração do Pergunte' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GUU e GU8   Alteração   06-mar-12   Alteração e criação de Consulta Padrão GU8FIL GUUTRP'

		ElseIf cFun == "21"

			cDesc := 'Consulta padrão GUUMTR, Tabela GWN   Criação/Alteração   7-mar-12   Criada a consulta padrão GUUMTR para que motoristas do romaneio sejam filtrados conforme o transportador informado e traga motoristas sem transportador informado. Referenciada consulta padrão nos campos de motorista do romaneio GWN_CDMTR e GWN_CDMTR2.'

		ElseIf cFun == "22"

			cDesc := 'GUG   Alteração   13-mar-12   Aumento da precisão dos campos GUG_VOLUME e GUG_VOLOCU dos Unitizadores.'

		ElseIf cFun == "23"

			cDesc := 'Pergunte   Criação   14-mar-12   Criação dos Perguntes do GFER060 e GFER080'

		ElseIf cFun == "24"

			cDesc := 'GW3   Criação   15-mar-12   Criado o campo GW3_DTVNFT (Dt Vencto Fat), aba 3 habilitado somente quando o emitente do DF gera fatura automaticamente, para informar a Data de vencimento da Fatura gerada automaticamente.'

		ElseIf cFun == "25"

			cDesc := 'GVT   Criação   20-mar-12   Adicionado o campo GVT_CALCN, para informar se o Cálculo normal é obrigatório, opcional, ou se deve ser verificado no parâmetro MV_OBNENT.'

		ElseIf cFun == "26"

			cDesc := 'Pergunte   Alteração   4-abr-12   Adicionado parametros de Filial ao Pergunte do GFEX100 - Monitor de Integrações'

		ElseIf cFun == "27"

			cDesc := 'GW1,GW2,GW3,GW4,GWJ   Criação   02-abr-12   Retirada a faixa Região de/até do filtro de vinculação de Documentos de Carga (botão filtro da ação relacionada Doc. Carga),alterada a propriedade reservado dos campos GW1_FILIAL,GW2_FILIAL,GW3_FILIAL,GW4_FILIAL,GWJ_FILIAL para "À".'

		ElseIf cFun == "28"

			cDesc := 'GW3   Alteração   4-abr-12   Alteração do X3_WHEN do campo GW3_DTEMIS para habilitar somente quando for inclusão. X3_WHEN = Inclui'

		ElseIf cFun == "29"

			cDesc := 'GWD   Alteração   11-abr-12   Alterar o tamanho do campo GWD_DSOCOR de 50 para 70 conforme layout EDI OCOREN.'

		ElseIf cFun == "30"

			cDesc := '---------------------------------------' + CRLF + ;
					 'Esse compatibilizador será executado automaticamente pelo sistema.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW0   Criação   18-abr-12   Adicionados os campos GW0_CHAR01, GW0_CHAR02, GW0_CHAR03, GW0_CHAR04, GW0_CHAR05, GW0_NUM01, GW0_NUM02, GW0_NUM03, GW0_NUM04, GW0_NUM05, GW0_MEMO01, GW0_DATA01 na tabela GW0 para o programa de compatibilizadores.'

		ElseIf cFun == "31"

			cDesc := 'GWN   Alteração   16-abr-12   Adicionada opção 4=Sistema no campo GWN_ORI.'

		ElseIf cFun == "32"

			cDesc := 'GWD   Criação   29-mar-12   Adicionado o campo GWD_ACAODC, GWD_ACAODF, GWD_CDTRP, GWD_NMTRP. E criação do índice 5 por Filial + Situacao + Tipo + Transportador + Ocorrencia' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GWU   Criação   29-mar-12   Adicionado o índice por Transp + Filial + Tipo Docto + Emisso + Serie + Numero Docto + Seq.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GU5   Criação   29-mar-12   Alterado as descrições dos campos para Ação DC e Ação DF. E valores dos combos para 1=Cancelar;2=Nenhuma e 1=Nenhuma;2=Alertar;3=Bloquear respectivamente.'

		ElseIf cFun == "33"

			cDesc := 'GFEI001   Criação   18-abr-12   Adicionado pergunte GFEI001.'

		ElseIf cFun == "34"

			cDesc := 'SX6   Criação   24-abr-12   Criados os paramentros MV_GFEI11,MV_GFEI12,MV_GFEI13,MV_GFEI14,MV_GFEI15,MV_GFEI16,MV_GFEI17,MV_GFEI18,MV_GFEI19,MV_DSDTAP e MV_DSDTRE.'

		ElseIf cFun == "35"

			cDesc := 'GVT   Criação   11-mai-12   Adicionado os campos GVT_FORMN, GVT_QTALG, GVT_ZEROS na espécie do Documento de Frete para tratar o formato da numeração.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW3   Criação   11-mai-12   Adicionado índice por Filial + Espécie + Emissor + Número + Série + Data de Emissão.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'SX6   Criação   11-mai-12   Adicionado o parâmetro MV_GFEVLDT para verificar a unicidade do Documento de Frete.'

		ElseIf cFun == "36"

			cDesc := 'SX6   Criação   11-mai-12  Adicionado o parâmetro MV_GFETAB1 que impede o cadastramento de mais de uma estrutura de tabelas de frete para o mesmo transportador.'

		ElseIf cFun == "37"

			cDesc := 'MV_GFEPC   Criação   24-mai-12   Criado o parâmetro MV_GFEPC para controlar o crédito de PIS/COFINS.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW3   Alteração   24-mai-12   Alteração nos campos GW3_CRDPC e GW3_CRDICM, para que tenham início padrão em branco e fiquem desabilitados na inclusão, pois seus valores serão atribuídos automaticamente na confirmação.'

		ElseIf cFun == "38"

			cDesc := 'GFEI001   Alteração   25-mai-12   Adicionado faixa de Romaneio no Pergunte GFEI001.'

		ElseIf cFun == "39"

			cDesc := 'GWN   Criação/Alteração   4-jun-12   Adicionado o campo GWN_MTCALC, e alterada as opções do campo GWN_CALC. Para possuir as novas opções de 1=Calculado com Sucesso;2=Não Calculado;3=Tentativa sem sucesso;4=Necessita recálculo.'

		ElseIf cFun == "40"

			cDesc := 'GU3   Criação/Alteração   12-jun-12' + CRLF + ;
					 '-Retirada a obrigatoriedade do campo GU3_MVTERC;' + CRLF + ;
					 '-Alterado o tírulo do Campo GU3_ANTT para RNTRC e alterado o tamanho de 12 para 14 e When = GFEA015ANT();' + CRLF + ;
					 '-Criado campo GU3_CATTRP (Categoria);' + CRLF + ;
					 '-Criado campo GU3_MODAL (Modal);' + CRLF + ;
					 '-Retirada a pasta "Autônomo" do formulário da GU3;' + CRLF + ;
					 '-Alterado o campo GU3_FRCOMB para ficar com título: "Negoc Frete" e lista de opções: 1=Permite Combinar;2=Somente com Tabela.'

		ElseIf cFun == "41"

			cDesc := 'GWM,GWA,GW8,GWK,GW9,GW7   Criação/Alteração   25-jun-12   Criação dos campos GWM_VLINA1,GWM_VLINE1,GWM_VLIRR1,GWM_VLSES1,GWM_VLISS1,GWM_VLICM1,GWM_VLPIS1,GWM_VLCOF1,' + ;
					 'GWM_VLFRE1,GWM_VLINA2,GWM_VLINE2,GWM_VLIRR2,GWM_VLSES2,GWM_VLISS2,GWM_VLICM2,GWM_VLPIS2,GWM_VLCOF2,GWM_VLFRE2,' + ;
					 'GWM_VLINA3,GWM_VLINE3,GWM_VLIRR3,GWM_VLSES3,GWM_VLISS3,GWM_VLICM3,GWM_VLPIS3,GWM_VLCOF3,GWM_VLFRE3 para armazer o ' + ;
					 'rateio com todos os critérios. Também criado o campo GWM_UNINEG, GW7_UNINEG, GW9_UNINEG, GWK_UNINEG, GWA_UNINEG, ' + ;
					 'GW8_UNINEG para que seja feito o rateio contábil e as movimentações por Unidade de Negócio dos itens. ' + ;
					 'Com isso foi alterado o índice único da tabela GWM para GWM_FILIAL+GWM_TPDOC+GWM_CDESP+GWM_CDTRP+GWM_SERDOC+GWM_NRDOC+DTOS(GWM_DTEMIS)+GWM_CDTPDC+GWM_EMISDC+GWM_SERDC+GWM_NRDC+GWM_GRPCTB+GWM_SEQGW8, ' + ;
					 'para que tenha o novo campo criado GWM_SEQGW8 com a numeração do item, e também será salvo a descrição do item no campo GWM_ITEM.'

		ElseIf cFun == "42"

			cDesc := 'SX1   Alteração   26-jun-12   Alterados os perguntes GFEA040, GFEA055, GFEA056, GFEA057, GFEA067, GFEA070, GFEA094, ' + ;
					 'GFEA096, GFEA097, GFEA098, GFEA110, GFEA111, GFEA116, GFEA117, GFEC050, GFEC055, GFER040, GFER050, GFER055, GFER070, ' + ;
					 'GFER090, GFER091, GFER092, GFER093 para que possuam grupo de campo de Filial(033).'

		ElseIf cFun == "43"

			cDesc := 'SX7 - Criação 02-jul-2012' + CRLF + ;
					 'Criados gatilhos para os campos GW3_CDDEST e GW3_CDREM na inclusão do Doc Frete, para trazer sugerido o CFOP.'

		ElseIf cFun == "44"

			cDesc := 'SX1(Perguntas)-GFEA050   Alteração   09-jul-2012   Adicionada a busca por Unidade de Federação e Região Comercial ' + ;
					 'no pergunte do filtro dos Documentos de Carga do Romaneio.'

		ElseIf cFun == "45"

			cDesc := 'GW3, GW8   Alteração/Criação   13-jul-12   Alteração do título do campo GW8_TRIBP para "Tributa PIS/COFINS", pois, ' + ;
						'foi unificado em apenas um campo se o item faz parte da base de cálculo do PIS/COFINS. Também adicionado gatilho 002 para' + ;
						' o campo GW3_CDESP para que preencha o campo GW3_TPIMP informando o tipo de imposto.'

		ElseIf cFun == "46"

			cDesc := 'GU1   Criação   18-jul-12   Criação dos campos GU1_TPGRP e GU1_ORIGEM no cadastro de Grupo de Emitente.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GU3   Criação   18-jul-12   Criados os campos GU3_CDGRED e GU3_CDGRGL no cadastro de emitente, para Grupo de Emitente para EDI e Gerencial.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'Pergunte(GFEA110)   Criação   18-jul-12   Alterado o Pergunte GFEA110 para que possua o campo de Grupo de Transportador, gerando os arquivos de EDI pelos transportadores do grupo informado.'

		ElseIf cFun == "47"

			cDesc := 'SX3 - Alteração   25-jul-2012   Alterada validação do campo GWN_CDTPOP.'

		ElseIf cFun == "48"

			cDesc := 'GW6   Criação/Alteração   31-jul-2012   Alteração do índice 1 da GW6 para que tenha a data de emissão, e criado o índice 2 para a busca ordenada de forma que seja possível buscar na ordem de Número+Série+Data de emissão.'

		ElseIf cFun == "49"

			cDesc := 'GW3   Criação   17-ago-2012   Criação do gatilho para o campo GW3_VLDF para trazer automatico o valor da base do imposto no campo GW3_BASIMP'

		ElseIf cFun == "50"

			cDesc := 'GWF   Criação/Alteração   21-ago-2012   Alteração do índice 3 da tabela GWF para tirar o GWF_FILIAL ser a partir do GWF_FILPRE. Alteração do campo de filial da GWF para que apareça em tela.'

		ElseIf cFun == "51"

			cDesc := 'GW3   Criação   28-ago-2012   Inclusão do gatilho sequência 002 para o campo GW3_EMISDC, chamando a função GFEA65GTRB().'

		ElseIf cFun == "52"

			cDesc := 'GW1   Alteração   28-ago-2012   Alterado o tipo do campo GW1_QTVOL de "Alterar" para "Visualizar".'

		ElseIf cFun == "53"

			cDesc := 'GWJ   Alteração   28-ago-2012   Alterado índice 7 da GWJ para não utilizar o GWJ_FILIAL.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'GW3   Alteração   28-ago-2012   Alterado índice 8 do GW3 para não utilizar o GW3_FILIAL.'

		ElseIf cFun == "54"

			cDesc := 'GW1   Alteração   28-ago-2012   Alterado o tipo do campo GW1_QTVOL de "Alterar" para "Visualizar".'

		ElseIf cFun == "55"

			cDesc := 'GXG, GXH, GXI, GXJ, GXL   Alteração   27-Set-2012   Melhorias do EDI.'

		ElseIf cFun == "56"

			cDesc := 'GW1   Criação     25-set-2012   Criado campo GW1_NFE, adicionado uma terceira opção no GW1_USO, adicionado indice pelo GW1_NFE.'

		ElseIf cFun == "57"

			cDesc := 'GWF   Criação   21-set-2012   Adicionado o campo GWF_ADICIS que indica se adiciona ISCMS ou ISS no frete.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 'SXB(GWUFC)   Criação   21-set-2012   Criada consulta padrão por trecho para retornar referência ao Documento de Carga.'

		ElseIf cFun == "58"

			cDesc := 'GU6, GU9	Criação    08-oct-2012   Inclusão de validação de chave duplicada para os campos GU6_CDMOT e GU9_NRREG.'

		ElseIf cFun == "59"

			cDesc := 'GWU	Alteração    09-oct-2012   Desativação dos campos Data e Hora de entrega (GWU_DTENT e GWU_HRENT)'

		ElseIf cFun == "60"

			cDesc := 'GUX	Alteração	11-oct-2012	Alteração da picture do campo E-mail do Usuário (GUX_EMAUSR) no Cadastro de Aprovadores de Tabela'

		ElseIf cFun == "61"

			cDesc := 'GWN	Criação    11-oct-2012   Criação do campos GWN_RASTR para informar o código do rastreamento.'

		ElseIf cFun == "62"

			cDesc := 'GWA	Alteração  15-oct-2012   Tradução do código de transação do movimento contábil e alteração do título da aba Movimentos Contábeis para Lançamentos Contábeis.'

		ElseIf cFun == "63"

			cDesc := 'GW1	Alteração  17-oct-2012  Inclusão da opção "Sinistrada" no status de documento de carga.'

		ElseIf cFun == "64"

			cDesc := 'GUH 	Alteração  24-oct-2012  Validação na busca de centro de custo por conta contábil relacionada.' + CRLF + ;
					 '---------------------------------------' + CRLF + ;
					 '- Remoção de tela de mensagem ao salvar centro de custo.'
		ElseIf cFun == "65"

			cDesc := 'GW2 	Criação  30-oct-2012 Criação do campo código identificador da operação de transporte (campo CIOT).'

		ElseIf cFun == "66"

			cDesc := 'GW3, GVT 	Alteração  19-nov-2012 Inclusão da opção 6=Nao se aplica no campo GW3_SITFIS e inclusão da opção 3=Nenhum no campo GVT_TPIMP.'

		ElseIf cFun == "67"

			cDesc := 'SX6 	Criação  23-nov-2012 Inclusão do parâmetro MV_GFECRIC para indicar o direito ao crédito do ICMS Frete do Embarcador.'

		ElseIf cFun == "72"

			cDesc := 'GW3	Alteração  10-dec-2012   Inserção de data de vencimento de fatura em documentos de frete (GFEA065) onde o emissor selecionado não esteja habilitado para gerar fatura de forma automática.'

		ElseIf cFun == "74"

			cDesc := 'GW3,GW6,GWD 	Alteração  12-dec-2012   Melhoria realizada para possibilitar a visualização da origem da entrada dos documentos de frete, faturas e registros de ocorrências.'
		ElseIf cFun == "75"

			cDesc := 'GWN 	Alteração  13-dec-2012   Alteração nos campos GWN_DTIMPL e GWN_HRIMPL para que se tornem editáveis.'

		ElseIf cFun == "76"

			cDesc := 'GUF 	Alteração  13-dec-2012   Alteração na Consulta padrão do campo GUF_CCFRET.'


		ElseIf cFun == "77"

			cDesc := 'GU3 Alteração  17-dec-2012   Alteração na consulta padrão de transportadores.'

		ElseIf cFun == "78"

			cDesc := 'GWI 	Criação  17-dec-2012   Criação dos campos GWI_BASICM e GWI_BASPIS.'


		ElseIf cFun == "79"

			cDesc := 'SX1 Alteração  17-dec-2012   Alteração do pergunte da tela de envio de pre fatura EDI - Remoção dos campos "Limite de", "Limite ate".'


		ElseIf cFun == "81"

			cDesc := 'SX6 Inclusão  16-jan-2013   Inclusão de um novo paramêtro para a espécie de Conhecimentos Eletronicos integrados via EDI.'

		ElseIf cFun == "82"

			cDesc := 'GU8 Alteração  16-jan-2013   Alteração da validação(X3_VALID) do campo GU8_PLACA.'

		ElseIf cFun == "83"

			cDesc := 'SX3 Alteração  28-jan-2013   Alteração do X3_PICTURE do campo GWN_CDCLFR.'

		ElseIf cFun == "84"

			cDesc := 'GX4 Alteração  30-jan-2013   Alteração do X7_REGRA do campo GX4_QTPESO' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GV6 Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GV6_USUATU' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GV9 Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GV9_USUCRI' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GVA Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GVA_USUCRI' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GVL Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GVL_USUAR' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GVP Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GVP_NOMUSR' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GW2 Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GW2_USUCRI' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GW3 Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GW3_USUIMP' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GWD Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GWD_USUCRI' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GFW Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GWF_USUCRI' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GWJ Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GWJ_USUIMP' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GWN Alteração  30-jan-2013   Alteração do X3_RELACAO e X3_INIBRW do campo GWN_USUIMP' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GWO Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GWO_USRAJU e GWO_USAPRP' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GWV Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GWV_USUCRI' + CRLF + ;
					  '---------------------------------------' + CRLF + ;
					  'GX3 Alteração  30-jan-2013   Alteração do X3_RELACAO do campo GX3_USUCRI.'

		ElseIf cFun == "85"

			cDesc := 'GV2 Alteração  31-jan-2013   Alteração do X3_CBOX, X3_XBOXSPA e X3_XBOXENG do campo GV2_ATRCAL para a opção 8=Val Fixo.'

		ElseIf cFun == "86"

			cDesc := 'GU3TRP Alteração  01-fev-2013   Alteração da consulta padrão de transportadores, índices definidos incorretamente.'

		ElseIf cFun == "87"

			cDesc := 'GW3_PDGFRT e GW3_ICMPDG  Criação  06-fev-2013   Criação de gatilhos para o cálculo de ICMS referente a pedágio.'

		ElseIf cFun == "89"

			cDesc := 'Pergunte GFEA052  Alteração  06-fev-2013   Altreração da validação dos campos Motorista, Motorista 2, Placa Dianteira, Placa Traseira e Placa Meio'

		ElseIf cFun == "90"

			cDesc := 'GXL  Alteração 07-fev-2013   Alteração no grupo dos campos GXL_FILOCO e GXL_FILDC.'

		ElseIf cFun == "91"

			cDesc := 'Campo GW6_VLISRE  Criação  07-fev-2013   Criação do campo GW6_LVISRE - ISS Retido na Fatura'

		ElseIf cFun == "94"

			cDesc := 'Pergunte GFEA050  Criação/Alteração  19-fev-2013   Inclusão do Paramêtro Tipo Frete e inclusão do Help em todos os campos.'

		ElseIf cFun == "95"

			cDesc := 'GW3  Criação/Alteração  20-fev-2013   Inclusão de gatilho nos campos GW3_EMISDF,	GW3_NRDF, GW3_DTEMIS, para sugestão de preenchimento da chave CT-e'

		ElseIf cFun == "96"

			cDesc := 'GWN  Criação  21-fev-2013   Inclusão de gatilho no campo GWN_CEPD.'

		ElseIf cFun == "97"

			cDesc := 'Alteração  27-fev-2013   Perguntes: GFER040,GFER050, GFER060, GFER080, GFER055, GFER065, GFER090, GFER092, GFER093 '

		ElseIf cFun == "98"

			cDesc := 'Inclusão  01-Mar-2013   Inclusão do perguntes GFER094 para o relatório Documento de Carga sem Provisão.'

		ElseIf cFun == "A0"

			cDesc := 'Alteração  05-Mar-2013   Inclusão da opção 3 "Em desuso" na tabela de grupos para rateio, tabela GUF.'

		ElseIf cFun == "A1"

			cDesc := 'Alteração  06-Mar-2013   Alteração do campo GWU_CDTRP para que não seja obrigatório.'

		ElseIf cFun == "A2"

			cDesc := 'Alteração  11-Mar-2013   Alteração do valid do campo GU3_IDFED.'

		ElseIf cFun == "A3"

			cDesc := 'Alteração  19-Mar-2013   Alteração do X3_WHEN do campo GWN_CDTRP, validação de desabilitação.'

		ElseIf cFun == "A4"

			cDesc := 'Inclusão   19-Mar-2013   Adicionado os parâmetros MV_WSGFE e MV_WSINST referente a configuração da nova integração Datasul.'

		ElseIf cFun == "A5"

			cDesc := 'Alteração   22-Mar-2013   Alteração do Filtro da consulta padrão GWUFC.'

		EndIf
	EndIf

Return cDesc

//----------------------------------------------

Function GFEU115ATU(cFun)

	If !GFEU115VER()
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

Static Function GFEU115VLD(aFunc, cMsg)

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

Static Function GFEU115CHK(aFunc)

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

Function GFEU115VER()

	Local aStruct

	dbSelectArea("GW0")

	aStruct := GW0->( dbStruct() )

	If AScan(aStruct, {|x| x[1] == "GW0_DATA01"}) == 0

		Return .F.

	EndIf

Return .T.

//----------------------------------------------

Function GFEU115CAD(cFunc, cMsg)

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

Static Function GFEU115DAT()

	Local aFun := GFEU115FUN()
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

Static Function GFEU115FUN()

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

//----------------------------------------------
// Inclusão manual dos updates GFEU115A e GFEU115B
//----------------------------------------------
Static Function IncluiAB(cVers, aVer, nFolder, lAtual, cAli, nOrdem)

	Local aFun := {'U_GFEU115A', 'U_GFEU115B'}
	Local nCnt := 0
	Local nI

	dbSelectArea("GW0")
	GW0->( dbSetOrder(1) )

	For nI := 1 To Len(aFun)

		If FindFunction(aFun[nI])

			cFun  := aFun[nI]

			If GW0->( dbSeek(Space(Len(xFilial("GW0"))) + PadR("GFEUMAN", TamSX3("GW0_TABELA")[1]) + PadR(cFun, TamSX3("GW0_CHAVE")[1])) )
				dExec := GW0->GW0_DATA01
				cUsu  := GW0->GW0_CHAR01
			Else
				dExec  := CToD("  /  /    ")
				cUsu   := "---"
				lAtual := .F.
			EndIf

			RecLock(cAli, .T.)
				(cAli)->FUN   := cFun
				(cAli)->EXEC  := dExec
				(cAli)->USU   := cUsu
				(cAli)->MEMO  := "Memo"
				(cAli)->CLR   := Iif((nCnt % 2) == 0,"1","2")
				(cAli)->VER   := cVers
				(cAli)->CHECK := Iif(aVer[nFolder,3], .T., .F.)
				(cAli)->ORD   := nOrdem++
			MsUnlock(cAli)

			nCnt++

		EndIf

	Next

Return