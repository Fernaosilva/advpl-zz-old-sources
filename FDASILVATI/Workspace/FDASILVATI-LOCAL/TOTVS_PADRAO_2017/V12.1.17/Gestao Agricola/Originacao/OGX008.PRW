#INCLUDE "Protheus.ch"
#INCLUDE "OGX008.ch"

#define COL_COUNT    19
#define COL_MARK     1
#define COL_DOC      2
#define COL_SERIE    3
#define COL_EMISSAO  4
#define COL_ITEM     5
#define COL_QUANT    6
#define COL_QTDFIX   7
#define COL_VUNIT    8
#define COL_VTOTAL   9
#define COL_SALDO    10
#define COL_DISTRIB  11
#define COL_VDISTR   12
#define COL_IDENTB6  13
#define COL_LOTECTL  14
#define COL_VAZIO    15
#define COL_CODROM   16
#define COL_ITEROM   17
#define COL_QTDRET   18
#define COL_QTDQTC   19


/** {Protheus.doc} OGX008A
Rotina para geração do documento de Saída
@param:     Nil
@return:    lRetorno - .t. - verdadeiro / .f. - falso
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGX008A()
	Local aAreaAtu := GetArea()
	Local nX         := 0

	Local aRetPe        := {}   //-- Variavel de Ret. do PE OGX008PV --//

	/** Variaveis do Cabeçalho do Pedido de Venda */
	Local aCab      := {}
	Local aEspecie  := {}
	Local aVolume   := {}
	Local cPedido   := ''//GetSXENum( "SC5", "C5_NUM" )
	Local cTipo     := ""
	Local cCliente  := ""
	Local cLoja     := ""
	Local cCliEntr  := ""
	Local cLojEntr  := ""
	Local cCondPg   := ""
	Local cTransp   := ""
	Local cVeiculo  := ""
	Local cTpFrete  := ""
	Local cDoc      := ""
	Local cSerie    := ""
	Local nQtdRegA  := 0
	Local nQtdRegD  := 0


	/** Variaveis do Item do Pedido de Venda */
	Local aLinha        := {}
	Local aItens        := {}
	Local aSelNfs       := {}
	Local cProduto      := ""
	Local cTes          := ""
	Local cLocal        := ""
	Local cCodCtr       := ""
	Local cCodDocC5     := ""
	Local cCodDocC6     := ""
	Local cIteDocC6     := ""
	Local cIdentB6      := ""
	Local cClVl         := ""
	Local cItemSeq      := ""
	Local nQuant        := 0
	Local nTotal        := 0
	Local nTotPed       := 0
	Local nPreco        := 0
	Local nItens        := '01'
	Local nQTotalX      := 0
	Local nVUnitX       := 0
	Local nVTotalX      := 0
	Local nRegNJ0       := 0
	Local nPSLiq        := 0
	Local nPSSubt       := 0
	Local dEmissao      := IIf( NJM->( NJM_TPFORM ) = "1", dDataBase, NJM->( NJM_DOCEMI ) )
	Local cFormulario   := IIf( NJM->( NJM_TPFORM ) = "1", "S", "N" )
	Local _cObs         := ""
	Local cMsgNfAux     := ""

	Local cFiltro       := ""
	Local lCond         := .f.
	Local lVencimento   := .f.
	Local opeTriang     := ""
	Local cliTerc       := ""
	Local lojTerc       := ""
	Local cCodSaf       := ""
	Local lOperTri      := .t.
	Local cSerie        := NJM->( NJM_DOCSER )
	Local cNumero       := NJM->( NJM_DOCNUM )
	Local nRecno        := 0
	Local lRetorno      := .t.
	//--Emerson 23/02/2015 --//
	Local nfrete        := 0
	Local nSeguro       := 0
	Local nDespesa      := 0

	//Produto Adicional
	Local _cInDap       := ""
	Local dVcntDAP      := ""
	Local _cITVDAP      := "2"
	Local cModAtu       := cModulo
	Local nModAtu       := nModulo

	Private lMsErroAuto := .f.
	Private lNFOrigem   := .T.

	//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
	aRetClFr    := OGA250ClFr( NJM->( NJM_CODENT ), NJM->( NJM_LOJENT ), NJM->( NJM_TES ), NJM->( NJM_TIPO ), NJM->( NJM_QTDFIS ) )
	cTipo       := aRetClFr[ 1 ]
	cCliente    := aRetClFr[ 2 ]
	cLoja       := aRetClFr[ 3 ]

	If empty(cCliente) .or. empty(cLoja)
		Help( ,, STR0028,, STR0029, 1, 0) //'Erro'###"Cliente e Loja da Entidade não pode ser branco."
		RestArea( aAreaAtu )
		return .f.
	EndIf

	If cFormulario == "S" .and. Empty(cSerie)
		//Busca serie de nota de Saida  *Parametro*
		cSerie   := SuperGetMV("MV_OGASERS")
	EndIf

	cCodDocC5       := NJM->( NJM_CODROM )
	cTransp     := NJJ->( NJJ_CODTRA )
	cPlaca          := NJJ->( NJJ_PLACA  )

	DA3->( dbSetOrder( 3 ) )
	If DA3->( dbSeek( xFilial( "DA3" ) + cPlaca ) )
		cVeiculo    := DA3->( DA3_COD )
	EndIf
	DA3->( dbSetOrder( 1 ) )

	cLocal      := NJM->( NJM_LOCAL )

	NJ0->( dbSetOrder( 1 ) )
	NJ0->( dbSeek( xFilial( "NJ0" ) + NJM->( NJM_CODENT + NJM_LOJENT ) ) )
	_cInDap  := NJ0->( NJ0_ITVDAP )
	dVcntDAP := NJ0->( NJ0_DTVDAP )

	dbSelectArea( "NJR" )
	NJR->( dbSetOrder( 1 ) )
	dbSeek( FWxFilial( "NJR" ) + NJM->( NJM_CODCTR ) )

	If NJM->( NJM_TIPMOV ) = '1'

		cFiltro := "NJM.NJM_FILIAL = '" + xFilial( "NJM" ) + "' "
		cFiltro += "And NJM_CODROM = '" + NJM->( NJM_CODROM ) + "' "
		cFiltro += "And NJM_TIPMOV = '2' "
		cFiltro += "And NJM_CODCTR = '" + NJM->( NJM_CODCTR ) + "' "
		cFiltro := "%" + cFiltro + "%"

		BeginSql Alias "QryNFREF"
		Select
		NJM.*
		From
		%Table:NJM% NJM
		Where
		NJM.%NotDel% And
		%Exp:cFiltro%
		EndSQL

		if QryNFREF->( Eof() )
			QryNFREF->( dbCloseArea() )

			cFiltro := "NJM.NJM_FILIAL = '" + xFilial( "NJM" ) + "' "
			cFiltro += "And NJM_CODROM <> '" + NJM->( NJM_CODROM ) + "' "
			cFiltro += "And NJM_TIPMOV = '2' "
			cFiltro += "And NJM_CODCTR = '" + NJM->( NJM_CODCTR ) + "' "
			cFiltro := "%" + cFiltro + "%"

			BeginSql Alias "QryNFREF"
			Select
			NJM.*
			From
			%Table:NJM% NJM
			Where
			NJM.%NotDel% And
			%Exp:cFiltro%
			EndSQL
			lOperTri := .F.
		EndIf

		While .Not. QryNFREF->( Eof() )
			If QryNFREF->NJM_DOCSER + QryNFREF->NJM_DOCNUM != " "
				_cObs   := "Ref. NF " + QryNFREF->NJM_DOCSER + " - " + QryNFREF->NJM_DOCNUM
			EndIf
			QryNFREF->( dbSkip() )
		EndDo
		QryNFREF->( dbCloseArea() )

		IF _cObs != ""
			IF lOperTri
				_cObs   += ". "
			Else
				_cObs   += ", " + AllTrim( Posicione( "SA1", 1, xFilial( "SA1" ) + NJ0->( NJ0_CODCLI ) + NJ0->( NJ0_LOJCLI ), "A1_NOME" )) + ", CNPJ " + AllTrim(Posicione( "SA1", 1, xFilial( "SA1" ) + NJ0->( NJ0_CODCLI ) + NJ0->( NJ0_LOJCLI ), "A1_CGC" )) + ". "
			Endif
		EndIf

		//Retorna o Cliente ou Fornecedor de Entrega, conforme o tipo do movimento do romaneio
		aRetClFr    := OGA250ClFr( NJJ->( NJJ_ENTENT ), NJJ->( NJJ_ENTLOJ ), NJM->( NJM_TES ), NJM->( NJM_TIPO ), NJM->( NJM_QTDFIS ) )
		cCliEntr    := aRetClFr[ 2 ]
		cLojEntr    := aRetClFr[ 3 ]

		// Retirado Emerson em 27/02/2015 ( Alinhado com Vitor) _cObs += Posicione( "NJR", 1, xFilial( "NJR" ) + cCodCtr , "NJR_OBSADT" )
		// Else tirado hjj 27/02/2015 tratado no agrupamento dos itens ..._cObs += Posicione( "NJR", 1, xFilial( "NJR" ) + cCodCtr , "NJR_MSGNFS" )
	Endif

	If .Not. Empty( NJR->( NJR_TIPEMB ) )
		aAdd( aEspecie, NJR->( NJR_TIPEMB ) )
		aAdd( aVolume , ( NJM->( NJM_QTDFIS ) / 60 ) ) //Dividido por 60kg a sacas para não dar erro no volume, pois a quantidade é de 5 Caracter
	EndIf

	///cTpFrete := NJR->( NJR_TPFRET )
	cRecno     := NJM->( Recno() )

	If Select("QryNJMItens") <> 0
		QryNJMItens->( dbCloseArea() )
	EndIf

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
	And NJM.NJM_STAFIS = %Exp:"1"%
	And NJM.%NotDel%
	Order By NJM_ITEROM
	EndSql

	QryNJMItens->(dbGoTop())
	While .Not. QryNJMItens->(Eof())

		cProduto    := QryNJMItens->( NJM_CODPRO )
		cTes        := QryNJMItens->( NJM_TES )
		nPSLiq      += (NJJ->( NJJ_PSLIQU ) * QryNJMItens->( NJM_PERDIV ) / 100)
		nPSSubt     += (NJJ->( NJJ_PSSUBT ) * QryNJMItens->( NJM_PERDIV ) / 100)
		nQuant      := QryNJMItens->( NJM_QTDFIS )
		nPreco      := A410Arred( QryNJMItens->( NJM_VLRUNI ), "NJM_VLRUNI" )
		cCodCtr     := QryNJMItens->( NJM_CODCTR )
		cCodDocC6   := QryNJMItens->( NJM_CODROM )
		cIteDocC6   := QryNJMItens->( NJM_ITEROM )
		cCodSaf     := QryNJMItens->( NJM_CODSAF )
		cLoteCtl    := QryNJMItens->( NJM_LOTCTL )

		//-- Emerson 23/02/2015, Tratando Frete,Seguro e Despesas --//
		IF NJM->( FieldPos("NJM_FRETE") ) > 0
			nFrete      += QryNJMItens->NJM_FRETE
			nSeguro += QryNJMItens->NJM_SEGURO
			nDespesa    += QryNJMItens->NJM_DESPES
		EndIF

		//-- Emerson Tratando mensagem da NF --//
		IF Empty( Alltrim(QryNJMItens->NJM_MSGNFS) ) //-- não existe mensagem no romaneio --//
			cMsgNfAux +=  " " + Alltrim( POSICIONE("NJR", 1, fWxFilial("NJR") + cCodCTR, "NJR_MSGNFS" ) )    //-- Buscando mensagem do Ctrato -- //
		Else
			cMsgNfAux += " " + Alltrim( QryNJMItens->NJM_MSGNFS )
		EndIF
		//-- Emerson Tratando mensagem da NF --//

		SF4->( dbSetOrder( 1 ) )
		SF4->( dbSeek( xFilial( "SF4" ) + NJM->( NJM_TES )))

		If NJM->( NJM_TIPO ) $ "6|8" .And. cTipo $ "N|D"
			nRecno := NJM->( Recno() )
			If nQuant <> 0
				If SF4->( F4_PODER3 ) $ "DR"
					aSelNfs := SelNfsTer( cCodCtr, nQuant, cProduto, NJM->( NJM_TIPO ), NJJ->( NJJ_TIPENT ), cLoteCtl )
				Else
					aSelNfs := SelNfsDev( cCodCtr, nQuant, cProduto, cLoteCtl )
				EndIf

				If Len( aSelNfs ) <= 0 .And. lNFOrigem
					Help( , , STR0001, , STR0002, 1, 0 ) //"AJUDA"###"E obrigatoria a selecao dos documentos de Origem!"
					QryNJMItens->(dbCloseArea())
					RestArea( aAreaAtu )
					Return( .f. )
				EndIf

				dbSelectArea('NJM')
				NJM->( dbGoTo(nRecno) )

				/////////////////////////////////
				//// Deixado em comentário até a Fernanda resolver o problema do cálculo da quebra técnica no chamado dela
				/*              If NJM->( NJM_TIPO ) = '6'

				lRetorno := OGX262QTEC( Alias() )

				If !lRetorno
				QryNJMItens->(dbCloseArea())
				RestArea( aAreaAtu )
				Return( .f. )
				Endif
				Endif   
				*/          
				////////////////////////////////

				If lNFOrigem

					For nX := 1 to Len( aSelNfs )

						cItemSeq    := nItens

						nQuant      := aSelNfs[ nX, COL_DISTRIB ]
						nPreco      := aSelNfs[ nX, COL_VUNIT   ]
						nTotal      := A410Arred( aSelNfs[ nX, COL_VDISTR  ] , "C6_VALOR" )
						nTotPed     += nTotal
						cNfOri      := aSelNfs[ nX, COL_DOC     ]
						cSeriOri    := aSelNfs[ nX, COL_SERIE   ]
						cItemOri    := aSelNfs[ nX, COL_ITEM    ]
						cIdentB6    := aSelNfs[ nX, COL_IDENTB6 ]

						aLinha := {}

						If cPaisLoc <> "PAR" //Paraguai  
							aAdd( aLinha, { "C6_ITEM"       , cItemSeq      , Nil } )
							aAdd( aLinha, { "C6_PRODUTO"    , cProduto      , Nil } )
							aAdd( aLinha, { "C6_TES"        , cTes          , Nil } )
							aAdd( aLinha, { "C6_IDENTB6"    , cIdentB6      , Nil } )
							aAdd( aLinha, { "C6_NFORI"      , cNfOri        , Nil } )
							aAdd( aLinha, { "C6_SERIORI"    , cSeriOri      , Nil } )
							aAdd( aLinha, { "C6_ITEMORI"    , cItemOri      , Nil } )
							aAdd( aLinha, { "C6_QTDVEN"     , nQuant        , Nil } )
							aAdd( aLinha, { "C6_QTDLIB"     , nQuant        , Nil } )
							aAdd( aLinha, { "C6_PRCVEN"     , nPreco        , "alwaystrue()" } )
							aAdd( aLinha, { "C6_VALOR"      , nTotal        , Nil } )
							aAdd( aLinha, { "C6_LOCAL"      , cLocal        , Nil } )
							aAdd( aLinha, { "C6_CTROG"      , cCodCtr       , Nil } )
							aAdd( aLinha, { "C6_CODSAF"     , cCodSaf       , "alwaystrue()" } )
							aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
							aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
							aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
						Else
							aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
							aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
							aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
							aAdd( aLinha, { "D2_NFORI"      , cNfOri        , Nil } )
							aAdd( aLinha, { "D2_SERIORI"    , cSeriOri      , Nil } )
							aAdd( aLinha, { "D2_ITEMORI"    , cItemOri      , Nil } )
							aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
							aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
							aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
							aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
							aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
							aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
							aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
							aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
							aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
							aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
							aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
							aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
						EndIf

						aAdd( aItens, aLinha )

						nItens := Soma1(nItens)

						If NJM->( NJM_TIPO ) $ "8"

							NJV->( dbSetOrder( 1 ) ) // NJV - Produtos adicionais
							If NJV->( dbSeek( xFilial( "NJV" ) + cProduto ) )

								If .Not. Empty( NJV->( NJV_CODSPD ) )

									cItemOri := NextNumero("SC6",1,"C6_ITEMORI",.T.,cItemOri)

									SD1->( dbSetOrder( 1 ) )
									If SD1->( dbSeek( xFilial( "SD1" ) + cNfOri + cSeriOri + cCliente + cLoja + NJV->( NJV_CODSPD ) + cItemOri) )

										cItemSeq    := nItens

										cProduto    := NJV->( NJV_CODSPD )
										nPreco      := A410Arred( SD1->( D1_VUNIT ), "C6_PRCVEN" )
										nTotal      := A410Arred( nQuant * nPreco, "C6_VALOR" )
										nTotPed += nTotal
										_cITVDAP    := "1"

										aLinha := {}

										If cPaisLoc <> "PAR" //Paraguai  
											aAdd( aLinha, { "C6_ITEM"       , cItemSeq          , Nil } )
											aAdd( aLinha, { "C6_PRODUTO"    , cProduto          , Nil } )
											aAdd( aLinha, { "C6_NFORI"      , cNfOri            , Nil } )
											aAdd( aLinha, { "C6_SERIORI"    , cSeriOri          , Nil } )
											aAdd( aLinha, { "C6_ITEMORI"    , cItemOri          , Nil } )
											aAdd( aLinha, { "C6_QTDVEN"     , nQuant            , Nil } )
											aAdd( aLinha, { "C6_QTDLIB"     , nQuant            , Nil } )
											aAdd( aLinha, { "C6_PRCVEN"     , nPreco            , "alwaystrue()" } )
											aAdd( aLinha, { "C6_VALOR"      , nTotal            , Nil } )
											aAdd( aLinha, { "C6_TES"        , cTes              , Nil } )
											aAdd( aLinha, { "C6_LOCAL"      , cLocal            , Nil } )
											aAdd( aLinha, { "C6_CTROG"      , cCodCtr           , Nil } )
											aAdd( aLinha, { "C6_CODSAF"     , cCodSaf           , "alwaystrue()" } )
											aAdd( aLinha, { "C6_CODROM"     , cCodDocC6         , Nil } )
											aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6         , Nil } )
											aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl          , Nil } )
										Else
											aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
											aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
											aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
											aAdd( aLinha, { "D2_NFORI"      , cNfOri        , Nil } )
											aAdd( aLinha, { "D2_SERIORI"    , cSeriOri      , Nil } )
											aAdd( aLinha, { "D2_ITEMORI"    , cItemOri      , Nil } )
											aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
											aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
											aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
											aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
											aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
											aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
											aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
											aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
											aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
											aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
											aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
											aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
										EndIF

										aAdd( aItens, aLinha )

										nItens := Soma1(nItens)
									EndIf

								Endif
							EndIf
						EndIf

					Next nX

				Else

					cItemSeq    := nItens
					nTotal      := A410Arred( nQuant * nPreco, "C6_VALOR" )
					nTotPed += nTotal
					cTipo       := "N"
					aLinha := {}

					If cPaisLoc <> "PAR" //Paraguai  
						aAdd( aLinha, { "C6_ITEM"       , cItemSeq          , Nil } )
						aAdd( aLinha, { "C6_PRODUTO"    , cProduto          , Nil } )
						aAdd( aLinha, { "C6_TES"            , cTes              , Nil } )
						aAdd( aLinha, { "C6_IDENTB6"    , cIdentB6          , Nil } )
						aAdd( aLinha, { "C6_QTDVEN"     , nQuant            , Nil } )
						aAdd( aLinha, { "C6_QTDLIB"     , nQuant            , Nil } )
						aAdd( aLinha, { "C6_PRCVEN"     , nPreco            , "alwaystrue()" } )
						aAdd( aLinha, { "C6_VALOR"      , nTotal            , Nil } )
						aAdd( aLinha, { "C6_LOCAL"      , cLocal            , Nil } )
						aAdd( aLinha, { "C6_CTROG"      , cCodCtr           , Nil } )
						aAdd( aLinha, { "C6_CODSAF"     , cCodSaf           , "alwaystrue()" } )
						aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
						aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
						aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
					Else
						aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
						aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
						aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
						aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
						aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
						aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
						aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
						aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
						aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
						aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
						aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
						aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
						aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
						aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
						aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
					EndIf

					aAdd( aItens, aLinha )

					nItens := Soma1(nItens)

					//Produto Adicional
					NJV->( dbSetOrder( 1 ) )
					If NJV->( dbSeek( xFilial( "NJV" ) + cProduto ) )

						If _cInDap == "1" .And. dVcntDAP >= dEmissao .And. .Not. Empty(NJV->( NJV_CODSPD )) .And. NJM->( NJM_TIPO ) $ "8"

							cProduto    := NJV->( NJV_CODSPD )
							nPreco      := A410Arred( NJV->( NJV_VALOR ), "C6_PRCVEN" )
							nTotal      := A410Arred( nQuant * nPreco, "C6_VALOR" )
							nTotPed += nTotal
							_cITVDAP    := "1"

							cItemSeq    := nItens

							aLinha := {}
							If cPaisLoc <> "PAR" //Paraguai  
								aAdd( aLinha, { "C6_ITEM"       , cItemSeq      , Nil } )
								aAdd( aLinha, { "C6_PRODUTO"    , cProduto      , Nil } )
								aAdd( aLinha, { "C6_QTDVEN"     , nQuant        , Nil } )
								aAdd( aLinha, { "C6_QTDLIB"     , nQuant        , Nil } )
								aAdd( aLinha, { "C6_PRCVEN"     , nPreco        , "alwaystrue()" } )
								aAdd( aLinha, { "C6_VALOR"      , nTotal        , Nil } )
								aAdd( aLinha, { "C6_TES"        , cTes          , Nil } )
								aAdd( aLinha, { "C6_LOCAL"      , cLocal        , Nil } )
								aAdd( aLinha, { "C6_CTROG"      , cCodCtr       , Nil } )
								aAdd( aLinha, { "C6_CODSAF"     , cCodSaf       , "alwaystrue()" } )
								aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
								aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
								aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
							Else
								aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
								aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
								aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
								aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
								aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
								aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
								aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
								aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
								aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
								aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
								aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
								aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
								aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
								aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
								aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
							EndIF
							aAdd( aItens, aLinha )

							nItens := Soma1(nItens)
						EndIf

					EndIf   
				EndIf
			Else
				aSelNfs := SelNfsDVl( cCodCtr, QryNJMItens->( NJM_VLRTOT ), cProduto, cLoteCtl )

				If Len( aSelNfs ) <= 0 .And. lNFOrigem
					Help( , , STR0001, , STR0002, 1, 0 ) //"AJUDA"###"E obrigatoria a selecao dos documentos de Origem!"
					QryNJMItens->(dbCloseArea())
					RestArea( aAreaAtu )
					Return( .f. )
				EndIf

				if lNFOrigem
					For nX := 1 to Len( aSelNfs )

						cItemSeq    := nItens

						nQuant      := 1
						nPreco      := aSelNfs[ nX, COL_VDISTR   ]
						nTotal      := A410Arred(aSelNfs[ nX, COL_VDISTR   ], "C6_VALOR" )
						nTotPed += nTotal
						cNfOri      := aSelNfs[ nX, COL_DOC     ]
						cSeriOri    := aSelNfs[ nX, COL_SERIE   ]
						cItemOri    := aSelNfs[ nX, COL_ITEM    ]

						aLinha := {}
						If cPaisLoc <> "PAR" //Paraguai  
							aAdd( aLinha, { "C6_ITEM"       , cItemSeq      , Nil } )
							aAdd( aLinha, { "C6_PRODUTO"    , cProduto      , Nil } )
							aAdd( aLinha, { "C6_NFORI"      , cNfOri        , Nil } )
							aAdd( aLinha, { "C6_SERIORI"    , cSeriOri      , Nil } )
							aAdd( aLinha, { "C6_ITEMORI"    , cItemOri      , Nil } )
							aAdd( aLinha, { "C6_QTDVEN"     , nQuant        , Nil } )
							aAdd( aLinha, { "C6_QTDLIB"     , nQuant        , Nil } )
							aAdd( aLinha, { "C6_PRCVEN"     , nPreco        , "alwaystrue()" } )
							aAdd( aLinha, { "C6_VALOR"      , nTotal        , Nil } )
							aAdd( aLinha, { "C6_TES"            , cTes          , Nil } )
							aAdd( aLinha, { "C6_LOCAL"      , cLocal        , Nil } )
							aAdd( aLinha, { "C6_CTROG"      , cCodCtr       , Nil } )
							aAdd( aLinha, { "C6_CODSAF"     , cCodSaf       , "alwaystrue()" } )
							aAdd( aLinha, { "C6_CODROM"     , cCodDocC6 , Nil } )
							aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6 , Nil } )
							aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
						Else
							aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
							aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
							aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
							aAdd( aLinha, { "D2_NFORI"      , cNfOri        , Nil } )
							aAdd( aLinha, { "D2_SERIORI"    , cSeriOri      , Nil } )
							aAdd( aLinha, { "D2_ITEMORI"    , cItemOri      , Nil } )
							aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
							aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
							aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
							aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
							aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
							aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
							aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
							aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
							aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
							aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
							aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
							aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
						EndIF
						aAdd( aItens, aLinha )

						nItens := Soma1(nItens)

						//Produto Adicional
						NJV->( dbSetOrder( 1 ) )
						If NJV->( dbSeek( xFilial( "NJV" ) + cProduto ) )

							If !Empty(NJV->( NJV_CODSPD )) .And. NJM->( NJM_TIPO ) $ "8"

								cItemOri := NextNumero("SC6",1,"C6_ITEMORI",.T.,cItemOri)

								SD1->( dbSetOrder( 1 ) )
								If SD1->( dbSeek( xFilial( "SD1" ) + cNfOri + cSeriOri + cCliente + cLoja + NJV->( NJV_CODSPD ) + cItemOri) )

									cItemSeq    := nItens

									cProduto    := NJV->( NJV_CODSPD )
									nPreco      := A410Arred( SD1->( D1_VUNIT ), "C6_PRCVEN" )
									nTotal      := A410Arred( nQuant * nPreco, "C6_VALOR" )
									nTotPed += nTotal
									_cITVDAP    := "1"

									aLinha := {}
									If cPaisLoc <> "PAR" //Paraguai
										aAdd( aLinha, { "C6_ITEM"       , cItemSeq          , Nil } )
										aAdd( aLinha, { "C6_PRODUTO"    , cProduto          , Nil } )
										aAdd( aLinha, { "C6_NFORI"      , cNfOri            , Nil } )
										aAdd( aLinha, { "C6_SERIORI"    , cSeriOri          , Nil } )
										aAdd( aLinha, { "C6_ITEMORI"    , cItemOri          , Nil } )
										aAdd( aLinha, { "C6_QTDVEN"     , nQuant            , Nil } )
										aAdd( aLinha, { "C6_QTDLIB"     , nQuant            , Nil } )
										aAdd( aLinha, { "C6_PRCVEN"     , nPreco            , "alwaystrue()" } )
										aAdd( aLinha, { "C6_VALOR"      , nTotal            , Nil } )
										aAdd( aLinha, { "C6_TES"        , cTes              , Nil } )
										aAdd( aLinha, { "C6_LOCAL"      , cLocal            , Nil } )
										aAdd( aLinha, { "C6_CTROG"      , cCodCtr           , Nil } )
										aAdd( aLinha, { "C6_CODSAF"     , cCodSaf           , "alwaystrue()" } )
										aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
										aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
										aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
									Else
										aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
										aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
										aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
										aAdd( aLinha, { "D2_NFORI"      , cNfOri        , Nil } )
										aAdd( aLinha, { "D2_SERIORI"    , cSeriOri      , Nil } )
										aAdd( aLinha, { "D2_ITEMORI"    , cItemOri      , Nil } )
										aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
										aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
										aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
										aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
										aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
										aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
										aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
										aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
										aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
										aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
										aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
										aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
									EndIF

									aAdd( aItens, aLinha )

									nItens := Soma1(nItens)
								EndIf
							EndIf

						EndIf

					Next nX
				Else
					nQuant  := 1
					cTipo       := "N"
					cItemSeq    := nItens
					nTotal      := A410Arred( nQuant * nPreco, "C6_VALOR" )
					nTotPed += nTotal

					aLinha := {}
					If cPaisLoc <> "PAR" //Paraguai
						aAdd( aLinha, { "C6_ITEM"       , cItemSeq          , Nil } )
						aAdd( aLinha, { "C6_PRODUTO"    , cProduto          , Nil } )
						aAdd( aLinha, { "C6_TES"            , cTes              , Nil } )
						aAdd( aLinha, { "C6_IDENTB6"    , cIdentB6          , Nil } )
						aAdd( aLinha, { "C6_QTDVEN"     , nQuant            , Nil } )
						aAdd( aLinha, { "C6_QTDLIB"     , nQuant            , Nil } )
						aAdd( aLinha, { "C6_PRCVEN"     , nPreco            , "alwaystrue()" } )
						aAdd( aLinha, { "C6_VALOR"      , nTotal            , Nil } )
						aAdd( aLinha, { "C6_LOCAL"      , cLocal            , Nil } )
						aAdd( aLinha, { "C6_CTROG"      , cCodCtr           , Nil } )
						aAdd( aLinha, { "C6_CODSAF"     , cCodSaf           , "alwaystrue()" } )
						aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
						aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
						aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
						aAdd( aItens, aLinha )
					Else
						aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
						aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
						aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
						aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
						aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
						aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
						aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
						aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
						aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
						aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
						aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
						aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
						aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
						aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
						aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
					EndIF

					nItens := Soma1(nItens)

					//Produto Adicional
					NJV->( dbSetOrder( 1 ) )
					If NJV->( dbSeek( xFilial( "NJV" ) + cProduto ) )

						If _cInDap == "1" .And. dVcntDAP >= dEmissao .And. .Not. Empty(NJV->( NJV_CODSPD )) .And. NJM->( NJM_TIPO ) $ "8"

							cProduto    := NJV->( NJV_CODSPD )
							nPreco      := A410Arred( NJV->( NJV_VALOR ), "C6_PRCVEN" )
							nTotal      := A410Arred( nQuant * nPreco, "C6_VALOR" )
							nTotPed += nTotal
							_cITVDAP    := "1"
							cItemSeq    := nItens

							aLinha := {}
							If cPaisLoc <> "PAR" //Paraguai
								aAdd( aLinha, { "C6_ITEM"       , cItemSeq          , Nil } )
								aAdd( aLinha, { "C6_PRODUTO"    , cProduto          , Nil } )
								aAdd( aLinha, { "C6_QTDVEN"     , nQuant            , Nil } )
								aAdd( aLinha, { "C6_QTDLIB"     , nQuant            , Nil } )
								aAdd( aLinha, { "C6_PRCVEN"     , nPreco            , "alwaystrue()" } )
								aAdd( aLinha, { "C6_VALOR"      , nTotal            , Nil } )
								aAdd( aLinha, { "C6_TES"            , cTes              , Nil } )
								aAdd( aLinha, { "C6_LOCAL"      , cLocal            , Nil } )
								aAdd( aLinha, { "C6_CTROG"      , cCodCtr           , Nil } )
								aAdd( aLinha, { "C6_CODSAF"     , cCodSaf           , "alwaystrue()" } )
								aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
								aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
								aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
							Else
								aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
								aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
								aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
								aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
								aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
								aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
								aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
								aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
								aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
								aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
								aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
								aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
								aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
								aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
								aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
							Endif

							aAdd( aItens, aLinha )

							nItens := Soma1(nItens)
						EndIf

					EndIf

				EndIF
			Endif
		ElseIf cTipo $ "C"
			aSelNfs := SelNfsCmp( cCodCtr,Nil,cLoteCtl )

			If Len( aSelNfs ) <= 0 .And. lNFOrigem
				Help( , , STR0001, , STR0002, 1, 0 ) //"AJUDA"###"E obrigatoria a selecao dos documentos de Origem!"
				QryNJMItens->(dbCloseArea())
				RestArea( aAreaAtu )
				Return( .f. )
			EndIf

			nQuant  := 0

			If lNFOrigem
				nVTotalY := QryNJMItens->( NJM_VLRTOT )
				nVTotalX := QryNJMItens->( NJM_VLRTOT )
				For nX := 1 to Len( aSelNfs )
					nQTotalX += aSelNfs[ nX, COL_QUANT  ]
					nVTotalX += aSelNfs[ nX, COL_VTOTAL ]
				Next nX
				nVUnitX := Round( ( nVTotalX / nQTotalX ), TamSX3( "C6_PRCVEN" )[2] )

				For nX := 1 to Len( aSelNfs )

					cItemSeq    := nItens
					nPreco      := ( ( aSelNfs[ nX, COL_QUANT ] * nVUnitX ) - aSelNfs[ nX, COL_VTOTAL ] )
					nTotal      := A410Arred( ( ( aSelNfs[ nX, COL_QUANT ] * nVUnitX ) - aSelNfs[ nX, COL_VTOTAL ] ), "C6_VALOR" )
					cNfOri      := aSelNfs[ nX, COL_DOC     ]
					cSeriOri    := aSelNfs[ nX, COL_SERIE   ]
					cItemOri    := aSelNfs[ nX, COL_ITEM    ]

					If nX = Len( aSelNfs )
						nPreco := Round( nVTotalY, TamSX3( "C6_VALOR" )[2] )
						nTotal := A410Arred( nVTotalY, "C6_VALOR" )
					Else
						nVTotalY -= nTotal
					EndIf

					nTotPed += nTotal

					aLinha := {}
					If cPaisLoc <> "PAR" //Paraguai
						aAdd( aLinha, { "C6_ITEM"       , cItemSeq          , Nil } )
						aAdd( aLinha, { "C6_PRODUTO"    , cProduto          , Nil } )
						aAdd( aLinha, { "C6_NFORI"      , cNfOri            , Nil } )
						aAdd( aLinha, { "C6_SERIORI"    , cSeriOri          , Nil } )
						aAdd( aLinha, { "C6_ITEMORI"    , cItemOri          , Nil } )
						aAdd( aLinha, { "C6_PRCVEN"     , nPreco            , "alwaystrue()" } )
						aAdd( aLinha, { "C6_VALOR"      , nTotal            , Nil } )
						aAdd( aLinha, { "C6_TES"            , cTes              , Nil } )
						aAdd( aLinha, { "C6_LOCAL"      , cLocal            , Nil } )
						aAdd( aLinha, { "C6_CTROG"      , cCodCtr           , Nil } )
						aAdd( aLinha, { "C6_CODSAF"     , cCodSaf           , "alwaystrue()" } )
						aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
						aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
						aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
					Else
						aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
						aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
						aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
						aAdd( aLinha, { "D2_NFORI"      , cNfOri        , Nil } )
						aAdd( aLinha, { "D2_SERIORI"    , cSeriOri      , Nil } )
						aAdd( aLinha, { "D2_ITEMORI"    , cItemOri      , Nil } )
						aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
						aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
						aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
						aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
						aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
						aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
						aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
						aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
						aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
						aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
						aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
						aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
					EndIf    
					aAdd( aItens, aLinha )

					nItens := Soma1(nItens)

				Next nX
			Else
				cItemSeq    := nItens
				nTotal      := A410Arred( nQuant * nPreco, "C6_VALOR" )
				nTotPed += nTotal

				cTipo       := "N"

				aLinha := {}
				If cPaisLoc <> "PAR" //Paraguai
					aAdd( aLinha, { "C6_ITEM"       , cItemSeq          , Nil } )
					aAdd( aLinha, { "C6_PRODUTO"    , cProduto          , Nil } )
					aAdd( aLinha, { "C6_PRCVEN"     , nPreco            , "alwaystrue()" } )
					aAdd( aLinha, { "C6_VALOR"      , nTotal            , Nil } )
					aAdd( aLinha, { "C6_TES"            , cTes              , Nil } )
					aAdd( aLinha, { "C6_LOCAL"      , cLocal            , Nil } )
					aAdd( aLinha, { "C6_CTROG"      , cCodCtr           , Nil } )
					aAdd( aLinha, { "C6_CODSAF"     , cCodSaf           , "alwaystrue()" } )
					aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
					aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
					aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
				Else
					aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
					aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
					aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
					aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
					aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
					aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
					aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
					aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
					aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
					aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
					aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
					aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
					aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
					aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
					aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
				EndIf

				aAdd( aItens, aLinha )

				nItens := Soma1(nItens)
			EndIf
		Else

			cItemSeq    := nItens
			nTotal      := A410Arred( nQuant * nPreco, "C6_VALOR" )
			nTotPed += nTotal


			aLinha := {}
			If cPaisLoc <> "PAR" //Paraguai
				aAdd( aLinha, { "C6_ITEM"       , cItemSeq          , Nil } )
				aAdd( aLinha, { "C6_PRODUTO"    , cProduto          , Nil } )
				aAdd( aLinha, { "C6_QTDVEN"     , nQuant            , Nil } )
				aAdd( aLinha, { "C6_QTDLIB"     , nQuant            , Nil } )
				aAdd( aLinha, { "C6_PRCVEN"     , nPreco            , "alwaystrue()" } )
				aAdd( aLinha, { "C6_VALOR"      , nTotal            , Nil } )
				aAdd( aLinha, { "C6_TES"            , cTes              , Nil } )
				aAdd( aLinha, { "C6_LOCAL"      , cLocal            , Nil } )
				aAdd( aLinha, { "C6_CTROG"      , cCodCtr           , Nil } )
				aAdd( aLinha, { "C6_CODSAF"     , cCodSaf           , "alwaystrue()" } )
				aAdd( aLinha, { "C6_CODROM"     , cCodDocC6     , Nil } )
				aAdd( aLinha, { "C6_ITEROM"     , cIteDocC6     , Nil } )
				aAdd( aLinha, { "C6_LOTECTL"    , cLoteCtl      , Nil } )
			Else
				aAdd( aLinha, { "D2_ITEM"       , cItemSeq      , Nil } )
				aAdd( aLinha, { "D2_COD"        , cProduto      , Nil } )
				aAdd( aLinha, { "D2_TES"        , cTes          , Nil } )
				aAdd( aLinha, { "D2_NFORI"      , cNfOri        , Nil } )
				aAdd( aLinha, { "D2_SERIORI"    , cSeriOri      , Nil } )
				aAdd( aLinha, { "D2_QUANT"      , nQuant        , Nil } )
				aAdd( aLinha, { "D2_PRCVEN"     , nPreco        , Nil } )
				aAdd( aLinha, { "D2_TOTAL"      , nTotal        , Nil } )
				aAdd( aLinha, { "D2_PESO"       , nPSLiq        , Nil } )
				aAdd( aLinha, { "D2_LOCAL"      , cLocal        , Nil } )
				aAdd( aLinha, { "D2_CTROG"      , cCodCtr       , Nil } )
				aAdd( aLinha, { "D2_CODSAF"     , cCodSaf       , Nil } )
				aAdd( aLinha, { "D2_CODROM"     , cCodDocC6     , Nil } )
				aAdd( aLinha, { "D2_ITEROM"     , cIteDocC6     , Nil } )
				aAdd( aLinha, { "D2_LOTECTL"    , cLoteCtl      , Nil } )
				aAdd( aLinha, { "D2_ESPECIE"    , 'RCD'  	    , Nil } )
				aAdd( aLinha, { "D2_UM"         , Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_UM'), Nil } )
			EndIf		    
			aAdd( aItens, aLinha )

			nItens := Soma1(nItens)

		EndIf

		QryNJMItens->( dbSkip() )
	EndDo

	QryNJMItens->(dbCloseArea())

	If cPaisLoc <> "PAR" //Paraguai
		//aAdd( aCab, {"C5_NUM"         , cPedido       , Nil } )
		aAdd( aCab, {"C5_TIPO"          , cTipo     	, Nil } )
		aAdd( aCab, {"C5_CLIENTE"       , cCliente      , Nil } )
		aAdd( aCab, {"C5_LOJACLI"       , cLoja     	, Nil } )

		If .Not. Empty( cCliEntr ) .And. .Not. Empty( cLojEntr )
			aAdd( aCab, {"C5_CLIENT"    , cCliEntr      , Nil } )
			aAdd( aCab, {"C5_LOJAENT"   , cLojEntr      , Nil } )
		Else
			aAdd( aCab, {"C5_CLIENT"    , cCliente      , Nil } )
			aAdd( aCab, {"C5_LOJAENT"   , cLoja     	, Nil } )
		EndIf

		cCondPg := NJM->( NJM_CONDPG )

		SE4->( DbSetOrder( 1 ) )
		If SE4->( DbSeek( xFilial( "SE4" )+ cCondPg ))
			If SE4->E4_TIPO == "9" .and. !lCond
				NN7->( dbSetOrder( 1 ) )
				NN7->( dbSeek( xFilial( "NN7" ) + NJR->( NJR_CODCTR ) ) )
				lVencimento := .f.
				While !NN7->( Eof() ) .And. NN7->( NN7_FILIAL ) + NN7->( NN7_CODCTR ) == xFilial( "NN7" ) + NJR->( NJR_CODCTR ) .And. NN7->( NN7_DTVENC ) >= dEmissao
					lVencimento := .t.
					If Alltrim(SE4->( E4_COND )) = "%"
						lCond := .t.
						aAdd( aCab, {"C5_DATA1", NN7->( NN7_DTVENC ), Nil } )
						aAdd( aCab, {"C5_PARC1", 100.00, Nil } )
					Else
						aAdd( aCab, {"C5_DATA1", NN7->( NN7_DTVENC ), Nil } )
						aAdd( aCab, {"C5_PARC1", nTotPed, Nil } )
					EndIf

					Exit
				EndDo

				IF !lVencimento
					If Alltrim(SE4->( E4_COND )) = "%"
						lCond := .t.
						aAdd( aCab, {"C5_DATA1", dEmissao, Nil } )
						aAdd( aCab, {"C5_PARC1", 100.00, Nil } )                    
					Else
						aAdd( aCab, {"C5_DATA1", dEmissao, Nil } )
						aAdd( aCab, {"C5_PARC1", nTotPed, Nil } )
					EndIf
				EndIf
			EndIf
		EndIf

		aAdd( aCab, {"C5_CONDPAG"       , cCondPg       , Nil } )
		aAdd( aCab, {"C5_TIPLIB"        , "2"           , Nil } )

		_cObs := OemToansi(Rtrim( _cObs ) + Rtrim( cMsgNfAux ) ) //-- Emerson,27/02/2015 -  Ajustando a Mensagem da Nf --//

		If .Not. Empty( _cObs )
			aAdd( aCab, {"C5_MENNOTA" , Alltrim( _cObs )        , Nil } )   //Campo mensagem da nota
		EndIf

		If Len( aEspecie ) > 0
			For nX := 1 to Len( aEspecie )
				aAdd( aCab, {"C5_ESPECI" + AllTrim( Str( nX ) ), aEspecie[ nX ], Nil } )
				If nX = 4
					Exit
				EndIf
			Next nX
		EndIf

		If Len( aVolume ) > 0
			For nX := 1 to Len( aVolume )
				aAdd( aCab, {"C5_VOLUME" + AllTrim( Str( nX ) ), aVolume[ nX ], Nil } )
				If nX = 4
					Exit
				EndIf
			Next nX
		EndIf

		cTpFrete:= IF( !Empty(NJJ->NJJ_TPFRET), NJJ->NJJ_TPFRET, NJR->NJR_TPFRET )

		aAdd( aCab, {"C5_TRANSP"    , cTransp       , Nil } )
		aAdd( aCab, {"C5_TPFRETE"   , cTpFrete      , Nil } )
		aAdd( aCab, {"C5_VEICULO"   , cVeiculo      , Nil } )
		aAdd( aCab, {"C5_PESOL"         , nPSLiq        , Nil } )
		aAdd( aCab, {"C5_PBRUTO"    , nPSSubt       , Nil } )
		aAdd( aCab, {"C5_CODROM"    , cCodDocC5 , Nil } )

		//-- Emerson Implementação para tratar Vr. de Frete,Seguto,Outras despesas. --//
		aAdd( aCab, {"C5_FRETE"         , nFrete        , Nil } )
		aAdd( aCab, {"C5_SEGURO"    , nSeguro       , Nil } )
		aAdd( aCab, {"C5_DESPESA"   , nDespesa      , Nil } )
		//----------------------------------------------------------------------------//    

		// Ponto de entrada inserido para controlar dados especificos do cliente 25/02/2015
		If ExistBlock("OGX008PV")
			aRetPe := ExecBlock("OGX008PV",.F.,.F.,{aCab,aItens})
			If ValType(aRetPe) == "A" .And. Len(aRetPe) == 2 .And. ValType(aRetPe[1]) == "A" .And. ValType(aRetPe[2]) == "A"
				aCab    := aClone(aRetPe[1])
				aItens  := aClone(aRetPe[2])
			EndIf
			/* Exemplo do PE
			User Function OGX008PV()
			Local aCab := aClone(PARAMIXB[1])
			Local aItens := aClone(PARAMIXB[2])
			Local aRet := {} //Customizações do usuário

			aAdd( aCab, {"C5_MEUCAMPO"  , 'Valor'       , Nil } )

			aRet := {aCab,aItens}

			Return aRet
			*/
		EndIf

		If Len( aCab ) > 0 .And. Len( aItens ) > 0
			// Atribuo o nr. do PV, somente qdo realmente vou Chamar a Função      
			cPedido         :=  GetSxeNum("SC5","C5_NUM")
			RollBAckSx8()           //Senão fica pulando o Nr.
			aAdd( aCab,     {"C5_NUM"           , cPedido       , Nil } )

			/* Necessitamos solicitar o modulo pois alguns campos como LOTE e DTLOTE
			não estao setados para trabalhar com o SIGAAGR */
			cModulo := "FAT" // FIN ALTERADO POIS GERAVA ERRO DE C6_CODROM INVALIDO NO ROMANEIO S/PESAGEM
			nModulo := 5

			MSExecAuto({ | a, b, c | Mata410( a, b, c ) }, aCab, aItens, 3)

			//Retornando o modulo do SIGAAGR
			cModulo := cModAtu
			nModulo := nModAtu

			If lMsErroAuto
				MostraErro()
				If __lSX8; RollBackSX8(); EndIf
				RestArea( aAreaAtu )
				Return( .f. )
			Else
				If __lSX8; ConfirmSX8(); EndIf
				DbSelectArea( "SC6" )
				DbSetOrder( 1 ) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
				If SC6->( DbSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
					While SC6->( !Eof() ) .And. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + SC5->C5_NUM

						DbSelectArea( "NJM" )
						DbSetOrder( 1 ) //NJM_FILIAL+NJM_CODROM+NJM_ITEROM
						If NJM->( DbSeek( xFilial( "NJM" ) + SC6->( C6_CODROM + C6_ITEROM ) ) )
							If RecLock( "NJM", .f. )
								NJM->( NJM_PEDIDO ) := SC5->C5_NUM
								NJM->( NJM_ITVDAP ) := _cITVDAP
								NJM->( msUnLock() )
							EndIf
						EndIf

						SC6->( DbSkip() )
					EndDo
				EndIf

			EndIf
		Else
			//If __lSX8; RollBackSX8(); EndIf
			RestArea( aAreaAtu )
			Return( .f. )
		EndIf
	Else

		/*--- Cabeçalho ---*/
		cSerie := "R"+Space(TamSx3("F2_SERIE")[1] - 1)

		SF2->(DbSelectArea("SF2"))
		nQtdRegA := Reccount()		

		SF2->(DbSetOrder(4))
		SF2->(DbSeek(xFilial("SF2")+cSerie,.T.))
		IF SF2->( Eof() )
			cDoc := STRZERO(0,nTam)
		Else
			While SF2->(F2_FILIAL) + SF2->(F2_SERIE) == xFilial("SF2") + cSerie .AND. !SF2->( Eof() )
				cDoc := SF2->F2_DOC
				SF2->(dbSkip())
			End
		Endif

		cDoc := Soma1(cDoc)		

		If .Not. Empty( cCliEntr ) .And. .Not. Empty( cLojEntr )
			aAdd( aCab, {"F2_CLIENT"  , cCliEntr , Nil } )
			aAdd( aCab, {"F2_LOJAENT" , cLojEntr , Nil } )
		Else
			aAdd( aCab, {"F2_CLIENT"  , cCliente , Nil } )
			aAdd( aCab, {"F2_LOJAENT" , cLoja    , Nil } )
		EndIf

		If !Empty(cDoc)
			AAdd(aCab,{ "F2_DOC"   , cDoc , Nil } )
		EndIF

		aAdd(aCab,{"F2_CLIENTE",cCliente  ,Nil})
		aAdd(aCab,{"F2_LOJA"   ,cLoja     ,Nil})
		AADD(aCab,{"F2_SERIE"  ,cSerie    ,NIL})
		AADD(aCab,{"F2_EMISSAO",dDataBase ,NIL})
		AADD(aCab,{"F2_TXMOEDA",1  		  ,NIL}) 
		AADD(aCab,{"F2_MOEDA"  ,1    	  ,NIL})  
		AADD(aCab,{"F2_TIPO"   ,"N"       ,NIL}) 
		AADD(aCab,{"F2_FORMUL" ,IIf( NJM->NJM_TPFORM = "1", "S", "N" ),NIL})
		aAdd(aCab,{"F2_COND"   ,cCondPg   ,NIL})
		aAdd(aCab,{"F2_CODROM" ,NJM->NJM_CODROM } )
		AADD(aCab,{"F2_TIPODOC","61"      ,NIL}) 
		AADD(aCab,{"F2_ESPECIE","RCD"+Space(TamSx3("F2_ESPECIE")[1] - 3)  ,NIL})

		DbSelectArea("SF2")
		nQtdRegA := Reccount()

		MSExecAuto( { |x,y,z| Mata102dn(x,y,z) }, aCab, aItens, 3 )

		DbSelectArea("SF2")
		nQtdRegD := Reccount()
		SF2->( DbGoBottom() )

		If lMsErroAuto .And. nQtdRegA == nQtdRegD		
			MostraErro()
			lRet := .F.
		Else
			If Reclock("NJJ",.F.)
				NJJ->NJJ_DOCSER := SF2->F2_SERIE
				NJJ->NJJ_DOCNUM := SF2->F2_DOC
				NJJ->NJJ_DOCEMI := SF2->F2_EMISSAO
				NJJ->NJJ_DOCESP := SF2->F2_ESPECIE
				NJJ->NJJ_STAFIS := "2"

				NJJ->(MsUnLock()) 
			EndIf

			If Reclock("NJM",.F.)
				NJM->NJM_DOCSER := SF2->F2_SERIE
				NJM->NJM_DOCNUM := SF2->F2_DOC
				NJM->NJM_DOCEMI := SF2->F2_EMISSAO
				NJM->NJM_DOCESP := SF2->F2_ESPECIE
				NJM->NJM_CHVNFE := SF2->F2_CHVNFE
				NJM->NJM_STAFIS := "2"
				NJM->NJM_DTRANS := dDatabase
				NJM->(MsUnLock()) 
			EndIf
		EndIf


	EndIF

	RestArea( aAreaAtu )
Return( .t. )


/** {Protheus.doc} SelNfsDev
Função auxiliar para seleção de documentos de origem para amarracao na NF de devolução.

@param:     Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       ARMA247 - Documentos de Entrada
*/
Function SelNfsDev( cCodCtr, nQtdDev, cProduto, cLoteCtl )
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
	Local cTesNFT       := AllTrim(SuperGetMV( "MV_TESNFT",, "" ))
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
	SD1.D1_DOC,
	SD1.D1_SERIE,
	SD1.D1_EMISSAO,
	SD1.D1_ITEM,
	SD1.D1_TES,
	SD1.D1_QUANT,
	SD1.D1_VUNIT,
	SD1.D1_TOTAL,
	SD1.D1_CODROM,
	SD1.D1_ITEROM,
	( SD1.D1_QUANT - SD1.D1_QTDEDEV ) as D1_SALDO,
	SD1.D1_IDENTB6,
	SD1.D1_LOTECTL
	From
	%Table:SD1% SD1
	Where
	SD1.D1_FILIAL  = %xFilial:SD1% And
	SD1.D1_CTROG   = %exp:cCodCtr% And
	SD1.D1_COD     = %exp:cProduto% AND
	( SD1.D1_QUANT - SD1.D1_QTDEDEV ) > 0 And
	SD1.D1_LOTECTL = %exp:cLoteCtl% AND
	SD1.%NotDel%
	Order By
	SD1.D1_EMISSAO,
	SD1.D1_SERIE,
	SD1.D1_DOC
	EndSql
	Qry1->( dbGoTop() )
	If Qry1->( Eof() )
		Qry1->( dbCloseArea() )
		RestArea( aAreaAtu )
		lNFOrigem := .F.
		Return( aRetorno )
	EndIf
	While .Not. Qry1->( Eof() )

		If SuperGetMV( "MV_OGUSANT",, .F. )

			If Qry1->( D1_TES ) = cTesNFT
				Qry1->( DbSkip() )
				Loop
			Endif
		Endif

		cAliasNNC := GetNextAlias()
		cQueryFix := " SELECT SUM( NNC_QTDFIX ) QTDFIX"
		cQueryFix += " FROM " + RetSqlName('NNC')+ " NNC "
		cQueryFix += " WHERE NNC.D_E_L_E_T_  = '' "
		cQueryFix += " AND NNC.NNC_CODCTR  = '" + cCodCtr  + "' "
		cQueryFix += " AND NNC.NNC_CODROM  = '" + Qry1->( D1_CODROM )  + "' "
		cQueryFix += " AND NNC.NNC_ITEROM  = '" + Qry1->( D1_ITEROM )  + "' "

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
		aAux[ Len( aAux ), COL_DOC      ] := Qry1->( D1_DOC   )
		aAux[ Len( aAux ), COL_SERIE    ] := Qry1->( D1_SERIE )
		aAux[ Len( aAux ), COL_EMISSAO  ] := DTOC( STOD( Qry1->( D1_EMISSAO ) ) )
		aAux[ Len( aAux ), COL_ITEM     ] := Qry1->( D1_ITEM  )
		aAux[ Len( aAux ), COL_QUANT    ] := Qry1->( D1_QUANT )
		aAux[ Len( aAux ), COL_QTDFIX   ] := nQtdFix
		aAux[ Len( aAux ), COL_VUNIT    ] := A410Arred( Qry1->( D1_VUNIT ), "C6_PRCVEN" )
		aAux[ Len( aAux ), COL_VTOTAL   ] := Qry1->( D1_TOTAL )
		aAux[ Len( aAux ), COL_SALDO    ] := Qry1->( D1_SALDO ) - nQtdFix
		aAux[ Len( aAux ), COL_DISTRIB  ] := 0
		aAux[ Len( aAux ), COL_VDISTR   ] := 0
		aAux[ Len( aAux ), COL_IDENTB6  ] := Qry1->( D1_IDENTB6 )
		aAux[ Len( aAux ), COL_LOTECTL  ] := Qry1->( D1_LOTECTL )

		//Qtd de devolução
		If nQtdAdl > 0            
			//Se o saldo da nota for diferente de zero        
			If !Qry1->( D1_SALDO )== 0 
				//Se q qtd de devolucao for maior que saldo E se a qtd da nota for maior que a fixacao
				If  nQtdAdl >= aAux[ Len( aAux ), COL_SALDO ] .And. Qry1->( D1_QUANT ) > nQtdFix
					aAux[ Len( aAux ), COL_MARK     ] := "1"
					aAux[ Len( aAux ), COL_DISTRIB  ] := aAux[ Len( aAux ), COL_SALDO ]
					nQtdAdl -= aAux[ Len( aAux ), COL_SALDO ]
					nQtdSel += aAux[ Len( aAux ), COL_SALDO ]

					//Senao a qtd da nota for maior que a fixacao
				ElseIf Qry1->( D1_QUANT ) > nQtdFix
					aAux[ Len( aAux ), COL_MARK     ] := "1"
					aAux[ Len( aAux ), COL_DISTRIB  ] := nQtdAdl 
					nQtdSel += nQtdAdl
					nQtdAdl := 0
				EndIf
			Endif

			//Tratando arrendondamentos chamado TUQTSG
			//aAux[ Len( aAux ), COL_VDISTR     ] := A410Arred( aAux[ Len( aAux ), COL_DISTRIB ] * aAux[ Len( aAux ), COL_VUNIT ], "C6_VALOR" ) 
			aAux[ Len( aAux ), COL_VUNIT    ] := aAux[ Len( aAux ), COL_VTOTAL ] / aAux[ Len( aAux ), COL_QUANT ]
			aAux[ Len( aAux ), COL_VDISTR   ] := aAux[ Len( aAux ), COL_DISTRIB ] * aAux[ Len( aAux ), COL_VUNIT ]
		EndIf

		aAux[ Len( aAux ), COL_VAZIO ] := "1"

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

	oBrowse:AddColumn( TCColumn():New( ""               , { || IIf( aAux[oBrowse:nAt, COL_MARK ] == "1", oStX, oStO ) }             ,,,,"CENTER"    , 040,.t.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Serie"          , { || aAux[ oBrowse:nAt, COL_SERIE                     ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Numero"         , { || aAux[ oBrowse:nAt, COL_DOC                       ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Emissao"        , { || aAux[ oBrowse:nAt, COL_EMISSAO                   ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Item"           , { || aAux[ oBrowse:nAt, COL_ITEM                      ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Ident"          , { || aAux[ oBrowse:nAt, COL_IDENTB6                   ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Lote"           , { || aAux[ oBrowse:nAt, COL_LOTECTL                   ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Quantidade"     , { || Transform( aAux[ oBrowse:nAt, COL_QUANT          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Qtd. Fixada"    , { || Transform( aAux[ oBrowse:nAt, COL_QTDFIX      ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" ,  ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Unit."     , { || Transform( aAux[ oBrowse:nAt, COL_VUNIT          ], "@E 9,999,999.999999" ) }    ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Total"     , { || Transform( aAux[ oBrowse:nAt, COL_VTOTAL             ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Saldo"          , { || Transform( aAux[ oBrowse:nAt, COL_SALDO          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Distribuido"    , { || Transform( aAux[ oBrowse:nAt, COL_DISTRIB            ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Valor Distr."   , { || Transform( aAux[ oBrowse:nAt, COL_VDISTR         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( " "              , { || aAux[ oBrowse:nAt, COL_VAZIO                     ] }                                 ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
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
@Uso:       ARMA247 - Documentos de Entrada
*/
Function SelNfsTer( cCodCtr, nQtdDev, cProduto, cTipo, cTipent, cLoteCtl )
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
	Local nSaldo        := 0
	Local aRetencao     := {}
	Local nRetencao     := 0
	Local nQuebra       := 0
	Local aAuxB         := {}
	Local aNotaAux      :={}
	Local cQueryFix   := ""

	Private oBrowse     := Nil
	Private oSay        := Nil
	Private nQtdAdl     := nQtdDev
	Private nQtdSel     := 0
	Private cAliasNNC   := ''

	aAdd( aButtons, { "", {|| EditQtd() }, OemToAnsi( "Editar" ) } )

	BeginSql Alias "Qry1"
	Select
	SD1.D1_DOC,
	SD1.D1_SERIE,
	SD1.D1_EMISSAO,
	SD1.D1_ITEM,
	SD1.D1_QUANT,
	SD1.D1_VUNIT,
	SD1.D1_TOTAL,
	SD1.D1_CODROM,
	SD1.D1_ITEROM,
	( SD1.D1_QUANT - SD1.D1_QTDEDEV ) as D1_SALDO,
	SD1.D1_IDENTB6,
	SD1.D1_LOTECTL,
	SB6.B6_SALDO
	From
	%Table:SD1% SD1, %Table:SB6% SB6
	Where
	SD1.D1_FILIAL  = %xFilial:SD1% And
	SD1.D1_CTROG   = %exp:cCodCtr% And
	SD1.D1_COD     = %exp:cProduto% AND
	( SD1.D1_QUANT - SD1.D1_QTDEDEV ) > 0 And
	SD1.D1_LOTECTL = %exp:cLoteCtl% AND
	SD1.%NotDel% And
	SB6.B6_FILIAL = SD1.D1_FILIAL And
	SB6.B6_IDENT = SD1.D1_IDENTB6 And
	SB6.%NotDel% And
	SB6.B6_SALDO > 0
	Order By
	SD1.D1_EMISSAO,
	SD1.D1_SERIE,
	SD1.D1_DOC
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
		cQueryFix += " FROM " + RetSqlName('NNC')+ " NNC "
		cQueryFix += " WHERE NNC.D_E_L_E_T_  = '' "
		cQueryFix += " AND NNC.NNC_CODCTR  = '" + cCodCtr  + "' "
		cQueryFix += " AND NNC.NNC_CODROM  = '" + Qry1->( D1_CODROM )  + "' "
		cQueryFix += " AND NNC.NNC_ITEROM  = '" + Qry1->( D1_ITEROM )  + "' "
		cQueryFix := ChangeQuery(cQueryFix)
		If select("cAliasNNC") <> 0
			cAliasNNC->( dbCloseArea() )
		EndIf
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryFix),cAliasNNC,.T.,.T.)

		DbSelectArea( cAliasNNC )  
		(cAliasNNC)->( dbGoTop() )

		//Valor da fixação
		nQtdFix := (cAliasNNC)->QTDFIX

		aAdd( aAuxB, Array( COL_COUNT ) )
		aAuxB[ Len( aAuxB ), COL_MARK   ]   := "0"
		aAuxB[ Len( aAuxB ), COL_DOC    ]   := Qry1->( D1_DOC   )
		aAuxB[ Len( aAuxB ), COL_SERIE  ]   := Qry1->( D1_SERIE )
		aAuxB[ Len( aAuxB ), COL_EMISSAO]   := DTOC( STOD( Qry1->( D1_EMISSAO ) ) )
		aAuxB[ Len( aAuxB ), COL_ITEM   ]   := Qry1->( D1_ITEM  )
		aAuxB[ Len( aAuxB ), COL_QUANT  ]   := Qry1->( D1_QUANT )
		aAuxB[ Len( aAuxB ), COL_QTDFIX ]  := nQtdFix
		aAuxB[ Len( aAuxB ), COL_VUNIT  ]   := A410Arred( Qry1->( D1_VUNIT ), "C6_PRCVEN" )
		aAuxB[ Len( aAuxB ), COL_VTOTAL ]   := Qry1->( D1_TOTAL )
		aAuxB[ Len( aAuxB ), COL_SALDO  ]   := Qry1->( B6_SALDO ) - nQtdFix
		aAuxB[ Len( aAuxB ), COL_DISTRIB]   := 0
		aAuxB[ Len( aAuxB ), COL_VDISTR ]   := 0
		aAuxB[ Len( aAuxB ), COL_IDENTB6]   := Qry1->( D1_IDENTB6 )
		aAuxB[ Len( aAuxB ), COL_CODROM ]   := Qry1->( D1_CODROM )    // romaneio
		aAuxB[ Len( aAuxB ), COL_ITEROM ]   := Qry1->( D1_ITEROM )    // seq comerc romaneio
		aAuxB[ Len( aAuxB ), COL_LOTECTL]   := Qry1->( D1_LOTECTL )
		nSaldo                              := Qry1->( B6_SALDO ) - nQtdFix

		If cTipo = '6' //Devolução para Depósito

			nQuebra := 0
			nRetencao   := 0

			aNotaAux     := {}                       //Atenção foi criado o Array aNotaAxu, Para q possiveis auterações no aauxB não influenciem no array passado a X262QTRET
			nLineAAuxB   := Len( aAuxB )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_MARK      ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_DOC       ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_SERIE     ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_EMISSAO   ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_ITEM      ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_QUANT     ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_VUNIT     ] )    
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_VTOTAL    ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_SALDO     ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_DISTRIB   ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_VDISTR    ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_IDENTB6   ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_VAZIO     ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_CODROM    ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_ITEROM    ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_QTDRET    ] )
			aAdd( aNotaAux, aAuxB[ nLineAAuxB, COL_QTDQTC    ] )

			aRetencao := X262QTRET( cCodCtr, aNotaAux, .t.) // quantidade retenções não confirmadas
			If Len(aRetencao) > 0
				nQuebra := aRetencao[1]
				nRetencao   := aRetencao[2]
			Endif   

			if !cTipent = '3'
				nSaldo  := nSaldo - (nRetencao + nQuebra)
			else
				// se o tipo de romaneio for retenção está fazendo o retorno e tem que ter saldo para devolver
				nSaldo := nSaldo - (nRetencao )
			endif

			aAuxB[ Len( aAuxB ), COL_QTDRET ] := nRetencao
			aAuxB[ Len( aAuxB ), COL_SALDO  ] := nSaldo
			aAuxB[ Len( aAuxB ), COL_QTDQTC ] := nQuebra 
		EndIf   

		If nQtdAdl > 0
			//If nQtdAdl >= nSaldo
			//Se q qtd de devolucao for maior que saldo E se a qtd da nota for maior que a fixacao
			If  nQtdAdl >= nSaldo .And. Qry1->( D1_QUANT ) > nQtdFix            
				aAuxB[ Len( aAuxB ), COL_MARK   ]     := "1"
				aAuxB[ Len( aAuxB ), COL_DISTRIB    ] := nSaldo
				nQtdAdl -= nSaldo
				nQtdSel += nSaldo

				//Se a qtd da nota for maior que a fixacao
			ElseIf Qry1->( D1_QUANT ) > nQtdFix
				aAuxB[ Len( aAuxB ), COL_MARK   ]     := "1"
				aAuxB[ Len( aAuxB ), COL_DISTRIB    ] := nQtdAdl
				nQtdSel += nQtdAdl
				nQtdAdl := 0
			EndIf

			//Tratando arrendondamentos chamado TUQTSG
			//aAuxB[ Len( aAuxB ), COL_VDISTR   ] := A410Arred( aAuxB[ Len( aAuxB ), COL_DISTRIB ] * aAuxB[ Len( aAuxB ), COL_VUNIT ], "C6_VALOR")
			//Comentadas as linhas abaixo pois ao recalcular o valor unitário e valor total, dá divergência com o valor já gravado na SD1
			nVUnitOld                         := aAuxB[ Len( aAuxB ), COL_VUNIT  ]
			aAuxB[ Len( aAuxB ), COL_VUNIT  ] := aAuxB[ Len( aAuxB ), COL_VTOTAL ] / aAuxB[ Len( aAuxB ), COL_QUANT ]
			aAuxB[ Len( aAuxB ), COL_VDISTR ] := aAuxB[ Len( aAuxB ), COL_DISTRIB] * aAuxB[ Len( aAuxB ), COL_VUNIT ]
			aAuxB[ Len( aAuxB ), COL_VUNIT  ] := nVUnitOld
		EndIf
		aAuxB[ Len( aAuxB ), COL_VAZIO ] := ""

		If nSaldo > 0
			aAdd( aAux, aAuxB[ Len( aAuxB )] )
		Endif

		Qry1->( dbSkip() )
	EndDo
	Qry1->( dbCloseArea() )

	If Len(aAux) <= 0
		RestArea( aAreaAtu )
		lNFOrigem := .F.
		Return( aRetorno )
	Endif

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

	oBrowse:AddColumn( TCColumn():New( ""               , { || IIf( aAux[oBrowse:nAt, COL_MARK ] == "1", oStX, oStO ) }                     ,,,,"CENTER", 040,.t.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Serie"      , { || aAux[ oBrowse:nAt, COL_SERIE                 ] }                             ,,,,"LEFT"  ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Numero"         , { || aAux[ oBrowse:nAt, COL_DOC                   ] }                             ,,,,"LEFT"  ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Emissao"    , { || aAux[ oBrowse:nAt, COL_EMISSAO               ] }                             ,,,,"LEFT"  ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Item"           , { || aAux[ oBrowse:nAt, COL_ITEM                  ] }                             ,,,,"LEFT"  ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Ident"          , { || aAux[ oBrowse:nAt, COL_IDENTB6               ] }                             ,,,,"LEFT"  ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Lote"           , { || aAux[ oBrowse:nAt, COL_LOTECTL               ] }                             ,,,,"LEFT"  ,    ,.f.,.t.,,,,.f.,) )    
	oBrowse:AddColumn( TCColumn():New( "Quantidade"     , { || Transform( aAux[ oBrowse:nAt, COL_QUANT      ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Qtd. Fixada" , { || Transform( aAux[ oBrowse:nAt, COL_QTDFIX      ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Unit."     , { || Transform( aAux[ oBrowse:nAt, COL_VUNIT      ], "@E 9,999,999.999999" ) }    ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Total"     , { || Transform( aAux[ oBrowse:nAt, COL_VTOTAL     ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Qtd.Q.Tec." , { || Transform( aAux[ oBrowse:nAt, COL_QTDQTC     ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Qtd.Ret."       , { || Transform( aAux[ oBrowse:nAt, COL_QTDRET     ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Saldo"  , { || Transform( aAux[ oBrowse:nAt, COL_SALDO      ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Distribuido"    , { || Transform( aAux[ oBrowse:nAt, COL_DISTRIB    ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Valor Distr.", { || Transform( aAux[ oBrowse:nAt, COL_VDISTR        ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" , 50 ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( " "              , { || aAux[ oBrowse:nAt, COL_VAZIO                 ] }                             ,,,,"LEFT"  ,    ,.f.,.t.,,,,.f.,) )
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
			aItsMrk[ nLinMrk, COL_VUNIT     ] := aItsMrk[ nLinMrk, COL_VTOTAL ] / aItsMrk[ nLinMrk, COL_QUANT ]
			aItsMrk[ nLinMrk, COL_VDISTR    ] := aItsMrk[ nLinMrk, COL_DISTRIB ] * aItsMrk[ nLinMrk, COL_VUNIT ]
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

@param:     Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       ARMA247 - Documentos de Entrada
*/
Static Function SelNfsCmp( cCodCtr, nVlrCmp,cLoteCtl )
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

	Private oBrowse     := Nil
	Private oSay        := Nil

	aAdd(aButtons,{'',{|| EditQtd() },OemToAnsi('Editar')})

	BeginSql Alias "Qry1"
	Select
	SD1.D1_DOC,
	SD1.D1_SERIE,
	SD1.D1_EMISSAO,
	SD1.D1_ITEM,
	SD1.D1_QUANT,
	SD1.D1_VUNIT,
	SD1.D1_TOTAL,
	SD1.D1_LOTECTL,
	SD1.D1_CODROM,
	SD1.D1_ITEROM
	From
	%Table:SD1% SD1
	Where
	SD1.D1_FILIAL  = %xFilial:SD1% And
	SD1.D1_CTROG   = %exp:cCodCtr% And
	SD1.D1_TIPO    = 'N' And
	SD1.D1_QUANT   > 0 And
	SD1.D1_LOTECTL = %exp:cLoteCtl% And
	SD1.%NotDel%
	Order By
	SD1.D1_EMISSAO,
	SD1.D1_SERIE,
	SD1.D1_DOC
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
		aAux[ Len( aAux ), COL_DOC      ] := Qry1->( D1_DOC   )
		aAux[ Len( aAux ), COL_SERIE    ] := Qry1->( D1_SERIE )
		aAux[ Len( aAux ), COL_EMISSAO  ] := DTOC( STOD( Qry1->( D1_EMISSAO ) ) )
		aAux[ Len( aAux ), COL_ITEM     ] := Qry1->( D1_ITEM  )
		aAux[ Len( aAux ), COL_QUANT    ] := Qry1->( D1_QUANT )
		aAux[ Len( aAux ), COL_QTDFIX   ] := nQtdFix
		aAux[ Len( aAux ), COL_VUNIT    ] := Qry1->( D1_VUNIT )
		aAux[ Len( aAux ), COL_VTOTAL   ] := Qry1->( D1_TOTAL )
		aAux[ Len( aAux ), COL_LOTECTL  ] := Qry1->( D1_LOTECTL )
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

	oBrowse:AddColumn( TCColumn():New( ""               , { || IIf( aAux[oBrowse:nAt, COL_MARK              ] == "1", oStX, oStO ) }        ,,,,"CENTER"    , 040,.t.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Serie"          , { || aAux[ oBrowse:nAt, COL_SERIE                 ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Numero"         , { || aAux[ oBrowse:nAt, COL_DOC                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Emissao"        , { || aAux[ oBrowse:nAt, COL_EMISSAO               ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Item"           , { || aAux[ oBrowse:nAt, COL_ITEM                  ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Lote"           , { || aAux[ oBrowse:nAt, COL_LOTECTL               ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Quantidade"     , { || Transform( aAux[ oBrowse:nAt, COL_QUANT      ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Unit."     , { || Transform( aAux[ oBrowse:nAt, COL_VUNIT      ], "@E 9,999,999.999999" ) }    ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Total"     , { || Transform( aAux[ oBrowse:nAt, COL_VTOTAL     ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( " "              , { || aAux[ oBrowse:nAt, COL_VAZIO                 ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:SetArray( aAux )
	oBrowse:Align       := CONTROL_ALIGN_ALLCLIENT
	oBrowse:bLDblClick  := {|| MarcaCmp( aAux, oBrowse:nAt ) }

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


/** {Protheus.doc} OGX008B
Funcao auxiliar para geracao do pedido de venda

@param:     Nil
@author:    Fernando Pereira Leite
@since:     10/05/2013
@Uso:       ARMA244 - Documento Fiscal
*/
Function OGX008B( cPedido )

	Local aAreaAtu      := GetArea()
	Local aAreaSC5      := SC5->( GetArea())
	Local aAreaSC6      := SC6->( GetArea())
	Local aAreaSC9      := SC9->( GetArea())
	Local aCab          := {}
	Local aItens        := {}

	Private lMsErroAuto := .f.

	SC5->( dbSetOrder( 1 ) )
	If SC5->( dbSeek( xFilial( "SC5" ) + cPedido ) )

		aAdd( aCab, {"C5_NUM"       , SC5->( C5_NUM )       , Nil } )
		aAdd( aCab, {"C5_TIPO"      , SC5->( C5_TIPO )      , Nil } )
		aAdd( aCab, {"C5_CLIENTE"   , SC5->( C5_CLIENTE )   , Nil } )
		aAdd( aCab, {"C5_LOJACLI"   , SC5->( C5_LOJACLI )   , Nil } )

		Estorna_PV( cPedido, aCab, aItens )

		If lMsErroAuto
			MostraErro()
			RestArea( aAreaSC9 )
			RestArea( aAreaSC6 )
			RestArea( aAreaSC5 )
			RestArea( aAreaAtu )
			Return( .f. )
		EndIf

	EndIf

	RestArea( aAreaSC9 )
	RestArea( aAreaSC6 )
	RestArea( aAreaSC5 )
	RestArea( aAreaAtu )
Return( .t. )


/** {Protheus.doc} EditQtd
Funcao para alterar a quantidade parcial a ser devolvida

@param:     Nil
@author:    Fernando Pereira 
@since:     14/06/2013
@Uso:       ARMA249 - Documentos de saída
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
		@ 030,065 MsGet nQtdNew  Valid nQtdNew >= 0 .And. nQtdNew <= nQtdSal Picture("@E 999,999,999,999.99") Size 070, 010  Of oDlg Pixel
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

@param:     Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       ARMA247 - Documentos de Entrada
*/
Static Function SelNfsDVl( cCodCtr, nValDev, cProduto, cLoteCtl )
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
	Local cQueryFix := ""

	Private oBrowse     := Nil
	Private oSay        := Nil
	Private nValSel     := 0
	Private cAliasNNC   := ''

	aAdd( aButtons,{'',{|| EditVal() },OemToAnsi('Editar')})

	BeginSql Alias "Qry1"
	Select
	SD1.D1_DOC,
	SD1.D1_SERIE,
	SD1.D1_EMISSAO,
	SD1.D1_ITEM,
	SD1.D1_QUANT,
	SD1.D1_VUNIT,
	SD1.D1_TOTAL,
	SD1.D1_CODROM,
	SD1.D1_ITEROM,
	( SD1.D1_QUANT - SD1.D1_QTDEDEV ) as D1_SALDO,
	SD1.D1_LOTECTL
	From
	%Table:SD1% SD1
	Where
	SD1.D1_FILIAL  = %xFilial:SD1% And
	SD1.D1_CTROG   = %exp:cCodCtr% And
	SD1.D1_COD     = %exp:cProduto% And
	( SD1.D1_QUANT - SD1.D1_QTDEDEV ) > 0 And
	SD1.D1_LOTECTL = %exp:cLoteCtl% And
	SD1.%NotDel%
	Order By
	SD1.D1_EMISSAO,
	SD1.D1_SERIE,
	SD1.D1_DOC
	EndSql
	Qry1->( dbGoTop() )
	If Qry1->( Eof() )
		Qry1->( dbCloseArea() )
		RestArea( aAreaAtu )
		lNFOrigem := .F.
		Return( aRetorno )
	EndIf

	While .Not. Qry1->( Eof() )

		/*
		cAliasNNC := GetNextAlias() 
		cQueryFix := " SELECT SUM( NNC_QTDFIX ) QTDFIX"
		cQueryFix += " FROM " + RetSqlName('NNC')+ " NNC "
		cQueryFix += " WHERE NNC.D_E_L_E_T_  = '' "
		cQueryFix += " AND NNC.NNC_CODCTR  = '" + cCodCtr  + "' "
		cQueryFix += " AND NNC.NNC_CODROM  = '" + Qry1->( D1_CODROM )  + "' "
		cQueryFix += " AND NNC.NNC_ITEROM  = '" + Qry1->( D1_ITEROM )  + "' "
		cQueryFix := ChangeQuery(cQueryFix)
		If select("cAliasNNC") <> 0
		cAliasNNC->( dbCloseArea() )
		EndIf
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryFix),cAliasNNC,.T.,.T.)

		DbSelectArea( cAliasNNC )  
		(cAliasNNC)->( dbGoTop() )

		//Valor da fixação
		nQtdFix := (cAliasNNC)->QTDFIX
		*/

		aAdd( aAux, Array( COL_COUNT ) )
		aAux[ Len( aAux ), COL_MARK     ] := "0"
		aAux[ Len( aAux ), COL_DOC      ] := Qry1->( D1_DOC   )
		aAux[ Len( aAux ), COL_SERIE    ] := Qry1->( D1_SERIE )
		aAux[ Len( aAux ), COL_EMISSAO  ] := DTOC( STOD( Qry1->( D1_EMISSAO ) ) )
		aAux[ Len( aAux ), COL_ITEM     ] := Qry1->( D1_ITEM  )
		aAux[ Len( aAux ), COL_QUANT    ] := Qry1->( D1_QUANT )
		//aAux[ Len( aAux ), COL_QTDFIX   ] := nQtdFix   
		aAux[ Len( aAux ), COL_VUNIT    ] := Qry1->( D1_VUNIT )
		aAux[ Len( aAux ), COL_VTOTAL   ] := Qry1->( D1_TOTAL )
		aAux[ Len( aAux ), COL_SALDO    ] := Qry1->( D1_SALDO ) //- nQtdFix
		aAux[ Len( aAux ), COL_DISTRIB  ] := 0
		aAux[ Len( aAux ), COL_VDISTR   ] := 0
		aAux[ Len( aAux ), COL_VAZIO    ] := ""
		aAux[ Len( aAux ), COL_LOTECTL  ] := Qry1->( D1_LOTECTL )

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

	oBrowse:AddColumn( TCColumn():New( ""               , { || IIf( aAux[oBrowse:nAt, COL_MARK ] == "1", oStX, oStO ) }                         ,,,,"CENTER"    , 040,.t.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Serie"          , { || aAux[ oBrowse:nAt, COL_SERIE                     ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Numero"         , { || aAux[ oBrowse:nAt, COL_DOC                       ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Emissao"        , { || aAux[ oBrowse:nAt, COL_EMISSAO                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Item"           , { || aAux[ oBrowse:nAt, COL_ITEM                      ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Lote"           , { || aAux[ oBrowse:nAt, COL_LOTECTL                   ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Quantidade"     , { || Transform( aAux[ oBrowse:nAt, COL_QUANT          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	//oBrowse:AddColumn( TCColumn():New( "Qtd. Fixada"    , { || Transform( aAux[ oBrowse:nAt, COL_QTDFIX      ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT" ,  ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Unit."     , { || Transform( aAux[ oBrowse:nAt, COL_VUNIT          ], "@E 9,999,999.999999" ) }    ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Total"     , { || Transform( aAux[ oBrowse:nAt, COL_VTOTAL         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Saldo"          , { || Transform( aAux[ oBrowse:nAt, COL_SALDO          ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( "Vlr. Distrib."  , { || Transform( aAux[ oBrowse:nAt, COL_VDISTR         ], "@E 999,999,999,999.99" ) }  ,,,,"RIGHT"     ,    ,.f.,.t.,,,,.f.,) )
	oBrowse:AddColumn( TCColumn():New( " "              , { || aAux[ oBrowse:nAt, COL_VAZIO                     ] }                             ,,,,"LEFT"      ,    ,.f.,.t.,,,,.f.,) )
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
@Uso:       ARMA249 - Documentos de saída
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
@Uso:       ARMA249 - Documentos de saída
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

/** {Protheus.doc} OGXVerific
Funcao para impedir a alteração de registros de Pedido de Compra/Venda gerados a partir do Gestor de Entidades
@param:     Nil
@author:    Marcos Wagner Jr.
@since:     07/06/2017
@Uso:       MATA120 - Pedidos de Compra
*/

Function OGXVerific(cFuncMata,lAlteracao,lExclusao)
	Default lAlteracao := .t.
	Default lExclusao  := .t.
	
	If cPaisLoc == "PAR"
		If (lAlteracao .OR. lExclusao) .AND. !(IsIncallStack("OGA450")) .AND.; 
		((cFuncMata == "MATA120" .AND. !Empty(SC7->C7_CODOPG)) .OR. (cFuncMata == "MATA410" .AND. !Empty(SC5->C5_CODOPG)))
			If cFuncMata == "MATA120"
				Help(1," ","HELP",,STR0030,3,0) //"Não é permitida a Alteração/Exclusão dos Pedidos de Compra gerados pelo Gestor de Entidades!"
			ElseIf cFuncMata == "MATA410"
				Help(1," ","HELP",,STR0031,3,0) //"Não é permitida a Alteração/Exclusão dos Pedidos de Venda gerados pelo Gestor de Entidades!"
			EndIf
	
			Return .f.
	
		EndIf
	EndIf

Return .t.