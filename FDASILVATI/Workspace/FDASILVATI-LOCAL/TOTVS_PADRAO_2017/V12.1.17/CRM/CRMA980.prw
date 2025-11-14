#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "CRMDEF.CH" 
#INCLUDE "CRMA980.CH" 

Static aAOVMark 	:= {} 

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA980
Cadastro de clientes para localização padrão.

@param		aSA1Auto	, Array		, Dados do Cliente
			nOpcAuto	, Numerico	, Operação do cadastro.
			aAI0Auto	, Array		, Dados do Complemento do Cliente
			
@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		24/05/2017 
/*/
//-------------------------------------------------------------------
Function CRMA980(aSA1Auto ,nOpcAuto,aAI0Auto)

	Local oMBrowse	:= Nil
	Local oModel	:= Nil  

	Private aRotina		:= MenuDef()
	
	//------------------------------------------------------------
	// Variaveis serão mantidas até descontinuar o fonte MATA030
	// devido o uso nas validações de campos.
	//------------------------------------------------------------
	Private lCGCValido 	:= .F. // Variavel usada na validacao do CNPJ/CPF (utilizando o Mashup) 
	Private l030Auto   	:= .F. // Variavel usada para saber se é rotina automática
	
	Default aSA1Auto 	:= {} 
	Default nOpcAuto	:= MODEL_OPERATION_INSERT
	Default aAI0Auto	:= {}
	 
	If Len( aSA1Auto  ) == 0
		oMBrowse := BrowseDef()
		oMBrowse:Activate()
	Else
		//----------------------------------
		// Rotina automatica Clientes.
		//----------------------------------
		l030Auto	:= .T.
		oModel 		:= FWLoadModel("CRMA980")
					
		FwMvcRotAuto(oModel,"SA1",nOpcAuto,{{"SA1MASTER",aSA1Auto },{"AI0CHILD",aAI0Auto}},/*lSeek*/,.T.) 
		
		oModel:DeActivate() 
		oModel:Destroy()
		oModel := Nil
		
	EndIf

Return Nil

 
//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Configurações do browse de clientes para localização padrão.

@param		Nenhum

@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		24/05/2017 
/*/
//-------------------------------------------------------------------
Static Function BrowseDef()

	Local oMBrowse 	:= Nil
	Local cFilUser	:= ""
	Local aLabelPE	:= {}
	Local nLenLabel	:= 0
	Local nX			:= 0
	Local nPos			:= 0
	Local oTableAtt 	:= TableAttDef()
	Local aBrwConfig	:= {} 	
		
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias("SA1")
	oMBrowse:SetDescription(STR0001)//"Clientes"
	oMBrowse:SetMenuDef("CRMA980")
	
	//----------------------------------
	// Visões e gráficos padrão.
	//----------------------------------
	oMBrowse:SetAttach(.T.)
	oMBrowse:SetViewsDefault(oTableAtt:aViews)
	oMBrowse:SetChartsDefault(oTableAtt:aCharts)
	
	If nModulo <> 73
		oMBrowse:SetOpenChart(.F.)
	EndIf
	
	//--------------------------------------------------------------------
	// Ponto de entrada para adicionar cores de legenda para os clientes.                                               
	//--------------------------------------------------------------------
	If ExistBlock("CRM980BLABEL")
		aLabelPE := ExecBlock("CRM980BLABEL", .F., .F.)
		If ValType( aLabelPE ) == "A"
			nLenLabel := Len( aLabelPE )
			For nX := 1 To nLenLabel
				oMBrowse:AddLegend(aLabelPE[nX][1],aLabelPE[nX][2],aLabelPE[nX][3])
			Next nX
		EndIf
	EndIf 
	
	If IsInCallStack("MATA030")	
		
		aBrwConfig := MA030BrwCfg()	//Função para manter o legado dos parametros do MATA030 referente aos filtros.
		
		If !Empty( aBrwConfig )
			//---------------------------
			// Filtro Default do Browse  
			//---------------------------
			If !Empty( aBrwConfig[1] )
				oMBrowse:SetFilterDefault( aBrwConfig[1] )
			EndIf
			
			//-------------------------------
			// Selecionando a Visão Inicial
			//------------------------------- 
			If !Empty( aBrwConfig[2] ) 
				nPos := aScan( oTableAtt:aViews, { |x| x:cID == aBrwConfig[2] } )
				If nPos > 0 
					oMBrowse:SetIDViewDefault( oTableAtt:aViews[nPos]:cID )
				EndIf
			EndIf
			
			//---------------------------------
			//Filtros adicionais do Browse
			//---------------------------------
			For nX := 1 To Len( aBrwConfig[3] )
				oMBrowse:DeleteFilter( aBrwConfig[3][nX][ADDFIL_ID] )
				oMBrowse:AddFilter(	aBrwConfig[3][nX][ADDFIL_TITULO]	,;
										aBrwConfig[3][nX][ADDFIL_EXPR]		,;
										aBrwConfig[3][nX][ADDFIL_NOCHECK]	,;
										aBrwConfig[3][nX][ADDFIL_SELECTED]	,;
										aBrwConfig[3][nX][ADDFIL_ALIAS]		,;
										aBrwConfig[3][nX][ADDFIL_FILASK]	,;
										aBrwConfig[3][nX][ADDFIL_FILPARSER],;
										aBrwConfig[3][nX][ADDFIL_ID] )	
				oMBrowse:ExecuteFilter()	
			Next nX
		EndIf
		
	EndIf		
	
	//----------------------------
	// Filtro padrão do usuario. 
	//----------------------------
	If ExistBlock("CRM980BFIL")
		cFilUser := ExecBlock("CRM980BFIL",.F.,.F.)
		If ValType( cFilUser ) == "C" .And. !Empty( cFilUser )
			oMBrowse:AddFilter(STR0048,cFilUser,.T.,.T.) //"Filtro de Usuário"
			oMBrowse:ExecuteFilter()
		EndIf
	EndIf	
				
	oMBrowse:SetTotalDefault("A1_FILIAL","COUNT",STR0002)//"Total de Registros"

Return oMBrowse

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de clientes para localização padrão.

@param		Nenhum

@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		24/05/2017 
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel    	:= Nil
	Local oStructSA1	:= FWFormStruct(1,"SA1",/*bAvalCampo*/,/*lViewUsado*/)
	Local oStructAI0	:= FWFormStruct(1,"AI0",/*bAvalCampo*/,/*lViewUsado*/)
	Local aMemoSA1	:= {}
	Local aMemoUser	:= {}
	Local oEvtDEF 		:= CRM980EventDEF():New()
	Local oEvtDEFCRM 	:= CRM980EventDEFCRM():New()
	Local oEvtDEFFAT 	:= CRM980EventDEFFAT():New()
	Local oEvtDEFFIN 	:= CRM980EventDEFFIN():New()
	Local oEvtDEFFIS 	:= CRM980EventDEFFIS():New()
	Local oEvtDEFJUR 	:= CRM980EventDEFJUR():New()
	Local oEvtDEFLOJ 	:= CRM980EventDEFLOJ():New()
	Local oEvtDEFGFE 	:= CRM980EventDEFGFE():New()
	Local oEvtDEFTMS 	:= CRM980EventDEFTMS():New()
	
	//-----------------------------------------------------------------------
	// Tratamento para campos do tipo Memo com o conteudo na SYP.
	// Obs: Não adiciona campos Memos para o PDV pois o cadastro é reduzido. 
	//-----------------------------------------------------------------------
	If nModulo <> 23
		aAdd(aMemoSA1,{"A1_CODMARC","A1_VM_MARC"})
		aAdd(aMemoSA1,{"A1_OBS","A1_VM_OBS"})
	EndIf
	
	//--------------------------------------------------------------------
	// Ponto de entrada para adição de campos memos do usuário.
	//--------------------------------------------------------------------
	If ExistBlock("CRM980MMEM") 
		aMemoUser := ExecBlock( "CRM980MMEM", .F., .F. ) 
		If ValType( aMemoUser ) == "A"
			AEval( aMemoUser, { |x| aAdd( aMemoSA1, x ) } ) 	
		EndIf 	
	EndIf
	
	//-------------------------------------------
	// Considera os campos Memos SYP no MVC.
	//-------------------------------------------
	FWMemoVirtual(oStructSA1,aMemoSA1)
	
	oModel := MPFormModel():New("CRMA980",/*bPreValid*/,/*bPosValid*/,/*bCommit*/,/*bCancel*/)
	oModel:AddFields("SA1MASTER",/*cOwner*/,oStructSA1,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)
	oModel:AddFields("AI0CHILD","SA1MASTER",oStructAI0,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)
	oModel:SetRelation("AI0CHILD",{{"AI0_FILIAL", "xFilial('AI0')"},{"AI0_CODCLI","A1_COD"},{"AI0_LOJA","A1_LOJA"}},AI0->( IndexKey( 1 ) )) 
	
	oModel:SetDescription(STR0001)//"Clientes"
	
	//-------------------------------------------
	// Instalação do evento padrão por modulos.
	//-------------------------------------------
	oModel:InstallEvent("LOCDEF"	,/*cOwner*/,oEvtDEF)
	oModel:InstallEvent("LOCDEFCRM"	,/*cOwner*/,oEvtDEFCRM)
	oModel:InstallEvent("LOCDEFFAT"	,/*cOwner*/,oEvtDEFFAT)
	oModel:InstallEvent("LOCDEFFIN"	,/*cOwner*/,oEvtDEFFIN)
	oModel:InstallEvent("LOCDEFFIS"	,/*cOwner*/,oEvtDEFFIS)
	oModel:InstallEvent("LOCDEFLOJ"	,/*cOwner*/,oEvtDEFLOJ)
	oModel:InstallEvent("LOCDEFJUR"	,/*cOwner*/,oEvtDEFJUR)
	oModel:InstallEvent("LOCDEFGFE"	,/*cOwner*/,oEvtDEFGFE)
	oModel:InstallEvent("LOCDEFTMS"	,/*cOwner*/,oEvtDEFTMS)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Interface do modelo de dados de clientes para localização padrão.

@param		Nenhum

@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

	Local oView		:= Nil
	Local oModel		:= FWLoadModel("CRMA980") 	 
	Local oStructSA1	:= FWFormStruct(2,"SA1",/*bAvalCampo*/,/*lViewUsado*/)
	Local oStructAI0	:= FWFormStruct(2,"AI0",/*bAvalCampo*/,/*lViewUsado*/)
	Local lCRMTerr 	:= SuperGetMV("MV_CRMTERR",.F.,.F.)
	
	//--------------------------------------------------------------------------
	// Remove os campos chaves da AI0 - Informações Complementares do Cliente
	//--------------------------------------------------------------------------
	oStructAI0:RemoveField("AI0_CODCLI")
	oStructAI0:RemoveField("AI0_LOJA")
	
	oView:= FWFormView():New()
	oView:SetContinuousForm()
	oView:SetModel(oModel)
	
	oView:CreateHorizontalBox("BOXFORMALL",100)
	oView:CreateFolder("FOLDER","BOXFORMALL")
	oView:AddSheet("FOLDER","SHEETSA1","Principal")
	oView:AddSheet("FOLDER","SHEETAI0","Informações Complementares")
	
	oView:CreateHorizontalBox("BOXFORMSA1",100,/*cIdOwner*/,/*lFixPixel*/,"FOLDER","SHEETSA1")
	oView:CreateHorizontalBox("BOXFORMAI0",100,/*cIdOwner*/,/*lFixPixel*/,"FOLDER","SHEETAI0")
	
	oView:AddField("VIEW_SA1",oStructSA1,"SA1MASTER")
	oView:SetOwnerView("VIEW_SA1","BOXFORMSA1")
	
	oView:AddField("VIEW_AI0",oStructAI0,"AI0CHILD")
	oView:SetOwnerView("VIEW_AI0","BOXFORMAI0")
	
	oView:AddUserButton(STR0003,"",{|| a450F4Con()},,,{MODEL_OPERATION_VIEW,MODEL_OPERATION_UPDATE} ) //"Posição do Cliente"
	oView:AddUserButton(STR0004,"",{|| FGeoWizard("SA1",FwFldGet("A1_COD")+FwFldGet("A1_LOJA"),{"M->A1_END","M->A1_MUN","M->A1_EST","M->A1_CEP","M->A1_BAIRRO"},{|lContinua| CodGeoRev({},NIL,@lContinua)[6] <> FwFldGet("A1_CEP") })},,,{MODEL_OPERATION_VIEW,MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} ) //"Geoprocessamento"
	oView:AddUserButton(STR0005,"",{|| FConsWizard({FwFldGet("A1_NOME"), FwFldGet("A1_PESSOA"), FwFldGet("A1_NREDUZ"), FwFldGet("A1_END"), FwFldGet("A1_CEP"), FwFldGet("A1_DDD"), FwFldGet("A1_TEL"), FwFldGet("A1_CGC"), FwFldGet("A1_RG"), FwFldGet("A1_DTNASC") })},,,{MODEL_OPERATION_VIEW,MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} ) //"Consulta Crédito - Ecossistema"
	
	If ( nModulo == 13 .Or. nModulo == 73 )
		
		oView:AddUserButton(STR0006,"",{|| TkLstScr( oModel:GetOperation(),"SA1", FwFldGet("A1_COD"), FwFldGet("A1_LOJA") ) },,,{MODEL_OPERATION_VIEW,MODEL_OPERATION_UPDATE} ) //"Scripts de Campanha"
		
		If nModulo == 73	
			oView:AddUserButton(STR0007,"",{ |oView| SaveInter(), CRMA620(@aAOVMark,"SA1",FwFldGet("A1_COD"),FwFldGet("A1_LOJA"),FwFldGet("A1_CODSEG"),oModel:GetOperation()),RestInter() },,,{ MODEL_OPERATION_VIEW, MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE } ) //"Subsegmentos"
			If lCRMTerr
				oView:AddUserButton(STR0008,"",{|| CRMA690EvalTerritory("MATA030","SA1",.T.,.T.) },,,,{MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} ) //"Simular Território"
			EndIf	
		EndIf
		
	EndIf
	
	oView := CRMXAddAct("SA1",oView) 

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} TableAttDef
Criação de visões e gráficos para localização padrão.

@param		Nenhum

@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017
/*/
//-------------------------------------------------------------------
Static Function TableAttDef()

	Local oTableAtt 	:= Nil
	Local lCRMBrwView	:= ExistBlock("CRMBRWVIEW")	//Ponto entrada para manipulação das views padrão
	
	// Visões
	Local oDSMyCliAt := Nil // Meus Clientes Ativos
	Local oDSMyCliCo := Nil // Meus Clientes Ativos
	Local oDSCliAtiv := Nil // Clientes Ativos
	Local oDSCliInat := Nil // Clientes Inativos
	
	// Gráficos
	Local oDSNvPorDt := Nil // Colunas: Novos Clientes Por Data
	Local oDSPorVend := Nil // Colunas: Clientes Por Vendedor
	Local oDSPorSegm := Nil // Pizza: Clientes Por Segmento
	Local oPorRegiao := Nil // Colunas: Clientes Por Região
	
	If lCRMBrwView
		oTableAtt := ExecBlock("CRMBRWVIEW", .F.,.F.,{cRotina,cAliasView})
	EndIf 
	
	If Empty( oTableAtt )
	
		oTableAtt 	:= FWTableAtt():New()
		oTableAtt:SetAlias("SA1")
		
		//----------
		// Visões
		//---------- 
		If IsInCallStack("CRMA070") .Or. IsInCallStack("CRMA290") .Or. IsInCallStack("CRMA290A") .Or. IsInCallStack("CA290CWDGT")
		
			// Meus Clientes Ativos
			oDSMyCliAt := FWDSView():New()
			oDSMyCliAt:SetName(STR0033) //"Meus Clientes Ativos"
			oDSMyCliAt:SetID("DSMyCliAt") 
			oDSMyCliAt:SetOrder(1) // A1_FILIAL+A1_COD+A1_LOJA
			oDSMyCliAt:SetCollumns({	"A1_COD"	,"A1_LOJA"	,"A1_NOME"	,"A1_NREDUZ"	,"A1_END"	,;
										"A1_TIPO"	,"A1_EST"	,"A1_MUN"	,"A1_BAIRRO"	,"A1_DDD"	,;
										"A1_TEL"	,"A1_CGC"	,"A1_REGIAO" })
			oDSMyCliAt:SetPublic(.T.)
			oDSMyCliAt:AddFilterRelation("AO4","AO4_CHVREG","A1_FILIAL+A1_COD+A1_LOJA")
			oDSMyCliAt:AddFilter(STR0033,"AO4_ENTIDA = 'SA1' .And. AO4_CODUSR == '"+RetCodUsr()+"' .And. AO4_CTRLTT == .T.","AO4") //"Filtro CRM"
			oDSMyCliAt:AddFilter(STR0033,"A1_MSBLQL == '2'") //"Meus Clientes Ativos"
			
			oTableAtt:AddView(oDSMyCliAt)
			
			// Clientes Compartilhados
			oDSMyCliCo := FWDSView():New()
			oDSMyCliCo:SetName(STR0034)	//"Clientes Compartilhados"
			oDSMyCliCo:SetID("DSMyCliCo") 
			oDSMyCliCo:SetOrder(1) // A1_FILIAL+A1_COD+A1_LOJA
			oDSMyCliCo:SetCollumns({	"A1_COD"	,"A1_LOJA"	,"A1_NOME"	,"A1_NREDUZ"	,"A1_END"	,;
										"A1_TIPO"	,"A1_EST"	,"A1_MUN"	,"A1_BAIRRO"	,"A1_DDD"	,;
										"A1_TEL"	,"A1_CGC"	,"A1_REGIAO" })
			oDSMyCliCo:SetPublic(.T.)
			oDSMyCliCo:AddFilterRelation("AO4","AO4_CHVREG","A1_FILIAL+A1_COD+A1_LOJA")
			oDSMyCliCo:AddFilter(STR0034,"AO4_ENTIDA = 'SA1' .And. AO4_CODUSR == '"+RetCodUsr()+"' .And. AO4_CTRLTT == .F. .And. (AO4_PERVIS == .T. .Or. AO4_PEREDT == .T. .Or. AO4_PEREXC == .T. .Or. AO4_PERCOM == .T.)","AO4")	//"Clientes Compartilhados"
			
			oTableAtt:AddView(oDSMyCliCo)
		
		EndIf
		
		// Clientes Ativos
		oDSCliAtiv := FWDSView():New()
		oDSCliAtiv:SetName(STR0035) //"Clientes Ativos"
		oDSCliAtiv:SetID("DSCliAtiv") 
		oDSCliAtiv:SetOrder(1) // A1_FILIAL+A1_COD+A1_LOJA
		oDSCliAtiv:SetCollumns({	"A1_COD"	,"A1_LOJA"	,"A1_NOME"	,"A1_NREDUZ"	,"A1_END"	,;
									"A1_TIPO"	,"A1_EST"	,"A1_MUN"	,"A1_BAIRRO"	,"A1_DDD"	,;
									"A1_TEL"	,"A1_CGC"	,"A1_REGIAO" })
		oDSCliAtiv:SetPublic(.T.)
		oDSCliAtiv:AddFilter(STR0035,"A1_MSBLQL == '2'") //"Clientes Ativos"
		
		oTableAtt:AddView(oDSCliAtiv)
		
		// Clientes Inativos
		oDSCliInat := FWDSView():New()
		oDSCliInat:SetName(STR0036) //"Clientes Inativos"
		oDSCliInat:SetID("DSCliInat") 
		oDSCliInat:SetOrder(1) // A1_FILIAL+A1_COD+A1_LOJA
		oDSCliInat:SetCollumns({	"A1_COD"	,"A1_LOJA"	,"A1_NOME"	,"A1_NREDUZ"	,"A1_END"	,;
									"A1_TIPO"	,"A1_EST"	,"A1_MUN"	,"A1_BAIRRO"	,"A1_DDD"	,;
									"A1_TEL"	,"A1_CGC"	,"A1_REGIAO" })
		oDSCliInat:SetPublic(.T.)
		oDSCliInat:AddFilter(STR0036,"A1_MSBLQL == '1'") //"Clientes Inativos"
		
		oTableAtt:AddView(oDSCliInat)
		
		//------------
		// Gráficos
		//------------	
		
		// Colunas: Novos Clientes Por Data
		oDSNvPorDt := FWDSChart():New()	
		oDSNvPorDt:SetName(STR0037) 	//"Novos Clientes Por Data"
		oDSNvPorDt:SetTitle(STR0037) 	//"Novos Clientes Por Data"
		oDSNvPorDt:SetID("DSNvPorDt") 
		oDSNvPorDt:SetType("BARCOMPCHART")
		oDSNvPorDt:SetSeries({{"SA1", "A1_COD+A1_LOJA", "COUNT"}})
		oDSNvPorDt:SetCategory({{"SA1", "A1_DTCAD"}})
		oDSNvPorDt:SetPublic(.T.)
		oDSNvPorDt:SetLegend(CONTROL_ALIGN_BOTTOM) //Inferior
		oDSNvPorDt:SetTitleAlign(CONTROL_ALIGN_CENTER) 
		
		oTableAtt:AddChart(oDSNvPorDt)	
		
		// Colunas: Clientes Por Vendedor
		oDSPorVend := FWDSChart():New()	
		oDSPorVend:SetName(STR0038) 	//"Clientes Por Vendedor"
		oDSPorVend:SetTitle(STR0038) 	//"Clientes Por Vendedor"
		oDSPorVend:SetID("DSPorVend") 
		oDSPorVend:SetType("BARCOMPCHART")
		oDSPorVend:SetSeries({{"SA1", "A1_COD+A1_LOJA", "COUNT"}})
		oDSPorVend:SetCategory({{"SA3","A3_NOME"}})
		oDSPorVend:SetPublic(.T.)
		oDSPorVend:SetLegend(CONTROL_ALIGN_BOTTOM) //Inferior
		oDSPorVend:SetTitleAlign(CONTROL_ALIGN_CENTER) 
		
		oTableAtt:AddChart(oDSPorVend)
		
		// Pizza: Clientes Por Segmento
		oDSPorSegm := FWDSChart():New()	
		oDSPorSegm:SetName(STR0039) 	//"Clientes Por Segmento"
		oDSPorSegm:SetTitle(STR0039) 	//"Clientes Por Segmento"
		oDSPorSegm:SetID("DSPorSegm") 
		oDSPorSegm:SetType("PIECHART")
		oDSPorSegm:SetSeries({{"SA1","A1_COD+A1_LOJA","COUNT"}})
		oDSPorSegm:SetCategory({{"SA1", "A1_CODSEG"}})
		oDSPorSegm:SetPublic(.T.)
		oDSPorSegm:SetLegend(CONTROL_ALIGN_BOTTOM) //Inferior
		oDSPorSegm:SetTitleAlign(CONTROL_ALIGN_CENTER) 
		
		oTableAtt:AddChart(oDSPorSegm)
		
		// Colunas: Clientes Por Estado
		oPorRegiao := FWDSChart():New()	
		oPorRegiao:SetName(STR0040) 	//"Clientes Por Estado"
		oPorRegiao:SetTitle(STR0040) 	//"Clientes Por Estado"
		oPorRegiao:SetID("PorRegiao") 	
		oPorRegiao:SetType("BARCOMPCHART")
		oPorRegiao:SetSeries({{"SA1","A1_COD+A1_LOJA","COUNT"}})
		oPorRegiao:SetCategory({{"SA1","A1_EST"}})
		oPorRegiao:SetPublic(.T.)
		oPorRegiao:SetLegend(CONTROL_ALIGN_BOTTOM) //Inferior
		oPorRegiao:SetTitleAlign(CONTROL_ALIGN_CENTER) 
		
		oTableAtt:AddChart(oPorRegiao)
	
	EndIf

Return oTableAtt

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu do cadastro de clientes para localização padrão.

@param		Nenhum

@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina		:= {}
	Local aEntRelac		:= {}
	Local aAtiv			:= {}
	Local aAnotac    	:= {}
	Local aApont		:= {}
	Local aOpor			:= {}
	Local aCamp			:= {} 
	Local aRotAdd 		:= {}
	Local aPerm			:= {}
	Local aPerfil360	:= {} 
	Local nPos			:= 0
	
	If ( !IsBlind() .And. cPaisLoc <> "RUS" )
		aPerfil360	:= CRM710P360()  
	EndIf
	
	If ( IsInCallStack("FATA320") .Or. IsInCallStack("FATA321") )
		aPerm := FT060Permi(RetCodUsr(), "ACA_ACCLIE")
	Else
		aPerm := {.T.,.T.,.T.,.T.}
	EndIf
	
	ADD OPTION aRotina TITLE STR0041 ACTION "PesqBrw" OPERATION 1 ACCESS 0 // "Pesquisar"
	
	If aPerm[4]
		ADD OPTION aRotina TITLE STR0042 ACTION "VIEWDEF.CRMA980" OPERATION 2	ACCESS 0 //"Visualizar"
	EndIf
	
	If aPerm[1]
		ADD OPTION aRotina TITLE STR0043 ACTION "VIEWDEF.CRMA980" OPERATION 3	ACCESS 0 //"Incluir"	
	EndIf
	
	If aPerm[2]
		ADD OPTION aRotina TITLE STR0044 ACTION "VIEWDEF.CRMA980" OPERATION 4 ACCESS 0 //"Alterar"
	EndIf
	
	If aPerm[3]
		ADD OPTION aRotina TITLE STR0045 ACTION "VIEWDEF.CRMA980" OPERATION 5 ACCESS 0 //"Excluir"
	EndIf
	
	ADD OPTION aRotina TITLE STR0046	ACTION "VIEWDEF.CRMA980" OPERATION 8 ACCESS 0	 //"Imprimir"
	ADD OPTION aRotina TITLE STR0047	ACTION "VIEWDEF.CRMA980" OPERATION 9 ACCESS 0	 //"Copiar"
	
	ADD OPTION aRotina TITLE STR0010	ACTION "A030WizFac()" 							OPERATION 4 ACCESS 0 //"Facilitador"
	ADD OPTION aRotina TITLE STR0011	ACTION "CRMA120()" 								OPERATION 4 ACCESS 0 //"SubClientes"
	ADD OPTION aRotina TITLE STR0012	ACTION "MsDocument('SA1',SA1->(RecNo()), 4)" 	OPERATION 4 ACCESS 0 //"Conhecimento"
	ADD OPTION aRotina TITLE STR0013	ACTION "MATA030Ref('SA1',SA1->(RecNo()), 4)" 	OPERATION 3 ACCESS 0 //"Referencias"
	ADD OPTION aRotina TITLE STR0014 	ACTION "FtContato('SA1',SA1->(RecNo()) , 4)"	OPERATION 4 ACCESS 0 //"Contatos"
	ADD OPTION aRotina TITLE STR0015 	ACTION "CRMA200('SA1')"							OPERATION 4 ACCESS 0 //"Privilégios"
	ADD OPTION aRotina TITLE STR0016 	ACTION "A030Per()" 								OPERATION 4 ACCESS 0 //"Perfil"
	
	//SubMenu - Relacionadas
	If Empty( aPerfil360 )
	
		ADD OPTION aOpor 		TITLE STR0017	ACTION "CRMXNewOpo('SA1',SA1->A1_COD,SA1->A1_LOJA)"	OPERATION 8 ACCESS 0  //"Nova Oportunidade"
		ADD OPTION aOpor 		TITLE STR0018	ACTION "CRMA110()"										OPERATION 8 ACCESS 0  //"Todas as Oportunidades"
		ADD OPTION aEntRelac TITLE STR0019	ACTION aOpor	 											OPERATION 8 ACCESS 0  //"Oportunidades"
		ADD OPTION aEntRelac TITLE STR0020	ACTION "CRMN540VIG(SA1->A1_IMGUMOV)"	 				OPERATION 8 ACCESS 0  //"Foto uMov"
		
		ADD OPTION aApont    TITLE STR0021	ACTION "CRMXNewApo('SA1',SA1->A1_COD,SA1->A1_LOJA)" 	OPERATION 8 ACCESS 0  //"Novo Apontamento"
		ADD OPTION aApont    TITLE STR0022	ACTION "CRMA330()"	 									OPERATION 8 ACCESS 0  //"Todos os Apontamentos"
		ADD OPTION aEntRelac TITLE STR0023	ACTION aApont	 											OPERATION 8 ACCESS 0  //"Apontamentos"
		ADD OPTION aEntRelac TITLE STR0024	ACTION "CRMA310()" 										OPERATION 8 ACCESS 0  //"Cons. Pedido de Venda"
			
		If nModulo == 73
		
			aEntRelac := CRMXIncRot("SA1",aEntRelac)
					
			ADD OPTION aCamp TITLE STR0025	ACTION "CRMA360(,'SA1')"	OPERATION 8 ACCESS 0  //"Campanhas"
			ADD OPTION aCamp TITLE STR0026	ACTION "CRMA250('SA1')"	OPERATION 8 ACCESS 0  //"Campanhas Rápidas"
			ADD OPTION aEntRelac TITLE STR0025	ACTION aCamp OPERATION 8 ACCESS 0  //"Campanhas"
			
			nPos := aScan(aEntRelac, { |x| IIF(ValType(x[2]) == "C", x[2] == "CRMA190Con()",Nil) })
			
			If nPos > 0 
				ADD OPTION aRotina TITLE aEntRelac[nPos][1] ACTION aEntRelac[nPos][2] OPERATION 8  ACCESS 0	//"Conectar"
				aDel(aEntRelac,nPos)
				aSize(aEntRelac,Len(aEntRelac)-1)
			EndIf
				
			nPos := aScan(aEntRelac, { |x|  IIF(ValType(x[2]) == "C", x[2] == "CRMA180()", Nil) })
			If nPos > 0
				ADD OPTION aAtiv	TITLE STR0027	ACTION "CRMA180(,,,3,,)"	OPERATION 3 ACCESS 0 	//"Nova Atividade"
				ADD OPTION aAtiv	TITLE STR0028	ACTION "CRMA180()" 		OPERATION 8 ACCESS 0 	//"Todas as Atividades"
				aEntRelac[nPos][2] := aAtiv
			EndIf
				
			nPos := aScan(aEntRelac, { |x| IIF(ValType(x[2]) == "C", x[2] == "CRMA090()", Nil)})
			If nPos > 0
				ADD OPTION aAnotac  TITLE STR0029 	ACTION "CRMA090(3)" 	OPERATION 3 ACCESS 0	//"Nova Anotação"
				ADD OPTION aAnotac  TITLE STR0030 	ACTION "CRMA090()" 	OPERATION 8 ACCESS 0 //"Todas as Anotações"
				aEntRelac[nPos][2] := aAnotac
			EndIf		
		
		EndIf 
			
		aSort(aEntRelac,,,{ | x,y | y[1] > x[1] } )
		ADD OPTION aRotina  TITLE STR0031 	ACTION aEntRelac 	OPERATION 8 ACCESS 0 //"Relacionadas"
			
	Else	
		ADD OPTION aRotina TITLE STR0032 ACTION aPerfil360 OPERATION 8 ACCESS 0 //"Perfil 360"
	EndIf			
	
	//--------------------------------------------------
	// Ponto de entrada - Adiciona rotinas ao aRotina 
	//--------------------------------------------------
	If ExistBlock("CRM980MDEF")
		aRotAdd := ExecBlock("CRM980MDEF",.F., .F.)
		If ValType(aRotAdd) == "A"
			aEval(aRotAdd,{|x| aAdd(aRotina,x) })
		EndIf
	EndIf   

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA980GMSeg
Retorna os segmentos de negocios marcados pelo usuário para gravação
no modelo de dados.

@param		Nenhum

@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017
/*/
//-------------------------------------------------------------------
Function CRMA980GMSeg()
Return aAOVMark

//-------------------------------------------------------------------
/*/{Protheus.doc} IntegDef

Função para chamar o adapter de mensagem única do cadastro de clientes.

@param 		cXML			,caracter, XML da mensagem única para envio/recebimento
@param 		nTypeTrans		,numerico, Tipo de transacao. (0-Recebimento, 1-Envio)
@param 		cTypeMessage	,numerico, Tipo de transação da Mensagem. (20-Business, 21-Response, 22-Receipt)

@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017
/*/
//-------------------------------------------------------------------
Static Function IntegDef(cXML,nTypeTrans,cTypeMessage)
	Local aRet := MATI030(cXML, nTypeTrans, cTypeMessage)
Return aRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} MyCRMA980

Função de exemplo para utilização da rotina automática de Clientes.

@param		Nenhum

@return	Nenhum

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		24/05/2017 
/*/
//-------------------------------------------------------------------
/*
User Function MyCRMA980()

Local aSA1Auto	:= {} 
Local aAI0Auto	:= {} 
Local nOpcAuto	:= MODEL_OPERATION_INSERT
Local lRet		:= .T.

Private lMsErroAuto := .F.

lRet := RpcSetEnv("T1","D MG 01","Admin") 

If lRet 
	
	//----------------------------------
	// Dados do Cliente
	//----------------------------------
	aAdd(aSA1Auto,{"A1_COD"		,"XBX139"				,Nil})
	aAdd(aSA1Auto,{"A1_LOJA"	,"01"					,Nil})
	aAdd(aSA1Auto,{"A1_NOME"	,"ROTINA AUTOMATICA"	,Nil})
	aAdd(aSA1Auto,{"A1_NREDUZ"	,"ROTAUTO"				,Nil})	
	aAdd(aSA1Auto,{"A1_TIPO"	,"F"					,Nil})
	aAdd(aSA1Auto,{"A1_END"		,"BRAZ LEME"			,Nil})	
	aAdd(aSA1Auto,{"A1_BAIRRO"	,"CASA VERDE"			,Nil})	
	aAdd(aSA1Auto,{"A1_EST"		,"SP"					,Nil})
	aAdd(aSA1Auto,{"A1_MUN"		,"SAO PAULO"			,Nil})
	
	//---------------------------------------------------------
	// Dados do Complemento do Cliente
	//---------------------------------------------------------
	aAdd(aAI0Auto,{"AI0_SALDO"	,30						,Nil})
	
	//------------------------------------
	// Chamada para cadastrar o cliente.
	//------------------------------------
	MSExecAuto({|a,b,c| CRMA980(a,b,c)}, aSA1Auto, nOpcAuto, aAI0Auto) 
	 
	If lMsErroAuto	 
		lRet := lMsErroAuto	
	Else
		Conout("Cliente incluído com sucesso!")
	EndIf
	
EndIf

RpcClearEnv()
             
Return lRet
*/