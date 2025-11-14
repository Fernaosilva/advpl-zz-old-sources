#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevRemito
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Function BIXDevRemito( aParameter )
	BIXDevRemito():BIXDevRemito( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevRemito
A tabela fato devolução de remito apresenta informações relacionadas às 
devoluções de remito, como valores e quantidades devolvidas.

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Class BIXDevRemito from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXDevRemito() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   06/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXDevRemito
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   06/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXDevRemito
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXDevRemito 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")
	 	
	aAdd( aFields, {"HHB_EMPRES",	"C",	32,	 0, UK} ) //"Empresa"
	aAdd( aFields, {"HHB_ESTABL",	"C",	32,	 0, UK} ) //"Estabelecimento""
	aAdd( aFields, {"HHB_ROTA"	,	"C",	32,	 0, UK} ) //"Rota"
	aAdd( aFields, {"HHB_CANALV",	"C",	32,	 0, UK} ) //"Canal de Venda"
	aAdd( aFields, {"HHB_PRDUTO",	"C",	32,	 0, UK} ) //"Produto Comercial"
	aAdd( aFields, {"HHB_MICREG",	"C",	32,	 0, UK} ) //"Microrregião"
	aAdd( aFields, {"HHB_GRPCLI",	"C",	32,	 0, UK} ) //"Grupo de Cliente"
	aAdd( aFields, {"HHB_MOEDA"	,	"C",	32,	 0, UK} ) //"Moeda"
	aAdd( aFields, {"HHB_REFER"	,	"C",	32,	 0, UK} ) //"Referência"
	aAdd( aFields, {"HHB_UNDNEG",	"C",	32,	 0, UK} ) //"Unidade de Negócio"
	aAdd( aFields, {"HHB_REGIAO",	"C",	32,	 0, FK, cRegion} ) //"Região"
	aAdd( aFields, {"HHB_NATOPR",	"C",	32,	 0, FK, "SF4"} ) //"Natureza de Operação"
	aAdd( aFields, {"HHB_CFOP"	,	"C",	32,	 0, FK, "SX5"} ) //"CFOP"
	aAdd( aFields, {"HHB_TRANSP",	"C",	32,	 0, FK, "SA4"} ) //"Transportadora"
	aAdd( aFields, {"HHB_CONDPG",	"C",	32,	 0, FK, "SE4"} ) //"Condição de Pagamento"
	aAdd( aFields, {"HHB_ITEM"	,	"C",	32,	 0, FK, "SB1"} ) //"Item"
	aAdd( aFields, {"HHB_FAMCOM",	"C",	32,	 0, FK, "ACU"} ) //"Família Comercial"
	aAdd( aFields, {"HHB_FAMMAT",	"C",	32,	 0, FK, "SX5"} ) //"Família Material"
	aAdd( aFields, {"HHB_GRPEST",	"C",	32,	 0, FK, "SBM"} ) //"Grupo de Estoque"
	aAdd( aFields, {"HHB_REGCOM",	"C",	32,	 0, FK, "ACY"} ) //"Região Comercial"
	aAdd( aFields, {"HHB_REPRES",	"C",	32,  0, FK, "SA3"} ) //"Representante"
	aAdd( aFields, {"HHB_CLIENT",	"C",	32,	 0, FK, "SA1"} ) //"Cliente"
	aAdd( aFields, {"HHB_UNITEM",	"C",	32,  0, FK, "SAH"} ) //"Unidade de Medida do Item"
	aAdd( aFields, {"HHB_SERDEV",	"C",	08,	 0} )
	aAdd( aFields, {"HHB_NUMDEV",	"C",	35,	 0} )
	aAdd( aFields, {"HHB_SEQDEV",	"C",	10,	 0} )
	aAdd( aFields, {"HHB_SERNF"	,	"C",	08,	 0} )
	aAdd( aFields, {"HHB_NUMNF"	,	"C",	35,	 0} )
	aAdd( aFields, {"HHB_SEQNF"	, 	"C",	12,	 0} )
	aAdd( aFields, {"HHB_REMITO",	"C",	13,	 0} )
	aAdd( aFields, {"HHB_SERREM",	"C",	03,	 0} )
	aAdd( aFields, {"HHB_ITEREM",	"C",	04,	 0} )
	
	aAdd( aFields, {"HHB_QDEVFC",	"N",	16,	 4} )
	aAdd( aFields, {"HHB_QDEVIT",	"N",	16,	 4} )
	aAdd( aFields, {"HHB_QDEVFM",	"N",	16,	 4} )
	aAdd( aFields, {"HHB_QDVREM",	"N",	16,	 4} )
	aAdd( aFields, {"HHB_VDEVTO",	"N",	16,	 2} )
	aAdd( aFields, {"HHB_VDESDV",	"N",	16,	 2} )
	aAdd( aFields, {"HHB_VDEVLQ",	"N",	16,	 2} )
	aAdd( aFields, {"HHB_VDEVME",	"N",	16,	 2} )
	aAdd( aFields, {"HHB_VCSTDV",	"N",	16,	 2} )
	aAdd( aFields, {"HHB_VCTCTB",	"N",	16,	 2} )
	aAdd( aFields, {"HHB_DATA", 	"D",	08,	 0} )	

	aAdd( aIndexes, {"HHB_ISTCIA", "HHB_LINPRO", "HHB_FILIAL"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDevRemito
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Method BIXDevRemito( aParameter ) class BIXDevRemito
	::BIXProcess( aParameter,, "HHB" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDevRemito
	Local aVldSA1   := {}
	Local aVldSB1   := {}
	Local aVldACV   := {}
	Local aVldHHB   := {}
	Local aVldReg	:= {}
	Local aExcessao := {}
	Local aMoedas   := BIXGetMxF(::cTabStage)
	Local cMoeda    := ""
	Local cMsg      := ""
	Local nInd      := 1 
	Local cGRPCLI   := LK_EMPTY 
	Local nVlrCusto := 0
	Local lBra		 := cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local lContinue	 := .F.
	Local cFilter	 := ''
	Local nTxMoeda	 := 0
	Local cMoedaCab	 := ""
	Local xDataCab	 := ""
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	
	Private cRetAlias := getNextAlias()  
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->D1_FORNECE","(cRetAlias)->D1_LOJA"} , "HJ7" , {"A1_COD","A1_LOJA"}  , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}	, "HJ0" , {"ACY_GRPVEN"}	, .T. } ) // Dimensão Grupo de Cliente	
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}  , "HGD" , {"ACY_GRPVEN"}    , .T. } ) // Dimensão Região Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D1_COD"}	, "HJ8" , {"B1_COD"}    , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}	, "HG2" , {"HHB_FAMMAT"}, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}       , "HG3" , {"BM_GRUPO"}  , .T. } ) // Dimensão Grupo de Estoque        
  	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->D1_UM"}  , "HHW" , {"AH_UNIMED"} , .T. } ) // Dimensão Unid. Medida Item	

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}		, "HG1" , {"ACU_COD"}	, .T. } ) // Dimensão Familia Comercial 

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHHB, { "SA4" , 1 , {"(cRetAlias)->TRANSP"}		 , "HJ2" , {"A4_COD"}	 , .T. } ) // Dimensão Transportadora
	aAdd(aVldHHB, { "SE4" , 1 , {"(cRetAlias)->COND"}		 , "HJA" , {"E4_CODIGO"} , .T. } ) // Dimensão Condição de Pagamento   
	aAdd(aVldHHB, { "SA3" , 1 , {"(cRetAlias)->VEND"}		 , "HJC" , {"A3_COD"}    , .T. } ) // Dimensão Representante           
	aAdd(aVldHHB, { "SX5" , 1 , {"'13'","(cRetAlias)->D1_CF"}, "HG0" , {"HHB_CFOP"}	 , .T. } ) // Dimensão CFOP
	aAdd(aVldHHB, { "SF4" , 1 , {"(cRetAlias)->D1_TES"}	     , "HJ9" , {"F4_CODIGO"} , .T. } ) // Dimensão Natureza da Operação	
	
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}, "HGB" , {"HHB_MICREG"}, .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, "HJB", {"HHB_REGIAO"}, .T. } ) // Dimensão Região	
	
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
		lContinue := .F.  

		If !IsRemito(1,'(cRetAlias)->D1_TIPODOC')
			(cRetAlias)->(dBSkip())
			Loop
		Endif

		aExcessao[1][6] := .T. 
	 	aVldReg[1][6]	:= .T.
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

			//-------------------------------------------------------------------
			// Valida o relacionamento com a microregião.  
			//-------------------------------------------------------------------
			If Empty(SA1->A1_REGIAO)
				AEval(aExcessao,{|x,i| aExcessao[i][6] := .F. })
			EndIf 
			
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HHB', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )		
			BIXVldIntegridade( cAlias, @aVldReg)		
		Else
			aExcessao[1][6] := .F.
			aVldReg[1][6] := .F.
		EndIf

		BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cRetAlias)->D1_COD )
		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->D1_COD )
		BIXVldIntegridade( cAlias, @aVldHHB)
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd][1]

			(cAlias)->( dbAppend() )     
			
			BIXGravaLookUp(cAlias, aVldHHB) // Grava Lookup da fato				
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HHB_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado                                  
			(cAlias)->HHB_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes

			//Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HHB_MICREG := BIXBEPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HHB_MICREG := BIXBEPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			EndIf
									
			// Atributos - Dimensão Degeneradas
			(cAlias)->HHB_NUMDEV := (cRetAlias)->D1_DOC                   // Número do Documento Cliente
			(cAlias)->HHB_NUMNF  := (cRetAlias)->NOTA    		             // Número da Nota Fiscal 
			(cAlias)->HHB_SEQDEV := (cRetAlias)->D1_ITEM                  // Número do Item do Documento
			(cAlias)->HHB_SERDEV := SerieNFID(cRetAlias, 2, "D1_SERIE")   // Série do Documento Cliente
			If lBra
				(cAlias)->HHB_SERNF  := SerieNFID(cRetAlias, 2, "F2_SERIE")	// Série da Nota Fiscal
			Else
				(cAlias)->HHB_SERNF  := SerieNFID(cRetAlias, 2, "F1_SERIE")	// Série da Nota Fiscal
			EndIf 
			(cAlias)->HHB_DATA   := IIf(!Empty((cRetAlias)->D1_DTDIGIT),(cRetAlias)->D1_DTDIGIT,DATE_EMPTY) // Data da Devolução 
			(cAlias)->HHB_SEQNF  := (cRetAlias)->(D1_DOC + SerieNFID(cRetAlias, 2, "D1_SERIE"))      // Número do Item da Nota Fiscal
			(cAlias)->HHB_REMITO  := (cRetAlias)->D1_REMITO               // Número Remito
			(cAlias)->HHB_SERREM  := SerieNFID(cRetAlias, 2, "D1_SERIREM")// Serie do Remito
			(cAlias)->HHB_ITEREM  := (cRetAlias)->D1_ITEMREM              // Item Remito

			// Indicadores
			(cAlias)->HHB_QDEVFC := NUM_EMPTY			                    // Qtde Devolvida Família Comercial
			(cAlias)->HHB_QDEVFM := NUM_EMPTY			                    // Qtde Devolvida Familia Material
			(cAlias)->HHB_QDVREM := (cRetAlias)->D1_QUANT		             // Qtde Devolvida Remito				
			(cAlias)->HHB_QDEVIT := (cRetAlias)->D1_QUANT		             // Qtde Devolvida Item
			(cAlias)->HHB_VDESDV := BIXConvValor((cRetAlias)->(D1_TOTAL-D1_VALDESC),&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl Desconto Devolução
			(cAlias)->HHB_VDEVME := BIXConvValor((cRetAlias)->(D1_TOTAL-D1_VALDESC),&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)	// Vl Devolução Mercadoria
			(cAlias)->HHB_VDEVTO := BIXConvValor((cRetAlias)->D1_TOTAL,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)				// Vl Devolução Total
			(cAlias)->HHB_VDEVLQ := BIXConvValor((cRetAlias)->D1_TOTAL,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)				// Vl Devolução Líquida				

			// Vl Custo Contábil                   
			If Val(cMoeda) == 1                                                
				nVlrCusto := (cRetAlias)->D1_CUSTO
			Else
				nVlrCusto := &("(cRetAlias)->D1_CUSTO" + cMoeda)
			EndIf 
			(cAlias)->HHB_VCTCTB := BIXConvValor(nVlrCusto,&cMoedaCab,cMoeda,&xDataCab, nTxMoeda)
			
			//Vl Custo Devolução				
			If SB2->( MsSeek(xFilial("SB2") + (cRetAlias)->D1_COD + (cRetAlias)->D1_LOCAL) )
				(cAlias)->HHB_VCSTDV := (cRetAlias)->D1_QUANT * & ("SB2->B2_CM" + cMoeda)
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
	Local cQuery 	:= ""
	Local lBra		:= cPaisLoc == "BRA"
	
	If lBra
		cQuery := "SELECT D1_DOC, D1_SERIE, D1_TIPODOC, D1_TIPO, D1_NFORI, "
		cQuery += "   D1_SERIORI, D1_FORNECE, D1_LOJA, D1_COD, D1_LOCAL, "
		cQuery += "   D1_CF, D1_ITEM, D1_TES, D1_DTDIGIT, D1_QUANT, D1_VALDESC, "
		cQuery += "   D1_TOTAL, D1_VALDESC, D1_VALIPI, D1_ICMSRET, D1_ICMSRET, "
		cQuery += "   D1_VALIMP5, D1_VALIMP6, D1_VALINS, D1_VALICM, D1_VALIPI, "  
		cQuery += "   D1_VALPIS, D1_VALCOF, D1_REMITO, D1_SERIREM, D1_ITEMREM, "
		cQuery += "   D1_CUSTO, D1_CUSTO2, D1_CUSTO3, D1_CUSTO4, D1_CUSTO5, SD1.R_E_C_N_O_ ID, "
		cQuery += "   F2_DOC NOTA, F2_SERIE, F2_TRANSP TRANSP, F2_COND COND, "
		cQuery += "   F2_VEND1 VEND, F2_MOEDA, F2_TXMOEDA, F2_EMISSAO "
	Else
		// Colocado para trazer todos os campos no MI, pois vários campos 
		// podem ser selecionados para realizar o cálculo dos impostos 
		cQuery := "SELECT SD1.R_E_C_N_O_ ID, SD1.*, "
		cQuery += "   F1_DOC NOTA, F1_SERIE, F1_TRANSP TRANSP, F1_COND COND, "
		cQuery += "   ' ' VEND, F1_MOEDA, F1_EMISSAO, F1_TXMOEDA "
	EndIf
	
	cQuery += "FROM " + RetSQLName("SD1") + " SD1 "
	
	If lBra
		cQuery += "INNER JOIN " + RetSQLName("SF2") + " SF2 "
		cQuery += "ON F2_FILIAL = '" + xFilial("SF2") + "' "
		cQuery += "   AND F2_DOC = D1_NFORI "
		cQuery += "   AND F2_SERIE = D1_SERIORI "
		cQuery += "   AND F2_CLIENTE = D1_FORNECE "
		cQuery += "   AND F2_LOJA = D1_LOJA "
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
