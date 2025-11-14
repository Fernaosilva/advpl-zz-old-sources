#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "DBTREE.CH"
#INCLUDE "CRMA910.CH"

Static _oTree	  := Nil
Static aRetGrid   := {}
Static lMarkUniq := .F.

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Monta modelo de dados do Níveis do Agrupador Dinamico.
@sample		CRMA910B()
@param		Nenhum
@return		ExpO - Array com niveis selecionados
@author		SI2901 - Cleyton F.Alves
@since		11/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA910B()

Local oMdlProp	:= FwModelActivate()	
Local oModel 	:= Nil
Local oMdlAOL	:= Nil
Local oMdlAOM	:= Nil
Local oView		:= Nil
Local oExecView := Nil
Local aLoadAOL  := {}
Local aButtons  := {}
Local aReturn   := {}
Local lC910BUNQ	:= ExistBlock("CR910BUNQ")

AD1->(dbSetOrder(1))
ADJ->(dbSetOrder(6))
ADZ->(dbSetOrder(4))
AOL->(dbSetOrder(1))
AOM->(dbSetOrder(1))
AZ0->(dbSetOrder(1))
AZ1->(dbSetOrder(1))
AZ2->(dbSetOrder(1))

oModel   := FWLoadModel("CRMA910B")
oMdlAOL  := oModel:GetModel('AOLDETAIL')
oMdlAOM  := oModel:GetModel('AOMDETAIL')
oMdlSB1  := oModel:GetModel('SB1DETAIL')

If lC910BUNQ
	lMarkUniq := ExecBlock("CR910BUNQ",.F.,.F.,{oModel})
EndIf

oModel:SetOperation(MODEL_OPERATION_UPDATE)

oMdlAOL:SetNoDeleteLine(.T.)
oMdlAOL:SetNoInsertLine(.T.)
oMdlAOL:SetNoUpdateLine(.F.)
		
oMdlAOM:SetNoDeleteLine(.T.)
oMdlAOM:SetNoInsertLine(.T.)
oMdlAOM:SetNoUpdateLine(.F.)

oMdlSB1:SetNoDeleteLine(.T.)
oMdlSB1:SetNoInsertLine(.T.)

oModel:Activate()
		
aButtons := { {.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}	,;
			  {.F.,Nil},{.T.,STR0020},{.T.,STR0021},{.F.,Nil}	,;
			  {.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil} }

oView := FWLoadView("CRMA910B")
oView:SetModel(oModel)

oMdlAOL  := oModel:GetModel("AOLDETAIL")
oMdlAOM  := oModel:GetModel("AOMDETAIL")

aLoadAOL := CRM910BOL(oMdlAOL)
	
If Len(aLoadAOL) > 0 
							
	oExecView := FWViewExec():New()
	oExecView:SetTitle(STR0023) //"Proposta"
	oExecView:SetView(oView)
	oExecView:SetModal(.F.)
	oExecView:SetOperation(MODEL_OPERATION_UPDATE)
	oExecView:SetButtons(aButtons)
	oExecView:OpenView(.F.)
Else
	MsgAlert(STR0015) //"Não existem regras de comercialização configuradas para agrupadores de produtos"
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
Local oStructAOL := FWFormStruct(1,"AOL"  ,{|cCampo| AllTrim(cCampo) $ "AOL_CODAGR|AOL_RESUMO|AOL_ENTIDA|AOL_DSCENT|AOL_TIPO|"},/*lViewUsado*/)
Local oStructAOM := FWFormStruct(1,"AOM"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructSB1 := FWFormStruct(1,"SB1"  ,{|cCampo| AllTrim(cCampo) $ "B1_COD|B1_DESC|B1_TIPO|B1_UM|B1_GRUPO|"},/*lViewUsado*/)
Local bCarga	 := {||{xFilial("AOL")}}
Local oModel 	 := Nil

oStructCAB:AddField("","","CABEC_FILIAL" ,"C",FwSizeFilial(),0)
oStructAOL:AddField("","","AOL_MARK"	 ,"L",1 ,0,{|oMdlAOL| CRMMarkAOL(oMdlAOL)},Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructAOM:AddField("","","AOM_MARK"	 ,"L",1 ,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructSB1:AddField("","","SB1_MARK"	 ,"L",1 ,0,{|oMdlSB1| CRMMarkSB1(oMdlSB1)},Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructSB1:AddField("","","SB1_DSCGRU"	 ,"C",30,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructSB1:AddField("","","SB1_CODAGR"	 ,"C",6 ,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructSB1:AddField("","","SB1_CODNIV"	 ,"C",3 ,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

oStructSB1:SetProperty('*'  	 ,MODEL_FIELD_WHEN,{||.F.})
oStructSB1:SetProperty('SB1_MARK',MODEL_FIELD_WHEN,{||.T.})

oModel := MPFormModel():New("CRMA910B",/*bPreValidacao*/,/*bPosVldMdl*/,/*bCommitMdl*/,/*bCancel*/)

oModel:AddFields("CABMASTER",/*cOwner*/,oStructCAB,/*bPreValidacao*/,/*bPosVldMdl*/,bCarga)
oModel:AddGrid("AOLDETAIL" ,"CABMASTER",oStructAOL,/*bPreValid*/    ,/*bPosVldMdl*/,/*bLoad*/  )
oModel:AddGrid("AOMDETAIL" ,"AOLDETAIL",oStructAOM,/*bLinPre  */    ,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)
oModel:AddGrid("SB1DETAIL" ,"AOMDETAIL",oStructSB1,/*bLinPre  */    ,/*bLinePost */,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)

oModel:SetRelation("AOLDETAIL",{{"AOL_FILIAL","xFilial('AOL')"}},AOL->(IndexKey(1)))
oModel:SetRelation("AOMDETAIL",{{"AOM_FILIAL","xFilial('AOM')"},{"AOM_CODAGR","AOL_CODAGR"}},AOM->(IndexKey(1)))
oModel:SetRelation("SB1DETAIL",{{"B1_FILIAL" ,"xFilial('SB1')"},{"SB1_CODAGR","AOL_CODAGR"},{"SB1_CODNIV","AOM_CODNIV"}},"B1_FILIAL+SB1_CODAGR+SB1_CODNIV")

oModel:GetModel("AOLDETAIL"):bLoad:={|oMdlAOL| CRM910BOL(oMdlAOL) }
oModel:GetModel("AOLDETAIL"):SetOptional(.T.)
oModel:GetModel("AOLDETAIL"):SetOnlyQuery(.T.)

oModel:GetModel("AOMDETAIL"):bLoad:={|oMdlAOM| CRM910BOM(oMdlAOM,oModel:GetModel("AOLDETAIL"):GetValue("AOL_CODAGR")) }
oModel:GetModel("AOMDETAIL"):SetOptional(.T.)
oModel:GetModel("AOMDETAIL"):SetOnlyQuery(.T.)

oModel:GetModel("SB1DETAIL"):bLoad:={|oMdlSB1| CRM910BB1(oMdlSB1,oModel:GetModel("AOMDETAIL"),oModel:GetModel("AOLDETAIL"))}
oModel:GetModel("SB1DETAIL"):SetOptional(.T.)
oModel:GetModel("SB1DETAIL"):SetOnlyQuery(.T.)

oModel:SetPrimaryKey({""})

oModel:GetModel("CABMASTER"):SetDescription(STR0002) //"Agrupador de Registros"
oModel:GetModel("AOLDETAIL"):SetDescription(STR0003) //"Agrupadores"
oModel:GetModel("AOMDETAIL"):SetDescription(STR0004) //"Níveis do Agrupador"
oModel:GetModel("SB1DETAIL"):SetDescription(STR0016) //"Produtos"

oModel:SetDescription(STR0001) //"Regras de Comercialização"

oModel:bCommit := {|oModel| (CRM910BGRV(oModel),.T.) }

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
Local oStructSB1	:= FWFormStruct(2,"SB1",{|cCampo| AllTrim(cCampo) $ "B1_COD|B1_DESC|B1_TIPO|B1_UM|B1_GRUPO|"},/*lViewUsado*/)
Local oModel   		:= FWLoadModel('CRMA910B')
Local oView			:= Nil
Local oPanel		:= Nil

oStructAOL:AddField("AOL_MARK"   ,"01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructAOM:AddField("AOM_MARK"   ,"01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructSB1:AddField("SB1_MARK"   ,"01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
oStructSB1:AddField("SB1_DSCGRU" ,"30",STR0017,STR0017,{},"C",""    ,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.) //"Desc.Agrup"

oView:=FWFormView():New()
oView:SetModel(oModel)

oView:AddGrid("VIEW_AOL",oStructAOL,"AOLDETAIL")
oView:AddGrid("VIEW_SB1",oStructSB1,"SB1DETAIL")

oView:CreateHorizontalBox("SUPERIOR",35)
oView:CreateHorizontalBox("INFERIOR",65)

oView:CreateVerticalBox("INF_ESQ",35,"INFERIOR")
oView:CreateVerticalBox("INF_DIR",65,"INFERIOR")

oView:AddOtherObject ("OBJ_TREE",{|oPanel| CRMA910BTree(oPanel,oView,oView:GetModel())})
oView:SetViewProperty('VIEW_AOL',"CHANGELINE",{ { || CRM910BLdTree(Nil,oView:GetModel(),oView)}})

//Painel Superior
oView:SetOwnerView("VIEW_AOL","SUPERIOR")
oView:EnableTitleView("VIEW_AOL",STR0003) //"Agrupadores"

//Painel Inferior Direito
oView:SetOwnerView("OBJ_TREE","INF_ESQ" )
oView:EnableTitleView("OBJ_TREE",STR0004) //"Niveis do Agrupador"

//Painel Inferior Esquerdo
oView:SetOwnerView("VIEW_SB1","INF_DIR")
oView:EnableTitleView("VIEW_SB1",STR0016) //"Produtos"

Return oView

//------------------------------------------------------------------------------
/*/	{Protheus.doc} CRMA910BTree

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
Function CRMA910BTree(oPanel,oViewActive,oMdlActive)
	
Local oTree	 		:= Nil
Local oMdlAOLGrid	:= oMdlActive:GetModel("AOLDETAIL")
Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
local oMldSB1Grid   := oMdlActive:GetModel("SB1DETAIL")
Local cAOLResumo	:= AOL->AOL_RESUMO

oTree := DbTree():New(0,0,000,000,oPanel,{|| .T. },{|| .T. },.T.)	// Adiciona a tree na view
oTree:Align := CONTROL_ALIGN_ALLCLIENT
oTree:AddItem(cAOLResumo+Space(200),"000","FOLDER12","FOLDER13",,,1)  // RAIZ //"Entidades

// carregando a tree com os dados
If !oMdlAOMGrid:IsEmpty()
	CRM910BLdTree(oTree,oMdlActive,oViewActive)
EndIf

//Clique com botao esquerdo do mouse
oTree:BLDblClick := {|| CRM910BTClick(oTree,oViewActive,oMdlActive) }
oTree:bChange    := {|| CRM910BChg(oTree,oViewActive,oMdlActive) }

oTree:EndTree()
CRMA580DSTree(oTree)

oViewActive:Refresh()

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc}

Funcao que marca e desmarca o DbTree

@sample		CRM910BTClick(oTree,oViewActive,oMdlActive)

@param		ExpO1 - Componente DBTree
ExpO2 - FwFormView do Agrupador de Registros
ExpO3 - MPFormModel do Agrupador de Registros

@return		Nenhum

@author		Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM910BTClick(oTree,oViewActive,oMdlActive)
	
Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local cIdTree		:= AllTrim(oTree:GetCargo())
Local nLinAtu		:= 0
Local nx			:= 0
Local cCodAgr       := ""
Local cCodNiv       := ""
Local nTamGrid		:= 1

If lMarkUniq
	nTamGrid := lMarkUniq
EndIf

If cIdTree <> "000" .AND. oMdlAOMGrid:SeekLine({{"AOM_CODNIV",cIdTree}})
		
	If oMdlAOMGrid:GetValue("AOM_MSBLQL") <> "1"
		
		nLinAtu	:= oMdlAOMGrid:GetLine()
		
		For nX := 1 To nTamGrid
			
			If lMarkUniq
				oMdlAOMGrid:GoLine(nX)
			Else
				oMdlAOMGrid:GoLine(nLinAtu)
			EndIf
			
			cCodAgr	:= oMdlAOMGrid:GetValue("AOM_CODAGR")
			cCodNiv	:= oMdlAOMGrid:GetValue("AOM_CODNIV")
	
			If 	ADJ->(dbSeek(xFilial("ADJ")+AD1->AD1_NROPOR+AD1->AD1_REVISA+cCodAgr+cCodNiv)) 
				If lMarkUniq
					If nX == nLinAtu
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
			EndIf
			
		Next nX
		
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

@sample		CRM910BLdTree(oTree,oMdlActive)

@param		ExpO1 - Componente DBTree
ExpO2 - MPFormModel do agrupador de registros

@return		Nenhum

@author		Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM910BLdTree(oTree,oMdlActive,oViewActive)
	
Local oMdlAOLGrid	:= Nil
Local oMdlAOMGrid	:= Nil
Local oStructAOM	:= Nil
Local aCampos		:= {}
Local cCargoPos		:= ""
Local cAOLResumo	:= ""
Local nX			:= 0
Local cIdTree		:= ""

Default oMdlActive  := FwModelActive()
Default oTree 		:= CRMA580DGTree()

oMdlAOLGrid := oMdlActive:GetModel("AOLDETAIL")
oMdlAOMGrid := oMdlActive:GetModel("AOMDETAIL")
oMdlSB1Grid := oMdlActive:GetModel("SB1DETAIL")
oStructAOM	:= oMdlAOMGrid:GetStruct()
aCampos		:= oStructAOM:GetFields()

cAOLResumo 	:= oMdlAOLGrid:GetValue("AOL_RESUMO")

oTree:Reset()
oTree:AddItem(cAOLResumo+Space(200),"000","FOLDER12","FOLDER13",,,1)  // RAIZ //"Entidades
cIdTree		:= AllTrim(oTree:GetCargo())

cCargoPos := oMdlAOMGrid:GetValue("AOM_CODNIV")
For nX := 1 To oMdlAOMGrid:Length()
	oMdlAOMGrid:GoLine(nX)
	If oMdlAOMGrid:GetValue("AOM_NIVPAI") == "000"
		oTree:TreeSeek("000")
		CRM910BMTree(oTree,oMdlAOMGrid,aCampos,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	EndIf
Next nX
oMdlAOMGrid:GoLine(1)

oTree:TreeSeek(cCargoPos)

oViewActive:Refresh()

Return Nil


//------------------------------------------------------------------------------
/*/ {Protheus.doc} CRM910BMTree

Funcao recursiva para montar os níveis do DBTree.

@sample		CRM910BMTree(oTree,oMdlAOMGrid,aCampos,cNivelPai)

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
Static Function CRM910BMTree(oTree,oMdlAOMGrid,aCampos,cNivelPai)

Local nLinha  := 0
Local nX	  := 0
Local cCodAgr := oMdlAOMGrid:GetValue("AOM_CODAGR")
Local cCodNiv := oMdlAOMGrid:GetValue("AOM_CODNIV")

oTree:AddItem(oMdlAOMGrid:GetValue("AOM_DESCRI"),oMdlAOMGrid:GetValue("AOM_CODNIV"),"","",,,2)

If 	ADJ->(dbSeek(xFilial("ADJ")+AD1->AD1_NROPOR+AD1->AD1_REVISA+cCodAgr+cCodNiv))
	If oMdlAOMGrid:GetValue("AOM_MARK")
		oTree:ChangeBmp("LBOK","LBOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	Else
		oTree:ChangeBmp("LBNO","LBNO",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	EndIf
Else
	oTree:ChangeBmp("","",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
	oMdlAOMGrid:SetValue("AOM_MARK",.F.)
EndIf

If oMdlAOMGrid:SeekLine({{"AOM_NIVPAI",cNivelPai}})
	nLinha := oMdlAOMGrid:GetLine()
	For nX := nLinha To oMdlAOMGrid:Length()
		oMdlAOMGrid:GoLine(nX)
		If oMdlAOMGrid:GetValue("AOM_NIVPAI") == cNivelPai
			oTree:TreeSeek(cNivelPai)
			CRM910BMTree(oTree,oMdlAOMGrid,aCampos,oMdlAOMGrid:GetValue("AOM_CODNIV"))
			oMdlAOMGrid:GoLine(nX)
		EndIf
	Next nX
EndIf

Return(.T.)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM910BOL
Retorna os agrupador selecionado pelo usuario.

@sample	CRM910BOL(oMdlAOL,aCodAgrup,aFilEnt)

@param		Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM910BOL(oMdlAOL)

Local aAreaAOL	 := AOL->(GetArea())
Local aLoadAOL   := {}
Local oStructAOL := oMdlAOL:GetStruct()
Local aCampos    := oStructAOL:GetFields()
Local cMacro     := ""
Local cCodAgr    := ""
Local cAliasAgr  := ""
Local nX         := 0
Local nY			:= 0
Local cQuery     := ""
Local lMarcado   := .T.

BeginSQL Alias "cAliasSB1"
	 SELECT DISTINCT AOL.R_E_C_N_O_ AS RECNUM 
	   FROM 
	  		%Table:AOL%  AOL,
	   		%Table:ADJ%  ADJ
	  WHERE 
			AOL.AOL_FILIAL  = %xFilial:AOL% AND 
			ADJ.ADJ_FILIAL  = %xFilial:ADJ% AND 
	 		AOL.AOL_CODAGR  = ADJ.ADJ_CODAGR AND 
			ADJ.ADJ_NROPOR  = %Exp:AD1->AD1_NROPOR% AND 
			ADJ.ADJ_REVISA  = %Exp:AD1->AD1_REVISA% AND 
			AOL.AOL_MSBLQL <> '1' AND 
			ADJ.%NotDel%  AND 
			AOL.%NotDel%   
EndSql

While cAliasSB1->(!Eof())

	AOL->(dbGoTo(cAliasSB1->RECNUM))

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
	cAliasSB1->(dbSkip())

EndDo	

cAliasSB1->(dbCloseArea())

RestArea(aAreaAOL)

Return(aLoadAOL)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM910BOM

Retorna os agrupador selecionado pelo usuario.

@sample	CRM910BOM(oMdlAOL,aCodAgrup)

@param		Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM910BOM(oMdlAOM,cCodAgr)

Local aLoadAOM   := {}
Local oStructAOM := oMdlAOM:GetStruct()
Local aCampos    := oStructAOM:GetFields()
Local cMacro     := ""
Local nY         := 0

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
/*/{Protheus.doc} CRM910BB1

Retorna os agrupador selecionado pelo usuario.

@sample	CRM910BB1(oMdlAOL,aCodAgrup)

@param		Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM910BB1(oMdlSB1,oMdlAOM,oMdlAOL)

Local aLoadSB1	:= {}

Local oStructSB1:= oMdlSB1:GetStruct()
Local aCampSB1	:= oStructSB1:GetFields()
Local cMacro	:= ""
Local nX		:= 0
Local nY		:= 0
Local nPosGroup	:= 0
Local aFilAux	:= {}
Local aFilters	:= {}
Local aGroupMrk	:= {}
Local cCodAgr	:= ""
Local cCodNiv	:= ""
Local cTypeAgr	:= ""
Local cAliasAgr	:= ""
Local cExpr1	:= "" 
Local lNivPai	:= .F.
Local aFrom		:= {}
Local nZ   		:= 0

cCodAgr			:= oMdlAOL:GetValue("AOL_CODAGR")
cTypeAgr		:= oMdlAOL:GetValue("AOL_TIPO")
cAliasAgr		:= oMdlAOL:GetValue("AOL_ENTIDA")
cCodNiv			:= oMdlAOM:GetValue("AOM_CODNIV")
			
If ADJ->(dbSeek(xFilial("ADJ")+AD1->AD1_NROPOR+AD1->AD1_REVISA+cCodAgr+cCodNiv))
				
	While !lNivPai
		AOM->(dbSeek(xFilial("AOM")+cCodAgr+cCodNiv))
		
		cXml		:= AOM->AOM_FILXML 
		aFilters	:= {}
		
		If !Empty(cXml)
			aFilAux	:= CRMA580XTA(cXml)
				
			For nZ := 1 To Len(aFilAux)
				
				aAdd(aFilters,{ IIF(!Empty(aFilAux[nZ][8]),aFilAux[nZ][8],cAliasAgr)	,;
								aFilAux[nZ][1]										 	,;
								aFilAux[nZ][2]										 	,;
								aFilAux[nZ][3] 										 	,;
								aFilAux[nZ][11]										 	,;
								aFilAux[nZ][12]										 	})
			Next nZ
		EndIf
				
		nPosGroup := aScan(aGroupMrk,{|z| z[1] == cCodAgr})		
		
		If nPosGroup == 0
			aAdd(aGroupMrk,{cCodAgr,cTypeAgr,cAliasAgr,{{AOM->AOM_CODNIV,AOM->AOM_NIVPAI,aFilters}}})	
		Else
			aAdd(aGroupMrk[nPosGroup][4],{AOM->AOM_CODNIV,AOM->AOM_NIVPAI,aFilters})
		EndIf
		
		If AOM->AOM_NIVPAI == "000"
			lNivPai := .T.	
		Else
			cCodNiv := AOM->AOM_NIVPAI
		EndIf
	EndDo
	aExpres := CM910Exp(aGroupMrk[1,4],"SB1",@aFrom,cCodAgr)
	cExpr1  := "%" + aExpres[1] + aExpres[2] + "%"
		
	BeginSQL Alias "cSB1Alias"
		SELECT SB1.R_E_C_N_O_ AS RECSB1 
		  FROM %Table:SB1%  SB1
		 WHERE	SB1.B1_FILIAL = %xFilial:SB1%  
			And	%exp:cExpr1%
			    SB1.%NotDel% 			
	EndSql
				
	cCodAgr	:= oMdlAOL:GetValue("AOL_CODAGR")
	cCodNiv	:= oMdlAOM:GetValue("AOM_CODNIV")

	cSB1Alias->(dbGoTop())
	
	While cSB1Alias->(!Eof())
		
		SB1->(dbGoTo(cSB1Alias->RECSB1))
	
		aAdd(aLoadSB1,{SB1->(Recno()) ,{} })	
	
		For nY := 1 To Len(aCampSB1)	
			If !aCampSB1[nY][MODEL_FIELD_VIRTUAL]
				cMacro := "SB1->"+ALlTrim(aCampSB1[nY][MODEL_FIELD_IDFIELD])
			Else
				If aCampSB1[nY][MODEL_FIELD_IDFIELD] == "SB1_MARK"
					cMacro := ".F."
				ElseIf aCampSB1[nY][MODEL_FIELD_IDFIELD] == "SB1_CODAGR"
					cMacro := "cCodAgr"
				ElseIf aCampSB1[nY][MODEL_FIELD_IDFIELD] == "SB1_CODNIV"
					cMacro := "cCodNiv"
				ElseIf aCampSB1[nY][MODEL_FIELD_IDFIELD] == "SB1_DSCGRU"
					cMacro := "Posicione('SBM',1,xFilial('SBM')+SB1->B1_GRUPO,'BM_DESC')"
				Else
					cMacro := AllTrim(aCampSB1[nY][MODEL_FIELD_INIT])
				EndIf
			EndIf
	
			aAdd(aLoadSB1[Len(aLoadSB1),2] , &cMacro )
		Next nY
	
		cSB1Alias->(dbSkip())
	EndDo	
	
	cSB1Alias->(dbCloseArea())
EndIf

Return(aLoadSB1)


//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMMarkAOL

Controla o campo AOL_MARK do GRID AOL para permitir apenas uma linha marcada.

@sample	CRMVMarkSB1(oMdlAOL)

@param		oMdlAOL	- Objeto do modelo de dados atual.
@return	.T.			- Sempre retorna verdadeiro para efetivar a validacao.

@author	Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMMarkAOL(oMdlAOL)

Local oView		:= FwViewActive()
Local nLinAtu	:= oMdlAOL:GetLine()  
Local lMark	 	:= oMdlAOL:GetValue("AOL_MARK")
Local nX		:= 0

If lMarkUniq
	For nX := 1 To oMdlAOL:Length()
		oMdlAOL:GoLine(nX)
		oMdlAOL:LoadValue("AOL_MARK",.F.)
	Next nX

	oMdlAOL:GoLine(nLinAtu)
	oMdlAOL:LoadValue("AOL_MARK",.T.)
Else
	oMdlAOL:GoLine(nLinAtu)
	lMark := oMdlAOL:GetValue("AOL_MARK")
	oMdlAOL:LoadValue("AOL_MARK",lMark)
EndIf

oView:Refresh()

Return .T.


//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMMarkSB1

Controla o campo AOL_MARK do GRID AOL para permitir apenas uma linha marcada.

@sample	CRMMarkSB1(oMdlAOL)

@param		oMdlAOL	- Objeto do modelo de dados atual.
@return	.T.			- Sempre retorna verdadeiro para efetivar a validacao.

@author	Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMMarkSB1(oMdlSB1)

Local oModelPr  := FwModelActivate()
Local oView		:= FwViewActive()
Local oMdlAOM	:= oModelPr:GetModel("AOMDETAIL")
Local nLinAtu	:= oMdlSB1:GetLine()  
Local lMark	 	:= oMdlSB1:GetValue("SB1_MARK")
Local nX		:= 0
Local oTree		:= CRMA580DGTree()

If lMark
	oMdlAOM:LoadValue("AOM_MARK",.T.)
	oTree:ChangeBmp("LBOK","LBOK",,,oMdlAOM:GetValue("AOM_CODNIV"))
EndIf

oView:Refresh()

Return .T.


//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM910Bgrv

Retorna os agrupador selecionado pelo usuario.

@sample	CRM910BGRV(oMdlAOL,aCodAgrup)

@param		Nenhum

@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM910BGRV(oModel)

Local aReturn   := {}
Local oMdlAOL   := oModel:GetModel("AOLDETAIL")
Local oMdlAOM   := oModel:GetModel("AOMDETAIL")
Local oMdlSB1   := oModel:GetModel("SB1DETAIL")
Local nz        := 0
Local nx        := 0
Local ny		:= 0
Local cCodProd  := ""
Local cDescProd := ""
Local cUnidade  := ""
Local cTES      := ""
Local nQuant    := 1

For nz := 1 To oMdlAOL:Length()
	oMdlAOL:GoLine(nz)
	If oMdlAOL:GetValue("AOL_MARK")

		For nx := 1 To oMdlAOM:Length()
			oMdlAOM:GoLine(nx)
			If oMdlAOM:GetValue("AOM_MARK")

				For ny := 1 To oMdlSB1:Length() 
					oMdlSB1:GoLine(ny)
					If oMdlSB1:GetValue("SB1_MARK")

						aAdd(aReturn,{oMdlSB1:GetValue("B1_COD"),oMdlAOL:GetValue("AOL_CODAGR"),oMdlAOM:GetValue("AOM_CODNIV")})

					EndIf
				Next ny

			EndIf
		Next nx

	EndIf
Next nz

aRetGrid := aClone(aReturn)

Return(aReturn)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MT461RetAgr³ Autor ³Cleyton Ferreira      ³ Data ³31.03.2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tratamento do Filtro na Pesquisa da MarkBrowse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CM910Exp(aXmlAux,cAliasPrin,aFrom,cCodAgrup)

Local nR         := 0
Local nS         := 0
Local nPos       := 0
Local aXmlCopy   := aClone(aXmlAux)
Local aEstrut    := Array(Len(aXmlAux))
Local aMatriz    := {}
Local aAreaAtu   := GetArea()
Local aAreaSX9   := SX9->(GetArea())
Local cPai       := ""
Local cFrom      := ""
Local cWhere     := ""
Local cWhFora    := ""
Local cVarExec   := ""
Local lNovoOk    := .T.
Local cOperador  := IIf(Trim(Upper(TcGetDb())) $ "ORACLE,POSTGRES,DB2,INFORMIX","||","+")
	
AON->(dbSetOrder(1))
SX9->(dbSetORder(2))

For nR := 1 To Len(aXmlAux)
	
	If Len(aXmlAux[nR,3]) > 0 //agrupador fixo

		For nS := 1 To Len(aXmlAux[nR,3])
			
			lNovoOk := .T.		

			//Se o alias da expressão do agrupador for diferente
			//do alias principal significa que o filtro está sobre 
			//outra tabela. Então é preciso relacionar essa tabela para
			//o FROM da query principal, caso ela não esteja relacionada 
			If aXmlAux[nR,3,nS,1] <> cAliasPrin
				
				If !Empty(aXmlAux[nR,3,nS,5]) .And. !Empty(aXmlAux[nR,3,nS,6]) 
						
					//Verifica se a tabela ja foi relacionada na query principal
					If aScan(aFrom,aXmlAux[nR,3,nS,1]) == 0
						aAdd(aFrom,aXmlAux[nR,3,nS,1])
						cFrom   += ", "+RetSqlName(aXmlAux[nR,3,nS,1])+" "+aXmlAux[nR,3,nS,1]+" " // ", SBM010 SBM "
						
						// Adiciona o campo FILIAL.  
						If Left(aXmlAux[nR,3,nS,1],1) == "S" 
							cWhFora += Substr(aXmlAux[nR,3,nS,1],2,2) + "_FILIAL = '" + xFilial(aXmlAux[nR,3,nS,1]) + "'"
							cWhFora += " AND "
						Else
							cWhFora += aXmlAux[nR,3,nS,1]             + "_FILIAL = '" + xFilial(aXmlAux[nR,3,nS,1]) + "'"
							cWhFora += " AND "
						EndIf 	
						
					EndIf
		
					//Monta o relacionamento com base no arquivo SX9. 
					//Caso não exista o registro, a rotina não faz o relacionamento
					//e o resultado fica comprometido. Por isso a mensagem é importante.
					cWhFora += AllTrim(aXmlAux[nR,3,nS,5]) 
					cWhFora += " = "
					cWhFora += AllTrim(aXmlAux[nR,3,nS,6])
					cWhFora += " AND "
				Else
					Help( "  ",1,"MTA461AGRSX9" )//"Verifique o relacionamento das tabelas do agrupador"
					lNovoOk := .F.
				EndIf
			EndIf
		
			If lNovoOk
		
				//Reagrupa os sub-níveis do array de retorno para a montagem
				//das expressões WHERE respeitando os nós dos níveis pai e filho
				//em um novo array chamado aMatriz
				nPos := aScan(aMatriz,{|x| x[1]== aXmlAux[nR,2] })
				
				If nPos == 0
					aAdd(aMatriz,{ aXmlAux[nR,2],"",{} })
					nPos := Len(aMatriz)
				EndIf
				
				aAdd(aMatriz[nPos,3],{aXmlAux[nR,1],aXmlAux[nR,3,1,4]})
							
			EndIf
		Next nS

	Else

		//Monta a expressão do agrupador dinamico, levando em conta que a rotina
		//de agrupadores utiliza o indice 1 do alias principal para a busca
		If AON->(dbSeek(xFilial("AON")+cCodAgrup+aXmlAux[nR,1]))
			
			//Retorna primeiro indice da tabela
			cVarExec := AON->AON_ENTIDA+"->(IndexKey(1))"
			cVarExec := &(cVarExec)
					
			//Remove o campo filial do indice
			If at("_FILIAL",cVarExec) > 0
				cVarExec := SubStr(cVarExec,(at("_FILIAL",cVarExec)+8),Len(cVarExec))
			EndIf
						
			//Monta a expressao campo da chave do indice = chave do agrupador
			If !Empty(cVarExec)
				cWhere   := " ("
				While AON->( !Eof()) .And. AON->(AON_FILIAL+AON_CODAGR+AON_CODNIV) == xFilial("AON")+cCodAgrup+aXmlAux[nR,1]

					cWhere += cVarExec+" = '"+AON->AON_CHAVE+"' OR "	
						
					AON->(dbSkip())
				EndDo
			
				cWhere := Left(cWhere,Len(cWhere)-3)+") "
				cWhere := StrTran(cWhere,"+",cOperador)
							
			EndIf
						
			nPos := aScan(aMatriz,{|x| x[1]== aXmlAux[nR,2] })
				
			If nPos == 0
				aAdd(aMatriz,{ aXmlAux[nR,2],"",{} })
				nPos := Len(aMatriz)
			EndIf

			If !Empty(cWhere)
				aAdd(aMatriz[nPos,3],{aXmlAux[nR,1],cWhere})
				cWhere := ""
			EndIf
			
		EndIf

	EndIf
Next nR	

//Monta a expressão WHERE que será incrementada
//na query principal
For nR := Len(aMatriz) to 1 Step -1
	
	For nS := Len(aMatriz[nR,3]) to 1 Step -1
		
		nPos := aScan(aMatriz,{|x| x[1] == aMatriz[nR,3,nS,1]}) 
		
		If nPos == 0
			aMatriz[nR,2] += aMatriz[nR,3,nS,2]
		Else
			aMatriz[nR,2] += " ("
			aMatriz[nR,2] += aMatriz[nR,3,nS,2]
			aMatriz[nR,2] += " AND ("
			aMatriz[nR,2] += aMatriz[nPos,2]
			aMatriz[nR,2] += ")) "
		
		EndIf

		If nS > 1
			aMatriz[nR,2] += " OR "
		EndIf			
	
	Next
Next

//Agrupa na WHERE a expressão de relacionamento das tabelas
cWhere := "("+aMatriz[1,2]+") "
cWhere := cWhFora + cWhere + " AND "

RestArea(aAreaSX9)
RestArea(aAreaAtu)

Return({cFrom,cWhere})


//------------------------------------------------------------------------------
/*/{Protheus.doc}

Funcao que marca e desmarca o DbTree

@sample		CRM910BChg(oTree,oViewActive,oMdlActive)

@param		ExpO1 - Componente DBTree
			ExpO2 - FwFormView do Agrupador de Registros
			ExpO3 - MPFormModel do Agrupador de Registros

@return		Nenhum

@author		Cleyton F.Alves
@since		10/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM910BChg(oTree,oViewActive,oMdlActive)
	
Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local cIdTree		:= AllTrim(oTree:GetCargo())

If cIdTree <> "000"
	oMdlAOMGrid:SeekLine({{"AOM_CODNIV",cIdTree}})
EndIf
	
oViewActive:Refresh()
	
Return Nil
