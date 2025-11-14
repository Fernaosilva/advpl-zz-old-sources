#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "CRMA580E.CH"

#DEFINE NTAM_COD_INT  2

Static _lMarkAll	:= .F.
Static _F3NvlSel	:= ""
Static _F3FilNiv	:= {}
Static _lEvalLogic	:= .F.

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580E
Rotina que monta tela para seleção dos agrupadores.

@sample	CRMA580E()

@param		aCodAgrup	- Array com codigo dos agrupadores
@param		lParents	- Se .T. retorna somente os niveis pais do agrupador.
@param		lMarkAll	- Se .T. na tela de selecao do niveis permite selecoes multiplas.
@param		lExecView	- Se .T. exibe interface grafica para selecao.
@param		lSelection	- Se .T. exibe campo de controle para selecao do Grid dos agrupadores.
@param		aFilEnt		- Array com as entidades a ser considerada na montagem dos agrupadores.
@param		lF3			- Logico que indica se a funcao está sendo executada atraves de consulta padrao.
@param		lEvalLogic  - Indica que a interface será de um agrupador logico.

@return	aRetorno - String dos agruapdores selecionados.

@author		SI2901 - Cleyton F.Alves
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580E(aCodAgrup,lParents,lMarkAll,lExecView,cTitView,lSelection,aFilEnt,lF3,lEvalLogic)

Local aArea			:= GetArea()
Local aAreaAOL		:= AOL->(GetArea())
Local aAreaAOM		:= AOM->(GetArea())
Local oMdlActive	:= FwModelActive()
Local oModel		:= Nil
Local oView			:= Nil
Local oExecView		:= Nil
Local aButtons		:= {}
Local cCodAgr		:= ""
Local aLoadAOL		:= {}
Local oStructAOL	:= Nil 
Local nX			:= 0
Local nY			:= 0
Local oMdlAOL		:= Nil
Local oMdlAOM		:= Nil
Local oMdlAOMGrid	:= Nil
Local oMdlAOLGrid	:= Nil
Local lMark			:= .T.
Local aRetorno		:= {}
Local bCommit		:= {|| .T. }
Local lSalvar		:= .T. 
 
Default aCodAgrup 	:= {}
Default lParents  	:= .F.
Default lMarkAll  	:= .F.
Default lExecView 	:= .F.
Default cTitView  	:= STR0001 //Agrupador de Registros 
Default lSelection	:= .F.
Default aFilEnt   	:= {}
Default lF3			:= .F.
Default lEvalLogic	:= .F.

_lMarkAll := lMarkAll
_lEvalLogic			:= lEvalLogic

If _lEvalLogic
	lSalvar := .F.	
EndIf

If !Empty(aCodAgrup) .OR. !Empty(aFilEnt) 

	DbSelectArea("AOL")
	DbSetOrder(1)
	
	DbSelectArea("AOM")
	DbSetOrder(1)
					
	oModel:= FWLoadModel("CRMA580E")
	
	oMdlAOL := oModel:GetModel("AOLDETAIL")
	oMdlAOM := oModel:GetModel("AOMDETAIL")	
	
	If lSelection 
		oStructAOL := oMdlAOL:GetStruct()
		oStructAOL:AddField("","","AOL_MARK","L",1,0,{|oMdlAOM| CRMVMarkAOL(oMdlAOM)},Nil,Nil,Nil,Nil,Nil,Nil,.T.)
	EndIf
	
	aLoadAOL := CRM580LAOL(oMdlAOL,aCodAgrup,aFilEnt)
	
	If Len(aLoadAOL) > 0 
	
		oMdlAOL:bLoad:={|| aLoadAOL }
		oMdlAOM:bLoad:={|| CRM580LAOM(oMdlAOM,oMdlAOL:GetValue("AOL_CODAGR")) }
		
		oModel:SetOperation(MODEL_OPERATION_UPDATE)
		
		oModel:GetModel('AOLDETAIL'):SetNoDeleteLine(.T.)
		oModel:GetModel('AOLDETAIL'):SetNoInsertLine(.T.)
		oModel:GetModel('AOLDETAIL'):SetNoUpdateLine(.F.)
		
		oModel:GetModel('AOMDETAIL'):SetNoDeleteLine(.T.)
		oModel:GetModel('AOMDETAIL'):SetNoInsertLine(.T.)
		oModel:GetModel('AOMDETAIL'):SetNoUpdateLine(.F.)
		
		If !lF3
			bCommit := {|| (aRetorno := CRM580ERNvl(oModel,lSelection),.T.) }
		Else
			bCommit := {|| (_F3NvlSel := CRM580EF3Nvl(),.T.) }
		EndIf
		
		oModel:bCommit := bCommit
		oModel:Activate()
										
		If lExecView
			
			aButtons := { {.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}	,;
						  {.F.,Nil},{lSalvar,"OK"},{.T.,"Fechar"},{.F.,Nil}		,;
						  {.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil} }
			
			oView := FWLoadView("CRMA580E")
			
			If lSelection
				oStructAOL := oView:GetViewStruct("AOLDETAIL")
				oStructAOL:AddField("AOL_MARK","01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
			EndIf
			
			oView:SetModel(oModel)
			oView:SetOperation(MODEL_OPERATION_UPDATE)
								
			oExecView := FWViewExec():New()
			oExecView:SetTitle(cTitView)
			oExecView:SetView(oView)
			oExecView:SetModal(.F.)
			oExecView:SetOperation(MODEL_OPERATION_UPDATE)
			oExecView:SetButtons(aButtons)
			
			oExecView:SetSize(450,450)
			
			oExecView:OpenView(.F.)
		
		Else
			
			oMdlAOLGrid := oModel:GetModel("AOLDETAIL")
			
			For nX := 1 To oMdlAOLGrid:Length()
	
				oMdlAOLGrid:GoLine(nX)
			
				oMdlAOMGrid := oModel:GetModel("AOMDETAIL")
				For nY := 1 To oMdlAOMGrid:Length()
					oMdlAOMGrid:GoLine(nY)
					If lParents
						If Len(AllTrim(oMdlAOMGrid:GetValue("AOM_IDINT"))) == NTAM_COD_INT
							oMdlAOMGrid:SetValue("AOM_MARK",.T.)
						EndIf
					Else
						oMdlAOMGrid:SetValue("AOM_MARK",.T.)
					EndIf
				Next nY
				
			Next nX
							
			If CRMA580VldMdl(oModel)
				oModel:CommitData()
			EndIf
							
		EndIf
		
	EndIf
	
	oModel:DeActivate()
	oModel:Destroy()

EndIf

// Tratativa para manter o model da chamada anterior sempre ativo
If oMdlActive <> Nil
	FwModelActive(oMdlActive)
EndIf 

_lMarkAll := .F.

RestArea(aAreaAOM)
RestArea(aAreaAOL)
RestArea(aArea)

Return(aRetorno)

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

Local oStructCAB	:= FWFormModelStruct():New()
Local oStructAOL	:= FWFormStruct(1,"AOL"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local oStructAOM	:= FWFormStruct(1,"AOM"  ,/*bAvalCampo*/,/*lViewUsado*/)
Local bCarga		:= {|| {xFilial("AOL")}}
Local oModel 	 	:= Nil

oStructCAB:AddField("","","CABEC_FILIAL","C",FwSizeFilial(),0)
oStructAOM:AddField("","","AOM_MARK","L",1,0,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)

oModel := MPFormModel():New("CRMA580E",/*bPreValidacao*/,/*bPosVldMdl*/,/*bCommitMdl*/,/*bCancel*/)

oModel:AddFields("CABMASTER",/*cOwner*/,oStructCAB,/*bPreValidacao*/,/*bPosVldMdl*/,bCarga)
oModel:AddGrid("AOLDETAIL","CABMASTER" ,oStructAOL,/*bLinPre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)
oModel:AddGrid("AOMDETAIL","AOLDETAIL" ,oStructAOM,/*bLinPre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)

oModel:SetRelation("AOLDETAIL",{{"AOL_FILIAL","xFilial('AOL')"}},AOL->(IndexKey(1)))
oModel:SetRelation("AOMDETAIL",{{"AOM_FILIAL","xFilial('AOM')"},{"AOL_CODAGR","AOM_CODAGR"}},AOM->(IndexKey(1)))

oModel:GetModel("AOLDETAIL"):SetOptional(.T.)
oModel:GetModel("AOMDETAIL"):SetOptional(.T.)
oModel:GetModel("AOLDETAIL"):SetOnlyQuery(.T.)
oModel:GetModel("AOMDETAIL"):SetOnlyQuery(.T.)

oModel:SetPrimaryKey({""})

oModel:GetModel("CABMASTER"):SetDescription(STR0001) //Agrupador de Registros 

oModel:SetDescription(STR0001) //Agrupador de Registros 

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
Local oModel   	:= FWLoadModel('CRMA580E')
Local oView		:= Nil
Local oPanel		:= Nil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo de marca da tabela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStructAOM:AddField("AOM_MARK","01","","",{},"L","@BMP",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.)
 
oView:=FWFormView():New()
oView:SetModel(oModel)
oView:AddGrid("VIEW_AOL",oStructAOL,"AOLDETAIL")

//Painel Superior
oView:CreateHorizontalBox("QUAD01",35)
oView:CreateHorizontalBox("QUAD02",65)
	
//Cria objetos
oView:AddOtherObject("OBJ_TREE"	,{|oPanel| CRM580DTree(oPanel,oView,oView:GetModel(),_lEvalLogic)})
oView:EnableTitleView("OBJ_TREE",STR0002) //Agrupadores
oView:SetViewProperty('VIEW_AOL',"CHANGELINE",{ { || CRMA580DLdTree(Nil,oView:GetModel()) }})

oView:SetOwnerView("VIEW_AOL","QUAD01")
oView:SetOwnerView("OBJ_TREE","QUAD02" )

oView:ShowUpdateMsg(.F.)

Return oView

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM580LAOL
Retorna os agrupador selecionado pelo usuario.

@sample	CRM580LAOL(oMdlAOL,aCodAgrup,aFilEnt)

@param		Nenhum
@return	ExpC - String dos Agrupadores Selecionados.

@author	SI2901 - Cleyton F.Alves
@since		05/04/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM580LAOL(oMdlAOL,aCodAgrup,aFilEnt)

Local aAreaAOL	:= AOL->(GetArea())
Local aLoadAOL   := {}
Local oStructAOL := oMdlAOL:GetStruct()
Local aCampos    := oStructAOL:GetFields()
Local cMacro     := ""
Local cCodAgr    := ""
Local cAliasAgr  := ""
Local nX         := 0
Local nY		 := 0

If Empty(aFilEnt) 

	DbSelectArea("AOL")
	AOL->(DbSetOrder(1)) //AOL_FILIAL + AOL_CODAGR
	
	For nX := 1 To Len(aCodAgrup)
	
		cCodAgr := aCodAgrup[nX]
		
		If AOL->(dbSeek(xFilial("AOL")+cCodAgr)) .And. AOL->AOL_MSBLQL <> '1'
			
			aAdd(aLoadAOL,{AOL->(Recno()) ,{} })	
			
			For nY := 1 To Len(aCampos)	
			
				If !aCampos[nY][MODEL_FIELD_VIRTUAL]
					cMacro := "AOL->"+ALlTrim(aCampos[nY][MODEL_FIELD_IDFIELD])
				Else 
					If aCampos[nY][MODEL_FIELD_IDFIELD] == "AOL_DSCENT"
						cMacro := "AllTrim(Posicione('SX2',1,AOL->AOL_ENTIDA,'X2NOME()'))"
					ElseIf aCampos[nY][MODEL_FIELD_IDFIELD] == "AOL_MARK"
						cMacro := ".F."
					EndIf
				EndIf
			
				aAdd(aLoadAOL[Len(aLoadAOL),2] , &cMacro )
			Next nY
			
		EndIf
	
	Next nX
	
Else

	DbSelectArea("AOL")
	AOL->(DbSetOrder(2)) //AOL_FILIAL + AOL_ENTIDA
	
	For nX := 1 To Len(aFilEnt)
	
		cAliasAgr := aFilEnt[nX]
			
		If AOL->(dbSeek(xFilial("AOL")+cAliasAgr))
			
			While AOL->AOL_ENTIDA == cAliasAgr
			
				If AOL->AOL_MSBLQL <> '1' 
				
					aAdd(aLoadAOL,{AOL->(Recno()) ,{} })	
					
					For nY := 1 To Len(aCampos)	
						If !aCampos[nY][MODEL_FIELD_VIRTUAL]
							cMacro := "AOL->"+ALlTrim(aCampos[nY][MODEL_FIELD_IDFIELD])
						Else
							If aCampos[nY][MODEL_FIELD_IDFIELD] == "AOL_DSCENT"
								cMacro := "AllTrim(Posicione('SX2',1,AOL->AOL_ENTIDA,'X2NOME()'))"
							ElseIf aCampos[nY][MODEL_FIELD_IDFIELD] == "AOL_MARK"
								cMacro := ".F."
							EndIf
						EndIf
					
						aAdd(aLoadAOL[Len(aLoadAOL),2] , &cMacro )
					Next nY
					
				EndIf
				
				AOL->(DbSkip())
			End
				
		EndIf
		
	Next nX
	
EndIf

RestArea(aAreaAOL)

Return(aLoadAOL)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM580LAOM

Retorna os agrupador selecionado pelo usuario.

@sample	CRM580LAOM(oMdlAOM,cCodAgr)

@param		Nenhum
@return		ExpC - String dos Agrupadores Selecionados.

@author		SI2901 - Cleyton F.Alves
@since		05/04/2015
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM580LAOM(oMdlAOM,cCodAgr)

Local aLoadAOM   := {}
Local oStructAOM := oMdlAOM:GetStruct()
Local aCampos    := oStructAOM:GetFields()
Local cMacro     := ""
Local nY		 := 0

Private INCLUI 	:= .F.

If AOM->(dbSeek(xFilial("AOM")+cCodAgr))
	WHile AOM->(!Eof()) .And. AOM->AOM_FILIAL == xFilial("AOM") .And. AllTrim(AOM->AOM_CODAGR) == AllTrim(cCodAgr)
		aAdd(aLoadAOM,{AOM->(Recno()) ,{} })	
		For nY := 1 To Len(aCampos)	
			If !aCampos[nY][MODEL_FIELD_VIRTUAL]
				cMacro := "AOM->"+ALlTrim(aCampos[nY][MODEL_FIELD_IDFIELD])
			Else
				cMacro := ALlTrim(aCampos[nY][MODEL_FIELD_INIT])
			EndIf

			aAdd(aLoadAOM[Len(aLoadAOM),2] , &cMacro )
		Next nY
		AOM->(dbSkip())
	EndDo	
EndIf

Return(aLoadAOM)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580EMrkAll
Define que usuario poderá selecionar todos os niveis do agrupador fixo ou dinamico.

@sample		CRMA580EMrkAll()

@param		Nenhum
@return	ExpL - Flag para permitir selecionar todos os níveis do agrupador.

@author	Anderson
@since		05/04/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580EMrkAll()
Return(_lMarkAll)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580EF3Nvl
Retorna o nivel do agrupador selecionado no model. 

@sample	CRM580EF3Nvl

@param		Nenhum

@return		Nenhum
@author		Anderson Silva
@since		12/05/2015
@version	12.5
/*/
//------------------------------------------------------------------------------
Static Function CRM580EF3Nvl()
Local oModel		:= FwModelActive()
Local oMdlAOMGrid	:= oModel:GetModel("AOMDETAIL")
Local cCodNiv		:= ""

If oMdlAOMGrid:GetValue("AOM_MSBLQL") == "2"
	cCodNiv := oMdlAOMGrid:GetValue("AOM_CODNIV") 
EndIf

Return(cCodNiv)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580EGNvl
Retorna o nivel do agrupador para a consulta padrao.

@sample	CRMA580EGNvl

@param		Nenhum

@return	Nenhum
@author	Anderson Silva
@since		12/05/2015
@version	12.5
/*/
//------------------------------------------------------------------------------
Function CRMA580EGNvl() 
Return(_F3NvlSel)

//------------------------------------------------------------------------------
/*/	{Protheus.doc} CRM580ERNvl
Retorna os niveis do agrupador selecionado pelo usuario.

@sample		CRM580ERNvl()

@param		Nenhum

@return		ExpA - Array com os níveis do agrupador.

@author		Anderson
@since		05/04/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRM580ERNvl(oModel,lSelection)

Local oMdlAOLGrid		:= oModel:GetModel("AOLDETAIL")
Local oMdlAOMGrid		:= oModel:GetModel("AOMDETAIL")
Local aGroupMark		:= {}
Local nX				:= 0
Local nY				:= 0
Local nZ            	:= 0
Local aFilAux			:= {}
Local cAliasAgr			:= ""
Local cXml				:= ""
Local aFilters			:= {}
Local nPosGroup			:= 0 
Local cCodAgr			:= ""
Local cTypeAgr			:= ""
Local lMark				:= .T.

For nX := 1 To oMdlAOLGrid:Length()
	
	oMdlAOLGrid:GoLine(nX)
	
	// Verificar se controle de selecao do GRID AOL esta ativo
	If lSelection
		lMark := oMdlAOLGrid:GetValue("AOL_MARK")	
	EndIf
	
	If lMark
		cCodAgr		:= oMdlAOLGrid:GetValue("AOL_CODAGR")
		cTypeAgr	:= oMdlAOLGrid:GetValue("AOL_TIPO")
		cAliasAgr	:= oMdlAOLGrid:GetValue("AOL_ENTIDA")
	
		For nY := 1 To oMdlAOMGrid:Length()
		
			oMdlAOMGrid:GoLine(nY)
			
			If oMdlAOMGrid:GetValue("AOM_MARK") .OR. _lEvalLogic
			
				cXml := oMdlAOMGrid:GetValue("AOM_FILXML") 
				
				If !Empty(cXml)
					aFilAux	:= CRMA580XTA(cXml)
					
					For nZ := 1 To Len(aFilAux)
					
						aAdd(aFilters,{ IIF(!Empty(aFilAux[nZ][8]),aFilAux[nZ][8],cAliasAgr)	,;
										aFilAux[nZ][1]										 		,;
										aFilAux[nZ][2]										 		,;
										aFilAux[nZ][3] 										 		,;
										aFilAux[nZ][11]										 		,;
										aFilAux[nZ][12]										 		})
					Next nZ
				EndIf
				
				nPosGroup := aScan(aGroupMark,{|z| z[1] == cCodAgr})		
				If nPosGroup > 0
					aAdd(aGroupMark[nPosGroup][4],{oMdlAOMGrid:GetValue("AOM_CODNIV"),oMdlAOMGrid:GetValue("AOM_NIVPAI"),aFilters})
				Else
					aAdd(aGroupMark,{cCodAgr,cTypeAgr,cAliasAgr, { {oMdlAOMGrid:GetValue("AOM_CODNIV"),oMdlAOMGrid:GetValue("AOM_NIVPAI"),aFilters} } })	
				EndIf
				aFilters	:= {}
				
			EndIf
			
		Next nY
		
	EndIf
	
Next nX

Return(aGroupMark)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMVMarkAOL

Controla o campo AOL_MARK do GRID AOL para permitir apenas uma linha marcada.

@sample	CRMVMarkAOL(oMdlAOL)

@param		oMdlAOL	- Objeto do modelo de dados atual.
@return	.T.			- Sempre retorna verdadeiro para efetivar a validacao.

@author	Jonatas Martins
@since		23/04/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMVMarkAOL(oMdlAOL)

Local oView		:= FwViewActive()
Local nLinAtu		:= oMdlAOL:GetLine()  
Local lMark	 	:= oMdlAOL:GetValue("AOL_MARK")
Local nX			:= 0

For nX := 1 To oMdlAOL:Length()
	oMdlAOL:GoLine(nX)
	oMdlAOL:LoadValue("AOL_MARK",.F.)
Next nX

oMdlAOL:GoLine(nLinAtu)
oMdlAOL:LoadValue("AOL_MARK",lMark)

oView:Refresh()

Return .T.

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580EF3N
F3 do Agrupador para retornar o nivel selecionado. 

@sample	CRMA580EF3N

@param		Nenhum

@return	Nenhum
@author	Anderson Silva
@since		12/05/2015
@version	12.5
/*/
//------------------------------------------------------------------------------
Function CRMA580EF3N()

Local aAreaA00	:= A00->(GetArea())
Local aAreaAOM	:= AOM->(GetArea())
Local oMdlActive	:= FwModelActive()
Local aCodAgrup	:= {}
Local lExecView	:= .T.
Local lF3			:= .T.
Local lRetorno	:= .T.
Local cCodTerPai	:= ""
Local cCodAgr		:= ""

If oMdlActive <> Nil
	Do Case
		Case oMdlActive:GetId() == "CRMA640"	
			cCodTerPai	:= FwFldGet("AOY_SUBTER")
			cCodAgr	:= FwFldGet("AOZ_CODAGR")
			
			If !Empty(cCodTerPai)					
				//-------------------------------------------------------------------
				// Função que monta filtros do F3 na hierarquia de territórios pais
				//-------------------------------------------------------------------			
				CRM580EF3Fil(cCodAgr)				
			Else
				cCodAgr := FwFldGet('AOZ_CODAGR')
			EndIf
						
	Case oMdlActive:GetId() == "CRMA650"
			cCodAgr := FwFldGet('A01_CODAGR')
		Case oMdlActive:GetId() == "CRMA940"
			cCodAgr := FWFLDGET('AZ9_CODAGR')
	EndCase
	
	If !Empty(cCodAgr)	
		aCodAgrup := {cCodAgr}
		CRMA580E(aCodAgrup,/*lParents*/,/*lMarkAll*/,lExecView,/*cTitView*/,/*lSelection*/,/*aFilEnt*/,lF3)
	Else
		MsgStop(STR0005) //"Código do agrupador não foi informado!"
	EndIf
	
Else
	MsgStop(STR0005) //"Código do agrupador não foi informado!"
EndIf

RestArea(aAreaAOM)
RestArea(aAreaA00)

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580EF3Fil
Função que busca o níves que devem ser filtrados no F3. 

@sample	CRM580EFilF3()

@param		cCodAgr, caracter, Código do agrupador

@return	Nenhum
@author	Jonatas Martins
@since		28/07/2015
@version	12.1.6
/*/
//------------------------------------------------------------------------------
Static Function CRM580EF3Fil(cCodAgr)

Local aFather	:= {}
Local aAgrup	:= {}
Local nX		:= 0
Local nPos		:= 0

Default cCodAgr := ""

_F3FilNiv := {}

//---------------------------------------------------
// Função que obtem a estrutura de territórios pais
//---------------------------------------------------
aFather := CRMA640AFather(FwFldGet("AOY_CODTER"))


For nX := 1 To Len(aFather)
	//----------------------------------------------------------------------
	// Função que obtem a estrutura de agrupadores e níveis dos territórios
	//----------------------------------------------------------------------
	aAgrup := CRMA640AgrTer(aFather[nX])
	
	nPos := aScan( aAgrup, { |x| x == cCodAgr } )
	
	//--------------------------------------------------------------------------------
	// Verifica se o agrupador existe na estrutura e busca os níveis para filtrar
	//--------------------------------------------------------------------------------
	If nPos > 0
		_F3FilNiv := CRMA640ANivAgr(aFather[nX],cCodAgr)
		Exit
	EndIf
Next nX			
				
Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580EGFil

Função que retorna o array de agrupadores filtrados no território

@sample	CRMA580EGFil()

@param		Nenhum

@return	_F3FilNiv, array, Variável de filtros dos agrupadores

@author	Jonatas Martins
@since		28/05/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580EGFil()
Return(_F3FilNiv)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580EClF

Função que limpa o array de filtros dos níveis dos agrupadores 

@sample	CRMA580EClF()

@param		Nenhum

@return	.T., lógico, Indicando que o array está vazio 

@author	Jonatas Martins
@since		28/05/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580EClF()
_F3FilNiv := {}
Return(.T.)

//------------------------------------------------------------------------------
