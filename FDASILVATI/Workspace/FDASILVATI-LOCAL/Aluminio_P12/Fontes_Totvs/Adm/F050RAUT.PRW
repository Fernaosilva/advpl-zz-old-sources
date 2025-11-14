#include "protheus.ch"

User Function F050RAUT()
Local lPrjCni := FindFunction("PRJCNI") 
Local nRadio		:= 2
Local cCodRateio	:= FRZ->FRZ_RATEIO
Local cHistorico	:= FRZ->FRZ_HIST
Local cDebito		:= ''
Local cCredito	:= ''
If lPrjCni
	aRet:={	nRadio,cCodRateio,cHistorico,cDebito,cCredito}
EndIf

Return(aRet) //{Valor do Rateio,Flag com a tela de opções do rateio}..