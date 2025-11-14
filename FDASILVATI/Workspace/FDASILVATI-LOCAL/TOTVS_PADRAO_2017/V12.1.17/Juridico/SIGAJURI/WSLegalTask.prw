#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "WSLEGALTASK.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} WSLegalTask
Métodos WS do Jurídico para integração com o LegalTask.   

@author SIGAJURI
@since 11/03/17
@version 1.0

/*/
//-------------------------------------------------------------------

WSRESTFUL JURFWREST DESCRIPTION STR0001 //"WS de Integração com LegalTask"

	WSDATA page      AS INTEGER
	WSDATA pageSize  AS INTEGER
	WSDATA codFup    AS STRING
	WSDATA codDoc    AS STRING
	WSDATA periFilt  AS STRING
	WSDATA cateFilt  AS STRING
	WSDATA srchKey   AS STRING 
	WSDATA fields    AS STRING
	WSDATA searchKey AS STRING
	WSDATA numPro    AS STRING
	WSDATA partCont  AS STRING
	WSDATA dataIni   AS STRING
	WSDATA dataFim   AS STRING
	WSDATA status    AS STRING 
	
	// Métodos GET
	WSMETHOD GET  ListFups      DESCRIPTION STR0002  PATH "fup"             PRODUCES APPLICATION_JSON //"Lista de Follow-ups"
	WSMETHOD GET  DetailFup     DESCRIPTION STR0003  PATH "fup/{codFup}"    PRODUCES APPLICATION_JSON //"Detalhes do Follow-up"
	WSMETHOD GET  ReturnDocsFup DESCRIPTION STR0004  PATH "docs/{codDoc}"   PRODUCES APPLICATION_JSON //"Retorno de Documentos do Follow-up"
	WSMETHOD GET  ListTypeFup   DESCRIPTION STR0005  PATH "categories"      PRODUCES APPLICATION_JSON //"Lista de categorias do Follow-up"
	WSMETHOD GET  ListStatsFups DESCRIPTION STR0006  PATH "status"          PRODUCES APPLICATION_JSON //"Lista de Resultados do Follow-up"
	
	// Métodos POST
	WSMETHOD POST CreateDocsFup DESCRIPTION STR0007  PATH "fup/{codFup}/docs"  PRODUCES APPLICATION_JSON //"Criação de Documentos no Follow-up"

	// Métodos PUT
	WSMETHOD PUT  UpdateFup     DESCRIPTION STR0008  PATH "fup/{codFup}"       PRODUCES APPLICATION_JSON //"Atualização do Follow-up"

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} GET ListFups
Lista de Follow-ups

@author SIGAJURI
@since 11/03/17
@version 1.0
@param [Opcional] page: Numero da Página
@param [Opcional] pageSize: Quantidade de registros por pagina
@param [Opcional] periFilt: Período filtrado (1: Hoje/ 2:Amanhã/ 3:Semana Corrente/ 4:Atrasados em aberto
@param [Opcional] cateFilt: Categoria do Follow-up
 
@example [Sem Opcional] GET -> http://127.0.0.1:9090/rest/JURFWREST/fup
@example [Com Opcional] GET -> http://127.0.0.1:9090/rest/JURFWREST/fup?page=1&pageSize=10&periFilt=1&cateFilt=1 
@example [Com Opcional] GET -> http://127.0.0.1:9090/rest/JURFWREST/fup?page=1&pageSize=10&periFilt=1&cateFilt=1&fields=sigla,pedidos,numpro 
/*/
//-------------------------------------------------------------------
WSMETHOD GET ListFups WSRECEIVE page, pageSize, periFilt, cateFilt, fields, searchKey, numPro, partCont, dataIni, dataFim, status WSREST JURFWREST
Local aRet       := { .T., Nil, ""}
Local nPage      := Self:page
Local nPageSize  := Self:pageSize
Local nPeriFilt  := Self:periFilt
Local nCateFilt  := Self:cateFilt
Local cFields    := Self:fields
Local cSearchKey := Self:searchKey
Local cNumPro    := Self:numpro
Local cPartCont  := Self:partCont
Local cDataIni   := Self:dataIni 
Local cDataFim   := Self:dataFim
Local cStatsFup  := Self:status


	Self:SetContentType("application/json")
	If (!Empty(nPage) .AND. nPage < 1)
		aRet[1] := .F.
		//"Numero da página não pode ser menor que 1!"
		SetRestFault(1001,STR0028)
	Else
		aRet := JWsLtGetFp(,nPage, nPageSize, nPeriFilt, nCateFilt, cFields, cSearchKey, cNumPro, cPartCont,  cDataIni, cDataFim, cStatsFup)
	EndIf
	
	// Tratativa dos retornos
	Self:SetResponse(FWJsonSerialize(aRet[2], .F., .F., .T.))
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GET DetailFup
Retorna os dados detalhe do Follow-up

@example GET -> http://127.0.0.1:9090/rest/JURFWREST/fup/000001
@Param [Obrigatório] codFup: Código do Follow-up

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD GET DetailFup PATHPARAM codFup WSRECEIVE fields WSREST JURFWREST
Local oResponse   := Nil
Local aRet        := {.T., oResponse, ""}

	Self:SetContentType("application/json")
	
	aRet := JWsLtGetFp(Self:codFup,,,,, Self:fields)
	
	// Tratativa dos retornos
	Self:SetResponse(FWJsonSerialize(aRet[2], .F., .F., .T.))
Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} GET ReturnDocsFup
Retorno de Informações sobre o Documento vinculado ao 

@param [Obrigatório] codDoc: Código do Documento na NUM
@example GET -> http://127.0.0.1:9090/rest/JURFWREST/docs/000001"
@example Body -> {   "result": "004", "text": "",  "location": "" }

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD GET ReturnDocsFup PATHPARAM codDoc WSREST JURFWREST
	Local cAlias := GetNextAlias()
	Local oResponse := JsonObject():New()
	Local lReturn := .T.
	Local nIndexJSon := 1
	Local cQuerySelect, cQueryFrom, cQueryWhere, cQueryOrder
	Local cQuery

	oResponse['operation'] := "ReturnDocsFup"
	Self:SetContentType("application/json")
	oResponse['data'] := {}	

	// Clausula Select ---------------------------------------------------------------------------------------
	cQuerySelect := "SELECT NUM_FILIAL, "
	cQuerySelect +=        "NUM_COD, "
	cQuerySelect +=        "NUM_FILENT, "
	cQuerySelect +=        "NUM_ENTIDA, "
	cQuerySelect +=        "NUM_CENTID, "
	cQuerySelect +=        "NUM_DOC, "
	cQuerySelect +=        "NUM_NUMERO, "
	cQuerySelect +=        "NUM_DESC, "
	cQuerySelect +=        "NUM_EXTEN "	
	
	// Clausula From -----------------------------------------------------------------------------------------
	cQueryFrom := " FROM " + RetSqlName('NUM') + " NUM"
	
	// Clausula Where ----------------------------------------------------------------------------------------
	cQueryWhere := " WHERE NUM.NUM_COD = '" + Self:codDoc + "'"
	cQueryWhere += " AND (NUM.NUM_ENTIDA = 'NTA') "
	cQueryWhere += " AND (NUM.D_E_L_E_T_ = '') "
	
	// Clausula Order ----------------------------------------------------------------------------------------
	cQueryOrder := ""
	
	cQuery := "" + cQuerySelect + cQueryFrom + cQueryWhere + cQueryOrder
	
	cQuery := ChangeQuery(cQuery)
	
	// Execução da Query
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	If(cAlias)->(!Eof()) 
		Aadd(oResponse['data'], JsonObject():New())
		oResponse['data'][nIndexJSon]['idCod']     := JurEncUTF8(AllTrim(Self:codDoc))
		oResponse['data'][nIndexJSon]['filialDoc'] := JurEncUTF8(AllTrim((cAlias)->NUM_FILENT))
		oResponse['data'][nIndexJSon]['origemDoc'] := AllTrim((cAlias)->NUM_ENTIDA)
		oResponse['data'][nIndexJSon]['codigoDoc'] := AllTrim((cAlias)->NUM_CENTID)
		oResponse['data'][nIndexJSon]['nomeDoc']   := JurEncUTF8(AllTrim((cAlias)->NUM_DOC))
		oResponse['data'][nIndexJSon]['numeroDoc'] := AllTrim((cAlias)->NUM_NUMERO)
		oResponse['data'][nIndexJSon]['descrDoc']  := JurEncUTF8(AllTrim((cAlias)->NUM_DESC))
		oResponse['data'][nIndexJSon]['extDoc']    := JurEncUTF8(AllTrim((cAlias)->NUM_EXTEN))
    Else
		SetRestFault(1004,JurEncUTF8(STR0009)) //"Não foram encontrado registros."
		lReturn := .F.
	EndIf
	
	(cAlias)->(DbCloseArea())
	Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
Return lReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} GET ListTypeFup 
Metodo de listagem dos Tipos de Follow-up

@author SIGAJURI
@since 03/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD GET ListTypeFup WSREST JURFWREST
	Local cAlias      := GetNextAlias() 
	Local oResponse   := JsonObject():New()
	Local lReturn     := .T.
	Local cQuerySelect, cQueryFrom, cQueryWhere, cQueryOrder
	Local cQuery      := ''
	Local nIndexJSon  := 0
	
	oResponse['operation'] := "ListTypeFup"
	Self:SetContentType("application/json")
	oResponse['data'] := {}
	
	// Clausula Select ---------------------------------------------------------------------------------------
	cQuerySelect := "SELECT NQS_FILIAL, "
	cQuerySelect +=        "NQS_COD, "
	cQuerySelect +=        "NQS_DESC "
	 
	// Clausula From -----------------------------------------------------------------------------------------
	cQueryFrom := "FROM " + RetSqlName('NQS') + " NQS "
	
	// Clausula Where ----------------------------------------------------------------------------------------
	cQueryWhere := "WHERE NQS.D_E_L_E_T_ = ''"
	
	// Clausula Order ----------------------------------------------------------------------------------------
	cQueryOrder := ""
	
	cQuery := cQuerySelect + cQueryFrom + cQueryWhere + cQueryOrder
	
	cQuery := ChangeQuery(cQuery)
	
	// Execução da Query
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	// 
	If(cAlias)->(!Eof()) 
		While (cAlias)->(!Eof()) 
			nIndexJSon++
			Aadd(oResponse['data'], JsonObject():New())
			oResponse['data'][nIndexJSon]['filialTipoFup']  := AllTrim((cAlias)->NQS_FILIAL)
			oResponse['data'][nIndexJSon]['codigoTipoFup']     := AllTrim((cAlias)->NQS_COD)
			oResponse['data'][nIndexJSon]['descriTipoFup']    := JurEncUTF8(AllTrim((cAlias)->NQS_DESC))
			(cAlias)->(DbSkip())
		End 
	Else
		SetRestFault(1004,JurEncUTF8(STR0009)) //"Não foi encontrado registros."
		lReturn := .F.
	EndIf
	(cAlias)->(DbCloseArea())

	Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
Return lReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} GET ListStatsFups 
Metodo de listagem dos Status de Follow-up

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD GET  ListStatsFups WSREST JURFWREST
	Local cQryStats   := GetNextAlias()
	Local oResponse   := JsonObject():New()
	Local lReturn     := .T.
	Local cQuerySelect, cQueryFrom, cQueryWhere, cQueryOrder
	Local cQuery
	Local nIndexJSon := 0
	
	oResponse['operation'] := "ListStatsFups"
	Self:SetContentType("application/json")
	oResponse['data'] := {}
	
	// Clausula Select ---------------------------------------------------------------------------------------
	cQuerySelect := "SELECT NQN_FILIAL, "
	cQuerySelect +=        "NQN_COD, "
	cQuerySelect +=        "NQN_DESC, "
	cQuerySelect +=        "NQN_TIPO "
	 
	// Clausula From -----------------------------------------------------------------------------------------
	cQueryFrom := "FROM " + RetSqlName('NQN') + " NQN "
	
	// Clausula Where ----------------------------------------------------------------------------------------
	cQueryWhere := "WHERE NQN.D_E_L_E_T_ = ''"
	
	// Clausula Order ----------------------------------------------------------------------------------------
	cQueryOrder := ""
	
	cQuery := cQuerySelect + cQueryFrom + cQueryWhere + cQueryOrder
	
	cQuery := ChangeQuery(cQuery)
	
	// Execução da Query
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cQryStats, .F., .F. )
	
	If(cQryStats)->(!Eof()) 
		While (cQryStats)->(!Eof())
			nIndexJSon++
			Aadd(oResponse['data'], JsonObject():New())
			oResponse['data'][nIndexJSon]['filialResultFup']  := AllTrim((cQryStats)->NQN_FILIAL)
			oResponse['data'][nIndexJSon]['codigoResultFup']  := AllTrim((cQryStats)->NQN_COD)
			oResponse['data'][nIndexJSon]['descriResultFup']  := JurEncUTF8(AllTrim((cQryStats)->NQN_DESC))
			oResponse['data'][nIndexJSon]['tipoResultFup']    := JurEncUTF8(AllTrim((cQryStats)->NQN_TIPO))
			(cQryStats)->(DbSkip())
		End 
	Else
		SetRestFault(1004,JurEncUTF8(STR0009)) //"Não foi encontrado registros."
		lReturn := .F.
	EndIf
	(cQryStats)->(DbCloseArea())
	
	Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
Return lReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} PUT UpdateFup
Alteração de informações do detalhe do Follow-up a partir do Body

@example PUT -> http://127.0.0.1:9090/rest/JURFWREST/fup/{codFup}
@example Body -> {   "result": "004", "text": "",  "location": "" }
}

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD PUT UpdateFup PATHPARAM codFup WSREST JURFWREST
	Local oResponse  := JsonObject():New()
	Local oMessage   := JsonObject():New()
	Local oRequest   := JsonObject():New()
	Local aRet       := {.F.,""}
	Local cQryUpdFup := GetNextAlias()
	Local cData      := ""
	Local cHora      := ""
	Local cText      := ""
	Local cStatus    := ""
	Local cCajuri    := JurGetDados('NTA',1,xFilial('NTA') + Self:codFup,  'NTA_CAJURI')
	Local cSituac    := JurGetDados('NSZ',1,xFilial('NSZ') + cCajuri,  'NSZ_SITUAC')
	Local cLocal 
	Local cQrySel, cQryFrm, cQryWhere
	Local cQuery
	Local cBody
	Local oReqBody
	
	oResponse['operation'] := "UpdateFup"
	Self:SetContentType("application/json")
	oResponse['messages'] := {}
	
	cBody := Self:GetContent()
	
	If !Empty(cBody)
		aRet      := {.T.,""}
		varinfo('getProperties', oRequest:getProperties())
		varinfo('hasProperty(name)', oRequest:hasProperty('name'))
		
		FWJsonDeserialize(cBody,@oReqBody) 
		
		If ('"text":"' $ StrTran(cBody, " ", ""))
			cText := oReqBody:text
			cBody := StrTran(cBody,cText,"")
		EndIf
		
		If ('"status":"' $ StrTran(cBody, " ", ""))
			cStatus := oReqBody:status
		EndIf
		
		If ('"data":"' $ StrTran(cBody, " ", ""))
			cData := oReqBody:data
		EndIf
		
		If ('"hora":"' $ StrTran(cBody, " ", ""))
			cHora := oReqBody:hora
		EndIf

		// Verifica se o status foi informado
		If Empty(cStatus)
			aRet := {.F., STR0015} //"O campo 'Status' não foi informado."
		EndIf
		
		// Verifica o status do Assunto jurídico
		If cSituac == '2' .AND. aRet[1]
			aRet := {.F., STR0029} //"O assunto jurídico está encerrado, sendo assim não é possivel alterar os follow-ups."
		EndIf
		
		// Se não houve erro até o momento
		If aRet[1]
			// Clausula Select -------------------------------------------------
			cQrySel   := "SELECT NQN_TIPO "
			
			// Clausula From ---------------------------------------------------
			cQryFrm   := "FROM " + RetSqlName('NQN') + " "
			
			// Clausula Where --------------------------------------------------
	        cQryWhere := "WHERE NQN_COD = '" + AllTrim(cStatus) + "' "
			
			// Montagem da Query
			cQuery := cQrySel + cQryFrm + cQryWhere 
			
			cQuery := ChangeQuery(cQuery)
		
			// Execução da Query
			DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cQryUpdFup, .F., .F. )
			
			// Verifica se o Result informado é do tipo"Pendente", "Concluido" ou "Em Andamento"
			If ((cQryUpdFup)->(NQN_TIPO) $ '125')
			
				// Atualiza o Follow-up
				aRet := JWsLtUpNTA(Self:codFup, cStatus, cData, cHora, cLocal)
				
				// Gera o Andamento
				If aRet[1]
					aRet := JWsLtGrNT4(Self:codFup, cText)
				EndIf
			Else
				aRet := {.F.,STR0017} //"O Status informado não é válido."
			Endif
		Endif	 
	Else 
		aRet := {.F.,STR0027} //"Não há envio de informações no Body da requisição!"
	EndIf
	
	if aRet[1]
		oMessage := JRestMsg('1000',STR0018,aRet[2]) //Success
		
		oResponse['messages'] := {oMessage}
		Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
	Else
		SetRestFault(400, aRet[2])
	Endif
	
Return aRet[1]

//-------------------------------------------------------------------
/*/{Protheus.doc} POST CreateDocsFup
Criação de documentos do Follow-up

@example PUT -> http://127.0.0.1:9090/rest/JURFWREST/fup/{codFup}/docs
@example BODY -> { "name":"nome_do_arquivo.pdf", "content":"conteudo em Encode64"}

@author Marcelo Araujo Dente
@since 07/07/17
@version 1.0
/*/
//-------------------------------------------------------------------

WSMETHOD POST CreateDocsFup PATHPARAM codFup  WSREST JURFWREST
	Local oResponse 	:= JsonObject():New()
	Local oRequest  	:= JsonObject():New()
	Local cName     	:= ''
	Local cContent  	:= ''
	Local nHandle    	:= -1
	Local aOkDoc 		:= {}
	Local cDestino   	:= "/SPOOL/"
	Local cAssuntoJur	:= JurGetDados("NTA",1,XFilial("NTA")+ Self:codFup, "NTA_CAJURI")
	Local cSituac   	:= JurGetDados("NSZ",1,xFilial("NSZ")+ cAssuntoJur, "NSZ_SITUAC")
	Local cBody 		:= ""
	Local aRet    	:= {.T.,""}
	Local oReqBody
	Local cSucess       
	
	cBody := Self:GetContent()
	
	If !Empty(cAssuntoJur)
		
		// Verifica o status do Assunto jurídico
		//If cSituac == '2'
			//"O assunto jurídico está encerrado, não é possivel a inclusão de anexos a esse follow-up."
			//aRet := {.F., STR0029} 
		//EndIf
		
		If aRet[1]
			If !Empty(cBody)
				aRet[1] := FWJsonDeserialize(cBody,@oReqBody) 
				
				If aRet[1]
					If ('"name":"' $ StrTran(cBody, " ", ""))
						cName := "\" + oReqBody:name	
					EndIf
					
					If ('"content":"' $ StrTran(cBody, " ", ""))
						cContent	:= oReqBody:content
					EndIf
					
					If Empty(cName) .OR. Empty(cContent)
						//"Parâmetros obrigatórios faltando, favor verificar!"
						aRet := {.F., STR0021}
					Else
						nHandle:= FCREATE(cDestino + cName, 0)
					EndIf
				Else 
					// "Erro ao desmembrar o JSon"
					aRet[2] := STR0031
				EndIf
			EndIf
			
			If nHandle == -1 .AND. aRet[1]
				//"O Arquivo não foi criado: "
				aRet := {.F., STR0010 + STR(FERROR()) }
			
			ElseIf aRet[1]
			    FWRITE(nHandle, Decode64(cContent))
		
				If FCLOSE(nHandle) .And. File(cDestino +  cName)
					aOkDoc:= J026AnxArq(cDestino + cName, Self:codFup)
					
					If aOkDoc[1]
						//'Documento criado com sucesso '
						aRet := {.T., STR0011 + aOkDoc[2]} 
					Else
						//'Não foi possível criar o documento '
						aRet := {.F., STR0012 + aOkDoc[2]}
					EndIf
				Else
					//'Não foi possível criar o documento '
					aRet[2] := STR0012 + STR(FERROR()) 
				EndIf
			EndIf
		EndIf
	Else	
		// "Registro não inexistente : "
		aRet := {.F., STR0014 + Self:codFup + " " + FWTimeStamp(3)}
	EndIf

	// Tratativa final
	If aRet[1]
		oMessage := JRestMsg('1000',STR0018,aRet[2]) //Success
	
		oResponse['messages'] := {oMessage}
		Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
	Else
		SetRestFault(1001, aRet[2])
	EndIf
Return aRet[1]

//-------------------------------------------------------------------

//-------------------------------------------------------------------
/*/{Protheus.doc} DataFormat
Formata data 

@param cOption

@return dtSem

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DataFormat(cOption)
Local nS    := DOW(date())
Local dtSem := ''

	If cOption == '1'
		dtSem := dtIni(nS)
	Else
		dtSem := dtFim(nS)
	Endif

Return dtSem

//-------------------------------------------------------------------
/*/{Protheus.doc} dtIni
Data Inicial 

@param dSemana

@return dIni

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function dtIni(dSemana)
Local dIni := DaySub(date(), dSemana - 1)

Return dIni

//-------------------------------------------------------------------
/*/{Protheus.doc} dtFim
Data Final 

@param dSemana

@return dFim

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function dtfim(dSemana)
Local dFim := DaySum(date(), 7 - dSemana)

Return dFim

//-------------------------------------------------------------------
/*/{Protheus.doc} JRestMsg
Retorna mensagem de erro ou sucesso

@author SIGAJURI
@since 06/07/17
@version 1.0
@param nCode: Codigo da mensagem
@param cType: Sucess / Error
@param cError: Mensagem 
 
@example JRestMsg('1001','error','Registro não encontrado ')
/*/
//-------------------------------------------------------------------
Static Function JRestMsg(nCode, cType, cError)
	Local oMessage := JsonObject():New()
	Default cType := STR0019
	
	oMessage['code']   := nCode
	oMessage['type']   := cType
	oMessage['detail'] := JurEncUTF8(cError)

Return oMessage


//-------------------------------------------------------------------
/*/{Protheus.doc} JConvUTF8(cValue)
Formata o valor em UTF8 e retira os espaços

@param nInsta - Numero da Instância

@Return cDesInsta - Descrição da instância

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JConvUTF8(cValue)
Local cReturn := ""
	
	cReturn := JurEncUTF8(Alltrim(cValue))
	
Return cReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} _JURFWREST

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Function _JURFWREST

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GET JWsLtGetFp
Lista de Follow-ups

@author SIGAJURI
@since 11/03/17
@version 1.0
@param [Opcional] page: Numero da Página
@param [Opcional] pageSize: Quantidade de registros por pagina
@param [Opcional] periFilt: Período filtrado (1: Hoje/ 2:Amanhã/ 3:Semana Corrente/ 4:Atrasados em aberto
@param [Opcional] cateFilt: Categoria do Follow-up
 
@example [Sem Opcional] GET -> http://127.0.0.1:9090/rest/JURFWREST/fup
@example [Com Opcional] GET -> http://127.0.0.1:9090/rest/JURFWREST/fup?page=1&pageSize=10&periFilt=1&cateFilt=1 
/*/
//------------------------------------------------------------------
Function JWsLtGetFp(cCodfup,nPage, nPageSize, cPeriFilt, cCateFilt, cFields, cSearchKey, cNumPro, cPartCont, cDataIni, cDataFim, cStatsFup)
Local cPart       := ""
Local cSigla      := ""
Local cAlias      := GetNextAlias()
Local cQuery      := "" 
Local cQuerySelect, cQueryFrom, cQueryWhere, cQueryOrder
Local oResponse   := JsonObject():New()
Local nQtdReg     := 0
Local nLenResp    := 0
Local nIndexJSon  := 0
Local aParts      := {}
Local aPedido     := {}
Local nQtdRegIni  := 0
Local nQtdRegFim  := 0 
Local lHasNext    := .F.
Local aCpoFlt     := {}
Local nValPedTot  := 0
Local lRet        := .T.
Local aRet		    := {lRet, oResponse, ""}

DEFAULT nPage      := 1
DEFAULT nPageSize  := 10
DEFAULT cCateFilt  := ""
DEFAULT cPeriFilt  := "0"
DEFAULT cFields    := ""
DEFAULT cCodFup    := ""
DEFAULT cSearchKey := ""
DEFAULT cNumPro    := ""
DEFAULT cPartCont  := ""
DEFAULT cDataIni   := "" 
DEFAULT cDataFim   := ""

	// Monta array com os campos dados no paramentro
	aCpoFlt := JStrArrDst(cFields,',')

	// Clausula Select ---------------------------------------------------------------------------------------
	cQuerySelect := " SELECT NTA.NTA_COD, " 
	cQuerySelect +=        "RD0.RD0_SIGLA, "
	cQuerySelect +=        "NTA.NTA_DTFLWP, "
	cQuerySelect +=        "NQC.NQC_DESC, "
	cQuerySelect +=        "NUQ.NUQ_NUMPRO, "
	cQuerySelect +=        "NQU.NQU_DESC ACAO, "
	cQuerySelect +=        "NTA.NTA_CTIPO CODTIPOFU, "
	cQuerySelect +=        "NQS.NQS_DESC TIPOFU, "
	cQuerySelect +=        "NQC.NQC_DESC FORO, "
	cQuerySelect +=        "NQC.NQC_ENDERE ENDE, "
	cQuerySelect +=        "NQM.NQM_DESC PREP, "
	cQuerySelect +=        "NQM.NQM_TELEFO TEL, "
	cQuerySelect +=        "NQM.NQM_EMAIL EMAIL, "
	cQuerySelect +=        "NQE.NQE_DESC VARA, "
	
	if (Upper(TcGetDb())) == "ORACLE"
		cQuerySelect +=        "TO_CHAR(SUBSTR(NSZ.NSZ_DETALH,1,4000)) DETAIL, "
	Else
		cQuerySelect +=        "CAST(NSZ.NSZ_DETALH AS VARCHAR(4000)) DETAIL, "
	Endif
	
	cQuerySelect +=        "NSZ.NSZ_VLPROV VPROV, "
	cQuerySelect +=        "NSZ.NSZ_COD CAJURI, "
	cQuerySelect +=        "NTA.NTA_CAJURI, "
	cQuerySelect +=        "NTA.NTA_CRESUL, "
	cQuerySelect +=        "NTA.NTA_HORA, "
	cQuerySelect +=        "NTA.NTA_DURACA, "
	
	if (Upper(TcGetDb())) == "ORACLE"
		cQuerySelect +=        "TO_CHAR(SUBSTR(NTA.NTA_DESC,1,4000)) NTA_DESC, "
	Else
		cQuerySelect +=        "CAST(NTA.NTA_DESC AS VARCHAR(4000)) NTA_DESC, "
	Endif
	
	cQuerySelect +=        "NT9A.NT9_NOME AUTOR, "
	cQuerySelect +=        "NT9R.NT9_NOME REU, "
	cQuerySelect +=        "NT9P.NT9_NOME PARTCONT, "
	cQuerySelect +=        "NTA.NTA_FILIAL FILIAL, "
	cQuerySelect +=        "NSZ.NSZ_TIPOAS TIPOASJ, "
	cQuerySelect +=        "NSZ.NSZ_SITUAC SITUAC "
	
	// Clausula From -----------------------------------------------------------------------------------------
	cQueryFrom   := " FROM " + RetSqlName('NTA') +" NTA "
	cQueryFrom   +=        "INNER JOIN " + RetSqlName('NSZ') + " NSZ ON ( "	
	cQueryFrom   +=                  "NSZ.NSZ_FILIAL = NTA.NTA_FILIAL "
	cQueryFrom   +=              "AND NSZ.NSZ_COD  = NTA.NTA_CAJURI "
	cQueryFrom   +=              "AND NSZ.D_E_L_E_T_ = ' ') " 
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NUQ') + " NUQ ON (NUQ.NUQ_CAJURI = NTA.NTA_CAJURI "
	cQueryFrom   +=              "AND NUQ.NUQ_INSATU  = '1' "	
	cQueryFrom   +=              "AND NUQ.NUQ_FILIAL  = NTA_FILIAL "
	cQueryFrom   +=              "AND NUQ.D_E_L_E_T_ = ' ' ) "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQU') + " NQU ON ( "
	cQueryFrom   +=                  "NQU.NQU_COD  = NUQ.NUQ_CTIPAC "
	cQueryFrom   +=              "AND NQU.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NTE') + " NTE ON (NTE.NTE_FILIAL = NTA_FILIAL "
	cQueryFrom   +=              "AND NTE.NTE_CFLWP  = NTA_COD "
	cQueryFrom   +=              "AND NTE.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('RD0') + " RD0 ON (RD0.RD0_FILIAL = '"+xFilial('RD0') + "' "
	cQueryFrom   +=              "AND RD0.RD0_CODIGO = NTE.NTE_CPART "
	cQueryFrom   +=              "AND RD0.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQS') + " NQS ON (NQS.NQS_COD = NTA.NTA_CTIPO "
	cQueryFrom   +=              "AND NQS.D_E_L_E_T_ = ' ') "                      
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQC') + " NQC ON (NQC.NQC_COD    = NUQ.NUQ_CLOC2N "
	cQueryFrom   +=              "AND NQC.NQC_CCOMAR = NUQ.NUQ_CCOMAR "                  
	cQueryFrom   +=              "AND NQC.D_E_L_E_T_ = ' ') "                 
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQM') + " NQM ON (NQM.NQM_COD = NTA.NTA_CPREPO "
	cQueryFrom   +=              "AND NQM.D_E_L_E_T_ = ' ') "                 
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NQE') + " NQE ON (NQE.NQE_COD = NUQ.NUQ_CLOC3N "
	cQueryFrom   +=              "AND NQE.NQE_CLOC2N = NUQ.NUQ_CLOC2N "                  
	cQueryFrom   +=              "AND NQE.D_E_L_E_T_ = ' ') "                 
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NT9') + " NT9A ON (NT9A.NT9_CAJURI = NTA.NTA_CAJURI "
	cQueryFrom   +=              "AND NT9A.NT9_FILIAL  = NTA.NTA_FILIAL "
	cQueryFrom   +=              "AND NT9A.NT9_PRINCI = '1' "
	cQueryFrom   +=              "AND NT9A.NT9_TIPOEN = '1' "
	cQueryFrom   +=              "AND NT9A.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NT9') + " NT9R ON (NT9R.NT9_CAJURI = NTA_CAJURI "
	cQueryFrom   +=              "AND NT9R.NT9_FILIAL  = NTA.NTA_FILIAL "
	cQueryFrom   +=              "AND NT9R.NT9_PRINCI = '1' "
	cQueryFrom   +=              "AND NT9R.NT9_TIPOEN = '2' "
	cQueryFrom   +=              "AND NT9R.D_E_L_E_T_ = ' ') "
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName('NT9') + " NT9P ON (NT9P.NT9_CAJURI = NTA.NTA_CAJURI "
	cQueryFrom   +=              "AND NT9P.NT9_FILIAL  = NTA.NTA_FILIAL "
	cQueryFrom   +=              "AND NT9P.NT9_PRINCI = '1' "
	cQueryFrom   +=              "AND NT9P.NT9_TIPOCL = '2' "
	cQueryFrom   +=              "AND (NT9P.NT9_TIPOEN = '1' "
	cQueryFrom   +=              "OR   NT9P.NT9_TIPOEN = '2') "
	cQueryFrom   +=              "AND NT9P.D_E_L_E_T_ = ' ')  "            
	cQueryFrom   +=        "LEFT JOIN " + RetSqlName("NQN") + " NQN  ON (NQN.NQN_COD    = NTA.NTA_CRESUL) "
	cQueryFrom   +=              "AND (NQN.NQN_FILIAL = '"+xFilial('NQN')+"') "

	//Clausula Where ----------------------------------------------------------------------------------------
	cPart  := JurUsuario(__CUSERID)
	cSigla := JurGetDados("RD0",1,xFilial("RD0")+cPart,"RD0_SIGLA")
		
	cQueryWhere := " WHERE RD0.RD0_SIGLA = '" + cSigla + "' "
	
	// Código do Follow-up
	If !Empty(cCodFup)
		// Clausula Where DetailFup
		cQueryWhere  +=  " AND NTA.NTA_COD = '" + cCodFup + "'" 
		cQueryWhere  +=  " AND NTA.NTA_FILIAL = '" + xFilial('NTA') + "'""
	Else
		//Função que Retorna o codigo do participante relacionado ao codigo do usuario logado
		// Clausula Where ListFup
		If !Empty(cStatsFup) 
			cQueryWhere  += "AND NQN.NQN_TIPO IN ('" + AllTrim(cStatsFup) + "') " //Somente retorna os follow-ups que estão com status "Pendente" e "Em andamento"
		
		EndIf
		
		If !Empty(cCateFilt)
			//cQueryWhere += "AND NTA.NTA_CTIPO = '" + cCateFilt + "'"
			cCateFilt := "'"+StrTran(cCateFilt,",","','")+"'"
			cQueryWhere += "AND NTA.NTA_CTIPO IN(" + cCateFilt + ") "
		EndIf
		
		If Empty(cDataIni) .AND. Empty(cDataFim)
			Do Case
				Case AllTrim(cPeriFilt) == '1' 
					cQueryWhere += "AND NTA.NTA_DTFLWP =  '" + dtos(date()) + "' " 
				Case AllTrim(cPeriFilt) == '2'  
					cQueryWhere += "AND NTA.NTA_DTFLWP =  '" + dtos(DaySum(date(),1)) + "' "
				Case AllTrim(cPeriFilt) == '3'
					cQueryWhere += "AND NTA.NTA_DTFLWP >= '" + dtos(DataFormat('1')) + "' "
					cQueryWhere += "AND NTA.NTA_DTFLWP <= '" + dtos(DataFormat('2')) + "' "    
				Case AllTrim(cPeriFilt) == '4'
					cQueryWhere +="AND NTA.NTA_DTFLWP < '" + dtos(date()) + "' "
			End Case
		Else
			cQueryWhere += " AND NTA.NTA_DTFLWP >= '" + StrTran(cDataIni,"-","") + "' "
			cQueryWhere += " AND NTA.NTA_DTFLWP <= '" + StrTran(cDataFim,"-","") + "' " 
		EndIf
		
		// SearchKey
		If !Empty(cSearchKey)
			cSearchKey := Lower(StrTran(JurLmpCpo( cSearchKey,.F. ),'#',''))
			
			cQueryWhere  +=  " AND ( "+ JurFormat("NTA_DESC", .T.,.T.) +" Like Lower('%" + cSearchKey + "%') " 
			cQueryWhere  +=  " OR "+ JurFormat("NQS_DESC", .T.,.T.) + " Like Lower('%" + cSearchKey + "%') " 
			cQueryWhere  +=  " OR "+ JurFormat("NUQ_NUMPRO", .T.,.T.) + " Like Lower('%" + cSearchKey + "%') "
			cQueryWhere  +=  " OR EXISTS(SELECT 1 FROM " + RetSqlName('NT9') +" WHERE NT9_CAJURI = NSZ.NSZ_COD AND "+ JurFormat("NT9_NOME", .T.,.T.) + " LIKE Lower('%" + cSearchKey + "%'))  ) "

		EndIf
		
		// Numero do processo
		If !Empty(cNumPro)
			cNumPro := Lower(StrTran(JurLmpCpo( cNumPro,.F. ),'#',''))
			cQueryWhere  +=  " AND "+ JurFormat("NUQ_NUMPRO", .T.,.T.) + " Like Lower('%" + cNumPro + "%') "
			//cQueryWhere  +=  " OR "+ JurFormat("NUQ_NUMANT", .T.,.T.) + " Like Lower('%" + cNumPro + "%') "
		EndIf
		
		//Parte contrária
		If !Empty (cPartCont)
			cQueryWhere += " AND "+ JurFormat("NT9_NOME", .T.,.T., "NT9P") +" LIKE Lower('%"+ cPartCont +"%') "
		EndIf		
	EndIf
	
	// Clausula Order ----------------------------------------------------------------------------------------
	cQueryOrder  :=  "ORDER BY NTA.NTA_DTFLWP, NTA.NTA_HORA "
	
	cQuery := "" + cQuerySelect + cQueryFrom + cQueryWhere + cQueryOrder
	
	cQuery := ChangeQuery(cQuery)
	
	cQuery := StrTran(cQuery,",' '",",''")
	
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .F. )
	oResponse['data'] := {}
	
	// Define o range para inclusão no JSON
	nQtdRegIni := ((nPage-1) * nPageSize)
	nQtdRegFim := (nPage * nPageSize)
	
	If !Empty(cCodFup)
		oResponse['operation'] := "DetailFup"
	Else
		oResponse['operation'] := "ListFup"
	EndIf
	
	While (cAlias)->(!Eof())
		
		nQtdReg++
		// Verifica se o registro está no range da pagina
		if (nQtdReg > nQtdRegIni .AND. nQtdReg <= nQtdRegFim) 
			// Count do index para inclusão no JSON
			nIndexJSon++
			Aadd(oResponse['data'], JsonObject():New())
			
			oResponse['data'][nIndexJSon]['idFu']     := (cAlias)->NTA_COD
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'FILIAL'  ) > 0
				oResponse['data'][nIndexJSon]['filial']    := (cAlias)->FILIAL
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'CAJURI'  ) > 0
				oResponse['data'][nIndexJSon]['cajuri']    := (cAlias)->CAJURI
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'TIPOASJ'  ) > 0
				oResponse['data'][nIndexJSon]['tipoasj']    := (cAlias)->TIPOASJ
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'SIGLA'  ) > 0
				oResponse['data'][nIndexJSon]['sigla']    := (cAlias)->RD0_SIGLA
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'DATAFU'  ) > 0
				oResponse['data'][nIndexJSon]['datafu']   := SubStr((cAlias)->NTA_DTFLWP, 1,4) + "-" + SubStr((cAlias)->NTA_DTFLWP,5,2) + "-" + SubStr((cAlias)->NTA_DTFLWP,7,2)//(cAlias)->NTA_DTFLWP //STOD((cAlias)->NTA_DTFLWP)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'TIPOFU'  ) > 0
				oResponse['data'][nIndexJSon]['tipofu']     := {}
				Aadd(oResponse['data'][nIndexJSon]['tipofu'], JsonObject():New())
				aTail(oResponse['data'][nIndexJSon]['tipofu'])['codigo'] := JConvUTF8((cAlias)->CODTIPOFU)		
				aTail(oResponse['data'][nIndexJSon]['tipofu'])['descri'] := JConvUTF8((cAlias)->TIPOFU)		
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'NUMPRO'  ) > 0
				oResponse['data'][nIndexJSon]['numpro']   := AllTrim((cAlias)->NUQ_NUMPRO)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'FORO'  ) > 0
				oResponse['data'][nIndexJSon]['foro']     := JConvUTF8((cAlias)->FORO)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'ENDFORO'  ) > 0
				oResponse['data'][nIndexJSon]['endForo']  := JConvUTF8((cAlias)->ENDE)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'HORA'  ) > 0
				oResponse['data'][nIndexJSon]['hora']     := SubStr(AllTrim((cAlias)->NTA_HORA), 1, 2) +":"+ SubStr(AllTrim((cAlias)->NTA_HORA), 3, 2)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'DURACAO'  ) > 0
				oResponse['data'][nIndexJSon]['duracao']  := AllTrim((cAlias)->NTA_DURACA)
			Endif
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'DESC'  ) > 0
				oResponse['data'][nIndexJSon]['desc']     := JConvUTF8((cAlias)->NTA_DESC)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'AUTOR'  ) > 0
				oResponse['data'][nIndexJSon]['autor']    := JConvUTF8((cAlias)->AUTOR)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'REU'  ) > 0
				oResponse['data'][nIndexJSon]['reu']      := JConvUTF8((cAlias)->REU)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'VARA'  ) > 0
				oResponse['data'][nIndexJSon]['vara']     := JConvUTF8((cAlias)->VARA)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'RESULT'  ) > 0
				oResponse['data'][nIndexJSon]['result']   := Alltrim((cAlias)->NTA_CRESUL)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'DETAIL'  ) > 0
				oResponse['data'][nIndexJSon]['detail']   := JConvUTF8((cAlias)->DETAIL)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'ACAO'  ) > 0
				oResponse['data'][nIndexJSon]['acao']     := JConvUTF8((cAlias)->ACAO)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'PROV'  ) > 0
				oResponse['data'][nIndexJSon]['prov']     := (cAlias)->VPROV
		 	EndIf
		 	
		 	If Empty(cFields) .OR. aScan( aCpoFlt, 'PARTCONT'  ) > 0
				oResponse['data'][nIndexJSon]['partcont'] := JConvUTF8((cAlias)->PARTCONT)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'SITUAC'  ) > 0
				oResponse['data'][nIndexJSon]['situacao'] := JConvUTF8((cAlias)->SITUAC)
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'PREPOSTO'  ) > 0
				oResponse['data'][nIndexJSon]['preposto'] := {}
				
				Aadd(oResponse['data'][nIndexJSon]['preposto'], JsonObject():New())
				aTail(oResponse['data'][nIndexJSon]['preposto'])['nome']     := JConvUTF8((cAlias)->PREP)
				aTail(oResponse['data'][nIndexJSon]['preposto'])['telefone'] := JConvUTF8((cAlias)->TEL)
				aTail(oResponse['data'][nIndexJSon]['preposto'])['email']    := JConvUTF8((cAlias)->EMAIL)
			EndIf

			If Empty(cFields) .OR. aScan( aCpoFlt, 'RESP'  ) > 0
				oResponse['data'][nIndexJSon]['resp']     := {}
				aParts  := JWsLtGtNTE((cAlias)->NTA_COD )//busca os participantes que estão vinculados ao FUP
				
				// Loop para inclusão dos Responsáveis
				While nLenResp < len(aParts)
					nLenResp++
					Aadd(oResponse['data'][nIndexJSon]['resp'], JsonObject():New())
					aTail(oResponse['data'][nIndexJSon]['resp'])['sigla'] := JConvUTF8(aParts[nLenResp][1]) 
					aTail(oResponse['data'][nIndexJSon]['resp'])['nome']  := JConvUTF8(aParts[nLenResp][2])
					aTail(oResponse['data'][nIndexJSon]['resp'])['fone']  := JConvUTF8(aParts[nLenResp][3])
					aTail(oResponse['data'][nIndexJSon]['resp'])['email'] := JConvUTF8(aParts[nLenResp][4])
				End
				nLenResp := 0
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'PEDIDOS'  ) > 0
				oResponse['data'][nIndexJSon]['pedidos']  := {} 
				
				aPedido := JWsLtGtNSY((cAlias)->NTA_CAJURI) //busca os pedidos/objetos que vinculados ao assunto juridico			
				// Loop para inclusão dos pedidos/objetos
				While nLenResp < len(aPedido) 
					nLenResp++
					Aadd(oResponse['data'][nIndexJSon]['pedidos'], JsonObject():New())
					aTail(oResponse['data'][nIndexJSon]['pedidos'])['tipo']  := JConvUTF8(aPedido[nLenResp][1])
					aTail(oResponse['data'][nIndexJSon]['pedidos'])['prog']  := JConvUTF8(aPedido[nLenResp][2])
					aTail(oResponse['data'][nIndexJSon]['pedidos'])['valor'] := aPedido[nLenResp][3]
					nValPedTot := nValPedTot + aPedido[nLenResp][3]
				End
				oResponse['data'][nIndexJSon]['pedvaltot'] := nValPedTot
				nLenResp := 0
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'OUTROSENVOLVIDOS'  ) > 0
				oResponse['data'][nIndexJSon]['outrosEnvolvidos']  := {}
				
				aEnvol  := JWsLtGtNT9((cAlias)->CAJURI )//busca os participantes que estão vinculados ao FUP
				//Loop para inclusão dos envolvidos/
				While nLenResp < len(aEnvol) 
					nLenResp++
					Aadd(oResponse['data'][nIndexJSon]['outrosEnvolvidos'], JsonObject():New())
					aTail(oResponse['data'][nIndexJSon]['outrosEnvolvidos'])['Nome']     := JConvUTF8(aEnvol[nLenResp][1])
					aTail(oResponse['data'][nIndexJSon]['outrosEnvolvidos'])['TipoEnv']  := JConvUTF8(aEnvol[nLenResp][2])
					aTail(oResponse['data'][nIndexJSon]['outrosEnvolvidos'])['Telefone'] := JConvUTF8(aEnvol[nLenResp][3])
					aTail(oResponse['data'][nIndexJSon]['outrosEnvolvidos'])['Email']    := JConvUTF8(aEnvol[nLenResp][4])
				End
				nLenResp := 0
			EndIf
			
			If Empty(cFields) .OR. aScan( aCpoFlt, 'DOCUMENTOS'  ) > 0
				oResponse['data'][nIndexJSon]['documentos']  := {}
				
				aDocs := JWsLtGtNUM((cAlias)-> NTA_COD)//Busca os documentos que estão anexados ao FUP
				//Loop para inclusão dos documentos anexados
				While nLenResp < len(aDocs) 
					nLenResp++
					Aadd(oResponse['data'][nIndexJSon]['documentos'], JsonObject():New())
					aTail(oResponse['data'][nIndexJSon]['documentos'])['NomeDoc'] := JConvUTF8(aDocs[nLenResp][1]) + JConvUTF8(aDocs[nLenResp][2]) 
					aTail(oResponse['data'][nIndexJSon]['documentos'])['idDoc']   := JConvUTF8(aDocs[nLenResp][3])
				End
				nLenResp := 0
			EndIf

		Elseif (nQtdReg == nQtdRegFim+1)
			lHasNext := .T.
		Endif
		
		(cAlias)->(DbSkip())
	End
	
	// Verifica se há uma proxima pagina 
	If (lHasNext)
		oResponse['hasNext'] := "true"
	Else
		oResponse['hasNext'] := "false"
	EndIf

	oResponse['length'] := nQtdReg
	
	if  nQtdReg == 0
		oMessage := JRestMsg('1001',STR0019 ,STR0009) //"Error" //"Não foram encontrados registros."
		oResponse['messages'] := {oMessage}
	EndIf
	
	if  nQtdReg == 0
		//"Não foram encontrados registros."
		aRet := {.F., oResponse,STR0009}
	Else
		aRet := {.T., oResponse, ""}
	EndIf
	(cAlias)->(DbCloseArea())
Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLtUpNTA 

Atualiza Follow-up com dados vindos do POST-REST

@param cIdFwp 
@param cResult 
@param cGPS

@return aRet

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLtUpNTA(cIdFwp, cStatus, cData, cHora, cLocal)
Local cMsg     := ''
Local aRet     := {.T.,''}
Local oModel   := Nil 
DEFAULT cData  := ''
DEFAULT cHora  := ''
DEFAULT cLocal := ''

	DbSelectArea('NTA')
	NTA->( DbSetOrder(1) ) //NTA_FILIAL+NTA_COD

	If Empty( cIdFwp ) .Or. Empty( cStatus )
		Conout(STR0020 + STR0021)
		cMsg := STR0020 + STR0021 // "JurRestSyncFollowUp: Parâmetros obrigatórios faltando, favor verificar!"
		aRet := {.F.,cMsg}
	EndIf
	
	If !( NTA->( DbSeek(xFilial('NTA')+cIdFwp) ) ) 
		Conout(STR0020 + STR0022 + cIdFwp)
		cMsg := STR0020 + STR0022 + cIdFwp //"JurRestSyncFollowUp: Código não encontrado no cadastro de Follow-up! Código: "
		aRet := {.F.,cMsg}
	EndIf
	
	If aRet[1]
		oModel := FWLoadModel( 'JURA106' )
		oModel:SetOperation( 4 )
		oModel:Activate()
	
		oModel:SetValue('NTAMASTER','NTA_CRESUL', cStatus)  //Grava a mudança de Resultado
	
		If !Empty(cData) .Or. !Empty(cHora)
			If Empty(cHora) .Or. Empty(cData) 
				cMsg := STR0020 + STR0021 // "JurRestSyncFollowUp: Parâmetros obrigatórios faltando, favor verificar!"
				aRet := {.F., cMsg}
			Else 
				cData := STRTRAN(cData, "-", "")
				cData := SubStr(cData,7,2)+"/"+ SubStr(cData,5,2)+"/" + SubStr(cData,3,2)
				cHora := SubStr(StrTran(cHora,":",""),1,4)
				oModel:LoadValue('NTAMASTER','NTA_DTALT', CtoD(cData))
			EndIf
		EndIf 
		
		If aRet[1]
	    	If  !( oModel:VldData() )
					Conout(STR0020 + STR0023 + oModel:GetErrorMessage()[6])
					cMsg := STR0020 + STR0023 + oModel:GetErrorMessage()[6] // "JurRestSyncFollowUp: Problema na validação do Follow-Up! Erro: "
					aRet := {.F.,cMsg}
				EndIf
								
				If  !( oModel:CommitData())
					Conout(STR0020 + STR0024 + oModel:GetErrorMessage()[6])
					cMsg := STR0020 + STR0024 + oModel:GetErrorMessage()[6] // "JurRestSyncFollowUp: Problema no commit do Follow-Up! Erro: "
					aRet := {.F.,cMsg}
				Endif
		EndIf

		oModel:DeActivate()
		oModel:Destroy()

	Endif

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLtGrNT4
Função para gerar andamento


@param idFu - Identificação do Follow-up
@param cText - Descrição para o Andamento

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Function JWsLtGrNT4(idFu, cText)
Local oMMaster := Nil
Local oModel   := Nil
Local cCajuri  := JurGetDados('NTA',1,xFilial('NTA') + idFu,  'NTA_CAJURI')
Local cTipo    := JurGetDados('NTA',1,xFilial('NTA') + idFu,  'NTA_CTIPO')
Local cAto     := JurGetDados('NQS',1,xFilial('NQS') + cTipo, 'NQS_CSUGES')
Local cMsg     := ''
Local aRet     := {.T.,''}

Default cText    := JurGetDados('NTA',1,xFilial('NTA') + idFu,  'NTA_DESC')

	cText := STR0013 + Iif(!Empty(cText), ': ' + cText,"")
	oMMaster := FWLoadModel("JURA100")
	oMMaster:SetOperation( 3 )
	oMMaster:Activate()

	oModel := oMMaster:GetModel( 'NT4MASTER' )
	oModel:SetValue('NT4_CAJURI', cCajuri )  //Seta o data do andamento
	oModel:SetValue('NT4_DTANDA', Date() )   //Seta o data do andamento
	oModel:SetValue('NT4_CATO', cAto )       //Seta o ato processual
	oModel:SetValue('NT4_DESC', cText )      //Seta texto do andamento
	oModel:SetValue('NT4_DTINCL', Date() )   //Seta o data de inclusao
	oModel:SetValue('NT4_USUINC', 'Admin' )  //Seta o usuário de inclusão
	oModel:SetValue('NT4_DTALTE', Date() )   //Seta a data de alteracao
	oModel:SetValue('NT4_USUALT', 'Admin' )  //Seta o usuário de alteração	
		
	If  !( oMMaster:VldData() )
		Conout(STR0020 + STR0025 + oMMaster:GetErrorMessage()[6])
		cMsg := STR0020 + STR0025 + oMMaster:GetErrorMessage()[6] //"JurRestSyncFollowUp: Problema na validação do andamento! Erro: "
		aRet := {.F.,cMsg}
	EndIf

	If !( oMMaster:CommitData() )
		Conout(STR0020 + STR0026 + oMMaster:GetErrorMessage()[6])
		cMsg := STR0020 + STR0026 + oMMaster:GetErrorMessage()[6] // "JurRestSyncFollowUp: Problema no commit do andamento! Erro: "
		aRet := {.F.,cMsg}
	EndIf
	
	oModel:DeActivate()
	oModel:Destroy()
	
Return aRet	


//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLtGtNTE(cFollowup)
Retorna um array com os participantes responsáveis pelo Fup

@param cFollowup

@Return	aSigla  array de participantes responsáveis pelo FUP.

@author Beatriz Gomes
@since 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLtGtNTE(cFollowup) 
Local aSigla := {}
Local cSQL   := ''
Local aArea  := GetArea()
Local cAlias := GetNextAlias()

	cSQL  := "SELECT RD0.RD0_SIGLA, "
	cSQL  +=       " RD0.RD0_NOME, "
	cSQL  +=       " RD0.RD0_EMAIL, "
	cSQL  +=       " RD0.RD0_FONE "
	cSQL  += " FROM "+ RetSqlname('NTE') +" NTE INNER JOIN " + RetSqlname('RD0') + " RD0 ON (NTE.NTE_CPART = RD0.RD0_CODIGO) "
	cSQL  += " WHERE NTE.D_E_L_E_T_ = ' ' " 
	cSQL  += " AND NTE.NTE_FILIAL = '" + xFilial('NTA') + "' "
	cSQL  += " AND NTE.NTE_CFLWP  = '" + cFollowup + "' " 
	cSQL  += " AND RD0.D_E_L_E_T_ = ' ' " 
	cSQL  += " AND RD0.RD0_FILIAL = '" + xFilial('RD0') + "' "
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
	  	aAdd( aSigla, { (cAlias)->RD0_SIGLA,(cAlias)->RD0_NOME, (cAlias)->RD0_FONE,(cAlias)->RD0_EMAIL} )
		(cAlias)->( dbSkip() )
	End
	
	(cAlias)->( dbcloseArea() )
	
	RestArea(aArea)
Return aSigla

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLtGtNSY(cCajuri)
Retorna um array com os pedidos/objetos relacionados ao processo 


@Return	aPedido array com as informações necessárias para visualização do pedido/objeto

@author Beatriz Gomes
@since 24/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLtGtNSY(cCajuri) 
local aPedido := {}
Local cSQL    := ''
Local aArea   := GetArea()
Local cAlias  := GetNextAlias()
	
	cSQL  := "SELECT NSP.NSP_DESC TIPO, "
	cSQL  +=       " NQ7.NQ7_DESC PROG, "
	cSQL  +=       " ROUND(NSY.NSY_PEVLRA,2) VALOR "
	cSQL  += " FROM "+ RetSqlName('NSY') + " NSY "
	cSQL  += " LEFT JOIN " + RetSqlName('NSP') + " NSP ON (NSP.NSP_COD  = NSY.NSY_CPEVLR "
	cSQL  +=        " AND NSP.D_E_L_E_T_ = ' ') "
	cSQL  += " LEFT JOIN " + RetSqlName('NQ7') + " NQ7 ON (NQ7.NQ7_COD  = NSY.NSY_CPROG "
	cSQL  +=        " AND NSP.D_E_L_E_T_ = ' ') "
	cSQL  += " WHERE NSY.NSY_CAJURI = '" + cCajuri + "'  AND NSY.D_E_L_E_T_ = ' '"
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
		aAdd( aPedido, { (cAlias)->TIPO, (cAlias)->PROG, (cAlias)->VALOR} )
		(cAlias)->( dbSkip() )
	End
	
	(cAlias)->( dbcloseArea() )
	
	RestArea(aArea)

Return aPedido

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLtGtNT9(cFollowup)
Retorna um array com os envolvidos com o Fup

@param cFollowup 

@Return	aEnvol array de envolvidos.

@author Beatriz Gomes
@since 29/06/17
@version 1.0t
/*/
//-------------------------------------------------------------------
Function JWsLtGtNT9(cCajuri) 
Local aEnvol := {}
Local cSQL   := ''
Local aArea  := GetArea()
Local cAlias := GetNextAlias()
	
	cSQL  := "SELECT NT9.NT9_NOME, NQA.NQA_DESC, NT9.NT9_TELEFO, NT9.NT9_EMAIL "
	cSQL  += "FROM "+ RetSqlname('NT9') +" NT9 INNER JOIN " + RetSqlname('NQA') +" NQA ON (NQA.NQA_COD = NT9.NT9_CTPENV)"
	cSQL  += " WHERE NT9.D_E_L_E_T_ = ' ' "
	cSQL  += " AND NT9.NT9_FILIAL = '" + xFilial('NT9') + "' "
	cSQL  += " AND NT9.NT9_CAJURI = '" + cCajuri + "' " 
	cSQL  += " AND NT9.NT9_TIPOEN = '3'" 
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
      aAdd( aEnvol, { (cAlias)->NT9_NOME,(cAlias)->NQA_DESC, (cAlias)->NT9_TELEFO, (cAlias)->NT9_EMAIL} )
      (cAlias)->( dbSkip() )
	End
	
	(cAlias)->( dbcloseArea() )
	
	RestArea(aArea)
Return aEnvol

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLtGtNUM(cFollowup)
Retorna um array com os documentos anexados ao Followup

@param cFollowup 

@Return	aEnvol array de envolvidos.

@author Beatriz Gomes
@since 30/06/17
@version 1.0t
/*/
//-------------------------------------------------------------------
Function JWsLtGtNUM(cFup) 

Local aDoc     	 := {}
Local cSQL     	 := ''
Local aArea    	 := GetArea()
Local cAlias   	 := GetNextAlias() 
Local cMvJDocume := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))

	// Clausula Select ---------------------------------------------------------------------------------------
	cQuerySelect := "SELECT NUM_DOC, "
	cQuerySelect +=        "NUM_EXTEN, "
	cQuerySelect +=        "NUM.NUM_COD "
	
	// Clausula From -----------------------------------------------------------------------------------------
	cQueryFrom := "FROM " + RetSqlName('NUM') + " NUM "
	
	If cMvJDocume == "3"
		cQueryWhere := "WHERE NUM.NUM_CENTID = '" + cFup + "' " 
	Else
		cQueryWhere := "WHERE NUM.NUM_CENTID = '" + xFilial('NUM') + cFup + "' " 
	EndIf	
	
	cQueryWhere +=  " AND (NUM.NUM_ENTIDA = 'NTA') "
	cQueryWhere +=  " AND (NUM.D_E_L_E_T_ = '') "
	
	cSQL := cQuerySelect + cQueryFrom + cQueryWhere  
	cSQL := ChangeQuery(cSQL)

	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
      aAdd( aDoc, { (cAlias)->NUM_DOC, (cAlias)->NUM_EXTEN,(cAlias)->NUM_COD} )
      (cAlias)->( dbSkip() )
	End
	
	(cAlias)->( dbcloseArea() )
	
	RestArea(aArea)
Return aDoc
