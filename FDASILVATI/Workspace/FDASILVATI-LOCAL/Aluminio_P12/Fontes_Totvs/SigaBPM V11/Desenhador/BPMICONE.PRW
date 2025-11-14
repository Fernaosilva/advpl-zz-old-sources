#include "protheus.ch"

Class BPMIcone From TDGiShapeicon
	Data cShape
	Data cImagem 
	
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcone
:New(oControl)

	Local oImg
	Local cImg := ""
	
	cImagem := AllTrim(cImagem)
	cImg    := "ic_" + cImagem
	oImg := TBitmap():New(00,00,100,100,,,.T.,oControl,,,,.F.,,,,,.T.,,)
	oImg:Hide()
	oImg:SetBmp(cImg)
	If Empty(oImg:cResName)
		cImg := cImagem
	Endif
	oImg := Nil
	::cShape  := cShape
	::cText   := Lower(AllTrim(cTexto))
	::cIcon   := cImg
	::cImagem := cImagem
Return Self

Method CreateShape(oDocument) Class BPMIcone
	Local oShape
	
	oShape := BPMShape():New(oDocument,::cImagem,::cShape)
	oShape:Update()
Return oShape