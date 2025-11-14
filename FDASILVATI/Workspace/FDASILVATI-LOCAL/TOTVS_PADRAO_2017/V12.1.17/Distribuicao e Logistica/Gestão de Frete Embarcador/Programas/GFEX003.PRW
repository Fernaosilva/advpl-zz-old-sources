#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
  
/*{Protheus.doc} GFEX003

Função que cria uma tela aonde se pode ser incluidos ou alterados os parametros que existem na base
Baseado GFEX003
@author Siegklense.Beulke
@since 21/07/2015
@version 1.0

*/

Function GFEX003()
	If !GFE61EXCPL()
		Return NIL
	EndIf

	FWExecView("Frete Embarcador", 'GFEX003', 3, , {|| .T. } )
Return NIL

//-------------------------------------------------------------------

Static Function ModelDef()

	Local oModel  := Nil
	Local oStruct := FWFormModelStruct():New()
	Local aCampos
	Local nCont


	aCampos:= { ;
	{"MV_CPLINT" , "Integração Cockpit Logístico?"							, "C",	01	, 0,,{"1=Sim","2=Não"}	,{|| SuperGetMv("MV_CPLINT",.F.,"2") }, },;
	{"MV_CPLURL" , "URL WebService Regras de Frete"							, "C",	255	, 0,,						,{|| SuperGetMv("MV_CPLURL",.F.,"") }, },;
	{"MV_CPLEMB" , "Embarcador"												, "C",	255	, 0,,						,{|| SuperGetMv("MV_CPLEMB",.F.,"") }, },;
	{"MV_CPLREG" , "Regional"												, "C",	255	, 0,,						,{|| SuperGetMv("MV_CPLREG",.F.,"") }, },;
	{"MV_CPLTVF" , "Tipo Veículo Fracionado"								, "C",	255	, 0,,						,{|| SuperGetMv("MV_CPLTVF",.F.,"") }, },;
	{"MV_CPLZTO", "Zona de transporte para rotas com origem não informada"	, "C",	255	, 0,,						,{|| SuperGetMv("MV_CPLZTO",.F.,"") }, },;
	{"MV_CPLZTD", "Zona de transporte para rotas com destino não informado", "C",	255	, 0,,						,{|| SuperGetMv("MV_CPLZTD",.F.,"") }, };
}

	For nCont := 1 To Len(aCampos)
		oStruct:AddField(aCampos[nCont][2], aCampos[nCont][2], aCampos[nCont][1],aCampos[nCont][3],aCampos[nCont][4],aCampos[nCont][5],aCampos[nCont][6],aCampos[nCont][9],aCampos[nCont][7]/*@aVALUES*/,.F./*lOBRIG*/,aCampos[nCont][8]/*bINIT*/,/*lKEY*/,/*lNOUPD*/,/*lVIRTUAL*/)
	Next

	oModel := MPFormModel():New("GFEX003", /*bPre*/, {|oModel| GFEX003VLD(oModel)}/*bPost*/, {|oModel|GFEX003COM(oModel)} /*bCommit*/, /*bCancel*/)
	oModel:AddFields("GFEX003_01", Nil,oStruct , /*bPre*/, /*bPost*/, /*bLoad*/)
	oModel:SetDescription("Parâmetros Cockpit")
	oModel:GetModel("GFEX003_01"):SetDescription("Parâmetros Cockpit")
	oModel:SetPrimaryKey({"MV_CPLINT"})

Return oModel

//------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oView   := Nil
	Local oStruct := FWFormViewStruct():New()
	Local oModel  := FWLoadModel("GFEX003")
	Local aCampos
	Local aFolder
	Local nCont

    aCampos :=  {;
	{"MV_CPLINT" , "Integração Cockpit Logístico?"							, "C",           ,           , "Integ"  , "GpGeral"     , {"1=Sim","2=Não"}	, .T.},;
	{"MV_CPLURL" , "URL WebService Regras de Frete"							, "C",           ,           , "Integ"  , "GpCom"     	, 					, .T.},;
	{"MV_CPLREG" , "Regional"												, "C",           ,           , "Integ"  , "GpInf"     	,                   , .T.},;
	{"MV_CPLEMB" , "Embarcador"												, "C",           ,           , "Integ"  , "GpInf"     	,					, .T.},;
	{"MV_CPLTVF" , "Tipo Veículo Fracionado"								, "C",           ,           , "Integ"  , "GpInf"     	,                   , .T.},;
	{"MV_CPLZTO", "Zona de transporte para rotas com origem não informada"	, "C",           ,           , "Integ"  , "GpInf"     	,                   , .T.},;
	{"MV_CPLZTD", "Zona de transporte para rotas com destino não informado"	, "C",           ,           , "Integ"  , "GpInf"     	,                   , .T.};
	}

	For nCont := 1 To Len(aCampos)
		AAdd(aCampos[nCont], GFEX003GTT(aCampos[nCont][1]))

	Next nCont


	aFolder := {{"Integ" ,"Integração"  }}

	For nCont := 1 to Len(aFolder)
		oStruct:AddFolder(aFolder[nCont][1],aFolder[nCont][2])
	Next nCont


	oStruct:AddGroup("GpGeral"  , "Geral" 			 		, "Integ", 2)
	oStruct:AddGroup("GpCom"   	, "Comunicação" 			, "Integ", 2)
	oStruct:AddGroup("GpInf" 	, "Informações Padrão"	, "Integ", 2)

	For nCont := 1 to len(aCampos)
		oStruct:AddField(aCampos[nCont][1], NTOC(nCont,32,2), aCampos[nCont][2] ,aCampos[nCont][10] , , aCampos[nCont][3], aCampos[nCont][4],/*bPICTVAR*/,aCampos[nCont][5], aCampos[nCont][9] /*lCANCHANGE*/,aCampos[nCont][6]/*cFOLDER*/,aCampos[nCont][7]/*cGRUP*/,aCampos[nCont][8]/*@aCOMBOVALUES*/,/*nMAXLENCOMBO*/," ",/*lVIRTUAL*/,/*cPICTVAR*/,/*lINSERTLIN*/)
	Next nCont

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField( "GFEX003_01" , oStruct, /*cLinkID*/ )
	oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddUserButton("Testar Webservice", "MAGIC_BMP", {|oView| GFEX003WST(FwFldGet("MV_CPLURL"))}, ) // "Email"
	oView:SetOwnerView("GFEX003_01","MASTER")

Return oView

//------------------------------------------------------------------------------------------------

Static Function GFEX003COM(oModel)
	Local oModelPF  := oModel:GetModel('GFEX003_01')
	Local nCont
	Local aCamposPF := oModelPF:GetStruct():GetFields()
	Local cLink := oModelPF:GetValue("MV_CPLURL")
	
	cLink := AllTrim(StrTran(AllTrim(cLink),"?wsdl",""))
	
	If Rat("/",cLink) == Len(cLink)
		cLink := SubStr(cLink,1,Len(cLink)-1)
	EndIf
	
	oModelPF:LoadValue("MV_CPLURL",cLink)

	For nCont := 1 To Len(aCamposPF)
		PUTMV(aCamposPF[nCont][3] , oModel:GetValue("GFEX003_01",aCamposPF[nCont][3]))
	Next nCont


Return .T.

Static Function GFEX003GTT(cPar)

Return AllTrim( Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESCRIC") + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC1")   + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC2"))   + ;
			    " | " + Alltrim(Posicione("SX6",1,xFilial("SX6")+cPar,"X6_VAR") )

//-----------------------------------------------------

Function GFEX003VLD(oModel)
Return .T.

//-----------------------------------------------------

Function GFEX003WST(cUrl)
	Local lRet := .F.
	Private cLink := StrTran(AllTrim(cUrl),"?wsdl","")
	Private cRetHtml := ""
	Private cRet := ""
	
	If Rat("/",cLink) == Len(cLink)
		cLink := SubStr(cLink,1,Len(cLink)-1)
	EndIf
	cLink := cLink + "?wsdl"
	
	MsgRun("Testando WebService...", "Aguarde", {||cRetHtml:= HttpGet(cLink,,20,,@cRet)})
	If Empty(cRetHtml)
		MsgInfo("Não foi possível conectar no WebService.")
	ElseIf !('FreightRuleAcquisitionService' $ cRetHtml)
		MsgInfo("O endereço informado parece inválido.")
	Else
		MsgInfo("Conexão OK.")
		lRet := .T.
	EndIf
	cRetHtml:= ""
Return lRet