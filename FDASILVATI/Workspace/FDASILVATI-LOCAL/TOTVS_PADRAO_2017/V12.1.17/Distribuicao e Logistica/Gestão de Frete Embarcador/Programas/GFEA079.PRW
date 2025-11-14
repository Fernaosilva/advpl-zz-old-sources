#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA079 Contratos Transporte

Generico.

Validação dos campos de tabela de transporte e negociação pra validar

@sample
GFEA079()

@author Equipe Frete Embarcador
@since 03/04/2018
@version 1.0

--------------------------------------------------------------------------------------------------/*/
Function GFEA079()
    Local oBrowse := Nil

	oBrowse := FWMBrowse():New()
	oBrowse:setAlias("GXT")
	oBrowse:setMenuDef("GFEA079")
	oBrowse:setDescription("Contratos de Transporte")
	oBrowse:Activate()
    
Return Nil  

//------------------------------------------------------------------------------
// Função MenuDef
//------------------------------------------------------------------------------


Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE "Pesquisar"  			 ACTION "AxPesqui" 				  OPERATION 1  ACCESS 0 //"Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar" 			 ACTION "VIEWDEF.GFEA079" 		  OPERATION 2  ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE "Incluir"    			 ACTION "VIEWDEF.GFEA079" 		  OPERATION 3  ACCESS 0 //"Incluir"
	ADD OPTION aRotina TITLE "Alterar"    			 ACTION "VIEWDEF.GFEA079" 		  OPERATION 4  ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE "Excluir"    			 ACTION "VIEWDEF.GFEA079" 		  OPERATION 5  ACCESS 0 //"Excluir"
	ADD OPTION aRotina TITLE "Gerar Tabela de Frete" ACTION "GFEA079A(GXT->GXT_NRCT)" OPERATION 10 ACCESS 0
	
Return aRotina

//------------------------------------------------------------------------------
// Função ModelDef
//------------------------------------------------------------------------------
Static Function ModelDef()
	Local oModel   
	
	oModel := MPFormModel():New("GFEA079", /* */, { |oX| GFEA079VAL( oX ) }, /**/, /**/, /*bCancel*/)
	oModel:AddFields('GFEA079_GXT',Nil, FWFormStruct(1,'GXT'))
	oModel:SetPrimaryKey({"GXT_FILIAL", "GXT_NRCT"})
	oModel:AddGrid("GFEA079_GXU", "GFEA079_GXT",FWFormStruct(1,'GXU'))
	oModel:SetRelation("GFEA079_GXU",{{"GXU_FILIAL","xFilial('GXU')"} ,{"GXU_NRCT","GXT_NRCT"}},"GXU_FILIAL+GXU_NRCT")
	oModel:SetActivate()
	
Return oModel

//------------------------------------------------------------------------------
// Função ViewDef
//------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel('GFEA079')
	Local oView    := FWFormView():New()
	Local oStruGXT := FWFormStruct(2,'GXT')
	Local oStruGXU := FWFormStruct(2,'GXU')
	
	oStruGXT:RemoveField( "GXT_FILIAL" )

	oView:SetModel(oModel)
	oView:AddField('GFEA079_GXT', oStruGXT, /**/ )
	oView:AddGrid('GFEA079_GXU',oStruGXU)
	
	oView:createHorizontalBox("MASTER", 70)
	oView:createHorizontalBox("DETAIL", 30)

	oView:SetOwnerView("GFEA079_GXT","MASTER")
	oView:SetOwnerView("GFEA079_GXU","DETAIL")
	
	oStruGXU:RemoveField("GXU_NRCT")
	oStruGXU:RemoveField("GXU_FILIAL")
	oView:AddIncrementField("GFEA079_GXU","GXU_SEQ")
		
Return oView

Function GFEA079VAL(oModel)
	Local oValContrato	:= GFEValidaContratoTransporte():New()
	Local nOpc        	:= (oModel:GetOperation())
	Local cMsgRetorno 	:= ""
	Local nX             := 0
	Local oModelGXU      := oModel:GetModel("GFEA079_GXU")
	 
	If nOpc == MODEL_OPERATION_INSERT .OR. nOpc == MODEL_OPERATION_UPDATE
		
		// "Seta" os dados necessários para execução do método de validação
		oValContrato:setCdtrp(FwFldGet('GXT_CDTRP'))
		oValContrato:setNrtab(FwFldGet('GXT_NRTAB'))
		oValContrato:setNrneg(FwFldGet('GXT_NRNEG'))
		
 		// Executa o método de validação
		oValContrato:Validar()
		// Verificado a situação após a execução
		If oValContrato:getStatus() == .F.
			// Busca o retorno da execução do método
			Help( ,, 'HELP',, oValContrato:getMensagem(), 1, 0,)
			oValContrato:Destroy()
			Return
		EndIf
		For nX := 1 To oModelGXU:Length()
			oModelGXU:GoLine(nX)
			If !oModelGXU:isDeleted()		
				oValContrato:setVlrFixo(oModelGXU:GetValue('GXU_VLFIX'))
		 		oValContrato:setVlrUnit(oModelGXU:GetValue('GXU_VLUNI'))	
		 		oValContrato:setVlrCarga(oModelGXU:GetValue('GXU_VLPER'))
		 		oValContrato:ValidarRotas()	
		 		// Verificado a situação após a execução
				If oValContrato:getStatus() == .F.
					// Busca o retorno da execução do método
					Help( ,, 'HELP',, oValContrato:getMensagem(), 1, 0,)
					oValContrato:Destroy()
					Return
				EndIf
			EndIf
			oValContrato:ClearData()
		Next
 		oValContrato:Destroy()
	EndIf
Return .T.