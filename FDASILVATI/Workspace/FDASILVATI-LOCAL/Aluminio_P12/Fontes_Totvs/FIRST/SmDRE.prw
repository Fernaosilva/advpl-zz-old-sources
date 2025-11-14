#Include 'Protheus.ch'
#Include 'SMDRE.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.CH"

#DEFINE MVCMODEL "SMDRE"
#DEFINE ENTITY "Z24"


/*/{Protheus.doc} SMDRE
Inclusao de DRE

@author janaina.jesus
@since 13/09/2016
@version 1.0
/*/
Function SMDRE()

Return SmMVCBrw(ENTITY, STR0001, menudef())


/*/{Protheus.doc} ViewDef
ViewDef da rotina de inclusao de DRE

@author janaina.jesus
@since 13/09/2016
@version 1.0
/*/
Static Function ViewDef()
Local oView := SmViewDef(ENTITY, FWLoadModel(MVCMODEL))
Local oStruZ25 := FWFormStruct(2, "Z25")
Local oStruZ26 := FWFormStruct(2, "Z26")

oView:AddGrid(  "VIEW_Z25", oStruZ25, "Z25DETAIL" )
oView:AddIncrementField("VIEW_Z25","Z25_ITEM")

oView:AddGrid(  "VIEW_Z26", oStruZ26, "Z26DETAIL" )

oStruZ26:SetProperty( "Z26_DESCRI", MVC_VIEW_CANCHANGE , .F. )

oView:CreateHorizontalBox( "SUPERIOR",  24 ) // Box superior
oView:CreateHorizontalBox( "INFERIOR1", 38 ) // Box Itens
oView:CreateHorizontalBox( "INFERIOR2", 38 ) // Box Subitens

oView:SetOwnerView( "VIEW_Z24"	    , "SUPERIOR"  )  // Cabeçalho
oView:SetOwnerView( "VIEW_Z25"	    , "INFERIOR1" )  // Itens
oView:SetOwnerView( "VIEW_Z26"	    , "INFERIOR2" )  // Subitens

Return oView

/*/{Protheus.doc} ModelDef
ModelDef da rotina de inclusao de DRE

@author janaina.jesus
@since 13/09/2016
@version 1.0
/*/
Static Function ModelDef()
Local oModel := SmModelDef(ENTITY, MVCMODEL, {|o| prevalid(o)}, {|o| posvalid(o)}, {|o| commit(o)}, /*bCancel*/, {|o| preactive(o)})
Local oStruZ25 := FWFormStruct(1, "Z25")
Local oStruZ26 := FWFormStruct(1, "Z26")

// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Cadastro de DRE' )

oModel:AddGrid("Z25DETAIL", "Z24MASTER", oStruZ25, {|a,b,c| prevldZ25(a,b,c) },  /*bPosValidacao*/, /*bCarga*/)
oModel:SetRelation("Z25DETAIL", { { "Z25_FILIAL", "xFilial('Z25')" }, { "Z25_CODIGO", "Z24_CODIGO" } }, Z25->(IndexKey(1)))
oModel:GetModel( "Z25DETAIL" ):SetUniqueLine({"Z25_ITEM" })

oModel:AddGrid("Z26DETAIL", "Z25DETAIL", oStruZ26, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/)
oModel:SetRelation("Z26DETAIL", { { "Z26_FILIAL", "xFilial('Z26')" }, { "Z26_CODIGO", "Z24_CODIGO" }, { "Z26_ITEM", "Z25_ITEM" } }, Z26->(IndexKey(1)))
oModel:GetModel( "Z26DETAIL" ):SetUniqueLine({"Z26_CODCAT" })

// Adiciona a descrição do Componente do Modelo de Dados
oModel:GetModel( 'Z25DETAIL' ):SetDescription( 'Item de DRE' )

// Adiciona a descrição do Componente do Modelo de Dados
oModel:GetModel( 'Z26DETAIL' ):SetDescription( 'SubItem de DRE' )

Return oModel

/*/{Protheus.doc} MenuDef
MenuDef da rotina de inclusao de DRE

@author janaina.jesus
@since 13/09/2016
@version 1.0
/*/
Static Function MenuDef()
Local aRet := SmMenuDef(MVCMODEL, .T., .T., .T.)

Return aRet

/*/{Protheus.doc} prevldZ25
Efetua o prevalid da rotina de inclusao de DRE

@author janaina.jesus
@since 13/09/2016
@version 1.0
/*/
Static Function prevldZ25(oFW, nLine, cOper)
Local cItem   := oFW:GetValue("Z25_ITEM", nLine)
Local cIteAnt := oFW:GetValue("Z25_ITEANT", nLine)
Local lRet    := .T.
Local oView

If cOper == "DELETE"
	If !Empty(cIteAnt)
		nI := SmMVCItPos(oFW, "Z25_ITEANT", cItem)
		If nI != 0
			oFW:LoadValue("Z25_ITEANT", "")
			oFW:GoLine(nI)
			oFW:LoadValue("Z25_ITEANT", cIteAnt)
			oFW:GoLine(nLine)
			oView := FWViewActive()
			If oView != nil
				oView:Refresh()
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} prevalid
Checa se o registro pode ser editado

@author thiago.santos
@since 16/09/2016
@version 1.0
/*/
Static Function preactive(oModel)
Local lRet  := .T.
Local nOper := oModel:GetOperation()

If nOper != MODEL_OPERATION_VIEW .And. nOper != MODEL_OPERATION_INSERT .And. Z24->Z24_CODIGO == StrZero(0, Len(Z24->Z24_CODIGO))
	SmHelp(2, "accessDenied", "Não é permitida alteração ou deleção da DRE Padrão", "Inclua uma nova DRE")
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} prevalid
Efetua o prevalid da rotina de inclusao de DRE

@author janaina.jesus
@since 13/09/2016
@version 1.0
/*/
Static Function prevalid(oModel)
Local nOper := oModel:GetOperation()

If nOper == MODEL_OPERATION_UPDATE
	
EndIf

Return .T.

/*/{Protheus.doc} posvalid
Efetua o posvalid da rotina de inclusao de DRE

@author janaina.jesus
@since 13/09/2016
@version 1.0
/*/
Static Function posvalid(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()
Local oCab       := oModel:GetModel("Z24MASTER")
Local oIte       := oModel:GetModel("Z25DETAIL")
Local oDet       := oModel:GetModel("Z26DETAIL")
Local nI         := 0
Local nJ         := 0
Local nLen       := 0
Local cTipoItem  := ""
Local cTipoSubI  := ""
Local cCodCat    := ""
Local aAncora    := {}
Local nAncora    := 0
Local nLastIt    := 0
Local lDefOrd    := .F.
Local cOrdem
Local cDefOrd
Local cAux

If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT
	lDefOrd := (SmMVCItPos(oIte, {|o, nJ| !Empty(o:GetValue("Z25_ITEANT", nJ))}) == 0)
	If lDefOrd
		cDefOrd := ""
		lAncora := .T.
	EndIf
	nLen := oIte:GetQtdLine()
	For nI := 1 to nLen
		If !oIte:IsDeleted(nI)
			oIte:GoLine(nI)
			cTipoItem:= oIte:GetValue("Z25_TIPO")
			For nJ := 1 to oDet:GetQtdLine()
				cCodCat :=  oDet:GetValue("Z26_CODCAT", nJ)
				cTipoSubI:= POSICIONE("SED", 1, cCodCat, "ED_TPCART")
				If cTipoItem == "1" .And. !(cTipoSubI $ "1|7")
					SmHelp(2, "CategoryValue", "Categoria invalida para o tipo informado.", "Informe categoria de saída.")
					lRet := .F.
					Exit
				ElseIf cTipoItem == "2" .And. (cTipoSubI $ "1|7")
					SmHelp(2, "CategoryValue", "Categoria invalida para o tipo informado.", "Informe categoria de entrada.")
					lRet := .F.
					Exit
				EndIf
			Next nJ
			If !lRet
				Exit
			ElseIf lDefOrd
				oIte:LoadValue("Z25_ITEANT", cDefOrd)
				cDefOrd := oIte:GetValue("Z25_ITEM")
				Loop
			ElseIf Empty(oIte:GetValue("Z25_ITEANT"))
				aAdd(aAncora, nI)
			ElseIf SmMVCItPos(oIte, "Z25_ITEANT", oIte:GetValue("Z25_ITEM", nI)) == 0
				If nLastIt == 0
					nLastIt := nI
				Else
					SmHelp(2, "multipleFinalItem", "Há mais de um item configurado como último", "Corrija a definição de ordem dos itens")
					lRet := .F.
					Exit
				EndIf
			EndIf

			cAux := oIte:GetValue("Z25_ITEANT")
			If !Empty(cAux)
				nJ := SmMVCItPos(oIte, "Z25_ITEM", cAux)
				If nJ == 0
					smHelp(2, "invalidValue", "Item informado não existe", "Informe uma linha existente")
					lRet := .F.
					Exit
				EndIf
	
				If lRet .And. oIte:IsDeleted(nJ)
					smHelp(2, "invalidValue", "Linha referenciada é deletada", "Informe o código de uma linha não deletada")
					lRet := .F.
					Exit
				EndIf
	
				While !Empty(cAux) .And. cAux != oIte:GetValue("Z25_ITEM")
					nJ := SmMVCItPos(oIte, "Z25_ITEM", cAux)
					If nJ == 0
						cAux := ""
					Else
						cAux := oIte:GetValue("Z25_ITEANT", nJ)
					Endif
				EndDo
	
				If cAux == oIte:GetValue("Z25_ITEM")
					smHelp(2, "circularReference", "Item definido gera uma referência circular", "Informe um item que não forma uma referência circular")
					lRet := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next nI
	If lRet .And. !lDefOrd
		nJ := Len(aAncora)
		If nJ == 0
			SmHelp(2, "noAnchorItem", "Deve existir um item sem referência para um anterior", "Defina qual será o primeiro item")
			lRet := .F.
		ElseIf nJ > 1
			For nI := 1 To nJ
				If SmMVCItPos(oIte, "Z25_ITEANT", oIte:GetValue("Z25_ITEM", aAncora[nI])) > 0
					If nAncora > 0
						SmHelp(2, "multipleAnchorItem", "Não podem haver dois items sem item anterior sendo referenciados por outro", "Corrija a definição de ordem dos itens")
						lRet := .F.
						Exit
					Else
						nAncora := aAncora[nI]
						If nLastIt == 0
							nLastIt := nAncora
						EndIf
					EndIf
				EndIf
			Next

			If lRet .And. nLastIt == 0
				SmHelp(2, "invalidSequence", "A sequência configurada nos itens é inválida", "Corrija a definição de ordem dos itens")
				lRet := .F.
			EndIf
			
			If lRet
				cAux := oIte:GetValue("Z25_ITEM", nLastIt)
				For nI := 1 To nJ
					If nAncora != nI
						oIte:GoLine(aAncora[nI])
						oIte:LoadValue("Z25_ITEANT", cAux)
						cAux := oIte:GetValue("Z25_ITEM")
					Endif
				Next
			EndIf
		EndIf
	EndIf

	If lRet
		cAux := Space(TamSX3("Z25_ORDEM")[1])
		nI := SmMVCItPos(oIte, {|o, nL| !o:IsDeleted(nL) .And. o:GetValue("Z25_ITEANT", nL) == cAux})
		cOrdem := StrZero(0, TamSX3("Z25_ORDEM")[1])
		While nI > 0
			oIte:GoLine(nI)
			cOrdem := Soma1(cOrdem)
			oIte:LoadValue("Z25_ORDEM", cOrdem)
			cAux := oIte:GetValue("Z25_ITEM")
			nI := SmMVCItPos(oIte, {|o, nL| !o:IsDeleted(nL) .And. o:GetValue("Z25_ITEANT", nL) == cAux})
		EndDo
	EndIf
	oIte:GoLine(1)
EndIf

Return lRet

/*/{Protheus.doc} commit
Efetua o commit da rotina de inclusao de DRE

@author janaina.jesus
@since 13/09/2016
@version 1.0
/*/
Static Function commit(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()
Local lRetCommit

If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT
	lRetCommit := FWFormCommit(oModel, {|o| _Before(o, nOper, @lRet) }, {|o| _After(o, nOper, @lRet) })
	lRet := lRet .And. lRetCommit
Else
	lRet := FWFormCommit(oModel)
EndIf

Return lRet

/*/{Protheus.doc} _Before
Função chamada pelo fwformcommit, após cada salvamento de um modelo do mvc

@author janaina.jesus
@since 14/09/2016
@version 1.0
/*/
Static Function _Before(oFW, nOper, lRet)

Return lRet

/*/{Protheus.doc} _Before
Função chamada pelo fwformcommit, após cada salvamento de um modelo do mvc

@author janaina.jesus
@since 14/09/2016
@version 1.0
/*/
Static Function _After(oFW, nOper, lRet)

Return lRet

/*/{Protheus.doc} SmVldZ25
Função que valida o campo IteAnt, para verificar a ordem correta dos registros.

@author janaina.jesus
@since 15/09/2016
@version 1.0
/*/
Function SmVldZ25(cCampo)
Local oModel     := FwModelActive()
Local oIte      := oModel:GetModel("Z25DETAIL")
Local nOper      := oModel:GetOperation()
Local lRet       := .T.
Local lVazio     := Vazio()
Local nI         := 0
Local nK         := 0
Local cAux

If !lVazio
	If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_INSERT
		If cCampo == "Z25_ITEANT"
			If M->Z25_ITEANT == M->Z25_ITEM
				smHelp(2, "invalidValue", "O item anterior não pode ser igual ao item", "Informe um valor diferente no item anterior")
				lRet := .F.
			EndIf

			If lRet
				nI := SmMVCItPos(oIte, "Z25_ITEM", M->Z25_ITEANT)
			EndIf

			If lRet .And. nI > 0
				If lRet .And. oIte:IsDeleted(nI)
					smHelp(2, "invalidValue", "Linha referenciada é deletada", "Informe o código de uma linha não deletada")
					lRet := .F.
				EndIf
	
				If lRet
					cAux := M->Z25_ITEANT
					While !Empty(cAux) .And. cAux != M->Z25_ITEM
						nI := SmMVCItPos(oIte, "Z25_ITEM", cAux)
						If nI == 0
							cAux := ""
						Else
							cAux := oIte:GetValue("Z25_ITEANT", nI)
						Endif
					EndDo
	
					If cAux == M->Z25_ITEM
						smHelp(2, "circularReference", "Item definido gera uma referência circular", "Informe um item que não forma uma referência circular")
						lRet := .F.
					EndIf
				EndIf
	
				If lRet
					//Alterar a linha que aponta para a refeenciada, caso exista, para apontar para a nova linha
					nK := oIte:GetLine()
					nI := SmMVCItPos(oIte, {|oFW, nJ| nJ != nK .And. oIte:GetValue("Z25_ITEANT", nJ) == M->Z25_ITEANT})
					If nI != 0
						oIte:GoLine(nI)
						oIte:LoadValue("Z25_ITEANT", M->Z25_ITEM)
						oIte:GoLine(nK)
						oView := FWViewActive()
						If oView != nil
							oView:Refresh()
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return lRet