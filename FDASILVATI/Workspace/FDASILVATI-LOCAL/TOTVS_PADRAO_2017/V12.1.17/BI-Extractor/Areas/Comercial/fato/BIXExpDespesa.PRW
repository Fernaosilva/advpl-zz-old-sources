#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpDespesa
Extrator para a tabela fato Exportação - Despesas do Projeto Extrator TOTVS B.I.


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
function BIXExpDespesa(aParameter)
	
	// processa a tabela de Exportação - Despesas
	BIXExpDespesa():BIXExpDespesa(aParameter)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpDespesa
Extrator para a tabela fato Exportação - Despesas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P2 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXExpDespesa from BIXProcess
	Method New() CONSTRUCTOR
	method BIXExpDespesa() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author Marcia Junko
@version P12 
@since   23/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXExpDespesa
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author Marcia Junko
@version P12 
@since   23/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXExpDespesa
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author Marcia Junko
@version P12 
@since   23/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXExpDespesa 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")

	aAdd( aFields, {"HQ3_EMPRES", "C", 32, 0, UK} ) //"Empresa"		
	aAdd( aFields, {"HQ3_ESTABL", "C", 32, 0, UK} ) //"Estabelecimento"	
	aAdd( aFields, {"HQ3_GRPCLI", "C", 32, 0, UK} ) //"Grupo de Cliente"	
	aAdd( aFields, {"HQ3_MOEDA"	, "C", 32, 0, UK} ) //"Moeda"	
	aAdd( aFields, {"HQ3_FORNTI", "C", 32, 0, UK} ) //Transportadora Internacional
	aAdd( aFields, {"HQ3_FORNAC", "C", 32, 0, UK} ) //Agente Carga             
	aAdd( aFields, {"HQ3_FORNDP", "C", 32, 0, UK} ) //Despachante              
	aAdd( aFields, {"HQ3_FORNSG", "C", 32, 0, UK} ) //Seguradora               
	aAdd( aFields, {"HQ3_NATEXP", "C", 32, 0, UK} ) //"Natureza Exportação"	
	aAdd( aFields, {"HQ3_ITINER", "C", 32, 0, UK} ) //"Itinerário"	
	aAdd( aFields, {"HQ3_PTOCTR", "C", 32, 0, UK} ) //"Ponto Controle"	
	aAdd( aFields, {"HQ3_FORNDS", "C", 32, 0, UK} ) //Fornecedor Despesa       
	aAdd( aFields, {"HQ3_CLDESP", "C", 32, 0, UK} ) //"Classe Despesa"		
	aAdd( aFields, {"HQ3_SITEXP", "C", 32, 0, FK, "SX5"} ) //"Situação Exportação"	
	aAdd( aFields, {"HQ3_CLIENT", "C", 32, 0, FK, "SA1"} ) //"Cliente"	
	aAdd( aFields, {"HQ3_REGIAO", "C", 32, 0, FK, cRegion} ) //"Região"	
	aAdd( aFields, {"HQ3_INCOTR", "C", 32, 0, FK, "SYJ"} ) //"Incoterm"
	aAdd( aFields, {"HQ3_DESPES", "C", 32, 0, FK, "SYB"} ) //"Despesa"	
	aAdd( aFields, {"HQ3_CONDPG", "C", 32, 0, FK, "SE4"} ) //"Condição de Pagamento"	
	aAdd( aFields, {"HQ3_VIATRA", "C", 32, 0, FK, "SX5"} ) //"Via Transporte"
	aAdd( aFields, {"HQ3_NPREXP", "C", 20, 0} )	//Número Processo Exportação
	aAdd( aFields, {"HQ3_DATA"	, "D", 8, 0} )	//Data Implantação da Exportação
	aAdd( aFields, {"HQ3_DTEMBA", "D", 8, 0} )	//Data de Embarque         
	aAdd( aFields, {"HQ3_DTPPTC", "D", 8, 0} )	//Data de Previsão Ponto Controle
	aAdd( aFields, {"HQ3_DTULPV", "D", 8, 0} )	//Data da Última Previsão  
	aAdd( aFields, {"HQ3_DTEPTC", "D", 8, 0} )	//Data Efetivação Ponto Controle
	aAdd( aFields, {"HQ3_DTCBDP", "D", 8, 0} )	//Data de Cobrança da Despesa
	
	aAdd( aFields, {"HQ3_SEQPTO", "N", 4, 0} )	//Sequencia Ponto Controle 
	aAdd( aFields, {"HQ3_VDESPD", "N", 16, 2} )	//Vl Despesa Direta        
	aAdd( aFields, {"HQ3_VDESPI", "N", 16, 2} )	//Vl Despesa Indireta      
	aAdd( aFields, {"HQ3_VTXFIN", "N", 16, 2} )	//Vl Taxa Financeira       
	aAdd( aFields, {"HQ3_VDESDX", "N", 16, 2} )	//Vl Desconto Despesa      
		
	aAdd( aIndexes, {"HQ3_ISTCIA", "HQ3_LINPRO", "HQ3_FILIAL"} )  
	
Return { aFields, aIndexes }	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpDespesa
Extrator para a tabela fato Exportação - Despesas do Projeto Extrator TOTVS B.I.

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
method BIXExpDespesa(aParameter) class BIXExpDespesa
	Local aFKs := {}

	::BIXProcess(aParameter, , "HQ3")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXExpDespesa    
	Local aVldSA1  := {}
	Local aVldHQ3  := {}  
	Local aVldSYQ  := {}
	Local aVldReg  := {}
	Local aMoedas  := BIXGetMxF(::cTabStage)
	Local cMoeda   := ""      
	Local cMsg     := ""    
	Local nInd     := 1 
	Local cGRPCLI  := LK_EMPTY

	Private cRetAlias := getNextAlias()  
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)        
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->EEC_IMPORT","(cRetAlias)->EEC_IMLOJA"} , "HJ7" , {"A1_COD","A1_LOJA"}  , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SYQ)
	aAdd(aVldSYQ, { "SX5" , 1 , {"'Y3'", "" }, "HGR" , {"HQ3_VIATRA"}, .T. } ) // Dimensão Via Transporte
	
	// Array contendo as informações de validação dos Lookups (Dependência do EEC)   
	aAdd(aVldHQ3, { "SYJ" , 1 , {"(cRetAlias)->EEC_INCOTE"}			, "HGM" , {"YJ_COD"}		, .T. } ) // Dimensão Incoterm   	
	aAdd(aVldHQ3, { "SX5" , 1 , {"'YC'","(cRetAlias)->EEC_STATUS"}	, "HGJ" , {"HQ3_SITEXP"}	, .T. } ) // Dimensão Situação Exportação  
	aAdd(aVldHQ3, { "SYB" , 1 , {"(cRetAlias)->EET_DESPES"}			, "HGL" , {"YB_DESP"}		, .T. } ) // Dimensão Despesa

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SYA" , 1 , {"SA1->A1_PAIS"}, "HJB" , {"YA_CODGI"}, .T. } ) // Dimensão Região  
	
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	While (cRetAlias)->(! EoF() ) 
		cGRPCLI	:= LK_EMPTY
		aVldReg[1][6] := .T.

		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 
		If( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->EEC_IMPORT + (cRetAlias)->EEC_IMLOJA ) )
			cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )  

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA1', 'HQ3', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade(cAlias, aVldReg)
		Else
			aVldReg[1][6] := .F.
		EndIf
			
		If SYQ->( dbSeek( xFilial("SYQ") + (cRetAlias)->EEC_VIA ))                
 		    // Validação de Via de Transporte necessita ser feita desta forma pois a função SubStr() seria
 		    // macroexecutada e retornaria um valor numerico que não poderia ser adicionado na String de chave
 		    // senão, geraria um erro de Type Mismatch.
 			aVldSYQ[1][3][2] := "'"+ SubStr( SYQ->YQ_COD_DI , 1 , 1 ) +"'"
			BIXVldIntegridade(cAlias, aVldSYQ) 
		Else
			AEval(aVldSYQ,{|x,i| aVldSYQ[i][6] := .F. })
		EndIf                        
		 
		BIXVldIntegridade(cAlias, aVldHQ3)        

		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd][1]

			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSYQ) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldHQ3) // Grava Lookup da fato
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
			(cAlias)->HQ3_MOEDA := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado 
			
			// Dimensão Natureza Exportação
			If Empty((cRetAlias)->EEC_TIPO)                                                   
				(cAlias)->HQ3_NATEXP := '1' 
			Else
				(cAlias)->HQ3_NATEXP := (cRetAlias)->EEC_TIPO 
			EndIf   
				
			(cAlias)->HQ3_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
			(cAlias)->HQ3_FORNTI := BIXBEPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"B","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"B","Y5_LOJAF")}}, "SA2") // Transportadora Internacional
			(cAlias)->HQ3_FORNAC := BIXBEPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"1","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"1","Y5_LOJAF")}}, "SA2") // Agente Carga
			(cAlias)->HQ3_FORNDP := BIXBEPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"6","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"6","Y5_LOJAF")}}, "SA2") // Despachante 
			(cAlias)->HQ3_FORNSG := BIXBEPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"A","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"A","Y5_LOJAF")}}, "SA2") // Seguradora 
			(cAlias)->HQ3_FORNDS := BIXBEPkOrigem({{"A2_COD", (cRetAlias)->EET_FORNEC},{"A2_LOJA", (cRetAlias)->EET_LOJAF}}, "SA2") // Fornecedor Despesa
				
			// Indicadores				
			(cAlias)->HQ3_NPREXP := (cRetAlias)->EET_PEDIDO		// Número Processo Exportação  
			(cAlias)->HQ3_DATA   := IIf(!Empty((cRetAlias)->EEC_DTPROC),(cRetAlias)->EEC_DTPROC,DATE_EMPTY)	// Data de Implantação da Exportação
			(cAlias)->HQ3_DTEMBA := IIf(!Empty((cRetAlias)->EEC_DTEMBA),(cRetAlias)->EEC_DTEMBA,DATE_EMPTY)   // Data de Embarque 
			(cAlias)->HQ3_DTCBDP := IIf(!Empty((cRetAlias)->EET_DESADI),(cRetAlias)->EET_DESADI,DATE_EMPTY)   // Data de Cobrança da Despesa   
			(cAlias)->HQ3_VDESPD := BIXConvValor((cRetAlias)->EET_VALORR ,(cRetAlias)->EEC_MOEDA,cMoeda,(cRetAlias)->EEC_DTPROC) // Vl Despesa Direta 
			(cAlias)->HQ3_SEQPTO := NUM_EMPTY						// Sequencia Ponto Controle
			(cAlias)->HQ3_VDESPI := NUM_EMPTY                   	// Vl Despesa Indireta
			(cAlias)->HQ3_VTXFIN := NUM_EMPTY                   	// Vl Taxa Financeira
			(cAlias)->HQ3_VDESDX := NUM_EMPTY                   	// Vl Desconto Despesa
			(cAlias)->HQ3_DTPPTC := DATE_EMPTY                  	// Data de Previsão Pto. Controle
			(cAlias)->HQ3_DTULPV := DATE_EMPTY                  	// Data da Última Previsão
			(cAlias)->HQ3_DTEPTC := DATE_EMPTY                  	// Data de Efetivação Pto. Controle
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
	
	cQuery := "SELECT EET_PEDIDO, EET_FORNEC, EET_LOJAF, "
	cQuery += "   EET_DESADI, EET_DESPES, EET_VALORR, EET.R_E_C_N_O_ ID, "
	cQuery += "   EEC_IMPORT, EEC_IMLOJA, EEC_VIA, EEC_TIPO, "
	cQuery += "   EEC_DTPROC, EEC_DTEMBA, EEC_MOEDA, "
	cQuery += "   EEC_INCOTE, EEC_STATUS "
	cQuery += "FROM " + RetSqlName("EET") + " EET "
	cQuery += "INNER JOIN " + RetSqlName("EEC") + " EEC "
	cQuery += "ON EEC_FILIAL = EET_FILIAL "
	cQuery += "   AND EEC_PREEMB = EET_PEDIDO "
	cQuery += "   AND EEC_DTPROC BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	cQuery += "   AND EEC.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE EET_FILIAL = '" + xFilial("EET") + "' "
	cQuery += "   AND EET_OCORRE = 'Q' 
	cQuery += "   AND EET.D_E_L_E_T_ = ' '"  
	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "EET_DESADI", "D", 8, 0 )
	TcSetField( cRetAlias, "EEC_DTPROC", "D", 8, 0 )
	TcSetField( cRetAlias, "EEC_DTEMBA", "D", 8, 0 )
Return NIL	