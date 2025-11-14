#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STWOPENDEVI.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} STWOpenDevi
Cria Variaveis do Sistema
@param 	oNewTEF - Objeto TEF
@author  Varejo
@version P11.8
@since   29/03/2012
@return  lRet - Retorna se executou corretamente
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STWOpenDevi(oNewTEF) 

Local aRet 		:= {}  					//Array de retornos
Local lRet 		:= .T.						//Retorno
Local lUsaTef	:= STFGetCfg("lUsaTef")	//Verifica se esta habilitado para o usuario o Tef
Local lEmitNfce	:= Iif(FindFunction("LjEmitNFCe"), LjEmitNFCe(), .F.) // Sinaliza se utiliza NFC-e
Local lPOS 		:= FindFunction("STFIsPOS") .AND. STFIsPOS() //Pos? 
Local lMobile	:= STFGetCfg("lMobile", .F.)//Versao Mobile
Local aRetChSat	:= {} //retorno chave de ativação SAT
Local lContinua	:= .F.
Local lPDVOff	:= .F. //PDV Offline
Local lTry		:= .T. //Tenta abrir o pdv várias vezes
Local lRecSat	:= .F. //Se a venda foi recuperada
Local lFinCnc	:= .F.
Local aSale		:= {} //Array de recovery da venda

Default oNewTEF 				:= NIL  

lMobile := ValType(lMobile) == "L" .AND. lMobile

//Versao Mobile Demonstrativa Permite entrar sem Equipamentos
If lMobile .AND.  FindFunction("STFTypeOperation") 
	If STFGetCfg("cTypeOperation","") == "DEMONSTRACAO" .OR. SuperGetMv("MV_LJSVORC",,0) > 0 //Salva orcamento
		Return .T.
	EndIf 
EndIf

//Limpa o Objeto Impressora
STFClearEvents()

//Inicializa o Objeto Impressora
STFStrategyECF()

aRet :=	STFFireEvent(	ProcName(0)																	,;		// Nome do processo
							"STCheckDLL"																	,;		// Nome do evento
							{.f.} )
							
STWCloseDevice(oNewTEF)

If lUsaTef
	oNewTEF := STBGetTEF()  
	
	// Abrir o TEF antes dos perifericos 
	// Abre o Gerenciador TEF
	If ValType(oNewTEF) == "O" 
		
		If oNewTEF:lAtivo
	
			oNewTEF:Fechar()
		EndIf
		
		FreeObj(oNewTEF)
	EndIf  
	
	oNewTEF := LJC_TEF():New(STFGetStat("CODIGO") , .F.) 
	STBSetTef(oNewTEF)
EndIf

aRet :=	STFFireEvent(	ProcName(0)																	,;		// Nome do processo
							"STCheckDLL"																	,;		// Nome do evento
							{.f.} )

IF !Empty(STFGetStat("GAVETA")) .AND. !Empty(STFGetStat("PORTGAV"))  
	aRet :=	STFFireEvent(	ProcName(0)																,;		// Nome do processo
							"STDrawerOpen"																,;		// Nome do evento
							{STFGetStat("GAVETA")														,;	
							STFGetStat("PORTGAV"),;
							STFGetStat("PORTIF")} )

	If Len(aRet) == 0 .OR. aRet[1] <> 0 
			STFMessage("OpenDevice", "ALERT", STR0002 + STFGetStat("GAVETA") + STR0003 + STFGetStat("PORTGAV")) //"Erro ao conectar com a Gaveta Serial " + "na porta"                                                       
			STFShowMessage("OpenDevice")
	EndIf
EndIf


If !Empty(STFGetStat("BALANCA") )  .AND. !Empty(STFGetStat("PORTBAL") )
	
	aRet :=	STFFireEvent(	ProcName(0)																,;		// Nome do processo
							"STBalanceOpen"																,;		// Nome do evento
							{STFGetStat("BALANCA")														,;	
							STFGetStat("PORTBAL")} )

	If Len(aRet) == 0 .OR. aRet[1] <> 0 
			STFMessage("OpenDevice", "ALERT", STR0004 + STFGetStat("BALANCA") + STR0003 + STFGetStat("PORTBAL")) // Erro ao conectar na balança + na porta
			STFShowMessage("OpenDevice")
	EndIf

EndIf   

If !Empty(STFGetStat("OPTICO")) .AND. !Empty(STFGetStat("PORTOPT"))    
	
	aRet :=	STFFireEvent(	ProcName(0)																,;		// Nome do processo
							"STReaderOpen"																,;		// Nome do evento
							{STFGetStat("OPTICO")														,;	
							STFGetStat("PORTOPT"),;
							'F'} )

	If Len(aRet) == 0 .OR. aRet[1] <> 0 
			STFMessage("OpenDevice", "ALERT", STR0005 + STFGetStat("OPTICO") + STR0003 + STFGetStat("PORTOPT")) // "Erro ao conectar com o Leito Optico Serial + na porta
			STFShowMessage("OpenDevice")
	EndIf
	
EndIf

If !Empty(STFGetStat("CMC7") ) .AND. !Empty(STFGetStat("PORTMC7") )
	
	aRet :=	STFFireEvent(	ProcName(0)																,;		// Nome do processo
							"STCMC7Open"																	,;		// Nome do evento
							{STFGetStat("CMC7")															,;		
							STFGetStat("PORTMC7"),;
							"" } )

	If Len(aRet) == 0 .OR. aRet[1] <> 0 
			STFMessage("OpenDevice", "ALERT", STR0006 + STFGetStat("CMC7") + STR0003 + STFGetStat("PORTMC7")) // "Erro ao conectar com o Leitor de CMC7 " + "na porta"
			STFShowMessage("OpenDevice")
	EndIf

EndIf 

If !Empty(STFGetStat("IMPCHQ") ) .AND. !Empty(	STFGetStat("PORTCHQ") ) 
	//Abre a impressora de cheques     
	aRet :=	STFFireEvent(	ProcName(0)																,;		// Nome do processo
							"STCHOpen"																		,;		// Nome do evento
							{STFGetStat("IMPCHQ")														,;	
							STFGetStat("PORTCHQ") } ) 	
	
	
	If Len(aRet) == 0 .OR. aRet[1] <> 0 
			STFMessage("OpenDevice", "ALERT", STR0007 + STFGetStat("IMPCHQ") + STR0003 + STFGetStat("PORTCHQ")) // "Erro ao conectar com a Impressora de Cheque " + " na porta"
			STFShowMessage("OpenDevice")
	EndIf

EndIf  

If STFGetCfg("lUseECF") .AND. !STFGetCfg("lUseSAT",.F.) // Utiliza impressora fiscal
	
	If !Empty(STFGetStat("IMPFISC")) .AND. !Empty(STFGetStat("PORTIF") )
		aRet :=	STFFireEvent(	ProcName(0)																,;		// Nome do processo
									"STOpenCom"																,;		// Nome do evento
									{STFGetStat("IMPFISC")													,;	
									STFGetStat("PORTIF"),;
									 .T. } )
		
		If Len(aRet) == 0 .OR. aRet[1] <> 0 
		
			STFMessage("STWOpenDevi", "STOP", STR0001) // "Falha no Comando de Abertura e Selecao da Porta"
			STFShowMessage("STWOpenDevi")
			
			STWCloseDevice(oNewTEF)
			Return  .F.
			
		EndIf    
		
		// Grava o numero de serie do ECF no campo LG_SERPDV 
		aRet :=	STFFireEvent(	ProcName(0)																	,;		// Nome do processo
									"STChkSerie"																	,;		// Nome do evento
									{} )		
	 
		If Len(aRet) == 0 .OR. !aRet[1]
		
			STFMessage("STWOpenDevi", "STOP", STR0008) // "Falha na verificação do arquivo criptografado"
			STFShowMessage("STWOpenDevi")

			STWCloseDevice(oNewTEF)
			Return  .F.
			
		EndIf	
			
		aRet :=	STFFireEvent(	ProcName(0)																,;		// Nome do processo
								"STOpenECF"																,;		// Nome do evento
								{STFGetStat("IMPFISC")													,;	
								STFGetStat("PORTIF") } ) 
		
		If Len(aRet) == 0 .OR. aRet[1] <> 0
		 
			STFMessage("STWOpenDevi", "STOP", STR0009) // "Falha no Comando de Abertura da Impressora"
			STFShowMessage("STWOpenDevi")
		
			STWCloseDevice(oNewTEF)
			
			Return .f.
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Compara a data do ECF com a data do Sistema. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRet :=	STFFireEvent(	ProcName(0)																	,;		// Nome do processo
									"STChkRptP"																	,;		// Nome do evento
									{} )
	
		If Len(aRet) == 0 .OR. !aRet[1]
		
			STFMessage("STWOpenDevi", "STOP", STR0010) // "Problemas na verificação dos dados da Estação com os Dados do ECF"
			STFShowMessage("STWOpenDevi")
			
			STWCloseDevice(oNewTEF)
			Return  .F.
			
		EndIf	
	
	//LJSetAliq() //TO DO: Função para programar as alíquotas que não existem - facilitador
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se utiliza troca de serie automatica quando o COO for reinicializado.³
	//³Emite aviso para rodar a rotina de reserva de series.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// to do: Verificação do numero de série - Facilitador LJNSrDisp()
	Else		
		If STWIsTax()  
			STFMessage("STWOpenDevi", "STOP", STR0011) // "Usuário Caixa sem impressora Fiscal cadastrada."
			STFShowMessage("STWOpenDevi") 
			STWCloseDevice(oNewTEF) 
			Return .F.
		EndIf
	EndIf
EndIf

// NFCE e SAT- Abre comunicação impressora Não Fiscal

If 	lEmitNfce .OR. (LjAnalisaLeg(70)[1] .And. STFGetCfg("lUseSAT",.F.)) 

	If !Empty(STFGetStat("IMPFISC")) .AND. ( ( lMobile  .AND. (!Empty(STFGetStat("TSCSRV")) .AND. !Empty(STFGetStat("TSCPORT")) ) ) .or. !Empty(STFGetStat("PORTIF") ))
		  	Do While lTry
		  		aRet :=	STFFireEvent(	ProcName(0)											,;		// Nome do processo LjMsgRun("Aguarde, Abrindo impressora Não Fiscal"
								"STOpenPrintCommunication"									,;		// Nome do evento OpenPrintCommunication
								{STFGetStat("IMPFISC")									,;	
								IIF( !lMobile, STFGetStat("PORTIF"), 	IIF(lMobile .AND.  STFGetStat("PORTIF") == "BLU", "@", "") + STFGetStat("TSCSRV",,.F.)+":"+STFGetStat("TSCPORT")),;
								 !lMobile  } )  		
	

				If Len(aRet) == 0 .OR. aRet[1] <> 0 
					
					If lMobile
						lTry := FWAlertYesNo( STR0001  + STR0017, STR0018 + STFGetStat("IMPFISC")) //// "Tentar novamente" ### "Impressora "
					Else
						lTry := .F.
					EndIf

					If !lTry						
						STFMessage("STWOpenDevi", "STOP", STR0001) // "Falha no Comando de Abertura e Selecao da Porta"
						STFShowMessage("STWOpenDevi")
						
						If !lMobile
							STWCloseDevice(oNewTEF)
							lRet := .F.
						EndIf 
					EndIf
				Else
					lTry := .F.
				EndIf


			EndDo		
	Else
		STFMessage("STWOpenDevi", "STOP", STR0015) // "NFCE - necessário configuação de Imp. Não-Fiscal"
		STFShowMessage("STWOpenDevi")
	EndIf
	
	// Abre comunicação com SAT
	If STFPROFILE(3)[1] .And. STFGetCfg("lUseSAT",.F.) 
		
		aSale 		:= STDRSGetSale()
		If Len(aSale) > 0
			If aSale[1][AScan( aSale[1] , { |x| x[1] == "L1_SITUA"}	)][2] == "10"
				lRecSat	:= .T. 
			EndIf
		EndIf
		
		If !lRecSat .And. FindFunction("LjxLPCnSat") 
			LjxLPCnSat(@lRecSat,@lFinCnc)
		EndIf
		
		If FindFunction("LJSATInicia")
			lContinua := LJSATInicia(lRecSat)
		Else
			lContinua	:= .F.
		EndIf
		
		//Pega a chave de ativação do sat para o cliente que esta acessando o sistema
		If lContinua .And. FindFunction("LjGetSig") .AND. Empty(SuperGetMV("MV_SATTEST",,""))
			aRetChSat := LjGetSig()
			If Len(aRetChSat) > 0 .AND. !Empty(aRetChSat[2])
				MsgAlert(aRetChSat[2])
			Else
				If FindFunction("LjSetChSat")
					LjSetChSat(aRetChSat[1])
				EndIf
			EndIf
		EndIf
		
		If lRecSat .And. FindFunction("LJSatUltimo")
			If FindFunction("STDSatRecovery")
				STDSatRecovery(lFinCnc)
			Else
				LjGrvLog( "SAT", "AVISO: Favor atualizar o fonte STDRecoverySale.PRW e LOJSAT.PRW para a correta recuperação da venda.")
				LJSatUltimo()
			EndIf
		EndIf	
		
		If !lContinua
			lRet := .F.
		EndIf
		
	EndIf
EndIf

If lMobile
	lRet := .T.
EndIf

Return lRet
		


//-------------------------------------------------------------------
/*/{Protheus.doc} STWOpenImp
Abre conexao com a impressora
@param 	
@author  Varejo
@version P11.8
@since   26/06/2015
@return  lRet - Retorna se abriu conexao com a impressora
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STWOpenImp()

Local lMobile 		:= STFGetCfg("lMobile", .F.) 	//Versao Mobile
Local lTry				:= .T.								//Controle tentativa
Local aRet 			:= {}  							//Array de retornos
Local lRet 			:= .F.								//Retorno
Local cImpressora 	:= ""                       	//Nome da impressora cadastrada
Local cNomeImpBlu 	:= ""                       	//Nome da impressora bluetooth
Local cBlueTimeout	:= ""                     		//Timeout para impressora bluetooth
Local cPorta 			:= ""                       	//Porta da impressora cadastrada

lMobile := ValType(lMobile) == "L" .AND. lMobile

cImpressora 	:= STFGetStat("IMPFISC")
cNomeImpBlu	:= STFGetStat("TSCSRV",,.F.)
cBlueTimeout	:= STFGetStat("TSCPORT")
cPorta  		:= STFGetStat("PORTIF")

If 	!Empty(cImpressora) .AND.;
	(( lMobile  .AND. (!Empty(cNomeImpBlu) .AND. !Empty(cBlueTimeout) ) ) .OR. 	!Empty(cPorta ))//Validacao Mobile
	 
	  	Do While lTry
	  	
	  		aRet :=	STFFireEvent(	ProcName(0)					,;		// Nome do processo LjMsgRun("Aguarde, Abrindo impressora Não Fiscal"
						"STOpenPrintCommunication"					,;		// Nome do evento OpenPrintCommunication
						{cImpressora									,;	
						IIF( !lMobile .AND. !Empty(cPorta), cPorta, ; //Versao desktop
						IIF(lMobile .AND.  cPorta == "BLU", "@", "") + cNomeImpBlu + ":"+ cBlueTimeout ), !lMobile  } )  //Versao Mobile		

			If Len(aRet) == 0 .OR. aRet[1] <> 0 
			
				lTry := FWAlertYesNo( STR0001  + STR0017, STR0018 + cImpressora) // "Tentar novamente" ### "Impressora "
				
				If !lTry
					
					STFMessage("STWOpenDevi", "STOP", STR0001) // "Falha no Comando de Abertura e Selecao da Porta"
					STFShowMessage("STWOpenDevi")
					lRet := .F.
				EndIf
			Else
				lRet := .T.
				lTry := .F.
			EndIf


		EndDo
	

Else
	STFMessage("STWOpenDevi", "STOP", STR0015) // "NFCE - necessário configuação de Imp. Não-Fiscal" 
	STFShowMessage("STWOpenDevi")
EndIf


Return lRet
