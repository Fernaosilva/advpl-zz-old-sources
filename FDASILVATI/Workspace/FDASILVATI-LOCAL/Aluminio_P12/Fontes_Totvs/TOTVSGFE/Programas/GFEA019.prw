#INCLUDE "PROTHEUS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA019
Cadastro de Tabelas de Prazos e Distâncias
Uso Geral.

@author Israel A. Possoli
@since 06/02/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA019()
	Local oBrowse

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GUN")
	oBrowse:SetMenuDef("GFEA019")
	oBrowse:SetDescription("Tabela de Prazos e Distâncias")
	oBrowse:Activate()
Return(Nil)


Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina TITLE "Pesquisar" 	ACTION "AxPesqui"        	OPERATION 1  ACCESS 0  	// "Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar" 	ACTION "VIEWDEF.GFEA019" 	OPERATION 2  ACCESS 0  	// "Visualizar"
	ADD OPTION aRotina TITLE "Incluir" 		ACTION "VIEWDEF.GFEA019" 	OPERATION 3  ACCESS 0  	// "Incluir"
	ADD OPTION aRotina TITLE "Alterar" 		ACTION "VIEWDEF.GFEA019" 	OPERATION 4  ACCESS 0  	// "Alterar"
	ADD OPTION aRotina TITLE "Excluir" 		ACTION "VIEWDEF.GFEA019" 	OPERATION 5  ACCESS 0  	// "Excluir"
	ADD OPTION aRotina TITLE "Copiar" 		ACTION "VIEWDEF.GFEA019"	OPERATION 9  ACCESS 0  	// "Copiar"
	ADD OPTION aRotina TITLE "Imprimir" 	ACTION "VIEWDEF.GFEA019" 	OPERATION 8  ACCESS 0   // "Imprimir"
Return aRotina


Static Function ModelDef()
	Local oModel

	oModel := MPFormModel():New("GFEA019", /* */, { |oX| GFEA019VAL( oX ) }, /**/, /**/, /*bCancel*/)
	oModel:AddFields("GFEA019_GUN", Nil, FWFormStruct(1,"GUN"),/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetPrimaryKey({"GUN_FILIAL", "GUN_CODTAB"})
	// oModel:SetVldActivate ( { |oX| GFEA020DEL( oX ) } )
Return oModel


Static Function ViewDef()
	Local oModel  := FWLoadModel("GFEA019")
	Local oStruct := FWFormStruct(2,"GUN")
	Local oView   := Nil
	
	oStruct:AddGroup("GrpId"    , "Identificação"   , "1", 2)
	oStruct:AddGroup("GrpOri"   , "Origem"          , "1", 2)
	oStruct:AddGroup("GrpDes"   , "Destino"         , "1", 2)
	oStruct:AddGroup("GrpOriDes", "Origem x Destino", "1", 2)
	oStruct:AddGroup("GrpFil"   , "Filtros"         , "1", 2)
	oStruct:AddGroup("GrpVal"   , "Valores"         , "1", 2)
	
	oStruct:SetProperty("GUN_CODTAB", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStruct:SetProperty("GUN_TPTAB" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStruct:SetProperty("GUN_DUPSEN", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStruct:SetProperty("GUN_DATDE" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStruct:SetProperty("GUN_DATATE", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStruct:SetProperty("GUN_PRIOR" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	
	oStruct:SetProperty("GUN_NRCIOR", MVC_VIEW_GROUP_NUMBER, "GrpOri")
	oStruct:SetProperty("GUN_NRREOR", MVC_VIEW_GROUP_NUMBER, "GrpOri")
	oStruct:SetProperty("GUN_CDREM" , MVC_VIEW_GROUP_NUMBER, "GrpOri")
	
	oStruct:SetProperty("GUN_NRCIDS" , MVC_VIEW_GROUP_NUMBER, "GrpDes")
	oStruct:SetProperty("GUN_NRREDS" , MVC_VIEW_GROUP_NUMBER, "GrpDes")
	oStruct:SetProperty("GUN_CDDEST" , MVC_VIEW_GROUP_NUMBER, "GrpDes")
	
	oStruct:SetProperty("GUN_INFRTO" , MVC_VIEW_GROUP_NUMBER, "GrpOriDes")
	oStruct:SetProperty("GUN_INFRTD" , MVC_VIEW_GROUP_NUMBER, "GrpOriDes")
	
	oStruct:SetProperty("GUN_CDTPOP" , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_DSTPOP" , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_CDTPVC" , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_DSTPVC" , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_MODAL"  , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_CDTRP"  , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_NMTRP"  , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_CDGRP"  , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_DSGRP"  , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_CDCLFR" , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	oStruct:SetProperty("GUN_DSCLFR" , MVC_VIEW_GROUP_NUMBER, "GrpFil")
	
	oStruct:SetProperty("GUN_TPPRAZ"  , MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStruct:SetProperty("GUN_PRAZO"   , MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStruct:SetProperty("GUN_DMEST"   , MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStruct:SetProperty("GUN_DUPSEN"  , MVC_VIEW_GROUP_NUMBER, "GrpVal")
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField( "GFEA019_GUN" , oStruct, /*cLinkID*/ )	//
	// oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	// oView:SetOwnerView( "GFEA020_GU7" , "MASTER" )   
Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA019IRO
Retorna a informação descritiva da rota de origem
Uso Geral.

@author Israel A. Possoli
@since 07/02/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA019IRO()
	Local cRet := ""
	
	If !Empty(GUN->GUN_CDREM)
		cRet += "Remetente: " + POSICIONE("GU3",1,XFILIAL("GU3")+GUN->GUN_CDREM,"GU3_NMEMIT") 
	ElseIf !Empty(GUN->GUN_NRCIOR)
		cRet += "Cidade: " + POSICIONE("GU7",1,XFILIAL("GU7")+GUN->GUN_NRCIOR,"GU7_NMCID")
	ElseIf !Empty(GUN->GUN_NRREOR)
		cRet += "Região: " + POSICIONE("GU9",1,XFILIAL("GU9")+GUN->GUN_NRREOR,"GU9_NMREG")
	Else
		cRet := ""
	EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA019IRD
Retorna a informação descritiva da rota de destino
Uso Geral.

@author Israel A. Possoli
@since 07/02/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA019IRD()
	Local cRet := ""
	
	If !Empty(GUN->GUN_CDDEST)
		cRet += "Destinatário: " + POSICIONE("GU3",1,XFILIAL("GU3")+GUN->GUN_CDDEST,"GU3_NMEMIT")
	ElseIF !Empty(GUN->GUN_NRCIDS)
		cRet += "Cidade: " + POSICIONE("GU7",1,XFILIAL("GU7")+GUN->GUN_NRCIDS,"GU7_NMCID")
	ElseIf !Empty(GUN->GUN_NRREDS)
		cRet += "Região: " + POSICIONE("GU9",1,XFILIAL("GU9")+GUN->GUN_NRREDS,"GU9_NMREG")
	Else
		cRet := ""
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA019POS
POSICIONE alternativo, desconsiderando campos em branco e buscando sempre a descrição
Uso Geral.

@author Israel A. Possoli
@since 07/02/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA019POS(cTabela, cValor)
	Local cRet := ""
	
	If Empty(cValor)
		Return ""
	EndIf
	
	If cTabela == "GU3" 
		cRet := POSICIONE("GU3",1,XFILIAL("GU3")+cValor,"GU3_NMEMIT")
	EndIf

Return(cRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA019VAL
Validação do Formulário

@author Israel A. Possoli
@since 14/02/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA019VAL(oModel)
	Local nOpc     := (oModel:GetOperation())
	Local nCount	// Contador de Origens e Destinos
	
	If nOpc == MODEL_OPERATION_INSERT .OR. nOpc == MODEL_OPERATION_UPDATE
		// Validação da Data de Validade
		If (FwFldGet('GUN_DATDE') > FwFldGet('GUN_DATATE'))
			Help( ,, 'HELP',, "A data de validade final precisa ser maior que a inicial.", 1, 0,)
			Return .F.		
		EndIf 
		
		// Validação da Origem
		nCount := 0
		nCount := If(!Empty(FwFldGet('GUN_CDREM')), nCount + 1, nCount)
		nCount := If(!Empty(FwFldGet('GUN_NRCIOR')), nCount + 1, nCount)
		nCount := If(!Empty(FwFldGet('GUN_NRREOR')), nCount + 1, nCount)
		If nCount == 0
			Help( ,, 'HELP',, "É necessário informar uma Origem.", 1, 0,)
			Return .F.
		EndIf
		If nCount > 1
			Help( ,, 'HELP',, "Só é permitido informar um tipo de Origem: Remetente, Cidade ou Região.", 1, 0,)
			Return .F.
		EndIf
		
		// Validação do Destino
		nCount := 0
		nCount := If(!Empty(FwFldGet('GUN_CDDEST')), nCount + 1, nCount)
		nCount := If(!Empty(FwFldGet('GUN_NRCIDS')), nCount + 1, nCount)
		nCount := If(!Empty(FwFldGet('GUN_NRREDS')), nCount + 1, nCount)
		If nCount == 0
			Help( ,, 'HELP',, "É necessário informar um Destino.", 1, 0,)
			Return .F.
		EndIf
		If nCount > 1
			Help( ,, 'HELP',, "Só é permitido informar um tipo de Destino: Destinatário, Cidade ou Região.", 1, 0,)
			Return .F.
		EndIf
		
	EndIf
	
Return(.T.)
	