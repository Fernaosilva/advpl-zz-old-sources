#INCLUDE "Protheus.ch"
#INCLUDE "OGX009.ch"

#define COL_COUNT       15
#define COL_MARK        1
#define COL_DOC         2
#define COL_SERIE       3
#define COL_EMISSAO     4
#define COL_ITEM        5
#define COL_QUANT       6
#define COL_QTDFIX      7
#define COL_VUNIT       8
#define COL_VTOTAL      9
#define COL_SALDO       10
#define COL_DISTRIB     11
#define COL_VDISTR      12
#define COL_IDENTB6     13
#define COL_LOTECTL     14
#define COL_VAZIO       15

/** {Protheus.doc} OGX009A
Rotina para geração do documento de Entrada
@param:     Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       SIGAAGR 
*/
Function OGX009A()
	Local aAreaAtu      := GetArea()
	Local aCab          := {}
	Local aCab102       := {}
	Local aItens        := {}
	Local aLinha        := {}
	Local nX            := 0
	Local nQTotalX      := 0
	Local nVUnitX       := 0
	Local nVTotalX      := 0

	/** Variaveis do Cabeçalho do Documento de Entrada */
	Local cTipo         := "N"
	Local dEmissao      := IIf( NJM->( NJM_TPFORM ) = "1", dDataBase, NJM->( NJM_DOCEMI ) )
	Local cFormulario   := IIf( NJM->( NJM_TPFORM ) = "1", "S", "N" )
	Local cFornecedor   := ""
	Local cLoja         := ""
	Local cAliasClFr    := ""
	Local cEspecie      := IIf( NJM->( NJM_TPFORM ) = "1", "SPED", NJM->( NJM_DOCESP ) )
	Local cUF           := ""
	Local cChvNFe       := NJM->( NJM_CHVNFE )
	Local cCodDocF1     := NJM->( NJM_CODROM )
	Local cDocTranNr    := NJM->( NJM_NFPNUM )
	Local cDocTranSe    := NJM->( NJM_NFPSER )
	Local cPlaca        := NJJ->( NJJ_PLACA )
	Local cCodTra       := NJJ->( NJJ_CODTRA )
	Local nPSLiq        := 0
	Local nPSubt        := 0
	Local nRegNJ0       := 0
	Local cNFPNum       := ""
	Local cNFPSer       := ""
	Local cEsp1         := ""
	Local cMsgNF        := ""
	Local cMsgNFAux     := ""   
	Local aRetClFr      := {}
	Local cTpFrete      :=""

	//--Emerson 23/02/2015 --//
	Local nfrete        := 0
	Local nSeguro       := 0
	Local nDespesa      := 0    

	/** Variaveis dos Itens do Documento de Entrada */
	Local cItemSeq      := ""
	Local cProduto      := ""
	Local nQuant        := 0
	Local nPreco        := 0
	Local nTotal        := 0
	Local cNfOri        := ""
	Local cSeriOri      := ""
	Local cItemOri      := ""
	Local cTes          := ""
	Local cLocal        := ""
	Local cCodSaf       := NJM->( NJM_CODSAF )
	Local cCodCtr       := NJM->( NJM_CODCTR )
	Local cCodRom       := ""
	Local cIteRom       := ""
	Local cIdentB6      := ""
	Local nItens        := 1
	Local cClVl         := ""
	Local dVcntDAP      := ""
	Local _cInDap       := ""
	Local _cITVDAP      := "2"
	Local cSerie        := NJM->( NJM_DOCSER )
	Local cModAtu       := cModulo
	Local nModAtu       := nModulo
	Local cTxMoeda      := 0
	Local cMoeda        := 0

	Private cNumero     := NJM->( NJM_DOCNUM )
	Private cOGUBS_NF   := fAgrtpnf(NJJ->( NJJ_TIPO ))          /*Chamado TSJVFB*/
	Private lMsErroAuto := .f.
	Private lNFOrigem   := .T.

	//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
	aRetClFr    := OGA250ClFr( NJM->( NJM_CODENT ), NJM->( NJM_LOJENT ), NJM->( NJM_TES ), NJM->( NJM_TIPO ), NJM->( NJM_QTDFIS ) )
	cTipo       := aRetClFr[ 1 ]
	cFornecedor := aRetClFr[ 2 ]
	cLoja       := aRetClFr[ 3 ]
	cAliasClFr  := aRetClFr[ 4 ]

	If cAliasClFr == "SA1"
		cUF  := Posicione( cAliasClFr, 1, xFilial( cAliasClFr ) + cFornecedor + cLoja, "A1_EST" )
	Else
		cUF  := Posicione( cAliasClFr, 1, xFilial( cAliasClFr ) + cFornecedor + cLoja, "A2_EST" )
	EndIf

	_cInDap     := NJ0->( NJ0_ITVDAP )
	dVcntDAP    := NJ0->( NJ0_DTVDAP )

	If cFormulario == "S"
		If Empty(cSerie)
			//Busca serie de nota de entrada do Parametro
			cSerie  := Alltrim(NJJ->NJJ_DOCSER)
			If Empty (cSerie) // se o campo não estiver preenchido pega o valor do parametro
				cSerie  := SuperGetMV("MV_OGASERE",," ")
				If Empty (cSerie)
					Help( , , STR0002, , STR0027, 1, 0 ) //"Série"###"Favor preencher o campo 'Serie NF' ou informar um conteúdo para a série no parâmetro MV_OGASERE"
					Return
				Endif
			EndIf				
			If GetNewPar("MV_TPNRNFS","1") == "1" .and. Empty (cNumero)  // se for SX5 e não tiver numeração
				cNumero := NxtSX5Nota(cSerie)
			Endif
			// Se a serie não estiver preenchida no parametro, abre a tela para seleção da série
			If Empty(cSerie)
				If .Not. SX5NumNota(@cSerie, GetNewPar("MV_TPNRNFS","1"))
					Return .f.
				EndIf
			EndIf
		EndIf
	EndIf
	
	If empty(cFornecedor) .or. empty(cLoja)
		Help( ,, STR0026,, STR0025, 1, 0) //'Erro'###"Fornecedor e Loja da Entidade não pode ser branco."
		return .f.
	EndIf

	cCondCtr :=''
	// Qdo. For Tps. que a Tes nao movimenta financeiro (muito provavel para estes tipos)
	// tiro o contrato do cwhere Pois não preciso gerar titulo por contrato como é no caso de compras
	// nestes casos do tipo 7  provavelmente não tenha nem mesmo titulo
	If NJM->NJM_TIPO $ "7"   
		cCondCtr := "%NJM.NJM_CODCTR != ' '%"
	Else
		cCondCtr:= "%NJM.NJM_CODCTR = '" + NJM->NJM_CODCTR + "'%"
	EndIF

	//Agrupa para geração do Pedido de Venda e Documento de compra
	BeginSql Alias "QryNJMItens"
	column NJM_DOCEMI As Date
	Select *
	From %table:NJM% NJM
	Where NJM.NJM_FILIAL = %xFilial:NJM%
	And NJM.NJM_CODROM = %Exp:NJM->( NJM_CODROM )%
	And NJM.NJM_CODENT = %Exp:NJM->( NJM_CODENT )%
	And NJM.NJM_LOJENT = %Exp:NJM->( NJM_LOJENT )%
	And NJM.NJM_DOCNUM = %Exp:NJM->( NJM_DOCNUM )%
	And NJM.NJM_DOCSER = %Exp:NJM->( NJM_DOCSER )%
	And NJM.NJM_TIPMOV = %Exp:NJM->( NJM_TIPMOV )%
	///And NJM.NJM_CODCTR = %Exp:NJM->( NJM_CODCTR )%
	And %exp:cCondCtr%
	And NJM.NJM_STAFIS = %Exp:"1"%
	And NJM.%NotDel%

	Order By NJM_ITEROM
	EndSql

	dbGoTop()
	While .Not. QryNJMItens->( Eof() )

		cProduto:= QryNJMItens->( NJM_CODPRO )
		nQuant     := QryNJMItens->( NJM_QTDFIS )
		nPreco     := QryNJMItens->( NJM_VLRUNI )
		nTotal     := QryNJMItens->( NJM_VLRTOT )
		cLocal     := QryNJMItens->( NJM_LOCAL )
		cCodCtr := QryNJMItens->( NJM_CODCTR )
		cCodRom := QryNJMItens->( NJM_CODROM )
		cIteRom := QryNJMItens->( NJM_ITEROM )
		cNFPNum := QryNJMItens->( NJM_NFPNUM )
		cNFPSer := QryNJMItens->( NJM_NFPSER )
		cTes        := QryNJMItens->( NJM_TES )
		cCodSaf  := QryNJMItens->( NJM_CODSAF )
		cLoteCtl:= QryNJMItens->( NJM_LOTCTL )

		//-- Emerson 23/02/2015, Tratando Frete,Seguro e Despesas --//
		IF NJM->( FieldPos("NJM_FRETE") ) > 0 
			nFrete      += QryNJMItens->NJM_FRETE
			nSeguro += QryNJMItens->NJM_SEGURO
			nDespesa    += QryNJMItens->NJM_DESPES
		EndIF

		cMsgAux := ""
		dbSelectArea( "NJR" )
		NJR->( dbSetOrder( 1 ) )
		If MsSeek( FWxFilial( "NJR" ) + cCodCtr )
			If Empty(cEsp1)
				cEsp1   := NJR->( NJR_TIPEMB )
			EndIf
			If !Empty(NJR->( NJR_MSGNFS ))
				//cMsgNF        += NJR->( NJR_MSGNFS )
				cMsgNFAux   := NJR->NJR_MSGNFS
			EndIf
			cTpFrete:= NJR->NJR_TPFRET  // Vai pegar o Tipo de frete do contrato do ultimo item do njm
			cMoeda   := NJR->NJR_MOEDA
			cTxMoeda := NJR->NJR_TXMOED
		EndIf

		//-- Emerson Ajustando a mensagem da NF                                                                 --//
		//-- Se existe Mensagem de NF. no romaneio considera o romaneio, senão Considera do Ctrato.     --//
		IF ! Empty( NJM->NJM_MSGNFS )
			cMsgNF  += Alltrim( NJM->NJM_MSGNFS )
		Else
			cMsgNF   += Alltrim( cMsgNFAux )
		EndIF  

		If QryNJMItens->( NJM_TIPMOV ) = "2"
			nQuant      := 0
		EndIf

		If QryNJMItens->( NJM_TIPO ) $ "7|9" .And. cTipo $ "N|D"
			If nQuant <> 0
				If SF4->( F4_PODER3 ) $ "DR"

					aSelNfs := SelNfsTer( QryNJMItens->NJM_CODCTR, QryNJMItens->NJM_QTDFIS, cProduto, cLoteCtl )

					If Len( aSelNfs ) <= 0 .And. lNFOrigem
						Help( , , STR0015, , STR0024, 1, 0 ) //"AJUDA"###"E obrigatoria a selecao dos documentos de Origem!"
						Return( .f. )
					EndIf

					If lNFOrigem
						For nX := 1 to Len( aSelNfs )

							cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )
							nQuant      := aSelNfs[ nX, COL_DISTRIB ]
							nPreco      := aSelNfs[ nX, COL_VUNIT   ]
							nTotal      := aSelNfs[ nX, COL_VDISTR  ]
							cNfOri      := aSelNfs[ nX, COL_DOC ]
							cSeriOri    := aSelNfs[ nX, COL_SERIE ]
							cItemOri    := aSelNfs[ nX, COL_ITEM ]
							cIdentB6    := aSelNfs[ nX, COL_IDENTB6 ]

							aLinha := {}
							If cPaisLoc == "PAR" //Paraguai
								aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
								aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
							EndIf
							aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
							aAdd( aLinha, { "D1_COD"           , cProduto           , Nil } )
							aAdd( aLinha, { "D1_QUANT"      , nQuant            , Nil } )
							aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
							aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
							aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
							aAdd( aLinha, { "D1_TES"           , cTes               , Nil } )
							aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
							aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
							aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
							aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
							aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
							aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
							aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
							aAdd( aLinha, { "D1_NFORI"      , cNfOri            , Nil } )
							aAdd( aLinha, { "D1_SERIORI"    , cSeriOri          , Nil } )
							aAdd( aLinha, { "D1_ITEMORI"    , cItemOri          , Nil } )
							aAdd( aLinha, { "D1_IDENTB6"    , cIdentB6          , Nil } )
							aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl          , Nil } )
							aAdd( aItens, aLinha )

							nItens++

						Next nX
					Else
						cTipo       := "N"
						cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )

						aLinha := {}
						If cPaisLoc == "PAR" //Paraguai
							aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
							aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
						EndIf

						aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
						aAdd( aLinha, { "D1_COD"        , cProduto          , Nil } )
						aAdd( aLinha, { "D1_QUANT"      , nQuant            , Nil } )
						aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
						aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
						aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
						aAdd( aLinha, { "D1_TES"        , cTes              , Nil } )
						aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
						aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
						aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
						aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
						aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
						aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
						aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
						aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl          , Nil } )
						aAdd( aItens, aLinha )

						nItens++
					EndIf
				Else
					//Não controla poder em terceiros
					aSelNfs := SelNfsDev( NJM->( NJM_CODCTR ), NJM->( NJM_QTDFIS ), cProduto, cLoteCtl )

					If Len( aSelNfs ) <= 0 .And. lNFOrigem
						Help( , , STR0015, , STR0024, 1, 0 ) //"AJUDA"###"E obrigatoria a selecao dos documentos de Origem!"
						Return( .f. )
					EndIf

					If lNFOrigem

						For nX := 1 to Len( aSelNfs )

							cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )
							nQuant      := aSelNfs[ nX, COL_DISTRIB ]
							nPreco      := aSelNfs[ nX, COL_VUNIT   ]
							nTotal      := aSelNfs[ nX, COL_VDISTR  ]
							cNfOri      := aSelNfs[ nX, COL_DOC ]
							cSeriOri    := aSelNfs[ nX, COL_SERIE ]
							cItemOri    := aSelNfs[ nX, COL_ITEM ]

							aLinha := {}
							If cPaisLoc == "PAR" //Paraguai
								aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
								aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
							EndIf

							aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
							aAdd( aLinha, { "D1_COD"        , cProduto          , Nil } )
							aAdd( aLinha, { "D1_QUANT"      , nQuant            , Nil } )
							aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
							aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
							aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
							aAdd( aLinha, { "D1_TES"        , cTes              , Nil } )
							aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
							aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
							aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
							aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
							aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
							aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
							aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
							aAdd( aLinha, { "D1_NFORI"      , cNfOri            , Nil } )
							aAdd( aLinha, { "D1_SERIORI"    , cSeriOri          , Nil } )
							aAdd( aLinha, { "D1_ITEMORI"    , cItemOri          , Nil } )
							aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl          , Nil } )
							aAdd( aItens, aLinha )

							nItens++

						Next nX
					Else
						cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )

						cTipo       := "N"

						aLinha := {}
						If cPaisLoc == "PAR" //Paraguai
							aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
							aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
						EndIf

						aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
						aAdd( aLinha, { "D1_COD"        , cProduto          , Nil } )
						aAdd( aLinha, { "D1_QUANT"      , nQuant            , Nil } )
						aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
						aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
						aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
						aAdd( aLinha, { "D1_TES"        , cTes              , Nil } )
						aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
						aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
						aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
						aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
						aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
						aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
						aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
						aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl          , Nil } )
						aAdd( aItens, aLinha )

						nItens++
					EndIf
				EndIf       
			Else // Senão, se nQuant = 0

				aSelNfs := SelNfsDVl( NJM->( NJM_CODCTR ), NJM->( NJM_VLRTOT ), cProduto, cLoteCtl )

				If Len( aSelNfs ) <= 0 .And. lNFOrigem
					Help( , , STR0015, , STR0024, 1, 0 ) //"AJUDA"###"E obrigatoria a selecao dos documentos de Origem!"
					Return( .f. )
				EndIf

				nQuant  := 1

				If lNFOrigem
					For nX := 1 to Len( aSelNfs )
						cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )

						nPreco      := aSelNfs[ nX, COL_VDISTR   ]
						nTotal      := aSelNfs[ nX, COL_VDISTR  ]
						cNfOri      := aSelNfs[ nX, COL_DOC ]
						cSeriOri    := aSelNfs[ nX, COL_SERIE ]
						cItemOri    := aSelNfs[ nX, COL_ITEM ]

						aLinha := {}
						If cPaisLoc == "PAR" //Paraguai
							aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
							aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
						EndIf

						aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
						aAdd( aLinha, { "D1_COD"        , cProduto          , Nil } )
						aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
						aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
						aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
						aAdd( aLinha, { "D1_TES"        , cTes              , Nil } )
						aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
						aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
						aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
						aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
						aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
						aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
						aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
						aAdd( aLinha, { "D1_NFORI"      , cNfOri            , Nil } )
						aAdd( aLinha, { "D1_SERIORI"    , cSeriOri          , Nil } )
						aAdd( aLinha, { "D1_ITEMORI"    , cItemOri          , Nil } )
						aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl          , Nil } )
						aAdd( aItens, aLinha )

						nItens++

					Next nX
				Else
					cTipo       := "N"
					cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )
					aLinha := {}
					If cPaisLoc == "PAR" //Paraguai
						aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
						aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
					EndIf
					aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
					aAdd( aLinha, { "D1_COD"        , cProduto          , Nil } )
					aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
					aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
					aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
					aAdd( aLinha, { "D1_TES"        , cTes              , Nil } )
					aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
					aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
					aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
					aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
					aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
					aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
					aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
					aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl          , Nil } )
					aAdd( aItens, aLinha )

					nItens++
				EndIf
			Endif

			If NJM->( NJM_TIPO ) $ "7" .And. !Empty(cNfOri)

				SD2->( dbSetOrder( 3 ) )
				SD2->( dbSeek( xFilial( "SD2" ) + cNfOri + cSeriOri + cFornecedor + cLoja + cProduto + cItemOri) )

				If SD2-> ( D2_TIPO ) = "N"
					cTipo = "B"
				EndIf
			EndIf
		ElseIf cTipo $ "C"
			//Chama rotina de complemento
			aSelNfs := SelNfsCmp( NJM->( NJM_CODCTR ),Nil,cLoteCtl  )

			If Len( aSelNfs ) <= 0 .And. lNFOrigem
				Help( , , STR0015, , STR0024, 1, 0 ) //"AJUDA"###"E obrigatoria a selecao dos documentos de Origem!"
				Return( .f. )
			EndIf

			IF lNFOrigem
				For nX := 1 to Len( aSelNfs )

					cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )
					nQuant      := aSelNfs[ nX, COL_DISTRIB ]
					nPreco      := aSelNfs[ nX, COL_VUNIT   ]
					nTotal      := aSelNfs[ nX, COL_VDISTR  ]
					cNfOri      := aSelNfs[ nX, COL_DOC ]
					cSeriOri    := aSelNfs[ nX, COL_SERIE ]
					cItemOri    := aSelNfs[ nX, COL_ITEM ]

					aLinha := {}
					If cPaisLoc == "PAR" //Paraguai
						aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
						aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
					EndIf
					aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
					aAdd( aLinha, { "D1_COD"             , cProduto         , Nil } )
					aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
					aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
					aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
					aAdd( aLinha, { "D1_TES"            , cTes              , Nil } )
					aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
					aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
					aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
					aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
					aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
					aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
					aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
					aAdd( aLinha, { "D1_NFORI"      , cNfOri            , Nil } )
					aAdd( aLinha, { "D1_SERIORI"    , cSeriOri          , Nil } )
					aAdd( aLinha, { "D1_ITEMORI"    , cItemOri          , Nil } )
					aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl          , Nil } )
					aAdd( aItens, aLinha )

					nItens++

				Next nX
			Else
				aLinha := {}
				If cPaisLoc == "PAR" //Paraguai
					aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
					aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
				EndIf

				aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
				aAdd( aLinha, { "D1_COD"        , cProduto          , Nil } )
				aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
				aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
				aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
				aAdd( aLinha, { "D1_TES"        , cTes              , Nil } )
				aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
				aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
				aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
				aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
				aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
				aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
				aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
				aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl          , Nil } )
				aAdd( aItens, aLinha )

				nItens++
			EndIf
		Else
			cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )

			aLinha := {}
			aAdd( aLinha, { "D1_ITEM"       , cItemSeq      , Nil } )
			aAdd( aLinha, { "D1_COD"        , cProduto      , Nil } )
			If cTipo $ "N|B"
				aAdd( aLinha, { "D1_QUANT"  , nQuant        , Nil } )
				aAdd( aLinha, { "D1_VUNIT"  , nPreco        , Nil } )
			EndIf
			aAdd( aLinha, { "D1_TOTAL"      , nTotal        , Nil } )
			aAdd( aLinha, { "D1_LOCAL"      , cLocal        , Nil } )
			aAdd( aLinha, { "D1_TES"        , cTes          , Nil } )
			aAdd( aLinha, { "D1_CTROG"      , cCodCtr       , Nil } )
			aAdd( aLinha, { "D1_CODSAF"     , cCodSaf       , Nil } )
			aAdd( aLinha, { "D1_CODROM"     , cCodRom       , Nil } )
			aAdd( aLinha, { "D1_ITEROM"     , cIteRom       , Nil } )
			aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum       , Nil } )
			aAdd( aLinha, { "D1_NFPSER"     , cNFPSer       , Nil } )
			aAdd( aLinha, { "D1_PLACA"      , cPlaca        , Nil } )
			aAdd( aLinha, { "D1_LOTECTL"    , cLoteCtl      , Nil } )
			If cPaisLoc == "PAR" //Paraguai
				aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
				aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
			EndIf


			aAdd( aItens, aLinha )

			nItens++

			//Produto Adicional
			NJV->( dbSetOrder( 1 ) )
			If NJV->( dbSeek( xFilial( "NJV" ) + cProduto ) )

				If _cInDap == "1" .And. dVcntDAP >= dEmissao .And. !Empty(NJV->( NJV_CODSPD )) .And. NJM->( NJM_TIPO ) $ "5"

					cProduto    := NJV->( NJV_CODSPD )
					nPreco      := NJV->( NJV_VALOR )
					nTotal      := Round( ( nQuant * nPreco ), TamSX3( "D1_VUNIT" )[2] )
					_cITVDAP    := "1"
					cItemSeq    := StrZero( nItens, TamSX3( "D1_ITEM" )[1] )

					aLinha := {}
					If cPaisLoc == "PAR" //Paraguai
						aAdd( aLinha, { "D1_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
						aAdd( aLinha, { "D1_CF"         , Posicione('SF4',1,xFilial('SF4')+cTes,'F4_CF'), Nil } )
					EndIf

					aAdd( aLinha, { "D1_ITEM"       , cItemSeq          , Nil } )
					aAdd( aLinha, { "D1_COD"        , cProduto          , Nil } )
					aAdd( aLinha, { "D1_QUANT"      , nQuant            , Nil } )
					aAdd( aLinha, { "D1_VUNIT"      , nPreco            , Nil } )
					aAdd( aLinha, { "D1_TOTAL"      , nTotal            , Nil } )
					aAdd( aLinha, { "D1_LOCAL"      , cLocal            , Nil } )
					aAdd( aLinha, { "D1_TES"        , cTes              , Nil } )
					aAdd( aLinha, { "D1_CTROG"      , cCodCtr           , Nil } )
					aAdd( aLinha, { "D1_CODSAF"     , cCodSaf           , Nil } )
					aAdd( aLinha, { "D1_CODROM"     , cCodRom           , Nil } )
					aAdd( aLinha, { "D1_ITEROM"     , cIteRom           , Nil } )
					aAdd( aLinha, { "D1_NFPNUM"     , cNFPNum           , Nil } )
					aAdd( aLinha, { "D1_NFPSER"     , cNFPSer           , Nil } )
					aAdd( aLinha, { "D1_PLACA"      , cPlaca            , Nil } )
					aAdd( aLinha, { "D1_CLVL"       , cClVl             , Nil } )
					aAdd( aItens, aLinha )

					nItens++
				EndIf
			Endif
		EndIf

		nPSLiq  += (NJJ->( NJJ_PSLIQU ) * QryNJMItens->( NJM_PERDIV ) / 100)
		nPSubt  += (NJJ->( NJJ_PSSUBT ) * QryNJMItens->( NJM_PERDIV ) / 100)

		QryNJMItens->( dbSkip() )
	EndDo

	QryNJMItens->( dbCloseArea() )

	If ! Len(cSerie) = TamSx3('F1_SERIE')[1]
		cSerie := PadR(Alltrim(cSerie),TamSx3('F1_SERIE')[1] )
	EndIf   

	aAdd( aCab, { "F1_TIPO"     , cTipo         } )
	aAdd( aCab, { "F1_FORMUL"   , cFormulario   } )
	aAdd( aCab, { "F1_SERIE"    , cSerie        } )
	aAdd( aCab, { "F1_DOC"      , cNumero       } )
	aAdd( aCab, { "F1_EMISSAO"  , dEmissao      } )
	aAdd( aCab, { "F1_FORNECE"  , cFornecedor   } )
	aAdd( aCab, { "F1_LOJA"     , cLoja         } )
	aAdd( aCab, { "F1_ESPECIE"  , cEspecie      } )
	aAdd( aCab, { "F1_COND"     , NJM->( NJM_CONDPG ) } )
	aAdd( aCab, { "F1_UF"       , cUf           } )

	If .Not. Empty( cChvNFe )
		aAdd( aCab, { "F1_CHVNFE"   , cChvNFe       } )
	EndIf

	// Codigo do Movimento Fiscal
	aAdd( aCab, { "F1_CODROM"   , cCodDocF1 } )

	// Especie e Mensagem da Nota
	If !Empty(  cEsp1 )
		aAdd( aCab, { "F1_ESPECI1"  , cEsp1  } )
	EndIf

	//-- Tratamento para Levar para a Mensagem da Nf a mensagem de que a NF de Entrada referes-se a NF de transito

	/* Tirado pq como tem-se uma formula q já gera essa informação(pq precisa sair tbem no livro fiscal) se deixar aqui sai duplicado no danfe
	IF Len(Alltrim(cDocTranSe)) > 0
	cMsgNF := Alltrim( cMsgNF ) += " Ref.Nf.Transp: " + cDocTranNr + '-' + cDocTranSe
	EndIF
	*/

	If .Not. Empty( cMsgNF )
		aAdd( aCab, { "F1_MENNOTA"  , OemToansi( AllTrim(cMsgNF) ) } )
	EndIf

	// Peso Liquido 
	If nPSLiq > 0
		aAdd( aCab, { "F1_PLIQUI"       , nPSLiq        } )
	EndIf

	// Peso Bruto
	If nPSubt > 0
		aAdd( aCab, { "F1_PBRUTO"       , nPSubt        } )
	EndIf

	// Placa    
	If .Not. Empty( cPlaca )
		aAdd( aCab, { "F1_PLACA"        , cPlaca        } )
	EndIf

	// Transportadora
	If .Not. Empty( cCodTra )
		aAdd( aCab, { "F1_TRANSP"       , cCodTra       } )
	EndiF

	//-- Emerson Implementação para tratar Vr. de Frete,Seguto,Outras despesas. --//
	IF nFrete > 0
		cTpFrete := IF( !Empty(NJJ->NJJ_TPFRET), NJJ->NJJ_TPFRET, cTpFrete )

		aAdd( aCab, {"F1_TPFRETE"   , cTpFrete      , Nil } )
		aAdd( aCab, {"F1_FRETE"     , nFrete        , Nil } )
	Else
		aAdd( aCab, {"F1_TPFRETE"   , cTpFrete      , Nil } )
	EndIF

	if nSeguro > 0
		aAdd( aCab, {"F1_SEGURO"    , nSeguro       , Nil } )
	EndIF
	IF nDespesa > 0
		aAdd( aCab, {"F1_DESPESA"   , nDespesa      , Nil } )
	EndIF

	If cPaisLoc == "PAR" //Paraguai
		aAdd( aCab,  {"F1_NATUREZ"   ,Space(TamSx3("F1_NATUREZ")[2])                              ,NIL})
		aAdd( aCab,  {"F1_DTDIGIT"   ,dDataBase                                                   ,NIL})
		aAdd( aCab,  {"F1_MOEDA"     ,cMoeda                                                      ,NIL})
		aAdd( aCab,  {"F1_TXMOEDA"   ,IIf(cMoeda=1, 1,cTxMoeda)                                   ,NIL})
		aAdd( aCab,  {"F1_TIPODOC"   ,"60"                                                        ,NIL})
		aAdd( aCab,  {"F1_EST"       ,Posicione("SA2",1,xFilial("SA2")+cFornecedor+cLoja,"A2_EST"),NIL})
	EndIf

	//----------------------------------------------------------------------------//

	If Len( aCab ) > 0 .And. Len( aItens ) > 0
		// Ponto de entrada inserido para controlar dados especificos do cliente 22/12/2015
		// Antes de Chamar a Mata103
		If ExistBlock("OGX009NF")
			aRetPe := ExecBlock("OGX009NF",.F.,.F.,{aCab,aItens})
			If ValType(aRetPe) == "A" .And. Len(aRetPe) == 2 .And. ValType(aRetPe[1]) == "A" .And. ValType(aRetPe[2]) == "A"
				aCab    := aClone(aRetPe[1])
				aItens  := aClone(aRetPe[2])
			EndIf
			/* Exemplo do PE
			#include 'protheus.ch'
			#include 'parmtype.ch'

			User Function OGX009NF()
			Local aCab      := aClone(PARAMIXB[1])
			Local aItens    := aClone(PARAMIXB[2])
			Local aRet := {} //Customizações do usuário

			Local nPMenNf   :=  aSCAN(aCab, {|aCab| aCab[1] == "F1_MENNOTA" })

			IF nPMenNf > 0 // Ja stá no array
			aCab[nPmenNf,1] += 'Mensagem do PE OGX009NF'  // 
			Else // Ainda n. se encontra no Array Adicionar
			aAdd( aCab, { "F1_MENNOTA"  , 'Mensagem do PE OGX009NF' } )
			EndIF

			aRet := {aCab,aItens}

			Return aRet
			*/
		EndIf
		aCab    := FWVetByDic(aCab, 'SF1')
		aItens := FWVetByDic(aItens, 'SD1',.T.)

		/* Necessitamos solicitar o modulo pois alguns campos como LOTE e DTLOTE
		não estao setados para trabalhar com o SIGAAGR */
		cModulo := "COM"
		nModulo := 2

		If cPaisLoc == "PAR"
			If NJM->NJM_TIPO $ "3|5|7"
				// Executa a rotina automatica para geracao do Remito de Entrada... 
				MSExecAuto({|x,y| Mata102N(x,y)},aCab,aItens)
			ElseIf NJM->NJM_TIPO == "9" //Mata462dn
				// Executa a rotina automatica para geracao do Remito de Entrada...
				If NJM->NJM_TPFORM == "1"
					MSExecAuto( { | x, y, z | LocxNf( x, y, z ) }, 51, aCab, aItens, 3 )
				Else
					MSExecAuto( { | x, y, z | LocxNf( x, y, z ) }, 53, aCab, aItens, 3 )
				EndIf
			EndIf

		Else
			MSExecAuto( { | x, y, z | Mata103( x, y, z ) }, aCab, aItens, 3 )
		EndIf

		//Retornando o modulo do SIGAAGR
		cModulo := cModAtu
		nModulo := nModAtu

		If lMsErroAuto
			MostraErro()
			RestArea( aAreaAtu )
			Return( .f. )
		Else
			If cPaisLoc == "PAR"
				dbSelectArea("SF1")
				dbSetOrder(1)
				dbSeek(xFilial("SF1")+cNumero+cSerie+cFornecedor+cLoja+cTipo)
				//dbSeek(xFilial("SF1")+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO)
				If Reclock("NJJ",.F.)
					NJJ->NJJ_DOCSER := SF1->F1_SERIE
					NJJ->NJJ_DOCNUM := SF1->F1_DOC
					NJJ->NJJ_DOCEMI := SF1->F1_EMISSAO
					NJJ->NJJ_DOCESP := SF1->F1_ESPECIE
					NJJ->NJJ_STAFIS := "2"
					NJJ->(MsUnLock()) 
				EndIf

				If Reclock("NJM",.F.)
					NJM->NJM_DOCSER := SF1->F1_SERIE
					NJM->NJM_DOCNUM := SF1->F1_DOC
					NJM->NJM_DOCEMI := SF1->F1_EMISSAO
					NJM->NJM_DOCESP := SF1->F1_ESPECIE
					NJM->NJM_CHVNFE := SF1->F1_CHVNFE
					NJM->NJM_STAFIS := "2"
					NJM->NJM_DTRANS := dDatabase
					NJM->(MsUnLock()) 
				EndIf
			EndIf
		EndIf
	Else
		RestArea( aAreaAtu )
		Return( .f. )
	EndIf

	RestArea( aAreaAtu )
Return( .t. )

/** {Protheus.doc} SelNfsDev
Função auxiliar para seleção de documentos de origem para amarracao na NF de devolução.

@param: Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGX009
*/
Static Function SelNfsDev( cCodCtr, nQtdDev, cProduto, cLoteCtl )
	Local aRetorno      := {}
	Local aAreaAtu      := GetArea()
	Local oSize         := Nil
	Local oDlg          := Nil
	Local oPnUm         := Nil
	Local oPnDois       := Nil
	Local oFont         := Nil
	Local oStO          := LoadBitmap( GetResources(), "unchecked_15" )
	Local oStX          := LoadBitmap( GetResources(), "checked_15" )
	Local aButtons      := {}
	Local aAux          := {}
	Local nOpcao        := 0
	Local nY            := 0
	Local nQtdSla       := 0
	Local cQueryFix     := ""
	Local nSaldo        := 0

	Private oBrowse     := Nil
	Private oSay        := Nil
	Private nQtdAdl     := nQtdDev
	Private nQtdSel     := 0
	Private cAliasNNC   := ''

	aAdd( aButtons, { "", {|| EditQtd() }, OemToAnsi( "Editar" ) } )

	BeginSql Alias "Qry1"
	Select
	SD2.D2_DOC,
	SD2.D2_SERIE,
	SD2.D2_EMISSAO,
	SD2.D2_ITEM,
	SD2.D2_QUANT,
	SD2.D2_PRCVEN,
	SD2.D2_TOTAL,
	SD2.D2_CODROM,
	SD2.D2_ITEROM, 
	( SD2.D2_QUANT - SD2.D2_QTDEDEV ) as D2_SALDO,
	SD2.D2_IDENTB6,
	SD2.D2_LOTECTL
	From
	%Table:SD2% SD2
	Where
	SD2.D2_FILIAL  = %xFilial:SD2% And
	SD2.D2_CTROG   = %exp:cCodCtr% And
	SD2.D2_COD     = %exp:cProduto% AND
	( SD2.D2_QUANT - SD2.D2_QTDEDEV ) > 0 And
	SD2.D2_LOTECTL = %exp:cLoteCtl% AND
	SD2.%NotDel%
	Order By
	SD2.D2_EMISSAO,
	SD2.D2_SERIE,
	SD2.D2_DOC
	EndSql
	Qry1->( dbGoTop() )
	If Qry1->( Eof() )
		Qry1->( dbCloseArea() )
		RestArea( aAreaAtu )
		lNFOrigem := .F.
		Return( aRetorno )
	EndIf

	While .Not. Qry1->( Eof() )

		cAliasNNC := GetNextAlias() 
		cQueryFix := " SELECT SUM( NNC_QTDFIX ) QTDFIX"
		cQueryFix +=   " FROM " + RetSqlName('NNC')+ " NNC "
		cQueryFix +=  " WHERE NNC.D_E_L_E_T_  = '' "
		cQueryFix +=    " AND NNC.NNC_CODCTR  = '" + cCodCtr  + "' "
		cQueryFix +=    " AND NNC.NNC_CODROM  = '" + Qry1->( D2_CODROM )  + "' "
		cQueryFix +=    " AND NNC.NNC_ITEROM  = '" + Qry1->( D2_ITEROM )  + "' "
		cQueryFix := ChangeQuery(cQueryFix)
		If select("cAliasNNC") <> 0
			cAliasNNC->( dbCloseArea() )
		EndIf
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryFix),cAliasNNC,.T.,.T.)

		DbSelectArea( cAliasNNC )  
		(cAliasNNC)->( dbGoTop() )

		//Valor da fixação
		nQtdFix := (cAliasNNC)->QTDFIX

		aAdd( aAux, Array( COL_COUNT ) )
		aAux[ Len( aAux ), COL_MARK     ] := "0"
		aAux[ Len( aAux ), COL_DOC      ] := Qry1->( D2_DOC   )
		aAux[ Len( aAux ), COL_SERIE    ] := Qry1->( D2_SERIE )
		aAux[ Len( aAux ), COL_EMISSAO  ] := DTOC( STOD( Qry1->( D2_EMISSAO ) ) )
		aAux[ Len( aAux ), COL_ITEM     ] := Qry1->( D2_ITEM  )
		aAux[ Len( aAux ), COL_QUANT    ] := Qry1->( D2_QUANT )
		aAux[ Len( aAux ), COL_QTDFIX   ] := nQtdFix
		aAux[ Len( aAux ), COL_VUNIT    ] := Qry1->( D2_PRCVEN )
		aAux[ Len( aAux ), COL_VTOTAL   ] := Qry1->( D2_TOTAL )
		aAux[ Len( aAux ), COL_SALDO    ] := Qry1->( D2_SALDO ) - nQtdFix
		aAux[ Len( aAux ), COL_DISTRIB  ] := 0
		aAux[ Len( aAux ), COL_VDISTR   ] := 0
		aAux[ Len( aAux ), COL_IDENTB6  ] := Qry1->( D2_IDENTB6 )
		aAux[ Len( aAux ), COL_LOTECTL  ] := Qry1->( D2_LOTECTL )

		If nQtdAdl > 0
			//Se q qtd de devolucao for maior que saldo E se a qtd da nota for maior que a fixacao
			If nQtdAdl >= Qry1->( D2_SALDO ) .And. Qry1->( D2_QUANT ) > nQtdFix
				aAux[ Len( aAux ), COL_MARK     ] := "1"
				aAux[ Len( aAux ), COL_DISTRIB  ] := aAux[ Len( aAux ), COL_SALDO ]
				nQtdAdl -= aAux[ Len( aAux ), COL_SALDO ]
				nQtdSel += aAux[ Len( aAux ), COL_SALDO ]
			ElseIf Qry1->( D2_QUANT ) > nQtdFix
				aAux[ Len( aAux ), COL_MARK     ] := "1"
				aAux[ Len( aAux ), COL_DISTRIB  ] := nQtdAdl
				nQtdSel += nQtdAdl
				nQtdAdl := 0
			EndIf

			//aAux[ Len( aAux ), COL_VDISTR   ] := Round( aAux[ Len( aAux ), COL_DISTRIB ] * aAux[ Len( aAux ), COL_VUNIT ], TamSX3( "D1_TOTAL" )[2] ) 
			aAux[ Len( aAux ), COL_VDISTR   ] := A410Arred( aAux[ Len( aAux ), COL_DISTRIB ] * aAux[ Len( aAux ), COL_VUNIT ], "C6_VALOR" )
		EndIf
		aAux[ Len( aAux ), COL_VAZIO ] := ""

		Qry1->( dbSkip() )
	EndDo
	Qry1->( dbCloseArea() )

	oSize := FwDefSize():New()
	oSize:AddObject( "P1", 100, 80, .t., .t., .t. )
	oSize:AddObject( "P2", 100, 20, .t., .t., .t. )
	oSize:lProp     := .t.
	oSize:aMargins  := { 3, 3, 3, 3 }
	oSize:Process()

	oDlg := TDialog():New( oSize:aWindSize[ 1 ], oSize:aWindSize[ 2 ], oSize:aWindSize[ 3 ], oSize:aWindSize[ 4 ], "Seleção de Romaneios para Complementar",,,,,CLR_BLACK,CLR_WHITE,,,.t.)

	oPnUm       := tPanel():New( oSize:GetDimension( "P1", "LININI" ), oSize:GetDimension( "P1", "COLINI" ), "", oDlg,,,,CLR_BLACK,CLR_WHITE,oSize:GetDimension( "P1", "XSIZE" ),oSize:GetDimension( "P1", "YSIZE" ) )
	oPnDois := tPanel():New( oSize:GetDimension( "P2", "LININI" ), oSize:GetDimension( "P2", "COLINI" ), "", oDlg,,,,CLR_BLACK,CLR_WHITE,oSize:GetDimension( "P2", "XSIZE" ),oSize:GetDimension( "P2", "YSIZE" ) )

	oBrowse := TCBrowse():New( 01, 01, 260, 156, , , , oPnUm, , , , , , , , , , , , .f., ,.t., , .f. )

	oBrowse:AddColumn( TCColumn():New( ""               , { || IIf( aAux[oBrowse:nAt, COL_MARK                  ] == "1", oStX, oStO ) }        ,,,,"CENTER"    , 040,.t.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Serie"          , { || aAux[ oBrowse:nAt, COL_SERIE                     ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Numero"         , { || aAux[ oBrowse:nAt, COL_DOC                       ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Emissao"        , { || aAux[ oBrowse:nAt, COL_EMISSAO                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Item"           , { || aAux[ oBrowse:nAt, COL_ITEM                      ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Ident"          , { || aAux[ oBrowse:nAt, COL_IDENTB6                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Lote"           , { || aAux[ oBrowse:nAt, COL_LOTECTL                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Quantidade"     , { || Transform( aAux[ oBrowse:nAt, COL_QUANT          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Qtd. Fixada"    , { || Transform( aAux[ oBrowse:nAt, COL_QTDFIX         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Unit."     , { || Transform( aAux[ oBrowse:nAt, COL_VUNIT          ], "@E 9,999,999.999999" ) }    ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Total"     , { || Transform( aAux[ oBrowse:nAt, COL_VTOTAL         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Saldo"          , { || Transform( aAux[ oBrowse:nAt, COL_SALDO          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Distribuido"    , { || Transform( aAux[ oBrowse:nAt, COL_DISTRIB        ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Valor Distr."   , { || Transform( aAux[ oBrowse:nAt, COL_VDISTR         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( " "              , { || aAux[ oBrowse:nAt, COL_VAZIO                     ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:SetArray( aAux )
	oBrowse:Align       := CONTROL_ALIGN_ALLCLIENT
	oBrowse:bLDblClick  := {|| MarcaUm( aAux, oBrowse:nAt, nQtdDev ) }

	oFont   := TFont():New( "Courier new", , -16, .t. )
	oSay    := TSay():New( 01, 01, {|| RetTexto( aAux, nQtdDev ) }, oPnDois, , oFont, , , , .t., CLR_RED, CLR_WHITE, 200, 20 )
	oSay:Align := CONTROL_ALIGN_ALLCLIENT

	oDlg:Activate( , , , .t., {|| nQtdDev = nQtdSel }, , { || EnchoiceBar( oDlg, {|| nOpcao := 1, oDlg:End() },{|| nOpcao := 0, oDlg:End() },, @aButtons ) } )

	If nOpcao = 1       
		For nY := 1 to Len( aAux )          
			If aAux[ nY, COL_MARK ] = "1"               
				aAdd( aRetorno, aAux[ nY ] )                
			EndIf
		Next nY     
	EndIf

	RestArea( aAreaAtu )
Return( aRetorno )

/** {Protheus.doc} SelNfsTer
Função auxiliar para seleção de documentos de origem para amarracao na NF de devolução.

@param:     Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGX009
*/
Static Function SelNfsTer( cCodCtr, nQtdDev, cProduto, cLoteCtl)
	Local aRetorno      := {}
	Local aAreaAtu      := GetArea()
	Local oSize         := Nil
	Local oDlg          := Nil
	Local oPnUm         := Nil
	Local oPnDois       := Nil
	Local oFont         := Nil
	Local oStO          := LoadBitmap( GetResources(), "unchecked_15" )
	Local oStX          := LoadBitmap( GetResources(), "checked_15" )
	Local aButtons      := {}
	Local aAux          := {}
	Local nOpcao        := 0
	Local nY            := 0
	Local nQtdSla       := 0
	Local cTitulo       :=''
	Local cQueryFix     := ""

	Private oBrowse     := Nil
	Private oSay        := Nil
	Private nQtdAdl     := nQtdDev
	Private nQtdSel     := 0
	Private cAliasNNC   := ''

	cTitulo:= ''
	cTitulo+= "Selecione as Nfs. de origem Para o Item, Ref. ao Contrato: " + cCodCtr

	aAdd( aButtons, { "", {|| EditQtd() }, OemToAnsi( "Editar" ) } )

	BeginSql Alias "Qry1"
	Select
	SD2.D2_DOC,
	SD2.D2_SERIE,
	SD2.D2_EMISSAO,
	SD2.D2_ITEM,
	SD2.D2_QUANT,
	SD2.D2_PRCVEN,
	SD2.D2_TOTAL,
	SD2.D2_CODROM,
	SD2.D2_ITEROM,
	( SD2.D2_QUANT - SD2.D2_QTDEDEV ) as D2_SALDO,
	SD2.D2_IDENTB6,
	SB6.B6_SALDO,
	SD2.D2_LOTECTL
	From
	%Table:SD2% SD2, %Table:SB6% SB6
	Where
	SD2.D2_FILIAL  = %xFilial:SD2% And
	SD2.D2_CTROG   = %exp:cCodCtr% And
	SD2.D2_COD     = %exp:cProduto% AND
	( SD2.D2_QUANT - SD2.D2_QTDEDEV ) > 0 And
	SD2.D2_LOTECTL = %exp:cLoteCtl% AND
	SD2.%NotDel% And
	SB6.B6_FILIAL  = SD2.D2_FILIAL And
	SB6.B6_IDENT   = SD2.D2_IDENTB6 And
	SB6.%NotDel% And
	SB6.B6_SALDO   > 0
	Order By
	SD2.D2_EMISSAO,
	SD2.D2_SERIE,
	SD2.D2_DOC
	EndSql
	Qry1->( dbGoTop() )
	If Qry1->( Eof() )
		Qry1->( dbCloseArea() )
		RestArea( aAreaAtu )
		lNFOrigem := .F.
		Return( aRetorno )
	EndIf

	While .Not. Qry1->( Eof() )

		cAliasNNC := GetNextAlias() 
		cQueryFix := " SELECT SUM( NNC_QTDFIX ) QTDFIX"
		cQueryFix +=   " FROM " + RetSqlName('NNC')+ " NNC "
		cQueryFix +=  " WHERE NNC.D_E_L_E_T_  = '' "
		cQueryFix +=    " AND NNC.NNC_CODCTR  = '" + cCodCtr  + "' "
		cQueryFix +=    " AND NNC.NNC_CODROM  = '" + Qry1->( D2_CODROM )  + "' "
		cQueryFix +=    " AND NNC.NNC_ITEROM  = '" + Qry1->( D2_ITEROM )  + "' "
		cQueryFix := ChangeQuery(cQueryFix)
		If select("cAliasNNC") <> 0
			cAliasNNC->( dbCloseArea() )
		EndIf
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryFix),cAliasNNC,.T.,.T.)

		DbSelectArea( cAliasNNC )  
		(cAliasNNC)->( dbGoTop() )

		//Valor da Fixação
		nQtdFix := (cAliasNNC)->QTDFIX

		aAdd( aAux, Array( COL_COUNT ) )
		aAux[ Len( aAux ), COL_MARK     ] := "0"
		aAux[ Len( aAux ), COL_DOC      ] := Qry1->( D2_DOC   )
		aAux[ Len( aAux ), COL_SERIE    ] := Qry1->( D2_SERIE )
		aAux[ Len( aAux ), COL_EMISSAO  ] := DTOC( STOD( Qry1->( D2_EMISSAO ) ) )
		aAux[ Len( aAux ), COL_ITEM     ] := Qry1->( D2_ITEM  )
		aAux[ Len( aAux ), COL_QUANT    ] := Qry1->( D2_QUANT )
		aAux[ Len( aAux ), COL_QTDFIX   ] := nQtdFix
		aAux[ Len( aAux ), COL_VUNIT    ] := Qry1->( D2_PRCVEN )
		aAux[ Len( aAux ), COL_VTOTAL   ] := Qry1->( D2_TOTAL )
		aAux[ Len( aAux ), COL_SALDO    ] := Qry1->( B6_SALDO ) - nQtdFix
		aAux[ Len( aAux ), COL_DISTRIB  ] := 0
		aAux[ Len( aAux ), COL_VDISTR   ] := 0
		aAux[ Len( aAux ), COL_IDENTB6  ] := Qry1->( D2_IDENTB6 )
		aAux[ Len( aAux ), COL_LOTECTL  ] := Qry1->( D2_LOTECTL )

		If nQtdAdl > 0
			//Se q qtd de devolucao for maior que saldo E se a qtd da nota for maior que a fixacao
			If nQtdAdl >= Qry1->( B6_SALDO )  .And. Qry1->( D2_QUANT ) > nQtdFix
				aAux[ Len( aAux ), COL_MARK     ] := "1"
				aAux[ Len( aAux ), COL_DISTRIB  ] := aAux[ Len( aAux ), COL_SALDO ]

				nQtdAdl -= aAux[ Len( aAux ), COL_SALDO ]
				nQtdSel += aAux[ Len( aAux ), COL_SALDO ]

				//Senao a qtd da nota for maior que a fixacao
			ElseIf Qry1->( D2_QUANT ) > nQtdFix
				aAux[ Len( aAux ), COL_MARK     ] := "1"
				aAux[ Len( aAux ), COL_DISTRIB  ] := nQtdAdl
				nQtdSel += nQtdAdl
				nQtdAdl := 0
			EndIf

			//aAux[ Len( aAux ), COL_VDISTR   ] := Round( aAux[ Len( aAux ), COL_DISTRIB ] * aAux[ Len( aAux ), COL_VUNIT ], TamSX3( "D1_TOTAL" )[2] ) 
			aAux[ Len( aAux ), COL_VDISTR   ] := A410Arred( aAux[ Len( aAux ), COL_DISTRIB ] * aAux[ Len( aAux ), COL_VUNIT ], "C6_VALOR" )
		EndIf
		aAux[ Len( aAux ), COL_VAZIO ] := ""

		Qry1->( dbSkip() )
	EndDo
	Qry1->( dbCloseArea() )

	oSize := FwDefSize():New()
	oSize:AddObject( "P1", 100, 80, .t., .t., .t. )
	oSize:AddObject( "P2", 100, 20, .t., .t., .t. )
	oSize:lProp     := .t.
	oSize:aMargins  := { 3, 3, 3, 3 }
	oSize:Process()

	oDlg := TDialog():New( oSize:aWindSize[ 1 ], oSize:aWindSize[ 2 ], oSize:aWindSize[ 3 ], oSize:aWindSize[ 4 ], cTitulo/*Titulo*/ ,,,,,CLR_BLACK,CLR_WHITE,,,.t.)

	oPnUm       := tPanel():New( oSize:GetDimension( "P1", "LININI" ), oSize:GetDimension( "P1", "COLINI" ), "", oDlg,,,,CLR_BLACK,CLR_WHITE,oSize:GetDimension( "P1", "XSIZE" ),oSize:GetDimension( "P1", "YSIZE" ) )
	oPnDois := tPanel():New( oSize:GetDimension( "P2", "LININI" ), oSize:GetDimension( "P2", "COLINI" ), "", oDlg,,,,CLR_BLACK,CLR_WHITE,oSize:GetDimension( "P2", "XSIZE" ),oSize:GetDimension( "P2", "YSIZE" ) )

	oBrowse := TCBrowse():New( 01, 01, 260, 156, , , , oPnUm, , , , , , , , , , , , .f., ,.t., , .f. )

	oBrowse:AddColumn( TCColumn():New( ""               , { || IIf( aAux[oBrowse:nAt, COL_MARK                  ] == "1", oStX, oStO ) }        ,,,,"CENTER"    , 040,.t.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Serie"          , { || aAux[ oBrowse:nAt, COL_SERIE                     ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Numero"         , { || aAux[ oBrowse:nAt, COL_DOC                       ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Emissao"        , { || aAux[ oBrowse:nAt, COL_EMISSAO                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Item"           , { || aAux[ oBrowse:nAt, COL_ITEM                      ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Ident"          , { || aAux[ oBrowse:nAt, COL_IDENTB6                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Lote"           , { || aAux[ oBrowse:nAt, COL_LOTECTL                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Quantidade"     , { || Transform( aAux[ oBrowse:nAt, COL_QUANT          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Qtd. Fixada"    , { || Transform( aAux[ oBrowse:nAt, COL_QTDFIX         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Unit."     , { || Transform( aAux[ oBrowse:nAt, COL_VUNIT          ], "@E 9,999,999.999999" ) }    ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Total"     , { || Transform( aAux[ oBrowse:nAt, COL_VTOTAL         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Saldo"          , { || Transform( aAux[ oBrowse:nAt, COL_SALDO          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Distribuido"    , { || Transform( aAux[ oBrowse:nAt, COL_DISTRIB        ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Valor Distr."   , { || Transform( aAux[ oBrowse:nAt, COL_VDISTR         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( " "              , { || aAux[ oBrowse:nAt, COL_VAZIO                     ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:SetArray( aAux )
	oBrowse:Align       := CONTROL_ALIGN_ALLCLIENT
	oBrowse:bLDblClick  := {|| MarcaUm( aAux, oBrowse:nAt, nQtdDev ) }

	oFont   := TFont():New( "Courier new", , -16, .t. )
	oSay    := TSay():New( 01, 01, {|| RetTexto( aAux, nQtdDev ) }, oPnDois, , oFont, , , , .t., CLR_RED, CLR_WHITE, 200, 20 )
	oSay:Align := CONTROL_ALIGN_ALLCLIENT

	oDlg:Activate( , , , .t., {|| nQtdDev = nQtdSel }, , { || EnchoiceBar( oDlg, {|| nOpcao := 1, oDlg:End() },{|| nOpcao := 0, oDlg:End() },, @aButtons ) } )

	If nOpcao = 1   
		For nY := 1 to Len( aAux )  
			If aAux[ nY, COL_MARK ] = "1"           
				aAdd( aRetorno, aAux[ nY ] )            
			EndIf       
		Next nY 
	EndIf

	RestArea( aAreaAtu )
Return( aRetorno )


/** {Protheus.doc} MarcaUm
*/
Static Function MarcaUm( aItsMrk, nLinMrk, nQtdDev )

	Do Case
		Case aItsMrk[ nLinMrk, COL_MARK ] == "0" .and. aItsMrk[ nLinMrk, COL_SALDO ] > 0       
		If nQtdAdl > 0
			If nQtdAdl >= aItsMrk[ nLinMrk, COL_SALDO ]
				aItsMrk[ nLinMrk, COL_MARK      ] := "1"
				aItsMrk[ nLinMrk, COL_DISTRIB   ] := aItsMrk[ nLinMrk, COL_SALDO ]
				nQtdAdl -= aItsMrk[ nLinMrk, COL_SALDO ]
			Else
				aItsMrk[ nLinMrk, COL_MARK      ] := "1"
				aItsMrk[ nLinMrk, COL_DISTRIB   ] := nQtdAdl
				nQtdAdl := 0
			EndIf
			aItsMrk[ nLinMrk, COL_VDISTR    ] := Round( aItsMrk[ nLinMrk, COL_DISTRIB ] * aItsMrk[ nLinMrk, COL_VUNIT ], TamSX3( "D1_TOTAL" )[2] )
		EndIf 
		Case aItsMrk[ nLinMrk, COL_MARK ] == "1"
		aItsMrk[ nLinMrk, COL_MARK ] := "0"
		nQtdAdl += aItsMrk[ nLinMrk, COL_DISTRIB ]
		aItsMrk[ nLinMrk, COL_DISTRIB ] := 0
		aItsMrk[ nLinMrk, COL_VDISTR  ] := 0

	EndCase

	oSay:Refresh()
	oBrowse:Refresh()

Return( )


/** {Protheus.doc} RetQtd()
*/
Static Function RetTexto( aItsMrk, nQtdDev )
	Local cTexto        := ""
	Local nX            := 0

	nQtdSel         := 0

	For nX := 1 to Len( aItsMrk )

		If aItsMrk[ nX, COL_MARK ] = "1"
			nQtdSel += aItsMrk[ nX, COL_DISTRIB ]
		EndIf

	Next nX

	cTexto += "Quantidade da Devolução: " + Transform( nQtdDev, "@E 999,999,999.99" )
	cTexto += Chr( 13 ) + Chr( 10 )
	cTexto += "Quantidade Selecionada : " + Transform( nQtdSel, "@E 999,999,999.99" )

Return( cTexto )


/** {Protheus.doc} SelNfsCmp
Função auxiliar para seleção de documentos de origem para amarracao na NF de devolução.

@param: Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGX009
*/
Static Function SelNfsCmp( cCodCtr, nVlrCmp, cLoteCtl)
	Local aRetorno  := {}
	Local aAreaAtu  := GetArea()
	Local oSize     := Nil
	Local oDlg      := Nil
	Local oPnUm     := Nil
	Local oPnDois   := Nil
	Local oFont     := Nil
	Local oStO      := LoadBitmap( GetResources(), "unchecked_15" )
	Local oStX      := LoadBitmap( GetResources(), "checked_15" )
	Local aButtons  := {}
	Local aAux      := {}
	Local nOpcao    := 0
	Local nY        := 0
	Local nQtdSla   := 0

	Private oBrowse := Nil
	Private oSay    := Nil

	aAdd(aButtons,{'',{|| EditQtd() },OemToAnsi('Editar')})

	BeginSql Alias "Qry1"
	Select
	SD2.D2_DOC,
	SD2.D2_SERIE,
	SD2.D2_EMISSAO,
	SD2.D2_ITEM,
	SD2.D2_QUANT,
	SD2.D2_PRCVEN,
	SD2.D2_TOTAL,
	SD2.D2_LOTECTL
	From
	%Table:SD2% SD2
	Where
	SD2.D2_FILIAL  = %xFilial:SD2% And
	SD2.D2_CTROG   = %exp:cCodCtr% And
	SD2.D2_TIPO    = 'N' And
	SD2.D2_QUANT   > 0 And
	SD2.D2_LOTECTL = %exp:cLoteCtl% And
	SD2.%NotDel%
	Order By
	SD2.D2_EMISSAO,
	SD2.D2_SERIE,
	SD2.D2_DOC
	EndSql
	Qry1->( dbGoTop() )
	If Qry1->( Eof() )
		Qry1->( dbCloseArea() )
		RestArea( aAreaAtu )
		lNFOrigem := .F.
		Return( aRetorno )
	EndIf

	While .Not. Qry1->( Eof() )

		aAdd( aAux, Array( COL_COUNT ) )
		aAux[ Len( aAux ), COL_MARK     ] := "0"
		aAux[ Len( aAux ), COL_DOC      ] := Qry1->( D2_DOC   )
		aAux[ Len( aAux ), COL_SERIE    ] := Qry1->( D2_SERIE )
		aAux[ Len( aAux ), COL_EMISSAO  ] := DTOC( STOD( Qry1->( D2_EMISSAO ) ) )
		aAux[ Len( aAux ), COL_ITEM     ] := Qry1->( D2_ITEM  )
		aAux[ Len( aAux ), COL_QUANT    ] := Qry1->( D2_QUANT )
		aAux[ Len( aAux ), COL_VUNIT    ] := Qry1->( D2_PRCVEN )
		aAux[ Len( aAux ), COL_VTOTAL   ] := Qry1->( D2_TOTAL )
		aAux[ Len( aAux ), COL_LOTECTL  ] := Qry1->( D2_LOTECTL )
		aAux[ Len( aAux ), COL_VAZIO    ] := ""

		Qry1->( dbSkip() )
	EndDo
	Qry1->( dbCloseArea() )

	oSize := FwDefSize():New()
	oSize:AddObject( "P1", 100, 100, .t., .t., .t. )
	oSize:AddObject( "P2", 100, 000, .t., .t., .t. )
	oSize:lProp := .t.
	oSize:aMargins := { 3, 3, 3, 3 }
	oSize:Process()

	oDlg := TDialog():New( oSize:aWindSize[ 1 ], oSize:aWindSize[ 2 ], oSize:aWindSize[ 3 ], oSize:aWindSize[ 4 ], "Seleção de Notas Fiscais para Complementar",,,,,CLR_BLACK,CLR_WHITE,,,.t.)

	oPnUm   := tPanel():New( oSize:GetDimension( "P1", "LININI" ), oSize:GetDimension( "P1", "COLINI" ), "", oDlg,,,,CLR_BLACK,CLR_WHITE,oSize:GetDimension( "P1", "XSIZE" ),oSize:GetDimension( "P1", "YSIZE" ) )
	oPnDois := tPanel():New( oSize:GetDimension( "P2", "LININI" ), oSize:GetDimension( "P2", "COLINI" ), "", oDlg,,,,CLR_BLACK,CLR_WHITE,oSize:GetDimension( "P2", "XSIZE" ),oSize:GetDimension( "P2", "YSIZE" ) )

	oBrowse := TCBrowse():New( 01, 01, 260, 156, , , , oPnUm, , , , , , , , , , , , .f., ,.t., , .f. )

	oBrowse:AddColumn( TCColumn():New( ""               , { || IIf( aAux[oBrowse:nAt, COL_MARK ] == "1", oStX, oStO ) }             ,,,,"CENTER"    , 040,.t.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Serie"          , { || aAux[ oBrowse:nAt, COL_SERIE     ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Numero"         , { || aAux[ oBrowse:nAt, COL_DOC       ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Emissao"        , { || aAux[ oBrowse:nAt, COL_EMISSAO   ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Item"           , { || aAux[ oBrowse:nAt, COL_ITEM      ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Lote"           , { || aAux[ oBrowse:nAt, COL_LOTECTL   ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Quantidade"     , { || Transform( aAux[ oBrowse:nAt, COL_QUANT      ], "@E 999,999,999,999" ) } ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Unit."     , { || Transform( aAux[ oBrowse:nAt, COL_VUNIT      ], "@E 9,999,999.999999" ) }    ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Total"     , { || Transform( aAux[ oBrowse:nAt, COL_VTOTAL     ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( " "              , { || aAux[ oBrowse:nAt, COL_VAZIO     ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:SetArray( aAux )
	oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oBrowse:bLDblClick      := {|| MarcaCmp( aAux, oBrowse:nAt ) }

	oDlg:Activate( , , , .t., {|| .t. }, , { || EnchoiceBar( oDlg, {|| nOpcao := 1, oDlg:End() },{|| nOpcao := 0, oDlg:End() },, @aButtons ) } )

	If nOpcao = 1

		For nY := 1 to Len( aAux )

			If aAux[ nY, COL_MARK ] = "1"

				aAdd( aRetorno, aAux[ nY ] )

			EndIf

		Next nY

	EndIf

	RestArea( aAreaAtu )
Return( aRetorno )


/** {Protheus.doc} MarcaCmp
*/
Static Function MarcaCmp( aItsMrk, nLinMrk )

	Do Case
		Case aItsMrk[ nLinMrk, COL_MARK ] == "0"
		aItsMrk[ nLinMrk, COL_MARK      ] := "1"
		Case aItsMrk[ nLinMrk, COL_MARK ] == "1"
		aItsMrk[ nLinMrk, COL_MARK ] := "0"
	EndCase

	oBrowse:Refresh()

Return( )



/** {Protheus.doc} EditQtd
Funcao para alterar a quantidade parcial a ser devolvida

@param:     Nil
@author:    Fernando Pereira 
@since:     14/06/2013
@Uso:       OGX009
*/

Static Function EditQtd()

	Local   nOpcao      := 0
	Local   aArea       := GetArea()
	Local   aButtons    := {}
	Local   oDlg        := Nil
	Local   lMark       := oBrowse:aArray[ oBrowse:nAt, COL_MARK    ] = "1"
	Local   nQtdAnt :=  oBrowse:aArray[ oBrowse:nAt, COL_DISTRIB    ]
	Local   nQtdSal :=  oBrowse:aArray[ oBrowse:nAt, COL_SALDO  ]
	Private nQtdNew :=  oBrowse:aArray[ oBrowse:nAt, COL_DISTRIB    ]

	If lMark
		Define MsDialog oDlg Title "Alterar - Quantidade" From 9,0 to 20,50 Of oMainWnd
		@ 030,015 Say OemToAnsi("Quantidade: ") Of oDlg Pixel
		@ 030,065 MsGet nQtdNew  Valid nQtdNew >= 0 .And. nQtdNew <= nQtdSal Picture("@E 999,999,999,999") Size 070, 010  Of oDlg Pixel
		Activate MsDialog oDlg Centered On Init EnchoiceBar(oDlg, {|| nOpcao := 1, oDlg:End() },{|| nOpcao := 0, oDlg:End() })
		If nOpcao == 1
			If  nQtdNew = 0
				oBrowse:aArray[ oBrowse:nAt, COL_MARK   ] := "0"
				oBrowse:aArray[ oBrowse:nAt, COL_DISTRIB    ] := 0
			Else
				oBrowse:aArray[ oBrowse:nAt, COL_DISTRIB    ] := nQtdNew
			EndIf

			oBrowse:aArray[ oBrowse:nAt, COL_VDISTR     ] := A410Arred( oBrowse:aArray[ oBrowse:nAt, COL_DISTRIB    ] * oBrowse:aArray[ oBrowse:nAt, COL_VUNIT ], "C6_VALOR")

			nQtdAdl :=  nQtdAdl + ( nQtdAnt - nQtdNew )

			oSay:Refresh()
			oBrowse:Refresh()
		EndIf
	EndIf
Return( Nil )


/** {Protheus.doc} SelNfsDVl
Função auxiliar para seleção de documentos de origem para amarracao na NF de devolução.

@param: Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGX009
*/
Static Function SelNfsDVl( cCodCtr, nValDev, cProduto, cLoteCtl )
	Local aRetorno      := {}
	Local aAreaAtu      := GetArea()
	Local oSize         := Nil
	Local oDlg          := Nil
	Local oPnUm         := Nil
	Local oPnDois       := Nil
	Local oFont         := Nil
	Local oStO          := LoadBitmap( GetResources(), "unchecked_15" )
	Local oStX          := LoadBitmap( GetResources(), "checked_15" )
	Local aButtons      := {}
	Local aAux          := {}
	Local nOpcao        := 0
	Local nY            := 0
	Local cQueryFix     := ""

	Private oBrowse     := Nil
	Private oSay        := Nil
	Private nValSel     := 0

	aAdd( aButtons,{'',{|| EditVal() },OemToAnsi('Editar')})

	BeginSql Alias "Qry1"
	Select
	SD2.D2_DOC,
	SD2.D2_SERIE,
	SD2.D2_EMISSAO,
	SD2.D2_ITEM,
	SD2.D2_QUANT,
	SD2.D2_PRCVEN,
	SD2.D2_TOTAL,
	SD2.D2_CODROM,
	SD2.D2_ITEROM,
	( SD2.D2_QUANT - SD2.D2_QTDEDEV ) as D2_SALDO,
	SD2.D2_LOTECTL
	From
	%Table:SD2% SD2
	Where
	SD2.D2_FILIAL  = %xFilial:SD2% And
	SD2.D2_CTROG   = %exp:cCodCtr% And
	SD2.D2_COD     = %exp:cProduto% And
	( SD2.D2_QUANT - SD2.D2_QTDEDEV ) > 0 And
	SD2.D2_LOTECTL = %exp:cLoteCtl% And
	SD2.%NotDel%
	Order By
	SD2.D2_EMISSAO,
	SD2.D2_SERIE,
	SD2.D2_DOC
	EndSql
	Qry1->( dbGoTop() )
	If Qry1->( Eof() )
		Qry1->( dbCloseArea() )
		RestArea( aAreaAtu )
		lNFOrigem := .F.
		Return( aRetorno )
	EndIf
	While .Not. Qry1->( Eof() )

		aAdd( aAux, Array( COL_COUNT ) )
		aAux[ Len( aAux ), COL_MARK     ] := "0"
		aAux[ Len( aAux ), COL_DOC      ] := Qry1->( D2_DOC   )
		aAux[ Len( aAux ), COL_SERIE    ] := Qry1->( D2_SERIE )
		aAux[ Len( aAux ), COL_EMISSAO  ] := DTOC( STOD( Qry1->( D2_EMISSAO ) ) )
		aAux[ Len( aAux ), COL_ITEM     ] := Qry1->( D2_ITEM  )
		aAux[ Len( aAux ), COL_QUANT    ] := Qry1->( D2_QUANT )
		//aAux[ Len( aAux ), COL_QTDFIX   ] := nQtdFix
		aAux[ Len( aAux ), COL_VUNIT    ] := Qry1->( D2_PRCVEN )
		aAux[ Len( aAux ), COL_VTOTAL   ] := Qry1->( D2_TOTAL )
		aAux[ Len( aAux ), COL_SALDO    ] := Qry1->( D2_SALDO ) //- nQtdFix
		aAux[ Len( aAux ), COL_DISTRIB  ] := 0
		aAux[ Len( aAux ), COL_VDISTR   ] := 0
		aAux[ Len( aAux ), COL_VAZIO    ] := ""
		aAux[ Len( aAux ), COL_LOTECTL  ] := Qry1->( D2_LOTECTL )

		Qry1->( dbSkip() )
	EndDo
	Qry1->( dbCloseArea() )

	oSize := FwDefSize():New()
	oSize:AddObject( "P1", 100, 80, .t., .t., .t. )
	oSize:AddObject( "P2", 100, 20, .t., .t., .t. )
	oSize:lProp := .t.
	oSize:aMargins := { 3, 3, 3, 3 }
	oSize:Process()

	oDlg := TDialog():New( oSize:aWindSize[ 1 ], oSize:aWindSize[ 2 ], oSize:aWindSize[ 3 ], oSize:aWindSize[ 4 ], "Seleção de Romaneios para Complementar",,,,,CLR_BLACK,CLR_WHITE,,,.t.)

	oPnUm   := tPanel():New( oSize:GetDimension( "P1", "LININI" ), oSize:GetDimension( "P1", "COLINI" ), "", oDlg,,,,CLR_BLACK,CLR_WHITE,oSize:GetDimension( "P1", "XSIZE" ),oSize:GetDimension( "P1", "YSIZE" ) )
	oPnDois := tPanel():New( oSize:GetDimension( "P2", "LININI" ), oSize:GetDimension( "P2", "COLINI" ), "", oDlg,,,,CLR_BLACK,CLR_WHITE,oSize:GetDimension( "P2", "XSIZE" ),oSize:GetDimension( "P2", "YSIZE" ) )

	oBrowse := TCBrowse():New( 01, 01, 260, 156, , , , oPnUm, , , , , , , , , , , , .f., ,.t., , .f. )

	oBrowse:AddColumn( TCColumn():New( ""               , { || IIf( aAux[oBrowse:nAt, COL_MARK ] == "1", oStX, oStO ) }             ,,,,"CENTER"    , 040,.t.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Serie"          , { || aAux[ oBrowse:nAt, COL_SERIE                     ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Numero"         , { || aAux[ oBrowse:nAt, COL_DOC                       ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Emissao"        , { || aAux[ oBrowse:nAt, COL_EMISSAO                   ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Item"           , { || aAux[ oBrowse:nAt, COL_ITEM                      ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Lote"           , { || aAux[ oBrowse:nAt, COL_LOTECTL                   ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )    
	oBrowse:AddColumn( TCColumn():New( "Quantidade"     , { || Transform( aAux[ oBrowse:nAt, COL_QUANT          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	//oBrowse:AddColumn( TCColumn():New( "Qtd. Fixada"    , { || Transform( aAux[ oBrowse:nAt, COL_QTDFIX      ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" ,  ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Unit."     , { || Transform( aAux[ oBrowse:nAt, COL_VUNIT          ], "@E 9,999,999.999999" ) }    ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Total"     , { || Transform( aAux[ oBrowse:nAt, COL_VTOTAL         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Saldo"          , { || Transform( aAux[ oBrowse:nAt, COL_SALDO          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Distrib."  , { || Transform( aAux[ oBrowse:nAt, COL_VDISTR         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( " "              , { || aAux[ oBrowse:nAt, COL_VAZIO                     ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:SetArray( aAux )
	oBrowse:Align       := CONTROL_ALIGN_ALLCLIENT
	oBrowse:bLDblClick  := {|| MarcaUmVal( aAux, oBrowse:nAt, nValDev ) }

	oFont   := TFont():New( "Courier new", , -16, .t. )
	oSay    := TSay():New( 01, 01, {|| RetTxtVal( aAux, nValDev ) }, oPnDois, , oFont, , , , .t., CLR_RED, CLR_WHITE, 200, 20 )
	oSay:Align := CONTROL_ALIGN_ALLCLIENT

	oDlg:Activate( , , , .t., {|| nValDev = nValSel }, , { || EnchoiceBar( oDlg, {|| nOpcao := 1, oDlg:End() },{|| nOpcao := 0, oDlg:End() },, @aButtons ) } )

	If nOpcao = 1
		For nY := 1 to Len( aAux )
			If aAux[ nY, COL_MARK ] = "1"
				aAdd( aRetorno, aAux[ nY ] )
			EndIf
		Next nY
	EndIf

	RestArea( aAreaAtu )
Return( aRetorno )


/** {Protheus.doc} EditVal

*/
Static Function EditVal()
	Local nOpcao    := 0
	Local aArea     := GetArea()
	Local aButtons  := {}
	Local oDlg      := Nil
	Local lMark     := oBrowse:aArray[ oBrowse:nAt, COL_MARK    ] = "1"
	Local nValNfs   := oBrowse:aArray[ oBrowse:nAt, COL_VTOTAL  ]
	Local nValAnt   := oBrowse:aArray[ oBrowse:nAt, COL_VDISTR  ]
	Local nValNew   := oBrowse:aArray[ oBrowse:nAt, COL_VDISTR  ]

	If lMark

		Define MsDialog oDlg Title "Alterar - Valor" From 9,0 to 20,50 Of oMainWnd
		@ 030,015 Say OemToAnsi("Valor: ") Of oDlg Pixel
		@ 030,065 MsGet nValNew  Valid nValNew < nValNfs Picture("@E 999,999,999.99") Size 070, 010  Of oDlg Pixel
		Activate MsDialog oDlg Centered On Init EnchoiceBar(oDlg, {|| nOpcao := 1, oDlg:End() },{|| nOpcao := 0, oDlg:End() })
		If nOpcao == 1
			If  nValNew = 0
				oBrowse:aArray[ oBrowse:nAt, COL_MARK   ] := "0"
				oBrowse:aArray[ oBrowse:nAt, COL_VDISTR ] = 0
			Else
				oBrowse:aArray[ oBrowse:nAt, COL_VDISTR ] = nValNew
			EndIf

			nValSel :=  nValSel + ( nValAnt - nValNew )

			oSay:Refresh()
			oBrowse:Refresh()
		EndIf

	EndIf

Return( Nil )


/** {Protheus.doc} MarcaUmVal
Funcao para marcar o valor a ser devolvido

@param:     Nil
@author:    Fernando Pereira 
@since:     14/06/2013
@Uso:       OGX009
*/
Static Function MarcaUmVal( aItsMrk, nLinMrk, nValDev )

	Do Case

		Case aItsMrk[ nLinMrk, COL_MARK ] == "0"
		aItsMrk[ nLinMrk, COL_MARK ] := "1"
		EditVal( )
		Case aItsMrk[ nLinMrk, COL_MARK ] == "1"
		aItsMrk[ nLinMrk, COL_MARK ] := "0"
		aItsMrk[ nLinMrk, COL_VDISTR ] := 0

	EndCase

	oSay:Refresh()
	oBrowse:Refresh()

Return( )


/** {Protheus.doc} RetTxtVal
Funcao para listar os valores em tela
@param:     Nil
@author:    Fernando Pereira 
@since:     14/06/2013
@Uso:       OGX009
*/

Static Function RetTxtVal( aItsMrk, nValDev )
	Local cTexto        := ""
	Local nX            := 0

	nValSel         := 0

	For nX := 1 to Len( aItsMrk )

		If aItsMrk[ nX, COL_MARK ] = "1"
			nValSel += aItsMrk[ nX, COL_VDISTR ]
		EndIf

	Next nX

	cTexto += "Valor da Devolução: " + Transform( nValDev, "@E 999,999,999.9999" )
	cTexto += Chr( 13 ) + Chr( 10 )
	cTexto += "Valor  Selecionado : " + Transform( nValSel, "@E 999,999,999.9999" )

Return( cTexto )
