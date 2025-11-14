#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Static clastTable

/*/{Protheus.doc} SmSQlExec
Executa uma expressão SQL e retorna o nome do cursor resultante

@param cSQL, character, Expressão SQL a executar
@param cTable, character, Tabella base da execução. Usado para decidir se pega do DB normal ou do de domínio

@return character, cursor resultante ou vazio, no caso de falha

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmSQlExec(cSQL, cTable, cCursorName)
Local lContinue := .T.
Local nDomain
Local cTmp       := cCursorName

While lContinue
	lContinue := .F.
	TRY
		Default cTmp := GetNextAlias()
		If Select(cTmp) > 0
			(cTmp)->(dbCloseArea())
		EndIf
		nDomain := FWDomainConn(cTable)
		dbSelectArea(0)
		FWLogMsg("INFO", "LAST", "POOL", "JOBEXECUTING", "BEGIN", , cSQL)
		dbUseArea( .T., "TOPCONN", TcGenQry(,, cSQL), cTmp, .F., .T. )
	CATCH TO oErr
		If !(lContinue := ErrNoTable(oErr:Description))
			ConOut("****************************** SQL *****************************")
			ConOut(cSQL)
			ConOut("****************************** SQL *****************************")
			ConOut(oErr:ErrorStack)
			FWDomainConn(nDomain)
			SMTHROW TYPE "SQLERROR" ERROR "Erro na consulta SQL"
			cTmp := cCursorName
		EndIf
	ENDTRY
End

FWDomainConn(nDomain)

Return cTmp

/*/{Protheus.doc} SmSQlRun
Executa uma expressão SQL sem RESULTSET, como UPDATE ou DELETE

@param cSQL, character, Expressão SQL a executar
@param cTable, character, Tabella base da execução. Usado para decidir se pega do DB normal ou do de domínio

@return boolean, se a execução teve sucesso

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmSQlRun(cSQL, cTable, bIgnoreError)
Local lContinue := .T.
Local cMsg
Local nRet      := 0
Local nDomain


While lContinue
	nDomain := FWDomainConn(cTable)
	//Não vamos logar um ignorant oversized SQL of hell, para não onerar demais 
	FWLogMsg("INFO", "LAST", "POOL", "JOBEXECUTING", "BEGIN", , Left(cSQL, 100000))
	nRet := TCSQLExec(cSQL)
	If nRet >= 0
		FWDomainConn(nDomain)
		lContinue := .F.
	ElseIf !(lContinue := ErrNoTable(cMsg := TCSQLError()))
		FWDomainConn(nDomain)
		ConOut("****************************** SQL (" + cValToChar(nRet) + ") ***********************")
		ConOut(cMsg)
		ConOut("****************************************************************")
		ConOut(cSQL)
		ConOut("****************************** SQL *****************************")
		If !Empty(bIgnoreError) .And. !Empty(cMsg)
			lContinue := FWEval(bIgnoreError, cMsg)
		EndIf
		If !lContinue
		SMTHROW TYPE "SQLERROR" ERROR "Erro na cláusula SQL"
		EndIf
		cTmp := ""
	Else
		FWDomainConn(nDomain)
	EndIf
EndDo

Return (nRet >= 0)

/*/{Protheus.doc} ErrNoTable
Esta função analisa o erro retornado pelo SQL para decidir se precisa atualizar a 
estrutura de alguma tabela. SmSQLUtils trata para que a função não seja usada
duas vezes para tentar processar a mesma tabela, evitando laços infinitos
devido a cláusulas sql erradas

@param cMsg0, character, Mensagem a ser analisada

@return boolean, se pode tentar executar novamente o SQL ou não

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Static Function ErrNoTable(cMsg0)
Local lRet       := .F.
Local cMsg       := Upper(cMsg0)
Local nAt        := At("NOME DE OBJETO '", cMsg)
Local nAt2       := At("' INVÁLIDO.", cMsg)
Local nI         := 1
Local aDelim     := {	{"INVALID OBJECT NAME '", "'.", .F.};
					,	{"INVALID COLUMN NAME '", "'.", .T.};
					,	{"INVALID COLUMN NAME '", "'.", .T.};
					,	{"NOME DE COLUNA '", "' INVÁLIDO.", .T.};
					}
Local nDelim     := Len(aDelim)
Local nLen
Local cTab

If nAt > 0 .And. nAt2 > 0
	cTab := SubStr(cMsg, nAt+16, nAt2 - nAt - 16)
Else
	While (Empty(nAt) .Or. Empty(nAt2)) .And. nI <= nDelim
		nAt        := At(aDelim[nI, 1], cMsg)
		nAt2       := At(aDelim[nI, 2], cMsg)
		If nAt > 0 .And. nAt2 > 0
			nLen := Len(aDelim[nI, 1])
			cTab := SubStr(cMsg, nAt + nLen, nAt2 - nAt - nLen)
			If aDelim[nI, 3]
				cTab := FTable(cTab)
			EndIf
			Exit
		EndIf
		nI++
	EndDo
EndIf

If !Empty(cTab) .And. (Empty(clastTable) .Or. clastTable != cTab) .And. ChkFile(cTab)
	clastTable := cTab
	lRet := .T.
EndIf

Return lRet

Static aSQLVersion
Function SMSQLVersion()
Local cTmp

If Empty(aSQLVersion)
	#IFDEF TOP
	 	If !Empty(cTmp := SmSQlExec("SELECT CONVERT(VARCHAR(254), @@version) AS VERSION"))
	 		dbGoTop()
	 		aSQLVersion := Left(VERSION, 25)
	 		aSQLVersion := {"MSSQL", Right(aSQLVersion, 4)}
	 		dbCloseArea()
	 	EndIf
	 #ELSE
	 	aSQLVersion := {"CTREECDX", "1.0"}
	 #ENDIF
 EndIf
 
Return aSQLVersion

Function SMSQLCount(cQuery, cAuxQry)
Default cAuxQry := ""

Return "SELECT COUNT(*) AS count FROM ( SELECT " + cQuery +") AS orig" + cAuxQry

/*/{Protheus.doc} SMSQLQuery
Monta a cláusula SQL baseada nos fragmentos fornecidos

@param cSelect, character, Início do select. Só deve conter a cláusula SELECT ou SELECT TOP N
@param cQuery, character, Fragmento com os campos a serem retornados + cláusula FROM e WHERE
@param cOrderBy, character, Fragmento com o order By
@param lQryCount, boolean, se deve inserir o campo QryCount com o total de registros

@return character, SQL a ser executado

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SMSQLQuery(cSelect, cQuery, cOrderBy, lQryCount)
Local cRet := cSelect

Default cOrderBy := ""
Default lQryCount := .T.

If lQryCount
	cRet += " COUNT(*) over () QRYCount," 
EndIf

cRet += cQuery + NVL(cOrderBy, "")

Return cRet

/*/{Protheus.doc} SmSQLMeta
Substitui expressões simples por fragmentos de SQL. Usado para evitar poluição nos layouts de REST
em casos bem específicos e evitar que comandos ISAM sejam usados.

O facilitador de REST, quando encontra um campo no layout com uma expressão que chama uma função, por padrão
ele entende que deverá ser feito um dbGoto na tabela original e executá-la. Isso entende-se como 
comando ISAM, que afeta o desempenho do REST. Quanto menos comandos ISAM puderem ser usados, melhor.

As substituições atuais são:

MEMO(campo)
	Transforma em um CAST do SQL para um varchar de 8000 caracteres. Se o campo memo em questão puder ser
	maior do que isso, então esta função não deve ser usada e o layout deve continuar usando comando ISAM

SUBSTRING(campo, nIni, nLen)
	Usa um substring do próprio SQL, no lugar de comando advpl

 GETCOMBODESCRIPTION
 	Deve ser usado no lugar de GetCmbDsc, para que a linha seja identificada corretamente, SQL seja usado
 	para obter o valor do campo e, a partir disso, o dicionário seja consultado pra receber a descrição do
 	combobox

@param cChild, character, nome da tabela estrangeira/filha
@param cValParent, character, valor da entidade pai. Se informado, não é preciso passar nenhuma outra informação do pai
@param cParent, character, Tabela pai
@param lNotDeleted, boolean, Se a condição para excluir linhas deletadas do filho deve ser inclusa (padrão true)
@param cAliasChild, character, Alias a ser usado para a tabela filha (não obrigatório)
@param cAliasParent, character, Alias a ser usado para a tabela pai (não obrigatório)

@return character, Fragmento de SQL contendo a condição de amarração por filial entre as entidades

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmSQLMeta(cField, cFieldAlias, nSize, nType, cSuffix)
Local nAux
Local cMemo := Upper(cField)
Default nType := 1
Default cSuffix := ""

If cMemo = "MEMO("
	cField := SubStr(cField, 6, Len(cField) - 6)
	Default cFieldAlias := cField
	cFieldAlias += cSuffix
	cField := "IsNull(Cast(Cast(" + cField + " As VarBinary(8000)) as VarChar(8000)),'')"
	nSize := 8000
Elseif cMemo = "SUBSTRING("
	nAux := rat(",", cField)
	nSize := Val(SubStr(cField, nAux + 1, Len(cField) - nAux - 1))
	nAux := at(",", cField)
	Default cFieldAlias := SubStr(cField, 11, nAux - 11)
	cFieldAlias += cSuffix
ElseIf cMemo = "GETCOMBODESCRIPTION("
	nAux := at(",", cMemo)
	cField := SubStr(cMemo, 21, IIF(nAux > 0, nAux, Len(cMemo)) - 21)
	cFieldAlias := IIF(nAux == 0, cField, SubStr(cMemo, nAux + 1, Len(cMemo) - nAux - 1))
	cFieldAlias += cSuffix
	If nType == 2
		cFieldAlias := "GetCmbDsc('" + FTable(cField) + "', '" + cField + "', " + cFieldAlias + ")"
	EndIf
EndIf

Return

/*/{Protheus.doc} SmHasResult
Verifica se o cursor atual tem registros retornados ou está vazio

@return boolean, se o cursor atual tem registros retornados ou está vazio

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmHasResult()

Return !Bof() .Or. !Eof()

/*/{Protheus.doc} SmSubRegFil
Monta a amarração de filial entre uma tabela pai e filha, para ser usada em joins

@param cChild, character, nome da tabela estrangeira/filha
@param cValParent, character, valor da entidade pai. Se informado, não é preciso passar nenhuma outra informação do pai
@param cParent, character, Tabela pai
@param lNotDeleted, boolean, Se a condição para excluir linhas deletadas do filho deve ser inclusa (padrão true)
@param cAliasChild, character, Alias a ser usado para a tabela filha (não obrigatório)
@param cAliasParent, character, Alias a ser usado para a tabela pai (não obrigatório)

@return character, Fragmento de SQL contendo a condição de amarração por filial entre as entidades

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmSubRegFil(cChild, cValParent, cParent, lNotDeleted, cAliasChild, cAliasParent)
Local nFil
Local nFil2
Local cRet  := ""
Local cValFil
Local cValEmp
Local cFieldParent
Local cFieldChild
Default lNotDeleted := .T.
Default cAliasChild := cChild

If cChild != "SXY" .And. (Empty(cParent) .Or. cParent != "SXY")
	nFil  := Len(Alltrim(IIF(!Empty(cValParent), cValParent, ;
						IIF(cParent == "SX6","0000", xFilial(cParent)))))
	nFil2 := 	IIF(cChild == "SX6",4,Len(Alltrim(xFilial(cChild))))

	If nFil > 0 .And. nFil2 > 0
		If !Empty(cValParent)
			cValFil := "'" + cValParent + "'"
			cValEmp := "'" + Left(cValParent, 2) + "'"
		Else
			Default cAliasParent := cParent
			If cParent == "SX6"
				 cFieldParent := cAliasParent + "." + FPrefix(cParent) + "_FIL"
			Else
			cFieldParent := cAliasParent + "." + FPrefix(cParent) + "_FILIAL"
		EndIf
		EndIf
		If cChild == "SX6"
			cFieldChild := cAliasChild + "." + FPrefix(cChild) + "_FIL"
		Else
			cFieldChild := cAliasChild + "." + FPrefix(cChild) + "_FILIAL"
		EndIf
		If nFil == nFil2
			//Se ambas forem centralizadas ou ambas decentralizdas, a relação é simples
			If Empty(cValParent)
				cRet += cFieldChild + " = " + cFieldParent
			Else
				cRet += cFieldChild + " = " + cValFil
			EndIf
		ElseIf nFil == 2
			//Se a entidade principal é centralizada, a relação é com substring
			If Empty(cValParent)
				cRet += "Substring(" + cFieldChild + ",1,2) = " + cFieldParent
			Else
				cRet += "Substring(" + cFieldChild + ",1,2) = " + cValEmp
			EndIf
		Else
			//Se a entidade principal é decentralizada, a relação é com substring
			If Empty(cValParent)
				cRet += cFieldChild + " = Substring(" + cFieldParent + ",1,2)"
			Else
				cRet += cFieldChild + " = " + cValEmp
			EndIf
		EndIf
		If lNotDeleted
			cRet += " and "
		EndIf
	EndIf
EndIf

If lNotDeleted
	cRet += cAliasChild + ".D_E_L_E_T_ = ''"
EndIf 

Return cRet

/*/{Protheus.doc} SmSQLLeftSimple
Monta um left join com tabelas simples, isto é, tabelas
onde a chave primária só tem filial e um código, ou apenas o código mesmo

@param cChild, character, nome da tabela estrangeira
@param cChildField, character, campo chave da tabela estrangeira
@param aPars, array, O valor de cada posição esperado: 1- Tabela pai, 2- Campo pai, 3-Alias para a tabela estrangeira (não obrigatório), 4- Alias para a tabela pai (não obrigatório)

@return character, Fragmento de SQL contendo o LEFT JOIN com a tabela estrangeira

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmSQLLeftSimple(cChild, cChildField, aPars)
Local cAux := GetPos(aPars, 3, "")

cAux += IIF(Empty(cAux), "ON ", " ON ")
cAux := "LEFT JOIN " + cChild + " " + cAux
cAux += SmSubRegFil(cChild,, aPars[1],, GetPos(aPars, 3),  GetPos(aPars, 4))
cAux += " and " + GetPos(aPars, 3, cChild) + "." + cChildField + " = "
cAux += IIF(isAlpha(Left(aPars[2], 1)), GetPos(aPars, 4, aPars[1]) + "." + aPars[2], aPars[2])

Return cAux

/*/{Protheus.doc} SmSQlGet
Executa uma consulta que retorna um único valor, ou uma tupla.

@param cTable, character, Tabella base da execução.
@param cFields, character, expressão para os campos
@param cFilter, character, expressão para o filtro. Filial é automaticamente delimitada, assim como registros deletados
@param cFilFilt, character, filial a ser filtrada. Padrão cFilAnt
@param cFrom, character, cláusula FROM. Padrão cTable

@return undefined, o valor do único campo em cFields, ou um array com o valor dos campos solicitados

@author thiago.santos
@since 04/10/2016
@version 1.0
/*/
Function SmSQLGet(cTable, cFields, cFilter, cFilFilt, cFrom)
Local nSelect := Select()
Local cSQL := "SELECT TOP 1 " + cFields + " FROM " + IIF(cFrom == nil, cTable, cFrom) + " WHERE "
Local nCount, nI
Local uRet
Default cFilFilt := cFilAnt

cSQL += SmSubRegFil(cTable, xFilial(cTable, cFilFilt))

If !Empty(cFilter)
	cSQL += " and " + cFilter
EndIf

SmSQLExec(cSQL, cTable)
If SmHasResult()
	nCount := FCount()
	If nCount == 1
		uRet := FieldGet(1)
	Else
		uRet := Array(nCount)
		For nI := 1 to nCount
			uRet[nI] := FieldGet(nI)
		Next
	EndIf
EndIf
dbCloseArea()
dbSelectArea(nSelect)
Return uRet

/*/{Protheus.doc} SmCtrlFields
Função auxilair para montar selects com os campos de controle. Isso é importante quando
selects muito customizados precisam ser montados para algum serviço rest

@param cAlias, character, Alias da tabela de onde os campos serão resgatados
@param lEmpty, boolean, Se deve apenas criar os campos em branco com o alias em questão
@param cAliasField, character, Tabela para gerar um alias diferente para o campo (pega da sf1, mas deixa como d1_. Importante quando um union é feito)

@return character, fragmento SQL com os campos de controle

@author thiago.santos
@since 20/10/2016
@version 1.0
/*/
Function SmCtrlFields(cAlias, lEmpty, cAliasField, cAggreg)
Local cPrf := FPrefix(cAlias) + "_"
Local cSuffix := ""
Local cRet 
Default lEmpty := .F.

If lEmpty
	cPrf := "'' " + cPrf
EndIf

If !Empty(cAliasField)
	cSuffix := FPrefix(cAliasField) + "_"
EndIf

cRet := _a(cPrf, "MSDT", cSuffix, cAggreg) + ","
cRet += _a(cPrf, "MSAPPI", cSuffix, cAggreg) + ","
cRet += _a(cPrf, "MSAPPA", cSuffix, cAggreg) + ","
cRet += _a(cPrf, "MSUSRI", cSuffix, cAggreg) + ","
cRet += _a(cPrf, "MSUSRA", cSuffix, cAggreg)

Return cRet

/*/{Protheus.doc} SmCtrlValues
Retorna valores de campos internos, prontos para serem concatenados em um insert

@param cMSDT, character, Valor a ser assumido pelo MSDT (padrão SmDateTime())
@param lMSDT, boolean, Se deverá retornar MSDT concatenado (padrão .T.)
@param lMSAPP, boolean, Se deverá retornar os campos de controle de app concatenados (padrão .T.0

@return character, a string com os valores de campos de controle, pronta para ser concatenada em um insert

@author thiago.santos
@since 09/11/2016
@version 1.0
/*/
Function SmCtrlValues(cMSDT, lMSDT, lMSAPP)
Local cLine := ""

Default lMSDT := .T.
Default lMSAPP := .T.

If lMSDT
	Default cMSDT := SmDateTime()
	cLine += Any2dbStr(cMSDT)
EndIf
If lMSAPP
	If !Empty(cLine)
		cLine += ","
	EndIf
	cLine += Any2Dbstr(Fly01AppId())
	cLine += "," + Any2Dbstr(Fly01AppId())
	cLine += "," + Any2Dbstr(Fly01AppUser())
	cLine += "," + Any2Dbstr(Fly01AppUser())
EndIf

Return cLine

//Função auxiliar para Montar o campo para SmCtrlFields
Static Function _a(cPrf, cField, cSuffix, cAggreg)
Local cRet := cPrf + cField

If !Empty(cAggreg)
	cRet := cAggreg + "(" + cRet + ")"
EndIf

If !Empty(cSuffix)
	cRet += " " + cSuffix + cField
ElseIf !Empty(cAggreg)
	cRet += " " + cPrf + cField
EndIf

Return cRet

/*/{Protheus.doc} SmGetRecno
Apenas para TOP: retorna o último recno usado para a tabela informada

@param cMSDT, character, Valor a ser assumido pelo MSDT (padrão SmDateTime())
@param lMSDT, boolean, Se deverá retornar MSDT concatenado (padrão .T.)
@param lMSAPP, boolean, Se deverá retornar os campos de controle de app concatenados (padrão .T.0

@return character, a string com os valores de campos de controle, pronta para ser concatenada em um insert

@author thiago.santos
@since 09/11/2016
@version 1.0
/*/
Function SmGetRecno(cTable)
Local aArea := GetArea()
Local cA := SmSQLExec("SELECT MAX(R_E_C_N_O_) RECANT FROM " + cTable, cTable)
Local nRet

dbSelectArea(cA)
nRet := IIf(Eof() .and. Bof(), 0, FieldGet(1))
dbCloseArea()

RestArea(aArea)
Return nRet

/*/{Protheus.doc} SmHasFilial
Determina se a tabela informada possui campo de filial

@param cTable, character, Tabela a ser checada
@param aTemp, array, Array bidimensional com valores a incluir em uma tabela (a primeira linha são os campos). Se informado e dentro da linha 1 já houver o campo filial, a função retorna .F.

@return boolean, se a tabela possui ou não o campo filial

@author thiago.santos
@since 09/11/2016
@version 1.0
/*/
Function SmHasFilial(cTable, aTemp)
Local cFilField := SmFilialField(cTable)
Local lRet := .T.

If !Empty(aTemp)
	lRet := (aScan(aTemp[1], cFilField) == 0) .And. (cTable)->(FieldPos(cFilField) > 0)
Else
	lRet := (cTable)->(FieldPos(cFilField) > 0)
EndIf

Return lRet


/*/{Protheus.doc} SmFilialField
Retorna o nome do campo filial para a tabela em questão

@param cTable, character, Tabela a ser checada

@return character, o nome do campo filial nesta tabela

@author thiago.santos
@since 09/11/2016
@version 1.0
/*/
Function SmFilialField(cTable)

Return FPrefix(cTable) + "_FILIAL"

/*/{Protheus.doc} SmInsertFrom
Executa um "insert select from", na tabela especificada. Esta funçao trata de gerar o recno
e de atualizar os campos de controle corretamente.

@param cTable, character, Tabela a receber o Insert
@param cFields, character, Campos a serem preenchidos
@param cSelect, character, campos que formarão a cláusula Select do set a ser incluído
@param cQuery, character, Informar a cláusula a partir do from (não deve começar com " FROM ")
@param cRecnoBase, character, Aqui deve-se informar um campo que servirá como base para de sequência para gerar o recno. O padrão dele é 'R_E_C_N_O_' mas, se em cQuery for usado um inner join, é preciso especificar esse campo para não ocorrer ambiguidade

@return boolean, o Retorno do tcsqlExec

@author thiago.santos
@since 09/11/2016
@version 1.0
/*/
Function SmInsertFrom(cTable, cFields, cSelect, cQuery, cRecnoBase)
Local lFilial := SmHasFilial(cTable)
Local cSQL  := "INSERT INTO " + cTable + "(R_E_C_N_O_," + SmCtrlFields(cTable)
Local cMSDT := SmDateTime()
Local cLock := cTable + "_SUPERINSERT"
Local lRet

If cRecnoBase == nil
	cQuery     := Ltrim(cQuery)
	cRecnoBase := at(" ", cQuery)
	If cRecnoBase > 0
		cRecnoBase := Left(cQuery, cRecnoBase - 1) + "."
	Else
		cRecnoBase := ""
	EndIf
	cRecnoBase += "R_E_C_N_O_"
EndIf

If lFilial
	cSQL += "," + SmFilialField(cTable)
EndIf

FWBeginCritical(cLock)
cSQL += "," + cFields + ") SELECT " + Any2dbStr(SmGetRecno(cTable)) + " + ROW_NUMBER() over (order by " + cRecnoBase + "),"
cSQL += SmCtrlValues(cMSDT) + ","
If lFilial
	cSQL += Any2DbStr(xFilial(cTable)) + ","
EndIf 
cSQL += cSelect + " FROM " + cQuery

lRet := SmSQlRun(cSQL, cTable)

TCRefresh(cTable)
FWEndCritical(cLock)

Return lRet

/*/{Protheus.doc} SmUpdateFrom
Executa um "UPDATE FROM", na tabela especificada. Esta funçao trata de atualizar os campos de controle corretamente.
A operação já ignora os registros deletados de cTable e os que não pertencem à filial atual

@param cTable, character, Tabela a receber o Insert
@param cSET, character, Campos atribuídos da cláusula SET
@param cFROM, character, Cláusula FROM (opcional)
@param cWHERE, character, Cláusula WHERE (opcional)

@return boolean, o Retorno do tcsqlExec

@author thiago.santos
@since 09/11/2016
@version 1.0
/*/
Function SmUpdateFrom(cTable, cSET, cFROM, cWhere, lSetFil)
Local cSQL  := "UPDATE " + cTable + " SET " + cSET
Local cMSDT := SmDateTime()
Local cPrf  := FPrefix(cTable) + "_"
Local lRet
Default lSetFil := .T.

cSQL += "," + cPrf + "MSDT=" + Any2DBStr(cMSDT)
cSQL += "," + cPrf + "MSAPPA=" + Any2DBStr(Fly01AppId())
cSQL += "," + cPrf + "MSUSRA=" + Any2Dbstr(Fly01AppUser())

If !Empty(cFROM)
	cSQL += " FROM " + cFROM
EndIf

If lSetFil
	cSQL += " WHERE " + SmSubRegFil(cTable, xFilial(cTable))
	If !Empty(cWHERE)
		cSQL += " and (" + cWHERE + ")"
	EndIf
ElseIf !Empty(cWHERE)
	cSQL += " WHERE " + cWHERE
EndIf

lRet := SmSQlRun(cSQL, cTable)

Return lRet

/*/{Protheus.doc} SmSQlExists
Função para montar uma query simples verificando se existe algum registro atendendo a condição
especificada

@param cSQL, character, Cláusula SQL a executar
@param cTable, character, Tabela pivô

@return boolean, se existem registros que atendam a pesquisa

@author thiago.santos
@since 04/10/2016
@version 1.0
/*/
Function SmSQlExists(cSQL, cTable)
Local nSelect := Select()
Local cQuery := "SELECT 1 WHERE EXISTS (" + cSQL + ")"
Local lRet
SmSQLExec(cQuery, cTable)
lRet := SmHasResult()
dbCloseArea()
dbSelectArea(nSelect)

Return lRet

/*/{Protheus.doc} SQLJoinFil
Monta um inner join com xx2 ou xx1, se necessário, para otimizar pesquisas que não devem filtrar por filial

@param cTab, character, Tabela principal

@return character, fragmento SQL com inner join ou string vazia, caso cTab não possua campo de filial

@author thiago.santos
@since 17/11/2016
@version 1.0
/*/
Function SQLJoinFil(cTab)
Local cRet := ""
Local lDecent

If SmHasFilial(cTab)
	lDecent := Len(Alltrim(xfilial(cTab))) > 2
	cRet := " INNER JOIN XX2 ON XX2.D_E_L_E_T_ = '' and "
	cRet += SmFilialField(cTab) + " = XX2_GRUPO"
	If lDecent
		cRet += "+XX2_CODFIL and XX2_CODFIL = '01'"
	Else
		cRet += " and (XX2_ACCESS = '1' or XX2_CODFIL = '01')"
	EndIf
EndIf

Return cRet

/*/{Protheus.doc} SmMetaQuery
Função usada para fazer substituições nas expressões explicitamente SQL dos layouts de GET

Atualmente, as substituições existentes:
&XFILLIAL(CHILD, PARENT, [NOTDELETED], [ALIASCHILD], [ALIASPARENT])
	Monta a amarração de filial entre as entidades pais e filho e também trata para não retornar registros deletados
&LEFT_SED(PARENT, PARENTFIELD, [ALIASCHILD], [ALIASPARENT])
	Monta um left join com a SED
&LEFT_SE6(PARENT, PARENTFIELD, [ALIASCHILD], [ALIASPARENT])
	Monta um left join com a SE6

@param cClause, character, Cláusula ou fragmento de SQL

@return cClause, character, Cláusula tratada

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmMetaQuery(cClause, aQuery)
Local cRet := cClause
Local cAux, cAux2
Local cFrag
Local aPars

If Left(cRet, 2) == "{|"
	cRet := Eval(&(cRet), aQuery)
ElseIf Left(cRet, 1) == "&"
	SmSafeExec(SubStr(cRet, 2), {aQuery}, @cRet)
EndIf

Do While !Empty(aPars := GetFun(cRet, "&XFILIAL(", @cFrag))
	If !BetWeen(Len(aPars), 2, 5)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &XFILIAL em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SubRegFil(aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_SED(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SED em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("SED", "ED_CODCAT", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_SE6(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SE6 em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("SE6", "E6_CODCND", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_DA0(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_DA0 em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("DA0", "DA0_CODTAB", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_SA1(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SA1 em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("SA1", "A1_PESSOA", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_SB1(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SB1 em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("SB1", "B1_CODPROD", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_SBM(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SBM em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("SBM", "BM_CODGRP", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_SF4(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SF4 em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("SF4", "F4_COD", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_SAH(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SAH em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("SAH", "AH_CODUM", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_Z14(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_Z14 em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("Z14", "Z14_CODIGO", aPars))
EndDo

Do While !Empty(aPars := GetFun(cRet, "&LEFT_SAG(", @cFrag))
	If !BetWeen(Len(aPars), 2, 3)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SAG em " + cFrag
	EndIf
	cRet := StrTran(cRet, cFrag, SmSQLLeftSimple("SAG", "AG_LOCAL", aPars))
EndDo


Do While !Empty(aPars := GetFun(cRet, "&LEFT_SX5(", @cFrag))
	If !BetWeen(Len(aPars), 3, 5)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Uso errado de &LEFT_SX5 em " + cFrag
	EndIf
	cAux := GetPos(aPars, 4, "SX5")
	cAux2 := SmSQLLeftSimple("SX5", "X5_TABELA", {aPars[1], aPars[2], cAux})
	cAux2 += " and " + cAux + ".X5_CHAVE = " + aPars[3]
	If Len(aPars) > 4
		cAux2 += " and " + cAux + ".X5_ITEM = " + aPars[5]
	EndIf
	cRet := StrTran(cRet, cFrag, cAux2)
EndDo

Return cRet

//Função auxiliar para obtenção de funções em metaexpressões SQL
Static Function GetFun(cExp, cFun, cFrag)
Local nAt
Local aPars

If (nAt := at(cFun, cExp)) > 0
	cFrag := SubStr(cExp, nAt)
	cFrag := Left(cFrag, at(")", cFrag))
	aPars := Substr(cFrag, at("(", cFrag) + 1)
	aPars := Left(aPars, at(")", aPars) - 1)
	If Empty(aPars)
		aPars := {}
	Else
		aPars := StrToKArr(aPars, ",")
		aEval(aPars, {|c, n| aPars[n] := Alltrim(c)})
	EndIf
EndIf

Return aPars

//Função auxiliar para tratamento de valores lógicos em metaexpressões SQL
Static Function metaBool(cVal)
Local lRet := .T.

If !Empty(cVal)
	cVal := Upper(Alltrim(cVal))

	If cVal != ".T." .And. cVal != "TRUE" .And. cVal != ".F." .And. cVal != "FALSE"
		SMTHROW TYPE "SERVERERROR" ERROR "Valor boleano inválido: " + cVal
	EndIf
	lRet := (cVal == ".T." .Or. cVal == "TRUE")
EndIf

Return lRet

//Função auxiliar para obtenção de filtro de filial em metaexpressões SQL
Static Function SubRegFil(aPars)
Local nlen   := Len(aPars)
Local cChild := aPars[1]
Local cParent := aPars[2]
Local lNotDeleted := IIF(nLen > 2, metaBool(aPars[3]), .T.)
Local cAliasChild := IIF(nLen > 3, aPars[4], cChild)
Local cAliasParent := IIF(nLen > 4, aPars[4], cParent)

Return SmSubRegFil(cChild,, cParent, lNotDeleted, cAliasChild, cAliasParent)
