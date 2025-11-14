#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma    ³AjSXAPT    ºAutor    ³Inovação - RH       º Data ³  29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ DATA      ³ Chamado     ³  MOTIVO DA ALTERACAO                ³±±
±±ºGabriel A.  ³11/07/2016 ³TVKL10       ³Ajuste no valid do campo REP_CC.     ³±±
±±³            ³           ³             ³                                     ³±±
±±³            ³           ³             ³                                     ³±±
±±³Oswaldo L   ³27-04-17   ³DRHPONTP300  ³Entre os dias 24-04-17 e 26-04-17    ³±±
±±³            ³           ³             ³baixamos os fontes do TFS das pastas ³±±
±±³            ³           ³             ³MAIN, 12.1.14 e 12.1.16. Conforme    ³±±
±±³            ³           ³             ³solicitado fizemos merge delas,depois³±±
±±³            ³           ³             ³removemos alteracoes em SX           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍ±±ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main function APTLoad()

	Local lRet := .T.

	lRet := fChkConv12()
	If !lRet
		Return
	Endif
	
	dbSelectArea("SX3")
	SX3->( dbSetOrder(2))
	If SX3->( dbSeek("REH_OBS") )
		If Alltrim(SX3->X3_RELACAO) <> 'IF(!INCLUI,MSMM(REH->REH_COBS,80,,,,,,,,"RE6"),"")'
			Reclock( "SX3", .F. )
			X3_RELACAO	:=	'IF(!INCLUI,MSMM(REH->REH_COBS,80,,,,,,,,"RE6"),"")'
			SX3->(MsUnlock())
		EndIf
	EndIf

Return (.T.)

