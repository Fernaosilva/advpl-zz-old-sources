#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFXTPCASA.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCasa
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Function BIXFxTpCasa( aParameter )
	BIXFxTpCasa():BIXFxTpCasa( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCasa
As informações são visualizadas por Tempo de Casa dos colaboradores. 
Os colaboradores estão enquadrados dentro de uma determinada faixa 
conforme seu tempo na empresa (em anos) no momento da atualização das 
informações. 

@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Class BIXFxTpCasa from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFxTpCasa() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------  
Method New() class BIXFxTpCasa
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   16/12/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFxTpCasa
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   16/12/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFxTpCasa 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HKH_TPCASA" , "C", 32, 0, UK } )
	aAdd( aFields, {"HKH_CODIGO" , "C", 16, 0} )
	aAdd( aFields, {"HKH_DESC"   , "C", 60, 0} )
	
	aAdd( aIndexes, {"HKH_TPCASA"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCasa
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXFxTpCasa( aParameter ) class BIXFxTpCasa
	::BIXProcess( aParameter,, "HKH" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFxTpCasa
	Local aRange 			:= {} 	
	Local cRange			:= BIXParInfo( PARM_TEMPO_CASA, "C", "" ) 	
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
		(cAlias)->HKH_TPCASA := cBIStr( nRange )  
		(cAlias)->HKH_CODIGO := cBIStr( nRange )
		(cAlias)->HKH_DESC 	:= cLabel
	Next nRange
Return 