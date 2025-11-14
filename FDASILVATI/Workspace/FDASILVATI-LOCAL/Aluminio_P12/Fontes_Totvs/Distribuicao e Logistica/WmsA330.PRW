#INCLUDE "WMSA330.ch"  
#INCLUDE "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"

#DEFINE CRLF  Chr(13)+Chr(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ WMSA330 | Autor ³ Flavio Luiz Vicco        ³Data³10.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monitor de servico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAWMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function WmsA330()
Local nItem      := 0
Local nPos       := 0
Local cLine      := ""
Local cLinPE     := ""
Local cIndice    := ""
Local aTitCampos := {}
Local aRetCpos   := {}
Local aIndOrd    := {}
Local aObjects   := {}
Local aInfo      := {}
Local aSize      := {}
Local aPosObj    := {}
Local bBlock     := {||.T.}
Local oEnable    := LoadBitmap(GetResources(),"ENABLE")     // Executada
Local oDisable   := LoadBitmap(GetResources(),"DISABLE")    // Com Problemas
Local oAmarelo   := LoadBitmap(GetResources(),"BR_AMARELO") // Em Execucao
Local oAzul      := LoadBitmap(GetResources(),"BR_AZUL")    // A Executar
Local oPreto     := LoadBitmap(GetResources(),"BR_PRETO")   // Automatica
Local oMarron    := LoadBitmap(GetResources(),"BR_MARROM")  // Manual
Local oVazio     := LoadBitmap(GetResources(),"NADA")       // Vazio
Local nSeconds   := SuperGetMV('MV_WMSREFS', .F., 10)       // Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)
Local oOrdem
Local aButtons   := {}
Local nX         := 0

Private oMon
Private oLBox
Private oTimer
Private cCadastro := STR0001 // Monitor de Servicos
Private Inclui    := .F.
Private aPar330   := Array(15) // salva Parametros do Pergunte (mv_pa01,mv_par02,...,mv_par15)
Private aHeader   := {}
Private aCampos   := {}
Private aRecNo    := {}
Private aItens    := {}
Private aIndice   := {}
Private bLine     := {||.T.}
Private nIndSDB   := 8
Private nAcao     := 0
Private cReinAuto := Iif(GetVersao(.F.) >= '11' .AND. GetRpoRelease('R7'),SuperGetMV('MV_REINAUT', .F., 'N'),'N') // Indica se permite convocar atividade com problemas/ Interrompida
// Status referente ao campo DB_STATUS
Private cStatExec  := SuperGetMV('MV_RFSTEXE', .F., '1') // DB_STATUS indicando Atividade Executada
Private cStatProb  := SuperGetMV('MV_RFSTPRO', .F., '2') // DB_STATUS indicando Atividade com Problemas
Private cStatInte  := SuperGetMV('MV_RFSTINT', .F., '3') // DB_STATUS indicando Atividade Interrompida
Private cStatAExe  := SuperGetMV('MV_RFSTAEX', .F., '4') // DB_STATUS indicando Atividade A Executar
Private cStatAuto  := SuperGetMV('MV_RFSTAUT', .F., 'A') // DB_STATUS indicando Atividade Automatica
Private cStatManu  := SuperGetMV('MV_RFSTMAN', .F., 'M') // DB_STATUS indicando Atividade Manual
Private aStatus   := { cStatExec,cStatProb,cStatInte,cStatAExe,cStatAuto,cStatManu }

	If SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return WMSA332()
	EndIf
	
	dbSelectArea("SDB")
	If SDB->(FieldPos('DB_QTDLID'))<=0
		MsgInfo(STR0091,"INFO") // Campo DB_QTDLID não encontrado. Consulte chamado TPTSOT.
		Return Nil
	EndIf
	
	// Dimensoes Especificas
	aSize   := MsAdvSize()
	AAdd(aObjects, {100, 010, .T., .F.})
	AAdd(aObjects, {100, 100, .T., .T.})
	AAdd(aObjects, {100, 010, .T., .F.})
	aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 2, 2}
	aPosObj := MsObjSize(aInfo, aObjects, .T.)
	// Acrescenta itens no Prgunte
	AjustaSX1()
	// 1o. coluna obrigatoria para exibir o status
	AAdd(aCampos,"DB_STATUS")
	AAdd(aTitCampos, "")
	// Dicionario de dados
	SX3->(DbSetOrder(1))
	SX3->(dbSeek("SDB"))
	While SX3->(!Eof() .And. X3_ARQUIVO == "SDB")
		AAdd(aHeader,{	AllTrim(X3Titulo()),; //01
						AllTrim(SX3->X3_CAMPO),;	 //02
								SX3->X3_PICTURE,;	 //03
								SX3->X3_TAMANHO,;	 //04
								SX3->X3_INIBRW,;	 //05
								SX3->X3_BROWSE,;	 //06
								SX3->X3_CBOX,;	 //07
								SX3->X3_CONTEXT,;	 //08
								SX3->X3_TIPO } )	 //09
		If SX3->X3_BROWSE=="S"
			AAdd(aTitCampos, AllTrim(X3Titulo()))
			AAdd(aCampos,    AllTrim(SX3->X3_CAMPO))
		EndIf
		SX3->(dbSkip())
	EndDo
	// Indices SDB
	SIX->(DbSetOrder(1))
	SIX->(dbSeek("SDB"))
	While SIX->(!Eof() .And. INDICE == "SDB")
		AAdd(aIndice,SIX->(SixDescricao()))
		If IsDigit(SIX->ORDEM)     // se for numerico o conteudo do ORDEM assume ele mesmo, senao calcula o numero do indice (ex: "A" => 10, "B" => 11, "C" => 12, etc)
			AAdd(aIndOrd,Val(SIX->ORDEM))
		Else
			AAdd(aIndOrd,Asc(SIX->ORDEM)-55)
		EndIf
		SIX->(dbSkip())
	EndDo
	// Ponto de entrada para definir a ordem dos campos no mbrowse
	If	ExistBlock('WM330CPO')
		aRetCpos := ExecBlock('WM330CPO',.F.,.F.)
		If	ValType(aRetCpos)=="A"
			aTitCampos := {}
			aCampos    := {}
			AAdd(aCampos,"DB_STATUS") // 1o. coluna obrigatoria para exibir o status
			AAdd(aTitCampos, "")
			For nItem := 1 To Len(aRetCpos)
				If (nPos:=aScan(aHeader,{|x|x[02]==aRetCpos[nItem,2]}))>0
					AAdd(aTitCampos, aRetCpos[nItem,1])
					AAdd(aCampos,    aRetCpos[nItem,2])
				EndIf
			Next nItem
		EndIf
	EndIf
	
	AAdd( aButtons ,{ 'PESQUISA'  ,{|| WmsA330Vis()      } , STR0007 }) // Visualizar
	AAdd( aButtons ,{ 'RELATORIO' ,{|| WmsA330Rel()      } , STR0013 }) // Imprimir Atividade
	AAdd( aButtons ,{ 'Bloquear'  ,{|| Wmsa330Mnu( 1 )   } , STR0010 }) // Bloquear
	AAdd( aButtons ,{ 'AUTOM'     ,{|| WmsA330Mnu( 2 )   } , STR0008 }) // Reiniciar
	AAdd( aButtons ,{ 'ESTOMOVI'  ,{|| WmsA330Mnu( 3 )   } , STR0016 }) // Estornar
	AAdd( aButtons ,{ 'ReprRegra' ,{|| Wmsa330Mnu(5)     } , STR0105 }) // Reprocessar Regra
	AAdd( aButtons ,{ 'SDUCOUNT'  ,{|| WmsA330Pri()      } , STR0019 }) // Alterar Prioridade
	AAdd( aButtons ,{ 'BMPUSER'   ,{|| WmsA330Rhm()      } , STR0021 }) // Recurso Humano
	AAdd( aButtons ,{ 'FRTONLINE' ,{|| CBMonRF()         } , STR0079 }) // Monitor
	AAdd( aButtons ,{ 'CRITICA'   ,{|| WmsA330Msg()      } , STR0080 }) // Mensagem
	AAdd( aButtons ,{ 'sduprop'   ,{|| WmsA330Sel( .T. ) } , STR0023 }) // Selecionar
	AAdd( aButtons ,{ 'RELOAD'    ,{|| WmsA330Rfr( .T. ) } , STR0025 }) // Refresh
	AAdd( aButtons ,{ 'DBG09'     ,{|| WmsA330Leg()      } , STR0027 }) // Legenda de Status
	
	If	ExistBlock("WM330BUT")
		If	Valtype(aUsrBut := ExecBlock("WM330BUT",.F.,.F.)) == "A"
			For nX := 1 To Len(aUsrBut)
				AAdd( aButtons ,{ aUsrBut[nX,1] ,aUsrBut[nX,2] , aUsrBut[nX,4] })
			Next nX
		EndIf
	EndIf
	
	// Monta dinamicamente o CodeBlock do bLine
	cLine := " { "+;
	"If(aItens[oLBox:nAT,1]=='"+cStatExec+"',oEnable,"+;
	"If(aItens[oLBox:nAT,1]=='"+cStatProb+"',oDisable,"+;
	"If(aItens[oLBox:nAT,1]=='"+cStatInte+"',oAmarelo,"+;
	"If(aItens[oLBox:nAT,1]=='"+cStatAExe+"',oAzul,"+;
	"If(aItens[oLBox:nAT,1]=='"+cStatAuto+"',oPreto,"+;
	"If(aItens[oLBox:nAT,1]=='"+cStatManu+"',oMarron,oVazio))))))"
	
	// Ponto de entrada para definir cores da legenda do campo de STATUS no browser do monitor de servicos
	If ExistBlock("WM330COR")
		cLinPE := ExecBlock("WM330COR",.F.,.F., {cLine})
		If ValType(cLinPE) == "C"
			cLine := cLinPE
		EndIf
	EndIf
	
	For nItem := 2 To Len(aCampos)
		cLine += ", aItens[oLBox:nAT," + AllTrim(Str(nItem)) + "]"
	Next nItem
	cLine += " } "
	bLine := &( "{ || " + cLine + " }" )
	bBlock:= {||Afill(Array(Len(aCampos))," ")}
	AAdd(aItens,Afill(Array(Len(aCampos))," "))
	
	If	WmsA330Six('1',@nIndSDB)
		cIndice := aIndice[nIndSDB]
		DEFINE MSDIALOG oMon TITLE cCadastro From aSize[7],00 TO aSize[6],aSize[5] OF oMainWnd PIXEL
		// Indices
		@ aPosObj[1,1], aPosObj[1,2]+000 SAY STR0002 SIZE 53,7 OF oMon PIXEL // Ordem:
		@ aPosObj[1,1], aPosObj[1,2]+030 MSCOMBOBOX oIndice VAR cIndice ITEMS aIndice SIZE 180,09 OF oMon PIXEL
		oIndice:bChange := {||nIndSDB := aIndOrd[oIndice:nAt],WmsA330Rfr()}
		// Browse
		oLBox:=TWBrowse():New( aPosObj[2,1], aPosObj[2,2], aPosObj[2,4], aPosObj[2,3],/*bBlock*/,aTitCampos,/*aTamCpos*/,oMon,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oLBox:SetArray(aItens)
		oLBox:bLine := bLine
		oLBox:bLdblClick := {||WmsA330Visual()}
		// Temporizador/Refresh da tela
		oTimer:=TTimer():New((Iif(nSeconds <= 0, 3600, nSeconds) * 1000), {||WmsA330Rfr(.F.)},oMon)
		oTimer:lActive := .F.
		If	WmsA330Sel(.T.,.F.)
			SetKey(VK_F5 , {|| WmsA330Rfr(.T.)})
			SetKey(VK_F9,  {|| WmsA330Sld(.T.)})
			SetKey(VK_F10, {|| WmsA330Log()})
			SetKey(VK_F12, {|| WmsA330Sel(.T.)})
			ACTIVATE MSDIALOG oMon CENTERED ON INIT EnchoiceBar(oMon,{|| oMon:End() },{|| oMon:End() },, aButtons )
		Else
			oMon:End()
		EndIf
	EndIf
	SetKey(VK_F5 , {|| Nil})
	SetKey(VK_F9 , {|| Nil})
	SetKey(VK_F10, {|| Nil})
	SetKey(VK_F12, {|| Nil})
Return( Nil )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Mnu| Autor ³Flavio Luiz Vicco         ³Data³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta a EnchoiceBar da tela de Monitor de Servicos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function WmsA330Mnu( nMenu )
Local oBar
Local oMenu
Local bAction  := {||.T.}
Local aUsrBut  := {}
Local cButton  := ""
Local nX       := 0
Local nRowIni  := 0
Local nColIni  := 0

Default nMenu  := 1

	nRowIni := ( oMon:nTop   + 120 )
	nColIni := ( oMon:nRight - 120 )
	
	If nMenu == 1
		MENU oMenu POPUP
			MENUITEM STR0011 ACTION WmsA330Blq("1")	// Bloquear Atividade
			MENUITEM STR0077 ACTION WmsA330Blq("2")	// Bloquear Tarefa
			MENUITEM STR0078 ACTION WmsA330Blq("3")	// Bloquear Docto/Carga
		ENDMENU
	ElseIf nMenu == 2
		// Define Menu popup (botao Reiniciar)
		MENU oMenu POPUP
			MENUITEM STR0009 ACTION WmsA330Ini("1")	// Reiniciar Atividade
			MENUITEM STR0015 ACTION WmsA330Ini("2")	// Reiniciar Tarefa
			MENUITEM STR0014 ACTION WmsA330Ini("3")	// Reiniciar Docto/Carga
		ENDMENU
	ElseIf nMenu == 3
		// Define Menu popup (botao Estornar )
		nRowIni += 19
		MENU oMenu POPUP
			MENUITEM STR0017 ACTION WmsA330Est("1")	// Estornar Servico
			MENUITEM STR0073 ACTION WmsA330Est("2")	// Estornar Docto/Carga
		ENDMENU
	ElseIf nMenu == 5
		MENU oMenu POPUP
			MENUITEM STR0106 ACTION WmsA330Rep('1',.T.) // Reprocessar Documento
			MENUITEM STR0107 ACTION WmsA330Rep('2',.T.) // Reprocessar Todos
		ENDMENU
	EndIf
	oMenu:Activate( nColIni, nRowIni, oMon )
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Rfr| Autor ³ TOTVS S/A                ³Data³10.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua refresh na mBrowse                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Rfr(lShow)
Local bKeyF5
Local bKeyF9
Local bKeyF12
Local bKeyF10
Default lShow := .T.
	If	lShow .Or. nAcao < 4
		bKeyF5  := SetKey(VK_F5 )
		bKeyF9  := SetKey(VK_F9)
		bKeyF12 := SetKey(VK_F12)
		bKeyF10 := SetKey(VK_F10)
		SetKey(VK_F5 , {|| Nil})
		SetKey(VK_F9 , {|| Nil})
		SetKey(VK_F12, {|| Nil})
		SetKey(VK_F10, {|| Nil})
		If	lShow
			MsgRun(STR0028, STR0029, {|| CursorWait(), WmsA330Sel(), CursorArrow()}) // Atualizando a Tela do Monitor de Servicos... // Aguarde...
		ElseIf	nAcao < 4
			CursorWait()
			WmsA330Sel()
			CursorArrow()
		EndIf
		SetKey(VK_F5 , bKeyF5)
		SetKey(VK_F9 , bKeyF9)
		SetKey(VK_F12, bKeyF12)
		SetKey(VK_F10, bKeyF10)
	EndIf
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Sel| Autor ³ TOTVS S/A                ³Data³10.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra arq.de movimentos de distribuicao conforme parametros³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Sel(lShow,lAtualiza)
Local nSeconds  := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela (Default = 10 segundos)
Local lRet      := .T.
Local lQuery    := .F.
Local aRet      := {}
Local nItem     := 0
Local nRec      := 0
Local nPos      := 0
Local cAliasNew := "SDB"
Local cQuery    := ""
Local cQueryPE  := ""
Default lShow     := .F.
Default lAtualiza := .T.
	DbSelectArea('SDB')
	DbSetOrder(nIndSDB)
	If lRet .And. lShow
		lRet:=Pergunte('WMA330', lShow)
		If lRet
			WmsA330Per(1,@aPar330)  // Salva parametros do Pergunte
		EndIf
		lRet := If(lShow, lRet, .T.) // Para retornar TRUE quando o pergunte for chamado em modo de Leitura
	EndIf
	If lRet
		nAcao  := mv_par14 // Variavel PRIVATE que identifica a acao do Refresh
		aRecNo := {}
		lQuery := .T.
		cAliasNew := GetNextAlias()
		cQuery := " SELECT SDB.*,R_E_C_N_O_ SDBRECNO FROM "+RetSqlName('SDB')+" SDB"
		cQuery += " WHERE DB_FILIAL = '"+xFilial("SDB")+"'"
		cQuery += " AND DB_ESTORNO = ' '"
		cQuery += " AND DB_ATUEST  = 'N'"
		If !(Empty(mv_par01) .And. Upper(mv_par02) == Replicate('Z', Len(mv_par02)))
			cQuery += " AND DB_SERVIC >= '"+mv_par01+"'"
			cQuery += " AND DB_SERVIC <= '"+mv_par02+"'"
		EndIf
		If !(Empty(mv_par03) .And. Upper(mv_par04) == Replicate('Z', Len(mv_par04)))
			cQuery += " AND DB_CARGA >= '"+mv_par03+"'"
			cQuery += " AND DB_CARGA <= '"+mv_par04+"'"
		EndIf
		If !(Empty(mv_par05) .And. Upper(mv_par06) == Replicate('Z', Len(mv_par06)))
			cQuery += " AND DB_DOC >= '"+mv_par05+"'"
			cQuery += " AND DB_DOC <= '"+mv_par06+"'"
		EndIf
		If	mv_par09 == 2
			cQuery += " AND NOT DB_STATUS IN ('"+aStatus[1]+"','"+aStatus[6]+"')"
		EndIf
		If !(Empty(mv_par10) .And. DtoS(mv_par11) == '20491231')
			cQuery += " AND DB_DATA >= '"+DToS(mv_par10)+"'"
			cQuery += " AND DB_DATA <= '"+DToS(mv_par11)+"'"
		EndIf
		If !(Empty(mv_par12) .And. DtoS(mv_par13) == '20491231')
			cQuery += " AND DB_DATAFIM >= '"+DToS(mv_par12)+"'"
			cQuery += " AND DB_DATAFIM <= '"+DToS(mv_par13)+"'"
		EndIf
		If !(Empty(mv_par07) .And. Upper(mv_par08) == Replicate('Z', Len(mv_par08)))
			cQuery += " AND DB_PRODUTO >= '"+mv_par07+"'"
			cQuery += " AND DB_PRODUTO <= '"+mv_par08+"'"
		EndIf
		cQuery += " AND D_E_L_E_T_ = ' '"
		// Ponto de Entrada WM330QRY para a alteracao da Query
		If	ExistBlock('WM330QRY')
			If	ValType(cQueryPE:=ExecBlock('WM330QRY',.F.,.F.)) == 'C'
				cQuery += cQueryPE
			EndIf
		EndIf
		cQuery += " ORDER BY "+SqlOrder(SDB->(IndexKey(nIndSDB)))
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
		ProcRegua(RecCount())
		While (cAliasNew)->(!Eof())
			IncProc()
			nRec++
			AAdd(aRecNo,If(lQuery,(cAliasNew)->SDBRECNO,(cAliasNew)->(RecNo())))
			AAdd(aRet,Array(Len(aCampos)))
			For nItem := 1 To Len(aCampos)
				If (nPos:=aScan(aHeader,{|x|x[02]==aCampos[nItem]}))>0
					If aHeader[nPos,08]=="V"
						If lQuery
							SDB->(MSGoto((cAliasNew)->SDBRECNO))
						EndIf
						aRet[nRec,nItem] := &(aHeader[nPos,05])
					Else
						If AllTrim(aHeader[nPos,07])=="" .Or. nItem==1
							If	aHeader[nPos,09]=="D" .And. lQuery
								aRet[nRec,nItem] := SToD((cAliasNew)->&(aCampos[nItem]))
							Else
								If !Empty(aHeader[nPos,03])
									aRet[nRec,nItem] := Transf((cAliasNew)->&(aCampos[nItem]),aHeader[nPos,03])
								Else
									aRet[nRec,nItem] := (cAliasNew)->&(aCampos[nItem])
								EndIf
							EndIf
						Else
							aRet[nRec,nItem] := Substr(x3FieldToCbox(aCampos[nItem],(cAliasNew)->&(aCampos[nItem])),4) // MATA551 (SIGAPCP)
						EndIf
					EndIf
				EndIf
			Next nItem
			(cAliasNew)->(dbSkip())
		EndDo
		(cAliasNew)->(dbCloseArea())
		// Atualiza ListBox
		If	Len(aRet) > 0 .Or. lAtualiza
			If Len(aRet) > 0
				aItens := aClone(aRet)
			Else
				aItens := {}
				AAdd(aItens,Afill(Array(Len(aCampos))," "))
			EndIf
			oLBox:SetArray(aItens)
			oLBox:bLine := bLine
			oLBox:Refresh()
		EndIf
		// Desativa o objeto timer
		oTimer:lActive := .F.
		If nSeconds > 0 .And. nAcao < 4
			// Ativa o objeto timer
			oTimer:lActive := .T.
			If nAcao == 1
				oLBox:GoTop()
			ElseIf nAcao == 2
				oLBox:GoBottom()
			EndIf
		EndIf
	EndIf
Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Leg| Autor ³ TOTVS S/A                ³Data³10.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda do status do movimento de distribuicao      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Leg()
Local aCores := {}
	AAdd(aCores,{"ENABLE"		,STR0030}) // Executada
	AAdd(aCores,{"DISABLE"		,STR0031}) // Com Problemas
	AAdd(aCores,{"BR_AMARELO"	,STR0032}) // Em Execucao
	AAdd(aCores,{"BR_AZUL"		,STR0033}) // A Executar
	AAdd(aCores,{"BR_PRETO"		,STR0034}) // Automatica
	AAdd(aCores,{"BR_MARROM"	,STR0035})    // Manual
	// Ponto de entrada para acrescentar novos status
	If	ExistBlock("WM330LEG")
		aCores:=ExecBlock("WM330LEG",.F.,.F.,aCores)
	EndIf
	BrwLegenda(cCadastro,STR0026,aCores) // Legenda
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Visual| Autor ³ TOTVS S/A             ³Data³11.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Visual()
Local nItem := oLBox:nAt
	If Len(aRecno)>0
		DbSelectArea("SDB")
		SDB->(MSGoto(aRecNo[nItem]))
		If  SDB->(!EOF())
			AxVisual( "SDB", SDB->(Recno()), 2)
		EndIf
	EndIf
Return( Nil )

/*----------------------------------------------------------------------------
Ativa/Desativa teclas de atalho
----------------------------------------------------------------------------*/
Static __bKeyF5   := Nil
Static __bKeyF9   := Nil
Static __bKeyF10  := Nil
Static __bKeyF12  := Nil
Static __lRefresh := .F.
Static Function WmsA330Atl(lAtiva)
	If !lAtiva
		__lRefresh := oTimer:lActive // Salva o status do timer
		__bKeyF5   := SetKey(VK_F5 , Nil)
		__bKeyF9   := SetKey(VK_F9 , Nil)
		__bKeyF10  := SetKey(VK_F10, Nil)
		__bKeyF12  := SetKey(VK_F12, Nil)
		// Desliga o Refresh automatico para nao desposicionar o cursor
		oTimer:lActive := .F.
	Else
		// Reativa as teclas de atalho
		SetKey(VK_F5 , __bKeyF5)
		SetKey(VK_F9 , __bKeyF9)
		SetKey(VK_F10, __bKeyF10)
		SetKey(VK_F12, __bKeyF12)
		// Retorna o status do timer do browse
		oTimer:lActive := __lRefresh
	EndIf
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Ini| Autor ³ TOTVS S/A                ³Data³11.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reinicia Atividade                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Ini(cAcao)
Local aAreaAnt  := GetArea()
Local aAreaSDB  := SDB->(GetArea())
Local cAliasQry := ""
Local cQuery    := ""
Local cMessage  := ""
Local cRecHum   := Space(TamSx3("DB_RECHUM")[1])
Local lRecHum   := .T.
Local cHoraFim  := Space(TamSx3("DB_HRFIM")[1])
Local lRet      := .T.

	WmsA330Atl(.F.) // Desativa teclas de atalho
	
	If Len(aRecno)>0
		DbSelectArea("SDB")
		SDB->(MSGoto(aRecNo[oLBox:nAt]))
		If  SDB->(!EOF())
			If cAcao == '1'
				If SDB->DB_STATUS == aStatus[1] .Or. SDB->DB_STATUS == aStatus[6] // Executada ou Manual
					WmsMessage(STR0041+CRLF+STR0042,'WMSA33001') // Não é possível reiniciar a atividade pois a mesma ja foi finalizada. // Você deve estornar o serviço referente a este documento.
					lRet := .F.
				ElseIf SDB->DB_STATUS == aStatus[4] // A Executar
					WmsMessage(STR0044,'WMSA33003') // A atividade ja esta reiniciada.
					lRet := .F.
				Else
					cMessage := STR0039+CRLF // Tem certeza que deseja reiniciar a atividade ?
					cMessage += STR0004+": "+SDB->DB_SERVIC+"-"+AllTrim(Tabela("L4",SDB->DB_SERVIC,.F.))+CRLF
					cMessage += STR0005+": "+SDB->DB_TAREFA+"-"+AllTrim(Tabela("L2",SDB->DB_TAREFA,.F.))+CRLF
					cMessage += STR0006+": "+SDB->DB_ATIVID+"-"+AllTrim(Tabela('L3',SDB->DB_ATIVID,.F.))
					If (lRet := WmsQuestion(cMessage))
						// Libera o endereco se estiver travado pelo recurso humano, ao reiniciar a tarefa/atividade ou no bloqueio
						WmsRegra('6',SDB->DB_LOCAL,SDB->DB_RECHUM)
						If !Empty(SDB->DB_RECHUM) .And. !WmsQuestion(STR0036)
							lRecHum := .F.
							If ExistBlock('WM330RHM')
								ExecBlock('WM330RHM',.F.,.F.,{cRecHum})
							EndIf
						EndIf
						If SDB->(SimpleLock()) .And. RecLock('SDB',.F.)
							SDB->DB_STATUS := aStatus[4]
							SDB->DB_HRINI  := Time()
							SDB->DB_DATA   := dDataBase
							SDB->DB_HRFIM  := cHoraFim
							// Zera a quantidade lida quando opta por não manter RH
							If !lRecHum
								SDB->DB_RECHUM := cRecHum
								SDB->DB_QTDLID := 0
							EndIf
							SDB->(MsUnLock())
						EndIf
					EndIf
				EndIf
			Else //cAcao == '2' .Or. cAcao == '3'
				If cAcao == "2"
					cMessage := STR0050+CRLF // Tem certeza que deseja reiniciar a tarefa ?
					cMessage += STR0004+": "+SDB->DB_SERVIC+"-"+AllTrim(Tabela("L4",SDB->DB_SERVIC,.F.))+CRLF
					cMessage += STR0005+": "+SDB->DB_TAREFA+"-"+AllTrim(Tabela("L2",SDB->DB_TAREFA,.F.))+CRLF
				ElseIf cAcao == "3"
					cMessage := STR0074+CRLF // Tem certeza que deseja reiniciar o servico ?
					cMessage += STR0004+": "+SDB->DB_SERVIC+"-"+AllTrim(Tabela("L4",SDB->DB_SERVIC,.F.))+CRLF
				EndIf
				If !Empty(SDB->DB_MAPSEP)
					cMessage += AllTrim(RetTitle("DB_MAPSEP"))+": "+AllTrim(SDB->DB_MAPSEP)+CRLF
				ElseIf !Empty(SDB->DB_CARGA)
					cMessage += AllTrim(RetTitle("DB_CARGA"))+": "+AllTrim(SDB->DB_CARGA)+CRLF
				Else
					cMessage += AllTrim(RetTitle("DB_DOC"))+": "+AllTrim(SDB->DB_DOC)+CRLF
					cMessage += If(Empty(SDB->DB_CLIFOR),"",AllTrim(RetTitle("DB_CLIFOR"))+": "+AllTrim(SDB->DB_CLIFOR)+"/"+AllTrim(SDB->DB_LOJA)+CRLF)
				EndIf
				If cAcao == "2"
					cMessage += AllTrim(RetTitle("DB_PRODUTO"))+": "+AllTrim(SDB->DB_PRODUTO)
				EndIf
				cAliasQry := GetNextAlias()
				cQuery := "SELECT SDB.R_E_C_N_O_ SDBRECNO"
				cQuery +=  " FROM "+RetSqlName("SDB")+" SDB"
				cQuery += " WHERE DB_FILIAL  = '"+xFilial("SDB")+"'"
				cQuery +=   " AND DB_ESTORNO = ' '"
				cQuery +=   " AND DB_ATUEST  = 'N'"
				cQuery +=   " AND DB_STATUS IN ('"+aStatus[2]+"','"+aStatus[5]+"')"
				cQuery +=   " AND DB_SERVIC  = '"+SDB->DB_SERVIC+"'"
				If cAcao == "2"
					cQuery += " AND DB_TAREFA  = '"+SDB->DB_TAREFA+"'"
					cQuery += " AND DB_ORDTARE = '"+SDB->DB_ORDTARE+"'"
					cQuery += " AND DB_PRODUTO = '"+SDB->DB_PRODUTO+"'"
					cQuery += " AND DB_IDDCF   = '"+SDB->DB_IDDCF+"'"
				EndIf
				If !Empty(SDB->DB_MAPSEP)
					cQuery += " AND DB_MAPSEP = '"+SDB->DB_MAPSEP+"'"
				ElseIf !Empty(SDB->DB_CARGA)
					cQuery += " AND DB_CARGA   = '"+SDB->DB_CARGA+"'"
				Else
					cQuery += " AND DB_DOC     = '"+SDB->DB_DOC+"'"
					If SDB->DB_ORIGEM <> "SC9"
						cQuery += " AND DB_SERIE = '"+SDB->DB_SERIE+"'"
					EndIf
					cQuery += " AND DB_CLIFOR  = '"+SDB->DB_CLIFOR+"'"
					cQuery += " AND DB_LOJA    = '"+SDB->DB_LOJA+"'"
				EndIf
				cQuery += " AND D_E_L_E_T_  = ' '"
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
				If !(cAliasQry)->(Eof())
					If (lRet := WmsQuestion(cMessage))
						// Libera o endereco se estiver travado pelo recurso humano, ao reiniciar a tarefa/atividade ou no bloqueio
						lRecHum := WmsQuestion(STR0036)
						Begin Transaction
						WmsRegra('6',SDB->DB_LOCAL,SDB->DB_RECHUM)
						While (cAliasQry)->(!Eof())
							SDB->(DbGoTo((cAliasQry)->SDBRECNO))
							If SDB->(SimpleLock()) .And. RecLock('SDB',.F.)
								SDB->DB_STATUS := aStatus[4]
								SDB->DB_HRINI  := Time()
								SDB->DB_DATA   := dDataBase
								SDB->DB_HRFIM  := cHoraFim
								// Zera a quantidade lida quando opta por não manter RH
								If !lRecHum
									SDB->DB_RECHUM := cRecHum
									SDB->DB_QTDLID := 0
								EndIf
								SDB->(MsUnLock())
							EndIf
							(cAliasQry)->(DbSkip())
						EndDo
						(cAliasQry)->(DbCloseArea())
						End Transaction
					EndIf
				Else
					If cAcao == "2"
						WmsMessage(STR0111) // "A tarefa não possui atividades a serem reiniciadas."
					Else
						WmsMessage(STR0112) // "O serviço não possui atividades a serem reiniciadas."
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	WmsA330Atl(.T.)  // Reativa teclas de atalho
	WmsA330Rfr(.T.)  // Força Refresh da Tela
	RestArea(aAreaSDB)
	RestArea(aAreaAnt)
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Blq| Autor ³ TOTVS S/A                ³Data³11.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bloqueia tarefa                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Blq(cAcao)
Local aAreaAnt  := GetArea()
Local aAreaSDB  := SDB->(GetArea())
Local cQuery    := ""
Local cAliasQry := ""
Local cMessage  := ""
Local lRet      := .T.
	WmsA330Atl(.F.) // Desativa teclas de atalho
	
	If Len(aRecno)>0
		DbSelectArea("SDB")
		SDB->(MSGoto(aRecNo[oLBox:nAt]))
		If  SDB->(!EOF())
			If cAcao == '1'
				If SDB->DB_STATUS == aStatus[1] .Or. SDB->DB_STATUS == aStatus[6] // Executada ou Manual
					WmsMessage(STR0048,'WMSA33005') // Não é possível bloquear a tarefa pois a mesma ja foi finalizada.
					lRet := .F.
				ElseIf SDB->DB_STATUS == aStatus[2] // Bloqueada
					WmsMessage(STR0040,'WMSA33006') // A atividade já está bloqueada.
					lRet := .F.
				Else
					cMessage := STR0076+CRLF // Tem certeza que deseja bloquear a atividade ?
					cMessage += STR0004+": "+SDB->DB_SERVIC+"-"+AllTrim(Tabela("L4",SDB->DB_SERVIC,.F.))+CRLF
					cMessage += STR0005+": "+SDB->DB_TAREFA+"-"+AllTrim(Tabela("L2",SDB->DB_TAREFA,.F.))+CRLF
					cMessage += STR0006+": "+SDB->DB_ATIVID+"-"+AllTrim(Tabela('L3',SDB->DB_ATIVID,.F.))
					If (lRet := WmsQuestion(cMessage))
						// Libera o endereco se estiver travado pelo recurso humano, ao reiniciar a tarefa/atividade ou no bloqueio
						WmsRegra('6',SDB->DB_LOCAL,SDB->DB_RECHUM)
						If SDB->(SimpleLock()) .And. RecLock('SDB',.F.)
							SDB->DB_STATUS := aStatus[2] //'2'
							SDB->(MsUnLock())
						EndIf
					EndIf
				EndIf
			Else
				If cAcao == "2"
					cMessage := STR0047+CRLF // Tem certeza que deseja bloquear a tarefa ?
					cMessage += STR0004+": "+SDB->DB_SERVIC+"-"+AllTrim(Tabela("L4",SDB->DB_SERVIC,.F.))+CRLF
					cMessage += STR0005+": "+SDB->DB_TAREFA+"-"+AllTrim(Tabela("L2",SDB->DB_TAREFA,.F.))+CRLF
				Else
					cMessage := STR0075+CRLF // Tem certeza que deseja bloquear o servico ?
					cMessage += STR0004+": "+SDB->DB_SERVIC+"-"+AllTrim(Tabela("L4",SDB->DB_SERVIC,.F.))+CRLF
				EndIf
				If !Empty(SDB->DB_MAPSEP)
					cMessage += AllTrim(RetTitle("DB_MAPSEP"))+": "+AllTrim(SDB->DB_MAPSEP)+CRLF
				ElseIf !Empty(SDB->DB_CARGA)
					cMessage += AllTrim(RetTitle("DB_CARGA"))+": "+AllTrim(SDB->DB_CARGA)+CRLF
				Else
					cMessage += AllTrim(RetTitle("DB_DOC"))+": "+AllTrim(SDB->DB_DOC)+CRLF
					cMessage += If(Empty(SDB->DB_CLIFOR),"",AllTrim(RetTitle("DB_CLIFOR"))+": "+AllTrim(SDB->DB_CLIFOR)+"/"+AllTrim(SDB->DB_LOJA)+CRLF)
				EndIf
				If cAcao == "2"
					cMessage += AllTrim(RetTitle("DB_PRODUTO"))+": "+AllTrim(SDB->DB_PRODUTO)
				EndIf
				cAliasQry := GetNextAlias()
				cQuery := "SELECT SDB.R_E_C_N_O_ SDBRECNO"
				cQuery +=  " FROM "+RetSqlName("SDB")+" SDB"
				cQuery += " WHERE DB_FILIAL  = '"+xFilial("SDB")+"'"
				cQuery +=   " AND DB_ESTORNO = ' '"
				cQuery +=   " AND DB_ATUEST  = 'N'"
				cQuery +=   " AND DB_STATUS NOT IN ('"+aStatus[1]+"','"+aStatus[6]+"')"
				cQuery +=   " AND DB_SERVIC  = '"+SDB->DB_SERVIC+"'"
				If cAcao == "2"
					cQuery += " AND DB_TAREFA  = '"+SDB->DB_TAREFA+"'"
					cQuery += " AND DB_ORDTARE = '"+SDB->DB_ORDTARE+"'"
					cQuery += " AND DB_PRODUTO = '"+SDB->DB_PRODUTO+"'"
					cQuery += " AND DB_IDDCF   = '"+SDB->DB_IDDCF+"'"
				EndIf

				If !Empty(SDB->DB_MAPSEP)
					cQuery += " AND DB_MAPSEP = '"+SDB->DB_MAPSEP+"'"
				ElseIf !Empty(SDB->DB_CARGA)
					cQuery += " AND DB_CARGA   = '"+SDB->DB_CARGA+"'"
				Else
					cQuery += " AND DB_DOC     = '"+SDB->DB_DOC+"'"
					If SDB->DB_ORIGEM <> "SC9"
						cQuery += " AND DB_SERIE = '"+SDB->DB_SERIE+"'"
					EndIf
					cQuery += " AND DB_CLIFOR  = '"+SDB->DB_CLIFOR+"'"
					cQuery += " AND DB_LOJA    = '"+SDB->DB_LOJA+"'"
				EndIf
				cQuery += " AND D_E_L_E_T_  = ' '"
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
				If !(cAliasQry)->(Eof())
					If (lRet := WmsQuestion(cMessage))
						Begin Transaction
						// Libera o endereco se estiver travado pelo recurso humano, ao reiniciar a tarefa/atividade ou no bloqueio
						WmsRegra('6',SDB->DB_LOCAL,SDB->DB_RECHUM)
						While (cAliasQry)->(!Eof())
							SDB->(DbGoTo((cAliasQry)->SDBRECNO))
							If SDB->(SimpleLock()) .And. RecLock('SDB',.F.)
								SDB->DB_STATUS := aStatus[2] //'2'
								SDB->(MsUnLock())
							EndIf
							(cAliasQry)->(DbSkip())
						EndDo
						(cAliasQry)->(DbCloseArea())
						End Transaction
					EndIf
				Else
					If cAcao == "2"
						WmsMessage(STR0113) // "A tarefa não possui atividades a serem bloqueadas."
					Else
						WmsMessage(STR0114) // "O serviço não possui atividades a serem bloqueadas."
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	WmsA330Atl(.T.) // Reativa teclas de atalho
	WmsA330Rfr(.T.)  // Força Refresh da Tela
	RestArea(aAreaSDB)
	RestArea(aAreaAnt)
Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Per| Autor ³ Flavio Luiz Vicco        ³Data³14.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³1. Salva / 2. Restaura Parametros do Pergunte                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Per(nOpca,aPar330)
Local nX   := 0
Local cAux := ""
	For nX := 1 To Len(aPar330)
		If	nOpca == 1 // Salva parametros do pergunte
			If	ValType(&("MV_PAR"+StrZero(nX,2))) == "C"
				cAux := NoAcento(&("MV_PAR"+StrZero(nX,2)))
				cAux := StrTran(cAux,"º"," ") // Remove o Caracter 1.'o'
				cAux := StrTran(cAux,"ª"," ") // Remove o Caracter 1.'a'
				cAux := StrTran(cAux,"&"," ") // Remove o Caracter &
				cAux := StrTran(cAux,"´"," ") // Remove o Caracter '
				cAux := StrTran(cAux,"'"," ") // Remove o Caracter '
				&("MV_PAR"+StrZero(nX,2)) := cAux
				aPar330[nX] := cAux
			Else
				aPar330[nX] := &("MV_PAR"+StrZero(nX,2))
			EndIf
		Else          //  Restaura parametros do pergunte
			&("MV_PAR"+StrZero(nX,2)) := aPar330[nX]
		EndIf
	Next
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Rel| Autor ³ Flavio Luiz Vicco        ³Data³14.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa relatorio WMSR310 - Monitor de Servico               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Rel()
Local aArea      := GetArea()
Local cFiltroSDB := SDB->(dbFilter())
Local bKeyF5     := SetKey(VK_F5)
Local bKeyF9     := SetKey(VK_F9)
Local bKeyF12    := SetKey(VK_F12)
Local bKeyF10    := SetKey(VK_F10)

	SetKey(VK_F5 , {|| Nil})
	SetKey(VK_F9 , {|| Nil})
	SetKey(VK_F12, {|| Nil})
	SetKey(VK_F10, {|| Nil})
	
	WmsR310()               //  Executa relat.Monitor de Servicos
	Pergunte('WMA330', .F.)
	WmsA330Per(2,aPar330)   //  Restaura parametros do Pergunte
	If ! Empty(cFiltroSDB)
		SDB->(dbSetFilter({||&(cFiltroSDB)},cFiltroSDB))
	EndIf
	SetKey(VK_F5 , bKeyF5)
	SetKey(VK_F9 , bKeyF9)
	SetKey(VK_F12, bKeyF12)
	SetKey(VK_F10, bKeyF10)
	RestArea(aArea)
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Est| Autor ³ TOTVS S/A                ³Data³14.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Estorna servicos                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Est(cAcao)
Local aAreaAnt   := GetArea()
Local aAreaSDB   := SDB->(GetArea())
Local aAreaDCF   := DCF->(GetArea())
Local aDocOri    := {}
Local cFiltroSDB := SDB->(DbFilter())
Local cMsg       := ""
Local lRet       := .T.

Local cAliasNew  := "DCF"
Local cAliasSC9  := ''
Local cQuery     := ""
Local lRetDoc    := .T.
Local cDoctos    := ''
Local aDoctos    := {}

	WmsA330Atl(.F.) // Desativa teclas de atalho
	
	If Len(aRecno)>0
		DbSelectArea("SDB")
		SDB->(DbClearFilter())
		SDB->(DbGoTo(aRecNo[oLBox:nAt]))
		If SDB->(!Eof())
			If WmsTipServ(SDB->DB_SERVIC) == '2'
				// Analisa se existe item faturado para o documento
				cQuery := "SELECT C9_PEDIDO"
				cQuery += " FROM " + RetSqlName('SC9') +" SC9"
				cQuery +=   " WHERE C9_FILIAL =  '"+xFilial('SC9')+"'"
				cQuery +=   " AND C9_IDDCF    =  '"+SDB->DB_IDDCF+"'"
				cQuery +=   " AND C9_NFISCAL  <> ' '"
				cQuery +=   " AND D_E_L_E_T_  =  ' '"
				cAliasSC9 := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSC9,.F.,.T.)
				If (cAliasSC9)->(!Eof())
					lRet := .F.
					Aviso('SIGAWMS',STR0104 + (cAliasSC9)->C9_PEDIDO,{'Ok'})
				EndIf
			EndIf
			If lRet
				Do Case
				Case cAcao == "1"
					If SDB->DB_STATUS == aStatus[1] .Or.;  // Executada
						SDB->DB_STATUS == aStatus[6]     // Manual
						cMsg := STR0052+CRLF // O serviço selecionado ja esta finalizado. Continua com o Estorno?
					EndIf
					cMsg := STR0053+CRLF // Estornar o servico selecionado?
					cMsg += STR0004+": "+SDB->DB_SERVIC+" - "+AllTrim(Tabela("L4",SDB->DB_SERVIC,.F.))+CRLF
					cMsg += AllTrim(RetTitle("DB_PRODUTO"))+": "+AllTrim(SDB->DB_PRODUTO)
					If WmsQuestion(cMsg,"WMSA33007")
						cAliasNew := GetNextAlias()
						cQuery := "SELECT DISTINCT DCF1.R_E_C_N_O_ RECNODCF, DCF1.DCF_DOCTO, DCF1.DCF_SERIE,"
						cQuery +=       " DCF1.DCF_CLIFOR, DCF1.DCF_LOJA, DCF1.DCF_ID"
						cQuery +=  " FROM "+RetSqlName('DCF')+" DCF1, "+RetSqlName('DCR')+" DCR1, "+RetSqlName('DCR')+" DCR2"
						cQuery += " WHERE DCF1.DCF_FILIAL = '"+xFilial("DCF")+"'"
						cQuery +=   " AND DCF1.DCF_SERVIC = '"+SDB->DB_SERVIC+"'"
						cQuery +=   " AND DCF1.DCF_CODPRO = '"+SDB->DB_PRODUTO+"'"
						cQuery +=   " AND DCF1.DCF_STSERV IN ('2','3')"
						cQuery +=   " AND DCF1.D_E_L_E_T_ = ' '"
						cQuery +=   " AND DCR1.DCR_FILIAL = '"+xFilial("DCR")+"'"
						cQuery +=   " AND DCR1.DCR_IDDCF = '"+SDB->DB_IDDCF+"'"
						cQuery +=   " AND DCR2.DCR_FILIAL = '"+xFilial("DCR")+"'"
						cQuery +=   " AND DCR2.DCR_IDORI  = DCR1.DCR_IDORI"
						cQuery +=   " AND DCR2.DCR_IDDCF = DCF1.DCF_ID"
						cQuery +=   " AND DCR2.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
						If (cAliasNew)->( Eof() )
							Aviso("WMSA33008",STR0054,{"Ok"}) // O Estorno não será realizado pois o sistema não encontrou a execução de serviços.
						Else
							aDocto      := {}
							lRetDoc  := .T.
							cDoctos  := STR0089 // Serviço aglutinado, será necessário estornar os seguintes
							cDoctos  += CRLF+Trim(RetTitle('DCF_DOCTO'))+" - "+Trim(RetTitle('DCF_SERIE'))+" - "+Trim(RetTitle('DCF_CLIFOR'))+" - "+Trim(RetTitle('DCF_LOJA'))+':'
							While (cAliasNew)->(!Eof())
								If (aScan(aDocto , {|x| x[1]+x[2]+x[3]+x[4]==(cAliasNew)->DCF_DOCTO+(cAliasNew)->DCF_SERIE+(cAliasNew)->DCF_CLIFOR+(cAliasNew)->DCF_LOJA})) == 0
									aAdd(aDocto,{(cAliasNew)->DCF_DOCTO,(cAliasNew)->DCF_SERIE,(cAliasNew)->DCF_CLIFOR,(cAliasNew)->DCF_LOJA})
									cDoctos += CRLF+(cAliasNew)->DCF_DOCTO+" - "+(cAliasNew)->DCF_SERIE+" - "+(cAliasNew)->DCF_CLIFOR+" - "+(cAliasNew)->DCF_LOJA
								EndIf
								(cAliasNew)->( DbSkip() )
							EndDo
							If Len(aDocto) > 1
								If Aviso("WMSA33098",cDoctos,{STR0037,STR0038},3) == 2 // Sim // Nao
									lRetDoc := .F.
								EndIf
							EndIf
							If lRetDoc
								// Posiciona no primeiro registro selecionado
								(cAliasNew)->( DbGoTop() )
								While (cAliasNew)->(!Eof()) .AND. lRet
									DCF->(DbGoTo((cAliasNew)->RECNODCF))
									If (lRet := VldEstDCF(@cMsg))
										lRet := WmsEstAll('1',(mv_par15 == 1),aDocOri,.T.)
									Else
										WmsMessage(cMsg,'WMSA33011',1)
									EndIf
									(cAliasNew)->(DbSkip())
								EndDo
							EndIf
						EndIf
						(cAliasNew)->( DbCloseArea() )
						// Estorna todos os documentos com referencia a carga ou documento original
						If lRet .And. !Empty(aDocOri)
							WmsEstAll('2',.F.,aDocOri,.T.)
						EndIf
					EndIf
				Case cAcao == "2"
					cMsg := STR0024+CRLF // Estornar o serviço do documento selecionado?
					cMsg += STR0004+": "+SDB->DB_SERVIC+" - "+AllTrim(Tabela("L4",SDB->DB_SERVIC,.F.))+CRLF
					cMsg += AllTrim(RetTitle("DB_DOC"))+": "+AllTrim(SDB->DB_DOC)+Iif(SDB->DB_ORIGEM=="SC9","",Iif(Empty(SDB->DB_SERIE),""," / "+AllTrim(SDB->DB_SERIE)))
					If WmsQuestion(cMsg,"WMSA33007")
						cAliasNew := GetNextAlias()
						cQuery := "SELECT DISTINCT DCF2.R_E_C_N_O_ RECNODCF, DCF2.DCF_DOCTO, "
						cQuery += Iif(SDB->DB_ORIGEM=="SC9","'"+Space(TamSx3("DCF_SERIE")[1])+"' DCF_SERIE,","DCF2.DCF_SERIE,")
						cQuery +=       " DCF2.DCF_CLIFOR, DCF2.DCF_LOJA, DCF2.DCF_ID"
						cQuery +=  " FROM "+RetSqlName('DCF')+" DCF1, "+RetSqlName('DCF')+" DCF2, "
						cQuery +=         RetSqlName('DCR')+" DCR1, "+RetSqlName('DCR')+" DCR2"
						cQuery += " WHERE DCF1.DCF_FILIAL = '"+xFilial("DCF")+"'"
						cQuery +=   " AND DCF1.DCF_SERVIC = '"+SDB->DB_SERVIC+"'"
						cQuery +=   " AND DCF1.DCF_CODPRO = '"+SDB->DB_PRODUTO+"'"
						cQuery +=   " AND DCF1.DCF_STSERV IN ('2','3')"
						cQuery +=   " AND DCF1.D_E_L_E_T_ = ' '"
						cQuery +=   " AND DCF2.DCF_FILIAL = '"+xFilial("DCF")+"'"
						cQuery +=   " AND DCF2.DCF_SERVIC = '"+SDB->DB_SERVIC+"'"
						cQuery +=   " AND DCF2.DCF_STSERV IN ('2','3')"
						If WmsCarga(SDB->DB_CARGA)
							cQuery += " AND DCF2.DCF_CARGA  = DCF1.DCF_CARGA"
						Else
							cQuery += " AND DCF2.DCF_DOCTO  = DCF1.DCF_DOCTO"
							If SDB->DB_ORIGEM != "SC9"
								cQuery += " AND DCF2.DCF_SERIE  = DCF1.DCF_SERIE"
							EndIf
							cQuery += " AND DCF2.DCF_CLIFOR = DCF1.DCF_CLIFOR"
							cQuery += " AND DCF2.DCF_LOJA   = DCF1.DCF_LOJA"
						EndIf
						cQuery +=   " AND DCF2.D_E_L_E_T_ = ' '"
						cQuery +=   " AND DCR1.DCR_FILIAL = '"+xFilial("DCR")+"'"
						cQuery +=   " AND DCR1.DCR_IDDCF = '"+SDB->DB_IDDCF+"'"
						cQuery +=   " AND DCR2.DCR_FILIAL = '"+xFilial("DCR")+"'"
						cQuery +=   " AND DCR2.DCR_IDORI  = DCR1.DCR_IDORI"
						cQuery +=   " AND DCR2.DCR_IDDCF = DCF1.DCF_ID"
						cQuery +=   " AND DCR2.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasNew,.F.,.T.)
						If (cAliasNew)->( Eof() )
							Aviso("WMSA33008",STR0054,{"Ok"}) // O Estorno não será realizado pois o sistema não encontrou a execução de serviços.
						Else
							aDocto   := {}
							lRetDoc  := .T.
							cDoctos  := STR0090 // Documento aglutinado, será necessário estornar os seguintes
							cDoctos  += CRLF+Trim(RetTitle('DCF_DOCTO'))+" - "+Trim(RetTitle('DCF_SERIE'))+" - "+Trim(RetTitle('DCF_CLIFOR'))+" - "+Trim(RetTitle('DCF_LOJA'))+':'
							While (cAliasNew)->(!Eof())
								If (aScan(aDocto , {|x| x[1]+x[2]+x[3]+x[4]==(cAliasNew)->DCF_DOCTO+(cAliasNew)->DCF_SERIE+(cAliasNew)->DCF_CLIFOR+(cAliasNew)->DCF_LOJA})) == 0
									aAdd(aDocto,{(cAliasNew)->DCF_DOCTO,(cAliasNew)->DCF_SERIE,(cAliasNew)->DCF_CLIFOR,(cAliasNew)->DCF_LOJA})
									cDoctos += CRLF+(cAliasNew)->DCF_DOCTO+" - "+(cAliasNew)->DCF_SERIE+" - "+(cAliasNew)->DCF_CLIFOR+" - "+(cAliasNew)->DCF_LOJA
								EndIf
								(cAliasNew)->( DbSkip() )
							EndDo
							If Len(aDocto) > 1
								If Aviso("WMSA33099",cDoctos,{STR0037,STR0038},3) == 2 // Sim // Nao
									lRetDoc := .F.
								EndIf
							EndIf
							If lRetDoc
								// Posiciona no primeiro registro selecionado
								(cAliasNew)->( DbGoTop() )
								While (cAliasNew)->(!Eof()) .And. lRet
									DCF->(DbGoTo((cAliasNew)->RECNODCF))
									If (lRet := VldEstDCF(@cMsg))
										lRet := WmsEstAll('1',(mv_par15 == 1),aDocOri,.T.)
									Else
										WmsMessage(cMsg,'WMSA33011',1)
									EndIf
									(cAliasNew)->(DbSkip())
								EndDo
								// Estorna todos os documentos com referencia a carga ou documento original
								If lRet .And. !Empty(aDocOri)
									WmsEstAll('2',.F.,aDocOri,.T.)
								EndIf
							EndIf
						EndIf
						(cAliasNew)->( DbCloseArea() )
					EndIf
				EndCase
			EndIf
		EndIf
	EndIf
	If !Empty(cFiltroSDB)
		SDB->(DbSetFilter({||&(cFiltroSDB)},cFiltroSDB))
	EndIf
	
	// Ponto de Entrada WM330AEX - Apos Execucao/Estorno O.S.WMS.
	If ExistBlock("WM330AEX")
		ExecBlock("WM330AEX", .F., .F., {cAcao})
	EndIf
	
	WmsA330Atl(.T.) // Reativa teclas de atalho
	WmsA330Rfr(.T.)  // Força Refresh
	RestArea(aAreaDCF)
	RestArea(aAreaSDB)
	RestArea(aAreaAnt)
Return( Nil )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Pri| Autor ³ TOTVS S/A                ³Data³14.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda do status do movimento de distribuicao      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Pri()
Local aAreaAnt  := GetArea()
Local aAreaSDB  := SDB->(GetArea())
Local aSvParm   := {mv_par01,mv_par02}
Local aOpcao    := {}
Local aParams   := {}
Local cQuery    := ""
Local cAliasQry := ""
Local cOpcao    := ""
Local cGrvPri   := ""
Local lProduto  := .F.
Local lWmsRegra := ExistBlock('WMSREGRA')

	If Len(aRecno)>0
		DbSelectArea("SDB")
		SDB->(MSGoto(aRecNo[oLBox:nAt]))
		If  SDB->(!EOF())
	      If !Empty(SDB->DB_CARGA)
	   		AAdd(aOpcao,STR0055+SDB->DB_CARGA) // Carga :
	   	Else
	   		AAdd(aOpcao,STR0056+SDB->DB_DOC+Iif(Empty(SDB->DB_SERIE),"",' - '+SDB->DB_SERIE)) // Documento :
	   	EndIf
	   	AAdd(aOpcao,STR0072+SDB->DB_PRODUTO) // Produto :
	   	AAdd(aParams,{3,STR0057,1,aOpcao,100,'',.F.}) // Prioriza
	   	AAdd(aParams,{1,STR0058,SubStr(SDB->DB_PRIORI,1,2),PesqPict('SDB','DB_PRIORI'),'','','',10,.T.}) // Prioridade
	   	If ParamBox(aParams,STR0058,,,,,,,,,.F.,.F.) // Prioridade
	   		cOpcao := Substr(aOpcao[mv_par01],1,1)
	   		If cOpcao == 'P'
	   			lProduto := .T.
	   			If !Empty(SDB->DB_CARGA)
	   				cOpcao := 'C'
	   			Else
	   				cOpcao := 'D'
	   			EndIf
	   		EndIf
	   		cAliasQry := GetNextAlias()
	   		cQuery := "SELECT SDB.R_E_C_N_O_ SDBRECNO"
	   		cQuery +=  " FROM "+RetSqlName("SDB")+" SDB"
	   		cQuery += " WHERE SDB.DB_FILIAL  = '"+xFilial("SDB")+"'"
	   		cQuery +=   " AND SDB.DB_ESTORNO = ' '"
	   		cQuery +=   " AND SDB.DB_ATUEST = 'N'"
	   		cQuery +=   " AND SDB.DB_STATUS IN ('"+aStatus[2]+"','"+aStatus[4]+"')"
	   		cQuery +=   " AND SDB.DB_ORIGEM = '"+SDB->DB_ORIGEM+"'"
	   		cQuery +=   " AND SDB.DB_SERVIC = '"+SDB->DB_SERVIC+"'"
	   		cQuery +=   " AND SDB.DB_LOCAL  = '"+SDB->DB_LOCAL+"'"
	   		If lProduto
	   		   cQuery += " AND DB_PRODUTO = '"+SDB->DB_PRODUTO+"'"
	   		EndIf
	   		If !Empty(SDB->DB_CARGA)
	   			cQuery += " AND DB_CARGA   = '"+SDB->DB_CARGA+"'"
	   		Else
	   			cQuery += " AND DB_DOC     = '"+SDB->DB_DOC+"'"
	   			If SDB->DB_ORIGEM <> "SC9"
	   				cQuery += " AND DB_SERIE = '"+SDB->DB_SERIE+"'"
	   			EndIf
	   			cQuery += " AND DB_CLIFOR  = '"+SDB->DB_CLIFOR+"'"
	   			cQuery += " AND DB_LOJA    = '"+SDB->DB_LOJA+"'"
	   		EndIf
	   		cQuery += " AND D_E_L_E_T_  = ' '"
	   		cQuery := ChangeQuery(cQuery)
	   		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	   		While (cAliasQry)->( !Eof() )
	   		   SDB->(DbGoTo((cAliasQry)->SDBRECNO))
	   			cGrvPri := AllTrim(SubStr(mv_par02,1,2))+SubStr(SDB->DB_PRIORI,3,Len(SDB->DB_PRIORI))
	   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   			//³ Ponto de entrada que permite a manipulacao do campo DB_PRIORI        ³
	   			//³ Parametros: PARAMIXB[1] = Valor que seria gravado no campo DB_PRIORI ³
	   			//³             PARAMIXB[2] = 1 para crescente / 2 para descrescente     ³
	   			//³ Retorno:    Valor a ser gravado no campo DB_PRIORI                   ³
	   			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   			If lWmsRegra
	   				cGrvPri := ExecBlock('WMSREGRA', .F., .F., {mv_par02, 1})
	   				If ValType(cGrvPri)!='C' .Or. Empty(cGrvPri)
	   					cGrvPri := mv_par02
	   				EndIf
	   			EndIf
	   			RecLock('SDB',.F.)
	   			SDB->DB_PRIORI := cGrvPri
	   			MsUnLock()
	      		(cAliasQry)->(dbSkip())
	   		EndDo
	   		(cAliasQry)->(DbCloseArea())
	   	EndIf
	   EndIf
	EndIf
	
	mv_par01 := aSvParm[1]
	mv_par02 := aSvParm[2]
	
	RestArea(aAreaSDB)
	RestArea(aAreaAnt)
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Rhm| Autor ³ Flavio Luiz Vicco        ³Data³14.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Prioriza Recurso Humano.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function WmsA330Rhm()
Local aAreaAnt   := GetArea()
Local aAreaSDB   := SDB->(GetArea())
Local cFiltroSDB := ""
Local cMsg       := ""
Local lRet       := .T.
Local cDoc       := ""
Local cSerie     := ""
Local cCarga     := ""
Local cServic    := ""
Local cDesSer    := ""
Local cRecHum    := Space(Len(SDB->DB_RECHUM))
Local aObjects   := {}
Local aPosObj    := {}
Local aInfo      := {}
Local aSize      := {}
Local nItem      := oLBox:nAt
Local aItensRh   := {}
Local aRecnoRh   := {}
Local aHList     := {}
Local aRetRegra  := {}
Local lNaoConv   := SuperGetMV("MV_WMSNREG", .F., .F.)
Local lMsgNaoC   := .F.
Local nOpca      := 0
Local nX         := 0
Local lMark      := .T.
Local lCarVz     := .F.
Local lCarga     := .F.
Local oDlg, oQual, cVar
Local oListBox
Local oOk := LoadBitmap( GetResources(), "LBOK")
Local oNo := LoadBitmap( GetResources(), "LBNO")
Local lWM330Rhm  := ExistBlock('WM330RHM')

	WmsA330Atl(.F.) // Desativa teclas de atalho
	
	If	Len(aRecno)>0
		DbSelectArea("SDB")
		SDB->(MSGoto(aRecNo[nItem]))
		cDoc       := SDB->DB_DOC
		cSerie     := SDB->DB_SERIE
		cCarga     := SDB->DB_CARGA
		cServic    := SDB->DB_SERVIC
		cDesSer    := Tabela("L4", SDB->DB_SERVIC, .F.)
		lCarVz     := Empty(SDB->DB_CARGA)
		lCarga     := WmsCarga(SDB->DB_CARGA)
		For nX := 1 To Len(aRecno)
			SDB->(MSGoto(aRecNo[nX]))
			//  Somente para Status: com problemas / a executar
			If	 SDB->DB_ESTORNO== ' ' .And. ;
				 SDB->DB_ATUEST == 'N' .And. ;
				 SDB->DB_SERVIC == cServic .And. ;
				 If(lCarVz,SDB->DB_DOC==cDoc,SDB->DB_CARGA==cCarga) .And. ;
				(SDB->DB_STATUS == aStatus[2] .Or. ;
				 SDB->DB_STATUS == aStatus[4])
				// Array ListBox
				AAdd(aItensRh,{.F., ;
				(SDB->DB_TAREFA + " - " + Tabela("L2", SDB->DB_TAREFA, .F.)), ;
				(SDB->DB_ATIVID + " - " + Tabela("L3", SDB->DB_ATIVID, .F.)), ;
				 SDB->DB_RECHUM, ;
				 SDB->DB_LOCAL, ;
				 SDB->DB_LOCALIZ, ;
				 SDB->DB_ENDDES, ;
				 If(lCarga,"",SDB->DB_DOC), ;
				 SDB->DB_PRODUTO, ;
				 Posicione("SB1",1,xFilial("SB1")+SDB->DB_PRODUTO,"B1_DESC"), ;
				(SDB->DB_RHFUNC + " - " + Posicione("SRJ",1,xFilial("SRJ")+SDB->DB_RHFUNC,"RJ_DESC")), ;
				 SDB->DB_QUANT } )
				AAdd(aRecnoRh,SDB->(RECNO()))
			EndIf
		Next nX
		If	Len(aItensRh) > 0
			nOpca := 0
			cCadastro := STR0064 // Recursos Humanos
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Dimensoes Especificas                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aSize   := MsAdvSize()
			AAdd(aObjects, {100, 080, .T., .F.})
			AAdd(aObjects, {100, 100, .T., .F.})
			aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 0, 0}
			aPosObj := MsObjSize(aInfo, aObjects)
			DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 TO aSize[6],aSize[5] OF oMainWnd PIXEL
			@ aPosObj[1,1], aPosObj[1,2] TO aPosObj[1,3], aPosObj[1,4] LABEL cCadastro OF oDlg PIXEL
			// 
			If	lCarVz
				cDoc := AllTrim(cDoc) + If(Empty(cSerie),""," / "+cSerie)
				@ 25,  12 SAY RetTitle('DB_DOC') PIXEL
				@ 25,  50 MSGET oGet2 VAR cDoc PIXEL WHEN .F.
			Else
				@ 25,  12 SAY RetTitle('DB_CARGA') PIXEL
				@ 25,  50 MSGET oGet4 VAR cCarga PIXEL WHEN .F.
			EndIf
			// 
			@ 40,  12 SAY RetTitle('DB_SERVIC') PIXEL
			@ 40,  50 MSGET oGet5 VAR cServic PIXEL WHEN .F.
			@ 40,  75 MSGET oGet6 VAR cDesSer PIXEL WHEN .F.
			// 
			@ 55,  12 SAY STR0065 PIXEL // Rec.Hum.novo:"
			@ 55,  50 MSGET oGet7 VAR cRecHum PIXEL F3 "DCD"
			// 
			AAdd( aHList, " ")
			AAdd( aHList, RetTitle("DB_TAREFA"))
			AAdd( aHList, RetTitle("DB_ATIVID"))
			AAdd( aHList, RetTitle("DB_RECHUM"))
			AAdd( aHList, RetTitle("DB_LOCAL"))
			AAdd( aHList, RetTitle("DB_LOCALIZ"))
			AAdd( aHList, RetTitle("DB_ENDDES"))
			AAdd( aHList, RetTitle("DB_DOC"))
			AAdd( aHList, RetTitle("DB_PRODUTO"))
			AAdd( aHList, RetTitle("B1_DESC"))
			AAdd( aHList, RetTitle("DB_RHFUNC"))
			AAdd( aHList, RetTitle("DB_QUANT"))
	
			oListBox := TWBrowse():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3],,aHList,,oDlg,,,,,,,,,,,,, "ARRAY", .T. )
			oListBox:SetArray(aItensRh)
			oListBox:bLine := { || {If(aItensRH[oListBox:nAT,1]==.T.,oOk,oNo), ;
				aItensRH[oListBox:nAT,2],;
				aItensRH[oListBox:nAT,3],;
				aItensRH[oListBox:nAT,4],;
				aItensRH[oListBox:nAT,5],;
				aItensRH[oListBox:nAT,6],;
				aItensRH[oListBox:nAT,7],;
				aItensRH[oListBox:nAT,8],;
				aItensRH[oListBox:nAT,9],;
				aItensRH[oListBox:nAT,10],;
				aItensRH[oListBox:nAT,11],;
				aItensRH[oListBox:nAT,12]}}
			oListBox:bLDblClick := { || (aItensRh[oListBox:nAt,1]:=!aItensRh[oListBox:nAt,1],oListBox:Refresh())}
			oListBox:bHeaderClick := { |oObj,nCol| IIF(nCol==1,WmsA330Mrk(@oListBox,@aItensRH,@lMark),Nil) }
	
			ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 2,oDlg:End()},{|| nOpca := 1,oDlg:End()}) CENTERED
			// 
			If	nOpca == 2
				For nX := 1 To Len(aItensRh)
					If	aItensRh[nX,1]
						SDB->(dbGoto(aRecnoRh[nX]))
						If	SDB->(!EOF() .And. ;
							 DB_RECHUM <> cRecHum .And. ;
							 DB_ESTORNO== ' ' .And. ;
							 DB_ATUEST == 'N' .And. ;
							(DB_STATUS == aStatus[2] .Or. ;
							 DB_STATUS == aStatus[4]))
							DCI->(DbSetOrder(2))
							If	Empty(cRecHum) .Or. DCI->(dbSeek( xFilial('DCI')+cRecHum+SDB->DB_RHFUNC,.T.))
								If !Empty(cRecHum)
									aRetRegra := {}
									// Verifica se ha regras para convocacao
									  If WmsRegra('1',SDB->DB_LOCAL,cRecHum,SDB->DB_SERVIC,SDB->DB_TAREFA,SDB->DB_ATIVID,SDB->DB_LOCALIZ,SDB->DB_ESTFIS,SDB->DB_ENDDES,SDB->DB_ESTDES,aRetRegra)
											// Analisa se convocao ou nao
											If !WmsRegra('2',,cRecHum,SDB->DB_SERVIC,SDB->DB_TAREFA,SDB->DB_ATIVID,,,,,aRetRegra,,SDB->DB_CARGA)
												lMsgNaoC := .T.
												Loop
											EndIf
										Else
											// Convocar para esta atividade somente se encontrar regra definida para o operador.
											If lNaoConv
												lMsgNaoC := .T.
												Loop
											EndIf
											// Apesar de o operador(A) nao ter regra definida, preciso analisar se outro operador(B) reservou a rua,
											// se o operador(B) ja reservou a rua o operador(A) nao sera convocado ate que a rua seja liberada.
											If !WmsRegra('3',SDB->DB_LOCAL,cRecHum,SDB->DB_SERVIC,SDB->DB_TAREFA,SDB->DB_ATIVID,SDB->DB_LOCALIZ,SDB->DB_ESTFIS,SDB->DB_ENDDES,SDB->DB_ESTDES)
												lMsgNaoC := .T.
												Loop
											EndIf
										EndIf
								EndIf
								If	lWM330Rhm
									ExecBlock('WM330RHM',.F.,.F.,{cRecHum})
								EndIf
								RecLock('SDB',.F.)
								SDB->DB_RECHUM := cRecHum
								MsUnLock()
							EndIf
						EndIf
					EndIf
				Next
				If lMsgNaoC
					Aviso('WMSA33100', STR0093, {'Ok'}) // Existem atividades que não foram atribuídas ao recurso humano devido limitação imposta pelas regras de convocação.
				  EndIf
			EndIf
		Else
			cMsg := STR0063 // Nao existem atividades a executar para este servico.
		EndIf
		If	!Empty(cFiltroSDB)
			SDB->(DbSetFilter({||&(cFiltroSDB)},cFiltroSDB))
		EndIf
	EndIf
	If	Len(cMsg) > 0
		Aviso('WMS33010' ,cMsg, {"Ok"})
	EndIf
	
	WmsA330Atl(.T.) // Reativa teclas de atalho
	WmsA330Rfr(.T.)  // Força Refresh
	RestArea(aAreaSDB)
	RestArea(aAreaAnt)
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Mrk| Autor ³ Flavio Luiz Vicco        ³Data³14.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Marca/Desmarca Atividades                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function WmsA330Mrk(oListBox, aItensRh, lMark)
Local nX
	For nX := 1 To Len(aItensRh)
		aItensRh[nX, 1] := lMark
	Next
	lMark := !lMark
	oListBox:Refresh()
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Six| Autor ³ TOTVS S/A                ³Data³14.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o indice foi criado no SDB                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Six(cAcao,nIdxSDB)
Local aAreaAnt	:= GetArea()
Local aAreaSIX	:= SIX->(GetArea())
Local lRet		:= .F.
Local cNewOrd	:= ''
Local cChave	:= ''
	If	cAcao == '1'
		cChave := 'DB_FILIAL+DB_STATUS+DB_PRIORI+DB_CARGA+DB_DOC+DB_SERIE+DB_CLIFOR+DB_LOJA+DB_ITEM+DB_SERVIC+DB_ORDTARE+DB_ORDATIV'
	EndIf
	
	SIX->(DbSetOrder(1))
	If	SIX->(DbSeek('SDB'))
		While SIX->( ! Eof() .And. SIX->INDICE == 'SDB' )
			If AllTrim(Upper(SIX->CHAVE)) == cChave
				cNewOrd := SIX->ORDEM
				lRet    := .T.
				Exit
			EndIf
			SIX->(DbSkip())
		EndDo
	EndIf
	
	If lRet
		If IsAlpha(cNewOrd)
			nIdxSDB := (Asc(cNewOrd)-55)
		Else
			nIdxSDB := Val(cNewOrd)
		EndIf
		DbSelectArea('SDB')
		DbSetOrder(nIdxSDB)
		lRet := AllTrim(Upper(IndexKey()))==cChave
	EndIf
	
	If !lRet
		Help('',1,'WMSA33010',,STR0085+cChave+STR0086,4,1) //'Criar a chave de indice '##' no SDB.'
	EndIf
	
	RestArea(aAreaSIX)
	RestArea(aAreaAnt)
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WMSA330   ºAutor  ³Microsiga           º Data ³  12/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Manutencao de Perguntas deste fonte                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()
Local cPerg      := 'WMA330'
Local nTamDoc    := TamSx3("DB_DOC")[1]
Local nTamCod    := TamSx3("B1_COD")[1]
Local nTamSX1    := Len(SX1->X1_GRUPO)

Local aHelpPor01 := {'Servico inicial para selecao das', 'atividades de WMS.'}
Local aHelpEsp01 := {'Servicio initial para seleccion', 'de las actividades de WMS.'}
Local aHelpEng01 := {'Initial service to select the', 'WMS activities.'}

Local aHelpPor02 := {'Servico final para selecao das', 'atividades de WMS.'}
Local aHelpEsp02 := {'Servicio final para seleccion', 'de las actividades de WMS.'}
Local aHelpEng02 := {'Final service to select the', 'WMS activities.'}

Local aHelpPor03 := {'Carga inicial para selecao das', 'atividades de WMS'}
Local aHelpEsp03 := {'Carga inicial para seleccion', 'de las actividades de WMS.'}
Local aHelpEng03 := {'Initial cargo to select the', 'WMS activities.'}

Local aHelpPor04 := {'Carga final para selecao das', 'atividades de WMS.'}
Local aHelpEsp04 := {'Carga final para seleccion', 'de las actividades de WMS.'}
Local aHelpEng04 := {'Final cargo to select the', 'WMS activities.'}

Local aHelpPor05 := {'Documento inicial para selecao das', 'atividades de WMS.'}
Local aHelpEsp05 := {'Documento inicial para seleccion', 'de las actividades de WMS.'}
Local aHelpEng05 := {'Initial document to select the', 'WMS activities.'}

Local aHelpPor06 := {'Documento final para selecao das', 'atividades de WMS.'}
Local aHelpEsp06 := {'Documento final para seleccion', 'de las actividades de WMS.'}
Local aHelpEng06 := {'Final document to select the', 'WMS activities.'}

Local aHelpPor07 := {'Produto inicial para selecao das', 'atividades de WMS.'}
Local aHelpEsp07 := {'Producto inicial para seleccion', 'de las actividades de WMS.'}
Local aHelpEng07 := {'Initial product to select the', 'WMS activities.'}

Local aHelpPor08 := {'Produto final para selecao das', 'atividades de WMS.'}
Local aHelpEsp08 := {'Producto final para seleccion', 'de las actividades de WMS.'}
Local aHelpEng08 := {'Final product to select the', 'WMS activities.'}

Local aHelpPor09 := {'Mostra ou nao as atividades', 'ja finalizadas'}
Local aHelpEsp09 := {'Muestra o no muestra', 'las actividades ya terminadas'}
Local aHelpEng09 := {'Show or not show', 'already ended activities'}

Local aHelpPor10 := {'Inicio da Data inicial para selecao das', 'atividades de WMS.'}
Local aHelpEsp10 := {'Inicio de la Fecha inicial para seleccion', 'de las actividades de WMS.'}
Local aHelpEng10 := {'Start of the Initial date to select the', 'WMS activities.'}

Local aHelpPor11 := {'Final da Data inicial para selecao das', 'atividades de WMS.'}
Local aHelpEsp11 := {'Final de la Fecha inicial para seleccion', 'de las actividades de WMS.'}
Local aHelpEng11 := {'End of the Initial date to select the', 'WMS activities.'}

Local aHelpPor12 := {'Inicio da Data final para selecao das', 'atividades de WMS.'}
Local aHelpEsp12 := {'Inicio de la Fecha final para seleccion', 'de las actividades de WMS.'}
Local aHelpEng12 := {'Start of the Final date to select the', 'WMS activities.'}

Local aHelpPor13 := {'Final da Data final para selecao das', 'atividades de WMS.'}
Local aHelpEsp13 := {'Final de la Fecha final para seleccion', 'de las actividades de WMS.'}
Local aHelpEng13 := {'End of the Final date to select the', 'WMS activities.'}

Local aHelpPor14 := {'Atualiza a tela baseado no tempo', 'informado no parametro MV_WMSREFS.'}
Local aHelpEsp14 := {'Actualiza la pantalla basada en el tiempo', 'informado en el parametro MV_WMSREFS.'}
Local aHelpEng14 := {'Refresh the screen based in the time', 'informed in the parameter MV_WMSREFS.'}

Local aHelpPor15 := {'Estorna serviços gerados automaticamente', 'a partir do documento original.'}
Local aHelpEsp15 := {'Reverte los servicios generados automaticamente', 'basados en el documento original.'}
Local aHelpEng15 := {'It reverses automatically generated services', 'based in the original document.'}

	// Verifica se a pergunta 14 esta atualizada - Se nao estiver, apaga todas as perguntas...
	If SX1->(MsSeek(PADR(cPerg,nTamSX1)+'14', .F.)) .And. !(SubStr(SX1->X1_PERGUNT, 1, 17)=='Atualiz.Auto.Tela')
		If SX1->(MsSeek(PADR(cPerg,nTamSX1), .F.))
			Do While !SX1->(Eof()) .And. PADR(cPerg,nTamSX1) == SX1->X1_GRUPO
				Reclock('SX1', .F.)
				dbDelete()
				MsUnlock()
				SX1->(dbSkip())
			EndDo
		EndIf
	EndIf
	// Verifica se a pergunta 05 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'05', .F.) .And. X1_TAMANHO <> nTamDoc)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTamDoc
		MsUnlock()
	EndIf
	// Verifica se a pergunta 06 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'06', .F.) .And. X1_TAMANHO <> nTamDoc)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTamDoc
		MsUnlock()
	EndIf
	// Verifica se a pergunta 07 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'07', .F.) .And. X1_TAMANHO <> nTamCod)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTamCod
		MsUnlock()
	EndIf
	// Verifica se a pergunta 08 esta atualizada
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'08', .F.) .And. X1_TAMANHO <> nTamCod)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTamCod
		MsUnlock()
	EndIf
	PutSx1(cPerg, '01', 'Servico      De  ?', 'De Servicio      ?', 'From Service     ?', 'mv_ch1', 'C', 03,      0, 0, 'G','','L4' ,'','', 'mv_par01', ''              , ''              , ''              , ''               , ''               , ''               ,'','','','','','','','','','',aHelpPor01,aHelpEng01,aHelpEsp01)
	PutSx1(cPerg, '02', 'Servico      Ate ?', 'A Servicio       ?', 'To Service       ?', 'mv_ch2', 'C', 03,      0, 0, 'G','','L4' ,'','', 'mv_par02', ''              , ''              , ''              , 'zzz'            , ''               , ''               ,'','','','','','','','','','',aHelpPor02,aHelpEng02,aHelpEsp02)
	PutSx1(cPerg, '03', 'Carga        De  ?', 'De Carga         ?', 'From Load        ?', 'mv_ch3', 'C', 06,      0, 0, 'G','',''   ,'','', 'mv_par03', ''              , ''              , ''              , ''               , ''               , ''               ,'','','','','','','','','','',aHelpPor03,aHelpEng03,aHelpEsp03)
	PutSx1(cPerg, '04', 'Carga        Ate ?', 'A Carga          ?', 'To Load          ?', 'mv_ch4', 'C', 06,      0, 0, 'G','',''   ,'','', 'mv_par04', ''              , ''              , ''              , 'zzzzzz'         , ''               , ''               ,'','','','','','','','','','',aHelpPor04,aHelpEng04,aHelpEsp04)
	PutSx1(cPerg, '05', 'Documento    De  ?', 'De Documento     ?', 'From Document    ?', 'mv_ch5', 'C', nTamDoc, 0, 0, 'G','',''   ,'','', 'mv_par05', ''              , ''              , ''              , ''               , ''               , ''               ,'','','','','','','','','','',aHelpPor05,aHelpEng05,aHelpEsp05)
	PutSx1(cPerg, '06', 'Documento    Ate ?', 'A Documento      ?', 'To Document      ?', 'mv_ch6', 'C', nTamDoc, 0, 0, 'G','',''   ,'','', 'mv_par06', ''              , ''              , ''              , 'zzzzzz'         , ''               , ''               ,'','','','','','','','','','',aHelpPor06,aHelpEng06,aHelpEsp06)
	PutSx1(cPerg, '07', 'Produto      De  ?', 'De Producto      ?', 'From Product     ?', 'mv_ch7', 'C', nTamCod, 0, 0, 'G','','SB1','','', 'mv_par07', ''              , ''              , ''              , ''               , ''               , ''               ,'','','','','','','','','','',aHelpPor07,aHelpEng07,aHelpEsp07)
	PutSx1(cPerg, '08', 'Produto      Ate ?', 'A Producto       ?', 'To Product       ?', 'mv_ch8', 'C', nTamCod, 0, 0, 'G','','SB1','','', 'mv_par08', ''              , ''              , ''              , 'zzzzzzzzzzzzzzz', ''               , ''               ,'','','','','','','','','','',aHelpPor08,aHelpEng08,aHelpEsp08)
	PutSx1(cPerg, '09', 'Finalizados      ?', 'Terminadas       ?', 'Finished         ?', 'mv_ch9', 'N', 01,      0, 2, 'C','',''   ,'','', 'mv_par09', 'Sim'           , 'Si'            , 'Yes'           , ''               , 'Nao'            , 'No'             ,'No','','','','','','','','','',aHelpPor09,aHelpEng09,aHelpEsp09)
	PutSx1(cPerg, '10', 'Data Inicial De  ?', 'De Fecha Inicial ?', 'From Initial Date?', 'mv_cha', 'D', 08,      0, 0, 'G','',''   ,'','', 'mv_par10', ''              , ''              , ''              , ''               , ''               , ''               ,'','','','','','','','','','',aHelpPor10,aHelpEng10,aHelpEsp10)
	PutSx1(cPerg, '11', 'Data Inicial Ate ?', 'A Fecha Inicial  ?', 'To Initial Date  ?', 'mv_chb', 'D', 08,      0, 0, 'G','',''   ,'','', 'mv_par11', ''              , ''              , ''              , '"31/12/49"'     , ''               , ''               ,'','','','','','','','','','',aHelpPor11,aHelpEng11,aHelpEsp11)
	PutSx1(cPerg, '12', 'Data Final   De  ?', 'De Fecha Final   ?', 'From Final Date  ?', 'mv_chc', 'D', 08,      0, 0, 'G','',''   ,'','', 'mv_par12', ''              , ''              , ''              , ''               , ''               , ''               ,'','','','','','','','','','',aHelpPor12,aHelpEng12,aHelpEsp12)
	PutSx1(cPerg, '13', 'Data Final   Ate ?', 'A Fecha Final    ?', 'To Final Date    ?', 'mv_chd', 'D', 08,      0, 0, 'G','',''   ,'','', 'mv_par13', ''              , ''              , ''              , '"31/12/49"'     , ''               , ''               ,'','','','','','','','','','',aHelpPor13,aHelpEng13,aHelpEsp13)
	PutSx1(cPerg, '14', 'Atualiz.Auto.Tela?', 'Act.Auto.Pantalla?', 'Autom.Scr.Refresh?', 'mv_che', 'N', 01,      0, 3, 'C','',''   ,'','', 'mv_par14', 'Refresh 1o Reg', 'Refresh 1o Reg', 'Refresh 1st Re', ''               , 'Refresh Ult.Reg', 'Refresh Ult.Reg','Refresh Last Re','Refresh Mesmo Reg.','Refresh Mismo Reg.','Refresh Same Rec.','Sem Refresh','Sin Refresh','No Refresh','','','',aHelpPor14,aHelpEng14,aHelpEsp14)
	PutSx1(cPerg, '15', 'Estorna Serv.Aut.?', 'Reverte Serv.Aut.?', 'Revers.Auto.Serv.?', 'mv_chf', 'N', 01,      0, 2, 'C','',''   ,'','', 'mv_par15', 'Sim'           , 'Si'            , 'Yes'           , ''               , 'Nao'            , 'No'             ,'No','','','','','','','','','',aHelpPor15,aHelpEng15,aHelpEsp15)
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Log| Autor ³ Flavio Luiz Vicco        ³Data³09.06.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Mostra Log de divergencia na conferencia                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Log()
Local cWmsDoc  := SuperGetMV("MV_WMSDOC",.F.,"")
Local nTamDoc  := TamSX3('DB_DOC')[1]
Local nTamCar  := TamSX3('DB_CARGA')[1]
Local oDlg
Local oFont
Local cMemo    := ""
Local cSeekDCN := ""
Local nItem    := oLBox:nAt
Local cDocto   := ""
Local cCarga   := ""
Local cMapSep  := ""
Local cLogFile := ""

	WmsA330Atl(.F.) // Desativa teclas de atalho
	
	If	Len(aRecno)>0
		DbSelectArea("SDB")
		SDB->(MSGoto(aRecNo[nItem]))
		If  SDB->(!EOF())
			cDocto	:= SDB->DB_DOC
			cCarga	:= SDB->DB_CARGA
			cMapSep := If(SDB->(FieldPos("DB_MAPSEP"))>0,AllTrim(SDB->DB_MAPSEP),"")
			// Mostra registro de Ocorrencias (DCN)
			If	!Empty(SDB->DB_OCORRE)
				DbSelectArea("DCN")
				DCN->(DbSetOrder(2)) // DCN_FILIAL+DCN_PROD+DCN_LOCAL+DCN_NUMSEQ+DCN_DOC+DCN_SERIE+DCN_CLIFOR+DCN_LOJA+DCN_ITEM
				If	DCN->(MSSeek(cSeekDCN:=(xFilial("DCN")+SDB->(DB_PRODUTO+DB_LOCAL))))
					Do While DCN->(!EOF() .And. DCN_FILIAL+DCN_PROD+DCN_LOCAL+DCN_DOC+DCN_SERIE+DCN_CLIFOR+DCN_LOJA+DCN_ENDER==cSeekDCN+SDB->(DB_DOC+DB_SERIE+DB_CLIFOR+DB_LOJA+DB_LOCALIZ))
						If	Empty(cMemo)
							cMemo += STR0071+CRLF // Ocorrencias Registradas:
						EndIf
						cMemo += DCN->DCN_NUMERO+" - "+DCN->DCN_OCORR+" - "
						cMemo += AllTrim(Posicione("DCM",1,xFilial("DCM")+DCN->DCN_OCORR,"DCM_DESCRI"))+CRLF
						cMemo += DCN->DCN_STATUS+" - "+AllTrim(Substr(x3FieldToCbox("DCN_STATUS",DCN->DCN_STATUS),4))+" / "
						cMemo += DToC(DCN->DCN_DTINI)+" - "+DCN->DCN_HRINI
						If	!Empty(DCN->DCN_DTFIM)
							cMemo += " / "+DToC(DCN->DCN_DTFIM)+" - "+DCN->DCN_HRFIM
						EndIf
						cMemo += CRLF
						If	!Empty(DCN->DCN_ACAO)
							cMemo += DCN->DCN_ACAO+" - "+AllTrim(Substr(x3FieldToCbox("DCN_ACAO",DCN->DCN_ACAO),4))+CRLF
						EndIf
						cMemo += Replicate("-",80)+CRLF
						DCN->(dbSkip())
					EndDo
				EndIf
			EndIf
			If	WmsCarga(cCarga)
				If !Empty(cMapSep)
					cLogFile := "EX"+AllTrim(Padr(cCarga,nTamCar))+".LOG"
				Else
					cLogFile := "RF"+AllTrim(Padr(cCarga,nTamCar))+".LOG"
				EndIf
			Else
				cLogFile := "RF"+AllTrim(Padr(cDocto,nTamDoc))+".LOG"
			EndIf
			// MV_WMSDOC - Define o diretorio onde serao armazenados os documentos/logs gerados pelo WMS.
			// Este parametro deve estar preenchido com um diretorio criado abaixo do RootPath.
			// Exemplo: Preencha o parametro com \WMS para o sistema mover o log de ocorrencias do diretorio
			// C:\MP8\SYSTEM p/o diretorio C:\MP8\WMS
			If	!Empty(cWmsDoc)
				cWmsDoc := AllTrim(cWmsDoc)
				If	Right(cWmsDoc,1)$"/\"
					cWmsDoc := Left(cWmsDoc,Len(cWmsDoc)-1)
				EndIf
				cLogFile := cWmsDoc+"\"+cLogFile
			EndIf
			If	File(cLogFile) .Or. !Empty(cMemo)
				// MostraErro()
				DEFINE FONT oFont NAME "Courier New" SIZE 5,0
				cMemo += MemoRead(cLogFile)
				DEFINE MSDIALOG oDlg TITLE cLogFile FROM 3,0 TO 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cMemo MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL // Apaga
				ACTIVATE MSDIALOG oDlg CENTER
			EndIf
		EndIf
	EndIf
	WmsA330Atl(.T.) // Reativa teclas de atalho
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Sld| Autor ³ Flavio Luiz Vicco        ³Data³03.09.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exibe Saldos dos enderecos origem e destino                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Sld()
Local aAreaAnt := GetArea()
Local aAreaSDB := SDB->(GetArea())
Local nItem    := oLBox:nAt
Local lRadioF  := (SuperGetMV('MV_RADIOF')=='S')
Local cStatRF  := "1"
Local aItSld   := {}
Local nSaldoOri:= 0
Local nSaldoDes:= 0
Local oDlgSld
Local oLBxSld
	WmsA330Atl(.F.) // Desativa teclas de atalho
	
	If	Len(aRecno)>0
		DbSelectArea("SDB")
		SDB->(MSGoto(aRecNo[nItem]))
		// Endereco Origem
		nSaldoOri := SaldoSBF(SDB->DB_LOCAL,SDB->DB_LOCALIZ,SDB->DB_PRODUTO, Nil, Nil, Nil, .F., SDB->DB_ESTFIS)
		ConSldRF(SDB->DB_LOCAL, SDB->DB_LOCALIZ, SDB->DB_PRODUTO, Nil, Nil, @nSaldoOri, lRadioF, cStatRF, .F., .T., .T., .T.)
		AAdd(aItSld,{STR0066,SDB->DB_LOCAL,SDB->DB_LOCALIZ,Transform(nSaldoOri,PesqPict("SDB","DB_QUANT"))}) // Origem
		// Endereco Destino
		nSaldoDes := SaldoSBF(SDB->DB_LOCAL,SDB->DB_ENDDES, SDB->DB_PRODUTO, Nil, Nil, Nil, .F., SDB->DB_ESTDES)
		ConSldRF(SDB->DB_LOCAL, SDB->DB_ENDDES, SDB->DB_PRODUTO, Nil, Nil, @nSaldoDes, lRadioF, cStatRF, .F., .T., .T., .T.)
		AAdd(aItSld,{STR0067,SDB->DB_LOCAL,SDB->DB_ENDDES, Transform(nSaldoDes,PesqPict("SDB","DB_QUANT"))}) // Destino
		// Exibe Saldos dos enderecos
		DEFINE MSDIALOG oDlgSld TITLE STR0068 FROM 3,0 TO 160,480 PIXEL // Saldos (c/Servicos WMS)
		@ 05, 04 SAY RetTitle('DB_PRODUTO') PIXEL
		@ 05, 40 MSGET oGet1 VAR SDB->DB_PRODUTO PIXEL WHEN .F.
		@ 20, 04 LISTBOX oLBxSld VAR cVar FIELDS HEADER STR0069,RetTitle("DB_LOCAL"),RetTitle("DB_LOCALIZ"),STR0070 SIZE 235,45 OF oDlgSld PIXEL // Endereco // Saldo
		oLBxSld:SetArray(aItSld)
		oLBxSld:bLine := {||{aItSld[oLBxSld:nAT,1],aItSld[oLBxSld:nAT,2],aItSld[oLBxSld:nAT,3],aItSld[oLBxSld:nAT,4]}}
		DEFINE SBUTTON  FROM 65,200 TYPE 1 ACTION oDlgSld:End() ENABLE OF oDlgSld PIXEL
		ACTIVATE MSDIALOG oDlgSld CENTER
	EndIf
	WmsA330Atl(.T.) // Reativa teclas de atalho
	RestArea(aAreaSDB)
	RestArea(aAreaAnt)
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³WmsA330Msg| Autor ³ Flavio Luiz Vicco        ³Data³25.05.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Envia mensagens para coletores de radiofrequencia.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function WmsA330Msg()
Local nX
Local nCountMsg:= 0
Local oMemo
Local cMemo
Local oFont
Local oDlgMsg
Local cNumCol
	If	Len(aRecno)>0
		nItem := oLBox:nAt
		DbSelectArea("SDB")
		SDB->(MSGoto(aRecNo[nItem]))
		cCodOpe := SDB->DB_RECHUM
		If Empty(cCodOpe)
			MsgAlert(STR0081) // Ordem de separacao nao alocada.
			Return
		EndIf
		cNumCol := RetNumCol(cCodOpe)
		If	Empty(cNumCol)
			Return
		EndIf
		//--
		DEFINE FONT oFont NAME "Mono AS" SIZE 8,20
		DEFINE MSDIALOG oDlgMsg FROM 0,0 TO 100,300  Pixel TITLE OemToAnsi(STR0082+cNumCol) // Mensagem para o coletor
			@ 0,0 GET oMemo  VAR cMemo MEMO SIZE 150,30 OF oDlgMsg PIXEL
			TButton():New( 035,001, STR0087, oDlgMsg, {|| MemoWrite('VT'+cNumCol+'.MSG',cMemo),oDlgMsg:End()}, 38, 11,,, .F., .t., .F.,, .F.,,, .F. ) // Enviar
			TButton():New( 035,111, STR0088, oDlgMsg, {|| oDlgMsg:End()}, 38, 11,,, .F., .t., .F.,, .F.,,, .F. ) // Sair
			oMemo:oFont:=oFont
	
		ACTIVATE MSDIALOG oDlgMsg CENTERED
	EndIf
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RetNumCol | Autor ³ Flavio Luiz Vicco        ³Data³25.05.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Enva mensagens para coletores de radiofrequencia.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RetNumCol(cCodOpe)
Local aAreaSav := GetArea()
Local cLinha   := Space(70)
Local cNumCol  := ""
Local cNomCol  := ""
Local cNomUsr  := ""
Local nX       := 0
Local aColetor := Directory("VT*.SEM")
Local nHTemp

Default cCodOpe := SDB->DB_RECHUM
	// Eliminar coletores com conexao morta
	If	!ISSRVUNIX()
		aColetor := Directory("VT*.SEM")
		For nX := 1 to Len(aColetor)
			nHTemp := FOpen(aColetor[nX,1],16)
			FClose(nHTemp)
			If	nHTemp > 0
				FErase(aColetor[nX,1])
			EndIf
		Next nX
	EndIf
	// Procura o usuario nos coletores ativos
	cNomUsr  := UsrRetName(cCodOpe)
	aColetor := Directory("VT*.SEM")
	For nX := 1 to Len(aColetor)
		cLinha  := Memoread(aColetor[nX,1])
		cNomCol := Subs(cLinha,4,25)
		If	AllTrim(cNomCol) == Alltrim(cNomUsr)
			cNumCol := Left(cLinha,3)
			Exit
		EndIf
	Next nX
	If	Empty(cNumCol)
		MsgAlert(STR0083,STR0061) // Atencao //Operador com RF desligado.
	EndIf
	RestArea(aAreaSav)
Return( cNumCol )
//----------------------------------------------------------------------//
//------------------ Reprocessa a Regra de Convocação ------------------//
//----------------------------------------------------------------------//
Static Function WmsA330Rep(nOpc)
	Local aAreaAnt  := GetArea()
	Local aAreaSDB  := SDB->(GetArea())
	Local cQuery    := ''
	Local cQueryPE  := ''
	Local nItem     := oLBox:nAt
	Local cCliFor   := ''
	Local cLoja     := ''
	Local cCarga    := ''
	Local cAliasSDB := GetNextAlias()

	Default nOpc := '2'

	Private aLibSDB := {}
	WmsA330Atl(.F.) // Desativa teclas de atalho

	If nOpc == '1' // Monta a query para reprocessar de acordo com o documento

		If Len(aRecno) > 0

			DbSelectArea("SDB")
			SDB->(MsGoTo(aRecNo[nItem]))

			If SDB->(!Eof())

				cCarga  := SDB->DB_CARGA
				cDocto  := SDB->DB_DOC
				cCliFor := SDB->DB_CLIFOR
				cLoja   := SDB->DB_LOJA

				cQuery := "SELECT DB_LOCAL, DB_SERVIC, R_E_C_N_O_ RECNOSDB "
				cQuery +=  " FROM "+RetSqlName('SDB')+" SDB"
				cQuery += " WHERE DB_FILIAL = '"+xFilial("SDB")+"'"
				cQuery +=   " AND DB_ESTORNO = ' '"
				cQuery +=   " AND DB_STATUS  = '-'"
				cQuery +=   " AND DB_ATUEST  = 'N'"
				If !(Empty(mv_par01) .And. Upper(mv_par02) == Replicate('Z', Len(mv_par02)))
					cQuery += " AND DB_SERVIC >= '"+mv_par01+"'"
					cQuery += " AND DB_SERVIC <= '"+mv_par02+"'"
				EndIf
				If WmsCarga(cCarga)
					cQuery += " AND DB_CARGA  = '"+cCarga+"'"
				Else
					cQuery += " AND DB_DOC    = '"+cDocto+"'"
					cQuery += " AND DB_CLIFOR = '"+cCliFor+"'"
					cQuery += " AND DB_LOJA   = '"+cLoja+"'"
				EndIf
				If	mv_par09 == 2
					cQuery += " AND NOT DB_STATUS IN ('"+aStatus[1]+"','"+aStatus[6]+"')"
				EndIf
				If !(Empty(mv_par10) .And. DtoS(mv_par11) == '20491231')
					cQuery += " AND DB_DATA >= '"+DToS(mv_par10)+"'"
					cQuery += " AND DB_DATA <= '"+DToS(mv_par11)+"'"
				EndIf
				If !(Empty(mv_par12) .And. DtoS(mv_par13) == '20491231')
					cQuery += " AND DB_DATAFIM >= '"+DToS(mv_par12)+"'"
					cQuery += " AND DB_DATAFIM <= '"+DToS(mv_par13)+"'"
				EndIf
				If !(Empty(mv_par07) .And. Upper(mv_par08) == Replicate('Z', Len(mv_par08)))
					cQuery += " AND DB_PRODUTO >= '"+mv_par07+"'"
					cQuery += " AND DB_PRODUTO <= '"+mv_par08+"'"
				EndIf
				cQuery +=   " AND D_E_L_E_T_ = ' '"
				// Ponto de Entrada WM330QRY para a alteracao da Query
				If	ExistBlock('WM330QRY')
					If	ValType(cQueryPE:=ExecBlock('WM330QRY',.F.,.F.)) == 'C'
						cQuery += cQueryPE
					EndIf
				EndIf
				cQuery += " ORDER BY "+SqlOrder(SDB->(IndexKey(nIndSDB)))

			EndIf
		EndIf

	ElseIf nOpc == '2' // Monta a query para reprocessar todos

		cQuery := "SELECT DB_LOCAL, DB_SERVIC, R_E_C_N_O_ RECNOSDB "
		cQuery +=  " FROM "+RetSqlName('SDB')+" SDB"
		cQuery += " WHERE DB_FILIAL = '"+xFilial("SDB")+"'"
		cQuery +=   " AND DB_ESTORNO = ' '"
		cQuery +=   " AND DB_STATUS  = '-'"
		cQuery +=   " AND DB_ATUEST  = 'N'"
		If !(Empty(mv_par01) .And. Upper(mv_par02) == Replicate('Z', Len(mv_par02)))
			cQuery += " AND DB_SERVIC >= '"+mv_par01+"'"
			cQuery += " AND DB_SERVIC <= '"+mv_par02+"'"
		EndIf
		If !(Empty(mv_par03) .And. Upper(mv_par04) == Replicate('Z', Len(mv_par04)))
			cQuery += " AND DB_CARGA >= '"+mv_par03+"'"
			cQuery += " AND DB_CARGA <= '"+mv_par04+"'"
		EndIf
		If !(Empty(mv_par05) .And. Upper(mv_par06) == Replicate('Z', Len(mv_par06)))
			cQuery += " AND DB_DOC >= '"+mv_par05+"'"
			cQuery += " AND DB_DOC <= '"+mv_par06+"'"
		EndIf
		If	mv_par09 == 2
			cQuery += " AND NOT DB_STATUS IN ('"+aStatus[1]+"','"+aStatus[6]+"')"
		EndIf
		If !(Empty(mv_par10) .And. DtoS(mv_par11) == '20491231')
			cQuery += " AND DB_DATA >= '"+DToS(mv_par10)+"'"
			cQuery += " AND DB_DATA <= '"+DToS(mv_par11)+"'"
		EndIf
		If !(Empty(mv_par12) .And. DtoS(mv_par13) == '20491231')
			cQuery += " AND DB_DATAFIM >= '"+DToS(mv_par12)+"'"
			cQuery += " AND DB_DATAFIM <= '"+DToS(mv_par13)+"'"
		EndIf
		If !(Empty(mv_par07) .And. Upper(mv_par08) == Replicate('Z', Len(mv_par08)))
			cQuery += " AND DB_PRODUTO >= '"+mv_par07+"'"
			cQuery += " AND DB_PRODUTO <= '"+mv_par08+"'"
		EndIf
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		// Ponto de Entrada WM330QRY para a alteracao da Query
		If	ExistBlock('WM330QRY')
			If	ValType(cQueryPE:=ExecBlock('WM330QRY',.F.,.F.)) == 'C'
				cQuery += cQueryPE
			EndIf
		EndIf
		cQuery += " ORDER BY "+SqlOrder(SDB->(IndexKey(nIndSDB)))

	EndIf

	If !Empty(cQuery) // Validação para quando escolhida opção por documento e não existirem registros na tela

		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSDB,.F.,.T.)

		// Carrega os registros SDB no array privado aLibSDB, para ser utilizado posteriormente pela função WmsExeDCF
		While (cAliasSDB)->(!Eof())
			AAdd(aLibSDB,{cStatAExe,(cAliasSDB)->RECNOSDB,(cAliasSDB)->DB_LOCAL,(cAliasSDB)->DB_SERVIC})
			(cAliasSDB)->(DbSkip())
		EndDo

		(cAliasSDB)->(DbCloseArea())

	EndIf

	If !Empty(aLibSDB)
		WmsExeDCF('2')  // Executa a regra e disponibiliza os registros do SDB para convocação
		WmsA330Rfr(.T.) // Refresh na tela
	Else
		WMSMessage(STR0108) // Não existem registros aptos a reprocessar! A opção de reprocessar regra de convocação só pode ser executada em registros sem status definido."
	EndIf
	WmsA330Atl(.T.) // Reativa teclas de atalho

	RestArea(aAreaSDB)
	RestArea(aAreaAnt)
Return