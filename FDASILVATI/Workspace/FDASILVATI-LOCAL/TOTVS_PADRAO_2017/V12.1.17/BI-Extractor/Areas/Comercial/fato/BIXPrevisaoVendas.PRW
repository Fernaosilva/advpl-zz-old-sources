#include "BIXDefs.ch" 


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevisaoVendas
Extrator para a tabela fato Previsão de Vendas do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXPrevisaoVendas(aParameter)
	
	// processa a tabela de Previsão de Vendas
	BIXPrevisaoVendas():BIXPrevisaoVendas(aParameter)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevisaoVendas
Classe do extrator para a tabela fato Previsão de Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXPrevisaoVendas from BIXProcess
	
	Method New() CONSTRUCTOR
	method BIXPrevisaoVendas() CONSTRUCTOR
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
Method New() class BIXPrevisaoVendas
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
Method BIXNoSX() class BIXPrevisaoVendas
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
Method BIXNoSXTable() class BIXPrevisaoVendas 
    Local aFields   := {}  
    Local aIndexes  := {}  
    
	aAdd( aFields, {"HL1_EMPRES", "C", 32, 0, UK} ) //"Empresa"	
	aAdd( aFields, {"HL1_ESTABL", "C", 32, 0, UK} ) //"Estabelecimento"	
	aAdd( aFields, {"HL1_PRDUTO", "C", 32, 0, UK} ) //"Produto Comercial"
	aAdd( aFields, {"HL1_GRPCLI", "C", 32, 0, UK} ) //"Grupo de Cliente"
	aAdd( aFields, {"HL1_MOEDA"	, "C", 32, 0, UK} ) //"Moeda"	
	aAdd( aFields, {"HL1_UNDNEG", "C", 32, 0, UK} ) //"Unidade de Negócio"	
	aAdd( aFields, {"HL1_MICREG", "C", 32, 0, UK} ) //"Microrregião"
	aAdd( aFields, {"HL1_REFER"	, "C", 32, 0, UK} ) //"Referência"
	aAdd( aFields, {"HL1_REPRES", "C", 32, 0, FK, "SA3"} ) //"Representante"} )	
	aAdd( aFields, {"HL1_ITEM"	, "C", 32, 0, FK, "SB1"} ) //"Item"
	aAdd( aFields, {"HL1_FAMCOM", "C", 32, 0, FK, "ACU"} ) //"Família Comercial"
	aAdd( aFields, {"HL1_FAMMAT", "C", 32, 0, FK, "SX5"} ) //"Família Material"
	aAdd( aFields, {"HL1_GRPEST", "C", 32, 0, FK, "SBM"} ) //"Grupo de Estoque"
	aAdd( aFields, {"HL1_UNITEM", "C", 32, 0, FK, "SAH"} ) //"Unidade de Medida do Item"	
	aAdd( aFields, {"HL1_REGCOM", "C", 32, 0, FK, "ACY"} ) //"Região Comercial"
	aAdd( aFields, {"HL1_DATA"	, "D", 8, 0} )	//Data
	aAdd( aFields, {"HL1_NUMPRV", "C", 20, 0} ) 	//Número da Previsão       	
	
	aAdd( aFields, {"HL1_VPREVI", "N", 16,	2} ) 	//Valor da Previsão        
	aAdd( aFields, {"HL1_QPREVI", "N", 16,	4} ) 	//Quantidade Prevista      
	aAdd( aFields, {"HL1_QPREFC", "N", 16,	4} ) 	//Quantidade Prevista Familia Comercial
	aAdd( aFields, {"HL1_QPREFM", "N", 16,	4} ) 	//Quantidade Prevista Familia Material
	
	aAdd( aIndexes, {"HL1_ISTCIA", "HL1_LINPRO", "HL1_FILIAL"} )  
	
Return { aFields, aIndexes }	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevisaoVendas
Construtor do extrator para a tabela fato Previsão de Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXPrevisaoVendas(aParameter) class BIXPrevisaoVendas
	::BIXProcess(aParameter, , "HL1")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPrevisaoVendas
	Local aPrevAlias := GetArea()  
	Local aVldACV    := {}
	Local aVldSB1    := {}
	Local aMoedas    := BIXGetMxF(::cTabStage)
	Local cMoeda     := ""
	Local cMsg       := "" 
	Local nInd       := 1   
	
	Private cRetAlias := getNextAlias()  
		
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial 
	                          
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C4_PRODUTO"}	, "HJ8" , {"B1_COD"}	, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"} 	, "HG2" , {"HL1_FAMMAT"}, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}       	, "HG3" , {"BM_GRUPO"}	, .T. } ) // Dimensão Grupo de Estoque      
  	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C4_PRODUTO"} , "HHW" , {"B1_UM"}  	, .T. } ) // Dimensão Unid. Medida Item

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	While ! ( cRetAlias )->( Eof() )   	  
  		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------		    
		BIXVldIntegridade( cAlias, @aVldACV, "ACV",  xFilial("ACV") + (cRetAlias)->C4_PRODUTO ) 
		BIXVldIntegridade( cAlias, @aVldSB1, "SB1",  xFilial("SB1") + (cRetAlias)->C4_PRODUTO ) 

		For nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd][1]
			
			(cAlias)->( dbAppend() )
		
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			
			(cAlias)->HL1_MOEDA	:= aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado 			 

			// Indicadores   			
			
			(cAlias)->HL1_QPREVI  := (cRetAlias)->C4_QUANT 	                                   // Qtde Prevista
			(cAlias)->HL1_DATA    := IIf(!Empty((cRetAlias)->C4_DATA),(cRetAlias)->C4_DATA,DATE_EMPTY) // Data de Previsão da Venda
			(cAlias)->HL1_QPREFM  := NUM_EMPTY                                         // Qtde Prevista Família Material
			(cAlias)->HL1_QPREFC  := NUM_EMPTY                                         // Qtde Prevista Família Comercial   
			(cAlias)->HL1_NUMPRV  := DESC_EMPTY                                        // Número da Previsão 
			(cAlias)->HL1_VPREVI  := BIXConvValor((cRetAlias)->C4_VALOR,1,cMoeda,(cRetAlias)->C4_DATA) // Vl Previsão 
			
		Next nInd
			
		(cRetAlias)->( dbSkip() )     
		
	EndDo 
	
	RestArea(aPrevAlias)  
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
	
	cQuery := "SELECT C4_PRODUTO, C4_DOC, C4_QUANT, C4_DATA, C4_VALOR, R_E_C_N_O_ ID " 
	cQuery += "FROM " + RetSQLName("SC4") + " SC4 "
	cQuery += "WHERE C4_FILIAL = '" + xFilial("SC4") + "' "
	cQuery += "   AND C4_DATA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "

	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)
	
	TcSetField( cRetAlias, "C4_DATA", "D", 8, 0 )   
Return NIL