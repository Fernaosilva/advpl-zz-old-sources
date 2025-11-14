#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "WMSA391B.CH"

#DEFINE WMSA391B01 "WMSA391B01"
#DEFINE WMSA391B02 "WMSA391B02"
#DEFINE WMSA391B03 "WMSA391B03"
#DEFINE WMSA391B04 "WMSA391B04"

//-----------------------------------------------------
/*/{Protheus.doc} WMSA391B
Programa que contém as regras por volume da montagem de volume
@author felipe.m
@since 07/05/2015
@version 1.0
/*/
//-----------------------------------------------------
Function WMSA391B()
Return Nil
//-------------------------------------------------------------------//
//-------------------------Funcao MenuDEF----------------------------//
//-------------------------------------------------------------------//
Static Function MenuDef()
Local aRotina := {}
	ADD OPTION aRotina TITLE STR0001 ACTION "StaticCall(WMSA391B,Volume)"     OPERATION 3 ACCESS 0 // Montar Volume
	ADD OPTION aRotina TITLE STR0002 ACTION "StaticCall(WMSA391B,ImpVolume)"  OPERATION 9 ACCESS 0 // Imprimir Etiqueta
	ADD OPTION aRotina TITLE STR0011 ACTION "StaticCall(WMSA391B,ImpTodos)"   OPERATION 9 ACCESS 0 // Imprimir Todos
	ADD OPTION aRotina TITLE STR0003 ACTION "StaticCall(WMSA391B,EstVolume)"  OPERATION 4 ACCESS 0 // Estornar Volume
	If DCS->DCS_LIBPED == "6" // Liberação do volume pela montagem de volume
		ADD OPTION aRotina TITLE STR0004 ACTION "StaticCall(WMSA391B,LibVolume)" OPERATION 4 ACCESS 0 // Liberação Parcial Volume
	EndIf
Return aRotina
//-------------------------------------------------------------------//
//-------------------------Funcao ModelDef---------------------------//
//------------------Utilizado no Estorno do Volume-------------------//
//-------------------------------------------------------------------//
Static Function ModelDef()
Local oModel := MPFormModel():New('WMSA391B',{|oModel| BeforeCMdl(oModel) },{|oModel| ValidMdl(oModel)},{|oModel| CommitMdl(oModel)})
Local oStr1 := FWFormStruct(1,'DCU')
Local oStr2 := FWFormStruct(1,'DCV')
Local bStatus  := {||Iif(DCV->DCV_STATUS=="1",'BR_AMARELO',Iif(DCV->DCV_STATUS=="3",'BR_VERMELHO','BR_AZUL'))}

	oStr1:SetProperty('*',MODEL_FIELD_OBRIGAT,.F.)
	oStr2:SetProperty('*',MODEL_FIELD_OBRIGAT,.F.)

	// <cTitulo>,<cTooltip>,<cIdField>,<cTipo>,<nTamanho>,[nDecimal],[bValid],[bWhen],[aValues],[lObrigat],[bInit],<lKey>,[lNoUpd],[lVirtual],[cValid])
	oStr2:AddField("", "", 'DCV_VSTATUS', 'C', 11, 0,,,,,bStatus,,,.T.) // Status // Situação da montagem de volumes

	oModel:AddFields('A391DCU',,oStr1)
	oModel:AddGrid('A391DCV','A391DCU',oStr2)
	If !lLibParVol
		oModel:SetRelation('A391DCV', { { 'DCV_FILIAL', 'xFilial("DCV")' }, { 'DCV_CODMNT', 'DCU_CODMNT' }, { 'DCV_CARGA', 'DCU_CARGA' }, { 'DCV_PEDIDO', 'DCU_PEDIDO' }, { 'DCV_CODVOL', 'DCU_CODVOL' } }, DCV->(IndexKey(3)) )
	Else
		oModel:SetRelation('A391DCV', { { 'DCV_FILIAL', 'xFilial("DCV")' }, { 'DCV_CODVOL', 'DCU_CODVOL' } }, DCV->(IndexKey(1)) )
	EndIf

	oModel:GetModel('A391DCU'):SetOnlyView(.T.)

	oModel:SetVldActivate({|oModel| SetVldActv(oModel) })
	oModel:SetActivate({|oModel| SetActive(oModel) })
Return oModel
//-------------------------------------------------------------------//
//-------------------------Funcao ViewDef----------------------------//
//-------------------------------------------------------------------//
Static Function ViewDef()
Local oModel := ModelDef()
Local oView  := FWFormView():New()
Local oStr1  := FWFormStruct(2,'DCU')
Local oStr2  := FWFormStruct(2,'DCV')

	oStr1:SetProperty('*',MVC_VIEW_CANCHANGE,.F.)
	oStr2:SetProperty('*',MVC_VIEW_CANCHANGE,.F.)

	oStr2:AddField('DCV_VSTATUS', '01',"","", , 'GET', '@BMP', Nil, /*cLookUp*/,.F., /*cFolder*/, /*cGroup*/, /*aComboValues*/, /*nMaxLenCombo*/, /*cIniBrow*/, .T.) //Situação da montagem de volumes
	oStr2:RemoveField('DCV_STATUS')

	oView:SetModel(oModel)
	oView:AddField( 'VIEW_DCU', oStr1, 'A391DCU')
	oView:AddGrid( 'VIEW_DCV', oStr2, 'A391DCV')

	oView:CreateHorizontalBox( 'BOXDCU', 30)
	oView:CreateHorizontalBox( 'BOXDCV', 70)

	oView:EnableTitleView('VIEW_DCU', STR0005) // Volume
	oView:EnableTitleView('VIEW_DCV', STR0006) // Itens Volume

	oView:SetOwnerView('VIEW_DCU','BOXDCU')
	oView:SetOwnerView('VIEW_DCV','BOXDCV')
Return oView
//-------------------------------------------------------------------//
//--------------------Validação do modelo de dados-------------------//
//-------------------------------------------------------------------//
Static Function ValidMdl(oModel)
Local lRet := .T.
Local cQuery := ""
Local oModelDCV := oModel:GetModel("A391DCV")
Local cAliasQry := ""
Local oMntVol := Nil

	// Validação do Estorno por Documento
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. !IsInCallStack("LibVolume")
		oMntVol := WMSDTCMontagemVolume():New()
		oMntVol:SetCodMnt(DCU->DCU_CODMNT)
		oMntVol:SetCarga(DCU->DCU_CARGA)
		oMntVol:SetPedido(DCU->DCU_PEDIDO)
		oMntVol:LoadData()
		// Valida apenas quanto não 'Libera o estorno do volume' (DCS_LIBEST) 
		If oMntVol:GetLibEst() == "2"
			cQuery := " SELECT 1"
			cQuery +=   " FROM "+RetSqlName("DCV")+" DCV"
			cQuery +=  " INNER JOIN "+RetSqlName("SC9")+" SC9"
			cQuery +=     " ON SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
			cQuery +=    " AND DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
			If WmsCarga(DCU->DCU_CARGA)
				cQuery +=    " AND SC9.C9_CARGA = DCV.DCV_CARGA"
			EndIf
			cQuery +=    " AND SC9.C9_PEDIDO = DCV.DCV_PEDIDO"
			cQuery +=    " AND SC9.C9_ITEM = DCV.DCV_ITEM"
			cQuery +=    " AND SC9.C9_SEQUEN = DCV.DCV_SEQUEN"
			cQuery +=    " AND SC9.C9_PRODUTO = DCV.DCV_PRDORI"
			cQuery +=    " AND SC9.C9_NFISCAL <> ' '"
			cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
			cQuery +=  " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
			cQuery +=    " AND DCV.DCV_CODMNT = '"+DCU->DCU_CODMNT+"'"
			cQuery +=    " AND DCV.DCV_CARGA = '"+DCU->DCU_CARGA+"'"
			cQuery +=    " AND DCV.DCV_PEDIDO = '"+DCU->DCU_PEDIDO+"'"			
			cQuery +=    " AND DCV.DCV_CODVOL = '"+DCU->DCU_CODVOL+"'"
			cQuery +=    " AND DCV.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			If (cAliasQry)->(!Eof())
				oModel:SetErrorMessage("A391DCT", ,"A391DCT",,,STR0007,) // Volume não pode ser estornado, pois possui item faturado!
				lRet := .F.
			EndIf
			(cAliasQry)->(dbCloseArea())
		EndIf
		If lRet
			cQuery := " SELECT 1"
			cQuery +=   " FROM "+RetSqlName("D00")
			cQuery +=  " WHERE D00_FILIAL = '"+xFilial("D00")+"'"
			cQuery +=    " AND D00_CARGA = '"+DCU->DCU_CARGA+"'"
			cQuery +=    " AND D00_PEDIDO = '"+DCU->DCU_PEDIDO+"'"
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			If (cAliasQry)->(!Eof())
				oModel:SetErrorMessage("A391DCT", ,"A391DCT",,,STR0012,STR0013) // Documento não pode ser estornado, pois possui endereçamento! // Estorne primeiramente o endereçamento.
				lRet := .F.
			EndIf
			(cAliasQry)->(dbCloseArea())
			If oModelDCV:GetValue("DCV_STATUS",1) == "2"
				If DCS->DCS_LIBPED <> "6"
					oModel:SetErrorMessage("A391DCV", ,"A391DCV",,,STR0014,STR0015+"'"+DCS->DCS_LIBPED+"'.") // Documento não pode ser estornado, pois já foi endereçado! // Liberação está definida como DC5_LIBPED =
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
Return lRet
//-------------------------------------------------------------------//
//-----------------Impede a abertura do modelo-----------------------//
//-------------------------------------------------------------------//
Static Function SetVldActv(oModel)
Local lRet := .T.
Local cQuery := ""
Local cAliasDCV := ""

	If lLibParVol
		cQuery := " SELECT 1"
		cQuery +=   " FROM "+RetSqlName("DCV")
		cQuery +=  " WHERE DCV_FILIAL = '"+xFilial("DCV")+"'"
		cQuery +=    " AND DCV_CODVOL = '"+DCU->DCU_CODVOL+"'"
		cQuery +=    " AND DCV_STATUS = '2'"
		cQuery +=    " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCV := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)
		If (cAliasDCV)->(!Eof())
			oModel:SetErrorMessage("A391DCV", ,"A391DCV",,,STR0008,)// Volume já está liberado!
			lRet := .F.
		EndIf
		(cAliasDCV)->(dbCloseArea())
	EndIf
Return lRet
//-------------------------------------------------------------------//
//-------------Função chamada após a ativação do modelo--------------//
//-------------------------------------------------------------------//
Static Function SetActive(oModel)
Local lRet := .T.
Local nI := 0

	If lLibParVol
		For nI := 1 To oModel:GetModel("A391DCV"):Length()
			oModel:GetModel("A391DCV"):GoLine(nI)
			oModel:GetModel("A391DCV"):SetValue("DCV_STATUS","2")
			oModel:GetModel("A391DCV"):SetValue("DCV_DATFIM",dDataBase)
			oModel:GetModel("A391DCV"):SetValue("DCV_HORFIM",Time())
		NExt nI
	Else
		// Realiza alguma alteração no modelo para chamar o ValidMdl
		oModel:GetModel("A391DCV"):SetValue("DCV_STATUS", oModel:GetModel("A391DCV"):GetValue("DCV_STATUS"))
	EndIf
Return lRet
//-------------------------------------------------------------//
//-----------Montagem de Volume Sem Coletor RF-----------------//
//-------------------------------------------------------------//
Static Function Volume()
Local lRet := .T.
Local aAreaAnt := GetArea()

	oTimer:DeActivate()

	If DCS->DCS_STATUS == "3"
		WmsMessage(STR0009,WMSA391B01) // Pedido com todos os itens embalados.
		lRet := .F.
	EndIf

	If lRet .And. Empty(SuperGetMv("MV_WMSNVOL",.F.,""))
		WmsMessage(STR0010,WMSA391B02) // Parametro MV_CODVOL inexistente! Avise o Administrador do sistema!
		lRet := .F.
	EndIf

	If lRet
		lRet := FWExecView(STR0001,'WMSA391A',3,,{ || .T. },,30,,{ || .T. }) == 0 // Montar Volume
	EndIf
	oTimer:Activate()
	RestArea(aAreaAnt)
	WMSA391REF()
Return lRet
//--------------------------------------------------------//
//-----------------Estorno do volume----------------------//
//--------------------------------------------------------//
Static Function EstVolume()
Local aAreaAnt := GetArea()
Local lRet := .T.

	oTimer:DeActivate()
	lLibParVol := .F.
	
	//Verifica se o volume está conferido
	If DCU->DCU_STCONF == '2'
		WmsMessage(STR0017,WMSA391B03) // "Carga/Pedido possui conferencia de expedicao, estorne a conferencia primeiramente!"
		lRet := .F.
	Else
		// [cTitulo],<cPrograma>,[nOperation],[oDlg],[bCloseOnOK],[bOk],[nPercReducao],[aEnableButtons],[bCancel],[cOperatId],[cToolBar],[oModelAct]
		lRet := FWExecView(STR0003,'WMSA391B',4,,{ || .T. },,,,{ || .T. }) == 0 // Estornar Volume
	EndIf
	
	oTimer:Activate()
	RestArea(aAreaAnt)
	WMSA391REF()
Return lRet
//-------------------------------------------------------------------//
//--------------Liberação dos Itens Embalados por Volume-------------//
//-------------------------------------------------------------------//
Static Function LibVolume()
Local lRet := .T.
Local aAreaAnt := GetArea()
	oTimer:DeActivate()
	lLibParVol := .T.
	If DCV->DCV_STATUS == "3"
		WmsMessage(STR0018,WMSA391B04)// Volume em montagem durante a separação.
	Else
		lRet := FWExecView(STR0004,'WMSA391B',4,,{ || .T. },,,,{ || .T. }) == 0 // Liberação Parcial Volume
	EndIf
	oTimer:Activate()
	RestArea(aAreaAnt)
	WMSA391REF()
Return lRet
//-------------------------------------------------------------//
//-----------------Liberação parcital da SC9-------------------//
//-------------------------------------------------------------//
Static Function LibParcVol(oModel)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cVolume    := oModel:GetModel('A391DCU'):GetValue('DCU_CODVOL')
Local cQuery     := ""
Local cAliasQry  := ""
Local cNewSequen := ""
Local aItensVol  := {}
Local aEqizSeq   := {}
Local nI         := 0
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)

	cQuery := " SELECT DCV.DCV_CODVOL,"
	cQuery +=        " DCV.DCV_CODMNT,"
	cQuery +=        " DCV.DCV_PRDORI,"
	cQuery +=        " DCV.DCV_LOTE,"
	cQuery +=        " DCV.DCV_SUBLOT,"
	cQuery +=        " DCV.DCV_CARGA,"
	cQuery +=        " DCV.DCV_PEDIDO,"
	cQuery +=        " DCV.DCV_ITEM,"
	cQuery +=        " DCV.DCV_SEQUEN,"
	cQuery +=        " DCF.DCF_SERVIC,"
	cQuery +=        " DCF.DCF_LOCAL, "
	cQuery +=        " DCF.DCF_ENDDES,"
	cQuery +=        " DCF.DCF_ID,"
	If lWmsNew
		cQuery +=     " (SUM(DCV.DCV_QUANT / CASE WHEN D11.D11_QTMULT IS NULL THEN 1"
		cQuery +=                               " ELSE D11.D11_QTMULT END) / COUNT(CASE WHEN D11.D11_QTMULT IS NULL THEN 1"
		cQuery +=                                                                     " ELSE D11.D11_QTMULT END)) DCV_QUANT"
	Else
		cQuery +=     " SUM(DCV_QUANT) DCV_QUANT"
	EndIf
	cQuery +=   " FROM "+RetSqlName("DCV")+" DCV"
	cQuery +=  " INNER JOIN "+RetSqlName("SC9")+" SC9"
	cQuery +=     " ON SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
	cQuery +=    " AND SC9.C9_PEDIDO  = DCV.DCV_PEDIDO"
	cQuery +=    " AND SC9.C9_ITEM    = DCV.DCV_ITEM"
	cQuery +=    " AND SC9.C9_SEQUEN  = DCV.DCV_SEQUEN"
	cQuery +=    " AND SC9.C9_PRODUTO = DCV.DCV_PRDORI"
	cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"
	cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCV")+"'"
	cQuery +=    " AND DCF.DCF_ID     = SC9.C9_IDDCF"
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
	If lWmsNew
		cQuery += " LEFT JOIN "+RetSqlName("D11")+" D11"
		cQuery +=   " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery +=  " AND D11.D11_PRDCMP = DCV.DCV_CODPRO"
		cQuery +=  " AND D11.D11_PRDORI = DCV.DCV_PRDORI"
		cQuery +=  " AND D11.D11_PRODUT = DCV.DCV_PRDORI"
		cQuery +=  " AND D11.D_E_L_E_T_ = ' '"
	EndIf
	cQuery +=  " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
	cQuery +=    " AND DCV.DCV_CODVOL = '"+cVolume+"'"
	cQuery +=    " AND DCV.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY DCV.DCV_CODVOL,"
	cQuery +=           " DCV.DCV_CODMNT,"
	cQuery +=           " DCV.DCV_PRDORI,"
	cQuery +=           " DCV.DCV_LOTE,"
	cQuery +=           " DCV.DCV_SUBLOT,"
	cQuery +=           " DCV.DCV_CARGA,"
	cQuery +=           " DCV.DCV_PEDIDO,"
	cQuery +=           " DCV.DCV_ITEM,"
	cQuery +=           " DCV.DCV_SEQUEN,"
	cQuery +=           " DCF.DCF_SERVIC,"
	cQuery +=           " DCF.DCF_LOCAL,"
	cQuery +=           " DCF.DCF_ENDDES,"
	cQuery +=           " DCF.DCF_ID"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	While (cAliasQry)->(!Eof())

		// Divisão de SC9 para liberação parcial para faturamento
		lRet := WmsDivSC9((cAliasQry)->DCV_CARGA,;  // Carga
		                  (cAliasQry)->DCV_PEDIDO,; // Pedido
		                  (cAliasQry)->DCV_ITEM,;   // Serie
		                  (cAliasQry)->DCV_PRDORI,; // Codigo Produto
		                  (cAliasQry)->DCF_SERVIC,; // Serviço
		                  (cAliasQry)->DCV_LOTE,;   // Lote
		                  (cAliasQry)->DCV_SUBLOT,; // Sub-Lote
		                  Nil,;                     // Numero Serie
		                  (cAliasQry)->DCV_QUANT,;  // Quantidade
		                  Nil,;                     // Qtd 2 UM
		                  (cAliasQry)->DCF_LOCAL,;  // Armazem
		                  (cAliasQry)->DCF_ENDDES,;  // Endereço
		                  (cAliasQry)->DCF_ID,;     // Id DCF
		                  .T.,;                     // lWmsLibSC9 - Libera C9_BLWMS
		                  .T.,;                     // Gera empenho
		                  Nil,;                     // cBlqWMS
		                  Nil,;                     // nRecSC9
		                  Nil,;                     // Numero do romaneio de embarque		                  
		                  @cNewSequen)              // Nova Sequencia do SC9 criada
		
		If lRet
			// Adiciona os itens do volume que precisarão ter o DCV_SEQUEN alterados
			If cNewSequen != (cAliasQry)->DCV_SEQUEN
				(cAliasQry)->(aAdd(aItensVol,{;
					DCV_CODMNT,;  //-- Código da Montagem
					DCV_CODVOL,;  //-- Código do Volume
					DCV_PRDORI,;  //-- Produto Origem
					DCV_LOTE,;    //-- Lote
					DCV_SUBLOT,;  //-- Sub-Lote
					DCV_ITEM,;    //-- Item
					DCV_SEQUEN,;  //-- Sequen
					cNewSequen})) //-- Posição para guardar o Sequen SC9
			EndIf
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
	If lRet
		If Len(aItensVol) > 0
			//-- Atualização da DCV com o sequen gerado pela divisão
			cQuery := " SELECT DCV.R_E_C_N_O_ RECNODCV"
			cQuery +=   " FROM "+RetSqlName("DCV")+" DCV"
			cQuery +=  " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
			cQuery +=    " AND DCV.DCV_CODVOL = '"+cVolume+"'"
			cQuery +=    " AND DCV.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			While (cAliasQry)->(!Eof())
				DCV->(dbGoTo((cAliasQry)->RECNODCV)) // DCV_FILIAL+DCV_CODMNT+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN
	
				RecLock("DCV",.F.)
				DCV->DCV_STATUS := '2'
				If (nPos := aScan(aItensVol, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7] == DCV->(DCV_CODMNT+DCV_CODVOL+DCV_PRDORI+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN)})) > 0
					DCV->DCV_SEQUEN := aItensVol[nPos][8]
				EndIf
				DCV->(MsUnlock())
				
				If aScan(aEqizSeq,{|x| x[1]+x[2]+x[3] == DCV->(DCV_PEDIDO+DCV_ITEM+DCV_PRDORI)}) == 0
					aAdd(aEqizSeq,{DCV->DCV_PEDIDO,DCV->DCV_ITEM,DCV->DCV_PRDORI})
				EndIf
				
				(cAliasQry)->(dbSkip())
			EndDo
			(cAliasQry)->(DbCloseArea())
		EndIf
		
		For nI := 1 To Len(aEqizSeq)
			WmsEqizSeq(.F./*lEstorno*/,aEqizSeq[nI][1],aEqizSeq[nI][2],aEqizSeq[nI][3])
		Next nI
		
	EndIf
	RestArea(aAreaAnt)
Return lRet

Static Function ImpTodos()
Local aAreaAnt := GetArea()
Local aItens := {}
Local cLocImp := Space(TamSX3("CB5_CODIGO")[1])
	cQuery := "SELECT DCV.DCV_CODPRO,"
	cQuery +=       " DCV.DCV_LOTE,"
	cQuery +=       " DCV.DCV_SUBLOT,"
	cQuery +=       " DCV.DCV_QUANT,"
	cQuery +=       " DCV.DCV_CARGA,"
	cQuery +=       " DCV.DCV_PEDIDO,"
	cQuery +=       " DCV.DCV_CODVOL,"
	cQuery +=       " SC9.C9_CLIENTE,"
	cQuery +=       " SC9.C9_LOJA"
	cQuery +=  " FROM "+RetSqlName("DCV")+" DCV"
	cQuery += " INNER JOIN "+RetSqlName("SC9")+" SC9"
	cQuery +=    " ON SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
	cQuery +=   " AND SC9.C9_PEDIDO = DCV.DCV_PEDIDO"
	cQuery +=   " AND SC9.C9_ITEM = DCV.DCV_ITEM"
	cQuery +=   " AND SC9.C9_SEQUEN = DCV.DCV_SEQUEN"
	cQuery +=   " AND SC9.C9_PRODUTO = DCV.DCV_PRDORI"
	cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
	cQuery += " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
	cQuery +=   " AND DCV.DCV_CODMNT = '"+DCS->DCS_CODMNT+"'"
	cQuery +=   " AND DCV.D_E_L_E_T_ = ' '"
	cQuery +=   " AND EXISTS ( SELECT 1"
	cQuery +=                  " FROM "+RetSqlName("DCU")+" DCU"
	cQuery +=                 " WHERE DCU.DCU_FILIAL = '"+xFilial("DCU")+"'"
	cQuery +=                   " AND DCU.DCU_CODVOL = DCV.DCV_CODVOL"
	cQuery +=                   " AND DCU.D_E_L_E_T_ = ' ' )"
	cQuery += " ORDER BY DCV.DCV_CODVOL"
	cQuery := ChangeQuery(cQuery)
	cAliasDCV := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)
	Do While (cAliasDCV)->(!Eof())
		(cAliasDCV)->(aAdd(aItens,{DCV_CODPRO,DCV_QUANT,DCV_CODVOL,DCV_LOTE,DCV_SUBLOT,DCV_CARGA,DCV_PEDIDO,C9_CLIENTE,C9_LOJA}))
		(cAliasDCV)->(dbSkip())
	EndDo
	(cAliasDCV)->(dbCloseArea())

	If !Empty(aItens)
		WMSR410ETI(aItens,,cLocImp)
	EndIf
	RestArea(aAreaAnt)
Return

Static Function ImpVolume()
	WMSR410A(DCU->DCU_CODVOL,.F.)
Return
//------------------------------------------------------------//
//-------------Força a modificação do modelo------------------//
//------------------------------------------------------------//
Static Function BeforeCMdl(oModel)
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		oModel:LMODIFY := .T.
	EndIf
Return .T.
//----------------------------------------------------------//
//--------------Comite do modelo de dados-------------------//
//----------------------------------------------------------//
Static Function CommitMdl(oModel)
Local lRet := .T.
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		lRet := FwFormCommit(oModel,,,,{|oModel| bInTTSAtuMVC(oModel)})
	EndIf
Return lRet
//-------------------------------------------------------//
//-------Realiza a gravação do estorno na translação-----//
//-------------------------------------------------------//
Static Function bInTTSAtuMVC(oModel)
Local oModelDCU := oModel:GetModel("A391DCU")
Local lRet := .T.

	If !lLibParVol
		If oModel:GetOperation() == MODEL_OPERATION_UPDATE
			WmA391GrvE(1,;                                // nAcao
			           DCS->DCS_CARGA,;                   // cCarga
			           DCS->DCS_PEDIDO,;                  // cPedido
			           oModelDCU:GetValue("DCU_CODVOL"),; // cCodVol
			           ,;                                 // cPrdOri
			           ,;                                 // cProduto
			           ,;                                 // cLote
			           ,;                                 // cSubLote
			           DCS->DCS_CODMNT,;                  // cCodMnt
			           ,;                                 // nQtdEst
			           ,;                                 // nRecDCV
			           DCS->DCS_LIBPED)                   // cLibPed
		EndIf
	Else
		lRet := LibParcVol(oModel)
	EndIf
Return lRet
