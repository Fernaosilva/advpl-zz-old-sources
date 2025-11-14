#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevVendas
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   02/09/2010
/*/
//-------------------------------------------------------------------
Function BIXDevVendas( aParameter )
	BIXDevVendas():BIXDevVendas( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevVendas
A tabela fato Devolução de Vendas apresenta informações relacionadas as devoluções das vendas, 
como valores e quantidades devolvidas e impostos.

É utilizada como base para extração somente a data de devolução das notas fiscais. 
Portanto, todos os tipos de notas fiscais são extraídos nesta fase.

@author  BI TEAM
@version P12 
@since   02/09/2010
/*/
//-------------------------------------------------------------------
Class BIXDevVendas from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXDevVendas() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   16/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXDevVendas
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXDevVendas
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXDevVendas 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")
	 
	aAdd( aFields, {"HL6_EMPRES"   	, "C", 32, 0, UK} ) // Empresa
	aAdd( aFields, {"HL6_ESTABL"   	, "C", 32, 0, UK} ) // Estabelecimento
	aAdd( aFields, {"HL6_PRDUTO"   	, "C", 32, 0, UK} ) // Produto Comercial
	aAdd( aFields, {"HL6_CANALV"   	, "C", 32, 0, UK} ) // Canal de vendas
	aAdd( aFields, {"HL6_REFER"   	, "C", 32, 0, UK} ) // Referência
	aAdd( aFields, {"HL6_ROTA"   	, "C", 32, 0, UK} ) // Rota
	aAdd( aFields, {"HL6_GRPCLI"   	, "C", 32, 0, UK} ) // Grupo de clientes
	aAdd( aFields, {"HL6_MOEDA"   	, "C", 32, 0, UK} ) // Moeda
	aAdd( aFields, {"HL6_UNDNEG"   	, "C", 32, 0, UK} ) // Unidade de negócio.
	aAdd( aFields, {"HL6_MICREG"   	, "C", 32, 0, UK} ) // Microregião.

	aAdd( aFields, {"HL6_REGIAO"   	, "C", 32, 0, FK, cRegion } ) //Região
	aAdd( aFields, {"HL6_FAMCOM"   	, "C", 32, 0, FK, "ACU"} ) //Representante
	aAdd( aFields, {"HL6_CLIENT"   	, "C", 32, 0, FK, "SA1"} ) //Cliente
	aAdd( aFields, {"HL6_REPRES"   	, "C", 32, 0, FK, "SA3"} ) //Condição de Pagamento
	aAdd( aFields, {"HL6_TRANSP"   	, "C", 32, 0, FK, "SA4"} ) //Transportadora	
	aAdd( aFields, {"HL6_ITEM"   	, "C", 32, 0, FK, "SB1"} ) // Item
	aAdd( aFields, {"HL6_GRPEST"   	, "C", 32, 0, FK, "SBM"} ) // Grupo de Estoque.
	aAdd( aFields, {"HL6_CONDPG"   	, "C", 32, 0, FK, "SE4"} ) // Condição de pagamento.
	aAdd( aFields, {"HL6_REGCOM"   	, "C", 32, 0, FK, "ACY"} ) // Região Comercial
	aAdd( aFields, {"HL6_NATOPR"   	, "C", 32, 0, FK, "SF4"} ) // Natureza da Operação.
	aAdd( aFields, {"HL6_UNITEM"   	, "C", 32, 0, FK, "SAH"} ) // Unidade de medida do Item.
	aAdd( aFields, {"HL6_CFOP"   	, "C", 32, 0, FK, "SX5"} ) // CFOP
	aAdd( aFields, {"HL6_FAMMAT"   	, "C", 32, 0, FK, "SX5"} ) // Família Material.

	aAdd( aFields, {"HL6_SERDEV"   	, "C", 08, 0} ) // Serie Doc.
	aAdd( aFields, {"HL6_NUMDEV"   	, "C", 35, 0} ) // Num. Doc.
	aAdd( aFields, {"HL6_SERNF"   	, "C", 08, 0} ) // Serie NF
	aAdd( aFields, {"HL6_NUMNF"   	, "C", 35, 0} ) // Num. NF
	aAdd( aFields, {"HL6_SEQDEV"   	, "C", 10, 0} ) // N·m Item Doc
	aAdd( aFields, {"HL6_SEQNF"   	, "C", 12, 0} ) // N·m Item NF
	aAdd( aFields, {"HL6_REMITO"   	, "C", 13, 0} ) // Remito
	aAdd( aFields, {"HL6_SERREM"   	, "C", 03, 0} ) // Série Remito
	aAdd( aFields, {"HL6_ITEREM"   	, "C", 04, 0} ) // Item Remito
	aAdd( aFields, {"HL6_DATA"   	, "D", 08, 0} ) // Período/Data	
	aAdd( aFields, {"HL6_QDEVIT"   	, "N", 16, 4} ) // Qtd Dev Item
	aAdd( aFields, {"HL6_VDEVTO"   	, "N", 16, 2} ) // Vl Dev Total
	aAdd( aFields, {"HL6_VICMSD"   	, "N", 16, 2} ) // Vl ICMS Dev
	aAdd( aFields, {"HL6_VIPIDV"   	, "N", 16, 2} ) // Vl IPI Devol
	aAdd( aFields, {"HL6_VDEVLQ"   	, "N", 16, 2} ) // Vl Devol Liq
	aAdd( aFields, {"HL6_VDEVME"   	, "N", 16, 2} ) // Vl Dev Merc
	aAdd( aFields, {"HL6_VPISDV"   	, "N", 16, 2} ) // Vl PIS Devol
	aAdd( aFields, {"HL6_VCOFID"   	, "N", 16, 2} ) // COFINS Devol
	aAdd( aFields, {"HL6_VCSTDV"   	, "N", 16, 2} ) // Vl Custo Dev
	aAdd( aFields, {"HL6_QDEVFC"   	, "N", 16, 4} ) // Qtde. Dev.
	aAdd( aFields, {"HL6_QDEVFM"   	, "N", 16, 4} ) // Qtde. Dev.	
	aAdd( aFields, {"HL6_VICMSS"   	, "N", 16, 2} ) // Vl ICMS Sb D	
	aAdd( aFields, {"HL6_VDESDV"   	, "N", 16, 2} ) // Vl Desc Dev
	aAdd( aFields, {"HL6_VINSSD"   	, "N", 16, 2} ) // Vl INSS Devo
	aAdd( aFields, {"HL6_VIPINC"   	, "N", 16, 2} ) // Vl Imp Incid
	aAdd( aFields, {"HL6_VIPNIN"   	, "N", 16, 2} ) // Vl Imp + Inc

	aAdd( aIndexes, {"HL6_ISTCIA", "HL6_LINPRO", "HL6_FILIAL"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevVendas
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   02/09/2010
/*/
//-------------------------------------------------------------------
Method BIXDevVendas( aParameter ) class BIXDevVendas
	::BIXProcess( aParameter,, "HL6" )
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
@since   02/09/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDevVendas
	Local aVldSA1   := {}
	Local aVldSB1   := {}
	Local aVldACV   := {}
	Local aVldHL6   := {}
	Local aVldReg	:= {}
	Local aExcessao := {}
	Local aMoedas   := BIXGetMxF(::cTabStage)
	Local cMoeda    := ""
	Local cMsg      := ""
	Local nInd      := 1 
	Local nVlrTmp   := 0
	Local cGRPCLI   := LK_EMPTY
	Local lBra		 := cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local aImpInf 	 := {}					// Vetor com as informações dos impostos
	Local nI		 := 0
	Local nTotVIPINC := 0					// Valor Total dos Impostos Incidentes
	Local nTotVIPNIN := 0					// Valor Total dos Impostos Não Incidentes
	Local nVlImp	 := 0
	Local nTxMoeda	 := 0
	Local cMoedaCab	 := ""
	Local xDataCab	 := ""
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local lRepres 	:= LoadRepres() //Define a utilização do representante pelo cadastro do cliente.

	Private cRetAlias := getNextAlias()  	
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->D1_FORNECE","(cRetAlias)->D1_LOJA"} , "HJ7" , {"A1_COD","A1_LOJA"}  , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}  , "HGD" , {"ACY_GRPVEN"}, .T. } ) // Dimensão Região Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D1_COD"}	, "HJ8" , {"B1_COD"}	, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}	, "HG2" , {"HL6_FAMMAT"}, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}       , "HG3" , {"BM_GRUPO"}	, .T. } ) // Dimensão Grupo de Estoque        
  	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->D1_UM"}  , "HHW" , {"AH_UNIMED"}	, .T. } ) // Dimensão Unid. Medida Item	

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}	, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial 

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHL6, { "SA4" , 1 , {"(cRetAlias)->TRANSP"}	, "HJ2" , {"A4_COD"}    , .T. } ) // Dimensão Transportadora
	aAdd(aVldHL6, { "SE4" , 1 , {"(cRetAlias)->COND"}   , "HJA" , {"E4_CODIGO"}	, .T. } ) // Dimensão Condição de Pagamento   
	aAdd(aVldHL6, { "SF4" , 1 , {"(cRetAlias)->D1_TES"}	, "HJ9" , {"F4_CODIGO"} , .T. } ) // Dimensão Natureza da Operação
	
	If !lRepres
		aAdd(aVldHL6, { "SA3" , 1 , {"(cRetAlias)->VEND"}, "HJC" , {"A3_COD"}, .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHL6, { "SA3" , 1 , {"SA1->A1_VEND"}, "HJC" , {"A3_COD"}, .T. } ) // Dimensão Representante
	EndIF
	aAdd(aVldHL6, { "SX5" , 1 , {"'13'","(cRetAlias)->D1_CF"}, "HG0" , {"HL6_CFOP"} , .T. } ) // Dimensão CFOP
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, "HGB" , {"HL6_MICREG"} , .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, "HJB", {"HL6_REGIAO"}, .T. } ) // Dimensão Região	
	
	ChkFile("SD1") // Itens das NF de Entrada  
	SD1->( dbSetOrder(3) ) // D1_FILIAL+DTOS(D1_EMISSAO)+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA

	ChkFile("SF1") // Cabecalho das NF de Entrada
	SF1->( dbSetOrder(1) ) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO                                                                                                            

	ChkFile("SF2") // Cabecalho das NF de Saida
	SF2->( dbSetOrder(1) ) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
	
	ChkFile("SB2") // Saldos Fisico e Financeiro
	SB2->( dbSetOrder(1) )
	
	ChkFile("SB1") //Produto     
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD 
	
	ChkFile("ACV") // Categoria x Grupo ou Produto  
	ACV->( dbSetOrder(5) ) // ACV_FILIAL+ACV_CODPRO+ACV_CATEGO 
	
	ChkFile("SA1") // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA

	ChkFile("SC5") 
	SC5->( dbSetOrder(1) )

	ChkFile("SD2") 
	SD2->( dbSetOrder(3) )
    
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
		
	If lBra
		cMoedaCab	:= "(cRetAlias)->F2_MOEDA"
		xDataCab	:= "(cRetAlias)->F2_EMISSAO"
	Else
		cMoedaCab	:= "(cRetAlias)->F1_MOEDA"
		xDataCab	:= "(cRetAlias)->F1_EMISSAO"
	EndIf
	
	While (cRetAlias)->(! EoF() )
		If IsRemito(1,'(cRetAlias)->D1_TIPODOC')
			(cRetAlias)->(dBSkip())
			Loop
		Endif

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
			If lBra
				nTxMoeda := (cRetAlias)->F2_TXMOEDA
			Else			
				nTxMoeda := (cRetAlias)->F1_TXMOEDA
			EndIf
		EndIf
		   
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------               
		If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->D1_FORNECE + (cRetAlias)->D1_LOJA ) )
		  	cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )
		  	
			If Empty( SA1->A1_REGIAO ) // Validação da dimensão Microrregião.
				aExcessao[1][6] := .F. 
			EndIf	
			
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HL6', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )	
		Else
			aExcessao[1][6] := .F. 
			aVldReg[1][6] := .F.
		EndIf    

		BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cRetAlias)->D1_COD )
		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->D1_COD )    	
		BIXVldIntegridade( cAlias, @aVldHL6 )
		
		// Calcula o Valor Total dos Impostos
		nTotVIPINC := 0
		nTotVIPNIN := 0
		nVlImp	   := 0

		If !lBra
			aImpInf := TesImpInf((cRetAlias)->D1_TES)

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
			
			BIXGravaLookUp(cAlias, aVldHL6) // Grava Lookup da fato				
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HL6_MOEDA  := aMoedas[nInd][2] 	// Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado                                  
			(cAlias)->HL6_GRPCLI := cGRPCLI 		 	// Dimensão Grupo de Clientes

			//Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HL6_MICREG := BIXBEPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HL6_MICREG := BIXBEPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf					
									
			// Atributos - Dimensão Degeneradas
			(cAlias)->HL6_NUMDEV := (cRetAlias)->D1_DOC                                             // Número do Documento Cliente
			IF lBra
				(cAlias)->HL6_NUMNF  := (cRetAlias)->F2_DOC                    // Número da Nota Fiscal 
				(cAlias)->HL6_SERNF  := SerieNFID(cRetAlias, 2, "F2_SERIE") 	// Série da Nota Fiscal
			Else
				(cAlias)->HL6_NUMNF  := (cRetAlias)->D1_NFORI 					// Número da Nota Fiscal 
				(cAlias)->HL6_SERNF  := SerieNFID(cRetAlias, 2, "D1_SERIORI") 	// Série da Nota Fiscal
			EndIf 

			(cAlias)->HL6_SEQDEV := (cRetAlias)->D1_ITEM                                            // Número do Item do Documento
			(cAlias)->HL6_SERDEV := SerieNFID(cRetAlias, 2, "D1_SERIE") 		// Série do Documento Cliente
			(cAlias)->HL6_DATA   := IIf(!Empty((cRetAlias)->D1_DTDIGIT),(cRetAlias)->D1_DTDIGIT,DATE_EMPTY) // Data da Devolução 
			(cAlias)->HL6_SEQNF  := (cRetAlias)->(D1_DOC + SerieNFID( cRetAlias, 2, "D1_SERIE")) // Número do Item da Nota Fiscal

			(cAlias)->HL6_REMITO  := (cRetAlias)->D1_REMITO						// Número Remito
			(cAlias)->HL6_SERREM  := SerieNFID( cRetAlias, 2, "D1_SERIREM")	// Serie do Remito
			(cAlias)->HL6_ITEREM  := (cRetAlias)->D1_ITEMREM                  	// Item Remito

			// Indicadores
			(cAlias)->HL6_QDEVFC := NUM_EMPTY			                                              // Qtde Devolvida Família Comercial
			(cAlias)->HL6_QDEVFM := NUM_EMPTY			                                              // Qtde Devolvida Familia Material
			(cAlias)->HL6_QDEVIT := (cRetAlias)->D1_QUANT		                                       // Qtde Devolvida Item
			(cAlias)->HL6_VDESDV := BIXConvValor((cRetAlias)->D1_VALDESC,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)  // Vl Desconto Devolução
			(cAlias)->HL6_VDEVME := BIXConvValor((cRetAlias)->(D1_TOTAL-D1_VALDESC),&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)           // Vl Devolução Mercadoria
			(cAlias)->HL6_VDEVTO := BIXConvValor((cRetAlias)->(D1_TOTAL+D1_VALIPI+D1_ICMSRET),&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl Devolução Total

			If lBra
				(cAlias)->HL6_VINSSD := BIXConvValor((cRetAlias)->D1_VALINS,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda) 	// Vl INSS Devolução
				(cAlias)->HL6_VICMSD := BIXConvValor((cRetAlias)->D1_VALICM,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl ICMS Devolução
				(cAlias)->HL6_VIPIDV := BIXConvValor((cRetAlias)->D1_VALIPI,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl IPI Devolução
				(cAlias)->HL6_VPISDV := BIXConvValor((cRetAlias)->D1_VALIMP6,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl PIS Devolução
				(cAlias)->HL6_VCOFID := BIXConvValor((cRetAlias)->D1_VALIMP5,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl COFINS Devolução
				(cAlias)->HL6_VICMSS := BIXConvValor((cRetAlias)->D1_ICMSRET,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)  // Vl ICMS Subst Devolução
				(cAlias)->HL6_VIPINC := NUM_EMPTY	// Vl Impostos Incidentes
				(cAlias)->HL6_VIPNIN := NUM_EMPTY	// Vl Impostos não incidentes
				nVlImp := (cRetAlias)->D1_VALICM + (cRetAlias)->D1_VALIMP5 + (cRetAlias)->D1_VALIMP6 + (cRetAlias)->D1_VALDESC
				
				(cAlias)->HL6_VDEVLQ := BIXConvValor(((cRetAlias)->D1_TOTAL - nVlImp),&cMoedaCab,cMoeda,&xDataCab, nTxMoeda) // Vl Devolução Líquida
			Else
				(cAlias)->HL6_VINSSD := NUM_EMPTY 	// Vl INSS Devolução
				(cAlias)->HL6_VICMSD := NUM_EMPTY	// Vl ICMS Devolução
				(cAlias)->HL6_VIPIDV := NUM_EMPTY	// Vl IPI Devolução
				(cAlias)->HL6_VPISDV := NUM_EMPTY	// Vl PIS Devolução
				(cAlias)->HL6_VCOFID := NUM_EMPTY	// Vl COFINS Devolução
				(cAlias)->HL6_VICMSS := NUM_EMPTY	// Vl ICMS Subst Devolução
				(cAlias)->HL6_VIPINC := BIXConvValor(nTotVIPINC, &cMoedaCab, cMoeda, &xDataCab, nTxMoeda)	// Vl Impostos Incidentes
				(cAlias)->HL6_VIPNIN := BIXConvValor(nTotVIPNIN, &cMoedaCab, cMoeda, &xDataCab, nTxMoeda)	// Vl Impostos não incidentes
					
				nVlImp := (cAlias)->HL6_VIPINC + (cAlias)->HL6_VIPNIN
				
				(cAlias)->HL6_VDEVLQ := BIXConvValor(((cRetAlias)->D1_TOTAL - nVlImp), &cMoedaCab, cMoeda, &xDataCab, nTxMoeda) // Vl Devolução Líquida
			EndIf

			//Vl Custo Devolução				
			If SB2->( MsSeek(xFilial("SB2") + (cRetAlias)->D1_COD + (cRetAlias)->D1_LOCAL) )
				(cAlias)->HL6_VCSTDV := (cRetAlias)->D1_QUANT * & ("SB2->B2_CM" + cMoeda)
			EndIf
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
	Local cQuery 				:= ""
	Local lBra					:= cPaisLoc == "BRA"
	Local lIgnoreClient 		:= BIXParInfo( PARM_DEVVENDA, "L", .F. )
	
	If lBra
		cQuery := "SELECT D1_DOC, D1_SERIE, D1_TIPODOC, D1_TIPO, D1_NFORI, "
		cQuery += "   D1_SERIORI, D1_FORNECE, D1_LOJA, D1_COD, D1_LOCAL, "
		cQuery += "   D1_CF, D1_ITEM, D1_TES, D1_DTDIGIT, D1_QUANT, D1_VALDESC, "
		cQuery += "   D1_TOTAL, D1_VALDESC, D1_VALIPI, D1_ICMSRET, D1_ICMSRET, "
		cQuery += "   D1_VALIMP5, D1_VALIMP6, D1_VALINS, D1_VALICM, D1_VALIPI, "  
		cQuery += "   D1_VALIMP6, D1_VALIMP5, D1_REMITO, D1_SERIREM, D1_ITEMREM, "
		cQuery += "   D1_UM, SD1.R_E_C_N_O_ ID, "
		cQuery += "   F2_DOC, F2_SERIE, F2_TRANSP TRANSP, F2_COND COND, F2_VEND1 VEND, F2_TXMOEDA, F2_MOEDA, F2_EMISSAO "
	Else
		// Colocado para trazer todos os campos no MI, pois vários campos 
		// podem ser selecionados para realizar o cálculo dos impostos 
		cQuery := "SELECT SD1.R_E_C_N_O_ ID, SD1.*, "
		cQuery += "   F1_MOEDA, F1_TRANSP TRANSP, F1_COND COND, ' ' VEND, F1_EMISSAO, F1_TXMOEDA "
	EndIf
	
	cQuery += "FROM " + RetSQLName("SD1") + " SD1 "
	
	If lBra
		cQuery += "INNER JOIN " + RetSQLName("SF2") + " SF2 "
		cQuery += "ON F2_FILIAL = '" + xFilial("SF2") + "' "
		cQuery += "   AND F2_DOC = D1_NFORI "
		cQuery += "   AND F2_SERIE = D1_SERIORI "
		
		//-------------------------------------------------------------------
		// Identifica se deve ignorar o cliente para relacionar o documento 
		// de saída com o documento de entrada do tipo devolução. 
		//-------------------------------------------------------------------	
		If ! ( lIgnoreClient )
			cQuery += "   AND F2_CLIENTE = D1_FORNECE "
			cQuery += "   AND F2_LOJA = D1_LOJA "
		EndIf 

		cQuery += "   AND SF2.D_E_L_E_T_ = ' ' "	
	Else
		cQuery += "INNER JOIN " + RetSQLName("SF1") + " SF1 "
		cQuery += "ON F1_FILIAL = '" + xFilial("SF1") + "' "
		cQuery += "   AND F1_DOC = D1_DOC "
		cQuery += "   AND F1_SERIE = D1_SERIE "
		cQuery += "   AND F1_FORNECE = D1_FORNECE "
		cQuery += "   AND F1_LOJA = D1_LOJA "
		cQuery += "   AND SF1.D_E_L_E_T_ = ' ' "
	EndIf
	
	cQuery += "WHERE D1_FILIAL = '" + xFilial("SD1") + "' "
	cQuery += "   AND D1_DTDIGIT BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	
	If lBra
		cQuery += "AND D1_NFORI <> ' ' "
	Else
		//-------------------------------------------------------------------
		// No Mercado Internacional, podem existir devoluções sem ter os 
		// dados da nota fiscal original, por este motivo a validação do 
		// registro deve ser ??_TIPO = D
		//-------------------------------------------------------------------
		cQuery += "AND D1_TIPO = 'D' "
	EndIf

	cQuery += "AND SD1.D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "D1_DTDIGIT", "D", 8, 0 )
	If lBra
		TcSetField( cRetAlias, "F2_EMISSAO", "D", 8, 0 )
	Else
		TcSetField( cRetAlias, "F1_EMISSAO", "D", 8, 0 )
	EndIf
Return NIL
