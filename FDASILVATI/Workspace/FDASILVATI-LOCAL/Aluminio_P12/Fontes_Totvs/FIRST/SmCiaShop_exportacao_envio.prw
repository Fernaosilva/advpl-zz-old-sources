#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

//----------------------------------------------------------------------------------
/*/{Protheus.doc} SmPostEnv
Processa a tabela intermediária de exportação, SZX, para integração com o CIASHOP. 
Para processar códigos específicos utilize lReproc .T. e indique a lista de códigos. 

@param [aCodigos], array, Lista de códigos da tabela SZX que serão processados
@param [lReproc], lógico, Indica se é um reprocessamento da tabela SZX
@param [oLogger], objeto, Registro de erro
@author Helena Ayumi Amano
@since 16/01/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Function SmPostEnv(oLogger, lReproc, lShow)
Local oCiaShop := SmGetCiaShop()
Local lRet     := .T.
Local cChave
Local cClass
Local cStatus
Local cOper
Local cTable
Local cMethod
Local aLayout
Local aQueryL
Local aQuery
Local aJson
Local aParam
Local aError
Local aReturn
Local cError
Local cType
Local nx
Local lLogOut := ValType(oLogger) == "O"
Private ciashop_id
Private ciashop_tk := SmTokenCShop()
Private true := .t.
private false := .f.
Default oLogger := Logger():New("Exportação")

If lReproc
	dbSelectArea("SZX")
	dbSetOrder(1)
	dbSeek(xFilial("SZX")+"9")

	while !( Eof() ) .And. (ZX_FILIAL+ZX_STATUS == xFilial("SZX")+"9")
		SoftLock("SZX")
		SZX->ZX_STATUS := "3"
		SZX->(MsUnlock())

		SmRegCiaShop(SZX->ZX_TABELA, SZX->ZX_CHAVE, SZX->ZX_LAYOUT)

		SZX->(dbSkip())
	end
EndIf

ChkFile("SZX")
DbSelectArea("SZX")
DbSetOrder(1) //ZX_FILIAL+ZX_STATUS
DbGoTop()
while !( Eof() ) .And. (ZX_FILIAL+ZX_STATUS == xFilial("SZX")+"1")
	cTable := Alltrim(SZX->ZX_TABELA)
	cChave := RTrim(SZX->ZX_CHAVE)
	If !SoftLock("SZX")
		dbSkip()
		Loop
	EndIf

	TRY
		dbSelectArea(cTable)
		dbSetOrder(1)
		SET DELETED OFF
		If !dbSeek(cChave)
			SET DELETED ON
			THROW "Registro " + cChave + " Não encontrado em " + cTable 
		EndIf
		SET DELETED ON
		aParam := nil
		aQuery := nil
		aError := {}
		aLayout := SmLayCiaShop(1, SZX->ZX_LAYOUT)
		//Verifica se o registro existe
		//------------------------------------
		aQueryL := aLayout[#"query"]
		cMethod := aQueryL[#"method"]
		cClass  := aLayout[#"class"]
		cType   := aLayout[#"type"]
		Default cType := "GETLIST"
		aQuery := SmPrJSNEE(aQueryL[#"parameters"], cTable, "")
		aReturn := oCiaShop:PostObject(cClass, cMethod, aQuery, @aError, cType)
		If !Empty(aError) .And. aError[1] != "404" //404 será retornado se o método chamado n for de listagem
			THROW SmMsgError(aError)			
		EndIf

		cOper := IIF(Empty(aReturn), "post", "put")
		If !SmContains(cOper, aLayout[#"operation"], ",")
			cStatis := "3" //Cancela registro de exportação indevido
			cError := "Operação " + cOper + " não suportada pelo layout " + cValtoChar(SZX->ZX_LAYOUT) + ", apenas " + aLayout[#"operation"]
		Else

			If cOper == "put"
				If ValType(aReturn) == "A"
					aReturn := aReturn[1] //Para tratar opções entre getbyerpid e list
				EndIf
				ciashop_id := aReturn[#"id"]
			EndIf
			cMethod := IIf(cOper == "post", aLayout[#"postMethod"], aLayout[#"putMethod"])
	
			//aParam := SmJSON2Obj(SZX->ZX_CONTENT)
			aParam := SmPrJSNEE(aLayout[#"parameters"], cTable, cOper)
			
			aReturn := oCiaShop:PostObject(Alltrim(cClass), cMethod, aParam, @aError, Upper(cOper))
			
			If !Empty(aError)
				THROW SmMsgError(aError)				
			EndIf
			
			//Para obter o updatedat
			cMethod := aQueryL[#"method"]
			aReturn := oCiaShop:PostObject(cClass, cMethod, aQuery, @aError, cType)
			If !Empty(aError)
				THROW SmMsgError(aError)				
			EndIf
			If ValType(aReturn) == "A"
				aReturn := aReturn[1] //Para tratar opções entre getbyerpid e list
			EndIf
			RecLock(cTable, .F.)
			(cTable)->(&(FPrefix(cTable) + "_CSHPUTC")) := SmJSONDate(aReturn[#"updatedAt"])
			MSUnlock()
	
			cOper := IIF(Empty(aReturn), "post", "put")
			If !SmContains(cOper, aLayout[#"operation"], ",")
				THROW "Operação " + cOper + " não suportada pelo layout " + cValtoChar(SZX->ZX_LAYOUT) + ", apenas " + aLayout[#"operation"]
			EndIf
	
			cStatus := "2"
			cError := ""
			oLogger:Put("Loja virtual: Sucesso", "Registro: " + cTable + " (" + cChave + ")")
		EndIf
	CATCH TO oErr		
		cStatus := "9"
		lRet    := .F.
		cError  := SmTrtMsgErr(oErr)
		oLogger:Put("Loja virtual: Erros", "Registro: "+ cTable + " (" + cChave + ")" + CRLF + "Motivo: " + cError)
	ENDTRY
	RecLock("SZX", .F.)
	SZX->ZX_STATUS := cStatus
	SZX->ZX_ERRO   := cError
	If !Empty(aParam)
		SZX->ZX_CONTENT := SmObj2Json(aParam)
	EndIf
	If !Empty(aQuery)
		SZX->ZX_QUERY := SmObj2Json(aQuery)
	EndIf
	SZX->(MsUnlock())

	SZX->(dbGoTop())
End

If !Empty(lShow)
	oLogger:Show()
EndIf

If !lLogOut
	oLogger:Finalize()
EndIf

Return lRet

//----------------------------------------------------------------------------------
/*/{Protheus.doc} ProcField
Processamento de campos do layout. Associa corretamente cada campo com os 
respectivos valores, filtrando-os se for necessário.

@param [aFieldInfo], array, Informações contidas no layout
@param [cOper], caracter, Indica o tipo da operação (inserção/alteração)
@param [uOutPut], indefinido, Parâmetros que devem ser retornados
@param [cKey], caracter, Chave de busca
@author Thiago Oliveira Santos
@since 21/01/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Static Function ProcField(aFieldInfo, cOper, uOutPut, cKey)
Local cTable    := aFieldInfo[#"table"]
Local nIndex    := aFieldInfo[#"index"]
Local cIndexKey := aFieldInfo[#"indexKey"]
Local cFilter   := aFieldInfo[#"filter"]
Local bFor      := aFieldInfo[#"for"]
Local aList     := aFieldInfo[#"list"]
Local uValue    := aFieldInfo[#"value"]
Local cOperation:= aFieldInfo[#"operation"]
Local lFound    := .T.
Local lRet
Local cType
Local bIndex
Local aAreas

If lRet := (Empty(cOperation) .Or. SmContains(cOper, cOperation, ","))
	If !Empty(cTable)
		aAreas := GetAreas({cTable}, .T.)
		dbSelectArea(cTable)
		dbSetOrder(nIndex)
		If Empty(cFilter) .And. !Empty(cIndexKey)
			cIndexKey := (cTable)->(&(cIndexKey))
			bIndex := &("{||" + IndexKey() + "=='" + cIndexKey + "'}")
			lFound := dbSeek(xFilial(cTable) + cIndexKey)
		ElseIf Empty(cFilter)
			THROW "É necessário informar um filtro válido"
		Else
			ApplyFilter(UnquotTran(cFilter))
		EndIf
	EndIf

	If (cType := Valtype(aList)) != "U"
		bFor := iif(Empty(bFor), {|| .T.}, &("{|| " + bFor + "}"))
		uOutPut := {}
		While Empty(cTable) .Or. (!((cTable)->(Eof())) .And. Eval(bIndex))
			If !Empty(ctable)
				dbSelectArea(cTable)
			EndIf
			If Eval(bFor)
				If cType == "O"
					aAdd(uOutPut, SmPrJSNEE(aList, cTable, cOper))
				Else
					aAdd(uOutPut, ProcValue(aList, cTable, cOper))
				EndIf
			EndIf
			If Empty(ctable)
				Exit
			Else
				(cTable)->(dbSkip())
			EndIf
		End
	ElseIf (cType := Valtype(uValue)) != "U"
		If cType == "O"
			uOutPut := SmPrJSNEE(uValue, cTable, cOper)
		Else
			ProcValue(uValue, cTable, cOper, cKey, @uOutPut)
		EndIf
	EndIf

	If !Empty(cTable)
		RestAreas(aAreas)
	EndIf

EndIf

Return lRet

Function SmCShopJson(aJson, ctable, cOper)

Return SmPrJSNEE(aJson, ctable, cOper)

//----------------------------------------------------------------------------------
/*/{Protheus.doc} SmPrJSNEE
Faz a associação de campos com os respectivos valores para envio à api

@param [aJson], array, Json com os parâmetros do layout
@param [cTable], caracter, Tabela a processar
@param [cOper], caracter, Tipo da operação (inserção/alteração)
@author Thiago Oliveira Santos
@since 21/01/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Function SmPrJSNEE(aJson, cTable, cOper)
Local aReturn := Array(#)
Local uOutPut
Local nK

For nK := 1 To Len(aJson:aKeys)
	If !Empty(cTable)
		dbSelectArea(cTable)
	EndIf
	If ProcValue(aJson:aValues[nK], cTable, cOper, aJson:aKeys[nK], @uOutPut)
		aReturn[#aJson:aKeys[nK]] := uOutPut
	EndIf
Next

Return aReturn

//----------------------------------------------------------------------------------
/*/{Protheus.doc} ProcValue
Processamento de valores. Executa o tratamento para cada tipo de valor.

@param [uValue], indefinido, Valor que será definido de acordo com o tipo
@param [cTable], caracter, Tabela a processar
@param [cOper], caracter, Tipo da operação (inserção/alteração)
@param [cKey], caracter, Chave de busca
@param [uOutPut], indefinido, será tratado de acordo com o tipo
@author Thiago Oliveira Santos
@since 21/01/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Static Function ProcValue(uValue, cTable, cOper, cKey, uOutPut)
Local cValType := Valtype(uValue)
Local lRet     := .f.
Local oErr
Default cKey := ""

If cValType == "C"
	TRY
		uOutPut := &(uValue)
		If ValType(uOutPut) == "C"
			uOutPut := Alltrim(uOutPut)
		EndIf
	CATCH TO oErr
		THROW "A chave " + cKey + " gerou o seguinte erro:" + CRLF + oErr:ErrorStack
	ENDTRY
	lRet := .T.
ElseIf cValType == "O"
	lRet := ProcField(uValue, cOper, @uOutPut, cKey)
Else
	THROW "Chave " + cKey + " inválida" 
EndIf

Return lRet

//----------------------------------------------------------------------------------
/*/{Protheus.doc} SmContains
Retorna determinado valor com os devidos separadores e caso não seja caseSensitive,
em maiúsculas. Usado para o nome dos campos do layout.

@param [cValue], indefinido, Valor que será tratado
@param [cScope], caracter, Escopo
@param [cSeparator], caracter, Separador utilizado
@param [lCaseSensitive], lógico, Define se diferencia ao tamanho das letras
@author Thiago Oliveira Santos
@since 21/01/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Function SmContains(cValue, cScope, cSeparator, lCaseSensitive)
Local cV1
Local cV2
Default cValue := ""
Default cScope := ""
Default cSeparator := ""
Default lCaseSensitive := .F.

cV1 := IIF(lCaseSensitive, cValue, Lower(cValue))
cV2 := IIF(lCaseSensitive, cScope, Lower(cScope))


Return cSeparator + cV1 + cSeparator $ cSeparator + cV2 + cSeparator