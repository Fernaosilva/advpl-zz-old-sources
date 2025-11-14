#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "WSCASHAUDIT.CH"

WsStruct StAudit
	WsData ID_BRANCH		As String
	WsData ID_CASHIER      	As String	
	WsData DT_MOVEMENT     	As Date  
	WsData DT_CLOSE        	As Date
	WsData ID_STATION      	As String Optional
	WsData ECF_CODE        	As String Optional	
	WsData METHODS_PAYS		As Array Of PAY
EndWsStruct

WsStruct PAY
	WsData METHOD_PAYMENT  	As String
	WsData VALUE          	As Float
	WsData VALUE_EXHAUST   	As Float
	WsData BANK_BRANCH     	As String Optional
	WsData CURRENCY        	As String
	WsData VALUE_CALC      	As Float
	WsData ADMIN_FINAN     	As String Optional
	WsData SALES_AMOUNT    	As Float Optional	
EndWsStruct

WsStruct StRetAud
	WsData  DT_CLOSE		As Date
	WsData	ID_OPERATION	As Integer
	WsData 	MESSAGE			As String
EndWsStruct

//-------------------------------------------------------------------
/*{Protheus.doc} WSCASHAUDIT
WebService para integracao de Conferencia de Caixa

@author  Carlos.Gorgulho
@since 01/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
WsService WSCASHAUDIT Description STR0001	//"Integracao Protheus x Pos - Conferencia de Caixa"

	WsData AUDIT				As StAudit
	WsData RET_AUDIT			As StRetAud

	WsMethod NewAudit	 		Description STR0002			//"Envio da conferência de caixa para o Protheus."

EndWsService

//--------------------------------------------------------
/*{Protheus.doc} NewAudit
Envio da conferência de caixa para o Protheus

@param   AUDIT		Estrutura com os dados de entrada		

@return  .T.		Informa que executou corretamente o metodo

@author  Carlos.Gorgulho
@since   14/04/2014
@version P11.8

*/
//--------------------------------------------------------
WsMethod NewAudit WsReceive AUDIT WsSend RET_AUDIT WsService WSCASHAUDIT

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aAudit 		:= {}				// Array com os dados da conferencia
Local cMsgErro		:= ""				// Mensagem caso ocorra erro
Local cXML			:= ""				// String XML da integracao
Local cWSName 		:= ""				// Nome do WS
Local cMetodo  		:= ""		 		// Nome do metodo executado
Local cChaveMEY		:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda		:= ""				// Loja
Local lOk			:= .T.				// Informa que o processamento esta OK
Local nX			:= 0

cWSName	:= Pad("WSCASHAUDIT", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("NEWAUDIT", TamSX3( "MDY_ECMETO")[1] )
                         
ConOut("[WSCASHAUDIT] - " + STR0003 + AllTrim(cMetodo))		//"Execucao do metodo "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ValType(AUDIT:METHODS_PAYS) == "A"
	For nX:= 1 to Len(AUDIT:METHODS_PAYS)
		Aadd(aAudit,{AUDIT:ID_BRANCH		,;		// Filial  1
					AUDIT:ID_CASHIER        ,;		// Operador 2
					AUDIT:DT_CLOSE          ,;		// Data do Fechamento 3
					AUDIT:METHODS_PAYS[nX]:METHOD_PAYMENT    ,;		// Forma de Pagamento 4
					AUDIT:METHODS_PAYS[nX]:VALUE			 ,;		// Valor 5
					AUDIT:METHODS_PAYS[nX]:VALUE_EXHAUST     ,;		// Valor da Sangria 6
					AUDIT:METHODS_PAYS[nX]:BANK_BRANCH       ,;		// Agencia 7
					AUDIT:METHODS_PAYS[nX]:CURRENCY          ,;		// Moeda 8
					AUDIT:METHODS_PAYS[nX]:VALUE_CALC        ,;		// Valor Apurado 9
					AUDIT:DT_MOVEMENT       ,;		// Data do Movimento 10
					AUDIT:ID_STATION        ,;		// Cod. da Estacao 11
					AUDIT:ECF_CODE          ,;		// Cod. do ECF 12
					AUDIT:METHODS_PAYS[nX]:ADMIN_FINAN       ,;		// Adm. Financeira 13
					AUDIT:METHODS_PAYS[nX]:SALES_AMOUNT       }	)	// Qtde. da Venda  14

		lOk := LjVldAud(aAudit[nX], @cMsgErro) 
		If !lOk
			Exit
		EndIf
	Next nX
Else
	Aadd(aAudit,{AUDIT:ID_BRANCH		,;		// Filial 1
				AUDIT:ID_CASHIER        ,;		// Operador 2
				AUDIT:DT_CLOSE          ,;		// Data do Fechamento 3
				AUDIT:METHODS_PAYS:METHOD_PAYMENT    ,;		// Forma de Pagamento 4
				AUDIT:METHODS_PAYS:VALUE			 ,;		// Valor 5
				AUDIT:METHODS_PAYS:VALUE_EXHAUST     ,;		// Valor da Sangria 6
				AUDIT:METHODS_PAYS:BANK_BRANCH       ,;		// Agencia 7
				AUDIT:METHODS_PAYS:CURRENCY          ,;		// Moeda  8
				AUDIT:METHODS_PAYS:VALUE_CALC        ,;		// Valor Apurado 9
				AUDIT:DT_MOVEMENT       ,;		// Data do Movimento 10
				AUDIT:ID_STATION        ,;		// Cod. da Estacao  11
				AUDIT:ECF_CODE          ,;		// Cod. do ECF  12
				AUDIT:METHODS_PAYS:ADMIN_FINAN       ,;		// Adm. Financeira 13
				AUDIT:METHODS_PAYS:SALES_AMOUNT       }	)	// Qtde. da Venda  14

	lOk := LjVldAud(aAudit[1], @cMsgErro)
EndIf
									                                                    
ConOut("[WSCASHAUDIT] - " + STR0004)		//"Realizando validacao..." 

If lOk
   
	ConOut("[WSCASHAUDIT] - " + STR0005)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(AUDIT,"AUDIT")
	
	For nX := 1 to Len(aAudit)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta chave especifica da conferencia ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//A Tabela SLT - seus indices precisam de diferenciação e são pela forma, por isso gero vários registros na MEY por Forma de Pagto.
		//Chave (Indice 1)	- LT_FILIAL+LT_OPERADO+DTOS(LT_DTFECHA)+LT_FORMPG
		//Campos do XML		- AUDIT:ID_CASHIER + AUDIT:DT_CLOSE + AUDIT:METHOD_PAYMENT
		
		cChaveMEY := AllTrim(aAudit[nX][2]) + DtoS(aAudit[nX][3]) + AllTrim(aAudit[nX][4])
   		
   		cTienda	  := AllTrim(aAudit[nX][1])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava tabela intermediaria para posterior processamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ConOut("[WSCASHAUDIT] - " + STR0006)		//"Gravando a conferencia na tabela intermediaria..."
	   
		LJ741Inter(cWSName,cMetodo,cXML,@cMsgErro,cChaveMEY,cTienda) 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera log de erro na tabela MEZ ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If !Empty(cMsgErro)
			lOK := .F.
			ConOut("[WSCASHAUDIT] - " + cMsgErro + ".")
			LJ741LgEr(.F., cWSName, cMetodo, "", cMsgErro)
			
			//Monta estrutura de retorno
			RET_AUDIT:DT_CLOSE		:= aAudit[1][3]
			RET_AUDIT:ID_OPERATION	:= 2 //Iif(lOk,1,2)
			RET_AUDIT:MESSAGE		:= cMsgErro
			
			Exit
		EndIf		
	Next nX
EndIf

//Monta estrutura de retorno
//-Mesmo tendo várias formas e vários xmls, a data de fechamento é a mesma, portanto retorna só a primeira posição
RET_AUDIT:DT_CLOSE		:= aAudit[1][3]
RET_AUDIT:ID_OPERATION	:= Iif(lOk,1,2)
RET_AUDIT:MESSAGE		:= cMsgErro

ConOut("[WSCASHAUDIT] - " + STR0007 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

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
Static Function LjVldAud(aAudit, cMsgErro)

Local aArea		:= GetArea() 	// Armazena ultima area utilizada
Local lRet		:= .T.			// Variavel de retorno

Default aAudit	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as validacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Begin Sequence                        
	DbSelectArea("SAE")
	DbSetOrder(1)
		
	//Valida a forma de pagamento
	If !ExistCpo("SX5","24"+aAudit[4]).AND. SAE->(!DbSeek( xFilial("SAE") + aAudit[4]))
	 	cMsgErro := STR0009		//"Forma de pagamento nao cadastrada!"	
		Break	
	EndIf
   
Recover

	lRet := .F.	

End Sequence

RestArea(aArea)

Return lRet