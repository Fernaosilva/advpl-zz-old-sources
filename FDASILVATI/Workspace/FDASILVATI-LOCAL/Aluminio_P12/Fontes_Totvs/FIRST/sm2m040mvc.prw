#INCLUDE "SM2M040.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQRY.CH"
#INCLUDE "SDIC.CH"    

#DEFINE DIRALER "IMP_ENTRADA_XML\"
#DEFINE DIRLIDO "XML_IMPORTADOS\"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2M040

Programa de manutecao dos Documentos de Entrada

@author Edson Maricate
@since 22/01/2002
@version 1.0

@Obs 15/12/2008 - Claudio Silva - Tratamento de geracao e exclusao titulo de NCC na devolucao de NF de saida.
@Obs 23/12/2008 - Claudio Silva - Tratamento nota fiscal de devolucao ref. tela de origem. 
/*/
//-------------------------------------------------------------------
Function SM2M040MVC()

Local aArea				:= GetArea()
Local oUser      		:= SmUserUtil(.T.)
Local cId        		:= oUser:GetIdRotina("FATURAMENTO", {"ATUALIZAÇÕES","NFE"})
Local nX				:= 0
Local bBlock

Private cPerg 			:= "M2M040"
Private aPerg			:= {}
Private aRelImp 		:= MaFisRelImp("MT100", {"SF1", "SD1", "SWN"})
Private aRotina 		:= MenuDef()
Private cCliente 		:= ""
Private cNumOS	 		:= ""
Private lPedSelec		:= .F. //Compatibilidade Tracker Doc. Entrada (SM2M040)
Private lUseRest		:= .F. //Define a origem dos dados - .T. = Rest, .F. = FIRST
Private aIteOS	 		:= {}
Private aHeadSDE 		:= CriaAhead("SDE", "DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE 		:= {}
Private	MVCRNEG			:= ""
//Private cLocPad			:= SPACE(TamSX3("F1_LANPAD")[1])
//Private lVizuLp			:= .F.
Private bCodeF12 		:= SetKey(VK_F12)
Private cMoedaCor		:= "1"
Private aCabPed  		:= {} //Carrega no array o numero do pedido para averiguação do Tipo de Frete - Devem ser iguais.
Private bGDRefresh		:= {|| oView:Refresh()}		// Efetua o Refresh da GetDados
Private bDoRefresh 		:= {|| }
Private bListRefresh	:= {|| }
Private bRefresh   		:= {|| (M2M040Rfsh()), Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private aColsSWN 		:= {}
Private aHeadSWN 		:= CriaAhead("SWN", "WN_DOC/WN_ITEM/WN_SERIE/WN_PESSOA/WN_TIPODOC")
Private lGerOs			:= .F.
Private aRecSE1			:= {}
Private aCpoSF1    		:= {}//Cabeçalho
Private aCpoSD1    		:= {}//Itens
Private lRestCan		:= .F.
Private aHeader
Private aCols
Private N


M040PERG(cPerg,, @aPerg)

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()
//CreateSX1(aPerg)
//Pergunte(cPerg, .F.)

SetKey(VK_F12, {|| M2M040Prg(cPerg)})
	
oBrowse := FWMBrowse():New()

//"Filtro para mostrar somente as notas fiscais de entrada"
If cPaisLoc <> "BRA"
	
	DbSelectArea("SF1")
	DbSetOrder(3) //F1_FILIAL, F1_TIPO, F1_DOC, F1_SERIE, F1_PESSOA
	
	oBrowse:SetFilterDefault("F1_TIPO = '1'" )
EndIf

oBrowse:SetAlias("SF1")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription(STR0023)

aLegenda := M2040LEGEN()

For nX := 1 To Len(aLegenda)
	oBrowse:AddLegend(aLegenda[nX][1], aLegenda[nX][2], aLegenda[nX][3])
Next

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()
	
SetKey(VK_F12, bCodeF12)

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MENUDEF

Cria o Menu da Rotina

@author Allan Constantino Bonfim
@since 04/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRet 		:= {}
Local lAllMenu 	:= FWIsAllMenu()
Local oUser
Local cId

If !lAllMenu
	oUser      := SmUserUtil(.T.)
	cId        := oUser:GetIdRotina("FATURAMENTO", {"ATUALIZAÇÕES","NFE"})
EndIf

ADD OPTION aRet	TITLE STR0001	ACTION "AxPesqui"			OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SM2M040MVC'	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003 	ACTION 'VIEWDEF.SM2M040MVC'	OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0005 	ACTION 'VIEWDEF.SM2M040MVC'	OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0129 	ACTION 'M2M040CAN'		 	OPERATION 4 ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0100 	ACTION 'M2M040IMP'			OPERATION 8 ACCESS 0 //"Imprimir"
ADD OPTION aRet TITLE STR0140 	ACTION 'CSNOTPED'			OPERATION 2 ACCESS 0 //"Pedidos de Compras"
ADD OPTION aRet TITLE STR0219 	ACTION 'ALTESPED'			OPERATION 4 ACCESS 0 //"Alterar SPED"
ADD OPTION aRet TITLE STR0169 	ACTION 'M2M040NFE' 			OPERATION 3 ACCESS 0 //"Importação XML Doc. Entrada"
ADD OPTION aRet TITLE STR0242 	ACTION 'M2M040PRG()'	 	OPERATION 2 ACCESS 0 //"Parâmetros"

If lAllMenu .Or. (oUser:IsPermiss(cId) .And. !(AllTrim(GetMV("MV_FATUNI")) ==  "0"))
	ADD OPTION aRet TITLE STR0252 	ACTION 'NfeUtilTela("SF1", "M2M040")' 	OPERATION 2 ACCESS 0 //"Enviar NFe"
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MODELDEF

Definição do modelo de Dados

@author Allan Constantino Bonfim
@since 04/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MODELDEF()

Local oModel
Local aCposEnc  := IIF(cPaisLoc <> "BRA", {"F1_TIPO", "F1_FORMUL"}, {})
Local oStruct1	:= IIF (LEN(aCposEnc) > 0, FWFormStruct(1, "SF1", {|cCampo| M2M040CPO(cCampo, aCposEnc)}), FWFormStruct(1, "SF1"))
Local oStruct2	:= FWFormStruct(1, "SD1")
Local oStruct3	:= FWFormStruct(1, "SWN")
Local oStruct4	:= FWFormStruct(1, "SE2")
Local oStruTot 	:= DEFSTRUTOT(1)
Local oStruDes 	:= DEFSTRUDESC(1)
Local oStruFin 	:= DEFSTRUFIN(1)

//Modo de Edição dos Campos
If IsInCallStack({"M2M040CAN", "ALTESPED"}) .OR. (Type("lUseRest") != "L" .Or. lUseRest)
	oStruct1:SetProperty("*"			, MODEL_FIELD_NOUPD, .T.)
	oStruct1:SetProperty("F1_STATUS"	, MODEL_FIELD_NOUPD, .F.)
	oStruct1:SetProperty("F1_CODNFE"	, MODEL_FIELD_NOUPD, .F.)
	oStruct1:SetProperty("F1_CHVNFE"	, MODEL_FIELD_NOUPD, .F.)

	oStruct1:SetProperty("F1_STATUS"	, MODEL_FIELD_WHEN, {|| .T.})
	oStruct1:SetProperty("F1_CODNFE"	, MODEL_FIELD_WHEN, {|| .T.})
	oStruct1:SetProperty("F1_CHVNFE"	, MODEL_FIELD_WHEN, {|| .T.})
		
	oStruct2:SetProperty("*"			, MODEL_FIELD_NOUPD, .T.)
	oStruct3:SetProperty("*"			, MODEL_FIELD_NOUPD, .T.)
	oStruct4:SetProperty("*"			, MODEL_FIELD_NOUPD, .T.)
	oStruTot:SetProperty("*"			, MODEL_FIELD_NOUPD, .T.)	
	oStruDes:SetProperty("*"			, MODEL_FIELD_NOUPD, .T.)
	oStruFin:SetProperty("*"			, MODEL_FIELD_NOUPD, .T.)
EndIf

//Duplicatas
oStruct4:SetProperty("*"			, MODEL_FIELD_WHEN, {|| .F.})

oStruct4:SetProperty("E2_VENCREA"	, MODEL_FIELD_WHEN, {|| .T.}) //Compatibilidade Gatilho
oStruct4:SetProperty("E2_VENCORI"	, MODEL_FIELD_WHEN, {|| .T.}) //Compatibilidade Gatilho
oStruct4:SetProperty("E2_VENCTO"	, MODEL_FIELD_WHEN, {|| .T.})
oStruct4:SetProperty("E2_SALDO"		, MODEL_FIELD_WHEN, {|| .T.}) //Compatibilidade Gatilho
oStruct4:SetProperty("E2_VALOR"		, MODEL_FIELD_WHEN, {|| .T.})
oStruct4:SetProperty("E2_DESCRI"	, MODEL_FIELD_WHEN, {|| .T.})

oStruct4:SetProperty("*"			, MODEL_FIELD_OBRIGAT, .F.)
oStruct4:SetProperty("E2_VENCTO"	, MODEL_FIELD_OBRIGAT, .T.)
oStruct4:SetProperty("E2_VALOR"		, MODEL_FIELD_OBRIGAT, .T.)

oStruct4:SetProperty("E2_VENCTO"	, MODEL_FIELD_VALID, {|| M1M020VENC()})
oStruct4:SetProperty("E2_VALOR"		, MODEL_FIELD_VALID, {|| POSITIVO()})

oModel := MPFormModel():New("SM2M040",, {|oModel| M2M040POS(oModel)}, {|oModel| commit(oModel)}, {|oModel| M2M040END(oModel)})

oModel:AddFields("SF1MASTER",, oStruct1)
oModel:AddGrid("SD1DETAIL", "SF1MASTER", oStruct2, {|oModelGrid, nLine, cAction| M2M040LPRE(oModelGrid, nLine, cAction)}, {|oModelGrid, nLine| M2M040LPOS(oModelGrid, nLine)})
oModel:AddGrid("SWNDETAIL", "SD1DETAIL", oStruct3, {|oModelGrid, nLine, cAction| M2M040LPRE(oModelGrid, nLine, cAction)})
oModel:AddGrid("SE2DETAIL", "SF1MASTER", oStruct4, {|oModelGrid, nLine, cAction| M2M040LPRE(oModelGrid, nLine, cAction)})

// Campos do folder do rodapé Totais
oModel:AddFields("SF1TOTAIS", "SF1MASTER", oStruTot, /*bLinePre*/,  /*bPosValidacao*/, {|| LOADTOTAIS()})

// Campos do folder do rodapé Desconto/Frete/Despesa
oModel:AddFields("SF1DESCON", "SF1MASTER", oStruDes, /*bLinePre*/,  /*bPosValidacao*/, {|| LOADDESCON()})

// Campos do folder do rodapé Titulos a Receber
oModel:AddFields("SE2FINANC", "SF1MASTER", oStruFin, /*bLinePre*/,  /*bPosValidacao*/, {|| LOADFINANC()})

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0007) //"Documento de Entrada"

oModel:SetRelation("SD1DETAIL", {{"D1_FILIAL", "xFilial('SD1')"}, {"D1_DOC", "F1_DOC"}, {"D1_SERIE", "F1_SERIE"}, {"D1_PESSOA", "F1_PESSOA"}, {"D1_TIPO", "F1_TIPO"}}, SD1->(IndexKey(1))) //D1_FILIAL, D1_DOC, D1_SERIE, D1_PESSOA, D1_TIPO, D1_ITEM
oModel:SetRelation("SWNDETAIL", {{"WN_FILIAL", "xFilial('SWN')"}, {"WN_DOC", "F1_DOC"}, {"WN_SERIE", "F1_SERIE"}, {"WN_PESSOA", "F1_PESSOA"}, {"WN_TIPODOC", "'2'"}, {"WN_ITEM", "D1_ITEM"}}, SWN->(IndexKey(1))) //WN_FILIAL, WN_DOC, WN_SERIE, WN_PESSOA, WN_TIPODOC, WN_ITEM
oModel:SetRelation("SE2DETAIL", {{"E2_FILIAL", "xFilial('SE2')"}, {"E2_NUM", "F1_DOC"}, {"E2_SERIE", "F1_SERIE"}, {"E2_PESSOA", "F1_PESSOA"}, {"E2_TIPO", "'1'"}}, SE2->(IndexKey(17))) //E2_FILIAL, E2_NUM, E2_SERIE, E2_PESSOA, E2_TIPO, E2_PARCELA

//Ações permitidas no Model
oModel:GetModel("SD1DETAIL"):SetNoUpdateLine(IIF (IsInCallStack({"M2M040CAN", "ALTESPED"}), .T., .F.))
oModel:GetModel("SD1DETAIL"):SetNoInsertLine(IIF (IsInCallStack({"M2M040CAN", "ALTESPED"}), .T., .F.))
oModel:GetModel("SD1DETAIL"):SetNoDeleteLine(IIF (IsInCallStack({"M2M040CAN", "ALTESPED"}), .T., .F.))
oModel:GetModel("SD1DETAIL"):SetDelAllLine(IIF (IsInCallStack({"M2M040CAN", "ALTESPED"}), .T., .F.))

oModel:GetModel("SE2DETAIL"):SetNoDeleteLine(.T.)
oModel:GetModel("SE2DETAIL"):SetDelAllLine(.T.)
oModel:GetModel("SE2DETAIL"):SetNoUpdateLine(.F.)
	
oModel:GetModel("SD1DETAIL"):SetOptional(.F.)
oModel:GetModel("SWNDETAIL"):SetOptional(.T.)
oModel:GetModel("SE2DETAIL"):SetOptional(.T.)
oModel:GetModel("SE2FINANC"):SetOptional(.T.)

// Liga o controle de nao repeticao de linha
oModel:GetModel("SD1DETAIL"):SetUniqueLine({"D1_ITEM"})
oModel:GetModel("SE2DETAIL"):SetUniqueLine({"E2_PARCELA"})

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel("SF1MASTER"):SetDescription(STR0009) //"Notas Fiscais de Entrada - Cabeçalho"
oModel:GetModel("SD1DETAIL"):SetDescription(STR0010) //"Notas Fiscais de Entrada - Itens"
oModel:GetModel("SE2DETAIL"):SetDescription(STR0015) //"Duplicatas"
oModel:GetModel("SF1TOTAIS"):SetDescription(STR0012) //"Totais"
oModel:GetModel("SE2FINANC"):SetDescription(STR0015) //"Duplicatas"
oModel:GetModel("SF1DESCON"):SetDescription(STR0013) //"Descontos/Frete/Despesas"
oModel:GetModel("SWNDETAIL"):SetDescription(STR0167) //"DI"

oModel:SetActivate({|oModel| M2M040ACT(oModel)})
oModel:SetVldActivate({|oModel| M2M040PRE(oModel)})

FstAddLKD("F1_PESSOA", {|cField| M2040CONDP(cField)	}) // Altera a consulta padrão (lookup)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040ACT

Função para ativar o model

@author Allan Constantino Bonfim
@since 06/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040ACT(oModelAct) 

Local lRet       	:= .T.
Local nOperation 	:= oModelAct:GetOperation()
Local oModelSF1 	:= oModelAct:GetModel("SF1MASTER")
Local oModelSD1 	:= oModelAct:GetModel("SD1DETAIL")
Local oModelSE2 	:= oModelAct:GetModel("SE2DETAIL")
Local oModelSWN 	:= oModelAct:GetModel("SWNDETAIL")
Local oModelFIN 	:= oModelAct:GetModel("SE2FINANC")
Local cTipo 		:= "N"
Local nX			:= 0
Local nY			:= 0
Local lVisual		:= .F.

If MaFisFound("NF")
	MaFisEnd()
EndIf


If cPaisLoc <> "BRA"
	oModelSF1:SetValue("F1_TIPO", "1")
EndIf

// Verificar campos obrigatorios na SF1
If !EMPTY(oModelSF1:GetValue("F1_TIPO")) .AND. !EMPTY(oModelSF1:GetValue("F1_PESSOA")) .AND. !IsInCallStack({"M2M040NFE"})
	Do Case
		Case oModelSF1:GetValue("F1_TIPO") == "1"
			cTipo := "N"
		Case oModelSF1:GetValue("F1_TIPO") == "2"
			cTipo := "D"
		Case oModelSF1:GetValue("F1_TIPO") == "3"
			cTipo := "C"
		Case oModelSF1:GetValue("F1_TIPO") == "4"
			cTipo := "B"			
		Case oModelSF1:GetValue("F1_TIPO") == "6"
			cTipo := "I"
		Case oModelSF1:GetValue("F1_TIPO") == "7"
			cTipo := "P"
	EndCase
	
	If !MaFisFound("NF")
		MaFisIni(oModelSF1:GetValue("F1_PESSOA"), If(oModelSF1:GetValue("F1_TIPO") $ "2|4", "C", "F"), cTipo, Nil, aRelImp,, !lVisual)
		If cPaisLoc != "BRA"
		   MaFisAlt("NF_MOEDA"	, oModelSF1:GetValue("F1_MOEDA"))
		   MaFisAlt("NF_TXMOEDA", oModelSF1:GetValue("F1_TXMOEDA"))		   
		   MaFisAlt("NF_ESPECIE", "NF ")		   		   		   
		EndIf   		
	EndIf

	DbSelectArea("SD1")
	DbSetOrder(1) //D1_FILIAL, D1_DOC, D1_SERIE, D1_PESSOA, D1_TIPO, D1_ITEM
	If SMSeek(xFilial("SD1")+oModelSF1:GetValue("F1_DOC")+oModelSF1:GetValue("F1_SERIE")+oModelSF1:GetValue("F1_PESSOA")+oModelSF1:GetValue("F1_TIPO"))
		While 	!SD1->(Eof()) .AND. xFilial("SD1") == SD1->D1_FILIAL .AND. oModelSF1:GetValue("F1_DOC") == SD1->D1_DOC .AND. ;
				oModelSF1:GetValue("F1_SERIE") == SD1->D1_SERIE .AND. oModelSF1:GetValue("F1_PESSOA") == SD1->D1_PESSOA .AND. ;
				oModelSF1:GetValue("F1_TIPO") == SD1->D1_TIPO
				
			nX ++
			MaFisIniLoad(nX)
			
			For nY := 1 To Len(aRelImp)
				If aRelImp[nY][1] == "SD1"
					MaFisLoad(aRelImp[nY][3], SD1->(FieldGet(FieldPos(aRelImp[nY][2]))), nX)
				EndIf
			Next
			
			MaFisEndLoad(nX, 2)

			MaFisAlt("NF_VALIRR", oModelSF1:GetValue("F1_IRRF"),)	
			
			SD1->(DbSkip())
		EndDo		
	EndIf

EndIf 

If nOperation == MODEL_OPERATION_VIEW

	lVisual := .T.

ElseIf nOperation == MODEL_OPERATION_INSERT

	If IsInCallStack({"M2M040NFE"}) //ProcXml
		
		If Len(aCpoSF1) > 0 .AND. Len(aCpoSD1) > 0
			IMPNFEXML(aCpoSF1, aCpoSD1)
		EndIf
		
	Else
	
		Pergunte(cPerg, .F.)
	
		If MV_PAR01 == 2 .And. !EMPTY(MV_PAR02)
			oModelSF1:LoadValue("F1_LANPAD", PADR(MV_PAR02, TamSX3("F1_LANPAD")[1]))
		EndIf

		oModelFIN:LoadValue("FIN_COND", SPACE(TamSX3("E6_CODCND")[1]))
		oModelFIN:LoadValue("FIN_DESCRI", SPACE(TamSX3("E6_DESCRI")[1]))
	
	EndIf

	oModelFIN:LoadValue("FIN_CODCAT", SPACE(TamSX3("ED_CODCAT")[1]))

ElseIf nOperation == MODEL_OPERATION_UPDATE 

	If IsInCallStack({"M2M040CAN", "ALTESPED"}) 
		oModelSD1:SetNoInsertLine(.T.)
		oModelSD1:SetNoDeleteLine(.T.)

		oModelSWN:SetNoInsertLine(.T.)
		oModelSWN:SetNoDeleteLine(.T.)

		oModelSE2:SetNoInsertLine(.T.)
		oModelSE2:SetNoDeleteLine(.T.)	
	EndIf

	lRestCan := (Type("lUseRest") != "L" .Or. lUseRest) .AND. oModelSF1:GetValue("F1_STATUS") == "2"

	If IsInCallStack({"M2M040CAN"}) .OR. lRestCan
		lVisual := .T.
		oModelSF1:LoadValue("F1_STATUS", "2")
	EndIf
		
ElseIf nOperation == MODEL_OPERATION_DELETE
	
	lVisual := .T.

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040PRE

Pré validação do Model

@author Allan Constantino Bonfim
@since 07/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040PRE(oModelAct)

Local aArea      	:= GetArea()
Local lRet       	:= .T.
Local nOperation 	:= oModelAct:GetOperation()

Local aAreaSF1

If nOperation == MODEL_OPERATION_UPDATE

	If IsInCallStack({"M2M040CAN"})// .OR. lRestCan 
		lVisual := .T.
		
		aAreaSF1 := SF1->(GetArea())		
			If !VlSpedExc("SF1", (Type("lUseRest") != "L" .Or. lUseRest))
				HELP(2, "Atenção", "O prazo de cancelamento da NFE para notas fiscais eletrônicas já expirou.", "")
				lRet := .F.
			Endif
		RestArea(aAreaSF1)
				
		If lRet .And. SF1->F1_STATUS == "2"
			HELP(2, STR0130, STR0249,"") // "Atenção", "Este documento já está cancelado"
			lRet := .F.
		EndIf

		If lRet .And. SF1->F1_ORIGLAN == "F "
			HELP(2, STR0130, STR0161, STR0157) // "Atenção", "Documento de Entrada não poderá ser cancelado pois está relacionado a um Conhec. de Frete.", "Utilize a rotina de Conhecimento de NF de Frete."
			lRet := .F.
		Endif

		If lRet .And. SF1->F1_FIMP $ "XS" //Cancelamento via rotina de NFe
			aAreaSF1 := SF1->(GetArea())
				SpedCanc("SF1")
				HELP(2, "Atenção", "Não foi possível realizar o cancelamento da NFE - F1_FIMP = "+ALLTRIM(oModelSF1:GetValue("F1_FIMP"))+".", "")
				lRet := .F.
			RestArea(aAreaSF1)				
		EndIf
		
	EndIf
		
ElseIf nOperation == MODEL_OPERATION_DELETE

	If SF1->F1_ORIGLAN == "F "
		HELP(2, STR0130, STR0160, STR0157) // "Atenção"###"Documento de Entrada relacionado a um Conhec. Frete"###"Utilize a rotina de Conhecimento de NF de Frete."
		lRet := .F.
	ElseIf SF1->F1_FORMUL == "1" .And. !Empty(SF1->F1_CHVNFE)
		HELP(2, "EXCLNF", STR0222, STR0223) // "A Nota Fiscal não pode ser excluida."###"A Nota Fiscal ja foi transmitida para o Sefaz, portanto não poderá ser excluida."
		lRet := .F.
	Endif
	
EndIf

If lRet
	If IsInCallStack({"M2M040CAN"}) .OR. nOperation == MODEL_OPERATION_DELETE// .OR. lRestCan
	
		If !Empty(SF1->F1_DTEXP)
		    HELP(2, "SINTEGRA", STR0110, STR0111) //"Esta nota fiscal ja foi exportada para Sintegra e nao podera ser alterada ou excluida."###"Verifique a nota fiscal selecionada."		
			lRet := .F.	
		ElseIf !VldFecha()
			lRet := .F.
			HELP(2, "VldFecha", "Não é possível realizar o cancelamento da nota.", "")
		Else
			aAreaSF1 := SF1->(GetArea())
				If !MaCanDelF1(SF1->(RecNo()), , .F.)
					lRet := .F.
					HELP(2, "MaCanDelF1", "Não é possível realizar o cancelamento da nota.", "")			
				EndIf
			RestArea(aAreaSF1)
		EndIf	
/*	Else
		aAreaSF1 := SF1->(GetArea())
			If !MaCanDelF1(SF1->(RecNo()), .F.)
				lRet := .F.
				HELP(2, "MaCanDelF1", "Não é possível realizar o cancelamento da nota.", "")
			EndIf
		RestArea(aAreaSF1) */		
	EndIf

	//verificar data de digitacao na inclusao / exclusao
	If lRet .AND. (nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_DELETE) .And. !ValDataEst("SD1", dDataBase(), "")
	   lRet := .F.
	   HELP(2, "ValDataEst", "Não é possível incluir / excluir a nota.", "")
	EndIf	
EndIf
	
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040POS

Pós validação do Model

@author Allan Constantino Bonfim
@since 07/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040POS(oModelAct)

Local lRet       	:= .T.
Local aArea      	:= GetArea()
Local nOperation 	:= oModelAct:GetOperation()
Local oModelSF1		:= oModelAct:GetModel("SF1MASTER")
Local oModelSD1		:= oModelAct:GetModel("SD1DETAIL")
Local oModelFIN		:= oModelAct:GetModel("SE2FINANC")
Local oModelSE2		:= oModelAct:GetModel("SE2DETAIL")
Local oModelTOT		:= oModelAct:GetModel("SF1TOTAIS")
Local oModelSWN		:= oModelAct:GetModel("SWNDETAIL")
Local nLinSD1		:= oModelSD1:GetLine()
Local nLinSE2		:= oModelSE2:GetLine()
Local cCond         := oModelFIN:GetValue("FIN_COND")
Local cForma        := oModelFIN:GetValue("FIN_FORMA")
Local lVlrZero 		:= .F.
Local nTotParc		:= 0
Local aColsTmp  	:= {}
Local aColsSDE1		:= {}
Local cItRat		:= ""
Local nX			:= 0
Local nY			:= 0
Local aAreaSF1
Local lCondNat 		:= .T.
Local nBaseDup		:= 0
Local aPedidos		:= {}
Local cMens			:= ""
Local nItemOk		:= 0
Local cChvNFDev		:= ""
Local nQtdDev		:= 0
Local nPosDev		:= 0
Local aAuxDev		:= {}
Local lExterior    	:= IIF(oModelSF1:GetValue("F1_EST") == "EX" .OR. POSICIONE("SA1", 1, oModelSF1:GetValue("F1_PESSOA"), "A1_EST") == "EX", .T., .F.)
Local dDataEnt 		:= oModelSF1:GetValue("F1_DTENTR")
Local cHoraEnt 		:= oModelSF1:GetValue("F1_HRENTR")
Local cDocAux		:= ""
Local cSerieAux		:= ""
Local lTelaNf 		:= Type("lUseRest") != "L" .Or. lUseRest
Local nGetNota
Local oDados     	:= SmRestContent()

If nOperation == MODEL_OPERATION_INSERT 

	If lRet .And. lExterior .And. oModelSF1:GetValue("F1_TIPO") <> "2"		
		If lTelaNf		
			nLinSD1 := oModelSD1:GetLine()
			
			For nX := 1 to oModelSD1:Length()
				oModelSD1:GoLine(nX)
				
				If oModelSWN:Length() < 1 .OR. EMPTY(oModelSWN:GetValue("WN_NDI"))				
					HELP(2, "EXTERIOR", STR0247, STR0248)
					lRet := .F.
					Exit
				EndIf
			Next
			
			oModelSD1:GoLine(nLinSD1)			
		Else							
			If oModelSD1:Length() <> Len(aColsSWN)
				HELP(2, "EXTERIOR", STR0247, STR0248)		
				lRet := .F.
			EndIf		
		EndIf
		
		If lRet
			If Empty(oModelSF1:GetValue("F1_INTERM")) .Or. Empty(oModelSF1:GetValue("F1_VTRANS"))
				HELP(2, "EXTERIOR", STR0263, STR0264)				
				lRet := .F.				 
			EndIf
		EndIf		
	EndIf
		
	If lRet
		If Empty(oModelSF1:GetValue("F1_ESPECIE"))
			Help(2, STR0130, STR0162, STR0095) // "Atenção"###"O Campo Espécie é de preenchimento obrigatório."###"Verifique os dados do cabecalho"
			lRet := .F.
		Endif
	Endif
	
	// se NAO for exclusao, deve validar as TES, condicao de pagamento
	// valores das duplicatas, itens e cheques	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar se algum item TES gera Duplicata para ³
		//³Validar  Campos Condicao Pagto e Natureza       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to oModelSD1:Length()	
			oModelSD1:GoLine(nX)
			
			If !oModelSD1:IsDeleted()
				If SF4->(SMSeek(xFilial("SF4")+oModelSD1:GetValue("D1_TES"))) .And. SF4->F4_DUPLIC == "1"
					lCondNat := .T.
					Exit
				Else
					lCondNat := .F.
				EndIf
			Endif	
		Next
		
		oModelSD1:GoLine(nLinSD1)
			  
		If lCondNat   // se TES Gera Duplicata Campos Cond./Natureza sao Obrigatorio
			//Base de calculo das duplicatas geradas no financeiro
			nBaseDup := Round(MaFisRet(,"NF_BASEDUP"), 2)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o Tipo de Frete do Pedido          |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If EMPTY(oModelSF1:GetValue("F1_TPFRETE"))

				For nX := 1 to oModelSD1:Length()	
					oModelSD1:GoLine(nX)
			
					If !oModelSD1:IsDeleted()
						If !EMPTY(oModelSD1:GetValue("D1_NUMPED"))
							If ASCAN(aPedidos, {|x| x == oModelSD1:GetValue("D1_NUMPED")}) == 0
								AADD(aPedidos, oModelSD1:GetValue("D1_NUMPED"))
							EndIf												
						EndIf
					Endif	
				Next
		
				oModelSD1:GoLine(nLinSD1)

				For nX := 1 to Len(aPedidos)
					dbSelectArea("SC7")
					dbSetOrder(1)  
					SMSeek(SC7->C7_FILIAL+aPedidos[nX])
					
					If EMPTY(oModelSF1:GetValue("F1_TPFRETE"))
						oModelSF1:SetValue("F1_TPFRETE", SC7->C7_TPFRETE)
					Else
						If oModelSF1:GetValue("F1_TPFRETE") <> SC7->C7_TPFRETE
							cMens := ""
							
							For nY := 1 To Len(aPedidos)
								cMens += STR0122 + ALLTRIM(aPedidos[nY]) + STR0123 + IIf(Posicione("SC7", 1, aPedidos[nY], "C7_TPFRETE") == "1", "CIF", "FOB") + "        " //"Pedido "###" Tipo de Frete: "
							Next
							
							HELP(2, "TPFRETE", STR0124, cMens) //"O Tipo do Frete dos Pedidos é diferente."
							lRet := .F.
							
							oModelSF1:SetValue("F1_TPFRETE", SPACE(LEN(SF1->F1_TPFRETE)))
							Exit
						EndIf
					EndIf
			   	Next
		   	EndIf
		   	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a condicao de pagamento.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .AND. nBaseDup > 0 .And. EMPTY(oModelFIN:GetValue("FIN_COND")) .And. oModelSF1:GetValue("F1_TIPO") <> "2"
				HELP(2, "CONDPAG", STR0053, STR0054) //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Duplicatas."   
				lRet := .F.
			EndIf
		    
			If lRet .AND. Empty(oModelFIN:GetValue("FIN_CODCAT")) .And. oModelSF1:GetValue("F1_TIPO") <> "2"
				HELP(2, "NATUREZ", STR0098, STR0099)  //"Categoria obrigatória."###"Selecione uma categoria." 
				lRet := .F.
			EndIf              
			
			// Converte o valor da base de duplicatas na moeda 1 para a moeda selecionada
			nBaseConv := xMoeda(nBaseDup, 1, val(cMoedaCor), oModelSF1:GetValue("F1_EMISSAO"))
									
			// verifica se o total das parcelas condiz com o valor do documento			
			For nX := 1 to oModelSE2:Length()	
				oModelSE2:GoLine(nX)
		
				If !oModelSE2:IsDeleted()
					If oModelSE2:GetValue("E2_VALOR") <= 0
						lVlrZero := .T.
					EndIf
					nTotParc += oModelSE2:GetValue("E2_VALOR")
				Endif	
			Next
	
			oModelSE2:GoLine(nLinSE2)
			
			If lRet
				// se o valor da base das duplicatas for maior q zero e a convertida
				// nao for, nao encontrou o fator de conversao da moeda.
				If nBaseConv <= 0 .AND. nBaseDup > 0 
					HELP(2, "VLRDUPL", STR0106 , STR0107) //"Não existe cotação para a moeda selecionada."## "Verifique se existe cotação para a moeda selecionada." 
					lRet := .F.
				ElseIf (nBaseConv > 0 .AND. lVlrZero) .And. oModelSF1:GetValue("F1_TIPO") <> "2"
					HELP(2, "VLRDUPL", STR0105, STR0104) //"Não pode existir duplicata(s) sem valor."## "Verifique o(s) valor(es) da(s) duplicata(s)."    
					lRet := .F.
				ElseIf (nBaseConv > 0 .AND. nTotParc <> nBaseConv) .And. oModelSF1:GetValue("F1_TIPO") <> "2"
					HELP(2, "VLRDUPL", STR0103 + transform(nTotParc - nBaseConv,"@E 99,999,999,999.99"), STR0104) // "A soma dos valores das duplicatas difere do total da nota em "##"Verifique o(s) valor(es) da(s) parcela(s)."
					lRet := .F.
				ElseIf SmVldForma(cForma, nBaseDup, nOperation) .And. !Empty(cForma) .And. !Empty(nBaseDup)
					lRet := !Empty(SmGetForma(cForma, cCond, nBaseDup))
				Endif
			EndIf
		EndIf	
	EndIf

	If lRet
		//Verifica se existe um item ativo para gravação da Nota
		For nX := 1 to oModelSD1:Length()	
			oModelSD1:GoLine(nX)
			
			If !oModelSD1:IsDeleted()
				nItemOk++
				oModelSD1:SetValue("D1_EMISSAO", oModelSF1:GetValue("F1_EMISSAO"))
				oModelSD1:SetValue("D1_DTDIGIT", oModelSF1:GetValue("F1_DTDIGIT"))
				cChvNFDev := oModelSD1:GetValue("D1_NFORI")
				
				If !EMPTY(cChvNFDev)	
					cChvNFDev += oModelSD1:GetValue("D1_SERIORI")
					cChvNFDev += oModelSF1:GetValue("F1_PESSOA")	
					cChvNFDev += "1"
					cChvNFDev += oModelSD1:GetValue("D1_ITEMORI")
					nQtdDev   := oModelSD1:GetValue("D1_QUANT")
				
					nPosDev := Ascan(aAuxDev,{|x| x[1] == cChvNFDev})
            		
            		If nPosDev > 0
             			aAuxDev[nPosDev,2] += nQtdDev
	            	Else
						AADD(aAuxDev, {cChvNFDev, nQtdDev})
	    	    	EndIf				
				EndIf
			Endif
		Next
		
		oModelSD1:GoLine(nLinSD1)
	
		If nItemOk == 0
			HELP(2, "NOITENS", STR0086, STR0087) //"Não é possível gravar uma nota fiscal sem itens."###"Selecione pelo menos um produto para efetuar a compra."
			lRet := .F.
		EndIf

		If lRet
			For nX := 1 TO Len(aAuxDev)	
				SD2->(dbSetOrder(1))
				If SD2->(SMSeek(xFilial("SD2")+aAuxDev[nX,1])) //cChvNFDev
			   		If SD2->(D2_QUANT - D2_QTDDEV) < aAuxDev[nX,2]			      		
			      		HELP(2, "NFDEV", STR0097, STR0096 + SD2->D2_DOC + "/" + SD2->D2_SERIE + " - " + SD2->D2_ITEM)	 //"Não é possível gravar uma nota fiscal sem itens."###"Selecione pelo menos um produto para efetuar a compra."			      					
			      		lRet := .F.
		    	  		Exit
		   			EndIf
				EndIf
			Next
		EndIf
	EndIf

	If lRet
		lRet := FValPesAti("'"+oModelSF1:GetValue("F1_PESSOA")+"'") //Verifica se o cadastro está ativo
	EndIf
	
	If lRet .And. !Empty(oModelTot:GetValue("TOT_FRETE")) .And. Empty(oModelSF1:GetValue("F1_TPFRETE"))
		Help(2, "", STR0245,STR0246)
		lRet := .F.
	EndIf
	
	If lRet
		GrvPrcTes(oModelAct)
	EndIf

	If lRet
					
		If lRet .AND. Len(aColsSDE) > 0 //Array do Rateio
			aColsTmp  := aClone(oModelSD1:aCols)
			aColsSDE1 := aClone(aColsSDE)
					
			//corrige os arrays eliminando as linhas correspondentes aos itens deletados
			CorrArrRat(@aColsTmp, @aColsSDE1)
			
			If  Len(aColsSDE) < Len(aColsTmp)
				For nX := 1 To Len(aColsTmp)					
					If aScan(aColsSDEl, {|x| x[1] == aColsTmp[nX][1]}) == 0
						cItRat += aColsTmp[nX][1] + ", "
					EndIf
				Next
			
				HELP(2, "Rateio", STR0230,STR0231 + SubStr(cItRat, 1, Len(cItRat)-2)) //Existem itens no Documento de Entrada que não possuem rateio##É necessário informar o rateio em todos os itens do Documento de Entrada.
				lRet := .F.
			EndIf
		EndIf
				
		If lRet .And. oModelSF1:GetValue("F1_DUPCRED") == "1" .And. oModelSF1:GetValue("F1_TIPO") == "2"
			HELP(2, "", STR0253, STR0254)
			lRet := .F.
		EndIf		
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste valor total da NF (MV_VALNFE)      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lTelaNf .AND. lRet .AND. GetMv("MV_VALNFE") == "1"
			lRet := M2ValTotNF(nBaseConv)
		EndIf
				
		//Se a data de saída for menor que a de emissão, erro
		If lRet .AND. !Empty(dDataEnt) .And. dDataEnt < oModelSF1:GetValue("F1_EMISSAO")
			HELP(2, "DTENTR", STR0265, STR0267)
			lRet:= .F.
		EndIf
	
		//Se a data de saída for igual a de emissão, mas a hora for menor, erro
		If lRet .And. (Empty(dDataEnt) .Or. dDataEnt == oModelSF1:GetValue("F1_EMISSAO")) ;
				.And. !Empty(StrTran(cHoraEnt, ":", "")) .And. cHoraEnt != "00:00" ;
				.And. oModelSF1:GetValue("F1_HREMIS") > cHoraEnt
			HELP(2, "HRENTR", STR0266, STR0267)
			lRet:= .F.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se usa Formulario Proprio          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet 
			If oModelSF1:GetValue("F1_FORMUL") == "2"
				If Len(Alltrim(oModelSF1:GetValue("F1_DOC"))) < 9
					HELP(2, "NUMDOC", STR0055, STR0056) //"Numero do documento invalido."###"Verifique a numero do documento informado."
					lRet := .F.
				EndIf	
			Else
				cDocAux 	:= oModelSF1:GetValue("F1_DOC")
				cSerieAux 	:= oModelSF1:GetValue("F1_SERIE")

				While (nGetNota := SmallNumLK(@cSerieAux, @cDocAux, .F., !lTelaNf)) != 1 .And. nGetNota != 0
					Sleep(100)
				EndDo
	
				If nGetNota == 1
					If Alltrim(oModelSF1:GetValue("F1_ESPECIE")) == "SPED" .And. !IsNumeric(cSerieAux)
						HELP(2, "", STR0250, STR0251) // "Não é permitido utilizar séries não numéricos para notas do tipo SPED" ### "Selecione uma série que contenham apenas números e que seja maior do que zero"
						NFeUnlock()
						lRet := .F.
					Else
						If !oModelSF1:SetValue("F1_DOC", cDocAux)
							oModelSF1:LoadValue("F1_DOC", cDocAux)
						EndIf
						
						If !oModelSF1:LoadValue("F1_SERIE", cSerieAux)
							oModelSF1:LoadValue("F1_SERIE", cSerieAux)
						EndIf
					EndIf
				Else
					lRet := .F.
					HELP(2, "NRONOTA", STR0284, STR0278)
				EndIf
			EndIf
		EndIf

		If lRet .AND. !EMPTY(oModelSF1:GetValue("F1_DOC")) .AND. !EMPTY(oModelSF1:GetValue("F1_PESSOA"))// oModelSF1:GetValue("F1_FORMUL") <> "1" .AND. !EMPTY(oModelSF1:GetValue("F1_DOC")) .AND. !EMPTY(oModelSF1:GetValue("F1_PESSOA"))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Consiste se a chave já existe.                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAreaSF1 := GetArea()
				
				DbSelectArea("SF1")
				SF1->(DbSetOrder(1)) //F1_FILIAL, F1_DOC, F1_SERIE, F1_PESSOA, F1_TIPO
				If SF1->(SMSeek(xFilial("SF1")+oModelSF1:GetValue("F1_DOC")+oModelSF1:GetValue("F1_SERIE")+oModelSF1:GetValue("F1_PESSOA")))
					HELP(2, "JAGRAVADO", STR0279, STR0280) //"Já existe registro com esta informação"###"Troque a chave principal deste registro."
					lRet := .F.
				EndIf
				
			RestArea(aAreaSF1)
		EndIf
			
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se os impostos ficaram negativos por conta do do imposto de importação ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lRet
		For nX := 1 to oModelSD1:Length()
			oModelSD1:GoLine(nX)
			
			If !oModelSD1:IsDeleted()
				If lRet .AND. (oModelSD1:GetValue("D1_BASEICM") < 0 .OR. oModelSD1:GetValue("D1_BASEPIS") < 0 .OR. oModelSD1:GetValue("D1_BASECOF") < 0)
					HELP(2, "NEGATIVO", STR0268 + oModelSD1:GetValue("D1_CODPROD") + "Item: " + oModelSD1:GetValue("D1_ITEM"), STR0269)
					lRet := .F.
					Exit
				EndIf									   	
			EndIf			
		Next
		
	EndIf

	If lRet .And. oModelSF1:GetValue("F1_TIPO") $ "124" //Se for normal, devolução ou beneficiamento, move estoque
		lRet := SmVldDtEst(oModelSF1:GetValue("F1_EMISSAO"), oModelSD1, "SD1")
	EndIf

	oModelSD1:GoLine(nLinSD1)
	
ElseIf nOperation == MODEL_OPERATION_UPDATE

	lRestCan := (Type("lUseRest") != "L" .Or. lUseRest) .AND. oModelSF1:GetValue("F1_STATUS") == "2"

	If lRestCan //Validação somente para o Cancelamento via REST	
		aAreaSF1 := SF1->(GetArea())		
			If !VlSpedExc("SF1", (Type("lUseRest") != "L" .Or. lUseRest))
				HELP(2, "Atenção", "O prazo de cancelamento da NFE para notas fiscais eletrônicas já expirou.", "")
				lRet := .F.
			Endif
		RestArea(aAreaSF1)
		
		If lRet .And. SF1->F1_STATUS == "2"
			HELP(2, STR0130, STR0249,"") // "Atenção", "Este documento já está cancelado"
			lRet := .F.
		EndIf
	
		If lRet .And. SF1->F1_ORIGLAN == "F "
			HELP(2, STR0130, STR0161, STR0157) // "Atenção", "Documento de Entrada não poderá ser cancelado pois está relacionado a um Conhec. de Frete.", "Utilize a rotina de Conhecimento de NF de Frete."
			lRet := .F.
		Endif
		
		If lRet .And. SF1->F1_FIMP $ "XS" //Cancelamento via rotina de NFe
			aAreaSF1 := SF1->(GetArea())
				If Type("lUseRest") != "L" .Or. lUseRest
					If !SpedCanc("SF1", oDados)
						HELP(2, "Atenção", "Não foi possível realizar o cancelamento da NFE - F1_FIMP = "+ALLTRIM(oModelSF1:GetValue("F1_FIMP"))+".", "")
						lRet := .F.
					EndIf
				Else
					If !SpedCanc("SF1")
						HELP(2, "Atenção", "Não foi possível realizar o cancelamento da NFE - F1_FIMP = "+ALLTRIM(oModelSF1:GetValue("F1_FIMP"))+".", "")
						lRet := .F.
					EndIf				
				EndIf
			RestArea(aAreaSF1)				
		EndIf

		If lRet
				
			If !Empty(SF1->F1_DTEXP)
			    HELP(2, "SINTEGRA", STR0110, STR0111) //"Esta nota fiscal ja foi exportada para Sintegra e nao podera ser alterada ou excluida."###"Verifique a nota fiscal selecionada."		
				lRet := .F.	
			ElseIf !VldFecha()
				lRet := .F.
				HELP(2, "VldFecha", "Não é possível realizar o cancelamento da nota.", "")
			Else
				aAreaSF1 := SF1->(GetArea())
					If !MaCanDelF1(SF1->(RecNo()), , .F.)
						lRet := .F.
						HELP(2, "MaCanDelF1", "Não é possível realizar o cancelamento da nota.", "")			
					EndIf
				RestArea(aAreaSF1)
			EndIf	
		Else
			aAreaSF1 := SF1->(GetArea())
				If !MaCanDelF1(SF1->(RecNo()), , .F.)
					lRet := .F.
					HELP(2, "MaCanDelF1", "Não é possível realizar o cancelamento da nota.", "")
				EndIf				
			RestArea(aAreaSF1)
		EndIf		
	EndIf
Endif

If nOperation == MODEL_OPERATION_INSERT
	
	If oModelSF1:GetValue("F1_FORMUL") == "1" .And. !Empty(oModelSF1:GetValue("F1_CHVNFE"))
		HELP(2, "CHVNFE", STR0195, STR0283) // "Verifique as informações da Nf-e."###"A chave da NF-e não deve ser informada quando utilizar formulário prório para a emissão da nota."
		lRet := .F.
	Endif

ElseIf nOperation == MODEL_OPERATION_UPDATE

	If oModelSF1:GetValue("F1_FORMUL") == "1" .And. oModelSF1:IsFieldUpdated("F1_CHVNFE")
		HELP(2, "CHVNFE", STR0195, STR0283) // "Verifique as informações da Nf-e."###"A chave da NF-e não deve ser informada quando utilizar formulário prório para a emissão da nota."
		lRet := .F.
	Endif

EndIf
	
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040LPRE

Pré validação da linha do Grid

@author Allan Constantino Bonfim
@since 07/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040LPRE(oModelGrid, nLine, cAction)

Local aArea      	:= GetArea()
Local lRet       	:= .T.
Local nOperation 	:= oModelGrid:GetOperation()
Local nLinAtu		:= oModelGrid:GetLine()
Local oModelAct		:= FwModelActive()
Local lIgnoreRaV 	:= (Type("pIgnoreVRa") = "L" .and. pIgnoreVRa)
Local cPed
Local cItem
Local nX			:= 0

lRestCan := (Type("lUseRest") != "L" .Or. lUseRest) .AND. oModelAct:GetValue("SF1MASTER", "F1_STATUS") == "2"

If nOperation == MODEL_OPERATION_INSERT 
	
	If !IsInCallStack({"M2M040CAN", "M2M040PED", "MVC040SelPCI"," M2M040PCSEL", "aAddItens"})  //Rotinas de seleção de pedido de compras e itens pedido de compras e cancelamento que não necessitarão de validação das linhas

		If oModelGrid:GetId() == "SD1DETAIL"
		
			If !Empty(oModelGrid:GetValue("D1_CODPROD")) .And. (cAction == 'DELETE' .or. cAction == 'UNDELETE')			
				
				If cPaisLoc == "BRA"
				
					lRet := IIF(lIgnoreRaV, .T., VldRatGrid())
					
					If lRet
					
						If !Empty(oModelGrid:GetValue("D1_NUMPED"))
							cPed 	:= oModelGrid:GetValue("D1_NUMPED")
							cItem 	:= oModelGrid:GetValue("D1_ITEMPC") 
		
							For nX := 1 To oModelGrid:Length()
								oModelGrid:GoLine(nX)
								If !oModelGrid:IsDeleted()
									If cPed == oModelGrid:GetValue("D1_NUMPED") .And. cItem == oModelGrid:GetValue("D1_ITEMPC") .And. nX <> nLinAtu 
										Help(2, "PEDIDO", STR0233) //"Já existe registro não deletado para o mesmo item de pedido referenciado neste item!"
										lRet := .F.
										Exit
									EndIf
								EndIf
							Next
							
							oModelGrid:GoLine(nLinAtu)
						EndIf
					EndIf
					
					If lRet
						If MaFisFound("NF")
							If !Empty(MaFisRet(,"NF_FRETE")) .Or. !Empty(MaFisRet(,"NF_DESPESA")) .Or. !Empty(MaFisRet(,"NF_SEGURO"))
								If Empty(oModelGrid:GetValue("D1_CODPROD"))
									lRet := .T.
								Else	
									HELP(2, "NOEXCITEM", STR0270, STR0271)
									lRet :=  .F.
								EndIf
							EndIf
						EndIf
					EndIf
		
					If lRet
						If !MaFisFound("IT", nLinAtu)
							MaFisAdd("", "", 0, 0, 0, CriaVar("SD1","D1_NFORI"), CriaVar("SD1","D1_SERIORI"),, 0, 0, 0, 0, 0)
						EndIf
						
						MaFisDel(nLinAtu, !oModelGrid:IsDeleted())
					
						If Type("bRefresh") <> "U"
							Eval(bRefresh)
						EndIf	
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Efetua o ajuste dos campos referentes ao PESO (F1_PESBRUT e F1_PESLIQ)   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						CalcPeso(3)
					EndIf
					
				Else
					
					M040DELGET(,,oModelGrid)
				
				EndIf
				
			EndIf
		
		ElseIf oModelGrid:GetId() == "SWNDETAIL"
			
			If oModelGrid:Length() > 0
				If !Empty(oModelAct:GetValue("SF1MASTER", "F1_PESSOA"))
					If !ALLTRIM(Posicione('SA1', 1, oModelAct:GetValue("SF1MASTER", "F1_PESSOA"), 'A1_EST')) == "EX"
						lRet := .F.
						HELP(2, "", "Somente em notas fiscais de importacao podera ser informado o documento de importacao", "Informe um fornecedor que seja do exterior.")
					EndIf			 
				EndIf
			EndIf
			
			//Compatibilidade para não exigir os campos chaves devido a falha no MVC
			If lRet
				oModelGrid:LoadValue("WN_PESSOA", M->F1_PESSOA)
				oModelGrid:LoadValue("WN_DOC"	, M->F1_DOC)
				oModelGrid:LoadValue("WN_SERIE"	, M->F1_SERIE)
				oModelGrid:LoadValue("WN_ITEM"	, M->D1_ITEM)	
			EndIf
						
		ElseIf oModelGrid:GetId() == "SE2DETAIL"
		
			If !IsInCallStack({"M2M040NFE"})		
				If !EMPTY(oModelGrid:GetValue("E2_VENCTO")) .AND. oModelGrid:GetValue("E2_VENCTO") < oModelAct:GetValue("SF1MASTER", "F1_EMISSAO")
					HELP(2, "VENCTO", "A data de vencimento do título não pode ser menor que a data de emissão da nota.")
					lRet := .F.
				EndIf
			
				If lRet .AND. oModelGrid:GetValue("E2_VALOR") < 0
					HELP(2, "VALOR", "O valor do título não pode ser negativo.")
					lRet := .F.
				EndIf
			EndIf
			
		EndIf
	
		oModelGrid:GoLine(nLinAtu)
	EndIf

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040LPOS

Pós validação da linha do Grid

@author Allan Constantino Bonfim
@since 07/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040LPOS(oModelGrid)

Local aArea      	:= GetArea()
Local nOperation 	:= oModelGrid:GetOperation()
Local oModelAct		:= FwModelActive()
Local lRet       	:= .T.
Local nLinAtu		:= oModelGrid:GetLine()

lRestCan 	:= (Type("lUseRest") != "L" .Or. lUseRest) .AND. oModelAct:GetValue("SF1MASTER", "F1_STATUS") == "2"

If nOperation == MODEL_OPERATION_INSERT 

	If !IsInCallStack({"M2M040CAN", "M2M040PED", "MVC040SelPCI"," M2M040PCSEL", "aAddItens"}) //Rotinas de seleção de pedido de compras e itens pedido de compras e cancelamento que não necessitarão de validação das linhas		
		If lRet
			If !oModelGrid:IsDeleted()
				lRet := FValProAti(oModelGrid:GetValue("D1_CODPROD"))
			EndIf
		EndIf
		
		If lRet
			If !oModelGrid:IsDeleted()
				If Empty(oModelGrid:GetValue("D1_TES"))
					HELP(2, "TESINV", STR0114)//Existe algum campo obrigatorio em branco     
					lRet := .F.
				EndIf
			Endif	
		EndIf
		
		If lRet	
			If !oModelGrid:IsDeleted()
				If oModelGrid:GetValue("D1_ICMSRET") < 0
					HELP(2, "ICMSRETNEG", "Valor do ICMS retido negativo","Verifique os cadastros envolvidos no cálculo de retenção do ICMS solidário" )
					lRet := .F.
				EndIf
			Endif		
		EndIf
			
					
		DbSelectArea("SF4")
		DbSetOrder(1)
		SMSeek(xFilial("SF4")+oModelGrid:GetValue("D1_TES"))

		If !oModelGrid:IsDeleted()
			If lRet .AND. oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|2|4" .And. Empty(oModelGrid:GetValue("D1_QUANT"))
				HELP(2, "QUANTITEM", STR0073, STR0074)  //"Quantidade invalida."###"Varifique a quantidade do item."
				lRet := .F.
			EndIf
	
			If lRet .AND. oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7" .And. Empty(oModelGrid:GetValue("D1_TOTAL"))
				HELP(2, "ValorTotal", STR0274, STR0275)  //"Campo Valor Total Obrigatório"
				lRet := .F.
			EndIf
	
			If lRet .AND. Empty(oModelGrid:GetValue("D1_NFORI")) .AND. oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7"
				HELP(2, "NFORIOBRIG", STR0075, STR0076) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Devolucao de Vendas."
			EndIf
				
			If lRet .AND. Empty(oModelGrid:GetValue("D1_NFORI")) .AND. (oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2" .OR. (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|4" .AND. ;
				SF4TIPOD(oModelGrid:GetValue("D1_TES")) == "D"))
				HELP(2, "NFORIOBRIG", STR0075, STR0076) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Devolucao de Vendas."
				lRet := .F.
			EndIf
	
			If lRet .And. (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|2" .And. !Empty(oModelGrid:GetValue("D1_NFORI")))
				cTesInfo	:= Posicione("SD2", 1, oModelGrid:GetValue("D1_NFORI")+oModelGrid:GetValue("D1_SERIORI"), "D2_TES")
				cTesInfo 	:= Posicione("SF4", 1, cTesInfo, "F4_PODER3")
				cTesInfo2 	:= Posicione("SF4", 1, oModelGrid:GetValue("D1_TES"), "F4_PODER3")
			
				If cTesInfo == "N" .And. cTesInfo2 != "N"
					HELP(2, "NFORIGEM", STR0236, STR0237) //"Este produto não possue controle de lote."#"Os campos lote e data de validade devem estar vazios."
					lRet := .F.
				EndIf
			
				If lRet .And. cTesInfo == "R" .And. cTesInfo2 != "D"
					HELP(2, "NFORIGEM", STR0238, STR0239) //"Este produto não possue controle de lote."#"Os campos lote e data de validade devem estar vazios."
					lRet := .F.
				EndIf
			EndIf
			
			If lRet  //Validacao do valor total(quantidade * preco unitario), considerando a moeda
		   		lRet  := IIf(!(cPaisLoc == "BRA"), M2M040VldSoma(oModelAct), .T.) 
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida documentos de Origem - por Daniel Matos - 16/05/08
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				lRet := M2M040ItDev(oModelAct)
			EndIf
			
			If lRet
				lRet := FValProAti(oModelGrid:GetValue("D1_CODPROD"))
			EndIf       
		
		   	If lRet
				lRet := FSalPoder3(oModelGrid:GetValue("D1_CODPROD"), oModelAct:GetValue("SF1MASTER", "F1_PESSOA"), oModelGrid:GetValue("D1_IDENTB6"), oModelGrid:GetValue("D1_QUANT"))
			EndIf
			
			If lRet
				If (oModelAct:GetValue("SF1MASTER", "F1_TIPO") <> "4" .And. SF4->F4_PODER3 == "R") .Or. (oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "4" .And. SF4->F4_PODER3 == "D")
					lRet := .F.		
					HELP(2, "TESPODER3", STR0136, STR0137)
				EndIf
			EndIf
			
			If oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|2|4"
				If SF4->F4_NFCRED != "1" .And. Empty(oModelGrid:GetValue("D1_PRCUNI"))
					HELP(2,"PrecoUnit",STR0272,STR0273)  //"Campo Preço Unitário Obrigatório"
					lRet := .F.
				EndIf
			EndIf
		
			If SF4->F4_NFCRED != "1" .And. Empty(oModelGrid:GetValue("D1_TOTAL"))
				HELP(2,"ValorTotal",STR0274,STR0275)  //"Campo Valor Total Obrigatório"
				lRet := .F.
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida controle de Lote - por Rafael Almedia - 03/02/09      ³
		    //³ Correções por Frasson em 25/06/2010                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .And. SF4->F4_ESTOQUE == "1"  
				If SmUseLote(oModelGrid:GetValue("D1_CODPROD")) $ "L/F"		
					lRet := SmVldDtLot("SD1", oModelGrid, oModelGrid:GetValue("D1_LOCAL"), oModelGrid:GetLine(),,, (Type("lUseRest") != "L" .Or. lUseRest))							
				ElseIf !Empty(oModelGrid:GetValue("D1_LOTE")) .Or. !Empty(oModelGrid:GetValue("D1_DTVALID")) 
					HELP(2, "CTRLLOTE", STR0234, STR0235) //"Este produto não possue controle de lote."#"Os campos lote e data de validade devem estar vazios."
					lRet := .F.			
				EndIf		
			EndIf         
		EndIf
	
		oModelGrid:GoLine(nLinAtu)
	EndIf	
		
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040END

Cancel do Model

@author Allan Constantino Bonfim
@since 07/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040END(oModelAct)

MaFisEnd()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} commit

Gravação do Model

@author Allan Constantino Bonfim
@since 07/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function commit(oModelAct)

Local lRet       	:= .T.
Local aArea			:= GetArea()
Local nOperation 	:= oModelAct:GetOperation()
Local oModelSF1		:= oModelAct:GetModel("SF1MASTER")
Local oModelSD1		:= oModelAct:GetModel("SD1DETAIL")
Local oModelSE2		:= oModelAct:GetModel("SE2DETAIL")
Local oModelFIN		:= oModelAct:GetModel("SE2FINANC")
Local oModelSWN		:= oModelAct:GetModel("SWNDETAIL")
Local nX			:= 0
Local aSaveLines 	:= FWSaveRows()
Local cSerNFEnt		:= oModelSF1:GetValue("F1_SERIE")
Local cDocNFEnt		:= oModelSF1:GetValue("F1_DOC")
Local nLinSD1		:= oModelSD1:GetLine()
Local cArquivo
Local aPedido  		:= {}
Local nTotal		:= 0
Local cPrf
Local cTabTit
Local nParcs
Local nParcela1

Private lRetGrv		:= .F.
Private cLote    	:= Posicione("SX5",1,"09COM","X5_DESCRI")

lRestCan := (Type("lUseRest") != "L" .Or. lUseRest) .AND. oModelSF1:GetValue("F1_STATUS") == "2"

MaFisWrite(1)

Begin Transaction

	If IsInCallStack({"ALTESPED"}) .OR. (nOperation == MODEL_OPERATION_UPDATE .AND. !lRestCan) 
	
		lRet := FWFormCommit(oModelAct)
				
	Else
		
		If 	oModelSF1:GetValue("F1_FORMUL") == "2" .Or. (oModelSF1:GetValue("F1_FORMUL") == "1" .And.; 
			(nOperation == MODEL_OPERATION_DELETE .Or. IsInCallStack({"M2M040CAN"}) .OR. lRestCan .Or. SmallNxtNF(@cSerNFEnt, @cDocNFEnt)))
			
			
			For nX := 1 to oModelSD1:Length()
				oModelSD1:GoLine(nX)
				If !oModelSD1:Isdeleted()					
					If !Empty(oModelSD1:GetValue("D1_NUMPED"))
						AADD(aPedido, {oModelSD1:GetValue("D1_FILPED"), oModelSD1:GetValue("D1_NUMPED")})
					EndIf
				EndIf
			Next
				
			oModelSD1:GoLine(nLinSD1)
			
			If IsInCallStack({"M2M040CAN"}) .OR. lRestCan //Cancelar
			
				If MaCanDelF1(SF1->(RecNo()), , .F.)
	
					//Nota fiscal de devolucao trata titulo NCC
					If SF1->F1_TIPO == "2"  //Devolucao
						M2M040E1(oModelAct, 2, aRecSE1)
					EndIf			
					
					//Inplementação para controle do NSU - por Daniel Matos - 05/06/08
					//Dialog para digitar a observação	
					If cPaisLoc == "BRA" .And. nOperation == MODEL_OPERATION_DELETE .And. GetMV("Mv_Estado") == "SC"
						DlgNSUMot(SF1->F1_SERIE+SF1->F1_DOC)
					EndIf	
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Apaga o arquivo de Livros Fiscais (SF3)                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaFisAtuSF3(3, "E", SF1->(RecNo()))
					MaAtuSB6("SD1", 2, .F.)	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Apaga Lançamentos Contábeis                                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("SF1")
					CTB_Del()
					
					For nX := 1 To Len(aRecSE1)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Estorno dos titulos financeiros                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("SE1")
						dbGoto(aRecSE1[nX])	
				
						DelRatSDE(E1_NUM+E1_SERIE+E1_PESSOA+E1_TIPO+DTOS(E1_EMISSAO))
				
						RecLock("SE1",.F.)
							dbDelete()
						MsUnlock()
					Next			
				
				EndIf
		
				lRet := FWFormCommit(oModelAct,, {|oModel, cID, cAlias| M40POSGRV(oModel, cID, cAlias)})
				
			ElseIf nOperation == MODEL_OPERATION_INSERT

				If Empty(oModelSF1:GetValue("F1_DTDIGIT"))
					oModelSF1:LoadValue("F1_DTDIGIT", dDataBase())
				EndIf
				oModelSF1:LoadValue("F1_STATUS", "1")
				oModelSF1:LoadValue("F1_HORA"	, Left(Time(), 5))	
				oModelSF1:LoadValue("F1_COND"	, oModelFin:GetValue("FIN_COND"))				
		
				If cPaisLoc <> "BRA"
					oModelSF1:LoadValue("F1_TIPO"	, "1")
					oModelSF1:LoadValue("F1_ESPECIE", "NF")
				EndIf
								
				For nX := 1 to oModelSD1:Length()
					oModelSD1:GoLine(nX)
					If !oModelSD1:Isdeleted()
						If EMPTY(oModelSD1:GetValue("D1_CODCAT"))
							oModelSD1:SetValue("D1_CODCAT", oModelFin:GetValue("FIN_CODCAT"))									
						EndIf					
					EndIf
				Next
				
				oModelSD1:GoLine(nLinSD1)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisSetLv(.T.) // executa a funcao de livros fiscais
				
				If oModelSF1:GetValue("F1_TIPO") == "2" .And. GetMv("MV_ESTCOMI") <> 0 .And. (nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_DELETE) 
					M130EstCom(nOperation == MODEL_OPERATION_INSERT, oModelSD1:aCols, oModelSD1:aHeader, oModelSF1:GetValue("F1_DOC"), oModelSF1:GetValue("F1_SERIE"), oModelSF1:GetValue("F1_PESSOA"))// Faz o estorno das comissões do titulo original
				EndIf
				
				//Atualiza as informações para gravação do DI
				M2M040GDI(oModelAct)
				lRet := FWFormCommit(oModelAct,, {|oModel, cID, cAlias| M40POSGRV(oModel, cID, cAlias)})

				RecLock("SF1", .F.)
					//Atualiza Cabeçalho	
					MaFisWrite(2, "SF1", Nil)
				SF1->(MsUnlock())	
				
				//Nota fiscal de devolucao trata titulo NCC
				If SF1->F1_TIPO == "2"  //Devolucao
					M2M040E1(oModelAct, 1, aRecSE1)
				ElseIf FormaPg() != 0
					nParcs := 0
					For nx := 1 to oModelSE2:GetQTDLine()
						If !oModelSE2:IsDeleted() .And. oModelSE2:GetValue("E2_VALOR") > 0
							If Empty(nParcela1)
								nParcela1 := nX
							EndIf
							//Contando parcelas
							nParcs++
						EndIf
					Next nx
					If nParcs > 1
						//Gravação de título de cabeçalho
						cTabTit := IIF(SF1->F1_DUPCRED == "1","SE1", "SE2")
						cPrf    := FPrefix(cTabTit) + "_"
						dbSelectArea(cTabTit)
						RecLock(cTabTit,.T.)
						SmField(cPrf + "FILIAL", xFilial("SE1"))
						SmField(cPrf + "SERIE", SF1->F1_SERIE)
						SmField(cPrf + "NUM", SF1->F1_DOC)
						SmField(cPrf + "CODCAT", oModelFin:GetValue("FIN_CODCAT"))
						SmField(cPrf + "EMISSAO", SF1->F1_EMISSAO)
						SmField(cPrf + "PESSOA", SF1->F1_PESSOA)
						SmField(cPrf + "NOME", Posicione("SA1", 1, SF1->F1_PESSOA, "A1_NOME"))
						SmField(cPrf + "MOEDA", cMoedaCor)
						SmField(cPrf + "PARCELA", "")
						SmField(cPrf + "VENCTO", oModelSE2:GetValue("E2_VENCTO", nParcela1))
						SmField(cPrf + "VENCORI", SmField(cPrf + "VENCTO"))
						SmField(cPrf + "VENCREA", oModelSE2:GetValue("E2_VENCREA", nParcela1))
						SmField(cPrf + "VALOR", SF1->F1_BASEDUP)
						SmField(cPrf + "SALDO", 0)
						SmField(cPrf + "DESCRI", oModelSE2:GetValue("E2_DESCRI", nParcela1))
						SmField(cPrf + "TIPO", "2")
						SmField(cPrf + "ORIGEM", "SM2M040")
						SmField(cPrf + "DTDIGIT", dDataBase())
						SmField(cPrf + "FILORIG", cFilAnt)
						SmField(cPrf + "FLUXO", "1")
						SmField(cPrf + "IMPST", SF1->F1_ICMSRET)
						SmField(cPrf + "IMPIPI", SF1->F1_VALIPI)
						SmField(cPrf + "TOTPARC", nParcs)
						SmField(cPrf + "COND", SF1->F1_COND)
						SmField(cPrf + "CNAB", "2")
						SmField(cPrf + "PARCTOT", nParcs)
						SmField(cPrf + "FORMAPG", SF1->F1_FORMAPG)
						SmField(cPrf + "OPERPG", SF1->F1_OPERPG)
						SmField(cPrf + "BANDCA", SF1->F1_BANDCA)
						If Type("aColsSDE") <> "U" .and. Type("aHeadSDE") <> "U"
							If IsRateio(aColsSDE, aHeadSDE)
								SmField(cPrf + "RATEIO", "S")
							EndIf
						EndIf
						MsUnlock()
					EndIf
				EndIf
				
				// Atualiza o cadastro de produto
				dbSelectArea("SB1")
				dbSetOrder(1)
				AtuCadPrd()
								
				nHdlPrv := HeadProva(cLote, "SM2M040", cUsuario(), @cArquivo)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Envia para Lan‡amento Contabil 						³
				//³ por Daniel A.M. Moreira em 04/12/08         		³	
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(SF1->F1_LANPAD)
					nTotal += DetProva(nHdlPrv, SF1->F1_LANPAD, "SM2M040", cLote,,,,,,,,,,, "SF1")
				EndIf
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Geração da Ordem de Serviço a partir do documento   ³
				//³ de entrada.por Daniel A.M. Moreira em 04/12/08         		³	
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lGerOs
					SmIncOs(cCliente, @cNumOS, aIteOS)
					dbSelectArea("SF1")
					
					RecLock("SF1",.F.)
						SF1->F1_NUMOS := cNumOs
					MsUnlock()
				EndIf
		
				RodaProva(nHdlPrv, nTotal)
				CTB_Incl(cArquivo, nHdlPrv, 3, cLote, .T., .F.,,,,,,, "COM")
	
				//Inplementação para controle do NSU - por Daniel Matos - 05/06/08
				//Grava tabela SD9 e SF1/SF2
				If cPaisLoc == "BRA" .And. GetMV("Mv_Estado") == "SC"
					FSD9Grv(SF1->F1_DOC, SF1->F1_SERIE, "SF1")
				EndIf
				//ADALTON
				MaAtuSB6("SD1", 1, .F.)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravacao do Fiscal                                                      ³
				//³por Daniel Matos (20/08/2008)                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisReprocess()
				MaFisAtuSF3(1, "E", SF1->(RecNo()), "SF1")	
					
			ElseIf nOperation == MODEL_OPERATION_DELETE
	
				lRet := FWFormCommit(oModelAct,, {|oModel, cID, cAlias| M40POSGRV(oModel, cID, cAlias)})
				
				//Nota fiscal de devolucao trata titulo NCC
				If SF1->F1_TIPO == "2"  //Devolucao
					M2M040E1(oModelAct, 2, aRecSE1)
				EndIf			
				
				For nX := 1 To Len(aRecSE1)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Estorno dos titulos financeiros                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("SE1")
					dbGoto(aRecSE1[nX])	
			
					DelRatSDE(E1_NUM+E1_SERIE+E1_PESSOA+E1_TIPO+DTOS(E1_EMISSAO))
			
					RecLock("SE1",.F.)
						dbDelete()
					MsUnlock()
				Next
				
				// Tratamendo do Rateio por Centro de Custo - Exclusao
				cChave := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO+DToS(SF1->F1_EMISSAO)+"SM2M040   "+Iif(Len(Alltrim(xFilial("SF1"))) == 4, xFilial("SF1"), "")
				nChave := Len(cChave)
				dbSelectArea("SDE")
				dbSetOrder(4)
				SMSeek(xFilial("SDE")+cChave)
				While 	!SDE->(Eof()) .And. xFilial("SDE") == SDE->DE_Filial .And.;
						cChave	== SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+"SM2M040   "+Iif(Len(Alltrim(xFilial("SF1"))) == 4, DE_FILORIG, ""))
					RecLock("SDE", .F., .T.)
						dbDelete()
					MsUnLock()
					dbSkip()
				EndDo
			
			   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apaga o arquivo de Livros Fiscais (SF3)                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisAtuSF3(2, "E", SF1->(RecNo()))
				
				MaAtuSB6("SD1", 2, .F.)
				
				dbSelectArea("SF1")
				CTB_Del()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apaga Ordem de Serviço                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(SF1->F1_NUMOS)
					SmDelOS(SF1->F1_NUMOS)
				EndIf
				
				//Inplementação para controle do NSU - por Daniel Matos - 05/06/08
				//Dialog para digitar a observação	
				If cPaisLoc == "BRA" .And. GetMV("Mv_Estado") == "SC"
					DlgNSUMot(SF1->F1_SERIE+SF1->F1_DOC)
				EndIf
				
			EndIf						
		EndIf
		
		If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_DELETE
			If GetMv("MV_CUSTENT") == "2"
						
				If SF1->F1_TIPO $ "3"
	
					For nX := 1 to oModelSD1:Length()
						oModelSD1:GoLine(nX)
						If !oModelSD1:Isdeleted()					
							cDocOri := oModelSD1:GetValue("D1_NFORI")
							cSerOri := oModelSD1:GetValue("D1_SERIORI")	
							cItemOri:= oModelSD1:GetValue("D1_ITEMORI")
							cDoc    := SF1->F1_DOC
							cSerie  := SF1->F1_SERIE
							cFornec := SF1->F1_PESSOA								
	
							If nOperation == MODEL_OPERATION_INSERT
								cChave := SF1->F1_FILIAL + cDocOri + cSerOri + cFornec + "1" //passa dados da origem para calcular o custo do complemento
							Else
								cChave := SF1->F1_FILIAL + cDocOri + cSerOri + cFornec + "1" + cItemOri
							EndIf
							
							Processa({ |lEnd| M2M200Proc(cChave)})
		
						EndIf
					Next
						
					oModelSD1:GoLine(nLinSD1)
				Else
					cChave := SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO)
					Processa({ |lEnd| M2M200Proc(cChave)})
				EndIf
			EndIf 
			
			NFEGrvRat(oModelFIN:GetValue("FIN_CODCAT")) // Grava o Rateio por Centro de Custo
			
		EndIf
				
		// A função Pergunte abaixo se faz necessario pois pode haver a carga da variavel MV_PAR02 em outra tela
		// Ao definir novamente, evita-se erro ao relacionado ao campo F1_LANPAD
		CreateSX1(aPerg)
		Pergunte(cPerg, .F.)

		If nOperation == MODEL_OPERATION_INSERT .And. MV_PAR03 == 2 .And. SF1->F1_TIPO == "1"
			M3M320Auto()//Faz o calculo automatico do custo de reposição
		EndIf
		
		If SF1->F1_FORMUL == "1" .And. (nOperation == MODEL_OPERATION_INSERT .Or. IsInCallStack({"M2M040CAN"}) .OR. lRestCan) .And. SF1->F1_FIMP != "D"
			SF1->(NfeUtilEnv({{Recno(), F1_SERIE, F1_DOC}}, "SF1",, .T., "SM2M040"))
		EndIf
		
		SetKey(VK_F12, {|| M2M040Prg(cPerg)})
		aColsSDE := {}
	
	EndIf		
	
End Transaction

If lRetGrv
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

MaFisEnd()  

StatusPC(aPedido)

FWRestRows(aSaveLines)

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M40POSGRV

Pos Gravação do Submodelo do Model

@author Allan Constantino Bonfim
@since 07/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC FUNCTION M40POSGRV (oModelGrid, cID, cAlias)
Local aArea			:= GetArea()
Local lRet 			:= .T.
Local nOperation 	:= oModelGrid:GetOperation()
Local cProxNum		:= ""

If cAlias == "SD1" .Or. cID == "SD1DETAIL"

	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE		
		
		If IsInCallStack({"M2M040CAN"}) .OR. lRestCan
			
			lRetGrv := M2M040AvalNF(2, "SD1") .Or. lRetGrv
		
		ElseIf !oModelGrid:IsDeleted()
			If nOperation == MODEL_OPERATION_UPDATE				
				lRetGrv := M2M040AvalNF(2, "SD1") .Or. lRetGrv
			EndIf
				
			If SF1->F1_TIPO $ "1|4"				
				If SF4TIPOD(SD1->D1_TES) != "D"
		    		SD1->D1_IDENTB6 := SD1->D1_NUMSEQ
 			   	Else
					DbSelectArea("SD2")
	 				DbSetOrder(2) //D2_FILIAL, D2_CODPROD, D2_DOC, D2_SERIE, D2_PESSOA, D2_ITEM
 					If SMSeek(xFilial("SD2")+SD1->D1_CODPROD+SD1->D1_NFORI+SD1->D1_SERIORI+SF1->F1_PESSOA+SD1->D1_ITEMORI)
						SD1->D1_IDENTB6 := SD2->D2_IDENTB6
					EndIf	 			
				Endif
	 		EndIf

			If nOperation == MODEL_OPERATION_INSERT					
				If EMPTY(SD1->D1_NUMSEQ) .OR. EMPTY(SD1->D1_IDENTB6)
					cProxNum := ProxNum()
					
					SD1->D1_NUMSEQ	:= cProxNum
					SD1->D1_IDENTB6	:= cProxNum
				EndIf

				If EMPTY(SD1->D1_DTDIGIT)
					SD1->D1_DTDIGIT  	:= SF1->F1_DTDIGIT
				EndIf
				If EMPTY(SD1->D1_EMISSAO)
					SD1->D1_EMISSAO := SF1->F1_EMISSAO
				EndIf
			EndIf
	 					 		
			MaFisWrite(2, "SD1", oModelGrid:GetLine())
			lRetGrv := M2M040AvalNF(1, "SD1") .Or. lRetGrv		 	
		Else
			lRetGrv := M2M040AvalNF(2, "SD1") .Or. lRetGrv
			lRetGrv := M2M040AvalNF(3, "SD1") .Or. lRetGrv
		EndIf
		
	ElseIf nOperation == MODEL_OPERATION_DELETE
		
		// Se o documento de entrada já tiver sido cancelado, nao processar 
		If SF1->F1_STATUS <> "2"
			lRetGrv := M2M040AvalNF(2,"SD1") .Or. lRetGrv
			lRetGrv := M2M040AvalNF(3,"SD1") .Or. lRetGrv
		Endif
			
	EndIf
			
ElseIf cAlias == "SE2" .OR. cID == "SE2DETAIL"
	
	If nOperation == MODEL_OPERATION_DELETE .OR. IsInCallStack({"M2M040CAN"}) .OR. lRestCan 
		DelRatSDE(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DTOS(E2_EMISSAO))
	EndIf

EndIf


RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DEFSTRUTOT

Estrutura auxiliar para o model Totais

@author Allan Constantino Bonfim
@since 05/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DEFSTRUTOT(nOpcDef)

Local aArea    	:= GetArea()
Local bValid   	:= {||}
Local bWhen    	:= {||}
Local bRelac  	:= {||}

Default nOpcDef	:= 1

If nOpcDef == 1
	oStruct := FWFormModelStruct():New()
	
	bValid :=  bValid := {|A,B,C,D| FwInitCpo(A,B,C), lRetorno := .T., FwCloseCpo(A, B, C, lRetorno), lRetorno}
	bWhen  :=  Nil
	
	oStruct:AddField( ;
		STR0016		      	, ;              // [01] Titulo do campo //"Mercadorias"
		STR0016		      	, ;              // [02] ToolTip do campo //"Mercadorias"
		"TOT_VALMER"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
		STR0019		  	  	, ;              // [01] Titulo do campo //"Despesas"
		STR0019		   		, ;              // [02] ToolTip do campo //"Despesas"
		"TOT_DESPES"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
		
	oStruct:AddField( ;
		STR0018		      	, ;              // [01] Titulo do campo //"Frete"
		STR0018     	 	, ;              // [02] ToolTip do campo //"Frete"
		"TOT_FRETE"			, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual

	oStruct:AddField( ;
		"Impostos (+)"    	, ;              // [01] Titulo do campo
		"Impostos (+)"   	, ;              // [02] ToolTip do campo
		"TOT_IMPOST"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual

	oStruct:AddField( ;
		STR0017		    	, ;              // [01] Titulo do campo //"Descontos"
		STR0017			   	, ;              // [02] ToolTip do campo //"Descontos"
		"TOT_VALDES"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
		STR0117  			, ;              // [01] Titulo do campo //"Descontado IRRF"
		STR0117			  	, ;              // [02] ToolTip do campo //"Descontado IRRF"
		"TOT_VALDIR"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
		STR0020			  	, ;              // [01] Titulo do campo //"Total da Nota"
		STR0020			  	, ;              // [02] ToolTip do campo //"Total da Nota"
		"TOT_NOTA"			, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual

ElseIf nOpcDef == 2

	oStruct   := FWFormViewStruct():New()

	bValid := &('{|| Nil}')
	bRelac := &('{|| Nil}')

	oStruct:AddField( ;
		"TOT_VALMER"	       	, ;              // [01] Campo
		"01"                   	, ;              // [02] Ordem
		STR0016		 	       	, ;              // [03] Titulo //"Mercadorias"
		STR0016					, ;              // [04] Descricao //"Mercadorias"
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_DESPES"           	, ;              // [01] Campo
		"02"                   	, ;              // [02] Ordem
		STR0019			      	, ;              // [03] Titulo //"Despesas"
		STR0019					, ;              // [04] Descricao //"Despesas"
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_FRETE"	           	, ;              // [01] Campo
		"03"                   	, ;              // [02] Ordem
		STR0018		  	      	, ;              // [03] Titulo //"Frete"
		STR0018					, ;              // [04] Descricao //"Frete"
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_IMPOST"          	, ;              // [01] Campo
		"04"                   	, ;              // [02] Ordem
		"Imposto (+)" 	      	, ;              // [03] Titulo
		"Imposto (+)"			, ;              // [04] Descricao
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual


	oStruct:AddField( ;
		"TOT_VALDES"        	, ;              // [01] Campo
		"05"                   	, ;              // [02] Ordem
		STR0017			 	   	, ;              // [03] Titulo //"Descontos"
		STR0017					, ;              // [04] Descricao //"Descontos"
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_VALDIR"  	       	, ;              // [01] Campo
		"06"                   	, ;              // [02] Ordem
		STR0117			 	   	, ;              // [03] Titulo //"Descontado IRRF"
		STR0117					, ;              // [04] Descricao //"Descontado IRRF"
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_NOTA"  	       	, ;              // [01] Campo
		"07"                   	, ;              // [02] Ordem
		STR0020				   	, ;              // [03] Titulo //"Total da Nota" 
		STR0020					, ;              // [04] Descricao //"Total da Nota" 
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual
	
EndIf
								
RestArea(aArea)

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DEFSTRUDESC

Estrutura auxiliar para o model Descontos (Descontos/Fretes/Despesas)

@author Allan Constantino Bonfim
@since 05/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DEFSTRUDESC(nOpcDef)

Local aArea    := GetArea()
Local bValid   := {||}
Local bWhen    := {||}
Local bRelac   := {||}

Default nOpcDef	:= 1

If nOpcDef == 1

	oStruct := FWFormModelStruct():New()	
		
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_VALDES) .And. FVALDESC() .And. M2M040VFOLD("NF_DESCONTO", M->DES_VALDES, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
		
	bWhen  :=  Nil
	oStruct:AddField( ;
		STR0021		      	, ;              // [01] Titulo do campo //"Descontos"
		STR0021 	     	, ;              // [02] ToolTip do campo //"Descontos"
		"DES_VALDES"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual

	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_DESPOU) .And. M2M040VFOLD("NF_OUTDESP", M->DES_DESPOU, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
	
	oStruct:AddField( ;
		STR0276     	 	, ;              // [01] Titulo do campo //"Despesas não incidentes"
		STR0276 	     	, ;              // [02] ToolTip do campo //"Despesas não incidentes"
		"DES_DESPOU"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_FRETE) .And. M2M040VFOLD("NF_FRETE", M->DES_FRETE, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
	
	oStruct:AddField( ;
		STR0018     	 	, ;              // [01] Titulo do campo //"Frete"
		STR0018 	     	, ;              // [02] ToolTip do campo //"Frete"
		"DES_FRETE"			, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_DESPES) .And. M2M040VFOLD("NF_DESPESA", M->DES_DESPES, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
	
	oStruct:AddField( ;
		STR0019  	 	 	, ;              // [01] Titulo do campo //"Despesas"
		STR0019   			, ;              // [02] ToolTip do campo //"Despesas"
		"DES_DESPES"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual

	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_SEGURO) .And. M2M040VFOLD("NF_SEGURO", M->DES_SEGURO, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
	
	oStruct:AddField( ;
		STR0293  	 	 	, ;              // [01] Titulo do campo //"Seguro"
		STR0293   			, ;              // [02] ToolTip do campo //"Seguro"
		"DES_SEGURO"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := Positivo(M->DES_TOTDES), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
		
	oStruct:AddField( ;
		STR0022					, ;              // [01] Titulo do campo //"Total (Frete+Despesas)"
		STR0022					, ;              // [02] ToolTip do campo //"Total (Frete+Despesas)"
		"DES_TOTDES"			, ;              // [03] Id do Field
		"N"            	 	   	, ;              // [04] Tipo do campo
		14             			, ;              // [05] Tamanho do campo
		2               	   	, ;              // [06] Decimal do campo
		bValid             		, ;              // [07] Code-block de validação do campo
		Nil               		, ;              // [08] Code-block de validação When do campo
		Nil                		, ;              // [09] Lista de valores permitido do campo
		.F.                		, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                		, ;              // [11] Code-block de inicializacao do campo
		Nil                		, ;              // [12] Indica se trata-se de um campo chave
		.T.                		, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          			                 // [14] Indica se o campo é virtual

	oStruct:AddTrigger("DES_FRETE"	, "DES_TOTDES", {|oModel| .T.}, {|oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_DESPOU") + oModel:GetValue("DES_SEGURO")})
	oStruct:AddTrigger("DES_DESPES"	, "DES_TOTDES", {|oModel| .T.}, {|oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_DESPOU") + oModel:GetValue("DES_SEGURO")})
	oStruct:AddTrigger("DES_DESPOU"	, "DES_TOTDES", {|oModel| .T.}, {|oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_DESPOU") + oModel:GetValue("DES_SEGURO")})
	oStruct:AddTrigger("DES_SEGURO"	, "DES_TOTDES", {|oModel| .T.}, {|oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_DESPOU") + oModel:GetValue("DES_SEGURO")})
Else

	oStruct   := FWFormViewStruct():New()

	bValid := &('{|| Nil}')
	bRelac := &('{|| Nil}')
	
	oStruct:AddField( ;
		"DES_VALDES"           	, ;              // [01] Campo
		"01"                   	, ;              // [02] Ordem
		STR0021             	, ;              // [03] Titulo //"Descontos"
		STR0021		 			, ;              // [04] Descricao //"Descontos"
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual	

	oStruct:AddField( ;
		"DES_DESPOU"           	, ;              // [01] Campo
		"02"                   	, ;              // [02] Ordem
		STR0276             	, ;              // [03] Titulo //"Despesas não incidentes"
		STR0276		 			, ;              // [04] Descricao //"Despesas não incidentes"
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                     // [16] Virtual	

	oStruct:AddField( ;
		"DES_FRETE"           	, ;              // [01] Campo
		"03"                   	, ;              // [02] Ordem
		STR0018     	       	, ;              // [03] Titulo //"Frete"
		STR0018 				, ;              // [04] Descricao //"Frete"
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                     // [16] Virtual	

	oStruct:AddField( ;
		"DES_DESPES"           	, ;              // [01] Campo
		"04"                   	, ;              // [02] Ordem
		STR0019     	       	, ;              // [03] Titulo //"Despesas"
		STR0019 				, ;              // [04] Descricao //"Despesas"
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual	

	oStruct:AddField( ;
		"DES_SEGURO"           	, ;              // [01] Campo
		"05"                   	, ;              // [02] Ordem
		STR0293     	       	, ;              // [03] Titulo //"Seguro"
		STR0293 				, ;              // [04] Descricao //"Seguro"
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual	

	oStruct:AddField( ;
		"DES_TOTDES"	       	, ;              // [01] Campo
		"06"                   	, ;              // [02] Ordem
		STR0022					, ;              // [03] Titulo //"Total (Frete+Despesas)"
		STR0022					, ;              // [04] Descricao //"Total (Frete+Despesas)"
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual
		
EndIf

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DEFSTRUFIN

Estrutura auxiliar para o model Duplicatas (Duplicatas)

@author Allan Constantino Bonfim
@since 05/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DEFSTRUFIN(nOpcDef)
Local aArea    := GetArea()
Local bValid   := {||}
Local bWhen    := {||}
Local bRelac   := {||}
Local aCombo   := {}
Local oStruct

Default nOpcDef	:= 1

Pergunte("M4M010", .F.)

If nOpcDef == 1
	oStruct := DefStrModF("SF1", "SD1")
Else
	oStruct := DefStrVieF( "SF1" )
EndIf

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} LOADTOTAIS

Load do model Totais (SF1TOTAIS)

@author Allan Constantino Bonfim
@since 05/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LOADTOTAIS()

Local aArea		:= GetArea()
Local aRet 		:= {}
Local nValMerc	:= 0
Local nValDesp	:= 0
Local nValFrete	:= 0
Local nValDesc	:= 0
Local nValNota	:= 0
Local nValIRRF	:= 0
Local nTotIRRF	:= 0
Local nTotSegu	:= 0

nValMerc	:= SF1->F1_VALMERC
nValDesp	:= SF1->F1_DESPESA
nValFrete	:= SF1->F1_FRETE
nValDesc	:= SF1->F1_VALDESC			
nValNota 	:= SF1->F1_VALBRUT
nValIRRF 	:= SF1->F1_IRRF
nTotSegu 	:= SF1->F1_SEGURO
						
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"		
	//Apenas subtrai do campo informativo de IRRF se não tiver sido retido do total da nota ainda
	nTotIRRF	:= nValNota - IIF(nValIRRF == 0 .OR. ISIRRRET(), 0, nValIRRF)   	
EndIf

aRet := {{nValMerc, nValDesp, nValFrete, nValDesc, nTotIRRF, nTotSegu, nValNota}, SF1->(Recno())}    
						
RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LOADDESCON

Load do model SF1DESCON

@author Allan Constantino Bonfim
@since 05/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LOADDESCON()

Local aRet 		:= {}
Local nValDesc	:= 0
Local nValFrete	:= 0
Local nValDesp	:= 0
Local nValDesOu	:= 0
Local nTotDesp	:= 0
Local nValSeg   := 0

nValDesp	:= SF1->F1_DESPESA
nValFrete	:= SF1->F1_FRETE
nValDesc	:= SF1->F1_VALDESC
nValDesOu	:= SF1->F1_OUTDESP
nValSeg		:= SF1->F1_SEGURO
		
nTotDesp	:= nValFrete + nValDesp + nValDesOu + nValSeg

aRet   := {{nValDesc, nValDesOu, nValFrete, nValDesp, nValSeg, nTotDesp}, SF1->(Recno())}
						
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LOADFINANC

Load do model SE2FINANC

@author Allan Constantino Bonfim
@since 05/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LOADFINANC()

Local aArea    	:= GetArea()
Local aRet 		:= {}
Local cDescri 	:= ""
Local cCodCat  	:= ""
Local cMoeda  	:= ""
Local dPriVenc

DBSelectArea("SE6")
DbSetOrder(1) //E6_FILIAL, E6_CODCND

If SE6->(SMSeek(xFilial("SE6")+SF1->F1_COND))
	cDescri := SE6->E6_DESCRI
EndIf

DbSelectArea("SE2")
DbSetOrder(17) //E2_FILIAL, E2_NUM, E2_SERIE, E2_PESSOA, E2_TIPO, E2_PARCELA

If SE2->(SMSeek(xFilial("SE2")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+"1"))	
	cCodCat    := SE2->E2_CODCAT
	cMoeda     := SE2->E2_MOEDA
	dPriVenc   := SE2->E2_VENCTO
EndIf

aRet   := {{	SF1->F1_FORMAPG,;
				SF1->F1_COND,;
				cDescri,;
				cCodCat,;
				cMoeda,;
				dPriVenc,;
				SF1->F1_BANDCA,;
				SF1->F1_OPERPG}, SE2->(Recno())}

RestArea(aArea)
						
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} IMPOSTOS

Folder Impostos

@author Allan Constantino Bonfim
@since 05/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IMPOSTOS(oDlg)

Local oView 	 		:= FWViewActive()
Local oModel 	 		:= oView:GetModel()
Local oModelSD1  		:= oModel:GetModel("SD1DETAIL")
Local nOperation 		:= oModel:GetOperation()
Local l010Visual 		:= nOperation == MODEL_OPERATION_VIEW .OR. nOperation == MODEL_OPERATION_DELETE .OR. IsInCallStack({"M2M040CAN", "ALTESPED"}) .OR. lRestCan 

Private bListRefresh	:= {|| (MaFisToCols(oModelSD1:aHeader, oModelSD1:aCols,,"MT100")), oView:Refresh()}	// Carrega os valores da Funcao fiscal e executa o Refresh

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(, .F., 460)

aObjects := {}

AAdd(aObjects, {120, 86,.T. ,.F.})
AAdd(aObjects, { 90, 93,.T. ,.T.})
AAdd(aObjects, {  0, 75,.T. ,.F.})

aInfo	:= {aSize[1], aSize[2], aSize[3], aSize[4], 3, 3}
aPosObj	:= MsObjSize(aInfo, aObjects)

aPosGet := MsObjGetPos(aSize[3] - aSize[1], 310,;
		{{5, 70, 160, 205, 295},;
		{6, 34, 200, 215},;
		{6, 34, 80, 113, 160, 175},;
		{6, 34, 245, 268, 260},;
		{11, 50, 150, 190},;
		{273, 130, 190, 293, 205}})
		
MaFisRodape(1, oDlg,, {5, 4, (aPosObj[1,4] - aPosObj[1,2]) - 10, 53}, bListRefresh, l010Visual)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ISIRRRET

Retorna se o imposto de renda já foi retido do total do pedido

@author Felipe Leno
@since 15/08/2012
/*/
//-------------------------------------------------------------------	
Static Function ISIRRRET(oModelAct)

Local aArea 		:= GetArea()
Local aAreaSF4 		:= SF4->(GetArea())
Local cCodTes		:= ""
Local nI			:= 0
Local lRet			:= .F.
Local oModelGrid
Local nLinAtu

Default oModelAct	:= FwModelActive()

oModelGrid	:= oModelAct:GetModel("SD1DETAIL")
nLinAtu		:= oModelGrid:GetLine()

DBSelectArea("SF4")
SF4->(DbSetOrder(1))

For nI := 1 to oModelGrid:Length()
	oModelGrid:GoLine(nI)
	
	//Verifica o código da TES do produto
	cCodTes := oModelGrid:GetValue("D1_TES")
	If SF4->(SMSeek(xFilial("SF4")+cCodTes))
		//Verifica se há calculo de IR, se houver, valida se retem no total
		If(SF4->F4_CALCIRR == "1") //Se calcula IRR
			If(SF4->F4_RETIRR == "1") //Se retem IRR
				lRet := GetMv("MV_TIPORET") == "1"
			EndIf
			Exit
		EndIf
	EndIf							
Next
			
oModelGrid:GoLine(nLinAtu)

RestArea(aAreaSF4)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF

Definição da View do Documento de Entrada

@author Allan Constantino Bonfim
@since 14/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VIEWDEF()

Local oModel	:= ModelDef("SM2M040")
Local aCpoSE2	:= {"E2_NUM", "E2_SERIE", "E2_PARCELA", "E2_VENCTO", "E2_VALOR", "E2_DESCRI"}
Local aCposEnc  := IIF(cPaisLoc <> "BRA", {"F1_TIPO", "F1_FORMUL"}, {})
Local oStruct1	:= IIF (LEN(aCposEnc) > 0, FWFormStruct(2, "SF1", {|cCampo| M2M040CPO(cCampo, aCposEnc)}), FWFormStruct(2, "SF1"))
Local oStruct2	:= FWFormStruct(2, "SD1")
Local oStruct3	:= FWFormStruct(2, "SWN")
Local oStruct4	:= FWFormStruct(2, "SE2",  {|cCampo| M2M040CPO(cCampo, aCpoSE2)})
Local oStruTot 	:= DEFSTRUTOT(2)
Local oStruDes 	:= DEFSTRUDESC(2)
Local oStruFin 	:= DEFSTRUFIN(2)
Local nOperation:= oModel:GetOperation()
Local nX		:= 0
Local oView

//Modo de edição dos campos
If IsInCallStack({"ALTESPED"})
	oStruct1:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruct1:SetProperty("F1_CHVNFE"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct1:SetProperty("F1_CODNFE"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruct3:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruct4:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruTot:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruDes:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)	
	oStruFin:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)

ElseIf IsInCallStack({"M2M040CAN"})
	oStruct1:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruct2:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruct3:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruct4:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruTot:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruDes:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)	
	oStruFin:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)

ElseIf IsInCallStack({"M2M040NFE"})

	oStruct1:SetProperty("F1_TIPO"		, MVC_VIEW_CANCHANGE, .F.)
	oStruct1:SetProperty("F1_FORMUL"	, MVC_VIEW_CANCHANGE, .F.)
	
	oStruct2:SetProperty("D1_CODPROD"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_QUANT"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_UNSVEN"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_PRCUNI"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_TOTAL"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_CODCAT"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_VALIPI"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_VALICM"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_TES"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_CFOP"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_VALDESC"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_DESCONT"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_IPI"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_PICM"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_BASEIPI"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_BASEICM"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_LOCAL"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_ICMSRET"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_BRICMS"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_ALIQIRR"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_VALCMP"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_NFORI"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_SERIORI"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_ITEMORI"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_CLASFIS"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_LOTE"		, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_DTFABRI"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_DTVALID"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_ORIGLAN"	, MVC_VIEW_CANCHANGE, .T.)
	oStruct2:SetProperty("D1_ICMSDIF"	, MVC_VIEW_CANCHANGE, .T.)
	
EndIf
		
//Ordernar campos do Grid SE2 - Duplicatas
For nX := 1 to Len (aCpoSE2)
	oStruct4:SetProperty(aCpoSE2[nX], MVC_VIEW_ORDEM, ALLTRIM(STR(ASCAN(aCpoSE2, {|x| ALLTRIM(x) == aCpoSE2[nX]}))))
Next

// Campos do folder Totais
oStruTot:AddGroup("GRPTOT1"	, ".", "Totais", 1)
oStruTot:AddGroup("GRPTOT2"	, ".", "Totais", 1)

oStruTot:SetProperty("*"			, MVC_VIEW_GROUP_NUMBER, "GRPTOT1") 
oStruTot:SetProperty("TOT_VALDES"	, MVC_VIEW_GROUP_NUMBER, "GRPTOT2")
oStruTot:SetProperty("TOT_DESPES"	, MVC_VIEW_GROUP_NUMBER, "GRPTOT2")
oStruTot:SetProperty("TOT_VALDIR"	, MVC_VIEW_GROUP_NUMBER, "GRPTOT2")
oStruTot:SetProperty("TOT_NOTA"		, MVC_VIEW_GROUP_NUMBER, "GRPTOT2")
oStruTot:SetProperty("TOT_IMPOST"	, MVC_VIEW_GROUP_NUMBER, "GRPTOT2")

// Campos do folder desconto/frete/despesa
oStruDes:AddGroup("GRPDESC1", ".", "Frete/Despesa", 1) //"Frete/Despesa"
oStruDes:AddGroup("GRPDESC2", ".", "Desconto", 1) //"Desconto"
 
oStruDes:SetProperty("*"			, MVC_VIEW_GROUP_NUMBER, "GRPDESC1")
oStruDes:SetProperty("DES_FRETE"	, MVC_VIEW_GROUP_NUMBER, "GRPDESC2")
oStruDes:SetProperty("DES_DESPES"	, MVC_VIEW_GROUP_NUMBER, "GRPDESC2")
oStruDes:SetProperty("DES_TOTDES"	, MVC_VIEW_GROUP_NUMBER, "GRPDESC2")

oView := FWFormView():New()

oView:SetModel(oModel)

oView:AddField("VIEW_SF1MASTER", oStruct1, "SF1MASTER")

oView:AddGrid("VIEW_SD1DETAIL", oStruct2, "SD1DETAIL")
oView:AddIncrementField("VIEW_SD1DETAIL", "D1_ITEM")

oView:AddGrid("VIEW_SE2DETAIL", oStruct4, "SE2DETAIL")
oView:AddIncrementField("VIEW_SE2DETAIL", "E2_PARCELA")

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField("VIEW_SF1TOTAIS"	, oStruTot, "SF1TOTAIS")
oView:AddField("VIEW_SF1DESCON"	, oStruDes, "SF1DESCON")
oView:AddField("VIEW_SE2FINANC"	, oStruFin, "SE2FINANC")

// Objeto do folder IMPOSTO
oView:AddOtherObject("IMPOSTOS", {|oOwner| IMPOSTOS(oOwner)})

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox("SUPERIOR", 33) // Box dos Cabeçalho do pedido de venda
oView:CreateHorizontalBox("MEIO"	, 33) // Box dos Itens do pedido e venda
oView:CreateHorizontalBox("BAIXO"	, 34) // Box dos folders do rodapé

// Folders do rodapé da tela do pedido de venda.
oView:CreateFolder("FOLDER1","BAIXO")
oView:AddSheet("FOLDER1", STR0012, STR0012) // Folder Totais
oView:AddSheet("FOLDER1", STR0013, STR0013) // Folder Desconto/Frete/Despesas
oView:AddSheet("FOLDER1", STR0014, STR0014) // Folder Impostos
oView:AddSheet("FOLDER1", STR0015, STR0015) // Folder Duplicatas

// Criação dos box horizontais
oView:CreateHorizontalBox("TOTAIS_NOTA"  	, 100,,, "FOLDER1" , STR0012) // Box do folder Totais
oView:CreateHorizontalBox("DESCONTO"		, 100,,, "FOLDER1" , STR0013) // Box do folder Desconto/Frete/Despesa
oView:CreateHorizontalBox("IMPOSTOS"   		, 100,,, "FOLDER1" , STR0014) // Box do folder Impostos

// Criação dos box verticais
oView:CreateVerticalBox("TITULOS_COND"	, 25 , , , "FOLDER1", STR0015)  // Box para Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:CreateVerticalBox("TITULOS_VENC"	, 75 , , , "FOLDER1", STR0015)  // Grid de vencimentos

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView("VIEW_SF1MASTER"	, "SUPERIOR")  // Cabeçalho do pedido de venda
oView:SetOwnerView("VIEW_SD1DETAIL"	, "MEIO")      // Itens do pedido de venda

// Folders do rodapé da tela
oView:SetOwnerView("VIEW_SF1TOTAIS"	, "TOTAIS_NOTA") // Folder Totais
oView:SetOwnerView("VIEW_SF1DESCON"	, "DESCONTO")      // Folder Desconto/Frete/Despesa
oView:SetOwnerView("IMPOSTOS"	    , "IMPOSTOS")      // Folder Impostos


// Folder Duplicatas
oView:SetOwnerView("VIEW_SE2FINANC"	, "TITULOS_COND" )  // Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:SetOwnerView("VIEW_SE2DETAIL"	, "TITULOS_VENC")      // Folder Duplicatas

// Valida a ativação da view
oView:SetViewCanActivate({|oModel| M2M040VACT(oModel, oView)})

oView:SetFieldAction('F1_PESSOA', {|oView, cIDView, cField, xValue| M2M040ACPO(oView, cIDView, cField, xValue)})

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040VACT

Valida a ativação da View

@author Allan Constantino Bonfim
@since 06/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040VACT(oModelAct, oViewAct)

Local lRet 			:= .T.
Local nOperation 	:= oModelAct:GetOperation()
Local oModelSD1		:= oModelAct:GetModel("SD1DETAIL")
Local cNomeDoc      := FieldDIC("D1_REMITO", SD_FTITLE, "SD1")

If Len (oViewAct:AUserButtons) > 0
	oViewAct:AUserButtons := {}
EndIf

If nOperation == MODEL_OPERATION_VIEW
	
	//Botões
	oViewAct:AddUserButton("Tracker", "ORDEM"	, {|| M2M040TRK(oViewAct)}, "System tracker",, {MODEL_OPERATION_VIEW}) //"Tracker" #"System tracker"	
	oViewAct:AddUserButton(STR0158	, "CARGA"	, {|| If(M2M040RAOK(), M2M040RATE(oViewAct, (nOperation == MODEL_OPERATION_VIEW .OR. nOperation == MODEL_OPERATION_DELETE .OR. IsInCallStack({"M2030LIBE"})), nOperation), HELP(2,"CABOK",STR0049,STR0050))} , STR0118,, {MODEL_OPERATION_VIEW, MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Rateio" ## "Incluir rateio por item"
	oViewAct:AddUserButton(STR0167	, "PEDIDO2"	, {|| M2M040DI(oModelAct, (nOperation == MODEL_OPERATION_VIEW .OR. nOperation == MODEL_OPERATION_DELETE), nOperation, "SF1")}, STR0166,, {MODEL_OPERATION_VIEW, MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"DI" # "Incluir DI"

ElseIf nOperation == MODEL_OPERATION_INSERT
 
	//Botões
	If !IsInCallStack({"M2M040NFE"})				

		oViewAct:AddUserButton(STR0116	, "PEDIDO"	, {|| If(oModelAct:GetModel("SF1MASTER"):VldData(.F.), MVC040SelPCI(oModelAct), HELP(2,"CABOK",STR0049,STR0050))}, STR0115,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE, MODEL_OPERATION_DELETE}) //"Pedido" ## "Selecionar Item de Pedido de Compra..."
		oViewAct:AddUserButton(STR0101	, "PEDIDO2"	, {|| If(oModelAct:GetModel("SF1MASTER"):VldData(.F.), M2M040PCSEL(oModelSD1), HELP(2,"CABOK",STR0049,STR0050))}, STR0026,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE, MODEL_OPERATION_DELETE}) //"Pedido" ## "Selecionar Pedido de Compra..."
		oViewAct:AddUserButton(STR0158	, "CARGA"	, {|| If(oModelAct:GetModel("SF1MASTER"):VldData(.F.) .AND. M2M040RAOK(), M2M040RATE(oViewAct, (nOperation == MODEL_OPERATION_VIEW .OR. nOperation == MODEL_OPERATION_DELETE .OR. IsInCallStack({"M2030LIBE"})), nOperation), HELP(2,"CABOK",STR0049,STR0050))} , STR0118,, {MODEL_OPERATION_VIEW, MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Rateio" ## "Incluir rateio por item"

		If cPaisLoc == "BRA"
			oViewAct:AddUserButton(STR0102	, "RECALC"	, {|| MVC040ORIG(oModelAct)}, STR0063,, {MODEL_OPERATION_INSERT}) //"Doc.Origem" ## "Selecionar Documento Origem...( Devolucao/Complemento de Preco )"
		Else
		   oViewAct:AddUserButton(cNomeDoc	, "SOLICITA", {|| M2M040SELREM(oModelSD1)}, OemToAnsi(STR0080)+cNomeDoc+OemToAnsi(STR0081),, {MODEL_OPERATION_INSERT}) //cNomeDoc ## "Selecionar "+cNomeDoc+" de Compra..."
		EndIf   		

		oViewAct:AddUserButton(STR0139	, "POSCLI"	, {|| If(oModelAct:GetModel("SF1MASTER"):VldData(.F.), (oGetDados := oModelAct:GetModel("SD1DETAIL"):ACOLS, ConPessoa(,"E","SF1")), HELP(2,"CABOK",STR0049,STR0050))}, STR0138,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Pessoa" ## "Consulta dados do Fornecedor"
	
	Else

		oViewAct:AddUserButton(STR0158	, "CARGA"	, {|| If(oModelAct:GetModel("SF1MASTER"):VldData(.F.) .AND. M2M040RAOK(), M2M040RATE(oViewAct, (nOperation == MODEL_OPERATION_VIEW .OR. nOperation == MODEL_OPERATION_DELETE .OR. IsInCallStack({"M2030LIBE"})), nOperation), HELP(2,"CABOK",STR0049,STR0050))} , STR0118,, {MODEL_OPERATION_VIEW, MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Rateio" ## "Incluir rateio por item"
		oViewAct:AddUserButton(STR0101	, "PEDIDO2"	, {|| If(oModelAct:GetModel("SF1MASTER"):VldData(.F.), M2M040PED(oModelAct), HELP(2,"CABOK",STR0049,STR0050))}, STR0026,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE, MODEL_OPERATION_DELETE}) //"Pedido" ## "Selecionar Pedido de Compra..."
		oViewAct:AddUserButton(STR0211	, "LIMPED"	, {|| If(oModelAct:GetModel("SF1MASTER"):VldData(.F.), LIMPAPED(oModelSD1), HELP(2,"CABOK",STR0049,STR0050))}, STR0026,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE, MODEL_OPERATION_DELETE}) //"Limpar Pedido" ## "Selecionar Pedido de Compra..."

	EndIf
	
	oViewAct:AddUserButton(STR0167, "PEDIDO2", {|| M2M040DI(oModelAct, (nOperation == MODEL_OPERATION_VIEW .OR. nOperation == MODEL_OPERATION_DELETE), nOperation, "SF1")}, STR0166,, {MODEL_OPERATION_VIEW, MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"DI" # "Incluir DI"

	If IsInCallStack({"IMPNFEXML"}) //ProcXml
		AEVAL(bRefresh)
	EndIf

EndIf

	
Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M040TRK

Faz o tratamento da chamada do System Tracker 

@author Sergio Silveira
@since 05/06/2003
@version 1.0
/*/
//-----------------------------------------------------------------------
Static Function M2M040TRK(oView) 

Local aArea			:= GetArea()
Local aAreaSF1 		:= SF1->(GetArea())
Local oModel      	:= oView:GetModel()
Local oModelSF1   	:= oModel:GetModel("SF1MASTER")
Local oModelSD1   	:= oModel:GetModel("SD1DETAIL")
Local aSaveLines  	:= FWSaveRows()
Local aEnt     		:= {}
Local nLoop    		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os itens a serem rastreados         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := 1 To oModelSD1:Length()
	oModelSD1:GoLine(nLoop)
	AADD(aEnt, {"SD1", oModelSD1:GetValue("D1_CODPROD") + oModelSF1:GetValue("F1_DOC") + oModelSF1:GetValue("F1_SERIE") + oModelSF1:GetValue("F1_PESSOA") + oModelSD1:GetValue("D1_ITEM")})
Next

MaFisSave()
MaFisEnd()
MaTrkShow(aEnt)
MaFisRestore()

FWRestRows(aSaveLines)

RestArea(aAreaSF1)
RestArea(aArea)

Return .T.

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M040RAOK

Verifica a possibilidade de se utilizar o rateio.

@author Jorge C. P. Cury 
@since 15/05/2001
@version 1.0
/*/
//-----------------------------------------------------------------------
Static Function M2M040RAOK()

lRetorno := .T.

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCadPrd

Atualiza o último preço de compra do Produto

@author Felipe Leno
@since 31/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuCadPrd()

Local nUPRC	     := 0
Local aInfo      := {}
//------------------------------------------------------------------------------------------------
//Pesquisa o produto e verifica se a TES está configurada para atualizar ultimo preço de compra
//Adicionado tratamento para atualizar o preço de compras somente somente das nf do tipo normal.
//------------------------------------------------------------------------------------------------
If SMSeek(xFilial("SB1")+SD1->D1_CODPROD)

	If dDataBase() >= SB1->B1_UCOM .And. Posicione("SF4",1,SD1->D1_TES,"F4_UPRC") <> "2" .And. M->F1_TIPO == "1"
		//-----------------------------------------------------------------------------------------
		//Caso o parâmetro MV_ULTPRST esteja como .T., soma o valor de ICMS ST no ult. prc. compra
		//-----------------------------------------------------------------------------------------
		If(GetMv("MV_ULTPRST") .And. SD1->D1_ICMSRET>0)
			nUPRC:= SD1->(D1_PRCUNI+D1_ICMSRET/D1_QUANT)
		Else
			nUPRC:= SD1->D1_PRCUNI
		EndIf
		//Grava
		aAdd(aInfo, {"B1_UCOM", dDataBase()})
		aAdd(aInfo, {"B1_UPRC", nUPRC})
	EndIf

	If Posicione("SF4",1,SD1->D1_TES,"F4_ATUORIG") == "1"
		aAdd(aInfo, {"B1_FCICOD", SD1->D1_FCICOD})
		aAdd(aInfo, {"B1_ORIGEM", Left(SD1->D1_CLASFIS, 1)})
	EndIf
	
	If Len(aInfo) > 0
		RecLock("SB1",.F.)
		AEval(aInfo, {|aLine| SB1->(&(aLine[1]) := aLine[2])})
		MsUnlock()
	EndIf
EndIf


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040AVALNF

Executa a gravacao dos arquivos atualizados pela gravacao da Nota Fiscal de Entrada 

@author Edson Maricate 
@since 22/01/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040AVALNF(nOpcx, cAlias)

Local lRet      := .F.
Local aArea	    := GetArea()
Local aAreaSD1  := {}
Local nQtde     := 0
Local cFilEnt   := xFilial("SC7")
Local nQuantPC	:= 0
Local cMsExp

//Verifica filial de entrega do pedido de compra
dbSelectArea("SC7")
dbSetOrder(1)
If SMSeek((cAlias)->D1_FILPED+(cAlias)->D1_NUMPED)
	cFilEnt := SC7->C7_FILENT
EndIf

SF4->(dbSetOrder(1))
SF4->(SMSeek(xFilial("SF4")+(cAlias)->D1_TES))

Do Case

	Case nOpcx==1
	    //Na geracao de nota fiscal a partir de remito nao atualizar SB2, pois
	    //ja foi realizado pelo proprio remito(Localizacoes)
		If	(cPaisLoc == "BRA") .Or. (cPaisLoc <> "BRA"	.And. (Empty((cAlias)->D1_REMITO) .And. Empty((cAlias)->D1_SERIREM)))	
		           
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Atualiza os saldos em estoque                        ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_ESTOQUE == "1" .And. (cAlias)->(SmAtuEst(D1_CODPROD, D1_LOCAL, D1_LOTE, D1_DTVALID, D1_DTFABRI, D1_DTDIGIT, D1_NUMSEQ, D1_QUANT, cFilEnt))
			  	lRet := .T.
		   EndIf
		                        
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Carrega arrays para geração da Ordem de Serviço.     ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_GEROS == "1"
				cCliente := Iif(Empty(cCliente), SD1->D1_PESSOA, cCliente)
				Aadd(aIteOS, {SD1->D1_CODPROD, SD1->D1_DESCRI})
				lGerOs	 := .T.
   			EndIf
		   
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Baixa o Pedido de Compras                            ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   	dbSelectArea("SC8")
		   	dbSetOrder(1)
			If SMSeek((cAlias)->D1_FILPED+(cAlias)->D1_NUMPED+(cAlias)->D1_ITEMPC)
				nQuantPC := MIN(SC8->C8_QUANT-SC8->C8_QUJE,(cAlias)->D1_QUANT)
			  	RecLock("SC8",.F.)
			  		SC8->C8_QUJE += nQuantPC
			  	MsUnlock()
			  
			  	SD1->D1_QTDPC := nQuantPC
			  	
			  	If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2(SC8->C8_CODPROD,SC8->C8_LOCAL,cFilEnt,"",StoD(""))
			  	 	cMsExp := SB2->B2_MSEXP
				 	RecLock("SB2",.F.)
				 		SB2->B2_SALPC -= nQuantPC
				 		SB2->B2_MSEXP := cMsExp
				 	MsUnlock()
			  	EndIf
		   	EndIf		   
		
		Else
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a Qtde. classificada do Remito              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                     
			nQtde  := (cAlias)->D1_QUANT			
			aAreaSD1 := SD1->(GetArea())
			dbSelectArea("SD1")
			dbSetOrder(1)
			If SMSeek(xFilial("SD1")+(cAlias)->D1_REMITO+(cAlias)->D1_SERIREM+ (cAlias)->D1_PESSOA+"4"+(cAlias)->D1_ITEMREM)
				SD1->D1_QTDCLAS += nQtde
			EndIf
			SD1->(RestArea(aAreaSD1))
		
		EndIf
				   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa a Quantidade devolvida (Devolucao)             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SF1->F1_TIPO == "2").or.(SF1->F1_TIPO $ "1|4".And.(SF4TIPOD((cAlias)->D1_TES) == "D"))
			dbSelectArea("SD2")
			dbSetOrder(1)
			If SMSeek(xFilial("SD2")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_PESSOA+"1"+SD1->D1_ITEMORI)
				RecLock("SD2",.F.)
					SD2->D2_QTDDEV += SD1->D1_QUANT
				MsUnlock()
			EndIf
		EndIf
		
	Case nOpcx == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa a Quantidade devolvida (Devolucao)             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SF1->F1_TIPO == "2").or.(SF1->F1_TIPO $ "1|4".And.(SF4TIPOD((cAlias)->D1_TES) == "D"))
			dbSelectArea("SD2")
			dbSetOrder(1)
			If SMSeek(xFilial("SD2")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_PESSOA+"1"+SD1->D1_ITEMORI)
				RecLock("SD2",.F.)
					SD2->D2_QTDDEV -= SD1->D1_QUANT
				MsUnlock()
			EndIf
		EndIf 
		
		If	(cPaisLoc == "BRA") .Or. (cPaisLoc <> "BRA"	.And. (Empty((cAlias)->D1_REMITO) .And. Empty((cAlias)->D1_SERIREM)))			
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Atualiza os saldos em estoque                        ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_ESTOQUE == "1" .And. (cAlias)->(SmAtuEst(D1_CODPROD, D1_LOCAL, D1_LOTE, D1_DTVALID, D1_DTFABRI, D1_DTDIGIT, D1_NUMSEQ, -D1_QUANT, cFilEnt))
				//Grava o movimento de saída, para não perder o log
				SmNFLogMV("SD1", "1", (cAlias)->D1_DTDIGIT, (cAlias)->D1_QUANT, 1)
				//Grava o movimento de entrada, para não prejudicar a história do log
				SmNFLogMV("SD1", "2", dDataBase, (cAlias)->D1_QUANT, 2)
			  	lRet := .T.
		   EndIf
		   
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Estorna o Pedido de Compras                          ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   	dbSelectArea("SC8")
		   	dbSetOrder(1)
		   	If SMSeek((cAlias)->D1_FILPED+(cAlias)->D1_NUMPED+(cAlias)->D1_ITEMPC)
				RecLock("SC8",.F.)
			  		SC8->C8_QUJE -= (cAlias)->D1_QTDPC
			  	MsUnlock()
			  
			  	If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2(SC8->C8_CODPROD,SC8->C8_LOCAL,cFilEnt,"",StoD(""))
			  		cMsExp := SB2->B2_MSEXP
				 	RecLock("SB2",.F.)
				 		SB2->B2_SALPC += (cAlias)->D1_QTDPC
				 		SB2->B2_MSEXP := cMsExp
				 	MsUnlock()
			  	EndIf

		  		SD1->D1_QTDPC 	:= 0
		  		SD1->D1_FILPED	:= ""
		  		SD1->D1_NUMPED	:= ""
		  		SD1->D1_ITEMPC	:= ""
		  		
		   EndIf  
		   
		Else
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Atualiza a Qtde. classificada do Remito              ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                     
		   nQtde  := (cAlias)->D1_QUANT			
		   aAreaSD1 := SD1->(GetArea())
		   dbSelectArea("SD1")
		   dbSetOrder(1)
		   If SMSeek(xFilial("SD1")+(cAlias)->D1_REMITO+(cAlias)->D1_SERIREM+(cAlias)->D1_PESSOA+"4"+(cAlias)->D1_ITEMREM)
			  SD1->D1_QTDCLAS -= nQtde
		   EndIf
		   SD1->(RestArea(aAreaSD1))				
		EndIf   
	Case nOpcx == 3
		// Nil
EndCase
	
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MVC040DUPL

Rotina de tratamento do folder financeiro

@author Edson Maricate
@since 07/08/2001
@version 1.0 
/*/
//-------------------------------------------------------------------
Function MVC040DUPL()

Local aVenc		:= {}
Local nX		:= 0
Local nValor	:= 0
Local nValIpi	:= 0
Local nValSol	:= 0
Local nTotDup 	:= 0
Local nValGer	:= 0
Local cParcela	:= "" 
Local cDescri  	:= Criavar("SE2","E2_DESCRI")
Local oModel    := FwModelActive()
Local oModelSE2 := oModel:GetModel("SE2DETAIL")
Local oFin      := oModel:GetModel("SE2FINANC")
Local dConvert  := oModel:GetValue("SF1MASTER", "F1_EMISSAO")
Local cCondicao := oFin:GetValue("FIN_COND")
Local nMoeda    := If(Empty(oModel:GetValue("SE2FINANC", "FIN_MOEDA")), 1, Val(oModel:GetValue("SE2FINANC", "FIN_MOEDA")))
Local nBaseDup  := If(MaFisFound("NF"),Round(MaFisRet(,"NF_BASEDUP"), 2), 0)
Local aUsuCta   := Iif(GetMv("MV_LIMPAG")=="S", LimUsuCta(), {})
Local cUserSE2	:= cUsuario()
Local nLen

If !SmAutoMVC() //Se for auto mvc, a SE2 é tratada como um subitem preenchível normal.
	
	If !Empty(cCondicao) .And. nBaseDup > 0 .And. oModel:GetValue("SF1MASTER", "F1_TIPO") <> "2" 
		nValor:= 	xMoeda(nBaseDup, 1, nMoeda, dConvert)

		If nValor > 0
			lRet := !Empty(SmGetForma(oFin:GetValue("FIN_FORMA"), cCondicao, nBaseDup))
		EndIf

		nValIpi := 	xMoeda(MaFisRet(,"NF_VALIPI"), 1, nMoeda, dConvert)
		nValSol	:= 	xMoeda(MaFisRet(,"NF_VALSOL"), 1, nMoeda, dConvert)
		aVenc	:= 	Condicao(nValor, cCondicao, nValIpi, dConvert, nValSol)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se condicao de pagamento e' valida          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLen := Len(aVenc)
		If nLen == 0
			aVenc := {{Ctod("  /  /  "),0}}
		EndIf
		
		aRet := {}
		
		oModelSE2:SetNoInsertLine(.F.) //DesBloqueia a inclusão de linha
		oModelSE2:SetNoDeleteLine(.F.) //DesBloqueia a exclusão de linha
	
	    // Exclui todo os itens do SE2 - Vencimentos
		If  oModelSE2:GetQtdLine() > 0
			For nX := 1 to oModelSE2:Length()
				oModelSE2:GoLine(nX)
				oModelSE2:DeleteLine(.T., .T.)
			Next
		EndIf
		
		For nX := 1 To nLen
			If nX > oModelSE2:GetQtdLine()
				oModelSE2:AddLine()
			Else
				oModelSE2:GoLine(nX)
				If oModelSE2:IsDeleted()
					oModelSE2:UndeleteLine()
				EndIf
			EndIf

			cParcela := IIF(EMPTY(cParcela), "01", SmParcela(cParcela))
						
			oModelSE2:LoadValue("E2_NUM"		, oModel:GetValue("SF1MASTER", "F1_DOC"))
			oModelSE2:LoadValue("E2_PESSOA"		, oModel:GetValue("SF1MASTER", "F1_PESSOA"))
			oModelSE2:LoadValue("E2_TIPO"		, "1")
			oModelSE2:LoadValue("E2_SERIE"		, oModel:GetValue("SF1MASTER", "F1_SERIE"))
			oModelSE2:LoadValue("E2_EMISSAO"	, oModel:GetValue("SF1MASTER", "F1_EMISSAO"))
			
			//Devido ao campo caterogria ser obrigatório
			If EMPTY(oModel:GetValue("SE2FINANC", "FIN_CODCAT"))
				oModelSE2:LoadValue("E2_CODCAT"		, SED->ED_CODCAT) //Atualiza valor para validar a linha. No final o valor é atualizado antes da gravação.
			Else
				oModelSE2:LoadValue("E2_CODCAT"		, oModel:GetValue("SE2FINANC", "FIN_CODCAT"))
			EndIf
			
			oModelSE2:LoadValue("E2_VENCORI"	, aVenc[nX][1])
			oModelSE2:LoadValue("E2_ORIGEM"		, "SM2M040")
			oModelSE2:LoadValue("E2_MOEDA"		, oModel:GetValue("SE2FINANC", "FIN_MOEDA"))
			oModelSE2:LoadValue("E2_DTDIGIT"	, dDataBase())
			oModelSE2:LoadValue("E2_NOME"		, SUBSTR(SA1->A1_NOME, 1, LEN(SE2->E2_NOME)))							
			oModelSE2:LoadValue("E2_PARCELA"	, cParcela)			
			oModelSE2:LoadValue("E2_VENCTO"		, aVenc[nX][1])
			oModelSE2:LoadValue("E2_VENCREA"	, DataValida(aVenc[nX][1], POSICIONE("SA1", 1, oModel:GetValue("SF1MASTER", "F1_PESSOA"), "A1_VENCIM")))
			oModelSE2:LoadValue("E2_DESCRI"		, cDescri)
			oModelSE2:LoadValue("E2_FILORIG"	, cFilAnt)
			oModelSE2:LoadValue("E2_FLUXO"		, "1") //"Sim" 
			oModelSE2:LoadValue("E2_CNAB"		, "2")
			
			If !EMPTY(cUserSE2)
				oModelSE2:LoadValue("E2_USUARIO"	, cUsuario())
			EndIf
			
		
			If nX == nLen
				oModelSE2:LoadValue("E2_VALOR"	, nValor - nTotDup)
				oModelSE2:LoadValue("E2_SALDO"	, nValor - nTotDup)
			Else
				oModelSE2:LoadValue("E2_VALOR"	, aVenc[nX][2])
				oModelSE2:LoadValue("E2_SALDO"	, aVenc[nX][2])
				nTotDup += aVenc[nx][2]
			EndIf

			//Retorna:
			//[1] - Limite Unitário
			//[2] - Limite Mensal
			//[3] - Valor de Cta no mês
			nValGer += oModelSE2:GetValue("E2_VALOR")		
			If Len(aUsuCta) > 0 .And. (aUsuCta[1][3]+nValGer > aUsuCta[1][2] .Or. oModelSE2:GetValue("E2_VALOR") > aUsuCta[1][1])
				oModelSE2:LoadValue("E2_STATUS"	, "5") //Bloqueado
			EndIf
		
			If IsRateio(aColsSDE,aHeadSDE)
				oModelSE2:LoadValue("E2_RATEIO"	, "5")
			EndIf
			
			If EMPTY(oModelSE2:GetValue("E2_PARCELA")) .OR. oModelSE2:GetValue("E2_PARCELA") = "01" 
				oModelSE2:LoadValue("E2_VALIRRF", MaFisRet(,"NF_VALIRR"))
			EndIf

			oModelSE2:LoadValue("E2_OPERPG", oFin:GetValue("FIN_OPERPG"))
			oModelSE2:LoadValue("E2_BANDCA", oFin:GetValue("FIN_BANDCA"))
			oModelSE2:LoadValue("E2_FORMAPG", oFin:GetValue("FIN_FORMA"))
			If FormaPg() != 0 //Se cabeçalho de titulo estiver ativo no ambiente
				If nLen == 1 //Condição só é gravada se for parcela única
					//No after do fwformCommit, o cabeçalho das mesmas deverá ser gerado quando forem múltiplas parcelas
					oModelSE2:LoadValue("E2_COND"  , oFin:GetValue("FIN_COND"))
					oModelSE2:LoadValue("E2_TOTPARC"  , 1)
				Else
					oModelSE2:LoadValue("E2_SUBTIT", 1) //Se for parcelamento, marcar como subtítulo
				EndIf
			EndIf
		Next nX
	
		oModelSE2:GoLine(1)
		
		oModelSE2:SetNoInsertLine(.T.) //Bloqueia a inserção de linha
		oModelSE2:SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
	
	Else
	
		oModelSE2:SetNoInsertLine(.F.) //DESBloqueia a inclusão de linha
		oModelSE2:SetNoDeleteLine(.F.) //DESBloqueia a exclusão de linha
	
	    // Exclui todo os itens do SE2 - Vencimentos
		If  oModelSE2:GetQtdLine() > 0
			For nX := 1 to oModelSE2:Length()
				oModelSE2:GoLine(nX)
				oModelSE2:DeleteLine(.T., .T.)
			Next
		EndIf
	
		oModelSE2:GoLine(1)
		
		oModelSE2:SetNoInsertLine(.T.) //Bloqueia a inserção de linha
		oModelSE2:SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
	EndIf
	
EndIf
	
Return .T.

//TODO
//-----------------------------------------------------------------------
/*/{Protheus.doc} MVC040SelPCI

Tela de importacao de Pedidos de Compra por Item.

@author Edson Maricate
@since 08/02/2002
@version 1.0
@obs 19/05/2008 - Daniel Matos - Tratar a validação dos campos de origem na validação da linha do grid.
/*/
//-----------------------------------------------------------------------
Function MVC040SelPCI(oModelAct, cNumPed, cItemPed)
	
Local lRet 			:= .T.
Local cSeek
Local nOpca 		:= 0
Local aArea			:= GetArea()
Local aAreaSC8		:= SC8->(GetArea())
Local aAreaSC7		:= SC7->(GetArea())
Local nFreeQt		:= 0
Local aArrSldo		:= {}
Local aArrayF4		:= {}
Local cVar
Local nSavQual
Local aCab, aNew, nAuxNew
Local lRet103Vpc    := .T.
Local oQual
Local oDlg 
Local nAuxCNT 		:= 0
Local cFilCod       := IIf(Empty(xFilial("SC7")),cFilAnt,xFilial("SC7"))
Local lVazio        := .T.
Local lGeraList     := .T.
Local nItem         := 0
Local aAuxC7

Private oGetDados

Default oModelAct	:= FwModelActive()
Default cNumPed		:= ""
Default cItemPed	:= ""

oGetDados 	:= oModelAct:GetModel("SD1DETAIL")
cVar		:= oGetDados:GetValue("D1_CODPROD")

If !EMPTY(cNumPed) .AND. !EMPTY(cItemPed)

	If MaFisFound('NF')

		If oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ '1|2|4'
			dbSelectArea("SC8")
			dbSetOrder(1) //C8_FILIAL, C8_NUMPED, C8_ITEM
			If SMSeek(xFilial("SC8")+cNumPed+cItemPed)
				dbSelectArea("SC7")
				dbSetOrder(1) //C7_FILIAL, C7_NUMPED
				SMSeek(SC8->C8_FILIAL+SC8->C8_NUMPED)
			
				//Não aparece o PDC bloqueado - por Daniel Matos - 24/10/08
				If !SC7->C7_STATUS == "4"
					nFreeQT := 0
					lGeraList:=.T.
					For nAuxCNT := 1 To oGetDados:Length()
						oGetDados:GoLine(nAuxCNT)
						  If	oGetDados:GetValue("D1_CODPROD") == SC8->C8_CODPROD .And. ;
								oGetDados:GetValue("D1_FILPED") == SC8->C8_FILIAL .And. ;
								oGetDados:GetValue("D1_NUMPED") == SC8->C8_NUMPED .And. ;
								oGetDados:GetValue("D1_ITEMPC") == SC8->C8_ITEM .And. ;
								!oGetDados:IsDeleted()
								
							lGeraList:=.F.	
							nFreeQT += oGetDados:GetValue("D1_QUANT")
						EndIf
					Next     
	    
				    If SC8->C8_QUANT > SC8->C8_QUJE ;
				    	.And. ((nFreeQT := (SC8->C8_QUANT - SC8->C8_QUJE - nFreeQT)) >= 0)
				    	//
						AAdd( aArrSldo,{nFreeQT,RecNo()} )
	
						nItem:=0
						Do Case
							Case oGetDados:Length() > 1 .And. !Empty(oGetDados:GetValue("D1_CODPROD"))
								nItem := oGetDados:Length()
							Case oGetDados:Length() > 1 .And. Empty(oGetDados:GetValue("D1_CODPROD"))
								nItem := oGetDados:Length()-1
							Case oGetDados:Length() == 1 .And. !Empty(oGetDados:GetValue("D1_CODPROD"))
								nItem := oGetDados:Length()
						EndCase
						nItem++
						dbSelectArea("SC8")
						MVCSC8TOACOLS(aArrSldo[1][2], nItem, aArrSldo[1][1],, oGetDados)
	
						Eval(bListRefresh)
						Eval(bDoRefresh)
				    
					Else
						HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
						lRet := .F.
					EndIf
				Else
					HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
					lRet := .F.
				EndIf
			Else
				HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
				lRet := .F.
			EndIf
		Else
			HELP(2,"TIPODOC",STR0048,"") //"Esta opcao so podera ser utilizada nos Documentos de Entrada Tipo NF Normal"
			lRet := .F.
		EndIf
	Else
		HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		lRet := .F.
	EndIf
ElseIf !MaFisFound('NF')
	HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
	lRet := .F.
ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ '1|2|4'
	dbSelectArea("SC7")
	dbSetOrder(4)
	SMSeek(cFilAnt)
	
	While !SC7->(Eof()) .And. SC7->C7_FILENT == cFilAnt
	    
		//Não aparece o PDC bloqueado - por Daniel Matos - 24/10/08
		If SC7->C7_STATUS == "4"
			dbSelectArea("SC7")			
			dbSkip()
			Loop
		EndIf

		dbSelectArea("SC8")
		dbSetOrder(6)
		cSeek := SC7->C7_FILIAL+SC7->C7_NUMPED+M->F1_PESSOA
		SMSeek(cSeek)

		If !Eof()
			lVazio := .F.
		
			cCond := "C8_FILIAL+C8_NUMPED+C8_PESSOA"

			While !Eof() .And. cSeek == &(cCond)
				nFreeQT := 0
				lGeraList:=.T.
				For nAuxCNT := 1 To oGetDados:Length()
					oGetDados:GoLine(nAuxCNT)
					  If	oGetDados:GetValue("D1_CODPROD") == C8_CODPROD .And. ;
							oGetDados:GetValue("D1_FILPED") == C8_FILIAL .And. ;
							oGetDados:GetValue("D1_NUMPED") == C8_NUMPED .And. ;
							oGetDados:GetValue("D1_ITEMPC") == C8_ITEM .And. ;
							!oGetDados:IsDeleted()
							
						lGeraList:=.F.	
						nFreeQT += oGetDados:GetValue("D1_QUANT")
					EndIf
				Next         
			    If ((nFreeQT := (C8_QUANT-C8_QUJE-nFreeQT)) > 0)
				    AAdd( aArrayF4,{	SC8->C8_NUMPED,;
					    				SC8->C8_ITEM,;
									    TransForm(nFreeQT,PesqPict("SC8","C8_QUANT")),;
									    DTOC(SC8->C8_DATPRF),;
									    Substr(C8_CODPROD,1,15),;
									    Substr(C8_DESCRI,1,20),;
									    TransForm(SC8->C8_PRCUNI,PesqPict("SC8","C8_PRCUNI")) ,;
									    DTOC(SC7->C7_EMISSAO) ,;
									    SC8->C8_LOCAL,;
									    SC8->C8_OBS,;
									    SC7->C7_IDTXT} )

					AAdd( aArrSldo,{nFreeQT,RecNo()} )
			    EndIf
				dbSkip()
			EndDo
		EndIf
	
		SC7->(dbSkip())
	EndDo		

	If !lVazio
		If !Empty(aArrayF4)
				
			DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0037 PIXEL //"Selecione o Pedido de Compras"

			If ALLTRIM(GETMV("MV_ARQBALA")) != "" // Caso o usuário utilize importação de balança, apresentar coluna com o ID do pedido.
				aCab := {STR0032,STR0038,STR0039,STR0040,STR0041,STR0042,STR0043,STR0044,STR0045, STR0258, STR0257} //"Numero"###"Item"###"Saldo"###"Dt.Entrega"###"Produto"###"Descricao"###"Valor Unit."###"Emissao"###"Local"###"Observaçao"###"ID"
			Else
				aCab := {STR0032,STR0038,STR0039,STR0040,STR0041,STR0042,STR0043,STR0044,STR0045, STR0258} //"Numero"###"Item"###"Saldo"###"Dt.Entrega"###"Produto"###"Descricao"###"Valor Unit."###"Emissao"###"Local"###"Observaçao"
			EndIf

			oQual := TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
			oQual:SetArray(aArrayF4)
			oQual:bLine := { || aArrayF4[oQual:nAT] }

			If !Empty(cVar)
				@ 15  ,4   SAY STR0041 Of oDlg PIXEL SIZE 47 ,9	 //"Produto"
				@ 14  ,30  MSGET cVar PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
			Else
				@ 15  ,4   SAY STR0046 Of oDlg PIXEL SIZE 120 ,9  //'Selecione o Pedido de Compra'
			EndIf

			ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
				
			If nOpca == 1
			
				nItem:=0
				Do Case
					Case oGetDados:Length() > 1 .And. !Empty(oGetDados:GetValue("D1_CODPROD"))
						nItem := oGetDados:Length()
					Case oGetDados:Length() > 1 .And. Empty(oGetDados:GetValue("D1_CODPROD"))
						nItem := oGetDados:Length()-1
					Case oGetDados:Length() == 1 .And. !Empty(oGetDados:GetValue("D1_CODPROD"))
						nItem := oGetDados:Length()
				EndCase
				nItem++
			
				dbSelectArea("SC8")
				dbGoto(aArrSldo[nSavQual][2])
				MVCSC8TOACOLS(aArrSldo[nSavQual][2], nItem, aArrSldo[nSavQual][1],, oGetDados)
			EndIf
			Eval(bListRefresh)
			Eval(bDoRefresh)
		Else
			HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
			lRet := .F.
		EndIf
	Else
		HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
		lRet := .F.
	EndIf
Else
	HELP(2,"TIPODOC",STR0048,"") //"Esta opcao so podera ser utilizada nos Documentos de Entrada Tipo NF Normal"
	lRet := .F.
EndIf
	
RestArea(aAreaSC8)
RestArea(aAreaSC7)
RestArea(aArea)

Return lRet
//TODO
//-------------------------------------------------------------------
/*/{Protheus.doc} MVCSC8TOACOLS

Carrega os dados do Pedido no item especificado.

@author Edson Maricate
@since 14/02/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function MVCSC8TOACOLS(nRecSC8, nItem, nSalPed, cItem, oGetDados)

Local aArea		:= GetArea()
Local aAreaSC8	:= SC8->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local cMoeda    := "1"
Local nPrecoUnit:= 0
Local nTaxa     := 0
Local nY		:= 0
Local nCntFor 	:= 0
Local nTmItem   := FieldDic("D1_ITEM",SD_FSIZE,"SD1")//Tamanho do campo D1_ITEM
Local nNSeq     := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
Local cChaveSwn := ""
Local nLinAtu	:= oGetDados:GetLine()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do item                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nItem == Nil .Or. nItem > oGetDados:Length() 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no oGetDados:aCols.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If oGetDados:AddLine() == nItem
		For ny := 1 to Len(oGetDados:aHeader)
			If Trim(oGetDados:aHeader[ny][2]) == "D1_ITEM"
				oGetDados:SetValue("D1_ITEM", padl(nItem,nTmItem,"0"))
			EndIf
		Next ny
	Endif
	
	nItem := oGetDados:Length()
EndIf

dbSelectArea("SC8")
dbGoto(nRecSC8)

dbSelectArea("SC7")
dbSetOrder(1)
SMSeek(xFilial("SC7")+SC8->C8_NUMPED)

dbSelectArea("SB1")
dbSetOrder(1)
SMSeek(xFilial("SB1")+SC8->C8_CODPROD)

If SC8->(!Eof())
	cCondicao := SC7->C7_COND
	If cPaisLoc != "BRA"
	   cMoeda    := Str(Max(Val(SC7->C7_MOEDA),1))
	   IIf(SC7->C7_TXMOEDA > 0,nTaxa := SC7->C7_TXMOEDA,nTaxa := 0)	   
	EndIf   

	MaFisIniLoad(nItem)
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os demais campos do Pedido                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !oGetDados:SetValue("D1_CODPROD", SC8->C8_CODPROD)
		oGetDados:LoadValue("D1_CODPROD", SC8->C8_CODPROD)
	EndIf
	MaFisLoad("IT_PRODUTO",SC8->C8_CODPROD,nItem)
	
	If !oGetDados:SetValue("D1_CODUM", SC8->C8_CODUM)
		oGetDados:LoadValue("D1_CODUM", SC8->C8_CODUM)
	EndIf 

	If !oGetDados:SetValue("D1_QUANT", nSalPed)
		oGetDados:LoadValue("D1_QUANT", nSalPed)
	EndIf 
	MaFisLoad("IT_QUANT",nSalPed,nItem)			
		
	If cPaisLoc == "BRA"
		If !oGetDados:SetValue("D1_PRCUNI", SC8->C8_PRCUNI)
			oGetDados:LoadValue("D1_PRCUNI", SC8->C8_PRCUNI)
		EndIf
		MaFisLoad("IT_PRCUNI",SC8->C8_PRCUNI,nItem)
		
		If !oGetDados:SetValue("D1_TOTAL", Round((Round(nSalPed,4) * SC8->C8_PRCUNI),2))
			oGetDados:LoadValue("D1_TOTAL", Round((Round(nSalPed,4) * SC8->C8_PRCUNI),2))
		EndIf
		MaFisLoad("IT_VALMERC",Round((Round(nSalPed,4) * SC8->C8_PRCUNI),2),nItem)						  
								  
	Else
	
		nPrecoUnit  := xMoeda(SC8->C8_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
		
		If !oGetDados:SetValue("D1_PRCUNI", nPrecoUnit)
			oGetDados:LoadValue("D1_PRCUNI", nPrecoUnit)
		EndIf
		MaFisLoad("IT_PRCUNI",nPrecoUnit,nItem)
							
	   	nPrecoUnit  := xMoeda(SC8->C8_PRCUNI,Val(cMoeda),Val(M->F1_MOEDA),M->F1_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
		
		If !oGetDados:SetValue("D1_TOTAL", Round((Round(nSalPed,4) * nPrecoUnit),2))
			oGetDados:LoadValue("D1_TOTAL", Round((Round(nSalPed,4) * nPrecoUnit),2))
		EndIf
		MaFisLoad("IT_VALMERC",Round((Round(nSalPed,4) * nPrecoUnit),2),nItem)						  						  
							  
	EndIf

	If !oGetDados:SetValue("D1_LOCAL", SC8->C8_LOCAL)
		oGetDados:LoadValue("D1_LOCAL", SC8->C8_LOCAL)
	EndIf

	If !oGetDados:SetValue("D1_DESCRI", SC8->C8_DESCRI)    
		oGetDados:LoadValue("D1_DESCRI", SC8->C8_DESCRI)
	EndIf

	If !oGetDados:SetValue("D1_CODCAT", SC8->C8_CODCAT)
		oGetDados:LoadValue("D1_CODCAT", SC8->C8_CODCAT)
	EndIf 

	If !oGetDados:SetValue("D1_TES", SC8->C8_TES)
		oGetDados:LoadValue("D1_TES", SC8->C8_TES)
	EndIf				
	MaFisAlt("IT_TES",SC8->C8_TES,nItem)
	MaFisLoad("IT_TES",SC8->C8_TES,nItem)
	MaAvalTes("E",SC8->C8_TES)					
	
	If !oGetDados:SetValue("D1_VALDESC", SC8->C8_VALDESC)
		oGetDados:LoadValue("D1_VALDESC", SC8->C8_VALDESC)
	EndIf  
	MaFisAlt("IT_DESCONTO",SC8->C8_VALDESC,nItem)
	MaFisLoad("IT_DESCONTO",SC8->C8_VALDESC,nItem)
	
	If !oGetDados:SetValue("D1_CFOP", SC8->C8_CFOP) 
		oGetDados:LoadValue("D1_CFOP", SC8->C8_CFOP)
	EndIf
	MaFisLoad("IT_CF",SC8->C8_CFOP,nItem)
	
	If !oGetDados:SetValue("D1_CLASFIS", POSICIONE("SB1",1,SC8->C8_CODPROD,"B1_ORIGEM")+POSICIONE("SF4",1,SC8->C8_TES,"F4_SITTRIB"))
		oGetDados:LoadValue("D1_CLASFIS", POSICIONE("SB1",1,SC8->C8_CODPROD,"B1_ORIGEM")+POSICIONE("SF4",1,SC8->C8_TES,"F4_SITTRIB"))
	EndIf

	If !oGetDados:SetValue("D1_DESCONT", SC8->C8_DESCONT)
		oGetDados:LoadValue("D1_DESCONT", SC8->C8_DESCONT)
	EndIf     

	If !oGetDados:SetValue("D1_SEGUM", SC8->C8_SEGUM)
		oGetDados:LoadValue("D1_SEGUM", SC8->C8_SEGUM)
	EndIf

	If !oGetDados:SetValue("D1_UNSVEN", SMConvUM(SC8->C8_CODPROD,nSalPed,"2"))
		oGetDados:LoadValue("D1_UNSVEN", SMConvUM(SC8->C8_CODPROD,nSalPed,"2"))
	EndIf 

	If !oGetDados:SetValue("D1_OPER", SC8->C8_OPER)
		oGetDados:LoadValue("D1_OPER", SC8->C8_OPER)											
	EndIf

	oGetDados:LoadValue("D1_NUMPED", SC8->C8_NUMPED)
	oGetDados:LoadValue("D1_FILPED", SC8->C8_FILIAL)
	oGetDados:LoadValue("D1_ITEMPC", SC8->C8_ITEM)

	If !oGetDados:SetValue("D1_REFNFE", SC8->C8_REFNFE)
		oGetDados:LoadValue("D1_REFNFE", SC8->C8_REFNFE)											
	EndIf

	If !oGetDados:SetValue("D1_NRE", SC8->C8_NRE)
		oGetDados:LoadValue("D1_NRE", SC8->C8_NRE)											
	EndIf

	If !oGetDados:SetValue("D1_QUANEXP", SC8->C8_QUANEXP)
		oGetDados:LoadValue("D1_QUANEXP", SC8->C8_QUANEXP)											
	EndIf
	
	MaFisEndLoad(nItem)
	If !Empty(M->F1_PESSOA) .And. SA1->( MsSeek(xFilial("SA1") + M->F1_PESSOA ) ) .And. SA1->A1_EST == "EX"
		cChaveSWN := xFilial("SWN")+SC8->C8_NUMPED+Space(Len(SF1->F1_SERIE)+3)+SC8->C8_PESSOA+"1"+SC8->C8_ITEM
		SWN->( DbSetOrder(1) )
		If SWN->( MsSeek(cChaveSWN) )// Na alteracao se encontrou registro na tabela SWN cria registro no aColsSWN - DI 
			Aadd(aColsSWN, {oGetDados:aCols[nItem][nNSeq],CriaACols("SWN",aHeadSWN,.F.,cChaveSWN	,1)})
		EndIf		
	EndIf
EndIf

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificacao para manter os valores do rodape do Documento de    ³
//³Saida IGUAIS aos valores do Pedido de Compra                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/  		
If SC8->C8_BASEICM > 0 
 	MaFisAlt("IT_BASEICM",SC8->C8_BASEICM,nItem)
	MaFisLoad("IT_BASEICM",SC8->C8_BASEICM,nItem)				
EndIf
If SC8->C8_PICM > 0 
	MaFisAlt("IT_ALIQICM",SC8->C8_PICM,nItem)
	MaFisLoad("IT_ALIQICM",SC8->C8_PICM,nItem)				
EndIf
If SC8->C8_VALICM > 0 
 	MaFisAlt("IT_VALICM",SC8->C8_VALICM,nItem)
	MaFisLoad("IT_VALICM",SC8->C8_VALICM,nItem)				
EndIf
If SC8->C8_BRICMS > 0 
 	MaFisAlt("IT_BASESOL",SC8->C8_BRICMS,nItem)
	MaFisLoad("IT_BASESOL",SC8->C8_BRICMS,nItem)				
EndIf
If SC8->C8_ICMSRET > 0
	MaFisAlt("IT_VALSOL",SC8->C8_ICMSRET,nItem)
	MaFisLoad("IT_VALSOL",SC8->C8_ICMSRET,nItem)
EndIf
If SC8->C8_IPI > 0
	MaFisAlt("IT_ALIQIPI",SC8->C8_IPI,nItem)
	MaFisLoad("IT_ALIQIPI",SC8->C8_IPI,nItem)
EndIf
If SC8->C8_BASEIPI > 0
	MaFisAlt("IT_BASEIPI",SC8->C8_BASEIPI,nItem)
	MaFisLoad("IT_BASEIPI",SC8->C8_BASEIPI,nItem)
EndIf
If SC8->C8_VALIPI > 0
	MaFisAlt("IT_VALIPI",SC8->C8_VALIPI,nItem)
	MaFisLoad("IT_VALIPI",SC8->C8_VALIPI,nItem)
EndIf
If SC8->C8_BASEISS > 0
	MaFisAlt("IT_BASEISS",SC8->C8_BASEISS,nItem)
	MaFisLoad("IT_BASEISS",SC8->C8_BASEISS,nItem)
EndIf 
If SC8->C8_ALIQISS > 0
	MaFisAlt("IT_ALIQISS",SC8->C8_ALIQISS,nItem)
	MaFisLoad("IT_ALIQISS",SC8->C8_ALIQISS,nItem)
EndIf
If SC8->C8_VALISS > 0
	MaFisAlt("IT_VALISS",SC8->C8_VALISS,nItem)
	MaFisLoad("IT_VALISS",SC8->C8_VALISS,nItem)
EndIf
   	If SC8->C8_BASECSL > 0 
 	MaFisAlt("IT_BASECSL",SC8->C8_BASECSL,nItem)
	MaFisLoad("IT_BASECSL",SC8->C8_BASECSL,nItem)				
EndIf	   		
If SC8->C8_BASEPIS > 0 
 	MaFisAlt("IT_BASEPIS",SC8->C8_BASEPIS,nItem)
	MaFisLoad("IT_BASEPIS",SC8->C8_BASEPIS,nItem)				
EndIf			
If SC8->C8_BASECOF > 0 
 	MaFisAlt("IT_BASECOF",SC8->C8_BASECOF,nItem)
	MaFisLoad("IT_BASECOF",SC8->C8_BASECOF,nItem)				
EndIf 
If SC8->C8_ALIQCSL > 0 
 	MaFisAlt("IT_ALIQCSL",SC8->C8_ALIQCSL,nItem)
	MaFisLoad("IT_ALIQCSL",SC8->C8_ALIQCSL,nItem)				
EndIf 
If SC8->C8_ALIQCOF > 0 
 	MaFisAlt("IT_ALIQCOF",SC8->C8_ALIQCOF,nItem)
	MaFisLoad("IT_ALIQCOF",SC8->C8_ALIQCOF,nItem)				
EndIf
If SC8->C8_ALIQPIS > 0    
 	MaFisAlt("IT_ALIQPIS",SC8->C8_ALIQPIS,nItem)
	MaFisLoad("IT_ALIQPIS",SC8->C8_ALIQPIS,nItem)				
EndIf			
If SC8->C8_VALCOF > 0 
 	MaFisAlt("IT_VALCOF",SC8->C8_VALCOF,nItem)
	MaFisLoad("IT_VALCOF",SC8->C8_VALCOF,nItem)
EndIf
If SC8->C8_VALPIS > 0 
 	MaFisAlt("IT_VALPIS",SC8->C8_VALPIS,nItem)
	MaFisLoad("IT_VALPIS",SC8->C8_VALPIS,nItem)				
EndIf		
If SC8->C8_VALCSLL > 0 
 	MaFisAlt("IT_VALCSL",SC8->C8_VALCSLL,nItem)
	MaFisLoad("IT_VALCSL",SC8->C8_VALCSLL,nItem)				
EndIf

//Carrega no array o numero do pedido para averiguação do Tipo de Frete
AAdd(aCabPed,{SC8->C8_NUMPED})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Item possui rateio no pedido.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M2M040ItRa(nItem)

CalcPeso(3)//tratamento para alimentar os campos de peso no cabecalho.

oGetDados:GoLine(nLinAtu)

RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aAreaSC8)
RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040E1

Rotina de integracao com o modulo financeiro 

@author Claudio Silva
@since 15/12/2008
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function M2M040E1(oModelAct, nOpc, aRecSE1)

Local aArea     	:= GetArea()
Local nX        	:= 0
Local nxI       	:= 0
Local nValBrut  	:= 0
Local nBaseDup
Local oModelSD1

Default oModelAct	:= FwModelActive()
Default aRecSE1		:= {}

CarTpTit()

If cPaisLoc != "BRA"
   cMoedaCor := SF1->F1_MOEDA
EndIf

oModelSF1 	:= oModelAct:GetModel("SF1MASTER")
oModelSD1 	:= oModelAct:GetModel("SD1DETAIL")

If nOpc == 1

	For nxI := 1 To oModelSD1:Length()
		oModelSD1:GoLine(nxI)
		If !oModelSD1:IsDeleted()		
			//Busco o item original, para saber se o valor devolvido é diferente do original.
			SD2->(dbSetOrder(1))
			If SD2->(SMSeek(xFilial("SD2")+oModelSD1:GetValue("D1_NFORI")+oModelSD1:GetValue("D1_SERIORI")+oModelSF1:GetValue("F1_PESSOA")+"1"+oModelSD1:GetValue("D1_ITEMORI")))
				//Verifica se o valor original é diferente do atual, aplicando regra de 3.
				If oModelSD1:GetValue("D1_QUANT") <> SD2->D2_QUANT
					nBaseDup := SD2->D2_BASEDUP
					
					If GetMv("MV_FRETDEV") == "1"
						nBaseDup -= SD2->D2_FRETE
					EndIf
					
					nValBrut+=(nBaseDup * oModelSD1:GetValue("D1_QUANT")) / SD2->D2_QUANT
				Else
					nBaseDup := SD2->D2_BASEDUP
					
					If GetMv("MV_FRETDEV") == "1"
						nBaseDup -= SD2->D2_FRETE
					EndIf
					
					nValBrut += nBaseDup
				EndIf
			EndIf
		EndIf
	Next nxI

EndIf

If oModelSF1:GetValue("F1_VOUCHER") != 1
	If nOpc == 1 .And. nValBrut > 0
		SA1->(dbSetOrder(1))
		SA1->(SMSeek(xFilial("SA1")+SF1->F1_PESSOA))
		
		dbSelectArea("SE1")
		RecLock("SE1", .T.)
			SE1->E1_FILIAL      := xFilial("SE1")
			SE1->E1_SERIE 		:= SF1->F1_SERIE
			SE1->E1_NUM   		:= SF1->F1_DOC
			SE1->E1_TIPO  		:= MVCRNEG
			SE1->E1_CODCAT		:= oModelAct:GetValue("SE2FINANC", "FIN_CODCAT")
			SE1->E1_EMISSAO		:= SF1->F1_EMISSAO
			SE1->E1_DTDIGIT		:= dDataBase()
			SE1->E1_PESSOA		:= SF1->F1_PESSOA
			SE1->E1_NOME		:= SA1->A1_NOME
			SE1->E1_MOEDA		:= cMoedaCor
			SE1->E1_PARCELA		:= ""
			SE1->E1_VENCTO		:= dDataBase()
			SE1->E1_VENCORI		:= SE1->E1_VENCTO
			SE1->E1_VENCREA		:= DataValida(dDataBase(), POSICIONE("SA1",1,SF1->F1_PESSOA,"A1_VENCIM"))
			SE1->E1_VALOR		:= nValBrut
			SE1->E1_SALDO		:= nValBrut
			SE1->E1_DESCRI    	:= "CREDITO DE DEVOLUCAO"
			SE1->E1_ORIGEM	   	:= "SM2M040"
		
			If cPaisLoc != "BRA"
			   SE1->E1_VLCRUZ		:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,SE1->E1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			EndIf
	
			SE1->E1_FILORIG		:= cFilAnt
			SE1->E1_FLUXO		:= "1" //"Sim"    			
			SE1->E1_CNAB 		:= "2"
		MsUnlock()
	
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorno dos titulos de credito                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aRecSE1)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estorno dos titulos financeiros                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SE1")
			dbGoto(aRecSE1[nX])	
			If RecLock('SE1',.F.)
				DbDelete()
				MsUnlock()
			EndIf
		Next
	
	EndIf
EndIf

RestArea(aArea)

Return .T.

//-----------------------------------------------------------------------
/*/{Protheus.doc} MVC040ORIG

Interface de visualizacao dos documentos de entrada para devolucao de mercadorias

@author Edson Maricate
@since 07/03/2002
@version 1.0
@obs 19/05/2008 - Daniel Matos - Tratar a validação dos campos de origem na validação da linha do grid.
/*/
//-----------------------------------------------------------------------
Function MVC040ORIG(oModelAct, cDocOri, cSerieOri, cItemOri)

Local nSavQual
Local aList			:= {}
Local aArea     	:= GetArea()
Local nOpca			:= 0
Local cPessoa		:= ""
Local cProduto		:= ""
Local nX			:= 0
Local cFilCod   	:= ""
Local lGeraList 	:= .T.
Local nTmItem   	:= FieldDic("D1_ITEM", SD_FSIZE, "SD1")//Tamanho do campo D1_ITEM
Local nItem     	:= 0            
Local nSalNF		:= 0
Local nTamDoc 		:= 0 
Local nTamPrd 		:= 0
Local nCount    	:= 0
Local oOk       	:= LoadBitmap(GetResources(), "LBOK")
Local oNo       	:= LoadBitmap(GetResources(), "LBNO")
Local aParam    	:= {}
Local cSerie    	:= Space(Len(SF2->F2_SERIE))
Local cNFDe     	:= Space(Len(SF2->F2_DOC))
Local cNFAte    	:= Space(Len(SF2->F2_DOC))
Local cNomPerg  	:= FunName()+xFilial("SF1")
Local lTodas 		:= .F.
Local cTesInfo		:= ""
Local cTesInfo2		:= ""
Local cNfOri 		:= ""
Local cSerOri  		:= ""
Local lRet			:= .T.

Private aNFItem		:= {" "}
Private oGetDados

Default cDocOri		:= ""
Default cSerieOri	:= ""
Default cItemOri	:= ""

If !EMPTY(cDocOri) .AND. !EMPTY(cSerieOri) .AND. !EMPTY(cItemOri)

	oGetDados 	:= oModelAct:GetModel("SD1DETAIL")
	
	If oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|2|4"

		If oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2" //Devolucao

			If oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2"
				MaFisIni(oModelAct:GetValue("SF1MASTER", "F1_PESSOA"), "C", "D", Nil, aRelImp,, .F.)
			Endif

			dbSelectArea("SD2")
			dbSetOrder(13) //D2_FILIAL, D2_DOC, D2_SERIE, D2_PESSOA, D2_ITEM, D2_TIPO
			If SMSeek(xFilial("SD2")+cDocOri+cSerieOri+oModelAct:GetValue("SF1MASTER", "F1_PESSOA")+cItemOri+"1")
				nSalNF	:= SD2->D2_QUANT - SD2->D2_QTDDEV
								
				For nx := 1 to oGetDados:Length()
					oGetDados:GoLine(nx)								
					If oGetDados:GetValue("D1_CODPROD") == SD2->D2_CODPROD .And. ;
						oGetDados:GetValue("D1_NFORI") == SD2->D2_DOC .And. ;
						oGetDados:GetValue("D1_SERIORI") == SD2->D2_SERIE .And.;
						oGetDados:GetValue("D1_ITEMORI") == SD2->D2_ITEM .And. ;
						!oGetDados:IsDeleted()
						nSalNF -= oGetDados:GetValue("D1_QUANT")
					EndIf
				Next
						
				If nSalNF > 0
					aAdd(aList, {.T.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(nSalNF,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),nSalNF}})
				EndIf
			EndIf

		ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "1" //Normal

			dbSelectArea("SD2")
			dbSetOrder(13) //D2_FILIAL, D2_DOC, D2_SERIE, D2_PESSOA, D2_ITEM, D2_TIPO
			If SMSeek(xFilial("SD2")+cDocOri+cSerieOri+oModelAct:GetValue("SF1MASTER", "F1_PESSOA")+cItemOri)				
				While 	!SD2->(EOF()) .AND. xFilial("SD2") == SD2->D2_FILIAL .AND. SD2->D2_DOC == cDocOri .AND. SD2->D2_SERIE == cSerieOri .AND. ; 
						SD2->D2_PESSOA == oModelAct:GetValue("SF1MASTER", "F1_PESSOA") .AND. SD2->D2_ITEM == cItemOri
						  
					If oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|4" .AND. SF4TIPOD(SD2->D2_TES) == "R"				
						nSalNF	:= SD2->D2_QUANT - SD2->D2_QTDDEV
						For nx := 1 to oGetDados:Length()
							oGetDados:GoLine(nx)								
							If oGetDados:GetValue("D1_CODPROD") == SD2->D2_CODPROD .And. ;
								oGetDados:GetValue("D1_NFORI") == SD2->D2_DOC .And. ;
								oGetDados:GetValue("D1_SERIORI") == SD2->D2_SERIE .And.;
								oGetDados:GetValue("D1_ITEMORI") == SD2->D2_ITEM .And. ;
								!oGetDados:IsDeleted()
								nSalNF -= oGetDados:GetValue("D1_QUANT")
							EndIf
						Next

						If nSalNF > 0  .And. ((SD2->D2_TIPO =="1" .OR. SD2->D2_TIPO == "4") .AND. (SF4TIPOD(SD2->D2_TES)!= "D"))
							nTamDoc := Len(SB6->B6_DOC)
							nTamPrd := Len(SB6->B6_PRODUTO)
							SB6->(dbSetOrder(1))
							SB6->(SMSeek(xFilial("SB6")+SD2->D2_CODPROD+SD2->D2_PESSOA+SD2->D2_IDENTB6))
							If SB6->(!Eof()) .And. SB6->B6_SALDO > 0
								aAdd(aList,{.T.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(SB6->B6_SALDO,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),SB6->B6_SALDO}})
							EndIf
						EndIf
					EndIf
										
					SD2->(DbSkip())
				EndDo
			EndIf				
		EndIf

		If Len(aList) > 0
			aAddItens(aList, "1")
		Else
			HELP(2,"NAODEV",STR0068,STR0069) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
			lRet := .F.
		EndIf
		
	ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7"

		dbSelectArea("SD1")
		dbSetOrder(15)
		If SMSeek(xFilial("SD1")+cDocOri+cSerieOri+oModelAct:GetValue("SF1MASTER", "F1_PESSOA")+cItemOri+"1") //D1_FILIAL, D1_DOC, D1_SERIE, D1_PESSOA, D1_ITEM, D1_TIPO
			While !SD1->(EOF()) .AND. xFilial("SD1") == SD1->D1_FILIAL .AND. SD1->D1_DOC == cDocOri .AND. SD1->D1_SERIE == cSerieOri .AND. ; 
						SD1->D1_PESSOA == oModelAct:GetValue("SF1MASTER", "F1_PESSOA") .AND. SD1->D1_ITEM == cItemOri 
				If !SD1->D1_TIPO $ "3|6|7"
					lGeraList := .T.
					For nx := 1 to oGetDados:Length()
						oGetDados:GoLine(nx)								
						If oGetDados:GetValue("D1_CODPROD") == SD1->D1_CODPROD .And. ;
							oGetDados:GetValue("D1_NFORI") == SD1->D1_DOC .And. ;
							oGetDados:GetValue("D1_SERIORI") == SD1->D1_SERIE .And.;
							oGetDados:GetValue("D1_ITEMORI") == SD1->D1_ITEM .And. ;
							!oGetDados:IsDeleted()
							lGeraList := .F.
						EndIf
					Next
						
				EndIf
					
				If lGeraList .And. SD1->D1_TIPO == "1"
					aAdd(aList,{.T.,D1_DOC,D1_SERIE,D1_ITEM,D1_CODPROD,D1_EMISSAO,TransForm(D1_QUANT,PesqPict("SD1","D1_QUANT")),Transform(D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),SD1->D1_LOTE,SD1->D1_DTFABRI,SD1->D1_DTVALID, SD1->(RecNo())})
				EndIf
				 	
				SD1->( dbSkip() )
			EndDo
		EndIf			

		If Len (aList) > 0
			aAddItens(aList, "2")
		Else
			HELP(2,"NAODEV",STR0071,STR0069) //"Nao existem documentos de entrada disponiveis para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
			lRet := .F.
		EndIf
	
	EndIf
		
Else

	oGetDados 	:= oModelAct:GetModel("SD1DETAIL")
	cPessoa		:= oModelAct:GetValue("SF1MASTER", "F1_PESSOA")
	cProduto	:= oGetDados:GetValue("D1_CODPROD")

	aAdd(aParam,{1,"Serie da Nota Fiscal",	cSerie,"@!",".T.","",".T.",30,.F.})  //"Serie da Nota Fiscal"
	aAdd(aParam,{1,"Nota fiscal inicial",	cNFDe,"@!",".T.","",".T.",30,.F.})  //"Nota fiscal inicial"
	aAdd(aParam,{1,"Nota fiscal final",		cNFAte,"@!",".T.","",".T.",30,.T.})  //"Nota fiscal final"
	
	LoadParams(cNomPerg, @aParam)

	If oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7"
		For nx := 1 to oGetDados:Length()
			oGetDados:GoLine(nX) 
		    If !oGetDados:IsDeleted()
				cNfOri  := oGetDados:GetValue("D1_NFORI")
				cSerOri := oGetDados:GetValue("D1_SERIORI")
				Exit
			Endif
		Next nx	
	EndIf
		
	If !Empty(cNfOri) .Or. ParamBox(aParam,"Selecionar Documentos",,,,,,,,cNomPerg,.T.,.T.)
		If !Empty(cNfOri)
			LoadParams(cNomPerg, @aParam)
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Salva os parametros.                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ParamSave(cNomPerg,aParam,"1")
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Transfere os valores escolhidos nos paramentros para as       ³
		//³variaveis usadas no programa.                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSerie := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
		cNFDe  := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
		cNFAte := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
	
		dbSelectArea("SB6")
		dbSetOrder(5)
		
		If (oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|2|4")
			If 	!Empty(oModelAct:GetValue("SF1MASTER", "F1_TIPO")) .And. !Empty(oModelAct:GetValue("SF1MASTER", "F1_FORMUL")) .And.; 
				!Empty(oModelAct:GetValue("SF1MASTER", "F1_PESSOA")) .And. !Empty(oModelAct:GetValue("SF1MASTER", "F1_EMISSAO"))
	
				If oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2"
					MaFisIni(oModelAct:GetValue("SF1MASTER", "F1_PESSOA"), "C", "D", Nil, aRelImp,, .F.)
				Endif
		
				If MaFisFound("NF")
					cCodFil := xFilial("SD2")
		
					If oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2" //Devolucao
	
						dbSelectArea("SD2")
						dbSetOrder(4)
						SMSeek(cCodFil+oModelAct:GetValue("SF1MASTER", "F1_PESSOA"))
						While !Eof() .And. cCodFil+cPessoa==SD2->D2_FILIAL+SD2->D2_PESSOA
							If 	SD2->D2_SERIE == cSerie .and. ;
								SD2->D2_DOC >= cNFDe .and. SD2->D2_DOC <= cNFAte
								nSalNF	:= SD2->D2_QUANT-SD2->D2_QTDDEV
								lGeraList:=.T.
								For nx := 1 to oGetDados:Length()
									oGetDados:GoLine(nx)								
									If oGetDados:GetValue("D1_CODPROD") == SD2->D2_CODPROD .And. ;
										oGetDados:GetValue("D1_NFORI") == SD2->D2_DOC .And. ;
										oGetDados:GetValue("D1_SERIORI") == SD2->D2_SERIE .And.;
										oGetDados:GetValue("D1_ITEMORI") == SD2->D2_ITEM .And. ;
										!oGetDados:IsDeleted()
										lGeraList := .F.
										nSalNF -= oGetDados:GetValue("D1_QUANT")
									EndIf
								Next
	
								If nSalNF > 0 .And. lGeraList .And. SD2->D2_TIPO == "1"
									aAdd(aList,{.F.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(nSalNF,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),nSalNF}})
								EndIf
							EndIf
							dbSkip()
						EndDo
					
					ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "1" //Normal
			
						dbSelectArea("SD2")
						dbSetOrder(4)
						dbGoTop()
						SMSeek(cCodFil+oModelAct:GetValue("SF1MASTER", "F1_PESSOA"))
						While !Eof() .And. cCodFil+cPessoa == SD2->D2_FILIAL+SD2->D2_PESSOA
							If	SD2->D2_SERIE == cSerie .and. SD2->D2_DOC >= cNFDe .and. SD2->D2_DOC <= cNFAte .and.;
								(oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "1|4".and.(SF4TIPOD(SD2->D2_TES) == "R"))			                                                                 			
								nSalNF	:= SD2->D2_QUANT - SD2->D2_QTDDEV
								lGeraList := .T.
								
								For nx := 1 to oGetDados:Length()
									oGetDados:GoLine(nx)								
									If oGetDados:GetValue("D1_CODPROD") == SD2->D2_CODPROD .And. ;
										oGetDados:GetValue("D1_NFORI") == SD2->D2_DOC .And. ;
										oGetDados:GetValue("D1_SERIORI") == SD2->D2_SERIE .And.;
										oGetDados:GetValue("D1_ITEMORI") == SD2->D2_ITEM .And. ;
										!oGetDados:IsDeleted()
										lGeraList := .F.
										nSalNF -= oGetDados:GetValue("D1_QUANT")
									EndIf
								Next
			
								If nSalNF > 0 .And. lGeraList .And.	((SD2->D2_TIPO =="1" .OR. SD2->D2_TIPO =="4") .AND. (SF4TIPOD(SD2->D2_TES) != "D"))
									nTamDoc := Len(SB6->B6_DOC)
									nTamPrd := Len(SB6->B6_PRODUTO)
									SB6->(dbSetOrder(1))
									SB6->(SMSeek(xFilial("SB6")+SD2->D2_CODPROD+SD2->D2_PESSOA+SD2->D2_IDENTB6))
									If SB6->(!Eof()) .And. SB6->B6_SALDO > 0
										aAdd(aList,{.F.,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(SB6->B6_SALDO,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID, {SD2->(RecNo()),SB6->B6_SALDO}})
									EndIf
								EndIf
							EndIf				
							dbSkip()
						EndDo
					EndIf
				
					If !Empty(aList)
						aSort(aList, 1, Len(aList), {|aLine1, aLine2| aLine1[2]+aLine1[3]+aLine1[4] < aLine2[2]+aLine2[3]+aLine2[4] })
	
						DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0064 PIXEL  //"Selecione o Documento de Saida"
						
						@ 15,190 CHECKBOX oTodos VAR lTodas PROMPT "Inverter Seleção" SIZE 53,8 PIXEL ;
						ON CHANGE {|| nCount := 0 ,aEval(aList,{|x| nCount++, Marca(aList,nCount,oBrw, M->F1_TIPO)  }),oBrw:Refresh() } //"Selecionar Todas"
						
						@ 29,3 LISTBOX oBrw Fields HEADER "",STR0065,STR0033,STR0038,STR0041,STR0044,STR0066,STR0067,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
						SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw, M->F1_TIPO) ) PIXEL
						oBrw:SetArray( aList )
						oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
						
						If !Empty(cProduto)
							@ 15  ,4   SAY STR0041 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
							@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
						Else
							@ 15  ,4   SAY STR0064 Of oDlg PIXEL SIZE 120 ,9  //"Selecione o Documento de Saida"
			
						EndIf
			
						ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()})
	
					Else
						HELP(2,"NAODEV",STR0068,STR0069) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
						lRet := .F.
					EndIf
				Else
					HELP(2,"NAODEV",STR0068,STR0069) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
					lRet := .F.
				EndIf
			
				If nOpca <> 0
					aAddItens(aList, "1")
				EndIf
			Else
				HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
				lRet := .F.
			EndIf
		
		ElseIf oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "3|6|7"
		
			If MaFisFound("NF")
				cFilCod := xFilial("SD1")
	
				dbSelectArea("SD1")
				dbSetOrder(7)
				SMSeek(cFilCod+M->F1_PESSOA)
				While !SD1->( Eof() ) .And. cFilCod+cPessoa==SD1->D1_FILIAL+SD1->D1_PESSOA
					If 	SD1->D1_SERIE == cSerie .and.;
						SD1->D1_DOC >= cNFDe .and. SD1->D1_DOC <= cNFAte .and.;
						!( SD1->D1_TIPO $ "3|6|7" )
						lGeraList:=.T.
						For nx := 1 to oGetDados:Length()
							oGetDados:GoLine(nx)								
							If oGetDados:GetValue("D1_CODPROD") == SD1->D1_CODPROD .And. ;
								oGetDados:GetValue("D1_NFORI") == SD1->D1_DOC .And. ;
								oGetDados:GetValue("D1_SERIORI") == SD1->D1_SERIE .And.;
								oGetDados:GetValue("D1_ITEMORI") == SD1->D1_ITEM .And. ;
								!oGetDados:IsDeleted()
								lGeraList := .F.
							EndIf
						Next
						
						If lGeraList .And. SD1->D1_TIPO == "1" .And. (Empty(cNfOri) .Or. ((D1_DOC == cNfOri).And. (D1_SERIE == cSerOri)))
							aAdd(aList,{.F.,D1_DOC,D1_SERIE,D1_ITEM,D1_CODPROD,D1_EMISSAO,TransForm(D1_QUANT,PesqPict("SD1","D1_QUANT")),Transform(D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),SD1->D1_LOTE,SD1->D1_DTFABRI,SD1->D1_DTVALID, SD1->(RecNo())})
						EndIf
					EndIf 	
					SD1->( dbSkip() )
				EndDo 
	
				If !Empty(aList)
					DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0070 PIXEL  //"Selecione o Documento de Entrada"
					@ 29,3 LISTBOX oBrw Fields HEADER "",STR0065,STR0033,STR0038,STR0041,STR0044,STR0066,STR0067,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
					SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw, M->F1_TIPO) ) PIXEL
					oBrw:SetArray( aList )
					oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
					
					If !Empty(cProduto)
						@ 15  ,4   SAY STR0041 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
						@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
					Else
						@ 15  ,4   SAY STR0070 Of oDlg PIXEL SIZE 120 ,9  //"Selecione o Documento de Entrada"
					EndIf
					ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()})
				Else
					HELP(2,"NAODEV",STR0071,STR0069) //"Nao existem documentos de entrada disponiveis para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
					lRet := .F.
				EndIf
				
				If nOpca <> 0
					aAddItens(aList, "2")
				EndIf	
			Else
				HELP(2,"CABOK",STR0049,STR0050) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
				lRet := .F.
			EndIf
		Else
			HELP(2,"TIPONF",STR0072,"")  //"Esta opcao so podera ser utilizada nos Documentos de Devolucao de Saida."
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aArea)

Pergunte("M2M040", .F.)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FSALPODER3

Verifica quantidade movimentado analisando se há saldo na SB6.

@author Rafael Almeida
@since 23/03/2010
@param cProduto, Tipo Caracter, Produto movimentado.
@param cPessoa,Tipo Caracter, Pessoa do Documento.
@param cIdentB6, Tipo Caracter, Identificação do movimento na tabela SB6.
@param nQtde, Tipo Numerico, Quantidade movimentada.
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function FSalPoder3(cProduto, cPessoa, cIdentB6, nQtde)

Local aAreSB6 := {}
Local lRetFun := .T.

dbSelectArea("SB6")
aAreSB6:=GetArea()
dbSetOrder(1)

If SB6->(SMSeek(xFilial("SB6")+cProduto+cPessoa+cIdentB6))
	While ( !Eof() .And.	xFilial("SB6") == SB6->B6_Filial .And.;
							cProduto == SB6->B6_Produto .And.;
							cPessoa == SB6->B6_CliFor .And.;
							cIdentB6 == SB6->B6_Ident)	
							
			If (SB6->B6_Poder3=="R" )
				If (nQtde > SB6->B6_Saldo)
					lRetFun:=.F.
					Help(2,"SALDOPODER3",STR0134,STR0135)
					Exit
				EndIf
			EndIf
			
		SB6->(DbSkip())
	EndDo
EndIf

RestArea(aAreSB6)

Return lRetFun

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040VLDSOMA

Validacao do total do item = quantidade * preco unitario 

@author Fernando Machima
@since 29/05/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040VLDSOMA(oModelAct)

Local lRet			:= .T.
Local nQuant		:= 0
Local nPreco		:= 0
Local nDif			:= 0
Local cMoeda    	:= ""
Local nDecs     	:= 0

Default oModelAct	:= FwModelActive()

If Valtype(oModelAct) == "O" 
	cMoeda 	:= Str(Max(Val(oModelAct:GetValue("SF1MASTER", "F1_MOEDA")),1),1)
Else
	cMoeda 	:= Str(Max(Val(M->F1_MOEDA),1),1)
EndIf

nDecs	:= MsDecimais(cMoeda)

If oModelAct:GetValue("SD1DETAIL", "D1_QUANT") > 0
	nQuant := oModelAct:GetValue("SD1DETAIL", "D1_QUANT")
EndIf

If oModelAct:GetValue("SD1DETAIL", "D1_PRCUNI") > 0
	nPreco := oModelAct:GetValue("SD1DETAIL", "D1_PRCUNI")
EndIf

nDif := Abs(NoRound(nQuant * nPreco, nDecs) - oModelAct:GetValue("SD1DETAIL", "D1_TOTAL"))

If nDif > (1/(10 ** nDecs))
	HELP(2, "TOTAL", STR0059, STR0060) //"Valor total invalido."###"Verifique o valor informado."
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MARCA

Função para marcar e atualizar o flag de seleção

@author Wilson Jorde Tedokon
@since 29/03/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static function Marca(aItens,nAt,oBrw,tipo)

Local cNfOri     := ""
Local cSerOri    := ""
Local nX         := 0
Local nTam       := Len(aItens)
Local lOk        := .T.

Default tipo 	:= "1"

If tipo $ "6|7"
	Begin Sequence
	
	If  !aItens[nAt,1]
		cNfOri := aItens[nAt, 2]
		cSerori:= aitens[nAt, 3]
	    For nX:= 1 To nTam
	    	If nX == nAt  //propria linha ignora
	    		Loop
	    	EndIf
	    	If  aItens[nX,1] .And. ((aItens[nX, 2] <> cNfOri) .Or. (aitens[nX, 3] <> cSerori))
	    		HELP(2, "NFORI", STR0255, STR0256)
	    		lOk := .F.
	    		Exit
	    	EndIf    			
	     Next nX
	EndIf
	
	End Sequence
	
	If  lOk
	  	aItens[nAt,1] := !aItens[nAt,1]
	EndIf
Else
	aItens[nAt,1] := !aItens[nAt,1]
EndIf

oBrw:Refresh() 
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AADDITENS

Adiciona itens na getdados com origem de outras notas

@author Wilson Jorde Tedokon
@since 29/03/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static function aAddItens(aItens, cTipo)

Local nItem   	:= 0
Local nI      	:= 0
Local nY      	:= 0
Local nTmItem	:= FieldDic("D1_ITEM",SD_FSIZE,"SD1")//Tamanho do campo D1_ITEM
Local oLog    	:= Logger():New(STR0241)
Local cUFAnt  	:= MafisRet(,"NF_UFORIGEM")
Local oModelAct	:= FwModelActive()
Local oModelSF1	:= oModelAct:GetModel("SF1MASTER")
Local oModelSD1	:= oModelAct:GetModel("SD1DETAIL")
Local nTamSD1	:= oModelSD1:Length()
Local nLinSD1	:= oModelSD1:GetLine()
Local aErro

Private aCols  	:= oModelSD1:aCols
Private aHeader	:= oModelSD1:aHeader
Private N		:= oModelSD1:GetLine()

If aColsEmpty(aCols) //Se houver alguma linha não deletada e preenchida
	cUfAnt := ""
EndIf

For nI := 1 to Len(aItens)
	If cTipo == "1"
		If aItens[nI][1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica linhas do Grid
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
				Case nTamSD1 > 1 .And. !Empty(oModelSD1:GetValue("D1_CODPROD"))
					nItem := nTamSD1
				Case nTamSD1 > 1 .And. Empty(oModelSD1:GetValue("D1_CODPROD"))
					nItem := nTamSD1 - 1
				Case nTamSD1 == 1 .And. !Empty(oModelSD1:GetValue("D1_CODPROD"))
					nItem := nTamSD1
			EndCase

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega Dados
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
			dbSelectArea("SD2")
			dbGoto(aTail(aItens[nI])[1])
			If !Empty(cUfAnt) .And. cUfAnt != Posicione("SF2", 1, SD2->(D2_DOC+D2_SERIE), "F2_EST")
				oLog:Put(STR0241, STR0065+" "+SD2->D2_DOC+", "+STR0033+" "+SD2->D2_SERIE; //Documento xxxxxxxxx, série xxx
						+", "+STR0038+" "+SD2->D2_ITEM+":"; //, item xx:
						+STR0240+"("+SF2->F2_EST+")") //UF diverge dos itens já selecionados (xx)
			Else
				If Empty(cUfAnt)
					cUfAnt := Posicione("SF2", 1, SD2->(D2_DOC+D2_SERIE), "F2_EST")
					xMaFisRef("NF_UFORIGEM", "MT100", cUfAnt,, "SD1DETAIL")
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cria novo item
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nItem++
				If nItem > nTamSD1
					If oModelSD1:AddLine() == nItem
						oModelSD1:SetValue("D1_ITEM", Padl(nItem, nTmItem, "0"))
					Else
						aErro := oModelAct:GetErrorMessage()
						Help(2, aErro[5], aErro[6], "")
					EndIf
				Else
					oModelSD1:GoLIne(nItem)						
				EndIf

				MaFisIniLoad(nItem)
				
				For nY := 1 To Len(aRelImp)
					If aRelImp[ny][1] == "SD1"
						MaFisLoad(aRelImp[ny][3],SD1->(FieldGet(FieldPos(aRelImp[ny][2]))), nItem)
					EndIf
				Next
				
				MaFisEndLoad(nItem, 2)	

				oModelSD1:LoadValue("D1_CODPROD", SD2->D2_CODPROD)	
				MaFisAlt("IT_PRODUTO", SD2->D2_CODPROD, nItem)		
				
				oModelSD1:LoadValue("D1_CODUM"		, SD2->D2_CODUM) 
				oModelSD1:LoadValue("D1_LOCAL"		, SD2->D2_LOCAL)
				oModelSD1:LoadValue("D1_IDENTB6"	, SD2->D2_IDENTB6)

				oModelSD1:LoadValue("D1_QUANT"	, aTail(aItens[nI])[2])
				MaFisAlt("IT_QUANT", aTail(aItens[nI])[2], nItem)

				oModelSD1:LoadValue("D1_PRCUNI"	, SD2->D2_PRCUNI)
				MaFisAlt("IT_PRCUNI", SD2->D2_PRCUNI, nItem)		
			 	
			 	oModelSD1:LoadValue("D1_TOTAL"		, aTail(aItens[nI])[2] * SD2->D2_PRCUNI)
				MaFisAlt("IT_VALMERC", (aTail(aItens[nI])[2] * SD2->D2_PRCUNI), nItem)						  
			 	
			 	If SmUseLote(SD2->D2_CODPROD) $ "L/F"
					oModelSD1:LoadValue("D1_LOTE"		, SD2->D2_LOTE)				 			
					oModelSD1:LoadValue("D1_DTVALID"	, SD2->D2_DTVALID)
					oModelSD1:LoadValue("D1_DTFABRI"	, SD2->D2_DTFABRI)
				EndIf
				
				oModelSD1:LoadValue("D1_SEGUM"		, SD2->D2_SEGUM)				 
				oModelSD1:LoadValue("D1_UNSVEN"		, SD2->D2_UNSVEN)
			 	oModelSD1:LoadValue("D1_DESCONT"	, SD2->D2_DESCONT)
				oModelSD1:LoadValue("D1_VALDESC"	, SD2->D2_VALDESC) 	
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				SMSeek(xFilial("SB1")+SD2->D2_CODPROD)
		
				oModelSD1:SetValue("D1_CLASFIS"	, SB1->B1_ORIGEM) 
		
				If oModelSF1:GetValue("F1_TIPO") == "2" // Devolucao - Retornar a descricao informada na nota de saida
					oModelSD1:LoadValue("D1_DESCRI"	, SD2->D2_DESCRI)
				Else
					oModelSD1:LoadValue("D1_DESCRI"	, SB1->B1_DESCRI)
				Endif

				If SF4->(dbSeek(xFilial("SF4")+SD2->D2_TES)) .And. (!Empty(SF4->F4_TESDV) .Or. !Empty(SF4->F4_CFDEVOL))
					If !Empty(SF4->F4_TESDV)
			  			If SF4->(dbSeek(xFilial("SF4")+SF4->F4_TESDV))
			  				oModelSD1:SetValue("D1_TES"	, SF4->F4_COD)
				  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Classificação fiscal do item. ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							oModelSD1:SetValue("D1_CLASFIS"	, SB1->B1_ORIGEM+SF4->F4_SITTRIB)
							MaFisAlt("IT_TES", SF4->F4_COD, nItem)
				    	EndIf
				    ElseIf oModelSF1:GetValue("F1_TIPO") == "2"
		  				oModelSD1:SetValue("D1_TES"	, SF4->F4_COD)
			  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Classificação fiscal do item. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						oModelSD1:SetValue("D1_CLASFIS"	, SB1->B1_ORIGEM+SF4->F4_SITTRIB)
						MaFisAlt("IT_TES", SF4->F4_COD, nItem)
				    EndIf
		        EndIf
		
		        If 	Empty(oModelSD1:GetValue("D1_TES")) .and. !Empty(SB1->B1_TE)
		  			If SF4->(SMSeek(xFilial("SF4")+SB1->B1_TE))
		  					oModelSD1:SetValue("D1_TES"	, SF4->F4_COD)
				  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Classificação fiscal do item. ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							oModelSD1:SetValue("D1_CLASFIS"	, SB1->B1_ORIGEM+SF4->F4_SITTRIB)
							MaFisAlt("IT_TES", SF4->F4_COD, nItem)
			    	EndIf
		        EndIf

				oModelSD1:LoadValue("D1_NFORI"		, SD2->D2_DOC)
				oModelSD1:LoadValue("D1_SERIORI"	, SD2->D2_SERIE)
				oModelSD1:LoadValue("D1_ITEMORI"	, SD2->D2_ITEM)
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(oModelSD1:aHeader, oModelSD1:aCols, oModelSD1:GetLine(), "MT100", .F.)
				MaFisAlt("IT_RECORI", aTail(aItens[nI])[1], nItem)
				Eval(bListRefresh)
			EndIf
		EndIf
	ElseIf cTipo == "2"
		If aItens[nI][1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica linhas do Grid
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do Case
				Case nTamSD1 > 1 .And. !Empty(oModelSD1:GetValue("D1_CODPROD"))
					nItem := nTamSD1
				Case nTamSD1 > 1 .And. Empty(oModelSD1:GetValue("D1_CODPROD"))
					nItem := nTamSD1 - 1
				Case nTamSD1 == 1 .And. !Empty(oModelSD1:GetValue("D1_CODPROD"))
					nItem := nTamSD1
			EndCase

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega Dados
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
			dbSelectArea("SD1")
			dbGoto(aTail(aItens[nI]))
			If !Empty(cUfAnt) .And. cUfAnt != Posicione("SF1", 1, SD1->(D1_DOC+D1_SERIE), "F1_EST")
				oLog:Put(STR0241, STR0065+" "+SD1->D1_DOC+", "+STR0033+" "+SD1->D1_SERIE; //Documento xxxxxxxxx, série xxx
						+", "+STR0038+" "+SD1->D1_ITEM+":"; //, item xx:
						+STR0240+"("+SF1->F1_EST+")") //UF diverge dos itens já selecionados|
			Else
				If Empty(cUfAnt)
					cUfAnt := Posicione("SF1", 1, SD1->(D1_DOC+D1_SERIE), "F1_EST")
					xMaFisRef("NF_UFORIGEM", "MT100", cUfAnt,, "SD1DETAIL")
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cria novo item
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nItem++

				If nItem > nTamSD1
					If oModelSD1:AddLine() == nItem
						oModelSD1:SetValue("D1_ITEM", Padl(nItem, nTmItem, "0"))
					EndIf
				Else
					oModelSD1:GoLIne(nItem)						
				EndIf
				
				oModelSD1:SetValue("D1_CODPROD"	, SD1->D1_CODPROD)
				oModelSD1:SetValue("D1_CODUM"	, SD1->D1_CODUM)
				oModelSD1:LoadValue("D1_NFORI"	, SD1->D1_DOC)				 
				oModelSD1:LoadValue("D1_SERIORI", SD1->D1_SERIE)				 
				oModelSD1:LoadValue("D1_ITEMORI", SD1->D1_ITEM)
				oModelSD1:LoadValue("D1_DESCRI"	, SD1->D1_DESCRI)
				oModelSD1:SetValue("D1_IDENTB6"	, SD1->D1_IDENTB6)				 
				oModelSD1:SetValue("D1_LOCAL"	, SD1->D1_LOCAL)
								
				If SmUseLote(SD1->D1_CODPROD) $ "L/F"
					oModelSD1:LoadValue("D1_LOTE"	, SD1->D1_LOTE)								
					oModelSD1:LoadValue("D1_DTVALID", SD1->D1_DTVALID)				
					oModelSD1:LoadValue("D1_DTFABRI", SD1->D1_DTFABRI)								
				EndIf
				
				oModelSD1:SetValue("D1_CLASFIS"	, SD1->D1_CLASFIS)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(oModelSD1:aHeader, oModelSD1:aCols, nItem, "MT100", .F.)
				MaFisAlt("IT_RECORI",aTail(aItens[nI]),nItem)
				
				Eval(bListRefresh)
			EndIf
		EndIf
	EndIf
Next nI

oModelSD1:GoLine(nLinSD1)
 
oLog:Show() 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040PED

Procura possiveis pedidos de compra relacionados a NF.

@author Davi Moraes
@since 31/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040PED(oModelAct)

Local aArrayPed := {}
Local aPedido1	:= {}
Local aArrSldo  := {}
Local nY       	:= 0
Local nOpca     := 0
Local nFreeQt   := 0
Local nSavList  := 0
Local lGeraList := .F.
Local lRet      := .T.
Local aCab		
Local oModelSF1
Local oModelSD1
Local oModelFIN
Local nLinSD1
Local oListBox

Default oModelAct 	:= FwModelActive()

oModelSF1 	:= oModelAct:GetModel("SF1MASTER")
oModelSD1 	:= oModelAct:GetModel("SD1DETAIL")
oModelFIN 	:= oModelAct:GetModel("SE2FINANC")
nLinSD1		:= oModelSD1:GetLine()

DbSelectArea("SC8")
DbSetOrder(3)//C8_CODPROD+C8_PESSOA+C8_NUMPED
SMSeek(xFilial("SC8")+oModelSD1:GetValue("D1_CODPROD")+oModelSF1:GetValue("F1_PESSOA"))

While SC8->(!Eof()) .And. xFilial("SC8") == SC8->C8_FILIAL .AND. oModelSD1:GetValue("D1_CODPROD") == SC8->C8_CODPROD .AND. oModelSF1:GetValue("F1_PESSOA") == SC8->C8_PESSOA 
	nFreeQT   := 0
	lGeraList :=.T.
	
	SC7->(DbSetOrder(4))
	SC7->(MsSeek(cFilAnt+SC8->C8_PESSOA))
	If SC7->C7_STATUS == "4"								
		DbSkip()
		Loop
	EndIf

	If SC8->C8_QUJE >= SC8->C8_QUANT
		SC8->(DbSkip())
		Loop
	EndIf
	
	For nY := 1 To oModelSD1:Lenght()
		oModelSD1:GoLine(nY)
		If	oModelSD1:GetValue("D1_CODPROD") == C8_CODPROD .And. oModelSD1:GetValue("D1_FILPED") == C8_FILIAL .And. ;
			oModelSD1:GetValue("D1_NUMPED") == C8_NUMPED .And. oModelSD1:GetValue("D1_ITEMPC") == C8_ITEM .And. ;
			oModelSD1:GetValue("D1_QUANT") == C8_QUANT .And. !ATail(oModelSD1:aCols[nY]) .And. !oModelSD1:IsDeleted()
				
				lGeraList 	:= .F.	
				nFreeQT 	+= oModelSD1:GetValue("D1_QUANT")
		EndIf
	Next
	
	If !aScan(aPedido1,{|x| Alltrim(x[1]) == C8_NUMPED}) > 0
	   If C8_QUANT > C8_QUJE .And. ((nFreeQT := (C8_QUANT - C8_QUJE - nFreeQT)) >= 0) .And. lGeraList
	   		
			AAdd(aArrayPed,{	SC8->C8_NUMPED,;
				    			SC8->C8_ITEM,;
								TransForm(nFreeQT, PesqPict("SC8","C8_QUANT")),;
								DTOC(SC8->C8_DATPRF),;
								Substr(C8_CODPROD,1,15),;
								Substr(C8_DESCRI,1,20),;
								TransForm(SC8->C8_PRCUNI,PesqPict("SC8","C8_PRCUNI")) ,;
								DTOC(SC7->C7_EMISSAO) ,;
								SC8->C8_LOCAL,;
								SC8->C8_OBS } )

			AAdd( aArrSldo,{nFreeQT,RecNo()} )
	    EndIf
	EndIf
	SC8->(DbSkip())				
EndDo

If !Empty(aArrayPed)

	DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0037 PIXEL //"Selecione o Pedido de Compras"

	aCab := {STR0032,STR0038,STR0039,STR0040,STR0041,STR0042,STR0043,STR0044,STR0045} //"Numero"###"Item"###"Saldo"###"Dt.Entrega"###"Produto"###"Descricao"###"Valor Unit."###"Emissao"###"Local"

	oListBox := TCBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oListBox:SetArray(aArrayPed)
	oListBox:bLine := { || aArrayPed[oListBox:nAT] }
	oListBox:lAutoEdit := .T.
		
	@ 15  ,4   SAY STR0046 Of oDlg PIXEL SIZE 120 ,9  //'Selecione o Pedido de Compra'

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavList:=oListBox:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
	
	If nOpca == 1 
	
		DbSelectArea("SC8")
		DbGoto(aArrSldo[nSavList][2])
		oModelFIN:SetValue("FIN_COND", POSICIONE("SC7",1,SC8->C8_NUMPED,"C7_COND"))
		
		AtuPedido(oModelAct, aArrSldo, nSavList)
	Else
		lRet := .F.				
	EndIf
	aArrayPed := {}
	aArrSldo  := {}
Else
	HELP(2,"SCANPED",STR0047,"") //"Nao existem pedidos em aberto para este Fornecedor/Produto"
EndIf	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ATUPEDIDO

Atualiza o Pedido de Venda nos Itens.

@author Davi Moraes
@since 18/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuPedido(oModelAct, aArrSldo,nSavList)

Private aHeader
Private aCols
Private n

Default oModelAct := FwModelActive()

oModelSD1 	:= oModelAct:GetModel("SD1DETAIL")

aHeader		:= oModelSD1:aHeader
aCols      	:= oModelSD1:aCols
n         	:= oModelSD1:GetLine()

DbSelectArea("SC8")
DbGoto(aArrSldo[nSavList][2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Pedido de Compra                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModelSD1:SetValue("D1_NUMPED"	, SC8->C8_NUMPED)
oModelSD1:SetValue("D1_ITEMPC"	, SC8->C8_ITEM)
oModelSD1:SetValue("D1_FILPED"	, SC8->C8_FILIAL)

oModelSD1:SetValue("D1_TES"		, SC8->C8_TES)
MaFisAlt("IT_TES", oModelSD1:GetValue("D1_TES"), n)
MaFisLoad("IT_TES", oModelSD1:GetValue("D1_TES"), n)
MaAvalTes("E", oModelSD1:GetValue("D1_TES"))
xMaFisRef("IT_TES", "MT100", oModelSD1:GetValue("D1_TES"),, "SD1DETAIL")

oModelSD1:SetValue("D1_CFOP", SC8->C8_CFOP)
MaFisLoad("IT_CF", oModelSD1:GetValue("D1_CFOP"), n)

oModelSD1:SetValue("D1_CODCAT", SC8->C8_CODCAT)

MaColsToFis(oModelSD1:aHeader, oModelSD1:aCols, n, "MT100", .F.)

Eval(bFolderRefresh)
Eval(bListRefresh)
Eval(bDoRefresh)

Return           

//-------------------------------------------------------------------
/*/{Protheus.doc} LIMPAPED

Apaga o pedido do Item selecionado

@author David Moraes
@since 18/09/2012
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function LIMPAPED(oModelSD1)

Local nItem      := oModelSD1:GetLine()
Local cPedido    := oModelSD1:GetValue("D1_NUMPED")
Local cCodprod   := oModelSD1:GetValue("D1_CODPROD")
Local cItem      := oModelSD1:GetValue("D1_ITEM")

If !Empty(cPedido)
	If MsgYesNo(STR0207+cPedido+STR0208+cItem+STR0209+cCodprod+" ?", STR0210)//"Deseja desfazer o vínculo com o pedido: "#0000#" do item: "#00#" produto: "000000000
		oModelSD1:SetValue("D1_NUMPED", SPACE(LEN(SD1->D1_NUMPED)))
		oModelSD1:SetValue("D1_ITEMPC", SPACE(LEN(SD1->D1_ITEMPC)))	
		oModelSD1:SetValue("D1_FILPED", SPACE(LEN(SD1->D1_FILPED)))
	EndIf
Else
	HELP(2, STR0210, STR0212+cItem+STR0209+cCodprod+STR0213)//"O item: "#00# " não possuiu pedido vinculado"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PEDIDONFE

Procura possiveis pedidos de compra relacionados a NF - Importação

@author David Moraes
@since 31/08/2012
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function PedidoNfe(aCpoSF1, aCpoSD1, aErros, cFile)

Local nX         := 0
Local lRet       := .T.
Local lPedido    := .T.
Local lCond      := .T.
Local lTes       := .F.
Local cProduto   := ""
Local cCod       := ""
Local cFornece   := ""
Local cChave     := ""

For nX := 1 To Len(aCpoSD1)
	If !Empty(aCpoSD1[nX][19]) // Pedido do Cliente

		cChave := aCpoSD1[nX][23] // Item do Pedido
		If Empty(cChave)
			cChave := aCpoSD1[nX][06]//Produto
			SC8->(DbSetOrder(5))//C8_FILIAL+C8_NUMPED+C8_CODPROD+C8_PESSOA
		Else
			SC8->(DbSetOrder(1))//C8_FILIAL+C8_NUMPED+C8_ITEM			
		EndIf
		If SC8->(SMSeek(xFilial("SC8")+aCpoSD1[nX][19]+cChave))	
			cCod := POSICIONE("SA1",3,aCpoSD1[nX][2],"A1_PESSOA")			
			SC7->(DbSetOrder(3))//C7_FILIAL+C7_PESSOA+C7_NUMPED
			If SC7->(SMSeek(xFilial("SC7")+cCod+SC8->C8_NUMPED))
				If SC7->C7_STATUS == "4"
					DbSelectArea("SC7")			
					DbSkip()
					Loop
				EndIf

				If SC8->C8_CODPROD == aCpoSD1[nX][6]
					//Verifica se os itens foram atendidos
					If  (SC8->C8_QUANT - SC8->C8_QUJE) >= aCpoSD1[ nX,8 ]
						lPedido         := .F.
						
						aCpoSD1[nX][01] := SC8->C8_FILIAL
						aCpoSD1[nX][23] := SC8->C8_ITEM
						aCpoSD1[nX][24] := SC8->C8_TES
						aCpoSD1[nX][25] := SC8->C8_CFOP
						aCpoSD1[nX][26] := SC8->C8_CODCAT
						
						cCondicao       := SC7->C7_COND
					Else
						lTes := .T.
						aCpoSD1[nX][19] := ""
						aCpoSD1[nX][23] := ""
					EndIf
				Else
					aCpoSD1[nX][19] := ""
					aCpoSD1[nX][23] := ""			
					lTes := .T.									
				EndIf
			Else
				lTes := .T.						
			EndIf		
		EndIf
	Else
		lTes := .T.		
	EndIf
	If lTes
		SB1->(Dbsetorder(1))
		SB1->(SMSeek(xFilial("SB1")+aCpoSD1[nX][6]))						
		If Empty(SB1->B1_TE)
			lRet     := .F.			
			cProduto := aCpoSD1[nX][6]
			Exit							
		Else
			cCondicao  := POSICIONE("SA1",1, aCpoSD1[nX][11],"A1_COND")
			If Empty(cCondicao)
				lCond      := .F.
				cFornece   := aCpoSD1[nX][2]+" ("+Alltrim(SA1->A1_NOME)+")"
				cProduto   := aCpoSD1[nX][6]
				Exit
			EndIf
			aCpoSD1[nX][24] := SB1->B1_TE
			aCpoSD1[nX][25] := POSICIONE("SF4",1,aCpoSD1[nX][24],"F4_CF")
		EndIf
	EndIf
Next nX

If !lRet
	aAdd(aErros,{cFile,IIF(cTipoNF $ "DB",STR0201,STR0201); //"Produto não possui TES cadastrada")
   		    		+STR0190 +cProduto}) //" para o código "#"Gere cadastro para esta relação." //" para o código "###"Gere cadastro para esta relação."
   	lRet := .F.
EndIf

If !lCond
	aAdd(aErros,{cFile,IIF(cTipoNF $ "DB",STR0214+cFornece+STR0215,STR0214+cFornece+STR0215)})//"Fornecedor CNPJ: "#" não possui condição de pagamento cadastrada!"		
   	lRet := .F.
EndIf

If lPedido .And. lRet .And. lCond
	VldPedido(aCpoSD1,aCpoSF1)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VALIDOBS

Retira os espaços em branco da observação.

@author David Moraes
@since 17/09/2012
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function ValidObs(cMenNota)

Local nX      := 0
Local cReturn := ""
Local aMenRet := {}

aMenRet := QuebraTexto(cMenNota,40,Space(1))

For nX := 1 To Len(aMenRet)
	cReturn +=	aMenRet[nX]+Space(2)
Next nX 

Return cReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} VLDPEDIDO

Verifica se existe pedido para os itens.

@author David Moraes
@since 18/09/2012
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function VldPedido(aCpoSD1, aCpoSF1)

Local nX         := 0
Local nItem      := Len(aCpoSD1)
Local cCod       := ""
Local cFilter    := ""
//Local lRet       := .F.
Local aCondicao  := {}

cCod := POSICIONE("SA1",3,aCpoSF1[1][1],"A1_PESSOA")   

//Filtra os pedidos com a mesma filial, filial de entrega, fornecedor e nao apresenta os pedidos bloqueados
DbSelectarea("SC7")
DbSetOrder(3) //C7_FILIAL+C7_PESSOA+C7_NUMPED
cFilter := " C7_FILIAL == '" + xFilial("SC7") + "' .And. "
cFilter += " C7_PESSOA == '" + cCod + "' .And. "
cFilter += " C7_FILENT == '" + cFilAnt + "' .And. "
cFilter += " C7_STATUS != '" + "4" + "'"

ApplyFilter(cFilter)

While !Eof()
	
	DbSelectArea("SC8")
	DbSetOrder(1)	      
	SMSeek(SC7->(C7_FILIAL+C7_NUMPED))
	
	While SC8->(!Eof() .And. C8_FILIAL == SC7->C7_FILIAL .And. C8_NUMPED == SC7->C7_NUMPED)//Filtra os itens do pedido
		//Verifica se todos os itens tenham sido atendidos, se o pedido
		//estiver completamente atendido este nao e adicionado ao aArray
		If(SC8->(C8_QUANT > C8_QUJE))
			For nX := 1 To Len(aCpoSD1)
				If	Empty(aCpoSD1[nX][19]) .And.;
					(aCpoSD1[ nX,6 ] == C8_CODPROD) .And.;
					(aCpoSD1[ nX,9 ] == C8_PRCUNI)  .And.;
					(aCpoSD1[ nX,8 ] == C8_QUANT)
					//
					//Para checar se todas as condições de pagamento são iguais basta saber que no mínimo duas são diferentes
					If Len(aCondicao) <= 1 .And. aScan(aCondicao, SC7->C7_COND) == 0
						aAdd(aCondicao, SC7->C7_COND)
					EndIf
					aCpoSD1[nX][19] := C8_NUMPED
					aCpoSD1[nX][23] := C8_ITEM
					aCpoSD1[nX][24] := C8_TES
					aCpoSD1[nX][25] := C8_CFOP
					aCpoSD1[nX][26] := C8_CODCAT
					M2M040ItRa(nX)
					nItem--
					Exit
				EndIf
			Next nX
		EndIf
		If nItem == 0
			Exit
		EndIf
		
		DbSelectArea("SC8")
		DbSkip()
	End
	DbSelectArea("SC7")
	DbSkip()
EndDo

If Len(aCondicao) == 1 //Se houver divergência entre as condições de pagamento dos pedidos, deixa em branco
	cCondicao := aCondicao[1]
EndIf

SC7->( DbClearFilter() )

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} CheckDI

Valida regra de negocio para o preenchimento da DI

@author Raphael Augusto Ferreira
@since 20/02/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function CheckDI(lHelp)

Local lRet     	:= .T.
Local nPosProd	:= ASCAN(AHEADER, {|x| ALLTRIM(x[2]) == "D1_CODPROD"})

Default lHelp	:=  .F.
    
If !SA1->A1_EST == "EX" //Precisa ser EX 
	If lHelp
		HELP(2,"",STR0164,STR0165)     
	EndIf
	lRet       := .F.
EndIf

If lRet .And. Empty(aCols[N][nPosProd])  //Precisa ter código do produto preenchido - não mexer
   If lHelp
	   HELP(2,"",STR0220,STR0221)//Código do produto em branco - Preencha o código do produto"
   EndIf
   lRet       := .F.
EndIf    

Return lRet

//TODO
//-----------------------------------------------------------------------
/*/{Protheus.doc} ReplcRatD1

Replica o rateio para o Título a Pagar na inclusão do Documento de Entrada

@author Guilherme Spadaccia
@since 10/05/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function ReplcRatD1(cChaveSD1, cFilNow)

Local aPercTot  := {}
Local aColsTemp := {}
Local aResultado:= {}
Local nCont     := 0
Local nPesq     := 0
Local nRepres   := 0
Local n1        := 0
Local nI        := 0
Local nX        := 0
Local nValTot   := 0
Local nPerc     := 0
Local nRatIt    := 0
Local nSoma     := 0
Local nDifer    := 0
Local nPos      := 0
Local nLenChave := Len(cChaveSD1+xFilial("SD1"))
Local aAreaSDE  := SDE->(GetArea())
Local aAreaSD1  := SD1->(GetArea())
Local lParc     := .T.
Local cCentCust := ""
Local oModelAct	:= FwModelActive()
Local oModelSE2	:= oModelAct:GetModel("SE2DETAIL")
Local nLinSE2	:= oModelSE2:GetLine()
Local cChaveSDE

Default cFilNow := xFilial("SD1")

SD1->(DbSetOrder(1))
SD1->(SMSeek(xFilial("SD1")+cChaveSD1))
cChaveSDE  := cChaveSD1+DTOS(SD1->D1_EMISSAO)+"SM2M040   "+cFilAnt

SDE->(DbSetOrder(4))
If SDE->( SMSeek(xFilial("SDE")+cChaveSDE) ) 
	Do While SD1->( !Eof() .And. cFilNow+cChaveSD1 == Left(&(IndexKey()), nLenChave) )
		Aadd( aPercTot, { SD1->D1_ITEM , ( SD1->D1_VALBRUT / SF1->F1_VALBRUT ) * 100 } )
		SD1->( Dbskip() )
	EndDo

	If Len(aPercTot) > 0
		Do While SDE->( !Eof() .And. xFilial("SDE")+cChaveSDE == &(IndexKey()) )
			aadd(aColsTemp,Array(Len(aHeadSDE)+1))
			For nCont := 1 To Len(aHeadSDE)
				If AllTrim(aHeadSDE[nCont][2]) $ "DE_PERC"
					
					nPesq   := aScan(aPercTot,{|x| AllTrim(x[1]) = SDE->DE_PARCITE } )
					nRepres := NoRound( ( aPercTot[nPesq][2] /100 ) * SF1->F1_BASEDUP,2 )
					n1      := ( SDE->DE_PERC / 100 ) * nRepres
					n1      := ( n1 / SF1->F1_BASEDUP ) * 100
					aColsTemp[Len(aColsTemp), nCont] := n1
		
				Else
					If ( aHeadSDE[nCont][10] <> "V" )
						aColsTemp[Len(aColsTemp), nCont] := SDE->(FieldGet(FieldPos(aHeadSDE[nCont][2])))
					EndIf
				EndIf
			Next nCont
			aColsTemp[Len(aColsTemp),Len(aHeadSDE) + 1]  := .F.
			SDE->( DbSkip() )
		EndDo
		//Agrupa os centros de custo iguais
		For nI := 1 To Len(aColsTemp)
			If !aColsTemp[nI][4]
				cCentCust := aColsTemp[nI][3]
				If (nPos := aScan(aResultado, {|aLine| aLine[3] == cCentCust})) > 0
					aResultado[nPos][2] += aColsTemp[nI][2]
				Else
					aAdd(aResultado, aColsTemp[nI])
				EndIf
			EndIf
		Next nI
		aColsTemp := aResultado
		//Verifica a diferença dos arredondamentos
		For nI := 1 To Len(aColsTemp)
			nSoma   += Round(aColsTemp[nI][2],2)
		Next nI
		nDifer := 100 - nSoma
		If nDifer > 0
			aColsTemp[Len(aColsTemp)][2] += nDifer
		EndIf
	EndIf
EndIf

//verifica se preenche o campo parcela
If oModelSE2:Length() == 1
	lParc := .F.
EndIf

For nI := 1 To oModelSE2:Length()
	oModelSE2:GoLine(nI)
	
	nValTot += oModelSE2:GetValue("E2_VALOR")
Next nI

oModelSE2:GoLine(nLinSE2)

//Trata os valores rateados de acordo com o valor de cada parcela
For nX := 1 To oModelSE2:Length()
	oModelSE2:GoLine(nX)
	nRatIt := 0
	nPerc  := ((oModelSE2:GetValue("E2_VALOR") * 100 / nValTot) / 100)
	SD1->(DbSetOrder(1))
	SD1->(SMSeek(xFilial("SD1")+cChaveSD1))
	//Replica o rateio diretamente para o título a pagar
	For nCont := 1 To Len(aColsTemp)
		
		If Val(aColsTemp[nCont][1]) > nRatIt
			nRatIt    := Val(aColsTemp[nCont][1])
		EndIf
		
		RecLock("SDE",.T.)
			SDE->DE_PERC    := aColsTemp[nCont][2]
			SDE->DE_CC      := aColsTemp[nCont][3]
			SDE->DE_FILIAL  := xFilial("SDE")
			SDE->DE_ORIGEM  := IIF(SF1->F1_DUPCRED == "1","SM1M010", "SM1M020")
			SDE->DE_DOC     := SF1->F1_DOC
			SDE->DE_TIPO    := "1" //Rateio de SE1 de NF de Entrada sempre é tipo 1
			SDE->DE_PESSOA  := SF1->F1_PESSOA
			SDE->DE_SERIE   := SF1->F1_SERIE
			SDE->DE_PARCITE := Iif(lParc,StrZero(nX,2),"  ")
			SDE->DE_EMISSAO := SF1->F1_EMISSAO
			SDE->DE_CODCAT  := IIf(!Empty(SD1->D1_CODCAT),SD1->D1_CODCAT,cCodCat)
			SDE->DE_CUSTO1  := nValTot*(SDE->DE_PERC/100)*nPerc
			SDE->DE_ITEM    := StrZero(nCont,Len(SDE->DE_ITEM))
			SDE->DE_FILORIG := Iif(FunName() == "SMCHKVER",cFilSmchk,cFilAnt)
		MsUnLock()
	Next nCont
Next nX

oModelSE2:GoLine(nLinSE2)

RestArea(aAreaSDE)
RestArea(aAreaSD1)

Return 

//-----------------------------------------------------------------------
/*/{Protheus.doc} CALCIMP

Calcula o valor do imposto de acordo com a quantidade que sobrou do item

@author Bruno Akyo Kubagawa
@since 21/06/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function CalcImp(nQtdSld, nQtdTot, nVlImpTot)

Local nRet     	:= 0
Local nFator   	:= 1

Default nQtdSld	:=0
Default nQtdTot	:=0

If nQtdSld > 0 
	nFator := (nQtdTot - nQtdSld) / nQtdTot
EndIf

nRet := nFator * nVlImpTot

Return nRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} DELRATSDE

Elimina os rateios dos títulos.

@author Guilherme Spadaccia
@since 11/07/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function DelRatSDE(cChave)

Local cParc      := SE2->E2_PARCELA
Local cTab       := IIF(SF1->F1_DUPCRED == "1", "SE1", "SE2")
Local cChavel    

If SF1->F1_DUPCRED != "1"
	cChavel := cChave+SE2->(SE2->E2_PARCELA+"SM1M020   "+Iif(Len(Alltrim(xFilial("SE2"))) == 4, E2_FILORIG, ""))
Else
	cChavel := cChave+SE1->(SE1->E1_PARCELA+"SM1M010   "+Iif(Len(Alltrim(xFilial("SE1"))) == 4, E1_FILORIG, ""))
EndIf 

SDE->(DbSetOrder(3))
If SDE->(SMSeek(xFilial("SDE")+cChavel))	
	While !SDE->(EOF()) .And. cChave == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DToS(DE_EMISSAO))
		If cChavel == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DToS(DE_EMISSAO)+cParc+IIF(SF1->F1_DUPCRED == "1", "SM1M010   ", "SM1M020   ")+Iif(Len(Alltrim(xFilial(cTab))) == 4, DE_FILORIG, "") )
			RecLock("SDE",.F.)
			SDE->(DbDelete())
			MsUnlock()
		Else
			cParc := Soma1(cParc)
		EndIf
		SDE->(DBSkip())
	EndDo
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} TrataItem

Função utilizada para caso não exista o produto cadastrado no sistema na importação do XML

@author Bruno Akyo Kubagawa
@since 20/08/2013
@param cProd, character, Codigo do produto vindo do arquivo XML
@param cFornec, character, Codigo do Fornecedor
@param aDados, Array, Vetor com os dados do produtos
@param cArquivo, character, Nome do arquivo que esta sendo importado
@param aErros, array, Vetor contendo informações de inconsistencia
@return character, codigo do produto (padrão)
/*/
//-----------------------------------------------------------------------
Static Function TrataItem(cProd,cFornec,aDados,cArquivo,aErros)

Local cRet       := ""
Local nRet       := 1
Local oLog       := Logger():New("Inclusão de Produto")
Local lError     := .F. 
Local oModel

DbSelectArea("SB1")

// Verifica se o codigo do produto do XML está cadastrado no sistema, caso ele tenha somente 
// cadastrado o produto e não a vinculação com o fornecedor
SB1->(DbSetOrder(8)) // B1_FILIAL + B1_CODPRF
If SB1->(SMSeek(xFilial("SB1") + cProd))
	cRet := SB1->B1_CODPROD
EndIf

// Caso não encontre o cadastro do produto 
If Empty(cRet) // Grava o Produto
	If Len(GetMv("MV_CODPROD")) > TamSX3("B1_CODPROD")[1]
		aAdd(aErros,{cArquivo,"Defina o parametro MV_CODPROD com tamanho do conteudo maximo de 15 caracteres.","O parametro MV_CODPROD define o codigo do produto."})
		cRet := ""
	Else
		oModel := FwLoadModel("SM2A290")
		oModel:SetOperation( MODEL_OPERATION_INSERT )
		oModel:Activate()
		oLog:Put("Produto "+cProd, "Confira os dados que não puderam ser importados")
		SetValues(oModel, oModel:GetModel( "SB1MASTER" ), aDados, {|x| lError := .T., oLog:Put("Erros "+cArquivo, "Campo: "+TitleSX3(x[4])+CRLF+"Valor: "+Any2Str(x[9])+CRLF+"Problema: "+AllTrim(x[6])+CRLF+"Solução: "+AllTrim(x[7]))})
		If lError
			oLog:Show()
			oLog:Finalize()
		EndIf
		//0 Se o usuário finalizar a operação com o botão confirmar;
		//1 Se o usuário finalizar a operação com o botão cancelar;
		nRet  := FWExecView('INCLUIR','SM2A290', MODEL_OPERATION_INSERT, , , , , , , , , oModel)
		If nRet == 1
			aAdd(aErros,{cArquivo,"Item não incluído: " + AllTrim(cProd),""})
		Else
			cRet := SB1->B1_CODPROD
		EndIf
	EndIf
EndIf
	
// Grava o Fornecedor vinculado com o Produto
If nRet == 0 .Or. !Empty(cRet)
	aInfo:= {}
	aAdd(aInfo,{"A5_FORNECE",cFornec})
	aAdd(aInfo,{"A5_PRODUTO",cRet})
	aAdd(aInfo,{"A5_CODPRF",cProd})
	cRet := GrvFrnPrd(aInfo,cArquivo,aErros)
	
	If !Empty(cRet)
		GrvSX6Emp(cEmpAnt,"MV_CODPROD",cRet)
	EndIf
EndIf

Return cRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} GrvFrnPrd

Função utilizada para caso não exista o código do produto vinculado ao fornecedor

@author Bruno Akyo Kubagawa
@since 20/08/2013
@param aInfo, array, Vetor com as informações do cadastro entre fornecedor e produto
@param cArquivo, character, Nome do arquivo que esta sendo importado
@param aErros, array, Vetor contendo informações de inconsistencia
@return character, codigo do produto (padrão)
/*/
//-----------------------------------------------------------------------
Static Function GrvFrnPrd(aInfo,cArquivo,aErros)

Local cRet 	:= ""
Local oMdl 	:= FWLoadModel( 'SM2A210' )
Local i
Local lOk 	:= .T.

If (nPos := aScan( aInfo, { |x| AllTrim( x[1] ) ==  "A5_PRODUTO" } ) ) > 0
	cProd := aInfo[nPos][2]
EndIf 

If (nPos := aScan( aInfo, { |x| AllTrim( x[1] ) ==  "A5_FORNECE" } ) ) > 0
	cForn := aInfo[nPos][2]
EndIf 

DbSelectArea("SA5")
SA5->(DbSetOrder(1)) // A5_FILIAL+A5_FORNECE+A5_PRODUTO
If SA5->(SMSeek(xFilial("SA5")+cForn+cProd))
	nOpc := 4
Else
	nOpc := 3
EndIf

oMdl:SetOperation( nOpc )
oMdl:Activate()

cRet := cProd
If nOpc == 3
	SetValues( oMdl, oMdl:GetModel( 'SA5MASTER' ), aInfo, {|X| aAdd(aErros,{cArquivo,AllTrim(X[6]), AllTrim(X[7])}) })
	If !Empty(aErros)
		cRet := ""
		lOk := .F.
	EndIf
EndIf

If !Empty(cRet)
	If ( lOk := oMdl:VldData() )
		lOk := oMdl:CommitData()
	EndIf
EndIf

If !lOk
	aErro   := oMdl:GetErrorMessage()
	aAdd(aErros,{cArquivo,AllTrim(aErro[6]), AllTrim(aErro[7])})
EndIf

// Desativamos o Model
oMdl:DeActivate()

Return cRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} GetTAGICMS

Função utilizada para retornar a origem do produto na importação do arquivo XML

@author Bruno Akyo Kubagawa
@since 20/08/2013
@param oImposto, Object, Objeto com o dados de um único item
@return Object, Objeto do imposto
/*/
//-----------------------------------------------------------------------
Static Function GetTAGICMS(oImposto)

Local oRet       := Nil
Local aSitTrib   := {}
Local nY

If ValType(XmlChildEx(oImposto, "_IMPOSTO")) <> "U" 
	aAdd(aSitTrib,"00")
	aAdd(aSitTrib,"10")
	aAdd(aSitTrib,"20")
	aAdd(aSitTrib,"30")
	aAdd(aSitTrib,"40")
	aAdd(aSitTrib,"41")
	aAdd(aSitTrib,"50")
	aAdd(aSitTrib,"60")
	aAdd(aSitTrib,"70")
	aAdd(aSitTrib,"90")
	aAdd(aSitTrib,"PART")
	aAdd(aSitTrib,"SST")
	aAdd(aSitTrib,"SN101") //- Tributada pelo Simples Nacional com permissão de crédito
	AAdd(aSitTrib,"SN102") //- Tributada pelo Simples Nacional sem permissão de crédito
	aAdd(aSitTrib,"SN103") //- Isenção do ICMS no Simples Nacional para faixa de receita bruta
	aAdd(aSitTrib,"SN201") //- Tributada pelo Simples Nacional com permissão de crédito e com cobrança do ICMS por substituição tributária
	aAdd(aSitTrib,"SN202") //- Tributada pelo Simples Nacional sem permissão de crédito e com cobrança do ICMS por substituição tributária
	aAdd(aSitTrib,"SN203") //- Isenção do ICMS no Simples Nacional para faixa de receita bruta e com cobrança do ICMS por substituição tributária
	aAdd(aSitTrib,"SN300") //- Imune
	aAdd(aSitTrib,"SN400") //- Não tributada pelo Simples Nacional
	aAdd(aSitTrib,"SN500") //- ICMS cobrado anteriormente por substituição tributária (substituído) ou por antecipação
	aAdd(aSitTrib,"SN900") //- Outros
	
	If ValType(XmlChildEx(oImposto:_Imposto, "_ICMS")) <> "U"
		For nY := 1 To Len(aSitTrib)
	 		If ValType(XmlChildEx(oImposto:_Imposto:_ICMS,"_ICMS"+aSitTrib[nY])) <> "U"
	 			oRet := XmlChildEx(oImposto:_Imposto:_ICMS,"_ICMS"+aSitTrib[nY])
	 			Exit
	 		EndIf
		Next nY
	EndIf
EndIf
	
Return oRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} BuscaPessoa

Função utilizada para buscar o código da Pessoa da Nota
 
@author Janaina Jesus
@since 18/11/2013
@param 
@return 
/*/
//-----------------------------------------------------------------------
Static Function BuscaPessoa(oPessoa, oEnd)
Local oDados     := SmRestContent()
Local lRestCall  := !Empty(oDados)
Local cCGC       := TryGet({|| Transform(oPessoa:_CNPJ:TEXT,"@R 99.999.999/9999-99") })
Local cPais
Local aResult
Local aHeader
Local uRet
Local cSelEmpr 	:= ""
Local nAux		:= 0
Local aOpc		:= {}

Default cCGC 	:= TryGet({|| Transform(oPessoa:_CPF:TEXT,"@R 999.999.999-99") }, "")

If (cPais := XmlChildEx(oEnd, "_CPAIS")) != nil
	cPais := cPais:TEXT
Else
	cPais := "1058"
EndIf

IF Empty(JustChars(cCGC, "0123456789"))
	aResult := {}
	XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
		FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
						.And. A1_NOME >= ?XML_NOME1? ;
						.And. A1_NOME <= ?XML_NOME2? ;
						.And. A1_PAIS == ?XML_PAIS? ;
				ORDER 2) ;
		PARAMS { { "XML_NOME1", oPessoa:_xNOME:TEXT } ;
				,{ "XML_NOME2", oPessoa:_xNOME:TEXT+CHR(254) } ;
				,{ "XML_PAIS", oEnd:_cPAIS:TEXT } ;
				} ;
	PROC (aAdd(aResult, aLine))
	
	IF XmlChildEx(oPessoa,"_xFANT") # NIL
		XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
			FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
							.And. A1_NREDUZ >= ?XML_FANT1? ;
							.And. A1_NREDUZ <= ?XML_FANT2? ; 
							.And. A1_PAIS == ?XML_PAIS? ;
					ORDER 4) ;
			PARAMS { { "XML_FANT1", oPessoa:_xFANT:TEXT } ;
					,{ "XML_FANT2", oPessoa:_xFANT:TEXT } ;
					,{ "XML_PAIS", oEnd:_cPAIS:TEXT } ;
					} ;
		PROC (aAdd(aResult, aLine))
	EndIf
	
	If Len(aResult) == 0
		XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
			FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
							.And. A1_PAIS == ?XML_PAIS? ;
					) ;
			PARAMS { { "XML_PAIS", oEnd:_cPAIS:TEXT } } ;
		PROC (aAdd(aResult, aLine))
	EndIf
	
	If Len(aResult) > 0
		If lRestCall
			uRet := oDados[#"personid"]
			If Empty(uRet)
				uRet := ""
			EndIf
		Else
			aHeader := ArrSetHead("SA1", {"A1_PESSOA", "A1_NOME", "A1_NREDUZ"} )
			uRet := ShowSet(aResult, aHeader)
			If Len(uRet) > 0
				uRet := Posicione("SA1", 1, uRet[1], "A1_PESSOA")
			Else
				uRet := ""
			EndIf
		EndIf
	EndIf
Else
	aResult := {}
	XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_NREDUZ) ;
		FROM (TAB SA1 WHERE A1_FILIAL == ?xFilial("SA1")? ;
						.And. A1_CGC == ?CGC? ;
				) ;	
		PARAMS { { "CGC", cCGC } } ;
	PROC (aAdd(aResult, aLine))
	If Len(aResult) <= 1
		uRet := Posicione("SA1", 3, cCGC, "A1_PESSOA")
	Else
		For nAux := 1 to Len(aResult)
			cSelEmpr += Str(nAux) + " - " + Alltrim(aResult[nAux][1]) + " - " + Alltrim(aResult[nAux][2]) + " - " + AllTrim(aResult[nAux][3]) + Chr(13) + Chr(10)
			AADD(aOpc,  Str(nAux))
		Next nAux
		cSelEmpr += Chr(13) + Chr(10)
		nAux :=0
		While nAux ==0
			nAux := Aviso("Conflito entre empresas",  cSelEmpr, aOpc,,"Selecione abaixo a empresa correta.",,,,,1)
		EndDo
		uRet := aResult[nAux][1]		
	EndIf
EndIf

Return uRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} DoError

Função para retorno de erro na exclusão do documento
 
@author Janaina Jesus
@since 18/11/2013
@param 
@return 
/*/
//-----------------------------------------------------------------------
Static Function DoError(cMsg1, cMsg2, aErros, lJob, lNFeTransp, cFile)

If lJob .And. !lNFeTransp
	aAdd(aErros,{cFile, cMsg1, cMsg2}) //"Exclua o documento registrado na ocorrência." //"Exclua o documento registrado na ocorrência."
Else
	Aviso(STR0176, cMsg1,{STR0178}, 2, cMsg2) //" do fornecedor "###"OK"###
	lMensExib := .T.
EndIf

Return

//TODO
//-----------------------------------------------------------------------
/*/{Protheus.doc} GrvPrcTes

Grava o último preço de compra e TES utilizado na SA5 (relação produto x fornecedor)

@author Rafael Machado
@since 14/05/2014
/*/
//-----------------------------------------------------------------------
Static Function GrvPrcTes(oModelAct)

Local aArea			:= GetArea()
Local nI
Local oModelSF1
Local oModelSD1
Local nLinSD1

Default oModelAct	:= FwModelActive()

oModelSF1	:= oModelAct:GetModel("SF1MASTER")
oModelSD1	:= oModelAct:GetModel("SD1DETAIL")
nLinSD1		:= oModelSD1:GetLine()

dbSelectArea("SA5")
dbSetOrder(1) // A5_FILIAL+A5_FORNECE+A5_PRODUTO

For nI := 1 To oModelSD1:Length()
	oModelSD1:GoLine(nI)
	
	If SMSeek(xFilial("SA5") + oModelSF1:GetValue("F1_PESSOA") + oModelSD1:GetValue("D1_CODPROD"))
		RecLock("SA5")
			SA5->A5_UPRC := oModelSD1:GetValue("D1_PRCUNI")
			SA5->A5_TES  := oModelSD1:GetValue("D1_TES")
		MsUnlock()
	Else
		RecLock("SA5", .T.)
			SA5->A5_FILIAL  := xFilial("SA5")
			SA5->A5_FORNECE := oModelSF1:GetValue("F1_PESSOA")
			SA5->A5_PRODUTO := oModelSD1:GetValue("D1_CODPROD")
			SA5->A5_UPRC    := oModelSD1:GetValue("D1_PRCUNI")
			SA5->A5_TES     := oModelSD1:GetValue("D1_TES")
		MsUnlock()
	EndIf
Next

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040CPO

Campos que serão listados na tela

@author  Allan Bonfim
@since   07/11/2015
@version P11 
@param [cCpo], caracter, Campo do objeto Model
@param [aCpo], array, Array com os campos que serão demonstrados na tela
@return lógico, Campos Ok
/*/
//------------------------------------------------------------------- 
STATIC FUNCTION M2M040CPO(cCpo, aCpo)

Return aScan(aCpo, {|x| ALLTRIM(x) == ALLTRIM(cCpo)}) > 0


//-----------------------------------------------------------------------
/*/{Protheus.doc} VldItsSD1

Executa processos necessários em todos os itens da SD1 que o smallxfis não trata.
Esta função deve ser chamada caso algo relevante no cabeçalho, como pessoa, seja modificado

@author Bruno Akyo Kubagawa
@since 01/08/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function VldItsSD1()

Local nI    	:= 0
Local cTES 		:= ""
Local cCodProd	:= ""
Local cEstado	:= ""
Local cPessoa	:= ""
Local cTpOper	:= ""
Local cCpoPes	:= ""
Local cModelCab	:= ""
Local cModelDet	:= ""
Local cCpoTipo	:= ""
Local oModel   	:= FwModelActive()
Local nLinGrid	:= 1
Local oModelGrid
Local oModelCab

Private aHeader 
Private aCols

If IsInCallStack({"SM2M040"}) 
	cModelCab  := "SF1MASTER"
	cModelDet  := "SD1DETAIL"
	cCpoPes    := "F1_PESSOA"
	cCpoTipo   := "F1_TIPO"	
	cPrefix    := "D1"
Else 
	cModelCab  := "SC7MASTER"
	cModelDet  := "SC8DETAIL"
	cCpoPes    := "C7_PESSOA"
	cCpoTipo   := "C8_OPER"
	cPrefix    := "C7"
EndIf

cPessoa 	:= oModel:GetValue(cModelCab, cCpoPes)
oModelCab 	:= oModel:GetModel(cModelCab)
oModelGrid 	:= oModel:GetModel(cModelDet)
aHeader 	:= oModelGrid:aHeader
aCols 		:= oModelGrid:aCols
nLinGrid 	:= oModelGrid:GetLine()

For nI := 1 To oModelGrid:Length()
	oModelGrid:GoLine(nI)
	If !oModelGrid:IsDeleted()
		N 			:= nI
		cTES 		:= oModelGrid:GetValue("D1_TES")
		cCodProd 	:= oModelGrid:GetValue("D1_CODPROD")
		cEstado 	:= MaFisRet(, "NF_UFORIGEM")
		cPessoa 	:= oModelCab:GetValue("F1_PESSOA")
		cTpOper 	:= oModelGrid:GetValue("D1_OPER")
		
		GetOperTES(cCodProd, cEstado, cPessoa, cTpOper, .F., "SD1", "D1_TES", cTES)
	EndIf
Next

oModelGrid:GoLine(nLinGrid)

MaFisToCols(oModelGrid:aHeader, oModelGrid:aCols,, "MT100")

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} FVALDESC

Função para validar o campo desconto da pasta Desconto/Despesa/Frete no rodapé, o mesmo deve ser menor que o valor total da nota 

@author Felipe Santiago
@since 27/09/2011
@version 1.0
/*/
// ----------------------------------------------------------------- - -
Static Function FValDesc()

Local oModel := FWModelActive()
Local lRet   := .T.

lRet := oModel:GetValue("SF1DESCON", "DES_VALDES") < oModel:GetValue("SF1TOTAIS", "TOT_VALMER")

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M040CAN

Cancelamento do Documento de Entrada

@author Allan Bonfim
@since 09/11/2015
@version 1.0
/*/
//-----------------------------------------------------------------------
Function M2M040CAN()

FWExecView(STR0044, 'SM2M040MVC', MODEL_OPERATION_UPDATE)

Return

//TODO
//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040GDI

Grava o Documento de importacao 

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040GDI(oModelAct)

Local nOperation 	:= oModelAct:GetOperation()
Local oModelSWN		:= oModelAct:GetModel("SWNDETAIL")
Local oModelSF1		:= oModelAct:GetModel("SF1MASTER")
Local oModelSD1		:= oModelAct:GetModel("SD1DETAIL")
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 0
Local nLinSD1 		:= oModelSD1:GetLine()
Local nLinSWN		:= oModelSWN:GetLine()
Local nPosItem		:= ASCAN(oModelSWN:aHeader, {|x| AllTrim(x[2]) == "WN_ITEM"})

If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
	
	If Empty(aColsSWN) .And. Type("lUseRest") == "L" .And. lUseRest

		For nX := 1 to oModelSD1:Length()
		
			oModelSD1:GoLine(nX)
			If !EMPTY(oModelSWN:GetValue("WN_NDI")) 
				oModelSWN:SetValue("WN_DOC"		, oModelSF1:GetValue("F1_DOC"))
				oModelSWN:SetValue("WN_SERIE"	, oModelSF1:GetValue("F1_SERIE"))
				oModelSWN:SetValue("WN_ITEM"	, oModelSD1:GetValue("D1_ITEM"))
				oModelSWN:SetValue("WN_PESSOA"	, oModelSF1:GetValue("F1_PESSOA")) 
			EndIf
		Next
		
		oModelSD1:GoLine(nLinSD1)
		
	ElseIf !Empty(aColsSWN) .And. Type("lUseRest") == "L" .And. !lUseRest	
		
		If nOperation == MODEL_OPERATION_UPDATE
			For nX := 1 to oModelSD1:Length()
				oModelSD1:Goline(nX)
				For nY := 1 to oModelSWN:Length()
					oModelSWN:Goline(nY)
					
					If !oModelSWN:IsDeleted()
						oModelSWN:DeleteLine()
					EndIf
				Next
			Next
		EndIf
		
		For nX := 1 to oModelSD1:Length()
			
			oModelSD1:GoLine(nX)
			
			If (nZ	:= aScan(aColsSWN, {|x| x[1] == oModelSD1:GetValue("D1_ITEM")})) > 0
				If !EMPTY(aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_NDI"})])
	
					If oModelSWN:IsDeleted()
						oModelSWN:UnDeleteLine()			
					EndIf
					
					oModelSWN:SetValue("WN_FILIAL"	, xFilial("SWN"))
					oModelSWN:SetValue("WN_NDI"		, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_NDI"})])
					oModelSWN:SetValue("WN_DOC"		, oModelSF1:GetValue("F1_DOC")) 
					oModelSWN:SetValue("WN_SERIE"	, oModelSF1:GetValue("F1_SERIE"))
					oModelSWN:SetValue("WN_ITEM"	, oModelSD1:GetValue("D1_ITEM"))
					oModelSWN:SetValue("WN_PESSOA"	, oModelSF1:GetValue("F1_PESSOA"))
					oModelSWN:SetValue("WN_DTEMI"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_DTEMI"})])
					oModelSWN:SetValue("WN_LOCEMB"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_LOCEMB"})])
					oModelSWN:SetValue("WN_UFDESEM"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_UFDESEM"})])
					oModelSWN:SetValue("WN_DTDESEM"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_DTDESEM"})])
					oModelSWN:SetValue("WN_NADIC"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_NADIC"})])
					oModelSWN:SetValue("WN_TIPODOC"	, "2") // 1= Pedido de compras ; 2= Nota fiscal de entrada
					oModelSWN:SetValue("WN_VDESADU"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_VDESADU"})])
					oModelSWN:SetValue("WN_IOF"		, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_IOF"})])
					oModelSWN:SetValue("WN_BC"		, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_BC"})])
					oModelSWN:SetValue("WN_VII"		, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_VII"})])
				
				EndIf					
			EndIf
		Next
	
		oModelSD1:GoLine(nLinSD1)		
	EndIf

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040List

Carrega o array com o nome do arquivo e cria as pastas

@author David Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function M2M040List()

Local nI         := 0
Local aDir       := {}
Local aRet       := {}
Local cDirLay    := GetMV("MV_IMPNFE")
Local lFileName  := ExistDir(cDirLay+DIRALER)
Local LocDir
Local lHtml      := GetRemoteType() == 5

//Cria pasta no diretório do First
If !lFileName
	Makedir( cDirLay )
	MakeDir( cDirLay+DIRALER )//Caminho onde serão localizados os arquivos para serem importados.
	MakeDir( cDirLay+DIRALER+DIRLIDO )//Caminho para onde serão enviados os XMLs Lidos pela rotina.	 
EndIf

If 	lHtml	
	LocDir     := cGetFile( '*.XML' ,, 1,cDirLay,,,.T., .T. )
	aDir   := ({{LocDir}})
Else
	aDir := Directory(cDirLay+DIRALER+"*.XML*","D")
EndIf	

For nI := 1 To Len(aDir)
	aAdd(aRet,{.T.,aDir[nI][1],aDir[nI][1]})
Next nI
 
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040InvS

Inverte seleção dos arquivos

@author David Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M040InvS(aArray,nAt,oBrw,nSelecao)

Local nX         := 0

If nSelecao == 1 // Seleciona todos
	For nX := 1 To Len(aArray)
		aArray[nX,1] := !aArray[nX,1] 
		oBrw:Refresh()
	Next nX
Else
	aArray[nAt,1] := !aArray[nAt,1] 
	oBrw:Refresh()  
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcImport

Processa importacao dos arquivos		  

@author David Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcImport(aArrayDir)

Local nX         := 0
Local aErros     := {}
Local aArray     := {}
Local lRet       := .T.

aArray := aClone(aArrayDir)

For nX := 1 To Len(aArray)
	If aArray[nX][1]		
		ProcXml(aArray[nX,2],.T.,@aErros)
	EndIf
Next nX

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcXml

Funcao para leitura de XMLs de NFe

@author David Moraes
@since 23/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcXml(cFile, lJob, aErros)

Local cError     	:= ""
Local cWarning   	:= ""
Local cCGCDes    	:= ""
Local cInscDes   	:= ""
Local cInsc      	:= ""
Local cCGC       	:= ""
Local cTabEmit   	:= ""
Local cTipoFrete 	:= ""
Local cProduto   	:= ""
Local cProdForn  	:= "" 
Local cLote      	:= Space(TamSX3("D1_LOTE")[1])
Local cMarca     	:= ""
Local cMsgNota   	:= ""
Local cPedido    	:= ""
Local nItemPed   	:= ""
Local cCodTransp 	:= ""
Local cPlacaTran 	:= ""
Local cCNPJTran  	:= ""
Local cCodNfe    	:= ""
Local cSegUni    	:= ""
Local cCodUM     	:= ""
Local cDtEmi     	:= ""
Local nQtdSegUni 	:= 0
Local cDirLay    	:= GetMV("MV_IMPNFE")
Local nX         	:= 0
Local nY         	:= 0
Local nPesoLiq   	:= 0
Local nPesoBruto 	:= 0
Local nTamCGC    	:= 0
Local nTamCgcTra 	:= 0
Local dDtFabri   	:= CtoD("  /  /  ")
Local dDtValid   	:= CtoD("  /  /  ") 
Local lNFeTransp 	:= .F.
Local lFound     	:= .F.
Local lProdFor   	:= .T.
Local lDelFile   	:= .F.
Local lProces    	:= .T.
Local lPedido    	:= .T.
Local aEspVol    	:= {}
Local oFullXml   	:= NIL
Local cCatFin    	:= ""
Local cCodFCI    	:= ""
Local cOrigem    	:= ""
Local oFilial    	:= FilialHash():New()
Local cCFOPBEF   	:= GetMV("MV_CFOPBEF")
Local lRestCall     := !Empty(SmRestContent())
Local cNewProd
Local oPessoa
Local oDest
Local oEnd		
Local cEmit		 
Local oImposto
Local oModel
Local cJson

Private nHandle1   	:= 0
Private cXml       	:= ""
Private aCpoSF1    	:= {}//Cabeçalho
Private aCpoSD1    	:= {}//Itens

nHandle1 := FOpen(cDirLay+DIRALER+cFile,64)
FSEEK(nHandle1,0,0)
nTamArq  := FSEEK(nHandle1,0,2)
FSEEK(nHandle1,0,0)   
FREAD(nHandle1,@cXML,nTamArq)//Le o arquivo XML

oFullXML := XmlParser ( cXML,"_",@cError,@cWarning)//Retorna um objeto, que possui uma estrutura XML

//-- Erro na sintaxe do XML
If Empty(oFullXML) .Or. !Empty(cError)
	aAdd(aErros,{cFile,STR0197+cError,STR0198}) //"Erro de sintaxe no arquivo XML: "#"Entre em contato com o emissor do documento e comunique a ocorrência." //"Erro de sintaxe no arquivo XML:"###"Entre em contato com o emissor do documento e comunique a ocorrência."
	lProces := .F.
Else
	oXML    := oFullXML
	oAuxXML := oXML			
	//-- Resgata o no inicial da NF-e
	While !lFound
		oAuxXML := XmlChildEx(oAuxXML,"_NFE")
		If !(lFound := oAuxXML # NIL)
			For nX := 1 To XmlChildCount(oXML)
				oAuxXML  := XmlChildEx(XmlGetchild(oXML,nX),"_NFE")
				lFound := oAuxXML:_InfNfe# Nil
				If lFound
					oXML := oAuxXML
					Exit
				EndIf
			Next nX
		EndIf				
		If lFound
			oXML := oAuxXML
			Exit
		EndIf
	EndDo			

	oAuxXml := XmlChildEx(oXml,"_INFNFE")
	
	cEmit	:= oAuxXml:_EMIT:_CNPJ:TEXT
	cEmit 	:= Transform(cEmit,"@R 99.999.999/9999-99")
	
	If cEmit == oFilial:Get("CNPJ")
		oPessoa := oAuxXml:_DEST
		oEnd := oPessoa:_ENDERDEST
		oDest := oAuxXml:_EMIT
	Else
		oPessoa := oAuxXml:_EMIT
		oEnd := oPessoa:_ENDEREMIT
		oDest := oAuxXml:_DEST
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Emitente				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
	If XmlChildEx(oPessoa,"_CNPJ") # NIL
		cCGC := oPessoa:_CNPJ:TEXT
	ElseIf XmlChildEx(oPessoa,"_CPF") # NIL
		cCGC := oPessoa:_CPF:TEXT
	EndIf	
	If XmlChildEx(oPessoa,"_IE") # NIL
		cInsc := oPessoa:_IE:TEXT
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Destinatario			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If XmlChildEx(oDest,"_CNPJ") # NIL
		cCGCDes := oDest:_CNPJ:TEXT
	ElseIf XmlChildEx(oDest,"_CPF") # NIL
		cCGCDes := oDest:_CPF:TEXT
	EndIf
	If XmlChildEx(oDest,"_IE") # NIL
		cInscDes := oDest:_IE:TEXT					
	EndIf
	
EndIf	

If lProces
	//-- Se tag _InfNfe:_Det valida
	//-- Extrai CGC do fornecedor/cliente
	aItens := IIF(ValType(oXML:_InfNfe:_Det) == "O",{oXML:_InfNfe:_Det},oXML:_InfNfe:_Det)			
	If AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "1"
		cTipoNF := "N"
		For nX = 1 To Len(aItens)
			If (Substr(AllTrim(aItens[nX]:_PROD:_CFOP:TEXT), 2) $ cCFOPBEF)
				cTipoNF := "B"
				Exit
			EndIf
		Next
	ElseIf AllTrim(oXML:_InfNfe:_Ide:_finNFe:Text) == "2"
		cTipoNF := "C"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a NF eh compl. de preco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		aAdd(aErros,{cFile,STR0172,STR0173}) //"Documento complemento de preço icms/ipi não é importado pelo sistema"#""Gere o documento complementeo de preço icms/ipi de forma manual através da rotina documento de entrada." //"Documento complemento de preço icms/ipi não é importado pelo sistema"###"Gere o documento complemento de preço icms/ipi de forma manual através da rotina documento de entrada."
		lProces	:= .F.
	Else
		lProces	:= .F.
	EndIf	

	
	cDoc   := StrZero(Val(AllTrim(oXML:_InfNfe:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1])
	cSerie := PadR(oXML:_InfNfe:_Ide:_Serie:Text,TamSX3("F1_SERIE")[1])
	
	nTamCGC	:= Len(AllTrim(cCgc))
	cCgc  		:= 	IIF(nTamCgc == 11 ,;
					Transform(cCgc,"@R 999.999.999-99"),;
					Transform(cCgc,"@R 99.999.999/9999-99"))

	cCodigo    := BuscaPessoa(oPessoa,oEnd)
	If cEmit == oFilial:Get("CNPJ") .And. Empty(cCodigo)
		If lRestCall
			Help(2, "ERROR", "Fornecedor '"+oPessoa:_xNOME:TEXT+"' não encontrado!", "Cadastre o fornecedor para continuar")
			lProcess := .F.
		Else
			lProces := DoError("Fornecedor '"+oPessoa:_xNOME:TEXT+"' não encontrado!", "Selecione ou cadastre o fornecedor", aErros, lJob, lNFeTransp, cFile)
		EndIf
	EndIf
	cNomeFor   := SA1->A1_NOME
	
	If lProces
		//-- Verifica se este ID ja foi processado	
		If !lNFeTransp
			DbSelectArea("SF1")
			SF1->(DbSetOrder(1))
			lFound := SF1->(SMSeek(xFilial("SF1")+cDoc+cSerie+cCodigo))	
		EndIf
		If lFound
			If lJob .And. !lNFeTransp
				aAdd(aErros,{cFile,STR0177 +SF1->(F1_DOC+"/"+F1_SERIE); //"ID de NF-e já registrado na NF "
				+STR0174 + SF1->F1_PESSOA ,; //" do fornecedor " //" do fornecedor "
				+STR0175}) //"Exclua o documento registrado na ocorrência." //"Exclua o documento registrado na ocorrência."
			Else
				Aviso(STR0176,STR0177 +SF1->(F1_DOC+"/"+F1_SERIE); //"Error"###"ID de NFe ja registrado na NF "
				+ STR0174 +SF1->F1_PESSOA+".",{STR0178},2,STR0179) //" do fornecedor "###"OK"###
				lMensExib := .T.
			EndIf
			lProces	:= .F.
		EndIf
	EndIf

	cDoc     := StrZero(Val(AllTrim(oXML:_InfNfe:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1])
	cSerie   := PadR(oXML:_InfNfe:_Ide:_Serie:Text,TamSX3("F1_SERIE")[1])

	If !lNFeTransp .And. lProces
		If Empty(cCodigo)
			If lJob
				aAdd(aErros,{cFile,IIF(cTipoNF $ "DB", STR0188 +Space(1)+oPessoa:_XNOME:Text, STR0188+Space(1)+oPessoa:_XNOME:Text) +" [" + cCGC +"] "+ IIF(cTipoNF $ "DB",STR0181,STR0182),STR0183}) //"Fonecedor/Cliente"#"inexistente na base."#"Gere cadastro para este fornecedor/cliente." //"Cliente "###"Cliente "###"Gere cadastro para este cliente."###"inexistente na base."###"Gere cadastro para este fornecedor."
			ElseIf !lRestCall .And. !lMensExib
				Aviso(STR0176,If(cTipoNF $ "DB","",STR0184) + STR0185 +Space(1)+Transform(cCGC,STR0186) +STR0187,{STR0178},2,STR0179) //"Error"###"Proveedor "###" de RNPJ/RPF numero "###"@R 99.999.999/9999-99"###" inexistente na base."###"OK"###
				lMensExib := .T.				
			EndIf
			lProces := .F.
		EndIf  
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o tipo do frete ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Do Case 
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "0" //0- Por conta do emitente
			cTipoFrete := "1"
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "1" //1- Por conta do destinatário/remetente
			cTipoFrete := "2"
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "2" //2- Por conta de terceiros
			cTipoFrete := "2"			
		Case AllTrim(oXML:_InfNfe:_Transp:_ModFrete:Text) == "9" //9- Sem frete
			cTipoFrete := ""
	End Case

	If !lNFeTransp .And. lProces
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara o Array aEspVol para gravar os campos Vol/Esp ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aEspVol,{"F1_ESPECIE",0})
		aAdd(aEspVol,{"F1_QTDVOL",""})			
		If ValType(XmlChildEx(oXML:_InfNFe,"_TRANSP")) == "O" 			
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_TRANSPORTA")) == "O"
				If ValType(XmlChildEx(oXML:_InfNFe:_Transp:_Transporta,"_CPF")) == "O"
					cCNPJTran := oXML:_InfNfe:_Transp:_Transporta:_CPF:Text	
				ElseIf ValType(XmlChildEx(oXML:_InfNFe:_Transp:_Transporta,"_CNPJ")) == "O"
					cCNPJTran := oXML:_InfNfe:_Transp:_Transporta:_CNPJ:Text
				EndIf
				nTamCgcTra := Len(AllTrim(cCNPJTran))
				If !Empty(cCNPJTran)
					cCNPJTran  := IIF(nTamCgcTra == 11 ,;
										Transform(cCNPJTran, "@R 999.999.999-99"),;
										Transform(cCNPJTran, "@R 99.999.999/9999-99"))
					
					SA1->(DbSetOrder(3))
					If SA1->(SMSeek(xFilial("SA1")+cCNPJTran))
						cCodTransp := SA1->A1_PESSOA
					ElseIf nTamCgcTra > 0
						aAdd(aErros,{cFile, STR0202 + cCNPJTran + STR0203}) //"Transportadora CNPJ: "#"não encontrada no cadastro de pessoa"   		    		
						lProces := .F.
					EndIf
				EndIf
			EndIf
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_VEICTRANSP")) == "O"
				If ValType(XmlChildEx(oXML:_InfNFe:_Transp:_VeicTransp,"_PLACA")) == "O"
					cPlacaTran := oXML:_InfNFe:_Transp:_VeicTransp:_Placa:Text
				EndIf
			EndIf
			If ValType(XmlChildEx(oXML:_InfNFe:_Transp,"_VOL")) == "O"
				aQtdVol := IIF(ValType(oXML:_InfNfe:_Transp:_Vol) == "O",{oXML:_InfNfe:_Transp:_Vol},oXML:_InfNfe:_Transp:_Vol)
				If ValType(XmlChildEx(aQtdVol[1],"_QVOL")) == "O"
					aEspVol[1][2] := Val(aQtdVol[1]:_QVOL:Text)
				EndIf
				If ValType(XmlChildEx(aQtdVol[1],"_ESP")) == "O"
					aEspVol[2][2] := aQtdVol[1]:_ESP:Text
				EndIf
				If ValType(XmlChildEx(aQtdVol[1],"_PESOL")) == "O"
					nPesoLiq := Val(aQtdVol[1]:_PESOL:Text)
				EndIf
				If ValType(XmlChildEx(aQtdVol[1],"_PESOB")) == "O"
					nPesoBruto := Val(aQtdVol[1]:_PESOB:Text)
				EndIf
				If ValType(XmlChildEx(aQtdVol[1],"_MARCA")) == "O"
					cMarca := Left(aQtdVol[1]:_MARCA:Text, 20)
				EndIf
			EndIf
		EndIf       		
		If 	ValType(XmlChildEx(oXML:_InfNfe,"_INFADIC")) == "O"    
			If 	ValType(XmlChildEx(oXML:_InfNfe:_Infadic,"_INFCPL")) == "O" 
				cMsgNota := oXML:_InfNfe:_Infadic:_InfCpl:TEXT
			EndIf
		EndIf

		If ValType(XmlChildEx (oFullXml, "_NFEPROC" )) == "O" //Codigo Ver.NF-e 
			cCodNfe := oFullXml:_NFEPROC:_PROTNFE:_INFPROT:_NPROT:TEXT
		ElseIf lRestCall
			Help(2, "ERROR", "Aquivo Xml não possui código de validação da nota fiscal eletrõnica", "")
			lProces := .F.
		ElseIf lRestCall .Or. !MsgYesNo(STR0204+cFile+STR0205,STR0206) //"O arquivo XML: "#" não possui Código de Validação da Nota Fiscal Eletrônica, deseja continuar?"#"Código de Validação!"
			lProces := .F.
		EndIf
		
		If oXML:_InfNfe:_VERSAO:TEXT == "3.10"		
			cDtEmi := StoD(StrTran(AllTrim(LEFT(oXML:_InfNfe:_Ide:_DHEmi:Text, 10)),"-",""))
		Else
			cDtEmi := StoD(StrTran(AllTrim(oXML:_InfNfe:_Ide:_DEmi:Text),"-",""))
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os Dados do Cabecalho        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙk
		AADD(aCpoSF1, {	cCGC												,; //[1]CGC
						cDoc												,; //[2]Numero do Documento
						cSerie 												,; //[3]Serie
						cCodigo												,; //[4]Fornecedor
						cNomeFor											,; //[5]Nome do Fornecedor
						IIF(cTipoNF == "N","1","")							,; //[6]Tipo da Nota
						cCodTransp											,; //[7]Codigo da Transportadora
						cTipoFrete											,; //[8]Tipo de Frete
						nPesoBruto											,; //[9]Peso Bruto
						nPesoLiq											,; //[10]Peso Liquido
						"SPED"												,; //[11]Especie
						cMarca												,; //[12]Marca
						aEspVol[1][2]										,; //[13]Qtd.Volume
						cMsgNota											,; //[14]Mensagem Nota
						cValToChar(aEspVol[2][2])							,; //[15]Especie Vol.
						cDtEmi                                              ,; //[16]Data de Emissão
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vFrete:TEXT) 		,; //[17]Valor Frete
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vSeg:TEXT)		,; //[18]Valor Seguro
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vOutro:TEXT)		,; //[19]Valor Despesas
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vDesc:TEXT)		,; //[20]Valor Desconto
						Val(oXML:_INFNFE:_TOTAL:_ICMSTOT:_vProd:TEXT)		,; //[21]Valor Mercadoria
						oEnd:_UF:TEXT										,; //[22]Estado de emissao da NF						
						"2"													,; //[23]Formulario proprio
						AllTrim(cFile)										,; //[24]Arquivo importado
						If(cTipoNF <> "N",cTipoNF," ")						,; //[25]Status
						Right(AllTrim(oXML:_InfNfe:_Id:Text),44)			,; //[26]Chave de Acesso da NF
						oXML:_InfNfe:_versao:text							,; //[27]Versão
						IIf(!lJob,cUserName,"")								,; //[28]Usuario na importacao
						dDataBase											,; //[29]Data importacao do XML
						SubStr(Time(),1,5)									,; //[30]Hora importacao XML
						cCodNfe												}) //[31]Codigo Ver.NF-e 						
	
	EndIf
	
	If lProces 
		SA5->(DbSetOrder(1))
		For nX := 1 To Len(aItens)
			
			If ValType(XmlChildEx(aItens[nX]:_Prod, "_NFCI")) <> "U" 
				cCodFCI := Upper(aItens[nX]:_Prod:_nFCI:Text)
			EndIf

			If Empty(cProdForn)
				cProdForn := Upper(AllTrim(aItens[nX]:_Prod:_cProd:Text))
				lProdFor := .F.				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica o código do produto está cadastrado no SA5				 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SA5->(SMSeek(xFilial("SA5")+cCodigo))				
				While SA5->(!EOF()) .AND. SA5->(A5_FILIAL+A5_FORNECE) == xFilial("SA5")+cCodigo
					If Alltrim(SA5->A5_CODPRF) == Upper(AllTrim(aItens[nX]:_Prod:_cProd:Text))
						cProduto := SA5->A5_PRODUTO
						lProdFor := .T.
						Exit
					Else
						
					EndIf
					SA5->(DbSkip())
				EndDo

				//Pedido do Cliente
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_XPED")) == "O"
					cPedido := AllTrim(aItens[nX]:_Prod:_xPed:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_NITEMPED")) == "O"
					nItemPed:= AllTrim(aItens[nX]:_Prod:_nItemPed:Text)
				EndIf

				If !lProdFor .And. !lRestCall
					Help(2, "ERROR", "Produto " + cProdForn + " não cadastrado", "Cadastre o produto antes de continuar")
					lProces := .F.
				ElseIf !lProdFor
				
					If !Empty(cNewProd := SmNextSeq("MV_CODPROD", "SB1"))
						aDados := {}
						aAdd(aDados,{"B1_CODPROD", cNewProd})
						aAdd(aDados,{"B1_DESCRI", aItens[nX]:_Prod:_xProd:Text})
						aAdd(aDados,{"B1_CODUM", aItens[nX]:_Prod:_uCom:Text})
						If ValType(XmlChildEx(aItens[nX]:_Prod, "_NCM")) <> "U" 
							aAdd(aDados,{"B1_NCM", aItens[nX]:_Prod:_NCM:Text})
						EndIf
						If ValType(XmlChildEx(aItens[nX]:_Prod, "_EXTIPI")) <> "U" 
							aAdd(aDados,{"B1_EX_NCM", aItens[nX]:_Prod:_EXTIPI:Text})
						EndIf
						aAdd(aDados,{"B1_CODPRF", cProdForn})
						aAdd(aDados,{"B1_LOCAL", GetMV("MV_LOCALXML")})
						aAdd(aDados,{"B1_TE", GetMV("MV_TESXML")})

						If ValType(XmlChildEx(aItens[nX]:_Prod, "_COMB")) <> "U"  .And. ValType(XmlChildEx(aItens[nX]:_Prod:_comb, "_CPRODANP")) <> "U" 
							aAdd(aDados,{"B1_CODSIMP",aItens[nX]:_Prod:_comb:_cProdANP:Text})
						EndIf

						oImposto := GetTAGICMS(aItens[nX])
						If ValType(XmlChildEx(oImposto, "_ORIG")) <> "U"
							cOrigem := AllTrim(oImposto:_Orig:Text)
							If cOrigem == "1" // Estrangeira - Importação direta, exceto a indicada no código 6;
								cOrigem := "2" // Estrangeira - Adquirida no mercado interno, exceto a indicada no código 7;
							ElseIf cOrigem == "6" // Estrangeira - Importação direta, sem similar nacional, constante em lista da CAMEX e gás natural;
								cOrigem := "7" // Estrangeira - Adquirida no mercado interno, sem similar nacional, constante em lista da CAMEX e gás natural.
							EndIf
							aAdd(aDados,{"B1_ORIGEM",cOrigem})
						EndIf

						If !Empty(cCodFCI)
							aAdd(aDados,{"B1_FCICOD",cCodFCI})
						EndIf
												
						cProduto := TrataItem(cProdForn,cCodigo,aDados,cFile,aErros)
						oImposto := Nil
					EndIf

					If Empty(cProduto)
						If lJob .And. !lNFeTransp
								aAdd(aErros,{cFile,IIF(cTipoNF $ "DB",STR0188,STR0188) +Space(1)+ oPessoa:_XNOME:Text +" [" +cCGC+"]"; //"Fornecedor " //"Cliente "###"Fornecedor"
													+IIF(cTipoNF $ "DB",STR0189,STR0189); //" sem cadastro de Produto X Fornecedor" //" sem cadastro de Produto X Fornecedor"###" sem cadastro de Produto X Fornecedor"
													+STR0190 +AllTrim(aItens[nX]:_Prod:_cProd:Text) +".",STR0191}) //" para o código "#"Gere cadastro para esta relação." //" para o código "###"Gere cadastro para esta relação."
						ElseIf lNFeTransp
							cMotivo  := STR0192//--"Cadastro Produto x Cliente" //"Cadastro Produto x Cliente"
							nNumDet	+= 1
							cDetalhe += Str(nNumDet,1)+"º " + STR0193 + STR0188 + " " + oPessoa:_XNOME:Text + STR0194 + STR0188 + STR0190 + AllTrim(aItens[nX]:_Prod:_cProd:Text)+ cPulaLinha //--"Erro: "#//--"Cliente "#//--" sem cadastro de Produto X"#//--"Cliente"#//--"para o código "  //"Erro: "###"Cliente "###" sem cadastro de Produto X "###"Cliente "###" para o código "
							aAdd(aErros,{cFile,cDetalhe,STR0026}) //"Verifique as informações da Nf-e." //"Verifique as informações da Nf-e."					
						EndIf
						lProces := .F.
					EndIf
				EndIf				
			EndIf

			nQuant		:= Val(aItens[nX]:_Prod:_qCom:Text)

			If !lNFeTransp .And. lProces
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe a Tag para os valores de frete/seguro/despesa³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nFretItem  := 0
				nDespItem  := 0
				nSegItem   := 0    
				nDescItem  := 0

				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VFRETE")) == "O"
					nFretItem := Val(aItens[nX]:_Prod:_vFrete:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VOUTRO")) == "O"
					nDespItem := Val(aItens[nX]:_Prod:_vOutro:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VSEG")) == "O"
					nSegItem := Val(aItens[nX]:_Prod:_vSeg:Text)
				EndIf
				If ValType(XmlChildEx(aItens[nX]:_Prod,"_VDESC")) == "O"
					nDescItem := Val(aItens[nX]:_Prod:_vDesc:Text)
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe a Tag lote		   								 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				cLote    := Space(TamSX3("D1_LOTE")[1])
				dDtFabri := CToD("")
				dDtValid := CToD("")
				If ValType(XmlChildEx(aItens[nX]:_PROD,"_MED")) == "O"
					cLote		:= PADR(Right(aItens[nX]:_PROD:_MED:_NLOTE:TEXT, TamSX3("D1_LOTE")[1]), TamSX3("D1_LOTE")[1])
					dDtFabri	:= aItens[nX]:_PROD:_MED:_DFAB:TEXT
					dDtValid	:= aItens[nX]:_PROD:_MED:_DVAL:TEXT
					
					//Converte a data do XML para o padrão	do sistema									
					For nY := 1 To 2
						nPosFab		:= At("-",dDtFabri)
						nPosVld		:= At("-",dDtValid)
						
						dDtFabri		:= Stuff(dDtFabri,nPosFab,1, "")
						dDtValid      := Stuff(dDtValid,nPosVld,1, "")
					Next nY
					dDtFabri := StoD(dDtFabri)
					dDtValid := StoD(dDtValid)
				EndIf
				
				SB1->(DbSetOrder(1))
				If SB1->( SMSeek(xFilial("SB1")+cProduto) )
					If !Empty(SB1->B1_CODCATE)
						cCatFin := SB1->B1_CODCATE
					EndIf
					
					cCodUM := SB1->B1_CODUM
					If SB1->B1_CONV > 0
						cSegUni := SB1->B1_SEGUM
						// Caso a unidade de medida do documento de entrada esteja igual a segunda unidade de medida do cadastro do produto
						// Deverá realizar a conversão inversa da quantidade					
						If AllTrim(Upper(aItens[nX]:_PROD:_UCOM:TEXT)) ==  AllTrim(Upper(SB1->B1_SEGUM))
							nQtdSegUni := nQuant
							If AllTrim(Upper(SB1->B1_TIPCONV)) == "M"
								nQuant := Round(nQtdSegUni/SB1->B1_CONV,5)
							Else
								nQuant := Round(nQtdSegUni*SB1->B1_CONV,5)
							EndIf
							
						Else
						// Caso a unidade de medida do documento de entrada esteja igual ou diferente do unidade do cadastro do produto
						// Manterá o valor da quantidade que veio do documento de entrada e converte o valor da segunda unidade de medidia de acordo 
						// com a conversao no cadastro do produto
							If AllTrim(Upper(SB1->B1_TIPCONV)) == "M"
								nQtdSegUni := Round(nQuant*SB1->B1_CONV,5)
							Else
								nQtdSegUni := Round(nQuant/SB1->B1_CONV,5)
							EndIf
						EndIf
						
					Else
						cSegUni := ""
						nQtdSegUni := 0
					EndIf

				EndIf
				
				nPrecUni := Round(Val(aItens[nX]:_PROD:_VPROD:TEXT) / nQuant, 5)

				//----------------------------------------------------------------
				// Importa dados de DI
				//----------------------------------------------------------------
				aDI := nil
				If !IsNull(XmlChildEx(aItens[nX]:_PROD, "_DI"))
					aDI := { ;
							{ "NDI", aItens[nX]:_PROD:_DI:_nDI:TEXT } ;
						,	{ "DTEMI", STOD(JustChars(aItens[nX]:_PROD:_DI:_dDI:TEXT, "0123456789")) } ;
						,	{ "LOCEMB", aItens[nX]:_PROD:_DI:_xLocDesemb:TEXT } ;
						,	{ "UFDESEM", aItens[nX]:_PROD:_DI:_UFDesemb:TEXT } ;
						,	{ "DTDESEM", STOD(JustChars(aItens[nX]:_PROD:_DI:_dDesemb:TEXT, "0123456789")) } ;
						,	{ "NADIC", TryGet({|| &(aItens[nX]:_PROD:_DI:_adi:_nAdicao:TEXT) }, 0) } ;
						,	{ "VDESADU", TryGet({|| &(aItens[nX]:_IMPOSTO:_II:_vDespAdu:TEXT) }, 0) } ;
						,	{ "IOF", TryGet({|| &(aItens[nX]:_IMPOSTO:_II:_VIOF:TEXT) }, 0) } ;
						,	{ "BC", TryGet({|| &(aItens[nX]:_IMPOSTO:_II:_vBC:TEXT) }, 0) } ;
						,	{ "VII", TryGet({|| &(aItens[nX]:_IMPOSTO:_II:_vII:TEXT) }, 0) } ;
					}
				EndIf
				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³  DADOS DO PRODUTO      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                     
				aAdd(aCpoSD1,{xFilial("SC7")												,; //[1]Filial
								cCGC														,; //[2]CGC
								aItens[nX]:_PROD:_CPROD:TEXT								,; //[3]Código do produto do Fornecedor
								aItens[nX]:_PROD:_XPROD:TEXT								,; //[4]Descrição do produto do Fornecedor
								PadL(aItens[nX]:_nItem:Text,TamSX3("D1_ITEM")[1],"0")		,; //[5]Item
								cProduto													,; //[6]Produto
								cCodUM 														,; //[7]Unidade de Medida
								nQuant														,; //[8]Qtde
								nPrecUni													,; //[9]Vlor Unitário
								aItens[nX]:_PROD:_CFOP:TEXT									,; //[10]CFOP
								cCodigo														,; //[11]Forncedor
								cDoc														,; //[12]Documento
								cSerie														,; //[13]Serie
								nFretItem													,; //[14]Valor Frete
								nDespItem							   						,; //[15]Valor Despesa
								nSegItem													,; //[16]Valor Seguro
								nDescItem													,; //[17]Valor Desconto
								Round(nQuant * nPrecUni, 2)									,; //[18]Vlor Total		
								cPedido														,; //[19]Pedido do Cliente
								cLote														,; //[20]Lote
								dDtFabri													,; //[21]Data de Fabricacao
								dDtValid													,; //[22]Data de Validade
								nItemPed													,; //[23]Item do Pedido
								""       													,; //[24]TES
								""															,; //[25]CFOP ENTRADA
								cCatFin														,; //[26]Categoria
								cSegUni                                                     ,;// [27] Segunda Unidade de Medida
								nQtdSegUni													,;// [28] Segunda Quantidade do item
								cCodFCI                                   					; // [29] Codigo FCI
							,	aDI															;
								})
								
				cProdForn := ""
				cProduto  := ""
				cCatFin   := ""
			EndIf
		Next nX
    EndIf

    If lProces	    	    
	    //Verifica o vinculo com o pedido de compra
		lPedido := PedidoNfe(@aCpoSF1, @aCpoSD1, aErros, cFile)
		lProces := lPedido
		If	lPedido
			If lRestCall
				oModel := FWLoadModel("SM2M040")
				oModel:SetOperation(3)
				lProces := oModel:Activate()
				If lProces
					cJson := SmModel2Json(oModel, "SF1MASTER", "InflowInvoice")
					If Empty(cJson)
						lProces := .F.
						HELP(2, "ProcXml", "erro", "corrija")
					Else
						SmRestResponse(cJson)
					EndIf
				EndIf
				oModel:Deactivate()
				FWFreeObj(oModel)
			Else
				lProces := (FWExecView(STR0169, "SM2M040", MODEL_OPERATION_INSERT) == 0)
			EndIf
		EndIf
    EndIf

    If !lRestCall .And. (lDelFile .Or. !Empty(aErros))
    	If lRestCall
    		lProces := .F.
    	EndIf
    	HELP(2, "ProcXml", STR0176, aErros[1][2])
    EndIf
EndIf

FWFreeObj(aErros) //Limpa o array. 

//-- Copia o arquivo para pasta dos processados
FClose(nHandle1)
If !lRestCall .And. lProces .And. !SmIsHtml()
	MoveFile(cDirLay+DIRALER+cFile, cDirLay+DIRALER+DIRLIDO+cFile)
EndIf

Return lProces

//-------------------------------------------------------------------
/*/{Protheus.doc} IMPNFEXML

Carrega as informações do XML no Model para importação

@author Allan Constantino Bonfim
@since 12/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IMPNFEXML(aDadosSF1, aDadosSD1, oModelAct)

Local cTipo    		:= ""
Local nItem			:= 0
Local cProxNum		:= ProxNum()
Local cCFOP      	:= ""
Local oModelSF1
Local oModelSD1
Local oModelSWN
Local oModelTOT 
Local nY

Private N  //Compatibilidade MaFisRef
Private aHeader  //Compatibilidade MaFisRef
Private aCols  //Compatibilidade MaFisRef
Private oView 	:= FWViewActive()

Default oModelAct := FwModelActive()

oModelSF1 	:= oModelAct:GetModel("SF1MASTER")
oModelSD1	:= oModelAct:GetModel("SD1DETAIL")
oModelSWN	:= oModelAct:GetModel("SWNDETAIL")
oModelTOT	:= oModelAct:GetModel("SF1TOTAIS")
oModelDES	:= oModelAct:GetModel("SF1DESCON")

N 			:= oModelSD1:GetLine()
aHeader		:= oModelSD1:aHeader
aCols		:= oModelSD1:aCols

MaFisSave()
MaFisEnd()
	
If Len (aDadosSF1) > 0

	oModelSF1:SetValue("F1_DOC"		, aDadosSF1[1][02])
	oModelSF1:SetValue("F1_SERIE"	, aDadosSF1[1][03])
	oModelSF1:SetValue("F1_FORMUL"	, aDadosSF1[1][23])
	oModelSF1:SetValue("F1_TIPO"	, aDadosSF1[1][06])
	
	If aCpoSF1[1][25] == "B" 
		oModelSF1:SetValue("F1_TIPO"	, "4")
		cTipo         := "B"
	EndIf
	
	If cPaisLoc <> "BRA"
		oModelSF1:SetValue("F1_TIPO", "1")
	EndIf
	
	Do Case
		Case oModelSF1:GetValue("F1_TIPO") == "1"
			cTipo := "N"
		Case oModelSF1:GetValue("F1_TIPO") == "2"
			cTipo := "D"
		Case oModelSF1:GetValue("F1_TIPO") == "3"
			cTipo := "C"
		Case oModelSF1:GetValue("F1_TIPO") == "4"
			cTipo := "B"			
		Case oModelSF1:GetValue("F1_TIPO") == "6"
			cTipo := "I"
		Case oModelSF1:GetValue("F1_TIPO") == "7"
			cTipo := "P"
	EndCase
	
	//Para realizar as validações e incializar a parte fical
	If !oModelSF1:SetValue("F1_PESSOA"	, aDadosSF1[1][04])
		oModelSF1:LoadValue("F1_PESSOA"	, aDadosSF1[1][04])
	EndIf
	
	oModelSF1:SetValue("F1_NOMPES"	, Posicione("SA1", 1, aDadosSF1[1][04], "A1_NOME"))	
	oModelSF1:SetValue("F1_TRANSP"	, aDadosSF1[1][07])
	oModelSF1:SetValue("F1_TPFRETE"	, aDadosSF1[1][08])
	oModelSF1:SetValue("F1_QTDVOL"	, aDadosSF1[1][13])
	oModelSF1:SetValue("F1_PESBRUT"	, aDadosSF1[1][09])
	oModelSF1:SetValue("F1_PESLIQ"	, aDadosSF1[1][10])
	oModelSF1:SetValue("F1_ESPECIE"	, aDadosSF1[1][11])
	oModelSF1:SetValue("F1_MARCA"	, aDadosSF1[1][12])
	oModelSF1:SetValue("F1_MENNOTA"	, SubStr(ValidObs(aDadosSF1[1][14]),1,Len(F1_MENNOTA)))	
	oModelSF1:SetValue("F1_ESPVOL"	, aDadosSF1[1][15])
	oModelSF1:SetValue("F1_EMISSAO"	, aDadosSF1[1][16])
	oModelSF1:SetValue("F1_CHVNFE"	, aDadosSF1[1][26])
	oModelSF1:SetValue("F1_CODNFE"	, aDadosSF1[1][31])
	
	CreateSX1(aPerg)
	Pergunte(cPerg, .F.)
	
	If MV_PAR01 == 2 .And. !EMPTY(MV_PAR02)
		oModelSF1:SetValue("F1_LANPAD", PADR(MV_PAR02, TamSX3("F1_LANPAD")[1]))
	EndIf
	
	If Posicione("SA1", 1, aDadosSF1[1][04], "A1_DUPCRED") $ "1|2"
		oModelSF1:SetValue("F1_DUPCRED", Posicione("SA1", 1, aDadosSF1[1][04],"A1_DUPCRED"))
	Else
		oModelSF1:SetValue("F1_DUPCRED", cValToChar(MV_PAR04))
	EndIf
	
EndIf

If !MaFisFound("NF")
	MaFisIni(oModelSF1:GetValue("F1_PESSOA"), If(oModelSF1:GetValue("F1_TIPO") $ "2|4", "C", "F"), cTipo, Nil, aRelImp,, .T.)
EndIf

If Len (aDadosSD1) > 0
	
	aColsSWN := {}	
	
	For nItem := 1 To Len(aDadosSD1)
		
		If nItem > oModelSD1:Length()
			oModelSD1:AddLine()
		Else
			oModelSD1:GoLine(nItem)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a montagem de uma linha em branco no oGetDados:aCols.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SD1")

		MaFisIniLoad(nItem)
		
		For nY := 1 To Len(aRelImp)
			If aRelImp[ny][1] == "SD1"
				MaFisLoad(aRelImp[ny][3],SD1->(FieldGet(FieldPos(aRelImp[ny][2]))), nItem)
			EndIf
		Next
		
		MaFisEndLoad(nItem, 2)
		
		oModelSD1:LoadValue("D1_EMISSAO"	, aDadosSF1[1][16])
		oModelSD1:LoadValue("D1_DTDIGIT"	, aDadosSF1[1][29])
		oModelSD1:LoadValue("D1_NUMSEQ"		, cProxNum)
		oModelSD1:LoadValue("D1_IDENTB6"	, cProxNum)
		
		oModelSD1:LoadValue("D1_CODPROD", aDadosSD1[nItem][06])	
		MaFisLoad("IT_PRODUTO", aDadosSD1[nItem][06], nItem)		

		oModelSD1:LoadValue("D1_DESCRI"	, POSICIONE("SB1", 1, aDadosSD1[nItem][06],"B1_DESCRI"))
		oModelSD1:LoadValue("D1_CODUM"	, aDadosSD1[nItem][07])		
		
		oModelSD1:LoadValue("D1_QUANT"	, aDadosSD1[nItem][08])
		MaFisLoad("IT_QUANT", aDadosSD1[nItem][08], nItem)
		
		oModelSD1:LoadValue("D1_PRCUNI"	, aDadosSD1[nItem][09])
		MaFisLoad("IT_PRCUNI", aDadosSD1[nItem][09], nItem)

		oModelSD1:LoadValue("D1_SEGUM"	, aDadosSD1[nItem][27])
		oModelSD1:LoadValue("D1_UNSVEN"	, aDadosSD1[nItem][28])
		
		oModelSD1:LoadValue("D1_TOTAL"	, (aDadosSD1[nItem][08] * aDadosSD1[nItem][09]))
		MaFisLoad("IT_VALMERC", (aDadosSD1[nItem][08] * aDadosSD1[nItem][09]), nItem)						  
	
		oModelSD1:LoadValue("D1_VALDESC", aDadosSD1[nItem][17])
		oModelSD1:LoadValue("D1_LOCAL"	, RetB1Locap(aCpoSD1[nItem][6]))
		
		If SmUseLote(aDadosSD1[nItem][06]) $ "L/F"
			oModelSD1:LoadValue("D1_LOTE"	, aDadosSD1[nItem][20])
			oModelSD1:LoadValue("D1_DTFABRI", aDadosSD1[nItem][21])	
			oModelSD1:LoadValue("D1_DTVALID", aDadosSD1[nItem][22])								
		EndIf
				
		oModelSD1:LoadValue("D1_NUMPED"	, aDadosSD1[nItem][19])	
		oModelSD1:LoadValue("D1_ITEMPC"	, aDadosSD1[nItem][23])
		oModelSD1:LoadValue("D1_FILPED"	, aDadosSD1[nItem][01])
		
		oModelSD1:SetValue("D1_TES"	, aDadosSD1[nItem][24])
		MaFisAlt("IT_TES", oModelSD1:GetValue("D1_TES"), nItem)
		MaFisLoad("IT_TES", oModelSD1:GetValue("D1_TES"), nItem)
		MaAvalTes("E", oModelSD1:GetValue("D1_TES"))
		//MaFisRef("IT_TES", "MT100", oModelSD1:GetValue("D1_TES"))
		xMaFisRef("IT_TES", "MT100", oModelSD1:GetValue("D1_TES"),, "SD1DETAIL")
		
		cCFOP := MaFisCFO(nItem)//Verifica a CFOP correta de acordo com o parâmetro MV_ESTADO
		oModelSD1:LoadValue("D1_CFOP"	, cCFOP)
		MaFisLoad("IT_CF", cCFOP, nItem)

		oModelSD1:LoadValue("D1_CODCAT"	, aDadosSD1[nItem][26])
		oModelSD1:LoadValue("D1_CLASFIS", POSICIONE("SB1", 1, aDadosSD1[nItem][06], "B1_ORIGEM") + POSICIONE("SF4", 1, aDadosSD1[nItem][24], "F4_SITTRIB"))
		oModelSD1:LoadValue("D1_FCICOD"	, aDadosSD1[nItem][29])
	
		If !IsNull(aDadosSD1[nItem, 30])
			AADD(aColsSWN, {cItemSD1, aDadosSD1[nItem, 30]})
		EndIf
	
		MaFisEndLoad(nItem)
	
		SC8->(DbSetOrder(1))
		SC8->(SMSeek(xFilial("SC8") + aDadosSD1[nItem][19] + aDadosSD1[nItem][20]))
	
	 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Item possui rateio no pedido.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M2M040ItRa(nItem)
	
		MaColsToFis(oModelSD1:aHeader, oModelSD1:aCols, oModelSD1:GetLine(), "MT100", .F.)
		
	Next

	oModelSD1:GoLine(1)
EndIf

If Len (aDadosSF1) > 0
	oModelTOT:SetValue("TOT_FRETE"	, aDadosSF1[1][17])
	oModelTOT:SetValue("TOT_DESPES", aDadosSF1[1][19]+aDadosSF1[1][18])
	oModelTOT:SetValue("TOT_VALDES", aDadosSF1[1][20])
	
	oModelDES:SetValue("DES_FRETE"	, aDadosSF1[1][17])
	oModelDES:SetValue("DES_DESPES", aDadosSF1[1][19]+aDadosSF1[1][18])
	oModelDES:SetValue("DES_VALDES", aDadosSF1[1][20])	

	M2M040VFold("NF_FRETE"		, aDadosSF1[1][17], .T.)
	M2M040VFold("NF_DESPESA"	, aDadosSF1[1][19]+aDadosSF1[1][18], .T.)//Seguro + Despesa
	M2M040VFold("NF_DESCONTO"	, aDadosSF1[1][20], .T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder do Financeiro                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MVC040DUPL()

Eval(bRefresh)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2040CONDP

Função para alterar a consulta padrão (LOOKUP)

@author Allan Constantino Bonfim
@since 12/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2040CONDP(cField)
           
Local oModel     := FWModelActive()
Local cRet       := "SAO" // Consulta padrão de Fornecedores

If oModel:GetValue("SF1MASTER", "F1_TIPO") == "2" // Devolução
	cRet       := "SAL" // Consulta padrão de Clientes
ElseIf oModel:GetValue("SF1MASTER", "F1_TIPO") $ "4|6|7"
	cRet       := "FEC" // Consulta padrão de Clientes e Fornecedores (Notas de beneficiamento para serviço e manutenção em clientes)
EndIf

Return cRet

//TODO
//-------------------------------------------------------------------
/*/{Protheus.doc} M040CABOK

Função para validar o campo Produto do aCols, onde não é permitido preencher este campo enquanto 
os campos obrigatórios do cabeçalho não estiverem preenchidos.

@author Allan Bonfim
@since 18/11/2015
@version 1.0
/*/
// ----------------------------------------------------------------- - -
Static Function M040CABOK(cCpo)

Local oModel    := FWModelActive()
Local lRet      := .T.

Default cCpo	:= ""

If Valtype(oModel) == "O"
	If !oModel:GetModel("SF1MASTER"):VldData(.F.)
		HELP(2, "OBRIGAT", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho.") //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		lRet := .F.
	EndIf
	
	If !lRet
		If ALLTRIM(cCpo) == "D1_CODPROD"
			oModel:LoadValue("SD1DETAIL", "D1_CODPROD", SPACE(TamSX3("D1_CODPROD")[1]))
		EndIf
	EndIf
EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M040VLPERG

Validação das Perguntas da rotina

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//------------------------------------------------------------------- 
FUNCTION M040VLPERG(cMvPar)

Local lRet	:= .F.
Local aArea	:= GetArea()

If UPPER(ALLTRIM(cMvPar)) == "MV_PAR01"
	If MV_PAR01 == 1 .OR. MV_PAR01 == 2
		lRet := .T.
	EndIf 
ElseIf UPPER(ALLTRIM(cMvPar)) == "MV_PAR02"
	If VAZIO() .OR. (EXISTCPO("CVA") .And. FVALLPATIV(MV_PAR02, "1"))
		lRet := .T.
	EndIf
ElseIf UPPER(ALLTRIM(cMvPar)) == "MV_PAR03"
	If MV_PAR03 == 1 .OR. MV_PAR03 == 2
		lRet := .T.
	EndIf
ElseIf UPPER(ALLTRIM(cMvPar)) == "MV_PAR04"
	If MV_PAR04 == 1 .OR. MV_PAR04 == 2
		lRet := .T.
	EndIf
EndIf

RestArea(aArea)

Return lRet

Function FormaPg()
Local oLic := SmGetLicense()
Local nFormaPg := SmRestBuff("MV_FORMAPG")

If nFormaPg == nil
	nFormaPg := IIF(oLic:nProdID == 18, GetMV("MV_FORMAPG", .F., 0), 0)
	SmRestBuff("MV_FORMAPG", nFormaPg)
EndIf

Return nFormaPg