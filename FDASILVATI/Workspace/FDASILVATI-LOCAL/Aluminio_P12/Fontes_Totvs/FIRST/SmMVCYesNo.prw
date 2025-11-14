#Include 'Protheus.ch'

Function SmMVCYesNo(oModel, cMsg, lDefault)
Local lRet := IIF(lDefault == nil, .t., lDefault)

If GetRemoteType() != -1 .and. (oModel == nil .Or. !Empty(oView := FWViewActive()))
	//esta pergutna só se faz a partir de views do próprio modelo
	lRet := (oModel == nil .Or. oView:GetModel():GetId() == oModel:GetId()) .And. MsgYesNo(cMsg)
EndIf

Return lRet