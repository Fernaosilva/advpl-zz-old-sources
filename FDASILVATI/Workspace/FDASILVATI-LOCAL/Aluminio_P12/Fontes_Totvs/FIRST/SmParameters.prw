#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQRY.CH"

Static aMVInfo
//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Modelo de dados do usuário
@author Eduardo Riera
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------
Function Smparameters()
Local uRet := FWExecView("Parâmetros", "SMPARAMETERS", MODEL_OPERATION_UPDATE)

FWFreeObj(aMVInfo)
aMVInfo := nil

Return uRet

Static Function ModelDef()
Local oStruct1
Local oStruct2
Local oModel
Local oDataUser
Local aUnique
Local nI
Local nJ
Local nLen
Local nLen2
Local cMV
Local aV
Local oM
Default aMVInfo := SmVldMVPar()

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPUserFormModel():New("MVPARAMETERS",/*Pre-Validacao*/,/*Pos-Validacao*/,{|o| SmSave(o) }/*Commit*/,/*Cancel*/)

oStruct1 := FWFormModelStruct():New()
oStruct1:AddTable("MVPARAMS1",{}, "Parâmetros 1")
addMField(oStruct1, aMVInfo[1])

oStruct1:Activate()
oModel:AddFields("MVPARAMS1" , Nil         ,oStruct1 ,/*Pre-Validacao*/,/*Pos-Validacao*/,{|| {}}/*Carga*/)

nLen := Len(aMVInfo[2]:aKeys)
For nI := 1 To nLen
	cMV := aMVInfo[2]:aKeys[nI]
	oStruct2 := FWFormModelStruct():New()
	oStruct2:AddTable(cMV,{}, cMV)
	addMField(oStruct2, aMVInfo[2]:aValues[nI])
	aUnique := aMVInfo[2]:aValues[nI][#"UNIQUE"]
	If Empty(aUnique) //Se não houver outra definição de unique, tomar a primeira coluna como única
		aUnique := oStruct2:GetFields()
		aUnique := { aUnique[1, 3] }
	EndIf
	oStruct2:Activate()
	oModel:AddGrid  (cMV, "MVPARAMS1" , oStruct2,/*bLinePre*/     ,/*bLinePost*/    ,/*bPre*/,/*bPost*/,{|| {}}/*bLoad*/)
	oM := oModel:GetModel(cMV)
	oM:SetUniqueLine(aUnique)
	If !Empty(aMVInfo[2]:aValues[nI][#"NOINSERT"])
		oM:SetNoInsertLine(.T.) //Bloqueia a inserção de linha
	EndIf
	If !Empty(aMVInfo[2]:aValues[nI][#"NODELETE"])
		oM:SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
	EndIf
Next

//oStruct2 := FWFormModelStruct():New()
//oStruct2:AddTable("MV_NUMNF",{},"Notas")
//oStruct2:AddField("Série","Série", "SERIE"  , "C"  , 3, 0 , {|| .T. }, , /*aValues*/ ,.F./*lObrigat*/, /*bInit*/,.T./*lKey*/, /*lNoUpd*/,   /*lVirtual*/)
//oStruct2:AddField("Número da nota","Número da nota", "NUMERO", "C" , 9, 0 , {|| .T. } , /*bWhen*/, /*aValues*/ ,.F./*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/)
//oStruct2:Activate()
	
//oModel:AddGrid  ("MV_NUMNF"  , "MVPARAMS1" ,oStruct2 ,/*bLinePre*/     ,/*bLinePost*/    ,/*bPre*/,/*bPost*/,{|| {}}/*bLoad*/)


oModel:SetPrimaryKey({})

oModel:SetActivate({|o| SmActivate(o)})
oModel:Cargo := {0,"",.F.}
Return(oModel)

Static Function addMField(oStruct, aInfo)
Local nLen := Len(aInfo:aKeys)
Local cTipo
Local nTamanho
Local cMV
Local aV
Local nI

For nI := 1 To nLen
	aV := aInfo:aValues[nI]
	If ValType(aV) == "O"
		cMV := aInfo:aKeys[nI]
		cTipo := aV[#"TYPE"]
		Default cTipo := "C"
		nTamanho := aV[#"SIZE"]
		Default nTamanho := 1
		nDecimais := aV[#"DECIMALS"]
		Default nDecimais := 0
		oStruct:addField(cMV, "", cMV, cTipo, nTamanho, nDecimais, aV[#"VALID"], aV[#"WHEN"], aV[#"VALUES"], aV[#"REQUIRED"], aV[#"INIT"], /*lKey*/, /*lNoUpd*/, /*lVirtual*/)
	EndIf
Next

Function SmMVTooltip(cMV)

Return Alltrim(Posicione("SX6", 1, Padr(cMV, Len(SX6->X6_VAR)), "X6_DESCRIC"))

Static Function addVField(oStruct, aInfo, oStrMdl, cTooltip)
Local nMaxLenCombo
Local nLen := Len(aInfo:aKeys)
Local aComboValues
Local lChange
Local cTitle
Local cTipo
Local cMV
Local aV
Local nI
Local cCont
Local cTP

cCont := "00"
For nI := 1 To nLen
	aV := aInfo:aValues[nI]
	If ValType(aV) == "O"
		cCont := Soma1(cCont)
		cMV := aInfo:aKeys[nI]
		cTipo := aV[#"TYPE"]
		Default cTipo := "C"
		cTitle := aV[#"TITLE"]
		Default cTitle := cMV
		aComboValues := aV[#"COMBOVALUES"]
		If ValType(aComboValues) == "A"
			nMaxLenCombo := 0
			AEVal(aComboValues, {|cLine| nMaxLenCombo := MAX(Len(cLine), nMaxLenCombo)})
		EndIf
		cTP := aV[#"TOOLTIP"]
		If Empty(cTP)
			Default cTooltip := SmMVTooltip(cMV)
		Else
			cTooltip := cTP
		EndIf
		lChange := aV[#"CANCHANGE"]
		Default lChange := .T.
		oStruct:AddField(cMV, cCont, cTitle, cTooltip, aV[#"HELP"], "C", aV[#"PICTURE"], aV[#"PICTVAR"], aV[#"LOOKUP"], lChange, aV[#"FOLDER"], aV[#"GROUP"], aV[#"COMBOVALUES"], aV[#"INIBROW"])
	EndIf
Next

Return

Static Function ViewDef()
Local oModel     := FWLoadModel("SMPARAMETERS")
Local oStrMdl1   := oModel:GetModel("MVPARAMS1"):GetStruct()
Local nGrid      := 4
Local cGrid      := "GRIDS1"
Local oStrMdl2
Local oView  
Local oStruct1
Local oStruct2
Local nI
Local nLen
Local nLen2
Local cMV
Local aV
Local cAux
Default aMVInfo := SmVldMVPar()

//-----------------------------------------
//Monta a visualização do formulário
//-----------------------------------------
oView := FWFormView():New()
oView:SetModel(oModel)   
oView:EnableControlBar(.T.)


//-----------------------------------------
//Monta a estrutura de campos do formulário
//-----------------------------------------
oStruct1 := FWFormViewStruct():New()
addVField(oStruct1, aMVInfo[1], oStrMdl1)
oStruct1:Activate()
oView:AddField( "MVPARAMS1" ,oStruct1 )

nLen := Len(aMVInfo[2]:aKeys)
For nI := 1 To nLen
	cMV := aMVInfo[2]:aKeys[nI]
	oStrMdl1 := oModel:GetModel(cMV):GetStruct()
	oStruct2 := FWFormViewStruct():New()
	addVField(oStruct2, aMVInfo[2]:aValues[nI], SmMVTooltip(cMV))
	oStruct2:Activate()
	oView:AddGrid(cMV, oStruct2, oStrMdl2)
	cAux := aMVInfo[2]:aValues[nI][#"TITLE"]
	Default cAux := cMV
	oView:EnableTitleView(cMV, cAux)
Next

//oStruct2 := FWFormViewStruct():New()
//addVField(oStruct2, "SERIE", oStrMdl2, "01", /*aHelp*/ , /*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*cIniBrow*/)
//addVField(oStruct2, "NUMERO", oStrMdl2, "02", /*aHelp*/ , /*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*cIniBrow*/)
//oStruct2:Activate()
//oView:AddGrid( "MV_NUMNF"   ,oStruct2 )

oView:CreateHorizontalBox( "MVPARAMS1", 50)
oView:CreateHorizontalBox( "GRIDS1", 	25)
oView:CreateHorizontalBox( "GRIDS2", 	25)
oView:SetOwnerView("MVPARAMS1", "MVPARAMS1")
For nI := 1 To nLen
	If nGrid == 0
		If cGrid == "GRIDS1"
			cGrid := "GRIDS2"
			nGrid := 4
		Else
			Exit
		EndIf
	EndIf
	cMV := aMVInfo[2]:aKeys[nI]
	oView:CreateVerticalBox( cMV, 	25, cGrid)
	oView:SetOwnerView(cMV, cMV)
	nGrid--
Next

FWModelActive(oModel,.T.)

FWViewActive(oView)
oView:SetCloseOnOk({|| .T.})

Return(oView)

// ------------------------------------------------------
// Funções de Manutenção no cadastro de usuários
// ------------------------------------------------------
Static Function SmActivate(oModel)
Local aModels := oModel:GetModelStruct()

recursi(aModels, {|cId, oMd| IIF(cId == "FIELD", ActField(oMd), IIF(cId == "GRID", ActGrid(oMd), .F.))})

Return oModel

Static Function recursi(aModels, bExec)
Local nI      := 0
Local nLen    := Len(aModels)

For nI := 1 To nLen
	Eval(bExec, aModels[nI, 1], aModels[nI, 3])
	recursi(aModels[nI, 4], bExec)
Next
	
Return

Static Function ActField(oModel)
Local aData := oModel:GetData()
Local nLen := Len(aData)
Local nI

For nI := 1 To nLen
	oModel:LoadValue(aData[nI, 1], SmGetMV(aData[nI, 1]))
Next

Return

Static Function ActGrid(oModel)
Local cMV     := oModel:GetID()
Local cInfo   := SmGetMV(cMV) //O id da grid representa o campo que ela irá quebrar
Local aData   := oModel:aHeader
Local aValues := Str2Grid(cMV, cInfo)
Local nLen    := Len(aValues)
Local nFields := Len(aData)
Local nI
Local nF

For nI := 1 To nLen
	If nI > 1
		oModel:AddLine(.T.)
	EndIf
	For nF := 1 To nFields
		oModel:LoadValue(aData[nF, 2], aValues[nI, nF])
	Next
Next

Return

//--------------------------------------------------------------

Static Function SmSave(oModel)
Local aModels := oModel:GetModelStruct()
Local nOper   := oModel:GetOperation()
Local nLen    := Len(aModels)
Local lRet    := .T.
Local nI


If nOper == MODEL_OPERATION_DELETE .Or. nOper  == MODEL_OPERATION_INSERT
	Return .F.
ElseIf nOper  == MODEL_OPERATION_UPDATE
	recursi(aModels, {|cId, oMd| IIF(cId == "FIELD", UpdField(oMd), IIF(cId == "GRID", UpdGrid(oMd), .F.))})
EndIf

Return lRet

Static Function UpdField(oModel)
Local aData := oModel:GetData()
Local nLen := Len(aData)
Local nI

For nI := 1 To nLen
	PutMV(aData[nI, 1], oModel:GetValue(aData[nI, 1]))
Next

Return

Static Function UpdGrid(oModel)
Local cMV     := oModel:GetID()
Local cInfo   := SmGetMV(cMV) //O id da grid representa o campo que ela irá quebrar
Local aData   := oModel:aHeader
Local nLen    := oModel:GetQTDLine()
Local nFields := Len(aData)
Local aValues := {}
Local cValue
Local aLine
Local nI
Local nF

For nI := 1 To nLen
	If !oModel:IsDeleted(nI)
		aLine := {}
		For nF := 1 To nFields
			aAdd(aLine, oModel:GetValue(aData[nF, 2], nI))
		Next
		aAdd(aValues, aLine)
	EndIf
Next
cValue := Grid2Str(cMV, aValues)

If cValue != nil
	PutMV(cMV, cValue)
EndIf

Return

Static Function Str2Grid(cMV, cInfo)
Local aRet
Default aMVInfo := SmVldMVPar()

aRet := aMVInfo[2][#cMV, "LOAD"]
If Empty(aRet)
	aRet := {}
Else
	aRet := Eval(aRet, cInfo)
Endif

Return aRet

Static Function Grid2Str(cMV, aInfo)
Local cRet
Default aMVInfo := SmVldMVPar()

cRet := aMVInfo[2][#cMV, "COMMIT"]
If !Empty(cRet)
	cRet := Eval(cRet, aInfo)
Endif

Return cRet