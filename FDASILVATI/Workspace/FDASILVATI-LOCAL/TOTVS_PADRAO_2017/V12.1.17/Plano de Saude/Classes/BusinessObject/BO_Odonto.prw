#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

class BO_Odonto from BO_Guia
		
	method New() Constructor
	method getFace(cDente)
	method getDente(cFace)
		
endClass

method new() class BO_Odonto
return self

//-------------------------------------------------------------------
/*/{Protheus.doc} BO_Odonto
Somente para compilar a classe
@author Karine Riquena Limp
@since 25/05/2016
@version P12
/*/
//-------------------------------------------------------------------
Function BO_Odonto
Return

method getDente(cDente) class BO_Odonto
local cDescDente := ""
	// Dente e face quando e procedimento de consulta no odontologico.
	if !Empty(cDente)
		B04->( DbSetOrder(1) )//B04_FILIAL+B04_CODIGO+B04_TIPO
	    if B04->(MsSeek(XFILIAL("B04")+cDente))
			//BD6->BD6_DENREG := cDente 	
		    cDescDente := B04->B04_DESCRI 	//BD6->BD6_DESREG
		else
			cDescDente := ""					
		endIf
	endIf
return cDescDente

method getFace(cFace) class BO_Odonto	
local cDesFace := ""
	if !Empty(cFace)
		B09->( DbSetOrder(1) )//B09_FILIAL+B09_FADENT
		if B09->( msSeek(xFilial("B09")+cFace) )
			//BD6->BD6_FADENT := cFace
			cDesFace := B09->B09_FACDES 	//BD6->BD6_FACDES
		else
			cDesFace := ""
		endIf
	endIf
return cDesFace


