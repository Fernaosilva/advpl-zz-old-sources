#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRemito
Extrator para a tabela fato Remito do Projeto Extrator TOTVS B.I.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------
function BIXRemito(aParam)

// processa a tabela de Remito
BIXRemito():BIXRemito(aParam)

return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRemito
Classe do extrator para a tabela fato Remito do Projeto Extrator TOTVS B.I.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXRemito from BIXProcess

method BIXRemito() constructor
method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRemito
Construtor do extrator para a tabela fato Remito do Projeto Extrator TOTVS B.I.

@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXRemito(aParam) class BIXRemito
	Local aFKs := {}
	
	aAdd( aFKs, {"HHA_FAMCOM"	, "ACU"} )
	aAdd( aFKs, {"HHA_CLIENT"	, "SA1"} )
	aAdd( aFKs, {"HHA_REPRES"	, "SA3"} )
	aAdd( aFKs, {"HHA_TRANSP"	, "SA4"} )
	aAdd( aFKs, {"HHA_ITEM"		, "SB1"} )
	aAdd( aFKs, {"HHA_GRPEST"	, "SBM"} )
	aAdd( aFKs, {"HHA_CONDPG"	, "SE4"} )
	aAdd( aFKs, {"HHA_TABPCO"	, "DA0"} )
	aAdd( aFKs, {"HHA_REGCOM"	, "ACY"} )
	aAdd( aFKs, {"HHA_UNITEM"	, "SAH"} )
	aAdd( aFKs, {"HHA_NATOPR"   , "SF4"})
	aAdd( aFKs, {"HHA_PRDUTO"	, LK_EMPTY})
	aAdd( aFKs, {"HHA_CANALV"	, LK_EMPTY})
	aAdd( aFKs, {"HHA_REFER"    , LK_EMPTY})
	aAdd( aFKs, {"HHA_ROTA"     , LK_EMPTY})
	
	If AliasInDic("CC2")
		aAdd( aFKs, {"HHA_REGIAO", "CC2"} )
	EndIf
	
	::BIXProcess(aParam, aFKs, "HHA")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author      Márcia Junko
@version     P11 
@since       03/12/2014
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRemito
	Local aVldACV		:= {}
	Local aVldSA1		:= {}
	Local aVldSB1		:= {} 
	Local aVldSC5	   	:= {}
	Local aVldHHA		:= {}
	Local aVldReg		:= {}
	Local aExcessao	:= {}
	Local aMoedas		:= BIXGetMoeFato(::cTabStage)
	Local aCFOP     	:= XFUNCFRec()
	Local cMoeda		:= ""      
	Local cMsg			:= ""
	Local nInd       	:= 1 
	Local nDuplicata	:= 0
	Local nQtdDuplic	:= 0
	Local nComisFat	:= 0 
	Local nFatLiq		:= 0
	Local cGRPCLI		:= LK_EMPTY
	Local lDescSai	:= Iif( GetMv("MV_DESCSAI") == "1", .T., .F. )	// Define se visualiza o preço de venda com desconto 
	Local nVlFatLiq	:= 0					// Valor Faturamento líquido 
	Local nTxMoeda	:= 0
	Local lBra			:= cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local nRecSD2		:= 0
	Local nQFATIT		:= 0
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.

	Private cRetAlias := getNextAlias()  
			
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}            , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial   	
	                   
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)        
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->D2_CLIENTE","(cRetAlias)->D2_LOJA"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}             , ID_MSGGRUCL , {"ACY_GRPVEN"}       , .T. } ) // Dimensão Região Comercial	
	                     
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)  
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D2_COD"}        , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}				   , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque  
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}        , ID_MSGFAMMA , {"HHA_FAMMAT"}       , .T. } ) // Dimensão Família Material   
  	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->D2_UM"}         , ID_MSGUNITEM  , {"AH_UNIMED"}             , .T. } ) // Dimensão Unid. Medida Item
	
	// Array contendo as informações de validação dos Lookups (Dependência do SC5)
	aAdd(aVldSC5, { "DA0" , 1 , {"SC5->C5_TABELA"}				, ID_MSGTABPR , {"DA0_CODTAB"}     	, .T. } ) // Dimensão Tabela de Preço
	
	// Array contendo as informações de validação dos Lookups (Fato)	              
	aAdd(aVldHHA, { "SA4" , 1 , {"(cRetAlias)->F2_TRANSP"}		, ID_MSGTRANS , {"A4_COD"}           , .T. } ) // Dimensão Transportadora    
	aAdd(aVldHHA, { "SE4" , 1 , {"(cRetAlias)->F2_COND"}		, ID_MSGCONPG , {"E4_CODIGO"}        , .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHHA, { "SA3" , 1 , {"(cRetAlias)->F2_VEND1"}		, ID_MSGREPRE , {"A3_COD"}           , .T. } ) // Dimensão Representante 
	aAdd(aVldHHA, { "SX5" , 1 , {"'13'","(cRetAlias)->D2_CF"}	, ID_MSGCFOP  , {"HHA_CFOP"}         , .T. } ) // Dimensão CFOP
	aAdd(aVldHHA, { "SF4" , 1 , {"(cRetAlias)->D2_TES"}	        , ID_MSGNATOPR, {"F4_CODIGO"}   	 , .T. } ) // Dimensão Natureza da Operação	
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}            , ID_MSGMICRE , {"HHA_MICREG"}       , .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HHA_REGIAO"}, .T. } ) // Dimensão Região	
		
	chkfile("SD2") // Itens de Venda da NF
	SD2->( dbSetOrder(5) ) // D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ

	chkfile("SF2") // Cabeþalho das NF de Saida    
	SF2->( dbSetOrder(1) ) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
	
	chkfile("SB1") // Produto (Item)
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD 
	
	chkfile("SA1") // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA
	
	chkfile("ACV") // Categoria x Grupo ou Produto
	ACV->( dbSetOrder(5) ) // ACV_FILIAL+ACV_CODPRO+ACV_CATEGO	

	chkfile("SA3") // Vendedores
	SA3->( dbSetOrder(1) ) // A3_FILIAL+A3_COD       
	
	chkfile("SC5") 
	SC5->( dbSetOrder(1) ) 
	
	chkfile("SC6") 
	SC6->( dbSetOrder(1) ) 
	
	chkfile("SF4") 
	SF4->( dbSetOrder(1) ) 
	
	chkfile("SE1")                                                     
	SE1->( dbSetOrder(2) )

	BIXLogMsgRej("BIXRemito", GetMsg(ID_MSGINIEXTR) + " SD2." + CRLF)  

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
		
	While (cRetAlias)->(! EoF() )
	  	If lBra .And. At(AllTrim((cRetAlias)->D2_CF) , aCFOP[1]) == 0
			(cRetAlias)->(DbSkip()) 
			Loop                
	   	EndIf

		If !IsRemito(1,'(cRetAlias)->D2_TIPODOC')
			(cRetAlias)->(dBSkip())
			Loop
		Endif

	    cMsg := GetMsg(ID_MSGANINS) + AllTrim((cRetAlias)->D2_DOC) + " - Item: " + AllTrim((cRetAlias)->D2_ITEM) + " Recno: " + AllTrim(Str((cRetAlias)->ID))

	 	aExcessao[1][6] := .T.
	 	aVldReg[1][6] := .T. 
		cGRPCLI	:= LK_EMPTY
		nTxMoeda 	:= 0
		nRecSD2  	:= 0
		nQFatIt	:= 0

		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------			
		If cPaisLoc != "BRA" .Or. lTxMoeda
			nTxMoeda := (cRetAlias)->F2_TXMOEDA 
		EndIf   			
						   		
   		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		If( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->D2_CLIENTE + (cRetAlias)->D2_LOJA ) )
			cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )

			//-------------------------------------------------------------------
			// Valida o relacionamento com a microregião.  
			//-------------------------------------------------------------------
			If Empty(SA1->A1_REGIAO)
				AEval(aExcessao,{|x,i| aExcessao[i][6] := .F. })
			EndIf 
			
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA1', 'HHA', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )
		Else
			aExcessao[1][6] := .F.
			aVldReg[1][6] := .F.
		EndIf  
 			
		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->D2_COD )                
		BIXVldIntegridade( cAlias, @aVldSC5, "SC5", xFilial("SC5") + (cRetAlias)->D2_PEDIDO )
		BIXVldIntegridade( cAlias, @aVldSB1 )
		BIXVldIntegridade( cAlias, @aVldHHA )        
		
		BIXCriaLog({aVldHHA, aVldSB1, aVldACV, aVldSA1, aVldReg, aVldSC5, aExcessao} , cMsg)
	                  
		// Qtde Faturada Item
		nRecSD2 := SD2->(recno())
		SD2->( dbSetOrder(9) ) // D2_CLIENTE + D2_LOJA + D2_SERIREM + D2_REMITO + D2_ITEMREM
		If SD2->(MsSeek(xFilial("SD2") + (cRetAlias)->D2_CLIENTE + (cRetAlias)->D2_LOJA + (cRetAlias)->D2_SERIE + (cRetAlias)->D2_DOC + (cRetAlias)->D2_ITEM))
			nQFATIT := (cRetAlias)->D2_QUANT
		Else
			nQFATIT := NUM_EMPTY			
		EndIf
		SD2->(DbGoto(nRecSD2))
		SD2->( dbSetOrder(5) ) // D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ
			
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
			(cAlias)->( dbAppend() )
		
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldHHA) // Grava Lookup da fato
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HHA_MOEDA	 := cMoeda
			(cAlias)->HHA_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
		
			// Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HHA_MICREG := BIXDoPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HHA_MICREG := BIXDoPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf
		
			(cAlias)->HHA_DTSANF := IIf(!Empty((cRetAlias)->F2_EMISSAO), (cRetAlias)->F2_EMISSAO, DATE_EMPTY)
			
			(cAlias)->HHA_TRARED := BIXDoPkOrigem({{"A4_COD", (cRetAlias)->F2_REDESP }}, "SA4")     // Transportadora Redespacho
		
			// Atributos - Dimensão Degeneradas
			(cAlias)->HHA_DATA	 := IIf(!Empty((cRetAlias)->F2_EMISSAO),(cRetAlias)->F2_EMISSAO,DATE_EMPTY) // Data da Emissão da Nota Fiscal
			(cAlias)->HHA_SERNF	 := (cRetAlias)->F2_SERIE				           // Série da Nota Fiscal
			(cAlias)->HHA_NUMNF	 := (cRetAlias)->F2_DOC								// Número da Nota Fiscal
			(cAlias)->HHA_PEDIDO := (cRetAlias)->D2_PEDIDO							// Número do Pedido de Venda
			(cAlias)->HHA_NMITNF := (cRetAlias)->D2_ITEM								// Número do Item
			(cAlias)->HHA_TPFRET := (cRetAlias)->F2_TPFRETE							// Tipo de Frete
			(cAlias)->HHA_TPNOTA := (cRetAlias)->D2_TIPO								// Tipo de Nota Fiscal
			(cAlias)->HHA_TPCPIT := DESC_EMPTY											// Tipo de Item da Nota Fiscal
			(cAlias)->HHA_REMITO := (cRetAlias)->D2_REMITO							// Remito
			(cAlias)->HHA_SERREM := (cRetAlias)->D2_SERIREM							// Serie Remito
			(cAlias)->HHA_ITEREM := (cRetAlias)->D2_ITEMREM							// Item Remito
			
			// Qtde Prazo Duplicata
			(cAlias)->HHA_QPRZDP := (nDuplicata/nQtdDuplic)
			
			// Item Baixa Estoque?
			If SF4->(MsSeek(xFilial("SF4") + (cRetAlias)->D2_TES ))
				(cAlias)->HHA_FBXEST := SF4->F4_ESTOQUE
				(cAlias)->HHA_FGERDP := SF4->F4_DUPLIC
			Else
				(cAlias)->HHA_FBXEST := DESC_EMPTY
				(cAlias)->HHA_FGERDP := DESC_EMPTY
			EndIf
		
			// Indicadores
			(cAlias)->HHA_QFATFM := NUM_EMPTY			                            // Qtde Faturada Familia Material
			(cAlias)->HHA_QFATFC := NUM_EMPTY			                            // Qtde Faturada Familia Comercial
			(cAlias)->HHA_QPDREM := (cRetAlias)->D2_QUANT		                     // Qtde Faturada Remito
			
			(cAlias)->HHA_QFATIT := nQFATIT		                                   // Qtde Faturada Item
			
			(cAlias)->HHA_QTPESL := ((cRetAlias)->D2_PESO * (cRetAlias)->D2_QUANT)// Peso Líquido
			(cAlias)->HHA_QTPESB := (SB1->B1_PESBRU * (cRetAlias)->D2_QUANT)      // Peso Bruto
			(cAlias)->HHA_VRECFI := NUM_EMPTY                                     // Vl Receita Financeira
			(cAlias)->HHA_VFATOT := BIXConvMoeda((cRetAlias)->D2_TOTAL, (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)     // Vl Faturamento Total
			(cAlias)->HHA_VCMFAT := BIXConvMoeda(nComisFat,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)          // Vl Comissão Faturamento
			(cAlias)->HHA_VLCSFT := &("(cRetAlias)->D2_CUSTO" + cMoeda)				// Vl Custo Faturamento
			(cAlias)->HHA_VCTCTB := &("(cRetAlias)->D2_CUSTO" + cMoeda)  		  	// Vl Custo Contábil				
			(cAlias)->HHA_VFRTNF := BIXConvMoeda((cRetAlias)->D2_VALFRE  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Frete NF
			(cAlias)->HHA_VLDESF := BIXConvMoeda((cRetAlias)->D2_DESCON  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Desconto Faturamento
			(cAlias)->HHA_VDESPE := BIXConvMoeda((cRetAlias)->D2_DESPESA , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Despesas
			(cAlias)->HHA_VFATME := BIXConvMoeda((cRetAlias)->D2_TOTAL   , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Faturamento Mercadoria
		
			If lDescSai
				nVlFatLiq := (cRetAlias)->D2_TOTAL - (cRetAlias)->D2_DESCON
			Else
				nVlFatLiq := (cRetAlias)->D2_TOTAL
			EndIf													

			(cAlias)->HHA_VFATLQ := BIXConvMoeda(nVlFatLiq, (cRetAlias)->F2_MOEDA, cMoeda, (cRetAlias)->D2_EMISSAO, nTxMoeda) // Vl Faturamento Líquido
		Next nInd
	
		(cRetAlias)->( DbSkip() )  
	EndDo
	(cRetAlias)->( DBCloseArea() )
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela DTC 
(Doc. Cliente para Transporte) da filial corrente.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author      Márcia Junko
@version     P11 
@since       03/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""
	Local lBra		:= cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	
	If lBra
		cQuery := "SELECT D2_CLIENTE, D2_LOJA, D2_COD, D2_CF, D2_TIPODOC, " 
		cQuery += "   D2_DOC, D2_SERIE, D2_ITEM, D2_COD, D2_PEDIDO, D2_TES, "
		cQuery += "   D2_TIPO, D2_TOTAL, D2_QUANT, D2_PESO, D2_EMISSAO, "
		cQuery += "   D2_CUSTO1, D2_CUSTO2, D2_CUSTO3, D2_CUSTO4, D2_CUSTO5, "
		cQuery += "   D2_VALFRE, D2_DESCON, D2_DESPESA, D2_VALISS, D2_ICMSRET, " 
		cQuery += "   D2_VALIRRF, D2_VALINS, D2_VALIMP6, D2_VALIMP5, "
		cQuery += "   D2_VALICM, D2_VALIPI, D2_UM, D2_PRUNIT, D2_LOCAL, "
		cQuery += "   D2_REMITO, D2_SERIREM, D2_ITEMREM, SD2.R_E_C_N_O_ ID, "
	Else
		// Colocado para trazer todos os campos no MI, pois vários campos 
		// podem ser selecionados para realizar o cálculo dos impostos 	
		cQuery := "SELECT SD2.R_E_C_N_O_ ID, SD2.*, "
	EndIf 
	
	cQuery += "   F2_SERIE, F2_DOC, F2_EMISSAO, F2_TPFRETE, F2_REDESP, "
	cQuery += "   F2_MOEDA, F2_TXMOEDA, F2_TRANSP, F2_COND, F2_VEND1, "
	cQuery += "   B1_GRUPO, B1_TIPO "
	cQuery += "FROM " + RetSQLName("SD2") + " SD2 "
	cQuery += "INNER JOIN " + RetSqlName("SF2") + " SF2 "
	cQuery += "ON F2_FILIAL = '" + xFilial("SF2") + "' "
	cQuery += "   AND F2_DOC = D2_DOC " 
	cQuery += "   AND F2_SERIE = D2_SERIE "
	cQuery += "   AND F2_CLIENTE = D2_CLIENTE "
	cQuery += "   AND F2_LOJA = D2_LOJA "
	cQuery += "   AND SF2.D_E_L_E_T_ = ' ' "
	cQuery += "INNER JOIN " + RetSqlName("SB1") + " SB1 "
	cQuery += "ON B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery += "   AND B1_COD = D2_COD "
	cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE D2_FILIAL = '" + xFilial("SD2") + "' " 	
	cQuery += "AND D2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	cQuery += "AND D2_TIPO <> 'D' AND SD2.D_E_L_E_T_ = ' '"  
		
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "D2_EMISSAO", "D", 8, 0 ) 		
	TcSetField( cRetAlias, "F2_EMISSAO", "D", 8, 0 )
Return NIL