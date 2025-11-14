#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA078
Painel de Requisições

@author João Leonardo Schmidt
@since 05/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA078()
	Local oBrowse
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GXR")
	oBrowse:SetMenuDef("GFEA078")
	oBrowse:SetDescription("Painel Requisições")
	
	oBrowse:AddLegend("GXR_SIT=='1'", "WHITE" , "Em Edição") //"Em Edição"
	oBrowse:AddLegend("GXR_SIT=='2'", "BLUE"  , "Requisitada") //"Requisitada"
	oBrowse:AddLegend("GXR_SIT=='3'", "YELLOW", "Em Negociação") //"Em Negociação"
	oBrowse:AddLegend("GXR_SIT=='4'", "GREEN" , "Atendida") //"Atendida"
	oBrowse:AddLegend("GXR_SIT=='5'", "RED"   , "Cancelada") //"Cancelada"
	
	// Cria o filtro para o programa exibir apenas requisições finalizadas pelo usuário requisitante
	// A segunda parte do filtro é referente a visualização das requisições apenas do usuário, dos subordinados ou sem usuário definido
	oBrowse:SetFilterDefault("@ GXR_SIT <> '1' AND (GXR_USUNEG = '" + Space(TamSX3("GXR_USUNEG")[1]) + "' OR GXR_USUNEG = '" + RetCodUsr() + "')") 
	
	oBrowse:Activate()
Return(Nil)

Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina TITLE "Pesquisar" 	  		  ACTION "AxPesqui"        	OPERATION 1   ACCESS 0 // "Pesquisar"
	ADD OPTION aRotina TITLE "Visualizar" 	  		  ACTION "VIEWDEF.GFEC059" 	OPERATION 2   ACCESS 0 // "Visualizar"
	ADD OPTION aRotina TITLE "Alterar"    			  ACTION "VIEWDEF.GFEA078"  OPERATION 4   ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE "Imprimir" 	  		  ACTION "VIEWDEF.GFEA078" 	OPERATION 8   ACCESS 0 // "Imprimir"
	ADD OPTION aRotina TITLE "Associar Requisição" 	  ACTION "AssociarReq()" 	OPERATION 9   ACCESS 0 // "Associar"
	ADD OPTION aRotina TITLE "Desassociar Requisição" ACTION "DesassociarReq()" OPERATION 10  ACCESS 0 // "Desassociar"
	ADD OPTION aRotina TITLE "Concluir Requisição"    ACTION "ConcluirReq()"    OPERATION 11  ACCESS 0 // "Concluir"
Return aRotina

Static Function ModelDef()
	Local oModel
	Local oModelGXS
	
	oModel := MPFormModel():New("GFEA078", /* */, {|oMod| GFEA078POS(oMod)} /**/, /**/, /**/, /*bCancel*/)
	oModel:AddFields("GFEA078_GXR", Nil, FWFormStruct(1,"GXR"),/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetPrimaryKey({"GXR_FILIAL", "GXR_IDREQ"})
	oModel:SetDescription("Painel Requisições")
	
	oModel:AddGrid("GFEA078_GXS", "GFEA078_GXR",FWFormStruct(1,'GXS'))
	oModel:SetRelation("GFEA078_GXS",{{"GXS_FILIAL","xFilial('GXS')"} ,{"GXS_IDREQ","GXR_IDREQ"}},"GXS_FILIAL+GXS_IDREQ")
	
	oModel:SetOptional("GFEA078_GXS", .T. )
	
	oModelGXS := oModel:GetModel("GFEA078_GXS")
	oModelGXS:SetUniqueLine({"GXS_SEQ"})
	
	oModel:SetVldActivate({ |oMod| GFEA078VL( oMod )})
	oModel:SetActivate()	
Return oModel

Static Function ViewDef()
	Local oModel  	 := FWLoadModel("GFEA078")
	Local oStructGXR := FWFormStruct(2,"GXR")
	Local oStructGXS := FWFormStruct(2,'GXS')
	Local oView   	 := Nil
	
	oView := FWFormView():New()
	
	oView:SetModel(oModel)
	oView:AddField("GFEA078_GXR",oStructGXR,/*cLinkID*/)
	oView:AddGrid('GFEA078_GXS',oStructGXS)
	
	oView:createHorizontalBox("MASTER", 60)
	oView:createHorizontalBox("DETAIL", 40)

	oView:CreateFolder("COTACOES","DETAIL")
	oView:AddSheet("COTACOES","DET01","Cotações de Frete") //"Exceções"

	oView:CreateHorizontalBox( "DETAILCOTAC"  , 100,,,"COTACOES","DET01" )
	
	oView:SetOwnerView("GFEA078_GXR","MASTER")
	oView:SetOwnerView("GFEA078_GXS","DETAILCOTAC")
		
	oStructGXS:RemoveField("GXS_IDREQ")
	
	oView:AddIncrementField("GFEA078_GXS","GXS_SEQ")
Return oView

Function AssociarReq()
	Local oPainelRequisicao := GFEPainelRequisicao():New()
	
	// "Seta" os dados necessários para execução do método de Assumir Requisição
	oPainelRequisicao:setIdReq(GXR->GXR_IDREQ)
	oPainelRequisicao:setUsuNegoc(RetCodUsr())
	
	// Executa o método de Assumir Requisição
	oPainelRequisicao:ValidarAssociarRequisicao()
	
	// Verificado a situação após a execução
	If oPainelRequisicao:getStatus() == .F.
		// Busca o retorno da execução do método
		Help( ,, 'HELP',, oPainelRequisicao:getMensagem(), 1, 0,)
		// Destroy o objeto criado para os métodos do Painel de Requisição
		oPainelRequisicao:Destroy()
		Return
	EndIf
	
	// Define os valores que serão atualizados
	oPainelRequisicao:setSitReq("3")
	
	// Realiza a alteração dos dados
	oPainelRequisicao:AlterarSituacao()
	
	// Destroy o objeto criado para os métodos do Painel de Requisição
	oPainelRequisicao:Destroy()
Return

Function DesassociarReq()
	Local oPainelRequisicao := GFEPainelRequisicao():New()
	
	// "Seta" os dados necessários para execução do método de Assumir Requisição
	oPainelRequisicao:setIdReq(GXR->GXR_IDREQ)
	oPainelRequisicao:setUsuNegoc(RetCodUsr())
	
	// Executa o método de Assumir Requisição
	oPainelRequisicao:ValidarDesassociarRequisicao()
	
	// Verificado a situação após a execução
	If oPainelRequisicao:getStatus() == .F.
		// Busca o retorno da execução do método
		Help( ,, 'HELP',, oPainelRequisicao:getMensagem(), 1, 0,)
		// Destroy o objeto criado para os métodos do Painel de Requisição
		oPainelRequisicao:Destroy()
		Return
	EndIf
	
	// Define os valores que serão atualizados
	oPainelRequisicao:setSitReq("2")
	oPainelRequisicao:setUsuNegoc(Space(TamSX3("GXR_USUNEG")[1]))
	
	// Realiza a alteração dos dados
	oPainelRequisicao:AlterarSituacao()
	
	// Destroy o objeto criado para os métodos do Painel de Requisição
	oPainelRequisicao:Destroy()
Return ()

Function ConcluirReq()
	Local oPainelRequisicao := GFEPainelRequisicao():New()

	// "Seta" os dados necessários para execução do método de Concluir Requisição
	oPainelRequisicao:setIdReq(GXR->GXR_IDREQ)
	oPainelRequisicao:setUsuNegoc(RetCodUsr())
	
	// Executa o método de Concluir Requisição
	oPainelRequisicao:ValidarConcluirRequisicao()
	
	// Verificado a situação após a execução
	If oPainelRequisicao:getStatus() == .F.
		// Busca o retorno da execução do método
		Help( ,, 'HELP',, oPainelRequisicao:getMensagem(), 1, 0,)
		// Destroy o objeto criado para os métodos do Painel de Requisição
		oPainelRequisicao:Destroy()
		Return
	EndIf
	
	If MSGYESNO("Deseja concluir esta requisição?")
		// Define os valores que serão atualizados
		oPainelRequisicao:setSitReq("4")
	EndIf
	
	// Realiza a alteração dos dados
	oPainelRequisicao:AlterarSituacao()
	
	// Destroy o objeto criado para os métodos do Painel de Requisição
	oPainelRequisicao:Destroy()
Return ()

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA078VL
Função responsável por validar se o usuário pode realizar a alteração dos dados 

@author João Leonardo Schmidt
@since 17/04/2018
@version 1.0

@param oModel - Modelo de Dados da função principal
/*/
//-------------------------------------------------------------------
Function GFEA078VL(oModel)
	Local nOp := oModel:GetOperation()
	Local oPainelRequisicao := GFEPainelRequisicao():New()
	
	If nOp == MODEL_OPERATION_UPDATE 
		// "Seta" os dados necessários para execução do método de Assumir Requisição
		oPainelRequisicao:setSitReq(GXR->GXR_SIT)
		oPainelRequisicao:setUsuNegoc(RetCodUsr())
	
		// Executa o método de Validar Alteração
		oPainelRequisicao:ValidarAlterarDados()
	
		// Verificado a situação após a execução
		If oPainelRequisicao:getStatus() == .F.
			// Busca o retorno da execução do método
			Help( ,, 'HELP',, oPainelRequisicao:getMensagem(), 1, 0,)
			// Destroy o objeto criado para os métodos do Painel de Requisição
			oPainelRequisicao:Destroy()
			Return .F.
		EndIf
	
		// Destroy o objeto criado para os métodos do Painel de Requisição
		oPainelRequisicao:Destroy()
	EndIf
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA078VL
Função responsável por validar o model de alteração de dados 

@author João Leonardo Schmidt
@since 17/04/2018
@version 1.0

@param oModel - Modelo de Dados da função principal
/*/
//-------------------------------------------------------------------
Function GFEA078POS(oModel)
	Local nOpc     	 		:= oModel:GetOperation()
	Local oModelGXS 	    := oModel:GetModel("GFEA078_GXS")
	Local oPainelRequisicao := GFEPainelRequisicao():New()
	Local nI			    := 0
	
	If nOpc == MODEL_OPERATION_UPDATE
		For nI := 1 To oModelGXS:Length()
			oModelGXS:GoLine(nI)
		
			// "Seta" os dados necessários para execução do método de Validar Resultado
			oPainelRequisicao:setResulSeq(FwFldGet("GXS_SEQ",nI))
			oPainelRequisicao:setSel(FwFldGet("GXS_MRKBR",nI))
			oPainelRequisicao:setJustifSel(FwFldGet("GXS_JUSTIF",nI))
			oPainelRequisicao:setCdTrp(FwFldGet("GXS_CDTRP",nI))
			oPainelRequisicao:setFilContrato(FwFldGet("GXS_FILCT",nI))
			oPainelRequisicao:setNrContrato(FwFldGet("GXS_NRCT",nI))
			oPainelRequisicao:setFilTabelaFrete(FwFldGet("GXS_FILTAB",nI))
			oPainelRequisicao:setNrTab(FwFldGet("GXS_NRTAB",nI))
			oPainelRequisicao:setNrNeg(FwFldGet("GXS_NRNEG",nI))			
			oPainelRequisicao:setFilReferencia(FwFldGet("GXS_FILREF",nI))
			oPainelRequisicao:setNrReferencia(FwFldGet("GXS_CODREF",nI))
			
			// Executa o método de Validar Resultado
			oPainelRequisicao:ValidarResultado()
			
			// Verificado a situação após a execução
			If oPainelRequisicao:getStatus() == .F.
				// Busca o retorno da execução do método
				Help( ,, 'HELP',, oPainelRequisicao:getMensagem(), 1, 0,)
				// Destroy o objeto criado para os métodos do Painel de Requisição
				oPainelRequisicao:Destroy()
				Return .F.
			EndIf
		Next
		
		// Destroy o objeto criado para os métodos do Painel de Requisição
		oPainelRequisicao:Destroy()
	EndIf
Return .T.