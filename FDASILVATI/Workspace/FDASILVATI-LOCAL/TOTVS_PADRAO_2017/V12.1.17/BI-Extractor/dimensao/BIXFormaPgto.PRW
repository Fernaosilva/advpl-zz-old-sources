#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXFORMAPGTO.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFormaPgto
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//-------------------------------------------------------------------
Function BIXFormaPgto( aParam )
	BIXFormaPgto():BIXFormaPgto( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFormaPgto
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//-------------------------------------------------------------------
Class BIXFormaPgto from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXFormaPgto() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
          
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXFormaPgto
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFormaPgto
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFormaPgto
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFormaPgto
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFormaPgto 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HS9_FORPAG"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HS9_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HS9_DESC"    	, "C", 20, 0} ) 
	
	aAdd( aIndexes, {"HS9_FORPAG"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFormaPgto
Visualiza as informações por código e descrição da forma de pagamento. 
A forma de pagamento é o meio oferecido ao cliente para que efetue o 
pagamento de suas compras. Exemplo: Cartão de Crédito, Dinheiro, etc.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
method BIXFormaPgto(aParam) class BIXFormaPgto
	Self:BIXProcess( aParam, Nil, "HS9" )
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
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFormaPgto
	Local aForma 	:= {}
	Local nForma	:= 1  
	
	aAdd( aForma, {"CC", STR0001} ) //"Cartão de Crédito"				    
	aAdd( aForma, {"VA", STR0002} )	//"Vales"
	aAdd( aForma, {"CO", STR0003} ) //"Convênio"	
	aAdd( aForma, {"FI", STR0004} ) //"Financiado"	
	aAdd( aForma, {"CD", STR0005} ) //"Cartão de Débito"
	aAdd( aForma, {"CH", STR0006} ) //"Cheque"	
	aAdd( aForma, {"CR", STR0007} ) //"Crédito"	
	aAdd( aForma, {"R$", STR0008} ) //"Dinheiro"		
	aAdd( aForma, {"FID", STR0009} ) //"Cartão Fidelidade"	
			
	For nForma := 1 To Len( aForma )
 		(cAlias)->( dbAppend() )

		(cAlias)->HS9_FORPAG 	:= aForma[nForma][1]
		(cAlias)->HS9_CODIGO 	:= aForma[nForma][1]
		(cAlias)->HS9_DESC 		:= aForma[nForma][2]	
	Next nTipo 	
return