#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH" 
#INCLUDE "WSINFORMATIONZ.CH" 

WsStruct StRedZ
	WsData ID_BRANCH			As String	
	WsData DT_MOVEMENT         As Date		
	WsData NUM_REPORT          As String	
	WsData PDV_NUMBER          As String	
	WsData PDV_SERIES          As String	
	WsData NUM_INFORMATIONZ    As String	
	WsData INITIAL_TOT         As Float	Optional
	WsData FINAL_TOT           As Float	Optional
	WsData INIT_NUM_FISCAL     As Float	Optional
	WsData FINAL_NUM_FISCAL    As Float	Optional
	WsData CANC_VL             As Float	Optional
	WsData ACCNT_VL            As Float	Optional
	WsData TAX_SUBST           As Float	Optional
	WsData DISCOUNTS           As Float	Optional
	WsData EXEMPT              As Float	Optional
	WsData NOT_TAXED           As Float	Optional
	WsData REMARKS             As String	Optional
	WsData DT_INFORMATIONZ     As Date		
	WsData HR_INFORMATIONZ     As String	
	WsData LASTBC              As String	Optional
	WsData LASTA               As String	Optional
	WsData VALUE_DOC           As Float	Optional
	WsData VALUE_VAT           As Float	Optional
	WsData VALUE_INT           As Float	Optional
	WsData VALUE_PERC          As Float	Optional
	WsData NCC_BC              As String	Optional
	WsData NCC_A               As String	Optional
	WsData NCC_VALUE           As Float	Optional
	WsData IVA_NCC             As Float	Optional
	WsData IINT_NCC            As Float	Optional
	WsData PERC_NCC            As Float	Optional
	WsData LAST_REMIT          As String	Optional
	WsData OPER_ORDER_COUNT		As String	Optional
	WsData OTHER_REC			As Float	Optional
	WsData ISS_BASE				As Float	Optional
	WsData	RESTART_TRANSAC		As String	Optional
	WsData ID_WORKSTATION		AS String 
EndWsStruct

WsStruct StRRedZ
	WsData NUM_INFORMATION	As String			
	WsData ID_OPERATION   	As Float
	WsData MESSAGE	    	As String
EndWsStruct

//-------------------------------------------------------------------
/*{Protheus.doc} WSINFORMATIONZ
WebService de integracao da reducao Z

@author  Carlos.Gorgulho
@since 03/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
WsService WSINFORMATIONZ Description STR0001	//"Integracao Protheus x Pos - Redução Z"

	WsData INFORMATIONZ				As StRedZ
	WsData RET_INFOZ				As StRRedZ

	WsMethod NewInformation 		Description STR0002			//"Envio da Redução Z para o Protheus."

EndWsService

//--------------------------------------------------------
/*{Protheus.doc} NewInformation
Envio da Reducao Z para o Protheus

@param   INFORMATIONZ	Estrutura com os dados de entrada		

@return  .T.		Informa que executou corretamente o metodo

@author  Carlos.Gorgulho
@since   11/03/2014
@version P11.8

*/
//--------------------------------------------------------
WsMethod NewInformation WsReceive INFORMATIONZ WsSend RET_INFOZ WsService WSINFORMATIONZ

Local aArea			:= GetArea()	   			// Armazena ultima area utilizada
Local aReducZ 		:= {}			  			// Array com os dados da sangria
Local cMsgErro		:= ""			  			// Mensagem caso ocorra erro
Local cXML			:= ""			  			// String XML da integracao
Local cWSName 		:= ""			  			// Nome do WS
Local cMetodo  		:= ""		 	   			// Nome do metodo executado
Local cChaveMEY		:= ""			  			// Chave para gravacao da tab. intermediaria
Local cTienda		:= ""						// Loja 
Local lOk			:= .T.			 			// Informa que o processamento esta OK
Local nTamFil		:= TamSX3( "FI_FILIAL")[1]	// Tamanho do campo filial

cWSName	:= Pad("WSINFORMATIONZ", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("NEWINFORMATION", TamSX3( "MDY_ECMETO")[1] )
                         
ConOut("[WSINFORMATIONZ] - " + STR0003 + AllTrim(cMetodo))		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento na filial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(INFORMATIONZ:ID_BRANCH)
	INFORMATIONZ:ID_BRANCH := Space(nTamFil)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReducZ := { 	INFORMATIONZ:ID_BRANCH			,;		// Filial	
				INFORMATIONZ:DT_MOVEMENT       	,;		// Data Movto.	
				INFORMATIONZ:NUM_REPORT        	,;		// Numero	
				INFORMATIONZ:PDV_NUMBER         ,;		// Numero PDV	
				INFORMATIONZ:ID_WORKSTATION    	,;		// Numero da Estacao
				INFORMATIONZ:PDV_SERIES         ,;		// N. Serie PDV	
				INFORMATIONZ:NUM_INFORMATIONZ   ,;		// Redução Z	
				INFORMATIONZ:INITIAL_TOT       	,;		// G.T. Inicial	
				INFORMATIONZ:FINAL_TOT          ,;		// G.T. Final	
				INFORMATIONZ:INIT_NUM_FISCAL    ,;		// Num.DF Inici	
				INFORMATIONZ:FINAL_NUM_FISCAL   ,;		// Num.DF Final	
				INFORMATIONZ:CANC_VL            ,;		// Vlr.Cancelam	
				INFORMATIONZ:ACCNT_VL           ,;		// Vlr.Contabil	
				INFORMATIONZ:TAX_SUBST          ,;		// Subst. Tribu	
				INFORMATIONZ:DISCOUNTS          ,;		// Descontos	
				INFORMATIONZ:EXEMPT             ,;		// Isento	
				INFORMATIONZ:NOT_TAXED          ,;		// Nao Tributado	
				INFORMATIONZ:REMARKS            ,;		// Observações	
				INFORMATIONZ:DT_INFORMATIONZ    ,;		// Dt. Redução	
				INFORMATIONZ:HR_INFORMATIONZ    ,;		// Hr. Redução	
				INFORMATIONZ:LASTBC             ,;		// Ult. Doc. B/C	
				INFORMATIONZ:LASTA              ,;		// Ult. Doc. A	
				INFORMATIONZ:VALUE_DOC          ,;		// Val. Doc. Fis.	
				INFORMATIONZ:VALUE_VAT          ,;		// Val. IVA Fis.	
				INFORMATIONZ:VALUE_INT          ,;		// Val IInt. Fis.	
				INFORMATIONZ:VALUE_PERC         ,;		// Val Perc. Fis.	
				INFORMATIONZ:NCC_BC             ,;		// Ult. NCC B/C	
				INFORMATIONZ:NCC_A              ,;		// Ult. NCC A	
				INFORMATIONZ:NCC_VALUE          ,;		// Valor NCC	
				INFORMATIONZ:IVA_NCC            ,;		// Val IVA NCC	
				INFORMATIONZ:IINT_NCC           ,;		// Val IINT NCC	
				INFORMATIONZ:PERC_NCC           ,;		// Val Perc. NCC	
				INFORMATIONZ:LAST_REMIT         ,;		// Ult. Remito
				INFORMATIONZ:OPER_ORDER_COUNT	,;		// COO
				INFORMATIONZ:OTHER_REC 			,;		// Outros Recebimentos
				INFORMATIONZ:ISS_BASE			,;		// Base ISS
				INFORMATIONZ:RESTART_TRANSAC	 }		// Contador Reinicio Operacao
			
ConOut("[WSINFORMATIONZ] - " + STR0004)		//"Realizando validacao..." 

lOk := LjVldRedZ(aReducZ, @cMsgErro) 

If lOk
   
	ConOut("[WSINFORMATIONZ] - " + STR0005)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(INFORMATIONZ,"INFORMATIONZ")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave especifica da reducao Z  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveMEY := AllTrim(aReducZ[4]) + AllTrim(aReducZ[6])

	cTienda	:= AllTrim(aReducZ[1])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria para posterior processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSINFORMATIONZ] - " + STR0006)		//"Gravando o cab. do promo na tabela intermediaria..."
   
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgErro,cChaveMEY,cTienda)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera log de erro na tabela MEZ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgErro)
	lOK := .F.
	ConOut("[WSINFORMATIONZ] - " + cMsgErro + ".")
	LJ741LgEr(.F., cWSName, cMetodo, "", cMsgErro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_INFOZ:NUM_INFORMATION  	:= aReducZ[6]
RET_INFOZ:ID_OPERATION  	:= Iif(lOk,1,2)
RET_INFOZ:MESSAGE	    	:= cMsgErro

ConOut("[WSINFORMATIONZ] - " + STR0007 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.


//--------------------------------------------------------
/*{Protheus.doc} LjVldRedZ
Valida os dados da reducao Z

@param   aReducZ	Array com os dados do promo
@param   cMsgErro	Mensagem caso ocorra erro

@return  lRet		Informa se foi validado

@author  Carlos.Gorgulho
@since   01/04/2014
@version P11.8

*/
//--------------------------------------------------------
Static Function LjVldRedZ(aReducZ,cMsgErro)

Local aArea	   		:= GetArea() 	// Armazena ultima area utilizada
Local lRet	  		:= .T.			// Variavel de retorno
Local cFilSLG		:= ""			// Filial da tabela SLG

Default aReducZ		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as validacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Sequence

	If Len(aReducZ) > 0
		
		//Tratamento na filial
		cFilSLG := LJ755Fil(aReducZ[1],"SLG")
	
		//Valida o PDV
		dbSelectArea("SLG")
		SLG->( dbSetOrder(1) )
		If !( SLG->(dbSeek( cFilSLG + aReducZ[5]) )  )
			cMsgErro :=STR0008			//"Estacao/PDV nao encontado"
			Break	
		EndIf
		
	EndIf

Recover

	lRet := .F.	

End Sequence

RestArea(aArea)

Return lRet