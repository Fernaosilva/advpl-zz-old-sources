#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "CRMA580D.CH"
#INCLUDE "DBTREE.CH"

#DEFINE NTAM_COD_INT  2

Static oTree	:= Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580Cons

Função para  para consulta especifica, que mostra os registros conforme o alias escolhido pelo usuario e
guarda o x2 unico do registro na variavel estatica 'cChvReg'

@sample		CRMA580Cons()

@param		Nenhum

@return		ExpL - Verdadeiro / Falso

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580Cons()

Local lRetorno  := .F.
Local cAlias    :=  ""
Local aDadSX2   := {}
Local oModel    := FwModelActive()
Local oMdlAOL	:= oModel:GetModel("AOLMASTER")
Local aAreaSXB	:= SXB->(GetArea())

//variavel de retorno para consulta especifica
Static _cChvReg := ""

If oModel <> Nil .And. oModel:cId == "CRMA580B"

	cAlias	:= oMdlAOL:GetValue("AOL_ENTIDA")

	SXB->(DbSetOrder(1))
	If SXB->(DbSeek(PadR(cAlias,6)))
		If Conpad1(,,,cAlias)
	aDadSX2  := CRMXGetSX2(cAlias)
			If Len(aDadSX2) > 0
				_cChvReg := (cAlias)->&(aDadSX2[1])
				lRetorno := .T.
			EndIf
		EndIf
	Else
		MsgAlert(STR0001) //"Não há consulta padrão para entidade do agrupador."
	EndIf

Else
	MsgAlert(STR0002)//"O Agrupadores de registro não está ativo!"
EndIf

RestArea(aAreaSXB)

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580RChv

Função para retornar o valor da variavel 'cChvReg' obtido na consulta padrão (especifica) CRMA580Cons.

@sample		CRMA580RChv()

@param		Nenhum

@return	_cChvReg - Chave do Registro

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580RChv()
Return (_cChvReg)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580Tree

Cria o objeto DbTree.

@sample		CRM580Tree(oPanel,oViewActive,oMdlActive)

@param		ExpO1 - Panel AddOtherObject
			ExpO2 - FWFormView Ativa
			ExpO3 - MPFormModel Ativo
			ExpL4 - Cria um componente para avaliar o agrupador logico no Tree.

@return		Nenhum

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRM580DTree(oPnlMvc,oViewActive,oMdlActive,lEvalLogic)

Local oMenuPop 		:= Nil
Local aMenuPop 		:= {}
Local oMdlAOLGrid		:= Nil
Local oMdlAOLField	:= Nil
Local oMdlAOMGrid		:= oMdlActive:GetModel("AOMDETAIL")
Local cAOLResumo	 	:= ""
Local oPnlLogic		:= Nil
Local oPnlTree		:= Nil

Default oPnlMvc		:= Nil
Default oViewActive	:= Nil
Default oMdlActive	:= Nil
Default lEvalLogic	:= .F.

If IsInCallStack("CRMA580E")
	oMdlAOLGrid := oMdlActive:GetModel("AOLDETAIL")
	cAOLResumo :=  oMdlAOLGrid:GetValue("AOL_RESUMO")
	If lEvalLogic
		oPnlLogic	:= TPanel():New(01,01,"",oPnlMvc,,,,CLR_WHITE,CLR_WHITE,25,25)
		oPnlLogic:Align := CONTROL_ALIGN_TOP
		oPnlTree	:= TPanel():New(01,01,"",oPnlMvc,,,,CLR_WHITE,CLR_WHITE,100,100)	
		oPnlTree:Align := CONTROL_ALIGN_ALLCLIENT
	Else
		oPnlTree := oPnlMVC
	EndIf
Else
	oMdlAOLField := oMdlActive:GetModel("AOLMASTER")
	cAOLResumo 	 := oMdlAOLField:GetValue("AOL_RESUMO")		
	oPnlTree		:= oPnlMVC
EndIf

oTree := DBTree():New(0,0,000,000,oPnlTree,{|| .T. },{|| .T. },.T.)	// Adiciona a tree na view
oTree:Align := CONTROL_ALIGN_ALLCLIENT
oTree:AddItem( cAOLResumo+Space(200), CRMA580Root(), "FOLDER12", "FOLDER13",,,1)  // RAIZ //"Entidades

If !( oMdlAOMGrid:IsEmpty() )
	oTree:BeginUpdate() 
	Processa( {|| CRMA580DLdTree( oMdlActive ) }, STR0016, "" ) //"Carregando níveis do agrupador..."
	oTree:EndUpdate()
EndIf

MENU oMenuPop POPUP OF oTree

AAdd(aMenuPop,MenuAddItem(STR0003,,,.T.,,,,oMenuPop,{|| CRM580MntItem(oViewActive,oMdlActive,MODEL_OPERATION_VIEW)},,,,,{||.T.})) 	//"Visualizar"
AAdd(aMenuPop,MenuAddItem(STR0004,,,.T.,,,,oMenuPop,{|| CRM580MntItem(oViewActive,oMdlActive,MODEL_OPERATION_INSERT)},,,,,{||.T.})) //"Adicionar"
AAdd(aMenuPop,MenuAddItem(STR0005,,,.T.,,,,oMenuPop,{|| CRM580MntItem(oViewActive,oMdlActive,MODEL_OPERATION_UPDATE)},,,,,{||.T.}))	//"Alterar"
AAdd(aMenuPop,MenuAddItem(STR0006,,,.T.,,,,oMenuPop,{|| CRM580MntItem(oViewActive,oMdlActive,MODEL_OPERATION_DELETE)},,,,,{||.T.}))	//"Excluir"

ENDMENU

//Clique com botao esquerdo do mouse
oTree:BLClicked	:= {|| CRMA580DTClick(oViewActive,oMdlActive) }

If IsInCallStack("CRMA580E")
	If lEvalLogic
		CRMA580FComp(oPnlLogic,oTree,oMdlActive,oViewActive)	
		oTree:SetDisable()
	EndIf
Else
	// Bloco de change do Tree
	oTree:bChange	:= {|| CRM580TChange(oMdlActive) }
	// Posição x,y em relação a Dialog
	oTree:BrClicked := {|oTree,x,y| oMenuPop:Activate( x, y-180, oTree ) }
EndIf

oTree:EndTree()

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580MntItem

Controla a Operação CRUD do Tree.

@sample		CRM580MntItem(oViewActive,oMdlActive,nOperation)

@param		ExpO1 - FwFormView do Agrupador de Registros
			ExpO2 - MPFormModel do Agrupador de Registros
			ExpN3 - Operacao CRUD

@return		ExpL - Verdadeiro / Falso

@author		Anderson Silva
@since		21/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM580MntItem(oViewActive,oMdlActive,nOperation)

Local oMdlAOMGrid	:= Nil
Local oMdlAOMField	:= Nil
Local oModelCad		:= Nil
Local oStructAOM	:= Nil
Local aCampos		:= {}
Local oView			:= Nil
Local oExecView		:= Nil
Local nX			:= 0
Local xValor		:= Nil
Local lRetorno		:= .T.
Local aLdAOMField	:= {}
Local cOperation	:= ""
Local nLinAtu		:= 0
Local lAllLinesDel	:= .T.
Local aButtons		:= {}

If AllTrim(oTree:GetCargo()) == CRMA580Root() .AND. !(nOperation == MODEL_OPERATION_INSERT)
	If nOperation == MODEL_OPERATION_VIEW
		FWExecView(Upper(STR0008),'VIEWDEF.CRMA580',nOperation,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/) //"Visualizar"
	ElseIf nOperation == MODEL_OPERATION_UPDATE .OR. nOperation == MODEL_OPERATION_DELETE
		MsgAlert(STR0007)	 //"Operação não permitida!"
	EndIf
Else
	
	oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
	nLinAtu		:= oMdlAOMGrid:GetLine()
			
	For nX := 1 To oMdlAOMGrid:Length()
		oMdlAOMGrid:GoLine(nX)
		If !oMdlAOMGrid:IsDeleted() 
			// Só valida o model se todas as linhas do AOM estiverem deletadas
			lAllLinesDel := .F.
			Exit
		EndIf
	Next nX
	
	oMdlAOMGrid:GoLine(nLinAtu)
	
	If (lAllLinesDel .OR. oTree:Total() == 1 .OR. nOperation <> MODEL_OPERATION_INSERT .OR. CRMA580VldMdl(oMdlActive) )
		
		// Retorna DbTree ativo
		
		//ModelGrid dos Niveis do Agrupador
		oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
		
		oModelCad:= FWLoadModel("CRMA580C")
		oModelCad:SetOperation(nOperation)
		
		oMdlAOMField := oModelCad:GetModel("AOMMASTER")
		oStructAOM	 := oMdlAOMField:GetStruct()
		aCampos		 := oStructAOM:GetFields()
		
		If nOperation <> MODEL_OPERATION_INSERT
			If !oMdlAOMGrid:SeekLine({{"AOM_CODNIV",AllTrim(oTree:GetCargo())}})
				lRetorno := .F.
			EndIf
		EndIf
		
		If lRetorno
			
			If nOperation == MODEL_OPERATION_UPDATE
				oModelCad:Activate()
				For nX := 1 To Len(aCampos)
					If nOperation == MODEL_OPERATION_INSERT .AND. aCampos[nX][MODEL_FIELD_IDFIELD] == "AOM_NIVPAI"
						xValor := AllTrim(oTree:GetCargo())
					Else
						xValor := oMdlAOMGrid:GetValue(aCampos[nX][MODEL_FIELD_IDFIELD])
					EndIf
					oMdlAOMField:LoadValue(aCampos[nX][MODEL_FIELD_IDFIELD],xValor)
				Next nX
			Else
				// Visualizacao e Exclusao faz load no model
				For nX := 1 To Len(aCampos)
					aAdd(aLdAOMField,oMdlAOMGrid:GetValue(aCampos[nX][MODEL_FIELD_IDFIELD]))
				Next nX
				oMdlAOMField:bLoad := {|| aLdAOMField }
				oModelCad:Activate()
			EndIf
			
			oView := FWLoadView("CRMA580C")
			oView:SetModel(oModelCad)
			oView:SetOperation(nOperation)
			
			Do Case
				Case nOperation == MODEL_OPERATION_VIEW
					cOperation := STR0008  //"Visualizar"
				Case nOperation == MODEL_OPERATION_INSERT
					cOperation := STR0009 //"Incluir"
				Case nOperation == MODEL_OPERATION_UPDATE
					cOperation := STR0010 //"Alterar"
				Case nOperation == MODEL_OPERATION_DELETE
					cOperation := STR0011 //"Excluir"
			EndCase
			
			
			aButtons := { {.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}	,;
			{.F.,Nil},{.T.,Nil},{.T.,Nil},{.F.,Nil}				,;
			{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil} }
			
			oExecView := FWViewExec():New()
			oExecView:SetTitle(STR0012+Upper(cOperation))
			oExecView:SetView(oView)
			oExecView:SetModal(.T.)
			oExecView:SetOK({|| CRM580DAtuGrd(oViewActive,oMdlActive,oModelCad,nOperation) })
			oExecView:SetCloseOnOK({|| .T. })
			oExecView:SetOperation(MODEL_OPERATION_UPDATE)
			oExecView:SetButtons(aButtons)
			oExecView:SetReduction(80)
			oExecView:OpenView(.F.)
			
		Else
			MsgStop(STR0013)  //"Registro não localizado!"
		EndIf
		
	EndIf
	
EndIf

oViewActive:Refresh()

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580DAtuGrd

Replica a operacao CRUD feita no DbTree para grid.

@sample	CRM580DAtuGrd(oMdlActive,oMdlAOMField,nOperation)

@param		ExpO1 - FwFormView do Agrupador de Registros
			ExpO2 - MPFormModel do Agrupador de Registros
			ExpO3 - MPFormModel do Cadastro do Nivel
			ExpN4 - Operacao CRUD

@return		ExpL - Verdadeiro / Falso

@author		Anderson Silva
@since		21/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM580DAtuGrd(oViewActive,oMdlActive,oModelCad,nOperation)

Local oMdlAOMField := oModelCad:GetModel("AOMMASTER")
Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local oStructAOM	:= oMdlAOMGrid:GetStruct()
Local aCampos		:= oStructAOM:GetFields()
Local oMdlAONGrid	:= oMdlActive:GetModel("AONDETAIL")
Local cCodNivel		:= ""
Local nY			:= 0
Local nX			:= 0
Local lAddFceLin	:= .T.
Local cCodIntPos	:= ""
Local nLinAtu		:= 0
Local cCodPaiPos	:= 0
Local cCodInt		:= ""
Local lRetorno 	:= .T.
Local cCodIntSup	:= ""
Local cCodNivSup	:= ""
Local nNewNvlId	:= 	0
Local aError		:= {}

If nOperation <> MODEL_OPERATION_DELETE
	
	If oMdlAOMField:VldData()
	
		nLinAtu := oMdlAOMGrid:GetLine()
			
		If oMdlAOMGrid:SeekLine({{"AOM_CODNIV",AllTrim(oTree:GetCargo())}})
			cCodIntPos := AllTrim(oMdlAOMGrid:GetValue("AOM_IDINT"))
			cCodPaiPos := AllTrim(oMdlAOMGrid:GetValue("AOM_CODNIV"))
		EndIf
		
		oMdlAOMGrid:GoLine(nLinAtu)
		
		If nOperation == MODEL_OPERATION_INSERT
			//Posiciona na ultima linha do grid.
			oMdlAOMGrid:GoLine(oMdlAOMGrid:Length(.T.))
			If oMdlAOMGrid:IsDeleted() .OR. !Empty(oMdlAOMGrid:GetValue("AOM_DESCRI"))
				oMdlAOMGrid:AddLine(lAddFceLin)
				//Atualiza a View para incrementar o campo AON_CODNIV
				oViewActive:Refresh()
			EndIf
		EndIf
		
		cCodNivel	:= oMdlAOMGrid:GetValue("AOM_CODNIV")
		
		For nX := 1 To Len(aCampos)
			If !(aCampos[nX][MODEL_FIELD_IDFIELD] $ "AOM_MARK|AOM_CODAGR|AOM_CODNIV|")
				If nOperation == MODEL_OPERATION_INSERT .AND. ( aCampos[nX][MODEL_FIELD_IDFIELD] == "AOM_NIVPAI")
					oMdlAOMGrid:SetValue(aCampos[nX][MODEL_FIELD_IDFIELD],Alltrim(oTree:GetCargo()))
				ElseIf aCampos[nX][MODEL_FIELD_IDFIELD] == "AOM_IDINT"
					oMdlAOMGrid:SetValue(aCampos[nX][MODEL_FIELD_IDFIELD],CRM580GrIdInt(cCodPaiPos,cCodIntPos,oMdlAOMGrid))
				Else
					oMdlAOMGrid:SetValue(aCampos[nX][MODEL_FIELD_IDFIELD],oMdlAOMField:GetValue(aCampos[nX][MODEL_FIELD_IDFIELD]))
				EndIf
			EndIf
		Next nX
		
		If nOperation == MODEL_OPERATION_INSERT
			oTree:AddItem(oMdlAOMGrid:GetValue("AOM_DESCRI"),cCodNivel,"LBNO","LBNO",,,2)
		ElseIf nOperation == MODEL_OPERATION_UPDATE
			oTree:ChangePrompt(oMdlAOMGrid:GetValue("AOM_DESCRI"),cCodNivel)
			If oMdlAOMGrid:GetValue("AOM_MSBLQL") == "1"
				oTree:ChangeBmp("LBNO","LBNO",,,cCodNivel)
			EndIf
		EndIf
		
	Else
		lRetorno := .F.
		aError := oModelCad:GetErrorMessage()
		Help("",1,"CRMA580VLD",,aError[6],1)
	EndIf
	
	oMdlAOMGrid:GoLine(nLinAtu)
	
ElseIf oMdlAOMGrid:SeekLine({{"AOM_CODNIV",AllTrim(oTree:GetCargo())}})
	
	cCodInt	:= AllTrim(oMdlAOMGrid:GetValue("AOM_IDINT"))
	nLinAtu:= oMdlAOMGrid:GetLine()
	
	//Procura os filhos do nó pai para deletar.
	For nY := 1 To oMdlAOMGrid:Length()
		oMdlAOMGrid:GoLine(nY)
		If SubStr(AllTrim(oMdlAOMGrid:GetValue("AOM_IDINT")),1,Len(cCodInt)) == cCodInt
			oMdlAOMGrid:DeleteLine()
			If oMdlActive:GetId() == "CRMA580B"
				// Deleta os registros filhos da AON
				For nX := 1 To oMdlAONGrid:Length()
					oMdlAONGrid:GoLine(nX)
					oMdlAONGrid:DeleteLine()
				Next
			EndIf
		EndIf
	Next nY
	
	//Deleta o registro pai
	oMdlAOMGrid:GoLine(nLinAtu)
	oMdlAOMGrid:DeleteLine()
	
	If oMdlActive:GetId() == "CRMA580B"
		// Deleta os registros filhos da AON
		For nX := 1 To oMdlAONGrid:Length()
			oMdlAONGrid:GoLine(nX)
			oMdlAONGrid:DeleteLine()
		Next
	EndIf
	
	//Recria o Identificador inteligente do no excluido.
	cCodIntSup := AllTrim(SubStr(cCodInt,1,Len(cCodInt)-NTAM_COD_INT))
	If oMdlAOMGrid:SeekLine({{"AOM_IDINT",cCodIntSup}})
		cCodNivSup := oMdlAOMGrid:GetValue("AOM_CODNIV")
		For nY := 1 To oMdlAOMGrid:Length()
			oMdlAOMGrid:GoLine(nY)
			If !oMdlAOMGrid:IsDeleted() .AND. oMdlAOMGrid:GetValue("AOM_NIVPAI") == cCodNivSup
				nNewNvlId++
				oMdlAOMGrid:SetValue("AOM_IDINT",cCodIntSup+StrZero(nNewNvlId,NTAM_COD_INT))
			EndIf
		Next nY
	EndIf
	
	oTree:DelItem()
	
EndIf

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580GrIdInt

Gera o codigo inteligente do nivel

@sample	CRM580GrIdInt(cCodPaiPos,cCodIntPos,oMdlAOMGrid)

@param		ExpC1 - Nível Pai posicionado
			ExpC2 - Codigo Inteligente posicionado
			ExpO3 - ModelGrid da Tabela AOM

@return		ExpC - Codigo Inteligente

@author		Anderson Silva
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM580GrIdInt(cCodPaiPos,cCodIntPos,oMdlAOMGrid)
Local cCodInt		:= ""
Local nLenNo		:= 0

	If ( oTree:GetCargo() == CRMA580Root() )
	nLenNo	:= CRM580DLNiv(oMdlAOMGrid, CRMA580Root() )
	cCodInt	:= StrZero(nLenNo,NTAM_COD_INT)
Else
	nLenNo 	:= CRM580DLNiv(oMdlAOMGrid,cCodPaiPos)
		cCodInt	:= AllTrim( cCodIntPos + StrZero( nLenNo, 2) )
EndIf
Return(cCodInt)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580DLNiv

Retorna quantos nó um nível pai possui.

@sample		CRM580DLNiv(oMdlAOMGrid,cCodPai)

@param		ExpO1 - ModelGrid da Tabela AOM
			ExpC2 - Nível Pai posicionado

@return		ExpN - Retorna quantos níveis o nó pai possui.

@author		Anderson Silva
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM580DLNiv(oMdlAOMGrid,cCodPai)
Local nLenNo	:= 0
Local nX		:= 0
Local nLinAtu	:= oMdlAOMGrid:GetLine()

For nX := 1 To oMdlAOMGrid:Length()
	oMdlAOMGrid:GoLine(nX)
		
	If !oMdlAOMGrid:IsDeleted() .AND. oMdlAOMGrid:GetValue("AOM_NIVPAI") == cCodPai
		nLenNo++
	EndIf
Next nX

oMdlAOMGrid:GoLine(nLinAtu)
Return(nLenNo)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580TChange

Bloco de Change do componente DbTree.

@sample	CRM580TChange(oMdlActive,oViewActive)

@param		ExpO1 - MPFormModel do Agrupador de Registros

@return		Nenhum

@author		Anderson Silva
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM580TChange(oMdlActive)

Local oMdlAOMGrid		:= oMdlActive:GetModel("AOMDETAIL")
Local cIdTree			:= AllTrim(oTree:GetCargo())

If cIdTree <> CRMA580Root() .AND. oMdlAOMGrid:SeekLine({{"AOM_CODNIV",cIdTree}})

	//Limpa os filtros para carregar os filtros do nivel marcado.
	If oMdlActive:GetID() <> "CRMA580F"
	CRMA580AFClr(oMdlActive)
	//----------------------------------
	// Tratamento para agrupadro lógico
	//----------------------------------
	Else
		CRMA580FFClr(oMdlActive)
	EndIf

	If oMdlAOMGrid:GetValue("AOM_MARK")
		If oMdlActive:GetID() <> "CRMA580F"
		CRMA580ALFil(oTree,oMdlActive)
		//--------------------------------------------
		// Tratamento para agrupador lógico
		//--------------------------------------------
		Else
			CRMA580FNFil(oTree,oMdlActive)
		EndIf
	EndIf
ElseIf oTree:Total() == 1 .And. cIdTree == CRMA580Root()
	If oMdlActive:GetID() <> "CRMA580F"
	CRMA580AFClr(oMdlActive)
	//----------------------------------
	// Tratamento para agrupadro lógico
	//----------------------------------
	Else
		CRMA580FFClr(oMdlActive)
	EndIf
EndIf

oTree:SetFocus()

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580DTClick

Funcao que marca e desmarca o DbTree

@sample	CRMA580DTClick(oViewActive,oMdlActive)

@param		ExpO1 - FwFormView do Agrupador de Registros
			ExpO2 - MPFormModel do Agrupador de Registros

@return		Nenhum

@author		Anderson Silva
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580DTClick(oViewActive,oMdlActive)

Local oMdlAOMGrid	:= oMdlActive:GetModel("AOMDETAIL")
Local cIdTree		:= AllTrim(oTree:GetCargo())
Local cCodIntPos	:= ""
Local lMarkAll 	:= CRMA580EMrkAll()
Local nLinAtu		:= 0

If cIdTree <> CRMA580Root() .AND. oMdlAOMGrid:SeekLine({{"AOM_CODNIV",cIdTree}})
	
	If oMdlAOMGrid:GetValue("AOM_MSBLQL") == "2"
		
		nLinAtu	:= oMdlAOMGrid:GetLine()
		
		cCodIntPos	:= AllTrim(oMdlAOMGrid:GetValue("AOM_IDINT"))
		
		If !lMarkAll
	
			CRM580ClrAll(oMdlAOMGrid)
			
			If oMdlAOMGrid:GetValue("AOM_MARK")
				oTree:ChangeBmp("LBNO","LBNO",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
				oMdlAOMGrid:SetValue("AOM_MARK",.F.)
				CRM580DClrChildren(oMdlAOMGrid,cCodIntPos,(nLinAtu+1))
			Else
				oTree:ChangeBmp("LBOK","LBOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
				oMdlAOMGrid:SetValue("AOM_MARK",.T.)
				
				If oMdlActive:GetID() <> "CRMA580F"
				CRMA580ALFil(oTree,oMdlActive)
				//--------------------------------------------
				// Tratamento para agrupador lógico
				//--------------------------------------------
				Else
					CRMA580FNFil(oTree,oMdlActive)
				EndIf
				
				If Len(cCodIntPos) > NTAM_COD_INT
					CRM580DMrkParents(oMdlAOMGrid,cCodIntPos)
				EndIf
				
			EndIf
			
		Else
			
			If oMdlAOMGrid:GetValue("AOM_MARK")
				oTree:ChangeBmp("LBNO","LBNO",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
				oMdlAOMGrid:SetValue("AOM_MARK",.F.)
				CRM580DClrChildren(oMdlAOMGrid,cCodIntPos,(nLinAtu+1))
			Else
				oTree:ChangeBmp("LBOK","LBOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
				oMdlAOMGrid:SetValue("AOM_MARK",.T.)
				If Len(cCodIntPos) > NTAM_COD_INT
					CRM580DMrkParents(oMdlAOMGrid,cCodIntPos)
				EndIf
			EndIf
			
		EndIf
		
		oMdlAOMGrid:GoLine(nLinAtu)
		
	Else
		MsgAlert(STR0015) //"Registro Bloqueado!"
	EndIf
	
EndIf

oViewActive:Refresh()

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580ClrAll
Desmarca todos os subniveis marcados.

@sample		CRM580ClrAll(oMdlAOMGrid)

@param		ExpO1 - ModelGrid Nível do Agrupador

@return		Nenhum

@author		Anderson Silva
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM580ClrAll(oMdlAOMGrid)

Local nLinAtu := oMdlAOMGrid:GetLine()
Local nX	  := 0

For nX := 1 To oMdlAOMGrid:Length()
	oMdlAOMGrid:GoLine(nX)
	If oMdlAOMGrid:GetValue("AOM_MARK")
		oTree:ChangeBmp("LBNO","LBNO",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
		oMdlAOMGrid:SetValue("AOM_MARK",.F.)
	EndIf
Next nX

oMdlAOMGrid:GoLine(nLinAtu)

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580DClrChildren

Desmarca todos os filhos

@sample	CRM580DClrChildren(oMdlAOMGrid,cCodIntPos,nLinStart)

@param		ExpO1 - ModelGrid Nível do Agrupador
			ExpC2 - Codigo Inteligente posicionado
			ExpN3 - Linha do grid que será iniciada no For.

@return		Nenhum

@author		Anderson Silva
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM580DClrChildren(oMdlAOMGrid,cCodIntPos,nLinStart)

Local nX 		:= 0
Local cCodInt	:= ""
Local nLinAtu	:= oMdlAOMGrid:GetLine()

For nX := nLinStart To oMdlAOMGrid:Length()
	oMdlAOMGrid:GoLine(nX)
	cCodInt := AllTrim(oMdlAOMGrid:GetValue("AOM_IDINT"))
	If cCodIntPos == SubStr(cCodInt,1,Len(cCodIntPos))
		oTree:ChangeBmp("LBNO","LBNO",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
		oMdlAOMGrid:SetValue("AOM_MARK",.F.)
	EndIf
Next nX

oMdlAOMGrid:GoLine(nLinAtu)

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580DMrkParents

Marca os pais do nível selecionado.

@sample	CRM580DMrkParents(oMdlAOMGrid,cCodIntPos)

@param		ExpO1 - ModelGrid Nível do Agrupador
			ExpC2 - Codigo inteligente posicionado

@return		Nenhum

@author		Anderson Silva
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRM580DMrkParents(oMdlAOMGrid,cCodIntPos)

Local nX 			:= 0
Local nLenLinGrid	:= oMdlAOMGrid:Length()
Local cCodInt		:= ""
Local nLinAtu		:= oMdlAOMGrid:GetLine()

For nX := nLenLinGrid To 1  Step -1
	oMdlAOMGrid:GoLine(nX)
	cCodInt := AllTrim(oMdlAOMGrid:GetValue("AOM_IDINT"))
	If SubStr(cCodInt,1,NTAM_COD_INT) == SubStr(cCodIntPos,1,NTAM_COD_INT) .AND. cCodInt $ cCodIntPos
		oTree:ChangeBmp("LBOK","LBOK",,,oMdlAOMGrid:GetValue("AOM_CODNIV"))
		oMdlAOMGrid:SetValue("AOM_MARK",.T.)
	EndIf
Next nX

oMdlAOMGrid:GoLine(nLinAtu)

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580DLdTree
Carrega o componente DbTree com os Níveis do Agrupador.

@sample		CRMA580DLdTree(oMdlActive)
@param		ExpO1 - MPFormModel do agrupador de registros
@return		Nenhum

@author		Anderson Silva
@since		31/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580DLdTree( oModelActive )
	Local oAOMGrid		:= Nil 
	Local oAOLGrid		:= Nil
	Local oAOLField		:= Nil
	Local aFather		:= {}
	Local aMark			:= {}
	Local cCargo		:= ""
	Local cFather		:= ""
	Local nLevel		:= 0
	Local aLevelFil		:= "" 
	
	Default oModelActive	:= FWModelActive()

	//-------------------------------------------------------------------
	// Recupera o modelo de dados.    
	//-------------------------------------------------------------------
	oAOMGrid 	:= oModelActive:GetModel("AOMDETAIL")

	//-------------------------------------------------------------------
	// Identifica a origem da requisição.    
	//-------------------------------------------------------------------
	If ( IsInCallStack("CRMA580E") )
		oAOLGrid	:= oModelActive:GetModel("AOLDETAIL")
		
		oTree:Reset()
		oTree:AddItem( oAOLGrid:GetValue("AOL_RESUMO"), CRMA580Root(), "FOLDER12" ,"FOLDER13",,, 1 )
	EndIf

	//-------------------------------------------------------------------
	// Define o tamanho da régua de processamento.    
	//-------------------------------------------------------------------
	ProcRegua( oAOMGrid:Length() )
	
	//-------------------------------------------------------------------
	// Verifica se existe níveis a serem filtrados
	//-------------------------------------------------------------------	
	aLevelFil := CRMA580EGFil()	
	
	//-------------------------------------------------------------------
	// Percorre todos os níveis do agrupador.    
	//-------------------------------------------------------------------
	For nLevel := 1 To oAOMGrid:Length()
		oAOMGrid:GoLine( nLevel )
	
		//-------------------------------------------------------------------
		// Incrementa a régua de processamento.    
		//-------------------------------------------------------------------
		IncProc( oAOMGrid:GetValue("AOM_CODNIV") + " - " + oAOMGrid:GetValue("AOM_DESCRI") )
	
		//-------------------------------------------------------------------
		// Define a imagem de acordo com o status do nó.    
		//-------------------------------------------------------------------	
		If ( oAOMGrid:GetValue("AOM_MARK") )
			aAdd( aMark, oAOMGrid:GetValue("AOM_CODNIV") )
			cImage 	:= "LBOK"
		Else
			cImage 	:= "LBNO"
		EndIf
 	
		//-------------------------------------------------------------------
		// Localiza o nó pai.    
		//-------------------------------------------------------------------			
		If ! ( cFather == oAOMGrid:GetValue("AOM_NIVPAI") )	
			aAdd( aFather, oAOMGrid:GetValue("AOM_CODNIV") )
			cFather := oAOMGrid:GetValue("AOM_NIVPAI")
			oTree:TreeSeek( cFather )
		EndIf 

		//-------------------------------------------------------------------
		// Adiciona o nó filho.    
		//-------------------------------------------------------------------		
		If ( Empty(aLevelFil) .Or. aScan(aLevelFil,{|x| x == oAOMGrid:GetValue("AOM_NIVPAI")}) > 0 )	
		oTree:AddItem( oAOMGrid:GetValue("AOM_DESCRI"), oAOMGrid:GetValue("AOM_CODNIV"), cImage, cImage,,,2 )
		Endif
	Next nLevel
	
	//-------------------------------------------------------------------
	// Função que limpar array de filtros     
	//-------------------------------------------------------------------
	CRMA580EClF()
	
	//-------------------------------------------------------------------
	// Fecha os nós da árvore.    
	//-------------------------------------------------------------------
	aSort( aFather,,,{|x,y| x > y } )
	
	For nLevel := 1 To Len( aFather )
		oTree:TreeSeek( aFather[nLevel] )
		oTree:PTCollapse()
	Next nLevel

	//-------------------------------------------------------------------
	// Seleciona os nós marcados.    
	//-------------------------------------------------------------------	
	For nLevel := 1 To Len( aMark )
		oTree:TreeSeek( aMark[nLevel] )
	Next nLevel	
Return 

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580DGTree

Função que retorna o objeto Tree como parâmetro.
  
@sample	CRMA580DGTree()

@param		Nenhum

@return	ExpO - Objeto DbTree

@author	Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580DGTree()
Return(oTree)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580DSTree

Função que atribui ao objeto DbTree as alterações efetuadas em outras rotinas.

@sample	CRMA580DSTree(oTree)

@param		Nenhum

@return	ExpO - Objeto DbTree

@Obs 		Toda vez que o objeto for modificado no final da rotina dever ser feito a chamada dessa função

@author	Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580DSTree(oObj)

Local lRetorno := .T.

Default oObj := Nil

If ValType(oObj) == "O"
	oTree := oObj
Else
	lRetorno := .F.
EndIf

Return(lRetorno)
