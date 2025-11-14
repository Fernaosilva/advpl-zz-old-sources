#INCLUDE "BIXVLDINTEGRIDADE.CH" 
#INCLUDE "BIXDEFS.CH"

Static aCbxValue := {}

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVldCombo
Retorna a função de extração de uma entidade. 
@param cSeek   	Valor a ser pesquisado no conteúdo do combo
@param cField	Campo origem para pesquisa do conteúdo.   	 

@return cRet	Conteúdo válido e localizado dentro das opçoes do combo.
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXVldCombo( cSeek, cField )
	Local cRet 		:= ""
	Local aArea 	:= {}
	Local aOptions 	:= {}
	Local nPos		:= 0
	Local nAux		:= 0 
	
	//------------------------------------------------------------------
	// Se estiver vazio, o item é indefinido
	//------------------------------------------------------------------
	If Empty( cSeek )
		cRet := LK_EMPTY 
	Else
		//------------------------------------------------------------------
		// Pesquisa dentro da variável de memória se alguma pesquisa 
		// relacionada ao campo já foi feita.
		//------------------------------------------------------------------
		iF ( nPos := Ascan( aCbxValue, {|x| Upper(Alltrim(x[1])) == Upper(Alltrim(cField))}) ) == 0 
			aArea := GetArea()
			dbSelectArea("SX3")
			SX3->(dbSetOrder(2))        
			
			//------------------------------------------------------------------
			// Pesquisa o campo para obter as opçoes do combobox.
			//------------------------------------------------------------------
			If SX3->(dbSeek(cField))
				aAdd( aCbxValue, {cField, X3CBox() } )
				nPos := Len(aCbxValue)
			EndIf
			RestArea(aArea)
		EndIF

		//------------------------------------------------------------------
		// Se tiver localizado o campo ou se existir na variável de 
		// memória verifica o lookup do campo
		//------------------------------------------------------------------
		If nPos > 0		
			//------------------------------------------------------------------
			// Transforma o conteúdo do combo em array para facilitar 
			// a pesquisa.
			//------------------------------------------------------------------
			aOptions := StrToKarr( aCbxValue[nPos][2], ";" )

			//------------------------------------------------------------------
			// Caso seja uma opção válida, retorna o conteúdo pesquisado.
			//------------------------------------------------------------------
			If ( nAux := Ascan(aOptions, {|z| Upper(Alltrim(Left(z, 1))) == Upper(Alltrim(cSeek)) }) ) > 0
				cRet := cSeek
			EndIf
		EndIf
	Endif
Return cRet
