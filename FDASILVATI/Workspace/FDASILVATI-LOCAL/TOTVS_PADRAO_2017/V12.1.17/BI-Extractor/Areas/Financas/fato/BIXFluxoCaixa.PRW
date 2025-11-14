#INCLUDE "BIXDEFS.CH"


#DEFINE RECEIVE  	"R"

#DEFINE PLANNED  	"2"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFluxoCaixa
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   08/04/2016
/*/
//-------------------------------------------------------------------
Function BIXFluxoCaixa( aParameter )
	BIXFluxoCaixa():BIXFluxoCaixa( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFluxoCaixa
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016
/*/
//-------------------------------------------------------------------
Class BIXFluxoCaixa from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFluxoCaixa() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
         
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   08/04/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXFluxoCaixa
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFluxoCaixa
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFluxoCaixa 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	 
	aAdd( aFields, {"HYY_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HYY_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HYY_UNDNEG"   	, "C", 32, 0, UK} ) //Unidade de Negócio  
	aAdd( aFields, {"HYY_MOEDA"   	, "C", 32, 0, UK} ) //Moeda
	aAdd( aFields, {"HYY_ORIGEM"    , "C", 32, 0, UK} ) //Origem
	aAdd( aFields, {"HYY_TPCART"   	, "C", 32, 0, UK} ) //Tipo de Carteira
	aAdd( aFields, {"HYY_NATFIN"    , "C", 32, 0, FK, "SED"} ) //Natureza Financeira
	aAdd( aFields, {"HYY_CCUSTO"   	, "C", 32, 0, FK, "CTT"} ) //Tipo Operação

	aAdd( aFields, {"HYY_DATA"   	, "D", 08, 0} ) 	
	aAdd( aFields, {"HYY_VLPREV"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HYY_VLREAL"   	, "N", 18, 4} ) 
	
	aAdd( aIndexes, {"HYY_ISTCIA", "HYY_LINPRO", "HYY_FILIAL"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFluxoCaixa
Apresenta informações relacionadas a performance de viagem. 
A performance de entrega é calculada utilizando a data estimada 
para entrega e a data real de entrega.

@param aParameter	Parâmetros para execução do extrator, onde: 
					aParameter[1] -> Empresa
					aParameter[2] -> Filial
					aParameter[3] -> Período Inicial
					aParameter[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   08/04/2016  
/*/
//-------------------------------------------------------------------
Method BIXFluxoCaixa(aParameter) class BIXFluxoCaixa
	Self:BIXProcess( BIXBEVMonth( aParameter, "HYY", 2 ), Nil, "HYY" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFluxoCaixa    
    Local aAlias		:= {} 
    Local aMoeda    	:= BIXGetMxF( ::cTabStage )  
    Local cMoeda		:= "" 
    Local nMoeda		:= 1  
   	Private cTemp 		:= GetNextAlias()

	Default aStruct 	:= {}    	
	Default cAlias		:= "" 
	Default cDataDe		:= "" 
	Default cDataAte 	:= "" 

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "SED", 1, { "(cTemp)->FIV_NATUR" }, "HYE", {"ED_CODIGO"}, .T. } ) //Natureza Financeira	
	
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! ( cTemp )->( Eof() ) 
 	 	For nMoeda := 1 To Len( aMoeda ) 
  			cMoeda := aMoeda[nMoeda][1]   
  			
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
	 		// ...e os lookups sem validação. 
			//-------------------------------------------------------------------  
			(cAlias)->HYY_MOEDA		:= aMoeda[nMoeda][2]
			(cAlias)->HYY_TPCART	:= If ( ( cTemp )->FIV_TPSALD == PLANNED, "P", "R" ) 
			(cAlias)->HYY_ORIGEM	:= If ( ( cTemp )->FIV_CARTEI == RECEIVE , "1", "2" )
			(cAlias)->HYY_DATA 		:= ( cTemp )->FIV_DATA
	   		
	   		//-------------------------------------------------------------------
			// Grava o Valor Previsto e Realizado. 
			//-------------------------------------------------------------------   								
			If ( ( cTemp )->FIV_TPSALD == PLANNED )
				(cAlias)->HYY_VLPREV := BIXConvValor( (cTemp)->FIV_VALOR, 1, cMoeda, ( cTemp )->FIV_DATA )  
			Else	
				(cAlias)->HYY_VLREAL := BIXConvValor( (cTemp)->FIV_VALOR, 1, cMoeda, ( cTemp )->FIV_DATA )
			EndIf
     	Next nMoeda 
     	
 		( cTemp )->( DBSkip() ) 
 	EndDo 
         
  	//-------------------------------------------------------------------
	// Fecha a área de trabalho temporária. 
	//-------------------------------------------------------------------  		  
 	If ! ( Select( cTemp ) == 0 )
 		( cTemp )->( DBCloseArea() ) 
 	EndIf 	
return   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros que estejam 
dentro do período de extração¹ e cujo tipo de carteira (FIV_CARTEI) seja P ou R.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cFlow 		:= ""  
	
	Default cTemp		:= "" 
	Default cDataDe		:= "" 
	Default cDataAte 	:= "" 
	
		cFlow += " SELECT" 
		cFlow += " 		FIV.FIV_FILIAL,"
		cFlow += " 		FIV.FIV_NATUR,"
		cFlow += " 		FIV.FIV_MOEDA,"
		cFlow += " 		FIV.FIV_TPSALD,"
		cFlow += " 		FIV.FIV_CARTEI,"
		cFlow += " 		FIV.FIV_DATA,"
		cFlow += " 		SUM( FIV.FIV_VALOR ) FIV_VALOR
		cFlow += " FROM " + RetSQLName("FIV") + " FIV"
		cFlow += " WHERE 
		cFlow += "		FIV.FIV_FILIAL = '" + xFilial("FIV") + "'"
		cFlow += "	   	AND"                   
		cFlow += "		FIV.FIV_DATA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'"              
		cFlow += "		AND" 
		cFlow += " 		( FIV.FIV_TPSALD = '2' OR FIV.FIV_TPSALD = '3' )
		cFlow += "		AND" 
		cFlow += "	   	FIV.D_E_L_E_T_ = ' '" 
		cFlow += " GROUP BY " 
		cFlow += " 		FIV.FIV_FILIAL,"
		cFlow += " 		FIV.FIV_NATUR,"
		cFlow += " 		FIV.FIV_MOEDA,"
		cFlow += " 		FIV.FIV_TPSALD,"
		cFlow += " 		FIV.FIV_CARTEI,"
		cFlow += " 		FIV.FIV_DATA"  	 	 
	
		//-------------------------------------------------------------------
		// Transforma a query em ANSI. 
		//-------------------------------------------------------------------  	
		cFlow := ChangeQuery( cFlow )  
	
		//-------------------------------------------------------------------
		// Abre a área de trabalho temporária. 
		//-------------------------------------------------------------------  	
		DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. )
	
		//-------------------------------------------------------------------
		// Converte os campos do tipo data. 
		//-------------------------------------------------------------------  	
		TCSetField( cTemp, "FIV_DATA", "D", 8, 0 ) 	
Return Nil
