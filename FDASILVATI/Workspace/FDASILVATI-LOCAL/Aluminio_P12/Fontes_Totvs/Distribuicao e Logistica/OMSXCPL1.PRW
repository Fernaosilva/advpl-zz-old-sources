#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "OMSXCPL1.CH"

/*{Protheus.doc} OMSXCPL1

Função que cria uma tela aonde se pode ser incluidos ou alterados os parametros que existem na base
Baseado OMSXCPL1
@author Siegklenes.Beulke
@since 30/09/2015
@version 1.0

*/

// Array de array {Serviço do webservice,método de inclusão, método de atualização, método de exclusão,xmlnamespace

//#DEFINE CPL_SERVICE 1
//#DEFINE CPL_INSERT 2
//#DEFINE CPL_UPDATE 3
//#DEFINE CPL_DELETE 4
//#DEFINE CPL_XMLINS 5
//#DEFINE CPL_TABELA 6

//
Static aListaOMSX := {{"FreightRuleAcquisitionService",/*Não utilizado*/ ,/*Não utilizado*/ ,/*Não utilizado*/ ,/*Não utilizado*/,"GVA"},; // Regras de frete
						 {"VehicleAcquisitionService"            ,"createVehicles"       ,"updateVehicles"       ,               ,"vehicle"       , "DUT"},;        // Veículos
						 {"ProductAcquisitionService"            ,"createProducts"       ,"updateProducts"       ,               ,"product"       , "SB1"},;        // Produtos
						 {"LocalityAcquisitionService"           ,"createLocalities"     ,"updateLocalities"     ,               ,"locality"      , "SA1,DUL,DUE,SM0"},;        // Locais(Clientes e Solicitantes) 
						 {"CarrierAcquisitionService"            ,"createCarriers"       ,"updateCarriers"       ,               ,"carrier"       , "SA2, SA4"},;        // Transportadores
						 {"OrderAcquisitionService"              ,"createOrders"         ,"createOrders"         ,"deleteOrders" ,"order"         , "DT6,DUD, SC5, SC6, SC9, SB1, SB5"},;			// Pedido, dud somente para exclusão.
						 {"UnblockReleasedTripAcquisitionService","doUnblockReleasedTrip","doUnblockReleasedTrip",               ,"unblockRelTrip", "DJZ,DAK,DAI"};
						 }
						 

Function OMSXCPL1()

	AjustaSX6()

	FWExecView(STR0001, 'OMSXCPL1', 3, , {|| .T. } ) // "Parâmetros integração"
Return NIL

//-------------------------------------------------------------------

Static Function ModelDef()

	Local oModel  := Nil
	Local oStruct := FWFormModelStruct():New()
	Local aCampos
	Local nCont
	Local bVldRota1 := "Vazio() .Or. (ExistCpo('DA8',PadR(M->MV_CPLROT1,Len(DTQ->DTQ_ROTA))) .And. OMSXCPL1VR('1',M->MV_CPLROT1))"
	Local bVldRota2 := "Vazio() .Or. (ExistCpo('DA8',PadR(M->MV_CPLROT2,Len(DTQ->DTQ_ROTA))) .And. OMSXCPL1VR('2',M->MV_CPLROT2))"
	Local bVldRota3 := "Vazio() .Or. (ExistCpo('DA8',PadR(M->MV_CPLROT3,Len(DTQ->DTQ_ROTA))) .And. OMSXCPL1VR('3',M->MV_CPLROT3))"
	Local cDsSerTms1 := ""
	Local cDsSerTms2 := ""
	Local cDsSerTms3 := ""
	Private cSerTms
	
	dbSelectArea("DTQ")
	
	cSerTms := "1"
	cDsSerTms1 := AllTrim( TmsValField('cSerTms',.F.) )
	cSerTms := "2"
	cDsSerTms2 := AllTrim( TmsValField('cSerTms',.F.) )
	cSerTms := "3"
	cDsSerTms3 := AllTrim( TmsValField('cSerTms',.F.) )
	
	bVldRota1 := FwBuildFeature(1,bVldRota1)
	bVldRota2 := FwBuildFeature(1,bVldRota2)
	bVldRota3 := FwBuildFeature(1,bVldRota3)

	aCampos:= { ;
	{"MV_CPLINT" , STR0037				, "C",	01	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLINT",.F.,"2") }, },; // "Integração Cockpit Logístico?" ## "1=Sim" ## "2=Não"
	{"MV_CPLLVA" , STR0038				, "C",	1	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLLVA",.F.,"2")}, },; // "Liberação automatica da viagem?" ## "1=Sim" ## "2=Não"
	{"MV_CPLURL" , STR0039				, "C",	255	, 0,,								,{|| SuperGetMv("MV_CPLURL",.F.,"") }, },; // "Endereço WebService"
	{"MV_CPLREG" , STR0040				, "C",	255	, 0,,								,{|| SuperGetMv("MV_CPLREG",.F.,"") }, },; // "Regional"
	{"MV_CPLEMB" , STR0041				, "C",	255	, 0,,								,{|| SuperGetMv("MV_CPLEMB",.F.,"") }, },; // "Embarcador"
	{"MV_CPLINV" , STR0042				, "C",	255	, 0,,								,{|| SuperGetMv("MV_CPLINV",.F.,"") }, },; // "Invólucro Padrão"
	{"MV_CPLIDS" , STR0043				, "C",	255	, 0,,								,{|| SuperGetMv("MV_CPLIDS",.F.,"") }, },; // 'Origem dos Dados'
	{"MV_CPLCLI" , STR0044				, "C",	1	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLCLI",.F.,"2") }, },; // 'Integrar Clientes On Line?' ## "1=Sim" ## "2=Não"
	{"MV_CPLFOR" , STR0045				, "C",	1	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLFOR",.F.,"2") }, },; // 'Integrar Fornecedores On Line?' ## "1=Sim" ## "2=Não"
	{"MV_CPLTRA" , STR0046				, "C",	1	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLTRA",.F.,"2") }, },; // 'Integrar Transportadora On Line?' ## "1=Sim" ## "2=Não"
	{"MV_CPLPRO" , STR0047				, "C",	1	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLPRO",.F.,"2") }, },; // 'Integrar Produtos On Line?' ## "1=Sim" ## "2=Não"
	{"MV_CPLTPV" , STR0048				, "C",	1	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLTPV",.F.,"2") }, },; // 'Integrar Tipos de Veículo On Line?' ## "1=Sim" ## "2=Não"
	{"MV_CPLTVO",  STR0061              , "C",  1   , 0,,{STR0075,STR0076}          ,{|| SuperGetMv("MV_CPLTVO",.F.,"2") }, },; // 'Tipo Veículo Otimização?' ## "Impedir" ## "Alertar"
	{"MV_CPLUAUT", STR0079              , "C",  255 , 0,,                           ,{|| SuperGetMv("MV_CPLUAUT",.F.," ")}, },; // "Endereço do webservice de autenticação"
	{"MV_USRCPL",  STR0083              , "C",  255 , 0,,                           ,{|| SuperGetMv("MV_USRCPL",.F.," ") }, },;  // "Usuário de autenticação do webservice" 
	{"MV_PSWCPL",  STR0084              , "C",  255 , 0,,                           ,{|| SuperGetMv("MV_PSWCPL",.F.," ") }, },;  // "Senha de autenticação do webservice" 
	{"MV_EXPTOK",  STR0082              , "N",  2   , 0,,                           ,{|| SuperGetMv("MV_EXPTOK",.F.,24)  }, },;  // "Quantidade de horas para considerar que um token expirou" default 24
	{"MV_CPLSOL" , STR0049				, "C",	1	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLSOL",.F.,"2") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Integrar Solicitantes On Line?' ## "1=Sim" ## "2=Não"
	{"MV_CPLSOE" , STR0050				, "C",	1	, 0,,{STR0066,STR0067}			,{|| SuperGetMv("MV_CPLSOE",.F.,"2") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Integrar Endereços de Solicitantes On Line?' ## "1=Sim" ## "2=Não"
	{"MV_CPLCAT" , STR0051				, "C",	1	, 0,,{STR0068,STR0069}			,{|| SuperGetMv("MV_CPLCAT",.F.,"2") }, },; // 'Categoria de Produto?' ## "1=Grupo Produto" ## "2=Padrão Cockpit"
	{"MV_CPLTP1" , STR0052 + cDsSerTms1, "C",	255	, 0,,								,{|| SuperGetMv("MV_CPLTP1",.F.,"") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Tipo Pedido '
	{"MV_CPLTP2" , STR0052 + cDsSerTms2, "C",	255	, 0,,								,{|| SuperGetMv("MV_CPLTP2",.F.,"") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Tipo Pedido '
	{"MV_CPLTP3" , STR0052 + cDsSerTms3, "C",	255	, 0,,								,{|| SuperGetMv("MV_CPLTP3",.F.,"") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Tipo Pedido '
	{"MV_CPLMAL" , STR0053				, "C",	255	, 0,,                			,{|| SuperGetMv("MV_CPLMAL",.F.,"") }, },; // 'E-mail administrador'
	{"MV_CPLAUT" , STR0054				, "C",	1	, 0,,{STR0070,STR0071}			,{|| SuperGetMv("MV_CPLAUT",.F.,"2")}, },;// 'Geração das viagens' ## "1=Automático" ## "2=Manual"
	{"MV_CPLROT1", STR0055 + cDsSerTms1, "C",	Len(DTQ->DTQ_ROTA), 0,bVldRota1,   ,{|| SuperGetMv("MV_CPLROT1",.F.,"") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Rota genérica das viagens de '
	{"MV_CPLROT2", STR0055 + cDsSerTms2, "C",	Len(DTQ->DTQ_ROTA), 0,bVldRota2,	,{|| SuperGetMv("MV_CPLROT2",.F.,"") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Rota genérica das viagens de '
	{"MV_CPLROT3", STR0055 + cDsSerTms3, "C",	Len(DTQ->DTQ_ROTA), 0,bVldRota3,   ,{|| SuperGetMv("MV_CPLROT3",.F.,"") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Rota genérica das viagens de '
	{"MV_CPLSTP" , STR0056				, "C", 1	, 0,, {STR0066,STR0067}			,{|| SuperGetMv("MV_CPLSTP",.F.,"2") }, {||FwFldGet("MV_CPLINT") == '1'}},; // 'Integração suspensa?' ## "1=Sim" ## "2=Não"
	{"MV_CPLENT" , STR0057				, "C", 1	, 0,, {STR0066,STR0067}			,{|| SuperGetMv("MV_CPLENT",.F.,"2") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Considerar entregar em vez de transferir' ## "1=Sim" ## "2=Não"
	{"MV_CPLVRT" , STR0058				, "C", 1	, 0,, {STR0072,STR0073,STR0074}	,{|| SuperGetMv("MV_CPLVRT",.F.,"1") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.}},; // 'Permite gerar viagens com rotas incompatíveis' ## "1=Sempre" ## "2=Nunca" ## "3=Somente manual"
	{"MV_CPLEX"  , STR0059				, "C", 1	, 0,, {STR0066,STR0067}			,{|| SuperGetMv("MV_CPLEX",.F.,"2")  }, },; // 'Integrar Localidades do Exterior?' ## "1=Sim" ## "2=Não"
	{"MV_CPLDBG" , STR0060				, "C", 1	, 0,, {STR0066,STR0067}			,{|| SuperGetMv("MV_CPLDBG",.F.,"2") }, },; // 'Modo Debug?' ## "1=Sim" ## "2=Não"
	{"MV_CPLTVO" , STR0061				, "C", 1	, 0,, {STR0075,STR0076}			,{|| SuperGetMv("MV_CPLTVO",.F.,"1") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.} },; // 'Tipo Veículo Otimização?' ## "1=Impedir" ## "2=Alertar"
	{"MV_CPLCTG" , STR0062				, "C", 1	, 0,, {STR0075,STR0077,STR0078}	,{|| SuperGetMv("MV_CPLCTG",.F.,"1") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.} },; // 'Intervenção Otimização?' ## "1=Impedir" ## "2=Permitir Usuários" ## "3=Alertar"
	{"MV_CPLLUS" , STR0063				, "C", 255	, 0,,								,{|| SuperGetMv("MV_CPLLUS",.F.,"")  }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T. .And. FwFldGet("MV_CPLCTG") == "2"} },; // 'Usuários com Permissão de intervenção'
	{"MV_CPLEST" , STR0064				, "C", 1	, 0,, {STR0075,STR0076}			,{|| SuperGetMv("MV_CPLEST",.F.,"1") }, {||SuperGetMv("MV_INTTMS",.F.,.F.) == .T.} },; // 'Ação Estorno ?' ## "1=Impedir" ## "2=Alertar"
	{"MV_CPLLOG" , STR0065				, "C", 255	, 0,,								,{|| SuperGetMv("MV_CPLLOG",.F.,"\system\") },}; // 'Caminho da pasta de mensagens'
}
	
	For nCont := 1 To Len(aCampos)
		oStruct:AddField(aCampos[nCont][2], aCampos[nCont][2], aCampos[nCont][1],aCampos[nCont][3],aCampos[nCont][4],aCampos[nCont][5],aCampos[nCont][6],aCampos[nCont][9],aCampos[nCont][7]/*@aVALUES*/,.F./*lOBRIG*/,aCampos[nCont][8]/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	Next

	oModel := MPFormModel():New("OMSXCPL1", /*bPre*/, {|oModel| OMSXCPLVLD(oModel)}/*bPost*/, {|oModel|OMSXCPLCOM(oModel)} /*bCommit*/, /*bCancel*/)
	oModel:AddFields("OMSXCPL1_01", Nil,oStruct , /*bPre*/, /*bPost*/, /*bLoad*/)
	oModel:SetDescription(STR0002) // "Parâmetros Cockpit"
	oModel:GetModel("OMSXCPL1_01"):SetDescription(STR0002) // "Parâmetros Cockpit"
	oModel:SetPrimaryKey({"MV_CPLINT"})

Return oModel

//------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oView   := Nil
	Local oStruct := FWFormViewStruct():New()
	Local oModel  := FWLoadModel("OMSXCPL1")
	Local aCampos
	Local aFolder
	Local nCont
	
	Local cDsSerTms1 := ""
	Local cDsSerTms2 := ""
	Local cDsSerTms3 := ""
	Private cSerTms
	
	
	cSerTms := "1"
	cDsSerTms1 := AllTrim( TmsValField('cSerTms',.F.) )
	cSerTms := "2"
	cDsSerTms2 := AllTrim( TmsValField('cSerTms',.F.) )
	cSerTms := "3"
	cDsSerTms3 := AllTrim( TmsValField('cSerTms',.F.) )

	aFolder := {	{"Integ"	,STR0003	},; // "Geral"
					{"Tms"		,"SIGATMS"  }}
    
    If nModulo == 39
         aFolder := {	{"Integ"	,STR0003	},; // "Geral"
							{"Oms"		,"SIGAOMS"	}}
    EndIf
    
	For nCont := 1 to Len(aFolder)
		oStruct:AddFolder(aFolder[nCont][1],aFolder[nCont][2])
	Next nCont

	oStruct:AddGroup("GpGeral"  , STR0004, "Integ", 2) // "Integração"
	oStruct:AddGroup("GpTmsGeral",STR0004, "Tms"  , 2) // "Integração"
	oStruct:AddGroup("GpCom"   	, STR0005, "Integ", 2) // "Parâmetros de conexão"
	oStruct:AddGroup("GpInf" 	, STR0006, "Integ", 2) // "Parâmetros de cadastros"
	oStruct:AddGroup("GpDoc" 	, STR0007, "Integ", 2) // "Parâmetros de documentos"
	oStruct:AddGroup("GpTmsDoc" , STR0007, "Tms"  , 2) // "Parâmetros de documentos"
	oStruct:AddGroup("GpViag" 	, STR0008, "Tms"  , 2) // "Parâmetros de viagens"
	oStruct:AddGroup("GpDebug"  , STR0009, "Integ", 2) // "Parâmetros de depuração"
    oStruct:AddGroup("GpOmsGeral", STR0010, "Oms"  , 2) // "Parâmetros de liberação" 
	
	If nModulo == 39
	    aCampos :=  {;
	    {"MV_CPLINT", STR0037, "C",,, "Integ", "GpGeral"   , {STR0066,STR0067}, .T.},; // "Integração Cockpit Logístico?" ## "1=Sim" ## "2=Não"
	    {"MV_CPLLVA", STR0038, "C",,, "Oms"  , "GpOmsGeral", {STR0066,STR0067}, .T.},; // "Liberação automatica da viagem?" ## "1=Sim" ## "2=Não"
	    {"MV_CPLSTP", STR0056, "C",,, "Integ", "GpGeral"   , {STR0066,STR0067}, .T.},; // "Integração suspensa?" ## "1=Sim" ## "2=Não"
	    {"MV_CPLCLI", STR0044, "C",,, "Integ", "GpGeral"   , {STR0066,STR0067}, .T.},; // 'Integrar Clientes On Line?' ## "1=Sim" ## "2=Não"
	    {"MV_CPLFOR", STR0045, "C",,, "Integ", "GpGeral"   , {STR0066,STR0067}, .T.},; // 'Integrar Fornecedores On Line?' ## "1=Sim" ## "2=Não"
	    {"MV_CPLTRA", STR0046, "C",,, "Integ", "GpGeral"   , {STR0066,STR0067}, .T.},; // 'Integrar Transportadora On Line?' ## "1=Sim" ## "2=Não"
	    {"MV_CPLPRO", STR0047, "C",,, "Integ", "GpGeral"   , {STR0066,STR0067}, .T.},; // 'Integrar Produtos On Line?' ## "1=Sim" ## "2=Não"
	    {"MV_CPLTPV", STR0048, "C",,, "Integ", "GpGeral"   , {STR0066,STR0067}, .T.},; // 'Integrar Tipos de Veículo On Line?' ## "1=Sim" ## "2=Não"
	    {"MV_CPLTVO", STR0061, "C","@!",,"Integ","GpGeral",  {STR0075,STR0076}, .T.},; // 'Tipo Veículo Otimização?' ## "Impedir" ## "Alertar"
	    {"MV_CPLURL", STR0039, "C",,, "Integ", "GpCom"     ,                  , .T.},; // "Endereço WebService"
	    {"MV_CPLREG", STR0040, "C",,, "Integ", "GpInf"     ,                  , .T.},; // "Regional"
	    {"MV_CPLEMB", STR0041, "C",,, "Integ", "GpInf"     ,                  , .T.},; // "Embarcador"
	    {"MV_CPLCAT", STR0051, "C",,, "Integ", "GpInf"     , {STR0068,STR0069}, .T.},; // 'Categoria de Produto?' ## "1=Grupo Produto" ## "2=Padrão Cockpit"
	    {"MV_CPLINV", STR0042, "C",,, "Integ", "GpDoc"     ,                  , .T.},; // "Invólucro Padrão"
	    {"MV_CPLIDS", STR0043, "C",,, "Integ", "GpDoc"     ,                  , .T.},; // 'Origem dos Dados'
	    {"MV_CPLMAL", STR0053, "C",,, "Integ", "GpDebug"   ,                  , .T.},; // 'E-mail administrador'
	    {"MV_CPLDBG", STR0060, "C",,, "Integ", "GpDebug"   , {STR0066,STR0067}, .T.},; // 'Modo Debug?' ## "1=Sim" ## "2=Não"
	    {"MV_CPLLOG", STR0065, "C",,, "Integ", "GpDebug"   ,                  , .T.},; // 'Caminho da pasta de mensagens'
	    {"MV_CPLAUT", STR0054, "C",,, "Oms"  , "GpViag"    , {STR0070,STR0071}, .T.}} // 'Geração das viagens' ## "1=Automático" ## "2=Manual"
	Else
	    aCampos :=  {;
		{"MV_CPLINT", STR0037				, "C",,           , "Integ", "GpGeral"		, {STR0066,STR0067}, .T.},; // "Integração Cockpit Logístico?" ## "1=Sim" ## "2=Não"
		{"MV_CPLSTP", STR0056				, "C",,           , "Integ", "GpGeral"		, {STR0066,STR0067}, .T.},; // "Integração suspensa?" ## "1=Sim" ## "2=Não"
		{"MV_CPLEX" , STR0059		     	, "C",,           , "Integ", "GpGeral"		, {STR0066,STR0067}, .T.},; // "Integrar Localidades do Exterior?" ## "1=Sim" ## "2=Não"
		{"MV_CPLURL", STR0039				, "C",,           , "Integ", "GpCom"     	,                  , .T.},; // "Endereço WebService"
		{"MV_CPLMAL", STR0053				, "C",,           , "Integ", "GpDebug"		,                  , .T.},; // 'E-mail administrador'
		{"MV_CPLDBG", STR0060				, "C",,           , "Integ", "GpDebug"		, {STR0066,STR0067}, .T.},; // 'Modo Debug?' ## "1=Sim" ## "2=Não"
		{"MV_CPLLOG", STR0065				, "C",,           , "Integ", "GpDebug"    ,                  , .T.},; // 'Caminho da pasta de mensagens'
		{"MV_CPLCAT", STR0051				, "C",,           , "Integ", "GpInf"    	, {STR0068,STR0069}, .T.},; // 'Categoria de Produto?' ## "1=Grupo Produto" ## "2=Padrão Cockpit"
		{"MV_CPLINV", STR0042				, "C",,           , "Integ", "GpDoc"     	,                  , .T.},; // "Invólucro Padrão"
		{"MV_CPLIDS", STR0043				, "C",,           , "Integ", "GpDoc"     	,                  , .T.},; // 'Origem dos Dados'
		{"MV_CPLCLI", STR0044				, "C",,           , "Integ", "GpGeral"    , {STR0066,STR0067}, .T.},; // 'Integrar Clientes On Line?' ## "1=Sim" ## "2=Não"
		{"MV_CPLFOR", STR0045			   	, "C",,           , "Integ", "GpGeral"    , {STR0066,STR0067}, .T.},; // 'Integrar Fornecedores On Line?' ## "1=Sim" ## "2=Não"
		{"MV_CPLTRA", STR0046		     	, "C",,           , "Integ", "GpGeral"    , {STR0066,STR0067}, .T.},; // 'Integrar Transportadora On Line?' ## "1=Sim" ## "2=Não"
		{"MV_CPLPRO", STR0047				, "C",,           , "Integ", "GpGeral"    , {STR0066,STR0067}, .T.},; // 'Integrar Produtos On Line?' ## "1=Sim" ## "2=Não"
		{"MV_CPLTPV", STR0048		     	, "C",,           , "Integ", "GpGeral"    , {STR0066,STR0067}, .T.},; // 'Integrar Tipos de Veículo On Line?' ## "1=Sim" ## "2=Não"
		{"MV_CPLSOL", STR0049     			, "C",,           , "Tms"  , "GpGeral"    , {STR0066,STR0067}, .T.},; // 'Integrar Solicitantes On Line?' ## "1=Sim" ## "2=Não"
		{"MV_CPLSOE", STR0050     			, "C",,           , "Tms"  , "GpGeral"    , {STR0066,STR0067}, .T.},; // 'Integrar Endereços Solicitantes On Line?' ## "1=Sim" ## "2=Não"
		{"MV_CPLTP1", STR0052 + cDsSerTms1 , "C",,           , "Tms"  , "GpTmsDoc"   ,                  , .T.},; // 'Tipo Pedido '
		{"MV_CPLTP2", STR0052 + cDsSerTms2 , "C",,           , "Tms"  , "GpTmsDoc"   ,                  , .T.},; // 'Tipo Pedido '
		{"MV_CPLTP3", STR0052 + cDsSerTms3 , "C",,           , "Tms"  , "GpTmsDoc"   ,                  , .T.},; // 'Tipo Pedido '
		{"MV_CPLENT", STR0057				, "C",,           , "Tms"  , "GpTmsDoc"   , {STR0066,STR0067}, .T.},; // 'Considerar entregar em vez de transferir' ## "1=Sim" ## "2=Não"
		{"MV_CPLAUT", STR0054				, "C",,           , "Tms"  , "GpViag"     , {STR0070,STR0071}, .T.},; // 'Geração das viagens' ## "1=Automático" ## "2=Manual"
		{"MV_CPLROT1", STR0055 + cDsSerTms1, "C", "@!", "DA8", "Tms"  , "GpViag"     ,                  , .T.},; // 'Rota genérica das viagens de '
		{"MV_CPLROT2", STR0055 + cDsSerTms2, "C", "@!", "DA8", "Tms"  , "GpViag"     ,                  , .T.},; // 'Rota genérica das viagens de '
		{"MV_CPLROT3", STR0055 + cDsSerTms3, "C", "@!", "DA8", "Tms"  , "GpViag"     ,                  , .T.},; // 'Rota genérica das viagens de '
		{"MV_CPLVRT", STR0058				, "C", "@!",      , "Tms"  , "GpViag"     , {STR0072,STR0073,STR0074}, .T.},; // 'Permite gerar viagens com rotas incompatíveis'  ## "1=Sempre" ## "2=Nunca" ## "3=Somente manual"
		{"MV_CPLTVO", STR0061				, "C", "@!",      , "Tms"  , "GpGeral"     , {STR0075,STR0076}, .T.},; // 'Tipo Veículo Otimização?' ## "Impedir" ## "Alertar"
		{"MV_CPLCTG", STR0062				, "C", "@!",      , "Tms"  , "GpViag"     , {STR0075,STR0077,STR0078}, .T.},; // 'Intervenção Otimização?' ## "1=Impedir" ## "2=Permitir Usuários" ## "3=Alertar"
		{"MV_CPLLUS", STR0063	     		, "C", "@!","USR" , "Tms"  , "GpViag"     ,                 , .T.},; // 'Usuários com Permissão de intervenção'
		{"MV_CPLEST", STR0064				, "C", "@!",      , "Tms"  , "GpViag"     , {STR0075,STR0076}, .T.}; // 'Ação Estorno ?' ## "Impedir" ## "Alertar"
		}
	EndIf
	
	aadd(aCampos,{"MV_CPLUAUT",STR0079, "C",,,"Integ"  , "GpCom"     ,                 , .T.}) // 'Endereço do webservice de autenticação'
    aadd(aCampos,{"MV_USRCPL", STR0083, "C",,,"Integ"  , "GpCom"     ,                 , .T.}) // 'Usuário de autenticação do webservice'
    aadd(aCampos,{"MV_PSWCPL", STR0084, "C",,,"Integ"  , "GpCom"     ,                 , .T.}) // 'Senha de autenticação do webservice'
	aadd(aCampos,{"MV_EXPTOK", STR0082, "N",,,"Integ"  , "GpCom"     ,                 , .T.}) // 'Quantidade de horas para considerar que um token expirou' default 24
	
	For nCont := 1 To Len(aCampos)
		AAdd(aCampos[nCont], OMSXCPLGTT(aCampos[nCont][1]))

	Next nCont



	
	For nCont := 1 to len(aCampos)
		oStruct:AddField(aCampos[nCont][1], NTOC(nCont,32,2), aCampos[nCont][2] ,aCampos[nCont][10] , , aCampos[nCont][3], aCampos[nCont][4],/*bPICTVAR*/,aCampos[nCont][5], aCampos[nCont][9] /*lCANCHANGE*/,aCampos[nCont][6]/*cFOLDER*/,aCampos[nCont][7]/*cGRUP*/,aCampos[nCont][8]/*@aCOMBOVALUES*/,/*nMAXLENCOMBO*/," ",/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	Next nCont

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField( "OMSXCPL1_01" , oStruct, /*cLinkID*/ )
	oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddUserButton(STR0011, "MAGIC_BMP", {|oView| OMSXCPLWST(FwFldGet("MV_CPLURL"))}, ) // "Testar Webservice"
	oView:AddUserButton(STR0012, "MAGIC_BMP", {|oView| OMSXCPLMAL()}, ) // "Testar Envio Email" 
	oView:AddUserButton(STR0013,'',{|| OMSXCPL3() }) // 'Falhas de conexão'
	oView:AddUserButton(STR0014,'',{|| OMSXCPL4() }) // 'Falhas de transmissão'
	oView:SetOwnerView("OMSXCPL1_01","MASTER")

Return oView

Function OMSXCPL1VR(cSer,cCod,cTipTra)
	Local lRet 
	Private cSerTms := cSer
	
	
	If DA8->DA8_FILIAL+DA8->DA8_COD != xFilial("DA8")+cCod
		DA8->(dbSetOrder(1))
		DA8->(dbSeek(xFilial("DA8") + cCod))
	EndIf
	
	lRet := DA8->DA8_SERTMS == cSer
	
	If !lRet .Or. (!Empty(cTipTra) .And. cTipTra != DA8->DA8_TIPTRA)
		Help(,,'HELP',,STR0015 + AllTrim( TmsValField('cSerTms',.F.) ),1,0) // 'A rota informada não é válida para o serviço '
	EndIf
	
	If lRet .And. DA8->DA8_ATIVO == StrZero(2,Len(DA8->DA8_ATIVO))
		Help(,,'HELP',,STR0016,1,0) // "Rota não está ativa no Cadastro de Rotas "
		lRet := .F.
	EndIf
	
	
Return lRet
//------------------------------------------------------------------------------------------------

Static Function OMSXCPLCOM(oModel)
	Local oModelPF  := oModel:GetModel('OMSXCPL1_01')
	Local nCont
	Local aCamposPF := oModelPF:GetStruct():GetFields()
	Local cLink := oModelPF:GetValue("MV_CPLURL")
	
	cLink := AllTrim(StrTran(AllTrim(cLink),"?wsdl",""))
	
	If Rat("/",cLink) == Len(cLink)
		cLink := SubStr(cLink,1,Len(cLink)-1)
	EndIf
	
	oModelPF:LoadValue("MV_CPLURL",cLink)

	For nCont := 1 To Len(aCamposPF)
		PUTMV(aCamposPF[nCont][3] , oModelPF:GetValue(aCamposPF[nCont][3]))
	Next nCont


Return .T.

Static Function OMSXCPLGTT(cPar)

Return AllTrim( Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESCRIC") + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC1")   + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC2"))   + ;
			    " | " + Alltrim(Posicione("SX6",1,xFilial("SX6")+cPar,"X6_VAR") )

//-----------------------------------------------------

Function OMSXCPLMAL()

	Local aRetMail := GFEMail(FwFldGet("MV_CPLMAL"), STR0017, STR0018, .F., {}) // "SIGATMS - Teste de registro de falhas" ## "Teste registro de falhas OK"
	If !aRetMail[1]
		MsgInfo(STR0019 + aRetMail[2]) // "Falha no teste de envio de e-mail: "
	Else
		MsgInfo(STR0020) // "Sucesso no teste de envio de e-mail."
	EndIf
Return

Function OMSXCPLVLD(oModel)
	Local cEnvSrv     := GetEnvServer() // Verifca o Environment em uso
	Local cRootPath  := GetPvProfString( cEnvSrv, "RootPath" , "", GetADV97())
	Local lUnix := IsSrvUnix()
	
	If FwFldGet("MV_CPLINT") == "1"
		
		If Empty(FwFldGet("MV_CPLURL")) 
			Help( ,, 'Help',, STR0021, 1, 0 ) // 'Quando a Integração Cockpit Logístico está habilitada, é obrigatório o preenchimento do Endereço WebService.'
			Return .F.
		EndIf
		
		If Empty(FwFldGet("MV_CPLREG")) 
			Help( ,, 'Help',, STR0022, 1, 0 ) // 'Quando a Integração Cockpit Logístico está habilitada, é obrigatório o preenchimento da Regional.'
			Return .F.
		EndIf
		
		If Empty(FwFldGet("MV_CPLEMB")) 
			Help( ,, 'Help',, STR0023, 1, 0 ) // 'Quando a Integração Cockpit Logístico está habilitada, é obrigatório o preenchimento do Embarcador.'
			Return .F.
		EndIf
		
		If Empty(FwFldGet("MV_CPLIDS")) 
			Help( ,, 'Help',, STR0024, 1, 0 ) // 'Quando a Integração Cockpit Logístico está habilitada, é obrigatório o preenchimento da Origem dos Dados.'
			Return .F.
		EndIf
		
		If SuperGetMv("MV_INTTMS",.F.,.F.) == .T. .And. nModulo == 43
			
			If Empty(FwFldGet("MV_CPLTP1"))
				Help( ,, 'Help',, STR0025, 1, 0 ) // 'Quando a Integração com o TMS está habilitada, é obrigatório o preenchimento da Tipo Pedido Coleta.'
				Return .F.
			EndIf
			
			If Empty(FwFldGet("MV_CPLTP2"))
				Help( ,, 'Help',, STR0026, 1, 0 ) // 'Quando a Integração com o TMS está habilitada, é obrigatório o preenchimento da Tipo Pedido Transporte.'
				Return .F.
			EndIf
			
			If Empty(FwFldGet("MV_CPLTP3"))
				Help( ,, 'Help',, STR0027, 1, 0 ) // 'Quando a Integração com o TMS está habilitada, é obrigatório o preenchimento da Tipo Pedido Entrega.'
				Return .F.
			EndIf
			
		EndIf
		
		If FwFldGet("MV_CPLDBG") == "1"
			
			If !Empty(cRootPath)
				If At(cRootPath,FwFldGet("MV_CPLLOG")) > 0
					Help( ,, 'Help',, STR0028 + '\system\logs\', 1, 0 ) // 'Utilize um caminho relativo para o log, exemplo: '
					Return .F.
				EndIf
			EndIf
			
			If !lUnix
				If Substr(LTrim(FwFldGet("MV_CPLLOG")),1,1) != "\"
					Help( ,, 'Help',, STR0028 + '\system\logs\', 1, 0 ) // 'Utilize um caminho relativo para o log, exemplo: '
					Return .F.
				EndIf
			EndIf
			
		EndIf
		
	EndIf
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX6 ºAutor  ³ Andre Luis º Data ³ 27/Ago/13           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste do dicionario de Parametros.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus x RM Classis Net (RM Sistemas)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBS:      ³Funcao antiga chamava-se AjustaSX6                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSX6()
	Local aSx6      := {}                       //Array que armazenara os indices
	Local aEstrut   := {}                       //Array com a estrutura da tabela SX6
	Local i         := 0                        //Contador para laco
	Local j         := 0                        //Contador para laco
	Local lInclui   := .F.
	Local cSpace    := Space(FwSizeFilial())
	/*********************************************************************************************
	Define estrutura do array
	*********************************************************************************************/
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME" }

	/*********************************************************************************************
	Define os dados do parametro
	*********************************************************************************************/

	aAdd( aSX6, {cSpace,"MV_CPLINT" ,'C','Habilita integração com o Cockpit Logístico. 1=Sim','','','2=Não       ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLURL" ,'C','Endereço do webservice do Cockpit Logístico','','','                                      ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLREG" ,'C','Regional enviada para o Cockpit Logistico         ','','','                               ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLEMB" ,'C','Embarcador enviado para o Cockpit Logistico       ','','','                             ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLINV" ,'C','Código do invólucro dos itens                     ','','','                                                  ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLIDS" ,'C','Origem dos Dados                                  ','','','                                                  ','       ','       ','','','','PROTHEUS','PROTHEUS','PROTHEUS','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLCLI" ,'C','Integrar Clientes On Line? 1=Sim;2=Não            ','','','                                                  ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLFOR" ,'C','Integrar Fornecedores On Line? 1=Sim;2=Não        ','','','                                                  ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLTRA" ,'C','Integrar Transportadora On Line? 1=Sim;2=Não      ','','','                                                  ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLPRO" ,'C','Integrar Produtos On Line? 1=Sim;2=Não            ','','','                                                  ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLTPV" ,'C','Integrar Tipos de Veículo On Line? 1=Sim;2=Não    ','','','                                                  ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLSOL" ,'C','Integrar Solicitantes On Line?1=Sim;2=Não         ','','','                                                  ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLSOE" ,'C','Integrar Endereços Solicitantes On Line?1=Sim;2=Nã','','','o                                                 ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLCAT" ,'C','Categoria de Produto? 1=Grupo Produto;2=Padrão Coc','','','kpit                                              ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLTP1" ,'C','Tipo Pedido Coleta                                ','','','                                                  ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLTP2" ,'C','Tipo Pedido Transporte                            ','','','                                                  ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLTP3" ,'C','Tipo Pedido Entrega                               ','','','                                                  ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLMAL" ,'C','E-mail do administrador para notificações de falha','','',' de conexão                                       ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLDBG" ,'C','Salva as mensagens enviadas e recebidas na pasta d','','','o log.                                            ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLLOG" ,'C','Caminho do log de mensagens. Recomendado utilizar ','','','o caminho relativo à \system\                     ','       ','       ','','','','\system\','\system\','\system\','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLROT1",'C','Rota genérica das viagens de coleta               ','','','                                                  ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLROT2",'C','Rota genérica das viagens de transporte           ','','','                                                  ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLROT3",'C','Rota genérica das viagens de entrega              ','','','                                                  ','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLAUT" ,'C','Geração das viagens? 1=Automático;2=Manual        ','','','                                                  ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLSTP" ,'C','Integração suspensa? 1=Sim;2=Não                  ','','','                                                  ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLENT" ,'C','Considerar entregar em vez de transferir? 1=Sim;2=','','','Não                                               ','       ','       ','','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLVRT" ,'C','Permite gerar viagens com rotas incompatíveis     ','','','                                                  ','       ','       ','','','','1','1','1','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLEX"  ,'C','Informar se devem ser integradas para o Cockpit Lo','','','gístico as localidades (filiais, clientes e solici','       ','       ','tantes) com endereço fora do Brasil','','','2','2','2','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLTVO" ,'C','Tipo Veículo Otimização?1=Impedir;2=Alertar'		,'','','','       ','       ','','','','1','1','1','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLCTG" ,'C','Intervenção Otimização?1=Impedir;2=Permitir Usuár','','','','ios3=Alertar       ','       ','','','','1','1','1','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLLUS" ,'C','Usuários com Permissão de intervenção'			,'','','','       ','       ','','','','','','','S','N'} )
	aAdd( aSX6, {cSpace,"MV_CPLEST" ,'C','Ação Estorno?1=Impedir;2=Alertar'				,'','','','       ','       ','','','','1','1','1','S','N'} )
	
	
	/*********************************************************************************************
	Grava as informacoes do array na tabela SX6
	*********************************************************************************************/
	dbSelectArea("SX6")
	SX6->(DbSetOrder(1))

	For i:= 1 To Len(aSx6)
		If DbSeek(aSx6[i,1]+aSx6[i,2]) .or. DbSeek(FWCodFil()+aSx6[i,2])
			RecLock("SX6",.F.)
			lInclui := .F.
		Else
			RecLock("SX6",.T.)
			lInclui := .T.
		EndIf

		For j:=1 To Len(aSx6[i])
			if lInclui .or. !(aEstrut[j] $ "X6_FILIAL|X6_CONTEUD|X6_CONTSPA|X6_CONTENG") //Nao altera os campos jah configurados pelo usuario
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSx6[i,j])
				EndIf
			endif
		Next j
		MsUnLock()
	Next i

	dbSelectArea("SX6")
	SX6->( dbSetOrder(1) )
	If SX6->( dbSeek(Space(FwSizeFilial()) + "MV_GFECEE") )

		RecLock("SX6", .F.)
			dbDelete()
		SX6->( MSUnlock() )

	EndIf

Return  

Function OMSXCPLWST(cUrl,lAvisoOK,cUrlAuth,cUsrAut,cPswAut)
	Local lRet := .F.
	Local nRetry := 4
	Local lBlind := IsBlind()
	Local cToken
	Private cLink := StrTran(AllTrim(cUrl),"?wsdl","")
	Private cRet
	Private cRetHtml := ""
	cRetCPLWST := "" // Uso externo
	
	Default lAvisoOK := .T.
	Default cUrlAuth := SuperGetMv("MV_CPLUAUT",,"")
	Default cUsrAut := SuperGetMv("MV_USRCPL",.F.,"")
	Default cPswAut := SuperGetMv("MV_PSWCPL",.F.,"")
	
	cUsrAut := StrTran(cUsrAut," ","")
	cPswAut := AllTrim(cPswAut)
	
	If Rat("/",cLink) == Len(cLink)
		cLink := SubStr(cLink,1,Len(cLink)-1)
	EndIf

	If !Empty(cUrlAuth) .And. !Empty(cUsrAut) .And. !Empty(cPswAut)
		If lAvisoOK
			cToken := OMCPLBuscaToken(cUrlAuth,cUsrAut,cPswAut)
		Else
			cToken := OMGETTOKEN()
		EndIf
		If Empty(cToken)
			Return .F.
		EndIf
	EndIf
	
	MsgRun(STR0029, STR0030, {|| cRetHtml:= Iif( Empty(cToken),;
												HttpGet(cLink,,20,,@cRet),;
												HttpsGet(cLink, "", "", "", "", 20, {'user.token: ' + cToken}, @cRet));
							}) // "Testando WebService..." ## "Aguarde"
	While Empty(cRetHtml) .And. nRetry > 0
		If !lBlind
			If MsgYesNo(STR0031) // "Não foi possível conectar no WebService. Tentar novamente?"
				MsgRun(STR0029, STR0030, {|| cRetHtml:= Iif( Empty(cToken),;
												HttpGet(cLink,,20,,@cRet),;
												HttpsGet(cLink, "", "", "", "", 20, {'user.token: ' + cToken}, @cRet));
							}) // "Testando WebService..." ## "Aguarde"
			Else
				Exit
			EndIf
		Else
			cRetHtml:= Iif( Empty(cToken),;
							HttpGet(cLink,,20,,@cRet),;
							HttpsGet(cLink, "", "", "", "", 20, {'user.token: ' + cToken}, @cRet))
		EndIf
		nRetry--
	EndDo
	If Empty(cRetHtml)
		cRetCPLWST := STR0032 + CRLF + "HTTPGET:" + cValToChar(cRet) // "Não foi possível conectar no WebService."
		MsgInfo(STR0032) // "Não foi possível conectar no WebService."
	ElseIf !TemServicos(@cRetHtml)
		cRetCPLWST := STR0033 + CRLF + "HTTPGET:" + cValToChar(cRet) // "O endereço informado do webservice parece inválido."
		MsgInfo(STR0033) // "O endereço informado do webservice parece inválido."
	Else
		If lAvisoOK
			MsgInfo(STR0034) // "Conexão OK."
		EndIf
		lRet := .T.
	EndIf
	cRetHtml:= ""
	
Return lRet

Static Function TemServicos(cRetHtml)
	Local lTemTodos := .T.
	Local nX
	
	For nX := 1 to Len(aListaOMSX)
		If !(aListaOMSX[nX][1] $ cRetHtml)
			lTemTodos := .F.
			Exit 
		EndIf
	Next nX
	
Return lTemTodos

Function OMSXCPLLIST()
Return aListaOMSX

/*/{Protheus.doc} OMSXCPL1AT
Retorna se a integração está ativa. Recebe se foi uma iteração do usuário que necesita o retorno
@author siegklenes.beulke
@since 18/10/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCPL1AT(lUsuario)
	
	Default lUsuario := .F.
	
	If SuperGetMv("MV_CPLINT",.F.,"2") != "1"
		MsgInfo(STR0035) // "Integração com o Cockpit Logístico está inativa."
		Return .F.
	EndIf
	
	If !lUsuario .And. SuperGetMv("MV_CPLSTP",.F.,"2") == "1"
		MsgInfo(STR0036) // "Integração com o Cockpit Logístico está suspensa."
		Return .F.
	EndIf
	
Return .T.