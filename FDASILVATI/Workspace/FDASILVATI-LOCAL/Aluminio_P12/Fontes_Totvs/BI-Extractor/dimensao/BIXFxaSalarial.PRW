#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFxaSalarial.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxaSalarial
Função de acesso direto ao método de processamento do extrator.
	
@author  BI Team
@version P11
@since   16/12/2010
/*/
//-------------------------------------------------------------------
function BIXFxaSalarial(aParam)
	BIXFxaSalarial():BIXFxaSalarial(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxaSalarial
Representação do extrator.

@author  BI Team
@version P11
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Class BIXFxaSalarial from BIXProcess
	Method BIXFxaSalarial() constructor
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxaSalarial
Visualiza informações de faixas salariais. 

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  BI Team
@version P11
@since   16/12/2010
/*/
//-------------------------------------------------------------------
method BIXFxaSalarial(aParam) class BIXFxaSalarial
	::BIXProcess(aParam, nil, "HKG")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  BI Team
@version P11
@since   01/09/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFxaSalarial
	Local aRange 			:= {} 	
	Local cRange			:= BIXGetParam( PARM_FAIXA_SALARIAL, "C", "" ) 	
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