#INCLUDE "PROTHEUS.CH"
#INCLUDE "TJurTSFiltro.CH"

#DEFINE TABINICIAL	"TS_TABINIC"
#DEFINE LISTA		"LISTA"
#DEFINE SEMANAL    	"Semanal"
#DEFINE MENSAL     	"Mensal"
#DEFINE PARTS 	   	"TS_PARTS"  // "TS_PARTS" = "TS_ADVGS"
#DEFINE CLIENTES   	"TS_CLIENTE"
#DEFINE CLILOJA		"TS_LOJA"
#DEFINE CLICASOS   	"TS_CASO"

#DEFINE TODOS		1

#DEFINE CLIENTE		1
#DEFINE LOJA		2
#DEFINE CASO    	3
#DEFINE COD			4
#DEFINE ATIVO   	5
#DEFINE BMP	   		6
#DEFINE TIPOPREF	7
#DEFINE VALORPREF	8
#DEFINE DELETADO	9

#DEFINE LANCADO		1
#DEFINE WO			2
#DEFINE REVISADO	3
#DEFINE FATURADO	4

//-------------------------------------------------------------------
/*/{Protheus.doc} TJurPanel
CLASS TJurPanel

@author Felipe Bonvicini Conti
@since 17/02/11
@version 1.0
/*/
//-------------------------------------------------------------------

Function __TJurTSFiltro() // Function Dummy
	ApMsgInfo( 'TJURTSFiltro -> Utilizar Classe ao inves da funcao' )
Return NIL 

CLASS TJurTSFiltro

	DATA cUser
	DATA cUserLogado
	DATA oTelaPai
	DATA oTSPanel
	DATA oTSListP
	DATA oTSTree
	DATA aChkAtiv
	DATA aChkEstado
	DATA bAtuTelas
	DATA bPartDBLClk
	DATA nList
	DATA aParts
	DATA nPartSel
	DATA aTree
	DATA lWhere
	DATA cWhere
	DATA cCodGrupo
	DATA cVisaoH // É a visão do grupo do participante selecionado, sendo: 1 = Nenhuma;2 = Simples;3 = Total
	DATA cPermissao // É a permissão do grupo do participante selecionado, regras:	1 = VISÃO
					//																2 = ALTERAÇÃO
					//																3 = INCLUSÃO E ALTERAÇÃO
					//																4 = EXCLUSÃO INCLUSÃO E ALTERAÇÃO

	METHOD New(cUserLogado) CONSTRUCTOR
	METHOD Destroy()
	METHOD Activate()
	METHOD MudaCorTree()
	METHOD DelItemTree()
	METHOD ShowHide()
	METHOD PrefIndiv()
	METHOD GetPartsRelac()
	METHOD GetCodPart()
	METHOD GetNomePart()
	METHOD GetFolder()
	METHOD SalvaPrefs()
	METHOD DelPrefInd()
	METHOD SavePrefInd()
	METHOD TelaParts()
	METHOD AddPart()
	METHOD AddParts()
	METHOD ExistPart()
	METHOD DelPart()
	METHOD AtuParts()
	METHOD AtuTree()
	METHOD AtuEstados()
	METHOD TelaTree()
	METHOD AddTree()
	METHOD MontaWhere()
	METHOD GetWhere()
	METHOD MostraSQL()
	METHOD GetWhereAtiv()
	METHOD Atualizar()
	METHOD MudaPart()
	METHOD GetWhereEstado()
	METHOD AtuPartPerms()
	METHOD PropioUser()
	METHOD GetVisao()
	METHOD GetPermissao()

ENDCLASS

METHOD New(cUserLogado) Class TJurTSFiltro
	
	::cUserLogado := cUserLogado
	::cUser       := ::cUserLogado
	::aParts      := ::GetPartsRelac()
	::bAtuTelas   := {|| }
	::lWhere      := .F.
	::AtuPartPerms()
	
Return Self

Method Destroy() Class TJurTSFiltro
	FreeObj(Self)
Return NIL

METHOD Activate(oTela) Class TJurTSFiltro
Local lRet
Local oTxtFiltro
Local oTSSplitter
Local oPnlPart, oPnlCC, oPnlAtiv, oPnlEsta
Local oPnlPartC, oPnlPartR
Local oTxtPart, oPnlCCCabe, oPnlCCRest
Local oTxtCC, oBtnCC, oPnlAtivC, oSBAtivR, oTxtAtiv
Local oCkAtivALL, nQtdAtv, nAtivAux
Local oPnlEstaC, oPnlEstaR, oTxtEstado

	::oTelaPai  := oTela

	::oTSPanel := tPanel():New(0,0,'',::oTelaPai,,,,,,0,0,.T.,.T.)
	::oTSPanel:ReadClientCoors(.T.,.T.)
	::oTSPanel:nCLRPANE := RGB(255,255,224)
	::oTSPanel:Hide()
	
	@ 0, 0 SAY oTxtFiltro Prompt '                   '+STR0001+': ' Size 0,0 Pixel Of ::oTSPanel // "FILTROS"
	oTxtFiltro:nCLRPANE := RGB(255,255,224)
	oTxtFiltro:nHeight := 15
	oTxtFiltro:Align := CONTROL_ALIGN_TOP
	oTxtFiltro:lTransparent := .F.

	oTSSplitter := tSplitter():Create(::oTSPanel)
	oTSSplitter:setOrient(1)
	oTSSplitter:SetOpaqueResize(.T.)
	oTSSplitter:nHeight := 85
	oTSSplitter:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlPart := tPanel():New(0,0,'',oTSSplitter,,,,,,0,0)
	oPnlCC   := tPanel():New(0,0,'',oTSSplitter,,,,,,0,0)
	oPnlAtiv := tPanel():New(0,0,'',oTSSplitter,,,,,,0,0)
	oPnlEsta := tPanel():New(0,0,'',oTSSplitter,,,,,,0,0)
	
	oPnlPart:ReadClientCoors(.T.,.T.)
	oPnlCC:ReadClientCoors(.T.,.T.)
	oPnlAtiv:ReadClientCoors(.T.,.T.)
	oPnlEsta:ReadClientCoors(.T.,.T.)

	::oTSPanel:nCLRPANE := RGB(240,240,240)
	oPnlPart:nCLRPANE := RGB(240,240,240)
	oPnlCC:nCLRPANE   := RGB(240,240,240)
	oPnlAtiv:nCLRPANE := RGB(240,240,240)
	oPnlEsta:nCLRPANE := RGB(240,240,240)
	
	oPnlPart:nHeight := 17
	oPnlCC:nHeight   := 44.5
	oPnlAtiv:nHeight := 24
	oPnlEsta:nHeight := 15.5

  // Participantes
	oPnlPartC  := tPanel():New(10,10,'',oPnlPart,,,,,,10,10)
	oPnlPartR  := tPanel():New(10,10,'',oPnlPart,,,,,,10,10)
	
	oPnlPartC:ReadClientCoors(.T.,.T.)
	oPnlPartR:ReadClientCoors(.T.,.T.)
	
	oPnlPartC:nHeight := 35
	oPnlPartR:nHeight := 65
	
	oPnlPartC:Align := CONTROL_ALIGN_TOP
	oPnlPartR:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlPartC:nCLRPANE := RGB(255,255,224)
	oPnlPartR:nCLRPANE := RGB(255,255,255)

	@ 0, 0 SAY oTxtPart Prompt ' '+STR0002+':' Size 0,0 Pixel Of oPnlPartC // "Participantes"
	oTxtPart:nCLRPANE     := RGB(255,255,224)
	oTxtPart:Align        := CONTROL_ALIGN_TOP
	oTxtPart:nHeight      := 15
	oTxtPart:lTransparent := .F.

    @ 0, 0 Button oBtnPart Prompt STR0003 Size 0, 0 Of oPnlPartC Pixel // "Adicionar Participante"
	oBtnPart:cToolTip := STR0003
	oBtnPart:bAction  := {|| ::TelaParts() }
	oBtnPart:Align    := CONTROL_ALIGN_ALLCLIENT

	::oTSListP:= tListBox():New(0,0,{|u|if(Pcount()>0,::nList:=u,::nList)},GetPartsNome(::aParts),0,0,,oPnlPartR,,,,.T.)
	::oTSListP:bLDBLClick := {|| ::MudaPart() }
	::oTSListP:bRClicked  := {|oObj, nRow, nCol| BtnDireito( oObj, nRow, nCol, {|| ::DelPart() } ) }
	::oTSListP:Align := CONTROL_ALIGN_ALLCLIENT
	// Fim Participantes
	
	// Cliente/Caso
	oPnlCCCabe := tPanel():New(10,10,'',oPnlCC,,,,,,10,10)
	oPnlCCRest := tPanel():New(10,10,'',oPnlCC,,,,,,10,10)

	oPnlCCCabe:ReadClientCoors(.T.,.T.)
	oPnlCCRest:ReadClientCoors(.T.,.T.)

	oPnlCCCabe:nHeight := 35
	oPnlCCRest:nHeight := 65
	oPnlCCCabe:Align := CONTROL_ALIGN_TOP
	oPnlCCRest:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlCCCabe:nCLRPANE := RGB(255,255,224)
	oPnlCCRest:nCLRPANE := RGB(255,255,255)

	@ 0, 0 SAY oTxtCC Prompt " " + STR0009 Size 0,0 Pixel Of oPnlCCCabe // " Cliente/Loja/Caso:"
	oTxtCC:nCLRPANE := RGB(255,255,224)
	oTxtCC:Align := CONTROL_ALIGN_TOP
	oTxtCC:nHeight := 15
	oTxtCC:lTransparent := .F.

  @ 0, 0 Button oBtnCC Prompt STR0010 Size 10, 10 Of oPnlCCCabe Pixel // "Adicionar Cliente/Loja/Caso"
	oBtnCC:cToolTip := STR0011 // "Adicionar Filtro de Cliente/Loja/Caso"
	oBtnCC:Align    := CONTROL_ALIGN_ALLCLIENT
	oBtnCC:bAction  := { || ::TelaTree() }

	::oTSTree := DbTree():New( 0, 0, 0, 0, oPnlCCRest,,, .T. )
	::oTSTree:Align 		 := CONTROL_ALIGN_ALLCLIENT
	::oTSTree:BRCLICKED  := {|oObj, nRow, nCol| BtnDireito(oObj, nRow, nCol, {|| ::DelItemTree() }) }
	::oTSTree:BCHANGE 	 := {|| } 
	::oTSTree:BLDBLCLICK := {|| ::MudaCorTree()}

	::aTree := ::AtuTree()
	// Fim Cliente/Caso
	
	// Atividade
	oPnlAtivC := tPanel():New(10,10,'',oPnlAtiv,,,,,,10,10)
	oSBAtivR  := TScrollBox():New(oPnlAtiv,0,0,0,0,.T.,.T.,.T.)

	oPnlAtivC:ReadClientCoors(.T.,.T.)

	oPnlAtivC:nHeight  := 35
	oSBAtivR:nHeight   := 65
	oPnlAtivC:Align    := CONTROL_ALIGN_TOP
	oSBAtivR:Align     := CONTROL_ALIGN_ALLCLIENT
	oPnlAtivC:nCLRPANE := RGB(255,255,224)
	oSBAtivR:nCLRPANE  := RGB(255,255,255)

	@ 0, 0 SAY oTxtAtiv Prompt " "+STR0026+":" Size 8,8 Pixel Of oPnlAtivC // "Atividades"
	oTxtAtiv:nCLRPANE     := RGB(255,255,224)
	oTxtAtiv:Align        := CONTROL_ALIGN_TOP
	oTxtAtiv:lTransparent := .F.
		
	oCkAtivALL := TJurCheckBox():New(1,1,STR0027,,oPnlAtivC,0,0,,,,,,,,.T.,,,) // "Selecionar todos"
	oCkAtivALL:bLClicked := {|| SetChecks(::aChkAtiv, oCkAtivALL:lCheckJur), Self:Atualizar()}
	oCkAtivALL:Align     := CONTROL_ALIGN_ALLCLIENT

	::aChkAtiv := GetAtivades()
	For nAtivAux := 1 to LEN(::aChkAtiv)
		::aChkAtiv[nAtivAux][1] := TJurCheckBox():New((nAtivAux*10)-10,01,::aChkAtiv[nAtivAux][3],,oSBAtivR,0,10,,,,,,,,.T.,,,)
	  ::aChkAtiv[nAtivAux][1]:nWidth := LEN(::aChkAtiv[nAtivAux][1]:cCaption)*5.5 // Essa multiplicação faz caber a descrição na tela.
	  ::aChkAtiv[nAtivAux][1]:bLClicked := {|| Self:Atualizar() }  // Ao atualizar as telas o Metodo ::MontaWhere() irá buscar pelas atividades ativas
	Next
	// Fim Atividade
	
	// Estados
	oPnlEstaC := tPanel():New(10,10,'',oPnlEsta,,,,,,10,10)
	oPnlEstaR := TScrollBox():New(oPnlEsta,0,0,0,0,.T.,.T.,.T.)

	oPnlEstaC:ReadClientCoors(.T.,.T.)

	oPnlEstaC:nHeight := 15
	oPnlEstaR:nHeight := 85
	oPnlEstaC:Align := CONTROL_ALIGN_TOP
	oPnlEstaR:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlEstaC:nCLRPANE := RGB(255,255,224)
	oPnlEstaR:nCLRPANE := RGB(255,255,255)
	
	@ 0, 0 SAY oTxtEstado Prompt " "+STR0022+":" Size 0,0 Pixel Of oPnlEstaC // "Estados"
	oTxtEstado:nCLRPANE := RGB(255,255,224)
	oTxtEstado:Align := CONTROL_ALIGN_TOP
	oTxtEstado:nHeight := 15
	oTxtEstado:lTransparent := .F.
 	
 	::aChkEstado := Array(4)
	::aChkEstado[LANCADO] := TJurCheckBox():New(0,01,STR0023,,oPnlEstaR,50,10,,,,,,,,.T.,,,) // "Lançados"
	::aChkEstado[LANCADO]:bLClicked := {|| Self:Atualizar() }
	::aChkEstado[WO] := TJurCheckBox():New(10,01,'WO'+CHR(39)+'s',,oPnlEstaR,50,10,,,,,,,,.T.,,,)
	::aChkEstado[WO]:bLClicked := {|| Self:Atualizar() }
	::aChkEstado[REVISADO] := TJurCheckBox():New(20,01,STR0024,,oPnlEstaR,50,10,,,,,,,,.T.,,,) // "Revisados"
	::aChkEstado[REVISADO]:bLClicked := {|| Self:Atualizar() }
	::aChkEstado[FATURADO] := TJurCheckBox():New(30,01,STR0025,,oPnlEstaR,50,10,,,,,,,,.T.,,,) // "Faturados"
	::aChkEstado[FATURADO]:bLClicked := {|| Self:Atualizar() }
	::AtuEstados()
	// Fim Estados

Return lRet

METHOD MudaCorTree() Class TJurTSFiltro
Local cBMP
Local cCargo := ::oTSTree:GetCargo()

	CURSORWAIT()
	If LEN(::aTree) > 0
		::oTSTree:TreeSeek(cCargo)
		::oTSTree:SetDisable()

		cBMP := IIF(::aTree[Val(cCargo)][5], "DISABLE_MDI", "ENABLE_MDI")
		::aTree[Val(cCargo)][5] := !::aTree[Val(cCargo)][5]
		::aTree[Val(cCargo)][6] := cBMP
		::oTSTree:ChangeBmp(cBMP,cBMP,,,cCargo)

		Self:Atualizar()
		::oTSTree:SetEnable()
	EndIf
	CURSORARROW()

Return Nil

METHOD ShowHide() Class TJurTSFiltro

	if !::oTSPanel:lVisible
	  ::oTSPanel:NHEIGHT := ::oTelaPai:NHEIGHT-47.9//25
	  ::oTSPanel:NTOP    := 47.9//25
	  ::oTSPanel:NLEFT   := 0
	  ::oTSPanel:NWIDTH  := 150
	  ::oTSPanel:Show()
	else
	  ::oTSPanel:Hide()
	endif

Return Nil

METHOD PrefIndiv(cPart, cTipo, cPadrao) class TJurTSFiltro
Local aRet := {}
Local cQuery, nI

	cQuery := "SELECT NV5_VALOR VALOR "
	cQuery += "  FROM "+RetSqlName("NV5")+" NV5 "+ CRLF
	cQuery += " WHERE NV5_FILIAL = '"+xFilial("NV5")+"' AND NV5.D_E_L_E_T_ = ' '"+ CRLF
	cQuery += "   AND NV5.NV5_TIPO  = '"+Upper(AllTrim(cTipo))+"' "+ CRLF
	cQuery += "   AND NV5.NV5_CPART = '"+cPart+"' "+ CRLF
	
	aSql := JurSQL(cQuery, "VALOR")
	If !Empty(aSql)
		For nI := 1 to Len(aSql)
	 	  aAdd(aRet, aSql[nI][1])
	 	Next
	Else
 	  aAdd(aRet, cPadrao)
	EndIf

Return aRet

METHOD SavePrefInd(cPart, cTipo, cValor, lForceInclui) class TJurTSFiltro
Local lRet  := .T.
Local aArea := GetArea()
 
Default lForceInclui := .F.

	NV5->(dbSetOrder(1))
	NV5->(dbGoTop())

	BEGIN TRANSACTION

	If !lForceInclui .And. NV5->(dbSeek(xFilial('NV5') + cPart + cTipo ) )
		RecLock("NV5",.F.)
		NV5->NV5_VALOR := cValor
		MsUnlock()		
	Else
		RecLock("NV5",.T.)
		NV5->NV5_COD   := GetSXENum("NV5","NV5_COD")
		NV5->NV5_CPART := cPart
		NV5->NV5_TIPO  := PADR(cTipo, TamSX3("NV5_TIPO")[1]) 
		NV5->NV5_VALOR := cValor
		MsUnlock()
	EndIF

	If __lSX8
		ConfirmSX8()
	EndIf

	END TRANSACTION

	RestArea(aArea)

Return lRet

METHOD DelPrefInd(cPart, cTipo, cValor) class TJurTSFiltro
Local lRet  := .T.
Local aArea := GetArea()

	NV5->(dbSetOrder(1))
	NV5->(dbGoTop())

	BEGIN TRANSACTION

	If NV5->(dbSeek(xFilial('NV5') + PadR(cPart, 6) + PadR(cTipo, 30) + PadR(cValor, 10)))
		RecLock("NV5",.F.)		
		NV5->(dbDelete())
		MsUnlock("NV5")
	EndIF

	If __lSX8
		ConfirmSX8()
	EndIf

	END TRANSACTION

	RestArea(aArea)

Return lRet

Static Function BtnDireito(oObj, nRow, nCol, bBloco)
Local oMenu
Local oMenuItem	 := {}
Local aCords
Local nOpcao := 1

Default bBloco := {|| }

	oObj:CoorsUpdate()
	aCords := oObj:oParent:GetClientRect()

	MENU oMenu POPUP
	  aAdd( oMenuItem, MenuAddItem( STR0004,,,.T.,,,,oMenu,bBloco,,,,,{||.T.} ) ) // "Deletar"
	ENDMENU
	Activate POPUP oMenu AT nRow, nCol

Return Nil

Static Function SetChecks(aChks, lEstado)
Local nI

	For nI := 1 to LEN(aChks)
		aChks[nI][1]:lCheckJur := lEstado
	Next

Return Nil

Static Function NomePart(cUsuario)
Local cRet      := ""
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()

	BeginSql Alias cAliasQry
	  SELECT RD0_NOME
	    FROM %Table:RD0% RD0
	   WHERE RD0.RD0_FILIAL = %xFilial:RD0%
	     AND RD0.%NotDEL%
	     AND RD0.RD0_CODIGO = %Exp:cUsuario%
	EndSql
	dbSelectArea(cAliasQry)

	cRet := (cAliasQry)->RD0_NOME

	(cAliasQry)->(dbCloseArea())

	RestArea(aArea)

Return cRet

METHOD GetPartsRelac() Class TJurTSFiltro
Local aRet := {}
Local aAux := {}
Local nI

	aAdd(aRet, ::cUser )

	aAux := ::PrefIndiv(::cUser, PARTS, "")
	For nI := 1 To Len(aAux)
		If !Empty(aAux[nI])
			aAdd(aRet, aAux[nI] )
		EndIf
	Next

Return aRet

Static Function GetPartsNome(aCodParts, nSelect)
Local aRet := {}
Local nI

Default nSelect := 1

	If Empty(nSelect)
		nSelect := 1
	EndIf

	For nI := 1 To Len(aCodParts)
		If nSelect == nI
			aAdd(aRet, "*"+NomePart(aCodParts[nI]) )			
		Else
			aAdd(aRet, NomePart(aCodParts[nI]) )
		EndIF
	Next

Return aRet

METHOD GetCodPart() Class TJurTSFiltro
Return AllTrim(Self:aParts[IIF(Empty(Self:oTSListP:NAT), 1, Self:oTSListP:NAT)])

METHOD GetNomePart() Class TJurTSFiltro
//Return NomePart(Self:aParts[IIF(Empty(Self:oTSListP:NAT), 1, Self:oTSListP:NAT)])
Return NomePart(::cUser)

METHOD GetFolder() Class TJurTSFiltro
Local nRet  := 1
Local cPref := UPPER(AllTrim(::PrefIndiv(::cUser, TABINICIAL, "MENSAL")[1]))

	Do Case
	  Case cPref == "LISTA"
	  	nRet := 1
	  Case cPref == "SEMANAL"
	  	nRet := 2
	  Case cPref == "MENSAL"
			nRet := 3
		Otherwise
			nRet := 3
	End Case

Return nRet

METHOD SalvaPrefs(nAba) Class TJurTSFiltro
Local lRet := .T.
Local cAba := ""

	Do Case
	  Case nAba == 1
			cAba := "LISTA"
	  Case nAba == 2
			cAba := "SEMANAL"
	  Case nAba == 3
			cAba := "MENSAL"
	End Case
	::SavePrefInd(::cUser, TABINICIAL, cAba)
	//Salvar outras prefs.
		
Return lRet

METHOD AtuParts() Class TJurTSFiltro
	::aParts          := ::GetPartsRelac()
	::oTSListP:aItems := GetPartsNome(::aParts, ::nPartSel)
Return Nil

METHOD AddPart(cPart) Class TJurTSFiltro
Local lRet := .F.

	If !Empty(cPart) .And. !::ExistPart(cPart)
		::SavePrefInd(::cUser, PARTS, cPart, .T.)
//		ApMsgInfo( STR0007, STR0002 ) // "Participante adicionado." e "Participantes"
		::AtuParts()

		lRet := .T.
	EndIF

Return lRet

METHOD AddParts(aPart) Class TJurTSFiltro
Local lRet := .F.
Local nQtd := Len(aPart)
Local nI

	If !Empty(aPart)
		For nI := 1 to nQtd
			If !::ExistPart(aPart[nI])
				::SavePrefInd(::cUser, PARTS, aPart[nI], .T.)
			EndIf
		Next
		::AtuParts()
		lRet := .T.
	EndIF

Return lRet

METHOD ExistPart(cPart) Class TJurTSFiltro
Local lRet := .F.
Local nI
	
	For nI := 1 to Len(::aParts)
		If cPart == ::aParts[nI]
			lRet := .T.
			Exit
		EndIf
	Next

Return lRet

METHOD DelPart() Class TJurTSFiltro
	
	If MsgYesNo(STR0008) // "Confirma a execução?"
		::DelPrefInd(::cUser, PARTS, ::GetCodPart())
		::AtuParts()
	EndIf

Return Nil

METHOD AtuTree() Class TJurTSFiltro
Local nI        := 1
Local aClientes := ::PrefIndiv(::cUser, CLIENTES, "")
Local aLojas    := ::PrefIndiv(::cUser, CLILOJA,  "")
Local aCasos    := ::PrefIndiv(::cUser, CLICASOS, "")
Local nTotal    := 0
Local cCliente  := ""
Local cLoja     := ""
Local cCaso		:= ""
Local aTree     := { {"",    "",    "", PADL(Alltrim(Str(nTotal:=nTotal+1)), 4, "0"), .T., "ENABLE_MDI",   "",      "NUE_CCLIEN+NUE_CLOJA+NUE_CCASO", .F.} }
//                  CLIENTE  LOJA  CASO             COD                             ATIVO      BMP     TIPOPREF	            VALORPREF			   DELETADO

	::oTSTree:Reset()
	::oTSTree:BeginUpdate()

	::oTSTree:AddItem( "Todos",aTree[1][COD],aTree[1][BMP],,,,1) // "Todos"
	::oTSTree:TreeSeek("1")
	
	IIF (LEN(aClientes) == 1 .And. aClientes[1] == "", aClientes := {}, aClientes := aSort(aClientes))
	IIF (LEN(aLojas) 	== 1 .And. aLojas[1]    == "", aLojas    := {}, aLojas := aSort(aLojas))
	IIF (LEN(aCasos)    == 1 .And. aCasos[1]    == "", aCasos    := {}, aCasos := aSort(aCasos))
	
	For nI := 1 To LEN(aClientes)

		aAdd( aTree, {AllTrim(aClientes[nI]), "", "", PADL(Alltrim(Str(nTotal:=nTotal+1)), 4, "0"), .T., "ENABLE_MDI",CLIENTES, aClientes[nI], .F.} )
	
	    ::oTSTree:AddItem(aTree[nTotal][CLIENTE], aTree[nTotal][COD], aTree[nTotal][BMP],,,,2)
	    ::oTSTree:ChangePrompt(aTree[nTotal][CLIENTE], aTree[nTotal][COD])

	Next

	For nI := 1 To LEN(aLojas)
		cCliente :=	AllTrim(SUBSTRING(aLojas[nI],1,6))
		cLoja    := AllTrim(SUBSTRING(aLojas[nI],8,2))
		IF ::oTSTree:TreeSeek( BuscaTree(aTree, cCliente) )

			aAdd( aTree, {cCliente, cLoja, "", PADL(Alltrim(Str(nTotal:=nTotal+1)), 4, "0"), .T., "ENABLE_MDI", CLILOJA, cCliente+"/"+cLoja, .F.} )

			::oTSTree:AddItem(cLoja, aTree[nTotal][COD], aTree[nTotal][BMP],,,,2)
			::oTSTree:ChangePrompt(cLoja, aTree[nTotal][COD])

		EndIF
	Next

	For nI := 1 To LEN(aCasos)
		cCliente :=	AllTrim(SUBSTRING(aCasos[nI],1,6))
		cLoja    := AllTrim(SUBSTRING(aCasos[nI],8,2))
		cCaso    := AllTrim(SUBSTRING(aCasos[nI],11,6))
		IF ::oTSTree:TreeSeek( BuscaTree(aTree, cCliente, cLoja) )

			aAdd( aTree, {cCliente, cLoja, cCaso, PADL(Alltrim(Str(nTotal:=nTotal+1)), 4, "0"), .T., "ENABLE_MDI", CLICASOS, cCliente+"/"+cLoja+"/"+cCaso, .F.} )

		    ::oTSTree:AddItem(cCaso, aTree[nTotal][COD], aTree[nTotal][BMP],,,,2)
		    ::oTSTree:ChangePrompt(cCaso, aTree[nTotal][COD])

		EndIF
	Next

	::lWhere := .F.
	::oTSTree:TreeSeek("1") // Retorna ao primeiro nível
	::oTSTree:EndUpdate()

Return aTree

Static Function BuscaTree(aArray, cCliente, cLoja, cCaso)
Local cRet   := ""
Local nAchou

Default cCliente := ""
Default cLoja		 := ""
Default cCaso		 := ""

	nAchou := aScanX( aArray, {|x| x[CLIENTE] == cCliente .AND. x[LOJA] == cLoja .AND. x[CASO] == cCaso} )
	
	If nAchou > 0
		cRet := aArray[nAchou][COD]
	EndIf

Return cRet

METHOD TelaTree() Class TJurTSFiltro
Local oDlg, oPnlTree, oPnlBtn, oCliente, oLoja, oCaso, oBtnTree, oBtnSair
Local lSalvou   := .T.
Local cMVJCASO1 := SuperGetMV('MV_JCASO1',, '1')

Private cCliente := ""
Private cLoja 	 := ""

	oDlg := MSDialog():New(0,0,60,350,STR0010,,,,,CLR_BLACK,CLR_WHITE,,,.T.) // "Adicionar Filtro de Cliente/Loja/Caso"
	oDlg:lEscClose := .F.
	
	oPnlTree := tPanel():New(0,0,'',oDlg,,,,,, 0,0, .T., .T.)
	oPnlBtn  := tPanel():New(0,0,'',oDlg,,,,,,72,0, .T., .T.)
	
	oPnlTree:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlBtn:Align  := CONTROL_ALIGN_RIGHT
	
	oCliente := TJurPnlCampo():New(1,1,40,20,oPnlTree,"Cliente", 'A1_COD',{|| },{|| },,,,'SA1') //"Cliente"
	oCliente:oCampo:bValid := {|| Vazio(oCliente:Valor) .Or. ExistCpo('SA1',oCliente:Valor) }
	oCliente:oCampo:bChange := {|| cCliente := oCliente:Valor}

	oLoja := TJurPnlCampo():New(1,43,15,20,oPnlTree,"Loja",'NVE_LCLIEN',{|| },{|| },,,,) // "Loja"
	oLoja:oCampo:bValid  := {|| (( Vazio(oCliente:Valor) .AND. Vazio(oLoja:Valor) ) .Or. ExistCpo('SA1', oCliente:Valor+oLoja:Valor) ), ;
								 Eval(oLoja:oCampo:bChange)}
	oLoja:oCampo:bChange := {|| cCliente := oCliente:Valor, cLoja := oLoja:Valor}

	oCaso := TJurPnlCampo():New(1,60,40,20,oPnlTree,"Caso",'NVE_NUMCAS',{|| },{|| },,,,'NVETS') // "Caso"
	oCaso:oCampo:bValid := {|| Vazio(oCaso:Valor) .Or. ValidCaso(oCliente, oLoja, oCaso)}
	oCaso:oCampo:bWhen  := {|| oCaso:Refresh(), !Empty(oCliente:Valor+oLoja:Valor) .Or. cMVJCASO1 == '2' }

	@ 5, 4 Button oBtnTree Prompt STR0006 Size 30, 18 Of oPnlBtn Pixel // "Adicionar"
	oBtnTree:cToolTip := STR0006
	oBtnTree:bAction  := {|| IIF(::AddTree(oCliente:Valor, oLoja:Valor, oCaso:Valor), ( Self:Atualizar(), oDlg:End() ) , ;
								 ApMsgInfo( STR0012 ) ) } // "Filtro já existe."

	@ 5, 37 Button oBtnSair Prompt "Sair" Size 30, 18 Of oPnlBtn Pixel // "Sair"
	oBtnSair:cToolTip := "Sair"
	oBtnSair:bAction  := {|| oDlg:End() }

	oDlg:Activate(,,,.T.,{|| lSalvou},,)

Return Nil

Static Function ValidCaso(oCliente, oLoja, oCaso)
Local lRet := .T.

	If SuperGetMV('MV_JCASO1',, '1') == '1'

	  lRet := Vazio(oCliente:Valor+oLoja:Valor+oCaso:Valor) .Or. ExistCpo('NVE',oCliente:Valor+oLoja:Valor+oCaso:Valor,1)

	Else

	  lRet := Vazio(oCaso:Valor) .Or. ExistCPo('NVE', oCaso:Valor, 3)
	  If lRet
	  	oCliente:Valor := POSICIONE("NVE",3,XFILIAL("NVE")+oCaso:Valor, "NVE_CCLIEN")
	  	oLoja:Valor    := POSICIONE("NVE",3,XFILIAL("NVE")+oCaso:Valor, "NVE_LCLIEN")
	  	oCliente:Refresh()
	  	oLoja:Refresh()
	  EndIF

	Endif
	  
	if !lRet
	  Alert("Caso inválido") // "Caso inválido"
	Endif

Return lRet

//	Função utilizada na consulta padrão NVETS.
Function JANVETS()
Local cRet := "@#@#"

	If !(Empty(cCliente) .And. Empty(cLoja))
		cRet := "@#NVE->NVE_CCLIEN == '"+cCliente+"' .AND. NVE->NVE_SITUAC == '1' .AND. NVE->NVE_LCLIEN == '"+cLoja+"'@#"
	Else
		cRet := "@#NVE->NVE_SITUAC == '1'@#"
	EndIf

Return cRet

METHOD AddTree(cCliente, cLoja, cCaso) Class TJurTSFiltro
Local lRet := .F.
Local lExiste

Default cCliente := ""
Default cLoja		 := ""
Default cCaso		 := ""

	CURSORWAIT()
	lExiste := aScanX( ::aTree, {|x| x[CLIENTE] == cCliente .AND. x[LOJA] == cLoja .AND. x[CASO] == cCaso .And. !x[DELETADO] } ) > 0

	If !lExiste

		::lWhere := .F.
		Do Case
			Case !Empty(cCliente) .And. Empty(cLoja) .And. Empty(cCaso)
				::SavePrefInd(::cUser, CLIENTES, cCliente, .T.)

			Case !Empty(cCliente) .And. !Empty(cLoja) .And. Empty(cCaso)
				::AddTree(cCliente, "", "")
				::SavePrefInd(::cUser, CLILOJA, cCliente+"/"+cLoja, .T.)

			Case !Empty(cCliente) .And. !Empty(cLoja) .And. !Empty(cCaso)
				::AddTree(cCliente, "", "")
				::AddTree(cCliente, cLoja, "")
				::SavePrefInd(::cUser, CLICASOS, cCliente+"/"+cLoja+"/"+cCaso, .T.)

		End Case

		//ApMsgInfo( "Adicionado.", "Cliente / Loja / Caso" ) // "Adicionado." e "Cliente / Loja / Caso"

		::aTree := ::AtuTree()

		lRet := .T.
	EndIF
	CURSORARROW()

Return lRet

METHOD DelItemTree() Class TJurTSFiltro
Local nCargo := Val(::oTSTree:GetCargo())
Local nI

	If !nCargo == 1 .And. MsgYesNo(STR0008) // "Confirma a execução?"

		CURSORWAIT()
		::DelPrefInd(::cUser, ::aTree[nCargo][TIPOPREF], ::aTree[nCargo][VALORPREF])
		::aTree[nCargo][DELETADO] := .T.
		::oTSTree:DelItem()

		IF Empty(::aTree[nCargo][LOJA])
			For nI := 1 to LEN(::aTree)

				If ::aTree[nI][CLIENTE] == ::aTree[nCargo][CLIENTE] .And. !::aTree[nI][DELETADO] 
					::DelPrefInd(::cUser, ::aTree[nI][TIPOPREF], ::aTree[nI][VALORPREF])
					::aTree[nI][DELETADO] := .T.
				EndIF

			Next
		EndIF

		IF !Empty(::aTree[nCargo][LOJA]) .And. Empty(::aTree[nCargo][CASO])
			For nI := 1 to LEN(::aTree)

				If ::aTree[nI][CLIENTE] == ::aTree[nCargo][CLIENTE] .And. ::aTree[nI][LOJA] == ::aTree[nCargo][LOJA] .And. !::aTree[nI][DELETADO]
					::DelPrefInd(::cUser, ::aTree[nI][TIPOPREF], ::aTree[nI][VALORPREF])
					::aTree[nI][DELETADO] := .T.
				EndIF

			Next			
		EndIF

	  Self:Atualizar()
		CURSORARROW()
	EndIf

Return NIL

METHOD MontaWhere() Class TJurTSFiltro
Local lRet := .T.

	::cWhere := "   AND NUE.NUE_CPART1      = '" + ::cUser + "' " + CRLF
	If ::aTree[TODOS][ATIVO]
		::cWhere += WhereAtivo(::aTree)
	Else
		::cWhere += WhereInativo(::aTree)
	EndIf
	::cWhere += ::GetWhereAtiv()
	::cWhere += ::GetWhereEstado()

Return lRet

Static Function WhereAtivo(aTree)
Local cWhere   := "   AND ( 1=1 " + CRLF
Local nI, nQtd := LEN(aTree)

	For nI := 1 to nQtd

		If !aTree[nI][DELETADO]

			If aTree[nI][ATIVO]
				If PaiSitua(aTree, nI, .F.)
					cWhere += Where(aTree[nI], "   OR ", "=")
				EndIF
			Else
				cWhere += Where(aTree[nI], "   AND ", "<>")
			EndIf

		EndIF
	Next

	cWhere += "   )" + CRLF

Return cWhere

Static Function WhereInativo(aTree)
Local cWhere   := "   AND (( 1=2 " + CRLF
Local nI, nQtd := LEN(aTree), cAnd := ""

	For nI := 1 to nQtd

		If !aTree[nI][DELETADO]

			If aTree[nI][ATIVO]
				If PaiSitua(aTree, nI, .F.) .And. !Empty(aTree[nI][CASO])
					cAnd += Where(aTree[nI], "   OR ", "=")
				Else
					cWhere += Where(aTree[nI], "   OR ", "=")
				EndIF
			Else
				If PaiSitua(aTree, nI, .T.)
					cAnd += Where(aTree[nI], "   AND ", "<>")
				EndIF
			EndIf

		EndIF
	Next

	cWhere += "   )" + CRLF
	cWhere += cAnd + ")"

Return cWhere

Static Function PaiSitua(aTree, nPos, lAtivo)
Local lRet := .F.

  Do Case
		Case !Empty(aTree[nPos][LOJA]) .And. Empty(aTree[nPos][CASO])
			lRet := aScanX( aTree, {|x| x[CLIENTE] == aTree[nPos][CLIENTE] .And. Empty(x[LOJA]) .And. Empty(x[CASO]) .And. ;
														 x[ATIVO] == lAtivo } ) > 0
		Case !Empty(aTree[nPos][LOJA]) .And. !Empty(aTree[nPos][CASO])
			lRet := aScanX( aTree, {|x| x[CLIENTE] == aTree[nPos][CLIENTE] .And. x[LOJA] == aTree[nPos][LOJA] .And. Empty(x[CASO]) .And. ;
														 x[ATIVO] == lAtivo } ) > 0
	End Case

Return lRet

Static Function Where(aTree, cCond, cCompara)
Local cWhere := ""

	Do Case
	Case !Empty(aTree[CLIENTE]) .And. Empty(aTree[LOJA]) .And. Empty(aTree[CASO])
		cWhere += cCond+"NUE.NUE_CCLIEN "+cCompara+" '" + AllTrim(aTree[VALORPREF]) + "'" + CRLF
	Case !Empty(aTree[CLIENTE]) .And. !Empty(aTree[LOJA]) .And. Empty(aTree[CASO])
		cWhere += cCond+"NUE.NUE_CCLIEN+'/'+NUE.NUE_CLOJA "+cCompara+" '" + AllTrim(aTree[VALORPREF]) + "'" + CRLF
	Case !Empty(aTree[CLIENTE]) .And. !Empty(aTree[LOJA]) .And. !Empty(aTree[CASO])
		cWhere += cCond+"NUE.NUE_CCLIEN+'/'+NUE.NUE_CLOJA+'/'+NUE.NUE_CCASO "+cCompara+" '" + AllTrim(aTree[VALORPREF]) + "'" + CRLF
	End Case

Return cWhere

METHOD GetWhere() Class TJurTSFiltro

	If !::lWhere
		::lWhere := ::MontaWhere()
		//::cWhere := ::MostraSQL(::cWhere) // Função para mostrar o Where feito
	EndIF

Return ::cWhere
           
METHOD MostraSQL(cSQL, cTitulo) Class TJurTSFiltro
Local oGet, oDlg := ''
Local oPnlSQL, oPnlBtn, oBtnPesq

Default cTitulo := "SQL"

	Define MsDialog oDlg Title cTitulo From 0, 0 To 320, 840 Pixel
	oPnlSQL := tPanel():New(0,0,'',oDlg,,,,,,097,70)
	oPnlBtn := tPanel():New(0,0,'',oDlg,,,,,,10,20)
	oPnlSQL:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlBtn:Align := CONTROL_ALIGN_BOTTOM
	
	@ 001, 001 Get oGet Var cSQL Memo Size 097, 070 Pixel Of oPnlSQL
	oGet:Align := CONTROL_ALIGN_ALLCLIENT
	
	Define SButton From 005, 200 Type 1 Enable Of oPnlBtn Action oDlg:End()
	
	Activate MsDialog oDlg Center

Return cSQL

Static Function GetAtivades()
Local aRet := {}
Local cQuery, nI

  cQuery := " SELECT NRC_COD, NRC_DESC "+ CRLF
  cQuery += "   FROM "+RetSqlName("NRC")+" NRC "+ CRLF
  cQuery += "  WHERE NRC.NRC_FILIAL = '"+xFilial("NRC")+"' "+ CRLF
  cQuery += "    AND NRC.D_E_L_E_T_ = ' ' "+ CRLF
  cQuery += "    AND NRC.NRC_ATIVO  = '1' "

	aSql := JurSQL(cQuery, {"NRC_COD", "NRC_DESC"})
	If !Empty(aSql)
		For nI := 1 to LEN(aSql)
	 	  aAdd(aRet, { , aSql[nI][1], aSql[nI][2] } )
	 	Next
	EndIf

Return aRet

METHOD GetWhereAtiv() Class TJurTSFiltro
Local cRet := "", cIN := "''"
Local nI, nQtd := LEN(::aChkAtiv)
	
	If nQtd > 0
	
		cRet := "   AND NUE_CATIVI IN ("
		For nI := 1 to nQtd
	
			IF ::aChkAtiv[nI][1]:lCheckJur
				IF Empty(cIN)
					cIN += "'" + ::aChkAtiv[nI][2] + "'"
				Else
					cIN += ", '" + ::aChkAtiv[nI][2] + "'"
				EndIF
			EndIF
	
		Next
		cRet += cIN + ")"

	EndIf

Return cRet

METHOD GetWhereEstado() Class TJurTSFiltro
Local cRet := " AND ( "

	cRet += "   NUE_SITUAC IN ('' "
	If ::aChkEstado[LANCADO]:lCheckJur
		cRet += ", '1'"
	EndIF
	If ::aChkEstado[FATURADO]:lCheckJur
		cRet += ", '2'"
	EndIF
	cRet += ")" + CRLF

	If !::aChkEstado[WO]:lCheckJur // Filtra somente se não estiver marcado
		cRet += "   AND NOT EXISTS ( SELECT NW0_CTS " + CRLF
		cRet += "     			       FROM " + RetSqlName('NW0') + " NW0 " + CRLF
		cRet += "     			      WHERE NW0.NW0_FILIAL = '" + xFilial( 'NW0' ) + "' " + CRLF
		cRet += "       			    AND NW0.D_E_L_E_T_ = ' ' " + CRLF
		cRet += "       			    AND NW0.NW0_CANC   = '2' " + CRLF
		cRet += "       			    AND NW0.NW0_SITUAC = '3' " + CRLF
		cRet += "       			    AND NW0.NW0_CTS    = NUE_COD ) " + CRLF
	EndIF
	
	IF !::aChkEstado[REVISADO]:lCheckJur // Filtra somente se não estiver marcado
		cRet += "   AND NUE_REVISA = '2' " + CRLF
	EndIf
	cRet += " ) " + CRLF

Return cRet

METHOD Atualizar() Class TJurTSFiltro

	CURSORWAIT()
	::lWhere := .F.
	::AtuEstados()
	Eval(::bAtuTelas)
	CURSORARROW()

Return ::lWhere

METHOD MudaPart() Class TJurTSFiltro

	CURSORWAIT()
	::oTSListP:SetDisable()
	::cUser := oTSFiltro:GetCodPart()
	::Atualizar()
	::oTSListP:aItems := GetPartsNome(::aParts, ::nPartSel := ::oTSListP:nAt)
	::oTSListP:SetEnable()
	CURSORARROW()

Return Nil

METHOD AtuPartPerms() Class TJurTSFiltro
Local aSql
Local cSQL := ""

	cSQL += " SELECT NTM.NTM_COD, NTM.NTM_VISAOH, NTM.NTM_PERMIS " + CRLF
	cSQL += " 	  FROM " + RetSqlName('NTM') + " NTM " + CRLF
	cSQL += " 	 WHERE NTM.D_E_L_E_T_ = ' ' " + CRLF
	cSQL += " 	   AND NTM.NTM_FILIAL = '" + xFilial( 'NTM' ) + "' " + CRLF
	cSQL += " 	   AND NTM.NTM_COD = (SELECT NTL.NTL_CGRUPO " + CRLF
	cSQL += " 						    FROM " + RetSqlName('NTL') + " NTL " + CRLF
	cSQL += " 						   WHERE NTL.D_E_L_E_T_ = ' ' " + CRLF
	cSQL += " 							 AND NTL.NTL_FILIAL = '" + xFilial( 'NTL' ) + "' " + CRLF
	cSQL += " 							 AND NTL.NTL_CPART = '"+Self:cUser+"') " + CRLF
	aSql := JURSQL(cSQl, {"NTM_COD", "NTM_VISAOH", "NTM_PERMIS"})
	
	Self:cCodGrupo  := IIF(Empty(aSql), "", aSql[1][1] )
	Self:cVisaoH    := IIF(Empty(aSql), "1", aSql[1][2] )
	Self:cPermissao := IIF(Empty(aSql), "1", aSql[1][3] )

Return Nil

// Adicionar participantes
METHOD TelaParts() Class TJurTSFiltro
Local oDlg     	:=  Nil
Local oinf		:=  Nil
Local cInf		:=  CriaVar( "RD0_CODIGO", .F. )
Local oButton   :=  Nil
Local oCombo    :=  Nil
Local aItems    :=  {STR0013, AVSX3("RD0_SIGLA")[5], AVSX3("RD0_CODIGO")[5], AVSX3("RD0_NOME")[5]} // Marcar
Local cCombo    :=  aItems[2]
Local aBusca    :=  {}
Local aBrowse	:=  {}
Local oOK       := LoadBitmap(GetResources(),"lbok")
Local oNO       := LoadBitmap(GetResources(),"lbno")
Local oBrowse, oBtnSair

	Processa({|| aBusca := GDados(::cCodGrupo, AtoC(::GetPartsRelac()), ::cVisaoH) },STR0014,STR0015) // 'Aguarde...' e 'Carregando participantes...'

	aBrowse := aCLone(aBusca)
	DEFINE MSDIALOG oDlg FROM 0,0 To 360,560 TITLE STR0016 PIXEL // "Pesquisa de Tabelas"
	
		oCombo:= tComboBox():New(1,1,{|u|if(PCount()>0,cCombo:=u,cCombo)}, aItems,100,20,oDlg,,,,,,.T.,,,,,,,,,'cCombo')
	 
		@ 001,102 MSGET oInf Var cInf SIZE 0100,009 OF oDlg PIXEL
	    
	    oButton:=tButton():New(1,203,STR0017,oDlg,{|| Processa({|| busca(oBrowse,aBusca,oCombo:nAt,cInf) },STR0014,STR0018) },25,11,,,,.T.) // "Buscar" e "Aguarde..." e "Iniciando busca..."
	
	    oBrowse := TCBrowse():New( 13 , 1, 280, 150,,aItems,{30,100},oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
	    oBrowse:SetArray(aBrowse)
	    oBrowse:bLine := {||{ IIF(aBrowse[oBrowse:nAt,01], oOK, oNO), aBrowse[oBrowse:nAt,02], aBrowse[oBrowse:nAt,03], aBrowse[oBrowse:nAt,04] } }
	    oBrowse:bHeaderClick := {|| MrkUnk( oBrowse, aBrowse, 1, .T. ) }
	    oBrowse:bLDblClick   := {|| MrkUnk( oBrowse, aBrowse, 1, .F. ) }
	                              
		DEFINE SBUTTON FROM 165,02 TYPE 1 ACTION (::AddParts(GetMarkPart(oBrowse:aArray)) ,oDlg:End()) ENABLE OF oDlg
		DEFINE SBUTTON FROM 165,30 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

	ACTIVATE MSDIALOG oDlg CENTERED

Return Nil

Static Function GDados(cCodGrp, cPartsRelac, cVisaoH)
Local aCols  := {}
Local nCount := 0
Local nQtd   := 0
Local aParts := FiltraPart(cCodGrp, cPartsRelac, cVisaoH)
Local aArea  := GetArea()
Local nI

	RD0->(dbSetOrder(1))
	RD0->(dbGoTop())

	nQtd := LEN(aParts)
	ProcRegua(nQtd)
	For nI := 1 to nQtd
		IncProc(STR0019+StrZero(nCount,6) + STR0020 + StrZero(nQtd,6)+"." ) // "Carregando registro " e " de "
		If RD0->(dbSeek(xFilial("RD0") + aParts[nI] ) ) .And. RD0->RD0_TPJUR == "1"
			aADD( aCols , { .F., RD0->RD0_SIGLA, RD0->RD0_CODIGO, RD0->RD0_NOME} )
		EndIF
		nCount++
	Next
    If Empty(aCols)
		Aadd(aCols,{.F.,'', '',''})
    EndIf
	RestArea(aArea)

Return aCols

Static Function Busca(oBrowse,aDados,nSelec,cInfPesq)
Local aMonta := {}
Local nI     := 1
Local cPesq  := Upper(LimpaCpo(cInfPesq))
Local oOK    := LoadBitmap(GetResources(),"lbok")
Local oNO    := LoadBitmap(GetResources(),"lbno")
Local nQtd   := LEN(aDados)

Default nSelec := 2

	If !Empty(cPesq)

		ProcRegua( nQtd )
		For nI := 1 to nQtd
		    IncProc(STR0021+StrZero(nI,6)+STR0020+StrZero(nQtd,6)+"."  ) // "Procurando no registro " e " de "
			If cPesq $ Upper(LimpaCpo(aDados[nI][nSelec]))
				Aadd(aMonta,aDados[nI])
			EndIf
		Next
     	If Empty(aMonta)    
			Aadd(aMonta,{.F.,'',''})
	    EndIf

		oBrowse:SetArray(aMonta)
		oBrowse:bLine 		 := {||{ IIF(aMonta[oBrowse:nAt,01], oOK, oNO), aMonta[oBrowse:nAt,02], aMonta[oBrowse:nAt,03] } }
	    oBrowse:bHeaderClick := {|| MrkUnk( oBrowse, aMonta, 1, .T. ) }
	    oBrowse:bLDblClick   := {|| MrkUnk( oBrowse, aMonta, 1, .F. ) }
		oBrowse:Refresh()
	Else
		oBrowse:SetArray(aDados)
		oBrowse:bLine 		 := {||{ IIF(aDados[oBrowse:nAt,01], oOK, oNO), aDados[oBrowse:nAt,02], aDados[oBrowse:nAt,03] } }
	    oBrowse:bHeaderClick := {|| MrkUnk( oBrowse, aDados, 1, .T. ) }
	    oBrowse:bLDblClick   := {|| MrkUnk( oBrowse, aDados, 1, .F. ) }
		oBrowse:Refresh()
	EndIf

Return Nil

Static Function LimpaCpo( cCpoLmp )
Local cAcentos  := "çÇ€‡áéíóúÁÉÍÓÚâêîôûÂÊÎÔÛàéíóúÁÉÍÓÚäëïöüÄËÏÖÜãõÃÕŽÀÅ…† „¦åÈˆ‚èÌ¡ÒÖ“”•¢§ðÙ£ùÑñ%$þ÷Ý°ºª¬"
Local cAcSubst  := "cCCcaeiouAEIOUaeiouAEIOUaeiouAEIOUaeiouAEIOUaoAOAAAAaaaaaaEEeeeIiiOOooooooUuuuNnPScoiooaq"
Local cCaraPont := "/\.,;:!@#$%&*()-+='[]{}~<>|?¨`"
Local nI        := 0
Local nPos      := 0

	cCpoLmp := AllTrim( cCpoLmp )
	
	// Troca Acentos
	For nI := 1 To LEN( cCpoLmp )
		If ( nPos := At( SubStr( cCpoLmp, nI, 1 ), cAcentos ) ) > 0
			cCpoLmp := SubStr( cCpoLmp, 1, nI - 1 ) + SubStr( cAcSubst, nPos, 1 ) +  SubStr( cCpoLmp, nI + 1 )
		EndIf
	Next
	
	// Tira Caracteres de pontuacao
	For nI := 1 To LEN( cCpoLmp )
		If ( nPos := At( SubStr( cCpoLmp, nI, 1 ), cCaraPont ) ) > 0
			cCpoLmp := SubStr( cCpoLmp, 1, nI - 1 ) + '#' + SubStr( cCpoLmp, nI + 1 )
		EndIf
	Next

Return cCpoLmp

Static Function MrkUnk( oFoco, aBase, nCol, lAll )

Default lAll 	:= .F.
Default nCol	:= 1
Default aBase	:= {}

	if Valtype( oFoco ) == "O"
		aeval( aBase, { | _x | _x[ nCol ] := ! _x[ nCol ] }, if( lAll, 1, oFoco:nAt ), if( lAll, LEN( aBase ), 1 ) )
		oFoco:Refresh()
	endif

Return NIL

Static Function FiltraPart(cCodGrp, cPartsRelac, cVisaoH)
Local cQuery  := ""
Local aSQL    := {}
Local aRet    := {}
Local nI

	cQuery := "	SELECT NTM.NTM_COD, NTM.NTM_CGPAI " + CRLF
  	cQuery += "	  FROM " + RetSqlName("NTM") + " NTM " + CRLF
	cQuery += "  WHERE NTM.NTM_FILIAL = '" + xFilial( 'NTL' ) + "' " + CRLF
  	cQuery += "	   AND NTM.D_E_L_E_T_ = ' ' "
	aSQL := JURSQL(cQuery, {"NTM_COD", "NTM_CGPAI"})

	If !Empty(aSQL)
		
		cQuery := "	SELECT NTL.NTL_CPART " + CRLF
	  	cQuery += "	  FROM " + RetSqlName('NTL') + " NTL " + CRLF
	  	cQuery += "	 WHERE NTL.NTL_FILIAL = '" + xFilial( 'NTL' ) + "' " + CRLF
	  	cQuery += "	   AND NTL.D_E_L_E_T_ = ' ' " + CRLF
	  	IF cVisaoH == "1"
	  		cQuery += "	   AND 1 = 2 " + CRLF
	  	Else
	  		cQuery += "	   AND NTL.NTL_CGRUPO    IN ('', " + GetRelaGrupos(aSQL, cCodGrp) + ")" + CRLF
	  		cQuery += "	   AND NTL.NTL_CPART NOT IN ('', " + cPartsRelac + ")"
	  	EndIf
		aSQL   := JURSQL(cQuery, {"NTL_CPART"})
		For nI := 1 to Len(aSql)
			aAdd( aRet, aSql[nI][1] )
		Next
	EndIF

Return aRet

Static Function GetRelaGrupos(aTDCods, cCod)
Local cRet := "'"+cCod+"'"
Local nTd

	For nTd := 1 to LEN(aTDCods)
		If aTDCods[nTd][2] == cCod
			cRet += ", "+GetRelaGrupos(aTDCods, aTDCods[nTd][1])
		EndIf
	Next

Return cRet

Static Function GetMarkPart(aArray)
Local aRet := {}
Local nQtd := LEN(aArray)
Local nI

	For nI := 1 to nQtd
		If aArray[nI][1]
			aAdd(aRet, aArray[nI][2])
		EndIF
	Next

Return (aRet)

METHOD AtuEstados() Class TJurTSFiltro

	If ::cVisaoH == "1" .Or. ::cVisaoH == "2" 
		::aChkEstado[LANCADO]:lCheckJur  := .T.// VALIDAR SE SERÁ FEITO O FILTRO COM TODOS OS TS, MESMO SE ELES NAO FOREM MOSTRADOS EM TELA!!!!!
		::aChkEstado[WO]:lCheckJur 		 := .T.
		::aChkEstado[REVISADO]:lCheckJur := .T.
		::aChkEstado[FATURADO]:lCheckJur := .T.
		::aChkEstado[LANCADO]:SetDisable()
		::aChkEstado[WO]:SetDisable()
		::aChkEstado[REVISADO]:SetDisable()
		::aChkEstado[FATURADO]:SetDisable()
	Else
		::aChkEstado[LANCADO]:SetEnable()
		::aChkEstado[WO]:SetEnable()
		::aChkEstado[REVISADO]:SetEnable()
		::aChkEstado[FATURADO]:SetEnable()
	EndIF

Return Nil

METHOD PropioUser() Class TJurTSFiltro
Return Self:cUser == Self:cUserLogado

METHOD GetVisao() Class TJurTSFiltro
Return ::cVisaoH

METHOD GetPermissao() Class TJurTSFiltro
Return ::cPermissao