#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFXETARIA.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxEtaria
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Function BIXFxEtaria( aParameter )
	BIXFxEtaria():BIXFxEtaria( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxEtaria
Visualiza as informações por Faixas Etária dos colaboradores. Os 
colaboradores serão enquadrados dentro de uma determinada faixa 
conforme sua idade no momento da atualização das informações.

@author  BI TEAM
@version P12 
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Class BIXFxEtaria from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFxEtaria() CONSTRUCTOR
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
Method New() class BIXFxEtaria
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
Method BIXNoSX() class BIXFxEtaria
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
Method BIXNoSXTable() class BIXFxEtaria 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HK8_FXAETA", "C", 32, 0, UK } )
	aAdd( aFields, {"HK8_CODIGO", "C", 10, 0} )
	aAdd( aFields, {"HK8_DESC" 	, "C", 30, 0} )
	
	aAdd( aIndexes, {"HK8_FXAETA"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxEtaria
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Method BIXFxEtaria( aParameter ) class BIXFxEtaria
	::BIXProcess( aParameter,, "HK8" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFxEtaria
	Local aRange 			:= {} 	
	Local cRange			:= BIXParInfo( PARM_FAIXA_ETARIA, "C", "" ) 	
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
		(cAlias)->HK8_FXAETA := cBIStr( nRange )  
		(cAlias)->HK8_CODIGO := cBIStr( nRange )
		(cAlias)->HK8_DESC 	:= cLabel
	Next nRange
Return