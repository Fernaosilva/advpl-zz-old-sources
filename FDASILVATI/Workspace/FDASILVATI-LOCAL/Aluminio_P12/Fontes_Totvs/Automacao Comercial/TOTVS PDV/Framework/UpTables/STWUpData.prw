#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STWUPDATA.CH" 


//===================================================
// 				Situacoes do _SITUA                             
//
// "  " - Base Errada, Registro Ignorado.          
// "00" - Venda Efetuada com Sucesso               
// "01" - Abertura do Cupom Nao Impressa           
// "02" - Impresso a Abertura do Cupom             
// "03" - Item Nao Impresso                        
// "04" - Impresso o Item                          
// "05" - Solicitado o Cancelamento do Item        
// "06" - Item Cancelado                           
// "07" - Solicitado o Cancelamento do Cupom       
// "08" - Cupom Cancelado                          
// "09" - Encerrado SL1 (Nao gerado SL4)           
// "10" - Encerrado a Venda                        
//        Pode nao ter sido impresso o cupom       
// "TX" - Foi Enviado ao Server (Pdv)
// "ER" - Erro ao envia ao server (Pdv)  
// "EP" - Erro de processamento da venda (Pdv)
// "RE" - Ja foi feita nova tentativa de subir  (Pdv)                      
// "RX" - Foi Recebido Pelo Server (Server)                 
// "OK" - Foi Processado no Server (Serevr)               
//        Enviar um OK ao Client que foi Processado 
// "CP" - Recebido pela Central de PDV
// "C0" - Cancelamento a ser enviado pelo PDV
// "CX" - Cancelamento enviado pelo PDV
//---------------------------------------------------
//  Status da transmissão por NFCe Dll que não vão para retaguarda - interno TotvsPDV Mobile
// "D1" - NFCe Dll - Contingencia off-line - Envia NFCe em contingência e consulta Status da NFce para então enviar para retaguarda
// "D0" - NFCe Dll - Contingencia on-line - Consulta Status da NFce para então enviar para retaguarda
// "I8" - NFCe Dll - Inutilização não realizada - Tentar novamente - Se deu certo envia venda inutilizada para retaguarda
// "DC" - NFCe Dll - Cancelamento on line realizado de Nota não enviada - envia o cancelamento novamente
// "DX" - NFCe Dll - Cancelamento on line realizado de Nota enviada - consulta status da nfce antes de enviar a retaguarda
// "D7" - NFCe Dll - Cancelamento offline - não enviado - envia o cancelamento em contigencia e depois consulta o status
// "D8" - NFCe Dll - Cancelamento  on line não realizado de nota enviada - tenta realizar o cancelamento e consulta o status
// "D9" - NFCe - Cancelamento on line não realizado de nota NÃO enviada - tenta cancelar a nota e consulta o status
//===================================================

/*
Exemplo de configuracao do arquivo ini

[STWUpData]
Main=STWUpData
Environment=PDVPAF11                                                                                                                                                                                                                                                                                                                                                                                                                                                       
nParms=3
Parm1=T1
Parm2=D MG 01                 
Parm3=001

[OnStart]
Jobs=STWUpData
RefreshRate=30

*/


//Exemplo de user function para testes
User Function TesteUp()
	STWUpData( "99" , "01" , "001" )	
Return
	

//-------------------------------------------------------------------
/*/{Protheus.doc} STWUpData
Efetua o envio das tabelas de vendas e outras para o server

@param cEmp			Codigo da empresa
@param cFil			Codigo da filial
@param cPdv			Codigo do PDV

@author  Varejo
@version P11.8
@since   09/01/2013
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STWUpData( cEmp , cFil , cPdv)

Local lPrepEnv		:= .F.						// Verifica se deve preparar o Ambiente
Local lConnect		:= .F.                		// Controle de conexao
Local oLJCLocker	:= Nil               		// Obj de Controle de Carga de dados
Local lLJCLocker 	:= .F. 						// Utiliza Componente Controle de Carga de dados
Local nTamE5Nat		:= ""                       // Tamanho do campo  
Local lCentPDV		:= .F. 						// Eh Central de PDV                
Local lComCPDV		:= .F.						// Usa comunicacao com a Central de PDV 
Local lRMS			:= .F.	 					//Integracao com a RMS 
Local lFirst		:= .F. 						//Integracao com o First
Local cIntegration 	:= "DEFAULT" 				//Tipo da Integracao                                                                      
Local cMvNatTrc		:= ""						//Natureza do Troco
Local cMvNatSang	:= ""						//Natureza da Sangria

Default cEmp		:= ""							// Empresa para processamento
Default cFil		:= ""							// Filial para processamento
Default cPdv		:= "001"						// Conteudo do terceiro parametro (Parm3 do mp8srv.ini)

ParamType 0 Var 	cEmp 	As Character	Default 	""
ParamType 1 Var 	cFil 	As Character	Default 	""
ParamType 2 Var 	cPdv 	As Character	Default 	"001"

//Aguarda para evitar erro de __CInternet
Sleep(5000)

lPrepEnv := !Empty(cEmp) .AND. !Empty(cFil)

If lPrepEnv
	RPCSetType(3)
	// "FRT" > Liberacao de acesso PDV cTree para o modulo FrontLoja
	RpcSetEnv(cEmp,cFil,Nil,Nil,"FRT")
ElseIf Empty(cEmpAnt) .AND. Empty(cFilAnt) 
	Conout(STR0001) //"Não foram informados os parametros do processo no arquivo INI"	
EndIf

lRMS := SuperGetMv("MV_LJRMS",,.F.)

If Findfunction("STFCfgIntegration")	
	cIntegration := STFCfgIntegration()
	lRMS  :=  cIntegration ==  "RMS"
Else
	If SuperGetMv("MV_LJRMS",,.F.)
		cIntegration := "RMS"
		lRMS :=  .T.
	EndIf
	
Endif

lFirst := cIntegration == "FIRST"

//Rotina comentada para homologação, pois tem clientes com problemas na subida de venda 
//If !lFirst
//	STWAjustIni(cEmp , cFil , cPdv)
//EndIf

If lPrepEnv
	If FindFunction("LjMExeParam")
		cMvNatTrc	:= LjMExeParam("MV_NATTROC",,"TROCO")	//Natureza do Troco
		cMvNatSang	:= LjMExeParam("MV_NATSANG",,"SANGRIA")	//Natureza da Sangria
	Else
		cMvNatTrc	:= SuperGetMv("MV_NATTROC",,"TROCO")	//Natureza do Troco
		cMvNatSang	:= SuperGetMv("MV_NATSANG",,"SANGRIA")	//Natureza da Sangria
	EndIf
EndIf	

If !lFirst
	nTamE5Nat 	:= TamSX3("E5_NATUREZ")[1]
	
	lLJCLocker 	:= FindFunction("LOJA0051") .And. SuperGetMV( "MV_LJILJLO",,"2" ) == "1"
	oLJCLocker  := If( lLJCLocker , LJCGlobalLocker():New(), Nil )	
	
	lCentPDV		:= IIf( FindFunction("LjGetCPDV"), LjGetCPDV()[1] , .F. ) // Eh Central de PDV 
	lComCPDV		:= IIf( FindFunction("LjGetCPDV"), LjGetCPDV()[2] , .F. ) // Usa comunicacao com a central 

	// ATENCAO : Cuidado para chamar funcoes atraves da funcao STBRemoteExecute, pois ela pode sobrecarregar o server, somente chamar se necessario
	ConOut(STR0005+STR0006) //"TOTVS PDV - Estabelecendo conexão com o HOST Superior"
	
	lConnect := FWHostPing() // Funcao disponibilizada pelo Frame para testar comunicacao (Jun/15)
	
	If !lConnect //Testa a comunicacao atraves da STFTestRemoteExecute caso a FWHostPing nao funcione no ambiente do cliente
		lConnect := STFTestRemoteExecute(lComCPDV)
	EndIf    

	If lConnect .AND. (If( lLJCLocker, oLJCLocker:GetLock( "LOJA1115ILLock" ), .T. ))
	
		LjGrvLog("STWUpData", STR0005+STR0002)	////"TOTVS PDV - Conexao estabelecida com o Servidor"
		ConOut(STR0005+STR0002)  //"TOTVS PDV - Conexao estabelecida com o Servidor"	  
	    
	    //Subir Vendas 
	    //If !FindFunction("STWUpSale") 
	    	STDSalesForUp(cPDV)
	    //EndIf	            
	    
		If lRMS .AND. !lCentPDV 
			 //Grava SLX			 
			STDRecTabServer("SLX",	 3	, "SLX->LX_FILIAL + SLX->LX_SITUA", xFilial("SLX") + "00","TX", "RX", cPDV)		
		EndIf
				            
        //Grava Cancelamento
		If !lRMS
			STDCancSales( cPDV )
		EndIf
        
        // Se nao for Central OU FIRST executa demais funcionalidades
		If !lCentPDV 
		 	STDRecTabServer("SFI",	 2	, "SFI->FI_FILIAL + SFI->FI_SITUA", xFilial("SFI") + "00",;
		  					 "TX", "RX"	, cPDV														)    
							 
			// Funcao generica         
	        STDRecGenTabServer()
	        
			//Grava SLX
			STDRecTabServer("SLX"	,	 3	, "SLX->LX_FILIAL + SLX->LX_SITUA"	, xFilial("SLX") + "00"	,;
							"TX"	, "RX"	, cPDV								)

			//Grava SLX - Inutilizacao de NFC-e
			STDRecTabServer("SLX"	, 3		, "SLX->LX_FILIAL + SLX->LX_SITUA"	, xFilial("SLX") + "OK"	,;
			 				"TX"	, "OK"	, cPDV								)

			//Grava Sangria
			STDRecTabServer("SE5",	 16, "SE5->E5_FILIAL + SE5->E5_SITUA + SE5->E5_NATUREZ", xFilial("SE5") + "00" + PADR(cMvNatSang, nTamE5Nat) ,;
							 "OK", "OK", cPDV) 
			
			//Grava Suprimento
			STDRecTabServer("SE5",	 16, "SE5->E5_FILIAL + SE5->E5_SITUA + SE5->E5_NATUREZ", xFilial("SE5") + "00" + PADR(cMvNatTrc, nTamE5Nat),;
							 "OK", "OK", cPDV) 
			

			If AliasInDic("MFL") 
				//Grava consulta de produtos
				STDRecTabServer("MFL",	 2	, "MFL->MFL_FILIAL + MFL->MFL_SITUA", xFilial("MFL") + "00",;
								 "TX", "RX"	, cPDV														)
			EndIf
		
			//Grava SLW e SLT caso o parametro MV_LJCONFF esteja ativo e for PDV SigaLoja offline 
	 	   	If SuperGetMV( "MV_LJCONFF",,.F. )    
			    
				STDRecOpenClose("SLW"	,	 4, "SLW->LW_FILIAL + SLW->LW_SITUA", xFilial("SLW") + "00",; 
								"TX"	, "RX", cPDV )				
								
				STDRecTabServer("SLT"	,	 2, "SLT->LT_FILIAL + SLT->LT_SITUA", xFilial("SLT") + "00",;
								 "TX"	, "RX", cPDV )				
			EndIf 		
			//Grava Tabela de Apoio PAF-ECF	
			If AliasInDic( "MDZ" )
				STDRecTabServer("MDZ",	 2, "MDZ->MDZ_FILIAL + MDZ->MDZ_SITUA", xFilial("MDZ") + "00", "OK", "OK", cPDV )
			EndIf

			// Grava Estorno da venda
			STDRecEstSale()
		Else
			//Sobe o cadastro de cliente que esta na central para a retaguarda
			STDGrvCli()
		EndIf
	
		If( lLJCLocker, oLJCLocker:ReleaseLock( "LOJA1115ILLock" ),) 	// Componente de Carga de dados
	
		ConOut(STR0005+STR0003)  // TOTVS PDV - Conexao finalizada com o Servidor
		LjGrvLog("STWUpData", STR0005+STR0003)      // TOTVS PDV - Conexao finalizada com o Servidor 
		
		lConnect := .F.  
	Else
		Conout(STR0004) //"Não foi possivel estabelecer comunicação. Verifique as configurações." 
		Sleep(5000)	
		LjGrvLog("STWUpData", STR0004)      //"Não foi possivel estabelecer comunicação. Verifique as configurações." 
	EndIf	
	
Else
	cEstacao := cPdv
	STWUpFirst(cPDV)
EndIf

FWCloseFunctionality() // Desconecta do Host Superior para liberar memoria alocada

If lPrepEnv
	RESET ENVIRONMENT // Esta dando erro ao compilar
EndIf

conout (STR0005+"Fim de execucao do JOB STWUPDATA")

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} STWUpFirst
Workflow de envio da integração First

@param cPdv			Codigo do PDV

@author  Varejo
@version P11.8
@since   28/04/2015
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------

Function STWUpFirst(cPDV)
Local oWs				:= NIL							//Objeto WebService
Local lConnect		:= .F.                		// Controle de conexao


oWS := WSINTEGRACAOPDV():New()
oWS:_URL := "http://" + STFGetStat("WSSRV")+ "/INTEGRACAOPDV.apw"

lConnect := oWS:ServicoAtivo("")

If Valtype(lConnect) <> "L" .or. !lConnect
	lConnect := .F.
Else
	lConnect :=  oWS:lSERVICOATIVORESULT
EndIf 


			
If lConnect

	ConOut(STR0002)  //"Conexao estabelecida com o Servidor"	  
            		
			            
	//Subir Vendas  
   	STDSalesForUp(cPDV)            
    
    //Grava Cancelamento
	STDCancSales( cPDV )
    
		
	//Grava Clientes
	//TODO:
	
	//Grava Sangria
	If FindFunction("STDUpDtFirst")
		STDUpDtFirst( "SE5", 16, "SE5->E5_FILIAL + SE5->E5_SITUA", xFilial("SE5") + "00" ,;
						"OK", cPDV)

	EndIf

	ConOut(STR0003)  // Conexao finalizada com o Servidor
	
	lConnect := .F.  
   
Else
	Conout(STR0004) //"Não foi possivel estabelecer comunicação. Verifique as configurações." 
	Sleep(5000)	     
EndIf	

//Destroi o Objto WS
If FindFunction("STDUpFrDsty")
	STDUpFrDsty()
EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} STWAjustIni
Ajusta no Ini
@since   28/04/2015
@return  Nil
/*/
//-------------------------------------------------------------------

Static Function STWAjustIni(cEmp , cFil , cPdv)

Local nRefrRate	:= 0 // Tempo de Refresh estabelecido
Local cFuncUp	:= ""
Local cJobs		:= ""

If FindFunction("STWUpSale") 
	cFuncUp	:= GetPvProfString("STWUPSALE","Main"	,""	,GetAdv97())
	If Empty (cFuncUp)
		cFuncUp := "STWUPSALE"
		WritePProString(cFuncUp,"Main"			,cFuncUp		,GetAdv97())
		WritePProString(cFuncUp,"Environment"	,GetEnvServer()	,GetAdv97())
		WritePProString(cFuncUp,"nParms"		,"3"			,GetAdv97())
		WritePProString(cFuncUp,"Parm1"			,cEmp			,GetAdv97())
		WritePProString(cFuncUp,"Parm2"			,cFil			,GetAdv97())
		WritePProString(cFuncUp,"Parm3"			,cPdv			,GetAdv97())
	EndIf	
	
	cJobs := GetPvProfString("ONSTART","Jobs","",GetAdv97())
	
	If !("STWUPSALE" $ cJobs)  .AND. !Empty(cJobs)
		WritePProString("ONSTART","Jobs",cJobs+","+cFuncUp ,GetAdv97())
	EndIf	
EndIf
// Tratamento para evitar problemas de performance,
// tinha casos que o RefeshRate estava muito pequeno (ex: 1 )   
nRefrRate := Val(GetPvProfString("ONSTART","RefreshRate","",GetAdv97()))

If nRefrRate > 0 .AND. ( nRefrRate < 40 .OR. nRefrRate > 240 ) 
	WritePProString("ONSTART","REFRESHRATE","40",GetAdv97())
EndIf

Return 
