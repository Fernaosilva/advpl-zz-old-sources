#include "protheus.ch"
#include "BPMRISCO.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShRisco   บAutor  ณMarcello            บFecha ณ 05/04/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                  บฑฑ
ฑฑบ          ณArtefatos/Especifico/Risco                                     บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                              บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShRisco From BPMShape
	Method New(oDocument,cImagem,cShape)
	Method DefValSh()
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura)
	Method VerShape()
	Method VerExec(oPainter, nWidth, nHeight)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShRisco
:New(oDocument,cImagem,cShape)

	::cTipo     := "05"
	::cSubTipo  := "00001"
	::cTitTipo  := "RISCO"
	::lSequFlux := .F.
Return

Method DefValSh() Class BPMShRisco
	::cText := ::RetValProp("NUMERO")
	::Update()
Return(Nil)

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShRisco
Return(Nil)

Method VerShape() Class BPMShRisco
	Local aMsg := {}
	Local cTit := ""
	
	If Empty(::RetValProp("NUMERO"))
		cTit := AllTrim(::cText)
		If Empty(cTit)
			cTit := AllTrim(::cTitTipo)
		Endif
		Aadd(aMsg,{::nID,cTit,STR0001,1}) //"Nใo foi informado o grau de risco."
	Endif
Return(aMsg)

Method VerExec(oPainter, nWidth, nHeight) Class BPMShRisco
Return()

//--Icone Atividade/Tarefa --
Class BPMIcRisco From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcRisco
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcRisco
	Local oShape
	
	oShape := BPMShRisco():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShRiscoFLX   บAutor  ณMarcello            บFecha ณ 05/04/2007  บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                     บฑฑ
ฑฑบ          ณArtefatos/Especifico/Risco                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShRiscoFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShRiscoFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	
	::cTipo     := "05"
	::cSubTipo  := "00001"
	::cTitTipo  := "RISCO"
	::lSequFlux := .F.
Return