#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH" 
#INCLUDE "WSPROMO.CH" 

WsStruct StPromo
	WsData ID_BRANCH		As String			
	WsData ID_PROMO	        As String
	WsData DESC_PROMO	    As String
	WsData RETAIL_STORE	    As String	Optional
	WsData DT_INITIAL	    As Date		Optional
	WsData DT_FINAL		    As Date		Optional
EndWsStruct

WsStruct StRPromo
	WsData ID_PROMO	   		As String			
	WsData ID_OPERATION   	As Float
	WsData MESSAGE	    	As String
EndWsStruct

//-------------------------------------------------------------------
/*{Protheus.doc} WSPROMO
WebService de integracao do Cabecalho Promo

@author  Carlos.Gorgulho
@since 02/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
WsService WSPROMO Description STR0001	//"Integracao Protheus x Pos - Cab. Promo"

	WsData PROMO					As StPromo
	WsData RET_PROMO				As StRPromo

	WsMethod NewPromo	 		Description STR0002			//"Inclusao do cabecalho do Promo no Protheus."

EndWsService

//--------------------------------------------------------
/*{Protheus.doc} NewPromo
Inclusao do cabecalho do Promo no Protheus

@param   PROMO		Estrutura com os dados de entrada		

@return  .T.		Informa que executou corretamente o metodo

@author  Carlos.Gorgulho
@since   11/03/2014
@version P11.8

*/
//--------------------------------------------------------
WsMethod NewPromo WsReceive PROMO WsSend RET_PROMO WsService WSPROMO

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aPromo 		:= {}				// Array com os dados da sangria
Local cMsgErro		:= ""				// Mensagem caso ocorra erro
Local cXML			:= ""				// String XML da integracao
Local cWSName 		:= ""				// Nome do WS
Local cMetodo  		:= ""		 		// Nome do metodo executado
Local cChaveMEY		:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda		:= ""				// Loja 
Local lOk			:= .T.				// Informa que o processamento esta OK

cWSName	:= Pad("WSPROMO", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("NEWPROMO", TamSX3( "MDY_ECMETO")[1] )
                         
ConOut("[WSPROMO] - " + STR0003 + AllTrim(cMetodo))		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPromo :={ 	PROMO:ID_BRANCH		,;		// Filial
			PROMO:ID_PROMO      ,;		// Cod. do Promo
			PROMO:DESC_PROMO    ,;		// Desc. Promo
			PROMO:RETAIL_STORE  }		// Loja do Promo
			
ConOut("[WSPROMO] - " + STR0004)		//"Realizando validacao..." 

lOk := LjVldProm(aPromo, @cMsgErro) 

If lOk
   
	ConOut("[WSPROMO] - " + STR0005)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(PROMO,"PROMO")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave especifica do promo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveMEY := AllTrim(PROMO:ID_PROMO)
	
	cTienda := AllTrim(PROMO:ID_BRANCH)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria para posterior processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSPROMO] - " + STR0006)		//"Gravando o cab. do promo na tabela intermediaria..."
   
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgErro,cChaveMEY,cTienda)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera log de erro na tabela MEZ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgErro)
	lOK := .F.
	ConOut("[WSPROMO] - " + cMsgErro + ".")
	LJ741LgEr(.F., cWSName, cMetodo, "", cMsgErro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_PROMO:ID_PROMO	   	:= aPromo[2]
RET_PROMO:ID_OPERATION  := Iif(lOk,1,2)
RET_PROMO:MESSAGE	    := cMsgErro

ConOut("[WSPROMO] - " + STR0007 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T. 

//--------------------------------------------------------
/*{Protheus.doc} LjVldProm
Valida os dados do cab. do promo

@param   aPromo		Array com os dados do promo
@param   cMsgErro	Mensagem caso ocorra erro

@return  lRet		Informa se foi validado

@author  Carlos.Gorgulho
@since   01/04/2014
@version P11.8

*/
//--------------------------------------------------------
Static Function LjVldProm(aPromo, cMsgErro)

Local aArea		:= GetArea() 	// Armazena ultima area utilizada
Local lRet		:= .T.			// Variavel de retorno

Default aPromo	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as validacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Sequence

	If Len(aPromo) > 0
	
		//Valida caixa origem
		If ExistCpo("MEI", aPromo[2])
		 	cMsgErro := STR0008			//"Cod. do promo existente no Protheus."
			Break	
		EndIf
		
	EndIf

Recover

	lRet := .F.	

End Sequence

RestArea(aArea)

Return lRet