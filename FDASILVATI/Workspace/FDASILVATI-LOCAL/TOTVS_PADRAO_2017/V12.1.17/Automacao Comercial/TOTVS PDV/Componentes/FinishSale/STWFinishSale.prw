#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STWFINISHSALE.CH"

Static cStDoc		:= ""
Static cStSerie		:= ""
Static cSiglaSat	:= IIF( ExistFunc("LjSiglaSat"),LjSiglaSat(), "SAT" )	//Retorna sigla do equipamento que esta sendo utilizado 

/*/{Protheus.doc} STWFinishSale
Workflow de finalizacao de venda.
@type		function	
@param		lPendSale, logico, indica se a venda pode ser finalizada novamente caso haja erro
@author  	Varejo
@version 	P11.8
@since   	09/01/2013
@return  	Nil
/*/
Function STWFinishSale(lPendSale)

Local cRet      	:= ""				// Retorno
Local nRet      	:= 0				// Retorno
Local lContinua 	:= .T.				// Controle de processo
Local nTotalNCCs	:= STDGetNCCs("2")	// Valor total das NCCs
Local cDoc			:= ""				// Documento
Local cSerie		:= ""				// Serie do Documento Fiscal
Local cACli			:= ""				// Cliente
Local cALojaCli		:= ""				// Loja do Cliente
Local cACPFCli		:= ""				// CPF/CNPJ do Cliente
Local aRet			:= {}
Local aDados		:= {"23", space(SLG->(TamSx3("LG_CRO")[1])) } 
Local lArredondar 	:= SuperGetMV( "MV_LJINSAR",, .F.)			// Configuração para ativar doação para o Instituto Arredondar
Local nArredondar	:= 0										// Valor da doação para o Instituto Arredondar 	
Local lEmitNfce		:= Iif(FindFunction("LjEmitNFCe"), LjEmitNFCe(), .F.) // Sinaliza se utiliza NFC-e
Local cKeyNfce		:= ""
Local nRetNfce		:= -1	//Sinaliza se transmitiu a NFCe
Local lL2Origem		:= IIF(lEmitNfce .AND. SL2->(FieldPos( "L2_ORIGEM" )) > 0, .T.,.F.)				//Verifica se possui campo para armazenar B1_Origem, utilizado para otimizar processo da NFCe
Local lL2Modbc		:= IIF(lEmitNfce .AND. SL2->(FieldPos( "L2_MODBC" )) > 0, .T.,.F.)					//Verifica se possui campo utilizado para otimizar processo da NFCe
Local lL2CodIss		:= IIF(lEmitNfce .AND. SL2->(FieldPos( "L2_CODISS" )) > 0, .T.,.F.)				//Verifica se possui campo utilizado para otimizar processo da NFCe
Local lL2PosIpi		:= IIF(lEmitNfce .AND. SL2->(FieldPos( "L2_POSIPI" )) > 0, .T.,.F.)				//Verifica se possui campo utilizado para otimizar processo da NFCe
Local nPosCodBar	:= IIF(lEmitNfce .AND. SL2->(FieldPos( "LR_CODBAR" )) > 0, .T.,.F.)				//Verifica se possui campo utilizado para otimizar processo da NFCe
Local lPrintNFCE	:= .T.																						// Se imprime Danfe Nfc-e
Local lLimSang		:= SuperGetMV( "MV_LJLISAN",, .F.) // Utiliza controle para limite de sangria
Local aNotas		:= {}
Local nItem			:= 0
Local nTotItSL2		:= 0
Local lMobile 		:= STFGetCfg("lMobile", .F.)		//Smart Client Mobile
Local cXML 			:= ""
Local lSAT 			:= STFGetCfg("lUseSAT",.F.)
Local cPass 		:= STFGetStat("CODSAT",,.F.) 		//Retorna o código de ativação do SAT
Local cDocSat 		:= ""								//numero de documento da venda SAT
Local cSerieSat		:= ""								//numero de serie do equipamento SAT
Local lSaveOrc		:= IIF( ValType(STFGetCfg( "lSaveOrc" , .F. )) == "L" , STFGetCfg( "lSaveOrc" , .F. )  , .F. )   //Salva venda como orcamento 
Local lRet			:= .F.
Local cAFormPg		:= ""								//Forma de pagamento
Local cMsgErro		:= ""								//Motivo da rejeição

Default lPendSale	:= .F.								//Em caso de erro, indica se a venda fica pendente para ser finalizada de novo 

lMobile := ( ValType(lMobile) == "L" .AND. lMobile ) 

LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "Inicio - Workflow de finalizacao de venda." )  //Gera LOG

//tratamento para verificar se está no modo SAT
lSAT := IIf( ValType(lSAT) == "U", .F., lSAT)

// ?? TO DO: Cancelar cupom caso não haja item registrado.

//nRet := IFStatus(nHdlECF, "9", @cRet)		// Verifico o Status do ECF
If nRet <> 0
	// "Erro com a Impressora Fiscal. Operação não efetuada.", "Atenção"
	HELP(' ',1,'FRT011')
	
	lContinua := .F.
EndIf

If lContinua

	// TO DO: Chamar funcao de rateio de desconto e acrescimo e Arredondamento da impressora - Verificar com o Rondon.
	
	// TO DO: Monta FORMAS DE PAGAMENTO que serao enviadas para a impressora, com seus valores  - Bruno
	
	// TO DO: Atualizar totais do SL1 e Gravar L1_SITUA COM "09"
		
	cDoc := STDGPBasket("SL1","L1_DOC")
	
	If Empty(cDoc)
		cDoc := STDGPBasket("SL1","L1_DOCPED")
	EndIf  

	aRet := STFFireEvent( 	ProcName(0)	,;		// Nome do processo
							"STPrinterStatus",;	// Nome do evento
							aDados )  

	//Atualiza o numero de série
	If Len(aRet) > 0 .AND. aRet[1] == 0  .AND. Len(aDados) > 1  .AND. !Empty(aDados[2])
		//Verifica o numero de série
		STBSerieAlt( cDoc, aDados[2] )
	EndIf

	// Doação para o Instituto Arredondar
	If lArredondar
	
		If SL1->(FieldPos( "L1_VLRARR" )) > 0
			nArredondar := STBGetInsArr()
			If nArredondar > 0
				If ExistFunc("STBIANotFiscal")
					If !(lEmitNfce .OR. lSAT)		// Somente ECF. NFC-e ou SAT é após esta etapa
						cSerie		:= STDGPBasket("SL1","L1_SERIE")
						cDoc		:= STDGPBasket("SL1","L1_DOC")
						cACli 		:= STDGPBasket("SL1","L1_CLIENTE")
						cALojaCli	:= STDGPBasket("SL1","L1_LOJA")
						cACPFCli	:= STDGPBasket("SL1","L1_CGCCLI")
						cAFormPg	:= STDGPBasket("SL1","L1_FORMPG")

						//Imprime cupom de doação ao Instituto Arredondar
						STBIANotFiscal( nArredondar	, cSerie	, cDoc		, cACli,;
										cALojaCli	, cACPFCli	, cAFormPg	)
					EndIf
				EndIf
			EndIf	
		EndIf	
	Endif
		
	// Grava tabela MGX para controle de limite de Sangria 
	If lLimSang .AND. AliasIndic("MGX")
		STDGrvMGX()
	EndIf	
	// Verifica se haverá atualizacao de saldo de ShopCard
	If STDGUpdShopCardFundsResult()	
		STDIncShopCardFunds()
		STDRUpdShopCardFundsResult()
	EndIf
	
	// TO DO: Verificar se o cupom foi encerrado e alterar o status do L1_SITUA.
	
	// TO DO: Informar a retaguarda o status atual do check-out.
	
	// TO DO: Exibir mensagem de finalizacao de cupom
	
	If GetVersao(.F.) >= "12"
		STBVTCupom()
	EndIf


	//Versao Mobile Demonstrativa nao emite Cupom
	If  lMobile 
		
		//Se salva venda como orcamento 		
		If  lSaveOrc 
			STDFinishSale()		
		EndIf	

	EndIf

	If lSAT .AND. STBExistItemFiscal() //usa SAT e tem item fiscal

		STDSPBasket( "SL1", "L1_SITUA", "10" ) //Para possivel restauração de venda

		cXML := LjSATXml() // Gera XML

		If SuperGetMv("MV_VERSAT",,'0.06') >= '0.08' 
			MsgAlert("Versão 0.08 ainda não homologada - Vigência 01/01/2017")
			aRet := {}
		Else
	       aRet := LJSATComando({"12","EnviarDadosVenda",LJSATnSessao(),cPass,cXML})
		EndIf        

        If Len(aRet) > 2 .And. Val(aRet[2]) == 6000 //retorno de sucesso
			If FindFunction("LJSATRetDoc")
				aSATDoc := LJSATRetDoc(Decode64(aRet[5]),aRet)  //retorna o doc e serie gerado no SAT

				cDoc := cDocSat	:= aSATDoc[1] 
				cSerieSat			:= aSATDoc[2]

				STDSPBasket( "SL1",  "L1_DOC"		, cDoc  )
				STDSPBasket( "SL1",  "L1_ESPECIE"	, "SATCE"  )
				STDSPBasket( "SL1",  "L1_SERSAT"	, cSerieSat  )
				STDSPBasket( "SL1",  "L1_KEYNFCE"	, SubStr(aRet[7],4,Len(aRet[7])) )
				STDSPBasket( "SL1",	"L1_HORA"   	, Left(Time(),TamSX3("L1_HORA")[1]) )

				LjGrvLog( SL1->L1_NUM, "SAT - Numeração do Doc e Serie do SAT", aSATDoc )

			EndIf
        
			STFMessage("STIPayment","STOP", cSiglaSat + " - Transmitido com sucesso" ) //"SAT - Transmitido com sucesso"
    		STFShowMessage("STIPayment")
			
			LojSATImprimir(Decode64(aRet[5]), cXML, SL1->L1_SERIE, @cDocSat, @cSerieSat, ,aSATDoc) //impressao do cupom
			
			cDoc := cDocSat
        	
        	STDSPBasket( "SL1", "L1_DOC", cDoc )
			STDSPBasket( "SL1", "L1_NUMCFIS", cDoc )	// Numero cupom fiscal
        	STDSPBasket( "SL1", "L1_SERSAT", cSerieSat )
        	STDSPBasket( "SL1", "L1_ESPECIE", "SATCE" )
        	STDSPBasket( "SL1", "L1_KEYNFCE", SubStr(aRet[7],4,Len(aRet[7])) )
			STDSPBasket( "SL1", "L1_SITUA"	, "58" )	//Atribuimos um L1_SITUA extra (58) SAT
        	
        	nTotItSL2 := STDPBLength("SL2")
        	
			For nItem := 1 to nTotItSL2
				If STDGPBasket("SL2","L2_FISCAL", nItem) .OR.;
				(ExistFunc("STBIsGarEst") .AND. STBIsGarEst(STDGPBasket("SL2","L2_PRODUTO", nItem)))
					STDSPBasket( "SL2", "L2_DOC", cDoc, nItem  )
					STDSaveSale(nItem)
				EndIf
			Next         	

			If nArredondar > 0 .AND. ExistFunc("STBIANotFiscal")
				cSerie		:= STDGPBasket("SL1","L1_SERIE")
				cDoc		:= STDGPBasket("SL1","L1_DOC")
				cACli 		:= STDGPBasket("SL1","L1_CLIENTE")
				cALojaCli	:= STDGPBasket("SL1","L1_LOJA")
				cACPFCli	:= STDGPBasket("SL1","L1_CGCCLI")
				cAFormPg	:= STDGPBasket("SL1","L1_FORMPG")
				//Imprime cupom de doação ao Instituto Arredondar - SAT
				STBIANotFiscal(nArredondar,cSerie,cDoc,cACli,;
									cALojaCli,cACPFCli,cAFormPg)
			EndIf

        	STDFinishSale()
        	
        	lRet := .T.
        Else 
			STWCancelSale(.T.,,,cDoc, "L1_NUM",,) //cancela venda
          
			If Len(aRet) > 3 .And. ExistFunc("LjGrvLogSAT")
				//Log SAT
				LjGrvLogSAT(;
								/*serie*/,;
								/*numero da venda*/,;
								/*chave da venda*/,;
								cXML,;
								/*xml retorno*/,;
								"VENDA",;
								"ERRO",;
								IIf( Len(aRet) > 1 , aRet[2], "aRetSAT[2] = NIL") + "-" + IIf( Len(aRet) > 3 , cValToChar(DecodeUTF8(aRet[4])), "aRetSAT[4] = NIL");
							)
				
	            /*
	            	aRet[2] - Codigo 
	            	aRet[4] - Descrição
	            */
				//Não foi colocado em STFMESSAGE porque a mensagem pode ser grande e não será exibida por completo
            	STFMessage(ProcName(),"STOP",STR0005 + IIf( Len(aRet) > 1 , aRet[2], "aRetSAT[2] = NIL") + "-" + IIf( Len(aRet) > 3 , cValToChar(DecodeUTF8(aRet[4])), "aRetSAT[4] = NIL")) //#"Venda não realizada: " // Código de erro retornado pelo SAT
				STFShowMessage(ProcName())    

			EndIf            
            
        EndIf                 
    
    ElseIf lEmitNFCe .AND. STBExistItemFiscal() .AND. !lSaveOrc
    	//
		// obtem a serie e numeracao da NFC-e
		cSerie := STFGetStation("SERIE")
		
		LjxDNota( cSerie, 3, .F., 1, @aNotas )  
		cDoc := aNotas[1][2]

		STDSPBasket( "SL1", "L1_HORA"   , Left(Time(), TamSX3("L1_HORA")[1]) )
		STDSPBasket( "SL1", "L1_SERIE"	, cSerie )
		STDSPBasket( "SL1", "L1_DOC"	, cDoc )
		STDSPBasket( "SL1", "L1_NUMCFIS", cDoc )	// Numero cupom fiscal
		STDSPBasket( "SL1", "L1_SITUA"	, "65" )	//Atribuimos um L1_SITUA extra (65) antes da transmissão
		STDSPBasket( "SL1", "L1_IMPRIME", "1S" )	//Necessário pois se trata de uma venda fiscal (CUPOM/NFC-e)

		nTotItSL2 := STDPBLength("SL2")
		For nItem := 1 to nTotItSL2
			If STDGPBasket("SL2","L2_FISCAL", nItem) .OR.;
				(ExistFunc("STBIsGarEst") .AND. STBIsGarEst(STDGPBasket("SL2","L2_PRODUTO", nItem)))
				STDSPBasket( "SL2", "L2_DOC", cDoc, nItem  )
				//persiste todos os dados da venda (SL1 e item do SL2)
				STDSaveSale(nItem)
			EndIf
		Next

		STFCleanInterfaceMessage()

		LjMsgRun( STR0002 + SL1->L1_NUM + STR0004 + cDoc,,;
		{|| nRetNfce := LjNFCeGera(SL1->L1_FILIAL,SL1->L1_NUM, @cKeyNfce,,lPrintNFCE, @cMsgErro)} )   //"Aguarde... Processando NFC-e Orcamento: "  " - Doc.: "

		If nRetNFCe == 1 .AND. nArredondar > 0 .AND. ExistFunc("STBIANotFiscal")		//Instituto Arredondar 
			cSerie		:= STDGPBasket("SL1","L1_SERIE")
			cDoc		:= STDGPBasket("SL1","L1_DOC")
			cACli 		:= STDGPBasket("SL1","L1_CLIENTE")
			cALojaCli	:= STDGPBasket("SL1","L1_LOJA")
			cACPFCli	:= STDGPBasket("SL1","L1_CGCCLI")
			cAFormPg	:= STDGPBasket("SL1","L1_FORMPG")
			
			//Imprime cupom de doação ao Instituto Arredondar - NFC-e
			STBIANotFiscal( nArredondar	, cSerie	, cDoc		,cACli,;
							cALojaCli	, cACPFCli	, cAFormPg	)
		EndIf

		//---
		// Situações nRetNFCe:
		// 1	-> NFC-e processada com sucesso
		// 0 	-> NFC-e enviada para o TSS sem Rejeicao, 
		//		   mas não houve sucesso na comunicação TSS->SEFAZ
		//-1 	-> NFC-e rejeitada
		//---
		
		//reseta o objeto referente a NFC-e
		LjNFCeFree()

		If nRetNFCe == 1
			//a chave da NFC-e nao deve ser gravada em caso de rejeição, já que a nota será inutilizada
			STDSPBasket("SL1", "L1_KEYNFCE", cKeyNFCe)
			STDFinishSale()
			lRet := .T.
		Else
			/*
				Pre-Requisitos para a inutilizacao atraves da SLX
			*/
			If ExistFunc("STBChkInut")	//STBCANCELSALE.PRW
				
				//verifica se possui todos os requisitos
				lPendSale := STBChkInut()

				If lPendSale
					// realiza a inutilizacao da NFC-e atraves da SLX
					lPendSale := STWInuNFCE(STDGPBasket("SL1","L1_DOC")		, STDGPBasket("SL1","L1_SERIE"), STDGPBasket("SL1","L1_PDV"),;
											STDGPBasket("SL1","L1_OPERADO")	, STDGPBasket("SL1","L1_ESTACAO"), cMsgErro )
						
					// resetamos e apagamos os campos referentes aos Pagamentos que ja foram realizados(SL1/SL4)
					If lPendSale
						lPendSale := STWDelPay( STDGPBasket("SL1","L1_NUM") )
					EndIf

				EndIf
			EndIf	
			
			//
			// Faz a exclusao/inutilizacao pelo metodo antigo
			If !lPendSale
				STWCancelSale(.T.,,,cDoc, "L1_NUM",,)
			EndIf

			If !IsBlind()			
				STFMessage("STWFinisale3", "POPUP", STR0003)
				STFShowMessage("STWFinisale3")
			Else
				Conout(STR0003)	// "Venda não Efetuada devido falha de comunicação"
			EndIf
			
		EndIf
	
	//Se nao for NFC-e ou SAT
	Else	
		STDFinishSale()	
		lRet := .T.
	EndIf
	
	If !lPendSale .AND. nTotalNCCs > 0 
		STWBxNCC()
	EndIf	

EndIf


LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "Venda ficara pendente?", lPendSale )
LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "Fim - Workflow de finalizacao de venda.", lRet )

If !lPendSale	
	//Gravo o doc e a série antes do STFRestart(). Útil para o Ponto de Entrada STFinishSale() em STBPayment.prw. 
	STWSetDocSerie(STDGPBasket( "SL1", "L1_DOC" ),STDGPBasket( "SL1", "L1_SERIE" ))
	STFRestart()
EndIf


LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "Proxima venda será: " + STDGPBasket('SL1','L1_NUM') )

Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc} STWFinishValid
Função criada para validar se o fonte esta atualizado por conta da troca
de impressão do comprovante TEF
@param 
@author  Varejo
@version P11.8
@since   07/06/2016
@return  Nil
@obs     
@sample
*/
//-------------------------------------------------------------------
Function STWFinishValid
Return



//-------------------------------------------------------------------
/*{Protheus.doc} STWSetDocSerie
Função criada para armazenar o último número do cupom fiscal antes do STFRestart()

@param	 cDoc,cSerie 
@author  Varejo
@version P11.8
@since   26/06/2017
@return  Nil
@obs     
@sample
*/
//-------------------------------------------------------------------
Function STWSetDocSerie(cDoc,cSerie)

cStDoc := cDoc
cStSerie := cSerie

Return nil


//-------------------------------------------------------------------
/*{Protheus.doc} STWGetDocSerie
Função criada para ler o último número do cupom fiscal e Série antes do STFRestart()

@param	 Nil 
@author  Varejo
@version P11.8
@since   26/06/2017
@return  {cStDoc,cStSerie}
@obs     
@sample
*/
//-------------------------------------------------------------------
Function STWGetDocSerie()

Return( {cStDoc,cStSerie} )

