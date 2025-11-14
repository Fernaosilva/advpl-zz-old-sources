#INCLUDE "BPMTEXTO.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShTexto   บAutor  ณMarcello            บFecha ณ 08/08/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                  บฑฑ
ฑฑบ          ณArtefatos/label                                                บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                              บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShTexto From BPMShape
	Method New(oDocument,cImagem,cShape)
	Method DefValSh()
	Method DrawShape(oPainter,nWidth,nHeight)
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura)
	Method VerExec(oPainter, nWidth, nHeight)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShTexto
:New(oDocument,cImagem,cShape)

	::cTipo     := "05"
	::cSubTipo  := "00003"
	::cTitTipo  := "TEXTO"
	::lSequFlux := .F.
	::nWidth    := 50
	::nHeight   := 15
Return

Method DrawShape(oPainter, nWidth, nHeight) Class BPMShTexto
	// Inicio
	If Empty(::cText)
		oPainter:nBorderColor := CLR_WHITE
		oPainter:nBorderSize  := 1
		oPainter:nBorderStyle := 1
		oPainter:nBackStyle   := 1
		oPainter:nBackColor   := RGB(221,221,221)
	Else
		oPainter:nBorderColor := CLR_WHITE
		oPainter:nBorderSize  := 0
		oPainter:nBorderStyle := 0
		oPainter:nBackStyle   := 0
		oPainter:nBackColor   := RGB(221,221,221)
	Endif
	// Imagem
	oPainter:DrawRect(0,0,nWidth,nHeight)
	::VerExec(oPainter, nWidth, nHeight)
Return

Method DefValSh() Class BPMShTexto
	::cText := ::RetValProp("TEXTO")
	::Update()
Return(Nil)

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShTexto
Return(Nil)

Method VerExec(oPainter, nWidth, nHeight) Class BPMShTexto
Return()

//--Icone Atividade/Tarefa --
Class BPMIctexto From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIctexto
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIctexto
	Local oShape
	
	oShape := BPMShTexto():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:AltValProp("TEXTO","Texto",.T.)
	oShape:cText := STR0001 //"Texto"
	oShape:Update()
Return oShape