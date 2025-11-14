#INCLUDE "BPMXOR.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMSHXOR   บAutor  ณMarcello            บFecha ณ 14/03/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                บฑฑ
ฑฑบ          ณGateway/xor (dado)                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShXOR From BPMShape
	Method New(oDocument,cImagem,cShape) CONSTRUCTOR
	Method DefConex(oFolder,lLeitura)
	Method AdicConex()
	Method VerShape()
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShXOR
:New(oDocument,cImagem,cShape)

	::cTipo    := "03"
	::cSubTipo := "01001"
	::cTitTipo := "XOR_DADO"
	::aCnxSai  := {}
	::aValCnx  := {"F","T"}
	::nCnxPad  := 2
Return

Method DefConex(oFolder,lLeitura) Class BPMShXor
	Local oScrCnx
	Local oPnlCnx
    Local oPnl
    Local aArea   := {}
    Local aIP6    := {}
	Local aConecs := {}
	Local aCnxSai := {}
	Local nG      := 0
	Local nH      := 0
	Local nCnx    := 0
	Local nPos    := 0
	Local cTexto  := ""
	
	Default lLeitura := .F.		//(::oDoc:oParent:cClasse == "BPMVIEWER")
	
	oFolder:AdicPnl("CONEX",STR0001) //"Conex๕es"
	oScrCnx := TScrollBox():New(oFolder:RetPnl("CONEX"),00,00,170,200,.T.,.F.,.F.)
	oScrCnx:nClrPane := RGB(206,206,206)
	oScrCnx:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlCnx := TPanel():New(00,00,,oScrCnx,,,,,RGB(221,221,221),210,20,.F.,.F.)
	aCnxSai := AClone(::aCnxSai)
	::aCnxSai := {}
	nLin := 01
	For nH := 1 To Len(::aPtoCnx)
		aConecs := ::GetDestShapes(nH)
		For nG := 1 To Len(aConecs)
			If aConecs[nG] <> Nil
				cTexto := AllTrim(aConecs[nG]:cText)
				If Empty(cTexto)
					aArea := GetArea()
					aIP6 := IP6->(GetArea())
					IP6->(DbSetORder(1))
					If IP6->(MsSeek(xFilial("IP6") + aConecs[nG]:cShape))
						cTexto := AllTrim(IP6->IP6_NOME) + " (ID " + AllTrim(Str(aConecs[nG]:nID)) + ")"
					Else
						cTexto := STR0002 //"Sem denomina็ใo"
					Endif
					RestArea(aIP6)
					RestArea(aArea)
				Endif
				nPos := Ascan(aCnxSai,{|cnx| cnx[1] == aConecs[nG]:nID})
				If nPos == 0
					Aadd(::aCnxSai,{aConecs[nG]:nID,0})
				Else
					Aadd(::aCnxSai,{aConecs[nG]:nID,aCnxSai[nPos,2]})
				Endif
				nCnx++
				oPnl := TPanel():New(nLin,01,,oScrCnx,,,,,If(nCnx%2 == 1,RGB(206,206,206),RGB(221,221,221)),5,5,.F.,.F.)
					oPnl:Align := CONTROL_ALIGN_TOP
					oPnl:nHeight := 60
				nLin += 30
				::AdicConex(oPnl,Len(::aCnxSai),cTexto,lLeitura)
			Endif
		Next
	Next
	oPnlCnx:nHeight := Max(oPnlCnx:nHeight,(oScrCnx:nHeight+20))
	oPnlCnx:Align := CONTROL_ALIGN_TOP
Return(Nil)

Method AdicConex(oPnl,nG,cTexto,lLeitura) Class BPMShXOR
	Local oSay
	Local oRadio
	
	oSay   := TSay():New(02,02,{|| cTexto},oPnl,,,,,,.T.,RGB(0,0,0),RGB(166,202,240),200,10,,,,,,)
	oRadio := TRadMenu():New(10,02,{STR0003,STR0004},{|u| If(PCount()>0,::aCnxSai[nG,2]:=u,::aCnxSai[nG,2])},oPnl,,,,,,,{|| !lLeitura},100,10,,,.T.,.T.) //"Falsa"###"Verdadeira"
Return

Method VerShape() Class BPMShXOR
	Local aMsg    := {}
	Local aConecs := {}
	Local aCnx    := {}
	Local cTit    := ""
	Local nH      := 0
	Local nLenCnx := 0
	Local nCnx    := 0
	
	cTit := AllTrim(::cText)
	If Empty(cTit)
		cTit := AllTrim(::cTitTipo)
	Endif	
	For nH := 1 To Len(::aPtoCnx)
		aCnx := ::GetDestShapes(nH)
		If !Empty(aCnx)
			Aadd(aConecs,aClone(aCnx))
		Endif
	Next
	If Empty(aConecs)
		Aadd(aMsg,{::nID,cTit,STR0006,3})		//"Nใo hแ conex๕es (saํdas) para continua็ใo do fluxo."
	Else
		nH   := 0
		nCnx :=0
		aCnx := Array(Len(::aValCnx)+1)	// +1 para a conexao sem definicao
		Afill(aCnx,0)
		nLenCnx := Len(::aCnxSai)
		While nH < nLenCnx
			nH++
			aCnx[::aCnxSai[nH,2]+1]++
		Enddo
		If aCnx[1] > 0
			Aadd(aMsg,{::nID,cTit,STR0007,3})		//"Hแ conex๕es sem defini็ใo do seu valor (verdadeiro/falso)"
		Endif
		nH := Ascan(aCnx,nLenCnx)
		If nH > 0 .And. nH <> 1
			Aadd(aMsg,{::nID,cTit,STR0005,3}) //"Todas as conex๕es estใo definidas com o mesmo valor"
		Endif
	Endif
Return(aMsg)

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShXOR
Return(Nil)

//--Icone Atividade/Tarefa --
Class BPMIcXOR From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcXOR
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcXOR
	Local oShape
	
	oShape := BPMShXOR():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:cText := "ID " + Alltrim(Str(oShape:nID))
	oShape:AltValProp("TITULO",oShape:cText,.F.)
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMSHXORFLXบAutor  ณMarcello            บFecha ณ 14/03/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                บฑฑ
ฑฑบ          ณGateway/xor (dado)                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShXorFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
	Method Executar(oAtiv)
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShXorFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	::cTipo    := "03"
	::cSubTipo := "01001"
	::cTitTipo := "XOR_DADO"
Return

Method Executar(oAtiv) Class BPMShXorFlx
	Local xRet      := Nil
	Local cFuncao   := ""
	                     
	cFuncao := AllTrim(::RetValProp("CONDICAO"))
	xRet    := ::ExecFunc("CONDICAO",cFuncao)
Return(xRet)