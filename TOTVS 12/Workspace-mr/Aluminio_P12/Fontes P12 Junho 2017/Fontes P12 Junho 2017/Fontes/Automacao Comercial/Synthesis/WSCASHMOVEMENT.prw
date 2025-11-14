#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "WSCASHMOVEMENT.CH"

WsStruct StOpCash
	WsData ID_BRANCH		As String
	WsData PDV_NUMBER       As String
	WsData ID_OPERATOR      As String
	WsData DT_OPEN          As Date
	WsData TIME_OPEN        As String
	WsData SERIES           As String		Optional
	WsData INITIAL_NUMBER   As String 		Optional
	WsData ID_STATION       As String
EndWsStruct 

WsStruct StClCash
	WsData ID_BRANCH		As String
	WsData PDV_NUMBER      As String
	WsData ID_OPERATOR     As String
	WsData DT_OPEN         	As Date
	WsData DT_CLOSE        As Date
	WsData TIME_CLOSE      As String
	WsData FINAL_NUMBER    As String		Optional
	WsData ID_STATION       As String
EndWsStruct 
                       	
WsStruct SetRetMv
	WsData PDV_NUMBER		As String
	WsData ID_OPERATOR    	As String
	WsData DT_MOVIMENT    	As Date
	WsData ID_OPERATION		As Float
	WsData MESSAGE			As String
EndWsStruct

//-------------------------------------------------------------------
/*{Protheus.doc} WSCASHMOVEMENT
WebService para integracao de Movimentos de Caixa (Abertura/Fechamento)

@author  Carlos.Gorgulho
@since 01/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
WsService WSCASHMOVEMENT Description STR0001	//"Integracao Protheus x Pos - Movimentos de Caixa"

	WsData OPENCASH				As StOpCash
	WsData CLOSECASH			As StClCash
	WsData RET_OPENCASH			As SetRetMv
	WsData RET_CLOSECASH		As SetRetMv

	WsMethod OpenCash	 		Description STR0002			//"Envio da abertura do caixa (login) para o Protheus."
	WsMethod CloseCash			Description STR0003			//"Envio do fechamento do caixa (logoff) para o Protheus."

EndWsService

//--------------------------------------------------------
/*{Protheus.doc} OpenCash
Envio da abertura do caixa (login) para o Protheus

@param   OPENCASH	Estrutura com os dados de entrada		

@return  .T.		Informa que executou corretamente o metodo

@author  Carlos.Gorgulho
@since   08/04/2014
@version P11.8

*/
//--------------------------------------------------------
WsMethod OpenCash WsReceive OPENCASH WsSend RET_OPENCASH WsService WSCASHMOVEMENT

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aOpCash 		:= {}				// Array com os dados da abertura de caixas
Local cMsgErro		:= ""				// Mensagem caso ocorra erro
Local cXML			:= ""				// String XML da integracao
Local cWSName 		:= ""				// Nome do WS
Local cMetodo  		:= ""		 		// Nome do metodo executado
Local cChaveMEY		:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda		:= ""			
Local lOk			:= .T.				// Informa que o processamento esta OK   

cWSName	:= Pad("WSCASHMOVEMENT", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("OPENCASH", TamSX3( "MDY_ECMETO")[1] )
                         
ConOut("[WSCASHMOVEMENT] - " + STR0004 + AllTrim(cMetodo))		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOpCash := {OPENCASH:ID_BRANCH		,;		// 1-Filial
			OPENCASH:PDV_NUMBER     ,;		// 2-PDV
			OPENCASH:ID_OPERATOR    ,;		// 3-Operador
			OPENCASH:DT_OPEN        ,;		// 4-Data de Abertura
			OPENCASH:TIME_OPEN      ,;		// 5-Hora de abertura
			OPENCASH:SERIES         ,;		// 6-Serie do PDV
			OPENCASH:INITIAL_NUMBER ,;		// 7-Numero inicial
			OPENCASH:ID_STATION     }		// 8-Cod. da Estacao
			
ConOut("[WSCASHMOVEMENT] - " + STR0005)		//"Realizando validacao..." 

lOk := LjVldMov(aOpCash,.T.,cWSName,@cMsgErro) 

If lOk
   
	ConOut("[WSCASHMOVEMENT] - " + STR0006)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(OPENCASH,"OPENCASH")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave especifica da abertura ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveMEY := AllTrim(aOpCash[2]) + AllTrim(aOpCash[3]) + DtoS(aOpCash[4]) + AllToChar(AllTrim(StrTran(aOpCash[5],":","")))
                                                                        
	cTienda := AllTrim(aOpCash[1]) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria para posterior processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSCASHMOVEMENT] - " + STR0007)		//"Gravando a abertura do caixa na tabela intermediaria..."
   
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgErro,cChaveMEY,cTienda) 
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera log de erro na tabela MEZ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgErro)
	lOK := .F.
	ConOut("[WSCASHMOVEMENT] - " + cMsgErro + ".")
	LJ741LgEr(.F., cWSName, cMetodo, "", cMsgErro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_OPENCASH:PDV_NUMBER		:= aOpCash[2]
RET_OPENCASH:ID_OPERATOR    := aOpCash[3]
RET_OPENCASH:DT_MOVIMENT    := aOpCash[4]
RET_OPENCASH:ID_OPERATION	:= Iif(lOk,1,2)
RET_OPENCASH:MESSAGE		:= cMsgErro

ConOut("[WSCASHMOVEMENT] - " + STR0008 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.

//--------------------------------------------------------
/*{Protheus.doc} LjVldMov
Valida os dados da movimentacao

@param   aMovim		Array com os dados da movimentacao
@param   lOpen		Informa se eh abertura de caixa
@param   cMsgErro	Mensagem caso ocorra erro

@return  lRet		Informa se foi validado

@author  Carlos.Gorgulho
@since   01/04/2014
@version P11.8

*/
//--------------------------------------------------------
Static Function LjVldMov(aMovim,lOpen,cWSName,cMsgErro) 

Local aArea		:= GetArea() 			// Armazena ultima area utilizada
Local aAreaMEY	:= MEY->( GetArea() )	// Armazena area MEY
Local cFilSLG	:= ""		  			// Filial da tabela SLG
Local cFilSLW	:= ""		  			// Filial da tabela SLW
Local lRet		:= .T.		  			// Variavel de retorno
Local lAchouLW	:= .F.		  			// Informa se encontrou a SLW
Local cPDV		:= ""		  			// Num. do PDV
Local cChave	:= ""					// Chave da tabela intermediaria
Local cOperad   := ""

Default aMovim	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as validacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Sequence

	If Len(aMovim) > 0
	
		//Tratamento na filial
		cFilSLG := LJ755Fil(aMovim[1],"SLG")
/*	
		//Valida Estacao/PDV
		dbSelectArea("SLG")
		SLG->( dbSetOrder(1) )
		If !( SLG->(dbSeek( cFilSLG + aMovim[8]) ) .AND. AllTrim(SLG->LG_PDV) == AllTrim(aMovim[2]) )
			cMsgErro := STR0009			//"Estacao/PDV nao encontado"
			Break	
		EndIf
*/		
		//Tratamento na filial
		cFilSLW := LJ755Fil(aMovim[1],"SLW")
		
//		cPDV 	:= Pad(aMovim[2],TamSX3( "LW_PDV")[1])
		cPDV 	:= Pad("",TamSX3( "LW_PDV")[1])		
		
		cOperad := Pad(aMovim[3],TamSX3( "LW_OPERADO")[1])		
	
		//Verifica se o caixa esta aberto/fechado
		dbSelectArea("SLW")
		SLW->( dbSetOrder(1) )	//LW_FILIAL+LW_PDV+LW_OPERADO+DTOS(LW_DTABERT)+LW_NUMMOV                                                                                                          
		If SLW->( dbSeek( cFilSLW + cPDV + cOperad + DtoS(aMovim[4]) ) )
			If Empty(SLW->LW_DTFECHA)
				lAchouLW := .T. 
		    EndIf
		EndIf
		//Verifica se existe abertura na intermediaria
		If !lOpen .AND. !lAchouLW
			cChave := cPDV + AllTrim(aMovim[3]) + DtoS(aMovim[4])
			dbSelectArea("MEY")
			MEY->( dbSetOrder(5) )		//MEY_FILIAL+MEY_STFLAG+MEY_ECWS+MEY_ECMETO+MEY_ECCCHV
			lAchouLW := MEY->( dbSeek( FWXFilial("MEY") + "A" + cWSName + Pad("OPENCASH", TamSX3( "MDY_ECMETO")[1] )  + cChave ) )
		EndIf			

/*
		If lOpen .AND. lAchouLW

			cMsgErro := STR0010			//"O caixa esta aberto."  

			Break			
		
		ElseIf ( !lOpen .AND. !lAchouLW) .OR. ( !lOpen .AND. lAchouLW .AND. !Empty(SLW->LW_DTFECHA) )

			cMsgErro := STR0011			//"O caixa esta fechado."
			Break			

		EndIf
		
*/		
	EndIf

Recover

	lRet := .F.	

End Sequence

RestArea(aAreaMEY)
RestArea(aArea)

Return lRet

//--------------------------------------------------------
/*{Protheus.doc} CloseCash
Envio do fechamento do caixa (logoff) para o Protheus

@param   CLOSECASH	Estrutura com os dados de entrada		

@return  .T.		Informa que executou corretamente o metodo

@author  Carlos.Gorgulho
@since   08/04/2014
@version P11.8

*/
//--------------------------------------------------------
WsMethod CloseCash WsReceive CLOSECASH WsSend RET_CLOSECASH WsService WSCASHMOVEMENT

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aClCash 		:= {}				// Array com os dados do fechamento de caixas
Local cMsgErro		:= ""				// Mensagem caso ocorra erro
Local cXML			:= ""				// String XML da integracao
Local cWSName 		:= ""				// Nome do WS
Local cMetodo  		:= ""		 		// Nome do metodo executado
Local cChaveMEY		:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda		:= ""			
Local lOk			:= .T.				// Informa que o processamento esta OK

cWSName	:= Pad("WSCASHMOVEMENT", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("CLOSECASH", TamSX3( "MDY_ECMETO")[1] )         
                         
ConOut("[WSCASHMOVEMENT] - " + STR0004 + AllTrim(cMetodo))		//"Execucao do metodo "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aClCash := {CLOSECASH:ID_BRANCH		,;		// 1-Filial
			CLOSECASH:PDV_NUMBER    ,;		// 2-Numero do PDV
			CLOSECASH:ID_OPERATOR   ,;		// 3-Operador
			CLOSECASH:DT_OPEN       ,;		// 4-Data da Abertura
			CLOSECASH:DT_CLOSE      ,;		// 5-Data de Fechamento
			CLOSECASH:TIME_CLOSE    ,;		// 6-Hora do fechamento
			CLOSECASH:FINAL_NUMBER  ,;		// 7-Num. Final
			CLOSECASH:ID_STATION     }		// 8-Cod. da Estacao

			
ConOut("[WSCASHMOVEMENT] - " + STR0005)		//"Realizando validacao..." 

lOk := LjVldMov(aClCash,.F.,cWSName,@cMsgErro) 

If lOk
   
	ConOut("[WSCASHMOVEMENT] - " + STR0006)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(CLOSECASH,"CLOSECASH")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave especifica do fechamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveMEY := AllTrim(aClCash[2]) + AllTrim(aClCash[3]) + DtoS(aClCash[5]) + AllToChar(AllTrim(StrTran(aClCash[6],":","")))

	cTienda := AllTrim(aClCash[1]) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria para posterior processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSCASHMOVEMENT] - " + STR0012)		//"Gravando o fechamento do caixa na tabela intermediaria..."
   
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgErro,cChaveMEY,cTienda) 
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera log de erro na tabela MEZ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMsgErro)
	lOK := .F.
	ConOut("[WSCASHMOVEMENT] - " + cMsgErro + ".")
	LJ741LgEr(.F., cWSName, cMetodo, "", cMsgErro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_CLOSECASH:PDV_NUMBER	 := aClCash[2]
RET_CLOSECASH:ID_OPERATOR    := aClCash[3]
RET_CLOSECASH:DT_MOVIMENT    := aClCash[5]
RET_CLOSECASH:ID_OPERATION	 := Iif(lOk,1,2)
RET_CLOSECASH:MESSAGE		 := cMsgErro

ConOut("[WSCASHMOVEMENT] - " + STR0008 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.