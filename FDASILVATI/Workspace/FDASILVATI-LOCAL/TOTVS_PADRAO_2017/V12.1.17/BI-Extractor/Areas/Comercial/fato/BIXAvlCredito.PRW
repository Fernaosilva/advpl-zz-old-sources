#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAvlCredito
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Function BIXAvlCredito( aParameter )
	BIXAvlCredito():BIXAvlCredito( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAvlCredito
A tabela fato Avaliação de Crédito apresenta informações históricas de 
limite de crédito dos clientes.

@author  BI TEAM
@version P12 
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Class BIXAvlCredito from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXAvlCredito() CONSTRUCTOR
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
Method New() class BIXAvlCredito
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
Method BIXNoSX() class BIXAvlCredito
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
Method BIXNoSXTable() class BIXAvlCredito 
    Local aFields   := {}  
    Local aIndexes  := {}  
    Local cRegion	:= If( AliasInDic("CC2"), "CC2", "SX5")
	 
	aAdd( aFields, {"HL0_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HL0_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento  
	aAdd( aFields, {"HL0_GRPCLI"   	, "C", 32, 0, UK} ) //Grupo de Clientes
	aAdd( aFields, {"HL0_MOEDA"   	, "C", 32, 0, UK} ) //Moeda
	aAdd( aFields, {"HL0_STCRED"   	, "C", 32, 0, UK} ) //Situação de Crédito	
	aAdd( aFields, {"HL0_CANALV"   	, "C", 32, 0, UK} ) //Canal de Vendas
	aAdd( aFields, {"HL0_MICREG"   	, "C", 32, 0, UK} ) //Microregião
	aAdd( aFields, {"HL0_REGIAO"   	, "C", 32, 0, FK, cRegion } ) //Região
	aAdd( aFields, {"HL0_REPRES"   	, "C", 32, 0, FK, "SA3"} ) //Representante
	aAdd( aFields, {"HL0_CLIENT"   	, "C", 32, 0, FK, "SA1"} ) //Cliente
	aAdd( aFields, {"HL0_CONDPG"   	, "C", 32, 0, FK, "SE4"} ) //Condição de Pagamento
	aAdd( aFields, {"HL0_TRANSP"   	, "C", 32, 0, FK, "SA4"} ) //Transportadora	
	aAdd( aFields, {"HL0_TABPCO"   	, "C", 32, 0, FK, "DA0"} ) //Tabela de Preço
	aAdd( aFields, {"HL0_REGCOM"   	, "C", 32, 0, FK, "ACY"} ) //Região Comercial

	aAdd( aFields, {"HL0_VLMCDD"   	, "N", 18, 2} ) 
	aAdd( aFields, {"HL0_VLMCDT"   	, "N", 18, 2} ) 
	aAdd( aFields, {"HL0_DTEXTR"   	, "D", 08, 0} )

	aAdd( aIndexes, {"HL0_ISTCIA", "HL0_LINPRO", "HL0_FILIAL"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAvlCredito
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   03/09/2010
/*/
//-------------------------------------------------------------------
Method BIXAvlCredito( aParameter ) class BIXAvlCredito
	::BIXProcess( aParameter,, "HL0",,,, .T. )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAvlCredito
	Local aAlias	:= {}
	Local aRegion	:= {}
	Local aMoeda   	:= BIXGetMxF(::cTabStage)
	Local cMoeda    := "" 
	Local nMoeda    := 1 
	Local cBlqCred  := ""

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------   
	aAdd( aAlias, { "SA3" , 1 , {"SA1->A1_VEND"}	, "HJC" , {"A3_COD"}  , .T. } )    // Dimensão Representante
	aAdd( aAlias, { "SE4" , 1 , {"SA1->A1_COND"}    , "HJA" , {"E4_CODIGO"}  , .T. } ) // Dimensão Condição de Pagamento
	aAdd( aAlias, { "DA0" , 1 , {"SA1->A1_TABELA"}  , "HGN" , {"DA0_CODTAB"} , .T. } ) // Dimensão Tabela de Preço
	aAdd( aAlias, { "SA4" , 1 , {"SA1->A1_TRANSP"}  , "HJ2" , {"A4_COD"}     , .T. } ) // Dimensão Transportadora
	aAdd( aAlias, { "ACY" , 1 , {"SA1->A1_GRPVEN"}  , "HGD" , {"ACY_GRPVEN"} , .T. } ) // Dimensão Região Comercial

	If ( SA1->( DBSeek( xFilial( "SA1" ) ) ) )  
		//-------------------------------------------------------------------
		// As informações do fluxo principal são  resultado de uma varredura de 
		// cada um dos itens da tabela de cadastro de clientes (SA1) da filial 
		// onde está sendo executada a extração.
		//-------------------------------------------------------------------
		While ( ! SA1->( EoF() ) .AND. SA1->A1_FILIAL == xFilial("SA1") )
			//-------------------------------------------------------------------
			// Define a regra de validação de região geográfica. 
			//------------------------------------------------------------------- 
			aRegion := BIXVldRegGeo( 'SA1', 'HL0', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			
			//-------------------------------------------------------------------
			// Valida integridade dos lookups... 
			//------------------------------------------------------------------- 
			BIXVldIntegridade( cAlias, @aAlias )
			BIXVldIntegridade( cAlias, @aRegion ) 

			For nMoeda := 1 to Len( aMoeda )
				cMoeda := aMoeda[nMoeda][1]

				(cAlias)->( DBAppend() )
				
				//-------------------------------------------------------------------
				// Grava os lookups validados... 
				//------------------------------------------------------------------- 
				BIXGravaLookUp( cAlias, aAlias ) 	
				BIXGravaLookUp( cAlias, aRegion ) 

		  		//-------------------------------------------------------------------
				// ...e os lookups sem validação. 
				//-------------------------------------------------------------------  
				(cAlias)->A1_LOJA    := SA1->A1_LOJA   
				(cAlias)->A1_COD     := SA1->A1_COD	  
				(cAlias)->HL0_MOEDA  := aMoeda[nMoeda][2]  
				(cAlias)->HL0_MICREG := BIXBEPkOrigem( { { "A1_COD", SA1->A1_REGIAO}, { "A1_LOJA", "" } }, "SA1" ) 
				(cAlias)->HL0_GRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" ) 
				(cAlias)->HL0_STCRED := if( MaAvalCred( SA1->A1_COD, SA1->A1_LOJA, 0, 1, .T., @cBlqCred ), "3", "4" )

				//-------------------------------------------------------------------
				// Grava o Valor Limite de Crédito Disponível.
				//-------------------------------------------------------------------   
				(cAlias)->HL0_VLMCDD := BIXConvValor( SA1->(A1_LC - A1_SALDUP) , SA1->A1_MOEDALC, cMoeda, ::dDataExtract )    
				
				//-------------------------------------------------------------------
				// Grava o Valor Limite Crédito.
				//------------------------------------------------------------------- 
				(cAlias)->HL0_VLMCDT := BIXConvValor( SA1->A1_LC, SA1->A1_MOEDALC, cMoeda, ::dDataExtract )
			Next nMoeda	
			
			SA1->( DBSkip() )
		EndDo
	EndIf		
Return