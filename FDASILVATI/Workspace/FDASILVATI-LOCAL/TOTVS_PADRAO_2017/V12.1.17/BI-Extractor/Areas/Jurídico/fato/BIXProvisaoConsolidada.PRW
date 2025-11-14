#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProvisaoConsolidada
Extrator para a tabela fato Provisão Consolidada do Projeto Extrator TOTVS B.I.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016
/*/
//-------------------------------------------------------------------
Function BIXProvisaoConsolidada(aParam)
	BIXProvisaoConsolidada():BIXProvisaoConsolidada(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProvisaoConsolidada
Classe do extrator para a tabela fato Provisão Consolidada do Projeto Extrator TOTVS B.I.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016
/*/
//-------------------------------------------------------------------
Class BIXProvisaoConsolidada from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXProvisaoConsolidada() constructor
	Method BIXAdvPL()
	Method BIXNoSXTable()
	Method BIXNoSX()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Jorge Luis Branco Martins Junior
@since   01/06/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXProvisaoConsolidada
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX, Identifica se a tabela é criada via código. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXProvisaoConsolidada
Return .T. 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct, Estrutura de campos e índices da tabela. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXProvisaoConsolidada 
	Local aFields  := {}
	Local aIndexes := {}

	aAdd( aFields, {"HYT_EMPRES" , "C", 32, 0, UK} )        //Empresa
	aAdd( aFields, {"HYT_ESTABL" , "C", 32, 0, UK} )        //Estabelecimento
	aAdd( aFields, {"HYT_UNDNEG" , "C", 32, 0, UK} )        //Unidade de Negócio
	aAdd( aFields, {"HYT_ASSUNT" , "C", 32, 0, FK, "NYB"} ) //Assunto Jurídico
	aAdd( aFields, {"HYT_COMARC" , "C", 32, 0, FK, "NQ6"} ) //Comarca
	aAdd( aFields, {"HYT_CREDEN" , "C", 32, 0, FK, "SA2"} ) //Credenciado
	aAdd( aFields, {"HYT_PROGNO" , "C", 32, 0, FK, "NQ7"} ) //Prognóstico
	aAdd( aFields, {"HYT_MOEDA"  , "C", 32, 0, UK} ) 		//Moeda
	
	aAdd( aFields, {"HYT_DATA" 	 , "D", 08, 0} )
	aAdd( aFields, {"HYT_VLPROV" , "N", 18, 4} )
	aAdd( aFields, {"HYT_VLDESP" , "N", 18, 4} )
	
	aAdd( aIndexes, {"HYT_ISTCIA", "HYT_LINPRO", "HYT_FILIAL"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProvisaoConsolidada
Construtor do extrator para a tabela fato Provisão Consolidada do Projeto Extrator TOTVS B.I.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016

@param aParam, array, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXProvisaoConsolidada(aParam) class BIXProvisaoConsolidada
	Self:BIXProcess( BIXBEVMonth( aParam, "HYT", 2 ), Nil, "HYT" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter, Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.    

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXProvisaoConsolidada
	Local aAlias   	:= {} 
    Local aMoeda   	:= BIXGetMxF( ::cTabStage ) 
    Local cMoeda	:= "" 
    Local nMoeda	:= 1  
	Local aInterval	:= BIXInterval( cDataDe, cDataAte, .T. )
	Local nInterval	:= 0  
	
	Private cTemp  := GetNextAlias()

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "NYB" , 1 , {"(cTemp)->NSZ_TIPOAS" }  , "HYO", {"NYB_COD"}   , .T. } ) // Dimensão Assunto Jurídico
	aAdd( aAlias, { "NQ6" , 1 , {"(cTemp)->NUQ_CCOMAR" }  , "HYH", {"NQ6_COD"}   , .T. } ) // Dimensão Comarca 
	aAdd( aAlias, { "NQ7" , 1 , {"(cTemp)->NSZ_CPROGN" }  , "HYI", {"NQ7_COD"}   , .T. } ) // Dimensão Prognóstico
	aAdd( aAlias, { "SA2" , 1 , {"(cTemp)->CORRES","(cTemp)->LOJA"} , "HKJ", {"A2_COD","A2_LOJA"} , .T. } ) // Dimensão Credenciado

	For nInterval := 1 To Len( aInterval ) 	
		//-------------------------------------------------------------------
		// Cria a área de trabalho temporária para cada período informado 
		//-------------------------------------------------------------------
		BIXMainFlow( cTemp, aInterval[nInterval][1], aInterval[nInterval][2] )
	
		//-------------------------------------------------------------------
		// Itera por todos os registros do fluxo principal. 
		//-------------------------------------------------------------------  
	 	While ! ( cTemp )->( Eof() ) 
	 		For nMoeda := 1 To Len( aMoeda ) 
	  			cMoeda 	:= aMoeda[nMoeda][1]   	
		 		
		 		(cAlias)->( dbAppend() ) 
		 		
				//-------------------------------------------------------------------
				// Valida integridade dos lookups... 
				//------------------------------------------------------------------- 
		 		BIXVldIntegridade( cAlias, @aAlias )
		
				//-------------------------------------------------------------------
				// Grava os lookups validados... 
				//------------------------------------------------------------------- 
				BIXGravaLookUp( cAlias, aAlias )   
	
				//-------------------------------------------------------------------
				// Grava o último dia do período
				//-------------------------------------------------------------------   			
				(cAlias)->HYT_DATA   := SToD( aInterval[nInterval][2] )
			  	
			  	//-------------------------------------------------------------------
				// ...e os lookups sem validação. 
				//------------------------------------------------------------------- 	
				(cAlias)->HYT_MOEDA  	:= aMoeda[nMoeda][2]
		
				//-------------------------------------------------------------------
				// Grava a Quantidade de Entregas. 
				//-------------------------------------------------------------------
				(cAlias)->HYT_VLPROV   := ( cTemp )->PROVISAO
				(cAlias)->HYT_VLDESP   := ( cTemp )->DESPESA
			Next nMoeda 
				 
	 		( cTemp )->( DBSkip() ) 
	 	EndDo 
	
		//-------------------------------------------------------------------
		// Fecha a área de trabalho temporária. 
		//-------------------------------------------------------------------  		  
	 	If ! ( Select( cTemp ) == 0 )
	 		( cTemp )->( DBCloseArea() ) 
	 	EndIf
	 Next 	
return   

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Retorna moeda e o valor de provisão dos assuntos jurídicos em aberto 
do mês atual por tipo assunto jurídico, comarca, prognóstico 
e credenciado. 

@param cTemp, caracter, alias temporário. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte  )
	Local cQuery := ""  
	
	cQuery += " SELECT "
	cQuery += " 	SUM( NSZ.NSZ_VLPROV ) PROVISAO, "
	cQuery += "     SUM( NT3.NT3_VALOR )   DESPESA, "
	cQuery += " 	NSZ.NSZ_TIPOAS NSZ_TIPOAS, "
	cQuery += " 	NSZ.NSZ_CPROGN NSZ_CPROGN, "
	cQuery += " 	NUQ.NUQ_CCOMAR NUQ_CCOMAR, "
	cQuery += " 	NSZ.NSZ_CMOPRO NSZ_CMOPRO, "
	cQuery += " 	COALESCE( NUQ.NUQ_CCORRE, NSZ.NSZ_CCORRE ) CORRES, "
	cQuery += " 	COALESCE( NUQ.NUQ_LCORRE, NSZ.NSZ_LCORRE ) LOJA "
	cQuery += " FROM " + RetSQLName("NSZ") + " NSZ "
	cQuery += " INNER JOIN " + RetSQLName("NUQ") + " NUQ ON ( "
	cQuery += " 	NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND "
	cQuery += "	 	NUQ.NUQ_INSATU = '1' AND "
	cQuery += " 	NUQ.D_E_L_E_T_ = ' ' AND "
	cQuery += " 	NUQ.NUQ_FILIAL = '" + xFilial("NUQ") + "' ) "
	cQuery += " LEFT JOIN " + RetSQLName("NT3") + " NT3 ON ( "
	cQuery += " 	NT3.NT3_CAJURI = NSZ.NSZ_COD AND "
	cQuery += " 	NT3.D_E_L_E_T_ = ' ' AND "
	cQuery += " 	NT3.NT3_FILIAL = '" + xFilial("NT3") + "' ) "
	cQuery += " WHERE " 
	cQuery += " 	NSZ.NSZ_FILIAL = '" + xFilial("NSZ") + "' AND "
	cQuery += " ((NSZ.NSZ_DTINCL BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' AND NSZ.NSZ_SITUAC = '1') OR "	
	cQuery += "  (NSZ.NSZ_DTENCE BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' AND NSZ.NSZ_SITUAC = '2')) AND "
	cQuery += " 	NSZ.D_E_L_E_T_ = ' ' "
	cQuery += " GROUP BY "
	cQuery += " 	NSZ.NSZ_TIPOAS, "
	cQuery += " 	NSZ.NSZ_CPROGN, "
	cQuery += " 	NUQ.NUQ_CCOMAR, "
	cQuery += " 	COALESCE( NUQ.NUQ_CCORRE, NSZ.NSZ_CCORRE ), "
	cQuery += " 	COALESCE( NUQ.NUQ_LCORRE, NSZ.NSZ_LCORRE ), "
	cQuery += " 	NSZ.NSZ_CMOPRO "
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )
	

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp, .T., .F. )  
Return Nil