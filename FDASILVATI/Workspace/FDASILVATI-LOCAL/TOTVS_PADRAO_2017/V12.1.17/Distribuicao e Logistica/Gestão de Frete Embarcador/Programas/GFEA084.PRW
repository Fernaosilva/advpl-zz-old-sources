#INCLUDE "GFEA084.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

// SONARQUBE - CA1003: Uso não permitido de chamada de API em LOOP

Static s_ICMBAPI := SuperGetMv("MV_ICMBAPI",.F.,"1") 
Static s_ISSBAPI := SuperGetMv("MV_ISSBAPI",.F.,"1") 

/* 
GFEA084
Frete Combinado (Refeito) 

Author: Octávio Augusto Felippe de Macedo
Data: 19/09/2012
*/

Function GFEA084()

	Local oBrowse

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GWF")
	oBrowse:SetMenuDef("GFEA084")
	oBrowse:SetDescription(STR0001)

	If SuperGetMv("MV_DSESIM",.F.,.F.)//Filtro Default para trazer apenas os cálculos Informados ou Simulados
		oBrowse:SetFilterDefault("GWF_ORIGEM $ '2;4' .And. GWF_TPCALC $ '1236'")
	Else//Filtro Default para trazer apenas os cálculos Informados
		oBrowse:SetFilterDefault("GWF_ORIGEM == '2' .And. GWF_TPCALC $ '1236'")
	EndIf

	oBrowse:Activate()

Return

//-------------------------------------------------------------------

Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE STR0002 ACTION "AxPesqui"        OPERATION 1  ACCESS 0 //"Pesquisar"
	ADD OPTION aRotina TITLE STR0003 ACTION "GFEA084VW()" OPERATION 2  ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.GFEA084" OPERATION 3  ACCESS 0 //"Incluir"
	//ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.GFEA084" OPERATION 4  ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.GFEA084" OPERATION 5  ACCESS 0 //"Excluir"

Return aRotina


/*/{Protheus.doc} GFEA084VW
	View diferenciada para não exibir determinados campos na visualização.
@author siegklenes.beulke
@since 06/06/2017
@example
(examples)
@see (links_or_references)
/*/
Function GFEA084VW()
	Local oFWMVCWindow, aCoors
	Local lRet 		:= .T.
	Local oView  		:= FWLoadView('GFEA084')
	Local oModel 		:= FWLoadModel('GFEA084')
	Local oStruct := oView:GetViewStruct("GFEA084_GWF")
	oStruct:RemoveField("GWF_QTDCAL")
	oStruct:RemoveField("GWF_CRIRAT")
	aCoors := FWGetDialogSize(oMainWnd)
	oModel:SetOperation(MODEL_OPERATION_VIEW)
	oModel:Activate()
	oView:SetModel(oModel)
	oView:EnableControlBar(.T.)
	oView:SetOperation(MODEL_OPERATION_VIEW)
	oView:SetUseCursor(.F.)
	oView:SetCloseOnOk({|| .T.})

	oFWMVCWindow := FWMVCWindow():New()
	oFWMVCWindow:SetUseControlBar(.T.)
	oFWMVCWindow:SetView(oView)
	oFWMVCWindow:SetCentered(.T.)
	oFWMVCWindow:SetPos(aCoors[1],aCoors[2])
	oFWMVCWindow:SetSize(aCoors[3],aCoors[4])
	oFWMVCWindow:SetTitle("Frete Combinado")
	oFWMVCWindow:Activate(,,Nil,.F.)
	oModel:Deactivate()
	FreeObJ(oModel)
	FreeObJ(oView)
	FreeObJ(oFWMVCWindow)
Return

//-------------------------------------------------------------------

Static Function ModelDef()

	Local oModel
	Local oStructGWF := FWFormStruct(1, "GWF")
	Local oStructGWI := FWFormStruct(1, "GWI")
	Local oStructGWH := FWFormStruct(1, "GWH")

	oStructGWF:SetProperty("GWF_VLAJUS", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_PCREIC", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_ICMRET", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NRROM" , MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_FILPRE", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NRPREF", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NRCONT", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_IDFRVI", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_ORIGEM", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_FINCAL", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_ENDENT", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_BAIENT", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_CIDENT", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_CARREG", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_SEQTRE", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_EMIREM", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NMREM" , MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_EMIDES", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NMDEST", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_EMIRED", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NMRED" , MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_EMIPAG", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NMPAG" , MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_TRANSP", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NMTRP" , MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_CIDORI", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NMCIOR", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_CIDDES", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_NMCIDE", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_TPTRIB", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_BASISS", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_PCISS" , MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_VLISS" , MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_BASICM", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_PCICMS", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_VLICMS", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_BAPICO", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_IMPOST", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_TPCALC", MODEL_FIELD_OBRIGAT, .F.)
	oStructGWF:SetProperty("GWF_TPFRET", MODEL_FIELD_OBRIGAT, .F.)

	//Cria os campos virtuais na tela para o oStruct da GWI
	//oStructGWI:AddField(STR0007, STR0007, "GWI_BASICM", "C", 1, /*nDECIMAL*/,/*bVALID*/,/*bWHEN*/, {STR0009, STR0010}, .T./*lOBRIGAT*/, {|| "1"}, /*lKEY*/, /*lNOUPD*/, /*lVIRTUAL*/) //"Base ICMS/ISS"###"Base ICMS/ISS" //"1=Sim"###"2=Não"
	//oStructGWI:AddField(STR0008, STR0008, "GWI_BASPIS", "C", 1, /*nDECIMAL*/,/*bVALID*/,/*bWHEN*/, {STR0009, STR0010}, .T./*lOBRIGAT*/, {|| "1"}, /*lKEY*/, /*lNOUPD*/, /*lVIRTUAL*/) //"Base PIS/Cofins"###"Base PIS/Cofins"###"1=Sim"###"2=Não"

	oStructGWF:AddField(	"Qtde Cálculo",		; // Titulo do campo  ----- Selecionado
                        	"Quantidade de Cálculo",	; // ToolTip do campo ----- Selecionado
                        	'GWF_QTDCAL', 		; // Nome do Campo
                        	'C' ,					; // Tipo do campo
                        	1 , 					; // Tamanho do campo
                        	0, 						; // Decimal do campo
                        	NIL,					; // Code-block de validação do campo	// {|| Pertence("12") }
                        	{|| GFE084QTCL() },	; // When -- habilitado apenas quando “Frete Viagem”
                        	{ '1=Um por romaneio','2=Um por entrega' }, ; // Lista de valores permitido do campo
                        	.F., 					; // Indica se o campo tem preenchimento obrigatório
                        	{|| "1" }, 			; // Code-block de inicializacao do campo
                        	NIL, 					; // Indica se trata de um campo chave
                        	NIL, 					; // Indica se o campo pode receber valor em uma operação de update.
                        	.T.)     			  	  // Indica se o campo é virtual

	oStructGWF:AddField(	"Critério Rateio",	; // Titulo do campo  ----- Selecionado
                        	"Critério de Rateio",; // ToolTip do campo ----- Selecionado
                        	'GWF_CRIRAT', 		; // Nome do Campo
                        	'C' ,					; // Tipo do campo
                        	1 , 					; // Tamanho do campo
                        	0, 						; // Decimal do campo
                        	NIL,					; // Code-block de validação do campo	// {|| Pertence("12") }
                        	{|| GFE084CTRT() },	; // When -- habilitado apenas quando “Qtde Cálculo” for “Um por Entrega”.
                        	{ "1=Peso Mercadoria","2=Valor Mercadoria","3=Volume","4=Quantidade" }, ; // Lista de valores permitido do campo
                        	.F., 					; // Indica se o campo tem preenchimento obrigatório
                        	{|| SuperGetMv("MV_CRIRAT",, "1") }, 			; // Code-block de inicializacao do campo
                        	NIL, 					; // Indica se trata de um campo chave
                        	NIL, 					; // Indica se o campo pode receber valor em uma operação de update.
                        	.T.)     			  	  // Indica se o campo é virtual

	
	//Cria os campos virtuais na tela para o oStruct da GWH
	//oStructGWH:AddField(STR0011, STR0011, "GWH_TRECHO", "C", 2, /*nDECIMAL*/, /*bVALID*/, /*bWHEN*/, /*@aVALUES*/, .T., /*bINIT*/, /*lKEY*/, /*lNOUPD*/, /*lVIRTUAL*/) //"Trecho"

	oModel := MPFormModel():New("GFEA084", /*bPre*/, {|oModel| GFEA084POS(oModel)}/* bPost*/, {|oModel| GFEA084CMT(oModel)}/*bCommit*/, /*bCancel*/)

	oModel:AddFields("GFEA084_GWF", Nil, oStructGWF, /*bPre*/, /*bPost*/, /*bLoad*/)

	oModel:AddGrid("GFEA084_GWI", "GFEA084_GWF", oStructGWI, /*bLinePre*/,, /*bPre*/, /*bPost*/, /*bLoad*/)
	oModel:SetRelation("GFEA084_GWI", {{"GWI_FILIAL","xFilial('GWI')"},{"GWI_NRCALC","GWF_NRCALC"}},"GWI_FILIAL+GWI_NRCALC")
	
	oModel:GetModel("GFEA084_GWI"):SetUniqueLine( {"GWI_CDCOMP"})
	
	oModel:GetModel("GFEA084_GWI"):SetDelAllLine(.T.)
	
	oModel:AddGrid("GFEA084_GWH", "GFEA084_GWF", oStructGWH, /*bLinePre*/, {|oModel| GFE084PreT(oModel), GFEA084PSG(oModel)}, /*bLinePost*/, /*bPre*/, /*bPost*/, /*bLoad*/)
	oModel:SetRelation("GFEA084_GWH", {{"GWH_FILIAL","xFilial('GWH')"},{"GWH_NRCALC","GWF_NRCALC"}},"GWH_FILIAL+GWH_NRCALC")
	oModel:GetModel("GFEA084_GWH"):SetUniqueLine({"GWH_FILIAL", "GWH_CDTPDC", "GWH_EMISDC", "GWH_SERDC", "GWH_NRDC"})

	oModel:GetModel("GFEA084_GWH"):SetDelAllLine(.T.)

Return oModel

//-------------------------------------------------------

Static Function ViewDef()

	Local oModel     := FWLoadModel("GFEA084")
	Local oView
	Local oStructGWF := FWFormStruct(2, "GWF")
	Local oStructGWI := FWFormStruct(2, "GWI")
	Local oStructGWH := FWFormStruct(2, "GWH")


	// Aba "DIVERSOS"
	oStructGWF:AddField(	'GWF_QTDCAL', 		; // Nome do Campo
                        	'50', 					; // Ordem
                        	'Qtde Cálculo',		; // Titulo do campo  ---- Selecionado
                        	'Quantidade de Cálculo',; // Descrição do campo  ---- Selecionado
                        	{'...'}, ; // Array com Help  ---- Selecionado
                        	'C', 					; // Tipo do campo
                        	'@!',					; // Picture
                        	NIL, 					; // Bloco de Picture Var
                        	'',						; // Consulta F3
                        	.T., 					; // Indica se o campo é editável
                        	'3', 					; // Pasta do campo
                        	NIL, 					; // Agrupamento do campo
                        	{ '1=Um por romaneio','2=Um por entrega' }, ; // Lista de valores permitido do campo (Combo)
                        	NIL, 					; // Tamanho Maximo da maior opção do combo
                        	NIL, 					; // Inicializador de Browse
                        	.T., 					; // Indica se o campo é virtual
                        	NIL) 					// Picture Variável

	oStructGWF:AddField(	'GWF_CRIRAT', 		; // Nome do Campo
                        	'51', 					; // Ordem
                        	'Critério Rateio',	; // Titulo do campo  ---- Selecionado
                        	'Critério de Rateio',; // Descrição do campo  ---- Selecionado
                        	{'...'}, ; // Array com Help  ---- Selecionado
                        	'C', 					; // Tipo do campo
                        	'@!',					; // Picture
                        	NIL, 					; // Bloco de Picture Var
                        	'',						; // Consulta F3
                        	.T., 					; // Indica se o campo é editável
                        	'3', 					; // Pasta do campo
                        	NIL, 					; // Agrupamento do campo
                        	{ "1=Peso Mercadoria","2=Valor Mercadoria","3=Volume","4=Quantidade"}, ; // Lista de valores permitido do campo (Combo)
                        	NIL, 					; // Tamanho Maximo da maior opção do combo
                        	NIL, 					; // Inicializador de Browse
                        	.T., 					; // Indica se o campo é virtual
                        	NIL) 					// Picture Variável


	//Campos de base ICMS e PIS nos componentes de Frete
	//oStructGWI:AddField("GWI_BASICM", "", STR0012, "", {''}, "C", "@!", /*bPICTVAR*/, /*cLOOKUP*/, /*lCANCHANGE*/, /*cFolder*/, /*cGRUP*/, {STR0009, STR0010},/*nMAXLENCOMBO*/,"1",/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //"Base ICMS/ISS "###"1=Sim"###"2=Não"
	//oStructGWI:AddField("GWI_BASPIS", "", STR0008, "", {''}, "C", "@!", /*bPICTVAR*/, /*cLOOKUP*/, /*lCANCHANGE*/, /*cFolder*/, /*cGRUP*/, {STR0009, STR0010},/*nMAXLENCOMBO*/,"1",/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //"Base PIS/Cofins"###"1=Sim"###"2=Não"

	//Campo de Trecho dos Documentos de Carga do Cálculo de Frete
	//oStructGWH:AddField("GWH_TRECHO", "", STR0011, "", {''}, "C", "@!", /*bPICTVAR*/, /*cLOOKUP*/, /*lCANCHANGE*/, /*cFolder*/, /*cGRUP*/, /*@aCOMBOVALUES*/,/*nMAXLENCOMBO*/,"1",/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/) //"Trecho"

	oView := FWFormView():New()
	oView:SetModel(oModel)

	oView:AddField("GFEA084_GWF", oStructGWF)

	oStructGWF:SetProperty("GWF_OBS", MVC_VIEW_TITULO, STR0016) //"Justificativa"

	oStructGWF:RemoveField("GWF_VLAJUS")
	oStructGWF:RemoveField("GWF_PCREIC")
	//oStructGWF:RemoveField("GWF_ICMRET")
	oStructGWF:RemoveField("GWF_NRROM" )
	oStructGWF:RemoveField("GWF_FILPRE")
	oStructGWF:RemoveField("GWF_NRPREF")
	oStructGWF:RemoveField("GWF_NRCONT")
	oStructGWF:RemoveField("GWF_AGRUP" )
	oStructGWF:RemoveField("GWF_ORIGEM")
	oStructGWF:RemoveField("GWF_FINCAL")
	oStructGWF:RemoveField("GWF_ENDENT")
	oStructGWF:RemoveField("GWF_BAIENT")
	oStructGWF:RemoveField("GWF_CIDENT")
	oStructGWF:RemoveField("GWF_CARREG")
	oStructGWF:RemoveField("GWF_SEQTRE")
	oStructGWF:RemoveField("GWF_EMIREM")
	oStructGWF:RemoveField("GWF_NMREM" )
	oStructGWF:RemoveField("GWF_EMIDES")
	oStructGWF:RemoveField("GWF_NMDEST")
	oStructGWF:RemoveField("GWF_EMIRED")
	oStructGWF:RemoveField("GWF_NMRED" )
	oStructGWF:RemoveField("GWF_EMIPAG")
	oStructGWF:RemoveField("GWF_NMPAG" )
	oStructGWF:RemoveField("GWF_TRANSP")
	oStructGWF:RemoveField("GWF_NMTRP" )
	oStructGWF:RemoveField("GWF_CIDORI")
	oStructGWF:RemoveField("GWF_NMCIOR")
	oStructGWF:RemoveField("GWF_CIDDES")
	oStructGWF:RemoveField("GWF_NMCIDE")
	oStructGWF:RemoveField("GWF_TPTRIB")
	oStructGWF:RemoveField("GWF_BASISS")
	oStructGWF:RemoveField("GWF_PCISS" )
	oStructGWF:RemoveField("GWF_VLISS" )
	oStructGWF:RemoveField("GWF_BASICM")
	oStructGWF:RemoveField("GWF_PCICMS")
	oStructGWF:RemoveField("GWF_VLICMS")
	oStructGWF:RemoveField("GWF_BAPICO")
	oStructGWF:RemoveField("GWF_IMPOST")
	oStructGWF:RemoveField("GWF_VLPIS" )
	oStructGWF:RemoveField("GWF_VLCOFI")
	oStructGWF:RemoveField("GWF_TPCALC")
	oStructGWF:RemoveField("GWF_TPFRET")

	If AScan(oStructGWF:aFields,{|x| x[1] == "GWF_FILIAL"}) != 0
		oStructGWF:RemoveField("GWF_FILIAL")
	EndIf

	oView:AddGrid("GFEA084_GWI", oStructGWI)

	oStructGWI:RemoveField("GWI_FILIAL")
	oStructGWI:RemoveField("GWI_NRCALC")
	oStructGWI:RemoveField("GWI_CDCLFR")
	oStructGWI:RemoveField("GWI_CDTPOP")
	oStructGWI:RemoveField("GWI_QTCALC")
	oStructGWI:RemoveField("GWI_IDMIN" )
	oStructGWI:RemoveField("GWI_TOTFRE")

	oStructGWI:SetProperty("GWI_CDCOMP", MVC_VIEW_ORDEM, '01')
	oStructGWI:SetProperty("GWI_VLFRET", MVC_VIEW_ORDEM, '02')
	oStructGWI:SetProperty("GWI_BASICM", MVC_VIEW_ORDEM, '03')
	oStructGWI:SetProperty("GWI_BASPIS", MVC_VIEW_ORDEM, '04')

	oView:AddGrid("GFEA084_GWH", oStructGWH)

	oStructGWH:RemoveField("GWH_NRCALC")

	oStructGWH:SetProperty("GWH_NRDC"  , MVC_VIEW_ORDEM, '01')
	oStructGWH:SetProperty("GWH_CDTPDC", MVC_VIEW_ORDEM, '02')
	oStructGWH:SetProperty("GWH_EMISDC", MVC_VIEW_ORDEM, '03')
	oStructGWH:SetProperty("GWH_SERDC" , MVC_VIEW_ORDEM, '04')
	oStructGWH:SetProperty("GWH_TRECHO", MVC_VIEW_ORDEM, '05')
	oStructGWH:SetProperty("GWH_TRECHO", MVC_VIEW_TITULO, 'Trecho')

	oView:CreateHorizontalBox("MASTER", 50)
	oView:CreateHorizontalBox("DETAIL", 50)

	oView:CreateFolder("IDFOLDER", "DETAIL")
	oView:AddSheet("IDFOLDER", "IDSHEET01", STR0017) //"Componentes de Frete"
	oView:AddSheet("IDFOLDER", "IDSHEET02", STR0018) //"Documentos de Carga"

	oView:CreateHorizontalBox("DETAIL_GWI", 100,,, "IDFOLDER", "IDSHEET01" )

	oView:CreateVerticalBox("EMBAIXOESQ", 90,,, "IDFOLDER", "IDSHEET02" )
	oView:CreateVerticalBox("EMBAIXODIR", 10,,, "IDFOLDER", "IDSHEET02" )

	oView:SetOwnerView("GFEA084_GWF", "MASTER")

	oView:CreateVerticalBox("EMBAIXOESQ", 90,,, "IDFOLDER", "IDSHEET02" )
	oView:CreateVerticalBox("EMBAIXODIR", 10,,, "IDFOLDER", "IDSHEET02" )

	oView:SetOwnerView("GFEA084_GWF", "MASTER")

	oView:SetOwnerView("GFEA084_GWI", "DETAIL_GWI")
	oView:SetOwnerView("GFEA084_GWH", "EMBAIXOESQ")

	oView:AddOtherObject("OTHER_PANEL", {|oPanel, oModel| GFEA084ADD(oPanel,oModel)})
	oView:SetOwnerView("OTHER_PANEL", "EMBAIXODIR")
	
	oView:SetViewAction( 'BUTTONCANCEL', { |oView| ROLLBACKSXE() } )

Return oView

//-------------------------------------------------------------------

Static Function GFEA084ADD(oPanel, oView)

	@ 10, 10 Button STR0050 Size 36, 13 Message STR0051 Pixel Action GFEADOCRE() OF oPanel //"Doc.Relac." ### "Documentos Relacionados"

Return .T.

//-------------------------------------------------------------------

Static Function GFEADOCRE()

	Local oView      := FWViewActive()
	Local aAreaGW1
	Local aAreaGWU   := GWU->( GetArea() )
	Local oModel     := oView:GetModel()
	Local oModelGWH  := oModel:GetModel("GFEA084_GWH")
	Local cTrecho    := ""
	Local cCdDest
	Local nTotLines
	Local nLine      := oModelGWH:GetLine()
	Local aChavAgrDC := ""
	Local cDocs      := ""
	Local lNaoRelac  := .F.
	Local nTotDC     := 0
	Local nDCAd      := 0
	Local lCalcFCRel
	Local lCpoSDOC	:= GfeVerCmpo({"GW1_SDOC"})

	aChavAgrDC := GFEA084AGR(oModelGWH)

	If oModelGWH:IsEmpty()
		Help(,, 'HELP',, "Informe pelo menos um Documento de Carga para buscar os relacionados.", 1, 0) //""
		Return .F.
	EndIf

	If oModelGWH:IsDeleted()
		Help(,, 'HELP',, "O Registro está deletado. Selecione um registro ativo.", 1, 0) //""
		Return .F.
	EndIf

	If oModelGWH:SeekLine({{"GWH_TRECHO", "  "}}) .And. !oModelGWH:IsDeleted()

		Help(,, 'HELP',, "Todos os Documentos de Carga vinculados devem possuir trecho informado.", 1, 0) //"Todos os Documentos de Carga vinculados devem possuir trecho informado."
		oModelGWH:GoLine(nLine)
		Return .F.

	EndIf

	oModelGWH:GoLine(nLine)

	dbSelectArea("GW1")
	GW1->( dbSetOrder(1) )
	If GW1->( dbSeek(xFilial("GW1") + oModelGWH:GetValue("GWH_CDTPDC") + oModelGWH:GetValue("GWH_EMISDC") + oModelGWH:GetValue("GWH_SERDC") + ;
					 oModelGWH:GetValue("GWH_NRDC")) )

		dbSelectArea("GWN")
		GWN->( dbSetOrder(1) )
		If GWN->( dbSeek(xFilial("GWN") + GW1->GW1_NRROM) )

			cTrecho := oModelGWH:GetValue('GWH_TRECHO')

			dbSelectArea("GW1")
			GW1->( dbSetOrder(9) )
			GW1->( dbSeek(xFilial("GW1") + GWN->GWN_NRROM) )
			While !GW1->( Eof() ) .And. GW1->GW1_FILIAL == xFilial("GW1") .And. GW1->GW1_NRROM == GWN->GWN_NRROM

				nTotDC++
				lCalcFCRel := .F.

				//Verifica se já não existe Cálculo de Frete Combinado para o Documento de Carga
				dbSelectArea("GWH")
				GWH->( dbSetOrder(2) )
				GWH->( dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )
				While !GWH->( Eof() ) .And. GW1->GW1_FILIAL == GWH->GWH_FILIAL .And. GW1->GW1_CDTPDC == GWH->GWH_CDTPDC .And. ;
					  GW1->GW1_EMISDC == GWH->GWH_EMISDC .And. GW1->GW1_SERDC == GWH->GWH_SERDC .And. GW1->GW1_NRDC == GWH->GWH_NRDC

					dbSelectArea("GWF")
					GWF->( dbSetOrder(1) )
					If GWF->( dbSeek(GWH->GWH_FILIAL + GWH->GWH_NRCALC) ) .And. GWF->GWF_ORIGEM $ "2;4" .And. AllTrim(GWF->GWF_SEQTRE) == AllTrim(cTrecho)
						lCalcFCRel := .T.
						Exit
					EndIf

					GWH->( dbSkip() )

				EndDo

				If lCalcFCRel
					GW1->( dbSkip() )
					Loop
				EndIf

				//Verifica se o trecho existe para o Documento de Carga
				dbSelectArea("GWU")
				GWU->( dbSetOrder(1) )
				If !GWU->( dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + cTrecho) )
					RestArea(aAreaGWU)
					GW1->( dbSkip() )
					Loop
				EndIf

				RestArea(aAreaGWU)

				//Verifica se o destinatário é o mesmo do Documento de Carga principal
				aAreaGW1 := GW1->( GetArea() )

				cCdDest := GW1->GW1_CDDEST
				nTotLines := oModelGWH:Length() + 1

				dbSelectArea("GW1")
				GW1->( dbSetOrder(1) )
				If GW1->( dbSeek(aChavAgrDC[1]) )

					If oModel:GetModel("GFEA084_GWF"):GetValue("GWF_IDFRVI") != "1" .And. cCdDest != GW1->GW1_CDDEST .And. Posicione("GU3", 1, xFilial("GU3") + Posicione("GWU", 1, aChavAgrDC[2], "GWU_CDTRP"), "GU3_AUTON") != "1"
						RestArea(aAreaGW1)

						If Empty(cDocs)
							cDocs += AllTrim(GW1->GW1_NRDC)
						Else
							cDocs += ", " + AllTrim(GW1->GW1_NRDC)
						EndIf

						lNaoRelac := .T.

						nDCAd++
						RestArea(aAreaGW1)
						GW1->( dbSkip() )
						Loop
					EndIf

				EndIf

				RestArea(aAreaGW1)

				If !(oModelGWH:SeekLine({{"GWH_CDTPDC", GW1->GW1_CDTPDC},{"GWH_EMISDC", GW1->GW1_EMISDC}, ;
									     {"GWH_SERDC", GW1->GW1_SERDC},{"GWH_NRDC", GW1->GW1_NRDC},{"GWH_TRECHO", cTrecho}}) .And. ;
				   						 !oModelGWH:IsDeleted())

			    	If oModelGWH:AddLine(.T.) != nTotLines

			    		oModelGWH:GoLine(nLine)
						oView:Refresh()
						Help(,,'HELP',, oModel:GetErrorMessage()[6], 1, 0)
			    		Return .F.

			    	Else

					    nDCAd++

						oModelGWH:SetValue('GWH_CDTPDC', GW1->GW1_CDTPDC)
						oModelGWH:SetValue('GWH_EMISDC', GW1->GW1_EMISDC)
						oModelGWH:SetValue('GWH_SERDC' , GW1->GW1_SERDC )
						oModelGWH:SetValue('GWH_NRDC'  , GW1->GW1_NRDC  )
						oModelGWH:SetValue('GWH_TRECHO', cTrecho        )
						If lCpoSDOC
							oModelGWH:SetValue('GWH_SDOCDC', GW1->GW1_SDOC)
						EndIf

					EndIf

			   	EndIf

				GW1->( dbSkip() )

			EndDo

		EndIf

		If nTotDC <= 1
			Help(,, 'HELP',, "Não há Documentos de Carga relacionados a este.", 1, 0)
		ElseIf nDCAd == 0
			Help(,, 'HELP',, "Todos os Documentos de Carga relacionados já foram vinculados.", 1, 0)
		ElseIf lNaoRelac
			If "," $ cDocs
				Help( ,, 'HELP',, "Os Documentos de Carga de número " + AllTrim(cDocs) + " estão relacionados mas não foram inclusos, pois, os destinatários são diferentes do Documento de Carga " + AllTrim(oModelGWH:GetValue("GWH_NRDC", 1)) + ", não sendo Frete Viagem nem tendo Transportador Autônomo.", 1, 0) //""
			Else
				Help( ,, 'HELP',, "O Documento de Carga de número " + AllTrim(cDocs) + " está relacionado mas não foi incluso, pois, o destinatário é diferente do Documento de Carga " + AllTrim(oModelGWH:GetValue("GWH_NRDC", 1)) + ", não sendo Frete Viagem nem tendo Transportador Autônomo.", 1, 0) //""
			EndIf
		EndIf

	EndIf

	oModelGWH:GoLine(nLine)

	oView:Refresh()

Return

//-------------------------------------------------------------------

Function GFEA084POS(oModel)

	Local nOp       := oModel:GetOperation()
	Local oModelGWF := oModel:GetModel("GFEA084_GWF")
	Local oModelGWI := oModel:GetModel("GFEA084_GWI")
	Local oModelGWH := oModel:GetModel("GFEA084_GWH")
	Local nLineGWH  := oModelGWH:GetLine()
	Local nLineGWI  := oModelGWI:GetLine()
	Local aAgrDC    := GFEA084AGR(oModelGWH)
	Local nCount
	Local aRetCalc
	//Valor do Pis a ser retirado da base
	Local nBasePC := 0
	Local nVlPIS
	Local nVlCOFINS
	Local nvlicmrt  	:= oModelGWF:GetValue("GWF_ICMRET") // FwFldGet("GWF_ICMRET")
	//Array que irá indicar os cálculos a serem excluídos
	Local aDelCalc := {}
	//Indica se o transportador é autônomo
	Local lAuton
	Local lCalcCot := IsInCallStack("GFEInsGWF")
	//Valor do critério de rateio
	Local cParamRat
	Local nQtdPISCOF := 0
	Local lTrechoPC
	Local nQtdTotal := 0
	Local nCont
	Local nLineGWH2 := 1
	
	Local nX,nY,nZ,nDcValid
	Local cCriterio
	Local nTotalCalc := 0
	Local aDocs := {}
	Local aDoc
	Local aRet
	Local aSomaCrit := {0,0}
	Local nTotalCrit := 0 //Total do critério
	Local lPesoCub
	Local aEntregas // Docs x cálculos, separados por entregas/origem/destino
	Local aCalcXEntr := {} // Relacionamento cálculo x entrega
	Local aCalcxCrit := {} // Relacionamento cálculo x valor total do critério de rateio escolhido
	Local aCalcxComb := {} //Relacionamento cálculo x valor combinado sem imposto
	Local aCalcDel   := {} //Calculos a serem deletados 
	Local oRetValid 	   //Armazena objeto da classe GFEXFBB
	Local cDelNrRom
	Local cOrigem
	Local cCalc
	Local cQuery
	Local cAliasGWF
	Local aMaiorVlr := {,0}
	Local aCalcsZero := {}
	Local nValComp
	Local nZerou := 0
	Local nComps := 0
	Local aGWFCopy := {}
	Local aGWICopy := {}
	Local aGWFClone := {}
	Local aGWIClone := {}
	Local aGWHClone := {}
	Local cDelTpCalc
	Static aCalcResult := {}
	
	If nOp == MODEL_OPERATION_INSERT .Or. nOp == MODEL_OPERATION_UPDATE
		
		If !lCalcCot .And. Empty(oModelGWF:GetValue("GWF_OBS"))
			Help( ,, 'HELP',, STR0021, 1, 0) //"Justificativa para Cálculo Combinado deve ser informado."
			Return .F.
		EndIf

		If oModelGWH:SeekLine({{"GWH_TRECHO", "  "}}) .And. !oModelGWH:IsDeleted()

			Help(,, 'HELP',, "Todos os Documentos de Carga vinculados devem possuir trecho informado.", 1, 0) //"Todos os Documentos de Carga vinculados devem possuir trecho informado."
			oModelGWH:GoLine(nLineGWH)
			Return .F.

		EndIf

		oModelGWH:GoLine(nLineGWH)
		
		nDcValid := 0
		
		For nCount := 1 To oModelGWH:Length()
			oModelGWH:GoLine(nCount)

			If !oModelGWH:IsDeleted()
				nDcValid++

				dbSelectArea("GWH")
				GWH->( dbSetOrder(2) )
				GWH->( dbSeek(xFilial("GWH") + oModelGWH:GetValue("GWH_CDTPDC") + oModelGWH:GetValue("GWH_EMISDC") + ;
							  oModelGWH:GetValue("GWH_SERDC") + oModelGWH:GetValue("GWH_NRDC")) )
				While !GWH->( Eof() ) .And. GWH->GWH_CDTPDC == oModelGWH:GetValue("GWH_CDTPDC") .And. ;
					  GWH->GWH_EMISDC == oModelGWH:GetValue("GWH_EMISDC") .And. GWH->GWH_SERDC == oModelGWH:GetValue("GWH_SERDC") .And. ;
					  GWH->GWH_NRDC == oModelGWH:GetValue("GWH_NRDC")

					dbSelectArea("GWF")
					GWF->( dbSetOrder(1) )
					If GWF->( dbSeek(xFilial("GWF") + GWH->GWH_NRCALC) )

						If !(GWF->GWF_ORIGEM $ "2;4")

							If !GFEVldDocFrete(GWF->GWF_NRCALC)
								Help( ,, 'HELP',,STR0042 + GWF->GWF_NRCALC + STR0043, 1, 0) //"Um dos documentos de carga do cálculo " ### " está vinculado a documento de frete."
								Return .F.
							EndIf

							If !GFEVldPreFat(GWF->GWF_NRCALC)
								Help( ,, 'HELP',,STR0037 + GWF->GWF_NRCALC + STR0039, 1, 0) //"Cálculo" ### " está associado a pré-fatura de frete."
								Return .F.
							EndIf

							If !GFEVldContr(GWF->GWF_NRCALC)
								Help( ,, 'HELP',,STR0037 + GWF->GWF_NRCALC + STR0038, 1, 0) //"Cálculo " ### " está associado a contrato com autônomo."
								Return .F.
							EndIf

							AAdd(aDelCalc, GWF->GWF_NRCALC)

						ElseIf nOp == MODEL_OPERATION_INSERT .And. AllTrim(GWF->GWF_SEQTRE) == AllTrim(oModelGWH:GetValue("GWH_TRECHO", aAgrDC[3]))
							Help( ,, 'HELP',, STR0045, 1, 0) //"Já existe um Frete Combinado para o trecho do documento de carga informado."
							Return .F.
						EndIf

					EndIf

					GWH->( dbSkip() )

				EndDo

			EndIf

		Next nCount
		
		If nDcValid == 0
			Help( ,, 'HELP',, "Não existem documentos de carga válidos. Verifique a aba 'Documentos de carga'", 1, 0)
			Return .F.
		EndIf

		oModelGWH:GoLine(nLineGWH)

		//Cálculo dos valores
		aRetCalc := GFEA084CLC(oModel)

		dbSelectArea("GU3")
		GU3->( dbSetOrder(1) )
		If GU3->( dbSeek(xFilial("GU3") + aRetCalc[9]) )

			lAuton := (GU3->GU3_AUTON == "1")

		EndIf

		//Atribuição dos valores
		oModelGWF:LoadValue("GWF_IMPOST", aRetCalc[1] )
		oModelGWF:LoadValue("GWF_EMIREM", aRetCalc[4] )
		oModelGWF:LoadValue("GWF_EMIDES", aRetCalc[5] )
		oModelGWF:LoadValue("GWF_CIDORI", aRetCalc[6] )
		oModelGWF:LoadValue("GWF_CIDDES", aRetCalc[7] )
		oModelGWF:LoadValue("GWF_EMIRED", aRetCalc[8] )
		oModelGWF:LoadValue("GWF_TRANSP", aRetCalc[9] )
		oModelGWF:LoadValue("GWF_EMIPAG", aRetCalc[10])
		oModelGWF:LoadValue("GWF_TPFRET", aRetCalc[11])
		oModelGWF:LoadValue("GWF_NRROM" , aRetCalc[12])
		oModelGWF:LoadValue("GWF_FINCAL", aRetCalc[13])
		oModelGWF:LoadValue("GWF_TPCALC", aRetCalc[14])
		oModelGWF:LoadValue("GWF_TPTRIB", aRetCalc[21])

		If !lAuton
			
			oModelGWF:LoadValue("GWF_PCICMS", aRetCalc[2])
			oModelGWF:LoadValue("GWF_PCISS" , aRetCalc[3])

			If aRetCalc[1] == "1"
				oModelGWF:LoadValue("GWF_BASISS", 0)
				oModelGWF:LoadValue("GWF_BASICM", aRetCalc[19])
			Else
				oModelGWF:LoadValue("GWF_BASISS", aRetCalc[20])
				oModelGWF:LoadValue("GWF_BASICM", 0)
			EndIf

			oModelGWF:LoadValue("GWF_VLISS" , aRetCalc[17])
			oModelGWF:LoadValue("GWF_VLICMS", aRetCalc[18])

		EndIf
		oModelGWH:GoLine(nLineGWH2)
		While nLineGWH2 <= oModelGWH:Length() .And. oModelGWH:IsDeleted()
			nLineGWH2++
			oModelGWH:GoLine(nLineGWH2)
		EndDo
		oModelGWF:LoadValue("GWF_SEQTRE", oModelGWH:GetValue("GWH_TRECHO"))
		If Empty(oModelGWF:GetValue("GWF_ORIGEM")) .Or. oModelGWF:GetValue("GWF_ORIGEM") == "1"
			oModelGWF:LoadValue("GWF_ORIGEM", '2')
		EndIf

		//Rateio do Imposto para os componentes///

		If !lAuton

			If oModelGWF:GetValue("GWF_ADICIS") == "1"

				For nCount := 1 To oModelGWI:Length()

					oModelGWI:GoLine(nCount)

					If !oModelGWI:IsDeleted()

						If oModelGWI:GetValue("GWI_BASICM") == "1" .And. oModelGWI:GetValue("GWI_BASPIS") == "2"
							nBasePC += FwFldGet("GWI_VLFRET") / (1-(aRetCalc[2]/100))
						ElseIf oModelGWI:GetValue("GWI_BASICM") == "2" .And. oModelGWI:GetValue("GWI_BASPIS") == "2"
							nBasePC += FwFldGet("GWI_VLFRET")
						EndIf

					EndIf

				Next nCount

				oModelGWI:GoLine(nLineGWI)

			EndIf

			nBasePC := aRetCalc[16] - nBasePC
			
			If FwFldGet("GWF_IMPOST") == "1"
				If FwFldGet("GWF_ADICIS") == "1"
					If(s_ICMBAPI == "2")
						nBasePc := aRetCalc[20] - aRetCalc[17] - nvlicmrt
					EndIf
				Else
					If(s_ICMBAPI == "2")
						nBasePc := aRetCalc[15] - aRetCalc[17] - nvlicmrt
					EndIf
				EndIf
			Else
				If FwFldGet("GWF_ADICIS") == "1"
					If(s_ISSBAPI == "2")
						nBasePc := aRetCalc[20] - aRetCalc[17]
					EndIf
				Else
					If(s_ISSBAPI == "2")
						nBasePc := aRetCalc[20] - aRetCalc[17]
					EndIf
				EndIf
			EndIf

		    //Chamado TRRFNX - Cópia da regra de tributação Pis/Cofins do Documento de Frete
		    cParamRat := GetNewPar('MV_CRIRAT', '5')

		    If cParamRat == '5'
		    	GFEMsgErro("Parâmetro MV_CRIRAT (Critério de Rateio) não está cadastrado")
		    EndIf

		 	If cParamRat $ '1;4'

			 	For nCont := 1 To oModelGWH:GetQtdLine()

					oModelGWH:GoLine( nCont )

					If !(oModelGWH:IsDeleted(nCont))

						//Verificação para que caso o Parametro de Rateio seja por peso ou volume e os mesmos
						//venham zerados, seja atribuido a quantidade.
						
						dbSelectArea("GW8")
					    dbSetOrder(1)
					    dbSeek(xFilial("GW8")+oModelGWH:GetValue("GWH_CDTPDC")+oModelGWH:GetValue("GWH_EMISDC")+oModelGWH:GetValue("GWH_SERDC")+oModelGWH:GetValue("GWH_NRDC"))
					    While !Eof() .And. xFilial("GW8")+oModelGWH:GetValue("GWH_CDTPDC")+oModelGWH:GetValue("GWH_EMISDC")+oModelGWH:GetValue("GWH_SERDC")+oModelGWH:GetValue("GWH_NRDC") == GW8->GW8_FILIAL+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC

					    	If cParamRat == '1' //Peso

					        	If GW8->GW8_TRIBP == '1'
					        		If GW8->GW8_PESOR > GW8->GW8_PESOC
						        		nQtdPISCOF += GW8->GW8_PESOR
					        		Else
						        		nQtdPISCOF += GW8->GW8_PESOC
					        		EndIf
						    	EndIf

					    	ElseIf cParamRat == '3' //Volume

				    			If GW8->GW8_TRIBP == '1'
						    		nQtdPISCOF += GW8->GW8_VOLUME
						    	EndIf

					    	EndIf

							GW8->( dbSkip() )
					   	EndDo

					EndIf

				Next nCont

		 		If nQtdPISCOF == 0
					cParamRat := '4'
				Else
					//Zera a variavel para não influenciar no cálculo de PIS e Cofins
					nQtdPISCOF := 0
				EndIf

		 	EndIf


			For nCont := 1 To oModelGWH:GetQtdLine()

					oModelGWH:GoLine( nCont )

					If !(oModelGWH:IsDeleted(nCont))
						
						dbSelectArea("GW8")
					    dbSetOrder(1)
					    dbSeek(xFilial("GW8")+oModelGWH:GetValue("GWH_CDTPDC")+oModelGWH:GetValue("GWH_EMISDC")+oModelGWH:GetValue("GWH_SERDC")+oModelGWH:GetValue("GWH_NRDC"))
					    While !Eof() .And. xFilial("GW8")+oModelGWH:GetValue("GWH_CDTPDC")+oModelGWH:GetValue("GWH_EMISDC")+oModelGWH:GetValue("GWH_SERDC")+oModelGWH:GetValue("GWH_NRDC") == GW8->GW8_FILIAL+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC

						If GW8->GW8_TRIBP == '1'
				        	lTrechoPC := .T.
				        EndIf
				        If cParamRat == '1' //Peso

				        	If GW8->GW8_TRIBP== '1'
				        		If GW8->GW8_PESOR > GW8->GW8_PESOC
					        		nQtdPISCOF += GW8->GW8_PESOR
				        		Else
					        		nQtdPISCOF += GW8->GW8_PESOC
				        		EndIf
					    	EndIf

						   	If GW8->GW8_PESOR > GW8->GW8_PESOC
					    		nQtdTotal += GW8->GW8_PESOR
				    		Else
					    		nQtdTotal += GW8->GW8_PESOC
				    		EndIf

			    		ElseIf cParamRat == '2' //Valor

			    			If GW8->GW8_TRIBP== '1'
					    		nQtdPISCOF += GW8->GW8_VALOR
					    	EndIf

				    		nQtdTotal += GW8->GW8_VALOR

				    	ElseIf cParamRat == '4' //Quantidade

			    			If GW8->GW8_TRIBP== '1'
					    		nQtdPISCOF += GW8->GW8_QTDE
					    	EndIf

				    		nQtdTotal += GW8->GW8_QTDE

			    		ElseIf cParamRat == '3' //Volume

			    			If GW8->GW8_TRIBP== '1'
					    		nQtdPISCOF += GW8->GW8_VOLUME
					    	EndIf

				    		nQtdTotal += GW8->GW8_VOLUME

				    	EndIf
				    	dbSelectArea("GW8")
						DbSkip()
				    EndDo

				EndIf
			Next nCont
 
			nVlBasePIS := aRetCalc[23] //nBasePC * nQtdPISCOF / nQtdTotal
			nVlBaseCO  := aRetCalc[23] //nBasePC * nQtdPISCOF / nQtdTotal

			nVlPIS := GFETratDec((nVlBasePIS * (GetNewPar('MV_PCPIS' , 0) / 100)),0,.T.)
			nVlCOFINS	:= GFETratDec((nVlBaseCO  * (GetNewPar('MV_PCCOFI', 0) / 100)),0,.T.)

			If !lTrechoPC .And. nVlBasePIS == 0 .And. nVlBaseCO == 0
				oModelGWF:LoadValue("GWF_CRDPC", "2")
			Else
				oModelGWF:SetValue("GWF_BAPICO", nVlBaseCO)
				oModelGWF:SetValue("GWF_VLCOFI" , nVlCOFINS)
				oModelGWF:SetValue("GWF_VLPIS" , nVLPIS)
			EndIf

		Else

			oModelGWF:SetValue("GWF_ADICIS", "2")

		EndIf

		//Exibe os valores em tela
		aCalcResult := {}
 		cCriterio := oModelGWF:GetValue("GWF_CRIRAT")
		If Empty(cCriterio) .Or. !(cCriterio $ '1234')
			cCriterio := '1'
		EndIf
		
		For nCount := 1 To oModelGWI:Length()

			oModelGWI:GoLine(nCount)

			If !oModelGWI:IsDeleted()

				If oModelGWI:GetValue("GWI_BASICM") == "1" .and. aRetCalc[1] == "1" .And. !lAuton
					nTotalCalc += ((oModelGWI:GetValue("GWI_VLFRET") / aRetCalc[22]) * aRetCalc[19])
				Else
					nTotalCalc += oModelGWI:GetValue("GWI_VLFRET")
				EndIf

			EndIf

		Next nCount

		For nX := 1 To oModelGWH:Length()
			If !oModelGWH:IsDeleted(nX)
				aDoc := {xFilial("GW1"),;
							oModelGWH:GetValue("GWH_CDTPDC",nX),;
							oModelGWH:GetValue("GWH_EMISDC",nX),;
							oModelGWH:GetValue("GWH_SERDC" ,nX),;
							oModelGWH:GetValue("GWH_NRDC"  ,nX)}
				aRet := GetDatCrit(aClone(aDoc),cCriterio)
				aAdd(aDoc,aRet[1])
				aAdd(aDoc,aRet[2])
				aAdd(aDocs,aClone(aDoc))
				aSomaCrit[1] += aRet[1]
				aSomaCrit[2] += aRet[2]
			EndIf
		Next nX
		
		If aSomaCrit[2] > aSomaCrit[1]
			nTotalCrit := aSomaCrit[2]
			lPesoCub := .T.
		Else
			nTotalCrit := aSomaCrit[1]
			lPesoCub := .F.
		EndIf
		
		If oModelGWF:GetValue("GWF_QTDCAL") == '2' .And. oModelGWF:GetValue("GWF_IDFRVI") == '1' .And. nDcValid > 1
			aEntregas := GF50AGRENT(aDocs,oModelGWF:GetValue("GWF_TRANSP"),AllTrim(oModelGWF:GetValue("GWF_SEQTRE")))
		Else
			aEntregas := { {  } }
			For nX := 1 To Len(aDocs)
				aLinha := Array(14)
				aLinha[1]  := aDocs[nX,1]
				aLinha[2]  := aDocs[nX,2]
				aLinha[3]  := aDocs[nX,3]
				aLinha[4]  := aDocs[nX,4]
				aLinha[5]  := aDocs[nX,5]
				aLinha[8]  := oModelGWF:GetValue('GWF_EMIREM')
				aLinha[9]  := oModelGWF:GetValue('GWF_EMIDES')
				aLinha[13] := oModelGWF:GetValue('GWF_CIDORI')
				aLinha[14] := oModelGWF:GetValue('GWF_CIDDES')
				
				aAdd(aEntregas[1],aClone(aLinha))
			Next nX
		EndIf
		
		
		For nX := 1 To Len(aEntregas)
			aAdd(aCalcxCrit,0)
			For nY := 1 To Len(aEntregas[nX])
				nZ := aScan(aDocs,{|x|x[1] == aEntregas[nX][nY][1] .And.;
									  x[2] == aEntregas[nX][nY][2] .And.;
									  x[3] == aEntregas[nX][nY][3] .And.;
									  x[4] == aEntregas[nX][nY][4] .And.;
									  x[5] == aEntregas[nX][nY][5]})
				If nTotalCrit != 0
					If lPesoCub					  
						aCalcxCrit[nX] += aDocs[nZ][7]
					Else
						aCalcxCrit[nX] += aDocs[nZ][6]
					EndIf
				Else
					aCalcxCrit[nX] += 1
				EndIf
			Next nY
		Next nX
		
		If nTotalCrit == 0
			nTotalCrit := nDcValid
		EndIf
		
		For nX := 1 To oModelGWH:Length()
			oModelGWH:GoLine(nX)
			If !oModelGWH:IsDeleted()
				For nY := 1 To Len(aEntregas)
					If aScan(aEntregas[nY],{|x|	x[1] == xFilial("GW1") .And. ;
												x[2] == oModelGWH:GetValue("GWH_CDTPDC") .And. ;
												x[3] == oModelGWH:GetValue("GWH_EMISDC") .And. ;
												x[4] == oModelGWH:GetValue("GWH_SERDC" ) .And. ;
												x[5] == oModelGWH:GetValue("GWH_NRDC"  )}) != 0
						
						If Len(aCalcXEntr) < nY
							nZerou := 0
							nComps := 0
							
							If Empty(aCalcXEntr)
								
								aAdd(aCalcXEntr, oModelGWF:GetValue("GWF_NRCALC"))
								
								aGWFCopy :=  GFECPMDDAT( oModelGWF )
								
								For nZ := 1 To oModelGWI:Length()
									oModelGWI:GoLine(nZ)
									If !oModelGWI:IsDeleted()
										aAdd(aGWICopy,GFECPMDDAT(oModelGWI ))
									EndIf
								Next nZ
								
							Else
								aAdd(aCalcXEntr, GetSxeNum("GWF","GWF_NRCALC") )
							EndIf
							
							aGWFClone := aClone(aGWFCopy)
							aGWIClone := aClone(aGWICopy)
							
							GFEALTDAT(aGWFClone,{	{'GWF_FILIAL', xFilial('GWF')},;
													{'GWF_NRCALC', aCalcXEntr[nY]},;
													{'GWF_EMIREM', aEntregas[nY][1][8]},;
													{'GWF_EMIDES', aEntregas[nY][1][9]},;
													{'GWF_CIDORI', aEntregas[nY][1][13]},;
													{'GWF_CIDDES', aEntregas[nY][1][14]},;
													{'GWF_BAPICO', NoRound(GFEGETDAT(aGWFClone,"GWF_BAPICO") * ( aCalcxCrit[nY] / nTotalCrit ) , 2)},;
													{'GWF_VLCOFI', NoRound(GFEGETDAT(aGWFClone,"GWF_VLCOFI") * ( aCalcxCrit[nY] / nTotalCrit ) , 2)},;
													{'GWF_VLPIS' , NoRound(GFEGETDAT(aGWFClone,"GWF_VLPIS" ) * ( aCalcxCrit[nY] / nTotalCrit ) , 2)},;
													{'GWF_BASISS', NoRound(GFEGETDAT(aGWFClone,"GWF_BASISS") * ( aCalcxCrit[nY] / nTotalCrit ) , 2)},;
													{'GWF_BASICM', NoRound(GFEGETDAT(aGWFClone,"GWF_BASICM") * ( aCalcxCrit[nY] / nTotalCrit ) , 2)},;
													{'GWF_VLISS' , NoRound(GFEGETDAT(aGWFClone,"GWF_VLISS" ) * ( aCalcxCrit[nY] / nTotalCrit ) , 2)},;
													{'GWF_VLICMS', NoRound(GFEGETDAT(aGWFClone,"GWF_VLICMS") * ( aCalcxCrit[nY] / nTotalCrit ) , 2)};
													})
							
							For nZ := 1 To Len(aGWIClone)
								nComps++
								nValComp := NoRound(GFEGETDAT(aGWIClone[nZ],"GWI_VLFRET") * ( aCalcxCrit[nY] / nTotalCrit ) , 2)
								
								If oModelGWI:GetValue("GWI_BASICM") == "1" .and. aRetCalc[1] == "1" .And. !lAuton
									nValComp := NoRound((nValComp / aRetCalc[22]) * aRetCalc[19],2)
								EndIf
								
								If nValComp == 0
									nZerou++
								Else
									nTotalCalc -= nValComp											
								EndIf
								
								If aMaiorVlr[2] <= nValComp
									aMaiorVlr[1] := {nY,nZ}
									aMaiorVlr[2] := nValComp
								EndIf
								
								GFEALTDAT(aGWIClone[nZ],{{'GWI_FILIAL', xFilial('GWI')},{"GWI_NRCALC",aCalcXEntr[nY]},{"GWI_VLFRET",nValComp}})
								
							Next nZ
							
							aAdd(aCalcResult,{aClone(aGWFClone), aClone(aGWIClone) , {} })
							
							If nComps == nZerou
								nTotalCalc -= 0.01
								aAdd(aCalcsZero,Len(aCalcResult))
							EndIf
							
						EndIf
						aGWHClone := GFECPMDDAT(oModelGWH )
						GFEALTDAT(aGWHClone,{	{'GWH_FILIAL', xFilial('GWH')},;
												{'GWH_NRCALC', aCalcXEntr[nY]}})
						aAdd(aCalcResult[nY,3],aClone(aGWHClone))
						
						Exit // Um documento não estará em duas entregas.
					EndIf
				Next nY
			EndIf
		Next nX
		
		If !Empty(aMaiorVlr[1]) // Ajuste de correção de valor.
			
			If nTotalCalc != 0
				nTotalCalc := NoRound(nTotalCalc,2)
				GFEALTDAT(aCalcResult[aMaiorVlr[1,1],2,aMaiorVlr[1,2]],{{"GWI_VLFRET",GFEGETDAT(aCalcResult[aMaiorVlr[1,1],2,aMaiorVlr[1,2]],"GWI_VLFRET") + nTotalCalc}})
				npBAPICO := 0
				npBASISS := 0
				npBASICM := 0
				nBAPICO := GFEGETDAT(aCalcResult[aMaiorVlr[1,1],1],"GWF_BAPICO")
				nBASISS := GFEGETDAT(aCalcResult[aMaiorVlr[1,1],1],"GWF_BASISS")
				nBASICM := GFEGETDAT(aCalcResult[aMaiorVlr[1,1],1],"GWF_BASICM")
				
				If nBAPICO != 0
					npBAPICO := (nBAPICO + nTotalCalc) / nBAPICO
					nBAPICO += nTotalCalc
				EndIf
				
				If nBASISS != 0
					npBASISS := (nBASISS + nTotalCalc) / nBASISS
					nBASISS += nTotalCalc
				EndIf
				
				If nBASICM != 0
					npBASICM := (nBASICM + nTotalCalc) / nBASICM
					nBASICM += nTotalCalc
				EndIf
				GFEALTDAT(aCalcResult[aMaiorVlr[1,1],1],{{'GWF_BAPICO', NoRound(nBAPICO , 2)},;
													{'GWF_VLCOFI', NoRound(GFEGETDAT(aCalcResult[aMaiorVlr[1,1],1],"GWF_VLCOFI") * npBAPICO, 2)},;
													{'GWF_VLPIS' , NoRound(GFEGETDAT(aCalcResult[aMaiorVlr[1,1],1],"GWF_VLPIS" ) * npBAPICO, 2)},;
													{'GWF_BASISS', NoRound(nBASISS , 2)},;
													{'GWF_BASICM', NoRound(nBASICM , 2)},;
													{'GWF_VLISS' , NoRound(GFEGETDAT(aCalcResult[aMaiorVlr[1,1],1],"GWF_VLISS" ) * npBASISS, 2)},;
													{'GWF_VLICMS', NoRound(GFEGETDAT(aCalcResult[aMaiorVlr[1,1],1],"GWF_VLICMS") * npBASICM , 2)};
													})
				
			EndIf
			
			For nX := 1 To Len(aCalcsZero)
				
				For nZ := 1 To Len(aCalcResult[aCalcsZero[nX],2])
					If GFEGETDAT(aCalcResult[aCalcsZero[nX],2,nZ],"GWI_CDCOMP") ==  GFEGETDAT(aCalcResult[aCalcsZero[nX],2,aMaiorVlr[1,2]],"GWI_CDCOMP")
						GFEALTDAT(aCalcResult[aCalcsZero[nX],2,nZ],{{"GWI_VLFRET",0.01}})
						npBAPICO := 0
						npBASISS := 0
						npBASICM := 0
						nBAPICO := GFEGETDAT(aCalcResult[aCalcsZero[nX],1],"GWF_BAPICO")
						nBASISS := GFEGETDAT(aCalcResult[aCalcsZero[nX],1],"GWF_BASISS")
						nBASICM := GFEGETDAT(aCalcResult[aCalcsZero[nX],1],"GWF_BASICM")
						
						If nBAPICO != 0
							npBAPICO := (nBAPICO + nTotalCalc) / nBAPICO
							nBAPICO += nTotalCalc
						EndIf
						
						If nBASISS != 0
							npBASISS := (nBASISS + nTotalCalc) / nBASISS
							nBASISS += nTotalCalc
						EndIf
						
						If nBASICM != 0
							npBASICM := (nBASICM + nTotalCalc) / nBASICM
							nBASICM += nTotalCalc
						EndIf
						GFEALTDAT(aCalcResult[aCalcsZero[nX],1],{{'GWF_BAPICO', NoRound(nBAPICO , 2)},;
															{'GWF_VLCOFI', NoRound(GFEGETDAT(aCalcResult[aCalcsZero[nX],1],"GWF_VLCOFI") * npBAPICO, 2)},;
															{'GWF_VLPIS' , NoRound(GFEGETDAT(aCalcResult[aCalcsZero[nX],1],"GWF_VLPIS" ) * npBAPICO, 2)},;
															{'GWF_BASISS', NoRound(nBASISS , 2)},;
															{'GWF_BASICM', NoRound(nBASICM , 2)},;
															{'GWF_VLISS' , NoRound(GFEGETDAT(aCalcResult[aCalcsZero[nX],1],"GWF_VLISS" ) * npBASISS, 2)},;
															{'GWF_VLICMS', NoRound(GFEGETDAT(aCalcResult[aCalcsZero[nX],1],"GWF_VLICMS") * npBASICM , 2)};
															})
					EndIf
				Next nZ
				
			Next nX
			
		EndIf
		
		For nX := 1 To Len(aCalcxCrit)
			aAdd(aCalcxComb, NoRound( aRetCalc[15] * ( aCalcxCrit[nX] / nTotalCrit ) , 2) )
		Next nX
		
		If !lCalcCot .And. !GFEA084LD(aCalcxComb)
			For nX := 1 To Len(aCalcxCrit) - 1
				ROLLBACKSXE()
			Next nX
			Help( ,, 'HELP',, STR0046, 1, 0) //"Formulário não foi salvo."
			Return .F.
		EndIf
			

		For nCount := 1 To Len(aDelCalc)

			GFEDelCalc(aDelCalc[nCount],,.T.)

		Next nCount

		If !lAuton

			//Altera os valores para os componentes
			For nCount := 1 To oModelGWI:Length()

				oModelGWI:GoLine(nCount)

				If !oModelGWI:IsDeleted()

					If oModelGWI:GetValue("GWI_BASICM") == "1" .and. aRetCalc[1] == "1"
						oModelGWI:LoadValue("GWI_VLFRET", (oModelGWI:GetValue("GWI_VLFRET") / aRetCalc[22]) * aRetCalc[19])
					EndIf

				EndIf

			Next nCount

			oModelGWI:GoLine(nLineGWI)

		EndIf

	ElseIf nOp == MODEL_OPERATION_DELETE
		oRetValid 	:= GFEXFBB():New()
		cDelNrRom 	:= oModelGWF:GetValue("GWF_NRROM")
		cOrigem   	:= oModelGWF:GetValue("GWF_ORIGEM")
		cCalc 	   	:= oModelGWF:GetValue("GWF_NRCALC")
		cDelTpCalc 	:= oModelGWF:GetValue("GWF_TPCALC")
		cAliasGWF  	:= GetNextAlias()
		
		cQuery := "SELECT GWF_FILIAL, GWF_NRCALC, GWF_ORIGEM, GWF_NRROM"
		cQuery +=  " FROM " + RetSqlName("GWF") 
		cQuery +=  " WHERE GWF_NRROM = '"+ cDelNrRom  +"'"
		cQuery +=  " AND GWF_FILIAL = '" + xFilial("GWF") + "'"
		cQuery +=  " AND D_E_L_E_T_ = ' '"
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)),cAliasGWF, .F., .T.)

		(cAliasGWF)->( dbGoTop() )
		While !(cAliasGWF)->(Eof())
			oRetValid:setNrCalc((cAliasGWF)->GWF_NRCALC)
			oRetValid:setOrigem((cAliasGWF)->GWF_ORIGEM)
			oRetValid:setVldOrigem(.F.)
			If oRetValid:getOrigem() != "4"
				oRetValid:Validar()
				If !oRetValid:getStatus() .OR. cOrigem == "4" .Or. oRetValid:getOrigem() != "2"
					aCalcDel := ARRAY(0)
					EXIT
				EndIf
				aAdd(aCalcDel,oRetValid:getNrCalc())
			EndIf
			(cAliasGWF)->( dbSkip() )
		EndDo
		(cAliasGWF)->(dbCloseArea() )

		If LEN(aCalcDel) > 1 .AND. msgyesno("Deseja desfazer os demais cálculos combinados pertencentes ao mesmo romaneio deste cálculo?")
			GFEDelCalc(,,.T.,aCalcDel)
			oRetValid:Destroy()
			aCalcDel := ARRAY(0)
		Else
			oRetValid:ClearData()
			oRetValid:setNrCalc(cCalc)
			oRetValid:setVldOrigem(.F.)
			oRetValid:Validar()
			If !oRetValid:getStatus()
				Help( ,, 'HELP',,oRetValid:getMensagem(), 1, 0)
				oRetValid:Destroy()
				Return	.F.
			EndIf
			If !IsBlind() .And. cOrigem == "4" .And. !MsgYesNo("Este cálculo foi simulado pelo ERP. Deseja realmente excluí-lo?")
				Help( ,, 'HELP',,"Cancelado pelo usuário.", 1, 0)
				oRetValid:Destroy() 
				Return .F.
			EndIf 	
			GFEDelCalc(oRetValid:getNrCalc(),,.T.)
			oRetValid:Destroy()
		EndIf
		
		If cDelTpCalc != "2" .And. cDelTpCalc != "3"
			GWN->( dbSetOrder(1) )
			If GWN->( dbSeek(xFilial("GWN") + cDelNrRom))
				RecLock("GWN", .F.)
					GWN->GWN_SIT    := "1"
					GWN->GWN_CALC   := "4"
					GWN->GWN_MTCALC := ""
	        		GWN->GWN_DTCALC := CToD("  /  /    ")
	        		GWN->GWN_HRCALC := ""
	        		GWN->GWN_DTSAI  := CToD("  /  /    ")
	        		GWN->GWN_HRSAI  := ""
	        		If GWN->GWN_AGRUP == "1"
	        			GWN->GWN_AGRUP := "2"
	      	  		EndIf
				MsUnLock("GWN")
			EndIf
		EndIf
	EndIf

	IF GFXCP12117("GW1_SITFRE") .And. SuperGetMV('MV_INTFRE',.F.,'1') == '2'

		GW1->(dbSetOrder(1))
		oModelGWH:GoLine(nLineGWH)
		For nCount := 1 To oModelGWH:Length()
	
			oModelGWH:GoLine(nCount)
	
			If !oModelGWH:IsDeleted()
				If GW1->(dbSeek(xFilial("GW1") + ; 
								oModelGWH:GetValue("GWH_CDTPDC", nCount) + ;
								oModelGWH:GetValue("GWH_EMISDC", nCount) + ;
							 	oModelGWH:GetValue("GWH_SERDC", nCount) + ;
							 	oModelGWH:GetValue("GWH_NRDC", nCount)) )
					
					//GW1->GW1_SITFRE - 1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao;6=Nao se Aplica
					//GW1->GW1_ORIGEM - 1=Usuario;2=ERP;3=SIGATMS;9=Outros
					If GW1->GW1_SITFRE != '6' .And. GW1->GW1_ORIGEM == '2'
						RecLock("GW1", .F.)
							GW1->GW1_SITFRE := "2"
							GW1->GW1_MOTFRE := "GFEA084 - Inclusao de Frete Combinado"
							GW1->GW1_DTFRE := Date()
						GW1->(MsUnlock()) 
					EndIf
				EndIf
			EndIf
		Next nCount
	EndIf
Return .T.
//-------------------------------------------------------------------

Function GFEA084ATU(oModel)
//Altera o Romaneio para calculado
//-------------------------------------------------------------------
	Local nOp       	:= oModel:GetOperation()
	Local oModelGWH 	:= oModel:GetModel("GFEA084_GWH")
	Local nContGWU  	:= 0
	Local nContGWF	:= 0
	Local cFilGW1		:= ""
	Local cNrRom		:= ""
	
 	If nOp != MODEL_OPERATION_DELETE
		// Realiza a busca de todos os trechos que fazem parte do romaneio
		dbSelectArea("GWH")
		GWH->( dbSetOrder(2) )
		If GWH->( dbSeek(xFilial("GWH") + oModelGWH:GetValue("GWH_CDTPDC") + oModelGWH:GetValue("GWH_EMISDC") + oModelGWH:GetValue("GWH_SERDC") + oModelGWH:GetValue("GWH_NRDC")) )
			dbSelectArea("GW1")
			GW1->( dbSetOrder(1) )
			If GW1->( dbSeek(xFilial("GW1") + oModelGWH:GetValue("GWH_CDTPDC", 1) + oModelGWH:GetValue("GWH_EMISDC", 1) + ;
            oModelGWH:GetValue("GWH_SERDC", 1) + oModelGWH:GetValue("GWH_NRDC", 1)) )
				cFilGW1 := GW1->GW1_FILIAL
				cNrRom  := GW1->GW1_NRROM
			EndIf
		EndIf
		
		nContGWU := 0
		nContGWF := 0
		
		dbSelectArea("GW1")
		GW1->(dbSetOrder(9))
		GW1->(dbSeek(cFilGW1 + cNrRom))
		While !GW1->(Eof()) .And. (GW1->GW1_FILIAL + GW1->GW1_NRROM == cFilGW1 + cNrRom)
			dbSelectArea("GWU")
			GWU->(dbSetOrder(1))
			GWU->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
			While(!GWU->(Eof()) .And. (GWU->GWU_FILIAL + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC ==;
								   		   GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
				
				If GWU->GWU_PAGAR == "1"
					nContGWU++
				EndIf
				
				GWU->(dbSkip())
			EndDo
					
			dbSelectArea("GWH")
			GWH->(dbSetOrder(2))
			GWH->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
			While(!GWH->(Eof()) .And. (GWH->GWH_FILIAL + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC ==;
										   GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC))
				nContGWF++
					
				GWH->(dbSkip())
			EndDo
						
			GW1->(dbSkip())
		EndDo
		
		// Verifica se existe cálculos para todos os trechos dos documentos de carga
		If nContGWU == nContGWF 
			dbSelectArea("GWN")
			GWN->( dbSetOrder(1) )
			If GWN->( dbSeek(cFilGW1 + cNrRom) )
				// Troca a situação do romaneio para "Calculado com sucesso"              		
				RecLock("GWN", .F.)
					GWN->GWN_CALC   := "1"
					GWN->GWN_MTCALC := ""
					GWN->GWN_DTCALC := dDataBase
					GWN->GWN_HRCALC := Time()
				MsUnLock("GWN")
          	EndIf
       EndIf
    EndIf

Return .T.

//-------------------------------------------------------------------
// Cálculo combinado
Function GFEA084CLC(oModel)

	Local oModelGWI := oModel:GetModel("GFEA084_GWI")
	Local oModelGWH := oModel:GetModel("GFEA084_GWH")
	Local cTrecho
	Local aRetCalc[23]
	Local aRetIcm
	Local cApuISS

	//Variáveis para guardar os valores que serão inseridos no array
	Local cCidOri
	Local cCidDest

	//Variável auxiliar de áreas. Para pesquisar trecho anterior e depois voltar para o atual
	Local aArAuxGWU

	//Variável da linha atual do grid de componentes
	Local nLineGWI := oModelGWI:GetLine()
	Local nCountGWI

	//Base do ICMS
	Local nBaseICMS := 0

	Local lAuton
	Local lCalcCot := IsInCallStack("GFEInsGWF")
	Local nLineGWH := 1
	
	oModelGWH:GoLine(nLineGWH)
	While nLineGWH <= oModelGWH:Length() .And. oModelGWH:IsDeleted()
		nLineGWH++
		oModelGWH:GoLine(nLineGWH)
	EndDo
	
	/*
	aRetCalc[1] Tipo Imposto
	aRetCalc[2] Percentual ICMS
	aRetCalc[3] Percentual ISS
	aRetCalc[4] Remetente
	aRetCalc[5] Destinatario
	aRetCalc[6] Cidade Origem
	aRetCalc[7] Cidade Destino
	aRetCalc[8] Redespachante
	aRetCalc[9] Transportador
	aRetCalc[10] Pagador
	aRetCalc[11] Tipo Frete
	aRetCalc[12] Número Romaneio
	aRetCalc[13] Finalidade
	aRetCalc[14] Tipo Cálculo
	aRetCalc[15] Valor Combinado
	aRetCalc[16] Valor Total
	aRetCalc[17] Valor ISS
	aRetCalc[18] Valor ICMS
	aRetCalc[19] BASE ICMS
	aRetCalc[20] BASE ISS
	aRetCalc[21] Tipo de tributação
	aRetCalc[22] Base total do ICMS
	aRetCalc[23] Base PIS/COFINS*/

	AFill(aRetCalc, "")
	aRetCalc[2]  := 0
	aRetCalc[3]  := 0
	AFill(aRetCalc, 0, 15, 20)
	aRetCalc[22] := 0
	
	If oModelGWH:IsDeleted()
		Return aRetCalc
	EndIf
	
	cTrecho := oModelGWH:GetValue("GWH_TRECHO")

	//O preenchimento do array de valores será de acordo com o primeiro Documento de Carga não deletado
	dbSelectArea("GW1")
	GW1->( dbSetOrder(1) )
	If GW1->( dbSeek(xFilial("GW1") + oModelGWH:GetValue("GWH_CDTPDC") + oModelGWH:GetValue("GWH_EMISDC") + ;
					 oModelGWH:GetValue("GWH_SERDC") + oModelGWH:GetValue("GWH_NRDC")) )

		dbSelectArea("GWU")
		GWU->( dbSetOrder(1) )
		If GWU->( dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + cTrecho) )

			dbSelectArea("GW8")
			GW8->( dbSetOrder(1) )
			If GW8->( dbSeek( xFilial("GW8") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) )

				lAuton := (Posicione("GU3", 1, xFilial("GU3") + GWU->GWU_CDTRP, "GU3_AUTON") == "1" )

				//Selecionando a cidade origem e destino e o transportador
				If cTrecho == "01"

					cCidOri  := Posicione("GU3", 1, xFilial("GU3") + GW1->GW1_CDREM, "GU3_NRCID")

					//Testar campo da GW1 para a 'cidade de entrega'? Não deveria ser no ultimo trecho apenas?
					cCidDest := GWU->GWU_NRCIDD

					//Transportador
					If lCalcCot .And. Empty( GW1->GW1_NRROM)
						aRetCalc[9] := Posicione("GWU", 1, xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + cTrecho, "GWU_CDTRP")
					Else
						aRetCalc[9] := Posicione("GWN", 1, xFilial("GWN") + GW1->GW1_NRROM, "GWN_CDTRP")
						If Empty(aRetCalc[9])
							aRetCalc[9] := Posicione("GWU", 1, xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + cTrecho, "GWU_CDTRP")
						EndIf
					EndIf
					//Tipo de Cálculo = Normal
					aRetCalc[14] := "1"

				Else

					aArAuxGWU := GWU->( GetArea() )

					dbSelectArea("GWU")
					GWU->( dbSetOrder(1) )
					If GWU->( dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + StrZero(Val(cTrecho) - 1, 2)) )

						cCidOri := GWU->GWU_NRCIDD

					EndIf

					RestArea(aArAuxGWU)

					cCidDest := GWU->GWU_NRCIDD

					//Transportador
					aRetCalc[9] := GWU->GWU_CDTRP

					//Tipo de Cálculo = Redespacho
					aRetCalc[14] := "6"

				EndIf

				//Atibrui os valores de Rementente e Destinatário
				aRetCalc[4] := GW1->GW1_CDREM
				aRetCalc[5] := GW1->GW1_CDDEST

				//Atribui o valor da Cidade de Origem e Destino
				aRetCalc[6] := cCidOri
				aRetCalc[7] := cCidDest

				//Definindo os valores do ICMS ou ISS
				If cCidOri != cCidDest

					aRetCalc[1] := "1"
					aRetIcm := GFEFnIcms(GWU->GWU_CDTRP, ;
										 GW1->GW1_CDREM, ;
										 GW1->GW1_CDDEST, ;
										 cCidOri, ;
										 cCidDest, ;
										 GW1->GW1_USO, ;
										 GW8->GW8_TPITEM, ;
										 GW8->GW8_CDCLFR, ;
										 GW1->GW1_ICMSDC, ;
										 Posicione("GWN", 1, xFilial("GWN") + GW1->GW1_NRROM, "GWN_CDTPOP"))

					aRetCalc[2]  := aRetIcm[1]
					aRetCalc[21] := aRetIcm[2]

				Else

					aRetCalc[1] := "2"
					If empty(POSICIONE("GU3",1,XFILIAL("GU3")+GWU->GWU_CDTRP,"GU3_PCISS"))
						aRetCalc[3] := Posicione("GU7", 1, xFilial("GU7") + cCidOri, "GU7_PCISS") //Busca a aliquota no cadastro de cidades
					else 
						aRetCalc[3] := (POSICIONE("GU3",1,XFILIAL("GU3")+GWU->GWU_CDTRP,"GU3_PCISS"))
					endif 
				EndIf

				//Definindo a finalidade do Cálculo
				If Posicione("GU3", 1, xFilial("GU3") + aRetCalc[9], "GU3_AUTON") == "1"
					aRetCalc[13] := "3"	// Contrato com Autonomo
				Else
					If cCidOri != cCidDest
						aRetCalc[13] := "1"	// Conhecimento de Carga (CTRC)
					Else
						aRetCalc[13] := "2"	// Nota Fiscal de Servico (NFS)
					EndIf
				EndIf

				//Emitente que pagará o frete
				If (aRetCalc[11] := GW1->GW1_TPFRET) $ "12"
					aRetCalc[10] := GW1->GW1_CDREM
				Else
					aRetCalc[10] := GW1->GW1_CDDEST
				EndIf

				aArAuxGWU := GWU->( GetArea() )

				//Redespachante
				dbSelectArea("GWU")
				GWU->( dbSetOrder(1) )
				If GWU->( dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + StrZero(Val(cTrecho) + 1, 2)) )
					aRetCalc[8] := GWU->GWU_CDTRP
				EndIf

				RestArea(aArAuxGWU)

				//Romaneio do Cálculo
				aRetCalc[12] := GW1->GW1_NRROM
				
				//Somar valor total do Frete
				For nCountGWI := 1 To oModelGWI:Length()

					oModelGWI:GoLine(nCountGWI)

					If !oModelGWI:IsDeleted()

						If oModelGWI:GetValue("GWI_BASICM") == "1"
							nBaseICMS    += FwFldGet("GWI_VLFRET")
							aRetCalc[22] += FwFldGet("GWI_VLFRET")
						EndIf

						If oModelGWI:GetValue("GWI_BASPIS") == "1"
							//Base PIS/COFINS
							aRetCalc[23] += FwFldGet("GWI_VLFRET")
						EndIf

						//Valor Combinado
						aRetCalc[15] += FwFldGet("GWI_VLFRET")

					EndIf

				Next nCountGWI

				oModelGWI:GoLine(nLineGWI)

				If !lAuton

					//Verifica se adiciona ou não ICMS/ISS
					If FwFldGet("GWF_ADICIS") == "1" //Adiciona

						If aRetCalc[1] == "1" //ICMS
							aRetCalc[19] := nBaseICms
							nBaseICms    := (nBaseICms / (1-(aRetCalc[2]/100))) - nBaseICms
							aRetCalc[19] += nBaseICms
							aRetCalc[16] := aRetCalc[15]
							aRetCalc[16] += nBaseICms
							aRetCalc[18] := aRetCalc[16] - aRetCalc[15]
						Else //ISS
							aRetCalc[20] := (nBaseICms / (1-(aRetCalc[3]/100)))
							aRetCalc[17] := (aRetCalc[20] * aRetCalc[3]) /100
							aRetCalc[16] := aRetCalc[15] + aRetCalc[17]
						EndIf

					Else //Não Adiciona

						If aRetCalc[1] == "1" //ICMS
							aRetCalc[16] := aRetCalc[15]
							aRetCalc[19] := nBaseICms
							aRetCalc[18] := nBaseICms * (aRetCalc[2]/100)
						Else //ISS
							aRetCalc[17] := (aRetCalc[15] * aRetCalc[3]) /100
							aRetCalc[16] := aRetCalc[15]
							aRetCalc[20] := nBaseICms
						EndIf

					EndIf

					If aRetCalc[1] == "2"

						If aRetCalc[17] > 0

							cApuISS := Posicione("GU3", 1, xFilial("GU3") + aRetCalc[9], "GU3_APUISS")

							If cApuISS == "1"
								aRetCalc[21] := "1"
							ElseIf cApuISS == "2"
								aRetCalc[21] := "3"
							EndIf
						Else
							aRetCalc[21] := "2"
						EndIf

					EndIf

				Else

					aRetCalc[16] := aRetCalc[15]
					aRetCalc[21] := "6"

				EndIf

			EndIf

		EndIf

	EndIf

Return aRetCalc

//-------------------------------------------------------------------

Static Function GFEA084CON(nVlComb, nVlTotal)

	Local oDlg
	Local nAlt      := 300
	Local nLrg      := 890
	Local cDsTransp := ""
	Local cTpCalc   := ""
	Local cTpFret   := ""
	Local cTpTrib   := ""
	Local cAdIcms   := ""
	Local nRedIcms  := FwFldGet("GWF_PCREIC")
	Local nBasIcms  := FwFldGet("GWF_BASICM")
	Local nBasIss   := FwFldGet("GWF_BASISS")
	Local nBaPiCo   := FwFldGet("GWF_BAPICO")
	Local nPcIcms   := FwFldGet("GWF_PCICMS")
	Local nPcIss    := FwFldGet("GWF_PCISS" )
	Local nVlPis    := FwFldGet("GWF_VLPIS" )
	Local nVlIcms   := FwFldGet("GWF_VLICMS")
	Local nVlIss    := FwFldGet("GWF_VLISS" )
	Local nVlCofins := FwFldGet("GWF_VLCOFI")
	Local nvlicmrt := FwFldGet("GWF_ICMRET")
	Local lRet := .F.

	//--------------------------
	// Montagem da tela
	//--------------------------
	Define MsDialog oDlg Title STR0059 From 00,00 To nAlt,nLrg Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel //"Confirmação Frete Combinado"
	oDlg:lEscClose := .F.

	oPnlA := tPanel():New(00,00,,oDlg,,,,,,150,120,.F.,.F.)
		oPnlA:Align := CONTROL_ALIGN_TOP

	oPnlB := tPanel():New(00,00,,oDlg,,,,,,30,40,.F.,.F.)
		oPnlB:Align := CONTROL_ALIGN_ALLCLIENT
		oFont12c := TFont():New('Arial',,-12,,.T.)

		cDsTransp := Posicione("GU3",1,xFilial("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")

	    If FwFldGet("GWF_TPCALC") == "1"
			cTpCalc := STR0060 //"Normal"
		ElseIf FwFldGet("GWF_TPCALC") == "6"
			cTpCalc := STR0061 //"Redespacho"
		EndIf

		If FwFldGet("GWF_TPFRET") == "1"
			cTpFret := STR0062 //"CIF"
		ElseIf FwFldGet("GWF_TPFRET") == "2"
			cTpFret := STR0063 //"CIF Redesp."
		ElseIf FwFldGet("GWF_TPFRET") == "3"
			cTpFret := STR0064 //"FOB"
		ElseIf FwFldGet("GWF_TPFRET") == "4"
			cTpFret := STR0065 //"FOB Redesp."
		ElseIf FwFldGet("GWF_TPFRET") == "5"
			cTpFret := STR0066 //"Consignado"
		ElseIf FwFldGet("GWF_TPFRET") == "6"
			cTpFret := STR0067 //"Consignado Redesp."
		EndIf

		If FwFldGet("GWF_TPTRIB") == "1"
			cTpTrib := STR0068 //"Tributado"
		ElseIf FwFldGet("GWF_TPTRIB") == "2"
			cTpTrib := STR0069 //"Não Tributado"
		ElseIf FwFldGet("GWF_TPTRIB") == "3"
			cTpTrib := STR0070 //"Subs. Tributaria"
		ElseIf FwFldGet("GWF_TPTRIB") == "4"
			cTpTrib := STR0071 //"Diferido"
		ElseIf FwFldGet("GWF_TPTRIB") == "5"
			cTpTrib := STR0072 //"Isento"
		ElseIf FwFldGet("GWF_TPTRIB") == "6"
			cTpTrib := STR0073 //"Outros"
		EndIf

		If FwFldGet("GWF_ADICIS") == "1"
			cAdIcms := STR0074 //"Sim"
		Else
			cAdIcms := STR0075 //"Não"
		EndIf

		//---------------------------------------------------------------------------------------
		@ 12,25  Say STR0076   Of oPnlA COLOR CLR_BLACK Pixel //"Transportador: "
		@ 10,62  MSGET FwFldGet("GWF_TRANSP")  Picture "@!" Of oPnlA When .F.   Pixel
		@10,116  MSGET cDsTransp Picture "@!" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 27,31  Say STR0077 	 Of oPnlA COLOR CLR_BLACK Pixel //"Tipo Cálculo: "
		@ 25,62  MSGET cTpCalc   Picture "@!" Size 59,10    Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 42,19  Say STR0078 Of oPnlA COLOR CLR_BLACK Pixel //"Valor Combinado: "
		@ 40,62  MSGET nVlComb   Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 57,17  Say STR0079 Of oPnlA COLOR CLR_BLACK Pixel	//"Redução de ICMS: "
		@ 55,62  MSGET nRedIcms  Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 72,34  Say STR0080 		 Of oPnlA COLOR CLR_BLACK Pixel	//"Base ICMS: "
		@ 70,62  MSGET nBasIcms  Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 87,38  Say STR0081 		 Of oPnlA COLOR CLR_BLACK Pixel	//"Base ISS: "
		@ 85,62  MSGET nBasIss   Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 102,21 Say STR0082 Of oPnlA COLOR CLR_BLACK Pixel	//"Base PIS/Cofins: "
		@ 100,62 MSGET nBaPiCo   Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel


		@ 27,150  Say STR0083   	   Of oPnlA COLOR CLR_BLACK Pixel //"Tipo de Frete: "
		@ 25,184  MSGET cTpFret  Picture "@!" Size 59,10 Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 42,157  Say STR0084 	 	   Of oPnlA COLOR CLR_BLACK Pixel //"Valor Total: "
		@ 40,184  MSGET nVlTotal Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 57,132  Say STR0085 Of oPnlA COLOR CLR_BLACK Pixel //"Adic. ICMS/ISS Frete: "
		@ 55,184  MSGET cAdIcms  Picture "@!" Size 59,10 Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 72,149  Say STR0086        Of oPnlA COLOR CLR_BLACK Pixel //"Alíquota ICMS: "
		@ 70,184  MSGET nPcIcms  Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 87,153  Say STR0087         Of oPnlA COLOR CLR_BLACK Pixel //"Alíquota ISS: "
		@ 85,184  MSGET nPcIss   Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 102,160 Say STR0088 		   Of oPnlA COLOR CLR_BLACK Pixel //"Valor PIS: "
		@ 100,184 MSGET nVlPis   Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel


		@ 57,277  Say STR0089 Of oPnlA COLOR CLR_BLACK Pixel //"Tipo Tribut.: "
		@55,305  MSGET cTpTrib   Picture "@!" Size 59,10 Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 72,277  Say STR0090   Of oPnlA COLOR CLR_BLACK Pixel //"Valor ICMS: "
		@70,305  MSGET nVlIcms   Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 87,281  Say STR0091    Of oPnlA COLOR CLR_BLACK Pixel //"Valor ISS: "
		@85,305  MSGET nVlIss    Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 102,273 Say STR0092 Of oPnlA COLOR CLR_BLACK Pixel //"Valor Cofins: "
		@100,305 MSGET nVlCofins Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel

		CursorArrow()

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(ODlg,{||lRet := .T. ,ODlg:End()},{||lRet := .F.  ,ODlg:End(),},,) CENTERED

Return lRet

//-------------------------------------------------------------------

Function GFEA084PSG(oModel)

	Local aAreaGW1 := GW1->( GetArea() )
	Local aAreaGWU := GWU->( GetArea() )
	Local aAreaGWH := GWH->( GetArea() )
	Local aAreaGWF := GWF->( GetArea() )
	Local aAreaGU3 := GU3->( GetArea() )
	Local aAreaGWN := GWN->( GetArea() )
	Local lRet     := .T.
	
	//O primeiro Documento de Carga servirá como base para o preenchimento dos valores do cálculo e validação dos demais DC's
	Local aKeyAgrDC := GFEA084AGR(oModel)
	//Documento de Carga posicionado
	Local cKeyDC    := xFilial("GWH") + oModel:GetValue("GWH_CDTPDC") + oModel:GetValue("GWH_EMISDC") + ;
				       oModel:GetValue("GWH_SERDC") + oModel:GetValue("GWH_NRDC")
	//Indica que o Documento de Carga posicionado é o primeiro
	Local lMesmoDC  := (cKeyDC == aKeyAgrDC[1])

	//Variáveis com informações do primeiro Documento de Carga
	Local cAgrDCRom
	Local cAgrDCDest
	Local cAgrDCTrp

	Local lCalcCot := IsInCallStack("GFEInsGWF")
	
	Begin Sequence

		dbSelectArea("GWH")
		GWH->( dbSetOrder(2) )
		GWH->( dbSeek(cKeyDC) )
		While !GWH->( Eof() ) .And. cKeyDC == GWH->GWH_FILIAL + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC

			dbSelectArea("GWF")
			GWF->( dbSetOrder(1) )
			If !lCalcCot .And. GWF->( dbSeek(GWH->GWH_FILIAL + GWH->GWH_NRCALC) ) .And. GWF->GWF_ORIGEM $ "2;4" .And. AllTrim(GWF->GWF_SEQTRE) == AllTrim(oModel:GetValue("GWH_TRECHO"))
				Help( ,, 'HELP',, "O Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " já está vinculado a um cálculo de Frete Combinado.", 1, 0) //""
				lRet := .F.
				Break
			EndIf

			GWH->( dbSkip() )

		EndDo

		//Caso o registro posicionado não seja o primeiro Documento de Carga, pegar informação do primeiro para validar com o posicionado
		If !lMesmoDC

			dbSelectArea("GW1")
			GW1->( dbSetOrder(1) )
			If GW1->( dbSeek(aKeyAgrDC[1]) )

				dbSelectArea("GWU")
				GWU->( dbSetOrder(1) )
				If GWU->( dbSeek(aKeyAgrDC[2]) )

					cAgrDCTrp := GWU->GWU_CDTRP

				EndIf

				cAgrDCRom  := GW1->GW1_NRROM
				cAgrDCDest := GW1->GW1_CDDEST

			EndIf

		EndIf

		dbSelectArea("GW1")
		GW1->( dbSetOrder(1) )
		If GW1->( dbSeek(cKeyDC) )

			If Empty(GW1->GW1_NRROM) .And. !lCalcCot
				Help( ,, 'HELP',, "O Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " não está vinculado a um Romaneio.", 1, 0) //""
				lRet := .F.
				Break
			EndIf
			
			dbSelectArea('GWN')
			If GWN->(FieldPos('GWN_VIAGEM')) > 0
				GWN->(dbSetOrder(1))
				If GWN->(dbSeek(xFilial("GWN") + GW1->GW1_NRROM))
					If !Empty(GWN->GWN_VIAGEM)
						Help( ,, 'HELP',, "O Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " está relacionado ao romaneio " + GW1->GW1_NRROM + " que possui viagem informada.", 1, 0)
						lRet := .F.
						Break
					EndIf
				EndIf
			EndIf

			dbSelectArea("GWU")
			GWU->( dbSetOrder(1) )
			If GWU->( dbSeek(cKeyDC + oModel:GetValue("GWH_TRECHO")) )

				If GWU->GWU_PAGAR != "1" .And. !lCalcCot
					Help( ,, 'HELP',, "Somente Trechos pagos podem fazer parte do Frete Combinado. O Trecho do Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " não é pago.", 1, 0) //""
					lRet := .F.
					Break
				EndIf

				If !lMesmoDC .And. cAgrDCTrp != GWU->GWU_CDTRP
					Help( ,, 'HELP',, "O Transportador do Trecho do Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " dever ser igual ao Transportador do Trecho do primeiro Documento de Carga: " + AllTrim(cAgrDCTrp) + " ", 1, 0) //""
					lRet := .F.
					Break
				EndIf

				dbSelectArea("GU3")
				GU3->( dbSetOrder(1) )
				If GU3->( dbSeek(xFilial("GU3") + GWU->GWU_CDTRP) )

					If GU3->GU3_FRCOMB != "1" .And. !lCalcCot 
						Help( ,, 'HELP',, "Transportador do Trecho do Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " não está parametrizado para realizar Frete Combinado.", 1, 0) //""
						lRet := .F.
						Break
					EndIf

				Else
					Help( ,, 'HELP',, "Não foi encontrado Emitente correspondente ao Transportador do Trecho informado para o Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + ".", 1, 0) //""
					lRet := .F.
					Break
				EndIf

			Else
				Help( ,, 'HELP',, "Trecho informado para o Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " não existe.", 1, 0) //""
				lRet := .F.
				Break
			EndIf

			If !lMesmoDC

				If GW1->GW1_NRROM != cAgrDCRom .And. !lCalcCot
					Help( ,, 'HELP',, "O Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " deve estar relacionado ao mesmo Romaneio que o Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC", 1)) + ".", 1, 0) //""
					lRet := .F.
					Break
				EndIf

				If oModel:GetValue("GWH_TRECHO") != oModel:GetValue("GWH_TRECHO", 1)
					Help( ,, 'HELP',, "O Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " deve possuir mesma sequência de Trecho do Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC", 1)) + ".", 1, 0) //""
					lRet := .F.
					Break
				EndIf

				If oModel:GetModel():GetModel("GFEA084_GWF"):GetValue("GWF_IDFRVI") != "1" .And. GW1->GW1_CDDEST != cAgrDCDest .And. Posicione("GU3", 1, xFilial("GU3") + cAgrDCTrp, "GU3_AUTON") != "1"
					Help( ,, 'HELP',, "O Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC")) + " deve possuir mesmo Destinatário que o Documento de Carga de número " + AllTrim(oModel:GetValue("GWH_NRDC", 1)) + ".", 1, 0) //""
					lRet := .F.
					Break
				EndIf

			EndIf

		Else
			Help( ,, 'HELP',, "Documento de Carga inexistente.", 1, 0) //""
			lRet := .F.
			Break
		EndIf

	End Sequence

	RestArea(aAreaGWF)
	RestArea(aAreaGWH)
	RestArea(aAreaGU3)
	RestArea(aAreaGWU)
	RestArea(aAreaGW1)
	RestArea(aAreaGWN)
Return lRet

//-------------------------------------------------------------------

Static Function GetDatCrit(aDoc,cCriterio)
	Local aValor := {0,0}
	Local cAlQry
	Local cQuery 
	
	cQuery := "SELECT "
	Do Case //"1=Peso Mercadoria","2=Valor Mercadoria","3=Volume","4=Quantidade"
	Case cCriterio == "1"
		cQuery += "SUM(GW8_PESOR) PESOREAL, SUM(GW8_PESOC) PESOCUBADO "
	Case cCriterio == "2"
		cQuery += "SUM(GW8_VALOR) CRIT "
	Case cCriterio == "3"
		cQuery += "SUM(GW8_VOLUME) CRIT "
	Case cCriterio == "4"
		cQuery += "SUM(GW8_QTDE) CRIT "
	EndCase
	
	cQuery += " FROM " + RetSqlName("GW8") + " GW8 WHERE"
	cQuery += " GW8_FILIAL = '" + aDoc[1] + "' "
	cQuery += " AND GW8_CDTPDC = '" + aDoc[2] + "' "
	cQuery += " AND GW8_EMISDC = '" + aDoc[3] + "' "
	cQuery += " AND GW8_SERDC  = '" + aDoc[4] + "' "
	cQuery += " AND GW8_NRDC   = '" + aDoc[5] + "' "
	cQuery += " AND GW8.D_E_L_E_T_ = ' ' "
	
	cAlQry := MpSysOpenQuery(ChangeQuery(cQuery))
	
	If !(cAlQry)->(Eof())
		If cCriterio == "1"
			aValor := {(cAlQry)->PESOREAL,(cAlQry)->PESOCUBADO}
		Else
			aValor := {(cAlQry)->CRIT,0}
		EndIf
	EndIf
	
	(cAlQry)->(dbCloseArea())
	
Return aValor

Function GFEA084CMT(oModel)
	Local nOp := oModel:GetOperation()
	Local nX,nY,nZ
	Local aGWF
	Local aGWH
	Local aGWI
	Local aLinha
	Local oModelGWF := oModel:GetModel("GFEA084_GWF")
	
	If nOp != MODEL_OPERATION_DELETE
		
		If Empty(aCalcResult)
			FWFormCommit(oModel)
			GFERatCal(.F., oModelGWF:GetValue("GWF_NRCALC"))
		Else
			For nX := 1 To Len(aCalcResult)
				aGWF := aCalcResult[nX,1]
				aGWI := aCalcResult[nX,2]
				aGWH := aCalcResult[nX,3]
				
				RecLock("GWF",.T.)
				For nY := 1 To Len(aGWF)
					GWF->(FieldPut(FieldPos(aGWF[nY,1]),aGWF[nY,2]))
				Next nY
				GWF->(MsUnlock())
				ConfirmSx8()
				
				For nY := 1 To Len(aGWI)
					RecLock("GWI",.T.)
					aLinha := aGWI[nY]
					For nZ := 1 To Len(aLinha)
						GWI->(FieldPut(FieldPos(aLinha[nZ,1]),aLinha[nZ,2]))
					Next nZ
					GWI->(MsUnlock())
				Next nY
				
				For nY := 1 To Len(aGWH)
					RecLock("GWH",.T.)
					aLinha := aGWH[nY]
					For nZ := 1 To Len(aLinha)
						GWH->(FieldPut(FieldPos(aLinha[nZ,1]),aLinha[nZ,2]))
					Next nZ
					GWH->(MsUnlock())
				Next nY
				GFERatCal(.F., GWF->GWF_NRCALC)
			Next nX
		EndIf

		GFEA084ATU(oModel)
	Else
		FWFormCommit(oModel)
	EndIf

Return .T.

//-------------------------------------------------------------------

Static Function GFEA084AGR(oModel)

	Local nLine  := oModel:GetLine()
	Local nLen   := oModel:Length()
	Local nDc
	Local aChave := {"", "", 0}

	If !oModel:IsEmpty()

		For nDc := 1 To nLen

			oModel:GoLine(nDc)
			If !oModel:IsDeleted()

				dbSelectArea("GWU")
				GWU->( dbSetOrder(1) )
				If GWU->( dbSeek(xFilial("GWU") + oModel:GetValue("GWH_CDTPDC") + oModel:GetValue("GWH_EMISDC") + oModel:GetValue("GWH_SERDC") + ;
								 oModel:GetValue("GWH_NRDC") + oModel:GetValue("GWH_TRECHO")) )

					aChave[1] := xFilial("GWU") + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC
					aChave[2] := xFilial("GWU") + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC + GWU->GWU_SEQ
					aChave[3] := nDc

					Exit

				EndIf

			EndIf

		Next nDc

		oModel:GoLine(nLine)

	EndIf


Return aChave

// Prepara campos para chamar tela de escolha de Doc. Carga, caso exista mais de um com as seguintes chaves em parâmetro
Static Function GFE084PreT(oModel)
	Local nLine      	:= oModel:GetLine()
	Local oView     	:= FWViewActive()
	Local cTpDc		:= oModel:GetValue("GWH_CDTPDC")
	Local cEmiDc		:= oModel:GetValue("GWH_EMISDC")
	Local cSerDc		:= oModel:GetValue("GWH_SERDC") 
	Local cNrDc		:= oModel:GetValue("GWH_NRDC")
	Local aRet			:= {}
	

	If TamSx3("GWH_SERDC")[1] == 14
		aRet := GFE517TLDC( cNrDc , cTpDc , cEmiDc , cSerDc )	

		If Len(aRet) > 0

			If !oModel:IsDeleted()
				oModel:GoLine(nLine)

				oModel:SetValue('GWH_CDTPDC',	aRet[6])
				oModel:SetValue('GWH_EMISDC',	aRet[2])
				oModel:SetValue('GWH_SERDC',	aRet[4])
				oModel:SetValue('GWH_NRDC',		aRet[5])
			EndIf
		
			oView:Refresh()	
		EndIf
	EndIf
		
Return Nil
Static Function GFE084QTCL()
	Local lRet
	Local oModel := FwModelActive()
	Local oModelGWF := oModel:GetModel("GFEA084_GWF")

	If oModelGWF:GetValue("GWF_IDFRVI") == '1'
		lRet := .T.
	Else
		lRet := .F.
	EndIf

Return lRet

Static Function GFE084CTRT()
	Local lRet
	Local oModel := FwModelActive()
	Local oModelGWF := oModel:GetModel("GFEA084_GWF")

	If oModelGWF:GetValue("GWF_QTDCAL") == '2' .And. oModelGWF:GetValue("GWF_IDFRVI") == '1'
		lRet := .T.
	Else
		lRet := .F.
	EndIf

Return lRet

Static Function GFECOPDAT( cTabela ,aStru )
	Local aDados  := {}
	Local nI      := 0

	For nI := 1 To Len( aStru )
		aAdd( aDados, { PadR( aStru[nI][1], 10 ), (cTabela)->( FieldGet( nI ) ) } )
	Next

Return aDados

Static Function GFECPMDDAT( oModel)
	Local aDados  := {}
	Local nX
	Local aFields := oModel:GetStruct():GetFields()
	
	For nX := 1 To Len( aFields )
		If aFields[nX,14] == .F.
			aAdd( aDados, { PadR( aFields[nX][3], 10 ), oModel:GetValue(aFields[nX][3]) } )
		EndIf
	Next nX

Return aDados

Static Function GFEALTDAT(aDados,aCposAlt)
	Local nI
	Local nAux
	
	For nI := 1 To Len( aCposAlt )
		If ( nAux := aScan( aDados, { |x| x[1] == PadR( aCposAlt[nI][1], 10 ) } ) ) > 0
			aDados[nAux][2] := aCposAlt[nI][2]
		Endif
	Next nI
	
Return

Static Function GFEPUTDAT(cTabela,aDados)
	Local nI
	RecLock( cTabela, .T. )
	For nI := 1 To Len( aDados )
		(cTabela)->( FieldPut( nI, aDados[nI][2] ) )
	Next 
	(cTabela)->(MsUnlock())
Return

Static Function GFEGETDAT(aDados,cCampo)
	Local nAux
	cCampo := PadR( cCampo, 10 )
	If ( nAux := aScan( aDados, { |x| x[1] == cCampo } ) ) > 0
		Return aDados[nAux,2]
	EndIf
Return 

Function GFEA084LD(aCalcxComb)
	
	Local oFWMVCWindow, aCoors
	Local lRet 		:= .T.
	Local oView  		:= FWLoadView('GFEA084A')
	Local oModel 		:= oView:oModel
	Local oModelGWFA
	Local oModelGWFB
	Local oModelGWH
	Local oModelGWI
	Local oDummy
	Local nX,nY,nZ
	Local aGWF
	Local aGWH
	Local aGWI
	Local aLinha
	Local oViewBkp := FwViewActive()
	Local oModelBkp := FwModelActive()
	Local nVlrCalc
	
	If !ISBLIND()
		aCoors := FWGetDialogSize(oMainWnd)
		oModel:SetOperation(MODEL_OPERATION_INSERT)
		oModel:Activate()
		
		oModelGWFA := oModel:GetModel("GFEA084A_GWFA")
		oModelGWFB := oModel:GetModel("GFEA084A_GWFC")
		oModelGWH := oModel:GetModel("GFEA084A_GWH")
		oModelGWI := oModel:GetModel("GFEA084A_GWI")
		oDummy := oModel:GetModel("Fantasma")
		oDummy:SetValue("COMMIT","S")
		
		For nX := 1 To Len(aCalcResult)
			aGWF := aCalcResult[nX,1]
			aGWI := aCalcResult[nX,2]
			aGWH := aCalcResult[nX,3]
			
			If nX != 1
				oModelGWFA:AddLine(.T.)
			EndIf
			
			nVlrCalc := 0
			For nY := 1 To Len(aGWF)
				If GF84ACAMPOS("GWF",aGWF[nY,1])
					oModelGWFA:SetValue(aGWF[nY,1],aGWF[nY,2])
					oModelGWFB:SetValue(aGWF[nY,1],aGWF[nY,2])
				EndIf
			Next nY
			
			For nY := 1 To Len(aGWI)
				If nY != 1
					oModelGWI:AddLine(.T.)
				EndIf
				aLinha := aGWI[nY]
				For nZ := 1 To Len(aLinha)
					If GF84ACAMPOS("GWI",aLinha[nZ,1])
						oModelGWI:SetValue(aLinha[nZ,1],aLinha[nZ,2])
						If AllTrim(aLinha[nZ,1]) == 'GWI_VLFRET'
							nVlrCalc += aLinha[nZ,2]
						EndIf
					EndIf
				Next nZ
			Next nY
			oModelGWI:GoLine(1)
			oModelGWFA:SetValue("TOTFRE",nVlrCalc)
			oModelGWFA:SetValue("COMB",aCalcxComb[nX])
			
			For nY := 1 To Len(aGWH)
				If nY != 1
					oModelGWH:AddLine(.T.)
				EndIf
				aLinha := aGWH[nY]
				For nZ := 1 To Len(aLinha)
					If GF84ACAMPOS("GWH",aLinha[nZ,1])
						oModelGWH:SetValue(aLinha[nZ,1],aLinha[nZ,2])
					EndIf
				Next nZ
			Next nY
			oModelGWH:GoLine(1)
			
		Next nX
		oModelGWFA:GoLine(1)
		
		oView:SetNoInsertLine("GFEA084A_GWFA")
		oView:SetNoUpdateLine("GFEA084A_GWFA")
		oView:SetNoDeleteLine("GFEA084A_GWFA")
		
		oView:SetNoInsertLine("GFEA084A_GWH")
		oView:SetNoUpdateLine("GFEA084A_GWH")
		oView:SetNoDeleteLine("GFEA084A_GWH")
		
		oView:SetNoInsertLine("GFEA084A_GWI")
		oView:SetNoUpdateLine("GFEA084A_GWI")
		oView:SetNoDeleteLine("GFEA084A_GWI")
		
		oView:EnableControlBar(.T.)
		oView:SetOperation(MODEL_OPERATION_INSERT)
		oView:SetUseCursor(.F.)
		oView:SetCloseOnOk({|| .T.})
	
		oFWMVCWindow := FWMVCWindow():New()
		oFWMVCWindow:SetUseControlBar(.T.)
		oFWMVCWindow:SetView(oView)
		oFWMVCWindow:SetCentered(.T.)
		oFWMVCWindow:SetPos(aCoors[1],aCoors[2])
		oFWMVCWindow:SetSize(aCoors[3],aCoors[4])
		oFWMVCWindow:SetTitle("Frete Combinado")
		oFWMVCWindow:Activate(,,Nil,.F.)
		
		If oView:GetbuttonWasPressed() == 1
			lRet := .F.
		ElseIf oView:GetbuttonWasPressed() == 0	// Botão OK / Salvar
			lRet := .T.
		EndIf
		
		oModel:Deactivate()
		FreeObJ(oModel)
		FreeObJ(oView)
		FreeObJ(oFWMVCWindow)
		FwViewActive(oViewBkp)
		FwModelActive(oModelBkp)
	EndIf
Return lRet