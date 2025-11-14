#Include 'Protheus.ch'
#Include 'SMFORMAPAG.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQRY.CH"

#DEFINE MVCMODEL "SMFISTRIB"

Static aStru   := SmVldMVPar()
Static aParams := {"MV_SIMPLES", "MV_INCECUL", "MV_REGIESP", "MV_ALICMSN", "MV_ALIQISS", "MV_ALIQIRR", "MV_ALIQINS", "MV_ALIQCSL", "MV_MENPADE", "MV_TXPIS", "MV_TXCOFIN", "MV_REGESIM", "MV_NFESERV", "MV_LAYNFSE", "MV_NFSEMOD"}
Static cParams := "(" + Join(aparams, ",", {|c| Any2DbStr(c)}) + ")"

/*/{Protheus.doc} SMFISTRIB
Rotina de parâmetros tributários

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SMFISTRIB()

Return FWExecView(SmOpcDesc(MODEL_OPERATION_UPDATE), MVCMODEL, MODEL_OPERATION_UPDATE)

Static Function modeldef()
Local oModel := MPFormModel():New(MVCMODEL, /* pre */, { |o| posvalid(o) }, { |o| commit(o) }, /* cancel */)
Local oStruMV := StruMV(1)

// Adiciona ao modelo uma estrutura de formulário de edição por campo
// Campos do cabeçalho do pedido de venda
oModel:AddFields( "MVMASTER", /*cOwner*/, oStruMV, /*bLinePre*/,  /*bPosValidacao*/, {|| CargaMV(oStruMV) } )
oModel:GetModel("MVMASTER"):SetPrimaryKey({})
oModel:GetModel("MVMASTER"):SetDescription("Parâmetros tributários")

oModel:SetDescription("Parâmetros tributários")

Return oModel

Static Function ViewDef()
Local oView := FWFormView():New()
Local oModel := FWLoadModel(MVCMODEL)
Local oStruMV := StruMV(2)

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

oView:AddField(  "VIEW_MV", oStruMV, "MVMASTER")

Return oView

Static Function posvalid(oModel)
Local lRet := .T.
//TODO: Fazer as pós validações aqui

Return lRet

Static Function commit(oModel)
Local lRet := .T.
Local nLen := Len(aParams)
Local oFW  := oModel:GetModel("MVMASTER")
Local nI

For nI := 1 To nLen
	PutMV(aParams[nI], oFW:GetValueByPos(nI))
Next

Return lRet

Static Function CargaMV(oStru)
#IFDEF TOP
Local aCampos := oStru:GetFields()
Local cSQL := "SELECT X6_VAR, X6_CONTEUD FROM SX6"
Local nLen := Len(aParams)	
Local aRet := array(nLen)
Local lCargou := .F.
Local cFieldName
Local cType
Local nI
Local cAux := ""

cSQL += 	" WHERE " + SmSubRegFil("SX6", cFilAnt)
cSQL +=			" and X6_VAR IN " + cParams

SMSQLExec(cSQL)
While !Eof()
	cFieldname := Alltrim(X6_VAR)
	nI := oStru:GetFieldPos(cFieldname)
	If nI > 0
		//TODO - Converter para o tipo esperado de acordo com o que está em aStru
		cType := aStru[1]:Get(cFieldname):Get("TYPE")
		If cType == "L"
			cAux := Upper(Alltrim(X6_CONTEUD))
			aRet[nI] := (cAux == ".T." .Or. cAux == "T" .Or. cAux == "S" .Or. cAux == "1")
		ElseIf cType == "N"
			aRet[nI] := Val(X6_CONTEUD)
		Else
			aRet[nI] := PADR(X6_CONTEUD, oStru:aFields[nI, 5])
		EndIf
	EndIf
	dbSkip()
EndDo
dbCloseArea()

For nI := 1 to nLen
	If aRet[nI] == nil
		If !lCargou
			CreateSX6()
			lCargou := .T.
		EndIf
		aRet[nI] := FWMVCCpoInit(aCampos[nI])
	EndIf
Next
#ELSE
Local nLen := Len(aParams)
Local aRet := {}
Local nI
Local cType

For nI := 1 to nLen
	cType := aStru[1]:Get(aParams[nI]):Get("TYPE")
	If cType == "C"
		aAdd(aRet, Padr(GetMV(aParams[nI]), oStru:aFields[nI, 5]))
	Else
		aAdd(aRet, GetMV(aParams[nI]))
	EndIf
Next
#ENDIF
Return aRet

Static Function StruMV(nTipo)
Local bValid := { || .T. }
Local oStruct
Local nLen    := Len(aParams)
Local aPar
Local cOrder  := "01"
Local nI

If nTipo == 1 //Model
	oStruct := FWFormModelStruct():New()
	For nI := 1 To nLen
		aPar := aStru[1]:Get(aParams[nI])
	
		If Empty(aPar)
			SMTHROW TYPE "SERVERERROR" ERROR "Parâmetro " + aParams[nI] + " não está definido em SmVldMVpar"
		EndIf
	
		oStruct:AddField( ;
			aPar[#"TITLE"]        , ;              // [01] Titulo do campo
			NVL(aPar[#"TOOLTIP"],aPar[#"TITLE"]),; // [02] ToolTip do campo
			aParams[nI]           , ;              // [03] Id do Field
			aPar[#"TYPE"]         , ;              // [04] Tipo do campo
			aPar[#"SIZE"]         , ;              // [05] Tamanho do campo
			NVL(aPar[#"DECIMALS"], 0), ;           // [06] Decimal do campo
			GetVld(aParams[nI], bValid), ;         // [07] Code-block de validação do campo
			Nil                   , ;              // [08] Code-block de validação When do campo
			Nil                   , ;              // [09] Lista de valores permitido do campo
			.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
			Nil                   , ;              // [11] Code-block de inicializacao do campo
			Nil                   , ;              // [12] Indica se trata-se de um campo chave
			.F.                   , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
			.T.)          		                   // [14] Indica se o campo é virtual
	Next
ElseIf nTipo == 2 //View
	oStruct   := FWFormViewStruct():New()
	cOrder    := "00"
	For nI := 1 To nLen
		cOrder := Soma1(cOrder)
		aPar := aStru[1]:Get(aParams[nI])
	
		If Empty(aPar)
			SMTHROW TYPE "SERVERERROR" ERROR "Parâmetro " + aParams[nI] + " não está definido em SmVldMVpar"
		EndIf
	
		//TODO Montar a estrutura da VIEW conforme exemplo do SM4M010

		oStruct:AddField( ;
			aParams[nI]            		, ;              // [01] Campo
			cOrder                 		, ;              // [02] Ordem
			NVL(aPar[#"TITLE"], "")		, ;              // [03] Titulo
			NVL(aPar[#"TOOLTIP"], aPar[#"TITLE"])	,; 	   // [04] Descricao
			NVL(aPar[#"HELP"], {}) 		, ;              // [05] Help
			IIF(Empty(aPar[#"COMBOVALUES"]),"GET" , "COMBO"), ; // [06] Tipo do campo   COMBO, Get ou CHECK
			GetPict(aPar)              	, ;              // [07] Picture
			                       		, ;              // [08] PictVar
			NVL(aPar[#"LOOKUP"], "") 	, ;              // [09] F3
			NVL(aPar[#"CANCHANGE"], .T.), ;           // [10] Editavel
			                       		, ;              // [11] Folder
			                       		, ;              // [12] Group
			aPar[#"COMBOVALUES"]			, ;   				// [13] Lista Combo
			                       		, ;              // [14] Tam Max Combo
			                       		, ;              // [15] Inic. Browse
			.T.)                         		          // [16] Virtual
	Next
EndIf
Return oStruct

Static Function GetPict(aPar)
Local cPict := NVL(aPar[#"PICTURE"], "")

If Empty(cPict) .And. aPar[#'TYPE'] == 'N'
	cPict := Replicate("9", aPar[#'SIZE'] - aPar[#'DECIMALS'] - 1) + "." + Replicate("9", aPar[#'DECIMALS'])
EndIf

Return cPict

Static Function GetVld(cCampo, bVldDefault)
//TODO - Colocar aqui um case para retornar blocos de validação do campo. No sm4m010 tem exemplo de como montar estes blocos

Return bVldDefault