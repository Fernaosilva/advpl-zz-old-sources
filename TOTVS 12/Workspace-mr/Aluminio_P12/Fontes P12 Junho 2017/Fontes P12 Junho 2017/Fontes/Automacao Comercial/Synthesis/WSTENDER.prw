#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "WSTENDER.CH"

WsStruct StTender
	WsData ID_BRANCH		As String
	WsData CASH_ORIGIN	   	As String
	WsData CASH_WHITHER    As String
	WsData VL_CASH         	As Float	Optional
	WsData VL_CHECKS	   	As Float	Optional
	WsData VL_CARD         	As Float	Optional
	WsData VL_DEBIT	        As Float	Optional
	WsData VL_FINANCED	    As Float	Optional
	WsData VL_CONVENTIO    	As Float	Optional
	WsData VL_VOUCHERS	    As Float	Optional
	WsData VL_OTHER	        As Float	Optional
	WsData VL_MOVIMENT	    As Float	
	WsData DT_MOVIMENT	    As Date		
	WsData PREFIX          As String	Optional
	WsData OPERATOR	        As String	Optional
EndWsStruct 
                       	
WsStruct SetRetTd
	WsData DT_MOVIMENT		As Date
	WsData VL_MOVIMENT		As Float
	WsData ID_OPERATION		As Float
	WsData MESSAGE			As String
EndWsStruct


//-------------------------------------------------------------------
/*{Protheus.doc} WSTENDER
WebService para integracao de Entrada de Troco e Sangria

@author  Carlos.Gorgulho
@since 01/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
WsService WSTENDER Description STR0001	//"Integracao Protheus x Pos - Entrada de Troco e Sangria"

	WsData PICKUP				As StTender
	WsData LOAN					As StTender
	WsData RET_PICKUP			As SetRetTd
	WsData RET_LOAN				As SetRetTd

	WsMethod TenderPickup 		Description STR0002			//"Envio da sangria realizada nos caixas"
	WsMethod TenderLoan		Description STR0003			//"Envio da entrada de troco nos caixas"

EndWsService

//--------------------------------------------------------
/*{Protheus.doc} TenderPickup
Envio da sangria realizada nos caixas

@param   PICKUP		Estrutura com os dados de entrada		

@return  .T.		Informa que executou corretamente o metodo

@author  Carlos.Gorgulho
@since   01/04/2014
@version P11.8

*/
//--------------------------------------------------------
WsMethod TenderPickup WsReceive PICKUP WsSend RET_PICKUP WsService WSTENDER

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aSang	 		:= {}				// Array com os dados da sangria
Local cMsgErro		:= ""				// Mensagem caso ocorra erro
Local cXML			:= ""				// String XML da integracao
Local cWSName 		:= ""				// Nome do WS
Local cMetodo  		:= ""		 		// Nome do metodo executado
Local cChaveMEY		:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda		:= ""				// Loja 
Local lOk			:= .T.				// Informa que o processamento esta OK

cWSName	:= Pad("WSTENDER", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("TENDERPICKUP", TamSX3( "MDY_ECMETO")[1] )
                         
ConOut("[WSTENDER] - " + STR0004 + AllTrim(cMetodo))		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSang := {	PICKUP:ID_BRANCH	,;		// Filial
			PICKUP:CASH_ORIGIN	,;   	// Caixa Origem
			PICKUP:CASH_WHITHER ,;   	// Caixa Destino
			PICKUP:VL_CASH      ,;   	// Valor em dinheiro
			PICKUP:VL_CHECKS	,;   	// Valor em cheque
			PICKUP:VL_CARD      ,;   	// Valor em cartao
			PICKUP:VL_DEBIT	    ,;   	// Valor em debitos
			PICKUP:VL_FINANCED	,;   	// Valor financiado
			PICKUP:VL_CONVENTIO ,;   	// Valor em convenios
			PICKUP:VL_VOUCHERS	,;   	// Valor em vales
			PICKUP:VL_OTHER	    ,;   	// Outros valores
			PICKUP:VL_MOVIMENT	,;   	// Valor do movimento
			PICKUP:DT_MOVIMENT	,;   	// Data do Movimento
			PICKUP:PREFIX       ,;   	// Prefixo
			PICKUP:OPERATOR	    }		// Operador
			
ConOut("[WSTENDER] - " + STR0005)		//"Realizando validacao..." 

lOk := LjVldMov(aSang, @cMsgErro) 

If lOk
   
	ConOut("[WSTENDER] - " + STR0008)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(PICKUP,"PICKUP")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave especifica da sangria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveMEY := AllTrim(DtoS(aSang[13])) + AllTrim(aSang[2]) + AllTrim(aSang[3]) + AllTrim(CValToChar(aSang[12]))
	
	cTienda := AllTrim(aSang[1]) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria para posterior processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSTENDER] - " + STR0012)		//"Gravando a sangria na tabela intermediaria..."
   
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgErro,cChaveMEY,cTienda) 
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera log de erro na tabela MEZ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgErro)
	lOK := .F.
	ConOut("[WSTENDER] - " + cMsgErro + ".")
	LJ741LgEr(.F., cWSName, cMetodo, "", cMsgErro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_PICKUP:DT_MOVIMENT 	:= aSang[13]
RET_PICKUP:VL_MOVIMENT	:= aSang[12]
RET_PICKUP:ID_OPERATION	:= Iif(lOk,1,2)
RET_PICKUP:MESSAGE		:= cMsgErro

ConOut("[WSTENDER] - " + STR0010 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.

//--------------------------------------------------------
/*{Protheus.doc} LjVldMov
Valida os dados da movimentacao

@param   aMovim		Array com os dados da movimentacao
@param   cMsgErro	Mensagem caso ocorra erro

@return  lRet		Informa se foi validado

@author  Carlos.Gorgulho
@since   01/04/2014
@version P11.8

*/
//--------------------------------------------------------
Static Function LjVldMov(aMovim, cMsgErro)

Local aArea		:= GetArea() 	// Armazena ultima area utilizada
Local lRet		:= .T.			// Variavel de retorno

Default aMovim	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as validacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Sequence

	If Len(aMovim) > 0
	
		//Valida caixa origem
		If !ExistCpo("SA6", aMovim[2])
		 	cMsgErro := STR0006			//"Caixa origem não cadastrado."
			Break	
		EndIf

		//Valida caixa destino
		If !ExistCpo("SA6", aMovim[3])
		 	cMsgErro := STR0007			//"Caixa destino não cadastrado."
			Break	
		EndIf
		
		//Verifica se pelo menos uma forma de pagamento contem valor
		If 	Empty(aMovim[4]) .AND. Empty(aMovim[5]) .AND. Empty(aMovim[6]) .AND. Empty(aMovim[7]) .AND. ;
			Empty(aMovim[8]) .AND. Empty(aMovim[9]) .AND. Empty(aMovim[10]) .AND. Empty(aMovim[11])

		 	cMsgErro := STR0011			//"Moeda (dinheiro, cheque, cartao...) nao informada."
			Break	

		EndIf
		
		
	EndIf

Recover

	lRet := .F.	

End Sequence

RestArea(aArea)

Return lRet
                    

//--------------------------------------------------------
/*{Protheus.doc} TenderLoan
Envio da entrada de troco nos caixas

@param   LOAN		Estrutura com os dados de entrada		

@return  .T.		Informa que executou corretamente o metodo

@author  Carlos.Gorgulho
@since   01/04/2014
@version P11.8

*/
//--------------------------------------------------------
WsMethod TenderLoan WsReceive LOAN WsSend RET_LOAN WsService WSTENDER

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aEntTrc 		:= {}				// Array com os dados da entrada de troco
Local cMsgErro		:= ""				// Mensagem caso ocorra erro
Local cXML			:= ""				// String XML da integracao
Local cWSName 		:= ""				// Nome do WS
Local cMetodo  		:= ""		 		// Nome do metodo executado
Local cChaveMEY		:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda		:= ""				// Loja 
Local lOk			:= .T.				// Informa que o processamento esta OK

cWSName	:= Pad("WSTENDER", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("TENDERLOAN", TamSX3( "MDY_ECMETO")[1] )
                         
ConOut("[WSTENDER] - " + STR0004 + AllTrim(cMetodo))		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEntTrc := {	LOAN:ID_BRANCH	,;		// Filial
			LOAN:CASH_ORIGIN	,;   	// Caixa Origem
			LOAN:CASH_WHITHER 	,;   	// Caixa Destino
			LOAN:VL_CASH      	,;   	// Valor em dinheiro
			LOAN:VL_CHECKS 		,;   	// Valor em cheque
			LOAN:VL_CARD      	,;   	// Valor em cartao
			LOAN:VL_DEBIT	    ,;   	// Valor em debitos
			LOAN:VL_FINANCED	,;   	// Valor financiado
			LOAN:VL_CONVENTIO 	,;   	// Valor em convenios
			LOAN:VL_VOUCHERS	,;   	// Valor em vales
			LOAN:VL_OTHER	    ,;   	// Outros valores
			LOAN:VL_MOVIMENT	,;   	// Valor do movimento
			LOAN:DT_MOVIMENT	,;   	// Data do Movimento
			LOAN:PREFIX       	,;   	// Prefixo
			LOAN:OPERATOR	    }		// Operador
			
ConOut("[WSTENDER] - " + STR0005)		//"Realizando validacao..." 

lOk := LjVldMov(aEntTrc, @cMsgErro) 

If lOk
   
	ConOut("[WSTENDER] - " + STR0008)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(LOAN,"LOAN")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave especifica da entrada de troco ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveMEY := AllTrim(DtoS(aEntTrc[13])) + AllTrim(aEntTrc[2]) + AllTrim(aEntTrc[3]) + AllTrim(CValToChar(aEntTrc[12]))

	cTienda	:= AllTrim(aEntTrc[1])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria para posterior processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSTENDER] - " + STR0009)		//"Gravando a entrada de troco na tabela intermediaria..."
   
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgErro,cChaveMEY,cTienda)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera log de erro na tabela MEZ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgErro)
	lOK := .F.
	ConOut("[WSTENDER] - " + cMsgErro + ".")
	LJ741LgEr(.F., cWSName, cMetodo, "", cMsgErro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_LOAN:DT_MOVIMENT 	:= aEntTrc[13]
RET_LOAN:VL_MOVIMENT	:= aEntTrc[12]
RET_LOAN:ID_OPERATION	:= Iif(lOk,1,2)
RET_LOAN:MESSAGE		:= cMsgErro

ConOut("[WSTENDER] - " + STR0010 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.