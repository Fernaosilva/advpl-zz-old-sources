#INCLUDE "WMSA320B.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"

#define WMSA320B01 "WMSA320B01"
#define WMSA320B02 "WMSA320B02"
#define WMSA320B03 "WMSA320B03"

// Esta função é só para o TDS reconhecer o fonte e poder gerar patch
Function WMSA320BDUMMY()
Return Nil

//----------------------------------------------------------
// ModelDef
//----------------------------------------------------------
Static Function ModelDef()
Local oModel     := Nil
Local oStructDCW := FWFormStruct(1,'DCW')
Local oStructDC1 := FWFormStruct(1,'DCZ')
Local oStructDCZ := FWFormStruct(1,'DCZ')
Local oStructDCY := FWFormStruct(1,'DCY')
Local aTamSX3    := TamSx3('DCZ_PROD')
Local bValCod    := FwBuildFeature(STRUCT_FEATURE_VALID,'StaticCall(WMSA320B,ValidField,A,B,C)')

	oStructDC1:AddField(RetTitle('DCZ_PROD'),STR0009,'DCZ_CODBAR','C',aTamSX3[1],aTamSX3[2],bValCod,Nil,Nil,Nil,Nil,Nil,Nil,.T.) // Código do produto ou código de barras do mesmo.

	oStructDC1:SetProperty('DCZ_PROD'  , MODEL_FIELD_KEY     , .F.)
	oStructDC1:SetProperty('DCZ_LOTE'  , MODEL_FIELD_KEY     , .F.)
	oStructDC1:SetProperty('DCZ_SUBLOT', MODEL_FIELD_KEY     , .F.)
	oStructDC1:SetProperty('DCZ_QTCONF', MODEL_FIELD_KEY     , .F.)

	oStructDC1:SetProperty('DCZ_DPROD' , MODEL_FIELD_INIT    , Nil)
	oStructDC1:SetProperty('DCZ_PRDORI', MODEL_FIELD_OBRIGAT , .F.)
	oStructDC1:SetProperty('DCZ_EMBARQ', MODEL_FIELD_OBRIGAT , .F.)
	oStructDC1:SetProperty('DCZ_OPER'  , MODEL_FIELD_OBRIGAT , .F.)
	oStructDC1:SetProperty('DCZ_PROD'  , MODEL_FIELD_OBRIGAT , .F.)
	oStructDC1:SetProperty('DCZ_QTCONF', MODEL_FIELD_OBRIGAT , .F.)

	oStructDCY:SetProperty('*', MODEL_FIELD_OBRIGAT , .F.)

	oStructDC1:AddField(STR0013,STR0014,'DCZ_TPPROD','C',1,0,,/*bWhen*/,{"1","2"},.F.,Nil,.F.,.F./*lNoUpd*/,.F.) //Considerar //Considerar como produto ou componente?

	oStructDC1:SetProperty('DCZ_LOTE'  , MODEL_FIELD_WHEN    , FwBuildFeature(STRUCT_FEATURE_WHEN,'StaticCall(WMSA320B,WhenField,A,B)'))
	oStructDC1:SetProperty('DCZ_SUBLOT', MODEL_FIELD_WHEN    , FwBuildFeature(STRUCT_FEATURE_WHEN,'StaticCall(WMSA320B,WhenField,A,B)'))
	oStructDC1:SetProperty('DCZ_TPPROD', MODEL_FIELD_WHEN    , FwBuildFeature(STRUCT_FEATURE_WHEN,'StaticCall(WMSA320B,WhenField,A,B)'))
	
	
	// cID     Identificador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New('WMSA320B', /*bPre*/, /*bPost*/,{|oModel| GravaDados(oModel)},/*bCancel*/)
	// cId          Identificador do modelo
	// cOwner       Identificador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição

	oModel:AddFields('WMSA320BDCW', Nil, oStructDCW,/*bPre*/, /*bPost*/,/*bLoad*/)
	oModel:AddFields('WMSA320BGER', 'WMSA320BDCW', oStructDC1,/*bPre*/,/*bPost*/,{ |oModel| ''} /*bLoad*/)

	oModel:AddRules('WMSA320BGER', 'DCZ_LOTE'  , 'WMSA320BGER', 'DCZ_PROD', 3)
	oModel:AddRules('WMSA320BGER', 'DCZ_SUBLOT', 'WMSA320BGER', 'DCZ_PROD', 3)
	oModel:AddRules('WMSA320BGER', 'DCZ_TPPROD', 'WMSA320BGER', 'DCZ_PROD', 3)
	oModel:AddRules('WMSA320BGER', 'DCZ_QTCONF', 'WMSA320BGER', 'DCZ_PROD', 3)
	
	aTamSX3 := TamSx3('DCZ_QTCONF')
	// Adiciona um campo para descontar o que já estava gravado em outra conferência
	oStructDCZ:AddField(RetTitle('DCZ_QTCONF'),STR0010,'DCZ_QTCFAT','N',aTamSX3[1],aTamSX3[2],Nil,Nil,Nil,Nil,{||DCZ->DCZ_QTCONF},Nil,Nil,.T.) // Quantidade conferida anterior.
	oModel:AddGrid( 'WMSA320BDCZ', 'WMSA320BDCW', oStructDCZ, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	oModel:SetRelation( 'WMSA320BDCZ',{{'DCZ_FILIAL',"xFilial('DCZ')"},{'DCZ_EMBARQ','DCW_EMBARQ'}} , DCZ->( IndexKey(1) ))
	oModel:GetModel('WMSA320BDCZ'):SetNoInsertLine(.T.)
	oModel:GetModel('WMSA320BDCZ'):SetNoDeleteLine(.T.)
	oModel:GetModel('WMSA320BDCZ'):SetOptional(.T.)

	oModel:AddGrid( 'WMSA320BDCY', 'WMSA320BDCW', oStructDCY)
	oModel:SetRelation( 'WMSA320BDCY',{{'DCY_FILIAL',"xFilial('DCY')"},{'DCY_EMBARQ','DCW_EMBARQ'}} , DCY->( IndexKey(1) ))
	oModel:GetModel('WMSA320BDCY'):SetOptional(.T.)

	oModel:GetModel('WMSA320BDCW'):SetDescription(STR0001) // Conferência
	oModel:GetModel('WMSA320BDCW'):SetOnlyQuery(.T.)

	oModel:SetDescription('WMSA320BDCW')
	oModel:SetPrimaryKey({'DCZ_EMBARQ','DCZ_OPER','DCZ_PRDORI','DCZ_PROD','DCZ_LOTE','DCZ_SUBLOT'})

	oModel:GetModel('WMSA320BGER'):SetDescription(STR0001) // Conferência
	oModel:GetModel('WMSA320BGER'):SetOnlyQuery(.T.)
Return oModel
//----------------------------------------------------------
// ViewDef
//----------------------------------------------------------
Static Function ViewDef()
Local oModel     := FWLoadModel('WMSA320B')
Local oStructDC1 := FWFormStruct(2,'DCZ')
Local oStructDCZ := FWFormStruct(2,'DCZ')
Local oView      := FWFormView():New()
	
	oStructDC1:RemoveField('DCZ_PRDORI') // Esconde o campo produto
	oStructDC1:RemoveField('DCZ_PROD')   // Esconde o campo produto
	oStructDC1:RemoveField('DCZ_EMBARQ')
	oStructDC1:RemoveField('DCZ_OPER')
	oStructDC1:RemoveField('DCZ_NOMFUN')
	
	oStructDC1:AddField('DCZ_CODBAR','01',RetTitle('DCZ_PROD'),STR0009,Nil,'GET', '@!', Nil, /*cLookUp*/,.T., /*cFolder*/, /*cGroup*/, /*aComboValues*/, /*nMaxLenCombo*/, /*cIniBrow*/, .T.) //"Código do produto ou código de barras do mesmo."
	oStructDC1:SetProperty('DCZ_DPROD' ,MVC_VIEW_ORDEM,'02')
	oStructDC1:SetProperty('DCZ_LOTE'  ,MVC_VIEW_ORDEM,'03')
	oStructDC1:SetProperty('DCZ_SUBLOT',MVC_VIEW_ORDEM,'04')
	oStructDC1:AddField('DCZ_TPPROD','05',STR0013,STR0014,Nil,'GET',"",Nil,Nil/*cLookUp*/,.T./*lCanChange*/,Nil,Nil,{"1=Produto","2=Componente"},Nil,Nil,.T.) //Considerar //Considerar como produto ou componente?
	oStructDC1:SetProperty('DCZ_QTCONF',MVC_VIEW_ORDEM,'06')
	
	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
	// oStruct - Objeto do model a se associar a view.
	// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.
	oView:CreateHorizontalBox( 'MASTER' , 35,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddField( 'WMSA320BGER' , oStructDC1)

	oView:CreateHorizontalBox( "DETAIL" , 65,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddGrid('WMSA320BDCZ', oStructDCZ,,,{ || RegInfCof(oModel,oView)} )
	oView:SetOnlyView('WMSA320BDCZ')

	oView:EnableTitleView("WMSA320BGER", STR0011) // Itens Conferência
	oView:EnableTitleView("WMSA320BDCZ", STR0012) // Produtos
	// Associa um View a um box
	oView:SetOwnerView('WMSA320BGER', 'MASTER')
	oView:SetOwnerView('WMSA320BDCZ', 'DETAIL')
Return oView
//----------------------------------------------------------------------------//
// Função responsável por validar a edição do campo
//----------------------------------------------------------------------------//
Static Function WhenField(oModel,cField)
Local lRet      := .T.
Local lWmsNew   := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local cProduto  := oModel:GetValue("DCZ_PROD")
Local cPrdOri   := oModel:GetValue("DCZ_PROD")
Local cQuery    := ""
Local cAliasQry := ""
Local cAliasD11 := ""
Local nCont     := 0
Local oView     := Nil

	If cField == "DCZ_LOTE"
		lRet := Rastro(oModel:GetValue('DCZ_PROD'))
	ElseIf cField == "DCZ_SUBLOT" //Não deve permitir informar sublote se o tipo da conferência é de Pré-Nota
		If	DCW->DCW_TPCONF <> "2"
			lRet := .F.
		Else
			lRet := Rastro(oModel:GetValue('DCZ_PROD'),'S')
		EndIf
	ElseIf cField == "DCZ_TPPROD"
		cQuery := "SELECT DCY.DCY_PRDORI,"
		cQuery +=       " DCY.DCY_PROD"
		cQuery +=  " FROM "+RetSqlName("DCY")+" DCY"
		cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial("DCY")+"'"
		cQuery +=   " AND DCY.DCY_EMBARQ = '"+DCW->DCW_EMBARQ+"'"
		cQuery +=   " AND DCY.DCY_PROD   = '"+oModel:GetValue("DCZ_PROD")+"'"
		cQuery +=   " AND DCY.DCY_LOTE   = '"+oModel:GetValue("DCZ_LOTE")+"'"
		cQuery +=   " AND DCY.DCY_SUBLOT ='"+oModel:GetValue("DCZ_SUBLOT")+"'"
		cQuery +=   " AND DCY.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
		While (cAliasQry)->(!Eof())
			If (cAliasQry)->DCY_PRDORI <> (cAliasQry)->DCY_PROD
				cPrdOri := (cAliasQry)->DCY_PRDORI
			EndIf
			nCont++
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())
		If lWmsNew .And. nCont == 0 .And. cPrdOri == cProduto
			cQuery := "SELECT D11.D11_PRDORI"
			cQuery +=  " FROM "+RetSqlName("D11")+" D11"
			cQuery += " WHERE D11.D11_FILIAL = '"+xFilial("D11")+"'"
			cQuery +=   " AND D11.D11_PRDCMP = '"+cProduto+"'"
			cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasD11 := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD11,.F.,.T.)
			If (cAliasD11)->(!Eof())
				nCont   := 2
			EndIf
			(cAliasD11)->(dbCloseArea())
		EndIf 
		If nCont <= 1
			If cPrdOri <> cProduto
				If oModel:GetValue('DCZ_TPPROD') <> '2'
					oModel:LoadValue('DCZ_TPPROD','2')
				EndIf
			Else
				If oModel:GetValue('DCZ_TPPROD') <> '1'
					oModel:LoadValue('DCZ_TPPROD','1')
				EndIf
			EndIf
			oView := FWViewActive()
			oView:EvalChanges()
			lRet := .F.
		EndIf
	EndIf
Return lRet
//----------------------------------------------------------------------------//
//-- Função responsável pela validação dos campos
//----------------------------------------------------------------------------//
Static Function ValidField(oModel,cField,xValue)
Local lRet      := .T.
Local oView     := FWViewActive()
Local aProduto  := {}
Local cProduto  := ""
Local cPrdOri   := ""
Local cLoteCtl  := ""
Local cSubLote  := ""
Local nQtde     := 0

	If cField == "DCZ_CODBAR"
		aProduto := CBRetEtiEAN(xValue)
		If Len(aProduto) > 0
			cProduto := aProduto[1]
			If ExistBlock("CBRETEAN")
				nQtde := aProduto[2]
			EndIf
			cLoteCtl := Padr(aProduto[3],Len(SDB->DB_LOTECTL))
		Else
			aProduto := CBRetEti(xValue, '01')
			If Len(aProduto) > 0
				cProduto := aProduto[1]
				nQtde    := aProduto[2]
				cLoteCtl := Padr(aProduto[16],Len(SDB->DB_LOTECTL))
				cSubLote := Padr(aProduto[17],Len(SDB->DB_NUMLOTE))
			EndIf
		EndIf
		If Empty(cProduto)
			oModel:oFormModel:SetErrorMessage('WMSA320BGER', 'DCZ_PROD','WMSA320BGER','DCZ_PROD',,STR0001,STR0005) // Produto inválido/Informar o código do produto código de barras ou EAN do produto!
			oModel:ClearField('DCZ_CODBAR')
			oModel:ClearField('DCZ_PRDORI')
			oModel:ClearField('DCZ_PROD'  )
			oModel:ClearField('DCZ_DPROD' )
			oModel:ClearField('DCZ_LOTE'  )
			oModel:ClearField('DCZ_SUBLOT')
			oModel:ClearField('DCZ_QTCONF')

			oView:Refresh()
			lRet := .F.
		Else
			cPrdOri := cProduto
			oModel:LoadValue('DCZ_PRDORI',cProduto)
			oModel:LoadValue('DCZ_PROD',cProduto)
			oModel:LoadValue('DCZ_DPROD',RetField('SB1',1,xFilial('SB1')+cProduto,'SB1->B1_DESC'))
			oModel:LoadValue('DCZ_LOTE',cLoteCtl)
			oModel:LoadValue('DCZ_SUBLOT',cSubLote)
			oModel:LoadValue('DCZ_QTCONF',nQtde)
		EndIf
	EndIf
Return lRet
//----------------------------------------------------------
/*/{Protheus.doc} RegInfCof
Validação para confirmação de inclusão no grid

@author  Alexsander Burigo Corrêa
@version P11 R7
@Since   01/08/12
@obs     Validação para confirmação de inclusão no grid

/*/
//----------------------------------------------------------
Static Function RegInfCof(oModel,oView)
Local oModelDCW := oModel:GetModel('WMSA320BDCW')
Local oModelDC1 := oModel:GetModel('WMSA320BGER')
Local oModelDCZ := oModel:GetModel('WMSA320BDCZ')
Local oModelDCY := oModel:GetModel('WMSA320BDCY')
Local cPrdOri   := ""
Local cProduto  := oModelDC1:GetValue('DCZ_PROD')
Local lConfirma := .T.
Local lContinua := .F.
Local lWmsNew   := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local cQuery    := ""
Local cAliasQry := ""
Local cAliasD11 := ""
Local oProdComp := IIf(lWmsNew,WMSDTCProdutoComponente():New(),Nil)
Local aProdComp := {}
Local nI        := 0
	
	// Verifica produto
	If Empty(cProduto)
		lConfirma := .F.
	EndIf
	// Verifica lote
	If lConfirma .And. Rastro(cProduto) .And. Empty(oModelDC1:GetValue('DCZ_LOTE'))
		WmsMessage(STR0002,WMSA320B01,2) //"Lote Inválido"
		lConfirma := .F.
	EndIf
	//Verifica sub-lote
	If lConfirma .And.DCW->DCW_TPCONF == "2" .And. Rastro(cProduto,'S') .And. Empty(oModelDC1:GetValue('DCZ_SUBLOT')) 
		WmsMessage(STR0003,WMSA320B02,2) //"Sub-Lote inválido!"    
		lConfirma := .F.
	EndIf
	//Verifica quantidade
	If lConfirma .And. oModelDC1:GetValue('DCZ_QTCONF') <= 0
		WmsMessage(STR0004,WMSA320B03,2) //"Quantidade inválida!"
		lConfirma := .F.
	EndIf
	// Preenche modelo de dados
	If lConfirma
		cProduto := oModelDC1:GetValue('DCZ_PROD')
		cPrdOri := cProduto
		// Verifica se é o novo WMS
		If !lWmsNew
			aAdd(aProdComp,{oModelDC1:GetValue('DCZ_PROD'),1,oModelDC1:GetValue('DCZ_PROD')})
		Else
			If !oModelDC1:GetValue("DCZ_TPPROD") == "1"
				// Verificar se produto existe na DCY como produto e componente ao mesmo tempo
				cQuery := " SELECT DCY.DCY_PRDORI,"
				cQuery +=        " DCY.DCY_PROD,"
				cQuery +=        " DCY.DCY_LOTE,"
				cQuery +=        " DCY.DCY_SUBLOT"
				cQuery += " FROM "+RetSqlName('DCY')+" DCY"
				cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial('DCY')+"'"
				cQuery += " AND DCY.DCY_EMBARQ = '"+oModelDCZ:GetValue('DCZ_EMBARQ')+"'"
				cQuery += " AND DCY.DCY_PROD = '"+cProduto+"'"
				cQuery += " AND DCY.DCY_LOTE = '"+oModelDC1:GetValue('DCZ_LOTE')+"'"
				cQuery += " AND DCY.DCY_SUBLOT = '"+oModelDC1:GetValue('DCZ_SUBLOT')+"'"
				cQuery += " AND DCY.DCY_PRDORI <> DCY.DCY_PROD"
				cQuery += " AND DCY.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasQry := GetNextAlias()
				dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
				If (cAliasQry)->(!Eof())
					cPrdOri := (cAliasQry)->DCY_PRDORI
				EndIf
				(cAliasQry)->(dbCloseArea())
				If lWmsNew .And. cPrdOri == cProduto
					cQuery := "SELECT D11.D11_PRDORI"
					cQuery +=  " FROM "+RetSqlName("D11")+" D11"
					cQuery += " WHERE D11.D11_FILIAL = '"+xFilial("D11")+"'"
					cQuery +=   " AND D11.D11_PRDCMP = '"+cProduto+"'"
					cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasD11 := GetNextAlias()
					dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD11,.F.,.T.)
					If (cAliasD11)->(!Eof())
						cPrdOri := (cAliasD11)->D11_PRDORI
					EndIf
					(cAliasD11)->(dbCloseArea())
				EndIf
			EndIf
			oProdComp:SetPrdOri(IIf(cProduto <> cPrdOri,cPrdOri,cProduto))
			If oProdComp:LoadData(3) .And. oProdComp:GetNivel() == 1
				oProdComp:EstProduto()
				aProdComp:= oProdComp:GetArrProd()
				If Len(aProdComp) == 1
					For nI := 1 To oModelDCY:length()
						oModelDCY:GoLine(nI)
						If oModelDCY:GetValue('DCY_PROD') == cProduto .AND. ;
							oModelDCY:GetValue('DCY_LOTE') == oModelDC1:GetValue('DCZ_LOTE') .AND.;
							oModelDCY:GetValue('DCY_SUBLOT') == oModelDC1:GetValue('DCZ_SUBLOT')
							If oModelDCY:GetValue('DCY_PRDORI') <> oModelDCY:GetValue('DCY_PROD')
								cPrdOri := oModelDCY:GetValue('DCY_PRDORI')
							EndIf
						EndIf
					Next nI
					// Quando selecionado que considera produto ao invés de componente
					If oModelDC1:GetValue("DCZ_TPPROD") == '1'
						cPrdOri := cProduto
					EndIf
					aProdComp[1][3] := cPrdOri
				EndIf
			Else
				aAdd(aProdComp,{oModelDC1:GetValue('DCZ_PROD'),1,oModelDC1:GetValue('DCZ_PROD')})
			EndIf
		EndIf
		
		For nI := 1 To Len(aProdComp)
			// Cria itens na DCY
			If !oModelDCY:SeekLine({{'DCY_PRDORI', aProdComp[nI][3]},;
									  {'DCY_PROD'  , aProdComp[nI][1]},;
									  {'DCY_LOTE'  , oModelDC1:GetValue('DCZ_LOTE')},;
									  {'DCY_SUBLOT', oModelDC1:GetValue('DCZ_SUBLOT')}})
				oModelDCY:GoLine(oModelDCY:Length())
				If !oModelDCY:IsEmpty()
					oModelDCY:AddLine()
				EndIf
		
				oModelDCY:SetValue('DCY_FILIAL', xFilial('DCY'))
				oModelDCY:SetValue('DCY_EMBARQ', oModelDCZ:GetValue('DCZ_EMBARQ'))
				oModelDCY:SetValue('DCY_PRDORI', aProdComp[nI][3])
				oModelDCY:SetValue('DCY_PROD'  , aProdComp[nI][1])
				oModelDCY:SetValue('DCY_DPROD' , RetField('SB1',1,xFilial('SB1')+cPrdOri,'SB1->B1_DESC'))
				oModelDCY:SetValue('DCY_LOTE'  , oModelDC1:GetValue('DCZ_LOTE'))
				oModelDCY:SetValue('DCY_SUBLOT', oModelDC1:GetValue('DCZ_SUBLOT'))
				oModelDCY:SetValue('DCY_QTORIG', 0)
				oModelDCY:SetValue('DCY_QTCONF', 0)
			EndIf
			lContinua := .F.
			If cProduto <> cPrdOri
				If cProduto == aProdComp[nI][1]
					lContinua := .T.
				EndIf
			Else
				lContinua := .T.
			EndIf
			If lContinua		
				// Atualiza itens na DCZ
				oModelDCZ:GoLine(oModelDCZ:Length())
				If oModelDCZ:IsEmpty()
					oModelDCZ:SetValue('DCZ_FILIAL', xFilial('DCZ'))
					oModelDCZ:SetValue('DCZ_EMBARQ', oModelDCW:GetValue('DCW_EMBARQ'))
					oModelDCZ:SetValue('DCZ_OPER'  , __cUserID)
					oModelDCZ:SetValue('DCZ_NOMFUN', RetField('DCD',1,xFilial('DCD')+__cUserID,'DCD->DCD_NOMFUN'))
					oModelDCZ:SetValue('DCZ_PRDORI', aProdComp[nI][3]) // Produto origem
					oModelDCZ:SetValue('DCZ_PROD'  , aProdComp[nI][1]) // Produto componente
					oModelDCZ:SetValue('DCZ_DPROD' , RetField('SB1',1,xFilial('SB1')+cProduto,'SB1->B1_DESC'))
					oModelDCZ:SetValue('DCZ_LOTE'  , oModelDC1:GetValue('DCZ_LOTE'))
					oModelDCZ:SetValue('DCZ_SUBLOT', oModelDC1:GetValue('DCZ_SUBLOT'))
					oModelDCZ:SetValue('DCZ_QTCONF', Iif(oModelDC1:GetValue('DCZ_PROD') == aProdComp[nI][3],(oModelDC1:GetValue('DCZ_QTCONF') * aProdComp[nI][2]),oModelDC1:GetValue('DCZ_QTCONF')) )
					oModelDCZ:SetValue('DCZ_QTCFAT', 0)
				ElseIf oModelDCZ:SeekLine({{'DCZ_OPER'  , __cUserID},;
										   {'DCZ_PRDORI', aProdComp[nI][3]},;
										   {'DCZ_PROD'  , aProdComp[nI][1]},;
										   {'DCZ_LOTE'  , oModelDC1:GetValue('DCZ_LOTE')},;
										   {'DCZ_SUBLOT', oModelDC1:GetValue('DCZ_SUBLOT')}})
					oModelDCZ:SetValue('DCZ_QTCONF', oModelDCZ:GetValue('DCZ_QTCONF') + (Iif(oModelDC1:GetValue('DCZ_PROD') == aProdComp[nI][3],(oModelDC1:GetValue('DCZ_QTCONF') * aProdComp[nI][2]),oModelDC1:GetValue('DCZ_QTCONF'))) )
				Else
					oModelDCZ:SetNoInsertLine( .F. )
					oModelDCZ:AddLine()
					oModelDCZ:SetValue('DCZ_FILIAL', xFilial('DCZ'))
					oModelDCZ:SetValue('DCZ_EMBARQ', oModelDCW:GetValue('DCW_EMBARQ'))
					oModelDCZ:SetValue('DCZ_OPER'  , __cUserID)
					oModelDCZ:SetValue('DCZ_NOMFUN', RetField('DCD',1,xFilial('DCD')+__cUserID,'DCD->DCD_NOMFUN'))
					oModelDCZ:SetValue('DCZ_PRDORI', aProdComp[nI][3]) // Produto origem
					oModelDCZ:SetValue('DCZ_PROD'  , aProdComp[nI][1]) // Produto componente
					oModelDCZ:SetValue('DCZ_DPROD' , RetField('SB1',1,xFilial('SB1')+cProduto,'SB1->B1_DESC'))
					oModelDCZ:SetValue('DCZ_LOTE'  , oModelDC1:GetValue('DCZ_LOTE'))
					oModelDCZ:SetValue('DCZ_SUBLOT', oModelDC1:GetValue('DCZ_SUBLOT'))
					oModelDCZ:SetValue('DCZ_QTCONF', Iif(oModelDC1:GetValue('DCZ_PROD') == aProdComp[nI][3],(oModelDC1:GetValue('DCZ_QTCONF') * aProdComp[nI][2]),oModelDC1:GetValue('DCZ_QTCONF')))
					oModelDCZ:SetValue('DCZ_QTCFAT', 0)
					oModelDCZ:SetNoInsertLine( .T. )
				EndIf
			EndIf
		Next nI
		oModelDCZ:GoLine(1)
	EndIf
	oModelDC1:ClearField('DCZ_CODBAR')
	oModelDC1:ClearField('DCZ_PRDORI')
	oModelDC1:ClearField('DCZ_PROD'  )
	oModelDC1:ClearField('DCZ_DPROD' )
	oModelDC1:ClearField('DCZ_LOTE'  )
	oModelDC1:ClearField('DCZ_SUBLOT')
	oModelDC1:ClearField('DCZ_QTCONF')

	oView:Refresh()
Return .T.
//----------------------------------------------------------
/*/{Protheus.doc} GravaDados
Realiza o commit dos dados no model e atualiza as informações
na DCY e DCW

@author  Guilherme Alexandre Metzger
@version P11
@since   18/11/14
/*/
//----------------------------------------------------------
Static Function GravaDados(oModel)
Return FwFormCommit(oModel,,{||.T.},{|oModel| bInTTSAtuMVC(oModel)})

Static Function bInTTSAtuMVC(oModel)
Local oModelAti := FWModelActive()	
Return A320COFDCY(oModelAti:GetModel("WMSA320BDCW"):GetValue("DCW_EMBARQ"))