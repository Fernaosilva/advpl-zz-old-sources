#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFATOS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartVendas
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   01/09/2010
/*/
//-------------------------------------------------------------------
Function BIXCartVendas( aParameter )
	BIXCartVendas():BIXCartVendas( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartVendas
A tabela fato carteira de vendas apresenta informações dos pedidos de 
venda em aberto, armazenando o histórico diário da carteira de pedidos.

@author  BI TEAM
@version P12 
@since   01/09/2010
/*/
//-------------------------------------------------------------------
Class BIXCartVendas from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCartVendas() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   05/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXCartVendas
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   05/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXCartVendas
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   05/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXCartVendas 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")
	 
	aAdd( aFields, {"HL3_EMPRES"	, "C", 32, 0, UK } ) //"Empresa" 
	aAdd( aFields, {"HL3_ESTABL"	, "C", 32, 0, UK } ) //"Estabelecimento"
	aAdd( aFields, {"HL3_STCRED"	, "C", 32, 0, UK } ) //"Situação Crédito"
	aAdd( aFields, {"HL3_ROTA"		, "C", 32, 0, UK } ) //"Rota"
	aAdd( aFields, {"HL3_CANALV"	, "C", 32, 0, UK } ) //"Canal de Venda" 
	aAdd( aFields, {"HL3_MICREG"   	, "C", 32, 0, UK } ) //"Microrregião"
	aAdd( aFields, {"HL3_PRDUTO"   	, "C", 32, 0, UK } ) //"Produto Comercial"
	aAdd( aFields, {"HL3_REFER"   	, "C", 32, 0, UK } ) //"Referência"
	aAdd( aFields, {"HL3_MOEDA"   	, "C", 32, 0, UK } ) //"Moeda"
	aAdd( aFields, {"HL3_GRPCLI"   	, "C", 32, 0, UK } ) //"Grupo de Cliente"
	aAdd( aFields, {"HL3_UNDNEG"   	, "C", 32, 0, UK } ) //"Unidade de Negócio"
	aAdd( aFields, {"HL3_TRARED"   	, "C", 32, 0, UK } ) //"Transportadora Redespacho"
	aAdd( aFields, {"HL3_REGIAO"   	, "C", 32, 0, FK, cRegion } ) //"Região"
	aAdd( aFields, {"HL3_REPRES"	, "C", 32, 0, FK, "SA3" } ) //"Representante"
	aAdd( aFields, {"HL3_TRANSP"	, "C", 32, 0, FK, "SA4" } ) //"Transportadora"
	aAdd( aFields, {"HL3_FAMCOM"   	, "C", 32, 0, FK, "ACU" } ) //"Família Comercial"
	aAdd( aFields, {"HL3_FAMMAT"   	, "C", 32, 0, FK, "SX5" } ) //"Família Material"
	aAdd( aFields, {"HL3_GRPEST"   	, "C", 32, 0, FK, "SBM" } ) //"Grupo de Estoque"
	aAdd( aFields, {"HL3_ITEM"   	, "C", 32, 0, FK, "SB1" } ) //"Item"
	aAdd( aFields, {"HL3_REGCOM"   	, "C", 32, 0, FK, "ACY" } ) //"Região Comercial"
	aAdd( aFields, {"HL3_NATOPR"   	, "C", 32, 0, FK, "SF4" } ) //"Natureza da Operação"
	aAdd( aFields, {"HL3_CFOP"   	, "C", 32, 0, FK, "SX5" } ) //"CFOP"
	aAdd( aFields, {"HL3_TABPCO"   	, "C", 32, 0, FK, "DA0" } ) //"Tabela de Preço"
	aAdd( aFields, {"HL3_CONDPG"   	, "C", 32, 0, FK, "SE4" } ) //"Condição de Pagamento"
	aAdd( aFields, {"HL3_CLIENT"   	, "C", 32, 0, FK, "SA1" } ) //"Cliente"
	aAdd( aFields, {"HL3_UNITEM"   	, "C", 32, 0, FK, "SAH" } ) //"Unidade de Medida do Item"
	aAdd( aFields, {"HL3_PEDIDO"   	, "C", 12, 0 } )
	aAdd( aFields, {"HL3_NMITVD"   	, "C", 10, 0 } )	
	aAdd( aFields, {"HL3_STPEDV"   	, "C", 20, 0 } )
	aAdd( aFields, {"HL3_STITPV"   	, "C", 20, 0 } )
	aAdd( aFields, {"HL3_TPCPIT"   	, "C", 20, 0 } )              

	aAdd( aFields, {"HL3_QCARFC"   	, "N", 18, 4 } )
	aAdd( aFields, {"HL3_QCARFM"   	, "N", 18, 4 } )
	aAdd( aFields, {"HL3_QCARTE"   	, "N", 18, 4 } )
	aAdd( aFields, {"HL3_VCARTE"   	, "N", 18, 2 } )
	aAdd( aFields, {"HL3_NMPRIO"   	, "N", 04, 0 } )
	aAdd( aFields, {"HL3_DTEXTR"   	, "D", 08, 0 } )
	aAdd( aFields, {"HL3_DTENTR"   	, "D", 08, 0 } )

	aAdd( aIndexes, {"HL3_ISTCIA", "HL3_LINPRO", "HL3_FILIAL"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartVendas
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   01/09/2010
/*/
//-------------------------------------------------------------------
Method BIXCartVendas( aParameter ) class BIXCartVendas
	::BIXProcess( aParameter,, "HL3",,,, .T. ) 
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
@since   01/09/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCartVendas
	Local aVldACV    	:= {}
	Local aVldSB1    	:= {}   
	Local aVldSF4    	:= {}       
	Local aVldSA1    	:= {}     
	Local aVldHL3    	:= {}     
	Local aExcessao  	:= {}
	Local aVldReg	 	:= {}
	Local aMoedas    	:= BIXGetMxF(::cTabStage)
	Local cBlqCred   	:= ""
	Local cMoeda     	:= ""                        
	Local cMsg       	:= ""  
	Local cPedido		:= ""
	Local nInd       	:= 1 
	Local nVlrTmp    	:= 0 
	Local nTotalPedido 	:= 0 
	Local cGRPCLI    	:= LK_EMPTY
	Local nTxMoeda	:= 0   
	Local lCredito	:= .F. 
	Local lTxMoeda 	:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local lRepres 	:= LoadRepres() //Define a utilização do representante pelo cadastro do cliente.
	
	Private cRetAlias := getNextAlias()   
	Private cSubAlias := GetNextAlias()   
	                       
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial   
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)                                                
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C6_PRODUTO"}	, "HJ8" , {"B1_COD"}       	, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}     , "HG2" , {"HL3_FAMMAT"}	, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}           , "HG3" , {"BM_GRUPO"}     	, .T. } ) // Dimensão Grupo de Estoque
	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->C6_UM"}      , "HHW" , {"AH_UNIMED"}   	, .T. } ) // Dimensão Unid. Medida Item
	
	// Array contendo as informações de validação dos Lookups (Dependência do SF4)
	aAdd(aVldSF4, { "SF4" , 1 , {"(cRetAlias)->C6_TES"}		, "HJ9" ,  {"F4_CODIGO"}    , .T. } ) // Dimensão Natureza da Operação	
	aAdd(aVldSF4, { "SX5" , 1 , {"'13'","SF4->F4_CF"}		, "HG0" ,  {"HL3_CFOP"}     , .T. } ) // Dimensão CFOP	        
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->C5_CLIENTE","(cRetAlias)->C5_LOJACLI"}, "HJ7" , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}, "HJ0" , {"ACY_GRPVEN"}	, .T. } ) // Dimensão Grupo de Cliente

	// Array contendo as informações de validação dos Lookups (Fato)
	If !lRepres
		aAdd(aVldHL3, { "SA3" , 1 , {"(cRetAlias)->C5_VEND1"}, "HJC" , {"A3_COD"}, .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHL3, { "SA3" , 1 , {"SA1->A1_VEND"}		, "HJC" , {"A3_COD"}, .T. } ) // Dimensão Representante
	EndIf
	     
	aAdd(aVldHL3, { "SA4" , 1 , {"(cRetAlias)->C5_TRANSP"}  , "HJ2" , {"A4_COD"}	, .T. } ) // Dimensão Transportadora 
	aAdd(aVldHL3, { "SE4" , 1 , {"(cRetAlias)->C5_CONDPAG"}	, "HJA" , {"E4_CODIGO"} , .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHL3, { "DA0" , 1 , {"(cRetAlias)->C5_TABELA"}	, "HGN" , {"DA0_CODTAB"}, .T. } ) // Dimensão Tabela de Preço
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, "HGB" , {"HL3_MICREG"}, .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, "HJB", {"HL3_REGIAO"}	, .T. } ) // Dimensão Região	

	chkfile("SC5") // Pedidos de Venda
  	SC5->( dbSetOrder(2) ) // C5_FILIAL+DTOS(C5_EMISSAO)+C5_NUM

  	chkfile("SC6") // Itens dos Pedidos de Venda
  	SC6->( dbSetOrder(1) ) // C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO 
	
	chkfile("SF4") // Tipos de Entrada e Saida
	SF4->( dbSetOrder(1) ) // F4_FILIAL+F4_CODIGO	 
	
	chkfile("SA1") // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA

	chkfile("SB1") // Produto
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD

	chkfile("ACV") // Categoria x Grupo ou Produto  	
	ACV->( dbSetOrder(5) ) // ACV_FILIAL+ACV_CODPRO+ACV_CATEGO     

	chkfile("SF2")  	
	SF2->( dbSetOrder(1) )
	
	chkfile("SC9")  	
	SC9->( dbSetOrder(1) )
	
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )

	While (cRetAlias)->(! EoF() )
		nTxMoeda 		:= 0
		nTotalPedido 	:= 0
		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------			
		If cPaisLoc != "BRA" .Or. lTxMoeda
			nTxMoeda := (cRetAlias)->C5_TXMOEDA 
		EndIf        		
					   			 			
	 	aExcessao[1][6] 	:= .T.
	 	aVldReg[1][6] 	:= .T. 
		cGRPCLI			:= LK_EMPTY
		
	 	//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->C5_CLIENTE + (cRetAlias)->C5_LOJACLI ) )
   			cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )
   			 
 			//-------------------------------------------------------------------
			// Valida da dimensão Microrregião.  
			//-------------------------------------------------------------------  				
			If Empty( SA1->A1_REGIAO ) 
				aExcessao[1][6] := .F. 
			EndIf	
						
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HL3', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )   
		Else
			aExcessao[1][6] := .F.
			aVldReg[1][6] 	:= .F.
   		EndIf   
		
	 	BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C6_PRODUTO ) 
       	BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cRetAlias)->C6_PRODUTO ) 
		BIXVldIntegridade( cAlias, @aVldSF4, "SF4", xFilial("SF4") + (cRetAlias)->C6_TES )                                                                                          
		BIXVldIntegridade( cAlias, @aVldHL3)  
		        
		//-------------------------------------------------------------------
		// Calcula o valor total do pedido.  
		//-------------------------------------------------------------------  
		If ! ( cPedido == (cRetAlias)->C5_NUM )
			//-------------------------------------------------------------------
			// Recupera os itens do pedido de venda.  
			//-------------------------------------------------------------------  			
			BIXSubFlow( cSubAlias , (cRetAlias)->C5_NUM  )
			
			While (cSubAlias)->( !EOF() )
				nTotalPedido += ( ( (cRetAlias)->C6_QTDVEN - (cRetAlias)->C6_QTDENT ) * (cRetAlias)->C6_PRCVEN )
				(cSubAlias)->( DbSkip() )
			End
			(cSubAlias)->( DBCloseArea() )

		 	//-------------------------------------------------------------------
			// Identifica o pedido que está sendo processado.  
			//-------------------------------------------------------------------		 	  
		 	cPedido := (cRetAlias)->C5_NUM
		 	
		 	//-------------------------------------------------------------------
			// Verifica a situação de crédito do cliente.  
			//-------------------------------------------------------------------
			lCredito := MaAvalCred(SA1->A1_COD, SA1->A1_LOJA, nTotalPedido, 1, .T., @cBlqCred )  
	 	EndIf	      
   
		For nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd][1]

		    (cAlias)->( dbAppend() )	 
		   
			BIXGravaLookUp(cAlias, aVldHL3) // Grava Lookup da fato				
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSF4) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência	
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
		
			(cAlias)->HL3_MOEDA	 := cMoeda  // Dimensão Moeda 
			(cAlias)->HL3_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes 
			
			// Dimensão Situação de Crédito. 
			(cAlias)->HL3_STCRED := If( lCredito, "3", "4" )

			// Dimensão Microrregião.
			(cAlias)->HL3_MICREG := BIXBEPkOrigem({{"A1_COD", If ( aExcessao[1][6], SA1->A1_REGIAO, LK_EMPTY )},{"A1_LOJA", ''}}, "SA1") 
		
			// Data de Entrega.               
			If SC9->(DbSeek(xFilial("SC9") + (cRetAlias)->C6_NUM + (cRetAlias)->C6_ITEM ))
				If SF2->(DbSeek(xFilial("SF2") + SC9->C9_NFISCAL + SC9->C9_SERIENF + SC9->C9_CLIENTE + SC9->C9_LOJA)) .AND. !Empty(SF2->F2_DTENTR)
					(cAlias)->HL3_DTENTR := SF2->F2_DTENTR
				Else
					If !Empty((cRetAlias)->C6_ENTREG)
						(cAlias)->HL3_DTENTR := (cRetAlias)->C6_ENTREG
					Else
						(cAlias)->HL3_DTENTR := DATE_EMPTY
					EndIf
				EndIf
			Else
				(cAlias)->HL3_DTENTR := DATE_EMPTY
			EndIf
		
			// Situação do Item do Pedido   
			Do Case
			Case Empty(SC9->C9_BLEST) .And. Empty(SC9->C9_BLCRED) .And. Empty(SC9->C9_BLTMS) .And. (Empty(SC9->C9_BLWMS) .Or. SC9->C9_BLWMS >= '5') 
				(cAlias)->HL3_STITPV := STR0015 // "Liberado"
			Case (SC9->C9_BLCRED == '10' .Or. SC9->C9_BLCRED == 'ZZ') .And. (SC9->C9_BLEST == '10' .Or. SC9->C9_BLEST == 'ZZ') 
				(cAlias)->HL3_STITPV := STR0016 // "Faturado"					
			Case !Empty(SC9->C9_BLCRED) .And. (SC9->C9_BLCRED <> '09' .Or. SC9->C9_BLCRED <> '10' .Or. SC9->C9_BLCRED <> 'ZZ')
				(cAlias)->HL3_STITPV := STR0017 // "Bloqueado por Crédito"                                                                           
			Case !Empty(SC9->C9_BLEST) .And. (SC9->C9_BLEST  <> '09' .Or. SC9->C9_BLEST == '10' .Or. SC9->C9_BLEST == 'ZZ')   
				(cAlias)->HL3_STITPV := STR0018 // "Bloq. por Estoque"
			Case !Empty(SC9->C9_BLWMS) .And. (SC9->C9_BLWMS <= '5') 
				(cAlias)->HL3_STITPV := STR0019 // "Bloq. por WMS"  
			Case !Empty(SC9->C9_BLTMS)   
				(cAlias)->HL3_STITPV := STR0020 // "Bloq. por TMS"
			Case SC9->C9_BLCRED == '09'   
				(cAlias)->HL3_STITPV := STR0020 // "Bloq. por TMS"
			EndCase

			// Situação do Pedido 
			Do Case
			Case Empty((cRetAlias)->C5_LIBEROK) .And. Empty((cRetAlias)->C5_NOTA) .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL3_STPEDV := STR0021 // "Aberto"
			Case !Empty((cRetAlias)->C5_NOTA) .Or. ((cRetAlias)->C5_LIBEROK == 'E') .And. Empty((cRetAlias)->C5_BLQ)
		   		(cAlias)->HL3_STPEDV := STR0022 // "Encerrado"
			Case !Empty((cRetAlias)->C5_LIBEROK) .And. Empty((cRetAlias)->C5_NOTA) .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL3_STPEDV := STR0015 // "Liberado" 
			Case ((cRetAlias)->C5_BLQ == '1')                                                                   
				(cAlias)->HL3_STPEDV := STR0023 // "Bloqueado por Regra"							 	
			Case ((cRetAlias)->C5_BLQ == '2')                                        
				(cAlias)->HL3_STPEDV := STR0024 // "Bloqueado por Verba"
			EndCase

			// Atributos - Dimensão Degeneradas
			(cAlias)->HL3_TPCPIT := DESC_EMPTY                                                		// Tipo de Item do Pedido
			(cAlias)->HL3_NMPRIO := NUM_EMPTY                                                 		// Prioridade do Pedido 
			(cAlias)->HL3_PEDIDO := (cRetAlias)->C5_NUM                                             // Número do Pedido de Venda 
			(cAlias)->HL3_NMITVD := (cRetAlias)->C6_ITEM                                            // Número do Item
			(cAlias)->HL3_TRARED := BIXBEPkOrigem({{"A4_COD", (cRetAlias)->C5_REDESP }}, "SA4")     // Transportadora Redespacho
				 				
			// Indicadores	 
			nVlrTmp := (((cRetAlias)->C6_QTDVEN-(cRetAlias)->C6_QTDENT) * (cRetAlias)->C6_PRCVEN)
				
			(cAlias)->HL3_QCARFC := NUM_EMPTY	                                              							// Qtde Carteira Família Comercial
			(cAlias)->HL3_QCARFM := NUM_EMPTY                                                 							// Qtde Carteira Família Material
			(cAlias)->HL3_QCARTE := ((cRetAlias)->C6_QTDVEN - (cRetAlias)->C6_QTDENT)                         			// Qtde Carteira
			(cAlias)->HL3_VCARTE := BIXConvValor(nVlrTmp,(cRetAlias)->C5_MOEDA,cMoeda,(cRetAlias)->C6_ENTREG, nTxMoeda) // Vl Carteira
		Next nInd
		
		(cRetAlias)->( DbSkip() )	  
	Enddo
	
   	(cRetAlias)->( DBCloseArea() )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela DTC 
(Doc. Cliente para Transporte) da filial corrente.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P11 
@since   03/06/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local nInterval	:= BIXParInfo( PARM_PERVENDA, "N", 24 ) 
	Local cBeginDate	:= ""
	Local cQuery 		:= ""  

	cBeginDate	:= DToS( Date() - ( nBIVal( nInterval ) * ( 30 ) ) )    
	
	cQuery := "SELECT C5_NUM, C5_CLIENTE, C5_LOJACLI, C5_LIBEROK, C5_NOTA, "
	cQuery += "   C5_BLQ, C5_REDESP, C5_MOEDA, C5_TXMOEDA, C5_VEND1, "
	cQuery += "   C5_TRANSP, C5_CONDPAG, C5_TABELA, SC5.R_E_C_N_O_ ID, " 
	cQuery += "   C6_NUM, C6_ITEM, C6_PRODUTO, C6_TES, C6_QTDVEN, "
	cQuery += "   C6_QTDENT, C6_PRCVEN, C6_ENTREG, C6_UM "
	cQuery += "FROM " + RetSqlName("SC5") + " SC5 " 
	cQuery += "INNER JOIN " + RetSqlName("SC6") + " SC6 "
	cQuery += "   ON C5_FILIAL = C6_FILIAL "
	cQuery += "   AND C5_NUM = C6_NUM "
	cQuery += "   AND SC6.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE C5_FILIAL = '" + xFilial("SC5") + "' "
	cQuery += "   AND C5_LIBEROK = ' ' "
	cQuery += "   AND C5_NOTA = ' ' "
	cQuery += "   AND C5_TIPO = 'N'  "  
	cQuery += "   AND C5_EMISSAO >= '" + cBeginDate + "' "
	cQuery += "   AND SC5.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY C5_EMISSAO"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "C6_ENTREG", "D", 8, 0 )  
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSubFlow
Fluxo que retorma os itens do pedido

@param cTemp, caracter, Alias temporário.
@param cOrder, caracter, Pedido a ser pesquisado. 

@author  Márcia Junko
@version P12 
@since   05/10/2016  
/*/
//-------------------------------------------------------------------
Static Function BIXSubFlow( cTemp, cOrder ) 
	Local cQuery 	:= ""
	
	Default cTemp	:= ""
	Default cOrder 	:= ""

	//-------------------------------------------------------------------
	// Monta o DML. 
	//-------------------------------------------------------------------  	
	cQuery += " SELECT "
	cQuery += " 	SC6.C6_QTDVEN,"
	cQuery += "		SC6.C6_QTDENT," 
	cQuery += " 	SC6.C6_PRCVEN "
	cQuery += " FROM " + RetSqlName("SC6") + " SC6 " 
	cQuery += " WHERE "
	cQuery += "		SC6.C6_FILIAL = '" + xFilial("SC6") + "'"
	cQuery += " 	AND "
	cQuery += "		SC6.C6_NUM = '" + cOrder + "'"
	cQuery += "		AND "
	cQuery += "		SC6.D_E_L_E_T_ = ' '"
	
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )  
	
	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp, .T., .F. )
Return Nil