#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'WMSA520A.CH'
#INCLUDE "FWEDITPANEL.CH"

#DEFINE WMSA520A02 "WMSA520A02"
#DEFINE WMSA520A03 "WMSA520A03"
#DEFINE WMSA520A04 "WMSA520A04"
#DEFINE WMSA520A05 "WMSA520A05"
#DEFINE WMSA520A06 "WMSA520A06"
#DEFINE WMSA520A07 "WMSA520A07"
#DEFINE WMSA520A08 "WMSA520A08"

// Esta função é só para o TDS reconhecer o fonte e poder gerar patch
Function WMSA520ADUMMY() // Montagem
Return Nil
//---------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef
@author felipe.m
@since 25/02/2015
@version 1.0
/*/
//---------------------------------------------------------------
Static Function ModelDef()
Local oModel   := Nil
Local oStrD0A  := FWFormStruct(1,'D0A')
Local oStrD0B  := FWFormStruct(1,'D0B')
Local oStrSld  := FWFormModelStruct():New()
Local oStrD0C  := FWFormStruct(1,'D0C')
Local aColsSx3 := {}
Local bValid   := { |oModel,cField| ValidField(cField) }
Local bLoadD0C := Iif(!lOperInsert,{|| LoadD0C(oModel) },Nil)
Local bLoadSld := Iif(!lOperInsert,{|| LoadSld(oModel) },Nil)
Local cDocto := ""

	oModel := MPFormModel():New('WMSA520A',,{|oModel| ValidModel(oModel) },{|oModel| A520ACMTMD(oModel) })

	oStrD0A:SetProperty('D0A_DOC'   ,MODEL_FIELD_INIT ,{|| cDocto := GetSX8Num('DCF','DCF_DOCTO'),IIf(__lSX8,ConfirmSX8(),),cDocto})
	oStrD0A:SetProperty('D0A_DTMOV' ,MODEL_FIELD_INIT ,{|| dDataBase })
	oStrD0A:SetProperty('D0A_ENDER' ,MODEL_FIELD_VALID,bValid)
	oStrD0A:SetProperty('D0A_QTDMOV',MODEL_FIELD_OBRIGAT,.T.)
	oStrD0A:SetProperty('D0A_ENDER',MODEL_FIELD_OBRIGAT,.T.)

	oModel:AddFields('A520D0A',,oStrD0A)
	oModel:SetDescription(STR0001) // Montagem/Desmontagem Produto WMS"
	oModel:GetModel('A520D0A'):SetDescription(STR0001) // Montagem/Desmontagem Produto WMS"

	// Monta Componentes
	// cTitulo,cTooltip,cIdField,cTipo,nTamanho,nDecimal,bValid,bWhen,aValues,lObrigat,bInit,lKey,lNoUpd,lVirtual,cValid
	oStrD0C:AddField(buscarSX3("DCF_QUANT",,aColsSX3) ,aColsSX3[1],'QTDSLD','N',aColsSX3[3],aColsSX3[4],Nil           ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrD0C:AddField(buscarSX3("DCF_QUANT",,aColsSX3) ,aColsSX3[1],'QTDPRE' ,'N',aColsSX3[3],aColsSX3[4],{|| SetQtd() },{||.T.}/*bWhen*/,Nil,.T.,,.F.,.F./*lNoUpd*/,.F.)
	oStrD0C:SetProperty('D0C_PRODUT',MODEL_FIELD_VALID,bValid)
	oStrD0C:SetProperty('D0C_LOTECT',MODEL_FIELD_VALID,bValid)
	oStrD0C:SetProperty('D0C_NUMLOT',MODEL_FIELD_VALID,bValid)

	oModel:AddGrid('A520D0C','A520D0A',oStrD0C,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bLinePost*/,bLoadD0C)
	oModel:SetRelation("A520D0C", {{"D0C_FILIAL","xFilial('D0C')"},{"D0C_DOC","D0A_DOC"}} )
	oModel:GetModel('A520D0C'):SetDescription(STR0002) // Produtos"

	// Monta Saldos por Endereço
	oStrSld:AddTable('D14',{'LOCAL','PRODUT','LOTECT','NUMLOT','ENDORI'},'')
	oStrSld:AddIndex(1,"01","LOCAL+PRODUT+LOTECT+NUMLOT+ENDORI","Armazém+Produto+Lote+Sub-Lote+End. Origem","","",.T.)

	// cTitulo,cTooltip,cIdField,cTipo,nTamanho,nDecimal,bValid,bWhen,aValues,lObrigat,bInit,lKey,lNoUpd,lVirtual,cValid
	oStrSld:AddField(buscarSX3("DCF_LOCAL",,aColsSX3)  ,aColsSX3[1],'LOCAL' ,'C',aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrSld:AddField(buscarSX3("DCF_CODPRO",,aColsSX3) ,aColsSX3[1],'PRODUT','C',aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrSld:AddField(buscarSX3("B1_DESC",,aColsSX3)    ,aColsSX3[1],'DESC'  ,'C',aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrSld:AddField(buscarSX3("DCF_LOTECT",,aColsSX3) ,aColsSX3[1],'LOTECT','C',aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrSld:AddField(buscarSX3("DCF_NUMLOT",,aColsSX3) ,aColsSX3[1],'NUMLOT','C',aColsSx3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrSld:AddField(buscarSX3("DCF_ENDER",,aColsSX3)  ,aColsSX3[1],'ENDORI','C',aColsSx3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrSld:AddField(buscarSX3("DCF_QUANT",,aColsSX3)  ,aColsSX3[1],'QTDSLD','N',aColsSx3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	If WmsX312118('D0R','D0R_IDUNIT')
		oStrSld:AddField(buscarSX3("D0R_IDUNIT",,aColsSX3) ,aColsSX3[1],'IDUNIT','C',aColsSx3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	EndIf
	oStrSld:AddField(buscarSX3("DCF_QUANT",,aColsSX3)  ,aColsSX3[1],'QUANT' ,'N',aColsSx3[3],aColsSX3[4],bValid,{||.T.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)

	oModel:AddGrid('A520SLD','A520D0C',oStrSld,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bLinePost*/,bLoadSld)
	oModel:GetModel('A520SLD'):SetDescription(STR0003) // Saldo por Endereço"
	oModel:SetRelation("A520SLD", {{"PRODUT","PRODUT"}} )
	oModel:GetModel('A520SLD'):SetOptional(.T.)
	oModel:GetMOdel('A520SLD'):SetOnlyQuery(.T.)

	oModel:AddGrid('A520D0B','A520D0A',oStrD0B)
	oModel:GetModel('A520D0B'):SetDescription(STR0003) // Saldo por Endereço"
	oModel:SetRelation("A520D0B", {{"D0B_FILIAL","xFilial('D0B')"},{"D0B_DOC","D0A_DOC"}} )
	oModel:GetModel('A520D0B'):SetOptional(.T.)

	oModel:GetModel("A520SLD"):SetNoInsertLine(.T.)
	oModel:GetModel("A520SLD"):SetNoDeleteLine(.T.)

	oModel:SetActivate({|oModel| Iif(!lOperDelete, Active(oModel), .T.) })
Return oModel
//---------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef
@author felipe.m
@since 25/02/2015
@version 1.0
/*/
//---------------------------------------------------------------
Static Function ViewDef()
Local oModel   := ModelDef()
Local oStrD0A  := FWFormStruct(2,'D0A')
Local oStrD0C  := FWFormStruct(2,'D0C')
Local oStrSld  := FWFormViewStruct():New()
Local oView    := Nil
Local aColsSX3 := {}

	oView := FWFormView():New()
	oView:SetModel(oModel)

	oStrD0A:RemoveField('D0A_PROCES')
	oStrD0A:RemoveField('D0A_MOVAUT')
	oStrD0A:SetProperty('D0A_DOC'   ,MVC_VIEW_ORDEM,'01')
	oStrD0A:SetProperty('D0A_LOCAL' ,MVC_VIEW_ORDEM,'02')
	oStrD0A:SetProperty('D0A_PRODUT',MVC_VIEW_ORDEM,'03')
	oStrD0A:SetProperty('D0A_DESC'  ,MVC_VIEW_ORDEM,'04')
	oStrD0A:SetProperty('D0A_LOTECT',MVC_VIEW_ORDEM,'05')
	oStrD0A:SetProperty('D0A_NUMLOT',MVC_VIEW_ORDEM,'06')
	oStrD0A:SetProperty('D0A_QTDMOV',MVC_VIEW_ORDEM,'08')
	oStrD0A:SetProperty('D0A_ENDER' ,MVC_VIEW_ORDEM,'09')
	oStrD0A:SetProperty('D0A_OPERAC',MVC_VIEW_ORDEM,'10')
	oStrD0A:SetProperty('D0A_PRODUT',MVC_VIEW_CANCHANGE,.F.)
	If !lOperInsert
		oStrD0A:SetProperty('D0A_QTDMOV',MVC_VIEW_CANCHANGE,.F.)
		oStrD0A:SetProperty('D0A_ENDER' ,MVC_VIEW_CANCHANGE,.F.)
	EndIf

	oView:AddField('VA520D0A',oStrD0A,'A520D0A')
	oView:SetViewProperty('VA520D0A','SETLAYOUT',{FF_LAYOUT_VERT_DESCR_TOP,5})
	oView:SetDescription(STR0001) // Montagem/Desmontagem Produto WMS

	// cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted
	If !lOperDelete
		oStrD0C:AddField('QTDSLD','05',buscarSX3("DCF_QUANT",STR0004,aColsSX3)   ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil  /*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // Qtd. Saldo
		oStrD0C:AddField('QTDPRE','06',buscarSX3("DCF_QUANT",STR0005,aColsSX3)   ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil  /*cLookUp*/,.T./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // Qtd. Movimento
	EndIf

	oStrD0C:RemoveField('D0C_DOC')
	oStrD0C:RemoveField('D0C_RATEIO')
	oStrD0C:SetProperty('D0C_PRODUT',MVC_VIEW_ORDEM,'01')
	oStrD0C:SetProperty('D0C_DESC'  ,MVC_VIEW_ORDEM,'02')
	oStrD0C:SetProperty('D0C_LOTECT',MVC_VIEW_ORDEM,'03')
	oStrD0C:SetProperty('D0C_NUMLOT',MVC_VIEW_ORDEM,'04')

	oView:AddGrid('VA520D0C',oStrD0C,'A520D0C')
	oView:EnableTitleView('VA520D0C', STR0002) // Produtos"

	// cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted
	oStrSld:AddField('PRODUT','01',buscarSX3("DCF_CODPRO",,aColsSX3)           ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrSld:AddField('DESC'  ,'02',buscarSX3("B1_DESC",,aColsSX3)              ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrSld:AddField('LOTECT','03',buscarSX3("DCF_LOTECT",,aColsSX3)           ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrSld:AddField('NUMLOT','04',buscarSX3("DCF_NUMLOT",,aColsSX3)           ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrSld:AddField('ENDORI','05',buscarSX3("DCF_ENDER",,aColsSX3)            ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	If !lOperDelete
		oStrSld:AddField('QTDSLD','06',buscarSX3("DCF_QUANT",STR0004,aColsSX3) ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // Qtd. Saldo
	EndIf
	If WmsX312118('D0R','D0R_IDUNIT')
		oStrSld:AddField('IDUNIT','07',buscarSX3("D0R_IDUNIT",,aColsSX3)           ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	EndIf
	oStrSld:AddField('QUANT' ,'08',buscarSX3("DCF_QUANT",STR0005,aColsSX3)     ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.T./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // Qtd. Movimento

	oView:AddGrid('VA520SLD',oStrSld,'A520SLD')
	oView:EnableTitleView('VA520SLD', STR0003) // Saldo por Endereço

	oView:CreateHorizontalBox('HORIZONTAL_UP',30)
	oView:CreateHorizontalBox('HORIZONTAL_MID',25)
	oView:CreateHorizontalBox('HORIZONTAL_DOWN',45)

	oView:SetOwnerView('VA520D0A' ,'HORIZONTAL_UP')
	oView:SetOwnerView('VA520D0C','HORIZONTAL_MID')
	oView:SetOwnerView('VA520SLD' ,'HORIZONTAL_DOWN')
Return oView
//---------------------------------------------------------------
/*/{Protheus.doc} ValidModel
Validação dos dados
@author felipe.m
@since 25/02/2015
@version 1.0
@param oModel, objeto, (Modelo de dados)
/*/
//---------------------------------------------------------------
Static Function ValidModel(oModel)
Local lRet   	:= .T.
Local nI     	:= 0
Local nJ     	:= 0
Local nTotal 	:= 0
Local nQtdDisp  := 0
Local oModelD0C := oModel:GetModel("A520D0C")
Local oModelSLD := oModel:GetModel("A520SLD")
Local oModelD0A := oModel:GetModel("A520D0A")
Local oEndereco := WMSDTCEndereco():New()
Local oSeqAbast := WMSDTCSequenciaAbastecimento():New()
Local oView     := Nil
	
	If !lOperDelete .And. !lOperView
		//Carrega informações do endereço destino
		oEndereco:SetArmazem(oModelD0A:GetValue('D0A_LOCAL'))
		oEndereco:SetEnder(oModelD0A:GetValue('D0A_ENDER'))
		oEndereco:LoadData()
		oSeqAbast:SetArmazem(oModelD0A:GetValue('D0A_LOCAL'))

		For nJ := 1 To oModelD0C:Length()
			oModelD0C:GoLine(nJ)

			//Verifica quantidade disponível novamente
			nQtdDisp := WMSA510SLD(oModelD0A:GetValue("D0A_LOCAL"),oModelD0C:GetValue('D0C_PRODUT'),oModelD0C:GetValue("D0C_LOTECT"),oModelD0C:GetValue("D0C_NUMLOT"),/*dDtValid*/,.T.)
			If QtdComp(nQtdDisp) < QtdComp(oModelD0C:GetValue('QTDPRE'))
				//Recarrega saldo do produto
				LoadGrdSld()
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '',WMSA520A06,WmsFmtMsg(STR0011,{{"[VAR01]",oModelD0C:GetValue('D0C_PRODUT',nJ)}}),WmsFmtMsg(STR0012,{{"[VAR01]",Str(nQtdDisp)}}), '', '') //Quantidade informada indisponível. //Informe uma quantidade compatível com a disponível ([VAR01]).
				oModelD0C:LoadValue("QTDSLD",nQtdDisp)
				oView := FWViewActive()
				oView:Refresh()
				lRet := .F.
				Exit
			EndIf

			oSeqAbast:SetProduto(oModelD0C:GetValue('D0C_PRODUT'))
			oSeqAbast:SetEstFis(oEndereco:GetEstFis())
			If !oSeqAbast:FindSeqAbt()
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '', WMSA520A05, WmsFmtMsg(STR0008,{{"[VAR01]",oModelD0C:GetValue('D0C_PRODUT')}}),STR0009, '', '') //O produto [VAR01] não possui a estrutura cadastrada do endereço destino informado. //Informe outro endereço ou cadastre a estrutura para o produto.
				lRet := .F.
				Exit
			EndIf

			nTotal := 0
			For nI := 1 To oModelSLD:Length()
				oModelSLD:GoLine(nI)
				// A quantidade mulipla dos componentes deve ser igual a quantidade preenchida para cada produto
				nTotal += oModelSLD:GetValue("QUANT",nI)
			Next nI
			If nTotal != oModelD0C:GetValue("QTDPRE")
				lRet := .F.
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '', WMSA520A03,STR0006, "", '', '')
				Exit
			EndIf
		Next nJ

		If lRet
			oSeqAbast:SetProduto(oModelD0A:GetValue('D0A_PRODUT'))
			oSeqAbast:SetEstFis(oEndereco:GetEstFis())
			If !oSeqAbast:FindSeqAbt()
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '', WMSA520A04, WmsFmtMsg(STR0008,{{"[VAR01]",oModel:GetModel("A520D0A"):GetValue('D0A_PRODUT')}}),STR0009, '', '') //O produto [VAR01] não possui a estrutura cadastrada do endereço destino informado. //Informe outro endereço ou cadastre a estrutura para o produto.
				lRet := .F.
			EndIf
		EndIf
		oEndereco:Destroy()
		oSeqAbast:Destroy()
	EndIf
Return lRet
//---------------------------------------------------------------
/*/{Protheus.doc} CommitMdl
Criação dos serviços
@author felipe.m
@since 25/02/2015
@version 1.0
@param oModel, objeto, (Modelo de dados)
/*/
//---------------------------------------------------------------
Function A520ACMTMD(oModel)
Local lRet       := .T.
Local oModelD0A  := oModel:GetModel("A520D0A")
Local oModelD0C  := oModel:GetModel("A520D0C")
Local oModelSld  := oModel:GetModel("A520SLD")
Local oModelD0B  := oModel:GetModel("A520D0B")
Local oRegraConv := Nil
Local oOrdServ   := Nil
Local oOrdSerExe := Nil
Local nJ         := 0
Local nI         := 0
Local cQuery     := ""
Local cAliasDCF  := ""
Local cAliasD0C  := ""
Local cLote      := ""
Local cNumLote   := ""
Local cCtrl      := "01"
Local nRecSB2    := 0
Local nQtdDisp   := 0

	If oModel:GetOperation() == MODEL_OPERATION_INSERT
		
		
		
		SB2->(dbSetOrder(1)) // B2_FILIAL+B2_COD+B2_LOCAL
		If !SB2->(dbSeek( xFilial("SB2")+oModelD0A:GetValue("D0A_PRODUT")+oModelD0A:GetValue("D0A_LOCAL") ))
			CriaSB2(oModelD0A:GetValue("D0A_PRODUT"),oModelD0A:GetValue("D0A_LOCAL"))
		EndIf
		If SB2->(SimpleLock())
			nRecSB2 := SB2->(Recno())
			//Verifica quantidade disponível novamente
			nQtdDisp := WMSA510SLD(oModelD0A:GetValue("D0A_LOCAL"),oModelD0C:GetValue('D0C_PRODUT'),oModelD0C:GetValue("D0C_LOTECT"),oModelD0C:GetValue("D0C_NUMLOT"),/*dDtValid*/,.T.)
			If QtdComp(nQtdDisp) < QtdComp(oModelD0C:GetValue('QTDPRE'))
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '',WMSA520A07,STR0011,WmsFmtMsg(STR0012,{{"[VAR01]",Str(nQtdDisp)}}), '', '') //Quantidade informada indisponível. //Informe uma quantidade compatível com a disponível ([VAR01]).
				lRet := .F.
			EndIf
		Else
			oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '',WMSA520A08,STR0013,, '', '') //"Produto comprometido em outro processo de Montagem/Desmontagem."
			Return .F.
		EndIf
	EndIf

	Begin Transaction

	If oModel:GetOperation() != MODEL_OPERATION_INSERT
		// Caso seja um Update, deve deletar as integrações para que sejam geradas novamente;
		// Caso seja um Delete, apenas deleta as integrações.
		cQuery := " SELECT DCF.DCF_ID"
		cQuery +=   " FROM "+RetSqlName("DCF")+" DCF"
		cQuery +=  " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
		cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
		cQuery +=    " AND DCF.DCF_ORIGEM = 'D0A'"
		cQuery +=    " AND DCF.DCF_DOCTO = '"+oModelD0A:GetValue('D0A_DOC')+"'"
		cQuery +=    " AND DCF.DCF_STSERV <> '0'"						
		cQuery := ChangeQuery(cQuery)
		cAliasDCF := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCF,.F.,.T.)
		While (cAliasDCF)->(!Eof())
			oOrdServ := WMSDTCOrdemServicoDelete():New()
			oOrdServ:SetIdDCF((cAliasDCF)->DCF_ID)
			If oOrdServ:LoadData()
				If !oOrdServ:DeleteDCF()
					lRet := .F.
				EndIf
			Else
				lRet := .F.
			EndIf
			If !lRet
				WmsMessage(oOrdServ:GetErro(),WMSA520A02,5/*MSG_HELP*/)
				Exit
			EndIf
			(cAliasDCF)->(dbSkip())
		EndDo
		(cAliasDCF)->(dbCloseArea())
		// Aviso
		oOrdServ:ShowWarnig()

		//Apaga D0C
		If lRet
			cQuery := " SELECT R_E_C_N_O_ RECNOD0C"
			cQuery +=   " FROM "+RetSqlName('D0C')
			cQuery +=  " WHERE D0C_FILIAL = '"+xFilial('D0C')+"'"
			cQuery +=    " AND D0C_DOC    = '"+oModelD0A:GetValue('D0A_DOC')+"'"
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasD0C := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0C,.F.,.T.)

			While (cAliasD0C)->(!Eof())
				D0C->(dbGoTo((cAliasD0C)->RECNOD0C))
				RecLock('D0C', .F.)
				D0C->(DbDelete())
				D0C->(MsUnlock())
				(cAliasD0C)->(dbSkip())
			EndDo
			(cAliasD0C)->(dbCloseArea())
		EndIf
	EndIf

	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		For nI := 1 To oModelD0B:Length()
			oModelD0B:GoLine(nI)
			oModelD0B:DeleteLine()
		Next nI
		oModelD0B:InitLine()
		oModelD0B:GoLine(1)
	EndIf

	If lRet
		If oModel:GetOperation() != MODEL_OPERATION_DELETE
			// Limpa a grid de Saldos, para considerar os endereços com quantidade preenchida maior que 0 (zero).
			oModelSld:SetNoDeleteLine(.F.)
			For nI := 1 To oModelD0C:Length()
				oModelD0C:GoLine(nI)

				If oModelD0C:IsDeleted()
					Loop
				EndIf

				For nJ := 1 To oModelSld:Length()
					oModelSld:GoLine(nJ)

					If oModelSld:GetValue("QUANT") == 0
						Loop
					EndIf

					// Construção da tabela D0B (Transferência)
					If !Empty(oModelD0B:GetValue("D0B_DOC", oModelD0B:Length()) )
						oModelD0B:AddLine()
						oModelD0B:GoLine(oModelD0B:Length())
					EndIf

					oModelD0B:SetValue("D0B_TIPMOV", "1") // Movimento saída (transferência)
					oModelD0B:SetValue("D0B_PRDORI", oModelSld:GetValue("PRODUT") )
					oModelD0B:SetValue("D0B_DOC",    oModelD0A:GetValue("D0A_DOC") )
					oModelD0B:SetValue("D0B_LOCAL",  oModelSld:GetValue("LOCAL") )
					oModelD0B:SetValue("D0B_PRODUT", oModelSld:GetValue("PRODUT") )
					oModelD0B:SetValue("D0B_LOTECT", oModelSld:GetValue("LOTECT") )
					oModelD0B:SetValue("D0B_NUMLOT", oModelSld:GetValue("NUMLOT") )
					oModelD0B:SetValue("D0B_QUANT",  oModelSld:GetValue("QUANT") )
					oModelD0B:SetValue("D0B_ENDORI", oModelSld:GetValue("ENDORI") )
					If WmsX312118('D0R','D0R_IDUNIT')
						oModelD0B:SetValue("D0B_IDUNIT", oModelSld:GetValue("IDUNIT") )
					EndIf
					oModelD0B:SetValue("D0B_ENDDES", oModelD0A:GetValue("D0A_ENDER") )
					oModelD0B:SetValue("D0B_CTRL"  , cCtrl)
					cCtrl := Soma1(cCtrl)
				Next nJ

				oModelD0C:SetValue("D0C_DOC",    oModelD0A:GetValue("D0A_DOC") )
				oModelD0C:SetValue("D0C_RATEIO", 100 ) // Atribui 100% para os produtos quando operação igual a montagem
			Next nI
			cCtrl := "01"

			//Encontra próximo lote/sublote
			If Rastro(oModelD0A:GetValue("D0A_PRODUT"),"S") .And. (Empty(oModelD0A:GetValue("D0A_LOTECT")) .Or. Empty(oModelD0A:GetValue("D0A_NUMLOT")))
				cNumLote := NextLote(oModelD0A:GetValue("D0A_PRODUT"),"S")
				cLote    := "AUTO"+cNumLote
			ElseIf Rastro(oModelD0A:GetValue("D0A_PRODUT")) .And. Empty(oModelD0A:GetValue("D0A_LOTECT"))
				cLote := NextLote(oModelD0A:GetValue("D0A_PRODUT"),"L")
				cNumLote := ""
			Else 
				cLote    := oModelD0A:GetValue("D0A_LOTECT")
				cNumLote := oModelD0A:GetValue("D0A_NUMLOT")						
			EndIf

			// Construção da tabela D0B (Endereçamento)
			oModelD0B:AddLine()
			oModelD0B:GoLine(oModelD0B:Length())
			oModelD0B:SetValue("D0B_TIPMOV", "2") // Movimento entrada (endereçamento)
			oModelD0B:SetValue("D0B_PRDORI", oModelD0A:GetValue("D0A_PRODUT") )
			oModelD0B:SetValue("D0B_DOC",    oModelD0A:GetValue("D0A_DOC") )
			oModelD0B:SetValue("D0B_LOCAL",  oModelD0A:GetValue("D0A_LOCAL") )
			oModelD0B:SetValue("D0B_PRODUT", oModelD0A:GetValue("D0A_PRODUT") )
			oModelD0B:SetValue("D0B_LOTECT", cLote)
			oModelD0B:SetValue("D0B_NUMLOT", cNumLote)
			oModelD0B:SetValue("D0B_ENDORI", oModelD0A:GetValue("D0A_ENDER") )
			oModelD0B:SetValue("D0B_ENDDES", "" )
			oModelD0B:SetValue("D0B_QUANT",  oModelD0A:GetValue("D0A_QTDMOV") )
			oModelD0B:SetValue("D0B_CTRL",   cCtrl)
			oModelD0A:SetValue("D0A_LOTECT", cLote)
			oModelD0A:SetValue("D0A_NUMLOT", cNumLote)
			oModelSld:SetNoDeleteLine(.T.)
		EndIf
		// Realiza o Commit dos dados D0A e D0B para serem utilizadas em métodos posteriores.
		FwFormCommit(oModel)
		If oModel:GetOperation() == MODEL_OPERATION_INSERT
			oRegraConv := WMSBCCRegraConvocacao():New()
			oOrdServ   := WMSDTCOrdemServicoCreate():New()
			oOrdSerExe := WMSDTCOrdemServicoExecute():New()
			//
			oOrdServ:SetArrLib(oRegraConv:GetArrLib())
			oOrdServ:SetDocto(oModelD0A:GetValue('D0A_DOC'))
			oOrdServ:SetOrigem("D0A")
			oOrdServ:SetTipMov("1")
			If !oOrdServ:CreateDCF()
				Disarmtransaction()
				lRet := .F.
			EndIf
		EndIf
	EndIf

	End Transaction

	If (nRecSB2 > 0)
		If SB2->(Recno()) != nRecSB2
			SB2->(dbGoTo(nRecSB2))
		EndIf
		SB2->(MsUnlock())
	EndIf

	If lRet .And. oModel:GetOperation() != MODEL_OPERATION_DELETE
		// Verifica as Ordens de serviço geradas para execução automática
		If Len( oOrdServ:aLibDCF ) > 0
			For nI := 1 To Len( oOrdServ:aLibDCF )
				oOrdSerExe:SetIdDCF( oOrdServ:aLibDCF[nI] )
				If oOrdSerExe:LoadData()
					oOrdSerExe:SetArrLib( oRegraConv:GetArrLib() )
					oOrdSerExe:ExecuteDCF()
				EndIf
			Next nI
		EndIf
		If !Empty(oRegraConv:GetArrLib())
			oRegraConv:LawExecute()
		EndIf
	EndIf
	// Aviso
	oOrdServ:ShowWarnig()
Return lRet
//---------------------------------------------------------------
/*/{Protheus.doc} Active
Preenchimento dos modelos
@author felipe.m
@since 25/02/2015
@version 1.0
@param oModel, objeto, (Modelo de dados)
/*/
//---------------------------------------------------------------
Static Function Active(oModel)
Local nI := 1
	If lOperInsert
		oModel:GetModel("A520D0A"):SetValue("D0A_LOCAL" ,PadR(MV_PAR01,TamSx3("D0A_LOCAL")[1]))
		oModel:GetModel("A520D0A"):SetValue("D0A_PRODUT",PadR(MV_PAR02,TamSx3("D0A_PRODUT")[1]))
		If Rastro(PadR(MV_PAR02,TamSx3("D0A_PRODUT")[1]))
			oModel:GetModel("A520D0A"):SetValue("D0A_LOTECT",PadR(MV_PAR03,TamSx3("D0A_LOTECT")[1]))
		EndIf
		oModel:GetModel("A520D0A"):SetValue("D0A_NUMLOT",PadR(MV_PAR04,TamSx3("D0A_NUMLOT")[1]))
		oModel:GetModel("A520D0A"):SetValue("D0A_OPERAC","1")
		oModel:GetModel("A520D0A"):SetValue("D0A_PROCES","2") // Produto
	EndIf

	If !lOperInsert
		For nI := 1 To oModel:GetModel("A520D0C"):Length()
			oModel:GetModel("A520D0C"):GoLine(nI)
			LoadGrdSld()
		Next nI
	EndIf

	oModel:GetModel("A520D0C"):GoLine(1)
	If lOperView
		oModel:LMODIFY := .F.
		oModel:LVALID := .T.
	EndIf
Return .T.

//---------------------------------------------------------------
/*/{Protheus.doc} SetQtd
Preenchimento automático das quantidades nos primeiros endereços
encontrados.
@author felipe.m
@since 25/02/2015
@version 1.0
/*/
//---------------------------------------------------------------
Static Function SetQtd()
Local oModel    := FWModelActive()
Local oView     := FWViewActive()
Local nQtdMov   := oModel:GetModel("A520D0C"):GetValue("QTDPRE")
Local nI        := 0
Local nAuxQtd   := 0
Local nQtdUtilz := 0

	If nQtdMov <= 0 .Or. oModel:GetModel("A520D0C"):GetValue("QTDSLD") < nQtdMov
		Return .F.
	EndIf

	For nI := 1 To oModel:GetModel("A520SLD"):Length()
		oModel:GetModel("A520SLD"):GoLine(nI)
		oModel:GetModel("A520SLD"):LoadValue("QUANT", 0 )
	Next nI

	For nI := 1 To oModel:GetModel("A520SLD"):Length()
		oModel:GetModel("A520SLD"):GoLine(nI)

		nAuxQtd := nQtdMov - nQtdUtilz

		If nAuxQtd == 0
			Exit
		EndIf

		If oModel:GetModel("A520SLD"):GetValue("QTDSLD",nI) <= nAuxQtd
			oModel:GetModel("A520SLD"):LoadValue("QUANT", oModel:GetModel("A520SLD"):GetValue("QTDSLD",nI) )
			nQtdUtilz += oModel:GetModel("A520SLD"):GetValue("QTDSLD",nI)
		Else
			oModel:GetModel("A520SLD"):LoadValue("QUANT", nAuxQtd )
			nQtdUtilz += nAuxQtd
		EndIf

	Next nI
	oModel:GetModel("A520SLD"):GoLine(1)

	oView:Refresh()
Return .T.
//---------------------------------------------------------------
/*/{Protheus.doc} ValidField
Validação dos campos.
@author felipe.m
@since 25/02/2015
@version 1.0
@param oModel, objeto, (Modelo de dados)
@param cField, character, (Campo posicionado)
/*/
//---------------------------------------------------------------
Static Function ValidField(cField)
Local oModel    := FwModelActive()
Local oProdComp := WMSDTCProdutoComponente():New()
Local lRet      := .T.
Local nLine     := 0
Local nI        := 0
Local cProd     := ""
	If cField == "D0A_ENDER"
		lRet := Empty(oModel:GetModel("A520D0A"):GetValue("D0A_ENDER")) .Or. !Empty(Posicione("SBE",1,xFilial("SBE")+oModel:GetModel("A520D0A"):GetValue("D0A_LOCAL")+oModel:GetModel("A520D0A"):GetValue("D0A_ENDER"),"BE_LOCALIZ"))
	ElseIf cField == "D0C_PRODUT"
		lRet := Empty(oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT")) .Or.;
		       ( ( (AllTrim(oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT")) != AllTrim(oModel:GetModel("A520D0A"):GetValue("D0A_PRODUT"))) .Or.;
		            Len(AllTrim(oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT"))) != Len(AllTrim(oModel:GetModel("A520D0A"):GetValue("D0A_PRODUT"))) ) .And.;
		        !Empty(Posicione("SB1",1,xFilial("SB1")+oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT"),"B1_COD")) )
		If lRet
			If !IntWMS(oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT"))
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '', '',STR0007, "", '', '') // Produto não controla WMS.
				lRet := .F.
			EndIf
			// Verifica se produto é pai
			oProdComp:SetProduto(oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT"))
			If oProdComp:IsDad()
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '', '', STR0010, "", '', '') //Produto informado não possui estrutura.
				lRet := .F.
			EndIf
		EndIf
		If lRet
			nLine := oModel:GetModel("A520D0C"):GetLine()
			cProd := oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT")
			If lRet
				For nI := 1 To oModel:GetModel("A520D0C"):Length()
					oModel:GetModel("A520D0C"):GoLine(nI)

					If nLine != nI .And. oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT") == cProd
						lRet := .F.
					EndIf
				Next nI
			EndIf
			oModel:GetModel("A520D0C"):GoLine(nLine)
		EndIf
	ElseIf cField == "QUANT"
		lRet := oModel:GetModel("A520SLD"):GetValue("QTDSLD") >= oModel:GetModel("A520SLD"):GetValue("QUANT")
	EndIf

	If lRet .And. cField == "D0C_PRODUT" .Or. cField == "D0C_LOTECT" .Or. cField == "D0C_NUMLOT"
		LoadGrdSld()
	EndIf
Return lRet
//---------------------------------------------------------------
/*/{Protheus.doc} LoadGrdSld
Carrega os dados da grid Saldo por endereço quando operação for
inclusão, após preenchimento do produto
@author felipe.m
@since 06/03/2015
@version 1.0
/*/
//---------------------------------------------------------------
Static Function LoadGrdSld()
Local aAreaAnt  := GetArea()
Local aSeek     := {}
Local oModel    := FWModelActive()
Local oView     := FWViewActive()
Local oModelD0A := oModel:GetModel("A520D0A")
Local oModelD0C := oModel:GetModel("A520D0C")
Local oModelSLD := oModel:GetModel("A520SLD")
Local cQuery    := ""
Local cAliasD14 := ""
Local nI        := 0

	oModelSLD:SetNoInsertLine(.F.)
	oModelSLD:SetNoDeleteLine(.F.)

	If lOperInsert
		oModelSLD:ClearData()
		oModelSLD:InitLine()
		oModelSLD:GoLine(1)
	EndIf

	// Realisa a busca dos endereços dos componentes do produto pai informado.
	cQuery := " SELECT D14.D14_LOCAL, "
	cQuery +=        " D14.D14_PRODUT, "
	cQuery +=        " D14.D14_LOTECT, "
	cQuery +=        " D14.D14_NUMLOT, "
	cQuery +=        " D14.D14_ENDER, "
	cQuery +=        " D14.D14_IDUNIT, "
	cQuery +=        " (D14.D14_QTDEST - (D14.D14_QTDSPR + D14.D14_QTDEMP + D14.D14_QTDBLQ)) D14_SLD"
	cQuery +=   " FROM "+RetSqlName("D14")+" D14"
	cQuery +=  " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=    " AND D14.D_E_L_E_T_ = ' '"
	cQuery +=" AND D14.D14_PRDORI = '"+oModelD0C:GetValue("D0C_PRODUT")+"'"
	If !Empty(oModelD0C:GetValue("D0C_LOTECT"))
		cQuery +=" AND D14.D14_LOTECT = '"+oModelD0C:GetValue("D0C_LOTECT")+"'"
		cQuery +=" AND D14.D14_NUMLOT = '"+oModelD0C:GetValue("D0C_NUMLOT")+"'"
	EndIf
	cQuery +=    " AND D14.D14_LOCAL = '"+oModelD0A:GetValue("D0A_LOCAL")+"'"
	cQuery +=    " AND (D14.D14_QTDEST - (D14.D14_QTDSPR + D14.D14_QTDEMP + D14.D14_QTDBLQ)) > 0"
	cQuery +=    " AND D14.D14_PRODUT NOT IN (SELECT D11.D11_PRDORI"
	cQuery +=                                 " FROM "+RetSqlName("D11")+" D11"
	cQuery +=                                " WHERE D11.D11_FILIAL = '"+xFilial("D11")+"'"
	cQuery +=                                  " AND D11.D_E_L_E_T_ = ' '"
	cQuery +=                                  " AND D11.D11_PRDORI = D14.D14_PRODUT )"
	cQuery +=  " ORDER BY D14.D14_PRODUT, D14.D14_LOTECT, D14.D14_NUMLOT, D14.D14_IDUNIT, D14.D14_ENDER"
	cQuery := ChangeQuery(cQuery)
	cAliasD14 := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD14,.F.,.T.)
	While (cAliasD14)->(!Eof())
		If WmsX312118('D0R','D0R_IDUNIT')
			aSeek := {{"LOCAL",(cAliasD14)->D14_LOCAL},{"PRODUT",(cAliasD14)->D14_PRODUT},{"LOTECT",(cAliasD14)->D14_LOTECT},{"NUMLOT",(cAliasD14)->D14_NUMLOT},{"ENDORI",(cAliasD14)->D14_ENDER},{"IDUNIT",(cAliasD14)->D14_IDUNIT}}
		Else
			aSeek := {{"LOCAL",(cAliasD14)->D14_LOCAL},{"PRODUT",(cAliasD14)->D14_PRODUT},{"LOTECT",(cAliasD14)->D14_LOTECT},{"NUMLOT",(cAliasD14)->D14_NUMLOT},{"ENDORI",(cAliasD14)->D14_ENDER}}
		EndIf
		// Soma os saldos dos endereços para calcular o saldo do produto.
		If oModelSLD:SeekLine(aSeek)
			// Caso o produto já se encontra no modelo de dados (quando a operação for alteração ou view), preenche o campo virtual D0B_QTDSLD com o devido saldo do endereço;
			// saldo preenchido na inclusão da Montagem/Desmontagem + o restante que há no endereço. Apenas para visualização
			// nSaldoEnd += oModelSLD:GetValue("QUANT")
			oModelSLD:LoadValue("QTDSLD", (cAliasD14)->D14_SLD )
		ElseIf !lOperView
			If !Empty(oModelSLD:GetValue("LOCAL", oModelSLD:Length()) )
				oModelSLD:AddLine()
				oModelSLD:GoLine(oModelSLD:Length())
			EndIf

			oModelSLD:LoadValue("LOCAL",  (cAliasD14)->D14_LOCAL )
			oModelSLD:LoadValue("PRODUT", (cAliasD14)->D14_PRODUT )
			oModelSLD:LoadValue("DESC",   Posicione("SB1",1,xFilial("SB1")+(cAliasD14)->D14_PRODUT,"B1_DESC") )
			oModelSLD:LoadValue("LOTECT", (cAliasD14)->D14_LOTECT )
			oModelSLD:LoadValue("NUMLOT", (cAliasD14)->D14_NUMLOT )
			oModelSLD:LoadValue("QTDSLD", (cAliasD14)->D14_SLD )
			oModelSLD:LoadValue("ENDORI", (cAliasD14)->D14_ENDER )
			oModelSLD:LoadValue("IDUNIT", (cAliasD14)->D14_IDUNIT )
		EndIf

		(cAliasD14)->(dbSkip())
	EndDo
	(cAliasD14)->(DbCloseArea())

	If !lOperInsert
		For nI := 1 To oModelSLD:Length()
			oModelSLD:GoLine(nI)

			oModelSLD:LoadValue("QTDSLD", oModelSLD:GetValue("QTDSLD") + oModelSLD:GetValue("QUANT") )
		Next nI
	EndIf

	oModelSLD:SetNoInsertLine(.T.)
	oModelSLD:SetNoDeleteLine(.T.)

	oModelD0C:LoadValue("QTDSLD", WMSA510SLD(oModelD0A:GetValue("D0A_LOCAL"),oModelD0C:GetValue("D0C_PRODUT"),oModelD0C:GetValue("D0C_LOTECT"),oModelD0C:GetValue("D0C_NUMLOT"),/*dDtValid*/,.T.))
	oModelSLD:GoLine(1)
	If lOperInsert
		oView:Refresh()
	EndIf
	RestArea(aAreaAnt)
Return
//---------------------------------------------------------------
/*/{Protheus.doc} LoadD0C
Carrega os dados da grid Produos quando operação não for inclusão
@author felipe.m
@since 06/03/2015
@version 1.0
@param oModel, objeto, (Modelo de dados)
/*/
//---------------------------------------------------------------
Static Function LoadD0C(oModel)
Local aLoad     := {}
Local cQuery    := ""
Local cAliasD0C := ""
Local aAreaAnt  := GetArea()

	cQuery := " SELECT D0C.D0C_FILIAL, D0C.D0C_DOC, D0C.D0C_PRODUT, SUM(D0B_QUANT) D0B_QUANT"
	cQuery +=   " FROM "+RetSqlName("D0C")+" D0C"
	cQuery +=   " LEFT JOIN "+RetSqlName("D0B")+" D0B"
	cQuery +=     " ON D0C.D0C_DOC = D0B.D0B_DOC"
	cQuery +=    " AND D0C.D0C_PRODUT = D0B.D0B_PRODUT"
	cQuery +=    " AND D0C.D0C_FILIAL = '"+xFilial("D0C")+"'"
	cQuery +=    " AND D0C.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE D0B.D0B_FILIAL = '"+xFilial("D0B")+"'"
	cQuery +=    " AND D0B.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D0B.D0B_DOC = '"+oModel:GetModel("A520D0A"):GetValue("D0A_DOC")+"' "
	cQuery +=    " AND D0B.D0B_TIPMOV = '1'"
	cQuery +=  " GROUP BY D0C.D0C_FILIAL, D0C.D0C_DOC, D0C.D0C_PRODUT"
	cQuery := ChangeQuery(cQuery)
	cAliasD0C := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0C,.F.,.T.)
	While (cAliasD0C)->(!Eof())

		aAdd(aLoad,{0, {(cAliasD0C)->D0C_FILIAL,;
		                (cAliasD0C)->D0C_DOC,;
						(cAliasD0C)->D0C_PRODUT,;
						Posicione("SB1",1,xFilial("SB1")+(cAliasD0C)->D0C_PRODUT,"B1_DESC"),;
						"",;
						"",;
						100,;
						0,;
						(cAliasD0C)->D0B_QUANT}})

		(cAliasD0C)->(dbSkip())
	EndDo
	(cAliasD0C)->(dbCloseArea())

	RestArea(aAreaAnt)
Return aLoad
//---------------------------------------------------------------
/*/{Protheus.doc} LoadSld
Carrega os dados da grid Saldo por endereço quando operação não
for inclusão
@author felipe.m
@since 06/03/2015
@version 1.0
@param oModel, objeto, (Modelo de dados)
/*/
//---------------------------------------------------------------
Static Function LoadSld(oModel)
Local aLoad     := {}
Local cQuery    := ""
Local cAliasSld := ""
Local aAreaAnt  := GetArea()

	cQuery := " SELECT D0B.D0B_LOCAL,"
	cQuery +=        " D0B.D0B_PRODUT,"
	cQuery +=        " D0B.D0B_LOTECT,"
	cQuery +=        " D0B.D0B_NUMLOT,"
	cQuery +=        " D0B.D0B_ENDORI,"
	cQuery +=        " (D14.D14_QTDEST - (D14.D14_QTDSPR - D14.D14_QTDEMP - D14.D14_QTDBLQ)) D14_SLD,"
	cQuery +=        " D0B.D0B_IDUNIT,"
	cQuery +=        " D0B.D0B_QUANT"
	cQuery +=   " FROM "+RetSqlName("D0B")+" D0B"
	cQuery +=   " LEFT JOIN "+RetSqlName("D14")+" D14"
	cQuery +=     " ON D14.D14_LOCAL = D0B.D0B_LOCAL"
	cQuery +=    " AND D14.D14_PRODUT = D0B.D0B_PRODUT"
	cQuery +=    " AND D14.D14_PRDORI = D0B.D0B_PRDORI"
	cQuery +=    " AND D14.D14_LOTECT = D0B.D0B_LOTECT"
	cQuery +=    " AND D14.D14_NUMLOT = D0B.D0B_NUMLOT"
	cQuery +=    " AND D14.D14_ENDER = D0B.D0B_ENDORI"
	cQuery +=    " AND D14.D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=    " AND D14.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE D0B.D0B_FILIAL = '"+xFilial("D0B")+"'"
	cQuery +=    " AND D0B.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D0B.D0B_DOC = '"+oModel:GetModel("A520D0A"):GetValue("D0A_DOC")+"'"
	cQuery +=    " AND D0B.D0B_TIPMOV = '1'"
	cQuery +=    " AND D0B.D0B_PRODUT = '"+oModel:GetModel("A520D0C"):GetValue("D0C_PRODUT")+"'"
	cQuery := ChangeQuery(cQuery)
	cAliasSld := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSld,.F.,.T.)
	While (cAliasSld)->(!Eof())

		aAdd(aLoad,{0, {(cAliasSld)->D0B_LOCAL,;
						(cAliasSld)->D0B_PRODUT,;
						Posicione("SB1",1,xFilial("SB1")+(cAliasSld)->D0B_PRODUT,"B1_DESC"),;
						(cAliasSld)->D0B_LOTECT,;
						(cAliasSld)->D0B_NUMLOT,;
						(cAliasSld)->D0B_ENDORI,;
						(cAliasSld)->D14_SLD,;
						(cAliasSld)->D0B_IDUNIT,;
						(cAliasSld)->D0B_QUANT }})

		If !lOperDelete
			oModel:GetModel("A520D0C"):LoadValue("QTDSLD", oModel:GetModel("A520D0C"):GetValue("QTDSLD") + (cAliasSld)->D14_SLD )
		EndIf

		(cAliasSld)->(dbSkip())
	EndDo
	(cAliasSld)->(dbCloseArea())

	RestArea(aAreaAnt)
Return aLoad