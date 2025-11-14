#include "Protheus.ch"

Function TMSAO25()

Local lContDef := .T.
Local lOpca := .F.
Local oDlgVec

Local cDeCodVei := Replicate(" ",Len(DA3->DA3_COD))
Local cAteCodVei := Replicate("Z",Len(DA3->DA3_COD))
Local cDeRastreador := Replicate(" ",Len(DA3->DA3_TIPRAS))
Local cAteRastreador := Replicate("Z",Len(DA3->DA3_TIPRAS))
Local _dDatAbeDe  := dDataBase
Local _dDatAbeAte := dDataBase

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//| Inicia Montagem Consulta Posicao por Veiculo                                                               |
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸

While lContDef

DEFINE MSDIALOG oDlgVec TITLE "Veiculos" FROM 0,0 TO 160,500 OF oMainWnd PIXEL 

	@020,005 SAY "Veiculo De: " SIZE 060,006 OF oDlgVec Pixel
	@020,050 MsGet cDeCodVei F3 "DA3" Picture("@!") Size 50,6 When .T. OF oDlgVec Pixel
	
	@020,130 SAY "Veiculo Ate: " SIZE 060,006 OF oDlgVec Pixel
	@020,180 MsGet cAteCodVei F3 "DA3" Picture("@!") Size 50,6 When .T. OF oDlgVec Pixel

	@040,005 SAY "Rastreador De: " SIZE 060,006 OF oDlgVec Pixel
	@040,050 MsGet cDeRastreador F3 "LB" Picture("@!") Size 50,6 When .T. OF oDlgVec Pixel
	
	@040,130 SAY "Rastreador Ate: " SIZE 060,006 OF oDlgVec Pixel
	@040,180 MsGet cAteRastreador F3 "LB" Picture("@!") Size 50,6 When .T. OF oDlgVec Pixel
	
	@060,005 SAY "Dt. Posicao de: " SIZE 060,006 OF oDlgVec Pixel
	@060,050 MsGet _dDatAbeDe Size 50,6 When .T. OF oDlgVec Pixel
	
	@060,130 SAY "Dt. Posicao Ate: " SIZE 060,006 OF oDlgVec Pixel
	@060,180 MsGet _dDatAbeAte  Size 50,6 When .T. OF oDlgVec Pixel
	
	ACTIVATE MSDIALOG oDlgVec CENTERED ON INIT EnchoiceBar(oDlgVec,{|| lOpca := .T., oDlgVec:End()},{|| lOpca := .F., oDlgVec:End()},,)	

   IF lOpca
		TMO20DPO(,.T.,cDeCodVei,cAteCodVei,cDeRastreador,cAteRastreador,_dDatAbeDe,_dDatAbeAte)
		lOpca := .F.
	Else
		lContDef := .F.		
	EndIF

EndDo	
Return