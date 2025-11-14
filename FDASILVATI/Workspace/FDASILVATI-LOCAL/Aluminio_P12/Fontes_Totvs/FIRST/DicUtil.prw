#Include 'Protheus.ch' 
#Include 'DicUtil.ch'
#Include 'ISAMQry.ch'
#include 'sdic.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDicHead
Cria objeto de input a partir de dicionário

@param cTable, Tabela de origem
@param cField, Campo
@param cValue, Valor (Opcional)
@param cTitle, Título (Opcional)

@return Array com o formato de cabeçalho
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetDicHead(cTable, cField, cValue, cTitle, cPicture, aTamanho)
Default cTable := FTable(cField)
Default cValue := cField
Default cTitle := FieldDic(cField, SD_FTITLE, cTable)
Default cPicture := FieldDic(cField, SD_FPICTURE, cTable)
Default aTamanho := TamSX3(cField)

Return {cValue	,, cTitle, cPicture, aTamanho}

//-------------------------------------------------------------------
/*/{Protheus.doc} ArrDicHead
Cria objeto de input a partir de dicionário

@param cTable, Tabela de origem
@param cField, Campo
@param cValue, Valor (Opcional)
@param cTitle, Título (Opcional)

@return Array com o formato de cabeçalho
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function ArrDicHead(cTable, aField, aHeader)
Local cPrefix
Default cTable := FTable(cField)
Default aHeader := {}

AEval(aField, {|aItem| aAdd(aHeader, IIF(ValType(aItem) == "C", ;
								GetDicHead(cTable, aItem), ;
								GetDicHead(cTable, GetPos(aItem,1), GetPos(aItem,2), GetPos(aItem,3), GetPos(aItem,4), GetPos(aItem,5))) ;
							)})

Return aHeader

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSetHead
Retorna coluna de cabeçalho de ShowSet

@param cTable, Tabela de origem
@param cField, Campo
@param cValue, Valor (Opcional)
@param cTitle, Título (Opcional)

@return Array com o formato de cabeçalho
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetSetHead(cTable, cField, cValue, cTitle, cPicture, aTamanho)
Default cTable := FTable(cField)
Default cField := cField
Default cTitle := FieldDic(cField, SD_FTITLE, cTable)
Default cPicture := FieldDic(cField, SD_FPICTURE, cTable)
Default aTamanho := TamSX3(cField)

Return {cTitle, cField, aTamanho}

//-------------------------------------------------------------------
/*/{Protheus.doc} ArrDicHead
Retorna cabeçalho de ShowSet

@param cTable, Tabela de origem
@param cField, Campo
@param cValue, Valor (Opcional)
@param cTitle, Título (Opcional)

@return Array com o formato de cabeçalho
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function ArrSetHead(cTable, aField, aHeader)
Local cPrefix
Default cTable := FTable(aField[1])
Default aHeader := {}

AEval(aField, {|aItem| aAdd(aHeader, AHeadUnic(aItem, cTable)) })

Return aHeader

//-------------------------------------------------------------------
/*/{Protheus.doc} DicInput
Cria objeto de input a partir de dicionário

@param oDlg, Tela onde o objeto será criado
@param nLine, Posição vertical
@param nCollumn, Posição horizontal
@param cTable, Tabela
@param cField, Campo
@param uVar, Variável que receberá o valor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function DicInput(oDlg, nLine, nCollumn, cTable, cField, uVar)
Local cConPad   := FieldDIC( cField, SD_FCONPAD, cTable)
Local oInput

If Len(aComboBox := DicCombo(cField, cTable)) > 0
	@  nLine, nCollumn MSCOMBOBOX oInput ;
		VAR uVar ;
		ITEMS aComboBox ;
		SIZE 83 ,50 ;
		OF oDlg PIXEL
Else
	@  nLine, nCollumn MSGET oInput ;
		VAR uVar ;
		SIZE 40 ,10 ;
		F3 cConPad ;
		OF oDlg PIXEL
EndIf

Return oInput

/*/{Protheus.doc} DicCombo
Retorna os itens de combobox do campo solicitado

@param cField, character, Campo
@param cTable, character, Tabela (default implícito no campo)

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
Function DicCombo(cField, cTable)
Local cComboBox := FieldDIC( cField, SD_FCOMBOBOX, cTable)
Local aRet      := IIF(EMPTY(cComboBox), {}, StrToKArr(cComboBox, ";"))
Local aLin
Local nI

For nI := 1 To Len(aRet)
	If at("=&", aRet[nI]) > 0
		aLin := StrToKArr(aRet[nI], "=")
		aRet[nI] := aLin[1] + "=" + &(SubStr(aLin[2], 2))
		aSize(aLin, 0)
	EndIf
Next
Return aRet

/*/{Protheus.doc} GetCmbDsc
Retorna a descrição de um código de um campo combobox

@param cTable, Tabela
@param cField, Campo
@param cValue, Valor a Buscar

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
Function GetCmbDsc(cTable, cField, cValue)
Local aComboBox
Local cRet      := ""
Local nPos
Default cTable := FTable(cField)

aComboBox := FieldDIC( cField, SD_FCOMBOBOX, cTable)
If !Empty(aComboBox)
	aComboBox := Split(aComboBox, ";",, {|cItem| Split(cItem, "=") })
	If (nPos := aScan(aComboBox, {|aLine| Alltrim(aLine[1]) == Alltrim(cValue) })) > 0
		cRet := aComboBox[nPos, 2]
	EndIf
EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCmbHash
Retorna a descrição de um código de um campo combobox

@param cTable, Tabela
@param cField, Campo
@param cValue, Valor a Buscar

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetCmbHash(cTable, cField)
Local aComboBox := FieldDIC( cField, SD_FCOMBOBOX, cTable)
Local oHash     := HashMap():New()
Local aSplit    := Split(aComboBox, ";",, {|cItem| Split(cItem, "=") })
Local nI

For nI := 1 To Len(aSplit)
	oHash:Put(aSplit[nI][1], aSplit[nI][2])
Next 

Return oHash

//-------------------------------------------------------------------
/*/{Protheus.doc} TitleSX3
Retorna o título do campo

@param cField, Nome do campo. Deve seguir a convenção de nome de campos
@param cTable, Nome da tabela, caso o campo infrinja a convenção de nome de campos

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TitleSX3(cField, cTable)
Default cTable := FTable(cField)

return FieldDIC( cField, SD_FTITLE, cTable)

/*/{Protheus.doc} SmTbName
Retorna o nome da tabela

@param cTable, character, tabela a procurar o nome

@return character, o nome da tabela indicada

@author thiago.santos
@since 04/07/2013
@version 1.0
/*/
Function SmTbName(cTable)
Local aDic := SMALLDIC(cTable)
Local cRet

If !Empty(aDic)
	cRet := SmArrPesq(aDic, 1, cTable, 2, cTable)
Else
	cRet := cTable
EndIf

Return cRet

/*/{Protheus.doc} TypeSX3
Retorna o tipo do campo

@param cField, character, Nome do campo. Deve seguir a convenção de nome de campos
@param cTable, character, Nome da tabela, caso o campo infrinja a convenção de nome de campos
@return character, Tipo do campo

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
Function TypeSX3(cField, cTable)
Default cTable := FTable(cField)

return FieldDIC( cField, SD_FTYPE, cTable)

/*/{Protheus.doc} PictSX3
Retorna a picture do campo

@param cField, character, Nome do campo. Deve seguir a convenção de nome de campos
@param cTable, character, Nome da tabela, caso o campo infrinja a convenção de nome de campos
@return character, Tipo do campo

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
Function PictSX3(cField, cTable)
Default cTable := FTable(cField)

Return  FieldDIC( cField, SD_FPICTURE, cTable)

/*/{Protheus.doc} ConPadSX3
Retorna a consulta padrão do campo

@param cField, character, Nome do campo. Deve seguir a convenção de nome de campos
@param cTable, character, Nome da tabela, caso o campo infrinja a convenção de nome de campos
@return character, Nome da consulta padrão

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
Function ConPadSX3(cField, cTable)
Default cTable := FTable(cField)

Return FieldDIC( cField, SD_FCONPAD, cTable)

/*/{Protheus.doc} FTable
Retorna o nome da tabela do campo, a partir da dedução por meio da convenção de nome

@param cField, Nome do campo. Deve seguir a convenção de nome de campos

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
Function FTable(cField)
Local cRet := Left(cField, At("_", cField)-1)

If Len(cRet) == 2
	cRet := IIF(Upper(cRet) == "MV", "SX6", "S"+cRet)
EndIf

Return cRet

/*/{Protheus.doc} FPrefix
Retorna o nome da tabela do campo, a partir da dedução por meio da convenção de nome

@param cField, Nome do campo. Deve seguir a convenção de nome de campos

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
Function FPrefix(cTable)

Return Iif(Left(cTable, 1) == "S", SubStr(cTable, 2), cTable)

/*/{Protheus.doc} AHeadUnic
Cria a aHead usando a mesma lógica da função CriaAhead, porém apenas para um campo

@param cTable, Tabela de origem
@param cField, Campo

@return Array com o formato de aHeader
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
Function AHeadUnic(cCampo, cAlias)
Local aCriaHead
Local lEmpty := Empty(cCampo)

If lEmpty
	cCampo := "A1_OBSERV"
EndIf

If ValType(cCampo) == "C"
	If Empty(cAlias)
		cAlias := FTable(cCampo)
	EndIf
	
	aCriaHead := {FieldDic(cCampo,SD_FTITLE,cAlias),;
					FieldDic(cCampo,SD_FFIELD,cAlias),;
					Iif(Left(FieldDic(cCampo,SD_FPICTURE,cAlias),1)<>"F",FieldDic(cCampo,SD_FPICTURE,cAlias),&(FieldDic(cCampo,SD_FPICTURE,cAlias))),;
					FieldDic(cCampo,SD_FSIZE,cAlias),;
					FieldDic(cCampo,SD_FDECIMAL,cAlias),;
					FieldFunction(FieldDic(cCampo,SD_FVALID,cAlias),VM_INSERT),;
					"",;
					FieldDic(cCampo,SD_FTYPE,cAlias),;
					FieldDic(cCampo,SD_FCONPAD,cAlias),;              
					"",;
					FieldDic(cCampo,SD_FCOMBOBOX,cAlias),;    
					FieldDic(cCampo,SD_FINITPAD,cAlias),;
					.F.,;
					FieldDic(cCampo,SD_FVISUAL,cAlias),;
					FieldFunction(FieldDic(cCampo,SD_FWHEN,cAlias),VM_INSERT),;
					AClone(FieldDic(cCampo,SD_FTRIGGER,cAlias))}
	If lEmpty
		aCriaHead[1] := ""
	EndIf
Else
	aCriaHead := cCampo
EndIf

Return aCriaHead

/*/{Protheus.doc} GetFldStru
Função para criação de estrutura de campos temporários

@param cDicField, character, Nome do campo no dicionário
@param cTmpField, character, Nome do campo da temporário a montar
@param cTable, character, Tabela do dicionário. Padrão tabela implícita

@return Array, Estrutura do campo temporário
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
Function GetFldStru(cDicField, cTmpField, cTable)
Default cTable := FTable(cDicField)
Default cTmpField := cDicField

Return { cTmpField, TypeSX3(cDicField, cTable), TamSX3(cDicField)[1], TamSX3(cDicField)[2] }

/*/{Protheus.doc} TableHash
	Classe para operações genéricas com tabelas
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0
/*/
CLASS TableHash

DATA cTable
DATA cPrefix
DATA aFields
DATA aPrepFuncs

METHOD New(cTable, cPrefix) CONSTRUCTOR
METHOD Get(cField)
METHOD Key(uFields)
METHOD Set(uField, uValue)
METHOD Recno()
METHOD Goto(nPos)
METHOD Seek()
METhod SetOrder()
METHOD FieldName(cField)
METHOD Pict(cField)
METHOD Tam(cField)
METHOD CriaVar(cField)
METHOD Title(cField)
METHOD MaskValue(cField)
METHOD Posicione(nIndex, cChave, cField)
METHOD Soma(nIndex, cChave, cField)
METHOD RegSelect(aHeader, cFiltro, nOrder, cTitle, bFor)
METHOD DoFilter(aPergs_, aHeader_, nOrder, cPergName, cTitle, lOmmitFil)
METHOD GetCmbDsc(cField_)
METHOD GetHeader(aHeader_)
METHOD PrepClause(cStr, aFuncs, bTransform, bRadicals, aDelimIni, aDelimFim, cBlock, nIni, cSplit)
METHOD GetCombo(cField_)

ENDCLASS

/*/{Protheus.doc} New
	Construtor
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cTable, character, Tabela base
@param cPrefix, character, Prefixo a usar (padrão implícito)
/*/
METHOD New(cTable, cPrefix) CLASS TableHash
Local nI
Default cPrefix :=  FPrefix(cTable)+"_"

self:cTable := cTable
self:cPrefix := cPrefix
self:aFields := FieldList(self:cTable)
If Empty(self:cPrefix)
	self:aPrepFuncs := {}
Else
	nI := Len(cPrefix)+1
	self:aPrepFuncs := XSELECT #(SubStr(pTab1[1], nI)), #(IIF(pTab1[SD_FVIRTUAL], &("{|| '"+pTab1[SD_FINITPAD]+"' }"), &("{|| '"+pTab1[1]+"' }"))), 1 ;
						FROM (ARR self:aFields)	
EndIf

Return

/*/{Protheus.doc} Get
	Obtém o campo solicitado
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cField, character, Campo
@return undefined, valor do campo
/*/
METHOD Get(cField) CLASS TableHash

Return (self:cTable)->(&(PrepField(cField, self:aPrepFuncs)))

/*/{Protheus.doc} Key
	Retorna a chave com os campos combinados
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param uField, undefined, O nome de um campo ou um array com nomes de campos.
@return character, chave retornada
/*/
METHOD Key(uFields) CLASS TableHash
Local cRet
Local aField
Local nI

If ValType(uField) == "C"
	aField := { uField }
Else
	aField := uField
EndIf

For nI := 1 To Len(aField)
	If nI == 1
		cRet := (self:cTable)->(&(self:FieldName(aField[nI])))
	Else
		cRet += (self:cTable)->(&(self:FieldName(aField[nI])))
	EndIf
Next

Return cRet

/*/{Protheus.doc} Set
	Atualiza os campos solicitados
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param uField, undefined, nome do campo a atualizar ou um array de elementos {campo, valor}
@param lInclude, boolean, define se o campo será atualizado
@param uValue, undefined, valor do campo (se uField for apenas o nome de um campo)

/*/
METHOD Set(uField, lInclude, uValue) CLASS TableHash
Local aField
Local nI
Default lInclude := .F.

If ValType(uField) == "C"
	aField := { { uField, uValue } }
Else
	aField := uField
EndIf

RecLock(self:cTable, lInclude)
If Valtype(uValue) != "A"
	For nI := 1 To Len(aField)
		(self:cTable)->(&(self:FieldName(aField[nI, 1]))) := aField[nI, 2]
	Next
Else
	For nI := 1 To Len(aField)
		(self:cTable)->(&(self:FieldName(aField[nI]))) := uValue[nI]
	Next
EndIf
MSUnlock()

Return

/*/{Protheus.doc} Recno
	Retorna o número do registro atual
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@return integer, o recno do registro
/*/
METHOD Recno() CLASS TableHash

Return (self:cTable)->(Recno())

/*/{Protheus.doc} Goto
	Move o ponteiro da tabela para a posição solicitada
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param nPos, integer, posição a mover
/*/
METHOD Goto(nPos) CLASS Tablehash

Return (self:cTable)->(dbGoTo(nPos))

/*/{Protheus.doc} Seek
	Executa um dbseek
@author Thiago Oliveira Santos
@since 30/10/2014
@version 1.0

@param xExp, character, expressão procurada
@param lSoftSeek, boolean, se é para executar um softseek
@return boolean, se encontrou o registro
/*/
METHOD Seek(xExp, lSoftSeek) CLASS Tablehash

Return (self:cTable)->(dbSeek(xExp, lSoftSeek))

/*/{Protheus.doc} SetOrder
	Muda a ordem da tabela
@author Thiago Oliveira Santos
@since 30/10/2014
@version 1.0

@param nOrder, numeric, nova ordem a ser aplicada
/*/
METhod SetOrder(nOrder) CLASS Tablehash

Return (self:cTable)->(dbSetOrder(nOrder))

/*/{Protheus.doc} FieldName
	Retorna o nome do campo completo
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cField, character, Campo solicitado
@return character, o nome completo do campo
/*/
METHOD FieldName(cField) CLASS TableHash
Local cRet := self:cPrefix+cField

If aScan(self:aFields, {|aField| aField[1] == cRet }) == 0
	cRet := cField
EndIf

Return cRet

/*/{Protheus.doc} Pict
	Retorna a picture do campo
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cField, character, Campo
@return character, Piture do campo
/*/
METHOD Pict(cField) CLASS TableHash

Return PictSX3(self:FieldName(cField), self:cTable)

/*/{Protheus.doc} Tam
	Retorna o tamanho do campo
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cField, character, Campo
@return array, Tamanho do campo (posição 1, tamanho, posição 2, casas decimais)
/*/
METHOD Tam(cField) CLASS TableHash

Return TamSX3(self:FieldName(cField), self:cTable)

/*/{Protheus.doc} CriaVar
	Executa criavar para o campo
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cField, character, Campo
@return undefined, retorno do criavar do campo
/*/
METHOD CriaVar(cField) CLASS TableHash

Return CriaVar(self:cTable, self:FieldName(cField))

/*/{Protheus.doc} Title
	Retorna o título do campo
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cField, character, Campo
@return character, O Título do campo
/*/
METHOD Title(cField) CLASS TableHash

Return TitleSX3(self:FieldName(cField), self:cTable)

/*/{Protheus.doc} MaskValue
	Retorna o título do campo
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cField_, character, Campo base para a máscara
@param uValue, undefined, Valor a mascarar (padrão valor do campo)

@return character, O valor com a máscara aplicada
/*/
METHOD MaskValue(cField_, uValue) CLASS Tablehash
Local cField := self:FieldName(cField_)
Default uValue := (self:cTable)->(&(cField))

Return ApplyPict(cField, self:cTable, uValue)

/*/{Protheus.doc} Posicione
	Executa um posicione no campo
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param nIndex, integer, índice a utilizar
@param cChave, character, chave a buscar
@param cField, character, campo a buscar
@return undefined, valor do campo
/*/
METHOD Posicione(nIndex, cChave, cField) CLASS TableHash

Return Posicione(self:cTable, nIndex, cChave, self:FieldName(cField))

/*/{Protheus.doc} Soma
	Executa a soma do campo solicitado, para todos os registros que atendem a chave
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param nIndex, integer, índice a utilizar
@param cChave, character, chave a buscar
@param cField, character, campo a somar
@return undefined, resultado da soma
/*/
METHOD Soma(nIndex, cChave, cField) CLASS TableHash

Return dbSum(self:cTable, nIndex, cChave, self:FieldName(cField))

/*/{Protheus.doc} RegSelect
	Executa a soma do campo solicitado, para todos os registros que atendem a chave
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param aHeader, array, Campos a compor o cabeçalho
@param cFiltro, character, chave a buscar
@param nOrder, integer, campo a somar
@param cTitle, character, campo a somar
@param bFor, codeblock, Cláusula FOR do xSelect
@param nSelected, numeric, 1 - Se os registros devem vir selecionados, 0 - se devem vir desselecionados. (Padrão 1)
@return undefined, resultado da soma
/*/
METHOD RegSelect(aHeader_, cFiltro_, nOrder, cTitle, bFor, nSelected) CLASS TableHash
Local cFiltro := PrepField(cFiltro_, self:aPrepFuncs)
Local aHeader := PrepFields(aHeader_, self:aPrepFuncs)
Default nSelected := 1

aHeader := ArrSethead(self:cTable, aHeader)

Return RegSelect(aHeader, self:cTable, cFiltro, nOrder, cTitle, bFor,,,, nSelected)

/*/{Protheus.doc} DoFilter
	Executa a soma do campo solicitado, para todos os registros que atendem a chave
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param aPergs_, array, Campos base para Perguntas
@param aHeader, array, Campos a compor o cabeçalho
@param cFiltro, character, chave a buscar
@param nOrder, integer, campo a somar
@param cPergName, character, Nome da pergunta
@param cTitle, character, campo a somar
@return undefined, resultado da soma
/*/
METHOD DoFilter(aPergs_, aHeader_, cCond_, nOrder, cPergName, cTitle, lOmmitFil,lLoadParam, lShowSet) CLASS TableHash
Local aPergs  := PrepFields(aPergs_, self:aPrepFuncs)
Local aHeader := PrepFields(aHeader_, self:aPrepFuncs)
Local aParams := {}
Local aConds  := {}
Local cCond
Local aRet
Local nI
Default lOmmitFil := .F.
Default lLoadParam := .T. 
Default lShowSet := .T.

//Transforma cabeçalho
aHeader := ArrSethead(self:cTable, aHeader)

//Cria parâmetros e condições
AEval(aPergs, {|uPerg| IIF(ValType(uPerg) == "C", DicQuest(aParams, aConds, uPerg) ;
			, DicQuest(aParams, aConds, GetPos(uPerg,1), GetPos(uPerg,2), GetPos(uPerg,3) ;
				, GetPos(uPerg,4), GetPos(uPerg,5), GetPos(uPerg,6), GetPos(uPerg,7) ;
				, GetPos(uPerg,8), GetPos(uPerg,9), GetPos(uPerg,10), GetPos(uPerg,11) ;
				, GetPos(uPerg,12), GetPos(uPerg,13);
				)) })

If Empty(aParams) .Or. ShowParams(aParams, cPergName, cTitle, /*aParams*/, lLoadParam)
	//Monta filtro
	If !Empty(aParams)
		cCond := BuildCond(aConds)
	EndIf
	
	//Adiciona filtro por filial
	cCond := IIF(lOmmitFil, "", self:FieldName("FILIAL")+" = '"+xFilial(self:cTable)+"'") ;
				+ IIF(!Empty(cCond), " .And. "+cCond, cCond)
	
	//Adiciona filtros adicionais
	If ValType(cCond_) == "C" .And. !Empty(cCond_)
		If !EMPTY(cCond)
			cCond += " .And. "
		EndIf
		cCond += "(" + PrepField(cCond_, self:aPrepFuncs) + ")"
	EndIf
	aRet := RegSelect(aHeader, self:cTable, cCond, nOrder, cTitle,,lShowSet)
EndIf
Default aRet := {}

Return aRet

/*/{Protheus.doc} GetCmbDsc
	Executa a soma do campo solicitado, para todos os registros que atendem a chave
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param cField_, character, Campo de combobox

@return character, Descrição do campo na combobox, ou nulo caso não exista
/*/
METHOD GetCmbDsc(cField_) CLASS TableHash
Local cField := self:FieldName(cField_)

Return GetCmbDsc(self:cTable, cField, (self:cTable)->(&(cField)))


/*/{Protheus.doc} GetHeader
Retorna o header da tabela, dos campos solicitados

@author thiago.santos
@since 21/10/2013
@version 1.0

@param aHeader_, array, campos solicitados para incluir no header
@return array, Header dos campos solicitados
/*/
METHOD GetHeader(aHeader_) CLASS Tablehash

Return XSELECT #(AHeadUnic(self:FieldName(pTab1))) ;
						FROM (ARR aHeader_)

/*/{Protheus.doc} PrepClause
Executa a função PrepClause no contexto da instância

@author thiago.santos
@since 21/10/2013
@version 1.0

@param cStr, string, String a transformar
@param aFuncs, array, Identificadores e transformadores de funções, para tratamento multi-banco
@param bTransform, codeblock, Transformação a aplicar (padrão string segura em advpl)
@param bRadicals, codeblock, transformação do restante do código (padrão mantém sem alteração)
@param aDelimIni, array, Delimitadores iniciais. só serão aceitos delimitadores de 1 caracter por enquanto (padrão "')
@param aDelimFim, array, Delimitadores finais. só serão aceitos delimitadores de 1 caracter por enquanto (padrão "')
@param cBlock, character, Delimitador de bloco de subsittuição (padrão ?)
@param nIni, integer, posição inicial a validar. Utilização voltada para as chamadas recursivas
@param cSplit, character, caracter divisor. Utilize se precisar quebrar o resutlado em vários campos a partir de um caracter

@return character, cStr tratado.
/*/
METHOD PrepClause(cStr, aFuncs, bTransform, bRadicals, aDelimIni, aDelimFim, cBlock, nIni, cSplit) CLASS Tablehash
Local aFuncs0 := self:aPrepFuncs
Local nI
If ValType(aFuncs) == "A" .And. Len(aFuncs) > 0
	aFuncs0 := aClone(aFuncs0)
	For nI := 1 to Len(aFuncs)
		aAdd(aFuncs0, aFuncs[nI])
	next
EndIf

Return PrepClause(cStr, aFuncs0, bTransform, bRadicals, aDelimIni, aDelimFim, cBlock, nIni, cSplit)

METHOD GetCombo(cField_) CLASS Tablehash
Local cField := self:FieldName(cField_)

Return DicCombo(cField, self:cTable)


/*/{Protheus.doc} DicQuest
	Monta uma pergunta baseada no dicionário
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param aParam, array, array de Parâmetros a acumular
@param aConds, array, Array para acúmulo de condicionais
@param cField, character, Campo a se basear
@param lUnique, boolean, Determina se é campo único ou "de até" (padrão .F.)
@param cTable, character, Tabela base (padrão implícito)
@param lRequired, boolean, Se o campo é requerido (padrão lUnique)
@param cTitle, character, Título a usar no campo (padrão do dicionário)
@param uDefault, undefined, Valor default do campo (padrão valor em branco para o tipo)
@param cValid, character, Validação a usar no campo (padrão ".t.")
@param cWhen, character, When a usar no campo (padrão ".t.")
@param aTam, array, Array de tamanho do campo (Padrão do dicionário)
@param cCondPad, character, Consulta padrão a utilizar (Padrão do dicionário)
@param cType, character, Tipo do campo (Padrão do dicionário)
@param aCombo, array, Elementos de combobox. Se preenchido, implica lUnique = .T. (padrão do dicionário)

@return array, aParam incrementado com os parâmetros gerados
/*/
Function DicQuest(aParams	, aConds, cField, lUnique	, lRequired	, cConPad	, cTable	, cTitle;
				, uDefault	, cValid, cWhen	, aTam		, cType		, aCombo, lNoCond)
Local cAux         := ""
Local nAux
Default aParams    := {}
Default aConds     := {}
Default cField     := ""
Default lUnique    := .F.
Default cTable     := FTable(cField)
Default lRequired  := lUnique
Default cTitle     := TitleSX3(cField, cTable)
Default cValid     := ".T."
Default cWhen      := ".T."
Default aTam       := TamSX3(cField)
Default cConPad    := ConPadSX3(cField, cTable)
Default cType      := TypeSX3(cField, cTable)
Default aCombo     := DicCombo(cField, cTable)
Default lNoCond    := .F.

If Len(aCombo) > 0
	Default uDefault := LefT(aCombo[1], at("=", aCombo[1])-1)
	nAux := XSELECT #MAX(Len(pTab1)) FROM (ARR aCombo)
	If ValType(nAux) == "N" .And. aTam[1] < nAux
		aTam[1] := nAux
	EndIf
	aAdd(aParams,{	2 ; //  2 - Combo
			,		cTitle ;//  [2] : Descrição
			,		uDefault ;//  [3] : Numérico contendo a opção inicial do combo
			,		aCombo ;//  [4] : Array contendo as opções do Combo
			,		aTam[1]*5 ;//  [5] : Tamanho do Combo
			,		cValid ;//  [6] : Validação
			,		lRequired ;//  [7] : Flag .T./.F. Parâmetro Obrigatório ?
	} )
	If !lNoCond
		aAdd(aConds, { cField+" == ?Left(MV_PAR"+Padl(Len(aParams), 2, "0")+", Len("+cTable+"->"+cField+"))?", ;
				&("{|| !Empty(MV_PAR"+Padl(Len(aParams), 2, "0")+") }") })
	EndIf
ElseIf cType == "L"
	Default uDefault := .F.
	aAdd(aParams,{	4 ;//4 - CheckBox ( Com Say )
			,		"" ;//[2] : Descrição
			,		uDefault ;//[3] : Indicador Lógico contendo o inicial do Check
			,		TitleSX3(cField, cTable) ;//[4] : Texto do CheckBox
			,		aTam[1]*7 + 15 ;//[5] : Tamanho do Radio
			,		cValid ;//[6] : Validação
			,		.F. ;//[7] : Flag .T./.F. Parâmetro Obrigatório ? //NÃO FAZ SENTIDO SER .T., SE É CHECKBOX SÓ TENHO DUAS OPÇÕES. SE FORÇO ESTAR PREENCHIDO, N PRECISO DA CHECKBOX
	} )
	If !lNoCond
		aAdd(aConds, { cField+" == ?MV_PAR"+Padl(Len(aParams), 2, "0")+"?", ;
					&("{|| !Empty(MV_PAR"+Padl(Len(aParams), 2, "0")+") }") })
	EndIf
Else
	If ValType(uDefault) == "U"
		If cType == "C"
			uDefault := PadR("",TamSX3(cField)[1])
		ElseIf cType == "D"
			uDefault := STOD("")
		ElseIf cType == "N"
			uDefault := VAL(PADL(IIF(aTam[2] == 0, "", "."+Replicate("0", aTam[2])), ;
								IIF(aTam[2] == 0, 0, 1+ aTam[2]), "0"))
		EndIf
	EndIf
	If lUnique
		aAdd(aParams,{	1,;									//-> Tipo do parâmetro (1-Msget)
						cTitle,;							//-> Descrição
						uDefault,;							//-> String contendo o inicializador do campo
						PictSX3(cField, cTable),;		//-> String contendo a Picture do campo
						cValid,;							//-> String contendo a validação
						cConPad,;							//-> Consulta F3
						cWhen,;								//-> String contendo a validação When
						aTam[1]*3 + 15,;	//-> Tamanho do MsGet
						lRequired ;							//-> Flag .T./.F. Parâmetro Obrigatório ?
		})
		If !lNoCond
			aAdd(aConds, { IIF(cType == "D", "DTOS("+cField+")", cField)+" == ?MV_PAR"+Padl(Len(aParams), 2, "0")+"?", ;
					&("{|| !Empty(MV_PAR"+Padl(Len(aParams), 2, "0")+") }") })
		EndIf
	Else
		aAdd(aParams,{	1,;									//-> Tipo do parâmetro (1-Msget)
						TITLE_DE,;							//-> Descrição
						uDefault,;							//-> String contendo o inicializador do campo
						PictSX3(cField, cTable),;		//-> String contendo a Picture do campo
						cValid,;							//-> String contendo a validação
						cConPad,;							//-> Consulta F3
						cWhen,;								//-> String contendo a validação When
						aTam[1]*3 + 15,;	//-> Tamanho do MsGet
						.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?	
		aAdd(aParams,{	1,;									//-> Tipo do parâmetro (1-Msget)
						TITLE_ATE,;							//-> Descrição
						uDefault,;							//-> String contendo o inicializador do campo
						PictSX3(cField, cTable),;		//-> String contendo a Picture do campo
						cValid,;							//-> String contendo a validação
						cConPad,;							//-> Consulta F3
						cWhen,;								//-> String contendo a validação When
						aTam[1]*3 + 15,;	//-> Tamanho do MsGet
						lRequired})							//-> Flag .T./.F. Parâmetro Obrigatório ?
		If !lNoCond
			//---------------------------------------------------------------
			// A String abaixo monta uma macro com a seguinte lógica:
			//	Se MV_PARN1 não for vazio, adiciona cláusula cField >= valor1
			//	Se MV_PARN1 e MV_PARN2 não forem vazios, adiciona .And.
			//	Se MV_PARN2 não for vazio, adiciona cláusula cField <= valor2
			//---------------------------------------------------------------
			aAdd(aConds, ;
						{ &("{|| IIF(!Empty(MV_PAR"+Padl(Len(aParams)-1, 2, "0")+"), "+'"';
								+IIF(cType == "D", "DTOS("+cField+")", cField)+" >= ?MV_PAR"+Padl(Len(aParams)-1, 2, "0")+"?"+'", "") + ' ;
								+"IIF(!Empty(MV_PAR"+Padl(Len(aParams)-1, 2, "0")+") .And. " ;
									+"!Empty(MV_PAR"+Padl(Len(aParams), 2, "0")+"), ' .And. ', '') + " ;
								+"IIF(!Empty(MV_PAR"+Padl(Len(aParams), 2, "0")+"), "+'"' ;
								+IIF(cType == "D", "DTOS("+cField+")", cField)+" <= ?MV_PAR"+Padl(Len(aParams), 2, "0")+"?"+'", "") }') ;
						, &("{|| !Empty(MV_PAR"+Padl(Len(aParams)-1, 2, "0")+") .Or. !Empty(MV_PAR"+Padl(Len(aParams), 2, "0")+") }") } ;
						)
		EndIf
	EndIf
EndIf

Return aParams

/*/{Protheus.doc} BuildCond
	Monta um filtro, baseada na array de condições preenchida pela função DicQuest
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param aConds, array, Array com as condições

@return character, Expressão de filtro
/*/
Function BuildCond(aConds)
Local cRet       := ""
Local cCond
Local nI

For nI := 1 To Len(aConds)
	If Eval(aConds[nI,2])
		If !Empty(cRet)
			cRet += " .And. "
		EndIf
		cCond := aConds[nI,1]
		If ValType(cCond) == "B"
			cCond := Eval(cCond)
		EndIf
		cRet += UnquotTran(cCond)
	EndIf
Next

Return cRet

/*/{Protheus.doc} PrepFields
Prepara os campos de um aHeader, aplicando substituição de alias de campo
	
@author thiago.santos
@since 18/10/2013
@version 1.0
		
@param aHeader, array, Campos a tratar
@param aPrepFuncs, array, Lista de substituição de alias de campo
@param nFieldPos, integer, Posição do array que conterá o campo, se o item for um array

@return array, Novo aHeader, transformado

@example
(examples)

@see (links_or_references)
/*/
Static Function PrepFields(aHeader, aPrepFuncs, nFieldPos)
Default nFieldPos := 1

return XSELECT #(IIF(ValType(pTab1) == "C", ;
								PrepField(pTab1, aPrepFuncs), ;
								Eval({|| pTab1 := aClone(pTab1), ; //Clona a array
										pTab1[nFieldPos] := PrepField(pTab1[nFieldPos], aPrepFuncs) ; //Modifica o primeiro elemento
										, pTab1 }; //Retorna a tabela modificada
								))) ;
					FROM (ARR aHeader)

/*/{Protheus.doc} PrepField
Aplica uma substituição de alias de campo na expressão informada
	
@author thiago.santos
@since 18/10/2013
@version 1.0
		
@param cExpr, character, Expressão a tratar
@param aPrepFuncs, array, Lista de substituição de alias

@return ${return}, ${return_description}
/*/
Static Function PrepField(cExpr, aPrepFuncs)
Local cRet

If Len(aPrepFuncs) == 0
	cRet := cExpr
Else
	cRet := PrepClause(cExpr, aPrepFuncs)
EndIf

return cRet

	
/*/{Protheus.doc} SmTabSnapShot
	Obtém uma cópia dos valores de todos os campos do registro atual da tabela referenciada
@author thiago.santos
@since 20/02/2014
@version 1.0
		
@param cTable, character, Tabela solicitada

@return array, um array com as informações do registro solicitado

/*/
Function SmTabSnapShot(cTable)
Local aSnapShot  := {}
Local aStruct
Local nI
Default cTable := ALIAS()

aStruct := (cTable)->(dbStruct())

For nI := 1 To Len(aStruct)
	aAdd(aSnapShot, { aStruct[nI, 1], (cTable)->(&(aStruct[nI, 1])) }) 
Next

Return aSnapShot

/*/{Protheus.doc} WizQuest
	Monta uma pergunta baseada no dicionário
@author Thiago Oliveira Santos
@since 16/10/2013
@version 1.0

@param aParam, array, array de Parâmetros a acumular
@param aConds, array, Array para acúmulo de condicionais
@param cField, character, Campo a se basear
@param lUnique, boolean, Determina se é campo único ou "de até" (padrão .F.)
@param cTable, character, Tabela base (padrão implícito)
@param lRequired, boolean, Se o campo é requerido (padrão lUnique)
@param cTitle, character, Título a usar no campo (padrão do dicionário)
@param uDefault, undefined, Valor default do campo (padrão valor em branco para o tipo)
@param bValid, character, Validação a usar no campo (padrão ".t.")
@param cWhen, character, When a usar no campo (padrão ".t.")
@param aTam, array, Array de tamanho do campo (Padrão do dicionário)
@param cCondPad, character, Consulta padrão a utilizar (Padrão do dicionário)
@param cType, character, Tipo do campo (Padrão do dicionário)
@param aCombo, array, Elementos de combobox. Se preenchido, implica lUnique = .T. (padrão do dicionário)

@return array, aParam incrementado com os parâmetros gerados
/*/
Function WizQuest(aParams, cField, lRequired, cConPad, cTable, uDefault, bValid, aTam, cType	, aCombo, cHelp, cID, bWhen)
Local cAux         := ""
Local nAux
Default aParams    := {}
Default cField     := ""
Default cTable     := FTable(cField)
Default lRequired  := .F.
Default bValid     := {||.T.}
Default aTam       := TamSX3(cField)
Default cConPad    := ConPadSX3(cField, cTable)
Default cType      := TypeSX3(cField, cTable)
Default aCombo     := DicCombo(cField, cTable)
Default cHelp      := SmNewHelp(cField)
Default cID         := cField
Default bWhen      := {||.T.}

If Len(aCombo) > 0
	Default uDefault := LefT(aCombo[1], at("=", aCombo[1])-1)
	nAux := XSELECT #MAX(Len(pTab1)) FROM (ARR aCombo)
	If ValType(nAux) == "N" .And. aTam[1] < nAux
		aTam[1] := nAux
	EndIf
	aAdd(aParams,{"COMBOBOX", TitleSX3(cField, cTable), cID, { ; //  2 - Combo
					{"DEFAULT", uDefault} ;//  [3] : Numérico contendo a opção inicial do combo
			,		{"OPTIONS", aCombo} ;//  [4] : Array contendo as opções do Combo
			,		{"SIZE", aTam[1]*12} ;//  [5] : Tamanho do Combo
			,		{"VALID", bValid} ;//  [6] : Validação
			,		{"REQUIRED", lRequired} ;//  [7] : Flag .T./.F. Parâmetro Obrigatório ?
			,		{"HELP", cHelp} ;//  
	}} )
	
ElseIf cType == "L"
	Default uDefault := .F.
	aAdd(aParams,{ "CHECKBOX", TitleSX3(cField, cTable), cID, {;//4 - CheckBox ( Com Say )
					{"DEFAULT", uDefault} ;//[3] : Indicador Lógico contendo o inicial do Check
			,		{"SIZE", aTam[1]*7 + 15 } ;//[5] : Tamanho do Radio
			,		{"VALID", bValid };//[6] : Validação
			,		{"REQUIRED", lRequired } ;//[7] : Flag .T./.F. Parâmetro Obrigatório ? //NÃO FAZ SENTIDO SER .T., SE É CHECKBOX SÓ TENHO DUAS OPÇÕES. SE FORÇO ESTAR PREENCHIDO, N PRECISO DA CHECKBOX
			,		{"HELP", cHelp} ;
	}} )
	
Else
	If ValType(uDefault) == "U"
		If cType == "C"
			uDefault := PadR("",TamSX3(cField)[1])
		ElseIf cType == "D"
			uDefault := STOD("")
		ElseIf cType == "N"
			uDefault := VAL(PADL(IIF(aTam[2] == 0, "", "."+Replicate("0", aTam[2])), ;
								IIF(aTam[2] == 0, 0, 1+ aTam[2]), "0"))
		EndIf
	EndIf
	
	aAdd(aParams,{"GETFIELD", TitleSX3(cField, cTable), cID, {;//-> Tipo do parâmetro (1-Msget)
					{"DEFAULT", uDefault/*Iif(ValType(uDefault) == "N",cValToChar(uDefault),uDefault)*/};	//-> String contendo o inicializador do campo
			,		{"PICTURE",PictSX3(cField, cTable)};	//-> String contendo a Picture do campo
			,		{"VALID", bValid };							//-> String contendo a validação
			,		{"LOOKUP",cConPad};							//-> Consulta F3
			,		{"SIZE",aTam[1]*IIF(cType == "C", 7, 3) + 15};	//-> Tamanho do MsGet
			,		{"REQUIRED",lRequired} ;							//-> Flag .T./.F. Parâmetro Obrigatório ?
			,		{"WHEN",bWhen} ;
			,		{"HELP", cHelp} ;
	}})
		
	
EndIf

Return aParams