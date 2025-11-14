#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM036.CH"
Static aPerAbert:= {}
Static aPerFech := {}
Static cVersEnvio:= "2.4"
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
±±³Oswaldo L    |12/06/2017|DRHESOCP-452    |         ³Implementar S1210 para versão 12.1.17        ³±±
±±³Oswaldo L    |12/06/2017|DRHESOCP-348    |         ³Ajustes na rotina do S1210 para              ³±±
±±³Oswaldo L    |22/06/2017|DRHESOCP-460    |         ³Ajustes identificacao filial correta no seek ³±±
±±³             |          |                |         ³da verba  (usar sempre PosSRV)               ³±±
±±³             |          |                |         ³remover função da V11: fVerX14Dec()          ³±±
±±³Oswaldo L    |28/07/2017|DRHESOCP-592\709|         ³Ajustes pontuados em  testes integrados      ³±±
±±³Oswaldo L    |28/07/2017|DRHESOCP-755    |         ³Merge e-social 11.80 e 12.1.17               ³±±
±±³Eduardo V    ³11/08/2017³DRHESOCP-781    ³         ³Correções de erros apontadas a issue 592     ³±±
±±³Eduardo V    ³04/09/2017³DRHESOCP-1037   ³         ³Inclusão da Função FrmTexto que ñ havia sido ³±±
±±³             ³          ³                ³         ³migrada da 11 para a 12                      ³±±
±±³Renan Borges ³13/09/2017³DRHESOCP-1024   ³         ³Ajuste para não levar verbas com natureza de ³±±
±±³             ³          ³                ³         ³rubrica 1409, 4050, 4051, 1009 para funcioná-³±±
±±³             ³          ³                ³         ³rios na categoria bolsista e contribuinte in-³±±
±±³             ³          ³                ³         ³dividual e incluir campo TPDEP no evento     ³±±
±±³             ³          ³                ³         ³S-1200.                                      ³±±
±±³Marcos Cout  ³12/10/2017³DRHESOCP-1388   ³         ³Realizada a criação da função responsável por³±±
±±³             ³          ³                ³         ³enviar o evento S-1295 - Solicitação de Tota_³±±
±±³             ³          ³                ³         ³lização para Pagamento em Contingência       ³±±
±±³             ³          ³                ³         ³Realizada a criação da função responsável por³±±
±±³             ³          ³                ³         ³enviar o evento S-1299 - Fechamento dos even_³±±
±±³             ³          ³                ³         ³tos Periódicos                               ³±±
±±³Marcos Cout  ³20/10/2017³DRHESOCP-1565   ³         ³Realizada ajustes para layout 2.4 para a tag ³±±
±±³             ³          ³                ³         ³<codRubr> na geração da folha: Caso CATEFD   ³±±
±±³             ³          ³                ³         ³seja 'bolsista ou Contrib Individual', não   ³±±
±±³             ³          ³                ³         ³gravar verbas com INCCP '25, 26 e 51         ³±±
±±³Cecilia C    ³01/11/2017³DRHESOCP-1805   ³         ³Ajuste na geração da competência do evento   ³±±
±±³             ³          ³                ³         ³S-1295.                                      ³±±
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
Local dDataRef 		:= Date()
Local aS033 		:= {}
Local nPos 			:= 0
Local cStatus	 	:= ""    
Local cFilEnv 		:= ""	       
Local cMsgErro 		:= ""    
Local nPos2   		:= ""
Private aInssEmp 	:= {}         
Private aTabS033 	:= {}



fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

If Empty(cFilEnv)
	cFilEnv:= cFilAnt
EndIf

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
					nPos  := aScan( aTabS033 , { |x| x[2] == aFilInTaf[nI,3,nX] .and. x[1] == "S033" .AND. x[6] == "1" } )
			 		nPos2 := aScan( aTabS033 , { |x| x[2] == aFilInTaf[nI,3,nX] .and. x[1] == "S033" .AND. x[6] == "2" } )

			 		If nPos > 0 
		 				nRecBruta += aTabS033[nPos,10]
			 		Endif	
			 		if nPos2 > 0 
		 				nRecBruta += aTabS033[nPos2,10]
		 				nRecBruND += aTabS033[nPos2,7]
			 		Endif	
				Endif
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
						nPerc1 := (( nRecBruND / (nRecBruta) ) * aInssEmp[1,1]) * 100  
						cXml += '  <percRedContrib>'+alltrim(str(nPerc1))+'</percRedContrib>'
					endif
					cXml += '	</infoSubstPatr>'
					cXml += '	</evtInfoComplPer>'
					cXml += '</eSocial>'
					GrvTxtArq(cXml)	 
					aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1280")
					If Len( aErros ) > 0
						cMsgErro := ''
						FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
						FrmTexto (cMsgErro)
						aErros[1] := cMsgErro
						
			 			aAdd(aLogs, aErros[1] ) 
					Else 	
				 		aAdd(aLogs, OemToAnsI(STR0018) + cFilEnv + OemToAnsi(STR0019) + chr(13)+chr(10)) //##"Valores de Desoneracao do grupo "##" Integrados com TAF."
					Endif
				Endif
			eNDIF

		Next nI
		
		
Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fEfd1200()     ³Autor³  Marcia Moura     ³ Data ³10/07/2014³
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

Function fEfd1200(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13, aLogs, cOpcTab)  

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

                                                         
fGp23Cons(aFilInTaf, aArrayFil,@cFilEnv)

If Empty(cFilEnv)
	cFilEnv:= cFilAnt
EndIf
lConsolid := aFilInTaf[1]
Processa({|lEnd| Faz1200(cCompete, cTpFolha, aArrayFil, aFilInTaf, cFilEnv, aIncons, aLogs, cOpcTab)})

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
Local nUltDia		:= 0  
Local nPosLot 		:= 0     
Local lConsolid		:= .T.
Local cXml 			:= ""
Local cFilEnv 		:= ""	
Local cFilPrc 		:= ""	
Local cCGC			:= ""
Local cStatus 		:= " " 
Local cAliasRCT 	:= GetNextAlias()
Local nCont			:= 0
Local cMsgErro  	:= ""
                                                          
fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

If Empty(cFilEnv)
	cFilEnv:= cFilAnt
EndIf

lConsolid		:= aFilInTaf[1]

//Inicia array de verificação abertura e fechamento
For nI := 1 To Len(aArrayFil)	
		aFilTAF := fGM23Fil(aFilInTaf,nI)
		cFilPrc := aArrayFil[nI]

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
		
		(cAliasRCT)->( dbCloseArea() )
		
		cStatus := "" 
		if cTpFolha == "2"
			cStatus := TAFGetStat( "S-1300", cTpFolha+cAno )
		else
			cStatus := TAFGetStat( "S-1300", cTpFolha+cAno+cMes )
		endif
				
		if cStatus == "2" 
				aAdd(aLogs,OemToAnsi(STR0016) + ": " + cFilPrc +  OemToAnsi(STR0015)) 
		Else
		    GrvTxtArq(cXml)	 
			aErros := TafPrepInt( cEmpAnt, cFilPrc, cXml, , "1", "S1300")
			If Len( aErros ) > 0
		 		cMsgErro := ''
				FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
				FrmTexto (cMsgErro)
				aErros[1] := cMsgErro
						
			 	aAdd(aLogs, aErros[1] )
			Else 	
		 		aAdd(aLogs, OemToAnsi(STR0020) + cFilPrc + OemToAnsi(STR0019) + chr(13)+chr(10)) //##"Contribuicoes Patronais, da Filial: "##" Integrados com TAF."
			Endif
		Endif
	 	nCont := 0
Next nI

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

cFil := xFilial( "RCE", cFil )

dbSelectArea( "RCE" )
RCE->(dbSetOrder(1))

If RCE->( Dbseek( cFil + cSindica ) )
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
Static Function AbreXML(cCompete,cTpFolha,lTrabSemVinc)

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
		//não precisa mandar ideEmpregador => S1200A04  (cXml, aideEmpregador, lFechar)
If !lTrabSemVinc 		      
	S1200A05  (@cCabPart1, {ALLTRIM((cSRAAlias)->RA_CIC), ALLTRIM(SRA->RA_PIS),Nil},.F.)    //ideTrabalhador {cpfTrab,nisTrab}
Else
	S1200A05  (@cCabPart1, {ALLTRIM((cSRAAlias)->RA_CIC), ALLTRIM(SRA->RA_PIS),""},.F.)    //ideTrabalhador {cpfTrab,nisTrab}
EndIf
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
GrvTxtArq(alltrim(cXml)) 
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
Local cCEIObra      := ''
Local cTpInscr      := ''
Local cInscr        := ''
Local cIdTbRub      := ''
Local adadosRHS     := {} 
Local nW            := 0
Local nC            := 0 
Local aLstDeps      := {}
Local cOcorren		:= ""
Local cBolsistas    := '901|902|903|904|905|'
Local cContrib      := '701|711|712|721|722|723|731|734|738|741|751|761|771|781'
Local cFilsBkp 		:= cFilAnt 
Local cVersaoEnv   	:= ""
Local cBusca		:= ""
Local lCttComp	    := Empty(xFilial("CTT"))
Local lCarrDep		:= .F.
Local lGeraCod         := .F.
Local nPercRub		:= 0

If FindFunction("fVersEsoc")
	fVersEsoc( "S1200", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersaoEnv )
Else
	cVersaoEnv := '2.2'
EndIf
   
//[ PODEM SER N REGISTROS ]
S1200A10 (@cXml, { ( (cSRDAlias)->RD_FILIAL +   (cSRDAlias)->(RD_DATPGT) + (cSRDAlias)->RD_PERIODO + (cSRDAlias)->RD_ROTEIR)  ,  SRA->RA_CATEFD	    }, .F.)//dmDev
	
	S1200A11(@cXml,.F.)//infoPerApur
		
		While (cSRDAlias)->(!Eof())
			
			If cCCAnt <> (cSRDAlias)->RD_CC
			   	cCEIObra	:= ""
			   	cTpInscr	:= ""
				cInscr		:= ""
				cCCAnt 		:= (cSRDAlias)->RD_CC
				
				If !empty((cSRDAlias)->RD_CC) .AND. Len(aCC)>0
					nPosLot := aScan(aCC,{|x| x[1] == cFilLocCTT .AND. x[2] == (cSRDAlias)->RD_CC})
					If nPosLot > 0
						//CTT->CTT_TPLOT == "01" .And. CTT->CTT_TIPO2 == "4" .And. CTT->CTT_CLASSE == "2"
						If aCC[nPosLot,6] == "01" .And. aCC[nPosLot,3] == "4" .And. aCC[nPosLot,6] == "2"
							cTpInscr	:= aCC[nPosLot,3]
							cInscr		:= aCC[nPosLot,4]
						EndIf
					EndIf
				EndIf
				If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
					If fBuscaOBRA( (cSRDAlias)->RD_FILIAL, @cCEIObra )   
						cTpInscr := "4" // Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
						cInscr 	 := cCEIObra // Codigo da inscricao							
					Else	
						nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM((cSRDAlias)->RD_FILIAL)})
						If nPosEstb > 0
							cTpInscr	:= aEstb[nPosEstb,3]
							cInscr		:= aEstb[nPosEstb,2]
						EndIf
					EndIf 
				EndIf 
				
				If !lCttComp
					cBusca := (  xFilial("CTT",(cSRDAlias)->(RD_FILIAL)) + (cSRDAlias)->(RD_CC)    )
				Else
					cBusca	:= (cSRDAlias)->(RD_CC)
				EndIf
				
				//apesar de manual indicar Loop, para Protheus sempre 1 unico registro!!!
				S1200A12 ( @cXml, {cTpInscr,cInscr,cBusca, /*vazio nao enviar mesmo*/ }, .F.) //IdeEstabLot
				
				dbselectarea('CTT')
				DbsetOrder(1)
				CTT->(DBSeek( xFilial("CTT",(cSRDAlias)->(RD_FILIAL)) + (cSRDAlias)->RD_CC )  )
				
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
			
			//------------------------
			//| Entra no fluxo caso:
			//| Seja versão 2.2, Trabalhador com Vinculo ou
			//| Trabalhador sem Vinculo seja Bolsitas ou Contribuinte Individual com Inc CP iguais aos valores
			//-------------------------------------------------------------------------------------------------
			// Posiciona na verba em trabalho

			PosSrv((cSRDAlias)->(RD_PD), (cSRDAlias)->(RD_FILIAL))
			If ( cVersaoEnv == '2.2' ) .OR.;
				( cVersaoEnv == '2.3' .AND. !((SRA->RA_CATEFD $ (cBolsistas + cContrib)) .AND. (SRV->RV_NATUREZ $ '1409|4050|4051|1009'))) .OR.;
				( cVersaoEnv >= '2.4' .AND. !((SRA->RA_CATEFD $ (cBolsistas + cContrib)) .AND. (SRV->RV_INCCP $ '25|26|51')))
				
				if SRV->RV_NATUREZ <> "9213" .and. (VAL(SRV->RV_INCCP) <> 23 .AND. VAL(SRV->RV_INCCP) <> 24 .AND. VAL(SRV->RV_INCCP) <> 61);
					.AND. !(SRV->RV_INCIRF $ '31|32|33|34|35|51|52|53|54|55|81|82|83')

				  	//[ PODEM SER N REGISTROS ]  itensRemun 
					nPercRub := (SRV->RV_PERC - 100)
					S1200A14 ( @cXml, {(cSRDAlias)->RD_PD, /*nao enviar*/, Str((cSRDAlias)->RD_HORAS ), Iif((SRV->RV_PERC - 100) < 0, 0, Transform(nPercRub,"@E 999.99")), /*nao enviar*/ ,Str((cSRDAlias)->RD_VALOR )}, .F.)
					
					S1200F14 ( @cXml)
				EndIf
				
			EndIf	
			
			If  ( SRV->RV_NATUREZ == "9219" ) .AND. !lCarrDep
				
				//-----------------
				//| Plano de Saude 
				//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude
				//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcionário
				//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
				//---------------------------------------------------------------------------
				adadosRHS := GetAssMed( (cSRDAlias)->RD_FILIAL, (cSRDAlias)->RD_MAT, "S016" ,cVersaoEnv,(cSRDAlias)->RD_PERIODO)
				lCarrDep := .T.
				
			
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
				If Len(aDadosRHS) > 0 
					//[ PODEM SER N REGISTROS ]
					S1200A15 ( @cXml , .F. )//infoSaude
					
					For nW := 1 To Len(aDadosRHS)		//regra do GPEM026C	
						
						//[ PODEM SER N REGISTROS ]
						S1200A16  ( @cXml, {aDadosRHS[nW,6],aDadosRHS[nW,7],AllTrim( Transform(aDadosRHS[nW,8],"@E 999999999.99") )}, .F.) //detOper  {"cnpjOper","regANS","vrPgTit"} 
								
						//[ PODEM SER N REGISTROS ]
						//não tem DetPlano no GPEM026C	S1200A17  ( @cXml, {,,,}, .F.) //DetPlano   {"cpfDep","nmDep","dtNascto","VlrPgDep"}
						
				  
						If Len(aDadosRHS[nW,9]) > 0
						
							aLstDeps := aDadosRHS[nW,9]
							
							For nc := 1 to Len(aLstDeps)
								If cVersaoEnv == '2.3'
									S1200A17  ( @cXml, {aLstDeps[nc][5],aLstDeps[nc][1],aLstDeps[nc][2],aLstDeps[nc][3], AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ) }, .F. )
								Else
									S1200A17  ( @cXml, {Nil,aLstDeps[nc][1],aLstDeps[nc][2],aLstDeps[nc][3], AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ) }, .F. )
								EndIf						
								S1200F17  ( @cXml )
							Next
						EndIf
						
						S1200F16  ( @cXml )
						
					Next
							
					S1200F15 ( @cXml  )
				EndIf
				
				cOcorren := If( !Empty(SRA->RA_OCORREN) .And. AllTrim(SRA->RA_OCORREN) $ "02#03#04" .And. SRA->RA_CATEFD $ (fCatTrabEFD("TCV")+fCatTrabEFD("AGE")+fCatTrabEFD("AVU")+"738/731/734/"), cValToChar(Val(SRA->RA_OCORREN)), "1" )
				S1200A18 ( @cXml, {cOcorren},.F.) //infoAgNocivo
				S1200F18 ( @cXml)

				S1200F13 ( @cXml, 'remunPerApur')
				S1200F12 ( @cXml )
				lAbriuTagLote := .F.
			Endif		
						
		End

		If lAbriuTagLote
			If Len(aDadosRHS) > 0 
				//[ PODEM SER N REGISTROS ]
				S1200A15 ( @cXml , .F. )//infoSaude
				
				For nW := 1 To Len(aDadosRHS)		//regra do GPEM026C	
					
					//[ PODEM SER N REGISTROS ]
					S1200A16  ( @cXml, {aDadosRHS[nW,6],aDadosRHS[nW,7],AllTrim( Transform(aDadosRHS[nW,8],"@E 999999999.99") )}, .F.) //detOper  {"cnpjOper","regANS","vrPgTit"} 
							
					//[ PODEM SER N REGISTROS ]
					//não tem DetPlano no GPEM026C	S1200A17  ( @cXml, {,,,}, .F.) //DetPlano   {"cpfDep","nmDep","dtNascto","VlrPgDep"}
					
			  
					If Len(aDadosRHS[nW,9]) > 0
					
						aLstDeps := aDadosRHS[nW,9]
						
						For nc := 1 to Len(aLstDeps)
							If cVersaoEnv == '2.3'
								S1200A17  ( @cXml, {aLstDeps[nc][5],aLstDeps[nc][1],aLstDeps[nc][2],aLstDeps[nc][3], AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ) }, .F. )
							Else
								S1200A17  ( @cXml, {Nil,aLstDeps[nc][1],aLstDeps[nc][2],aLstDeps[nc][3], AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ) }, .F. )
							EndIf						
							S1200F17  ( @cXml )
						Next
					EndIf
					
					S1200F16  ( @cXml )
					
				Next
						
				S1200F15 ( @cXml  )

			EndIf
			
			cOcorren := If( !Empty(SRA->RA_OCORREN) .And. AllTrim(SRA->RA_OCORREN) $ "02#03#04" .And. SRA->RA_CATEFD $ (fCatTrabEFD("TCV")+fCatTrabEFD("AGE")+fCatTrabEFD("AVU")+"738/731/734/"), cValToChar(Val(SRA->RA_OCORREN)), "1" ) 
			S1200A18 ( @cXml, {cOcorren},.F.) //infoAgNocivo
			S1200F18 ( @cXml)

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
Static Function Faz1200 (cCompete, cTpFolha, aArrayFil, aFilInTaf, cFilEnv, aIncons, aLogs, cOpcTab)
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
Local cMsgErro      := ""
Local cTrabSemVinc  := "201|202|305|308|401|410|701|711|712|721|722|723|731|734|738|741|751|761|771|781|901|902|903"
Local lTrabSemVinc  := .F.
Local cVersaoEnv		:= ""

Private aDadosRAZ   := {}

Default cOpcTab		:= "0"

Procregua(0)

cQuery := " SELECT SRA.RA_CIC, SRA.RA_FILIAL, SRA.RA_MAT FROM " + RetSqlName('SRA') + " SRA "
cQuery += " WHERE    SRA.D_E_L_E_T_ <> '*'    "  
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
If FindFunction("fVersEsoc")
	fVersEsoc( "S2300", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersaoEnv )
Else
	cVersaoEnv := '2.2'
EndIf
While (cSRAAlias)->(!Eof())
	
	dbSelectArea( "SRA" )
	SRA->(dbSetOrder(1))
	SRA->( Dbseek( (cSRAAlias)->(RA_FILIAL) + (cSRAAlias)->(RA_MAT) ) )
	
	cFilAnt := (cSRAAlias)->(RA_FILIAL)
		
	cCPF := AllTrim((cSRAAlias)->(RA_CIC)) + ";" + ALLTRIM(SRA->RA_CODUNIC)
	
	//é considerado TRABALHADOR SEM VINCULO(TSV) funcionarios que atendem a faixa abaixo.
	//TSV nunca deverão ter duas ou mais matriculas. Sempre deverão ter uma unica matricula em uma unica filial. Ou seja, a query inicial da SRA agrupada teria sempre 1 unico registro
	//para este tipo de funcionario. Sendo assim, tratamos:
	If SRA->RA_CATEFD $ cTrabSemVinc 
		lTrabSemVinc := .T.
		cCPF := AllTrim( SRA->RA_CIC ) + ";" + AllTrim( SRA->RA_CATEFD ) + ";" + DTOS( SRA->RA_ADMISSA ) 
		cStat2  := TAFGetStat( "S-2300", cCPF )
	
		If cStat2 == "-1"
			fInt2300("SRA",,nOpc,"S2300",,,cVersaoEnv)
						
		 	aAdd(aLogs, OemToAnsi(STR0021) + (cSRAAlias)->(RA_CIC) + OemToAnsi(STR0022) + chr(13)+chr(10)) //##"Registro S-1200 do Funcionário: "##" (Trabalhador sem Vínculo) não Integrado com o TAF."
	
			(cSRAAlias)->(DBSkip())
			Loop
		EndIf
	Else
		lTrabSemVinc := .F.
		cStatus := TAFGetStat( "S-2100", cCPF )
		cStat1  := TAFGetStat( "S-2200", cCPF )
	
		If cStatus  == "-1"	.and. 	cStat1 == "-1"
			(cSRAAlias)->(DBSkip())
			Loop
		EndIf
	EndIf
				
	IncProc("Filial: " + SRA->RA_FILIAL + " Matricula: " + SRA->RA_MAT )
	
	//refaz variaveis abaixo com base na filial posicionada
	aCC		:= fGM23CTT()//extrai lista de c.custo da filial conectada "xfilial(CTT)" ...
	aEstb	:= fGM23SM0() //extrai lista de filiais da SM0                                  
	cFilLocCTT := FWxFilial("CTT")
	
	If cOpcTab == "1"
		BeginSql alias cSRDAlias
			SELECT 	 SRD.RD_FILIAL,SRD.RD_MAT,SRD.RD_DATARQ,SRD.RD_CC,SRD.RD_PD,SRD.RD_DATPGT,SRD.RD_HORAS,SRD.RD_VALOR,SRD.RD_PERIODO,SRD.RD_ROTEIR
			FROM	 %table:SRD% SRD									
			WHERE 	 SRD.RD_FILIAL =	%exp:(cSRAAlias)->(RA_FILIAL)% 						
			AND 	 SRD.RD_MAT    =	%exp:(cSRAAlias)->(RA_MAT)   % 
			AND 	 SRD.RD_DATARQ =	%exp:substr(cCompete,3,4)+substr(cCompete,1,2)% 
			AND      SRD.%notDel% 												
			UNION ALL 
			SELECT 	 SRC.RC_FILIAL,SRC.RC_MAT,SRC.RC_PERIODO,SRC.RC_CC,SRC.RC_PD,SRC.RC_DATA,SRC.RC_HORAS,SRC.RC_VALOR,SRC.RC_PERIODO,SRC.RC_ROTEIR
			FROM	 %table:SRC% SRC									
			WHERE 	 SRC.RC_FILIAL =	%exp:(cSRAAlias)->(RA_FILIAL)% 						
			AND 	 SRC.RC_MAT    =	%exp:(cSRAAlias)->(RA_MAT)   % 
			AND 	 SRC.RC_PERIODO =	%exp:substr(cCompete,3,4)+substr(cCompete,1,2)% 
			AND      SRC.%notDel% 	
			ORDER BY 1, 2, 3, 4, 5 
		EndSql
	Else		
		BeginSql alias cSRDAlias
			SELECT 	 SRD.RD_FILIAL,SRD.RD_MAT,SRD.RD_DATARQ,SRD.RD_CC,SRD.RD_PD,SRD.RD_DATPGT,SRD.RD_HORAS,SRD.RD_VALOR,SRD.RD_PERIODO,SRD.RD_ROTEIR
			FROM	 %table:SRD% SRD									
			WHERE 	 SRD.RD_FILIAL =	%exp:(cSRAAlias)->(RA_FILIAL)% 						
			AND 	 SRD.RD_MAT    =	%exp:(cSRAAlias)->(RA_MAT)   % 
			AND 	 SRD.RD_DATARQ =	%exp:substr(cCompete,3,4)+substr(cCompete,1,2)% 
			AND      SRD.%notDel% 												
	   		ORDER BY SRD.RD_FILIAL, SRD.RD_MAT, SRD.RD_DATARQ, SRD.RD_CC, SRD.RD_PD 
		EndSql
	EndIf
	
				
	If (cSRDAlias)->(!Eof())  .And. ; //se tem alguma coisa na SRD
	    (cSRAAlias)->(RA_CIC) !=  cOldCic   
		cOldCic := (cSRAAlias)->(RA_CIC)
		lAbriuXml := .T. 
		AbreXml(cCompete,cTpFolha,lTrabSemVinc)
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
		aErros := TafPrepInt( cEmpAnt, cFilAnt, cXml, , "1", "S1200")//C9K_ESTABE
		GrvTxtArq(alltrim(cXml)) 
		If Len( aErros ) > 0
	 		cMsgErro := ''
			FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
			FrmTexto (cMsgErro)
			aErros[1] := cMsgErro
						
			aAdd(aLogs, aErros[1] )
		Else 	
		 	aAdd(aLogs, OemToAnsi(STR0021) + cOldCic + OemToAnsi(STR0019) + chr(13)+chr(10)) //##"Registro S-1200 do Funcionário: "##" Integrados com TAF."
		Endif
	EndIf
End

If lAbriuXml	
	FeChaXml()									
	aErros := TafPrepInt( cEmpAnt, cFilAnt, cXml, , "1", "S1200")	
	
	If Len( aErros ) > 0
	 	cMsgErro := ''
		FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
		FrmTexto (cMsgErro)
		aErros[1] := cMsgErro
						
		aAdd(aLogs, aErros[1] )
	Else 	
		aAdd(aLogs, OemToAnsi(STR0021) + cOldCic + OemToAnsi(STR0019) + chr(13)+chr(10)) //##"Registro S-1200 do Funcionário: "##" Integrados com TAF."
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
Static Function GetAssMed( cFil, cMat, cTab, cVersao,cPer)
Local cGetAlias  := ""
Local cRHSAlias  := GetNextAlias()
Local nSomaTotal := 0
Local aDados     := {}
Local aLstDeps   := {}
Local nPos		:= 0
Local nX		:= 0

Default cFil	:= ""
Default cMat	:= ""
Default cTab	:= ""
Default cVersao	:= ""
Default cPer	:= ""
cGetAlias  := GetNextAlias()

BeginSql Alias cGetAlias
		SELECT 
			RHS_FILIAL,
			RHS_MAT,
			RHS_CODFOR,
			RHS_PD,
			RHS_CODIGO,
			RHS_COMPPG,
			SUM(RHS_VLRFUN) TOTAL,
			RCC_CONTEU
		 FROM 
			%Table:RHS% RHS
		JOIN 
			%Table:RCC% RCC
		ON 
			RHS_CODFOR = SUBSTRING(RCC_CONTEU,1,3)
		WHERE 
			RHS_FILIAL = %Exp:( cFil )% AND
			RHS_MAT = %Exp:( cMat )% AND
 			(RCC.RCC_FIL = ' ' OR RCC.RCC_FIL = RHS_FILIAL) AND
			RCC.RCC_CODIGO = %Exp:( cTab )% AND
			RHS_COMPPG =  %Exp:( cPer )% AND
			RCC.%NotDel% AND
			RHS.%NotDel%
		GROUP BY
			RHS_FILIAL, RHS_MAT, RHS_CODFOR, RHS_PD, RHS_CODIGO, RHS_COMPPG, RCC_CONTEU
EndSql
	
While ( (cGetAlias)->( !Eof() ) )
	
	aLstDeps := {}
	BeginSql Alias cRHSAlias
			SELECT 
				SRB.RB_NOME,
				SRB.RB_DTNASC,
				SRB.RB_CIC,
				SRB.RB_TPDEP,
				SRB.RB_COD,
				RHS.RHS_VLRFUN 
		    FROM 
				%Table:RHS% RHS
			JOIN 
				%Table:SRB% SRB
			ON 
				RHS.RHS_FILIAL = SRB.RB_FILIAL AND
				RHS.RHS_MAT    = SRB.RB_MAT    AND 
				RHS.RHS_CODIGO = SRB.RB_COD //sequencia do dependente 
			WHERE 
				RHS.RHS_FILIAL     = %Exp:( (cGetAlias)->RHS_FILIAL )% AND
				RHS.RHS_MAT        = %Exp:( (cGetAlias)->RHS_MAT )%    AND
				RHS.RHS_CODIGO     = %Exp:( (cGetAlias)->RHS_CODIGO )% AND //pegar apenas dependentes
				RHS_COMPPG		   = %Exp:( (cGetAlias)->RHS_COMPPG )% AND
				RHS.%NotDel%             AND 
				SRB.%NotDel%
	EndSql

	While (cRHSAlias)->(!Eof())
		nPos := ascan(aLstDeps,{|X| X[6]==(cRHSAlias)->(RB_COD) })
		If nPos == 0
			AAdd ( aLstDeps, {(cRHSAlias)->(RB_CIC), (cRHSAlias)->(RB_NOME), (cRHSAlias)->(RB_DTNASC),  (cRHSAlias)->(RHS_VLRFUN), fTpDep(Alltrim((cRHSAlias)->(RB_TPDEP)),cVersao),(cRHSAlias)->(RB_COD)} )
		Else
			aLstDeps[nPos,4] += (cRHSAlias)->(RHS_VLRFUN)
		EndIf
		(cRHSAlias)->(DBSkip())
	End

	(cRHSAlias)->(DBCloseArea())
			
	nPos := ascan(aDados,{|X| X[6]+x[7] == Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ) + Substr( (cGetAlias)->RCC_CONTEU, 168,9 ) })
	If nPos == 0
		aAdd(aDados, { 	(cGetAlias)->RHS_FILIAL ,;	//Filial da RHS - Plano de Saude
									(cGetAlias)->RHS_MAT		,; //Matric da RHS - Plano de Saude
									(cGetAlias)->RHS_CODFOR	,; //CodFor da RHS - Plano de Saude
									(cGetAlias)->RHS_PD		,; //Verba  da RHS - Plano de Saude
									(cGetAlias)->RHS_CODIGO	,; //Depend da RHS - Plano de Saude
									Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ),; //CNPJ Fornecedor 
									Substr( (cGetAlias)->RCC_CONTEU, 168,9 )  ,; // ANS Fornecedor
									(cGetAlias)->TOTAL	 ,;
									aLstDeps }) //Soma GastaRHS - Plano de Saude
	Else
		If Empty((cGetAlias)->RHS_CODIGO)
			aDados[nPos,8] += (cGetAlias)->TOTAL
		EndIf
		For nx := 1 to Len(aLstDeps)
			AAdd ( aDados[nPos,9], aLstDeps[nX] )
		Next
	EndIf    
								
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
			RAW_FOLMES,
			RAW_TPFOL,
			RAW_TPREC,
			RAW_PROCES,
			RAW_SEMANA,
			RAW_ROTEIR,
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
								(cGetAlias)->RAW_FOLMES	,; //Periodo de Apuracao
								(cGetAlias)->RAW_TPFOL	,; //Tipo da Folha
								(cGetAlias)->RAW_TPREC	,; //Tipo de Recolhimento
								(cGetAlias)->RAW_PROCES	,; //Codigo do Processo
								(cGetAlias)->RAW_SEMANA	,; //Numero de pagemento
								(cGetAlias)->RAW_ROTEIR	,; //Roteiro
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

Function fEfd1210(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs,cOpcTab)  

//inserir regua de processamento na antiga rotina:
Processa({|lEnd| Proc1210(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs,cOpcTab)})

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

Static Function Proc1210(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs,cOpcTab)  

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
Local nPv 			:= 0
Local nPen			:= 0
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
Local cPD			:= ""
Local cFilx			:= "" 
Local dDtPgt        := DDATABASE
Local cDtPgtAnt     := ""
Local cPeriodo		:= ""
Local cRoteiro		:= ""
Local cAliasSRX 	:= GetNextAlias()
Local nValor		:= 0
Local cChvPrc		:= ""
Local cChvPrcOld	:= ""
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
Local nUltDia		:= 0  
Local nPosLot		:= 0     
Local lConsolid		:= .T.
Local cXml			:= ""
Local cFilEnv		:= ""	
Local cIdTbRub      := ''
Local lGeraCod      := .F.
Local cCPF			:= ""
Local cStatus		:= " " 
Local aideBenef		:= {}
Local aInfoPgto		:= {}
Local aDetPgtoFl	:= {}  
Local aPagAnt		:= {}
Local detPgtoFer	:= {}
Local aRetFer		:= {}
Local aRetPgtoTot	:= {}
Local aVbFer		:= {}
Local aLogINF		:= {}
Local nP			:= 0
Local nx1			:= 0
Local nx2			:= 0
Local nLog			:= 0
Local dDcgIni		:= SuperGetMV("MV_DTCGINI",nil,CTOD(" / / ") )
Local dDataIni 		:= Ctod("01/"+substr(cCompete,1,2)+"/"+substr(cCompete,3,4),"DD/MM/YY")
Local dDataFim 		:= Ctod(StrZero(f_UltDia(dDataIni),02)+"/"+StrZero(Month(dDataBase),02)+"/"+StrZero(Year(dDataBase),04),"DD/MM/YY")
Local cDtPesqI		:= substr(cCompete,3,4)+ substr(cCompete,1,2)+"01" 
Local cDtPesqF		:= substr(cCompete,3,4)+ substr(cCompete,1,2)+"31" 
Local nVlrDep		:= 0
lOCAL cFilSRD		:= ""
Local cMatSRD		:= ""
Local cDtSRD		:= ""
Local cSemSRD		:= ""
Local cideDmDev		:= ""
Local cPer			:= ""
Local nValLiq		:= 0
Local cAno 			:= substr(cCompete,3,4)
Local cMes 			:= substr(cCompete,1,2)
Local aTabIR		:= {}
Local lInicInfoPgto := .F.
Local aTabIRRF		:= {}
Local lGerouCab		:= .F.
Local lPensao		:= .F.
Local lFechaTag		:= .F.
Local dOldDtPagto	:= ctod('')
Local cLstCPF		:= ''
Local cStat1		:= ''
Local cStat2		:= ''
Local cFilsBkp 
Local lAglutinou	:= .F.
Local lTemPgAnt 	:= .F.

Private aCodBenef	:= {}
Private aRetPensao	:= {}

Default cOpcTab	:= "0"
Iif( FindFunction("fVersEsoc"), fVersEsoc( "S2200", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersEnvio ), .T.)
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
	
	lAglutinou := .F.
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
				RA_CATEFD, RA_SINDICA, RA_CODUNIC, RA_DEPIR, RA_PROCES, RA_CATEFD
			FROM 
				%table:SRA% SRA 			
			WHERE
				SRA.%notDel% AND
					SRA.RA_FILIAL IN (%exp:aFilTAF[1]%) AND
					SRA.RA_CIC <> %exp:" "% AND
					SRA.RA_PIS <> %exp:" "% AND
					SRA.RA_CC <> %exp:" "%  
					
				ORDER BY 
	   				SRA.RA_PROCES,SRA.RA_NOME,SRA.RA_MAT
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
     aStru       := SRD->(dbStruct())
	
	While (cAliasSRA)->(!EOF())
		
		IncProc(OemToAnsi(STR0023) + AllTrim((cAliasSRA)->(RA_MAT)) ) // "Avaliando funcionário matrícula: "	
		cLstCPF := AllTrim((cAliasSRA)->(RA_CIC)) + ";" + ALLTRIM((cAliasSRA)->(RA_CODUNIC))

		cStat1:= cStat1  := TAFGetStat( "S-2200", cLstCPF )
		If cStat2  == "-1"	.and. 	cStat1 == "-1"
			(cAliasSRA)->(DBSkip())
			Loop
		EndIf
		
		//Não precisará tratar trabalhador sem vinculo aqui
		
		
		
		if select(cAliasSRX)>0
			(cAliasSRX)->(dbcloseArea())
		Endif
		
		cMat   := (cAliasSRA)->RA_MAT		
		cFil   := (cAliasSRA)->RA_FILIAL
		cMes   := Left(cCompete,2)
        cAno   := Right(cCompete,4)                                 
        lTemPgAnt := .F.
        
         cProcAtu    := (cAliasSRA)->RA_PROCES
			#IFDEF TOP
				If TcSrvType()<>"AS/400"
					lQuery 		:= .T.
				cQuery 		:= " SELECT RD_FILIAL,RD_MAT,RD_DATPGT,RD_SEMANA,RD_PD,RD_SEQUE,RD_CC,RD_PERIODO,RD_ROTEIR,RD_VALOR,'SRD' AS TAB " + CRLF		
				cQuery 		+= " FROM "    +   RetSqlName("SRD")+ CRLF
				cQuery 		+= " WHERE D_E_L_E_T_ = ' ' "		+ CRLF
				cQuery      += " AND RD_FILIAL  ='" + cFil + "'"+ CRLF
				cQuery 		+= " AND RD_MAT     = '" + cMat+ "'"+ CRLF
                cQuery      += " AND RD_DATPGT BETWEEN '"+cDtPesqI+"' AND '"+cDtPesqF+"'"+ CRLF
                If cOpcTab == "1"
                    cQuery  += "UNION ALL" + CRLF
                    cQuery  += " SELECT RC_FILIAL,RC_MAT,RC_DATA,RC_SEMANA,RC_PD,RC_SEQ,RC_CC,RC_PERIODO,RC_ROTEIR,RC_VALOR,'SRC' AS TAB " + CRLF    
                    cQuery  += " FROM "    +   RetSqlName("SRC")	+ CRLF
                    cQuery  += " WHERE D_E_L_E_T_ = ' ' "			+ CRLF
                    cQuery  += " AND RC_MAT     = '" + cMat+ "'"	+ CRLF
                    cQuery  += " AND RC_DATA BETWEEN '"+cDtPesqI+"' AND '"+cDtPesqF+"'"	+ CRLF
					EndIf
    			cQuery  +=  "ORDER BY 1,2,3,4,5,6,7"
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRX,.T.,.T.)
        			
					For nx1 := 1 To len(aStru)
        				If aStru[nX1][2] <> "C" .And. FieldPos(aStru[nX1][1])<>0
        					TcSetField(cAliasSRX,aStru[nX1][1],aStru[nX1][2],aStru[nX1][3],aStru[nX1][4])
        				EndIf
					Next nX1
					dbSelectArea(cAliasSRX)	
				Else
			#ENDIF
				(cAliasSRX)->(MsSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT+Substr(cCompete,3,4)+Substr(cCompete,1,2),.T.))
			#IFDEF TOP
				EndIf
			#ENDIF
        
        	dbSelectArea(cAliasSRX)                    
        
        	If (cAliasSRX)->(!Eof()) //se funcionario nao tem SRD nao gera
        			
        		lInicInfoPgto := .F.
        		While (cAliasSRX)->(!Eof())
                    cPD     := (cAliasSRX)->(RD_PD)	
                    cFilx   := (cAliasSRX)->(RD_FILIAL)  		    				
        			PosSrv(cPD, cFilx)
        
        			If cCPF <> AllTrim((cAliasSRA)->RA_CIC) 
        				nVlrDep := 0 
        				cCPF    := (cAliasSRA)->RA_CIC 
        				dOldDtPagto := ctod('')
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
        			
        			dDtPgt  := (cAliasSRX)->(RD_DATPGT) 
        			If (dOldDtPagto != dDtPgt) 
                		dOldDtPagto		:= dDtPgt
        				aInfoPgto		:= {}
        				aDetPgtoFl		:= {}
        				aRetPgtoTot		:= {}
        				aRetPensao		:= {} 
        				cPeriodo		:= (cAliasSRX)->RD_PERIODO
        				cRoteiro		:= (cAliasSRX)->RD_ROTEIR
        				lInicInfoPgto	:= .T.
                        cideDmDev		:= cFilx + dtos(dDtPgt) + cPeriodo + cRoteiro
                        cPer			:= substr(cPeriodo,1,4)+"-"+substr(cPeriodo,5,2)
                        aInfoPgto		:= { dtos(dDtPgt), "1" ,"S",}
        				adetPgtoFl		:= {cPer, cideDmDev, "S", 0,,}
        			EndIf
        				
        			If lInicInfoPgto 
        				nValor	:= (cAliasSRX)->RD_VALOR
        				If SRV->RV_CODFOL == "0047"//proteger, pois pode ter iniciado e varrer dentre os registros SRD´s que nao sejam 0047
        					adetPgtoFl[4] += nValor
        					lAglutinou := .T.
        				EndIf	
						If !Empty(xFilial("SRV"))
							lGeraCod := .T.
						EndIf        					
        				if (SRV->RV_INCIRF $ '31|32|33|34|35|51|52|53|54|55|81|82|83')
        					nPos := ascan(aRetPgtoTot,{|X| X[1]== cPd })
							If lGeraCod
								cIdTbRub := IIF(Empty(SRV->RV_FILIAL),xFilial("SRV"),SRV->RV_FILIAL)
							Else
								If cVersEnvio >= "2.3"
									cIdTbRub:= cEmpAnt
								Else
									cIdTbRub := ""
								EndIf
							Endif
        					If nPos == 0
        					   	Aadd (aRetPgtoTot,{cPd,,,,,nValor})
        					else
        						aRetPgtoTot[nPos,6] := aRetPgtoTot[nPos,6]+ nValor
        					Endif
        							
        					If (VAL(SRV->RV_INCIRF) >=  51 .AND. VAL(SRV->RV_INCIRF) <= 55)
        						fBenefic( (cAliasSRA)->RA_FILIAL, (cAliasSRA)->RA_MAT, dDtPgt, cPd, nValor )
        					EndIf
        					lAglutinou := .T.
        				EndIf

						//Verifica se o pagamento eh referente a periodos anteriores com base na data da Carga Inicial
						//A competencia deve ser 2 meses apos o periodo da carga inicial (inicio da obrigatoriedade)
						//------------------------------------------------------------------------
						//OBS.: Esse dado sera gerado somente no primeiro mes para empresas que trabalham em regime caixa. 
						//Então futuramente deve ser retirado da rotina evitar validacoes desnecessarias e melhor performance
						//------------------------------------------------------------------------
						//Exemplo: 	Carga inicial = 201803 ## Folha de pagamento = 201805 com data de pagamento = 05/06/2018
						//			Entao para geracao é informado 06/2018 que refere-se a competencia 201805 e atende a condicao abaixo. 			
						//------------------------------------------------------------------------  
						If lTemPgAnt .Or. ( !Empty(dDcgIni) .And. MesAno(MonthSum(dDcgIni,2)) == cPeriodo .And. !(StrZero(Month(dDtPgt),2) == Substr(cPeriodo,5,2)) ) 
	        				If SRV->RV_INCIRF $	'00|01|09|11|12|13|14|15|31|32|33|34|35|41|42|43|44|46|47|51|52|53|54|55|61|62|63|64|70|71|72|73|74|75|76|77|78|79|81|82|83|91|92|93|94|95'
	        					cDtPgtAnt := dDtPgt
	        					nPos := aScan( aPagAnt,{|X| X[1] == SRV->RV_INCIRF })
	        					If nPos > 0
									aPagAnt[nPos,2] := aPagAnt[nPos,2] + nValor
								Else
									aAdd( aPagAnt, { SRV->RV_INCIRF, nValor } )
								EndIf
								lTemPgAnt := .T.
	        				EndIf
      					EndIf
      					
        			EndIf
        				
        			(cAliasSRX)->(DbSkip())
        				
        			If (cAliasSRX)->(!Eof()) .And. lInicInfoPgto .And. !lTemPgAnt
        				
        				If dOldDtPagto != (dDtPgt) //se mudou data de pagto, grava a tag <InfoPgto> com base nas Array´s acumuladas anteriormente
        					If lAglutinou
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
        			EndIf
        								
        		EndDo 
        		
        		If lInicInfoPgto .And. !lTemPgAnt
        			If lAglutinou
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
        		EndIf
        			
        		DbCloseArea(cAliasSRX)

				//********************************************************
				//Inicia o tratamento para demonstrar os valores de ferias
				//********************************************************
				If !lTemPgAnt
				
					aRetFer := fm036GetFer( (cAliasSRA)->RA_FILIAL, (cAliasSRA)->RA_MAT, (cAliasSRA)->RA_PROCES, 'FER', cCompete, (cAliasSRA)->RA_CATEFD, @aVbFer )
					
					If Len( aRetFer ) > 0
					
						lPensao :=  Len( aRetPensao ) > 0
						lFechaTag := .T.
						
						For nP := 1 To Len( aRetFer )
						
							If nP == 1 
								aInfoPgto := Array(0)
								detPgtoFer := Array(0)
			
								aInfoPgto  := { aRetFer[nP,6], "7", "S" } //Informacoes dos pagamentos efetuados (Ferias). Tags: dtPgto, tpPgto
								detPgtoFer := { aRetFer[nP,1], aRetFer[nP,2], aRetFer[nP,3], aRetFer[nP,4], aRetFer[nP,5] } //Tags: cCateg, matricula, dtIniGoz, qtDias, vrLiq
								S1210A20(@cXml,aInfoPgto, .F.) //Abre a Tag <infoPgto>
								S1210A21(@cXml,detPgtoFer, .F.) //Abre a Tag <detPgtoFer>
							EndIf
			
							//Imprime o detalhamento das rubricas de ferias
							For nPv := 1 To Len( aRetFer[nP,7] )
								
								If lPensao
									lFechaTag := ( nPen := aScan( aRetPensao, { |x| x[1] == aRetFer[nP,7,nPv,1] }) ) == 0
								EndIf
							
								S1210A22(@cXml,aRetFer[nP,7,nPv], lFechaTag)	 //Abre e fecha Tag	<detRubrFer> quando a verba nao eh pensao, porque a pensao gera Sub-Tags
								
								//Gerar as informacoes dos Beneficiarios como Sub-Tags filhas da verba de pensao de ferias 
								If !lFechaTag
									S1210A23(@cXml,{ aRetPensao[nPen,4], aRetPensao[nPen,2], aRetPensao[nPen,3], aRetFer[nP,7,nPv,6] }, .T.) //Dados do Beneficiario: CPF, Data Nascimento, Nome, Valor Pensao 
									S1210F22(@cXml) //Fecha a Tag <detRubrFer>
									lFechaTag := .T.
								EndIf
			
							Next nPv
							
						Next nP		
			
						S1210F21(@cXml)	//Fecha a Tag <detPgtoFer>
						S1210F20(@cXml) //Fecha a Tag <infoPgto>
					EndIf
				
				EndIf
				//********************************************************
				//Finaliza o tratamento de ferias
				//********************************************************

				//********************************************************
				//Inicia a geracao de pagamentos anteriores
				//********************************************************
				//------------------------------------------------------------------------
				//OBS.: Esse dado sera gerado somente no primeiro mes para empresas que trabalham em regime caixa. 
				//Então futuramente deve ser retirado da rotina evitar validacoes desnecessarias e melhoria de performance
				//------------------------------------------------------------------------				
                If lTemPgAnt
					aInfoPgto  := { cDtPgtAnt, "9", "S" }                            	
					S1210A07(@cXml,aInfoPgto,.F.)	//Abre a Tag <infoPgto>                	
					
					cXml += '<detPgtoAnt>'
					cXml += '<codCateg>' + (cAliasSRA)->RA_CATEFD + '</codCateg>'

					For nPv := 1 To Len( aPagAnt )
						S1210A24(@cXml,{ aPagAnt[nPv,1], aPagAnt[nPv,2] }, .T.) //Dados do Pagamento: tpBcIRRF, vrBcIRRF (Tipo e Valor)
					Next nPv

					cXml += '</detPgtoAnt>'
	                S1210F07(@cXml)	//Fecha a Tag <infoPgto>
	                aPagAnt := Array(0)					
				EndIf
				//********************************************************
				//Finaliza a geracao de pagamentos anteriores
				//********************************************************
								
        		DbSelectArea(cAliasSRA)
        		(cAliasSRA)->(DBSKIP())
        		
        		If (cAliasSRA)->(!Eof())
        			If lGerouCab .And. cCPF <> AllTrim((cAliasSRA)->RA_CIC) //.and. len(aideBenef)<>0
        				S1210F05(@cXml, aideBenef, .T.)
        				cXml += "</evtPgtos>"
        				cXml += "</eSocial>"
        				lGerouCab := .F.
        				GrvTxtArq(alltrim(cXml)) 
        				dOldDtPagto := ctod('')
        				aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1210")
        				If Len( aErros ) > 0
        					aAdd(aLogs, substr(aerros[1],1,6) + OemToAnsi(STR0024) + cCPF + chr(13)+chr(10)) //##" ao integrar funcionario "
        				Else 	
        			 		aAdd(aLogs, OemToAnsi(STR0025) + cCPF + OemToAnsi(STR0019) + chr(13)+chr(10)) //##"Registro S-1210 do funcionario "##" Integrados com TAF."
        				Endif
        			EndIf
        		EndIf
			Else
				cChvPrc:= cCompete+(cAliasSRA)->RA_PROCES 
				If cChvPrc != cChvPrcOld .And. aScan(aLogs,{|X| "Funcionário("+(cAliasSRA)->RA_CIC+")" $ X})==0
					cChvPrcOld:= cChvPrc
					aAdd(aLogs, "[FALHA] Não foi possivel encontrar dados do Funcionário("+(cAliasSRA)->RA_CIC+")" + CRLF) //##" ao integrar funcionario "
				EndIf
				DbSelectArea(cAliasSRA)
				(cAliasSRA)->(dbSkip())
			EndIf
    End
	If lGerouCab 
		S1210F05(@cXml, aideBenef, .T.)
		cXml += "</evtPgtos>"
		cXml += "</eSocial>"
		lGerouCab := .F.
		GrvTxtArq(alltrim(cXml)) 
		dOldDtPagto := ctod('')
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1210")
		If Len( aErros ) > 0
			aAdd(aLogs, substr(aerros[1],1,6) + OemToAnsi(STR0024) + cCPF + chr(13)+chr(10)) //##" ao integrar funcionario "
		Else 	
	 		aAdd(aLogs, OemToAnsi(STR0021) + cCPF + OemToAnsi(STR0019) + chr(13)+chr(10)) //##"Registro S-1200 do Funcionário: "##" Integrados com TAF."
		Endif
	EndIf
	(cAliasSRA)->(dbcloseArea())
	
Next nI  //                   

If !Empty(aLogINF) 
	aAdd( aLogs, " " )
	For nLog := 1 To Len(aLogINF) 
		aAdd( aLogs, aLogINF[nLog] )
	Next nLog
EndIf

RestArea(aArea)
	
Return()

/*/{Protheus.doc}
Função responsável por gerar o evento S-1295 - Solicitação de Totalização para Pagamento em Contingência
@Author.....: Marcos Coutinho
@Since......: 06/10/2017
@Version....: 1.0
@Param......: (char) - cComp - Competencia desejada
@Param......: (char) - cFilEnv - Filial de envio
@Param......: (bool) -lIndic13 - Informa se é referente a 13º ou não
@Param......: (char) - cVersEnvio - Versão de envio
@Param......: (char) - cNome - Nome do Responsável
@Param......: (char) - cCPF - CPF do Responsavel
@Param......: (char) - cFone - Telefone do Responsável
@Param......: (char) - cEmail - Email do Responsável
@Param......: (array) - aLogs - Array de referencia para armazenamento de log
@Param......: (array) - aFil - Array de filiais
@Return.....: (bool) - lGravou - Retorno lógico se foi integrado com sucesso ou não
/*/
Function fInt1295(cComp, cFilEnv, lIndic13, cVersEnvio, cNome, cCPF, cFone, cEmail, aLogs, aFil)

Local cXml			:= ""
Local lGravou		:= .T.
Local cPerApur		:= ""
Local aErros		:= {}

Default cComp		:= ""
Default cFilEnv 	:= ""
Default lIndic13 	:= .F.
Default cVersEnvio:= "2.2"
Default cNome		:= ""
Default cCPF		:= ""
Default cFone		:= ""
Default cEmail		:= ""

//--------------------------------------------------
//| Tratando o periodo de apuração: Anual ou Mensal
//| Mensal(1).: Se lIndic13 == .F. | cPerApur = AAAA-MM
//| Anual (2).: Se lIndic13 == .T. | cPerApur = AAAA
//------------------------------------------------------ 
If ( lIndic13 )
	cPerApur := SubStr(cComp, 1, 4)
Else
	cPerApur := SubStr(cComp, 1, 4) + "-" + SubStr(cComp, 5, 2)
EndIf

If !Empty(cFilEnv)
	cXml += "<eSocial>"
	cXml += "	<evtTotConting>"
	//cXml += "		<id></id>"
	cXml += "		<ideEvento>"
	cXml += "			<indApuracao>" + Iif(lIndic13, "2", "1") + "</indApuracao>" 
	cXml += "			<perApur>" + cPerApur + "</perApur>"
	//cXml += "			<tpAmb></tpAmb>" 		//TAF responsável por enviar isto 
	//cXml += "			<procEmi></procEmi>"	//TAF responsável por enviar isto 
	//cXml += "			<verProc></verProc>"	//TAF responsável por enviar isto
	cXml += "		</ideEvento>"
	//cXml += "		<ideEmpregador>"
	//cXml += "			<tpInsc></tpInsc>"
	//cXml += "			<nrInsc></nrInsc>"
	//cXml += "		</ideEmpregador>"
	cXml += "		<ideRespInf>"
	cXml += "			<nmResp>" + cNome + "</nmResp>"
	cXml += "			<cpfResp>" + cCPF + "</cpfResp>"
	cXml += "			<telefone>" + cFone + " </telefone>"
	cXml += "			<email>" + cEmail + "</email>"
	cXml += "		</ideRespInf>"
	cXml += "	</evtTotConting>"
	cXml += "</eSocial>"
EndIf

GrvTxtArq(cXml)	
//Realiza a integração
aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1295")

//Verifica se encontrou algum erro
If Len( aErros ) > 0
	lGravou := .F.
	aAdd(aLogs, aErros[1] ) 
Else 	
	lGravou := .T.
	aAdd(aLogs, OemToAnsi(STR0017)) //##"Evento gerado com sucesso."
Endif

aAdd(aLogs, "") //Pular linha

Return lGravou

/*/{Protheus.doc}
Função responsável por gerar o evento S-1299 - Fechamento dos Eventos Periódicos
@Author.....: Marcos Coutinho
@Since......: 06/10/2017
@Version....: 1.0
@Param......: (char) - cComp - Competencia desejada
@Param......: (char) - cFilEnv - Filial de envio
@Param......: (bool) -lIndic13 - Informa se é referente a 13º ou não
@Param......: (char) - cVersEnvio - Versão de envio
@Param......: (char) - cNome - Nome do Responsável
@Param......: (char) - cCPF - CPF do Responsavel
@Param......: (char) - cFone - Telefone do Responsável
@Param......: (char) - cEmail - Email do Responsável
@Param......: (array) - aLogs - Array de referencia para armazenamento de log
@Param......: (array) - aFil - Array de filiais
@Return.....: (bool) - lGravou - Retorno lógico se foi integrado com sucesso ou não
/*/
Function fInt1299(cComp, cFilEnv, lIndic13, cVersEnvio, cNome, cCPF, cFone, cEmail, aLogs, aFil)
Local aArea			:= GetArea()
Local cXml			:= ""
Local lGravou		:= .T.
Local cPerApur		:= ""
Local aErros		:= {}

Local cEvtRemun	:= "N" //<evtRemun>        | S-1200 | C91
Local cEvtPgtos	:= "N" //<evtPgtos>        | S-1210 | T3P
Local cEvtAqProd	:= "N" //<evtAqProd>       | S-1250 | CMR
Local cEvtComPro	:= "N" //<evtComProd>      | S-1260 | T1M
Local cEvtContra	:= "N" //<evtContratAvNP>  | S-1270 | T2A
Local cEvtInfoCo	:= "N" //<evtInfoComplPer> | S-1280 | T3V
Local cCompSemMo	:= "N"

Local lEvtRemun	:= .F. //<evtRemun>        | S-1200 | C91
Local lEvtPgtos	:= .F. //<evtPgtos>        | S-1210 | T3P
Local lEvtAqProd	:= .F. //<evtAqProd>       | S-1250 | CMR
Local lEvtComPro	:= .F. //<evtComProd>      | S-1260 | T1M
Local lEvtContra	:= .F. //<evtContratAvNP>  | S-1270 | T2A
Local lEvtInfoCo	:= .F. //<evtInfoComplPer> | S-1280 | T3V
Local lCompSemMo	:= .F. 

Default cComp		:= ""
Default cFilEnv 	:= ""
Default lIndic13 	:= .F.
Default cVersEnvio:= "2.2"
Default cNome		:= ""
Default cCPF		:= ""
Default cFone		:= ""
Default cEmail		:= ""

//--------------------------------------------------
//| Tratando o periodo de apuração: Anual ou Mensal
//| Mensal(1).: Se lIndic13 == .F. | cPerApur = AAAA-MM
//| Anual (2).: Se lIndic13 == .T. | cPerApur = AAAA
//------------------------------------------------------ 
If ( lIndic13 )
	cPerApur := SubStr(cComp, 1, 4)
Else
	cPerApur := SubStr(cComp, 1, 4) + "-" + SubStr(cComp, 5, 2)
EndIf

//---------------------------------------
//| Tratando o <evtRemun> | S-1200 | C91
//---------------------------------------
DbSelectArea("C91")
DbSetOrder(2) //Filial + IndApu (Se folha ou 13º) + PerApu 

//Procurando o registro nas tabelas do TAF
lEvtRemun := DbSeek( cFilEnv + Iif( lIndic13, "2", "1" ) + cComp )

//Verifica se encontrou. Verifica o Status do registro. Define Valor
If ( lEvtRemun )
	fExstReg("C91", @cEvtRemun, @lEvtRemun, cComp)
EndIf 

//---------------------------------------
//| Tratando o <evtPgtos> | S-1210 | T3P
//---------------------------------------
DbSelectArea("T3P")
DbSetOrder(2) //Filial + IndApu (Se folha ou 13º) + PerApu

//Procurando o registro nas tabelas do TAF
lEvtPgtos := DbSeek( xFilial( "T3P" ) + Iif( lIndic13, "2", "1" ) + cComp )

//Alimentando a variavel baseado no retorno do banco
If ( lEvtPgtos )
	fExstReg("T3P", @cEvtPgtos, @lEvtPgtos, cComp)
EndIf

//-----------------------------------------
//| Tratando o <evtAqProd> | S-1250 | CMR
//----------------------------------------
DbSelectArea("CMR")
DbSetOrder(2) //Filial + IndApu (Se folha ou 13º) + PerApu

//Procurando o registro nas tabelas do TAF
lEvtAqProd := DbSeek( xFilial( "CMR" ) + Iif( lIndic13, "2", "1" ) + cComp )

//Alimentando a variavel baseado no retorno do banco
If ( lEvtAqProd )
	fExstReg("CMR", @cEvtAqProd, @lEvtAqProd, cComp)
EndIf

//-----------------------------------------
//| Tratando o <evtComProd> | S-1260 | T1M
//-----------------------------------------
DbSelectArea("T1M")
DbSetOrder(2) //Filial + IndApu (Se folha ou 13º) + PerApu

//Procurando o registro nas tabelas do TAF
lEvtComPro := DbSeek( xFilial( "T1M" ) + Iif( lIndic13, "2", "1" ) + cComp )

//Alimentando a variavel baseado no retorno do banco
If ( lEvtComPro )
	fExstReg("T1M", @cEvtComPro, @lEvtComPro, cComp)
EndIf

//---------------------------------------------
//| Tratando o <evtContratAvNP> | S-1270 | T2A
//---------------------------------------------
DbSelectArea("T2A")
DbSetOrder(2) //Filial + IndApu (Se folha ou 13º) + PerApu

//Procurando o registro nas tabelas do TAF
lEvtContra := DbSeek( xFilial( "T2A" ) + Iif( lIndic13, "2", "1" ) + cComp )

//Alimentando a variavel baseado no retorno do banco
If ( lEvtContra )
	fExstReg("T2A", @cEvtContra, @lEvtContra, cComp)
EndIf

//----------------------------------------------
//| Tratando o <evtInfoComplPer> | S-1280 | T3V
//----------------------------------------------
DbSelectArea("T3V")
DbSetOrder(4) //Filial + IndApu (Se folha ou 13º) + PerApu

//Procurando o registro nas tabelas do TAF
lEvtInfoCo := DbSeek( xFilial( "T3V" ) + Iif( lIndic13, "2", "1" ) + cComp )

//Alimentando a variavel baseado no retorno do banco
If ( lEvtInfoCo )
	fExstReg("T3V", @cEvtInfoCo, @lEvtInfoCo, cComp)
EndIf

//-------------------------------------------------
//| Tratando o <compSemMovto> | Caso todos sejam N
//-------------------------------------------------
lCompSemMo := (lEvtRemun .AND. lEvtPgtos .AND. lEvtAqProd .AND. lEvtComPro .AND. lEvtContra .AND. lEvtInfoCo) 

If ( lCompSemMo )
	cCompSemMo := "S"
Else
	cCompSemMo := "N"
EndIf

If !Empty(cFilEnv)
	cXml += "<eSocial>"
	cXml += "	<evtFechaEvPer>"
	//cXml += "		<id></id>"
	cXml += "		<ideEvento>"
	cXml += "			<indApuracao>" + Iif(lIndic13, "2", "1") + "</indApuracao>" 
	cXml += "			<perApur>" + cPerApur + "</perApur>"
	//cXml += "			<tpAmb></tpAmb>" 		//TAF responsável por enviar isto 
	//cXml += "			<procEmi></procEmi>"	//TAF responsável por enviar isto 
	//cXml += "			<verProc></verProc>"	//TAF responsável por enviar isto
	cXml += "		</ideEvento>"
	//cXml += "		<ideEmpregador>"
	//cXml += "			<tpInsc></tpInsc>"
	//cXml += "			<nrInsc></nrInsc>"
	//cXml += "		</ideEmpregador>"
	cXml += "		<ideRespInf>"
	cXml += "			<nmResp>" + cNome + "</nmResp>"
	cXml += "			<cpfResp>" + cCPF + "</cpfResp>"
	cXml += "			<telefone>" + cFone + "</telefone>"
	cXml += "			<email>" + cEmail + "</email>"
	cXml += "		</ideRespInf>"
	cXml += "		<infoFech>
	cXml += "			<evtRemun>" + cEvtRemun + "</evtRemun>
	cXml += "			<evtPgtos>" + cEvtPgtos + "</evtPgtos>
	cXml += "			<evtAqProd>" + cEvtAqProd + "</evtAqProd>
	cXml += "			<evtComProd>" + cEvtComPro + "</evtComProd>
	cXml += "			<evtContratAvNP>" + cEvtContra + "</evtContratAvNP>
	cXml += "			<evtInfoComplPer>" + cEvtInfoCo + "</evtInfoComplPer>
	cXml += "			<compSemMovto>" + cCompSemMo + "</compSemMovto>
	cXml += "		</infoFech>
	cXml += "	</evtFechaEvPer>"
	cXml += "</eSocial>"
EndIf

//Realiza a integração
aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S1299")

//Verifica se encontrou algum erro
If Len( aErros ) > 0
	lGravou := .F.
	aAdd(aLogs, aErros[1] ) 
Else 	
	lGravou := .T.
	aAdd(aLogs, OemToAnsi(STR0017)) //##"Evento gerado com sucesso."
Endif

aAdd(aLogs, "") //Pular linha

RestArea(aArea)

Return lGravou

/*/{Protheus.doc} fExstReg(cTabela, cAchou, lAchou, cComp)
Função genérica que pesquisa ao menos um resultado com status "4"
@type  Static
@author Marcos Coutinho
@since 12/10/2017
@version 1.0
@param cTabela - Informa a tabela que será feita a pesquisa
@param cAchou - String alimentada por referência
@param lAchou - Boolean alimentado por referência
@param cComp - String com o periodo util para pesquisa
@return
/*/
Static Function fExstReg(cTabela, cAchou, lAchou, cComp)
Default cTabela	:= ""
Default cAchou		:= "N"
Default lAchou		:= .F.

//------------------------------------------
//| Confirma ao menos recebimento de tabela
//------------------------------------------
If( !Empty( cTabela ) )
	//------------------------------------------------------------
	//|Varre banco buscando ao menos 1 registro com status == "4"
	//|enquanto estiver no mesmo periodo de competencia
	//--------------------------------------------------
	While &(cTabela + "_PERAPU") == cComp
		If &(cTabela + "_STATUS") == "4"
			cAchou := "S"
			Exit
		EndIf
		dbSkip()
	EndDo
	
	//Se não encontrou nada, lAchou atualiza para .F.
	Iif(cAchou == "N", lAchou := .F., lAchou := .T.)
	
Else
	cAchou := "N"
	lAchou := .F.
EndIf

Return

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
Function FrmTexto(cTexto) 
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

/*/{Protheus.doc} fTpDep(aDependent,lVer23)
Função que retorna a string xml do tipo de dependente
@type  Function
@author Eduardo
@since 08/09/2017
@version 1.0
@param aDependent, array, array com o dependente
@param lVer23, boolean, Checagem da versão do esocial
@return cXml,String, retorno do tipo de dependente tratando as duas versões do eSocial.
/*/
static function fTpDep(cDependent,cVersEnvio)
Local cDep:= ""

Default cVersEnvio := "2.2"
If cVersEnvio == "2.3"
	if val(cDependent)<03 
		cDep := cDependent
	elseif val(cDependent)==03 .or. val(cDependent) ==05
		cDep := '03'
	elseif val(cDependent)==04 
		cDep := '04'					     	
	elseif val(cDependent)>=06 .and. val(cDependent) <=08							     	
		cDep := '06'
	elseif val(cDependent)==09
		cDep := '09'
	elseif val(cDependent)==10
		cDep := '10'
	elseif val(cDependent)==11
		cDep := '11'
	elseif val(cDependent)==12
		cDep := '12'
	elseif val(cDependent)==13						
		cDep := '99'
	Endif
Else
	if val(cDependent)<03 
		cDep := cDependent
	elseif val(cDependent)==03 .or. val(cDependent) ==05
		cDep := '03'
	elseif val(cDependent)==04 
		cDep := '08'					     	
	elseif val(cDependent)>=06 .and. val(cDependent) <=08							     	
		cDep := '04'
	elseif val(cDependent)==09
		cDep := '05'
	elseif val(cDependent)==10
		cDep := '06'
	elseif val(cDependent)==11
		cDep := '07'
	elseif val(cDependent)==12
		cDep := '15'
	elseif val(cDependent)==13						
		cDep := '99'
	Endif
EndIF
Return cDep

/*/{Protheus.doc} fm036GetFer
Função responsável por pesquisar e gerar os dados de ferias nas tabelas SRH e SRR para geracao do evento S-1210
@Author.....: Marcelo Silveira
@Since......: 08/05/2018
@Version....: 1.0
@Param......: (char) - cFilFun - Filial do funcionario para a pesquisa
@Param......: (char) - cMatFun - Matricula do funcionario para a pesquisa
@Param......: (char) - cProcesso - Processo do funcionario para a pesquisa
@Param......: (char) - cRot - Roteiro para pesquisa nas tabelas SRH e SRR
@Param......: (char) - cCompete - Competencia (periodo) para pesquisa nas tabelas SRH e SRR
@Param......: (char) - cCateg - Categoria do funcionario
@Param......: (array) - aVbFer - Array de referencia para armazenamento das verbas de ferias avaliadas
@Return.....: (array) - aFer - Array de retorno com os dados de ferias do funcionario
/*/
Static Function fm036GetFer( cFilFun, cMatFun, cProcesso, cRot, cCompete, cCateg, aVbFer )

Local cAliasSRH	:= "QSRH"
Local cIdPdv	:= ""
Local nNumReg	:= 0
Local nPercRub	:= 0  
Local nVbFer	:= 0
Local aFer		:= {}
Local aFerPd	:= {}

cCompete := Substr(cCompete,3,4) + Substr(cCompete,1,2)

If ( Select( cAliasSRH ) > 0 )
	( cAliasSRH )->( dbCloseArea() )
EndIf

BeginSql alias cAliasSRH
	SELECT Count(*) AS NUMREG
	FROM %table:SRH% SRH
	WHERE SRH.RH_FILIAL = %exp:cFilFun% AND 
	SRH.RH_MAT = %exp:cMatFun% AND 
	SRH.RH_PROCES = %exp:cProcesso% AND 
	SRH.RH_PERIODO = %exp:cCompete% AND 
	SRH.RH_ROTEIR = %exp:cRot% AND 
	SRH.D_E_L_E_T_= ' '
EndSql                   

nNumReg := (cAliasSRH)->NUMREG 
( cAliasSRH )->( dbCloseArea() )

If nNumReg > 0

	BeginSql alias cAliasSRH
		SELECT RH_FILIAL, RH_MAT, RH_PROCES, RH_PERIODO, RH_ROTEIR, RH_DTRECIB, RH_DFERIAS, RH_DATAINI
		FROM %table:SRH% SRH
		WHERE SRH.RH_FILIAL = %exp:cFilFun% AND 
		SRH.RH_MAT = %exp:cMatFun% AND 
		SRH.RH_PROCES = %exp:cProcesso% AND 
		SRH.RH_PERIODO = %exp:cCompete% AND 
		SRH.RH_ROTEIR = %exp:cRot% AND 
		SRH.D_E_L_E_T_= ' ' 
	EndSql 

	DbSelectArea("SRR")
	DbSetOrder(RetOrder("SRR","RR_FILIAL+RR_MAT+RR_PERIODO+RR_ROTEIR+RR_SEMANA+RR_PD+RR_CC+RR_SEQ+DTOS(RR_DATA)"))

	While (cAliasSRH)->(!Eof())

		//			  codCateg,	matricula,	dtIniGoz,					qtDias,						vrLiq,	Data pagamento (recibo)  	
		aAdd( aFer, { cCateg, 	cMatFun, 	(cAliasSRH)->(RH_DATAINI), (cAliasSRH)->(RH_DFERIAS),	0,		(cAliasSRH)->(RH_DTRECIB) } )

		If SRR->( DbSeek( (cAliasSRH)->RH_FILIAL+(cAliasSRH)->RH_MAT+(cAliasSRH)->RH_PERIODO+cRot ) )
	
			While SRR->(!Eof() .and. RR_FILIAL+RR_MAT+RR_PERIODO+RR_ROTEIR+RR_DATAPAG == (cAliasSRH)->RH_FILIAL+(cAliasSRH)->RH_MAT+(cAliasSRH)->RH_PERIODO+cRot+(cAliasSRH)->(RH_DTRECIB))
			
				nVbFer := aScan( aVbFer, { |x| x[1] == SRR->RR_PD })

				//Tratamento para evitar o uso da PosSrv devido desempenho
				If nVbFer > 0
					nPercRub := aVbFer[nVbFer,2]
					cIncIRF := aVbFer[nVbFer,3]
					cIdPdv := aVbFer[nVbFer,4]
				Else				
					PosSrv( SRR->RR_PD, (cAliasSRH)->RH_FILIAL )
					aAdd( aVbFer, { SRR->RR_PD, SRV->RV_PERC, SRV->RV_INCIRF, SRV->RV_CODFOL } )
					nPercRub := SRV->RV_PERC - 100
					cIncIRF  := SRV->RV_INCIRF
					cIdPdv := SRV->RV_CODFOL
				EndIf				

				If cIncIRF $ "00|01|09|13|33|43|46|53|63|75|93"	
					//				codRubr, 	ideTabRubr, 	qtdRubr, 			fatorRubr, 												vrUnit, 	  vrRubr				
					aAdd( aFerPd, { SRR->RR_PD, /*nao enviar*/, Str(SRR->RR_HORAS), If( nPercRub < 0, 0, Transform(nPercRub,"@E 999.99")), /*nao enviar*/,Str(SRR->RR_VALOR) } )
				EndIf
				
				If cIdPdv $ "102|0102" //Liquido de Ferias para gerar a Tag <vrLiq>
					aFer[Len(aFer),5] += SRR->RR_VALOR
				EndIf

				SRR->(DbSkip())					
			EndDo

		EndIf

		If Len( aFerPd ) > 0
			aAdd( aFer[Len(aFer)], aFerPd )
			aFerPd := Array(0)
		EndIf
	
		(cAliasSRH)->(DbSkip())
	EndDo

EndIf
    
Return( aFer )