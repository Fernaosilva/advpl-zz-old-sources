#INCLUDE "GFEA115A.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
 
/*-------------------------------------------------------------------
// GFEA115B - Importação ConEmb 5.0

000
 |-520 [] (max 200)
    |-521 [Transportadora] (max 5.000)
    |  |-522 [CTRC]
    |     |- 523 [Valores]
    |     |- 524 [Notas] (max 9.999)
    |	  |  ..
    |     |- 525 [Entrega Casada] (max 50)
    |     |  ..
    |     |- 527 [Consignatário]
    |-529 [Total CTRCs]
    
aEmitentes
	[1]	Transp - Cod Emitente    
	[2] Transp - CNPJ
	[3] Transp - Nome
	[4]	Emissor NF - Cod Emitente    
	[5] Emissor NF - CNPJ
	[6] Emissor NF - Nome
	[7]	Rem NF - Cod Emitente    
	[8] Rem NF - CNPJ
	[9] Rem NF - Nome
	[10] Dest NF - Cod Emitente    
	[11] Dest NF - CNPJ
	[12] Dest NF - Nome
	
	
aCTRC
	[38] Tipo Imposto [0: Nenhum, 1: ICMS, 2: ISS, 3: ICMS Subs. Tributaria]	
	[39] Tipo de Tributação


aValores
	[31] Valor da Carga
	[32] Imposto Retido
	[33] % Imposto Retido

// @author Israel A. Possoli
// @since 03/11/2014
// @version 1.0
//-------------------------------------------------------------------
*/
Function GFEA115B()
	Private cErrosGeral					// Erros -> GFEResult
	Private cErrosCTRC					// Erros de cada Conhecimento
	Private cBuffer						// Conteúdo da Linha 
	Private cRegID						// Código do registro atual
	Private cGXG_NRIMP
	Private cChaveCTRC 	:= ""			// Chave do Conhecimento do reg 522
	Private nCountNFImp := 0
	Private nCountNF	:= 0
	
	// Arrays com o conteúdo dos registros
	Private aEmitentes[12]
	Private aCTRC[39]
	Private aValores[33]
	Private aNota[21]
	Private aNotasCTRC
	
	// Parâmetros
	Private cTransIni := MV_PAR01
	Private cTransFim := MV_PAR02
	
	// Cache do tamanho de campos
	Private tGW1_NRDC  := TamSX3("GW1_NRDC")[1]
	Private tGW1_SERDC := TamSX3("GW1_SERDC")[1]
	Private cModoGXG
	
	cModoGXG := X2MODO("GXG")
	
	GFELog115:Add("Versão EDI: 5.0")
	GFELog115:NewLine()
	
	AddResult(UPPER(cNomeArq) + CHR(13) + CHR(10) + Replicate('-', 50), 0)
	
	While !GFEFile:FEof()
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
	
	If !Empty(cBuffer) .AND. lTranspVld
		CreateReg()
	EndIf
	
	PrintErros()
Return .T.


//--------------------------------------------------------------------
// ReadReg - Faz a leitura dos registros de acordo com o ID
//--------------------------------------------------------------------
Static Function ReadReg()
	// --- 521 [Dados Transportadora] -----------------
	If cRegID == "521"
		nCountNFImp := 0
		nCountNF	:= 0
		cErrosCTRC := ""
		cMsgPreVal := ""
		cChaveCTRC := ""
		
		Reg521()
	EndIf
		
	If lTranspVld
		// --- 522 [Conhecimento] -------------------------
		If cRegID == "522"
			// A cada novo Conhecimento, salva o anterior
			If cChaveCTRC != GetStr(cBuffer, 14, 25)
				If !Empty(cChaveCTRC)
					CreateReg()
				EndIf
				
				cChaveCTRC := GetStr(cBuffer, 14, 25)
			EndIf
		
			aNotasCTRC := {}
			aSize(aNotasCTRC, 0)
			aFill(aCTRC, "")
			aFill(aEmitentes, "")
			
			nCountNFImp	:= 0
			nCountNF  	:= 0
			cErrosCTRC 	:= ""
			cMsgPreVal 	:= ""
			
			Reg522()
			GFELog115:Save()
		EndIf
			
		// --- 523 [Valores do Conhecimento] --------------
		If cRegID == "523"
			Reg523()
		EndIf
		
			
		// --- 524 [Notas do Conhecimento] ----------------
		If cRegID == "524"
			nCountNF++
			Reg524()
			
			If nCountNFImp == 1
				DefCTRC()
			EndIf
		EndIf		
	EndIf
Return


//--------------------------------------------------------------------
// CreateReg - Faz a criação das tabela GXG e GXH
//--------------------------------------------------------------------
Static Function CreateReg()
	nCountImpor++
	cGXG_NRIMP := ""
	
	PreValidacao()
	GFELog115:Save()
	
	CreateGXG()
	CreateGXH()
Return


//--------------------------------------------------------------------
// CreateGXG - Faz a criação da tabela GXG de acordo com os dados coletados
//--------------------------------------------------------------------
Static Function CreateGXG()
	cGXG_NRIMP := GFE118ChSq() 

	RecLock("GXG", .T.)
		GXG->GXG_FILIAL := xFilial("GXG")
		GXG->GXG_MARKBR := oBrowse115:Mark()
		GXG->GXG_NRIMP  := cGXG_NRIMP
		GXG->GXG_ACAO   := aCTRC[28]
		GXG->GXG_EDINRL := aCTRC[35]
		GXG->GXG_EDILIN := ""
		GXG->GXG_EDIARQ := cNomeArq
		GXG->GXG_DTIMP  := DDATABASE
		GXG->GXG_ALTER  := "2"
		GXG->GXG_USUIMP := cUserName
		GXG->GXG_ORIGEM := "1"

		// GXG_EDISIT  => 1: Importado, 2: Importado com erro, 3: Rejeitado, 4: Processado

		GXG->GXG_FILDOC := aCTRC[1]
		GXG->GXG_CDESP  := aCTRC[36]
		GXG->GXG_EMISDF := aEmitentes[1]
		GXG->GXG_SERDF  := aCTRC[3]
		GXG->GXG_NRDF   := aCTRC[4]
		GXG->GXG_DTEMIS := aCTRC[5]

		GXG->GXG_CDREM  := aEmitentes[7]
		GXG->GXG_CDDEST := aEmitentes[10]
		GXG->GXG_TPDF   := aCTRC[37]
		GXG->GXG_DTENT  := DDATABASE
		GXG->GXG_CDCONS := ""
		GXG->GXG_ORISER := aCTRC[23]
		GXG->GXG_ORINR  := aCTRC[24]
		GXG->GXG_QTDCS  := nCountNFImp

		If aCTRC[38] == "1"
			// ICMS
			GXG->GXG_BASIMP := SetField(aValores[18], "GXG_BASIMP")
			GXG->GXG_PCIMP  := SetField(aValores[19], "GXG_PCIMP")
			GXG->GXG_VLIMP  := SetField(aValores[20], "GXG_VLIMP")

		ElseIf aCTRC[38] == "2"
			// ISS
			GXG->GXG_BASIMP := SetField(aValores[25], "GXG_BASIMP")
			GXG->GXG_PCIMP  := SetField(aValores[26], "GXG_PCIMP")
			GXG->GXG_VLIMP  := SetField(aValores[27], "GXG_VLIMP")

		ElseIf aCTRC[38] == "3"
			// ICMS - Subst. Tributária
			GXG->GXG_BASIMP := SetField(aValores[22], "GXG_BASIMP")
			GXG->GXG_PCIMP  := SetField(aValores[23], "GXG_PCIMP")
			GXG->GXG_VLIMP  := SetField(aValores[24], "GXG_VLIMP")
		EndIf

		GXG->GXG_TRBIMP := aCTRC[39]

		GXG->GXG_CTE    := aCTRC[19]

		If !Empty(aCTRC[19])
			GXG->GXG_TPCTE := '0'
		Else
			GXG->GXG_TPCTE := ' '
		EndIf

		GXG->GXG_QTVOL  := aValores[2]
		GXG->GXG_PESOR  := SetField(aValores[3], "GXG_PESOR")
		GXG->GXG_PESOC  := SetField(aValores[4], "GXG_PESOC")
		GXG->GXG_FRPESO := SetField(aValores[7], "GXG_FRPESO", .F.)
		GXG->GXG_FRVAL  := SetField(aValores[8], "GXG_FRVAL", .F.)
		GXG->GXG_VLDF   := SetField(aValores[6], "GXG_VLDF")
		GXG->GXG_VLCARG := SetField(aValores[31], "GXG_VLCARG")
		GXG->GXG_TAXAS  := SetField(aValores[10] + aValores[11] + aValores[12] + aValores[14] + aValores[15], "GXG_TAXAS")
		GXG->GXG_PEDAG  := aValores[13]
		GXG->GXG_IMPRET := aValores[32]
		GXG->GXG_PCRET  := aValores[33]

		CheckErros()

		If Empty(cMsgPreVal)
			GXG->GXG_EDISIT := "1"
		Else
			GXG->GXG_EDISIT := "2"
			GXG->GXG_EDIMSG := cMsgPreVal
		EndIf

		/* Campos não atualizados:
		GXG->GXG_VOLUM
		*/
	MsUnlock()

	GFELog115:Add("> Número do registro importado: " + cValToChar(cGXG_NRIMP))

Return


//--------------------------------------------------------------------
// CreateGXH - Faz a criação da tabela GXH
//--------------------------------------------------------------------
Static Function CreateGXH()
	Local nI
	
	For nI := 1 To Len(aNotasCTRC)
		RecLock("GXH", .T.)
			GXH->GXH_FILIAL	:= xFilial("GXG")
			GXH->GXH_NRIMP	:= cGXG_NRIMP
			GXH->GXH_SEQ	:= StrZero(nI, 5)
			GXH->GXH_FILDC	:= aNotasCTRC[nI, 1]
			GXH->GXH_TPDC	:= aNotasCTRC[nI, 2]
			GXH->GXH_EMISDC	:= aNotasCTRC[nI, 3]
			GXH->GXH_SERDC	:= aNotasCTRC[nI, 4]
			GXH->GXH_NRDC	:= aNotasCTRC[nI, 5]
			GXH->GXH_DANFE	:= aNotasCTRC[nI, 6]
			GXH->GXH_CNPJEM	:= aNotasCTRC[nI, 7]
		MsUnlock()
	Next
Return


//--------------------------------------------------------------------
// PreValidacao - Faz a criação das tabela GXG e GXH
//--------------------------------------------------------------------
Static Function PreValidacao()
	// Fecha a seção de notas ficais
	GFELog115:Add(Replicate(".", 75), 1)
	If Empty(aCTRC[28])
		AddPreValid("Ação do documento EDI não foi definida. Verificar registro 522, posição 322.", 0)
	Else
		GFELog115:Add("> Ação do EDI.: " + aCTRC[28] + " (I: Incluir, E: Excluir)", 1)
	EndIf
	
	If Empty(aCTRC[5])
		AddPreValid("Data de emissão inválida.")
	EndIf
	
	If nCountNF == 0
		AddPreValid("Nenhuma nota fiscal encontrada no arquivo EDI para este conhecimento.")
	EndIf
	
	If nCountNFImp == 0
		AddPreValid("Nenhuma nota fiscal foi importada para este conhecimento.")
	EndIf
	
	If Empty(aCTRC[36]) .OR. Empty(aCTRC[38])
		AddPreValid("Espécie do conhecimento não foi definida. Verifique os parâmetros de espécie na aba 'Integrações EDI' nos parâmetros do módulo.")
	Else
		GFELog115:Add("> Espécie.....: " + aCTRC[36], 1)
		GFELog115:Add("> Tipo Imposto: " + aCTRC[38] + " (1: ICMS, 2: ISS, 3: ICMS Subst. Tributária)", 1)
		
		
		// Base ICMS
		If aCTRC[38] == "1"  .and. aCTRC[39] != "2"
			If Empty(aValores[18]) .OR. Empty(aValores[20])
				AddPreValid("Base e/ou valor do ICMS não informado no arquivo EDI.")
			Else
				GFELog115:Add("> Base ICMS...: " + cValToChar(aValores[18]), 1)
				GFELog115:Add(">    % ICMS...: " + cValToChar(aValores[19]), 1)
				GFELog115:Add("> Valor ICMS..: " + cValToChar(aValores[20]), 1)
			EndIf
		EndIf

		// Base ISS
		If aCTRC[38] == "2"
			If Empty(aValores[25]) .OR. Empty(aValores[27])
				AddPreValid("Base e/ou valor do ISS não informada no arquivo EDI.")
			Else
				GFELog115:Add("> Base ISS....: " + cValToChar(aValores[25]), 1)
				GFELog115:Add(">    % ISS....: " + cValToChar(aValores[26]), 1)
				GFELog115:Add("> Valor ISS...: " + cValToChar(aValores[27]), 1)
			EndIf
		EndIf
		
		// Base ICMS Subst. Tributária
		If aCTRC[38] == "3"
			If Empty(aValores[22]) .OR. Empty(aValores[24])
				AddPreValid("Base e/ou valor do ICMS de Subs. Tributaria não informado no arquivo EDI.")
			Else
				GFELog115:Add("> Base ICMS ST: " + cValToChar(aValores[22]), 1)
				GFELog115:Add(">    % ICMS ST: " + cValToChar(aValores[23]), 1)
				GFELog115:Add("> Val. ICMS ST: " + cValToChar(aValores[24]), 1)
			EndIf
		EndIf
		
		// CT-e
		dbSelectArea("GVT")
		dbSetOrder(1)
		If dbSeek(xFilial("GVT") + aCTRC[36])
			If GVT->GVT_CHVCTE == "3" .And. !Empty(aCTRC[19])
				AddPreValid("Espécie do conhecimento parametrizada para não informar a chave do CT-e.", 0)
			EndIf
		EndIf
	EndIf
	
	If Empty(aCTRC[37])
		AddPreValid("Tipo do Documento de Frete não foi definido.", 1)
		GFELog115:Add("> Tipo do Conhecimento no arquivo EDI: " + aCTRC[26], 1)
	Else
		GFELog115:Add("> Tipo Doc.Frt: " + aCTRC[37], 1)
	EndIf
	
	If Empty(aCTRC[39])
		AddPreValid("Tipo de Tributação não definida.", 1)
	Else
		GFELog115:Add("> Tipo Tribut.: " + aCTRC[39], 1)
	EndIf

Return

//--------------------------------------------------------------------
// DefCTRC - Define informações do Conhecimento
// Requerimentos: os Arrays aCTRC, aValores e aNotas preenchidos
//		 Pelo menos uma nota fiscal processada (reg 524) 
//--------------------------------------------------------------------
Static Function DefCTRC()
	Local cOrigem
	Local cDestin
	Local nICMS
	Local cESPDF
	
	dbSelectArea("GW1")
	dbSetOrder(1) // GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC
	If dbSeek(aNotasCTRC[1, 1] + aNotasCTRC[1, 2] + aNotasCTRC[1, 3] + aNotasCTRC[1, 4] + aNotasCTRC[1, 5])
	
		If aEmitentes[10] != GW1->GW1_CDDEST .AND. !Empty()
			GFELog115:Add(" * Destinatário do CTRC diferente da Nota Fiscal. CTRC: " + aEmitentes[10] + ", Nota Fiscal: " + GW1->GW1_CDDEST)
		EndIf
	
		aEmitentes[7]  := GW1->GW1_CDREM
		aEmitentes[9]  := POSICIONE("GU3", 1, xFilial("GU3") + GW1->GW1_CDREM, "GU3_NMEMIT")
		aEmitentes[10] := GW1->GW1_CDDEST
		aEmitentes[12] := POSICIONE("GU3", 1, xFilial("GU3") + GW1->GW1_CDDEST, "GU3_NMEMIT")
		
		cOrigem := Posicione("GU3", 1, xFilial("GU3") + GW1->GW1_CDREM, "GU3_NRCID")
		cDestin := Posicione("GU3", 1, xFilial("GU3") + GW1->GW1_CDDEST, "GU3_NRCID")
		nICMS := aValores[20]
		If nICMS == 0
			nICMS := aValores[24]
		EndIf
		
		//-----------------------------------------------
		// Espécie e Tipo Imposto
		If aCTRC[21] == "1"
			aCTRC[38] := "3" // ICMS Subs. Tributária
		Else
			aCTRC[38] := "1" // ICMS
		EndIf
		
		If !Empty(aCTRC[19])
			If nICMS > 0 .OR. cOrigem != cDestin
				cESPDF := SuperGetMv("MV_ESPDF3",,"")	// ICMS CT-e
			Else
				cESPDF := SuperGetMv("MV_ESPDF2",,"")	// ISS
				aCTRC[38] := "2"
			EndIf
			
			If Empty(cESPDF)
				cESPDF := SuperGetMv("MV_ESPDF1",,"")	// ICMS
			EndIf
		Else
			If nICMS > 0 .OR. cOrigem != cDestin
				cESPDF := SuperGetMv("MV_ESPDF1",,"")	// ICMS CT-e
			Else
				cESPDF := SuperGetMv("MV_ESPDF2",,"")	// ISS
				aCTRC[38] := "2"
			EndIf
		EndIf
		
		aCTRC[36] := cESPDF
		//-----------------------------------------------
		
		//-----------------------------------------------
		// ICMS	Retido
		If aValores[21] == "1"		// Substituição Tributária
			dbSelectArea("GW8")
			GW8->( dbSetOrder(1) )
			If GW8->( dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )		
				aIcms := GFEFnIcms(aEmitentes[1], GW1->GW1_CDREM, GW1->GW1_CDDEST, cOrigem, cDestin, GW1->GW1_USO, GW8->GW8_TPITEM, GW8->GW8_CDCLFR, GW1->GW1_ICMSDC, Posicione("GWN", 1, GW1->GW1_FILIAL + GW1->GW1_NRROM, "GWN_CDTPOP"))
			
				If aIcms[2] == "7"			// Presumido
					aValores[32] := aValores[24] * (1 - (aIcms[4] / 100))
					aValores[33]  := aIcms[4]
				
				ElseIf aIcms[2] == "3"		// Subs-tributária
					aValores[32] := aValores[24]
					aValores[33] := 0
					
				EndIf
			EndIf
		EndIf
		//-----------------------------------------------
			
	Else
		AddPreValid("Erro ao buscar Documento de Carga. Filial: " + aNotasCTRC[1, 1] + ", Tipo: " + aNotasCTRC[1, 2] + ", Emissor: " + aNotasCTRC[1, 3] + ", Série: " + aNotasCTRC[1, 4] + ", Número: " + aNotasCTRC[1, 5])
		Return
	EndIf
	
	//-----------------------------------------------
	// Tipo Conhecimento
	// GW3_TPDF	=>	1: Normal, 2: Complementar Valor, 3: Complementar Imposto, 4: Reentrega, 5: Devolucao, 6: Redespacho, 7: Servico
	If aCTRC[26] $ "N,E,S,T"
		aCTRC[37] := "1"
		
		dbSelectArea("GWU")
		GWU->( DbSetOrder(1) )
		GWU->( DbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )

		While !GWU->( Eof() ) .AND. ;
			   GWU->GWU_FILIAL == GW1->GW1_FILIAL .AND. ;
			   GWU->GWU_CDTPDC == GW1->GW1_CDTPDC .And. ;
			   GWU->GWU_EMISDC == GW1->GW1_EMISDC .And. GWU->GWU_SERDC == GW1->GW1_SERDC .And. ;
			   GWU->GWU_NRDC   == GW1->GW1_NRDC

			If AllTrim(GWU->GWU_CDTRP) == AllTrim(aEmitentes[1])
				If GWU->GWU_SEQ != "01"
   					aCTRC[37] := "1"
   				EndIf
   				Exit
			EndIf
			DbSelectArea("GWU")
	   		GWU->( DbSkip() )
		EndDo			
	ElseIf aCTRC[26] $ "R"
		aCTRC[37] := "4"
		
	ElseIf aCTRC[26] $ "D,O"
		aCTRC[37] := "5"
		
	ElseIf aCTRC[26] $ "C,W,X,Y,Z"
		If aValores[6] != 0
			aCTRC[37] := "2"
		Else
			aCTRC[37] := "3"
		EndIf
		
	EndIf
	//-----------------------------------------------
	
	
	//-----------------------------------------------
	// Tipo de Tributação
	// 1: Tributado, 2: Isento/Não-tributado, 3: Subs Tributária, 4: Diferido, 5: Reduzido, 6: Outros, 7: Presumido
	If aCTRC[38] == "2"			// ISS
		aCTRC[39] := "2"
	ElseIf aCTRC[38] == "3"		// ICMS Subst. Tributária
		aCTRC[39] := "3"
	Else
		dbSelectArea("GU3")
		dbSetOrder(1)
		If dbSeek(xfilial("GU3") + aEmitentes[1])
			If aValores[20] > 0		// Valor Imposto
				If GU3->GU3_APUICM == "1"
					aCTRC[39] := "1"
					
				ElseIf GU3->GU3_APUICM == "2"
					aCTRC[39] := "3"
					
				ElseIf GU3->GU3_APUICM == "3"
					aCTRC[39] := "4"
					
				ElseIf GU3->GU3_APUICM == "4"
					aCTRC[39] := "7"
					
				EndIf
			ElseIf aValores[18] > 0	// Base Imposto
				aCTRC[39] := "6"
			Else
				aCTRC[39] := "2"
			EndIf
		EndIf
	EndIf
	//-----------------------------------------------
Return


//--------------------------------------------------------------------
// Reg521 - Dados da Transportadora
//--------------------------------------------------------------------
Static Function Reg521()
	Local cCNPJ
	
	cErrosGeral	:= ""
	lTranspVld 	:= .T.
	cCNPJ 	    := GetStr(cBuffer, 4, 14)		// 2. CNPJ da Transportadora que emite a fatura/recebe o frete

	dbSelectArea("GU3")
	dbSetOrder(11)
	If dbSeek(xFilial("GU3") + cCNPJ)
		GFELog115:Add("> Transportador Faturamento: " + AllTrim(GU3->GU3_CDEMIT) + " - " + AllTrim(GU3->GU3_NMEMIT))
		
		If GU3->GU3_CDEMIT < cTransIni .OR.GU3->GU3_CDEMIT > cTransFim
			lTranspVld := .F.
		EndIf
			
	Else
		AddPreValid("Transportador não encontrado com o CNPJ: " + cCNPJ + ".")
		lTranspVld := .F.
	EndIf
	
Return


//--------------------------------------------------------------------
// Reg522 - Conhecimentos Embarcados
// aCTRC
//		 1: Filial do CTRC
//		 2: Entrega/Devolução [S: Saída, E: Entrada, D: Devolução]
//	 	..
//		35: Linha atual
//		36: Espécie
//		37: Tipo Doc. Frete
//		38: Tipo Imposto [0: Nenhum, 1: ICMS, 2: ISS, 3: ICMS Subs. Tributaria]
//
// aEmitentes
//	 [1] Transp - Cod Emitente    
//	 [2] Transp - CNPJ
//	 [3] Transp - Nome
//	 [4] Emissor NF - Cod Emitente    
//	 [5] Emissor NF - CNPJ
//	 [6] Emissor NF - Nime
//	 [7] Rem NF - Cod Emitente    
//	 [8] Rem NF - CNPJ
//	 [9] Rem NF - Nime
//	 [10] Dest NF - Cod Emitente    
//	 [11] Dest NF - CNPJ
//	 [12] Dest NF - Nime
//--------------------------------------------------------------------
Static Function Reg522()

	//Se for exclusivo, deve-se usar a filial escolhida em tela
	If cModoGXG == "E"
		aCTRC[1] := cFilAnt
	Else
		aCTRC[1] := ""
	EndIf			

	
	aCTRC[2] := "0"                      // [0: Indefinido, E: Entrega, D: Devolução]

	aCTRC[3] := GetStr(cBuffer,  14,  5) //  3. Série do Conhecimento
	aCTRC[4] := GetStr(cBuffer,  19, 12) //  4. Número do Conhecimento
	aCTRC[5] := GetDate(cBuffer, 31,  8) //  5. Data de Emissão do Conhecimento
	aCTRC[6] := GetStr(cBuffer,  39,  1) //  6. Condição de Frete
	aCTRC[7] := GetStr(cBuffer,  40, 14) //  7. CNPJ do Local/Filial emissora do Conhecimento
	aCTRC[8] := GetStr(cBuffer,  54, 14) //  8. CNPJ do Emissor da Nota Fiscal [Entrega: Embarcador, Devolução: Destinatário]
	aCTRC[9] := GetStr(cBuffer,  68, 14) //  9. CNPJ do Destino do Conhecimento de Devolução
	aCTRC[10]:= GetStr(cBuffer,  82, 14) // 10. CNPJ do Destinatário das notas do Conhecimento (Saída)
	aCTRC[11]:= GetStr(cBuffer,  96, 14) // 11. CNPJ do Consignatário
	aCTRC[12]:= GetStr(cBuffer, 110,  5) // 12. Código Fiscal da Natureza da Operação (CFOP)
	aCTRC[13]:= GetStr(cBuffer, 115,  9) // 13. Placa do Veículo
	aCTRC[14]:= GetStr(cBuffer, 124, 20) // 14. Número do Romaneio
	aCTRC[15]:= GetStr(cBuffer, 144, 20) // 15. Número SAP
	aCTRC[16]:= GetStr(cBuffer, 164, 20) // 16. Outro Nr SAP
	aCTRC[17]:= GetStr(cBuffer, 184, 20) // 17. Outro Nr SAP
	aCTRC[18]:= GetStr(cBuffer, 204, 15) // 18. Identificação do Documento de autorização de carregamento e transporte da transportadora
	aCTRC[19]:= GetStr(cBuffer, 219, 45) // 19. CTE - Chave de Consulta com DV
	aCTRC[20]:= GetStr(cBuffer, 264, 15) // 20. Protocolo do CTRC na SEFAZ (se NF-e)
	aCTRC[21]:= GetStr(cBuffer, 279,  9) // 21. Código numérico da chave de acesso na SEFAZ (se NF-e)
	aCTRC[22]:= GetStr(cBuffer, 288, 10) // 22. Filial emissora do Conhecimento originador do CTRC - Transportadora Contratante
	aCTRC[23]:= GetStr(cBuffer, 298,  5) // 23. Série do Conhecimento originador do CTRC - Transportadora Contratante
	aCTRC[24]:= GetStr(cBuffer, 303, 12) // 24. Número do Conhecimento originador do CTRC - Transportadora Contratante
	aCTRC[25]:= GetStr(cBuffer, 315,  5) // 25. Tipo do meio de transporte
	aCTRC[26]:= GetStr(cBuffer, 320,  1) // 26. Tipo do Conhecimento
	aCTRC[27]:= GetStr(cBuffer, 321,  1) // 27. Tipo de Frete (1: Normal, 2: Exportação, 3: Importação)
	aCTRC[28]:= GetStr(cBuffer, 322,  1) // 28. Ação do Documento (I: Incluir, E: Excluir)
	aCTRC[29]:= GetStr(cBuffer, 323,  1) // 29. Cálculo de Frete diferenciado (S: Sim, N: Não)
	aCTRC[30]:= GetStr(cBuffer, 324, 10) // 30. Tabela de Frete
	aCTRC[31]:= GetStr(cBuffer, 334,  1) // 31. Plano de Carga Rápida (S: Sim, N: Não)
	aCTRC[32]:= GetStr(cBuffer, 335,  2) // 32. UF do Embarcador - Local de Coleta
	aCTRC[33]:= GetStr(cBuffer, 337,  2) // 33. UF do unidade emissora do conhecimento
	aCTRC[34]:= GetStr(cBuffer, 339,  2) // 34. UF do destinatário/local de entrega da mercadoria/nota fiscal

	aCTRC[35]:= GFEFile:nLinAtual        // Linha atual
	aCTRC[38]:= "0"
	
	GFELog115:NewLine()
	GFELog115:Add("Série: " + aCTRC[3] + ", Número: " + aCTRC[4], 0)
	
	
	//--------------------------------------------------------
	// CNPJ x Emitentes
	
	// Transportador
	If !Empty(GetEmitCNPJ(aCTRC[7]))
		aEmitentes[1] := AllTrim(GU3->GU3_CDEMIT)
		aEmitentes[2] := aCTRC[7]
		aEmitentes[3] := AllTrim(GU3->GU3_NMEMIT)	
		
		GFELog115:Add("> Transportador............: " + AllTrim(GU3->GU3_CDEMIT) + " - " + AllTrim(GU3->GU3_NMEMIT))
	Else
		AddPreValid("Emitente não encontrado com o CNPJ do emissor do conhecimento: " + aCTRC[7] + ".", 1)
	EndIf
	
	// Destinatário
	If !Empty(GetEmitCNPJ(aCTRC[10]))
		aEmitentes[10] := GU3->GU3_CDEMIT
		aEmitentes[11] := aCTRC[10]
		aEmitentes[12] := GU3->GU3_NMEMIT
			
		If GU3->GU3_EMFIL == "1"
			GFELog115:Add("> Destinatário Nota Fiscal.: " + AllTrim(GU3->GU3_CDEMIT) + " - " + AllTrim(GU3->GU3_NMEMIT) + " [FILIAL]")
		Else
			GFELog115:Add("> Destinatário Nota Fiscal.: " + AllTrim(GU3->GU3_CDEMIT) + " - " + AllTrim(GU3->GU3_NMEMIT) + " [CLIENTE/FORNECEDOR]")
		EndIf
	EndIf
	//--------------------------------------------------------
	
	AddResult("> Série: " + aCTRC[3] + ", Número: " + aCTRC[4], 0)
	
Return .T.


//--------------------------------------------------------------------
// Reg523 -  Valores do Conhecimento
//--------------------------------------------------------------------
Static Function Reg523()
	aFill(aValores, 0)
	
	aValores[2]		:= GetInt(cBuffer,   4,  6, 2)		//  2. Quantidade total de Volumes/Embalagens
	aValores[3]		:= GetInt(cBuffer,  12,  6, 3)		//  3. Peso Total Transportado (Peso Bruto)
	aValores[4]		:= GetInt(cBuffer,  21,  6, 4)		//  4. Peso Total Cubado
	aValores[5]		:= GetInt(cBuffer,  31,  6, 4)		//  5. Peso Densidade
	aValores[6]		:= GetInt(cBuffer,  41, 13, 2)		//  6. Valor total do frete
	aValores[7]		:= GetInt(cBuffer,  56, 13, 2)		//  7. Valor do Frete por Peso/Volume
	aValores[8]		:= GetInt(cBuffer,  71, 13, 2)		//  8. Frete Valor
	aValores[9]		:= GetInt(cBuffer,  86, 13, 2)		//  9. Frete Ad Valorem
	aValores[10]	:= GetInt(cBuffer, 101, 13, 2)		// 10. Valor SEC/CAT
	aValores[11]	:= GetInt(cBuffer, 116, 13, 2)		// 11. Valor ITR
	aValores[12]	:= GetInt(cBuffer, 131, 13, 2)		// 12. Valor do Despacho
	aValores[13]	:= GetInt(cBuffer, 146, 13, 2)		// 13. Valor do Pedágio
	aValores[14]	:= GetInt(cBuffer, 161, 13, 2)		// 14. Valor ADEME/GRIS
	aValores[15]	:= GetInt(cBuffer, 176, 13, 2)		// 15. Valor Total de Despesas Extras/Adicionais
	aValores[16]	:= GetInt(cBuffer, 191, 13, 2)		// 16. Valor do Desconto ou Acréscimo
	aValores[17]	:= GetStr(cBuffer, 206, 1)			// 17. Indicador de desconto/Acréscimo [A: Acréscimo, D: Desconto, N: Normal]
	
	// ICMS
	aValores[18]	:= GetInt(cBuffer, 207, 13, 2)		// 18. Base ICMS
	aValores[19]	:= GetInt(cBuffer, 222,  3, 2)		// 19. % ICMS
	aValores[20]	:= GetInt(cBuffer, 227, 13, 2)		// 20. Valor ICMS
	
	// ICMS - Subst. Tributária
	aValores[21]	:= GetStr(cBuffer, 242, 1)			// 21. Substituição Tributária? [1: Sim, 2: Não, 3: Isento]
	aValores[22]	:= GetInt(cBuffer, 243, 13, 2)		// 22. Base ICMS - Subst. Tributária
	aValores[23]	:= GetInt(cBuffer, 258,  3, 2)		// 23. % ICMS - Subst. Tributária
	aValores[24]	:= GetInt(cBuffer, 263, 13, 2)		// 24. Valor ICMS - Subst. Tributária
	
	// ISS
	aValores[25]	:= GetInt(cBuffer, 278, 13, 2)		// 25. Base ISS
	aValores[26]	:= GetInt(cBuffer, 293,  3, 2)		// 26. % ISS
	aValores[27]	:= GetInt(cBuffer, 298, 13, 2)		// 27. Valor ISS
	
	aValores[28]	:= GetInt(cBuffer, 313, 13, 2)		// 28. Valor do IR
	aValores[29]	:= GetInt(cBuffer, 328, 3)			// 29. Direito Fiscal  [IC3 : Exportação, Z23 : Com Subst. Tributária, IC0 : Sem Subst. Tributária]
	aValores[30]	:= GetInt(cBuffer, 331, 4)			// 30. Tipo de Imposto [ICM3: Exportação, ICM3: Com Subst. Tributária, ICM1: Sem Subst. Tributária]

Return .T.


//--------------------------------------------------------------------
// Reg524 - Nota Fiscal
//--------------------------------------------------------------------
Static Function Reg524()
	aFill(aNota, "")
	
	
	aNota[2]	:= GetStr(cBuffer,  4, 14)			// 2. CNPJ do Emissor
	aNota[3]	:= GetStr(cBuffer,  18, 9)			// 3. Número da NF
	aNota[4]	:= GetStr(cBuffer,  27, 3)			// 4. Série da NF
	aNota[5]	:= GetDate(cBuffer, 30, 8)			// 5. Data de Emissão
	
	aValores[31] += GetInt(cBuffer, 38, 13, 2)		// 6. Valor da Nota Fiscal
	
	AddNota()

Return .T.


//--------------------------------------------------------------------
// AddNota - Adiciona a nota atual no Array de notas
// Realiza pré-validações
//--------------------------------------------------------------------
Static Function AddNota()
	Local cFilGW1
	Local cCdEmissor
	Local cSerNF
	Local cNrDocCarga
	Local nNrNF
	Local aRetDocTrechoPago[2]
	Local lFindGW1 := .F.
	Local nI
	Local cDsFilial := ''
	
	nNrNF  := Str(Val(aNota[3]))
	cNrDocCarga := AllTrim(cValToChar(nNrNF))
	
	//TWDTH4 - Localiza o Documento de Carga, alteração para localizar documentos quando 
	//existem filiais com o mesmo CNPJ.
	
	GFELog115:Add("- NOTAS FISCAIS" + Replicate(".", 60), 1)

	GU3->( dbSetOrder(11) )
	If GU3->( dbSeek(xFilial("GU3") + aNota[2]) )
		While !GU3->(Eof()) .And. GU3->GU3_FILIAL == xFilial("GU3") .And. AllTrim(GU3->GU3_IDFED) ==  AllTrim(aNota[2])
	
			For nI := Len(cNrDocCarga) To 9
				aRetDocTrechoPago := BuscaDocTrechoPago(GU3->GU3_CDEMIT, aNota[4], GetNrDc(cNrDocCarga, nI), If( xFilial("GXG") != "", xFilial("GXG"), "" ))
				If aRetDocTrechoPago[1]
					lFindGW1 := .T.
					cCdEmissor := GU3->GU3_CDEMIT
					aCTRC[1] := aRetDocTrechoPago[2]
					Exit			
				EndIf		
		
				If lFindGW1
					GFELog115:AddDebug("# Tamanho: " + cValToChar(nI) + cDsFilial + ", Número: " + GetNrDc(cNrDocCarga, nI) + " [Encontrado]", 5)
				Else
					GFELog115:AddDebug("# Tamanho: " + cValToChar(nI) + cDsFilial + ", Número: " + GetNrDc(cNrDocCarga, nI), 5)
				EndIf
			Next
		   GU3->(dbSkip())
		EndDo
			
		// Emissor Nota
		
		//Se achar a nota via buscadotrechopago, usa as informações do emitente para definir aCTRC[2]
		//Se não achar a nota, lê e usa as informações do primeiro emitente buscando por CNPJ  
		If !lFindGW1   
		   GetEmitCNPJ(aCTRC[8])	
    	EndIf
       
    	If GU3->GU3_EMFIL == "1"
			aCTRC[2] := "E"
		    GFELog115:Add("> Emissor Nota Fiscal......: " + AllTrim(GU3->GU3_CDEMIT) + " - " + AllTrim(GU3->GU3_NMEMIT) + " [FILIAL]")
		Else
			aCTRC[2] := "D"
			GFELog115:Add("> Emissor Nota Fiscal......: " + AllTrim(GU3->GU3_CDEMIT) + " - " + AllTrim(GU3->GU3_NMEMIT) + " [CLIENTE/FORNECEDOR]")
        EndIf
		    
	    // Filial do Conhecimento
	    If Empty(aCTRC[1])
	           aCTRC[1] := GFEA115BF(aCTRC[8], .F.)
	           If !Empty(aCTRC[1])
	                  aCTRC[2] := "S"
	                  GFELog115:Add("> Filial.......: " + aCTRC[1] + " [CNPJ do Emissor]", 1)
	                  GFELog115:Add("> CNPJ Filial..: " + aCTRC[8], 1)
	           EndIf
	    EndIf
	    If Empty(aCTRC[1])
	           aCTRC[1] := GFEA115BF(aCTRC[10], .T.)
	           If !Empty(aCTRC[1])
	                  aCTRC[2] := "E"
	                  GFELog115:Add("> Filial.......: " + aCTRC[1] + " [CNPJ do Destinatário]", 1)
	                  GFELog115:Add("> CNPJ Filial..: " + aCTRC[10], 1)
	           EndIf
	    EndIf
	    
	    If Empty(aCTRC[1])
	           aCTRC[1] := GFEA115BF(aCTRC[9], .T.)
	           If !Empty(aCTRC[1])
	                  aCTRC[2] := "D"
	                  GFELog115:Add("> Filial.......: " + aCTRC[1] + " [CNPJ do Destinatário de devolução]", 1)
	                  GFELog115:Add("> CNPJ Filial..: " + aCTRC[9], 1)
	           EndIf
	   EndIf
	EndIf
	
	If lFindGW1
		nCountNFImp++
		GFELog115:Add(">" + cDsFilial + ", CNPJ Emissor: " + GW1->GW1_EMISDC + ", Série: " + GW1->GW1_SERDC + ", Número: " + GW1->GW1_NRDC, 3)
		aADD(aNotasCTRC, {GW1->GW1_FILIAL, GW1->GW1_CDTPDC, GW1->GW1_EMISDC, GW1->GW1_SERDC, GW1->GW1_NRDC, GW1->GW1_DANFE, aNota[2]})
	Else
		AddPreValid("Documento de carga não encontrado ou não possui trecho pago com transportador informado." + cDsFilial + ", Emissor: " + AllTrim(cCdEmissor) + ", Série: " + aNota[4] + ", Número: " + aNota[3], 3)
		aADD(aNotasCTRC, {xFilial("GXH"), "", "", aNota[4], aNota[3], "", aNota[2]})
	EndIf
	//--------------------------------------------------------
	
Return


//--------------------------------------------------------------------
/* BuscaDocTrechoPago
Busca o documento de carga que possuir trecho pago em todas filiais.
Reposiciona a GW1 no documento encontrado.

Parâmetros:
	cEmisDC, cSerDC, cNrDc e cFilDC (opcional)

Retorno:
	Array[2]:
		[1] Sucesso
		[2] Filial do documento de carga 
*/
//--------------------------------------------------------------------
Static Function BuscaDocTrechoPago(cEmisDC, cSerDC, cNrDc, cFilDC)
	Local aRet[2]
	Local cAliasGW1 := GetNextAlias()
	Local cQuery, cWhere
	Local nCount
	Default cFilDC := ""
	
	/*Verificar se há somente um documento com a chave ou número informado. Se houver, este será utilizado.
	  Do contrário, faz a regra de buscar o documento com trecho pago e transportador informado. */
	
	//Cláusula comum aos 2 SQLs
	cWhere := " WHERE GW1.D_E_L_E_T_ = ''"

	If !Empty(cFilDC)
		cWhere += " AND GW1_FILIAL = '" + cFilDC + "'" 
	EndIf

	cWhere += " AND GW1_EMISDC = '" + cEmisDC + "'" 
	cWhere += " AND GW1_SERDC = '" + cSerDC + "'" 
	cWhere += " AND GW1_NRDC = '" + cNrDc + "'"
	
	//Contagem de documentos de carga	
	cQuery := "SELECT COUNT(*) GW1_COUNT FROM " + RetSQLName("GW1") + " GW1" + cWhere

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW1, .F., .T.)
	dbSelectArea(cAliasGW1)	
	nCount := (cAliasGW1)->GW1_COUNT 
	
	GFELog115:Add("cQuery > " + cQuery ,1)
	
	If nCount == 0
		GFELog115:Add("# Busca documento com mesmo número não encontrou registro.",1)

		aRet[1] := .F.
		aRet[2] := ""
	ElseIf nCount == 1		
		(cAliasGW1)->(DBCloseArea()) 
		cQuery := "SELECT GW1_FILIAL, R_E_C_N_O_ FROM " + RetSQLName("GW1") + " GW1" + cWhere
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW1, .F., .T.)
		dbSelectArea(cAliasGW1)
		(cAliasGW1)->(dbGoTop())		

		GFELog115:Add("# Busca documento com mesmo número encontrou 1 registro. Filial: " + (cAliasGW1)->GW1_FILIAL,1)

		dbSelectArea("GW1")
		dbGoTo((cAliasGW1)->R_E_C_N_O_)		

		aRet[1] := .T.
		aRet[2] := (cAliasGW1)->GW1_FILIAL
	Else	
		//Verificação da filial que possui o documento de carga com trecho pago e transportador informado.
		
		GFELog115:Add("# Busca documento com mesmo número encontrou mais de 1 registro.",1)
		
		(cAliasGW1)->(DBCloseArea()) 
		
		cQuery := "SELECT GW1_FILIAL, GW1.R_E_C_N_O_ "
		cQuery += " FROM " + RetSQLName("GW1") + " GW1, " + RetSQLName("GWU") + " GWU "
		cQuery += cWhere
		cQuery += " AND GWU_FILIAL = GW1_FILIAL"
		cQuery += " AND GWU_CDTPDC = GW1_CDTPDC"
		cQuery += " AND GWU_EMISDC = GW1_EMISDC"
		cQuery += " AND GWU_SERDC  = GW1_SERDC"
		cQuery += " AND GWU_NRDC   = GW1_NRDC"
		cQuery += " AND GWU_PAGAR  = '1'"
		cQuery += " AND GWU_CDTRP <> '' "
		cQuery += " AND GWU.D_E_L_E_T_ = ''"
		cQuery := ChangeQuery(cQuery)
	
		GFELog115:Add("# Busca documento com trecho pago e transportador informado. SQL: [" + cQuery + "]",1)

		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasGW1, .F., .T.)
		dbSelectArea(cAliasGW1)
		(cAliasGW1)->( dbGoTop() )
		If !(cAliasGW1)->(Eof())
			dbSelectArea("GW1")
			dbGoTo((cAliasGW1)->R_E_C_N_O_)

			GFELog115:Add("# Busca documento com trecho pago e transportador informado. Filial: " + (cAliasGW1)->GW1_FILIAL,1)

			aRet[1] := .T.
			aRet[2] := (cAliasGW1)->GW1_FILIAL
		Else
			//Apesar de encontrar mais de um documento, pode ser que em ambas as filiais estejam com transportador em branco ou tipo de frete não pago.

			GFELog115:Add("# Busca documento com trecho pago e transportador informado não encontrou registro.",1)

			aRet[1] := .F.
			aRet[2] := ""
		EndIf
	EndIf
	
	(cAliasGW1)->(DBCloseArea())
	
Return aRet


//--------------------------------------------------------------------
// Reg525 - Dados de Entrega Casada
//--------------------------------------------------------------------
Static Function Reg525()


Return .T.


//--------------------------------------------------------------------
// Reg527 - Dados do Consignatário
//--------------------------------------------------------------------
Static Function Reg527()


Return .T.


//--------------------------------------------------------------------
// Reg529 - Total de Conhecimentos
//--------------------------------------------------------------------
Static Function Reg529()


Return .T.


//--------------------------------------------------------------------
// GetEmitCNPJ - Retorna o código do emitente pelo CNPJ
//--------------------------------------------------------------------
Static Function GetEmitCNPJ(cCNPJ)

	// Procura por CNPJ ou suprime os 3 primeiros dígitos para os casos de CPF com 0 à esquerda.
	If !Empty(cCNPJ)		
		dbSelectArea("GU3")
		dbSetOrder(11)
		If dbSeek(xFilial("GU3") + cCNPJ) .Or. dbSeek(xFilial("GU3") + SubStr(cCNPJ, 4, 11)) 	
			Return GU3->GU3_CDEMIT
		EndIf
	EndIf
	
Return("")


//--------------------------------------------------------------------
// CheckErros - Verifica os erros encontrados para o CTRC atual
//--------------------------------------------------------------------
Static Function CheckErros()
	Local cCab := ""
	If !Empty(cErrosCTRC)
		If !Empty(aEmitentes[1])
			cCab := "Transp: " + aEmitentes[1] + " - " + aEmitentes[3]
		EndIf
		
		If !Empty(aCTRC[4])
			If !Empty(cCab)
				cCab += ", "
			EndIf
			cCab += "Série: " + aCTRC[3] + ", Número: " + aCTRC[4]
		EndIf
		
		If !Empty(cCab)
			cErrosCTRC = cCab + CHR(13) + CHR(10) + cErrosCTRC + CHR(13) + CHR(10)
		EndIf
		
		cErrosGeral += cErrosCTRC
		cErrosCTRC := ""
	EndIf
Return


//--------------------------------------------------------------------
// PrintErros - Adiciona os erros encontrados na tela de resultado final
//--------------------------------------------------------------------
Static Function PrintErros()
	If !Empty(cErrosGeral)
		cErrosGeral = "ARQUIVO: " + UPPER(cNomeArq) + CHR(13) + CHR(10) + ;
					   Replicate('-', 50) + CHR(13) + CHR(10) + ;
					   cErrosGeral
		// GFEResult:AddPreValid("> Filial: " + AllTrim((cAliasSQL)->GWU_FILIAL) + ", Tipo Doc: " + AllTrim((cAliasSQL)->GWU_CDTPDC) + ", Emissor: " + AllTrim((cAliasSQL)->GWU_EMISDC) + ", Série: " + AllTrim((cAliasSQL)->GWU_SERDC) + ", Número: " + AllTrim((cAliasSQL)->GWU_NRDC))
		GFEResult:AddErro(cErrosGeral)
		cErrosGeral := ""
	Else
		If !Empty(cErrosCTRC)
			// Retira espaços das mensagens
			cErrosCTRC := AllTrim(cErrosCTRC)
			cErrosCTRC := StrTran(cErrosCTRC, CHR(13) + CHR(10) + " ", CHR(13) + CHR(10))
			cErrosCTRC := StrTran(cErrosCTRC, CHR(13) + CHR(10) + " ", CHR(13) + CHR(10))
			
			GFEResult:AddErro(cErrosCTRC)
		EndIf
	EndIf
Return


//--------------------------------------------------------------------
// AddResult - Adiciona informações na tela de resultados
//--------------------------------------------------------------------
Static Function AddResult(cMsg, nIdent, lAddLog)
	Default nIdent := 4
	Default lAddLog := .F.
	
	GFEResult:Add(cMsg, nIdent)
	
	If lAddLog
		GFELog115:Add(cMsg, nIdent)
	EndIf
Return


//--------------------------------------------------------------------
// AddPreValid - Inclui erros de pré-validação no registro GXG
//				 Validações que não impedem a importação
//		Exemplo: Data de emissão não informada
//--------------------------------------------------------------------
Static Function AddPreValid(cMsg, nIdent)
	Default nIdent := 1
	
	cMsgPreVal += "- " + cMsg + CHR(13) + CHR(10)
	
	cErrosCTRC += "  ** " + cMsg + CHR(13) + CHR(10)
	
	GFELog115:Add("** " + cMsg, nIdent)
Return

//--------------------------------------------------------------------
// SetField - Formata um campo de acordo com sua Picture
//--------------------------------------------------------------------
Static Function SetField(nValor, cCampo, lValid)
	Local cValor
	Local nRet
	Local aTamSX3 := TamSX3(cCampo)
	Default lValid := .T.
	
	cValor := cValToChar(Round(nValor, 0))
	cValor := StrTran(cValor, ".", "")
	cValor := StrTran(cValor, ",", "")
	
	If aTamSX3[2] > 0
		cValor := AllTrim(Transform(nValor, Replicate("9", aTamSX3[1]) + "." + Replicate("9", aTamSX3[2])))
	Else
		cValor := AllTrim(Transform(nValor, Replicate("9", aTamSX3[1])))
	EndIf
	
	If Len(cValor) > aTamSX3[1]
		If lValid
			AddPreValid("Erro no campo: " + cCampo + ". Valor '" + cValToChar(nValor) + "' com formato inválido ou não suportado.")
		EndIf
		GFELog115:Add("# Campo: " + cCampo + ", Tamanho: " + cValToChar(aTamSX3[1]) + "." + cValToChar(aTamSX3[2]) + ", Valor: " + cValToChar(nValor), 1)
		
		Return(0)
	EndIf	
	
	nRet   := Val(cValor)
Return(nRet)

//--------------------------------------------------------------------
// GetNrDc - Retorna o Número do Documento de carga formatado
//--------------------------------------------------------------------
Static Function GetNrDc(cNrDc, nTamanho)
	Local cRet
	
	cRet := AllTrim(cNrDc)
	
	If nTamanho - Len(cRet) > 0
		cRet := Replicate("0", nTamanho - Len(cRet)) + cRet
	EndIf
	
	cRet := PadR(cRet, tGW1_NRDC)

Return(cRet)


//--------------------------------------------------------------------
// GetStr - Extrai parte de uma String
//--------------------------------------------------------------------
Static Function GetStr(cBuffer, nPos, nTamanho)
	Local cRet := ""
	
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

Static Function X2MODO(cTab)
	Local cRet := ''

	dbSelectArea("SX2")
	SX2->(dbSetOrder(1))
	If SX2->( dbSeek(cTab) )
		cRet := SX2->X2_MODO
	EndIf
Return cRet

