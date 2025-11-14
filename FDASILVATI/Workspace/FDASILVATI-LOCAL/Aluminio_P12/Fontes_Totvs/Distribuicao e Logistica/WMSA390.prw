#INCLUDE "WMSA390.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//Item da Montagem na Mesa
#DEFINE IMCODPRO 1
#DEFINE IMDESPRO 2
#DEFINE IMLOTE   3
#DEFINE IMSUBLOT 4
#DEFINE IMQUANT  5

// Considera a quantidade retornada pelo código de barras do produto
Static __lCodBar   := SuperGetMV("MV_WMSQCBV",.F.,.F.) 
Static __lCBRETEAN := ExistBlock("CBRETEAN")

/*/------------------------------------------------------------------------------------------------
{Protheus.doc} WMSA390
Monitor do Processo de Montagem de Volume

@author  Jackson Patrick Werka
@since   07/02/2014
------------------------------------------------------------------------------------------------/*/
Function WMSA390()
	Local oBrowse

	Private lRasLot := (AllTrim(SuperGetMV('MV_RASTRO',.F.,'N')) == 'S') .And. SuperGetMV('MV_WMSLOTE',.F.,.F.)

	AjustaSX1()

	If SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return WMSA391()
	EndIf

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("DCS")         // Alias da tabela utilizada
	oBrowse:SetMenuDef("WMSA390")   // Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0034) // Descrição do browse "Montagem de Volumes"
	oBrowse:DisableDetails()        // Desabilita detalhes do Browse
	oBrowse:SetAmbiente(.F.)        // Desabilita opção Ambiente do menu Ações Relacionadas
	oBrowse:SetWalkThru(.F.)        // Desabilita opção WalkThru do menu Ações Relacionadas

	oBrowse:AddLegend("DCS->DCS_STATUS=='1'", "RED"   , STR0018) // Nao Iniciado
	oBrowse:AddLegend("DCS->DCS_STATUS=='2'", "YELLOW", STR0019) // Em Andamento
	oBrowse:AddLegend("DCS->DCS_STATUS=='3'", "GREEN" , STR0020) // Finalizado
	oBrowse:Activate()

Return Nil

//-------------------------------------------------------------------//
//-------------------------Funcao MenuDEF----------------------------//
//-------------------------------------------------------------------//
Static Function MenuDef()
Local aRotina := {}
	ADD OPTION aRotina TITLE STR0015 ACTION "VIEWDEF.WMSA390"   OPERATION 2  ACCESS 0 // Monitor
	ADD OPTION aRotina TITLE STR0052 ACTION "WMSR420"           OPERATION 9  ACCESS 0 // Relatório CheckOut
Return aRotina

//-------------------------------------------------------------------//
//-------------------------Funcao ViewDef----------------------------//
//-------------------------------------------------------------------//
Static Function ViewDef()
Local oView  := FWFormView():New()
Local oModel := ModelDef()
Local oStr1  := FWFormStruct(2,'DCS')
Local oStr2  := FWFormStruct(2,'DCT')
Local oStr3  := FWFormStruct(2,'DCU')
Local oStr4  := FWFormStruct(2,'DCV')

	oStr2:AddField('DCT_VSTATUS', '01',STR0065, STR0085 + '.', {STR0085}, 'GET', '@BMP', Nil, /*cLookUp*/,.F., /*cFolder*/, /*cGroup*/, /*aComboValues*/, /*nMaxLenCombo*/, /*cIniBrow*/, .T.) //Situação da montagem de volumes
	oStr2:RemoveField('DCT_STATUS')

	oView:SetModel(oModel)
	oView:AddField('VIEW_DCS', oStr1, 'A390DCS')
	oView:AddGrid( 'VIEW_DCT', oStr2, 'A390DCT')
	oView:AddGrid( 'VIEW_DCU', oStr3, 'A390DCU')
	oView:AddGrid( 'VIEW_DCV', oStr4, 'A390DCV')

	oView:CreateFolder( 'FOLDER1')
	oView:AddSheet('FOLDER1','SHEET1',STR0013) // Embalagem
	oView:AddSheet('FOLDER1','SHEET2',STR0021) // Volume

	oView:CreateHorizontalBox( 'BOXDCS', 20, /*owner*/, /*lUsePixel*/, 'FOLDER1', 'SHEET1')
	oView:CreateHorizontalBox( 'BOXDCT', 80, /*owner*/, /*lUsePixel*/, 'FOLDER1', 'SHEET1')
	oView:CreateHorizontalBox( 'BOXDCU', 30, /*owner*/, /*lUsePixel*/, 'FOLDER1', 'SHEET2')
	oView:CreateHorizontalBox( 'BOXDCV', 70, /*owner*/, /*lUsePixel*/, 'FOLDER1', 'SHEET2')

	oView:SetOwnerView('VIEW_DCS','BOXDCS')
	oView:SetOwnerView('VIEW_DCT','BOXDCT')
	oView:SetOwnerView('VIEW_DCU','BOXDCU')
	oView:SetOwnerView('VIEW_DCV','BOXDCV')

	oView:AddUserButton(STR0080,'',{|oView| WMA390Volu(oView,oModel)     },STR0080) // Montar Volume
	oView:AddUserButton(STR0081,'',{|oView| Wma390LibP(oView,oModel)     },STR0081) // Liberar Documento Parcial
	oView:AddUserButton(STR0082,'',{|oView| WmA390Esto(2,oView,oModel)   },STR0082) // Estornar Documento
	oView:AddUserButton(STR0083,'',{|oView| WmA390Esto(1,oView,oModel)   },STR0083) // Estornar Volume
	oView:AddUserButton(STR0084,'',{|oView| WmA390Esto(3,oView,oModel)   },STR0084) // Estornar Produto Volume
	oView:AddUserButton(STR0035,'',{|oView| U_WMSR410A(,.F.,oView)},STR0084) // Imprimir Etiqueta
	oView:setUseCursor(.F.)

Return oView

//-------------------------------------------------------------------//
//-------------------------Funcao ModelDef---------------------------//
//-------------------------------------------------------------------//
Static Function ModelDef()
Local oModel := MPFormModel():New('A390DOC')
Local oStr1  := FWFormStruct(1,'DCS')
Local oStr2  := FWFormStruct(1,'DCT')
Local oStr3  := FWFormStruct(1,'DCU')
Local oStr4  := FWFormStruct(1,'DCV')
Local aTrigger := {}

	Local bStatus := {||,Iif(DCT->DCT_STATUS=="1",'BR_VERMELHO',Iif(DCT->DCT_STATUS=="2",'BR_AMARELO','BR_VERDE'))}
	// oStr2:AddField(< cTitulo >, < cTooltip >, < cIdField >, < cTipo >, < nTamanho >, [ nDecimal ], [ bValid ], [ bWhen ], [ aValues ], [ lObrigat ], [ bInit ], < lKey >, [ lNoUpd ], [ lVirtual ], [ cValid ])
	oStr2:AddField(STR0065, STR0085, 'DCT_VSTATUS', 'C', 11, 0,,,,,bStatus,,,.T.) // Status // Situação da montagem de volumes

	oModel:addFields('A390DCS',,oStr1)
	oModel:addGrid('A390DCT','A390DCS',oStr2)
	oModel:SetRelation('A390DCT', { { 'DCT_FILIAL', 'xFilial("DCT")' }, { 'DCT_CARGA', 'DCS_CARGA' }, { 'DCT_PEDIDO', 'DCS_PEDIDO' } }, DCT->(IndexKey(1)) )

	oStr3:SetProperty('DCU_NOMOPE',MODEL_FIELD_INIT,{||Posicione('DCD',1,xFilial('DCD')+DCU->DCU_OPERAD,'DCD_NOMFUN')})
	oModel:addGrid('A390DCU','A390DCS',oStr3)
	oModel:SetRelation('A390DCU', { { 'DCU_FILIAL', 'xFilial("DCU")' }, { 'DCU_CARGA', 'DCS_CARGA' }, { 'DCU_PEDIDO', 'DCS_PEDIDO' } }, DCU->(IndexKey(1)) )

	oModel:addGrid('A390DCV','A390DCU',oStr4)
	oModel:SetRelation('A390DCV', { { 'DCV_FILIAL', 'xFilial("DCV")' }, { 'DCV_CODVOL', 'DCU_CODVOL' } }, DCV->(IndexKey(2)) )

	oModel:SetOnDemand(.T.)
	oModel:getModel('A390DCT'):SetOnlyView(.T.)
	oModel:getModel('A390DCU'):SetOnlyView(.T.)
	oModel:getModel('A390DCV'):SetOnlyView(.T.)
Return oModel

//--------------------------------------------------------------------------//
//---------------------Montagem de Volume Sem Coletor RF--------------------//
//--------------------------------------------------------------------------//
Function WMA390Volu(oView,oModel)
	Local lRet      := .T.
	Local oDlg      := Nil
	Local oQtde     := Nil
	Local oCodPro   := Nil
	Local oLote     := Nil
	Local oSubLot   := Nil
	Local cTitulo   := ''
	Local nQtde     := 1
	Local cCarga    := oView:GetModel('A390DCT'):GetValue('DCT_CARGA')
	Local cPedido   := oView:GetModel('A390DCT'):GetValue('DCT_PEDIDO')
	Local cCodVol   := Padl(CBProxCod('MV_WMSNVOL'),10,'0')
	Local cCodPro   := Space(Len(SB1->B1_CODBAR))
	Local cLote     := Space(Len(DCT->DCT_LOTE))
	Local cSubLot   := Space(Len(DCT->DCT_SUBLOT))
	Local cRastro   := Space(Len(SB1->B1_RASTRO))
	Local cNext     := ''
	Local nList     := 1
	Local cPictCBar := PesqPictQt("DCT_QTEMBA",Len(DCT->DCT_CODPRO))

	Private oListBox  := Nil
	Private aListBox  := {}

	If DCS->DCS_STATUS == '3'
		Aviso(STR0048,STR0055,{STR0050}) // Atenção // Pedido com todos os itens embalados
		lRet := .F.
	EndIf

	If Empty(cCodVol)
		MsgAlert(STR0053 +' '+ STR0054) // Parâmetro MV_CODVOL inexistente! Avise o Administrador do sistema!
		lRet := .F.
	EndIf

	If lRet
		oView:AFOLDERS[1][5]:NOPTION := 2
		cTitulo := STR0056 + cCodVol
		AAdd(aListBox,{Space(Len(SB1->B1_COD)),Space(Len(SB1->B1_DESC)),Space(Len(DCT->DCT_LOTE)),Space(Len(DCT->DCT_SUBLOT)),0})

		SetKey(VK_F6,{|| EstItem()})

		If lRasLot

			DEFINE MSDIALOG oDlg TITLE cTitulo FROM  170,080 TO 665,735 PIXEL

			@ 07,10 SAY STR0032 SIZE 50,8 OF oDlg PIXEL // Quantidade
			@ 05,60 MSGET oQtde VAR nQtde SIZE 40,10 OF oDlg PICTURE '@E 99999,999.99' PIXEL

			@ 23,10 SAY STR0045 SIZE 50,8 OF oDlg PIXEL // Código do Produto
			@ 22,60 MSGET oCodPro VAR cCodPro PICTURE '@!' VALID Iif(!Empty(cCodPro),WMA390VPLS(oListBox,cCarga,cPedido,cCodVol,@cCodPro,@cLote,@cSubLot,@nQtde,@cRastro,1,oQtde),.F.) F3 'SB1' SIZE 127,10 OF oDlg PIXEL
			@ 22,60 MSGET cNext PICTURE '@!' WHEN !(cRastro $ 'LS') SIZE 01,01 OF oDlg PIXEL

			@ 39,10 SAY STR0076 SIZE 50,8 OF oDlg PIXEL // Lote
			@ 38,60 MSGET oLote VAR cLote PICTURE '@!' VALID WMA390VPLS(oListBox,cCarga,cPedido,cCodVol,cCodPro,@cLote,@cSubLot,nQtde,@cRastro,2,oQtde) WHEN (cRastro $ 'LS') SIZE 127,10 OF oDlg PIXEL
			@ 38,60 MSGET cNext PICTURE '@!' WHEN !(cRastro $ 'S') SIZE 01,01 OF oDlg PIXEL

			@ 55,10 SAY STR0077 SIZE 50,8 OF oDlg PIXEL // SubLote
			@ 54,60 MSGET oSubLot VAR cSubLot PICTURE '@!' VALID WMA390VPLS(oListBox,cCarga,cPedido,cCodVol,cCodPro,@cLote,@cSubLot,nQtde,@cRastro,3,oQtde) WHEN (cRastro == 'S') SIZE 127,10 OF oDlg PIXEL

			@ 70,09 TO 205, 319 LABEL '' OF oDlg PIXEL
			@ 75,12 LISTBOX oListBox VAR nList FIELDS HEADER STR0057,STR0031,STR0076,STR0077,STR0032 SIZE 304,126 PIXEL //Código, Descrição, Lote, SubLote, Quantidade

			oListBox:SetArray(aListBox)
			oListBox:bLine:={||{ aListBox[oListBox:nAt,IMCODPRO],;
										aListBox[oListBox:nAt,IMDESPRO],;
										aListBox[oListBox:nAt,IMLOTE  ],;
										aListBox[oListBox:nAt,IMSUBLOT],;
										Transform(aListBox[oListBox:nAt,IMQUANT],cPictCBar)}}

			DEFINE SBUTTON FROM 220, 260 TYPE 1 OF oDlg ENABLE ACTION (WMA390Grv(1,cCarga,cPedido,cCodVol,aListBox),oDlg:End())
			DEFINE SBUTTON FROM 220, 290 TYPE 2 OF oDlg ENABLE ACTION oDlg:End()

			@ 220,10 SAY STR0058 SIZE 100,8 OF oDlg PIXEL // [F6] Estornar Item

		Else
			DEFINE MSDIALOG oDlg TITLE cTitulo FROM  170,080 TO 550,735 PIXEL

			@ 07,10 SAY STR0032 SIZE 50,8 OF oDlg PIXEL // Quantidade
			@ 05,60 MSGET oQtde VAR nQtde SIZE 40,10 OF oDlg PICTURE '@E 99999,999.99' PIXEL

			@ 23,10 SAY STR0045 SIZE 50,8 OF oDlg PIXEL // Código do Produto
			@ 22,60 MSGET oCodPro VAR cCodPro PICTURE '@!' VALID Iif(!Empty(cCodPro),WMA390VPLS(oListBox,cCarga,cPedido,cCodVol,@cCodPro,@cLote,@cSubLot,nQtde,@cRastro,1,oQtde),.T.) F3 'SB1' SIZE 127,10 OF oDlg PIXEL

			@ 38,09 TO 173, 319 LABEL '' OF oDlg PIXEL
			@ 43,12 LISTBOX oListBox VAR cVar FIELDS HEADER STR0057,STR0031,STR0032 SIZE 304,126 PIXEL // Código, Descrição, Quantidade

			oListBox:SetArray(aListBox)
			oListBox:bLine:={||{ aListBox[oListBox:nAt,IMCODPRO],;
										aListBox[oListBox:nAt,IMDESPRO],;
										Transform(aListBox[oListBox:nAt,IMQUANT],cPictCBar)}}

			DEFINE SBUTTON FROM 175, 260 TYPE 1 OF oDlg ENABLE ACTION (WMA390Grv(1,cCarga,cPedido,cCodVol,aListBox),oDlg:End())
			DEFINE SBUTTON FROM 175, 290 TYPE 2 OF oDlg ENABLE ACTION oDlg:End()

			@ 175,10 SAY STR0058 SIZE 100,8 OF oDlg PIXEL // [F6] Estornar Item
		EndIf

		ACTIVATE MSDIALOG oDlg

	EndIf

	SetKey(VK_F6,Nil)

	oModel:DeActivate()
	oModel:Activate()
	oView:Refresh()
Return

//--------------------------------------------------------------------------//
//---------------------Validação de produto/lote/sublote--------------------//
//--------------------------------------------------------------------------//
Function WMA390VPLS(oListBox,cCarga,cPedido,cCodVol,cProduto,cLote,cSubLote,nQtde,cRastro,nCampo,oQtde)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local aEtiqueta  := {}
Local nTotEmba   := 0
Local nTotSepa   := 0
Local nPos       := 0
Local aProdutos  := {}

Default cProduto := Space(Len(SB1->B1_CODBAR))
Default cLote    := Space(Len(DCT->DCT_LOTE))
Default cSubLote := Space(Len(DCT->DCT_SUBLOT))

	If !Empty(cProduto)
		If nCampo == 1
			aEtiqueta := CBRetEtiEAN(cProduto)
			If Len(aEtiqueta) > 0
				cProduto := aEtiqueta[1]
				cLote    := Padr(aEtiqueta[3],Len(DCT->DCT_LOTE))
				If __lCodBar .Or. __lCBRETEAN
					nQtde := aEtiqueta[2] * nQtde
				EndIf
			Else
				aEtiqueta := CBRetEti(cProduto, '01')
				If Len(aEtiqueta) > 0
					cProduto := aEtiqueta[1]
					nQtde    := aEtiqueta[2] * nQtde
					cLote    := Padr(aEtiqueta[16],Len(DCT->DCT_LOTE))
					cSubLote := Padr(aEtiqueta[17],Len(DCT->DCT_SUBLOT))
				EndIf
			EndIf
			If Empty(aEtiqueta)
				Aviso(STR0034, STR0045 + ' ' +STR0046, {STR0086}) // Montagem de Volume // Código do produto // inválido // OK
				lRet := .F.
			EndIf
		EndIf

		If lRet
			cRastro := Posicione('SB1', 1, xFilial('SB1')+cProduto, 'B1_RASTRO')

			// Se o campo é Produto e rastro é por Lote ou SubLote retorna .T. para que o usuário forneça as outras informações
			// Se o campo é Lote e rastro é por SubLote retorna .T. para que o usuário forneça o SubLote
			If !Empty(cRastro) .And. lRasLot
				If nCampo == 1 .And. cRastro $ 'L|S'
					Return .T.
				ElseIf nCampo == 2 .And. cRastro $ 'S'
					Return .T.
				EndIf
			EndIf

			DCT->(DbSetOrder(1)) // DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
			If DCT->(DbSeek(xFilial('DCT')+cCarga+cPedido+cProduto+cLote+cSubLote))
				While DCT->(!Eof()) .AND. (xFilial('DCT')+cCarga+cPedido+cProduto+cLote+cSubLote == DCT->DCT_FILIAL+DCT->DCT_CARGA+DCT->DCT_PEDIDO+DCT->DCT_CODPRO+DCT->DCT_LOTE+DCT->DCT_SUBLOT)
					nTotSepa += DCT->DCT_QTSEPA
					nTotEmba += DCT->DCT_QTEMBA
					DCT->(DbSkip())
				EndDo
			ElseIf DCT->(DbSeek(xFilial('DCT')+cCarga+cPedido+cProduto)) .And. !lRasLot
				While DCT->(!Eof()) .AND. (xFilial('DCT')+cCarga+cPedido+cProduto == DCT->DCT_FILIAL+DCT->DCT_CARGA+DCT->DCT_PEDIDO+DCT->DCT_CODPRO)
					nTotSepa += DCT->DCT_QTSEPA
					nTotEmba += DCT->DCT_QTEMBA
					DCT->(DbSkip())
				EndDo
			Else
				Aviso(STR0034, STR0060, {STR0086}) // Montagem de Volume // Produto não pertence ao documento // OK
				lRet     := .F.
				cProduto := Space(Len(SB1->B1_COD))
				cLote    := Space(Len(DCT->DCT_LOTE))
				cSubLote := Space(Len(DCT->DCT_SUBLOT))
			EndIf

			If lRet .And. nTotEmba+nQtde > nTotSepa
				Aviso(STR0034, STR0044, {STR0086}) // Montagem de Volume // Quantidade para este produto superior a quantidade separada // OK
				lRet := .F.
			EndIf


			If lRet
				If lRasLot
					nPos := AScan(aListBox,{|x|x[1]+x[3]+x[4] == cProduto+cLote+cSubLote})
				Else
					nPos := AScan(aListBox,{|x|x[1] == cProduto})
				EndIf

				If nPos == 0
					If Len(aListBox) == 1 .And. Empty(aListBox[1,1])
						nPos := 1
					Else
						AAdd(aListBox, Array(5))
						nPos := Len(aListBox)
					EndIf

					aListBox[nPos,IMCODPRO] := cProduto
					aListBox[nPos,IMDESPRO] := Posicione('SB1',1,xFilial('SB1')+cProduto,'B1_DESC')
					aListBox[nPos,IMLOTE]   := cLote
					aListBox[nPos,IMSUBLOT] := cSubLote
					aListBox[nPos,IMQUANT]  := 0
				EndIf

				If (aListBox[nPos,IMQUANT]+nTotEmba+nQtde > nTotSepa)
					Aviso(STR0034, STR0044, {STR0086}) // Quantidade para este produto superior a quantidade separada // OK
					lRet := .F.
				EndIf

				If lRet
					aListBox[nPos,IMQUANT] += nQtde
					oListBox:SetArray( aListBox )

					If lRasLot
						oListBox:bLine:={||{ aListBox[oListBox:nAt,IMCODPRO],;
													aListBox[oListBox:nAt,IMDESPRO],;
													aListBox[oListBox:nAt,IMLOTE],;
													aListBox[oListBox:nAt,IMSUBLOT],;
													Transform(aListBox[oListBox:nAt,IMQUANT],PesqPictQt("DCT_CODPRO",Len(DCT->DCT_CODPRO)))}}
					Else
						oListBox:bLine:={||{ aListBox[oListBox:nAt,IMCODPRO],;
													aListBox[oListBox:nAt,IMDESPRO],;
													Transform(aListBox[oListBox:nAt,IMQUANT],PesqPictQt("DCT_CODPRO",Len(DCT->DCT_CODPRO)))}}
					EndIf

					nQtde    := 0
					cProduto := Space(Len(SB1->B1_COD))
					cLote    := Space(Len(DCT->DCT_LOTE))
					cSubLote := Space(Len(DCT->DCT_SUBLOT))
					cRastro  := ''
					oListBox:Refresh()
					oQtde:SetFocus()
				EndIf
			EndIf
		EndIf
	Else
		lRet := .F.
	EndIf

	RestArea(aAreaAnt)
Return lRet

//------------------------------------------------------------------------------//
//---------------------Estorno de Item na Montagem de Volume--------------------//
//------------------------------------------------------------------------------//
Static Function EstItem()
	If QtdComp(Len(aListBox)) > QtdComp(0)
		If Aviso(STR0089, STR0090 + ' ' +AllTrim(aListBox[oListBox:nAt,1])+'?',{STR0006,STR0007}) == 1 // Estornar Item // Confirma estorno do item // Sim // Não
			ADel(aListBox,oListBox:nAt)
			ASize(aListBox,Len(aListBox)-1)
			oListBox:nAt := 1
			oListBox:Refresh()
		EndIf
	EndIf
Return

//-------------------------------------------------------------------------------------------------//
//---------------------Grava o Volume, os Itens do Volume, atualiza Quantidades--------------------//
//---------------------e Status do Processo de Embalagem da Carga/Pedido na DCS--------------------//
//-------------------------------------------------------------------------------------------------//
Function WMA390Grv(nAcao,cCarga,cPedido,cVolume,aProdutos)
Local nX          := 0
Local nY          := 0
Local lRet        := .F.
Local nQtdEmb     := 0 // Quantidade que será embalada no DCV corrente
Local nQtdRes     := 0 // Quantidade que resta a ser embalada
Local nSaldo      := 0
Local nQtdVol     := 0
Local cLocImp     := Space(Len(CB5->CB5_CODIGO))
Local lLocImp     := .T.
Local nTotLote    := 0
Local nQtdTotEmb  := 0
Local lRasLot     := (AllTrim(SuperGetMV('MV_RASTRO',.F.,'N')) == 'S') .And. SuperGetMV('MV_WMSLOTE',.F.,.F.)
Local cQuery      := ''
Local cAliasDCT   := ''
Local cAliasSC9   := ''
Local cAliasDCU   := ''
Local cAliasDCV   := ''

Default cCarga    := ''
Default cPedido   := ''
Default cVolume   := ''
Default aProdutos := {}
Default nAcao     := 1

	DCS->(DbSetOrder(1)) // DCS_FILIAL+DCS_CARGA+DCS_PEDIDO+DCS_STATUS
	DCT->(DbSetOrder(1)) // DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT+DCT_IDDCF
	DCV->(DbSetOrder(2)) // DCV_FILIAL+DCV_CODPRO+DCV_IDDCF+DCV_SEQUEN

	While !LockByName(Iif(nAcao==1,'WMSA390','WMSV080'),.F.,.F. )
		Sleep(50)
		nX++
		If nX > 200
			Return ( .F. )
		EndIf
	EndDo

	Begin Transaction

		DCU->(DbSetOrder(2)) // DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODVOL
		If DCU->(!DbSeek(xFilial('DCU')+cCarga+cPedido+cVolume))
			RecLock('DCU',.T.)
			DCU->DCU_FILIAL := xFilial('DCU')
			DCU->DCU_CARGA  := cCarga
			DCU->DCU_PEDIDO := cPedido
			DCU->DCU_CODVOL := cVolume
			DCU->DCU_OPERAD := __CUSERID
			DCU->DCU_IMPETI := '0'
			MsUnLock()
		EndIf

		For nY := 1  To Len(aProdutos)

			nQtdRes  := aProdutos[nY,5]

			cQuery := "SELECT DCT_CARGA, DCT_PEDIDO, DCT_LOTE, DCT_SUBLOT, DCT_QTSEPA, DCT_QTEMBA, DCT_IDDCF, DCT.R_E_C_N_O_ RECNODCT"
			cQuery += " FROM "+RetSqlName('DCT')+" DCT"
			cQuery += " WHERE DCT_FILIAL  = '"+xFilial('DCT')+"'"
			cQuery +=      " AND DCT_CARGA  = '"+cCarga+"'"
			cQuery +=      " AND DCT_PEDIDO = '"+cPedido+"'"
			cQuery +=      " AND DCT_CODPRO = '"+aProdutos[nY,1]+"'"
			If lRasLot
				cQuery +=   " AND DCT_LOTE   = '"+aProdutos[nY,3]+"'"
				cQuery +=   " AND DCT_SUBLOT = '"+aProdutos[nY,4]+"'"
			EndIf
			cQuery +=      " AND DCT_STATUS <> '3'"
			cQuery +=      " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasDCT := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCT,.F.,.T.)

			While (cAliasDCT)->(!Eof()) .AND. QtdComp(nQtdRes) > 0

				nTotLote := 0
				nSaldo   := (cAliasDCT)->DCT_QTSEPA - (cAliasDCT)->DCT_QTEMBA
				If QtdComp(nQtdRes) > QtdComp(nSaldo)
					nQtdEmb := nSaldo
				Else
					nQtdEmb := nQtdRes
				EndIf
				nQtdRes -= nQtdEmb

				cQuery := "SELECT C9_SEQUEN, SUM(C9_QTDLIB) AS SOMASC9" // O SUM para quando se está trabalhando com carga
				cQuery += " FROM "+RetSqlName('SC9')+" SC9"
				cQuery += " WHERE C9_FILIAL   = '"+xFilial('SC9')+"'"
				If !(Empty(cCarga))
					cQuery +=   " AND C9_CARGA  = '"+(cAliasDCT)->DCT_CARGA+"'"
				EndIf
				cQuery +=      " AND C9_PEDIDO   = '"+(cAliasDCT)->DCT_PEDIDO+"'"
				cQuery +=      " AND C9_PRODUTO = '"+aProdutos[nY,1]+"'"
				cQuery +=      " AND C9_LOTECTL = '"+(cAliasDCT)->DCT_LOTE+"'"
				cQuery +=      " AND C9_NUMLOTE = '"+(cAliasDCT)->DCT_SUBLOT+"'"
				cQuery +=      " AND C9_BLWMS   = '01'"
				cQuery +=      " AND C9_IDDCF   = '"+(cAliasDCT)->DCT_IDDCF+"'"
				cQuery +=      " AND D_E_L_E_T_ = ' '"
				cQuery +=      " GROUP BY C9_SEQUEN"
				cQuery +=      " ORDER BY C9_SEQUEN"
				cQuery := ChangeQuery(cQuery)
				cAliasSC9 := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)

				While (cAliasSC9)->(!Eof()) .AND. QtdComp(nQtdEmb) > 0
					// É preciso descontar a quantidade embalada em volumes anteriores
					cQuery := "SELECT SUM(DCV_QUANT) AS SOMADCV"
					cQuery += " FROM "+RetSqlName('DCV')+" DCV"
					cQuery += " WHERE DCV_FILIAL = '"+xFilial('DCV')+"'"
					cQuery +=   " AND DCV_CODPRO = '"+aProdutos[nY,1]+"'"
					cQuery +=   " AND DCV_LOTE   = '"+(cAliasDCT)->DCT_LOTE+"'"
					cQuery +=   " AND DCV_SUBLOT = '"+(cAliasDCT)->DCT_SUBLOT+"'"
					cQuery +=   " AND DCV_IDDCF  = '"+(cAliasDCT)->DCT_IDDCF+"'"
					cQuery +=   " AND DCV_SEQUEN = '"+(cAliasSC9)->C9_SEQUEN+"'"
					cQuery +=   " AND DCV_STATUS <> '1'"
					cQuery +=   " AND D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasDCV := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)

					// Se a Quantidade a embalar for maior que o item liberado varre as outras sequencias do pedido
					If QtdComp(nQtdEmb) >  QtdComp((cAliasSC9)->SOMASC9 - (cAliasDCV)->SOMADCV)
						nQtdVol := (cAliasSC9)->SOMASC9 - (cAliasDCV)->SOMADCV
					Else
						nQtdVol := nQtdEmb
					EndIf

					If QtdComp(nQtdVol) == 0
						(cAliasSC9)->(DbSkip())
						Loop
					EndIf

					DCV->(DbSetOrder(1))
					If DCV->(!DbSeek(xFilial('DCV')+cVolume+aProdutos[nY,1]+(cAliasDCT)->DCT_LOTE+(cAliasDCT)->DCT_SUBLOT+(cAliasDCT)->DCT_IDDCF+(cAliasSC9)->C9_SEQUEN))
						RecLock('DCV',.T.)
						DCV->DCV_FILIAL := xFilial('DCV')
						DCV->DCV_CODVOL := cVolume
						DCV->DCV_CODPRO := aProdutos[nY,1]
						DCV->DCV_LOTE   := (cAliasDCT)->DCT_LOTE
						DCV->DCV_SUBLOT := (cAliasDCT)->DCT_SUBLOT
						DCV->DCV_SEQUEN := (cAliasSC9)->C9_SEQUEN
						DCV->DCV_QUANT  := nQtdVol
						DCV->DCV_IDDCF  := (cAliasDCT)->DCT_IDDCF
						DCV->DCV_STATUS := "0" // Não Liberado
						MsUnlock()
					Else
						RecLock('DCV',.F.)
						DCV->DCV_QUANT  += nQtdVol
						MsUnlock()
					EndIf
					nQtdEmb    -= nQtdVol
					nTotLote   += nQtdVol
					nQtdTotEmb += nQtdVol
					(cAliasSC9)->(DbSkip())
					(cAliasDCV)->(DbCloseArea())
				EndDo

				DCT->(DbGoTo((cAliasDCT)->RECNODCT))
				RecLock('DCT',.F.)
				DCT->DCT_QTEMBA += nTotLote
				If DCT->DCT_QTEMBA == DCT->DCT_QTSEPA
					DCT->DCT_STATUS := "3" // Finalizado
				Else
					DCT->DCT_STATUS := "2" // Em Andamento
				EndIf
				lRet := .T.
				MsUnlock()
				(cAliasDCT)->(DbSkip())
				(cAliasSC9)->(DbCloseArea())
			EndDo

			(cAliasDCT)->(DbCloseArea())
		Next

		If lRet
			If DCS->(DbSeek(xFilial('DCS')+cCarga+cPedido))
				RecLock('DCS',.F.)
				DCS->DCS_QTEMBA += nQtdTotEmb
				If DCS->DCS_QTEMBA == DCS->DCS_QTSEPA .And. VldFinVol(cCarga,cPedido)
					DCS->DCS_STATUS := "3" // Finalizado
				Else
					DCS->DCS_STATUS := "2" // Em Andamento
				EndIf
				MsUnlock()
			EndIf

			// Atualização do Status da DCV para Liberado
			If DCS->DCS_STATUS == "3"
				DCU->(DbSetOrder(2))
				If DCU->(DbSeek(xFilial('DCU')+cCarga+cPedido))
					While DCU->(!Eof()) .And. (DCU->(DCU_FILIAL+DCU_CARGA+DCU_PEDIDO) == xFilial("DCU")+cCarga+cPedido)
						DCV->(DbSetOrder(1))
						If DCV->(DbSeek(xFilial('DCV')+DCU->DCU_CODVOL))
							While DCV->(!Eof()) .And. (DCV->(DCV_FILIAL+DCV->DCV_CODVOL)  == xFilial("DCV")+DCU->DCU_CODVOL)
								RecLock('DCV',.F.)
								DCV->DCV_STATUS := "1" // Liberado
								MsUnlock()
								DCV->(DbSkip())
							EndDo
						EndIf
						DCU->(DbSkip())
					EndDo
					SC9->(DbSetOrder(9))
					DCT->(DbSetOrder(1))
					If DCT->(DbSeek(xFilial('DCT')+cCarga+cPedido))
						While DCT->(!Eof()) .And. (DCT->(DCT_FILIAL+DCT_CARGA+DCT_PEDIDO) == xFilial('DCT')+cCarga+cPedido)
							RecLock('DCT',.F.)
							DCT->DCT_QTLIBE := DCT->DCT_QTEMBA
							MsUnlock()
							If SC9->(MsSeek(xFilial('SC9')+DCT->DCT_IDDCF))
								While SC9->(!Eof()) .And. (SC9->(C9_FILIAL+C9_IDDCF) == xFilial('SC9')+DCT->DCT_IDDCF)
									RecLock('SC9',.F.)
									SC9->C9_BLWMS := "05"
									MsUnlock()
									SC9->(DbSkip())
								EndDo
							EndIf
							DCT->(DbSkip())
						EndDo
					EndIf
				EndIf
			EndIf
		EndIf
		If !lRet
			DisarmTransaction()
		EndIf
	End Transaction

	If nAcao == 1
		UnLockByName('WMSA390',.F.,.F.)
	ElseIf nAcao == 2
		UnLockByName('WMSV080',.F.,.F.)
	EndIf

	If DCS->DCS_STATUS == "3" .And. nAcao == 1
		// Pergunta se será feita a impressão da Etiqueta
		If MsgYesNo(STR0033,STR0028) // Deseja imprimir as etiquetas de Volume?
			If Empty(SuperGetMV('MV_WMSLOCI',.F.,''))

				DEFINE MSDIALOG oDlgLI TITLE STR0040 From 50,50 to 120,280 PIXEL // Informe local da impressão
				@ 06,05 SAY STR0041 SIZE 50,8 OF oDlgLI PIXEL // Local de Impressão:
				@ 05,60 MSGET oGetLI VAR cLocImp F3 'CB5' SIZE 50,06 WHEN .T. PICTURE '@!' OF oDlgLI PIXEL
				DEFINE SBUTTON FROM 21,083 TYPE 1 ACTION (nOpcLI := 1,oDlgLI:End()) ENABLE Of oDlgLI
				ACTIVATE DIALOG oDlgLI CENTERED

				If !CB5SetImp(cLocImp,IsTelNet())
					Alert(STR0042,STR0028,.t.,3000,2) // Local de impressao invalido!
					lLocImp := .F.
				EndIf

			ElseIf !CB5SetImp(CBRLocImp('MV_WMSLOCI'),IsTelNet())
				Alert(STR0042,STR0028,.t.,3000,2) // Local de impressao invalido!
				lLocImp := .F.
			EndIf
			If lLocImp

				cQuery := "SELECT DCU_CODVOL"
				cQuery +=  " FROM "+RetSqlName('DCU')+" DCU"
				cQuery += " WHERE DCU_FILIAL = '"+xFilial('DCU')+"'"
				cQuery +=   " AND DCU_CARGA  = '"+DCS->DCS_CARGA+"'"
				cQuery +=   " AND DCU_PEDIDO = '"+DCS->DCS_PEDIDO+"'"
				cQuery +=   " AND DCU_IMPETI = '0'"
				cQuery +=   " AND DCU.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasDCU := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCU,.F.,.T.)

				While (cAliasDCU)->(!Eof())
					U_WMSR410A((cAliasDCU)->DCU_CODVOL,.T.)
					(cAliasDCU)->(DbSkip())
				EndDo

				(cAliasDCU)->(DbCloseArea())

				MSCBCLOSEPRINTER()

			EndIf
		EndIf
	ElseIf DCS->DCS_STATUS == "3" .And. nAcao == 2
		lFim := .T.
	EndIf
Return lRet

//--------------------------------------------------------------------------------//
//---------------------Liberação dos Itens Embalados do Pedido--------------------//
//--------------------------------------------------------------------------------//
Static Function Wma390LibP(oView,oModel)
Local lRet      := .T.
Local cCarga    := oView:GetModel('A390DCT'):GetValue('DCT_CARGA')
Local cPedido   := oView:GetModel('A390DCT'):GetValue('DCT_PEDIDO')
Local cProduto  := oView:GetModel('A390DCT'):GetValue('DCT_CODPRO')
Local cLote     := oView:GetModel('A390DCT'):GetValue('DCT_LOTE')
Local cSubLote  := oView:GetModel('A390DCT'):GetValue('DCT_SUBLOT')
Local nQtdEmb   := oView:GetModel('A390DCT'):GetValue('DCT_QTEMBA')
Local nQtdLib   := oView:GetModel('A390DCT'):GetValue('DCT_QTLIBE')
Local cIDDCF    := oView:GetModel('A390DCT'):GetValue('DCT_IDDCF')
Local cMsg      := ''
Local cQuery    := ''
Local cAliasQry := ''
Local cSeqSC9   := ''

	If oView:AFOLDERS[1][5]:NOPTION <> 1
		oView:AFOLDERS[1][5]:NOPTION := 1
		Aviso(STR0063,STR0061,{'OK'}) // Selecione o Item do Pedido que deseja ser liberado
		lRet := .F.
	EndIf

	If lRet
		If nQtdEmb == 0
			Aviso(STR0063,STR0072,{'OK'}) // O Item selecionado não foi embalado!
			lRet := .F.
		ElseIf nQtdEmb == nQtdLib
			Aviso(STR0063,STR0038+AllTrim(cProduto)+STR0062,{'OK'}) // O Produto: '#####' já foi liberado de acordo com a quantidade embalada!
			lRet := .F.
		Else
			nQtdEmb := nQtdEmb - nQtdLib
			cMsg := Chr( 13 ) + Chr( 13 )
			cMsg += STR0068 + cProduto + Chr( 13 )             // Produto: '#####'
			cMsg += STR0069 + CValToChar(nQtdEmb) + Chr( 13 )  // Quantidade: '#####'
			cMsg += STR0070 + cIDDCF                           // Sequência: '#####'

			If !MsgYesNo(STR0073+cMsg,STR0063) // Confirma a liberação parcial?
				lRet := .F.
			EndIf
		EndIf
	EndIf

	If lRet
		Begin Transaction
			cQuery := "SELECT DCU_CODVOL, DCV_CODPRO, DCV_LOTE, DCV_SUBLOT, DCV_QUANT, DCU_CARGA, DCU_PEDIDO, DCF_SERIE, DCF_SERVIC, DCF_LOCAL, DCF_ENDER, DCF_ID"
			cQuery += " FROM "+RetSqlName('DCU')+" DCU, "+RetSqlName('DCV')+" DCV, "+RetSqlName('DCF')+" DCF"
			cQuery += "  WHERE DCU_FILIAL     = '"+xFilial('DCU')+"'"
			cQuery +=      " AND DCV_FILIAL     = '"+xFilial('DCV')+"'"
			cQuery +=      " AND DCF_FILIAL     = '"+xFilial('DCF')+"'"
			cQuery +=      " AND DCU_CARGA      = '"+cCarga+"'"
			cQuery +=      " AND DCU_PEDIDO     = '"+cPedido+"'"
			cQuery +=      " AND DCV_CODPRO     = '"+cProduto+"'"
			cQuery +=      " AND DCV_LOTE       = '"+cLote+"'"
			cQuery +=      " AND DCV_SUBLOT     = '"+cSubLote+"'"
			cQuery +=      " AND DCV_IDDCF      = '"+cIDDCF+"'"
			cQuery +=      " AND DCU_CODVOL     = DCV_CODVOL"
			cQuery +=      " AND DCV_IDDCF      = DCF_ID"
			cQuery +=      " AND DCV_STATUS    <> '1'"
			cQuery +=      " AND DCU.D_E_L_E_T_ = ' '"
			cQuery +=      " AND DCV.D_E_L_E_T_ = ' '"
			cQuery +=      " AND DCF.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)

			lRet := WmsDivSC9((cAliasQry)->DCU_CARGA,(cAliasQry)->DCU_PEDIDO,(cAliasQry)->DCF_SERIE,(cAliasQry)->DCV_CODPRO,(cAliasQry)->DCF_SERVIC,(cAliasQry)->DCV_LOTE,(cAliasQry)->DCV_SUBLOT,Nil,(cAliasQry)->DCV_QUANT,,(cAliasQry)->DCF_LOCAL,(cAliasQry)->DCF_ENDER,(cAliasQry)->DCF_ID,.T.,,,,,,@cSeqSC9)

			While (cAliasQry)->(!Eof())
				If DCV->(DbSeek(xFilial('DCV')+(cAliasQry)->DCU_CODVOL))
					While DCV->(!Eof()) .And. DCV->(DCV_FILIAL+DCV_CODVOL) == xFilial('DCV')+(cAliasQry)->DCU_CODVOL
						RecLock('DCV',.F.)
						DCV->DCV_STATUS := "1" // Liberado
						If !Empty(cSeqSC9)
							DCV->DCV_SEQUEN := cSeqSC9
						EndIf
						MsUnlock()
						DCV->(DbSkip())
					EndDo
				EndIf
				(cAliasQry)->(DbSkip())
			EndDo

			DCT->(DbSetOrder(1)) // DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT+DCT_IDDCF
			If DCT->(DbSeek(xFilial('DCT')+cCarga+cPedido+cProduto+cLote+cSubLote+cIDDCF))
				RecLock('DCT',.F.)
				DCT->DCT_QTLIBE += nQtdEmb
				MsUnlock()
			EndIf

			If !lRet
				DisarmTransaction()
			EndIf
			(cAliasQry)->(DbCloseArea())
		End Transaction
		If lRet
			Aviso(STR0063,STR0091,{STR0086}) // Liberação Parcial // Volumes liberados com sucesso // OK
			oModel:DeActivate()
			oModel:Activate()
			oView:Refresh()
		EndIf
	EndIf
Return

//---------------------------------------------------------------------------------------//
//---------------------Função que chama o Estorno dos Itens do Volume--------------------//
//-----------------quando o usuário está utilizando o sistema via Desktop----------------//
//---------------------------------------------------------------------------------------//
Function WmA390Esto(nAcao,oView,oModel)
Local lRet      := .T.
Local aVols     := {}
Local cCarga    := oView:GetModel('A390DCS'):GetValue('DCS_CARGA')
Local cPedido   := oView:GetModel('A390DCS'):GetValue('DCS_PEDIDO')
Local cCodVol   := ''
Local cProduto  := ''
Local cLote     := ''
Local cSubLote  := ''
	If nAcao == 1 // Estornar Volume
		If oView:AFOLDERS[1][5]:NOPTION <> 2
			oView:AFOLDERS[1][5]:NOPTION := 2
			Aviso(STR0002,STR0001,{'OK'}) // Selecione o volume a ser estornado
			lRet := .F.
		Else
			cCarga  := oView:GetModel('A390DCU'):GetValue('DCU_CARGA')
			cPedido := oView:GetModel('A390DCU'):GetValue('DCU_PEDIDO')
			cCodVol := oView:GetModel('A390DCU'):GetValue('DCU_CODVOL')
			lRet    := Iif(Aviso(STR0002,STR0003 +AllTrim(cCodVol)+'?',{STR0006,STR0007}) == 1,.T.,.F.) // Deseja estornar os itens embalados no volume: '#####'?
		EndIf

	ElseIf nAcao == 2 // Estornar Documento
		If oView:AFOLDERS[1][5]:NOPTION <> 2
			oView:AFOLDERS[1][5]:NOPTION := 2
		EndIf
		lRet := Iif(Aviso(STR0002,STR0005,{STR0006,STR0007}) == 1,.T.,.F.) // Deseja estornar todos os itens embalados de todos volumes do Pedido?

	ElseIf nAcao == 3 // Estornar Produto Volume
		If oView:AFOLDERS[1][5]:NOPTION <> 2
			oView:AFOLDERS[1][5]:NOPTION := 2
			Aviso(STR0002,STR0001,{'OK'}) // Selecione o produto a ser estornado
			lRet := .F.
		Else
			cCarga   := oView:GetModel('A390DCU'):GetValue('DCU_CARGA')
			cPedido  := oView:GetModel('A390DCU'):GetValue('DCU_PEDIDO')
			cCodVol  := oView:GetModel('A390DCU'):GetValue('DCU_CODVOL')
			cProduto := oView:GetModel('A390DCV'):GetValue('DCV_CODPRO')
			cLote    := oView:GetModel('A390DCV'):GetValue('DCV_LOTE')
			cSubLote := oView:GetModel('A390DCV'):GetValue('DCV_SUBLOT')
			lRet     := Iif(Aviso(STR0009,STR0010+AllTrim(cProduto)+' '+STR0011,{STR0006,STR0007}) == 1,.T.,.F.) // Deseja Excluir Produto: '#####' do Processo de Embalagem?
		EndIf
	EndIf
	If lRet
		WmA390GrvE(nAcao,cCarga,cPedido,cCodVol,cProduto,cLote,cSubLote,aVols)

		If !Empty(aVols)
			If nAcao == 1
				Aviso(STR0002,STR0092,{STR0086}) // Estornar Embalagem // O Volume não foi estornado, pois possui item faturado! // OK
			ElseIf nAcao == 2
				TmsMsgErr(aVols,STR0067) // Os Volumes abaixo não foram estornados, pois possuem item faturado!
			ElseIf nAcao == 3
				Aviso(STR0002,STR0093,{STR0086}) // Estornar Embalagem // O Item do volume não foi estornado, pois já está faturado! // OK
			EndIf
		EndIf

		oModel:DeActivate()
		oModel:Activate()
		oView:Refresh()
	EndIf
Return

//-------------------------------------------------------------------//
//---------------------Estorno de Itens do Volume--------------------//
//-------------------------------------------------------------------//
Function WmA390GrvE(nAcao,cCarga,cPedido,cCodVol,cProduto,cLote,cSubLote,aVols)
Local cQuery    := ''
Local cAliasQry := ''
Local nTotPrd   := 0
Local cStatus   := ''
Local cChave    := ''
Local nNewSC9   := 0

Default aVols    := {}

	// ----------nAcao-----------
	// [1] - Estornar Volume
	// [2] - Estornar Documento
	// [3] - Estornar Produto Volume

	cQuery := "SELECT DCV_CODVOL, DCV.R_E_C_N_O_ RECNODCV, C9_NFISCAL, SC9.R_E_C_N_O_ RECNOSC9"
	cQuery += " FROM "+RetSqlName('DCU')+" DCU, "+RetSqlName('DCV')+" DCV, "+RetSqlName('SC9')+" SC9"
	cQuery += "  WHERE DCU_FILIAL      = '"+xFilial('DCU')+"'"
	cQuery +=      " AND DCV_FILIAL = '"+xFilial('DCV')+"'"
	cQuery +=      " AND C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=      " AND DCU_CARGA  = '"+cCarga+"'"
	cQuery +=      " AND DCU_PEDIDO = '"+cPedido+"'"
	If nAcao == 1 .Or. nAcao == 3
		cQuery +=   " AND DCU_CODVOL = '"+cCodVol+"'"
	EndIf
	If nAcao == 3
		cQuery +=   " AND DCV_CODPRO = '"+cProduto+"'"
		cQuery +=   " AND DCV_LOTE   = '"+cLote+"'"
		cQuery +=   " AND DCV_SUBLOT = '"+cSubLote+"'"
	EndIf
	cQuery +=      " AND C9_CARGA   = '"+cCarga+"'"
	cQuery +=      " AND C9_PEDIDO  = '"+cPedido+"'"
	cQuery +=      " AND DCU_CODVOL = DCV_CODVOL"
	cQuery +=      " AND DCV_SEQUEN = C9_SEQUEN "
	cQuery +=      " AND DCV_IDDCF  = C9_IDDCF"
	cQuery +=      " AND DCU.D_E_L_E_T_ = ' '"
	cQuery +=      " AND DCV.D_E_L_E_T_ = ' '"
	cQuery +=      " AND SC9.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)

	Begin Transaction

		DCT->(DbSetOrder(1)) // DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
		DCV->(DbSetOrder(1)) // DCV_FILIAL+DCV_CODVOL+...
		DCU->(DbSetOrder(2)) // DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODVOL

		While (cAliasQry)->(!Eof())

			// Não permite estornar os volumes que possuem item faturado
			If !Empty((cAliasQry)->C9_NFISCAL)
				If AScan(aVols,{|x|x[1]==(cAliasQry)->DCV_CODVOL}) == 0
					AAdd(aVols,{(cAliasQry)->DCV_CODVOL})
				EndIf
				(cAliasQry)->(DbSkip())
				Loop
			EndIf

			DCV->(DbGoTo((cAliasQry)->(RECNODCV)))

			// Se o item já foi liberado precisa atualizar também a tabela de Pedidos Liberados (SC9) e Composição do Empenho (SDC)
			If DCV->DCV_STATUS == '1' // Liberado
				SC9->(DbGoTo((cAliasQry)->(RECNOSC9)))
				If nAcao == 2 // Se for estorno total, bloqueia a SC9 direto
					RecLock("SC9",.F.)
					SC9->C9_BLWMS := "01"
					MsUnlock()
				Else
					WmsDivSC9(SC9->C9_CARGA,SC9->C9_PEDIDO,SC9->C9_ITEM,SC9->C9_PRODUTO,SC9->C9_SERVIC,SC9->C9_LOTECTL,SC9->C9_NUMLOTE,SC9->C9_NUMSERI,DCV->DCV_QUANT,,SC9->C9_LOCAL,SC9->C9_ENDPAD,SC9->C9_IDDCF,.F.,,,SC9->(Recno()),.T.,,,.T.)
				EndIf
			EndIf

			nTotPrd += DCV->DCV_QUANT
			// Atualiza as quantidades e status dos Itens do Documento (DCT)
			DCT->(DbSeek(xFilial('DCT')+cCarga+cPedido+DCV->DCV_CODPRO+DCV->DCV_LOTE+DCV->DCV_SUBLOT+DCV->DCV_IDDCF))
			RecLock('DCT',.F.)
			DCT->DCT_QTEMBA -= DCV->DCV_QUANT
			DCT->DCT_QTLIBE := Iif(QtdComp(DCT->DCT_QTLIBE - DCV->DCV_QUANT) > QtdComp(0), (DCT->DCT_QTLIBE - DCV->DCV_QUANT), 0)
			DCT->DCT_STATUS := Iif(QtdComp(DCT->DCT_QTEMBA) <= QtdComp(0),'1','2')
			DCT->(MsUnlock())

			RecLock('DCV',.F.)
			DCV->(DbDelete())
			DCV->(MsUnlock())

			// Se não existirem mais itens no volume, deleta o volume
			If DCV->(!DbSeek(xFilial('DCV')+(cAliasQry)->DCV_CODVOL))
				If DCU->(DbSeek(xFilial('DCU')+cCarga+cPedido+(cAliasQry)->DCV_CODVOL))
					RecLock('DCU',.F.)
					DCU->(DbDelete())
					DCU->(MsUnlock())
				EndIf
			EndIf

			(cAliasQry)->(DbSkip())

		EndDo

		(cAliasQry)->(DbCloseArea())

		If QtdComp(nTotPrd) > QtdComp(0)
			// Se não existirem mais volumes para o documento, seta status "Não Iniciado"
			If DCU->(!DbSeek(xFilial('DCU')+cCarga+cPedido))
				cStatus := "1" // Não Iniciado
			Else
				cStatus := "2" // Em andamento
			EndIf

			// Atualiza quantidade embalada e status para o documento
			DCS->(DbSetOrder(1))
			If DCS->(DbSeek(xFilial('DCS')+cCarga+cPedido))
				RecLock('DCS',.F.)
				DCS->DCS_QTEMBA -= nTotPrd
				DCS->DCS_STATUS := cStatus
				DCS->(MsUnlock())
			EndIf
		EndIf
	End Transaction

Return

//-------------------------------------------------------------------//
// Valida se toda a quantidade liberada da carga/pedido foi embalada //
//-------------------------------------------------------------------//
Static Function VldFinVol(cCarga,cPedido)
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := ""
Local cStatProb := SuperGetMV('MV_RFSTPRO', .F., '2') //-- DB_STATUS indincando Atividade com Problemas
Local cStatInte := SuperGetMV('MV_RFSTINT', .F., '3') //-- DB_STATUS indincando Atividade Interrompida
Local cStatAExe := SuperGetMV('MV_RFSTAEX', .F., '4') //-- DB_STATUS indincando Atividade A Executar

	cQuery := "SELECT DISTINCT 1"
	cQuery +=  " FROM " + RetSqlName('DCF')
	cQuery += " WHERE DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=   " AND DCF_CARGA  = '"+cCarga+"'"
	cQuery +=   " AND DCF_DOCTO  = '"+cPedido+"'"
	cQuery +=   " AND DCF_STSERV IN ('1','2')"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	If !(cAliasQry)->(Eof())
		WmsMessage(STR0094,STR0048) // Ordens de servico pendentes de execucao para o documento. Montagem de volumes permanecera 'Em andamento'.
		lRet := .F.
	EndIf
	(cAliasQry)->(DbCloseArea())
	
	If lRet
		cQuery := "SELECT DISTINCT 1"
		cQuery +=  " FROM " + RetSqlName('SDB')
		cQuery += " WHERE DB_FILIAL  = '"+xFilial('SDB')+"'"
		cQuery +=   " AND DB_CARGA   = '"+cCarga+"'"
		cQuery +=   " AND DB_DOC     = '"+cPedido+"'"
		cQuery +=   " AND DB_STATUS  IN ('"+cStatProb+"','"+cStatInte+"','"+cStatAExe+"')"
		cQuery +=   " AND DB_ATUEST  = 'N'"
		cQuery +=   " AND DB_ESTORNO = ' '"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		If !(cAliasQry)->(Eof())
			WmsMessage(STR0095,STR0048) // Atividades de separacao pendentes de execucao para o documento. Montagem de volumes permanecera 'Em andamento'.
			lRet := .F.
		EndIf
		(cAliasQry)->(DbCloseArea())
	EndIf

RestArea(aAreaAnt)
Return lRet

//-------------------------------------------------------------------//
//--------- Ajuste do Dicionário de Perguntas do Relatório ----------//
//-------------------------------------------------------------------//
Static Function AjustaSX1()
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}
Local aTamSX3  := {}
Local lAtuSX1  := .F.
Local cPerg    := PadR('WMR420',Len(SX1->X1_GRUPO))
	SX1->(DbSetOrder(1))
	If SX1->(MsSeek(cPerg+'01', .F.))
		If Upper(AllTrim(SX1->X1_PERGUNT)) <>'CARGA DE ?'
			lAtuSX1 := .T.
			Do While !SX1->(Eof()) .And. cPerg == SX1->X1_GRUPO
				RecLock('SX1', .F.)
				SX1->(DbDelete())
				MsUnlock()
				SX1->(DbSkip())
			EndDo
		EndIf
	Else
		lAtuSX1 := .T.
	EndIf
	If lAtuSX1
		aTamSX3 := TamSX3("DCS_CARGA")
		aHelpPor := {'Carga inicial'}
		aHelpEng := {'Initial cargo'}
		aHelpSpa := {'Carga inicial'}
		PutSX1('WMR420','01','Carga De ?','¿De Carga ?','From Cargo ?','mv_ch1','C',aTamSX3[1],aTamSX3[2],0,'G','','','','N','mv_par01','','','',Space(aTamSX3[1]),'','','','','','','','','','','','',aHelpPor,aHelpEng,aHelpSpa)

		aHelpPor := {'Carga final'}
		aHelpEng := {'Final cargo'}
		aHelpSpa := {'Carga final'}
		PutSX1('WMR420','02','Carga Ate ?','¿A Carga ?','To Cargo ?','mv_ch2','C',aTamSX3[1],aTamSX3[2],0,'G','','','','N','mv_par02','','','',Replicate('Z',aTamSX3[1]),'','','','','','','','','','','','',aHelpPor,aHelpEng,aHelpSpa)

		aTamSX3 := TamSX3("DCS_PEDIDO")
		aHelpPor := {'Pedido inicial'}
		aHelpEng := {'Initial order'}
		aHelpSpa := {'Pedido inicial'}
		PutSX1('WMR420','03','Pedido De ?','¿De Pedido ?','From Order ?','mv_ch3','C',aTamSX3[1],aTamSX3[2],0,'G','','','','N','mv_par03','','','',Space(aTamSX3[1]),'','','','','','','','','','','','',aHelpPor,aHelpEng,aHelpSpa)

		aHelpPor := {'Pedido final'}
		aHelpEng := {'Final order'}
		aHelpSpa := {'Pedido final'}
		PutSX1('WMR420','04','Pedido Ate ?','¿A Pedido ?','To Order ?','mv_ch4','C',aTamSX3[1],aTamSX3[2],0,'G','','','','N','mv_par04','','','',Replicate('Z',aTamSX3[1]),'','','','','','','','','','','','',aHelpPor,aHelpEng,aHelpSpa)

		aHelpPor := {'Status do pedido na montagem de volumes'}
		aHelpEng := {'Order status in assembly volumes'}
		aHelpSpa := {'Estado del pedido en la montaje de volúmenes'}
		PutSX1('WMR420','05','Status ?','¿Estatus ?','Status ?','mv_ch5','N',1,0,1,'C','','','','N','mv_par05','Não Iniciado','No Iniciado','Not Started','','Em andamento','En proceso','In Progress','Finalizado','Finalizado','Concluded','Todos','Todos','All','','','',aHelpPor,aHelpEng,aHelpSpa)

		aHelpPor := {'Tipo de relatorio desejado'}
		aHelpEng := {'Type of report required'}
		aHelpSpa := {'Tipo de informe requerido'}
		PutSX1('WMR420','06','Relatorio ?','¿Informe ?','Report ?','mv_ch6','N',1,0,2,'C','','','','N','mv_par06','Analitico','Analitico','Detailed','','Sintetico','Sintetico','Summarized','','','','','','','','','',aHelpPor,aHelpEng,aHelpSpa)
	EndIf
Return Nil
