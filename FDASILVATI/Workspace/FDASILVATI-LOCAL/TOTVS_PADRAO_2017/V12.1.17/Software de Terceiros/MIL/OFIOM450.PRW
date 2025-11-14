// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º  09    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "PROTHEUS.CH" 
#Include "OFIOM450.CH"

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Vinicius Gati
    @since  12/08/2015
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "007756_1"

/*/{Protheus.doc} OFIOM450
	@author       Luis Delorme
	@since        27/10/2013
	@description  Requisição e Devolução de Ferramentas
/*/
Function OFIOM450()
	Private lReq := .T.
	Private oReqFer := Mil_RequisicaoFerramenta():New()
	Private aRotina := MenuDef()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho da tela de atualizacoes                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private cCadastro := OemToAnsi(STR0005)
	Private nUsado    := 0
	Private cAlmBFer  := GetNewPar("MV_MIL0020", '') // BLOQUEADO FERRAMENTAS     
	Private cDocumento := ""
	
	If(Empty(cAlmBFer))
		Alert(STR0021) // explicação de necessidade de parametro
		Return
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	mBrowse( 6, 1, 22, 75, "VDP" )
Return

/*/{Protheus.doc} OA450D
	@author       Luis Delorme
	@since        27/10/2013
	@description  Chama função padrão de novo row porém de devolução
/*/
Function OA450D(cAlias, nReg, nOpc)
	lReq := .F. // Devolucao
	OA450(cAlias, nReg, nOpc)
	lReq := .T.
return

/*/{Protheus.doc} OA450
	@author       Luis Delorme
	@since        27/10/2013
	@description  Monta Tela
/*/
Function OA450(cAlias, nReg, nOpc)
	Local aObjects  := {} , aInfo := {}, aPos := {}
	Local aSizeHalf := MsAdvSize(.T.)  // Tamanho Maximo da Janela (.T.=TOOLBAR,.F.=SEM TOOLBAR)
	Local bCampo    := { |nCPO| Field(nCPO) } , nCntFor := 0 , _ni := 0 , _lRet := .T.
	Local nPosRec   := 0
	Local cTitulo , cAliasEnchoice , cAliasGetD , cLinOk , cTudOk , cFieldOk
	Local nQtdTot := nQtdReq := nQtdDev := 0
	Local lVD3_LOCAL := VD3->(FieldPos("VD3_LOCAL")) <> 0

	Private nRecVDP := 0
	Private aCols   := {}, aHeader := {} , aCpoEnchoice  := {}
	Private aTELA[0][0],aGETS[0]
	Private nLenAcols := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Opcoes de acesso para a Modelo 3                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if nOpc == 4
		nOpcE  := 2
		nOpcG  := 4
		INCLUI := .F.
		ALTERA := .T.
	else
		nOpcE := nOpcG := nOpc
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria variaveis M->????? da Enchoice                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegToMemory("VDP", INCLUI )

	aCpoEnchoice := {}
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("VDP")
	While !Eof() .AND. (x3_arquivo == "VDP")
		If X3USO(x3_usado).and.cNivel >=x3_nivel .and. Alltrim(x3_campo) != "VDP_TIPMOV"
			AADD(aCpoEnchoice,x3_campo)
//			&("M->"+x3_campo) := CriaVar(x3_campo)
		EndIf
		dbSkip()
	EndDo
	If !(INCLUI)
		DbSelectArea("VDP")
		nRecVDP := VDP->(RecNo()) // VDP posicionado no Browse
		For nCntFor := 1 TO FCount()
			M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
		Next
		if nOpc == 4
			M->VDP_TIPMOV := "0"
		EndIf
	Else
		M->VDP_TIPMOV := "1"
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria aHeader e aCols da GetDados                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nUsado:=0
	dbSelectArea("SX3")
	dbSeek("VD3")
	aHeader:={}
	While !Eof().And.(x3_arquivo=="VD3")
		If X3USO(x3_usado) .And. cNivel>=x3_nivel .And. !(Alltrim(x3_campo) $ "VD3_CODIGO.VD3_SEQUEN.VD3_NUMOSV.VD3_TIPTEM")
			nUsado := nUsado + 1
			Aadd(aHeader, { TRIM(X3Titulo()), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal,x3_valid,;
				x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
			&("M->"+x3_campo) := CriaVar(x3_campo)
		EndIf
		dbSkip()
	EndDo

	// Inclui coluna de registro atraves de funcao generica
	dbSelectArea("VD3")
	ADHeadRec("VD3", aHeader)
	// Posicao do registro
	nPosRec := Len(aHeader)
	nUsado  := Len(aHeader)

	aCols   := {}
	dbSelectArea("VD3")
	dbSetOrder(1)
	VD3->(dbSeek(xFilial("VD3")+M->VDP_CODIGO))

	// 'Devolver' e Tipo Devolucao nao pega row do VDP setado para mostrar na tela, só requisição
	If nOpc == 3 .OR. !VD3->(Found()) .OR. (nOpc == 4 .AND. ( VDP->(Eof())))
		// cabeçalho e row em branco
		aCols := { Array(nUsado+1) }
		aCols[1,nUsado+1]:=.F.
		For _ni:=1 to nUsado
			If IsHeadRec(aHeader[_ni,2])
				aCols[Len(aCols),_ni] := 0
			ElseIf IsHeadAlias(aHeader[_ni,2])
				aCols[Len(aCols),_ni] := "VD3"
			Else
				aCols[1,_ni] := CriaVar(aHeader[_ni,2])
			EndIf
		Next
	Else
		While !eof() .And. VD3->VD3_FILIAL == xFilial("VD3") .and. M->VDP_CODIGO == VD3->VD3_CODIGO
			AADD( aCols, Array(nUsado + 1) )
			For _ni := 1 to nUsado
				If IsHeadRec(aHeader[_ni ,2])
					aCols[Len(aCols), _ni] := VD3->(RecNo())
				ElseIf IsHeadAlias(aHeader[_ni, 2])
					aCols[Len(aCols), _ni] := "VD3"
				Else
					aCols[Len(aCols), _ni] := IIf( aHeader[_ni,10] # "V" , FieldGet(FieldPos(aHeader[_ni,2])) , CriaVar(aHeader[_ni,2]))
				EndIf
			Next
			aCols[Len(aCols),nUsado+1] := .F.

			if !inclui
				DBSelectArea("VO9")
				DBSetOrder(1) // VO9_FILIAL+VO9_CODFER
				DBSeek(xFilial("VO9") + VD3->VD3_CODFER)
				DBSelectArea("SB1")
				DBSetOrder(1)
				DBSeek(xFilial("SB1") + VO9->VO9_CODPRO)
				If !lVD3_LOCAL
					M->VD3_LOCAL := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")
				Endif

				DbSelectArea("SB5")
				DBSetOrder(1)
				DbSeek( xFilial("SB5") + VO9->VO9_CODPRO )

				If FG_POSVAR("VD3_LOCALI") > 0 
					aCols[Len(aCols), FG_POSVAR("VD3_LOCALI")] := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
				Endif

				If GetNewPar("MV_MIL0076","S") == "S" // Controla Estoque no SB2
					DBSelectArea("SB2")
					DBSetOrder(1) // B2_FILIAL+B2_COD+B2_LOCAL
					nSaldoFer := 0
					if DBSeek(xFilial("SB2") + VO9->VO9_CODPRO + IIF( M->VDP_TIPMOV == "1" ,M->VD3_LOCAL , cAlmBFer ))
						nSaldoFer := SaldoSb2()
					EndIf
					M->VD3_QTDDIS := nSaldoFer
					aCols[Len(aCols), FG_POSVAR("VD3_QTDDIS")] := nSaldoFer
				Else
					cQuery := "SELECT SUM(VD3.VD3_QTDMOV) AS QTD"
					cQuery += "  FROM "+RetSQLName("VD3")+" VD3 "
					cQuery += " WHERE VD3.VD3_FILIAL = '"+xFilial("VD3")+"'"
					cQuery += "   AND VD3.VD3_CODFER = '"+VD3->VD3_CODFER+"'"
					cQuery += "   AND VD3.D_E_L_E_T_=' '"
					nQtdReq := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='1'")
					nQtdDev := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='0'")
					cQuery := "SELECT SUM(VO9.VO9_QTDFER) AS QTD"
					cQuery += "  FROM "+RetSQLName("VO9")+" VO9 "
					cQuery += " WHERE VO9.VO9_FILIAL = '"+xFilial("VO9")+"'"
					cQuery += "   AND VO9.VO9_CODFER = '"+VD3->VD3_CODFER+"'"
					cQuery += "   AND VO9.D_E_L_E_T_=' '"
					nQtdTot := FM_SQL(cQuery)
					M->VD3_QTDDIS := nQtdTot + ( nQtdDev - nQtdReq )
					aCols[Len(aCols), FG_POSVAR("VD3_QTDDIS")] := M->VD3_QTDDIS
				EndIf
				
			EndIf

			DbSelectArea("VD3")
			dbSkip()
		EndDo
		nLenaCols := Len(aCols)
	EndIf

	If nOpc == 4 // alterar/devolver
		nOpc          := 3
		INCLUI        := .T.
		ALTERA        := .F.	
		M->VDP_TIPMOV := "0"
	EndIf

	If nOpc == 3 // incluir/requisitar
		M->VDP_CODIGO = GetSXENum('VDP', 'VDP_CODIGO')
		ROLLBACKSXE()
	EndIf

	If Len(aCols)>0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa a Modelo 3                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTitulo        := STR0005
		cAliasEnchoice := "VDP"
		cAliasGetD     := "VD3"
		cLinOk         := "FG_OBRIGAT() .and. OM450VQTD()"
		cTudOk         := "AllwaysTrue()"
		cFieldOk       := "OA450FOK() .and. FG_MEMVAR()"
		aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
		aAdd( aObjects, { 0 ,  40 , .T. , .F. } ) // Enchoice
		aAdd( aObjects, { 0 , 100 , .T. , .T. } ) // MsGetDados
		
		aPos := MsObjSize( aInfo, aObjects )
		
		DEFINE MSDIALOG oOFIOM450 FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE cTitulo OF oMainWnd PIXEL
		
		EnChoice(cAliasEnchoice,nReg,nOpcE,,,,aCpoEnchoice,{aPos[1,1],aPos[1,2],aPos[1,3],aPos[1,4]},,3,,,,,,.F.)
		
		oGetDados := MsGetDados():New(aPos[2,1], aPos[2,2], aPos[2,3], aPos[2,4], nOpcG, cLinOk, cTudOk, "", IIf(nOpcG > 2 .and. nOpcG < 5,.T.,.F.),,,,, cFieldOk)
		
		oGetDados:oBrowse:bChange := {|| FG_AALTER("VD3",nLenaCols,oGetDados) }
		
		ACTIVATE MSDIALOG oOFIOM450 ON INIT EnchoiceBar(oOFIOM450,{|| IIf(oGetDados:TudoOk().And.obrigatorio(aGets,aTela).And.OA450GRA(nOpc),oOFIOM450:End(),.F.) },{|| OM450Fechar(oOFIOM450) }) CENTER

	EndIf

Return

/*/{Protheus.doc} OA450FOK
	@author       Luis Delorme
	@since        27/10/2013
	@description  Verifica duplicidade
/*/
Function OA450FOK()
Local nQtdTot := 0
Local nQtdReq := 0
Local nQtdDev := 0
Local lVD3_LOCAL := VD3->(FieldPos("VD3_LOCAL")) <> 0

Do Case	
	
	Case ReadVar() == "M->VDP_NUMOSV"
		VO1->(DbSetOrder(1))
		If !VO1->(DbSeek(xFilial("VO1")+M->VDP_NUMOSV))
			MsgStop(STR0027,STR0026) // Ordem de Serviço não encontrada!
			Return .f.
		EndIf
		If VO1->VO1_STATUS <> "A"
			MsgStop(STR0028,STR0026) // O status da Ordem de Serviço deve ser Aberta!
			Return .f.
		EndIf
		M->VPD_TIPTEM := space(TamSX3("VDP_TIPTEM")[1])

	Case ReadVar() == "M->VDP_TIPTEM"
		aSER := FMX_CALSER(M->VDP_NUMOSV, M->VDP_TIPTEM, , , .f., .f., .t., .f., .f., .f., , )
		aPEC := FMX_CALPEC(M->VDP_NUMOSV, M->VDP_TIPTEM, , , .f., .f., .f., .t., .f., .f., .f., , , .f., .f.)
		If ( len(aSER)+len(aPEC) ) <= 0
			MsgStop(STR0029,STR0026) // O Tipo de Tempo não esta Aberto!
			Return .f.
		EndIf

	Case ReadVar() == "M->VD3_CODFER"
		if Ascan(aCols,{|x| x[FG_POSVAR("VD3_CODFER")] == M->VD3_CODFER }) # 0 .and. Ascan(aCols,{|x| x[FG_POSVAR("VD3_CODFER")] == M->VD3_CODFER }) # n
			Help("  ",1,"EXISTCHAV")
			Return .F.
		EndIf
		DBSelectArea("VO9")
		DBSetOrder(1) // VO9_FILIAL+VO9_CODFER
		if !DBSeek(xFilial("VO9") + M->VD3_CODFER)
			return .F.
		EndIf
		DBSelectArea("SB1")
		DBSetOrder(1)
		DBSeek(xFilial("SB1")+VO9->VO9_CODPRO)
		M->VD3_LOCAL := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")
		If lVD3_LOCAL
			aCols[n,FG_POSVAR("VD3_LOCAL")] := M->VD3_LOCAL
		Endif

		DbSelectArea("SB5")
		DBSetOrder(1)
		DbSeek( xFilial("SB5") + VO9->VO9_CODPRO )

		If FG_POSVAR("VD3_LOCALI") > 0 
			M->VD3_LOCALI := aCols[n, FG_POSVAR("VD3_LOCALI")] := FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
		Endif
		
		DBSelectArea("SB2")
		DBSetOrder(1) // B2_FILIAL+B2_COD+B2_LOCAL
		If GetNewPar("MV_MIL0076","S") == "S" // Controla Estoque no SB2
			nSaldoFer := 0
			if DBSeek(xFilial("SB2")+VO9->VO9_CODPRO + IIF(M->VDP_TIPMOV == "1", M->VD3_LOCAL, cAlmBFer))
				nSaldoFer := SaldoSB2()
			EndIf
			M->VD3_QTDDIS := nSaldoFer	
			aCols[n,FG_POSVAR("VD3_QTDDIS")] := nSaldoFer
		Else
			cQuery := "SELECT SUM(VD3.VD3_QTDMOV) AS QTD"
			cQuery += "  FROM "+RetSQLName("VD3")+" VD3 "
			cQuery += " WHERE VD3.VD3_FILIAL = '"+xFilial("VD3")+"'"
			cQuery += "   AND VD3.VD3_CODFER = '"+M->VD3_CODFER+"'"
			cQuery += "   AND VD3.D_E_L_E_T_=' '"
			nQtdReq := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='1'")
			nQtdDev := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='0'")
			cQuery := "SELECT SUM(VO9.VO9_QTDFER) AS QTD"
			cQuery += "  FROM "+RetSQLName("VO9")+" VO9 "
			cQuery += " WHERE VO9.VO9_FILIAL = '"+xFilial("VO9")+"'"
			cQuery += "   AND VO9.VO9_CODFER = '"+M->VD3_CODFER+"'"
			cQuery += "   AND VO9.D_E_L_E_T_=' '"
			nQtdTot := FM_SQL(cQuery)
			M->VD3_QTDDIS := nQtdTot + ( nQtdDev - nQtdReq )   
			aCols[n,FG_POSVAR("VD3_QTDDIS")] := M->VD3_QTDDIS
		Endif
		M->VD3_GRUFER := VO9->VO9_GRUFER
		aCols[n,FG_POSVAR("VD3_GRUFER")] := VO9->VO9_GRUFER

	Case ReadVar() == "M->VD3_QTDMOV"
		if M->VD3_QTDMOV > M->VD3_QTDDIS .and. lReq
			MsgInfo(STR0006,STR0026)
			return .F.
		EndIf

	Case ReadVar() == "M->VD3_LOCAL" .and. M->VDP_TIPMOV == "1"

		DBSelectArea("SB2")
		DBSetOrder(1) // B2_FILIAL+B2_COD+B2_LOCAL
		If GetNewPar("MV_MIL0076","S") == "S" // Controla Estoque no SB2
			nSaldoFer := 0
			if DBSeek(xFilial("SB2")+VO9->VO9_CODPRO + M->VD3_LOCAL)
				nSaldoFer := SaldoSB2()
			EndIf
			M->VD3_QTDDIS := nSaldoFer	
			aCols[n,FG_POSVAR("VD3_QTDDIS")] := nSaldoFer
		Else
			cQuery := "SELECT SUM(VD3.VD3_QTDMOV) AS QTD"
			cQuery += "  FROM "+RetSQLName("VD3")+" VD3 "
			cQuery += " WHERE VD3.VD3_FILIAL = '"+xFilial("VD3")+"'"
			cQuery += "   AND VD3.VD3_CODFER = '"+M->VD3_CODFER+"'"
			cQuery += "   AND VD3.D_E_L_E_T_=' '"
			nQtdReq := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='1'")
			nQtdDev := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='0'")
			cQuery := "SELECT SUM(VO9.VO9_QTDFER) AS QTD"
			cQuery += "  FROM "+RetSQLName("VO9")+" VO9 "
			cQuery += " WHERE VO9.VO9_FILIAL = '"+xFilial("VO9")+"'"
			cQuery += "   AND VO9.VO9_CODFER = '"+M->VD3_CODFER+"'"
			cQuery += "   AND VO9.D_E_L_E_T_=' '"
			nQtdTot := FM_SQL(cQuery)
			M->VD3_QTDDIS := nQtdTot + ( nQtdDev - nQtdReq )   
			aCols[n,FG_POSVAR("VD3_QTDDIS")] := M->VD3_QTDDIS
		Endif


EndCase
//
Return .T.

/*/{Protheus.doc} OA450GRA
	@author       Luis Delorme
	@since        27/10/2013
	@description  Checagem de validade da movimentação
/*/
Function OA450GRA(nOpc)
	Local nQtdReq   := 0
	Local nQtdDev   := 0
	Local cQueryReq := ''
	Local cQueryDev := ''
	Local nRecVD3   := 0 
	Local lDOCSDB := VD3->(FieldPos("VD3_DOCSDB")) <> 0
	Local lVDP_NUMOSV := VDP->(FieldPos("VDP_NUMOSV")) <> 0
	Local lVD3_LOCAL := VD3->(FieldPos("VD3_LOCAL")) <> 0
	//Local oLogger  := Mil_Logger():New('Query_DEV_REQ.log')

	Local lRet := .T. , i := 0
	Private lMsFinalAuto := .T., lMsHelpAuto := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executar processamento                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Inclui := .F.
	Altera := .F.

	If nOpc # 2
		
		Inclui := IIF( M->VDP_TIPMOV == oReqFer:TipoRequisicao(), .T., .F. ) // INCLUIR/REQUISITAR
		Altera := IIF( M->VDP_TIPMOV == oReqFer:TipoDevolucao() , .T., .F. ) // ALTERA/DEVOLVER

		If lVDP_NUMOSV 
			If M->VDP_TIPMOV == oReqFer:TipoRequisicao() // Requisitar Ferramenta
				If Empty(M->VDP_NUMOSV) .or. Empty(M->VDP_TIPTEM)
					MsgStop(STR0030,STR0026) // Necessário informar a Ordem de Serviço e o Tipo de Tempo aonde a Ferramenta será utilizada.
					Return .f.
				EndIf
			EndIf
		EndIf

		Begin Transaction
		
		// Grava arquivo filho
		If lRet

			//Checa se existe ao menos uma ferramenta requisitada
			// Contar o numero de rows que nao estao deletados(== .F.na ultima coluna) e deve retornar mais de 0
			oArrHelp := Mil_ArrayHelper():New()
			If oArrHelp:Count(aCols, {|el| el[Len(el)] == .F. }) < 1
				MsgStop(STR0022,STR0026)
				DisarmTransaction()
				return .F.
			EndIf

			// Grava arquivo pai
			If Inclui .OR. Altera
				RecLock("VDP",.T.)
				FG_GRAVAR("VDP")
				VDP->VDP_FILIAL := xFilial("VDP")
				VDP->VDP_CODIGO := GetSXENum("VDP","VDP_CODIGO")
				VDP->VDP_TIPMOV := M->VDP_TIPMOV
				VDP->VDP_CODPRO := M->VDP_CODPRO
				If lVDP_NUMOSV
					VDP->VDP_NUMOSV := M->VDP_NUMOSV
					VDP->VDP_TIPTEM := M->VDP_TIPTEM
				EndIf
				VDP->VDP_DATMOV := dDatabase
				MsUnlock()
				CONFIRMSX8()
			EndIf

			nSeqReq := 0

			For i:=1 to len(aCols)

				If aCols[i,Len(aCols[i])]
					Loop // Desconsiderar linha deletada
				EndIf

				If !lReq
					cQueryReq := "SELECT SUM(VD3_QTDMOV) AS SOMA FROM "+RetSqlName("VD3") + " VD3 "
					cQueryReq += "INNER JOIN "+RetSqlName("VDP") + " VDP ON ( " 
					cQueryReq += "     VDP_FILIAL = '" + xFilial("VDP") + "'"
					cQueryReq += "     AND VDP_CODIGO = VD3_CODIGO " 
					cQueryReq += "     AND VDP.D_E_L_E_T_ =  ' ' ) "
					cQueryReq += " WHERE VD3_FILIAL ='" + xFilial("VD3") + "'"
					cQueryReq += " AND VD3_CODFER='" + aCols[I,FG_POSVAR("VD3_CODFER")] + "'"
					cQueryReq += " AND VDP_CODPRO = '" + M->VDP_CODPRO + "'"
					If lVDP_NUMOSV
						cQueryReq += " AND VDP_NUMOSV = '" + M->VDP_NUMOSV + "'"
						cQueryReq += " AND VDP_TIPTEM = '" + M->VDP_TIPTEM + "'"
					EndIf
					cQueryReq += " AND VDP_TIPMOV = '1'"
					cQueryReq += " AND VD3.D_E_L_E_T_=' '"
					nQtdReq := FM_SQL(cQueryReq)

					cQueryDev := "SELECT SUM(VD3_QTDMOV) AS SOMA FROM "+RetSqlName("VD3") + " VD3 "
					cQueryDev += "INNER JOIN "+RetSqlName("VDP") + " VDP ON ( "
					cQueryDev += "     VDP_FILIAL = '" + xFilial("VDP") + "'"
					cQueryDev += "     AND VDP_CODIGO = VD3_CODIGO " 
					cQueryDev += "     AND VDP.D_E_L_E_T_ =  ' ' ) "
					cQueryDev += " WHERE VD3_FILIAL ='" + xFilial("VD3") + "'"
					cQueryDev += " AND VD3_CODFER='" + aCols[I,FG_POSVAR("VD3_CODFER")] + "'"
					cQueryDev += " AND VDP_CODPRO = '" + M->VDP_CODPRO + "'"
					If lVDP_NUMOSV
						cQueryDev += " AND VDP_NUMOSV = '" + M->VDP_NUMOSV + "'"
						cQueryDev += " AND VDP_TIPTEM = '" + M->VDP_TIPTEM + "'"
					EndIf
					cQueryDev += " AND VDP_TIPMOV = '0'"
					cQueryDev += " AND VD3.D_E_L_E_T_=' '"
					nQtdDev := FM_SQL(cQueryDev)

					If aCols[I,FG_POSVAR("VD3_QTDMOV")] > (nQtdReq - nQtdDev)
						MsgStop( IIf(lVDP_NUMOSV, AllTrim(RetTitle("VDP_NUMOSV"))+": "+M->VDP_NUMOSV+" - "+M->VDP_TIPTEM+CHR(13)+CHR(10)+CHR(13)+CHR(10),"")+; 
								 STR0023 + Alltrim(aCols[I,FG_POSVAR("VD3_CODFER")]) + STR0024 + Alltrim(STR(nQtdReq - nQtdDev)) ,STR0026)
						DisarmTransaction()
						If nRecVDP > 0
							VDP->(DbGoTo(nRecVDP)) // voltar no registro posicionado no browse VDP
						EndIf
						return .F.
					EndIf
				EndIf

				If (Inclui .or. Altera) .And. !aCols[i,Len(aCols[i])]
					RecLock("VD3", .T. )
					FG_GRAVAR("VD3",aCols,aHeader,i)
					VD3->VD3_FILIAL := xFilial("VD3")
					VD3->VD3_CODIGO := VDP->VDP_CODIGO
					VD3->VD3_TIPMOV := VDP->VDP_TIPMOV
					VD3->VD3_CODPRO := VDP->VDP_CODPRO
					If lVDP_NUMOSV
						VD3->VD3_NUMOSV := VDP->VDP_NUMOSV
						VD3->VD3_TIPTEM := VDP->VDP_TIPTEM
					EndIf
					VD3->VD3_QTDMOV := aCols[I,FG_POSVAR("VD3_QTDMOV")]
					VD3->VD3_DATMOV := VDP->VDP_DATMOV
					nSeqReq++
					VD3->VD3_SEQUEN := STRZERO(nSeqReq,TamSX3("VD3_SEQUEN")[1])
					MsUnlock()  
					nRecVD3 := VD3->(Recno())
				EndIf
				DBSelectArea("VO9")
				DBSetOrder(1) // VO9_FILIAL+VO9_CODFER
				DBSeek(xFilial("VO9") + VD3->VD3_CODFER)
				If GetNewPar("MV_MIL0076","S") == "S" // Controla Estoque no SB2
					if !OA450RESIT(VO9->VO9_CODPRO, VD3->VD3_QTDMOV, VDP->VDP_TIPMOV,IIf(lVD3_LOCAL,aCols[I,FG_POSVAR("VD3_LOCAL")],nil))
						Return(.f.)					
					Endif
					If nRecVD3 > 0 .and. lDOCSDB
						DBSelectArea("VD3")
						Dbgoto(nRecVD3)
						RecLock("VD3", .F. )
						VD3->VD3_DOCSDB := cDocumento 
						MsUnlock()
					Endif	
				Endif
			Next
			
		EndIf
		
		END TRANSACTION
		
		lMsHelpAuto := .F.
		lMsFinalAuto := .F.

		If !lRet
			MostraErro()
			Return( .F. )
		Else
			OM450DocComp()
		EndIf
	EndIf

Return(lRet)

/*/{Protheus.doc} OA450RESIT
	@author       Luis Delorme
	@since        27/10/13
	@description  Grava Movimentação
	@param cCodProd , String , Codigo do produto(SB1)
	@param nQuant   , Number , Quantidade Movimentada
	@param cOper    , String , Tipo de Movimentacao do VDP, estao documentadas na classe Mil_RequisicaoFerramenta
	@param cArmLoc  , String , Armazém de onde a Ferramente será Retirada ou Retornada (em caso de Devolução)
/*/
Function OA450RESIT(cCodProd, nQuant, cOper, cArmLoc)
	Local nTamAEstq := 0
	Local nPosAEstq
	Local nUltPos
	Local l261IntWMS := a261IntWMS()

	Default cArmLoc := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")
	///////////////////////////////////////////////////
	// Posicoes no Vetor de Integracao com o MATA261 //
	///////////////////////////////////////////////////
	nTamAEstq := 21
	If l261IntWMS
		nTamAEstq += 1
	EndIf
	nTamAEstq += 1
	If SD3->(FieldPos("D3_IDDCF"))>0 .And. l261IntWMS
		nTamAEstq += 1
	EndIf
	If SD3->(FieldPos("D3_OBSERVA")) <> 0
		nTamAEstq += 1
	EndIf
	///////////////////////////////////////////////////


	cDocumento  := Criavar("D3_DOC")
	cDocumento	:= IIf(Empty(cDocumento),NextNumero("SD3",2,"D3_DOC",.T.),cDocumento)
	cDocumento	:= A261RetINV(cDocumento)

	aItensNew := {}
	AADD (aItensNew, { cDocumento, ddatabase })
	DBSelectArea("SB1")
	DBSetOrder(1)
	DBSeek(xFilial("SB1") + cCodProd)

	AADD( aItensNew , Array(nTamAEstq) )
	nPosAEstq := Len(aItensNew)
	// Produto Origem
	aItensNew[nPosAEstq,01] := SB1->B1_COD
	aItensNew[nPosAEstq,02] := SB1->B1_DESC
	aItensNew[nPosAEstq,03] := SB1->B1_UM
	aItensNew[nPosAEstq,04] := IIf(cOper == oReqFer:TipoRequisicao(), cArmLoc , cAlmBFer)
	aItensNew[nPosAEstq,05] := IIf(Localiza(SB1->B1_COD),FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2"),Space(15))
	// Produto Destino
	aItensNew[nPosAEstq,06] := SB1->B1_COD
	aItensNew[nPosAEstq,07] := SB1->B1_DESC
	aItensNew[nPosAEstq,08] := SB1->B1_UM
	aItensNew[nPosAEstq,09] := IIf(cOper == oReqFer:TipoRequisicao(), cAlmBFer, cArmLoc )
	aItensNew[nPosAEstq,10] := IIf(Localiza(SB1->B1_COD),FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2"),Space(15))
	//
	aItensNew[nPosAEstq,11] := ""
	aItensNew[nPosAEstq,12] := ""
	aItensNew[nPosAEstq,13] := ""
	aItensNew[nPosAEstq,14] := criavar('D3_DTVALID')
	aItensNew[nPosAEstq,15] := criavar('D3_POTENCI')
	aItensNew[nPosAEstq,16] := nQuant
	aItensNew[nPosAEstq,17] := criavar("D3_QTSEGUM")
	aItensNew[nPosAEstq,18] := criavar("D3_ESTORNO")
	aItensNew[nPosAEstq,19] := criavar("D3_NUMSEQ")
	aItensNew[nPosAEstq,20] := criavar("D3_LOTECTL")
	aItensNew[nPosAEstq,21] := aItensNew[nPosAEstq,14]

	nUltPos := 21
	If l261IntWMS
		aItensNew[nPosAEstq,++nUltPos] := criavar("D3_SERVIC")
	EndIf
	aItensNew[nPosAEstq,++nUltPos] := criavar("D3_ITEMGRD")
	If SD3->(FieldPos("D3_IDDCF"))>0 .And. l261IntWMS
		aItensNew[nPosAEstq,++nUltPos] := criavar("D3_IDDCF")
	EndIf
	If SD3->(FieldPos("D3_OBSERVA")) <> 0
		aItensNew[nPosAEstq,++nUltPos] := criavar("D3_OBSERVA")
	EndIf

	lMsErroAuto := .F.
	MSExecAuto({ |x| MATA261(x) }, aItensNew)
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
		Return .F.
	EndIf

return(.T.)

/*/{Protheus.doc} MenuDef
	@author       Vinicius Gati
	@since        07/05/2014
	@description  Monta o menu do browse
/*/
Static Function MenuDef()
	Local aRotina := {                      ; 
		{ STR0001 ,"axPesqui"       , 0 , 1 },;	// Pesquisar
		{ STR0002 ,"OA450"          , 0 , 2 },;	// Visualizar
		{ STR0003 ,"OA450"          , 0 , 3 },;	// Incluir/Requisitar
		{ STR0004 ,"OA450D"         , 0 , 4 },; // Alterar/Devolver
		{ STR0020 ,"OM450DocComp"   , 0 , 5 } ; // Imprimir Req/Dev
	} 
Return aRotina


/*/{Protheus.doc} OM450DocComp
	@author       Vinicius Gati
	@since        30/04/2014
	@description  Impressão de um documento de comprovação de movimento de ferramenta, DEVE ESTAR POSICIONADO O VDP
/*/
Function OM450DocComp()
	Local   oTecDAO       := Mil_PrestadorDAO():New()
	Local   oMvFerDAO     := Mil_ControleFerramentasDAO():New()
	Local   cTitulo       := STR0010
	Local   nFor          := 0
	Local   aRequisicoes  := {} // Array com as 'ferramentas requisitadas'(VD3's) do VDP

	Local   cDesc2        := ""
	Local   cDesc3        := ""
	Local   cAlias        := "VO9"
	Private nLin          := 0
	Private m_Pag         := 1
	Private aPag          := 1
	Private nIte          := 1
	// confs da impressao            ?  ?        ?  ?  ?  ?  Filtro padrao, ?
	Private aReturn       := {'######', 1, '!!!!!', 2, 2, 1,            "", 1} //"Zebrado"###"Administracao"
	Private cTamanho      := "M"     // P/M/G
	Private cLimite       := 220     // 80/132/220
	Private aOrdem        := {}      // Ordem do Relatorio
	Private cNomProg      := "OFIOM450"
	Private cNomeRel      := "OFIOM450"
	Private nLastKey      := 0


	If ExistBlock("OM450IMP")
		ExecBlock("OM450IMP",.f.,.f.,{VDP->VDP_CODIGO})
	Else
		cNomeRel := SetPrint(cAlias, cNomeRel,, @cTitulo, cTitulo, cDesc2, cDesc3, .F.,,, cTamanho)
		If aReturn[1] == '######' // Caso cancelar a impressão
			Return                  // não imprime nada
		EndIf
		SetDefault(aReturn, cAlias)

		SB5->(DbSetOrder(1))

		// Cabecalho
		//            titulo  , cabecalho, cabecalho cont, nome programa, tamanho , nCaracter
		nLin := cabec(cTitulo ,        '',             '',      cNomProg, cTamanho, 15) + 1 // +1 pra pular uma linha do cabecalho

		aRequisicoes := oMvFerDAO:GetRequisicoes(VDP->VDP_CODIGO)

		nLin := OM450PrintLine(nLin, '')
		nLin := OM450PrintLine(nLin, STR0025 + VDP->VDP_CODIGO) // 'Código da Req.:'
		nLin := OM450PrintLine(nLin, '')

		// Cabeçalho impresso agora vem o relatório em si
		nLin := OM450PrintLine(nLin, STR0007 + ': ' + TRANSFORM( VDP->VDP_DATMOV, PESQPICT('VDP', 'VDP_DATMOV') ) )
		nLin := OM450PrintLine(nLin, STR0008 + ': ' + oTecDAO:GetName(VDP->VDP_CODPRO))
		nLin := OM450PrintLine(nLin, "")
		nLin := OM450PrintLine(nLin, "")
		nLin := OM450PrintLine(nLin, STR0009 + " " + IIF( VDP->VDP_TIPMOV == oReqFer:TipoDevolucao(), STR0015, STR0016))
		nLin := OM450PrintLine(nLin, "")
		//                                Cod Ferramenta      Ferramenta          Qtd                 CodProduto Sb1
		nLin := OM450PrintLine(nLin, PADR(STR0011, 22) + PADR(STR0012, 22) + PADR(STR0013, 10) + PADR(STR0017, 20)+ PADR(STR0034, 20)+ PADR(STR0035, 10)+ PADR(STR0036, 8))
		nLin := OM450PrintLine(nLin, Replicate("-", 120)) // separador cabecalho x lista de dados

		For nFor := 1 To Len(aRequisicoes)
			oReq := aRequisicoes[nFor]

			DbSelectArea('VO9') // Tbl Ferramentas
			DBSetOrder(1)
			DbSeek( xFilial('VO9') + oReq:CodigoFerramenta() )

			cLinha := ''
			cLinha += PADR( oReq:CodigoFerramenta(), 21 ) + ' ' // Cod fer
			cLinha += PADR( VO9->VO9_DESFER        , 21 ) + ' ' // Nome Fer
			cLinha += PADR( oReq:Quantidade()      , 09 ) + ' ' // Qtd.
			cLinha += PADR( VO9->VO9_CODPRO        , 19 ) + ' ' // Cod. SB1
			
			DbSelectArea("SB5")
			DbSeek( xFilial("SB5") + VO9->VO9_CODPRO )

			cLinha += PADR( FM_PRODSBZ(VO9->VO9_CODPRO,"SB5->B5_LOCALI2") , 19 ) + ' ' // Localização

			cLinha += PADR( oReq:NumeroOs()        , 9 ) + ' ' // Numero OS
			cLinha += PADR( oReq:TipoTempo()       , 7 ) + ' ' // Tipo Tempo

			nLin := OM450PrintLine(nLin, cLinha)
		Next

		// Espaço para assinaturas
		nLin := OM450PrintLine(nLin, "")
		nLin := OM450PrintLine(nLin, "")
		nLin := OM450PrintLine(nLin, "")
		nLin := OM450PrintLine(nLin, "")

		// Assinaturas
						OM450PrintLine(nLin,       Replicate("_", 40)      )
		nLin := OM450PrintLine(nLin, PADL( Replicate("_", 40), 110))

						OM450PrintLine(nLin,       PADC(STR0018, 40)      )
		nLin := OM450PrintLine(nLin, PADL( PADC(STR0019, 40), 110)) // 80 é o tamanho da coluna em caracteres dando espaco de 30 entre os '_' da 110
		
		If aReturn[5] == 1
			OurSpool( cNomeRel )
		EndIf
	EndIf

	MS_FLUSH()
Return

/*/{Protheus.doc} OM450PrintLine
	@author       Vinicius Gati
	@since        30/04/2014
	@description  Usado para imprimir uma linha em um relatorio retornando a prox. linha para imprimir mais conteudo
	@param        nLin , Int   , linha que sera colocada o conteudo
	@param        cData, String, Será impresso em uma linha no relatorio
/*/
Function OM450PrintLine(nLin, cData)
	@ nLin, 00 PSAY cData
Return nLin+1

/*/{Protheus.doc} OM450Fechar
	@author       Vinicius Gati
	@since        30/04/2014
	@description  Cancela SX3Num e fecha a dialog
	
/*/
Static Function OM450Fechar(oFrm)
	ROLLBACKSXE()
Return oFrm:End()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OM450VQTD³ Autor ³ Andre Luis Almeida    ³ Data ³ 01/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da Qtde de Ferramentas                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nQtdTot = Quantidade TOTAL da ferramenta a validar         ³±±
±±³          ³ cCodFer = Codigo da ferramenta a validar                   ³±±
±±³          ³ cTipMov = Tipo de Movimento a validar                      ³±±
±±³          ³           ' ' = Alteracao na Qtd do cadastro da ferramenta ³±±
±±³          ³           '1' = Requisicao da ferramenta                   ³±±
±±³          ³           '0' = Devolucao da ferramenta                    ³±±
±±³          ³ cCodPro = Codigo do Produtivo                              ³±±
±±³          ³ cNumOSV = Numero da OS                                     ³±±
±±³          ³ cTipTem = Tipo de Tempo                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OM450VQTD(nQtdTot,cCodFer,cTipMov,cCodPro,cNumOSV,cTipTem)
Local lRet    := .f.
Local nQtdReq := 0
Local nQtdDev := 0
Local cQuery  := ""
Local lVDP_NUMOSV := VDP->(FieldPos("VDP_NUMOSV")) <> 0
Default nQtdTot := 0
Default cTipMov := M->VDP_TIPMOV
Default cCodPro := M->VDP_CODPRO
Default cCodFer := M->VD3_CODFER
Default cNumOSV := IIf(lVDP_NUMOSV,M->VDP_NUMOSV,"")
Default cTipTem := IIf(lVDP_NUMOSV,M->VDP_TIPTEM,"")
//
If GetNewPar("MV_MIL0076","S") == "S" // Controla Estoque no SB2

	lRet := .t.

Else

	If cTipMov == "0"
		////////////////////////////////////////////////
		// Esta tentando DEVOLVER ferramenta          //
		////////////////////////////////////////////////
		cQuery := "SELECT SUM(VD3.VD3_QTDMOV) AS QTD"
		cQuery += "  FROM "+RetSQLName("VD3")+" VD3 "
		cQuery += " WHERE VD3.VD3_FILIAL = '"+xFilial("VD3")+"'"
		cQuery += "   AND VD3.VD3_CODPRO = '"+cCodPro+"'"
		If lVDP_NUMOSV
			If !Empty(cNumOSV)
				cQuery += " AND VD3.VD3_NUMOSV = '"+cNumOSV+"'"
			EndIf
			If !Empty(cTipTem)
				cQuery += " AND VD3.VD3_TIPTEM = '"+cTipTem+"'"
			EndIf
		EndIf
		cQuery += "   AND VD3.VD3_CODFER = '"+cCodFer+"'"
		cQuery += "   AND VD3.D_E_L_E_T_=' '"
		nQtdReq := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='1'")
		nQtdDev := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='0'")
		nQtdDev += M->VD3_QTDMOV // somar variavel de memoria
		If ( nQtdDev <= nQtdReq )
			lRet := .t.
		Else
			MsgStop(STR0010+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
					STR0012+Transform(( nQtdReq - ( nQtdDev - M->VD3_QTDMOV ) ),"@E 9999"),STR0026) // Impossivel devolver a ferramenta! / Quantidade maxima permitida: / Atencao
		EndIf
	Else
		cQuery := "SELECT SUM(VD3.VD3_QTDMOV) AS QTD"
		cQuery += "  FROM "+RetSQLName("VD3")+" VD3 "
		cQuery += " WHERE VD3.VD3_FILIAL = '"+xFilial("VD3")+"'"
		cQuery += "   AND VD3.VD3_CODFER = '"+cCodFer+"'"
		cQuery += "   AND VD3.D_E_L_E_T_=' '"
		nQtdReq := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='1'")
		nQtdDev := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='0'")
		If nQtdTot == 0
			cQuery := "SELECT SUM(VO9.VO9_QTDFER) AS QTD"
			cQuery += "  FROM "+RetSQLName("VO9")+" VO9 "
			cQuery += " WHERE VO9.VO9_FILIAL = '"+xFilial("VO9")+"'"
			cQuery += "   AND VO9.VO9_CODFER = '"+cCodFer+"'"
			cQuery += "   AND VO9.D_E_L_E_T_=' '"
			nQtdTot := FM_SQL(cQuery)
		EndIf
		If Funname() == "OFIOA050" // Condicao chamada pelo cadastro de Ferramentas
			////////////////////////////////////////////////
			// Esta tentando ALTERAR a qtde de ferramenta //
			////////////////////////////////////////////////
			If ( nQtdTot + ( nQtdDev - nQtdReq ) ) >= 0
				lRet := .t.
			Else
				MsgStop(STR0011+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
						STR0013+Transform(( nQtdReq - nQtdDev ),"@E 9999"),STR0026) // Impossivel alterar a quantidade da ferramenta! / Quantidade minima permitida: / Atencao
			EndIf
		Else
			If cTipMov == "1"
				////////////////////////////////////////////////
				// Esta tentando REQUISITAR ferramenta        //
				////////////////////////////////////////////////
				nQtdReq += M->VD3_QTDMOV // somar variavel de memoria
				If ( nQtdTot + ( nQtdDev - nQtdReq ) ) >= 0
					// verificar/informar que o produtivo ja esta com a mesma ferramenta requisitada //
					cQuery := "SELECT SUM(VD3.VD3_QTDMOV) AS QTD"
					cQuery += "  FROM "+RetSQLName("VD3")+" VD3 "
					cQuery += " WHERE VD3.VD3_FILIAL = '"+xFilial("VD3")+"'"
					cQuery += "   AND VD3.VD3_CODPRO = '"+cCodPro+"'"
					If lVDP_NUMOSV
						If !Empty(cNumOSV)
							cQuery += " AND VD3.VD3_NUMOSV = '"+cNumOSV+"'"
						EndIf
						If !Empty(cTipTem)
							cQuery += " AND VD3.VD3_TIPTEM = '"+cTipTem+"'"
						EndIf
					EndIf
					cQuery += "   AND VD3.VD3_CODFER = '"+cCodFer+"'"
					cQuery += "   AND VD3.D_E_L_E_T_=' '"
					nQtdReq := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='1'")
					nQtdDev := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='0'")
					If nQtdReq > nQtdDev
		                VO9->(DbSetOrder(1))
		                VO9->(DbSeek(xFilial("VO9")+cCodFer))
						If MsgYesNo(STR0014+CHR(13)+CHR(10)+CHR(13)+CHR(10)+VO9->VO9_GRUFER+" "+cCodFer+Transform(nQtdReq-nQtdDev,"@E 9999")+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0015,STR0026) // O produtivo ja possui a mesma ferramenta requisitada! / Deseja requisitar mais? / Atencao
							lRet := .t.
						EndIf
					Else
						lRet := .t.
					EndIf
				Else	
					MsgStop(STR0009+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0012+Transform(( nQtdTot + ( nQtdDev - ( nQtdReq - M->VD3_QTDMOV ) ) ),"@E 9999"),STR0026) // Impossivel requisitar a ferramenta! / Quantidade maxima permitida: / Atencao
				EndIf
			EndIf
		EndIf
	EndIf

EndIf

Return(lRet)

/*/{Protheus.doc} OM450VFER
	@author       Andre Luis Almeida
	@since        21/11/2017
	@description  Valida se existe Ferramentas Requisitadas e não devolvidas
	@param        _cNroOS, String, Numero da OS
	@param        _cTpTem, String, Tipo de Tempo da OS
	@param        _cChamada, String, Momento da Chamada ( 1 - Liberação / 2 - Fechamento / 3 - Cancelamento )
/*/
Function OM450VFER( _cNroOS , _cTpTem , _cChamada )
Local nQtdReq  := 0
Local nQtdDev  := 0
Local cQuery   := ""
Local lRet     := .t.
//
	AjustaHelp()
//
VAI->(dbSetOrder(4))
VAI->(MsSeek(xFilial("VAI")+__cUserID))
If !Empty(VAI->VAI_VOSFER) .and. _cChamada $ VAI->VAI_VOSFER
	cQuery := "SELECT SUM(VD3.VD3_QTDMOV) AS QTD"
	cQuery += "  FROM "+RetSQLName("VD3")+" VD3 "
	cQuery += " WHERE VD3.VD3_FILIAL = '"+xFilial("VD3")+"'"
	cQuery += "   AND VD3.VD3_NUMOSV = '"+_cNroOS+"'"
	cQuery += "   AND VD3.VD3_TIPTEM = '"+_cTpTem+"'"
	cQuery += "   AND VD3.D_E_L_E_T_ = ' '"
	nQtdReq := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='1'")
	nQtdDev := FM_SQL(cQuery+" AND VD3.VD3_TIPMOV='0'")
	If nQtdReq > nQtdDev
		Help(" ",1,"M450VFERR",,CHR(13)+CHR(10)+_cNroOS+" - "+_cTpTem,3,0)
		lRet := .f.
	EndIf
EndIf
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaHelp ³ Autor ³ Andre Luis Almeida   ³ Data ³ 21/11/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajuta help da Rotina                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHelp()

Local aHelpEng, aHelpSpa, aHelpPor

aHelpPor := { STR0031 , STR0032 } // Existe(m) Ferramenta(s) requisitada(s) para a Ordem de Serviço / Tipo de Tempo.
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("PM450VFERR",aHelpPor,aHelpEng,aHelpSpa,.t.)

aHelpPor := { STR0033 } // Favor devolver a(s) Ferramenta(s).
aHelpEng := aHelpSpa :=	aHelpPor
PutHelp("SM450VFERR",aHelpPor,aHelpEng,aHelpSpa,.t.)

Return

/*----------------------------------------------------
 Suavizar a nova verificação de integração com o WMS
------------------------------------------------------*/
Static Function a261IntWMS(cProduto)
Default cProduto := ""
	If FindFunction("IntWMS")
		Return IntWMS(cProduto)
	Else
		Return IntDL(cProduto)
	EndIf
Return