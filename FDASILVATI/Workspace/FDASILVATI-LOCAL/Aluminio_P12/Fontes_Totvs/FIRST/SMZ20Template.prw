#Include 'Protheus.ch'

Function SmZ20Template()
Local oLic := SmGetLicense()

If oLic:nProdId == 18 .And. SmCanTemplate("Z20")
	SmArrTemplate("Z20", template())
EndIf

Return

Static Function template()
Local aPar := GetMV("MV_NUMNF", .F., "1=000000001;PDV=000000001;=000000001")
Local aRet := {{"Z20_SERIE", "Z20_FIN", "Z20_PROX", "Z20_ATIVO"}}
Local nLen
Local nI

aPar := Split(aPar, ";",, {|c| Split(c, "=")})
nLen := Len(aPar)

For nI := 1 To nLen
	If Len(aPar[nI]) > 1
		aAdd(aRet, {aPar[nI, 1], IIF(!Empty(aPar[nI, 1]) .And. IsNumeric(aPar[nI, 1]), "3", "2"), aPar[nI, 2], "1"})
	EndIf
Next

FWFreeObj(aPar)
Return aRet