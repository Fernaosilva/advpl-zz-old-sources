#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "FWBROWSE.CH"
#INCLUDE "DBTREE.CH"
#INCLUDE "CRMA910.CH"

Static _oTree	  := Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Monta modelo de dados do REgras de Comercialização.
@sample		CRMA910()
@param		Nenhum
@return		ExpO - Array com niveis selecionados
@author		SI2901 - Cleyton F.Alves
@since		11/06/2015
@version	12
/*/
//------------------------------------------------------------------------------

Function CRMA910()
	
Local oBrowse	:= Nil

AZ0->(dbSetOrder(1))
AZ1->(dbSetOrder(1))
AZ2->(dbSetOrder(1))
AO3->(dbSetOrder(1))
ACA->(dbSetOrder(1))

oBrowse:=FWMBrowse():New()

oBrowse:SetAlias('AOL')
oBrowse:SetDescription(STR0001) //"Regras de Comercialização"
oBrowse:DisableReport()
oBrowse:SetMenuDef('CRMA910')
oBrowse:SetFilterDefault("AOL_MSBLQL <> '1' .And. AOL_ENTIDA == 'SB1'")
oBrowse:Activate()
	
Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MENUDEF  ³ Autor ³ Cleyton Alves         ³ Data ³ 27.04.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
	
Local aRotina := {}
Local aTeste  := {}
	
ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.CRMA910" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0008 ACTION "VIEWDEF.CRMA910" OPERATION 4 ACCESS 0 //"Atualizar"

Return aRotina

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Monta modelo de dados do Níveis do Agrupador Dinamico.
@sample		ModelDef()
@param		Nenhum
@return		ExpO - Modelo de Dados
@author		SI2901 - Cleyton F.Alves
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel 	 := Nil
Local oStructAOL := FWFormStruct(1,"AOL"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructAOM := FWFormStruct(1,"AOM"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructAZ0 := FWFormStruct(1,"AZ0"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructDOT := FWFormStruct(1,"AZ1"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructUSU := FWFormStruct(1,"AZ2"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructEQU := FWFormStruct(1,"AZ2"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructNEG := FWFormStruct(1,"AZA"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local bLoadUSU 	 := {|| CRMA910SZ2(oModel,oModel:GetModel("FOL_USU"),"AO3")}
Local bLoadEQU 	 := {|| CRMA910SZ2(oModel,oModel:GetModel("FOL_EQU"),"ACA")}

oModel := MPFormModel():New("CRMA910",/*bPreValidacao*/,/*bPosVldMdl*/,/*bCommitMdl*/,/*bCancel*/)

oModel:AddFields("AOLMASTER" ,/*cOwner*/ ,oStructAOL,/*bPreValid*/,/*bPosVldMdl*/,/*bLoad*/  )
oModel:AddGrid  ("AOMDETAIL" ,"AOLMASTER",oStructAOM,/*bLinPre  */,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)
oModel:AddGrid  ("FOL_AZ0" 	 ,"AOMDETAIL",oStructAZ0,/*bLinPre  */,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)
oModel:AddGrid  ("FOL_DOT"   ,"AOMDETAIL",oStructDOT,/*bLinPre  */,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)
oModel:AddGrid  ("FOL_USU"   ,"AOMDETAIL",oStructUSU,/*bLinPre  */,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,bLoadUSU )
oModel:AddGrid  ("FOL_EQU"   ,"AOMDETAIL",oStructEQU,/*bLinPre  */,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,bLoadEQU )
oModel:AddGrid  ("FOL_NEG"   ,"AOMDETAIL",oStructNEG,/*bLinPre  */,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)

oModel:SetRelation("AOMDETAIL",{{"AOM_FILIAL","xFilial('AOM')"},{"AOM_CODAGR","AOL_CODAGR"}	},AOM->(IndexKey(1)))
oModel:SetRelation("FOL_AZ0"  ,{{"AZ0_FILIAL","xFilial('AZ0')"},{"AZ0_CODAGR","AOM_CODAGR"},{"AZ0_CODNIV","AOM_CODNIV"}},AZ0->(IndexKey(1)))
oModel:SetRelation("FOL_DOT"  ,{{"AZ1_FILIAL","xFilial('AZ1')"},{"AZ1_CODAGR","AOM_CODAGR"},{"AZ1_CODNIV","AOM_CODNIV"}},AZ1->(IndexKey(1)))
oModel:SetRelation("FOL_USU"  ,{{"AZ2_FILIAL","xFilial('AZ2')"},{"AZ2_CODAGR","AOM_CODAGR"},{"AZ2_CODNIV","AOM_CODNIV"}},AZ2->(IndexKey(1)))
oModel:SetRelation("FOL_EQU"  ,{{"AZ2_FILIAL","xFilial('AZ2')"},{"AZ2_CODAGR","AOM_CODAGR"},{"AZ2_CODNIV","AOM_CODNIV"}},AZ2->(IndexKey(1)))
oModel:SetRelation("FOL_NEG"  ,{{"AZA_FILIAL","xFilial('AZA')"},{"AZA_CODAGR","AOM_CODAGR"},{"AZA_CODNIV","AOM_CODNIV"}},AZA->(IndexKey(1)))

oModel:GetModel("FOL_AZ0"):SetOptional(.T.)
oModel:GetModel("FOL_DOT"):SetOptional(.T.)
oModel:GetModel("FOL_USU"):SetOptional(.T.)
oModel:GetModel("FOL_EQU"):SetOptional(.T.)
oModel:GetModel("FOL_NEG"):SetOptional(.T.)

oModel:GetModel("FOL_DOT"):SetUniqueLine({'AZ1_CODDOT'})
oModel:GetModel("FOL_USU"):SetUniqueLine({'AZ2_CODENT'})
oModel:GetModel("FOL_EQU"):SetUniqueLine({'AZ2_CODENT'})
oModel:GetModel("FOL_NEG"):SetUniqueLine({'AZA_COD'   })

oModel:SetDescription(STR0001) //"Regras de Comercialização"

oModel:GetModel("AOLMASTER"):SetDescription(STR0009) //"Agrupador"
oModel:GetModel("AOMDETAIL"):SetDescription(STR0004) //"Níveis do Agrupador"

oModel:GetModel("FOL_AZ0"  ):SetDescription(STR0010) //"Regras"
oModel:GetModel("FOL_DOT"  ):SetDescription(STR0011) //"Arquivos .DOT"
oModel:GetModel("FOL_USU"  ):SetDescription(STR0012) //"Usuários"
oModel:GetModel("FOL_EQU"  ):SetDescription(STR0013) //"Equipes"
oModel:GetModel("FOL_NEG"  ):SetDescription(STR0014) //"Unidades de Negocio"

oModel:bCommit := {|oModel| (CRMA910grv(oModel),.T.) }

oStructDOT:SetProperty('AZ1_CODDOT', MODEL_FIELD_VALID, FwBuildFeature( STRUCT_FEATURE_VALID,'ExistCpo( "AG1" )' ) )
oStructUSU:SetProperty('AZ2_CODENT', MODEL_FIELD_VALID, FwBuildFeature( STRUCT_FEATURE_VALID,'Empty( FwFldGet( "AZ2_CODENT" ) ) .Or. AO3->( dbSeek( xFilial( "AO3" )+ FwFldGet( "AZ2_CODENT" ) ) )' ) )
oStructEQU:SetProperty('AZ2_CODENT', MODEL_FIELD_VALID, FwBuildFeature( STRUCT_FEATURE_VALID,'Empty( FwFldGet( "AZ2_CODENT" ) ) .Or. ACA->( dbSeek( xFilial( "ACA" )+ FwFldGet( "AZ2_CODENT" ) ) )' ) )

//------------------------------------------------------------------------------
// Trigger USU
//------------------------------------------------------------------------------
aAux := FwStruTrigger(	'AZ2_CODENT'	 		 ,; 
						'AZ2_DSCENT'			 ,; 
						'UsrRetName(AZ2_CODENT)' ,; 
						.F.						 ,; 
						''						 ,; 
						0						 ,;  
						''						 )  

oStructUSU:AddTrigger( 	aAux[1]  , ;  // [01] identificador (ID) do campo de origem 
						aAux[2]  , ;  // [02] identificador (ID) do campo de destino 
						aAux[3]  , ;  // [03] Bloco de código de validação da execução do gatilho 
						aAux[4]  )    // [04] Bloco de código de execução do gatilho 

//------------------------------------------------------------------------------
// Trigger EQU
//------------------------------------------------------------------------------
aAux := FwStruTrigger(	'AZ2_CODENT'	  ,; 
						'AZ2_DSCENT'	  ,; 
						'ACA->ACA_DESCRI' ,; 
						.T.				  ,; 
						'ACA'			  ,; 
						1				  ,;  
						'xFilial("ACA")+M->AZ2_CODENT')  

oStructEQU:AddTrigger( 	aAux[1]  , ;  // [01] identificador (ID) do campo de origem 
						aAux[2]  , ;  // [02] identificador (ID) do campo de destino 
						aAux[3]  , ;  // [03] Bloco de código de validação da execução do gatilho 
						aAux[4]  )    // [04] Bloco de código de execução do gatilho 

Return oModel

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Monta interface do Níveis do Agrupador Dinamico.

@sample	ViewDef()
@param		Nenhum

@return	ExpO - Interface do Agrupador de Registros
@author	SI2901 - Cleyton F.Alves
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()

Local oStructAOL	:= FWFormStruct(2,"AOL",{|cCampo| AllTrim(cCampo) $ "AOL_CODAGR|AOL_RESUMO|AOL_ENTIDA|AOL_DSCENT|AOL_TIPO|"},/*lViewUsado*/)
Local oStructAOM	:= FWFormStruct(2,"AOM",/*bAvalCampo*/,/*lViewUsado*/)
Local oStructAZ0	:= FWFormStruct(2,"AZ0",/*bAvalCampo*/,/*lViewUsado*/)
Local oStructDOT	:= FWFormStruct(2,"AZ1",/*bAvalCampo*/,/*lViewUsado*/)
Local oStructUSU	:= FWFormStruct(2,"AZ2",/*bAvalCampo*/,/*lViewUsado*/)
Local oStructEQU	:= FWFormStruct(2,"AZ2",/*bAvalCampo*/,/*lViewUsado*/)
Local oStructNEG	:= FWFormStruct(2,"AZA",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel('CRMA910')
Local oView			:= Nil
Local oPanel		:= Nil
Local aAux          := {}

oView:=FWFormView():New()
oView:SetModel(oModel)

oView:AddGrid("VIEW_AZ0",oStructAZ0,"FOL_AZ0")
oView:AddGrid("VIEW_DOT",oStructDOT,"FOL_DOT")
oView:AddGrid("VIEW_USU",oStructUSU,"FOL_USU")
oView:AddGrid("VIEW_EQU",oStructEQU,"FOL_EQU")
oView:AddGrid("VIEW_NEG",oStructNEG,"FOL_NEG")

oStructAZ0:RemoveField("AZ0_CODAGR")
oStructAZ0:RemoveField("AZ0_CODNIV")
oStructAZ0:RemoveField("AZ0_DESAGR")
oStructAZ0:RemoveField("AZ0_DESNIV")
oStructAZ0:RemoveField("AZ0_CAMPO")
oStructAZ0:RemoveField("AZ0_EXPRES")
oStructAZ0:RemoveField("AZ0_CONENT")

oStructDOT:RemoveField("AZ1_CODAGR")
oStructDOT:RemoveField("AZ1_CODNIV")

oStructUSU:RemoveField("AZ2_CODAGR")
oStructUSU:RemoveField("AZ2_CODNIV")
oStructUSU:RemoveField("AZ2_ENTIDA")

oStructEQU:RemoveField("AZ2_CODAGR")
oStructEQU:RemoveField("AZ2_CODNIV")
oStructEQU:RemoveField("AZ2_ENTIDA")

oStructNEG:RemoveField("AZA_CODAGR")
oStructNEG:RemoveField("AZA_CODNIV")

oStructUSU:SetProperty('AZ2_CODENT', MVC_VIEW_LOOKUP,'AO3REG') 
oStructEQU:SetProperty('AZ2_CODENT', MVC_VIEW_LOOKUP,'ACAREG') 

oView:CreateVerticalBox("ESQUERDA",40)
oView:CreateVerticalBox("DIREITA" ,60)

//Painel Esquerdo
oView:AddOtherObject ("OBJ_TREE",{|oPanel| CRMA910Tree(oPanel,oView,oView:GetModel())})
oView:SetOwnerView("OBJ_TREE","ESQUERDA" )
oView:EnableTitleView("OBJ_TREE",STR0003) //"Agrupadores"

//Painel Direito Inferior
oView:CreateFolder('FOLDER','DIREITA')

oView:AddSheet('FOLDER','SHEET0',STR0010) //'Regras'
oView:AddSheet('FOLDER','SHEET1',STR0011) //'Arquivos'
oView:AddSheet('FOLDER','SHEET2',STR0012) //'Usuários'
oView:AddSheet('FOLDER','SHEET3',STR0013) //'Equipes'
oView:AddSheet('FOLDER','SHEET4',STR0014) //'Unidades de Negócio'

oView:CreateHorizontalBox( 'BOXFORM0', 100,,, 'FOLDER', 'SHEET0')
oView:CreateHorizontalBox( 'BOXFORM1', 100,,, 'FOLDER', 'SHEET1')
oView:CreateHorizontalBox( 'BOXFORM2', 100,,, 'FOLDER', 'SHEET2')
oView:CreateHorizontalBox( 'BOXFORM3', 100,,, 'FOLDER', 'SHEET3')
oView:CreateHorizontalBox( 'BOXFORM4', 100,,, 'FOLDER', 'SHEET4')

oView:SetOwnerView("VIEW_AZ0","BOXFORM0")
oView:SetOwnerView("VIEW_DOT","BOXFORM1")
oView:SetOwnerView("VIEW_USU","BOXFORM2")
oView:SetOwnerView("VIEW_EQU","BOXFORM3")
oView:SetOwnerView("VIEW_NEG","BOXFORM4")

oView:EnableTitleView("VIEW_AZ0",STR0010) //'Regras'
oView:EnableTitleView("VIEW_DOT",STR0019) //".DOT"
oView:EnableTitleView("VIEW_USU",STR0018) //"Permissões"
oView:EnableTitleView("VIEW_EQU",STR0018) //"Permissões"
oView:EnableTitleView("VIEW_NEG",STR0014) //'Unidades de Negócio'

Return oView

//------------------------------------------------------------------------------
/*/	{Protheus.doc} CRMA910Tree

Cria o objeto DbTree.

@sample		(oPanel,oViewActive,oMdlActive)

@param		ExpO1 - Panel AddOtherObject
ExpO2 - FWFormView Ativa
ExpO3 - MPFormModel Ativo

@return		Nenhum

@author		Cleyton F.Alves
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA910Tree(oPanel,oViewActive,oMdlActive)
	
Local oTree	 		:= Nil
Local oMdlAOLField	:= oMdlActive:GetModel("AOLMASTER")
Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local cAOLResumo	:= AOL->AOL_RESUMO

oTree := DbTree():New(0,0,000,000,oPanel,{|| .T. },{|| .T. },.T.)	// Adiciona a tree na view
oTree:Align := CONTROL_ALIGN_ALLCLIENT
oTree:AddItem(cAOLResumo+Space(200),"000","FOLDER12","FOLDER13",,,1)  // RAIZ //"Entidades"

// carregando a tree com os dados
If !oMdlAOMGrid:IsEmpty()
	CRMA910LdTree(oTree,oMdlActive)
EndIf

//Clique com botao esquerdo do mouse
oTree:BLClicked	:= {|| CRMA910TClick(oTree,oViewActive,oMdlActive) }

oTree:EndTree()

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc}

Funcao que marca e desmarca o DbTree

@sample		CRMA910TClick(oTree,oViewActive,oMdlActive)

@param		ExpO1 - Componente DBTree
ExpO2 - FwFormView do Agrupador de Registros
ExpO3 - MPFormModel do Agrupador de Registros

@return		Nenhum

@author		Cleyton F.Alves
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMA910TClick(oTree,oViewActive,oMdlActive)

Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local cIdTree		:= AllTrim(oTree:GetCargo())
Local cCodIntPos	:= ""
Local nLinAtu		:= 0
Local cCodAgr       := ""
Local cCodNiv       := ""

If cIdTree <> "000" .AND. oMdlAOMGrid:SeekLine({{"AOM_CODNIV",cIdTree}})
	
	If oMdlAOMGrid:GetValue("AOM_MSBLQL") == "2"
		
		nLinAtu	:= oMdlAOMGrid:GetLine()
		
		cCodIntPos	:= AllTrim(oMdlAOMGrid:GetValue("AOM_IDINT"))
		cCodAgr		:= oMdlAOMGrid:GetValue("AOM_CODAGR")
		cCodNiv		:= oMdlAOMGrid:GetValue("AOM_CODNIV")
		
		If 	AZ0->(dbSeek(xFilial("AZ0")+cCodAgr+cCodNiv)) .Or. ;
			AZ1->(dbSeek(xFilial("AZ1")+cCodAgr+cCodNiv)) .Or. ;
			AZ2->(dbSeek(xFilial("AZ2")+cCodAgr+cCodNiv)) .Or. ;
			AZA->(dbSeek(xFilial("AZA")+cCodAgr+cCodNiv))
			
			oTree:ChangeBmp("CHECKOK","CHECKOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
		Else
			oTree:ChangeBmp("","",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
		EndIf
		
		oMdlAOMGrid:GoLine(nLinAtu)
		
	Else
		MsgAlert(STR0005) //"Registro Bloqueado!"
	EndIf
	
EndIf

oViewActive:Refresh()

Return Nil

//------------------------------------------------------------------------------
/*	
{Protheus.doc}

Carrega o componente DbTree com os Níveis do Agrupador.

@sample		CRMA910LdTree(oTree,oMdlActive)

@param		ExpO1 - Componente DBTree
ExpO2 - MPFormModel do agrupador de registros

@return		Nenhum

@author		Cleyton F.Alves
@since		31/03/2015
@version	12
*/
//------------------------------------------------------------------------------
Static Function CRMA910LdTree(oTree,oMdlActive)
	
Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local oStructAOM	:= oMdlAOMGrid:GetStruct()
Local aCampos		:= oStructAOM:GetFields()
Local cCargoPos		:= ""
Local nX			:= 0
Local oMdlAOLGrid	:= Nil
Local oMdlAOLField	:= Nil

oMdlAOLField := oMdlActive:GetModel("AOLMASTER")
cAOLResumo 	 := oMdlAOLField:GetValue("AOL_RESUMO")

oMdlAOMGrid:GoLine(1)
cCargoPos := oMdlAOMGrid:GetValue("AOM_CODNIV")
For nX := 1 To oMdlAOMGrid:Length()
	oMdlAOMGrid:GoLine(nX)
	If oMdlAOMGrid:GetValue("AOM_NIVPAI") == "000"
		oTree:TreeSeek("000")
		CRMA910MTree(oTree,oMdlAOMGrid,aCampos,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	EndIf
Next nX
oMdlAOMGrid:GoLine(1)

oTree:TreeSeek(cCargoPos)

Return Nil

//------------------------------------------------------------------------------
/*/ {Protheus.doc} CRMA910MTree

Funcao recursiva para montar os níveis do DBTree.

@sample		CRMA910MTree(oTree,oMdlAOMGrid,aCampos,cNivelPai)

@param		ExpO1 - Componente DBTree
ExpO2 - ModelGrid Nível do Agrupador
ExpC3 - Campos da tabela AOM
ExpC4 - Codigo do Nível Pai.

@return		Verdadeiro

@author		Cleyton F.Alves
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMA910MTree(oTree,oMdlAOMGrid,aCampos,cNivelPai)

Local nLinha  := 0
Local nX	  := 0
Local cCodAgr := oMdlAOMGrid:GetValue("AOM_CODAGR")
Local cCodNiv := oMdlAOMGrid:GetValue("AOM_CODNIV")

oTree:AddItem(oMdlAOMGrid:GetValue("AOM_DESCRI"),oMdlAOMGrid:GetValue("AOM_CODNIV"),"","",,,2)

If 	AZ0->(dbSeek(xFilial("AZ0")+cCodAgr+cCodNiv)) .Or. ;
	AZ1->(dbSeek(xFilial("AZ1")+cCodAgr+cCodNiv)) .Or. ;
	AZ2->(dbSeek(xFilial("AZ2")+cCodAgr+cCodNiv)) .Or. ;
	AZA->(dbSeek(xFilial("AZA")+cCodAgr+cCodNiv))
			
	oTree:ChangeBmp("CHECKOK","CHECKOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
Else
	oTree:ChangeBmp("","",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
EndIf

If oMdlAOMGrid:SeekLine({{"AOM_NIVPAI",cNivelPai}})
	nLinha := oMdlAOMGrid:GetLine()
	For nX := nLinha To oMdlAOMGrid:Length()
		oMdlAOMGrid:GoLine(nX)
		If oMdlAOMGrid:GetValue("AOM_NIVPAI") == cNivelPai
			oTree:TreeSeek(cNivelPai)
			CRMA910MTree(oTree,oMdlAOMGrid,aCampos,oMdlAOMGrid:GetValue("AOM_CODNIV"))
			oMdlAOMGrid:GoLine(nX)
		EndIf
	Next nX
EndIf

Return(.T.)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRMA910SZ2

Retorna os agrupador selecionado pelo usuario.

@sample	CRMA910SZ2(oMdlAOL,cCodAgrup)

@param	Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		05/04/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRMA910SZ2(oModel,oMdlSZ2,cEntida)

Local aLoadAZ2    := {}
Local oStructSZ2  := oMdlSZ2:GetStruct()
Local aCampos     := aClone(oStructSZ2:GetFields())
Local cMacro      := ""
Local nLinha      := 0
Local nY          := 0

Local oMdlAOMGrid := oModel:GetModel("AOMDETAIL")
Local cCodAgr     := oMdlAOMGrid:GetValue("AOM_CODAGR")
Local cCodNiv     := oMdlAOMGrid:GetValue("AOM_CODNIV")

AZ2->(dbSeek(xFilial("AZ2")+cCodAgr+cCodNiv+cEntida))

While 	AZ2->(!Eof()) .And. ;
		AZ2->AZ2_FILIAL == xFilial("AZ2") .And. ;
		AZ2->AZ2_CODAGR == cCodAgr .And. ;
		AZ2->AZ2_CODNIV == cCodNiv .And. ;
		AllTrim(AZ2->AZ2_ENTIDA) = AllTrim(cEntida)
	
	nLinha++
	aAdd(aLoadAZ2,{nLinha,Array(Len(aCampos))})
	
	For nY := 1 To Len(aCampos)
		If ALlTrim(aCampos[nY][MODEL_FIELD_IDFIELD]) == 'AZ2_DSCENT' 
			If cEntida == 'ACA'
				cMacro := 'Posicione("ACA",1,xFilial("ACA")+AZ2->AZ2_CODENT,"ACA_DESCRI")' 
			Else
				cMacro := 'UsrRetName(AZ2->AZ2_CODENT)'
			EndIf 

		ElseIf !aCampos[nY][MODEL_FIELD_VIRTUAL]
			cMacro := "AZ2->"+ALlTrim(aCampos[nY][MODEL_FIELD_IDFIELD])
		Else
			cMacro := ALlTrim(aCampos[nY][MODEL_FIELD_INIT])
		EndIf
		
		aLoadAZ2[nLinha][2][nY]    := &cMacro
	Next nY
	
	AZ2->(DbSkip())
EndDo

Return(aLoadAZ2)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRMA910GRV

Retorna os agrupador selecionado pelo usuario.

@sample	CRMA910GRV(oMODEL)

@param	Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		05/04/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRMA910GRV(oModel)

Local oMdlAOM := oModel:GetModel("AOMDETAIL")
Local oMdlAZ0 := oModel:GetModel("FOL_AZ0")
Local oMdlDOT := oModel:GetModel("FOL_DOT")
Local oMdlUSU := oModel:GetModel("FOL_USU")
Local oMdlEQU := oModel:GetModel("FOL_EQU")
Local oMdlUNI := oModel:GetModel("FOL_NEG")

Local oStructAOM := oMdlAOM:GetStruct()
Local oStructAZ0 := oMdlAZ0:GetStruct()
Local oStructDOT := oMdlDOT:GetStruct()
Local oStructUSU := oMdlUSU:GetStruct()
Local oStructEQU := oMdlEQU:GetStruct()
Local oStructUNI := oMdlUNI:GetStruct()

Local aCamposAOM := oStructAOM:GetFields()
Local aCamposAZ0 := oStructAZ0:GetFields()
Local aCamposDOT := oStructDOT:GetFields()
Local aCamposUSU := oStructUSU:GetFields()
Local aCamposEQU := oStructEQU:GetFields()
Local aCamposUNI := oStructUNI:GetFields()
Local aCamposREC := {}
Local lAdiciona  := {}
Local lSeek      := .F.

Local nW := 0
Local nX := 0
Local nY := 0
Local nZ := 0

For nz := 1 To oMdlAOM:Length()
	
	oMdlAOM:GoLine(nZ)
	
	cCodAgr	   := oMdlAOM:GetValue("AOM_CODAGR")
	cCodNiv	   := oMdlAOM:GetValue("AOM_CODNIV")
	
	//----------------------
	//Gravação da Tabela AZ0
	//----------------------
	aCamposREC := {}
	For nW := 1 To oMdlAZ0:Length()
		oMdlAZ0:GoLine(nW)

		If !oMdlAZ0:IsDeleted()

			For nY := 1 To Len(aCamposAZ0)
					
				If !aCamposAZ0[nY][MODEL_FIELD_VIRTUAL]
							
						lAdiciona := .F.
							
						If ValType(oMdlAZ0:GetValue(ALlTrim(aCamposAZ0[nY,MODEL_FIELD_IDFIELD]))) $ "CM"
							If !Empty(oMdlAZ0:GetValue(ALlTrim(aCamposAZ0[nY,MODEL_FIELD_IDFIELD])))
								lAdiciona := .T.
							EndIf
						ElseIf ValType(oMdlAZ0:GetValue(ALlTrim(aCamposAZ0[nY,MODEL_FIELD_IDFIELD]))) == "N"
							If oMdlAZ0:GetValue(ALlTrim(aCamposAZ0[nY,MODEL_FIELD_IDFIELD])) <= 0
								lAdiciona := .T.
							EndIf
						ElseIf ValType(oMdlAZ0:GetValue(ALlTrim(aCamposAZ0[nY,MODEL_FIELD_IDFIELD]))) == "D"
							If !Empty(DtoS(oMdlAZ0:GetValue(ALlTrim(aCamposAZ0[nY,MODEL_FIELD_IDFIELD]))))
								lAdiciona := .T.
							EndIf
						Else
							lAdiciona := .T.
						EndIf
						
						If lAdiciona
							
							nX := aScan(aCamposREC,{|a| a[2] == nW })
							
							If nX <= 0
								aAdd(aCamposREC,{{},nW})
								nX := Len(aCamposREC)
							EndIf
							
							aAdd(aCamposREC[nX,1],{	"AZ0->"+ALlTrim(aCamposAZ0[nY,MODEL_FIELD_IDFIELD]),;
													oMdlAZ0:GetValue(ALlTrim(aCamposAZ0[nY,MODEL_FIELD_IDFIELD]))})
					EndIf
				EndIf
			Next nY
		EndIf
	Next nW

 	AZ0->(dbSeek(xFilial("AZ0")+cCodAgr+cCodNiv))

	While AZ0->(!Eof()) .And. AZ0->AZ0_FILIAL == xFilial("AZ0") .And. AZ0->AZ0_CODAGR == cCodAgr .And. AZ0->AZ0_CODNIV == cCodNiv 
		RecLock("AZ0",.F.)
		dbDelete()
		MsUnLock()
		AZ0->(dbSkip())
	EndDo

	For nX := 1 To Len(aCamposREC)
		RecLock("AZ0",.T.)
		For nY := 1 To Len(aCamposREC[nX,1])
			&(aCamposREC[nX,1,nY,1]) := aCamposREC[nX,1,nY,2]
		Next nY
		AZ0->AZ0_FILIAL := xFilial("AZ0")
		AZ0->AZ0_CODAGR := cCodAgr
		AZ0->AZ0_CODNIV := cCodNiv
		MsUnLock()
	Next
	
	//----------------------
	//Gravação da Tabela AZ1
	//----------------------
	aCamposREC := {}
	For nW := 1 To oMdlDOT:Length()
		
		oMdlDOT:GoLine(nW)
		If !oMdlDOT:IsDeleted()
			For nY := 1 To Len(aCamposDOT)
				
				If !aCamposDOT[nY][MODEL_FIELD_VIRTUAL]
					
						lAdiciona := .F.
						
						If ValType(oMdlDOT:GetValue(ALlTrim(aCamposDOT[nY,MODEL_FIELD_IDFIELD]))) $ "CM"
							If !Empty(oMdlDOT:GetValue(ALlTrim(aCamposDOT[nY,MODEL_FIELD_IDFIELD])))
								lAdiciona := .T.
							EndIf
						ElseIf ValType(oMdlDOT:GetValue(ALlTrim(aCamposDOT[nY,MODEL_FIELD_IDFIELD]))) == "N"
							If oMdlDOT:GetValue(ALlTrim(aCamposDOT[nY,MODEL_FIELD_IDFIELD])) <= 0
								lAdiciona := .T.
							EndIf
						ElseIf ValType(oMdlDOT:GetValue(ALlTrim(aCamposDOT[nY,MODEL_FIELD_IDFIELD]))) == "D"
							If !Empty(DtoS(oMdlDOT:GetValue(ALlTrim(aCamposDOT[nY,MODEL_FIELD_IDFIELD]))))
								lAdiciona := .T.
							EndIf
						Else
							lAdiciona := .T.
						EndIf
						
						If lAdiciona
							
							nX := aScan(aCamposREC,{|a| a[2] == nW })
							
							If nX <= 0
								aAdd(aCamposREC,{{},nW})
								nX := Len(aCamposREC)
							EndIf
							
							aAdd(aCamposREC[nX,1],{	"AZ1->"+ALlTrim(aCamposDOT[nY,MODEL_FIELD_IDFIELD])	,;
													oMdlDOT:GetValue(ALlTrim(aCamposDOT[nY,MODEL_FIELD_IDFIELD]))})
						EndIf
				EndIf
			Next nY
		EndIf
	Next nW
	
 	AZ1->(dbSeek(xFilial("AZ1")+cCodAgr+cCodNiv))

	While AZ1->(!Eof()) .And. AZ1->AZ1_FILIAL == xFilial("AZ1") .And. AZ1->AZ1_CODAGR == cCodAgr .And. AZ1->AZ1_CODNIV == cCodNiv 
		RecLock("AZ1",.F.)
		dbDelete()
		MsUnLock()
		AZ1->(dbSkip())
	EndDo

	For nX := 1 To Len(aCamposREC)
		RecLock("AZ1",.T.)
		For nY := 1 To Len(aCamposREC[nX,1])
			&(aCamposREC[nX,1,nY,1]) := aCamposREC[nX,1,nY,2]
		Next nY
		AZ1->AZ1_FILIAL := xFilial("AZ1")
		AZ1->AZ1_CODAGR := cCodAgr
		AZ1->AZ1_CODNIV := cCodNiv
		MsUnLock()
	Next
	
	//----------------------------
	//Gravação da Tabela AZ2 - USU
	//----------------------------
	aCamposREC := {}
	For nW := 1 To oMdlUSU:Length()
		
		oMdlUSU:GoLine(nW)
		If !oMdlUSU:IsDeleted()
			For nY := 1 To Len(aCamposUSU)
				
				If !aCamposUSU[nY][MODEL_FIELD_VIRTUAL]
					
						lAdiciona := .F.
						
						If ValType(oMdlUSU:GetValue(ALlTrim(aCamposUSU[nY,MODEL_FIELD_IDFIELD]))) $ "CM"
							If !Empty(oMdlUSU:GetValue(ALlTrim(aCamposUSU[nY,MODEL_FIELD_IDFIELD])))
								lAdiciona := .T.
							EndIf
						ElseIf ValType(oMdlUSU:GetValue(ALlTrim(aCamposUSU[nY,MODEL_FIELD_IDFIELD]))) == "N"
							If oMdlUSU:GetValue(ALlTrim(aCamposUSU[nY,MODEL_FIELD_IDFIELD])) <= 0
								lAdiciona := .T.
							EndIf
						ElseIf ValType(oMdlUSU:GetValue(ALlTrim(aCamposUSU[nY,MODEL_FIELD_IDFIELD]))) == "D"
							If !Empty(DtoS(oMdlUSU:GetValue(ALlTrim(aCamposUSU[nY,MODEL_FIELD_IDFIELD]))))
								lAdiciona := .T.
							EndIf
						Else
							lAdiciona := .T.
						EndIf
						
						If lAdiciona
							
							nX := aScan(aCamposREC,{|a| a[2] == nW })
							
							If nX <= 0
								aAdd(aCamposREC,{{},nW})
								nX := Len(aCamposREC)
							EndIf
							
							aAdd(aCamposREC[nX,1],{	"AZ2->"+ALlTrim(aCamposUSU[nY,MODEL_FIELD_IDFIELD])				,;
								oMdlUSU:GetValue(ALlTrim(aCamposUSU[nY,MODEL_FIELD_IDFIELD]))	})
						EndIf
				EndIf
			Next nY
		EndIf
	Next nW
	
	AZ2->(dbSeek(xFilial("AZ2")+cCodAgr+cCodNiv+"AO3"))

	While AZ2->(!Eof()) .And. AZ2->AZ2_FILIAL == xFilial("AZ2") .And. AZ2->AZ2_CODAGR == cCodAgr .And. AZ2->AZ2_CODNIV == cCodNiv .And. AZ2->AZ2_ENTIDA == "AO3"
		RecLock("AZ2",.F.)
		dbDelete()
		MsUnLock()
		AZ2->(dbSkip())
	EndDo

	For nX := 1 To Len(aCamposREC)
		
		RecLock("AZ2",.T.)
		For nY := 1 To Len(aCamposREC[nX,1])
			&(aCamposREC[nX,1,nY,1]) := aCamposREC[nX,1,nY,2]
		Next nY
		AZ2->AZ2_FILIAL := xFilial("AZ2")
		AZ2->AZ2_CODAGR := cCodAgr
		AZ2->AZ2_CODNIV := cCodNiv
		AZ2->AZ2_ENTIDA := "AO3"
		MsUnLock()
		
	Next
	
	//----------------------------
	//Gravação da Tabela AZ2 - EQU
	//----------------------------
	aCamposREC := {}
	For nW := 1 To oMdlEQU:Length()
		
		oMdlEQU:GoLine(nW)
		If !oMdlEQU:IsDeleted()
			For nY := 1 To Len(aCamposEQU)
				
				If !aCamposEQU[nY][MODEL_FIELD_VIRTUAL]
					
						lAdiciona := .F.
						
						If ValType(oMdlEQU:GetValue(ALlTrim(aCamposEQU[nY,MODEL_FIELD_IDFIELD]))) $ "CM"
							If !Empty(oMdlEQU:GetValue(ALlTrim(aCamposEQU[nY,MODEL_FIELD_IDFIELD])))
								lAdiciona := .T.
							EndIf
						ElseIf ValType(oMdlEQU:GetValue(ALlTrim(aCamposEQU[nY,MODEL_FIELD_IDFIELD]))) == "N"
							If oMdlEQU:GetValue(ALlTrim(aCamposEQU[nY,MODEL_FIELD_IDFIELD])) <= 0
								lAdiciona := .T.
							EndIf
						ElseIf ValType(oMdlEQU:GetValue(ALlTrim(aCamposEQU[nY,MODEL_FIELD_IDFIELD]))) == "D"
							If !Empty(DtoS(oMdlEQU:GetValue(ALlTrim(aCamposEQU[nY,MODEL_FIELD_IDFIELD]))))
								lAdiciona := .T.
							EndIf
						Else
							lAdiciona := .T.
						EndIf
						
						If lAdiciona
							
							nX := aScan(aCamposREC,{|a| a[2] == nW })
							
							If nX <= 0
								aAdd(aCamposREC,{{},nW})
								nX := Len(aCamposREC)
							EndIf
							
							aAdd(aCamposREC[nX,1],{	"AZ2->"+ALlTrim(aCamposEQU[nY,MODEL_FIELD_IDFIELD])				,;
								oMdlEQU:GetValue(ALlTrim(aCamposEQU[nY,MODEL_FIELD_IDFIELD]))	})
						EndIf
				EndIf
			Next nY
		EndIf
	Next nW
	
 	AZ2->(dbSeek(xFilial("AZ2")+cCodAgr+cCodNiv+"ACA"))

	While AZ2->(!Eof()) .And. AZ2->AZ2_FILIAL == xFilial("AZ2") .And. AZ2->AZ2_CODAGR == cCodAgr .And. AZ2->AZ2_CODNIV == cCodNiv .And. AZ2->AZ2_ENTIDA == "ACA"
		RecLock("AZ2",.F.)
		dbDelete()
		MsUnLock()
		AZ2->(dbSkip())
	EndDo
 
	For nX := 1 To Len(aCamposREC)
		
		RecLock("AZ2",.T.)
		For nY := 1 To Len(aCamposREC[nX,1])
			&(aCamposREC[nX,1,nY,1]) := aCamposREC[nX,1,nY,2]
		Next nY
		AZ2->AZ2_FILIAL := xFilial("AZ2")
		AZ2->AZ2_CODAGR := cCodAgr
		AZ2->AZ2_CODNIV := cCodNiv
		AZ2->AZ2_ENTIDA := "ACA"
		MsUnLock()
		
	Next
	//----------------------
	//Gravação da Tabela AZA
	//----------------------
	aCamposREC := {}
	For nW := 1 To oMdlUNI:Length()
		
		oMdlUNI:GoLine(nW)
		If !oMdlUNI:IsDeleted()
			For nY := 1 To Len(aCamposUNI)
				
				If !aCamposUNI[nY][MODEL_FIELD_VIRTUAL]
					
					lAdiciona := .F.
						
					If ValType(oMdlUNI:GetValue(ALlTrim(aCamposUNI[nY,MODEL_FIELD_IDFIELD]))) $ "CM"
						If !Empty(oMdlUNI:GetValue(ALlTrim(aCamposUNI[nY,MODEL_FIELD_IDFIELD])))
							lAdiciona := .T.
						EndIf
					ElseIf ValType(oMdlUNI:GetValue(ALlTrim(aCamposUNI[nY,MODEL_FIELD_IDFIELD]))) == "N"
						If oMdlUNI:GetValue(ALlTrim(aCamposUNI[nY,MODEL_FIELD_IDFIELD])) <= 0
							lAdiciona := .T.
						EndIf
					ElseIf ValType(oMdlUNI:GetValue(ALlTrim(aCamposUNI[nY,MODEL_FIELD_IDFIELD]))) == "D"
						If !Empty(DtoS(oMdlUNI:GetValue(ALlTrim(aCamposUNI[nY,MODEL_FIELD_IDFIELD]))))
							lAdiciona := .T.
						EndIf
					Else
						lAdiciona := .T.
					EndIf
					
					If lAdiciona
						
						nX := aScan(aCamposREC,{|a| a[2] == nW })
						
						If nX <= 0
							aAdd(aCamposREC,{{},nW})
							nX := Len(aCamposREC)
						EndIf
						
						aAdd(aCamposREC[nX,1],{	"AZA->"+ALlTrim(aCamposUNI[nY,MODEL_FIELD_IDFIELD])	,;
												oMdlUNI:GetValue(ALlTrim(aCamposUNI[nY,MODEL_FIELD_IDFIELD]))})
					EndIf
				EndIf
			Next nY
		EndIf
	Next nW
	
 	AZA->(dbSeek(xFilial("AZA")+cCodAgr+cCodNiv))

	While AZA->(!Eof()) .And. AZA->AZA_FILIAL == xFilial("AZA") .And. AZA->AZA_CODAGR == cCodAgr .And. AZA->AZA_CODNIV == cCodNiv 
		RecLock("AZA",.F.)
		dbDelete()
		MsUnLock()
		AZA->(dbSkip())
	EndDo

	For nX := 1 To Len(aCamposREC)
		RecLock("AZA",.T.)
		For nY := 1 To Len(aCamposREC[nX,1])
			&(aCamposREC[nX,1,nY,1]) := aCamposREC[nX,1,nY,2]
		Next nY
		AZA->AZA_FILIAL := xFilial("AZA")
		AZA->AZA_CODAGR := cCodAgr
		AZA->AZA_CODNIV := cCodNiv
		MsUnLock()
	Next
	
Next nZ

Return()

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRMA910AZ0

Retorna os agrupador selecionado pelo usuario.

@sample	CRMA910AZ0()

@param	Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		05/04/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Function CRMA910AZ0()

Local oMdlAct := FwModelActive()
Local oMdlAZ0 := oMdlAct:GetModel("FOL_AZ0")
Local cEntida := oMdlAZ0:GetValue("AZ0_ENTIDA")
Local cCodRet := ""

If !Empty(cEntida)
	
	If cEntida == "SA1"
		cCodRet := "SA1AZ0"
	ElseIf cEntida == "AO3"
		cCodRet := "AO3AZO"
	Else
		cCodRet := cEntida
	EndIf
	
EndIf

Return(cCodRet)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRMA910LOOK

Retorna os agrupador selecionado pelo usuario.

@sample	CRMA910LAOOK()

@param	Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		05/04/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Function CRMA910LOOK()

Local oMdlAct := FwModelActive()
Local cConPad := ""
Local cAlCPad := ""
Local cCodRet := ""
Local lRet    := .F.
Local aDadSX2 := {}

Static cRetConPad := ""

If oMdlAct <> Nil 

	cConPad	:= FwFldGet("AZ0_CONENT")
	cAlCPad	:= FwFldGet("AZ0_ENTIDA")

	If !Empty(cConPad)

		lRet := ConPad1(,,,cConPad)
		If lRet
			cCodRet := (cAlCPad)->&(CRMA910F3(cConPad))
		EndIf
	EndIf

	cRetConPad := AllTrim(cCodRet) 
EndIf

Return(lRet)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRMA910RET

Retorna os agrupador selecionado pelo usuario.

@sample	CRMA910RET(oMdlAOL,cCodAgrup)

@param	Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		05/04/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Function CRMA910RET()
Return(cRetConPad)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRMA910F3

Retorna a chave da consulta F3 para utilizar na macro do LOOKUP

@sample	CRMA910F3(cCodConPad)

@param	Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		05/04/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Function CRMA910F3(cCodConPad)

aSave      := SXB->(GetArea())
cCodConPad := PadR(cCodConPad,6)
cRetConPad := ""

SXB->(dbSetOrder(1))
SXB->(dbSeek(cCodConPad+"5"))
While SXB->(!Eof()) .And. SXB->(XB_ALIAS+XB_TIPO) == cCodConPad+"5"

	If !Empty(cRetConPad)
		cRetConPad += " + "
	EndIf 
	cRetConPad += AllTrim(SXB->XB_CONTEM)
	
	SXB->(dbSkip())
EndDo

RestArea(aSave)

Return(cRetConPad)

