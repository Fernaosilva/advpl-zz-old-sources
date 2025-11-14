#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ATUASC7

Inicialização dos itens Fiscais

@author Allan Constantino Bonfim
@since 28/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function ATUASC7(cCodPessoa) 
Local aArea     := GetArea()
Default cCodPessoa := SC7->C7_PESSOA

If Type("aRelImp") <> "A"
	aRelImp := MaFisRelImp("MT100", {"SC7", "SC8", "SWN"})
EndIf

If !MaFisFound("NF")
	MaFisIni(cCodPessoa, "F", "N", Nil, aRelImp,, .T.)					
EndIf

RestArea(aArea)
Return .T.