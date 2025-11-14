#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFxTpCasa.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCasa
Função de acesso direto ao método de processamento do extrator.
	
@author  BI Team
@version P11
@since   16/12/2010
/*/
//-------------------------------------------------------------------
function BIXFxTpCasa(aParam)
	BIXFxTpCasa():BIXFxTpCasa(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCasa
Representação do extrator.

@author  BI Team
@version P11
@since   16/12/2010
/*/
//-------------------------------------------------------------------
Class BIXFxTpCasa from BIXProcess
	method BIXFxTpCasa() constructor
	method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFxTpCasa
Visualiza informações de faixas etárias. 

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
method BIXFxTpCasa(aParam) class BIXFxTpCasa
	::BIXProcess(aParam, nil, "HKH")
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
@since   16/12/2010 
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFxTpCasa
	Local aRange 			:= {} 	
	Local cRange			:= BIXGetParam( PARM_TEMPO_CASA, "C", "" ) 	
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