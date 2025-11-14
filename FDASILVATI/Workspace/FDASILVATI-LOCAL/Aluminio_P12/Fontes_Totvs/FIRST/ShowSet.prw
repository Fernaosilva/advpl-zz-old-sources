#Include 'Protheus.ch' 
#Include 'ShowSet.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} ShowSet
Exibe os items da array bi-dimensional especificada

@param aRegs, array, Registros a exibir
@param aHeader, array, Cabeçalho. Pode ser um array bi-dimensional, onde a primeira posição de cada linha é o título
@param cTitle, character, Título da Dialog a exibir
@param nCheck, integer, 0 - Sem coluna de seleção (padrão), 1 - Com coluna de seleção previamente marcada, 2 - Com coluna de seleção previamente desmarcada
@param aEdit, array, Quais colunas que serão editáveis
 
@return boolean, Se lCheck for verdadeiro, retornará todos os registros selecionados. Senão, retornará aRegs
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function ShowSet(aRegs, aHeader, cTitle, nCheck, aEdit, bOnConfirm, aButtons)
Local aRet       := {}
Local bOnChange
Local oDlgSelect
Local nI
Local aObjButtons
Local oListBox
Local nOpc         := 0
Local nX := 393
Local nWidth
Local lFinanceiro := IsInCallStack("BaixaMult")

Default nCheck     := 0
Default aEdit      := {}
Default bOnConfirm := {||.T.}

If ValType(nCheck) == "L" //Para compatibilidade
	nCheck := IIF(nCheck, 1, 0)
EndIf

If lFinanceiro .AND. EMPTY(aEdit)
	AADD(aEdit,5) //SALDO
	AADD(aEdit,3) //VENCIMENTO (DT DA BAIXA)
EndIf

If nCheck == 0
	bOnChange := {|nLinha| nI := nLinha }
EndIf
oDlgSelect := GetDlgSet(aRegs, aHeader, cTitle, bOnChange, nCheck, aEdit, @oListBox)

IF Empty(aButtons)
	DEFINE SBUTTON FROM 205,335 TYPE 2 ACTION (nOpc := 0,aRegs := {},oDlgSelect:End()) ENABLE OF oDlgSelect
	DEFINE SBUTTON FROM 205,365 TYPE 1 ACTION (nOpc := 1,Iif(Eval(bOnConfirm, aRegs, aHeader),oDlgSelect:End(),nOpc := 0)) ENABLE OF oDlgSelect
Else
	aObjButtons := Array(Len(aButtons))
	oFont := TFont():New()
	For nI := 1 To Len(aButtons)
		nWidth := GetTextWidth(0, aButtons[nI, 1], oFont) * 0.3 + 25
		nX -= nWidth
		addButton(nX, aObjButtons, nI, aButtons, nWidth, oDlgSelect, oListBox)
		nX -= 5
	Next 
EndIf

ACTIVATE MSDIALOG oDlgSelect CENTER

If nOpc == 1
	If Len(aRegs) > 0
		If nCheck > 0
			For nI := 1 To Len(aRegs)
				If aRegs[nI, 1]
					aDel(aRegs[nI], 1)
					aSize(aRegs[nI], Len(aRegs[nI]) - 1)
					aAdd(aRet, aRegs[nI])
				EndIf
			End
		Else
			aRet := aRegs[nI]
		EndIf
	EndIf
Else
	aRet := {}
EndIf

Return aRet

Static Function addButton(nX, aObjButtons, nI, aButtons, nWidth, oDlgSelect, oListBox)

@ 205, nX BUTTON aObjButtons[nI] PROMPT aButtons[nI, 1] SIZE nWidth, 08 OF oDlgSelect PIXEL ACTION EVAL(aButtons[nI, 2], oDlgSelect, oListBox)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDlgSet
Retorna um Dialog exibindo os registros solicitados

@param aRegs, array, Registros a exibir
@param aHeader, array, Cabeçalho. Pode ser um array bi-dimensional, onde a primeira posição de cada linha é o título
@param cTitle, character, Título da Dialog a exibir
@param bOnChange, codeblock, Bloco de código para processar o Evento OnChange. Ele recebe o número da linha e a própria linha
@param nCheck, integer, 0 - Sem coluna de seleção (padrão), 1 - Com coluna de seleção previamente marcada, 2 - Com coluna de seleção previamente desmarcada
@param aEdit, array, Quais colunas que serão editáveis

@return boolean, Se lCheck for verdadeiro, retornará todos os registros selecionados. Senão, retornará aRegs
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetDlgSet(aRegs, aHeader, cTitle, bOnChange, nCheck, aEdit, oListBox)
Local oDlgSelect
Local lFinanceiro := IsInCallStack("BaixaMult")
Local nX := 0
Local nSoma := 0
Local nSald := 0
//Tela Principal
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 0, -12
DEFINE MSDIALOG oDlgSelect FROM 0,0 TO 440,800 PIXEL TITLE cTitle

SmGrdSet(015, 010, 380, 180, aRegs, aHeader, bOnChange, nCheck, aEdit, oDlgSelect, oListBox)

If lFinanceiro
	For nX := 1 TO LEN(aRegs)
		nSoma += aRegs[nx][5]
		nSald += aRegs[nx][6]
	Next
	@197,020 SAY OemToAnsi("Total dos Títulos selecionados: ") Of oDlgSelect PIXEL SIZE 200 ,9
	@197,150 SAY OemToAnsi("Saldo dos Títulos selecionados: ") Of oDlgSelect PIXEL SIZE 200 ,9
	@205,020 MSGET OemToAnsi(ALLTRIM(TRANSFORM(nSoma,"@ze 999,999,999,999,999,999.99"))) Picture "@!" When .F. OF oDlgSelect HASBUTTON PIXEL SIZE 100 ,9
	@205,150 MSGET OemToAnsi(ALLTRIM(TRANSFORM(nSald,"@ze 999,999,999,999,999,999.99"))) Picture "@!" When .F. OF oDlgSelect HASBUTTON PIXEL SIZE 100 ,9
EndIf

Return oDlgSelect

/*/{Protheus.doc} SmGrdSet
Retorna um TWBrowse exibindo os registros solicitados

@param aRegs, array, Registros a exibir
@param aHeader, array, Cabeçalho. Pode ser um array bi-dimensional, onde a primeira posição de cada linha é o título
@param bOnChange, codeblock, Bloco de código para processar o Evento OnChange. Ele recebe o número da linha e a própria linha
@param nCheck, integer, 0 - Sem coluna de seleção (padrão), 1 - Com coluna de seleção previamente marcada, 2 - Com coluna de seleção previamente desmarcada
@param aEdit, array, Quais colunas que serão editáveis

@return boolean, Se lCheck for verdadeiro, retornará todos os registros selecionados. Senão, retornará aRegs
@author thiago.santos
@since 05/07/2014
@version 1.0
/*/
Function SmGrdSet(nRow, nCol, nWidth, nHeight, aRegs, aHeader, bOnChange, nCheck, aEdit, oDlgSelect, oListBox)
Local oOkLT := LoadBitMap(GetResources(), "LBTIK")
Local oNoLT := LoadBitMap(GetResources(), "LBNO")
Local aTitles    := {}
Local aSizes     := {}
Local aRet       := {}
Local aEvents    := {}
Local lHasCheck  := (nCheck > 0 .And. nCheck != 4)
Local aSorting   := {0, .F., ""}
Local bValid
Local oFont
Local oBold
Local nI

Default bOnChange := { || .T. }
Default bValid := { || .T. }
Default nCheck := 0

If ValType(bOnChange) == "A"
	aEvents := bOnChange
	bOnChange := {|| .T. }
EndIf

If lHasCheck //4 Já vem com a coluna de seleção
	aAdd(aTitles, "")
	aAdd(aSizes, 5)
EndIf

bOnChange := SmArrPesq(aEvents, {|aEvent| aEvent[1] $ "ONCHANGE|CHANGE"},,2, bOnChange)
bValid    := SmArrPesq(aEvents, {|aEvent| aEvent[1] $ "VALID|LINE"},,2, bValid)


If !Empty(aRegs)
	For nI := 1 To Len(aRegs[1])
		If aHeader != nil .And. Len(aHeader) >= nI
			aAdd(aTitles, IIF(ValType(aHeader[nI]) == "A", aHeader[nI][1], aHeader[nI]))
			aAdd(aSizes, IIf(ValType(aHeader[nI]) == "A" .And. Len(aHeader[nI]) > 3, aHeader[nI,4], 30))
		Else
			aAdd(aTitles, "Coluna "+Alltrim(str(nI, 10,0)))
			aAdd(aSizes, 30)
		EndIf
	Next
EndIf

If nCheck > 0 .And. nCheck != 4 //Quatro já vem com a coluna de seleção
	//Insere a coluna de checkbox, mas ela não é usada no retorno
	For nI := 1 To Len(aRegs)
		aSize(aRegs[nI], Len(aRegs[nI]) + 1)
		aIns(aRegs[nI], 1)
		aRegs[nI, 1] := (nCheck == 1) 
	Next nI
	//Insere uma coluna no cabeçalho
	aSize(aHeader, Len(aHeader)+1)
	aIns(aHeader,1)
	//Altera as posições editaveis para considerar a nova coluna de mark
	For nI := 1 To Len(aEdit)
		aEdit[nI] += 1
	Next nI
EndIf

oListBox := TWBrowse():New(nRow, nCol, nWidth, nHeight,, {},,oDlgSelect,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

If !Empty(aRegs)
	For nI := 1 To Len(aRegs[1])
		If nCheck > 0 .And. nI == 1
			oListBox:addColumn(TCColumn():New("", {|| IIF(aRegs[oListBox:nAt,1],oOkLT,oNoLT) },,,,,,.T.))
		ElseIf aHeader != nil .And. Len(aHeader) >= nI
			oListBox:addColumn(TCColumn():New(	IIF(ValType(aHeader[nI]) == "A", aHeader[nI][1], aHeader[nI]);
											,	&("{|| aRegs[oListBox:nAt,"+Alltrim(Str(nI,10,0))+"] }") ;
											,	IIf(ValType(aHeader[nI]) == "A" .And. Len(aHeader[nI]) > 2, aHeader[nI, 3], nil) ;
											,,, ;
											,	IIf(ValType(aHeader[nI]) == "A" .And. Len(aHeader[nI]) > 3, IIF(ValType(aHeader[nI, 4]) == "N", aHeader[nI, 4] * 4, aHeader[nI, 4]) , 30)) ;
								)
		Else
	
			oListBox:addColumn(TCColumn():New(	"Coluna "+Alltrim(str(nI, 10, 0)) ;
										,	&("{|| aRegs[oListBox:nAt,"+Alltrim(Str(nI,10,0))+"] }")) ;
								)
		EndIf
	Next
EndIf

If Len(aRegs) > 0

	oListBox:SetArray(aRegs)
	If nCheck > 0
		oListBox:bLDblClick   := { || IIF(Eval(bValid, oListBox:nAt, aRegs[oListBox:nAt], aRegs), ListDblAct(@oListBox,aRegs,aEdit,aHeader,oDlgSelect), .F.) }
		oListBox:bHeaderClick := { |a, b| { _hClick(aRegs, oListBox, a, b, lHasCheck, aSorting, oDlgSelect) }}
	EndIf
	oListBox:bChange      := { || {Eval(bOnChange, oListBox:nAt, aRegs[oListBox:nAt], aRegs), , oDlgSelect:Refresh()}}
	oListBox:lAutoEdit    := .T.
	oListBox:Refresh()

EndIf

Return oDlgSelect

/*/{Protheus.doc} _hClick
Faz o sort das colunas

@author Mateus Boiani
@since 11/07/2016
@version 1.0
/*/
Static Function _hClick(aRegs, oListBox, a, b, lHasCheck, aSorting, oDlgSelect)

If lHasCheck .and. b == 1
	selInvert(aRegs, oDlgSelect)
	oListBox:Refresh()
Else
	If aSorting[1] == b .and. aSorting[2]
		aSorting[2] := .F.
		aRegs := aSort(aRegs, 1, Len(aRegs), {|l1, l2| l1[b] > l2[b]})
	Else
		If aSorting[1] != b
			aSorting[1] := b
		EndIf
		aSorting[2] := .T.
		aRegs := aSort(aRegs, 1, Len(aRegs), {|l1, l2| l1[b] < l2[b]})
	EndIf
	oListBox:SetArray(aRegs)
	oListBox:Refresh()
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} ListDblAct
Verifica qual ação o double click deve ter sobre o listbox.

@param oListBox, objeto, Objeto ListBox passado por referencia
@param aRegs, array, array que contem os registros 
@param aEdit, array, Quais colunas que serão editáveis
@param aHeader, array, cabeçalho com as configurações dos campos

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListDblAct(oListBox,aRegs,aEdit,aHeader,oDlgSelect)
Local nCol       := 0
Local lFinanceiro := IsInCallStack("BaixaMult")
//se o double click foi em alguma coluna editavel, abre o campo para edição
nCol := aScan(aEdit, oListBox:ColPos)
If nCol > 0
	lEditCell( aRegs, oListBox, aHeader[oListBox:ColPos][3], oListBox:ColPos)
Else
	aRegs[oListBox:nAt,1] := !aRegs[oListBox:nAt,1]
	oListBox:Refresh()
EndIf

If lFinanceiro
	TotUpdate(aRegs, oDlgSelect)
EndIf

Return

/*/{Protheus.doc} TotUpdate
Atualiza o valor dos títulos selecionados (apenas Financeiro)

@author Mateus Boiani
@since 11/07/2016
@version 1.0
/*/
Static Function TotUpdate(aRegs, oDlgSelect)
Local nY := 0
Local nTot := 0
Local nSald := 0
Local lFinanceiro := IsInCallStack("BaixaMult")

If lFinanceiro
	For nY := 1 TO LEN(aRegs)
		If aRegs[nY][1]
			nTot += aRegs[nY][5]
			nSald += aRegs[nY][6]
		EndIf
	Next
	
	@205,020 MSGET OemToAnsi(ALLTRIM(TRANSFORM(nTot,"@ze 999,999,999,999,999,999.99"))) Picture "@!" When .F. OF oDlgSelect HASBUTTON PIXEL SIZE 100 ,9
	@205,150 MSGET OemToAnsi(ALLTRIM(TRANSFORM(nSald,"@ze 999,999,999,999,999,999.99"))) Picture "@!" When .F. OF oDlgSelect HASBUTTON PIXEL SIZE 100 ,9
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} selInvert
Inverte os registros selecionados

@param aRegs, array, Array que irá conter a marcação para os selecionados

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function selInvert(aRegs, oDlgSelect)
Local nI
For nI := 1 To Len(aRegs)
	aRegs[nI,1] := !aRegs[nI,1]
Next
TotUpdate(aRegs, oDlgSelect)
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
@param bFor , bloco de codigo, filtra os dados na pesquisa IsamQry dentro da função GetList
@param lShowSet, logico, exibe o listbox
@param aEdit, array, Quais colunas que serão editáveis

@return array, Os registros selecionados pelo usuário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function RegSelect(aHeader, cTable, cFiltro, nOrder, cTitle, bFor, lShowSet, aEdit, bOnConfirm, nSelected)
Local aRegs      := GetList(aHeader, cTable, cFiltro, nOrder, bFor)
Local aRet

Default cTitle     := STR0003
Default lShowSet   := .T.
Default aEdit      := {}
Default bOnConfirm := {||.T.}
Default nSelected  := 1

IF Len(aRegs) > 0
	If lShowSet .Or. Len(aRegs) > 1
		aRet := ShowSet(aRegs, aHeader, cTitle, nSelected, aEdit, bOnConfirm)
	Else
		aRet := aRegs
	EndIf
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
Function ShowParams(aPergs, cPergName0, cTitle, aParams, lLoad, cFil)
Local lRet       := .F.
Local cPergName  := cPergName0
Default lLoad := .T.
Default aParams := {}

If !Empty(cPergName) .And. !Empty(cFil)
	cPergName += xFilial(cFil)
Endif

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
				aParams,;					//-> aRet
				,;					//-> bOk
				,;					//-> aButtons
				,;					//-> lCentered
				,;					//-> nPosX
				,;					//-> nPosy
				,;					//-> oDlgWizard
				cPergName,;			//-> cLoad
				.T.,;				//-> lCanSave
				.T.,;				//-> lUserSave
				cFil,;
				lLoad)				//-> Tabela para xFilial
	If lLoad
		ParamSave(cPergName,aPergs,"1")
		LoadParams(cPergName, aPergs)
	EndIf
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
Local xRet
Local cLinha
Local nLen := IIF(!Empty(aPergs), Len(aPergs), 0)

If SmSysFind("\PROFILE\"+Alltrim(cPergName)+".PRB")
	oReader := BufferedReaderDB():New("\PROFILE\"+Alltrim(cPergName)+".PRB")
	 oReader:ReadLine() //Pula uma linha
	 nI := 1
	 While nI <= nLen .Or. (nLen == 0 .And. !oReader:EndOfStream())
		cLinha := oReader:ReadLine()
		Do case
			Case Substr(cLinha,1,1) == "L"
				xRet := If(Substr(cLinha,2,1)=="F",.F.,.T.)
			Case Substr(cLinha,1,1) == "D"
				xRet := CTOD(Substr(cLinha,2,10))
			Case Substr(cLinha,1,1) == "C"
				xRet := Substr(cLinha,2,Len(cLinha))
			Case Substr(cLinha,1,1) == "N"
				xRet := Val(Substr(cLinha,2,Len(cLinha)))
			OtherWise
				xRet := aPergs[nI][3]
		EndCase
		If nLen == 0
			aAdd(aPergs, {,, xRet}) //Neste caso, só se quer os valores
		Else
			aPergs[nI][3] := xRet
		Endif
		nI++
	End
	oReader:Close()
EndIf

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
Static Function GetList(aHeader, cTable, cFiltro, nOrder, bFor)
Local aRet       :={}
Local nCount     := 0
Local aCampos    := {}
Local nI

Default nOrder := 0

For nI := 1 To Len(aHeader)
	aAdd(aCampos, {"VALUE", &("{|| "+aHeader[nI][2]+"}") })
Next

aRet := DbAggr({{cTable, cFiltro, bFor, nOrder}}, aCampos,,, @nCount)

Return IIF(nCount == 0, {}, aRet)