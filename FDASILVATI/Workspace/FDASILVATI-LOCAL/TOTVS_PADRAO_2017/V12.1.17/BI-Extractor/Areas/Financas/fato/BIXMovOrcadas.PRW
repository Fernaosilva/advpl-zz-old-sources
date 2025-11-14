#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMovOrcadas
Função de acesso direto ao método de processamento do extrator.
	
@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//-------------------------------------------------------------------
Function BIXMovOrcadas( aParam )
	BIXMovOrcadas():BIXMovOrcadas( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMovOrcadas
Representação do extrator.

@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//-------------------------------------------------------------------
Class BIXMovOrcadas from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXMovOrcadas() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
         
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//-------------------------------------------------------------------  
Method New() class BIXMovOrcadas
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXMovOrcadas
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXMovOrcadas 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HYG_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HYG_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HYG_UNDNEG"   	, "C", 32, 0, UK} )	//Unidade de Negócio
	aAdd( aFields, {"HYG_MOEDA"   	, "C", 32, 0, UK} ) //Moeda
	aAdd( aFields, {"HYG_NATFIN"   	, "C", 32, 0, FK, "SED"} ) //Natureza Financeira
	aAdd( aFields, {"HYG_CCUSTO"   	, "C", 32, 0, FK, "CTT"} ) //Centro de Custo	
	
	aAdd( aFields, {"HYG_DATA"   	, "D", 08, 0} ) 	
	aAdd( aFields, {"HYG_VALOR"   	, "N", 15, 2} ) 
	
	aAdd( aIndexes, {"HYG_ISTCIA", "HYG_LINPRO", "HYG_FILIAL"} )   
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMovOrcadas
Apresenta informações de valores monetários orçados para movimentações 
mensais.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//-------------------------------------------------------------------
method BIXMovOrcadas(aParam) class BIXMovOrcadas
	Local aParms := {}
	
	aParms := BIXBEVMonth(aParam, "", 2 )
	
	Self:BIXProcess( aParms, Nil, "HYG" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMovOrcadas    
    Local aAlias	:= {}
    Local aMoedas   := BIXGetMxF(::cTabStage)
    Local aInterval	:= BIXInterval( cDataDe, cDataAte )
   	Local nI		:= 0
   	Local nJ		:= 0
   	Local cMoeda	:= ""
	Local cAno		:= ""
	   	
   	Private cRetAlias 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd(aAlias, { "CTT", 1, {"(cRetAlias)->E7_CCUSTO"}	, "HJ5", {"CTT_CUSTO"},	.T. } ) // Dimensao Centro de Custo
	aAdd(aAlias, { "SED", 1, {"(cRetAlias)->E7_NATUREZ"}, "HYE", {"ED_CODIGO"},	.T. } ) // Dimensao Natureza Financeira	
	
	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	//-------------------------------------------------------------------
	// Realiza o processo se houver dados disponíveis 
	//-------------------------------------------------------------------  
 	While ! ( cRetAlias )->( Eof() ) 
		//-------------------------------------------------------------------
		// Valida integridade dos lookups... 
		//------------------------------------------------------------------- 
 		BIXVldIntegridade( cAlias, @aAlias )  

		For nI := 1 to Len( aInterval )
			cAno := Alltrim(Str(Year(aInterval[nI][1]))) 		

			If cAno == (cRetAlias)->E7_ANO
				For nJ := 1 to len(aMoedas)
					cMoeda := aMoedas[nJ][1]
					
			 		(cAlias)->( dbAppend() ) 
			 		
			 		//-------------------------------------------------------------------
					// Grava os lookups validados... 
					//------------------------------------------------------------------- 
			 		BIXGravaLookUp( cAlias, aAlias )
		
					//-------------------------------------------------------------------
					// Grava a moeda correspondente 
					//------------------------------------------------------------------- 	
			 		(cAlias)->HYG_MOEDA  	:= aMoedas[nJ][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
					
			   	 	//-------------------------------------------------------------------
					// Grava os campos data. 
					//------------------------------------------------------------------- 	
			 		(cAlias)->HYG_DATA 		:= aInterval[nI][1]
		
			   		//-------------------------------------------------------------------
					// Grava o valor do saldo 
					//-------------------------------------------------------------------   			
			 		(cAlias)->HYG_VALOR 	:=  BIXConvValor( RetValOrcado( aInterval[nI][1] ), (cRetAlias)->E7_MOEDA, cMoeda, aInterval[nI][1])  // Vl Orçado 
				Next
			EndIf
		Next
		( cRetAlias )->( DBSkip() ) 
	 EndDo  
	
	//-------------------------------------------------------------------
	// Fecha a área de trabalho temporária. 
	//-------------------------------------------------------------------  		  
 	If ! ( Select( cRetAlias ) == 0 )
 		( cRetAlias )->( DBCloseArea() ) 
 	EndIf
 	
 	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aAlias, 0)
	aSize(aMoedas, 0)
	aSize(aInterval, 0)
	aMoedas := Nil
	aAlias := Nil 	 	
	aInterval := Nil
return   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo principal da fato. 

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cQuery := ""
	
	cQuery := "SELECT E7_NATUREZ, E7_CCUSTO, E7_MOEDA, E7_ANO, E7_VALJAN1, E7_VALFEV1, " + ;
		"E7_VALMAR1, E7_VALABR1, E7_VALMAI1, E7_VALJUN1, E7_VALJUL1, E7_VALAGO1, " + ; 
		"E7_VALSET1, E7_VALOUT1, E7_VALNOV1, E7_VALDEZ1 " + ;
		"FROM " + RetSqlName("SE7") + " SE7 " + ;
		"WHERE E7_FILIAL = '" + xFilial("SE7") + "' " + ;
		"AND E7_ANO BETWEEN '" + Subs(cDataDe, 1, 4) + "' AND '" + Subs(cDataAte, 1, 4) + "' " + ;
		"AND D_E_L_E_T_ = ' '"

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp, .T., .F. )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} RetValOrcado
Retorna o valor orçado de acordo com a data passada

@param cData	 Data para verificação do valor orçado 

@author  Marcia Junko
@version P12 
@since   14/09/2015
/*/
//-------------------------------------------------------------------
Static Function RetValOrcado( cData ) 
	Local nValor := 0
	Local nMes	 := Month( cData )
	
	Do Case
		Case nMes == 1
			nValor := (cRetAlias)->E7_VALJAN1
		Case nMes == 2
			nValor := (cRetAlias)->E7_VALFEV1
		Case nMes == 3
			nValor := (cRetAlias)->E7_VALMAR1
		Case nMes == 4
			nValor := (cRetAlias)->E7_VALABR1
		Case nMes == 5
			nValor := (cRetAlias)->E7_VALMAI1
		Case nMes == 6
			nValor := (cRetAlias)->E7_VALJUN1
		Case nMes == 7
			nValor := (cRetAlias)->E7_VALJUL1
		Case nMes == 8
			nValor := (cRetAlias)->E7_VALAGO1
		Case nMes == 9
			nValor := (cRetAlias)->E7_VALSET1
		Case nMes == 10
			nValor := (cRetAlias)->E7_VALOUT1
		Case nMes == 11
			nValor := (cRetAlias)->E7_VALNOV1
		Case nMes == 12
			nValor := (cRetAlias)->E7_VALDEZ1
	End 
Return nValor