#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFilialOrigem
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXFilialOrigem( aParam )
	BIXFilialOrigem():BIXFilialOrigem( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFilialOrigem
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXFilialOrigem from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFilialOrigem() CONSTRUCTOR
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
Method New() class BIXFilialOrigem
Return Self      
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFilialOrigem
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFilialOrigem
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFilialOrigem
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFilialOrigem 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HO9_FILORI"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HO9_CODIGO"   	, "C", 12, 0} )
	aAdd( aFields, {"HO9_NOME"   	, "C", 100, 0} ) 
	
	aAdd( aIndexes, {"HO9_FILORI"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFilialOrigem
Visualiza as informações pela filial de origem. A filial de origem é a
 filial de onde parte o transporte de mercadorias.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014  
/*/
//-------------------------------------------------------------------
method BIXFilialOrigem(aParam) class BIXFilialOrigem
	Self:BIXProcess( aParam, Nil, "HO9" )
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
@since   06/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFilialOrigem	
	Local aFilOri :=  FwLoadSM0()
	Local nPosFil	:= 0
	

	
	For nPosFil := 1 to Len(aFilOri) 
	
			(cAlias)->( dbAppend() )

			(cAlias)->HO9_FILORI := aFilOri[nPosFil,05] // Código da Filial
			(cAlias)->HO9_CODIGO := aFilOri[nPosFil,05] // Código da Filial
			(cAlias)->HO9_NOME 	:= aFilOri[nPosFil,07] // Nome da Filial
	Next nCount	
	
	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aFilOri, 0)
	aFilOri := Nil	
	
return