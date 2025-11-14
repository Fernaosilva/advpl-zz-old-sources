#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "LOJI070.CH"

Static cMarca		:= ""
Static cInterId	:= ""	//Codigo externo utilizada no De/Para
Static cIdMsg		:= "FINANCIALMANAGER"

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LOJI070

Funcao de integracao com o adapter EAI para recebimento do cadastro de
Administradora Financeira utilizando o conceito de mensagem unica.

@param		cXml          Variável com conteúdo XML para envio/recebimento.
@param		nTypeTrans    Tipo de transação. (Envio/Recebimento)
@param		cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)

@author		Vendas Cliente      
@version	P12
@since		06/10/2015
@return		lRet - (boolean)  Indica o resultado da execução da função
			cXmlRet - (caracter) Mensagem XML para envio
			Nome do Adapter EAI
@Obs		
/*/
//-------------------------------------------------------------------------------------------------
Function LOJI070(cXml, nTypeTrans, cTypeMsg)

Local cError	:= ""  //Erros no XML
Local cWarning	:= ""  //Avisos no XML
Local cVersao	:= ""  //Versao da Mensagem
Local cXmlRet	:= ""  //Mensagem de retorno da integracao
Local lRet		:= .T. //Retorno da integracao
Local oXmlLj070 := NIL

Default cXml     := ""

LjGrvLog("LOJI070", "ID_INICIO")

If !Empty(cXml)
	oXmlLj070 := xmlParser(cXml, "_", @cError, @cWarning) //Objeto XML
EndIf	 
//Validacoes de erro no XML
If Valtype(oXmlLj070) == "O" .And. Empty(cError) .And. Empty(cWarning)
	//Validacao de versao
	If XmlChildEx(oXmlLj070:_TOTVSMessage:_MessageInformation, "_VERSION") <> Nil .And.; 
		!Empty(oXmlLj070:_TOTVSMessage:_MessageInformation:_version:Text)
		
		cVersao := StrTokArr(oXmlLj070:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
		//Valida se versao implementada
		If cVersao $ "1|2"																													
			v1000(oXmlLj070, cTypeMsg, @lRet, @cXmlRet, nTypeTrans)
		Else
			lRet 	 := .F.
			cXmlRet := STR0001 //#"A versao da mensagem informada nao foi implementada!"	
		EndIf				
	Else
		lRet 	 := .F.
		cXmlRet := STR0002 //#"Versao da mensagem nao informada!"	
	EndIf
Else
	lRet 	 := .F.
	cXmlRet := STR0003 //#"Erro no parser!" 
EndIf

LjGrvLog("LOJI070", "ID_FIM")

Return {lRet, cXmlRet, cIdMsg}

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LOJI070

Rotina para processar a mensagem tipo RECEIVE e BUSINESS
Efetua a gravacao da Administradora Financeira

@param   oXmlLj070	Objeto contendo a mensagem (XML)
@param   cTypeMsg    	Tipo da mensagem 
@param   lRet  		Indica o resultado da execução da função
@param   cXmlRet  		Mensagem Xml para envio
@param   nTypeTrans	Tipo da transação

@author  Vendas Cliente      
@version P12
@since   06/10/2015
@return  Nil

/*/
//-------------------------------------------------------------------------------------------------
Static Function v1000(oXmlLj070, cTypeMsg, lRet, cXmlRet, nTypeTrans)

Local aArea	 	:= GetArea() 			//Armazena areas
Local oXmlContent	:= Nil 				//Objeto Xml com o conteudo da BusinessContent apenas

//Mensagem de Recebimento
If nTypeTrans == TRANS_RECEIVE
	//Mensagem tipo Business
	If cTypeMsg == EAI_MESSAGE_BUSINESS
		lRet := LojI070Rec(oXmlLj070, @cXmlRet)	// Recebi as msgs de adm financeira
	ElseIf cTypeMsg == EAI_MESSAGE_RESPONSE							
		cXmlRet := "<TAGX>RECEPCAO RESPONSE MESSAGE</TAGX>"																
	ElseIf cTypeMsg == EAI_MESSAGE_WHOIS						 
		cXmlRet := "1.000"
	EndIf	
EndIf	
//Restaura areas
RestArea(aArea)
Return Nil

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LojI070Rec
@param   oXmlContent	valor recebido na tag internalId
@param   cXMLRet 		Mensagem de retorno para o EAI
@param   cValInt 		Recebe o valor do InternalID do XML
@since   18/01/2017
@return  lRet 			Retorno lógico
/*/
//-------------------------------------------------------------------------------------------------
Static Function LojI070Rec(oXmlLj070,cXmlRet)

Local cEvent	:= ""	//Armazena o evento
Local lRet		:= .T.
Local lItemAtivo:= .T.	// Verifica se esta Ativa
Local cValInt	:= ""	// InternalId
conout(CHR(10)+CHR(13)+" LOG MENSAGEM UNICA 01") 
 
//Verifica se possui Marca	
If XmlChildEx(oXmlLj070:_TOTVSMessage:_MessageInformation:_Product, "_NAME") <> Nil .And.;
	!Empty(oXmlLj070:_TotvsMessage:_MessageInformation:_Product:_Name:Text)
	cMarca := oXmlLj070:_TotvsMessage:_MessageInformation:_Product:_Name:Text //Armazena marca
Else	
	lRet    := .F.
	cXmlRet := STR0018 //"O campo MARCA é obrigatorio"
EndIf	
//Verifica se tem Evento
If XmlChildEx(oXmlLj070:_TOTVSMessage:_BusinessMessage:_BusinessEvent, "_EVENT") <> Nil .And.;         	
	!Empty(oXmlLj070:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text)
	cEvent := Upper(oXmlLj070:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) //Armazena evento
	lRet		:= .T.
Else
	lRet    := .F.
	cXmlRet := STR0009 //#"O evento e obrigatorio"
EndIf

If lRet
	//Efetua a carga do objeto InternalID	     	
	oXmlContent := oXmlLj070:_TOTVSMessage:_BusinessMessage:_BusinessContent
	If XmlChildEx(oXmlContent, "_INTERNALID") <> Nil .And. !Empty(oXmlContent:_InternalId:Text) //InternalId da Adm Fin.			
		cInterId := oXmlContent:_InternalId:Text
	EndIf
	//Valida se item esta ativo
	If XmlChildEx(oXmlContent, "_ACTIVE") <> Nil .And. !Empty(oXmlContent:_Active:Text)
		lItemAtivo := AllTrim(Upper(oXmlContent:_Active:Text)) == "TRUE" 
	EndIf
	//Se item inativo, evento sera delete
	If !lItemAtivo
		cEvent := "DELETE"
	EndIf
	//Verifica qual o ID da mensagem
	If XmlChildEx(oXmlLj070:_TOTVSMessage:_MessageInformation, "_TRANSACTION") <> Nil .AND.;
	 			!Empty(oXmlLj070:_TOTVSMessage:_MessageInformation:_Transaction:Text)
		cIdMsg := AllTrim(Upper(oXmlLj070:_TOTVSMessage:_MessageInformation:_TRANSACTION:Text))
		conout(CHR(10)+CHR(13)+" LOG MENSAGEM UNICA 1-5 : ",cIdMsg)		
	EndIf
	conout(CHR(10)+CHR(13)+" LOG MENSAGEM UNICA 02")
	
	//Se o evento Upsert
	If cEvent == "UPSERT"
		lRet := LojI070Upd(oXmlContent,@cXMLRet,@cValInt)
	ElseIf cEvent == "DELETE" //Se o evento Delete
		lRet := LojI070Del(oXmlContent,@cXMLRet,@cValInt)
	EndIf
	
	//Valida se continua e pega o retorno
	If lRet
		cXMLRet := LojI070Ret(cValInt)
	EndIf																																				
EndIf
Return(lRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LojI070Upd
Retorno final do XML para a mensagem unica
@param   oXmlContent	valor recebido na tag internalId
@param   cXMLRet 		Mensagem de retorno para o EAI
@param   cValInt 		Recebe o valor do InternalID do XML
@since   18/01/2017
@return  lRet 			Retorno lógico
/*/
//-------------------------------------------------------------------------------------------------
Static Function LojI070Upd(oXmlContent,cXMLRet,cValInt)
Local aAux			:= {}	//Array auxiliar no De-Para
Local aRet			:= {}	//Retorno da integração
Local lRet			:= .T.
Local cCodigo		:= ""	//Codigo da Adm. Fin
Local cDescri		:= "" 	//Descricao da Adm. Fin
Local aRates  	:= {}	//Array de Taxas
Local aLisRates 	:= {} //Array Parcelas e Taxas

If cIdMsg == "FINANCIALMANAGER"

	conout(CHR(10)+CHR(13)+" LOG MENSAGEM UNICA 03")
			
	aAux := IntAdmFinInt(cInterId,  cMarca, /*Versao*/) 	//Tratamento utilizando a tabela XXF com um De/Para de codigos
	
	//Extrai todos os campos do XML
	aAux := LojI070Adm(oXmlContent,@cXMLRet,aRates , aAux )
	If !Empty(cXMLRet)
		lRet := .F. // Problemas de validacao
	Else
		aRet	:= LojI070Atu(aAux, 0 ,aRates)	// Inclui ou altera o registro na tabela
		lRet	:= aRet[1]
		cXMLRet := aRet[2]
		cValInt := IntAdmFinExt(/*Empresa*/, /*Filial*/, aAux[1][2], /*Versão*/)[2]
		
		
		If lRet
			//Grava na Tabela XXF (de/para)
			lRet := CFGA070Mnt(cMarca, "SAE", "AE_COD", cInterId, cValInt)
			If !lRet
				cXMLRet := STR0008 //#"Erro na integracao do De-Para de Forma de Pagamento"
			EndIf
		EndIf
		
	EndIf
Else
	lRet := .F.
	cXmlRet := STR0019 //" Tag TRANSACTION não é (FINANCIALMANAGER) "
EndIf

Return(lRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LojI070Del
Retorno final do XML para a mensagem unica
@param   oXmlContent	valor recebido na tag internalId
@param   cXMLRet 		Mensagem de retorno para o EAI
@param   cValInt 		recebe o valor do InternalID do XML
@since   18/01/2017
@return  aRet 		Todas os campos das mensagens
/*/
//-------------------------------------------------------------------------------------------------
Static Function LojI070Del(oXmlContent,cXMLRet,cValInt)
Local lRet			:= .T.
Local aAux			:= {}	//Array auxiliar no De-Para
Local aRet			:= {}	//Retorno da integração
Local cCodigo		:= ""
Local aRates    	:= {}	//Array de Taxas

If cIdMsg == "FINANCIALMANAGER"
	
	aAux := IntAdmFinInt(cInterId,  cMarca, /*Versao*/) 	//Tratamento utilizando a tabela XXF com um De/Para de codigos
	
	// Extrai todos os campos do XML
	aAux := LojI070Adm(oXmlContent,@cXMLRet,aRates)
	If Empty(aAux[1][2])
		lRet := .F. // Problemas de validacao
	Else
		aRet	:= LojI070Atu(aAux, 5,aRates)	// Exclui o registro na tabela
		lRet	:= aRet[1]
		cXMLRet := aRet[2]

		cValInt := IntAdmFinExt(/*Empresa*/, /*Filial*/, aAux[1][2], /*Versão*/)[2]

		If lRet
			//Grava na Tabela XXF (de/para)
			lRet := CFGA070Mnt(cMarca, "SAE", "AE_COD", cInterId, cValInt)
			If !lRet
				cXMLRet := STR0008 //#"Erro na integracao do De-Para de Forma de Pagamento"
			EndIf
		EndIf
	EndIf
Else
	lRet := .F.
	cXmlRet := STR0019 //" Tag TRANSACTION não é (FINANCIALMANAGER) "
EndIf	
Return(lRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LojI070Ret
Retorno final do XML para a mensagem unica
@param   cValInt	valor recebido na tag internalId
@since   18/01/2017
@return  cXMLRet 	Mensagem retornada para o EAI
/*/
//-------------------------------------------------------------------------------------------------
Static Function LojI070Ret(cValInt)
Local cXMLRet := ""

cXMLRet := "<ListOfInternalId>"
cXMLRet +=    "<InternalId>"
cXMLRet +=       "<Name>PaymentMethodInternalId</Name>"
cXMLRet +=       "<Origin>"+cInterId+ "</Origin>"
cXMLRet +=       "<Destination>"+cValInt+"</Destination>"
cXMLRet +=    "</InternalId>"
cXMLRet += "</ListOfInternalId>" 
Return(cXMLRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntAdmFinInt

Recebe um InternalID e retorna a Administradora Financeira Protheus

@param   cInternalID	InternalID recebido na mensagem
@param   cRefer    	Produto que enviou a mensagem 
@param   cVersao  		Versão da mensagem única (Default 1.000)

@author  Vendas Cliente      
@version P12
@since   17/12/2015
@return  Array contendo no primeiro parâmetro uma variável logica
		  indicando se o registro foi encontrado no de/para
		  No segundo parâmetro uma variável array com empresa, filial
		  e a Adm. Financeira.

/*/
//-------------------------------------------------------------------------------------------------
Function IntAdmFinInt(cInternalID, cRefer, cVersao)
   
Local aResult  := {}
Local aTemp    := {}
Local cTemp    := ""
Local cAlias   := "SAE"
Local cField   := "AE_COD"

Default cVersao  := "1.000"

cTemp := CFGA070Int(cRefer, cAlias, cField, cInternalID)
   
If Empty(cTemp)
	aAdd(aResult, .F.)
	aAdd(aResult, STR0020 + " " + AllTrim(cInternalID) + " " + STR0013) //#"Administradora financeira" ##"nao encontrada no de/para!"
Else
	If cVersao == "1.000"
		aAdd(aResult, .T.)
       aTemp := Separa(cTemp, "|")
       aAdd(aResult, aTemp)	     
	Else
		aAdd(aResult, .F.)
		aAdd(aResult, STR0014 + Chr(10) + STR0015 + "1.000") //#"Versao nao suportada." ##"As versoes suportadas sao:"        
   EndIf
EndIf
  
Return aResult

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntAdmFinExt

Monta o InternalID da Administradora Financeira de acordo com codigo passado

@param   cEmpresa	Codigo da empresa (Default cEmpAnt)
@param   cFil    	Codigo da Filial (Default xFilial) 
@param   cAdmFin  Codigo de Barras
@param   cVersao  Versao da Mensagem

@author  Vendas Cliente      
@version P12
@since   17/12/2015
@return  Array contendo no primeiro parâmetro uma variável logica
		  indicando se o registro foi encontrado
		  No segundo parâmetro uma variável string com o InternalID
		  montado              

/*/
//-------------------------------------------------------------------------------------------------
Function IntAdmFinExt(cEmpresa, cFil, cCodigo, cVersao)
   
Local aResult := {}

Default cEmpresa 	:= cEmpAnt
Default cFil     	:= xFilial("SAE")
Default cCodigo		:= ""
Default cVersao		:= "1.000"

If cVersao == "1.000"
	aAdd(aResult, .T.)
	aAdd(aResult, cEmpresa + "|" + RTrim(cFil) + "|"  + RTrim(cCodigo))
Else
	aAdd(aResult, .F.)
	aAdd(aResult, STR0014 + Chr(10) + STR0015 + "1.000") //#"Versao nao suportada." ##"As versoes suportadas sao:" 
EndIf
   
Return aResult


//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LojI070Adm
Retorna os campos do XML da AdmFinanceira
@param   oXmlContent	XML recebido da Mensagem Unica
@param   cXMLRet 		Mensagem retornada para o EAI
@since   18/01/2017
@return  aRet 		Todas os campos das mensagens
/*/
//-------------------------------------------------------------------------------------------------
Static Function LojI070Adm(oXmlContent,cXMLRet , aRates , aIntId)

Local aRet	 	:= {}
Local nI   		:= 0
Local aAux 		:= {} 
Local aCab 		:= {}
Local cValInt	:= "" //Codigo interno utilizada no De/Para de codigos - Tabela XXF
Local cFormaPg  := "" //Forma de pagamento recebida na mensagem
Local aAux		:= {} //Array Auxiliar para armazenar Internald
Local aAuxInt   := {} //Array Auxiliar para armazenar Internald
Local cNum		:= "" //Numero da Adm Financeria 

Default aRates   := {}
Default aIntId   := {} //Array com Internald encontrado

If Len(aIntId) >= 2 .AND.  aIntId[1]
	cNum := Padr(aIntId[2][3], TamSx3("AE_COD")[1])
	LjGrvLog("LOJI70", "Encontrou Adm.Fin: " + cNum + " Na tabela de De/Para."  )	
Else
	cNum := GETSXENUM("SAE","AE_COD") //Pega proximo numero disponivel)	 
	LjGrvLog("LOJI70", "Nova Adm.Fin: " + cNum + " GETSXENUM."  )
EndIf

//Valida falhas nas tabelas ex Filho "MEN" sem Pai "SAE".
LjI070Valid(cNum)

Aadd(aRet,{"AE_COD"		,cNum, NIl}) //1
Aadd(aRet,{"AE_DESC"	,"", NIl}) //2
Aadd(aRet,{"AE_FINPRO"	,"", NIl}) //3
Aadd(aRet,{"AE_TIPO"	,"", NIl}) //4
Aadd(aRet,{"AE_TAXA"	,0 , NIl}) //5
Aadd(aRet,{"AE_DIAS"	,0 , NIl}) //6
Aadd(aRet,{"AE_VENCTO"	,0 , NIl}) //7

//Descricao da adm financeira
If XmlChildEx(oXmlContent, "_FINANCIALDESCRIPTION") <> Nil .And. !Empty(oXmlContent:_FinancialDescription:Text) 
	aRet[2][2] := oXmlContent:_FINANCIALDESCRIPTION:Text
Else	
	lRet	 := .F.
	cXmlRet := STR0022 //"Descrição da Administradora não informado"
EndIf
//Financiamento proprio
If XmlChildEx(oXmlContent, "_FINANCIALINSTITUTE") <> Nil .And. !Empty(oXmlContent:_FinancialInstitute:Text) 
	aRet[3][2] := oXmlContent:_FINANCIALINSTITUTE:Text
	IIf(aRet[3][2] == "1",aRet[3][2] := "S",aRet[3][2] := "N")
Else	
	lRet	 := .F.
	cXmlRet := STR0023 //"Financiamento proprio (FINANCIALINSTITUTE) nao informado"
EndIf

//Tipo/Forma de pagamento
If XmlChildEx(oXmlContent, "_PAYMENTMETHODCODE") <> Nil .And. !Empty(oXmlContent:_PaymentMethodCode:Text) 

	cFormaPg := oXmlContent:_PAYMENTMETHODCODE:Text

	LjGrvLog("LOJI70", "Recebeu PAYMENTMETHODCODE : " + cFormaPg  )

    //Busca De/Para da Forma de pagamento na Tabela XXF
	cValInt :=  CFGA070INT( cMarca , "SX5", "X5_CHAVE", cFormaPg )				
 
 	If Empty(cValInt)
 		LjGrvLog("LOJI70", "Pagamento não encontrado no DE/Para XXF : cValInt." + cValInt  )
 	Else					
		aAuxInt := Separa(cValInt, "|")
	
		If ValType(aAuxInt) == "A" .And. Len(aAuxInt) > 3
			If AllTrim(aAuxInt[3]) == "24"
				LjGrvLog("LOJI70", "Pagamento Encontrado no DE/Para XXF : " + aAuxInt[4]  ) 
				cFormaPg := Padr( aAuxInt[4], TamSx3("AE_TIPO")[1])				
			EndIf	
		EndIf																						
	EndIf	
														
	//Posiciona na Forma de Pagamento do Protheus
	SX5->(dbSetOrder(1))
		
	If Empty(cFormaPg) .Or. !SX5->(dbSeek(xFilial("SX5") + "24"  + cFormaPg))
		lRet	 := .F.
		cXmlRet := STR0024 //"Tipo de Pagamento não informado"
		LjGrvLog("LOJI70", "Forma de Pagamento não encontrada na SX5 tabela 24: " + cFormaPg)
	Else
		aRet[4][2] := cFormaPg
		LjGrvLog("LOJI70", "Forma de Pagamento Identificada. " + cFormaPg)
	EndIf	
Else	
	lRet	 := .F.
	cXmlRet := STR0024 //"Tipo de Pagamento não informado"
	LjGrvLog("LOJI70", "Não Recebeu tag PAYMENTMETHODCODE " )
EndIf

//Taxa da adm financeira
If XmlChildEx(oXmlContent, "_RATE") <> Nil .And. !Empty(oXmlContent:_Rate:Text)
	aRet[5][2] :=	Val(StrTran(oXmlContent:_RATE:Text, ",", "."))
EndIf

//Dias para pagamento
If XmlChildEx(oXmlContent, "_DAYSSUM") <> Nil .And. !Empty(oXmlContent:_DaysSum:Text) 
	aRet[6][2] := Val(oXmlContent:_DAYSSUM:Text)
EndIf
//Vencimento
If XmlChildEx(oXmlContent, "_PAYDAY") <> Nil .And. !Empty(oXmlContent:_PayDay:Text) 
	aRet[7][2] := Val(oXmlContent:_PayDay:Text)
EndIf

LjGrvLog("LOJI70", "Adm. Financeira SAE. aRet.", aRet )	

//Preenchimento de Parcelas e Taxas
If XmlChildEx(oXmlContent,"_LISTOFRATESPARCEL") <> Nil .AND. XmlChildEx(oXmlContent:_LISTOFRATESPARCEL, "_GENERICRATE") <> Nil
	
	LjGrvLog("LOJI70", "Encontrou tag LISTOFRATESPARCEL." )	
	            					
	If ValType(oXmlContent:_LISTOFRATESPARCEL:_GENERICRATE) <> "A"
		XmlNode2Arr(oXmlContent:_LISTOFRATESPARCEL:_GENERICRATE, "_GENERICRATE" )
	EndIf	

	If Len(OXMLCONTENT:_LISTOFRATESPARCEL:_GENERICRATE) > 0
	
		LjGrvLog("LOJI70", "Recebeu lista de taxas" )
	
		For nI:=1 To Len(OXMLCONTENT:_LISTOFRATESPARCEL:_GENERICRATE)
			aadd(aAux,{"MEN_ITEM"	, StrZero(Val(OXMLCONTENT:_LISTOFRATESPARCEL:_GENERICRATE[nI]:_RATESPARCELITEM:TEXT),3)	, Nil } )	//Item 
			aadd(aAux,{"MEN_DESC"	, OXMLCONTENT:_LISTOFRATESPARCEL:_GENERICRATE[nI]:_RATESPARCELDESCRIPTION:TEXT			, Nil } ) 	//Descrição dos Juros
			aadd(aAux,{"MEN_PARINI"	, Val(OXMLCONTENT:_LISTOFRATESPARCEL:_GENERICRATE[nI]:_RATESPARCELPARCELMIN:TEXT)		, Nil } ) 	//Parcelas Mínimas
			aadd(aAux,{"MEN_PARFIN"	, Val(OXMLCONTENT:_LISTOFRATESPARCEL:_GENERICRATE[nI]:_RATESPARCELPARCELMAX:TEXT)		, Nil } ) 	//Parcelas Máximas
			aadd(aAux,{"MEN_TAXJUR"	, Val(OXMLCONTENT:_LISTOFRATESPARCEL:_GENERICRATE[nI]:_RATESPARCELTAX:TEXT)				, Nil } ) 	//Taxa de Juros
			aadd(aAux,{"MEN_TAXADM"	, Val(OXMLCONTENT:_LISTOFRATESPARCEL:_GENERICRATE[nI]:_RATESPARCELTAXADM:TEXT)			, Nil } )	//Taxa da Administradora
			
			//Adicionado LINPOS E AUTDELTA obrigatorio para alteracao com MVC
			DbSelectArea("MEN")
			DbSetOrder(1) //MEN_FILIAL+MEN_ITEM+MEN_CODADM
			If MEN->(dbSeek(xFilial("MEN") + aAux[1][2] + cNum ))
				aadd(aAux, {"LINPOS","MEN_ITEM" ,aAux[1][2]})
				aadd(aAux, {"AUTDELETA","N",Nil})
				LjGrvLog("LOJI70", "Alteração de Item", nI )
			EndIf
						
			aadd(aRates, Aclone(aAux)  )
			LjGrvLog("LOJI70", "Encontrou registro para Incluir/Alterar. aAux",aAux )
			aAux := {}
		Next nI
		
		DbSelectArea("MEN")
		DbSetOrder(2) //MEN_FILIAL+MEN_CODADM
		If MEN->(dbSeek(xFilial("MEN") + cNum ))
		
			While !Eof() .AND. MEN->MEN_CODADM == cNum

				If aScan(aRates, {|x| AllTrim(x[1][2]) == AllTrim(MEN->MEN_ITEM) }) <= 0
					aadd(aAux, {"MEN_ITEM"		, MEN->MEN_ITEM	, Nil})
					aadd(aAux, {"MEN_CODADM"	, cNum	, Nil})
					aadd(aAux, {"LINPOS","MEN_ITEM" ,MEN->MEN_ITEM})
					aadd(aAux, {"AUTDELETA"		, "S"	, Nil})
					
					aadd(aRates, Aclone(aAux)  )
					LjGrvLog("LOJI70", "Encontrou registro para deletar. aAux",aAux )	
					aAux := {}
				Else
					LjGrvLog("LOJI70", "Item " +  AllTrim(MEN->MEN_ITEM) +  " não será marcado para deleção. Cód.Adm: " + AllTrim("MEN->MEN_CODADM") )	
				EndIf
	
				MEN->(DbSkip())
			End	
		Else
			LjGrvLog("LOJI70", "Não encontrou taxas gravadas para essa Adm." )					
		EndIf
	Else
		LjGrvLog("LOJI70", "Lista de taxas não informada." )			
	Endif
	
Endif 

Return(aRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LojI070Atu
Inclui/Altera ou exclui o registro da administradora financeira.

@param   oXmlContent - XML recebido da Mensagem Unica
@param   cXMLRet - Mensagem retornada para o EAI
@since   02/02/2017
@return  lRet - .T.->Operação realizada com sucesso / .F.->Não realizada com sucesso
/*/
//-------------------------------------------------------------------------------------------------
Static Function LojI070Atu(aRet,nOpcAuto,aRates)
Local lRet		:= .F.
Local cErro		:= ""
Local aAutoCab	:= {}
Local nPosCod	:= aScan(aRet, {|x| AllTrim(x[1]) == "AE_COD"})

Default nOpcAuto	:= 0	//Se for zero é será inclusao ou alteração
Default aRates    := {}	//Array de Taxas

Private lMsErroAuto := .F.	//Necessário para verificar possivel erro no ExecAuto

/* Possiveis valres de nOpcAuto:
	0 - Verificar se é inclusão ou alteração.
	3 - Incluir
	4 - Alterar
	5 - Excluir 
*/
//Verificar se é inclusao ou alteração
If nOpcAuto == 0 .And. nPosCod > 0 .And. !Empty(aRet[nPosCod][2]) 
	
	DbSelectArea("SAE")
	SAE->(DbSetOrder( 1 )) //AE_FILIAL+AE_COD
	If SAE->(MsSeek( xFilial( "SAE" ) + aRet[nPosCod][2] ))
		nOpcAuto := 4
	Else
		nOpcAuto := 3
	EndIf 
EndIf

LjGrvLog("LOJI70", "Operação a ser realizada nOpcAuto ",nOpcAuto )

aAutoCab 	:= aClone(aRet)
aAutoItens	:= aClone(aRates)

Begin Transaction

	MsExecAuto({|a,b,c| LojA070(a,b,c)},aAutoCab,aRates,nOpcAuto)

	lRet := !lMsErroAuto

	If lMsErroAuto
		cErro := AllTrim(MostraErro())
		cErro := _NoTags(cErro)
		LjGrvLog("LOJI70", "Ocorreu erro na transacao de gravacao SAE da integração")
		LjGrvLog("LOJI70", "Erro:" + iif(!Empty(cErro), cErro, "Não identificado.") )
		Conout( cErro )
		RollBackSX8()
		DisarmTransaction()
	Else
		ConfirmSX8()
		LjGrvLog("LOJI70", "Operação realizada com sucesso" )	
	EndIf

End Transaction
	
Return {lRet, cErro}


//--------------------------------------------------------
/*/{Protheus.doc} LjI070Valid
//Valida falhas nas tabelas ex Filho "MEN" sem Pai "SAE".
@type       function
@param   	cCodAdm		Codigo da Adm. Financeira
@author  	rafael.pessoa
@since   	26/04/2018
@version 	P12
@return  	Nil
/*/
//--------------------------------------------------------
Static Function LjI070Valid(cCodAdm)

Default cCodAdm    	:= ""	//Codigo da Adm. Financeira

If !Empty(cCodAdm) 

	LjGrvLog("LOJI70", "Avalia integridade PAI>FILHO Adm.Fin:  " + cCodAdm + " se tiver Taxa sem Adm deleta taxas para conseguir realizar novo cadastro."  )

	//Se não achou Adm.FIn("SAE") mas achou as taxas ("MEN")
	//apaga as taxas pois as mesmas não devem existir sem a ADM e serao readicionadas.	
	DbSelectArea("SAE")
	SAE->(DbSetOrder( 1 )) //AE_FILIAL+AE_COD
	If !SAE->(MsSeek( xFilial( "SAE" ) + cCodAdm ))	
		DbSelectArea("MEN")
		DbSetOrder(2) //MEN_FILIAL+MEN_CODADM
		If MEN->(dbSeek(xFilial("MEN") + cCodAdm ))		
			RecLock("SAE",.T.)
			SAE->AE_FILIAL = xFilial("SAE")
			SAE->AE_COD = cCodAdm
			SAE->(MsUnlock())
		EndIf	
	EndIf		
EndIf

Return Nil