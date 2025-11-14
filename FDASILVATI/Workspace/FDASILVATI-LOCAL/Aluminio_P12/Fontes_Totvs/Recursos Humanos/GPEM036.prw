#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM036.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    	³ GPEM036    ³ Autor ³ Alessandro Santos       	                ³ Data ³ 30/05/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	³ Funcoes para eventos periodicos eSocial                   			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM036()                                                    	  		            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros   ³ cCompete  - Competencia para geracao dos eventos         						    ³±±
±±³             ³ aArrayFil - Array com as filiais selecionadas em tela       						³±±
±±³             ³ lRetific  - Integracao retificadora                          						³±±
±±³             ³ cIndic13  - Integracao tipo de folha 13/Normal               						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S.³30/05/2014³00000016375/2014³   TPSIC2³Inclusao da rotina para periodicos do eSocial³±±
±±³             ³          ³                ³         ³Evento: Abertura de Folha - S1100            ³±± 
±±³Marcia Moura |10/07/2014|00000017984/2014|   TPVLRZ³Adicionado chamada para a rotina de abertura ³±±
±±³             ³          ³                ³         ³de Desoneracao S-1380                        ³±±
±±³Alessandro S.³14/07/2014³00000016351/2014³   TPSHOL³Adicionado tratamento para distinguir Logs de³±±
±±³             ³          ³                ³         ³Gravacao e Erro.                             ³±± 
±±³Marcia Moura |18/07/2014|                |   TQAUEZ³Adicionado chamada para a rotina de S-1200   ³±± 
±±³Marcia Moura |11/08/2014|00000014123/2014|   TPNBN5³Programa recompilado com as alteracoes soli- ³±±
±±³             |          |                |         ³citadas pela rejeicao do SQA                 ³±±
±±³Marcia Moura |26/05/2014|DRHESOCP-104    |         ³Refeita a geracao do evento S-1280           ³±±
±±³Oswaldo L    |05/06/2017|DRHESOCP-372    |         ³Layout S1200 para e-social                   ³±±
±±³             |          |                |         ³Aproveitamos para tratar Projeto SOYUZ e     ³±±
±±³             |          |                |         ³ajust tela(tinha componentes desposicionados)³±±
±±³Oswaldo L    |12/06/2017|DRHESOCP-393    |         ³Ajuste geração de log do processo S1200      ³±±
±±³Oswaldo L    |13/06/2017|DRHESOCP-400    |         ³Incluido protecao no fonte de TSV (S2300)    ³±±
±±³             |          |                |         ³Ajustado tratamento de Plano de Saude\Estabel³±±
±±³Oswaldo L    |19/06/2017|DRHESOCP-160    |         ³Adaptar S1200 para a V11                     ³±±
±±³Oswaldo L    |20/06/2017|DRHESOCP-446    |         ³Ajustes de Adaptação S1200 para a V11        ³±±
±±³Marcia Moura |20/06/2017|DRHESOCP-67     |         ³Subir versao 11 - evento desoneracao         ³±±
±±³Oswaldo L    |20/06/2017|DRHESOCP-453    |         ³Ajustes de Adaptação S1210 para a V11        ³±±
±±³Oswaldo L    |20/06/2017|DRHESOCP-459    |         ³Ajuste filial usada na busca da verba        ³±±
±±³             |          |                |         ³sempre utilizar PosSRV                       ³±±
±±³             |          |                |         ³Invocar funcao de conversao do codigo de erro³±±
±±³             |          |                |         ³do TAF em mensagem descritiva do erro        ³±±
±±³Oswaldo L    |22/06/2017|DRHESOCP-469    |         ³remover RD_PERIODO do fonte da V11           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function GPEM036(cCompete, aArrayFil, lRetific, lIndic13,aLogs)

Local aArea			:= GetArea()
Local oModel  		:= Nil
Local cMsgLog		:= ""
Local cRespons		:= ""
Local cFalRat		:= ""
Local cFalFap		:= ""
Local cCompAnt		:= ""
Local cPerg			:= "GPEM036"
Local cEvento		:= "S1100"
Local cTpFolha		:= IIF(lIndic13, "2", "1") //Tipo de folha 1 = Mensal / 2 = 13 Salario 
Local nI			:= 0
Local nIndex 		:= 2 
Local nOpc			:= 3
//Local aLogs 		:= {}
Local aFilInTaf 	:= {}
Local aAbertura		:= {}
Local aChave  		:= {} 
Local aIncons		:= {}
Local aTitle		:= {OemToAnsi(STR0001)} //#"Monitoramento Envio de Eventos - TAF"
Local aFilInTaf		:= {}

//fEfd1200(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs)
/*

C8Y->(dbSetOrder(2)) //C8Y_FILIAL+C8Y_INDAPU+C8Y_PERAPU+C8Y_ATIVO+C8Y_STATUS
CUO->(dbSetOrder(2)) //CUO_FILIAL+CUO_INDAPU+CUO_PERAPU+CUO_ATIVO

//Valida abertura e fechamento para todos os eventos e filiais
For nI := 1 To Len(aArrayFil)	
	cRespons := ""
	cFalRat  := ""
	cFalFap  := ""
	
	//Busca competencia anterior
	cCompAnt := If (Val(Subs(cCompete, 1, 2)) -1 <= 0, "12" + StrZero(Val(Subs(cCompete, 3, 4)) -1, 4), StrZero(Val(Subs(cCompete, 1, 2)) -1, 2) + Subs(cCompete, 3, 4))
	
	//Se existiu abertura valida no mes anterior da competencia informada, armazena informacoes
	If C8Y->(MsSeek(aArrayFil[nI] + cTpFolha + cCompAnt ))	
		cRespons := C8Y->C8Y_RESPON
		cFalRat  := C8Y->C8Y_FALRAT
		cFalFap  := C8Y->C8Y_FALFAP	
	EndIf
			                                                                                  
	aChave  := {}								
	Aadd(aChave, {"C", "C8Y_INDAPU", cTpFolha, .T.}) 	//Indicador de apuracao		
	Aadd(aChave, {"C", "C8Y_PERAPU", cCompete, .T.}) 	//Periodo de apuracao	
	
	//Verifica evento de abertura da competencia informada
	aAbertura := aClone(TAFPerOpen(aArrayFil[nI], Subs(cCompete, 1, 2), Subs(cCompete, 3, 4)))
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  	  ³   Evento normal    ³
  	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRetific				
		//Encontrou periodo de abertura 	
		If Len(aAbertura) > 0   
			If aAbertura[1, 2] == "0" .OR. Empty(aAbertura[1, 2]) //Status valido							
				//Reintegra registro
				Begin Transaction
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  			  	  ³           S-1100          ³
	  			  	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  				  		  
					If FTafVldOpe("C8Y", nIndex, @nOpc, aArrayFil[nI], @aIncons, aChave, @oModel, "TAFA249", "", 2)
						If nOpc <> 5
							oModel:LoadValue("MODEL_C8Y", "C8Y_INDAPU", cTpFolha)		//Indicador de apuracao
							oModel:LoadValue("MODEL_C8Y", "C8Y_PERAPU", cCompete)	//Periodo de apuracao
							oModel:LoadValue("MODEL_C8Y", "C8Y_RESPON", cRespons)	//Responsavel
							oModel:LoadValue("MODEL_C8Y", "C8Y_FALRAT", cFalRat)	//Forma apuracao Rat
							oModel:LoadValue("MODEL_C8Y", "C8Y_FALFAP", cFalFap)	//Forma apuracao Fap																		
						EndIf
								
						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  	  ³Efetiva a operacao desejada³
					  	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						FWFormCommit(oModel)	 						 			   
						oModel:DeActivate()
					
						//Grava log
						cMsgLog := OemToAnsi(STR0006) + ": " + aArrayFil[nI] + "/" + cCompete + " - " + OemToAnsi(STR0007) //##"Abertura" ##"Enviado ao TAF com sucesso."
						fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog, "1")
					
						aAdd(aLogs, cMsgLog)
					
						//Adiciona filial para integracao
						aAdd(aFilInTaf, aArrayFil[nI]) 				
					EndIf				
				End Transaction						
			ElseIf aAbertura[1, 2] $ "2|3|4" //Encontrou registro porem enviado ao Ret
				//Grava log
				cMsgLog := OemToAnsi(STR0006) + ": " + aArrayFil[nI] + "/" + cCompete + " - " + OemToAnsi(STR0008) //##"Abertura" ##"Registro já existe e foi enviado ao RET"
				fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog, "2")
			
				aAdd(aLogs, cMsgLog)
			EndIf
		Else //Se nao encontrou registro de abertura valido 
			//Se existe fechamento gera log e nao integracao da filial
			If CUO->(MsSeek(aArrayFil[nI] + cTpFolha + cCompete + cTpFolha)) 
				//Grava log
				cMsgLog := OemToAnsi(STR0002) + " " + aArrayFil[nI] + " - " + OemToAnsi(STR0003) + " " + OemToAnsi(cCompete) + " " + OemToAnsi(STR0004) //#"Filial:" #"O período" #"não está aberto."
				fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog, "2")
												
				//Alimenta array de logs					
				aAdd(aLogs, cMsgLog)
			Else //Nova abertura												
				Begin Transaction
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  				  ³           S-1100          ³
	  				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  				  		  
					If FTafVldOpe("C8Y", nIndex, @nOpc, aArrayFil[nI], @aIncons, aChave, @oModel, "TAFA249", "", 2)
						If nOpc <> 5
							oModel:LoadValue("MODEL_C8Y", "C8Y_INDAPU", cTpFolha)		//Indicador de apuracao
							oModel:LoadValue("MODEL_C8Y", "C8Y_PERAPU", cCompete)	//Periodo de apuracao
							oModel:LoadValue("MODEL_C8Y", "C8Y_RESPON", cRespons)	//Responsavel
							oModel:LoadValue("MODEL_C8Y", "C8Y_FALRAT", cFalRat)	//Forma apuracao Rat
							oModel:LoadValue("MODEL_C8Y", "C8Y_FALFAP", cFalFap)	//Forma apuracao Fap														
						EndIf
								
						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  	  	  ³Efetiva a operacao desejada³
				  	  	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						FWFormCommit(oModel)	 						 			   
						oModel:DeActivate()
						
						//Grava log
						cMsgLog := OemToAnsi(STR0006) + ": " + aArrayFil[nI] + "/" + cCompete + " - " + OemToAnsi(STR0007) //##"Abertura" ##"Enviado ao TAF com sucesso."
						fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog, "1")
						
						aAdd(aLogs, cMsgLog)
						
						//Adiciona filial para integracao
						aAdd(aFilInTaf, aArrayFil[nI]) 				
					EndIf				
				End Transaction								
			EndIf
		EndIf
	Else
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  	  ³   Evento retificacao    ³
	  	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  	  				
		//Encontrou periodo de abertura com status valido	
		If Len(aAbertura) > 0 
			If aAbertura[1, 2] == "0" .OR. Empty(aAbertura[1, 2])
				//Reintegra o registro
				Begin Transaction
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  			  ³           S-1100          ³
		  			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  				  		  
					If FTafVldOpe("C8Y", nIndex, @nOpc, aArrayFil[nI], @aIncons, aChave, @oModel, "TAFA249", "", 2)
						If nOpc <> 5
							oModel:LoadValue("MODEL_C8Y", "C8Y_INDAPU", cTpFolha)		//Indicador de apuracao
							oModel:LoadValue("MODEL_C8Y", "C8Y_PERAPU", cCompete)	//Periodo de apuracao
							oModel:LoadValue("MODEL_C8Y", "C8Y_RESPON", cRespons)	//Responsavel
							oModel:LoadValue("MODEL_C8Y", "C8Y_FAlRAT", cFalRat)	//Forma apuracao Rat
							oModel:LoadValue("MODEL_C8Y", "C8Y_FAlFAP", cFalFap)	//Forma apuracao Fap														
						EndIf
								
						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  	  ³Efetiva a operacao desejada³
					  	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						FWFormCommit(oModel)	 						 			   
						oModel:DeActivate()
					
						//Grava log
						cMsgLog := OemToAnsi(STR0006) + ": " + aArrayFil[nI] + "/" + cCompete + " - " + OemToAnsi(STR0007) //##"Abertura" ##"Enviado ao TAF com sucesso."
						fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog, "1")
						aAdd(aLogs, cMsgLog)
						//Adiciona filial para integracao
						aAdd(aFilInTaf, aArrayFil[nI]) 				
					EndIf				
				End Transaction			
			ElseIf aAbertura[1, 2] $ "2|3|4" //Encontrou registro porem enviado ao Ret
				//Grava log
				cMsgLog := OemToAnsi(STR0006) + ": " + aArrayFil[nI] + "/" + cCompete + " - " + OemToAnsi(STR0008) //##"Abertura" ##"Registro já existe e foi enviado ao RET"
				fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog, "2")
				aAdd(aLogs, cMsgLog)
			EndIf
		Else
			//Grava log
			cMsgLog := OemToAnsi(STR0002) + " " + aArrayFil[nI] + " - " + OemToAnsi(STR0003) + " " + OemToAnsi(cCompete) + " " + OemToAnsi(STR0004) //#"Filial:" #"O período" #"não está aberto."
			fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog, "2")
												
			//Alimenta array de logs					
			aAdd(aLogs, cMsgLog)														 
		EndIf
	EndIf 	
Next nI
*/

//Adiciona apenas filiais aptas para integracao
aArrayFil := aClone(aFilInTaf) 

RestArea(aArea)          
	
Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fInt1280()     ³Autor³  Marcia Moura     ³ Data ³26/06/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gera o registro de desoneração                              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM034                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */ 

Function fInt1280(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs)  


Local aArea			:= GetArea()
Local oModel  		:= Nil
Local cMsgLog		:= ""
Local cRespons		:= ""
Local cFalRat		:= ""
Local cFalFap		:= ""
Local cCompAnt		:= ""
Local cPerg			:= "GPEM036"
Local cEvento		:= "S1280"
Local cTpFolha		:= IIF(lIndic13, "2", "1") //Tipo de folha 1 = Mensal / 2 = 13 Salario 
Local nI			:= 0       
Local nP 			:= 0
Local nX			:= 1
Local nIndex 		:= 2 
Local nOpc			:= 3
Local aFilInTaf 	:= {}
Local aAbertura		:= {}
Local aChave  		:= {} 
Local aIncons		:= {}
Local aTitle		:= {OemToAnsi(STR0001)} //#"Monitoramento Envio de Eventos - TAF"
Local cAno 			:= ""
Local aMes			:={}
Local cAno 			:= substr(cCompete,3,4)
Local cMes 			:= substr(cCompete,1,2)
Local dDataRef := Date()
Local aS033 := {}
Local nPos := 0
Local cStatus := ""
Local cMsgErro := ""     
Private aInssEmp := {}         
Private aTabS033 := {}


fGp23Cons(@aFilInTaf, @aArrayFil)
cFilEnv         := aFilInTaf[1,2]

lConsolid		:= aFilInTaf[1]

//Inicia array de verificação abertura e fechamento
		For nI := 1 To Len(aArrayFil)	
			aFilTAF := fGM23Fil(aFilInTaf,nI)
		
			nRecExp := 0                      
			nRecBruta:= 0
			nValTrib:=0
			nPerc :=0
			nPerc1 :=0  
			nRecBruND :=0 //Receita Bruta nao desonerada
		
		   	For nX := 1 to len(aFilInTaf[nI,3]) 
		  	 	dDataRef := cToD( "01/" + cMes + "/" + cAno )
				cAnoMes :=  cAno +cMes 
				fInssEmp(aFilInTaf[nI,3,nX], @aInssEmp, Nil, cAno+cMes)
		   		aTabS033 := {}       
							   		
				if aInssEmp[27,1] $ "S*M*C" 
			   		dDataRef := cToD( "01/" +  cMes  + "/" +  cAno  )  
			   		aTabS033 := {}    
								   		             
			 		fCarrTab( @aTabS033, "S033", dDataRef )
			 		nPos  := aScan( aTabS033 , { |x| x[2] == aFilInTaf[nI,3,nX] .and. x[1] == "S033" } )
			 		if nPos > 0 
			 			if aTabS033[nPos,6] == "1"
			 				nRecExp += aTabS033[nPos,12]
			 				nRecBruta += aTabS033[nPos,10]
			 				nValTrib += (aTabS033[nPos,10]-aTabS033[nPos,7]-aTabS033[nPos,11]-aTabS033[nPos,12])
			 				nRecBruND += aTabS033[nPos,10]
			 			Endif
			 		Endif	
				endif
		  	Next nX
			if nRecBruta >0
				cStatus := "" 
		 		if cTpFolha == "2"
					cStatus := TAFGetStat( "S-1280", cTpFolha+cAno )
				else
					cStatus := TAFGetStat( "S-1280", cTpFolha+cAno+cMes )
				endif
				
				if cStatus == "2" 
			 		aAdd(aLogs,OemToAnsi(STR0014) + ": " + aArrayFil[nI] +  OemToAnsi(STR0015)) 
				Else
								
					cXml := '<eSocial>'
					cXml += '	<evtInfoComplPer>'
					cXml += '	<ideEvento>'
						
					cXml +='  <indApuracao>'+cTpFolha+'</indApuracao>'
			 		if cTpFolha == "2"
						cXml += '  <perApur>'+cAno+'</perApur>'
					else
						cXml += '  <perApur>'+cAno+"-"+cMes+'</perApur>'
					Endif
					cXml += '	</ideEvento>'
					cXml += '	<infoSubstPatr>'
					if aInssEmp[27,1] $ "S" 
						cXml += '  <indSubstPatr>1</indSubstPatr>'
						cXml += '  <percRedContrib>0</percRedContrib>'
					Else
						cXml += '  <indSubstPatr>2</indSubstPatr>'
						nPerc1 := ( nRecBruND / (nRecBruta + nRecBruND) )  
						cXml += '  <percRedContrib>'+alltrim(str(nPerc1))+'</percRedContrib>'
					endif
					cXml += '	</infoSubstPatr>'
					cXml += '	</evtInfoComplPer>'
					cXml += '</eSocial>'
					//GrvTxtArq(cXml)	 
					aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1280")
					If Len( aErros ) > 0
					
						cMsgErro := ''
						FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
						FrmTexto (cMsgErro)
						aErros[1] := cMsgErro
						
			 			aAdd(aLogs, aErros[1] ) 
					Else 	
				 		aAdd(aLogs, "Valores de Desoneracao do grupo "+cFilEnv+" Integrados com TAF."+ chr(13)+chr(10)) //##"Erro 0000
					Endif
				Endif
			eNDIF

		Next nI
		
		
Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fSoc1200()     ³Autor³  Marcia Moura     ³ Data ³10/07/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gera o registro de Folha                             ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM034                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */ 

Function fEfd1200(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs)  

Local aArea			:= GetArea()
Local oModel  		:= Nil
Local cMsgLog		:= ""
Local cRespons		:= ""
Local cFalRat		:= ""
Local cFalFap		:= ""
Local cCompAnt		:= ""
Local cPerg			:= "GPEM036"
Local cEvento		:= "S1200"
Local cTpFolha		:= IIF(lIndic13, "2", "1") //Tipo de folha 1 = Mensal / 2 = 13 Salario
Local cCCAnt		:= ""
      
Local nP 			:= 0      
Local nO 			:= 0
Local nL 			:= 0    
Local nM			:= 0
   
Local nN			:= 0
Local nIndex 		:= 4 
Local nOpc			:= 3
Local nOpc1			:= 3
Local nOpc2			:= 3
Local nOpc3			:= 3
Local aFilInTaf 	:= {}
Local aAbertura		:= {}
Local aChave  		:= {} 
Local aIncons		:= {}  
Local aInssEmp		:= {}
Local aTitle		:= {OemToAnsi(STR0001)} //#"Monitoramento Envio de Eventos - TAF"
Local cAno 			:= ""
Local aMes			:={}   
Local cAliasSRA     := "SRA"   
Local cAliasSRD     := "SRD"   
Local lGeraTAF		:= .F.
Local lFoun			:= .F.
Local nSRDOrd		:= RetOrdem( "SRD" , "RD_FILIAL+RD_MAT+RD_DATARQ+RD_CC+RD_PD" )      
Local nBCInss 		:= 0
Local nBCIrrf 		:= 0
Local nBCfgts 		:= 0
Local nDesFun 		:= 0
Local nProv 		:= 0
Local nDesc 		:= 0
Local nLiqui 		:= 0                                                                                    
Local nTBCInss 		:= 0
Local nTBCIrrf 		:= 0
Local nTBCfgts 		:= 0
Local nTDesFun 		:= 0
Local nTProv 		:= 0
Local nTDesc 		:= 0                                                                                             
Local nPosRub		:= 0
Local aVerba		:= 0
Local cIdFunc		:= ""         
Local cFilFun		:= ""
Local cMatFun		:= ""
Local dDtaComp		:= ""          
Local nUltDia	:= 0  
Local nPosLot := 0     
Local lConsolid		:= .T.
Local cFilEnv := ""	
Local nX
Local nI 
Private cSRDAlias := GetNextAlias()
Private cSRAAlias := GetNextAlias() 
Private cOldCic := ''

Private cXml    := ""
Private lUnicaTag := .T.
Private cCabPart1 := ""
Private cCabRAZ   := ""
Private cCabPart2 := ""

Private aCodBenef :={}
				  					
Private aInssEmp := {}         
Private aTabS033 := {}     

Private aCC      := {}   
Private aEstb    := {}

Private cFilLocCTT := ''

If fVerX14Dec()
	Return()
EndIf
                                                          
fGp23Cons(aFilInTaf, aArrayFil)	
cFilEnv   := aFilInTaf[1,2]
lConsolid := aFilInTaf[1]
Processa({|lEnd| Faz1200(cCompete,cTpFolha,aArrayFil,aFilInTaf,cFilEnv,aIncons, aLogs)})

RestArea(aArea)
	
Return()                   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fBenefici   ³ autor ³ Marcia Moura        ³ Data ³ 02/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega array com informacoes do cadastro de beneficiarios ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fBenefic(cFilFun,cMatFun,dDataCalc,cCodVerba, nRdValor)
Local cAlias := ALIAS()
Local nPos   := 0 

dbSelectArea( "SRQ" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com dados do cadastro de beneficiarios	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dbSeek( cFilFun + cMatFun )

	While SRQ->RQ_FILIAL+SRQ->RQ_MAT == cFilFun + cMatFun
		
		If SRQ->(FieldPos('RQ_DTINI')) > 0 .and. SRQ->(FieldPos('RQ_DTFIM')) > 0 .and.;
			(!Empty(SRQ->RQ_DTINI) .or. !Empty(SRQ->RQ_DTFIM))
            
			If (!Empty(SRQ->RQ_DTINI) .and. dDataCalc < SRQ->RQ_DTINI) .or.;
	 		   (!Empty(SRQ->RQ_DTFIM) .and. dDataCalc > SRQ->RQ_DTFIM)
				dbSkip()
				Loop
			EndIf		
		EndIf
		
		If cCodVerba ==	SRQ->RQ_VERBADT  .or. cCodVerba ==	SRQ->RQ_VERBFOL  .or. cCodVerba ==	SRQ->RQ_VERBFER  .or. ;
		   cCodVerba ==	SRQ->RQ_VERB131  .or. cCodVerba ==	SRQ->RQ_VERB132  .or. cCodVerba ==	SRQ->RQ_VERBPLR 
			nPos := ascan(aRetPensao,{|X| X[1]==cCodVerba .And. X[2] == SRQ->RQ_NASC .And. X[3] == SRQ->RQ_NOME .And. X[4] == SRQ->RQ_CIC}) 
			If nPos == 0
				Aadd (aRetPensao, { cCodVerba, SRQ->RQ_NASC, SRQ->RQ_NOME, SRQ->RQ_CIC, nRdValor })
			else
				aRetPensao[nPos,5] += nRdValor
			Endif
							
		EndIf
		
		dbSkip()
	EndDo
EndIf
dbSelectArea( cAlias )

Return .T.



/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fInt1300()     ³Autor³  Marcia Moura     ³ Data ³10/07/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gera o registro de Contribuicao Patronal                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM034                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */ 

Function fInt1300(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs)  

Local aArea			:= GetArea()
Local oModel  		:= Nil
Local aFilTAF		:= ""
Local cMsgLog		:= ""
Local cRespons		:= ""
Local cFalRat		:= ""
Local cFalFap		:= ""
Local cCompAnt		:= ""
Local cPerg			:= "GPEM036"
Local cEvento		:= "S1300"
Local cTpFolha		:= IIF(lIndic13, "2", "1") //Tipo de folha 1 = Mensal / 2 = 13 Salario
Local cCCAnt		:= ""
Local nI			:= 0       
Local nP 			:= 0      
Local nO 			:= 0
Local nL 			:= 0    
Local nM			:= 0
Local nX			:= 1   
Local nN			:= 0
Local nIndex 		:= 4 
Local nOpc			:= 3
Local nOpc1			:= 3
Local nOpc2			:= 3
Local nOpc3			:= 3
Local aFilInTaf 	:= {}
Local aAbertura		:= {}
Local aChave  		:= {} 
Local aIncons		:= {}  
Local aInssEmp		:= {}
Local aTitle		:= {OemToAnsi(STR0001)} //#"Monitoramento Envio de Eventos - TAF"
Local cAno 			:= substr(cCompete,3,4)
Local cMes 			:= substr(cCompete,1,2)
Local aMes			:={}   
Local lGeraTAF		:= .F.
Local lFoun			:= .F.
Local nBCInss 		:= 0
Local nBCIrrf 		:= 0
Local nBCfgts 		:= 0
Local nDesFun 		:= 0
Local nProv 		:= 0
Local nDesc 		:= 0
Local nLiqui 		:= 0                                                                                    
Local nTBCInss 		:= 0
Local nTBCIrrf 		:= 0
Local nTBCfgts 		:= 0
Local nTDesFun 		:= 0
Local nTProv 		:= 0
Local nTDesc 		:= 0                                                                                             
Local nPosRub		:= 0
Local aVerba		:= 0
Local cIdFunc		:= ""         
Local cFilFun		:= ""
Local cMatFun		:= ""
Local dDtaComp		:= ""          
Local nUltDia	:= 0  
Local nPosLot := 0     
Local lConsolid		:= .T.
Local cXml := ""
Local cFilEnv := ""	
Local cCGC			:= ""
Local cStatus := " " 
Local cAliasRCT 	:= GetNextAlias()
Local nCont		:= 0
Local cMsgErro  := ""
 
                                                          
fGp23Cons(@aFilInTaf, @aArrayFil)
cFilEnv         := aFilInTaf[1,2]

lConsolid		:= aFilInTaf[1]

//Inicia array de verificação abertura e fechamento
For nI := 1 To Len(aArrayFil)	
		aFilTAF := fGM23Fil(aFilInTaf,nI)

		#IFDEF TOP
			If !ExeInAs400()
				//Query para buscar informacoes Trabalhadores		
				BeginSql alias cAliasRCT
					SELECT 
						RCT_FILIAL,RCT_SIND,RCT_TPCONT,RCT_MES,RCT_ANO,RCT_VALOR
					FROM 	
						%table:RCT% RCT 			
					WHERE 
						RCT.%notDel% AND
						RCT.RCT_FILIAL IN (%exp:aFilTAF[1]%) AND  
						RCT.RCT_ANO IN ( %exp:cAno% ) AND
 						RCT.RCT_MES IN ( %exp:cMes% ) 
					ORDER BY 
		   				RCT.RCT_FILIAL, RCT.RCT_SIND
				EndSql
				dbSelectArea(cAliasRCT)
			EndIf
		#ENDIF 
		
		//Posiciona no inicio do arquivo
		(cAliasRCT)->(dbGoTop())
		While (cAliasRCT)->(!EOF())
	
			if nCont == 0
				cXml := '<eSocial>'
				cXml += '	<evtContrSindPatr>'
				cXml += '	<ideEvento>'
				
				cXml +='  <indApuracao>'+cTpFolha+'</indApuracao>'
	 			if cTpFolha == "2"
					cXml += '  <perApur>'+cAno+'</perApur>'
				else
					cXml += '  <perApur>'+cAno+"-"+cMes+'</perApur>'
				Endif
				cXml += '	</ideEvento>'
	 		endif
	 		
	 		cCGC := fLeRCECNPJ((cAliasRCT)->RCT_FILIAL,(cAliasRCT)->RCT_SIND) 

			cXml += '	<contribSind>'
	 		
	 		cXml += '  <cnpjSindic>'+cCGC+'</cnpjSindic>'
	 		if (cAliasRCT)->RCT_TPCONT ==  "1" 
				cXml += '  <tpContribSind>2</tpContribSind>'
	 		elseif (cAliasRCT)->RCT_TPCONT == "2"
				cXml += '  <tpContribSind>1</tpContribSind>'
	 		else
				cXml += '  <tpContribSind>'+(cAliasRCT)->RCT_TPCONT+'</tpContribSind>'
	 		Endif
	 		cXml += '  <vlrContribSind>'+AllTrim( Transform((cAliasRCT)->RCT_VALOR,"@E 999999999.99") )+'</vlrContribSind>'
	 		cXml += '	</contribSind>'
			nCont := 1
			dbSelectArea(cAliasRCT)
			dbSkip()
		EndDo
		cXml += '</evtContrSindPatr>'
		cXml += '</eSocial>'
		
		cStatus := "" 
		if cTpFolha == "2"
			cStatus := TAFGetStat( "S-1300", cTpFolha+cAno )
		else
			cStatus := TAFGetStat( "S-1300", cTpFolha+cAno+cMes )
		endif
				
		if cStatus == "2" 
				aAdd(aLogs,OemToAnsi(STR0016) + ": " + cFilEnv +  OemToAnsi(STR0015)) 
		Else
		   // GrvTxtArq(cXml)	 
			aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1300")
			If Len( aErros ) > 0
			
				cMsgErro := ''
				FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
				FrmTexto (cMsgErro)
				aErros[1] := cMsgErro
						
			 	aAdd(aLogs, aErros[1] )
			Else 	
		 		aAdd(aLogs, "Contribuicoes Patronais, da Filial: "+cFilEnv+" Integradas com TAF."+ chr(13)+chr(10)) //##"Erro 0000
			Endif
		Endif
	 	nCont := 0
Next nI  //                  

RestArea(aArea)
	
Return()                   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fleRCECNPJ  ³ Autor ³ Mauricio MR               ³ Data ³ 03/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Obtem o CNPJ do Sindicato		                			        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fBuscRCECGC(cFil)													³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEM530   												        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/  
Static Function fLeRCECNPJ( cFil, cSindica )
Local cCNPJ		:= ""
If cFilial == space(FWGETTAMFILIAL) .Or.  (cFil == space(FWGETTAMFILIAL)  .And. cFil # space(FWGETTAMFILIAL)) .or. empty(cFil)
	cFil := cFilial
Endif
cFil := xFilial( "RCE", cFil )

dbSelectArea( "RCE" )
RCE->(dbSetOrder(1))

If RCE->( Dbseek( xFilial( "RCE" ) + cSindica ) )
    cCNPJ :=  RCE->RCE_CGC 
Endif                 

Return ( cCNPJ )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AbreXml        ºAutor ³Oswaldo Leite    ³ Data ³  01/06/17  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria tags de abertura do layout 1200 e-social               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AbreXML(cCompete,cTpFolha)

aDadosRAZ := {}
lUnicaTag := .T.

cXml      := '' 
//Para localizarmos os dados da RAZ(que são listados no cabeçalho do XML aonde nao tenho SRD ainda) seria necessario re-fazer a mesma pesquisa duas vezes, 
//entao aproveitamos a unica pesquisa efetuada para verificar se há dados da Raz
//mantendo o cabeçalho quebrado em variaveis ...e no final do programa concatenamos tudo. Desta forma evitramso duplicar a pesquisa que já era lenta
cCabPart1 := ""
cCabRAZ   := ""
cCabPart2 := ""


S1200A01  (@cCabPart1,.F.)   //'<esocial>'
S1200A02  (@cCabPart1, {}/*Nao enviar nada ...deixar TAF gerar TAG do Id*/, .F.)//'<evtRemun>'   Id        
									
S1200A03  (@cCabPart1, {,,cTpFolha,(Substr(cCompete,3,4)+"-"+Substr(cCompete,1,2)),,,},.T.) //ideEvento   "indRetif","nrRecibo","indApuracao","perApur","tpAmb","procEmi","verProc" 
		//  não precisa mandar ideEmpregador => S1200A04  (cXml, aideEmpregador, lFechar) 		      
S1200A05  (@cCabPart1, {ALLTRIM((cSRAAlias)->RA_CIC), ALLTRIM(SRA->RA_PIS)},.F.)    //ideTrabalhador {cpfTrab,nisTrab}
		// não precisa mandar  infoComplem    S1200A08 (cXml, aInfocomplem, lFechar)					                   
		// não precisa mandar  procJudTrab  S1200A09 (cXml, aProcJudTrab, lFechar)								
										
S1200F05  (@cCabPart2)//</ideTrabalhador>
						
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FechaXml       ºAutor ³Oswaldo Leite    ³ Data ³  01/06/17  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria tags de fechamento do layout 1200 e-social             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FechaXML()

S1200F02  (@cXml)//fecha evtRenum							
S1200F01  (@cXml) //fecha esocial

//monta as variaveis do cabeçalho do XML(tudo isto por causa da RAZ)
If !Empty(cCabRaz)//se houve dados de RAZ
	cXml := (cCabPart1 + cCabRAZ + cCabPart2) + cXml 
Else
	cXml := (cCabPart1 + cCabPart2) + cXml 
EndIf

return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³CorpoXml       ºAutor ³Oswaldo Leite    ³ Data ³  01/06/17  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria tags das diversas filiais aonde achamos cpf do funcion.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CorpoXML()
Local cVerIndSimples := ''
Local cCCAnt        := ''
Local nPosLot       := 0 
Local nPosEstab     := 0
Local lAbriuTagLote := .F.
Local cTpInscr      := ''
Local cInscr        := ''
Local aDadosRHR     := {} 
Local nW            := 0
Local nC            := 0 
Local aLstDeps      := {}
Local cFilBkps := cFilAnt
//[ PODEM SER N REGISTROS ]
S1200A10 (@cXml, { ( (cSRDAlias)->RD_FILIAL +   (cSRDAlias)->(RD_DATPGT) + (cSRDAlias)->RD_DATARQ   ),  SRA->RA_CATEFD	    }, .F.)//dmDev
	
	S1200A11(@cXml,.F.)//infoPerApur
		
		While (cSRDAlias)->(!Eof())
			
			If cCCAnt <> (cSRDAlias)->RD_CC
			   	cTpInscr	:= ""
				cInscr		:= ""
				cCCAnt := (cSRDAlias)->RD_CC
				
				If !empty((cSRDAlias)->RD_CC) .AND. Len(aCC)>0
					nPosLot := aScan(aCC,{|x| x[1] == cFilLocCTT .AND. x[2] == (cSRDAlias)->RD_CC})
					If nPosLot > 0
						If aCC[nPosLot,6] $ '|02|04|05|06|08|09|'
							cTpInscr	:= aCC[nPosLot,3]
							cInscr		:= aCC[nPosLot,4]
						EndIf
					EndIf
				EndIf
				If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
					nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cSRDAlias)->RD_FILIAL)})
					If nPosEstb > 0
						cTpInscr	:= aEstb[nPosEstb,3]
						cInscr		:= aEstb[nPosEstb,2]
					EndIf
				EndIf 
				
				//apesar de manual indicar Loop, para Protheus sempre 1 unico registro!!!
				S1200A12 ( @cXml, {cTpInscr,cInscr,(  (cSRDAlias)->(RD_CC)    )            , /*vazio nao enviar mesmo*/ }, .F.) //IdeEstabLot
				
				dbselectarea('CTT')
				DbsetOrder(1)
				CTT->(DBSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_CC )  )
				
				cVerIndSimples := ''
				
				If Empty(CTT->CTT_TIPO2) 
					DbSelectArea("SRX")
					SRX->(DbSetOrder(1))
					If SRX->(MsSeek(xFilial("SRX",SRA->RA_FILIAL) + "14"))
						DbSkip(3)
						cSimples := SubsTr(SRX->RX_TXT,17,1)
						If cSimples == "1"
							cVerIndSimples := SubsTr(SRX->RX_TXT,49,1)
						EndIf
					EndIf
				Else
					cVerIndSimples := CTT->CTT_TIPO2
				EndIf
				
				// [ PODEM SER N REGISTROS ]
				S1200A13 ( @cXml, {SRA->RA_CODUNIC, cVerIndSimples}, 'remunPerApur', .F.)//remunPerApur
				lAbriuTagLote := .T.
			endif        
													
			PosSrv((cSRDAlias)->(RD_PD), (cSRDAlias)->(RD_FILIAL))
			if SRV->RV_NATUREZ <> "9213" .and. (VAL(SRV->RV_INCCP) <> 23 .AND. VAL(SRV->RV_INCCP) <> 24 .AND. VAL(SRV->RV_INCCP) <> 61) .AND. VAL((cSRDAlias)->RD_PD) <>535
						
				//[ PODEM SER N REGISTROS ]  itensRemun
				S1200A14 ( @cXml, {(cSRDAlias)->RD_PD, /*nao enviar*/, StrZero((cSRDAlias)->RD_HORAS * 100, 6), StrZero((cSRDAlias)->RD_HORAS * 100, 5), /*nao enviar*/ ,StrZero((cSRDAlias)->RD_VALOR * 100, 14)}, .F.)
				S1200F14 ( @cXml)
			EndIf
						
			If  ( SRV->RV_NATUREZ == "9219" )
				
				//-----------------
				//| Plano de Saude 
				//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude
				//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcionário
				//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
				//---------------------------------------------------------------------------
				aDadosRHR := GetAssMed( (cSRDAlias)->RD_FILIAL, (cSRDAlias)->RD_MAT, "S016" )
				
				If Len(aDadosRHR) > 0 
					//[ PODEM SER N REGISTROS ]
					S1200A15 ( @cXml , .F. )//infoSaude
					
					For nW := 1 To Len(aDadosRHR)		//regra do GPEM026C	
						
						//[ PODEM SER N REGISTROS ]
						S1200A16  ( @cXml, {aDadosRHR[nW,6],aDadosRHR[nW,7],AllTrim( Transform(aDadosRHR[nW,8],"@E 999999999.99") )}, .F.) //detOper  {"cnpjOper","regANS","vrPgTit"} 
								
						//[ PODEM SER N REGISTROS ]
						//não tem DetPlano no GPEM026C	S1200A17  ( @cXml, {,,,}, .F.) //DetPlano   {"cpfDep","nmDep","dtNascto","VlrPgDep"}
						
				  
						If Len(aDadosRHR[nW,9]) > 0
						
							aLstDeps := aDadosRHR[nW,9]
							
							For nc := 1 to Len(aLstDeps)
								S1200A17  ( @cXml, {aLstDeps[nc][1],aLstDeps[nc][2],aLstDeps[nc][3], AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ) }, .F. )			
								S1200F17  ( @cXml )
							Next
						EndIf
						
						S1200F16  ( @cXml )
						
					Next
							
					S1200F15 ( @cXml  )
					
					S1200A18 ( @cXml, {AllTrim(SRA->RA_OCORREN)},.F.) //infoAgNocivo
					S1200F18 ( @cXml)
				EndIf
			
			EndIf
			
			//------------------------------
			//| Verba de Multiplos Vinculos
			//| Se a verba corrente, tiver seu ID de Calculo igual a 0318
			//| realizará a procura dos multiplos vínculos do funcionário
			//------------------------------------------------------------
			
			//acha a partir de um unico registro da SRD mesmo
			//teoricamente a ARZ estará em uma unica combinacao cic\matricula\filial ...assim que houver em uma pegams os daods pois nao havera em outra cic\matricula\filial
			If AllTrim( SRV->RV_CODFOL ) $ "0318"  .And. Len(aDadosRAZ) == 0
				DBSelectArea("RAZ")
				RAZ->(DbSetOrder(1))
				If  ( RAZ->( dbSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT ) ) )
					aDadosRAZ := GetMulVin((cSRDAlias)->RD_FILIAL , (cSRDAlias)->RD_MAT )
					
					If Len(aDadosRAZ) > 0  .And. lUnicaTag
						lUnicaTag := .F.
														
						S1200A06(@cCabRAZ, {aDadosRAZ[1,5]}, .F. )
							
						For nC := 1 to Len(aDadosRAZ)
							//loop de ate 10 registros
							S1200A07(@cCabRAZ, {aDadosRAZ[nC,9] ,aDadosRAZ[nC,10] ,SRA->RA_CATEFD,AllTrim( Transform(aDadosRAZ[nC,11],"@E 999999999.99") )}, .T.)
						Next
							
						S1200F06(@cCabRAZ)
					EndIf
						
				EndIf
			EndIf		
				
				   
			(cSRDAlias)->(DbSkip())
			
			If (cSRDAlias)->(!Eof())  .And. cCCAnt <> (cSRDAlias)->RD_CC
				S1200F13 ( @cXml, 'remunPerApur')
				S1200F12 ( @cXml )
				lAbriuTagLote := .F.
			endif		
						
		End

		If lAbriuTagLote
			S1200F13 ( @cXml, 'remunPerApur')
			S1200F12 ( @cXml )
			lAbriuTagLote := .F.
		EndIf
		
	S1200F11(@cXml)//fecha infoPerAPur
	
S1200F10 (@cXml)//dmDev	
		  
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Faz1200       ºAutor ³Oswaldo Leite    ³ Data ³  01/06/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria layout 1200 do e-social                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Faz1200 (cCompete,cTpFolha,aArrayFil,aFilInTaf,cFilEnv,aIncons, aLogs)
Local cQuery        := ''
Local nI            := 0
Local nX            := 0 
Local lPrimeiro     := .T.
Local cOldCic       := ''
Local cCPF			:= ""
Local cStatus       := " " 
Local cSta1         := ""
Local cSta2         := ""
Local lAbriuXml     := .F. 
Local cBkpFil       := cFilAnt
Local lOk           := .F.
Local nOpc          := 3
Local cMsgErro      := '' 
Local cTrabSemVinc  := "201|202|305|308|401|410|701|711|712|721|722|723|731|734|738|741|751|761|771|781|901|902|903"
Private aDadosRAZ   := {}
Procregua(0)

cQuery := " SELECT SRA.RA_CIC, SRA.RA_FILIAL, SRA.RA_MAT FROM " + RetSqlName('SRA') + " SRA "
cQuery += " WHERE    SRA.D_E_L_E_T_ <> '*' "
cQuery += "   AND    SRA.RA_CODUNIC <> ' ' AND  SRA.RA_PIS <> ' ' AND SRA.RA_CC <> ' ' AND SRA.RA_CIC <> ' '   "

//Inicia array de verificação das filiais a serem consideradas
For nI := 1 To Len(aArrayFil)	//
	
	For nX := 1 to len(aFilInTaf[nI,3]) 
		If lPrimeiro
			cQuery += "   AND ( RA_FILIAL = '" + aFilInTaf[nI,3,nX] + "' "
			lPrimeiro := .F.
		Else
			cQuery += " OR RA_FILIAL = '" + aFilInTaf[nI,3,nX] + "' "
		EndIf
	Next
Next

If !lPrimeiro
	cQuery += " ) "
EndIf
			
cQuery += " GROUP BY SRA.RA_CIC, SRA.RA_FILIAL, SRA.RA_MAT "

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cSRAAlias,.T.,.T.)	

While (cSRAAlias)->(!Eof())
	
	dbSelectArea( "SRA" )
	SRA->(dbSetOrder(1))
	SRA->( Dbseek( (cSRAAlias)->(RA_FILIAL) + (cSRAAlias)->(RA_MAT) ) )
		
	cCPF := AllTrim((cSRAAlias)->(RA_CIC)) + ";" + ALLTRIM(SRA->RA_CODUNIC)
	
	cStatus := TAFGetStat( "S-2100", cCPF )
	cStat1  := TAFGetStat( "S-2200", cCPF )
	
	If cStatus  == "-1"	.and. 	cStat1 == "-1"
		(cSRAAlias)->(DBSkip())
		Loop
	EndIf
	
	//é considerado TRABALHADOR SEM VINCULO(TSV) funcionarios que atendem a faixa abaixo.
	//TSV nunca deverão ter duas ou mais matriculas. Sempre deverão ter uma unica matricula em uma unica filial. Ou seja, a query inicial da SRA agrupada teria sempre 1 unico registro
	//para este tipo de funcionario. Sendo assim, tratamos:
	If SRA->RA_CATEFD $ cTrabSemVinc 
	
		cStat2  := TAFGetStat( "S-2300", cCPF )
	
		If cStat2 == "-1"
			fInt2300("SRA",,nOpc,"S2300")
						
		 	aAdd(aLogs, "Registro S-1200 do Funcionário: "+ (cSRAAlias)->(RA_CIC) +" (Trabalhador sem Vínculo) não Integrado com o TAF."+ chr(13)+chr(10)) //##"Erro 0000
	
			(cSRAAlias)->(DBSkip())
			Loop
		EndIf
	
	EndIf
				
	IncProc("Filial: " + SRA->RA_FILIAL + " Matricula: " + SRA->RA_MAT )
	
	cFilAnt := (cSRAAlias)->(RA_FILIAL)
	
	//refaz variaveis abaixo com base na filial posicionada
	aCC		:= fGM23CTT()//extrai lista de c.custo da filial conectada "xfilial(CTT)" ...
	aEstb	:= fGM23SM0() //extrai lista de filiais da SM0                                  
	cFilLocCTT := FWxFilial("CTT")
	
	cFilAnt := cBkpFil	//volta backup da filial
	
	BeginSql alias cSRDAlias
		SELECT 	 SRD.* 
		FROM	 %table:SRD% SRD									
		WHERE 	 SRD.RD_FILIAL =	%exp:(cSRAAlias)->(RA_FILIAL)% 						
		AND 	 SRD.RD_MAT    =	%exp:(cSRAAlias)->(RA_MAT)   % 
		AND 	 SRD.RD_DATARQ =	%exp:substr(cCompete,3,4)+substr(cCompete,1,2)% 
		AND      SRD.%notDel% 												
	   	ORDER BY SRD.RD_FILIAL, SRD.RD_MAT, SRD.RD_DATARQ, SRD.RD_CC, SRD.RD_PD 
	EndSql
	
				
	If (cSRDAlias)->(!Eof())  .And. ; //se tem alguma coisa na SRD
	    (cSRAAlias)->(RA_CIC) !=  cOldCic   
		cOldCic := (cSRAAlias)->(RA_CIC)
		lAbriuXml := .T. 
		AbreXml(cCompete,cTpFolha)
	EndIf
	
	If (cSRDAlias)->(!Eof())
		IncProc("Filial: " + SRA->RA_FILIAL + " Matricula: " + SRA->RA_MAT )
		CorpoXML()
	EndIf
	
	(cSRDAlias)->(DbCloseArea())
	
	(cSRAAlias)->(DBSkip())
	
	
	If  lAbriuXml .And. ;//se havia algo na SRD e criou começo do arquivo
	    (cSRAAlias)->(!Eof()) .And.  (cSRAAlias)->(RA_CIC) !=  cOldCic  
	
		FeChaXml()
		lAbriuXml := .F. 
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1200")//C9K_ESTABE
		
		If Len( aErros ) > 0
			cMsgErro := ''
			FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
			FrmTexto (cMsgErro)
			aErros[1] := cMsgErro
						
			aAdd(aLogs, aErros[1] ) 
		Else 	
		 	aAdd(aLogs, "Registro S-1200 do Funcionário: "+ cOldCic +" Integrado com TAF."+ chr(13)+chr(10)) //##"Erro 0000
		Endif
	EndIf
End

If lAbriuXml	
	FeChaXml()									
	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1200")	
	
	If Len( aErros ) > 0
		cMsgErro := ''
		FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
		
		FrmTexto (cMsgErro)
		aErros[1] := cMsgErro
						
		aAdd(aLogs, aErros[1] ) 
	Else 	
		aAdd(aLogs, "Registro S-1200 do Funcionário: "+ cOldCic +" Integrado com TAF."+ chr(13)+chr(10)) //##"Erro 0000
	Endif	
EndIf

(cSRAAlias)->(DBCloseArea())

cFilAnt := cBkpFil // Mantem cFilAnt conectado no sistema

return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GetAssMed   ³Baseado em Copia GPEM026C ³ Data ³  25/05/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem os valores de Assistencia Medica                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM026C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetAssMed( cFil, cMat, cTab )
Local cGetAlias  := ""
Local cRHRAlias  := GetNextAlias()
Local nSomaTotal := 0
Local aDados     := {}
Local aLstDeps   := {}

cGetAlias  := GetNextAlias()

BeginSql Alias cGetAlias
		SELECT 
			RHR_FILIAL,
			RHR_MAT,
			RHR_CODFOR,
			RHR_PD,
			RHR_CODIGO,
			SUM(RHR_VLRFUN) TOTAL,
			RCC_CONTEU
		 FROM 
			%Table:RHR% RHR
		JOIN 
			%Table:RCC% RCC
		ON 
			RHR_CODFOR = RCC_SEQUEN AND
			RHR_FILIAL = RCC_FIL
		WHERE 
			RHR_FILIAL = %Exp:( cFil )% AND
			RHR_MAT = %Exp:( cMat )% AND
			RCC.RCC_CODIGO = %Exp:( cTab )% AND
			
			RHR_CODIGO = '' AND 
			RCC.%NotDel% AND
			RHR.%NotDel%
		GROUP BY
			RHR_FILIAL, RHR_MAT, RHR_CODFOR, RHR_PD, RHR_CODIGO, RCC_CONTEU
EndSql
	
While ( (cGetAlias)->( !Eof() ) )
	
	aLstDeps := {}
	BeginSql Alias cRHRAlias
			SELECT 
				SRB.RB_NOME,
				SRB.RB_DTNASC,
				SRB.RB_CIC,
				RHR.RHR_VLRFUN 
		    FROM 
				%Table:RHR% RHR
			JOIN 
				%Table:SRB% SRB
			ON 
				RHR.RHR_FILIAL = SRB.RB_FILIAL AND
				RHR.RHR_MAT    = SRB.RB_MAT    AND 
				RHR.RHR_CODIGO = SRB.RB_COD //sequencia do dependente 
			WHERE 
				RHR.RHR_FILIAL     = %Exp:( (cGetAlias)->RHR_FILIAL )% AND
				RHR.RHR_MAT        = %Exp:( (cGetAlias)->RHR_MAT )%    AND
				
				RHR.RHR_CODIGO     <> '' AND //pegar apenas dependentes 
				RHR.%NotDel%             AND 
				SRB.%NotDel%
	EndSql

	While (cRHRAlias)->(!Eof())
		AAdd ( aLstDeps, {(cRHRAlias)->(RB_CIC), (cRHRAlias)->(RB_NOME), (cRHRAlias)->(RB_DTNASC),  (cRHRAlias)->(RHR_VLRFUN) } )
		(cRHRAlias)->(DBSkip())
	End

	(cRHRAlias)->(DBCloseArea())
			
	aAdd(aDados, { 	(cGetAlias)->RHR_FILIAL ,;	//Filial da RHR - Plano de Saude
								(cGetAlias)->RHR_MAT		,; //Matric da RHR - Plano de Saude
								(cGetAlias)->RHR_CODFOR	,; //CodFor da RHR - Plano de Saude
								(cGetAlias)->RHR_PD		,; //Verba  da RHR - Plano de Saude
								(cGetAlias)->RHR_CODIGO	,; //Depend da RHR - Plano de Saude
								Substr( (cGetAlias)->RCC_CONTEU, 153, 14 ),; //CNPJ Fornecedor 
								Substr( (cGetAlias)->RCC_CONTEU, 167,6 )  ,; // ANS Fornecedor
								(cGetAlias)->TOTAL	 ,;
								aLstDeps }) //Soma GastaRHR - Plano de Saude    
								
								
	( cGetAlias )->(DbSkip())
EndDo
( cGetAlias )->( dbCloseArea() )

Return aDados



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GetMulVin       ºAutor ³Copia GPEM026C ³ Data ³  25/05/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem os Valores de Multiplos Vinculos do Funcionario       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM026C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetMulVin( cFil, cMat )

Local cGetAlias  := ""
Local nSomaTotal := 0
Local aDados := {}

	cGetAlias  := GetNextAlias()

	BeginSql Alias cGetAlias
		SELECT 
			RAW_FILIAL,
			RAW_MAT,
			RAW_TPFOL,
			RAW_TPREC,
			RAZ_TPINS,
			RAZ_INSCR,
			RAZ_VALOR
		FROM 
			%Table:RAW% AW
		JOIN
			%Table:RAZ% AZ
		ON 
			AW.RAW_FILIAL = AZ.RAZ_FILIAL AND
			AW.RAW_MAT = AZ.RAZ_MAT
		WHERE
			AW.RAW_FILIAL = %Exp:( cFil )% AND
			AW.RAW_MAT = %Exp:( cMat )% AND
			AW.%NotDel% AND
			AZ.%NotDel%
	EndSql
	

	
	While ( (cGetAlias)->( !Eof() ) )
	
	
		aAdd(aDados, { 	(cGetAlias)->RAW_FILIAL ,;	//Filial Funcionario
								(cGetAlias)->RAW_MAT		,; //Matricula Funcionario
								''	,; //Periodo de Apuracao
								(cGetAlias)->RAW_TPFOL	,; //Tipo da Folha
								(cGetAlias)->RAW_TPREC	,; //Tipo de Recolhimento
								''	,; //Codigo do Processo
								''	,; //Numero de pagemento
								''	,; //Roteiro
								(cGetAlias)->RAZ_TPINS	,; //Tipo de Inscricao (CNPJ / CPF)
								(cGetAlias)->RAZ_INSCR	,; //Valor da Inscricao (N CPF ou CNPJ)
								(cGetAlias)->RAZ_VALOR	}) //Valor Pago  
		DbSkip()
	EndDo

	( cGetAlias )->( dbCloseArea() )

Return aDados


/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fEfd1210()     ³Autor³  Marcia Moura     ³ Data ³02/06/2017³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gera o registro de Folha / Pagamentos                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM034                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */ 

Function fEfd1210(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs)  
//inserir regua de processamento na antiga rotina:
Processa({|lEnd| Proc1210(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs)})

return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ Proc1210()     ³Autor³  Marcia Moura     ³ Data ³02/06/2017³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gera o registro de Folha / Pagamentos                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM034                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */ 

Static Function Proc1210(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs)  

Local aArea			:= GetArea()
Local oModel  		:= Nil
Local cMsgLog		:= ""
Local cRespons		:= ""
Local cFalRat		:= ""
Local cFalFap		:= ""
Local cCompAnt		:= ""
Local cPerg			:= "GPEM036"
Local cEvento		:= "S1210"
Local cTpFolha		:= IIF(lIndic13, "2", "1") //Tipo de folha 1 = Mensal / 2 = 13 Salario
Local cCCAnt		:= ""
Local nI			:= 0       
Local nP 			:= 0      
Local nO 			:= 0
Local nL 			:= 0    
Local nM			:= 0
Local nX			:= 1   
Local nN			:= 0
Local nIndex 		:= 4 
Local nOpc			:= 3
Local nOpc1			:= 3
Local nOpc2			:= 3
Local nOpc3			:= 3
Local aFilInTaf 	:= {}
Local aAbertura		:= {}
Local aChave  		:= {} 
Local aIncons		:= {}  
Local aInssEmp		:= {}
Local aTitle		:= {OemToAnsi(STR0001)} //#"Monitoramento Envio de Eventos - TAF"
Local cAno 			:= ""
Local aMes			:={}   
Local cAliasSRA     := "SRA"   
Local cAliasSRD     := GetNextAlias() //S1210   
Local lGeraTAF		:= .F.
Local lFoun			:= .F.
Local nSRDOrd		:= RetOrdem( "SRD" , "RD_FILIAL+RD_MAT+RD_DATARQ+RD_CC+RD_PD" )      
Local nBCInss 		:= 0
Local nBCIrrf 		:= 0
Local nBCfgts 		:= 0
Local nDesFun 		:= 0
Local nProv 		:= 0
Local nDesc 		:= 0
Local nLiqui 		:= 0                                                                                    
Local nTBCInss 		:= 0
Local nTBCIrrf 		:= 0
Local nTBCfgts 		:= 0
Local nTDesFun 		:= 0
Local nTProv 		:= 0
Local nTDesc 		:= 0                                                                                             
Local nPosRub		:= 0
Local aVerba		:= 0
Local cIdFunc		:= ""         
Local cFilFun		:= ""
Local cMatFun		:= ""
Local dDtaComp		:= ""          
Local nUltDia	:= 0  
Local nPosLot := 0     
Local lConsolid		:= .T.
Local cXml := ""
Local cFilEnv := ""	
Local cCPF			:= ""
Local cStatus := " " 
Local aideBenef :={}
Local aInfoPgto := {}
Local aDetPgtoFl := {}  
Local aRetPgtoTot := {}
Local nP  := 0
Local nx1 := 0
Local nx2 := 0
Local dDataIni 		:= Ctod("01/"+substr(cCompete,1,2)+"/"+substr(cCompete,3,4),"DD/MM/YY")
Local dDataFim 		:= Ctod(StrZero(f_UltDia(dDataIni),02)+"/"+StrZero(Month(dDataBase),02)+"/"+StrZero(Year(dDataBase),04),"DD/MM/YY")
Local cDtPesqI := substr(cCompete,3,4)+ substr(cCompete,1,2)+"01" 
Local cDtPesqF := substr(cCompete,3,4)+ substr(cCompete,1,2)+"31" 
Local nVlrDep := 0
lOCAL cFilSRD := ""
Local cMatSRD := ""
Local cDtSRD := ""
Local cSemSRD := ""
Local cideDmDev := ""
Local cPer := ""
Local nValLiq := 0
Local cAno 			:= substr(cCompete,3,4)
Local cMes 			:= substr(cCompete,1,2)
Local aTabIR := {}
Local lInicInfoPgto := .F.
Local aTabIRRF := {}
Local lGerouCab := .F.
Local dOldDtPagto := ctod('')
Local cLstCPF := ''
Local cStat1  := ''
Local cStat2  := ''
Local cBkpFilial := '' 
Local cMsgErro := '' 
Private aCodBenef := {}
Private aRetPensao := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Carrega Tabela de IRRF                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTabIR := {}
aTabIRRF := {}
fCarrTab( @aTabIRRF, "S002",  )
For nX := 1 To Len(aTabIRRF)
	If aTabIRRF[nX][1] == "S002"
		If aTabIRRF[nX][5] <= cAno+cMes .And. aTabIRRF[nX][6] >= cAno+cMes  
			aAdd(aTabIR, aTabIRRF[nX][20])
		EndIf
	EndIf
Next nX
                                                          
fGp23Cons(aFilInTaf, aArrayFil)	
cFilEnv := aFilInTaf[1,2]

ProcRegua(0)

//Inicia array de verificação abertura e fechamento
For nI := 1 To Len(aArrayFil)	//
	
	
	dOldDtPagto := ctod('')
	
	if select(cAliasSRA)>0
		(cAliasSRA)->(dbcloseArea())
	Endif
	aFilTAF := fGM23Fil(aFilInTaf,nI)
	#IFDEF TOP
		If !ExeInAs400()
			//Query para buscar informacoes Trabalhadores		
			BeginSql alias cAliasSRA
			SELECT 
				RA_FILIAL, RA_MAT, RA_CIC, RA_PIS, RA_NOMECMP, RA_OCORREN, RA_NOME,
				RA_CATEFD, RA_SINDICA, RA_CODUNIC, RA_DEPIR
			FROM 
				%table:SRA% SRA 			
			WHERE
				SRA.%notDel% AND
					SRA.RA_FILIAL IN (%exp:aFilTAF[1]%) AND
					SRA.RA_CIC <> %exp:" "% AND
					SRA.RA_PIS <> %exp:" "% AND
					SRA.RA_CC <> %exp:" "%  
				ORDER BY 
	   				SRA.RA_CIC, SRA.RA_FILIAL, SRA.RA_MAT
			EndSql
			dbSelectArea(cAliasSRA)
		 EndIf
	#ELSE 
		cAliasSRA := "SRA"
		dbSelectArea(cAliasSRA)
		lDataDBF := .T.		
	#ENDIF
		
	//Posiciona no inicio do arquivo
	(cAliasSRA)->(dbGoTop()) 
	cCPF := ''		
	lGerouCab := .F.
	
	While (cAliasSRA)->(!EOF())
		
		IncProc("Avaliando funcionário matrícula: " + AllTrim((cAliasSRA)->(RA_MAT)) )	
		cLstCPF := AllTrim((cAliasSRA)->(RA_CIC)) + ";" + ALLTRIM((cAliasSRA)->(RA_CODUNIC))
			
		cStat2  := TAFGetStat( "S-2100", cLstCPF )
		cStat1  := TAFGetStat( "S-2200", cLstCPF )
		
		
		If cStat2  == "-1"	.and. 	cStat1 == "-1"
			(cAliasSRA)->(DBSkip())
			Loop
		EndIf
		
		//Não precisará tratar trabalhador sem vinculo aqui
		
		
		dbSelectArea("SRD")
		
		if select(cAliasSRD)>0
			(cAliasSRD)->(dbcloseArea())
		Endif
		
		cMat := (cAliasSRA)->RA_MAT		
		cFil := (cAliasSRA)->RA_FILIAL
		
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				lQuery 		:= .T.
				
				aStru  		:= SRD->(dbStruct())
				cQuery 		:= "SELECT * "		
				cQuery 		+= " FROM "+	RetSqlName("SRD")
				cQuery 		+= " WHERE RD_FILIAL  ='" + cFil + "'"
				cQuery 		+= " AND RD_MAT     = '" + cMat+ "'"
				cQuery 		+= " AND RD_DATPGT BETWEEN '"+cDtPesqI+"' AND '"+cDtPesqF+"'"
				cQuery 		+= " AND D_E_L_E_T_ = ' ' "
				cQuery 		+= "ORDER BY RD_FILIAL+RD_MAT+RD_DATPGT+RD_SEMANA+RD_PD+RD_SEQUE+RD_CC"
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRD,.T.,.T.)
			
				For nx1 := 1 To len(aStru)
					If aStru[nX1][2] <> "C" .And. FieldPos(aStru[nX1][1])<>0
						TcSetField(cAliasSRD,aStru[nX1][1],aStru[nX1][2],aStru[nX1][3],aStru[nX1][4])
					EndIf
				Next nX1
				dbSelectArea(cAliasSRD)	
			Else
		#ENDIF
			(cAliasSRD)->(MsSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT+Substr(cCompete,3,4)+Substr(cCompete,1,2),.T.))
		#IFDEF TOP
			EndIf
		#ENDIF

		dbSelectArea(cAliasSRD)                    

		If (cAliasSRD)->(!Eof()) //se funcionario nao tem SRD nao gera
			
			lInicInfoPgto := .F.
			While (cAliasSRD)->(!Eof())
													
			    PosSrv((cAliasSRD)->(RD_PD), (cAliasSRD)->(RD_FILIAL))
			    
				if cCPF <> AllTrim((cAliasSRA)->RA_CIC) .And. SRV->RV_CODFOL == "0047" 
					nVlrDep := 0 
					cCPF    := (cAliasSRA)->RA_CIC 
					If Len( aTabIR ) > 0//testa se existe dados na tabela
						If aTabIR[1] <>0 .and. VAL((cAliasSRA)->RA_DEPIR) <>0 
							nVlrDep := VAL((cAliasSRA)->RA_DEPIR) * aTabIR[1]
						Endif
					EndIf
							
					cXml := "<eSocial>"
					cXml += "<evtPgtos>"
					S1210A03(@cXml,{,,"1",cAno+"-"+cMes,,,,,},.T.)
					S1210A05(@cXml, {(cAliasSRA)->RA_CIC}, .F.)
					S1210A06(@cXml, {nVlrDep}, .T.)
					aadd(aideBenef,{(cAliasSRA)->RA_CIC,nvlrDep})
					lGerouCab := .T.
				Endif
			
				
				If dOldDtPagto != ((cAliasSRD)->(RD_DATPGT))  .And. SRV->RV_CODFOL == "0047"
					dOldDtPagto := ((cAliasSRD)->(RD_DATPGT))
					aInfoPgto   := {}
					aDetPgtoFl  := {}
					aRetPgtoTot := {}
					aRetPensao  := {} 
					lInicInfoPgto := .T.
					cideDmDev := (cAliasSRD)->RD_FILIAL + dtos((cAliasSRD)->RD_DATPGT) + ((cAliasSRD)->RD_DATARQ) //nao havera na Versao 11:  (cAliasSRD)->RD_ROTEIR 
					cPer := substr( ((cAliasSRD)->RD_DATARQ)  ,1,4)+"-"+substr(   ((cAliasSRD)->RD_DATARQ)   ,5,2)
				
					aInfoPgto := { dtos((cAliasSRD)->RD_DATPGT), "1" ,"S",}
					adetPgtoFl := {cPer, cideDmDev, "S", 0,,}
				EndIf
				
				If lInicInfoPgto 
					If SRV->RV_CODFOL == "0047"//porteger, pois pode ter iniciado e varrer dentre os registros SRD´s que nao sejam 0047
						adetPgtoFl[4] += (cAliasSRD)->RD_VALOR
						
						if (VAL(SRV->RV_INCIRF) >=  31 .AND. VAL(SRV->RV_INCIRF) <= 35) .or. (VAL(SRV->RV_INCIRF) >=  51 .AND. VAL(SRV->RV_INCIRF) <= 55) .or. (VAL(SRV->RV_INCIRF) >= 81 .AND. VAL(SRV->RV_INCIRF) <= 83)
							nPos := ascan(aRetPgtoTot,{|X| X[1]==(cAliasSRD)->RD_PD }) 
						    If nPos == 0
						   		Aadd (aRetPgtoTot,{(cAliasSRD)->RD_PD,,,,,(cAliasSRD)->RD_VALOR})
							else
								aRetPgtoTot[nPos,6] := aRetPgtoTot[nPos,6]+(cAliasSRD)->RD_VALOR
							Endif
							
							If (VAL(SRV->RV_INCIRF) >=  51 .AND. VAL(SRV->RV_INCIRF) <= 55)
								fBenefic( (cAliasSRA)->RA_FILIAL, (cAliasSRA)->RA_MAT, (cAliasSRD)->RD_DATPGT, (cAliasSRD)->RD_PD, (cAliasSRD)->RD_VALOR )
							EndIf
							
						endif
						
					EndIf
				EndIf
				
				(cAliasSRD)->(DbSkip())
				
				If (cAliasSRD)->(!Eof()) .And. lInicInfoPgto 
				
					If dOldDtPagto != ((cAliasSRD)->(RD_DATPGT)) //se mudou data de pagto, grava a tag <InfoPgto> com base nas Array´s acumuladas anteriormente
						S1210A07(@cXml,aInfoPgto, .F.)
						S1210A08(@cXml,adetPgtoFl, .F.)
						for nP := 1 to len(aretPgtoTot)
							S1210A09(@cXml,aretPgtoTot[nP], .F.)
				
							For nX2 := 1 to Len(aRetPensao)
								If aretPgtoTot[nP][1] == aRetPensao[nX2][1] //se for a pensao da referida verba
									S1210A10(@cXml, {aRetPensao[nX2][4], aRetPensao[nX2][2],aRetPensao[nX2][3],aRetPensao[nX2][5]} , .T.)	//sendo aRetPensao = { SRQ->RQ_VERBFOL, SRQ->RQ_NASC, SRQ->RQ_NOME, SRQ->RQ_CIC, SRQ->RQ_VALFIXO })
								EndIf
							Next
							
							S1210F09(@cXml)
						Next 
						S1210F08(@cXml) 
						S1210F07(@cXml)
						lInicInfoPgto := .F.
					EndIf
				EndIf
								
			End 
		
			If lInicInfoPgto
				S1210A07(@cXml,aInfoPgto, .F.)
				S1210A08(@cXml,adetPgtoFl, .F.)
				for nP := 1 to len(aretPgtoTot)
					S1210A09(@cXml,aretPgtoTot[nP], .F.)
				
					For nX2 := 1 to Len(aRetPensao)
						If aretPgtoTot[nP][1] == aRetPensao[nX2][1] //se for a pensao da referida verba
							S1210A10(@cXml, {aRetPensao[nX2][4], aRetPensao[nX2][2],aRetPensao[nX2][3],aRetPensao[nX2][5]} , .T.)	//sendo aRetPensao = { SRQ->RQ_VERBFOL, SRQ->RQ_NASC, SRQ->RQ_NOME, SRQ->RQ_CIC, SRQ->RQ_VALFIXO })
						EndIf
					Next
							
					S1210F09(@cXml)
				next 
				S1210F08(@cXml) 
				S1210F07(@cXml)
			EndIf
			
		EndIf//se achou ao menos 1 SRD
		
		DbSelectArea(cAliasSRA)
		(cAliasSRA)->(DBSKIP())
		
		If (cAliasSRA)->(!Eof())
			If lGerouCab .And. cCPF <> AllTrim((cAliasSRA)->RA_CIC) //.and. len(aideBenef)<>0
				S1210F05(@cXml, aideBenef, .T.)
				cXml += "</evtPgtos>"
				cXml += "</eSocial>"
				
				lGerouCab := .F.
				//GrvTxtArq(alltrim(cXml))
				aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1210")
				If Len( aErros ) > 0
					cMsgErro := ''
					FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
					cMsgErro += " (CPF: "+cCPF + ")" 
					
					FrmTexto (cMsgErro)
					aErros[1] := cMsgErro
									
					aAdd(aLogs, aErros[1] ) 
					//aAdd(aLogs, aErros[1] + Chr(13)+Chr(10) + " (CPF: "+cCPF + ")" + chr(13)+chr(10)) //##"Erro 0000
				Else 	
			 		aAdd(aLogs, "Registro S-1210 do funcionario "+cCPF+" Integrado com TAF."+ chr(13)+chr(10)) //##"Erro 0000
				Endif
			EndIf
		EndIf
			
	End
	
	If lGerouCab 
		S1210F05(@cXml, aideBenef, .T.)
		cXml += "</evtPgtos>"
		cXml += "</eSocial>"
		lGerouCab := .F.
		//GrvTxtArq(alltrim(cXml))
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1210")
		If Len( aErros ) > 0
			cMsgErro := ''
			FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
			cMsgErro += " (CPF: "+cCPF + ")" 
			
			FrmTexto (cMsgErro)
			aErros[1] := cMsgErro
							
			aAdd(aLogs, aErros[1] ) 
		Else 	
	 		aAdd(aLogs, "Registro S-1210 do funcionario "+cCPF+" Integrado com TAF."+ chr(13)+chr(10)) //##"Erro 0000
		Endif
	EndIf
				
	
	(cAliasSRA)->(dbcloseArea())
	
Next nI  //                   

RestArea(aArea)
	
Return()                   



/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ FrmTexto()     ³Autor³  Oswaldo L        ³ Data ³20/06/2017³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Fromata texto para relatorio                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM036                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */ 
Static Function FrmTexto(cTexto) 
Local nPos     := 1
Local nQtd     := 0
Local nTam     := Len(cTexto)
Local cTxtFrmt := '' 

For nPos := 1 to nTam
	cTxtFrmt += substr (cTexto, nPos, 1)
	nQtd += 1
	
	If nQtd == 130
		cTxtFrmt += Chr(13) + Chr(10) 
		nQtd     := 0
	EndIf
next
cTexto := cTxtFrmt
return
