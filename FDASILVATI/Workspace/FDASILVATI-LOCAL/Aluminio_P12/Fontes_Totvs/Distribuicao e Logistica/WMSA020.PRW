#INCLUDE 'PROTHEUS.CH'  
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'WMSA020.CH'

#DEFINE WMSA02001 "WMSA02001"
#DEFINE WMSA02002 "WMSA02002"

//----------------------------------------------------------
/*/{Protheus.doc} WMSA020 - Cadastro de Normas

@author  SIGAWMS
@version P11
@since   25/02/15
/*/
//----------------------------------------------------------
Function WMSA020()
Local oBrowse
	If AMiIn(39,42) // Somente autorizado para OMS e WMS
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('DC2')         // Alias da tabela utilizada
		oBrowse:SetDescription(STR0001) // Descrição do browse "Cadastro de Normas"
		oBrowse:SetMenuDef('WMSA020')   // Nome do fonte onde esta a função MenuDef
		oBrowse:SetAmbiente(.F.)        // Desabilita opção Ambiente do menu Ações Relacionadas
		oBrowse:SetWalkThru(.F.)        // Desabilita opção WalkThru do menu Ações Relacionadas
		oBrowse:Activate()
	EndIf
Return
//----------------------------------------------------------
// Função MenuDef
//----------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
	ADD OPTION aRotina TITLE STR0009 ACTION 'AxPesqui'        OPERATION 1 ACCESS 0 // Pesquisar
	ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.WMSA020' OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.WMSA020' OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.WMSA020' OPERATION 4 ACCESS 0 // Alterar
	ADD OPTION aRotina TITLE STR0008 ACTION 'VIEWDEF.WMSA020' OPERATION 5 ACCESS 0 // Excluir
Return aRotina
//----------------------------------------------------------
// Função ModelDef
//----------------------------------------------------------
Static Function ModelDef()
Local oModel := MPFormModel():New('WMSA020')
Local oStruDC2 := FWFormStruct(1, 'DC2')
Local bValid := FWBuildFeature( STRUCT_FEATURE_VALID, "StaticCall(WMSA020,ValidField,A,B,C)" )

	oStruDC2:SetProperty('DC2_LASTRO' ,MODEL_FIELD_VALID,bValid)
	oStruDC2:SetProperty('DC2_CAMADA' ,MODEL_FIELD_VALID,bValid)
	
	oModel:AddFields('DC2MASTER', /*cOwner*/, oStruDC2)
Return oModel
//----------------------------------------------------------
// Função ViewDef
//----------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel('WMSA020')
Local oView    := FWFormView():New()
Local oStruDC2 := FWFormStruct(2, 'DC2')
	oView:SetModel(oModel)
	oView:AddField('VIEWDC2', oStruDC2, 'DC2MASTER')
Return oView
//----------------------------------------------------------
// Função de validação dos campos
//----------------------------------------------------------
Static Function ValidField(oModel,cField,xValue)
Local lRet := .T.
	If cField == "DC2_LASTRO" .Or. cField == "DC2_CAMADA"
		lRet := ValidSaldo(oModel:GetValue('DC2_CODNOR'))
		If !lRet
			oModel:GetModel():SetErrorMessage(oModel:GetId(),cField,,,WMSA02002,STR0003,STR0004) // Não é possível alterar o lastro e camada de uma norma que já possua saldo em estoque."###"Cadastre uma nova norma com lastro x camada diferente ou espere o saldo de estoque relacionado com a sequência de abastecimento que utiliza esta norma ser consumido ou revertido.
		EndIf
	EndIf
Return lRet

//----------------------------------------------------------
// Função de validação para avaliar se possui saldo
// no armazém para estruturas que utilizam a norma
//----------------------------------------------------------
Static Function ValidSaldo(cCodNor)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local lReturn   := .T.
Local lWmsNew   := SuperGetMV("MV_WMSNEW", .F., .F.)
	If !lWmsNew
		// Avalia se possui saldo no armazém para estrturas que utilizam esta norma
		// Neste caso não pode deixar alterar o lastro x camada
		cQuery := "SELECT DISTINCT 1 SBF_EXISTE"
		cQuery +=  " FROM "+RetSqlName("DC3")+" DC3"
		cQuery += " INNER JOIN "+RetSqlName("SBF")+" SBF"
		cQuery +=    " ON SBF.BF_FILIAL = '"+xFilial("SBF")+"'"
		cQuery +=   " AND SBF.BF_LOCAL = DC3_LOCAL"
		cQuery +=   " AND SBF.BF_ESTFIS = DC3_TPESTR"
		cQuery +=   " AND SBF.BF_PRODUTO = DC3_CODPRO"
		cQuery += " WHERE DC3_FILIAL = '"+xFilial("DC3")+"'"
		cQuery +=   " AND DC3_CODNOR = '"+cCodNor+"'"
		cQuery +=   " AND SBF.BF_QUANT > 0"
		cQuery +=   " AND DC3.D_E_L_E_T_ = ' '"
		cQuery +=   " AND SBF.D_E_L_E_T_ = ' '"
	Else
		// Avalia se possui saldo no armazém para estrturas que utilizam esta norma
		// Neste caso não pode deixar alterar o lastro x camada
		cQuery := " SELECT DISTINCT 1 D14_EXISTE"
		cQuery +=   " FROM "+RetSqlName("DC3")+" DC3"
		cQuery +=  " INNER JOIN "+RetSqlName("D14")+" D14"
		cQuery +=     " ON D14.D14_FILIAL = '"+xFilial("D14")+"'"
		cQuery +=    " AND D14.D14_LOCAL = DC3_LOCAL"
		cQuery +=    " AND D14.D14_ESTFIS = DC3_TPESTR"
		cQuery +=    " AND D14.D14_PRODUT = DC3_CODPRO"
		cQuery +=  " WHERE DC3_FILIAL = '"+xFilial("DC3")+"'"
		cQuery +=    " AND DC3_CODNOR = '"+cCodNor+"'"
		cQuery +=    " AND D14.D14_QTDEST > 0"
		cQuery +=    " AND DC3.D_E_L_E_T_ = ' '"
		cQuery +=    " AND D14.D_E_L_E_T_ = ' '"
	EndIf
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	If (cAliasQry)->(!Bof() .And. !Eof())
		lReturn := .F.
	EndIf
	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaAnt)
Return lReturn
