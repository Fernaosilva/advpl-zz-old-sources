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
Private oBrw205

oBrw205 := FWMarkBrowse():New()
oBrw205:SetDescription( STR0001 ) //"Geração de Documento Fiscal"
oBrw205:SetAlias( 'NXA' )
oBrw205:SetMenuDef( 'JURA205' )
oBrw205:SetFilterDefault( "NXA_FILIAL == '" + xFilial( 'NXA' ) + "' " + ;
" .AND. NXA_NFGER = '2' .AND. NXA_TITGER = '1' .AND. NXA_TIPO   = 'FT' .AND. NXA_SITUAC = '1' " )
oBrw205:SetFieldMark( 'NXA_OK' )
oBrw205:SetAllMark( {|| JA205All(oBrw205)} )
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
	Processa( { || JA205GERA( oBrw205 ) } , STR0010, STR0005, .F. ) //"Aguarde"###"Gerando Doc. Fiscal..."
EndIf

Return NIL

Function JA205GERA( oBrw205 )
Local cMarca     := oBrw205:Mark()
Local aArea      := GetArea()
Local aAreaSA1   := SA1->( GetArea() )
Local aAreaSB1   := SB1->( GetArea() )
Local aAreaNS7   := NS7->( GetArea() )
Local aDocOri    := {}
Local aSD2       := {}
Local aSD2Lmp    := {}
Local aSF2       := {}
Local aSF2Lmp    := {}
Local aStruSD2   := SD2->( dbStruct() )
Local aStruSF2   := SF2->( dbStruct() )
Local cCond      := SuperGetMV( "MV_JCONFAT",, "" )
Local cFilAtu    := cFilAnt
Local cItem      := Replicate( "0", TamSX3( "D2_ITEM" ) [1] )
Local cNumNfs    := ""
Local cPrefixo   := SuperGetMV( "MV_JPREFAT",, "PFS" )
Local cProdDes   := SuperGetMV( "MV_JPRODD",, "" )
Local cProdHon   := SuperGetMV( "MV_JPRODH",, "" )
Local cQuery     := ""
Local cSerie     := SuperGetMV( "MV_JSERNF",, "" )
Local cTes       := SuperGetMV( "MV_JTESNF",, "" )
Local cTmp       := ""
Local cWhere     := ""
Local lErro      := .F.
Local lRet       := .T.
Local nI         := 0
Local nPos       := 0
Local nValor     := 0
Local lFirst     := .T.
Local cTexto     := ""
Local bSD2       := NIL
Local dDataAnt   := dDataBase
Local lEmisFat   := SuperGetMV( "MV_JEMINF",, .T. )
Local dEmissao   := dDataBase
Local cMoedNac   := SuperGetMV( "MV_JMOENAC",, "01" )

//Valida se existem os produtos que serão usados para despesas, honorários e a TES para a Nota Fiscal

If Empty(cProdHon) .Or. !SB1->( dbSeek( xFilial( 'SB1' ) + cProdHon ) )
	lErro := .T.
	lRet  := .F.
	AutoGRLog( STR0014 ) //"Não foi possivel gerar doc. fiscal para a(s) fatura(s), pois não existe produto ou TES."
ElseIf	Empty(cProdDes) .Or. !SB1->( dbSeek( xFilial( 'SB1' ) + cProdDes ) )
	lErro := .T.
	lRet  := .F.
	AutoGRLog( STR0014 ) //"Não foi possivel gerar doc. fiscal para a(s) fatura(s), pois não existe produto ou TES."
ElseIf Empty(cTes).Or. !SF4->( dbSeek( xFilial( 'SF4' ) + cTes ) )
	lErro := .T.
	lRet  := .F.
	AutoGRLog( STR0014 ) //"Não foi possivel gerar doc. fiscal para a(s) fatura(s), pois não existe produto ou TES."
EndIf

If lRet .And. !lErro

	cQuery := "SELECT COUNT(*) QUANT "
	cWhere := "  FROM " + RetSqlName( "NXA" )
	cWhere += " WHERE NXA_FILIAL = '" + xFilial( "NXA" ) + "' "
	cWhere += "   AND NXA_NFGER  = '2'  "
	cWhere += "   AND NXA_TITGER = '1'  "
	cWhere += "   AND NXA_TIPO   = 'FT' "
	cWhere += "   AND NXA_OK     = '" + cMarca + "' "
	cWhere += "   AND D_E_L_E_T_ = ' '  "
	cQuery += cWhere

	cTmp  := GetNextAlias()

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

	ProcRegua( (cTmp)->QUANT )

	(cTmp)->( dbCloseArea() )

	cQuery := "SELECT R_E_C_N_O_ NXARECNO "
	cWhere += " ORDER BY NXA_FILIAL, NXA_COD"
	cQuery += cWhere

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

	//
	// Zera os valores para gerar NF
	//
	aSF2Lmp := {}
	aSD2Lmp := {}


	//
	// Alimenta o Array contendo o cabecalho da nota fiscal com campos zerados
	// É preciso informar toda a estrutura do SF2
	//
	For nI := 1 To Len( aStruSF2 )
		If     aStruSF2[nI][2] $  'C/M'
			aAdd( aSF2Lmp, '' )
		ElseIf aStruSF2[nI][2] == 'N'
			aAdd( aSF2Lmp, 0 )
		ElseIf aStruSF2[nI][2] == 'D'
			aAdd( aSF2Lmp, CToD( '  /  /  ' ) )
		ElseIf aStruSF2[nI][2] == 'L'
			aAdd( aSF2Lmp, .F. )
		EndIf
	Next nI


	//
	// Alimenta o Array contendo o item da nota fiscal com campos zerados
	// É preciso informar toda a estrutura do SD2
	//
	For nI := 1 To Len( aStruSD2 )
		If     aStruSD2[nI][2] $  'C/M'
			aAdd( aSD2Lmp, '' )
		ElseIf aStruSD2[nI][2] == 'N'
			aAdd( aSD2Lmp, 0 )
		ElseIf aStruSD2[nI][2] == 'D'
			aAdd( aSD2Lmp, CToD( '  /  /  ' ) )
		ElseIf aStruSD2[nI][2] == 'L'
			aAdd( aSD2Lmp, .F. )
		EndIf
	Next nI



	aSF2DePara := {}
	aAdd( aSF2DePara, { 'F2_FILIAL ', 'xFilial("SF2") ' } )
	aAdd( aSF2DePara, { 'F2_TIPO   ', '"N"'             } )
	aAdd( aSF2DePara, { 'F2_EMISSAO', 'dEmissao'        } )
	aAdd( aSF2DePara, { 'F2_CLIENTE', 'NXA->NXA_CLIPG'  } )
	aAdd( aSF2DePara, { 'F2_LOJA   ', 'NXA->NXA_LOJPG'  } )
	aAdd( aSF2DePara, { 'F2_EST    ', 'SA1->A1_EST'     } )
	aAdd( aSF2DePara, { 'F2_COND   ', 'IIf( Empty( NXA->NXA_CCDPGT ), cCond, NXA->NXA_CCDPGT ) ' } )
	aAdd( aSF2DePara, { 'F2_ESPECIE', 'A460Especie( cSerie )' } )
	aAdd( aSF2DePara, { 'F2_PREFIXO', 'cPrefixo'        } )
	aAdd( aSF2DePara, { 'F2_MOEDA  ', '1'               } )
	aAdd( aSF2DePara, { 'F2_TIPOCLI', 'SA1->A1_TIPO'    } )
	aAdd( aSF2DePara, { 'F2_HORA   ', 'SubStr( Time(), 1, 5 )' } )
	aAdd( aSF2DePara, { 'F2_CLIENT ', 'NXA->NXA_CLIPG'  } )
	aAdd( aSF2DePara, { 'F2_LOJENT ', 'NXA->NXA_LOJPG'  } )


	aSD2DePara := {}
	aAdd( aSD2DePara, { 'D2_FILIAL ', 'xFilial("SD2")'  } )
	aAdd( aSD2DePara, { 'D2_CLIENTE', 'NXA->NXA_CLIPG'  } )
	aAdd( aSD2DePara, { 'D2_LOJA   ', 'NXA->NXA_LOJPG'  } )
	aAdd( aSD2DePara, { 'D2_EST    ', 'SA1->A1_EST'     } )
	aAdd( aSD2DePara, { 'D2_TIPO   ', '"N"'             } )
	aAdd( aSD2DePara, { 'D2_ITEM   ', 'cItem'           } )
	aAdd( aSD2DePara, { 'D2_COD    ', 'SB1->B1_COD'     } )
	aAdd( aSD2DePara, { 'D2_QUANT  ', '1'               } )
	aAdd( aSD2DePara, { 'D2_PRCVEN ', 'nValor'          } )
	aAdd( aSD2DePara, { 'D2_PRUNIT ', 'nValor'          } )
	aAdd( aSD2DePara, { 'D2_TOTAL  ', 'nValor'          } )
	aAdd( aSD2DePara, { 'D2_EMISSAO', 'dDataBase'       } )
	aAdd( aSD2DePara, { 'D2_TES    ', 'cTes'            } )
	aAdd( aSD2DePara, { 'D2_LOCAL  ', 'SB1->B1_LOCPAD'  } )
	aAdd( aSD2DePara, { 'D2_UM     ', 'SB1->B1_UM'      } )
	aAdd( aSD2DePara, { 'D2_TP     ', 'SB1->B1_TIPO'    } )
	aAdd( aSD2DePara, { 'D2_CODISS ', 'SB1->B1_CODISS'  } )

	aAdd( aSD2DePara, { 'D2_BASEISS', 'IIf( NXA->NXA_ISS > 0, NXA->(NXA_VLFATH - NXA_VLDESC), 0 )'} )
	aAdd( aSD2DePara, { 'D2_VALISS ', 'NXA->NXA_ISS'    } )

	cTexto := ''
	cTexto += 'MaFisAlt("IT_BASEISS",aItemOri[nY,aScan(aStruSD2,{|x| AllTrim(x[1])=="D2_BASEISS"})],nY,.F.,,,,.F.),'
	cTexto += 'MaFisAlt("IT_VALISS" ,aItemOri[nY,aScan(aStruSD2,{|x| AllTrim(x[1])=="D2_VALISS" })],nY,.F.,,,,.F.)'
	bSD2   := &( '{|| ' + cTexto + '}' )

	SA1->( dbSetOrder( 1 ) )
	SB1->( dbSetOrder( 1 ) )
	NS7->( dbSetOrder( 1 ) )

	lFirst := .T.
	While !(cTmp)->( EOF() )

		//
		// Geracao do documento fiscal
		//
		If lFirst
			If !Sx5NumNota( @cSerie )
				Exit
			EndIf
			lFirst := .F.
		EndIF

		IncProc()

		NXA->( dbGoTo( (cTmp)->( NXARECNO ) ) )

		NS7->( dbSeek( xFilial( 'NS7' ) + NXA->NXA_CESCR ) )

		SA1->( dbSeek( xFilial( 'SA1' ) + NXA->NXA_CLIPG + NXA->NXA_LOJPG ) )


		cFilAnt  := NS7->NS7_CFILIA
		cItem    := Replicate( '0', TamSX3( 'D2_ITEM' ) [1] )
		aSD2     := {}
		aDocOri  := {}
		lErro    := .F.


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Determina e verifica a data da emissao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEmisFat // Pela data da Fatura
			dEmissao  := NXA->NXA_DTEMI
			dDataBase := dEmissao
		Else
			dEmissao  := dDataBase
		EndIf

		If 	dEmissao < JA205UltNF( cSerie )
			JurMsgErro( STR0006 + NXA->NXA_COD + ' - ' + DToC( dEmissao ) ) //"Já existem documentos fiscais emitidos com data superior a data da fatura "
			Exit
		EndIf


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se tera que fazer conversao de moeda e se existe a cotacao da mesma ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If NXA->NXA_CMOEDA <> cMoedNac
			If !( CTP->( dbSeek( xFilial( 'CTP' ) + DToS( NXA->NXA_DTEMI ) + NXA->NXA_CMOEDA ) ) .AND. CTP->CTP_BLOQ <> '1' )
				JurMsgErro( STR0007 + NXA->NXA_CMOEDA + STR0008 + DToC( NXA->NXA_DTEMI ) + ; //"Não existe cotação para a moeda "###" para o dia "
				STR0011 + NXA->NXA_COD ) //" ou a mesma esta bloqueada. Não será gerado documento fiscal para a fatura "
				(cTmp)->( dbSkip() )
				Loop
			EndIf
		EndIf


		aSF2 := aClone( aSF2Lmp )

		For nI := 1 To Len( aSF2DePara )
			If ( nPos := aScan( aStruSF2, { | aX | PadR( aX[1], 10 ) == PadR( aSF2DePara[nI][1], 10 ) } ) ) > 0
				aSF2[nPos] := EVal( &( ' { || ' + aSF2DePara[nI][2] + ' } ' ) )
			EndIf
		Next


		//
		// Gera um item da nota se tem valor de honorarios
		//
		If ( NXA->NXA_VLFATH - NXA->NXA_VLDESC ) > 0

			aAux    := aClone( aSD2Lmp )

			aAdd( aDocOri,  0  )
			cItem := Soma1( cItem )
			nValor := NXA->NXA_VLFATH

			If NXA->NXA_CMOEDA <> cMoedNac
				nValor := NXA->NXA_VLFATH * CTP->CTP_TAXA
			EndIf

			SB1->( dbSeek( xFilial( 'SB1' ) + cProdHon ) )

			For nI := 1 To Len( aSD2DePara )
				If ( nPos := aScan( aStruSD2, { | aX | PadR( aX[1], 10 ) == PadR( aSD2DePara[nI][1], 10 ) } ) ) > 0
					aAux[nPos] := EVal( &( ' { || ' + aSD2DePara[nI][2] + ' } ' ) )
				EndIf
			Next

			aAdd( aSD2, aAux )

		EndIf


		//
		// Gera um item da nota se tem valor de despesas
		//
		If NXA->NXA_VLFATD > 0
			aAux := aClone( aSD2Lmp )

			aAdd( aDocOri,  0  )
			cItem := Soma1( cItem )
			nValor := NXA->NXA_VLFATD

			If NXA->NXA_CMOEDA <> cMoedNac
				nValor := NXA->NXA_VLFATD * CTP->CTP_TAXA
			EndIf

			SB1->( dbSeek( xFilial( 'SB1' ) + cProdDes ) )

			For nI := 1 To Len( aSD2DePara )
				If ( nPos := aScan( aStruSD2, { | aX | PadR( aX[1], 10 ) == PadR( aSD2DePara[nI][1], 10 ) } ) ) > 0
					aAux[nPos] := EVal( &( ' { || ' + aSD2DePara[nI][2] + ' } ' ) )
				EndIf
			Next

			aAdd( aSD2, aAux )
		EndIf


		//
		// Funcao que gera o documento fiscal a partir dos vetores sem existencia de pedido
		//
		cNumNfs := MaNfs2Nfs( ;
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


		//
		// Gerou o Documento entao atualiza a fatura
		//
		If !Empty( cNumNfs )
			RecLock( 'NXA', .F. )
			NXA->NXA_DOC    := cNumNfs
			NXA->NXA_SERIE  := cSerie
			NXA->NXA_NFGER  := '1'
			MsUnlock()
		Else
			lErro := .T.
			AutoGRLog( STR0009 + NXA->NXA_COD ) //"Não foi possivel gerar doc. fiscal para fatura "
		EndIf

	If lErro
		MostraErro()
	EndIf

	(cTmp)->( dbSkip() )

End


oBrw205:GoTop()
oBrw205:Refresh( .T. )

cFilAnt   := cFilAtu
dDataBase := dDataAnt

(cTmp)->( dbCloseArea() )

RestArea( aAreaSA1 )
RestArea( aAreaSB1 )
RestArea( aAreaNS7 )
RestArea( aArea )

EndIf

If lErro
	MostraErro()
EndIf

Return NIL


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

cQuery := " select" + CRLF
cQuery += "     max( SF2.F2_EMISSAO ) as ULTDIA" + CRLF
cQuery += " from" + CRLF
cQuery += "     " + RetSqlName("SF2") + " SF2"
cQuery += " where" + CRLF
cQuery += "     SF2.F2_FILIAL = '" + xFilial( 'SF2' ) + "'" + CRLF
cQuery += "     and SF2.F2_SERIE = '" + AvKey(cSerie,"F2_SERIE") + "'" + CRLF
cQuery += "     and SF2.D_E_L_E_T_ = ' '" + CRLF

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

dRet := StoD( (cTmp)->ULTDIA )

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return dRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA205All
Chamada da rotina que avalia a acao de marcar todos

@author Daniel Magalhaes
@since 19/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA205All(oBrowse)

MsgRun( STR0012, STR0013, {|| J205MarkAll(oBrowse) } ) //"Aguarde... Marcando Registros"###"Marcar Todos"

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J205MarkAll
Funcao para marcar efetivamente os registros ao utilizar o recurso
de marcar todos (duplo clique na header da marcacao)

@author Daniel Magalhaes
@since 19/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J205MarkAll(oBrowse)
Local nCurrRec := oBrowse:At()
Local nLastRec := 0
Local nLoopRec := 0

oBrowse:GoBottom(.T.)
nLastRec := oBrowse:At()
oBrowse:GoTop(.T.)

While nLoopRec < nLastRec
	nLoopRec := oBrowse:At()
	oBrowse:MarkRec()

	oBrowse:GoDown(1)
EndDo

oBrowse:GoTo( nCurrRec, .T. )

Return