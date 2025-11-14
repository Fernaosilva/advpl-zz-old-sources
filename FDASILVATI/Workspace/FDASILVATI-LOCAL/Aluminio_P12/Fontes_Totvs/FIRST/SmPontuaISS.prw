#INCLUDE "PROTHEUS.CH"

//-----------------------------------------------------------------------
/*/{Protheus.doc} VerPontua
Função para verificar se o código do ISS será pontuado ou não

@param cCodISS, character, Código do ISS a ser verificado
@param cMun, character, Código do município

@author Roberto Soares
@since 10.05.2017
@version 1.0
/*/
//-----------------------------------------------------------------------
Function VerPontua(cCodISS, cMun)
Local aMun := {}
Local nPontua := SuperGetMV("MV_PCODISS", .F., 0)
Local cMun2 := Alltrim(cMun)

ListaMun(@aMun)

If nPontua == 0
	If Len(cMun2) == 7
		If aScan(aMun, SubStr(cMun2, 3)) > 0
			cCodISS := PontuaISS(cCodISS)
		EndIf
	Else
		If aScan(aMun, cMun2) > 0
			cCodISS := PontuaISS(cCodISS)
		EndIf
	EndIf
ElseIf nPontua == 1
	cCodISS := PontuaISS(cCodISS)
EndIf

Return cCodISS


//-----------------------------------------------------------------------
/*/{Protheus.doc} PontuaISS
Função que pontua o código de ISS

@param cCodISS, character, Código do ISS a ser pontuado

@author Roberto Soares
@since 10.05.2017
@version 1.0
/*/
//-----------------------------------------------------------------------
Static Function PontuaISS(cCodISS)

If Len(AllTrim(cCodIss)) == 3
	cCodISS := Left(cCodISS, 1) + "." + SubStr(cCodISS,2)
Else
	cCodISS := Left(cCodISS, 2) + "." + SubStr(cCodISS,2)
EndIf 

Return cCodISS


//-----------------------------------------------------------------------
/*/{Protheus.doc} ListaMun
Função responsável pela listagem dos códigos de municípios que possuem código ISS com pontuação

@param aMun, array, Lista dos códigos de municípios que devem possuir código ISS pontuado

@author Roberto Soares
@since 10.05.2017
@version 1.0
/*/
//-----------------------------------------------------------------------
Static Function ListaMun(aMun)

// Lista os municípios que exigem pontuação no código do ISS
// Cada município que efetua a pontuação deve ser adicionado ao array para que sempre seja possível efetuar o processo de pontuação automática
// Ao incluir um código de município, utilizar apenas os 5 últimos dígitos
aAdd(aMun, "")

Return