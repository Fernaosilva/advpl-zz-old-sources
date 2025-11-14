#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSaldosBan
Função de acesso direto ao método de processamento do extrator.
	
@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------
Function BIXSaldosBan( aParam )
	BIXSaldosBan():BIXSaldosBan( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSaldosBan
Representação do extrator.

@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------
Class BIXSaldosBan from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXSaldosBan() CONSTRUCTOR
	Method BIXAdvPL() 
EndClass
         
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------  
Method New() class BIXSaldosBan
Return Self   

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSaldosBan
Apresenta informações relacionadas aos valores monetários armazenados 
em banco.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------
method BIXSaldosBan(aParam) class BIXSaldosBan
	Local aFKs := {}

	aAdd( aFKs, {"HYF_BCO"	, "SA6"} )
	
	Self:BIXProcess( aParam, aFKs, "HYF" )	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSaldosBan    
    Local aAlias	:= {}
    Local aMoedas   := BIXGetMoeFato(::cTabStage)
   	Local nI		:= 0
   	Local cMoeda	:= ""
   	
   	Private cRetAlias 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd(aAlias, { "SA6" , 1 , {"(cRetAlias)->E8_BANCO", "(cRetAlias)->E8_AGENCIA", "(cRetAlias)->E8_CONTA"} , ID_MSGPORTD , {"A6_COD", "A6_AGENCIA", "A6_NUMCON"} , .T. } ) // Dimensão Banco 
	
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! ( cRetAlias )->( Eof() ) 
		//-------------------------------------------------------------------
		// Valida integridade dos lookups... 
		//------------------------------------------------------------------- 
 		BIXVldIntegridade( cAlias, @aAlias )  

		For nI := 1 to len(aMoedas)
			cMoeda := aMoedas[nI]
			
	 		(cAlias)->( dbAppend() ) 
	 		
	 		//-------------------------------------------------------------------
			// Grava os lookups validados... 
			//------------------------------------------------------------------- 
	 		BIXGravaLookUp( cAlias, aAlias )

			//-------------------------------------------------------------------
			// Grava a moeda correspondente 
			//------------------------------------------------------------------- 	
	 		(cAlias)->HYF_MOEDA  	:= cMoeda // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
			
	   	 	//-------------------------------------------------------------------
			// Grava os campos data. 
			//------------------------------------------------------------------- 	
	 		(cAlias)->HYF_DATA 		:= (cRetAlias)->E8_DTSALAT

	   		//-------------------------------------------------------------------
			// Grava o valor do saldo 
			//-------------------------------------------------------------------   			
	 		(cAlias)->HYF_VALOR 	:=  BIXConvMoeda( (cRetAlias)->E8_SALATUA, (cRetAlias)->E8_MOEDA , cMoeda, (cRetAlias)->E8_DTSALAT)  // Vl do Saldo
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
	aSize(aMoedas, 0)
	aSize(aAlias, 0)
	aMoedas := Nil
	aAlias := Nil 	 	
	
return   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo principal da fato.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cQuery		:= ""
	
	cQuery := "SELECT E8_MOEDA, E8_BANCO, E8_AGENCIA, E8_CONTA, E8_DTSALAT, E8_SALATUA " + ;
		"FROM " + RetSqlName("SE8") + " SE8 " + ; 
		"WHERE E8_FILIAL = '" + xFilial("SE8") + "' " + ; 
		"AND SE8.R_E_C_N_O_ IN ( " + ;
			"SELECT MAX(R_E_C_N_O_) FROM " + RetSqlName("SE8") + " SE8B " + ; 
			"WHERE SE8B.E8_FILIAL  = SE8.E8_FILIAL " + ; 
			"AND SE8B.E8_BANCO  = SE8.E8_BANCO " + ;
			"AND SE8B.E8_AGENCIA = SE8.E8_AGENCIA " + ;
			"AND SE8B.E8_CONTA = SE8.E8_CONTA " + ;
			"AND SE8B.E8_DTSALAT <= '" + cDataDe + "' " + ; 
			"AND SE8B.D_E_L_E_T_ = ' ') " + ;		
		"AND SE8.D_E_L_E_T_ = ' '" 
	 
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cTemp, .T., .F. )

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cTemp, "E8_DTSALAT", "D", 8, 0 )     
Return Nil
