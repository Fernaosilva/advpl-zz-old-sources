#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBINFO.CH"
/*
{Protheus.doc} AGRUPD
Programa para mostrar as funções de update em um grid dinamicamente

@sample
AGRUPD()

@author Alexandre Cuchi
@since 30/06/2014
@version 1.0
*/

Main Function AGRUPD()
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

		//Escolhe as versoes e tamanhos
		Private aVer := {  {"UPDADA","Contrato"  									,"U_"},;
					       {"UPDADB","Itens Contrato de Parceria" 					,"U_"},;
					       {"UPDDX0","Itens Romaneio de Entrada" 					,"U_"},;
					       {"UPDDX1","Cabecalho do Layout"  						,"U_"},;
					       {"UPDDX2","Colunas do Lay-out"		 					,"U_"},;
					       {"UPDDX3","Unidade de Beneficiamento"					,"U_"},;
					       {"UPDDX4","Cadastro S.A.I." 		 						,"U_"},;
					       {"UPDDX5","Cadastro de Balanca"  						,"U_"},;
					       {"UPDDX6","Cadastro Usuario x Balanca" 					,"U_"},;
					       {"UPDDX7","Importação HVI" 								,"U_"},;
					       {"UPDDX8","Produtores"       							,"U_"},;
					       {"UPDDX9","Pesagens Avulsas"     						,"U_"},;
					       {"UPDDXA","Tipos de Classificacao"  						,"U_"},;
					       {"UPDDXB","Relacionamentos Fardao/Produção"				,"U_"},;
					       {"UPDDXC","Percentuais Separação"  						,"U_"},;
					       {"UPDDXD","Blocos"  			           					,"U_"},;
					       {"UPDDXE","Cadastro de Conjuntos"  						,"U_"},;
					       {"UPDDXF","Itens Adicionais do Conjunto" 				,"U_"},;
					       {"UPDDXI","Fardos de Algodao em Pluma"  					,"U_"},;
					       {"UPDDXJ","Cadastro de Romaneio Classificação" 			,"U_"},;
					       {"UPDDXK","Itens Romaneio Classificação" 				,"U_"},;
					       {"UPDDXL","Cadastro de Fardoes"  	 					,"U_"},;
						   {"UPDDXM","Romaneio de Entrada"  						,"U_"},;
					       {"UPDDXN","Cadastro de Instrução de Embarque"  			,"U_"},;
					       {"UPDDXO","Itens da Instrucao de Embarque"  				,"U_"},;
					       {"UPDDXP","Cadastro de Reservas do Contrato"				,"U_"},;
					       {"UPDDXQ","Itens da Reserva"								,"U_"},;
						   {"UPDDXR","Programação de Embarque"						,"U_"},;
					       {"UPDDXS","Romaneio de Saída"  							,"U_"},;
					       {"UPDDXT","Itens Romaneio de Saída"  					,"U_"},;
					       {"UPDNJU","Safra"	    								,"U_"},;
					       {"UPDNK9","Historico de Aprovacoes" 						,"U_"},;
					       {"UPDNKD","Tipo de tratamento semente" 					,"U_"},;
					       {"UPDNKE","Controle Offline"           					,"U_"},;
					       {"UPDNKF","Usuario X Un Beneficiamento"					,"U_"},;
					       {"UPDNKV","Usuários X Análise de Lote" 					,"U_"},;
					       {"UPDNKW","Produto X Documentos"    						,"U_"},;
					       {"UPDNKX","Documento"    								,"U_"},;
					       {"UPDNKY","Configuracao Impressao Documento"				,"U_"},;
					       {"UPDNP0","Classes da Cultura"     						,"U_"},;
					       {"UPDNP3","Culturas"      								,"U_"},;
					       {"UPDNP4","Cultivares"       							,"U_"},;
					       {"UPDNP7","Peneiras"       								,"U_"},;
					       {"UPDNP8","Engenheiros"       							,"U_"},;
					       {"UPDNP9","Lotes de Sementes"     						,"U_"},;
					       {"UPDNPE","Amostra do Lote de Sementes"  				,"U_"},;
					       {"UPDNPG","Autorização de Carregamento"  				,"U_"},;
					       {"UPDNPH","Itens Da Aut. De Carregamento"				,"U_"},;
					       {"UPDNPM","Ordem De Carregamento"    					,"U_"},;
					       {"UPDNPN","Itens da Ordem de Carregamento"				,"U_"},;
					       {"UPDNPT","Tipo de Análise"      						,"U_"},;
					       {"UPDNPU","Variaveis de Análise"    						,"U_"},;
					       {"UPDNPV","Cadastro de Layout Análise"   				,"U_"},;
					       {"UPDNPW","Campos do Layout de Análise"  				,"U_"},;
					       {"UPDNPX","Resultado de Análise"    						,"U_"},;
					       {"UPDSD3","CODSAF na  SD3"    							,"U_"},;
					       {"UPDSX6","Parametros UBA/UBS "    						,"U_"},;
					       {"UPDNN2","Ajuste descrição dos status dos talhões"		,"U_"},;
					       {"UPDNN3","Talhão"										,"U_"},;
					       {"UPDNN4","Variedade"                                    ,"U_"},;
					       {"UPDSB5","Complementos de Produtos"						,"U_"},;
					       {"UPDSX5","Tabela Padrão"								,"U_"},;
					       {"UPDSXB","Consulta Padrão"								,"U_"} }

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

					If !( lOpen := MyOpenSm0(.T.) )
						MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
						Exit
					EndIf

					SM0->( dbGoTo( aRecnoSM0[nI][1] ) )
					cEmp := SM0->M0_CODIGO
					cFil := SM0->M0_CODFIL
					RpcSetType( 3 )
					If RpcSetEnv(cEmp, cFil)

							dbSelectArea("SX2")
							SX2->(dbSetOrder(1))
							If !SX2->( dbSeek("NKZ") )
								dbCloseAll()
								U_UPDAGR00(cEmp,cFil)
								RpcSetType( 3 )
								RpcSetEnv(cEmp, cFil)
							EndIf

					    If !AGRUPDVER()

							dbCloseAll()
							RpcClearEnv()
							RpcSetType( 3 )
							RpcSetEnv( cEmp, cFil )
						EndIf

						cMarca := GetMark()

						aMKB := CriaEstrut(1)

						aCpMKB := CriaEstrut(2)

						If Select("cAli"+aVer[1,1]) == 0
							AAdd(aFolder, aVer[1,2])
							AAdd(aVerFold, aVer[1,1])

							&("cAli"+aVer[1,1]) := AGRCriaTab({aMKB,{"FUN"}})

							(&("cAli"+aVer[1,1]))->( dbGoTop() )
						EndIf

						Define MSDialog oDlg Title "Funções de Inovação" From 0, 0 To 330, 450 Pixel

							oPanel1 := tPanel():New(0,0,, oDlg,,,,,,31,15,.F.,.F.)
							oPanel1:Align := CONTROL_ALIGN_TOP

						    TSay():New(0, 65,{||"Atualização da Empresa : " + SM0->M0_CODIGO},oPanel1,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,200,20)

							oPanel2 := tPanel():New(0,0,, oDlg,,,,,,31,15,.F.,.F.)
							oPanel2:Align := CONTROL_ALIGN_ALLCLIENT

							oFolder := TFolder():New(100,0,{ aFolder[1]}, {aFolder[1]}, oPanel2,,,, .T., , 492, 222)
							oFolder:bChange := {|| }
							oFolder:Align := CONTROL_ALIGN_ALLCLIENT

							oPanel5 := tPanel():New(0,0,,oDlg,,,,,,31,15,.F.,.F.)
							oPanel5:Align := CONTROL_ALIGN_BOTTOM

							oFootAtu := TSay():New(4, 5,{|| "Todos os compatibilizadores foram aplicados." },oPanel5,,TFont():New('Arial',,-10,,.F.),,,,.T.,CLR_BLUE,CLR_WHITE,140,20)
							oFootDes := TSay():New(4, 5,{|| "Há compatibilizadores não executados!" },oPanel5,,TFont():New('Arial',,-10,,.T.),,,,.T.,CLR_RED,CLR_WHITE,140,20)
							oFootAtu:Show()
							oFootDes:Hide()
							oBtn  := tButton():New(3,185,"Fechar"  ,oPanel5,{|| oDlg:End()},30,10,,,,.T.)
						   	oBtn  := tButton():New(3,145,"Executar",oPanel5,{||IIF(AGRMANOK(SM0->M0_CODIGO, SM0->M0_CODFIL),.T.,Nil) },30,10,,,,.T.)

								cVers := aVerFold[1]

							    &("cDe"+cVers) := "U_" + cVers + "1"
							    &("cAte"+cVers) := Space(10)

							    oPanel3 := tPanel():New(0,0,, oFolder:aDialogs[1],,,,,,60,30,.F.,.F.)
							    oPanel3:Align := CONTROL_ALIGN_TOP
/*
							    TSay():New(3, 2,{||"De"},oPanel3,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,50,20)
							    &('TGet():New(3, 13,{|u| If(PCount()>0,cDe'+cVers+':=u,cDe'+cVers+')},oPanel3,40,8,"@! U_UPD' + cVers + 'XX",,,,,,,.T.,,,{|| .T.},,,,,,,cDe'+cVers+')')
*/
							    TSay():New(3, 35,{||"Pesquisa"},oPanel3,,TFont():New('Arial',,-12,,.T.),,,,.T.,CLR_BLACK,CLR_WHITE,50,20)
							    &('TGet():New(3, 69,{|u| If(PCount()>0,cAte'+cVers+':=u,cAte'+cVers+')},oPanel3,40,8,,{|u|FuncBusc(cAte'+cVers+',cAli'+aVer[1,1]+')},,,,,,.T.,,,{|| .T.},,,,,,,cAte'+cVers+')')

							    &('TBtnBmp2():New(02,05, 20, 20, "CHECKED"  , "CHECKED"  ,,,{|| FAZSEL("' + cVers + '",.T., cAli' + AllTrim(aVer[1,1]) + ' )}, oPanel3, "Selecionar"   ,, .T.)')
							    &('TBtnBmp2():New(02,35, 20, 20, "UNCHECKED", "UNCHECKED",,,{|| FAZSEL("' + cVers + '",.F., cAli' + AllTrim(aVer[1,1]) + ' )}, oPanel3, "Desselecionar",, .T.)')
							    &('TBtnBmp2():New(0 ,420, 25, 25, "SDUERASE" , "SDUERASE" ,,,{|| TABLEDEL("' + cVers + '")}, oPanel3, "Limpar",, .T.)')

							 	TSay():New(4, 162, {|| "Limpar histórico"}, oPanel3,, TFont():New('Arial',,-12,,.T.),,,, .T., CLR_BLACK, CLR_WHITE, 50, 100)

								&("oMark"+aVer[1,1]) := MsSelect():New( &("cAli"+cVers) ,'OK',,aCpMKB,,@cMarca,{25,0,125,226},,,oFolder:aDialogs[1])
								//&("oMark"+cVers):oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
								&("oMark"+aVer[1,1]+":oBrowse:bLDblClick := {|x,nCol| IIf(nCol == 4, TABLEMEMO('" + cVers + "'), TABLECHK('" + cVers + "'))}")

								&("oMark"+aVer[1,1]+":oBrowse:SetBlkBackColor({|| AGRUPDCLR('" + cVers + "')})")

								&("oMark"+aVer[1,1]):oBrowse:lHScroll := .F.
								&("oMark"+aVer[1,1]):oBrowse:Refresh()

							    Processa({|| TABLEFILL(cVers)}, "Carregando updates")

								oFolder:SetOption(1, .T.)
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
					//Final("Atualização realizada com sucesso!")
				EndIf
			EndIf
		EndIf
	Else
		Final("Atualização não Realizada.")
	EndIf
Return

//-------------------------------
Static Function CriaEstrut(nTipo)
	Local aCampos := {}
	If nTipo == 1

		 AAdd(aCampos,{"OK"   , "C", 2 , 0})
		 AAdd(aCampos,{"FUN"  , "C", 10, 0})
		 AAdd(aCampos,{"EXEC" , "D", 8 , 0})
		 AAdd(aCampos,{"MEMO" , "C", 5 , 0})
		 AAdd(aCampos,{"USU"  , "C", 63, 0})
		 AAdd(aCampos,{"CLR"  , "C", 1 , 0})
		 AAdd(aCampos,{"VER"  , "C", 3 , 0})
	Else

		 AAdd(aCampos,{"OK"  , NIL, ""          , ""  })
		 AAdd(aCampos,{"FUN" , NIL, "Função"    , "@!"})
		 AAdd(aCampos,{"EXEC", NIL, "Executada?", "@" })
		 AAdd(aCampos,{"MEMO", NIL, "Descrição" , ""  })
		 AAdd(aCampos,{"USU" , NIL, "Usuário "  , "@" })

	EndIf
Return aCampos
Static Function AGRUPDCLR(cVers)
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
	Local nX
	Local nPosiMemo := 0

	For nX:= 1 To Len(aVer)
		If aVer[nX,1] == AllTrim( SubStr( (cAli)->FUN,Len( aVer[nX,3] )+1 ) )
			nPosiMemo := nX
			Exit
		EndIf
	Next nX
	cTexto := IIf(nPosiMemo == 0,AGR115DS((cAli)->FUN),aVer[nPosiMemo,2])
	If Empty(cTexto)
		cTexto := "Não há descrição para esta função!"
	EndIf
	DEFINE MSDIALOG oDlg TITLE (cAli)->FUN From 0,0 To 18,70 OF oMainWnd
		@ 4, 006 SAY "Alterações realizadas neste update: " SIZE 130,7 PIXEL OF oDlg

	    oTMultiget1 := TMultiget():New(13,06,{|u|If(Pcount()>0,cTexto:=u,cTexto)},;
	                           oDlg,265,105,,,,,,.T.,,,,,,.T.)

		oButtonOK   := tButton():New(125,5,'OK',oDlg,{|| oDlg:End()},25,10,,,,.T.)

	ACTIVATE MSDIALOG oDlg CENTER
Return

//-------------------------------
/*/{Protheus.doc}AGRMANOK()

@author Alexandre Cuchi
@since 30/06/2014
@version 1.0

@param cCod := Codigo do registro a ser marcado
@param cFil := Codigo da Filial

/*/
Static Function AGRMANOK(cCod, cFil)
	Local aFunc := {}
	Local nI
	Local cMsg  := ""
	Local nVer
	Local cAli
	Local cEmpBkp := cEmpAnt
	Local cFilBkp := cFilAnt
	Local aBkpTab := {}

	For nVer := 1 To Len(aVerFold)

		cAli := &("cAli" + aVerFold[nVer])

		dbSelectArea(cAli)
		(cAli)->( dbGoTop() )

		While !(cAli)->( Eof() )

			AAdd(aFunc, {(cAli)->FUN, IsMark("OK", cMarca), (cAli)->EXEC, (cAli)->VER})
			AAdd(aBkpTab,{(cAli)->FUN,(cAli)->EXEC,(cAli)->USU,(cAli)->CLR,(cAli)->VER})
			(cAli)->( dbSkip() )
		EndDo

		(cAli)->( dbGoTop() )

	Next nVer

	If AScan(aFunc, {|x| x[2]}) == 0
		Tone()
		MsgInfo("Não foram selecionadas funções para executar!")
		Return .F.
	EndIf
	If MsgYesNo("Deseja executar as funções de update selecionadas?", "Aviso")

		AGRDelTab(&("cAli"+aVerFold[1]))

		lButOk := .T.

		For nI := 1 To Len(aFunc)

			dbCloseAll()
			RpcClearEnv()
			If aFunc[nI][2] .And. Empty(aFunc[nI][3])
				&(aFunc[nI][1] + "('" + cCod + "', '" + cFil + "')")// Aplicação do Update
				aFunc[nI][3] := .T. // caso aplicado o update recebe .T.
			Else
				aFunc[nI][3] := .F. // updates não aplicados recebem .F.
			EndIf

		Next nI
		// Alexandre José Cuchi
		//Marcar update como aplicado

		If MyOpenSm0(.T.)// Abre SIGAMAT.IMP

		AtuTab(@aBkpTab,cAli,@aFunc,cEmpBKP,cFilBkp)

		EndIf
	Else
		Return .F.
	EndIf

Return .T.

//------------------------------------------
Static Function AtuTab(aBkpTab,cAli,aFunc, cEmpBKP,cFilBkp)
	Local nI

	RpcSetType( 3 )
	RpcSetEnv(cEmpBkp, cFilBkp)// prepara ambiente com empresa e filial

	For nI := 1 To Len(aFunc) // Loop no array com o nome dos updates
		If aFunc[nI][3]
			AGRUPDATU(aFunc[nI][1] ) // Marcação dos updates
		EndIf
	Next nI
	// Remonta a tabela de funções
	cAli :=  AGRCriaTab({CriaEstrut(1),{"FUN"}},cAli)
	dbSelectArea("NKZ")
	// retorna as informações para a tabela
	For nI := 1 To Len(aBkpTab)
		RecLock(cAli,.T.)
			(cAli)->OK   := "  "
			(cAli)->FUN  := aBkpTab[nI,1]
			If( NKZ->( dbSeek(xFilial("NKZ") + PadR("AGRUMAN", TamSX3("NKZ_TABELA")[1]) + PadR(aBkpTab[nI,1], TamSX3("NKZ_UPDATE")[1])) ))
				(cAli)->EXEC := Date()
				(cAli)->USU  := NKZ->NKZ_NMCOMP
			Else
				(cAli)->EXEC := aBkpTab[nI,2]
				(cAli)->USU  := aBkpTab[nI,3]
			EndIf
			(cAli)->MEMO := "Memo"
			(cAli)->CLR  := aBkpTab[nI,4]
			(cAli)->VER  := aBkpTab[nI,5]
		(cAli)->( MsUnlock() )
	Next nI
	(cAli)->( dbGoTop() )
	AbKPtAB := {}
	aFunc   := {}
	&("oMark"+aVer[1,1]):oBrowse:Refresh()

Return
Static Function TABLEDEL(cVers)
	Local aAreaNKZ := NKZ->( GetArea() )

	Local cFilNKZ  := xFilial("NKZ")
	Local cAli := &("cAli" + cVers)
	Local nVer
	Private cTabela  := PadR("AGRUMAN", TamSX3("NKZ_TABELA")[1])

	If MsgYesNo("Deseja eliminar TODOS os históricos de execução (datas de execução) do compatibilizador selecionado em diante para poder reprocessá-los? " + ;
				"Este processo não desfaz as alterações de dicionário.", "Aviso")

		dbSelectArea("NKZ")
		NKZ->( dbSetOrder(1) )
		NKZ->( dbGoTop() )
		While !NKZ->( Eof() )

				RecLock("NKZ")
					dbDelete()
				NKZ->( MSUnlock() )

			NKZ->( dbSkip() )
		EndDo

		RestArea(aAreaNKZ)

		For nVer := 1 To Len(aVerFold)
			TABLEFILL(aVerFold[nVer])
			&("oMark"+aVerFold[nVer]):oBrowse:Refresh()
		Next nVer

	EndIf
Return Nil

//-------------------------------

Static Function TABLECHK(cVers, lMarck)
	Local cAli := &("cAli" + cVers)
	Default lMarck := IsMark("OK",cMarca)
	If !Empty((cAli)->EXEC)
		MsgInfo("Esse compatibilizador já foi executado, não poderá ser selecionado!")
		Return .F.
 	EndIf

	RecLock(cAli,.F.)
		(cAli)->OK := If(lMarck, " ", cMarca)
	MsUnlock(cAli)
Return

//-------------------------------

Static Function TABLEFILL(cVers)
	Local nVer    := 0
	Local cAli    := &("cAli" + cVers)
	Local oBrowse := &("oMark" + cVers)
	Local nIni    := 0
	Local cFun
	Local aFun
	Local dExec
	Local cUsu

	dbSelectArea(cAli)
	ZAP
	For nVer := 1 To Len(aVer)

		aFun := GetFuncArray("U_" + aVer[nVer,1] + "*")// Pesquisa e retorna array com as funções encontradas

		dbSelectArea("NKZ")
		dbSelectArea(cAli)

		NKZ->(dbSetOrder(1))
		(cAli)->( dbSetOrder(1) )

		For nIni := 1 To Len(aFun)

			If NKZ->( dbSeek(xFilial("NKZ") + PadR("AGRUMAN", TamSX3("NKZ_TABELA")[1]) + PadR(aFun[nIni], TamSX3("NKZ_UPDATE")[1])) )
				cExec := NKZ->NKZ_DTAPLI
				cUsu  := NKZ->NKZ_NMCOMP
				dExec := NKZ->NKZ_DTAPLI
			Else
				dExec := CToD("  /  /    ")
				cUsu  := "Sistema"

			EndIf
			If !(cAli)->( dbSeek(aFun[nIni]) )
				RecLock(cAli, .T.)
					(cAli)->FUN   := aFun[nIni]
					(cAli)->EXEC  := dExec
					(cAli)->USU   := cUsu
					(cAli)->MEMO  := "Memo"
					(cAli)->CLR   := IIf((nIni % 2) == 0, "1", "2")
					(cAli)->VER   := cVers
				MsUnlock(cAli)
			EndIf

		Next nIni
	Next nVer

	(cAli)->( dbSetOrder(1) )
	(cAli)->( dbGoTop() )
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

	If !MyOpenSm0(.T.)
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
	oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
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

	lChk :=  lTTrue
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

Static Function AGR115DS(cFun)
	Local cDesc := ""
	cFun := AllTrim(cFun)
	If cFun == 'U_UPAGR001'
		cDesc := "Compatibilizador UBA/UBS"
	EndIf
	If cFun == 'U_UPAGR0GF'
		cDesc := "Compatibilizador Bom Futuro/para deleta tabelas DXM, DXD"
	EndIf

Return cDesc

//----------------------------------------------

Function AGRUPDATU(cFun)
	If !AGRUPDVER()
		Return Nil
	EndIf

	dbSelectArea("NKZ")
	NKZ->( dbSetOrder(1) )
	If !NKZ->( dbSeek(xFilial("NKZ") + PadR("AGRUMAN", TamSX3("NKZ_TABELA")[1]) + PadR(cFun, TamSX3("NKZ_UPDATE")[1])) )
		RecLock("NKZ", .T.)
			NKZ->NKZ_FILIAL := Xfilial("NKZ")
			NKZ->NKZ_TABELA := "AGRUMAN"
			NKZ->NKZ_UPDATE := cFun
			NKZ->NKZ_NMCOMP := GetComputerName()
			NKZ->NKZ_DTAPLI := Date()
		NKZ->( MSUnlock() )
	EndIf

Return Nil

//----------------------------------------------

Function AGRUPDVER()

	Local aStruct

	dbSelectArea("NKZ")

	aStruct := NKZ->( dbStruct() )

	If AScan(aStruct, {|x| x[1] == "NKZ_DTAPLI"}) == 0

		Return .F.

	EndIf

Return .T.

//----------------------------------------------


Static Function AGRUDESDAT()

	Local aFun := AGRUDESFUN()
	Local nI

	For nI := 1 To Len(aFun)

		RecLock("NKZ", .T.)
			NKZ->NKZ_FILIAL := Xfilial("NKZ")
			NKZ->NKZ_TABELA := "AGRUMAN"
			NKZ->NKZ_UPDATE  := aFun[nI]
			NKZ->NKZ_NMCOMP := "Não informado"
			NKZ->NKZ_DTAPLI := Date()
		NKZ->( MSUnlock() )

	Next nI

Return

/*{Protheus.doc}
Criar a tabela temporária com base na estrutura informada
Recebe um array com duas posições
[1] Estrutura da tabela a ser criada (array)
[2] Indices da tabela a ser criada (array)
*/
Function AGRCriaTab(aArrStr,cAliasTab)

Local cFileTab  := CriaTrab(aArrStr[1]) // Cria o arquivo físico da tabela temporária com base na estrutura
Local aAlfa     := {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"}
Local nI        := 0

Default cAliasTab := GetNextAlias()	    // Obtem o alias para a tabela temporária
// Disponibiliza a tabela temporária para uso pelo programa
dbUseArea(.T.,,cFileTab,(cAliasTab),.F.)

// Cria o arquivo de indice para a tabela temporaria
For nI := 1 to len(aArrStr[2])
	IndRegua(cAliasTab, Left(cFileTab,7) + aAlfa[nI], aArrStr[2,nI],,, "Selecionando Registros...")
Next nI
dbClearIndex()
For nI := 1 to len(aArrStr[2])
	dbSetIndex(Left(cFileTab,7) + aAlfa[nI] + OrdBagExt())
Next nI

Return cAliasTab
/*------------------------------------------------------------------------
Elimina a tabela temporária e os respectivos índices
Recebe o alias da tabela a eliminar
------------------------------------------------------------------------*/
Function AGRDelTab(cAliasTab)

	Local cFileTab
	Local nQtdInd
	Local aFileInd := {} // Armazena os nomes completos dos arquivos de indice
	Local nI
	Local cTreePath
	Local aDelFiles
	// Valores do parâmetro de dbOrderInfo
	// 7  - Retorna o nome do arquivo de índice
	// 9  - Retorna a quantidade de índices do alias corrente
	// 20 - Retorna o nome completo (caminho e extensão) do arquivo de índices
	If Select(cAliasTab) > 0
		dbSelectArea(cAliasTab)
		cFileTab := dbInfo(DBI_FULLPATH)

		If Empty(cFileTab)
			Return .T.
		EndIf

		nQtdInd  := dbOrderInfo(9 /* DBOI_ORDERCOUNT */)

		// Em ambientes com LocalFiles=CTREE, dbOrderInfo(9) considera um índice a mais nas tabelas,
		// correspondente à ordem de inserção na tabela. Quando LocalFiles=ADS, este índice não é contado.
		// LocalFiles é uma opção do arquivo AppServer.ini, informada na sessão correspondente ao ambiente
		// que se quer utilizar.
		If ("CTREE"$RealRDD())
			nQtdInd--
		EndIf

		For nI := 1 to nQtdInd
			dbSetOrder(nI)
			aAdd(aFileInd, dbOrderInfo(20 /* DBOI_FULLPATH */))
		Next nI

		// Fecha e elimina o arquivo correspondente à tabela temporária
		USE

		cTreePath := GetSrvProfString("RootPath", "")

		If At(Lower(cTreePath), Lower(cFileTab)) > 0

			cTreePath := Substr(cFileTab, Len(cTreePath) + 1)

		EndIf

		FErase(cTreePath)

		If "CTREE" $ RealRDD()

			cTreePath := GetSrvProfString("StartPath", "") + "CTREEINT\"

			aDelFiles := Directory(cTreePath + FileNoExt(ATail(StrTokArr(cFileTab,"\"))) + "*.*")

			For nI := 1 To Len(aDelFiles)
				FErase(cTreePath + aDelFiles[nI][1])
			Next nI

		EndIf

		// Elimina os arquivos de índice da tabela temporária
		For nI := 1 to nQtdInd
			If "CTREE" $ RealRDD()
				cTreePath := GetSrvProfString("RootPath", "")
				If At(Lower(cTreePath), Lower(aFileInd[nI])) > 0
					cTreePath := Substr(aFileInd[nI], Len(cTreePath) + 1)
				EndIf
				FErase(cTreePath)
			Else
				FErase(aFileInd[nI])
			EndIf
		Next nI
	EndIf
Return .T.

Static Function FAZSEL(cVers ,lMark, cAli)
	dbSelectArea(cAli)
	(cAli)->(dbGoTop())
	While !(cAli)->( Eof() )
		TABLECHK(cVers,!lMark)
		(cAli)->(dbSkip())
	EndDo
	(cAli)->( dbGoTop() )
Return .T.

Static Function FuncBusc(cFun,cAli)
	Local lRet := .T.
	Local aAreaTemp := {}

	cFun := Upper(cFun)

	aAreaTemp := GetArea(cAli)

	dbSelectArea(cAli)
	If !(&("oMark"+aVer[1,1]):oBrowse:cAlias)->( dbSeek(cFun) )
		ReastArea(aAreaTemp)
	EndIf
	&("oMark"+aVer[1,1]):oBrowse:Refresh()

Return .T.