#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"	
#INCLUDE "GPEM023.CH"
 
/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM023A ³ Autor ³ Christiane Vieira                           ³ Data ³ 13/11/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Envio de Eventos - Rubricas                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM023A()                                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Christiane V.³01/12/2015|                ³TTHNFM   ³Integracao do registro S-1010 com o TAF    ³±±
±±³Marcia Moura ³18/05/2016|                ³TVEJZM   ³Adaptacao leiaute 2.2                      ³±±
±±³Marcos Cout  ³02/05/2017|DRHESOCP-214    ³         ³Adaptação do leiaute do eSocial            ³±±
±±³             ³          |                ³         ³Manutenção na tabela S-1010                ³±±
±±³Marcia Moura³02/06/2017 ³DRHESOCP-316    ³         ³Pacote para Atendimento                    ³±±
±±³Marcos Cout ³12/06/2017 ³DRHESOCP-389    ³         ³War Room + Merge                           ³±±
±±³            ³           ³                ³         ³Subir fontes para release superior (17)    ³±±
±±³Oswaldo L   ³04/07/17   ³DRHESOCP-552    ³         ³Remover tratativas de campos que passaram  ³±±
±±³            ³           ³                ³         ³a ser "nao utilizados" no SX3              ³±±
±±³Marcia Moura³04/07/2017 ³DRHESOCP-550    ³         ³Correcao da Relatorio de Inconsistencias   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargRubr ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de rubricas para o TAF            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargRubr()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fCargRubr(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf)				  
Local aArea		 	:= GetArea()
Local aAreaSRV    	:= SRV->(GetArea())
Local cAliasSRV  	:= GetNextAlias()
Local aIncons    	:= {}     
Local lSemFilial 	:= .F.
Local lGeraCod		:= .F.
Local lConsolid		:= aFilInTaf[1]
Local cFilEnv		:= aFilInTaf[2]
Local cDescRub		:= ""
Local cREPDTE	 	:= ""
Local cREPFER	 	:= "" 
Local cREPREC	 	:= ""
Local cREPDSR	 	:= "" 
Local cMenIni   	:= ""
Local cMsgLog		:= ""
Local cXml			:= ""
Local cLayout		:= ""
Local cQryWhere  	:= "%"
Local nFatRub	 	:= 0
Local nI				:= 0
Local aErros 	 	:= {}
Local lContinua 	:= .T.
Local cAnoMes		:= Substr(cMesAno,3,4) + Substr(cMesAno,1,2)
Local aAuxErro		:= {}
Local cConcat		:= ""
Local nX 			:= 0 
Local aAuxGeral	:= {}   

If !Empty(cFilEnv)

	// verifica se TAF está preparado
	aRet:= TafExisEsc( 'S1010' )
	If aRet[1] := .F. .or. 	aRet[2] <> '2.2'
		Aviso(OemToAnsi(STR0036), OemToAnsi(STR0144), {OemToAnsi(STR0059)}) //"Atencao"##"A versão do TAF está desatualizada, não será possivel efetuar o envio dos eventos."##"Ok"
		Return()
	EndIf
	    	
	//Busca informacoes SRV - Verbas	
	#IFDEF TOP
		If !ExeInAs400()																					
			// Define o tipo de verbas a serem consideradas  
			cQryWhere += "RV_COD <> '' %"															
			BeginSql alias cAliasSRV
				SELECT 
					RV_FILIAL, RV_COD, RV_DESC, RV_DESCDET, RV_NATUREZ, RV_TIPOCOD, RV_DSRHE, RV_MED13, RV_MEDFER, RV_MEDAVI, 
					RV_PERC,   RV_INCCP, RV_INCIRF, RV_INCFGTS, RV_INCSIND 
				FROM 
					%table:SRV% SRV									
				WHERE 
					%exp:cQryWhere% AND SRV.%notDel% 												
	   			ORDER BY 
	   				SRV.RV_FILIAL, SRV.RV_COD
			EndSql
	
			dbSelectArea(cAliasSRV)
		EndIf
	#ELSE																					
		cAliasSRV := "SRV"
		dbSelectArea(cAliasSRV)												
	#ENDIF
	
	//Posiciona no inicio do arquivo
	(cAliasSRV)->(dbGoTop())
	
	//Inicializa regua de processamento	
	ProcRegua((cAliasSRV)->(RecCount()))

	//Tratamento de compartilhamento da tabela SRV
	If Empty((cAliasSRV)->RV_FILIAL)
		lSemFilial := .T.
	Else 
		lGeraCod := .T.
	EndIf	
		          		  				
	While (cAliasSRV)->(!EOF())								
		//Verifica filiais					 			
		If lSemFilial //Compartilhada
			lContinua := .T.
		ElseIf aScan(aFilInTaf[3], {|X| FwxFilial("SRV", X) == (cAliasSRV)->RV_FILIAL}) > 0 //Exclusiva				
			lContinua := .T.
		Else
			lContinua := .F.		
		EndIf
		
		If lContinua								
			cCodRubr := (cAliasSRV)->RV_COD 
																															
			If nOpcA == 1 //Geracao de Carga
			
					lContinua := fG17VSRV(cAliasSRV, @aAuxErro) // se voltar false significa inconsistencia

					If lContinua
						Begin Transaction

							cXml:= fCarrRub(cAliasSRV, cCodRubr, cAnoMes, lGeraCod, "3")
									 			
							//Enviar como parametro a filial do Protheus na posição 1 e o XML na posição 2			 							 	
						 	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1010")  		 									
							
							If Len( aErros ) <= 0
								//Carrega array de controle de carga
								aAdd(aDados, OemToAnsi(STR0126)+" "+cCodRubr+" "+OemToAnsi(STR0030)) //##"Rubrica" ##"Enviada ao TAF com sucesso."
								
			   				Else
			   					cConcat := STRTRAN(aErros[1], chr(13)+chr(10), ": ")
			   					aAdd(aDados, OemToAnsi(STR0126)+" "+cCodRubr+" "+OemToAnsi(STR0032) + cConcat) //##"Rubrica" ##"Não enviada ao TAF."		   							   					
		   					EndIf
	   					
	   						//Incrementa regua
	   						IncProc(OemToAnsi(STR0069) + " " + cCodRubr)
	   					
		   				End Transaction
   					Else
	   					//Caso seja encontrado algum erro na verba	  									
   						aAuxGeral := {}
   						For nX := 1 To Len(aAuxErro)
   							If (len(aAuxGeral) = 0)
   								aAdd(aAuxGeral, {aAuxErro[nX, 2], aAuxErro[nX, 1] })
   							Else
								If ( nPos := aScan(aAuxGeral[1], aAuxErro[nX, 2]) ) > 0
									//Faz a impressao somente do primeiro campo com RV_, o restante não
									aAuxGeral[nPos,2] += ", " +  RIGHT(aAuxErro[nX,1],Len(aAuxErro[nX,1]) - AT("_", aAuxErro[nX,1]))
								Else
									aAdd(aAuxGeral, {aAuxErro[nX, 2], aAuxErro[nX, 1] })
								EndIf
   							EndIf
   						Next

						//##"Rubrica" ##"Não enviada ao TAF."##
   						//##Detalhe do erro (lançado linha a linha)   					
   						For nX := 1 To Len(aAuxGeral)
   							cConcat := aAuxGeral[nX,1] + ": " + aAuxGeral[nX,2]  						
   							aAdd(aDados, OemToAnsi(STR0126)+" "+cCodRubr+" "+OemToAnsi(STR0029)+" "+cConcat)
						Next
   					EndIf		 			 			
			Else //Impressao
				lContinua := fG17VSRV(cAliasSRV, @aAuxErro) // se voltar false significa inconsistencia
			
				If !lContinua							
					If Empty(cMenIni)
						cMenIni := OemToAnsi(STR0045) //##"Inconsistências de Rúbricas - Os campos abaixo estão vazios e são de preenchimento obrigatórios:"						
							
						aAdd(aLogProc, cMenIni)
						aAdd(aLogProc, "")
						aAdd(aLogProc, "")
					EndIf
					
					//Mensagem de log que sera gravado
					cMsgLog := OemToAnsi(STR0031) //##"Verba" 
					
					//Verifica inconsistencias					
					If Empty((cAliasSRV)->RV_COD) //Se codigo da verba estiver vazio apresentar inconsistencia pois nao sera possivel buscar as demais para o registro
						aAdd(aLogProc, OemToAnsi(STR0044) + OemToAnsi((cAliasSRV)->RV_DESC)) //##Verba : "						
						aAdd(aLogProc, OemToAnsi(STR0046)) //##"RV_COD - Código da Verba"
						aAdd(aLogProc, "")
						
						//Mensagem de log
						cMsgLog += AllTrim((cAliasSRV)->RV_DESC) + " - " + OemToAnsi(STR0125) + ": " +  Subs(STR0046, 1, 6) //##"Preenchimento de campos obrigatórios" 
					Else					 
						/*
						ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						³ Posiciona na tabela SRV - Fisica ³
						ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
						SRV->(dbSetOrder(1))
						SRV->(MsSeek((cAliasSRV)->RV_FILIAL + (cAliasSRV)->RV_COD))										
						
						//Mensagem de log
			 			cMsgLog += (cAliasSRV)->RV_COD + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
						 									 						 						 	
			 			//Busca campos incosistentes
			 			fGp23Inco(aLogProc, 1, "SRV", @cMsgLog)			 						 			 			 						 						 				 								 																
					EndIf																				
					

					IncProc(OemToAnsi(STR0069) + " " + cCodRubr)
				EndIf
			EndIf				
		EndIf			
		
		(cAliasSRV)->(dbSkip())		 	    						
	EndDo						 	                                                    
Else
	aAdd(aDados, OemToAnsi(STR0126) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]))
	//Grava log
	//cMsgLog := OemToAnsi(STR0126) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Rubrica" ##"Falha no envio ao TAF: "
	//fGp23GrLog(cFilEnv, "S1010", cMsgLog, "2")	 
EndIf	

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasSRV) > 0)
		(cAliasSRV)->(dbCloseArea())
	EndIf						
#ENDIF

RestArea(aAreaSRV)
RestArea(aArea)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCarrRub    ºAutor  ³Christiane Vieira   º Data ³  16/11/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega Verbas                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023-                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fCarrRub(cAliasSRV, cCodRubr, cAnoMes, lGeraCod, cOper)
Local cXml 		:= ""
Local cDescAux  := ""
Local cDescRub 	:= ""
Local cREPDSR	:= ""
Local cREPDTE	:= ""
Local cREPFER	:= ""
Local cREPREC	:= ""
Local cINDTRB	:= ""
Local nFatRub	:= 0

Default cOper := "3"

	cDescAux:= IIf (!Empty((cAliasSRV)->RV_DESCDET), (cAliasSRV)->RV_DESCDET, (cAliasSRV)->RV_DESC)
	cDescRub:= fSubst(cDescAux)
 	cREPDSR	:= substr((cAliasSRV)->RV_DSRHE,1,1)
 	cREPDTE	:= substr((cAliasSRV)->RV_MED13,1,1)
 	cREPFER	:= substr((cAliasSRV)->RV_MEDFER,1,1)
 	cREPREC	:= substr((cAliasSRV)->RV_MEDAVI,1,1) 
 		
 	nFatRub := 0
 	If (cAliasSRV)->RV_PERC > 100
		nFatRub := (cAliasSRV)->RV_PERC - 100
	Endif
		
 	//Verifica Tipo de Codigo
 	Do Case
 		Case (cAliasSRV)->RV_TIPOCOD == "1"
 			cINDTRB	:= "1" 
 		Case (cAliasSRV)->RV_TIPOCOD == "2"
 			cINDTRB	:= "2"
 		Case (cAliasSRV)->RV_TIPOCOD == "3"
 			cINDTRB	:= "3" 
 		OtherWise
 			cINDTRB	:= "4" 
 	EndCase	

 	cXml += '<eSocial>'
 	cXml += '<evtTabRubrica>' 					 										
	cXml += '<infoRubrica>'
	If cOper == "3"
		cXml += '<inclusao>'
	ElseIf cOper == "4"
		cXml += '<alteracao>'
	Else
		cXml += '<exclusao>'
	Endif
	cXml += '<ideRubrica>'
	cXml += '<codRubr>'    	+ cCodRubr  					+ '</codRubr>'
	If lGeraCod
		cXml += '<ideTabRubr>' 	+ (cAliasSRV)->RV_FILIAL 		+ '</ideTabRubr>'
	Else
		cXml += '<ideTabRubr>' 	+ ""                       		+ '</ideTabRubr>'
	Endif
	cXml += '<iniValid>' 	+ cAnoMes					+ '</iniValid>'
	cXml += '<fimValid>'		+ ""        				+ '</fimValid>' 
    cXml += '</ideRubrica>'
    cXml += '<dadosRubrica>'
    cXml += '<dscRubr>'    + cDescRub  					+ '</dscRubr>'
    cXml += '<natRubr>'    + (cAliasSRV)->RV_NATUREZ		+ '</natRubr>'
    cXml += '<tpRubr>'     + cINDTRB   					+ '</tpRubr>'
    cXml += '<codIncCP>'   + (cAliasSRV)->RV_INCCP 		+ '</codIncCP>'
    cXml += '<codIncIRRF>' + (cAliasSRV)->RV_INCIRF      + '</codIncIRRF>'
    cXml += '<codIncFGTS>' + (cAliasSRV)->RV_INCFGTS   	+ '</codIncFGTS>'
    cXml += '<codIncSIND>' + (cAliasSRV)->RV_INCSIND   	+ '</codIncSIND>'
    cXml += '<repDSR>'     + cREPDSR						+ '</repDSR>'
    cXml += '<rep13>'      + cREPDTE  					+ '</rep13>'
    cXml += '<repFerias>'  + cREPFER  					+ '</repFerias>'
    cXml += '<repAviso>'   + cREPREC  					+ '</repAviso>'
    cXml += '<fatorRubr>'  + Alltrim(Str(nFatRub))		+ '</fatorRubr>' 			 				 			 		
	cXml += '<observacao>' + ""  						+ '</observacao>'		 					 		
	
	cXml += '</dadosRubrica>'	
	If cOper == "3"
		cXml += '</inclusao>'
	ElseIf cOper == "4"
		cXml += '</alteracao>'
	Else
		cXml += '</exclusao>'
	Endif												 								 			
	cXml += '</infoRubrica>'
 	cXml += '</evtTabRubrica>'						
 	cXml += '</eSocial>'
 		 			
 	
Return cXml

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FSubst        ³ Autor ³ Cristina Ogura   ³ Data ³ 17/09/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que substitui os caracteres especiais por espacos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FSubst()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM610                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FSubst(cTexto)

Local aAcentos:={}
Local aAcSubst:={}
Local cImpCar := Space(01)
Local cImpLin :=""
Local cAux 	  :=""
Local cAux1	  :=""   
Local nTamTxt := Len(cTexto)	
Local j
Local nPos
  
// Para alteracao/inclusao de caracteres, utilizar a fonte TERMINAL no IDE com o tamanho
// maximo possivel para visualizacao dos mesmos.
// Utilizar como referencia a tabela ASCII anexa a evidencia de teste (FNC 807/2009).

aAcentos :=	{;
			Chr(199),Chr(231),Chr(196),Chr(197),Chr(224),Chr(229),Chr(225),Chr(228),Chr(170),;
			Chr(201),Chr(234),Chr(233),Chr(237),Chr(244),Chr(246),Chr(242),Chr(243),Chr(186),;
			Chr(250),Chr(097),Chr(098),Chr(099),Chr(100),Chr(101),Chr(102),Chr(103),Chr(104),;
			Chr(105),Chr(106),Chr(107),Chr(108),Chr(109),Chr(110),Chr(111),Chr(112),Chr(113),;
			Chr(114),Chr(115),Chr(116),Chr(117),Chr(118),Chr(120),Chr(122),Chr(119),Chr(121),;
			Chr(065),Chr(066),Chr(067),Chr(068),Chr(069),Chr(070),Chr(071),Chr(072),Chr(073),;
			Chr(074),Chr(075),Chr(076),Chr(077),Chr(078),Chr(079),Chr(080),Chr(081),Chr(082),;
			Chr(083),Chr(084),Chr(085),Chr(086),Chr(088),Chr(090),Chr(087),Chr(089),Chr(048),;
			Chr(049),Chr(050),Chr(051),Chr(052),Chr(053),Chr(054),Chr(055),Chr(056),Chr(057),;
			Chr(038),Chr(195),Chr(212),Chr(211),Chr(205),Chr(193),Chr(192),Chr(218),Chr(220),;
			Chr(213),Chr(245),Chr(227),Chr(252);
			}
			
aAcSubst :=	{;
			"C","c","A","A","a","a","a","a","a",;
			"E","e","e","i","o","o","o","o","o",;
			"u","a","b","c","d","e","f","g","h",;
			"i","j","k","l","m","n","o","p","q",;
			"r","s","t","u","v","x","z","w","y",;
			"A","B","C","D","E","F","G","H","I",;
			"J","K","L","M","N","O","P","Q","R",;
			"S","T","U","V","X","Z","W","Y","0",;
			"1","2","3","4","5","6","7","8","9",;
			"E","A","O","O","I","A","A","U","U",;
			"O","o","a","u";
			}

For j:=1 TO Len(AllTrim(cTexto))
	cImpCar	:=SubStr(cTexto,j,1)
	//-- Nao pode sair com 2 espacos em branco.
	cAux	:=Space(01)  
    nPos 	:= 0
	nPos 	:= Ascan(aAcentos,cImpCar)
	If nPos > 0
		cAux := aAcSubst[nPos]
	Elseif (cAux1 == Space(1) .And. cAux == space(1)) .Or. Len(cAux1) == 0
		cAux :=	""
	EndIf		
    cAux1 	:= 	cAux
	cImpCar	:=	cAux
	cImpLin	:=	cImpLin+cImpCar

Next j

//--Volta o texto no tamanho original
cImpLin := Left(cImpLin+Space(nTamTxt),nTamTxt)

Return cImpLin