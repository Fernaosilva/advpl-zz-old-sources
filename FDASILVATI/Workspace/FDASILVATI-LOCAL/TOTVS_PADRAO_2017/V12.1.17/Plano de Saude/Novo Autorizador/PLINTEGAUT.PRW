#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TopConn.ch"

#DEFINE LOG_AUDITORIA_NOVO_AUTORIZADOR "auditoria_novo_autorizador.log"

/*/{Protheus.doc} PLJBAUDAUT

Função que chama o Job de comunicação para atualizar o status do parecer da auditoria no novo autorizador
@paramc aGuias		Formato Guias da B53 { B53_ALIMOV, B53_RECMOV }

@author Karine Riquena Limp
@since 03/04/2018
/*/
Function PLJBAUDAUT(aGuias)
	Default aGuias := {}
	startJob("PLINAUTAUD", getEnvServer(), .f., cEmpAnt, cFilAnt, aGuias)
Return

/*/{Protheus.doc} PLINAUTAUD

Job de comunicação para atualizar o status do parecer da auditoria no novo autorizador

@paramc cEmp		Empresa que iniciou o JOB
@paramc cFil		Filial que iniciou o JOB
@paramc aGuias		Formato Guias da B53 { B53_ALIMOV, B53_RECMOV }

@author Karine Riquena Limp
@since 03/04/2018
/*/
Function PLINAUTAUD(cEmp,cFil,aGuias)

	Local cQuery := ""
	Local cAliasTemp := ""
	Local cJson  := ""
	Default aGuias := {}

	RpcSetType(3)
	RpcSetEnv(cEmp, cFil,,,'PLS',,)

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLINTEGAUT: EXECUÇÃO FUNÇÃO DE COMUNICAÇÃO",LOG_AUDITORIA_NOVO_AUTORIZADOR)

	if empty(aGuias)

		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLINTEGAUT: FUNÇÃO CHAMADA VIA SCHEDULE",LOG_AUDITORIA_NOVO_AUTORIZADOR)
		cAliasTemp := GetNextAlias()
		cQuery := " SELECT "
		cQuery += " B53_ALIMOV,"
		cQuery += " B53_RECMOV "
		cQuery += "	FROM " + RetSqlName("B53")
		cQuery += "	WHERE B53_FILIAL = '" + xFilial("B53") + "' "
		cQuery += "			AND B53_ORIMOV = '6' " //origem novo autorizador
		cQuery += "			AND B53_SITUAC = '1' " //guia analisada
		cQuery += "			AND B53_COMAUT != '1' " //não comunicada com o novo autorizador
		cQuery += " 		AND D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTemp,.F.,.T.)

		While !(cAliasTemp)->(Eof())
			aAdd(aGuias, {(cAliasTemp)->B53_ALIMOV, (cAliasTemp)->B53_RECMOV})
			(cAliasTemp)->(dbSkip())
		EndDo

		(cAliasTemp)->(dbCloseArea())

	endIf


	if !empty(aGuias)
		cJson := PLJSONAUD(aGuias)
		PLCOAUDAUT(PLSINTPAD(), cJson)

		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLINAUTAUD: FIM DO PROCESSO", LOG_AUDITORIA_NOVO_AUTORIZADOR)
	endIf


Return

/*/{Protheus.doc} PLJSONAUD

Cria o JSON de comunicação para o REST do autorizador

@paramc aGuias		Formato Guias da B53 { B53_ALIMOV, B53_RECMOV }

@return cJson Retorna a string do json de comunicação

@author Karine Riquena Limp
@since 03/04/2018
/*/
static Function PLJSONAUD(aGuias)

	Local cAlias := ""
	Local cJson := ""
	Local nI   := 1
    Local nJ   := 1
	Local cRecno := ""
	local oObjGuias := JsonObject():new()
	Local cPadBkp := ""
	Local aTabDup := PlsBusTerDup(SuperGetMv("MV_TISSCAB", .F. ,"87"))
	Default aGuias := {}

    oObjGuias['guias'] := {}

	for nI := 1 to len(aGuias)

		aAdd(oObjGuias['guias'], JsonObject():new())
		cAlias := aGuias[nI][1]
		cRecno := aGuias[nI][2]
		nJ := 1
		(cAlias)->(dbGoTo(val(cRecno)))
		oObjGuias['guias'][nI]['numeroGuia'] := alltrim(&(cAlias + "->" + cAlias + "_GUIPRE"))
		oObjGuias['guias'][nI]['tipoGuia'] := PLTPGUIAUT(&(cAlias + "->" + cAlias + "_TIPGUI"))
		oObjGuias['guias'][nI]['procedimentos'] := {}

		B72->(dbSetOrder(1))

        if B72->(msSeek(xFilial("B72") + cAlias + cRecno))

            while !B72->(eof()) .and. xFilial("B72") + (cAlias + cRecno) == B72->(B72_FILIAL + B72_ALIMOV + B72_RECMOV)

                aAdd(oObjGuias['guias'][nI]['procedimentos'],  JsonObject():new())
				cPadBkp := PLSGETVINC("BTU_CDTERM", "BR4", .F., "87",  alltrim(B72->B72_CODPAD) ,.T.)
				oObjGuias['guias'][nI]['procedimentos'][nJ]['codigo'] := PLSGETVINC("BTU_CDTERM", "BR8", .F., cPadBkp,  Alltrim(AllTrim(B72->B72_CODPAD)+AllTrim(B72->B72_CODPRO)), .F. ,aTabDup, @cPadBkp)
				oObjGuias['guias'][nI]['procedimentos'][nJ]['tabela'] := cPadBkp
				oObjGuias['guias'][nI]['procedimentos'][nJ]['status'] := iif(B72->B72_PARECE == "0", "1", "0")
				oObjGuias['guias'][nI]['procedimentos'][nJ]['qtdAutorizada'] := B72->B72_QTDAUT
				oObjGuias['guias'][nI]['procedimentos'][nJ]['parecer'] := alltrim(B72->B72_OBSANA)
                nJ++
				B72->(dbSkip())

			endDo

		endIf

	next nI

	cJson := oObjGuias:toJson()
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLJSONAUD: JSON GERADO PARA COMUNICAÇÃO: ",LOG_AUDITORIA_NOVO_AUTORIZADOR)
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLJSONAUD: " + cJson,LOG_AUDITORIA_NOVO_AUTORIZADOR)

Return cJson

/*/{Protheus.doc} PLTPGUIAUT

Retorna o tipo de guia de acordo com o que o autorizador precisa

@paramc cTipGui		Tipo de guia no protheus

@return nTipGui 	Retorna o tipo de guia para o autorizador

@author Karine Riquena Limp
@since 10/04/2018
/*/
static Function PLTPGUIAUT(cTipGui)

	Local nTipGui := 0

	 DO CASE
		CASE cTipGui == "01"
			nTipGui := 1
		CASE cTipGui == "02"
			nTipGui := 2
	END CASE


Return nTipGui

/*/{Protheus.doc} PLCOAUDAUT

Comunica o PLS com o novo autorizador

@paramc cCodOpe		Código da operadora para pegar o endpoint do autorizador
@paramc cJson		JSON que será enviado para o autorizador

@author Karine Riquena Limp
@since 03/04/2018
/*/
static Function PLCOAUDAUT(cCodOpe, cJson)

	Local cEndPoint := Posicione("BA0", 1, xFilial("BA0")+cCodOpe, "BA0_ENDPOI")
	Local oRestClient := NIL
	Local cResponse := ""
	Local oJsonParser := JsonParser():New()
	Local hMap    := nil
	Local lOk	:= .F.
	Local cMsg := ""
	Local aHeader := {}
	Local lSuccess := .F.

	if !empty(cEndPoint)

		 oRestClient := FWRest():New(cEndPoint)

        // o Path completo do endpoint já vai vir da operadora,
        // passo uma string em branco pois dentro do FWREST é feita a concatenação do host+path
        // se o path estiver NIL vai ocorrer error.log
        oRestClient:setPath("")
        oRestClient:SetPostParams(cJson)
		aAdd(aHeader,'Content-Type: application/json')
		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLCOAUDAUT: INÍCIO DE COMUNICAÇÃO COM O AUTORIZADOR ",LOG_AUDITORIA_NOVO_AUTORIZADOR)

		If oRestClient:Post(aHeader)
			cResponse := oRestClient:GetResult()
			oJsonParser:setJson(cResponse)
			hMap := oJsonParser:parseJson()
			if hMap:get("success",@lOk) .and. !lOk
				hMap:get("msgError",@cMsg)
				PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLCOAUDAUT: COMUNICAÇÃO FALHOU ERRO: " + cMsg,LOG_AUDITORIA_NOVO_AUTORIZADOR)
			Else
				lSuccess := .T.
				PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLCOAUDAUT: COMUNICAÇÃO OBTEVE ÊXITO", LOG_AUDITORIA_NOVO_AUTORIZADOR)
				PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLCOAUDAUT: RESPOSTA DO AUTORIZADOR: " + cResponse, LOG_AUDITORIA_NOVO_AUTORIZADOR)
				PLATUCOB53(cResponse)
			endIf
		Else
			PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLCOAUDAUT: COMUNICAÇÃO FALHOU ERRO: " + oRestClient:GetLastError(),LOG_AUDITORIA_NOVO_AUTORIZADOR)
		EndIf

	else
		PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLCOAUDAUT: ENDPOINT NÃO CONFIGURADO PARA A OPERADORA",LOG_AUDITORIA_NOVO_AUTORIZADOR)
	endIf


Return lSuccess

/*/{Protheus.doc} PLCOAUDAUT

Comunica o PLS com o novo autorizador

@paramc cCodOpe		Código da operadora para pegar o endpoint do autorizador
@paramc cJson		JSON que será enviado para o autorizador

@author Karine Riquena Limp
@since 03/04/2018
/*/
static Function PLATUCOB53(cResponse)

	Local nI := 0
	Local nTamSucesso := 0
	Local nTamInvalido := 0
	Local aArea	:= getArea()
	Local oResponse := JsonObject():New()
	Local cNumGuia := ""
	Local cErroGuia := ""
	Local cRecno := 0
	Local cAlias := ""
	Local lFound := .F.

	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLATUCOB53: ATUALIZANDO REGISTRO NA AUDITORIA ", LOG_AUDITORIA_NOVO_AUTORIZADOR)

	oResponse:fromJSON(cResponse)

	if valtype(oResponse['guias']) != "U"

		B53->(dbSetOrder(4))
		BEA->(dbSetOrder(24))
		BE4->(dbSetOrder(17))

		if valtype(oResponse['guias']['guiasSucesso']) != "U"
			nTamSucesso := Len(oResponse['guias']['guiasSucesso'])

			for nI := 1 to nTamSucesso

				BEA->(dbGoTop())
				cNumGuia := oResponse['guias']['guiasSucesso'][nI]['numeroGuia']
				lFound := .F.

				PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLATUCOB53: Nº GUIA PRESTADOR RETORNADO PELO AUTORIZADOR: " + cNumGuia, LOG_AUDITORIA_NOVO_AUTORIZADOR)

				if BEA->(MsSeek(xFilial("BEA")+cNumGuia))

					cRecno := allTrim(str(BEA->(RECNO())))
					cAlias := "BEA"
					lFound := .T.
					PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLATUCOB53: GUIA ENCONTRADA NA BEA: " + BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT), LOG_AUDITORIA_NOVO_AUTORIZADOR)

				else

					BE4->(dbGoTop())

					if BE4->(MsSeek(xFilial("BE4")+cNumGuia))

						cRecno := allTrim(str(BE4->(RECNO())))
						cAlias := "BE4"
						lFound := .T.
						PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLATUCOB53: GUIA ENCONTRADA NA BE4: " + BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT), LOG_AUDITORIA_NOVO_AUTORIZADOR)

					endIf

				endIf

				if lFound

					B53->(dbGoTop())

					if B53->(MsSeek(xFilial("B53") + cAlias + cRecno))
						PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLATUCOB53: GUIA ENCONTRADA NA AUDITORIA: " + cNumGuia, LOG_AUDITORIA_NOVO_AUTORIZADOR)
						B53->(RecLock("B53",.F.))
							B53->B53_COMAUT := '1'
						B53->(MsUnLock())
					else
						PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLATUCOB53: GUIA NÃO ENCONTRADA NA AUDITORIA: " + cNumGuia, LOG_AUDITORIA_NOVO_AUTORIZADOR)
					endIf

				else

					PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLATUCOB53: GUIA RETORNADA PELO AUTORIZADOR NÃO ENCONTRADA: " + cNumGuia, LOG_AUDITORIA_NOVO_AUTORIZADOR)

				endIf

			next nI

		endIf

		if valtype(oResponse['guias']['guiasInvalidas']) != "U"
			nTamInvalido := Len(oResponse['guias']['guiasInvalidas'])
			for nI := 1 to nTamInvalido
				cNumGuia := oResponse['guias']['guiasInvalidas'][nI]['numeroGuia']
				cErroGuia := oResponse['guias']['guiasInvalidas'][nI]['msgError']
				PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] PLATUCOB53: Guia " + cNumGuia + " inválida. (";
				 + cErroGuia + ")" ,LOG_AUDITORIA_NOVO_AUTORIZADOR)
			next nI
		endIf

	endIf

	restArea(aArea)

Return
