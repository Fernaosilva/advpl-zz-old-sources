#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STPOS.CH" 
#INCLUDE "STWCustomerSelection.CH"


//-------------------------------------------------------------------
/*/ {Protheus.doc} STWCustomerSelection
WorkFlow responsavel pela selecao de clientes.
@param   cKey			- Chave para busca no Back-Office
@author  Varejo 
@version P11.8
@since   26/09/2012
@return  oModelCliente - Retorna model do cliente  
/*/
//-------------------------------------------------------------------
Function STWCustomerSelection(cKey)

Local lOffline 		:= .T. 							// Por questoes tecnicas, a busca pelo cliente sera feita apenas offline, porem a busca online ja esta implementada
Local aDadosCli 		:= {} 								// Array de dados do cliente
Local aParam 			:= {}  							// Array de parametros
Local cCliente 		:= "" 								// Cliente 
Local cLojaCli 		:= "" 								// Loja do cliente
Local cCliPad		:= SuperGetMv("MV_CLIPAD") 		// Cliente padrao
Local cLojaPad		:= SuperGetMV("MV_LOJAPAD") 	// Loja padrao
Local oModelCliente 	:= Nil 							// Model de cliente
Local uResult			:= Nil 							// Resultado generico
Local lSelNcc			:= ExistBlock("STSelNcc")		//Existe ponto de entrada para selecao da NCC?	
Local aSelNcc			:= {}								//Recebe o retorno do ponto de entrada STSelNcc
Local lFirst			:= .F. //Integra com First?
Local cIntegration	:= "DEFAULT" //Tipo de Integração

Default cKey 		:= ""

ParamType 0 var  cKey 			As Character	Default ""	


If Findfunction("STFCfgIntegration")	
	cIntegration := STFCfgIntegration()
Endif

lFirst := cIntegration == "FIRST"			

If !lOffline // Busca na retaguarda
	While .T. 		
		//  Trecho para recebimento do model do cliente
		aParam := {xFilial("SA1")+cKey,lOffline}		
		
		// Tratamento do erro de conexao
		If !STBRemoteExecute("STDCustomerData", aParam,,, @uResult)			
			//TO DO: STFMessage(ProcName(), "STOP", oServer:cStatusDescription)
			STFMessage(ProcName(), "ALERT", STR0001 ) //"Por falta de comunicação com o Back-Office, será selecionado o cliente padrão."
			// Como houve falha na conexao, sera selecionado o cliente padrao e sera iniciado o processo offline.
			cKey 			:= cCliPad+cLojaPad
			lOffline 		:= .T.
			//Esse Exit sai do processo Online, iniciando logo em seguida o processo offline,
			//onde sera setado na cesta os dados do cliente padrao.			
			Exit 
		Else 
			oModelCliente := STDFilCliData(uResult)							
			uResult := Nil				
		EndIf
				
		//TO DO: RECEBER OS DADOS DO CLIENTE DA RETAGUARDA E ATUALIZAR AS INFORMACOES NO PDV.
		cCliente := oModelCliente:GetValue("SA1MASTER","A1_COD")
		cLojaCli := oModelCliente:GetValue("SA1MASTER","A1_LOJA")
		
		Exit	
	End	
EndIf

If lOffline  
	//  Atribuicao do model do cliente à variavel de Retorno.
	oModelCliente := STDCustomerData(xFilial("SA1")+cKey,lOffline)
	cCliente := oModelCliente:GetValue("SA1MASTER","A1_COD")
	cLojaCli := oModelCliente:GetValue("SA1MASTER","A1_LOJA")
EndIf

If Empty(cCliente) .AND. Empty(cLojaCli) .AND. !Empty(cKey) 
	cCliente := SubStr(cKey,1,Len(CriaVar("A1_COD")))
	cLojaCli := SubStr(cKey,Len(CriaVar("A1_COD")) + 1,Len(CriaVar("A1_LOJA")))
EndIf


If Substr(SuperGetMV("MV_USACRED"),2,1) == "S" .AND. (AllTrim(cCliente)+AllTrim(cLojaCli)) <> (AllTrim(cCliPad)+AllTrim(cLojaPad))
	/*   
	  Trecho para recebimento do model das NCCs do cliente
	*/				
	aParam := {cCliente,cLojaCli}	
	If lSelNcc
		aSelNcc := ExecBlock("STSelNcc",.F.,.F.,aParam)
		If Len(aSelNcc) > 0
			STDSetNCCs("1",aSelNcc)
			aSelNcc := {}
		EndIf
	Else	
		If !lFirst		
			If !STBRemoteExecute("STDFindNCCModel", aParam,,, @uResult)			
				// Tratamento do erro de conexao
				STFMessage(ProcName(), "ALERT", STR0002 )  //"Por falta de comunicação com o Back-Office, as NCCs do cliente não serão carregadas."		
				STFShowMessage(ProcName())		
			Else
				STDSetNCCs("1",uResult)
				uResult := Nil
			EndIf
		EndIf
	EndIf	
EndIf

Return oModelCliente


//-------------------------------------------------------------------
/*/{Protheus.doc} STWCustSearch
WorkFlow responsavel pela busca e selecao de clientes.
@param   cKey		- Chave para busca no Back-Office
@param   nKeyType - Identifica se a busca sera feita considerando 
@param   aFieldsDetail - array de detalhes dos campos
@author  Varejo 
@version P11.8
@since   26/09/2012
@return  aDadosCli:
			aRet[1] - Retorna True se algum cliente foi selecionado e False caso nenhum seja selecionado;
			aRet[2] - Model do Cliente.;
			aRet[3] - Model da NCC.
/*/
//-------------------------------------------------------------------

Function STWCustSearch( cKey , nKeyType , aFieldsDetail )

Local lOffline        	:= .T. 						// Por questoes tecnicas, a busca pelo cliente sera feita apenas offline, porem a busca online ja esta implementada
Local aDadosCli       	:= {} 							// Array de dados do cliente
Local aParam          	:= {} 							// Array de parametros
Local cCliPad         	:= SuperGetMv("MV_CLIPAD")	// Cliente padrao
Local cLojaPad        	:= SuperGetMV("MV_LOJAPAD")	// Loja padrao
Local uResult         	:= Nil							// Resultado generico

DEFAULT cKey          	:= ""
DEFAULT nKeyType      	:= 0
DEFAULT aFieldsDetail 	:= {}

ParamType 0 var  cKey 			As Character	Default ""				
ParamType 1 var  nKeyType		As Numeric		Default 0
ParamType 2 var  aFieldsDetail	As Array		Default {}

cKey := AllTrim(cKey)

If !lOffline .AND. nKeyType == 2 // TO DO:	nKeyType = 2 indica que a busca sera feita pelo codigo
	
	/* 
		Caso a pesquisa seja Online e a pesquisa seja feita pelo codigo, verifico na base local se o cliente
		digitado eh o cliente padrao.
	*/

	lOffline := STBValidCliPad(cKey) 
	
EndIf


If !lOffline
	
	// ------------------------------------------ 
	// Busca de Clientes via STBRemoteExecute
	// ------------------------------------------  
	aParam 	:= {cKey,nKeyType,aFieldsDetail,lOffline}
	
	If !STBRemoteExecute("STDSearchCostumer", aParam,,, @uResult)
	
		// Tratamento do erro de conexao
		STFMessage(ProcName(), "ALERT", STR0001 )  //"Por falta de comunicação com o Back-Office, será selecionado o cliente padrão."
		
		// Como houve falha na conexao, sera selecionado o cliente padrao.
		cKey := cCliPad+cLojaPad
		nKeyType := 2
		lOffline := .T.

	Else
		aDadosCli := uResult
		uResult := Nil
	EndIf 
EndIf

If lOffline
	// Busco os dados do cliente com base nas informacoes digitadas pelo usuario.	
	aDadosCli := STDSearchCostumer(cKey,nKeyType,aFieldsDetail,lOffline)
EndIf

Return aDadosCli


//-------------------------------------------------------------------
/*{Protheus.doc} STBValidCliPad
Funcao que verifica se o cliente digitado pelo usuario eh o cliente padrao. Caso seja, seta lSearchOffline para True, 
a fim de forcar todo o processo de selecao de clientes para ocorrer em ambiente local.
@param   cKey			- Chave para busca no Back-Office
@author  Varejo 
@version P11.8
@since   26/09/2012
@return  lRet 			- Retorna True caso o cliente digitado seja o cliente padrao, o que forca a pesquisa em ambiente local.
*/
//-------------------------------------------------------------------

Function STBValidCliPad( cKey )

Local cCliPad			:= SuperGetMv( "MV_CLIPAD" )		//Cliente Padrao
Local cLojaPad		:= SuperGetMV( "MV_LOJAPAD")		//Loja Padrao do cliente
Local lRet			:= .F.									//Retorno

Default cKey      := ""

ParamType 0 var  cKey 			As Character	Default ""				

If (cKey == cCliPad+cLojaPad)
	lRet := .T.
EndIf

Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc} STWValCustomer
Função para validação do cliente selecionado.

@param   oGetList - Objeto de tela com posição selecionada
         aRecno - Array de recnos da tabela SA1
@author  Varejo 
@version P11.8
@since   21/07/2015
@return  lRet - Retorna True caso o cliente esteja ok, e false caso ha problema com o cliente selecionado
*/
//-------------------------------------------------------------------
Function STWValCustomer(oGetList,aRecno)
Local lRet			:= .T.
Local nPos			:= 0
Local lStValidCli	:= ExistBlock("STValidCli")

If lStValidCli .And. Len(aRecno) > 0
	If (nPos := oGetList:GetPos()) > 0
		SA1->(DbGoTo(aRecno[nPos]))
		lRet := ExecBlock("STValidCli",.F.,.F.,{SA1->A1_COD,SA1->A1_LOJA})
		aRecno[nPos] := SA1->(Recno())
	EndIf
EndIf

Return lRet
