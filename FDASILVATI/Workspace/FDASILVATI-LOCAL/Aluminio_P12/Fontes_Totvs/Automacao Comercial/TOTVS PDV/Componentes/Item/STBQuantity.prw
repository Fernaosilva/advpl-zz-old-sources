#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

Static nItemQuant := 1			// Quantidade do item default = 1

//-------------------------------------------------------------------
/*/{Protheus.doc} STBQuantity
Seta quantidade do item

@param   nItemQuant		Quantidade do Item
@author  Varejo
@version P11.8
@since   23/05/2012
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBSetQuant( nQuant )
 
Default  nQuant := 1		//Quantidade do item

ParamType 0 Var nQuant AS Numeric	Default 1

nItemQuant := nQuant
		
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} STBSetDefQuant
Seta quantidade default do item

@param   
@author  Varejo
@version P11.8
@since   23/05/2012
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBSetDefQuant()
 
// seta quantidade default
nItemQuant := 1
		
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} STBGetQuant
Pega quantidade do item

@param   
@author  Varejo
@version P11.8
@since   23/05/2012
@return  nItemQuant		Quantidade do Item
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBGetQuant() 
Return nItemQuant


//-------------------------------------------------------------------
/*/{Protheus.doc} STBBalQuant
Pega quantidade do item na balanca

@param   
@author  Varejo
@version P11.8
@since   23/05/2012
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBBalQuant()
 
Local nTmpQtd 	:= 0			// Guarda quantidade da balanca          
Local aRet 		:= {}   		// Array de Retorno
Local aData		:= {0}			// Array data
Local lRet		:= .F.			// Valida se conseguiu capturar o peso
 
/*/	
	Verifica se usa balanca para pegar peso - ( Quantidade = Peso )
/*/  
      
aRet := 	STFFireEvent(	ProcName(0)		,;		// Nome do processo
							"STBalanceUse"	,;		// Nome do evento
							{.T.}				)		//  06 - Define se usa a balaça

 
If ValTYpe(aRet) == "U" .OR. Len(aRet) == 0  .OR. Valtype(aRet[1]) <> "L" .OR. ! aRet[1]
	// Seta quantidade padrao
   	STBSetDefQuant()
Else
   	aRet := 	STFFireEvent(	ProcName(0)		,;		// Nome do processo
								"STBalanceGet"	,;		// Nome do evento
								aData				)		//  
	 
	If VaLType(aRet) == "U" .OR. VaLType(aData) == "U"  .OR.  Len(aData) == 0  .OR. Valtype(aData[1]) <> "N"
		STBSetDefQuant()
	Else
	   nTmpQtd := aData[1]
		If nTmpQtd > 0
			STBSetQuant( nTmpQtd )			
			lRet := .T.
		EndIF			    	
	EndIf 

EndIf 
	    
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STBQtdEtq
Seta quantidade de acordo com a etiqueta de codigos de barras 
e o preco

@param   cCodeReceived			Codigo recebido/digitado
@param   nPrice						Preco do item
@param   cBalanca						Tipo produto de balanca

@author  Varejo
@version P11.8
@since   29/03/2012
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STBQtdEtq( cCodeReceived , nPrice , cBalanca )

Local 			cCodProBal 		:= ""			// Codigo do Item da balanca
Local 			cInfProBal 		:= ""			// Peso/quantidade do Item da balanca

Default cCodeReceived 			:= ""			// Codigo do Item
Default nPrice					:= 0			// Preco do item
Default cBalanca 				:= ""			// Codigo do Cliente	

ParamType 0  Var cCodeReceived 	AS Character	Default ""
ParamType 1  Var nPrice				AS Numeric		Default 0
ParamType 2  Var cBalanca 			AS Character	Default ""


//Separa o codigo recebido para fazer validacao da balanca
cCodProBal := Substr(cCodeReceived,2,6)	//Codigo do Item da balanca
cInfProBal := SubStr(cCodeReceived,8,5)	//Peso/quantidade do Item da balanca

// Verifica se o produto esta no padrao EAN-13 			  
//	e se o primeiro digito eh 2 (padrao balanca)
If cBalanca == "1" .AND. Len(Alltrim(cCodeReceived)) == 13 .AND. Substr(cCodeReceived,1,1) == "2"
	
	STBSetQuant ( Round(Val(cInfProBal)/100 / nPrice ,3 )	)	// A Balanca Utiliza 3 Decimais!!!
	
EndIf  


Return Nil



