#INCLUDE "PROTHEUS.CH"
#INCLUDE "JURA204A.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} TJurEMail
CLASS TJurEMail

@author Felipe Bonvicini Conti
@since 10/03/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function __JurEMail() // Function Dummy
ApMsgInfo( 'JurEMail -> Utilizar Classe ao inves da funcao' )
Return NIL 

CLASS JurEMail
	
	Data cCliente
	Data cLoja
	Data cEMail
	Data aCods
	Data cBodyPadrao
	Data cBody
	Data aLines
	Data lPronto
	Data alRelats
	Data lEnviar
	Data lAchouC
	Data lAchouR
	Data cCodEsc
	Data cCodFat
	
	Method New(pcCliente, pcLoja, pcEMail, pcEscri, pcCodFat, pcBody)  CONSTRUCTOR
	Method Igual(pcEMail)
	Method GetEMail()
	Method SetEMail(pcEMail)
	Method GetCods(cTipo)
	Method AddCods(pcCodEscri, pcCodFat)
	Method GetBody()
	Method SetBody(pcBody)
	Method GetMacroLines()
	Method Substituir()
	Method GetRelatorio()
	Method addRelat(pcEscri, pcCodFat)
	Method GetRelat()  
	Method GetCliente()
	Method SetCliente(pcCliente)  
	Method GetLoja()  
	Method SetLoja(pcLoja)

ENDCLASS

METHOD New(pcCliente, pcLoja, pcEMail, pcEscri, pcCodFat, pcBody, palRelats) Class JurEMail
Default pcCliente := ""
Default pcLoja    := ""
Default pcEMail   := ""
Default pcEscri   := ""
Default pcCodFat  := ""
Default pcBody    := ""
Default palRelats := {.F., .F.} //{Rel_Fat, Rel_Carta}

	::cCliente    := pcCliente
	::cLoja       := pcLoja
	::cEMail      := pcEMail
	::aCods 	  := {}
	::cBodyPadrao := pcBody
	::cBody       := pcBody
    ::aLines	  := ::GetMacroLines()
	::lPronto     := .F.
	::alRelats    := palRelats
	::lEnviar     := .T.	
	::lAchouC     := .F.
	::lAchouR     := .F.
	::cCodEsc     := pcEscri
	::cCodFat     := pcCodFat
	aAdd(::aCods, {pcEscri, pcCodFat, ::addRelat(pcEscri, pcCodFat)})

  
Return Self

Method Igual(pcCliente, pcLoja, pcEMail) Class JurEMail
Return ::cCliente == pcCliente .And. ::cLoja == pcLoja .And. ::cEMail == pcEMail

Method GetCliente() Class JurEMail
Return Trim(::cCliente)

Method SetCliente(pcCliente) Class JurEMail
Return ::cCliente := pcCliente

Method GetLoja() Class JurEMail
Return Trim(::cCliente)

Method SetLoja(pcLoja) Class JurEMail
Return ::cLoja := pcLoja

Method GetEMail() Class JurEMail
Return Trim(::cEMail)

Method SetEMail(pcEMail) Class JurEMail
Return ::cEMail := pcEMail

Method GetCods(cTipo) Class JurEMail
Local xRet
Local nI
Default cTipo := 'S'

	Do Case
	Case Upper(cTipo) == 'A'
		xRet := ::aCods
	Case Upper(cTipo) == 'S'
		xRet := ""
		For nI := 1 to Len(::aCods)
			xRet += ::aCods[nI][1]+" / "+::aCods[nI][2] + CRLF
		Next
	End Case

Return xRet

Method AddCods(pcCodEscri, pcCodFat) Class JurEMail
Return aAdd(::aCods, {pcCodEscri, pcCodFat, ::addRelat(pcCodEscri, pcCodFat)})

Method GetBody() Class JurEMail
Return ::cBody

Method SetBody(pcBody) Class JurEMail
Return ::cBody := pcBody

Method GetMacroLines() Class JurEMail
Local aRet   := {}
Local cCorpo := ::cBody
Local nIni, nFim

	While At(CHR(165), cCorpo) >0 
		nIni := At(CHR(165), cCorpo)+1
		nFim := At(CHR(166), cCorpo)

		aAdd(aRet, SubString(cCorpo, nIni, nFim-nIni) )
		cCorpo := StrTran( cCorpo, CHR(165)+aRet[Len(aRet)]+CHR(166), "" )
	End
	
Return aRet

Method Substituir() Class JurEMail
Local aArea     := GetArea()
Local aAreaNXA  := NXA->(GetArea())
Local nQtd      := Len(::aCods)
Local nQtdLines := Len(::aLines)
Local cMacro    := ""
Local cCampo 	:= ""
Local cValor    := ""
Local xValor    
Local nI, nY, nIni, nFim

	If nQtdLines > 0

		NXA->(DBSetOrder(1))
		For nI := 1 to nQtd
			If NXA->(DBSeek(xFILIAL('NXA') + ::aCods[nI][1] + ::aCods[nI][2]))
	
				For nY := 1 to nQtdLines
					
					cMacro := ::aLines[nY]
					While At(CHR(171), cMacro) > 0
						nIni   := At(CHR(171), cMacro)+1
						nFim	 := At(CHR(187), cMacro)
						cCampo := SubString(cMacro, nIni, nFim-nIni)
						
						If JURX3INFO( cCampo, "X3_CONTEXT" ) != "V"
						   If ValType(NXA->(&cCampo)) == 'N'
								cValor := AllTrim(Transform(NXA->(&cCampo), PesqPict("NXA",cCampo)))
							ELseIf ValType(NXA->(&cCampo)) == 'D'
							    cValor := DToC(NXA->(&cCampo))
							Else
								cValor := NXA->(&cCampo)
							EndIF
						Else
							xValor := &(JURX3INFO( cCampo, "X3_INIBRW" ))
							
							If ValType(xValor) == 'N'
								cValor := AllTrim(Transform(xValor,'@E 99,999,999,999.99'))
							ELseIf ValType(xValor) == 'D'
						    	cValor := DToC(xValor)
							Else
								cValor := xValor
							EndIF
						EndIf
												
						cMacro := StrTran( cMacro, CHR(171)+cCampo+CHR(187), cValor )
					End
					::cBody := StrTran(::cBody, CHR(165)+::aLines[nY]+CHR(166), cMacro + CRLF + CHR(165)+::aLines[nY]+CHR(166))
	
				Next

			EndIf
		Next

		For nI := 1 to nQtdLines
			::cBody := StrTran(::cBody, CHR(165)+::aLines[nI]+CHR(166), "")
		Next	

	EndIF

	::lPronto := .T.

	RestArea(aAreaNXA)
	RestArea(aArea)

Return ::lPronto

Method addRelat(pcEscri, pcCodFat) Class JurEMail
Local aRet       := {}
Local cRoot2     := GetSrvProfString("RootPath","")
Local cRoot      := SuperGetMV("MV_JIMGFT ", , cRoot2)
Local cPastaFat  := SuperGetMV("MV_JPASFAT",,"")
Local cRel_Fat   := STR0005+"_("+Trim(pcEscri)+"-"+Trim(pcCodFat)+").pdf"  // Relatorio_
Local cRel_Carta := STR0006+"_("+Trim(pcEscri)+"-"+Trim(pcCodFat)+").pdf"     // Carta_

cPastaFat := IIf(Left(cPastaFat, 1 ) == '\', cPastaFat, "\" + cPastaFat)
cPastaFat := IIf(Right(cPastaFat, 1) == '\', cPastaFat, cPastaFat + "\")

If ::alRelats[1]
	If File(cRoot + cPastaFat + cRel_Fat)
		aAdd(aRet, cPastaFat + cRel_Fat)
		::lAchouR := .T.
	EndIF
Endif

If ::alRelats[2]
	If File(cRoot + cPastaFat + cRel_Carta)
		aAdd(aRet, cPastaFat + cRel_Carta)
		::lAchouC := .T.
	EndIF
Endif

If !::lAchouR .And. ::lAchouC .And. ::alRelats[1] .And. ::alRelats[2]
	If !ApMsgYesNo(STR0001+pcEscri+"/"+pcCodFat+STR0003) //"O Relatório de Faturamento não existe para: Deseja enviar assim mesmo? "
		::lEnviar := .F.
	Endif
	
elseif ::lAchouR .And. !::lAchouC .And. ::alRelats[2] .And. ::alRelats[2]
	If !ApMsgYesNo(STR0002+pcEscri+"/"+pcCodFat+STR0003) //"O Relatório de Carta de Cobrança não existe para: Deseja enviar assim mesmo? "
		::lEnviar := .F.
	Endif
	
elseif !::lAchouR .And. ::alRelats[1] .And. !(::alRelats[2])
	MsgStop(STR0001+pcEscri+"/"+pcCodFat) //"O Relatório de Faturamento não existe para: "
	::lEnviar := .F.
	
elseif !::lAchouC .And. !(::alRelats[1]) .And. ::alRelats[2]
	MsgStop(STR0002+pcEscri+"/"+pcCodFat) //"O Relatório de carta de cobrança não existe para: "
	::lEnviar := .F.
	
elseif !::lAchouC .And. !::lAchouR .And. ::alRelats[1] .And. ::alRelats[2]
	MsgStop(STR0004+pcEscri+"/"+pcCodFat) //"O Relatório de carta de cobrança não existe para: "
	::lEnviar := .F.
Endif

Return aRet


Method GetRelat() Class JurEMail
Local cRet := ""
Local nI

If ::alRelats[1] .And. ::lAchouR// Faturamento
	For nI := 1 to Len(::aCods)
		cRet += ::aCods[nI][3][1]+"; "
	Next
EndIF

If ::alRelats[2] .And. ::lAchouC // Carta
	For nI := 1 to Len(::aCods)
		if Len(::aCods[nI][3]) > 1
			cRet += ::aCods[nI][3][2]+"; "
		Else
			cRet += ::aCods[nI][3][1]+"; "
		Endif
		
	Next
EndIF


Return cRet