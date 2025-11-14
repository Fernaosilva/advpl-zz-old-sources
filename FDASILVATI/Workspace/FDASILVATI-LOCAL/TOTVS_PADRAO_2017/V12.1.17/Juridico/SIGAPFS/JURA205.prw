#INCLUDE 'JURA205.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA205
Associacao de Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA205()
Local   lMark   := .T.
Private oBrw205 := Nil

oBrw205 := FWMarkBrowse():New()
oBrw205:SetDescription( STR0001 ) //"Geração de Documento Fiscal"
oBrw205:SetAlias( 'NXA' )
oBrw205:SetMenuDef( 'JURA205' )
oBrw205:SetFilterDefault("NXA_NFGER == '2' .AND. NXA_TITGER == '1' .AND. NXA_TIPO == 'FT' .AND. NXA_SITUAC == '1'")
oBrw205:SetFieldMark( 'NXA_OK' )
oBrw205:SetAllMark( {|| JA205All(oBrw205 , @lMark)} )
JurSetLeg( oBrw205, 'NXA' )
JurSetBSize( oBrw205 )
oBrw205:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, 'VIEWDEF.JURA204'     , 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0003, 'JA205PROC( oBrw205 )', 0, 6, 0, NIL } ) //"Gerar"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} JA205PROC
Geracao das faturas

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA205PROC( oBrw205 )

If ApMsgYesNo( STR0004 ) //"Confirma a geração dos documentos fiscais ?"
	Processa( { |lEnd| JA205GERA( oBrw205, @lEnd ) } , STR0010, STR0005, .T. ) //"Aguarde"###"Gerando Doc. Fiscal..."
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA205GERA(oBrw205)
Rotina para gerar as notas fiscais da fatura

@Param oBrw205 Browser de Faturas (NXA)

@author Luciano Pereira dos Santos
@since 27/11/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA205GERA( oBrw205, lEnd )
Local lInvert    := oBrw205:IsInvert()
Local cMarca     := oBrw205:Mark()
Local cDesMark   := Iif(lInvert, cMarca, Space(TamSX3("NXA_OK")[1]))
Local aArea      := GetArea()
Local aAreaNS7   := NS7->( GetArea() )
Local cQuery     := ""
Local cQryRes    := GetNextAlias()
Local cFilAtu    := cFilAnt
Local dDataAnt   := dDataBase
Local lOk        := .T.
Local cEscr      := ""
Local lFirst     := .T. //Controle de numeração por filial
Local lExit      := .F.
Local cMsgLog    := ""
Local cSerieNF   := ""

Default lEnd     := .F.

cQuery := "SELECT NXA.R_E_C_N_O_ NXARECNO, NXA.NXA_CESCR, NXA.NXA_COD "
cQuery +=  " FROM " + RetSqlName("NXA") + " NXA "
cQuery += " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") + "' "
cQuery +=   " AND NXA.NXA_NFGER = '2' "
cQuery +=   " AND NXA.NXA_TITGER = '1' "
cQuery +=   " AND NXA.NXA_TIPO = 'FT' "
cQuery +=   " AND NXA.NXA_OK = '" + cMarca + "' "
cQuery +=   " AND NXA.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY NXA.NXA_CESCR, NXA.NXA_COD "

DbUseArea(.T., 'TOPCONN', TcGenQry( ,, cQuery ) , cQryRes, .T., .F. )

ProcRegua((cQryRes)->(LastRec()))

NS7->(DbSetOrder(1))

While !(cQryRes)->( EOF() )
	IncProc(STR0005 + " ("+(cQryRes)->NXA_CESCR +"|"+(cQryRes)->NXA_COD+")")

	If cEscr != (cQryRes)->NXA_CESCR
		cEscr  := (cQryRes)->NXA_CESCR
		lFirst := .T.
		lExit  := .F.
		cSerieNF := ""
	Else
		lFirst := .F.
	EndIf

	If !lEnd
		If !lExit .And. NS7->( DbSeek(xFilial('NS7') + (cQryRes)->NXA_CESCR ) )
			cFilAnt  := NS7->NS7_CFILIA
			If !J205GERANF((cQryRes)->NXARECNO, lFirst, cDesMark, @lExit, @cSerieNF)
				lOk := .F.
			EndIf
		EndIf
	Else
		cMsgLog := STR0009 + CRLF //"Não foi possivel gerar doc. fiscal para fatura "
		cMsgLog += STR0023 + (cQryRes)->NXA_CESCR + CRLF //"Escritório: "
		cMsgLog += STR0024 + (cQryRes)->NXA_COD + CRLF //"Fatura: "
		cMsgLog += STR0027 + CRLF // "A operação foi cancela."
		cMsgLog += (Replicate('-',90))+ CRLF
		AutoGRLog( cMsgLog )
		lOk  := .F.
		Exit
	EndIf
	(cQryRes)->(dbSkip())
EndDo

(cQryRes)->(dbCloseArea())

cFilAnt   := cFilAtu
dDataBase := dDataAnt

If !lOk
	MostraErro()
EndIf

RestArea( aAreaNS7 )
RestArea( aArea )

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J205GERANF(nNXARECNO, lFirst, cDesMark, lExit, cSerieNF)
Rotina para gerar a nota fiscal da fatura

@Param nNXARECNO Recno da tabela de Faturas (NXA)
@Param lFirst    Indica a primeira execução para chamar o controle de numeração da nota fiscal. Padrão: .T.
@Param cDesMark  Controle para desmarcar o browser após a operação. Padrão: ""
@Param lExit     Controle para abortar a geração de notas por escritório. Passado por referencia (Execução em lote) . Padrão: .F.
@Param cSerie    Serie da nota fiscal. Passado por referencial. Padrão conteudo do parametro MV_JSERNF

@Obs Se o paramentros da rotina não tiver filial, mesma configuração dos parametros serão usadas para todos os escritórios.

@author Ricardo Ferreira Neves
@since 27/11/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J205GERANF(nNXARECNO, lFirst, cDesMark, lExit, cSerieNF)
Local aArea      := GetArea()
Local aAreaSA1   := SA1->(GetArea())
Local aAreaCTP   := CTP->(GetArea())
Local aDocOri    := {}
Local aSF2       := {}
Local aStruSF2   := SF2->( DbStruct() )
Local cCond      := AvKey(SuperGetMV("MV_JCONFAT",, ""), "E4_CODIGO")
Local cPrefixo   := AvKey(SuperGetMV("MV_JPREFAT",, "PFS"), "F2_PREFIXO")
Local cSerie     := AvKey(SuperGetMV("MV_JSERNF",, ""), "X5_CHAVE")
Local lEmisFat   := SuperGetMV("MV_JEMINF",, .T. )
Local cMoedNac   := SuperGetMV("MV_JMOENAC",, "01" )
Local cItem      := Replicate("0", TamSX3("D2_ITEM")[1])
Local aSD2       := {}
Local aStruSD2   := SD2->(DbStruct())
Local aAux       := {}
Local cNumNfs    := ""
Local lRet       := .T.
Local nI         := 0
Local nValor     := 0
Local cSD2       := ""
Local bSD2       := {||}
Local nBaseIss   := 0
Local nValIss    := 0
Local cMsg       := ""
Local aSerie     := {}
Local cMsgLog    := ""

Default cDesMark := ""
Default lFirst   := .T.
Default lExit    := .F.
Default cSerieNF := ""

If Empty(cSerie) .And. !Empty(cSerieNF)
	cSerie := cSerieNF //Memoriza a serie para as faturas do mesmo escritório (filial)
Else
	cSerieNF := cSerie //Atualiza a serie para as faturas do mesmo escritório (filial)
EndIf

aSerie := FWGetSX5("01", cSerie)
If Len(aSerie) == 0
	If lFirst .And. !Sx5NumNota( @cSerie )
		cMsg := STR0021 + CRLF + I18N(STR0016,{"MV_JSERNF"}) //"Selecione a série para gerar o documento fiscal." ##"Verifique a configuração do parametro '#1'."
		lRet := .F.
		lExit := .T. //Já que a serie não é valida, vai para o próximo escritório (filial)
	Else
		cSerieNF := cSerie //Atualiza a serie para as faturas do mesmo escritório (filial)
	EndIf
EndIf

// Geracao do documento fiscal
NXA->(DbGoTo(nNXARECNO))
If lRet .And. !ExistCpo("SA1", NXA->NXA_CLIPG + NXA->NXA_LOJPG, 1, ,.F.) //Valida o cliente existe e nao esta bloqueado.
	lRet := .F.
	cMsg := I18N(STR0020, {NXA->NXA_CLIPG +"|"+ NXA->NXA_LOJPG}) //O cliente '#1' não é válido para a emissão.
EndIf

// Determina e verifica a data da emissao
If lEmisFat // Pela data da Fatura
	dDataBase := NXA->NXA_DTEMI
EndIf

If lRet .And. dDataBase < JA205UltNF( cSerie )
	cMsg := STR0006 + DToC(dDataBase) + CRLF + I18N(STR0016,{"MV_JEMINF"}) //"Já existem documentos fiscais emitidos com data superior a data da fatura " ##"Verifique a configuração do parametro '#1'."
	lRet := .F.
EndIf

// Valida se a cotação existe e se a moeda não esta bloqueada.
If lRet .And. NXA->NXA_CMOEDA != cMoedNac
	CTP->(DbSetOrder(1)) //CTP_FILIAL + CTP_DATA + CTP_MOEDA
	If !(CTP->(DbSeek(xFilial("CTP") + DToS(dDataBase) + NXA->NXA_CMOEDA)) .And. CTP->CTP_BLOQ != '1')
		cMsg :=  I18N(STR0025, {DToC(dDataBase), NXA->NXA_CMOEDA}) //"A cotação para o dia '#1' não é válida ou a moeda '#2' esta bloqueada."
		lRet  := .F.
	EndIf
EndIf

If !Empty(NXA->NXA_CCDPGT)
	cCond := NXA->NXA_CCDPGT
	If lRet .And. !ExistCpo("SE4",cCond ,1, ,.F.) //Valida se a condição de pagamento existe e não esta bloqueada.
		cMsg := I18N(STR0022, {cCond}) + CRLF + I18N(STR0016,{"MV_JCONFAT"}) //"A condição de pagamento '#1' não é válida para a emissão." ##"Verifique a configuração do parametro '#1'."
		lRet  := .F.
	EndIf
EndIf

If lRet
	cSD2 := 'MaFisAlt("IT_BASEISS",aItemOri[nY,aScan(aStruSD2,{|x| AllTrim(x[1])=="D2_BASEISS"})],nY,.F.,,,,.F.),'
	cSD2 += 'MaFisAlt("IT_VALISS" ,aItemOri[nY,aScan(aStruSD2,{|x| AllTrim(x[1])=="D2_VALISS" })],nY,.F.,,,,.F.)'
	bSD2   := &( '{|| ' + cSD2 + '}' )

	If NXA->NXA_ISS > 0
		nBaseIss := NXA->NXA_VLFATH - NXA->NXA_VLDESC
		nValIss  := NXA->NXA_ISS
	EndIf

	// Alimenta o Array contendo o cabecalho da nota fiscal com campos zerados
	// É preciso informar toda a estrutura do SF2
	For nI := 1 To Len( aStruSF2 )
		cCampo := aStruSF2[nI,1]

		Do Case
		Case cCampo == 'F2_FILIAL'
			Aadd(aSF2, xFilial("SF2") )
		Case cCampo == 'F2_TIPO'
			aAdd(aSF2, "N")
		Case cCampo == 'F2_EMISSAO'
			aAdd(aSF2, dDataBase)
		Case cCampo == 'F2_CLIENTE'
			aAdd(aSF2, NXA->NXA_CLIPG )
		Case cCampo == 'F2_LOJA'
			aAdd(aSF2, NXA->NXA_LOJPG )
		Case cCampo == 'F2_EST'
			aAdd(aSF2, SA1->A1_EST)
		Case cCampo == 'F2_COND'
			aAdd(aSF2, cCond )
		Case cCampo == 'F2_SERIE'
			aAdd(aSF2, cSerie )
		Case cCampo == 'F2_ESPECIE'
			aAdd(aSF2, A460Especie(cSerie) )
		Case cCampo == 'F2_PREFIXO'
			aAdd(aSF2, cPrefixo)
		Case cCampo == 'F2_MOEDA'
			aAdd(aSF2, 1)
		Case cCampo == 'F2_TIPOCLI'
			aAdd(aSF2, SA1->A1_TIPO)
		Case cCampo == 'F2_HORA'
			aAdd(aSF2, SubStr(Time(), 1, 5) )
		Case cCampo == 'F2_CLIENT'
			aAdd(aSF2, NXA->NXA_CLIPG )
		Case cCampo == 'F2_LOJENT'
			aAdd(aSF2, NXA->NXA_LOJPG )
		OtherWise
			If aStruSF2[nI,2] $  'C/M'
				aAdd(aSF2, '' )
			ElseIf aStruSF2[nI,2] == 'N'
				aAdd(aSF2, 0 )
			ElseIf aStruSF2[nI,2] == 'D'
				aAdd(aSF2, CToD('  /  /  ') )
			ElseIf aStruSF2[nI,2] == 'L'
				aAdd(aSF2, .F. )
			EndIf
		EndCase
	Next nI

	// Gera um item da nota se tem valor de honorarios
	If ( NXA->NXA_VLFATH - NXA->NXA_VLDESC ) > 0

		aAdd(aDocOri,  0)
		cItem := Soma1( cItem )
		nValor := NXA->NXA_VLFATH

		If NXA->NXA_CMOEDA != cMoedNac
			nValor := NXA->NXA_VLFATH * CTP->CTP_TAXA
		EndIf

		If Len(aAux := JA205Item('H', NXA->NXA_CLIPG, NXA->NXA_LOJPG, cItem, SA1->A1_EST , nValor, nBaseIss, nValIss, @cMsg)) == 0
			lRet := .F.
		Else
			aAdd( aSD2, aAux )
		EndIf

	EndIf

	// Gera um item da nota se tem valor de despesas
	If lRet .And. NXA->NXA_VLFATD > 0

		aAdd(aDocOri,  0)
		cItem := Soma1( cItem )
		nValor := NXA->NXA_VLFATD

		If NXA->NXA_CMOEDA != cMoedNac
			nValor := NXA->NXA_VLFATD * CTP->CTP_TAXA
		EndIf

		If Len(aAux := JA205Item('D', NXA->NXA_CLIPG, NXA->NXA_LOJPG, cItem, SA1->A1_EST , nValor, nBaseIss, nValIss, @cMsg)) == 0
			lRet := .F.
		Else
			aAdd( aSD2, aAux )
		EndIf

	EndIf

	// Funcao que gera o documento fiscal a partir dos vetores sem existencia de pedido
	If lRet
		cNumNfs := MaNfs2Nfs(  ;
								, ;                   // [01] Serie do Documento de Origem
								, ;                   // [02] Numero do Documento de Origem
								NXA->NXA_CLIPG, ;     // [03] Cliente/Fornecedor do documento
								NXA->NXA_LOJPG, ;     // [04] Loja do Documento
								cSerie , ;            // [05] Serie do Documento a ser gerado
								, ;                   // [06] Mostra Lct.Contabil                            ( OPC )
								, ;                   // [07] Aglutina Lct.Contabil                          ( OPC )
								, ;                   // [08] Contabiliza On-Line                            ( OPC )
								, ;                   // [09] Contabiliza Custo On-Line                      ( OPC )
								, ;                   // [10] Reajuste de preco na nota fiscal               ( OPC )
								, ;                   // [11] Tipo de Acrescimo Financeiro                   ( OPC )
								, ;                   // [12] Tipo de Arredondamento                         ( OPC )
								, ;                   // [13] Atualiza Amarracao Cliente x Produto           ( OPC )
								, ;                   // [14] Cupom Fiscal                                   ( OPC )
								, ;                   // [15] CodeBlock de Selecao do SD2                    ( OPC )
								, ;                   // [16] CodeBlock a ser executado para o SD2           ( OPC )
								, ;                   // [17] CodeBlock a ser executado para o SF2           ( OPC )
								, ;                   // [18] CodeBlock a ser executado no final da transacao( OPC )
								aDocOri, ;            // [19] Array com os Recnos do SF2
								aSD2, ;               // [20] Array com o conteudo dos campos do SD2
								aSF2, ;               // [21] Array com o conteudo dos campos do SF2
								.F., ;                // [22] Calculo Fiscal. Desabilita o calculo fiscal pois as informacoes ja foram passadas nos campos do SD2 e SF2.
								, ;                   // [23] bFiscalSF2 - Bloco Fiscal para o SF2
								bSD2, ;               // [24] bFiscalSD2 - Bloco Fiscal para o SD2
								,;                    // [25] bFatSE1
								)                     // [26] cNumNFS - Numero de Nota Inicial
		// Gerou o Documento entao atualiza a fatura
		If !Empty( cNumNfs )
			RecLock( 'NXA', .F. )
			NXA->NXA_DOC    := cNumNfs
			NXA->NXA_SERIE  := cSerie
			NXA->NXA_NFGER  := '1'
			NXA->NXA_OK     := cDesMark // Limpa a marca
			NXA->(MsUnlock())
		EndIf

	EndIf

EndIf

If !lRet
	cMsgLog := STR0009 + CRLF //"Não foi possivel gerar doc. fiscal para fatura "
	cMsgLog += STR0023 + NXA->NXA_CESCR + CRLF //"Escritório: "
	cMsgLog += STR0024 + NXA->NXA_COD + CRLF //"Fatura: "
	cMsgLog += cMsg + CRLF
	cMsgLog += (Replicate('-',90))+ CRLF
	AutoGRLog( cMsgLog )
EndIf

RestArea( aAreaSA1 )
RestArea( aAreaCTP )
RestArea( aArea )

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA205Item(cTipo, cClient, cLoja, cItem, cUF, nValor, nBaseIss, nValIss, cMsg)
Determina a ultima data de emissao de uma serie de Doc. Fiscal

@Param cTipo      Tipo do produto: "H"- Honorarios; "D"- Despesas
@Param cClient    Codigo do cliente
@Param cLoja      Codigo da loja do cliente
@Param cItem      numero do Item Ex.:  "01"
@Param cUF        Unidade federativa E.: "SP"
@Param nValor     Valor do produto
@Param nBaseIss   Valor da base de Iss
@Param nValIss    Valor do Iss
@Param cMsg       Messagem de retono da rotina. Passado por referencia

@author Luciano Pereira dos Santos
@since 28/11/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA205Item(cTipo, cClient, cLoja, cItem, cUF, nValor, nBaseIss, nValIss, cMsg)
Local lRet       := .T.
Local aArea      := GetArea()
Local aAreaSB1   := SB1->( GetArea() )
Local aAreaSF4   := SF4->( GetArea() )
Local cProd      := ""
Local cTes       := SuperGetMV("MV_JTESNF",, "" )
Local aStruSD2   := SD2->(dbStruct())
Local aSD2       := {}
Local cCampo     := ''
Local nI         := 0

Default cMsg     := ''

If cTipo == 'H'
	cProd := SuperGetMV( "MV_JPRODH",, "" )
ElseIf cTipo == 'D'
	cProd := SuperGetMV( "MV_JPRODD",, "" )
EndIf

SF4->(DbSetOrder(1)) //F4_FILIAL + F4_CODIGO
If Empty(cTes) .Or. !SF4->(DbSeek(xFilial('SF4') + cTes ) )
	lRet := .F.
	cMsg := I18N(STR0015,{cTes}) + CRLF + I18N(STR0016,{"MV_JTESNF"}) //"O TES - Tipo de Entrada e Saida '#1' não é válido." ##"Verifique a configuração do parametro '#1'."
Else
	If SF4->F4_DUPLIC == "S"
		lRet := .F.
		cMsg := STR0018 + CRLF + I18N(STR0019, {cTes, "MV_JTESNF"}) //"Verifique a configuração do TES '#1' no cadastro de TES - Tipos de Entrada e Saida ou altere a configuração do parametro '#2'." ##"Verifique a configuração da TES '#1' no cadastro de TES ou altere a configuração do parametro '#2'."
	EndIf
EndIf

If lRet
	SB1->(DbSetOrder(1))
	If SB1->(DbSeek(xFilial('SB1') + cProd))

		For nI := 1 To Len( aStruSD2 )
			cCampo := aStruSD2[nI,1]

			Do Case
			Case cCampo == 'D2_FILIAL'
				aAdd( aSD2, xFilial("SD2") )
			Case cCampo == 'D2_CLIENTE'
				aAdd( aSD2, cClient )
			Case cCampo == 'D2_LOJA'
				aAdd( aSD2, cLoja )
			Case cCampo == 'D2_EST'
				aAdd( aSD2, cUF )
			Case cCampo == 'D2_TIPO'
				aAdd( aSD2, "N" )
			Case cCampo == 'D2_ITEM'
				aAdd( aSD2, cItem  )
			Case cCampo == 'D2_COD'
				aAdd( aSD2, SB1->B1_COD )
			Case cCampo == 'D2_QUANT'
				aAdd( aSD2,  1  )
			Case cCampo == 'D2_PRCVEN'
				aAdd( aSD2, nValor )
			Case cCampo == 'D2_PRUNIT'
				aAdd( aSD2, nValor )
			Case cCampo == 'D2_TOTAL'
				aAdd( aSD2, nValor )
			Case cCampo == 'D2_EMISSAO'
				aAdd( aSD2, dDataBase )
			Case cCampo == 'D2_TES'
				aAdd( aSD2, cTes )
			Case cCampo == 'D2_LOCAL'
				aAdd( aSD2, SB1->B1_LOCPAD )
			Case cCampo == 'D2_UM'
				aAdd( aSD2, SB1->B1_UM  )
			Case cCampo == 'D2_TP'
				aAdd( aSD2, SB1->B1_TIPO )
			Case cCampo == 'D2_CODISS'
				aAdd( aSD2, SB1->B1_CODISS )
			Case cCampo == 'D2_BASEISS'
				aAdd( aSD2, nBaseIss  )
			Case cCampo == 'D2_VALISS'
				aAdd( aSD2, nValIss )
			OtherWise
				If aStruSD2[nI,2] $ 'C/M'
					aAdd(aSD2, '' )
				ElseIf aStruSD2[nI,2] == 'N'
					aAdd(aSD2,  0 )
				ElseIf aStruSD2[nI,2] == 'D'
					aAdd(aSD2, CToD('  /  /  ') )
				ElseIf aStruSD2[nI,2] == 'L'
					aAdd(aSD2, .F. )
				EndIf
			EndCase
		Next nI
	Else
		cMsg := I18N(STR0017,{cProd}) + CRLF + I18N(STR0016,{IIf(cTipo == "H","MV_JPRODH", "MV_JPRODD")}) //#"O produto '#1' não é válido." ##"Verifique a configuração do parametro '#1'."
	EndIf
EndIf

RestArea( aAreaSF4 )
RestArea( aAreaSB1 )
RestArea( aArea )

Return aSD2


//-------------------------------------------------------------------
/*/{Protheus.doc} JA205ULTNF
Determina a ultima data de emissao de uma serie de Doc. Fiscal

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA205ULTNF( cSerie )
Local cQuery := ''
Local dRet   := CToD( '  /  /  ' )
Local aArea  := GetArea()
Local cTmp   := GetNextAlias()

cQuery := " Select max(SF2.F2_EMISSAO) as ULTDIA " + CRLF
cQuery += " from " + RetSqlName("SF2") + " SF2 "+ CRLF
cQuery += " where SF2.F2_FILIAL = '" + xFilial( 'SF2' ) + "' " + CRLF
cQuery +=   " and SF2.F2_SERIE = '" + AvKey(cSerie,"F2_SERIE") + "' " + CRLF
cQuery +=   " and SF2.D_E_L_E_T_ = ' '" + CRLF

DbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F.)

dRet := StoD( (cTmp)->ULTDIA )

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return dRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA205All
Chamada da rotina que avalia a acao de marcar todos

@author Luciano Pereira dos Santos
@since 07/12/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA205All(oBrowse, lMark)

MsgRun( STR0012, STR0013, {|| J205MarkAll(oBrowse, @lMark) } ) //"Aguarde... Marcando Registros"###"Marcar Todos"

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J205MarkAll
Funcao para marcar efetivamente os registros ao utilizar o recurso
de marcar todos (duplo clique na header da marcacao)

@author Luciano Pereira dos Santos
@since 07/12/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J205MarkAll(oBrowse, lMark)
Local aArea := GetArea()

JurMarkALL(oBrowse, 'NXA', 'NXA_OK', lMark)

lMark := !lMark

oBrowse:Refresh()

RestArea(aArea)

Return



