#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"
    
Static aDimensao 	:= {}
Static aFato		:= {}
Static aModelagem 	:= {}

//-----------------------------------------------------------------
/*/{Protheus.doc} BIXLoadModelagem
Carrega os dados de modelagem de acordo com as áreas existentes.

@protected
@param lWithout	Define se as áreas sem conceito serão carregadas
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/

//-----------------------------------------------------------------
function BIXLoadModelagem( lWithout )
	Local aArea 		:= {} 
	Local aModeling		:= {}
	Local aAttibute 	:= {}
	Local nPosition		:= 0
	Local nArea 		:= 0
	Local nFact			:= 0
	Local nDimension	:= 0
	Local cFunction 	:= ""
	Local cEntity 		:= ""
	Local cClass 		:= ""
	Local cDescription 	:= ""
	Local cTable 		:= ""
	Local cAttribute	:= ""
	Local lConcept 		:= .F.

	Default lWithout 	:= .F.

	//----------------------------------------------------------------------
	// Recupera as áreas. 
	//----------------------------------------------------------------------
	aArea := BIXAreas( lWithout )
	
	//----------------------------------------------------------------------
	// Pecorre as áreas.
	//----------------------------------------------------------------------
	For nArea := 1 to Len( aArea )
		//----------------------------------------------------------------------
		// Verifica se a área expõe a modelagem.
		//----------------------------------------------------------------------
		If ( FindFunction( "BIXMOD" + aArea[nArea][4] ) )
			//----------------------------------------------------------------------
			// Recupera a modelagem da área.
			//----------------------------------------------------------------------
			aModeling := Eval( &( "{|x| " + "BIXMOD" + aArea[nArea][4] + "(x)}" ) )

			//----------------------------------------------------------------------
			// Percorre as fatos da área.
			//----------------------------------------------------------------------
			For nFact := 1 To Len( aModeling[2] )
				//----------------------------------------------------------------------
				// Localiza a fato.
				//----------------------------------------------------------------------
				nPosition := Ascan( aFato, {|x| x[1] == aModeling[2][nFact][1]})
				
				If ( Empty ( nPosition ) ) 
					//----------------------------------------------------------------------
					// Recupera os atributos da fato. 
					//----------------------------------------------------------------------						
					cEntity 		:= aModeling[2][nFact][1]
					cClass 			:= aModeling[2][nFact][2]
					cDescription 	:= aModeling[2][nFact][3]
					cTable 			:= aModeling[2][nFact][4]
					lConcept 		:= cBIStr( aModeling[2][nFact][5] ) == "T"
					aAttibute 		:= aModeling[2][nFact][6]
					
					//----------------------------------------------------------------------
					// Lista a fato. 
					//----------------------------------------------------------------------
					Aadd( aFato, { cEntity, cClass, cDescription, cTable, lConcept, aAttibute } )
				EndIf

				//----------------------------------------------------------------------
				// Carrega as informações das dimensões relacionadas a fato
				//----------------------------------------------------------------------
				For nDimension := 1 to len(aModeling[2][nFact][6])
					//----------------------------------------------------------------------
					// Localiza a dimensão.
					//----------------------------------------------------------------------~
					nPosition := aScan( aDimensao, {|x| x[1] == aModeling[2][nFact][6][nDimension][1] })

					If ( Empty ( nPosition ) )
						//----------------------------------------------------------------------
						// Recupera os atributos da dimensão. 
						//----------------------------------------------------------------------						
						cEntity 		:= aModeling[2][nFact][6][nDimension][1]
						cClass 			:= aModeling[2][nFact][6][nDimension][2]
						cDescription 	:= aModeling[2][nFact][6][nDimension][3]
						cTable 			:= aModeling[2][nFact][6][nDimension][4]
						lConcept 		:= If( Len( aModeling[2][nFact][6][nDimension] ) >= 5, cBIStr( aModeling[2][nFact][6][nDimension][5] ) == "T", .F. ) 
						cAttribute 		:= If( Len( aModeling[2][nFact][6][nDimension] ) >= 6, aModeling[2][nFact][6][nDimension][6], "" )
						
						//----------------------------------------------------------------------
						// Lista a dimensão. 
						//----------------------------------------------------------------------
						Aadd( aDimensao, { cEntity, cClass, cDescription, cTable, lConcept, { cAttribute } } )
					Else
						//----------------------------------------------------------------------
						// Atualiza a dimensão. 
						//----------------------------------------------------------------------
						aAdd( aDimensao[nPosition][6], cAttribute )
					EndIf
				Next
			Next

			//----------------------------------------------------------------------
			// Lista a área. 
			//----------------------------------------------------------------------
			nPosition := Ascan( aModelagem, {|x| x[1] == aModeling[1] })
			
			If ( Empty ( nPosition ) )
				Aadd( aModelagem, aModeling)
			EndIf
		Else
			ApMsgAlert( STR0291 + aArea[nArea][4] + STR0292 ) //"A modelagem da área "###" não está disponível. Favor entrar em contato com a equipe de desenvolvimento do produto."
		EndIf 
	Next
Return 

//-----------------------------------------------------------------
/*/{Protheus.doc} BIXGetDimensao
Retornas lista com dimensões no formato {TABELA, FUNCAO, DESCRIÇÃO, ORIGEM NO PROTHEUS, SEM CONCEITO?}

@protected
@author  BI TEAM
@version P12 
/*/

//-----------------------------------------------------------------
function BIXGetDimensao()
	If ( Empty( aDimensao ) )
		BIXLoadModelagem()
	EndIf 
return aDimensao

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetFato
Retornas lista com fatos no formato {TABELA, FUNCAO, DESCRIÇÃO, ORIGEM NO PROTHEUS, SEM CONCEITO?}

@protected
@author  BI TEAM
@version P12
/*/
//-------------------------------------------------------------------
function BIXGetFato()
	If ( Empty( aFato ) )
		BIXLoadModelagem()
	EndIf 
return aFato

//-----------------------------------------------------------------
/*/{Protheus.doc} BIXGetModInfo
Retornas lista com a relação completa entre áreas x fatos x dimensões

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/

//-----------------------------------------------------------------
function BIXGetModInfo()
	If ( Empty( aModelagem ) )
		BIXLoadModelagem()
	EndIf 
return aModelagem

