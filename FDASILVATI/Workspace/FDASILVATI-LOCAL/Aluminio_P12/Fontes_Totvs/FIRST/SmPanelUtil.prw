#INCLUDE "TOTVS.CH"
#INCLUDE "MSGRAPHI.CH"
#include 'FWBalloon.CH' 

/*/{Protheus.doc} SmPanelUtil
	Classe para utilização de criação de tela
@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Class SmPanelUtil

	Data cTitulo
	Data oDlgPrinc
	Data oFWLayer
	Data aPanel
	Data aObject
	Data cSetCSS
	Data oBalloon
	Data LastObject
	DATA nEspacoW
	DATA nEspacoH
	DATA lPixel
	
	Method New() CONSTRUCTOR
	Method CreateDlg()
	Method GetDlg()
	Method Activate()
	Method GetPanel()
	Method SetPanel()
	Method GetObject()
	Method SetObject(cId,oObject)
	Method Erase()
	Method Destroy()
	Method AddLayerC()
	Method AddLayerL()
	Method AddFWMBrowse()
	Method AddFWBrwRel()
	Method AddTTrackMenu()
	Method AddPanel()
	Method AddGet()
	Method AddMsGetDados()
	Method AddWBrowse()
	Method AddGrafic()
	Method AddCombo()
	Method AddSay()
	Method AddBitmap()
	Method AddPaintPanel()
	Method AddMsSelect()
	Method AddTSay()
	Method AddButton()
	Method AddChkBox()
	Method Close()
	Method AddBalloon()
	Method NextPos()
	Method BreakLine()
	Method AddIBrowser()
	Method AddSEditor()
	Method AddMultiGet()
	Method AddGrdSet()
	
ENDClass

/*/{Protheus.doc} New
	Metodo construtor da classe SmPanelUtil
	
@param cTit, character, Titulo do Panel principal
@param oDlg, Object, Objeto da MsDialog
@param cCSS, character, Configuração CSS

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method New(cTit, oDlg, cCSS, xCanvasPorc) Class SmPanelUtil
Local aCoors
Default cTit        := "Gestão"
Default xCanvasPorc := 100

If ValType(xCanvasPorc) == "A"
	aCoors := xCanvasPorc
ElseIf Type("oMainWnd") == "U"
	aCoors := MsAdvSize()
	aCoors := { aCoors[1] + 5, aCoors[2] + 5, aCoors[6] - 70, aCoors[5] - 10}
Else
	aCoors := FWGetDialogSize( oMainWnd )
	If xCanvasPorc < 100
		//Como o activate é centered, mudo apenas um ponto
		aCoors[3] := aCoors[3] * (xCanvasPorc / 100)
		aCoors[4] := aCoors[4] * (xCanvasPorc / 100)
	EndIf
EndIf

Self:cTitulo := cTit
If !Valtype(oDlg) == "O"
	Define MsDialog Self:oDlgPrinc Title Self:cTitulo From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel
Else
	Self:oDlgPrinc := oDlg
EndIf

Self:oFWLayer := FWLayer():New()
Self:oFWLayer:Init(Self:oDlgPrinc, .F., .T. )
Self:aPanel := {}
Self:aObject := {}
Self:cSetCss := cCSS
Self:lPixel := .F.

Self:nEspacoW := 5
Self:nEspacoH := 5

Return

/*/{Protheus.doc} CreateDlg
	Metodo para criação do objeto MsDialog
	
@param n1, numeric, Posição inicial da linha da janela.
@param n2, numeric, Posição inicial da coluna da janela.
@param n3, numeric, Posição final da linha da janela.
@param n4, numeric, Posição final da coluna da janela.
@param cTitulo, character, Titulo do Panel principal

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method CreateDlg(n1, n2, n3, n4,cTitulo) Class SmPanelUtil
Local oDlg
Local aCoors     := FWGetDialogSize( oMainWnd )

Default cTitulo    := ""
Default n1         := aCoors[1]
Default n2         := aCoors[2]
Default n3         := aCoors[3]
Default n4         := aCoors[4]
 
Define MsDialog oDlg Title cTitulo From n1, n2 To n3, n4 Pixel
Self:oDlgPrinc := oDlg 
Return 

/*/{Protheus.doc} GetDlg
	Metodo para obtenção do objeto principal (MsDialog)

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method GetDlg() Class SmPanelUtil
Return Self:oDlgPrinc

/*/{Protheus.doc} Activate
	Metodo para ativação do objeto principal (MsDialog)

@param bOk, codeBlock, Bloco de código a ser executado no botão Ok				
@param bCancel, codeBlock, Bloco de código a ser executado no botão Cancelar
@param lMsgDel, boolean, Exibe dialog para confirmar a exclusão										
@param aButtons, array, Array contendo botões adicionais.										
@param nRecno, numeric, Registro a ser posicionado após a execução do botão Ok.										
@param cAlias, character, Alias do registro a ser posicionado após a execução do botão Ok. Se o parametro nRecno for informado, o cAlias passa ser obrigatório.

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method Activate(bOk,bCancel,lMsgDel,aButtons,nRecno,cAlias) Class SmPanelUtil
Local oDlg       := Self:oDlgPrinc

If !Valtype(bOk) == "B" .And. !Valtype(bCancel) == "B"
	ACTIVATE MSDIALOG oDlg CENTERED
Else
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOk,bCancel,lMsgDel,aButtons,nRecno,cAlias)
EndIf
Return 

/*/{Protheus.doc} GetPanel
	Metodo para retornar o Panel de acordo com o Id 

@param cId, character, Id do Panel

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method GetPanel(cId) Class SmPanelUtil
Local oPanel
Local nPos

	If (nPos := aScan(Self:aPanel, { |X| AllTrim(Upper(X[1])) == AllTrim(Upper(cId)) })) > 0
		oPanel := Self:aPanel[nPos][2] 
	EndIf
	
Return oPanel

/*/{Protheus.doc} SetPanel
	Metodo para configurar o Panel, caso o parametro xIdPanel seja um Id (caracter) irá configurar o panel buscado.
	Se for o parametro xIdPanel como objeto será configurado o mesmo.

@param xIdPanel, undefined, Id do Panel (caracter/object)
@param cCSS, character, Configuração CSS

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method SetPanel(xIdPanel, cSetCSS) Class SmPanelUtil
Local oPanel
Local cIdPanel  := ""

Default cSetCSS    := ""
If ValType(xIdPanel) == "C"
	cIdPanel := AllTrim(Upper(xIdPanel))
	// Busca o Panel correspondente
	oPanel := Self:GetPanel(cIdPanel)
Else
	oPanel := xIdPanel
EndIf

If !Empty(cSetCss)
	oPanel:SetCss( cSetCss )
ElseIf !Empty(Self:cSetCss)
	oPanel:SetCss( Self:cSetCss )
EndIf

Return oPanel

/*/{Protheus.doc} NextPos
	Retorna a próxima posição a ser usada no panel para o tamanho de objeto informado

@param cIdPanel, character, id do panel
@param nWidth, numeric, largura do objeto a inserir
@param nHeight, numeric, altura do objeto a inserir
@param nX, numeric, informar caso deseje forçar o valor
@param nY, numeric, informar caso deseje forçar o valor

@author thiago.santos
@since 15/05/2014
@version 1.0
/*/
Method NextPos(xIdPanel, nWidth, nHeight, nX, nY) Class SmPanelUtil
Local aPanel := Self:aPanel
Local nPos
Local aNext

If GetPanel(self, xIdPanel, @nPos, @aPanel)
	Default nWidth := (aPanel[nPos, 2]:nWidth/2) - 2*self:nEspacoW
	Default nHeight := (aPanel[nPos, 2]:nHeight/2) - 2*self:nEspacoH

	nWidth := Perc2Val(nWidth, aPanel[nPos, 2]:nWidth, self:nEspacoW)
	nHeight := Perc2Val(nHeight, aPanel[nPos, 2]:nHeight, self:nEspacoH)
	If ValType(nX) != "U"
		nX := Perc2Val(nX, aPanel[nPos, 2]:nWidth, self:nEspacoW)
		nY := Perc2Val(nY, aPanel[nPos, 2]:nHeight, self:nEspacoH)
		aNext := {nX, nY}
	Else
		aNext := { aPanel[nPos, 5] + self:nEspacoW, aPanel[nPos, 6]}
		If aNext[1]  + nWidth > aPanel[nPos, 2]:nWidth/2 - self:nEspacoW
			aNext[1] := self:nEspacoW
			aNext[2] := aPanel[nPos, 7] + self:nEspacoH
		EndIf
	EndIf
	aPanel[nPos, 5] := aNext[1] + nWidth
	aPanel[nPos, 6] := aNext[2]
	aPanel[nPos, 7] := aNext[2] + nHeight
Else
	aNext := { nX, nY }
EndIf

Return aNext

/*/{Protheus.doc} BreakLine
Insere uma quebra de linha no painel informado

@author thiago.santos
@since 29/05/2014
@version 1.0

@param xIdPanel, undefined, id do painel a inserir a quebra, ou o próprio painel

@example
(examples)

@see (links_or_references)
/*/
Method BreakLine(xIdPanel) CLASS SmPanelUtil
Local aPanel := Self:aPanel
Local nPos

If GetPanel(self, xIdPanel, @nPos, @aPanel)
	aPanel[nPos, 5] := 0
	aPanel[nPos, 6] := aPanel[nPos, 7] + self:nEspacoH
EndIf

Return

/*/{Protheus.doc} GetPanel
Retorna posição e objeto do painel
	
@author thiago.santos
@since 29/05/2014
@version 1.0
		
@param self, object, objeto SmPanelUtil
@param xIdPanel, undefined, id do painel ou o próprio painel em si
@param nPos, numeric, posição do painel
@param aPanel, array, array que contém o painel (pode ser self:apanel ou self:aobject)

@return boolean, se encontrou o painel solicitado em alguma array
/*/
Static Function GetPanel(self, xIdPanel, nPos, aPanel)

aPanel := self:aPanel
If ValType(xIdPanel) == "C"
	nPos := aScan(Self:aPanel, { |X| AllTrim(Upper(X[1])) == AllTrim(Upper(xIdPanel)) })
Else
	nPos := aScan(Self:aPanel, { |X| X[2] == xIdPanel })
EndIf

If nPos == 0
	aPanel := Self:aObject
	If ValType(xIdPanel) == "C"
		nPos := aScan(aPanel, { |X| AllTrim(Upper(X[1])) == AllTrim(Upper(xIdPanel)) })
	Else
		nPos := aScan(aPanel, { |X| X[2] == xIdPanel })
	EndIf
EndIf

Return (nPos > 0)

/*/{Protheus.doc} GetObject
	Metodo para retornar o objeto de acordo com o Id
	 
@param cId, character, Id do Object

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method GetObject(cId) Class SmPanelUtil
Local oRet
Local nPos
Default cId        := ""
 
	If !Empty(cId) .And. (nPos := aScan(Self:aObject, { |X| AllTrim(Upper(X[1])) == AllTrim(Upper(cId)) })) > 0
		oRet := Self:aObject[nPos][2] 
	EndIf
	
Return oRet

/*/{Protheus.doc} SetObject
	Metodo para armazenar todos os objetos criados, menos objetos panel.
	 
@param cId, character, Id do Object
@param oObject, object, Objeto criado

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method SetObject(cId,oObject) Class SmPanelUtil
Local nPos

If ValType(oObject) == "O"
	If (nPos := aScan(Self:aObject, {|X| X[1] == cId})) == 0 
		aAdd(Self:aObject,{cId,oObject,,.F.,0 , 0, 0})
	Else
		Self:aObject[nPos][2] := oObject
	EndIf
EndIf

Return

/*/{Protheus.doc} Destroy
	Elimina todos os objetos criados
	 
@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method Destroy() Class SmPanelUtil
Local i
	For i := 1 To Len(Self:aObject)
		If Valtype(Self:aObject[i][2]) == "O"
			FreeObj(Self:aObject[i][2])
		EndIf
	Next
	For i := 1 To Len(Self:aPanel)
		If Valtype(Self:aPanel[i][2]) == "O"
			FreeObj(Self:aPanel[i][2])
		EndIf
		If Valtype(Self:aPanel[i][3]) == "O"
			FreeObj(Self:aPanel[i][3])
		EndIf
	Next
	Self:cTitulo := ""
	If ValType(Self:oDlgPrinc) == "O"
		FreeObj(Self:oDlgPrinc)
	EndIf
	Self:oFWLayer := Nil
	Self:aPanel := {}
	Self:aObject := {}
	Self:cSetCSS := ""
Return

/*/{Protheus.doc} SetObject
	Metodo para armazenar todos os objetos criados.
	 
@param cId, character, Id do Object
@param oObject, object, Objeto criado

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method Erase(cId) Class SmPanelUtil
Local nPos 
Default cId        := ""

If !Empty(cId) .And. (nPos := aScan(Self:aObject, {|X| X[1] == cId})) > 0
	FreeObj(Self:aObject[nPos][2])
	aDel(Self:aObject,nPos)
	aSize(Self:aObject,Len(Self:aObject)-1)
EndIf

If !Empty(cId) .And. (nPos := aScan(Self:aPanel, {|X| X[1] == cId})) > 0
	FreeObj(Self:aPanel[nPos][2])
	aDel(Self:aPanel,nPos)
	aSize(Self:aPanel,Len(Self:aPanel)-1)
EndIf
	
Return

/*/{Protheus.doc} AddLayerC
	Metodo para criar uma coluna da classe FWLayer
	 
@param cId, character, Id do Object
@param nPorc, numeric, Porcentagem da tela da coluna
@param cIdRelation, character, Id onde será relacionado a coluna
@param lFixo, boolean, indica se será fixo
@param cSetCss, character, Configuração CSS

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddLayerC(cId,nPorc,cIdRelation,lFixo,cSetCss) Class SmPanelUtil
Local oObject
Local oFWLayer   := Self:oFWLayer
Local nPos       := 0

	If Valtype(cIdRelation) == "C"
		If (nPos := aScan(Self:aPanel,{ |X| AllTrim(Upper(X[1])) == AllTrim(Upper(cIdRelation))})) > 0
			If !Self:aPanel[nPos][4]
				oFWLayer := FWLayer():New()
				oFWLayer:Init(Self:aPanel[nPos][2], .F., .T. )
				Self:aPanel[nPos][4] := .T.
			Else
				oFWLayer := Self:aPanel[nPos][3]
			EndIf
			Self:aPanel[nPos][3] := oFWLayer 
		EndIf
		oFWLayer:AddCollumn(cId, nPorc,lFixo,cIdRelation)
		oObject := oFWLayer:GetColPanel(cId,cIdRelation)
	Else	
		oFWLayer:AddCollumn(cId, nPorc,lFixo)
		oObject := oFWLayer:GetColPanel(cId)
	EndIf

	If Valtype(cSetCss) == "C"
		oObject:SetCss( cSetCss )
	ElseIf !Empty(Self:cSetCss)
		oObject:SetCss( Self:cSetCss )
	EndIf
	
	aAdd(Self:aPanel, {cId, oObject, oFWLayer, .F., 0, 0, 0})

Return oObject

/*/{Protheus.doc} AddLayerL
	Metodo para criar uma linha da classe FWLayer
	 
@param cId, character, Id do Object
@param nPorc, numeric, Porcentagem da tela da linha
@param cIdRelation, character, Id onde será relacionado a linha
@param lFixo, boolean, indica se será fixo
@param cSetCss, character, Configuração CSS

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddLayerL(cId,nPorc,cIdRelation,lFixo,cSetCss) Class SmPanelUtil
Local i, j
Local oObject
Local oFWLayer   := Self:oFWLayer
Local nPos       := 0
Local oScroll

	If Valtype(cIdRelation) == "C"
		If (nPos := aScan(Self:aPanel,{ |X| AllTrim(Upper(X[1])) == AllTrim(Upper(cIdRelation))})) > 0
			If !Self:aPanel[nPos][4]
				oFWLayer := FWLayer():New()
				oFWLayer:Init(Self:aPanel[nPos][2], .F., .T. )
				Self:aPanel[nPos][4] := .T.
			Else
				oFWLayer := Self:aPanel[nPos][3]
			EndIf
			Self:aPanel[nPos][3] := oFWLayer 
		EndIf
	EndIf

	oFWLayer:AddLine( cId, nPorc, lFixo)
	oObject := oFWLayer:GetLinePanel(cId)
	
	oObject := TScrollBox():New(oObject, 01, 01, oObject:nHeight/2, oObject:nWidth/2, .T., .T., .T.)

	If Valtype(cSetCss) == "C"
		oObject:SetCss( cSetCss )
	ElseIf !Empty(Self:cSetCss)
		oObject:SetCss( Self:cSetCss )
	EndIf

	aAdd(Self:aPanel,{cId, oObject, oFWLayer, .F., 0, 0, 0})

Return oObject

/*/{Protheus.doc} AddFWMBrowse
	Metodo para criar objeto da classe FWmBrowse
	 
@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param cDescricao, character, Descrição do objeto FWmBrowse
@param cAlias, character, Alias da tabela
@param cMenuDef, character, Nome da rotina onde esta definido o MenuDef
@param cProfileID, character, Id do profile
@param lButQuit, boolean, Indica se apresentará o botão sair
@param lDisDet, boolean, Indica se apresentará a parte superior
@param cFilter, character, Filtro
@param aLegenda, array, Lengeda para FwmBrowse
@param aRotina, array, Vetor com as rotinas que será utilizada pelo FwmBrowse
@param aCampos, array, Vetor com os campos que será apresentados no FWmBrowse
@param bChange, codeBlock, Codeblock ao mudar de registro

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddFWMBrowse(cId,xIdPanel,cDescricao,cAlias,cMenuDef,cProfileID,lButQuit,lDisDet,cFilter, aLegenda,aRotina,aCampos,bChange, lUserFilter) Class SmPanelUtil
Local oRet
Local oPanel 
Local oObject
Local i 

Default lButQuit   := .F.
Default lDisDet    := .F.
Default cFilter    := ""
Default aLegenda   := {}
Default lUserFilter:= .T.

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel)
	
If ValType(oPanel) == "O"
	oObject := FWmBrowse():New()
	oObject:SetOwner(oPanel)
	oObject:SetDescription( cDescricao )
	oObject:SetAlias( cAlias )
	If !Empty(cMenuDef)
		oObject:SetMenuDef( cMenuDef )
	EndIf
	oObject:SetProfileID( cProfileID )
	If lButQuit
		oObject:ForceQuitButton()
	EndIf
	
	If lDisDet
		oObject:DisableDetails()
	EndIf
	
	If !Empty(cFilter)
		oObject:SetFilterDefault(cFilter)
	EndIf
	
	If ValType(aRotina) == "A"
		oObject:SetaRotina(aRotina)
	EndIf

	If ValType(bChange) == "B"
		oObject:SetChange(bChange)
	EndIf
	For i := 1 To Len(aLegenda)
		oObject:AddLegend( aLegenda[i][1], aLegenda[i][2], aLegenda[i][3])  
	Next
	
	If ValType(aCampos) == "A"
		oObject:SetFields(aCampos)
	EndIf
	
	oObject:SetUseFilter(lUserFilter)
	
	Self:SetObject(cId,oObject)
	oRet := oObject
EndIf

Return oRet

/*/{Protheus.doc} AddFWBrwRel
	Metodo para criar objeto da classe FWBrwRelation
	 
@param oBrowseUp, object, objeto Pai
@param oBrowseDown, object, objeto Filho
@param aRelation, array, Vetor com os campos que serão feito o relacionamento

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddFWBrwRel(oBrowseUp,oBrowseDown, aRelation) Class SmPanelUtil
Local oRet
Local oObject
    
    oObject := FWBrwRelation():New()
    oObject:AddRelation( oBrowseUp, oBrowseDown , aRelation)
    oObject:Activate()
        
    oBrowseUp:Refresh()
    oBrowseDown:Refresh(.T.)
    
	oRet := oObject

Return oRet

/*/{Protheus.doc} AddTTrackMenu
	Metodo para criar objeto da classe TTrackMenu
	 
@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param aButtons, array, Vetor com botoes que serão apresetnado no TrackMenu
@param bAction, codeBlock, Indica o bloco de código que será executado quando clicar, com o botão esquerdo do mouse, sobre o botão. Este bloco de código receberá o próprio objeto e o ID do botão selecionado
@param cSetCSS, character, Configuração CSS
@param nRow, numeric, Indica a coordenada vertical
@param nCol, numeric, Indica a coordenada horizontal
@param nWidth, numeric, Indica a largura em pixels do objeto
@param nHeight, numeric, Indica a altura em pixels do objeto
@param nHeigthBtn, numeric, Indica a altura dos botões
@param cColorBckGc, character, Indica a cor de fundo do menu, no formato hexadecimal
@param cColorSep, character, Indica a cor do separador dos botões, no formato hexadecimal
@param cGrTop, character, Indica a cor inicial do gradiente da opção selecionada do menu, no formato hexadecimal
@param cGrBottom, character, Indica a cor final do gradiente da opção selecionada do menu, no formato hexadecimal
@param oFont, object, Indica o objeto do tipo TFont utilizado para definir as características da fonte aplicada na exibição do conteúdo do controle visual
@param cColorText, character, Indica a cor do texto do menu, no formato hexadecimal

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddTTrackMenu(cId,xIdPanel,aButtons,bAction,cSetCSS,nRow,nCol,nWidth,nHeight,nHeigthBtn,cColorBckG,cColorSep,cGrTop,cGrBottom,oFont,cColorText) Class SmPanelUtil
Local j
Local oRet
Local oPanel
Local aPos

Default nHeigthBtn := 32
Default cColorBckG := "#CEDFEB"
Default cColorSep  := "#f1f6f9"
Default cGrTop     := "#A6C8DD" 
Default cGrBottom  := "#FFFFFF"//"#A6C8DD"
Default cColorText := "#005a91"
Default cSetCSS    := " QLabel { background-color: #cee0eb; border-radius: 0px ; border: 2px solid gray;}"
/*---------------------alguns exemplos------------------------------------
// Estilo iPhone ® 		
Default cSetCss    := " QLabel { background-color: white; border-radius: 12px ; border: 2px solid gray;}"	
Default cColorBckG := "#FFFFFF"		
Default cColorSep  := "#C0C0C0"		
Default cGrTop     := "#57A2EE" 
// Gradiente inicial do botao selecionado		
Default cGrBottom  := "#2BD0F7" 
// Gradiente final do botao selecionado		
Default cColorText := "#000000"                  		

// Estilo Android ®		
Default cSetCss    := " QLabel { background-color: black; border-radius: 12px ; border: 2px solid gray;}" 		
Default cColorBckG := "#000000"		
Default cColorSep  := "#FFFFFF"		
Default cGrTop     := "#087BA6" 
// Gradiente inicial do botao selecionado		
Default cGrBottom  := "#087BA6" 
// Gradiente final do botao selecionado		
Default cColorText := "#C0C0C0"
------------------------------------------------------------------------*/		

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel,cSetCSS)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf
oObject  := TTrackMenu():New(oPanel,nRow,nCol,nWidth,nHeight,bAction,nHeigthBtn, cColorBckG, cColorBckG,cGrTop, cGrBottom, oFont, cColorText)
For j := 1 To Len(aButtons)
	If Len(aButtons[j]) == 2
		oObject:Add(aButtons[j][1],aButtons[j][2])
	ElseIf Len(aButtons[j]) == 3 .And. !Empty(aButtons[j][3])
		oObject:Add(aButtons[j][1],aButtons[j][2],aButtons[j][3])					
	ElseIf Len(aButtons[j]) == 4 .And. !Empty(aButtons[j][3]) .And. !Empty(aButtons[j][4])
		oObject:Add(aButtons[j][1],aButtons[j][2],aButtons[j][3],aButtons[j][4])
	EndIf
Next

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddPanel
	Metodo para criar objeto da classe tPanel

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param cSetCSS, character, Configuração CSS
@param nRow, numeric, Indica a coordenada vertical
@param nCol, numeric, Indica a coordenada horizontal
@param nWidth, numeric, Indica a largura em pixels do objeto
@param nHeight, numeric, Indica a altura em pixels do objeto
@param cText, character, Indica o texto que será apresentado ao fundo do objeto.
@param oFont, object, Indica o objeto do tipo TFont utilizado para definir as características da fonte aplicada na exibição do conteúdo do controle visual
@param lCentered, boolean, Indica se, verdadeiro (.T.), apresenta o texto do título no centro do objeto; caso contrário, falso (.F.).
@param nClrText, numeric, Indica a cor do texto do objeto.
@param nClrBack, numeric, Indica a cor de fundo do objeto.
@param lLowered, boolean, Indica se, verdadeiro (.T.), apresenta o Panel rebaixado em relação ao objeto de fundo; caso contrário, falso (.F.).
@param lRaised, boolean, Indica se, verdadeiro (.T.), apresenta a borda do objeto rebaixada em relação ao objeto de fundo; caso contrário, falso (.F.).

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddPanel(cId,xIdPanel,cSetCSS,nRow,nCol,nWidth,nHeight,cText,oFont,lCentered,nClrText,nClrBack,lLowered,lRaised) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel, cSetCSS)

If ValType(oPanel) == "O"
	Default nRow := 0
	Default nCol := 0
	Default nWidth := oPanel:nWidth/2
	Default nHeight := oPanel:nHeight/2
EndIf

oObject := tPanel():New(nRow,nCol,cText,oPanel,oFont,lCentered,,nClrText,nClrBack,nWidth,nHeight,lLowered,lRaised)
aAdd(Self:aPanel,{cId,oObject,,.F., 0, 0, 0})
	
Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddGet
	Metodo para criar objeto da classe tGet

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param nRow, numeric, Indica a coordenada vertical em pixels ou caracteres.
@param nCol, numeric, Indica a coordenada horizontal em pixels ou caracteres.
@param nWidth, numeric, Indica a largura em pixels do objeto.
@param nHeight, numeric, Indica a altura em pixels do objeto.
@param bSetGet, codeBlock, Indica o bloco de código, no formato {|u| If( Pcount( )>0, := u, ) }, que será executado para atualizar a variável (essa variável deve ser do tipo caracter). Desta forma, se a lista for sequencial, o controle atualizará com o conteúdo do item selecionado, se for indexada, será atualizada com o valor do índice do item selecionado.
@param cPict, character, Indica a máscara de formatação, do conteúdo, que será apresentada. VerIficar Tabela de Pictures de Formatação
@param bValid, codeBlock, Indica o bloco de código de validação que será executado quando o conteúdo do objeto for modIficado. Retorna verdadeiro (.T.), se o conteúdo é válido; caso contrário, falso (.F.).
@param nClrFore, numeric, Indica a cor do texto do objeto.
@param nClrBack, numeric, Indica a cor de fundo do objeto.
@param oFont, object, Indica o objeto, do tipo TFont, que será utilizado para definir as características da fonte aplicada na exibição do conteúdo do controle visual.
@param lPixel, boolean, Indica se considera as coordenadas passadas em pixels (.T.) ou caracteres (.F.).
@param bWhen, codeBlock, Indica o bloco de código que será executado quando a mudança de foco da entrada de dados, no objeto criado, estiver sendo realizada. Se o retorno for verdadeiro (.T.), o objeto continua habilitado; caso contrário, falso (.F.).
@param bChange, codeBlock, Indica o bloco de código que será executado quando o estado ou conteúdo do objeto é modIficado pela ação sobre o controle visual.
@param lReadOnly, boolean, Indica se o objeto pode ser editado.
@param lPassword, boolean, Indica se, verdadeiro (.T.), o objeto apresentará asterisco (*) para entrada de dados de senha; caso contrário, falso (.F.).
@param cReadVar, character, Indica o nome da variável, configurada no parâmetro bSetGet, que será manipulada pelo objeto. Além disso, esse parâmetro será o retorno da função ReadVar().
@param lHasButton, boolean, Indica se, verdadeiro (.T.), o uso dos botões padrão, como calendário e calculadora.
@param lNoButton, boolean, Oculta o botão F3 (HasButton).
@param cLabelText, character, indica o texto que será apresentado na Label.
@param nLabelPos, numeric, Indica a posição da label, sendo 1=Topo e 2=Esquerda
@param oLabelFont, codeBlock, Indica o objeto, do tipo TFont, que será utilizado para definir as características da fonte aplicada na exibição da label.
@param nLabelColor, numeric, Indica a cor do texto da Label.
@param cPlaceHold, character, Define o texto a ser utilizado como place holder, ou seja, o texto que ficará escrito em cor mais opaca quando nenhuma informação tiver sido digitada no campo. (disponível em builds superiores a 7.00.121227P)
@param cSetCSS, character, Configuração CSS
@param lMemo, boolean, Indica se é tipo MEMO

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddGet(cId,xIdPanel,nRow,nCol,nWidth,nHeight,bSetGet,cPict,bValid,nClrFore,nClrBack,oFont,lPixel,bWhen,bChange,lReadOnly,lPassword,cReadVar,lHasButton,lNoButton,cLabelText,nLabelPos,oLabelFont,nLabelColor,cPlaceHold,cSetCSS,lMemo,cLookup) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel
Default oLabelFont := TFont():New('Arial',,10,,.T.,,,,,.F.,.F.)
Default bSetGet    := {|x| If(PCount() > 0, cReadVar:= x, cReadVar)}
Default lMemo      := .F.
Default cLookup    := ""
Default lPixel     := self:lPixel

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel, cSetCSS)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

If !lMemo
	oObject := TGet():New(nRow,nCol,bSetGet,oPanel,nWidth,nHeight,cPict,bValid,nClrFore,nClrBack,oFont,,,lPixel,,,bWhen,,,bChange,lReadOnly,lPassword,cLookup,cReadVar,,,,,lHasButton,lNoButton,cLabelText,nLabelPos,oLabelFont,nLabelColor,cPlaceHold)
Else
	@ nRow,nCol GET oObject  VAR cReadVar MEMO SIZE nHeight,nWidth READONLY FONT oFont OF oPanel PIXEL
EndIf

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddMsGetDados
	Metodo para criar objeto da classe MsGetDados

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param aReg, array, vetor aCols
@param aCab, array, vetor aHeader
@param aRot, array, vetor do menudef
@param cAlias, character, Alias
@param nTop, numeric, Distância entre a MsGetDados e a extremidade superior do objeto que a contém
@param nLeft, numeric, Distância entre a MsGetDados e a extremidade esquerda do objeto que a contém
@param nBottom, numeric, Distância entre a MsGetDados e a extremidade inferior do objeto que a contém
@param nRight, numeric, Distância entre a MsGetDados e o extremidade direita do objeto que a contém.
@param nOpc, numeric, Posição do elemento do vetor aRotina que a MsGetDados usará como referência.	 
@param cLinhaOk, character, Função executada para validar o contexto da linha atual do aCols.	 	 
@param cTudoOk, character, Função executada para validar o contexto geral da MsGetDados (todo aCols).	 	 
@param cIniCpos, character, Nome dos campos do tipo caracter que utilizarão incremento automático. Este parametro deve ser no formato “+++...”.	 	 
@param lDeleta, boolean, Habilita deletar linhas do aCols. Valor padrão falso.	 	 
@param aAlter, array, Vetor com os campos que poderão ser alterados.	 	 
@param nFreeze, numeric, Indica a coluna que será congelada à esquerda. Só é permitido o congelamento de uma coluna, qualquer valor maior que 1 será convertido para 1.	 	 
@param lEmpty, boolean, Habilita validação da primeira coluna do aCols para que esta não possa ser vazia. Valor padrão falso.	 	 
@param nMax	, numeric, Número máximo de linhas permitidas. Valor padrão 99.	 	 
@param cFieldOk, character, Função executada na validação do campo.	 	 
@param cSuperDel, character, Função executada quando pressionada as teclas +.	 	 
@param cDelOk, character, Função executada para validar a exclusão de uma linha do aCols.
@param cSetCSS, character, Configuração CSS

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddMsGetDados(cId,xIdPanel,aReg,aCab,aRot,cAlias,nTop,nLeft,nBottom,nRight,nOpc,cLinhaOk,cTudoOk,cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,cDelOk,lUseFreeze,cSetCSS) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel

Private aCols := aReg
Private aHeader := aCab
Private aRotina := aRot
/*
- aRotina
	Vetor com as rotinas que serão executadas na MBrowse e que definira o tipo de operação que esta sendo executada (inclusão, alteração, exclusão, visualização, pesquisa, ...) no formato:
Elemento	Conteúdo
1			Título
2			Rotina
3			Reservado
4			Operação (1 - pesquisa; 2 - visualização; 3 - inclusão; 4 - alteração; 5 - exclusão)
5			Acesso relacionado a rotina, se esta posição não for informada nenhum acesso será validado

- aHeader
Vetor com informações das colunas no formato:
Elemento	Conteúdo
1			Título
2			Campo
3			Picture
4			Tamanho
5			Decimal
6			Validação
7			Reservado
8			Tipo
9			Reservado
10			Reservado

- aCols
Vetor com as linhas a serem editadas. As colunas devem ser construídas com base no aHeader mais uma ultima com valor lógico que determina se a linha foi excluída.
*/
cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel, cSetCSS)

If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nLeft, nTop)
	nLeft := aPos[1]
	nTop := aPos[2]
EndIf

//oObject := MsGetDados():New(nTop, nLeft, nBottom, nRight, nOpc, cLinhaOk, cTudoOk, cIniCpos, lDeleta, aAlter, nFreeze, lEmpty, nMax, cFieldOk, cSuperDel, , cDelOk, oPanel, lUseFreeze)
oObject := MsGetDados():New(nTop, nLeft, nBottom, nRight,Iif(!Empty(aHeader),aHeader,cAlias),nOpc,aAlter,,cLinhaOk,cTudoOk,cIniCpos,lDeleta,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,cDelOk,oPanel)

If !Empty(aCols)
	oObject:aCols := aCols
EndIf

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddWBrowse
	Metodo para criar objeto da classe TWBrowse

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param aRegs, array, Vetor com os registros
@param aHeader, array, Vetor contendo os campos 
@param nCheck, numeric, se será utilizado o 'marcar'
@param bOnChange, codeBlock, Indica o bloco de código que será executado quando o estado ou conteúdo do objeto é modificado pela ação sobre o controle visual. 
@param cSetCSS, character, Configuração CSS
@param nRow, numeric, Indica a coordenada vertical.
@param nCol, numeric, Indica a coordenada horizontal.
@param nWidth, numeric, Indica a largura em pixels do objeto.
@param nHeight, numeric, Indica a altura em pixels do objeto.
@param bLine, codeBlock, Indica o bloco de código da lista de campos.
@param aHeaders, array, Indica o título dos campos no cabeçalho.
@param aColSizes, array, Indica a largura das colunas.
@param cField, character,Indica os campos necessários para o filtro.
@param uValue1, undefined, Indica o início do intervalo para o filtro.
@param uValue2, undefined, Indica o fim do intervalo para o filtro.
@param bLDblClick, codeBlock, Indica o bloco de código que será executado quando clicar duas vezes, com o botão esquerdo do mouse, sobre o objeto.
@param bRClick, codeBlock, Indica o bloco de código que será executado quando clicar, com o botão direito do mouse, sobre o objeto.
@param oFont, object, Indica o objeto do tipo TFont utilizado para definir as características da fonte aplicada na exibição do conteúdo do controle visual.
@param oCursor, object, Indica o tipo de ponteiro do mouse.
@param nClrFore, numeric, Indica a cor do texto da janela.
@param nClrBack, numeric, Indica a cor de fundo da janela.
@param cMsg, character, Indica a mensagem ao posicionar o ponteiro do mouse sobre o objeto.
@param cAlias, character, Indica se o objeto é utilizado com array (opcional) ou tabela (obrigatório).
@param lPixel, boolean, Indica se considera as coordenadas passadas em pixels (.T.) ou caracteres (.F.).
@param bWhen, codeBlock, IIndica o bloco de código que será executado quando a mudança de foco da entrada de dados, na janela em que o controle foi criado, estiver sendo efetuada. Observação: O bloco de código retornará verdadeiro (.T.) se o controle permanecer habilitado; caso contrário, retornará falso (.F.).
@param bValid, codeBlock, IIndica o bloco de código de validação que será executado quando o conteúdo do objeto for modificado. Retorna verdadeiro (.T.), se o conteúdo é válido; caso contrário, falso (.F.).
@param lHScroll, boolean, Indica se habilita(.T.)/desabilita (.F.) a barra de rolagem horizontal.
@param lVScroll, boolean, Indica se habilita(.T.)/desabilita(.F.) a barra de rolagem vertical

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddWBrowse(cId, xIdPanel, aRegs, aHeader, nCheck, bOnChange, cSetCSS, nRow, nCol, nWidth, nHeight, bLine, aHeaders, aColSizes, cField, uValue1, uValue2, bLDblClick, bRClick, oFont, oCursor, nClrFore, nClrBack, cMsg, cAlias, lPixel, bWhen, bValid, lHScroll, lVScroll) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel
Local oOkLT      := LoadBitMap(GetResources(), "LBTIK")
Local oNoLT      := LoadBitMap(GetResources(), "LBNO")
Local nI
Local aSels      := {}
Local lChange    := .F.
Default nCheck   := 0
Default lPixel   := self:lPixel

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel,cSetCSS)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

If nCheck > 0
	For nI := 1 To Len(aRegs)
		aAdd(aSels, nCheck == 1)
	Next
Else
	If !ValType(bOnChange) == "B"
		lChange := .T.
		bOnChange := {|nLinha| nI := nLinha }
	EndIf
EndIf

oObject := TWBrowse():New( nRow, nCol, nWidth, nHeight, bLine, aHeaders, aColSizes, oPanel, cField, uValue1, uValue2, , bLDblClick, bRClick, oFont, oCursor, nClrFore, nClrBack, cMsg, , cAlias, lPixel, bWhen, , bValid, lHScroll, lVScroll)

If nCheck > 0
	oObject:addColumn(TCColumn():New("", {|| IIF(aSels[oObject:nAt],oOkLT,oNoLT) },,,,,,.T.))
EndIf

For nI := 1 To Len(aHeader)
	oObject:addColumn(TCColumn():New(	aHeader[nI][1];
										,	aHeader[nI][2];
										,	If(Len(aHeader[nI]) > 2, aHeader[nI, 3], nil) ;
										,,, ;
										,	If(Len(aHeader[nI]) > 3, aHeader[nI, 4], 30)) ;
										)
Next
oObject:lAutoEdit    := .T.
oObject:SetArray(aRegs)
If nCheck > 0 
	oObject:bLDblClick   := { || {aSels[oObject:nAt] := !aSels[oObject:nAt],oObject:Refresh()}}
	oObject:bHeaderClick := { || {selInvert(aSels),oObject:Refresh() }}
EndIf
If lChange
	oObject:bChange      := { || {Eval(bOnChange, oObject:nAt),oPanel:Refresh()}}
Else
	oObject:bChange      := bOnChange
EndIf

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddGrafic
	Metodo para criar objeto da classe TMSGraphic

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param nSerie, numeric, Indica o tipo do gráfico, sendo: GRP_LINE 1, GRP_AREA 2, GRP_POINT 3, GRP_BAR 4, GRP_PIE 10.
@param aSeries, array, Vetor contendo as series criadas
@param cSetCSS, character, Configuração CSS
@param nRow, numeric, Indica a coordenada vertical em pixels.
@param nCol, numeric, Indica a coordenada horizontal em pixels.
@param nWidth, numeric, Indica a largura em pixels do objeto.
@param nHeight, numeric, Indica a altura em pixels do objeto.
@param cTit, character, Indica o primeiro título do gráfico.
@param cTit2, character, Indica o segundo título do gráfico.
@param nTitColor, numeric, Indica a cor do título.
@param nTitAligt, numeric, Indica o alinhamento do título no gráfico, sendo: A_LEFTJUST 1, A_RIGHTJUS 2, A_CENTER 3.
@param lFoot, boolean, Indica se, verdadeiro (.T.), terá título no rodapé do gráfico; caso contrário, falso (.F.).
@param nTopGraf, numeric, Indica a posição em relação ao topo do gráfico
@param nLeftGraf, numeric, Indica a posição em relação à esquerda
@param nBotGraf, numeric, Indica a posição em relação ao rodapé
@param nRightGraf, numeric, Indica a posição em relação à direita
@param nAlignLeg, numeric, Indica o alinhamento da legenda, sendo: GRP_SCRTOP 1, GRP_SCRLEFT 2, GRP_SCRBOTTOM 3, GRP_SCRRIGHT 4
@param nColorLeg, numeric, Indica a cor da legenda
@param nStyleLeg, numeric, Indica o estilo da legenda
@param lVisLeg, boolean, Indica se o título será visível (.T.) ou invisível (.F.).

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddGrafic(cId, xIdPanel, nSerie, aSeries, cSetCSS, nRow, nCol, nWidth, nHeight, cTit, cTit2, nTitColor, nTitAligt, lFoot, nTopGraf, nLeftGraf, nBotGraf, nRightGraf, nAlignLeg, nColorLeg, nStyleLeg, lVisLeg, l3d, lAxisVisib) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel
Local i, j
Local nSer

Default aSeries    := {}
Default cTit       := 'Titulo do Grafico'
Default cTit2      := "Data:" + dtoc(Date())
Default nTitColor  := CLR_HBLUE
Default nTitAligt  := A_LEFTJUST
Default lFoot      := .F.
Default nTopGraf   := 6
Default nLeftGraf  := 6
Default nBotGraf   := 6
Default nRightGraf := 6
Default nAlignLeg  := GRP_SCRRIGHT
Default nColorLeg  := CLR_LIGHTGRAY
Default nStyleLeg  := GRP_AUTO
Default lVisLeg    := .T.
Default l3d        := .F.
Default lAxisVisib := .F.

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel,cSetCSS)

If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oObject := TMSGraphic():New( nRow,nCol,oPanel,,,RGB(239,239,239),nWidth,nHeight) 
oObject:l3D := l3d
oObject:lAxisVisib := lAxisVisib
oObject:SetTitle(cTit, cTit2, nTitColor, nTitAligt, lFoot )
oObject:SetMargins(nTopGraf,nLeftGraf,nBotGraf,nRightGraf)
oObject:SetLegenProp(nAlignLeg, nColorLeg, nStyleLeg, lVisLeg)
If ValType(nSerie) == "N"
	nSer := oObject:CreateSerie( nSerie )
	For i := 1 To Len(aSeries)
		oObject:Add(nSer, aSeries[i][1] , aSeries[i][2], aSeries[i][3])
	Next
Else
	For j := 1 To Len(nSerie)
		If ValType(nSerie[j][1]) == "N"
			nSer := oObject:CreateSerie( nSerie[j][1])
		ElseIf ValType(nSerie[j][1]) == "A" .And. Len(nSerie[j][1]) > 1 
			nSer := oObject:CreateSerie( nSerie[j][1][1], nSerie[j][1][2])
		EndIf
		aSeries := nSerie[j][2]
		For i := 1 To Len(aSeries)
			oObject:Add(nSer, aSeries[i][1] , aSeries[i][2], aSeries[i][3])
		Next
	Next
EndIf
Self:SetObject(cId,oObject)
oRet := oObject

Return oObject

/*/{Protheus.doc} AddCombo
	Metodo para criar objeto da classe TComboBox

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param cSetCSS, character, Configuração CSS
@param nRow, numeric, Indica a coordenada vertical em pixels ou caracteres.	 	 
@param nCol, numeric, Indica a coordenada horizontal em pixels ou caracteres.	 	 
@param nWidth, numeric, Indica a largura em pixels do objeto.	 	 
@param nHeight, numeric, Indica a altura em pixels do objeto.	
@param bSetGet, codeBlock, Indica o bloco de código, no formato {|u| if( Pcount( )>0, := u, ) }, que será executado para atualizar a variável (essa variável deve ser do tipo caracter). Desta forma, se a lista for seqüencial, o controle atualizará com o conteúdo do item selecionado, se for indexada, será atualizada com o valor do índice do item selecionado.	 	 
@param aItens, array, Indica uma lista de itens e caracteres que serão apresentados. Essa lista pode ter os seguintes formatos: Seqüencial (Exemplo: {"item1","item2",...,"itemN"}) ou Indexada (Exemplo: {"a=item1","b=item2",...,"n=itemN"}).	 	 
@param bChange, codeBlock, Indica o bloco de código que será executado quando o item selecionado é alterado.	 	 
@param bValid, codeBlock, Indica o bloco de código de validação que será executado quando o conteúdo do objeto for modificado. Retorna verdadeiro (.T.), se o conteúdo é válido; caso contrário, falso (.F.).	 	 
@param nClrBack, numeric, Indica a cor de fundo do objeto.	 	 
@param nClrText, numeric, Indica a cor de texto do objeto.	 	 
@param lPixel, boolean, Indica se considera as coordenadas passadas em pixels (.T.) ou caracteres (.F.).	 	 
@param oFont, object, Indica o objeto do tipo TFont utilizado para definir as características da fonte aplicada na exibição do conteúdo do controle visual.	 	 	 
@param bWhen, codeBlock, Indica o bloco de código que será executado quando a mudança de foco da entrada de dados, na janela em que o controle foi criado, estiver sendo efetuada. Observação: O bloco de código retornará verdadeiro (.T.), se o controle permanecer habilitado; caso contrário, retornará falso (.F.).	 	 
@param cReadVar, character, Indica o nome da variável, configurada no parâmetro bSetGet, que será manipulada pelo objeto. Além disso, esse parâmetro será o retorno da função ReadVar().	 	 
@param cLabelText, character, Indica o texto que será apresentado na Label.	 	 
@param nLabelPos, numeric, Indica a posição da label, sendo 1=Topo e 2=Esquerda	 	 
@param oLabelFont, object, Indica o objeto, do tipo TFont, que será utilizado para definir as características da fonte aplicada na exibição da label.	 	 
@param nLabelColor, numeric, Indica a cor do texto da Label.

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddCombo(cId, xIdPanel, cSetCSS, nRow, nCol, nWidth, nHeight, bSetGet, aItens, bChange, bValid, nClrBack, nClrText, lPixel, oFont, bWhen, cReadVar, cLabelText, nLabelPos, oLabelFont, nLabelColor) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel
Default oLabelFont := TFont():New('Arial',,10,,.T.,,,,,.F.,.F.)
Default bSetGet    := {|x| If(PCount() > 0, cReadVar:= x, cReadVar)}
Default lPixel     := self:lPixel

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel, cSetCSS)

If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oObject := TComboBox():New( nRow, nCol, bSetGet, aItens, nWidth, nHeight, oPanel, , bChange, bValid, nClrBack, nClrText, lPixel, oFont, , , bWhen, , , , , cReadVar, cLabelText, nLabelPos, oLabelFont, nLabelColor) 

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddSay
	Metodo para criar objeto da classe TSay

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param nRow, numeric, Indica a coordenada vertical em pixels ou caracteres.	 	 
@param nCol, numeric, Indica a coordenada horizontal em pixels ou caracteres.	 	 
@param nWidth, numeric, Indica a largura em pixels do objeto.	 	 
@param nHeight, numeric, Indica a altura em pixels do objeto.	
@param bText, codeBlock, Indica o bloco de código que será executado para retornar e apresentar uma string.	 	 
@param cPicture, character, Indica a máscara de formatação, do conteúdo, que será apresentada.	 	 
@param oFont, object, Indica o objeto do tipo TFont utilizado para definir as características da fonte aplicada na exibição do conteúdo do controle visual.
@param lPixels, boolean, Indica se considera as coordenadas passadas em pixels (.T.) ou caracteres (.F.).
@param nClrText, numeric, Indica a cor de texto do objeto.	 	 
@param nClrBack, numeric, Indica a cor de fundo do objeto.	 	 
@param lHTML, boolean, se verdadeiro (.T.), habilita a visualização do texto no formato HTML; caso contrário, falso (.F.).
@param cSetCSS, character, Configuração CSS

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddSay(cId, xIdPanel, nRow, nCol, nWidth, nHeight, xText, cPicture, oFont, lPixels, nClrText, nClrBack, lHTML, cSetCSS) Class SmPanelUtil
Local bText
Local oObject
Local oPanel
Local oRet
Default oFont := TFont():New('Arial',,17,,.T.,,,,,.F.,.F.)
Default lPixels := Self:lPixel

If ValType(xText) == "B"
	bText := xText
ElseIf ValType(xText) == "C"
	bText := {|| xText }
Else
	bText := {|| cValToChar(xText) }
EndIf

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel/*,CSS*/)
If ValType(oPanel) == "O"
	Default nWidth := (GetTextWidth(0, Eval(bText), oFont)/2) + 2
	Default nHeight := 20
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oObject := TSay():New(nRow, nCol, bText, oPanel, cPicture, oFont,,,, lPixels, nClrText, nClrBack, nWidth, nHeight,,,,,,lHTML )
oObject:SetCss(cSetCSS)

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddBitmap
	Metodo para criar objeto da classe TBitmap

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param cSetCSS, character, Configuração CSS
@param cBmpFile, character, Indica o nome do arquivo.
@param nTop, numeric, Indica a coordenada vertical em pixels ou caracteres.
@param nLeft, numeric, Indica a coordenada horizontal em pixels ou caracteres.
@param nWidth, numeric, Indica a largura em pixels.
@param nHeight, numeric, Indica a altura em pixels.
@param cResName, character, Indica o nome da imagem.
@param lNoBorder, boolean, Indica se habilita(.T.)/desabilita(.F.) a apresentação da borda no objeto.
@param bLClicked, codeBlock, Indica o bloco de código que será executado quando clicar, com o botão esquerdo do mouse, sobre o objeto.
@param bRClicked, codeBlock, Indica o bloco de código que será executado quando clicar, com o botão direito do mouse, sobre o objeto.
@param lScroll, boolean, Indica se habilita (.T.)/desabilita (.F.) a barra de rolagem.
@param lStretch, boolean, Indica se ativa (.T.)/desativa (.F.) a extensão da imagem.
@param oCursor, object, Indica o tipo de ponteiro do mouse.
@param bWhen, codeBlock, Indica o bloco de código que será executado quando a mudança de foco da entrada de dados, na janela em que o controle foi criado, estiver sendo efetuada. Observação: O bloco de código retornará verdadeiro (.T.), se o controle permanecer habilitado; caso contrário, retornará falso (.F.).
@param lPixel, boolean, Indica se considera as coordenadas passadas em pixels (.T.) ou caracteres (.F.).
@param bValid, codeBlock, Indica o bloco de código de validação que será executado quando o conteúdo do objeto for modificado. Retorna verdadeiro (.T.), se o conteúdo é válido; caso contrário, falso (.F.).

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddBitmap(cId,xIdPanel,cSetCSS,cBmpFile,nTop,nLeft,nWidth,nHeight,cResName,lNoBorder,bLClicked,bRClicked,lScroll,lStretch,oCursor,bWhen,lPixel,bValid) Class SmPanelUtil
Local oObject
Local oPanel
Local oRet
Default lPixel := Self:lPixel

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel, cSetCSS)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nLeft, nTop)
	nLeft := aPos[1]
	nTop := aPos[2]
EndIf

oObject := TBitmap():New(nTop,nLeft,nWidth,nHeight,cResName,cBmpFile,lNoBorder,oPanel,bLClicked,bRClicked,lScroll,lStretch,oCursor,,,bWhen,lPixel,bValid,,,)
Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddPaintPanel
	Metodo para criar objeto da classe TPaintPanel

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param cSetCSS, character, Configuração CSS
@param aShape, array, Adiciona um container ou um shape ao painel. (Shape)
@param nRow, numeric, Indica a coordenada vertical em pixels ou caracteres.	 	 
@param nCol, numeric, Indica a coordenada horizontal em pixels ou caracteres.	 	 
@param nWidth, numeric, Indica a largura em pixels do objeto.	 	 
@param nHeight, numeric, Indica a altura em pixels do objeto.	
@param lCentered, boolean, Indica se, verdadeiro (.T.), apresenta o texto de título no centro do objeto; caso contrário, falso (.F.).
@param lRight, boolean, Indica se, verdadeiro (.T.), posiciona o objeto à direita.

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddPaintPanel(cId,xIdPanel,cSetCSS,aShape,nRow,nCol,nWidth,nHeight,lCentered,lRight) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel
Local i

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel, cSetCSS)

If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oObject := TPaintPanel():new(nRow,nCol,nWidth,nHeight,oPanel,lCentered,lRight)   
aAdd(Self:aPanel,{cId,oObject,,.F., 0, 0, 0})

For i := 1 To Len(aShape)
	oObject:addShape(aShape[i])
Next
		                
Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddMsSelect
	Metodo para criar objeto da classe MsSelect

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param cAlias, character, Alias da tabela utilizada pela MsSelect para controle dos registros/colunas apresentadas.
@param cCampo, character, Nome do campo presente na tabela definida em cAlias, qual contemplara a opção de marcação (check/unckeck)
@param cCpo, character, Campo da tabela informada pelo parametro cAlias ou função que será executada na apresentação da coluna que indica se a linha da MsSelect esta habilitada ou não.
@param aCampos, array, Vetor com informações dos campos para criação das colunas da MsSelect. Se não for informado, a MsSelect irá criar as colunas baseado no Dicionário de Campos (SX3) da tabela informada no parametro cAlias.
@param lInv, boolean, Indica se MsSelect irá utilizar marcação invertida
@param cMar, character, Marca que será utilizada pela MsSelect para controle do campo informado pelo parametro cCampo. Para utilizar o parametro cMar, utilize a função GetMark() para retornar a próxima marca disponivel para uso.
@param aCord, array, Coordenadas para criação da MsSelect, sendo:aCord[1] = Coordenada vertical inicialaCord[2] = Coordenada horizontal inicialaCord[3] = Altura do objeto MsSelectaCord[4] = Largura do objeto MsSelect
@param cTopFun, character, Função que retornará o conteúdo inicial que a MsSelect utilizará para apresentar a primeira linha da tabela, como um range, junto com o parametro cBotFun. O conteúdo retornado será utilizado para fazer o posicionamento da tabela informada pelo parametro cAlias, baseado na chave de índice posicionada para a mesma.
@param cBotFun, character, Função que retornará o conteúdo final que a MsSelect utilizará para apresentar a última linha da tabela, como um range, junto com o parametro cTopFun. O conteúdo retornado será utilizado para o posicionamento final da tabela informada pelo parametro cAlias, baseado na chave de índice posicionada para a mesma.
@param aColors, array, Vetor com regras para a apresentação da coluna de legenda.

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddMsSelect(cId,xIdPanel,cAlias,cCampo,cCpo,aCampos,lInv,cMar,aCord,cTopFun,cBotFun,aColors) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel)
If ValType(oPanel) == "O"
	Default aCord      := {0,0,oPanel:nHeight/2,oPanel:nWidth/2}//FWGetDialogSize( oPanel )
EndIf
Default cCampo := ""
Default cCpo := ""
Default cMar := ""
oObject := MsSelect():New(cAlias,cCampo,cCpo,aCampos,lInv,cMar,aCord,cTopFun,cBotFun,oPanel,,aColors)

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddButton
	Metodo para criar objeto da classe Button

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param nRow, Numerico, Indicie da cordenada verical
@param nCol, Numerico, Indicie da cordenada horizontal
@param cCaption, Caracter, Titulo do botão
@param oWnd, Objeto, Objeto pai
@param bAction, CodeBlock, Indica o bloco de código que será executado quando clicar, com o botão esquerdo do mouse, sobre o botão.
@param nWidth, Numerico, Indica a largura em pixels do botão.
@param nHeight, Numerico, Indica a altura em pixels do botão.
@param oFont, Objeto, Indica a fonte do texto do objeto
@param lPixel, logico, Indica se considera as coordenadas passadas em pixels (.T.) ou caracteres (.F.).
@param bWhen, CodeBlock, Indica o bloco de código que será executado quando a mudança de foco da entrada de dados, na janela em que o controle foi criado, estiver sendo efetuada. Observação: O bloco de código retornará verdadeiro (.T.), se o controle permanecer habilitado; caso contrário, retornará falso (.F.).

@author Guilherme Spadaccia
@since 05/02/2014
@version 1.0
/*/
Method AddButton(cId, xIdPanel, nRow, nCol, cCaption, oWnd, bAction, nWidth, nHeight, oFont, lPixel, bWhen, cSetCSS) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel
Default lPixel := Self:lPixel

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel, cSetCSS)
Default oWnd := oPanel

If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oObject := TButton():New(nRow, nCol, cCaption, oWnd, bAction, nWidth, nHeight,, oFont,, lPixel,,,, bWhen,,)

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} AddButton
	Metodo para criar objeto da classe Button

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param nRow, Numerico, Indicie da cordenada verical
@param nCol, Numerico, Indicie da cordenada horizontal
@param cCaption, Caracter, Titulo do botão
@param oWnd, Objeto, Objeto pai
@param bAction, CodeBlock, Indica o bloco de código que será executado quando clicar, com o botão esquerdo do mouse, sobre o botão.
@param nWidth, Numerico, Indica a largura em pixels do botão.
@param nHeight, Numerico, Indica a altura em pixels do botão.
@param oFont, Objeto, Indica a fonte do texto do objeto
@param lPixel, logico, Indica se considera as coordenadas passadas em pixels (.T.) ou caracteres (.F.).
@param bWhen, CodeBlock, Indica o bloco de código que será executado quando a mudança de foco da entrada de dados, na janela em que o controle foi criado, estiver sendo efetuada. Observação: O bloco de código retornará verdadeiro (.T.), se o controle permanecer habilitado; caso contrário, retornará falso (.F.).

@author Guilherme Spadaccia
@since 05/02/2014
@version 1.0
/*/
Method AddChkBox(cId, xIdPanel, nRow, nCol, cCaption, bSetGet, oDlg, nWidth, nHeight, bLClicked, oFont, bValid, nClrText, nClrPane, lPixel, cMsg, bWhen, cSetCss) Class SmPanelUtil
Local oRet
Local oObject
Local oPanel
Default lPixel := Self:lPixel

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel, cSetCSS)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oObject := TCheckBox():New(nRow, nCol, cCaption, bSetGet, oDlg, nWidth, nHeight,, bLClicked, oFont, bValid, nClrText, nClrPane,, lPixel, cMsg,, bWhen)

Self:SetObject(cId,oObject)
oRet := oObject

Return oRet

/*/{Protheus.doc} Close
	Metodo para fechar o Dialog principal

@author Guilherme Spadaccia
@since 05/02/2014
@version 1.0
/*/
Method Close() Class SmPanelUtil
	Self:oDlgPrinc:End()
Return

/*/{Protheus.doc} AddBalloon
	Metodo para criar objeto da classe Balloon

@param oObject, Objeto, Objeto pai
@param nRow, Numerico, Numero da linha
@param nCol, Numerico, Numero da coluna
@param nHeight, Numerico, Altura do objeto
@param nWidth, Numerico, Largura do objeto
@param cTitle, Caracter, Titulo exibido no Balloon
@param cText, Caracter, Texto exibido no corpo do Balloon
@param oFont, Objeto, Objeto da classe TFont

@author Guilherme Spadaccia
@since 05/02/2014
@version 1.0
/*/
Method AddBalloon(oObject, nRow, nCol, nHeight, nWidth, cTitle, cText, oFont) Class SmPanelUtil
	
	oObject:bGotFocus := {||InsertBallon(@Self, oObject, nRow, nCol, nHeight, nWidth, cTitle, cText, oFont)}
Return Self:oBalloon

/*/{Protheus.doc} AddWBrowse
	Metodo para criar objeto da classe TWBrowse

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param cPage, character, Página a exibir
@param nRow, numeric, Indica a coordenada vertical.
@param nCol, numeric, Indica a coordenada horizontal.
@param nWidth, numeric, Indica a largura em pixels do objeto.
@param nHeight, numeric, Indica a altura em pixels do objeto.

@author bruno.kubagawa
@since 05/02/2014
@version 1.0
/*/
Method AddIBrowser(cId, xIdPanel, cPage, nRow, nCol, nWidth, nHeight) Class SmPanelUtil
Local oRet
Local oPanel
Local aPos

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oRet := TIBrowser():New( nRow, nCol, nWidth, nHeight, cPage, oPanel)

Return oRet

/*/{Protheus.doc} AddWBrowse
	Metodo para criar objeto da classe TSimpleEditor

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param nRow, numeric, Indica a coordenada vertical.
@param nCol, numeric, Indica a coordenada horizontal.
@param nWidth, numeric, Indica a largura em pixels do objeto.
@param nHeight, numeric, Indica a altura em pixels do objeto.

@author Thiago Oliveira Santos
@since 05/07/2014
@version 1.0
/*/
Method AddSEditor(cId, xIdPanel,  nRow, nCol, nWidth, nHeight, cText, lReadOnly, bSetget, oFont, lPixel, bWhen, bValid, cLabelText, nLabelPos, oLabelFont, nLabelColor) CLASS SmPanelUtil
Local oRet
Local oPanel
Local aPos
Default lPixel := self:lPixel
Default bSetget := SmGetSet(@cText)

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oRet := tSimpleEditor():New(nRow, nCol, oPanel, nWidth, nHeight, cText, lReadOnly, bSetget, oFont, lPixel, bWhen, bValid, cLabelText, nLabelPos, oLabelFont, nLabelColor)

Return oRet

Method AddMultiGet(cId, xIdPanel, uSetGet, nRow, nCol, nWidth, nHeight, oFont, lHScroll, nClrFore, nClrBack, uParam11, lPixel, uParam13, uParam14, bWhen, uParam16, uParam17, lReadOnly, bValid, uParam20, uParam21, lNoBorder, lVScroll, cLabelText, nLabelPos, oLabelFont, nLabelColor) CLASS SmPanelUtil
Local oRet
Local oPanel
Local aPos
Local bSetget
Default lPixel := self:lPixel

If ValType(uSetGet) == "C"
	bSetget := SmGetSet(@uSetGet)
Else
	bSetget := uSetGet
EndIf

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

oRet := tMultiGet():Create(oPanel, bSetGet, nRow, nCol, nWidth, nHeight, oFont, lHScroll, nClrFore, nClrBack, uParam11, lPixel, uParam13, uParam14, bWhen, uParam16, uParam17, lReadOnly, bValid, uParam20, uParam21, lNoBorder, lVScroll, cLabelText, nLabelPos, oLabelFont, nLabelColor)

Return oRet

/*/{Protheus.doc} AddGrdSet
Retorna um TWBrowse exibindo os registros solicitados

@param cId, character, Id do Object
@param xIdPanel, undefined, Id do Panel ou objeto onde o objeto será definido
@param nRow, numeric, linha
@param nCol, numeric, coluna
@param nWidth, numeric, largura
@param nHeight, numeric, altura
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
Method AddGrdSet(cId, xIdPanel, nRow, nCol, nWidth, nHeight, aRegs, aHeader, bOnChange, nCheck, aEdit) CLASS SmPanelUtil
Local oPanel
Local aPos

cId := AllTrim(Upper(cId))
oPanel := Self:SetPanel(xIdPanel)
If ValType(oPanel) == "O"
	aPos := Self:NextPos(xIdPanel, @nWidth, @nHeight, nCol, nRow)
	nCol := aPos[1]
	nRow := aPos[2]
EndIf

Return SmGrdSet(nRow, nCol, nWidth, nHeight, aRegs, aHeader, bOnChange, nCheck, aEdit, oPanel)

/*/{Protheus.doc} InsertBalloon
	Função criada para utilizar junto com a AddBalloon para tornar o balloon unico para cada campo.

@param LastObject, Objeto, Ultimo objeto que chamou o Balloon
@param oObject, Objeto, Objeto pai.
@param nRow, Numerico, Numero da linha
@param nCol, Numerico, Numero da coluna
@param nHeight, Numerico, Altura do objeto
@param nWidth, Numerico, Largura do objeto
@param cTitle, Caracter, Titulo exibido no Balloon
@param cText, Caracter, Texto exibido no corpo do Balloon
@param oFont, Objeto, Objeto da classe TFont

@author Guilherme Spadaccia
@since 05/02/2014
@version 1.0
/*/
Static Function InsertBalloon(Self, oObject, nRow, nCol, nWidth, nHeight, cTitle, cText, oFont)
If Self:LastObject != oObject
	Self:LastObject := oObject
	
	If Self:oBalloon != Nil
		Self:oBalloon:Close()
	EndIf
	
	Self:oBalloon := FWBalloon():New(nRow, nCol, nWidth, nHeight, oWizTela:oDlgPrinc, cTitle, cText, 3, BALLOON_POS_NONE, oFont)
EndIf
Return

Static Function Perc2Val(uValor, nBase, nMargem)
Local nRet

If ValType(uValor) == "C"
	If Right(uValor, 1) = "%"
		nRet := INT((nBase -2 * nMargem)* Val(Left(uValor, Len(uValor) - 1)) / 200)
	Else
		nRet := Val(uValor)
	EndIf
ElseIf ValType(uValor) == "U"
	nRet := nMargem
Else
	nRet := uValor
EndIf

Return nRet