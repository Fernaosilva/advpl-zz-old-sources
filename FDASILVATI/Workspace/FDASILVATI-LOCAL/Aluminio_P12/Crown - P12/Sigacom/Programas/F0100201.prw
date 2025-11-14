#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100201
// Param         : uParam
// Return        : 
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 05/06/15 | eduardo.hubsch    | Realiza a gravação de TAGs                  | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
user function F0100201()
	Local aArea	:= GetArea()
	Local aAreaSDS	:= SDS->(GetArea())
	Local aAreaSDT	:= SDT->(GetArea())
	Local aAreaSC7	:= SC7->(GetArea())
	Local aAreaZA0	:= ZA0->(GetArea())
	Local cDoc		:= PARAMIXB[1]
	Local cSerie	:= PARAMIXB[2]
	Local cCodigo	:= SDS->DS_FORNEC
	Local cLoja		:= SDS->DS_LOJA
	Local oXML		:= PARAMIXB[5]
	Local cChave	:= ""
	Local cCNPJ		:= ""
	Local cPed		:= ""
	Local cItem		:= ""
	Local nX		:= 0
	Local nItens	:= 0
	Local aItens	:= {}
	Local aTit		:= {}
	Local nY		:= 0
	Local lEmprFil	:= .F.
	Local lFornHml	:= .F.

	lEmprFil	:= FWxFilial() $ GetMV("FS_EMPRFIL") //verifica se a empresa e filial esta habilitada para a operação
	If SDS->DS_TIPO $ "DB" //faz a verificação se o fornecedor é homologado
		lFornHml := Posicione("SA1",1,xFilial("SA1")+cCodigo+cLoja,"A1_XHOMOLO") == '1'
	Else
		lFornHml := Posicione("SA2",1,xFilial("SA2")+cCodigo+cLoja,"A2_XHOMOLO") == '1'
	EndIf

	If lEmprFil .And. lFornHml .And. SDS->DS_TIPO == 'N'
		ConOut("","[F0100201] - " + Time()  +  " - INICIANDO A GRAVACAO DAS TAGS ADICIONAIS","")
		
		Begin Transaction
		
		//GRAVAÇÃO DO CABEÇACLHO
		ConOut("","[F0100201] - " + Time()  +  " - GRAVACAO DO CABECALHO","")
		DBSelectArea("SDS")
		SDS->(DBSetOrder(1))
		//DS_FILIAL+DS_DOC+DS_SERIE+DS_FORNEC+DS_LOJA
		cChave	:= FWXFilial("SDS") + cDoc + cSerie + cCodigo + cLoja
		SDS->(MSSeek(cChave))	
		cCNPJ := SDS->DS_CNPJ
	//	SDT->(dbSetOrder(2))
	//	SDT->(MSSeek(xFilial("SDT")+SDS->(DS_FORNEC+DS_LOJA+DS_DOC+DS_SERIE)))
		Reclock("SDS", .F.)
			SDS->DS_XBSICM 	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VBC"))=='O', 	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VBC:TEXT), 	0)
			SDS->DS_XVALICM	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VICMS"))=='O',	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VICMS:TEXT), 	0)
			SDS->DS_XBSSOL 	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VBCST"))=='O',	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VBCST:TEXT), 	0)
			SDS->DS_XVALSOL	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VST"))=='O',	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VST:TEXT),	0)
			SDS->DS_XTOTAL	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VPROD"))=='O',	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VPROD:TEXT), 	0)
			SDS->DS_XVII   	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VII"))=='O',	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VII:TEXT), 	0)
			SDS->DS_XVALIPI	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VIPI"))=='O',	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VIPI:TEXT), 	0)
			SDS->DS_XVALPIS	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VPIS"))=='O',	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VPIS:TEXT), 	0)
			SDS->DS_XVALCOF	:= If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VCOFINS"))=='O',Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VCOFINS:TEXT),0)
			SDS->DS_XTOTNFE := If(ValType(XmlChildEx(oXML:_INFNFE:_TOTAL:_ICMSTOT,"_VNF"))=='O',	Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_VNF:TEXT), 	0)
		SDS->(MsUnlock())
		//GRAVAÇÃO DOS ITENS
		ConOut("","[F0100201] - " + Time()  +  " - GRAVACAO DOS ITENS","")
		If ValType(XmlChildEx(oXML:_INFNFE, "_DET")) == 'O'
			nItens := 1
			aAdd(aItens, oXML:_INFNFE:_DET)
		ElseIf ValType(XmlChildEx(oXML:_INFNFE, "_DET")) == 'A'
			nItens := Len(oXML:_INFNFE:_DET)
			aItens :=  oXML:_INFNFE:_DET
		EndIf
		
		SDT->(dbSetOrder(1))
		cChave	:= FWXFilial("SDT")  + cCNPJ + cCodigo + cLoja + cDoc + cSerie
	//	DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE 
		SDT->(MSSeek(cChave))
		While !SDT->(EOF()) .And. SDT->(DT_FILIAL + DT_CNPJ + DT_FORNEC + DT_LOJA + DT_DOC + DT_SERIE) == cChave	
			For nX := 1  to Len(aItens)		
				cPed 	:= ""
				citem 	:= ""
				IF AllTrim(aItens[nX]:_PROD:_CPROD:TEXT) <> AllTrim(SDT->DT_PRODFOR) .And. Val(SDT->DT_ITEM)<> nX
					Loop			
				EndIf			
				Reclock("SDT", .F.)
					SDT->DT_XNCM	:= aItens[nX]:_PROD:_NCM:TEXT
					SDT->DT_XCFOP	:= aItens[nX]:_PROD:_CFOP:TEXT  
					SDT->DT_XUM		:= aItens[nX]:_PROD:_uCom:TEXT
					If ValType(XmlChildEx(aItens[nX]:_PROD,"_NFCI")) == "O"   
						SDT->DT_XFCI	:= aItens[nX]:_PROD:_NFCI:TEXT
					EndIf
					If ValType(XmlChildEx(aItens[nX]:_PROD,"_XPED")) == "O".And.;
					   ValType(XmlChildEx(aItens[nX]:_PROD,"_NITEMPED")) == "O"     
						cPed 	:= aItens[nX]:_PROD:_xPed:text
						If Len(cPed) > TamSx3("DT_PEDIDO")[1]
							cPed := RIGHT(cPed,TamSx3("DT_PEDIDO")[1])
						Else
							cPed := PADR(cPed,TamSx3("DT_PEDIDO")[1])
						EndIf
						cItem	:= aItens[nX]:_PROD:_nItemPed:text
						If Len(cItem) > TamSx3("DT_ITEMPC")[1]
							cItem := RIGHT(cItem,TamSx3("DT_ITEMPC")[1])
						Else
							cItem := PADL(cItem,TamSx3("DT_ITEMPC")[1],"0")
						EndIf	
		//					If SC7->(MSSeek(FWxFilial("SC7") + cPed + cItem ) ) .And. (SC7->C7_CONAPRO <> "B" .And. SC7->C7_QUJE < SC7->C7_QUANT)					 	 
		//					 	 SDT->DT_PEDIDO		:= cPed
		//					 	 SDT->DT_ITEMPC 	:= cItem					 	
		//					EndIf
					EndIf
					//tratamento para icms
					If ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_ICMS")) == "O"  
						If ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS00")) == "O"  
							SDT->DT_XPICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS00, "_PICMS" ))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS00:_PICMS:TEXT), 0 )
							SDT->DT_XVICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS00, "_VICMS" ))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS00:_VICMS:TEXT), 0 )
						ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS10")) == "O"  
							SDT->DT_XPICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10, "_PICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_PICMS:TEXT), 0 )
							SDT->DT_XVICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10, "_VICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS10:_VICMS:TEXT), 0 )
						ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS20")) == "O"  
							SDT->DT_XPICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS20, "_PICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS20:_PICMS:TEXT), 0 )
							SDT->DT_XVICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS20, "_VICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS20:_VICMS:TEXT), 0 )
						ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS51")) == "O"  
							SDT->DT_XPICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS51, "_PICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS51:_PICMS:TEXT), 0 )
							SDT->DT_XVICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS51, "_VICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS51:_VICMS:TEXT), 0 )
						ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS70")) == "O"  
							SDT->DT_XPICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70, "_PICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_PICMS:TEXT), 0 )
							SDT->DT_XVICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70, "_VICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS70:_VICMS:TEXT), 0 )
						ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMS90")) == "O"  
							SDT->DT_XPICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90, "_PICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_PICMS:TEXT), 0 )
							SDT->DT_XVICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90, "_VICMS"))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMS90:_VICMS:TEXT), 0 )
						ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSPart")) == "O"  
							SDT->DT_XPICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMSPart, "_PICMS" ))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMSPart:_PICMS:TEXT), 0 )
							SDT->DT_XVICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMSPart, "_VICMS" ))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMSPart:_VICMS:TEXT), 0 )
						ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS,"_ICMSSN900")) == "O"  
							SDT->DT_XPICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900, "_PICMS" ))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_PICMS:TEXT), 0 )
							SDT->DT_XVICMS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900, "_VICMS" ))=='O',	Val(aItens[nX]:_IMPOSTO:_ICMS:_ICMSSN900:_VICMS:TEXT), 0 )
						EndIf
					EndIf		
					//TRATAMENTO PARA IPI
					If ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_IPI")) == "O"
						If ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_IPI,"_IPITRIB")) == "O"
							SDT->DT_XPIPI	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_IPI:_IPITRIB, "_PIPI" ))=="O" ,Val(aItens[nX]:_IMPOSTO:_IPI:_IPITRIB:_PIPI:TEXT ), 0 )
							SDT->DT_XVIPI	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_IPI:_IPITRIB, "_VIPI" ))=="O" ,Val(aItens[nX]:_IMPOSTO:_IPI:_IPITRIB:_VIPI:TEXT ), 0 )
						EndIf
					EndIf
					//TRATAMENTO PARA PIS
					If ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_PIS")) == "O"
						If ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_PIS,"_PISALIQ")) == "O"
							SDT->DT_XVPIS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_PIS:_PISALIQ, "_VPIS"))=="O" ,Val(aItens[nX]:_IMPOSTO:_PIS:_PISALIQ:_VPIS:TEXT), 0 )
						ElseIf ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_PIS,"_PISQtde")) == "O"
							SDT->DT_XVPIS	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_PIS:_PISQtde, "_VPIS"))=="O" ,Val(aItens[nX]:_IMPOSTO:_PIS:_PISQtde:_VPIS:TEXT), 0 )
						EndIf
					EndIf			
					//TRATAMENTO PARA COFINS
					If ValType(XmlChildEx(aItens[nX]:_IMPOSTO,"_COFINS")) == "O"
						If ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_COFINS,"_COFINSALIQ")) == "O"
							SDT->DT_XVCOFIN	:= If(ValType(XmlChildEx(aItens[nX]:_IMPOSTO:_COFINS:_COFINSALIQ, "_PCOFINS")) == "O", Val(aItens[nX]:_IMPOSTO:_COFINS:_COFINSALIQ:_PCOFINS:TEXT ), 0)
						EndIf
					EndIf
				SDT->(MSUnlock())		
			Next nX
			SDT->(DBSkip())	
		EndDo
		
		//GRAVAÇÃO DOS TITULOS
		ConOut("","[F0100201] - " + Time()  +  " - INICIANDO A GRAVACAO DOS TITULOS","")
		DBSelectArea("ZA0")
		If ValType(XmlChildEx(oXML:_INFNFE,"_COBR")) == "O"  
			If ValType(XmlChildEx(oXML:_INFNFE:_COBR, "_DUP")) == "O"
				aAdd(aTit, oXML:_INFNFE:_COBR:_DUP)
			ElseIf ValType(XmlChildEx(oXML:_INFNFE:_COBR, "_DUP")) == "A"
				aTit := oXML:_INFNFE:_COBR:_DUP
			EndIf
			IF !ZA0->(MSSeek(FWxFilial("ZA0")+ SDS->DS_CHAVENF))
				For nY := 1 To Len(aTit)
					Reclock("ZA0", .T.)
						ZA0->ZA0_FILIAL	:= FWXFilial("ZA0")
						ZA0->ZA0_XCHAVE	:= SDS->DS_CHAVENF
						ZA0->ZA0_XNDUP	:= aTit[nY]:_nDup:TEXT
						ZA0->ZA0_XDTVEN := StoD(StrTran( aTit[nY]:_dVenc:TEXT , "-" , ""))
						ZA0->ZA0_XVDUPL	:= Val(aTit[nY]:_vDup:TEXT)
						ZA0->ZA0_XPARCE	:= ConvParc(nY) 
					ZA0->(MsUnlock())
				Next nY
			EndIf 
		EndIf
		End Transaction
	EndIf

	ConOut("","[F0100201] - " + Time()  +  " - TERMINADO A GRAVACAO DAS TAGS ADICIONAIS","")
	RestArea(aAreaSDS)
	RestArea(aAreaSDT)
	RestArea(aAreaSC7)
	RestArea(aAreaZA0)
	RestArea(aArea)
	
return



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ConvParc
// Param         : nParc
// Return        : cParcela
// Ponto Entrada : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 05/06/15 | eduardo.hubsch    | Converte a parcela de númerico para cactere | 365934
//          | TOTVS             | no formato aceitável no campo E2_PARCELA    | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ConvParc(nParc)

	Local aRet		:= {}
	Local cParcela	:= ""
	Local nPos		:= 0

	AADD(aRet,{10,'A'})
	AADD(aRet,{11,'B'})
	AADD(aRet,{12,'C'})
	AADD(aRet,{13,'D'})
	AADD(aRet,{14,'E'})
	AADD(aRet,{15,'F'})
	AADD(aRet,{16,'G'})
	AADD(aRet,{17,'H'})
	AADD(aRet,{18,'I'})
	AADD(aRet,{19,'J'})
	AADD(aRet,{20,'K'})
	AADD(aRet,{21,'L'})
	AADD(aRet,{22,'M'})
	AADD(aRet,{23,'N'})
	AADD(aRet,{24,'O'})
	AADD(aRet,{25,'P'})
	AADD(aRet,{26,'Q'})
	AADD(aRet,{27,'R'})
	AADD(aRet,{28,'S'})
	AADD(aRet,{29,'T'})
	AADD(aRet,{30,'V'})
	AADD(aRet,{31,'W'})
	AADD(aRet,{32,'X'})
	AADD(aRet,{33,'Y'})
	AADD(aRet,{34,'Z'})

	If !nParc > 9
		cParcela := cValToChar(nParc) 
	Else
		nPos := ASCAN(aRet,{|x| x[1] == nParc})
		If !nPos > 0
			cParcela := "0"
		Else
			cParcela := aRet[nPos,2]
		EndIf
	EndIf

Return cParcela