#include "BIXDefs.ch" 
#include "BIXMsgRej.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFaturamento
Extrator para a tabela fato Faturamento do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P12 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXFaturamento(aParam)
	
	// processa a tabela de Faturamento
	BIXFaturamento():BIXFaturamento(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFaturamento
Classe do extrator para a tabela fato Faturamento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXFaturamento from BIXProcess
	
	Method New() CONSTRUCTOR
	method BIXFaturamento() constructor
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
	
EndClass
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author Marcia Junko
@version P12 
@since   16/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXFaturamento
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author Marcia Junko
@version P12 
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFaturamento
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author Marcia Junko
@version P12 
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFaturamento 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")


    //-------------------------------------------------------------------
    // Chaves estrangeiras. 
    //------------------------------------------------------------------- 
	aAdd( aFields, {"HL2_EMPRES", "C", 32, 0, UK} ) //"Empresa"
	aAdd( aFields, {"HL2_ESTABL", "C", 32, 0, UK} ) //"Estabelecimento"
	aAdd( aFields, {"HL2_PRDUTO", "C", 32, 0, UK} ) //"Produto Comercial"
	aAdd( aFields, {"HL2_GRPCLI", "C", 32, 0, UK} ) //"Grupo de Cliente"
	aAdd( aFields, {"HL2_MOEDA",  "C", 32, 0, UK} ) //"Moeda"
	aAdd( aFields, {"HL2_UNDNEG", "C", 32, 0, UK} ) //"Unidade de Negócio"
	aAdd( aFields, {"HL2_CANALV", "C", 32, 0, UK} ) //"Canal de Venda" 
	aAdd( aFields, {"HL2_REFER",  "C", 32, 0, UK} ) //"Referência"
	aAdd( aFields, {"HL2_MICREG", "C", 32, 0, UK} ) //"Microrregião"
	aAdd( aFields, {"HL2_TRARED", "C", 32, 0, UK} ) //"Transportadora Redespacho"
	aAdd( aFields, {"HL2_CLIREM", "C", 32, 0, UK} ) //"Cliente Remetente"
	aAdd( aFields, {"HL2_CLIDES", "C", 32, 0, UK} ) //"Cliente Destinatário"
	aAdd( aFields, {"HL2_CLIDEV", "C", 32, 0, UK} ) //"Cliente Devedor"
	aAdd( aFields, {"HL2_REGDES", "C", 32, 0, UK} ) //"Região de Transporte Destino"
	aAdd( aFields, {"HL2_SERTRA", "C", 32, 0, UK} ) //"Serviço de Transporte"
	aAdd( aFields, {"HL2_TIPDOC", "C", 32, 0, UK} ) //"Tipo de Documento de Transporte"
	aAdd( aFields, {"HL2_TIPTRA", "C", 32, 0, UK} ) //"Tipo Transporte"
	aAdd( aFields, {"HL2_FILORI", "C", 32, 0, UK} ) //"Filial Origem"
	aAdd( aFields, {"HL2_FXHORA", "C", 32, 0, UK} ) //"Faixa de Hora 
	aAdd( aFields, {"HL2_FORPAG", "C", 32, 0, UK} ) //"Forma de Pagamento"
	aAdd( aFields, {"HL2_ORILAN", "C", 32, 0, UK} ) //"Origem Lançamento"
	aAdd( aFields, {"HL2_ITEM",   "C", 32, 0, FK, "SB1"} ) //"Item"
	aAdd( aFields, {"HL2_FAMCOM", "C", 32, 0, FK, "ACU"} ) //"Família Comercial"
	aAdd( aFields, {"HL2_FAMMAT", "C", 32, 0, FK, "SX5"} ) //"Família Material"
	aAdd( aFields, {"HL2_GRPEST", "C", 32, 0, FK, "SBM"} ) //"Grupo de Estoque"
	aAdd( aFields, {"HL2_REPRES", "C", 32, 0, FK, "SA3"} ) //"Representante"
	aAdd( aFields, {"HL2_TRANSP", "C", 32, 0, FK, "SA4"} ) //"Transportadora"
	aAdd( aFields, {"HL2_NATOPR", "C", 32, 0, FK, "SF4"} ) //"Natureza da Operação"
	aAdd( aFields, {"HL2_CFOP",   "C", 32, 0, FK, "SX5"} ) //"CFOP"
	aAdd( aFields, {"HL2_CLIENT", "C", 32, 0, FK, "SA1"} ) //"Cliente"
	aAdd( aFields, {"HL2_REGIAO", "C", 32, 0, FK, cRegion} ) //"Região"
	aAdd( aFields, {"HL2_CONDPG", "C", 32, 0, FK, "SE4"} ) //"Condição de Pagamento"
	aAdd( aFields, {"HL2_TABPCO", "C", 32, 0, FK, "DA0"} ) //"Tabela de Preço"
	aAdd( aFields, {"HL2_ROTA",   "C", 32, 0, FK, "DA8"} ) //"Rota"
	aAdd( aFields, {"HL2_REGCOM", "C", 32, 0, FK, "ACY"} ) //"Região Comercial"
	aAdd( aFields, {"HL2_UNITEM", "C", 32, 0, FK, "SAH"} ) //"Unidade de Medida do Item"
	aAdd( aFields, {"HL2_VIAGEM", "C", 32, 0, FK, "DTQ"} ) //"Viagem"
	aAdd( aFields, {"HL2_REGTRA", "C", 32, 0, FK, "DUY"} ) //"Região Transporte Origem"
	aAdd( aFields, {"HL2_CANMID", "C", 32, 0, FK, "SUH"} ) //"Mídia"
	aAdd( aFields, {"HL2_FORNEC", "C", 32, 0, FK, "SA2"} ) //"Fornecedor
	aAdd( aFields, {"HL2_DATA",   "D", 8, 0} ) //Data Periodo
	aAdd( aFields, {"HL2_DTSANF", "D", 8, 0} ) //Data Saída NF 
	aAdd( aFields, {"HL2_SERNF",  "C", 8, 	0} ) //Série NF	
	aAdd( aFields, {"HL2_NUMNF",  "C", 35,	0} ) //Nota Fiscal
	aAdd( aFields, {"HL2_PEDIDO", "C", 12,	0} ) //Num. Pedido
	aAdd( aFields, {"HL2_NMITNF", "C", 10,	0} ) //Numero Item
	aAdd( aFields, {"HL2_FGERDP", "C", 1, 	0} ) //Item Gera Duplicata
	aAdd( aFields, {"HL2_TPFRET", "C", 3, 	0} ) //Tipo de Frete
	aAdd( aFields, {"HL2_TPNOTA", "C", 20,	0} ) //Tipo de Nota
	aAdd( aFields, {"HL2_FBXEST", "C", 1, 	0} ) //Item Baixa Estoque
	aAdd( aFields, {"HL2_TPCPIT", "C", 20,	0} ) //Tipo de Item 
	aAdd( aFields, {"HL2_REMITO", "C", 13,	0} ) //Remito
	aAdd( aFields, {"HL2_SERREM", "C", 3, 	0} ) //Série Remito
	aAdd( aFields, {"HL2_ITEREM", "C", 4, 	0} ) //Item Remito
	
	aAdd( aFields, {"HL2_VFATOT", "N", 16, 2} ) //Valor Faturamento Total  
	aAdd( aFields, {"HL2_VCMFAT", "N", 16, 2} ) //Valor Comissão Faturamento 
	aAdd( aFields, {"HL2_VLCSFT", "N", 16, 2} ) //Valor Custo Faturamento  
	aAdd( aFields, {"HL2_VICMSF", "N", 16, 2} ) //ICMS do Faturamento      
	aAdd( aFields, {"HL2_VIPIFT", "N", 16, 2} ) //Valor IPI Faturamento    
	aAdd( aFields, {"HL2_VRECFI", "N", 16, 2} ) //Receita Financeira      
	aAdd( aFields, {"HL2_VFRTNF", "N", 16, 2} ) //Valor Frete NF           
	aAdd( aFields, {"HL2_VDESPE", "N", 16, 2} ) //Valor das Despesas       
	aAdd( aFields, {"HL2_VFATME", "N", 16, 2} ) //Faturamento Mercadoria   
	aAdd( aFields, {"HL2_VFATLQ", "N", 16, 2} ) //Faturmaneto Líquido      
	aAdd( aFields, {"HL2_VPISFT", "N", 16, 2} ) //PIS do Faturamento       
	aAdd( aFields, {"HL2_VCOFIN", "N", 16, 2} ) //COFINS do Faturamento    
	aAdd( aFields, {"HL2_QFATIT", "N", 16, 2} ) //Qtde de Item Faturada    
	aAdd( aFields, {"HL2_VISSFT", "N", 16, 2} ) //ISS do Faturamento       
	aAdd( aFields, {"HL2_VICMSS", "N", 16, 2} ) //Vl ICMS Subst Faturamento
	aAdd( aFields, {"HL2_VLDESF", "N", 16, 2} ) //Vl Desconto Faturamento  
	aAdd( aFields, {"HL2_VLIRFF", "N", 16, 2} ) //Vl IRF Faturamento       
	aAdd( aFields, {"HL2_VINSSF", "N", 16, 2} ) //Vl INSS Faturamento      
	aAdd( aFields, {"HL2_QPRZDP", "N", 16, 4} ) //Qtde Prazo Duplicata     
	aAdd( aFields, {"HL2_QTPESL", "N", 16, 4} ) //Peso Líquido
	aAdd( aFields, {"HL2_QTPESB", "N", 16, 4} ) //Peso Bruto
	aAdd( aFields, {"HL2_VIPINC", "N", 16, 2} ) //Vl Imposto Incidente 
	aAdd( aFields, {"HL2_VIPNIN", "N", 16, 2} ) //Vl Imposto não Incidente
	aAdd( aFields, {"HL2_QTDVEN", "N", 16, 4} ) //Quantidade Vendida
	aAdd( aFields, {"HL2_VLUNIT", "N", 16, 2} ) //Valor Unitário
	aAdd( aFields, {"HL2_VLCMEV", "N", 16, 2} ) //Custo da Mercadoria Vendida
	aAdd( aFields, {"HL2_QFATFC", "N", 16, 4} ) //Quantidade Faturada Familia Comercial     
	aAdd( aFields, {"HL2_QFATFM", "N", 16, 4} ) //Quantidade Faturada Familia Material
	
	aAdd( aIndexes, {"HL2_ISTCIA", "HL2_LINPRO", "HL2_FILIAL"} )  
	
Return { aFields, aIndexes }	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFaturamento
Construtor do extrator para a tabela fato Faturamento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXFaturamento(aParameter) class BIXFaturamento
	::BIXProcess(aParameter, , "HL2")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P12 
@since   17/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFaturamento
	Local aVldACV		:= {}
	Local aVldSA1		:= {}
	Local aVldSB1		:= {} 
	Local aVldSC5	    := {}
	Local aVldHL2		:= {}
	Local aVldReg		:= {}
	Local aExcessao 	:= {}
	Local aVldDL		:= {}  
	Local aVldDLAliasOf	:= {}
	Local aVldVarejo	:= {}
	Local aMoedas		:= BIXGetMxF(::cTabStage)
	Local aCFOP      	:= XFUNCFRec()
	Local cMoeda		:= ""      
	Local cMsg			:= ""
	Local nInd       	:= 1 
	Local nDuplicata 	:= 0
	Local nQtdDuplic 	:= 0
	Local nComisFat 	:= 0 
	Local nFatLiq    	:= 0
	Local cGRPCLI    	:= LK_EMPTY
	Local lBra			:= cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local aImpInf 	:= {}					// Vetor com as informações dos impostos
	Local nI			:= 0
	Local nTotVIPINC	:= 0					// Valor Total dos Impostos Incidentes
	Local nTotVIPNIN	:= 0					// Valor Total dos Impostos Não Incidentes
	Local lDescSai	:= Iif( GetMv("MV_DESCSAI") == "1", .T., .F. )	// Define se visualiza o preço de venda com desconto
	Local nVlImp		:= 0					// Valor Total dos impostos 
	Local nVlFatLiq	:= 0					// Valor Faturamento líquido 
	Local lHasDUD		:= .F.
	Local lHasDT6		:= .F.   
	Local lHasSL1		:= .F.
	Local lHasSL4		:= .F. 
	Local nTxMoeda	:= 0
	Local lTxMoeda 	:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local nRecSA1		:= 0
	Local nSa1AliasOf	:= 0
	Local lRepres 	:= LoadRepres() //Define a utilização do representante pelo cadastro do cliente.
	Local nSA1Repres  := 0	
	Local cDupli	:= BIXParInfo( PARM_TESDUP, "C", "3" ) 
	Local cEstoq	:= BIXParInfo( PARM_TESEST, "C", "3" )
	Local cPrefixo	:= ""
	Local nTamPref	:= TamSX3("E1_PREFIXO")[1] 	
	
	Private cRetAlias := getNextAlias()  
		
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial   	
	                   
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)        
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->D2_CLIENTE","(cRetAlias)->D2_LOJA"} , "HJ7" , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}, "HJ0" , {"ACY_GRPVEN"}, .T. } ) // Dimensão Grupo de cliente	
	                     
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)  
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D2_COD"} , "HJ8" , {"B1_COD"}, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}		, "HG3" , {"BM_GRUPO"}, .T. } ) // Dimensão Grupo de Estoque  
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"} , "HG2" , {"HL2_FAMMAT"}, .T. } ) // Dimensão Família Material   
  	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->D2_UM"}  , "HHW" , {"AH_UNIMED"}, .T. } ) // Dimensão Unid. Medida Item
	aAdd(aVldSB1, { "SA2" , 1 , {"SB1->B1_PROC", "SB1->B1_LOJPROC"} , "HKJ" , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	
	// Array contendo as informações de validação dos Lookups (Dependência do SC5)
	aAdd(aVldSC5, { "DA0" , 1 , {"SC5->C5_TABELA"}, "HGN" , {"DA0_CODTAB"}, .T. } ) // Dimensão Tabela de Preço
	
	// Array contendo as informações de validação dos Lookups (Fato)	              
	aAdd(aVldHL2, { "SA4" , 1 , {"(cRetAlias)->F2_TRANSP"}	, "HJ2" , {"A4_COD"}	, .T. } ) // Dimensão Transportadora    
	aAdd(aVldHL2, { "SE4" , 1 , {"(cRetAlias)->F2_COND"}	, "HJA" , {"E4_CODIGO"}	, .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHL2, { "SF4" , 1 , {"(cRetAlias)->D2_TES"}	    , "HJ9" , {"F4_CODIGO"} , .T. } ) // Dimensão Natureza da Operação	
	
	If !lRepres
		aAdd(aVldHL2, { "SA3" , 1 , {"(cRetAlias)->F2_VEND1"}, "HJC", {"A3_COD"}, .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHL2, { "SA3" , 1 , {"SA1->A1_VEND"}, "HJC" , {"A3_COD"}, .T. } ) // Dimensão Representante
	Endif 
	aAdd(aVldHL2, { "SX5" , 1 , {"'13'","(cRetAlias)->D2_CF"}, "HG0" , {"HL2_CFOP"}, .T. } ) // Dimensão CFOP
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, "HGB" , {"HL2_MICREG"}, .T. } ) // Dimensão Microrregião
    
	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial de DL (Fase 5). 
	//-------------------------------------------------------------------   
	aAdd( aVldDL, { "DTQ" , 1 , {"DUD->DUD_VIAGEM " }  	, "HO7", {"DTQ_VIAGEM"}, .T. } ) //Viagem 
	aAdd( aVldDL, { "DUY" , 1 , {"DT6->DT6_CDRORI " }  	, "HO0", {"DUY_GRPVEN"}	, .T. } ) //Região Transporte Origem
	aAdd( aVldDL, { "DA8" , 1 , {"DT6->DT6_ROTENT " }  	, "HGI"  , {"DA8_COD"}	, .T. } ) //Rota    
	
	aAdd( aVldDLAliasOf, { "SA1" , 1 , {"DT6->DT6_CLIREM","DT6->DT6_LOJREM"} , ID_MSGCLIREM, {"HL2_CLIREM"} 	, .T. } ) //Cliente Remetente  
	aAdd( aVldDLAliasOf, { "SA1" , 1 , {"DT6->DT6_CLIDES","DT6->DT6_LOJDES"} , ID_MSGCLIDES, {"HL2_CLIDES"} 	, .T. } ) //Cliente Destinatário     
	aAdd( aVldDLAliasOf, { "SA1" , 1 , {"DT6->DT6_CLIDEV","DT6->DT6_LOJDEV"} , ID_MSGCLIDEV, {"HL2_CLIDEV"} 	, .T. } ) //Cliente Devedor   
	aAdd( aVldDLAliasOf, { "DUY" , 1 , {"DT6->DT6_CDRDES " }  				 , ID_MSGREGTDE, {"HL2_REGDES"}		, .T. } ) //Região Transporte Destino

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial de Varejo (Fase 5). 
	//-------------------------------------------------------------------   
	aAdd( aVldVarejo, { "SUH" , 1 , {"SL1->L1_MIDIA" }, "HS6", {"UH_MIDIA" }, .T. } ) //Canal de Mídia  
	
	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, "HJB", {"HL2_REGIAO"}, .T. } ) // Dimensão Região
		
	//-------------------------------------------------------------------
	// Identifica se deve considerar notas em que TES gera duplicata. 
	//-------------------------------------------------------------------  	
	If ( cDupli == "1" )
		cDupli := "S"
	ElseIf( cDupli == "2" )
		cDupli := "N"
	Else 
		cDupli := "SN"	
	EndIf 
	
	//-------------------------------------------------------------------
	// Identifica se deve considerar notas em que TES movimenta estoque. 
	//-------------------------------------------------------------------  
	If ( cEstoq == "1" )
		cEstoq := "S"
	ElseIf( cEstoq == "2" )
		cEstoq := "N"
	Else 
		cEstoq := "SN"	
	EndIf			
		
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD 
	
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA
	
	SA3->( dbSetOrder(1) ) // A3_FILIAL+A3_COD       
	
	SF4->( dbSetOrder(1) ) 
	
	SE1->( dbSetOrder(2) )
	
	DT6->( dbSetOrder(1) ) 
	
	DUD->( dbSetOrder(1) ) 

 	BIXMainFlow( cRetAlias, cDataDe, cDataAte )

	While (cRetAlias)->(! EoF() )
		If IsRemito(1,'(cRetAlias)->D2_TIPODOC')
			(cRetAlias)->(dBSkip())
			Loop
		Endif

		If !AvalTes( (cRetAlias)->D2_TES, cEstoq, cDupli )
			(cRetAlias)->(dBSkip())
			Loop
		Endif
		
		aExcessao[1][6] := .T.       
		aVldReg[1][6] := .T.        		        
	 	cGRPCLI		:= LK_EMPTY
		lHasDUD		:= .F.
	 	lHasDT6	   	:= .F.
	 	lHasSL1		:= .F. 
	 	lHasSL4		:= .F. 
		nTxMoeda 		:= 0
		nRecSA1		:= 0
		nSa1AliasOf	:= 0
		nSA1Repres		:= 0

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
		// Posiciona as tabelas de Entrega (DT6) e Movimento de Vagem (DUD) (Fase 5).  
		//------------------------------------------------------------------- 		     
		If ( DT6->( MsSeek( xFilial("DT6") + xFilial("SD2") + (cRetAlias)->D2_DOC + (cRetAlias)->D2_SERIE ) ) )
			lHasDT6 := .T. 
		EndIf  
		
		If ( DUD->( MsSeek( xFilial("DUD") + xFilial("SD2") + (cRetAlias)->D2_DOC + (cRetAlias)->D2_SERIE ) ) )
			lHasDUD := .T. 
		EndIf  	   
		     
		//-------------------------------------------------------------------
		// Posiciona as tabelas de OrÇamento (SL1) e Condição Negociada (SL4) (Fase 5).  
		//------------------------------------------------------------------- 				          
		SL2->( DBSetOrder(3) )
		If ( SL2->( MsSeek( xFilial("SL2") + (cRetAlias)->D2_SERIE + (cRetAlias)->D2_DOC + (cRetAlias)->D2_COD ) ) )
			SL1->( DBSetOrder(2) )
			lHasSL1 := ( SL1->( MsSeek( xFilial("SL1") + SL2->L2_SERIE + SL2->L2_DOC ) ) )
			
			If ( lHasSL1 ) 
          		lHasSL4 :=  ( SL4->( MsSeek( xFilial("SL4") + SL1->L1_NUM  ) ) )
			EndIf 
		EndIf  

		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->D2_CLIENTE + (cRetAlias)->D2_LOJA ) )
		 	cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )  
		
	   		If Empty( SA1->A1_REGIAO ) // Validação da dimensão Microrregião.
				aExcessao[1][6] := .F. 
			EndIf				

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HL2', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )
			
			//-------------------------------------------------------------------
			// Guarda o Recno da SA1 para ser utlizada durante a gravação  
			//-------------------------------------------------------------------
			nRecSA1 := SA1->(Recno())
		Else
	   		aExcessao[1][6] := .F.
	   		aVldReg[1][6]	:= .F.				
		EndIf   
		
   		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->D2_COD )
   		BIXVldIntegridade( cAlias, @aVldSC5, "SC5", xFilial("SC5") + (cRetAlias)->D2_PEDIDO )
		
		BIXVldIntegridade( cAlias, @aVldHL2 )
		//-------------------------------------------------------------------
		// Guarda o Recno da SA1 para ser utlizada durante a gravação do representante  
		//-------------------------------------------------------------------
		nSA1Repres := SA1->(Recno())
		   
		BIXVldIntegridade( cAlias, @aVldSB1 )			
		
		BIXVldIntegridade( cAlias, @aVldDLAliasOf ) 
		//-------------------------------------------------------------------
		// Guarda o Recno do registro que foi localizado para ser utlizada durante 
		// a gravação dos dados da DT6. 
		//-------------------------------------------------------------------
		nSA1AliasOf := SA1->(Recno())
		
		BIXVldIntegridade( cAlias, @aVldDL )
		BIXVldIntegridade( cAlias, @aVldVarejo )  
			
		nDuplicata := 0
		nQtdDuplic := 0
		
		cPrefixo := Iif( Empty((cRetAlias)->F2_PREFIXO ), &(SuperGetMV("MV_1DUPREF")), (cRetAlias)->F2_PREFIXO)		
		cPrefixo := Padr( cPrefixo, nTamPref )		
		// Qtde Prazo Duplicata 
		If SE1->(MsSeek(xFilial("SE1") + (cRetAlias)->D2_CLIENTE + (cRetAlias)->D2_LOJA + cPrefixo + (cRetAlias)->F2_DOC))
			While SE1->(!Eof()) .And. SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_CLIENTE == (cRetAlias)->D2_CLIENTE .And. ;
				SE1->E1_LOJA == (cRetAlias)->D2_LOJA .And. SE1->E1_PREFIXO == cPrefixo .And. SE1->E1_NUM == (cRetAlias)->F2_DOC
				If (SE1->E1_TIPO == 'NF ')
					nDuplicata += (SE1->E1_VENCTO - SE1->E1_EMISSAO)
					nQtdDuplic += 1
				EndIf
				SE1->(DbSkip())						
			EndDo	
		EndIf

		// Calcula o Valor Total dos Impostos
		nTotVIPINC := 0
		nTotVIPNIN := 0
		nVlImp	   := 0
		If !lBra
			aImpInf := TesImpInf((cRetAlias)->D2_TES)

			For nI := 1 to Len (aImpInf)				
				If (cRetAlias)->(FieldPos(aImpInf[nI][02])) > 0					
					If aImpInf[nI][3] == "1" //Incidentes
						nTotVIPINC += (cRetAlias)->(FieldGet(FieldPos(aImpInf[nI][02])))
					Else // Nao Incidentes
						nTotVIPNIN += (cRetAlias)->(FieldGet(FieldPos(aImpInf[nI][02])))
					EndIf					
				EndIf
			Next
		EndIf   

		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd][1]
		
			(cAlias)->( dbAppend() )
		
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência

			//-------------------------------------------------------------------
			// Reposiciona no registro do SA1 para gravar os dados do cliente e região geográfica  
			//-------------------------------------------------------------------
			SA1->(DbGoto( nRecSA1 ))
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			// Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HL2_MICREG := BIXBEPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HL2_MICREG := BIXBEPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf	
			
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
			
			//-------------------------------------------------------------------
			// Reposiciona no registro do SA1 para gravar os dados do representante  
			//-------------------------------------------------------------------
			SA1->(DbGoto( nSA1Repres ))
			BIXGravaLookUp(cAlias, aVldHL2) // Grava Lookup da fato
			
			BIXGravaLookUp(cAlias, aVldDL)  // Grava Lookup das dimensões DL da Fase 5
			
			//-------------------------------------------------------------------
			// Reposiciona no registro do SA1 para gravar os dados da DT6  
			//-------------------------------------------------------------------
			SA1->(DbGoto( nSA1AliasOf ))
			BIXGravaLookUp(cAlias, aVldDLAliasOf, .T.) 	// Grava Lookup das dimensões 'Alias De' da Fase 5
			
			BIXGravaLookUp(cAlias, aVldVarejo) // Grava Lookup das dimensões Varejo da Fase 5
			
			(cAlias)->HL2_MOEDA	 := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
			(cAlias)->HL2_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
		
			// Data de Saída da Nota Fiscal
			If lBra
				If !Empty((cRetAlias)->F2_EMINFE)
					(cAlias)->HL2_DTSANF := (cRetAlias)->F2_EMINFE
				Else
					(cAlias)->HL2_DTSANF := IIf(!Empty((cRetAlias)->F2_EMISSAO), (cRetAlias)->F2_EMISSAO, DATE_EMPTY)
				EndIf
			Else
				(cAlias)->HL2_DTSANF := IIf(!Empty((cRetAlias)->F2_EMISSAO), (cRetAlias)->F2_EMISSAO, DATE_EMPTY)
			EndIf
		
			// Atributos - Dimensão Degeneradas
			(cAlias)->HL2_DATA	:= IIf(!Empty((cRetAlias)->F2_EMISSAO),(cRetAlias)->F2_EMISSAO,DATE_EMPTY) // Data da Emissão da Nota Fiscal
			(cAlias)->HL2_SERNF	:= SerieNFID( cRetAlias, 2, "F2_SERIE")								// Série da Nota Fiscal
			(cAlias)->HL2_NUMNF	:= (cRetAlias)->F2_DOC                                             // Número da Nota Fiscal
			(cAlias)->HL2_PEDIDO := (cRetAlias)->D2_PEDIDO                                          // Número do Pedido de Venda
			(cAlias)->HL2_NMITNF := (cRetAlias)->D2_ITEM                                            // Número do Item
			(cAlias)->HL2_TPFRET := (cRetAlias)->F2_TPFRETE                                         // Tipo de Frete
			(cAlias)->HL2_TPNOTA := (cRetAlias)->D2_TIPO                                            // Tipo de Nota Fiscal
			(cAlias)->HL2_TPCPIT := DESC_EMPTY                                              			// Tipo de Item da Nota Fiscal
			(cAlias)->HL2_TRARED := BIXBEPkOrigem({{"A4_COD", (cRetAlias)->F2_REDESP }}, "SA4")     // Transportadora Redespacho
			
			(cAlias)->HL2_REMITO := (cRetAlias)->D2_REMITO                                          //Remito
			(cAlias)->HL2_SERREM := SerieNFID( cRetAlias, 2, "D2_SERIREM") 							//Serie Remito
			(cAlias)->HL2_ITEREM := (cRetAlias)->D2_ITEMREM                                         //Item Remito
			
			// Vl Comissão Faturamento
			If SA3->(MsSeek(xFilial("SA3") + (cRetAlias)->F2_VEND1))
				nComisFat := ((cRetAlias)->D2_TOTAL * (SA3->A3_COMIS/100))
			Else
				nComisFat := NUM_EMPTY
			EndIf
		
			// Qtde Prazo Duplicata
			(cAlias)->HL2_QPRZDP := (nDuplicata/nQtdDuplic)
			
			// Item Baixa Estoque?
			If SF4->(MsSeek(xFilial("SF4") + (cRetAlias)->D2_TES ))
				(cAlias)->HL2_FBXEST := SF4->F4_ESTOQUE
				(cAlias)->HL2_FGERDP := SF4->F4_DUPLIC
			Else
				(cAlias)->HL2_FBXEST := DESC_EMPTY
				(cAlias)->HL2_FGERDP := DESC_EMPTY
			EndIf
		           
			//-------------------------------------------------------------------
			// Grava os lookUps de Serviço de Transporte, Tipo de Documento de Transporte, 
			// Tipo de Transporte e Filial de Origem  de DL (Fase 5). 
			//-------------------------------------------------------------------
			(cAlias)->HL2_SERTRA := If( lHasDT6, DT6->DT6_SERTMS, LK_EMPTY ) 
			(cAlias)->HL2_TIPDOC := If( lHasDT6, DT6->DT6_DOCTMS, LK_EMPTY )  
			(cAlias)->HL2_TIPTRA := If( lHasDT6, DT6->DT6_TIPTRA, LK_EMPTY )   
			(cAlias)->HL2_FILORI := If( lHasDUD, BIXVldFilial( DUD->DUD_FILORI, "DUD_FILORI" ), LK_EMPTY )    
			
			//-------------------------------------------------------------------
			// Grava o lookUp de Filial de Origem de Varejo (Fase 5). 
			//-------------------------------------------------------------------
			(cAlias)->HL2_FXHORA := If( lHasSL1, GetBIXFxHora( SL1->L1_HORA ), LK_EMPTY )   
			(cAlias)->HL2_FORPAG := If( lHasSL4, SL4->L4_FORMA , LK_EMPTY )    
			(cAlias)->HL2_ORILAN := (cRetAlias)->D2_ORIGLAN			

			//-------------------------------------------------------------------
			// Grava os Indicadores. 
			//-------------------------------------------------------------------
			(cAlias)->HL2_QFATFM := NUM_EMPTY			                                                  // Qtde Faturada Familia Material
			(cAlias)->HL2_QFATFC := NUM_EMPTY			                                                  // Qtde Faturada Familia Comercial
			(cAlias)->HL2_QFATIT := (cRetAlias)->D2_QUANT		                                                  // Qtde Faturada Item
			(cAlias)->HL2_QTPESL := ((cRetAlias)->D2_PESO * (cRetAlias)->D2_QUANT)                                        // Peso Líquido
			(cAlias)->HL2_QTPESB := (SB1->B1_PESBRU * (cRetAlias)->D2_QUANT)                                      // Peso Bruto
			(cAlias)->HL2_VRECFI := NUM_EMPTY                                                             // Vl Receita Financeira
			(cAlias)->HL2_VCMFAT := BIXConvValor(nComisFat,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)          // Vl Comissão Faturamento
			(cAlias)->HL2_VLCSFT := &("(cRetAlias)->D2_CUSTO" + Alltrim(cMoeda))  // Vl Custo Faturamento

			If lBra
				(cAlias)->HL2_VFATOT := BIXConvValor((cRetAlias)->D2_VALBRUT , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Faturamento Total								
				(cAlias)->HL2_VISSFT := BIXConvValor((cRetAlias)->D2_VALISS  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl ISS Faturamento
				(cAlias)->HL2_VICMSS := BIXConvValor((cRetAlias)->D2_ICMSRET , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl ICMS Subst Faturamento
				(cAlias)->HL2_VLIRFF := BIXConvValor((cRetAlias)->D2_VALIRRF , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl IRF Faturamento
				(cAlias)->HL2_VINSSF := BIXConvValor((cRetAlias)->D2_VALINS  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl INSS Faturamento
				(cAlias)->HL2_VPISFT := BIXConvValor((cRetAlias)->D2_VALIMP6 , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl PIS Faturamento
				(cAlias)->HL2_VCOFIN := BIXConvValor((cRetAlias)->D2_VALIMP5 , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl COFINS Faturamento
				(cAlias)->HL2_VICMSF := BIXConvValor((cRetAlias)->D2_VALICM  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl ICMS Faturamento
				(cAlias)->HL2_VIPIFT := BIXConvValor((cRetAlias)->D2_VALIPI  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl IPI Faturamento
				(cAlias)->HL2_VIPINC := NUM_EMPTY	// Vl Impostos Incidentes
				(cAlias)->HL2_VIPNIN := NUM_EMPTY	// Vl Impostos não incidentes

				//Calcula o valor dos impostos
				nVlImp := (cAlias)->HL2_VISSFT + (cAlias)->HL2_VICMSS + (cAlias)->HL2_VLIRFF + (cAlias)->HL2_VINSSF + (cAlias)->HL2_VPISFT + (cAlias)->HL2_VCOFIN + (cAlias)->HL2_VICMSF + (cAlias)->HL2_VIPIFT
				
				nVlFatLiq := (cRetAlias)->D2_VALBRUT - nVlImp
			else
				(cAlias)->HL2_VFATOT := BIXConvValor((cRetAlias)->D2_TOTAL,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)    // Vl Faturamento Total							
				(cAlias)->HL2_VISSFT := NUM_EMPTY  				// Vl ISS Faturamento
				(cAlias)->HL2_VICMSS := NUM_EMPTY  				// Vl ICMS Subst Faturamento
				(cAlias)->HL2_VLIRFF := NUM_EMPTY  				// Vl IRF Faturamento
				(cAlias)->HL2_VINSSF := NUM_EMPTY  				// Vl INSS Faturamento
				(cAlias)->HL2_VPISFT := NUM_EMPTY  				// Vl PIS Faturamento
				(cAlias)->HL2_VCOFIN := NUM_EMPTY  				// Vl COFINS Faturamento
				(cAlias)->HL2_VICMSF := NUM_EMPTY  				// Vl ICMS Faturamento
				(cAlias)->HL2_VIPIFT := NUM_EMPTY  				// Vl IPI Faturamento
				(cAlias)->HL2_VIPINC := BIXConvValor(nTotVIPINC, (cRetAlias)->F2_MOEDA, cMoeda, (cRetAlias)->D2_EMISSAO, nTxMoeda)	// Vl Impostos Incidentes
				(cAlias)->HL2_VIPNIN := BIXConvValor(nTotVIPNIN, (cRetAlias)->F2_MOEDA, cMoeda, (cRetAlias)->D2_EMISSAO, nTxMoeda)	// Vl Impostos não incidentes

				//Calcula o valor dos impostos
				nVlImp := (cAlias)->HL2_VIPINC + (cAlias)->HL2_VIPNIN
				
				nVlFatLiq := (cRetAlias)->D2_TOTAL - nVlImp				
			EndIf
			
			(cAlias)->HL2_VFRTNF := BIXConvValor((cRetAlias)->D2_VALFRE  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Frete NF
			(cAlias)->HL2_VLDESF := BIXConvValor((cRetAlias)->D2_DESCON  , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Desconto Faturamento
			(cAlias)->HL2_VDESPE := BIXConvValor((cRetAlias)->D2_DESPESA , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Despesas
			(cAlias)->HL2_VFATME := BIXConvValor((cRetAlias)->D2_TOTAL   , (cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->D2_EMISSAO, nTxMoeda)  // Vl Faturamento Mercadoria
					
			If lDescSai
				nVlFatLiq := nVlFatLiq - (cRetAlias)->D2_DESCON
			EndIf
			
			(cAlias)->HL2_VFATLQ := BIXConvValor(nVlFatLiq, (cRetAlias)->F2_MOEDA, cMoeda, (cRetAlias)->D2_EMISSAO, nTxMoeda) // Vl Faturamento Líquido
			(cAlias)->HL2_QTDVEN := 1 //Quantidade 
			(cAlias)->HL2_VLUNIT := BIXConvValor( (cRetAlias)->D2_PRUNIT, (cRetAlias)->F2_MOEDA, cMoeda, (cRetAlias)->D2_EMISSAO,  nTxMoeda ) //Valor Unitário      
			(cAlias)->HL2_VLCMEV := BIXConvValor( PegaCMAtu((cRetAlias)->D2_COD, (cRetAlias)->D2_LOCAL)[1], (cRetAlias)->F2_MOEDA, cMoeda, (cRetAlias)->D2_EMISSAO,  nTxMoeda ) //Custo da Mercadoria Vendida 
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
		cQuery := "SELECT D2_CLIENTE, D2_LOJA, D2_COD, D2_CF, D2_TIPODOC, " 
		cQuery += "   D2_DOC, D2_SERIE, D2_ITEM, D2_COD, D2_PEDIDO, D2_TES, "
		cQuery += "   D2_TIPO, D2_TOTAL, D2_QUANT, D2_PESO, D2_EMISSAO, "
		cQuery += "   D2_CUSTO1, D2_CUSTO2, D2_CUSTO3, D2_CUSTO4, D2_CUSTO5, " 
		cQuery	+= "  	D2_VALFRE, D2_DESCON, D2_DESPESA, D2_VALISS, D2_ICMSRET, " 
		cQuery += "   D2_VALIRRF, D2_VALINS, D2_VALIMP6, D2_VALIMP5, "
		cQuery += "   D2_VALICM, D2_VALIPI, D2_UM, D2_PRUNIT, D2_LOCAL, "
		cQuery += "   D2_REMITO, D2_SERIREM, D2_ITEMREM, D2_ORIGLAN, D2_VALBRUT, SD2.R_E_C_N_O_ ID, "
		cQuery += "   F2_EMINFE, "
	Else
		// Colocado para trazer todos os campos no MI, pois vários campos 
		// podem ser selecionados para realizar o cálculo dos impostos 	
		cQuery := "SELECT SD2.R_E_C_N_O_ ID, SD2.*, "
	EndIf 
	
	cQuery += "   F2_SERIE, F2_PREFIXO, F2_DOC, F2_EMISSAO, F2_TPFRETE, F2_REDESP, "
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
	cQuery += "AND D2_TIPO NOT IN ('B', 'D') AND SD2.D_E_L_E_T_ = ' '"   
		
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)
	
	TcSetField( cRetAlias, "D2_EMISSAO", "D", 8, 0 ) 		
	TcSetField( cRetAlias, "F2_EMISSAO", "D", 8, 0 )
	If lBra
		TcSetField( cRetAlias, "F2_EMINFE", "D", 8, 0 )
	EndIf
Return NIL
