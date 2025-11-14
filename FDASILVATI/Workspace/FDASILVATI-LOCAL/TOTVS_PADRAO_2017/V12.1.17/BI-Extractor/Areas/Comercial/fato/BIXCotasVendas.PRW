#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCotasVendas
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   02/09/2010
/*/
//-------------------------------------------------------------------
Function BIXCotasVendas( aParameter )
	BIXCotasVendas():BIXCotasVendas( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCotasVendas
A tabela fato Cotas de Vendas apresenta informações relacionadas às 
cotas de vendas cadastradas permitindo analise de cotas previstas e realizadas.

@author  BI TEAM
@version P12 
@since   02/09/2010
/*/
//-------------------------------------------------------------------
Class BIXCotasVendas from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCotasVendas() CONSTRUCTOR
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
Method New() class BIXCotasVendas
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
Method BIXNoSX() class BIXCotasVendas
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
Method BIXNoSXTable() class BIXCotasVendas 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")
	 
	aAdd( aFields, {"HL5_EMPRES", "C", 32, 0, UK} ) //"Empresa"
	aAdd( aFields, {"HL5_ESTABL", "C", 32, 0, UK} ) //"Estabelecimento"
	aAdd( aFields, {"HL5_GRPCLI", "C", 32, 0, UK} ) //"Grupo de Cliente"
	aAdd( aFields, {"HL5_CLIENT", "C", 32, 0, UK} ) //"Cliente"
	aAdd( aFields, {"HL5_MOEDA" , "C", 32, 0, UK} ) //"Moeda"
	aAdd( aFields, {"HL5_REGCOM", "C", 32, 0, UK} ) //"Região Comercial"
	aAdd( aFields, {"HL5_MICREG", "C", 32, 0, UK} ) //"Microrregião"
	aAdd( aFields, {"HL5_CANALV", "C", 32, 0, UK} ) //"Canal de Vendas"
	aAdd( aFields, {"HL5_REFER"	, "C", 32, 0, UK} )	//"Referência"
	aAdd( aFields, {"HL5_REGIAO", "C", 32, 0, FK, cRegion } ) //"Região"
	aAdd( aFields, {"HL5_REPRES", "C", 32, 0, FK, "SA3"} ) //"Representante"
	aAdd( aFields, {"HL5_ITEM"	, "C", 32, 0, FK, "SB1"} ) //"Item"
	aAdd( aFields, {"HL5_FAMCOM", "C", 32, 0, FK, "ACU"} ) //"Família Comercial"
	aAdd( aFields, {"HL5_FAMMAT", "C", 32, 0, FK, "SX5"} ) //"Família Material"
	aAdd( aFields, {"HL5_GRPEST", "C", 32, 0, FK, "SBM"} ) //"Grupo de Estoque"
	aAdd( aFields, {"HL5_UNITEM", "C", 32, 0, FK, "SAH"} ) //"Unidade de Medida do Item"
	aAdd( aFields, {"HL5_PRDUTO", "C", 32, 0, UK} ) //"Produto"
	aAdd( aFields, {"HL5_QUOTID", "C", 12, 0} )
	
	aAdd( aFields, {"HL5_VCOTAP", "N", 16, 4} )
	aAdd( aFields, {"HL5_VCOTRP", "N", 16, 4} )
	aAdd( aFields, {"HL5_VCOTRF", "N", 16, 4} )
	aAdd( aFields, {"HL5_VPRCMP", "N", 16, 4} )
	aAdd( aFields, {"HL5_VCOTCP", "N", 16, 4} )
	aAdd( aFields, {"HL5_VCOTCF", "N", 16, 4} )
	aAdd( aFields, {"HL5_VCOSUS", "N", 16, 4} )
	aAdd( aFields, {"HL5_VCOREP", "N", 16, 4} )
	aAdd( aFields, {"HL5_DATA"	, "D", 08, 0} )

	aAdd( aIndexes, {"HL5_ISTCIA", "HL5_LINPRO", "HL5_FILIAL"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCotasVendas
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   02/09/2010
/*/
//-------------------------------------------------------------------
Method BIXCotasVendas( aParameter ) class BIXCotasVendas
	::BIXProcess( aParameter,, "HL5" )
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
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXCotasVendas
	Local aVldHL5    := {}
	Local aMoedas    := BIXGetMxF(::cTabStage)
	Local cMoeda     := "" 
	Local cMsg       := ""
	Local nInd       := 1  
	Local nVCotRp    := 0
	Local nVCotRf    := 0    
	
	Private cRetAlias := GetNextAlias()
	                                                                                                                      
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHL5, { "SA3" , 1 , {"(cRetAlias)->CT_VEND"}        , "HJC" , {"A3_COD"}     	, .T. } ) // Dimensão Representante
	aAdd(aVldHL5, { "SB1" , 1 , {"(cRetAlias)->CT_PRODUTO"}	    , "HJ8" , {"B1_COD"}      	, .T. } ) // Dimensão Item
	aAdd(aVldHL5, { "ACU" , 1 , {"(cRetAlias)->CT_CATEGO"}      , "HG1" , {"ACU_COD"}   	, .T. } ) // Dimensão Familia Comercial
	aAdd(aVldHL5, { "SX5" , 1 , {"'02'","(cRetAlias)->CT_TIPO"} , "HG2" , {"HL5_FAMMAT"}	, .T. } ) // Dimensão Família Material
	aAdd(aVldHL5, { "SBM" , 1 , {"(cRetAlias)->CT_GRUPO"}       , "HG3" , {"BM_GRUPO"}		, .T. } ) // Dimensão Grupo de Estoque  
	aAdd(aVldHL5, { "SB1" , 1 , {"(cRetAlias)->CT_PRODUTO"}     , "HHW" , {"B1_UM"}			, .T. } ) // Dimensão Unid. Medida Item  
	
	ChkFile("SCT")
	SCT->( DbSetOrder(2) ) // CT_FILIAL+DTOS(CT_DATA)

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	While (cRetAlias)->(! EoF() )
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		BIXVldIntegridade(cAlias, aVldHL5) 
		
		For nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd][1]

			(cAlias)->( dbAppend() )
			
			BIXGravaLookUp(cAlias, aVldHL5) // Grava Lookup da fato				

			(cAlias)->HL5_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
							
			// Indicadores
			(cAlias)->HL5_QUOTID := (cRetAlias)->CT_DOC + (cRetAlias)->CT_SEQUEN                      // Identificador da Quota
			(cAlias)->HL5_DATA   := IIf(!Empty((cRetAlias)->CT_DATA),(cRetAlias)->CT_DATA,DATE_EMPTY) // Data da Cota de Venda
			(cAlias)->HL5_VCOTAP := (cRetAlias)->CT_QUANT                                     // Cotas Previstas    
			(cAlias)->HL5_VCOTCP := NUM_EMPTY                                         // Cotas Canceladas Pedidas 
			(cAlias)->HL5_VCOTCF := NUM_EMPTY                                         // Cotas Canceladas Faturadas
			(cAlias)->HL5_VCOREP := NUM_EMPTY                                         // Cotas Reprovadas
			
			nVCotRp := FtPdVendas(2, (cRetAlias)->CT_VEND, (cRetAlias)->CT_DATA, (cRetAlias)->CT_DATA, (cRetAlias)->CT_TIPO, ;
			                                   (cRetAlias)->CT_GRUPO, (cRetAlias)->CT_PRODUTO, 1, "", "", "") 
			                                   
			nVCotRf := FtNfVendas(2, (cRetAlias)->CT_VEND, (cRetAlias)->CT_DATA, (cRetAlias)->CT_DATA, "", (cRetAlias)->CT_TIPO, ;
			                                   (cRetAlias)->CT_GRUPO, (cRetAlias)->CT_PRODUTO, 1, "", "", "", "")
			                                   
			nVlrTmp := (cRetAlias)->CT_VALOR / (cRetAlias)->CT_QUANT
			
			(cAlias)->HL5_VCOTRP := BIXConvValor(nVCotRp , 1             , cMoeda , (cRetAlias)->CT_DATA ) 	// Cotas Realizadas Pedidas 
			(cAlias)->HL5_VCOTRF := BIXConvValor(nVCotRf , 1             , cMoeda , (cRetAlias)->CT_DATA ) 	// Cotas Realizadas Faturadas 
			(cAlias)->HL5_VPRCMP := BIXConvValor(nVlrTmp , (cRetAlias)->CT_MOEDA , cMoeda , (cRetAlias)->CT_DATA )  // Vl Preço Médio Previsto 
			(cAlias)->HL5_VCOSUS := BIXCotSusp( (cRetAlias)->CT_PRODUTO , (cRetAlias)->CT_DATA , (cRetAlias)->CT_VEND )     // Cotas Suspensas 
		Next nInd	
		(cRetAlias)->( DbSkip() )
	EndDo

	(cRetAlias)->(DbCloseArea())		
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
	Local cQuery := ""

	cQuery := "SELECT CT_DOC, CT_SEQUEN, CT_DATA, CT_QUANT, CT_VEND, "
	cQuery += "   CT_TIPO, CT_GRUPO, CT_PRODUTO, CT_CATEGO, CT_VALOR, CT_MOEDA "
	cQuery += "FROM " + RetSqlName("SCT") + " SCT "
	cQuery += "WHERE CT_FILIAL = '" + xFilial("SCT") + "'
	cQuery += "   AND CT_DATA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )
	
	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cRetAlias, .T., .F. )

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cRetAlias, "CT_DATA", "D", 8, 0 )
Return Nil

Function BIXCotSusp( cProduto , dDataLib , cVendedor )
	Local cQuery    := ""       
	Local aArea     := GetArea()
	Local cAliasTMP := "BIXCOTSUSPAUX"
	Local nValor    := 0

	cQuery := "SELECT SUM(C6_QTDVEN - C6_QTDEMP - C6_QTDENT) VAL_TOT "
	cQuery += "FROM " + RetSqlName("SC9") + " SC9 "
	cQuery += "INNER JOIN " + RetSqlName("SC5") + " SC5 "
	cQuery += "ON (SC5.C5_FILIAL = '" + xFilial("SC5") + "' AND "
	cQuery += "   SC5.C5_NUM = SC9.C9_PEDIDO AND "
	cQuery += "   SC5.C5_VEND1 = '" + cVendedor + "' AND "
	cQuery += "   SC5.D_E_L_E_T_  = ' ' ) "
	cQuery += "INNER JOIN " + RetSqlName("SC6") + " SC6 "
	cQuery += "ON (SC6.C6_FILIAL = '" + xFilial("SC6") + "' AND "
	cQuery += "   SC6.C6_NUM = SC9.C9_PEDIDO AND "
	cQuery += "   SC6.C6_ITEM = SC9.C9_ITEM AND "
	cQuery += "   SC6.C6_PRODUTO = '" + cProduto + "' AND "
	cQuery += "   SC6.D_E_L_E_T_ = ' ' ) "
	cQuery += "WHERE SC9.C9_FILIAL = '" + xFilial("SC9") + "' AND "
	cQuery += "   SC9.C9_DATALIB = '" + DtoS(dDataLib) + "' AND "
	cQuery += "   ( (SC9.C9_BLCRED IS NOT NULL AND SC9.C9_BLCRED NOT IN ('09','10','ZZ')) OR "
	cQuery += "   (SC9.C9_BLEST  IS NOT NULL AND SC9.C9_BLEST  NOT IN ('09','10','ZZ')) OR "
	cQuery += "   (SC9.C9_BLWMS  IS NOT NULL AND SC9.C9_BLWMS  IN ('05','04','03', '02', '01')) OR "
	cQuery += "	(SC9.C9_BLTMS <> '' ) ) AND SC9.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cAliasTMP, .T., .T.)      

	nValor := (cAliasTMP)->VAL_TOT
	
	(cAliasTMP)->(dbCloseArea())
	RestArea(aArea)
Return nValor
