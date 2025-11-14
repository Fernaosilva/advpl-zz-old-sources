#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcAbertxEncerra
Extrator para a tabela fato Processos Abertos e Encerrados do Projeto Extrator TOTVS B.I.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016
/*/
//-------------------------------------------------------------------
Function BIXProcAbertxEncerra(aParam)
	BIXProcAbertxEncerra():BIXProcAbertxEncerra(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcAbertxEncerra
Classe do extrator para a tabela fato Processos Abertos e Encerrados do Projeto Extrator TOTVS B.I.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016
/*/
//-------------------------------------------------------------------
Class BIXProcAbertxEncerra from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXProcAbertxEncerra() constructor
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
Method New() class BIXProcAbertxEncerra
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
Method BIXNoSX() class BIXProcAbertxEncerra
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
Method BIXNoSXTable() class BIXProcAbertxEncerra 
	Local aFields  := {}
	Local aIndexes := {}

	aAdd( aFields, {"HYQ_EMPRES" , "C", 32, 0, UK} )        //Empresa
	aAdd( aFields, {"HYQ_ESTABL" , "C", 32, 0, UK} )        //Estabelecimento
	aAdd( aFields, {"HYQ_UNDNEG" , "C", 32, 0, UK} )        //Unidade de Negócio
	aAdd( aFields, {"HYQ_ASSUNT" , "C", 32, 0, FK, "NYB"} ) //Assunto Jurídico
	aAdd( aFields, {"HYQ_COMARC" , "C", 32, 0, FK, "NQ6"} ) //Comarca
	aAdd( aFields, {"HYQ_CREDEN" , "C", 32, 0, FK, "SA2"} ) //Credenciado
	aAdd( aFields, {"HYQ_AREAJU" , "C", 32, 0, FK, "NRB"} ) //Área Jurídica
	aAdd( aFields, {"HYQ_CLIENT" , "C", 32, 0, FK, "SA1"} ) //Cliente
	aAdd( aFields, {"HYQ_MOTIVO" , "C", 32, 0, FK, "NQI"} ) //Motivo de Encerramento
		
	aAdd( aFields, {"HYQ_DATA" 	 , "D", 08, 0} )
	aAdd( aFields, {"HYQ_QTDABE" , "N", 04, 0} )
	aAdd( aFields, {"HYQ_QTDENC" , "N", 04, 0} )
	
	aAdd( aIndexes, {"HYQ_ISTCIA", "HYQ_LINPRO", "HYQ_FILIAL"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProcAbertxEncerra
Construtor do extrator para a tabela fato Processos Abertos e Encerrados do Projeto Extrator TOTVS B.I.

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
method BIXProcAbertxEncerra(aParam) class BIXProcAbertxEncerra
	Self:BIXProcess( BIXBEVMonth( aParam, "HYQ", 2 ), Nil, "HYQ" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXProcAbertxEncerra
	Local aAlias    := {}
	Local aInterval	:= BIXInterval( cDataDe, cDataAte, .T. )
	Local nInterval	:= 0  

	Private cTemp  := GetNextAlias()

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "NYB" , 1 , {"(cTemp)->NSZ_TIPOAS" }                       , "HYO", {"NYB_COD"}          , .T. } ) // Dimensão Assunto Jurídico
	aAdd( aAlias, { "NQ6" , 1 , {"(cTemp)->NUQ_CCOMAR" }                       , "HYH", {"NQ6_COD"}          , .T. } ) // Dimensão Comarca 
	aAdd( aAlias, { "NQI" , 1 , {"(cTemp)->NSZ_CMOENC" }                       , "HYK", {"NQI_COD"}          , .T. } ) // Dimensão Motivo de Encerramento
	aAdd( aAlias, { "NRB" , 1 , {"(cTemp)->NSZ_CAREAJ" }                       , "HYJ", {"NRB_COD"}          , .T. } ) // Dimensão Área Jurídica
	aAdd( aAlias, { "SA1" , 1 , {"(cTemp)->NSZ_CCLIEN","(cTemp)->NSZ_LCLIEN" } , "HJ7", {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	aAdd( aAlias, { "SA2" , 1 , {"(cTemp)->CORRES"    ,"(cTemp)->LOJA"       } , "HKJ", {"A2_COD","A2_LOJA"} , .T. } ) // Dimensão Credenciado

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
			(cAlias)->HYQ_DATA   := SToD( aInterval[nInterval][2] )
				
			//-------------------------------------------------------------------
			// Grava a Quantidade de Entregas. 
			//-------------------------------------------------------------------   			
			(cAlias)->HYQ_QTDABE   := ( cTemp )->ABERTOS
			(cAlias)->HYQ_QTDENC   := ( cTemp )->FECHADOS
	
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
Retorna a quantidade de processos abertos e encerrados no mês atual 
por tipo de assunto jurídico, comarca e credenciado.

@param cDataDe, caracter, Data inicial de extração. 
@param cDataAte, caracter, Data final de extração. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   01/06/2016  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cQuery := ""  

	cQuery += " SELECT "
	cQuery += " 	NSZ.NSZ_TIPOAS NSZ_TIPOAS, "
	cQuery += " 	NSZ.NSZ_CCLIEN NSZ_CCLIEN, "
	cQuery += " 	NSZ.NSZ_LCLIEN NSZ_LCLIEN, "
	cQuery += " 	NSZ.NSZ_CAREAJ NSZ_CAREAJ, "
	cQuery += " 	NSZ.NSZ_CMOENC NSZ_CMOENC, "
	cQuery += " 	NUQ.NUQ_CCOMAR NUQ_CCOMAR, "
	cQuery += " 	COALESCE( NUQ.NUQ_CCORRE, NSZ.NSZ_CCORRE ) CORRES, "
	cQuery += " 	COALESCE( NUQ.NUQ_LCORRE, NSZ.NSZ_LCORRE ) LOJA, "
	cQuery += " 	COUNT( ABERTOS.NSZ_COD ) ABERTOS, "
	cQuery += " 	COUNT( FECHADOS.NSZ_COD ) FECHADOS "
	cQuery += " FROM " + RetSQLName("NSZ") + " NSZ "
	cQuery += " LEFT JOIN ( "
	cQuery += " 	SELECT " 
	cQuery += " 		NSZA.NSZ_COD "
	cQuery += " 	FROM " + RetSQLName("NSZ") + " NSZA "
	cQuery += " 	WHERE " 
	cQuery += " 		NSZA.NSZ_DTINCL between '" + cDataDe + "' and '" + cDataAte + "' AND "
	cQuery += " 		NSZA.NSZ_FILIAL = '" + xFilial("NSZ") + "' AND "
	cQuery += " 		NSZA.D_E_L_E_T_ = ' ' " 
	cQuery += " ) ABERTOS " 
	cQuery += "	ON ( NSZ.NSZ_COD = ABERTOS.NSZ_COD ) "
	cQuery += " LEFT JOIN ( "
	cQuery += " 	SELECT "
	cQuery += " 		NSZF.NSZ_COD "
	cQuery += " 	FROM " + RetSQLName("NSZ") + " NSZF "
	cQuery += " 	WHERE "
	cQuery += " 		NSZF.NSZ_DTENCE between '" + cDataDe + "' and '" + cDataAte + "' AND "
	cQuery += " 		NSZF.NSZ_SITUAC = '2' AND "
	cQuery += " 		NSZF.NSZ_FILIAL = '" + xFilial("NSZ") + "' AND "
	cQuery += "			 NSZF.D_E_L_E_T_ = ' ' "
	cQuery += " ) FECHADOS " 
	cQuery += " ON ( NSZ.NSZ_COD = FECHADOS.NSZ_COD ) "
	cQuery += " INNER JOIN " + RetSQLName("NUQ") + " NUQ ON ( "
	cQuery += " 	NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND "
	cQuery += " 	NUQ.NUQ_INSATU = '1' AND "
	cQuery += " 	NUQ.D_E_L_E_T_ = ' ' AND "
	cQuery += " 	NUQ.NUQ_FILIAL = '" + xFilial("NUQ") + "' ) "
	cQuery += " WHERE "
	cQuery += "	 	NSZ.NSZ_FILIAL = '" + xFilial("NSZ") + "' AND "
	cQuery += " 	NSZ.D_E_L_E_T_ = ' ' AND "
	cQuery += " 	COALESCE( FECHADOS.NSZ_COD, ABERTOS.NSZ_COD, '-') <> '-' "
	cQuery += " GROUP BY "
	cQuery += " 	NSZ.NSZ_TIPOAS, "
	cQuery += " 	NSZ.NSZ_CCLIEN, "
	cQuery += " 	NSZ.NSZ_LCLIEN, "
	cQuery += " 	NSZ.NSZ_CAREAJ, "
	cQuery += " 	NUQ.NUQ_CCOMAR, "
	cQuery += " 	COALESCE( NUQ.NUQ_CCORRE, NSZ.NSZ_CCORRE ), "
	cQuery += " 	COALESCE( NUQ.NUQ_LCORRE, NSZ.NSZ_LCORRE ), "
	cQuery += " 	NSZ.NSZ_CMOENC "

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )  
	
	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp, .T., .F. )  
Return Nil