#include "BIXDefs.ch"
#include "BIXBASEEXTRACTOR.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUndefined
Insere o registro INDEFINIDO em um dimensão. 

@param cEntity			Dimensão na qual o registro INDEFINIDO será inserido
@param cPrimaryKey	Chave primária da origem da dimensão. 	
@param aFields			Lista de campos da dimensão
@param aFieldsValue	Lista com os valores para os campos da dimensão. 	
@return aFieldsValue	Lista com os valores para os campos da dimensão. 	
			
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXBEUndef( cEntity, cPrimaryKey, aFields, aFieldsValue )
   	Local aValue			:= {}	 
   	Local nField			:= 0
	Local xValue			:= Nil 
	
	Default cEntity		:= ""
	Default cPrimaryKey	:= ""
	Default aFields		:= {}
	Default aFieldsValue	:= {}

	For nField := 1 to len( aFields )
		//-------------------------------------------------------------------
		// Define o valor dos campos.
		//-------------------------------------------------------------------	
		If ( "_FILIAL" $ aFields[nField, FIELD_NAME] )
			xValue := "__"

		ElseIf ( "_LINPRO" $ aFields[nField, FIELD_NAME] )
			xValue := BIXBELinPro()

		ElseIf ( "_ISTCIA" $ aFields[nField, FIELD_NAME] )
			xValue := BIXBEInstancia()

		ElseIf ( aFields[nField, FIELD_NAME] $ cPrimaryKey ) .And. ( aFields[nField, FIELD_SIZE] == 32 )
			If ( cEntity == 'HG1' .And. lFamCom ) .Or. ( cEntity == 'HJ6' .And. lCMoeda ) .Or. ( cEntity == 'HHW' .And. lUnItem ) 
				xValue := '_'
			Else	
				xValue := BIXBEDoKey(LK_EMPTY + '|', , , .T.) 
			EndIf

		ElseIf ( aFields[nField, FIELD_TYPE] == "C" )
			xValue := Left( LK_DESC_EMPTY, aFields[nField, FIELD_SIZE] ) 
			
		ElseIf ( aFields[nField, FIELD_TYPE] == "N" )
			xValue := NUM_EMPTY

		ElseIf ( aFields[nField, FIELD_TYPE] == "D" )
			xValue := DATE_EMPTY

		ElseIf ( aFields[nField, FIELD_TYPE] == "L" )
			xValue := BOL_EMPTY
		EndIf
		
		//-------------------------------------------------------------------
		// Lista de valores.
		//-------------------------------------------------------------------
		If ( aFields[nField, FIELD_TYPE] == "C" ) 
			aAdd( aValue, "'" + StrTran( PadR( BIXBEClChar( xValue ), aFields[nField, 3] ) , "'", "''" ) + "'" ) 
		Else
			If ( ValType( xValue ) == "D" )
				aAdd( aValue, "'" + PadR( DToS( xValue ), aFields[nField, 3] ) + "'" ) 
			Else
				aAdd( aValue, cBIStr( xValue ) ) 
			EndIf 
		EndIf	
	Next nField

	//-------------------------------------------------------------------
	// Retorna a lista de valores para os campos.
	//-------------------------------------------------------------------
	aAdd( aFieldsValue, aValue )		      	      	
Return aFieldsValue  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFormula
Insere o registro FORMULA em um dimensão. 

@param cEntity			Dimensão na qual o registro FORMULA será inserido
@param cPrimaryKey	Chave primária da origem da dimensão. 	
@param aFields			Lista de campos da dimensão
@param aFieldsValue	Lista com os valores para os campos da dimensão. 	
@return aFieldsValue	Lista com os valores para os campos da dimensão. 
					
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXBEForm( cEntity, cPrimaryKey, aFields, aFieldsValue )
   	Local aValue		:= {}
	Local aFormula   	:= BIXBEUseFormula() //{"HJ5", "HG8", "HHM", "HHL", "HHO", "HHP", "HHQ", "HHR", "HHS", "HG9", "HHN", "HHT"}
   	Local nFormula 		:= 0
   	Local nField		:= 0
	Local xValue		:= Nil 

	Default cEntity		:= ""
	Default cPrimaryKey	:= ""
	Default aFields		:= {}
	Default aFieldsValue	:= {}

	nFormula 	:= aScan( aFormula , cEntity)

	If ( nFormula > 0 )  
		For nField := 1 to len( aFields )			
			//-------------------------------------------------------------------
			// Define o valor dos campos.
			//-------------------------------------------------------------------	
			If ( "_FILIAL" $ aFields[nField, FIELD_NAME] )
				xValue := "__"

			ElseIf ( "_LINPRO" $ aFields[nField, FIELD_NAME] )
				xValue := BIXBELinPro()

			ElseIf ( "_ISTCIA" $ aFields[nField, FIELD_NAME] )
				xValue := BIXBEInstancia()

			ElseIf ( aFields[nField, FIELD_NAME] $ cPrimaryKey ) .And. ( aFields[nField, FIELD_SIZE] == 32 )
				xValue := BIXBEDoKey(LK_FORM_EMPTY + '|', , , .T.) 

			ElseIf ( aFields[nField, FIELD_TYPE] == "C" )
				xValue := Left( LK_DESC_FORMUL, aFields[nField, FIELD_SIZE] ) 
				
			ElseIf ( aFields[nField, FIELD_TYPE] == "N" )
				xValue := NUM_EMPTY

			ElseIf ( aFields[nField, FIELD_TYPE] == "D" )
				xValue := DATE_EMPTY

			ElseIf ( aFields[nField, FIELD_TYPE] == "L" )
				xValue := BOL_EMPTY
			EndIf
	
			//-------------------------------------------------------------------
			// Lista de valores.
			//-------------------------------------------------------------------
			If ( aFields[nField, FIELD_TYPE] == "C" ) 
				aAdd( aValue, "'" + StrTran( PadR( BIXBEClChar( xValue ), aFields[nField, 3] ) , "'", "''" ) + "'" ) 
			Else
				If ( ValType( xValue ) == "D" )
					aAdd( aValue, "'" + PadR( DToS( xValue ), aFields[nField, 3] ) + "'" ) 
				Else
					aAdd( aValue, cBIStr( xValue ) ) 
				EndIf 
			EndIf	
		Next nField

		//-------------------------------------------------------------------
		// Retorna a lista de valores para os campos.
		//-------------------------------------------------------------------
		aAdd( aFieldsValue, aValue )   	      	
	EndIf 
Return aFieldsValue 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXShared
Insere o registro COMPARTILHADO em um dimensão. 

@param cEntity			Dimensão na qual o registro COMPARTILHADO será inserido
@param cPrimaryKey	Chave primária da origem da dimensão. 	
@param aFields			Lista de campos da dimensão
@param aFieldsValue	Lista com os valores para os campos da dimensão. 	
@return aFieldsValue	Lista com os valores para os campos da dimensão. 
					
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXBEShared( cEntity, cPrimaryKey, aFields, aFieldsValue )
   	Local aValue			:= {}
	Local aShared   		:= BIXBEUseShared() //{"HKK"}
	Local aSM0				:= FWLoadSM0()
	Local aEntity			:= {}
	Local nEntity			:= 0
	Local nShared			:= 0
   	Local nField			:= 0
	Local cGroup 			:= FWGrpCompany()
	Local cCompany		:= ""
	Local cUnitBusiness	:= ""
	Local xValue			:= Nil 

	Default cEntity		:= ""
	Default cPrimaryKey	:= ""
	Default aFields		:= {}
	Default aFieldsValue	:= {}

	nShared 	:= aScan( aShared , cEntity)

	If ( nShared > 0 )
		//-------------------------------------------------------------------
		// Recupera todas as entidades quando houver gestão de empresa.  
		//------------------------------------------------------------------- 	
		For nEntity := 1 To Len( aSM0 )
			If ( aSM0[nEntity][1] == cGroup )
				//-------------------------------------------------------------------
				// Gera registro para o grupo. 
				// Esta adição foi necessária para quando as informações são completamente 
				// compartilhadas na origem. Adiciona-se o item em branco para que, 
				// ao gerar a chave na função correspondente, a empresa não seja duplicada na chave.  
				//-------------------------------------------------------------------			
				If ( aScan( aEntity, {|x| x[1] == ""}) == 0 )
					aAdd( aEntity, { "", "", "", ""} )
				EndIf							
				//-------------------------------------------------------------------
				// Recupera as empresas.  
				//-------------------------------------------------------------------
				If !( Empty( aSM0[nEntity][3] ) )
					cCompany := aSM0[nEntity][3]
	
					If ( aScan( aEntity, {|x| x[1] == cCompany}) == 0 )
						aAdd( aEntity, { cCompany, aSM0[nEntity][3], "", aSM0[nEntity][2] } )
					EndIf
					
					//-------------------------------------------------------------------
					// Recupera a unidades de negócio.  
					//-------------------------------------------------------------------
					If !( Empty(aSM0[nEntity][4]) )
						cUnitBusiness := aSM0[nEntity][3] + "|" + aSM0[nEntity][4]
	
						If Ascan( aEntity, {|x| x[1] == cUnitBusiness}) == 0
							aAdd( aEntity, {cUnitBusiness, aSM0[nEntity][3], aSM0[nEntity][4], aSM0[nEntity][2] } )
						EndIf
					EndIf
				EndIf
			EndIf
		Next nEntity
		
		//-------------------------------------------------------------------
		// Recupera a entidade corrente quando não houver gestão de empresa.  
		//-------------------------------------------------------------------
		If ( Len( aEntity ) == 0 )
			aAdd( aEntity, { "", "", "", "" } )
		EndIf 
		
		//-------------------------------------------------------------------
		// Insere todos os possíveis compatilhamentos.  
		//-------------------------------------------------------------------	
		For nEntity := 1 To Len( aEntity )
			aValue			:= {}
			cDescription 	:= ""
	
			For nField := 1 To Len( aFields )
				//-------------------------------------------------------------------
				// Define o valor dos campos.
				//-------------------------------------------------------------------	
				If "_FILIAL" $ aFields[nField, FIELD_NAME]
					xValue := "__"
	
				ElseIf "_LINPRO" $ aFields[nField, FIELD_NAME]
					xValue := BIXBELinPro()
	
				ElseIf "_ISTCIA" $ aFields[nField, FIELD_NAME]
					xValue := BIXBEInstancia()
	
		 		ElseIf '_GRPEMP' $ aFields[nField, FIELD_NAME] 
		 			xValue := cGroup
	
		 		ElseIf '_CDUNEG' $ aFields[nField, FIELD_NAME]
		 			xValue := aEntity[nEntity][3]
	
		 		ElseIf '_CDEMPR' $ aFields[nField, FIELD_NAME]
		 			xValue := aEntity[nEntity][2]
	
				ElseIf "_ESTABL" $ aFields[nField, FIELD_NAME]
					IF !Empty(aEntity[nEntity][1])
						xValue := BIXBEDoKey( aEntity[nEntity][1] + '|__|' )
					Else 
						xValue := BIXBEDoKey("__|")  // Se for INDEFINIDO, irá gerar a chave sem a empresa
					EndIf
		
				ElseIf "_CODIGO" $ aFields[nField, FIELD_NAME]
					//-------------------------------------------------------------------
					// Preenchimento do código do Grupo
					// Necessário devido a adicição do item com parâmetros em branco no array.
					// Vide início da função.  
					//-------------------------------------------------------------------					
					if Empty( aEntity[nEntity][1] )
						xValue := cGroup
					Else		
						xValue := aEntity[nEntity][1]
					EndIf  
	
				ElseIf "_NOME" $ aFields[nField, FIELD_NAME]
					//-------------------------------------------------------------------
					// Descrição do Grupo.  
					//-------------------------------------------------------------------					
					if Empty( aEntity[nEntity][1] )
						cDescription += Trim( FWGrpName())
					EndIf
					//-------------------------------------------------------------------
					// Descrição da empresa.  
					//-------------------------------------------------------------------
					If ! ( Empty( aEntity[nEntity][2] ) )
						cDescription += Trim( FWCompanyName( cGroup, aEntity[nEntity][4] ) )
					EndIf
					
					//-------------------------------------------------------------------
					// Descrição da unidade de negócio.  
					//-------------------------------------------------------------------
					If ! ( Empty( aEntity[nEntity][3] ) )
						If ! ( Empty( cDescription ) )
							cDescription += "|"
						EndIf
						cDescription += Trim(FWUnitName(cGroup, aEntity[nEntity][4] ))
					EndIf
	
					xValue := Left( cDescription + " " + STR0039, aFields[nField, FIELD_SIZE]) //"(Compartilhado)"
	
				ElseIf aFields[nField, FIELD_NAME] $ cPrimaryKey .AND. aFields[nField, FIELD_SIZE] == 32
					xValue := BIXBEDoKey(LK_FORM_EMPTY + '|')
	
				ElseIf aFields[nField, FIELD_TYPE] == "C"
					xValue := left( LK_DESC_SHARED, aFields[nField, FIELD_SIZE] )
	
				ElseIf aFields[nField, FIELD_TYPE] == "N"
					xValue := NUM_EMPTY
	
				ElseIf aFields[nField, FIELD_TYPE] == "D"
					xValue := DATE_EMPTY
	
				ElseIf aFields[nField, FIELD_TYPE] == "L"
					xValue := BOL_EMPTY
				EndIf
				
				//-------------------------------------------------------------------
				// Lista de valores.
				//-------------------------------------------------------------------
				If ( aFields[nField, FIELD_TYPE] == "C" ) 
					aAdd( aValue, "'" + StrTran( PadR( BIXBEClChar( xValue ), aFields[nField, 3] ) , "'", "''" ) + "'" ) 
				Else
					If ( ValType( xValue ) == "D" )
						aAdd( aValue, "'" + PadR( DToS( xValue ), aFields[nField, 3] ) + "'" ) 
					Else
						aAdd( aValue, cBIStr( xValue ) ) 
					EndIf 
				EndIf	
			Next nField

			//-------------------------------------------------------------------
			// Retorna a lista de valores para os campos.
			//-------------------------------------------------------------------
			aAdd( aFieldsValue, aValue ) 
		Next nEntity
	EndIf
Return aFieldsValue 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEUseFormula
Mantém a lista de dimensões que criam o registro de Formula.

@return aRet	Retorna a lista de dimensões que criam o registro de Formula. 
					
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Static Function BIXBEUseFormula()
	Local aRet := {}

	//-------------------------------------------------------------------
	// Adiciona as dimensões que criam o registro de Formula.
	//-------------------------------------------------------------------
  	aAdd( aRet, "HJ5" )	// Dimensão Centro de custo
  	aAdd( aRet, "HG8" ) // Dimensão Classe de Valor
  	aAdd( aRet, "HHM" ) // Dimensão Classe Orçamentaria
  	aAdd( aRet, "HHL" ) // Dimensão Conta Orçamentaria
  	aAdd( aRet, "HHO" ) // Dimensão Entidade 05
  	aAdd( aRet, "HHP" ) // Dimensão Entidade 06
  	aAdd( aRet, "HHQ" ) // Dimensão Entidade 07
  	aAdd( aRet, "HHR" ) // Dimensão Entidade 08
  	aAdd( aRet, "HHS" ) // Dimensão Entidade 09
  	aAdd( aRet, "HG9" ) // Dimensão Item Contabil
  	aAdd( aRet, "HHN" ) // Dimensão Operação Orçamentária
  	aAdd( aRet, "HHT" ) // Dimensão Tipo de Saldo
 Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEUseShared
Mantém a lista de dimensões que utilizam tratamento diferenciado de 
compartilhamento, como por exemplo a dimensão Estabelecimento (HKK)

@return aRet	Retorna a lista de dimensões com tratamento diferenciado de compartilhamento.				

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Static Function BIXBEUseShared()
	Local aRet := {}

	//-------------------------------------------------------------------
	// Adiciona as dimensões que utilizam tratamento diferenciado de compartilhamento
	//-------------------------------------------------------------------
  	aAdd( aRet, "HKK" ) // Dimensão Estabelecimento
Return aRet
