#INCLUDE "BIXDEFS.CH"

Static aFilial := FwLoadSM0()

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVldFilial
Retorna as Filias que existem no SigaMat. 
@param cSeek   Filial a ser pesquisado dentro do SigaMat
@param cField	Campo origem para pesquisa do conteúdo.   	 

@return cRet	Conteúdo válido e localizado dentro do SigaMat.
@author  Daniele Lemos
@version P12 
@since   06/10/2015
/*/
//-------------------------------------------------------------------
Function BIXVldFilial( cSeek, cField )
	Local cRet 	:= LK_EMPTY 
	Local nAux		:= 0 
	
	Default cSeek 		:= ""
	Default cField 		:= ""
	//------------------------------------------------------------------
	// Se estiver vazio, a Filial é indefinido
	//------------------------------------------------------------------
	If !Empty( cSeek )
		//------------------------------------------------------------------
		// Pesquisa se a Empresa logada e a Filial enviada existe, se existir
		// ele retorna a Filial.
		//------------------------------------------------------------------
		For nAux := 1 To Len(aFilial)
			If Alltrim(aFilial[nAux][1]) == Alltrim(cEmpAnt) .And. Alltrim(aFilial[nAux][5]) == Alltrim(cSeek)
				cRet := cSeek
			EndIf
		Next nAux
	Endif
Return cRet