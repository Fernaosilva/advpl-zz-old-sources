#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShAND   บAutor  ณMarcello            บFecha ณ 11/04/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                บฑฑ
ฑฑบ          ณGateway/and                                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Desenhador                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShAND From BPMShape
	Method New(oDocument,cImagem,cShape) CONSTRUCTOR
	Method VerConex()
	Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura)
EndClass

Method New(oDocument,cImagem,cShape) Class BPMShAND
:New(oDocument,cImagem,cShape)

	::cTipo    := "03"
	::cSubTipo := "03000"
	::cTitTipo := "AND"
	::aCnxSai  := {}
	::aValCnx  := {"F","T"}
	::nCnxPad  := 2
Return

Method VerConex() Class BPMShAND
	Local aConecs := {}
	Local nG      := 0
	Local nH      := 0
	
	::aCnxSai := {}
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPara simular a sincronizacao, cria-se uma "conexao falsa" para a    ณ
	//ณpropria atividade e para as demais, somente "conexoes verdadeiras". ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Aadd(::aCnxSai,{::nID,1})		//conexao falsa
	For nH := 1 To Len(::aPtoCnx)
		aConecs := ::GetDestShapes(nH)
		For nG := 1 To Len(aConecs)
			If aConecs[nG]:lSequFlux
				Aadd(::aCnxSai,{aConecs[nG]:nID,2})		//conexao verdadeira
			Endif
		Next
	Next
Return(.T.)

Method DefAnexos(oBarBtn,oFolder,oBrwAnx,lLeitura) Class BPMShAND
Return(Nil)

//--Icone Atividade/Tarefa --
Class BPMIcAND From BPMIcone
	Method New(oControl,cTexto,cImagem,cShape) CONSTRUCTOR
	Method CreateShape(oDocument)
EndClass

Method New(oControl,cTexto,cImagem,cShape) Class BPMIcAND
:New(oControl,cTexto,cImagem,cShape)
Return Self

Method CreateShape(oDocument) Class BPMIcAND
	Local oShape
	
	oShape := BPMShAND():New(oDocument,::cImagem,::cShape)
	oShape:nID   := oDocument:GerIDSh()
	oShape:nIDObj:= oShape:nID
	oShape:Update()
Return oShape

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMShANDFLXบAutor  ณMarcello            บFecha ณ 14/03/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMetodos e propriedades para a classe do shape                บฑฑ
ฑฑบ          ณGateway/and                                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Execucao do fluxo                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMShANDFlx From BPMShapeFlx
	Method New(cProc,cVersao,cAtividade) CONSTRUCTOR
	Method Executar()
EndClass

Method New(cProc,cVersao,cAtividade) Class BPMShANDFlx
	::NewShFlx(cProc,cVersao,cAtividade)
	
	::cTipo    := "03"
	::cSubTipo := "03000"
	::cTitTipo := "AND"
Return

Method Executar() Class BPMShANDFlx
	Local xRet      := Nil
	Local nG        := 0
	Local cFilIPA   := ""
	Local cQuery    := ""
	Local cAtivid   := ""
	Local cAliasIPA := ""
	Local cFuncao   := ""
	Local cID       := ""
	Local aArea     := {}
	                     
	If !empty( cFuncao := AllTrim( ::RetValProp("CONDICAO") ) )
		xRet := ::ExecFunc("CONDICAO",cFuncao)
	Else
		xRet := .T.
		cID := StrZero(::nID,TamSX3("IP9_ATIVID")[1])
		For nG := 1 To Len(::aCnxChg)
			If ::aCnxChg[nG,1] <> cID
				If nG == 1
					cAtivid := "("
				Else
					cAtivid += ","
				Endif
				cAtivid += "'" + ::aCnxChg[nG,1] + "'"
			Endif
		Next
		If !Empty(cAtivid)
			aArea := GetArea()
			cAtivid += ")"
			cFilIPA := xFilial("IPA")
			cAliasIPA := GetNextAlias()
			cQuery := "select IPA_DATAF,IPA_HORAF from " + RetSQLName("IPA")
			cQuery += " where IPA_PROC = '" + ::cProc   + "'"
			cQuery += " and IPA_VRPROC = '" + ::cVersao + "'"
			cQuery += " and IPA_ATIVID in " + cAtivid
			cQuery += " and D_E_L_E_T_=''"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPA,.F.,.T.)
			xRet := (cAliasIPA)->(!Eof())
			While (cAliasIPA)->(!Eof()) .And. xRet
				xRet := !Empty((cAliasIPA)->IPA_DATAF) .And. !Empty((cAliasIPA)->IPA_HORAF)
				(cAliasIPA)->(DbSkip())
			Enddo
			DbSelectArea(cAliasIPA)
			DbCloseArea()
			RestArea(aArea)
		Else
			xRet := .T.
		Endif
	Endif
		
Return(xRet)
