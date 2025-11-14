#Include 'Protheus.ch'
#Include 'ShowSet.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} ShowSet
Exibe os items da array bi-dimensional especificada

@param aRegs, array, Registros a exibir
@param aHeader, array, Cabeçalho. Pode ser um array bi-dimensional, onde a primeira posição de cada linha é o título
@param cTitle, character, Título da Dialog a exibir
@param lCheck, boolean, Se verdadeiro, será inserida uma coluna para seleção.

@return boolean, Se lCheck for verdadeiro, retornará todos os registros selecionados. Senão, retornará aRegs
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function ShowSet(aRegs, aHeader, cTitle, lCheck)
Local aSels      := {}
Local aRet       := {}
Local oDlgSelect
Local nI

Default lCheck := .F.
oDlgSelect := GetDlgSet(aRegs, aHeader, cTitle, IIF(lCheck, aSels, nil))

DEFINE SBUTTON FROM 205,335 TYPE 2 ACTION (aRegs := {}, oDlgSelect:End()) ENABLE OF oDlgSelect
DEFINE SBUTTON FROM 205,365 TYPE 1 ACTION (oDlgSelect:End()) ENABLE OF oDlgSelect

ACTIVATE MSDIALOG oDlgSelect CENTER

If lCheck .And. Len(aRegs) > 0
	For nI := 1 To Len(aSels)
		If aSels[nI]
			aAdd(aRet, aRegs[nI])
		EndIf
	End
Else
	aRet := aRegs
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDlgSet
Retorna um Dialog exibindo os registros solicitados

@param aRegs, array, Registros a exibir
@param aHeader, array, Cabeçalho. Pode ser um array bi-dimensional, onde a primeira posição de cada linha é o título
@param cTitle, character, Título da Dialog a exibir
@param aSels, array, Array que irá conter a marcação para os selecionados
@param bOnChange, codeblock, Bloco de código para processar o Evento OnChange. Ele recebe o número da linha e a própria linha

@return boolean, Se lCheck for verdadeiro, retornará todos os registros selecionados. Senão, retornará aRegs
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetDlgSet(aRegs, aHeader, cTitle, aSels, bOnChange)
Local lCheck     := ValType(aSels) == "A"
Local oOkLT := LoadBitMap(GetResources(), "LBTIK")
Local oNoLT := LoadBitMap(GetResources(), "LBNO")
Local aTitles    := {}
Local aRet       := {}
Local oDlgSelect
Local oListBox
Local oFont
Local oBold
Local nI

Default bOnChange := { || .T. }

If lCheck
	aAdd(aTitles, "")
EndIf

For nI := 1 To Len(aRegs[1])
	If aHeader != nil .And. Len(aHeader) >= nI
		aAdd(aTitles, IIF(ValType(aHeader[nI]) == "A", aHeader[nI][1], aHeader[nI]))
	Else
		aAdd(aTitles, "Coluna "+Alltrim(str(nI, 10,0)))
	EndIf
Next

For nI := 1 To Len(aRegs)
	If lCheck
		aAdd(aSels, .T.)
	EndIf
Next

//Tela Principal
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 0, -12
DEFINE MSDIALOG oDlgSelect FROM 0,0 TO 440,800 PIXEL TITLE cTitle

oListBox := TWBrowse():New(	015,010,380,180,,aTitles,;
								{5,30,30,30},oDlgSelect,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
								//"Pedido"###"Cod. Cliente"###"Nome"###"Emissão"###"Cond.Pag."###"Vendedor"
If Len(aRegs) > 0

	oListBox:SetArray(aRegs)
	oListBox:bLine        := { || PrpLine(aSels, aRegs, oListBox:nAt, lCheck,oOkLT,oNoLT) }
	If lCheck 
		oListBox:bLDblClick   := { || {aSels[oListBox:nAt] := !aSels[oListBox:nAt],oListBox:Refresh()}}
		oListBox:bHeaderClick := { || {selInvert(aSels),oListBox:Refresh() }}
	EndIf
	oListBox:bChange      := { || {Eval(bOnChange, oListBox:nAt, aRegs[oListBox:nAt]), , oDlgSelect:Refresh()}}
	oListBox:lAutoEdit    := .T.
	oListBox:Refresh()

EndIf

Return oDlgSelect

//-------------------------------------------------------------------
/*/{Protheus.doc} PrpLine
Prepara linha para ser exibida no Dialog retornado por GetDlgSet

@param aSels, array, Array que irá conter a marcação para os selecionados
@param aRegs, array, Registros a exibir
@param nPos, integer, Posição da linha
@param lCheck, boolean, Determina se irá conter coluna para seleção de linha
@param oOkLT, object, Objeto exibido quando a linha está selecionada
@param oNoLT, object, Objeto exibido quando a linha não está selecionada

@return boolean, Se lCheck for verdadeiro, retornará todos os registros selecionados. Senão, retornará aRegs
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PrpLine(aSels, aRegs, nPos, lCheck,oOkLT,oNoLT)
Local aRet := {}
Local nI

If lCheck
	aAdd(aRet, IIF(aSels[nPos],oOkLT,oNoLT))
EndIf
For nI := 1 To Len(aRegs[nPos])
	aAdd(aRet, aRegs[nPos][nI])
Next

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} selInvert
Inverte os registros selecionados

@param aSels, array, Array que irá conter a marcação para os selecionados

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function selInvert(aSels)
Local nI
For nI := 1 To Len(aSels)
	aSels[nI] := !aSels[nI]
Next
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} DoFilter
Aplica um filtro por parambox, exibe os resultados para seleção do usuário e retorna
os registros selecionados

@param aPergs, array, Perguntas a serem feixas no parambox
@param aHeader, array, Cabeçalho do resultset a exibir
@param cTable, character, Tabela base para pesquisa
@param cFiltro, character, Expressão de filtro a aplicar. pode-se usar a expressão curinga ?expr? para substituição dinâmica
@param nOrder, integer, Índice que será usado na pesquisa
@param cTitle, character, Título da janela a exibir

@return array, Os registros selecionados pelo usuário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function DoFilter(aPergs, aHeader, cTable, cFiltro, nOrder, cPergName, cTitle)
Local aSelecteds := {}

If ShowParams(aPergs, cPergName, cTitle)
	aSelecteds := RegSelect(aHeader, cTable, cFiltro, nOrder)
	Default aSelecteds := {}
EndIf

Return aSelecteds

//-------------------------------------------------------------------
/*/{Protheus.doc} RegSelect
Efetua uma pesquisa e exibe os registros resultantes para que o usuário selecione-os

@param aHeader, array, Cabeçalho do resultset a exibir
@param cTable, character, Tabela base para pesquisa
@param cFiltro, character, Expressão de filtro a aplicar. pode-se usar a expressão curinga ?expr? para substituição dinâmica
@param nOrder, integer, Índice que será usado na pesquisa
@param cTitle, character, Título da janela a exibir

@return array, Os registros selecionados pelo usuário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegSelect(aHeader, cTable, cFiltro, nOrder, cTitle)
Local aRegs      := GetList(aHeader, cTable, cFiltro, nOrder)
Local aRet

Default cTitle := STR0003

IF Len(aRegs) > 0
	aRet := ShowSet(aRegs, aHeader, cTitle, .T.)
Else
	aRet := {}
	HELP(2,"FILTRO",STR0001,STR0002)
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ShowParams
Carrega o valor salvo de um conjunto de perguntas, exibe as perguntas e,
caso o usuário clique em OK na tela do parambox, salva as novas respostas

@param aPergs, array, Perguntas a exibir
@param cPergName, character, Nome do conjunto de perguntas
@param cTitle, character, Título do ParamBox a exibir
@param lLoad, boolean, Determina se deve ou não carregar as últimas respostas

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function ShowParams(aPergs, cPergName, cTitle, lLoad)
Local lRet       := .F.

Default lLoad := .T.

If lLoad
	LoadParams(cPergName, aPergs)
EndIf

//----------------------------------------------------------
//	CHAMADA DA FUNCAO QUE MONTA A TELA DE PERGUNTAS
//----------------------------------------------------------
//Funcao:	ParamBox()
//			Utilizada a funcao Parambox() para criacao da tela de
//			parametros como alternativa a funcao Pergunte(),
//			pois nao utiliza a tabela SX1 do dicionario
//----------------------------------------------------------
If ParamBox(	aPergs,;			//-> aParametros
				IIF(cTitle == nil, "", cTitle),;			//-> cTitle
				,;					//-> aRet
				,;					//-> bOk
				,;					//-> aButtons
				,;					//-> lCentered
				,;					//-> nPosX
				,;					//-> nPosy
				,;					//-> oDlgWizard
				cPergName,;			//-> cLoad
				.T.,;				//-> lCanSave
				.T.)				//-> lUserSave

	ParamSave(cPergName,aPergs,"1")
	LoadParams(cPergName, aPergs)
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadParams
Carrega a respostas de um conjunto de perguntas

@param cPergName, character, Nome do conjunto de perguntas
@param aPergs, array, Perguntas a exibir
@param cTitle, character, Título do ParamBox a exibir
@param lLoad, boolean, Determina se deve ou não carregar as últimas respostas

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function LoadParams(cPergName, aPergs)
Local nI
For nI := 1 To Len(aPergs)
	aPergs[nI][3] := ParamLoad(cPergName,aPergs,nI,aPergs[nI][3])
Next
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetList
Efetua uma pesquisa na tabela informada

@param aHeader, array, Cabeçalho que será usado para exibir o resutlado. Deve ser uma array bidimensional onde o segundo elemento de cada linha é o a expressão que servirá de campo.
@param cTable, character, Tabela onde a pesquisa será efetuada
@param cFiltro, character, Filtro a aplicar
@param nOrder, integer, Ordem a utilizar

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetList(aHeader, cTable, cFiltro, nOrder)
Local aRet       :={}
Local nCount     := 0
Local aCampos    := {}
Local nI

Default nOrder := 0

For nI := 1 To Len(aHeader)
	aAdd(aCampos, {"VALUE", &("{|| "+aHeader[nI][2]+"}") })
Next

aRet := DbAggr({{cTable, cFiltro,, nOrder}}, aCampos,,, @nCount)

Return IIF(nCount == 0, {}, aRet)