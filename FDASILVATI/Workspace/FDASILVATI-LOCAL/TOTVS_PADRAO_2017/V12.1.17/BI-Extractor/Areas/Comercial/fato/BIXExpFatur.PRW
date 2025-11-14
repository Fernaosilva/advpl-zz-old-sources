#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpFatur
Função de acesso ao extrator.

@author  BI TEAM
@version P11 
@since   17/08/2010
/*/
//-------------------------------------------------------------------             
Function BIXExpFatur(aParameter)
	BIXExpFatur():BIXExpFatur(aParameter)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpFatur
Extrator para a tabela fato Exportação - Faturamento.

@author  BI TEAM
@version P2 
@since   17/08/2010
/*/
//-------------------------------------------------------------------
Class BIXExpFatur from BIXProcess
	Method New() CONSTRUCTOR
	method BIXExpFatur() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author Helio Leal
@version P12 
@since   31/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXExpFatur
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author Helio Leal
@version P12 
@since   31/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXExpFatur
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author Helio Leal
@version P12 
@since   31/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXExpFatur 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")

	aAdd( aFields, {"HQ2_PRDUTO", "C", 32, 0, UK} ) //"Produto Comercial"
	aAdd( aFields, {"HQ2_REFER"	, "C", 32, 0, UK} ) //"Referência"
	aAdd( aFields, {"HQ2_ITINER", "C", 32, 0, UK} ) //"Itinerário"
	aAdd( aFields, {"HQ2_EMPRES", "C", 32, 0, UK} ) //"Empresa"
	aAdd( aFields, {"HQ2_ESTABL", "C", 32, 0, UK} ) //"Estabelecimento"
	aAdd( aFields, {"HQ2_CANALV", "C", 32, 0, UK} ) //"Canal de vendas"
	aAdd( aFields, {"HQ2_MICREG", "C", 32, 0, UK} ) //"Microregião"
	aAdd( aFields, {"HQ2_GRPCLI", "C", 32, 0, UK} ) //"Grupo de Clientes"
	aAdd( aFields, {"HQ2_MOEDA"	, "C", 32, 0, UK} ) //Moeda
	aAdd( aFields, {"HQ2_UNDNEG", "C", 32, 0, UK} ) // Unidade de negócio.	
	aAdd( aFields, {"HQ2_FORNTI", "C", 32, 0, UK} ) // Transp Inter.
	aAdd( aFields, {"HQ2_FORNAC", "C", 32, 0, UK} ) // Agente Carga.
	aAdd( aFields, {"HQ2_FORNDP", "C", 32, 0, UK} ) // Despachante.
	aAdd( aFields, {"HQ2_FORNSG", "C", 32, 0, UK} ) // Seguradora.
	aAdd( aFields, {"HQ2_NATEXP", "C", 32, 0, UK} ) // Natu Exporta.
	aAdd( aFields, {"HQ2_FAMCOM", "C", 32, 0, FK, "ACU"} ) //"Família Comercial"
	aAdd( aFields, {"HQ2_TRANSP", "C", 32, 0, FK, "SA4"} ) //"Transportadora"
	aAdd( aFields, {"HQ2_REPRES", "C", 32, 0, FK, "SA3"} ) //"Representante"
	aAdd( aFields, {"HQ2_ITEM"	, "C", 32, 0, FK, "SB1"} ) //"Item"
	aAdd( aFields, {"HQ2_GRPEST", "C", 32, 0, FK, "SBM"} ) //"Grupo Estoque"
	aAdd( aFields, {"HQ2_CONDPG", "C", 32, 0, FK, "SE4"} ) //"Condição de pagamento"
	aAdd( aFields, {"HQ2_CLIENT", "C", 32, 0, FK, "SA1"} ) //"Cliente"
	aAdd( aFields, {"HQ2_INCOTR", "C", 32, 0, FK, "SYJ"} ) //"Incoterm"
	aAdd( aFields, {"HQ2_REGCOM", "C", 32, 0, FK, "ACY"} ) //"Região Comercial"
	aAdd( aFields, {"HQ2_NATOPR", "C", 32, 0, FK, "SF4"} ) //"Natureza da operação"
	aAdd( aFields, {"HQ2_UNITEM", "C", 32, 0, FK, "SAH"} ) //"Unidade de Medida do Item"
	aAdd( aFields, {"HQ2_CFOP"	, "C", 32, 0, FK, "SX5"} ) //"CFOP"
	aAdd( aFields, {"HQ2_FAMMAT", "C", 32, 0, FK, "SX5"} ) //"Família Material"
	aAdd( aFields, {"HQ2_VIATRA", "C", 32, 0, FK, "SX5"} ) //"Via Transporte"
	aAdd( aFields, {"HQ2_SITEXP", "C", 32, 0, FK, "SX5"} ) //"Situação Exportação"
	aAdd( aFields, {"HQ2_REGIAO", "C", 32, 0, FK, cRegion} ) //"Região"
	aAdd( aFields, {"HQ2_SEQINF", "C", 10, 0} )	//Seq Item Not
	aAdd( aFields, {"HQ2_SERNF"	, "C", 08, 0} )	//SÚrie da NF
	aAdd( aFields, {"HQ2_NUMNF"	, "C", 35, 0} )	//Numero da NF
	aAdd( aFields, {"HQ2_NPREXP", "C", 20, 0} )	//Numero Proc Exp
	aAdd( aFields, {"HQ2_PEDIDO", "C", 12, 0} )	//Numero Ped Vend
	aAdd( aFields, {"HQ2_SEQIPE", "C", 10, 0} )	//Seq Item Ped
	aAdd( aFields, {"HQ2_DATA"	, "D", 8, 0} )	//Data Emissão NF
	aAdd( aFields, {"HQ2_DTEXPP", "D", 8, 0} )	//Data Implantação da Exportação
	aAdd( aFields, {"HQ2_DTEMBA", "D", 8, 0} )	//Data Embarque
	aAdd( aFields, {"HQ2_QTPESL", "N", 16, 4} )	// Peso Líquido
	aAdd( aFields, {"HQ2_QTPESB", "N", 16, 4} )	// Peso Bruto
	aAdd( aFields, {"HQ2_VLULIQ", "N", 16, 2} )	// Vl Unitário Líquido
	aAdd( aFields, {"HQ2_VLUORI", "N", 16, 2} )	// Vl Unitário Orig
	aAdd( aFields, {"HQ2_QFATIT", "N", 16, 4} )	// Qtde Fat Itm
	aAdd( aFields, {"HQ2_VLTOTP", "N", 16, 2} )	// Vl Total Pro
	aAdd( aFields, {"HQ2_VDESEX", "N", 16, 2} )	// Vl Desc Expo
	aAdd( aFields, {"HQ2_VDESPD", "N", 16, 2} )	// Vl Despesa Direta
	aAdd( aFields, {"HQ2_VDESPI", "N", 16, 2} )	// Vl Despesa Indireta
	aAdd( aFields, {"HQ2_VLLIQP", "N", 16, 2} )	// Vl Líquido Proce.
	aAdd( aFields, {"HQ2_VDSEXT", "N", 16, 2} )	// Vl Despesa Ext.

	aAdd( aIndexes, {"HQ2_ISTCIA", "HQ2_LINPRO", "HQ2_FILIAL"} )	
Return { aFields, aIndexes }	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpFatur
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   03/09/2010
/*/
//-------------------------------------------------------------------
method BIXExpFatur(aParameter) class BIXExpFatur
	::BIXProcess(aParameter,, "HQ2")	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXExpFatur    
	Local aVldACV    := {}
	Local aVldSA1    := {}
	Local aVldSB1    := {} 
	Local aVldEEC    := {}
	Local aVldHQ2    := {}    
	Local aVldSYQ    := {}
	Local aVldReg	 := {}
	Local aExcessao  := {}
	Local aMoedas    := BIXGetMxF(::cTabStage)
	Local cMoeda     := ""      
	Local cMsg       := ""
	Local nInd       := 1          
	Local nVlrTmp    := 0
	Local cGRPCLI    := LK_EMPTY
	Local nTxMoeda	 := 0
	Local cQuery	 := ""
	Local lTxMoeda 	 := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local lRepres 	 := LoadRepres() //Define a utilização do representante pelo cadastro do cliente.
	
	Private cRetAlias := getNextAlias()  
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial   	
	
	// Array contendo as informações de validação dos Lookups (Dependência do SYQ)
	aAdd(aVldSYQ, { "SX5" , 1 , {"'Y3'", "" }, "HGR" , {"HQ2_VIATRA"}, .T. } ) // Dimensão Via Transporte
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)        
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->D2_CLIENTE","(cRetAlias)->D2_LOJA"}  , "HJ7" , {"A1_COD","A1_LOJA"}   , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}				, "HGD" , {"ACY_GRPVEN"}, .T. } ) // Dimensão Região Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)  
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D2_COD"}  		, "HJ8" , {"B1_COD"}  	, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SBM" , 1 , {"(cRetAlias)->B1_GRUPO"}     	, "HG3" , {"BM_GRUPO"}  , .T. } ) // Dimensão Grupo de Estoque  
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cRetAlias)->B1_TIPO"}	, "HG2" , {"HQ2_FAMMAT"}, .T. } ) // Dimensão Família Material
  	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->D2_UM"}        	, "HHW" , {"AH_UNIMED"}	, .T. } ) // Dimensão Unid. Medida Item
	
	// Array contendo as informações de validação dos Lookups (Dependência do EEC)   
	aAdd(aVldEEC, { "SYJ" , 1 , {"EEC->EEC_INCOTE"}      	, "HGM" , {"YJ_COD"}	, .T. } ) // Dimensão Incoterm   	
	aAdd(aVldEEC, { "SX5" , 1 , {"'YC'","EEC->EEC_STATUS"}  , "HGJ" , {"HQ2_SITEXP"}, .T. } ) // Dimensão Situação Exportação  
	
	// Array contendo as informações de validação dos Lookups (Fato)	              
	aAdd(aVldHQ2, { "SA4" , 1 , {"(cRetAlias)->F2_TRANSP"}, "HJ2" , {"A4_COD"}		, .T. } ) // Dimensão Transportadora    
	aAdd(aVldHQ2, { "SE4" , 1 , {"(cRetAlias)->F2_COND"}  , "HJA" , {"E4_CODIGO"}	, .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHQ2, { "SF4" , 1 , {"(cRetAlias)->D2_TES"}	  , "HJ9" , {"F4_CODIGO"}   , .T. } ) // Dimensão Natureza da Operação	
	
	If !lRepres
		aAdd(aVldHQ2, { "SA3" , 1 , {"(cRetAlias)->F2_VEND1"}, "HJC", {"A3_COD"}, .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHQ2, { "SA3" , 1 , {"SA1->A1_VEND"}, "HJC" , {"A3_COD"}, .T. } ) // Dimensão Representante
	EndIf 
	aAdd(aVldHQ2, { "SX5" , 1 , {"'13'","(cRetAlias)->D2_CF"}, "HG0"  , {"HQ2_CFOP"}, .T. } ) // Dimensão CFOP
                
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, "HGB" , {"HQ2_MICREG"}, .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SYA", 1, {"SA1->A1_PAIS"}, "HJB", {"YA_CODGI"}, .T. } ) // Dimensão Região 

	EEC->( dbSetOrder(1) )

	SC5->( dbSetOrder(1) )

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )

	While (cRetAlias)->(! EoF() ) 
		aExcessao[1][6] := .T.
		aVldReg[1][6] := .T.
		cGRPCLI	:= LK_EMPTY
		nTxMoeda := 0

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
	    If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->D2_CLIENTE + (cRetAlias)->D2_LOJA ) )
	   		cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" ) 

	   		If Empty( SA1->A1_REGIAO ) // Validação da dimensão Microrregião.
				aExcessao[1][6] := .F. 
			EndIf

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HQ2', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )   
	   		BIXVldIntegridade(cAlias, aVldReg)
	   	Else
	   		aExcessao[1][6] := .F.
	   		aVldReg[1][6]	:= .F.
	   EndIf  
		    
		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->D2_COD )

		// Valida as depen+dencias caso encontre o registro principal, senão seta False
	 	If EEC->( MsSeek( xFilial("EEC") + (cRetAlias)->D2_PREEMB ))
	 		BIXVldIntegridade(cAlias, aVldEEC)                    
	 		If SYQ->( MsSeek( xFilial("SYQ") + EEC->EEC_VIA ))                
	 		    // Validação de Via de Transporte necessita ser feita desta forma pois a função SubStr() seria
	 		    // macroexecutada e retornaria um valor numerico que não poderia ser adicionado na String de chave
	 		    // senão, geraria um erro de Type Mismatch.
	 			aVldSYQ[1][3][2] := "'"+ SubStr( SYQ->YQ_COD_DI , 1 , 1 ) +"'"
				BIXVldIntegridade(cAlias, aVldSYQ) 
			Else
				AEval(aVldSYQ,{|x,i| aVldSYQ[i][6] := .F. })
			EndIf
		Else          
			AEval(aVldEEC,{|x,i| aVldEEC[i][6] := .F. })
		Endif        

		BIXVldIntegridade(cAlias, aVldHQ2)

		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd][1]

			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldEEC) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSYQ) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldHQ2) // Grava Lookup da fato
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
			(cAlias)->HQ2_MOEDA	 := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado                   
			(cAlias)->HQ2_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
			
			// Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HQ2_MICREG := BIXBEPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HQ2_MICREG := BIXBEPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf 
			
			// Dimensão Natureza Exportação
			If Empty(EEC->EEC_TIPO)                                                   
				(cAlias)->HQ2_NATEXP := '1' 
			Else
				(cAlias)->HQ2_NATEXP := EEC->EEC_TIPO 
			EndIf     
			                              
			(cAlias)->HQ2_FORNTI := BIXBEPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->D2_PREEMB,"B","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->D2_PREEMB,"B","Y5_LOJAF")}}, "SA2") // Transportadora Internacional
			(cAlias)->HQ2_FORNAC := BIXBEPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->D2_PREEMB,"1","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->D2_PREEMB,"1","Y5_LOJAF")}}, "SA2") // Agente Carga
			(cAlias)->HQ2_FORNDP := BIXBEPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->D2_PREEMB,"6","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->D2_PREEMB,"6","Y5_LOJAF")}}, "SA2") // Despachante 
			(cAlias)->HQ2_FORNSG := BIXBEPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->D2_PREEMB,"A","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->D2_PREEMB,"A","Y5_LOJAF")}}, "SA2") // Seguradora 
			
			// Indicadores				                                        	
			(cAlias)->HQ2_SEQINF := (cRetAlias)->D2_ITEM                                   	// Sequência do Item na Nota 
			(cAlias)->HQ2_SERNF  := SerieNFID( cRetAlias, 2, "F2_SERIE") 						// Série da Nota Fiscal 
			(cAlias)->HQ2_NUMNF  := (cRetAlias)->F2_DOC                                    	// Número da Nota Fiscal
			(cAlias)->HQ2_NPREXP := (cRetAlias)->D2_PREEMB                                 	// Número Processo Exportação 
			(cAlias)->HQ2_PEDIDO := (cRetAlias)->D2_PEDIDO                                 	// Número do Pedido de Venda 
			(cAlias)->HQ2_SEQIPE := (cRetAlias)->D2_ITEMPV                                  	// Sequência do Item no Pedido 
			(cAlias)->HQ2_DATA   := IIf(!Empty((cRetAlias)->F2_EMISSAO),(cRetAlias)->F2_EMISSAO,DATE_EMPTY)	// Data de Emissão da Nota 
			(cAlias)->HQ2_DTEXPP := IIf(!Empty(EEC->EEC_DTPROC),EEC->EEC_DTPROC,DATE_EMPTY)	// Data de Implantação da Exportação 
			(cAlias)->HQ2_DTEMBA := IIf(!Empty(EEC->EEC_DTEMBA),EEC->EEC_DTEMBA,DATE_EMPTY)	// Data de Embarque 
			(cAlias)->HQ2_QFATIT := (cRetAlias)->D2_QUANT                                  	// Qtde Faturada Item
			(cAlias)->HQ2_VLULIQ := BIXConvValor((cRetAlias)->D2_PRCVEN ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Unitário Líquido  
			(cAlias)->HQ2_VLUORI := BIXConvValor((cRetAlias)->D2_PRUNIT ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Unitário Original
			(cAlias)->HQ2_VLTOTP := BIXConvValor((cRetAlias)->D2_VALBRUT,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Total do Processo  
			(cAlias)->HQ2_VDESEX := BIXConvValor((cRetAlias)->D2_DESCON ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Desconto Exportação 
			(cAlias)->HQ2_VLLIQP := BIXConvValor((cRetAlias)->D2_TOTAL  ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Líquido do Processo  

			nVlrTmp := ( (cRetAlias)->D2_DESPESA + (cRetAlias)->D2_VALFRE + (cRetAlias)->D2_SEGURO )
			(cAlias)->HQ2_VDESPD := BIXConvValor(nVlrTmp ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda)	// Vl Despesa Direta 
			
			If SC5->( dbSeek( xFilial("SC5") + (cRetAlias)->D2_PEDIDO ))
				(cAlias)->HQ2_QTPESL := CalcPeso( SC5->C5_PEDEXP , (cRetAlias)->D2_ITEMPV , (cRetAlias)->D2_QUANT)[1]  // Peso Líquido  
				(cAlias)->HQ2_QTPESB := CalcPeso( SC5->C5_PEDEXP , (cRetAlias)->D2_ITEMPV , (cRetAlias)->D2_QUANT)[2]  // Peso Bruto  
			Else                                                                                      
				(cAlias)->HQ2_QTPESL := NUM_EMPTY // Peso Líquido 
				(cAlias)->HQ2_QTPESB := NUM_EMPTY // Peso Bruto 
			EndIf
			
			(cAlias)->HQ2_VDESPI := NUM_EMPTY // Vl Despesa Indireta 
			(cAlias)->HQ2_VDSEXT := NUM_EMPTY // Vl Despesa Extra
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

	cQuery := "SELECT"	
	cQuery += "		D2_CLIENTE,"
	cQuery += "		D2_LOJA,"
	cQuery += "		D2_COD,"
	cQuery += "		D2_CF,"
	cQuery += "		D2_TES,"
	cQuery += "		D2_DOC,"
	cQuery += "		D2_SERIE,"
	cQuery += "		D2_PREEMB,"
	cQuery += "		D2_ITEM,"
	cQuery += "		D2_PEDIDO,"
	cQuery += "		D2_ITEMPV,"
	cQuery += "		D2_QUANT,"
	cQuery += "		D2_PRCVEN,"
	cQuery += "		D2_PRUNIT,"
	cQuery += "		D2_VALBRUT,"
	cQuery += "		D2_DESCON,"
	cQuery += "		D2_TOTAL,"
	cQuery += "		D2_DESPESA,"
	cQuery += "		D2_VALFRE,"
	cQuery += "		D2_SEGURO,"
	cQuery += "		D2_UM,"
	cQuery += "		SD2.R_E_C_N_O_ ID,"
	cQuery += "		F2_SERIE,"
	cQuery += "		F2_DOC,"
	cQuery += "		F2_EMISSAO,"
	cQuery += "		F2_MOEDA,"
	cQuery += "		F2_TRANSP,"
	cQuery += "		F2_COND,"
	cQuery += "		F2_VEND1,"
	cQuery += "		F2_TXMOEDA,"
	cQuery += "		B1_GRUPO,"
	cQuery += "		B1_TIPO "
	cQuery += " FROM " + RetSQLName("SD2") + " SD2 "
	cQuery += " INNER JOIN " + RetSqlName("SF2") + " SF2 "
	cQuery += " ON"
	cQuery += "		F2_FILIAL = '" + xFilial("SF2") + "' "
	cQuery += "   	AND F2_DOC = D2_DOC "
	cQuery += "   	AND F2_SERIE = D2_SERIE "
	cQuery += "   	AND F2_CLIENTE = D2_CLIENTE "
	cQuery += "   	AND F2_LOJA = D2_LOJA "
	cQuery += "   	AND SF2.D_E_L_E_T_ = ' ' "
	cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
	cQuery += " ON"
	cQuery += "		B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery += "   	AND B1_COD = D2_COD "
	cQuery += "   	AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE"
	cQuery += "		D2_FILIAL = '" + xFilial("SD2") + "' "
	cQuery += "   	AND D2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	cQuery += "   	AND D2_PREEMB <> ' ' "
	cQuery += "   	AND SD2.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY D2_EMISSAO"

	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)

	TcSetField( cRetAlias, "F2_EMISSAO", "D", 8, 0 )
Return NIL
