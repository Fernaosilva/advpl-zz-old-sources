#INCLUDE 'JURA206.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA206
Associacao de Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA206()
Private oBrw206

oBrw206 := FWMarkBrowse():New()
oBrw206:SetDescription( STR0001 ) //"Cancelamento de Documento Fiscal"
oBrw206:SetAlias( 'NXA' )
oBrw206:SetMenuDef( 'JURA206' )
oBrw206:SetFilterDefault( "NXA_FILIAL == '" + xFilial( 'NXA' ) + "' .AND. NXA_NFGER == '1' .AND. NXA_TIPO == 'FT' .AND. NXA_SITUAC = '1' " )
oBrw206:SetFieldMark( 'NXA_OK' )
oBrw206:SetAllMark( {|| JA206All(oBrw206)} )
JurSetLeg( oBrw206, 'NXA' )
JurSetBSize( oBrw206 )
oBrw206:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "VIEWDEF.JURA204"     , 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0009, "J206VerNF()"         , 0, 2, 0, NIL } ) //"Ver Doc. Fiscal"
aAdd( aRotina, { STR0003, "JA206PROC( oBrw206 )", 0, 6, 0, NIL } ) //"Cancelar"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} JA206PROC
Confirma os cancelamentos dos Documentos Fiscais

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA206PROC( oBrw206 )
Local aCbAction    := {STR0019,STR0020,STR0021,STR0022} //"Selecione uma opção"###"Remover vínculos"###"Perguntar antes de remover"###"Não remover"
Local cMarca       := oBrw206:Mark()
Local lRet         := .F.
Local lYes         := .F.
Local lNo          := .F.
Local nCbAction    := 1
Local nTipoMsg     := 0
Local cTmp         := ""
Local cQuery       := ""
Local nCount       := 0
Local oBorderLeft
Local oBorderRight
Local oBorderTop
Local oBtNo
Local oBtYes
Local oCbAction
Local oGpAction
Local oPnlAction
Local oPnlButtons
Local oSDetail
Local oSPerg

Static oDlgPerg

cTmp  := GetNextAlias()

cQuery := " SELECT COUNT(*) as NXA_QTDREC" + CRLF
cQuery += " FROM " + RetSqlName( "NXA" ) + CRLF
cQuery += " WHERE NXA_FILIAL = '" + xFilial( "NXA" ) + "'" + CRLF
cQuery += "   AND NXA_NFGER  = '1'" + CRLF
cQuery += "   AND NXA_TIPO   = 'FT'" + CRLF
cQuery += "   AND NXA_OK     = '" + cMarca + "'" + CRLF
cQuery += "   AND D_E_L_E_T_ = ' '" + CRLF

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

If !(cTmp)->(Eof())
	nCount := (cTmp)->NXA_QTDREC
EndIf

(cTmp)->(DbCloseArea())

If nCount == 0
	MsgAlert(STR0043) //"Selecione pelos menos uma Fatura para cancelamento do Doc. Fiscal"
	
Else

	While .T.

		//STYLE DS_MODALFRAME -> Omite o botao fechar (X) na barra de titulo da janela
		DEFINE MSDIALOG oDlgPerg TITLE STR0023 FROM 000, 000 TO 200, 350 COLORS 0, 16777215 PIXEL STYLE DS_MODALFRAME //"Cancelamento de Documentos Fiscais"

		@ 080, 000 MSPANEL oPnlButtons SIZE 175, 020 OF oDlgPerg COLORS 0, 16777215
		@ 003, 091 BUTTON oBtYes PROMPT STR0024 SIZE 037, 012 OF oPnlButtons ACTION (lYes := .T., oDlgPerg:End()) PIXEL //"Sim"
		@ 003, 134 BUTTON oBtNo  PROMPT STR0025 SIZE 037, 012 OF oPnlButtons ACTION (lNo  := .T., oDlgPerg:End()) PIXEL //"Não"
		@ 000, 000 MSPANEL oBorderTop   SIZE 175, 002 OF oDlgPerg COLORS 0, 16777215
		@ 002, 000 MSPANEL oBorderLeft  SIZE 002, 077 OF oDlgPerg COLORS 0, 16777215
		@ 002, 002 MSPANEL oPnlAction   SIZE 172, 077 OF oDlgPerg COLORS 0, 16777215
		@ 000, 170 MSPANEL oBorderRight SIZE 002, 077 OF oDlgPerg COLORS 0, 16777215
		@ 000, 000 GROUP oGpAction TO 077, 170 PROMPT STR0026 OF oPnlAction COLOR 0, 16777215 PIXEL //"Selecione uma ação"
		@ 020, 007 MSCOMBOBOX oCbAction VAR nCbAction ITEMS aCbAction SIZE 150, 010 OF oPnlAction COLORS 0, 16777215 ON CHANGE J206ChgSay(aScan(aCbAction,nCbAction),@oSDetail) PIXEL
		@ 010, 007 SAY oSPerg PROMPT STR0027 SIZE 150, 007 OF oPnlAction COLORS 0, 16777215 PIXEL //"Ao encontrar referências incorretas a Documentos Fiscais:"
		@ 035, 007 SAY oSDetail PROMPT "" SIZE 150, 035 OF oPnlAction COLORS 0, 16777215 PIXEL

		// Don't change the Align Order 
		oPnlButtons:Align  := CONTROL_ALIGN_BOTTOM
		oBorderTop:Align   := CONTROL_ALIGN_TOP
		oBorderLeft:Align  := CONTROL_ALIGN_LEFT
		oPnlAction:Align   := CONTROL_ALIGN_ALLCLIENT
		oBorderRight:Align := CONTROL_ALIGN_RIGHT
		oGpAction:Align    := CONTROL_ALIGN_ALLCLIENT

		ACTIVATE MSDIALOG oDlgPerg CENTERED 

		//Condicoes de saida da tela
		If (lYes .And. aScan(aCbAction,nCbAction) <= 1)
			MsgAlert(STR0019) //"Selecione uma opção"
			lYes := .F.
		ElseIf !lYes .And. !lNo //Usuario pressionou ESC
			Exit
		ElseIf lNo
			Exit
		ElseIf lYes .And. aScan(aCbAction,nCbAction) > 1
			Exit
		EndIf

	EndDo

	lRet     := lYes .And. !lNo
	nTipoMsg := aScan(aCbAction,nCbAction)

	If lRet
	//If ApMsgYesNo( STR0004 ) //"Confirma o cancelamento dos documentos fiscais ?"
		Processa( { || JA206CANC( oBrw206, nTipoMsg, nCount ) } , STR0005, STR0006, .F. ) //"Aguarde"###"Cancelando Doc. Fiscal..."
	EndIf

EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J206ChgSay
Muda a mensagem de ajuda na tela da JA206PROC

@author Daniel Magalhaes
@since 10/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J206ChgSay(nCbAction,oSay)

Do Case
	Case nCbAction == 1
		oSay:cCaption := ""
	Case nCbAction == 2
		oSay:cCaption := STR0028 //"Removerá os vículos de todas as faturas marcadas (exceto se o Documento Fiscal existir e não seja possível efetuar o cancelamento)"
	Case nCbAction == 3
		oSay:cCaption := STR0029 //"Ao encontrar um vínculo incorreto, será apresentada uma tela com a chave de busca do Documento Fiscal e a opção de remover o vínculo será individual por Fatura"
	Case nCbAction == 4
		oSay:cCaption := STR0030 //"Não efetuará alterações nas Faturas cujos vínculos estão incorretos, um resumo será apresentado ao final do processamento."
	Otherwise
		oSay:cCaption := ""
EndCase

oSay:Refresh()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA206CANC
Processa os cancelamentos dos Documentos Fiscais

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA206CANC( oBrw206, nTipoMsg, nCount )
Local cMarca     := oBrw206:Mark()
Local cMarcaF2   := ""
Local aArea      := GetArea()
Local aAreaNS7   := NS7->( GetArea() )
Local aSF2       := {}
Local aMsgPages  := {}
Local cFilAtu    := cFilAnt
Local cQuery     := ""
Local cTmp       := ""
Local cAux       := ""
Local cMsg       := ""
Local cHist      := ""
Local lErro      := .F.
Local lRet       := .T.
Local lRemLink   := .F.
Local nI         := 0
Local nPos       := 0
Local nValor     := 0

Default nCount   := 0
Default nTipoMsg := 4

cTmp  := GetNextAlias()

cQuery := " SELECT R_E_C_N_O_ NXARECNO" + CRLF
cQuery += " FROM " + RetSqlName( "NXA" ) + CRLF
cQuery += " WHERE NXA_FILIAL = '" + xFilial( "NXA" ) + "'" + CRLF
cQuery += "   AND NXA_NFGER  = '1'" + CRLF
cQuery += "   AND NXA_TIPO   = 'FT'" + CRLF
cQuery += "   AND NXA_OK     = '" + cMarca + "'" + CRLF
cQuery += "   AND D_E_L_E_T_ = ' '" + CRLF
cQuery += " ORDER BY NXA_FILIAL, NXA_COD" + CRLF

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

(cTmp)->( DbGoTop() )

SA1->( dbSetOrder( 1 ) )
NS7->( dbSetOrder( 1 ) )
SF2->( dbSetOrder( 1 ) )

ProcRegua( nCount )

While !(cTmp)->( EOF() )
	
	IncProc()
	
	NXA->( dbGoTo( (cTmp)->( NXARECNO ) ) )
	
	NS7->( dbSeek( xFilial( "NS7" ) + NXA->NXA_CESCR ) )
	
	cFilAnt := NS7->NS7_CFILIA
	
	If SF2->( dbSeek( xFilial( "SF2" ) + NXA->NXA_DOC  + NXA->NXA_SERIE + NXA->NXA_CLIPG + NXA->NXA_LOJPG ) )
		
		SA1->( dbSeek( xFilial( "SA1" ) + NXA->NXA_CLIPG + NXA->NXA_LOJPG ) )
		
		lMsErroAuto := .F.
		
		aRegSD2 := {}
		aRegSE1 := {}
		aRegSE2 := {}
		
		Begin Transaction
		
		If MaCanDelF2( "SF2", SF2->(RecNo()), @aRegSD2, @aRegSE1, @aRegSE2 )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estorna o documento de saida                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//SF2->( MaDelNFS( aRegSD2, aRegSE1, aRegSE2, .F., .F., .T., .F. ) )
			//
			// Variaveris private utilizadas no MATA520
			cMarcaF2 := GetMark(,"SF2","F2_OK")
			l520Auto := .T.
			lSD2520T := (ExistTemplate("MSD2520"))
			lSD2520  := (existblock("MSD2520"))
			lA520EXC := (existblock("A520EXC"))
			cFilter  := ""
			
			RecLock("SF2",.F.)
			SF2->F2_OK := cMarcaF2
			SF2->( MsUnlock() )
			
			cFilter := "@F2_OK = '" + cMarcaF2 + "' "
			SF2->( dbSetFilter( { || &cFilter }, cFilter ) )
			cFilter := ""
			A520Elim("SF2",SF2->(RecNo()),5,cMarcaF2)
			SF2->( dbClearFilter() )
			
			RecLock( "NXA", .F. )
			NXA->NXA_DOC   := ""
			NXA->NXA_SERIE := ""
			NXA->NXA_NFGER := "2"
			NXA->( MsUnlock() )
			
		Else
			
			If __lSX8
				RollBackSX8()
			EndIf
			
			lErro := .T.
			
			MostraErro()
			DisarmTransaction()
			Break
			
		EndIf
		
		End Transaction
		
	Else
		
		If nTipoMsg == 2 //Remover todos
			//Add Msg para Historico
			If Empty(cHist)
				cHist := STR0032 + CRLF + CRLF	//"Resultado da rotina de Cancelamento de Documentos Fiscais"
				cHist += STR0033 + CRLF			//"Os seguintes vínculos estavam incorretos e foram removidos:"
			EndIf

			cAux := Space(2) + STR0035 + NXA->NXA_CESCR  + CRLF			//"Escritório: "
			cAux += Space(2) + STR0036 + NXA->NXA_COD    + CRLF			//"Fatura:     "
			cAux += Space(4) + STR0037                   + CRLF			//"Chave para o Documento Fiscal"
			cAux += Space(4) + STR0038 + NS7->NS7_CFILIA + CRLF			//"Filial:       "
			cAux += Space(4) + STR0039 + NXA->NXA_DOC    + CRLF			//"No. Doc.:     "
			cAux += Space(4) + STR0040 + NXA->NXA_SERIE  + CRLF			//"Série Doc.:   "
			cAux += Space(4) + STR0041 + NXA->NXA_CLIPG  + CRLF			//"Cód. Cliente: "
			cAux += Space(4) + STR0042 + NXA->NXA_LOJPG  + CRLF + CRLF	//"Loja Cliente: "

			If (Len(cHist) + Len(cAux)) > 1048575
				AAdd(aMsgPages,cHist)

				cHist := cAux
			Else
				cHist += cAux
			EndIf
			
			lRemLink := .T.
		ElseIf nTipoMsg == 3 //Perguntar antes
			cMsg := STR0010 + CRLF									// "Documento Fiscal não encontrado."
			cMsg += STR0011 + CRLF + CRLF							// "Verifique se a configuração de filial do escritório está correta, ou se o documento fiscal foi excluído através dos Livros Fiscais."
			cMsg += STR0012 + CRLF									// "Chave de pesquisa utilizada:"
			cMsg += STR0013 + "[" + NS7->NS7_CFILIA + "]" + CRLF	// "Filial (NS7_CFILIA) - "
			cMsg += STR0014 + "[" + xFilial("SF2")  + "]" + CRLF	// "Filial (F2_FILIAL) - "
			cMsg += STR0015 + "[" + NXA->NXA_DOC    + "]" + CRLF	// "No. Doc. (F2_DOC) - "
			cMsg += STR0016 + "[" + NXA->NXA_SERIE  + "]" + CRLF	// "Série Doc. (F2_SERIE) - "
			cMsg += STR0017 + "[" + NXA->NXA_CLIPG  + "]" + CRLF	// "Cód. Cliente (F2_CLIENTE) - "
			cMsg += STR0018 + "[" + NXA->NXA_LOJPG  + "]" + CRLF	// "Loja Cliente (F2_LOJA) - "
		
			JurMsgErro( cMsg )
			lRemLink := ApMsgYesNo(STR0031) //"Deseja remover da Fatura esta referência incorreta ao Documento Fiscal?"
		Else
			//Add Msg para Historico
			If Empty(cHist)
				cHist := STR0032 + CRLF + CRLF	//"Resultado da rotina de Cancelamento de Documentos Fiscais"
				cHist += STR0034 + CRLF			//"As seguintes Faturas possuem vínculos incorretos com os Documentos Fiscais:"
			EndIf

			cAux := Space(2) + STR0035 + NXA->NXA_CESCR  + CRLF			//"Escritório: "
			cAux += Space(2) + STR0036 + NXA->NXA_COD    + CRLF			//"Fatura:     "
			cAux += Space(4) + STR0037                   + CRLF			//"Chave para o Documento Fiscal"
			cAux += Space(4) + STR0038 + NS7->NS7_CFILIA + CRLF			//"Filial:       "
			cAux += Space(4) + STR0039 + NXA->NXA_DOC    + CRLF			//"No. Doc.:     "
			cAux += Space(4) + STR0040 + NXA->NXA_SERIE  + CRLF			//"Série Doc.:   "
			cAux += Space(4) + STR0041 + NXA->NXA_CLIPG  + CRLF			//"Cód. Cliente: "
			cAux += Space(4) + STR0042 + NXA->NXA_LOJPG  + CRLF + CRLF	//"Loja Cliente: "
			
			If (Len(cHist) + Len(cAux)) > 1048575
				AAdd(aMsgPages,cHist)

				cHist := cAux
			Else
				cHist += cAux
			EndIf

			lRemLink := .F.
		EndIf

		If lRemLink
			RecLock( "NXA", .F. )
			NXA->NXA_DOC    := ""
			NXA->NXA_SERIE  := ""
			NXA->NXA_NFGER  := "2"
			NXA->( MsUnlock() )
			
			lRemLink := .F.
		EndIf
		
	EndIf
	
	(cTmp)->( dbSkip() )
	
EndDo

If lErro
	MostraErro()
EndIf

If !Empty(cHist)
	AAdd(aMsgPages,cHist)
	cHist := ""
EndIf

If !Empty(aMsgPages)
	J206MsgDlg(STR0023, aMsgPages) //"Cancelamento de Documentos Fiscais"
EndIf

oBrw206:GoTop()
oBrw206:Refresh( .T. )

cFilAnt := cFilAtu

(cTmp)->( dbCloseArea() )

RestArea( aAreaNS7 )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J206VerNF
Visualiza o Documento Fiscal

@author Daniel Magalhaes
@since 09/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J206VerNF()
Local aArea    := GetArea()
Local aAreaSF2 := SF2->( GetArea() )
Local aAreaSD2 := SD2->( GetArea() )
Local cFatDoc  := AvKey(NXA->NXA_DOC  ,"F2_DOC")
Local cFatSer  := AvKey(NXA->NXA_SERIE,"F2_SERIE")
Local cFatCli  := AvKey(NXA->NXA_CLIPG,"F2_CLIENTE")
Local cFatLoj  := AvKey(NXA->NXA_LOJPG,"F2_LOJA")
Local cFatEsc  := NXA->NXA_CESCR
Local cFatFil  := ""
Local cFilBkp  := cFilAnt
Local cChave   := ""
Local cMsg     := ""
Local lRet     := .F.

//Privates necessarias na MATA920
Private aRotina   := MenuDef()
Private cCalcImpV := GetMV("MV_GERIMPV") 

NS7->( DbSetOrder(1) )
If lRet := NS7->( dbSeek( xFilial( "NS7" ) + cFatEsc ) )
	//Configura a filial do escritorio
	cFatFil := NS7->NS7_CFILIA
	cFilAnt := cFatFil
	
	cChave := xFilial("SF2")
	cChave += cFatDoc
	cChave += cFatSer
	cChave += cFatCli
	cChave += cFatLoj
	
	SF2->( DbSetOrder(1) ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL
	If lRet := SF2->( DbSeek( cChave ) )

		dbSelectArea("SD2")
		SD2->( dbSetOrder(3) ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
		SD2->( dbSeek(xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA) )

		INCLUI := .F.
		A920NfSai("SD2",SD2->(Recno()),2)
	
	EndIf

EndIf

If !lRet

	cMsg := STR0010 + CRLF								// "Documento Fiscal não encontrado."
	cMsg += STR0011 + CRLF + CRLF						// "Verifique se a configuração de filial do escritório está correta, ou se o documento fiscal foi excluído através dos Livros Fiscais."
	cMsg += STR0012 + CRLF								// "Chave de pesquisa utilizada:"
	cMsg += STR0013 + "[" + cFatFil + "]" + CRLF		// "Filial (NS7_CFILIA) - "
	cMsg += STR0014 + "[" + xFilial("SF2") + "]" + CRLF	// "Filial (F2_FILIAL) - "
	cMsg += STR0015 + "[" + cFatDoc + "]" + CRLF		// "No. Doc. (F2_DOC) - "
	cMsg += STR0016 + "[" + cFatSer + "]" + CRLF		// "Série Doc. (F2_SERIE) - "
	cMsg += STR0017 + "[" + cFatCli + "]" + CRLF		// "Cód. Cliente (F2_CLIENTE) - "
	cMsg += STR0018 + "[" + cFatLoj + "]" + CRLF		// "Loja Cliente (F2_LOJA) - "
	
	JurMsgErro(cMsg)
EndIf

//Retorna a Filial Corrente
cFilAnt := cFilBkp

SD2->( RestArea(aAreaSD2) )
SF2->( RestArea(aAreaSF2) )
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J206MsgDlg
Dialogo para exibicao do historico do processamento

@author Daniel Magalhaes
@since 10/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J206MsgDlg(cTitulo, aMsgPages)

Local oDlgResumo
Local oFont1
Local nInd
Local nYnd
Local cMensagem		:= ""
Local cMsgAux		:= ""
Local cMsgDisplay	:= ""
Local cNoPage		:= ""
Local cLastPage		:= ""
Local nContPedido	:= 0
Local nPage			:= 1
Local nLastPage		:= 0

nPage		:= 1
cMsgDisplay := aMsgPages[nPage]
nLastPage	:= Len(aMsgPages)
cLastPage	:= AllTrim(Str(nLastPage))
cNoPage		:= PadL( AllTrim(Str(nPage)), Len(cLastPage) )

Define MsDialog oDlgResumo Title cTitulo From 7,2 To 26,78 Of oMainWnd

Define FONT oFont1 NAME "Courier New" Bold Size 0,14

oDlgResumo:SetFont(oFont1)

@ 06.5,03 Get cMsgDisplay MEMO HSCROLL READONLY SIZE 295,120 OF oDlgResumo Pixel

Define SButton From 130,140 Type 1 Action (oDlgResumo:End()) Enable Of oDlgResumo Pixel

@ 130,260 Get cNoPage Picture "@9" SIZE 15,10 ON CHANGE (nPage:=J206VldPag(cNoPage,nLastPage),J206RfrshMsg(@cMsgDisplay,@cNoPage,aMsgPages[nPage],nPage)) WHEN {|| nLastPage > 1} OF oDlgResumo Pixel
@ 132,274 Say "/"+cLastPage OF oDlgResumo Pixel

@ 130,175 BUTTON "<<" SIZE 40 ,11 ACTION (nPage-=1,J206RfrshMsg(@cMsgDisplay,@cNoPage,aMsgPages[nPage],nPage) ) WHEN {|| nPage > 1 } OF oDlgResumo PIXEL
@ 130,215 BUTTON ">>" SIZE 40 ,11 ACTION (nPage+=1,J206RfrshMsg(@cMsgDisplay,@cNoPage,aMsgPages[nPage],nPage) ) WHEN {|| nPage < nLastPage } OF oDlgResumo PIXEL

Activate MSdialog oDlgResumo Centered
oFont1:End()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J206MsgDlg
Funcao para atualizar o conteudo campo Memo conforme a pagina
selecionada

@author Daniel Magalhaes
@since 10/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J206RfrshMsg(cCpoMemo,cCpoPage,cNewMsg,nNewPage)

cCpoMemo := ""
cCpoMemo := cNewMsg

cCpoPage := ""
cCpoPage := AllTrim(Str(nNewPage))

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J206VldPag
Funcao para validar a pagina recebida por digitacao direta no campo

@author Daniel Magalhaes
@since 10/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J206VldPag(cNoPage,nLastPage)
Local nNewPage		:= 1
Local nPageInput	:= Val(cNoPage)

If nPageInput < 1
	nNewPage:= 1
ElseIf nPageInput > nLastPage
	nNewPage:= nLastPage
Else
	nNewPage:= nPageInput
EndIf

Return nNewPage

//-------------------------------------------------------------------
/*/{Protheus.doc} JA206All
Chamada da rotina que avalia a acao de marcar todos

@author Daniel Magalhaes
@since 19/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA206All(oBrowse)

MsgRun( STR0044, STR0045, {|| J206MarkAll(oBrowse) } ) //"Aguarde... Marcando Registros"###"Marcar Todos"

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J206MarkAll
Funcao para marcar efetivamente os registros ao utilizar o recurso
de marcar todos (duplo clique na header da marcacao)

@author Daniel Magalhaes
@since 19/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J206MarkAll(oBrowse)
Local nCurrRec := oBrowse:At()
Local nLastRec := 0
Local nLoopRec := 0

oBrowse:GoBottom(.T.)
nLastRec := oBrowse:At()
oBrowse:GoTop(.T.)

While nLoopRec < nLastRec
	nLoopRec := oBrowse:At()
	oBrowse:MarkRec()
	
	oBrowse:GoDown(1)
EndDo

oBrowse:GoTo( nCurrRec, .T. )

Return