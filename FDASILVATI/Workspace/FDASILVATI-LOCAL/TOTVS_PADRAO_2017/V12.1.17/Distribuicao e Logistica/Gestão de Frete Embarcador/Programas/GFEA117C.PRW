#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

Static __nTamNrDC  := TamSX3("GW1_NRDC")[1]
Static s_VLCNPJ := SuperGetMV("MV_VLCNPJ",,"1")

Function GFEA117C()

	Local aOcorTOTVS[26]
	Local cNRIMP := ""
	Local cFilialOcor := MV_PAR03
	Local lCont := .F.
	Local nI
	Local nContLinhas := 0 	
	Local nCont := 0
	Local aRet[2]
	Local cQuery    := ''
	Local cAliasQry := GetNextAlias()
	Local lTrecho := .F.
	Local lFirst := .F.
	Local lFirst2 := .F.
	Local lCont := .F.
	Local cMsgPreVal := ""
	Local lEncTipo := .T.
	Local nContZero := 0
	Local lContZero := .F.
	Local nJ
	Local cNrDC := ""
	Local lEncDoc := .F.
	Local nCountDC   	:= 0
	
	While !GFEFile:FEof()
	
		cBuffer := GFEFile:Line()
		lTrecho := .F.
		lFirst 	:= .F.
		lFirst2 := .F.
		lCont 	:= .F.
		nCont 	:= 0
		lContZero := .F.
		nContZero := 1
		cMsgPreVal := ""
		cNrDC := ""
		lEncDoc := .F.
		nCountDC   	:= 0

		cNRIMP := GETSXENUM("GXL", "GXL_NRIMP")
		nContLinhas++
		aOcorTOTVS := GFEStrToArr(cBuffer, ";")
		
		/*
		aOcorTOTVS[1]  //Identificador de Layout
		aOcorTOTVS[2]  //Identificador de registro
		aOcorTOTVS[3]  //Versão do Layout
		aOcorTOTVS[4]  //CNPJ Embarcador
		aOcorTOTVS[5]  //CNPJ Transportador
		aOcorTOTVS[6]  //Chave NF-e
		aOcorTOTVS[7]  //CNPJ Emissor NF
		aOcorTOTVS[8]  //Serie NF
		aOcorTOTVS[9]  //Numero NF
		aOcorTOTVS[10] //Data Emissão NF
		aOcorTOTVS[11] //Trecho
		aOcorTOTVS[12] //Evento
		aOcorTOTVS[13] //Data Ocorrência
		aOcorTOTVS[14] //Hora Ocorrência
		aOcorTOTVS[15] //Código Tipo Ocorrência
		aOcorTOTVS[16] //Código Motivo Ocorrência
		aOcorTOTVS[17] //Peso Entrega em KG
		aOcorTOTVS[26] //Recebedor
		*/
		
		If Len(aOcorTOTVS) < 14
			aRet[1] := .F.
			aRet[2] := "Arquivo inválido."	
			GFEResult:AddErro("Arquivo: '" + cNomeArq + "' inválido.")
			GFELog117:NewLine()
			GFELog117:Save()
			lArquivoValido := .F.
		EndIf
		
		aOcorTOTVS[1]  := Alltrim(aOcorTOTVS[1])   //Identificador de Layout
		aOcorTOTVS[2]  := Alltrim(aOcorTOTVS[2])   //Identificador de registro
		aOcorTOTVS[3]  := Alltrim(aOcorTOTVS[3])   //Versão do Layout
		aOcorTOTVS[4]  := Alltrim(aOcorTOTVS[4])   //CNPJ Embarcador
		aOcorTOTVS[5]  := Alltrim(aOcorTOTVS[5])   //CNPJ Transportador
		aOcorTOTVS[6]  := Alltrim(aOcorTOTVS[6])   //Chave NF-e
		aOcorTOTVS[7]  := Alltrim(aOcorTOTVS[7])   //CNPJ Emissor NF
		aOcorTOTVS[8]  := Alltrim(aOcorTOTVS[8])   //Serie NF
		aOcorTOTVS[9]  := Alltrim(aOcorTOTVS[9])   //Numero NF
		aOcorTOTVS[10] := Alltrim(aOcorTOTVS[10]) //Data Emissão NF
		aOcorTOTVS[11] := Alltrim(aOcorTOTVS[11]) //Trecho
		aOcorTOTVS[12] := Alltrim(aOcorTOTVS[12]) //Evento
		aOcorTOTVS[13] := Alltrim(aOcorTOTVS[13]) //Data Ocorrência
		aOcorTOTVS[14] := Alltrim(aOcorTOTVS[14]) //Hora Ocorrência
		
		For nI := 1 To (30 - Len(aOcorTOTVS))
			aAdd(aOcorTOTVS, "")
		Next nI
		
		If aOcorTOTVS[2] != '01' .Or. aOcorTOTVS[3] != '100'
			aRet[1] := .F.
			aRet[2] := "Arquivo inválido."
			GFEResult:AddErro("Arquivo: '" + cNomeArq + "' inválido.")
			GFELog117:NewLine()
			GFELog117:Save()
			lArquivoValido := .F.
		EndIf
		
		If lArquivoValido
			//Remove a formatação do CNPJ, caso venha formatado.
			If SubStr(aOcorTOTVS[4], 3, 1) == "."
				aOcorTOTVS[4] := SubStr(aOcorTOTVS[4], 1, 2) + SubStr(aOcorTOTVS[4], 4, 3) + SubStr(aOcorTOTVS[4], 8, 3) + SubStr(aOcorTOTVS[4], 12, 4) + SubStr(aOcorTOTVS[4], 17, 2)
			EndIf
			
			If SubStr(aOcorTOTVS[5], 3, 1) == "."
				aOcorTOTVS[5] := SubStr(aOcorTOTVS[5], 1, 2) + SubStr(aOcorTOTVS[5], 4, 3) + SubStr(aOcorTOTVS[5], 8, 3) + SubStr(aOcorTOTVS[5], 12, 4) + SubStr(aOcorTOTVS[5], 17, 2)
			EndIf
			
			If SubStr(aOcorTOTVS[7], 3, 1) == "."
				aOcorTOTVS[7] := SubStr(aOcorTOTVS[7], 1, 2) + SubStr(aOcorTOTVS[7], 4, 3) + SubStr(aOcorTOTVS[7], 8, 3) + SubStr(aOcorTOTVS[7], 12, 4) + SubStr(aOcorTOTVS[7], 17, 2)
			EndIf
			
			If SubStr(aOcorTOTVS[26], 3, 1) == "."
				aOcorTOTVS[26] := SubStr(aOcorTOTVS[26], 1, 2) + SubStr(aOcorTOTVS[26], 4, 3) + SubStr(aOcorTOTVS[26], 8, 3) + SubStr(aOcorTOTVS[26], 12, 4) + SubStr(aOcorTOTVS[26], 17, 2)
			EndIf
			
			If Len(aOcorTOTVS[12]) == 2
				aOcorTOTVS[12] := SubStr(aOcorTOTVS[12], 2, 1)
			EndIf
			
			//Remove a formatação da data, caso venha formatada. Ajusta para o padrão AAAAMMDD. Ajusta o ano caso venha com 2 posições apenas.
			If SubStr(aOcorTOTVS[13], 3, 1) == "/" .Or. SubStr(aOcorTOTVS[13], 3, 1) == "-"
				aOcorTOTVS[13] := If( Len(SubStr(aOcorTOTVS[13], 7)) == 2, "20" + SubStr(aOcorTOTVS[13], 7), SubStr(aOcorTOTVS[13], 7) ) + SubStr(aOcorTOTVS[13], 4, 2) +  SubStr(aOcorTOTVS[13], 1, 2)
			Else
				If Len(aOcorTOTVS[13]) > 6 .And. !(Val(SubStr(aOcorTOTVS[13], 3, 2)) > 12)
					aOcorTOTVS[13] := SubStr(aOcorTOTVS[13], 5) + SubStr(aOcorTOTVS[13], 3, 2) +  SubStr(aOcorTOTVS[13], 1, 2)
				EndIf
			EndIf
			
			//Formata o valor da hora.
			If (SubStr(aOcorTOTVS[14], 3, 1) == ":")
				aOcorTOTVS[14] := SubStr(aOcorTOTVS[14], 1, 2) + SubStr(aOcorTOTVS[14], 4, 2)
			EndIf
			
			RecLock("GXL", .T.)
				GXL->GXL_FILIAL := xFilial("GXL")
				GXL->GXL_MARKBR := Iif(IsBlind(), "", oBrowse117:Mark())
				GXL->GXL_NRIMP	:= cNRIMP
				GXL->GXL_EDINRL	:= nContLinhas
				GXL->GXL_EDILIN	:= cBuffer
				GXL->GXL_EDIARQ := cNomeArq
				GXL->GXL_DTIMP	:= Date()	
				GXL->GXL_ALTER	:= "2"
				GXL->GXL_EDISIT := "1"
				//GXL->GXL_EDIMSG
				GXL->GXL_USUIMP	:= cUserName
				GXL->GXL_FILOCO := cFilialOcor
				GXL->GXL_DTOCOR := STOD(aOcorTOTVS[13]) //Data Ocorrência
				GXL->GXL_HROCOR := aOcorTOTVS[14] //Hora Ocorrência
				//GXL->GXL_CODOBS
				//GXL->GXL_OBS
				If Empty(aOcorTOTVS[6])
					GW1->(dbSetOrder(13))
					If GW1->(dbSeek(Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT")+PadR(aOcorTOTVS[8], TamSX3("GW1_SERDC")[1])+PadR(aOcorTOTVS[9], TamSX3("GW1_NRDC")[1])))
						GXL->GXL_FILDC 	:= GW1->GW1_FILIAL
						GXL->GXL_EMISDC := Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT")
						GXL->GXL_SERDC 	:= aOcorTOTVS[8]  //Serie NF
						GXL->GXL_NRDC 	:= aOcorTOTVS[9]  //Numero NF
					Else
						GW1->(dbGoBottom())
						For nI := 1 to Len(Alltrim(GW1->GW1_NRDC))
							If SubStr(Alltrim(GW1->GW1_NRDC), nI, 1) == "0" .And. !lCont
								nCont++
							Else
								lCont := .T.
							EndIf
						Next nI
						
						For nJ := 1 to Len(aOcorTOTVS[9])
							If SubStr(aOcorTOTVS[9], nJ, 1) == "0" .And. !lContZero
								nContZero++
							Else
								lContZero := .T.
							EndIf
						Next nI
						
						If GW1->(dbSeek(Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT")+PadR(aOcorTOTVS[8], TamSX3("GW1_SERDC")[1])+StrZero(Val(aOcorTOTVS[9]), nCont)))
							GXL->GXL_FILDC 	:= GW1->GW1_FILIAL
							GXL->GXL_EMISDC := Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT")  //CNPJ Emissor NF
							GXL->GXL_SERDC 	:= aOcorTOTVS[8]  //Serie NF
							GXL->GXL_NRDC 	:= StrZero(Val(aOcorTOTVS[9]), nCont)  //Numero NF
						
						Else
							If GW1->(dbSeek(Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT")+PadR(aOcorTOTVS[8], TamSX3("GW1_SERDC")[1]) + SubStr(aOcorTOTVS[9], nContZero)))
								GXL->GXL_FILDC 	:= GW1->GW1_FILIAL
								GXL->GXL_EMISDC := Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT")  //CNPJ Emissor NF
								GXL->GXL_SERDC 	:= aOcorTOTVS[8]  //Serie NF
								GXL->GXL_NRDC 	:= SubStr(aOcorTOTVS[9], nContZero)  //Numero NF
								
							Else
								GFELog117:Add("** Documento de Carga não encontrado.", 1)
								GFELog117:Add("- Tentativa de busca do número com zeros à esquerda.", 1)
								lEncDoc := .F.
								cNrDC   := aOcorTOTVS[9]
								// Regra para buscar o número da nota fiscal no GFE:
								// Inicia a busca a partir do número sem zeros à esquerda e enquanto
								// não encontrar vai adicionando os zeros até o limite (tam. campo GW1_NRDC)
								For nCountDC := Len(cNrDC) To __nTamNrDC
									cNrDC := PadL(cNrDC, nCountDC, "0")
									If !Empty(cNrDC)
										dbSelectArea("GW1")
							    		GW1->( dbSetOrder(13)) //Índice muda quando funcionalidade de chave única protheus estiver habilitada
										
							    		If GW1->(dbSeek(Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT") + PadR(aOcorTOTVS[8], TamSX3("GW1_SERDC")[1]) + cNrDC))
											lEncDoc := .T.
											GFELog117:Add("> Número.: " + cNrDC + "[Encontrado]", 1)
											Exit
										Else
											GFELog117:Add("> Número.: " + cNrDC, 1)
										EndIf
									EndIf
								Next
							
								If GW1->(dbSeek(Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT") + PadR(aOcorTOTVS[8], TamSX3("GW1_SERDC")[1]) + cNrDC))
									GXL->GXL_FILDC 	:= GW1->GW1_FILIAL
									GXL->GXL_EMISDC := Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT")  //CNPJ Emissor NF
									GXL->GXL_SERDC 	:= aOcorTOTVS[8]  //Serie NF
									GXL->GXL_NRDC 	:= cNrDC  //Numero NF
								
								Else
									GXL->GXL_EMISDC := Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[7],"GU3_CDEMIT")  //CNPJ Emissor NF
									GXL->GXL_SERDC 	:= aOcorTOTVS[8]  //Serie NF
									GXL->GXL_NRDC 	:= aOcorTOTVS[9]  //Numero NF
									aRet[1] := .F.
									aRet[2] := "Não foi encontrado o Documento de Carga: Série " + aOcorTOTVS[8] + "/Numero " + aOcorTOTVS[9] + " no SIGAGFE. Verifique se o Documento foi cadastrado ou se o arquivo importado está correto."
									GFELog117:Add("  ** Não foi encontrado o Documento de Carga: Série " + aOcorTOTVS[8] + "/Numero " + aOcorTOTVS[9] + " no SIGAGFE. Verifique se o Documento foi cadastrado ou se o arquivo importado está correto.")
									cMsgPreVal += "  ** Não foi encontrado o Documento de Carga: Série " + aOcorTOTVS[8] + "/Numero " + aOcorTOTVS[9] + " no SIGAGFE. Verifique se o Documento foi cadastrado ou se o arquivo importado está correto." + CRLF			
								
								EndIf
							EndIf
						EndIf
					EndIf
				Else
					GW1->(dbSetOrder(12))
					If GW1->(dbSeek(aOcorTOTVS[6]))
						GXL->GXL_FILDC 	:= GW1->GW1_FILIAL
						GXL->GXL_EMISDC := GW1->GW1_EMISDC
						GXL->GXL_SERDC 	:= GW1->GW1_SERDC
						GXL->GXL_NRDC 	:= GW1->GW1_NRDC
					
					Else
						aRet[1] := .F.
						aRet[2] := "Documento de Carga não encontrado no SIGAGFE a partir da DANFE : " + aOcorTOTVS[6] + ". Verifique se o Documento foi cadastrado ou se o arquivo importado está correto."
						GFELog117:Add("  ** Documento de Carga não encontrado no SIGAGFE a partir da DANFE: " + aOcorTOTVS[6] + ".  Verifique se o Documento foi cadastrado ou se o arquivo importado está correto.")
						cMsgPreVal += "  ** Documento de Carga não encontrado no SIGAGFE a partir da DANFE: " + aOcorTOTVS[6] + ".  Verifique se o Documento foi cadastrado ou se o arquivo importado está correto." + CRLF
					
					EndIf
				EndIf
				
				If !Empty(aOcorTOTVS[5]) .And. (Empty(aOcorTOTVS[11]) .Or. aOcorTOTVS[11] $ '0;9')
					
					//Verifica raiz CNPJ.
					GU3->(dbSetOrder(11))
					If GU3->(dbSeek(xFilial("GU3")+aOcorTOTVS[5]))
						If s_VLCNPJ == "1"
							GWU->(dbSetOrder(1))
							If GWU->(dbSeek(GW1->(GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC)))
								If aOcorTOTVS[5] == Posicione("GU3",1,xFilial("GU3")+GWU->GWU_CDTRP,"GU3_IDFED")
									GXL->GXL_CDTRP := Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[5],"GU3_CDEMIT")
								Else
									aRet[1] := .F.
									aRet[2] := "Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado."
									GFELog117:Add("  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado.")
									cMsgPreVal += "  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado." + CRLF
								EndIf
							EndIf
						Else
							If s_VLCNPJ == "2"
								GWU->(dbSetOrder(1))
								If GWU->(dbSeek(GW1->(GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC)))
									If SubStr(aOcorTOTVS[5],1,8) == SubStr(Posicione("GU3",1,xFilial("GU3")+GWU->GWU_CDTRP,"GU3_IDFED"),1,8)
										GXL->GXL_CDTRP := Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[5],"GU3_CDEMIT")
									Else
										aRet[1] := .F.
										aRet[2] := "Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado."
										GFELog117:Add("  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado.")
										cMsgPreVal += "  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado." + CRLF
									EndIf
								EndIf
							EndIf
						EndIf
						
					ElseIf s_VLCNPJ == "2"
						If GU3->(dbSeek(xFilial("GU3")+SubStr(aOcorTOTVS[5],1,8)))
							GXL->GXL_CDTRP := GU3->GU3_CDEMIT
						Else
							aRet[1] := .F.
							aRet[2] := "Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador com mesma raiz de CNPJ não encontrado."
							GFELog117:Add("  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador com mesma raiz de CNPJ não encontrado.")
							cMsgPreVal += "  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador com mesma raiz de CNPJ não encontrado." + CRLF
						EndIf
					Else
						aRet[1] := .F.
						aRet[2] := "Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado."
						GFELog117:Add("  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado.")
						cMsgPreVal += "  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Transportador não encontrado." + CRLF
						
					EndIf
				
				ElseIf Empty(aOcorTOTVS[5]) .And. !Empty(aOcorTOTVS[11])
					GWU->(dbSetOrder(1))
					If GWU->(dbSeek(GW1->(GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC) + "0" + aOcorTOTVS[11]))
						GXL->GXL_CDTRP := GWU->GWU_CDTRP //CNPJ Transportador
					
					Else
						aRet[1] := .F.
						aRet[2] := "Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto."
						GFELog117:Add("  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto.")
						cMsgPreVal += "  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto." + CRLF
					
					EndIf
				ElseIf !Empty(aOcorTOTVS[5]) .And. !Empty(aOcorTOTVS[11])
					//Valida o trecho informado com o CNPJ do transportador. Se nao corresponder retornar erro.
					//Raiz CNPJ.
					GWU->(dbSetOrder(1))
					If GWU->(dbSeek(GW1->(GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC) + "0" + aOcorTOTVS[11]))
						If s_VLCNPJ == "1"
							If Alltrim(Posicione("GU3",1,xFilial("GU3")+GWU->GWU_CDTRP,"GU3_IDFED")) == aOcorTOTVS[5] //CNPJ Transp == aOcorTOTVS[5]
								GXL->GXL_CDTRP := GWU->GWU_CDTRP //CNPJ Transportador
							Else
								aRet[1] := .F.
								aRet[2] := "CNPJ do Transportador não corresponde ao trecho informado no arquivo. Documento de Carga: Série " + GW1->GW1_SERDC + "/Numero " + GW1->GW1_NRDC
								GFELog117:Add("  ** CNPJ do Transportador não corresponde ao trecho informado no arquivo.Documento de Carga: Série " + GW1->GW1_SERDC + "/Numero " + GW1->GW1_NRDC )
								cMsgPreVal += "  ** CNPJ do Transportador não corresponde ao trecho informado no arquivo.Documento de Carga: Série " + GW1->GW1_SERDC + "/Numero " + GW1->GW1_NRDC + CRLF
							EndIf
						Else 
							If s_VLCNPJ == "2"
								If SubStr(Alltrim(Posicione("GU3",1,xFilial("GU3")+GWU->GWU_CDTRP,"GU3_IDFED")),1,8) == SubStr(aOcorTOTVS[5],1,8)
									GXL->GXL_CDTRP := Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[5],"GU3_CDEMIT") //CNPJ Transportador
								Else
									aRet[1] := .F.
									aRet[2] := "CNPJ do Transportador não corresponde ao trecho informado no arquivo. Documento de Carga: Série " + GW1->GW1_SERDC + "/Numero " + GW1->GW1_NRDC
									GFELog117:Add("  ** CNPJ do Transportador não corresponde ao trecho informado no arquivo.Documento de Carga: Série " + GW1->GW1_SERDC + "/Numero " + GW1->GW1_NRDC )
									cMsgPreVal += "  ** CNPJ do Transportador não corresponde ao trecho informado no arquivo.Documento de Carga: Série " + GW1->GW1_SERDC + "/Numero " + GW1->GW1_NRDC + CRLF
								EndIf
							EndIf
						EndIf
					
					Else
						aRet[1] := .F.
						aRet[2] := "Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto."
						GFELog117:Add("  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto.")
						cMsgPreVal += "  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto." + CRLF
					
					EndIf
				ElseIf Empty(aOcorTOTVS[5]) .And. Empty(aOcorTOTVS[11])
					//Localiza o trecho e se for trecho único atribui o CNPJ do transportador.
					cQuery := "SELECT * FROM " + RetSQLName("GWU") + " GWU"
					cQuery += "WHERE GWU.GWU_FILIAL = '" + GW1->GW1_FILIAL + "'" 
					cQuery += "AND GWU.GWU_CDTPDC = '" + GW1->GW1_CDTPDC + "'"
					cQuery += "AND GWU.GWU_EMISDC = '" + GW1->GW1_EMISDC + "'"
					cQuery += "AND GWU.GWU_SERDC = '" + GW1->GW1_SERDC + "'"
					cQuery += "AND GWU.GWU_NRDC = '" + GW1->GW1_NRDC + "'"
					cQuery := ChangeQuery(cQuery)
					DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
					
					While (cAliasQry)->(!Eof())
					
						(cAliasQry)->(DbSkip())
						lTrecho := .T.
					EndDo 
							
					If !lTrecho
						GWU->(dbSetOrder(1))
						If GWU->(dbSeek(GW1->(GW1_FILIAL+GW1_CDTPDC+GW1_EMISDC+GW1_SERDC+GW1_NRDC)))
							GXL->GXL_CDTRP := GWU->GWU_CDTRP //CNPJ Transportador
						
						Else
							aRet[1] := .F.
							aRet[2] := "Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto."
							GFELog117:Add("  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto.")
							cMsgPreVal += "  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Verifique se o trecho foi informado e está correto." + CRLF
						
						EndIf
					
					Else
						aRet[1] := .F.
						aRet[2] := "Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Informe o CNPJ do Transportador ou o Trecho do Documento de Carga."
						GFELog117:Add("  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Informe o CNPJ do Transportador ou o Trecho do Documento de Carga.")
						cMsgPreVal += "  ** Não foi possível determinar o trecho do Documento de Carga: Série " + GW1->GW1_SERDC+ "/Numero " + GW1->GW1_NRDC + ". Informe o CNPJ do Transportador ou o Trecho do Documento de Carga." + CRLF
					
					EndIf
				EndIf 
				
				If Empty(aOcorTOTVS[12]) .And. !Empty(aOcorTOTVS[15])
					GXL->GXL_CDTIPO := aOcorTOTVS[15] //Código Tipo Ocorrência
					
					If Empty(aOcorTOTVS[16])	
						GU4->(dbSetOrder(2))
						If GU4->(dbSeek(xFilial("GU4")+aOcorTOTVS[15]))
							GU6->(dbSetOrder(1))
							If GU6->(dbSeek(xFilial("GU6")+GU4->GU4_CDMOT))
								While !GU6->(Eof()) .And. GU6->GU6_FILIAL == xFilial("GU6") .And. GU6->GU6_CDMOT == GU4->GU4_CDMOT
									If GU6->GU6_SIT == "1" .And. !lFirst
										GXL->GXL_CDMOT	:= GU6->GU6_CDMOT //Código Motivo Ocorrência
										lFirst := .T.
										Loop
									EndIf
									
									GU6->(dbSkip())
								EndDo
							EndIf
						EndIf
						
					Else
						GXL->GXL_CDMOT	:= aOcorTOTVS[16]
					
					EndIf
				ElseIf !Empty(aOcorTOTVS[12]) .And. !Empty(aOcorTOTVS[15]) //Se veio evento e tipo preenchidos.
					GU5->(dbSetOrder(1))
					If GU5->(dbSeek(xFilial("GU5")+aOcorTOTVS[15]))
						If aOcorTOTVS[12] <> GU5->GU5_EVENTO
							aRet[1] := .F.
							aRet[2] := "Tipo da Ocorrência com Evento diferente do Evento informado no arquivo."
							GFELog117:Add("  ** Tipo da Ocorrência com Evento diferente do Evento informado no arquivo.")
							cMsgPreVal += "  ** Tipo da Ocorrência com Evento diferente do Evento informado no arquivo." + CRLF
							lEncTipo := .F.
						EndIf
					Else
						aRet[1] := .F.
						aRet[2] := "Tipo da Ocorrência não cadastrado no SIGAGFE."
						GFELog117:Add("  ** Tipo da Ocorrência não cadastrado no SIGAGFE.")
						cMsgPreVal += "  ** Tipo da Ocorrência não cadastrado no SIGAGFE." + CRLF
						lEncTipo := .F.
					EndIf
					If lEncTipo
						GXL->GXL_CDTIPO := aOcorTOTVS[15] //Código Tipo Ocorrência
						GXL->GXL_CDMOT	:= aOcorTOTVS[16] //Código Motivo Ocorrência
					EndIf
				ElseIf !Empty(aOcorTOTVS[12]) .And. Empty(aOcorTOTVS[15]) //Evento
					GU5->(dbSetOrder(1))
					GU5->(dbGoTop())
					While !GU5->(EOF()) .And. xFilial("GU5") == GU5->GU5_FILIAL
						If GU5->GU5_SIT == '1' .And. Alltrim(GU5->GU5_EVENTO) == aOcorTOTVS[12] 
							GU4->(dbSetOrder(2))
							If GU4->(dbSeek(xFilial("GU4")+GU5->GU5_CDTIPO))
								GU6->(dbSetOrder(1))
								If GU6->(dbSeek(xFilial("GU6")+GU4->GU4_CDMOT))
									While !GU6->(Eof()) .And. GU6->GU6_FILIAL == xFilial("GU6") .And. GU6->GU6_CDMOT == GU4->GU4_CDMOT
										If GU6->GU6_SIT == "1" .And. !lFirst2
											GXL->GXL_CDTIPO := GU5->GU5_CDTIPO //Código Tipo Ocorrência
											GXL->GXL_CDMOT	:= GU6->GU6_CDMOT //Código Motivo Ocorrência
											lFirst2 := .T.
										EndIf
										
										GU6->(dbSkip())
									EndDo
								EndIf
							EndIf
						EndIf
						GU5->(dbSkip())
					EndDo
				Else
					aRet[1] := .F.
					aRet[2] := "Não foi informado no arquivo o Evento nem o Tipo da Ocorrência."
					GFELog117:Add("  ** Não foi informado no arquivo o Evento nem o Tipo da Ocorrência.")
					cMsgPreVal += "  ** Não foi informado no arquivo o Evento nem o Tipo da Ocorrência." + CRLF
				EndIf
			
				If GFXCP12121("GXL_PESO")
					GU5->(dbSetOrder(1))
					GU5->(dbSeek(xFilial("GU5")+GXL->GXL_CDTIPO))
					If GU5->GU5_EVENTO == "4"
						GXL->GXL_PESO	:= Val(aOcorTOTVS[17]) //Peso Entrega em KG
					EndIf
				EndIf
				
				If GFXCP12121("GXL_CDREC")
					GU5->(dbSetOrder(1))
					GU5->(dbSeek(xFilial("GU5")+GXL->GXL_CDTIPO))
					If GU5->GU5_EVENTO == "4"
						GXL->GXL_CDREC	:= If(Empty(aOcorTOTVS[26]), "", Posicione("GU3",11,xFilial("GU3")+aOcorTOTVS[26],"GU3_CDEMIT")) //Recebedor
					EndIf
				EndIf
				
				If !Empty(cMsgPreVal)
					GXL->GXL_EDIMSG := cMsgPreVal
					GXL->GXL_EDISIT := '2'
					lImpErr := .T.
				EndIf
				
			GXL->(MsUnlock())
		EndIf
	
		GFEFile:FNext()
	EndDo

Return aRet

Static Function GFEStrToArr(cString,cSeparador)
	Local aArray := {}
	Local nX := 0
	Local nPosIn := 1
	Local nQtdC := 0
	
	If !Empty(cSeparador)
		For nX := 1 TO Len(cString)
			nQtdC++
			If SubStr(cString,nX,1) == cSeparador
				aAdd(aArray, SubStr(cString, nPosIn, nQtdC - 1))
				nPosIn := nX + 1
				nQtdC := 0
			EndIf	
		Next nX
		aAdd(aArray, SubStr(cString, nPosIn, nQtdC))
	EndIf
Return aArray
