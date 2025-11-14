#INCLUDE "WMSA391A.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "FWEDITPANEL.CH"

#DEFINE WMSA391A01 "WMSA391A01"
#DEFINE WMSA391A02 "WMSA391A02"
#DEFINE WMSA391A03 "WMSA391A03"
#DEFINE WMSA391A04 "WMSA391A04"
#DEFINE WMSA391A05 "WMSA391A05"
#DEFINE WMSA391A06 "WMSA391A06"
#DEFINE WMSA391A07 "WMSA391A07"
#DEFINE WMSA391A08 "WMSA391A08"
#DEFINE WMSA391A09 "WMSA391A09"
#DEFINE WMSA391A10 "WMSA391A10"
#DEFINE WMSA391A11 "WMSA391A11"
#DEFINE WMSA391A12 "WMSA391A12"
#DEFINE WMSA391A13 "WMSA391A13"

Static __lHasLot   := (AllTrim(SuperGetMV("MV_RASTRO",.F.,"N")) == "S") .And. SuperGetMV("MV_WMSLOTE",.F.,.T.)
//-------------------------------------------------------
/*/{Protheus.doc} WMSA391A
Programa que contém as regras de montagem de volume pelo monitor
@author felipe.m
@since 07/05/2015
@version 1.0
/*/
//-------------------------------------------------------
Function WMSA391A()
Return Nil

//-------------------------------------------------------------------//
//---------------------------ModelDef--------------------------------//
//-------------------------------------------------------------------//
Static Function ModelDef()
Local oModel    := Nil
Local oStrDCU   := FWFormStruct(1,"DCU")
Local oStrDCVFld:= FWFormStruct(1,"DCV")
Local oStrDCVGrd:= FWFormStruct(1,"DCV")
Local bCodVol   := FwBuildFeature(STRUCT_FEATURE_INIPAD,"Padl(CBProxCod('MV_WMSNVOL'),10,'0')")
Local bQuant    := FwBuildFeature(STRUCT_FEATURE_INIPAD,"1")
Local aColsSX3  := {}
	
	oStrDCU:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)
	oStrDCVFld:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)
	oStrDCVGrd:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)
	
	oStrDCVFld:SetProperty("DCV_QUANT",MODEL_FIELD_INIT,bQuant)
	oStrDCU:SetProperty("DCU_CODVOL",MODEL_FIELD_INIT,bCodVol)
	
	oStrDCVFld:SetProperty("DCV_LOTE",MODEL_FIELD_WHEN,FwBuildFeature(STRUCT_FEATURE_WHEN,"StaticCall(WMSA391A,WhenField,A,B)"))
	oStrDCVFld:SetProperty("DCV_SUBLOT",MODEL_FIELD_WHEN,FwBuildFeature(STRUCT_FEATURE_WHEN,"StaticCall(WMSA391A,WhenField,A,B)"))
	
	// cTitulo,cTooltip,cIdField,cTipo,nTamanho,nDecimal,bValid,bWhen,aValues,lObrigat,bInit,lKey,lNoUpd,lVirtual,cValid
	oStrDCVGrd:AddField(buscarSX3("B1_DESC",,aColsSX3),aColsSX3[1],'DCV_DPROD','C',aColsSX3[3],aColsSX3[4],Nil,{||.T.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	
	oModel := MPFormModel():New("WMSA391A",/*bPre*/,{|| ValidMdl(oModel)},{|oModel| CommitMdl(oModel)},/*bCancel*/)
	
	oModel:AddFields("391ADCU",Nil,oStrDCU,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:AddFields("391ADCVF","391ADCU",oStrDCVFld,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:AddGrid("391ADCVG","391ADCVF",oStrDCVGrd,/*bPre*/,/*bPost*/,/*bLoad*/)
	
	oModel:SetRelation("391ADCVF",{{"DCV_FILIAL","'"+xFilial("DCV")+"'"},{"DCV_CODMNT","DCU_CODMNT"},{"DCV_CARGA","DCU_CARGA"},{"DCV_PEDIDO","DCU_PEDIDO"},{"DCV_CODVOL","DCU_CODVOL"}},DCV->(IndexKey(3)))
	oModel:SetRelation("391ADCVG",{{"DCV_FILIAL","'"+xFilial("DCV")+"'"},{"DCV_CODMNT","DCV_CODMNT"},{"DCV_CARGA","DCV_CARGA"},{"DCV_PEDIDO","DCV_PEDIDO"},{"DCV_CODVOL","DCV_CODVOL"}},DCV->(IndexKey(3)))
	
	oModel:AddRules("391ADCVF","DCV_LOTE","391ADCVF","DCV_CODPRO",3)
	oModel:AddRules("391ADCVF","DCV_SUBLOT","391ADCVF","DCV_LOTE",3)
	
	oModel:GetModel("391ADCVF"):SetOnlyQuery(.T.)
	oModel:GetModel("391ADCVG"):SetOptional(.T.)
	oModel:GetModel("391ADCVG"):SetNoInsertLine(.T.)
Return oModel

//-------------------------------------------------------------------//
//-----------------------------ViewDef-------------------------------//
//-------------------------------------------------------------------//
Static Function ViewDef()
Local oModel := ModelDef()
Local oView := FWFormView():New()
Local oStrDCVF := FWFormStruct(2,"DCV")
Local oStrDCVG := FWFormStruct(2,"DCV")
Local aColsSX3 := {}

	oStrDCVF:RemoveField("DCV_CODVOL")   
	oStrDCVF:RemoveField("DCV_QTORIG")
	oStrDCVF:RemoveField("DCV_CARGA")
	oStrDCVF:RemoveField("DCV_PEDIDO")
	oStrDCVF:RemoveField("DCV_SEQUEN")
	oStrDCVF:RemoveField("DCV_DATINI")
	oStrDCVF:RemoveField("DCV_HORINI")
	oStrDCVF:RemoveField("DCV_DATFIM")
	oStrDCVF:RemoveField("DCV_HORFIM")
	oStrDCVF:RemoveField("DCV_TMPMNT")
	oStrDCVF:RemoveField("DCV_DATA")
	oStrDCVF:RemoveField("DCV_HORA")
	oStrDCVF:RemoveField("DCV_CODMNT")
	oStrDCVF:RemoveField("DCV_ITEM")
	oStrDCVF:RemoveField("DCV_STATUS")
	oStrDCVF:RemoveField("DCV_PRDORI")
	oStrDCVF:RemoveField("DCV_CODOPE")
	oStrDCVF:RemoveField("DCV_NOMOPE")
	
	oStrDCVF:SetProperty("DCV_QUANT",MVC_VIEW_ORDEM,"01")
	oStrDCVF:SetProperty("DCV_CODPRO",MVC_VIEW_ORDEM,"02")
	oStrDCVF:SetProperty("DCV_LOTE",MVC_VIEW_ORDEM,"03")
	oStrDCVF:SetProperty("DCV_SUBLOT",MVC_VIEW_ORDEM,"04")
	
	oStrDCVF:SetProperty("DCV_QUANT",MVC_VIEW_CANCHANGE,.T.)
	oStrDCVF:SetProperty("DCV_CODPRO",MVC_VIEW_CANCHANGE,.T.)
	
	oStrDCVG:RemoveField("DCV_CODVOL")   
	oStrDCVG:RemoveField("DCV_QTORIG")
	oStrDCVG:RemoveField("DCV_CARGA")
	oStrDCVG:RemoveField("DCV_PEDIDO")
	oStrDCVG:RemoveField("DCV_SEQUEN")
	oStrDCVG:RemoveField("DCV_DATINI")
	oStrDCVG:RemoveField("DCV_HORINI")
	oStrDCVG:RemoveField("DCV_DATFIM")
	oStrDCVG:RemoveField("DCV_HORFIM")
	oStrDCVG:RemoveField("DCV_TMPMNT")
	oStrDCVG:RemoveField("DCV_DATA")
	oStrDCVG:RemoveField("DCV_HORA")
	oStrDCVG:RemoveField("DCV_CODMNT")
	oStrDCVG:RemoveField("DCV_ITEM")
	oStrDCVG:RemoveField("DCV_STATUS")
	oStrDCVG:RemoveField("DCV_PRDORI")
	oStrDCVG:RemoveField("DCV_CODOPE")
	oStrDCVG:RemoveField("DCV_NOMOPE")
	
	oStrDCVG:SetProperty("DCV_CODPRO",MVC_VIEW_ORDEM,"01")
	oStrDCVG:SetProperty("DCV_LOTE"  ,MVC_VIEW_ORDEM,"03")
	oStrDCVG:SetProperty("DCV_SUBLOT",MVC_VIEW_ORDEM,"04")
	oStrDCVG:SetProperty("DCV_QUANT" ,MVC_VIEW_ORDEM,"05")
	
	// cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted
	oStrDCVG:AddField("DCV_DPROD","02",buscarSX3("B1_DESC",STR0001,aColsSX3),aColsSX3[1],Nil,"GET",aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // Descrição"

	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	
	oView:CreateHorizontalBox("MASTER",35,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/)
	oView:AddField("391ADCVF",oStrDCVF)
	oView:SetViewProperty("391ADCVF","SETLAYOUT",{FF_LAYOUT_VERT_DESCR_TOP,5})
	oView:CreateHorizontalBox("DETAIL",65,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddGrid("391ADCVG",oStrDCVG,,,{ || RegItnVol(oModel,oView)} )
	oView:SetOnlyView("391ADCVG")
	
	oView:EnableTitleView("391ADCVF", STR0002) // Itens Volume
	oView:EnableTitleView("391ADCVG", STR0003) // Produtos
	
	// Associa um View a um box
	oView:SetOwnerView("391ADCVF", "MASTER")
	oView:SetOwnerView("391ADCVG", "DETAIL")
Return oView
//-----------------------------------------------------------------//
//--------Função responsável por validar a edição do campo---------//
//-----------------------------------------------------------------//
Static Function WhenField(oModel,cField)
Local lRet    := .T.
	If cField == "DCV_LOTE"
		lRet :=  __lHasLot .And. Rastro(oModel:GetValue("DCV_CODPRO"))
	ElseIf cField == "DCV_SUBLOT"
		lRet := __lHasLot .And. Rastro(oModel:GetValue("DCV_CODPRO"),"S")
	EndIf
Return lRet
//-------------------------------------------------------------------//
//-------------------Validação do modelo de dados--------------------//
//-------------------------------------------------------------------//
Static Function ValidMdl(oModel)
Local oMntVolItem := WMSDTCMontagemVolumeItens():New()
Local oModelDCU := oModel:GetModel("391ADCU")
Local oModelDCVG := oModel:GetModel("391ADCVG")
Local nI := 1
Local lRet := .T.

	If oModel:GetOperation() == MODEL_OPERATION_INSERT
		For nI := 1 To oModelDCVG:Length()
			oModelDCVG:GoLine(nI)			
			oMntVolItem:SetCarga(oModelDCVG:GetValue("DCV_CARGA"))
			oMntVolItem:SetPedido(oModelDCVG:GetValue("DCV_PEDIDO"))
			oMntVolItem:SetProduto(oModelDCVG:GetValue("DCV_CODPRO"))
			oMntVolItem:SetLoteCtl(oModelDCVG:GetValue("DCV_LOTE"))
			oMntVolItem:SetNumLote(oModelDCVG:GetValue("DCV_SUBLOT"))
			oMntVolItem:SetPrdOri(oModelDCVG:GetValue("DCV_PRDORI"))
			// Atribui o codigo da montagem do modelo de dados
			oMntVolItem:SetCodMnt(oModelDCVG:GetValue("DCV_CODMNT"))
			StaticCall(WMSV081,SetObj,oMntVolItem)
			StaticCall(WMSV081,QtdPrdVol,.F.)
			If QtdComp(oMntVolItem:GetQtdSep()) < QtdComp(oModelDCVG:GetValue("DCV_QUANT"))
				oModel:SetErrorMessage('391ADCU',,,,WMSA391A01,WmsFmtMsg(STR0004,{{"[VAR01]",oModelDCVG:GetValue("DCV_CODPRO")}})) // Quantidade solicitada para embalagem do produto [VAR01] não possui saldo de pedido a ser liberado
				lRet := .F.
				Exit
			EndIf
		Next nI
		
		If lRet .And. !IsTelNet()
			oModelDCU:SetValue("DCU_FILIAL",xFilial("DCU"))
			oModelDCU:SetValue("DCU_CODMNT",DCS->DCS_CODMNT)
			oModelDCU:SetValue("DCU_CARGA" ,DCS->DCS_CARGA)
			oModelDCU:SetValue("DCU_PEDIDO",DCS->DCS_PEDIDO)
			oModelDCU:SetValue("DCU_DATINI",dDataBase)
			oModelDCU:SetValue("DCU_HORINI",TIME())
		EndIf
	EndIf
Return lRet
//-------------------------------------------------------------------//
//----------Validação para confirmação de inclusão no grid-----------//
//-------------------------------------------------------------------//
Static Function RegItnVol(oModel,oView)
Local oModelDCU  := oModel:GetModel("391ADCU")
Local oModelDCVF := oModel:GetModel("391ADCVF")
Local oModelDCVG := oModel:GetModel("391ADCVG")
Local cPrdOri   := ""
Local cProduto  := oModelDCVF:GetValue("DCV_CODPRO")
Local lConfirma := .T.
Local oProdComp := WMSDTCProdutoComponente():New()
Local aProdComp := {}
Local nI        := 0
Local cCarga    := DCS->DCS_CARGA
Local cPedido   := DCS->DCS_PEDIDO
Local cCodMnt   := DCS->DCS_CODMNT

	If Empty(oModelDCVF:GetValue("DCV_DATINI"))
		oModelDCVF:SetValue("DCV_DATINI",dDataBase)
		oModelDCVF:SetValue("DCV_HORINI",Time())
	EndIf

	// Verifica produto
	If Empty(cProduto)
		lConfirma := .F.
	EndIf

	// Verifica lote
	If lConfirma .And. __lHasLot .And. Rastro(cProduto) .And. Empty(oModelDCVF:GetValue("DCV_LOTE"))
		lConfirma := .F.
	EndIf

	// Verifica sub-lote
	If lConfirma .And. __lHasLot .And. Rastro(cProduto,"S") .And. Empty(oModelDCVF:GetValue("DCV_SUBLOT"))
		lConfirma := .F.
	EndIf

	// Verifica quantidade
	If lConfirma .And. oModelDCVF:GetValue("DCV_QUANT") <= 0
		lConfirma := .F.
	EndIf
	
	If lConfirma .And. !ValidPrd(oModel,@cPrdOri)
		lConfirma := .F.
	EndIf
	
	oModelDCVG:SetNoInsertLine(.F.)
	// Preenche modelo de dados
	If lConfirma
		cProduto := oModelDCVF:GetValue("DCV_CODPRO")
		
		// Verifica se é o novo WMS
		oProdComp:SetPrdOri(oModelDCVF:GetValue("DCV_CODPRO"))
		If oProdComp:LoadData(3) .And. oProdComp:GetNivel() == 1
			oProdComp:EstProduto()
			aProdComp:= oProdComp:GetArrProd() // {D11->D11_PRDCMP, D11->D11_QTMULT, Self:cPrdOri}
			For nI := 1 To Len(aProdComp)
				// Cria itens na DCY   
				If oModelDCVG:SeekLine({{"DCV_PRDORI", aProdComp[nI][3]},{"DCV_CODPRO", aProdComp[nI][1]},{"DCV_LOTE"  , oModelDCVG:GetValue("DCV_LOTE")},{"DCV_SUBLOT", oModelDCVG:GetValue("DCV_SUBLOT")}})
					oModelDCVG:SetValue("DCV_DATFIM", dDataBase)
					oModelDCVG:SetValue("DCV_HORFIM", Time())
					oModelDCVG:SetValue("DCV_QUANT" , oModelDCVG:GetValue("DCV_QUANT") + (oModelDCVF:GetValue("DCV_QUANT") * aProdComp[nI][2]))
				Else
					oModelDCVG:GoLine(oModelDCVG:Length())
					If !oModelDCVG:IsEmpty()
						oModelDCVG:AddLine()
					EndIf
					
					oModelDCVG:SetValue("DCV_FILIAL", xFilial("DCV"))
					oModelDCVG:SetValue("DCV_CODVOL", oModelDCU:GetValue("DCU_CODVOL"))
					oModelDCVG:SetValue("DCV_PRDORI", aProdComp[nI][3])
					oModelDCVG:SetValue("DCV_CODPRO", aProdComp[nI][1])
					oModelDCVG:SetValue("DCV_DPROD" , RetField("SB1",1,xFilial("SB1")+aProdComp[nI][1],"SB1->B1_DESC"))
					oModelDCVG:SetValue("DCV_LOTE"  , oModelDCVF:GetValue("DCV_LOTE"))
					oModelDCVG:SetValue("DCV_SUBLOT", oModelDCVF:GetValue("DCV_SUBLOT"))
					oModelDCVG:SetValue("DCV_QUANT" , oModelDCVG:GetValue("DCV_QUANT") + (oModelDCVF:GetValue("DCV_QUANT") * aProdComp[nI][2]))
					oModelDCVG:SetValue("DCV_CARGA" , cCarga)
					oModelDCVG:SetValue("DCV_PEDIDO", cPedido)
					oModelDCVG:SetValue("DCV_CODMNT", cCodMnt)
					oModelDCVG:SetValue("DCV_DATINI", dDataBase)
					oModelDCVG:SetValue("DCV_HORINI", Time())
					oModelDCVG:SetValue("DCV_DATFIM", dDataBase)
					oModelDCVG:SetValue("DCV_HORFIM", Time())
				EndIf						
			Next nI
		Else
			If oModelDCVG:SeekLine({{"DCV_PRDORI", cPrdOri},{"DCV_CODPRO", cProduto},{"DCV_LOTE"  , oModelDCVF:GetValue("DCV_LOTE")},{"DCV_SUBLOT", oModelDCVF:GetValue("DCV_SUBLOT")}})
				oModelDCVG:SetValue("DCV_DATFIM", dDataBase)
				oModelDCVG:SetValue("DCV_HORFIM", Time())
				oModelDCVG:SetValue("DCV_QUANT" , oModelDCVG:GetValue("DCV_QUANT") + oModelDCVF:GetValue("DCV_QUANT"))
			Else
				oModelDCVG:GoLine(oModelDCVG:Length())
				If !oModelDCVG:IsEmpty()
					oModelDCVG:AddLine()
				EndIf
				
				oModelDCVG:SetValue("DCV_FILIAL", xFilial("DCV"))
				oModelDCVG:SetValue("DCV_CODVOL", oModelDCU:GetValue("DCU_CODVOL"))
				oModelDCVG:SetValue("DCV_PRDORI", cPrdOri)
				oModelDCVG:SetValue("DCV_CODPRO", cProduto)
				oModelDCVG:SetValue("DCV_DPROD" , RetField("SB1",1,xFilial("SB1")+cProduto,"SB1->B1_DESC"))
				oModelDCVG:SetValue("DCV_LOTE"  , oModelDCVF:GetValue("DCV_LOTE"))
				oModelDCVG:SetValue("DCV_SUBLOT", oModelDCVF:GetValue("DCV_SUBLOT"))
				oModelDCVG:SetValue("DCV_QUANT" , oModelDCVG:GetValue("DCV_QUANT") + oModelDCVF:GetValue("DCV_QUANT"))
				oModelDCVG:SetValue("DCV_CARGA" , cCarga)
				oModelDCVG:SetValue("DCV_PEDIDO", cPedido)
				oModelDCVG:SetValue("DCV_CODMNT", cCodMnt)
				oModelDCVG:SetValue("DCV_DATINI", dDataBase)
				oModelDCVG:SetValue("DCV_HORINI", Time())
				oModelDCVG:SetValue("DCV_DATFIM", dDataBase)
				oModelDCVG:SetValue("DCV_HORFIM", Time())
			EndIf
		EndIf
	EndIf
	oModelDCVG:SetNoInsertLine(.T.)
	
	oModelDCVF:LoadValue("DCV_QUANT",1)
	oModelDCVF:ClearField("DCV_CODPRO")
	oModelDCVF:ClearField("DCV_LOTE"  )
	oModelDCVF:ClearField("DCV_SUBLOT")
	
	oModelDCVG:GoLine(1)
	oView:Refresh()
Return .T.
//--------------------------------------------------------------------------//
//---------------------Validação de produto/lote/sublote--------------------//
//--------------------------------------------------------------------------//
Static Function ValidPrd(oModel,cPrdOri,cVolume,cCarga,cPedido,cCodMnt,cProduto,cLote,cSubLote,nQtde,nCampo,dDatIni,cHorIni)
Local aAreaAnt   := GetArea()
Local lColetor   := IsTelNet()
Local lRet       := .T.
Local aEtiqueta  := {}
Local cQuery     := ""
Local cAliasDCT  := ""
Local cRastro    := ""
Local oModelDCVF := Iif(lColetor,Nil,oModel:GetModel("391ADCVF"))
Local oModelDCVG := Iif(lColetor,Nil,oModel:GetModel("391ADCVG"))
Local aProdutos  := {}
Local oProdComp  := IIf(lColetor,WMSDTCProdutoComponente():New(),Nil)
Local oMntVolItem:= Nil
Local aProdComp  := {}
Local nI         := 0
Local nQtdMult   := 0
Local nPrdOri    := 0
Local lSeek      := .T.
Local lValDisSep := .T.

Default cPrdOri  := ""
Default cCarga   := Iif(lColetor,"",DCS->DCS_CARGA)
Default cPedido  := Iif(lColetor,"",DCS->DCS_PEDIDO)
Default cCodMnt  := Iif(lColetor,"",DCS->DCS_CODMNT)
Default cVolume  := Iif(lColetor,"",oModelDCVF:GetValue("DCV_CODPRO"))
Default cProduto := Iif(lColetor,"",oModelDCVF:GetValue("DCV_CODPRO"))
Default cLote    := Iif(lColetor,"",oModelDCVF:GetValue("DCV_LOTE"))
Default cSubLote := Iif(lColetor,"",oModelDCVF:GetValue("DCV_SUBLOT"))
Default nQtde    := Iif(lColetor,0,oModelDCVF:GetValue("DCV_QUANT"))

	If !Empty(cVolume)
		aEtiqueta := CBRetEtiEan(cProduto)
	
		If Empty(aEtiqueta)
			SB1->(DbSetOrder(1))
			If !(SB1->(dbSeek(xFilial('SB1')+cProduto)))
				WmsMessage(STR0005,WMSA391A02) // Codigo do produto é invalido!
				If lColetor
					VtKeyboard(Chr(20))
				EndIf
				lRet := .F.
			EndIf
		ElseIf ValType(aEtiqueta[2]) == 'N'
			cProduto := aEtiqueta[1]
			If !lColetor
				oModelDCVF:SetValue("DCV_CODPRO",cProduto)
			EndIf
			nQtde    := If(aEtiqueta[2] == 0,1,aEtiqueta[2]) * nQtde
		EndIf
	
		If lRet
			cRastro := Posicione('SB1', 1, xFilial('SB1')+cProduto, 'B1_RASTRO')
			// Quando vier do coletor Se o campo é Produto e rastro é por Lote ou SubLote retorna .T. para que o usuário forneça as outras informações
			// Se o campo é Lote e rastro é por SubLote retorna .T. para que o usuário forneça o SubLote
			If lColetor .And. !Empty(cRastro) .And. __lHasLot
				If nCampo == 1 .And. cRastro $ 'L|S'
					Return .T.
				ElseIf nCampo == 2 .And. cRastro $ 'S'
					Return .T.
				EndIf
			EndIf
			
			//Verifica produto origem
			cQuery := " SELECT DCT.DCT_PRDORI"
			cQuery +=   " FROM "+RetSqlName("DCT")+" DCT"
			cQuery +=  " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
			cQuery +=    " AND DCT.DCT_CODPRO = '"+cProduto+"'"
			If __lHasLot
				cQuery +=    " AND DCT.DCT_LOTE   = '"+cLote+"'"
				cQuery +=    " AND DCT.DCT_SUBLOT = '"+cSubLote+"'"
			EndIf
			cQuery +=    " AND DCT.DCT_CARGA  = '"+cCarga+"'"
			cQuery +=    " AND DCT.DCT_PEDIDO = '"+cPedido+"'"
			cQuery +=    " AND DCT.DCT_CODMNT = '"+cCodMnt+"'"
			cQuery +=    " AND DCT.DCT_CODPRO <> DCT.DCT_PRDORI"
			cQuery +=    " AND DCT.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasDCT := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCT,.F.,.T.)
			(cAliasDCT)->(dbEval({|| nPrdOri++}))
			(cAliasDCT)->(dbGoTop())
			If (cAliasDCT)->(!Eof())
				If nPrdOri > 1
					If !lColetor
						If WmsMessage(STR0006,WMSA391A03,10,,{STR0007,STR0008},,1) == 2 // Considerar como componente ou produto // Componente // Produto
							cPrdOri := cProduto
						EndIf
					ElseIf WMSVTAviso(WMSA391A03,STR0006,{STR0007,STR0008}) == 2 // Considerar como componente ou produto // Componente // Produto
						cPrdOri := cProduto
					EndIf
				Endif
				If Empty(cPrdOri)
					cPrdOri := (cAliasDCT)->DCT_PRDORI
				EndIf
			Else
				cPrdOri := cProduto
			EndIf
			(cAliasDCT)->(dbCloseArea())
			
			If !lColetor
				If cPrdOri == cProduto
					lSeek := oModelDCVG:SeekLine({{"DCV_PRDORI", cPrdOri},{"DCV_LOTE", cLote},{"DCV_SUBLOT", cSubLote}})
				Else
					lSeek := oModelDCVG:SeekLine({{"DCV_PRDORI", cPrdOri},{"DCV_CODPRO", cProduto},{"DCV_LOTE", cLote},{"DCV_SUBLOT", cSubLote}})
				EndIf
				
				If lSeek
					nQtdMult := Posicione("D11",2,xFilial("D11")+oModelDCVG:GetValue("DCV_CODPRO"),"D11_QTMULT")
					If nQtdMult == 0 .Or. cPrdOri != cProduto
						nQtdMult := 1
					EndIf
					nQtde += (oModelDCVG:GetValue("DCV_QUANT") / nQtdMult)
				EndIf
			EndIf
			// Valida quantidade da montagem do volume
			If lRet
				oMntVolItem := WMSDTCMontagemVolumeItens():New()
				oMntVolItem:SetCarga(cCarga)
				oMntVolItem:SetPedido(cPedido)
				oMntVolItem:SetPrdOri(cPrdOri)
				oMntVolItem:SetProduto(cProduto)
				oMntVolItem:SetLoteCtl(cLote)
				oMntVolItem:SetNumLote(cSubLote)
				oMntVolItem:SetCodMnt(cCodMnt)			
				StaticCall(WMSV081,SetObj,oMntVolItem)
				StaticCall(WMSV081,QtdPrdVol,.F.,cVolume)
				If !StaticCall(WMSV081,ValQtdEmb,nQtde)
					lRet := .F.
				EndIf
			EndIf
		EndIf
	Else
		lRet := .F.
	EndIf
	
	RestArea(aAreaAnt)
Return lRet
//-------------------------------------------------------------------//
//----------Comite dos dados chamando a função de gravação-----------//
//-------------------------------------------------------------------//
Static Function CommitMdl(oModel)
Local oModelDCU  := oModel:GetModel("391ADCU")
Local oModelDCVF := oModel:GetModel("391ADCVF")
Local oModelDCVG := oModel:GetModel("391ADCVG")
Local oMntVolItem:= WMSDTCMontagemVolumeItens():New()
Local cCodMnt    := oModelDCU:GetValue("DCU_CODMNT")
Local cCarga     := oModelDCU:GetValue("DCU_CARGA")
Local cPedido    := oModelDCU:GetValue("DCU_PEDIDO")
Local cVolume    := oModelDCU:GetValue("DCU_CODVOL")
Local aProdutos  := {}
Local nI         := 1
	For nI := 1 To oModelDCVG:Length()
		oModelDCVG:GoLine(nI)
		// Deve carregar as informações dos produtos a serem gravados
		// Não pode gravar diretamente o produto do objeto, pois quando
		// o produto possui lote, porém não solicita o lote no coletor
		// pode ser que tenha mais de um produto/lote apto a ser montado
		// volume de acordo com a quantidade informada
		// Também quando o produto do objeto é um pai deve carregar os filhos
		oMntVolItem:SetCarga(oModelDCVG:GetValue("DCV_CARGA"))
		oMntVolItem:SetPedido(oModelDCVG:GetValue("DCV_PEDIDO"))
		oMntVolItem:SetProduto(oModelDCVG:GetValue("DCV_CODPRO"))
		oMntVolItem:SetLoteCtl(oModelDCVG:GetValue("DCV_LOTE"))
		oMntVolItem:SetNumLote(oModelDCVG:GetValue("DCV_SUBLOT"))
		oMntVolItem:SetPrdOri(oModelDCVG:GetValue("DCV_PRDORI"))
		// Atribui o codigo da montagem do modelo de dados
		oMntVolItem:SetCodMnt(oModelDCVG:GetValue("DCV_CODMNT"))
		StaticCall(WMSV081,SetObj,oMntVolItem)
		StaticCall(WMSV081,QtdPrdVol,.F.)
		StaticCall(WMSV081,LoadPrdVol,@aProdutos,oModelDCVG:GetValue("DCV_QUANT"))
	NExt nI
Return WMA391AGrv(1,cCodMnt,cCarga,cPedido,cVolume,aProdutos,oModelDCVF:GetValue("DCV_DATINI"),oModelDCVF:GetValue("DCV_HORINI"))
//-------------------------------------------------------------------//
//---------------------Função de gravação do volume------------------//
//-------------------------------------------------------------------//
Function WMA391AGrv(nAcao,cCodMnt,cCarga,cPedido,cVolume,aProdutos,dDatIni,cHorIni,dDatFim,cHorFim)
Local aAreaDCS    := DCS->(GetArea())
Local aAreaDCT    := DCT->(GetArea())
Local aAreaDCU    := DCU->(GetArea())
Local aAreaDCV    := DCV->(GetArea())
Local aAreaSC9    := SC9->(GetArea())
Local lRet        := .T.
Local cLocImp     := Space(TamSX3("CB5_CODIGO")[1])
Local lLocImp     := .T.
Local cQuery      := ''
Local cAliasSC9   := ''
Local cAliasDCU   := ''
Local cAliasDCV   := ''
Local oMntVolItem := WMSDTCMontagemVolumeItens():New()
Local oVolumeItem := WMSDTCVolumeItens():New()
Local oProdComp   := WMSDTCProdutoComponente():New()
Local nY          := 0
Local nQtdVol     := 0
Local nQtdMult    := 1
Local nQtdTot     := 0
Local nQtdSld     := 0
Local aTamSC9    := TamSx3('C9_QTDLIB')
Local aTamDCV    := TamSx3('DCV_QUANT')

Default cCarga    := ''
Default cPedido   := ''
Default cVolume   := ''
Default aProdutos := {}
Default nAcao     := 1
Default dDatFim   := dDataBase
Default cHorFim   := Time()

	DCS->(DbSetOrder(1)) // DCS_FILIAL+DCS_CODMNT+DCS_CARGA+DCS_PEDIDO
	DCT->(DbSetOrder(1)) // DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
	DCV->(DbSetOrder(2)) // DCV_FILIAL+DCV_CODMNT+DCV_CODVOL+DCV_PRDORI+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_ITEM+DCV_SEQUEN

	Begin Transaction
		For nY := 1  To Len(aProdutos)
			// Carrega informações DCT
			oMntVolItem:SetCarga(cCarga)
			oMntVolItem:SetPedido(cPedido)
			oMntVolItem:SetProduto(aProdutos[nY,1])
			oMntVolItem:SetLoteCtl(aProdutos[nY,2])
			oMntVolItem:SetNumLote(aProdutos[nY,3])
			oMntVolItem:SetPrdOri(aProdutos[nY,5])
			// Busca o codigo da montagem de volume
			oMntVolItem:SetCodMnt(cCodMnt)
			If oMntVolItem:LoadData()
				nQtdTot := aProdutos[nY,4]
				nQtdMult := 1
				// Verifica se o produto é um filho
				If aProdutos[nY,1] != aProdutos[nY,5]
					oProdComp:SetPrdCmp(aProdutos[nY,1])
					If oProdComp:LoadData(2)
						nQtdMult := oProdComp:GetQtMult()
					EndIf
				EndIf
				nQtdTot := aProdutos[nY,4] / nQtdMult
				// Buscar o item e sequen da SC9 correspondente
				cQuery := "SELECT C9_ITEM,"
				cQuery +=       " C9_SEQUEN,"
				cQuery +=       " C9_QTDLIB"
				cQuery +=  " FROM "+RetSqlName('SC9')+" SC9"
				cQuery += " WHERE C9_FILIAL = '"+xFilial('SC9')+"'"
				If WmsCarga(oMntVolItem:GetCarga())
					cQuery +=   " AND C9_CARGA = '"+oMntVolItem:GetCarga()+"'"
				EndIf
				cQuery +=   " AND C9_PEDIDO = '"+oMntVolItem:GetPedido()+"'"
				cQuery +=   " AND C9_PRODUTO = '"+aProdutos[nY,5]+"'"
				cQuery +=   " AND C9_LOTECTL = '"+oMntVolItem:GetLoteCtl()+"'"
				cQuery +=   " AND C9_NUMLOTE = '"+oMntVolItem:GetNumLote()+"'"
				cQuery +=   " AND C9_BLWMS = '01'"
				cQuery +=   " AND C9_BLEST = '  '"
				cQuery +=   " AND D_E_L_E_T_ = ' '"
				cQuery += " ORDER BY C9_ITEM, C9_SEQUEN"
				cQuery := ChangeQuery(cQuery)
				cAliasSC9 := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
				TcSetField(cAliasSC9,'C9_QTDLIB','N',aTamSC9[1],aTamSC9[2])
				If (cAliasSC9)->(Eof())
					lRet := .F.
				EndIf
				Do While lRet .And. (cAliasSC9)->(!Eof()) .And. nQtdTot > 0
					// É preciso descontar a quantidade embalada em volumes anteriores
					cQuery := "SELECT SUM(DCV_QUANT) AS SOMADCV"
					cQuery +=  " FROM "+RetSqlName('DCV')+" DCV"
					cQuery += " WHERE DCV_FILIAL = '"+xFilial('DCV')+"'"
					cQuery +=   " AND DCV_CODMNT = '"+oMntVolItem:GetCodMnt()+"'"
					cQuery +=   " AND DCV_CARGA  = '"+oMntVolItem:GetCarga()+"'"
					cQuery +=   " AND DCV_PEDIDO = '"+oMntVolItem:GetPedido()+"'"
					cQuery +=   " AND DCV_PRDORI = '"+aProdutos[nY,5]+"'"
					cQuery +=   " AND DCV_CODPRO = '"+oMntVolItem:GetProduto()+"'"
					cQuery +=   " AND DCV_LOTE   = '"+oMntVolItem:GetLoteCtl()+"'"
					cQuery +=   " AND DCV_SUBLOT = '"+oMntVolItem:GetNumLote()+"'"
					cQuery +=   " AND DCV_ITEM   = '"+(cAliasSC9)->C9_ITEM+"'"
					cQuery +=   " AND DCV_SEQUEN = '"+(cAliasSC9)->C9_SEQUEN+"'"
					cQuery +=   " AND DCV_STATUS = '1'"
					cQuery +=   " AND D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasDCV := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)
					TcSetField(cAliasDCV,'SOMADCV','N',aTamDCV[1],aTamDCV[2])

					nQtdSld := ((cAliasSC9)->C9_QTDLIB - ((cAliasDCV)->SOMADCV / nQtdMult))
					(cAliasDCV)->(dbCloseArea())

					If QtdComp(nQtdSld) > QtdComp(nQtdTot)
						nQtdVol := nQtdTot * nQtdMult
					Else
						nQtdVol := nQtdSld * nQtdMult
					EndIf
					If QtdComp(nQtdVol) <= 0
						(cAliasSC9)->(dbSkip())
						Loop
					EndIf
					nQtdTot -= (nQtdVol / nQtdMult)
					// DCV
					oVolumeItem:SetCodMnt(oMntVolItem:GetCodMnt())
					oVolumeItem:SetCarga(oMntVolItem:GetCarga())
					oVolumeItem:SetPedido(oMntVolItem:GetPedido())
					oVolumeItem:SetCodVol(cVolume)
					oVolumeItem:SetPrdOri(oMntVolItem:GetPrdOri())
					oVolumeItem:SetProduto(oMntVolItem:GetProduto())
					oVolumeItem:SetLoteCtl(oMntVolItem:GetLoteCtl())
					oVolumeItem:SetNumLote(oMntVolItem:GetNumLote())
					oVolumeItem:SetDtIni(dDatIni)
					oVolumeItem:SetHrIni(cHorIni)
					oVolumeItem:SetCodOpe(__CUSERID)
					oVolumeItem:SetItem((cAliasSC9)->C9_ITEM)
					oVolumeItem:SetSequen((cAliasSC9)->C9_SEQUEN)
					oVolumeItem:SetQuant(nQtdVol)
					oVolumeItem:AssignDCV()
					// DCT
					oMntVolItem:SetQtdEmb(oMntVolItem:GetQtdEmb() + nQtdVol)
					oMntVolItem:UpdateDCT()
				EndDo
				(cAliasSC9)->(dbCloseArea())
			EndIf
			If !lRet
				Exit
			EndIf
		Next nI
		// Atualiza o status para da DCV para liberado
		If lRet .And. oMntVolItem:oMntVol:GetLibPed() == "6" .And. oMntVolItem:oMntVol:GetStatus() == "3"
			oMntVolItem:oMntVol:LiberSC9()
		EndIf
		If !lRet
			DisarmTransaction()
		EndIf
	End Transaction

	If lRet .And. !IsTelNet()
		If DCS->DCS_STATUS == "3" .And. nAcao == 1
			// Pergunta se será feita a impressão da Etiqueta
			If WmsQuestion(STR0011,WMSA391A07) // Deseja imprimir as etiquetas de Volume?
				If Empty(SuperGetMV('MV_WMSLOCI',.F.,''))

					DEFINE MSDIALOG oDlgLI TITLE STR0012 From 50,50 to 120,280 PIXEL // Informe local da impressão

						@ 06,05 SAY STR0013 SIZE 50,8 OF oDlgLI PIXEL // Local de Impressão:"
						@ 05,60 MSGET oGetLI VAR cLocImp F3 'CB5' SIZE 50,06 WHEN .T. PICTURE '@!' OF oDlgLI PIXEL
						DEFINE SBUTTON FROM 21,083 TYPE 1 ACTION (nOpcLI := 1,oDlgLI:End()) ENABLE Of oDlgLI

					ACTIVATE DIALOG oDlgLI CENTERED

					If !CB5SetImp(cLocImp,IsTelNet())
						Alert(STR0014,WMSA391A08,.T.,3000,2) // Local de impressao invalido!
						lLocImp := .F.
					EndIf

				ElseIf !CB5SetImp(CBRLocImp('MV_WMSLOCI'),IsTelNet())
					Alert(STR0014,WMSA391A09,.T.,3000,2) // Local de impressao invalido!
					lLocImp := .F.
				EndIf
				If lLocImp
					cQuery := "SELECT DCU_CODVOL"
					cQuery +=  " FROM "+RetSqlName('DCU')+" DCU"
					cQuery += " WHERE DCU_FILIAL = '"+xFilial('DCU')+"'"
					cQuery +=   " AND DCU_CARGA = '"+DCS->DCS_CARGA+"'"
					cQuery +=   " AND DCU_PEDIDO = '"+DCS->DCS_PEDIDO+"'"
					cQuery +=   " AND DCU_CODMNT = '"+DCS->DCS_CODMNT+"'"
					cQuery +=   " AND DCU.D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasDCU := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCU,.F.,.T.)
					Do While (cAliasDCU)->(!Eof())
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
	EndIf
	RestArea(aAreaSC9)
	RestArea(aAreaDCV)
	RestArea(aAreaDCU)
	RestArea(aAreaDCT)
	RestArea(aAreaDCS)
Return lRet
//------------------------------------------------------------------
// Verifica se o produto distribuição realizada
//------------------------------------------------------------------
Function WMA391AQTD(cCarga,cPedido,cPrdori,cProduto,cLoteCtl,cNumLote,nQtdMnt)
Local lRet        := .T.
Local oMntVolItem := Nil
Local oDisSepItem := Nil
Local oProdComp   := Nil
Local aDisSep     := {}
Local nQtdOriMnt  := 0
Local nQtdEmbal   := 0
Local nQtdDis     := 0
Local nQtdOri     := 0
Local nQtdSDi     := 0
Local nQtdMult    := 0
Local nQtdMntAux  := 0
Local nI          := 0
Local cProdutAux  := ""
Local cPrdOriAux  := ""

Default cCarga   := Space(TamSX3("DCT_CARGA")[1])
Default cPedido  := Space(TamSX3("DCT_PEDIDO")[1])
Default cPrdOri  := Space(TamSX3("DCT_PRDORI")[1])
Default cProduto := Space(TamSX3("DCT_CODPRO")[1])
Default cLoteCtl := Space(TamSX3("DCT_LOTE")[1])
Default cNumLote := Space(TamSX3("DCT_SUBLOT")[1])
Default nQtdMnt  := 0

	oProdComp := WMSDTCProdutoComponente():New()
	oProdComp:SetPrdOri(cPrdOri)
	oProdComp:SetProduto(cProduto)
	oProdComp:EstProduto()
	aProduto := oProdComp:GetArrProd()
	
	For nI := 1 To Len(aProduto)
		cProdutAux := aProduto[nI][1]
		cPrdOriAux := aProduto[nI][3]
		nQtdMult   := aProduto[nI][2]
		nQtdMntAux := nQtdMnt * nQtdMult 
		
		//Valida se possui distribuição de separação, apenas se já não foi validado o volume
		If QtdComp(nQtdMnt) > QtdComp(0)
			oMntVolItem := WMSDTCMontagemVolumeItens():New()
			oMntVolItem:SetCarga(cCarga)
			oMntVolItem:SetPedido(cPedido)
			oMntVolItem:SetPrdOri(cPrdOriAux)
			oMntVolItem:SetProduto(cProdutAux)
			oMntVolItem:SetLoteCtl(cLoteCtl)
			oMntVolItem:SetNumLote(cNumLote)
			// Atribui o codigo da montagem do modelo de dados
			oMntVolItem:SetCodMnt(oMntVolItem:oMntVol:FindCodMnt())
			// Busca a quantidade origem
			aMntVol := oMntVolItem:CalcQtdMnt()
			nQtdOriMnt := aMntVol[1] // Quantidade total origem
			nQtdEmbal  := aMntVol[2] // Quantidade total montada
			If QtdComp(nQtdOriMnt) > QtdComp(0)
				oDisSepItem := WMSDTCDistribuicaoSeparacaoItens():New()
				//Valida se possui distribuição de separação, apenas se já não foi validado o volume
				oDisSepItem:SetCarga(cCarga)
				oDisSepItem:SetPedido(cPedido)
				oDisSepItem:SetPrdOri(cPrdOriAux)
				oDisSepItem:SetProduto(cProdutAux)
				oDisSepItem:SetLoteCtl(cLoteCtl)
				oDisSepItem:SetNumLote(cNumLote)
				// Busca quantidade sumarizada da distribuição de separação
				aDisSep := oDisSepItem:ChkQtdDis(oMntVolItem:GerAIdDCF())
				nQtdOri := aDisSep[1] // Quantidade original de montagens de volume com distribuição de separação
				nQtdDis := aDisSep[2] - nQtdEmbal // Quantidade distribuida
				nQtdSDi := nQtdOriMnt - nQtdOri // Calcula a diferença entre a quantidade a montar e a distribuir.
				If QtdComp(nQtdOri) > QtdComp(0) .And. QtdComp(nQtdMntAux) > QtdComp(nQtdDis + nQtdSDi)
					WmsMessage(WmsFmtMsg(STR0017,{{"[VAR01]",cProdutAux}}),WMSA391A13)  //Quantidade do produto [VAR01] da montagem não possui distribuição de separação, primeiro realize a distribuição!
					lRet := .F.
				EndIf
			EndIf
		EndIf
		If !lRet
			Exit
		EndIf
	Next nI
Return lRet
