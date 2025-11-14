#INCLUDE 'Protheus.ch'

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/{Protheus.doc} STDPayment
Retorna um array com as formas de pagamento cadastradas no DE/PARA
@param   	cTpForm
@author  	Fábio S. dos Santos
@version 	P12
@since   	02/04/2018
@return  	aRet
@obs     
@sample
/*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Function STDPayment(cTpForm)
Local aArea		:= GetArea()
Local aRet		:= {}
Local cFilMHI	:= ""

MHI->(DbSetOrder(1))
If MHI->(DbSeek(xFilial("MHI")+cTpForm))
	cFilMHI := MHI->MHI_FILIAL

	While !MHI->(EOF()) .AND. cFilMHI == MHI->MHI_FILIAL .And. cTpForm == AllTrim(MHI->MHI_FRMPRI)
		
		Aadd(aRet,AllTrim(MHI->MHI_FRMTRO) + " - " + POSICIONE( "SX5", 1, xFilial( "SX5" ) + "24"+ MHI->MHI_FRMTRO, "X5_DESCRI" ))
		
		MHI->(DbSkip())
	End
EndIf

RestArea(aArea)

Return aRet