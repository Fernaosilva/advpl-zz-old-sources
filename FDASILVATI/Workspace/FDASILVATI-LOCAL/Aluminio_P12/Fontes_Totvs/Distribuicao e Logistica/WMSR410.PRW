#INCLUDE "PROTHEUS.CH"   


//-----------------------------------------------------------
/*/{Protheus.doc} WmsR401
Chama RdMake Impressao de Etiquetas de Embalagem 
Feito isso pois o AtuSx estava fechado e a funcao está como 
Function no AtuSx

@author  Leandro Paulino
@since   05/17/11
/*/
//-----------------------------------------------------------
Function WmsR410()                             
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		U_WMSR410A()
	Else
		WMSA391IMP()
	EndIf	
Return Nil	