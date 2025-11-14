#Include 'Protheus.ch'
#Include 'SmCheques.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.CH"

#DEFINE MVCMODEL "SMCHEQUES"
#DEFINE ENTITY "Z28"

/*/{Protheus.doc} SmCheques
Controle de cheques

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function SmCheques()

PRIVATE cPOrigem := "SMCHEQUE"
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
CarTpTit()

SMPergunte("CHEQUE")

bCodeF12 := SetKey( VK_F12 )
SetKey( VK_F12, { || Pergunte("CHEQUE",.T.) } )
SmMVCBrw(ENTITY, STR0001, menudef(), SmLegChequ('Z28')) //"Cheques"
SetKey( VK_F12, bCodeF12 )

Return

/*/{Protheus.doc} ViewDef
ViewDef da rotina de controle de cheques

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/

Static Function ViewDef()
Local oView := SmViewDef(ENTITY, FWLoadModel(MVCMODEL))
Local oStruZ29 := FWFormStruct(2, "Z29")

oView:AddGrid(  "VIEW_Z29", oStruZ29, "Z29DETAIL" )

oView:CreateHorizontalBox( "SUPERIOR", 	40 ) // Box superior
oView:CreateHorizontalBox( "ITENS", 60 ) // Box Itens
oView:AddIncrementField("VIEW_Z29", "Z29_ID")

oView:SetOwnerView( "VIEW_Z28"	    , "SUPERIOR"  )  // Cabeçalho
oView:SetOwnerView( "VIEW_Z29"	    , "ITENS" )  // Itens

oView:AddUserButton(STR0002, "",	{ |oView| SmChqConta(oView, "SE1")},,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE} )//"Contas a receber"
oView:AddUserButton(STR0003, "",	{ |oView| SmChqConta(oView, "SE2")},,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE} )//"Contas a pagar"
oView:AddUserButton(STR0004, "",	{ |oView| SmChqDel29(oView)},,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE} )//"Desfazer movimentação"

Return oView

/*/{Protheus.doc} ModelDef
ModelDef da rotina de controle de cheques

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function ModelDef()
Local oModel := SmModelDef(ENTITY, MVCMODEL, /*{|o| prevalid(o)}*/, {|o| posvalid(o)}, {|o| commit(o)}, /*bCancel*/, {|o| preactive(o)})
Local oStruZ29 := FWFormStruct(1, "Z29")

oModel:AddGrid("Z29DETAIL", "Z28MASTER", oStruZ29, /*{|o| prevalid(o)}*/,  /*bPosValidacao*/, /*bCarga*/)
oModel:SetRelation("Z29DETAIL", { { "Z29_FILIAL", "xFilial('Z29')" }, { "Z29_DOC", "Z28_DOC" } }, Z29->(IndexKey(1)))
oModel:GetModel("Z29DETAIL"):SetOptional(.T.)

oModel:GetModel( "Z29DETAIL" ):SetNoInsertLine(.T.) //Bloqueia a inserção de linha
oModel:GetModel( "Z29DETAIL" ):SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
// Liga o controle de nao repeticao de linha
oModel:GetModel( "Z29DETAIL" ):SetUniqueLine( {"Z29_ID"} )

// Adiciona a descrição do Componente do Modelo de Dados
oModel:GetModel( 'Z29DETAIL' ):SetDescription( STR0005 ) //"Historico do cheque"

Return oModel

/*/{Protheus.doc} MenuDef
MenuDef da rotina de controle de cheques

@author paulo.barbosa
@since 13/09/2016
@version 1.0
/*/
Static Function MenuDef()
Local aRet := SmMenuDef(MVCMODEL, .T., .T., .T.)
ADD OPTION aRet TITLE STR0020    ACTION 'Pergunte("CHEQUE",.T.)'  OPERATION 3 ACCESS 0 //"Parâmetros"
ADD OPTION aRet TITLE STR0021    ACTION 'AltStatChq()'  OPERATION 2 ACCESS 0 //"Alterar Status Do Cheque"
ADD OPTION aRet TITLE STR0052    ACTION 'CompMult()'  OPERATION 2 ACCESS 0 //"Compensação multipla"
Return aRet

/*/{Protheus.doc} SmLegChequ
Monta a legenda do cheque

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function SmLegChequ(cAlias, nReg, nOpc, nTipo)
//1=Lançado;2=Descontado;3=Depositado;4=Repassado;5=Devolvido;6=Reapresentado;7=Compensado;8=Trocado

Local aRet       := {}

aAdd(aRet,{"Z28->Z28_STATUS=='1'", "BR_LARANJA"		, GetCmbDsc("Z28", "Z28_STATUS", "1")})
aAdd(aRet,{"Z28->Z28_STATUS=='2'", "BR_PINK"		, GetCmbDsc("Z28", "Z28_STATUS", "2")})
aAdd(aRet,{"Z28->Z28_STATUS=='3'", "BR_MARROM"		, GetCmbDsc("Z28", "Z28_STATUS", "3")})
aAdd(aRet,{"Z28->Z28_STATUS=='4'", "BR_AZUL"		, GetCmbDsc("Z28", "Z28_STATUS", "4")})
aAdd(aRet,{"Z28->Z28_STATUS=='5'", "BR_VERMELHO"	, GetCmbDsc("Z28", "Z28_STATUS", "5")})
aAdd(aRet,{"Z28->Z28_STATUS=='6'", "BR_AMARELO"		, GetCmbDsc("Z28", "Z28_STATUS", "6")})
aAdd(aRet,{"Z28->Z28_STATUS=='7'", "BR_VERDE"		, GetCmbDsc("Z28", "Z28_STATUS", "7")})
aAdd(aRet,{"Z28->Z28_STATUS=='8'", "BR_CINZA"		, GetCmbDsc("Z28", "Z28_STATUS", "8")})

aRet := SmSubTitle(aRet, aRet, nTipo)

Return aRet

/*/{Protheus.doc} ChqContPag
Seleciona contas

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function SmChqConta(oView, cTable)
Local oModel     := oView:GetModel()
Local aPerg      := {}
Local cFiltro    := ""
Local aSelTit    := {}
Local oTH        := TableHash():New(cTable)
Local lContinua  := .T.
Local nX         := 0
Local nTotSelec  := 0
Local nValor     := oModel:GetValue("Z28MASTER", "Z28_VALOR")
Local oModelZ29  := oModel:GetModel("Z29DETAIL")
Local nItZ29     := 0
Local cRecPag    := IIF(cTable == "SE1", "R", "P")
Local cSeq       := "00"
Local lFirst     := .T.
Local nAux       := 0
Local cPessoa    := IIF(cTable == "SE1", oModel:GetValue("Z28MASTER", "Z28_PESSOA"), oModel:GetValue("Z28MASTER", "Z28_DEST"))

oModelZ29:SetNoInsertLine(.F.) //Libera a inserção de linha

If Empty(cPessoa)
	SMHelp(2, "Pessoa", STR0006, STR0007 + IIF(cTable == "SE1", STR0008, STR0009)) //"Pessoa relacionada a essa operação não informada."##"Preencher campo "##"'Recebido De'."##"'Repassado A'."
	lContinua := .F.
ElseIf nValor == 0
	SMHelp(2, "Pessoa", STR0010, STR0011) //"Valor do cheque não informado."##"Informe o valor do cheque."
	lContinua := .F.
EndIf

If FindZ29(oModelZ29, cRecPag)
	SMHelp(2, "Cheque", STR0017, STR0018) //"Registro referente a esse tipo de movimentação já gerado."##"Desfaça a movimentação se houver necessidade de alteração."
	lContinua := .F.
EndIf

If lContinua
	
	cFiltro := "SALDO > 0"
	cFiltro += " .And. TIPO <= '9'"
	cFiltro += " .And. PESSOA == '" + cPessoa + "'"
	
	aPerg :={;
				"NUM"	;
			,	"PARCELA"	;
			,	"SERIE"	;
		}
	
	If !oModelZ29:IsEmpty()
		cSeq := SOMA1(oModelZ29:GetValue("Z29_SEQ", oModelZ29:GetQTDLine()))
	Else
		cSeq := "01"
	EndIf
	
	While lContinua
		nTotSelec := 0
		aSelTit := oTH:DoFilter(aPerg, GetCols(cTable), cFiltro, 1 ;
						, cFilAnt+"SELTIT"+cTable ;
						, "Selecione os títulos")
	
		If Len(aSelTit) == 0
			lContinua := .F.
		Else
			For nX := 1 to Len(aSelTit)
				nTotSelec += aSelTit[nX,6]
			Next nX
			If nTotSelec == nValor
				AddLinZ29(oModelZ29, aSelTit, cTable, cSeq, cRecPag, nValor, cPessoa, .F.)
				lContinua := .F.
			ElseIf nTotSelec > nValor
				If MsgYesNo(STR0012) //"O total dos títulos selecionados é maior que o valor do cheque. Os títulos serão baixados por ordem de vencimento, até que o último seja baixado parcialmente. Deseja prosseguir?"
					AddLinZ29(oModelZ29, aSelTit, cTable, cSeq, cRecPag, nValor, cPessoa, .F.)
					lContinua := .F.
				EndIf
			Else
				AddLinZ29(oModelZ29, aSelTit, cTable, cSeq, cRecPag, nValor, cPessoa, MsgYesNo(STR0013)) //"O total dos títulos selecionados é menor que o valor do cheque. Gostaria de lançar o valor remanescente como crédito? Caso contrário esse valor não será lançado."
				lContinua := .F.
			EndIf
		EndIf
	EndDo
	
	oModelZ29:GoLine(1)
EndIf

oModelZ29:SetNoInsertLine(.T.) //Bloqueia a inserção de linha

Return

/*/{Protheus.doc} GetCols
Retorna as colunas exibidas nas pesquisas de título a receber/pagar deste prw
	
@author paulo.barbosa
@since 03/10/2016
@version 1.0
		
@return array, Colunas a exibir para os títulos
/*/
Static Function GetCols(cTable)
Local aRet

If cTable $ "SE1|SE2"
	aRet := {;
				"NUM"		;
			,	"PARCELA"	;
			,	"TIPO"		;
			,	"NOME"	    ;
			,	"SERIE"		;
			,	"SALDO"		;
			,	"VENCREA"   ;
		}
	If cTable == "SE1"
		Aadd(aRet, "FILORIG")
	EndIf
ElseIf cTable == "Z28"
	aRet := {;
				"DOC"		;
			,	"VALOR"		;
			,	"NUMCHK"	;
		}
EndIf

Return aRet

/*/{Protheus.doc} GetCols
Adiciona os títulos selecionados na tabela Z29 com os devidos valores.

@author paulo.barbosa
@since 03/10/2016
@version 1.0

@return array, Colunas a exibir para os títulos
/*/
Static Function AddLinZ29(oModelZ29, aSelTit, cTable, cSeq, cRecPag, nValor, cPessoa, lCred)
Local nX         := 0
Local lFirst     := .T.
Local cId        := ""

If oModelZ29:IsEmpty()
	cId := "00"
Else
	cId := oModelZ29:GetValue("Z29_ID", oModelZ29:GetQtdLine())
EndIf

aSort(aSelTit, , , { | x,y | x[7] < y[7] } )
For nX := 1 to Len(aSelTit)
	cId := SOMA1(cId)
	If cSeq != "01" .Or. !lFirst
		oModelZ29:GoLine(oModelZ29:AddLine())
	EndIf
	oModelZ29:LoadValue("Z29_ID", cId)
	oModelZ29:SetValue("Z29_PESSOA", cPessoa)
	oModelZ29:LoadValue("Z29_NUM", aSelTit[nX,1])
	oModelZ29:LoadValue("Z29_PARCEL", aSelTit[nX,2])
	oModelZ29:LoadValue("Z29_TIPO", aSelTit[nX,3])
	oModelZ29:LoadValue("Z29_SERIE", aSelTit[nX,5])
	oModelZ29:LoadValue("Z29_RECPAG", cRecPag)
	oModelZ29:LoadValue("Z29_VALOR", IIF(aSelTit[nX,6] <= nValor, aSelTit[nX,6], nValor))
	oModelZ29:LoadValue("Z29_SEQ", cSeq)
	If cTable == "SE1"
		oModelZ29:LoadValue("Z29_FILORI", aSelTit[nX,8])
	EndIf

	nValor -= aSelTit[nX,6]
	If nValor <= 0
		Exit
	EndIf
	lFirst := .F.
Next nX

If nValor > 0 .And. lCred
	oModelZ29:GoLine(oModelZ29:AddLine())
	oModelZ29:SetValue("Z29_PESSOA", cPessoa)
	oModelZ29:LoadValue("Z29_RECPAG", cRecPag)
	oModelZ29:LoadValue("Z29_VALOR", nValor)
	oModelZ29:LoadValue("Z29_SEQ", cSeq)
EndIf

Return

/*/{Protheus.doc} CheqEdita
Validação de edição de campos

@author paulo.barbosa
@since 03/10/2016
@version 1.0

@return array, Colunas a exibir para os títulos
/*/
Function CheqEdita(cField)
Local lRet        := .T.
Local oModel      := FwModelActive()
Local oModelZ29   := oModel:GetModel("Z29DETAIL")
Local cPessoa     := ""
Do Case
	Case cField == "Z28_PESSOA"
		cPessoa := &(ReadVar())
		If FindZ29(oModelZ29, "R")
			SMHelp(2, "Pessoa", STR0040, STR0041) //"Não é possível alterar pessoa"##"Já existe movimentação de recebimento com este cheque!"
			lRet := .F.
		ElseIf oModel:GetValue("Z28MASTER", "Z28_PROPRI") == "2" .And. !Empty(AllTrim(cPessoa))
			SMHelp(2, "Pessoa", STR0040, STR0042) //"Não é possível alterar pessoa"##"Preencher campo apenas para cheques de terceiros"
			lRet := .F.
		EndIf
		lRet := lRet .And. ExistCpo("SA1") .And. FValPesAti()
	Case cField == "Z28_DEST"
		If FindZ29(oModelZ29, "P")
			SMHelp(2, "Pessoa", STR0040, STR0043) //"Não é possível alterar pessoa"##"Já existe movimentação de pagamento com este cheque!"
			lRet := .F.
		EndIf
EndCase

Return lRet

/*/{Protheus.doc} CheqWhen
Verifica campos editáveis no cheque

@author paulo.barbosa
@since 03/10/2016
@version 1.0

@return array, Colunas a exibir para os títulos
/*/
Function CheqWhen(cField)
Local lRet        := .T.
Local oModel      := FwModelActive()
Local oModelZ29   := oModel:GetModel("Z29DETAIL")
Do Case
	Case cField == "Z28_PESSOA"
		lRet := oModel:GetValue("Z28MASTER", "Z28_STATUS") $ "14"
	Case cField == "Z28_DEST"
		lRet := oModel:GetValue("Z28MASTER", "Z28_STATUS") $ "14"
	Case cField == "Z28_VALOR"
		lRet := oModelZ29:IsEmpty()
	Case cField == "Z28_PROPRI"
		lRet := !FindZ29(oModelZ29, "R")
EndCase

Return lRet

/*/{Protheus.doc} commit
Commit do model

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function commit(oModel)
Local oModelZ29 := oModel:GetModel("Z29DETAIL")
Local nOper     := oModel:GetOperation()
Local nX        := 0
Local dDate     := Date()
Local cTime     := Time()
Local lRet      := .T.
lRet := FWFormCommit(oModel, {|o| _Before(o, nOper, dDate, cTime) }, {|o| _After(o, nOper, dDate, cTime) })

Return lRet

/*/{Protheus.doc} _Before
Processo antes do Commit

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function _Before(oFW, nOper, dDate, cTime)

If nOper == MODEL_OPERATION_INSERT .oR. nOper == MODEL_OPERATION_UPDATE
	If oFW:GetID() == "Z29DETAIL"
		If !oFW:IsDeleted() .And. Empty(oFW:GetValue("Z29_DATA"))
			oFW:LoadValue("Z29_DATA", dDate)
			oFW:LoadValue("Z29_HORA", cTime)
		EndIf
	ElseIf oFW:GetID() == "Z28MASTER"
		If oFW:GetValue("Z28_STATUS") == "1" .And. !Empty(oFW:GetValue("Z28_DEST"))
			oFW:LoadValue("Z28_STATUS", "4")
		ElseIf oFW:GetValue("Z28_STATUS") == "4" .And. Empty(oFW:GetValue("Z28_DEST"))
			oFW:LoadValue("Z28_STATUS", "1")
		EndIf
	EndIf
EndIf

Return .T.

/*/{Protheus.doc} _After
Processo após o commit

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function _After(oFW, nOper, dDate, cTime)

If nOper == MODEL_OPERATION_INSERT .Or. nOper == MODEL_OPERATION_UPDATE
	If oFW:GetID() == "Z29DETAIL" .And. !oFW:IsDeleted()
		If (oFW:GetValue("Z29_DATA") == dDate .And. oFW:GetValue("Z29_HORA") == cTime)
			MSUnlock()
			MudaSaldo(oFW:GetValue("Z29_NUM"), oFW:GetValue("Z29_PARCEL"), oFW:GetValue("Z29_TIPO"), oFW:GetValue("Z29_PESSOA"), oFW:GetValue("Z29_SERIE"), oFW:GetValue("Z29_FILORI"), oFW:GetValue("Z29_VALOR"), oFW:GetValue("Z29_RECPAG"), dDate, .T.)
		EndIf
	EndIf
EndIf

If nOper == MODEL_OPERATION_DELETE .Or. nOper == MODEL_OPERATION_UPDATE
	If oFW:GetID() == "Z29DETAIL" .And. !Empty(oFW:GetValue("Z29_DATA")) .And. !Empty(oFW:GetValue("Z29_HORA"))
		If oFW:IsDeleted() .Or. nOper == MODEL_OPERATION_DELETE
			If !Empty(AllTrim(oFW:GetValue("Z29_NUM")))
				MudaSaldo(oFW:GetValue("Z29_NUM"), oFW:GetValue("Z29_PARCEL"), oFW:GetValue("Z29_TIPO"), oFW:GetValue("Z29_PESSOA"), oFW:GetValue("Z29_SERIE"), oFW:GetValue("Z29_FILORI"), oFW:GetValue("Z29_VALOR"), oFW:GetValue("Z29_RECPAG"), dDate, .F.)
			EndIf
		EndIf
	EndIf
EndIf

Return .T.

/*/{Protheus.doc} preactive
Preativação do Model

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function preactive(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()

If (nOper == MODEL_OPERATION_DELETE .Or. nOper == MODEL_OPERATION_UPDATE) .And. Z28->Z28_STATUS $ "78"
	SMHelp(2, "Status", STR0033, STR0037) //"Cheque já finalizado"##"Não pode ser excluído ou alterado"
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} posvalid
Pós validações do Model

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function posvalid(oModel)
Local lRet       := .T.

If oModel:GetValue("Z28MASTER", "Z28_PROPRI") == "1" .And. Empty(oModel:GetValue("Z28MASTER", "Z28_PESSOA"))
	SMHelp(2, "Pessoa", STR0015, STR0016) //"Pessoa não informada"##"Preencha o campo 'Recebido De' ou altere o cheque para próprio"
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} MudaSaldo
Altera o saldo do título ao vincular ou desvincular um cheque

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function MudaSaldo(cNum, cParcela, cTipo, cPessoa, cSerie, cFilorig, nValor, cRecPag, dDate, lSubtrai)
Local aArea      := GetArea()
Local cTable     := ""
Local lRet       := .T.

If cRecPag == "R"
	cTable := "SE1"
Else
	cTable := "SE2"
EndIf
cPrefix := FPrefix(cTable)

DbSelectArea(cTable)
DbSetOrder(1)
If SMSeek(xFilial(cTable)+cNum+cParcela+cTipo+cPessoa+cSerie+cFilorig)
	RecLock(cTable, .F.)
	If lSubtrai
		&((cTable)->(cPrefix+"_SALDO")) -= nValor
		&((cTable)->(cPrefix+"_SALCHEQ")) += nValor
	Else
		&((cTable)->(cPrefix+"_SALDO")) += nValor
		&((cTable)->(cPrefix+"_SALCHEQ")) -= nValor
	EndIf
	MsUnlock()
EndIf

Return

/*/{Protheus.doc} BaixaTit
Efetua a baixa efetiva do título ao compensar um cheque

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function BaixaTit(cNum, cParcela, cTipo, cPessoa, cSerie, cFilorig, nValor, cRecPag, dDate)
Local aArea      := GetArea()
Local cTable     := ""
Local cCodCatE1  := Alltrim(MV_PAR01)
Local cCodCatE2  := Alltrim(MV_PAR02)
Local oModel
Local oCab
Local lRet       := .T.
Local nBcoPar    := MV_PAR06

If cRecPag == "R"
	cTable := "SE1"
Else
	cTable := "SE2"
EndIf
cPrefix := FPrefix(cTable)

DbSelectArea(cTable)
DbSetOrder(1)
If SMSeek(xFilial(cTable)+cNum+cParcela+cTipo+cPessoa+cSerie+cFilorig)
	RecLock(cTable, .F.)
	&((cTable)->(cPrefix+"_SALDO")) += nValor
	MsUnlock()
	If cRecPag == "R"
		Pergunte("M1M010", .F.)
		lRet := SE1->(M010Baixa("SE1", Recno(), 4, .F., cBancoAdt, cNumCon, cAgenciaAdt, "", .F.,, nValor, dDate, .T., nBcoPar))
		Pergunte("CHEQUE", .F.)
	Else
		Pergunte("M1M020", .F.)
		lRet := SE2->(M020Baixa("SE2", Recno(), 4, .F., cBancoAdt, cNumCon, cAgenciaAdt, "", .F.,, nValor, dDate, .T., nBcoPar))
		Pergunte("CHEQUE", .F.)
	EndIf
	If !lRet //Se não baixar, recupera saldo
		RecLock(cTable, .F.)
		&((cTable)->(cPrefix+"_SALDO")) -= nValor
		MsUnlock()
	EndIf
Else

	oModel := FWLoadModel(IIF(cTable == "SE1", "SM1M010MVC", "SM1M020MVC"))
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	lRet := lRet .And. oModel:Activate()

	If lRet
		oCab := oModel:GetModel(cTable + "MASTER")
		lRet := lRet .And. oCab:SetValue(cPrefix+"_NUM", GetSX8Num(cTable, cPrefix + '_NUM', xFilial(cTable) + cPrefix + '_NUM'))
		If cTable == "SE1"
			lRet := lRet .And. oCab:LoadValue(cPrefix+"_TIPO", "A")
			lRet := lRet .And. oCab:SetValue(cPrefix+"_CODCAT", cCodCatE1)
		Else
			lRet := lRet .And. oCab:LoadValue(cPrefix+"_TIPO", "B")
			lRet := lRet .And. oCab:SetValue(cPrefix+"_CODCAT", cCodCatE2)
		EndIf
		lRet := lRet .And. oCab:SetValue(cPrefix+"_PESSOA", cPessoa)
		lRet := lRet .And. oCab:SetValue(cPrefix+"_VENCTO", dDate)
		lRet := lRet .And. oCab:SetValue(cPrefix+"_VALOR", nValor)
		lRet := lRet .And. oCab:SetValue(cPrefix+"_ORIGEM", "SMCHEQUE")
	EndIf

	lRet := lRet .And. oModel:VldData()
	lRet := lRet .And. oModel:CommitData()

	If !lRet
		SmHelp(2, oModel:aErrorMessage[5], oModel:aErrorMessage[6], oModel:aErrorMessage[7])
	EndIf
EndIf

RestArea(aArea)
Return lRet

/*/{Protheus.doc} SmChqDel29
Função utilizada para estorno de movimentações do cheque

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function SmChqDel29(oView)
Local oModel     := oView:GetModel()
Local oModelZ29  := oModel:GetModel("Z29DETAIL")
Local nX         := 0
Local nAux       := oModelZ29:GetLine()
Local cSeq       := ""

If !oModelZ29:IsEmpty() .And. !oModelZ29:IsDeleted()
	cSeq := oModelZ29:GetValue("Z29_SEQ")
	If CanDelZ29(oModel, nAux) .And. MsgYesNo(STR0019 + cSeq + "?") //"Deseja excluir a movimentação do cheque nessa sequencia: "
		oModelZ29:SetNoDeleteLine(.F.) //Libera a deleção de linha
		For nX := 1 to oModelZ29:GetQTDLine()
			oModelZ29:GoLine(nX)
			If !oModelZ29:IsDeleted() .And. oModelZ29:GetValue("Z29_SEQ") == cSeq
				If !(oModelZ29:GetValue("Z29_RECPAG") $ "RP")
					oModel:LoadValue("Z28MASTER", "Z28_STATUS", oModelZ29:GetValue("Z29_STANT"))
				EndIf
				oModelZ29:DeleteLine()
			EndIf
		Next nX
		oModelZ29:SetNoDeleteLine(.T.) //Bloqueia a deleção de linha
	EndIf
ElseIf oModelZ29:IsEmpty()
	MsgInfo(STR0014) //"Não existe nenhum registro para ser deletado"
EndIf

oModelZ29:GoLine(nAux)

Return

/*/{Protheus.doc} FindZ29
Verifica se ja existe algum movimento do tipo informado naquele cheque.

@param oModelZ29, objeto, model da tabela Z29
@param cRecPag, caracter, tipo do movimento a ser encontrado

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function FindZ29(oModelZ29, cRecPag)
Local lRet       := .F.
Local nX         := 0

For nX := 1 to oModelZ29:GetQTDLine()
	oModelZ29:GoLine(nX)
	If !oModelZ29:IsDeleted() .And. oModelZ29:GetValue("Z29_RECPAG") == cRecPag
		lRet := .T.
		EXIT
	EndIf
Next nX

Return lRet

/*/{Protheus.doc} AltStatChq
Função responsável por alterar status do cheque.

@param oModelZ29, objeto, model da tabela Z29
@param cRecPag, caracter, tipo do movimento a ser encontrado

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function AltStatChq(lTela, cMensagem)
Local oDlg
Local aStatus     := {}
Local aOpcoes     := {STR0022,STR0023,STR0024,STR0025,STR0026,STR0027,STR0028,STR0029}
Local cOpcao      := ""
Local oModel      := FWLoadModel("SMCHEQUES")
Local oCab        := oModel:GetModel("Z28MASTER")
Local oIte        := oModel:GetModel("Z29DETAIL")
Local cStatus     := ""
Local lRet        := .T.
Local nX          := 0
Local cNovoStatus := ""
Local cSeq        := ""
Local cId         := ""
Local lShowErr    := .T.

Default lTela := .T.
Default cMensagem := ""

Pergunte("CHEQUE", .F.)

PRIVATE cBancoAdt := MV_PAR03
PRIVATE cAgenciaAdt := MV_PAR04
PRIVATE cNumCon := MV_PAR05
PRIVATE cChequeAdt := ""

oModel:SetOperation(MODEL_OPERATION_UPDATE)
If oModel:Activate()
	cStatus := oCab:GetValue("Z28_STATUS")
	
	lRet := CanChgStat(oModel)
	
	If !lRet
		lShowErr := .F.
	EndIf
Else
	lRet := .F.
EndIf

If cStatus == "1" //STR0022 "Lançado"
	aStatus := {/*STR0023,*/STR0024,STR0028}
ElseIf cStatus == "2" //STR0023 "Descontado"
	aStatus := {STR0027}
ElseIf cStatus == "3" //STR0024 "Depositado"
	aStatus := {STR0026,STR0028}
ElseIf cStatus == "4" //STR0025 "Repassado"
	aStatus := {STR0028,STR0029}
ElseIf cStatus == "5" //STR0026 "Devolvido"
	aStatus := {STR0027}
ElseIf cStatus == "6" //STR0027 "Reapresentado"
	aStatus := {STR0028,STR0029}
ElseIf cStatus == "7" //STR0028 "Compensado"
	SMHelp(2, "Pessoa", STR0033, STR0034) //"Cheque já finalizado"##"Não pode ter o status alterado"
	lRet := .F.
ElseIf cStatus == "8" //STR0029 "Trocado"
	SMHelp(2, "Pessoa", STR0033, STR0034) //"Cheque já finalizado"##"Não pode ter o status alterado"
	lRet := .F.
EndIf

If lRet
	If lTela
		lRet := .F.
		DEFINE MSDIALOG oDlg FROM 001,001 TO 100,300 TITLE OemToAnsi(STR0021) PIXEL	//"Alterar Status Do Cheque"
		
		@ 012,016 Say STR0030 Size 018,008 COLOR CLR_BLACK PIXEL OF oDlg //"Status :"
		@ 012,048 ComboBox cOpcao Items aStatus Size 072,010 PIXEL OF oDlg
		
		@ 030,070 BUTTON STR0031 SIZE 35 ,11  FONT oDlg:oFont ACTION (lRet := .T., oDlg:End() ) OF oDlg PIXEL  //'OK'
		@ 030,110 BUTTON STR0032 SIZE 35 ,11  FONT oDlg:oFont ACTION (lShowErr := .F., oDlg:End() ) OF oDlg PIXEL  //'Cancelar'
		
		ACTIVATE MSDIALOG oDlg CENTERED
	Else
		cOpcao := STR0028
	EndIf
	
	If lRet .And. upper(cOpcao) == upper(STR0028) //Compensado
		If lTela
			Pergunte("CHEQUE", .T.)
		EndIf
		cBancoAdt := MV_PAR03
		cAgenciaAdt := MV_PAR04
		cNumCon := MV_PAR05
		If Empty(AllTrim(cBancoAdt)) .Or. Empty(AllTrim(cAgenciaAdt)) .Or. Empty(AllTrim(cNumCon))
			If lTela
				MsgInfo(STR0038) //"O banco para baixa não foi configurado. Por favor configure o banco em 'Parâmetros' (Atalho: F12)."
			Else
				cMensagem += STR0038 + CRLF
			EndIf
			lRet := .F.
		Else
			If oIte:IsEmpty()
				If lTela
					MsgInfo(STR0039) //"Nenhum registro relacionado a contas a pagar ou receber foi encontrado"
				Else
					cMensagem += STR0039 + CRLF
				EndIf
				lRet := .F.
			Else
				For nX := 1 to oIte:GetQTDLine()
					oIte:GoLine(nX)
					If !oIte:IsDeleted() .And. oIte:GetValue("Z29_RECPAG") $ "RP"
						lRet := BaixaTit(oIte:GetValue("Z29_NUM"), oIte:GetValue("Z29_PARCEL"), oIte:GetValue("Z29_TIPO"), oIte:GetValue("Z29_PESSOA"), oIte:GetValue("Z29_SERIE"), oIte:GetValue("Z29_FILORI"), oIte:GetValue("Z29_VALOR"), oIte:GetValue("Z29_RECPAG"), Date())
						If !lRet
							EXIT
						EndIf
					EndIf
				Next nX
			EndIf
		EndIf
	EndIf

	If lRet .And. upper(cOpcao) == upper(STR0029) //Reapresentado
		Pergunte("CHEQUE", .T.)
		cBancoAdt := MV_PAR03
		cAgenciaAdt := MV_PAR04
		cNumCon := MV_PAR05
		If Empty(AllTrim(cBancoAdt)) .Or. Empty(AllTrim(cAgenciaAdt)) .Or. Empty(AllTrim(cNumCon))
			MsgInfo(STR0038) //"O banco para baixa não foi configurado. Por favor configure o banco em 'Parâmetros' (Atalho: F12)."
			lRet := .F.
		Else
			If oIte:IsEmpty()
				MsgInfo(STR0039) //"Nenhum registro relacionado a contas a pagar ou receber foi encontrado"
				lRet := .F.
			Else
				lRet := ChqGeraCob(oCab, oIte)
			EndIf
		EndIf
	EndIf
	
	cNovoStatus := AllTrim(STR(aScan(aOpcoes, cOpcao)))
	lRet := lRet .And. oCab:LoadValue("Z28_STATUS", AllTrim(STR(aScan(aOpcoes, cOpcao))))
	
	cId := SOMA1(oIte:GetValue("Z29_ID", oIte:GetQTDLine()))
	cSeq := SOMA1(oIte:GetValue("Z29_SEQ", oIte:GetQTDLine()))
	
	oIte:SetNoInsertLine(.F.) //Libera a inserção de linha
	If lRet
		oIte:AddLine()
	EndIf
	
	lRet := lRet .And. oIte:LoadValue("Z29_ID", cId)
	lRet := lRet .And. oIte:LoadValue("Z29_SEQ", cSeq)
	lRet := lRet .And. oIte:LoadValue("Z29_RECPAG", cNovoStatus)
	lRet := lRet .And. oIte:LoadValue("Z29_DATA", Date())
	lRet := lRet .And. oIte:LoadValue("Z29_HORA", Time())
	lRet := lRet .And. oIte:LoadValue("Z29_STANT", cStatus)
	
	lRet := lRet .And. oModel:VldData()
	lRet := lRet .And. oModel:CommitData()
	oIte:SetNoInsertLine(.T.) //Bloqueia a inserção de linha

EndIf

If !lRet .And. lShowErr
	If lTela .And. !Empty(oModel:aErrorMessage[5])
		SmHelp(2, oModel:aErrorMessage[5], oModel:aErrorMessage[6], oModel:aErrorMessage[7])
	Else
		cMensagem += "Erro ao tentar compensar cheque. Registro: " + oCab:GetValue("Z28_DOC") + ". Erro: " + oModel:aErrorMessage[6] + ". Solução: " + oModel:aErrorMessage[7] + "." + CRLF
	EndIf
ElseIf !lTela
	cMensagem += "Registro compensado: " + oCab:GetValue("Z28_DOC") + "." + CRLF
EndIf
	
Return lRet

/*/{Protheus.doc} ChqGeraCob
Ao alterar o status do cheque para trocado, novos titulos de cobrança e pagamento serão gerados, conforme necessidade.

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function ChqGeraCob(oCab, oIte)
Local lRet       := .F.
Local dData      := Date()

	DEFINE MSDIALOG oDlg FROM 001,001 TO 100,300 TITLE OemToAnsi(STR0044) PIXEL	//"Alterar Status Do Cheque"
	
	@ 012,016 Say STR0045 Size 040,008 COLOR CLR_BLACK PIXEL OF oDlg //"Vencimento"
	@ 012,065 MSGET dData Size 043,009 PIXEL OF oDlg Valid VldDtEmis(dData)
	
	@ 030,070 BUTTON STR0031 SIZE 35 ,11  FONT oDlg:oFont ACTION (lRet := .T., oDlg:End() ) OF oDlg PIXEL  //'OK'
	@ 030,110 BUTTON STR0032 SIZE 35 ,11  FONT oDlg:oFont ACTION (oDlg:End() ) OF oDlg PIXEL  //'Cancelar'
	
	ACTIVATE MSDIALOG oDlg CENTERED

	If lRet
		lRet := GeraCobr(oCab, oIte, dData)
	EndIf

Return lRet

/*/{Protheus.doc} VldDtEmis
Retorna .F. se a data informada for menor que a data atual

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function VldDtEmis(dData)
Local lRet       := .T.

If dData < Date()
	MsgAlert(STR0046) //"Data de vencimento do novo título não pode ser menor que a data atual"
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} GeraCobr
Função responsável por gerar a cobrança do cheque que foi alterado para status "Trocado"

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function GeraCobr(oCab, oIte, dData)
Local lRet       := .T.
Local cTable     := ""
Local cPrefix    := ""
Local oModel
Local oModelCab

If !Empty(oCab:GetValue("Z28_PESSOA"))
	cTable := "SE1"
	cPrefix := FPrefix(cTable)
	oModel := FWLoadModel("SM1M010MVC")
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	lRet := lRet .And. oModel:Activate()

	If lRet
		oModelCab := oModel:GetModel(cTable + "MASTER")
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_NUM", GetSX8Num(cTable, cPrefix + '_NUM', xFilial(cTable) + cPrefix + '_NUM'))
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_CODCAT", MV_PAR01)
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_PESSOA", oCab:GetValue("Z28_PESSOA"))
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_VENCTO", dData)
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_VALOR", oCab:GetValue("Z28_VALOR"))
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_ORIGEM", "SMCHEQUE")
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_OBSERV", "Título gerado a partir do controle de cheques. Registro: " + AllTrim(oCab:GetValue("Z28_DOC")))
	EndIf

	lRet := lRet .And. oModel:VldData()
	lRet := lRet .And. oModel:CommitData()

	If !lRet
		SmHelp(2, oModel:aErrorMessage[5], oModel:aErrorMessage[6], oModel:aErrorMessage[7])
	EndIf
EndIf
If !Empty(oCab:GetValue("Z28_DEST"))
	cTable := "SE2"
	cPrefix := FPrefix(cTable)
	oModel := FWLoadModel("SM1M020MVC")
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	lRet := lRet .And. oModel:Activate()

	If lRet
		oModelCab := oModel:GetModel(cTable + "MASTER")
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_NUM", GetSX8Num(cTable, cPrefix + '_NUM', xFilial(cTable) + cPrefix + '_NUM'))
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_CODCAT", MV_PAR02)
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_PESSOA", oCab:GetValue("Z28_DEST"))
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_VENCTO", dData)
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_VALOR", oCab:GetValue("Z28_VALOR"))
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_ORIGEM", "SMCHEQUE")
		lRet := lRet .And. oModelCab:SetValue(cPrefix+"_OBSERV", "Título gerado a partir do controle de cheques. Registro: " + AllTrim(oCab:GetValue("Z28_DOC")))
	EndIf

	lRet := lRet .And. oModel:VldData()
	lRet := lRet .And. oModel:CommitData()

	If !lRet
		SmHelp(2, oModel:aErrorMessage[5], oModel:aErrorMessage[6], oModel:aErrorMessage[7])
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} CanDelZ29
Verifica se é permitido fazer o estorno do registro da tabela Z29

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function CanDelZ29(oModel, nLin)
Local oModelZ29  := oModel:GetModel("Z29DETAIL")
Local lRet       := .T.
Local nX         := 0

If !(oModelZ29:GetValue("Z29_RECPAG") $ "RP") //.And. oModelZ29:GetLine() < oModelZ29:GetQTDLine()
	For nX := oModelZ29:GetQtdLine() to nLin+1 step -1
		If !oModelZ29:IsDeleted(nX)
			lRet := .F.
			SMHelp(2, "STATUS", STR0047, STR0048) //"Não é possível desfazer o movimento selecionado"##"É necessário desfazer os movimentos na ordem reversa em que eles foram feitos"
		EndIf
	Next nX
Else
	For nX := oModelZ29:GetQtdLine() to 1 step -1
		If !oModelZ29:IsDeleted(nX)
			If !(oModelZ29:GetValue("Z29_RECPAG", nX) $ "RP")
				lRet := .F.
				SMHelp(2, "STATUS", STR0047, STR0049) //"Não é possível desfazer o movimento selecionado"##"Não é possível excluir o vínculo do cheque caso o mesmo já tenha seu status alterado"
				EXIT
			EndIf
		EndIf
	Next nX
EndIf

Return lRet

/*/{Protheus.doc} CanChgStat
Verifica se é permitido alterar o status do cheque selecionado

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Static Function CanChgStat(oModel, lShowMsg)
Local lRet       := .F.
Local oIte       := oModel:GetModel("Z29DETAIL")
Local oCab       := oModel:GetModel("Z28MASTER")
Local nX         := 0

Default lShowMsg := .T.

//Verifica se há lançamento de titulos a receber
If !Empty(oCab:GetValue("Z28_PESSOA"))
	If !oIte:IsEmpty()
		For nX := 1 To oIte:GetQtdLine()
			If oIte:GetValue("Z29_RECPAG", nX) == "R"
				lRet := .T.
				Exit
			EndIf
		Next Nx
	EndIf
EndIf

//Verifica se há lançamento de titulos a pagar
If (lRet .Or. oCab:GetValue("Z28_PROPRI") == "2") .And. !Empty(oCab:GetValue("Z28_DEST"))
	lRet := .F.
	If !oIte:IsEmpty()
		For nX := 1 To oIte:GetQtdLine()
			If oIte:GetValue("Z29_RECPAG", nX) == "P"
				lRet := .T.
				Exit
			EndIf
		Next Nx
	EndIf
EndIf

If !lRet .And. lShowMsg
	SMHelp(2, "STATUS", STR0050, STR0051) //"Não é possível alterar status do cheque"##"É necessário vincular o cheque aos títulos que serão baixados por ele"
EndIf

Return lRet

/*/{Protheus.doc} CompMult
Compensação multipla de cheques

@author paulo.barbosa
@since 03/10/2016
@version 1.0
/*/
Function CompMult()
Local aArea      := GetArea()
Local oModel     := FWLoadModel("SMCHEQUES")
Local oCab       := oModel:GetModel("Z28MASTER")
Local oTH        := TableHash():New("Z28")
Local aSelRegs   := {}
Local cFiltro    := ""
Local aPerg      := {}
Local nX         := 0
Local cMensagem  := "Resultado da compensação de cheques:" + CRLF
Local cMensErro  := "Os cheques a seguir não puderam ser compensados devido ao status atual ou por não terem títulos vinculados:" + CRLF
Local lError     := .F.

aPerg :={"DOC"}

oModel:SetOperation(MODEL_OPERATION_VIEW)

DbSelectArea("Z28")
DbSetOrder(1)
DbGoTop()

aSelRegs := oTH:DoFilter(aPerg, GetCols("Z28"), cFiltro, 1 ;
				, cFilAnt+"SELREGSZ28" ;
				, "Selecione os cheques")

For nX := 1 to Len(aSelRegs)
	Z28->(SMSeek(xFilial("Z28") + aSelRegs[nX,1]))
	oModel:Activate()
	If oCab:GetValue("Z28_STATUS") $ '146' .And. CanChgStat(oModel, .F.)
		oModel:Deactivate()
		AltStatChq(.F., @cMensagem)
	Else
		lError := .T.
		cMensErro += "Documento: " + oCab:GetValue("Z28_DOC") + " Cheque: " + oCab:GetValue("Z28_NUMCHK") + CRLF
		oModel:Deactivate()
	EndIf
Next nX

If Len(aSelRegs) > 0
	VisLog("Cheques", cMensagem + CRLF + IIF(lError, cMensErro,""))
Else
	MsgInfo("Não há nenhum registro pronto para ser compensado, ou nenhum registro foi selecionado.")
EndIf

RestArea(aArea)
Return