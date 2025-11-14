#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShAnotacaoบAutor  ณMarcello            บFecha ณ 05/04/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                  บฑฑ
ฑฑบ          ณArtefatos/Anotacao                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                              บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShAnotacao From BPMShape
	Method New(oDocument,cImagem,cShape)
	Method DefValSh()
	Method DrawShape(oPainter,nWidth,nHeight)
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura)
	Method VerExec(oPainter, nWidth, nHeight)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShAnotacao
:New(oDocument,cImagem,cShape)

	::cTipo     := "05"
	::cSubTipo  := "02000"
	::cTitTipo  := "ANOTACAO"
	::lSequFlux := .F.
Return

Method DrawShape(oPainter, nWidth, nHeight) Class BPMShAnotacao
	// Inicio
	oPainter:nBorderColor := CLR_WHITE
	oPainter:nBorderSize := 1
	oPainter:nBorderStyle := 1
	oPainter:nBackStyle := 1
	oPainter:nBackColor := RGB(221,221,221)
	// Imagem
	oPainter:DrawRect(0,0,nWidth,nHeight)
	//
	oPainter:nBorderColor := CLR_BLACK
	oPainter:DrawPoly({{0,0},{nWidth,0}})
	oPainter:DrawPoly({{0,nHeight},{nWidth,nHeight}})
	oPainter:nBorderSize := 2
	oPainter:DrawPoly({{0,0},{0,nHeight}})
	::VerExec(oPainter, nWidth, nHeight)
Return

Method DefValSh() Class BPMShAnotacao
	::cText := ::RetValProp("COMENTARIO")
	::Update()
Return(Nil)

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShAnotacao
Return(Nil)

Method VerExec(oPainter, nWidth, nHeight) Class BPMShAnotacao
Return()

//--Icone Atividade/Tarefa --
Class BPMIcAnotacao From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcAnotacao
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcAnotacao
	Local oShape
	
	oShape := BPMShAnotacao():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShAnotacaoFLXบAutor  ณMarcello            บFecha ณ 05/04/2007  บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                     บฑฑ
ฑฑบ          ณArtefatos/Anotacao                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShAnotacaoFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShAnotacaoFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	
	::cTipo     := "05"
	::cSubTipo  := "02000"
	::cTitTipo  := "ANOTACAO"
	::lSequFlux := .F.
Return