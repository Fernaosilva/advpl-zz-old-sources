#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "WMSA431.CH"

// Gráficos
#DEFINE GRAF_SIT_ATUAL       1
#DEFINE GRAF_SIT_POS_DESFRAG 2

#DEFINE QTD_END_OCUPADO 1
#DEFINE QTD_END_LIVRE   2
#DEFINE PERCENT_OCUPADO 3
#DEFINE PERCENT_LIVRE   4
// Array aAux
#DEFINE PRODUTO  1
#DEFINE ARMAZEM  2
#DEFINE ENDERECO 3
#DEFINE SALDOD14 4
#DEFINE ESPACO   5
#DEFINE LOTECTL  7
#DEFINE NUMLOTE  8
#DEFINE USADO   11
#DEFINE ORDEM   13
// Array aMainPar
#DEFINE MAIN_PRODUT 1
#DEFINE MAIN_LOCAL  2
#DEFINE MAIN_QTDE   3
#DEFINE MAIN_LOTECT 4
#DEFINE MAIN_NUMLOT 5
#DEFINE MAIN_ENDORI 6
#DEFINE MAIN_ESTFIS 7
#DEFINE MAIN_ENDDES 8
#DEFINE MAIN_PRDORI 9

#DEFINE WMSA43101 "WMSA43101"
#DEFINE WMSA43102 "WMSA43102"
#DEFINE WMSA43103 "WMSA43103"
#DEFINE WMSA43104 "WMSA43104"

//-----------------------------------
/*{Protheus.doc}
Desfragmentador de Estoque

@author Felipe Machado de Oliveira
@version P12
@Since	25/07/13
@obs Desfragmentador de Estoque
*/
//-----------------------------------
Function WMSA431()
Local lAtiva := .F.
Local aCols := {}
Local aColsSX3 := {}
Local aSeek := {}
Local aIndex := {}
Local aProdSX3 := {}
Local aEndSX3 := {}
Local aCoors := FWGetDialogSize(oMainWnd)
Local oLayer := Nil

Private oDlg := Nil
Private oMrkBrw := Nil
Private aMainPar	:= {}
Private aCamposTmp := {}
Private cAliasTmp
Private aLibSDB := {}
Private oGrafLeft := Nil
Private oGrafRight := Nil
Private oRight := Nil
Private oLeft := Nil

Private aDadosGraf := {}
Private aParam150	:= {}
Private cMvProdDe := ""
Private cMvProdAte := ""
Private cMvZona := ""
Private cMvLocal := ""
Private cMvEndDe := ""
Private cMvEndAte := ""
Private oEstEnder := WMSDTCEstoqueEndereco():New()

	If !SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return WMSA430()
	EndIf

	lAtiva := ValDC5()

	If lAtiva .And. !Pergunte("WMSA430") // rever novo nome
		lAtiva := .F.
	EndIf

	If lAtiva
		cMvProdDe  := MV_PAR01
		cMvProdAte := MV_PAR02
		cMvZona    := MV_PAR03
		cMvLocal   := MV_PAR04
		cMvEndDe   := MV_PAR05
		cMvEndAte  := MV_PAR06

		// Cria tabela temporária
		CriaTemp()

		Processa( {|| ProcRegua(0), Processa( {|| WmsEndOcup("",.T.) } , '', '' + "...", .F. )  } , STR0002, STR0016 + "...", .F. ) // "Desfragmentador de Estoque" ## "Analisando Endereços"

		If Empty(aMainPar)
			WmsMessage(STR0001,WMSA43102,5/*MSG_HELP*/) // Não foram encontrados endereços passíveis de desfragmentação
			lAtiva := .F.
		EndIf

		If lAtiva
			DEFINE MsDialog oDlg TITLE STR0002 FROM aCoors[1],aCoors[2] TO aCoors[3],aCoors[4] PIXEL // Desfragmentador de Estoque
    		oLayer := FWLayer():New()
    		oLayer:Init(oDlg,.F.,.T.)
    		oLayer:AddLine("TOP",60,.T.)
    		oLayer:AddLine("BOTTOM",40,.T.)
    		oLayer:AddCollumn( "LEFT",50,.T.,"BOTTOM" )
    		oLayer:AddCollumn( "RIGHT",50,.T.,"BOTTOM" )

    		oLnTop := oLayer:GetLinePanel("TOP")
    		oLeft := oLayer:GetColPanel("LEFT","BOTTOM" )
    		oRight := oLayer:GetColPanel("RIGHT","BOTTOM" )

			aAdd(aCols,{buscarSX3("D14_PRODUT",,aColsSX3),"TMP_PRODUT","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
			aAdd(aCols,{buscarSX3("B1_DESC",,aColsSX3),"TMP_DESPRO","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
			aAdd(aCols,{buscarSX3("D14_LOCAL",,aColsSX3),"TMP_LOCAL","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
			aAdd(aCols,{buscarSX3("D14_QTDEST",,aColsSX3),"TMP_QTD","N",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
			aAdd(aCols,{buscarSX3("D14_LOTECT",,aColsSX3),"TMP_LOTE","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
			aAdd(aCols,{buscarSX3("D14_NUMLOT",,aColsSX3),"TMP_SULOTE","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
			aAdd(aCols,{buscarSX3("D14_ENDER",STR0003,aColsSX3),"TMP_ENDORI","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // End. Origem
			aAdd(aCols,{buscarSX3("D14_ENDER",STR0004,aColsSX3),"TMP_ENDDST","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // End. Destino

			buscarSX3("D14_PRODUT",,aProdSX3)
			buscarSX3("D14_ENDER",,aEndSX3)
			// Opção de índice da pesquisa
			aAdd( aSeek, { StrTran(aProdSX3[1]," ",""), { {"SB1","C",aProdSX3[3],aProdSX3[4],aProdSX3[1],aProdSX3[2]} },1 } )
			aAdd( aSeek, { STR0003+"+"+STR0004, { {"D14","C",aEndSX3[3],aEndSX3[4],STR0003,aEndSX3[2]}, {"D14","C",aEndSX3[3],aEndSX3[4],STR0004,aEndSX3[2]} },1 } ) // End. Origem // End. Destino
    		// Campos do índice
    		aAdd( aIndex, "TMP_PRODUT" )
    		aAdd( aIndex, "TMP_ENDORI+TMP_ENDDST" )

			oMrkBrw := FWMarkBrowse():New()
			oMrkBrw:SetOwner(oLnTop)
			oMrkBrw:SetAlias(cAliasTmp)
			oMrkBrw:oBrowse:SetQueryIndex(aIndex)
    		oMrkBrw:SetTemporary(.T.)
    		oMrkBrw:SetSeek(,aSeek)
			oMrkBrw:SetFields(aCols)
			oMrkBrw:SetFieldMark("TMP_OK")
			oMrkBrw:SetDescription(STR0002) // Desfragmentador de Estoque
			oMrkBrw:ForceQuitButton()
			oMrkBrw:oBrowse:SetFixedBrowse(.T.)
			oMrkBrw:AllMark()
			oMrkBrw:oBrowse:SetMenuDef('WMSA431')
			oMrkBrw:SetAfterMark( {|| AfterMark() } )
			oMrkBrw:SetAllMark( {|| AllMark() } )
			// Adiciona as colunas do gráfico esquerdo - Situação Atual
			oGrafLeft := FWChartFactory():New()
			oGrafLeft := oGrafLeft:GetInstance(BARCHART)
			oGrafLeft:Init(oLeft,.F.,.F.)
			oGrafLeft:SetMaxY(100)
			oGrafLeft:SetTitle(STR0005 , CONTROL_ALIGN_CENTER) // Situação Atual
			oGrafLeft:SetLegend(CONTROL_ALIGN_RIGHT)
			oGrafLeft:AddSerie( "% "+STR0006+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_ATUAL][QTD_END_OCUPADO],2)))+")", NoRound(aDadosGraf[GRAF_SIT_ATUAL][PERCENT_OCUPADO],2) ) // Endereços Ocupados
			oGrafLeft:AddSerie( "% "+STR0007+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_ATUAL][QTD_END_LIVRE],2)))+")", NoRound(aDadosGraf[GRAF_SIT_ATUAL][PERCENT_LIVRE],2) ) // Endereços Livres
			// Adiciona as colunas do gráfico direito - Situação Pós-Desfragmentação
			oGrafRight := FWChartFactory():New()
			oGrafRight := oGrafRight:GetInstance( BARCHART )
			oGrafRight:Init(oRight, .F., .F. )
			oGrafRight:SetMaxY(100)
			oGrafRight:SetTitle( STR0008, CONTROL_ALIGN_CENTER ) // Situação Pós-Desfragmentação
			oGrafRight:SetLegend( CONTROL_ALIGN_RIGHT )
			oGrafRight:AddSerie( "% "+STR0006+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO],2)))+")", NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_OCUPADO],2) ) // Endereços Ocupados
			oGrafRight:AddSerie( "% "+STR0007+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE],2)))+")", NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_LIVRE],2) ) // Endereços Livres

			oMrkBrw:Activate()
			oGrafLeft:Build()
			oGrafRight:Build()

			ACTIVATE MsDialog oDlg CENTER
		EndIf
		DelTabTmp( cAliasTmp )
	EndIf
Return Nil
//-----------------------------------
/*{Protheus.doc}
MenuDef

@author Felipe Machado de Oliveira
@version P12
@Since	26/07/13
@obs
*/
//-----------------------------------
Static Function MenuDef()
Local aRotina := {}
	ADD OPTION aRotina TITLE STR0009 ACTION "WMSA431EXC()" OPERATION 4 ACCESS 0 DISABLE MENU // Gerar Ordem de Serviço
	ADD OPTION aRotina TITLE STR0010 ACTION "WMSA431SLN()" OPERATION 3 ACCESS 0 DISABLE MENU // Marcar
Return aRotina
//-----------------------------------
/*{Protheus.doc}
Executar a Desfragmentação

@author Felipe Machado de Oliveira
@version P12
@Since	26/07/13
@obs Executar a Desfragmentação
*/
//-----------------------------------
Function WMSA431EXC()
	Processa( {|| ProcRegua(0), Processa( {|| WMSA431EXD() } , STR0009, STR0011 + "...", .F. )  } , STR0009, STR0011 + "...", .F. ) // Executar // Desfragmentando
Return .T.
//-----------------------------------
/*{Protheus.doc}
Executa a Desfragmentação

@author Felipe Machado de Oliveira
@version P12
@Since	26/07/13
@obs Executa a Desfragmentação
*/
//-----------------------------------
Function WMSA431EXD()
Local lRet := .T.
Local aPar150Aux := {}
Local lDiferente := .F.
Local lInvert := oMrkBrw:IsInvert()
Local cMarca := oMrkBrw:Mark()
	// Monta o array com os itens selecionados do MarkBrowse
	aPar150Aux := GetSlcted(cMarca,lInvert)
	If Empty(aPar150Aux)
		WmsMessage(STR0012,WMSA43103,5/*MSG_HELP*/) // Selecione um item da lista
		lRet := .F.
	EndIf
	If lRet
		// Avalia os endereços para validar se houve movimentação antes de executar
		If !CheckEnd(aPar150Aux)
			WmsMessage(STR0013,WMSA43104,5/*MSG_HELP*/) // Houve movimentação nos endereços. Rever análise.
			lDiferente := .T.
		EndIf
		// Se houve movimentação não executa
		If !lDiferente
			If Len(aPar150Aux) > 0
				WMSDesfrag(aPar150Aux)
			EndIf
		EndIf
		// Atualiza os itens do MarkBrowse
		WmsEndOcup(cMarca,lInvert)
		If Empty(aMainPar)
			oDlg:End()
		Else
			AtuGrafs()
			oMrkBrw:Refresh()
		EndIf
	EndIf
Return lRet
//-----------------------------------
/*{Protheus.doc}
Valida Serviço x Tarefa

@author Felipe Machado de Oliveira
@version P12
@Since	25/07/13
@obs Validação do Serviço x Tarefa
*/
//-----------------------------------
Static Function ValDC5()
Local lRet := .F.
Local cAliasDC5 := GetNextAlias()
Local oServTar := WMSDTCServicoTarefa():New()
	// Validação antes da abertura do programa
	cQuery := "SELECT DC5.DC5_SERVIC, DC5.DC5_ORDEM"
	cQuery +=  " FROM "+RetSqlName("DC5")+" DC5"
	cQuery += " WHERE DC5.D_E_L_E_T_ = ' '"
	cQuery += "   AND DC5.DC5_TIPO = '3'"
	cQuery += "   AND DC5.DC5_FILIAL = '"+xFilial("DC5")+"'"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDC5,.F.,.T.)
	Do While (cAliasDC5)->(!Eof())
		oServTar:SetServico((cAliasDC5)->DC5_SERVIC)
		oServTar:SetOrdem((cAliasDC5)->DC5_ORDEM)
		oServTar:LoadData()
		If oServTar:ChkTransf()
			lRet := .T.
			Exit
		EndIf

		(cAliasDC5)->(dbSkip())
	EndDo
	(cAliasDC5)->(dbCloseArea())

	If !lRet
		WmsMessage(STR0014,WMSA43101,5/*MSG_HELP*/) // Não existe Serviço x Tarefa de Desfragmentar Estoque que seja Movimentação Interna com Tarefa de Transferência.
	EndIf
Return lRet
//-----------------------------------
/*{Protheus.doc}
Cria a tabela temporária

@author Felipe Machado de Oliveira
@version P12
@Since	26/07/13
@obs Cria a tabela temporária
*/
//-----------------------------------
Static Function CriaTemp()
Local aColsSX3 := {}
	Aadd(aCamposTmp,{"TMP_OK","C",2,0}) // Marca

	buscarSX3("D14_PRODUT",,aColsSX3)
	Aadd(aCamposTmp,{"TMP_PRODUT","C",aColsSX3[3],aColsSX3[4]}) // Produto

	buscarSX3("B1_DESC",,aColsSX3)
	Aadd(aCamposTmp,{"TMP_DESPRO","C",aColsSX3[3],aColsSX3[4]}) // Descrição do Produto

	buscarSX3("D14_LOCAL",,aColsSX3)
	Aadd(aCamposTmp,{"TMP_LOCAL","C",aColsSX3[3],aColsSX3[4]}) // Armazem

	buscarSX3("D14_QTDEST",,aColsSX3)
	Aadd(aCamposTmp,{"TMP_QTD","N",aColsSX3[3],aColsSX3[4]}) // Quantidade a ser transferida

	buscarSX3("D14_LOTECT",,aColsSX3)
	Aadd(aCamposTmp,{"TMP_LOTE","C",aColsSX3[3],aColsSX3[4]}) // Lote

	buscarSX3("D14_NUMLOT",,aColsSX3)
	Aadd(aCamposTmp,{"TMP_SULOTE","C",aColsSX3[3],aColsSX3[4]}) // SubLote

	buscarSX3("D14_ENDER",,aColsSX3)
	Aadd(aCamposTmp,{"TMP_ENDORI","C",aColsSX3[3],aColsSX3[4]}) // Endereço de Origem
	Aadd(aCamposTmp,{"TMP_ENDDST","C",aColsSX3[3],aColsSX3[4]}) // Endereço de Destino

	cAliasTmp := CriaTabTmp(aCamposTmp,{"TMP_PRODUT","TMP_ENDORI+TMP_ENDDST"},cAliasTmp)
Return Nil
//-----------------------------------
/*{Protheus.doc}
Busca um endereço parcialmente ocupado por outro produto

@author Evaldo Cevinscki Jr.
@version P12
@Since	25/07/13
@obs Busca um endereço parcialmente ocupado por outro produto
*/
//-----------------------------------
Static Function WmsEndOcup(cMarca,lInvert)
Local cAliasQry  := Nil
Local aAreaSBE   := SBE->( GetArea() )
Local cProduto   := ""
Local cPrdOri    := ""
Local cEndsOcup  := ""
Local cLote      := ""
Local cNumLote   := ""
Local cEstFis    := ""
Local cEndereco  := ""
Local cPrdAux    := ""
Local cLocAux    := ""
Local cEndAux    := ""
Local nSldAux    := ""
Local cLotAux    := ""
Local cNumLAux   := ""
Local cEstFAux   := ""
Local cPrdOAux   := ""
Local cOrdem     := ""
Local cOrdAux    := ""
Local cTipoEnd   := "1"
Local nI         := 0
Local nJ         := 0
Local nTamSX3    := 0
Local nDecSX3    := 0
Local nPosAux    := 0
Local aEndComp   := {}
Local aAux       := {}
Local aArrayTmp  := {}
Local aGrafLeft  := {}
Local aGrafRight := {}
Local aSX3       := {}
Local nQtdEndere := 0
Local nSaldoD14  := 0
Local oSeqAbast  := WMSDTCSequenciaAbastecimento():New()

	aMainPar := {}
	aDadosGraf := {}
	aGrafLeft := Array(2)
	aGrafLeft[QTD_END_OCUPADO] := 0
	aGrafLeft[QTD_END_LIVRE]   := 0
	aGrafRight := Array(2)
	aGrafRight[QTD_END_OCUPADO] := 0
	aGrafRight[QTD_END_LIVRE]   := 0
	cMarca := Iif(lInvert,"  ",cMarca)

	BuscarSX3("D14_QTDEST",,aSX3)
	nTamSX3 := aSX3[3] // Tamanho
	nDecSX3 := aSX3[4] // Decimal

	// Query para busca enderecos livres
	cQuery := "SELECT COUNT(*) QTD_LIVRE"
	cQuery +=  " FROM "+RetSqlName('SBE')+" SBE"
	cQuery += " WHERE SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
	cQuery +=   " AND SBE.BE_LOCAL  = '"+cMvLocal+"'"
	cQuery +=   " AND SBE.BE_CODZON = '"+cMvZona+"'"
	cQuery +=   " AND SBE.BE_CODZON <> '"+Space(TamSx3("BE_CODZON")[1])+"'"
	cQuery +=   " AND SBE.BE_LOCALIZ BETWEEN '"+cMvEndDe+"' AND '"+cMvEndAte+"'"
	cQuery +=   " AND SBE.D_E_L_E_T_ =  ' '"
	cQuery +=   " AND NOT EXISTS (SELECT 1"
	cQuery +=                     " FROM "+RetSqlName('D14')+" D14"
	cQuery +=                    " WHERE D14.D14_FILIAL = '"+xFilial('D14')+"' "
	cQuery +=                      " AND D14.D14_LOCAL  = SBE.BE_LOCAL"
	cQuery +=                      " AND D14.D14_ENDER  = SBE.BE_LOCALIZ"
	cQuery +=                      " AND D14.D14_ESTFIS = SBE.BE_ESTFIS"
	cQuery +=                      " AND D14.D14_PRODUT BETWEEN '"+cMvProdDe+"' AND '"+cMvProdAte+"'"
	cQuery +=                      " AND (D14.D14_QTDEST + D14.D14_QTDEPR - (D14.D14_QTDEMP+D14.D14_QTDBLQ+D14.D14_QTDSPR)) > 0"
	cQuery +=                      " AND D14.D_E_L_E_T_ = ' ')"
	cQuery +=   " AND EXISTS (SELECT 1"
	cQuery +=                 " FROM "+RetSqlName('DC8')+" DC8"
	cQuery +=                " WHERE DC8.DC8_FILIAL = '"+xFilial('DC8')+"' "
	cQuery +=                  " AND DC8.DC8_CODEST = SBE.BE_ESTFIS"
	cQuery +=                  " AND DC8.DC8_TPESTR = '1'"
	cQuery +=                  " AND DC8.D_E_L_E_T_ = ' ')"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	aGrafLeft[QTD_END_LIVRE] := 0
	If (cAliasQry)->(!Eof())
		aGrafLeft[QTD_END_LIVRE] := (cAliasQry)->QTD_LIVRE
	EndIf
	(cAliasQry)->( dbCloseArea() )
	// Query para busca enderecos ocupados
	cQuery := "SELECT SBE.BE_LOCAL,"
	cQuery +=       " SBE.BE_LOCALIZ,"
	cQuery +=       " SBE.BE_ESTFIS,"
	cQuery +=       " D14.D14_PRODUT,"
	cQuery +=       " D14.D14_PRDORI,"
	cQuery +=       " D14.D14_LOTECT,"
	cQuery +=       " D14.D14_NUMLOT"
	cQuery +=  " FROM "+RetSqlName('SBE')+" SBE"
	cQuery += " INNER JOIN "+RetSqlName('D14')+" D14"
	cQuery +=    " ON D14.D14_FILIAL = '"+xFilial('D14')+"' "
	cQuery +=   " AND D14.D14_LOCAL = SBE.BE_LOCAL"
	cQuery +=   " AND D14.D14_ENDER = SBE.BE_LOCALIZ"
	cQuery +=   " AND D14.D14_ESTFIS = SBE.BE_ESTFIS"
	cQuery +=   " AND D14.D14_PRODUT BETWEEN '"+cMvProdDe+"' AND '"+cMvProdAte+"'"
	cQuery +=   " AND (D14.D14_QTDEST + D14.D14_QTDEPR - (D14.D14_QTDEMP+D14.D14_QTDBLQ+D14.D14_QTDSPR)) > 0"
	cQuery +=   " AND D14.D_E_L_E_T_ = ' '"
	cQuery += " WHERE SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
	cQuery +=   " AND SBE.BE_LOCAL  = '"+cMvLocal+"'"
	cQuery +=   " AND SBE.BE_CODZON = '"+cMvZona+"'"
	cQuery +=   " AND SBE.BE_CODZON <> '"+Space(TamSx3("BE_CODZON")[1])+"'"
	cQuery +=   " AND SBE.BE_LOCALIZ BETWEEN '"+cMvEndDe+"' AND '"+cMvEndAte+"'"
	cQuery +=   " AND SBE.D_E_L_E_T_ =  ' '"
	cQuery +=   " AND EXISTS (SELECT 1"
	cQuery +=                 " FROM "+RetSqlName('DC8')+" DC8"
	cQuery +=                " WHERE DC8.DC8_FILIAL = '"+xFilial('DC8')+"' "
	cQuery +=                  " AND DC8.DC8_CODEST = SBE.BE_ESTFIS"
	cQuery +=                  " AND DC8.DC8_TPESTR = '1'"
	cQuery +=                  " AND DC8.D_E_L_E_T_ = ' ')"
	cQuery += " ORDER BY SBE.BE_LOCALIZ"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	While (cAliasQry)->( !EOF() )
		cLocal    := (cAliasQry)->BE_LOCAL
		cEndereco := (cAliasQry)->BE_LOCALIZ
		cProduto  := (cAliasQry)->D14_PRODUT
		cPrdOri   := (cAliasQry)->D14_PRDORI
		cLote     := (cAliasQry)->D14_LOTECT
		cNumLote  := (cAliasQry)->D14_NUMLOT
		cEstFis   := (cAliasQry)->BE_ESTFIS

		oEstEnder:ClearData()
		oEstEnder:oEndereco:SetArmazem(cLocal)
		oEstEnder:oEndereco:SetEnder(cEndereco)
		oEstEnder:oProdLote:SetArmazem(cLocal)
		oEstEnder:oProdLote:SetProduto("")
		// Retorna o saldo no endereço
		nSaldoD14 := oEstEnder:ConsultSld(.T./*lEntrPrev*/,.F./*lSaidaPrev*/,.F./*lEmpenho*/,.F./*lBloqueio*/)
		// Retorna a Norma do endereço
		nQtdNorma := DLQtdNorma(cProduto,cLocal,cEstFis)
		// Qtd endereços Ocupados - Sit. Atual
		aGrafLeft[QTD_END_OCUPADO] += 1

		// Descarta endereços com norma completa
		If nSaldoD14 > 0 .And. nSaldoD14 >= nQtdNorma
			(cAliasQry)->(dbSkip())
			Loop
		EndIf

		// Sequencia Abastecimento
		oSeqAbast:SetArmazem(cLocal)
		oSeqAbast:SetProduto(cProduto)
		oSeqAbast:SetEstFis(cEstFis)
		oSeqAbast:LoadData(2)
		// Compartilha endereço
		cTipoEnd := oSeqAbast:GetTipoEnd()

		If aScan(aEndComp,{|x| x[ARMAZEM]+x[ENDERECO] == cLocal+cEndereco}) == 0
			aAdd(aEndComp,{cProduto,cLocal,cEndereco,nSaldoD14,(nQtdNorma-nSaldoD14),cTipoEnd,cLote,cNumLote,cEstFis,cPrdOri,.F.})
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->( dbCloseArea() )
	oSeqAbast:Destroy()

	// Atualização informações dos gráficos
	nQtdEndere := aGrafLeft[QTD_END_OCUPADO] + aGrafLeft[QTD_END_LIVRE] // Qtd endereços estrutura pulmão selecionados
	aAdd(aDadosGraf, {aGrafLeft[QTD_END_OCUPADO],aGrafLeft[QTD_END_LIVRE],0,0,nQtdEndere} )
	aGrafLeft[QTD_END_OCUPADO] := ( aGrafLeft[QTD_END_OCUPADO] / nQtdEndere ) * 100 // % endereços livres Situação Atual
	aGrafLeft[QTD_END_LIVRE]   := ( aGrafLeft[QTD_END_LIVRE]   / nQtdEndere ) * 100 // % endereços ocupados Situação Atual
	aDadosGraf[GRAF_SIT_ATUAL][PERCENT_OCUPADO] := aGrafLeft[QTD_END_OCUPADO]
	aDadosGraf[GRAF_SIT_ATUAL][PERCENT_LIVRE]   := aGrafLeft[QTD_END_LIVRE]

	If Len(aEndComp) > 0
		// Ordena o array endereços por produto e pelo menor saldo D14
		aSort(aEndComp,,,{|x,y| x[PRODUTO]+x[ARMAZEM]+x[ENDERECO]+StrZero(x[SALDOD14],6)+x[LOTECTL] < y[PRODUTO]+y[ARMAZEM]+y[ENDERECO]+StrZero(y[SALDOD14],6)+y[LOTECTL]})
		// A análise procura sempre zerar o endereço origem
		For nI := 1 to Len(aEndComp)
			// Desconsidera o endereço já usado
			If aEndComp[nI][USADO]
				Loop
			EndIf

			cProduto := aEndComp[nI][1]
			cEndereco:= aEndComp[nI][3]
			nEspaco  := aEndComp[nI][5]
			cTipoEnd := aEndComp[nI][6]
			cLote    := aEndComp[nI][7]
			cNumLote := aEndComp[nI][8]
			cPrdOri  := aEndComp[nI][10]
			cOrdem   := "0"
			nJ       := 0

			// Monta o array auxiliar para comparação
			aAux := {}
			For nJ := 1 To Len(aEndComp)
				// Desconsidera o endereço atual
				If nJ == nI
					Loop
				EndIf
				// Desconsidera o endereço já usado
				If aEndComp[nJ][USADO]
					Loop
				EndIf

				cPrdAux  := aEndComp[nJ][1]
				cLocAux  := aEndComp[nJ][2]
				cEndAux  := aEndComp[nJ][3]
				nSldAux  := aEndComp[nJ][4]
				cTipEAux := aEndComp[nJ][6]
				cLotAux  := aEndComp[nJ][7]
				cNumLAux := aEndComp[nJ][8]
				cEstFAux := aEndComp[nJ][9]
				cPrdOAux := aEndComp[nJ][10]
				nPosEnd  := nJ

				If cTipoEnd $ '1|3' .Or. Empty(cTipoEnd)
					// Realiza a cópia apenas do mesmo produto + lote + sub-lote
					If cPrdAux+cLotAux+cNumLAux == cProduto+cLote+cNumLote
						aAdd(aAux,{cPrdAux,cLocAux,cEndAux,nSldAux,aEndComp[nJ][ESPACO],cTipEAux,cLotAux,cNumLAux,cEstFAux,cPrdOAux,.F./*lUsado*/,nPosEnd,"0"})
					EndIf
				ElseIf cTipoEnd $ '2'
					// Realiza a cópia apenas do mesmo produto
					If cPrdAux == cProduto
						If (nPosAux := aScan(aAux,{|x| x[PRODUTO]+x[LOTECTL]+x[NUMLOTE] == cPrdAux+cLotAux+cNumLAux})) == 0
							If !(cProduto+cLote+cNumLote == cPrdAux+cLotAux+cNumLAux)
								cOrdAux := "1"
							Else
								cOrdAux := "0"
							EndIf
						Else
							cOrdAux := aAux[nPosAux][ORDEM]
						EndIf

						aAdd(aAux,{cPrdAux,cLocAux,cEndAux,nSldAux,aEndComp[nJ][ESPACO],cTipEAux,cLotAux,cNumLAux,cEstFAux,cPrdOAux,.F./*lUsado*/,nPosEnd,cOrdAux})
					EndIf
				ElseIf cTipoEnd == '4'
					// Realiza a cópia de todos os produtos
					If (nPosAux := aScan(aAux,{|x| x[PRODUTO]+x[LOTECTL]+x[NUMLOTE] == cPrdAux+cLotAux+cNumLAux})) == 0
						If !(cProduto+cLote+cNumLote == cPrdAux+cLotAux+cNumLAux)
							If !(cProduto+cLote == cPrdAux+cLotAux)
								If !(cProduto == cPrdAux)
									If cOrdem < "2"
										cOrdem := "2"
									EndIf
									cOrdem := Soma1(cOrdem)
									cOrdAux := cOrdem
								Else
									cOrdAux := "2"
								EndIf
							Else
								cOrdAux := "1"
							EndIf
						Else
							cOrdAux := "0"
						EndIf
					Else
						cOrdAux := aAux[nPosAux][ORDEM]
					EndIf

					aAdd(aAux,{cPrdAux,cLocAux,cEndAux,nSldAux,aEndComp[nJ][ESPACO],cTipEAux,cLotAux,cNumLAux,cEstFAux,cPrdOAux,.F./*lUsado*/,nPosEnd,cOrdAux})
				EndIf
			Next nJ

			// Ordena pelo endereço que possui menor espaço priorizando o mesmo produto+lote+sub-lote, para que a menor quantidade
			// sempre vá para o endereço com menor espaço e não o contrário
			aSort(aAux,,,{|x,y| x[ORDEM]+Str(x[ESPACO],nTamSX3,nDecSX3) < y[ORDEM]+Str(y[ESPACO],nTamSX3,nDecSX3)})

			For nJ := 1 to Len(aAux)
				// Quando zerar o espaço, sai do loop
				If nEspaco == 0
					Exit
				EndIf
				cPrdAux  := aAux[nJ][1]
				cLocAux  := aAux[nJ][2]
				cEndAux  := aAux[nJ][3]
				nSldAux  := aAux[nJ][4]
				cTipEAux := aAux[nJ][6]
				cLotAux  := aAux[nJ][7]
				cNumLAux := aAux[nJ][8]
				cEstFAux := aAux[nJ][9]
				cPrdOAux := aAux[nJ][10]
				nPosEnd  := aAux[nJ][12] // Posição correspondente ao array principal

				// Verifica se o endereço origem já não está na lista(aMainPar) a ser realocado, para manter o endereço origem zerado
				If aScan(aMainPar,{|x| (x[MAIN_ENDORI] == cEndAux) .Or. (x[MAIN_ENDDES] == cEndAux) }) == 0
					// Verifica 1o se o produto é igual (quando produto origem e destino com Tipo Endereçamento "1|2|3")
					// ou se permite compartilhamento (quando produto origem e destino com Tipo Endereçamento "4")
					If ((cTipEAux $ "1|3" .And. cTipoEnd $ "1|3") .And. cProduto+cLote+cNumLote == cPrdAux+cLotAux+cNumLAux) .Or.;
					   ((cTipEAux == "2"  .And. cTipoEnd == "2")  .And. cProduto == cPrdAux) .Or.;
					   (cTipEAux == "4"   .And. cTipoEnd == "4")

						// Verifica se a quantidade desse 2o endereço é comportada pelo 1o endereço
						If nSldAux <= nEspaco
							aGrafRight[QTD_END_OCUPADO] += 1 // Qtd endereços que serão desocupados - Pós-Desfragmentação
							cDescPrd      := Posicione("SB1",1,xFilial("SB1")+cPrdAux,"B1_DESC")

							oEstEnder:ClearData()
							oEstEnder:oEndereco:SetArmazem(cLocAux)
							oEstEnder:oEndereco:SetEnder(cEndAux)
							oEstEnder:oProdLote:SetArmazem(cLocAux)
							oEstEnder:oProdLote:SetPrdOri(cPrdOAux)
							oEstEnder:oProdLote:SetProduto(cPrdAux)
							// Busca o saldo que pode ser movimentado do produto, neste ponto o endereço não deve possuir saída prevista
							nSaldoProd := oEstEnder:ConsultSld()
							// Subtrai o espaço utilizado
							nEspaco -= nSaldoProd
							If nEspaco == 0
								// Marca como usado o endereço destino sem espaço
								aEndComp[nI][USADO] := .T.
							Else
								// Desconta o espaço utilizado, sem marcar como usado
								aEndComp[nI][ESPACO] -= nSaldoProd
							EndIf
							// Marca como usado o endereço origem que acabou de zerar
							aEndComp[nPosEnd][USADO] := .T.

							// Grava array com informacoes do que sera movimentado para desfragmentar o estoque
							aAdd(aMainPar,{cPrdAux,cLocAux,nSaldoProd,cLotAux,cNumLAux,cEndAux,cEstFAux,cEndereco,cPrdOAux})
							// Dados para tabela temporária
							aAdd(aArrayTmp,{cMarca,cPrdAux,cDescPrd,cLocAux,nSaldoProd,cLotAux,cNumLAux,cEndAux,cEndereco,cPrdOAux})
						EndIf
					EndIf
				EndIf
			Next nJ
		Next nI
		// Atualização tabela temporária do browse
		cAliasTmp := MntCargDad(cAliasTmp,aArrayTmp,aCamposTmp)
		// Atualização informações dos gráficos
		aAdd(aDadosGraf, {aDadosGraf[GRAF_SIT_ATUAL][QTD_END_OCUPADO] - aGrafRight[QTD_END_OCUPADO],aDadosGraf[GRAF_SIT_ATUAL][QTD_END_LIVRE] + aGrafRight[QTD_END_OCUPADO],0,0,0} )
		aGrafRight[QTD_END_OCUPADO] := (( aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO] ) / nQtdEndere ) * 100 // % endereços livres Pós-desfragmentação
		aGrafRight[QTD_END_LIVRE]   := (( aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE] )   / nQtdEndere ) * 100 // % endereços ocupados Pós-desfragmentação
		aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_OCUPADO] := aGrafRight[QTD_END_OCUPADO]
		aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_LIVRE]   := aGrafRight[QTD_END_LIVRE]
	EndIf
	RestArea(aAreaSBE)
Return Nil
//-----------------------------------
/*{Protheus.doc}
Itens selecionados do MarkBrowse

@author Felipe Machado de Oliveira
@version P12
@Since	26/07/13
@obs Itens selecionados do MarkBrowse
*/
//-----------------------------------
Static Function GetSlcted(cMarca,lInvert)
Local aPar150Aux := {}
Local nPosi := 1
	(cAliasTmp)->( dbGoTop() )
	While (cAliasTmp)->(!Eof())
		If Iif( lInvert, (cAliasTmp)->TMP_OK == "  " , (cAliasTmp)->TMP_OK == cMarca )
			nPosi := aScan(aMainPar,{|x| x[MAIN_PRODUT]+x[MAIN_LOCAL]+NToC(x[MAIN_QTDE],10)+x[MAIN_LOTECT]+x[MAIN_NUMLOT]+x[MAIN_ENDORI] == (cAliasTmp)->TMP_PRODUT+(cAliasTmp)->TMP_LOCAL+NToC((cAliasTmp)->TMP_QTD,10)+(cAliasTmp)->TMP_LOTE+(cAliasTmp)->TMP_SULOTE+(cAliasTmp)->TMP_ENDORI })

			If nPosi != 0
				aAdd(aPar150Aux, {aMainPar[nPosi][MAIN_PRODUT],;
				                  aMainPar[nPosi][MAIN_LOCAL],;
				                  aMainPar[nPosi][MAIN_QTDE],;
				                  aMainPar[nPosi][MAIN_LOTECT],;
				                  aMainPar[nPosi][MAIN_NUMLOT],;
				                  aMainPar[nPosi][MAIN_ENDORI],;
				                  aMainPar[nPosi][MAIN_ESTFIS],;
				                  aMainPar[nPosi][MAIN_ENDDES],;
				                  aMainPar[nPosi][MAIN_PRDORI]})
			EndIf
		EndIf
		(cAliasTmp)->(dbSkip())
	EndDo
	(cAliasTmp)->(dbGoTop())
Return aPar150Aux
//-----------------------------------
/*{Protheus.doc}
Avalia os endereços se houve movimentação

@author Felipe Machado de Oliveira
@version P12
@Since	05/08/13
@obs Avalia os endereços se houve movimentação
*/
//-----------------------------------
Static Function CheckEnd(aPar150Aux)
Local lRet := .T.
Local nI := 1
Local nSaldoD14 := 1
Local nQtdNorma := 1
Local nQtdDefrag := 1
	For nI := 1 To Len(aPar150Aux)
		nQtdDefrag := aPar150Aux[nI][MAIN_QTDE]

		// Retorna o saldo no endereço destino
		oEstEnder:oEndereco:SetArmazem(aPar150Aux[nI][MAIN_LOCAL])
		oEstEnder:oEndereco:SetEnder(aPar150Aux[nI][MAIN_ENDDES])
		oEstEnder:oProdLote:SetArmazem(aPar150Aux[nI][MAIN_LOCAL])
		oEstEnder:oProdLote:SetProduto("")
		nSaldoD14 := oEstEnder:ConsultSld()

		// Retorna a Norma do endereço destino
		nQtdNorma := DLQtdNorma(aPar150Aux[nI][MAIN_PRODUT], aPar150Aux[nI][MAIN_LOCAL], aPar150Aux[nI][MAIN_ESTFIS])

		// Se a quantidade a ser transferida for maior que o espaço livre do endereço destino
		// foi por que houve movimentação no endereço destino de tal forma a impedir a transferência
		If  nQtdDefrag > ( nQtdNorma - nSaldoD14 )
			lRet := .F.
		EndIf

		If lRet
			// Retorna o saldo no endereço origem
			oEstEnder:oEndereco:SetArmazem(aPar150Aux[nI][MAIN_LOCAL])
			oEstEnder:oEndereco:SetEnder(aPar150Aux[nI][MAIN_ENDORI])
			oEstEnder:oProdLote:SetArmazem(aPar150Aux[nI][MAIN_LOCAL])
			oEstEnder:oProdLote:SetPrdOri(aPar150Aux[nI][MAIN_PRDORI])
			oEstEnder:oProdLote:SetProduto(aPar150Aux[nI][MAIN_PRODUT])
			nSaldoD14 := oEstEnder:ConsultSld()
			// Se a quantidade no endereço origem alterar for por que houve movimentação
			If nQtdDefrag != nSaldoD14
				lRet := .F.
			EndIf
		EndIf

		If !lRet
			Exit
		EndIf
	Next nI
Return lRet
//-----------------------------------
/*{Protheus.doc}
Processa a Desfragmentação dos Endereços

@author Evaldo Cevinscki Jr.
@version P12
@Since	26/07/13
@obs Processa a Desfragmentação dos Endereços selecionados
*/
//-----------------------------------
Static Function WMSDesfrag(aPar150Aux)
Local nI         := 1
Local cDocIni    := ""
Local cDocFim    := ""
Local lRadioF    := SuperGetMV("MV_RADIOF",.F.,"N") == "S"
Local oRegraConv := WMSBCCRegraConvocacao():New()
Local oOrdServ   := WMSDTCOrdemServicoCreate():New()
Local oOrdSerExe := WMSDTCOrdemServicoExecute():New()
Local oServico   := WMSDTCServicoTarefa():New()
Local cServico   := ""
Local nX         := 0
	// busca servico e tarefa para o relatorio
	cServico := oServico:FindTransf()
	oServico:SetServico(cServico)
	oServico:LoadData()
	cTarefa := oServico:GetTarefa()

	Begin Transaction
		For nI := 1 to Len(aPar150Aux)
			// DCF - ORDEM DE SERVICO
			// Atribui servico
			oOrdServ:oServico:SetServico(cServico)
			// Atribui produto/Lote/Sublote
			oOrdServ:oProdLote:SetPrdOri(aPar150Aux[nI][MAIN_PRDORI])
			oOrdServ:oProdLote:SetArmazem(aPar150Aux[nI][MAIN_LOCAL])
			oOrdServ:oProdLote:SetProduto(aPar150Aux[nI][MAIN_PRODUT])
			oOrdServ:oProdLote:SetLoteCtl(aPar150Aux[nI][MAIN_LOTECT])
			oOrdServ:oProdLote:SetNumLote(aPar150Aux[nI][MAIN_NUMLOT])
			// Atribui endereco origem
			oOrdServ:oOrdEndOri:SetArmazem(aPar150Aux[nI][MAIN_LOCAL])
			oOrdServ:oOrdEndOri:SetEnder(aPar150Aux[nI][MAIN_ENDORI])
			// Atribui endereco destino
			oOrdServ:oOrdEndDes:SetArmazem(aPar150Aux[nI][MAIN_LOCAL])
			oOrdServ:oOrdEndDes:SetEnder(aPar150Aux[nI][MAIN_ENDDES])
			// Atribui quantidade
			oOrdServ:SetQuant(aPar150Aux[nI][MAIN_QTDE])
			oOrdServ:SetOrigem('DCF')
			If oOrdServ:CreateDCF()
				If Empty(cDocIni)
					cDocIni := oOrdServ:GetDocto()
				EndIf
				cDocFim := oOrdServ:GetDocto()
			EndIf
		Next nI
	End Transaction
	// Verifica as Ordens de servico geradas para execução automatica
	If Len(oOrdServ:aLibDCF) > 0
	For nX := 1 To Len(oOrdServ:aLibDCF)
		oOrdSerExe:SetIdDCF(oOrdServ:aLibDCF[nX])
		If oOrdSerExe:LoadData()
			oOrdSerExe:SetArrLib(oRegraConv:GetArrLib())
			oOrdSerExe:ExecuteDCF()
		EndIf
		Next nX
	EndIf
	// Integrado ao wms devera avaliar as regras para convocacao do servico e disponibilizar os
	// registros do D12 para convocacao, ou exibir as mensagens de erro WMS caso necessário
	If !Empty(oRegraConv:GetArrLib())
		oRegraConv:LawExecute()
	EndIf
	// Aviso
	oOrdServ:ShowWarnig()
	// chama relatorio das movimentacoes quando nao utiliza RF MV_RADIOF = 'N'
	If !lRadioF .And. !Empty(oRegraConv:GetArrLib())
		If WmsQuestion(STR0015,WMSA431) // Deseja imprimir o relatório de movimentações? // Atenção"
			WmsR310(.F.,{cServico,cServico,cTarefa,cTarefa,cDocIni,cDocFim,' ','ZZZZZZ',5,1})
		EndIf
	EndIf

Return Nil
//-----------------------------------
/*{Protheus.doc}
Seleciona a linha da grid

@author Felipe Machado de Oliveira
@version P12
@Since	30/07/13
@obs Seleciona a linha da grid
*/
//-----------------------------------
Function WMSA431SLN()
	oMrkBrw:MarkRec()
Return .T.
//-----------------------------------
/*{Protheus.doc}
AfterMark

@author Felipe Machado de Oliveira
@version P12
@Since	29/07/13
@obs AfterMark
*/
//-----------------------------------
Static Function AfterMark()
Local IsMark := oMrkBrw:IsMark(oMrkBrw:Mark())
	// Adiciona ou diminui 1 ao gráfico da direita quando marcado o item do MarkBrowse
	If !IsMark
		aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO] += 1
		aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE]   -= 1
	Else
		aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO] -= 1
		aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE]   += 1
	EndIf

	aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_OCUPADO] := ( aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO] / aDadosGraf[GRAF_SIT_ATUAL][5] ) * 100
	aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_LIVRE]   := ( aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE]   / aDadosGraf[GRAF_SIT_ATUAL][5] ) * 100

	// Adiciona as colunas do gráfico direito - Situação Pós-Desfragmentação
	FreeObj(oGrafRight)
	oGrafRight := FWChartFactory():New()
	oGrafRight := oGrafRight:GetInstance( BARCHART )
	oGrafRight:Init( oRight, .T., .F. )
	oGrafRight:SetMaxY(90)
	oGrafRight:SetTitle( STR0008, CONTROL_ALIGN_CENTER ) // Situação Pós-Desfragmentação
	oGrafRight:SetLegend( CONTROL_ALIGN_RIGHT )
	oGrafRight:AddSerie( "% "+STR0006+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO],2)))+")", NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_OCUPADO],2) ) // Endereços Ocupados
	oGrafRight:AddSerie( "% "+STR0007+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE],2)))+")", NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_LIVRE],2) ) // Endereços Livres
	oGrafRight:Build()
Return .T.
//-----------------------------------
/*{Protheus.doc}
AllMark

@author Felipe Machado de Oliveira
@version P12
@Since	29/07/13
@obs AllMark
*/
//-----------------------------------
Static Function AllMark()
Local cMarca := oMrkBrw:Mark()
Local lInvert
Local aEndSelec := {}
Local nQtdSel := 1
	oMrkBrw:AllMark()
	lInvert := oMrkBrw:IsInvert()

	aEndSelec := GetSlcted(cMarca,lInvert)
	nQtdSel := Len(aEndSelec)

	// Atualiza as quantidades das colunas do gráfico da direita
	aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO] := aDadosGraf[GRAF_SIT_ATUAL][QTD_END_OCUPADO]
	aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE]   := aDadosGraf[GRAF_SIT_ATUAL][QTD_END_LIVRE]
	aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO] -= nQtdSel
	aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE]   += nQtdSel

	aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_OCUPADO] := ( aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO] / aDadosGraf[GRAF_SIT_ATUAL][5] ) * 100
	aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_LIVRE]   := ( aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE]   / aDadosGraf[GRAF_SIT_ATUAL][5] ) * 100
	// Adiciona as colunas do gráfico direito - Situação Pós-Desfragmentação
	FreeObj(oGrafRight)
	oGrafRight := FWChartFactory():New()
	oGrafRight := oGrafRight:GetInstance( BARCHART )
	oGrafRight:Init( oRight, .T., .F. )
	oGrafRight:SetMaxY(90)
	oGrafRight:SetTitle( STR0008, CONTROL_ALIGN_CENTER ) // Situação Pós-Desfragmentação
	oGrafRight:SetLegend( CONTROL_ALIGN_RIGHT )
	oGrafRight:AddSerie( "% "+STR0006+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO],2)))+")", NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_OCUPADO],2) ) // Endereços Ocupados
	oGrafRight:AddSerie( "% "+STR0007+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE],2)))+")", NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_LIVRE],2) ) // Endereços Livres
	oGrafRight:Build()
Return .T.
//-----------------------------------
/*{Protheus.doc}
Atualização dos graficos

@author Felipe Machado de Oliveira
@version P12
@Since	29/07/13
@obs Atualização dos graficos
*/
//-----------------------------------
Static Function AtuGrafs()
	// Adiciona as colunas do gráfico esquerdo - Situação Atual
	oGrafLeft := FWChartFactory():New()
	oGrafLeft := oGrafLeft:GetInstance(BARCHART)
	oGrafLeft:Init(oLeft,.F.,.F.)
	oGrafLeft:SetMaxY(90)
	oGrafLeft:SetTitle(STR0005 , CONTROL_ALIGN_CENTER) // Situação Atual
	oGrafLeft:SetLegend(CONTROL_ALIGN_RIGHT)
	oGrafLeft:AddSerie( "% "+STR0006+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_ATUAL][QTD_END_OCUPADO],2)))+")", NoRound(aDadosGraf[GRAF_SIT_ATUAL][PERCENT_OCUPADO],2) ) // Endereços Ocupados
	oGrafLeft:AddSerie( "% "+STR0007+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_ATUAL][QTD_END_LIVRE],2)))+")", NoRound(aDadosGraf[GRAF_SIT_ATUAL][PERCENT_LIVRE],2) ) // Endereços Livres
	oGrafLeft:Build()
	// Adiciona as colunas do gráfico direito - Situação Pós-Desfragmentação
	FreeObj(oGrafRight)
	oGrafRight := FWChartFactory():New()
	oGrafRight := oGrafRight:GetInstance( BARCHART )
	oGrafRight:Init( oRight, .T., .F. )
	oGrafRight:SetMaxY(90)
	oGrafRight:SetTitle( STR0008, CONTROL_ALIGN_CENTER ) // Situação Pós-Desfragmentação
	oGrafRight:SetLegend( CONTROL_ALIGN_RIGHT )
	oGrafRight:AddSerie( "% "+STR0006+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_OCUPADO],2)))+")", NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_OCUPADO],2) ) // Endereços Ocupados
	oGrafRight:AddSerie( "% "+STR0007+" ("+AllTrim(Str(NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][QTD_END_LIVRE],2)))+")", NoRound(aDadosGraf[GRAF_SIT_POS_DESFRAG][PERCENT_LIVRE],2) ) // Endereços Livres
	oGrafRight:Build()
Return Nil
