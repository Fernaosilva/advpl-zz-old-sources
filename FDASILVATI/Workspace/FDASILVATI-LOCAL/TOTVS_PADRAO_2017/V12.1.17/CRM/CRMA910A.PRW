#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "DBTREE.CH"
#INCLUDE "CRMA910.CH"


Static _oTree	 := Nil
Static aRetGrid  := {}
Static aVldVar	 := {}

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Monta modelo de dados do Níveis do Agrupador Dinamico.
@sample		CRMA910A()
@param		Nenhum
@return		ExpO - Array com niveis selecionados
@author		SI2901 - Cleyton F.Alves
@since		11/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA910A( cVarClie,cVarPros )
	
Local oMdlProp	:= FwModelActivate()
Local oModel 	:= Nil
Local oMdlAOL	:= Nil
Local oMdlAOM	:= Nil
Local oView		:= Nil
Local oExecView := Nil
Local aLoadAOL  := {}
Local aButtons  := {}
Local aReturn   := {}

aVldVar := {cVarClie,cVarPros}

AOL->(dbSetOrder(1))
AOM->(dbSetOrder(1))
AZ0->(dbSetOrder(1))
AZ1->(dbSetOrder(1))
AZ2->(dbSetOrder(1))

oModel:= FWLoadModel("CRMA910A")

oModel:SetOperation(MODEL_OPERATION_UPDATE)

oModel:GetModel('AOLDETAIL'):SetNoDeleteLine(.T.)
oModel:GetModel('AOLDETAIL'):SetNoInsertLine(.T.)
oModel:GetModel('AOLDETAIL'):SetNoUpdateLine(.F.)
		
oModel:GetModel('AOMDETAIL'):SetNoDeleteLine(.T.)
oModel:GetModel('AOMDETAIL'):SetNoInsertLine(.T.)
oModel:GetModel('AOMDETAIL'):SetNoUpdateLine(.F.)

oModel:Activate()
		
aButtons := { {.F.,Nil},{.F.,Nil}    ,{.F.,Nil}    ,{.F.,Nil},{.F.,Nil},;
			  {.F.,Nil},{.T.,STR0020},{.T.,STR0021},{.F.,Nil},{.F.,Nil},;
			  {.F.,Nil},{.F.,Nil}    ,{.F.,Nil}    ,{.F.,Nil}}

oView := FWLoadView("CRMA910A")
oView:SetModel(oModel)

oMdlAOL  := oModel:GetModel("AOLDETAIL")
oMdlAOM  := oModel:GetModel("AOMDETAIL")

aLoadAOL := CRM910AOL(oMdlAOL)
	
If Len(aLoadAOL) > 0 
							
	oExecView := FWViewExec():New()
	oExecView:SetTitle(STR0001) //"Regras para Comercialização"
	oExecView:SetView(oView)
	oExecView:SetModal(.F.)
	oExecView:SetOperation(MODEL_OPERATION_UPDATE)
	oExecView:SetButtons(aButtons)
	oExecView:SetSize(450,450)
	oExecView:OpenView(.F.)
Else
	MsgAlert(STR0024)
EndIf

aReturn  := aClone(aRetGrid)
oModel:DeActivate()
aRetGrid := {}	

FwModelActivate(oMdlProp)	

Return(aReturn)

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Monta modelo de dados do Níveis do Agrupador Dinamico.
@sample		ModelDef()
@param		Nenhum
@return		ExpO - Modelo de Dados
@author		SI2901 - Cleyton F.Alves
@since		11/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel 	 := Nil
Local oMdlAOL    := Nil
Local oMdlAOM    := Nil

Local oStructCAB := FWFormModelStruct():New()
Local oStructAOL := FWFormStruct(1,"AOL"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructAOM := FWFormStruct(1,"AOM"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local bCarga	 := {|| {xFilial("AOL")}}
Local oModel 	 := Nil

oStructCAB:AddField("","","CABEC_FILIAL","C",FwSizeFilial(),0)
oStructAOL:AddField("","","AOL_MARK"	,"L",1,0,{|oMdlAOL| CRMVMarkAOL(oMdlAOL)},Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructAOM:AddField("","","AOM_MARK"	,"L",1,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

oModel := MPFormModel():New("CRMA910A",/*bPreValidacao*/,/*bPosVldMdl*/,/*bCommitMdl*/,/*bCancel*/)

oModel:AddFields("CABMASTER",/*cOwner*/,oStructCAB,/*bPreValidacao*/,/*bPosVldMdl*/,bCarga)
oModel:AddGrid("AOLDETAIL" ,"CABMASTER",oStructAOL,/*bPreValid*/    ,/*bPosVldMdl*/,/*bLoad*/  )
oModel:AddGrid("AOMDETAIL" ,"AOLDETAIL",oStructAOM,/*bLinPre  */    ,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)

oModel:SetRelation("AOLDETAIL",{{"AOL_FILIAL","xFilial('AOL')"}},AOL->(IndexKey(1)))
oModel:SetRelation("AOMDETAIL",{{"AOM_FILIAL","xFilial('AOM')"},{"AOM_CODAGR","AOL_CODAGR"}},AOM->(IndexKey(1)))

oModel:GetModel("AOLDETAIL"):bLoad:={|oMdlAOL| CRM910AOL(oMdlAOL) }
oModel:GetModel("AOLDETAIL"):SetOptional(.T.)
oModel:GetModel("AOLDETAIL"):SetOnlyQuery(.T.)

oModel:GetModel("AOMDETAIL"):bLoad:={|oMdlAOM| CRM910AOM(oMdlAOM,oModel:GetModel("AOLDETAIL"):GetValue("AOL_CODAGR")) }
oModel:GetModel("AOMDETAIL"):SetOptional(.T.)
oModel:GetModel("AOMDETAIL"):SetOnlyQuery(.T.)

oModel:SetPrimaryKey({""})

oModel:GetModel("CABMASTER"):SetDescription(STR0002) //"Agrupador de Registros"
oModel:GetModel("AOLDETAIL"):SetDescription(STR0003) //"Agrupadores"
oModel:GetModel("AOMDETAIL"):SetDescription(STR0004) //"Níveis do Agrupador"

oModel:SetDescription(STR0001) //"Regras para Comercialização"

oModel:bCommit := {|oModel| (CRM910Agrv(oModel),.T.) }

Return oModel

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Monta interface do Níveis do Agrupador Dinamico.

@sample	ViewDef()
@param		Nenhum

@return	ExpO - Interface do Agrupador de Registros
@author	SI2901 - Cleyton F.Alves
@since		11/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()

Local oStructAOL	:= FWFormStruct(2,"AOL",{|cCampo| AllTrim(cCampo) $ "AOL_CODAGR|AOL_RESUMO|AOL_ENTIDA|AOL_DSCENT|AOL_TIPO|"},/*lViewUsado*/)
Local oStructAOM	:= FWFormStruct(2,"AOM",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel('CRMA910A')
Local oView			:= Nil
Local oPanel		:= Nil

oStructAOL:AddField("AOL_MARK","01","Forecast","Forecast",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructAOM:AddField("AOM_MARK","01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

oView:=FWFormView():New()
oView:SetModel(oModel)
oView:AddGrid("VIEW_AOL",oStructAOL,"AOLDETAIL")

oView:CreateHorizontalBox("SUPERIOR",50)
oView:CreateHorizontalBox("INFERIOR",50)

oView:AddOtherObject ("OBJ_TREE",{|oPanel| CRM910ATree(oPanel,oView,oView:GetModel())})
oView:SetViewProperty('VIEW_AOL',"CHANGELINE",{ { || CRMA910ALdTree(Nil,oView:GetModel()) }})

//Painel Superior
oView:SetOwnerView("VIEW_AOL","SUPERIOR")
oView:EnableTitleView("VIEW_AOL",STR0003) //"Agrupadores"

//Painel Inferior Direito
oView:SetOwnerView("OBJ_TREE","INFERIOR" )
oView:EnableTitleView("OBJ_TREE",STR0004) //"Agrupadores"


Return oView

//------------------------------------------------------------------------------
/*/	{Protheus.doc} CRM910ATree

Cria o objeto DbTree.

@sample		(oPanel,oViewActive,oMdlActive)

@param		ExpO1 - Panel AddOtherObject
ExpO2 - FWFormView Ativa
ExpO3 - MPFormModel Ativo

@return		Nenhum

@author		Cleyton F.Alves
@since		11/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRM910ATree(oPanel,oViewActive,oMdlActive)
	
Local oTree	 		:= Nil
Local oMdlAOLGrid	:= oMdlActive:GetModel("AOLDETAIL")
Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local cAOLResumo	:= AOL->AOL_RESUMO

oTree := DbTree():New(0,0,000,000,oPanel,{|| .T. },{|| .T. },.T.)	// Adiciona a tree na view
oTree:Align := CONTROL_ALIGN_ALLCLIENT
oTree:AddItem(cAOLResumo+Space(200),CRMA580Root(),"FOLDER12","FOLDER13",,,1)  // RAIZ //"Entidades

// carregando a tree com os dados
If !oMdlAOMGrid:IsEmpty()
	CRMA910ALdTree(oTree,oMdlActive)
EndIf

//Clique com botao esquerdo do mouse
oTree:BLClicked	:= {|| CRM910ATClick(oTree,oViewActive,oMdlActive) }

oTree:EndTree()
CRMA580DSTree(oTree)

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc}

Funcao que marca e desmarca o DbTree

@sample		CRM910ATClick(oTree,oViewActive,oMdlActive)

@param		ExpO1 - Componente DBTree
			ExpO2 - FwFormView do Agrupador de Registros
			ExpO3 - MPFormModel do Agrupador de Registros

@return		Nenhum

@author		Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM910ATClick(oTree,oViewActive,oMdlActive)

Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local cIdTree		:= AllTrim(oTree:GetCargo())
Local cCodIntPos	:= ""
Local nLinAtu		:= 0
Local cCodAgr       := ""
Local cCodNiv       := ""
Local cCodTab		:= GetNextAlias()
Local cCodUsu		:= RetCodUsr()
Local cQuery		:= ""
Local nTamGrid		:= 1
Local nx			:= 0
Local lAcess		:= .T.
Local lMarkUniq		:= .F.
Local lC910AUNQ		:= ExistBlock("CR910AUNQ")

If lC910AUNQ
	lMarkUniq := ExecBlock("CR910AUNQ",.F.,.F.,{oMdlAOMGrid})
EndIf

If lMarkUniq
	nTamGrid := oMdlAOMGrid:Length()
EndIf

If cIdTree <> CRMA580Root() .AND. oMdlAOMGrid:SeekLine({{"AOM_CODNIV",cIdTree}})
	
	If oMdlAOMGrid:GetValue("AOM_MSBLQL") <> "1"
		
		nLinAtu	:= oMdlAOMGrid:GetLine()
		
		For nx := 1 To nTamGrid

			If lMarkUniq
				oMdlAOMGrid:GoLine(nx)
			Else
				oMdlAOMGrid:GoLine(nLinAtu)
			EndIf
		
			lAcess := CRMVAccess( oMdlAOMGrid ) 	
		
			If lAcess
				If lMarkUniq
					If nx == nLinAtu
						oTree:ChangeBmp("LBOK","LBOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
						oMdlAOMGrid:SetValue("AOM_MARK",.T.)
					Else
						oTree:ChangeBmp("LBNO","LBNO",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
						oMdlAOMGrid:SetValue("AOM_MARK",.F.)
					EndIf
				Else
					If oMdlAOMGrid:GetValue("AOM_MARK")
						oTree:ChangeBmp("LBNO","LBNO",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
						oMdlAOMGrid:SetValue("AOM_MARK",.F.)
					Else
						oTree:ChangeBmp("LBOK","LBOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
						oMdlAOMGrid:SetValue("AOM_MARK",.T.)
					EndIf
				EndIf	
			Else
				oTree:ChangeBmp("","",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
				oMdlAOMGrid:SetValue("AOM_MARK",.F.)
			Endif
		
		Next nx
		
		oMdlAOMGrid:GoLine(nLinAtu)
		
	Else
		MsgAlert(STR0005) //"Registro Bloqueado!"
	EndIf
	
EndIf

oViewActive:Refresh()

Return Nil

//------------------------------------------------------------------------------
/*/	{Protheus.doc}

Carrega o componente DbTree com os Níveis do Agrupador.

@sample		CRMA910ALdTree(oTree,oMdlActive)

@param		ExpO1 - Componente DBTree
ExpO2 - MPFormModel do agrupador de registros

@return		Nenhum

@author		Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMA910ALdTree(oTree,oMdlActive)
	
Local oMdlAOLGrid	:= Nil
Local oMdlAOMGrid	:= Nil
Local oStructAOM	:= Nil
Local aCampos		:= {}
Local cCargoPos		:= ""
Local cAOLResumo	:= ""
Local nX			:= 0

Default oMdlActive  := FwModelActive()
Default oTree 		:= CRMA580DGTree()

oMdlAOLGrid := oMdlActive:GetModel("AOLDETAIL")
oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
oStructAOM	:= oMdlAOMGrid:GetStruct()
cAOLResumo 	:= oMdlAOLGrid:GetValue("AOL_RESUMO")
aCampos		:= oStructAOM:GetFields()

oTree:Reset()
oTree:AddItem(cAOLResumo+Space(200),CRMA580Root(),"FOLDER12","FOLDER13",,,1)  // RAIZ //"Entidades

oMdlAOMGrid:GoLine(1)
cCargoPos := oMdlAOMGrid:GetValue("AOM_CODNIV")
For nX := 1 To oMdlAOMGrid:Length()
	oMdlAOMGrid:GoLine(nX)
	If oMdlAOMGrid:GetValue("AOM_NIVPAI") == CRMA580Root()
		oTree:TreeSeek(CRMA580Root())
		CRMA910AMTree(oTree,oMdlAOMGrid,aCampos,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	EndIf
Next nX
oMdlAOMGrid:GoLine(1)

oTree:TreeSeek(cCargoPos)

Return Nil

//------------------------------------------------------------------------------
/*/ {Protheus.doc} CRMA910AMTree

Funcao recursiva para montar os níveis do DBTree.

@sample		CRMA910AMTree(oTree,oMdlAOMGrid,aCampos,cNivelPai)

@param		ExpO1 - Componente DBTree
			ExpO2 - ModelGrid Nível do Agrupador
			ExpC3 - Campos da tabela AOM
			ExpC4 - Codigo do Nível Pai.

@return		Verdadeiro

@author		Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMA910AMTree(oTree,oMdlAOMGrid,aCampos,cNivelPai)

Local nLinha	:= 0
Local nX		:= 0
Local nz		:= 0
Local nLinAtu	:= 0
Local lAcess	:= .F.
oTree:AddItem(oMdlAOMGrid:GetValue("AOM_DESCRI"),oMdlAOMGrid:GetValue("AOM_CODNIV"),"","",,,2)

lAcess := CRMVAccess( oMdlAOMGrid )

If lAcess
	If oMdlAOMGrid:GetValue("AOM_MARK")
		oTree:ChangeBmp("LBOK","LBOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	Else
		oTree:ChangeBmp("LBNO","LBNO",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	EndIf
Else
	oTree:ChangeBmp("","",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	oMdlAOMGrid:SetValue("AOM_MARK",.F.)
Endif

If oMdlAOMGrid:SeekLine({{"AOM_NIVPAI",cNivelPai}})
	nLinha := oMdlAOMGrid:GetLine()
	For nX := nLinha To oMdlAOMGrid:Length()
		oMdlAOMGrid:GoLine(nX)
		If oMdlAOMGrid:GetValue("AOM_NIVPAI") == cNivelPai
			oTree:TreeSeek(cNivelPai)
			CRMA910AMTree(oTree,oMdlAOMGrid,aCampos,oMdlAOMGrid:GetValue("AOM_CODNIV"))
			oMdlAOMGrid:GoLine(nX)
		EndIf
	Next nX
EndIf

Return(.T.)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM910AOL
Retorna os agrupador selecionado pelo usuario.

@sample	CRM910AOL(oMdlAOL,aCodAgrup,aFilEnt)

@param		Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM910AOL(oMdlAOL)

Local aAreaAOL	 := AOL->(GetArea())
Local aLoadAOL   := {}
Local oStructAOL := oMdlAOL:GetStruct()
Local aCampos    := oStructAOL:GetFields()
Local cMacro     := ""
Local cCodAgr    := ""
Local cAliasAgr  := ""
Local nX         := 0
Local cQuery     := ""
Local cAliasSB1  := GetNextAlias()
Local lMarcado   := .T.
Local nY := 0 

BeginSQL Alias cAliasSB1

SELECT 	AOL.R_E_C_N_O_ AS RECNUM
FROM 	%Table:AOL% AOL 
WHERE 	AOL.AOL_FILIAL = %xFilial:AOL% 	AND 
		AOL_ENTIDA = 'SB1' AND 
		AOL_MSBLQL <> '1' AND 
		AOL.%NotDel% 
EndSql

cQuery := GetLastQuery()[2]

While (cAliasSB1)->(!Eof())

	AOL->(dbGoTo((cAliasSB1)->RECNUM))

	If 	AZ0->(dbSeek(xFilial("AZ0")+AOL->AOL_CODAGR)) .Or. ;
		AZ1->(dbSeek(xFilial("AZ1")+AOL->AOL_CODAGR)) .Or. ;
		AZ2->(dbSeek(xFilial("AZ2")+AOL->AOL_CODAGR))
	
		aAdd(aLoadAOL,{AOL->(Recno()) ,{} })	
				
		For nY := 1 To Len(aCampos)	
	
			If !aCampos[nY][MODEL_FIELD_VIRTUAL]
				cMacro := "AOL->"+ALlTrim(aCampos[nY][MODEL_FIELD_IDFIELD])
			Else 
				If aCampos[nY][MODEL_FIELD_IDFIELD] == "AOL_DSCENT"
					cMacro := "AllTrim(Posicione('SX2',1,AOL->AOL_ENTIDA,'X2NOME()'))"
				ElseIf aCampos[nY][MODEL_FIELD_IDFIELD] == "AOL_MARK"
					cMacro := Iif(lMarcado,".T.",".F.")
					lMarcado := .F.
				Else
					cMacro := AllTrim(aCampos[nY][MODEL_FIELD_INIT])
				EndIf
			EndIf
				
			aAdd(aLoadAOL[Len(aLoadAOL),2] , &cMacro )
		Next nY
	EndIf		
	(cAliasSB1)->(dbSkip())
EndDo	

(cAliasSB1)->(dbCloseArea())

RestArea(aAreaAOL)

Return(aLoadAOL)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM910AOM

Retorna os agrupador selecionado pelo usuario.

@sample	CRM910AOL(oMdlAOL,aCodAgrup)

@param		Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM910AOM(oMdlAOM,cCodAgr)

Local aLoadAOM   := {}
Local oStructAOM := oMdlAOM:GetStruct()
Local aCampos    := oStructAOM:GetFields()
Local cMacro     := ""
local nY := 0 

If AOM->(dbSeek(xFilial("AOM")+cCodAgr))
	WHile AOM->(!Eof()) .And. AOM->AOM_FILIAL == xFilial("AOM") .And. AllTrim(AOM->AOM_CODAGR) == AllTrim(cCodAgr)
		aAdd(aLoadAOM,{AOM->(Recno()) ,{} })	
		For nY := 1 To Len(aCampos)	
			If !aCampos[nY][MODEL_FIELD_VIRTUAL]
				cMacro := "AOM->"+ALlTrim(aCampos[nY][MODEL_FIELD_IDFIELD])
			Else
				If aCampos[nY][MODEL_FIELD_IDFIELD] == "AOM_MARK"
					cMacro := ".F."
				Else
					cMacro := AllTrim(aCampos[nY][MODEL_FIELD_INIT])
				EndIf
			EndIf

			aAdd(aLoadAOM[Len(aLoadAOM),2] , &cMacro )
		Next nY
		AOM->(dbSkip())
	EndDo	
EndIf

Return(aLoadAOM)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM910Agrv

Retorna os agrupador selecionado pelo usuario.

@sample	CRM910AOL(oMdlAOL,aCodAgrup)

@param		Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM910AGRV(oModel)

Local aReturn  := {}
Local oMdlAOL  := oModel:GetModel("AOLDETAIL")
Local oMdlAOM  := oModel:GetModel("AOMDETAIL")
Local nz       := 0
Local nx       := 0
Local cCodAgr  := ""
Local cCodNiv  := ""
Local cDescNiv := ""

For nz := 1 To oMdlAOL:Length()
	oMdlAOL:GoLine(nz)
	For nx := 1 To oMdlAOM:Length()
		oMdlAOM:GoLine(nx)
		If oMdlAOM:GetValue("AOM_MARK")
			aAdd(aReturn,{oMdlAOM:GetValue("AOM_CODAGR"),oMdlAOL:GetValue("AOL_RESUMO"),oMdlAOM:GetValue("AOM_CODNIV"),oMdlAOM:GetValue("AOM_DESCRI"),oMdlAOL:GetValue("AOL_MARK")})
		EndIf
	Next nx

Next nz

aRetGrid := aClone(aReturn)

Return(aReturn)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMVMarkAOL

Controla o campo AOL_MARK do GRID AOL para permitir apenas uma linha marcada.

@sample	CRMVMarkAOL(oMdlAOL)

@param		oMdlAOL	- Objeto do modelo de dados atual.
@return	.T.			- Sempre retorna verdadeiro para efetivar a validacao.

@author	Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMVMarkAOL(oMdlAOL)

Local oView		:= FwViewActive()
Local nLinAtu	:= oMdlAOL:GetLine()  
Local lMark	 	:= oMdlAOL:GetValue("AOL_MARK")
Local nX		:= 0

For nX := 1 To oMdlAOL:Length()
	oMdlAOL:GoLine(nX)
	oMdlAOL:LoadValue("AOL_MARK",.F.)
Next nX

oMdlAOL:GoLine(nLinAtu)
oMdlAOL:LoadValue("AOL_MARK",.T.)

oView:Refresh()

Return .T.

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMVAccess

Valida se o usuário tem acesso ao item da tree para seleção.

@sample	CRMVAccess(oMdlAOL)

@param		oMdlAOMGrid	- Objeto do modelo de dados da grid AOM.
@return	lAccess	- Lógico que informa se é possível manipular o item da tree

@author	Thamara Villa
@since		05/10/2015
@version	12.1.7
/*/
//------------------------------------------------------------------------------
Static Function CRMVAccess( oMdlAOMGrid )

Local cCodAgr	:= oMdlAOMGrid:GetValue( 'AOM_CODAGR' )
Local cCodNiv	:= oMdlAOMGrid:GetValue( 'AOM_CODNIV' )
Local cCodTab	:= GetNextAlias()
Local cCodUsu	:= RetCodUsr()
Local cQuery	:= ""
Local lAccess	:= .F.
Local nFindReg:= 0 //Verifica se atendeu alguma regra de liberação de regra
Local nFindAcc:= 0 //Verifica se atendeu alguma regra de liberação de acesso

If	AZ0->(dbSeek(xFilial("AZ0")+cCodAgr+cCodNiv)) .Or.;
		AZ1->(dbSeek(xFilial("AZ1")+cCodAgr+cCodNiv)) .Or.;
		AZ2->(dbSeek(xFilial("AZ2")+cCodAgr+cCodNiv)) .Or.;
		AZA->(dbSeek(xFilial("AZA")+cCodAgr+cCodNiv))
	lAccess := .T.
Else
	lAccess := .F.
EndIf

If lAccess
	//-----------------------------------------------------------------------------
	// Faz a análise do folder de Regras
	//-----------------------------------------------------------------------------
	If AZ0->(dbSeek(xFilial("AZ0")+cCodAgr+cCodNiv))
		While AZ0->(!EOF()) .AND.  AZ0->AZ0_CODAGR == cCodAgr .AND. AZ0->AZ0_CODNIV  == cCodNiv
			
			If AZ0->AZ0_ENTIDA == "SA1"
				
				If AZ0->AZ0_CONDIC == "1"
					If AllTrim(aVldVar[1]) >= AllTrim(AZ0->AZ0_DE) .And. AllTrim(aVldVar[1]) <= AllTrim(AZ0->AZ0_ATE)
						nFindReg++
					EndIf
				Else
					If AllTrim(aVldVar[1]) < AllTrim(AZ0->AZ0_DE) .Or. AllTrim(aVldVar[1]) > AllTrim(AZ0->AZ0_ATE)
						nFindReg++
					EndIf
				EndIf
				
			ElseIf AZ0->AZ0_ENTIDA == "SUS"
				
				If AZ0->AZ0_CONDIC == "1"
					If AllTrim(aVldVar[2]) >= AllTrim(AZ0->AZ0_DE) .And. AllTrim(aVldVar[2]) <= AllTrim(AZ0->AZ0_ATE)
						nFindReg++
					EndIf
				Else
					If AllTrim(aVldVar[2]) < AllTrim(AZ0->AZ0_DE) .Or. AllTrim(aVldVar[2]) > AllTrim(AZ0->AZ0_ATE)
						nFindReg++
					EndIf
				EndIf
				
			ElseIf AZ0->AZ0_ENTIDA == "AO3"
				
				If AZ0->AZ0_CONDIC == "1"
					If AllTrim(cCodUsu) >= AllTrim(AZ0->AZ0_DE) .And. AllTrim(cCodUsu) <= AllTrim(AZ0->AZ0_ATE)
						nFindReg++
					EndIf
				Else
					If AllTrim(cCodUsu) < AllTrim(AZ0->AZ0_DE) .Or. AllTrim(cCodUsu) > AllTrim(AZ0->AZ0_ATE)
						nFindReg++
					EndIf
				EndIf
				
			EndIf
			
			AZ0->(dbSkip())
		EndDo
	EndIf
	
	lAccess := .F.
	//-----------------------------------------------------------------------------
	// Analisa os acessos para o nível do agrupador do folder de usuário e equipe
	//-----------------------------------------------------------------------------
	If AZ2->(dbSeek(xFilial("AZ2")+cCodAgr+cCodNiv))
		While AZ2->(!EOF()) .AND.  AZ2->AZ2_CODAGR == cCodAgr .AND. AZ2->AZ2_CODNIV  == cCodNiv
			
			If AZ2->AZ2_ENTIDA == 'AO3'
				If AZ2->AZ2_CODENT == cCodUsu
					nFindAcc++
				EndIf
				
			ElseIf AZ2->AZ2_ENTIDA == 'ACA'
				
				BeginSQL Alias cCodTab
					
					SELECT 	TAB001.AO5_CODANE AS CODUSR
					FROM 	%Table:AO5% TAB001
					WHERE	TAB001.AO5_FILIAL = %xFilial:AO5% 	AND
					TAB001.%NotDel%	 					AND
					TAB001.AO5_ENTANE = 'USU'			AND
					TAB001.AO5_CODANE = %exp:cCodUsu% 	AND
					SUBSTRING(TAB001.AO5_IDESTN,1,4) = (SELECT	SUBSTRING(TAB002.AO5_IDESTN,1,4)
					FROM	%Table:AO5% TAB002
					WHERE	TAB002.AO5_FILIAL = %xFilial:AO5% 	AND
					TAB002.%NotDel%						AND
					TAB002.AO5_ENTANE = 'ACA' 			AND
					TAB002.AO5_CODANE = %exp:AZ2->AZ2_CODENT%)
				EndSql
				cQuery := GetLastQuery()[2]
				
				(cCodTab)->(dbGoTop())
				If !(cCodTab)->(Bof())
					nFindAcc++
				EndIf
				(cCodTab)->(dbCloseArea())
				
			EndIf
			
			AZ2->(dbSkip())
		EndDo
		
		//-----------------------------------------------------------------------------
		// Analisa os acessos para o nível do agrupador do folder de Unidade
		//-----------------------------------------------------------------------------
	ElseIf AZA->(dbSeek(xFilial("AZA")+cCodAgr+cCodNiv))
		While AZA->(!EOF()) .AND.  AZA->AZA_CODAGR == cCodAgr .AND. AZA->AZA_CODNIV  == cCodNiv
			
			DbSelectArea( "AO3" )
			AO3->( DbSetOrder( 1 ) )
			If AO3->( DbSeek( xFilial( "AO3" ) + cCodUsu ) )
				If AZA->AZA_COD == AO3->AO3_CODUND
					nFindAcc++
				EndIf
			EndIf
			AZA->(dbSkip())
		EndDo
		//-----------------------------------------------------------------------------
		// Se não encontrou registro é porque o acesso é full para todos
		//-----------------------------------------------------------------------------
	Else
		lAccess := .T.
	EndIf
	
	//---------------------------------------------------------------------------------
	// Verifica se atende a alguma regra e se não possui nenhum bloqueio de acesso OU
	// Verifica se atende a alguma regra e se possui liberação de acesso específico OU
	// Caso não haja regra, mas haja restrição de acesso, verifica se possui acesso.
	//---------------------------------------------------------------------------------
	If ( nFindReg > 0 .And. lAccess )  .Or. (  nFindReg > 0 .And. nFindAcc > 0 )  .Or. ( nFindReg == 0 .And. nFindAcc > 0 ) .Or. lAccess
		lAccess := .T.
	Else
		lAccess := .F.
	EndIf
	
EndIf

Return( lAccess )