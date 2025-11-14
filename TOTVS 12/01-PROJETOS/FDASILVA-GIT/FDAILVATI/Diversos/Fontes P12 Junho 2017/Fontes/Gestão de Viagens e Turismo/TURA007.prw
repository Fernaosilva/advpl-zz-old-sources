#Include "Protheus.ch"
#Include "FwMvcDef.ch"
#Include "TURA007.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TURA007
Cadastro de Agentes de Viagem.
@author Elias dos Santos Silva
@since 12/03/2015
@version 12
@return lRet 
/*/
//-------------------------------------------------------------------

Function TURA007()
Local oBrowse  := Nil
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G3H')
oBrowse:SetDescription(STR0001) // Cadastro de Agentes de Viagem
oBrowse:Activate()

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} MODELDEF()
Cadastro de Agentes de Viagem.
@author Elias dos Santos Silva
@since 12/03/2015
@version 12
@return oModel 
/*/
//-------------------------------------------------------------------

Static Function ModelDef()

Local oStructG3H
Local oStructG3I
Local oStructG3L
//Criando estruturas
oStructG3H := FWFormStruct(1,"G3H")
oStructG3I := FWFormStruct(1,"G3I")
oStructG3L := FWFormStruct(1,"G3L")
oStructTPC := FWFormStruct(1,"G3H")
oStructTPE := FWFormStruct(1,"G3H")
oStructTPL := FWFormStruct(1,"G3H")
oModel := MPFormModel():New('TURA007',,{ |oModel| TURA007POS( oModel ) })
// Adicionando Fields e Grids
oModel:AddFields('G3HMASTER',,oStructG3H)
oModel:AddGrid('G3IDETAIL'  ,'G3HMASTER',oStructG3I,,{| oModel | VldPstSeg(oModel) }) 
oModel:AddGrid('G3LDETAIL'  ,'G3HMASTER',oStructG3L)
oModel:AddGrid('G3IEVENTO'  ,'G3HMASTER',oStructG3I)
oModel:AddGrid('G3ILAZER'   ,'G3HMASTER',oStructG3I)
oModel:AddGrid('G3LEVENTO'  ,'G3HMASTER',oStructG3L)
oModel:AddGrid('G3LLAZER'   ,'G3HMASTER',oStructG3L)

// Relacionando as estruturas
oModel:SetRelation( 'G3IDETAIL', { { 'G3I_FILIAL', 'xFilial( "G3I" )' }, { 'G3I_CODAGE' , 'G3H_CODAGE'  }, {'G3I_SEGMEN','"1"'} } , G3I->( IndexKey( 1 ) ) )  
oModel:SetRelation( 'G3LDETAIL', { { 'G3L_FILIAL', 'xFilial( "G3L" )' }, { 'G3L_CODAGE' , 'G3H_CODAGE'  }, {'G3L_SEGMEN','"1"'} } , G3L->( IndexKey( 1 ) ) ) 
oModel:SetRelation( 'G3IEVENTO', { { 'G3I_FILIAL', 'xFilial( "G3I" )' }, { 'G3I_CODAGE' , 'G3H_CODAGE'  }, {'G3I_SEGMEN','"2"'} } , G3I->( IndexKey( 1 ) ) )
oModel:SetRelation( 'G3ILAZER' , { { 'G3I_FILIAL', 'xFilial( "G3I" )' }, { 'G3I_CODAGE' , 'G3H_CODAGE'  }, {'G3I_SEGMEN','"3"'} } , G3I->( IndexKey( 1 ) ) )
oModel:SetRelation( 'G3LEVENTO', { { 'G3L_FILIAL', 'xFilial( "G3L" )' }, { 'G3L_CODAGE' , 'G3H_CODAGE'  }, {'G3L_SEGMEN','"2"'} } , G3L->( IndexKey( 1 ) ) )  
oModel:SetRelation( 'G3LLAZER' , { { 'G3L_FILIAL', 'xFilial( "G3L" )' }, { 'G3L_CODAGE' , 'G3H_CODAGE'  }, {'G3L_SEGMEN','"3"'} } , G3L->( IndexKey( 1 ) ) )  

// Os Grids não são obrigatórios, somente verifcando o tipo de atendimento na função TURA007POS
oModel:GetModel('G3IDETAIL'):SetOptional(.T.)
oModel:GetModel('G3LDETAIL'):SetOptional(.T.)
oModel:GetModel('G3IEVENTO'):SetOptional(.T.)
oModel:GetModel('G3ILAZER' ):SetOptional(.T.)
oModel:GetModel('G3LEVENTO'):SetOptional(.T.)
oModel:GetModel('G3ILAZER' ):SetOptional(.T.)
oModel:GetModel('G3LLAZER' ):SetOptional(.T.)

// Posto de Atendimento não pode se repetir no Grid
oModel:GetModel( 'G3IDETAIL' ):SetUniqueLine( { 'G3I_POSTO' } )
oModel:GetModel( 'G3IEVENTO' ):SetUniqueLine( { 'G3I_POSTO' } )
oModel:GetModel( 'G3ILAZER'  ):SetUniqueLine( { 'G3I_POSTO' } )
// Unidade de Atendimento não pode se repetir no Grid
oModel:GetModel( 'G3LDETAIL' ):SetUniqueLine( { 'G3L_UNIDAD' } )
oModel:GetModel( 'G3LDETAIL' ):SetUniqueLine( { 'G3L_UNIDAD' } )
oModel:GetModel( 'G3LDETAIL' ):SetUniqueLine( { 'G3L_UNIDAD' } )

oModel:SetDescription(STR0001) // Cadastro de Agentes de Viagem
oModel:GetModel('G3HMASTER'):SetDescription(STR0002) // Agentes de Viagem
oModel:GetModel('G3IDETAIL'):SetDescription(STR0003) // Posto de Atendimento
oModel:GetModel('G3LDETAIL'):SetDescription(STR0004) // Unidade de Negocio

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF()
Cadastro de Agentes de Viagem.
@author Elias dos Santos Silva
@since 12/03/2015
@version 12
@return oView 
/*/
//-------------------------------------------------------------------

Static Function ViewDef()

Local oStructG3H	:= Nil
Local oStructG3I	:= Nil
Local oStructG3L	:= Nil
Local oStructTpC	:= Nil
Local oStructTpE	:= Nil
Local oStructTpL	:= Nil
Local oModel		:= Nil
Local oView 		:= Nil
Local cAgente		:= ""

// Criando estruturas
oStructG3H := FwFormStruct(2,"G3H")
oStructG3I := FwFormStruct(2,"G3I")
oStructG3L := FwFormStruct(2,"G3L")
// Selecionadno Campos
oStructTpc := FWFormStruct(2,"G3H", {|cCampo|AllTrim(cCampo) $ "G3H_TPATCO"})
oStructTpE := FWFormStruct(2,"G3H", {|cCampo|AllTrim(cCampo) $ "G3H_TPATEV"})
oStructTpL := FWFormStruct(2,"G3H", {|cCampo|AllTrim(cCampo) $ "G3H_TPATLZ"})

oModel := FWLoadModel("TURA007")
oView := FWFormView():New()

oView:SetModel(oModel)

// Remove campos da estrutura

oStructG3H:RemoveField("G3H_TPATCO")
oStructG3H:RemoveField("G3H_TPATEV")
oStructG3H:RemoveField("G3H_TPATLZ")
oStructG3I:RemoveField("G3I_CODAGE")
oStructG3I:RemoveField("G3I_SEGMEN")
oStructG3L:RemoveField("G3L_CODAGE")
oStructG3L:RemoveField("G3L_SEGMEN")

//Adicionando as estruturas na View
oView:AddField("VIEW_G3H",oStructG3H,"G3HMASTER")
oView:AddField("VIEW_TPC",oStructTpC,"G3HMASTER")
oView:AddField("VIEW_TPE",oStructTpE,"G3HMASTER")
oView:AddField("VIEW_TPL",oStructTpL,"G3HMASTER")
oView:AddGrid("VIEW_G3I",oStructG3I,"G3IDETAIL")
oView:AddGrid("VIEW_G3L",oStructG3L,"G3LDETAIL")

oView:AddGrid("VIEW_G3IA",oStructG3I,'G3IEVENTO')
oView:AddGrid("VIEW_G3IB",oStructG3I,'G3ILAZER')
oView:AddGrid("VIEW_G3LA",oStructG3L,'G3LEVENTO')
oView:AddGrid("VIEW_G3LB",oStructG3L,'G3LLAZER')

// Box superior e inferior
oView:CreateHorizontalBox("SUPERIOR",20)
oView:CreateHorizontalBox("INFERIOR",80)
// Pastas Corporativo, Evento e Lazer
oView:CreateFolder("PASTAS","INFERIOR")
oView:AddSheet("PASTAS","ABACORP", STR0009 ) // Corporativo
oView:AddSheet("PASTAS","ABAEVEN", STR0010 ) // Eventos
oView:AddSheet("PASTAS","ABALAZE", STR0011 ) // Lazer 

// Criando as box dentro do Folder Pastas
oView:CreateVerticalBox("VBOX01",50,,, 'PASTAS','ABACORP')
oView:CreateHorizontalBox("VBOX01SUP",20,"VBOX01",,"PASTAS","ABACORP")
oView:CreateHorizontalBox("VBOX01INF",80,"VBOX01",,"PASTAS","ABACORP")
oView:CreateVerticalBox("VBOX02",50,,, 'PASTAS','ABACORP')
oView:CreateVerticalBox("VBOX03",50,,, 'PASTAS','ABAEVEN')
oView:CreateHorizontalBox("VBOX03SUP",20,"VBOX03",,"PASTAS","ABAEVEN")
oView:CreateHorizontalBox("VBOX03INF",80,"VBOX03",,"PASTAS","ABAEVEN")
oView:CreateVerticalBox("VBOX04",50,,, 'PASTAS','ABAEVEN')
oView:CreateVerticalBox("VBOX05",50,,, 'PASTAS','ABALAZE')
oView:CreateHorizontalBox("VBOX05SUP",20,"VBOX05",,"PASTAS","ABALAZE")
oView:CreateHorizontalBox("VBOX05INF",80,"VBOX05",,"PASTAS","ABALAZE")
oView:CreateVerticalBox("VBOX06",50,,, 'PASTAS','ABALAZE')

// Relacionado as Views com as Box
oView:SetOwnerView("VIEW_G3H","SUPERIOR")
oView:SetOwnerView("VIEW_TPC","VBOX01SUP")
oView:SetOwnerView("VIEW_G3I","VBOX01INF")
oView:SetOwnerView("VIEW_G3L","VBOX02")	
oView:SetOwnerView("VIEW_TPE","VBOX03SUP")
oView:SetOwnerView("VIEW_G3IA","VBOX03INF")
oView:SetOwnerView("VIEW_G3LA","VBOX04")
oView:SetOwnerView("VIEW_TPL","VBOX05SUP")
oView:SetOwnerView("VIEW_G3IB","VBOX05INF")
oView:SetOwnerView("VIEW_G3LB","VBOX06")


oView:EnableTitleView("VIEW_G3I",STR0003)  // Posto de Atendimento
oView:EnableTitleView("VIEW_G3L",STR0004)  // Unidade de Negocio
oView:EnableTitleView("VIEW_G3IA",STR0003) // Posto de Atendimento
oView:EnableTitleView("VIEW_G3LA",STR0004) // Unidade de Negocio
oView:EnableTitleView("VIEW_G3IB",STR0003) // Posto de Atendimento
oView:EnableTitleView("VIEW_G3LB",STR0004) // Unidade de Negocio

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} MENUDEF()
Cadastro de Agentes de Viagem.
@author Elias dos Santos Silva
@since 12/03/2015
@version 12
@return aRotina 
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0008	Action 'VIEWDEF.TURA007' OPERATION 2 ACCESS 0 //Visualizar
ADD OPTION aRotina Title STR0005   Action 'VIEWDEF.TURA007' OPERATION 3 ACCESS 0 //Incluir
ADD OPTION aRotina Title STR0006   Action 'VIEWDEF.TURA007' OPERATION 4 ACCESS 0 //Alterar
ADD OPTION aRotina Title STR0007   Action 'VIEWDEF.TURA007' OPERATION 5 ACCESS 0 //Excluir


Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} VldPstSeg()
Validação ao adicionar postos no grid.
@author Elias dos Santos Silva
@since 12/03/2015
@version 12 
/*/
//-------------------------------------------------------------------

Function VldPstSeg()
Local lRet := .T.
Local cTpAtCO 		:= FWFLDGET("G3H_TPATCO") 
Local cTpAtEv 		:= FWFLDGET("G3H_TPATEV")  
Local cTpAtLz 		:= FWFLDGET("G3H_TPATLZ")  
Local oModel  		:= FWModelActive()
Local oView			:= FWViewActive()
Local nLinha  		:= 0 
Local oModelCo 		:= oModel:GetModel( 'G3IDETAIL' )
Local cAgente 		:= oModel:GetValue("G3HMASTER","G3H_CODAGE")
Local cPosto		:= ""  
Local cSeg			:= "" 
Local aSaveLines	:= FWSaveRows() 
Local nFolder  		:= oView:GetFolderActive("PASTAS",2)[1]
Local aArea			:= GetArea()


For nLinha := 1 To oModel:GetModel( 'G3IDETAIL' ):Length()
	oModel:GetModel( 'G3IDETAIL' ):GoLine(nLinha)
	If !Empty(oModel:GetValue("G3IDETAIL","G3I_POSTO"))
		oModel:LoadValue("G3IDETAIL","G3I_CODAGE",cAgente)
		oModel:LoadValue("G3IDETAIL","G3I_SEGMEN","1")
	Endif
Next nLinha

For nLinha := 1 To oModel:GetModel( 'G3IEVENTO' ):Length()
	oModel:GetModel( 'G3IEVENTO' ):GoLine(nLinha)
	If !Empty(oModel:GetValue("G3IEVENTO","G3I_POSTO"))
		oModel:LoadValue("G3IEVENTO","G3I_CODAGE",cAgente)
		oModel:LoadValue("G3IEVENTO","G3I_SEGMEN","2")
	Endif
Next nLinha

For nLinha := 1 To oModel:GetModel( 'G3ILAZER' ):Length()
	oModel:GetModel( 'G3ILAZER' ):GoLine(nLinha)
	If !Empty(oModel:GetValue("G3ILAZER","G3I_POSTO"))
		oModel:LoadValue("G3ILAZER","G3I_CODAGE",cAgente)
		oModel:LoadValue("G3ILAZER","G3I_SEGMEN","3")
	Endif
Next nLinha

For nLinha := 1 To oModel:GetModel( 'G3LDETAIL' ):Length()
	oModel:GetModel( 'G3LDETAIL' ):GoLine(nLinha)
	If !Empty(oModel:GetValue("G3LDETAIL","G3L_UNIDAD"))
		oModel:LoadValue("G3LDETAIL","G3L_CODAGE",cAgente)
		oModel:LoadValue("G3LDETAIL","G3L_SEGMEN","1")
	Endif	
Next nLinha

For nLinha := 1 To oModel:GetModel( 'G3LEVENTO' ):Length()
	oModel:GetModel( 'G3LEVENTO' ):GoLine(nLinha)
	If !Empty(oModel:GetValue("G3LEVENTO","G3L_UNIDAD"))
		oModel:LoadValue("G3LEVENTO","G3L_CODAGE",cAgente)
		oModel:LoadValue("G3LEVENTO","G3L_SEGMEN","2")
	Endif
Next nLinha

For nLinha := 1 To oModel:GetModel( 'G3LLAZER' ):Length()
	oModel:GetModel( 'G3LLAZER' ):GoLine(nLinha)
	If !Empty(oModel:GetValue("G3LLAZER","G3L_UNIDAD"))
		oModel:LoadValue("G3LLAZER","G3L_CODAGE",cAgente)
		oModel:LoadValue("G3LLAZER","G3L_SEGMEN","3")
	Endif
Next nLinha

FWRestRows(aSaveLines) 

cPosto := FwFldGet("G3I_POSTO")
// Validação do Tipo de Atendimento
If nFolder == 1 
	If cTpAtCO != "2" 
		lRet := .f.
		Help( "VldPstSeg", 1, STR0012, , STR0013 , 1, 0) //"Atenção","Somente é permitido adicionar postos se o tipo de atendimento for igual a listados." 	
	Else
		DbSelectArea("G3M")
		G3M->(DbSetOrder(1))
		If !DbSeek(xFilial("G3M") + cPosto)
			lRet := .f.
			Help( "VldPstSeg", 1, STR0012, , STR0014 , 1, 0) //"Atenção","Posto de Atendimento não encontrado." 
		Endif
	EndIf
Elseif nFolder == 2 
	If cTpAtEv != "2" 
		lRet := .f.
		Help( "VldPstSeg", 1, STR0012, , STR0015, 1, 0) //"Atenção","Somente é permitido adicionar postos se o tipo de atendimento for igual a listados."	
	Else
		DbSelectArea("G3M")
		G3M->(DbSetOrder(1))
		If !DbSeek(xFilial("G3M") + cPosto)
			lRet := .f.
			Help( "VldPstSeg", 1, STR0012, , STR0016, 1, 0) //"Atenção","Posto de Atendimento não encontrado." 
		Endif
	EndIf		
Elseif nFolder == 3
	If cTpAtLz != "2" 
		lRet := .f.
		Help( "VldPstSeg", 1, STR0012, , STR0017, 1, 0) //"Atenção","Somente é permitido adicionar postos se o tipo de atendimento for igual a listados."	
	Else
		DbSelectArea("G3M")
		G3M->(DbSetOrder(1))
		If !DbSeek(xFilial("G3M") + cPosto)
			lRet := .f.
			Help( "VldPstSeg", 1, STR0012, STR0018, , 1, 0) //"Atenção","Posto de Atendimento não encontrado." 
		Endif
	EndIf
else


Endif

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} TURA007POS(oModel)
Cadastro de Agentes de Viagem.
@author Elias dos Santos Silva
@since 12/03/2015
@Param oModel
@version 12
@return lRet 
/*/
//-------------------------------------------------------------------

Static Function TURA007POS(oModel)
Local lRet		:= .T.
Local cAgente 	:= ""
Local cTipo		:= ""
Local nTam		:= 0
Local oModelCo	:= oModel:GetModel('G3IDETAIL')
Local oModelEv	:= oModel:GetModel('G3IEVENTO')
Local oModelLz	:= oModel:GetModel('G3ILAZER')

cAgente := oModel:GetValue("G3HMASTER","G3H_CODAGE")
cTipo	:= oModel:GetValue("G3HMASTER","G3H_TIPO")
// Valida se o Agente é Consultor ou Gerente e se for exige pelo menos um relacionamento com posto de atendimento.
If cTipo $ "1/3" 
	If oModelCo:IsEmpty() .and. oModelEv:IsEmpty() .and. oModelLz:IsEmpty()
		lRet := .f.
		Help( "TURA007POS", 1, STR0012, , STR0019, 1, 0) //"Atenção","É obrigatório o relacionamento do Agente de Viagem com pelo menos um Posto de Atendimento quando o seu tipo é 'Consultor' ou 'Gerente'"				
	Endif
Endif

Return lRet

