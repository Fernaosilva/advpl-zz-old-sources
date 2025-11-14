#INCLUDE "GFEA065.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FILEIO.CH"
#DEFINE TOTVS_COLAB_ONDEMAND 3100 // TOTVS Colaboracao 2.0


Static lGfeAtu := .F.
Static lDlg    := .F.
Static dDataDf := Nil
Static aCalcRel := {}
Static lConferiu := .F.
/*----------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA065
Digitação de Documentos de Frete
Uso Generico.

@sample
GFEA065()

@author Israel A Possoli
@since 13/11/09
@version 1.0
------------------------------------------------------------------------------------------------------*/
Function GFEA065()

	Local oBrowse
	Local aLegenda 	:= {}
	Local nI 			:= 0
	Private cTTRELAT
	Private lCopy := .F. 

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GW3")			// Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEA065")	// Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0001)	// Descrição do browse //"Digitação de Documentos de Frete"

	aAdd(aLegenda, {"GW3_SIT=='1'", "BLACK", STR0002}) //"Digitado"
	aAdd(aLegenda, {"GW3_SIT=='2'", "RED"  , STR0003}) //"Bloqueado"
	aAdd(aLegenda, {"GW3_SIT=='3'", "GREEN", STR0004}) //"Aprovado pelo Sistema"
	aAdd(aLegenda, {"GW3_SIT=='4'", "BLUE" , STR0005}) //"Aprovado pelo Usuário"

	// Ponto de entrada para customizar as legendas do Browse
	If ExistBlock("GFE065LG")
		aLegenda := ExecBlock("GFE065LG",.f.,.f.,{aLegenda})
	EndIf

	For nI := 1 To Len(aLegenda)
		oBrowse:AddLegend(aLegenda[nI][1], aLegenda[nI][2], aLegenda[nI][3])
	Next

	oBrowse:Activate()

Return(Nil)

//-------------------------------------------------------------------

Static Function MenuDef()
	Local aRotina := {}
	Local aRetPE  := {}
	Local cERPGFE := SuperGetMv("MV_ERPGFE", .F., "2")

	ADD OPTION aRotina TITLE STR0009 ACTION "GFEA65ALT()"     OPERATION 4 ACCESS  0 // "Alterar"
	ADD OPTION aRotina TITLE STR0008 ACTION "VIEWDEF.GFEA065" OPERATION 3 ACCESS  0 // "Incluir"
	ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.GFEC065" OPERATION 2 ACCESS  0 // "Visualizar"

	ADD OPTION aRotina TITLE STR0006 ACTION "AxPesqui"        OPERATION 1 ACCESS  0	// "Pesquisar"
	ADD OPTION aRotina TITLE STR0010 ACTION "VIEWDEF.GFEA065" OPERATION 5 ACCESS  0 // "Excluir"
	ADD OPTION aRotina TITLE STR0012 ACTION "GFEA65COPY()"    OPERATION 6 ACCESS  0 // "Copiar"
	ADD OPTION aRotina TITLE STR0013 ACTION "VIEWDEF.GFEA065" OPERATION 8 ACCESS  0 // "Imprimir"
	ADD OPTION aRotina TITLE "Dados da Conferência" ACTION "GFEA066AP(.F.)"  OPERATION 4  ACCESS 0 // "Dados da Conferência"
	ADD OPTION aRotina TITLE "Atualizar Fiscal ERP"	ACTION "GFEA065XF(.F., '1', .T. )"	OPERATION 10 ACCESS 0 // "Fiscal"

	If cERPGFE == "2"
		ADD OPTION aRotina TITLE "Atualizar Pré Nota" ACTION "GFEA065XF(.F., '4' )" OPERATION 10 ACCESS 0 // "Fiscal"
	EndIf

	ADD OPTION aRotina TITLE "Desatualiz Fiscal ERP" ACTION "GFEA065XD('1')"  OPERATION 10 ACCESS 0 // "Desatualizar Fiscal"
	ADD OPTION aRotina TITLE "Atualizar Aprop Desp ERP"	ACTION "GFEA065XC(.F., '2', .T.)" OPERATION 11 ACCESS 0 // "Apropriação Despesa"

	If cERPGFE == "2"
		ADD OPTION aRotina TITLE "Atualizar Pré CT" ACTION "GFEA065XC(.F., '5')" OPERATION 11 ACCESS 0 // "Apropriação Despesa"
	EndIf

	ADD OPTION aRotina TITLE "Desatualiz Aprop Desp ERP" ACTION "GFEA065XD('2')"  OPERATION 11 ACCESS 0 // "Desatualizar Aprop Despesa"
	ADD OPTION aRotina TITLE "Gerar Fatura Avulsa" ACTION "GFEA65GFAT(.T.)" OPERATION 4  ACCESS 0 // "Gera Fatura Avulsa"
	ADD OPTION aRotina TITLE "Gerar Doc Complementar" ACTION "GFEA065CC()"     OPERATION 12 ACCESS 0 // "Gerar Doc Complementar"

	If cERPGFE == "2"
		ADD OPTION aRotina TITLE "Integração ERP" ACTION "GFEA065IPR()" OPERATION 13 ACCESS 0
	EndIf

	If FindFunction('GFEA065B')
		ADD OPTION aRotina TITLE "Inclusão Rápida" ACTION "GFEA065B()" OPERATION 3 ACCESS 0
	EndIf

	If FindFunction('GFEA065CDF')
		ADD OPTION aRotina TITLE "Doc. Carga" ACTION "GFEA065CDF()" OPERATION 4 ACCESS 0
	EndIf

	// Ponto de entrada que permite incluir opções adicionais
	// no menu padrão da rotina documentos de frete
	If ExistBlock("GFEA0657")
		aRetPE := ExecBlock("GFEA0657 ",.F.,.F.)
		If ValType(aRetPE) == "A"
			AEval(aRetPE, {|x| AAdd(aRotina ,x)})
		EndIf
	EndIf

Return aRotina

//-------------------------------------------------------------------

Static Function ModelDef()
	Local oModel
	Local oView
	Local oStructGW3 := FWFormStruct(1, "GW3")
	Local oStructGW4 := FWFormStruct(1, "GW4")
	Local oStructGW8 := FWFormStruct(1, "GW8", {|cCampo| BscStrGW8(cCampo)})

	//----------------------------------------------
	oStructGW3:AddField (STR0100, STR0100, "GW3_PCPIS" , "N", 12, 2/*nDECIMAL*/, /*bVALID*/, {||.F.}/*bWHEN*/, /*@aVALUES*/, .F., {||SuperGetMV('MV_PCPIS' ,.F.,0)}/*bINIT*/, .F./*lKEY*/, /*lNOUPD*/, .T./*lVIRTUAL*/) //"Aliquota PIS"
	oStructGW3:AddField (STR0101, STR0101, "GW3_PCCOFI", "N", 12, 2/*nDECIMAL*/, /*bVALID*/, {||.F.}/*bWHEN*/, /*@aVALUES*/, .F., {||SuperGetMV('MV_PCCOFI',.F.,0)}/*bINIT*/, .F./*lKEY*/, /*lNOUPD*/, .T./*lVIRTUAL*/) //"Aliquota COFINS"

	// UF do Destinatário - Usado na integração com Protheus para gravar a UF Origem no Documento de Entrada
	oStructGW3:AddField ("UF Destinatario", "UF Destinatario", "GW3_UFDEST", "C", TamSX3("GU7_CDUF")[1], 0/*nDECIMAL*/, /*bVALID*/, {||.F.}/*bWHEN*/, /*@aVALUES*/, .F., /*bINIT*/, .F./*lKEY*/, /*lNOUPD*/, .T./*lVIRTUAL*/)
	oStructGW3:AddField ("UF Emissor", "UF Emissor", "GW3_UFEMIS", "C", TamSX3("GU7_CDUF")[1], 0/*nDECIMAL*/, /*bVALID*/, {||.F.}/*bWHEN*/, /*@aVALUES*/, .F., /*bINIT*/, .F./*lKEY*/, /*lNOUPD*/, .T./*lVIRTUAL*/)

	// cID     Identificador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição

	oView := FWViewActive()
	oModel := MPFormModel():New("GFEA065", , , {|oModel| GFEA065CMT(oModel)}, /*bCancel*/) 
	oModel:bPost := {|oModel| GFEA065VP(oModel, oView)} 
	oModel:SetVldActivate ( { |oMod| GFEA065VL( oMod ) } )

	// cId          Identificador do modelo
	// cOwner       Identificador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:AddFields("GFEA065_GW3", Nil, oStructGW3, /*bPre*/ ,/**/,/*bLoad*/)
	oModel:SetPrimaryKey({"GW3_FILIAL", "GW3_CDESP", "GW3_EMISDF", "GW3_SERDF", "GW3_NRDF", "GW3_DTEMIS"})

	If GFEA065DCS()

		oModel:AddGrid("GFEA065_GW4","GFEA065_GW3", oStructGW4, {|oMod| G065GW4VPR(oMod)}, {|oMod| G065GW4VP(oMod)}, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
		oModel:AddGrid("GFEA065_GW8","GFEA065_GW4", oStructGW8, , , /*bPreVal*/, /*bPosVal*/,  {|oMod| GFEA065GW8(oMod)} )
		oModel:GetModel('GFEA065_GW8'):SetOptional(.T.)
		oModel:GetModel('GFEA065_GW8'):SetOnlyQuery(.T.)
		oModel:GetModel("GFEA065_GW4"):SetMaxLine(9999)
		oModel:GetModel("GFEA065_GW4"):SetUniqueLine({"GW4_EMISDC","GW4_SERDC","GW4_NRDC","GW4_TPDC"})
		oModel:GetModel("GFEA065_GW4"):SetDelAllLine( .T. )

		oModel:GetModel("GFEA065_GW8"):SetDescription(STR0102) //"Itens"
		oModel:GetModel("GFEA065_GW8"):SetUniqueLine({"GW8_CDTPDC","GW8_EMISDC","GW8_SERDC","GW8_NRDC","GW8_SEQ"})
		oModel:SetOptional("GFEA065_GW4", .T. )

		oModel:SetRelation("GFEA065_GW4",{{"GW4_FILIAL","xFilial('GW4')"},{"GW4_CDESP","GW3_CDESP"},{"GW4_EMISDF","GW3_EMISDF"},{"GW4_SERDF","GW3_SERDF"},{"GW4_NRDF","GW3_NRDF"},{"GW4_DTEMIS","GW3_DTEMIS"}},"GW4_FILIAL+GW4_CDESP+GW4_EMISDF+GW4_SERDF+GW4_NRDF+GW4_DTEMIS")
		oModel:SetRelation("GFEA065_GW8",{{"GW8_FILIAL","xFilial('GW8')"},{"GW8_CDTPDC","GW4_TPDC"},{"GW8_EMISDC","GW4_EMISDC"},{"GW8_SERDC","GW4_SERDC"},{"GW8_NRDC","GW4_NRDC"}},"GW8_FILIAL+GW8_CDTPDC+GW8_EMISDC+GW8_SERDC+GW8_NRDC")

	EndIf

	oModel:SetActivate({|oMod| GFEA65ACT(oMod)})

Return oModel

//--------------------------------------------------------------

Static Function ViewDef()

	Local oModel     := FWLoadModel("GFEA065")
	Local oView      := Nil
	Local oStructGW3 := FWFormStruct(2, "GW3")
	Local oStructGW4 := FWFormStruct(2, "GW4")
	Local lCpoTES := GFEA065INP()

	oStructGW3:AddField("GW3_PCPIS" , AllTrim(Str(Val(oStructGW3:GetFields()[AScan(oStructGW3:GetFields(), {|x| x[1] == "GW3_BASPIS"})][2]) + 1)), STR0100, "", {STR0100}, "N", "@E 999,999,999.99", /*bPICTVAR*/, /*cLOOKUP*/, /*lCANCHANGE*/, "1"/*cFOLDER*/, "GrpImp"/*cGRUP*/, /*@aCOMBOVALUES*/, /*nMAXLENCOMBO*/, " ", .T./*lVIRTUAL*/, /*cPICTVAR*/, /*lINSERTLIN*/) // "Aliquota PIS"
	oStructGW3:AddField("GW3_PCCOFI", AllTrim(Str(Val(oStructGW3:GetFields()[AScan(oStructGW3:GetFields(), {|x| x[1] == "GW3_BASCOF"})][2]) + 1)), STR0101, "", {STR0101}, "N", "@E 999,999,999.99", /*bPICTVAR*/, /*cLOOKUP*/, /*lCANCHANGE*/, "1"/*cFOLDER*/, "GrpImp"/*cGRUP*/, /*@aCOMBOVALUES*/, /*nMAXLENCOMBO*/, " ", .T./*lVIRTUAL*/, /*cPICTVAR*/, /*lINSERTLIN*/) // "Aliquota COFINS"

	oStructGW3:AddGroup("GrpId" , STR0091, "1", 2) // "Identificação"
	oStructGW3:AddGroup("GrpOri", STR0092, "1", 2) // "Origem/Destino"
	oStructGW3:AddGroup("GrpVal", STR0093, "1", 2) // "Valores"
	oStructGW3:AddGroup("GrpDtC", STR0094, "1", 2) // "Dados da Carga"
	oStructGW3:AddGroup("GrpImp", STR0095, "1", 2) // "Impostos"
	oStructGW3:AddGroup("GrpCom", STR0096, "1", 2) // "Complementos"

	If lCpoTES
		oStructGW3:AddGroup("GrpInt"	,	"Geral"	, "2", 2) // "Geral"
		oStructGW3:AddGroup("GrpDS"		, 	"Datasul"	, "2", 2) // "Datasul"

		if SuperGetMv("MV_ERPGFE", .F., "2") == "2"
			oStructGW3:AddGroup("GrpProt"	,	"Protheus"	, "2", 2) // "Protheus"
		EndIf

		oStructGW3:AddGroup("GrpCsg", STR0097, "5", 2) // "Consignatário"
		oStructGW3:AddGroup("GrpDFO", STR0098, "5", 2) // "Documento de Frete de Origem"
	Else
		oStructGW3:AddGroup("GrpCsg", STR0097, "4", 2) // "Consignatário"
		oStructGW3:AddGroup("GrpDFO", STR0098, "4", 2) // "Documento de Frete de Origem"
		oStructGW3:AddGroup("GrpInt", STR0099, "4", 2) // "Integrações"
	EndIf

	oStructGW3:SetProperty("GW3_CDESP" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_EMISDF", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_NMEMIS", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_SERDF" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_NRDF"  , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_DTEMIS", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_TPDF"  , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_DTENT" , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_CFOP"  , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_ORIGEM", MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_SIT"   , MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGW3:SetProperty("GW3_USUIMP", MVC_VIEW_GROUP_NUMBER, "GrpId")


	//Ponto de entrada Britania
	If ExistBlock("XGFEINC")
		ExecBlock("XGFEINC",.f.,.f.,{oStructGW3, "GrpId"})
	EndIf
	//Fim ponto de entrada Britania

	oStructGW3:SetProperty("GW3_CDREM" , MVC_VIEW_GROUP_NUMBER, "GrpOri")
	oStructGW3:SetProperty("GW3_NMREM" , MVC_VIEW_GROUP_NUMBER, "GrpOri")
	oStructGW3:SetProperty("GW3_CDDEST", MVC_VIEW_GROUP_NUMBER, "GrpOri")
	oStructGW3:SetProperty("GW3_NMDEST", MVC_VIEW_GROUP_NUMBER, "GrpOri")

	oStructGW3:SetProperty("GW3_VLDF"  , MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStructGW3:SetProperty("GW3_TAXAS" , MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStructGW3:SetProperty("GW3_FRPESO", MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStructGW3:SetProperty("GW3_FRVAL" , MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStructGW3:SetProperty("GW3_PEDAG" , MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStructGW3:SetProperty("GW3_PDGFRT", MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStructGW3:SetProperty("GW3_ICMPDG", MVC_VIEW_GROUP_NUMBER, "GrpVal")
	oStructGW3:SetProperty("GW3_PDGPIS", MVC_VIEW_GROUP_NUMBER, "GrpVal")

	oStructGW3:SetProperty("GW3_QTDCS" , MVC_VIEW_GROUP_NUMBER, "GrpDtC")
	oStructGW3:SetProperty("GW3_QTVOL" , MVC_VIEW_GROUP_NUMBER, "GrpDtC")
	oStructGW3:SetProperty("GW3_VOLUM" , MVC_VIEW_GROUP_NUMBER, "GrpDtC")
	oStructGW3:SetProperty("GW3_PESOR" , MVC_VIEW_GROUP_NUMBER, "GrpDtC")
	oStructGW3:SetProperty("GW3_PESOC" , MVC_VIEW_GROUP_NUMBER, "GrpDtC")
	oStructGW3:SetProperty("GW3_VLCARG", MVC_VIEW_GROUP_NUMBER, "GrpDtC")

	oStructGW3:SetProperty("GW3_TRBIMP", MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_TPIMP" , MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_BASIMP", MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_PCIMP" , MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_VLIMP" , MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_IMPRET", MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_PCRET" , MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_CRDICM", MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_BASCOF", MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_VLCOF" , MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_BASPIS", MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_VLPIS" , MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_NATFRE", MVC_VIEW_GROUP_NUMBER, "GrpImp")
	oStructGW3:SetProperty("GW3_CRDPC" , MVC_VIEW_GROUP_NUMBER, "GrpImp")

	oStructGW3:SetProperty("GW3_OBS"   , MVC_VIEW_GROUP_NUMBER, "GrpCom")
	oStructGW3:SetProperty("GW3_CTE"   , MVC_VIEW_GROUP_NUMBER, "GrpCom")
	oStructGW3:SetProperty("GW3_TPCTE" , MVC_VIEW_GROUP_NUMBER, "GrpCom")

	oStructGW3:SetProperty("GW3_CDCONS", MVC_VIEW_GROUP_NUMBER, "GrpCsg")
	oStructGW3:SetProperty("GW3_NMCONS", MVC_VIEW_GROUP_NUMBER, "GrpCsg")

	oStructGW3:SetProperty("GW3_ORINR" , MVC_VIEW_GROUP_NUMBER, "GrpDFO")
	oStructGW3:SetProperty("GW3_ORISER", MVC_VIEW_GROUP_NUMBER, "GrpDFO")
	oStructGW3:SetProperty("GW3_ORIDTE", MVC_VIEW_GROUP_NUMBER, "GrpDFO")

	oStructGW3:SetProperty("GW3_TPCTB" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
	oStructGW3:SetProperty("GW3_ACINT" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
	oStructGW3:SetProperty("GW3_DSOFDT", MVC_VIEW_GROUP_NUMBER, "GrpInt")
	oStructGW3:SetProperty("GW3_DTFIS" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
	oStructGW3:SetProperty("GW3_SITFIS", MVC_VIEW_GROUP_NUMBER, "GrpInt")
	oStructGW3:SetProperty("GW3_MOTFIS", MVC_VIEW_GROUP_NUMBER, "GrpInt")
	oStructGW3:SetProperty("GW3_DTREC" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
	oStructGW3:SetProperty("GW3_SITREC", MVC_VIEW_GROUP_NUMBER, "GrpInt")
	oStructGW3:SetProperty("GW3_MOTREC", MVC_VIEW_GROUP_NUMBER, "GrpInt")

	If lCpoTES
		oStructGW3:SetProperty("GW3_DSOFIT", MVC_VIEW_GROUP_NUMBER, "GrpDS")
		oStructGW3:SetProperty("GW3_PRITDF", MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_CPDGFE", MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_TES",    MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_CONTA",  MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_ITEMCT", MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_CC",	  MVC_VIEW_GROUP_NUMBER, "GrpProt")
	Else
		oStructGW3:SetProperty("GW3_DSOFIT", MVC_VIEW_GROUP_NUMBER, "GrpInt")
		oStructGW3:SetProperty("GW3_PRITDF", MVC_VIEW_GROUP_NUMBER, "GrpInt")
	EndIf

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField("GFEA065_GW3", oStructGW3)

	if SuperGetMv("MV_ERPGFE", .F., "2") == "1" .and. lCpoTES
		oStructGW3:RemoveField("GW3_PRITDF")
		oStructGW3:RemoveField("GW3_TES")
		oStructGW3:RemoveField("GW3_CONTA")
		oStructGW3:RemoveField("GW3_ITEMCT")
		oStructGW3:RemoveField("GW3_CC")
		oStructGW3:RemoveField("GW3_CPDGFE")
	endif

	oStructGW3:RemoveField("GW3_DSOFUM")
	oStructGW3:RemoveField("GW3_DSOFCF")
	oStructGW3:RemoveField("GW3_DSOFCT")
	oStructGW3:RemoveField("GW3_DSOFCS")

	oView:AddGrid("GFEA065_GW4", oStructGW4)
	oStructGW4:RemoveField("GW4_FILIAL")
	oStructGW4:RemoveField("GW4_CDESP")
	oStructGW4:RemoveField("GW4_EMISDF")
	oStructGW4:RemoveField("GW4_SERDF")
	oStructGW4:RemoveField("GW4_NRDF")
	oStructGW4:RemoveField("GW4_DTEMIS")

	oView:CreateHorizontalBox("MASTER", 55)
	oView:CreateHorizontalBox("DETAIL", 45)

	oView:CreateFolder("IDFOLDER", "DETAIL")
	oView:AddSheet("IDFOLDER", "IDSHEET01", STR0057) //"Documentos de Carga"

	oView:CreateVerticalBox("EMBAIXOESQ", 90,,, "IDFOLDER", "IDSHEET01")
	oView:CreateVerticalBox("EMBAIXODIR", 10,,, "IDFOLDER", "IDSHEET01")

	oView:SetOwnerView( "GFEA065_GW3" , "MASTER"     )
	oView:SetOwnerView( "GFEA065_GW4" , "EMBAIXOESQ" )

	oView:AddOtherObject("OTHER_PANEL", {|oPanel,oModel| GFEA065ADD(oPanel,oModel)})
	oView:SetOwnerView("OTHER_PANEL","EMBAIXODIR")

Return oView

/*------------------------------------------------------------
Função que indica se o documento de frete posicionado
possui apenas documento de carga com tipo de sentido saída.
------------------------------------------------------------*/
Function GFEA065DCS()

	Local lGera := .F.
	Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")

	If IsInCallStack("GFEA065In") .And. cIntGFE2 == "2"

		dbSelectArea("GW4")
		GW4->( dbSetOrder(1) )
		GW4->( dbSeek(xFilial("GW4") + GW3->GW3_EMISDF + GW3->GW3_CDESP + GW3->GW3_SERDF + GW3->GW3_NRDF) )
		While !GW4->( Eof() ) .And. GW4->GW4_FILIAL == xFilial("GW4") .And. GW4->GW4_EMISDF == GW3->GW3_EMISDF .And. ;
		GW4->GW4_CDESP == GW3->GW3_CDESP .And. GW4->GW4_SERDF == GW3->GW3_SERDF .And. GW4->GW4_NRDF == GW3->GW3_NRDF

			dbSelectArea("GV5")
			GV5->( dbSetOrder(1) )
			If GV5->( dbSeek(xFilial("GV5") + GW4->GW4_TPDC) ) .And. GV5->GV5_SENTID <> "2"
				lGera := .T.
				Exit
			EndIf

			GW4->( dbSkip() )
		EndDo

	Else
		lGera := .T.
	EndIf

Return lGera

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} BscStrGW8
Criação do objeto Struct
Uso restrito

@sample
BscStrGW8( cCampo )

@author Felipe M.
@since 14/07/10
@version 1.0
/*///------------------------------------------------------------------------------------------------

Function BscStrGW8( cCampo )
	Local aCampos := {}
	Local lRet   := .F.

	aAdd( aCampos, 'GW8_FILIAL')
	aAdd( aCampos, 'GW8_CDTPDC')
	aAdd( aCampos, 'GW8_EMISDC')
	aAdd( aCampos, 'GW8_SERDC ')
	aAdd( aCampos, 'GW8_NRDC  ')
	aAdd( aCampos, 'GW8_ITEM  ')
	aAdd( aCampos, 'GW8_SEQ   ')
	aAdd( aCampos, 'GW8_INFO1 ')

	lRet := ( aScan( aCampos, { |x| PadR( cCampo, 10 ) == x } ) > 0 )

Return lRet

/*------------------------------------------------------------------------------------------------*/

Function GFEA065VP(oModel, oViewImp)
	Local aArea       := GetArea()
	Local aAreaGW3    := GW3->( GetArea() )
	Local aAreaGW4    := GW4->( GetArea() )
	Local nOpc        := (oModel:GetOperation())
	Local oView       := oViewImp
	Local lAprovar    := .F.
	Local nBasImp     := FwFldGet("GW3_BASIMP" )
	Local nVlDf       := FwFldGet("GW3_VLDF"   )
	Local nPedag      := FwFldGet("GW3_PEDAG"  )
	Local cTrbImp     := FwFldGet("GW3_TRBIMP" )
	Local nCont       := 0, nQtdPISCOF := 0, nQtdTotal := 0//Acumulador dos atributos dos itens para rateio
	Local oModelGW4
	Local oModelGW3   := oModel:GetModel("GFEA065_GW3")
	Local nVlPIS      := 0, nVlCO := 0, nVlBasePIS := 0, nVlBaseCO := 0, nVlDoc := 0
	Local nLine
	Local lTemDC      := .F.
	Local nI
	Local cChaveDF    := ""
	Local cUniDF      := SuperGetMV("MV_GFEVLDT",.F.,"3")
	Local cCredIcms   := SuperGetMV("MV_GFECRIC",.F.,"1")
	Local cIcmsSt     := SuperGetMV("MV_ICMSST" ,.F.,"1")
	Local aFil        := GFEGETFIL(cEmpAnt)
	Local aGVTStru
	Local lDCUsoCons  := .F.
	Local cCredPC
	Local cChvCte     := FwFldGet("GW3_CTE")
	Local cTpCte      := FwFldGet("GW3_TPCTE")
	Local cEmissor    := FwFldGet("GW3_EMISDF")
	Local cSerie      := FwFldGet("GW3_SERDF")
	Local cNumero     := FwFldGet("GW3_NRDF")
	Local dDataEmis   := FwFldGet("GW3_DTEMIS")
	Local aRetVldCte  := {}
	Local aRet        := {.T.,"",""}
	Local cCdEsp      := FwFldGet("GW3_CDESP" )
	Local cRatFis     := SUPERGETMV("MV_ATUCTRC",.F.,"1")
	Local lNfEnt      := .F. //Variavel que indica se existem notas fiscais de entrada associadas ao documento de frete
	Local lChvCte     := .F. //Campo Chave Ct-e existe na GVT
	Local cCredPCTF
	Local aGVTStruct
	Local lTribPC     := .F.
	Local lTrechoPC   := .F.
	Local lEspCTe     := .T.
	Local lEmiCTe     := .F.
	Local lCusto      := .F.
	Local cNrDF       := ""
	Local nQtAlg      := 0

	Local cCidRem
	Local cCidDes
	Local cCFOFR1 := SuperGetMV("MV_CFOFR1",.T.,"")
	Local cCFOFR2 := SuperGetMV("MV_CFOFR2",.T.,"")
	Local nERP    := SuperGetMV("MV_ERPGFE",.T.,"2")
	Local cTpImp  := ""
	Local aForLoj := ""

	Local cTes			:= ""
	Local cTesAuto	:= SuperGetMV("MV_TESGFE",.T.,"1")
	Local lCpoTES := GFEA065INP()

	Local lAspaInic     := .F.
	Local lAspaFim      := .F.
	Local cFormCredICMS := SuperGetMV("MV_CRDPAR",.F.,"1")
	Local lCrdSim       := .F.
	Local nLinha

	Private cMotBloq := ""

	dbSelectArea("GVT")
	aGVTStruct := GVT->( dbStruct() )

	If nOpc != MODEL_OPERATION_DELETE
		lChvCte := AScan(aGVTStruct, {|x| x[1] == "GVT_CHVCTE"}) != 0
	EndIf

	If nOpc == MODEL_OPERATION_INSERT .Or. nOpc == MODEL_OPERATION_UPDATE
		//Validação para atribuir o CFOP, caso ainda não tenha sido preenchido.
		//Chamado TPPVFL.
		If Empty(oModelGW3:GetValue("GW3_CFOP"))
			oModelGW4 := oModel:GetModel("GFEA065_GW4")
			dbSelectArea("GW1")
			GW1->( dbSetOrder(1) )
			GW1->( dbSeek(If(Empty(FwFldGet("GW4_FILIAL")),xFilial("GW4"),FwFldGet("GW4_FILIAL"))+FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC")) )

			dbSelectArea("GWH")
			GWH->( dbSetOrder(2) )
			If GWH->( dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC) )
				// Procura em todos os Cálculos de Documento de Carga, um que o Tipo de Cálculo, seja igual ao Tipo de Cálcudo do Documento de Frete
				While !Eof() .And. GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC == GWH->GWH_FILIAL+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC

					dbSelectArea("GWF")
					GWF->( dbSetOrder(1) )
					GWF->( dbSeek(GWH->GWH_FILIAL+GWH->GWH_NRCALC) )

					dbSelectArea("GWU")
					GWU->( dbSetOrder(5) )
					//Procura por todos os trechos, pois pode haver mais de um trecho com o mesmo transportador (por exemplo, importação,
					//onde há um trecho internacional e outro estadual/interestadual.
					If GWU->( dbSeek(GWF->GWF_TRANSP + xFilial("GWU")+ oModelGW4:GetValue("GW4_TPDC") + oModelGW4:GetValue("GW4_EMISDC") + ;
						oModelGW4:GetValue("GW4_SERDC") + oModelGW4:GetValue("GW4_NRDC") + GWF->GWF_SEQTRE ))
						// Compara o cálculo do Documento de Carga com o de Documento de Frete
						If FwFldGet("GW3_TPDF") == GWF->GWF_TPCALC  
							cCidRem := GWF->GWF_CIDORI
							cCidDes := GWF->GWF_CIDDES
						EndIf
					EndIf
					GWH->( dbSkip() )
				EndDo 
			EndIf

			If Empty(cCidRem)
				GWU->( dbSetOrder(5) )
				GWU->( dbSeek(oModelGW3:GetValue("GW3_EMISDF")+xFilial("GWU")+ oModelGW4:GetValue("GW4_TPDC") + oModelGW4:GetValue("GW4_EMISDC") + ;
				oModelGW4:GetValue("GW4_SERDC") + oModelGW4:GetValue("GW4_NRDC")) )			
				cCidRem := Posicione("GU3",1,XFILIAL("GU3")+oModelGW3:GetValue("GW3_CDREM"),"GU3_NRCID")
				cCidDes := GWU->GWU_NRCIDD
			EndIf 

			If Posicione("GU7",1, xfilial("GU7")+cCidRem, "GU7_CDUF") == Posicione("GU7",1, xfilial("GU7")+cCidDes, "GU7_CDUF")
				oModelGW3:LoadValue("GW3_CFOP", cCFOFR1)
			Else
				oModelGW3:LoadValue("GW3_CFOP", cCFOFR2)
			EndIf

		EndIf

		/* Alteração referente a validação Tipo CT-e - Chamado TQDIGM */
		dbSelectArea("GVT")
		dbSetOrder(1)
		If dbSeek(XFILIAL("GVT") + oModelGW3:GetValue("GW3_CDESP"))
			If GVT->(FieldPos("GVT_CHVCTE")) > 0 .And. GVT->GVT_CHVCTE == "3"
				lEspCTe := .F.
			EndIf
		EndIf

		dbSelectArea("GU3")
		dbSetOrder(1)
		If dbSeek(XFILIAL("GU3") + oModelGW3:GetValue("GW3_EMISDF"))
			If GU3->GU3_CTE == "1"
				lEmiCTe := .T.
			EndIf
		EndIf

		If !empty(cChvCte) .And. lEspCTe .And. lEmiCTe
			If GFE065VLDV(cChvCte) .and. Empty(cTpCte) .and. !IsInCallStack("GFEA115PRO")
				oModel:SetErrorMessage(,,,,,"Tipo do CT-e em branco.","É necessário preencher o tipo do CT-e.")
				Return .F.
			Endif
		Endif
		
		If oModelGW3:GetValue("GW3_TPDF") != "3" .And. oModelGW3:GetValue("GW3_VLDF") == 0
			Help( ,, 'HELP',, "Não é permitido criar um documento de frete deste tipo com valor zerado.", 1, 0)
			Return .F.
		EndIf
	EndIf

	If nOpc == MODEL_OPERATION_INSERT
		// Tipo do CT-e
		If Empty(oModelGW3:GetValue("GW3_CTE")) .and. IsInCallStack("GFEA065")
			oModelGW3:LoadValue("GW3_TPCTE", "")
		EndIf

		//Número do Documento de Frete
		If AScan(aGVTStruct, {|x| x[1] == "GVT_FORMNM"}) != 0

			dbSelectArea("GVT")
			GVT->( dbSetOrder(1) )
			If GVT->( dbSeek(xFilial("GVT") + oModelGW3:GetValue("GW3_CDESP")) )

				cNrDF  := AllTrim(oModelGW3:GetValue("GW3_NRDF"))
				nQtAlg := Iif(GVT->GVT_QTALG > 0, GVT->GVT_QTALG, TamSX3("GW3_NRDF")[1])

				// Zeros à esquerda = 2 - Retirar ou 3 - Preencher
				If GVT->GVT_ZEROS $ "2|3"
					cNrDF := GFEZapZero(cNrDF)
					If GVT->GVT_ZEROS == "3" .And. Len(cNrDF) < nQtAlg
						cNrDF := PadL(cNrDF, nQtAlg, "0")
					EndIf
				EndIf

				If Len(cNrDF) > nQtAlg
					oModel:SetErrorMessage(,,,,,"A quantidade de caracteres no Número do Documento de Frete ultrapassa o delimitado no cadastro da Espécie.","Informe um número com quantidade menor de caracteres.")
					Return .F.
				EndIf

				// Preenche o campo número do documento com o valor da variável formatada
				oModelGW3:LoadValue("GW3_NRDF", cNrDF)

				/* - Validação de aspa simples " ' " no começo da string ou no final da string
				feita para evitar mensagem de erro em tela
				*/
				lAspaInic := SUBSTR(AllTrim(oModelGW3:GetValue("GW3_NRDF")),1,1) == "'"
				lAspaFim  := SUBSTR(AllTrim(oModelGW3:GetValue("GW3_NRDF")),Len(AllTrim(oModelGW3:GetValue("GW3_NRDF"))),1) == "'"

				If  lAspaInic .Or. lAspaFim
					If GVT->GVT_FORMNM == "1"
						oModel:SetErrorMessage(,,,,,"Número do Documento de Frete com algarismos em formato diferente do parametrizado no cadastro de Espécie.","Informe um número com algarismos em formato compatível com o parametrizado no cadastro de Espécie do Documento de Frete.")
						Return .F.
					ElseIf GVT->GVT_FORMNM == "2"
						oModel:SetErrorMessage(,,,,,"Número do Documento de Frete com algarismos ou letras em formato diferente do parametrizado no cadastro de Espécie.","Informe um número com algarismos ou letras em formato compatível com o parametrizado no cadastro de Espécie do Documento de Frete.")
						Return .F.
						//Substituição de aspas simples por aspas duplas, no inicio e no final da string
					ElseIf GVT->GVT_FORMNM == "3"
						If lAspaInic .AND.  !lAspaFim
							oModelGW3:LoadValue("GW3_NRDF",'"'+SUBSTR(AllTrim(oModelGW3:GetValue("GW3_NRDF")),2,LEN(AllTrim(oModelGW3:GetValue("GW3_NRDF")))))
						ElseIf !lAspaInic .AND. lAspaFim
							oModelGW3:LoadValue("GW3_NRDF",SUBSTR(AllTrim(oModelGW3:GetValue("GW3_NRDF")),1,LEN(AllTrim(oModelGW3:GetValue("GW3_NRDF")))-1)+'"')
						ElseIf lAspaInic .AND. lAspaFim
							oModelGW3:LoadValue("GW3_NRDF",'"'+SUBSTR(AllTrim(oModelGW3:GetValue("GW3_NRDF")),2,LEN(AllTrim(oModelGW3:GetValue("GW3_NRDF")))-1)+'"')
						EndIf
					EndIf
				EndIf

				If GVT->GVT_FORMNM == "1" .And. !GFEVldForm(AllTrim(oModelGW3:GetValue("GW3_NRDF")), "IsDigit")
					oModel:SetErrorMessage(,,,,,"Número do Documento de Frete com algarismos em formato diferente do parametrizado no cadastro de Espécie.","Informe um número com algarismos em formato compatível com o parametrizado no cadastro de Espécie do Documento de Frete.")
					Return .F.
				ElseIf GVT->GVT_FORMNM == "2" .And. !GFEVldForm(AllTrim(oModelGW3:GetValue("GW3_NRDF")), "LetterOrNum")
					oModel:SetErrorMessage(,,,,,"Número do Documento de Frete com algarismos ou letras em formato diferente do parametrizado no cadastro de Espécie.","Informe um número com algarismos ou letras em formato compatível com o parametrizado no cadastro de Espécie do Documento de Frete.")
					Return .F.
				EndIf

			EndIf

		EndIf

		If Empty(cUniDF)
			cUniDF := "3"
		EndIf

		If cUniDF == "1"
			cChaveDF := (oModelGW3:GetValue("GW3_NRDF"))
		ElseIf cUniDF == "2"
			cChaveDF := (oModelGW3:GetValue("GW3_NRDF")) + (oModelGW3:GetValue("GW3_SERDF"))
		ElseIf cUniDF == "3"
			cChaveDF := (oModelGW3:GetValue("GW3_NRDF")) + (oModelGW3:GetValue("GW3_SERDF")) + DToS(oModelGW3:GetValue("GW3_DTEMIS"))
		EndIf


		For nI := 1 To Len(aFil)

			dbSelectArea("GW3")
			GW3->( dbSetOrder(11) )
			If GW3->( dbSeek(aFil[nI][1] + oModelGW3:GetValue("GW3_CDESP") + oModelGW3:GetValue("GW3_EMISDF") + cChaveDF) )

				oModel:SetErrorMessage(,,,,,"Já existe Documento de Frete cadastrado com a chave informada na Filial " + Iif(aFil[nI][1] == cFilAnt, "corrente", aFil[nI][1] + " - " + aFil[nI][2]),"Verifique se os dados informados estão corretos.")

				RestArea(aAreaGW3)
				RestArea(aAreaGW4)

				Return .F.
			EndIf
		Next
		cValDF := AllTrim(oModelGW3:GetValue("GW3_NRDF"))
		oModelGW3:SetValue("GW3_NRDF",cValDF)

		cValSerDF := AllTrim(oModelGW3:GetValue("GW3_SERDF"))
		oModelGW3:SetValue("GW3_SERDF",cValSerDF)

		RestArea(aAreaGW3)
		RestArea(aAreaGW4)
	EndIf

	lConferiu := .F.
	If !IsInCallStack("GFEA065In") //Se não houver chamada da função de integração

		oModelGW4 := oModel:GetModel("GFEA065_GW4")
		nLine     := oModelGW4:GetLine()

		If nOpc == MODEL_OPERATION_INSERT

			//Crédito PC
			cCredPC   := SuperGetMV("MV_GFEPC" ,.F.,"1",cFilAnt)
			cCredPCTF := SuperGetMV("MV_PICOTR",.F.,"2",cFilAnt)

			If Empty(cCredPC)
				cCredPC := "1"
			EndIf

			If Empty(cCredPCTF)
				cCredPCTF := "2"
			EndIf

			If cCredPC == "1"
				If (Posicione("GU3", 1, xFilial("GU3") + oModelGW3:GetValue("GW3_CDREM"), "GU3->GU3_EMFIL") == "1" .And. ;
				Posicione("GU3", 1, xFilial("GU3") + oModelGW3:GetValue("GW3_CDDEST"), "GU3->GU3_EMFIL") == "1")
					If SubStr(Posicione("GU3", 1, xFilial("GU3") + oModelGW3:GetValue("GW3_CDREM"), "GU3->GU3_IDFED"), 1, 8) == ;
					SubStr(Posicione("GU3", 1, xFilial("GU3") + oModelGW3:GetValue("GW3_CDDEST"), "GU3->GU3_IDFED"), 1, 8) .And. ;
					cCredPCTF == "2"
						oModelGW3:LoadValue("GW3_CRDPC", "2")
					Else
						oModelGW3:LoadValue("GW3_CRDPC", "1")
					EndIf
				Else
					oModelGW3:LoadValue("GW3_CRDPC", "1")
				EndIf
			EndIf

			dbSelectArea("GVT")
			GVT->( dbSetOrder(1) )
			If GVT->( dbSeek(xFilial("GVT") + oModelGW3:GetValue("GW3_CDESP")) ) .And. GVT->GVT_TPIMP == "3"
				oModelGW3:LoadValue("GW3_SITFIS", "6")
			EndIf

			//Verifica se existem notas de entrada associadas ao documento de frete.
			If !oModelGW4:IsEmpty()
				DbSelectArea("GV5")
				GV5->(DbSetOrder(1))
				For nI := 1 To oModelGW4:Length()
					oModelGW4:GoLine(nI)
					If !oModelGW4:IsDeleted()
						If GV5->(DbSeek(xFilial("GV5")+oModelGW4:GetValue("GW4_TPDC")))
							If GV5->GV5_SENTID == "1"
								lNfEnt := .T.
							EndIf
							If GV5->GV5_FRCTB == "2"
								lCusto := .T.
							EndIf
							If lNfEnt .And. lCusto
								Exit
							EndIf
						EndIf
					EndIf
				Next nI

				oModelGW4:GoLine(nLine)
			EndIf

			// Atribui o valor aos campos GW3_SITFIS e GW3_SITREC de acordo com o ERP integrado
			// e o parâmetro MV_ATUCTRC(1=Atualiza pelo GFE","2=Atualiza pelo Recebimento")
			If (nERP == "1" .And. (!lCusto .Or. (oModelGW3:GetValue("GW3_TPDF") == "3" .And. oModelGW3:GetValue("GW3_VLDF") == 0)));
			 .Or. (nERP == "2" .And. !lCusto)
				oModelGW3:SetValue("GW3_SITFIS", "1") // Não enviado
				oModelGW3:SetValue("GW3_SITREC", "6") // Não se Aplica
			ElseIf (nERP == "1" .And. cRatFis == "2" .And. lCusto) .Or. (nERP == "2" .And. lCusto)
				oModelGW3:SetValue("GW3_SITFIS", "6") // Não se Aplica
				oModelGW3:SetValue("GW3_SITREC", "1") // Não enviado
			Else
				oModelGW3:SetValue("GW3_SITREC", "1") // Não Enviado
				oModelGW3:SetValue("GW3_SITFIS", "1") // Não Enviado
			EndIf

			//Atualiza o campo tipo de contabilização
			oModelGW3:SetValue('GW3_TPCTB', Iif(lCusto,'2','1'))

		EndIf

		// Alteração referente a Edição de um documento de frete que seja vinculado a uma nota
		// de Uso e Consumo, sendo necessário que essa informação seja gravada também na alteração
		// do documento de frete. Trecho abaixo foi retirado do If que contempla apenas a inserção
		// de um novo documento, isto foi feito para minimizar qualquer risco de alterar um outro
		// campo, como o Credita PIS/COFINS.
		If nOpc == MODEL_OPERATION_INSERT .Or. nOpc == MODEL_OPERATION_UPDATE

			If !oModelGW4:IsEmpty()
				oModelGW4:GoLine(1)
				If !oModelGW4:IsDeleted()
					dbSelectArea("GW1")
					GW1->( dbSetOrder(1) )
					If GW1->( dbSeek(xFilial("GW1") + oModelGW4:GetValue("GW4_TPDC") + oModelGW4:GetValue("GW4_EMISDC") + ;
					oModelGW4:GetValue("GW4_SERDC") + oModelGW4:GetValue("GW4_NRDC")) ) .And. GW1->GW1_USO == "2"
						lDCUsoCons := .T.
					EndIf
				EndIf

				oModelGW4:GoLine(nLine)
			EndIf

		EndIf

		If nOpc != MODEL_OPERATION_DELETE
			If !oModelGW4:IsEmpty()
				For nI := 1 To oModelGW4:Length()
					oModelGW4:GoLine(nI)
					If !oModelGW4:IsDeleted() .And. !Empty(oModelGW4:GetValue("GW4_NRDC"))
						lTemDC := .T.
						Exit
					EndIf
				Next nI

				oModelGW4:GoLine(nLine)

				If !lTemDC
					oModel:SetErrorMessage(,,,,,"Não existem Documentos de Carga relacionados ao Documento de Frete.","O Documento de Frete deve possuir Documentos de Carga relacionados.")
					Return .F.
				EndIf
			Else
				oModel:SetErrorMessage(,,,,,"Não existem Documentos de Carga relacionados ao Documento de Frete.","O Documento de Frete deve possuir Documentos de Carga relacionados.")
				Return .F.
			EndIf

			//Ponto de Entrada Britania
			If ExistBlock("XGFEMODE")
				cRet := ExecBlock("XGFEMODE",.f.,.f.,{oModelGW3, oModelGW4})
				If cRet == .F.
					Return .F.
				EndIf
			EndIf
			//Fim Ponto de Entrada Britania

			If FwFldGet("GW3_TPDF") != "3"
				// Somente faz essa validação se o tipo de documento não for Complementar de Imposto
				If nBasImp > 0 .And. nBasImp != nVlDf .And. !(cTrbImp $ "53") .And. Abs(nBasImp - nVlDf) != nPedag
					oModel:SetErrorMessage(,,,,,STR0085,"Informe uma Base de Imposto maior ou altere o tipo de tributação do documento.") //"Documentos com Base de Imposto menor que o valor do documento devem ter tipo de tributação 'Reduzido'"
					Return .F.
				EndIf
			EndIf

			// Consignatário
			If !Empty(FwFldGet("GW3_CDCONS"))
				If Posicione("GU3", 1, xFilial("GU3") + FwFldGet("GW3_CDCONS"), "GU3_EMFIL") == "2"
					oModel:SetErrorMessage(,,,,,"O consignatário do frete não é Filial.",STR0018)
					Return .F.
				EndIf
			EndIf

			// Retirada esta parte por não haver nescessidade no programa pois o mesmo na +- a linha 778 não permite incluir um DF sem DC
			/*//Altera a situação de documento de frete sem documento de carga vinculado.
			//Autor: Felipe Mendes
			//Data: 21/01/10
			dbSelectArea("GW4")
			dbSetOrder(01)
			If !(dbSeek(xFilial("GW4")+oModel:getValue("GFEA065_GW3","GW3_EMISDF")+oModel:getValue("GFEA065_GW3","GW3_CDESP")+oModel:getValue("GFEA065_GW3","GW3_SERDF")+oModel:getValue("GFEA065_GW3","GW3_NRDF")+DTOS(oModel:getValue("GFEA065_GW3","GW3_DTEMIS"))) ) .AND. ;
			Empty(FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC")+FwFldGet("GW4_TPDC"))

				oModel:SetValue("GFEA065_GW3","GW3_SIT","2")
				oView:EvalChanges("GFEA065_GW3")

			EndIf*/

			// Tributação - Não Tributado ou Isento
			If FwFldGet("GW3_TRBIMP") == "2"/*.OR.FwFldGet("GW3_TRBIMP") == "5"*/
				If FwFldGet("GW3_VLIMP") != 0.OR.FwFldGet("GW3_BASIMP") != 0
					oModel:SetErrorMessage(,,,,,"Valor e Base de Imposto maiores que zero.","Quando a tributação informada for 'Isento/Não-tributado', o Valor e a Base de Imposto devem ser iguais a zero.")
					Return .F.
				EndIf
			ElseIf FwFldGet("GW3_TRBIMP") == "6" //Se a tributação for "Outros"
				If FwFldGet("GW3_BASIMP") == 0
					oModel:SetErrorMessage(,,,,,"Base de Imposto não informada.","Quando a tributação for 'Outros', a Base de Imposto deve ser informada.")
					Return .F.
				EndIf
			Else
				If FwFldGet("GW3_VLIMP") == 0 .Or. FwFldGet("GW3_BASIMP") == 0 .Or. FwFldGet("GW3_PCIMP") == 0
					oModel:SetErrorMessage(,,,,,"Valor, Base e Alíquota de Imposto não informados.","Quando a tributação for 'Tributado', 'Substituição Tributária', 'Diferido' ou 'Presumido', o Valor, a Base e a Alíquota do Imposto devem ser informados.")
					Return .F.
				EndIf
			EndIf

			/* Definição Credito ICMS */
			// Definindo o campo CRDICM para os tipos de tributação
			If oModelGW3:GetValue("GW3_TRBIMP") $ "3;4;7"
				// Quando o tipo de tributação for "Substituição Tributária", "Diferida" ou "Presumida"
				// é verificado o parâmetro "ICMS ST", sendo 1 igual a tributado e 2 igual a não
				If cIcmsSt == "1"
					oModelGW3:LoadValue("GW3_CRDICM", "1")
				Else
					oModelGW3:LoadValue("GW3_CRDICM", "2")
				EndIf
			ElseIf oModelGW3:GetValue("GW3_TRBIMP") $ "2;6"
				// Quando o tipo for "Isento" ou "Outros", o documento não será tributado
				oModelGW3:LoadValue("GW3_CRDICM", "2")
			Else
				// O else é referente aos valores "Tributado" ou "Reduzido", nesse caso o documento será tributado
				oModelGW3:LoadValue("GW3_CRDICM", "1")
			EndIf 
			// Finalizada a definição do crédito de ICMS conforme tipo de tributação			

			// Após definir o Crédito de ICMS pelo tipo de tributação, caso esse seja Sim é validado o parâmetro da Forma de Crédito de ICMS
			If oModelGW3:GetValue("GW3_CRDICM") == "1"
				If cCredIcms == "1" //Tributado
					// Este parâmetro indica se o Crédito ICMS é pela Regra Sistema(Crédito Total)
					// ou se é Conforme Itens Nota(Crédito Parcial), respectivamente igual a 1 e 2
					If cFormCredICMS == "2"
						// Opção referente ao Crédito de ICMS Conforme Itens Nota(Crédito Parcial)
						nLinha := 1
						dbSelectArea("GW8")
						dbSetOrder(2)
						If dbSeek(xFilial("GW8")+FwFldGet("GW4_TPDC", nLinha)+FwFldGet("GW4_EMISDC", nLinha)+FwFldGet("GW4_SERDC", nLinha)+FwFldGet("GW4_NRDC", nLinha))
							// Percorre todos os itens do documento de carga relacionado ao documento de frete
							While !EoF() .And. GW8->GW8_FILIAL+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC == ;
							xFilial("GW8")+FwFldGet("GW4_TPDC", nLinha)+FwFldGet("GW4_EMISDC", nLinha)+FwFldGet("GW4_SERDC", nLinha)+FwFldGet("GW4_NRDC", nLinha)
								// Verifica se o item possui a informação de credita ICMS como Sim
								// Caso possua atribui verdadeiro a variável que indica se existe algum item que credita ICMS
								// Senão passa ao próximo item deste documento de carga e depois ao próximo documento de carga do docto frete
								If GW8->GW8_CRDICM == "1"
									// Atribui verdadeiro a variável que indica se existe algum item que credita ICMS
									lCrdSim := .T.
									EXIT // Encerra o While dos itens do documento de carga, pois já existe um que credita ICMS
								EndIf
								GW8->(dbSkip())
							EndDo
							nLinha++
						EndIf
						// Verifica a variável que indica se existe algum item que possua o Crédito de ICMS como Sim
						// Caso não exista o documento de frete não credita ICMS, senão o documento mantém o crédito de ICMS
						If lCrdSim == .F.
							//Credita como Não
							oModelGW3:LoadValue("GW3_CRDICM", "2")
						Endif
					Else
						// Opção referente ao Crédito de ICMS Regra Sistema(Crédito Total)
						// Verifica se o docto frete possui documentos relacionados que sejam Uso e Consumo
						If lDCUsoCons 
							dbSelectArea("GW1")
							dbSetOrder(1)
							dbSeek(xFilial("GW1")+oModelGW3:GetValue("GW3_EMISDF")+oModelGW3:GetValue("GW3_CDESP")+oModelGW3:GetValue("GW3_SERDF")+oModelGW3:GetValue("GW3_NRDF")+DTOS(oModelGW3:GetValue("GW3_DTEMIS")))
							// Verificação do sentido da nota fiscal, sendo 1 igual a Entrada
							If(Posicione("GV5", 1, xFilial("GV5") + FwFldGet("GW4_TPDC"), "GV5_SENTID") == "1")
								//Credita como Não
								oModelGW3:LoadValue("GW3_CRDICM","2")
							EndIF
						EndIF	
					EndIf
				Else
					//Credita como Não
					oModelGW3:LoadValue("GW3_CRDICM","2")
				EndIf
			EndIf
			/* Fim Definição Credito ICMS */

			/* Conferência de Frete */
			lAprovar := GFEA065CO(oModel)
			If !lAprovar
				oModel:LoadValue("GFEA065_GW3" ,"GW3_SIT","2")
				oModel:LoadValue("GFEA065_GW3" ,"GW3_MOTBLQ",cMotBloq)
				oModel:LoadValue("GFEA065_GW3" ,"GW3_DTBLQ",DDATABASE)

				oModel:LoadValue("GFEA065_GW3" ,"GW3_MOTAPR",'')
				oModel:LoadValue("GFEA065_GW3" ,"GW3_DTAPR" ,CtoD('  /  /  '))
				oModel:LoadValue("GFEA065_GW3" ,"GW3_USUAPR",'')
			Else
				oModel:SetValue("GFEA065_GW3","GW3_SIT","3")
				oModel:SetValue("GFEA065_GW3","GW3_MOTBLQ","")
				oModel:SetValue("GFEA065_GW3","GW3_MOTREC","")
				oModel:SetValue("GFEA065_GW3","GW3_MOTFIS","")
				oModel:SetValue("GFEA065_GW3","GW3_DTAPR",DDATABASE)
			EndIf
		EndIf

		//Calcula o PIS/COFINS do Documento de Frete
		If (nOpc == MODEL_OPERATION_INSERT .Or. nOpc == MODEL_OPERATION_UPDATE)

			/*Verifica tipo de imposto da especie do documento*/
			dbSelectArea("GVT")
			dbSetOrder(1)
			If dbSeek(xFilial("GVT")+cCdEsp)
				If GVT->GVT_TPIMP == "1"
					If Empty(oModelGW3:GetValue("GW3_CTE"))
						If lChvCte .And. ( Posicione("GU3", 1, xFilial("GU3")+oModelGW3:GetValue("GW3_EMISDF"), "GU3_CTE")) == "1" .And. GVT->GVT_CHVCTE == "1"
							oModel:SetErrorMessage(,,,,,"A Chave do CT-e não foi informada.","A Espécie do Documento de Frete obriga a digitação do campo Chave CT-e.")
							Return .F.
						ElseIf Posicione("GU3", 1, xFilial("GU3")+oModelGW3:GetValue("GW3_EMISDF"), "GU3_CTE") == "1" .And. GVT->GVT_CHVCTE == "1"
							oModel:SetErrorMessage(,,,,,"A Chave do CT-e não foi informada.","O Emissor do Documento de Frete está parametrizado para emitir CT-e. O campo Chave CT-e deve ser preenchido.")
							Return.F.
						EndIf
					EndIf

					aRetVldCte := GFE065VCTE(cChvCte, cEmissor, cSerie, cNumero, dDataEmis)
					If !aRetVldCte[1]
						If !(Empty(oModelGW3:GetValue("GW3_CTE"))) .and. (GVT->GVT_CHVCTE == "2") .And. Posicione("GU3", 1, xFilial("GU3")+oModelGW3:GetValue("GW3_EMISDF"), "GU3_CTE") == "1"
							oModel:SetErrorMessage(,,,,,"Chave Ct-e inválida:" + CRLF + aRetVldCte[2],"Informe uma Chave de CT-e válida.")
							Return .F.
						elseif ((!lChvCte) .Or. (GVT->GVT_CHVCTE == "1")) .And. Posicione("GU3", 1, xFilial("GU3")+oModelGW3:GetValue("GW3_EMISDF"), "GU3_CTE") == "1"
							oModel:SetErrorMessage(,,,,,"Chave Ct-e inválida:" + CRLF + aRetVldCte[2],"Informe uma Chave de CT-e válida.")
							Return .F.
						EndIf
					Else
						If !GFEA065CTE(.T.)
							Return .F.
						EndIf
					EndIf
				EndIf
			EndIf
			If FwFldGet("GW3_TPDF") == "1" .OR. FwFldGet("GW3_TPDF") == "3" .OR. FwFldGet("GW3_TPDF") == "5"
				For nCont := 1 To oModelGW4:GetQtdLine()
					oModelGW4:GoLine( nCont )
					If !oModelGW4:isDeleted()
						dbSelectArea("GW4")
						dbSetOrder(2)
						dbSeek(xFilial("GW4")+FwFldGet("GW4_EMISDC", nCont)+FwFldGet("GW4_SERDC", nCont)+FwFldGet("GW4_NRDC", nCont)+FwFldGet("GW4_TPDC", nCont))
						While !Eof() .AND. GW4->GW4_FILIAL + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC + GW4->GW4_TPDC == ;
						xFilial("GW4") + FwFldGet("GW4_EMISDC", nCont) + FwFldGet("GW4_SERDC", nCont) + FwFldGet("GW4_NRDC", nCont) + FwFldGet("GW4_TPDC", nCont)
							dbSelectArea("GW3")
							dbSetOrder(1)
							If dbSeek(xFilial("GW3")+GW4->GW4_CDESP+GW4->GW4_EMISDF+GW4->GW4_SERDF+GW4->GW4_NRDF+DTOS(GW4->GW4_DTEMIS))
								If  GW3->GW3_CDESP        + GW3->GW3_EMISDF         + GW3->GW3_SERDF        + GW3->GW3_NRDF        + DtoS(GW3->GW3_DTEMIS) !=  ;
								FwFldGet("GW3_CDESP") + FwFldGet("GW3_EMISDF")  + FwFldGet("GW3_SERDF") + FwFldGet("GW3_NRDF") + DtoS(FwFldGet("GW3_DTEMIS"))
									If GW3->GW3_TPDF == FwFldGet("GW3_TPDF") /*GW3_TPDF == "1".OR.GW3_TPDF == "2".OR.GW3_TPDF == "3".OR.GW3_TPDF == "5" */
										oModel:SetErrorMessage(,,,,,"Tentativa de vincular o mesmo Documento de Carga em mais de um Documento de Frete do mesmo tipo.","Por favor, verifique as informações:"+CRLF+CRLF+"- Documento de carga "+alltrim(GW4->GW4_NRDC)+" cd. Emissor "+alltrim(GW4->GW4_EMISDC)+" vinculado ao documento de frete "+alltrim(GW3->GW3_NRDF)+".")
										Return .F.
									EndIf
								EndIf
							EndIf
							dbSelectArea("GW4")
							GW4->( DbSkip() )
						EndDo
					EndIf
				Next nCont
			EndIf

			//Natureza SPED
			cCredPCTF := SuperGetMV("MV_PICOTR",.F.,"2",cFilAnt)

			If Empty(cCredPCTF)
				cCredPCTF := "2"
			EndIf

			If (Posicione("GU3", 1, xFilial("GU3") + oModelGW3:GetValue("GW3_CDREM") , "GU3_EMFIL") == "1" .And. ;
			Posicione("GU3", 1, xFilial("GU3") + oModelGW3:GetValue("GW3_CDDEST"), "GU3_EMFIL") == "1") .And. ;
			(SubStr(Posicione("GU3", 1, xFilial("GU3") + oModelGW3:GetValue("GW3_CDREM"), "GU3->GU3_IDFED"), 1, 8) == ;
			SubStr(Posicione("GU3", 1, xFilial("GU3") + oModelGW3:GetValue("GW3_CDDEST"), "GU3->GU3_IDFED"), 1, 8));

				If cCredPCTF == "2"

					oModelGW3:LoadValue("GW3_NATFRE", "4")

				Else

					oModelGW3:LoadValue("GW3_NATFRE", "0")

					//Trata o campo GW8_TRIBP.
					//For uma transferencia, o parametro está como "Com direito a credito"
					//E a finalidade de uso da nota for "Industrialização".
					dbSelectArea("GW1")
					GW1->( dbSetOrder(01) )
					GW1->( dbSeek(xFilial("GW1")+oModel:getValue("GFEA065_GW4","GW4_TPDC")+oModel:getValue("GFEA065_GW4","GW4_EMISDC")+oModel:getValue("GFEA065_GW4","GW4_SERDC")+oModel:getValue("GFEA065_GW4","GW4_NRDC")) )

					If GW1->GW1_USO == "1"
						lTribPC := .T.
					EndIf

				EndIf

			ElseIf Posicione("GV5", 1, xFilial("GV5") + oModelGW4:GetValue("GW4_TPDC", 1), "GV5_SENTID") != "1"

				oModelGW3:LoadValue("GW3_NATFRE", "0")

			Else

				If oModelGW3:GetValue("GW3_CRDPC") == "1"

					oModelGW3:LoadValue("GW3_NATFRE", "2")

				Else

					oModelGW3:LoadValue("GW3_NATFRE", "3")

				EndIf

			EndIf

			cParamRat := SuperGetMV('MV_CRIRAT',.F.,'5')

			If cParamRat == '5'
				GFEMsgErro(STR0086) //"Parâmetro MV_CRIRAT (Critério de Rateio) não está cadastrado"
			EndIf

			If cParamRat $ '1;4'

				For nCont := 1 To oModelGW4:GetQtdLine()

					oModelGW4:GoLine( nCont )

					If !(oModelGW4:IsDeleted(nCont))

						//Verificação para que caso o Parametro de Rateio seja por peso ou volume e os mesmos
						//venham zerados, seja atribuido a quantidade.

						dbSelectArea("GW8")
						dbSetOrder(1)
						dbSeek(xFilial("GW8")+oModel:getValue("GFEA065_GW4","GW4_TPDC")+oModel:getValue("GFEA065_GW4","GW4_EMISDC")+oModel:getValue("GFEA065_GW4","GW4_SERDC")+oModel:getValue("GFEA065_GW4","GW4_NRDC"))
						While !Eof() .And. xFilial("GW8")+oModel:getValue("GFEA065_GW4","GW4_TPDC")+oModel:getValue("GFEA065_GW4","GW4_EMISDC")+oModel:getValue("GFEA065_GW4","GW4_SERDC")+oModel:getValue("GFEA065_GW4","GW4_NRDC") == GW8->GW8_FILIAL+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC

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

			//------------------------------------------------//
			/*Alteração referente ao chamado TPREH6 - Britania*/
			If GFEVerCmpo({"GVT_CRDPC"})
				If GVT->GVT_CRDPC == "2"
					oModelGW3:LoadValue("GW3_CRDPC", "1")
				ElseIf GVT->GVT_CRDPC == "3"
					oModelGW3:LoadValue("GW3_CRDPC", "2")
				EndIf
			EndIf
			//-------------------------------------------------//

			For nCont := 1 To oModelGW4:GetQtdLine()
				oModelGW4:GoLine( nCont )

				If !(oModelGW4:IsDeleted(nCont))

					If IsInCallStack("GFEA115") .or. IsInCallStack("GFEA118")						

						// Só permiti incluir Documentos de Cargas, se algum trecho for o Emissor e verifica se a entrega é obrigatoria
						dbSelectArea("GW1")
						dbSetOrder(1)	
						If dbSeek(If(Empty(oModel:getValue("GFEA065_GW4","GW4_FILIAL")),xFilial("GW4"),oModel:getValue("GFEA065_GW4","GW4_FILIAL"))+oModel:getValue("GFEA065_GW4","GW4_TPDC")+oModel:getValue("GFEA065_GW4","GW4_EMISDC")+oModel:getValue("GFEA065_GW4","GW4_SERDC")+oModel:getValue("GFEA065_GW4","GW4_NRDC"))			   
							dbSelectArea("GWU")
							dbSetOrder(1)
							dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC)
							lTrechoEmi := .F.
							While !Eof() .And. GWU->GWU_FILIAL+GWU->GWU_CDTPDC+GWU->GWU_EMISDC+GWU->GWU_SERDC+GWU->GWU_NRDC == ;
							GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC
								dbSelectArea("GU3")
								GU3->(DbSetOrder(1))
								GV5->(DbSetOrder(1)) //GV5_FILIAL+GV5_CDTPDC
								If GU3->(DbSeek(xFilial('GU3')+oModelGW3:getValue("GW3_EMISDF"))) .And. GV5->(DbSeek(xFilial('GV5')+GW1->GW1_CDTPDC))
									If GWU->GWU_CDTRP == oModelGW3:getValue("GW3_EMISDF") .And. Empty(GWU->GWU_DTENT) .And. GU3->GU3_ENTOBR == '1' .And. GV5->GV5_SENTID $ '23'
										oModel:SetErrorMessage(,,,,,"Tentativa de vincular um Documento de Carga sem entrega para esse Emissor.","É necessário realizar a entrega do Documento de Carga: "+CRLF+CRLF+"- Série: " +alltrim(GW1->GW1_SERDC) + " Documento de carga: "+alltrim(GW1->GW1_NRDC)+".")
										Return .F.
									EndIf
									lTrechoEmi := .T.
								EndIf

								dbSelectArea("GWU")
								DbSkip()
							EndDo

						EndIf

						If !lTrechoEmi
							oModel:SetErrorMessage(,,,,,"Tentativa de inclusão de Documentos de Carga sem trecho atendido pelo Emissor.","Verifique se existem cálculos vinculados ao Documento de Carga.")
							Return .F.
						EndIf
						If lTrechoEmi
							If !GFEA65CAL(oModelGW4)
								Return .F.
							EndIf													
						EndIf						
					EndIf
					dbSelectArea("GW8")
					dbSetOrder(1)
					dbSeek(xFilial("GW8")+oModel:getValue("GFEA065_GW4","GW4_TPDC")+oModel:getValue("GFEA065_GW4","GW4_EMISDC")+oModel:getValue("GFEA065_GW4","GW4_SERDC")+oModel:getValue("GFEA065_GW4","GW4_NRDC"))
					While !Eof() .And. xFilial("GW8")+oModel:getValue("GFEA065_GW4","GW4_TPDC")+oModel:getValue("GFEA065_GW4","GW4_EMISDC")+oModel:getValue("GFEA065_GW4","GW4_SERDC")+oModel:getValue("GFEA065_GW4","GW4_NRDC") == GW8->GW8_FILIAL+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC

						If GW8->GW8_TRIBP == '1'
							lTrechoPC := .T.
						EndIf
						If cParamRat == '1' //Peso

							If GW8->GW8_TRIBP== '1' .Or. lTribPC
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

							If GW8->GW8_TRIBP== '1' .Or. lTribPC
								nQtdPISCOF += GW8->GW8_VALOR
							EndIf

							nQtdTotal += GW8->GW8_VALOR

						ElseIf cParamRat == '4' //Quantidade

							If GW8->GW8_TRIBP== '1' .Or. lTribPC
								nQtdPISCOF += GW8->GW8_QTDE
							EndIf

							nQtdTotal += GW8->GW8_QTDE

						ElseIf cParamRat == '3' //Volume

							If GW8->GW8_TRIBP== '1' .Or. lTribPC
								nQtdPISCOF += GW8->GW8_VOLUME
							EndIf

							nQtdTotal += GW8->GW8_VOLUME

						EndIf
						dbSelectArea("GW8")
						DbSkip()
					EndDo

				EndIf
			Next nCont

			nVlDoc := oModelGW3:getValue("GW3_VLDF")

			If nVlDoc != 0 .And. M->GW3_PEDAG != 0 .And. Posicione("GVT", 1, xFilial('GVT') + M->GW3_CDESP, "GVT_TPIMP") != '2'

				If M->GW3_PDGFRT == "1" .And. M->GW3_PDGPIS == "2"

					nVlDoc -= M->GW3_PEDAG

				ElseIf M->GW3_PDGFRT == "2" .And. M->GW3_PDGPIS == "1"

					nVlDoc += M->GW3_PEDAG

				EndIf

			EndIf

			If Posicione("GVT", 1, xFilial("GVT") + oModelGW3:GetValue("GW3_CDESP"), "GVT_TPIMP") == "2" .And. ;
			SuperGetMV('MV_ISSBAPI',,'2') $ "2N"

				nVlDoc -= oModelGW3:GetValue("GW3_VLIMP")

				If nVlDoc < 0
					nVlDoc := 0
				EndIf

			EndIf

			If Posicione("GVT", 1, xFilial("GVT") + oModelGW3:GetValue("GW3_CDESP"), "GVT_TPIMP") == "1" .And. ;
			SuperGetMV('MV_ICMBAPI',,'2') $ "2N"

				nVlDoc -= oModelGW3:GetValue("GW3_IMPRET")

				If nVlDoc < 0
					nVlDoc := 0
				EndIf

			EndIf  
			nVlBasePIS := nVlDoc * nQtdPISCOF / nQtdTotal
			nVlBaseCO  := nVlDoc * nQtdPISCOF / nQtdTotal

			nVlPIS  := GFETratDec((nVlBasePIS * (SuperGetMV('MV_PCPIS' ,.F.,0) / 100)),0,.T.)
			nVLCO   := GFETratDec((nVlBaseCO  * (SuperGetMV('MV_PCCOFI',.F.,0) / 100)),0,.T.)


			If !lTrechoPC .And. nVlBasePIS == 0 .And. nVlBaseCO == 0
				oModelGW3:LoadValue("GW3_CRDPC", "2")
			Else
				// Não deve gravar valores negativos nos casos em que o documento de frete
				// está sendo integrado com valor do pedágio maior que o total do documento.
				If nVlBasePIS < 0 .And. nVlBaseCO < 0
					nVlBasePIS := 0
					nVlBaseCO  := 0
					nVlPIS     := 0
					nVLCO      := 0
				EndIf
				oModelGW3:SetValue("GW3_BASCOF", nVlBaseCO)
				oModelGW3:SetValue("GW3_VLCOF" , nVlCO)
				oModelGW3:SetValue("GW3_BASPIS", nVlBasePIS)
				oModelGW3:SetValue("GW3_VLPIS" , nVLPIS)
			EndIf

			If oModel:GetValue( 'GFEA065_GW3', 'GW3_NATFRE')== "2" .and. oModel:GetValue( 'GFEA065_GW3', 'GW3_CRDPC') == "2"
				oModelGW3:LoadValue("GW3_NATFRE", "3")
			Endif
			
		
			//Se estiver parametrizado para TES automático, então calcula
			if lCpoTES .AND. cTesAuto == "1"
				cTes := oModelGW3:GetValue("GW3_TES")
				If Empty( cTes )
					cTpImp  := Posicione("GVT", 1, xFilial("GVT") + oModelGW3:GetValue("GW3_CDESP"), "GVT_TPIMP")
					aForLoj := GFEA055GFL(oModelGW3:GetValue("GW3_EMISDF"))
					cTes := GFE065TES(cTes, cTpImp, oModelGW3:GetValue("GW3_TRBIMP"), oModelGW3:GetValue("GW3_CRDICM"), oModelGW3:GetValue("GW3_CRDPC"), aForLoj)
					oModel:SetValue("GFEA065_GW3", "GW3_TES", cTes)
				EndIf
			EndIf
		EndIf

		RestArea( aAreaGW4 )
		RestArea( aAreaGW3 )
		RestArea( aArea )

	Else
		If nOpc == MODEL_OPERATION_UPDATE

			If oModel:GetValue( 'GFEA065_GW3', 'GW3_SITFIS') $ "25" //"Atualizar Fiscal ERP"
				GFEA065IPG("1",oModel:GetValue( 'GFEA065_GW3', 'GW3_SITFIS'),oModel,@aRet)

				If !Empty(aRet[2])
					If !aRet[1] //Retorno Falso
						oModel:SetValue( 'GFEA065_GW3', 'GW3_SITFIS', "3") //Situação Rejeitado
						oModel:SetValue( 'GFEA065_GW3', 'GW3_MOTFIS', AllTrim(aRet[3]) )
					Else //Retorno Verdadeiro
						oModel:SetValue( 'GFEA065_GW3', 'GW3_SITFIS', "4") //Situação Atualizado
						oModel:SetValue( 'GFEA065_GW3', 'GW3_MOTFIS', " ")
						lGfeAtu := .T.
					EndIf
				EndIf

			EndIf

			If oModel:GetValue( 'GFEA065_GW3', 'GW3_SITREC') $ "25" //"Atualizar Aprop Desp ERP"
				GFEA065IPG("2",oModel:GetValue( 'GFEA065_GW3', 'GW3_SITREC'),oModel,@aRet)

				If !Empty(aRet[2])
					If !aRet[1] //Retorno Falso
						oModel:SetValue( 'GFEA065_GW3', 'GW3_SITREC', "3") //Situação Rejeitado
						oModel:SetValue( 'GFEA065_GW3', 'GW3_MOTREC', AllTrim(aRet[3]) )
					Else //Retorno Verdadeiro
						oModel:SetValue( 'GFEA065_GW3', 'GW3_SITREC', "4") //Situação Atualizado
						oModel:SetValue( 'GFEA065_GW3', 'GW3_MOTREC', " ")
					EndIf
				EndIf
			EndIf

		EndIf

	EndIf

Return .T.

//-------------------------------------------------------------------

Static Function GFEVldForm(cStr, cFun)

	Local nI

	For nI := 1 To Len(cStr)

		If &("!" + cFun + "('" + SubStr(cStr, nI) + "')")
			Return .F.
		EndIf

	Next

Return .T.

//-------------------------------------------------------------------

Function GFEZapZero(cStr)

	Local nI
	Local nPos := 2

	If SubStr(cStr, 1, 1) != "0"
		Return cStr
	EndIf

	For nI := 2 To Len(cStr)

		If SubStr(cStr, nI, 1) == "0"
			nPos++
		Else
			Exit
		EndIf

	Next

Return SubStr(cStr, nPos)

/*-------------------------------------------------------------------
Realiza a gravação do documento de frete na base e chama a rotina de
contabilização
-------------------------------------------------------------------*/
Static Function GFEA065CMT(oModel)

	Local lRet       := .T.
	Local lExistCamp := GWF->(FieldPos("GWF_CDESP")) > 0 .And. GWF->(FieldPos("GWF_EMISDF")) > 0 .And. GWF->(FieldPos("GWF_SERDF")) > 0 .And. GWF->(FieldPos("GWF_NRDF")) > 0 .And. GWF->(FieldPos("GWF_DTEMDF")) > 0 .And. (FindFunction("GFEA065VFIX") .And. GFEA065VFIX())
	Local aRetRateio := {}
	Local nQtLinhas  := 0
	Local nI         := 1
	Local oModelGW4  := oModel:getModel("GFEA065_GW4")
	Local oModelGW3  := oModel:getModel("GFEA065_GW3")
	Local aCalcProv  := {} // Receberá os cálculos dos documentos de frete do documento de carga
	Local cCidDest	 := ""
	Local cCidEmis := ""
	Local dDataMod   := oModel:getValue("GFEA065_GW3","GW3_DTENT")

	//Atualiza automaticamente a data base do sistema na virada do dia
	FwDateUpd(.T.)

	// Caso seja informada uma data diferente da atual para o
	// documento, deve assumir o que foi informado pelo usuário
	If oModel:getOperation() != MODEL_OPERATION_DELETE .And. dDataDf != dDataMod
		oModel:GetModel('GFEA065_GW3'):SetValue('GW3_DTENT',dDataMod)
	ElseIf oModel:GetOperation() == MODEL_OPERATION_INSERT
		oModel:GetModel('GFEA065_GW3'):SetValue('GW3_DTENT',dDataBase)
	EndIf

	If IsInCallStack("GFEA065In")
		If oModel:getOperation() == MODEL_OPERATION_INSERT .OR. oModel:getOperation() == MODEL_OPERATION_UPDATE
			cCidDest := POSICIONE("GU3", 1, xFilial("GU3") + oModel:getValue("GFEA065_GW3","GW3_CDDEST"), "GU3_NRCID")
			oModel:LoadValue("GFEA065_GW3", "GW3_UFDEST", POSICIONE("GU7", 1, xFilial("GU7") + cCidDest, "GU7_CDUF"))
			//Para enviar para o mapa a UF do transportador.
			cCidEmis := Posicione("GU3", 1, oModel:getValue("GFEA065_GW3","GW3_EMISDF"),"GU3_NRCID")
			oModel:LoadValue("GFEA065_GW3", "GW3_UFEMIS", POSICIONE("GU7", 1, xFilial("GU7") + cCidEmis, "GU7_CDUF"))
		EndIf
	EndIf

	If !IsInCallStack("GFEA065In") //Se não houver chamada da função de integração

		// Verifica se há documentos de carga relacionados ao documento de frete
		For nI := 1 to oModelGW4:getQtdLine()

			// Conta as linhas válidas, ou seja, que não foram deletadas
			if !oModelGW4:isDeleted(nI)
				nQtLinhas++
			EndIf

			If oModelGW4:isDeleted(nI) .OR. oModel:getOperation() == MODEL_OPERATION_DELETE
				// Obtem o número do cálculo normal ao qual o documento de carga está vinculado
				// Como está sendo eliminado do documento de frete, deve reverter a eliminação da provisão
				// ocorrida quando o documento de carga foi vinculado ao documento de frete
				dbSelectArea("GWH")
				dbSetOrder(2)
				If dbSeek(xFilial("GWH")+oModelGW4:getValue("GW4_TPDC")+oModelGW4:getValue("GW4_EMISDC")+oModelGW4:getValue("GW4_SERDC")+oModelGW4:getValue("GW4_NRDC"))
					While !Eof() .AND.;
					xFilial("GWH")                   == GWH->GWH_FILIAL .AND.;
					oModelGW4:getValue("GW4_TPDC")   == GWH->GWH_CDTPDC .AND.;
					oModelGW4:getValue("GW4_EMISDC") == GWH->GWH_EMISDC .AND.;
					oModelGW4:getValue("GW4_SERDC")  == GWH->GWH_SERDC  .AND.;
					oModelGW4:getValue("GW4_NRDC")   == GWH->GWH_NRDC

						dbSelectArea("GWF")
						dbSetOrder(1)
						if dbSeek(xFilial("GWF")+GWH->GWH_NRCALC)
							If GWF->GWF_TPCALC $ "16" // 1-Normal, 6-Redespacho
								nPos := aScan(aCalcProv,{|x| x == GWF->GWF_NRCALC})
								if nPos == 0
									aAdd(aCalcProv,GWF->GWF_NRCALC)
								EndIf
							EndIf
						EndIf
						dbSelectArea("GWH")
						dbSkip()
					EndDo
				EndIf
			EndIf
		Next nI

		// Documento de frete está sendo eliminado ou todos os documentos de carga foram desvinculados
		If oModel:getOperation() == MODEL_OPERATION_DELETE .OR. nQtLinhas == 0

			// Elimina Rateio Contábeis do Documento de Frete
			dbSelectArea("GWM")
			dbSetOrder(1)
			dbSeek(xFilial("GWM")+"2"+oModel:getValue("GFEA065_GW3","GW3_CDESP")+oModel:getValue("GFEA065_GW3","GW3_EMISDF")+oModel:getValue("GFEA065_GW3","GW3_SERDF")+oModel:getValue("GFEA065_GW3","GW3_NRDF")+DTOS(oModel:getValue("GFEA065_GW3","GW3_DTEMIS")))
			While !Eof().AND.;
			GWM->GWM_FILIAL == xFilial("GWM").AND.;
			GWM->GWM_TPDOC  == "2".AND.;
			GWM->GWM_CDESP  == oModel:getValue("GFEA065_GW3","GW3_CDESP" ).AND.;
			GWM->GWM_CDTRP  == oModel:getValue("GFEA065_GW3","GW3_EMISDF").AND.;
			GWM->GWM_SERDOC == oModel:getValue("GFEA065_GW3","GW3_SERDF" ).AND.;
			GWM->GWM_NRDOC  == oModel:getValue("GFEA065_GW3","GW3_NRDF"  ).AND.;
			GWM->GWM_DTEMIS == oModel:getValue("GFEA065_GW3","GW3_DTEMIS")
				RecLock("GWM",.F.)
				dbDelete()
				MsUnlock("GWM")
				dbSelectArea("GWM")
				dbSkip()
			EndDo

			// Elimina os Movimentos Contábeis do Documento de Frete
			dbSelectArea("GWA")
			dbSetOrder(3)
			dbSeek(xFilial("GWA")+"2"+oModel:getValue("GFEA065_GW3","GW3_NRDF"))
			While !Eof().AND.;
			GWA->GWA_FILIAL == xFilial("GWA").AND.;
			GWA->GWA_TPDOC  == "2".AND.;
			GWA->GWA_NRDOC  == oModel:getValue("GFEA065_GW3","GW3_NRDF")
				RecLock("GWA",.F.)
				dbDelete()
				MsUnlock("GWA")
				dbSelectArea("GWA")
				dbSkip()
			EndDo
		EndIf
	EndIf

	If oModel:getOperation() == MODEL_OPERATION_DELETE
		aCalcRel := {}
	EndIf
	//Trata relacionamento das tabelas GW3 X GWF
	If lExistCamp .And. (lConferiu .Or. oModel:getOperation() == MODEL_OPERATION_DELETE)
	
		dbSelectArea("GWF")
		GWF->(dbSetOrder(1))//GWF_FILIAL+GWF_NRCALC
		
		//Apaga as informações do documento de frete que encontram-se no cálculo
		cQuery := " SELECT R_E_C_N_O_ RECNOGWF"
		cQuery += "   FROM"+RetSqlName('GWF') 
		cQuery += "  WHERE GWF_FILIAL = '"+xFilial('GWF')+"'"
		cQuery += "    AND GWF_CDESP  = '"+oModelGW3:getValue("GW3_CDESP") +"'"
		cQuery += "    AND GWF_EMISDF = '"+oModelGW3:getValue("GW3_EMISDF")+"'"
		cQuery += "    AND GWF_SERDF  = '"+oModelGW3:getValue("GW3_SERDF") +"'"
		cQuery += "    AND GWF_NRDF   = '"+oModelGW3:getValue("GW3_NRDF")  +"'"
		cQuery += "    AND GWF_DTEMDF = '"+DtoS(oModelGW3:getValue("GW3_DTEMIS"))+"'"
		cQuery += "    AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		
		While (cAliasQry)->(!EoF())
			GWF->(dbGoTo((cAliasQry)->RECNOGWF))
			RecLock("GWF",.F.)
			GWF->GWF_CDESP := ""
			GWF->GWF_EMISDF:= ""
			GWF->GWF_SERDF := ""
			GWF->GWF_NRDF  := ""
			GWF->GWF_DTEMDF:= StoD("  \  \  ")
			MsUnlock("GWF")
			(cAliasQry)->(dbSkip())
		EndDo		
		(cAliasQry)->(dbCloseArea())
		
		//Refaz a associação do cálculo com o documento de frete, confome o array de cálculos relacionados ao documento de frete
		For nI := 1 to Len(aCalcRel) 
			GWF->(dbSeek(xFilial('GWF')+aCalcRel[nI]))
			RecLock("GWF",.F.)
			GWF->GWF_CDESP := oModelGW3:getValue("GW3_CDESP")
			GWF->GWF_EMISDF:= oModelGW3:getValue("GW3_EMISDF")
			GWF->GWF_SERDF := oModelGW3:getValue("GW3_SERDF")
			GWF->GWF_NRDF  := oModelGW3:getValue("GW3_NRDF")
			GWF->GWF_DTEMDF:= oModelGW3:getValue("GW3_DTEMIS")
			MsUnlock("GWF")
		Next nI
		
	EndIf
		aCalcRel := {} 		
	lConferiu := .F.

	lRet := FWFormCommit(oModel)

	//Se não houver chamada da função de integração
	If !IsInCallStack("GFEA065In")
		dbSelectArea("GW3")
		GW3->( dbSetOrder(1) )
		If GW3->( dbSeek(xFilial("GW3") + oModel:getValue("GFEA065_GW3", "GW3_CDESP") + oModel:getValue("GFEA065_GW3", "GW3_EMISDF") +;
		oModel:getValue("GFEA065_GW3", "GW3_SERDF") + oModel:getValue("GFEA065_GW3", "GW3_NRDF") + ;
		DTos(oModel:getValue("GFEA065_GW3", "GW3_DTEMIS"))) )

			If oModel:getOperation() != MODEL_OPERATION_DELETE .AND.;
			(oModel:getValue("GFEA065_GW3","GW3_SIT") == "3" .OR. oModel:getValue("GFEA065_GW3","GW3_SIT") == "4")

				If SuperGetMV("MV_TPGERA",.F.,"1") == "1" // OnLine
					aRetRateio := GFERatDF( .F.,;
					oModel:getValue("GFEA065_GW3","GW3_CDESP" ),;
					oModel:getValue("GFEA065_GW3","GW3_EMISDF"),;
					oModel:getValue("GFEA065_GW3","GW3_SERDF" ),;
					oModel:getValue("GFEA065_GW3","GW3_NRDF"  ),;
					oModel:getValue("GFEA065_GW3","GW3_DTEMIS"))
					If aRetRateio[1] == .F.
						GFEMsgErro(aRetRateio[2])
					EndIf
				Else
					// Geração do Rateio simplificado (sem contas contábeis)
					GFERatDFSimp({GW3->GW3_FILIAL, GW3->GW3_CDESP, GW3->GW3_EMISDF, GW3->GW3_SERDF, GW3->GW3_NRDF, GW3->GW3_DTEMIS})
				EndIf
			EndIf

			// Refaz o rateio e grade contábil dos cálculos relacionados aos documentos de carga do documento de frete
			If (oModel:getOperation() == MODEL_OPERATION_DELETE .OR. nQtLinhas == 0) .AND.;
			!Empty(aCalcProv)
				For nI := 1 to len(aCalcProv)
					GFERatCal(.F.,aCalcProv[nI])
				Next nI
			EndIf

		EndIf
		//Integração automatica
		If oModel:getOperation() != MODEL_OPERATION_DELETE
			If oModel:GetValue("GFEA065_GW3", "GW3_SIT") $ "3/4"  //Verifica se o documento está aprovado
				//Teste integração Automatica
				If SuperGetMV('MV_GFEI13',,'1') == "2" .And. oModel:GetValue("GFEA065_GW3", "GW3_SITFIS") $ "1;3" //Fiscal
					GFEA065XF(.T.)
				EndIf
				If SuperGetMV('MV_GFEI14',,'1') == "2" //Recebimento
					GFEA065XC(.T.)
				EndIf
			EndIf
		EndIf
	EndIf

	If oModel:GetOperation() != MODEL_OPERATION_DELETE .And. ;
	(oModel:GetValue("GFEA065_GW3", "GW3_SIT") == "3" .Or. oModel:GetValue("GFEA065_GW3", "GW3_SIT") == "4")

		dbSelectArea("GW3")
		GW3->( dbSetOrder(1) )
		If GW3->( dbSeek(xFilial("GW3") + oModel:GetValue("GFEA065_GW3", "GW3_CDESP") + oModel:GetValue("GFEA065_GW3", "GW3_EMISDF") +;
		oModel:GetValue("GFEA065_GW3", "GW3_SERDF") + oModel:GetValue("GFEA065_GW3", "GW3_NRDF") + ;
		DToS(oModel:GetValue("GFEA065_GW3", "GW3_DTEMIS"))) )
			if !IsInCallStack("GFEA065XF")
				GFEA65GFAT(.F.)
			Endif
		EndIf

	EndIf

Return lRet

/*-------------------------------------------------------------------
Realiza a validação do formulário do documento de frete na ativação
-------------------------------------------------------------------*/
Function GFEA065VL(oModel)
	Local lRet    := .T.
	Local nOpc    := (oModel:GetOperation())

	/* - Integração: Validação da situação Fiscal e Recebedoria --- */
	If (nOpc == MODEL_OPERATION_UPDATE .OR. nOpc == MODEL_OPERATION_DELETE ) .And. !ISINCALLSTACK("GFEA065In")//Se não houver chamada da função de integração

		//Não permite excluir/alterar quando situação fiscal igual a pendente
		If GW3->GW3_SITFIS == "2"   //Testa se é chamado atravez da integração automatica
			Help( ,, 'HELP',, "O Documento de Frete está pendente no Fiscal, portanto, não poderá ser excluído nem alterado.", 1, 0)
			Return .F.
		EndIf

		//Não permite excluir/alterar quando situação fiscal igual a atualizado
		If GW3->GW3_SITFIS == "4" .AND. !lGfeAtu  //Testa se é chamado atravez da integração automatica
			Help( ,, 'HELP',, "O Documento de Frete está atualizado no Fiscal. Primeiramente o Documento de Frete deve ser desatualizado para então poder ser excluído.", 1, 0)
			Return .F.
		EndIf

		//Não permite excluir/alterar quando situação fiscal igual a pendente Desatualização
		If GW3->GW3_SITFIS == "5" //Testa se é chamado atravez da integração automatica
			Help( ,, 'HELP',, "O Documento de Frete está Pendente de Desatualização no Fiscal, é necessário aguardar retorno.", 1, 0)
			Return .F.
		EndIf

		//Não permite excluir/alterar quando situação no recebimento igual a pendente
		If GW3->GW3_SITREC == "2" .AND. !(SuperGetMV('MV_GFEI13',,'1') == "2" .OR. SuperGetMV('MV_GFEI14',,'1') == "2")  //Testa se é chamado atravez da integração automatica
			Help( ,, 'HELP',, "O Documento de Frete está pendente no Recebimento, portanto, não poderá ser excluído nem alterado.", 1, 0)
			Return .F.
		EndIf

		//Não permite excluir/alterar quando situação no recebimento igual a atualizado
		If GW3->GW3_SITREC == "4" .AND. !(SuperGetMV('MV_GFEI13',,'1') == "2" .OR. SuperGetMV('MV_GFEI14',,'1') == "2")  //Testa se é chamado atravez da integração automatica
			Help( ,, 'HELP',, "O Documento de Frete está atualizado no Recebimento. Primeiramente o Documento de Frete deve ser desatualizado para então poder ser excluído.", 1, 0)
			Return .F.
		EndIf

		//Não permite excluir/alterar quando situação recebimento igual a pendente Desatualização
		If GW3->GW3_SITREC == "5" .AND. !(SuperGetMV('MV_GFEI13',,'1') == "2" .OR. SuperGetMV('MV_GFEI14',,'1') == "2")  //Testa se é chamado atravez da integração automatica
			Help( ,, 'HELP',, "O Documentos de Frete está Pendente de Desatualização no Recebimento, é necessário aguardar retorno.", 1, 0)
			Return .F.
		EndIf

	EndIf

	If nOpc == MODEL_OPERATION_DELETE
		// Relacionado a Fatura
		If !Empty(GW3->GW3_NRFAT)
			Help( ,, 'HELP',, STR0024, 1, 0) //"Não é possível excluir quando o documento de frete estiver vinculado em uma fatura"
			Return .F.
		EndIf
		// Não permitir excluir registros que estejam com a Situação Recebimento e Fiscal como Pendente
		If GW3->GW3_SITREC == '2' .OR. GW3->GW3_SITREC == '4' .OR. GW3->GW3_SITREC == '5'
			Help( ,, 'HELP',, "Não é possível excluir quando a situação do Recebimento estiver 'Pendente' ou 'Atualizado' ", 1, 0) //"Não é possível excluir quando o documento de frete estiver vinculado em uma fatura"
			Return .F.
		ElseIf GW3->GW3_SITFIS == '2' .OR. GW3->GW3_SITFIS == '4' .OR. GW3->GW3_SITFIS == '5'
			Help( ,, 'HELP',, "Não é possível excluir quando a situação do Fiscal estiver 'Pendente' ou 'Atualizado'", 1, 0) //"Não é possível excluir quando o documento de frete estiver vinculado em uma fatura"
			Return .F.
		EndIf
	EndIf

	If lGfeAtu
		lGfeAtu := .F.
	EndIf

Return lRet

// Procura pelo mesmo Documento de Carga (GW4) vinculado em outro Documento de Frete (GW3)
Static Function GW4_VAL1(cTipo, nLine)
	Local aArea    := GetArea()
	Local aAreaGW4 := GW4->( GetArea() )
	Local aAreaGW3 := GW3->( GetArea() )
	Local lRet     := .T.

	If cTipo == "1" .OR. cTipo == "3" .OR. cTipo == "5"
		dbSelectArea("GW4")
		dbSetOrder(2)
		dbSeek(xFilial("GW4")+FwFldGet("GW4_EMISDC", nLine)+FwFldGet("GW4_SERDC", nLine)+FwFldGet("GW4_NRDC", nLine)+FwFldGet("GW4_TPDC", nLine))
		While !Eof() .AND. GW4->GW4_FILIAL + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC + GW4->GW4_TPDC == ;
		xFilial("GW4") + FwFldGet("GW4_EMISDC", nLine) + FwFldGet("GW4_SERDC", nLine) + FwFldGet("GW4_NRDC", nLine) + FwFldGet("GW4_TPDC", nLine)
			dbSelectArea("GW3")
			dbSetOrder(1)
			If dbSeek(xFilial("GW3")+GW4->GW4_CDESP+GW4->GW4_EMISDF+GW4->GW4_SERDF+GW4->GW4_NRDF+DTOS(GW4->GW4_DTEMIS))
				If  GW3->GW3_CDESP        + GW3->GW3_EMISDF         + GW3->GW3_SERDF        + GW3->GW3_NRDF        + DtoS(GW3->GW3_DTEMIS) !=  ;
				FwFldGet("GW3_CDESP") + FwFldGet("GW3_EMISDF")  + FwFldGet("GW3_SERDF") + FwFldGet("GW3_NRDF") + DtoS(FwFldGet("GW3_DTEMIS"))
					If GW3->GW3_TPDF == FwFldGet("GW3_TPDF") /*GW3_TPDF == "1".OR.GW3_TPDF == "2".OR.GW3_TPDF == "3".OR.GW3_TPDF == "5" */
						Help( ,, 'HELP',, "Não é possível vincular o mesmo Documento de Carga em mais de um Documento de Frete do mesmo tipo."+CRLF+CRLF+"- Documento de carga "+alltrim(GW4->GW4_NRDC)+" cd. Emissor "+alltrim(GW4->GW4_EMISDC)+" vinculado ao documento de frete "+alltrim(GW3->GW3_NRDF)+".", 1, 0) //"Não é possível vincular o mesmo Documento de Carga em mais de um Documento de Carga do mesmo tipo"
						lRet := .F.
					EndIf
				EndIf
			EndIf
			dbSelectArea("GW4")
			GW4->( DbSkip() )
		EndDo
	EndIf

	RestArea( aAreaGW3 )
	RestArea( aAreaGW4 )
	RestArea( aArea )
Return lRet



Function G065GW4VPR(oModel)
	Local lRet 		:= .T.
	Local aArea     := GetArea()

	// Impedir quando estiver vinculado em uma fatura
	If !Empty(FwFldGet("GW3_EMIFAT")) .Or. !Empty(FwFldGet("GW3_SERFAT")) .Or. !Empty(FwFldGet("GW3_NRFAT")) .Or. !Empty(FwFldGet("GW3_DTEMFA")) .Or. !Empty(FwFldGet("GW3_FILFAT"))
		Help( ,, 'HELP',, STR0027, 1, 0) //"Não é possível vincular/desvincular Documentos de Carga, quando o documento de Fatura estiver vinculado em uma fatura"
		lRet := .F.
	EndIf

	RestArea( aArea )
Return lRet


Function G065GW4VP(oModel)
	Local lRet    := .T.
	Local aArea      := GetArea()
	Local aAreaGW1   := GW1->( GetArea() )
	Local aAreaGW3   := GW3->( GetArea() )
	Local aAreaGW4   := GW4->( GetArea() )
	Local aAreaGWF   := GWF->( GetArea() )
	Local aAreaGWH   := GWH->( GetArea() )
	Local cTipo      := FwFldGet("GW3_TPDF")
	Local lTrechoEmi := .F.  // Algum trecho do Documento de Carga é igual ao Emissor do Documento de Frete

	Private lCalc 	 := .T.  // Verifica se o Doc carga tem Calc

	// Verifica se o Documento de Carga existe e se o romaneio vinculado está Liberado
	If lRet
		dbSelectArea("GW1")
		dbSetOrder(1)
		If !dbSeek(If(Empty(FwFldGet("GW4_FILIAL")),xFilial("GW4"),FwFldGet("GW4_FILIAL"))+FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC"))
			Help( ,, 'HELP',, STR0028, 1, 0) //"Documento de Carga não existe"
			lRet := .F.
		Else
			dbSelectArea("GWN")
			dbSetOrder(1)
			If dbSeek(xFilial('GWN')+GW1->GW1_NRROM)
				If !(GWN->GWN_SIT $ '3,4')
					Help( ,, 'HELP',, "O Romaneio relacionado a este Documento de Carga deve estar liberado ou encerrado.", 1, 0) //"O Romaneio relacionado a este Documento de Carga deve estar liberado ou encerrado."
					lRet := .F.
				Endif
			Endif
		Endif
	EndIf

	// Procura pelo mesmo Documento de Carga (GW4) vinculado em outro Documento de Frete (GW3)
	If lRet
		lRet := GW4_VAL1(cTipo, oModel:getLine())
	EndIf

	// Não permitir incluir Documentos de Carga na situação Canceladas ou Sinistradas
	If lRet
		dbSelectArea("GW1")
		dbSetOrder(1)
		dbSeek(If(Empty(FwFldGet("GW4_FILIAL")),xFilial("GW4"),FwFldGet("GW4_FILIAL"))+FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC"))
		If GW1_SIT == "7"
			Help( ,, 'HELP',, STR0031, 1, 0) //"Não é possível vincular um Documento de Carga Cancelado"
			lRet := .F.
		EndIf
	EndIf

	// Só permiti incluir Documentos de Cargas, se algum trecho for o Emissor e verifica se a entrega é obrigatoria

	If lRet
		dbSelectArea("GW1")
		dbSetOrder(1)
		If dbSeek(If(Empty(FwFldGet("GW4_FILIAL")),xFilial("GW4"),FwFldGet("GW4_FILIAL"))+FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC"))

			dbSelectArea("GWU")
			dbSetOrder(1)
			dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC)
			lTrechoEmi := .F.
			While !Eof() .And. GWU->GWU_FILIAL+GWU->GWU_CDTPDC+GWU->GWU_EMISDC+GWU->GWU_SERDC+GWU->GWU_NRDC == ;
			GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC
				dbSelectArea("GU3")
				GU3->(DbSetOrder(1))
				GV5->(DbSetOrder(1)) //GV5_FILIAL+GV5_CDTPDC
				If GU3->(DbSeek(xFilial('GU3')+FwFldGet("GW3_EMISDF"))) .And. GV5->(DbSeek(xFilial('GV5')+GW1->GW1_CDTPDC))
					If GWU->GWU_CDTRP == FwFldGet("GW3_EMISDF") .And. Empty(GWU->GWU_DTENT) .And. GU3->GU3_ENTOBR == '1' .And. GV5->GV5_SENTID $ '23'
						if !(IsInCallStack("GFEA115") .or. IsInCallStack("GFEA118"))	
							Help( ,, 'HELP',, "Não é possível vincular um Documento de Carga sem entrega para esse Emissor", 1, 0)
							lRet := .F.
						EndIf
					EndIf
					lTrechoEmi := .T.
				EndIf

				dbSelectArea("GWU")
				DbSkip()
			EndDo

		EndIf

		If !lTrechoEmi
			Help( ,, 'HELP',, "Só permite incluir Documentos de Cargas, se algum trecho for o Emissor. Verificar se existe cálculo vinculado ao Documento de Carga", 1, 0)
			lRet := .F.
		EndIf

	EndIf


	//Verifica que já existe o mesmo documento de carga vinculado a outro documento de frete do tipo redespacho
	//E emite um HELP para avisar o usuário.

	//fazer um while.
	//verificar com a função IsBlind()
	If lRet

		If FwFldGet("GW3_TPDF") == "6" //Se o documento de frete for de redespacho
			dbSelectArea("GW4")
			dbSetOrder(2)
			If dbSeek(If(Empty(FwFldGet("GW4_FILIAL")),xFilial("GW4"),FwFldGet("GW4_FILIAL"))+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC")+FwFldGet("GW4_TPDC"))
				While xFilial("GW4") == GW4->GW4_FILIAL .And. FwFldGet("GW4_EMISDC") == GW4->GW4_EMISDC .And. ;
				FwFldGet("GW4_SERDC") == GW4->GW4_SERDC .And. FwFldGet("GW4_NRDC")== GW4->GW4_NRDC .And. ;
				FwFldGet("GW4_TPDC") == GW4->GW4_TPDC
					dbSelectArea("GW3")
					dbSetOrder(10)
					If dbSeek(GW4->GW4_FILIAL+GW4->GW4_EMISDF+GW4->GW4_SERDF+GW4->GW4_NRDF)
						If GW3->GW3_TPDF == "6"
							If !IsBlind() .and. !IsInCallStack("GFEA115") .and. !IsInCallStack("GFEA118")
								MsgInfo( "O Documento de Carga '" + AllTrim(GW4->GW4_NRDC) + "' já está vinculado em outro Documento de Frete (" + alltrim(GW3->GW3_NRDF) + ") do tipo redespacho para este emissor." + CRLF + CRLF + "Esta mensagem é apenas um alerta, caso o documento esteja realmente duplicado, efetue a eliminação manualmente.", "Documento duplicado")
								Exit
							EndIf
							If IsInCallStack("GFEA115") .Or. IsInCallStack("GFEA118")
								GFEA115Red(.T.)
							EndIf
						EndIf
					EndIf
					GW4->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf

	If lRet

		dbSelectArea("GW1")
		dbSetOrder(1)

	EndIf
	// Se encontrou um trecho que o Transportador é o Emissor do Documento de Frete
	// Verifica se o Tipo de Cálculo do Documento de Frete é obrigatório ser igual ao TIpo de Cálculo do Documento de Carga
	If lRet.AND.lTrechoEmi

		//Função verifica a existencia de calculo de frete caso o parametro exija, a função já tem as mensagens de erro dentro da função
		If !GFEA65CAL(oModel)
			lRet := .F.
		EndIf

	EndIf

	If lRet .And. oModel:getLine() == 1  .And. oModel:IsInserted().And. ;
	Empty(FwFldGet("GW3_CDREM")) .And. Empty(FwFldGet("GW3_CDDEST"))

		cRem := Posicione("GW1",1,xFilial("GW1")+FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC"),"GW1_CDREM")
		cDest := Posicione("GW1",1,xFilial("GW1")+FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC"),"GW1_CDDEST")

		If !Empty(cRem) .And. !Empty(cDest)

			If MsgYesNo("Deseja utilizar remetente e destinatário deste documento de carga para o documento de frete?"+CRLF+;
			"Remetente:" + AllTrim(cRem)  + '-' + AllTrim(Posicione("GU3",1,xFilial("GU3")+cRem,"GU3_NMEMIT")) + CRLF + ;
			"Destinatário:" + AllTrim(cDest)  + '-' + AllTrim(Posicione("GU3",1,xFilial("GU3")+cDest,"GU3_NMEMIT")) + CRLF ;
			, "Ajuda")

				FwFldPut("GW3_CDREM", cRem)
				FwFldPut("GW3_CDDEST", cDest)

			EndIf

		EndIf

	EndIf

	RestArea(aAreaGW1)
	RestArea(aAreaGW3)
	RestArea(aAreaGW4)
	RestArea(aAreaGWF)
	RestArea(aAreaGWH)
	RestArea(aArea)

Return lRet


/*/--------------------------------------------------------------------------------------------------
// Conferência do Documento de frete
// Executado após inclusão/alteração
--------------------------------------------------------------------------------------------------/*/
Function GFEA065CO(oModel)
	Local lRet   := .T.

	// Dados dos Documentos (MV_DCOUT)
	Local iQT_VOL    := 0	// Quantidade de Volumes
	Local iPESO_REAL := 0   // Peso Real
	Local iPESO_CUBA := 0   // Peso Cubado
	Local iVOLUME    := 0   // Volume
	Local iVALOR 	 := 0   // Valor dos Itens

	// Valores Detalhados (MV_DCABE)
	Local iFRET_UNID := 0	// Frete Unidade
	Local iFRET_VAL  := 0	// Frete Valor
	Local iTAXAS	 := 0	// Taxas
	Local iVAL_PEDA	 := 0	// Valor do Pedágio

	// Valor Total (MV_DCTOT)
	Local iVAL_FRETE := 0   // Valor do Frete
	Local iALIQUOTA	 := 0	// Alíquota
	Local iVAL_IMPO	 := 0	// Valor do Imposto (ICMS ou ISS)

	Local lIntGFE := SuperGetMv("MV_INTGFE",.F.,.F.)
	Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")
	Local lUnitiz	 := .F. // Possui Unitizador (GWB)

	Local aArea      := GetArea()
	Local aAreaGW1   := GW1->( GetArea() )
	Local aAreaGW4   := GW4->( GetArea() )
	Local aAreaGWB   := GWB->( GetArea() )
	Local aAreaGW8   := GW8->( GetArea() )
	Local aAreaGUG   := GUG->( GetArea() )
	Local aAreaGWH   := GWH->( GetArea() )
	Local aAreaGWI   := GWI->( GetArea() )
	Local aAreaGWF   := GWF->( GetArea() )
	Local aAreaGV2   := GV2->( GetArea() )

	Local aDocRel    := {}
	Local oModelGW4  := oModel:GetModel("GFEA065_GW4") //Recebe o model da GW4
	Local nLine      := oModelGW4:GetLine()
	Local nI         := 0
	Local lMsgOco := .F.
	Local lExistCamp := GWF->(FieldPos("GWF_CDESP")) > 0 .And. GWF->(FieldPos("GWF_EMISDF")) > 0 .And. GWF->(FieldPos("GWF_SERDF")) > 0 .And. GWF->(FieldPos("GWF_NRDF")) > 0 .And. GWF->(FieldPos("GWF_DTEMDF")) > 0 .And. (FindFunction("GFEA065VFIX") .And. GFEA065VFIX())
	Local cQuery     := ""
	Local cAliasQry  := ""
	Local cAliasGWI  := ""
	Private cmsgoco := " "
	lConferiu := .T.
	//Incializa array de cálculos
	aCalcRel := {}

	// For nI := 1 - executa uma for para verificar todos os registros do grid
	// oModelGW4:GetQtdLine() - Verifica quantas linhas existem no grid
	// oModelGW4:GoLine( nI ) - Verifica se o model esta posicionado no campo certo
	// !oModelGW4:IsDeleted() - Verifica se a linha na esta deletada

	For nI := 1 To oModelGW4:GetQtdLine()

		oModelGW4:GoLine( nI )
		If !oModelGW4:IsDeleted()

			AAdd(aDocRel, FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC"))

			dbSelectArea("GW1")
			dbSetOrder(1)
			dbSeek(xFilial("GW4")+FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC"))

			/*GWL e GWD - Ocorrencia*/
			dbSelectArea("GWL")
			dbSetOrder(3)
			dbSeek(xFilial("GWL")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_TPDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC"))

			While !GWL->(Eof()) .And. GWL->(GWL_FILDC+GWL_EMITDC+GWL_TPDC+GWL_SERDC+GWL_NRDC) == xFilial("GWL")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_TPDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC")
				dbSelectArea("GWD")
				dbSetOrder(1)
				If dbSeek(GWL->GWL_FILIAL+GWL->GWL_NROCO)
					If GWD->GWD_SIT == "2"
						dbSelectArea("GU5")
						dbSetOrder(1)
						If dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO)
							dbSelectArea("GU3")
							dbSetOrder(1)
							If dbSeek(xFilial("GU3") + GWD->GWD_CDTRP) //Posiciona no emitente com o codigo do transportador para saber qual a ação deve ser tomada para a ocorrencia
								If GU3->GU3_ACOCO == "1" .and. GWD->GWD_CDTRP == FwFldGet("GW3_EMISDF")
									If GU5->GU5_ACAODF == "3"
										lRet := .F.
										cMotBloq := "Há Registro de Ocorrência para o(s) Documento(s) de Carga do Documento de Frete com ação de bloqueio."
										lMsgOco := .T.
										GFEA115Msg(lMsgOco)
										Exit
									ElseIf GU5->GU5_ACAODF == "2"
										If !IsInCallStack("GFEA115") .And. !IsInCallStack("GFEA118")
											Alert("Atenção: Documento de Carga " + AllTrim(GW1->GW1_NRDC) + " possui ocorrência!")
											Exit
										Else
											lMsgOco := .T.
											GFEA115Msg(lMsgOco)
											Exit
										EndIf
									Endif
								ElseIf GU3->GU3_ACOCO == "3"
									If GU5->GU5_ACAODF == "2" .Or. GU5->GU5_ACAODF == "3"
										Alert("Atenção: Documento de Carga " + AllTrim(GW1->GW1_NRDC) + " possui ocorrência!")
										Exit
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf

				dbSelectArea("GWL")
				GWL->(dbSkip())

			EndDo

			// GWB
			dbSelectArea("GWB")
			dbSetOrder(2)
			dbSeek(xFilial("GWB")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC)
			While !GWB->( Eof() ) .And. xFilial("GWB")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC == GWB->GWB_FILIAL+GWB->GWB_CDTPDC+GWB->GWB_EMISDC+GWB->GWB_SERDC+GWB->GWB_NRDC

				lUnitiz := .T.

				iQT_VOL := iQT_VOL + GWB->GWB_QTDE

				dbSelectArea("GUG")
				dbSetOrder(1)
				If dbSeek(xFilial("GUG")+GWB->GWB_CDUNIT)
					iVOLUME    := iVOLUME    + GUG->GUG_VOLUME*GWB->GWB_QTDE
				EndIf

				dbSelectArea("GWB")
				dbSkip()

			EndDo

			// GW8
			dbSelectArea("GW8")
			dbSetOrder(1)
			dbSeek(xFilial("GW8")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC)
			While !GW8->( Eof() ) .And. xFilial("GW8")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC == GW8->GW8_FILIAL+GW8->GW8_CDTPDC+GW8->GW8_EMISDC+GW8->GW8_SERDC+GW8->GW8_NRDC

				If !lUnitiz
					iQT_VOL    := iQT_VOL    + GW8->GW8_QTDE
					iVOLUME    := iVOLUME 	 + GW8->GW8_VOLUME
				EndIf

				iPESO_REAL := iPESO_REAL + GW8->GW8_PESOR
				iPESO_CUBA := iPESO_CUBA + GW8->GW8_PESOC
				iVALOR     := iVALOR     + GW8->GW8_VALOR

				dbSelectArea("GW8")
				dbSkip()

			EndDo

			//Busca os cálculos que serão vinculados ao documento de frete
		 	cQuery := " SELECT GWF.GWF_NRCALC,GWF.GWF_FILIAL,GWF.GWF_VLAJUS,GWF.GWF_IMPOST,GWF.GWF_PCISS,GWF.GWF_PCICMS,GWF.GWF_VLICMS,GWF.GWF_VLISS,GWF.GWF_TRANSP,GWH.GWH_NRCALC"
			cQuery += "   FROM "+RetSqlName('GWH')+" GWH"
			cQuery += "  INNER JOIN "+RetSqlName('GWF')+" GWF"
			cQuery += "     ON GWF.GWF_FILIAL = GWH.GWH_FILIAL"
			cQuery += "    AND GWF.GWF_NRCALC = GWH.GWH_NRCALC"
			cQuery += "    AND GWF.GWF_TPCALC = '"+FwFldGet("GW3_TPDF")+"'"
			cQuery += "    AND GWF.D_E_L_E_T_ = ' '"
			If lExistCamp
				cQuery += "    AND (GWF.GWF_CDESP  = '"+Space(TamSX3("GWF_CDESP")[1]) +"' OR GWF_CDESP  = '"+FwFldGet("GW3_CDESP ")+"')" 
				cQuery += "    AND (GWF.GWF_EMISDF = '"+Space(TamSX3("GWF_EMISDF")[1])+"' OR GWF_EMISDF = '"+FwFldGet("GW3_EMISDF")+"')" 
				cQuery += "    AND (GWF.GWF_SERDF  = '"+Space(TamSX3("GWF_SERDF")[1]) +"' OR GWF_SERDF  = '"+FwFldGet("GW3_SERDF ")+"')" 
				cQuery += "    AND (GWF.GWF_NRDF   = '"+Space(TamSX3("GWF_NRDF")[1])  +"' OR GWF_NRDF   = '"+FwFldGet("GW3_NRDF  ")+"')" 
				cQuery += "    AND (GWF.GWF_DTEMDF = '"+Space(TamSX3("GWF_DTEMDF")[1])+"' OR GWF_DTEMDF = '"+DtoS(FwFldGet("GW3_DTEMIS"))+"')"
			EndIf
			If SuperGetMV('MV_VLCNPJ',.F.,'1') == "1"
				cQuery += "    AND GWF.GWF_TRANSP = '"+FwFldGet("GW3_EMISDF")+"'"
			EndIf
			cQuery += "  WHERE GWH.GWH_FILIAL = '"+GW1->GW1_FILIAL+"'"
			cQuery += "    AND GWH.GWH_CDTPDC = '"+GW1->GW1_CDTPDC+"'"
			cQuery += "    AND GWH.GWH_EMISDC = '"+GW1->GW1_EMISDC+"'"
			cQuery += "    AND GWH.GWH_SERDC  = '"+GW1->GW1_SERDC +"'"
			cQuery += "    AND GWH.GWH_NRDC   = '"+GW1->GW1_NRDC  +"'" 
			cQuery += "    AND GWH.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			
			While (cAliasQry)->(!EoF())
				If SuperGetMV('MV_VLCNPJ',,'1') == "1" .Or. SubStr(Posicione("GU3", 1, xFilial("GU3") +FwFldGet("GW3_EMISDF"), "GU3->GU3_IDFED"), 1, 8) == SubStr(Posicione("GU3", 1, xFilial("GU3") + (cAliasQry)->GWF_TRANSP, "GU3->GU3_IDFED"), 1, 8) 
					If AScan(aCalcRel, {|x| x == (cAliasQry)->GWH_NRCALC}) > 0
						Exit
					EndIf
		
					AAdd(aCalcRel, (cAliasQry)->GWF_NRCALC)
			
					iVAL_FRETE += (cAliasQry)->GWF_VLAJUS
			
					//Verifica se é ISS ou ICMS
					If (cAliasQry)->GWF_IMPOST == "2"
						/*ISS*/
						iAliquota := (cAliasQry)->GWF_PCISS
						iVal_IMPO += GFETratDec((cAliasQry)->GWF_VLISS,0,.T.)
					Else
						/*ICMS*/
						iAliquota := (cAliasQry)->GWF_PCICMS
						iVal_IMPO += GFETratDec((cAliasQry)->GWF_VLICMS,0,.T.)
					EndIf
					
					cQuery := " SELECT SUM(GWI.GWI_VLFRET) GWI_VLFRET,GV2.GV2_CATVAL" 
					cQuery += "   FROM "+RetSqlName('GWI')+" GWI"
					cQuery += "  INNER JOIN "+RetSqlName('GV2')+" GV2" 
					cQuery += "     ON GV2.GV2_FILIAL = '"+xFilial('GV2')+"'"
					cQuery += "    AND GV2.GV2_CDCOMP = GWI.GWI_CDCOMP"
					cQuery += "    AND GV2.D_E_L_E_T_ = ' '"
					cQuery += "  WHERE GWI.GWI_FILIAL = '"+(cAliasQry)->GWF_FILIAL+"'"
					cQuery += "    AND GWI.GWI_NRCALC = '"+(cAliasQry)->GWF_NRCALC+"'"
					cQuery += "    AND GWI.GWI_TOTFRE = '1'"
					cQuery += "    AND GWI.D_E_L_E_T_ = ' '"
					cQuery += "  GROUP BY GV2.GV2_CATVAL"
					cQuery := ChangeQuery(cQuery)
					cAliasGWI := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasGWI,.F.,.T.)
					 
					While (cAliasGWI)->(!Eof()) 
				
						// Valor Total do Frete
						iVAL_FRETE := iVAL_FRETE + (cAliasGWI)->GWI_VLFRET
			
						//1=Frete Unidade;2=Frete Valor;3=Taxas;4=Valor do Pedagio
						Do Case
							Case (cAliasGWI)->GV2_CATVAL == "1"  // Frete Unidade
							iFRET_UNID += (cAliasGWI)->GWI_VLFRET
			
							Case (cAliasGWI)->GV2_CATVAL == "2"  // Frete Valor
							iFRET_VAL  += (cAliasGWI)->GWI_VLFRET
			
							Case (cAliasGWI)->GV2_CATVAL == "3"  // Taxas
							iTAXAS     += (cAliasGWI)->GWI_VLFRET
			
							Case (cAliasGWI)->GV2_CATVAL == "4"  // Valor do Pedagio
							iVAL_PEDA  += (cAliasGWI)->GWI_VLFRET
						EndCase
		
						(cAliasGWI)->(dbSkip())
					EndDo
					(cAliasGWI)->(dbCloseArea())
					Exit //Sai do while da GWH, porque o documento de frete deve ser vinculado ao primeiro cálculo encontrado para o tipo informado.
				EndIf
				(cAliasQry)->(dbSkip())
			EndDo
			(cAliasQry)->(dbCloseArea())
		EndIf
	Next
	
	oModelGW4:GoLine(nLine)

	For nI := 1 To Len(aCalcRel)

		dbSelectArea("GWH")
		GWH->( dbSetOrder(1) )
		GWH->(dbSeek(xFilial("GWH") + aCalcRel[nI]))
		While !GWH->( Eof() ) .And. GWH->GWH_NRCALC == aCalcRel[nI]

			If AScan(aDocRel, {|x| x == GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC}) == 0
				lRet := .F.
				cMotBloq += " Nem todos os Documentos de Carga do Cálculo " + GWH->GWH_NRCALC + " foram relacionados ao Documento de Frete."
				Exit
			EndIf

			dbSelectArea("GWH")
			GWH->( dbSkip() )

		EndDo

		If !lRet
			Exit
		EndIf

	Next nI

	// *** Dados dos Documentos	*******************************
	If SuperGetMV('MV_DCOUT',.F.,"N") $ "1S"
		// Quantidade de Volumes
		If FwFldGet("GW3_QTVOL") != iQT_VOL
			lRet := .F.
			cMotBloq := cMotBloq + STR0035  //"Há diferença na Quantidade de Volume"
		EndIf

		// Peso Real
		If FwFldGet("GW3_PESOR") != iPESO_REAL
			lRet := .F.
			cMotBloq := cMotBloq + STR0036  //" Há diferença no Peso Real"
		EndIf

		// Peso Cubado  /
		If FwFldGet("GW3_PESOC") != iPESO_CUBA
			lRet := .F.
			cMotBloq := cMotBloq + STR0037  //" Há diferença no Peso Cubado"
		EndIf

		// Volume /
		If FwFldGet("GW3_VOLUM") != iVOLUME
			lRet := .F.
			cMotBloq := cMotBloq + STR0038  //" Há diferença no Volume"
		EndIf

		// Valor dos Itens /
		If FwFldGet("GW3_VLCARG") != iVALOR
			lRet := .F.
			cMotBloq := cMotBloq + STR0039  //" Há diferença no Valor dos Itens"
		EndIf
	EndIf

	// Confere CFOP /
	If Empty(FwFldGet("GW3_CFOP")) .and. lIntGFE == .T. .And. cIntGFE2 $ "1S"
		lRet := .F.
		cMotBloq := cMotBloq + "Campo CFOP deve ser preenchido quando sistema parametrizado para realizar integração."
	EndIf
	// *** Valores Detalhados	*******************************
	If SuperGetMV('MV_DCABE',.F.,"N") $ "1S"
		// Frete Unidade /
		If AbaixoTol(FwFldGet("GW3_FRPESO"), iFRET_UNID)
			lRet := .F.
			cMotBloq := cMotBloq + STR0040  //" Há diferença no Frete Unidade"
		EndIf

		// Frete Valor /
		If AbaixoTol(FwFldGet("GW3_FRVAL"), iFRET_VAL)
			lRet := .F.
			cMotBloq := cMotBloq + STR0041  //" Há diferença no Frete Valor"
		EndIf

		// Taxas /
		If AbaixoTol(FwFldGet("GW3_TAXAS"), iTAXAS)
			lRet := .F.
			cMotBloq := cMotBloq + " Há diferença nas Taxas" //Constante STR0042 alterada para " Há diferença nas Taxas"
		EndIf

		// Valor do Pedágio /
		If AbaixoTol(FwFldGet("GW3_PEDAG"), iVAL_PEDA)
			lRet := .F.
			cMotBloq := cMotBloq + STR0043  //" Há diferença no Valor do Pedágio"
		EndIf
	EndIf

	// *** Valores Total 		*******************************
	If SuperGetMV('MV_DCTOT',.F.,"N") $ "1S"
		// Valor Total do Frete /
		If AbaixoTol(FwFldGet("GW3_VLDF"), iVAL_FRETE)
			lRet := .F.
			cMotBloq := cMotBloq + STR0044  //" Há diferença no Valor Total do Frete"
		EndIf

		// Alíquota /
		If FwFldGet("GW3_PCIMP") != iALIQUOTA
			lRet := .F.
			cMotBloq := cMotBloq + " Há diferença na Alíquota" //Constante STR0045 alterada para " Há diferença na Alíquota"
		EndIf

		// Valor do Imposto /
		If AbaixoTol(Round(FwFldGet("GW3_VLIMP"), 2), iVAL_IMPO)
			lRet := .F.
			cMotBloq := cMotBloq + STR0046 //" Há diferença no Valor do Imposto"
		EndIf
	EndIf

	RestArea(aAreaGW1)
	RestArea(aAreaGW4)
	RestArea(aAreaGWB)
	RestArea(aAreaGW8)
	RestArea(aAreaGUG)
	RestArea(aAreaGWH)
	RestArea(aAreaGWI)
	RestArea(aAreaGWF)
	RestArea(aAreaGV2)
	RestArea(aArea)
Return lRet


Static Function DiffValor(nInfo, nCalc)
	Local nDif := nInfo - nCalc
Return nDif


// Verifica se a diferença entre os valores está dentro da tolerância permitida
Static Function AbaixoTol(nInfo, nCalc)
	Local lRet := .T.
	Local nDif
	Local nPorc

	nDif := DiffValor(nInfo, nCalc)

	If nDif == 0
		Return .F.
	EndIf

	/*Faz uma verificaçãode que se o paramtro MV_DCNEG esta setado como "Sim" e o a Variavel nInfo for menor que o valor do calculo
	então Indica que os valores dos documentos de frete menores que os valores calculados
	pelo sistema não serão considerados como divergência na conferência se estiver como "Não" cai na condição Else*/
	If SuperGetMV('MV_DCNEG',.F.,"N") $ "1S" .And. nInfo < nCalc
		lRet := .F.
	Else
		If !Empty(SuperGetMV('MV_DCVAL',.F.,"")) .And. !Empty(SuperGetMV('MV_DCPERC',.F.,"")) /*Faz uma verificação para os parametros MV_DCVAL e MV_DCPERC para verificar se eles estejam em branco*/
			nPorc := (SuperGetMV('MV_DCPERC',.F.,"") / 100) * nCalc /*Faz o calculo para achar o percentual aonde ele Divide o parametro MV_DCPERC por 100 e logo após multiplica ele pelo Valor do Calculo*/
			If (abs(nDif) <= nPorc ) .And. abs(nDif) <= SuperGetMV('MV_DCVAL',.F.,"") /*Verifica se a difença é menor que o percentual e ao mesmo tempo se ela é menor que o parametro MV_DCVAL*/
				lRet := .F.
			Endif
		Endif
	Endif
	/*abs(<Valor>) - função que retira o sinal de negativo do campo*/

Return lRet

/*/----------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA65CAL
Validação de existencia de calculo de frete caso o parametro exija
Uso GFEA065.

@sample
GFEA65CAL()

@author Felipe M.
@since 14/05/10
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA65CAL(oModelGW4)
	Local lRet       := .T.
	Local cOBNENT    := SuperGetMV('MV_OBNENT',.F.,'1',cFilAnt) //Calculos de Fretes Normais (de Entrada) sao Obrigatorios
	Local cOBCOMP    := SuperGetMV('MV_OBCOMP',.F.,'1',cFilAnt) //Calculos de Fretes Complementares       sao Obrigatorios
	Local cOBREEN    := SuperGetMV('MV_OBREEN',.F.,'1',cFilAnt) //Calculos de Fretes de Reentrega         sao Obrigatorios
	Local cOBDEV     := SuperGetMV('MV_OBDEV' ,.F.,'1',cFilAnt) //Calculos de Fretes de Devolucao         sao Obrigatorios
	Local cOBSERV    := SuperGetMV('MV_OBSERV',.F.,'1',cFilAnt) //Calculos de Fretes de Servico           sao Obrigatorios
	Local cOBREDE    := SuperGetMV('MV_OBREDE',.F.,cOBNENT,cFilAnt) // Calculos de Frete Redespacho sao Obrigatorios
	Local ChkObrigat := .F.
	Local lVldCalc   := .F.
	Local lExistCamp := GWF->(FieldPos("GWF_CDESP")) > 0 .And. GWF->(FieldPos("GWF_EMISDF")) > 0 .And. GWF->(FieldPos("GWF_SERDF")) > 0 .And. GWF->(FieldPos("GWF_NRDF")) > 0 .And. GWF->(FieldPos("GWF_DTEMDF")) > 0 .And. (FindFunction("GFEA065VFIX") .And. GFEA065VFIX())
	Local cCpnjDF
	Local cCpnjDC

	// Verifica se o Tipo de Documento está parametrizado como obrigatório nos parâmtros
	Do Case
		Case FwFldGet("GW3_TPDF") == "1" // Normal
		// Quando for Normal de Saída, sempre será obrigatório

		//Se especie do documento de frete(GVT), estiver com o parâmetro "Calc Normal" igual a "sempre obrigatório"
		//ou "Conforme Param Módulo"
		dbSelectArea("GVT")
		GVT->( dbSetOrder(1) )
		If GVT->( dbSeek(xFilial("GVT") + FwFldGet("GW3_CDESP")) )
			cCalcn := IIF(!Empty(GVT->GVT_CALCN),GVT->GVT_CALCN,"3")
			If cCalcn == "1" .Or. (cCalcn == "3" .And. cOBNENT == "1")
				ChkObrigat := .T.
			EndIf
		EndIf
		Case FwFldGet("GW3_TPDF") == "2" .OR. FwFldGet("GW3_TPDF") == "3" //Complementares
		If cOBCOMP $ "1S"
			ChkObrigat := .T.
		EndIf

		Case FwFldGet("GW3_TPDF") == "4" // Reentrega
		If cOBREEN $ "1S"
			ChkObrigat := .T.
		EndIf

		Case FwFldGet("GW3_TPDF") == "5" // Devolução
		If cOBDEV $ "1S"
			ChkObrigat := .T.
		EndIf

		Case FwFldGet("GW3_TPDF") == "6" // Redespacho
		If cOBREDE $ "1S"
			ChkObrigat := .T.
		EndIf	
		Case FwFldGet("GW3_TPDF") == "7" // Serviço
		If cOBSERV $ "1S"
			ChkObrigat := .T.
		EndIf
	EndCase

	// O Tipo de Cálculo do Documento de Frete deve ser igual ao Tipo de Cálculo do Cálculo do Documento de Carga
	If ChkObrigat

		If !oModelGW4:IsDeleted()
			dbSelectArea("GW1")
			GW1->( dbSetOrder(1) )
			GW1->( dbSeek(If(Empty(FwFldGet("GW4_FILIAL")),xFilial("GW4"),FwFldGet("GW4_FILIAL"))+FwFldGet("GW4_TPDC")+FwFldGet("GW4_EMISDC")+FwFldGet("GW4_SERDC")+FwFldGet("GW4_NRDC")) )

			dbSelectArea("GWH")
			GWH->( dbSetOrder(2) )
			If GWH->( dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC) )
				// Procura em todos os Cálculos de Documento de Carga, um que o Tipo de Cálculo, seja igual ao Tipo de Cálcudo do Documento de Frete
				While !Eof() .And. GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC == GWH->GWH_FILIAL+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC; 
				      .And. !lVldCalc //O documento de frete deve possuir apenas um cálculo válido para o documento de carga

					dbSelectArea("GWF")
					GWF->( dbSetOrder(1) )
					GWF->( dbSeek(GWH->GWH_FILIAL+GWH->GWH_NRCALC) )
					// Compara o cálculo do Documento de Carga com o de Documento de Frete
					// GW3->GW3_TPDF X GWF->GWF_TPCALC -> 1=Normal;2=Redespacho;3=Reentrega;4=Devolucao;5=Servico;6=Compl. Valor;7=Compl. ICMS;8=Provisao
					If FwFldGet("GW3_TPDF") == GWF->GWF_TPCALC .and. lVldCalc <> .T.
						lVldCalc := .T.

						//Verifica se transportador do cálculo é igual ao emissor do documento de frete.
						If FwFldGet("GW3_EMISDF") != GWF->GWF_TRANSP
							If SuperGetMV('MV_VLCNPJ',,'1') == "2"
								cCpnjDC     := Posicione("GU3", 1,xFilial("GU3") + GW3_EMISDF, "GU3_IDFED" )
								cCpnjDCNun  := SUBSTR(cCpnjDC,1,8)
								cCpnjDF  	 := Posicione("GU3", 1,xFilial("GU3") + GWF_TRANSP, "GU3_IDFED" )
								cCpnjDFNun  := SUBSTR(cCpnjDF,1,8)
								If cCpnjDCNun != cCpnjDFNun
									lVldCalc := .F.
								EndIf
							Else
								lVldCalc := .F.
							EndIf
						EndIf
					EndIf
 
          // Valida se o calculo não está vinculado a outro documento de frete
					If lVldCalc .And. FwFldGet("GW3_TPDF") == GWF->GWF_TPCALC .And. lExistCamp .And. !Empty(GWF->(GWF_CDESP+GWF_EMISDF+GWF_SERDF+GWF_NRDF+DToS(GWF_DTEMDF))) .And.;
						GWF->(GWF_FILIAL+GWF_CDESP+GWF_EMISDF+GWF_SERDF+GWF_NRDF+DToS(GWF_DTEMDF)) <>  FwFldGet("GW3_FILIAL")+FwFldGet("GW3_CDESP")+FwFldGet("GW3_EMISDF")+FwFldGet("GW3_SERDF")+FwFldGet("GW3_NRDF")+DToS(FwFldGet("GW3_DTEMIS"))
						lVldCalc := .F.
					EndIf
					
					dbSelectArea("GWH")
					dbSkip()
				EndDo
			Else
				lVldCalc := .F.
			EndIf

			If !lVldCalc .and. !(IsInCallStack("GFEA115") .or. IsInCallStack("GFEA118"))	
				Help( ,, 'HELP',, "É necessário que haja um Cálculo de Frete dos Documentos de Carga que possua o mesmo Tipo do Documento de Frete, e Transportador do Cálculo igual ao Emissor do Documento de Frete.", 1, 0) //Antiga STR0073 e STR0072 "É necessário que haja um Cálculo de Frete dos Documentos de Carga que possua o mesmo Tipo do Documento de Frete, e Transportador do Cálculo igual ao Emissor do Documento de Frete."
				lRet := .F.
			elseif !lVldCalc .and. (IsInCallStack("GFEA115") .or. IsInCallStack("GFEA118"))	
				Help( ,, 'HELP',, "É necessário que haja um Cálculo de Frete dos Documentos de Carga que possua o mesmo Tipo do Documento de Frete, e Transportador do Cálculo igual ao Emissor do Documento de Frete.", 1, 0) //Antiga STR0073 e STR0072 "É necessário que haja um Cálculo de Frete dos Documentos de Carga que possua o mesmo Tipo do Documento de Frete, e Transportador do Cálculo igual ao Emissor do Documento de Frete."
				lRet := .F.
				Return .F.
			EndIf
		EndIf

	EndIf

	Return lRet


	//---------------------------------------------------------------------------------------------------
	/*/{Protheus.doc} GFEA065XF()
	Integração com EMS - Fiscal
	Generico

	@sample
	GFEA065XF()

	@author Israel Possoli
	@since 30/04/2010
	@version 1.0
	/*///------------------------------------------------------------------------------------------------

Function GFEA065XF(lAutom, nOpc, lExec)
	Local lRet     := .F.
	Local aRet     := {}
	Local dData    := nil
	Local lIntGFE  := SuperGetMv("MV_INTGFE" ,.F.,.F.)
	Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")
	Local cSiGFE   := SuperGetMv("MV_SIGFE"  ,.F.,"2")
	Local cERPGFE  := SuperGetMv("MV_ERPGFE" ,.F.,"2")
	Local lCpoTES  := GFEA065INP()
	Local lcall115 := IsInCallStack("GFEA115")
	Local lcall118 := IsInCallStack("GFEA118")
	Local cDTInt   := SuperGetMv("MV_DSOFDT",.F.,"1")
	Local lMsg     := .F.
	Local dDtUlFe  := SuperGetMv("MV_DTULFE",.F.,"01/01/1900")

	Default lAutom := .F. // parametro referente a integração automatica
	Default nOpc := '1'
	Default lExec := .F.

	//Atualiza automaticamente a data base do sistema na virada do dia
	FwDateUpd(.T.)
	
	If !lcall115 .and. !lcall118
		dData := dDatabase
	EndIf
	
	If !lAutom

		If dData <= dDtUlFe .and. cERPGFE == "2"
			Help( ,, 'Help',, STR0075 + DToC(dDtUlFe) + STR0076, 1, 0 ) //"Data de transação deve ser posterior a data do último fechamento: "###" (Parâmetro MV_DTULFE)"
			Return .F.
		EndIf
		
		// Deve ser Não-Enviado ou Rejeitado
		If GW3->GW3_SITFIS != "1".AND.GW3->GW3_SITFIS != "3"
			Help( ,, 'Help',, STR0074, 1, 0 ) //"Somente Documentos de Frete Não-Enviado ou Rejeitado podem ser integrados"
			Return .F.
		EndIf

		// Deve ser Aprov.Sistema ou Aprov.Usuario
		If GW3->GW3_SIT != "3".AND.GW3->GW3_SIT != "4"
			Help( ,, 'Help',, STR0090, 1, 0 ) //"Somente Documentos de Frete Aprov.Sistema ou Aprov.Usuario podem ser integrados"
			Return .F.
		EndIf

	EndIf

	If cERPGFE == "1"

		If (cDTInt == "2" .or. cDTInt == "3") .and. (lcall115 .or. lcall118)
			lMsg := .T.
			PosVal115(lMsg)
			Return .F.
		EndIf
		// Data Informada (3)
		//		- Data Informada = "".OR.Data Informada <= MV_DTULFE Mensagem não processa;
		//		- GW3_DTFIS = Data Informada	
		If cDTInt == "3" 
			dData := GFEA065DT()
			If Empty(dData)
				Return .F.
			EndIf

			If dData <= dDtUlFe .AND. !lAutom
				Help( ,, 'Help',, STR0075 + DTOC(dDtUlFe) + STR0076, 1, 0 ) //"Data de transação deve ser posterior a data do último fechamento: "###" (Parâmetro MV_DTULFE)"
				Return .F.
			EndIf
		EndIf

		// Data Financeira (2)
		// 		- Se GW6_DTFIN = "".OR.GW6_DTFIN <= MV_DTULFE  continue;
		//		- GW3_DTFIS = GW6_DTFIN
		If cDTInt == "2" 
			dbSelectArea("GW6")
			dbSetOrder(1)
			If dbSeek(xFilial("GW6") + GW3->GW3_EMIFAT + GW3->GW3_SERFAT + GW3->GW3_NRFAT + DToS(GW3->GW3_DTEMFA))
				If GW6->GW6_SITFIN != "4"
					Help( ,, 'Help',, "A Fatura de Frete não foi atualizada no financeiro.", 1, 0 )
					Return .F.
				EndIf

				If GW6->GW6_DTFIN <= dDtUlFe .AND. !lAutom
					Help( ,, 'Help',, STR0078 + DTOC(dDtUlFe) + STR0076, 1, 0 ) //"Data de envio da Fatura de Frete deve ser posterior a data do último fechamento: "###" (Parâmetro MV_DTULFE)"
					Return .F.
				EndIf
			Else
				Help( ,, 'Help',, "Integração com o fiscal não executada, pois não há Fatura de Frete relacionado a este Documento de Frete para definir a data de transação. Verificar o parâmetro 'Data de Transação do Documento Fiscal' na aba 'Integrações Datasul'.", 1, 0 ) 
				Return .F.
			EndIf
			dData := GW6->GW6_DTFIN
		EndIf

		// Data de Entrada (1)
		//		- MV_DSOFDT = 1
		//		- Se GW3_DTENT = "".OR.GW3_DTENT <= MV_DTULFE  continue;
		//		- GW3_DTFIS = GW3_DTENT
		If cDTInt == "1"
			If Empty(GW3->GW3_DTENT)
				Help( ,, 'Help',, STR0077, 1, 0 ) //"A Fatura de Frete não foi enviada"
				Return .F.
			EndIf

			If GW3->GW3_DTENT <= dDtUlFe .AND. !lAutom
				Help( ,, 'Help',, STR0078 + DTOC(dDtUlFe) + STR0076, 1, 0 ) //"Data de envio da Fatura de Frete deve ser posterior a data do último fechamento: "###" (Parâmetro MV_DTULFE)"
				Return .F.
			EndIf
			dData := GW3->GW3_DTENT
		EndIf
	EndIf

	// Início Ponto de Entrada Britania
	If ExistBlock("XGFEENOF")
		aRotAdic := ExecBlock("XGFEENOF",.f.,.f.,{GW3->GW3_FILIAL, GW3->GW3_CDESP, GW3->GW3_EMISDF, GW3->GW3_SERDF, GW3->GW3_NRDF, DTOS(GW3->GW3_DTEMIS)})
		If aRotAdic == .F.
			Return .F.
		endif
	EndIf
	// Fim Ponto de Entrada Britania

	// A tela para informar os campos de integração deve ser aberta somente quando a integração
	// for com ERP Protheus e quando a execução da função for através da tela do GFEA065
	// e somente para a integração como Documento Fiscal
	If lCpoTES .And. cERPGFE == "2"
		If lExec
			If cSiGFE == "1" .And. nOpc == "1"
				lRet := GFEA065IPR(.T., "", nOpc )
				If !lRet
					MsgAlert( "Operação Cancelada pelo Usuário - Produto não informado" )
					Return .F.
				EndIf
			EndIf
			If !GFE065VCPO(nOpc, .T.)  // Valida se os campos de Integracao protheus estão preenchidos
				Return .F.
			EndIf
		ElseIf lAutom
			GFE065VCPO(nOpc, .T.)  // Preenche os campos de integração Protheus caso estejam vazios
		EndIf
	EndIf

	aRet := GFEA065In("2", dData, nOpc) // Pendente, Data, Fiscal -> nOpc = 1 ou 4	


	If !(lIntGFE == .T. .And. cIntGFE2 $ "1S")
		If !lAutom
			If aRet[1]
				MsgInfo("Documento de Frete enviado para atualização no Fiscal.")
			Else
				Alert("Documento de Frete não foi enviada para atualização no Fiscal por causa do seguinte erro: " + aRet[1][6])
			EndIf
		EndIf
	EndIf

	Return lRet

	//---------------------------------------------------------------------------------------------------
	/*/{Protheus.doc} GFEA065XC()
	Integração com EMS - Apropriação de Custos por Lote
	Generico

	@sample
	GFEA065XC()

	@author Israel Possoli
	@since 30/04/2010
	@version 1.0
	/*///------------------------------------------------------------------------------------------------
Function GFEA065XC(lAutom, nOpc, lExec)
	Local lRet       := .F.
	Local aRet       := {}
	Local dData      := CtoD("  /  /  ")
	Local dDataint   := Date()
	Local cParData   := SuperGetMV('MV_DSDTRE',,'1') // Parametro Int Origem Data de Integração
	Local lIntGFE    := SuperGetMv("MV_INTGFE",.F.,.F.)
	Local cIntGFE2   := SuperGetMv("MV_INTGFE2",.F.,"2")
	Local cSitFinFat := "" // Situação financeira fatura
	Local cSiGFE     := SuperGetMv("MV_SIGFE", .F., "2")
	Local cERPGFE    := SuperGetMv("MV_ERPGFE", .F., "2")
	Local lCpoTES    := GFEA065INP()
	Local lcall115   := IsInCallStack("GFEA115")
	Local lcall118   := IsInCallStack("GFEA118")
	Local dDtUlFe    := SuperGetMv("MV_DTULFE",.F.,"01/01/1900")
	
	Default lAutom   := .F. // parametro referente a integração automatica
	Default nOpc     := "2" // Tipo de integração
	Default lExec    := .F.

	//Atualiza automaticamente a data base do sistema na virada do dia
	FwDateUpd(.T.)
	
	If !lcall115 .and. !lcall118
		dDataint := dDatabase
	EndIf
	
	If dDataint <= dDtUlFe .and. cERPGFE == "2"
		If !lAutom
			Help( ,, 'Help',, STR0075 + DToC(dDtUlFe) + STR0076, 1, 0 ) //"Data de transação deve ser posterior a data do último fechamento: "###" (Parâmetro MV_DTULFE)"
		EndIf	
		Return .F.
	EndIf
		
	If GW3->GW3_SITREC != "1".AND.GW3->GW3_SITREC != "3" // Não-Enviado ou Rejeitado
		If !lAutom
			Help( ,, 'Help',, STR0074, 1, 0 ) //"Somente Documentos de Frete Não-Enviado ou Rejeitado podem ser integrados"
		EndIf
		Return .F.
	EndIf

	// Deve ser Aprov.Sistema ou Aprov.Usuario
	If GW3->GW3_SIT != "3".AND.GW3->GW3_SIT != "4"
		If !lAutom
			Help( ,, 'Help',, STR0090, 1, 0 ) //"Somente Documentos de Frete Aprov.Sistema ou Aprov.Usuario podem ser integrados"
		EndIf
		Return .F.
	EndIf

	If Empty(cParData)
		cParData := "1"
	EndIf

	//Integração com Datasul
	If SUPERGETMV("MV_ERPGFE",.F.,"2") == "1"
		If cParData == "3" 			//Informada Usuário
			dData := GFEA065DT()
		ElseIf cParData == "1" 		//Data Corrente
			dData := DDATABASE
		ElseIf cParData == "2" 		//Data Entrada
			dData := GW3->GW3_DTENT
		ElseIf cParData == "4" //1=Nao Enviada;2=Pendente;3=Rejeitada;4=Atualizada;5=Pendente Desatualizacao
			dbSelectArea("GW6")
			dbSetOrder(1)
			If dbSeek(xFilial("GW6")+GW3->GW3_EMIFAT+GW3->GW3_SERFAT+GW3->GW3_NRFAT+DTOS(GW3->GW3_DTEMFA))
				cSitFinFat := GW6->GW6_SITFIN
				dData := GW6->GW6_DTFIN
				If cSitFinFat != "4"
					Help( ,, 'Help',, "A Fatura de Frete não foi atualizada no financeiro.", 1, 0 )
					Return .F.
				EndIf
			else 
				Help( ,, 'Help',, "O parâmetro Data Integração Recebimento esta configurado para assumir a data do Financeiro, porém não existe Fatura de Frete atualizada com o Financeiro para este Documento de Frete.", 1, 0 )
			EndIf
		EndIf

		If Empty(dData)
			Return .F.
		EndIf

		If dData <= dDtUlFe
			Help( ,, 'Help',, STR0075 + DTOC(dDtUlFe) + STR0076, 1, 0 ) //"Data de transação deve ser posterior a data do último fechamento: "###" (Parâmetro MV_DTULFE)"
			Return .F.
		EndIf
	EndIf

	// A tela para informar os campos de integração deve ser aberta somente quando a integração
	// for com ERP Protheus e quando a execução da função for através da tela do GFEA065
	If lCpoTES .And. cERPGFE == "2"
		If lExec
			If cSiGFE == "1"
				lRet := GFEA065IPR(.T., "", nOpc )
				If !lRet
					MsgAlert( "Operação Cancelada pelo Usuário - Produto não informado" )
					Return .F.
				EndIf
			EndIf
			If !GFE065VCPO(nOpc, .T.)  //Valida se os campos de Integracao protheus estão preenchidos
				Return .F.
			EndIf
		ElseIf lAutom
			GFE065VCPO(nOpc, .T.)  // Preenche os campos de integração Protheus caso estejam vazios
		EndIf
	EndIf

	aRet := GFEA065In("2", dData, nOpc) // Pendente, Data, Custos

	If !(lIntGFE == .T. .And. cIntGFE2 $ "1S")
		If !lAutom
			If aRet[1]
				lRet := .T.
				MsgInfo("Documento de Frete enviado para atualização no Recebimento.")
			Else
				Alert("Documento de Frete não foi enviado para atualização no Recebimento. Motivo: " + aRet[1][6])
			EndIf
		EndIf
	EndIf

Return lRet

/*--------------------------------------------------
Função para desatualização no Fiscal ou Recebimento
--------------------------------------------------*/

Function GFEA065XD(cOp)

	Local aRet     := {}
	Local lIntGFE  := SuperGetMv("MV_INTGFE",.F.,.F.)
	Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")
	Local dDtUlFe  := SuperGetMv("MV_DTULFE",.F.,"01/01/1900")

	If cOp == "1" .And. GW3->GW3_SITFIS != "4"
		Help( ,, 'Help',, "O Documento de Frete deve estar atualizado no Fiscal", 1, 0 ) //"O Documento de Frete deve estar atualizado no Financeiro"
		Return
	ElseIf cOp == "2" .And. GW3->GW3_SITREC != "4"
		Help( ,, 'Help',, "O Documento de Frete deve estar atualizado no Recebimento", 1, 0 ) //"O Documento de Frete deve estar atualizado no Recebimento"
		Return
	EndIf

	If !Empty(GW3->GW3_DTFIS) .And. GW3->GW3_DTFIS <= dDtUlFe
		Help( ,, 'Help',, STR0075 + DToC(dDtUlFe) + STR0076, 1, 0 ) //"Data de transação deve ser posterior a data do último fechamento: "###" (Parâmetro MV_DTULFE)"
		Return
	EndIf

	If Existblock( "GFEA65XD" )
		If ! Execblock( "GFEA65XD" , .F. , .F. , {cOp} )
			Return
		Endif
	EndIf

	If !MsgNoYes("Deseja desatualizar o Documento de Frete no " + IIf(cOp == "1", "Fiscal", "Recebimento") + "?", "Aviso")
		Return
	EndIf

	aRet := GFEA065In("5", , cOp)

	If !(lIntGFE == .T. .And. cIntGFE2 $ "1S")
		If aRet[1]
			MsgInfo("Documento de Frete enviado para desatualização no " + IIf(cOp == "1", "Fiscal", "Recebimento"))
		Else
			Alert("Documento de Frete não foi enviada para desatualização no " + IIf(cOp == "1", "Fiscal", "Recebimento") + " por causa do seguinte erro: " + aRet[2][6])
		EndIf
	EndIf

	Return Nil

	//---------------------------------------------------------------------------------------------------
	/*/{Protheus.doc} -()
	Função utilizada em Integração.
	Generico

	@parametros
	cSituacao: Situação a ser atribuida
	1=Nao Enviado
	2=Pendente
	3=Rejeitado
	4=Atualizado
	5=Pendente Desatualizacao
	6=Nao se Aplica
	dData: Data a ser atribuida
	tpAcaoInt: Tipo de integração, influencia em quais campos a situação e data serão atribuidos. 1 = Fiscal, 2 = Despesas, 3 = Ambos

	@sample
	GFEA100In()

	@author Israel Possoli
	@since 14/04/2010
	@version 1.0
	/*///------------------------------------------------------------------------------------------------
Function GFEA065In(cSituacao, dData, tpAcaoInt,cFatu)
	Local oModelPai 
	Local oModel    
	Local aRet      := {.T., {}}
	Local aRetAux   := {.T.,"",""}
	Local cProg     := "1"
	Local cERPGFE   := SuperGetMv("MV_ERPGFE", .F., "2")

	//*******************************************************************************************************************
	// Quando esta função (GFEA065In) for alterada é imprescindível olhar a função (GFEAIntGW3), pois elas são espelho 
	// uma da outra, verificar se há necessidade de alterar as duas.
	//*******************************************************************************************************************

	If cFatu == "1" .and. cERPGFE == "2"
		aRet := GFEAIntGW3(cSituacao, dData, tpAcaoInt,cFatu) 
	Else 
		oModelPai := FWLoadModel("GFEA065")
		oModel    := oModelPai:GetModel("GFEA065_GW3")
		If cSituacao == "5"

			//Desatualização do Documento de Frete no Protheus. Nova integração.
			//Uso do RecLock pelo confronto do retorno de erro do MsExecAuto com o model
			GFEA065IPG(tpAcaoInt, "5",, @aRetAux)

			If !Empty(aRetAux[2])

				If aRetAux[1]

					RecLock("GW3", .F.)
					If tpAcaoInt == "1" // Fiscal
						GW3->GW3_SITFIS := "1"
						GW3->GW3_DTFIS  := CtoD("  /  /  ")
						GW3->GW3_MOTFIS := ""
					ElseIf tpAcaoInt == "2" .And. !(GW3->GW3_TPDF == "3" .And. GW3->GW3_VLDF == 0) // Recebimento
						GW3->GW3_SITREC := "1"
						GW3->GW3_DTREC  := CtoD("  /  /  ")
						GW3->GW3_MOTREC := ""
					EndIf
					GW3->( MsUnlock() )

					Return {.T., {}}

				Else

					RecLock("GW3", .F.)
					If tpAcaoInt == "1" // Fiscal
						GW3->GW3_SITFIS := "4"
						GW3->GW3_MOTFIS := aRetAux[3]
					ElseIf tpAcaoInt == "2" // Recebimento
						GW3->GW3_SITREC := "4"
						GW3->GW3_MOTREC := aRetAux[3]
					EndIf
					GW3->( MsUnlock() )

					Return {.F., {,,,,,aRetAux[3]}}

				EndIf

			EndIf

		EndIf

		oModelPai:SetOperation( 4 )
		oModelPai:Activate()

		if  cERPGFE == "2" // Campo GW3_ACINT receberá quatro opções somente na integração Protheus
			If AllTRIM(tpAcaoInt) $ "1;3"
				oModel:SetValue( 'GW3_ACINT', "1" )
			ElseIf AllTRIM(tpAcaoInt) == "2"
				oModel:SetValue( 'GW3_ACINT', "2" )
			ElseIf AllTRIM(tpAcaoInt) == "4"
				oModel:SetValue( 'GW3_ACINT', "3" )
			ElseIf AllTRIM(tpAcaoInt) == "5"
				oModel:SetValue( 'GW3_ACINT', "4" )
			Else
				oModel:SetValue( 'GW3_ACINT', AllTRIM(tpAcaoInt) )
			EndIf
		Else
			oModel:SetValue( 'GW3_ACINT', Iif( AllTRIM(tpAcaoInt) == "3", "1", AllTRIM(tpAcaoInt))) // Ação do Tipo de Integração
		EndIf

		if IsInCallStack("GFEA115AIN")
			cProg = "2"
		EndIf

		// Fiscal
		If tpAcaoInt $ "1;3" .And. oModel:getValue('GW3_SITFIS') != '6'

			oModel:SetValue('GW3_SITFIS', AllTrim(cSituacao))

			If cSituacao != "5"
				oModel:SetValue('GW3_DTFIS', dData)
			EndIf

			If cSituacao == "2"
				oModel:ClearField('GW3_MOTFIS')
			EndIf

		EndIf

		// Recebimento
		If tpAcaoInt $ "2;3" .And. oModel:getValue('GW3_SITREC') != '6'

			oModel:SetValue('GW3_SITREC', AllTrim(cSituacao))

			If cSituacao != "5"
				oModel:SetValue('GW3_DTREC',  dData)
			EndIf

			If cSituacao == "2"
				oModel:ClearField('GW3_MOTREC')
			EndIf

		EndIf

		If cSituacao == "3" .Or. cSituacao == "4"
			// Geração da grade contábil
			GFERatDF(.F.,oModel:getValue("GW3_CDESP"),oModel:getValue("GW3_EMISDF"),oModel:getValue("GW3_SERDF"),oModel:getValue("GW3_NRDF"),oModel:getValue("GW3_DTEMIS"))
		EndIf

		If tpAcaoInt == "4"  // Pre-Nota

			oModel:SetValue('GW3_SITFIS', AllTrim(cSituacao))

			If cSituacao != "5"
				oModel:SetValue('GW3_DTFIS', dData)
			EndIf

			If cSituacao == "2"
				oModel:ClearField('GW3_MOTFIS')
			EndIf

		End If

		If tpAcaoInt == "5"  // Pre-CTE

			oModel:SetValue('GW3_SITREC', AllTrim(cSituacao))

			If cSituacao != "5"
				oModel:SetValue('GW3_DTREC', dData)
			EndIf

			If cSituacao == "2"
				oModel:ClearField('GW3_MOTREC')
			EndIf

		End If

		If oModelPai:VldData()
			oModelPai:CommitData()
			If !IsInCallStack("GFEA065")
				//Quando a integração não ocorreu, é necessário retornar falso e a mensagem de erro
				If tpAcaoInt $ "1;3;4"
					If oModel:GetValue('GW3_SITFIS') == "3" //Situação Rejeitado
						aRet := {.F., {,,,,,oModel:GetValue('GW3_MOTFIS'),,,}}
					EndIf
				EndIf
				If tpAcaoInt $ "2;3;5"
					If oModel:GetValue('GW3_SITREC') == "3" //Situação Rejeitado
						aRet := {.F., {,,,,,oModel:GetValue('GW3_MOTREC'),,,}}
					EndIf
				EndIf
			EndIf
		Else
			aRet := {.F., oModelPai:GetErrorMessage()}
		EndIf

		oModelPai:Deactivate()
		oModelPai:Destroy()
		oModelPai := nil

	EndIf	

	Return aRet


	//---------------------------------------------------------------------------------------------------
	/*/{Protheus.doc} GFEA065DT()
	Função utilizada em Integração para buscar a data que será utilizada.
	Generico

	@sample
	GFEA065DT()

	@author Israel Possoli
	@since 29/04/2010
	@version 1.0
	/*///------------------------------------------------------------------------------------------------
Function GFEA065DT()
	Local dData := Date()
	Local lOk := .F.

	DEFINE DIALOG oDlg TITLE "Seleciona a data de transação no fiscal" FROM 180,180 TO 350,460 PIXEL //"Seleciona a Data"
	// Cria objeto
	oMsCalend := MsCalend():New(01,01,oDlg,.F.)

	// Define o dia a ser exibido no calendário
	oMsCalend:dDiaAtu := dData

	// Code-Block para mudança de Dia
	oMsCalend:bChange := {|| dData := oMsCalend:dDiaAtu}

	oTButton1 := TButton():New( 070, 30, STR0082,oDlg,{||lOk := .T.,oDlg:End()}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Ok"
	oTButton1 := TButton():New( 070, 75, STR0083,oDlg,{||oDlg:End()}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Cancelar"

	ACTIVATE DIALOG oDlg CENTERED

	If !lOk
		dData := nil
	EndIf

Return dData

//-----------------------------------------------------------

Function GFEA065CC()
	Local lRet       := .T.
	Local aColsComp  := {}
	Local nSeqComp   := 000
	Local cNrCalcPri := ""

	dbSelectArea("GW4")
	dbSetOrder(1)
	If dbSeek(xFilial("GW4")+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF+DTOS(GW3->GW3_DTEMIS))

		dbSelectArea("GWH")
		dbSetOrder(2)
		If dbSeek(xFilial("GWH")+GW4->GW4_TPDC+GW4->GW4_EMISDC+GW4->GW4_SERDC+GW4->GW4_NRDC)

			dbSelectArea("GWI")
			dbSetOrder(1)
			dbSeek(xFilial("GWI")+GWH->GWH_NRCALC)

			While !Eof() .and. GWI->GWI_NRCALC == GWH->GWH_NRCALC
				nSeqComp += 1
				aAdd(aColsComp,{ nSeqComp ,; //Emitente do Documento
				GWI->GWI_CDCOMP,;  //Serie do Documento
				GWI->GWI_VLFRET,;
				GW3->GW3_EMISDF})

				cNrCalcPri := GWH->GWH_NRCALC

				dbSelectArea("GWI")
				GWI->( dbSkip() )
			EndDo

		EndIf

		If Empty(cNrCalcPri)

			nSeqComp += 1
			aAdd(aColsComp,{ nSeqComp ,       ; //Emitente do Documento
			GWI->GWI_CDCOMP, ;  //Serie do Documento
			GWI->GWI_VLFRET, ;
			GW3->GW3_EMISDF  ;
			})
		EndIf

		dbSelectArea("GW4")
		GW4->( dbSkip() )
	EndIf

	GFEA065A(aColsComp,cNrCalcPri)

return (lRet)

//---------------------------------------------------------------------------

Static Function GFEA065ADD(oPanel,oView)

	@ 10, 10 Button STR0087 Size 36, 13 Message STR0088 Pixel Action GFEADOCRE(FwFldGet("GW4_TPDC"),FwFldGet("GW4_EMISDC"),FwFldGet("GW4_SERDC"),FwFldGet("GW4_NRDC")) of oPanel //"Doc.Relac." ### "Documentos Relacionados"

Return .T.

//---------------------------------------------------------------------------

Static Function GFEADOCRE(cTpDc, cEmisDc, cSerDc, cNrDc)
	Local oView     := FWViewActive()
	Local oModel    := oView:GetModel()
	Local oModelGW4 := oModel:GetModel("GFEA065_GW4")
	Local aAreaGWH  := GWH->(GetArea())
	Local aAreaGWF  := GWF->(GetArea())
	Local aPosGWH
	Local nLineaUX
	Local nTotLen

	Local nCalc     := 0
	Local nDC       := 0
	Local nChange   := 0
	Local aErroGW4
	Local cGW3_TPDF
	Local cGW3_EMISDF

	nLineaUX := oModelGW4:GetLine()

	If oModelGW4:IsEmpty()
		Help(,,'HELP',, "Informe pelo menos um Documento de Carga para buscar os relacionados a ele.", 1, 0)
		Return .F.
	EndIf

	If oModelGW4:IsDeleted()
		Help(,,'HELP',, "O registro selecionado está deletado.", 1, 0)
		Return .F.
	EndIf

	If !oModelGW4:VldLineData()
		aErroGW4 := oModel:GetErrorMessage()
		Help(,,'HELP',, aErroGW4[6], 1, 0)
		Return .F.
	EndIf

	cGW3_TPDF 	:= FwFldGet("GW3_TPDF")
	cGW3_EMISDF	:= FwFldGet("GW3_EMISDF")

	dbSelectArea("GWH")
	GWH->( dbSetOrder(2) )
	GWH->( dbSeek(xFilial("GWH") + cTpDc + cEmisDc + cSerDc + cNrDc) )
	While !GWH->( Eof() ) .And. ;
	GWH->GWH_FILIAL == xFilial("GWH") .And. ;
	GWH->GWH_CDTPDC == cTpDc 		 .And. ;
	GWH->GWH_EMISDC == cEmisDc 		 .And. ;
	GWH->GWH_SERDC  == cSerDc 		 .And. ;
	GWH->GWH_NRDC   == cNrDc

		aPosGWH := GWH->( GetArea() )

		dbSelectArea("GWF")
		GWF->( dbSetOrder(1) )
		If GWF->( dbSeek(xFilial("GWF") + GWH->GWH_NRCALC) )
			If GWF->GWF_TPCALC == cGW3_TPDF .And. GWF->GWF_TRANSP == cGW3_EMISDF
				nCalc++

				dbSelectArea("GWH")
				GWH->( dbSetOrder(1) )
				GWH->( dbSeek(xFilial("GWH") + GWF->GWF_NRCALC) )
				While !GWH->( Eof() ) .AND. ;
				GWH->GWH_FILIAL == xFilial("GWH")  .AND. ;
				GWF->GWF_NRCALC == GWH->GWH_NRCALC

					dbSelectArea("GW1")
					GW1->( dbSetOrder(1) )
					If GW1->( dbSeek(xFilial("GW1") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC) )

						If oModelGW4:SeekLine({{"GW4_TPDC", GW1->GW1_CDTPDC}, {"GW4_EMISDC", GW1->GW1_EMISDC}, ;
						{"GW4_SERDC", GW1->GW1_SERDC}, {"GW4_NRDC", GW1->GW1_NRDC}})

							If oModelGW4:IsDeleted()
								oModelGW4:UndeleteLine()
								nDc++
							ElseIf GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC != ;
							cTpDc + cEmisDc + cSerDc + cNrDc
								nDc++
								nChange++
							EndIf

							oModelGW4:GoLine( nLineaUX )
							GWH->( dbSetOrder(1) )
							GWH->( dbSkip() )
							Loop
						EndIf

						nTotLen := oModelGW4:Length() + 1

						If oModelGW4:AddLine() != nTotLen
							Help(,,'HELP',, oModel:GetErrorMessage()[6],1,0)
						Else
							nDc++
							oModelGW4:LoadValue('GW4_TPDC'  , GW1->GW1_CDTPDC)
							oModelGW4:LoadValue('GW4_EMISDC', GW1->GW1_EMISDC)
							oModelGW4:LoadValue('GW4_NMEMIS', POSICIONE("GU3", 1, xFilial("GU3") + GW1->GW1_EMISDC, "GU3_NMEMIT"))
							oModelGW4:LoadValue('GW4_SERDC' , GW1->GW1_SERDC )
							oModelGW4:LoadValue('GW4_NRDC'  , GW1->GW1_NRDC  )
						EndIf

					EndIf

					GWH->( dbSkip() )
				EndDo

			EndIf

		EndIf

		RestArea(aPosGWH)

		GWH->( dbSkip() )
	EndDo

	RestArea(aAreaGWF)
	RestArea(aAreaGWH)

	oModelGW4:SetLine(nLineaUX)
	oView:Refresh()

	If nCalc == 0
		Help(,,'HELP',, "Não foram encontrados Cálculos do tipo " + GFEFldInfo("GW3_TPDF", FwFldGet("GW3_TPDF"), 2) + " para o Documento de Carga.", 1, 0)
	ElseIf nDC == 0
		Help(,,'HELP',, "Não foram encontrados outros Documentos de Carga para vincular ao Documento de Frete.", 1, 0)
	ElseIf nDC == nChange
		Help(,,'HELP',, "Todos os Documentos de Carga relacionados a este já foram vinculados.", 1, 0)
	EndIf

Return

/*Tipo de Tributação do Documento*/
Function GFEA065TTD()
	Local cEmisDf := FwFldGet("GW3_EMISDF")
	Local cCdEsp  := FwFldGet("GW3_CDESP" )
	Local lRet    := "1"
	Local cTpImp

	/*Verifica tipo de imposto da especie do documento*/
	dbSelectArea("GVT")
	dbSetOrder(1)
	If dbSeek(xFilial("GVT")+cCdEsp)
		If GVT->GVT_TPIMP == "1"
			cTpImp := "1"  //ICMS
		Else
			cTpImp := "2"  //ISS
		Endif
	Endif

	dbSelectArea("GU3")
	dbSetOrder(1)
	If dbSeek(xfilial("GU3")+cEmisDf)
		If (cTpImp == "1" .And. GU3->GU3_CONICM == "2") .Or.;
		(cTpImp == "2" .And. GU3->GU3_CONISS == "2")
			lRet := "2"
		Else
			If cTpImp == "1"
				If GU3->GU3_APUICM == "1"
					lRet := "1"
				ElseIf GU3->GU3_APUICM == "2"
					lRet := "3"
				ElseIf GU3->GU3_APUICM == "3"
					lRet := "4"
				ElseIf GU3->GU3_APUICM == "4"
					lRet := "7"
				Endif
			ElseIf cTpImp == "2"
				If GU3->GU3_APUISS == "1"
					lRet := "1"
				Else
					lRet := "2"
				Endif
			Endif
		Endif
	Endif
Return lRet

Function GFEA065BIM()
	Local cCdEsp  := FwFldGet("GW3_CDESP"  )
	Local nVlPeda := FwFldGet("GW3_PEDAG"  )
	Local cPdgFrt := FwFldGet("GW3_PDGFRT" )
	Local cIcmPdg := FwFldGet("GW3_ICMPDG" )
	Local nVlDf   := FwFldGet("GW3_VLDF"   )
	Local nVlBase := 0

	dbSelectArea("GVT")
	dbSetOrder(1)
	If dbSeek(xFilial("GVT")+cCdEsp)
		If GVT->GVT_TPIMP == "1" //ICMS
			If cPdgFrt == "1" .And. cIcmPdg == "2"
				If nVlDf > 0
					nVlBase := nVlDf - nVlPeda
				Endif
			Else
				nVlBase := nVlDf
			Endif
		Endif
	Endif

Return nVlBase

Function GFEA065VIM()
	Local nPcImp  := FwFldGet("GW3_PCIMP"  )
	Local nBasImp := FwFldGet("GW3_BASIMP" )
	Local cTpTrib := FwFldGet("GW3_TRBIMP" )
	Local nVlImp  := 0

	If cTpTrib == "2" .And. nPcImp > 0
		Return .F.
	Endif
	nVlImp := nBasImp * ( nPcImp / 100 )

Return nVlImp

Function GFEA065ISE()
	Local cTpTrib := FwFldGet("GW3_TRBIMP" )
	Local nZeraVl := FwFldGet("GW3_PCIMP"  )

	If cTpTrib == "2"
		nZeraVl := 0
	Endif

Return nZeraVl

//-----------------------------

Function GFEA065PRE()

	Local cTpTrib := FwFldGet("GW3_TRBIMP")
	Local cEmisDf := FwFldGet("GW3_EMISDF")
	Local cNrCid  := ""
	Local cCdUf   := ""
	Local cIcmPre := 0

	If cTpTrib == "7"
		cNrCid  := Posicione("GU3", 1,xFilial("GU3") + cEmisDf, "GU3_NRCID" )
		cCdUf   := Posicione("GU7", 1,xFilial("GU7") + cNrCid , "GU7_CDUF"  )
		cIcmPre := Posicione("GUT", 1,xFilial("GUT") + cCdUf  , "GUT_ICMPRE")
	Endif

Return cIcmPre

//-----------------------------

Function GFEA065IMP()

	Local cTpTrib  := FwFldGet("GW3_TRBIMP")
	Local nBasImp  := FwFldGet("GW3_BASIMP")
	Local nPcImp   := FwFldGet("GW3_PCIMP")
	Local nPcRet   := FwFldGet("GW3_PCRET")
	Local nVlImpre := 0

	If cTpTrib == "7"
		nVlImpre := nBasImp * nPcImp / 100 * (1 - (nPcRet / 100))
	ElseIf cTpTrib == "3"
		nVlImpre := nBasImp * nPcImp / 100
	Endif

Return nVlImpre

/*---------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA65GTRB
Gatilho dos campos CDESP e EMISDF
Sugere a tributação do documento de frete ao informar a Espécie e o Emissor

@sample
GFEA65GTRB()

@author Israel A Possoli
@since 13/11/09
@version 1.0
---------------------------------------------------------------------------------------------------*/
Function GFEA65GTRB()
	Local cCdEsp  := FwFldGet("GW3_CDESP")
	Local cCdEmis := FwFldGet("GW3_EMISDF")
	Local cApuIcms
	Local cApuIss
	Local cTipoImpEsp := Posicione("GVT", 1, xFilial("GVT")+cCdEsp, "GVT_TPIMP")

	If !Empty(cCdEmis) .And. !Empty(cCdEsp)
		// ICMS ----------------------
		If cTipoImpEsp == "1"
			If Posicione("GU3", 1, xFilial("GU3")+cCdEmis, "GU3_CONICM") == "2" // Não contribuinte ICMS
				Return "2" // Isento/Não Tributado
			Else
				cApuIcms := GU3->GU3_APUICM
				If cApuIcms == "1" // Normal
					Return "1" // Tributado
				ElseIf cApuIcms == "2" // Subs. Tributária
					Return "3"
				ElseIf cApuIcms == "3" // Diferido
					Return "4"
				ElseIf cApuIcms == "4" // Presumido
					Return "7"
				EndIf
			EndIf
		EndIf

		// ISS ----------------------
		If cTipoImpEsp == "2"
			If Posicione("GU3", 1, xFilial("GU3")+cCdEmis, "GU3_CONISS") == "2" // Não contribuinte ISS
				Return "2" // Isento/Não Tributado
			Else
				cApuIss := GU3->GU3_APUISS
				If cApuIss == "1" // Normal
					Return "1" // Tributado
				ElseIf cApuIss == "2" // Subs. Tributária
					Return "3"
				ElseIf cApuIss == "3" // Diferido
					Return "4"
				ElseIf cApuIss == "4" // Presumido
					Return "7"
				EndIf
			EndIf
		EndIf
	EndIf
Return FwFldGet("GW3_TRBIMP")

/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA44COPY
Função chamada após a ativação do Model

@sample
GFEA65ACT(oModel)

@author Octávio Augusto Felippe de Macedo
@since 24/02/2011
@version 1.0
--------------------------------------------------------------------------------------------------*/

Function GFEA65ACT(oModel)
	Local oModelGW3 := oModel:GetModel("GFEA065_GW3")
	Local aFieldGW3 := oModelGW3:GetStruct():aFields
	Local nI
	Local aCmpGW3 := {"GW3_CDESP", "GW3_EMISDF", "GW3_SERDF", "GW3_DTEMIS", "GW3_CDREM", "GW3_CDDEST", "GW3_TPDF", "GW3_DTENT", "GW3_CFOP", ;
	"GW3_PDGFRT", "GW3_ICMPDG", "GW3_PDGPIS", "GW3_TRBIMP", "GW3_PCIMP", "GW3_CDCONS", "GW3_OBS", "GW3_DSOFIT", "GW3_DSOFDT", ;
	"GW3_PCRET", "GW3_TPIMP", "GW3_PRITDF", "GW3_CPDGFE", "GW3_CONTA", "GW3_ITEMCT", "GW3_CC", "GW3_TES" }

	//Atualiza automaticamente a data base do sistema na virada do dia
	FwDateUpd(.T.)

	dDataDf := oModel:getValue("GFEA065_GW3","GW3_DTENT")

	If oModel:GetOperation() == MODEL_OPERATION_INSERT
		oModel:GetModel('GFEA065_GW3'):SetValue('GW3_DTENT',dDataBase)
	EndIf

	If IsInCallStack("GFEA065") .And. lCopy

		For nI := 1 To Len(aFieldGW3)

			If aFieldGW3[nI][3] == "GW3_SIT"
				oModelGW3:SetValue(aFieldGW3[nI][3], "1")
			ElseIf aFieldGW3[nI][3] == "GW3_SITFIS"
				oModelGW3:SetValue(aFieldGW3[nI][3], "1")
			ElseIf aFieldGW3[nI][3] == "GW3_SITREC"
				oModelGW3:SetValue(aFieldGW3[nI][3], "1")
			ElseIf aFieldGW3[nI][3] == "GW3_USUIMP"
				oModelGW3:SetValue(aFieldGW3[nI][3], cUserName)
			ElseIf aFieldGW3[nI][3] == "GW3_DTENT"
				Loop
			ElseIf aFieldGW3[nI][14]
				Loop
			ElseIf aScan( aCmpGW3, {|x| x == aFieldGW3[nI][3] } ) > 0
				oModelGW3:SetValue(aFieldGW3[nI][3], &("GW3->"+aFieldGW3[nI][3]))
			Else
				oModel:ClearField("GFEA065_GW3", aFieldGW3[nI][3])
			EndIf

		Next nI

		lCopy := .F.

	EndIf


Return Nil

/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA65COPY
Rotina que executa a view quando for cópia do Documentos de Frete

@sample
GFEA65COPY()

@author Octávio Augusto Felippe de Macedo
@since 24/02/2011
@version 1.0
--------------------------------------------------------------------------------------------------*/

Function GFEA65COPY()

	lCopy := .T.

	FWExecView(STR0089,"GFEA065",3,,{|| .T.}) //"Cópia"

Return Nil

/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA065GW8
Rotina para preencher o model com a chave dos itens utilizada na integração

@sample
GFEA065GW8()

@author Octávio Augusto Felippe de Macedo
@since 24/02/2011
@version 1.0
--------------------------------------------------------------------------------------------------*/
Static Function GFEA065GW8(oModel)

	Local nCont
	Local aStruc    := {}//Array para armazenar o struct da tabela
	Local aRet      := {}//Array de retorno com os regitros. Formato ##array{ #linha{#recno 1, #campos{,,,}}, #linha{#recno 2, #campos{,,,}} }
	Local aCmp      := {}
	Local nRec      := 1 //Número de registros
	Local aInfo01   := {}
	Local oModelGW4 := oModel:GetModel():GetModel("GFEA065_GW4")

	aStruc := oModel:GetStruct() //Struct da tabela

	dbSelectArea("GW8")
	GW8->( dbSetOrder(1) )
	GW8->( dbSeek(xFilial("GW8") + oModelGW4:GetValue("GW4_TPDC") + oModelGW4:GetValue("GW4_EMISDC") + oModelGW4:GetValue("GW4_SERDC") + ;
	oModelGW4:GetValue("GW4_NRDC")) )
	While !GW8->( Eof() ) .And. xFilial("GW8") == GW8->GW8_FILIAL .And. oModelGW4:GetValue("GW4_TPDC") == GW8->GW8_CDTPDC .And. ;
	oModelGW4:GetValue("GW4_EMISDC") == GW8->GW8_EMISDC .And. oModelGW4:GetValue("GW4_SERDC") == GW8->GW8_SERDC .And. ;
	oModelGW4:GetValue("GW4_NRDC") == GW8->GW8_NRDC

		If aScan(aInfo01, {|x| x == GW8->GW8_INFO1}) == 0

			For nCont := 1 To Len(aStruc:aFields)

				AAdd(aCmp, &("GW8->" + aStruc:aFields[nCont][3]))

			Next nCont

			//Monta o array de acordo com a sequência de campos do struct, para ser mostrado no grid.
			AAdd(aRet, {nRec, aCmp})

			aCmp := {}
			nRec++

			AAdd(aInfo01, GW8->GW8_INFO1)

		EndIf

		GW8->( dbSkip() )

	EndDo

	//Caso não encontre registros, permanece o array em branco Obs: Permanecer todas as 'vírgulas' para não ocorrer erros
	If Empty(aRet)
		aRet := {{0,&("{" + Replicate(",", Len(aStruc:aFields)-1) + "}")}}
	EndIf

Return aRet

//-------------------------------------------------------------------

Function GFEA65ALT()

	dbSelectArea("GW6")
	GW6->( dbSetOrder(1) )
	If GW6->( dbSeek(GW3->GW3_FILFAT + GW3->GW3_EMIFAT + GW3->GW3_SERFAT + GW3->GW3_NRFAT + DToS(GW3->GW3_DTEMFA)) )

		If GW6->GW6_SITAPR $ "2;3"
			Help( ,, 'HELP',, "O Documento de Frete não pode ser alterado, pois, está vinculado a uma Fatura aprovada." + ;
			"É necessário que o Documento de Frete seja desvinculado da Fatura para que possa ser efetuada a alteração.", 1, 0)
			Return .F.
		EndIf

	EndIf

	FWExecView("Alteração", "GFEA065", 4,, {|| .F.}) //"Alteração"

Return

/*----------------------------------------------------------------------
Função para a geração automática da fatura para o documento de frete
----------------------------------------------------------------------*/

Function GFEA65GFAT(lInterface)

	Local aValues    :={}
	Local aAreaGW3 := GW3->( GetArea() )
	Local cAliasQry := ""
	Local cQuery    := "" 
	Local dDtVenc    := Nil
	Local lExistCamp:= GWF->(FieldPos("GWF_CDESP")) > 0 .And. GWF->(FieldPos("GWF_EMISDF")) > 0 .And. GWF->(FieldPos("GWF_SERDF")) > 0 .And. GWF->(FieldPos("GWF_NRDF")) > 0 .And. GWF->(FieldPos("GWF_DTEMDF")) > 0 .And. (FindFunction("GFEA065VFIX") .And. GFEA065VFIX())
	Local cCalVenFat := '1'

	If lInterface .And. !(GW3->GW3_SIT $ "3;4")
		Help( ,, 'Help',, "O Documento de Frete deve estar aprovado para a geração da Fatura.", 1, 0 ) //"O Documento de Frete deve estar aprovado para a geração da Fatura."
		Return
	EndIf

	If !lInterface .And. Posicione("GU3", 1, xFilial("GU3") + GW3->GW3_EMISDF, "GU3_FATAUT") != "1"
		Return
	EndIf

	If lInterface
		dbSelectArea("GW6")
		GW6->( dbSetOrder(1) )
		If dbSeek(xFilial("GW6") + GW3->GW3_EMISDF + GW3->GW3_SERDF + GW3->GW3_NRDF )
			Help( ,, 'Help',, "Fatura já cadastrada no sistema. A fatura já existe no sistema portanto este documento de frete deverá ser vinculado a uma fatura manualmente.", 1, 0 )
			Return
		EndIf
	elseIf IsInCallStack("GFEA066OK")
		dbSelectArea("GW6")
		GW6->( dbSetOrder(1) )
		If dbSeek(xFilial("GW6") + GW3->GW3_EMISDF + GW3->GW3_SERDF + GW3->GW3_NRDF )
			If (GW6->GW6_SITFIN == '1')
				Help( ,, 'Help',, "Fatura já cadastrada no sistema. A fatura já existe no sistema portanto este documento de frete deverá ser vinculado a uma fatura manualmente.", 1, 0 )
				Return
			EndIf
		Endif
	ElseIf (IsInCallStack("GFEA065") .Or. IsInCallStack("GFEA115")) .And. (GW3->GW3_SIT == "3" .Or. GW3->GW3_SIT == "4")
		dbSelectArea("GW6")
		GW6->( dbSetOrder(1) )
		If dbSeek(xFilial("GW6") + GW3->GW3_EMISDF + GW3->GW3_SERDF + GW3->GW3_NRDF )
			If (GW6->GW6_SITFIN == '1')
				Help( ,, 'Help',, "Fatura já cadastrada no sistema. A fatura já existe no sistema portanto este documento de frete deverá ser vinculado a uma fatura manualmente.", 1, 0 )
				Return
			EndIf
		EndIf
	ElseIf (IsInCallStack("GFEA065") .Or. IsInCallStack("GFEA115")) .And. (GW3->GW3_SIT == "1".or.GW3->GW3_SIT == "2")
		dbSelectArea("GW6")
		GW6->( dbSetOrder(1) )
		If dbSeek(xFilial("GW6") + FwFldGet("GW3_EMISDF") + FwFldGet("GW3_SERDF") + (FwFldGet("GW3_NRDF") ))
			Help( ,, 'Help',, "Fatura já cadastrada no sistema. A fatura já existe no sistema portanto este documento de frete deverá ser vinculado a uma fatura manualmente.", 1, 0 )
			Return
		EndIf
	ElseIF IsInCallStack("GFEA065XF")
		dbSelectArea("GW6")
		GW6->( dbSetOrder(1) )
		If dbSeek(xFilial("GW6") + GW3->GW3_EMISDF + GW3->GW3_SERDF + GW3->GW3_NRDF )
			Return
		EndIf
	EndIf


	If !Empty(GW3->GW3_FILFAT + GW3->GW3_EMIFAT + GW3->GW3_SERFAT + GW3->GW3_NRFAT + DToS(GW3->GW3_DTEMFA))

		If lInterface
			Help( ,, 'Help',, "O Documento de Frete já está vinculado a uma Fatura.", 1, 0 ) //"O Documento de Frete já está vinculado a uma Fatura."
		EndIf

		Return
	EndIf

	If GW3->GW3_TPDF == "3" .And. GW3->GW3_VLDF == 0
		If lInterface
			Help( ,, 'HELP',, "Não é permitido gerar uma fatura para o documento de frete deste tipo com valor zerado.", 1, 0)
		EndIf
		
		Return
	EndIf

	If !Empty(GW3->GW3_DTVNFT)
		dDtVenc := GW3->GW3_DTVNFT
	Else

		dDtVenc := GFECalcVc(GW3->GW3_DTEMIS, GW3->GW3_EMISDF)

		If lInterface

			// Parâmetro que indica quando o calendário para seleção da
			// data de vencimento da fatura avulsa deve ser apresentado
			// 1 - Conforme cadastro do emitente (transportador)
			// 2 - Nunca apresentar
			// 3 - Sempre apresentar
			cCalVenFat := SuperGetMV("MV_GFECVFA",.T.,'1')

			If cCalVenFat == '3' .Or.;
			  (cCalVenFat == '1' .And. Posicione("GU3", 1, xFilial("GU3") + GW3->GW3_EMISDF, "GU3_CALCVC") == '2')

				DEFINE DIALOG oDlg TITLE "Selecione a Data de Vencimento" FROM 180,180 TO 350,460 PIXEL
				oMsCalend := MsCalend():New(01,01,oDlg,.F.)
				oMsCalend:dDiaAtu := dDtVenc
				oMsCalend:bChange := {|| dDtVenc := oMsCalend:dDiaAtu}
				oTButton1 := TButton():New( 070, 30, "Ok" ,oDlg,{||oDlg:End()}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. ) // "Ok"
				lOK := .T.
				ACTIVATE DIALOG oDlg CENTERED

			EndIf

		EndIf

	EndIf

	If Empty(dDtVenc)
		dDtVenc := GW3->GW3_DTENT
	EndIf	

	aValues := {;
	{{"GW6_FILIAL", xFilial("GW6") },;
	{"GW6_EMIFAT" , GW3->GW3_EMISDF},;
	{"GW6_NRFAT"  , GW3->GW3_NRDF  },;
	{"GW6_SERFAT" , GW3->GW3_SERDF },;
	{"GW6_DTEMIS" , GW3->GW3_DTEMIS},;
	{"GW6_DTCRIA" , GW3->GW3_DTENT },;
	{"GW6_DTVENC" , dDtVenc        },;
	{"GW6_VLFATU" , GW3->GW3_VLDF  },;
	{"GW6_ORIGEM" , "3"},;
	{"GW6_SITAPR" , "1"},;
	{"GW6_SITFIN" , "1"}};
	}

	If GFEINSFAT(aValues) //Insere fatura através do model

		//Relaciona o Documento de Frete à pré-fatura.
		RecLock("GW3", .F.)
		GW3->GW3_FILFAT := xFilial("GW6")
		GW3->GW3_EMIFAT := GW3->GW3_EMISDF
		GW3->GW3_SERFAT := GW3->GW3_SERDF
		GW3->GW3_NRFAT  := GW3->GW3_NRDF
		GW3->GW3_DTEMFA := GW3->GW3_DTEMIS
		MSUnlock("GW3")

		dbSelectArea("GW6")
		GW6->( dbSetOrder(1) )
		If GW6->( dbSeek(xFilial("GW6") + GW3->GW3_EMISDF + GW3->GW3_SERDF + GW3->GW3_NRDF + DToS(GW3->GW3_DTEMFA)) )

			//Soma valor dos impostos
			If Posicione("GVT", 1, xFilial('GVT') + GW3->GW3_CDESP, "GVT_TPIMP") == '1'
				RecLock("GW6", .F.)
				GW6->GW6_VLICMS := GFETratDec((GW3->GW3_VLIMP),0,.T.)
				GW6->GW6_VLICRE := GW3->GW3_IMPRET
				MsUnLock("GW6")
			Else
				RecLock("GW6", .F.)
				GW6->GW6_VLISS := GFETratDec((GW3->GW3_VLIMP),0,.T.)
				GW6->GW6_VLISRE := GW3->GW3_IMPRET
				MsUnLock("GW6")
			EndIf

			//Relaciona as Pré-faturas

			If lExistCamp //Utiliza novo indice para buscar pré-faturas 
				cQuery := " SELECT DISTINCT GWJ.R_E_C_N_O_ RECNOGWJ"
				cQuery += "   FROM "+RetSqlName('GWF')+" GWF"
				cQuery += "  INNER JOIN "+RetSqlName('GWJ')+" GWJ"
				cQuery += "     ON GWJ.GWJ_FILIAL = GWF.GWF_FILIAL" 
				cQuery += "    AND GWJ.GWJ_NRPF   = GWF.GWF_NRPREF" 
				cQuery += "    AND GWJ.GWJ_SIT    = '3'
				cQuery += "    AND GWJ.GWJ_SITFIN = '4'
				cQuery += "    AND GWJ.GWJ_CDTRP  = '"+GW6->GW6_EMIFAT+"'"
				cQuery += "    AND GWJ.GWJ_FILFAT = '"+Space(TamSx3("GWJ_FILFAT")[1])+"'"
				cQuery += "    AND GWJ.GWJ_EMIFAT = '"+Space(TamSx3("GWJ_EMIFAT")[1])+"'"
				cQuery += "    AND GWJ.GWJ_SERFAT = '"+Space(TamSx3("GWJ_SERFAT")[1])+"'"
				cQuery += "    AND GWJ.GWJ_NRFAT  = '"+Space(TamSx3("GWJ_NRFAT")[1])+"'"
				cQuery += "    AND GWJ.GWJ_DTEMFA = '"+Space(TamSx3("GWJ_DTEMFA")[1])+"'"
				cQuery += "    AND GWJ.D_E_L_E_T_ = ' '"
				cQuery += "  WHERE GWF.GWF_FILIAL = '"+GW3->GW3_FILIAL+"'" 
				cQuery += "    AND GWF.GWF_CDESP  = '"+GW3->GW3_CDESP+"'" 
				cQuery += "    AND GWF.GWF_EMISDF = '"+GW3->GW3_EMISDF+"'" 
				cQuery += "    AND GWF.GWF_SERDF  = '"+GW3->GW3_SERDF+"'" 
				cQuery += "    AND GWF.GWF_NRDF   = '"+GW3->GW3_NRDF+"'"    
				cQuery += "    AND GWF.GWF_DTEMDF = '"+DToS(GW3->GW3_DTEMIS)+"'" 
				cQuery += "    AND GWF.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasQry := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
				
				While (cAliasQry)->(!EoF())
					GWJ->(dbGoTo((cAliasQry)->RECNOGWJ))
					RecLock("GWJ", .F.)
					GWJ->GWJ_FILFAT := xFilial("GW6")
					GWJ->GWJ_EMIFAT := GW3->GW3_EMISDF
					GWJ->GWJ_SERFAT := GW3->GW3_SERDF
					GWJ->GWJ_NRFAT  := GW3->GW3_NRDF
					GWJ->GWJ_DTEMFA := GW3->GW3_DTEMIS
					MsUnLock("GWJ")					
					(cAliasQry)->(dbSkip())
				EndDo
			Else
			dbSelectArea("GW4")
			GW4->( dbSetOrder(1) )
			GW4->( dbSeek(xFilial('GW4') + GW3->GW3_EMISDF + GW3->GW3_CDESP + GW3->GW3_SERDF + GW3->GW3_NRDF + DToS(GW3->GW3_DTEMIS)) )
			While !GW4->( Eof() ) .And. GW4->GW4_FILIAL == xFilial('GW4') .And. GW4->GW4_CDESP == GW3->GW3_CDESP .And. ;
			GW4->GW4_EMISDF == GW3->GW3_EMISDF .And. GW4->GW4_SERDF == GW3->GW3_SERDF .And. GW4->GW4_NRDF == GW3->GW3_NRDF .And.;
			DtoS(GW4->GW4_DTEMIS) == DToS(GW3->GW3_DTEMIS)

				dbSelectArea("GWH")
				GWH->( dbSetOrder(2) )
				GWH->( dbSeek(xFilial('GWH') + GW4->GW4_TPDC + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC) )
				While !GWH->( Eof() ) .And. GWH->GWH_FILIAL == xFilial('GWH') .And. GWH->GWH_CDTPDC == GW4->GW4_TPDC .And. ;
				GWH->GWH_EMISDC == GW4->GW4_EMISDC .And. GWH->GWH_SERDC == GW4->GW4_SERDC .And. GWH->GWH_NRDC == GW4->GW4_NRDC

					dbSelectArea("GWF")
					GWF->( dbSetOrder(1) )
					If GWF->( dbSeek(xFilial('GWF') + GWH->GWH_NRCALC) ) .And. GWF->GWF_TPCALC == GW3->GW3_TPDF

						dbSelectArea("GWJ")
						GWJ->( dbSetOrder(1) )
						If GWJ->( dbSeek(GWF->GWF_FILPRE + GWF->GWF_NRPREF) ) .And. GWJ->GWJ_SIT == "3" .And. ;
						(GWJ->GWJ_CDTRP  == GW6->GW6_EMIFAT) .And.;
						Empty(GWJ->GWJ_FILFAT + GWJ->GWJ_EMIFAT + GWJ->GWJ_SERFAT + GWJ->GWJ_NRFAT + DToS(GWJ->GWJ_DTEMFA)) .And.;
						GWJ->GWJ_SITFIN == "4"

							RecLock("GWJ", .F.)
							GWJ->GWJ_FILFAT := xFilial("GW6")
							GWJ->GWJ_EMIFAT := GW3->GW3_EMISDF
							GWJ->GWJ_SERFAT := GW3->GW3_SERDF
							GWJ->GWJ_NRFAT  := GW3->GW3_NRDF
							GWJ->GWJ_DTEMFA := GW3->GW3_DTEMIS
							MsUnLock("GWJ")

							Exit

						EndIf

					EndIf

					dbSelectArea("GWH")
					GWH->( dbSkip() )
				EndDo

				dbSelectArea("GW4")
				GW4->( dbSkip() )
			EndDo
		EndIf

			If lInterface
				MsgInfo("Fatura gerada com sucesso.") //"Fatura gerada com sucesso."
			EndIf

			GFEA070CO() //Conferência da Fatura

		EndIf

	EndIf

	RestArea(aAreaGW3)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE065CFOP
Função que retorna o CFOP de acordo com a UF do emitente x destinatario
Uso Restrito do Dicionario.

@author Cristiane Horr
@since 28/06/12
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE065CFOP()
	Local cCidRem
	Local cCidDes
	Local cCFOP
	Local cCFOPAtu := M->GW3_CFOP
	Local cCFOFR1 := SuperGetMV("MV_CFOFR1",.T.,"")
	Local cCFOFR2 := SuperGetMV("MV_CFOFR2",.T.,"")

	If Empty(M->GW3_CDREM) .OR. Empty(M->GW3_CDDEST)
		Return cCFOPAtu
	EndIf

	cCidRem := Posicione("GU3",1,XFILIAL("GU3")+M->GW3_CDREM,"GU3_NRCID")
	cCidDes := Posicione("GU3",1,XFILIAL("GU3")+M->GW3_CDDEST,"GU3_NRCID")

	If Posicione("GU7",1, xfilial("GU7")+cCidRem, "GU7_CDUF") == Posicione("GU7",1, xfilial("GU7")+cCidDes, "GU7_CDUF")
		cCFOP := cCFOFR1
	Else
		cCFOP := cCFOFR2
	EndIf

	If !Empty(M->GW3_CFOP) .And. M->GW3_CFOP != cCFOFR1 .And. M->GW3_CFOP != cCFOFR2
		Return cCFOPAtu
	EndIf

Return cCFOP

/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Função para retornar o valor da Base de Imposto de acordo  ³
//³com os campos de Valor do Documento e a parametrização     ³
//³do pedágio                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/

Function GFEA065BAS()

	Local nBaseImp := M->GW3_VLDF

	If nBaseImp != 0 .And. M->GW3_PEDAG != 0 .And. Posicione("GVT", 1, xFilial('GVT') + M->GW3_CDESP, "GVT_TPIMP") != '2'

		If M->GW3_PDGFRT == "1" .And. M->GW3_ICMPDG == "2"

			nBaseImp -= FwFldGet("GW3_PEDAG")

		ElseIf FwFldGet("GW3_PDGFRT") == "2" .And. FwFldGet("GW3_ICMPDG") == "1"

			nBaseImp += FwFldGet("GW3_PEDAG")
		EndIf
	EndIf

Return nBaseImp

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE065VCTE
Função que valida a chave do Ct-e

@retorno Array duas posições
[1] Sucesso true/false
[2] Mensagem de erro

@author Lidiomar Fernando dos Santos Machado
@since 11/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFE065VCTE(cChvCte, cEmissor, cSerie, cNumero, dDataEmis)

	Local cUF     :=   Substr(cChvCte,1,2)  //Código da UF do emitente do Documento Fiscal
	Local cAAMM   :=   Substr(cChvCte,3,4)  //Ano e Mês de emissão do CT-e
	Local cCNPJ 	:=  Substr(cChvCte,7,14)  //CNPJ do emitente
	Local cMod 	:=  Substr(cChvCte,21,2)  //Modelo do Documento Fiscal
	Local cSerieChave  :=  Substr(cChvCte,23,3)  //Série do Documento Fiscal
	Local cNct 	:=  Substr(cChvCte,26,9)  //Número do Documento Fiscal
	Local cTpEmis :=  Substr(cChvCte,35,1)  //Forma de emissão do CT-e
	Local cCdEsp  := FwFldGet("GW3_CDESP" )
	Local cNrCid
	Local cUfBrw
	Local cAAMMBrw
	Local cCNPJBrw
	Local cTpEmisStr
	Local aRet := Array(2)
	aRet[1] := .F.
	aRet[2] := ""

	/*Verifica tipo de imposto da especie do documento*/
	dbSelectArea("GVT")
	dbSetOrder(1)
	If dbSeek(xFilial("GVT")+cCdEsp)
		If GVT->(FieldPos("GVT_CHVCTE")) > 0 .And. GVT->GVT_CHVCTE == "3"
			aRet[1] := .T.
			Return(aRet)
		EndIf
		If GVT->GVT_TPIMP == "1"
			If Len(cChvCte) != 44
				aRet[2] := "Número de caracteres informado no campo Chave Ct-e inválido."
				Return (aRet)
			EndIf

			cNrCid := Posicione("GU3",1,xFilial("GU3")+cEmissor,"GU3_NRCID")
			cUfBrw := Posicione("GU7",1,xFilial("GU7")+cNrCid,"GU7_CDUF")

			cAAMMBrw := Substr(strtran(DtoS(dDataEmis),"/"),3,2) + Substr(strtran(DtoS(dDataEmis),"/"),5,2)

			cCNPJBrw := AllTrim(Posicione("GU3",1,xFilial("GU3")+cEmissor,"GU3_IDFED"))

			// Valida se a UF do conhecimento é a mesma da chave
			If (GFE065RUF(cUF, 2) == "0") .Or. (GFE065RUF(cUF, 2) != "0" .And. GFE065RUF(cUF, 2) != cUfBrw)
				aRet[2] := "UF da chave difere da chave do documento de frete."
				Return (aRet)
			EndIf

			// Validação do Ano e o mês
			If cAAMM != cAAMMBrw
				aRet[2] := "Ano e mês da chave difere do documento de frete."
				Return (aRet)
			EndIf

			// Validação do CNPJ
			If cCNPJ != cCNPJBrw
				aRet[2] := "CNPJ da chave difere do documento de frete."
				Return (aRet)
			EndIf

			If cMod != "57" //Utilizar o código 57 para identificação do CT-e, emitido em substituição aos modelos de conhecimentos em papel.
				aRet[2] := "Modalidade de transporte inválido."
				Return (aRet)
			EndIf

			// Validação da série
			If (Empty(cSerie) .And. cSerieChave != "000") .Or. ( !Empty(cSerie) .And. PADL(AllTrim(cSerie), 3, "0") != cSerieChave)
				aRet[2] := "Série da chave difere do documento de frete."
				Return (aRet)
			EndIf

			// Validação do número do conhecimento

			If Val(cNct) != Val(cNumero)
				aRet[2] := "Número do conhecimento da chave difere do documento de frete."
				Return (aRet)
			EndIf


			If !cTpEmis $ "1;4;5;7;8" //1 - Normal; 4 - EPEC pela SVC, 5 - Contingência FSDA;
				cTpEmisStr := "Código inválido."

				aRet[2] := "Tipo emissão inválida. [" + cTpEmis + "] " + cTpEmisStr

				Return (aRet)
			EndIf

			If !GFE065VLDV(cChvCte)
				aRet[2] := "Digito verificador inválido."
				Return (aRet)
			EndIf

			dbSelectArea("GW3")
			GW3->( dbSetOrder(1) )
			If dbSeek(xFilial("GW3") + cCdEsp + cEmissor + cSerie + cNumero)
				GW3->( dbSetOrder(14) )
				If dbSeek(cChvCte) .and. (!IsInCallStack("GFEA65ALT") .And. !IsInCallStack("GFEA065C") )
					aRet[2] := "Já existe uma chave ct-e igual cadastrada."
					Return (aRet)
				Endif
			Endif
			aRet[1] := .T.
		EndIf
	EndIf

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE065RUF
Função que retorna o código da UF de acordo com a
codificação da UF definida pelo IBGE

@author Lidiomar Fernando dos Santos Machado
@since 11/02/2013
@version 1.0
/*/
/*
Tipo 1: recebe cUF como Sigla  e retorna código
Tipo 2: recebe cUF como código e retorna Sigla
*/
//-------------------------------------------------------------------

Function GFE065RUF(cUF, nTipo)

	Local aUf := {{"RO","11"},;
	{"AC","12"},;
	{"AM","13"},;
	{"RR","14"},;
	{"PA","15"},;
	{"AP","16"},;
	{"TO","17"},;
	{"MA","21"},;
	{"PI","22"},;
	{"CE","23"},;
	{"RN","24"},;
	{"PB","25"},;
	{"PE","26"},;
	{"AL","27"},;
	{"SE","28"},;
	{"BA","29"},;
	{"MG","31"},;
	{"ES","32"},;
	{"RJ","33"},;
	{"SP","35"},;
	{"PR","41"},;
	{"SC","42"},;
	{"RS","43"},;
	{"MS","50"},;
	{"MT","51"},;
	{"GO","52"},;
	{"DF","53"}}

	Local bSeek
	Local cUfArray
	Local cPosArray

	bSeek := {|cUfArray|,cUfArray[nTipo] == cUF}

	cPosArray := aScan(aUf,bSeek)

	If cPosArray != 0
		If nTipo == 1
			Return aUf[cPosArray][2]
		Else
			Return aUf[cPosArray][1]
		EndIf
	EndIf

Return "0"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE065VLDV
Função que valida o digito verificador
da chave de acesso do CT-e

@author Lidiomar Fernando dos Santos Machado
@since 11/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE065VLDV(cChvAcesso)
	Local cDigChave := Substr(cChvAcesso,44,1)
	Local cDigCalc	:= GFEA065DVC(cChvAcesso)

Return cDigChave == cDigCalc

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA065DVC
Função que calcula o digito verificador
da chave de acesso do CT-e

@author Siegklenes.Beulke
@since 06/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA065DVC(cChvAcesso)

	Local cDigCalc
	Local aChvAcesso := {}
	Local nResto := 0
	Local nSomaChvAc := 0
	Local nI
	Local nCont := 2

	For	nI := 1 To 43
		AADD(aChvAcesso,AllTrim(substr(cChvAcesso,nI,1)))
	Next nI

	For	nI := 43 To 1 STEP -1
		nSomaChvAc := nSomaChvAc + Val(aChvAcesso[nI]) * nCont
		If nCont == 9
			nCont := 2
		Else
			nCont++
		EndIf
	Next nI

	nResto := nSomaChvAc % 11

	If nResto == 0 .OR. nResto == 1
		cDigCalc := "0"
	Else
		cDigCalc  := ALLTRIM(STR(11 - (nResto)))
	Endif

Return cDigCalc

/*-------------------------------------------------------------------
{Protheus.doc} IsNumeric
Verifica se uma string contem somente numeros

@author Lucas Manolli de Oliveira Cristo
@since 20/06/2014
@version 1.0
-------------------------------------------------------------------*/
Function IsNumeric( cSerire )

	Local nPos
	Local nLen


	cSerire	:=	AllTrim( cSerire )
	nLen		:=	Len( cSerire )

	For nPos := 1 to nLen
		If !IsDigit( Substr( cSerire, nPos, 1 ) )
			Return .F.
		EndIf
	Next

Return .T.

/*-------------------------------------------------------------------
{Protheus.doc} GFE065PCTE
Função de sugestão de preenchimento do campo CT-e

@author Lidiomar Fernando dos Santos Machado
@since 11/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE065PCTE()
	Local cNrCid
	Local cUf
	Local cCdUf
	Local cAAMM
	Local cCNPJ
	Local cCteParte //Parte do Código
	Local cCdEsp	:= FwFldGet("GW3_CDESP" )
	Local lCmpCte	:= .F.
	//dados para fazer integridade da serie quando o emissor estiver parametrizado para gerar a chave ct-e
	Local cSerie	:= FwFldGet("GW3_SERDF")
	Local cEmissor	:= FwFldGet("GW3_EMISDF")

	/*Verifica tipo de imposto da especie do documento*/

	DbSelectArea("GVT")
	dbSetOrder(1)
	lCmpCte := GVT->(FieldPos("GVT_CHVCTE")) > 0
	If dbSeek(xFilial("GVT")+cCdEsp)
		If GU3->(DbSeek(xFilial("GU3")+cEmissor))
			If (GU3->GU3_CTE == "1") .And. !(IsNumeric(cSerie)) .And. (GVT->GVT_TPIMP != "2")
				If !lCmpCte .Or. (lCmpCte .And. GVT->GVT_CHVCTE != "3") //Se a espécie do documento de frete estiver configurada para não informar a Chave do CT-e, não deve forçar a digitação da mesma.
					MsgInfo("Transportador cadastrado para gerar chave ct-e, série do documento tem que ser númerica.")
					Return .F.
				EndIf
			EndIf
		EndIf
		If GVT->GVT_TPIMP == "1"
			If  lCmpCte .And. GVT->GVT_CHVCTE == "3"
				Return cCteParte
			EndIf
			If Empty(M->GW3_EMISDF) .Or. Empty(M->GW3_DTEMIS) .Or. Empty(M->GW3_NRDF) .Or. !Empty(M->GW3_CTE) ;
			.Or. Posicione("GU3", 1, xFilial("GU3")+ M->GW3_EMISDF, "GU3_CTE") == "2"
				Return M->GW3_CTE
			EndIf

			cNrCid := Posicione("GU3" ,1, xFilial("GU3")+ M->GW3_EMISDF,"GU3_NRCID")
			cUf    := Posicione("GU7",1,xFilial("GU7")+cNrCid,"GU7_CDUF") //Uf no formato sigla
			cCdUf := GFE065RUF(cUF, 1) // UF no formato código


			cAAMM := Substr(strtran(DtoS(M->GW3_DTEMIS),"/"),3,2)  + Substr(strtran(DtoS(M->GW3_DTEMIS),"/"),5,2)
			cCNPJ  := Padr(Posicione("GU3",1,xFilial("GU3")+M->GW3_EMISDF,"GU3_IDFED"),14)
			cMod := "57" //Utilizar o código 57 para identificação do CT-e, emitido em substituição aos modelos de conhecimentos em papel.
			cSerie := PadL(AllTrim(Substr(M->GW3_SERDF,1,3)),3,"0")
			cNct := PadL(AllTrim(Substr(M->GW3_NRDF,1,9)),9,"0")
			cTpEmis := "1" //1 - Normal; 5 - Contingência FSDA; 7 - Autorização pela SVC-RS; 8 - Autorização pela SVC-SP

			cCteParte := Padr(cCdUf+cAAMM+cCNPJ+cMod+cSerie+cNct+cTpEmis,TamSx3("GW3_CTE")[1])

		Else
			cCteParte := " "
		EndIf
	EndIf

Return cCteParte

//-------------------------------------------------------
Function GFE065CAMP()
	dbSelectArea("GVT")
	dbSetOrder(1)
	If dbSeek(xFilial("GVT")+ M->GW3_CDESP)
		//Se na espécie está parametrizado para não informar
		If (GVT->(FieldPos("GVT_CHVCTE")) > 0 .And. GVT->GVT_CHVCTE == "3") .or. ( Posicione("GU3", 1, xFilial("GU3")+M->GW3_EMISDF, "GU3_CTE")) == "2"
			Return .F.
		EndIf
		If M->GW3_ORIGEM == "2"
			// Se não for icms, deixa desabilitado
			If (GVT->GVT_TPIMP != "1")
				Return .F.
			EndIf
		EndIf
	EndIf
Return .T.
//-----------------------------------------------------
/*/ Integração de Documentos de Frete como Documento de Entrada
@author Felipe Machado de Oliveira
@version P11
@since 30/05/2013
*/
//------------------------------------------------------

Function GFEA065IPG(nInt, cSituacao, oModel, aRet)

	Local cMsg     := ""
	Local lIntGFE  := SuperGetMv("MV_INTGFE" ,.F.,.F.)
	Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")
	Local cERPGFE  := SuperGetMv("MV_ERPGFE" ,.F.,"2")

	If lIntGFE == .T. .And. cIntGFE2 $ "1S" .And. cERPGFE == "2"
		Do Case

			Case cSituacao == "2"
			If !AtuDocFret(nInt,oModel,@cMsg) //Atualização Doc. Frete Fiscal/Recebimento
				aRet := {.F.,"2",cMsg}
			Else
				aRet := {.T.,"2",""}
			EndIf

			Case cSituacao == "5"
			If !DesAtuDocFret(nInt,oModel,@cMsg) //Desatualização Doc. Frete Fiscal/Recebimento
				aRet := {.F.,"5",cMsg}
			Else
				aRet := {.T.,"5",""}
			EndIf

			Otherwise

			Return

		EndCase

	EndIf

Return

//-----------------------------------------------------
/*/	Atualização do documento de frete no Protheus
@author Felipe Machado de Oliveira
@param nInt = "1"(Integração de Documentos de Frete como Documento de Entrada)
= "2"(Integração de Documentos de Frete como Nota de Conhecimento)
oModel
cMsg
@version P11
@since 30/05/2013
*/
//------------------------------------------------------

Static Function AtuDocFret(nInt, oModel, cMsg, nOpc)

	Local aDocFrete := {}
	Local aItensDoc := {}
	Local aNotasFis := {}
	Local lErro := .F.
	Local aForLoj := GFEA055GFL(GW3->GW3_EMISDF)
	Local aCliLoj := GFEA055GFL(GW3->GW3_CDDEST)
	Local cF1_DOC := GW3->GW3_NRDF
	Local cOper := ""
	Local cTes := ""
	Local aErro := {}
	Local nX := 0
	Local cCpdGFE	:= ""
	Local cSigfe	:= SuperGetMv("MV_SIGFE",,"2")
	Local cFilAtu
	Local aCustFis 	:= {}
	Local aCustRec 	:= {}
	Local cTpCte 	:= ""
	Local cOpcInteg := ""
	Local lCpoTES 	:= GFEA065INP()
	Local nTamSer   := Len(AllTrim(GW3->GW3_SERDF))
	Local nTamE2Ser := TamSx3("F1_SERIE")[1]

	Default cMsg 	:= ""

	Private lMsHelpAuto := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto := .F.
	Private aHeader := {}
	Private cOperPE := ""
	Private ctpNfMat	   := ""

	If Empty(aForLoj[1])
		cMsg := "Fornecedor não cadastrado no Protheus."
		lErro := .T.
	EndIf

	cOpcInteg := oModel:getValue("GFEA065_GW3","GW3_ACINT") //GW3->GW3_ACINT

	If SuperGetMV("MV_ERPGFE",.F.,'2') == '2' .And. nTamSer > nTamE2Ser
		cMsg := "Incompatibilidade entre quantidade de dígitos da série do Doc. Frete ("+AllTrim(Str(nTamSer))+") e tamanho do campo Série ("+AllTrim(Str(nTamE2Ser))+") no Protheus." + CRLF
		cMsg += "Sugestão: Ajuste o tamanho do campo Série (F1_SERIE) ou altere o Doc. Frete para uma numeração aceitável no Protheus."
		lErro := .T.
	EndIf
	
	If !lErro
		If Empty(aForLoj[2])
			aForLoj[2] := "01"
		EndIf

		cF1_DOC := SubStr(cF1_DOC,1,TamSx3("F1_DOC")[1])

		//		BEGIN TRANSACTION
		If nInt == "2" .And. (Empty(cOpcInteg) .Or. cOpcInteg $ "2;4") //Recebimento/Pré-CT

			//Notas Fiscais do Conhecimento de Frete
			GetNotasFis(@aNotasFis,oModel,aForLoj,cF1_DOC)
			
			//Parametros para geração do Conhecimento no MATA116
			ParamMt116( 2,@aDocFrete,aForLoj,cF1_DOC )

			If (cOpcInteg $ "2") .And. !Empty(GW3->GW3_CTE) 
                If GW3->GW3_TPCTE == "0" 
                    cTpCte = "N" 
                ElseIF GW3->GW3_TPCTE == "1" 
                    cTpCte = "C" 
                ElseIF GW3->GW3_TPCTE == "2" 
                    cTpCte = "A" 
                ElseIF GW3->GW3_TPCTE == "3" 
                    cTpCte = "S" 
                EndIf 
                
                aAdd(aDocFrete,{"F1_TPCTE" ,cTpCte ,nil}) //Tipo CTE 
            EndIf

			//Geração do Conhecimento no MATA116
			If !Empty(aNotasFis)

				/*Ponto de Entrada Nestle - TQASX7 */
				If  ExistBlock("GFEA0654")
					aCustRec := ExecBlock("GFEA0654",.F.,.F., {aDocFrete, aNotasFis, cOperPE})
					aDocFrete := aCustRec[1][1]
					aNotasFis := aCustRec[1][2]
				EndIf
				If cOpcInteg != "4"
					MSExecAuto( { |x,y| MATA116(x,y) }, aDocFrete, aNotasFis )
				Else
					MSExecAuto( { |x,y| MATA116(x,y,,.T.) }, aDocFrete, aNotasFis )
				EndIf
			Else
				lErro := .T.
				cMsg := "Notas Fiscais não selecionadas."
			EndIf
		Else
			//Cabeçalho do Documento de Entrada
			Aadd(aDocFrete, {"F1_DOC"     , cF1_DOC                     , Nil } )
			Aadd(aDocFrete, {"F1_SERIE"   , PadR(GW3->GW3_SERDF, TamSX3("F1_SERIE")[1])             , Nil } )
			Aadd(aDocFrete, {"F1_FORNECE" , aForLoj[1]                  , Nil } )
			Aadd(aDocFrete, {"F1_LOJA"    , aForLoj[2]                  , Nil } )
			Aadd(aDocFrete, {"F1_EMISSAO" , GW3->GW3_DTEMIS             , Nil } )

			//Ponto de entrada da CROWN EMBALAGENS
			If  ExistBlock("GFEA0653")
				cCpdGFE :=  ExecBlock("GFEA0653",.F.,.F.,{3}) // Ponto de entrada para alterar a cond. de pagamento
			EndIf

			If Empty(cCpdGFE)
				If lCpoTES
					cCpdGFE := GW3->GW3_CPDGFE
				else
					cCpdGFE := SuperGetMv("MV_CPDGFE",,"1")
				Endif
			EndIf
			//Fim do Ponto de entrada da CROWN EMBALAGENS

			Aadd(aDocFrete, {"F1_COND"    , cCpdGFE                     , Nil } )
			Aadd(aDocFrete, {"F1_EST"     , Posicione("GU7",1,XFILIAL("GU7")+Posicione("GU3",1,xFilial("GU3")+GW3->GW3_EMISDF,"GU3_NRCID") ,"GU7_CDUF") } )
			Aadd(aDocFrete, {"F1_RECBMTO" , GW3->GW3_DTFIS              , Nil } )
			Aadd(aDocFrete, {"F1_CHVNFE"  , GW3->GW3_CTE                , Nil } )

			if cOpcInteg == "4" // Pré Ct-e
				Aadd(aDocFrete, {"F1_TIPO"    , "C"                     , Nil } )
			Else // Fiscal ou Pré Nota
				Aadd(aDocFrete, {"F1_TIPO"    , "N"                           , Nil } )
			Endif
			Aadd(aDocFrete, {"F1_FORMUL"  , "N"                         , Nil } )
			Aadd(aDocFrete, {"F1_ESPECIE" , GW3->GW3_CDESP              , Nil } )
			Aadd(aDocFrete, {"F1_ORIGEM"  , "GFEA065"                   , Nil } )
			Aadd(aDocFrete, {"F1_VALPEDG" , GW3->GW3_PEDAG              , Nil } )
			
			If !(cOpcInteg $ "3") .And. !Empty(GW3->GW3_CTE) 
				If GW3->GW3_TPCTE == "0"
					cTpCte = "N"
				ElseIF GW3->GW3_TPCTE == "1"
					cTpCte = "C"
				ElseIF GW3->GW3_TPCTE == "2"
					cTpCte = "A"
				ElseIF GW3->GW3_TPCTE == "3"
					cTpCte = "S"
				EndIf
				aAdd(aDocFrete,{"F1_TPCTE" ,cTpCte ,nil}) //Tipo CTE
			EndIf
		  	AAdd(aDocFrete, {"F1_TPFRETE" , "C"							 , Nil } ) //Tipo Frete integração realizada pelo MATA103/MATA140, enviar a informação como CIF

			AAdd(aDocFrete, {"F1_CLIDEST" , PADR(aCliLoj[1], TamSX3("F1_CLIDEST") [1])				 , Nil } )
			AAdd(aDocFrete, {"F1_LOJDEST" , PADR(aCliLoj[2], TamSX3("F1_LOJDEST") [1])				 , Nil } )

			//Itens do Documento de Entrada
			GetItensDoc(@aItensDoc,aForLoj,cF1_DOC,3, cOpcInteg)

			//Utilizado para que não seja atribuida a filial do usuário logado
			// dentro do módulo de compras
			cFilAtu := cFilAnt
			cFilAnt := GW3->GW3_FILIAL

			/*Ponto de Entrada Nestle - TQASX7 */
			If  ExistBlock("GFEA0655")
				aCustFis := ExecBlock("GFEA0655",.F.,.F.,{aDocFrete, aItensDoc, cOperPE})
				aDocFrete := aCustFis[1][1]
				aItensDoc := aCustFis[1][2]
			EndIf

			If cOpcInteg $ "3"
				//Se for Pré Nota executar o MATA140
				MSExecAuto( { |x,y,z| MATA140(x,y,z) }, aDocFrete,aItensDoc,3 )
			Else
				//Inclusão do Documento de Entrada no MATA103
				MSExecAuto( { |x,y,z| MATA103(x,y,z) }, aDocFrete,aItensDoc,3 )
			EndIf
			cFilAnt := cFilAtu

		EndIf

		If lMsErroAuto
			aErro := GetAutoGrLog()
			cMsg := ""

			For nX := 1 To Len(aErro)
				cMsg += aErro[nX] + CRLF
			Next nX

			lErro := .T.
			//				DisarmTransaction()
		EndIf
		//		END TRANSACTION
	EndIf

	If nInt == "1"
		cTipInt := "Fiscal"
	Else
		cTipInt := "Recebimento"
	EndIf

	If IsInCallStack("GFEA065")
		If lErro
			MsgInfo("Documento de Frete não enviada para atualização. Verificar motivo no campo 'Mot Rej "+SubStr(cTipInt,1,3)+"'.")
		Else
			MsgInfo("Documento de Frete atualizado no "+cTipInt+".")
		EndIf
	EndIf

Return !lErro

//-----------------------------------------------------
/*/	Desatualização do documento de frete no Protheus
@author Felipe Machado de Oliveira
@param nInt = "1"(Integração de Documentos de Frete como Documento de Entrada)
= "2"(Integração de Documentos de Frete como Nota de Conhecimento)
oModel
cMsg
@version P11
@since 30/05/2013
*/
//------------------------------------------------------

Static Function DesAtuDocFret(nInt, oModel, cMsg)

	Local aDocFrete := {}
	Local aItensDoc := {}
	Local aNotasFis := {}
	Local lErro     := .F.
	Local lErroDc   := .F.
	Local aForLoj   := GFEA055GFL(GW3->GW3_EMISDF)
	Local cF1_DOC   := SubStr(GW3->GW3_NRDF,1,TamSx3("F1_DOC")[1])
	Local cTipInt   := ""
	Local aErro := {}
	Local nX := 0
	Local cCpdGFE := ""
	Local cOpcInteg := ""
	Local lCpoTES := GFEA065INP()
	Local aAreaSF1
	Local cTipo := ""

	Default cMsg    := ""

	Private lMsHelpAuto := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto    := .F.
	Private aHeader        := {}
	Private ctpNfMat	   := ""

	If Empty(aForLoj[1])
		cMsg := "Fornecedor não cadastrado no Protheus."
		lErro := .T.
	EndIf

	If !lErro

		If Empty(aForLoj[2])
			aForLoj[2] := "01"
		EndIf

		aAreaSF1 := SF1->(GetArea())
		dbSelectArea("SF1")
		SF1->(dbSetOrder(1))//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		If SF1->(dbSeek(xFilial("SF1") + cF1_DOC + PadR(GW3->GW3_SERDF, TamSX3("F1_SERIE")[1]) + aForLoj[1] + aForLoj[2]))
			If GW3->(FieldPos("GW3_ACINT")) > 0 .And. !Empty(GW3->GW3_ACINT)
				cOpcInteg := GW3->GW3_ACINT
				If cOpcInteg $ '3'
					If !Empty(SF1->F1_STATUS)
						cOpcInteg := '1' //Documento já classificado, enviar pelo MATA103
						cTipo := SF1->F1_TIPO
					EndIf
				EndIf
			EndIf
		Else
			//Documento não localizado para exclusão
			lErro := .T.
			lErroDc := .T.
			cMsg := "O documento de Frete não foi localizado no ERP para desatualização."
		EndIf
		RestArea(aAreaSF1)
		aSize(aAreaSF1,0)
	EndIf

	If !lErro

		//		BEGIN TRANSACTION

		If nInt == "2" .And. (Empty(cOpcInteg) .Or. cOpcInteg $ "2;4") //Recebimento/Pré-ct
			
			//Notas Fiscais do Conhecimento de Frete
			GetNotasFis(@aNotasFis,oModel,aForLoj,cF1_DOC)
			
			//Parametros para exclusão do Conhecimento no MATA116
			ParamMt116 ( 1,@aDocFrete,aForLoj,cF1_DOC )

			//Exclusão do Conhecimento no MATA116
			If !Empty(aNotasFis)
				If cOpcInteg != "4"
					MSExecAuto( { |x,y| MATA116(x,y) }, aDocFrete,aNotasFis )
				Else
					MSExecAuto( { |x,y| MATA116(x,y,,.T.) }, aDocFrete,aNotasFis )
				EndIf
			Else
				lErro := .T.
				cMsg := "Notas Fiscais não selecionadas."
			EndIf
		Else //Fiscal
			//Cabeçalho do Documento de Entrada
			Aadd(aDocFrete, {"F1_DOC"     , cF1_DOC                  , Nil } )
			Aadd(aDocFrete, {"F1_SERIE"  , PadR(GW3->GW3_SERDF, TamSX3("F1_SERIE")[1]), Nil } )
			Aadd(aDocFrete, {"F1_FORNECE" , aForLoj[1]               , Nil } )
			Aadd(aDocFrete, {"F1_LOJA"    , aForLoj[2]               , Nil } )
			Aadd(aDocFrete, {"F1_EMISSAO" , GW3->GW3_DTEMIS          , Nil } )

			//Ponto de entrada CROWN EMBALAGENS
			If  ExistBlock("GFEA0653")
				cCpdGFE :=  ExecBlock("GFEA0653",.F.,.F.,{5}) // Ponto de entrada para alterar a cond. de pagamento
			EndIf

			If Empty(cCpdGFE)
				If lCpoTES
					cCpdGFE := GW3->GW3_CPDGFE
				else
					cCpdGFE := SuperGetMv("MV_CPDGFE",,"1")
				Endif
			EndIf

			//Fim do Ponto de entrada da CROWN EMBALAGENS

			Aadd(aDocFrete, {"F1_COND"    , cCpdGFE                  , Nil } )
			Aadd(aDocFrete, {"F1_EST"     , Posicione("GU7",1,XFILIAL("GU7")+Posicione("GU3",1,xFilial("GU3")+GW3->GW3_EMISDF,"GU3_NRCID") ,"GU7_CDUF") } )
			Aadd(aDocFrete, {"F1_RECBMTO" , GW3->GW3_DTFIS           , Nil } )
			Aadd(aDocFrete, {"F1_CHVNFE"  , GW3->GW3_CTE             , Nil } )
			If !Empty(cTipo)
				Aadd(aDocFrete, {"F1_TIPO"    , cTipo           , Nil } )
			Else
				Aadd(aDocFrete, {"F1_TIPO"    , "N"                      , Nil } )
			EndIf
			Aadd(aDocFrete, {"F1_FORMUL"  , "N"                      , Nil } )
			Aadd(aDocFrete, {"F1_ESPECIE" , GW3->GW3_CDESP           , Nil } )
			Aadd(aDocFrete, {"F1_ORIGEM"  , "GFEA065"                , Nil } )
		  	AAdd(aDocFrete, {"F1_TPFRETE" , "C"						 , Nil } ) //Tipo Frete integração realizada pelo MATA103/MATA140, enviar a informação como CIF
			//Itens do Documento de Entrada
			GetItensDoc(@aItensDoc,aForLoj,cF1_DOC,5, cOpcInteg)

			If cOpcInteg $ "3"	// Pré Nota
				//Exclusão do Documento de Entrada no MATA140
				MSExecAuto( { |x,y,z| MATA140(x,y,z) }, aDocFrete,aItensDoc,5 )
			Else // Documento Fiscal
				//Exclusão do Documento de Entrada no MATA103
				MSExecAuto( { |x,y,z| MATA103(x,y,z) }, aDocFrete,aItensDoc,5 )
			EndIf

		EndIf

		If lMsErroAuto
			aErro := GetAutoGrLog()
			cMsg := ""

			For nX := 1 To Len(aErro)
				cMsg += aErro[nX] + CRLF
			Next nX

			lErro := .T.
			//				DisarmTransaction()
		EndIf
		//		END TRANSACTION
	EndIf

	If nInt == "1"
		cTipInt := "Fiscal"
	Else
		cTipInt := "Recebimento"
	EndIf

	If IsInCallStack("GFEA065")
		If lErro
			If lErroDc
				MsgInfo(cMsg)
			Else
				MsgInfo("Documento de Frete não enviado para desatualização. Verificar motivo no campo 'Mot Rej "+SubStr(cTipInt,1,3)+"'.")
			EndIf
		Else
			MsgInfo("Documento de Frete desatualizado no "+cTipInt+".")
		EndIf
	EndIf

Return !lErro

//-----------------------------------------------------
/*/	Retorna os Itens do Documento de Entrada
@author Felipe Machado de Oliveira
@version P11
@since 07/06/2013
/*/
//------------------------------------------------------

Function GetItensDoc(aItensDoc,aForLoj,cF1_DOC,nOp, cOpcInt)

	Local aItemDoc := {}
	Local cTes     := ""
	Local cTesSis  := ""
	Local cTpImp   := Posicione("GVT", 1, xFilial("GVT") + GW3->GW3_CDESP, "GVT_TPIMP")
	Local cPrdFrete:= ""
	Local cD1_Quant := 1
	Local lCpoTES := GFEA065INP()
	Local cCenCus  := ""
	Local cRetPE   := ""

	Default cOpcInt := "0"

	If cOpcInt == "4"
		cD1_Quant := 0
	EndIf

	//Itens do Documento de Entrada
	Aadd(aItemDoc, {"D1_DOC"    , cF1_DOC           , Nil} )
	Aadd(aItemDoc, {"D1_SERIE"  , GW3->GW3_SERDF    , Nil} )
	Aadd(aItemDoc, {"D1_FORNECE", aForLoj[1]        , Nil} )
	Aadd(aItemDoc, {"D1_LOJA"   , aForLoj[2]        , Nil} )
	Aadd(aItemDoc, {"D1_EMISSAO", GW3->GW3_DTEMIS   , Nil} )
	//Ponto de entrada CROWN EMBALAGENS
	If ExistBlock("GFEA0651")
		cPrdFrete := ExecBlock("GFEA0651",.F.,.F.,{nOp})// Ponto de entrada para mudar o produto frete
	EndIf

	If Empty(cPrdFrete)
		If lCpoTES .And. !Empty(GW3->GW3_PRITDF)
			cPrdFrete := GW3->GW3_PRITDF
		else
			cPrdFrete := SuperGetMv("MV_PRITDF",.F.,"")
		EndIf
	EndIf

	//Fim do Ponto de entrada da CROWN EMBALAGENS
	Aadd(aItemDoc, {"D1_COD"    , cPrdFrete         , Nil} )
	Aadd(aItemDoc, {"D1_UM"     , "UN"              , Nil} )
	Aadd(aItemDoc, {"D1_QUANT"  , cD1_Quant		, Nil} ) // se opcint = 4 entao envia 0 senao mantem 1
	Aadd(aItemDoc, {"D1_VUNIT"  , GW3->GW3_VLDF     , Nil} )
	Aadd(aItemDoc, {"D1_TOTAL"  , GW3->GW3_VLDF     , Nil} )


	If lCpoTES
		// Verifica se os novos campos estão preenchidos, e
		// caso não estejam, preenche com os valores padrão
		// antes de adicionar no array
		If GFE065VCPO("1",.T.,,.F.)
			//Ponto de entrada POLENGHI
			cCenCus := GW3->GW3_CC
			If ExistBlock( "GFEA0658" )
				cRetPE := ExecBlock( "GFEA0658",.F.,.F.,{cCenCus} ) // Ponto de entrada para alterar a TES a utilizar no CTe
				If ValType(cRetPE) == "C"
					cCenCus := cRetPE
				EndIf
			EndIf
			//Fim do Ponto de entrada da POLENGHI		
				
			cTes := GW3->GW3_TES
			Aadd(aItemDoc, {"D1_CONTA"  , GW3->GW3_CONTA  , Nil})
			Aadd(aItemDoc, {"D1_ITEMCTA", GW3->GW3_ITEMCTA, Nil})
			Aadd(aItemDoc, {"D1_CC"     , cCenCus     , Nil})
		EndIf
	EndIf

	If Empty(cTes) .and. SuperGetMv("MV_TESGFE", .F., "1") == "1" // Atribuído sistema
		cTes := GFE065TES(cTes, cTpImp, GW3->GW3_TRBIMP, GW3->GW3_CRDICM, GW3->GW3_CRDPC, aForLoj)
	EndIf

	//Ponto de entrada CROWN EMBALAGENS
	If ExistBlock( "GFEA0652" )
		cTesSis := cTes

		cTes := ExecBlock( "GFEA0652",.F.,.F.,{nOp} ) // Ponto de entrada para alterar a TES a utilizar no CTe

		If Empty(cTes)
			cTes := cTesSis
		EndIf
	EndIf
	//Fim do Ponto de entrada da CROWN EMBALAGENS

	Aadd(aItemDoc, {"D1_TES", cTes, Nil } )

	If cTpImp == "1" //"1=ICMS"
		Aadd(aItemDoc, {"D1_VALICM"  , GW3->GW3_VLIMP  , Nil } )
		Aadd(aItemDoc, {"D1_PICM"    , GW3->GW3_PCIMP  , Nil } )
		Aadd(aItemDoc, {"D1_BASEICM" , GW3->GW3_BASIMP , Nil } )
		Aadd(aItemDoc, {"D1_ICMSRET" , GW3->GW3_IMPRET , Nil } )
	EndIf

	If cTpImp == "2" //"2=ISS"
		Aadd(aItemDoc, {"D1_VALISS"  , GW3->GW3_VLIMP  , Nil } )
		Aadd(aItemDoc, {"D1_ALIQISS" , GW3->GW3_PCIMP  , Nil } )
		Aadd(aItemDoc, {"D1_BASEISS" , GW3->GW3_BASIMP , Nil } )
	EndIf

	Aadd(aItensDoc, aItemDoc)

Return

//-----------------------------------------------------
/*/	Notas Fiscais do Conhecimento de Frete
@author Felipe Machado de Oliveira
@version P11
@since 07/06/2013
/*/
//------------------------------------------------------

Static Function GetNotasFis(aNotasFis,oModel,aForLoj,cF1_DOC)

	//Obs: Na desatualização não faz uso do model devido a problema do msexecauto dentro de rotina mvc

	Local aEmis
	Local cNrDc  := ""
	Local cSerDc := ""

	If Empty(aForLoj[2])
		aForLoj[2] := "01"
	EndIf

	dbSelectArea("GW4")
	GW4->( dbSetOrder(1) )
	GW4->( dbSeek(xFilial("GW4") + GW3->GW3_EMISDF + GW3->GW3_CDESP + GW3->GW3_SERDF + GW3->GW3_NRDF + DToS(GW3->GW3_DTEMIS)) )
	While !GW4->( Eof() ) .And. GW4->GW4_FILIAL == xFilial("GW4") .And. GW4->GW4_EMISDF == GW3->GW3_EMISDF .And. ;
	GW4->GW4_CDESP == GW3->GW3_CDESP .And. GW4->GW4_SERDF == GW3->GW3_SERDF .And. GW4->GW4_NRDF == GW3->GW3_NRDF .And. ;
	DToS(GW4->GW4_DTEMIS) == DToS(GW3->GW3_DTEMIS)

		aEmis  := GFEA055GFL(GW4->GW4_EMISDC)
		cNrDc  := PadR(GW4->GW4_NRDC, TamSX3("F1_DOC")[1])
		cSerDc := PadR(GW4->GW4_SERDC, TamSX3("F1_SERIE")[1])

		dbSelectArea("SF1")
		SF1->( dbSetOrder(1) )
		SF1->( dbSeek( xFilial("SF1")+cNrDc+cSerDc+aEmis[1]+aEmis[2] ) )
		If !SF1->( EOF() ) .And. SF1->F1_FILIAL == xFilial("SF1") ;
		.And. AllTrim(SF1->F1_DOC) == AllTrim(cNrDc) ;
		.And. AllTrim(SF1->F1_SERIE) == AllTrim(cSerDc) ;
		.And. AllTrim(SF1->F1_FORNECE) == AllTrim(aEmis[1]) ;
		.And. Alltrim(SF1->F1_LOJA) == AllTrim(aEmis[2])
		
			//Verifica o tipo de nota fiscal para mantar no ParamMT116.
			ctpNfMat := SF1->F1_TIPO

			Aadd(aNotasFis,{ {"PRIMARYKEY",cNrDc+cSerDc+aEmis[1]+aEmis[2],Nil} })
		EndIf

		GW4->( dbSkip() )

	EndDo

Return

//-----------------------------------------------------
/*/	Montagem do array de envio como parametro de execução do MATA116
@author Felipe Machado de Oliveira
@version P11
@since 26/06/2013
/*/
//------------------------------------------------------

Static Function ParamMt116(nOpc, aDocFrete, aForLoj, cF1_DOC)

	Local cTes   := ""
	Local cOper  := ""
	Local cTpImp := Posicione("GVT", 1, xFilial("GVT") + GW3->GW3_CDESP, "GVT_TPIMP")
	Local cTpCte := ""
	Local lCpoTES := GFEA065INP()
	aAdd(aDocFrete,{"MV_PAR11", dDataBase-99999               , Nil}) // Data inicial para filtro das notas //
	aAdd(aDocFrete,{"MV_PAR12", dDataBase                     , Nil}) // Data final para filtro das notas //dDataBase
	aAdd(aDocFrete,{"MV_PAR13", nOpc                          , Nil}) // 2-Inclusao ; 1=Exclusao
	aAdd(aDocFrete,{"MV_PAR14", Space(TamSx3("F1_FORNECE")[1]), Nil}) // Rementente das notas contidas no conhecimento
	aAdd(aDocFrete,{"MV_PAR15", Space(TamSx3("F1_LOJA")[1])   , Nil}) // Loja do remetente das notas contidas no conhecimento
	aAdd(aDocFrete,{"MV_PAR16", Iif(ctpNfMat $ "BD", 2, 1)   , Nil}) // Tipo das notas contidas no conhecimento: 1=Normal ; 2=Devol/Benef
	aAdd(aDocFrete,{"MV_PAR17", 2                             , Nil}) // 1=Aglutina itens ; 2=Nao aglutina itens
	aAdd(aDocFrete,{"MV_PAR18", Space(TamSx3("F1_EST")[1])    , Nil}) // UF das notas contidas no conhecimento
	aAdd(aDocFrete,{"MV_PAR21", GW3->GW3_VLDF                 , Nil}) // Valor do conhecimento
	aAdd(aDocFrete,{"MV_PAR22", 1                             , Nil}) // Formulario Proprio 2=Sim 1=Nao
	aAdd(aDocFrete,{"MV_PAR23", cF1_DOC                       , Nil}) // Numero da nota de conhecimento
	aAdd(aDocFrete,{"MV_PAR24", PadR(GW3->GW3_SERDF, TamSX3("F1_SERIE")[1])       , Nil}) // Serie da nota de conhecimento
	aAdd(aDocFrete,{"MV_PAR25", aForLoj[1]                    , Nil}) // Fornecedor da nota de conhecimento
	aAdd(aDocFrete,{"MV_PAR26", aForLoj[2]                    , Nil}) // Loja do fornecedor da nota de conhecimento

	If lCpoTes
		cTes := GW3->GW3_TES
	Endif

	If Empty(cTes) .And. SuperGetMv("MV_TESGFE", .F., "1") == "1" // TES atribuída pelo sistema
		Do Case
			Case cTpImp == "1" //"1=ICMS"
			Do Case
				Case GW3->GW3_TRBIMP == "2" //"2=ISENTO"
				cOper := "T8"

				Case GW3->GW3_TRBIMP == "3" //"3=SUBS. TRIB."
				cOper := "T9"
			EndCase
		EndCase

		If Empty(cOper)
			cOper := "T7"
		EndIf

		dbSelectArea("SFM")
		SFM->(dbSetOrder(1))
		SFM->(dbSeek(xFilial("SFM")+cOper))
		While !Eof() .AND. SFM->FM_TIPO == cOper
			If aForLoj[1] == SFM->FM_FORNECE .AND. aForLoj[2] == SFM->FM_LOJAFOR
				cTes := SFM->FM_TE
				Exit
			EndIf

			/*Se não encontrar uma TES específica para o transportador,
			utiliza uma que esteja com os campos em branco
			"FM_FORNECE" e "FM_LOJAFOR"*/

			If Empty(SFM->FM_FORNECE) .AND. Empty(SFM->FM_LOJAFOR)
				cTes := SFM->FM_TE
			EndIf
			SFM->(dbSkip())
		EndDo
	EndIf

	aAdd(aDocFrete,{"MV_PAR27"  ,cTes                            , Nil}) // TES a ser utilizada nos itens do conhecimento
	aAdd(aDocFrete,{"MV_PAR28"  ,0                               , Nil}) // Valor da base de calculo do ICMS retido
	aAdd(aDocFrete,{"MV_PAR29"  ,0                               , Nil}) // Valor do ICMS retido
	if lCpoTES
		aAdd(aDocFrete,{"MV_PAR31"  ,GW3->GW3_CPDGFE	, Nil}) // Condicao de pagamento
	else
		aAdd(aDocFrete,{"MV_PAR31"  ,SuperGetMv("MV_CPDGFE", .F., ""), Nil}) // Condicao de pagamento
	Endif
	aAdd(aDocFrete,{"Emissao"   ,GW3->GW3_DTEMIS                 , Nil}) // Data de emissao do conhecimento
	aAdd(aDocFrete,{"F1_ESPECIE",GW3->GW3_CDESP                  , Nil}) // Especie do documento
	aAdd(aDocFrete,{"Natureza"  ,"C"                              ,nil}) //Natureza do documento
	aAdd(aDocFrete,{"F1_CHVNFE"    ,GW3->GW3_CTE                     ,nil}) //Chave CTE

	// SE O VALOR DA BASE DO ICMS + PEDAGIO FOR IGUAL AO VALOR DO DOCUMENTO, O PEDÁGIO FOI DESCONTADO E DEVE SER ENVIADA A BASE DIFERENCIADA
	// FOI COLOCADO ESTE TRATAMENTO POIS O PARAMETRO NF_BASEICM FOI UTILIZADO EXATAMENTE PARA ESTE PROPOSITO.
	// SE TIVER OUTRO SITUAÇÃO QUE A BASE DEVA SER ENVIADA DIFERENTE, DEVERÁ SER ANALISADA PARA NÃO IMPACTAR EM OUTRAS SITUAÇÕES.
	If Round(GW3->GW3_BASIMP,2) > 0 .And. ;
	Round(GW3->GW3_PEDAG,2)  > 0 .And. ;
	Round(GW3->GW3_VLDF,2) != Round(GW3->GW3_BASIMP,2) .And. ;
	Round(GW3->GW3_VLDF,2) == Round((GW3->GW3_BASIMP + GW3->GW3_PEDAG),2)

		AAdd(aDocFrete,{"NF_BASEICM",GW3->GW3_BASIMP,Nil}) //Base do ICMS

	EndIf

	AAdd(aDocFrete,{"F1_TPFRETE","F",nil}) //Tipo Frete integração realizada pelo MATA116, enviar a informação como FOB.
	AAdd(aDocFrete,{"F1_VALPEDG", GW3->GW3_PEDAG, Nil}) 

Return


/*/{Protheus.doc} GFEA065CTE

@author siegklenes.beulke
@since 29/04/2013
@version 1.0

@param lValCte, Informa se já executou a função de validação local da chave do CT-e

@description

Faz a consulta no SEFAZ da chave do cte, se estiver parametrizado
Uso dicionário/Model

/*/
Function GFEA065CTE(lValCte)
	Local lRet := .T.
	Local aRet := {}
	Local aRetVldCte  := {.T.,""}
	Local cChvCte     := FwFldGet("GW3_CTE")
	Local cEmissor    := FwFldGet("GW3_EMISDF")
	Local cSerie      := FwFldGet("GW3_SERDF")
	Local cNumero     := FwFldGet("GW3_NRDF")
	Local dDataEmis   := FwFldGet("GW3_DTEMIS")
	Local cTpCte      := FwFldGet("GW3_TPCTE")
	Local cTextoProc
	Private oProcess
	Default lValCte := .F.

	If SuperGetMv("MV_CHVNFE",.F.,.F.)
		If !lValCte
			aRetVldCte := GFE065VCTE(cChvCte, cEmissor, cSerie, cNumero, dDataEmis)
		EndIf
		If !lValCte .And. !aRetVldCte[1] .And. Len(AllTrim(SubStr(cChvCte,1,Len(cChvCte)-1))) == Len(cChvCte)-1
			Help(,, 'HELP',, "Chave Ct-e inválida:"+CRLF+aRetVldCte[2], 1, 0)
			Return .F.
		EndIf
		// Nesse ponto a chave do CT-e deve estar válida, seja do Valid do Campo ou Post do Model, realizando a consulta no SEFAZ
		If !Empty(cChvCte) .And. Len(AllTrim(SubStr(cChvCte,1,Len(cChvCte)-1))) == Len(cChvCte)-1
			If IsBlind()
				aRet := GFEA065PROC(cChvCte)
			Else
				If GA065TC20()
					cTextoProc := "Gerando arquivo de envio para Neogrid..."
				Else
					cTextoProc := "Conectando ao TSS..."
				EndIf

				oProcess := MsNewProcess():New({|| (aRet := GFEA065PROC(cChvCte)),aRet[1]}, "Consulta ao SEFAZ", cTextoProc)
				oProcess:Activate()
			EndIf
			If !aRet[1]
				Help(,,'HELP',,aRet[2],1,0)
				Return .F.
			EndIf
		EndIf
	EndIf
Return lRet

/*/{Protheus.doc} GFEA065PROC

@author siegklenes.beulke
@since 29/04/2013
@version 1.0

@description

Faz a consulta no TSS
baseado no TMA050SEF
/*/
Function GFEA065PROC(cChvCte)
	//Variáveis comuns
	Local aRet := {.F.,""}
	Local lTela := !IsBlind()

	Local cCodRet	:= "Codigo de retorno: "
	Local cMensRet	:= "Mensagem de retorno: "
	Local cProt	:= "Protocolo: "

	//Variáveis específicas para Colaboração
	Local aDir := {"",""}
	Local cXML
	Local cNmArqSExt
	Local cNmArqOut
	Local cNmArqIn
	Local cDirArqIn
	Local nCount
	Local lEncerraConsulta := .F.
	Local cError   	:= ""
	Local cWarning	:= ""
	Local nHandle		:= 0
	Local cBuffer		:= ''
	Local nSize
	Local oXML	:= NIL
	Local cRetProt, cRetCodRet, cRetMensRet := ""
	Local nTentativa := 1
	Local cURL       := PadR(SuperGetMV("MV_SPEDURL",.F.,"http://"),250)
	Local nTimeOut   := SuperGetMV("MV_GFETOTC", .F., 25)
	Local cVerCte    := SuperGetMv("MV_VERCTE", .F., "2.00") 

	//Variáveis específicas para TSS
	Local cIdEnt	:= ""
	Private oWS

	Default cChvCte	:= ""

	If GA065TC20()	
		//Verifica se a empresa tem licença pro TC 2.0
		If ((!FindFunction("FWLSEnable") .Or. !FWLSEnable(TOTVS_COLAB_ONDEMAND)) .and. !FwEmpTeste())
			aRet[2] := "Ambiente não licenciado para o modelo TOTVS Colaboração 2.0."
			Return aRet		
		EndIf	

		If nTimeOut = 0
			aRet[2] := "Parâmetro Tempo de espera para processar retorno da consulta via TOTVS Colaboração 2.0 não informado (aba Integrações ERP)."
			Return aRet		
		EndIf

		If Empty(cVerCte) .Or. cVerCte = " "
			aRet[2] := "Parâmetro Versão do CTe para TOTVS Colaboração 2.0 não informado (aba Integrações ERP)."
			Return aRet		
		EndIf

		//Determina diretórios e arquivos entrada/saída
		cNmArqSExt := "208_" + GFENOW(.T., .T., "") + "_0001"

		aDir := GA065DPar("MV_NGOUT")
		If Empty(aDir[1])
			aRet[2] := aDir[2]
			Return aRet
		Else
			cNmArqOut := aDir[1] + cNmArqSExt + ".xml"
		EndIf

		aDir := GA065DPar("MV_NGINN")
		If Empty(aDir[1])
			aRet[2] := aDir[2]
			Return aRet
		Else
			cDirArqIn := aDir[1] 
			cNmArqIn := cDirArqIn + cNmArqSExt + "*.xml"
		EndIf

		If lTela
			oProcess:setRegua1(nTimeOut + 1)
			oProcess:incRegua1("Gerando arquivo de envio para Neogrid...")
			oProcess:setRegua2(nTimeOut + 1)
			oProcess:incRegua2("Gerando arquivo de envio para Neogrid...")
		EndIf

		//Grava o arquivo de saída
		If !File(cNmArqOut)  
			nHandle := FCreate(cNmArqOut,FC_NORMAL)
			If nHandle <= 0
				aRet[2] :=  "Não foi possível gerar o arquivo de consulta " + cNmArqOut + "."
				Return aRet
			EndIf
			FSeek(nHandle, 0)
		Else	
			nHandle := FOpen(cNmArqOut,FO_READWRITE+FO_EXCLUSIVE)
			If nHandle = 0
				aRet[2] := "Não foi possível gerar o arquivo de consulta " + cNmArqOut + "."
				Return aRet
			EndIf
			FSeek(nHandle, 0, FS_END)
		EndIf

		//Monta o XML
		cXML := '<consSitCTe xmlns="http://www.portalfiscal.inf.br/cte" versao="' + cVerCTe + '">' + ;
		'<tpAmb>' + cValToChar(SuperGetMV("MV_AMBCTEC", .F., "1")) + '</tpAmb>' + ;
		'<xServ>CONSULTAR</xServ>' + ;
		'<chCTe>' + cChvCte + '</chCTe>' + ;
		'</consSitCTe>'


		FWrite(nHandle,cXML,len(cXML)) 
		FClose(nHandle) 

		//Aguarda o retorno da Neogrid
		while !lEncerraConsulta
			oProcess:setRegua1(nTimeOut + 1)
			oProcess:setRegua2(nTimeOut + 1)

			For nCount = 1 to nTimeOut
				If lTela
					oProcess:incRegua1("Aguardando retorno da consulta - " + cValToChar(nTentativa) + "ª tentativa...")
					oProcess:incRegua2("Tempo restante: " + cValToChar(nTimeOut - nCount + 1) + " segundos...")
				End If

				Sleep(1000)

				//Faz a verificação a cada 5 segundos ou no fim do laço
				If nCount % 5 = 0 .Or. nCount = nTimeOut
					aDirImpor := DIRECTORY(Alltrim(cNmArqIn))

					//Só pode encontrar 1 arquivo, que terá o mesmo nome do arquivo de envio e mais um número aleatório de 4 dígitos
					If Len(aDirImpor) = 1
						cNmArqIn := cDirArqIn + aDirImpor[1][1]

						If File(cNmArqIn)
							nHandle := FOpen(cNmArqIn,FO_READ+FO_SHARED)
							If nHandle < 0
								aRet[2] := "Não foi possível efetuar leitura do arquivo de retorno de consulta via Neogrid " + cNmArqIn + "."
								Return aRet
							EndIf

							nSize := FSeek(nHandle,FS_SET,FS_END)
							FSeek(nHandle,0)
							FRead(nHandle,@cBuffer,nSize)

							oXML  := XmlParser( cBuffer , "_", @cError, @cWarning)
							FClose(nHandle)
							nHandle   := -1
							FErase(cNmArqIn)

							If XmlChildEx(oXML, "_RETCONSSITCTE") = NIL
								aRet[2] := "Arquivo de retorno com estrutura inválida."
							Else							
								If XmlChildEx(oXML:_RETCONSSITCTE, "_PROTCTE") != NIL
									cRetProt := oXML:_RETCONSSITCTE:_PROTCTE:_INFPROT:_NPROT:TEXT
								EndIf

								cRetCodRet  := oXML:_RETCONSSITCTE:_CSTAT:TEXT
								cRetMensRet := oXML:_RETCONSSITCTE:_XMOTIVO:TEXT

								If Empty (cRetProt)
									aRet[2] := "A chave digitada não foi encontrada na SEFAZ."
								ElseIf AllTrim(cRetCodRet) != "100"
									aRet[2] := "Uso do CT-e não autorizado." + CRLF +;
									cCodRet+cRetCodRet+"."+CRLF+;
									cMensRet+cRetMensRet+"."+CRLF+;
									cProt+cRetProt+"."
								Else
									aRet[1] := .T.
								EndIf
							EndIf

							lEncerraConsulta := .T.
							Exit
						EndIf
					ElseIf Len(aDirImpor) > 1
						aRet[2] := "Foi encontrado mais de um arquivo usando o filtro " + cNmArqIn + ". Repita a consulta."
						lEncerraConsulta := .T.
						Exit 
					EndIf
				EndIf
			Next nCount

			//Caso não encontre retorno da consulta:
			//Se não houver interação de tela, não permitirá aguardar e retornará false.
			//Senão, irá solicitar para aguardar mais tempo.
			If !lEncerraConsulta
				If !lTela
					aRet[2] := "A consulta da chave de acesso não retornou nenhum resultado."
					lEncerraConsulta := .T.
				Else
					If MsgYesNo("A consulta da chave de acesso não retornou nenhum resultado. Repetir a busca?")
						nTentativa += 1
					Else
						aRet[2] := 'A chave digitada não foi validada na SEFAZ.'
						lEncerraConsulta :=  .T.
					EndIf
				EndIf
			EndIf
		endDo
	Else
		If lTela
			oProcess:setRegua1(3)
			oProcess:incRegua1("Conectando ao TSS...")
			oProcess:setRegua2(3)
			oProcess:incRegua2("Conectando ao TSS...")
		EndIf

		If TMSIsReady(,,.F.)  //(cURL),ntipo,lhelp
			//Obtem o codigo da entidade
			If lTela
				oProcess:incRegua1("Obtendo identidade de conexão...")
				oProcess:incRegua2("Obtendo identidade de conexão...")
			EndIf
			oWS := WsSPEDAdm():New()
			oWS:cUSERTOKEN := "TOTVS"
			oWS:oWSEMPRESA:cCNPJ       := IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")
			oWS:oWSEMPRESA:cCPF        := IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
			oWS:oWSEMPRESA:cIE         := SM0->M0_INSC
			oWS:oWSEMPRESA:cIM         := SM0->M0_INSCM
			oWS:oWSEMPRESA:cNOME       := SM0->M0_NOMECOM
			oWS:oWSEMPRESA:cFANTASIA   := SM0->M0_NOME
			oWS:oWSEMPRESA:cENDERECO   := FisGetEnd(SM0->M0_ENDENT)[1]
			oWS:oWSEMPRESA:cNUM        := FisGetEnd(SM0->M0_ENDENT)[3]
			oWS:oWSEMPRESA:cCOMPL      := FisGetEnd(SM0->M0_ENDENT)[4]
			oWS:oWSEMPRESA:cUF         := SM0->M0_ESTENT
			oWS:oWSEMPRESA:cCEP        := SM0->M0_CEPENT
			oWS:oWSEMPRESA:cCOD_MUN    := SM0->M0_CODMUN
			oWS:oWSEMPRESA:cCOD_PAIS   := "1058"
			oWS:oWSEMPRESA:cBAIRRO     := SM0->M0_BAIRENT
			oWS:oWSEMPRESA:cMUN        := SM0->M0_CIDENT
			oWS:oWSEMPRESA:cCEP_CP     := Nil
			oWS:oWSEMPRESA:cCP         := Nil
			oWS:oWSEMPRESA:cDDD        := Str(FisGetTel(SM0->M0_TEL)[2],3)
			oWS:oWSEMPRESA:cFONE       := AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15))
			oWS:oWSEMPRESA:cFAX        := AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15))
			oWS:oWSEMPRESA:cEMAIL      := UsrRetMail(RetCodUsr())
			oWS:oWSEMPRESA:cNIRE       := SM0->M0_NIRE
			oWS:oWSEMPRESA:dDTRE       := SM0->M0_DTRE
			oWS:oWSEMPRESA:cNIT        := IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
			oWS:oWSEMPRESA:cINDSITESP  := ""
			oWS:oWSEMPRESA:cID_MATRIZ  := ""
			oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
			oWS:_URL := AllTrim(cURL)+"/SPEDADM.apw"

			If oWs:ADMEMPRESAS()
				cIdEnt  := oWs:cADMEMPRESASRESULT
			Else
				aRet[2] := "Não foi possível obter o código da identidade. Motivo:" + CRLF + IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
				Return aRet
			EndIf

			If lTela
				oProcess:incRegua1("Consultando Chave CT-e...")
				oProcess:incRegua2("Consultando Chave CT-e...")
			EndIf

			oWs:= WsNFeSBra():New()
			oWs:cUserToken   := "TOTVS"
			oWs:cID_ENT      := cIdEnt
			ows:cCHVNFE      := cChvCte
			oWs:_URL         := AllTrim(cURL)+"/NFeSBRA.apw"

			If oWs:ConsultaChaveNFE()
				If Type ("oWs:oWSCONSULTACHAVENFERESULT:cPROTOCOLO") == "U" .OR. Empty (oWs:oWSCONSULTACHAVENFERESULT:cPROTOCOLO)
					aRet[2] := 'A chave digitada não foi encontrada na SEFAZ.'
				ElseIf AllTrim(oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE) != "100"
					aRet[2] := "Uso do CT-e não autorizado. " + CRLF +;
					cCodRet+oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE+"."+CRLF+;
					cMensRet+oWs:oWSCONSULTACHAVENFERESULT:cMSGRETNFE+"."+CRLF+;
					cProt+oWs:oWSCONSULTACHAVENFERESULT:cPROTOCOLO+"."
				Else
					aRet[1] := .T.
				EndIf
			Else
				aRet[2] := "Não foi possível consultar a Chave CT-e no SEFAZ. Motivo:" + CRLF + IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
			EndIf
		Else
			If Empty(IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)))
				aRet[2] := "Não foi possível conectar ao TSS. Verifique as configurações de conexão. "
			Else
				aRet[2] := "Não foi possível conectar ao TSS. Motivo: " + CRLF + IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
			EndIf
		EndIf
	EndIf

Return aRet

Static Function GA065DPar(cParam)
	Local aRet := {nil, nil}
	Local cBarra := If(isSrvUnix(),"/","\")

	aRet[1] := AllTrim(SuperGetMv(cParam, .F., ""))
	If Empty(aRet[1])
		//Help( ,, 'HELP',, "Não foi especificado um diretório para comunicação com Neogrid no parâmetro " + cParam + ".", 1, 0,)
		aRet[2] := "Não foi especificado um diretório para comunicação com Neogrid no parâmetro " + cParam + "." 
	Else
		If !ExistDir(aRet[1])	
			If MakeDir(aRet[1]) <> 0
				aRet[2] := "Não foi possível criar pasta " + cValToChar(FError())
			EndIf
		EndIf

		If SubStr(aRet[1], Len(aRet[1]), 1) != '/' .And. SubStr(aRet[1], Len(aRet[1]), 1) != '\'
			aRet[1] += cBarra
		EndIf
	EndIf

Return aRet

//Indica se a forma de transmissão da consulta da chave do CTe será por TOTVS Colaboração 2.0
Function GA065TC20()

	Local cTotvsColab	:= SuperGetMV("MV_SPEDCOL", .F., "N")
	Local cTotvsCol20	:= Alltrim( SuperGetMv("MV_TCNEW", .F. ,"" ) )

	//Validação de utilização do Totvs Colaboração 2.0
	//A mesma regra existe nos GFEA065/GFEA118/GFEX000.
	//Lógica copiada da função ColabGeneric.prw
	If cTotvsColab == "S" .And. ( ("0" $ cTotvsCol20) .Or. ("6" $ cTotvsCol20)) //0-Todos / 6-Recebimento
		Return .T.
	EndIf 	

Return .F.

//Preenche o campo GW3_ICMPDG, de acordo com o informado no cadastro de tributações por UF
//Chamada no gatilho do campo GW3_CDREM
Function GFEA065ICM()
	local cCidRem:= Posicione("GU3",1,xFilial("GU3")+M->GW3_CDREM,"GU3_NRCID")
	local cUFRem := Posicione("GU7",1,xFilial("GU7")+cCidRem,"GU7_CDUF")

	dbSelectArea("GUT")
	If dbSeek(xFilial("GUT")+cUFRem)
		Return GUT->GUT_ICMPDG
	EndIf

Return "2" //Retorna "Não"


Static Function RetTipoCTE(cCTE)
	Local aCombo1  :={}
	Local aComboCte:={}
	Local cTPCTE   := ""
	Local nCT      := 0

	If SF1->(FieldPos("F1_TPCTE"))>0
		aCombo1:=x3CboxToArray("F1_TPCTE")[1]
		aSize(aComboCte,Len(aCombo1)+1)
		For nCT:=1 to Len(aComboCte)
			aComboCte[nCT]:=IIf(nCT==1," ",aCombo1[nCT-1])
		Next nCT
		nCT:=Ascan(aComboCTE, {|x| Substr(x,1,1) == cCTE})
		If nCT>0
			cTPCTE:=aComboCte[nCT]
		EndIf
	EndIf

	Return cTPCTE

	/*/{Protheus.doc} GFEA065TPDF()

	@author joao.schmidt
	@since 23/09/2014
	@version 1.0

	@description

	Realiza a validação do tipo do cálculo dos documentos de carga ao realizar a alteração do
	tipo do documento de frete.

	/*/
Function GFEA065TPDF()
	Local cOBNENT    := SuperGetMV("MV_OBNENT",.F.,"1") // Calculos de Fretes Normais (de Entrada) sao Obrigatorios
	Local cOBCOMP    := SuperGetMV("MV_OBCOMP",.F.,"1") // Calculos de Fretes Complementares       sao Obrigatorios
	Local cOBREEN    := SuperGetMV("MV_OBREEN",.F.,"1") // Calculos de Fretes de Reentrega         sao Obrigatorios
	Local cOBDEV     := SuperGetMV("MV_OBDEV" ,.F.,"1") // Calculos de Fretes de Devolucao         sao Obrigatorios
	Local cOBSERV    := SuperGetMV("MV_OBSERV",.F.,"1") // Calculos de Fretes de Servico           sao Obrigatorios
	Local cOBREDE    := SuperGetMV('MV_OBREDE',.F.,cOBNENT,cFilAnt) // Calculos de Frete Redespacho            sao Obrigatorios
	Local ChkObrigat := .F.
	Local lVldCalc   := .F.
	Local lVerificado := .F.
	Local lExistCamp := GWF->(FieldPos("GWF_CDESP")) > 0 .And. GWF->(FieldPos("GWF_EMISDF")) > 0 .And. GWF->(FieldPos("GWF_SERDF")) > 0 .And. GWF->(FieldPos("GWF_NRDF")) > 0 .And. GWF->(FieldPos("GWF_DTEMDF")) > 0 .And. (FindFunction("GFEA065VFIX") .And. GFEA065VFIX())
	Local cCalcn

	// Verifica se o Tipo de Documento está parametrizado como obrigatório nos parâmtros
	Do Case
		Case FwFldGet("GW3_TPDF") == "1" //Normal
		// Quando for Normal de Saída, sempre será obrigatório

		//Se especie do documento de frete(GVT), estiver com o parâmetro "Calc Normal" igual a "sempre obrigatório"
		//ou "Conforme Param Módulo"
		GVT->( dbSetOrder(1) )
		If GVT->( dbSeek(xFilial("GVT") + GW3->GW3_CDESP) )
			cCalcn := IIF(!Empty(GVT->GVT_CALCN),GVT->GVT_CALCN,"3")
			If cCalcn == "1" .Or. (cCalcn == "3" .And. cOBNENT == "1")
				ChkObrigat := .T.
			EndIf
		EndIf
		Case FwFldGet("GW3_TPDF") == "2" .OR. FwFldGet("GW3_TPDF") == "3" //Complementares
		If cOBCOMP $ "1S"
			ChkObrigat := .T.
		EndIf

		Case FwFldGet("GW3_TPDF") == "4" // Reentrega
		If cOBREEN $ "1S"
			ChkObrigat := .T.
		EndIf

		Case FwFldGet("GW3_TPDF") == "5" // Devolução
		If cOBDEV $ "1S"
			ChkObrigat := .T.
		EndIf

		Case FwFldGet("GW3_TPDF") == "6" // Redespacho
		If cOBREDE $ "1S"
			ChkObrigat := .T.
		EndIf

		Case FwFldGet("GW3_TPDF") == "7" // Serviço
		If cOBSERV $ "1S"
			ChkObrigat := .T.
		EndIf
	EndCase

	If ChkObrigat

		GW4->( dbSetOrder(1))
		If GW4->( dbSeek(xFilial("GW4")+FwFldGet("GW3_EMISDF")+FwFldGet("GW3_CDESP")+FwFldGet("GW3_SERDF")+FwFldGet("GW3_NRDF")+DTOS(FwFldGet("GW3_DTEMIS"))))

			While !Eof() .And. xFilial("GW4")+GW4->GW4_EMISDF+GW4->GW4_CDESP+GW4->GW4_SERDF+GW4->GW4_NRDF+DTOS(GW4->GW4_DTEMIS) == FwFldGet("GW3_FILIAL")+FwFldGet("GW3_EMISDF")+FwFldGet("GW3_CDESP")+FwFldGet("GW3_SERDF")+FwFldGet("GW3_NRDF")+DTOS(FwFldGet("GW3_DTEMIS"))
				dbSetOrder(1)
				dbSeek(xFilial("GW1")+GW4->GW4_TPDC+GW4->GW4_EMISDC+GW4->GW4_SERDC+GW4->GW4_NRDC)

				GWH->( dbSetOrder(2) )
				If GWH->( dbSeek(xFilial("GWH")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC) )
					// Procura em todos os Cálculos de Documento de Carga, um que o Tipo de Cálculo, seja igual ao Tipo de Cálcudo do Documento de Frete
					While !Eof() .And. xFilial("GWH")+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC == GWH->GWH_FILIAL+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC

						GWF->( dbSetOrder(1) )
						GWF->( dbSeek(xFilial("GWF")+GWH->GWH_NRCALC) )
						// Compara o cálculo do Documento de Carga com o de Documento de Frete
						// GW3->GW3_TPDF X GWF->GWF_TPCALC -> 1=Normal;2=Redespacho;3=Reentrega;4=Devolucao;5=Servico;6=Compl. Valor;7=Compl. ICMS;8=Provisao
						If FwFldGet("GW3_TPDF") == GWF->GWF_TPCALC .and. lVldCalc <> .T.
							lVldCalc := .T.
						EndIf

						If !lVerificado
							lVerificado := .T.
						EndIf

						// Valida se o calculo não está vinculado a outro documento de frete
						If lVldCalc .And. lExistCamp .And. !Empty(GWF->(GWF_FILIAL+GWF_CDESP+GWF_EMISDF+GWF_SERDF+GWF_NRDF+DToS(GWF_DTEMDF))) .And.;
							GWF->(GWF_FILIAL+GWF_CDESP+GWF_EMISDF+GWF_SERDF+GWF_NRDF+DToS(GWF_DTEMDF)) <>  FwFldGet("GW4_FILIAL")+FwFldGet("GW4_CDESP")+FwFldGet("GW4_EMISDF")+FwFldGet("GW4_SERDF")+FwFldGet("GW4_NRDF")+DToS(FwFldGet("GW4_DTEMIS"))
							lVldCalc := .F.
						EndIf	

						dbSelectArea("GWH")
						dbSkip()
					EndDo
				Else
					lVldCalc := .F.
				EndIf

				If !lVldCalc .And. lVerificado
					Help( ,, 'HELP',, "É necessário que haja um Cálculo de Frete dos Documentos de Carga que possua o mesmo Tipo do Documento de Frete, e Transportador do Cálculo igual ao Emissor do Documento de Frete.", 1, 0) //Antiga STR0073 e STR0072 "É necessário que haja um Cálculo de Frete dos Documentos de Carga que possua o mesmo Tipo do Documento de Frete, e Transportador do Cálculo igual ao Emissor do Documento de Frete."
					Return .F.
				EndIf

				dbSelectArea("GW4")
				dbSkip()
			EndDo
		EndIf
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA065IPR

@author Marcelo R. Ferrari
@since 21/10/14
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA065IPR( lInt, cOp, nOpc )
	Local oDlg
	Local nAlt := 350
	Local nLrg := 520
	Local cDsTransp
	Local oCombo
	Local cCombo
	Local lRet 	:= .F.
	Local cValores := ""
	Local aVlrs := {}

	Local cPritDF := GW3->GW3_PRITDF
	Local ccpdGFE := GW3->GW3_CPDGFE
	Local cTes := GW3->GW3_TES
	Local cConta := GW3->GW3_CONTA
	Local cItemCta := GW3->GW3_ITEMCTA
	Local cCC := GW3->GW3_CC
	Local lCpoTES := GFEA065INP()

	Default lInt 	:= .F.
	Default cOp 	:= "0"
	Default nOpc 	:= ""

	Private cCadastro := "Integração Protheus"

	//Se o documento já estiver integrado sai da rotina sem exibir a tela.
	If (GW3->GW3_SITFIS == "4") .OR. (GW3->GW3_SITREC == "4")
		If cOp == "1"
			MsgAlert("Documento está com a situação de Integrado. Dados não podem ser alterados")
			Return .T.
		EndIf
	EndIf

	If !lCpoTES  //Não Executa o Dialog Se os campos não estiverem criados.
		MsgAlert("Os campos de integração Protheus não encontrados na tabela")
		Return .T.
	EndIf

	If lInt
		//intgração Documento Fiscal ou Apropriação de despesa
		//Se estiver executando a integrando então verifica se os campos já contém valores.
		//No caso de não estiverem informados deverá apresentar a mensagem se deseja utilizar
		//informações do produto do respectivo parâmetro do GFE : MV_PRITDF
		If GFE065VCPO(nOpc, .F., @aVlrs)
			If Len(aVlrs) > 0
				ccpdGFE	:= aVlrs[1] // GW3->GW3_CPDGFE
				cPritDF 	:= aVlrs[2] // GW3->GW3_PRITDF
				cConta 	:= aVlrs[3] // GW3->GW3_CONTA
				cItemCta 	:= aVlrs[4] // GW3->GW3_ITEMCTA
				cCC 		:= aVlrs[5] // GW3->GW3_CC
				cTes 		:= aVlrs[6] // GW3->GW3_TES
			EndIf
		EndIf
	EndIf

	CursorWait()

	//--------------------------
	// Montagem da tela
	//--------------------------
	Define MsDialog oDlg Title cCadastro From 00,00 To nAlt,nLrg Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel
	oDlg:lEscClose := .F.

	oPnlA := tPanel():New(00,00,,oDlg,,,,,,30,135,.F.,.F.)
	oPnlA:Align := CONTROL_ALIGN_ALLCLIENT

	@ 07,15  Say "Cod.Produto"		Of oPnlA COLOR CLR_BLACK Pixel
	@ 05,60  MSGET cPritDF  SIZE 100,11 Picture "@!" Of oPnlA F3 "SB1" Valid GFEA065VAL(@cConta, @cItemCta, @cCC, @cTes, cPritDF) /*ValidDic()*/ When .T.   Pixel

	@ 22,15 Say "Cond.Pagto"			Of oPnlA COLOR CLR_BLACK Pixel
	@ 20,60 MSGET ccpdGFE   SIZE 100,11 Picture "@!" Of oPnlA F3 "SE4" /*Valid GFEA065VAL() */ When .T.   Pixel

	@ 37,15 Say "TES"					Of oPnlA COLOR CLR_BLACK Pixel
	@ 35,60 MSGET cTes   SIZE 100,11 Picture "@!" Of oPnlA F3 "SF4"  When .T.   Pixel

	@ 52,15 Say "Conta Contabil"	Of oPnlA COLOR CLR_BLACK Pixel
	@ 50,60 MSGET cConta  SIZE 100,11 Picture "@!" Of oPnlA F3 "CT1"  When .T.   Pixel

	@ 67,15 Say "Item Contabil"	Of oPnlA COLOR CLR_BLACK Pixel
	@ 65,60 MSGET cItemCta   SIZE 100,11 Picture "@!" Of oPnlA F3 "CTD" When .T.   Pixel

	@ 82,15 Say "Centro de Custo"		Of oPnlA COLOR CLR_BLACK Pixel
	@ 80,60 MSGET cCC SIZE 100,11 Picture "@!" Of oPnlA F3 "CTT" When .T.   Pixel

	CursorArrow()

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(ODlg,{||lRet := .T. ,ODlg:End()},{||lRet := .F.  ,ODlg:End(),},,) CENTERED

	//Se for integração e não informar o produto, não deixa integrar
	cValores := AllTrim(cPritDF) + AllTrim(cTes) + AllTrim(ccpdGFE)

	If lInt .AND. cValores == ""
		lRet := .F.
	EndIf

	If lRet
		lDlg := .T.
		RecLock( "GW3", .f. )
		GW3->GW3_PRITDF := cPritDF
		GW3->GW3_CPDGFE := ccpdGFE
		GW3->GW3_TES := cTes
		GW3->GW3_CONTA := cConta
		GW3->GW3_ITEMCTA := cItemCta
		GW3->GW3_CC := cCC
		MsUnlock("GW3")
		lDlg := .F.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA065VAL

@author Marcelo R. Ferrari
@since 23/10/14
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA065VAL( cConta, cItemCta, cCC, cTes, cPritDF )
	Local cPr := GW3->GW3_PRITDF

	If AllTrim(cPritDF) == AllTrim( cPr )
		Return .T.
	EndIf

	If !lDlg  //Quando o campo GW3_PRITDF é atualizado atravé do DIALOG então não deve passar pelo gatilho
		cConta		:= GFE065GAT( "1", "2", cPritDF )
		cItemCta	:= GFE065GAT( "2", "2", cPritDF )
		cCC			:= GFE065GAT( "3", "2", cPritDF )
		cTes		:= GFE065GAT( "4", "2", cPritDF )
	EndIf
Return .T.

//Função do Gatilho do campo Produto Protheus (GW3_PRITDF)
Function GFE065GAT(cCampo, cTipo, cPritDF)

	Local cConta    := ""
	Local cItemcta  := ""
	Local cCC       := ""
	Local cTes      := ""
	Local cRet      := ""
	Local cPrtDf    := ""
	Default cTipo   := "1"
	Default cPritDF := ""

	If cTipo == "1"
		cPrtDf := M->GW3_PRITDF
	ElseIf cTipo == "2"
		cPrtDf := cPritDF
	EndIf

	SB1->(DbSetOrder(1)) // B1_FILIAL+B1_COD
	If SB1->(DbSeek(xFilial('SB1')+cPrtDf))
		cConta   := SB1->B1_CONTA
		cItemCta := SB1->B1_ITEMCC
		cCC      := SB1->B1_CC
		cTes     := SB1->B1_TE
	EndIf

	If cCampo = "1"
		cRet := cConta
	ElseIf cCampo = "2"
		cRet := cItemCta
	ElseIf cCampo == "3"
		cRet := cCC
	ElseIf cCampo =="4"
		//Verifica os parametros de buscar a TES automático
		if ctes != ""
			cRet := cTes
		else
			//a TES fica em branco pois irá gerar o valor na INTEGRAÇÃO.
			cTes := ""
		EndIF
	Else
		cRet := ""
	EndIf

Return (cRet)

Static Function GFE065VCPO(nOpc, lGrava, aVlrs, lPerg)

	//Verifica se os campos estão informados
	Local lRet     := .F.
	Local cPritDF  := Iif(!Empty(GW3->GW3_PRITDF),GW3->GW3_PRITDF,SuperGetMV("MV_PRITDF", .F.))
	Local lIntProt := SuperGetMV("MV_ERPGFE", .F.)
	Local cCpdGFE  := SuperGetMV("MV_CPDGFE", .F.)
	Local bBlock   := {|| .T.}

	Default aVlrs := {}
	Default lPerg := .T.

	// Só deve fazer a pergunta caso o parâmetro MV_TESGFE
	// for igual a 2 = Informado usuário
	If lPerg .And. (SuperGetMV("MV_TESGFE", .F., "1") == '2')
		bBlock := {|| MsgYesNo( "Deseja utilizar os dados do produto informados no parâmetro do GFE?", "Confirmação Dados do Produto" )}
	EndIf

	If ( lIntProt == "2" ) .And. ( (nOpc == "1") .Or. (nOpc == "2") )
		If ( Empty(GW3->GW3_TES) .Or. Empty(GW3->GW3_CPDGFE) .Or. Empty(GW3->GW3_PRITDF) .Or.;
		Empty(GW3->GW3_CONTA) .Or. Empty(GW3->GW3_ITEMCTA) .Or. Empty(GW3->GW3_CC) )

			If Eval(bBlock)
				If lGrava
					RecLock("GW3",.F.)
					GW3->GW3_CPDGFE  := cCpdGFE
					GW3->GW3_PRITDF  := cPritDF
					GW3->GW3_CONTA   := Iif(!Empty(GW3->GW3_CONTA)  ,GW3->GW3_CONTA  ,GFE065GAT( "1", "2", cPritDF ))
					GW3->GW3_ITEMCTA := Iif(!Empty(GW3->GW3_ITEMCTA),GW3->GW3_ITEMCTA,GFE065GAT( "2", "2", cPritDF ))
					GW3->GW3_CC      := Iif(!Empty(GW3->GW3_CC)     ,GW3->GW3_CC     ,GFE065GAT( "3", "2", cPritDF ))
					GW3->GW3_TES     := Iif(!Empty(GW3->GW3_TES)    ,GW3->GW3_TES    ,GFE065GAT( "4", "2", cPritDF ))
					MsUnlock("GW3")
				Else
					aAdd( aVlrs, cCpdGFE )
					aAdd( aVlrs, cPritDF )
					aAdd( aVlrs, Iif(!Empty(GW3->GW3_CONTA)  ,GW3->GW3_CONTA  ,GFE065GAT( "1", "2", cPritDF )) )
					aAdd( aVlrs, Iif(!Empty(GW3->GW3_ITEMCTA),GW3->GW3_ITEMCTA,GFE065GAT( "2", "2", cPritDF )) )
					aAdd( aVlrs, Iif(!Empty(GW3->GW3_CC)     ,GW3->GW3_CC     ,GFE065GAT( "3", "2", cPritDF )) )
					aAdd( aVlrs, Iif(!Empty(GW3->GW3_TES)    ,GW3->GW3_TES    ,GFE065GAT( "4", "2", cPritDF )) )
				EndIf
				lRet := .T.
			EndIf
		Else
			lRet := .T.
		End IF
	End If

Return (lRet)

/** {Protheus.doc} GFEA065INP
Valida se campos disponibilizados no IRMVAR301 estão criados
*/
Function GFEA065INP()
	Local lRet := .F.

	dbSelectArea("GW3")

	If GW3->(FieldPos("GW3_TES")) > 0
		lRet := .T.
	EndIf

	Return lRet

	//-------------------------------------------------------------------
	/*/{Protheus.doc} GFE065TES()

	@author Marcelo R. Ferrari
	@since 23/10/14
	@version 1.0
	/*/
//-------------------------------------------------------------------
Function GFE065TES(cTes, cTpImp, cTrbImp, cCrdIcm, cCrdPc, aForLoj)
	Local cOper    := ""

	Do Case
		Case cTpImp == "1" //"1=ICMS"
		Do Case

			Case cTrbImp == "2" .And. cCrdPc == "1" //"2=ISENTO" .And. "1=Sim"

			cOper := "T2"

			Case cTrbImp == "2" .And. cCrdPc == "2" //"2=ISENTO" .And. "2=Não"

			cOper := "T6"

			Case cTrbImp == "3" .And. cCrdIcm == "1"//"3=SUBS. TRIB. Credito ICMS = Sim"

			cOper := "T3"

			Case cTrbImp == "3" .And. cCrdIcm == "2"//"3=SUBS. TRIB. Credito ICMS = Não"

			cOper := "T5"

			Case cTrbImp == "1" .And. cCrdPc == "2"  //"1=TRIBUTADO" .And. "2=NAO"

			cOper := "T7"

			Case cTrbImp == "1" .And. cCrdIcm == "2"  //"1=TRIBUTADO" .And. "2=NAO"


			cOper := "T8"

			Case cTrbImp == "6" //"6=OUTROS"

			cOper := "T8"
		EndCase

		Case cTpImp == "2" //"2=ISS"

		cOper := "T4"
	EndCase

	If Empty(cOper)
		cOper := "T1"
	EndIf

	dbSelectArea("SFM")
	SFM->(dbSetOrder(1))
	SFM->(dbSeek(xFilial("SFM")+cOper))
	While !Eof() .AND. SFM->FM_TIPO == cOper
		If aForLoj[1] == SFM->FM_FORNECE .AND. aForLoj[2] == SFM->FM_LOJAFOR
			cTes := SFM->FM_TE
			Exit
		EndIf

		/*Se não encontrar uma TES específica para o transportador,
		utiliza uma que esteja com os campos em branco
		"FM_FORNECE" e "FM_LOJAFOR"*/

		If Empty(SFM->FM_FORNECE) .AND. Empty(SFM->FM_LOJAFOR)
			cTes := SFM->FM_TE
		EndIf
		SFM->(dbSkip())
	EndDo

	cOperPE := cOper

Return cTes


Function GFEA065NPR( cTipo )
	Local cRet := SuperGetMV("MV_PRITDF",.F.,TamSX3("B1_COD")[1])
	Local cPritDFa := ""

	If cTipo = 1
		cPritDFA := M->GW3_PRITDF
	Else
		cPritDFa := GW3->GW3_PRITDF
	EndIf

	If !Empty(cPritDFa)
		cRet := cPritDFa
	EndIf

Return cRet
/*----------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA065VFIX
Valida se o compatibilizador de base GFEFIX18 foi executado.  
A execução do compatibilizador garante que os cálculos e documentos de frete estão devidamente associados.

@sample
GFEA065VFIX()

@author Amanda Rosa Vieira
@since 13/07/2016
@version 1.0
------------------------------------------------------------------------------------------------------*/
Function GFEA065VFIX()
	
	dbSelectArea("GW0")
	
	cFilGW0 := Space(Len(xFilial("GW0")))	
	cTabela := PadR("GFEUFIX", TamSX3("GW0_TABELA")[1])
	cTabUpd := PadR("GFEUMAN", TamSX3("GW0_TABELA")[1])
	cFun    := PadR("GFEFIX18", TamSX3("GW0_CHAVE")[1])
	
	dbSelectArea("GW0")
	GW0->( dbSetOrder(1) )
	If !GW0->(dbSeek(cFilGW0+cTabela+cFun))
		Return .F.
	EndIf
Return .T.