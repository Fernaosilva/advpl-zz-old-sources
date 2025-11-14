#INCLUDE "GFEC065.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEC065
Consulta de Documentos de Frete                                                                                              
Uso Genérico.

@sample
GFEC065()

@author Fabiane Schulze
@since 21/05/2010
@version 1.0
--------------------------------------------------------------------------------------------------/*/

Function GFEC065()
	Local oBrowse
	Private cTTRELAT
	Public lFlagMov   := .F.
	Public cCdEspGw3  := ""
	Public cEmisDfGW3 := ""
	Public cSerDfGw3  := ""
	Public nNrDfGw3   := 0
	Public dDtEmisGw3
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GW3")										// Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEC065")								// Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0001)	// Descrição do browse    //"Consulta de Documentos de Frete"
	
	oBrowse:AddLegend("GW3_SIT=='1'", "WHITE", STR0002) //"Recebido"
	oBrowse:AddLegend("GW3_SIT=='2'", "RED",   STR0003) //"Bloqueado"
	oBrowse:AddLegend("GW3_SIT=='3'", "BLUE",  STR0004) //"Aprovado pelo Sistema"
	oBrowse:AddLegend("GW3_SIT=='4'", "GREEN", STR0005)	//"Aprovado pelo Usuário"
	
	oBrowse:Activate()
Return(Nil)

//-------------------------------------------------------------------

Static Function MenuDef()
	Local aRotina := {}   
	
	ADD OPTION aRotina TITLE STR0006 ACTION "AxPesqui"        OPERATION 1 ACCESS 0 //"Pesquisar" //"Pesquisar"
	ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.GFEC065" OPERATION 2 ACCESS 0 //"Visualizar" //"Visualizar"
	ADD OPTION aRotina TITLE STR0008 ACTION "GFEA066AP(.F.)"  OPERATION 4 ACCESS 0 //"Conferencia" //"Conferencia"
	ADD OPTION aRotina TITLE STR0009 ACTION "VIEWDEF.GFEC065" OPERATION 8 ACCESS 0 //"Imprimir" //"Imprimir"
	
Return aRotina

//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStructGW3 := FWFormStruct(1, "GW3")
Local oStructGW4 := FWFormStruct(1, "GW4")
Local oStructGWA := FWFormStruct(1, "GWA")

oModel := MPFormModel():New("GFEC065",,,, /*bCancel*/)

oStructGW3:AddField (STR0044, STR0044, "GW3_PCPIS" , "N", 12, 2/*nDECIMAL*/, /*bVALID*/, {||.F.}/*bWHEN*/, /*@aVALUES*/, .F., {||GetNewPar('MV_PCPIS' ,0)}/*bINIT*/, .F./*lKEY*/, /*lNOUPD*/, .T./*lVIRTUAL*/) //"Aliquota PIS"
oStructGW3:AddField (STR0045, STR0045, "GW3_PCCOFI", "N", 12, 2/*nDECIMAL*/, /*bVALID*/, {||.F.}/*bWHEN*/, /*@aVALUES*/, .F., {||GetNewPar('MV_PCCOFI',0)}/*bINIT*/, .F./*lKEY*/, /*lNOUPD*/, .T./*lVIRTUAL*/) //"Aliquota COFINS"

oModel:AddFields("GFEC065_GW3", Nil, oStructGW3, /*bPre*/ ,/**/,/*bLoad*/)
oModel:SetPrimaryKey({"GW3_FILIAL", "GW3_CDESP", "GW3_EMISDF", "GW3_SERDF", "GW3_NRDF", "GW3_DTEMIS"})

oModel:AddGrid("GFEC065_GW4","GFEC065_GW3", oStructGW4,,, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:SetRelation("GFEC065_GW4",{{"GW4_FILIAL","xFilial('GW4')"},{"GW4_CDESP","GW3_CDESP"},{"GW4_EMISDF","GW3_EMISDF"},{"GW4_SERDF","GW3_SERDF"},{"GW4_NRDF","GW3_NRDF"},{"GW4_DTEMIS","GW3_DTEMIS"}},"GW4_FILIAL+GW4_CDESP+GW4_EMISDF+GW4_SERDF+GW4_NRDF+GW4_DTEMIS")

oModel:AddGrid("GFEC065_GWA","GFEC065_GW3", oStructGWA,,, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:SetRelation("GFEC065_GWA",{{"GWA_FILIAL","xFilial('GWA')"},{"GWA_TPDOC","'2'"},{"GWA_CDESP","GW3_CDESP"},{"GWA_CDEMIT","GW3_EMISDF"},{"GWA_SERIE","GW3_SERDF"},{"GWA_NRDOC","GW3_NRDF"},{"GWA_DTEMIS","GW3_DTEMIS"}},"GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+GWA_DTEMIS")

Return oModel 
                            
Static Function ViewDef()
Local oModel := FWLoadModel("GFEC065")
Local oView := Nil
Local oStructGW3 := FWFormStruct(2,"GW3")
Local oStructGW4 := FWFormStruct(2,"GW4")
Local oStructGWA := FWFormStruct(2,"GWA")
Local lCpoTES := GFEA065INP()

oView := FWFormView():New()
oView:SetModel(oModel)

oStructGW3:AddField("GW3_PCPIS" , AllTrim(Str(Val(oStructGW3:GetFields()[AScan(oStructGW3:GetFields(), {|x| x[1] == "GW3_BASPIS"})][2]) + 1)), STR0044, "", {STR0044}, "N", "@E 999,999,999.99", /*bPICTVAR*/, /*cLOOKUP*/, /*lCANCHANGE*/, "1"/*cFOLDER*/, "GrpImp"/*cGRUP*/, /*@aCOMBOVALUES*/, /*nMAXLENCOMBO*/, " ", .T./*lVIRTUAL*/, /*cPICTVAR*/, /*lINSERTLIN*/) // "Aliquota PIS"
oStructGW3:AddField("GW3_PCCOFI", AllTrim(Str(Val(oStructGW3:GetFields()[AScan(oStructGW3:GetFields(), {|x| x[1] == "GW3_BASCOF"})][2]) + 1)), STR0045, "", {STR0045}, "N", "@E 999,999,999.99", /*bPICTVAR*/, /*cLOOKUP*/, /*lCANCHANGE*/, "1"/*cFOLDER*/, "GrpImp"/*cGRUP*/, /*@aCOMBOVALUES*/, /*nMAXLENCOMBO*/, " ", .T./*lVIRTUAL*/, /*cPICTVAR*/, /*lINSERTLIN*/) // "Aliquota COFINS"

oStructGW3:RemoveField("GW3_DSOFUM")
oStructGW3:RemoveField("GW3_DSOFCF")
oStructGW3:RemoveField("GW3_DSOFCT")
oStructGW3:RemoveField("GW3_DSOFCS")

oView:AddField( "GFEC065_GW3" , oStructGW3 )

oStructGW4:RemoveField("GW4_FILIAL")
oStructGW4:RemoveField("GW4_CDESP")
oStructGW4:RemoveField("GW4_EMISDF")
oStructGW4:RemoveField("GW4_SERDF")
oStructGW4:RemoveField("GW4_NRDF")
oStructGW4:RemoveField("GW4_DTEMIS")

oView:AddGrid( "GFEC065_GW4" , oStructGW4)

oStructGWA:RemoveField("GWA_TPDOC")
oStructGWA:RemoveField("GWA_CDESP")
oStructGWA:RemoveField("GWA_CDEMIT")
oStructGWA:RemoveField("GWA_NMEMIT")
oStructGWA:RemoveField("GWA_SERIE")
oStructGWA:RemoveField("GWA_NRDOC")
oStructGWA:RemoveField("GWA_DTEMIS")
oView:AddGrid( "GFEC065_GWA" , oStructGWA) 

oStructGW3:AddGroup("GrpId" , STR0035, "1", 2) // "Identificação"
oStructGW3:AddGroup("GrpOri", STR0036, "1", 2) // "Origem/Destino"
oStructGW3:AddGroup("GrpVal", STR0037, "1", 2) // "Valores"
oStructGW3:AddGroup("GrpDtC", STR0038, "1", 2) // "Dados da Carga"
oStructGW3:AddGroup("GrpImp", STR0039, "1", 2) // "Impostos"
oStructGW3:AddGroup("GrpCom", STR0040, "1", 2) // "Complementos"

If lCpoTES
	oStructGW3:AddGroup("GrpInt"	,	"Geral"	, "2", 2) // "Geral"
	oStructGW3:AddGroup("GrpDS"		, 	"Datasul"	, "2", 2) // "Datasul"
		
	if SuperGetMv("MV_ERPGFE", .F., "2") == "2" 		
		oStructGW3:AddGroup("GrpProt"	,	"Protheus"	, "2", 2) // "Protheus"
	EndIf

	oStructGW3:AddGroup("GrpCsg", STR0041, "5", 2) // "Consignatário"
	oStructGW3:AddGroup("GrpDFO", STR0042, "5", 2) // "Documento de Frete de Origem"
Else
	oStructGW3:AddGroup("GrpCsg", STR0041, "4", 2) // "Consignatário"
	oStructGW3:AddGroup("GrpDFO", STR0042, "4", 2) // "Documento de Frete de Origem"
	oStructGW3:AddGroup("GrpInt", STR0043, "4", 2) // "Integrações"			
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

oStructGW3:SetProperty("GW3_DSOFIT", MVC_VIEW_GROUP_NUMBER, "GrpInt")

oStructGW3:SetProperty("GW3_PRITDF", MVC_VIEW_GROUP_NUMBER, "GrpInt")

	If lCpoTES  
		oStructGW3:SetProperty("GW3_DSOFIT", MVC_VIEW_GROUP_NUMBER, "GrpDS")
		oStructGW3:SetProperty("GW3_PRITDF", MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_CPDGFE", MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_TES",    MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_CONTA",  MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_ITEMCT", MVC_VIEW_GROUP_NUMBER, "GrpProt")
		oStructGW3:SetProperty("GW3_CC",	  MVC_VIEW_GROUP_NUMBER, "GrpProt")
	Else
		oStructGW3:SetProperty("GW3_PRITDF", MVC_VIEW_GROUP_NUMBER, "GrpInt")
		oStructGW3:SetProperty("GW3_DSOFIT", MVC_VIEW_GROUP_NUMBER, "GrpInt")
		oStructGW3:SetProperty("GW3_ACINT" , MVC_VIEW_GROUP_NUMBER, "GrpInt")
	EndIf		
	
	if SuperGetMv("MV_ERPGFE", .F., "2") == "1" .and. lCpoTES
		oStructGW3:RemoveField("GW3_PRITDF")
		oStructGW3:RemoveField("GW3_TES")
		oStructGW3:RemoveField("GW3_CONTA")
		oStructGW3:RemoveField("GW3_ITEMCT")
		oStructGW3:RemoveField("GW3_CC")
		oStructGW3:RemoveField("GW3_CPDGFE")		
	endif	

oView:CreateHorizontalBox( "MASTER" , 55)
oView:CreateHorizontalBox( "DETAIL" , 45 )  

oView:CreateFolder("IDFOLDER","DETAIL")
oView:AddSheet("IDFOLDER","IDSHEET01",STR0019) //"Documentos de Carga"
oView:AddSheet("IDFOLDER","IDSHEET02","Lançamentos Contábeis"/*STR0034*/) //"Movimentos Contábeis"

oView:CreateHorizontalBox("EMBAIXOESQ", 100,,,"IDFOLDER","IDSHEET01")
oView:CreateHorizontalBox("EMBAIXODIR", 100,,,"IDFOLDER","IDSHEET02")

oView:SetOwnerView("GFEC065_GW3", "MASTER"    )
oView:SetOwnerView("GFEC065_GW4", "EMBAIXOESQ")
oView:SetOwnerView("GFEC065_GWA", "EMBAIXODIR") 
    
oView:AddUserButton("Cons. Doc. Carga", "MAGIC_BMP", {|oView| GFEC065CDC(oView)}, ) 
Return oView
//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEC065CDC
Consulta de Doc. Carga
Generico

@author Ana Claudia da Silva	
@since 07/03/2014
@version 1.0
/*///------------------------------------------------------------------------------------------------

Function GFEC065CDC(oView)
	
	Local oModel		:= oView:GetModel()
	Local oModelGW4 	:= oModel:GetModel("GFEC065_GW4")
	Local nLine		:= oModelGW4:GetLine()

	dbSelectArea("GW4")
	GW4->( dbSetOrder(2) )
	If GW4->( dbSeek(xFilial("GW4") + FWFldGet("GW4_EMISDC", nLine) + FWFldGet("GW4_SERDC", nLine) + FWFldGet("GW4_NRDC", nLine) + FWFldGet("GW4_TPDC", nLine)) )

		dbSelectArea("GW1")
		GW1->( dbSetOrder(1) )
		IF GW1->( dbSeek(xFilial("GW1") + GW4->GW4_TPDC + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC) )	
			FWExecView("Visualiza", "GFEC040", 1,,{|| .T.})
		Else 
			MsgInfo("Não existe Documento de Carga relacionado ao Documento de Frete.")		
		EndIf
		
	Endif 
Return
