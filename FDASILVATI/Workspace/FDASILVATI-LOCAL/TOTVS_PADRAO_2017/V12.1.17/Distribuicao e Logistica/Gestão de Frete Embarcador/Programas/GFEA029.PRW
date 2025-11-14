#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA029
Cadastro de Frete Referência 

@author João Leonardo Schmidt
@since 02/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA029()
	Local oBrowse

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GUN")
	oBrowse:SetMenuDef("GFEA029")
	oBrowse:SetDescription("Frete Referência")
	// Cria o filtro para o programa exibir apenas os registro referente ao "Frete Referência""
	oBrowse:SetFilterDefault("GUN_TPTAB == '4'")
	// Define os campos que serão exibidos no Browse
	oBrowse:SetOnlyFields({'GUN_CODTAB', 'GUN_TPTAB', 'GUN_INFRTO', 'GUN_INFRTD', 'GUN_CDTPOP', 'GUN_CDTPVC', 'GUN_CDGRP', 'GUN_CDTRP', 'GUN_MODAL', 'GUN_CDCLFR', 'GUN_FRTPES', 'GUN_PERIMP'})
 
	oBrowse:Activate()
Return(Nil)

Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina TITLE "Pesquisar" 	ACTION "AxPesqui"        	OPERATION 1  ACCESS 0  	// "Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar" 	ACTION "VIEWDEF.GFEA029" 	OPERATION 2  ACCESS 0  	// "Visualizar"
	ADD OPTION aRotina TITLE "Incluir" 		ACTION "VIEWDEF.GFEA029" 	OPERATION 3  ACCESS 0  	// "Incluir"
	ADD OPTION aRotina TITLE "Alterar" 		ACTION "VIEWDEF.GFEA029" 	OPERATION 4  ACCESS 0  	// "Alterar"
	ADD OPTION aRotina TITLE "Excluir" 		ACTION "VIEWDEF.GFEA029" 	OPERATION 5  ACCESS 0  	// "Excluir"
	ADD OPTION aRotina TITLE "Copiar" 		ACTION "VIEWDEF.GFEA029"	OPERATION 9  ACCESS 0  	// "Copiar"
	ADD OPTION aRotina TITLE "Imprimir" 	ACTION "VIEWDEF.GFEA029" 	OPERATION 8  ACCESS 0   // "Imprimir"
Return aRotina

Static Function ModelDef()
	Local oModel

	oModel := MPFormModel():New("GFEA029", /* */, { |oX| GFEA029VAL( oX ) }, /**/, /**/, /*bCancel*/)
	oModel:AddFields("GFEA029_GUN", Nil, FWFormStruct(1,"GUN"),/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetPrimaryKey({"GUN_FILIAL", "GUN_CODTAB"})
	oModel:SetDescription("Frete Referência")
	oModel:SetActivate( {|oMod| GFEA029ACT(oMod)} )	
Return oModel

Static Function ViewDef()
	Local oModel  	 := FWLoadModel("GFEA029")
	Local oStruct 	 := FWFormStruct(2,"GUN")
	Local oView   	 := Nil
	Local nX	  	 := 0
	// Array responsável por identificar os campos que serão exibidos em tela
	Local aCmpFrtRef := {'GUN_CODTAB', 'GUN_TPTAB', 'GUN_DUPSEN', 'GUN_DATDE', 'GUN_DATATE', 'GUN_PRIOR', 'GUN_NRCIOR', 'GUN_NRREOR',;
						 'GUN_CDREM', 'GUN_NRCIDS', 'GUN_NRREDS', 'GUN_CDDEST', 'GUN_INFRTO', 'GUN_INFRTD', 'GUN_CDTPOP',;
						 'GUN_DSTPOP', 'GUN_CDTPVC', 'GUN_DSTPVC', 'GUN_CDGRP', 'GUN_DSGRP', 'GUN_CDTRP', 'GUN_NMTRP',;
						 'GUN_MODAL', 'GUN_CDCLFR', 'GUN_DSCLFR', 'GUN_FRTPES', 'GUN_PERIMP'}
	
	oView := FWFormView():New()
	
	oView:SetModel(oModel)
	oView:AddField( "GFEA029_GUN" , oStruct, /*cLinkID*/ )
	
	// Realiza a leitura da estrutura do model e retira os campos que não estão definidos no array base
	For nX := Len(oStruct:aFields) To 1 STEP -1
		If ASCAN(aCmpFrtRef,oStruct:aFields[nX][1]) == 0
			oStruct:RemoveField(oStruct:aFields[nX][1])
		EndIf		
	Next
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA029ACT
Função responsável por setar o tipo de tabela como "4 - Frete Referência" 

@author João Leonardo Schmidt
@since 02/04/2018
@version 1.0

@param oModel - Modelo de Dados da função principal
/*/
//-------------------------------------------------------------------
Function GFEA029ACT(oModel)
	Local nOp := oModel:GetOperation()
	
	If nOp == MODEL_OPERATION_INSERT 
		oModel:SetValue("GFEA029_GUN", "GUN_TPTAB", "4")
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA029VAL
Função responsável por validar os dados inseridos no cadastro.
Esta função utiliza o Objeto GFEValidaPrazos que concentra as validações genérica da tabela GUN

@author João Leonardo Schmidt
@since 02/04/2018
@version 1.0

@param oModel - Modelo de Dados da função principal
/*/
//-------------------------------------------------------------------
Function GFEA029VAL(oModel)
	Local oValPrazos  := GFEValidaPrazos():New()
	Local nOpc        := (oModel:GetOperation())
	Local cMsgRetorno := ""
	
	// Valida se a operação é de inclusão ou alteração
	If nOpc == MODEL_OPERATION_INSERT .OR. nOpc == MODEL_OPERATION_UPDATE
		// "Seta" os dados necessários para execução do método de validação
		oValPrazos:setDataDe(FwFldGet('GUN_DATDE'))
		oValPrazos:setDataAte(FwFldGet('GUN_DATATE'))
		oValPrazos:setCdRem(FwFldGet('GUN_CDREM'))
		oValPrazos:setNrCiOr(FwFldGet('GUN_NRCIOR'))
		oValPrazos:setNrReOr(FwFldGet('GUN_NRREOR'))
		oValPrazos:setCdDest(FwFldGet('GUN_CDDEST'))
		oValPrazos:setNrCiDs(FwFldGet('GUN_NRCIDS'))
		oValPrazos:setNrReDs(FwFldGet('GUN_NRREDS'))
		
		// Executa o método de validação
		oValPrazos:Validar()
		
		// Verificado a situação após a execução
		If oValPrazos:getStatus() == .F.
			// Busca o retorno da execução do método
			Help( ,, 'HELP',, oValPrazos:getMensagem(), 1, 0,)
			oValPrazos:Destroy()
			Return
		EndIf
		
		oValPrazos:Destroy()
	EndIf
		
Return .T.