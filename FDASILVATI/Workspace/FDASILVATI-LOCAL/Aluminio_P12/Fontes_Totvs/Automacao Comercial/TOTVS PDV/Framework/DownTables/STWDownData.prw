#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STWDOWNDATA.CH"
/*
Exemplo de configuracao do arquivo ini

[STWDownData]
Main=STWDownData
Environment=PDVPAF11                                                                                                                                                                                                                                                                                                                                                                                                                                                       
nParms=5
Parm1=T1
Parm2=D MG 01                 
Parm3=001
Parm4=5000
Parm5=T
[OnStart]
Jobs=STWDownData
RefreshRate=30

*/
//Exemplo de user function para testes
User Function TesteDown()
	STWDownData( "99" , "01" , "001",5000 , "F" )
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} STWDownData
Efetua o envio das tabelas de vendas e outras para o server

@param cEmp			Codigo da empresa
@param cFil			Codigo da filial
@param cPdv			Codigo do PDV
@param cIntervalo		Intervalo de execução
@param _lJob			Execução em Job
@param lMobile			Carga mobile?

@author  Varejo
@version P11.8
@since   09/01/2013
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STWDownData( cEmp , cFil , cPdv, cIntervalo, _lJob, lMobile)

Local lPrepEnv		:= .F.					// Verifica se deve preparar o Ambiente
Local cTypeInteg		:= "DEFAULT" 			//Tipo de Integracao
Local nSleep 			:= 5000				//Timer
Local cFunction 		:= "STWDownData"  	//Rotina para controle de semaforo
Local lReproc			:= .F.					//reprocessa
Local lShowMsg		:= .F.					//Mostra as mensagens
Local cMsgShow		:= ""					//Mensagens
     
Default cEmp		:= ""							// Empresa para processamento
Default cFil		:= ""							// Filial para processamento
Default cPdv		:= "001"						// Conteudo do terceiro parametro (Parm3 do mp8srv.ini)
Default cIntervalo	:= 5000
Default _lJob		:= .T.
Default lMobile 	:= .f.

If ValType(_lJob) <> "L"
	If ValType(_lJob) == "C"
		_lJob := _lJob == "T"
	Else
		_lJob := .F.
	EndIf	
EndIf


//Aguarda para evitar erro de __CInternet

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento caso o terceiro parametro seja passado ou nao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(cIntervalo) <> "N"
	nSleep := Val(cIntervalo)
Else               
	nSleep := cIntervalo	
Endif


lPrepEnv := !Empty(cEmp) .AND. !Empty(cFil)


If lPrepEnv
	RPCSetType(3)
	// "FRT" > Liberacao de acesso PDV cTree para o modulo FrontLoja
	RpcSetEnv(cEmp,cFil,Nil,Nil,"FRT")
EndIf

STDLogCons(STR0001) //"Iniciando STWDownData"

//Gera SEMAFORO - para não dar erro de execução simultanea
lLock := LockByName(cFunction+cEmpAnt+cFilAnt+cPDV,.T.,.T.)

//Verifica a execução da rotina se for chamada em uma filha
Do While !_lJob .AND. !lLock
	lLock := LockByName(cFunction+cEmpAnt+cFilAnt+cPDV,.T.,.T.)
EndDo



If lLock
	//Carrega as configuracoes globais logo no inicio
	

	If Findfunction("STFCfgIntegration")	
		cTypeInteg := STFCfgIntegration()
	Endif	
	
	// Inicia as variaveis apos o RpcSetEnv
	
	If cTypeInteg == "FIRST"
		cEstacao := cPdv
		
	   STWDownFirst(cPDV, @lReproc, @lShowMsg, @cMsgShow,;
	   					 1 )
	   					 
	   If lReproc
	   		STWDownFirst(cPDV, @lReproc, @lShowMsg, @cMsgShow,;
	   						 2)
	   EndIf
	   
	   If lShowMsg .AND. !IsBlind()
	   		STPosMSG( STR0008 , cMsgShow ,.F. ,.F. ,; //"Log de Mensagens - Integração Dados First"
						.F.)
		EndIf
	
	ElseIf  cTypeInteg == "DEFAULT" .AND.  lMobile
	
		//Job carga mobile
		
		
		STWDnPDVMob()
	
	
	ElseIf !(cTypeInteg == "DEFAULT" .AND.  lMobile) .AND. !(cTypeInteg == "FIRST")
			STDLogCons(STR0002) //"Verifique as configurações da integracao."
	EndIf	
		
	If  nSleep > 0 
		Sleep(nSleep)           
	EndIf

EndIf

STDLogCons(STR0003)//"Finalizando STWDownData"
If lLock
	UnLockByName(cFunction+cEmpAnt+cFilAnt+cPDV) //Testar
EndIf

If lPrepEnv
	RESET ENVIRONMENT
EndIf

//-------------------------------------------------------------------
/*/{Protheus.doc} STWDownFirst
Rotina de Carga de Dados do First
@param cPdv			Codigo do PDV
@author  Varejo
@version P11.8
@since   09/01/2013
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STWDownFirst(	cPDV	, lReproc	, lShowMsg	, cMsgShow,;
						 	nVezes	)

Local oWS				:= NIL //Objeto WebService
Local nTamFilFirst 	:= 4	//Tamanho da Filial First
Local cToken			:= ""	//Codigo do Token
Local cEntity			:= ""	//Entidade
Local nI				:= "" //Contador
Local cRet 			:= ""	//Retorno
Local cXML 			:= ""	//XML dos Dados
Local oDados 			:= NIL	//dados
Local cError 			:= ""	//Erro no Parser
Local cWarning 		:= ""	//Alerta
Local cChave 			:= ""	//Chave
Local nPosIni 		:= 0	//Posição Inicial
Local cKey				:= ""	//Chave do registro
Local cMsg 			:= ""	//Mensagem de Retorno First
Local cLogPath 		:= ""	//Path do Log  
Local lLock 			:= .T.	//Semaforo criado?
Local cFunction 		:= "STWDownData" //Rotina 
Local cEntidade 		:= ""	//Entidade
Local cIntermed 		:= ""	//Codigo da Intermediária
Local lConnect 		:= .F. //Conectado
Local aListarDadosResult := {} //Dados de Retorno
Local aEstrSF4 		:= {} //Estrutura do SF4
Local aTagsSF4 		:= {}	//Tags SF4
Local oXMLTmp 		:= NIL //XML Temporário
Local aTagTmp 		:= {} //Tag Temporária
Local nC 				:= 0	//Contador
Local cTag 			:= ""	//Tag
Local lDelete 		:= .F. //Operacao de Exclusão 
Local lRet				:= .F. //Retorno do WS
Local lNoSE4			:= .F. //Não existe SF4
Local lDownSE4		    := .F. //Desceu
Local lContinua      := .T. //Continua ou nao baixando os dados

Default cPDV 		:= ""
Default lReproc 	:= .F.
Default lShowMsg 	:= .F. 
Default cMsgShow 	:= ""
Default nVezes 	:= 1

While lContinua

	cLogPath := SuperGetMV("MV_LOGPATH",,"LOGS")

	oWS := WSINTEGRACAOPDV():New()

	nTamFilFirst := IIF(FindFunction("STDFistF"), STDFistF(), 4)


	oWS:_URL := "http://" + STFGetStat("WSSRV")+ "/INTEGRACAOPDV.apw"

	lConnect := oWS:ServicoAtivo("")
	
	If Valtype(lConnect) <> "L" .or. !lConnect
		lConnect := .F.
		lContinua := .F.
	Else
		lConnect :=  oWS:lSERVICOATIVORESULT
	EndIf 
	
	If lConnect 
	

		cToken :=  STDwnGtTok(oWS, cPDV)	 			//Caputa o token
		cEntidade := STDDwnGtEnt("PDV", cPDV, oWS)	//Captura a entidade
		
		STDLogCons("STWDownFirst " + STR0009 + "...") //"Obtendo dados"
		
		
		lRet := oWS:ObterDados(cEntidade, cToken)
		
		If   ValType(lRet) == "L" .AND. lRet 
		
			aListarDadosResult := aClone(oWs:oWSOBTERDADOSRESULT:oWSSTRLISTADADOS)
			
			If Len(aListarDadosResult) == 0
				lContinua := .F.
			EndIf
			
			For nI := 1 to len(aListarDadosResult)
				cMsg := ""
				cError := ""
				lRet := .F.
				aListarDadosResult[nI]:cCLASSE
				aListarDadosResult[nI]:cINTERMEDIARIA
				aListarDadosResult[nI]:cMANUTENCAO
				aListarDadosResult[nI]:cORIGEM
				aListarDadosResult[nI]:cVCHAVE
				cXML := aListarDadosResult[nI]:cXML	
				lDelete := aListarDadosResult[nI]:cMANUTENCAO == "3"
				
				STDDwnGtEnt("FIRST", , oWS, AllTrim(aListarDadosResult[nI]:cORIGEM))
			
			
				If !Left(cXML,1) == "<"
					cXML := Decode64(cXML)
				EndIf
					
				oDados := 	XmlParser(cXML, "_", @cError, @cWarning)
				cMsg := cError 
				
				nPosIni := At(aListarDadosResult[nI]:cORIGEM, aListarDadosResult[nI]:cVCHAVE)
				If nPosIni > 0			
					nPosIni += Len(aListarDadosResult[nI]:cORIGEM)
					nPosIni += nTamFilFirst
				EndIf
				
				cKey := AllTrim(Substr(aListarDadosResult[nI]:cVCHAVE, nPosIni))
				lMsErroAuto := .F.
				
				cMsg := ""	
				lNoSE4 := .F.
				If Empty(cError)
					STDLogCons("STWDownFirst ... "+ STR0010 + aListarDadosResult[nI]:cCLASSE) 
					Do Case
					Case Upper(aListarDadosResult[nI]:cCLASSE) = Upper("Clientes")
						lRet := STDDwnSA1(oDados, cKey, @cMsg, cLogPath, lDelete)
					Case Upper(aListarDadosResult[nI]:cCLASSE) = Upper("Vendedores")
						lRet := STDDwnSA3(oDados, cKey, @cMsg, cLogPath, lDelete)
					Case Upper(aListarDadosResult[nI]:cCLASSE) = Upper("Produtos")
						lRet := STDDwnSB1(oDados, cKey, @cMsg, cLogPath, lDelete, @lNoSE4)
					Case Upper(aListarDadosResult[nI]:cCLASSE) = Upper("Condicao de Venda")
						lRet := STDDwnSE4(oDados, cKey, @cMsg, cLogPath, lDelete)							
					Case Upper(aListarDadosResult[nI]:cCLASSE) = Upper("Bancos")
						lRet := STDDwnSA6(oDados, cKey, @cMsg, cLogPath, lDelete)							
					Case Upper(aListarDadosResult[nI]:cCLASSE) = Upper("TES")
						If Len(aTagsSF4) = 0
							oXMLTmp := TXMLManager():New()
							If !oXMLTmp:Parse( cXML )
	   							lRet := .F.
	
	    					Else
	    						aTagTmp := oXMLTmp:DOMGetChildArray()
	    						For nC := 1 to len(aTagTmp)
	    							If Len(aTagTmp[nC])  > 1 .and. ValType(aTagTmp[nC][1]) == "C"
	    								cTag := AllTrim(aTagTmp[nC][1])
	    								If aScan(aTagsSF4, {|t| t == cTag}) = 0
	    									aAdd(aTagsSF4, cTag)
	    								EndIf
	    							EndIf
	    						Next
	    						
		    					lRet := Len(aTagsSF4) > 0
	    					EndIf
							oXMLTmp := FreeObj(oXMLTmp)
						EndIf
													
						If !lRet
							cError :=  STR0004	//"Erro na estrutura do XML!" 
							cMsg := cError
							
						Else
							If Len(aEstrSF4) = 0
								aEstrSF4 := STDDwnEstTab("SF4")
								lRet := Len(aEstrSF4) > 0
							EndIf
							
							If lRet
																	
								lRet := STDDwnSF4(oDados, cKey, @cMsg, cLogPath, aEstrSF4, aTagsSF4, lDelete)
								
								If !lDownSE4
									lDownSE4 := lRet
								EndIf
							Else
								cError :=  STR0005 //"Erro na estrutura do arquivo SF4" 
								cMsg := cError
							EndIf
							
						EndIf
												 
						
					EndCase
				
				Else
					cMsg := cError
				EndIf
	
				cIntermed := aListarDadosResult[nI]:cINTERMEDIARIA
				
				If !lRet
					ConOut(cMsg)
					If Empty(cMsg)
						cMsg := STR0007 + cEntidade //"Problemas na inclusão da entidade "
					EndIf
				EndIf
				
				If !(Upper(aListarDadosResult[nI]:cCLASSE) = Upper("Produtos") .AND. lNoSE4 .AND. nVezes = 1)   
					STDLogCons("STWDownFirst ... " + STR0011 +  IIF(lRet, "1", "9")) //"confirmando Classe "
					oWS:ConfirmarDados(cEntidade, cToken, cIntermed,  IIF(lRet, "1", "9"), Encode64(cMsg))
					If !lRet
						lShowMsg := .T. 
						cMsgShow += CHR(13)+ CHR(10) + ">> " + STR0012 + cEntidade + CHR(13)+ CHR(10) + space(5) + STR0013 + Left(cMsg, 100) // ">> Entidade: " ### "Ocorrência: "  
					EndIf
				Else
					lReproc := .T. //manda reprocessar no final da rotina
				EndIf 
	
			Next nI
		Else			
			lContinua := .F.
		EndIf
		
		If oDados <> NIL
			oDados := FreeObj(oDados)
		EndIf
	Else
			STDLogCons(STR0006) //"Não foi possivel estabelecer comunicação. Verifique as configurações."
	EndIf

	If lReproc .AND. lDownSE4
		//Desce novamente o cadastro de produtos
		lReproc := lReproc
	EndIf
	
	If oWS <> NIL
		oWS := FreeObj(oWS)
	EndIf
	
EndDo
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} STDLogCons
Enviado o Log para o Console

@param cMessage		Codigo da estacao

@author  Varejo
@version P11.8
@since   16/01/2013
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STDLogCons( cMessage )  

Default cMessage := ""

ParamType 0 Var 	cMessage 	As Character	Default 	""

Conout(cMessage)  

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} STWDnPDVMob
Carga do PDV Mobile
@author  Varejo
@version P11.8
@since   16/01/2013
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STWDnPDVMob()
Local lImport		:= .T. // Se efetuara¡ a importacao da carga de dados
Local lBaixa		:= .T. // Se efetuara¡ o download da carga de dados
Local lDepend		:= .F. // Se as aÃ§Ãµes serÃ£o replicadas nos dependentes
Local lKillTrd		:= .T. // Se derrubarÃ¡ os outros processos que estÃ£o em execuÃ§Ã£o caso nÃ£o consiga abrir as tabelas exclusivamente
Local lOnlyNew		:= .T. // Somente atualiza se a carga disponÃ­vel no servidor for mais atual que a carga anteriormente baixada
Local aCargaInt		:= {}  // Array com cÃ³digos de grupos de "Cargas Inteiras" (Array de caractere)
Local cIpRet 			:= SuperGetMV("MV_LJILLIP", .F.)
Local cPortRet		:= SuperGetMV("MV_LJILLPO", .F.)
Local cEnvRet		:= SuperGetMV("MV_LJILLEN", .F.)
Local cEmpRet	:= SuperGetMV("MV_LJILLCO", .F.)
Local cFilRet	:= SuperGetMV("MV_LJILLBR", .F.)
Local nPortRet		:= Val(cPortRet)		// Porta da Retaguarda

Default cPDV := ""


		LjGrvLog( "", 'Job PdvCarga Iniciado - Hora: ' + Time() )  //Gera LOG


				
		LOJA1157Job(	cIpRet	, nPortRet	, cEnvRet	, cEmpRet	,;
						cFilRet, lImport	, lBaixa	, lDepend	,;
						lKillTrd, lOnlyNew, aCargaInt)
		
		LjGrvLog( "", 'Job PdvCarga : Job LOJA1157Job executado - Hora: ' + Time())  //Gera LOG

		
Return
