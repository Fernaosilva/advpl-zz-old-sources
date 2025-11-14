#INCLUDE "GFEA061.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE EMTITENTE_ADICIONAL 1
#DEFINE COMPONENTES_EMITENTE 2  

Static s_INTTAB  := SuperGetMv("MV_INTTAB",.F.,"1")
Static s_CPLINT  := SuperGetMv("MV_CPLINT",.F.,"")
Static s_ERPGFE  := SuperGetMv("MV_ERPGFE",.F.,"2")
Static s_TFMLA   := SuperGetMv("MV_TFMLA",.F.,"2")
Static s_GFEEDIL := SuperGetMV('MV_GFEEDIL',,'1')
Static s_CPLZTO  := SuperGetMv("MV_CPLZTO",.F.,"")
Static s_CPLZTD  := SuperGetMv("MV_CPLZTD",.F.,"")
 
/*-------------------------------------------------------------------                                                                           
{Protheus.doc} GFEA061
Tabela de Frete

@author Israel A. Possoli
@since 11/08/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEA061()
	Local aCoors := FWGetDialogSize( oMainWnd )
	Local oLayerTabFrete, oLayerNeg
	Local oDialog061
	Local oRelacGV9
	Private oBrwTabFrete, oBrwNeg
	Private cAliasGV9, aCamposGV9, aStructGV9
	Private cAliasGV1, aCamposGV1, aStructGV1
	Private cAliasGUC, aCamposGUC, aStructGUC
	Private nCountGV1
	Private nCountGUC
	Private aFaixas := {}
	Private aColsFaixas := {}
	Private aComponentes := {}
	Private aClientesCompAdicionais := {}
	
	GVA->(dbClearFilter())
	GVA->(dbGoTop())
	
	GV9->(dbClearFilter())
	GV9->(dbGoTop())
	
	Define MsDialog oDialog061 Title "Tabela de Frete" From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel
		/* -- Layers -------------------------------------------------- */
		oFWLayer := FWLayer():New()
		oFWLayer:Init(oDialog061, .F., .T.)
		
		// Tabela de Frete
		oFWLayer:AddLine('TOP', 50, .F.)
		oFWLayer:AddCollumn('TABFRETE', 100, .T., 'TOP') // Tabela de Frete
		oLayerTabFrete := oFWLayer:GetColPanel('TABFRETE', 'TOP')
		
		// Negociação
		oFWLayer:AddLine('BOTTON', 50, .F.) 
		oFWLayer:AddCollumn('NEGOC', 100, .T., 'BOTTON') // Negociação
		oLayerNeg := oFWLayer:GetColPanel('NEGOC', 'BOTTON')
		

		/* -- Browse -------------------------------------------------- */
		oBrwTabFrete := FWMBrowse():New()
		oBrwTabFrete:SetAlias('GVA')
		oBrwTabFrete:SetOwner(oLayerTabFrete)
		oBrwTabFrete:SetDescription("Tabelas de Frete")
		oBrwTabFrete:DisableDetails()
		//oBrwTabFrete:SetFilterDefault("GVA->GVA_FILIAL == xFilial('GVA')")
		oBrwTabFrete:SetMenuDef("GFEA061")
		oBrwTabFrete:SetProfileID("1")
		oBrwTabFrete:SetAmbiente(.F.)
		oBrwTabFrete:SetWalkthru(.F.)	
		oBrwTabFrete:SetSeeAll(.F.)
		
		oBrwNeg := FWMBrowse():New()
		oBrwNeg:SetAlias('GV9')
		oBrwNeg:SetOwner(oLayerNeg)
		oBrwNeg:SetDescription("Negociações")
		oBrwNeg:DisableDetails()
		oBrwNeg:SetMenuDef("GFEA061A")
		oBrwNeg:AddButton("Alterar",{|| GFEA061NAL() },,4,,.F.)
		oBrwNeg:AddButton("Incluir",{|| GFEA061NIN() },,3,,.F.)
		oBrwNeg:AddButton("Tarifas",{|| GFEA061NTA() },,2,,.F.)
		oBrwNeg:AddButton("Visualizar",{|| GFEA061NVI() },,2,,.F.)
		oBrwNeg:AddButton("Nova Tarifa",{|| GFEA061ANT() },,2,,.F.)
		If GV9->(FieldPos("GV9_CODCOT")) > 0
			oBrwNeg:AddButton("Consultar Comparativos",{|| IIF(MPUserHasAccess('GFEA061',2,RetCodUsr(),.T.),GFEX062("1",GV9->GV9_CODCOT),.F.)},,2,,.F.)
		EndIf
		If s_INTTAB == "2"
			oBrwNeg:AddButton("Enviar ERP Consulta",{|| GFEA61EINT("2","1")},,2,,.F.)
			oBrwNeg:AddButton("Desatualizar ERP Consulta",{|| GFEA61EINT("2","2")},,2,,.F.)
		EndIf
		oBrwNeg:ForceQuitButton(.T.)
		oBrwNeg:SetProfileID("2")
		oBrwNeg:SetAmbiente(.F.)
		oBrwNeg:SetWalkthru(.F.)
		
		//O relacionamento deve ser feito e ativado após criar os browses e definir o alias mas antes de ativá-los;		
		oRelacGV9:= FWBrwRelation():New()
		oRelacGV9:AddRelation(oBrwTabFrete, oBrwNeg, {{'GV9_FILIAL', 'GVA_FILIAL'}, {'GV9_CDEMIT', 'GVA_CDEMIT'}, {'GV9_NRTAB', 'GVA_NRTAB'}})
		oRelacGV9:Activate()

		// Retirados os comandos duplicados de activate e update do browse, pois foi identificada relação com um erro
		// na consulta padrão de class. frete. Além disso, mesmo com os comandos, o sistema gerava error.log ao tentar
		// incluir uma tabela de frete via menu funcional do protheus. Por isso, foram removidas também todas as opções
		// de manipulação que estavam disponibilizadas neste menu.

		// Ativar os grids após o relation para exibir o primeiro registro da tabela pai e os filhos corretamente.
		oBrwTabFrete:Activate()
		oBrwNeg:Activate()

		oBrwNeg:DelColumn(1)
		oBrwNeg:DelColumn(2)
		oBrwNeg:DelColumn(3)
		oBrwNeg:DelColumn(4)
		oBrwNeg:UpdateBrowse() //Para atualizar após a exclusão das colunas

		oBrwTabFrete:UpdateBrowse() //Para dar foco no grid de tabelas.

	Activate MsDialog oDialog061 Center

Return

/*-------------------------------------------------------------------                                                                           
{Protheus.doc} MenuDef
Definição de Menu

@author Israel A. Possoli
@since 11/08/2014
@version 1.0
-------------------------------------------------------------------*/
Static Function MenuDef()
	Local aRotina := {}
	AAdd(aRotina, {STR0004              , "VIEWDEF.GFEA061", 0,  3, 0, .F. /*Habilita Menu Funcional*/}) // "Incluir"
	AAdd(aRotina, {STR0003              , "VIEWDEF.GFEA061", 0,  2, 0, .F. /*Habilita Menu Funcional*/}) // "Visualizar"
	AAdd(aRotina, {STR0005              , "VIEWDEF.GFEA061", 0,  4, 0, .F. /*Habilita Menu Funcional*/}) // "Alterar"
	AAdd(aRotina, {STR0002              , "AxPesqui"       , 0,  1, 0, .F. /*Habilita Menu Funcional*/}) // "Pesquisar"
	AAdd(aRotina, {"Copiar"             , "GFECPYTBFR()"   , 0,  4, 0, .F. /*Habilita Menu Funcional*/})
	AAdd(aRotina, {STR0006              , "VIEWDEF.GFEA061", 0,  5, 0, .F. /*Habilita Menu Funcional*/}) // "Excluir"
	AAdd(aRotina, {"Componentes Vínculo", "GFEA61VIN()"    , 0,  6, 0, .F. /*Habilita Menu Funcional*/})
	AAdd(aRotina, {STR0023              , "GFEA61ENV()"    , 0,  7, 0, .F. /*Habilita Menu Funcional*/}) // "Envia Tabela para Aprovação" //"Enviar Apro."
	If s_CPLINT == "1" .And. GFE61EXCPL()
		AAdd(aRotina, {"Enviar Cockpit Logístico", "GFEA61CPL()"     , 0, 8, 0, .F. /*Habilita Menu Funcional*/})
		AAdd(aRotina, {"Confirmar Integração Cockpit", "GFEA61CONF()", 0, 9, 0, .F. /*Habilita Menu Funcional*/})
	EndIf
	If s_INTTAB == "2"
		AAdd(aRotina, {"Enviar ERP Consulta", "GFEA61EINT('1','1')"    , 0, 10, 0, .F. /*Habilita Menu Funcional*/}) // "Integra Tabela de Frete"
		AAdd(aRotina, {"Desatualizar ERP Consulta", "GFEA61EINT('1','2')"    , 0, 11, 0, .F. /*Habilita Menu Funcional*/}) // "Integra Tabela de Frete"
	EndIf
Return aRotina


/*-------------------------------------------------------------------                                                                           
{Protheus.doc} ModelDef
ModelDef

@author Israel A. Possoli
@since 18/03/2014
@version 1.0
-------------------------------------------------------------------*/
Static Function ModelDef()
	Local oModel

	oModel := MPFormModel():New("GFEA061", /*bPre*/, {|oX| GFEA61POS(oX)},{|oModel| GFEA61CMT(oModel)} /*bCommit*/, /*bCancel*/)

	oModel:SetVldActivate({|oMod| GFEA061VLD(oMod)})
	oModel:AddFields("GFEA061_GVA", /*cOwner*/, FWFormStruct(1,"GVA"), /*bPre*/, /*bPost*/, /*bLoad*/)

	oModel:SetPrimaryKey({"GVA_FILIAL", "GVA_CDEMIT", "GVA_NRTAB"})
	oModel:AddRules( 'GFEA061_GVA', 'GVA_TABVIN', 'GFEA061_GVA', 'GVA_EMIVIN', 1)
Return oModel


/*-------------------------------------------------------------------                                                                           
{Protheus.doc} ViewDef
ViewDef

@author Israel A. Possoli
@since 18/03/2014
@version 1.0
-------------------------------------------------------------------*/
Static Function ViewDef()
	Local oModel := FWLoadModel("GFEA061")
	Local oView  := Nil
	Local oStructGVA := FWFormStruct(2, "GVA")
	
	oStructGVA:SetNoGroups()
	oStructGVA:AddGroup("IDENT", "Identificação", "1", 2)
	oStructGVA:AddGroup("COMPL", "Dados Complementares", "1", 2)
	oStructGVA:AddGroup("CONTR", "Controle", "1", 2)
	oStructGVA:AddGroup("TABVI", "Tabela Vinculada", "2", 2)
	oStructGVA:AddGroup("SITUA", "Situação", "2", 2)
	
	oStructGVA:SetProperty("*", MVC_VIEW_GROUP_NUMBER, "COMPL")
	
	oStructGVA:SetProperty("GVA_CDEMIT", MVC_VIEW_GROUP_NUMBER,"IDENT")
	oStructGVA:SetProperty("GVA_NMEMIT", MVC_VIEW_GROUP_NUMBER,"IDENT")
	oStructGVA:SetProperty("GVA_NRTAB",  MVC_VIEW_GROUP_NUMBER,"IDENT")
	oStructGVA:SetProperty("GVA_DSTAB",  MVC_VIEW_GROUP_NUMBER,"IDENT")
	
	oStructGVA:SetProperty("GVA_DTCRIA", MVC_VIEW_GROUP_NUMBER,"CONTR")
	oStructGVA:SetProperty("GVA_HRCRIA", MVC_VIEW_GROUP_NUMBER,"CONTR")
	oStructGVA:SetProperty("GVA_USUCRI", MVC_VIEW_GROUP_NUMBER,"CONTR")
	oStructGVA:SetProperty("GVA_DTATU",  MVC_VIEW_GROUP_NUMBER,"CONTR")
	oStructGVA:SetProperty("GVA_HRATU",  MVC_VIEW_GROUP_NUMBER,"CONTR")
	oStructGVA:SetProperty("GVA_USUATU", MVC_VIEW_GROUP_NUMBER,"CONTR")
	
	oStructGVA:SetProperty("GVA_EMIVIN", MVC_VIEW_GROUP_NUMBER,"TABVI")
	oStructGVA:SetProperty("GVA_TABVIN", MVC_VIEW_GROUP_NUMBER,"TABVI")
	oStructGVA:SetProperty("GVA_VLMULT", MVC_VIEW_GROUP_NUMBER,"TABVI")
	oStructGVA:SetProperty("GVA_VLADIC", MVC_VIEW_GROUP_NUMBER,"TABVI")
	
	oStructGVA:SetProperty("GVA_SITVIN", MVC_VIEW_GROUP_NUMBER,"SITUA")
	oStructGVA:SetProperty("GVA_ENVAPR", MVC_VIEW_GROUP_NUMBER,"SITUA")
	oStructGVA:SetProperty("GVA_DTAPR",  MVC_VIEW_GROUP_NUMBER,"SITUA")
	oStructGVA:SetProperty("GVA_HRAPR",  MVC_VIEW_GROUP_NUMBER,"SITUA")
	oStructGVA:SetProperty("GVA_USUAPR", MVC_VIEW_GROUP_NUMBER,"SITUA")
	oStructGVA:SetProperty("GVA_MTVRPR", MVC_VIEW_GROUP_NUMBER,"SITUA")
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField("GFEA061_GVA", oStructGVA, "GFEA061_GVA")
	oView:CreateHorizontalBox( "MASTER" , 100, /*cIDOwner*/, /*lFixPixel*/, /*cIDFolder*/, /*cIDSheet*/ )
	oView:SetOwnerView( "GFEA061_GVA" , "MASTER" )
Return oView



/*-------------------------------------------------------------------                                                                           
{Protheus.doc} GFEA061NIN
Negociação - Inclusão

@author Israel A. Possoli
@since 11/08/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEA061NIN()
	if !MPUserHasAccess('GFEA061',1,RetCodUsr(),.T.)
		Return .F.
	EndIf
	If GVA->GVA_TPTAB == "2"
		Help( ,, 'Help',, 'Não é permitido incluir negociações para tabelas de vínculo.', 1, 0)
		Return .F.
	EndIf

	FWExecView("INCLUIR",'GFEA061A', MODEL_OPERATION_INSERT, , {|| .T. },{|| .T.},,,{|| .T.})
	
	GVA->(dbClearFilter())
	
	oBrwTabFrete:Refresh()
	oBrwNeg:Refresh()
Return


/*-------------------------------------------------------------------                                                                           
{Protheus.doc} GFEA061NAL
Negociação - Alteração

@author Israel A. Possoli
@since 11/08/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEA061NAL()
	if !MPUserHasAccess('GFEA061',3,RetCodUsr(),.T.)
		Return .F.
	EndIf
	If GVA->GVA_TPTAB == "2"
		Help( ,, 'Help',, 'Não há registro a ser alterado.', 1, 0)
		Return .F.
	EndIf
	
	FWExecView("ALTERAR",'GFEA061A', MODEL_OPERATION_UPDATE, , {|| .T. },{|| .T.},,,{|| .T.})
	
	oBrwTabFrete:Refresh()
	oBrwNeg:Refresh()
Return


/*-------------------------------------------------------------------                                                                           
{Protheus.doc} GFEA061NTA
Negociação - Tarifas

@author Israel A. Possoli
@since 11/08/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEA061NTA()
	If GVA->GVA_TPTAB == "2"
		Help( ,, 'Help',, 'Não é permitido incluir tarifas em tabelas de vínculo', 1, 0)
		Return .F.
	EndIf

	GFEA061F()
	
	oBrwTabFrete:Refresh()
	oBrwNeg:Refresh()
Return


/*-------------------------------------------------------------------                                                                           
{Protheus.doc} GFEA061NVI
Negociação - Tarifas

@author Israel A. Possoli
@since 11/08/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEA061NVI()

	if !MPUserHasAccess('GFEA061',2,RetCodUsr(),.T.)
		Return .F.
	EndIf

	oBrwTabFrete:Refresh()
	oBrwNeg:Refresh()

	If GVA->GVA_TPTAB == "2"
		Help( ,, 'Help',, 'Não há registro a ser visualizado.', 1, 0)
		Return .F.
	EndIf
	
	FWExecView("VISUALIZAR",'GFEA061A', MODEL_OPERATION_VIEW, , {|| .T. },{|| .T.},,,{|| .T.})
	
	oBrwTabFrete:Refresh()
	oBrwNeg:Refresh()
Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA61VIN
Ação relacionada para criação dos componentes de vínculo.

@sample
GFEA61VIN()

@author Alan Victor Lamb
@since 23/07/13
@version 1.0
--------------------------------------------------------------------------------------------------/*/

Function GFEA61VIN()
	If GVA->GVA_TPTAB == "2" // Vínculo
		FWExecView("Alteração", "GFEA061I", MODEL_OPERATION_UPDATE, , { || .T. }) 
	Else
		MsgStop("Opção disponível apenas para tabelas do tipo 'Vinculo'")
	EndIf
Return .T.



/*-------------------------------------------------------------------                                                                           
{Protheus.doc} GFEA061VLD
Validação de ativação do Model (SetVldActivate)

@author Israel A. Possoli
@since 11/08/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEA061VLD(oModel)
	
	If oModel:GetOperation() == MODEL_OPERATION_DELETE
		
		dbSelectArea("GV9")
		GV9->( dbSetOrder(1) )
		If GV9->( dbSeek(xFilial("GV9") + GVA->GVA_CDEMIT + GVA->GVA_NRTAB) )
			Help(,,'HELP',,"Para excluir a Tabela de Frete deve-se primeiro eliminar as Negocições relacionadas.",1,0)
			Return .F.
		EndIf
	EndIf
	
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		// Verifica se o controle de aprovação está ativo e se a tabela já foi liberada
		If GetMv("MV_APRTAB") $ "1S"
			If GVA->GVA_SITVIN == "2"
				Help(,,'HELP',,"A Tabela de frete de vínculo já foi liberada e não pode ser alterada.", 1, 0)
				Return .F.                          
			Endif
		EndIf
	EndIf
	
Return .T.


/*-------------------------------------------------------------------                                                                           
{Protheus.doc} GFEA61POS
Vavalidação do formulário de edição (Post)

@author Israel A. Possoli
@since 11/08/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEA61POS(oModel)
	Local aArea      := GetArea()
	Local aAreaGVA   := GVA->( GetArea() )
	Local nOp        := (oModel:GetOperation())
	Local oModelGVB  := oModel:GetModel("GFEA061_GVB")
	Local oModelGVA  := oModel:GetModel("GFEA061_GVA")
	Local lRet       := .T., lAProv := .F.
	Local nI 
	Local cEmiTab   := GetNewPar("MV_GFETAB1", "1")
	Local lRetFun 
	
	If nOp == MODEL_OPERATION_INSERT
		
		If Empty(cEmiTab)
			cEmiTab := "1"
		EndIF
		
		If cEmiTab == "1"
			
			dbSelectArea("GVA")
			GVA->( dbSetOrder(1) )
			If GVA->( dbSeek(xFilial("GVA") + oModelGVA:GetValue("GVA_CDEMIT")) )
				Help(,,'HELP',, "O sistema está parametrizado para não permitir mais de uma Tabela de Frete para o mesmo Transportador.", 1, 0) // "O sistema está parametrizado para não permitir mais de uma Tabela de Frete para o mesmo Transportador."
				RestArea(aAreaGVA)
				Return .F.
			EndIf
			
		EndIf
		
	EndIf
	
	If nOp == MODEL_OPERATION_INSERT .OR. nOp == MODEL_OPERATION_UPDATE// Se for inclusao ou alteração

		//Validacao para que os dados da aba Vinculo so estejam habilitados para tabelas de frete do tipo Vinculo
		If oModel:GetValue("GFEA061_GVA","GVA_TPTAB") $ '1'
			aFields := {"GVA_EMIVIN","GVA_EMIVIN","GVA_VLADIC"}
			nNaoVazio := 0
			aEVAL(aFields, {|x| If( !Empty(oModel:GetValue("GFEA061_GVA",x)), nNaoVazio++, Nil) })
			If (nNaoVazio > 0)
				Help(,,'HELP',,STR0010,1,0) //"Tabela de frete tipo Normal não permite informações no folder vínculo."
				lRet := .F.
			EndIf
			
			If !Empty(oModelGVB)
				//Valida se existem componentes cadastrados quando tipo tabela e' Normal
				For nI := 1 To oModelGVB:GetQtdLine()
					oModelGVB:GoLine( nI )
					If !oModelGVB:IsDeleted() .And. !Empty(FwFldGet("GVB_CDCOMP"))
						Help(,,'HELP',,"Para a inclusão de componentes, a tabela de frete de deve ser do tipo 'Vínculo'.", 1, 0)
						lRet := .F.
						Exit
					EndIf
				Next nI
			EndIf
			
		Else
			//Valida se foram informados Emitente Base e Tabela Base
			If Empty(oModel:GetValue("GFEA061_GVA","GVA_EMIVIN")) .Or. Empty(oModel:GetValue("GFEA061_GVA","GVA_TABVIN"))
				Help(,,'HELP',,STR0012,1,0)  //"É necessário informar Emitente Base e Tabela Base para Tabela de Frete Tipo 'Vínculo'."
				lRet := .F.
			EndIf
			
			If !Empty(oModelGVB)
				//Valida se componentes estao cadastrados como componente padrao para a tabela de frete vinculada
				For nI := 1 To oModelGVB:GetQtdLine()
					oModelGVB:GoLine( nI )
					If !oModelGVB:IsDeleted() .And. !Empty(FwFldGet("GVB_CDCOMP"))
					    
					    dbSelectArea("GUY")
					    GUY->( dbSetOrder(2) )			
						If !GUY->( dbSeek(xFilial("GUY") + FwFldGet("GVA_EMIVIN") + FwFldGet("GVA_TABVIN") + FwFldGet("GVB_CDCOMP")) )
							Help(,,'HELP',,STR0020+AllTrim(FwFldGet("GVB_CDCOMP"))+STR0021,1,0)  //"O componente "#" não está cadastrado como componente padrão para tabela de frete vinculada."
							lRet := .F.
						EndIf			
						
					EndIf
				Next nI
			EndIf
			
			dbSelectArea("GVA")
			GVA->( dbSetOrder(01) )
			If dbSeek(xFilial("GVA")+FwFldGet("GVA_EMIVIN")+FwFldGet("GVA_TABVIN"))
				If GVA->GVA_TPTAB == "2"
					Help(,,'HELP',,STR0019,1,0)  //"A tabela de frete de vínculo deve ser uma tabela Normal."
					lRet := .F.
				EndIf
			EndIf
			
	  		//Valida a tabela informada como vinculo
	  		dbSelectArea("GVA")
	  		GVA->( dbSetOrder(1) )
	  		If !dbSeek(xFilial('GVA')+oModel:GetValue("GFEA061_GVA","GVA_EMIVIN")+oModel:GetValue("GFEA061_GVA","GVA_TABVIN"))
				Help(,,'HELP',, "A tabela de vínculo informada não existe." ,1, 0)
				lRet:= .F.
			EndIf   
		
		EndIf
	 	
	 	If lRet
			If oModel:GetValue( 'GFEA061_GVA', 'GVA_TPTAB' ) == '2'
				//Nao é possivel uma tabela de vinculos ter negociações
				DbSelectArea('GV9')	
				DbSetOrder(1)
				If DbSeek(xFilial('GV9')+FwFldGet("GVA_CDEMIT")+FwFldGet("GVA_NRTAB"))
					Help(,,'HELP',,"Não é possivel gravar uma tabela de vínculo que possua negociações.",1,0)
					lRet:= .F.
				EndIf     
				//Não é possivel criar vínculos com uma tabela do tipo "Vinculo"
				DbSelectArea('GVA')	
				GVA->( DbSetOrder(1) )
				If dbSeek(xFilial('GVA') + FwFldGet("GVA_EMIVIN") + FwFldGet("GVA_TABVIN")) .AND. GVA->GVA_TPTAB == '2'
					Help(,,'HELP',,"Não é possivel criar vínculos em uma tabela do tipo 'Vínculo'.",1,0)
			   		lRet:= .F.
				EndIf
		    EndIf     
	    EndIf
	    
	 	If lRet
			If nOp == MODEL_OPERATION_INSERT .And. !ExistChav("GVA",oModel:GetValue("GFEA061_GVA","GVA_CDEMIT") + oModel:GetValue("GFEA061_GVA","GVA_NRTAB"))
				Help(,,'HELP',, "Já existe uma Tabela de Frete com a chave informada.",1,0)
				lRet := .F.
			EndIf
		EndIf
		
		If lRet
			oModel:LoadValue( 'GFEA061_GVA', 'GVA_HRATU', Substring(TIME(),1,5))
			oModel:LoadValue( 'GFEA061_GVA', 'GVA_DTATU', DDATABASE)
			oModel:LoadValue( 'GFEA061_GVA', 'GVA_USUATU', cUserName)
		EndIf 
	    
	    RestArea(aAreaGVA)
	    
	ElseIf nOp == MODEL_OPERATION_DELETE// Se for exclusao
		dbSelectArea("GVA")
		dbSetOrder(02)
		If dbSeek(xFilial("GVA")+oModel:GetValue("GFEA061_GVA","GVA_CDEMIT")+oModel:GetValue("GFEA061_GVA","GVA_NRTAB"))
			Help(,,'HELP',,STR0014,1,0)  //"A tabela de frete está relacionada como tabela de vínculo e não pode ser excluída."
			lRet := .F.
		EndIf 
		
		lRetFun := DelTabFrt(oModel)
		
		If lRetFun
			dbSelectArea("GWG")
			dbSetOrder(2)
		    If GetMv("MV_APRTAB") $ "1S"
		    	dbSelectArea("GV9")
		    	dbSetOrder(1)
		    	dbSeek(xFilial("GV9")+GVA->GVA_CDEMIT+GVA->GVA_NRTAB)
		    	While !Eof() .And. xFilial("GV9")+GVA->GVA_CDEMIT+GVA->GVA_NRTAB == GV9->GV9_FILIAL+GV9->GV9_CDEMIT+GV9->GV9_NRTAB
		    	    If GV9->GV9_SIT == '2'
		    	    	lAProv := .T.
		    	    EndIf 
		    		dbSkip()
		    	EndDo
		    	If lAProv
			    	dbSelectArea("GUX")            
					dbSetOrder(1)
					If !dbSeek(xFilial("GUX")+RetCodUsr())          
						Help( ,, 'HELP',, STR0040, 1, 0) //"Usuário não está cadastrado como aprovador de Tabela de Frete."
						Return .F.
					Else
						DelTabFrt(oModel,.T.)
					Endif
		    	Else
					DelTabFrt(oModel,.T.)
		    	EndIf
		    Else
				DelTabFrt(oModel,.T.) 
			EndIf
	    Endif	
	EndIf
	
	RestArea(aAreaGVA)
	RestArea(aArea)
Return lRet


/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA61APR
Verifica se o parametro MV_APRTAB esta setado como 2 aonde indica que a tabela pode ser 
criada com situação que for desejada, se estiver como 1 então o campo GVA_SITVIN vem setado como 
"Em Negociação"

@author Jorge Matos Valcanaia	
@since 21/04/10
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA61APR()
	Local lRet := .F.
	
	If GetMv("MV_APRTAB") $ "2N"
		lRet := .T.
	Endif	
Return lRet   


/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA61ENV
Função para enviar a Tabela de Frete para Aprovação.
   
@author Jorge Matos Valcanaia	
@since 21/04/10
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA61ENV()     
Local cAssunto  := STR0025 //"Nova Tabela de Frete para ser Aprovada"
Local cMensagem := STR0026 + GVA->GVA_NRTAB + STR0027 + GVA->GVA_CDEMIT + STR0028 + cUserName //"A Tabela de Frete "###" do Transportador "###" foi enviada para aprovação pelo usuário "
Local aRetMail
Local lEmail := .F.
// Quando realiza integração com Datasul + aprovação da tabela de frete por MLA
Local lMLA := s_ERPGFE == "1" .And. s_TFMLA == "1"

	If GetMv("MV_APRTAB") $ "1S"

		If GVA->GVA_TPTAB == "1"
			If  GV9->GV9_SIT == "2"
				Help(,,'HELP',,STR0038,1,0) //"Tabela já foi enviada para aprovação."
				Return .F.
			Else

				If lMLA
					// Quanto utiliza MLA, o e-mail fica como pendência do MLA
					lEmail := .T.
				Else

					//Ponto de Entrada Britania
					If ExistBlock("GFEA0611")
						cRet := ExecBlock("GFEA0611",.f.,.f.,{cAssunto,cMensagem})
						If ValType(cRet) == 'A'
					    cAssunto  := cRet[1]
							cMensagem := cRet[2]
						endIf
					EndIf
					//Fim Ponto de Entrada Britania

					//Chamada da Função de Envio de Email de Aprovação/Reprovação de tabela de frete que está no fonte GFEA064
					aRetMail := GFEMail(GFEA064USR(), cAssunto,cMensagem,.F.)
					lEmail   := aRetMail[1]
				EndIf
				
				//Caso a tabela de frete seja 'Normal' envia as negociações relacionadas para aprovação.
				If lEmail 
					If GVA->GVA_TPTAB == "1"
						dbSelectArea("GV9")
						GV9->( dbSetOrder(1) )
						If GV9->( dbSeek(xFilial("GV9") + GVA->GVA_CDEMIT + GVA->GVA_NRTAB) )
							While !GV9->( Eof() ) .And. GVA->GVA_FILIAL == xFilial("GVA") .And. GVA->GVA_NRTAB == GV9->GV9_NRTAB
								dbSelectArea("GV6")
								GV6->( dbSetOrder(1) )
								If GV9->GV9_ENVAPR != "1" .And. GV9->GV9_SIT != "2" .And. GV6->( dbSeek(xFilial("GV6")+GV9->GV9_CDEMIT+GV9->GV9_NRTAB+GV9->GV9_NRNEG) )
									
									RecLock("GV9",.F.)
										GV9->GV9_ENVAPR := "1"
										GV9->GV9_MTVRPR := ""
										If GV9->(FieldPos("GV9_SITMLA")) > 0
											If lMLA
												GV9->GV9_SITMLA := "2" // Situação MLA Pendente
												GV9->GV9_MOTMLA := ""
											Else
												GV9->GV9_SITMLA := "6" // Não se Aplica
											EndIf
										EndIf
									MsUnlock("GV9")
									
									If GV9->(FieldPos("GV9_CODCOT")) > 0 .And. !Empty(GV9->(GV9_CODCOT+GV9_SEQCOT))
										GVQ->(dbSetOrder(1))
										If GVQ->(dbSeek( xFilial("GVQ")+"1"+GV9->(GV9_CODCOT+GV9_SEQCOT) ))
											RecLock("GVQ",.F.)
											GVQ->GVQ_ENVCOP := "1" // Cotação enviada
											MsUnlock("GVQ")
										EndIf
									EndIf
									
									MsgInfo(STR0029) //"Tabela Enviada para Aprovação"
								EndIf
								dbSelectArea("GV9")
								GV9->( dbSkip() )
							EndDo
						EndIf
					EndIf
				Else
					MsgAlert(STR0039 + CRLF + aRetMail[2])
					Return .F.
				EndIf
			EndIf
		EndIf

		IF  GVA->GVA_TPTAB == "2" //Tipo de Tabela - 1=Normal;2=Vinculo		
			
			If  GVA->GVA_SITVIN == "2"
				Help(,,'HELP',,STR0038,1,0) //"Tabela já foi enviada para aprovação."
				Return .F.
			Else
				If lMLA
					RecLock("GVA",.F.)
						GVA->GVA_ENVAPR := "2"
						GVA->GVA_DTAPR  := dDataBase
						GVA->GVA_HRAPR  := TIME()
						GVA->GVA_USUAPR := cUserName
						GVA->GVA_SITVIN := "2"			
					MsUnLock("GVA")
					MsgAlert("Esta Tabela de Frete é do tipo Vínculo e a integração com o MLA está ativa, por isso esta tabela está sendo aprovada automaticamente. A aprovação via MLA será realizada apenas sobre a tabela base (do tipo Normal).","Tabela de Frete aprovada automaticamente!")				
				Else
					//Chamada da Função de Envio de Email de Aprovação/Reprovação de tabela de frete que está no fonte GFEA064
					aRetMail := GFEMail(GFEA064USR(), cAssunto,cMensagem,.F.)
					If aRetMail[1] //GFEEnvMail(GFEA064USR(),cAssunto,cMensagem,.F.)
						RecLock("GVA",.F.)
							GVA->GVA_ENVAPR := "1"
							If GVA->GVA_TPTAB == "2"
								GVA->GVA_MTVRPR := ""
							EndIf
						MsUnLock("GVA")
							MsgInfo(STR0029) //"Tabela Enviada para Aprovação"
					Else
						MsgAlert(STR0039 + CRLF + aRetMail[2])
						Return .F.
					EndIf
				EndIf
			EndIf
		EndIf
	Else
		Help(,,'HELP',,STR0031,1,0)   //"Sistema não está parametrizado para fazer controle de aprovação de Tabela de Frete"
		Return .F.
	EndIf
Return

Static Function DelTabFrt(oModel,lDel)

Default lDel := .F.

     dbSelectArea("GV9")
     dbSetOrder(01)
     dbSeek(xFilial("GV9")+oModel:GetValue("GFEA061_GVA","GVA_CDEMIT")+oModel:GetValue("GFEA061_GVA","GVA_NRTAB"))                      
     While !Eof() .And. xFilial("GV9") == GV9->GV9_FILIAL .And. GV9->GV9_CDEMIT == oModel:GetValue("GFEA061_GVA","GVA_CDEMIT") .And. GV9->GV9_NRTAB == oModel:GetValue("GFEA061_GVA","GVA_NRTAB")
          dbSelectArea('GV6')
          dbSetOrder(1)
          DbSeek(xFilial('GV6')+GV9->GV9_CDEMIT+GV9->GV9_NRTAB+GV9->GV9_NRNEG)
          While !Eof() .And. xFilial("GV6") == GV6->GV6_FILIAL .And. GV6->GV6_CDEMIT == GV9->GV9_CDEMIT .And. GV6->GV6_NRTAB == GV9->GV9_NRTAB .And. GV6->GV6_NRNEG == GV9->GV9_NRNEG
                 //tarifa da tabela de frete não pode estar em uso em pre-calculo.
               cAliasQry := GetNextAlias()
               cQuery := " SELECT COUNT(*) AS QTD FROM "+RetSQLName("GWG")
               cQuery += " WHERE GWG_CDEMIT = '" + GV6->GV6_CDEMIT + "'"
               cQuery += " AND GWG_NRTAB    = '" + GV6->GV6_NRTAB  + "'"
               cQuery += " AND GWG_NRNEG    = '" + GV6->GV6_NRNEG  + "'"
               cQuery += " AND GWG_CDFXTV   = '" + GV6->GV6_CDFXTV + "'"
               cQuery += " AND GWG_NRROTA   = '" + GV6->GV6_NRROTA + "'"
               cQuery += " AND D_E_L_E_T_ <> '*'"
         
               cQuery := ChangeQuery(cQuery)
               dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
                                            
               If lDel
                    RecLock("GV6",.F.)
                            dbDelete()
                    MsUnLock("GV6")
               Else
                    If (cAliasQry)->QTD > 0
                         Help(,,'HELP',,STR0015,1,0) //"Tabela de Frete não pode ser excluída, a mesma contém Negociações com Tarifas utilizadas em Pré-calculos."
                         (cAliasQry)->( dbCloseArea() )
                         Return .F.                   
                    EndIf
               Endif
               (cAliasQry)->( dbCloseArea() )
               dbSelectArea("GV6")
               dbSkip()
         EndDo
         If lDel
            
              //deleta os componentes relacionados a negociação
              dbSelectArea("GUY")
              GUY->( dbSetOrder(1) )
              GUY->( dbSeek(xFilial("GUY") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG) )
             
              While !GUY->( Eof() ) .And. GUY->GUY_FILIAL == xFilial("GUY") .And. GUY->GUY_CDEMIT == GV9->GV9_CDEMIT .And. GUY->GUY_NRTAB == GV9->GV9_NRTAB ;
                     .And. GUY->GUY_NRNEG == GV9->GV9_NRNEG
                   RecLock("GUY",.F.)
                         dbDelete()
                    MsUnLock("GUY")
                    dbSelectArea("GUY")
                    GUY->( dbSkip() )
              EndDo
             
              //deleta as rotas relacionadas a negociação
              dbSelectArea("GV8")
              GV8->( dbSetOrder(1) )
              GV8->( dbSeek(xFilial("GV8") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG) )
             
               While !GV8->( Eof() ) .And. GV8->GV8_FILIAL == xFilial("GUY") .And. GV8->GV8_CDEMIT == GV9->GV9_CDEMIT .And. GV8->GV8_NRTAB == GV9->GV9_NRTAB ;
                     .And. GV8->GV8_NRNEG == GV9->GV9_NRNEG  
                    RecLock("GV8",.F.)
                         dbDelete()
                    MsUnLock("GV8")
                    dbSelectArea("GV8")
                    GV8->( dbSkip() )               
                  EndDo
             
              //deleta as faixas de tipo de veículo relacionadas a negociação
              dbSelectArea("GV7")
              GV7->( dbSetOrder(1) )
              GV7->( dbSeek(xFilial("GV7") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG) )
             
              While !GV7->( Eof() ) .And. GV7->GV7_FILIAL == xFilial("GUY") .And. GV7->GV7_CDEMIT == GV9->GV9_CDEMIT .And. GV7->GV7_NRTAB == GV9->GV9_NRTAB ;
                     .And. GV7->GV7_NRNEG == GV9->GV9_NRNEG
                   RecLock("GV7",.F.)
                         dbDelete()
                    MsUnLock("GV7")
                    dbSelectArea("GV7")
                    GV7->( dbSkip() )
              EndDo
             
              //deleta as faixas de entrega relacionadas a negociação
               dbSelectArea("GUZ")
               GUZ->( dbSetOrder(1) )
               GUZ->( dbSeek(xFilial("GUZ") + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG) )
              
               While !GUZ->( Eof() ) .And. GUZ->GUZ_FILIAL == xFilial("GUY") .And. GUZ->GUZ_CDEMIT == GV9->GV9_CDEMIT .And. GUZ->GUZ_NRTAB == GV9->GV9_NRTAB ;
                     .And. GUZ->GUZ_NRNEG == GV9->GV9_NRNEG
                   RecLock("GUZ",.F.)
                         dbDelete()
                    MsUnLock("GUZ")
                    dbSelectArea("GUZ")
                    GUZ->( dbSkip() )                  
               EndDo    
              
               //delete a tabela de negociação         
               RecLock("GV9",.F.)
                    dbDelete()
               MsUnLock("GV9")
         EndIf                             
         dbSelectArea("GV9")
         dbSkip()
     EndDo
     If lDel
          If oModel:GetValue("GFEA061_GVA","GVA_TPTAB") == "2" // Vínculo
               // deletar a tabela de componentes vinculados.
               dbSelectArea("GVB")
               GVB->(dbSetOrder(01))
               GVB->(dbSeek(xFilial("GVB") + oModel:GetValue("GFEA061_GVA","GVA_CDEMIT") + oModel:GetValue("GFEA061_GVA","GVA_NRTAB")))
               While !GVB->( Eof() ) .And. GVB->GVB_FILIAL == xFilial("GVB") .And. ;
                   GVB->GVB_CDEMIT == oModel:GetValue("GFEA061_GVA","GVA_CDEMIT") .And. ;
                    GVB->GVB_NRTAB  == oModel:GetValue("GFEA061_GVA","GVA_NRTAB")
                   RecLock("GVB",.F.)
                         dbDelete()
                    MsUnLock("GVB")
                    dbSelectArea("GVB")
                    GVB->( dbSkip() )                  
               EndDo    
          EndIF
     EndIf
Return .T.

Function GFEA61CPL()
	Local aAreaGVA := GVA->(GetArea())
	Local cSeek
	MsgRun("Enviando tabela " + ALLTRIM(GVA->GVA_NRTAB) + " ao Cockpit Logístico","Aguarde",{||GFE61CPL()})
	
	cSeek := GVA->(GVA_FILIAL+GVA_CDEMIT+GVA_NRTAB)
	
	GVA->(dbSetorder(2))
	GVA->( dbSeek( cSeek ) )
	While !GVA->(Eof()) .And. GVA->(GVA_FILIAL+GVA_EMIVIN+GVA_TABVIN) == cSeek

		MsgRun("Enviando tabela " + ALLTRIM(GVA->GVA_NRTAB) + " ao Cockpit Logístico","Tabela Vinculada",{||GFE61CPL()})
		
		GVA->(dbSkip())
	EndDo
	
	RestArea(aAreaGVA)
Return

Function GFE61CPL()
	Local oWsNeoLog
	Local aInfoTab
	Local cAlGV9
	Local cQuery := ""
	Local oGrupo
	Local oItem
	Local lNormInverte := .F.
	Local lAddInverte := .F.
	Local lNormTarifa := .F.
	Local lAddTarifa := .F.
	Local nX
	Local nY
	Local nZ
	Local cVgFim := "",cVgIni := ""
	Local oStItem
	Local aComp
	Local aCompS
	Local lCancelaEnvio := .F.
	Local cSvcError  
	Local cSoapFCode 
	Local cSoapFDescr
	Local bErro
	Local cUsrExec
	Local lPendente := .F.
	Local aEnvNeo := {}
	Private GFELog061
	
	
	If Empty(Posicione("GU3",1,xFilial("GU3") + GVA->GVA_CDEMIT, "GU3_CDTERP"))
		MsgAlert("É necessário que o Emitente tenha um código do transportador do ERP para enviar a tabela para o Cockpit Logístico")
		Return .F.
	EndIf
	
	GFELog061 := GFELog():New("Tabela_" + AllTrim(GVA->GVA_NRTAB) + "_EnvioCPL", "Envio Cockpit logístico", s_GFEEDIL)
	oWsNeoLog := NovoEnvioGrupoFrete()
	aInfoTab := GFEInfoTab(GVA->GVA_CDEMIT, GVA->GVA_NRTAB)
	cAlGV9 := GetNextAlias()
	oStItem := oWsNeoLog:NovoItem(cAlGV9)
	
	dbSelectArea("GV1")
	GV1->(dbSetOrder(1))
	dbSelectArea("GV9")
	GV9->(dbSetOrder(1))
	dbSelectArea("GV8")
	GV8->(dbSetOrder(1))
	dbSelectArea("GV7")
	GV7->(dbSetOrder(1))
	dbSelectArea("GVA")
	GVA->(dbSetOrder(1))
	
	cQuery := "SELECT * FROM " + RetSqlName("GV9")
	cQuery += " INNER JOIN " + RetSqlName("GV8")
	cQuery += " ON GV8_FILIAL = GV9_FILIAL "
	cQuery += " AND GV8_CDEMIT = GV9_CDEMIT "
	cQuery += " AND GV8_NRTAB = GV9_NRTAB " 
	cQuery += " AND GV8_NRNEG = GV9_NRNEG "
	cQuery += " AND " + RetSqlName("GV8") + ".D_E_L_E_T_ = ''"
	
	cQuery += " INNER JOIN " + RetSqlName("GV7")
	cQuery += " ON GV7_FILIAL = GV9_FILIAL "
	cQuery += " AND GV7_CDEMIT = GV9_CDEMIT "
	cQuery += " AND GV7_NRTAB = GV9_NRTAB " 
	cQuery += " AND GV7_NRNEG = GV9_NRNEG "
	cQuery += " AND " + RetSqlName("GV7") + ".D_E_L_E_T_ = ''"
	
	cQuery += " INNER JOIN " + RetSqlName("GV6")
	cQuery += " ON GV6_FILIAL = GV9_FILIAL "
	cQuery += " AND GV6_CDEMIT = GV9_CDEMIT "
	cQuery += " AND GV6_NRTAB = GV9_NRTAB " 
	cQuery += " AND GV6_NRNEG = GV9_NRNEG "
	cQuery += " AND GV6_CDFXTV = GV7_CDFXTV "
	cQuery += " AND GV6_NRROTA = GV8_NRROTA "
	cQuery += " AND " + RetSqlName("GV6") + ".D_E_L_E_T_ = ''"	
	
	If aInfoTab[1]
		cQuery += " INNER JOIN " + RetSqlName("GVA")
		cQuery += " ON GVA_FILIAL = GV9_FILIAL "
		cQuery += " AND GVA_EMIVIN = GV9_CDEMIT "
		cQuery += " AND GVA_TABVIN = GV9_NRTAB " 
	EndIf
	
	cQuery += " WHERE GV9_FILIAL = '" + xFilial('GV9') + "'"
	cQuery += "   AND GV9_CDEMIT = '" + aInfoTab[2] + "'"
	cQuery += "   AND GV9_NRTAB = '" + aInfoTab[3] + "'"
	cQuery += "   AND GV9_DTVALI <= '"+DTOS(dDataBase)+"'"
	cQuery += "   AND (GV9_DTVALF = '' OR GV9_DTVALF >= '"+DTOS(dDataBase)+"')"
	cQuery += "   AND GV9_SIT = '2' "
	cQuery += "   AND GV9_TPLOTA IN ('1','2')"
	cQuery += "   AND GV8_TPORIG IN ('0','1','3','4','5') "
	cQuery += "   AND GV8_TPDEST IN ('0','1','3','4','5') "
	If aInfoTab[1]
		cQuery += "   AND GVA_SITVIN = '2' "
	EndIf
	cQuery += "   AND " + RetSqlName("GV9") + ".D_E_L_E_T_ = ''"
	
	cQuery += "   ORDER BY GV9_DTVALI,GV9_DTVALF,GV9_FILIAL,GV9_CDEMIT,GV9_NRTAB,GV9_NRNEG,GV7_CDFXTV "
	   
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)),cAlGV9, .F., .T.)
	
	If (cAlGV9)->(Eof())
		MsgInfo("Não há negociações aprovadas ou vigentes para o envio da tabela " + AllTrim(GVA->GVA_NRTAB) + ".")
		GFELog061:Add("Não há negociações aprovadas ou vigentes para o envio da tabela " + AllTrim(GVA->GVA_NRTAB) + ".")
		lCancelaEnvio := .T.
	EndIf
	
	While !(cAlGV9)->(Eof()) .And. !lCancelaEnvio
		If (cAlGV9)->GV8_TPORIG =='0' .And. Empty(s_CPLZTO)
			MsgInfo("É necessário configurar a zona de transporte na rotina 'Parâmetros Integração' para integrar rotas com origens não informadas.")
			lCancelaEnvio := .T.
			Loop
		EndIf
		If (cAlGV9)->GV8_TPDEST =='0' .And. Empty(s_CPLZTD)
			MsgInfo("É necessário configurar a zona de transporte na rotina 'Parâmetros Integração' para integrar rotas com destinos não informados.")
			lCancelaEnvio := .T.
			Loop
		EndIf
		lAdd := .F.
		If cVgFim != (cAlGV9)->GV9_DTVALF .Or. cVgIni != (cAlGV9)->GV9_DTVALI
			If !Empty(cVgIni)
				
				lCancelaEnvio := DisparaEnvio(aEnvNeo[Len(aEnvNeo)])
				
				If lCancelaEnvio
					Loop
				Else
					aSize(aEnvNeo,Len(aEnvNeo)-1)
				EndIf
				
			EndIf
			
			oWsNeoLog := aAdd(aEnvNeo,NovoEnvioGrupoFrete())//GFEXWSCPL
			
			lAdd := .T.
			cVgFim := (cAlGV9)->GV9_DTVALF
			cVgIni := (cAlGV9)->GV9_DTVALI
			oGrupo := oWsNeoLog:NovoGrupoFrete()
			
			oGrupo:cfreightRuleGroupName := oGrupo:CodigoGrupo(GVA->GVA_CDEMIT, GVA->GVA_NRTAB)
			oGrupo:cdescription         := AllTrim(GVA->GVA_DSTAB)
			oGrupo:cname                := AllTrim(Posicione("GU3",1, xFilial("GU3") + GVA->GVA_CDEMIT ,"GU3_NMEMIT"))
			
			oGrupo:cvigencyInitialDate  := oWsNeoLog:ConverteData((cAlGV9)->GV9_DTVALI,"00:00:00")
			oGrupo:cvalidityFinalDate   := oWsNeoLog:ConverteData((cAlGV9)->GV9_DTVALF,"23:59:59")
			
			
		EndIf
		If !( "[" + AllTrim((cAlGV9)->GV9_NRNEG) + "]" $ "[" + oGrupo:cNrNegociacao + "]")
			If !Empty(oGrupo:cNrNegociacao)
				oGrupo:cNrNegociacao += "/"
			EndIf
			oGrupo:cNrNegociacao += "[" + AllTrim((cAlGV9)->GV9_NRNEG) + "]"
		EndIf
		
		For nX := 1 To 2
			If nX == 1 .Or. lNormInverte
				lNormTarifa := GV1->(dbSeek((cAlGV9)->(GV9_FILIAL+GV9_CDEMIT+GV9_NRTAB+GV9_NRNEG+GV7_CDFXTV+GV8_NRROTA)))
				lAddTarifa := GUC->(dbSeek((cAlGV9)->(GV9_FILIAL+GV9_CDEMIT+GV9_NRTAB+GV9_NRNEG+GV7_CDFXTV+GV8_NRROTA)))
				 
				If lNormTarifa  // A Tarifa normal
					oItem := oWsNeoLog:NovoItem(cAlGV9)
					oItem:Cabecalho(oGrupo)
					oItem:DefineLocaiseZona(lNormInverte)
					oItem:AdicionaComponentes()
					oItem:AdicionaFatorCubagem()
					oItem:AdicionaFaixa()
					oGrupo:AddItem(oItem,(cAlGV9)->GV9_TPLOTA)
					
					If (cAlGV9)->GV8_DUPSEN == "1" .And. !oItem:lSameOrgDest
						lNormInverte := .T.
					EndIf
				EndIf
				
				If lAddTarifa .And. nX == 1  // A Tarifa adicional
					
					aCompS := oStItem:CompAdicionais()
					For nY := 1 To Len(aComps)
						lAddInverte := .F.
						For nZ := 1 To 2
							If nZ == 1 .Or. lAddInverte
								aComp := aComps[nY,COMPONENTES_EMITENTE]
								
								oItem := oWsNeoLog:NovoItem(cAlGV9)
								oItem:Cabecalho(oGrupo)
								oItem:DefineLocaiseZona(lAddInverte,aComps[nY,EMTITENTE_ADICIONAL])
								oItem:AdicionaComponentes(aComp)
								oItem:AdicionaFatorCubagem()
								oItem:AdicionaFaixa()
								oGrupo:AddItem(oItem,(cAlGV9)->GV9_TPLOTA)
								
								If (cAlGV9)->GV8_DUPSEN == "1" .And. !oItem:lSameOrgDest
									lAddInverte := .T.
								EndIf
							EndIf
						Next nZ
					Next nY
				EndIf
			EndIf
			
		Next nX
		lNormInverte := .F.
		lAddInverte := .F.
		If lAdd
			oWsNeoLog:AddGrupo(oGrupo)
		EndIf
		(cAlGV9)->(DbSkip())
	EndDo
	
	(cAlGV9)->(dbCloseArea())
	
	If !lCancelaEnvio .And. !Empty(aEnvNeo[Len(aEnvNeo)])
		DisparaEnvio(aEnvNeo[Len(aEnvNeo)])
		aSize(aEnvNeo,0)
	EndIf
	
	GFELog061:Save()
	
	If !EmptY(aCompS)
		aSize(aCompS,0)
	EndIf
	
	If !EmptY(aComp)
		aSize(aComp,0)
	EndIf
	
	If !Empty(aInfoTab)
		aSize(aInfoTab,0)
	EndIf
	
	If !Empty(oWsNeoLog)
		FreeObj(oWsNeoLog)
	EndIf
	
	FreeObj(GFELog061)
	FreeObj(oStItem)
Return

Function GFEA61CMT(oModel)
	Local nOp := oModel:GetOperation()
	Local lRet := .T.
	If nOp == MODEL_OPERATION_DELETE
		lRet := FwFormCommit(oModel)
	Else
		lRet := FWFormCommit(oModel, /*[ bBefore ]*/,/* [ bAfter ]*/, /*[ bAfterSTTS ]*/,{|oModel| GFE61ATDP(oModel:GetValue( 'GFEA061_GVA', 'GVA_CDEMIT' ) + oModel:GetValue( 'GFEA061_GVA', 'GVA_NRTAB' ))}, /*[ bABeforeTTS ]*/, /*<bIntegEAI >*/)
	EndIf
Return lRet

Static Function DisparaEnvio(oWsNeoLog)
	Local lCancelaEnvio := .F.
	Local cNrNeg
	Local aGrupos
	Private cErroCls
	
	//Auxilio no tratamento de erro de string size overflow. 
	bErro := ErrorBlock( {|e| cErroCls := e:DESCRIPTION + " || " + e:ERRORSTACK} )
	BEGIN SEQUENCE
	oWsNeoLog:VerificaLimite()
	
	aGrupos := oWsNeoLog:oWSfreightRuleGroups:oWSfreightRuleGroup
	cNrNeg := StrTran(StrTran(aGrupos[Len(aGrupos)]:cNrNegociacao,"[",""),"]","")
	
	If !oWsNeoLog:lLiberado
		lCancelaEnvio := .T.
		cUsrExec := LogUserName()

		If valtype(cUsrExec) == 'C'
			GFELog061:Add("Envio da tabela " + AllTrim(GVA->GVA_NRTAB) + " negociação " + AllTrim(cNrNeg) + " cancelado pelo usuário " + AllTrim(cUsrExec) )
		Else
			GFELog061:Add("Envio da tabela " + AllTrim(GVA->GVA_NRTAB) + " negociação " + AllTrim(cNrNeg) + " cancelado pelo usuário ")
		EndIf
		
	EndIf
	
	If !lCancelaEnvio
		oWsNeoLog:Envia()

		cSvcError   := GetWSCError()  // Resumo do erro
		cSoapFCode  := GetWSCError(2) // Soap Fault Code
		cSoapFDescr := GetWSCError(3) // Soap Fault Description
		
		If Empty(cErroCls)
			If Empty(cSvcError)
				RecLock("GVA",.F.)
				GVA->GVA_CPLSIT := "2" //Enviada
				GVA->GVA_CPLDT  := DDATABASE
				MsUnLock()
				GFELog061:Add("Tabela " + AllTrim(GVA->GVA_NRTAB) + " negociação " + AllTrim(cNrNeg) + " enviada com sucesso!")
			Else
				RecLock("GVA",.F.)
				GVA->GVA_CPLSIT := "3" // Erro Envio
				GVA->GVA_CPLDT  := DDATABASE
				MsUnLock()
				MsgInfo("Ocorreu o seguinte erro ao enviar a tabela " + AllTrim(GVA->GVA_NRTAB) + " negociação " + AllTrim(cNrNeg) + " : " + cValTochar(cSvcError) + CRLF + " Detalhe : " + cValToChar(cSoapFCode) + CRLF + cValToChar(cSoapFDescr))
				GFELog061:Add("Ocorreu o seguinte erro ao enviar a tabela " + AllTrim(GVA->GVA_NRTAB) + " negociação " + AllTrim(cNrNeg) + " : " + cValToChar(cSvcError) + CRLF + " Detalhe : " + cValToChar(cSoapFCode) + CRLF + cValToChar(cSoapFDescr))
				lCancelaEnvio := .T.
			EndIf
		EndIf
		
		GFELog061:Add(Replicate("-",20) + "Xml Enviado" + Replicate("-",20))
		GFELog061:Add(oWsNeoLog:cXmlEnviado)
	EndIf
	
	END SEQUENCE
	ErrorBlock(bErro)
	
	If !Empty(cErroCls)
		MsgInfo(cErroCls)
		GFELog061:Add("Ocorreu o seguinte erro ao enviar a tabela " + AllTrim(GVA->GVA_NRTAB) + " negociação " + AllTrim(cNrNeg) + " : ")
		GFELog061:Add(cErroCls)
		lCancelaEnvio := .T.
	EndIf
	
	oWsNeoLog:cXmlEnviado := ""
	FreeObj(oWsNeoLog)
	
Return lCancelaEnvio

Function GFEA61CONF()
	Local aAreaGVA := GVA->(GetArea())
	Local cSeek
	
	If !Empty(GVA->GVA_NRTAB)
		
		If GVA->GVA_CPLSIT != "2"
			MsgInfo("Somente tabelas de frete na situação de integração 'Enviada' podem ser alteradas para a situação 'Integrada'")
			Return
		EndIf
		
		BeginTran()
		
		Reclock("GVA",.F.)
		GVA->GVA_CPLSIT := "5" // Integrada
		MsUnlock()
		
		cSeek := GVA->(GVA_FILIAL+GVA_CDEMIT+GVA_NRTAB)
	
		GVA->( dbSetorder( 2 ) )
		GVA->( dbSeek( cSeek ) )
		
		While !GVA->(Eof()) .And. GVA->(GVA_FILIAL+GVA_EMIVIN+GVA_TABVIN) == cSeek
			If GVA->GVA_CPLSIT != "2"
				
				MsgInfo("Somente tabelas de frete na situação de integração 'Enviada' podem ser alteradas para a situação 'Integrada'" + CRLF +;
						"Tabela vinculada: " + AllTrim(GVA->GVA_CDEMIT) + "/" + AllTrim(GVA->GVA_NRTAB))
				
				DisarmTransaction()
				MsUnlockAll()
				RestArea(aAreaGVA)	
				
				Return
				
			EndIf
			
			Reclock("GVA",.F.)
			GVA->GVA_CPLSIT := "5" // Integrada
			MsUnlock()
			
			GVA->(dbSkip())
		EndDo
				
		EndTran()
		MsUnlockAll()
	EndIf
	
	RestArea(aAreaGVA)
Return

Function GFE61EXCPL()
	If Type("cArqTab") != "C" .Or. Empty(cArqTab)
		Return .F.
	EndIf
	dbSelectArea("GVA")
Return GVA->(ColumnPos("GVA_CPLSIT")) > 0

/*/{Protheus.doc} GFEA061DS
Função para auxiliar no retorno da nova descrição de rotas e faixas compatíveis com todas as situações
@author siegklenes.beulke
@since 02/12/2016
@version undefined
@param xValor, , descricao
@example
(examples)
@see (links_or_references)
/*/
Function GFEA061DS(xValor,lTrigger,cTpLota)
	Local cDescricao := ""
	Local cVar := ReadVar()
	Local oModel := FwModelActive()
	Local oModelGV9
	Default cTpLota := "0"
	Default lTrigger := .F.
	If Type("INCLUI") == "U"
		INCLUI := .F.
	EndIf
	If oModel != Nil
		oModelGV9 := oModel:GetModel("GFEA061A_GV9")
		If cTpLota == "0"
			cTpLota := oModelGV9:GetValue("GV9_TPLOTA")
		EndIf
	EndIf
	Do Case
		Case ("GV7_DSTPVC" $ cVar) .Or. ("GV7_CDTPVC" $ cVar) .Or. ("GV9_TPLOTA" $ cVar) .Or. ("GV6_CDFXTV" $ cVar) .Or. Empty(cVar) .Or. ("GV6_INFFXA" $ cVar)
			If Empty(xValor)
				If cTpLota $ '2;3'
					cDescricao := "Todos os tipos de veículo"
				Else
					cDescricao := ""
				EndIf
			Else
				cDescricao := IF(!INCLUI .Or. lTrigger,POSICIONE("GV3",1,XFILIAL("GV3")+xValor,"GV3_DSTPVC") ,"")
			EndIf
	EndCase
Return cDescricao

Function GFEA061ANT()
	if !MPUserHasAccess('GFEA061',1,RetCodUsr(),.T.)
		Return .F.
	EndIf
	If GV9->(Eof()) .Or. Empty(GV9->GV9_NRTAB)
		Help( ,, 'Help',, "Não há negociações cadastradas.", 1, 0)
	ElseIf GVA->GVA_TPTAB == "2"
		Help( ,, 'Help',, 'Não é permitido incluir tarifas em tabelas de vínculo', 1, 0)
	Else
		FwExecView(,'GFEA061F',3)
	EndIf
Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA61EINT
Função para enviar a Tabela de Frete para Integração com Consulta Datasul.
   
@author João Leonardo Schmidt	
@since 25/04/17
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA61EINT(cTipoInt,CTipoOp)     
	Local cCdEmit := ""
	Local cNrTab  := ""
	
	If cTipoInt == "1"
		If GVA->GVA_TPTAB == "1"
			cCdEmit := GVA->GVA_CDEMIT
			cNrTab  := GVA->GVA_NRTAB
		ElseIf GVA->GVA_TPTAB == "2"
			cCdEmit := GVA->GVA_EMIVIN
			cNrTab  := GVA->GVA_TABVIN
		EndIf
		
		If GFXCP12116("GV9","GV9_SITCON") .And. GFXCP12116("GV9","GV9_MOTCON")
			dbSelectArea("GV9")
			GV9->( dbSetOrder(1) )
			If GV9->( dbSeek(xFilial("GV9") + cCdEmit + cNrTab) )
				While !GV9->( Eof() ) .And. GVA->GVA_FILIAL == xFilial("GVA") .And. cCdEmit == GV9->GV9_CDEMIT .And. cNrTab == GV9->GV9_NRTAB
					RecLock("GV9",.F.)
					   If cTipoOp == "1" 
							GV9->GV9_SITCON := "2"
							GV9->GV9_MOTCON := ""
					   Else
					   		If GV9->GV9_SITCON == "4"
						   		GV9->GV9_SITCON := "5"
								GV9->GV9_MOTCON := "" 
							else
								Help(,,"HELP",,"A tabela deve estar Atualizada no ERP.",1,0)
								Return
							EndIf
						EndIf
					MsUnlock("GV9")	
					GV9->( dbSkip() )
				EndDo	
			EndIf
		EndIf
	Else
		If GFXCP12116("GV9","GV9_SITCON") .And. GFXCP12116("GV9","GV9_MOTCON")
			RecLock("GV9",.F.)
				If cTipoOp == "1" 
					GV9->GV9_SITCON := "2"
					GV9->GV9_MOTCON := ""
				Else
					If GV9->GV9_SITCON == "4"
						GV9->GV9_SITCON := "5"
						GV9->GV9_MOTCON := "" 
					else
						Help(,,"HELP",,"A tabela deve estar Atualizada no ERP.",1,0)
						Return
					EndIf
				EndIf
			MsUnlock("GV9")
		EndIf	
	EndIf
	
Return
