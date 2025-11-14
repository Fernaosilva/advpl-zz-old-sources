#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcXPedido
Extrator para a tabela fato Análise Processo x Pedidos do Projeto Extrator TOTVS B.I.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016
/*/
//-------------------------------------------------------------------
Function BIXProcXPedido(aParam)
	BIXProcXPedido():BIXProcXPedido(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcXPedido
Classe do extrator para a tabela fato Análise Processo x Pedidos do Projeto Extrator TOTVS B.I.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016
/*/
//-------------------------------------------------------------------
Class BIXProcXPedido from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXProcXPedido() constructor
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
Method New() class BIXProcXPedido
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
Method BIXNoSX() class BIXProcXPedido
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
Method BIXNoSXTable() class BIXProcXPedido 
	Local aFields  := {}
	Local aIndexes := {}

	aAdd( aFields, {"HYS_EMPRES" , "C", 32, 0, UK} )        //Empresa
	aAdd( aFields, {"HYS_ESTABL" , "C", 32, 0, UK} )        //Estabelecimento
	aAdd( aFields, {"HYS_UNDNEG" , "C", 32, 0, UK} )        //Unidade de Negócio
	aAdd( aFields, {"HYS_ASSUNT" , "C", 32, 0, FK, "NYB"} ) //Assunto Jurídico
	aAdd( aFields, {"HYS_AREAJU" , "C", 32, 0, FK, "NRB"} ) //Área Jurídica
	aAdd( aFields, {"HYS_COMARC" , "C", 32, 0, FK, "NQ6"} ) //Comarca
	aAdd( aFields, {"HYS_CREDEN" , "C", 32, 0, FK, "SA2"} ) //Credenciado
	aAdd( aFields, {"HYS_PEDJUR" , "C", 32, 0, FK, "NSP"} ) //Pedido Jurídico
	
	aAdd( aFields, {"HYS_DATA"   , "D", 08, 0} )
	aAdd( aFields, {"HYS_QTDPPE" , "N", 04, 0} )
	
	aAdd( aFields, {"HYS_VLPPE"  , "N", 18, 4} )
	
	aAdd( aIndexes, {"HYS_ISTCIA", "HYS_LINPRO", "HYS_FILIAL"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcXPedido
Construtor do extrator para a tabela fato Análise Processo x Pedidos do Projeto Extrator TOTVS B.I.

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
method BIXProcXPedido(aParam) class BIXProcXPedido
	Self:BIXProcess( BIXBEVMonth( aParam, "HYS", 2 ), Nil, "HYS" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter, Data inicial de extração. 
@param cDataAte, caracter, Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.    

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXProcXPedido
	Local aAlias   := {} 
	Local aInterval	:= BIXInterval( cDataDe, cDataAte, .T. )
	Local nInterval	:= 0  

	Private cTemp  := GetNextAlias()

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "NYB" , 1 , {"(cTemp)->NSZ_TIPOAS" }  , "HYO", {"NYB_COD"} , .T. } ) // Dimensão Assunto Jurídico
	aAdd( aAlias, { "NRB" , 1 , {"(cTemp)->NSZ_CAREAJ" }  , "HYJ", {"NRB_COD"} , .T. } ) // Dimensão Área Jurídica
	aAdd( aAlias, { "NQ6" , 1 , {"(cTemp)->NUQ_CCOMAR" }  , "HYH", {"NQ6_COD"} , .T. } ) // Dimensão Comarca 
	aAdd( aAlias, { "NSP" , 1 , {"(cTemp)->NSY_CPEVLR" }  , "HYL", {"NSP_COD"} , .T. } ) // Dimensão Pedidos Jurídico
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
			(cAlias)->HYS_DATA   := SToD( aInterval[nInterval][2] )
	
			//-------------------------------------------------------------------
			// Grava a Quantidade de Entregas. 
			//-------------------------------------------------------------------
			(cAlias)->HYS_QTDPPE   := ( cTemp )->PEDIDOS
			(cAlias)->HYS_VLPPE    := ( cTemp )->VLRPEDIDO 
	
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
No fluxo principal serão considerados todos os registros da tabela DT6 
(Documento de Transporte), da filial corrente, cujo conteúdo do campo 
DT6_SERTMS (Serviço de Transporte) seja igual a 3 (Entrega). 

@param cDataDe, caracter, Data inicial de extração. 
@param cDataAte, caracter, Data final de extração. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cQuery 	:= ""  

	cQuery += " SELECT "
	cQuery += " 	COUNT( NSY.NSY_COD ) PEDIDOS, "
	cQuery += " 	NSY.NSY_CPEVLR NSY_CPEVLR, "
	cQuery += " 	SUM( NSY.NSY_PEVLR ) VLRPEDIDO, "
	cQuery += " 	NSZ.NSZ_TIPOAS NSZ_TIPOAS, "
	cQuery += " 	NSZ.NSZ_CAREAJ NSZ_CAREAJ,"
	cQuery += " 	NUQ.NUQ_CCOMAR NUQ_CCOMAR, "
	cQuery += " 	COALESCE( NUQ.NUQ_CCORRE, NSZ.NSZ_CCORRE ) CORRES, "
	cQuery += " 	COALESCE( NUQ.NUQ_LCORRE, NSZ.NSZ_LCORRE ) LOJA "
	cQuery += " FROM " + RetSQLName("NSY") + " NSY "
	cQuery += " INNER JOIN " + RetSQLName("NSZ") + " NSZ ON ( "
	cQuery += " 	NSZ.NSZ_COD = NSY.NSY_CAJURI AND "
	cQuery += " 	NSZ.NSZ_FILIAL = '" + xFilial("NSZ") + "' AND "
	cQuery += " 	NSZ.D_E_L_E_T_ = ' ' ) "
	cQuery += " INNER JOIN " + RetSQLName("NUQ") + " NUQ ON ( "
	cQuery += " 	NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND "
	cQuery += " 	NUQ.NUQ_INSATU = '1' AND "
	cQuery += " 	NUQ.D_E_L_E_T_ = ' ' AND "
	cQuery += " 	NUQ.NUQ_FILIAL = '" + xFilial("NUQ") + "' ) "
	cQuery += " WHERE "
	cQuery += " 	NSY.NSY_FILIAL = '" + xFilial("NSY") + "' AND "
	cQuery += " ((NSZ.NSZ_DTINCL BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' AND NSZ.NSZ_SITUAC = '1') OR "	
	cQuery += "  (NSZ.NSZ_DTENCE BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' AND NSZ.NSZ_SITUAC = '2')) AND "
	cQuery += " 	NSY.D_E_L_E_T_ = ' ' " 
	cQuery += " GROUP BY "
	cQuery += "	 	NSY.NSY_CPEVLR, "
	cQuery += " 	NSZ.NSZ_TIPOAS, "
	cQuery += " 	NSZ.NSZ_CAREAJ, "
	cQuery += " 	NUQ.NUQ_CCOMAR, "
	cQuery += " 	COALESCE( NUQ.NUQ_CCORRE, NSZ.NSZ_CCORRE ), "
	cQuery += " 	COALESCE( NUQ.NUQ_LCORRE, NSZ.NSZ_LCORRE ) "		

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp, .T., .F. )  
Return Nil