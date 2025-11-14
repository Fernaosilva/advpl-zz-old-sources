#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRemito
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Function BIXRemito( aParameter )
	BIXRemito():BIXRemito( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRemito
Classe do extrator para a tabela fato Remito.

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Class BIXRemito from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXRemito() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   01/02/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXRemito
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   01/02/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXRemito
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   01/02/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXRemito 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")

	aAdd( aFields, {"HHA_ESTABL",	"C",	32,	 0, UK} ) // Estabelecimento
	aAdd( aFields, {"HHA_PRDUTO",	"C",	32,	 0, UK} ) // Produto Comercial
	aAdd( aFields, {"HHA_CANALV",	"C",	32,	 0, UK} ) // Canal Venda
	aAdd( aFields, {"HHA_REFER",	"C",	32,	 0, UK} ) // Referência
	aAdd( aFields, {"HHA_ROTA",		"C",	32,	 0, UK} ) // Rota
	aAdd( aFields, {"HHA_MOEDA",	"C",	32,	 0, UK} ) // Moeda
	aAdd( aFields, {"HHA_MICREG",	"C",	32,	 0, UK} ) // Microrregião
	aAdd( aFields, {"HHA_TRARED",	"C",	32,	 0, UK} ) // Redes de Transporte
	aAdd( aFields, {"HHA_GRPCLI",	"C",	32,	 0, UK} ) // Grp Cliente
	aAdd( aFields, {"HHA_EMPRES",	"C",	32,	 0, UK} ) // Empresa
	aAdd( aFields, {"HHA_UNDNEG",	"C",	32,	 0, UK} ) // Unidade de Negócio
	aAdd( aFields, {"HHA_REGIAO",	"C",	32,	 0, FK, cRegion} ) //"Região"
	aAdd( aFields, {"HHA_FAMCOM",	"C",	32,	 0, FK, "ACU"} ) // Família Comercial
	aAdd( aFields, {"HHA_CLIENT",	"C",	32,	 0, FK, "SA1"} ) // Cliente
	aAdd( aFields, {"HHA_REPRES",	"C",	32,	 0, FK, "SA3"} ) // Representante
	aAdd( aFields, {"HHA_TRANSP",	"C",	32,	 0, FK, "SA4"} ) // Transportadora
	aAdd( aFields, {"HHA_ITEM",		"C",	32,	 0, FK, "SB1"} ) // Item
	aAdd( aFields, {"HHA_GRPEST",	"C",	32,	 0, FK, "SBM"} ) // Grupo Estado
	aAdd( aFields, {"HHA_CONDPG",	"C",	32,	 0, FK, "SE4"} ) // Condição de pagamento
	aAdd( aFields, {"HHA_TABPCO",	"C",	32,	 0, FK, "DA0"} ) // Tab Preco
	aAdd( aFields, {"HHA_REGCOM",	"C",	32,	 0, FK, "ACY"} ) // Região Comercial
	aAdd( aFields, {"HHA_UNITEM",	"C",	32,	 0, FK, "SAH"} ) // Unidade de Medida do Item
	aAdd( aFields, {"HHA_NATOPR",	"C",	32,	 0, FK, "SF4"} ) // Natureza da Operação
	aAdd( aFields, {"HHA_CFOP",		"C",	32,	 0, FK, "SX5"} ) // CFOP
	aAdd( aFields, {"HHA_FAMMAT",	"C",	32,	 0, FK, "SX5"} ) // Família Material

	aAdd( aFields, {"HHA_SERNF",	"C",	08,	 0} ) // Sr Nota Fisc
	aAdd( aFields, {"HHA_NUMNF",	"C",	35,	 0} ) // Numero NF
	aAdd( aFields, {"HHA_NMITNF",	"C",	10,	 0} ) // Numero Item
	aAdd( aFields, {"HHA_REMITO",	"C",	13,	 0} ) // Numero Remito
	aAdd( aFields, {"HHA_SERREM",	"C",	03,	 0} ) // Serie Remito
	aAdd( aFields, {"HHA_ITEREM",	"C",	04,	 0} ) // Item do Remito
	aAdd( aFields, {"HHA_PEDIDO",	"C",	12,	 0} ) // Numero Pedido Venda
	aAdd( aFields, {"HHA_FGERDP",	"C",	01,	 0} ) // Item Gera Duplicata
	aAdd( aFields, {"HHA_TPFRET",	"C",	03,	 0} ) // Tipo de Frete
	aAdd( aFields, {"HHA_TPNOTA",	"C",	20,	 0} ) // Tipo de Nota
	aAdd( aFields, {"HHA_FBXEST",	"C",	01,	 0} ) // Item Baixa
	aAdd( aFields, {"HHA_TPCPIT",	"C",	20,	 0} ) // Tipo de Item
	aAdd( aFields, {"HHA_DATA", 	"D",	08,	 0} ) // Data Emis NF
	aAdd( aFields, {"HHA_DTSANF", 	"D",	08,	 0} ) // Dt Saida NF	
	aAdd( aFields, {"HHA_VFATOT",	"N",	16,	 2} ) // Vl Tot Fat
	aAdd( aFields, {"HHA_VCMFAT",	"N",	16,	 2} ) // Vl Coms Fat
	aAdd( aFields, {"HHA_VLCSFT",	"N",	16,	 2} ) // Vl Custo Fat
	aAdd( aFields, {"HHA_VLDESF",	"N",	16,	 2} ) // Vl Desc Fat
	aAdd( aFields, {"HHA_VRECFI",	"N",	16,	 2} ) // Vl Rec Fatur
	aAdd( aFields, {"HHA_VFRTNF",	"N",	16,	 2} ) // Vl Frete NF
	aAdd( aFields, {"HHA_VDESPE",	"N",	16,	 2} ) // Vl Despesas
	aAdd( aFields, {"HHA_VFATME",	"N",	16,	 2} ) // Vl Fat Merca
	aAdd( aFields, {"HHA_VFATLQ",	"N",	16,	 2} ) // Vl Fat Liq
	aAdd( aFields, {"HHA_VCTCTB",	"N",	16,	 2} ) // Vl  Custo Co
	aAdd( aFields, {"HHA_QFATIT",	"N",	16,	 4} ) // Qtde Faturada
	aAdd( aFields, {"HHA_QFATFM",	"N",	16,	 4} ) // Qnt Fat Familia
	aAdd( aFields, {"HHA_QFATFC",	"N",	16,	 4} ) // Qnt Fam Comercial
	aAdd( aFields, {"HHA_QPDREM",	"N",	16,	 4} ) // Qtde Pedida
	aAdd( aFields, {"HHA_QPRZDP",	"N",	16,	 4} ) // Qtde Prazo D
	aAdd( aFields, {"HHA_QTPESL",	"N",	16,	 4} ) // Peso Líquido
	aAdd( aFields, {"HHA_QTPESB",	"N",	16,	 4} ) // Peso Bruto

	aAdd( aIndexes, {"HHA_ISTCIA", "HHA_LINPRO", "HHA_FILIAL"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRemito
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Method BIXRemito( aParameter ) class BIXRemito
	::BIXProcess( aParameter,, "HHA")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter, Data inicial de extração. 
@param cDataAte, caracter, Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRemito
	Local aVldACV		:= {}
	Local aVldSA1		:= {}
	Local aVldSB1		:= {} 
	Local aVldSC5	   	:= {}
	Local aVldHHA		:= {}
	Local aVldReg		:= {}
	Local aExcessao		:= {}
	Local aMoedas		:= BIXGetMxF(::cTabStage)
	Local aCFOP     	:= XFUNCFRec()
	Local cMoeda		:= ""      
	Local cMsg			:= ""
	Local nInd       	:= 1 
	Local nDuplicata	:= 0
	Local nQtdDuplic	:= 0
	Local nComisFat		:= 0 
	Local nFatLiq		:= 0
	Local cGRPCLI		:= LK_EMPTY
	Local lDescSai		:= Iif( GetMv("MV_DESCSAI") == "1", .T., .F. )	// Define se visualiza o preço de venda com desconto 
	Local nVlFatLiq		:= 0					// Valor Faturamento líquido 
	Local nTxMoeda		:= 0
	Local lBra			:= cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local nRecSD2		:= 0
	Local nQFATIT		:= 0
	Local lTxMoeda 		:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.

	Private cRetAlias := getNextAlias()  
			
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial   	
	                   
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)        
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->D2_CLIENTE","(cRetAlias)->D2_LOJA"} , "HJ7" , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}, "HJ0" , {"ACY_GRPVEN"}, .T. } ) // Dimensão Grupo de cliente	
	                     
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)  
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D2_COD"}	, "HJ8" , {"B1_COD"}    , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}		, "HG3" , {"BM_GRUPO"}  , .T. } ) // Dimensão Grupo de Estoque  
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"} , "HG2" , {"HHA_FAMMAT"}, .T. } ) // Dimensão Família Material   
  	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->D2_UM"}  , "HHW" , {"AH_UNIMED"} , .T. } ) // Dimensão Unid. Medida Item
	
	// Array contendo as informações de validação dos Lookups (Dependência do SC5)
	aAdd(aVldSC5, { "DA0" , 1 , {"SC5->C5_TABELA"}, "HGN" , {"DA0_CODTAB"}     	, .T. } ) // Dimensão Tabela de Preço
	
	// Array contendo as informações de validação dos Lookups (Fato)	              
	aAdd(aVldHHA, { "SA4" , 1 , {"(cRetAlias)->F2_TRANSP"}	 , "HJ2" , {"A4_COD"}   , .T. } ) // Dimensão Transportadora    
	aAdd(aVldHHA, { "SE4" , 1 , {"(cRetAlias)->F2_COND"}	 , "HJA" , {"E4_CODIGO"}, .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHHA, { "SA3" , 1 , {"(cRetAlias)->F2_VEND1"}	 , "HJC" , {"A3_COD"}   , .T. } ) // Dimensão Representante 
	aAdd(aVldHHA, { "SX5" , 1 , {"'13'","(cRetAlias)->D2_CF"}, "HG0" , {"HHA_CFOP"}	, .T. } ) // Dimensão CFOP
	aAdd(aVldHHA, { "SF4" , 1 , {"(cRetAlias)->D2_TES"}	     , "HJ9" , {"F4_CODIGO"}, .T. } ) // Dimensão Natureza da Operação	
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, "HGB" , {"HHA_MICREG"}, .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, "HJB", {"HHA_REGIAO"}, .T. } ) // Dimensão Região	

	SD2->( dbSetOrder(5) ) // D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ

	SF4->( dbSetOrder(1) )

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

	 	aExcessao[1][6] := .T. 
		aVldReg[1][6] 	:= .T.
		cGRPCLI			:= LK_EMPTY
		nTxMoeda 		:= 0
		nRecSD2  		:= 0
		nQFatIt			:= 0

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
			cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" ) 

			//-------------------------------------------------------------------
			// Valida o relacionamento com a microregião.  
			//-------------------------------------------------------------------
			If Empty(SA1->A1_REGIAO)
				AEval(aExcessao,{|x,i| aExcessao[i][6] := .F. })
			EndIf 
			
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HHA', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )
		Else
			aExcessao[1][6] := .F.
			aVldReg[1][6] := .F.
		EndIf  
 			
		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->D2_COD )                
		BIXVldIntegridade( cAlias, @aVldSC5, "SC5", xFilial("SC5") + (cRetAlias)->D2_PEDIDO )
		BIXVldIntegridade( cAlias, @aVldSB1 )
		BIXVldIntegridade( cAlias, @aVldHHA )        
		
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
			cMoeda := aMoedas[nInd][1]
			(cAlias)->( dbAppend() )
		
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldHHA) // Grava Lookup da fato
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HHA_MOEDA	 := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
			(cAlias)->HHA_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
		
			// Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HHA_MICREG := BIXBEPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HHA_MICREG := BIXBEPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf
		
			(cAlias)->HHA_DTSANF := IIf(!Empty((cRetAlias)->F2_EMISSAO), (cRetAlias)->F2_EMISSAO, DATE_EMPTY)
			
			(cAlias)->HHA_TRARED := BIXBEPkOrigem({{"A4_COD", (cRetAlias)->F2_REDESP }}, "SA4")     // Transportadora Redespacho
		
			// Atributos - Dimensão Degeneradas
			(cAlias)->HHA_DATA	 := IIf(!Empty((cRetAlias)->F2_EMISSAO),(cRetAlias)->F2_EMISSAO,DATE_EMPTY) // Data da Emissão da Nota Fiscal
			(cAlias)->HHA_SERNF	 := SerieNFID( cRetAlias, 2, "F2_SERIE") 			// Série da Nota Fiscal
			(cAlias)->HHA_NUMNF	 := (cRetAlias)->F2_DOC								// Número da Nota Fiscal
			(cAlias)->HHA_PEDIDO := (cRetAlias)->D2_PEDIDO							// Número do Pedido de Venda
			(cAlias)->HHA_NMITNF := (cRetAlias)->D2_ITEM								// Número do Item
			(cAlias)->HHA_TPFRET := (cRetAlias)->F2_TPFRETE							// Tipo de Frete
			(cAlias)->HHA_TPNOTA := (cRetAlias)->D2_TIPO								// Tipo de Nota Fiscal
			(cAlias)->HHA_TPCPIT := DESC_EMPTY											// Tipo de Item da Nota Fiscal
			(cAlias)->HHA_REMITO := (cRetAlias)->D2_REMITO							// Remito
			(cAlias)->HHA_SERREM := SerieNFID( cRetAlias, 2, "D2_SERIREM") 		// Serie Remito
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
			(cAlias)->HHA_VFATOT := BIXConvValor((cRetAlias)->D2_TOTAL, (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)     // Vl Faturamento Total
			(cAlias)->HHA_VCMFAT := BIXConvValor(nComisFat,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)          // Vl Comissão Faturamento
			(cAlias)->HHA_VLCSFT := &("(cRetAlias)->D2_CUSTO" + cMoeda)				// Vl Custo Faturamento
			(cAlias)->HHA_VCTCTB := &("(cRetAlias)->D2_CUSTO" + cMoeda)  		  	// Vl Custo Contábil				
			(cAlias)->HHA_VFRTNF := BIXConvValor((cRetAlias)->D2_VALFRE  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Frete NF
			(cAlias)->HHA_VLDESF := BIXConvValor((cRetAlias)->D2_DESCON  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Desconto Faturamento
			(cAlias)->HHA_VDESPE := BIXConvValor((cRetAlias)->D2_DESPESA , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Despesas
			(cAlias)->HHA_VFATME := BIXConvValor((cRetAlias)->D2_TOTAL   , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Faturamento Mercadoria
		
			If lDescSai
				nVlFatLiq := (cRetAlias)->D2_TOTAL - (cRetAlias)->D2_DESCON
			Else
				nVlFatLiq := (cRetAlias)->D2_TOTAL
			EndIf													

			(cAlias)->HHA_VFATLQ := BIXConvValor(nVlFatLiq, (cRetAlias)->F2_MOEDA, cMoeda, (cRetAlias)->D2_EMISSAO, nTxMoeda) // Vl Faturamento Líquido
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

@author  Marcia Junko
@version P12
@since   22/07/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""
	Local lBra		:= cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"

	If lBra
		cQuery := "SELECT "
		cQuery += "		D2_CLIENTE, "
		cQuery += "		D2_LOJA, "
		cQuery += "		D2_COD, "
		cQuery += "		D2_CF, "
		cQuery += "		D2_TIPODOC, " 
		cQuery += "   	D2_DOC, "
		cQuery += " 	D2_SERIE, " 
		cQuery += " 	D2_ITEM, "
		cQuery += " 	D2_COD, "
		cQuery += " 	D2_PEDIDO, "
		cQuery += " 	D2_TES, "
		cQuery += "   	D2_TIPO, "
		cQuery += "		D2_TOTAL, "
		cQuery += "		D2_QUANT, "
		cQuery += "		D2_PESO, "
		cQuery += "		D2_EMISSAO, "
		cQuery += "		D2_CUSTO1, "
		cQuery += "		D2_CUSTO2, "
		cQuery += "		D2_CUSTO3, "
		cQuery += "		D2_CUSTO4, "
		cQuery += "		D2_CUSTO5,"
		cQuery += "		D2_VALFRE, "
		cQuery += "		D2_DESCON, "
		cQuery += "		D2_DESPESA, "
		cQuery += "		D2_VALISS, "
		cQuery += "		D2_ICMSRET, "
		cQuery += "		D2_VALIRRF, "
		cQuery += "		D2_VALINS, "
		cQuery += "		D2_VALIMP6, "
		cQuery += "		D2_VALIMP5, "
		cQuery += "		D2_VALICM, "
		cQuery += "		D2_VALIPI, "
		cQuery += "		D2_UM, "
		cQuery += "		D2_PRUNIT, "
		cQuery += "		D2_LOCAL, "
		cQuery += "		D2_REMITO, " 
		cQuery += "		D2_SERIREM, " 
		cQuery += "		D2_ITEMREM, "
		cQuery += "		SD2.R_E_C_N_O_ ID, "
	Else
		// Colocado para trazer todos os campos no MI, pois vários campos 
		// podem ser selecionados para realizar o cálculo dos impostos 	
		cQuery := "SELECT "
		cQuery += "		SD2.R_E_C_N_O_ ID, "
		cQuery += "		SD2.*, "
	EndIf 
	
	cQuery += "		F2_SERIE, "
	cQuery += "		F2_DOC, "
	cQuery += "		F2_EMISSAO, "
	cQuery += "		F2_TPFRETE, "
	cQuery += "		F2_REDESP, "
	cQuery += "		F2_MOEDA, "
	cQuery += "		F2_TXMOEDA, "
	cQuery += "		F2_TRANSP, "
	cQuery += "		F2_COND, "
	cQuery += "		F2_VEND1, "
	cQuery += "		B1_GRUPO, "
	cQuery += "		B1_TIPO "
	cQuery += "FROM " + RetSQLName("SD2") + " SD2 "
	cQuery += "INNER JOIN " + RetSqlName("SF2") + " SF2 "
	cQuery += "ON "
	cQuery += "		F2_FILIAL = '" + xFilial("SF2") + "' "
	cQuery += "   	AND F2_DOC = D2_DOC " 
	cQuery += "   	AND F2_SERIE = D2_SERIE "
	cQuery += "   	AND F2_CLIENTE = D2_CLIENTE "
	cQuery += "   	AND F2_LOJA = D2_LOJA "
	cQuery += "   	AND SF2.D_E_L_E_T_ = ' ' "
	cQuery += "INNER JOIN " + RetSqlName("SB1") + " SB1 "
	cQuery += "ON "
	cQuery += "		B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery += "   	AND B1_COD = D2_COD "
	cQuery += "   	AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE "
	cQuery += "		D2_FILIAL = '" + xFilial("SD2") + "' " 	
	cQuery += "		AND D2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	cQuery += "		AND D2_TIPO <> 'D' 
	cQuery += "		AND SD2.D_E_L_E_T_ = ' '"  
		
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "D2_EMISSAO", "D", 8, 0 ) 		
	TcSetField( cRetAlias, "F2_EMISSAO", "D", 8, 0 )
Return NIL

