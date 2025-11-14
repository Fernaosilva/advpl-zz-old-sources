#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFXETARIA.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCargo
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Function BIXFxTpCargo( aParameter )
	BIXFxTpCargo():BIXFxTpCargo( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCargo
As informações são visualizadas por Faixas de Tempo de Cargo dos 
colaboradores. Os colaboradores estão enquadrados dentro de uma 
determinada faixa conforme seu tempo no cargo (em anos) no momento 
da atualização das informações.

@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Class BIXFxTpCargo from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFxTpCargo() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXFxTpCargo
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFxTpCargo
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFxTpCargo 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HKI_TPCARG" , "C", 32, 0, UK } )
	aAdd( aFields, {"HKI_CODIGO" , "C", 16, 0} )
	aAdd( aFields, {"HKI_DESC"   , "C", 60, 0} )
	
	aAdd( aIndexes, {"HKI_TPCARG"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCargo
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXFxTpCargo( aParameter ) class BIXFxTpCargo
	::BIXProcess( aParameter,, "HKI" )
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
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFxTpCargo
	Local aRange 			:= {} 	
	Local cRange			:= BIXParInfo( PARM_TEMPO_CARGO, "C", "" ) 	
	Local cLabel 			:= ""
	Local nRange			:= 0

	//-------------------------------------------------------------------
	// Recupera as faixas dos parâmetros.  
	//-------------------------------------------------------------------
	aRange := aBIToken( cRange, ";", .F. )

	//-------------------------------------------------------------------
	// Percorre as faixa de dados.
	//-------------------------------------------------------------------
	For nRange := 1 To Len( aRange ) 
		(cAlias)->( dbAppend() )
		
		//-------------------------------------------------------------------
		// Monta a descrição.  
		//-------------------------------------------------------------------			
		If ! ( nRange == Len( aRange ) ) 
			cLabel :=  aRange[nRange] + " " + STR0002 + " " + aRange[nRange + 1] //"Maior que"	
		Else
			cLabel :=  STR0001 + " " + aRange[nRange] //"até"
		EndIf 

		//-------------------------------------------------------------------
		// Grava no arquivo temporário.  
		//-------------------------------------------------------------------	
		(cAlias)->HKI_TPCARG := cBIStr( nRange )  
		(cAlias)->HKI_CODIGO := cBIStr( nRange )
		(cAlias)->HKI_DESC 	:= cLabel
	Next nRange
Return