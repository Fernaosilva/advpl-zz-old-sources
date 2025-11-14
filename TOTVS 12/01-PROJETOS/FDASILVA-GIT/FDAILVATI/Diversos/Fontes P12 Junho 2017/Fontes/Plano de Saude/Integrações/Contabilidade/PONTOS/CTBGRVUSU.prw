#Include 'Protheus.ch'

user function CtbGrvUsu()
local cCampo 		:= ''
local lBD7_CHVPRO 	:= BD7->(fieldPos('BD7_CHVPRO')) > 0 
local lBD7_DTPRO	:= BD7->(fieldPos('BD7_DTPRO'))  > 0

local lBD7_CHVLA	:= BD7->(fieldPos('BD7_CHVLA'))  > 0 
local lBD7_DTLA		:= BD7->(fieldPos('BD7_DTLA')) 	 > 0 

if CV3->CV3_LP == "9CN" .and. lBD7_CHVPRO .and. lBD7_DTPRO
	
	if allTrim(CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)) == allTrim(BD7->BD7_CHVPRO)

		BD7->(recLock("BD7",.f.))
			BD7->BD7_LAPRO 	:= ''
			BD7->BD7_DTPRO	:= stod('')
			BD7->BD7_CHVPRO := ''
		BD7->(msUnLock())
		
	endIf
	
endIf
	
if CV3->CV3_LP == "9CT" .and. lBD7_CHVLA .and. lBD7_DTLA
		
	if allTrim(CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)) == allTrim(BD7->BD7_CHVLA)

		BD7->(recLock("BD7",.f.))
			BD7->BD7_LA  	:= ''
			BD7->BD7_DTLA 	:= stod('')
			BD7->BD7_CHVLA  := ''
		BD7->(msUnLock())
	
	endIf
	
endIf

Return cCampo
