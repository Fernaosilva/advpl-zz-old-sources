#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompDev
Extrator para Devolução de Compras do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------
function BIXCompDev(aParam)

	// processa a tabela de Compras Carteira
	BIXCompDev():BIXCompDev(aParam)

return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompDev
Classe do extrator da fato Devolução de Compras do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCompDev from BIXProcess

	method BIXCompDev() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompDev
Classe do extrator da fato Devolução de Compras do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCompDev(aParam) class BIXCompDev
	Local aFKs := {}

	aAdd( aFKs , { "HKL_FORNEC"	, "SA2" })
	aAdd( aFKs , { "HKL_TRANSP"	, "SA4" })
	aAdd( aFKs , { "HKL_GRPEST"	, "SBM" })
	aAdd( aFKs , { "HKL_ITEM"	, "SB1" })
	aAdd( aFKs , { "HKL_CONDPG"	, "SE4" })
	aAdd( aFKs , { "HKL_CCUSTO"	, "CTT" })
	aAdd( aFKs , { "HKL_FAMCOM"	, "ACU" })
	aAdd( aFKs , { "HKL_NATOPR"	, "SF4" })
	aAdd( aFKs , { "HKL_UNITEM"	, "SAH" })
	aAdd( aFKs , { "HKL_CFOP"	, "SX5" })
	aAdd( aFKs , { "HKL_FAMMAT"	, "SX5"})
	aAdd( aFKs , { "HKL_GRPFOR" , "SX5"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKL_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HKL_REGIAO", "SX5"} )	
	EndIf
	aAdd( aFKs , { "HKL_CMPRDR"	, LK_EMPTY })
	aAdd( aFKs , { "HKL_PLCCST"	, LK_EMPTY })
	aAdd( aFKs , { "HKL_REFER"	, LK_EMPTY })
	aAdd( aFKs , { "HKL_NATCMP"	, LK_EMPTY })

	::BIXProcess(aParam, aFKs, "HKL")

return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11
@since   22/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCompDev
	Local aVldSD1   := {}
	Local aVldSA2   := {}
	Local aVldACV   := {}
	Local aVldSF1   := {}
	Local aVldSB1   := {}
	Local aVldHKL   := {}
	Local aVldReg	 := {}
	Local aMoedas	:= BIXGetMxF(::cTabStage)
	Local cMoeda	:= ""
	Local cMsg      := ""
	Local nInd      := 1
	Local nMoedaAux := 1
	Local lValid    := .F.
	Local nTxMoeda 	:= 0
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.

	// Array contendo as informações de validação dos Lookups (Dependência do SD1)
	aAdd(aVldSD1, { "CTT" , 1 , {"SD1->D1_CC"},  "HJ5" , {"CTT_CUSTO"} , .T. } ) // Dimensão Centro de Custo

	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SA2" , 1 , {"SD2->D2_CLIENTE", "SD2->D2_LOJA"} , "HKJ" , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'", "SA2->A2_GRUPO"}, "HGE" , {"HKL_GRPFOR"}, .T. } ) // Dimensão Grupo Fornecedor

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial

	// Array contendo as informações de validação dos Lookups (Dependência do SF1)
	aAdd(aVldSF1, { "SA4" , 1 , {"SF1->F1_TRANSP"}, "HJ2" , {"A4_COD"}     , .T. } ) // Dimensão Transportadora
	aAdd(aVldSF1, { "SE4" , 1 , {"SF1->F1_COND"}  , "HJA" , {"E4_CODIGO"}  , .T. } ) // Dimensão Condição de Pagamento

	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"SD2->D2_COD"}         , "HJ8" , {"B1_COD"}     , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"} , "HG2" , {"HKL_FAMMAT"} , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}       , "HG3" , {"BM_GRUPO"}   , .T. } ) // Dimensão Grupo de Estoque
	aAdd(aVldSB1, { "SAH" , 1 , {"SD2->D2_UM"}        	, "HHW" , {"AH_UNIMED"}  , .T. } ) // Dimensão Unid. Medida Item

	aAdd(aVldHKL, { "SX5" , 1 , {"'13'","SD2->D2_CF"}, "HG0" , {"HKL_CFOP"}		, .T. } ) // Dimensão CFOP
	aAdd(aVldHKL, { "SF4" , 1 , {"SD2->D2_TES"}	     , "HJ9" , {"F4_CODIGO"}  	, .T. } ) // Dimensão Natureza da Operação

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA2->A2_EST"}, "HJB", {"HKL_REGIAO"}, .T. } ) // Dimensão Regiao 
		
	ChkFile("SD2") // Itens de Venda da NF
	SD2->( dbSetOrder(5) ) // D2_FILIAL + DTOS(D2_EMISSAO) + D2_NUMSEQ

	ChkFile("ACV")
	ACV->( dbSetOrder(5) )

	ChkFile("SA2") // Fornecedor
	SA2->( dbSetOrder(1) )

	ChkFile("SF1") // Cabecalho das NF de Entrada
	SF1->( dbSetOrder(1) )

	ChkFile("SF2") // Cabecalho das NF de Saída
	SF2->( dbSetOrder(2) )

	ChkFile("SD1") // Itens das NF de Entrada
	SD1->( dbSetOrder(2) )

	ChkFile("SB1") // Produto (Item)
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD

	ChkFile("SC7")
	SC7->( dbSetOrder(1) ) // C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN

	ChkFile("SC1")
	SC1->( dbSetOrder(1) ) // C1_FILIAL+C1_NUM+C1_ITEM

	SD2->( dbSeek( xFilial("SD2") + cDataDe, .T.) )

	While SD2->(! EoF() ) .And.	SD2->D2_FILIAL == xFilial("SD2") .And.	SD2->D2_EMISSAO <= StoD(cDataAte)
		If !(SD2->D2_ORIGLAN == 'LF') .And. SD2->D2_TIPO == 'D'
			lValid := .F.                          
			aVldReg[1][6] := .T.
			nTxMoeda := 0
  			
			//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//------------------------------------------------------------------- 
			If( BIXVldIntegridade( cAlias, @aVldSD1, "SD1", xFilial("SD1") + SD2->D2_COD + SD2->D2_NFORI + SD2->D2_SERIORI + SD2->D2_CLIENTE + SD2->D2_LOJA ) )
				lValid := .T.
			EndIf
        
			If BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + SD2->D2_CLIENTE + SD2->D2_LOJA )
				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegGeo( 'SA2', 'HKL', SA2->A2_EST, SA2->A2_COD_MUN, SA2->A2_PAIS )
				BIXVldIntegridade( cAlias, @aVldReg )
			Else
				aVldReg[1][6] := .F.
			Endif
							
			BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + SD2->D2_COD )
			BIXVldIntegridade( cAlias, @aVldSF1, "SF1", xFilial("SF1") + SD2->D2_NFORI + SD2->D2_SERIORI + SD2->D2_CLIENTE + SD2->D2_LOJA )
			BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + SD2->D2_COD )
			BIXVldIntegridade( cAlias, @aVldHKL )
			
			nMoedaAux := 1
			If SF2->( dbSeek( xFilial("SF2") + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_DOC + SD2->D2_SERIE ) ) .And. SF2->F2_MOEDA > 0
				nMoedaAux := SF2->F2_MOEDA
				
				//-------------------------------------------------------------------
				// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
				// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
				// a taxa usada para a operação, caso seja ZERO deve ser considerada 
				// a cotação da moeda para o dia.
				//-------------------------------------------------------------------					
				If cPaisLoc != "BRA" .Or. lTxMoeda
					nTxMoeda := SF2->F2_TXMOEDA
				Endif				
			EndIf

			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd][1]

				(cAlias)->( dbAppend() )

				BIXGravaLookUp(cAlias, aVldHKL) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldSB1) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldSF1) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldACV) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldSA2) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldSD1) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

				(cAlias)->HKL_NUMNF  := SD2->D2_DOC   // Nota Fiscal de Devolução
				(cAlias)->HKL_SERNF  := SerieNFID("SD2", 2, "D2_SERIE") // Série da Nota Fiscal
				(cAlias)->HKL_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
				(cAlias)->HKL_SITCMP := "D"           // Dimensao Situacao Compra
				(cAlias)->HKL_NUMPRG := NUM_EMPTY     // Numero Programacao
				(cAlias)->HKL_EMERG  := DESC_EMPTY    // Pedido Emergencial

		        (cAlias)->HKL_REMITO := SD2->D2_REMITO  //Remito
		        (cAlias)->HKL_SERREM := SerieNFID("SD2", 2, "D2_SERIREM") //Serie Remito
		        (cAlias)->HKL_ITEREM := SD2->D2_ITEMREM //Item Remito
				
				If lValid
					(cAlias)->HKL_PEDIDO := SD1->D1_PEDIDO // Número do Pedido de Compra
					(cAlias)->HKL_SEQCIA := SD1->D1_ITEMPC // Seqüência

					If SC7->( dbSeek( xFilial("SC7") + SD1->D1_PEDIDO + SD1->D1_ITEMPC  ) )
						If SC1->( dbSeek( xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC  ) )
							(cAlias)->HKL_ORDEM := SC1->C1_NUM  // Ordem de Compra
						EndIf
					EndIf
				EndIf

				// Indicadores
				(cAlias)->HKL_DATA   := IIf(!Empty(SD2->D2_EMISSAO),SD2->D2_EMISSAO,DATE_EMPTY)      // Data de Devolução do Pedido de Compra
				(cAlias)->HKL_QDEVOL := SD2->D2_QUANT                                                // Qtde Devolvida
				(cAlias)->HKL_QDVFMT := 0                                                            // Qtde Devolvida Familia Material
				(cAlias)->HKL_QORDDV := 1                                                            // Qtde Ordens Devolvidas
				(cAlias)->HKL_VDEVOL := BIXConvValor(SD2->D2_TOTAL,nMoedaAux,cMoeda,SD2->D2_EMISSAO, nTxMoeda) // Vl Devolvido
			Next nInd
		EndIf
		SD2->( dbSkip() )
	EndDo
Return
