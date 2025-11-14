#include "BIXDefs.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFaturamento
Extrator para a tabela fato Faturamento do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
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
@version P11 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXFaturamento from BIXProcess
	
	method BIXFaturamento() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFaturamento
Construtor do extrator para a tabela fato Faturamento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXFaturamento(aParam) class BIXFaturamento
	Local aFKs := {}
		
	aAdd( aFKs, {"HL2_FAMCOM"	, "ACU"} )
	aAdd( aFKs, {"HL2_CLIENT"	, "SA1"} )
	aAdd( aFKs, {"HL2_REPRES"	, "SA3"} )
	aAdd( aFKs, {"HL2_TRANSP"	, "SA4"} )
	aAdd( aFKs, {"HL2_ITEM"		, "SB1"} )
	aAdd( aFKs, {"HL2_GRPEST"	, "SBM"} )
	aAdd( aFKs, {"HL2_CONDPG"	, "SE4"} )
	aAdd( aFKs, {"HL2_TABPCO"	, "DA0"} )
	aAdd( aFKs, {"HL2_REGCOM"	, "ACY"} )
	aAdd( aFKs, {"HL2_NATOPR"   , "SF4"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HL2_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HL2_PRDUTO"	, LK_EMPTY})
	aAdd( aFKs, {"HL2_CANALV"	, LK_EMPTY})
	aAdd( aFKs, {"HL2_REFER"    , LK_EMPTY})
	aAdd( aFKs, {"HL2_ROTA"     , LK_EMPTY})
	
	::BIXProcess(aParam, aFKs, "HL2")
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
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
	Local aExcessao     := {}
	Local aMoedas		:= BIXGetMoeFato(::cTabStage)
	Local cMoeda		:= ""      
	Local cMsg			:= ""
	Local nInd        	:= 1 
	Local nDuplicata    := 0
	Local nQtdDuplic    := 0
    Local nComisFat     := 0 
    Local cGRPCLI       := LK_EMPTY
	Local lEminfe      	:= SF2->( FieldPos( "F2_EMINFE" ) ) > 0
	Local lBra			:= cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local lDescSai		:= Iif( GetMv("MV_DESCSAI") == "1", .T., .F. )	// Define se visualiza o preço de venda com desconto
	Local nI			:= 0
	Local nVlImp		:= 0
	Local nVlFatLiq		:= 0
	Local lImpInc      	:= BIXFindSX3("HL2_VIPINC")	
	Local nTxMoeda		:= 0
	Local lTxMoeda 		:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local lRepres 		:= LoadRepres() //Define a utilização do representante pelo cadastro do cliente.
	
	Local cDupli	:= BIXGetParam( PARM_TESDUP, "C", "3" ) 
	Local cEstoq	:= BIXGetParam( PARM_TESEST, "C", "3" ) 

	Local nJ			:= 0
	Local nK			:= 0
	Local nExecutions	:= 1
	Local nExecFlow		:= 1
	Local nVIPInc 		:= 0
	Local nVIPNin 		:= 0
	
	Private cRetAlias := getNextAlias()  

	//-------------------------------------------------------------------
	// Para o México, define a execução de dois fluxos para extrair os 
	// dados de nota de crédito (NCC) 
	//-------------------------------------------------------------------  
	If cPaisloc == "MEX"
		nExecutions := 2
	EndIf

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, ID_MSGFAMCO , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial   	
	                   
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)        
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->CLIENTE","(cRetAlias)->LOJA"}, ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}, ID_MSGGRUCL , {"ACY_GRPVEN"}, .T. } ) // Dimensão Região Comercial	
	                     
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)  
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->COD"}, ID_MSGITEM  , {"B1_COD"}, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}, ID_MSGGRUES , {"BM_GRUPO"}, .T. } ) // Dimensão Grupo de Estoque  
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}, ID_MSGFAMMA , {"HL2_FAMMAT"}, .T. } ) // Dimensão Família Material   
	
	// Array contendo as informações de validação dos Lookups (Dependência do SC5)
	aAdd(aVldSC5, { "DA0" , 1 , {"SC5->C5_TABELA"}, ID_MSGTABPR , {"DA0_CODTAB"}, .T. } ) // Dimensão Tabela de Preço
	
	// Array contendo as informações de validação dos Lookups (Fato)	              
	aAdd(aVldHL2, { "SA4" , 1 , {"(cRetAlias)->TRANSP"}, ID_MSGTRANS , {"A4_COD"}, .T. } ) // Dimensão Transportadora    
	aAdd(aVldHL2, { "SE4" , 1 , {"(cRetAlias)->COND"}, ID_MSGCONPG , {"E4_CODIGO"}, .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHL2, { "SF4" , 1 , {"(cRetAlias)->TES"}	, ID_MSGNATOPR, {"F4_CODIGO"}, .T. } ) // Dimensão Natureza da Operação	
	If !lRepres
		aAdd(aVldHL2, { "SA3" , 1 , {"(cRetAlias)->VEND1"}, ID_MSGREPRE , {"A3_COD"}, .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHL2, { "SA3" , 1 , {"SA1->A1_VEND"}, ID_MSGREPRE , {"A3_COD"}, .T. } ) // Dimensão Representante
	EndIf 
	aAdd(aVldHL2, { "SX5" , 1 , {"'13'","(cRetAlias)->CF"}, ID_MSGCFOP, {"HL2_CFOP"}, .T. } ) // Dimensão CFOP
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, ID_MSGMICRE , {"HL2_MICREG"}, .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HL2_REGIAO"}, .T. } ) // Dimensão Região
	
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

	BIXLogMsgRej("BIXFaturamento", GetMsg(ID_MSGINIEXTR) + " SD2." + CRLF)  

	For nExecFlow := 1 to nExecutions
 		BIXMainFlow( cRetAlias, cDataDe, cDataAte, nExecFlow )

		While (cRetAlias)->(! EoF() )
			If IsRemito(1,'(cRetAlias)->TIPODOC')
				(cRetAlias)->(dBSkip())
				Loop
			Endif
	
			If !AvalTes( (cRetAlias)->TES, cEstoq, cDupli )
				(cRetAlias)->(dBSkip())
				Loop
			Endif
			
		    cMsg := GetMsg(ID_MSGANINS) + AllTrim((cRetAlias)->DOCD) + " - Item: " + AllTrim((cRetAlias)->ITEM) + " Recno: " + AllTrim(Str((cRetAlias)->ID))
	      		
	      	aExcessao[1][6] := .T.
	      	aVldReg[1][6] := .T.       
	        cGRPCLI	:= LK_EMPTY
			nTxMoeda := 0
			nVIPInc  := 0
			nVIPNin  := 0
		
			//-------------------------------------------------------------------
			// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
			// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
			// a taxa usada para a operação, caso seja ZERO deve ser considerada 
			// a cotação da moeda para o dia.
			//-------------------------------------------------------------------			
			If cPaisLoc != "BRA" .Or. lTxMoeda
				nTxMoeda := (cRetAlias)->TXMOEDA 
			EndIf        		
			 
			//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//-------------------------------------------------------------------
			If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->CLIENTE + (cRetAlias)->LOJA ) )
			 	cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )
			
		   		If Empty( SA1->A1_REGIAO ) // Validação da dimensão Microrregião.
					aExcessao[1][6] := .F. 
				EndIf				
	
				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegiao( 'SA1', 'HL2', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
				BIXVldIntegridade( cAlias, @aVldReg )
			Else
		   		aExcessao[1][6] := .F.
		   		aVldReg[1][6]	:= .F.				
			EndIf   
			
			BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->COD ) 
			BIXVldIntegridade( cAlias, @aVldSC5, "SC5", xFilial("SC5") + (cRetAlias)->PEDIDO ) 
			BIXVldIntegridade( cAlias, @aVldSB1 )			 
			BIXVldIntegridade( cAlias, @aVldHL2 )
	
			BIXCriaLog({aVldHL2, aVldSB1, aVldACV, aVldSA1, aVldReg, aVldSC5, aExcessao} , cMsg)
	
			// Qtde Prazo Duplicata.              
			nDuplicata := 0
			nQtdDuplic := 0	 			
	
			If SE1->(MsSeek(xFilial("SE1") + (cRetAlias)->CLIENTE + (cRetAlias)->LOJA + (cRetAlias)->SERIEF + (cRetAlias)->DOCF))
				While SE1->(!Eof()) .And. SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_CLIENTE == (cRetAlias)->CLIENTE .And. ;
					SE1->E1_LOJA == (cRetAlias)->LOJA .And. SE1->E1_PREFIXO == (cRetAlias)->SERIEF .And. SE1->E1_NUM == (cRetAlias)->DOCF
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
				aImpInf := TesImpInf((cRetAlias)->TES)
	
				For nJ := 1 to Len (aImpInf)
					If aImpInf[nJ][3] == "1" //Incidentes
						nTotVIPINC += (cRetAlias)->(FieldGet(FieldPos(aImpInf[nJ][02])))
					Else // Nao Incidentes
						nTotVIPNIN += (cRetAlias)->(FieldGet(FieldPos(aImpInf[nJ][02])))
					EndIf
				Next
			EndIf
	
			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd]
				
				(cAlias)->( dbAppend() )
	
				BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldHL2) // Grava Lookup da fato
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
						
				(cAlias)->HL2_MOEDA	 := cMoeda  // Dimensão Moeda   
				(cAlias)->HL2_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
		
				// Dimensão Microrregião
				If aExcessao[1][6]
					(cAlias)->HL2_MICREG := BIXDoPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
				Else
					(cAlias)->HL2_MICREG := BIXDoPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
				EndIf
						
				// Data de Saída da Nota Fiscal
				If lEminfe
					If !Empty((cRetAlias)->F2_EMINFE)
						(cAlias)->HL2_DTSANF := (cRetAlias)->F2_EMINFE
					Else
						(cAlias)->HL2_DTSANF := IIf(!Empty((cRetAlias)->EMISSAOF), (cRetAlias)->EMISSAOF, DATE_EMPTY)
					EndIf
				Else
					(cAlias)->HL2_DTSANF := IIf(!Empty((cRetAlias)->EMISSAOF),(cRetAlias)->EMISSAOF,DATE_EMPTY)
				EndIf
			
				// Atributos - Dimensão Degeneradas   
				(cAlias)->HL2_DATA	 := IIf(!Empty((cRetAlias)->EMISSAOF),(cRetAlias)->EMISSAOF,DATE_EMPTY) // Data da Emissão da Nota Fiscal
				(cAlias)->HL2_SERNF	 := (cRetAlias)->SERIEF                                           // Série da Nota Fiscal
				(cAlias)->HL2_NUMNF	 := (cRetAlias)->DOCF                                             // Número da Nota Fiscal 
				(cAlias)->HL2_PEDIDO := (cRetAlias)->PEDIDO                                          // Número do Pedido de Venda
				(cAlias)->HL2_NMITNF := (cRetAlias)->ITEM                                            // Número do Item 	
				(cAlias)->HL2_TPFRET := (cRetAlias)->TPFRETE                                         // Tipo de Frete
				(cAlias)->HL2_TPNOTA := (cRetAlias)->TIPO                                            // Tipo de Nota Fiscal 
				(cAlias)->HL2_TPCPIT := DESC_EMPTY                                              // Tipo de Item da Nota Fiscal
				(cAlias)->HL2_TRARED := BIXDoPkOrigem({{"A4_COD", (cRetAlias)->REDESP }}, "SA4")     // Transportadora Redespacho
	
				// Vl Comissão Faturamento
				If SA3->( MsSeek(xFilial("SA3") + (cRetAlias)->VEND1))
					nComisFat := ((cRetAlias)->TOTAL * (SA3->A3_COMIS/100))
				Else
					nComisFat := NUM_EMPTY
				EndIf
	
				// Qtde Prazo Duplicata 				
				(cAlias)->HL2_QPRZDP := (nDuplicata/nQtdDuplic)	
						
				// Item Baixa Estoque?
				If SF4->( MsSeek(xFilial("SF4") + (cRetAlias)->TES ))
					(cAlias)->HL2_FBXEST := SF4->F4_ESTOQUE   
					(cAlias)->HL2_FGERDP := SF4->F4_DUPLIC
				Else
					(cAlias)->HL2_FBXEST := DESC_EMPTY      
					(cAlias)->HL2_FGERDP := DESC_EMPTY
				EndIf	
			
				// Indicadores
				// ----------------------------------------------------------------
				// Quando for um registro de NCC, os valores devem ser negativos 
				// (Esta regra vale apenas para o México)
				//-----------------------------------------------------------------
				(cAlias)->HL2_QFATFM := NUM_EMPTY			                       	// Qtde Faturada Familia Material
				(cAlias)->HL2_QFATFC := NUM_EMPTY			                        // Qtde Faturada Familia Comercial
				(cAlias)->HL2_QFATIT := (cRetAlias)->QUANT		                    // Qtde Faturada Item
				(cAlias)->HL2_QTPESL := ((cRetAlias)->PESO * (cRetAlias)->QUANT)    // Peso Líquido
				(cAlias)->HL2_QTPESB := (SB1->B1_PESBRU * (cRetAlias)->QUANT)       // Peso Bruto	
				(cAlias)->HL2_VRECFI := NUM_EMPTY                                   // Vl Receita Financeira
				(cAlias)->HL2_VCMFAT := ( BIXConvMoeda(nComisFat,(cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda) * Iif( nExecFlow == 1, 1, -1) )  // Vl Comissão Faturamento
				(cAlias)->HL2_VLCSFT := ( &("(cRetAlias)->" + iIF(nExecFlow == 1, "D2_CUSTO" + Alltrim(cMoeda), Iif(cMoeda == "1", "D1_CUSTO", "D1_CUSTO" + Alltrim(cMoeda) )) ) * Iif( nExecFlow == 1, 1, -1) ) // Vl Custo Faturamento
				(cAlias)->HL2_VFRTNF := ( BIXConvMoeda((cRetAlias)->VALFRE  , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda) * Iif( nExecFlow == 1, 1, -1) )  // Vl Frete NF
				(cAlias)->HL2_VLDESF := ( BIXConvMoeda((cRetAlias)->DESCON  , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda) * Iif( nExecFlow == 1, 1, -1) ) // Vl Desconto Faturamento  
				(cAlias)->HL2_VDESPE := ( BIXConvMoeda((cRetAlias)->DESPESA , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda) * Iif( nExecFlow == 1, 1, -1) ) // Vl Despesas
				(cAlias)->HL2_VFATME := ( BIXConvMoeda((cRetAlias)->TOTAL   , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda) * Iif( nExecFlow == 1, 1, -1) ) // Vl Faturamento Mercadoria
				
				If lBra
					(cAlias)->HL2_VFATOT := BIXConvMoeda((cRetAlias)->D2_VALBRUT , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)    // Vl Faturamento Total								
					(cAlias)->HL2_VISSFT := BIXConvMoeda((cRetAlias)->D2_VALISS  , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  // Vl ISS Faturamento
					(cAlias)->HL2_VICMSS := BIXConvMoeda((cRetAlias)->D2_ICMSRET , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  // Vl ICMS Subst Faturamento
					(cAlias)->HL2_VLIRFF := BIXConvMoeda((cRetAlias)->D2_VALIRRF , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  // Vl IRF Faturamento
					(cAlias)->HL2_VINSSF := BIXConvMoeda((cRetAlias)->D2_VALINS  , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  // Vl INSS Faturamento
					(cAlias)->HL2_VPISFT := BIXConvMoeda((cRetAlias)->D2_VALIMP6 , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  // Vl PIS Faturamento
					(cAlias)->HL2_VCOFIN := BIXConvMoeda((cRetAlias)->D2_VALIMP5 , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  // Vl COFINS Faturamento
					(cAlias)->HL2_VICMSF := BIXConvMoeda((cRetAlias)->D2_VALICM  , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  // Vl ICMS Faturamento
					(cAlias)->HL2_VIPIFT := BIXConvMoeda((cRetAlias)->D2_VALIPI  , (cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  // Vl IPI Faturamento
					If lImpInc
						(cAlias)->HL2_VIPINC := NUM_EMPTY	// Vl Impostos Incidentes
						(cAlias)->HL2_VIPNIN := NUM_EMPTY	// Vl Impostos não incidentes
					EndIf
					
					//Calcula o valor dos impostos
					nVlImp := (cAlias)->HL2_VISSFT + (cAlias)->HL2_VICMSS + (cAlias)->HL2_VLIRFF + (cAlias)->HL2_VINSSF + (cAlias)->HL2_VPISFT + (cAlias)->HL2_VCOFIN + (cAlias)->HL2_VICMSF + (cAlias)->HL2_VIPIFT
					
					nVlFatLiq := (cRetAlias)->D2_VALBRUT - nVlImp
								
				else
					// ----------------------------------------------------------------
					// Quando for um registro de NCC, os valores devem ser negativos 
					// (Esta regra vale apenas para o México)
					//-----------------------------------------------------------------
					(cAlias)->HL2_VFATOT := ( BIXConvMoeda((cRetAlias)->TOTAL,(cRetAlias)->MOEDA,cMoeda,(cRetAlias)->EMISSAOD, nTxMoeda)  * Iif( nExecFlow == 1, 1, -1) )    // Vl Faturamento Total							
					(cAlias)->HL2_VISSFT := NUM_EMPTY  				// Vl ISS Faturamento
					(cAlias)->HL2_VICMSS := NUM_EMPTY  				// Vl ICMS Subst Faturamento
					(cAlias)->HL2_VLIRFF := NUM_EMPTY  				// Vl IRF Faturamento
					(cAlias)->HL2_VINSSF := NUM_EMPTY  				// Vl INSS Faturamento
					(cAlias)->HL2_VPISFT := NUM_EMPTY  				// Vl PIS Faturamento
					(cAlias)->HL2_VCOFIN := NUM_EMPTY  				// Vl COFINS Faturamento
					(cAlias)->HL2_VICMSF := NUM_EMPTY  				// Vl ICMS Faturamento
					(cAlias)->HL2_VIPIFT := NUM_EMPTY  				// Vl IPI Faturamento
					If lImpInc
						nVIPInc := BIXConvMoeda(nTotVIPINC, (cRetAlias)->MOEDA, cMoeda, (cRetAlias)->EMISSAOD, nTxMoeda) // Vl Impostos Incidentes
						nVIPNin := BIXConvMoeda(nTotVIPNIN, (cRetAlias)->MOEDA, cMoeda, (cRetAlias)->EMISSAOD, nTxMoeda) // Vl Impostos não incidentes
						
						(cAlias)->HL2_VIPINC := nVIPInc * Iif( nExecFlow == 1, 1, -1)  
						(cAlias)->HL2_VIPNIN := nVIPNin * Iif( nExecFlow == 1, 1, -1)  
	
						//Calcula o valor dos impostos
						nVlImp := nVIPInc + nVIPNin
					EndIf
	
					nVlFatLiq := (cRetAlias)->TOTAL - nVlImp
									
				EndIf
					
				If lDescSai
					nVlFatLiq := nVlFatLiq - (cRetAlias)->DESCON
				EndIf
					
				(cAlias)->HL2_VFATLQ := ( BIXConvMoeda(nVlFatLiq, (cRetAlias)->MOEDA, cMoeda, (cRetAlias)->EMISSAOD, nTxMoeda) * Iif( nExecFlow == 1, 1, -1) )// Vl Faturamento Líquido
				
			Next nInd	
			(cRetAlias)->( DbSkip() )   	
		EndDo
		(cRetAlias)->( DBCloseArea() )
	Next
	
	BIXLogMsgRej("BIXFaturamento",GetMsg(ID_MSGFINET) + " SD2.")
	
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
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte, nExecFlow )
	Local cQuery 	:= ""
	Local lBra		:= cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local cNumFields := ""

	//-------------------------------------------------------------------
	// Foram criados dois fluxos, para que quando for extraída uma 
	// base México, também sejam inseridas na fato os dados de nota 
	// de crédito (NCC) vindas da SF1\SD1. 
	//-------------------------------------------------------------------  
	If nExecFlow == 1
		cQuery := "SELECT D2_CLIENTE CLIENTE, D2_LOJA LOJA, D2_COD COD, D2_CF CF, D2_TIPODOC TIPODOC, " 
		cQuery += "   D2_DOC DOCD, D2_SERIE SERIED, D2_ITEM ITEM, D2_PEDIDO PEDIDO, D2_TES TES, "
		cQuery += "   D2_TIPO TIPO, D2_TOTAL TOTAL, D2_QUANT QUANT, D2_PESO PESO, D2_EMISSAO EMISSAOD, 
		cQuery += "	  D2_VALFRE VALFRE, D2_DESCON DESCON, D2_DESPESA DESPESA , SD2.R_E_C_N_O_ ID, "
		
		cQuery += cBIConcatWSep( ",", BIXGetNumField( "SD2" )) + ", "
			
		If lBra
			cQuery += "  F2_EMINFE, "
		EndIf 
		
		cQuery += "   F2_SERIE SERIEF, F2_DOC DOCF, F2_EMISSAO EMISSAOF, F2_TPFRETE TPFRETE, F2_REDESP REDESP, "
		cQuery += "   F2_MOEDA MOEDA, F2_TXMOEDA TXMOEDA, F2_TRANSP TRANSP, F2_COND COND, F2_VEND1 VEND1, "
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
	Else
		cQuery := "SELECT D1_FORNECE CLIENTE, D1_LOJA LOJA, D1_COD COD, D1_CF CF, D1_TIPODOC TIPODOC, " 
		cQuery += "   D1_DOC DOCD, D1_SERIE SERIED, D1_ITEM ITEM, D1_PEDIDO PEDIDO, D1_TES TES, "
		cQuery += "   D1_TIPO TIPO, D1_TOTAL TOTAL, D1_QUANT QUANT, D1_PESO PESO, D1_EMISSAO EMISSAOD, " 
		cQuery += "   D1_VALFRE VALFRE, D1_VALDESC DESCON, D1_DESPESA DESPESA , SD1.R_E_C_N_O_ ID, "

		cQuery += cBIConcatWSep( ",", BIXGetNumField( "SD1" )) + ", "

		cQuery += "   F1_SERIE SERIEF, F1_DOC DOCF, F1_EMISSAO EMISSAOF, '' TPFRETE, '' REDESP, "
		cQuery += "   F1_MOEDA MOEDA, F1_TXMOEDA TXMOEDA, F1_TRANSP TRANSP, F1_COND COND, F1_VEND1 VEND1, "
		cQuery += "   B1_GRUPO, B1_TIPO "
		cQuery += "FROM " + RetSQLName("SD1") + " SD1 "
		cQuery += "INNER JOIN " + RetSqlName("SF1") + " SF1 "
		cQuery += "ON F1_FILIAL = '" + xFilial("SF1") + "' "
		cQuery += "   AND F1_DOC = D1_DOC " 
		cQuery += "   AND F1_SERIE = D1_SERIE "
		cQuery += "   AND F1_FORNECE = D1_FORNECE "
		cQuery += "   AND F1_LOJA = D1_LOJA "
		cQuery += "   AND SF1.D_E_L_E_T_ = ' ' "
		cQuery += "INNER JOIN " + RetSqlName("SB1") + " SB1 "
		cQuery += "ON B1_FILIAL = '" + xFilial("SB1") + "' "
		cQuery += "   AND B1_COD = D1_COD "
		cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
		cQuery += "WHERE D1_FILIAL = '" + xFilial("SD2") + "' " 	
		cQuery += "AND D1_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
		cQuery += "AND F1_ESPECIE = 'NCC' AND SD1.D_E_L_E_T_ = ' '"  
	EndIf
	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	

	TcSetField( cRetAlias, "EMISSAOD", "D", 8, 0 ) 		
	TcSetField( cRetAlias, "EMISSAOF", "D", 8, 0 )

	If nExecFlow == 1	
		If lBra
			TcSetField( cRetAlias, "F2_EMINFE", "D", 8, 0 )
		EndIf
	EndIf
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetNumField
Função auxiliar para retorno dos campos com tipo numérico.

@param cAlias	 	Alias da tabela 

@author  Marcia Junko
@version P11 
@since   18/08/2016
/*/
//-------------------------------------------------------------------
Static Function BIXGetNumField( cAlias )
	Local aStru := (cAlias)->(DbStruct())
	Local aRet	:= {}
	
	aEval(aStru, {|x| Iif( x[2] == "N",  Aadd( aRet, x[1]), ) } )
	
Return aRet