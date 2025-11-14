#Include 'Protheus.ch'

user function CTBCLRFLG()
local cCampo := ""

if CV3->CV3_LP == "9CN"

	cCampo := "BD7_LAPRO"
	
elseIf CV3->CV3_LP == "9CT"

	cCampo := "BD7_LA"
	
elseIf CV3->CV3_LP == "9A1"

	cCampo := "BM1_LAPRO"	

endIf

Return cCampo
