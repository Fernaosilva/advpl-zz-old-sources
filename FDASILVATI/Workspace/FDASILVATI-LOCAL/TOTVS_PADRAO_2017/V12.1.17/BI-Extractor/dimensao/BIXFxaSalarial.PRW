#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFXASALARIAL.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxaSalarial
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Function BIXFxaSalarial( aParameter )
	BIXFxaSalarial():BIXFxaSalarial( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxaSalarial
Visualiza as informações pelas Faixas de Salários dos colaboradores. 
Os colaboradores serão enquadrados dentro de uma determinada faixa.

@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Class BIXFxaSalarial from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFxaSalarial() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXFxaSalarial
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFxaSalarial
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXFxaSalarial 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HKG_FXASAL", "C", 32, 0, UK } )
	aAdd( aFields, {"HKG_CODIGO", "C", 10, 0} )
	aAdd( aFields, {"HKG_DESC" 	, "C", 40, 0} )
	
	aAdd( aIndexes, {"HKG_FXASAL"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxaSalarial
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXFxaSalarial( aParameter ) class BIXFxaSalarial
	::BIXProcess( aParameter,, "HKG" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@author  Valdiney V GOMES
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFxaSalarial
	Local aRange 			:= {} 	
	Local cRange			:= BIXParInfo( PARM_FAIXA_SALARIAL, "C", "" ) 	
	Local cLabel 			:= ""
	Local cMinimun		:= "" 
	Local cMaximun		:= ""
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
		
		cMinimun := AllTrim( Transform( nBIVal( aRange[nRange] ), "@E 999,999,999.99" ) )
		
		//-------------------------------------------------------------------
		// Monta a descrição.  
		//-------------------------------------------------------------------			
		If ! ( nRange == Len( aRange ) ) 
			cMaximun 	:= AllTrim( Transform( nBIVal( aRange[nRange + 1] ), "@E 999,999,999.99" ) )
			cLabel 	:=  cMinimun + " " + STR0002 + " " + cMaximun 	//"Maior que"
		Else
			cLabel :=  STR0001 + " " + cMinimun //"até"
		EndIf 

		//-------------------------------------------------------------------
		// Grava no arquivo temporário.  
		//-------------------------------------------------------------------	
		(cAlias)->HKG_FXASAL := cBIStr( nRange )  
		(cAlias)->HKG_CODIGO := cBIStr( nRange )
		(cAlias)->HKG_DESC 	:= cLabel
	Next nRange
Return