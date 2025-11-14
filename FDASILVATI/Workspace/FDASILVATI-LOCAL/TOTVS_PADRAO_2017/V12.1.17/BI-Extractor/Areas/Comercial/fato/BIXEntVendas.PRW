#INCLUDE "BIXFATOS.CH"
#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntVendas
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Function BIXEntVendas( aParameter )
	BIXEntVendas():BIXEntVendas( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntVendas
A tabela fato Entregas de Vendas apresenta informações relacionadas aos processo de entrega 
das mercadorias com quantidade de entrega e lead time das entregas.

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Class BIXEntVendas from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEntVendas() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   17/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXEntVendas
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXEntVendas
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXEntVendas 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")
	 
	aAdd( aFields, {"HL7_EMPRES"   	, "C", 32, 0, UK} ) // Empresa
	aAdd( aFields, {"HL7_ESTABL"   	, "C", 32, 0, UK} ) // Estabelecimento
	aAdd( aFields, {"HL7_PRDUTO"   	, "C", 32, 0, UK} ) // Produto Comercial
	aAdd( aFields, {"HL7_CANALV"   	, "C", 32, 0, UK} ) // Canal de vendas
	aAdd( aFields, {"HL7_REFER"   	, "C", 32, 0, UK} ) // Referência
	aAdd( aFields, {"HL7_ROTA"   	, "C", 32, 0, UK} ) // Rota
	aAdd( aFields, {"HL7_REPRES"   	, "C", 32, 0, UK} ) // Representante
	aAdd( aFields, {"HL7_GRPCLI"   	, "C", 32, 0, UK} ) // Grupo de Cliente
	aAdd( aFields, {"HL7_UNDNEG"   	, "C", 32, 0, UK} ) // Unidade de negócio.
	aAdd( aFields, {"HL7_MOEDA"   	, "C", 32, 0, UK} ) // Moeda.
	aAdd( aFields, {"HL7_MICREG"   	, "C", 32, 0, UK} ) // Microregião.
	aAdd( aFields, {"HL7_TRARED"   	, "C", 32, 0, UK} ) // Transportadora Redespacho.

	aAdd( aFields, {"HL7_REGIAO"   	, "C", 32, 0, FK, cRegion } ) //Região
	aAdd( aFields, {"HL7_FAMCOM"   	, "C", 32, 0, FK, "ACU"} ) //Família Comercial.
	aAdd( aFields, {"HL7_CLIENT"   	, "C", 32, 0, FK, "SA1"} ) //Cliente
	aAdd( aFields, {"HL7_TRANSP"   	, "C", 32, 0, FK, "SA4"} ) //Transportadora	
	aAdd( aFields, {"HL7_ITEM"   	, "C", 32, 0, FK, "SB1"} ) // Item
	aAdd( aFields, {"HL7_GRPEST"   	, "C", 32, 0, FK, "SBM"} ) // Grupo de Estoque.
	aAdd( aFields, {"HL7_CONDPG"   	, "C", 32, 0, FK, "SE4"} ) // Condição de pagamento.
	aAdd( aFields, {"HL7_REGCOM"   	, "C", 32, 0, FK, "ACY"} ) // Região Comercial
	aAdd( aFields, {"HL7_NATOPR"   	, "C", 32, 0, FK, "SF4"} ) // Natureza da Operação.
	aAdd( aFields, {"HL7_UNITEM"   	, "C", 32, 0, FK, "SAH"} ) // Unidade de medida do Item.
	aAdd( aFields, {"HL7_CFOP"   	, "C", 32, 0, FK, "SX5"} ) // CFOP
	aAdd( aFields, {"HL7_FAMMAT"   	, "C", 32, 0, FK, "SX5"} ) // Família Material.

	aAdd( aFields, {"HL7_DATA"   	, "D", 08, 0} ) // Data Entrega
	aAdd( aFields, {"HL7_DTIMPL"   	, "D", 08, 0} ) // Data Implantação
	aAdd( aFields, {"HL7_DTVEND"   	, "D", 08, 0} ) // Data Venda
	aAdd( aFields, {"HL7_DTFATU"   	, "D", 08, 0} ) // Dt Emissão NF
	aAdd( aFields, {"HL7_QNRENT"   	, "N", 04, 0} ) // Nr Entregas
	aAdd( aFields, {"HL7_QLEADT"   	, "N", 04, 0} ) // Lead Time En
	aAdd( aFields, {"HL7_QDSATR"   	, "N", 04, 0} ) // Dias Atraso
	aAdd( aFields, {"HL7_QDSANT"   	, "N", 04, 0} ) // Dias Antecip
	aAdd( aFields, {"HL7_QDEMIP"   	, "N", 04, 0} ) // LD TM Emiss
	aAdd( aFields, {"HL7_NMPRIO"   	, "N", 04, 0} ) // Priorida Ped
	aAdd( aFields, {"HL7_PEDIDO"   	, "C", 12, 0} ) // Número do Pedido
	aAdd( aFields, {"HL7_SERNF"   	, "C", 08, 0} ) // Serie NF
	aAdd( aFields, {"HL7_NUMNF"   	, "C", 35, 0} ) // Num. NF
	aAdd( aFields, {"HL7_NMITEN"   	, "C", 10, 0} ) // N·m do Item
	aAdd( aFields, {"HL7_STPEDV"   	, "C", 20, 0} ) // Situação Pedido
	aAdd( aFields, {"HL7_STITPV"   	, "C", 20, 0} ) // Situação Item Pedido
	aAdd( aFields, {"HL7_TPCPIT"   	, "C", 20, 0} ) // Tipo de Item	

	aAdd( aIndexes, {"HL7_ISTCIA", "HL7_LINPRO", "HL7_FILIAL"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntVendas
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Method BIXEntVendas( aParameter ) class BIXEntVendas
	::BIXProcess(aParameter,, "HL7")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEntVendas
	Local aVldACV    	:= {}
	Local aVldSB1    	:= {}
	Local aVldSF4    	:= {}
	Local aVldSA1    	:= {}
	Local aVldHL7    	:= {} 
	Local aVldReg		:= {}
	Local aExcessao 	:= {}
	Local aMoedas 		:= BIXGetMxF(::cTabStage)  
	Local aArea         := {}
	Local cMoeda		:= ""
	Local cMsg			:= ""
	Local dD2Emissao
	Local dDataEnt
	Local nInd          := 1
	Local cGRPCLI       := LK_EMPTY
	Local lRepres 	:= LoadRepres() //Define a utilização do representante pelo cadastro do cliente.
	Local nRecSA1		:= 0
	Local nSA1Repres	:= 0

	Private cRetAlias := getNextAlias()  

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C9_PRODUTO"}	, "HJ8" , {"B1_COD"}    , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}     , "HG2" , {"HL7_FAMMAT"}, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cRetAlias)->C9_GRUPO"}   , "HG3" , {"BM_GRUPO"}  , .T. } ) // Dimensão Grupo de Estoque
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C9_PRODUTO"} , "HHW" , {"B1_UM"}     , .T. } ) // Dimensão Unid. Medida Item
	
	// Array contendo as informações de validação dos Lookups (Dependência do SF4)
	aAdd(aVldSF4, { "SX5" , 1 , {"'13'","SF4->F4_CF"}	, "HG0" , {"HL7_CFOP"}	, .T. } ) // Dimensão CFOP
	aAdd(aVldSF4, { "SF4" , 1 , {"(cRetAlias)->C6_TES"}	, "HJ9" , {"F4_CODIGO"} , .T. } ) // Dimensão Natureza da Operação		

	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->C9_CLIENTE","(cRetAlias)->C9_LOJA"} , "HJ7" , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}, "HGD" , {"ACY_GRPVEN"}, .T. } ) // Dimensão Região Comercial
	
	// Array contendo as informações de validação dos Lookups (Fato)
	If !lRepres
		aAdd(aVldHL7, { "SA3" , 1 , {"(cRetAlias)->C5_VEND1"}, "HJC", {"A3_COD"}, .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHL7, { "SA3" , 1 , {"SA1->A1_VEND"}, "HJC" , {"A3_COD"}, .T. } ) // Dimensão Representante
	EndIf
	aAdd(aVldHL7, { "SA4" , 1 , {"(cRetAlias)->C5_TRANSP"}, "HJ2" , {"A4_COD"}, .T. } ) // Dimensão Transportadora
	aAdd(aVldHL7, { "SE4" , 1 , {"(cRetAlias)->C5_CONDPAG"}, "HJA" , {"E4_CODIGO"}, .T. } ) // Dimensão Condição de Pagamento

	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, "HGB" , {"HL7_MICREG"}, .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, "HJB", {"HL7_REGIAO"}, .T. } ) // Dimensão Região								

	dbSelectArea("SC9") // Pedidos Liberados
	SC9->( dbSetOrder(1) ) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO 
	
	dbSelectArea("SC5") // Pedidos de Venda
  	SC5->( dbSetOrder(1) ) // C5_FILIAL+C5_NUM

	dbSelectArea("SF2") // Cabeþalho das NF de Saida    
	SF2->( dbSetOrder(1) ) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO

  	dbSelectArea("SC6") // Itens dos Pedidos de Venda
  	SC6->( dbSetOrder(1) ) // C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO 

	dbSelectArea("SF4") // Tipos de Entrada e Saida
    SF4->( dbSetOrder(1) ) // F4_FILIAL+F4_CODIGO	 

    dbSelectArea("SA1") // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA

	dbSelectArea("SB1") // Produtos
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD

	dbSelectArea("ACV") // Categoria x Grupo ou Produto 
	ACV->( dbSetOrder(5) ) // ACV_FILIAL+ACV_CODPRO+ACV_CATEGO
	 
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )

	While (cRetAlias)->(! EoF() )
		SF2->(MsSeek(xFilial("SF2") + (cRetAlias)->C9_NFISCAL + (cRetAlias)->C9_SERIENF + (cRetAlias)->C9_CLIENTE + (cRetAlias)->C9_LOJA))
		
		If (Empty((cRetAlias)->C6_ENTREG) .AND. Empty(SF2->F2_DTENTR)) .OR.;
		   !(((DtoS((cRetAlias)->C6_ENTREG) >= cDataDe) .AND.(DtoS((cRetAlias)->C6_ENTREG) <= cDataATE)) .OR. ;
		   	((DtoS(SF2->F2_DTENTR) >= cDataDe) .AND.(DtoS(SF2->F2_DTENTR) <= cDataATE)))
    	 		(cRetAlias)->(DbSkip())
     			Loop                
	   	EndIf

		aExcessao[1][6] := .T.
		aVldReg[1][6] := .T.		
		cGRPCLI	:= LK_EMPTY
		nRecSA1	:= 0
		nSA1Repres	:= 0  
		
   		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C9_PRODUTO )        
		BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cRetAlias)->C9_PRODUTO )                 
		BIXVldIntegridade( cAlias, @aVldSF4, "SF4", xFilial("SF4") + SC6->C6_TES )  
        		
		If( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->C9_CLIENTE + (cRetAlias)->C9_LOJA ) )
			cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )
            	 	
	   		If Empty( SA1->A1_REGIAO ) // Validação da dimensão Microrregião.
				aExcessao[1][6] := .F. 
			EndIf
				
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HL7', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )
			//-------------------------------------------------------------------
			// Guarda o Recno da SA1 para ser utlizada durante a gravação  
			//-------------------------------------------------------------------			
			nRecSA1 := SA1->(Recno())  
		Else
			aExcessao[1][6] := .F. 
			aVldReg[1][6] := .F.			   	
		EndIf 

		BIXVldIntegridade( cAlias, @aVldHL7 )
		//-------------------------------------------------------------------
		// Guarda o Recno da SA1 para ser utlizada durante a gravação do representante  
		//-------------------------------------------------------------------
		nSA1Repres := SA1->(Recno())		
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd][1]
	
			(cAlias)->( dbAppend() )
			//-------------------------------------------------------------------
			// Reposiciona no registro do SA1 para gravar os dados do representante  
			//-------------------------------------------------------------------
			SA1->(DbGoto( nSA1Repres ))							
			BIXGravaLookUp(cAlias, aVldHL7) // Realiza gravação dos campos Empty e LookUp.				
			BIXGravaLookUp(cAlias, aVldACV) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldSB1) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldSF4) // Realiza gravação dos campos Empty e LookUp.
			
			//-------------------------------------------------------------------
			// Reposiciona no registro do SA1 para gravar os dados do cliente  
			//-------------------------------------------------------------------
			SA1->(DbGoto( nRecSA1 ))
			BIXGravaLookUp(cAlias, aVldSA1) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			// Dimensão Microrregião
		   	If aExcessao[1][6] 
				(cAlias)->HL7_MICREG := BIXBEPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HL7_MICREG := BIXBEPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf 
			
			(cAlias)->HL7_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado          
			(cAlias)->HL7_GRPCLI := cGRPCLI 		 // Dimensão Grupo de Clientes

	
			// Validação Atributos - Dimensões Degeneradas  
								
			//Situação do Item do Pedido
			Do Case
			Case Empty((cRetAlias)->C9_BLEST) .And. Empty((cRetAlias)->C9_BLCRED) .And. Empty((cRetAlias)->C9_BLTMS) .And. (Empty((cRetAlias)->C9_BLWMS) .Or. (cRetAlias)->C9_BLWMS >= '5')  
				(cAlias)->HL7_STITPV := STR0015 // "Liberado" 
			Case ((cRetAlias)->C9_BLCRED == '10' .Or. (cRetAlias)->C9_BLCRED == 'ZZ') .And. ((cRetAlias)->C9_BLEST == '10' .Or. (cRetAlias)->C9_BLEST == 'ZZ') 
				(cAlias)->HL7_STITPV := STR0016 // "Faturado"
			Case !Empty((cRetAlias)->C9_BLCRED) .And. ((cRetAlias)->C9_BLCRED <> '09' .Or. (cRetAlias)->C9_BLCRED <> '10' .Or. (cRetAlias)->C9_BLCRED <> 'ZZ') 
				(cAlias)->HL7_STITPV := STR0017 // "Bloq. por Crédito"        
			Case !Empty((cRetAlias)->C9_BLEST) .And. ((cRetAlias)->C9_BLEST  <> '09' .Or. (cRetAlias)->C9_BLEST == '10' .Or. (cRetAlias)->C9_BLEST == 'ZZ') 
				(cAlias)->HL7_STITPV := STR0018 // "Bloq. por Estoque" 
			Case !Empty((cRetAlias)->C9_BLWMS) .And. ((cRetAlias)->C9_BLWMS <= '5')     
				(cAlias)->HL7_STITPV := STR0019 // "Bloq. por WMS"
			Case !Empty((cRetAlias)->C9_BLTMS)	
				(cAlias)->HL7_STITPV := STR0020 // "Bloq. por TMS"
			Case (cRetAlias)->C9_BLCRED == '09'	
				(cAlias)->HL7_STITPV := STR0020 // "Bloq. por TMS"
			EndCase
					
			//Situação do Pedido
			Do Case
			Case Empty((cRetAlias)->C5_LIBEROK) .And. Empty((cRetAlias)->C5_NOTA) .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL7_STPEDV := STR0021 // "Aberto"
			Case !Empty((cRetAlias)->C5_NOTA) .Or. ((cRetAlias)->C5_LIBEROK == 'E') .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL7_STPEDV := STR0022 // "Encerrado"							 	
			Case !Empty((cRetAlias)->C5_LIBEROK) .And. Empty((cRetAlias)->C5_NOTA) .And. Empty((cRetAlias)->C5_BLQ)
				(cAlias)->HL7_STPEDV := STR0015 // "Liberado"
			Case ((cRetAlias)->C5_BLQ == '1')
				(cAlias)->HL7_STPEDV := STR0023 // "Bloqueado por Regra"					 	
			Case ((cRetAlias)->C5_BLQ == '2')
				(cAlias)->HL7_STPEDV := STR0024 // "Bloqueado por Verba"
			EndCase           
							
			// Data da Entrega 
			Do Case
			Case !Empty(SF2->F2_DTENTR)
				(cAlias)->HL7_DATA := SF2->F2_DTENTR
				dDataEnt := SF2->F2_DTENTR 
			Case !Empty((cRetAlias)->C6_ENTREG)
				(cAlias)->HL7_DATA := (cRetAlias)->C6_ENTREG
				dDataEnt := (cRetAlias)->C6_ENTREG			
			EndCase

			dD2Emissao := SF2->F2_EMISSAO 
			If !Empty(dD2Emissao)
				//Lead Time Entrega
				If !Empty((cRetAlias)->C5_EMISSAO)
					If dD2Emissao > (cRetAlias)->C5_EMISSAO
						(cAlias)->HL7_QLEADT := dD2Emissao - (cRetAlias)->C5_EMISSAO
					Else
						(cAlias)->HL7_QLEADT := NUM_EMPTY
					EndIf
					
					If !Empty(dDataEnt)
						If dDataEnt > dD2Emissao
							//Dias Antecipação
							(cAlias)->HL7_QDSANT := dDataEnt - dD2Emissao
							(cAlias)->HL7_QDSATR := NUM_EMPTY		
						Else
								//Dias Atraso
							(cAlias)->HL7_QDSATR := dD2Emissao - dDataEnt
							(cAlias)->HL7_QDSANT := NUM_EMPTY
						EndIf
					EndIf 
				EndIf
			Else	
				(cAlias)->HL7_QLEADT := NUM_EMPTY
				(cAlias)->HL7_QDSATR := NUM_EMPTY
				(cAlias)->HL7_QDSANT := NUM_EMPTY
			EndIf 		
				
			// Atributos - Dimensão Degeneradas
			(cAlias)->HL7_QDEMIP := NUM_EMPTY                                               // Lead Time Emissão Implantação
			(cAlias)->HL7_NMPRIO := NUM_EMPTY                                               // Prioridade do Pedido
			(cAlias)->HL7_TPCPIT := DESC_EMPTY                                              // Tipo de Item do Pedido
			(cAlias)->HL7_DTIMPL := IIf(!Empty((cRetAlias)->C5_EMISSAO),(cRetAlias)->C5_EMISSAO,DATE_EMPTY) // Data da Implantação
			(cAlias)->HL7_DTVEND := IIf(!Empty((cRetAlias)->C5_EMISSAO),(cRetAlias)->C5_EMISSAO,DATE_EMPTY) // Data da Venda
			(cAlias)->HL7_DTFATU := IIf(!Empty(SF2->F2_EMISSAO),SF2->F2_EMISSAO,DATE_EMPTY) // Data da Emissão da Nota Fiscal
			(cAlias)->HL7_SERNF  := SerieNFID( cRetAlias, 2, "C9_SERIENF")						// Série da Nota Fiscal				
			(cAlias)->HL7_PEDIDO := (cRetAlias)->C9_PEDIDO                                          // Número do Pedido de Venda
			(cAlias)->HL7_NUMNF  := (cRetAlias)->C9_NFISCAL                                         // Número da Nota Fiscal
			(cAlias)->HL7_NMITEN := (cRetAlias)->C9_ITEM + (cRetAlias)->C9_SEQUEN                           // Número do Item	  
			(cAlias)->HL7_TRARED := BIXBEPkOrigem({{"A4_COD", (cRetAlias)->C5_REDESP }}, "SA4")     // Transportadora Redespacho
		
			// Indicadores
			(cAlias)->HL7_QNRENT := 1 // Nr Entregas                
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
	Local nInterval	:= BIXParInfo( PARM_PERENTVE, "N", 2 )
	Local cBeginDate	:= ""    
	Local cFlow 		:= ""

	//-------------------------------------------------------------------
	// Define o período em que os pedidos liberados serão considerados.  
	//-------------------------------------------------------------------	
	cBeginDate	:= DToS( SToD( cDataDe ) - ( nBIVal( nInterval ) * ( 30 ) ) )  	
				
	cFlow := " SELECT"
	cFlow += "		  SC9.C9_PEDIDO," 
	cFlow += "      SC9.C9_SERIENF," 
	cFlow += "      SC9.C9_NFISCAL," 
	cFlow += "      SC9.C9_ITEM," 
	cFlow += "      SC9.C9_SEQUEN," 
	cFlow += "      SC9.C9_PRODUTO," 
	cFlow += "      SC9.C9_GRUPO," 
	cFlow += "      SC9.C9_CLIENTE," 
	cFlow += "      SC9.C9_LOJA," 
	cFlow += "      SC9.C9_BLEST," 
	cFlow += "      SC9.C9_BLCRED," 
	
	//-------------------------------------------------------------------
	// Verifica a existência do campo C9_BLTMS. 
	//-------------------------------------------------------------------  
	If ! ( SC9->(FieldPos("C9_BLTMS")) == 0 )
		cFlow += "  SC9.C9_BLTMS," 
	EndIf 
	
	//-------------------------------------------------------------------
	// Verifica a existência do campo C9_BLWMS. 
	//-------------------------------------------------------------------  	
	If ! ( SC9->(FieldPos("C9_BLWMS")) == 0 )	
		cFlow += "   SC9.C9_BLWMS," 
	EndIf
	
	cFlow += "      SC9.R_E_C_N_O_ ID," 
	cFlow += "      SC5.C5_VEND1," 
	cFlow += "      SC5.C5_TRANSP," 
	cFlow += "      SC5.C5_CONDPAG," 
	cFlow += "      SC5.C5_LIBEROK," 
	cFlow += "      SC5.C5_NOTA," 
	cFlow += "      SC5.C5_BLQ," 
	cFlow += "      SC5.C5_REDESP," 
	cFlow += "      SC5.C5_EMISSAO," 
	cFlow += "      SC6.C6_NUM," 
	cFlow += "      SC6.C6_TES," 
	cFlow += "      SC6.C6_ENTREG" 
	cFlow += " FROM " + RetSqlName("SC9") + " SC9" 
	cFlow += " INNER JOIN " + RetSqlName("SC5") + " SC5" 
	cFlow += " ON"
	cFlow += "		  SC5.C5_FILIAL = '" + xFilial("SC5") + "'" 
	cFlow += "      AND" 
	cFlow += "		  SC5.C5_NUM = SC9.C9_PEDIDO" 
	cFlow += "      AND" 
	cFlow += "		  SC5.C5_TIPO = 'N'" 
	cFlow += "      AND" 
	cFlow += "		  SC5.D_E_L_E_T_ = ' '" 
	cFlow += " INNER JOIN " + RetSqlName("SC6") + " SC6" 
	cFlow += " ON" 
	cFlow += "		  SC6.C6_FILIAL = '" + xFilial("SC6") + "'" 
	cFlow += "      AND" 
	cFlow += "		  SC6.C6_NUM = SC9.C9_PEDIDO" 
	cFlow += "      AND" 
	cFlow += "		  SC6.C6_ITEM = SC9.C9_ITEM" 
	cFlow += "      AND" 
	cFlow += "		  SC6.C6_PRODUTO = SC9.C9_PRODUTO" 
	cFlow += "      AND" 
	cFlow += "		  SC6.D_E_L_E_T_ = ' '" 
	cFlow += " WHERE" 
	cFlow += "		  SC9.C9_FILIAL = '" + xFilial("SC9") + "'" 
	cFlow += "      AND" 
	cFlow += "		  SC9.C9_DATALIB BETWEEN '" + cBeginDate + "' AND '" + cDataAte + "'"
	cFlow += "      AND" 
	cFlow += "		  SC9.D_E_L_E_T_ = ' '" 
	
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  		
	cFlow := ChangeQuery( cFlow )

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//------------------------------------------------------------------- 	
	DBUseArea(.T., "TOPCONN", TcGenQry( , , cFlow), cRetAlias, .T., .T.)       	

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TCSetField( cRetAlias, "C5_EMISSAO", "D", 8, 0 )
	TCSetField( cRetAlias, "C6_ENTREG", "D", 8, 0 )
Return NIL
