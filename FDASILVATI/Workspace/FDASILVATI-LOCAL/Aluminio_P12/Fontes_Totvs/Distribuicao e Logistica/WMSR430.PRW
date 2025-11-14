#INCLUDE "PROTHEUS.CH"   

//-----------------------------------------------------------
/*/{Protheus.doc} WmsR430
Chama RdMake Impressao de Etiquetas de Embalagem
Feito isso pois o AtuSx estava fechado e a funcao está como 
Function no AtuSx  

@author  Leandro Paulino
@since   05/17/11
/*/
//-----------------------------------------------------------
Function WmsR430(cVolume,lMontagem)
	U_WMSR430A (cVolume,lMontagem)
Return Nil