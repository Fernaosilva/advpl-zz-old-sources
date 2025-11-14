#include "BIXDefs.ch"
#include "bixfatos.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVendas
Extrator para a tabela fato Vendas do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P12 
@since   02/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada                  
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXVendas(aParameter)
	
	// processa a tabela de Vendas
	BIXVendas():BIXVendas(aParameter)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVendas
Classe do extrator para a tabela fato Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   02/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXVendas from BIXProcess
	
	Method New() CONSTRUCTOR
	method BIXVendas() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	method BIXAdvPL()
		
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author Marcia Junko
@version P12 
@since   16/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXVendas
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
Method BIXNoSX() class BIXVendas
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
Method BIXNoSXTable() class BIXVendas 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")


    //-------------------------------------------------------------------
    // Chaves estrangeiras. 
    //------------------------------------------------------------------- 
	aAdd( aFields, {"HL4_EMPRES", "C", 32, 0, UK} )	//"Empresa"
	aAdd( aFields, {"HL4_ESTABL", "C", 32, 0, UK} )	//"Estabelecimento"
	aAdd( aFields, {"HL4_PRDUTO", "C", 32, 0, UK} )	//"Produto Comercial"
	aAdd( aFields, {"HL4_GRPCLI", "C", 32, 0, UK} )	//"Grupo de Cliente"
	aAdd( aFields, {"HL4_MOEDA"	, "C", 32, 0, UK} )	//"Moeda"
	aAdd( aFields, {"HL4_STCRED", "C", 32, 0, UK} )	//"Situação de Crédito"
	aAdd( aFields, {"HL4_UNDNEG", "C", 32, 0, UK} )	//"Unidade de Negócio"
	aAdd( aFields, {"HL4_CANALV", "C", 32, 0, UK} )	//"Canal de Venda" 
	aAdd( aFields, {"HL4_MICREG", "C", 32, 0, UK} )	//"Microrregião"
	aAdd( aFields, {"HL4_REFER"	, "C", 32, 0, UK} )	//"Referência"
	aAdd( aFields, {"HL4_TRARED", "C", 32, 0, UK} )	//"Transportadora Redespacho"
	aAdd( aFields, {"HL4_TRANSP", "C", 32, 0, FK, "SA4"} ) //"Transportadora"
	aAdd( aFields, {"HL4_REPRES", "C", 32, 0, FK, "SA3"} ) //"Representante"
	aAdd( aFields, {"HL4_NATOPR", "C", 32, 0, FK, "SF4"} ) //"Natureza da Operação"
	aAdd( aFields, {"HL4_CFOP"	, "C", 32, 0, FK, "SX5"} ) //"CFOP"
	aAdd( aFields, {"HL4_ITEM"	, "C", 32, 0, FK, "SB1"} ) //"Item"
	aAdd( aFields, {"HL4_FAMCOM", "C", 32, 0, FK, "ACU"} ) //"Família Comercial"
	aAdd( aFields, {"HL4_FAMMAT", "C", 32, 0, FK, "SX5"} ) //"Família Material"
	aAdd( aFields, {"HL4_GRPEST", "C", 32, 0, FK, "SBM"} ) //"Grupo de Estoque"
	aAdd( aFields, {"HL4_CONDPG", "C", 32, 0, FK, "SE4"} ) //"Condição de Pagamento"
	aAdd( aFields, {"HL4_CLIENT", "C", 32, 0, FK, "SA1"} ) //"Cliente"
	aAdd( aFields, {"HL4_REGIAO", "C", 32, 0, FK, cRegion} ) //"Região"
	aAdd( aFields, {"HL4_REGCOM", "C", 32, 0, FK, "ACY"} ) //"Região Comercial"
	aAdd( aFields, {"HL4_ROTA"	, "C", 32, 0, FK, "DA8"} ) //"Rota"
	aAdd( aFields, {"HL4_TABPCO", "C", 32, 0, FK, "DA0"} ) //"Tabela de Preço"
	aAdd( aFields, {"HL4_UNITEM", "C", 32, 0, FK, "SAH"} ) //"Unidade de Medida do Item"
	aAdd( aFields, {"HL4_PEDIDO", "C", 12, 0} )		//Número do Pedido         
	aAdd( aFields, {"HL4_NMITVD", "C", 10, 0} )		//Número do Item           
	aAdd( aFields, {"HL4_STPEDV", "C", 20, 0} )		//Situação do Pedido       		
	aAdd( aFields, {"HL4_STITPV", "C", 20, 0} )		//Situação do Item do Pedido
	aAdd( aFields, {"HL4_TPCPIT", "C", 20, 0} )		//Tipo de Item do Pedido   
	aAdd( aFields, {"HL4_DATA"	, "D", 8, 0} )		//Data da Venda            
	aAdd( aFields, {"HL4_DTENTR", "D", 8, 0} )		//Data da Entrega          	
	aAdd( aFields, {"HL4_DTIMPL", "D", 8, 0} )		//Data da Implantação      
	
	aAdd( aFields, {"HL4_NMPRIO", "N", 4, 0} )		//Prioridade do Pedido     
	aAdd( aFields, {"HL4_VVENDA", "N", 16, 2} )		//Valor da Venda Total        
	aAdd( aFields, {"HL4_QVENDA", "N", 16, 4} )		//Quantidade Vendida             
	aAdd( aFields, {"HL4_VIMPVD", "N", 16, 2} )		//Valor Impostos Venda        
	aAdd( aFields, {"HL4_VVMERC", "N", 16, 2} )		//Valor Venda Mercadoria      
	aAdd( aFields, {"HL4_VVNDLQ", "N", 16, 2} )		//Valor Venda Líquida         
	aAdd( aFields, {"HL4_QVENFC", "N", 16, 4} )		//Quantidade Vendida Familia Comercial
	aAdd( aFields, {"HL4_QVENFM", "N", 16, 4} )		//Quantidade Vendida Familia Material
	aAdd( aFields, {"HL4_VLDESV", "N", 16, 2} )		//Valor Desconto Venda        
	aAdd( aFields, {"HL4_VIPNIN", "N", 16, 2} )		//Valor Impostos não incidentes
		
	aAdd( aIndexes, {"HL4_ISTCIA", "HL4_LINPRO", "HL4_FILIAL"} )  
	
Return { aFields, aIndexes }	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVendas
Construtor do extrator para a tabela fato Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   02/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXVendas(aParameter) class BIXVendas
	Local aFKs := {}
	
	::BIXProcess(aParameter, , "HL4")
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   02/09/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
	method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXVendas
	Local aVldSF4		:= {}
	Local aVldACV		:= {}
	Local aVldSB1		:= {}
	Local aVldSA1		:= {}
	Local aVldHL4		:= {}
	Local aVldReg	 	:= {}
	Local aExcessao     := {}
	Local aMoedas		:= BIXGetMxF(::cTabStage)
	Local cBlqCred      := ""
	Local cMoeda		:= ""
	Local cMsg			:= ""                        
	Local nInd        	:= 1 
	Local nVlrTmp		:= 0
	Local cGRPCLI       := LK_EMPTY
	Local nTxMoeda		:= 0 
	Local nVlVenda		:= 0
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local lRepres 	:= LoadRepres() //Define a utilização do representante pelo cadastro do cliente.
	
	Private cRetAlias 	:= getNextAlias()  	 
	
	// Array contendo as informações de validação dos Lookups (Dependência do SF4)
	aAdd(aVldSF4, { "SF4" , 1 , {"(cRetAlias)->C6_TES"}	, "HJ9" , {"F4_CODIGO"} , .T. } ) // Dimensão Natureza da Operação	
	aAdd(aVldSF4, { "SX5" , 1 , {"'13'","SF4->F4_CF"}	, "HG0" , {"HL4_CFOP"}	, .T. } ) // Dimensão CFOP	  
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial 
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C6_PRODUTO"}, "HJ8" , {"B1_COD"}		, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}    , "HG2" , {"HL4_FAMMAT"}	, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}          , "HG3" , {"BM_GRUPO"}	, .T. } ) // Dimensão Grupo de Estoque      
	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->C6_UM"}     , "HHW" , {"AH_UNIMED"}  , .T. } ) // Dimensão Unid. Medida Item
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->C5_CLIENTE","(cRetAlias)->C5_LOJACLI"} , "HJ7" , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}, "HJB" , {"ACY_GRPVEN"}, .T. } ) // Dimensão Região Comercial
	
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHL4, { "SA4" , 1 , {"(cRetAlias)->C5_TRANSP"}, "HJ2" , {"A4_COD"}, .T. } ) // Dimensão Transportadora
	If !lRepres
		aAdd(aVldHL4, { "SA3" , 1 , {"(cRetAlias)->C5_VEND1"}, "HJC", {"A3_COD"}, .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHL4, { "SA3" , 1 , {"SA1->A1_VEND"}, "HJC" , {"A3_COD"}, .T. } ) // Dimensão Representante
	Endif  
	aAdd(aVldHL4, { "SE4" , 1 , {"(cRetAlias)->C5_CONDPAG"}, "HJA" , {"E4_CODIGO"}, .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHL4, { "DA0" , 1 , {"(cRetAlias)->C5_TABELA"}, "HGN" , {"DA0_CODTAB"}, .T. } ) // Dimensão Tabela de Preço
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, "HGB" , {"HL4_MICREG"}, .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, "HJB", {"HL4_REGIAO"}, .T. } ) // Dimensão Região	

	SC9->( dbSetOrder(1) )
	     
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	While (cRetAlias)->(! EoF() ) 
		nTxMoeda := 0
		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------		
		If cPaisLoc != "BRA" .Or. lTxMoeda
			nTxMoeda := (cRetAlias)->C5_TXMOEDA
		EndIf
					  
		aExcessao[1][6] := .T.
       	aVldReg[1][6] := .T. 
		cGRPCLI	:= LK_EMPTY
		nVlVenda := 0 
               
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		BIXVldIntegridade( cAlias, @aVldSF4, "SF4", xFilial("SF4") + (cRetAlias)->C6_TES )
    	BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cRetAlias)->C6_PRODUTO )
       	BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C6_PRODUTO )
       		
    	If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->C5_CLIENTE + (cRetAlias)->C5_LOJACLI ) )
			cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )  
			
	   		If Empty( SA1->A1_REGIAO ) // Validação da dimensão Microrregião.
				aExcessao[1][6] := .F. 
			EndIf
			
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HL4', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )						
		Else
	   		aExcessao[1][6] := .F.
	   		aVldReg[1][6]	:= .F.			
		EndIf 

		BIXVldIntegridade( cAlias, @aVldHL4 )
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd][1]

			(cAlias)->( dbAppend() ) 

			BIXGravaLookUp(cAlias, aVldHL4) // Grava Lookup da fato				
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSF4) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência	 
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HL4_MOEDA	 := aMoedas[nInd][2] 	// Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado  
			(cAlias)->HL4_GRPCLI := cGRPCLI 			// Dimensão Grupo de Clientes
			
			// Dimensão Situação de Crédito 
			If !MaAvalCred(SA1->A1_COD,SA1->A1_LOJA,(cRetAlias)->C6_VALOR,1,.T.,@cBlqCred)
				(cAlias)->HL4_STCRED := "4"
			Else
				(cAlias)->HL4_STCRED := "3"
			EndIf	
			
			// Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HL4_MICREG := BIXBEPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HL4_MICREG := BIXBEPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf
			    	
			// Validação Atributos - Dimensões Degeneradas
			//Situação do Item do Pedido      
			If SC9->(DbSeek(xFilial("SC9") + (cRetAlias)->C6_NUM + (cRetAlias)->C6_ITEM ))
				Do Case
				Case Empty(SC9->C9_BLEST) .And. Empty(SC9->C9_BLCRED) .And. Empty(SC9->C9_BLTMS) .And. (Empty(SC9->C9_BLWMS) .Or. SC9->C9_BLWMS >= '5') 
					(cAlias)->HL4_STITPV := STR0015 // "Liberado"
				Case (SC9->C9_BLCRED == '10' .Or. SC9->C9_BLCRED == 'ZZ') .And. (SC9->C9_BLEST == '10' .Or. SC9->C9_BLEST == 'ZZ') 
					(cAlias)->HL4_STITPV := STR0016 // "Faturado"
				Case !Empty(SC9->C9_BLCRED) .And. (SC9->C9_BLCRED <> '09' .Or. SC9->C9_BLCRED <> '10' .Or. SC9->C9_BLCRED <> 'ZZ') 
					(cAlias)->HL4_STITPV := STR0017 // "Bloq. por Crédito"
				Case !Empty(SC9->C9_BLEST) .And. (SC9->C9_BLEST  <> '09' .Or. SC9->C9_BLEST == '10' .Or. SC9->C9_BLEST == 'ZZ') 
					(cAlias)->HL4_STITPV := STR0018 // "Bloq. por Estoque"
				Case !Empty(SC9->C9_BLWMS) .And. (SC9->C9_BLWMS <= '5')
					(cAlias)->HL4_STITPV := STR0019 // "Bloq. por WMS"
				Case !Empty(SC9->C9_BLTMS) 
					(cAlias)->HL4_STITPV := STR0020 // "Bloq. por TMS"
				Case SC9->C9_BLCRED == '09'	
					(cAlias)->HL4_STITPV := STR0020 // "Bloq. por TMS"
				EndCase
			EndIf				
						
			//Situação do Pedido
			Do Case
			Case Empty((cRetAlias)->C5_LIBEROK) .And. Empty((cRetAlias)->C5_NOTA) .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL4_STPEDV := STR0021 // "Aberto"
			Case !Empty((cRetAlias)->C5_NOTA) .Or. ((cRetAlias)->C5_LIBEROK == 'E') .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL4_STPEDV := STR0022 // "Encerrado"	
			Case !Empty((cRetAlias)->C5_LIBEROK) .And. Empty((cRetAlias)->C5_NOTA) .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL4_STPEDV := STR0015 // "Liberado"
			Case ((cRetAlias)->C5_BLQ == '1')       
		   		(cAlias)->HL4_STPEDV := STR0023 // "Bloqueado por Regra"
			Case ((cRetAlias)->C5_BLQ == '2')
		  		(cAlias)->HL4_STPEDV := STR0024 // "Bloqueado por Verba"
			EndCase     
			
			// Atributos - Dimensões Degeneradas	
		
			(cAlias)->HL4_TPCPIT := DESC_EMPTY                                              // Tipo de Item do Pedido
			(cAlias)->HL4_NMPRIO := NUM_EMPTY                                               // Prioridade do Pedido	 
			(cAlias)->HL4_PEDIDO := (cRetAlias)->C5_NUM                                             // Número do Pedido de Venda
			(cAlias)->HL4_NMITVD := (cRetAlias)->C6_ITEM                                            // Número do Item
			(cAlias)->HL4_DTENTR := IIf(!Empty((cRetAlias)->C6_ENTREG),(cRetAlias)->C6_ENTREG,DATE_EMPTY)   // Data da Entrega
			(cAlias)->HL4_DTIMPL := IIf(!Empty((cRetAlias)->C5_EMISSAO),(cRetAlias)->C5_EMISSAO,DATE_EMPTY) // Data da Implantação
			(cAlias)->HL4_DATA   := IIf(!Empty((cRetAlias)->C5_EMISSAO),(cRetAlias)->C5_EMISSAO,DATE_EMPTY) // Data da Venda
			(cAlias)->HL4_TRARED := BIXBEPkOrigem({{"A4_COD", (cRetAlias)->C5_REDESP }}, "SA4")     // Transportadora Redespacho
			
			// Indicadores 
			nVlrTmp := ( BIXVldValor((cRetAlias)->C6_PRUNIT, (cRetAlias)->C6_PRCVEN, 1) * (cRetAlias)->C6_QTDVEN )				
			nVlVenda := BIXConvValor((cRetAlias)->C6_VALOR, (cRetAlias)->C5_MOEDA, cMoeda, (cRetAlias)->C5_EMISSAO, nTxMoeda)				
			
			(cAlias)->HL4_QVENDA := (cRetAlias)->C6_QTDVEN	                                                   // Qtde Vendida
			(cAlias)->HL4_VIMPVD := NUM_EMPTY		                                                   // Vl Impostos Venda				
			(cAlias)->HL4_QVENFC := NUM_EMPTY		                                                   // Qtde Vendida Família Comercial 
			(cAlias)->HL4_QVENFM := NUM_EMPTY		                                                   // Qtde Vendida Família Material  				
			(cAlias)->HL4_VLDESV := BIXConvValor(nVlrTmp,(cRetAlias)->C5_MOEDA,cMoeda,(cRetAlias)->C5_EMISSAO, nTxMoeda)  // Vl Desconto Venda
			(cAlias)->HL4_VVNDLQ := nVlVenda  	// Vl Venda Líquida
			(cAlias)->HL4_VVMERC := nVlVenda	// Vl Venda Mercadoria
			(cAlias)->HL4_VVENDA := nVlVenda	// Vl Venda Total
			(cAlias)->HL4_VIPNIN := NUM_EMPTY	// Vl Impostos Não Incidentes
		Next nInd
		(cRetAlias)->( dbSkip() )	       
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

	cQuery := "SELECT C5_NUM, C5_CLIENTE, C5_LOJACLI, C5_TRANSP, C5_VEND1, " 
	cQuery += "   C5_CONDPAG, C5_TABELA, C5_LIBEROK, C5_NOTA, C5_BLQ, "
	cQuery += "   C5_EMISSAO, C5_REDESP, C5_TXMOEDA, C5_MOEDA, SC5.R_E_C_N_O_ ID, "
	cQuery += "   C6_NUM, C6_PRODUTO, C6_ITEM, C6_ENTREG, C6_TES, C6_VALOR, "
	cQuery += "   C6_PRUNIT, C6_PRCVEN, C6_QTDVEN, C6_UM "  
 	cQuery += "FROM " + RetSqlName("SC5") + " SC5 "
 	cQuery += "INNER JOIN " + RetSQLName("SC6") + " SC6 "
 	cQuery += "ON C6_FILIAL = C5_FILIAL "
	cQuery += "   AND C6_NUM = C5_NUM "
	cQuery += "   AND SC6.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE C5_FILIAL = '" + xFilial("SC5") + "' " 
	cQuery += "   AND C5_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	cQuery += "   AND C5_TIPO = 'N'  " 
	cQuery += "   AND SC5.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY C5_EMISSAO"

	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)  

	TcSetField( cRetAlias, "C5_EMISSAO", "D", 8, 0 ) 		
	TcSetField( cRetAlias, "C6_ENTREG", "D", 8, 0 )
Return NIL
