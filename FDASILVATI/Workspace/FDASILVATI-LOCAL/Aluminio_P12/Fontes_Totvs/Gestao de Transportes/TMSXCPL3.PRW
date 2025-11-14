#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/{Protheus.doc} TMSXCPL3
	Responsável por exibir os dados dos eventos relacionados com a viagem intermediária
@author siegklenes.beulke
@since 22/03/2016
@version 1.0
@param cRgSrId, Regional da DJZ
@param cViagId, Viagem da DJZ
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL3(cRgSrId,cViagId)
	Local aRotina := MenuDef()
	Local oBrowse := FWMBrowse():New()
	Local nX
	oBrowse:SetAlias("DJV")
	oBrowse:SetMenuDef("")
	oBrowse:SetFilterDefault("@DJV_FILIAL = '" + xFilial('DJV') + "' AND DJV_RGSRID = '" + cRgSrId + "' AND DJV_VIAGID = '" + cViagId + "'")
	oBrowse:SetDescription("Histórico de viagens")
	oBrowse:AddLegend( "DJV_RESULT = '0'", "BLUE" , "Pendente" )
	oBrowse:AddLegend( "DJV_RESULT = '1'", "GREEN", "Sucesso"  )
	oBrowse:AddLegend( "DJV_RESULT = '2'", "RED"  , "Insucesso")
	
	For nX := 1 To Len(aRotina)
		If "VIEWDEF" $ aRotina[nX][2]
			oBrowse:AddButton(aRotina[nX][1],&("{|| FwExecView('" + aRotina[nX][1] + "','" + StrToKarr(aRotina[nX][2],'.')[2] + "'," + If(aRotina[nX][4] == 2,'',cValToChar(aRotina[nX][4])) + ")}") ,,aRotina[nX][4],,.F.)
		Else
			If At("(",aRotina[nX][2]) == 0
				aRotina[nX][2] += "()"
			EndIf
			oBrowse:AddButton(aRotina[nX][1],&("{|| " + aRotina[nX][2] + "}") ,,aRotina[nX][4],,.F.)
		EndIf
	Next nX
	oBrowse:Activate()
Return

Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE "Pesquisar"      ACTION "AxPesqui"                   OPERATION 1 ACCESS 0
	ADD OPTION aRotina TITLE "Visualizar"     ACTION "VIEWDEF.TMSXCPL3"           OPERATION 2 ACCESS 0
	
Return aRotina

Static Function ModelDef()
	Local oModel
	Local oStructDJV := FWFormStruct(1,"DJV")
	
	oModel := MPFormModel():New("TMSXCPL3", /*bPre*/, /* bPost*/, /*bCommit*/, /*bCancel*/)
	
	oModel:AddFields("TMSXCPL3_DJV", Nil, oStructDJV,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetDescription( "Histórico Viagem CPL" )
	oModel:GetModel( "TMSXCPL3_DJV" ):SetDescription( "Histórico Viagem CPL" )
	
Return oModel

Static Function ViewDef()
	Local oView := FWFormView():New()
	Local oModel := FWLoadModel("TMSXCPL3")
	Local oStructDJV := FWFormStruct(2,"DJV")
	
	oView:SetModel(oModel)
	oView:AddField("TMSXCPL3_DJV", oStructDJV)
	oView:CreateHorizontalBox( "MASTER", 100)
	oView:SetOwnerView("TMSXCPL3_DJV", "MASTER")
	
Return oView