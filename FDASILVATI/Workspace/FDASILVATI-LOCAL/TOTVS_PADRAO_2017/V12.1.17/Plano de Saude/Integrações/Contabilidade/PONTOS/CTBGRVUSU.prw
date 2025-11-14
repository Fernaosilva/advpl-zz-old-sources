#Include 'Protheus.ch'

user function CtbGrvUsu()
local cCampo 		:= ''
local lBD7_CHVPRO 	:= BD7->(fieldPos('BD7_CHVPRO')) > 0 
local lBD7_DTPRO	:= BD7->(fieldPos('BD7_DTPRO'))  > 0

local lBD7_CHVLA	:= BD7->(fieldPos('BD7_CHVLA'))  > 0 
local lBD7_DTLA		:= BD7->(fieldPos('BD7_DTLA')) 	 > 0 
local lBD7_TPEVCT   := BD7->(fieldPos("BD7_TPEVCT")) > 0

local lBM1_CHVPRO	:= BM1->(fieldPos('BM1_CHVPRO'))  > 0 
local lBM1_DTPRO	:= BM1->(fieldPos('BM1_DTPRO'))   > 0 

if CV3->CV3_LP == "9CN" .and. lBD7_CHVPRO .and. lBD7_DTPRO .and. lBD7_TPEVCT
	
	if allTrim(CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)) == allTrim(BD7->BD7_CHVPRO)

		BD7->(recLock("BD7",.f.))
			BD7->BD7_LAPRO 	:= ''
			BD7->BD7_DTPRO	:= stod('')
			BD7->BD7_CHVPRO := ''
			BD7->BD7_TPEVCT := ''
		BD7->(msUnLock())
		
	endIf
	
endIf
	
if CV3->CV3_LP == "9CT" .and. lBD7_CHVLA .and. lBD7_DTLA .and. lBD7_TPEVCT
		
	if allTrim(CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)) == allTrim(BD7->BD7_CHVLA)

		BD7->(recLock("BD7",.f.))
			BD7->BD7_LA  	:= ''
			BD7->BD7_DTLA 	:= stod('')
			BD7->BD7_CHVLA  := ''
			BD7->BD7_TPEVCT := ''
		BD7->(msUnLock())
	
	endIf
	
endIf

if CV3->CV3_LP == "9A1" .and. lBM1_CHVPRO .and. lBM1_DTPRO
	
	if SE1->(E1_PLNUCOB + E1_PREFIXO + E1_NUM) <> BM1->(BM1_PLNUCO + BM1_PREFIX + BM1_NUMTIT) .or. !empty(SE1->E1_LA)
		
		SE1->(dbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		if SE1->( msSeek( xFilial('SE1') + BM1->(BM1_PREFIX + BM1_NUMTIT) ) ) .and. !empty(SE1->E1_LA)
			
			SE1->(recLock("SE1",.f.))
				SE1->E1_LA := ''
			SE1->(msUnLock())
			
		endIf
		
	endIf	
	
	if allTrim(CT2->(dtos(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC)) == allTrim(BM1->BM1_CHVPRO)

		BM1->(recLock("BM1",.f.))
			BM1->BM1_LAPRO 	:= ''
			BM1->BM1_DTPRO	:= stod('')
			BM1->BM1_CHVPRO := ''
		BM1->(msUnLock())
		
	endIf
	
endIf

Return cCampo
