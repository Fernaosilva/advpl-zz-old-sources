#INCLUDE "GFEA117A.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
 
/*-------------------------------------------------------------------
GFEA117B - Importação Ocorren 5.0

GWD - Ocorrências
GWL - Doc Cargas X Ocorrências

Layout:
	000
	 |-  540 [Transportadora] (max 200)
	     |- 541
	     |  |- 542 [Nota] (max 9.999)
	     |  |  |- 543
	     |     |- 544 [Item da Nota] (max 9.999)
	     |     |- 545
	     |- 549

aEmitentes
	[1]	Transp - Cod Emitente    
	[2] Transp - CNPJ
	[3] Transp - Nome
	[4]	Emissor Doc. Carga - Cod Emitente
	        

@author Israel A. Possoli
@since 10/11/2014
@version 1.0
------------------------------------------------------------------- */
Function GFEA117B()
	Private cErrosOco					// Erros acumulados para cada Ocorrência
	Private lShowCabNota	:= .T.		// Mostra o cabeçalho por Nota
	Private lShowCabFile	:= .T.		// Mostra o cabeçalho por arquivo
	Private cBuffer						// Conteúdo da Linha 
	Private cRegID						// Código do registro atual
	Private lTranspVld := .F.			// Transportador válido? (Faixa)
	Private cGXL_NRIMP					// Numeração sequencial da importação
	Private nCountOcoImp := 0			// Quantidade de Ocorrências Importadas
	Private nCountOco	:= 0			// Quantidade de Ocorrências do Arquivo
	
	// Arrays com o conteúdo dos registros
	Private aEmitentes[6]
	Private aNota[34]
	
	// Parâmetros
	Private cTransIni := MV_PAR01
	Private cTransFim := MV_PAR02
	
	AddResult(Replicate('-', 50) + CHR(13) + CHR(10) + UPPER(cNomeArq) + CHR(13) + CHR(10) + Replicate('-', 50), 0)
	
	While !GFEFile:FEof()
		If oProcess != Nil
			oProcess:IncRegua2()
		EndIf
		
		cBuffer := GFEFile:Line()
		
		If Empty(cBuffer)
			GFEFile:FNext()
			Loop
		EndIf		
		
		cRegID := GetStr(cBuffer, 1, 3)
		
		// Leitura da linha corrente
		ReadReg()
		
		GFEFile:FNext()
	EndDo
	
	If nCountOco > 0
		CreateReg()
	EndIf
	
Return .T.


//--------------------------------------------------------------------
// ReadReg - Leitura das linhas
//--------------------------------------------------------------------
Static Function ReadReg()
	// --- 541 [Dados Transportadora] -----------------
	If cRegID == "541"
		If nCountOco > 0
			CreateReg()
		EndIf
		
		nCountOcoImp := 0
		nCountOco	 := 0
		lTranspVld 	 := .F.
		cErrosOco 	 := ""
		cMsgPreVal 	 := ""
		lShowCabNota := .T.
		
		aFill(aEmitentes, "")
		aFill(aNota, "")
		
		Reg541()
	EndIf
	
	If lTranspVld
		// --- 542 [Conhecimento] -------------------------
		If cRegID == "542"
			If nCountOco > 0
				CreateReg()
			EndIf
			
			nCountOco++
			aFill(aNota, "")
			
			Reg542()
		EndIf
		
		// --- 542 [Conhecimento] -------------------------
		If cRegID == "543"
			Reg543()
		EndIf
	EndIf

Return .T.


//--------------------------------------------------------------------
// Reg541 - Dados da Transportadora
//--------------------------------------------------------------------
Static Function Reg541()
	Local cCNPJ
	
	cCNPJ := GetStr(cBuffer, 4, 14)		// 2. CNPJ da Transportadora que emite a fatura/recebe o frete

	lTranspVld := .T.
	
	GFELog117:Add("> CNPJ Transportador: " + cCNPJ)
	
	dbSelectArea("GU3")
	dbSetOrder(11)
	If dbSeek(xFilial("GU3") + cCNPJ)
		While !GU3->(Eof()) 					 .AND. ;
			   GU3->GU3_FILIAL == xFilial("GU3") .AND. ;
		       AllTrim(GU3->GU3_IDFED) == AllTrim(cCNPJ)
	
			If GU3->GU3_TRANSP == "1"
				aEmitentes[1] := AllTrim(GU3->GU3_CDEMIT)
				aEmitentes[2] := cCNPJ
				aEmitentes[3] := AllTrim(GU3->GU3_NMEMIT)
					
				GFELog117:Add("> Transportador: " + AllTrim(GU3->GU3_CDEMIT) + " - " + AllTrim(GU3->GU3_NMEMIT))
				
				
				If Empty(cTransIni) .AND. Empty(cTransFim)
					lTranspVld := .T.
				ElseIf GU3->GU3_CDEMIT < cTransIni .OR. GU3->GU3_CDEMIT > cTransFim
					GFEResult:Add("** Transportador '" + aEmitentes[1] + "' fora da faixa informada.")
					GFEResult:SetWarningIcon()
					GFELog117:Add("# Transportador desconsiderado. Está fora da faixa informada.", 1)
					lTranspVld        := .F.
					lArquivoImportado := .F.
				EndIf
				
				If lTranspVld == .T.
					AddResult("> Transportador: " + aEmitentes[1] + " - " + aEmitentes[3], 0)
				EndIf
				
				Exit
			EndIf
				
			GU3->(dbSkip())
		EndDo
	EndIf

	If Empty(aEmitentes[1])
		GFEResult:Add("** Transportador não encontrado com o CNPJ: " + cCNPJ + ".")
		GFEResult:SetWarningIcon()
		GFELog117:Add("** Transportador não encontrado com o CNPJ: " + cCNPJ + ".", 1)
		lTranspVld        := .F.
		lArquivoImportado := .F.
	EndIf
	
	GFELog117:NewLine()
Return .T.


//--------------------------------------------------------------------
// Reg542 - Ocorrência na Entrega - Dados da Nota Fiscal
// aNota
// 	[40] : Código Tipo Ocorrencia
// 	[41] : Código Motivo Ocorrencia
// 	[42] : Observação 1
// 	[43] : Observação 2
// 	[44] : Observação 3
//--------------------------------------------------------------------
Static Function Reg542()
	Local cSerNF
	Local nNrNF
	Local cNrDocCarga
	Local lFindGW1 := .F.
	Local nI
	Local aVldOcor := {}
	Local aVldDtEmis := {}
	
	aEmitentes[4] := ""
	aEmitentes[5] := "" 
	aEmitentes[6] := ""
	
	aNota[1]  := ""										//  1. Filial Doc. Carga
	aNota[2]  := GetStr(cBuffer,  4, 14)				//  2. CNPJ do Emissor da Nota Fiscal
	aNota[3]  := GetStr(cBuffer, 18,  3)				//  3. Série
	aNota[4]  := GetStr(cBuffer, 21,  9)				//  4. Número
	aNota[5]  := GetStr(cBuffer, 30,  3)				//  5. Código de Ocorrência na Entrega
	aNota[6]  := GetDate(cBuffer, 33,  8)				//  6. Data da Ocorrência
	aNota[7]  := GetStr(cBuffer, 41,  4)				//  7. Hora da Ocorrência
	aNota[8]  := GetInt(cBuffer, 45,  2)				//  8. Código de Observação de Ocorrência [01: Devolução Total, 02: Devolução Parcial: 03:Aceite/Entrega por acordo, 04, 05]
	aNota[9]  := GetStr(cBuffer, 47, 20)				//  9. Número Romaneio
	//aNota[10]  := GetStr(cBuffer, 67, 20)				// 10. Número SAP
	//aNota[11]  := GetStr(cBuffer, 87, 20)				// 11. Número SAP
	//aNota[12]  := GetStr(cBuffer, 107, 20)			// 12. Número SAP
	//aNota[13]  := GetStr(cBuffer, 127, 10)			// 13. Filial Emissora do Conhecimento
	aNota[14]  := GetStr(cBuffer, 137, 5)				// 14. Série do Conhecimento
	aNota[15]  := GetStr(cBuffer, 142, 12)				// 15. Número do Conhecimento
	aNota[16]  := GetStr(cBuffer, 154, 1)				// 16. Indicação do Tipo de Entrega
	
	aNota[27]  := GetStr(cBuffer, 213, 14)				// 27. CNPJ do Emissor da Nota Fiscal de devolução
	aNota[28]  := GetStr(cBuffer, 227,  3)				// 28. Série de devolução
	aNota[29]  := GetStr(cBuffer, 230,  9)				// 29. Número de devolução
	
	GFELog117:Add("> Série: " + aNota[3] + ", Número: " + aNota[4] + ", CNPJ Emissor: " + aNota[2], 0)
	
	//Valida a Data e Hora
	aVldOcor := GFEVLDDTHR(aNota[7], aNota[6],,,"da ocorrência")
				
	If !aVldOcor[1]
		AddPreValid(aVldOcor[2], 0 )
	EndIf
	
	//--------------------------------------------------------
	// Localiza o Documento de Carga
	cSerNF 		:= PadR(AllTrim(aNota[3]), TamSX3("GW1_SERDC")[1])
	nNrNF  		:= Str(Val(aNota[4]))
	cNrDocCarga	:= AllTrim(cValToChar(nNrNF))
	
	// Garante a busca quando Protheus e Numeração Própria
	If SuperGetMV('MV_EMITMP',,'0')  == "1" .AND. SuperGetMV('MV_ERPGFE',,'1') == "2"
	
		GFELog117:AddDebug("> Série   DC: [" + cSerNF        + "]", 2)
		GFELog117:AddDebug("> Número  DC: [" + cNrDocCarga   + "]", 2)
		
		dbSelectArea("GU3")
		GU3->( dbSetOrder(11) )
		If GU3->( dbSeek(xFilial("GU3") + aNota[2]) )
			While !GU3->(Eof()) 					 .AND. ;
				   GU3->GU3_FILIAL == xFilial("GU3") .AND. ;
			       AllTrim(GU3->GU3_IDFED) == AllTrim(aNota[2])
				
				For nI := Len(cNrDocCarga) To 9
					dbSelectArea("GW1")
					dbSetOrder(13)
					If dbSeek(GU3->GU3_CDEMIT + cSerNF + GetNrDc(cNrDocCarga, nI))
						aNota[1] := GW1->GW1_FILIAL
						aNota[3] := GW1->GW1_SERDC
						aNota[4] := GW1->GW1_NRDC
						
						aEmitentes[4] := GU3->GU3_CDEMIT
						
						GFELog117:AddDebug("# Tamanho: " + cValToChar(nI) + ", Número: " + GetNrDc(cNrDocCarga, nI) + " [Encontrado]", 2)
						GFELog117:Add("> Emissor DC: [" + aEmitentes[4] + "]", 2)
						lFindGW1 := .T.
						Exit
					Else
						GFELog117:AddDebug("# Tamanho: " + cValToChar(nI) + ", Número: " + GetNrDc(cNrDocCarga, nI), 2)
					EndIf
				Next
				
				GU3->(dbSkip())
			EndDo
		EndIf
	Else
		aEmitentes[4] := GetEmitCNPJ(aNota[2])
		
		GFELog117:Add("> Emissor DC: [" + aEmitentes[4] + "]", 2)
		
		For nI := Len(cNrDocCarga) To 9
			dbSelectArea("GW1")
			dbSetOrder(13)
			If dbSeek(aEmitentes[4] + cSerNF + GetNrDc(cNrDocCarga, nI))
				aNota[1] := GW1->GW1_FILIAL
				aNota[3] := GW1->GW1_SERDC
				aNota[4] := GW1->GW1_NRDC
				
				GFELog117:AddDebug("# Tamanho: " + cValToChar(nI) + ", Número: " + GetNrDc(cNrDocCarga, nI) + " [Encontrado]", 2)
				lFindGW1 := .T.
				Exit
			Else
				GFELog117:AddDebug("# Tamanho: " + cValToChar(nI) + ", Número: " + GetNrDc(cNrDocCarga, nI), 2)
			EndIf
		Next	
	EndIf
	
	If Empty(aEmitentes[4])
		AddPreValid("Emissor do Documento de Carga não encontrado com o CNPJ: " + aNota[2])
		Return
	EndIf
	
	If !lFindGW1
		AddPreValid("Documento de carga não encontrado. Emissor: " + aEmitentes[4] + ", Série: " + cSerNF + ", Número: " + aNota[4])
	Else
		aVldDtEmis := GFEVLDDTHR("00:00", DToS(GW1->GW1_DTEMIS), aNota[7], DToS(aNota[6]), "de emissão do DC", "da ocorrência")
		If !aVldDtEmis[1]
			AddPreValid("Documento " + Alltrim(GW1->GW1_NRDC) + "/" + Alltrim(GW1->GW1_SERDC) + ": " + aVldDtEmis[2])  
		EndIf
	EndIf
	//--------------------------------------------------------
	
	//--------------------------------------------------------
	// Código Tipo e Código Motivo da Ocorrência
	// 		aNota[30] : Código Tipo
	// 		aNota[31] : Código Motivo
	If (aNota[8] == 3 .OR. aNota[5] == "001") .AND. SuperGetMv("MV_REGOCO", .F., "1") == "2"
		GFELog117:Add("- Ocorrência de entrega com registro. Utilizando código do parâmetro MV_CDTIPOE: " + SuperGetMv("MV_CDTIPOE", .F., ""), 2)
		
		aNota[30]  := Posicione("GU4", 2, xFilial("GU4") + SuperGetMv("MV_CDTIPOE",.F.,Space(TamSx3("GU4_CDTIPO")[1])), "GU4_CDTIPO")
		aNota[31]  := Posicione("GU4", 2, xFilial("GU4") + SuperGetMv("MV_CDTIPOE",.F.,Space(TamSx3("GU4_CDMOT")[1])) , "GU4_CDMOT")
	Else
		dbSelectArea("GU4")
		GU4->(dbSetOrder(1))
		If GU4->(dbSeek(xFilial("GU4") + aNota[5]))
	        aNota[30] := GU4->GU4_CDTIPO
	    ElseIf GU4->( dbSeek(xFilial("GU4") + StrZero(Val(aNota[5]), 6)) )
	        aNota[30] := GU4->GU4_CDTIPO
		EndIf
		
		If Empty(aNota[31])
	        dbSelectArea("GU6")
	        GU6->( dbSetOrder(1) )
	        If GU6->( dbSeek(xFilial("GU6") + aNota[5]) )
	           aNota[31] := aNota[5]
	        ElseIf GU6->( dbSeek(xFilial("GU6") + StrZero(Val(aNota[5]), 6)) )
	            aNota[31] := StrZero(Val(aNota[5]), 6)
	        EndIf
		EndIf
	EndIf
	//--------------------------------------------------------
	
	
	AddResult("> Emissor: " + AllTrim(aEmitentes[4]) + ", Série: " + aNota[3] + ", Número: " + aNota[4], 2)
Return .T.


//--------------------------------------------------------------------
// Reg543 - Texto Complementar da Ocorrência
//--------------------------------------------------------------------
Static Function Reg543()
	aNota[32]  := GetStr(cBuffer,   4, 70)				//  2. Texto Livre - 1
	aNota[33]  := GetStr(cBuffer,  74, 70)				//  3. Texto Livre - 2
	aNota[34]  := GetStr(cBuffer, 114, 70)				//  4. Texto Livre - 3
Return


//--------------------------------------------------------------------
// CreateReg - Faz a criação da tabela GXL
//--------------------------------------------------------------------
Static Function CreateReg()
	If Empty(aNota[4]) .OR. Empty(aEmitentes[1])
		Return
	EndIf
	
	nCountImpor++
	cGXL_NRIMP := ""
	
	PreValidacao()
	CreateGXL()
Return


//--------------------------------------------------------------------
// PreValidacao - Faz a pré-validação antes de gravar o registro
//--------------------------------------------------------------------
Static Function PreValidacao()
	If Empty(aNota[30])
		AddPreValid("Código do Tipo da ocorrência não encontrado. Cod Ocorrência no arquivo: " + aNota[5], 0)
	Else
		GFELog117:Add("> Código do Tipo: " + aNota[30], 1)
	EndIf
	
	If Empty(aNota[31])
		AddPreValid("Código do Motivo da ocorrência não encontrado. Cod Ocorrência no arquivo: " + aNota[5], 0)
	Else
		GFELog117:Add("> Código do Motivo: " + aNota[31], 1)
	EndIf
	
	GFELog117:Save()
Return

//--------------------------------------------------------------------
// CreateGXL - Faz a criação da tabela GCXL de acordo com os dados coletados
//--------------------------------------------------------------------
Static Function CreateGXL()
	cGXL_NRIMP := GETSXENUM("GXL", "GXL_NRIMP")
	nCountOcoImp++

	RecLock("GXL", .T.)
		GXL->GXL_FILIAL	:= xFilial("GXL")
		GXL->GXL_MARKBR := Iif(IsBlind(), "", oBrowse117:Mark())
		GXL->GXL_NRIMP	:= cGXL_NRIMP
		
		GXL->GXL_ALTER  := "2"
		GXL->GXL_USUIMP := cUserName
		GXL->GXL_DTIMP  := DDATABASE
		
		GXL->GXL_EDINRL	:= GFEFile:nLinAtual
		GXL->GXL_EDILIN	:= cBuffer
		GXL->GXL_EDIARQ	:= cNomeArq
		
		GXL->GXL_FILOCO	:= cFilialOcor
		GXL->GXL_DTOCOR	:= aNota[6]
		GXL->GXL_HROCOR	:= aNota[7]
		GXL->GXL_CDTRP	:= aEmitentes[1]
		
		GXL->GXL_FILDC	:= aNota[1]
		GXL->GXL_EMISDC := aEmitentes[4]
		GXL->GXL_SERDC  := aNota[3]
		GXL->GXL_NRDC   := aNota[4]
		
		
		GXL->GXL_CODOCO	:= aNota[5]
		GXL->GXL_CODOBS	:= aNota[8]
		GXL->GXL_CDTIPO	:= aNota[30]
		GXL->GXL_CDMOT	:= aNota[31]
		
		GXL->GXL_OBS	:= ""
		If !Empty(aNota[32])
			GXL->GXL_OBS := aNota[32]
		EndIf
		If Empty(GXL->GXL_OBS) .AND. !Empty(aNota[33])
			GXL->GXL_OBS := aNota[33]
		EndIf
		If Empty(GXL->GXL_OBS) .AND. !Empty(aNota[34])
			GXL->GXL_OBS := aNota[34]
		EndIf		
		
		CheckErros()
		
		If Empty(cMsgPreVal)
			GXL->GXL_EDISIT		:= "1"
		Else
			If Len(cMsgPreVal) > 65000
				cMsgPreVal := SubStr(cMsgPreVal, 0, 65000)
			EndIf
			
			GXL->GXL_EDISIT		:= "2"
			GXL->GXL_EDIMSG		:= cMsgPreVal
			
			cMsgPreVal 	 := ""
		EndIf
	MsUnlock()
	
	GFELog117:Add("> Número do registro importado: " + cValToChar(cGXL_NRIMP))
	GFELog117:NewLine()
	
	ConfirmSX8()
Return		




//--------------------------------------------------------------------
// CheckErros - Verifica os erros encontrados para o registro atual
//--------------------------------------------------------------------
Static Function CheckErros()
	Local cCab := ""
	If !Empty(cErrosOco)
		If !Empty(aNota[3])
			cCab += "> Série: " + aNota[3] + ", Número: " + aNota[4]
		EndIf
		
		If !Empty(cCab)
			cErrosOco = cCab + CHR(13) + CHR(10) + cErrosOco
		EndIf
		
		AddErroResult(cErrosOco)
		cErrosOco := ""
	EndIf
Return


//--------------------------------------------------------------------
// AddErroResult - Adiciona informações de erro na tela de resultados
//--------------------------------------------------------------------
Static Function AddErroResult(cMsg, nIdent, lAddLog)
	Local cCabArquivo := ""
	Default nIdent := 0
	Default lAddLog := .F.
	
	If lShowCabFile
		cCabArquivo := Replicate('-', 50) + CHR(13) + CHR(10) + ;
				UPPER(cNomeArq) + CHR(13) + CHR(10) + ;
				Replicate('-', 50) + CHR(13) + CHR(10)
				
		lShowCabFile := .F.
	EndIf
	
	If lShowCabNota
		cCabArquivo += Iif(Empty(aEmitentes[1]), "", "> TRANSPORTADOR: " + aEmitentes[1] + " - " + aEmitentes[3] + CHR(13) + CHR(10))
		lShowCabNota := .F.
	EndIf
	
	GFEResult:AddErro(cCabArquivo + cMsg)
	
	If lAddLog
		GFELog117:Add(cMsg, nIdent)
	EndIf
Return



//--------------------------------------------------------------------
// AddResult - Adiciona informações na tela de resultados
//--------------------------------------------------------------------
Static Function AddResult(cMsg, nIdent, lAddLog)
	Default nIdent := 2
	Default lAddLog := .F.
	
	GFEResult:Add(cMsg, nIdent)
	
	If lAddLog
		GFELog117:Add(cMsg, nIdent)
	EndIf
Return


//--------------------------------------------------------------------
// AddPreValid - Inclui erros de pré-validação no registro GXL
//				 Validações que não impedem a importação
//		Exemplo: Data de emissão não informada
//--------------------------------------------------------------------
Static Function AddPreValid(cMsg, nIdent)
	Default nIdent := 2
	
	cMsgPreVal += "- " + cMsg + CHR(13) + CHR(10)
	
	cErrosOco += "    ** " + cMsg + CHR(13) + CHR(10)
	
	GFELog117:Add("** " + cMsg, nIdent)
Return


//--------------------------------------------------------------------
// GetEmitCNPJ - Retorna o código do emitente pelo CNPJ
//	
//--------------------------------------------------------------------
Static Function GetEmitCNPJ(cCNPJ)
	
	If Empty(cCNPJ)
		Return("")
	EndIf
	
	dbSelectArea("GU3")
	dbSetOrder(11)
	If dbSeek(xFilial("GU3") + cCNPJ)
		Return GU3->GU3_CDEMIT
	EndIf
	
Return("")


//--------------------------------------------------------------------
// GetNrDc - Retorna o Número do Documento de carga formatado
//--------------------------------------------------------------------
Static Function GetNrDc(cNrDc, nTamanho)
	Local cRet
	
	cRet := AllTrim(cNrDc)
	
	If nTamanho - Len(cRet) > 0
		cRet := Replicate("0", nTamanho - Len(cRet)) + cRet
	EndIf
	
	cRet := PadR(cRet, TamSX3("GW1_NRDC")[1])

Return(cRet)


//--------------------------------------------------------------------
// GetStr - Extrai parte de uma String
//--------------------------------------------------------------------
Static Function GetStr(cBuffer, nPos, nTamanho)
	Local cRet
	
	If nPos + nTamanho > Len(cBuffer)
		cRet := SubStr(cBuffer, nPos)
	Else
		cRet := SubStr(cBuffer, nPos, nTamanho)
	EndIf
	
	cRet := AllTrim(Upper(cRet))

Return(cRet)


//--------------------------------------------------------------------
// GetInt - Extrai parte de uma String convertendo para Inteiro
//--------------------------------------------------------------------
Static Function GetInt(cBuffer, nPos, nTamanho, nDec)
	Local nRet
	Local cStr
	Default nDec := 0
	
	cStr := GetStr(cBuffer, nPos, nTamanho)
	
	If nDec > 0
		cStr += "." + GetStr(cBuffer, nPos + nTamanho, nDec)
	EndIf
	
	nRet := Val(cStr)
Return(nRet)


//--------------------------------------------------------------------
// GetDate - Extrai parte de uma String convertendo para Data
//--------------------------------------------------------------------
Static Function GetDate(cBuffer, nPos, nTamanho)
	Local dRet	
	Local cStr
	
	If nTamanho == 8
		cStr := GetStr(cBuffer, nPos + 4, 4) + GetStr(cBuffer, nPos + 2, 2) + GetStr(cBuffer, nPos, 2)
	EndIf
	
	dRet := SToD(cStr)
	
Return(dRet)

