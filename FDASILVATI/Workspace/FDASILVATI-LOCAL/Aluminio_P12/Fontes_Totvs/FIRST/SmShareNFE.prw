#Include 'Protheus.ch'

Function SmShareNFE(cLnkNFE, cLnkDANFE, cAlias)
Local nOrderId
Local oCiaShop
Local cError
Local aRet
Local lPedCSHP := .F.
Local oLic     := SmGetLicense()
Local nNumNF   := (cAlias)->(&(FPrefix(cAlias) + "_DOC"))
Local dDateNF  := (cAlias)->(&(FPrefix(cAlias) + "_EMISSAO"))
Local cTpNF    := (cAlias)->(&(FPrefix(cAlias) + "_TIPO"))
Local cSerie   := (cAlias)->(&(FPrefix(cAlias) + "_SERIE"))
Local cFImp    := (cAlias)->(&(FPrefix(cAlias) + "_FIMP"))
Local cChvNFE  := (cAlias)->(&(FPrefix(cAlias) + "_CHVNFE"))
Local cStatus  := (cAlias)->(&(FPrefix(cAlias) + "_STATUS"))
Local cAliasPd := Iif(cAlias == "SF1", "SC7", "SC5")

//Verificando se é um pedido da ciashop
dbSelectArea(cAliasPd)
dbSetOrder(2)
If dbSeek(xFilial(cAliasPd)+nNumNF+cSerie)
	lPedCSHP := !Empty((cAliasPd)->(&(FPrefix(cAliasPd) + "_CSHOPID")))
	nOrderId := Val((cAliasPd)->(&(FPrefix(cAliasPd) + "_CSHOPID")))
EndIf

//O tipo deve ser normal, não deve ser nota cancelada, e deve ser autorizada
If oLic:HasCiaShop() .And. cTpNF == "1" .And. lPedCSHP .And. cFImp == "S";
	.And. !Empty(cChvNFE) .And. cStatus != "2"
	oCiaShop := SmGetCiaShop()
	aRet := oCiaShop:PostInvoice(nOrderId, nNumNF + Alltrim(cSerie), dDateNF, cLnkNFE, cLnkDANFE,, @cError)
	//CONOUT("Tudo ok")
EndIf

Return Empty(cError)

