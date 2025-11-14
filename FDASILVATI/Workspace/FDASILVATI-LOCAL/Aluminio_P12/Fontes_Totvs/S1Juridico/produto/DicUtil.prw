#Include 'Protheus.ch'
#Include 'DicUtil.ch'
#include 'sdic.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDicHead
Cria objeto de input a partir de dicionário

@param cTable Tabela de origem
@param cField Campo
@param cValue Valor (Opcional)
@param cTitle Título (Opcional)

@return Array com o formato de cabeçalho
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetDicHead(cTable, cField, cValue, cTitle, cPicture)
Default cTable := FTable(cField)
Default cValue := cField
Default cTitle := FieldDic(cField, SD_FTITLE, cTable)
Default cPicture := FieldDic(cField, SD_FPICTURE, cTable)

Return {cValue	,, cTitle, cPicture}

//-------------------------------------------------------------------
/*/{Protheus.doc} DicInput
Cria objeto de input a partir de dicionário

@param oDlg Tela onde o objeto será criado
@param nLine Posição vertical
@param nCollumn Posição horizontal
@param cTable Tabela
@param cField Campo
@param uVar Variável que receberá o valor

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

Return IIF(EMPTY(cComboBox), {}, Split(cComboBox, ";"))

/*/{Protheus.doc} GetCmbDsc
Retorna a descrição de um código de um campo combobox

@param cTable Tabela
@param cField Campo
@param cValue Valor a Buscar

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
Function GetCmbDsc(cTable, cField, cValue)
Local aComboBox := FieldDIC( cField, SD_FCOMBOBOX, cTable)
Local cRet      := ""
Local nPos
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

@param cTable Tabela
@param cField Campo
@param cValue Valor a Buscar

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

@param cField Nome do campo. Deve seguir a convenção de nome de campos
@param cTable Nome da tabela, caso o campo infrinja a convenção de nome de campos

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TitleSX3(cField, cTable)
Default cTable := FTable(cField)

return FieldDIC( cField, SD_FTITLE, cTable)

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

@param cField Nome do campo. Deve seguir a convenção de nome de campos

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
Function FTable(cField)
Local cRet := Left(cField, At("_", cField)-1)

If Len(cRet) == 2
	cRet := "S"+cRet
EndIf

Return cRet

/*/{Protheus.doc} FPrefix
Retorna o nome da tabela do campo, a partir da dedução por meio da convenção de nome

@param cField Nome do campo. Deve seguir a convenção de nome de campos

@author thiago.santos
@since 24/05/2013
@version 1.0
/*/
Function FPrefix(cTable)

Return Iif(Left(cTable, 1) == "S", SubStr(cTable, 2), cTable)

/*/{Protheus.doc} AHeadUnic
Cria a aHead usando a mesma lógica da função CriaAhead, porém apenas para um campo

@param cTable Tabela de origem
@param cField Campo

@return Array com o formato de aHeader
@author Guilherme Spadaccia
@since 05/08/2013
@version 1.0
/*/
Function AHeadUnic(cCampo, cAlias)
Local aCriaHead

Default cAlias := FTable(cCampo)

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

CLASS TableHash

DATA cTable
DATA cPrefix

METHOD New(cTable, cPrefix)
METHOD Get(cField)
METHOD Key(uFields)
METHOD Set(uField, uValue)
METHOD Recno()
METHOD FieldName(cField)
METHOD Pict(cField)
METHOD Tam(cField)
METHOD Posicione(nIndex, cChave, cField)
METHOD Soma(nIndex, cChave, cField)


ENDCLASS

METHOD New(cTable, cPrefix) CLASS TableHash
Default cPrefix :=  FPrefix(cTable)+"_"

self:cTable := cTable
self:cPrefix := cPrefix

Return

METHOD Get(cField) CLASS TableHash

Return (self:cTable)->(&(self:FieldName(cField)))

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
		(self:cTable)->(&(self:FieldName(aField[nI]))) := aField[nI, 1]
	Next
Else
	For nI := 1 To Len(aField)
		(self:cTable)->(&(self:FieldName(aField[nI]))) := uValue[nI, 1]
	Next
EndIf
MSUnlock()

Return

METHOD Recno() CLASS TableHash

Return (self:cTable)->(Recno())

METHOD FieldName(cField) CLASS TableHash

Return self:cPrefix+cField

METHOD Pict(cField) CLASS TableHash

Return PictSX3(self:FieldName(cField), self:cTable)

METHOD Tam(cField) CLASS TableHash

Return TamSX3(self:FieldName(cField), self:cTable)

METHOD Posicione(nIndex, cChave, cField) CLASS TableHash

Return Posicione(self:cTable, nIndex, cChave, self:FieldName(cField))

METHOD Soma(nIndex, cChave, cField) CLASS TableHash

Return dbSum(self:cTable, nIndex, cChave, self:FieldName(cField))

Function DicQuest(aParam, aConds, cField, lUnique	, cTable	, lRequired, cTitle, uDefault ;
				, cValid, cWhen	, aTam	, cConPad	, cType		, nComboIni, aCombo)
Local cAux       := ""
Default aParam     := {}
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
Default nComboIni  := 1
Default aCombo     := DicCombo(cField, cTable)

If Len(aCombo) > 0
	Default uDefault := 1
	If aScan(aCombo, {|aItem| Empty(aItem) }) == 0
		aAdd(aCombo, uDefault)
	EndIf
	aAdd(aParam,{	2 ; //  2 - Combo
			,		cTitle ;//  [2] : Descrição
			,		nComboIni ;//  [3] : Numérico contendo a opção inicial do combo
			,		aCombo ;//  [4] : Array contendo as opções do Combo
			,		aTam[1]*7 + 15 ;//  [5] : Tamanho do Combo
			,		cValid ;//  [6] : Validação
			,		lRequired ;//  [7] : Flag .T./.F. Parâmetro Obrigatório ?
	} )
	aAdd(aConds, { cField+" == ?Left(MV_PAR"+Padl(Len(aParam), 2, "0")+", Len("+cTable+"->"+cField+"))?", ;
				&("{|| !Empty(MV_PAR"+Padl(Len(aParam), 2, "0")+") }") })
ElseIf cType == "L"
	Default uDefault := .F.
	aAdd(aParam,{	4 ;//4 - CheckBox ( Com Say )
			,		"" ;//[2] : Descrição
			,		uDefault ;//[3] : Indicador Lógico contendo o inicial do Check
			,		TitleSX3(cField, cTable) ;//[4] : Texto do CheckBox
			,		aTam[1]*7 + 15 ;//[5] : Tamanho do Radio
			,		cValid ;//[6] : Validação
			,		.F. ;//[7] : Flag .T./.F. Parâmetro Obrigatório ? //NÃO FAZ SENTIDO SER .T., SE É CHECKBOX SÓ TENHO DUAS OPÇÕES. SE FORÇO ESTAR PREENCHIDO, N PRECISO DA CHECKBOX
	} )
	aAdd(aConds, { cField+" == ?MV_PAR"+Padl(Len(aParam), 2, "0")+"?", ;
				&("{|| !Empty(MV_PAR"+Padl(Len(aParam), 2, "0")+") }") })
Else
	If ValType(uDefault) == "U"
		If cType == "C"
			uDefault := PadR("",TamSX3(cField)[1])
		ElseIf cType == "D"
			uDefault := STOD("")
		ElseIf cType == "N"
			uDefault := VAL(PADL(IIF(aTam[2] == 0, "", "."+Replicate("0", aTam[2])), ;
								IIF(aTam[2] == 0, 0, 1+ aTam[2]), STOD("")))
		EndIf
	EndIf
	If lUnique
		aAdd(aParam,{	1,;									//-> Tipo do parâmetro (1-Msget)
						cTitle,;							//-> Descrição
						uDefault,;							//-> String contendo o inicializador do campo
						PictSX3(cField, cTable),;		//-> String contendo a Picture do campo
						cValid,;							//-> String contendo a validação
						cConPad,;							//-> Consulta F3
						cWhen,;								//-> String contendo a validação When
						aTam[1]*7 + 15,;							//-> Tamanho do MsGet
						lRequired ;							//-> Flag .T./.F. Parâmetro Obrigatório ?
		})
		aAdd(aConds, { cField+" == ?MV_PAR"+Padl(Len(aParam), 2, "0")+"?", ;
				&("{|| !Empty(MV_PAR"+Padl(Len(aParam), 2, "0")+") }") })
	Else
		aAdd(aParam,{	1,;									//-> Tipo do parâmetro (1-Msget)
						TITLE_DE,;							//-> Descrição
						uDefault,;							//-> String contendo o inicializador do campo
						PictSX3(cField, cTable),;		//-> String contendo a Picture do campo
						cValid,;							//-> String contendo a validação
						cConPad,;							//-> Consulta F3
						cWhen,;								//-> String contendo a validação When
						aTam[1]*7 + 15,;					//-> Tamanho do MsGet
						.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?	
		aAdd(aParam,{	1,;									//-> Tipo do parâmetro (1-Msget)
						TITLE_ATE,;							//-> Descrição
						uDefault,;							//-> String contendo o inicializador do campo
						PictSX3(cField, cTable),;		//-> String contendo a Picture do campo
						cValid,;							//-> String contendo a validação
						cConPad,;							//-> Consulta F3
						cWhen,;								//-> String contendo a validação When
						aTam[1]*7 + 15,;							//-> Tamanho do MsGet
						lRequired})							//-> Flag .T./.F. Parâmetro Obrigatório ?
		//---------------------------------------------------------------
		// A String abaixo monta uma macra com a seguinte lógica:
		//	Se MV_PARN1 não for vazio, adiciona cláusula cField >= valor1
		//	Se MV_PARN1 e MV_PARN2 não forem vazios, adiciona .And.
		//	Se MV_PARN2 não for vazio, adiciona cláusula cField <= valor2
		//---------------------------------------------------------------
		aAdd(aConds, ;
					&("{|| IIF(!Empty(MV_PAR"+Padl(Len(aParam)-1, 2, "0")+"), "+'"';
							+cField+" >= ?MV_PAR"+Padl(Len(aParam)-1, 2, "0")+"?"+'", "") + ' ;
							+"IIF(!Empty(MV_PAR"+Padl(Len(aParam)-1, 2, "0")+") .And. " ;
								+"!Empty(MV_PAR"+Padl(Len(aParam), 2, "0")+"), ' .And. ', '') + " ;
							+"IIF(!Empty(MV_PAR"+Padl(Len(aParam), 2, "0")+"), "+'"' ;
							+cField+" <= ?MV_PAR"+Padl(Len(aParam), 2, "0")+"?"+'", "")') ;
					, &("{|| !Empty(MV_PAR"+Padl(Len(aParam)-1, 2, "0")+") .Or. !Empty(MV_PAR"+Padl(Len(aParam), 2, "0")+") }") ;
					)
	EndIf
EndIf

Return aParam

Function BuildCond(aConds)
Local cCond
Local cRet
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