#Include 'Protheus.ch'
#Include 'SMIMPEXTR.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.CH"

#DEFINE MVCMODEL "SMIMPEXTR"
#DEFINE ENTITY "Z21"

Static nDias

/*/{Protheus.doc} SMIMPEXTR
Importação do arquivo de extrato

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SMIMPEXTR()
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
CarTpTit()

Return SmMVCBrw(ENTITY, STR0001, menudef())

Static Function modeldef()
Local oModel := SmModelDef(ENTITY, MVCMODEL, {|o| prevalid(o)}, {|o| posvalid(o)}, {|o| commit(o)}, /*bCancel*/, {|o| preactive(o) })
Local oStruZ22 := FWFormStruct(1, "Z22")
Local oStruZ23 := FWFormStruct(1, "Z23")

oModel:AddGrid("Z22DETAIL", "Z21MASTER", oStruZ22, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/)
oModel:SetRelation("Z22DETAIL", { { "Z22_FILIAL", "xFilial('Z22')" }, { "Z22_CODIGO", "Z21_CODIGO" } }, Z22->(IndexKey(1)))
oModel:GetModel( "Z22DETAIL" ):SetUniqueLine({"Z22_ITEM" })
oModel:GetModel( "Z22DETAIL" ):SetNoInsertLine(.T.) //Bloqueia a inserção de linha
oModel:GetModel( "Z22DETAIL" ):SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha

oModel:AddGrid("Z23DETAIL", "Z22DETAIL", oStruZ23, {|o, n, c| VldLinePre(o, n, c) },  {|o| VldDet(o)}, /*bCarga*/)
oModel:SetRelation("Z23DETAIL", { { "Z23_FILIAL", "xFilial('Z23')" }, { "Z23_CODIGO", "Z21_CODIGO" }, { "Z23_ITEM", "Z22_ITEM" } }, Z23->(IndexKey(1)))
oModel:GetModel( "Z23DETAIL" ):SetUniqueLine({"Z23_DETALH" })
oModel:GetModel( "Z23DETAIL" ):SetOptional(.T.)

Return oModel

Static Function ViewDef()
Local oView := SmViewDef(ENTITY, FWLoadModel(MVCMODEL))
Local oStruZ22 := FWFormStruct(2, "Z22")
Local oStruZ23 := FWFormStruct(2, "Z23")

oView:AddGrid(  "VIEW_Z22", oStruZ22, "Z22DETAIL" )
oView:AddIncrementField("VIEW_Z22","Z22_ITEM")

oView:AddGrid(  "VIEW_Z23", oStruZ23, "Z23DETAIL" )
oView:AddIncrementField("VIEW_Z23","Z23_DETALH")

oView:CreateHorizontalBox( "SUPERIOR", 	24 ) // Box superior
oView:CreateHorizontalBox( "INFERIOR1", 38 ) // Box Itens
oView:CreateHorizontalBox( "INFERIOR2", 38 ) // Box Detalhes

oView:SetOwnerView( "VIEW_Z21"	    , "SUPERIOR"  )  // Cabeçalho
oView:SetOwnerView( "VIEW_Z22"	    , "INFERIOR1" )  // Itens
oView:SetOwnerView( "VIEW_Z23"	    , "INFERIOR2" )  // Bandeira

Return oView

Static Function menudef()
Local aRet := SmMenuDef(MVCMODEL, .F., .T., .T.)

ADD OPTION aRet TITLE 'Importar extrato'    ACTION 'SmExtrFile()'  OPERATION 3 ACCESS 0 //"Importar extrato"

Return aRet

//Função chamada antes do modelo ser ativado, que decidirá se ele pode ou não ser
Static Function preactive(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()

If nOper == MODEL_OPERATION_DELETE
	If Z21->Z21_STATUS == "2"
		SmHelp(2, "deletionDenied", "Extrato finalizado!", "Não se pode excluir extratos finalizados")
		lRet := .F.
	ElseIf !CheckItems()
		SmHelp(2, "deletionDenied", "Alguns itens já foram finalizados!", "Caso queira encerrar este extrato, cancele os demais itens")
		lRet := .F.
	EndIf
ElseIf nOper == MODEL_OPERATION_UPDATE
	SmUpdImpExtr(Z21->Z21_CODIGO)
EndIf

Return lRet

//Checa se há algum item finalizado
Static Function CheckItems()
Local lRet := .T.

#IFDEF TOP
	Local nSelect := Select()
	Local cSQL    := "SELECT TOP 1 Z22_CODIGO FROM Z22 WHERE " + SmSubRegFil("Z22", xFilial("Z22"))
	cSQL += " and Z22_CODIGO = " + any2dbStr(Z21->Z21_CODIGO)
	cSQL += " and Z22_STATUS = '2'"

	SmSqlExec(cSQL, "Z22")
	lRet := !smHasResult()
	dbCloseArea()
	dbSelectArea(nSelect)
#ELSE
	lRet := XSELECT #(.F.) FROM (TAB Z22 ;
				WHERE Z22_FILIAL == ?xFilial("Z22")? ;
					.and. Z22_CODIGO == ?Z21->Z21_CODIGO? ;
					.and. Z22_STATUS = "2" ;
				) TOP 1
	Default lRet := .T.
#ENDIF

Return lRet

//Pré validação do modelo MASTER
Static Function prevalid(oModel)
Local nOper := oModel:GetOperation()
//Local oCab := oModel:GetModel("Z21MASTER")
//Local oIte := oModel:GetModel("Z22DETAIL")
//Local oDet := oModel:GetModel("Z23DETAIL")
//Local nI, nJ

If nOper == MODEL_OPERATION_UPDATE
	/*
	#IFDEF TOP
		Local cTmp, cItem, cSQL
		Local nSelect := Select()
		Local cWhere := " and "	+ SmSubRegFil("Z23", xFilial("Z23"))
	
		cWhere += " and Z23_ITEM IN (SELECT Z22_ITEM FROM Z22 WHERE " + SmSubRegFil("Z22", xFilial("Z22"))
		cWhere += " and Z23_CODIGO = Z22_CODIGO and Z22_STATUS != '2')"
		cWhere += " and Z22_CODIGO = " + Any2dbStr(oCab:GetValue("Z21_CODIGO"))
	
		cSQL := "SELECT E1_SALDO TMP_SALDO, Z23_ITEM, Z23_DETALH FROM SE1 INNER JOIN Z23"
		cSQL += " ON E1_FILIAL = Z23_FILIAL and E1_NUM = Z23_NUM"
		cSQL += " and E1_PARCELA = Z23_PARCEL and E1_TIPO = Z23_TIPO"
		cSQL += " and E1_PESSOA = Z23_PESSOA and E1_SERIE = Z23_SERIE"
		cSQL += " and E1_FILORIG = Z23_FILORI WHERE " + SmSubRegFil("SE1", xFilial("SE1"))
		cSQL += cWhere
		cSQL += " UNION SELECT E2_SALDO TMP_SALDO, Z23_ITEM, Z23_DETALH FROM SE2 INNER JOIN Z23"
		cSQL += " ON E2_FILIAL = Z23_FILIAL and E2_NUM = Z23_NUM"
		cSQL += " and E2_PARCELA = Z23_PARCEL and E2_TIPO = Z23_TIPO"
		cSQL += " and E2_PESSOA = Z23_PESSOA and E2_SERIE = Z23_SERIE"
		cSQL += " and E2_FILORIG = Z23_FILORI WHERE " + SmSubRegFil("SE2", xFilial("SE2"))
		cSQL += cWhere
		cSQL += " ORDER BY Z23_ITEM, Z23_DETALH"
	
		cTmp := SmSQLExec(cSQL)
		nI := 1
		While !Eof()
			cItem := Z23_ITEM
			While nI <= oIte:GetQtdLine() .And. oIte:GetValue("Z22_ITEM", nI) != cItem
				nI++
			EndDo
			If nI <= oIte:GetQtdLine()
				oIte:GoLine(nI)
				nJ := 1
				SCAN WHILE Z23_ITEM == cItem
					While nJ <= oDet:GetQtdLine() .And. oDet:GetValue("Z22_DETALH", nJ) != Z23_DETALH
						If oIte:GetValue("Z22_STATUS") != "2" ;
							.And. oDet:GetValue("Z23_ACAO") != "3"
							//Se o Select não encontrou e não for nova conta (3), o título foi removido
							oDet:DeleteLine(nJ)
						EndIf
						nJ++
					EndDo
					If nJ <= oDet:GetQtdLine()
						If TMP_SALDO == 0
							//Se o saldo está zerado, remove-se a associação
							oDet:DeleteLine(nJ)
						Else
							//Atualizar o Saldo, se o título sofreu alteração
							If oDet:GetValue("Z23_VLRORI", nJ) != TMP_SALDO
								oDet:SetValue("Z23_VLRORI", TMP_SALDO, nJ)
							EndIf
							//Atualizar o valor, se o título sofreu alteração e o valor está maior que o disponível
							If oDet:GetValue("Z23_VALOR", nJ) > TMP_SALDO
								oDet:SetValue("Z23_VALOR", TMP_SALDO, nJ)
							EndIf
						EndIf
					Else
						Exit
					EndIf
				ENDSCAN
			Else
				Exit
			EndIf
			dbSelectArea(cTmp)
		EndDo
		oIte:GoLine(1)
		dbCloseArea()
		dbSelectArea(nSelect)
	#ENDIF
	*/
EndIf

Return .T.

//Pós validação do modelo MASTER
Static Function posvalid(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()
Local oCab       := oModel:GetModel("Z21MASTER")
Local oIte       := oModel:GetModel("Z22DETAIL")
Local oDet       := oModel:GetModel("Z23DETAIL")
Local lPending   := .F.
Local nSum
Local nI, nJ

If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT
	For nI := 1 to oIte:GetQtdLine()
		oIte:GoLine(nI)
		If  concluding(oIte, nOper)
			nSum := 0
			For nJ := 1 to oDet:GetQtdLine()
				If !oDet:IsDeleted(nJ)
					If Empty(oDet:GetValue("Z23_ACAO", nJ))
						SmHelp(2, "invalidValue", "Valor para ação inválido", "Ação não pode estar em branco")
						lRet := .F.
						Exit
					Else
						nSum += oDet:GetValue("Z23_VALOR", nJ)
					EndIf
				EndIf
			Next
			If !lRet
				Exit
			ElseIf nSum != Abs(oIte:GetValue("Z22_VALOR"))
				SmHelp(2, "invalidValue", "Soma total de contas diferente do item de extrato", "A soma do valor de cada ação a ser tomada para os itens de extrato deve ser igual ao valor do item")
				lRet := .F.
			EndIf
		EndIf
		lPending := lPending .Or. (oIte:GetValue("Z22_STATUS") == "1")
	Next
	oIte:GoLine(1)
	If lRet
		oCab:LoadValue("Z21_STATUS", IIF(lPending, "1", "2"))
	EndIf
EndIf

Return lRet

//Função chamada ao gravar os registros
Static Function commit(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()
Local lRetCommit

If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT
	lRetCommit := FWFormCommit(oModel, {|o| _Before(o, nOper, @lRet) }, {|o| _After(o, nOper, @lRet) })
	lRet := lRet .And. lRetCommit
Else
	lRet := FWFormCommit(oModel)
EndIf

Return lRet

//Função chamada pelo fwformcomit, log antes de salvar qlqr registro do modelo
Static Function _Before(oFW, nOper, lRet)
Local oView

If oFW:GetId() == "Z22DETAIL" //Irá entrar neste if para cada item de Z22DETAIL
	If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT
		If oFW:GetValue("Z22_STATUS") == "2"
			If concluding(oFW, nOper)
				If !FechaExtrato(oFW)
					DisarmTransaction() //Para abortar o MVC e desfazer tudo o que foi feito em banco
					nAux := FWViewActive()
					lRet := .F.
					ConOut("Não foi possível concluír a operação")
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Não foi possível concluír a operação"
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

//Esta função determina se determinado item de extrato não estava concluído e, caso a persistência ocorra, passará a estar
Static function concluding(oFW, nOper)
Local lRet := oFW:GetValue("Z22_STATUS") == "2"
Local cChave

If lRet .And. nOper == MODEL_OPERATION_UPDATE
	cChave := oFW:GetValue("Z22_CODIGO") + oFW:GetValue("Z22_ITEM")
	lRet := (Posicione("Z22", 1, cChave, "Z22_STATUS") != "2") //Não pode já estar concluído desde antes
EndIf

Return lRet

//Função chamada pelo fwformcommit, após cada salvamento de um modelo do mvc
Static Function _After(oFW, nOper, lRet)

Return lRet

/*/{Protheus.doc} SmExtrREST
Função para importar um arquivo de extrato, a partir do REST

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SmExtrREST()
Local lRet := .T.
Local oDados := SmRestContent()
Local cContent := oDados[#"fileContent"]
Local cMD5     := oDados[#"fileMD5"]
Local aBankid := oDados[#"bankId"]
Local cBco
Local cAgencia
Local cConta

If Empty(cContent)
	SmHelp(2, "InvalidContent", "content não informado!", "")
	lRet := .F.
EndIf

If lRet
	If Empty(cMD5) .Or. Upper(MD5(cContent, 2)) != Upper(cMD5)
		SmHelp(2, "InvalidMD5", "MD5 não bate com o conteúdo!", "")
		lRet := .F.
	Else
		cContent := Decode64(cContent)
	EndIf 
EndIf

If lRet .and. Empty(cContent)
	SmHelp(2, "InvalidContent", "content não é um conteúdo em base64 válido!", "")
	lRet := .F.
Else
	aBankid := SmParentKey(aBankid, "bank")
	cBco := aBankid[1]
	cAgencia := aBankId[2]
	cConta := aBankid[3]

	dbSelectArea("SA6")
	dbSetOrder(1)
EndIf

If lRet .And. !dbSeek(xFilial("SA6") + cBco + cAgencia + cConta)
	SmHelp(2, "NotFound", "Não foi encontrado registro correspondente a esta chave (bankId)!", "")
	lRet := .F.
EndIf

dbSelectArea("Z21")
lRet := lRet .and. SmAddImpExtr(cContent, .T., .F., cBco, cAgencia, cConta)

Return lRet

/*/{Protheus.doc} SmExtrFile
Função para importar um arquivo de extrato, a partir do menu do first

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SmExtrFile()
Local lRet := .T.
Local cFile := cGetFile("Arquivos OFC | *.OFC | Arquivo OFX | *.OFX |", "Abrir",,,.T.)

If !Empty(cFile) .And. File(cFile)
	lRet := SmAddImpExtr(cFile, .F., .T.)
EndIf

Return lRet

/*/{Protheus.doc} SmAddImpExtr
Função que transforma um arquivo de extrato em registros da Z21, Z22 e Z23

@param cFile, character, nome ou conteúdo do arquivo de extrato
@param lMem, boolean, true se cFile for o conteúdo do arquivo e falso se for o nome
@param lInterface, boolean, determina se o Sistema deverá exibir interface visual antes de salvar os dados

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SmAddImpExtr(cFile, lMem, lInterface, cBco, cAgencia, cConta)
Local cError
Local aJson := SmExtr2Json(cFile, @cError, lMem)
Local lRet  := Empty(cError)
Local oModel
Default lInterface := .F.

If lRet
	oModel := FWLoadModel("SMIMPEXTR")
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	
	If !oModel:Activate()
		lRet := .F.
	EndIf

	If lRet .And. !_fillCab(oModel, aJson, cBco, cAgencia, cConta)
		lRet := .F.
	EndIf
	
	If lRet .and. !_fillItems(oModel, aJson)
		lRet := .F.
	EndIf

	If lRet
		If lInterface
			FWExecView("Incluir", MVCMODEL, MODEL_OPERATION_INSERT, , , , , , , , , oModel)
		Else
			If lRet .And. !oModel:VldData()
				lRet := .F.
			EndIf

			oModel:CommitData()
			oModel:Deactivate()
			SmRestResponse('{"id":' + SmTrimJson(Z21->Z21_CODIGO) + '}')
		EndIf
	Else
		If lInterface
			cError := oModel:GetErrorMessage()
			SmHelp(2, cError[5], cError[6], cError[7])
		EndIf
		oModel:Deactivate()
	EndIf
Else
	SmHelp(2, "InvalidFile", "Arquivo inválido", cError)
EndIf

Return lRet

//Preenche o cabeçalho durante o processo de importação de arquivo de extrato
Static Function _fillCab(oModel, aJson, cBco, cAgencia, cConta)
Local lRet := .T.
Local oCab := oModel:GetModel("Z21MASTER")

If !Empty(cBco) .And. !oCab:SetValue("Z21_BANCO", cBco)
	lRet := .F.
EndIf

If lRet .And. !Empty(cAgencia) .And. !oCab:SetValue("Z21_AGENCI", cAgencia)
	lRet := .F.
EndIf

If lRet .And. !Empty(cConta) .And. !oCab:SetValue("Z21_CONTA", cConta)
	lRet := .F.
EndIf

Return lRet

//Preenche os Itens durante o processo de importação de arquivo de extrato
Static Function _fillItems(oModel, aJson)
Local cItem := Repl("0", TamSX3("Z22_ITEM")[1])
Local aList
Local nLen
Local aItem
Local nI
Local lRet := .T.
Local oIte
Local nValue

//Atualiza o número de dias de tolerância
nDias      := GetMv("MV_NDIASMB")

If Empty(nDias)
	nDias := 3
EndIf

aList := aJson[#"STMTTRNS"]
If Empty(aList)
	SmHelp(2, "noItemsFound", "Não foram encontrados itens no arquivo de extrato")
Else
	nLen := Len(aList)
	
	If lRet
		oIte := oModel:GetModel("Z22DETAIL")
		oIte:SetNoInsertLine(.F.) //Libera a inserção de linha
		oIte:SetNoDeleteLine(.F.) //Libera a exclusão de linha
	
		For nI := 1 to nLen
			aItem := aList[nI]
			If nI > 1 .And. oIte:AddLine() != nI
				lRet := .F.
				Exit
			EndIf
	
			nValue := Value(aItem)
			cItem := Soma1(cItem)
			lRet := lRet .And. oIte:LoadValue("Z22_ITEM", cItem)
			If !Empty(aItem[#"FITID"])
				//Alguns bancos mandam descrições no fitid, como o bradesco.
				//para não dar estouro de campo, faz-se o left
				lRet := lRet .And. oIte:SetValue("Z22_FITID", Left(aItem[#"FITID"], TamSX3("Z22_FITID")[1]))
			EndIf
			lRet := lRet .And. oIte:SetValue("Z22_DESCRI", aItem[#"MEMO"])
			lRet := lRet .And. oIte:SetValue("Z22_VALOR", nValue)
			lRet := lRet .And. oIte:SetValue("Z22_DATA", STOD(Left(aItem[#"DTPOSTED"], 8)))
			lRet := lRet .And. oIte:LoadValue("Z22_STATUS", "1")
	
			lRet := lRet .And. Suggest(oModel, oIte)
	
			//lRet := lRet .And. oIte:VldLineData()
	
			If !lRet //Deu algum erro? Para
				Exit
			EndIf
		Next
	
		oIte:SetNoInsertLine(.T.) //Bloqueia a inserção de linha
		oIte:SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
	EndIf
EndIf

Return lRet

//Retorna o valor de um item do exrato sendo importado, positivo ou negativo, de acordo com o tipo do item
Static Function Value(aItem)
Local nRet := aItem[#"TRNAMT"]

Return nRet

//Gera as sugestões de associação, de acordo com os títulos existentes no Sistema
Static Function Suggest(oModel, oIte)
Local lRet := .T.
Local oDet := oModel:getModel("Z23DETAIL")
Local dData  := oIte:GetValue("Z22_DATA")
Local nValor := oIte:GetValue("Z22_VALOR")
Local lCredit := (nValor >= 0)
Local cItem := Repl("0", TamSX3("Z23_DETALH")[1])
Local cTmp

#IFDEF TOP
	Local cTab := IIF(lCredit, "SE1", "SE2")
	Local cPrf := FPrefix(cTab)
	Local cSQL := "SELECT "
	Local nSelect := Select()
	nValor := Abs(nValor)
	
	cSQL += cPrf + "_CODCAT CODCAT, " + cPrf + "_DESCRI DESCRI, " + cPrf + "_SALDO SALDO,"
	cSQL += cPrf + "_NUM NUM, " + cPrf + "_PARCELA PARCELA, " + cPrf + "_TIPO TIPO, " + cPrf + "_VENCTO VENCTO,"
	cSQL += cPrf + "_PESSOA PESSOA, " + cPrf + "_SERIE SERIE, " + cPrf + "_FILORIG FILORIG, " + cPrf + "_DESCRI DESCRI"
	cSQL += " FROM " + cTab + " WHERE " + SmSubRegFil(cTab, xFilial(cTab))
	cSQL += " and " + cPrf + "_SALDO = " + Any2DbStr(nValor)
	cSQL += " and " + cPrf + "_VENCREA <= " + Any2DbStr(dData + nDias)
	cSQL += " and " + cPrf + "_TIPO < 'A'"
	
	cTmp := SmSQLExec(cSQL, cTab)
	
	If SmHasResult()
		SCAN
			If !_addSugg(oDet, @cItem, CODCAT, DESCRI, SALDO, NUM, PARCELA, TIPO, PESSOA, SERIE, FILORIG, DESCRI, STOD(VENCTO), nValor)
				lRet := .F.
				Exit
			EndIf
			dbSelectArea(cTmp)
		ENDSCAN
	EndIf
	(cTmp)->(dbCloseArea())
	dbSelectArea(nSelect)
#ELSE
	Local aList
	Local aLine
	Local nI
	nValor := Abs(nValor)

	If lCredit
		aList := XSELECT #(E1_CODCAT), #(E1_DESCRI), #(E1_SALDO), #(E1_NUM), #(E1_PARCELA),;
				#(E1_TIPO), #(E1_PESSOA), #(E1_SERIE), #(E1_FILORIG), #(E1_DESCRI), #(E1_VENCTO) ;
				FROM (TAB SE1 WHERE DTOS(E1_VENCREA) <= ?pData? ;
						.And. E1_FILIAL == ?xFilial("SE1")? ;
						.And. E1_SALDO == ?pSaldo? ;
						.And. E1_TIPO < 'A' ;
					FOR aScan(aExtrato, {|aItem| aItem[3] > 0 ;
							.And. aScan(aItem[6], ;
								{|aSubIte| aTail(aSubIte) == Str(SE1->(RecNo()),10,0)}) }) == 0 ;
					ORDER 4) ;
			PARAMS {	{"pData", DTOS(dData + nDias) } ;
					,	{"pSaldo", nValor } }
	Else
		aList := XSELECT #(E2_CODCAT), #(E2_DESCRI), #(E2_SALDO), #(E2_NUM), #(E2_PARCELA),;
				#(E2_TIPO), #(E2_PESSOA), #(E2_SERIE), #(E2_FILORIG), #(E2_DESCRI), #(E2_VENCTO) ;
				FROM (TAB SE2 WHERE DTOS(E2_VENCREA) <= ?pData? ;
						.And. E2_FILIAL == ?xFilial("SE2")? ;
						.And. E2_SALDO == ?pSaldo? ;
						.And. E2_TIPO < 'A' ;
					FOR aScan(aExtrato, {|aItem| aItem[3] > 0 ;
							.And. aScan(aItem[6], ;
								{|aSubIte| aTail(aSubIte) == Str(SE2->(RecNo()),10,0)}) }) == 0 ;
					ORDER 4) ;
			PARAMS {	{"pData", DTOS(dData + nDias) } ;
					,	{"pSaldo", nValor } }
	EndIf

	For nI := 1 To Len(aList)
		aLine := aList[nI]
		If !_addSugg(oDet, aLine[1], aLine[2], aLine[3], aLine[4], aLine[5], aLine[6], aLine[7], aLine[8], aLine[9], aLine[10], aLine[11], aLine[12], nValor)
			lRet := .F.
			Exit
		EndIf
	Next
	FWFreeObj(aList)
#ENDIF

Return lRet

//Adiciona uma sugestão ao modelo
Static Function _addSugg(oDet, cItem, cCodCat, cDescri, nSaldo, cNum, cParcela, cTipo, cPessoa, cSerie, cFilOrig, cDescri, dVencto, nMaxPerm)
Local lRet := .T.
Local nLines := oDet:GetQTDLine()

If !oDet:IsEmpty()
	lRet := (oDet:AddLine() != nLines)
EndIf
cItem := Soma1(cItem)
lRet := lRet .And. oDet:LoadValue("Z23_DETALH", cItem) //LoadValue para validação não reclamar
lRet := lRet .And. oDet:LoadValue("Z23_ACAO", "1") //LoadValue para validação não reclamar
lRet := lRet .And. oDet:LoadValue("Z23_NUM", cNum)
lRet := lRet .And. oDet:LoadValue("Z23_PARCEL", cParcela)
lRet := lRet .And. oDet:LoadValue("Z23_TIPO", cTipo)
lRet := lRet .And. oDet:LoadValue("Z23_PESSOA", cPessoa)
lRet := lRet .And. oDet:LoadValue("Z23_SERIE", cSerie)
lRet := lRet .And. oDet:LoadValue("Z23_DESCRI", cDescri)
lRet := lRet .And. oDet:LoadValue("Z23_VALOR", Min(nSaldo, nMaxPerm))
lRet := lRet .And. oDet:LoadValue("Z23_VLRORI", nSaldo)
lRet := lRet .And. oDet:LoadValue("Z23_CODCAT", cCodCat)
lRet := lRet .And. oDet:LoadValue("Z23_VENCTO", dVencto)
lRet := lRet .And. oDet:LoadValue("Z23_FILORI", cFilOrig)
//lRet := lRet .And. oDet:VldLineData()

Return lRet

//Função principal da leitura do arquivo de extrato, que a transformará em um hashmap
Function SmExtr2Json(cFile, cError, lMem)
Local oReader := BufferedReader():New(cFile, IIF(!Empty(lMem), 0, nil))
Local oRet
Local cLine

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())
	If !(Left(cLine, 1) == "<") //Se não for uma linha de tag, ignora
		Loop
	EndIf
	Exit
EndDo

If cLine == "<OFC>" .Or. cLine == "<OFX>"
	oRet    := Array(#)
	_ofc(oReader, oRet, @cError, SubStr(cLine, 2, 3))
Else
	cError := "Arquivo inválido: tag OFC/OFX não encontrada"
EndIf

oReader:Close()

Return oRet

//Função responsável por escrever as propriedades do hashmap de arquivo de extrato
Static Function _ofc(oReader, oRet, cError, cEndTag)
Local lRet := .F.
Local cLine
Local oAux

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())
	If !(Left(cLine, 1) == "<") //Se não for uma linha de tag, ignora
		Loop
	EndIf
	
	If cLine == "<SIGNONMSGSRSV1>"
		oRet[#"SIGNONMSGSRSV1"] := oAux := Array(#)
		_sign(oReader, oAux, @cError)
	Elseif cLine == "<BANKACCTFROM>" .Or. cLine == "<ACCTFROM>"
		_BANKACCTFROM(oReader, oRet, @cError, SubStr(cLine, 2, Len(cLine) - 2))
	Elseif cLine == "<BANKTRANLIST>"
		_BANKTRANLIST(oReader, oRet, @cError)
	ElseIf cLine == "<STATUS>"
		_ignore(oReader, "STATUS", @cError)
	ElseIf readInfo(oRet, "TRNUID", cLine)
		Loop
	Elseif cLine == "<STMTRS>"
		_STMTRS(oReader, oRet, @cError)
	ElseIf cLine == "</" + cEndTag + ">"
		//Acabou
		lRet := .T.
		Exit
	EndIf
EndDo

_endTag(lRet, cEndTag, oReader, @cError)

Return lRet

//Converte as propriedades do atributo SIGNONMSGSRSV1 do arquivo de extrato
Static Function _sign(oReader, oRet, cError)
Local lRet := .F.
Local cLine

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())
	If !(Left(cLine, 1) == "<") //Se não for uma linha de tag, ignora
		Loop
	EndIf
	
	Exit
EndDo

If !(cLine == "<SONRS>")
	cError := "Arquivo inválido: tag SONRS não encontrada"
	oReader:Close()
Else
	While !oReader:EndOfStream()
		cLine := SmAlltrim(oReader:ReadLine())
		If !(Left(cLine, 1) == "<") //Se não for uma linha de tag, ignora
			Loop
		EndIf
		
		If cLine == "<STATUS>"
			_ignore(oReader, "STATUS", @cError)
		ElseIf readInfo(oRet, "DTSERVER", cLine)
			Loop
		ElseIf readInfo(oRet, "LANGUAGE", cLine)
			Loop
		ElseIf cLine == "<FI>"
			_ignore(oReader, "FI", @cError)
		ElseIf cLine == "</SONRS>"
			//Acabou
			lRet := .T.
			Exit
		EndIf
	EndDo

	_endTag(lRet, "SONRS", oReader, @cError)
EndIf

Return lRet

//Converte as propriedades do atributo BANKMSGSRSV1 do arquivo de extrato
Static Function _bank(oReader, oRet, cError)
Local lRet := .F.
Local cLine

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())
	If !(Left(cLine, 1) == "<") //Se não for uma linha de tag, ignora
		Loop
	EndIf

	If !(cLine == "<STMTTRNRS>")
		cError := "Arquivo inválido: tag STMTTRNRS não encontrada"
		oReader:Close()
		Exit
	Else
		While !oReader:EndOfStream()
			cLine := SmAlltrim(oReader:ReadLine())
			If !(Left(cLine, 1) == "<") //Se não for uma linha de tag, ignora
				Loop
			EndIf
			
			If cLine == "<STATUS>"
				_ignore(oReader, "STATUS", @cError)
			ElseIf readInfo(oRet, "TRNUID", cLine)
				Loop
			Elseif cLine == "<STMTRS>"
				_STMTRS(oReader, oRet, @cError)
			ElseIf cLine == "</STMTTRNRS>"
				//Acabou
				lRet := .T.
				Exit
			EndIf
		EndDo
	EndIf
	If lRet
		Exit
	EndIf
EndDo

_endTag(lRet, "STMTTRNRS", oReader, @cError)

Return oRet

//Converte as propriedades do atributo STMTRS do arquivo de extrato
Static Function _STMTRS(oReader, oRet, cError)
Local lRet := .F.
Local aList := {}
Local cLine

oRet[#"STMTTRNS"] := aList

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())

	If !(Left(cLine, 1) == "<") //Se não for uma linha de tag, ignora
		Loop
	EndIf

	If cLine == "<STATUS>"
		_ignore(oReader, "STATUS", @cError)
	ElseIf readInfo(oRet, "CURDEF", cLine)
		Loop
	Elseif cLine == "<BANKACCTFROM>"
		_BANKACCTFROM(oReader, oRet, @cError, "BANKACCTFROM")
	ElseIf readDate(oRet, "DTSTART", cLine)
		Loop
	ElseIf readDate(oRet, "DTEND", cLine)
		Loop
	ElseIf cLine == "<STMTTRN>"
		_STMTTRN(oReader, oRet, @cError)
	ElseIf cLine == "</STMTRS>"
		//Acabou
		lRet := .T.
		Exit
	EndIf
EndDo

_endTag(lRet, "STMTRS", oReader, @cError)

If lRet .And. Empty(aList)
	cError := "Arquivo de extrato não possui transações!"
	lRet := .F.
EndIf

Return lRet

//Converte as propriedades do atributo BANKACCTFROM do arquivo de extrato
Static Function _BANKACCTFROM(oReader, oRet, cError, cEndTag)
Local lRet := .F.
Local cChave
Local cLine

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())

	If readInfo(oRet, "BANKID", cLine)
		Loop
	ElseIf readInfo(oRet, "BRANCHID", cLine)
		Loop
	ElseIf readInfo(oRet, "ACCTID", cLine)
		Loop
	ElseIf readInfo(oRet, "ACCTTYPE", cLine)
		Loop
	ElseIf cLine == "</" + cEndTag + ">"
		//Acabou
		lRet := .T.
		Exit
	EndIf
EndDo

If lRet
	cChave := oRet[#"BANKID"]
	If !Empty(cChave)
		oRet[#"BANKID"] := cChave := Right(Alltrim(cChave), 3)
	EndIf

	If Empty(cChave)
		lRet := .F.
		cError := "BANKID não definido ou inválido"
	Else
		cChave := Padl(cChave, 3, "0")
	EndIf

	If lRet
		dbSelectArea("Z11")
		dbSetOrder(1)
		If !dbSeek(cChave)
			lRet := .F.
			cError := "Não encontrado código bancário " + cChave
		EndIf
	EndIf

	If lRet .And. Empty(cChave := oRet[#"ACCTID"])
		lRet := .F.
		cError := "ACCTID não definido"
	Else
		cChave := Alltrim(cChave)
	EndIf

	If lRet .And. Empty(oRet[#"BRANCHID"])
		oRet[#"BRANCHID"] := Left(cChave, 4)
		oRet[#"ACCTID"] := SubStr(cChave, 5)
		If lRet .And. Empty(oRet[#"ACCTID"])
			lRet := .F.
			cError := "ACCTID inválido"
		EndIf
	EndIf
Else
	_endTag(lRet, cEndTag, oReader, @cError)
EndIf

Return lRet

//Converte as propriedades do atributo BANKTRANLIST do arquivo de extrato
Static Function _BANKTRANLIST(oReader, oRet, cError)
Local lRet := .F.
Local cLine

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())

	If readDate(oRet, "DTSTART", cLine)
		Loop
	ElseIf readDate(oRet, "DTEND", cLine)
		Loop
	ElseIf cLine == "<STMTTRN>"
		_STMTTRN(oReader, oRet, @cError)
	ElseIf cLine == "</BANKTRANLIST>"
		//Acabou
		lRet := .T.
		Exit
	EndIf
EndDo

_endTag(lRet, "BANKTRANLIST", oReader, @cError)

Return lRet

//Converte as propriedades do atributo STMTTRN do arquivo de extrato
Static Function _STMTTRN(oReader, oParent, cError)
Local aInfo := oParent[#"STMTTRNS"]
Local oRet := Array(#)
Local lRet := .F.
Local cLine

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())

	If readInfo(oRet, "TRNTYPE", cLine)
		Loop
	ElseIf readDate(oRet, "DTPOSTED", cLine)
		Loop
	ElseIf readDate(oRet, "DTUSER", cLine)
		Loop
	ElseIf readNum(oRet, "TRNAMT", cLine)
		Loop
	ElseIf readInfo(oRet, "FITID", cLine)
		Loop
	ElseIf readInfo(oRet, "CHECKNUM", cLine)
		Loop
	ElseIf readInfo(oRet, "PAYEEID", cLine)
		Loop
	ElseIf readInfo(oRet, "NAME", cLine)
		Loop
	ElseIf readInfo(oRet, "MEMO", cLine)
		Loop
	ElseIf cLine == "</STMTTRN>"
		//Acabou
		If !Empty(oRet[#"TRNAMT"])
			aAdd(aInfo, oRet)
		EndIf
		lRet := .T.
		Exit
	EndIf
EndDo

_endTag(lRet, "STMTTRN", oReader, @cError)

Return lRet

//Lê um atributo numérico do arquivo de extrato
Static Function readNum(oRet, cName, cInfo)
Local cVal := _info(cName, cInfo)
Local lRet := (cVal != nil)

If lRet
	oRet[#cName] := Val(StrTran(Alltrim(cVal), ",", "."))
EndIf

Return lRet

//Lê um atributo do tipo data do arquivo de extrato
Static Function readDate(oRet, cName, cInfo)
Local cVal := _info(cName, cInfo)
Local lRet := (cVal != nil)
Local nP

If lRet
	nP := at("[", cVal)
	If nP > 0 //Tem GMT. Ignorar
		cInfo := Left(cVal, nP -1)
	EndIf

	cInfo := Alltrim(cVal)
	//Normaliza para sempre conter data e hora
	If Len(cVal) == 8
		cVal += "000000"
	EndIf
	oRet[#cName] := cVal
EndIf

Return lRet

//Lê um atributo do tipo String do arquivo de extrato
Static Function readInfo(oRet, cName, cInfo)
Local cVal := _info(cName, cInfo)
Local lRet := (cVal != nil)

If lRet
	oRet[#cName] := cVal
EndIf

Return lRet

//Função auxiliar para ler atributos de tipo primário do arquivo de extrato
Static Function _info(cName, cInfo)
Local lRet := .F.
Local nP := at("<" + cName + ">", cInfo)
Local cRet

If nP > 0
	lRet := .T.
	cRet := SubStr(cInfo, nP + 2 + Len(cName))
EndIf

If lRet
	nP := at("</" + cName + ">", cRet)
	If nP > 0
		cRet := Alltrim(Left(cRet, nP - 1))
	EndIf
EndIf

Return cRet

//Função auxiliar para ignorar atributos complexos do arquivo de extrato que o Sistema não precisará
Static Function _ignore(oReader, cTag, cError)
Local lRet := .F.
Local cLine

While !oReader:EndOfStream()
	cLine := SmAlltrim(oReader:ReadLine())
	
	If cLine == "</" + cTag + ">"
		//Acabou
		lRet := .T.
		Exit
	EndIf
EndDo

_endTag(lRet, cTag, oReader, @cError)

Return lRet

//Função auxiliar para verificar se um atributo complexo do arquivo de extrato foi fechado corretamente
Static Function _endTag(lRet, cTag, oReader, cError)

If !lRet .And. Empty(cError)
	cError := "Não encontrado fechamento de tag " + cTag
	oReader:Close()
EndIf

return

//Valida a entrada na linha. Usada para não permitir a remoção de delete
//de linhas removidas automaticamente
Static Function VldLinePre(oDet, nLine, cOper)
Local oModel := oDet:GetModel()
Local oIte   := oModel:GetModel("Z22DETAIL")
Local lRet   := .T.
Local nSelect
Local cChave
Local cTab
Local nValor

If Posicione("Z22", 1, oIte:GetValue("Z22_CODIGO") + oIte:GetValue("Z22_ITEM"), "Z22_STATUS") == "2"
	SmHelp(2, "operationDenied", "Não é permitido alterar os detalhes de um item encerrada")
	lRet := .F.
EndIf

If lRet .And. cOper == "UNDELETE" .And. oDet:GetValue("Z23_ACAO", nLine) != "3"
	oModel := oDet:GetModel()
	oIte := oModel:GetModel("Z22DETAIL")

	nSelect := Select()
	cChave := oDet:GetValue("Z23_NUM", nLine) + oDet:GetValue("Z23_PARCEL", nLine) + oDet:GetValue("Z23_TIPO", nLine) + oDet:GetValue("Z23_PESSOA", nLine) + oDet:GetValue("Z23_SERIE", nLine)
	If oIte:GetValue("Z22_VALOR") >= 0 //Se é conta a receber
		cChave += oDet:GetValue("Z23_FILORI", nLine)
		cTab := "SE1"
	Else
		cTab := "SE2"
	EndIf
	dbSelectArea(cTab)
	dbSetOrder(1)
	lRet := dbSeek(xFilial(cTab) + cChave)
	If lRet
		nValor := SmField(FPrefix(cTab) + "_SALDO")
		lRet := (nValor > 0)
		If !lRet
			SmHelp(2, "UndeletionDenied", "Não é permitida a recuperação desta linha", "A conta que esta linha referencia não tem saldo.")
		Else
			If nValor != oDet:GetValue("Z23_VLRORI", nLine)
				oDet:SetValue("Z23_VLRORI", nValor, nLine)
			EndIf
			If nValor < oDet:GetValue("Z23_VALOR", nLine)
				oDet:SetValue("Z23_VALOR", nValor, nLine)
			EndIf
		EndIf
	Else
		SmHelp(2, "UndeletionDenied", "Não é permitida a recuperação desta linha", "A conta que esta linha referencia não existe mais.")
	EndIf
	dbSelectArea(nSelect)
EndIf

Return lRet

//Função de pós validação do submodelo Z23DETAIL
Static Function VldDet(oDet)
Local oModel := oDet:GetModel()
Local nOper := oModel:GetOperation()
Local oIte := oModel:GetModel("Z22DETAIL")
Local cTab
Local lRet := .T.
Local cChave

If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT
	If oDet:GetValue("Z23_VALOR") == 0 .Or. oDet:GetValue("Z23_VALOR") > Abs(oIte:GetValue("Z22_VALOR"))
		SmHelp(2, "InvalidValue", "Valor inválido", "O valor para as contas associadas a um item devem ser maior do que zero e menor ou igual ao valor disponível no item")
		lRet := .F.
	ElseIf oDet:GetValue("Z23_ACAO") = "2"
		cChave := oDet:GetValue("Z23_NUM") + oDet:GetValue("Z23_PARCEL") + oDet:GetValue("Z23_TIPO") + oDet:GetValue("Z23_PESSOA") + oDet:GetValue("Z23_SERIE")
		If oIte:GetValue("Z22_VALOR") >= 0 //Se é conta a receber
			cChave += oDet:GetValue("Z23_FILORI")
			cTab := "SE1"
		Else
			cTab := "SE2"
		EndIf
		lRet := ExistCPO(cTab, cChave)
	ElseIf oDet:GetValue("Z23_ACAO") = "3"
		If Empty(oDet:GetValue("Z23_PESSOA"))
			SmHelp(2, "PersonRequired", "Pessoa em branco", "Para ações do tipo 3, a pessoa deve ser informada")
			lRet := .F.
		ElseIf Empty(oDet:GetValue("Z23_VENCTO"))
			SmHelp(2, "DueDateRequired", "Data de vencimento em branco", "Para ações do tipo 3, a data de vencimento deve ser informada")
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet


/*/{Protheus.doc} SmExtrWhen
Função para definir os WHENs do dicionário da Z21, Z22 e Z23

@param cField, character, nome do campo a ser validado

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SmExtrWhen(cField)
Local lRet := .T.

If cField == nil
	cField := ReadVar()
	cField := SubStr(cField, at(">", cField) + 1)
EndIf

If cField $ "Z22_STATUS|Z23_ACAO"
	If Posicione("Z22", 1, M->(Z22_CODIGO+Z22_ITEM), "Z22_STATUS") == "2"
		lRet := .F.
	EndIf
ElseIf cField $ "Z23_NUM|Z23_PARCEL|Z23_TIPO|Z23_SERIE|Z23_FILORI"
	lRet := (M->Z23_ACAO == "2")
ElseIf cField $ "Z23_PESSOA"
	lRet := (M->Z23_ACAO != "1")
ElseIf cField $ "Z23_DESCRI|Z23_CODCAT|Z23_VENCTO"
	lRet := (M->Z23_ACAO == "3")
EndIf

Return lRet

/*/{Protheus.doc} SmExtrVld
Função para definir os WHENs do dicionário da Z21, Z22 e Z23

@param cField, character, nome do campo a ser validado

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SmExtrVld(cField)
Local lRet := .T.
Local cTab
Local cPrf
Local cChave
Local nSelect
Local oModel := FWModelActive()
Local nAux
Local oLookup
Local oDet
Local oIte

If cField == nil
	cField := ReadVar()
	cField := SubStr(cField, at(">", cField) + 1)
EndIf

If cField == "Z23_ACAO"
	If !Pertence("123")
		lRet := .F.
	EndIf

	If M->Z23_ACAO == "1"
		SmHelp(2, "InvalidValue", "Valor inválido", "Apenas registros gerados automaticament pelo Sistema podem ser do tipo sugestão")
		lRet := .F.
	EndIf

	If lRet
		oDet := oModel:GetModel("Z23DETAIL")
		oIte := oModel:GetModel("Z22DETAIL")
		oDet:LoadValue("Z23_NUM", "")
		oDet:LoadValue("Z23_PARCEL", "")
		oDet:LoadValue("Z23_TIPO", "3")
		oDet:LoadValue("Z23_PESSOA", "")
		oDet:LoadValue("Z23_SERIE", "")
		oDet:LoadValue("Z23_FILORI", "")
		oDet:LoadValue("Z23_CODCAT", "")
		oDet:LoadValue("Z23_VALOR", 0)
		oDet:LoadValue("Z23_VLRORI", 0)
		oDet:LoadValue("Z23_VENCTO", oIte:GetValue("Z22_DATA"))
		IF M->Z23_ACAO == "2"
			nAux := FWViewActive()
			If ValType(nAux) == "O" .And. nAux:GetModel():GetID() == MVCMODEL
				nAux := oIte:GetValue("Z22_VALOR")
				cTab := IIF(nAux >= 0, "SE1", "SE2")
				nAux := Abs(nAux)
				oLookup 	:= __FWLookUp("_" + SubStr(cTab, 2),"Z23_NUM")
				While !KillApp()
					If oLookup:Activate("Z23_NUM")
						nSelect := Select()
						cPrf := FPrefix(cTab)
						If SmField(cPrf + "_TIPO") > "9"
							Alert("Contas de compensação ou adiantamento não podem ser usadas nesta rotina")
						ElseIf SmField(cPrf + "_SALDO") <= 0
							Alert("Escolha uma conta que possua saldo em aberto")
						Else
							oDet:LoadValue("Z23_NUM", SmField(cPrf + "_NUM"))
							oDet:LoadValue("Z23_PARCEL", SmField(cPrf + "_PARCELA"))
							oDet:LoadValue("Z23_TIPO", SmField(cPrf + "_TIPO"))
							oDet:LoadValue("Z23_PESSOA", SmField(cPrf + "_PESSOA"))
							oDet:LoadValue("Z23_SERIE", SmField(cPrf + "_SERIE"))
							oDet:LoadValue("Z23_FILORI", SmField(cPrf + "_FILORIG"))
							oDet:LoadValue("Z23_CODCAT", SmField(cPrf + "_CODCAT"))
							oDet:LoadValue("Z23_VALOR", Min(nAux, SmField(cPrf + "_VALOR")))
							oDet:LoadValue("Z23_VLRORI", SmField(cPrf + "_VALOR"))
							oDet:LoadValue("Z23_VENCTO", SmField(cPrf + "_VENCTO"))
							dbSelectArea(nSelect)
							Exit
						EndIf
						oLookup:DeActivate()
					Else
						SmHelp(2, "NotFound", "Título não selecionado", "Selecione um título")
						lRet := .F.
						Exit
					EndIf
				EndDo
				oLookup:DeActivate()
			EndIf
		EndIf
	EndIf
ElseIf cField == "Z23_NUM|Z23_PARCEL|Z23_PESSOA|Z23_SERIE|Z23_FILORI|Z23_TIPO"
	If cField == "Z23_TIPO"
		If M->Z23_TIPO > "9"
			SmHelp(2, "InvalidAccountType", "Tipo de conta inválido", "Contas de compensação ou adiantamento não podem ser usadas nesta rotina")
			lRet := .F.
		EndIf
	EndIf
	If lRet
		oDet := oModel:GetModel("Z23DETAIL")
		oDet:SetValue("Z23_VLRORI", 0)
	EndIf
ElseIf cField == "Z23_VALOR"
	If !Vazio()
		oIte := oModel:GetModel("Z22DETAIL")
		nAux := oIte:GetValue("Z22_VALOR")
		If M->Z23_VALOR > Abs(nAux)
			SmHelp(2, "InvalidValue", "Valor inválido", "Valor da ação deve ser menor ou igual ao do item do extrato")
			lRet := .F.
		ElseIf !Empty(M->Z23_ACAO) .And. M->Z23_ACAO != "3"
			If Empty(M->Z23_VLRORI)
				nSelect := Select()
				cChave := M->Z23_NUM + M->Z23_PARCEL + M->Z23_TIPO + M->Z23_PESSOA + M->Z23_SERIE
				cTab   := IIF(nAux >= 0, "SE1", "SE2")
				//Posicione no registro correto de contas a receber ou pagar
				If cTab == "SE1"
					cChave +=  + M->Z23_FILORI
				EndIf
				dbSelectArea(cTab)
				dbSetOrder(1)
				lRet := dbSeek(xFilial(cTab) + cChave)
				If lRet
					M->Z23_VLRORI := SmField(FPrefix(cTab) + "_SALDO")
					If M->Z23_VLRORI <= 0
						lRet := .F.
						If cTab == "SE1"
							SmHelp(2, "InvalidAccountReceivable", "Conta a receber não possui saldo", "Antes de informar o valor a receber, informe uma conta com saldo a receber")
						Else
							SmHelp(2, "InvalidAccountPayable", "Conta a pagar não possui saldo", "Antes de informar o valor a receber, informe uma conta com saldo a pagar")
						EndIf
					Else
						oDet := oModel:GetModel("Z23DETAIL")
						oDet:LoadValue("Z23_VLRORI", M->Z23_VLRORI)
						oDet:LoadValue("Z23_DESCRI", SmField(FPrefix(cTab) + "_DESCRI"))
						oDet:LoadValue("Z23_CODCAT", SmField(FPrefix(cTab) + "_CODCAT"))
						oDet:LoadValue("Z23_VENCTO", SmField(FPrefix(cTab) + "_VENCTO"))
						oDet:LoadValue("Z23_FILORI", SmField(FPrefix(cTab) + "_FILORIG"))
					Endif
				Else
					If cTab == "SE1"
						ConOut("Chave: " + cChave)
						SmHelp(2, "AccountReceivableNotFound", "Conta a receber não encontrada", "Antes de informar o valor a receber, informa a chave de uma conta a receber existente")
					Else
						SmHelp(2, "AccountPayableNotFound", "Conta a pagar não encontrada", "Antes de informar o valor a receber, informa a chave de uma conta a pagar existente")
					EndIf	
				EndIf
				dbSelectArea(nSelect)
			EndIf

			If lRet .And. M->Z23_VLRORI < M->Z23_VALOR
				SmHelp(2, "InvalidValue", "Valor inválido", "O valor deve ser menor ou igual ao saldo original da conta (" + cValToChar(M->Z23_VLRORI) + ")")
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

//Função auxiliar para concluir um item de extrato. Ela é chamada indiretamente pelo before do fwformCommit, quando
//determinado item está para ser concluído
Static Function FechaExtrato(oFW)
Local oModel := oFW:GetModel()
Local oDet := oModel:GetModel("Z23DETAIL")
Local lRet := .T.
Local lAdded := .F.
Local nI

For nI := 1 To oDet:GetQtdLine()
	oDet:GoLine(nI)
	If !oDet:IsDeleted()
		If oDet:GetValue("Z23_ACAO", nI) == "1"
			lRet := _baixa(oDet, oModel, oFW)
		ElseIf oDet:GetValue("Z23_ACAO", nI) == "2"
			//BaFixa título, que pode ser parcial ou não
			lRet := _baixa(oDet, oModel, oFW)
		ElseIf oDet:GetValue("Z23_ACAO", nI) == "3"
			//Inclui novo título, que pode ser parcial ou não
			lRet := _NovoTit(oDet, oModel, oFW)
		Else
			SmHelp(2, "InvalidDetail", "", "")
		EndIf
		If !lRet
			Exit
		Endif
		lAdded := .T.
	EndIf
Next
oDet:GoLine(1)

If lRet
	//Por algum motivo, a gravação da baixa faz o reclock se perder. Por isso, precisa aplciar de novo
	RecLock("Z22", .F.)
EndIf

Return lRet

//Função auxiliar para efetuar a baixa de títulos associados a ações, associadas a um item de extrato
Static Function _baixa(oDet, oModel, oFW)
Local nSelect := select()
Local oCab := oModel:GetModel("Z21MASTER")
Local cTab := IIF(oFW:GetValue("Z22_VALOR") >= 0, "SE1", "SE2")
Local cChave := oDet:GetValue("Z23_NUM") + oDet:GetValue("Z23_PARCEL") + oDet:GetValue("Z23_TIPO") + oDet:GetValue("Z23_PESSOA") + oDet:GetValue("Z23_SERIE")
Local lRet := .T.
Local aDados
Local cAux1 := ""
Local cAux2 := ""
Local aHelp

//Posicione no registro correto de contas a receber ou pagar
If cTab == "SE1"
	cChave += oDet:GetValue("Z23_FILORI")
EndIf

dbSelectArea(cTab)
dbSetOrder(1)
lRet := dbSeek(xFilial(cTab) + cChave)

If !lRet
	SmHelp(2, "AccountNotFound", "Não foi encontrada conta referenciada no item " + oDet:GetValue("Z23_ITEM"), "")
	ConOut("Não foi encontrada conta referenciada no item")
Else
	//Criar esta variável fará com que a rotina de baixa se comporte como se tivesse sido chamada da api
	//de baixa
	aDados := Array(#)
	
	aDados[#"bankId"] := SmRestKeyId("bank", 1, oCab:GetValue("Z21_BANCO") + oCab:GetValue("Z21_AGENCI") + oCab:GetValue("Z21_CONTA"))
	aDados[#"valuePayment"] := oDet:GetValue("Z23_VALOR")
	aDados[#"discount"] := 0 //oDet:GetValue("Z23_DESCON")
	aDados[#"interest"] := 0 //oDet:GetValue("Z23_ACRESC")
	aDados[#"payday"] := DTOS(oFW:GetValue("Z22_DATA"))
	aDados[#"note"] := oFW:GetValue("Z22_DESCRI")
	SmRestContent(aDados)

	If cTab == "SE1"
		lRet := M010Baixa("SE1")
	Else
		lRet := M020Baixa("SE2")
	EndIf
/*	If !lRet
		aHelp := FWGetUltHlp()
		If Empty(aHelp) .or. Len(aHelp) < 3
			oModel:aErrorMessage[6] := "Erro desconhecido"
			oModel:aErrorMessage[7] := ""
		Else
			aEval(aHelp[2],{|x|cAux1+= " " + Alltrim(x)})
			aEval(aHelp[3],{|x|cAux2+= x + CRLF})
			FWFreeObj(aHelp)
			oModel:aErrorMessage[6] := cAux1
			oModel:aErrorMessage[7] := cAux2
		EndIf
	Endif*/
	FWFreeObj(aDados)
EndIf

dbSelectArea(nSelect)

Return lRet

//Função auxiliar para criar novos títulos, a partir de ações do tipo 3, associadas a um item de extrato
Static Function _NovoTit(oDet, oModel, oFW)
Local nSelect := Select()
Local lRet := .T.
Local cTab := IIF(oFW:GetValue("Z22_VALOR") >= 0, "SE1", "SE2")
Local cPrf := FPrefix(cTab)
//Bufferização do mvc ajudará largamente no desempenho, caso a quantidade de títulos a incluir seja grande
Local oTit := SmRestBuff("MVC" + cTab)
Local oCab
Local cFormaPag := "005" //Forma padrão para transferência... bom fazer código para garantir que ela nunca seja excluída
//Há um tratamento no contas a pagar e receber que efetuarar o confirmSX8 ou rollback,
//caso esta variável exista e esteja preenchida
Private cNextCode

If oTit == nil
	oTit := FWLoadModel(IIF(cTab == "SE1", "SM1M010MVC", "SM1M020MVC"))
	SmRestBuff("MVC" + cTab, oTit)
EndIf

oTit:SetOperation(MODEL_OPERATION_INSERT)
If oTit:Activate()
	oCab := oTit:GetModel(cTab + "MASTER")
	//A forma de pagamento é mto importante, para prevenir erros na hora de incluir
	lRet := lRet .And. oCab:SetValue(cPrf + "_FORMAPG", cFormaPag)
	lRet := lRet .And. oCab:SetValue(cPrf + "_PESSOA", oDet:GetValue("Z23_PESSOA"))
	lRet := lRet .And. oCab:SetValue(cPrf + "_TIPO", oDet:GetValue("Z23_TIPO"))
	lRet := lRet .And. oCab:SetValue(cPrf + "_CODCAT", oDet:GetValue("Z23_CODCAT"))
	lRet := lRet .And. oCab:SetValue(cPrf + "_VALOR", oDet:GetValue("Z23_VALOR"))
	lRet := lRet .And. oCab:SetValue(cPrf + "_DESCRI", oDet:GetValue("Z23_DESCRI"))
	lRet := lRet .And. oCab:SetValue(cPrf + "_EMISSAO", oFW:GetValue("Z22_DATA"))
	lRet := lRet .And. oCab:SetValue(cPrf + "_VENCTO", oDet:GetValue("Z23_VENCTO"))
	If Empty(oDet:GetValue("Z23_NUM"))
		cNextCode := GetSX8Num(cTab, cPrf + '_NUM', xFilial(cTab) + cPrf + '_NUM')
		lRet := lRet .And. oCab:SetValue(cPrf + "_NUM", cNextCode)
	Else
		lRet := lRet .And. oCab:SetValue(cPrf + "_NUM", oDet:GetValue("Z23_NUM"))
	EndIf
	lRet := lRet .And. oTit:VldData()
	If lRet
		oTit:CommitData()
		dbSelectArea(cTab)
		//Atualiza o modelo com a chave do título criado:
		lRet := lRet .And. oDet:LoadValue("Z23_NUM",		SmField(cPrf + "_NUM"))
		lRet := lRet .And. oDet:LoadValue("Z23_PARCEL",	SmField(cPrf + "_PARCELA"))
		lRet := lRet .And. oDet:LoadValue("Z23_TIPO",		SmField(cPrf + "_TIPO"))
		lRet := lRet .And. oDet:LoadValue("Z23_PESSOA",		SmField(cPrf + "_PESSOA"))
		lRet := lRet .And. oDet:LoadValue("Z23_FILORI",		SmField(cPrf + "_FILORIG"))
		lRet := lRet .And. oDet:LoadValue("Z23_SERIE",		SmField(cPrf + "_SERIE"))

		If lRet
			lRet := _baixa(oDet, oModel, oFW)
		EndIf
	EndIf
	oTit:Deactivate()
Else
	lRet := .F.
EndIf

dbSelectArea(nSelect)
Return lRet

/*/{Protheus.doc} SmUpdImpExtr
Função atualiza o banco de dados para que o registro de extrato não possua informações
inválidas

@param cCodigo, character, Código do extrato importado

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SmUpdImpExtr(cCodigo)
Local lRet := .T.
#IFDEF TOP
Local cZ22E   := "Z23_ITEM IN (SELECT Z22_ITEM FROM Z22 WHERE " + SmSubRegFil("Z22", xFilial("Z22"))
Local cZ22S   := ""
Local cWhere := " and "	+ SmSubRegFil("Z23", xFilial("Z23"),,, "TMP") + " and Z23_ACAO != '3'"
Local cWhere2 := " and "	+ SmSubRegFil("Z23", xFilial("Z23")) + " and Z23_ACAO != '3'"
Local cSE1, cSE2
Local cDel1, cDel2
Local cSQL

cZ22E += " and Z23_CODIGO = Z22_CODIGO and Z22_STATUS != '2' and Z22_VALOR "
cZ22S := cZ22E
cZ22S += "> 0)"
cZ22E += "< 0)"

If !Empty(cCodigo)
	cWhere += " and Z23_CODIGO = " + Any2dbStr(cCodigo)
EndIf

cSE1 := "SELECT E1_SALDO TMP_SALDO, Z23_ITEM TMP_ITEM, Z23_DETALH TMP_DETALH FROM SE1 INNER JOIN Z23 TMP ON"
cDel1 := " E1_FILIAL = Z23_FILIAL and E1_NUM = Z23_NUM"
cDel1 += " and E1_PARCELA = Z23_PARCEL and E1_TIPO = Z23_TIPO"
cDel1 += " and E1_PESSOA = Z23_PESSOA and E1_SERIE = Z23_SERIE"
cDel1 += "  and " + cZ22S
cSE1 += cDel1
cSE1 += " and E1_FILORIG = Z23_FILORI WHERE " + SmSubRegFil("SE1", xFilial("SE1"))
cSE1 += cWhere

cSE2 := " UNION SELECT E2_SALDO TMP_SALDO, Z23_ITEM TMP_ITEM, Z23_DETALH TMP_DETALH FROM SE2 INNER JOIN Z23 TMP ON"
cDel2 := " E2_FILIAL = Z23_FILIAL and E2_NUM = Z23_NUM"
cDel2 += " and E2_PARCELA = Z23_PARCEL and E2_TIPO = Z23_TIPO"
cDel2 += " and E2_PESSOA = Z23_PESSOA and E2_SERIE = Z23_SERIE"
cDel2 += "  and " + cZ22E
cSE2 += cDel2
cSE2 += " and E2_FILORIG = Z23_FILORI WHERE " + SmSubRegFil("SE2", xFilial("SE2"))
cSE2 += cWhere

cDel1 := "SELECT * FROM SE1 WHERE" + cDel1
cDel2 := "SELECT * FROM SE2 WHERE" + cDel2

cSQL := "UPDATE Z23 SET Z23_VLRORI = TMP_SALDO"
cSQL +=	", Z23_VALOR = (CASE WHEN Z23_VALOR > TMP_SALDO THEN TMP_SALDO ELSE Z23_VALOR END)"
cSQL +=	" FROM (" + cSE1 + cWhere + cSE2 + cWhere
cSQL +=	") TMP WHERE Z23_ITEM = TMP_ITEM "
cSQL +=	" and Z23_DETALH = TMP_DETALH "
cSQL +=	" and Z23_VLRORI != TMP_SALDO" + cWhere2

//TODO: Por enquanto, qualquer sugestão que já não é exatamente no valor do item é removida.
//If !smSQLRun(cSQL)
//	lRet := .F.
//Else
	cSQL :=  "DELETE FROM Z23 WHERE ("
	cSQL += "(" + cZ22S + " and (NOT EXISTS (" + cDel1 + ")"
	cSQL +=		"or EXISTS (" + cDel1 + " and E1_SALDO != Z23_VALOR))"
	cSQL +=	") or (" + cZ22E + " and (NOT EXISTS (" + cDel2 + ")" 
	cSQL +=		"or EXISTS (" + cDel2 + " and E2_SALDO < Z23_VALOR))))"
	cSQL += cWhere2

	If smSQLRun(cSQL)
		//
		lRet := .F.
	EndIf
//EndIf
#ENDIF
Return lRet

/*/{Protheus.doc} SmImpExtrJson
Função para tratar a definição de valores no put para a Z23

@param aContent, object, conteúdo recebido via REST
@param cField, character, nome do campo a ser processado

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SmImpExtrJson(aContent, cField)
Local cRet
Local cItem  := SmRestBuff("Z22_ITEM")
Local nValor := SmRestBuff("Z22_VALOR")
Local cAcao  := SmRestBuff("Z23_ACAO")
Local lAdd
Local lUpd
Local lDel
Default nValor := 0

If cField == "Z22_ITEM"
	cRet := aContent:Get("item")
	SmRestBuff("Z22_ITEM", cRet)
	nValor := Posicione("Z22", 1, Z21->Z21_CODIGO + cRet, "Z22_VALOR")
	If Empty(nValor)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para o campo 'item': '" + cValtoChar(cRet) + "'"
	EndIf
	SmRestBuff("Z22_VALOR", nValor)
ElseIf cField == "Z23_DETALH"
	cRet := aContent:Get("detail")
	lAdd := aContent:Get("add")
	lUpd := aContent:Get("update")
	lDel := aContent:Get("delete")
	If (Empty(lAdd) .And. Empty(lUpd) .And. Empty(lDel)) .Or. !Empty(lUpd) .Or. !Empty(lDel)
		nValor := Posicione("Z23", 1, Z21->Z21_CODIGO + cItem + cRet, "Z22_ACAO")
		If Empty(nValor)
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para o campo 'detalhe': '" + cValtoChar(cRet) + "'"
		EndIf
		SmRestBuff("Z23_ACAO", nValor)
	Else
		SmRestBuff("Z23_ACAO", "")
	EndIf
ElseIf cField == "Z23_ACAO"
	cRet := aContent:Get("type")
	SmRestBuff("Z23_ACAO", cRet)
Else
	If cField == "Z23_PESSOA" .And. cAcao == "3"
		cRet := aContent:Get("personId")
	ElseIf cAcao == "2"
		cRet := jsonAccountId(aContent, nValor)

		If !Empty(cret)
			If cField == "Z23_NUM"
				cRet := cRet[1]
			ElseIf cField == "Z23_PARCEL"
				cRet := cRet[2]
			ElseIf cField == "Z23_TIPO"
				cRet := cRet[3]
			ElseIf cField == "Z23_PESSOA"
				cRet := cRet[4]
			ElseIf cField == "Z23_SERIE"
				cRet := cRet[5]
			ElseIf cField == "Z23_FILORI"
				If nValor >= 0
					cRet := cRet[6]
				Else
					cRet := nil
				EndIf
			Else
				ConOut("CAMPO ERRADO: " + cField)
			Endif
		EndIf
	EndIf
EndIf

Return cRet

Static Function jsonAccountId(aContent, nValor)
Local aRet := aContent:Get("accountId")

iF !Empty(aRet)
	If nValor >= 0
		aRet := SmParentKey(aRet, "accountsReceivable")
	Else
		aRet := SmParentKey(aRet, "accountsPayable")
	EndIf
Endif

Return aRet

/*/{Protheus.doc} SmZ25AcId
Função utilizada no MVCBankStatementImport para tratar a chave do título no simulation

@param oDet, object, Modelo com detalhes do extrato
@param oModel, object, Modelo do extrato

@author paulo.barbosa
@since 27/09/2016
@version 1.0
/*/
Function SmZ25AcId(oDet, oModel)
Local cRet   := ""
Local oIte   := oModel:GetModel("Z22DETAIL")
Local nSelect
Local cChave

If oDet:GetValue("Z23_ACAO") != "3"
	cChave := oDet:GetValue("Z23_NUM") + oDet:GetValue("Z23_PARCEL") + oDet:GetValue("Z23_TIPO") + oDet:GetValue("Z23_PESSOA") + oDet:GetValue("Z23_SERIE")
	
	If oIte:GetValue("Z22_VALOR") >= 0 //Se é conta a receber
		cChave += oDet:GetValue("Z23_FILORI")
		cTab := "SE1"
	Else
		cTab := "SE2"
	EndIf
	nSelect := Select()
	dbSelectArea(cTab)
	dbSetOrder(1)
	lRet := dbSeek(xFilial(cTab) + cChave)
	If oIte:GetValue("Z22_VALOR") >= 0 //Conta a receber
		cRet := SmRestKeyId({"E1_NUM", "E1_PARCELA", "E1_TIPO", "E1_PESSOA", "E1_SERIE", "E1_FILORIG"})
	Else //Conta a pagar
		cRet := SmRestKeyId({"E2_NUM", "E2_PARCELA", "E2_TIPO", "E2_PESSOA", "E2_SERIE"})
	EndIf
	dbSelectArea(nSelect)
EndIf

Return cRet