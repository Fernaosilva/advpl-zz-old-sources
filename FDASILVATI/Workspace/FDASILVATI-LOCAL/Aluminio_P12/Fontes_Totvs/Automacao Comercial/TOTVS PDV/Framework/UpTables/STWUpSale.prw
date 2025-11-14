#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STWUPDATA.CH" 


//-------------------------------------------------------------------
/*/{Protheus.doc} STWUpSale
Efetua o envio apenas das vendas para a retaguarda
@author  Varejo
@since   30/05/2016
/*/
//-------------------------------------------------------------------
Function STWUpSale( cEmp , cFil , cPdv)

Local lPrepEnv		:= .F.						// Verifica se deve preparar o Ambiente
Local lConnect		:= .F.                		// Controle de conexao
Local lComCPDV		:= .F.						// Usa comunicacao com a Central de PDV 
Local lEncontrou	:= .F.

Default cEmp		:= ""							// Empresa para processamento
Default cFil		:= ""							// Filial para processamento
Default cPdv		:= "001"						// Conteudo do terceiro parametro (Parm3 do mp8srv.ini)

//Aguarda para evitar erro de __CInternet
Sleep(2000)

lPrepEnv := !Empty(cEmp) .AND. !Empty(cFil)

If lPrepEnv
	RPCSetType(3)
	// "FRT" > Liberacao de acesso PDV cTree para o modulo FrontLoja
	RpcSetEnv(cEmp,cFil,Nil,Nil,"FRT")
ElseIf Empty(cEmpAnt) .AND. Empty(cFilAnt) 
	Conout(STR0001) //"Não foram informados os parametros do processo no arquivo INI"	
EndIf

//Verifica se tem venda para subir (para nao conectar desnecessariamente)
STDSL1Create(@lEncontrou)
	
If lEncontrou
	lComCPDV		:= LjGetCPDV()[2]	// Usa comunicacao com a central 
	
	// ATENCAO : Cuidado para chamar funcoes atraves da funcao STBRemoteExecute, pois ela pode sobrecarregar o server, somente chamar se necessario
	ConOut(STR0005+STR0006) //"TOTVS PDV - Estabelecendo conexão com o HOST Superior"
	
	lConnect := FWHostPing() // Funcao disponibilizada pelo Frame para testar comunicacao (Jun/15)
	
	If !lConnect //Testa a comunicacao atraves da STFTestRemoteExecute caso a FWHostPing nao funcione no ambiente do cliente
		lConnect := STFTestRemoteExecute(lComCPDV)
	EndIf    
	
	If lConnect 
		LjGrvLog("STWUpSale", STR0005+" UPSALE "+STR0002)	////"TOTVS PDV - Conexao estabelecida com o Servidor"
		ConOut(STR0005+STR0002+Time())  //"TOTVS PDV - Conexao estabelecida com o Servidor"	  
	    
	    //Subir Vendas  
	   	STDSalesForUp(cPDV)            
	    
		ConOut(STR0005+" UPSALE "+STR0003+Time())  // TOTVS PDV - Conexao finalizada com o Servidor
		LjGrvLog("STWUpSale", STR0005+STR0003)      // TOTVS PDV - Conexao finalizada com o Servidor 
		
		lConnect := .F.  
	Else
		Conout(STR0004) //"Não foi possivel estabelecer comunicação. Verifique as configurações." 
		Sleep(1000)	
		LjGrvLog("STWUpSale", STR0004)      //"Não foi possivel estabelecer comunicação. Verifique as configurações." 
	EndIf

	FWCloseFunctionality() // Desconecta do Host Superior para liberar memoria alocada
Else
	ConOut("UPSALE "+Time()+" - Nenhuma Venda Encontrada")  // TOTVS PDV - Conexao finalizada com o Servidor
EndIf

If lPrepEnv
	RESET ENVIRONMENT
EndIf

Return Nil
