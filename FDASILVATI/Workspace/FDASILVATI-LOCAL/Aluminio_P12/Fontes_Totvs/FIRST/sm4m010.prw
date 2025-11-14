#INCLUDE "sm4m010.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.ch"
Static oLblDime
Static oDimMult
Static lIsJob := (GetRemoteType() == -1)

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4M010
Pedido de Venda
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SM4M010(cAlias, nReg, nOpc)
Local aRotina    := MenuDef()
Local i
Local aLegenda   := {}

//Abrir Alias
Local aFixe      := {{FieldDIC( "C5_STATUS",SD_FTITLE,"SC5")    ,"C5_STATUS"}}    

//Filtro no Browse
Local cFilter    := ""

Local oUser      := SmUserUtil(.T.)
Local cVend      := oUser:GetVend()

Local oDados     := If(Type("xDados") == "O", xDados, SmRestContent())
Local lRESTexec  := !( Empty(oDados) )
Local lRet       := .T. 

Local PvF12      := GetPergunte(lRESTexec)
Local olic       := SmGetLicense()

PRIVATE oBrowse
PRIVATE bDoRefresh	    := {|| }
PRIVATE bGDRefresh		:= {|| (oView:Refresh()) }		// Efetua o Refresh da GetDados
PRIVATE bRefresh		:= {|| (A010Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF

PRIVATE nTipFil  := 0

PRIVATE cRotina  := ""
Private cRotOld    := ""
 
PRIVATE aNFBasRet := {}					

PRIVATE aNFVRetIR := {}

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {} 

Private lRps     := .F.

//Integrações
Sm040Integra(SuperGetMV("MV_UMOVMAI"))
SmImpIntegra(.F.)

If SuperGetMV("MV_BXVEN") .And. SmPDV()
	SmMsgRun(, {|| SmIPDV530() }, "Integrando com serviço do PDV. Por favor aguarde...")
EndIf

SmImpPool(.T.)

PergPedVen()

Pergunte("M4M010",.F.)
nTipFil:=Mv_Par02

bCodeF12 := SetKey( VK_F12 )

If !Empty(nOpc)
	dbSelectArea("SF2")
	If !Empty(nReg)
		dbGoTo(nReg)
	EndIf

	If nOpc == 2			//"Visualizar"
		FWExecView(SmOpcDesc(MODEL_OPERATION_VIEW), "SM4M010", MODEL_OPERATION_VIEW)
	ElseIf nOpc == 7		//"Faturar"
		M4010FatN()
	ElseIf nOpc == 8		//"Imprimir"		
		M4010Imp()
	ElseIf nOpc == 10		//"Rel. de Separação de Pedido De Venda"
		SM4C250()
	ElseIf nOpc == 11		//"Eliminar Resíduo"
		lRet := M4010Encer(nil,nil,nil,lRESTexec)
	ElseIf nOpc == 12		//"Recalcular"
		lRet := M4010Recal(nil,nil,nil,lRESTexec)
	ElseIf nOpc == 13		//"Liberar Orc."
		lRet := M4010LiOrc(nil,nil,nil,lRESTexec)
	ElseIf nOpc == 14		//"Excluir Orc."
		M4010ExOrc()
	ElseIf nOpc == 15		//"Cancelar Orc."
		lRet := M4010CaOrc(nil,nil,nil,lRESTexec)
	ElseIf nOpc == 16		//"Notas fiscais"
		CsNotPed("SC5")
	ElseIf nOpc == 17		//"Liberar"
		lRet := M4010Liber(nil,nil,nil,lRESTexec)
	ElseIf nOpc == 18		//"Gerar Ordem de Serviço"
		If olic:HasServiceOrder()
			lRet := M4M010INOS(nil,nil,nil,lRESTexec)
		Else
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Rotina não disponível"
		EndIf
	ElseIf nOpc == 19		//"Excluir Ordem de Serviço"
		If olic:HasServiceOrder()
			lRet := M4M010DEOS(nil,nil,nil,lRESTexec)
		Else
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Rotina não disponível"
		EndIf
	ElseIf nOpc == 20		//"Parâmetros"
		lRet := Eval(PvF12)
	ElseIf nOpc == 21		//"Cliente"
		M4M400Clie()
	ElseIf nOpc == 22		//"Mobilidade: Importar Orçamento"
		Sm040Integra()
	ElseIf nOpc == 23
		SmImpIntegra(.T., 1)
		Pergunte("M4M010",.F.)
	Else
		FWExecView(SmOpcDesc(nOpc), "SM4M010", nOpc) //3 - "Inserir", 4 - "Alterar", 5 - "Excluir", 9 - "Copia"
	EndIf
	
Else

SetKey( VK_F12, PvF12 ) 

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SC5")
oBrowse:SetaRotina(aRotina)
If IsIncallStack("SM4M010PED")
	oBrowse:SetDescription(STR0304)
ElseIf IsIncallStack("SM4M010ORC")
	oBrowse:SetDescription(STR0134)
Else
	oBrowse:SetDescription(STR0261)
EndIf

If IsIncallStack("SM4M010ORC") //Rotina de orçamento
	oBrowse:SetFilterDefault('C5_STATUS $ "7|8"')
ElseIf IsIncallStack("SM4M010PED") //Rotina de pedidos
	oBrowse:SetFilterDefault('!C5_STATUS $ "7|8"')
ElseIf MV_PAR02 == 1 // Orçamento
	oBrowse:SetFilterDefault('C5_STATUS $ "7|8"')
ElseIf MV_PAR02 == 2 // Pedido de Venda
	oBrowse:SetFilterDefault('!C5_STATUS $ "7|8"')
EndIf

aLegenda := M4M010Lege()
For i := 1 To Len(aLegenda)
	oBrowse:AddLegend( aLegenda[i][1], aLegenda[i][2]	, aLegenda[i][3]  )
Next

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

oBrowse:Activate()

SetKey( VK_F12, bCodeF12 )

EndIf

Return lRet

Static Function GetPergunte(lRESTexec)
Local bRet
Local lOk
Local nTipFil

If  lRESTexec
	bRet := {|| RestPergunte() }
ElseIf IsInCallStack({"SM4M010ORC", "SM4M010PED"})
	bRet := {|| Pergunte("M4M010",.T.) }
Else
	bRet := {||lOk := Pergunte("M4M010",.T.), Iif(lOk,(nTipFil:=Mv_Par02, doFiltro(nTipFil), SysRefresh(),dbGoTop()),"")}
EndIf

Return bRet

Static Function DoFiltro(nTipFil)

If IsIncallStack("SM4M010ORC")
	oBrowse:SetFilterDefault('C5_STATUS $ "7|8"')
ElseIf IsIncallStack("SM4M010PED")
	oBrowse:SetFilterDefault('!C5_STATUS $ "7|8"')
ElseIf MV_PAR02 == 1 // Orçamento
	oBrowse:SetFilterDefault('C5_STATUS $ "7|8"')
ElseIf MV_PAR02 == 2 // Pedido de Venda
	oBrowse:SetFilterDefault('!C5_STATUS $ "7|8"')
EndIf

Return

/*/{Protheus.doc} RestPergunte
	Função utilizada para obter os parametros do cadastro de pedido de vendas para o serviço Rest

@author Antonio C Ferreira
@since 01/10/2015
@version 1.0
/*/
STATIC Function RestPergunte()
Local lRet   := .T.
Local cResp  := ""

Pergunte("M4M010", .F.)

cResp += '{'
cResp += ' "GroupInvoicesItems" : ' + SmTrimJson(MV_PAR01)
cResp += ',"Filter" : '             + SmTrimJson(MV_PAR02)
cResp += ',"StandartEntryid" : '    + SmTrimJson(MV_PAR03)
cResp += ',"TESid" : '              + SmTrimJson(MV_PAR04)
cResp += ',"Categoryid" : '         + SmTrimJson(MV_PAR05)
cResp += ',"PaymentConditionid" : ' + SmTrimJson(MV_PAR06)
cResp += '}'

SmRestResponse(cResp)

Return lRet


/*/{Protheus.doc} M4M010Rest
	Função utilizada para atualizar os parametros do cadastro de pedido de vendas pelo serviço Rest

@author Antonio C Ferreira
@since 02/10/2015
@version 1.0
/*/
Function M4M010Rest()
Local lRet   := .T.
Local aJson  := SmRestContent()
Local cMensagem
Local nA

//nil
lRet := WritePergunte("M4M010", { 	aJson[#"GroupInvoicesItems"], aJson[#"Filter"],;
										aJson[#"StandartEntryid"], aJson[#"TESid"],;
										aJson[#"Categoryid"], aJson[#"PaymentConditionid"] }, ;
										@cMensagem, @nA) //Alessandro em 04/11/2015


If !lRet
	Help(2,"Parametros", cMensagem + " " + ParField(nA), "") //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Nosso Numero foi informado corretamente."
EndIf

Return lRet

/*/{Protheus.doc} ParField
	Função de para código da mensagem vs json

@author Thiago.Santos
@since 19/01/2016
@version 1.0
/*/


Static Function ParField(nA)
Local cRet := ""

If nA == 1
	cRet := "GroupInvoicesItems"
ElseIf nA == 2
	cRet := "Filter"
ElseIf nA == 3
	cRet := "StandartEntryid"
ElseIf nA == 4
	cRet := "TESid"
ElseIf nA == 5
	cRet := "Categoryid"
ElseIf nA == 6
	cRet := "PaymentConditionid"
EndIf

Return cRet

/*/{Protheus.doc} M4M010Lege
	Função utilizada para legenda da FWmBrowse

@author Bruno Akyo Kubagawa
@since 05/02/2014
@version 1.0
/*/
Function M4M010Lege(cAlias, nReg, nOpc, nTipo)
Local aRet       := {}

aAdd(aRet,{"SC5->C5_STATUS=='1'", "BR_VERDE"   , STR0038})//"Pendente"
aAdd(aRet,{"SC5->C5_STATUS=='3'", "BR_VERMELHO"		, STR0039})//"Faturado"
aAdd(aRet,{"SC5->C5_STATUS=='2'", "BR_AZUL"	, STR0040})//"Elim.Resíduo"
If cPaisLoc <> "BRA"
	aAdd(aRet,{"SC5->C5_STATUS=='5'", "BR_LARANJA"	, STR0050})//"Classificado"
EndIf
aAdd(aRet,{"SC5->C5_STATUS=='4'", "BR_PRETO"	, STR0106})//"Bloqueado"
aAdd(aRet,{"SC5->C5_STATUS=='6'", "BR_AMARELO"	, STR0124})//"Parcialmente Faturado"
aAdd(aRet,{"SC5->C5_STATUS=='7'", "BR_MARROM"	, STR0134})//"Orçamento de Venda"
aAdd(aRet,{"SC5->C5_STATUS=='8'", "BR_PINK"	, STR0135})//"Orçamento Cancelado" 
aAdd(aRet,{"SC5->C5_STATUS=='9'", "BR_LARANJA"  , STR0214})//"Bloqueado por inadimplência"
aAdd(aRet,{"SC5->C5_STATUS=='A'", "BR_CINZA"    , STR0215})//"Bloqueado por Limite de Desconto"
aAdd(aRet,{"SC5->C5_STATUS=='C'", "BR_VIOLETA"   , STR0299})//"Cancelado no CIASHOP"

aRet := SmSubTitle(aRet, aRet, nTipo)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local lLoadAll   := FWIsAllMenu()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruSC5 := FWFormStruct( 1, "SC5", /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruSC6 := FWFormStruct( 1, "SC6", /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oStruSEA := FWFormStruct( 1, "SEA", /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oStruTot := DefStrModT()
Local oStruDes := DefStrModD()
Local oStruFin := DefStrModF("SC5", "SC6")
Local oModel
Local nI       := 0
Local aFields  := {}

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM4M010", { |oMdl| M4M010Pre( oMdl ) }, { |oMdl| M4M010Pos( oMdl ) }, M4M010Grv():New(), { |oMdl| M4M010Canc( oMdl ) } )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
// Campos do cabeçalho do pedido de venda
oModel:AddFields( "SC5MASTER", /*cOwner*/, oStruSC5, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ )

// Campos do folder do rodapé Totais
oModel:AddFields( "SC5TOTAIS", "SC5MASTER", oStruTot, /*bLinePre*/,  /*bPosValidacao*/, { || LoadTotais()} )

// Campos do folder do rodapé Desconto/Frete/Despesa
oModel:AddFields( "SC5DESCON", "SC5MASTER", oStruDes, /*bLinePre*/,  /*bPosValidacao*/, { || LoadDescon()} )

// Campos do folder do rodapé Titulos a Receber
oModel:AddFields( "SC5FINANC", "SC5MASTER", oStruFin, /*bLinePre*/,  /*bPosValidacao*/, { || LoadFinanc()} )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
// Campos dos itens do pedido de venda
oModel:AddGrid( "SC6DETAIL", "SC5MASTER", oStruSC6, { |oModelGrid, nLine, cAction| M4M010LPre( oModelGrid, nLine, cAction )}/*bLinePre*/, { |oModelGrid, nLine | M4M010LPos( oModelGrid, nLine )}/*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "SC6DETAIL", { { "C6_FILIAL", "xFilial( 'SC6' )" }, { "C6_NUM", "C5_NUM" } }, SC6->( IndexKey( 1 ) ) )

// Liga o controle de nao repeticao de linha
oModel:GetModel( "SC6DETAIL" ):SetUniqueLine( {"C6_ITEM"} )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
// Campos dos vencimentos do pedido de venda
oModel:AddGrid( "SEADETAIL", "SC5MASTER", oStruSEA, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "SEADETAIL", { { "EA_FILIAL", "xFilial( 'SEA' )" }, { "EA_NUM", "C5_NUM" } }, SEA->( IndexKey( 1 ) ) )

oModel:GetModel( "SEADETAIL" ):SetNoInsertLine(.T.) //Bloqueia a inserção de linha
oModel:GetModel( "SEADETAIL" ):SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
oModel:GetModel( "SEADETAIL" ):SetOptional(.T.) //Grid de vencimentos não é obrigatória

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0008 ) //"Pedido de Venda"

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SC5MASTER" ):SetDescription( STR0008 ) //"Pedido de Venda"
oModel:GetModel( "SC6DETAIL" ):SetDescription( STR0010 ) //"Item Pedido de Venda"
oModel:GetModel( "SC5TOTAIS" ):SetDescription( STR0015 ) //"Totais"
oModel:GetModel( "SC5DESCON" ):SetDescription( STR0016 ) //"Desconto/Despesa/Frete"
oModel:GetModel( "SC5FINANC" ):SetDescription( STR0167 ) //"Fincanceiro"
oModel:GetModel( "SEADETAIL" ):SetDescription( STR0018 ) //"Títulos a Receber"

// Valida a ativação do Model.
oModel:SetVldActivate({|oModel| M4M010VAct(oModel)})

// Executa bloco de código ao ativar o Model.
oModel:SetActivate({|oModel, oOwner| M4M010Act(oModel, oOwner)})  
FstAddLKD("C5_PESSOA", {|cField| M4010Conpd(cField)	}) // Altera a consulta padrão (lookup)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010VAct
Valida a ativação da Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010VAct(oModel)
Local lRet := .T.
Local nOperation := oModel:GetOperation()

If	nOperation == MODEL_OPERATION_UPDATE .or.;
	nOperation == MODEL_OPERATION_DELETE .or.;
	nOperation == 6

	If lRet .And. SC5->C5_STATUS == "3" .And. !IsInCallStack("Smmvcpedcs")
		HELP(2,"JAFATURADO",STR0011,STR0012) //"Este pedido ja foi faturado e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado ou exclua o Documento de Saida referente a este pedido."
		lRet := .F.
	EndIf
	
	If lRet .And. SC5->C5_STATUS == "2"
		HELP(2,"PVENCERRADO",STR0013,STR0014) //"Este pedido foi encerrado menualmente e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado."
		lRet := .F.
	EndIf
	
	If lRet .And. nOperation == MODEL_OPERATION_DELETE .And. SC5->C5_STATUS == "6" 
		HELP(2,"PARCFATURADO",STR0161,STR0270) //"Pedido faturado parcialmente"###"A exclusão do pedido não será possível."
		lRet := .F.
	EndIf
	
	If lRet .And. SC5->C5_STATUS == "4" .And. (cPaisLoc != "BRA")
		HELP(2,"PVCLASSIF",STR0082,STR0083+cNomeDoc+STR0084) //"Este pedido ja foi classificado e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado ou exclua o(a) "+cNomeDoc+" referente a este pedido."
		lRet := .F.
	EndIf
	
	//Removida a validacao para permitir excluir e/ou alterar pedidos bloqueados.
	/*
	If lRet .And. SC5->C5_STATUS == "4" .And. cPaisLoc == "BRA"
        HELP(2,"PVCLASSIF",STR0150,STR0014)
		lRet := .F.
	EndIf */
			
	If lRet .And. !Empty(SC5->C5_DTEXP)
        HELP(2,"SINTEGRA",STR0101,STR0014) //"Este pedido ja foi exportado para Sintegra e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado."		
		lRet := .F.	
	EndIf 	

	If lRet .And. SC5->C5_STATUS == "6" .And. SuperGetMV("MV_ALTPVPA")== 1  //Incluído por Daniel Matos em 24/06/08
	    HELP(2,"PARCFATURADO",STR0142,STR0014) //"Este pedido ja foi parcialmente faturado e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado."
		lRet := .F.
	EndIf	
	
	If lRet .And. ((!Empty(SC5->C5_NUMOS) .And. OSPed(SC5->C5_NUMOS)) .Or. (nOperation == MODEL_OPERATION_DELETE  .And. !Empty(SC5->C5_NUMOS))) .And. !IsInCallStack("SMOS")
		HELP(2,"ORDEMSERVICO",STR0192,STR0193) //"Não é permitido alterar/excluir pedido que gerou O.S."###"Verifique se é possível excluir a O.S. gerada."
		lRet := .F.
	EndIf
	
	If nOperation == MODEL_OPERATION_DELETE 
	    lPdvOP:=FVerOP(SC5->C5_NUM)
	    
		If lRet .And. lPdvOP 
			If Aviso(STR0125, STR0126,{STR0127, STR0128},2)==2 //"Atenção"###"Existe uma Ordem de Produção vinculado a este Pedido de Venda. Caso seja excluído este Pedido a vínculo será desfeito. Confirma a exclusão do Pedido de Venda?"###"Sim"###"Nao"
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
	If nOperation == MODEL_OPERATION_INSERT .And. IsInCallStack("SM4M400") .And. SA1->(Eof())
		HELP(2,"GESTAO DE VENDA",STR0275,) // "Informe um cliente para o pedido de venda ou orçamento."
		lRet := .F.
	EndIf 
EndIf

bCodeF4	:=  SetKey( VK_F4 )
SetKey(VK_F4,{||A440Stok(NIL,"A410")})

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010Pre
Pré validação do Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010Pre(oModel)
Local aArea      := GetArea()
Local nOperation := oModel:GetOperation()
Local lRet       := .T.

If nOperation == MODEL_OPERATION_UPDATE
	lRet := !(oModel:GetValue("SC5MASTER","C5_STATUS") $ "2|3")	
EndIf

If lRet
	aNFBasRet := {}
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010LPre
Pré validação da linha do Grid
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010LPre( oModelGrid, nLine, cAction )
Local aArea      := GetArea() 
Local oModelSC6  := oModelGrid
Local nLin       := nLine
Local lRet       := .T.
Local lIgnoreRaV := (Type("pIgnoreVRa") = "L" .and. pIgnoreVRa)
Local nQtdFat	 := oModelSC6:GetValue("C6_QTDFAT") 

If !Empty(oModelSC6:GetValue("C6_CODPROD")) .And. (cAction == 'DELETE' .or. cAction == 'UNDELETE')
	lRet := IIF(lIgnoreRaV, .T., VldRatGrid())
	If nQtdFat > 0
		HELP(2, "EXCLUIR",STR0162, STR0269) // "Produto já faturado ou faturado         parcialmente." # "A exclusão do item não será possível."
		lRet:= .F.
	EndIf	
	If lRet
		If !MaFisFound("IT",nLin)
			MaFisAdd("","",0,0,0,CriaVar("SC6","C6_NFORI"),CriaVar("SC6","C6_SERIORI"),,0,0,0,0,0)
		EndIf
		MaFisDel(nLin, !oModelSC6:Isdeleted())
		Eval(bRefresh)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua o ajuste dos campos referentes ao PESO (C5_PESBRUT e C5_PESLIQ)   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CalcPeso(1, cAction)
	Endif
Else
	//Caso a ação não seja delete/undelete, então só deve-se validar os campos rateáveis
	//se a operação for SETVALUE, isto é, se um campo estiver sendo modificado
	lRet := IIF(cAction == "SETVALUE" .and. !lIgnoreRaV, VldRatGrid(), .T.)
EndIf

oModelSC6:GoLine(nLin)

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010LPos
Pós validação da linha do GRID
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010LPos( oModelGrid, nLine )
Local lRet       := .T.                                             
Local oModelSC6  := oModelGrid
Local oModel     := oModelSC6:GetModel("SC5MASTER")
Local nLin       := nLine
Local lVLotPed   := SuperGetMV("MV_VLOTPED") == "S"

Private oGetD

If FindFunction("maFisPost")
	maFisPost('SC6DETAIL', oModelGrid:GetLine())
EndIf

If lVLotPed
	oGetD         := GetDadosFirst():New()
	oGetD:aCols   := oModelSC6:aCols
	oGetD:aHeader := oModelSC6:aHeader	
	oGetD:nAT     := nLin
EndIf
	
If !oModelSC6:IsDeleted()
	If oModel:GetValue("SC5MASTER", "C5_TIPO") $ "1|2|4" .And. Empty(oModel:GetValue("SC6DETAIL", "C6_QUANT"))
		HELP(2,"QUANTITEM",STR0058,STR0059) //"Quantidade invalida."###"Varifique a quantidade do item."
		lRet := .F.
	EndIf
	
	If 	((oModel:GetValue("SC5MASTER", "C5_TIPO") $ "2" .or.;
		(oModel:GetValue("SC5MASTER", "C5_TIPO") $ "1|4" .and. (SF4TIPOD(oModel:GetValue("SC6DETAIL", "C6_TES"))=="D")))) .And.;
		Empty(oModel:GetValue("SC6DETAIL", "C6_NFORI")) .And. ;
		Empty(oModel:GetValue("SC6DETAIL", "C6_ORINFE"))
		//
		HELP(2,"NFORIOBRIG",STR0060,STR0061) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Devolucao de Vendas."
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida documentos de Origem - por Daniel Matos - 16/05/08
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		lRet := M4M010ItDev(oModel, oModelSC6)
	EndIf
	
	If lRet
		lRet := FValProAti(oModel:GetValue("SC6DETAIL", "C6_CODPROD"))
	EndIf     

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida controle de Lote - por Rafael Almedia - 03/02/09
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lRet .and. lVLotPed .And. Posicione("SF4",1,M->C6_TES,"F4_ESTOQUE") == "1" .And. cRotina == "Pdv"
		If !Empty(oModel:GetValue("SC6DETAIL", "C6_LOTE")) ;
			.And. SmUseLote(oModel:GetValue("SC6DETAIL", "C6_CODPROD")) $ "L/F"
			//
			lRet := SmVldDtLot("SC6",oGetD,"",oGetD:nAT)
		EndIf
	EndIf
	
   	If lRet
	 	lRet := ValidLinhaPC(	oModelSC6:aCols,;
	 							oModelSC6:aHeader,;
	 							nLin,;
	 							oModel:GetValue("SC5MASTER", "C5_TIPO"),;
	 							oModel:GetValue("SC5MASTER", "C5_PESSOA"))	
	EndIf  
	
	If lRet
		If 	(oModel:GetValue("SC5MASTER", "C5_TIPO") <> "4" .And. SF4->F4_PODER3 == "R") .Or.;
			(oModel:GetValue("SC5MASTER", "C5_TIPO") == "4" .And. (SF4->F4_PODER3 <> "R" .Or. SF4->F4_PODER3 == "D"))
			lRet:=.F.		
			HELP(2,"TESPODER3",STR0147,STR0148) //"A TES de Poder de Terceiros não confere com o Tipo de Movimento informado." ### "Verifique o cadastro da TES e/ou o Tipo do Movimento."		 
		EndIf
	EndIf	

   	If lRet
		lRet := ValTesIss("SF4")
	EndIf
	
	If lRet
		IF !(ChkSellers({oModel:GetValue("SC5MASTER", "C5_VEND1"), ;
							oModel:GetValue("SC5MASTER", "C5_VEND2"), ;
							oModel:GetValue("SC5MASTER", "C5_VEND3")}))
			SMHelp(2,"VENDINTV",STR0327,STR0328)
			lRet := .F.
		EndIf
	EndIf
	
EndIf	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010Pos
Pós validação do Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010Pos(oModel)
Local aArea      := GetArea()
Local aAreaSC5   := SC5->( GetArea() )
Local aAreaSC6   := SC6->( GetArea() )
Local aErro      := {}
Local aAuxDev    := {}
Local aColsl     := {}
Local aColsSDEl  := {}
Local cTes       := ""
Local nOperation := oModel:GetOperation()
Local oSC5       := oModel:GetModel("SC5MASTER")
Local oModelSC6  := oModel:GetModel("SC6DETAIL")
Local oFin       := oModel:GetModel("SC5FINANC")
Local oModelSEA  := oModel:GetModel("SEADETAIL")							
Local oModelTOT  := oModel:GetModel("SC5TOTAIS")
Local nX         := 0
Local nI         := 0
Local nLine      := 0
Local nCtd       := 0
Local nPos       := 0
Local nQtdDev    := 0
Local nTotParc   := 0
Local nBaseDup   := 0
Local nBaseConv  := 0
Local nComPrd    := 0 
Local lCondNat   := .T.
Local lTes1      := .F. 
Local lTes2      := .F.
Local lUseComPrd := .F.
Local lVlrZero   := .F.
Local lRet       := .T.
Local nPercFinal:= 0
Local nDescMax  := DescMax()
Local cItRat     := ""
Local cRatObr   := Upper(SuperGetMV("MV_RATOBR"))
Local lRatObr   := cRotina != "Orc" .And. Substr(cRatObr,AT("PEDVEN=",cRatObr)+7,1) == "1"
Local cCond      := oFin:GetValue("FIN_COND")
Local cForma     := oFin:GetValue("FIN_FORMA")
Local lDescPrd   := SuperGetMV("MV_DESCPRD",.F.,.F.)
Local nPrdDesc   := 0
Local nMaxDesc   := 0

Private Inclui  := (nOperation == MODEL_OPERATION_INSERT)
Private Altera  := (nOperation == MODEL_OPERATION_UPDATE)

If 	lRet .and. (nOperation == MODEL_OPERATION_DELETE) .And. !Empty(SC5->C5_NUMOS) .And. !IsInCallStack("SMOS")
	HELP(2,"ORDEMSERVICO",STR0265,STR0193) //"Não é permitido excluir pedido com O.S."###"Verifique se é possível excluir a O.S. gerada."
	lRet := .F.
EndIf

// se NAO for exclusao, deve validar as TES, condicao de pagamento
// valores das duplicatas
If 	lRet .and. !(nOperation == MODEL_OPERATION_DELETE)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consiste se a chave já existe.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SC5")
	SC5->(DbSetOrder(1))           
	
	If 	SC5->(SMSeek(xFilial("SC5")+oModel:GetValue("SC5MASTER", "C5_NUM"))) .And.;
		nOperation == MODEL_OPERATION_INSERT
		//
		HELP(2,"JAGRAVADO",STR0155,STR0156) //"Já existe registro com esta informação"###"Troque a chave principal deste registro."
		lRet := .F.
	Endif
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar se algum item TES gera Duplicata para ³
		//³Validar  Campos Condicao Pagto e Natureza       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nCtd := 1 to oModelSC6:GetQtdLine()
			If !oModelSC6:IsDeleted(nCtd)
				cTes := oModelSC6:GetValue("C6_TES", nCtd)
				If SF4->(SMSeek(xFilial("SF4")+cTes)) .And. SF4->F4_DUPLIC == "1"
					lCondNat := .T.
					Exit
				Else
			   		lCondNat := .F.
				Endif
		   EndIf
		Next nCtd
		
		For nCtd := 1 to oModelSC6:GetQtdLine()
			If !oModelSC6:IsDeleted(nCtd) .And. oModelSC6:GetValue("C6_ICMSRET", nCtd) < 0
				HELP(2,"ICMSRETNEG","Valor do ICMS retido negativo","Verifique os cadastros envolvidos no cálculo de retenção do ICMS solidário" )
				lRet := .F. 
				Exit
		   EndIf
		Next nCtd
	EndIf
		
	If lRet
		//Verifica se o percentual de desconto informado e permitido.
		For nCtd := 1 to oModelSC6:GetQtdLine()
			If !oModelSC6:IsDeleted(nCtd)
				nPrdDesc := oModelSC6:GetValue("C6_VALDESC", nCtd)*100 / oModelSC6:GetValue("C6_TOTAL", nCtd)
				If nPrdDesc >  nDescMax  .And. cRotina == "Orc"

					HELP(2,"DESCONTO",STR0218,STR0219+Alltrim(Transform( nDescMax, "@E 999,999.99" ))+Space(10)+STR0140)//"O valor de desconto informado é maior que o permitido no cadastro de usuários."
					lRet := .F.
					Exit
				EndIf
				nPercFinal:= 100 - (CalcDesc(oModelSC6:GetValue("C6_DESCALC", nCtd), oModelSC6:GetValue("C6_PRCUNI", nCtd)*100)) / oModelSC6:GetValue("C6_PRCUNI", nCtd) //Percentual dado de desconto no produto
				If nPercFinal > nDescMax  .And. cRotina == "Orc"
					HELP(2,"DESCONTO",STR0218,STR0219+Alltrim(Transform( nDescMax, "@E 999,999.99" ))+Space(10)+STR0140)//"O valor de desconto informado é maior que o permitido no cadastro de usuários."
					lRet := .F. 
					Exit
				EndIf
				//Parametro de desconto por item
				If lDescPrd
					nMaxDesc := POSICIONE("SB1", 1, oModelSC6:GetValue("C6_CODPROD", nCtd), "B1_LIMDESC")
					If nPrdDesc > nMaxDesc
						SMHelp(2,"LIMDESC", STR0330, STR0331 + AllTrim(oModelSC6:GetValue("C6_CODPROD", nCtd)) + " " + STR0332 + oModelSC6:GetValue("C6_ITEM", nCtd) + " " + STR0333 + AllTrim(STR((nMaxDesc / 100) * oModelSC6:GetValue("C6_TOTAL", nCtd))) + " (" + AllTrim(STR(nMaxDesc)) + "%)")
						lRet := .F.
						EXIT
					EndIf
				EndIf
			EndIf			
		Next nCtd		
	EndIf	 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso tenha informado um Vendedor,             ³
	//³ Usuário(a) deverá informa um percentual       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. SuperGetMV("MV_ALTCOMV")== "N" .And. SuperGetMV("MV_VENDCOM") == "1"
		If	(!Empty(oSC5:GetValue("C5_VEND1")) .And. oSC5:GetValue("C5_COMIS1") == 0) .Or.;
			(!Empty(oSC5:GetValue("C5_VEND2")) .And. oSC5:GetValue("C5_COMIS2") == 0) .Or.;
			(!Empty(oSC5:GetValue("C5_VEND3")) .And. oSC5:GetValue("C5_COMIS3") == 0)
			// 
			HELP(2,"COMISSAO", STR0151,	STR0152)//"Você selecionou um vendedor para este pedido de venda e não atribuiu o percentual da comissão." ### "Informe o percentual da comissão no cadastro do vendedor ou altere o parâmetro MV_ALCOMV" 
			lRet := .F.
		EndIf
	EndIf	       

	For nI := 1 to oModelSEA:GetQtdLine()
		If !oModelSEA:IsDeleted(nI)
			If Empty(oModelSEA:GetValue("EA_VALOR", nI)) .And. lCondNat //Se gera Dup. e há alguma com valor zerado				
				HELP(2,"VLRDUPL","Título com valor zerado","Verifique os valores dos títulos") 
				lRet     := .F.
				Exit
			EndIf
		EndIf
	Next nI
	
	If lRet .And. lCondNat   // se TES Gera Duplicata Campos Cond./Natureza sao Obrigatorio
		//Base de calculo das duplicatas geradas no financeiro
		nBaseDup := Round(MaFisRet(,"NF_BASEDUP"), 2)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a condicao de pagamento.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nBaseDup > 0 .And. Empty(cCond) .And. oModel:GetValue("SC5MASTER", "C5_TIPO") <> "2" 
			HELP(2,"CONDPAG",STR0078,STR0079)  //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Titulos a Receber."
			lRet := .F.
		EndIf              
		
		If lRet .And. !SmVldCond(cCond, oModel:GetValue("SC5TOTAIS", "TOT_PEDIDO"))
			lRet := .F.
		EndIf
		
		If lRet .And. Empty(oFin:GetValue("FIN_CODCAT")) .And. oModel:GetValue("SC5MASTER", "C5_TIPO") <> "2" 
			HELP(2,"NATUREZ",STR0085,STR0086)  //"Categoria obrigatória."###"Selecione uma categoria."
			lRet := .F.
		EndIf              

		If lRet
			oModelSEA := oModel:GetModel("SEADETAIL")							
			nLine     := oModelSEA:GetLine()
			nTotParc  := 0
	
			For nI := 1 to oModelSEA:GetQtdLine()
				oModelSEA:GoLine(nI)
				If !oModelSEA:IsDeleted()
					nTotParc += oModel:GetValue("SEADETAIL", "EA_VALOR")
				EndIf
			Next nI
	
			oModelSEA:GoLine(nLine)
			
			lVlrZero :=  (nTotParc == 0)
				
			// Converte o valor da base de duplicatas na moeda 1 para a moeda selecionada
			nBaseConv := xMoeda(nBaseDup,1,val(oFin:GetValue("FIN_MOEDA")), oModel:GetValue("SC5MASTER", "C5_EMISSAO"))
			                                    
			// se o valor da base das duplicatas for maior q zero e a convertida
			// nao for, nao encontrou o fator de conversao da moeda.
			If nBaseConv <= 0 .AND. nBaseDup > 0 
				HELP(2,"VLRDUPL",STR0097,STR0098) //"Não existe cotação para a moeda selecionada."## "Verifique se existe cotação para a moeda selecionada." 
				lRet := .F.		
			ElseIf ( nBaseConv > 0 .AND. lVlrZero ) .And. oModel:GetValue("SC5MASTER", "C5_TIPO") <> "2"  		
				If SuperGetMV("MV_TPRETPC") == 1
					HELP(2,"VLRDUPL",STR0096 ,STR0095 ) //"Não pode existir duplicata(s) sem valor."## "Verifique o(s) valor(es) da(s) duplicata(s)." 
				Else
					HELP(2,"VLRDUPL",STR0096 ,STR0229 ) //"Não pode existir duplicata(s) sem valor."## "Verifique o(s) valor(es) da(s) duplicata(s)."
				EndIf
				lRet := .F.			
			ElseIf (nBaseConv > 0 .AND. nTotParc <> nBaseConv ) .And. oModel:GetValue("SC5MASTER", "C5_TIPO") <> "2" 
				HELP(2,"VLRDUPL",STR0094 + transform(nTotParc-nBaseConv,"@E 99,999,999,999.99"),STR0095 ) // "A soma dos valores das duplicatas difere do total da nota em "##"Verifique o(s) valor(es) da(s) parcela(s)."
				lRet := .F.
			Endif
		EndIf
		
	EndIf
EndIf

If lRet
	lRet  := .F.
	nX    := 1

	While !lRet .And. nX <= oModelSC6:GetQtdLine()		//Verifica se existe algum item nao deletado no aCols
		oModelSC6:GoLine( nX )
		If !oModelSC6:IsDeleted()							//Se existir, permite a gravacao dos dados.
			lRet  := .T.
		EndIf
		nX++
	EndDo

	If !lRet
		HELP(2,"NOITENS",STR0087,STR0088)	 //"Nao e possivel gravar um pedido sem itens."###"Selecione pelo menos um produto para efetuar a venda."
	EndIf
	
	If lRet
		For nCtd := 1 to oModelSC6:GetQtdLine()
			oModelSC6:GoLine( nCtd )
			
			cChvNFDev := oModel:GetValue("SC6DETAIL", "C6_NFORI")
			If ! Empty(cChvNFDev) .And. !oModelSC6:IsDeleted()
				
				cChvNFDev += oModel:GetValue("SC6DETAIL", "C6_SERIORI")
				cChvNFDev += oModel:GetValue("SC5MASTER", "C5_PESSOA")
				cChvNFDev += "1"
				cChvNFDev += oModel:GetValue("SC6DETAIL"," C6_ITEMORI")
				nQtdDev   := oModel:GetValue("SC6DETAIL", "C6_QUANT")
				nPos := Ascan(aAuxDev,{|x| x[1]== cChvNFDev})
            	If nPos > 0
             		aAuxDev[nPos,2] += nQtdDev
	            Else
					AADD(aAuxDev,{ cChvNFDev, nQtdDev })
	    	    EndIf
		    EndIf
		    
		Next nCtd

		If  nOperation == MODEL_OPERATION_INSERT .Or.  nOperation == MODEL_OPERATION_UPDATE
			For nCtd := 1 TO Len(aAuxDev)		
	
				SD1->(dbSetOrder(1))
				
				If SD1->(SMSeek(xFilial("SD1")+aAuxDev[nCtd,1])) //cChvNFDev
				
					If SD1->(D1_QUANT-D1_QTDDEV) < aAuxDev[nCtd,2]
						Help(2,"ERRO",STR0089+SD1->D1_DOC+"/"+SD1->D1_SERIE+" - "+SD1->D1_ITEM,STR0090, "")
						lRet := .F.
						Exit
			   		EndIf
				EndIf
			
			Next nCtd	
		EndIf
	EndIf
Endif

If lRet .And. (inclui .Or. altera) .And. !Empty(cForma) .And. !Empty(nBaseDup)
	lRet := !Empty(SmGetForma(cForma, cCond, nBaseDup))
EndIf

If lRet .And. nOperation == MODEL_OPERATION_INSERT .Or.  nOperation == MODEL_OPERATION_UPDATE
	If  oModel:GetValue("SC5MASTER", "C5_STATUS") == "C" ;
		.And. !Empty(oModel:GetValue("SC5MASTER", "C5_MOTCANC"))
		//
		HELP(2,"",STR0281,STR0282)
		lRet := .F.
	EndIf
EndIf


If lRet
	lRet := FValPesAti("M->C5_PESSOA")
	
	If lRet .and. nOperation == MODEL_OPERATION_INSERT
		lRet := ExistChav("SC5",oModel:GetValue("SC5MASTER", "C5_NUM"))
	EndIf	
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a condicao de pagamento e tabela.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	lRet := SmVldTabPrc(oModel:GetValue("SC5MASTER", "C5_TABELA"), cCond)	
EndIf

If lRet .And. !(nOperation == MODEL_OPERATION_DELETE)
	If Len(aColsSDE) == 0 .And. lRatObr
		LoadRateio(oModelSC6, nOperation)
	EndIf
	If Len(aColsSDE) > 0 .Or. lRatObr
		aColsl    := aClone(oModelSC6:aCols)
		aColsSDEl := aClone(aColsSDE)
		//corrige os arrays eliminando as linhas correspondentes aos itens deletados
		CorrArrRat(@aColsl, @aColsSDEl)
		
		If  Len(aColsSDEl) < Len(aColsl) 
			For nX := 1 To Len(aColsl) 
				If aScan(aColsSDEl,{|x| x[1] == aColsl[nX][3]}) == 0
					cItRat += aColsl[nX][3] + ", "
				EndIf
			Next nX
			Help(2,"Rateio",STR0263,STR0264+SubStr(cItRat,1,Len(cItRat)-2))//Existem itens no Pedido de Venda que não possuem rateio##É necessário informar o rateio em todos os itens do Pedido de Venda.
			lRet := .F.
		EndIf
	EndIf
EndIf

If lRet .And. !Empty(oModel:GetValue("SC5DESCON", "DES_FRETE")) .And. Empty(M->C5_TPFRETE) 
	HELP(2,"",STR0281,STR0282) 
	lRet := .F.
EndIf

RestArea( aAreaSC6 )
RestArea( aAreaSC5 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010Canc
Cancel do Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010Canc(oModel)

MaFisEnd()
SetKey(VK_F4,{||})

Return .T.

//-------------------------------------------------------------------

SMCREATE EVENT M4M010Grv PARAMS (oModel)

Return M4M010Grv(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010Grv
Gravação do Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010Grv(oModel)
Local lIntEst    := .F.
Local aArea      := GetArea()
Local aAreaSC6   := SC6->( GetArea() )
Local nOperation := oModel:GetOperation()
Local lCancelamento := (nOperation == MODEL_OPERATION_UPDATE ;
						.And. oModel:GetValue("SC5MASTER", "C5_STATUS") == "C" ;
						.And. Posicione("SC5", 1, oModel:GetValue("SC5MASTER", "C5_NUM"), "C5_STATUS") != "C")
Local nI         := 0
Local nRecSC5	 := 0
Local cCliente   := ""
Local cCondicao  := ""
Local cStatus	 :=	""
Local lRet       := .T.
Local lInsertSEA := .F.
Local lLimiteMax := .F.
Local lItFatTot  := .F.
Local lItFatParc := .F.
Local nCtd        := 0
Local oModelSC5  := oModel:GetModel( "SC5MASTER" )
Local oModelSC6  := oModel:GetModel( "SC6DETAIL" )
Local oModelSEA  := oModel:GetModel( "SEADETAIL" )
Local oModelFIN  := oModel:GetModel( "SC5FINANC" )
Local aSaveLines := FWSaveRows()
Local lStat7SC5  := .F.
Local lPedParc   := .T.

Private nDescMax   := DescMax()
Private pIgnoreVRa := .T.

Begin transaction

If 	nOperation == MODEL_OPERATION_INSERT .Or.;
	nOperation == MODEL_OPERATION_UPDATE

	oModelSC5:LoadValue("C5_COND", oModelFIN:GetValue("FIN_COND"))
	oModelSC5:LoadValue("C5_FORMAPG", oModelFIN:GetValue("FIN_FORMA"))
	oModelSC5:LoadValue("C5_BANDCA", oModelFIN:GetValue("FIN_BANDCA"))
	oModelSC5:LoadValue("C5_OPERPG", oModelFIN:GetValue("FIN_OPERPG"))
	cCliente  := oModelSC5:GetValue("C5_PESSOA")
	cCondicao := oModelSC5:GetValue("C5_COND")

	If (cStatus := oModel:GetValue("SC5MASTER", "C5_STATUS")) == "1" ;
		.And. !IsInCallStack("SMPEDMVC")
		//
		If !IsInCallStack({ "SM4M010", "SM1M400", "SM4M400" })
			cRotina := "Pdv"
		ElseIf IsInCallStack("SM4M400")
			cRotina := "Orc"
		EndIf
	EndIf
	If cStatus == "1"
		cStatus := Iif(cRotina=="Pdv","1","7")
	EndIf

	If cRotina == "Pdv" .And. VerCredCli(cCliente) .And. !FVerAVista(cCondicao)//Somente para Pedidos de Venda - por Daniel Matos
		cStatus	:=	M4M010CSTP(cCliente,nOperation == MODEL_OPERATION_UPDATE, oModel)
	Endif     

	If cRotina=="Pdv"  .And. isInadi(cCliente,,.T.) // Análisa inadimplência independete da análise de crédito somente para PV.
	    cStatus := "9"
	EndIf

	lStat7SC5 := oModelSC5:GetValue("C5_STATUS") == "7"
	lPedParc := oModelSC5:GetValue("C5_STATUS") == "6"
	
	oModelSC5:LoadValue("C5_STATUS", cStatus)
	
	If !Empty(oModelSC5:GetValue("C5_NUMOS")) .And. lStat7SC5
		oModelSC5:LoadValue("C5_STATUS", "7")
	EndIf
	
	If oModelSC5:GetValue("C5_ORIGEM") <> "S"
		oModelSC5:LoadValue("C5_ORIGEM", Iif(cRotina=="Pdv","P","O")) 
	EndIf

	If oModelSC5:GetValue("C5_RECORR") == "1" .and. oModelSC5:GetValue("C5_QTDREC") > 0
		dbSelectArea("Z32")
		RecLock("Z32", .T.)
			Z32->Z32_ENV       := FwEnvServer()
			Z32->Z32_FILIAL    := cFilAnt
			Z32->Z32_ENTITY    := "ORDER"
			Z32->Z32_CHAVE     := oModelSC5:GetValue("C5_NUM")
			Z32->Z32_STATUS    := "1"
			Z32->Z32_EMISS     := GoMonth(oModelSC5:GetValue("C5_EMISSAO"), 1)
			Z32->Z32_NUMREC    := oModelSC5:GetValue("C5_QTDREC")	
			Z32->Z32_RESULT    := "Não processado"
		MsUnlock()
	Endif

	For nI := 1 To oModelSC6:GetQtdLine()
	
		oModelSC6:GoLine( nI )
		 
		DbSelectArea("SC6")
		DbSetOrder(1)
		oModelSC6:LoadValue("C6_RGCOMIS", M2AComiss(oModelSC5:GetValue("C5_VEND1"),oModelFIN:GetValue("FIN_COND"),;
													        oModelSC6:GetValue("C6_CODPROD")))
										
		If Empty(oModelSC6:GetValue("C6_CODCAT"))
			oModelSC6:LoadValue("C6_CODCAT", oModelFIN:GetValue("FIN_CODCAT"))
		EndIf
		
		If nOperation == MODEL_OPERATION_INSERT
			oModelSC6:LoadValue("C6_QTDFAT", 0)
			oModelSC6:LoadValue("C6_NUMOP", "")
		EndIf

		If 	nOperation == MODEL_OPERATION_UPDATE .and.;
			(!oModelSC6:IsInserted(nI) .Or.;
				oModelSC6:IsDeleted(nI) )
			If SMSeek(xFilial("SC6")+SC5->C5_NUM+oModelSC6:GetValue("C6_ITEM"))
				lIntEst := M4AvalPV(2,"SC6") .Or. lIntEst
			EndIf
		EndIf		
				
		If !oModelSC6:IsDeleted() .and. nOperation == MODEL_OPERATION_UPDATE .And. lPedParc
			If oModelSC6:GetValue("C6_QTDFAT") < oModelSC6:GetValue("C6_QUANT")  
				lItFatParc := .T.
			ElseIf oModelSC6:GetValue("C6_QTDFAT") == oModelSC6:GetValue("C6_QUANT")
				lItFatTot := .T.
			EndIF
		EndIf
	Next nI
	
	If lItFatParc
		oModelSC5:LoadValue("C5_STATUS", "6")
	ElseIf lItFatTot
		oModelSC5:LoadValue("C5_STATUS", "3")
	EndIf

	If !SmAutoMVC() //Se for auto mvc, a sea é tratada como um subitem preenchível normal.
		For nI := 1 To oModelSEA:GetQtdLine()
		
			oModelSEA:GoLine( nI )
			If (lInsertSEA := oModelSEA:IsInserted())			
				Exit
			EndIf
			
		Next nI


		// Exclui fisicamente os registro do SEA(Vencimentos) a cada alteração
		If 	nOperation == MODEL_OPERATION_UPDATE .and. lInsertSEA
			DbSelectArea("SEA")
			DbSetOrder(1)
			If SMSeek(xFilial("SEA") + oModelSC5:GetValue("C5_NUM"))
				While 	!SEA->( Eof() ) .and. ;
						xFilial("SEA") + oModelSC5:GetValue("C5_NUM") == SEA->( EA_FILIAL + EA_NUM )
					RecLock("SEA", .F.)
					DbDelete()
					MsUnlock()
					SEA->( DbSkip() )
				EndDo
			EndIf
		EndIf

		For nI := 1 To oModelSEA:GetQtdLine()

			oModelSEA:GoLine( nI )
			oModelSEA:LoadValue("EA_CODCAT", oModelFIN:GetValue("FIN_CODCAT"))
			oModelSEA:LoadValue("EA_MOEDA",  IIF(Empty(oModelFIN:GetValue("FIN_MOEDA")), "1", oModelFIN:GetValue("FIN_MOEDA")))
		Next nI
	EndIf

	//Definir filial de origem na inserção de novos pedidos, mesmo quando for cópia.
	If 	nOperation == MODEL_OPERATION_INSERT
		oModelSC5:LoadValue("C5_FILORIG", cFilAnt)
	EndIf
EndIf

If nOperation == MODEL_OPERATION_INSERT .And. !IsInCallStack("SMOS")
	If __lSX8
		ConfirmSx8()
	Else
		RollBackSx8()
	EndIf
EndIf

If 	(nOperation == MODEL_OPERATION_DELETE) .Or. lCancelamento
	//
	DbSelectArea("SC6")
	DbSetOrder(1)

	For nI := 1 to oModelSC6:GetQtdLine()
		oModelSC6:GoLine( nI )
		If SMSeek(xFilial("SC6")+SC5->C5_NUM + oModelSC6:GetValue("C6_ITEM"))
			lIntEst := M4AvalPV(2,"SC6") .Or. lIntEst
		EndIf
	Next nI	
	
	//Desvincula as OPs relacionadas.
	M4DelOP(oModel:GetValue("SC5MASTER","C5_NUM"))
EndIf

lRet := FWFormCommit( oModel ) // Salva o Model

// Salva os campos referente ao fiscal
If 	nOperation == MODEL_OPERATION_INSERT .or.;
 	nOperation == MODEL_OPERATION_UPDATE
	nRecSC5 := SC5->( Recno())
	
	//Verifica se o percentual de desconto informado e permitido.
	For nCtd := 1 to oModelSC6:GetQtdLine()
		If !oModelSC6:IsDeleted(nCtd)
			nPercFinal := oModelSC6:GetValue("C6_VALDESC", nCtd)*100 / oModelSC6:GetValue("C6_TOTAL", nCtd)
			If nPercFinal > nDescMax
				lLimiteMax := .T.
				cStatus     := "A"
				Exit
			EndIf
			nPercFinal := 100 - (CalcDesc(oModelSC6:GetValue("C6_DESCALC", nCtd), oModelSC6:GetValue("C6_PRCUNI", nCtd)*100)) / oModelSC6:GetValue("C6_PRCUNI", nCtd) //Percentual dado de desconto no produto
			If nPercFinal > nDescMax
				lLimiteMax := .T.
				cStatus     := "A"
				Exit
			EndIf			
		EndIf		
	Next nCtd

	If 	lLimiteMax
		DbSelectArea("SC5")
		DbSetOrder(1)
		Reclock("SC5",.F.)
		SC5->C5_STATUS := cStatus
		MsUnlock()
		MSGINFO(STR0217) //"O valor de desconto informado é maior que o permitido no cadastro de usuários. O Pedido de Venda/Orçamento será incluído bloqueado."
	EndIf

	RecLock("SC5",.F.)
	MaFisWrite(2,"SC5",Nil)
	MsUnlock()
	
	DbSelectArea("SC6")
	DbSetOrder(1)
	
	For nI := 1 to oModelSC6:GetQtdLine()
		oModelSC6:GoLine( nI )
		If SMSeek(xFilial("SC6") + SC5->C5_NUM + oModelSC6:GetValue("C6_ITEM"))
			RecLock("SC6", .F.)
			MaFisWrite(2,"SC6",nI)
			MsUnlock()											
			
			lIntEst := M4AvalPV(1,"SC6") .Or. lIntEst
		EndIf
	Next nI	
EndIf

MaFisEnd()

//Grava o Rateio por Centro de Custo
M4M010GrRa(nOperation == MODEL_OPERATION_UPDATE, nOperation == MODEL_OPERATION_DELETE) 

End Transaction

If lIntEst
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

FWRestRows( aSaveLines )
RestArea( aAreaSC6 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010Act
Função para ativar o model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010Act(oModel, oDlg) 
Local cTipo      := ""
Local nOperation := oModel:GetOperation()
Local aRelImp	 := MaFisRelImp("MT100",{"SC5","SC6"})
Local nX         := 0
Local nY         := 0
Local oModelSC6  := oModel:GetModel("SC6DETAIL")
Local cChaveSDE := ""
//Local lRet       := .F.

SA1->(DbClearFilter())

Pergunte("M4M010",.F.)
nTipFil:=Mv_Par02


If nOperation == MODEL_OPERATION_INSERT
	oModel:SetValue("SC5MASTER","C5_NUMOS","")
	oModel:SetValue("SC5MASTER","C5_ROTENTR","")
EndIf                                          

If nOperation == MODEL_OPERATION_INSERT
	If IsInCallStack("SM4M010PED") //Forçar pedido
		cRotina := "Pdv"
	ElseIf IsInCallStack({"SM4M400", "SM4M010ORC"}) .Or. nTipFil == 1
		cRotina := "Orc"
	ElseIf nTipFil == 2
		cRotina := "Pdv"
	EndIf
ElseIf nOperation == MODEL_OPERATION_VIEW .Or. nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE
	If oModel:GetValue( "SC5MASTER","C5_STATUS") $ "7/8"
		cRotina := "Orc"		
	Else		
		cRotina := "Pdv"
	EndIf
EndIf
	
If MaFisFound("NF")
	MaFisEnd()
EndIf

If !IsInCallStack("SM4M400") .And. (nOperation <> MODEL_OPERATION_INSERT .Or. !Empty(oModel:GetValue("SC5MASTER","C5_PESSOA")))

	If Type("aHeadSDE") <> "A"
		aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
	EndIf
	
	Do Case
		Case SC5->C5_TIPO == "1"
			cTipo := "N"
		Case SC5->C5_TIPO == "2"
			cTipo := "D"
		Case SC5->C5_TIPO == "3"
			cTipo := "C"
		Case SC5->C5_TIPO == "4"
			cTipo := "B"			
		Case SC5->C5_TIPO == "6"
			cTipo := "I"
		Case SC5->C5_TIPO == "7"
			cTipo := "P"
	EndCase
	
	If !MaFisFound("NF")
		MaFisIni(SC5->C5_PESSOA,If(SC5->C5_TIPO$"2|4","F","C"),cTipo,SC5->C5_TIPOCLI,aRelImp,,.T.)
		If !Empty(SC5->C5_UFDEST)
			MafisAlt("NF_UFDEST", SC5->C5_UFDEST)
		Endif
	EndIf
	
	aColsSDE := {}
	DbSelectArea("SDE")
	SDE->(DbSetOrder(3))
	DbSelectArea("SC6")
	DbSetOrder(1)
	If SMSeek(xFilial("SC6")+SC5->C5_NUM)
		While !SC6->( Eof() ) .and. xFilial("SC6")+SC5->C5_NUM == SC6->( C6_FILIAL+C6_NUM)
			nx++
			MaFisIniLoad(nx)
			For ny := 1 To Len(aRelImp)
				If aRelImp[ny][1]=="SC6"
					MaFisLoad(aRelImp[ny][3],SC6->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
				EndIf
			Next ny
			MaFisEndLoad(nx,2)

			cChaveSDE := xFilial("SDE")+SC6->C6_NUM+Space(3)+Space(Len(SDE->DE_SERIE))+SC5->C5_PESSOA+"1"+DToS(SC5->C5_EMISSAO)+SC6->C6_ITEM+"SM4M010   "+Iif(Len(Alltrim(xFilial("SC5"))) == 4, cFilAnt, "")
			If SDE->(SMSeek(cChaveSDE))
				Aadd(aColsSDE,{SC6->C6_ITEM,CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,3)})
			EndIf

			SC6->( DbSkip() )
		EndDo
	EndIf
	
ElseIf IsInCallStack("SM4M400")
	If Type("aHeadSDE") <> "A"
		aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
	EndIf
	cTipo := oModel:GetValue("SC5MASTER","C5_TIPO")
	Do Case
		Case cTipo == "1"
			cTipo := "N"
		Case cTipo == "2"
			cTipo := "D"
		Case cTipo == "3"
			cTipo := "C"
		Case cTipo == "4"
			cTipo := "B"			
		Case cTipo == "6"
			cTipo := "I"
		Case cTipo == "7"
			cTipo := "P"
	EndCase
	
	If nOperation == MODEL_OPERATION_INSERT .And. Empty(oModel:GetValue("SC5MASTER","C5_PESSOA"))
		If !oModel:SetValue("SC5MASTER","C5_PESSOA", cM4M400Pes)
			aErro := oModel:GetErrorMessage()
			Help(2,aErro[5],aErro[6], "")
		EndIf
	Else
		If !MaFisFound("NF")
			MaFisIni(SC5->C5_PESSOA,If(SC5->C5_TIPO$"2|4","F","C"),cTipo,SC5->C5_TIPOCLI,aRelImp,,.T.)
			If !Empty(SC5->C5_UFDEST)
				MafisAlt("NF_UFDEST", SC5->C5_UFDEST)
			Endif
		EndIf
			
		aColsSDE := {}
		DbSelectArea("SDE")
		SDE->(DbSetOrder(3))
		DbSelectArea("SC6")
		DbSetOrder(1)
		If SMSeek(xFilial("SC6")+SC5->C5_NUM)
			While !SC6->( Eof() ) .and. xFilial("SC6")+SC5->C5_NUM == SC6->( C6_FILIAL+C6_NUM)
				nx++
				MaFisIniLoad(nx)
				For ny := 1 To Len(aRelImp)
					If aRelImp[ny][1]=="SC6"
						MaFisLoad(aRelImp[ny][3],SC6->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
					EndIf
				Next ny
				MaFisEndLoad(nx,2)
		
				cChaveSDE := xFilial("SDE")+SC6->C6_NUM+Space(3)+Space(Len(SDE->DE_SERIE))+SC5->C5_PESSOA+"1"+DToS(SC5->C5_EMISSAO)+SC6->C6_ITEM+"SM4M010   "+Iif(Len(Alltrim(xFilial("SC5"))) == 4, cFilAnt, "")
				If SDE->(SMSeek(cChaveSDE))
					Aadd(aColsSDE,{SC6->C6_ITEM,CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,3)})
				EndIf
		
				SC6->( DbSkip() )
			EndDo
		EndIf	
	EndIf


EndIf

//---------------------------------------------------------------------------------------------
//Para operação de cópia ou alteração, verifica se há alguma parcela com valor zerado, 
//deletando ela antes de prosseguir na rotina.
//---------------------------------------------------------------------------------------------
If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
	DelSEAZer(oModel)
EndIf 

//---------------------------------------------------------------------------------------------
//Alteração de status do orçamento cancelado deixada por ser permitida na V10.
//Somente faz sentido a alteração de status se for um update, caso contrário o setValue
//não é permitido.    
//---------------------------------------------------------------------------------------------
If nOperation == MODEL_OPERATION_UPDATE .And. oModel:GetValue("SC5MASTER","C5_STATUS") == "8"
	oModel:SetValue("SC5MASTER","C5_STATUS", "7")
EndIf

If 	nOperation == MODEL_OPERATION_INSERT
	oModel:LoadValue("SC5MASTER","C5_EMISSAO", dDataBase())
	oModel:SetValue("SC5MASTER","C5_NUMNF", "")
	oModel:SetValue("SC5MASTER","C5_SERNF", "")
	oModel:SetValue("SC5MASTER","C5_STATUS", "1")
	oModel:SetValue("SC5MASTER","C5_CSHOPID", "")
EndIf

If nOperation == 3
	Private N
	For nX := 1 To Len(oModelSC6:aCols)
		oModelSC6:GoLine(nX)
		N := nX
		If !Empty(oModelSC6:GetValue("C6_CODPROD"))
			oModelSC6:SetValue("C6_QTDFAT", 0)
			If !Empty(oModelSC6:GetValue("C6_CODPROD")) .And. SmUseLote(oModelSC6:GetValue("C6_CODPROD")) $ "L/F"
				oModelSC6:SetValue("C6_LOTE", "")
				oModelSC6:SetValue("C6_DTVALID", STOD(""))
				oModelSC6:SetValue("C6_DTFABRI", STOD(""))
				If SuperGetMV("MV_INFOLOT") == 1 //Se o lote é obtido automaticamente
					oModelSC6:SetValue("C6_LOCAL", SMTrigLote("SC6","LOCAL"))
					oModelSC6:SetValue("C6_LOTE", SMTrigLote("SC6","LOTE"))
				EndIf
			EndIf
		EndIf
	Next
	oModelSC6:GoLine(1)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} DelSEAZer
Verifica o grid de títulos a Receber e exclui as linhas com valor zerado
Também atribui a moeda "1" se o campo de moeda estiver vazio
@author Felipe Leno
@since 20/09/2012
/*/
//-------------------------------------------------------------------
Static Function DelSEAZer(oModel) 
Local aSaveLines  	:= FWSaveRows()
Local oModelSEA		:= oModel:GetModel("SEADETAIL")
Local nI				:= 0
Local lMoeda			:= .F. //Necessita ajustar moeda?

//Permite a exclusão de linhas
oModelSEA:SetNoDeleteLine(.F.)

For nI:= 1 To oModelSEA:GetQtdLine()
	oModelSEA:GoLine(nI)
	//Caso a linha tenha valor zerado, exclui ela no Model.
	If( !oModelSEA:IsDeleted())
		If(Empty(oModelSEA:GetValue("EA_VALOR")))
			oModelSEA:DeleteLine()
		//Se a moeda estiver zerada, atribui moeda "1"
		ElseIf(Empty(oModelSEA:GetValue("EA_MOEDA")))
			lMoeda := .T.
		EndIf
	EndIf
Next
//Seta moeda 1.
If lMoeda
	oModel:SetValue("SC5FINANC","FIN_MOEDA","1")
EndIf

//Bloqueia novamente a exclusão de linhas
oModelSEA:SetNoDeleteLine(.T.)
FWRestRows( aSaveLines )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF
ViewDEF do Pedido de Venda
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel     := ModelDef( "SM4M010" )
// Cria a estrutura a ser usada na View
Local oStruSC5   := FWFormStruct( 2, "SC5" )  
Local oStruSC6   := FWFormStruct( 2, "SC6" )
Local oStruSEA   := FWFormStruct( 2, "SEA" )
Local oStruTot   := DefStrVieT()
Local oStruDes   := DefStrVieD()
Local oStruFin   := DefStrVieF()
Local aCpoGestC5 := GtCpGestao("SC5")
Local aCpoGestC6 := GtCpGestao("SC6")
Local aCpoGestEA := GtCpGestao("SEA")
Local i
Local aStrSC5
Local aStrSC6
Local aStrSEA
Local aCamposOrd := {} //Campos a mudar a ordem
Local oView  
Local cQuadCub   := SuperGetMV("MV_QUADCUB")
Local nX         := 0 
Local nMoedaPv   := SuperGetMV("MV_MOEDAPV")

If oLblDime == nil
	oLblDime   := SmDiBim2HM(Split(SuperGetMV("MV_DIMLBL"), ";",, {|cItem| Split(cItem, "=") }))
	SmRestBuff("M4M010_OLBLDIME", oLblDime)
EndIf

//Não permite alterar a moeda caso a moeda do pedido de venda seja diferente da moeda real
If nMoedaPv != 1
	oStruFin:SetProperty( "FIN_MOEDA" , MVC_VIEW_CANCHANGE,.F.)
EndIf

// Campos do folder Totais
oStruTot:AddGroup( "Grupo01", ".", "Mercadoria", 1 )
oStruTot:AddGroup( "Grupo02", ".", "Pedido", 1 )

oStruTot:SetProperty( "*"         , MVC_VIEW_GROUP_NUMBER, "Grupo02" ) 
oStruTot:SetProperty( "TOT_VALMER", MVC_VIEW_GROUP_NUMBER, "Grupo01" )
oStruTot:SetProperty( "TOT_FRETE" , MVC_VIEW_GROUP_NUMBER, "Grupo01" )
oStruTot:SetProperty( "TOT_SEGURO" , MVC_VIEW_GROUP_NUMBER, "Grupo01" )

// Campos do folder desconto/frete/despesa
oStruDes:AddGroup( "Grupo01", ".", STR0026+"/"+STR0027, 1 ) //"Frete/Despesa"
oStruDes:AddGroup( "Grupo02", ".", STR0025, 1 ) //"Desconto"

oStruDes:SetProperty( "*"         , MVC_VIEW_GROUP_NUMBER, "Grupo02" ) 
oStruDes:SetProperty( "DES_VALDES", MVC_VIEW_GROUP_NUMBER, "Grupo01" )

//Campo comissao do produto
oStruSC6:SetProperty( "C6_COMISS" , MVC_VIEW_CANCHANGE   , SuperGetMV("MV_PVALTCO",.F.,"N") == "S" )
oStruSC6:SetProperty( "C6_RGCOMIS", MVC_VIEW_CANCHANGE   , .F. )
oStruSC6:SetProperty( "C6_LOTE"   , MVC_VIEW_CANCHANGE   , .F. )
oStruSC6:SetProperty( "C6_DTFABRI", MVC_VIEW_CANCHANGE   , .F. )
oStruSC6:SetProperty( "C6_DTVALID", MVC_VIEW_CANCHANGE   , .F. )
oStruSC6:SetProperty( "C6_DESCALC", MVC_VIEW_CANCHANGE   , SuperGetMV("MV_DESCALC",.F.,"N") == "S" )

//Grid do Pedido de venda
oStruSC6:SetProperty( "C6_PRCUNI" , MVC_VIEW_CANCHANGE   , SuperGetMV("MV_PVALTPR",.F.,"N") == "S" )

//Comissão vendedor
oStruSC5:SetProperty( "C5_COMIS1" , MVC_VIEW_CANCHANGE   , SuperGetMV("MV_ALTCOMV",.F.,"N") == "S" )
oStruSC5:SetProperty( "C5_COMIS2" , MVC_VIEW_CANCHANGE   , SuperGetMV("MV_ALTCOMV",.F.,"N") == "S" )
oStruSC5:SetProperty( "C5_COMIS3" , MVC_VIEW_CANCHANGE   , SuperGetMV("MV_ALTCOMV",.F.,"N") == "S" )

If SuperGetMV("MV_PRCBRUT") == "S"
	SmSetGrdOrd(oStruSC6, "C6_QUANT", { "C6_PRCBRUT" })
EndIf

If SuperGetMV("MV_QATUPV") == "S"
	SmSetGrdOrd(oStruSC6, "C6_SEGUM", { "C6_QATU2" })
EndIf

If SuperGetMV("MV_QATUPV") == "S"
	SmSetGrdOrd(oStruSC6, "C6_PROFUND", { "C6_QATU" })
EndIf

aStrSC5 := oStruSC5:GetFields()
For i := 1 To Len(aCpoGestC5)
	oStruSC5:SetProperty( aCpoGestC5[i][1], MVC_VIEW_CANCHANGE   , aCpoGestC5[i][2])
Next

aStrSC6 := oStruSC6:GetFields()
For i := 1 To Len(aCpoGestC6)
	oStruSC6:SetProperty( aCpoGestC6[i][1], MVC_VIEW_CANCHANGE   , aCpoGestC6[i][2])
Next

aStrSEA := oStruSEA:GetFields()
For i := 1 To Len(aCpoGestEA)
	oStruSEA:SetProperty( aCpoGestEA[i][1], MVC_VIEW_CANCHANGE   , aCpoGestEA[i][2])
Next

If cQuadCub == "M2" .Or. cQuadCub == "M3"
	aAdd(aCamposOrd, {"C6_ALTURA", oLblDime[#"ALTURA"] })
	aAdd(aCamposOrd, {"C6_COMPRIM", oLblDime[#"COMPRIMENTO"] })
	If cQuadCub =="M3"
		aAdd(aCamposOrd, {"C6_PROFUND", oLblDime[#"PROFUNDIDADE"] })
	Endif

	SmSetGrdOrd(oStruSC6, "C6_QUANT", aCamposOrd, .T.)
EndIf

If SuperGetMV("MV_TABITEM")
	SmSetGrdOrd(oStruSC6, "C6_PRCUNI", { "C6_TABELA" }, .T.)
EndIf
//oStruSEA:SetProperty( "*"         , MVC_VIEW_CANCHANGE, "EA_MOEDA" ) 

// Altero propriedades dos campos da estrutura, no caso colocando cada campo no seu grupo
//
// SetProperty( <Campo>, <Propriedade>, <Valor> )
//
// Propriedades existentes para View (lembre-se de incluir o FWMVCDEF.CH):
//			MVC_VIEW_IDFIELD
//			MVC_VIEW_ORDEM
//			MVC_VIEW_TITULO
//			MVC_VIEW_DESCR
//			MVC_VIEW_HELP
//			MVC_VIEW_PICT
//			MVC_VIEW_PVAR
//			MVC_VIEW_LOOKUP
//			MVC_VIEW_CANCHANGE
//			MVC_VIEW_FOLDER_NUMBER
//			MVC_VIEW_GROUP_NUMBER
//			MVC_VIEW_COMBOBOX
//			MVC_VIEW_MAXTAMCMB
//			MVC_VIEW_INIBROW
//			MVC_VIEW_VIRTUAL
//			MVC_VIEW_PICTVAR	    
//

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SC5", oStruSC5, "SC5MASTER" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SC5_TOT", oStruTot, "SC5TOTAIS" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SC5_DES", oStruDes, "SC5DESCON" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SC5_FIN", oStruFin, "SC5FINANC" )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_SC6", oStruSC6, "SC6DETAIL" )
oView:AddIncrementField("VIEW_SC6","C6_ITEM")

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_SEA", oStruSEA, "SEADETAIL" )

// Objeto do folder IMPOSTO
oView:AddOtherObject("IMPOSTOS", 	{|oOwner| Impostos(oOwner)	})

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( "SUPERIOR", 	30 ) // Box dos Cabeçalho do pedido de venda
oView:CreateHorizontalBox( "MEIO", 		37 ) // Box dos Itens do pedido e venda
oView:CreateHorizontalBox( "BAIXO", 	33 ) // Box dos folders do rodapé

// Folders do rodapé da tela do pedido de venda.
oView:CreateFolder("MYFOLDER","BAIXO")
oView:addSheet("MYFOLDER", STR0015, STR0015) // Folder Totais
oView:addSheet("MYFOLDER", STR0016, STR0016) // Folder Desconto/Frete/Despesas
oView:addSheet("MYFOLDER", STR0017, STR0017) // Folder Impostos
oView:addSheet("MYFOLDER", STR0018, STR0018) // Folder Titulos a Receber

// Criação dos box horizontais
oView:CreateHorizontalBox( "TOTAIS_PEDIDO"  , 100 , , , "MYFOLDER" , STR0015 ) // Box do folder totais do pedido
oView:CreateHorizontalBox( "DESCONTO"   	, 100 , , , "MYFOLDER" , STR0016 ) // Box do folder Desconto/Frete/Despesa
oView:CreateHorizontalBox( "IMPOSTOS"   	, 100 , , , "MYFOLDER" , STR0017 ) // Box do folder Impostos

// Criação dos box verticais
oView:CreateVerticalBox( "TITULOS_COND"  , 35 , , , "MYFOLDER" , STR0018 )  // Box para Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:CreateVerticalBox( "TITULOS_VENC"  , 65 , , , "MYFOLDER" , STR0018 )  // Grid de vencimentos

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( "VIEW_SC5"	    , "SUPERIOR" )  // Cabeçalho do pedido de venda
oView:SetOwnerView( "VIEW_SC6"	    , "MEIO" )      // Itens do pedido de venda
// Folders do rodapé da tela
oView:SetOwnerView(	"VIEW_SC5_TOT"	, "TOTAIS_PEDIDO" ) // Folder Totais
oView:SetOwnerView(	"VIEW_SC5_DES"	, "DESCONTO" )      // Folder Desconto/Frete/Despesa
oView:SetOwnerView(	"IMPOSTOS"	    , "IMPOSTOS" )      // Folder Impostos
// Folder Titulos a receber
oView:SetOwnerView(	"VIEW_SC5_FIN"	, "TITULOS_COND" )  // Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:SetOwnerView(	"VIEW_SEA"      , "TITULOS_VENC" )  // Grid de vencimentos

// Valida a ativação da view
oView:SetViewCanActivate({|oModel|M4M010VCAc(oModel,oView)})

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

/*/{Protheus.doc} GtCpGestao
Seleciona os campos que não poderao ser editados
@author Bruno Akyo Kubagawa
@since 16/11/2010
@version 1.0
/*/
Static Function GtCpGestao(cAlias)
Local aRet       := {}
Local oUser      := SmUserUtil()
Local lWhen0     := oUser:lAdmin .Or. !oUser:IsSellerUsr()
Local lWhen      := lWhen0

If IsInCallStack("SM4M400") 
	lWhen := .F.
EndIf

If cAlias == "SC5"
	aAdd(aRet,{"C5_TIPO", lWhen})
	aAdd(aRet,{"C5_PESSOA", lWhen})
	aAdd(aRet,{"C5_EMISSAO", lWhen})
	aAdd(aRet,{"C5_REVENC", lWhen0})
	aAdd(aRet,{"C5_VEND1", lWhen0})
	aAdd(aRet,{"C5_COMIS1", SuperGetMV("MV_ALTCOMV",.F.,"N") == "S"})
	aAdd(aRet,{"C5_TABELA", lWhen0})
	aAdd(aRet,{"C5_LANPAD", lWhen0})
	aAdd(aRet,{"C5_PEMISS1", lWhen0})
	aAdd(aRet,{"C5_PBAIXA1", lWhen0})
	aAdd(aRet,{"C5_VEND2", lWhen0})
	aAdd(aRet,{"C5_COMIS2", SuperGetMV("MV_ALTCOMV",.F.,"N") == "S"})
	aAdd(aRet,{"C5_PEMISS2", lWhen0})
	aAdd(aRet,{"C5_PBAIXA2", lWhen0})
	aAdd(aRet,{"C5_VEND3", lWhen0})
	aAdd(aRet,{"C5_COMIS3", SuperGetMV("MV_ALTCOMV",.F.,"N") == "S"})
	aAdd(aRet,{"C5_PEMISS3", lWhen0})
	aAdd(aRet,{"C5_PBAIXA3", lWhen0})
	aAdd(aRet,{"C5_DTSAIDA", lWhen0})
	aAdd(aRet,{"C5_HRSAIDA", lWhen0})
ElseIf cAlias == "SEA"
	aAdd(aRet,{"EA_VENCTO", lWhen0})
	aAdd(aRet,{"EA_VALOR", lWhen0})
ElseIf cAlias == "SC6"
	aAdd(aRet,{"C6_DESCONT", IIf(DescMax()==0, lWhen0, .T.)})
	aAdd(aRet,{"C6_VALDESC", lWhen0})
	//aAdd(aRet,{"C6_FRETE",lWhen})
	//aAdd(aRet,{"C6_DESPESA",lWhen})
	aAdd(aRet,{"C6_VALIPI", lWhen0})
	aAdd(aRet,{"C6_VALICM", lWhen0})
	//aAdd(aRet,{"C6_CONTSOC",lWhen})
	//aAdd(aRet,{"C6_PERFUN",lWhen})
	aAdd(aRet,{"C6_IPI", lWhen0})
	aAdd(aRet,{"C6_PICM", lWhen0})
	aAdd(aRet,{"C6_BASEIPI", lWhen0})
	aAdd(aRet,{"C6_BASEICM", lWhen0})
	//aAdd(aRet,{"C6_ICMSRET",lWhen})
	//aAdd(aRet,{"C6_BRICMS",lWhen})
	aAdd(aRet,{"C6_BASEISS", lWhen0})
	aAdd(aRet,{"C6_ALIQISS", lWhen0})
	aAdd(aRet,{"C6_VALISS", lWhen0})
	aAdd(aRet,{"C6_BASEINS",lWhen0})
	//aAdd(aRet,{"C6_ALIQINS",lWhen})
	aAdd(aRet,{"C6_VALINS", lWhen0})
	aAdd(aRet,{"C6_VALCMP", lWhen0})
	aAdd(aRet,{"C6_BASEIRR", lWhen0})
	aAdd(aRet,{"C6_ALIQIRR", lWhen0})
	aAdd(aRet,{"C6_VALIRRF", lWhen0})
	aAdd(aRet,{"C6_VALCSLL", lWhen0})
	aAdd(aRet,{"C6_BASECSL", lWhen0})
	//aAdd(aRet,{"C6_ALIQCSL",lWhen})
	aAdd(aRet,{"C6_COMISS", lWhen0})
	aAdd(aRet,{"C6_RGCOMIS", lWhen0})
	aAdd(aRet,{"C6_DESCALC", lWhen0})
	aAdd(aRet,{"C6_ICMSDIF", lWhen0})
EndIf
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010VCAc
Valida a ativação da view
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010VCAc(oModel,oView)
Local lRet := .T.
Local nOperation := oModel:GetOperation()
Local oWnd		 := GetMainWnd()
Local oGroup, oRadio
Local nRadio     := 1
Local nClose     := 0
Local lOk        := .T.
Local oDlg
Pergunte("M4M010",.F.)
If (nOperation == MODEL_OPERATION_VIEW .Or. nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE) .And. SC5->C5_STATUS $ "7/8"
    cRotina:="Orc" 
Else
    cRotina:="Pdv"
EndIf   

If nOperation == MODEL_OPERATION_INSERT
	If IsInCallStack("SM4M010PED")
		cRotina := "Pdv"
	ElseIf IsInCallStack("SM4M010ORC") .Or. MV_PAR02 == 1
		cRotina := "Orc"
	EndIf
EndIf

If !IsInCallStack("SM4M400")
	If lRet .and. nOperation == MODEL_OPERATION_INSERT
		If nTipFil == 3
			DEFINE MSDIALOG oDlg FROM 0,0 TO 120,302 PIXEL //TITLE "Faturamento"
			
			@ 003, 003 GROUP oGroup TO 40, 150 PROMPT STR0141 OF oDlg PIXEL
			@ 012, 015 RADIO oRadio VAR nRadio ITEMS STR0008,STR0136 OF oGroup SIZE 060, 010 PIXEL
			
			DEFINE SBUTTON FROM 45,090 TYPE 2 ACTION ( oDlg:End(), lContinua:=.F., lRet := .F., nClose:=1) ENABLE OF oDlg
			DEFINE SBUTTON FROM 45,120 TYPE 1 ACTION ( oDlg:End(), nClose:=1, Iif(nRadio==1,cRotina:="Pdv",cRotina:="Orc")) ENABLE OF oDlg
			
			ACTIVATE MSDIALOG oDlg CENTER
		EndIf
	EndIf
Else
	If nOperation == MODEL_OPERATION_INSERT
		cRotina:="Orc"
	EndIf 
EndIf	
oView:aUserButtons := {} // Limpo os botões

If !IsInCallStack("ConPessoa")
	cRotOld := cRotina
EndIf
// Criação dos botões específicos da rotina.
If !IsInCallStack({ "SM4M010", "SM1M400", "SM4M400" }) .or. cRotina == 'Pdv' // Pedido de Venda
	If cPaisLoc == "BRA"
		oView:AddUserButton(STR0093, "RECALC",	{ |oView| M4M010Orig(oView)},,, {MODEL_OPERATION_INSERT} )//"Selecionar Documento Origem...( Devolucao/Complemento de Preco )" ## "Doc. Ori."
	EndIf
	oView:AddUserButton(STR0166, "RECALC_MDI",	{ |oView| M4010Grade(oView) },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Inclui produto com grade
	oView:AddUserButton(STR0171, "RECALC_MDI",	{ |oView| M4M010Lot(oView) },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//Lote
	oView:AddUserButton(STR0132, "CARGA",		{ |oView| If(M4M010RaOk(oView), M4M010Rate(oView), ) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE,MODEL_OPERATION_VIEW} )//"Incluir rateio por item" ## "Rateio"
	oView:AddUserButton(STR0154, "POSCLI",		{ |oView| If(!Empty(oModel:GetValue("SC5MASTER", "C5_PESSOA")), (ConPessoa(,"S","SC5"),If(Type("cRotOld") == "C",cRotina := cRotOld,)), ) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Consulta dados do Cliente" ## "Pessoa"
	oModel:SetDescription(STR0008)
Else
	oView:AddUserButton(STR0171, "RECALC_MDI",	{ |oView| M4M010Lot(oView) },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//Lote     
	oView:AddUserButton(STR0154, "POSCLI",		{ |oView| If(!Empty(oModel:GetValue("SC5MASTER", "C5_PESSOA")), (ConPessoa(,"S","SC5"),If(Type("cRotOld") == "C",cRotina := cRotOld,)), ) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Consulta dados do Cliente" ## "Pessoa"
	oModel:SetDescription(STR0134)
EndIf

aColsSDE := {}

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A440Stok  ³ Autor ³Eduardo Riera          ³ Data ³ 03.03.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apresenta consulta de  estoque pressionando F4              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A440Stok(aLiberado,cProg)
Local aArea     := GetArea()
Local cProduto  := ""
Local cTes      := ""
Local bSetKey   := SetKey(VK_F4,Nil)
Local oModel    := FWModelActive()

DEFAULT cProg:= IIf( Valtype(cProg) == "C",cProg,"A440")

If oModel:IsActive() .And. oModel:GetModel("SC6DETAIL"):GetLine() <= oModel:GetModel("SC6DETAIL"):GetQtdLine()
	cProduto  := oModel:GetValue("SC6DETAIL","C6_CODPROD")
	cTes      := oModel:GetValue("SC6DETAIL","C6_TES")

	If ( ValType(aLiberado) != "A" )
		aQtdLib := {}
	Else
		aQtdLib := aLiberado
	EndIf
	
	dbSelectArea("SF4")
	dbSetOrder(1)
	SMSeek(xFilial("SF4")+cTes)
	
	
	cCpoQtd := "M->C6_QUANT"
	cCpoPrc := "M->C6_PRCUNI"
	
	If ( M->C5_TIPO $ "4|1" ) .And. SF4->F4_PODER3=="D" .And. "C6_QUANT" $ ReadVar()
		If cPaisLoc == "BRA"
			F4Poder3(cProduto,M->C5_TIPO,"S",M->C5_PESSOA,SF4->F4_ESTOQUE,M->C5_NUM,oModel)				
		EndIf
	EndIf
EndIf
SetKey(VK_F4,bSetKey)
RestArea(aArea)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A010Refresh³ Autor ³ Edson Maricate       ³ Data ³ 01.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o Refresh do Folder.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A010Refresh()
Local aArea	     := GetArea()
Local oModel     := FWModelActive()
Local nOperation := oModel:GetOperation()

If 	nOperation != MODEL_OPERATION_DELETE .And.;
	nOperation != MODEL_OPERATION_VIEW
	// Campos do folder Totais
	oModel:LoadValue("SC5TOTAIS", "TOT_VALMER", MaFisRet(,"NF_VALMERC"))
	oModel:LoadValue("SC5TOTAIS", "TOT_FRETE",  MaFisRet(,"NF_FRETE"))
	oModel:LoadValue("SC5TOTAIS", "TOT_VALDES", MaFisRet(,"NF_DESCONTO"))
	oModel:LoadValue("SC5TOTAIS", "TOT_DESPES", MaFisRet(,"NF_DESPESA"))
	oModel:LoadValue("SC5TOTAIS", "TOT_IMPOST", MaFisRet(,"NF_TOTTAX"))
	oModel:LoadValue("SC5TOTAIS", "TOT_OUTDES", MaFisRet(,"NF_OUTDESP"))
	oModel:LoadValue("SC5TOTAIS", "TOT_SEGURO", MaFisRet(,"NF_SEGURO"))
	oModel:LoadValue("SC5TOTAIS", "TOT_PEDIDO", MaFisRet(,"NF_TOTAL"))
	
	// Campos do folder desconto/frete/despesa
	oModel:LoadValue("SC5DESCON", "DES_VALDES", MaFisRet(,"NF_DESCONTO"))
	oModel:LoadValue("SC5DESCON", "DES_FRETE",  MaFisRet(,"NF_FRETE"))
	oModel:LoadValue("SC5DESCON", "DES_DESPES", MaFisRet(,"NF_DESPESA"))
	oModel:LoadValue("SC5DESCON", "DES_OUTDES", MaFisRet(,"NF_OUTDESP"))
	oModel:LoadValue("SC5DESCON", "DES_SEGURO", MaFisRet(,"NF_SEGURO"))

	// Atualiza os títulos
	A010DuplMV()
EndIf

RestArea(aArea)

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A010VFold ³ Autor ³ Edson Maricate        ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exucuta o calculo de valores para campos Totalizadores.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Referencia ( vide MATXFIS)                         ³±±
±±³          ³ ExpC2 = Valor da Referencia                                ³±±
±±³          ³ ExpL3 = .T./.F.- Executa o Refresh do folder               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A010VFold(cReferencia,xValor,lRefre)
Local aArea	   := GetArea()      
Local cModel     := ""
Local oModel 	   := FWModelActive()
//Local lSuframa   := .F.
Local oModelDET
Local lAtuTab    := AllTrim(Upper(cReferencia)) == "TABELA"
Local cPessoa    := ""

If	oModel:GetId() == "SM4M010"
	cModel     := "SC6DETAIL"
	cPessoa    := M->C5_PESSOA
Else
	cModel     := "SD2DETAIL"
	cPessoa    := M->F2_PESSOA
EndIf

oModelDET  := oModel:GetModel(cModel)

If lRefre==Nil
	lRefre := .T.
EndIf

If MaFisFound("NF") .And. (lAtuTab .Or. !(MaFisRet(,cReferencia)==xValor))

	If !lAtuTab
		MaFisAlt(cReferencia,xValor)
	EndIf
	
	MaFisToCols(oModelDET:aHeader, oModelDET:aCols,,"MT100")

	A010VFold0(cReferencia, xValor, lRefre, oModel, oModelDET)
EndIf

RestArea(aArea)
Return .T.

Function A010VFold0(cReferencia, xValor, lRefre, oModel, oModelDet, cModel, cPessoa)
Local oView      := FWViewActive()
Local lSuframa := .F.
Default cModel := "SC6DETAIL"
Default cPessoa := M->C5_PESSOA

VldItsSC6(cReferencia)

If !SmIsFat() .And. Posicione("SA1", 1, cPessoa, "A1_CALCSUF") == "S"
	lSuframa := .T.
EndIf	

//---------------------------------------------------------------------
//Caso tenha sido alterado o desconto, verifica todas as % de desconto
//---------------------------------------------------------------------
If !lSuframa
	If(AllTrim(cReferencia)=="NF_DESCONTO")
		DescPercen(oModelDet, cModel)
	EndIf
EndIf

If lRefre .And. ValType(oView) == "O" ;
	.And. IsInCallStack({ "SM4M010", "SM4M030" , "SM4M400"}) ;
	.And. oView:IsActive()
	//
	Eval(bRefresh)
	oView:Refresh()
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A010DuplMV³ Rev   ³ Edson Maricate        ³ Data ³07.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Valor Base das duplicatas                             ³±±
±±³          ³ExpN2: Moeda em que se encontra a Duplicata                  ³±±
±±³          ³ExpD3: Data a ser considerada para o calculo das duplicatas  ³±±
±±³          ³ExpC4: Condicao de pagamento para tratamento das duplicatas  ³±±
±±³          ³ExpA5: Array com as duplicatas a serem demonstradas          ³±±
±±³          ³ExpO6: Objeto do ListBox da lista de duplicata               ³±±
±±³          ³ExpO7: Objeto do Get da Natureza                             ³±±
±±³          ³ExpO8: Objeto do Get da Descricao                            ³±±
±±³          ³ExpO9: Objeto do Get da Condicao de Pagamento                ³±±
±±³          ³ExpOA: Objeto do Get da Moeda                                ³±±
±±³          ³ExpCB: Codigo da Natureza                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A010DuplMV()

Return A030DuplMV("SC5", "SC6")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FVerOP   ºAutor  ³Microsiga           º Data ³  11/23/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se o pedido de venda tem ordem de produção          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FVerOP(cNumPed)
Local lRet       := .F.
Local aArea      := GetArea()

DbSelectArea("SC2")
DbSetOrder(4)

If SMSeek(xFilial("SC2")+cNumPed)
	lRet :=.T.
EndIf

RestArea( aArea )
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M4AvalPV³ Autor ³ Edson Maricate          ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³do Pedido de Venda                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4AvalPV(nOpcx,cAlias)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Notas Fiscais                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4AvalPV(nOpcx,cAlias)
Local lRet     := .F.
Local aArea	   := GetArea()

If !IsInCallStack({"SM4M010","SM4M400"}) .Or. cRotina=="Pdv" //por Daniel Matos
	SF4->(dbSetOrder(1))
	SF4->(SMSeek(xFilial("SF4")+(cAlias)->C6_TES))
	
	Do Case
		Case nOpcx==1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a quantidade empenhada no SB2               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2((cAlias)->C6_CODPROD,(cAlias)->C6_LOCAL,(cAlias)->C6_FILIAL,(cAlias)->C6_LOTE,(cAlias)->C6_DTVALID,(cAlias)->C6_DTFABRI)
				RecLock("SB2",.F.)
				SB2->B2_SALPV += (cAlias)->C6_QUANT
				MsUnlock()
				lRet := .T.
			EndIf
			
		Case nOpcx == 2
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a quantidade empenhada no SB2               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2((cAlias)->C6_CODPROD,(cAlias)->C6_LOCAL,(cAlias)->C6_FILIAL,(cAlias)->C6_LOTE,(cAlias)->C6_DTVALID,(cAlias)->C6_DTFABRI)
				RecLock("SB2",.F.)
				SB2->B2_SALPV -= (cAlias)->C6_QUANT-(cAlias)->C6_QTDFAT
				MsUnlock()
				lRet := .T.
			EndIf
		Case nOpcx == 3
			//Nil
	EndCase
EndIf
	
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4010LiberºAutor  ³Fluvio              º Data ³  02/28/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Se o usuario tiver permissao de liberacao de Pedido ele po- º±±
±±º          ³dera mudar o status do ped. de Bloqueado(4) para pendente(1)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4010Liber(cAlias,cTitle,nOpcx,lRESTexec)
Local nP         := 0
Local lFatPar :=.F.
Local lFatTot :=.F.
Local lNotFat :=.F.
Local lRet     := .T.
Local lLimiteMax:= .F.
Local cStatus :=""
Local aAreSC5 := {}
Local nDescMax:= DescMax()
Local cNmStatus  := ""

Default lRESTexec := .F.

If (SC5->C5_STATUS == "4" .Or. SC5->C5_STATUS == "9") .And. ; //4 - Bloqueado ou 9 - Bloqueado por inadimplência
     (lRESTexec .Or. MsgYesNo(STR0111+"'"+AllTrim(SC5->C5_NUM)+"'")) //"Confirma a Liberacao do Pedido: "

	aAreSC5:=GetArea()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o Pedido já foi Faturado Parcialmente     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC6")
	dbSetOrder(1)
	SMSeek(xFilial("SC6")+SC5->C5_NUM)
	While !Eof() .And.	SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == SC5->C5_NUM
		
		If SC6->C6_QUANT > SC6->C6_QTDFAT .And. SC6->C6_QTDFAT > 0
			lFatPar:=.T.									
		ElseIf SC6->C6_QUANT == SC6->C6_QTDFAT .And. !SC5->C5_TIPO $ "3|6|7"
			lFatTot:=.T.
		ElseIf SC6->C6_QTDFAT == 0
			lNotFat:=.T.
		EndIf				
										
		dbSelectArea("SC6")								
		dbSkip()
	EndDo
	
	Do Case
		Case lFatPar
			cStatus:="6"  //Parcialmente Faturado
		Case lFatTot .And. !lFatPar .And. !lNotFat
			cStatus:="3"  //Faturado					
		Case lFatTot .And. (!lFatPar .Or. !lNotFat)
			cStatus:="6"  //Parcialmente Faturado
		Case !lFatPar .And. !lFatTot .And. lNotFat
			cStatus:="1"  //Pendente
	End Case
	RestArea(aAreSC5)

	dbSelectArea("SC5")
	RecLock("SC5",.F.)      
	SC5->C5_STATUS  := cStatus
	SC5->C5_USULCRE := cUsuario()
	MsUnlock()
		
ElseIf SC5->C5_STATUS == "A"
	//Verifica se o usuario tem limite para liberar o pedido
	DbSelectArea("SC6")
	DbSetOrder(1)
	SMSeek(xFilial("SC6")+SC5->C5_NUM)
	While !Eof() .And.	SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == SC5->C5_NUM
		nPercFinal := 	100 - (CalcDesc(SC6->C6_DESCALC,SC6->C6_PRCUNI) * 100 ) / SC6->C6_PRCUNI //Percentual dado de desconto no produto
		If nPercFinal > nDescMax .Or. SC6->C6_DESCONT >  nDescMax
			lLimiteMax := .T.
		EndIf
		DbSelectArea("SC6")
		DbSkip()	
	EndDo
	If lLimiteMax
		HELP(2,"DESCONTO",STR0216,STR0140) //Usuário não possui permissão de desconto superior a informada no Pedido de Venda/Orçamento
		lRet := .F.
	Else	
		DbSelectArea("SC5")
		RecLock("SC5",.F.)      
		SC5->C5_STATUS  := "1"  //Pendente
		SC5->C5_USULCRE := cUsuario()
		MsUnlock()
	EndIf
EndIf

If  lRet .And. lRESTexec
	nP := At(SC5->C5_STATUS, '123456789AC')
	
	If  (nP > 0)
		cNmStatus := {STR0038,STR0040,STR0039,STR0106,STR0050,STR0124,STR0134,; //"Pendente"##"Elim.Residuo"##"Faturado"##"Bloqueado"##"Classificado"##"Parcialmente Faturado"##"Orçamento de Venda"
						STR0135,STR0214,STR0215, STR0299}[nP] //"Orçamento Cancelado"##"Bloqueado por Inadimplência"##"Bloqueado por Limite de Desconto"##"Cancelado"
	Else
		cNmStatus := "Invalido"
	EndIf

	SmRestResponse('{"message" : "' + STR0310 + cNmStatus+'"}') //"Pedido com status: "
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a010Tipo³ Autor ³ Edson Maricate          ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do Tipo do Pedido de Vendas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A010Tipo()
Local cTipo		:= ""
Local lRet 		:= .T.


Do Case
	Case M->C5_TIPO == "1"
		cTipo := "N"
	Case M->C5_TIPO == "2"
		cTipo := "D"
	Case M->C5_TIPO == "3"
		cTipo := "C"
	Case M->C5_TIPO == "4"
		cTipo := "B"		
	Case M->C5_TIPO == "6"
		cTipo := "I"
	Case M->C5_TIPO == "7"
		cTipo := "P"
EndCase

If MaFisFound("NF") .And. cTipo<> MafisRet(,"NF_TIPONF")
	Help(2,"TIPO",STR0202,STR0203) //"Não é permitida a alteração do Tipo" ### "Não alterar"
	lRet := .F.
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M4010Fat³ Autor ³ Edson Maricate          ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de geracao da Nota Fiscal de Saida com base no     ³±±
±±³          ³Pedido de Vendas.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4010Fat(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4010Fat(cAlias,nReg,nOpc)
Local aArea		:= GetArea()
Local aRecnoRem := {}
Local cSerie	:= ''
Local cNumero	:= ''
Local cNomeDoc  := FieldDic("D2_REMITO",SD_FTITLE,"SD2")
Local cNumRem   := ''
Local cSerieRem := ''
Local oDlg
Local oRadio
Local nOpcao    := 1                                    
Local nRadio    := 1
Local lContinua := .T.   
Local aItens	:= {}  
Local aNeg 		:= {} 
Local nCnt		:= ''

PRIVATE aHeadSDE    := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE    := {}

If SC5->C5_STATUS == "3"
   HELP(2,"JAFATURADO",STR0046,STR0012) //"Este pedido ja foi faturado."###"Verifique o pedido selecionado ou exclua o Documento de Saida referente a este pedido."
   lContinua := .F.
ElseIf SC5->C5_STATUS == "2"
   HELP(2,"PVENCERRADO",STR0047,STR0014) //"Este pedido foi encerrado manualmente."###"Verifique o pedido selecionado."
   lContinua := .F.
ElseIf SC5->C5_STATUS == "4" .And. cPaisLoc != "BRA"
   HELP(2,"PVCLASSIF",STR0051+cNomeDoc+STR0052,STR0053) //"Ja foi gerado(a) "+cNomeDoc+" para este pedido de venda."###"A geracao da nota fiscal deve ser feita pela opcao Documento de Saida"   
   lContinua := .F.
ElseIf ! ValDataEst("SD2", dDataBase(), "")  //Verificar data de emissao da NF
   lContinua := .F.
EndIf   

dbselectarea ("SC6")
SC6->(dbsetorder (1))  
SC6->(SMSeek(xFilial("SC6")+SC5->C5_NUM))
While SC6->(! Eof() .And. SC6->C6_NUM == SC5->C5_NUM .And. SC6->C6_FILIAL == xFilial("SC5"))  
	Aadd(aItens, {SC6->C6_CODPROD, SC6->C6_QUANT, SC6->C6_LOCAL, SC6->C6_LOTE}) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Item possui rateio no pedido.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveSDE := xFilial("SDE")+SC6->C6_NUM+Space(3)+Space(Len(SDE->DE_SERIE))+SC5->C5_PESSOA+"1"+DToS(SC5->C5_EMISSAO)+SC6->C6_ITEM
	Aadd(aColsSDE,{SC6->C6_ITEM,CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,1)})		
  
  	SC6->(dbSkip())
End  

For nCnt := 1 To Len(aItens)
	SB2->( dbSetOrder(1) )
	SB2->(SMSeek(xFilial("SB2")+aItens[nCnt,1]+aItens[nCnt,3]+aItens[nCnt,4]))
	
	If aItens[nCnt,2] > SB2->B2_QATU
	   Aadd (aNeg,{aItens[nCnt,1],aItens[nCnt,2],aItens[nCnt,3]})   
	EndIf
Next nCnt            

    For nCnt := 1 To Len(aNeg)
        If SmUseLote(aNeg[nCnt][1]) $ "L/F"
		HELP(2,"CTRLLOTE",STR0168+aNeg[nCnt][1]+STR0169,STR0170)//"O produto "###" utiliza controle de Lote ou FIFO."###"Não é permitido saldo negativo para este produto!"
		lContinua := .F.
		Exit
        EndIf                   
         		
    Next

                                                                           
If Len(aNeg) > 0 .AND. SuperGetMV("MV_ESTNEG")== "2" .And. lContinua
	If lIsJob
		HELP(2,"ESTNEG",STR0104,STR0329) //"Não é possível realizar a operação pois o estoque ficará negativo."###"Verifique os itens e suas quantidades."
	Else
		HELP(2,"ESTNEG",STR0104,STR0105) //"Não é possível realizar a operação pois o estoque ficará negativo."###"Para resolver o problema, altere o      parâmetro MV_ESTNEG ou contate o
	EndIf   
    lContinua := .F.  
Else
    lContinua := .T. 
EndIf		   

	      
If SC5->C5_STATUS == "4" .And. cPaisLoc == "BRA"
   HELP(2,"PVBLOQUEADO",STR0107,STR0108) //"Este pedido está bloqueado."###"Para faturar este pedido, ele deverá ser liberado."
   lContinua := .F.   
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o cliente possui Limite de Credito. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  
If POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_CREDITO") == "S" 
	nValTotal := M010CalcCR(SC5->C5_PESSOA)  //Calcula Valor Total - Contas a Receber
	nValTotal += M010CalcPV(SC5->C5_PESSOA)	 //Calcula Valor Total - PV
	If nValTotal > POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_LIMCRED") //limite > valor em aberto + nota
		nValLim := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_LIMCRED")
		If MsgYesNo(STR0118+AllTrim(Transform(nValLim,"@E 99,999,999,999.99"))+STR0119+;
			AllTrim(Transform(nValTotal,"@E 99,999,999,999.99"))+". Deseja continuar com o faturamento do Pedido de Venda?")
			lContinua := .T.
		Else
			lContinua := .F.
			Help(2,"CREDITO","Pedido não será faturado")
		EndIf
	Endif
Endif
      
If lContinua
	If cPaisLoc != "BRA"
		DEFINE MSDIALOG oDlg TITLE STR0044 FROM 20,10 TO 160,250 PIXEL  //"Documento a Faturar"
		
		@ 000, 003 TO 040, 120 OF oDlg PIXEL
		
		@ 10,05 RADIO oRadio VAR nRadio 3D ;
		ITEMS OemtoAnsi(STR0045),cNomeDoc ; // "Nota Fiscal"###"Remito"
		SIZE 70,10 ;
		OF oDlg ;
		PIXEL
		
		DEFINE SBUTTON FROM 45, 060 TYPE 1 ACTION (nOpcao := 1,oDlg:End()) ENABLE OF oDlg PIXEL
		DEFINE SBUTTON FROM 45, 090 TYPE 2 ACTION (nOpcao := 0,oDlg:End()) ENABLE OF oDlg PIXEL
		
		ACTIVATE MSDIALOG oDlg CENTERED
		
	EndIf
	
	If nOpcao == 1
		If nRadio == 1  //Gerar NF
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o numero da Nota Fiscal a ser gerada.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SmallNumNF(@cSerie,@cNumero)
				Begin Transaction
				SmallGerNF(cSerie,SC5->(RecNo()),cNumRem,cSerieRem,aRecnoRem)
				End Transaction
			EndIf
		Else 
		    If M4M010GeraRem(SC5->(RecNo()),@cNumRem,@cSerieRem,@aRecnoRem)  //Gera Remito
		       If MsgYesNo(STR0054)  //"Deseja gerar nota fiscal?"   
		          If SmallNumNF(@cSerie,@cNumero) 
		             SmallGerNF(cSerie,SC5->(RecNo()),cNumRem,cSerieRem,aRecnoRem) //Gera NF
		          EndIf   
		       EndIf
		    EndIf		      
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M010Tot³ Autor ³ Edson Maricate         ³ Data ³01-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o valor total digitado no Pedido de Vendas           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM4M010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M010Tot()
Local lRet	:= .T.
Local aArea		:= GetArea()
Local nPQuant   := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_QUANT"})
Local nPPreco   := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRCUNI"})
Local nQuant	:= 0
Local nPreco	:= 0
Local nDif		:= 0
Local nx

lRet := Positivo()

If nPQuant > 0
	nQuant := aCols[n][nPQuant]
EndIf
If nPPreco > 0
	nPreco := aCols[n][nPPreco]
EndIf

nDif		:= Round(Round(nQuant,4)*nPreco,2)-M->C6_TOTAL
If	SuperGetMV("MV_ALTTOT") == "2"
	If nDif < 0
		nDif := -(nDif)
	EndIf
	
	If M->C5_TIPO$'1|2|4' .And. nDif > 0.09
		HELP(2,"TOTAL",STR0042,STR0043) //"Valor total invalido."###"Verifique o valor informado."
		lRet := .F.
	EndIf
Else
	nDif		:= Abs(Round(Round(nQuant,4)*nPreco,2)-M->C6_TOTAL)
EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M4M010Gera³ Autor ³Fernando Machima       ³ Data ³06.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera remito de Saida com base no pedido de Vendas.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: RecNo do Pedido                                      ³±±
±±³          ³ExpC1: Numero do remito                                     ³±±
±±³          ³ExpC2: Serie do remito                                      ³±±
±±³          ³ExpA2: Array com os recnos dos remitos gerados              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M010GeraRem(nRecSC5,cNumRem,cSerieRem,aRecnoRem)
Local lRet      := .F.
Local aArea		:= GetArea()

If SmallNumRem(@cSerieRem,@cNumRem)
	dbSelectArea("SC5")
	dbGoto(nRecSC5)
	SA1->(dbSetOrder(1))
	SA1->(SMSeek(xFilial("SA1")+SC5->C5_PESSOA))
	RecLock("SF2",.T.)                          
	SF2->F2_FILIAL	:= xFilial("SF2")
	SF2->F2_TIPO	:= "4"  //Remito - tipo 4
	SF2->F2_DOC		:= cNumRem
	SF2->F2_PESSOA	:= SC5->C5_PESSOA
	SF2->F2_SERIE	:= cSerieRem
	SF2->F2_EMISSAO	:= dDataBase()
	SF2->F2_DTDIGIT := dDataBase()
	SF2->F2_COND	:= SC5->C5_COND
	SF2->F2_FORMAPG	:= SC5->C5_FORMAPG
	SF2->F2_EST		:= IIF(Empty(SC5->C5_UFDEST), SA1->A1_EST, SC5->C5_UFDEST)
	SF2->F2_FRETE	:= SC5->C5_FRETE
	SF2->F2_DESPESA	:= SC5->C5_DESPESA
	SF2->F2_OUTDESP	:= SC5->C5_OUTDESP 
	SF2->F2_VALDESC	:= SC5->C5_VALDESC
	SF2->F2_VALMERC	:= SC5->C5_VALMERC
	SF2->F2_VALBRUT	:= SC5->C5_VALBRUT
	SF2->F2_BASEDUP	:= SC5->C5_BASEDUP
	SF2->F2_ESPECIE	:= "REM"
	SF2->F2_MOEDA		:= Str(Max(Val(SC5->C5_MOEDA),1),1)
	SF2->F2_TXMOEDA	:= SC5->C5_TXMOEDA	
	SF2->F2_TABELA	:= SC5->C5_TABELA
	SF2->F2_CONTSOC	:= SC5->C5_CONTSOC
	SF2->F2_CODOBRA	:= SC5->C5_CODOBRA
	SF2->F2_CODART	:= SC5->C5_CODART
	SF2->F2_INDPRES	:= SC5->C5_INDPRES
	SF2->F2_RECISS	:= SC5->C5_RECISS
	SF2->F2_RECOPI	:= SC5->C5_RECOPI
	MsUnlock()
	dbSelectArea("SC6")
	dbSetOrder(1)
	SMSeek(xFilial("SC6")+SC5->C5_NUM)
	While !Eof() .And. SC5->C5_NUM==SC6->C6_NUM .And. SC6->C6_FILIAL == xFilial("SC5")
		RecLock("SD2",.T.)
		SD2->D2_FILIAL	:= xFilial("SD2")
		SD2->D2_TIPO	:= "4"
		SD2->D2_DOC		:= cNumRem
		SD2->D2_SERIE	:= cSerieRem
		SD2->D2_PESSOA	:= SC5->C5_PESSOA
		SD2->D2_ITEM	:= SC6->C6_ITEM
		SD2->D2_CODPROD	:= SC6->C6_CODPROD
		SD2->D2_CODUM	:= SC6->C6_CODUM
		SD2->D2_QUANT	:= SC6->C6_QUANT
		SD2->D2_PRCUNI	:= SC6->C6_PRCUNI
		SD2->D2_TOTAL	:= SC6->C6_TOTAL
		SD2->D2_TES		:= SC6->C6_TES
		SD2->D2_CFOP	:= SC6->C6_CFOP
		SD2->D2_VALDESC	:= SC6->C6_VALDESC
		SD2->D2_LOCAL	:= SC6->C6_LOCAL
		SD2->D2_NUMPED	:= SC6->C6_NUM
		SD2->D2_ITEMPV	:= SC6->C6_ITEM
		SD2->D2_FRETE	:= SC6->C6_FRETE
		SD2->D2_DESPESA:= SC6->C6_DESPESA 
		SD2->D2_OUTDESP	:= SC6->C6_OUTDESP
		SD2->D2_NFORI	:=SC6->C6_NFORI
		SD2->D2_SERIORI	:=SC6->C6_SERIORI
		SD2->D2_ITEMORI	:=SC6->C6_ITEMORI		

		SD2->D2_PERFUN	:=SC6->C6_PERFUN		
		SD2->D2_CONTSOC	:=SC6->C6_CONTSOC
		SD2->D2_DRAWEX	:=SC6->C6_DRAWEX
		SD2->D2_RECOPI	:=SC6->C6_RECOPI
		
		SD2->D2_EMISSAO:= dDataBase()
		SD2->D2_DTDIGIT:= dDataBase()          
		
		MsUnlock()
		Aadd(aRecnoRem,RecNo())
		lRet := M4AvalPV(2,"SC6") .Or. lRet		//Baixa o saldo do pedido no SB2
		lRet := M4M010AtuSB2() .Or. lRet
		dbSelectArea("SC6")
		dbSkip()
	End
	If lRet
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
	EndIf
	RecLock("SC5",.F.)
	SC5->C5_STATUS	:= "4" .And. cPaisLoc != "BRA"  //Status = 4 -> Classificado
	MsUnlock()	
	lRet  := .T.
EndIf

RestArea(aArea)

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M4M010ITDEV³ Autor ³ Edson Maricate       ³ Data ³07.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consiste a Nota Fiscal Origem Digitada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M010ItDev( oModel, oModelSC6 )

Local lRet := .T.
Local aArea		:= GetArea()
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local cTipoOr	:= ""

If (oModel:GetValue("SC5MASTER", "C5_TIPO") == "1" .And. SF4->F4_PODER3 == "D")
	cTipoOr:="4"
Else
	cTipoOr:="1"
EndIf

If oModel:GetValue("SC5MASTER", "C5_TIPO") $ "3|6|7"
	dbSelectArea("SD2")
	dbSetOrder(1)	
	If !SMSeek(	xFilial("SD2")+oModel:GetValue("SC6DETAIL", "C6_NFORI")+oModel:GetValue("SC6DETAIL", "C6_SERIORI")+;
				oModel:GetValue("SC5MASTER", "C5_PESSOA")+cTipoOr+oModel:GetValue("SC6DETAIL", "C6_ITEMORI")) .And. ;
		!SMSeek(xFilial("SD2")+oModel:GetValue("SC6DETAIL", "C6_NFORI")+oModel:GetValue("SC6DETAIL", "C6_SERIORI")+;
				oModel:GetValue("SC5MASTER", "C5_PESSOA")+"2"+oModel:GetValue("SC6DETAIL", "C6_ITEMORI"))
				
		HELP(2,"NAOEXISTE",STR0056,STR0057) //"Documento nao encontrado."###"Verifique o numero do documento informado"
		lRet := .F.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Verifição se é o mesmo produto de acordo com o item de origem informado  ³
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oModel:GetValue("SC6DETAIL", "C6_CODPROD") == SD2->D2_CODPROD
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a Funcao Fiscal                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaColsToFis(oModelSC6:aHeader,oModelSC6:aCols,oModelSC6:GetLine(),"MT100",.F.)
			MaFisAlt("IT_RECORI",SD2->(RecNo()),oModelSC6:GetLine())
		Else
			HELP(2,"NAOEXISTE",STR0056,STR0057) //"Documento nao encontrado."###"Verifique o numero do documento informado"
			lRet := .F.
		EndIf
	EndIf
ElseIf 	((oModel:GetValue("SC5MASTER", "C5_TIPO") == "2") .Or.;
		(oModel:GetValue("SC5MASTER", "C5_TIPO") $  "1|4" .And. SF4->F4_PODER3=="D")) ;
		.And. Empty(oModel:GetValue("SC6DETAIL","C6_ORINFE"))
	//
	dbSelectArea("SD1")
	dbSetOrder(1)                                    
	
	If !SMSeek(	xFilial("SD1")+oModel:GetValue("SC6DETAIL", "C6_NFORI")+oModel:GetValue("SC6DETAIL", "C6_SERIORI")+;
				oModel:GetValue("SC5MASTER", "C5_PESSOA")+cTipoOr+oModel:GetValue("SC6DETAIL", "C6_ITEMORI"))
		HELP(2,"NAOEXISTE",STR0056,STR0057) //"Documento nao encontrado."###"Verifique o numero do documento informado"
		lRet := .F.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Verifição se é o mesmo produto de acordo com o item de origem informado  ³
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oModel:GetValue("SC6DETAIL", "C6_CODPROD") == SD1->D1_CODPROD
			MaFisIniLoad(oModelSC6:GetLine())
			MaFisLoad("IT_NFORI",SD1->D1_DOC,oModelSC6:GetLine())
			MaFisLoad("IT_SERORI",SD1->D1_SERIE,oModelSC6:GetLine())
			MaFisLoad("IT_RECORI",SD1->(RecNo()),oModelSC6:GetLine())			
			MaFisEndLoad(oModelSC6:GetLine())
		Else
			HELP(2,"NAOEXISTE",STR0056,STR0057) //"Documento nao encontrado."###"Verifique o numero do documento informado"
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M4M010Orig³ Autor ³ Edson Maricate        ³ Data ³07.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Interface de visualizacao dos documentos de entrada/saida    ³±±
±±³          ³para devolucao / complemento de preco                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M010Orig(oView, lValidCall, cDocPar, cSeriePar, cItemPar)
Local nSavQual
Local oModel    := If(lValidCall == Nil .Or. !lValidCall,oView:GetModel(),FwModelActive())
Local aList		:= {}
Local aAuxRec		:= {}
Local aArea     := GetArea()
Local nOpca		:= 0
Local cPessoa	:= oModel:GetValue("SC5MASTER", "C5_PESSOA")
Local oModelSC6 := oModel:GetModel("SC6DETAIL")
Local oModelFIN := oModel:GetModel("SC5FINANC") // Financeiro
Local oModelSEA := oModel:GetModel("SEADETAIL") // Vencimentos
Local cProduto	:= ""
Local cClasFis  := ""
Local cItem     := "00"
Local nPosProd	:= 0
Local nPosNFDev	:= 0
Local nPosSerDev:= 0
Local nPosItDev	:= 0
Local nPosQt	:= 0
Local nX		:= 0
Local lGeraList := .T.
Local nTmItem   := FieldDic("D1_ITEM",SD_FSIZE,"SD1")//Tamanho do campo D1_ITEM
Local nItem     := 0
Local aErro     := {}
Local oOk       := LoadBitmap( GetResources(), "LBOK")
Local oNo       := LoadBitmap( GetResources(), "LBNO")
Local aParam    := {}
Local cSerie    := Space(Len(SF2->F2_SERIE))
Local cNFDe     := Space(Len(SF2->F2_DOC))
Local cNFAte    := Space(Len(SF2->F2_DOC))
Local cNomPerg  := FunName()+xFilial("SC5")
Local lTodas    := .F.
Local oTodos
Local bFirst	
Local bWhile
Local lRet      := .T.

Default lValidCall := .F. 	

aAdd(aParam,{1,"Serie da Nota Fiscal",	cSerie,"@!",".T.","",".T.",30,.F.})  //"Serie da Nota Fiscal"
aAdd(aParam,{1,"Nota fiscal inicial",	cNFDe,"@!",".T.","",".T.",30,.F.})  //"Nota fiscal inicial"
aAdd(aParam,{1,"Nota fiscal final",		cNFAte,"@!",".T.","",".T.",30,.T.})  //"Nota fiscal final"

If ! lValidCall
aParam[01][03] := ParamLoad(cNomPerg,aParam,1,aParam[01][03]) 
aParam[02][03] := ParamLoad(cNomPerg,aParam,2,aParam[02][03])
aParam[03][03] := ParamLoad(cNomPerg,aParam,3,aParam[03][03])
EndIf

If lValidCall .Or. ParamBox(aParam,"Selecionar Documentos",,,,,,,,cNomPerg,.T.,.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Salva os parametros.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lValidCall
	ParamSave(cNomPerg,aParam,"1")
	Endif
	
	If lValidCall
		cSerie := cSeriePar 
		cNFDe  := cDocPar
		cNFAte := cDocPar
		bFirst	:= { || DbSelectArea("SD1"),;
						SD1->(dbSetOrder(1)),;
						SD1->(SMSeek(xFilial("SD1")+cNFDe+cSerie+oModel:GetValue("SC5MASTER", "C5_PESSOA"))) }
						
		bWhile := { || ! SD1->( Eof()) .And. SD1->D1_DOC == cNFDe .And. SD1->D1_SERIE == cSerie .And. cPessoa == SD1->D1_PESSOA .And. SD1->D1_FILIAL == xFilial("SD1") }	
	Else
		bFirst	:= { || DbSelectArea("SD1"),;
						SD1->(dbSetOrder(7)),;
						SD1->(SMSeek(xFilial("SD1")+cPessoa)) }
		bWhile := { || ! SD1->(Eof()) .And. cPessoa == SD1->D1_PESSOA .And. SD1->D1_FILIAL == xFilial("SD1") }	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transfere os valores escolhidos nos paramentros para as       ³
	//³variaveis usadas no programa.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSerie := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
	cNFDe  := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
	cNFAte := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
	Endif

	cProduto	:= oModel:GetValue("SC6DETAIL", "C6_CODPROD")
	
	If	(oModel:GetValue("SC5MASTER", "C5_TIPO") == "2") .or.;
		(oModel:GetValue("SC5MASTER", "C5_TIPO") $ "1|4" .and. (SF4TIPOD(SD1->D1_TES)=="D"))
		If MaFisFound("NF")
			// Posiciona no primeiro registro
			Eval(bFirst)
			While Eval(bWhile)
					If 	SD1->D1_SERIE == cSerie .and. ;
						SD1->D1_DOC >= cNFDe .and. SD1->D1_DOC <= cNFAte .and.;
					oModel:GetValue("SC5MASTER", "C5_TIPO") == "1" .And.;
					(!lValidCall .Or. SD1->D1_ITEM == cItemPar)
					
						nSalNF	:= SD1->D1_QUANT-SD1->D1_QTDDEV				
						If nSalNF > 0
							For nx := 1 to oModelSC6:GetQtdLine()
								oModelSC6:GoLine(nx)
								If  oModel:GetValue("SC6DETAIL", "C6_CODPROD") == SD1->D1_CODPROD .And. ;
								    oModel:GetValue("SC6DETAIL", "C6_NFORI")   == SD1->D1_DOC .And. ;
								    oModel:GetValue("SC6DETAIL", "C6_SERIORI") == SD1->D1_SERIE .And.;
	   							    oModel:GetValue("SC6DETAIL", "C6_ITEMORI") == SD1->D1_ITEM .And. ;
									!oModelSC6:IsDeleted()

									nSalNF -= oModel:GetValue("SC6DETAIL", "C6_QUANT")
								EndIf
							Next nx
							If nSalNF > 0 .And. SD1->D1_TIPO =="1" .AND. SF4TIPOD(SD1->D1_TES)!="D"
							aAdd(aList,{lValidCall,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ITEM,SD1->D1_CODPROD,SD1->D1_EMISSAO,TransForm(nSalNF,PesqPict("SD1","D1_QUANT")),Transform(SD1->D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),SD1->D1_LOTE,SD1->D1_DTFABRI,SD1->D1_DTVALID})
								aAdd(aAuxRec,{SD1->(RecNo()),nSalNF})
							EndIf
						EndIf
					ElseIf (oModel:GetValue("SC5MASTER", "C5_TIPO") $ "2")
						If 	SD1->D1_SERIE == cSerie .and. ;
						SD1->D1_DOC >= cNFDe .and. SD1->D1_DOC <= cNFAte .And.;
						(!lValidCall .Or. SD1->D1_ITEM == cItemPar)
						
							nSalNF	:= SD1->D1_QUANT-SD1->D1_QTDDEV					
							For nx := 1 to oModelSC6:GetQtdLine()
								oModelSC6:GoLine(nx)
								If  oModel:GetValue("SC6DETAIL", "C6_CODPROD") == SD1->D1_CODPROD .And. ;
								    oModel:GetValue("SC6DETAIL", "C6_NFORI")   == SD1->D1_DOC .And. ;
								    oModel:GetValue("SC6DETAIL", "C6_SERIORI") == SD1->D1_SERIE .And.;
	   							    oModel:GetValue("SC6DETAIL", "C6_ITEMORI") == SD1->D1_ITEM .And. ;
									!oModelSC6:IsDeleted()
									nSalNF -= oModel:GetValue("SC6DETAIL", "C6_QUANT")
								EndIf
							Next nx
							If nSalNF > 0 .And. SD1->D1_TIPO == "1" .AND. SF4TIPOD(SD1->D1_TES)!="D"
							aAdd(aList,{lValidCall,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ITEM,SD1->D1_CODPROD,SD1->D1_EMISSAO,TransForm(nSalNF,PesqPict("SD1","D1_QUANT")),Transform(SD1->D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),SD1->D1_LOTE,SD1->D1_DTFABRI,SD1->D1_DTVALID})
								aAdd(aAuxRec,{SD1->(RecNo()),nSalNF})
							EndIf
						EndIf
					EndIf
				SD1->(dbSkip())
			EndDo
			
			If !Empty(aList)
				// Monta tela para seleção dos documentos origens, quando a chamada não for pelo Valid do Item do documento de origem 
				If ! lValidCall
				DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0063 PIXEL //"Selecione o Documento de Entrada"
					
				@ 15,190 CHECKBOX oTodos VAR lTodas PROMPT "Inverter Seleção" SIZE 53,8 PIXEL ;
				ON CHANGE {|| nCount := 0 ,aEval(aList,{|x| nCount++, Marca(aList,nCount,oBrw)  }),oBrw:Refresh() } //"Selecionar Todas"
				
				@ 29,3 LISTBOX oBrw Fields HEADER "",STR0064,STR0065,STR0066,STR0067,STR0068,STR0069,STR0070,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
				SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw) ) PIXEL
				oBrw:SetArray( aList )
				oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
				
				If !Empty(cProduto)
					@ 15  ,4   SAY STR0067 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
					@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
				Else
					@ 15  ,4   SAY STR0081 Of oDlg PIXEL SIZE 120 ,9  //'Selecione o Documento de Entrada'
				EndIf
				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||nOpca:=0,oDlg:End()})
			Else
					nOpca:=1
			EndIf
			Else
				lRet := .F.
				HELP(2,"NAODEV",STR0076,STR0072) //"Nao existem documentos de entrada disponiveis para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
			EndIf
			
			If nOpca <> 0
				lRet := aAddItens(aList, aAuxRec, "1", oModel)
			EndIf	
		Else
			lRet := .F.
			HELP(2,"CABOK",STR0073,STR0074) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		EndIf
	ElseIf oModel:GetValue("SC5MASTER", "C5_TIPO") $ "3|6|7"
	
		If MaFisFound("NF")
		
			If lValidCall
				bFirst	:= { || dbSelectArea("SD2"),;
								dbSetOrder(1),;
								SD2->(SMSeek(xFilial("SD2")+cNFDe+cSerie+cPessoa)) }
						
				bWhile := { || ! SD2->(Eof()) .And. SD2->D2_DOC == cNFDe .And. SD2->D2_SERIE == cSerie .And. cPessoa == SD2->D2_PESSOA .And. SD2->D2_FILIAL == xFilial("SD2") }
			Else
				bFirst := { ||	dbSelectArea("SD2"),;
								dbSetOrder(4),;
								SMSeek(xFilial("SD2")+cPessoa) }
				bWhile := { || ! SD2->( Eof() ) .And. cPessoa==SD2->D2_PESSOA .And. SD2->D2_FILIAL == xFilial("SD2") }
			Endif
			
			// Posiciona no primeiro registro
			Eval(bFirst) 
			
			While Eval(bWhile)
			
				If 	SD2->D2_SERIE == cSerie .and. ;
					SD2->D2_DOC >= cNFDe .and. SD2->D2_DOC <= cNFAte .and.;
					(!lValidCall .Or. SD2->D2_ITEM == cItemPar) .And.;
					!( SD2->D2_TIPO $ "3|6|7" )
					lGeraList:=.T.
		
					For nx := 1 to oModelSC6:GetQtdLine()
						oModelSC6:GoLine(nx)
						If  oModel:GetValue("SC6DETAIL", "C6_CODPROD") == SD2->D2_CODPROD .And. ;
						    oModel:GetValue("SC6DETAIL", "C6_NFORI")   == SD2->D2_DOC .And. ;
						    oModel:GetValue("SC6DETAIL", "C6_SERIORI") == SD2->D2_SERIE .And.;
						    oModel:GetValue("SC6DETAIL", "C6_ITEMORI") == SD2->D2_ITEM .And. ;
							!oModelSC6:IsDeleted()
							lGeraList:=.F.
						EndIf
					Next
		
					If SD2->D2_TIPO $ "1|2" .And. lGeraList 
						aAdd(aList,{lValidCall,SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_ITEM,SD2->D2_CODPROD,SD2->D2_EMISSAO,TransForm(SD2->D2_QUANT,PesqPict("SD2","D2_QUANT")),Transform(SD2->D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID})
						aAdd(aAuxRec,SD2->(RecNo()))
					EndIf
				EndIf
					
				SD2->(dbSkip())
			End
			
			If !Empty(aList)
				If !lValidCall
				DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0075 PIXEL   //"Selecione o Documento de Saida"
				@ 29,3 LISTBOX oBrw Fields HEADER "",STR0064,STR0065,STR0066,STR0067,STR0068,STR0069,STR0070,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
				SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw) ) PIXEL
				oBrw:SetArray( aList )
				oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
				
				If !Empty(cProduto)
					@ 15  ,4   SAY STR0067 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
					@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
				Else
					@ 15  ,4   SAY STR0080 Of oDlg PIXEL SIZE 120 ,9  //"Selecione o Documento de Saida"         
				EndIf
				ACTIVATE MSDIALOG oDlg Valid VldPVComp(aList)ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||nOpca:=0,oDlg:End()})
			Else
					nOpca:=1
				Endif	
			Else
				lRet := .F.
				HELP(2,"NAODEV",STR0071,STR0072) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
			EndIf
			
			If nOpca <> 0
				lRet := aAddItens(aList, aAuxRec, "2", oModel)
			EndIf	
		Else
			lRet := .F.
			HELP(2,"CABOK",STR0073,STR0074) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		EndIf
	Else
		lRet := .F.
		HELP(2,"TIPONF",STR0077,"")  //"Esta opcao so podera ser utilizada nos Documentos de Devolucao de Saida."
	EndIf
EndIf
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³M4M010AtuSB³ Autor ³ Fernando Machima     ³ Data ³08-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o SB2 na geracao de remito a partir de pedido      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M4M010AtuSB2()
Local lRet := .F.
SF4->(dbSetOrder(1))
SF4->(SMSeek(xFilial("SF4")+SC6->C6_TES))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os saldos em estoque                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2(SC6->C6_CODPROD,SC6->C6_LOCAL,SC6->C6_FILIAL,SC6->C6_LOTE,SC6->C6_DTVALID,SC6->C6_DTFABRI)
   RecLock("SB2",.F.)
   SB2->B2_QATU -= SC6->C6_QUANT
   MsUnlock()
   lRet := .T.
EndIf

Return lRet
         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A010PedDevºAutor  ³Paulo Carnelossi    º Data ³  15/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Quantidade das Devolucoes Digitadas Pedido Venda    º±±
±±º          ³para determinada nota fiscal de entrada                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºExemplo   ³ A010PedDev( cDocOri, cSerOri, cIteOri, cProdOri )          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Numero da Nota Fiscal Entrada                      º±±
±±º          ³ ExpC2 = Serie da Nota Fiscal Entrada                       º±±
±±º          ³ ExpC3 = Item da Nota Fiscal Entrada                        º±±
±±º          ³ ExpC4 = Codigo do Produto                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A010PedDev( cDocOri, cSerOri, cIteOri, cProdOri, cTes )
Local nQuantPed := 0 
Local aAreaSC6  := SC6->(GetArea())
Local aAreaSC5  := SC5->(GetArea())

SC6->(DbSetOrder(2))
SC6->(SMSeek(xFilial("SC6")+cProdOri))

While SC6->(C6_CODPROD == cProdOri .And. ! EOF() .And. SC6->C6_FILIAL == xFilial("SD1"))

    SC5->(DbSetOrder(1))
    //Incrementar somente quando DEVOLUCAO e Nao FATURADO
		If SC5->(SMSeek(xFilial("SC5")+SC6->C6_NUM) .And. (SC5->(C5_TIPO = "2").or.((SC5->(C5_TIPO=="1").OR.(SC5->(C5_TIPO=="4"))) .and. (SF4TIPOD(cTes)=="D"))) .And. Empty(C5_NUMNF));
		 .And. SC6->(C6_NFORI+C6_SERIORI+C6_ITEMORI == cDocOri+cSerOri+cIteOri)
		 
         nQuantPed += SC6->C6_QUANT
         
    EndIf
    
	SC6->(DbSkip())
	
EndDo

SC6->(RestArea(aAreaSC6))
SC5->(RestArea(aAreaSC5))

Return nQuantPed

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM4M010   ºAutor  ³Paulo Carnelossi    º Data ³  18/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do Pedido de Venda a partir do Mbrowse            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4010Imp(cAlias,nReg,nOpc)
Local aArea      := GetArea()
Local aBrwFil	 := {}

Local aPerg := {;
				{"M4C150","01","Pedido de       ?","¿De Pedido      ?","From Order      ?","mv_ch1","C",Len(SC5->C5_NUM),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
				{"M4C150","02","Ate o Pedido    ?","¿A  Pedido      ?","To Order        ?","mv_ch2","C",Len(SC5->C5_NUM),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SC5->C5_NUM)),"","","","","","","","","","","","","","","","","","","","",""},;
				{"M4C150","03","De Emissao      ?","¨De Emision     ?","From Issue      ?","mv_ch3","D",8,0,0,"G","","mv_par03","","","","01/01/10","","","","","","","","","","","","","","","","","","","","",""},;
				{"M4C150","04","Ate Emissao     ?","¨A Emision      ?","To Issue        ?","mv_ch4","D",8,0,0,"G","","mv_par04","","","","31/12/10","","","","","","","","","","","","","","","","","","","","",""},;
				{"M4C150","05","Imprime Impostos?","¿Impr. Impuestos?","Print Taxes     ?","mv_ch5","N",1,0,1,"C","","mv_par05","Imprime","Imprime","Print","","","Nao Imprime","No Imprime","Do Not Print","","","","","","","","","","","","","","","","",""},;
				{"M4C150","06","Dados da Empresa?","Dados da Empresa?","Dados da Empresa?","mv_ch6","N",1,0,1,"C","","mv_par06","Imprime","Imprime","Print","","","Nao Imprime","No Imprime","Do Not Print","","","","","","","","","","","","","","","","",""},; 
				{"M4C150","07","Tipo de Impressão?","Tipo de Impressão?","Tipo de Impressão?","mv_ch7","N",1,0,1,"C","","mv_par07","Caracter","Caracter","Caracter","","","Gráfica","Gráfica","Gráfica","","","","","","","","","","","","","","","","",""},;
				{"M4C150","08","Imprime Auxiliar?","Imp. Complemetario?","Print Complement.?","mv_ch8","N",1,0,1,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""} ,;
				{"M4C150","09","Unidade de Medida  ?","¨Unidade de Medida ?","Unidade de Medida  ?","mv_ch9","N",1,0,1,"C"," ","mv_par09","Primeira","Primeira","Primeira"," "," ","Segunda","Segunda","Segunda"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "}}

If Type("oBrowse") == "O" .And. Type("oBrowse:oFWfilter") == "O"  
	aBrwFil	 :=oBrowse:oFWfilter:GetFilter()
ElseIf Type("oFWMBrwPed") == "O" .And. Type("oFWMBrwPed:oFWfilter") == "O"  
	aBrwFil	 :=oFWMBrwPed:oFWfilter:GetFilter()
EndIF

CreateSX1(aPerg)

FAtuSX1("M4C150", "01", SC5->C5_NUM)
FAtuSX1("M4C150", "02", SC5->C5_NUM)
FAtuSX1("M4C150", "03", DTOC(SC5->C5_EMISSAO))
FAtuSX1("M4C150", "04", DTOC(SC5->C5_EMISSAO))

SM4C150(cAlias, SC5->(Recno()), aBrwFil )

Pergunte("M4M010",.F.)

RestArea( aArea )
Return(.T.)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M4M010TRK ³ Autor ³ Sergio Silveira       ³ Data ³05/06/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz o tratamento da chamada do System Tracker              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M010TRK(oView) 
Local oModel      := oView:GetModel()
Local oModelSC6   := oModel:GetModel("SC6DETAIL")
Local aSaveLines  := FWSaveRows()
Local aEnt        := {}
Local nLoop       := 0
Local aArea       := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa a funcao fiscal                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := 1 To oModelSC6:GetQtdLine()
	oModelSC6:GoLine( nLoop )
	AAdd( aEnt, { "SC6",  oModel:GetValue("SC5MASTER","C5_NUM") +  oModel:GetValue("SC6DETAIL","C6_ITEM") } )
Next nLoop

MaTrkShow( aEnt )

FWRestRows( aSaveLines )
RestArea(aArea)

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M010CSTPºAutor  ³Fluvio              º Data ³  02/27/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define status do Pedido de acordo com Limite de Credito.    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M010CSTP(cCliente, lAltera, oModel)
Local nVlrAberto := 0 
Local cStatPed   := ""
Local cPedCred   := ""
Local lContinua  := .T.
Local nValPVAnt  := SC5->C5_VALBRUT

If oModel:GetValue("SC5MASTER", "C5_TIPO") == "1"
   
	cPedCred := Upper(SuperGetMV("MV_PEDCRE"))
	nVlrAberto := M010CalcCR(cCliente)		//Calcula Valor Total - Contas a Receber
	If nVlrAberto <= POSICIONE("SA1",1,cCliente,"A1_LIMCRED")
		cStatPed := "1"
	Else 
		cStatPed := "4"
		lContinua := .F.
	Endif
	
	If lContinua
		dbSelecTArea("SX6")
		nVlrAberto += M010CalcPV(cCliente)	//Calcula Valor Total - PV
	Endif
	
	If lAltera .And. cPedCred == "S"
		nVlrAberto -= nValPVAnt				//Caso Alteracao, subtrai Valor do titulo antes de ser alterado
	EndIf
	
	If nVlrAberto <= POSICIONE("SA1",1,cCliente,"A1_LIMCRED")
		cStatPed := "1"
	Else 
		cStatPed := "4"
		lContinua := .F.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pedido corrente (esta sendo incluido)                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lContinua .And. cPedCred == "S"
		nVlrAberto += oModel:GetValue("SC5TOTAIS", "TOT_PEDIDO")
		IIF(nVlrAberto <= POSICIONE("SA1",1,cCliente,"A1_LIMCRED"),cStatPed := "1",cStatPed := "4")	
	Endif
Else
	cStatPed := oModel:GetValue("SC5MASTER", "C5_STATUS")
Endif	

Return (cStatPed)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ"±±
±±ºPrograma  |M010CalcCRºAutor  ³Raphael Zampieri    º Data ³  02/28/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula Valor Total de Titulos em aberto no Contas a Receberº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010CalcCR(cCliente)
Local nValor     := 0

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

//Carrega variaveis com a definicao default dos tipos de titulos financeiro - Fluvio
CarTpTit()

dbSelectArea("SE1")
dbSetOrder(10)
SE1->(dbGotop())

SMSeek(xFilial("SE1")+cCliente)

While !Eof() .And. E1_FILIAL == xFilial("SE1") .And. cCliente == E1_PESSOA
     If ValTpEsp(SE1->E1_TIPO, .T.)
          dbSelectArea("SE1")
     Else
          nValor += SE1->E1_SALDO
     EndIf
     dbSkip()
Enddo

Return nValor

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |M010CalcPVºAutor  ³Raphael Zampieri    º Data ³  02/28/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula Valor total dos Pedidos de vendas				      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010CalcPV(cCliente)
Local nValor     := 0
Local cPedCred   := ""
Local aAreaSC5   := SC5->(GetArea())

dbSelectArea("SC5")
dbSetOrder(5)
SC5->(dbGotop())

SMSeek(xFilial("SC5")+cCliente)
cPedCred := Upper(SuperGetMV("MV_PEDCRE"))
If cPedCred == "S"
	While SC5->(!Eof()) .And. SC5->C5_FILIAL == xFilial("SC5") .And. cCliente == SC5->C5_PESSOA
		If (SC5->C5_STATUS == "1" .Or. SC5->C5_STATUS == "4") .And. SC5->C5_TIPO == "1" .And. Empty(SC5->C5_USULCRE) .And. !FVerAVista(SC5->C5_COND)
			nValor += SC5->C5_VALBRUT
		EndIf
		SC5->(dbSkip())
	EndDo
EndIf

RestArea(aAreaSC5)

Return nValor
                             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma| M010Recalc ºAutor  ³Raphael Zampieri    º Data ³  02/28/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Recalculo do pedido de venda para verificar o crédito      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4010Recal(cAlias,cTitle,nOpcx,lRESTexec) 
Local aArea      := GetArea()
Local nValTotal  := 0 
Local cCliente   := SC5->C5_PESSOA
Local nValLim    := 0
Local lFatPar    :=.F.
Local lFatTot    :=.F.
Local lNotFat    :=.F.
Local cStatus    :=""
Local lRet       :=.T.
Local cMensTit   := ""
Local cMensagem  := ""
Default lRESTexec := .F.

If  (SC5->C5_STATUS $ '2|3')
    cMensTit  := "PVSTATUS"
    cMensagem := STR0311 //"Pedido em Aberto, nao processado!"

ElseIf !( VerCredCli(cCliente) )
    cMensTit  := "PVCREDITO"
    cMensagem := STR0312 //"Cliente sem credito, nao processado!"

ElseIf  !(SC5->C5_STATUS == "4" .Or. SC5->C5_TIPO == "1") //Nem Bloqueado e nem Normal
    cMensTit  := "PVTIPO"
    cMensagem := STR0313 //"Pedido não é do tipo normal e nem se encontra bloqueado, nao processado!"

Else

	nValTotal := M010CalcCR(cCliente)
	nValTotal += M010CalcPV(cCliente)	 //Calcula Valor Total - PV	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o Pedido já foi Faturado Parcialmente     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC6")
	dbSetOrder(1)
	SMSeek(xFilial("SC6")+SC5->C5_NUM)
	While !Eof() .And.	SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == SC5->C5_NUM
		
		If SC6->C6_QUANT > SC6->C6_QTDFAT .And. SC6->C6_QTDFAT > 0
			lFatPar:=.T.									
		ElseIf SC6->C6_QUANT == SC6->C6_QTDFAT
			lFatTot:=.T.
		ElseIf SC6->C6_QTDFAT == 0
			lNotFat:=.T.
		EndIf				
										
		dbSelectArea("SC6")								
		dbSkip()
	EndDo
	
	Do Case
		Case lFatPar
			cStatus:="6"
		Case lFatTot .And. !lFatPar .And. !lNotFat
			cStatus:="3"					
		Case lFatTot .And. (!lFatPar .Or. !lNotFat)
			cStatus:="6"
		Case !lFatPar .And. !lFatTot .And. lNotFat
			cStatus:="1"
	End Case

	IF nValTotal <= POSICIONE("SA1",1,cCliente,"A1_LIMCRED")
		RecLock("SC5",.F.)	
		SC5->C5_STATUS := cStatus
		MsUnlock()	
		HELP(2,"PVSTATUS",STR0146,"") //"Pedido em Aberto"
	Else
		RecLock("SC5",.F.)	
		SC5->C5_STATUS := "4" 
		MsUnlock()	
		nValLim := POSICIONE("SA1",1,cCliente,"A1_LIMCRED")
		HELP(2,"CREDITO",STR0114+STR0115+AllTrim(Transform(nValLim,"@E 99,999,999,999.99"))+STR0116+;
      	AllTrim(Transform(nValTotal,"@E 99,999,999,999.99")),STR0117)
	EndIf
	
EndIf

//Mensagem retornado para o REST
If  lRESTexec 
    If  !( Empty(cMensagem) )
        HELP(2,cMensTit,cMensagem,"")
        lRet := .F.
    Else
        SmRestResponse('{"message" : "' + STR0314 + '"}') //"Pedido recalculado com sucesso!"
    EndIf
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010Conpd
Função para alterar a consulta padrão (LOOKUP)
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4010Conpd(cField)           
Local oModel     := FWModelActive()
Local cRet       := "SAL" // Consulta padrão de CLIENTES

If oModel:GetValue("SC5MASTER", "C5_TIPO") $ "2" // Devolução
	cRet       := "SAO" // Consulta padrão de Fornecedores
ElseIf oModel:GetValue("SC5MASTER", "C5_TIPO") $ "4|6|7"
	cRet       := "FEC" // Consulta padrão de Clientes e Fornecedores (Notas de beneficiamento para serviço e manutenção em clientes)
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4010FatN ºAutor  ³Microsiga           º Data ³  19/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para faturar o pedido de venda                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4010FatN()
Local oUser      := SmUserUtil()
Local lFat       :=	oUser:IsAccess(IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",15,16))

If lFat

	If SC5->C5_STATUS == "A"
		   HELP(2,"LIMITDESC",STR0224,STR0140) //"Pedido de venda bloqueado por limite de desconto."###"Verifique com o Administrador do Sistema."
    EndIf  
    // Executa rotina de faturamento				
	M4010FatN2() 
Else
	HELP(2,"SEMACESSO",STR0165,STR0140) //"Acesso bloqueado"###"Verifique com o Administrador do Sistema."
EndIf

// Restaura o grupo de perguntas
Pergunte("M4M010",.F.)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4010FatN2ºAutor  ³Microsiga           º Data ³  19/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para faturar o pedido de venda                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4010FatN2()
Local aAreSF4:={}
Local aItens:={}  
Local aNeg:={} 
Local nCnt:=''
Local aGrvSF2:={},aGrvSD2:={},aGrvSC9:={}, aGrvCalc := {}, aGrvSDE := {}
Local cCodPes:=Space(6), cTipNfs, cSerie:="", cNumero:=""
Local oDlg, oChkUni, oChkMul, olblPes, olblNfs, oChklote
Local lChkUni := .T., lChkMul := .F., lChkLote := .F., lContinua:=.T.
Local lLock:=.F.
Local nRet:=0
Local nOpc:=0
Local cTipo:=""
Local oObjClass
Local aRecnos
Local aValconv := {}
Local nMoedaPv  := SuperGetMV("MV_MOEDAPV")
Local lShowMsg   := .F.					
Local cPessoa    := ""
Local cLock
Local aAuxItens 	:= {}
Local nPos
Local nAuxPos
Local nQtde		:= 0
Local aAreSB2	:= {}

//Private aCols:={}
//Private aHeader:={}
Private aRelImp:=MaFisRelImp("MT100",{"SC5","SC6"})

If !EMPTY(SC5->C5_MOEDAPV)
	nMoedaPv := VAL(SC5->C5_MOEDAPV)
EndIf

DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
DEFINE MSDIALOG oDlg FROM 0,0 TO 180,400 PIXEL TITLE STR0006  //"Faturar"

@ 05,005 TO 065,197 LABEL Iif(SC5->C5_STATUS $ "1/6",STR0120,STR0133)  OF oDlg PIXEL //"Escolha o Tipo do Faturamento" 

//Aparece Pedido posicionado somente para Em aberto e Parcialmente Faturado
If SC5->C5_STATUS $ "1"
	@ 13,010 CHECKBOX oChkUni VAR lChkUni PROMPT STR0121+SC5->C5_NUM SIZE 100,20 PIXEL OF oDlg ; //"Pedido Posicionado: "
		ON CLICK(	oCodPes:lVisible:=.F.,;
					olblPes:lVisible:=.F.,;
					oDlg:Refresh(),;
					lChkMul := !lChkUni,;
					lChkLote:= .F.,; 
					oChklote:Refresh(),;
					oCodPes:lVisible:=lChkMul,;
					olblPes:lVisible:=lChkMul,;
					oChkMul:Refresh())
Else
	lChkMul := .T.
	lChkUni := .F.
EndIf	         		   

@ Iif(SC5->C5_STATUS $ "1",30,21),010 CHECKBOX oChkMul VAR lChkMul PROMPT STR0122 SIZE 100,20 PIXEL OF oDlg ; //"Faturamento Múltiplo/Parcial"
         ON CLICK(	oDlg:Refresh(),;
					Iif(SC5->C5_STATUS $ "1",lChkUni := !lChkMul, lChkUni := .F.),;
					Iif(SC5->C5_STATUS $ "1",oChkUni:Refresh(),lChkMul := .T.),;
					lChkLote := .F.,;
					oChklote:Refresh(),;
					oCodPes:lVisible:=lChkMul,;
					olblPes:lVisible:=lChkMul,;
					oChkMul:Refresh())

@ Iif(SC5->C5_STATUS $ "1",23,14),100 SAY olblPes VAR STR0123 Of oDlg SIZE 150,30 PIXEL //"Cliente: "
@ Iif(SC5->C5_STATUS $ "1",30,21),100 MSGET oCodPes VAR cCodPes F3 "SAL" Picture "@!" Valid !Vazio(cCodPes).And.(ExistCpo("SA1",cCodPes)).And.VldPessoaTp(cCodPes,"C",cTipNfs) .And. GetBasNFS(cCodPes) .And. GetVRetIR(cCodPes) .And. IsInadi(cCodPes,,.T., .F.) SIZE 10, 10 OF oDlg PIXEL HASBUTTON

@ 47,010 CHECKBOX oChklote VAR lChkLote PROMPT STR0262 SIZE 100,20 PIXEL OF oDlg ; //"Faturamento Lote/Simultâneo"
         ON CLICK(	oDlg:Refresh(),;
					lChkMul := .F.,;
					lChkUni := (SC5->C5_STATUS $ "1" .And. !lChkLote),;
					Iif(SC5->C5_STATUS $ "1" .And. (lChkLote .Or. lChkUni),oChkUni:Refresh(),lChkMul := !lChkLote),; 
					oChkMul:Refresh(),;
					oCodPes:lVisible:=lChkMul,;
					olblPes:lVisible:=lChkMul,;
					Iif(ValType(oChkUni)=="O", oChkUni:Refresh(),))

If SC5->C5_STATUS $ "1"
	oCodPes:lVisible:=.F.
	olblPes:lVisible:=.F.
Else
	oCodPes:lVisible:=.T.
	olblPes:lVisible:=.T.
EndIf

DEFINE SBUTTON FROM 75,137 TYPE 2 ACTION ( nOpc:=0, oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 75,167 TYPE 1 ACTION ( nOpc:=1, Iif(lChkMul.And.Vazio(cCodPes),,oDlg:End())) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

If nOpc==1
   
	If lChkLote
	
		If Pergunte("M4M01L", .T.)
			aRecnos := FatLote()
		EndIf
		
		// Restaura as perguntas originais do cliente
		Pergunte("M4M010",.F.)
		lContinua := (ValType(aRecnos) == "A" .And. Len(aRecnos) > 0)
		
		If lContinua

			// Valida se o cliente esta inadimplente no momento do faturamento e bloqueia o pedido.
			nCnt := Len(aRecnos)
			
			lContinua := .F.  		
			While nCnt > 0 
				If aRecnos[nCnt][1]
					SC5->(DbGoTo(aTail(aRecnos[nCnt])))
					
					lShowMsg := cPessoa <> SC5->C5_PESSOA					
					cPessoa  := SC5->C5_PESSOA

					If Empty(SC5->C5_USULCRE) .And. IsInadi(SC5->C5_PESSOA,,lShowMsg)
						Reclock("SC5",.F.)
						C5_STATUS := "9"
						MsUnlock()
						aRecnos[nCnt][1] := .F.
					EndIf
										
					If aRecnos[nCnt][1]
						lContinua := .T.					
					EndIf				
				EndIf
				nCnt--
			EndDo
				
			For nCnt := 1 To Len(aRecnos) 
				If aRecnos[nCnt][1]
					SC5->(DbGoTo(aTail(aRecnos[nCnt])))
					If nMoedaPv !=1 .And. xMoeda(SC5->C5_VALBRUT, nMoedaPv, 1, dDatabase)== 0
						HELP(2, "MOEDAPV", STR0286+Iif(nMoedaPv==2,"Dolar", Iif(nMoedaPv==3, "Peso",Iif(nMoedaPv==4,"Euro","Iene"))), STR0287) //"O Pedido de Venda está na moeda: "###"Cadastre a taxa da moeda em: Cadastro-> Básico->Moeda, para conversão no        faturamento."	
						lContinua := .F.
						Exit 
					EndIf
				EndIf
			Next nCnt
		EndIf
		
		
	ElseIf lChkUni
		If SC5->C5_STATUS == "3"
		   HELP(2,"JAFATURADO",STR0046,STR0012) //"Este pedido ja foi faturado."###"Verifique o pedido selecionado ou exclua o Documento de Saida referente a este pedido."
		   lContinua := .F.
		ElseIf SC5->C5_STATUS == "2"
		   HELP(2,"PVENCERRADO",STR0047,STR0014) //"Este pedido foi encerrado manualmente."###"Verifique o pedido selecionado."
		   lContinua := .F.
		ElseIf SC5->C5_STATUS == "4" .And. cPaisLoc != "BRA"
		   HELP(2,"PVCLASSIF",STR0051+cNomeDoc+STR0052,STR0053) //"Ja foi gerado(a) "+cNomeDoc+" para este pedido de venda."###"A geracao da nota fiscal deve ser feita pela opcao Documento de Saida"   
		   lContinua := .F.
		ElseIf ! ValDataEst("SD2", dDataBase(), "")  //Verificar data de emissao da NF
		   lContinua := .F. 
		ElseIf SC5->C5_STATUS == "9"
			HELP(2,"PVBLOQUEADO",STR0209,STR0210) //"Este pedido está bloqueado."###"Para faturar este pedido, ele deverá ser liberado."		
			lContinua := .F. 		
		EndIf  
		
		// Valida se o cliente esta inadimplente no momento do faturamento e bloqueia o pedido.
		If lContinua .And. Empty(SC5->C5_USULCRE) .And. IsInadi(SC5->C5_PESSOA,,.T.)
			Reclock("SC5",.F.)
			C5_STATUS := "9"
			MsUnlock()
			lContinua := .F. 		
		EndIf
		
		If lContinua //.And. FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			
			dbSelectArea("SC6")
			SC6->(dbSetOrder(1))  
			SC6->(SmSeek(xFilial("SC6")+SC5->C5_NUM))						
			dbSelectArea("SF4")
			aAreSF4:=GetArea()
			
			While SC6->(! Eof() .And. SC6->C6_NUM == SC5->C5_NUM .And. SC6->C6_FILIAL == xFilial("SC5"))
				/*/ Validação para quando o produto for inserido mais de uma vez no pedido - Jefferson Dias - 28/12/16 /*/
				If Len(aItens) > 0 .And. (nPos := AScan(aItens, {|x| x[1] == SC6->C6_CODPROD})) != 0 .And. aItens[nPos, 5] == SC6->C6_LOTE .And. aItens[nPos, 3] == SC6->C6_LOCAL//Se o produto já existe em aItens
					SF4->(dbSetOrder(1))
					SF4->(MsSeek(xFilial("SF4")+aItens[nPos,4]))
					If SF4->F4_ESTOQUE == "1"
						SF4->(MsSeek(xFilial("SF4")+SC6->C6_TES))
						If SF4->F4_ESTOQUE == "1"
							If Len(aAuxItens) == 0 .Or. (nAuxPos := AScan(aAuxItens, {|x| x[1] == SC6->C6_CODPROD})) == 0 //Se o produto ainda não foi inserido no aAuxItens
								Aadd(aAuxItens, {SC6->C6_CODPROD, SC6->C6_QUANT + aItens[nPos, 2], SC6->C6_LOCAL, SC6->C6_TES, SC6->C6_LOTE})
							Else
								aAuxItens[nAuxPos, 2] += SC6->C6_QUANT
							EndIf
						EndIf
					EndIf
				EndIf
				Aadd(aItens, {SC6->C6_CODPROD, SC6->C6_QUANT, SC6->C6_LOCAL, SC6->C6_TES, SC6->C6_LOTE})
			  	SC6->(dbSkip())
			EndDo
			
			RestArea(aAreSF4)
			dbSelectArea("SF4")
			aAreSF4:=GetArea()
			dbSelectArea("SB2")
			aAreSB2:=GetArea()
			For nCnt := 1 To Len(aItens)
				SF4->( dbSetOrder(1) )
				SF4->(MsSeek(xFilial("SF4")+aItens[nCnt,4]))
				
				SB2->( dbSetOrder(1) )
				SB2->(MsSeek(xFilial("SB2")+aItens[nCnt,1]+aItens[nCnt,3]+aItens[nCnt,5]))
				
				/*/ Validação para quando o produto for inserido mais de uma vez no pedido - Jefferson Dias - 28/12/16 /*/
				nAuxPos	:= 0
				nQtde		:= 0
				If Len(aAuxItens) > 0
					nQtde := IIf((nAuxPos := AScan(aAuxItens, {|x| x[1] == aItens[nCnt,1]})) != 0 .And. aAuxItens[nAuxPos,5] == aItens[nCnt,5] .And. aAuxItens[nAuxPos,3] == aItens[nCnt,3],aAuxItens[nAuxPos,2],0)
				EndIf
				If (aItens[nCnt,2] > (SB2->B2_QATU - SB2->B2_SALOS) .Or. nQtde > (SB2->B2_QATU - SB2->B2_SALOS)) .And. SF4->F4_ESTOQUE == "1"
				   Aadd (aNeg,{aItens[nCnt,1],aItens[nCnt,2],aItens[nCnt,3]})
				EndIf
			Next nCnt
			
			RestArea(aAreSF4)
			RestArea(aAreSB2)
			
			If Len(aNeg) > 0 .AND. SuperGetMV("MV_ESTNEG")== "2"
				If lIsJob
					HELP(2,"ESTNEG",STR0104,STR0329) //"Não é possível realizar a operação pois o estoque ficará negativo."###"Verifique os itens e suas quantidades."
				Else
					HELP(2,"ESTNEG",STR0104,STR0105) // "Não é possível realizar a operação pois o estoque ficará negativo."###"Para resolver o problema, altere o      parâmetro MV_ESTNEG ou contate o
				EndIf    
			    lContinua := .F.
			Else
			    lContinua := .T.
			EndIf
		EndIf
			      
		If SC5->C5_STATUS == "4" .And. cPaisLoc == "BRA"
		   HELP(2,"PVBLOQUEADO",STR0107,STR0108) //"Este pedido está bloqueado."###"Para faturar este pedido, ele deverá ser liberado."
		   lContinua := .F.
		EndIf
				
			
		If nMoedaPv !=1 .And. xMoeda(SC5->C5_VALBRUT, nMoedaPv, 1, dDatabase)== 0
			HELP(2, "MOEDAPV", STR0286+Iif(nMoedaPv==2,"Dolar", Iif(nMoedaPv==3, "Peso",Iif(nMoedaPv==4,"Euro","Iene"))), STR0287) //"O Pedido de Venda está na moeda: "###"Cadastre a taxa da moeda em: Cadastro-> Básico->Moeda, para conversão no        faturamento."	
			lContinua := .F. 
		EndIf
		
		//Titulo (s) com valor (es) zerado (s) para este Pedido de Venda
		DbSelectArea("SEA")
		SEA->(dbSetOrder(1))
		If SEA->(SMSeek(xFilial("SEA")+SC5->C5_NUM))
		 
		 	While SEA->(!eof()) .and. SEA->EA_FILIAL == xFilial("SEA") .and. SEA->EA_NUM == SC5->C5_NUM
		  		If Empty(SEA->EA_VALOR) 
					HELP(2,"TITULOZERADO",STR0204,STR0205)//"Titulo (s) com valor (es) zerado (s) para este Pedido de Venda"###"Verifique o (s) Titulo (s) para este Pedido de Venda"		
					lContinua:= .F.
					Exit
				EndIf 
				//verifica se a moeda está zerada
				If Empty(SEA->EA_MOEDA) 
					HELP(2,"MOEDAZERADA",STR0227,STR0228)//"O Título não está preenchido com nenhuma moeda."#"Altere o Pedido e Insira a moeda"
					lContinua:= .F.
					Exit
				EndIf 
		  		SEA->(dbSkip())
			EndDo		
		EndIf

	EndIf
	
	
	If lContinua
		//Chama tela de Documento de Saída diretamente
		If !lChkMul
			If lChkLote
				If SmallNumLK(@cSerie,@cNumero,,,.T.) == 1
					oObjClass := FISProgress():New()
					oObjClass:cCaption	:=	STR0241

					IF lContinua
						oObjClass:bFuncProc	:=	{|| Faturar(@oObjClass, @aRecnos, cSerie, cNumero, .F.) }
						oObjClass:Activate(.T.)
					EndIf
				EndIf
			Else //Faturamento Posicionado
				cLock := "FATPEDIDO."+SC5->C5_PESSOA
				If !SmWaitLock(cLock, STR0295)
					SmHelp(2,"FATURAMENTO", STR0293, STR0294)
				ElseIf !(SC5->C5_STATUS $ "16")
					SmHelp(2,"FATURAMENTO", STR0296+SC5->C5_NUM+STR0297, STR0298)
				Else
					oObjClass := FISProgress():New()
					oObjClass:cCaption	:=	STR0241
					oObjClass:bFuncProc	:=	{|| Faturar(@oObjClass,/*aRecnos*/, "   ", cNumero) }
					oObjClass:Activate(.T.)
					UnLockByName(cLock, .T.)
				EndIf
			EndIf

		Else
			If SC5->C5_STATUS == "6" .And. !lChkMul
				MsgInfo( STR0163 ) 		//"Pedido faturado parcial, chamando rotina de faturamento parcial."
				cCodPes := SC5->C5_PESSOA
			EndIf
			cLock := "FATPEDIDO."+cCodPes
			If nMoedaPv !=1 .And. xMoeda(SC5->C5_VALBRUT, nMoedaPv, 1, dDatabase)== 0
				HELP(2, "MOEDAPV", STR0286+Iif(nMoedaPv==2,"Dolar", Iif(nMoedaPv==3, "Peso",Iif(nMoedaPv==4,"Euro","Iene"))), STR0287) //"O Pedido de Venda está na moeda: "###"Cadastre a taxa da moeda em: Cadastro-> Básico->Moeda, para conversão no        faturamento."	
				lContinua:= .F.
			ElseIf !SmWaitLock(cLock, STR0295)
				SmHelp(2,"FATURAMENTO", STR0293, STR0294)
			Else
				SM4M090(cCodPes,"1")
				UnLockByName(cLock, .T.)
			EndIf
		EndIf
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDadNFS   ºAutor  ³Microsiga           º Data ³  26/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava arrays para levar no Documento de Saída              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDadNFS(cNumPed,aGrvSF2,aGrvSD2,aGrvSC9,aGrvCalc,aGrvSDE)
Local aAreSC6		:= {}
Local aAreSEA		:= SEA->(GetArea())
Local aAreSF4		:= SF4->(GetArea())
Local aAreSB1		:= SB1->(GetArea())
Local aItem         := {}
Local cCatFin		:= ""
Local nItem			:= 0
Local nValIte		:= 0
Local nValTot		:= 0
Local nBPis 		:= 0
Local nBCofins   	:= 0
Local nBCSLL     	:= 0
Local nAliqCSLL  	:= 0
Local nI         	:= 0
Local nValBasAux	:= 0  
Local nValAbat   	:= SuperGetMV("MV_VL10925", .F.,5000) // *** WILSON  -- CRIAR PARAMETRO
Local nValRetIR  	:= SuperGetMV("MV_VLRETIR",.F.,10) // ***WILSON
Local nBaseIR    	:= 0
Local nAliqIR    	:= 0
Local nValIR     	:= 0
Local nDif			:= 0
Local nAliqRCSLL	:= 0
Local lAliqRed	:= SuperGetMV("MV_ALIQRED")
Local cMoeda	 	:= "1"
Local cChaveSDE   := ""
Local nMoedaPv      := SuperGetMV("MV_MOEDAPV")

If !EMPTY(SC5->C5_MOEDAPV)
	nMoedaPv := VAL(SC5->C5_MOEDAPV)
EndIf

GetBasNFS(SC5->C5_PESSOA)
GetVRetIR(SC5->C5_PESSOA)  

SEA->(dbSetOrder(1))
If SEA->(SMSeek(xFilial("SEA")+cNumPed))
	cCatFin := SEA->EA_CODCAT
	cMoeda	:= SEA->EA_MOEDA
EndIf

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SB1")
dbSetOrder(1)

dbSelectArea("SC6")
aAreSC6:=GetArea()

dbSetOrder(1)
SMSeek(xFilial("SC6")+cNumPed)

While !Eof() .And.	SC6->C6_FILIAL == xFilial("SC6") .And. ;
                    SC6->C6_NUM == cNumPed

	//If SC6->C6_QUANT-SC6->C6_QTDFAT > 0
	If SC6->C6_QUANT-SC6->C6_QTDFAT > 0 .OR. (SC5->C5_TIPO $ "3|6|7")
		nItem++
		nValIte:=Round(Round((SC6->C6_QUANT-SC6->C6_QTDFAT),4)*SC6->C6_PRCUNI,2)
		nValTot+=nValIte   
			
		// *** WILSON
		nBaseIr    := SC6->C6_BASEIRR
		nBCofins   := SC6->C6_BASECOF
		nBPis      := SC6->C6_BASEPIS
		nBCSLL     := SC6->C6_BASECSL
		nAliqCSLL  := 0
		
		If SB1->( SMSeek(xFilial("SB1")+SC6->C6_CODPROD))
			nAliqCSLL := SB1->B1_PCSLL
			
			If lAliqRed
				nAliqRCSLL := SB1->B1_REDCSLL
			EndIf
			
			If Empty(nAliqCSLL)
				nAliqCSLL := SuperGetMV("MV_ALIQCSL")
			EndIf

			nAliqIR   := SB1->B1_PIRRF
			If Empty(nAliqIR)
				nAliqIR  := SuperGetMV("MV_ALIQIRR")
			EndIf

		EndIf

		If 	SF4->( SMSeek(xFilial("SF4")+SC6->C6_TES)) 
			If SF4->F4_PISCOF == "3" .AND. SF4->F4_RETCOF != '1' .AND. SF4->F4_RETPIS != '1'
				If nBCofins == 0
					nBCofins  := nValIte
				EndIf
				If nBPis == 0
					nBPis  := nValIte
				EndIf
			ElseIf SF4->F4_PISCOF == "2" .AND. SF4->F4_RETCOF != '1'
				If nBCofins == 0
					nBCofins  := nValIte
				EndIf
			ElseIf SF4->F4_PISCOF == "1" .AND. SF4->F4_RETPIS != '1'
				If nBPis == 0
					nBPis  := nValIte
				EndIf
			EndIf
			If SF4->F4_CALCCSL == '1' .AND. SF4->F4_RETCSL != '1'
				If nBCSLL == 0
					nBCSLL := nValIte
				EndIf
			EndIf
			If	SF4->F4_RETPIS == '1' .and.	SF4->F4_RETCOF == '1' .and. SF4->F4_RETCSL == '1'
				If SC6->C6_BASECOF == 0 
					nBCofins   := nValIte
				EndIf
	
				If SC6->C6_BASEPIS == 0
					nBPis      := nValIte
				EndIf
	
				If SC6->C6_BASECSL == 0
					nBCSLL     := nValIte
				EndIf
	
				If SF4->F4_TIPO == "2"
					If Len(aNFBasRet) > 0
						nValBasAux := 0  
	
						For nI := 1 to Len(aNFBasRet)
							If !Empty(aNFBasRet[nI][8])
								nValBasAux += aNFBasRet[nI][5]
							EndIf
						Next nI 
						
						If 	nValBasAux >= nValAbat .or.;
							(Len(aNFBasRet) > 0 .and. aNFBasRet[1][9] > 0  .and. aNFBasRet[1][9] <> nItem)
							nValAbat := 0
						EndIf
						
						For nI := 1 to Len(aNFBasRet)
							If Empty(aNFBasRet[nI][8])
								If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
									nBCofins += aNFBasRet[nI][5] // COFINS
									nBCSLL += aNFBasRet[nI][6] // CSLL
									nBPis += aNFBasRet[nI][4] // PIS
								EndIf
							EndIf
						Next nI				
					EndIf
				Else
					nValAbat := 0			
				EndIf
			EndIf
					
			If  SF4->F4_ISS == "1" .and. SF4->F4_PISCOF $ "1|2|3" .and. SF4->F4_RETCOF == "1";
				.and. SF4->F4_RETPIS == "1" .and. SF4->F4_RETCSL == "1" .and. nValAbat > nBCofins;
				.and. nValAbat > nBPis .and. nValAbat > nBCSLL
				nBCofins := 0 // COFINS
				nBPis    := 0 // PIS
				nBCSLL   := 0 // CSLL
			Else
				If Len(aNFBasRet) > 0 
					For nI := 1 to Len(aNFBasRet)
						If Empty(aNFBasRet[nI][8])
							If aNFBasRet[nI][9] == 0  .Or. aNFBasRet[nI][9] == nItem
								aNFBasRet[nI][7] := .T.
								aNFBasRet[nI][9] := nItem
							EndIf
						EndIf
					Next nI
				EndIf
			EndIf    
				
			If	SF4->F4_CALCIRR == '1'
				nValIR     := IIF( (SC6->C6_ALIQIRR > 0 .and. nBaseIR > 0), IIF(nBaseIR == SC6->C6_BASEIRR, SC6->C6_VALIRRF,((SC6->C6_ALIQIRR * nBaseIR) / 100)), 0)
				If	SF4->F4_RETIRR == '1'
					If SC6->C6_BASEIRR == 0 
						nBaseIR   := nValIte
					EndIf								
	  							
					For nI := 1 to Len(aNFVRetIR)
						If Empty(aNFVRetIR[nI][5])
							nValIR   += aNFVRetIR[nI][4] // Val IRRF
							nBaseIR  += aNFVRetIR[nI][6] // Base IRRF
						EndIf
					Next nI
					
					If nValIR >= nValRetIR
						If Len(aNFVRetIR) > 0 
							For nI := 1 to Len(aNFVRetIR)
								aNFVRetIR[nI][5] := .T.
							Next nI
						EndIf
					Else
		  				nValIR  := 0
					EndIf
				EndIf
			EndIf
		EndIf

		nValCSLL   := IIF( (nAliqCSLL > 0 .and. nBCSLL > 0) ,IIF(nBCSLL == SC6->C6_BASECSL,SC6->C6_VALCSLL, ((nAliqCSLL * nBCSLL) / 100)) , 0)			
		nValCofins := IIF( (SC6->C6_ALIQCOF > 0 .and. nBCofins > 0),IIF(nBCofins == SC6->C6_BASECOF,SC6->C6_VALCOF, ((SC6->C6_ALIQCOF * nBCofins) / 100)), 0)
		nValPIS    := IIF( (SC6->C6_ALIQPIS > 0 .and. nBPis > 0), IIF(nBPis == SC6->C6_BASEPIS, SC6->C6_VALPIS,((SC6->C6_ALIQPIS * nBPis) / 100)), 0)
		
		If SF4->F4_RETCOF == "1"
			nValTot -= nValCofins
		EndIf

		If SF4->F4_RETPIS == "1"
			nValTot -= nValPIS
		EndIf

		If SF4->F4_RETCSL == "1"
			If	lAliqRed .AND. nAliqRCSLL <> 0
				nValTot -=	ROUND(((nAliqRCSLL * nBCSLL) / 100),2)
			Else
				nValTot -= nValCSLL
			EndIf
		EndIf
		    
		//--------------------------------------------------------------------------------------
		//Correção da diferença no total que ocorre quando se converte uma moeda. 
		//Para que passe pela verificação o preço unitário * quantidade deve ser igual ao total
		//--------------------------------------------------------------------------------------
		If nMoedaPv <> 1 .And. !(SC5->C5_TIPO$'3|6|7')
			nDif := (NoRound(Round(SC6->C6_QUANT-SC6->C6_QTDFAT,4)*SmMoedaPV("C6_PRCUNI"),2)-SmMoedaPV("D2_TOTAL", nValIte)) * (-1) / SC6->C6_QUANT-SC6->C6_QTDFAT
		EndIf
		
		aItem := {}
		aAdd(aItem,{"D2_ITEM",		STRZero(nItem,3)})															//[1]
		aAdd(aItem,{"D2_CODPROD",	SC6->C6_CODPROD})															//[2]
		aAdd(aItem,{"D2_CODUM",		SC6->C6_CODUM})																//[3]
		aAdd(aItem,{"D2_QUANT",		SC6->C6_QUANT-SC6->C6_QTDFAT})												//[4]
		aAdd(aItem,{"D2_PRCUNI",	SmMoedaPV("C6_PRCUNI") + nDif})													//[5]		
		aAdd(aItem,{"D2_TOTAL",		SmMoedaPV("D2_TOTAL", IIF(SC5->C5_TIPO$'3|6|7',SC6->C6_PRCUNI,nValIte))})				//[6]
		aAdd(aItem,{"D2_CODCAT",	SC6->C6_CODCAT})															//[7]
		aAdd(aItem,{"D2_VALIPI",	SmMoedaPV("C6_VALIPI")})															//[8]
		aAdd(aItem,{"D2_VALICM",	SmMoedaPV("C6_VALICM")})															//[9]
		aAdd(aItem,{"D2_OPER",		SC6->C6_OPER })                         									//[10] TES Intelignete
		aAdd(aItem,{"D2_TES",		SC6->C6_TES})																//[11]
		aAdd(aItem,{"D2_CFOP",		SC6->C6_CFOP}) 																//[12]
		aAdd(aItem,{"D2_DESCONT",	SC6->C6_DESCONT})															//[13]
		aAdd(aItem,{"D2_VALDESC",	SmMoedaPV("C6_VALDESC")})															//[14]
		aAdd(aItem,{"D2_IPI",		SC6->C6_IPI})																//[15]
		aAdd(aItem,{"D2_PICM",		SC6->C6_PICM})																//[16]
		aAdd(aItem,{"D2_BASEIPI",	SmMoedaPV("C6_BASEIPI")})															//[17]
		aAdd(aItem,{"D2_BASEICM",	SmMoedaPV("C6_BASEICM")})															//[18]
		aAdd(aItem,{"D2_LOCAL",		_sald("LOCAL")}) 															//[19] 
		aAdd(aItem,{"D2_BRICMS",	SmMoedaPV("C6_BRICMS")})															//[20] 
		aAdd(aItem,{"D2_ICMSRET",	SmMoedaPV("C6_ICMSRET")})															//[21]
		aAdd(aItem,{"D2_BASEISS",	SmMoedaPV("C6_BASEISS")})															//[22]
		aAdd(aItem,{"D2_ALIQISS",	SC6->C6_ALIQISS})															//[23]    
		aAdd(aItem,{"D2_VALISS",	SmMoedaPV("C6_VALISS")})															//[24]
		aAdd(aItem,{"D2_VALCMP",	SmMoedaPV("C6_VALCMP")})															//[25]						
		aAdd(aItem,{"D2_CLASFIS",	SC6->C6_CLASFIS})															//[29]
		//esquemaço
		aAdd(aItem,{"D2_IDENTB6",	SC6->C6_IDENTB6})															//[30] 
		aAdd(aItem,{"D2_LOTE",		_sald("LOTE")}) 																//[31] Lote
		aAdd(aItem,{"D2_DTVALID",	_sald("VALIDADE")})															//[32] Data Validade do lote.
		aAdd(aItem,{"D2_DTFABRI",	_sald("FABRICA")})															//[33]					
		aAdd(aItem,{"D2_DESCRI",	SC6->C6_DESCRI})															//[34] Descrição
		aAdd(aItem,{"D2_BASEIRR",	SmMoedaPV("C6_BASEIRR", nBaseIR)})//SC6->C6_BASEIRR)												    //[35] Base do IRRF					
		aAdd(aItem,{"D2_VALIRRF",	SmMoedaPV("C6_VALIRRF", nValIR)})//SC6->C6_VALIRRF)													//[36] Valor do IRRF
		aAdd(aItem,{"D2_BASEINS",	SmMoedaPV("C6_BASEINS")})															//[37] Base do INSS
		aAdd(aItem,{"D2_VALINS",	SmMoedaPV("C6_VALINS")})															//[38] Valor do INSS
		aAdd(aItem,{"D2_BASECSL",	SmMoedaPV("D2_BASECSL", nBCSLL)})																	//[39] Base do CSLL
		aAdd(aItem,{"D2_VALCSL",	SmMoedaPV("D2_VALCSLL", nValCSLL)})																	//[40] Valor do CSLL
		aAdd(aItem,{"D2_BASECOF",	SmMoedaPV("D2_BASECOF", nBCofins)})																	//[41]
		aAdd(aItem,{"D2_ALIQCOF",	SC6->C6_ALIQCOF})															//[42]
		aAdd(aItem,{"D2_VALCOF",	SmMoedaPV("D2_VALCOF", nValCofins)})                                                                //[43] 
		aAdd(aItem,{"D2_BASEPIS",	SmMoedaPV("D2_BASEPIS", nBPis)})																		//[44]
		aAdd(aItem,{"D2_ALIQPIS",	SC6->C6_ALIQPIS})															//[45]
		aAdd(aItem,{"D2_VALPIS",	SmMoedaPV("D2_VALPIS", nValPIS)})                                                                   //[46]
		aAdd(aItem,{"D2_PERFUN",	SC6->C6_PERFUN})															//[47]
		aAdd(aItem,{"D2_CONTSOC",	SmMoedaPV("C6_CONTSOC")})                         									//[48]
		aAdd(aItem,{"D2_ALIQIRR",	SC6->C6_ALIQIRR})                         									//[49]
		aAdd(aItem,{"D2_COMISS",	SC6->C6_COMISS})                                      						//[50] Percentual de comissão sobre o produto.	
		aAdd(aItem,{"D2_RGCOMIS",	SC6->C6_RGCOMIS})                                   						//[51] Percentual da Regra de Comissão sobre o produto
		aAdd(aItem,{"D2_VALICSN",	SmMoedaPV("C6_VALICSN")})                         									//[52] Valor do ICMS para empresa optantes pelo simples nacional
		aAdd(aItem,{"D2_BASICSN",	SmMoedaPV("C6_BASICSN")})                         									//[53] Base do ICMS para empresa optantes pelo simples nacional
		aAdd(aItem,{"D2_CSOSN ",	SC6->C6_CSOSN })                         									//[54] CSOSN
		aAdd(aItem,{"D2_PEDCLI",	SC6->C6_PEDCLI })                        									//[55] PEDCLI
		aAdd(aItem,{"D2_ITPEDCL",	SC6->C6_ITPEDCL })                         									//[56] ITPEDCL
		aAdd(aItem,{"D2_DRAWEX",	SC6->C6_DRAWEX })                                                               //[59] Drawback
		aAdd(aItem,{"D2_REFNFE",	SC6->C6_REFNFE })																		//[60]
		aAdd(aItem,{"D2_NRE",	SC6->C6_NRE })																		//[61]
		aAdd(aItem,{"D2_QUANEXP",	SC6->C6_QUANEXP})																	//[62]
		aAdd(aItem,{"D2_NUMPED",	SC6->C6_NUM })                                                             //[63] Número do pedido de venda
		aAdd(aItem,{"D2_ITEMPV",	SC6->C6_ITEM })                                                               //[64] Ítem do pedido de venda
		aAdd(aItem,{"D2_NFORI",		SC6->C6_NFORI})																//[65] doc origem
		aAdd(aItem,{"D2_SERIORI",	SC6->C6_SERIORI})															//[66] serie origem
		aAdd(aItem,{"D2_ITEMORI",	SC6->C6_ITEMORI})															//[67] item origem	 
		aAdd(aItem,{"D2_RECOPI",	SC6->C6_RECOPI })                                                               //[68] Drawback
		
		cChaveSDE := xFilial("SDE")+SC5->C5_NUM+Space(6)+SC5->C5_PESSOA+SC5->C5_TIPO+DToS(SC5->C5_EMISSAO)+SC6->C6_ITEM+"SM4M010   "+Iif(Len(Alltrim(xFilial("SC5"))) == 4,xFilial("SC5"),"")
		SDE->(DbSetOrder(3))
		If SDE->(SMSeek(cChaveSDE))
			Aadd(aGrvSDE,{SC6->C6_ITEM,CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,3)})		
		EndIf
		
		AADD(aGrvSD2,	aItem)
		
		AADD(aGrvSC9,{	SC6->C6_NUM,;
						SC6->C6_ITEM,;
						SC6->C6_CODPROD,;
						SC6->C6_QUANT-SC6->C6_QTDFAT,;
						Iif(nMoedaPv==1,"", nMoedaPv),;
						Iif(nMoedaPv==1,"", SmVertaxa(dDatabase));
						})
		
		AADD(aGrvCalc,{IIF(!Empty(SC6->C6_DESCALC),.T.,.F.),;
						  SC6->C6_DESCALC	})
								
						
	EndIf					
						
	dbSelectArea("SC6")
	dbSkip()
EndDo

AADD(aGrvSF2, {"F2_TIPO", 		SC5->C5_TIPO})		//[1]
AADD(aGrvSF2, {"F2_PESSOA", 	SC5->C5_PESSOA})  	//[2]
AADD(aGrvSF2, {"FIN_COND", 		SC5->C5_COND})		//[3]
AADD(aGrvSF2, {"F2_TRANSP", 	SC5->C5_TRANSP})	//[4]
AADD(aGrvSF2, {"FIN_CODCAT", 	cCatFin})		//[5]
AADD(aGrvSF2, {"F2_TPFRETE", 	SC5->C5_TPFRETE})	//[6]
AADD(aGrvSF2, {"F2_QTDVOL", 	SC5->C5_QTDVOL})	//[7]
AADD(aGrvSF2, {"F2_PESBRUT", 	SC5->C5_PESBRUT})	//[8]
AADD(aGrvSF2, {"F2_PESLIQ", 	SC5->C5_PESLIQ})	//[9]
AADD(aGrvSF2, {"F2_VEND1", 		SC5->C5_VEND1})		//[13]
AADD(aGrvSF2, {"F2_COMIS1", 	SC5->C5_COMIS1})	//[12]
AADD(aGrvSF2, {"F2_TABELA", 	SC5->C5_TABELA})	//[15]
AADD(aGrvSF2, {"F2_MENNOTA", 	SC5->C5_MENNOTA})	//[16]
AADD(aGrvSF2, {"F2_ESPVOL", 	SC5->C5_ESPVOL})	//[17]
AADD(aGrvSF2, {"F2_MARCA", 		SC5->C5_MARCA})		//[18]
AADD(aGrvSF2, {"F2_PEDCLI", 	SC5->C5_PEDCLI})	//[19]
AADD(aGrvSF2, {"F2_ESPECIE", 	SC5->C5_ESPECIE})	//[23]
AADD(aGrvSF2, {"F2_LANPAD", 	SC5->C5_LANPAD})	//[24]
AADD(aGrvSF2, {"F2_MENPAD1", 	SC5->C5_MENPAD1})	//[25]
AADD(aGrvSF2, {"F2_MENPAD2", 	SC5->C5_MENPAD2})	//[26]
AADD(aGrvSF2, {"F2_MENPAD3", 	SC5->C5_MENPAD3})	//[27]
AADD(aGrvSF2, {"F2_MENPAD4", 	SC5->C5_MENPAD4})	//[28]
AADD(aGrvSF2, {"F2_MENPAD5",	SC5->C5_MENPAD5})	//[29]
AADD(aGrvSF2, {"F2_CODANTT", 	SC5->C5_CODANTT})	//[30]
AADD(aGrvSF2, {"F2_PLACA", 		SC5->C5_PLACA})		//[31]
AADD(aGrvSF2, {"F2_UFPLACA", 	SC5->C5_UFPLACA})	//[32]
AADD(aGrvSF2, {"F2_PEMISS1", 	SC5->C5_PEMISS1})	//[33]
AADD(aGrvSF2, {"F2_PBAIXA1", 	SC5->C5_PBAIXA1})	//[34]
AADD(aGrvSF2, {"F2_COMIS2", 	SC5->C5_COMIS2})	//[35]
AADD(aGrvSF2, {"F2_VEND2", 		SC5->C5_VEND2})		//[36]
AADD(aGrvSF2, {"F2_PEMISS2", 	SC5->C5_PEMISS2})	//[37]
AADD(aGrvSF2, {"F2_PBAIXA2", 	SC5->C5_PBAIXA2})	//[38]
AADD(aGrvSF2, {"F2_COMIS3", 	SC5->C5_COMIS3})	//[39]
AADD(aGrvSF2, {"F2_VEND3", 		SC5->C5_VEND3})		//[40]
AADD(aGrvSF2, {"F2_PEMISS3", 	SC5->C5_PEMISS3})	//[41]
AADD(aGrvSF2, {"F2_PBAIXA3", 	SC5->C5_PBAIXA3})	//[42]
AADD(aGrvSF2, {"DES_FRETE", 	SmMoedaPV("C5_FRETE")})		//[43]
AADD(aGrvSF2, {"DES_DESPES", 	SmMoedaPV("C5_DESPESA")})       //[44]
AADD(aGrvSF2, {"DES_VALDES", 	SmMoedaPV("C5_VALDESC")})       //[45]
AADD(aGrvSF2, {"F2_CONTSOC", 	SC5->C5_CONTSOC})   	//[46]  	                   			
AADD(aGrvSF2, {"F2_COMCLI", 	SC5->C5_COMCLI})   	//[47] Percentual de comissão sobre o cliente.
AADD(aGrvSF2, {"F2_DTSAIDA", 	SC5->C5_DTSAIDA})   	//[48] Data da saída 	                   		
AADD(aGrvSF2, {"F2_HRSAIDA", 	SC5->C5_HRSAIDA})   	//[49] Hora da saída 	                   		
AADD(aGrvSF2, {"F2_MUNPRES", 	SC5->C5_MUNPRES})	//[50] Codigo do Municipio Prestacao
AADD(aGrvSF2, {"F2_DESCMUN", 	SC5->C5_DESCMUN})	//[51] Descricao do Municipio Prestacao
AADD(aGrvSF2, {"FIN_MOEDA", 	cMoeda})		//[52] Codigo da Moeda utilizada no pedido de venda
AADD(aGrvSF2, {"F2_UFEMB" , 	SC5->C5_UFEMB})		//[53] Uf de embarque
AADD(aGrvSF2, {"F2_XLOCEMB", 	SC5->C5_XLOCEMB})	//[54] Local de embarque
AADD(aGrvSF2, {"F2_DESCPES", 	POSICIONE("SA1",1,SC5->C5_PESSOA, "A1_NOME")})	//[55] Nome da Pessoa
AADD(aGrvSF2, {"F2_NUMVOL", 	SC5->C5_NUMVOL})	//[56] Numeração dos volumes transportados
AADD(aGrvSF2, {"F2_ENDALT", 	SC5->C5_ENDALT})	//[57] Endereço alternativo
If !Empty(SC5->C5_UFDEST)
	AADD(aGrvSF2, {"F2_EST", 		SC5->C5_UFDEST})	//[58] UF do destinatário (usado só com UF de ambulante)
EndIf  
AADD(aGrvSF2, {"F2_CODOBRA", 	SC5->C5_CODOBRA})	//[59] Código da obra
AADD(aGrvSF2, {"F2_CODART" , 	SC5->C5_CODART })	//[60] Cod Art
AADD(aGrvSF2, {"F2_INDPRES" , 	SC5->C5_INDPRES})	//[60] Indicação de presença do comprador.
AADD(aGrvSF2, {"F2_RECISS", 	SC5->C5_RECISS})	//[62] Recolhe ou não ISS
AADD(aGrvSF2, {"DES_OUTDES", 	SmMoedaPV("C5_OUTDESP")})	//[63] Valor de despesas não incidentes na base de calculo.
AADD(aGrvSF2, {"F2_REFNFE", 	SC5->C5_REFNFE})	//[64] Recolhe ou não ISS
AADD(aGrvSF2, {"FIN_FORMA",		SC5->C5_FORMAPG})	//[65] Forma de pagamento
AADD(aGrvSF2, {"DES_SEGURO",	SmMoedaPV("C5_SEGURO")})	//[66] Valor do Seguro
AADD(aGrvSF2, {"F2_RECOPI", 	SC5->C5_RECOPI})	//[67] RECOPI

RestArea(aAreSB1)
RestArea(aAreSF4)
RestArea(aAreSC6)
RestArea(aAreSEA)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M010RateºAutor  ³Fluvio              º Data ³  06/25/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rateio dos itens da Pedido de Venda.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM4M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M010Rate(oView)
Local cStrChave  := ""
Local oModel     := oView:GetModel()
Local nOperation := oModel:GetOperation()
Local lAltera    := (nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE)
Local cOrigem 	:= "SM4M010"


Private aCols    := {}
Private aHeader  := {}
Private N		 := 0
Private aRotina  := MenuDef()

//---------------------------------------------------
//Verifica a existencia das variáveis de rateio
//adicionado para prever a possibilidade de ativação
//do cadastro de pedido de venda por outra rotina
//---------------------------------------------------
If(Type("aHeadSDE")=="U" .Or. Type("aColsSDE")=="U")
	aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
	aColsSDE := {}
	cOrigem := "SM4M010"
EndIf

cStrChave  := 	oModel:GetValue("SC5MASTER", "C5_NUM")+"/"+;
				oModel:GetValue("SC5MASTER", "C5_PESSOA")+"/"+;
				DTOC(oModel:GetValue("SC5MASTER", "C5_EMISSAO"))

aCols   := oModel:GetModel( "SC6DETAIL" ):aCols
aHeader := oModel:GetModel( "SC6DETAIL" ):aHeader
N		:= oModel:GetModel( "SC6DETAIL" ):GetLine()


NfeRatCC(	aHeadSDE,;
			aColsSDE,;
			lAltera,;
			,;
			nOperation ==MODEL_OPERATION_VIEW,;
			nOperation,;
			cOrigem,;
			cStrChave,;
			.F.)

If lAltera
	oModel:SetValue("SC5MASTER", "C5_NUMNF", oModel:GetValue("SC5MASTER", "C5_NUMNF"))
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M010GrRaºAutor  ³Fluvio              º Data ³  06/25/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o Rateio realizado.                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM4M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M010GrRa(lAltera,lDeleta)

If !lDeleta .And. !lAltera
	M4M010InRa()
ElseIf lAltera
	If Len(aColsSDE) <> 0
		M4M010ExRa()
	EndIf
	M4M010InRa()
ElseIf lDeleta     
	M4M010ExRa()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M010RaOkºAutor  ³Fluvio              º Data ³  06/26/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se e possível incluir rateio.                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM4M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M010RaOk(oView)
Local lRet       := .F.
Local oModel     := oView:GetModel()
Local nOperation := oModel:GetOperation()
Local cStrChave  := ""
Local lAltera    := (nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE)
Local cOrigem 	 := "SM4M010"
Local aHead_SDE  := {}
Local aRateio    := {}

If	nOperation == MODEL_OPERATION_INSERT .Or.;
	(nOperation == MODEL_OPERATION_UPDATE .And. oModel:GetValue("SC6DETAIL","C6_QTDFAT") == 0) .Or. nOperation == MODEL_OPERATION_VIEW 
	lRet := .T.
Else
	HELP(2, "RATEIO", STR0162, STR0268) //"Produto já faturado ou faturado         parcialmente." ### "Nenhuma alteração será possível."
EndIf

If lRet .And. nOperation == MODEL_OPERATION_UPDATE .And. oModel:GetValue("SC5MASTER","C5_STATUS") == "6" 
	cStrChave  := oModel:GetValue("SC5MASTER", "C5_NUM")+"/"+;
					oModel:GetValue("SC5MASTER", "C5_PESSOA")+"/"+;
					DTOC(oModel:GetValue("SC5MASTER", "C5_EMISSAO"))
	aHead_SDE  := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
	// Variaveis Utilizadas para a função NfeRatCC
	Private aCols    := oModel:GetModel( "SC6DETAIL" ):aCols
	Private aHeader  := oModel:GetModel( "SC6DETAIL" ):aHeader
	Private N		 := oModel:GetModel( "SC6DETAIL" ):GetLine()
	Private aRotina  := MenuDef()
	NfeRatCC(@aHead_SDE,@aRateio,lAltera,,nOperation == MODEL_OPERATION_VIEW,nOperation,cOrigem,cStrChave,.F.,.F.)
	If Len(aRateio) == 0
		HELP(2, "RATEIO", STR0271, STR0272) // "Pedido faturado parcial sem rateio." ### "O rateio não pode ser informado"
		lRet := .F.	
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M010ExRaºAutor  ³Fluvio              º Data ³  06/26/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o Rateio.                                            º±± 
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM4M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M010ExRa()
Local cChave, nChave
// Tratamendo do Rateio por Centro de Custo - Exclusao
cChave := M->C5_NUM+Space(3)+Space(Len(SDE->DE_SERIE))+M->C5_PESSOA+"1"+DToS(M->C5_EMISSAO)
nChave := Len(cChave)
dbSelectArea("SDE")
dbSetOrder(1)
SMSeek(xFilial("SDE")+cChave)
While !SDE->(Eof()) .And.	xFilial("SDE") == SDE->DE_Filial .And.;
		cChave == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO))
	If Len(Alltrim(xFilial("SC5"))) != 4 .Or. SC5->C5_FILIAL == SDE->DE_FILORIG
		RecLock("SDE",.F.,.T.)
		dbDelete()
		MsUnLock()
	EndIf
	dbSkip()
EndDo	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M010InRaºAutor  ³Fluvio              º Data ³  06/26/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui o Rateio.                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM4M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M010InRa()
Local nxI, nxY, nxW, nxZ, nCont := 0
Local cChave, nChave

	dbSelectArea("SC6")
	dbSetOrder(1)
	SMSeek(SC5->(C5_FILIAL+C5_NUM))
	
	While !Eof() .And. SC6->(C6_FILIAL+C6_NUM) ==;
							   SC5->(C5_FILIAL+C5_NUM)
		nCont := 0					  
		If (nxY	:= aScan(aColsSDE,{|x| x[1] == SC6->C6_ITEM})) > 0
			For nxZ := 1 To Len(aColsSDE[nxY][2])
				If !aColsSDE[nxY][2][nxZ][Len(aHeadSDE)+1] .And. aColsSDE[nxY][2][nxZ][2] <> 0 
					SDE->(DbSetOrder(1))
					RecLock("SDE",.T.)
					nCont += 1
					For nxW := 1 To Len(aHeadSDE)
						If aHeadSDE[nxW][10] <> "V"
							SDE->(FieldPut(FieldPos(aHeadSDE[nxW][2]),aColsSDE[nxY][2][nxZ][nxW]))
						EndIf
					Next nxW
					SDE->DE_FILIAL	 := xFilial("SDE")
					SDE->DE_ORIGEM  := "SM4M010"
					SDE->DE_DOC		 := SC5->C5_NUM
					SDE->DE_TIPO	 := SC5->C5_TIPO
					SDE->DE_PESSOA	 := SC5->C5_PESSOA
					SDE->DE_SERIE	 := "" 
					SDE->DE_PARCITE := SC6->C6_ITEM
					SDE->DE_EMISSAO := SC5->C5_EMISSAO
					SDE->DE_CODCAT  := IIf(!Empty(SC6->C6_CODCAT),SC6->C6_CODCAT,"")
					SDE->DE_ITEM := StrZero(nCont,Len(SDE->DE_ITEM))
					SDE->DE_FILORIG := cFilAnt
					MsUnLock()
				EndIf
			Next nxZ
		EndIf
		
		dbSelectArea("SC6")
		dbSkip()
	EndDo
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010Encer
Encerra o pedido de venda
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4010Encer(cAlias,cTitle,nOpcx,lRESTexec)
Local lRet     := .F.
Local aAreaSB2 := SB2->(GetArea())

DEFAULT lRESTexec := .F.

If SC5->C5_STATUS == "3"
	HELP(2,"JAFATURADO",STR0011,STR0012) //"Este pedido ja foi faturado e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado ou exclua o Documento de Saida referente a este pedido."
ElseIf SC5->C5_STATUS == "2"
	HELP(2,"PVENCERRADO",STR0013,STR0014) //"Este pedido foi encerrado menualmente e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado."
ElseIf SC5->C5_STATUS == "4" .And. (cPaisLoc != "BRA")
   HELP(2,"PVCLASSIF",STR0082,STR0083+cNomeDoc+STR0084) //"Este pedido ja foi classificado e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado ou exclua o(a) "+cNomeDoc+" referente a este pedido."
Else
	If  lRESTexec .Or. MsgNoYes(STR0315) //"Deseja encerrar o pedido de venda"
		Begin Transaction
		   
		SC5->(RecLock("SC5",.F.))
		SC5->C5_STATUS := "2"
		SC5->(MsUnlock())
		
		lRet := .T.

		dbSelectArea("SC6")
		aAreSC6:=GetArea()
		dbSetOrder(1)
		
		SC6->(SMSeek(xFilial("SC6")+SC5->C5_NUM))
		While SC6->(! Eof() .And. C6_NUM == SC5->C5_NUM .And. C6_FILIAL == xFilial("SC5"))
		
			M4AvalPV(2,"SC6")  //Atualiza o estoque
		
		   SC6->(dbSkip())
		End
		
		End Transaction
		If lRet
			SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
		EndIf

		If  lRESTexec .And. (SC5->C5_STATUS == "2")
			SmRestResponse('{"message" : "' + STR0316 + '"}') //"Pedido encerrado com sucesso!"
		EndIf
	EndIf
EndIf 

RestArea(aAreaSB2)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010LiOrc
Libera orçamento para pedido de venda
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4010LiOrc(cAlias,cTitle,nOpcx,lRESTexec)
Local lRet       := .F.
Local aAreaSC6   := SC6->( GetArea() )
Local cCodSta    := "1"
Local nValTot    := 0
Local nValOrc    := 0
Local nValLim    := 0
Default lRESTexec := .F.
               
cRotina := "Pdv"

If !SC5->C5_STATUS $ "7/8"
    HELP(2,"LIBORC",STR0137,STR0138)//"Funcionalidade permitida somente para Orçamentos."###"Selecione um Orçamento."
ElseIf SC5->C5_ORIGEM == "S" //Rafael Almeida - 23/12/2009
    HELP(2,"PEDGEROS",STR0174,STR0175) //"Este pedido foi gerado a partir de uma Ordem de Serviço!"###"Deve ser liberado pela rotina que o gerou!"
ElseIf !SaldEstoque()
	If  lRESTexec
		SmRestResponse('{"message" : "' + STR0309 + '"}') //"Sem saldo em estoque!"
		lRet := .F.
	EndIf
Else
	If SC5->C5_STATUS == "8" //Orçamento Cancelado
		cCodSta:="7"
	Else
		cRotina:="Pdv"
	EndIf
	
	nValOrc := SC5->C5_VALBRUT
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o cliente possui Limite de Credito. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  
	If POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_CREDITO") == "S" 
		nValTot := M010CalcCR(SC5->C5_PESSOA)  //Calcula Valor Total - Contas a Receber
		nValTot += M010CalcPV(SC5->C5_PESSOA)	 //Calcula Valor Total - PV
		If SuperGetMV("MV_CONSORC")
			nValTot+=nValOrc
		EndIf
		If nValTot > POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_LIMCRED") //limite > valor em aberto + nota
			nValLim := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_LIMCRED")
			cCodSta := "4"
			HELP(2,"CREDITO",STR0118+AllTrim(Transform(nValLim,"@E 99,999,999,999.99"))+STR0119+;
				AllTrim(Transform(nValTot,"@E 99,999,999,999.99")),STR0117)
		EndIf
	EndIf
	  
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o cliente está inadimplente. 		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If isInadi(SC5->C5_PESSOA,,.T.)
		cCodSta := "9"			
	EndIf
	Begin transaction
	
	Reclock("SC5",.F.)
	Replace C5_STATUS With cCodSta
	MsUnlock()
	
	dbSelectArea("SC6")
	dbSetOrder(1)
	SMSeek(xFilial("SC6")+SC5->C5_NUM)
	While ( !Eof()	.And. SC6->C6_FILIAL == xFilial("SC6") ;
					.And. SC6->C6_NUM == SC5->C5_NUM)
	
		lRet := M4AvalPV(1,"SC6") .Or. lRet
		SC6->(dbSkip())
	EndDo
	
	End Transaction

	If lRet
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
	EndIf
	
	If  lRESTexec
		If  (cCodSta == "9")
			SmRestResponse('{"message" : "' + STR0209 + '"}') //"Cliente inadimplente!"
			lRet := .F.
		ElseIf  (cCodSta == "7")
			SmRestResponse('{"message" : "' + STR0317 + '"}') //"Orcamento liberado com sucesso!"
			lRet := .T.
		ElseIf  (SC5->C5_STATUS == "1")
			SmRestResponse('{"message" : "' + STR0318 + '"}') //"Orcamento liberado como Pedido pendente!"
			lRet := .T.
		EndIf
	EndIf
	
EndIf

cRotina := "Orc"
RestArea( aAreaSC6 )
         
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010ExOrc
Executa função para excluir orçamentos
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4010ExOrc()

FAtuSX1("M4M01P","01",SC5->C5_NUM)
FAtuSX1("M4M01P","02",SC5->C5_NUM)
Processa({|| M4010ExProc()})

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010CaOrc
Executa função para cancelar orçamentos
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4010CaOrc(cAlias,cTitle,nOpcx,lRESTexec)

Local lRet := .T.

Default lRESTexec := .F.

FAtuSX1("M4M01P","01",SC5->C5_NUM)
FAtuSX1("M4M01P","02",SC5->C5_NUM)

If  lRESTexec
	lRet := M4010CaProc(lRESTexec)
Else
	Processa({|| lRet := M4010CaProc(lRESTexec)})
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010ExProc
Executa o processo de excluisão orçamentos
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4010ExProc(lRESTexec)

Local aAreSC5:={}
Local aAreSC6:={}
Local lOrcMen	:= .F.
Local lRet    := .F.

Default lRESTexec := .F.

dbSelectArea("SC5")
aAreSC5:=GetArea()

dbSelectArea("SC6")
aAreSC6:=GetArea()

If  lRESTexec .Or. Pergunte("M4M01P",.T.)

	If  lRESTexec
		Mv_Par01 := SC5->C5_NUM
		Mv_Par02 := SC5->C5_NUM

	Else  //No REST o registro já vem posicionado e sera apenas um registro por chamada.
	dbSelectArea("SC5")
	ProcRegua(SC5->(RecCount()))
	dbSetOrder(6)

	Set SoftSeek On
	SMSeek(xFilial("SC5")+"7"+Mv_Par01)
	Set SoftSeek Off
	EndIf

	Begin Transaction

	While !Eof()	.And. SC5->C5_FILIAL == xFilial("SC5") ;
	      			.And. SC5->C5_NUM <= Mv_Par02 ;
	      			.And. SC5->C5_STATUS $ "7/8"
	      			
		If  !( lRESTexec )
		IncProc()	      			
		EndIf

		//Caso não exista nenhum orc. com número menor que o informado, vai parar no último
		//Mesmo não sendo maior que o número informado no "orc. de"
		If (SC5->C5_NUM>=Mv_par01 .And. Empty(SC5->C5_NUMOS)) //Não exclui orç. vinculado à OS. 
			 
			dbSelectArea("SC6")
			dbSetOrder(1)
			SMSeek(xFilial("SC6")+SC5->C5_NUM)
			While !Eof()	.And. SC6->C6_FILIAL == xFilial("SC6") ;
							.And. SC6->C6_NUM == SC5->C5_NUM
						
				RecLock("SC6",.F.)
				dbDelete()
				MsUnlock()
								
				SC6->(dbSkip())
			EndDo

			dbSelectArea("SC5")	      			
			RecLock("SC5",.F.)
			dbDelete()
			MsUnlock()	  
			
			If  lRESTexec
				SmRestResponse('{"message" : "' + STR0319 + '"}') //"Orcamento excluido com sucesso!"
				lRet := .T.
			EndIf

		ELSEIF !Empty(SC5->C5_NUMOS) 
			lOrcMen := .T.

			If  lRESTexec
				SmRestResponse('{"message" : "' + STR0320 + '"}') //"Orcamento gerou OS nao pode excluir!"
			EndIf
      	EndIf		
      	
		SC5->(dbSkip())
	EndDo
	
	End Transaction

If lOrcMen	.And. !IsInCallStack("SMOS")
	HELP(2,"ORDEMSERVICO",STR0192,STR0193) //"Não é permitido alterar/excluir pedido que gerou O.S."###"Verifique se é possível excluir a O.S. gerada." 
	ElseIf  !( lRet ) .And. lRESTexec
		SmRestResponse('{"message" : "' + STR0320 + '"}') //"Orcamento nao excluido!"
EndIf

EndIf

RestArea(aAreSC5)
RestArea(aAreSC6)
Pergunte("M4M010",.F.)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010CaProc
Executa o processo de cancelamento de orçamentos
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4010CaProc(lRESTexec)
Local aAreSC5     := SC5->( GetArea() )
Local lRet    := .F.

Default lRESTexec := .F.

dbSelectArea("SC5")

If  lRESTexec .Or. Pergunte("M4M01P",.T.)

	If  lRESTexec
		Mv_Par01 := SC5->C5_NUM
		Mv_Par02 := SC5->C5_NUM
		
	Else  //No REST o registro já vem posicionado e sera apenas um registro por chamada.
	dbSelectArea("SC5")
	ProcRegua(SC5->(RecCount()))
	dbSetOrder(6)

	Set SoftSeek On
	SMSeek(xFilial("SC5")+"7"+Mv_Par01)
	Set SoftSeek Off
	EndIf
		
	While !Eof()	.And. SC5->C5_FILIAL == xFilial("SC5") ;
	      			.And. SC5->C5_NUM <= Mv_Par02 ;
	      			.And. SC5->C5_STATUS == "7"	      			
	      			
			If  !( lRESTexec )
			IncProc()	      			
			EndIf
			    			
			RecLock("SC5",.F.)
			SC5->C5_STATUS:="8" //Orçamento Cancelado
			MsUnlock()	      			
	      			
			If  lRESTexec
				SmRestResponse('{"message" : "' + STR0322 + '"}') //"Orcamento cancelado com sucesso!"
				lRet := .T.
			EndIf

		SC5->(dbSkip())
	EndDo

EndIf

If  !( lRet ) .And. lRESTexec
	If  SC5->( (C5_NUM == Mv_Par01) .And. (C5_STATUS == "8") )
		SmRestResponse('{"message" : "' + STR0323 + '"}') //"Orcamento ja estava cancelado!"
		lRet := .T.
	Else
		HELP(2,"ORCNCANC",STR0324,nil) //"Orcamento nao cancelado!"
	EndIf
EndIf

RestArea(aAreSC5)
Pergunte("M4M010",.F.)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4010PGTPEºAutor  ³Fluvio              º Data ³  28/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca Condicao de Pagamento do Cadastro de Pessoa.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ cPessoa = Codigo da Pessoa               		          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Retorno³  ³  Boolean = Sempre .T.	                                   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                     
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAlteraçoes³ Rafael Almeida - 21/01/10                                  º±±
±±º          ³ Incluído o parametro para tabela de preço.                 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4010PGTPE(cPESSOA,cCond,cTabela,cCmpTab) 
Local nPosTesIt	 := 0
Local oModel     := FwModelActive()
Local cModel     := ""
Local lStop      := .F.

Default cCond    := ""
Default cTabela  := ""           
Default cCmpTab	 := ""

Pergunte("M4M010",.F.)

If Empty(cCond)
	If oModel:GetId() == "SM4M010"
		cModel := "SC5FINANC"
	ElseIf oModel:GetId() == "SM4M030"
		cModel := "SF2FINANC"
	EndIf
	cCond := oModel:GetValue(cModel, "FIN_COND")
EndIf

SA1->(dbSetOrder(1))
If SA1->(SMSeek(xFilial("SA1")+cPESSOA))
	If Empty(cTabela) .Or. AllTrim(cTabela) $ "001|002|003"
		&cCmpTab := cTabela := SA1->A1_TABELA
	EndIf
	If !Empty(cTabela) .And. !(cTabela $ "001|002|003")
		//Se a tabela no cadastro cliente é a mesma selecionada, utilizar condição de
		//pagamento do próprio cliente
		DA0->(dbSetOrder(1))
		If lStop := (DA0->(SMSeek(xFilial("DA0")+cTabela)) .And. !Empty(DA0->DA0_CondPg))
			oModel:SetValue(cModel, "FIN_COND", DA0->DA0_CondPg)
		EndIf
	EndIf
	If !lStop
		If !Empty(SA1->A1_Cond)
			oModel:SetValue(cModel, "FIN_COND", SA1->A1_Cond)
		ElseIf !Empty(mv_par06)
			oModel:SetValue(cModel, "FIN_COND", mv_par06)
		EndIf
	EndIf
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTriC6Uni1ºAutor  ³Microsiga           º Data ³  11/23/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gatilho do preço unitário                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTriC6Uni1()
Local aAre       := GetArea()
Local nRet       := 0
Local cTabPrePdr := Alltrim(SuperGetMV("MV_PRCPAD"))
Local lTabPdr    := !Empty(cTabPrePdr) .And. ExistCpo("DA0",cTabPrePdr,1)//verifica se existe uma tabela padrão e se essa existe no cadastro

If Type("M->C5_TIPO")<>"U"
	If M->C5_TIPO$"1|2|4"
		nRet := SmTabPrVen(IIF(EMPTY(M->C6_TABELA), M->C5_TABELA, M->C6_TABELA),M->C6_CODPROD,M->C6_QUANT,M->C5_PESSOA)	
	EndIf
Else
	nRet := M->C6_PRCUNI
EndIf
	
//se houver tabela padrão e o preco na tabela informada no cabeçalho for 0, pega o valor da tabela padrão.
If Empty(nRet) .And. lTabPdr
	nRet := SmTabPrVen(cTabPrePdr,M->C6_CODPROD,M->C6_QUANT,M->C5_PESSOA)	
EndIf

RestArea(aAre)

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M010GtemºAutor  ³Wellington A Santos º Data ³  06/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de chamada para atualizar condicao de pagamento     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M010Gtem()
Local lRet      := .T.
Local oModel    := FwModelActive()
Local nAltData

If !SmAutoMVC()
	nAltData  := Val(SuperGetMV("MV_ALTDATA"))

	If !lIsJob .And. nAltData >= 0 .And. oModel:GetValue( "SC5MASTER", "C5_EMISSAO" ) < (dDatabase() - nAltData)
		lRet := .F.
		SmHelp(2, "DTEMISS", STR0157 + " (" + DtoC(dDatabase() - nAltData) + ").", STR0158) //""Data de emissao menor que a database."#"Altera a data de emissoa, ou a database."
	Else
		A010DuplMV()
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef(lForceOrc, lForcePed)
Local aRet       := {}
Local lLibPed    :=	.T.
Local PvF12
Local lLoadAll   := SmAllMenu()
Local oLic       := SmGetLicense()
Local oUser
Local lAcessa
Local oLicense
Local aPswret
Local lLibOrc
Local lLibera
Local lLibDesc

Default lForceOrc := IsIncallStack("SM4M010ORC")
Default lForcePed := IsIncallStack("SM4M010PED")

If !lLoadAll
	PvF12      := GetPergunte()
	oUser      := SmUserUtil(.T.)
	lAcessa    := oUser:lAdmin .Or. !oUser:IsSellerUsr()
	oLicense   := SmGetLicense()
	aPswret    := PswRet()//[2]
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		aPswret    := aPswret[2]
	EndIf
	lLibOrc    :=	oUser:lAdmin .Or. (Substr(aPswret[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",5,6),1) == "S")
	lLibera    :=	oUser:lAdmin .Or. (Substr(aPswret[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",2,3),1) == "S")
	lLibDesc   :=	oUser:lAdmin .Or. (Substr(aPswret[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",15,16),1) == "S")
	If Len(aPswret[5])>16
		lLibPed := oUser:lAdmin .Or. (Substr(aPswret[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",17,18),1) == "S")
	Endif
EndIf

ADD OPTION aRet TITLE STR0001  	ACTION 'AxPesqui'        OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SM4M010' OPERATION 2  ACCESS 0 //"Visualizar"

If lLoadAll .Or. lAcessa .Or. IsInCallStack("SM4M400")
	ADD OPTION aRet TITLE STR0003   ACTION 'M4M010Inc' OPERATION 3  ACCESS 0 //"Incluir"
EndIf

ADD OPTION aRet TITLE STR0004   ACTION 'M4M010Alt' OPERATION 4  ACCESS 0 //"Alterar"

If lLoadAll .Or. lAcessa
	ADD OPTION aRet TITLE STR0005   ACTION 'VIEWDEF.SM4M010' OPERATION 5  ACCESS 0 //"Excluir"
	If !lForceOrc
		If lLoadAll .Or. !IsInCallStack("SM4M400")
			ADD OPTION aRet TITLE STR0006   ACTION 'M4010FatN'       OPERATION 7  ACCESS 0 //"Faturar"
		EndIf
	EndIf
	//Trocado imprimir para "7" e elim. res. para "8" em 11/09, para bloquear corretamente botão imprimir de acordo com os acessos do usuário
EndIf

ADD OPTION aRet TITLE STR0092   ACTION 'M4010Imp'        OPERATION 7  ACCESS 0 //"Imprimir"
If !lForceOrc
	ADD OPTION aRet TITLE STR0288   ACTION 'SM4C250'        OPERATION 7  ACCESS 0 //"Rel. de Separação de Pedido De Venda"
EndIf

If !lForceOrc
	If lLoadAll .Or. (lAcessa .And. !IsInCallStack("SM4M400"))
		ADD OPTION aRet TITLE STR0091  	ACTION 'M4010Encer'      OPERATION 8  ACCESS 0 //"Eliminar Resíduo"
	EndIf
EndIf

If lLoadAll .Or. lAcessa .Or. IsInCallStack("SM4M400")
	ADD OPTION aRet TITLE STR0149   ACTION 'VIEWDEF.SM4M010' OPERATION 9  ACCESS 0 //"Copia"
EndIf

If lLoadAll .Or. lAcessa
	If lLoadAll .Or. !IsInCallStack("SM4M400")
		ADD OPTION aRet TITLE STR0109   ACTION 'M4010Recal'      OPERATION 10 ACCESS 0 //"Recalcular"
	EndIf

	If !lForcePed
		If lLoadAll .Or. lLibOrc
			ADD OPTION aRet TITLE STR0143    ACTION 'M4010LiOrc'        OPERATION 10 ACCESS 0 //"Liberar Orc."
		EndIf
	EndIf
EndIf

If !lForcePed
	ADD OPTION aRet TITLE STR0145   ACTION 'M4010ExOrc'      OPERATION 11 ACCESS 0 //"Excluir Orc."
	If lLoadAll .Or. lAcessa 
		ADD OPTION aRet TITLE STR0144   ACTION 'M4010CaOrc'      OPERATION 12 ACCESS 0 //"Cancelar Orc."
	EndIf
	
	ADD OPTION aRet TITLE STR0159   ACTION 'CsNotPed("SC5")'        OPERATION 13 ACCESS 0 //"Notas fiscais"
EndIf

If lLoadAll .Or. lAcessa
	If !lForceOrc
		If lLoadAll .Or. lLibPed //lLibera .Or. lLibDesc
			ADD OPTION aRet TITLE STR0110   ACTION 'M4010Liber'        OPERATION 14 ACCESS 0 //"Liberar"
		EndIf
	EndIf
	If lLoadAll .Or. !IsInCallStack("SM4M400")
		If !lForceOrc .And. olic:HasServiceOrder()
			ADD OPTION aRet TITLE STR0178   ACTION 'M4M010INOS'        OPERATION 15 ACCESS 0 //"Gerar Ordem de Serviço"
			ADD OPTION aRet TITLE STR0179   ACTION 'M4M010DEOS'        OPERATION 16 ACCESS 0 //"Excluir Ordem de Serviço"
		EndIf
		ADD OPTION aRet TITLE STR0266   ACTION PvF12  OPERATION 0 ACCESS 0 //"Parâmetros"
	EndIF
EndIf

If lLoadAll .Or. IsInCallStack("SM4M400")
	ADD OPTION aRet TITLE STR0291   ACTION "M4M400Clie"  OPERATION 18 ACCESS 0 //"Cliente"
EndIf

If !lForcePed
	If lLoadAll .Or. oLicense:GetMaxMobi() > 0
		ADD OPTION aRet TITLE STR0292   ACTION 'Sm040Integra()'      OPERATION 3 ACCESS 0 //"Mobilidade: Importar Orçamento"
	EndIf
EndIf

If !lForceOrc
	If lLoadAll .Or. !Empty(SuperGetMV("MV_ARQBALA"))
		ADD OPTION aRet TITLE "Importar arq. balança"  ACTION 'SmImpIntegra(.T., 1)'      OPERATION 3 ACCESS 0
	EndIf
EndIf

If lLoadAll .Or. lAcessa
	If SmPDV().And. SuperGetMV("MV_BXVEN") == .F.
		ADD OPTION aRet TITLE "Importar vendas pendentes PDV"  ACTION 'SmMsgRun(, {|| SmIPDV530() }, "Verificando vendas pendentes enviadas pelo PDV. Por favor aguarde...")'      OPERATION 3 ACCESS 0
	EndIf
endIf
Return aRet



//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010Alt
Alteração de Pedidos
@obs caso seja pedido proveniente de OS, chama view do fonte
SM4M010OS, caso contrário, chama model default.
@author Felipe Leno
@since 01/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M010Alt()
Local aArea      := GetAreas({ "SA1" }, .T.)
Local oModel     	:= FwLoadModel("SM4M010")
Local cView		:= ""
Local lAlt := .T.
Local oUser      := SmUserUtil()
Local cUser      := oUser:cUser
Local cUser1     := ""
Local cUser2     := ""
Local cUser3     := ""

SA1->(dbClearFilter())
oModel:SetOperation( 4 )

// Antes de atribuirmos os valores dos campos temos que ativar o modelo
oModel:Activate()

//Se não for pedido gerado por OS ou for orçamento (OS ainda pendente), chama a view default
//caso contrário, chama a view do fonte SM4M010OS
If Empty(SC5->C5_NUMOS) .Or. OSPed(SC5->C5_NUMOS)  
	cView:= "SM4M010"
Else
	cView:= "SM4M010OS"
	HELP(2,"ORIUNDOOS",STR0225,STR0226) //"Pedido de Venda/Orçamento oriundo de OS"#"A Alteração será possível, porém alguns campos estarão desabilitados."
EndIf

If SuperGetMV("MV_ALTPVPA")== 2 .And. SC5->C5_STATUS == "6" 
	cView:= "SM4M010PV"
	If SC5->C5_FRETE == 0 .And. SC5->C5_DESPESA == 0 .And. SC5->C5_VALDESC == 0 .And. SC5->C5_OUTDESP == 0
		HELP(2,"PARC FATURADO",STR0124,STR0226)//"Parcialmente Faturado"###"A alteração será possível, porém alguns campos estarão desabilitados."
	Else	
		lAlt := .F.
		HELP(2,"PARCFATURADO",STR0142,STR0014) //"Este pedido ja foi parcialmente faturado e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado."
	EndIf
EndIf

If oUser:IsSellerUsr()

	If !(SC5->C5_STATUS == "7")
		cUser1 := oUser:GetUser(SC5->C5_VEND1)
		cUser2 := oUser:GetUser(SC5->C5_VEND2)
		cUser3 := oUser:GetUser(SC5->C5_VEND3)
		If !Empty(cUser1+cUser2+cUser3) .And. !cUser$cUser1+cUser2+cUser3
			HELP(2,"Gestão de Venda",STR0276 + AllTrim(cUser1) + "'" +; // "Pedido de venda realizado pelo usuario: '"
									If(!Empty(cUser2),", '" + AllTrim(cUser2) + "'","") + ;
									If(!Empty(cUser3),", '" + AllTrim(cUser3) + "'","");
									,STR0278) // "Pedido de Venda nao poderá ser alterado"
		Else
			HELP(2,"Gestão de Venda",STR0277,STR0285)	// "Somente é permitido alteração na fase de Orçamento." ## "Entre em contato com o Administrador do Sistema."		
		EndIf
		lAlt := .F.
	EndIf
EndIf

If lAlt	

	If (!Empty(AllTrim(SC5->C5_CSHOPID))) .AND. !(SuperGetMV("MV_ALTCSPV"))
		cView := "SM4M010CP"
	EndIf
	
	FWExecView("ALTERAR",cView, MODEL_OPERATION_UPDATE, , , , , , , , , oModel)		
EndIf

RestAreas(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Impostos
Folder Impostos
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Impostos(oDlg)
Local oView 	 := FWViewActive()
Local oModel 	 := oView:GetModel()
Local oModelSC6  := oModel:GetModel("SC6DETAIL")
Local nOperation := oModel:GetOperation()
Local l010Visual := nOperation == MODEL_OPERATION_VIEW

PRIVATE bListRefresh	

bListRefresh	:= {|| (	MaFisToCols(oModelSC6:aHeader,oModelSC6:aCols,,"MT100")),;
							oModel:LoadValue("SC5MASTER","C5_STATUS",oModel:GetValue("SC5MASTER","C5_STATUS")),;
							A010Refresh(),oView:Refresh()}	// Carrega os valores da Funcao fiscal e executa o Refresh

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.,460)
aObjects := {}
AAdd( aObjects, { 120 , 86 ,.T. ,.F. } )
AAdd( aObjects, {  90 , 93 ,.T. ,.T. } )
AAdd( aObjects, {   0 , 75 ,.T. ,.F. } )

aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects )

aPosGet := MsObjGetPos(aSize[3]-aSize[1],310,;
		{{5,70,160,205,295},;
		{6,34,200,215},;
		{6,34,80,113,160,175},;
		{6,34,245,268,260},;
		{11,50,150,190},;
		{273,130,190,293,205}})
		
MaFisRodape(1,oDlg,,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l010Visual)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010Grade 
Executa o processo de grade de produtos    
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4010Grade(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()       
Local lContinue  := .T.

If Empty(oModel:GetValue("SC5MASTER", "C5_TIPO")) 
	HELP(2,"GRADE",STR0200,STR0201) //"Campo Tipo não foi preenchido"###"Preencha o campo Tipo"
	lContinue := .F.
EndIf

If lContinue .And. Empty(oModel:GetValue("SC5MASTER", "C5_PESSOA")) 
	HELP(2,"GRADE",STR0198,STR0199) //"Campo pessoa não foi preenchido"###"Preencha o campo Pessoa"
	lContinue := .F.
EndIf                                         
    
If lContinue .And. !Empty(oModel:GetValue("SC6DETAIL", "C6_CODPROD"))
	HELP(2,"GRADE",STR0176,STR0177) //"O campo produto deve estar em branco"###"Limpar o campo produto" 
	lContinue := .F.
EndIf

If lContinue .And. Pergunte("M4M01G",.T.)
	SetFocus(5270)
	GetGrade("SC6", MV_PAR01)	
EndIf

RestArea( aArea )

Pergunte("M4M010",.F.)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010Lot
Executa o processo de alteração do lote do item do pedido de venda
@author David Moraes
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010Lot(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()       

If oModel:GetValue("SC5MASTER","C5_TIPO") <>  "2" 
	If oModel:GetValue("SC6DETAIL","C6_QTDFAT") == 0
		SmBrwLote(oModel:GetValue("SC6DETAIL","C6_CODPROD"), /* LOCAL */,"","SC6")
	Else 
		HELP(2, "LOTE", STR0162,STR0267) // "Item faturado ou faturado parcialmente." ### "A alteração do lote não será possível."
	EndIf
EndIf

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrModT
Estrutura auxiliar para o model de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrModT(  )
Local aArea    := GetArea()
Local bValid   := { || }
Local bWhen    := { || }
Local bRelac   := { || }

oStruct := FWFormModelStruct():New()

bValid :=  bValid := { |A,B,C,D| FwInitCpo(A,B,C), lRetorno := .T., FwCloseCpo( A, B, C, lRetorno ), lRetorno }
bWhen  :=  Nil
oStruct:AddField( ;
	STR0019               , ;              // [01] Titulo do campo
	STR0019               , ;              // [02] ToolTip do campo
	"TOT_VALMER"          , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	14                    , ;              // [05] Tamanho do campo
	2                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	Nil                   , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                   , ;              // [11] Code-block de inicializacao do campo
	Nil                   , ;              // [12] Indica se trata-se de um campo chave
	.T.                   , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                   // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0021                , ;              // [01] Titulo do campo
    STR0021                , ;              // [02] ToolTip do campo
	"TOT_FRETE"            , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0020                , ;              // [01] Titulo do campo
	STR0020                , ;              // [02] ToolTip do campo
	"TOT_VALDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.) 		                            // [14] Indica se o campo é virtual
                              
oStruct:AddField( ;
	STR0022                , ;              // [01] Titulo do campo
	STR0022                , ;              // [02] ToolTip do campo
	"TOT_DESPES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0023                , ;              // [01] Titulo do campo
	STR0023                , ;              // [02] ToolTip do campo
	"TOT_IMPOST"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0308                , ;              // [01] Titulo do campo
	STR0308                , ;              // [02] ToolTip do campo
	"TOT_OUTDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0335                , ;              // [01] Titulo do campo
	STR0335                , ;              // [02] ToolTip do campo
	"TOT_SEGURO"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0024                , ;              // [01] Titulo do campo
	STR0024                , ;              // [02] ToolTip do campo
	"TOT_PEDIDO"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVieT
Estrutura auxiliar para a view de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrVieT( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local nInitCBox := 0
Local nMaxLenCb := 0
Local aAux      := {}
Local nI        := 0
Local cGSC      := ''

bValid := &('{|| Nil}')
bRelac := &('{|| Nil}')

oStruct:AddField( ;
	"TOT_VALMER"           , ;              // [01] Campo
	"01"                   , ;              // [02] Ordem
	STR0019                , ;              // [03] Titulo
	STR0019                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_FRETE"            , ;              // [01] Campo
	"02"                   , ;              // [02] Ordem
	STR0021                , ;              // [03] Titulo
	STR0021                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_VALDES"           , ;              // [01] Campo
	"03"                   , ;              // [02] Ordem
	STR0020                , ;              // [03] Titulo
	STR0020                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_DESPES"           , ;              // [01] Campo
	"04"                   , ;              // [02] Ordem
	STR0022                , ;              // [03] Titulo
	STR0022                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_IMPOST"           , ;              // [01] Campo
	"05"                   , ;              // [02] Ordem
	STR0023                , ;              // [03] Titulo
	STR0023                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.T.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_OUTDES"           , ;              // [01] Campo
	"06"                   , ;              // [02] Ordem
	STR0308                , ;              // [03] Titulo
	STR0308                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_SEGURO"           , ;              // [01] Campo
	"07"                   , ;              // [02] Ordem
	STR0335                , ;              // [03] Titulo
	STR0335                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_PEDIDO"           , ;              // [01] Campo
	"08"                   , ;              // [02] Ordem
	STR0024                , ;              // [03] Titulo
	STR0024                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.T.)                                    // [16] Virtual

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrModD
Estrutura auxiliar para o model de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrModD(  )
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := Nil
Local bRelac   := Nil

oStruct := FWFormModelStruct():New()

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_FRETE).And.A030VFold("NF_FRETE",M->DES_FRETE)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0026               , ;              // [01] Titulo do campo
	STR0026               , ;              // [02] ToolTip do campo
	"DES_FRETE"           , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	14                    , ;              // [05] Tamanho do campo
	2                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	bWhen                 , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.F.                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                   // [14] Indica se o campo é virtual

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_DESPES).And.A030VFold("NF_DESPESA",M->DES_DESPES)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0027                , ;              // [01] Titulo do campo
	STR0027                , ;              // [02] ToolTip do campo
	"DES_DESPES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                    // [14] Indica se o campo é virtual


bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := IIF(VldDesSC6(.F.),(Positivo(M->DES_VALDES) .And. FValDesc() .And. A030VFold("NF_DESCONTO",M->DES_VALDES)),.F.), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ') 

oStruct:AddField( ;
	STR0025                , ;              // [01] Titulo do campo
	STR0025                , ;              // [02] ToolTip do campo
	"DES_VALDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.) 		                            // [14] Indica se o campo é virtual
                              
bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_OUTDES).And.A030VFold("NF_OUTDESP",M->DES_OUTDES)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0307                , ;              // [01] Titulo do campo
	STR0307                , ;              // [02] ToolTip do campo
	"DES_OUTDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                    // [14] Indica se o campo é virtual
                              

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_SEGURO).And.A030VFold("NF_SEGURO",M->DES_SEGURO)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0334                , ;              // [01] Titulo do campo
	STR0334                , ;              // [02] ToolTip do campo
	"DES_SEGURO"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                    // [14] Indica se o campo é virtual

bValid := Nil
bRelac := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (oModel:GetValue("DES_FRETE")+oModel:GetValue("DES_DESPES")+oModel:GetValue("DES_OUTDES")+oModel:GetValue("DES_SEGURO")), FwCloseCpo( oModel, cID, xValue, .T.), lRetorno } ' ) 

oStruct:AddField( ;
	STR0028                , ;              // [01] Titulo do campo
	STR0028                , ;              // [02] ToolTip do campo
	"DES_FREDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	NIL                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.) 		    	                    // [14] Indica se o campo é virtual

oStruct:AddTrigger( ;
	"DES_FRETE"    , ;                                 // [01] Id do campo de origem
	"DES_FREDES"   , ;                                 // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_OUTDES") + oModel:GetValue("DES_SEGURO")}  )   // [04] Bloco de codigo de execução do gatilho
	
oStruct:AddTrigger( ;
	"DES_DESPES"  , ;                                  // [01] Id do campo de origem
	"DES_FREDES"  , ;                                  // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_OUTDES") + oModel:GetValue("DES_SEGURO")} )   // [04] Bloco de codigo de execução do gatilho

oStruct:AddTrigger( ;
	"DES_OUTDES"  , ;                                  // [01] Id do campo de origem
	"DES_FREDES"  , ;                                  // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_OUTDES") + oModel:GetValue("DES_SEGURO")} )   // [04] Bloco de codigo de execução do gatilho

oStruct:AddTrigger( ;
	"DES_SEGURO"  , ;                                  // [01] Id do campo de origem
	"DES_FREDES"  , ;                                  // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_OUTDES") + oModel:GetValue("DES_SEGURO")} )   // [04] Bloco de codigo de execução do gatilho

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVieD
Estrutura auxiliar para a view de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrVieD( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local nInitCBox := 0
Local nMaxLenCb := 0
Local aAux      := {}
Local nI        := 0
Local cGSC      := ''
bPictVar := Nil
bValid := &('{|| Nil}')
bRelac := &('{|| Nil}')

oStruct:AddField( ;
	"DES_VALDES"           , ;              // [01] Campo
	"01"                   , ;              // [02] Ordem
	STR0025                , ;              // [03] Titulo
	STR0025                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T. 	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_FRETE"            , ;              // [01] Campo
	"02"                   , ;              // [02] Ordem
	STR0026                , ;              // [03] Titulo
	STR0026                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.                    , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual


oStruct:AddField( ;
	"DES_DESPES"           , ;              // [01] Campo
	"03"                   , ;              // [02] Ordem
	STR0027                , ;              // [03] Titulo
	STR0027                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_OUTDES"           , ;              // [01] Campo
	"04"                   , ;              // [02] Ordem
	STR0307                , ;              // [03] Titulo
	STR0307                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_SEGURO"           , ;              // [01] Campo
	"05"                   , ;              // [02] Ordem
	STR0334                , ;              // [03] Titulo
	STR0334                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_FREDES"           , ;              // [01] Campo
	"06"                   , ;              // [02] Ordem
	STR0028                , ;              // [03] Titulo
	STR0028                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.T.)                                    // [16] Virtual

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadDescon
Load do model SC5DESCON
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadDescon()
Local aRet       := {	SC5->C5_FRETE,;
						SC5->C5_DESPESA,;
						SC5->C5_VALDESC,;
						SC5->C5_OUTDESP,;
						SC5->C5_SEGURO,;
						SC5->(C5_FRETE+C5_DESPESA+C5_OUTDESP+C5_SEGURO)}

Return {aRet,SC5->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTotais
Load do model SC5TOTAIS
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadTotais()
Local aRet := {}
Local nImpostos  := SC5->C5_VALBRUT+SC5->C5_VALDESC -;
					(SC5->C5_VALMERC+SC5->C5_FRETE+SC5->C5_DESPESA+SC5->C5_OUTDESP+SC5->C5_SEGURO)

If nImpostos < 0
	nImpostos := 0
EndIf
aRet       := {	SC5->C5_VALMERC,;
						SC5->C5_FRETE,;
						SC5->C5_VALDESC,;
						SC5->C5_DESPESA,;
						nImpostos,;
						SC5->C5_OUTDESP,;
						SC5->C5_SEGURO,;
						SC5->(C5_VALBRUT)}
						
Return {aRet,SC5->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadFinanc
Load do model SC5FINANC
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadFinanc()
Local aRet       := {}
Local cDescri    := ""
Local cCodCat    := ""
Local cMoeda     := ""
Local aArea      := GetArea()
Local dPriVenc   := CTOD("")

DBSelectArea("SE6")
DbSetOrder(1)

If SMSeek(xFilial("SE6")+	SC5->C5_COND)
	cDescri := SE6->E6_DESCRI
EndIf

DbSelectArea("SEA")
DbSetOrder(1)
If SMSeek(xFilial("SEA")+SC5->C5_NUM)
	cCodCat    := SEA->EA_CODCAT
	cMoeda     := SEA->EA_MOEDA
	dPriVenc   := SEA->EA_VENCTO
EndIf

aRet       := {	SC5->C5_FORMAPG,;
				SC5->C5_COND,;
				cDescri,;
				cCodCat,;
				cMoeda,;
				dPriVenc,;
				SC5->C5_BANDCA,;
				SC5->C5_OPERPG}

RestArea( aArea )				
Return {aRet,SC5->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010F
Função que executa o faturamento
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M010F(	cSerie,	cNumNF, 	aCpoSF2, aCpoSD2,	aCpoSC9,	lRecVEnc,;
					lFatPos,	aGrvCalc,	aGrvSDE, oObjClass, lShowNF,	aErrorMsg, lSelfProgress, aNotas, lAutoProc,aGrvParc)
Local lIntegEst     := .F.
Local aAreSC6		:={}
Local aAreSEA		:=SEA->(GetArea())
Local aAreSF4		:=SF4->(GetArea())
Local aAreSB1		:=SB1->(GetArea())
Local aErro         := {}
Local aAux          := {}
Local aPedRec       := {}
Local oModel        
Local oModelSD2     
Local oModelSEA     
Local oStruct    
Local cItem         := ""
Local cViewDef      := ""
Local nRet          := 0
Local nI            := 0
Local nJ            := 0
Local nPos          := 0
Local lRet          := .T.
Local lDesCalc      := .F.
Local nQtdItens     := 0
Local nIncProgr     := 0
Local nVlTotal      := 0
Local nVlTotParc    := 0 
Local nVlParc       := 0
Local nDcEA_VALOR   := TamSx3("EA_VALOR")[2]
Local nBasedup  
Local nLine    
Local nParcelas
Local nBaseDup2
Local nFator
Local oAux
Local nX
Local cSEAIte := "00"
Local lMaFisCan
Local lisFat

Local bRefreshBak		:= bRefresh // backup do code block do brefresh
Local bDoRefreshBak     := bDoRefresh// backup do code block do bFolderRefresh

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

Pergunte("IMP_NF", .F.) //Carrega perguntes da rotinad e Documento de Saída.
//Carrega variaveis com a definicao default dos tipos de titulos financeiro - Fluvio
CarTpTit()

Default lRecVEnc := .F.  //Recalcula vencimento
Default lFatPos  := .F.  //Faturamento do pedido posicionado
Default lShowNF  := .T.  //Exibe Tela
Default lAutoProc := .F. //Processo automatico, utilizado na integracao PDV.

If (oObjClass == nil) .And. !(lAutoProc)
	//Se o FisProgress não foi instanciado, ele é instanciado aqui para exibir o progresso
	//do faturamento. O lSelfProgress progress forçará o FisProgress a se destuir quando
	//o processo Terminar
	oObjClass := FISProgress():New()
	oObjClass:cCaption	:=	STR0241

	oObjClass:bFuncProc	:= { || ;
		oObjClass:Set1Progress(1),;
		oObjClass:Inc1Progress(STR0242, "1/1"),;
		lRet := M4M010F(	@cSerie,	@cNumNF, 	@aCpoSF2, @aCpoSD2,		@aCpoSC9,	@lRecVEnc,;
							@lFatPos,	aGrvCalc,	@aGrvSDE, @oObjClass,	@lShowNF,	@aErrorMsg,;
							.T., @aNotas, @lAutoProc, @aGrvParc),;
		oObjClass:Close();
	}
	
	oObjClass:Activate(.T.)
Else
	lisFat := SmIsFat(.T.)
	lMaFisCan := MaFisCanSum(.F.)
	oModel        := FwLoadModel("SM4M030")
	oModelSD2     := oModel:GetModel("SD2DETAIL")
	oModelSEA     := oModel:GetModel("SEADETAIL")
	
	//Seta a segunda barra de progresso
	nQtdItens := Len( aCpoSD2 ); //A array de itens é percorrida duas vezes
				+Len( aCpoSF2 ) //A array de cabeçalho é percorrida uma vez
	If Len(aCpoSD2) > 0
		nQtdItens += Len(aCpoSD2)*Len(aCpoSD2[1]) //Os impostos (15 campos) são processados duas vezes
	EndIf
	If  !( lAutoProc )
		oObjClass:Set2Progress(nQtdItens)
	EndIf
	
	bDoRefresh      := {||}
	bFolderRefresh	:= {||}				// Efetua o Refresh do Folder
	
	
	bRefresh		:= {|| .T.}	
	
	oModel:SetOperation( MODEL_OPERATION_INSERT )
	
	// Antes de atribuirmos os valores dos campos temos que ativar o modelo
	oModel:Activate()
	
	If !Empty(aGrvSDE)
		aColsSDE := aGrvSDE
	EndIf
	
	// Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
	oAux    := oModel:GetModel( "SF2MASTER" )
	
	// Obtemos a estrutura de dados do cabeçalho
	oStruct := oAux:GetStruct()
	aAux	:= oStruct:GetFields()
	
	
	oModel:LoadValue("SF2MASTER", "F2_SERIE", cSerie)
	
	If lRet
		For nI := 1 To Len( aCpoSF2 )
		
			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoSF2[nI][1] ) } ) ) > 0
		
				// È feita a atribuicao do dado aos campo do Model do cabeçalho
				If AllTrim(aCpoSF2[nI][1]) $ "F2_TIPO|F2_RECISS"
					If !(oModel:SetValue("SF2MASTER", aCpoSF2[nI][1], aCpoSF2[nI][2]) )
						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
						// o método LoadValue retorna .F.
						aErro := oModel:GetErrorMessage()
						CondHelp(lShowNF,2,aErro[5],aErro[6], "")
						lRet    := .F.
						Exit
							
					EndIf
				ElseIf AllTrim(aCpoSF2[nI][1]) == "F2_VEND1" .And. lAutoProc
					oModel:SetValue("SF2MASTER", aCpoSF2[nI][1], aCpoSF2[nI][2]) 
				Else
					oModel:LoadValue("SF2MASTER", aCpoSF2[nI][1], aCpoSF2[nI][2]) 
				EndIf
				//Incrementa em 1 a segunda barra de progresso
				nIncProgr++
				If  !( lAutoProc )
					oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")		
				EndIf
			EndIf
		Next
	EndIf
	// Informa o folder FINANCEIRO
	If lRet
		oAux    := oModel:GetModel( "SF2FINANC" )
		
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
		
		For nI := 1 To Len( aCpoSF2 )
		
			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoSF2[nI][1] ) } ) ) > 0
		
				// È feita a atribuicao do dado aos campo do Model do cabeçalho
				If !(oModel:SetValue("SF2FINANC", aCpoSF2[nI][1], aCpoSF2[nI][2]) )
		
					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
					// o método SetValue retorna .F.
					aErro := oModel:GetErrorMessage()
					CondHelp(lShowNF,2,aErro[5],aErro[6], "")
					lRet    := .F.
					Exit
		
				EndIf
				
				//Incrementa em 1 a segunda barra de progresso
				nIncProgr++
				If  !( lAutoProc )
					oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")
				EndIf
			EndIf
		Next
	EndIf
	
	If lRet
		oAux    := oModel:GetModel( "SD2DETAIL" )
		
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
		cItem   := "00"
		For nI := 1 To Len( aCpoSD2 )
			If nI > oAux:GetQtdLine()
	
				// Incluimos uma nova linha de item
	
				If  ( oAux:AddLine() ) <> nI
	
					// Se por algum motivo o metodo AddLine() não consegue incluir a linha,
					// ele retorna a quantidade de linhas já
					// existem no grid. Se conseguir retorna a quantidade mais 1   
					aErro := oModel:GetErrorMessage()
					CondHelp(lShowNF,2,aErro[5],aErro[6], "")
					lRet    := .F.
					Exit
	
				EndIf
	        Else
				oAux:GoLine(nI)
			EndIf
			
			cItem := Soma1(cItem)   

			//-------------------------------------------------------------------------
			// Neste For, preenche primeiramente os campos relacionados ao Lote,
			// para não apresentar problemas ao acionar gatilho da TES e quantidade
			//-------------------------------------------------------------------------
			For nJ := 1 To Len( aCpoSD2[nI] )
					
				If aCpoSD2[nI][nJ][1] == "D2_ITEM"
					If !(oModel:SetValue("SD2DETAIL", aCpoSD2[nI][nJ][1], cItem) )
						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
						// o método SetValue retorna .F.
						aErro := oModel:GetErrorMessage()
						CondHelp(lShowNF,2,aErro[5],aErro[6], "")
						lRet    := .F.
						Exit
					EndIf
					//Incrementa em 1 a segunda barra de progresso
					nIncProgr++
					If  !( lAutoProc )
						oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")
					EndIf
				EndIf  
				
				If 	aCpoSD2[nI][nJ][1] $ "D2_CODPROD|D2_LOCAL|D2_LOTE|D2_DTVALID|D2_DTFABRI|D2_TES|D2_CODCAT" .And. ;
					oModel:CanSetValue("SD2DETAIL", aCpoSD2[nI][nJ][1]) 
					 
					If !(oModel:SetValue("SD2DETAIL", aCpoSD2[nI][nJ][1], aCpoSD2[nI][nJ][2]) )
			
						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
						// o método SetValue retorna .F.
						aErro := oModel:GetErrorMessage()
						CondHelp(lShowNF,2,aErro[5],aErro[6], "")
						lRet    := .F.
						Exit
					EndIf
					
					//Incrementa em 1 a segunda barra de progresso
					nIncProgr++
					If  !( lAutoProc )
						oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")
					EndIf
				EndIf
			Next  nJ
			
			
			
			For nJ := 1 To Len( aCpoSD2[nI] )
				// Verifica se os campos passados existem na estrutura do cabeçalho
				If !(aCpoSD2[nI][nJ][1] == "D2_ITEM") .And. ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoSD2[nI][nJ][1] ) } ) ) > 0
			
					// È feita a atribuicao do dado aos campo do Model do cabeçalho 
			  		If (SC5->C5_TIPO $ ("6|7") .And.;
						!(AllTrim(aCpoSD2[nI][nJ][1]) $ "D2_ITEM|D2_CODPROD|D2_DESCRI|D2_CODUM|D2_NFORI|D2_SERIORI|D2_ITEMORI|D2_IDENTB6|D2_TOTAL|D2_TES|D2_BRICMS|D2_ICMSRET|D2_NUMPED|D2_ITEMPV")) .Or.;
						(SC5->C5_TIPO $ ("3|6|7") .And. aCpoSD2[nI][nJ][1]=="D2_PRCUNI")
						Loop
					EndIf

					//Desconto só deve ser aplicado após todos os itens estiverem completos
					//Para manter integridade do cálculo
					If AllTrim(aCpoSD2[nI][nJ][1]) $ "D2_DESCONT|D2_VALDESC"
						Loop
					EndIf

					If aCpoSD2[nI][nJ][1] $ "D2_NFORI/D2_SERIORI/D2_ITEMORI"
						oModel:SetValue("SD2DETAIL", aCpoSD2[nI][nJ][1], aCpoSD2[nI][nJ][2])
					ElseIf aCpoSD2[nI][nJ][1] $ "D2_OPER|D2_UNSVEN"
						oModel:LoadValue("SD2DETAIL", aCpoSD2[nI][nJ][1], aCpoSD2[nI][nJ][2])
					Else
						Pergunte("M4M010",.F.)
						// Quando aglutina Itens, não atribui total para evitar diferença devido a erros de arredondamento
						If	Mv_Par01 == 1 .And. aCpoSD2[nI][nJ][1] == "D2_TOTAL" .And. oModel:GetValue("SD2DETAIL", "D2_TOTAL")<>0
							Loop
						EndIf
						Pergunte("IMP_NF", .F.) //Retorna ao pergunte que estava sendo utilizado
						If !(oModel:SetValue("SD2DETAIL", aCpoSD2[nI][nJ][1], aCpoSD2[nI][nJ][2]) )
			
							// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
							// o método SetValue retorna .F.
							aErro := oModel:GetErrorMessage()
							CondHelp(lShowNF,2,aErro[5],aErro[6], "")
							lRet    := .F.
							Exit	
						EndIf
					EndIf
					//Incrementa em 1 a segunda barra de progresso
					nIncProgr++
					If  !( lAutoProc )
						oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")
					EndIf
				EndIf
			Next nJ
			
			//Verificar se tem desconto calculado e executar o setvalue para o preco unitario
			If aGrvCalc[nI][1]
				If ( nPos :=  Ascan(aCpoSD2[nI],{|x| AllTrim(x[1]) =="D2_PRCUNI"})) > 0
					oModel:SetValue("SD2DETAIL", aCpoSD2[nI][nPos][1],CalcDesc(aGrvCalc[nI][2],aCpoSD2[nI][nPos][2]))
				EndIf
			EndIf

			//Incrementa em 1 a segunda barra de progresso
			nIncProgr++
			If  !( lAutoProc )
				oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")
			EndIf
		Next nI
		oModel:GetModel( "SD2DETAIL" ):SetNoDeleteLine( .T. )
		oModel:GetModel( "SD2DETAIL" ):SetNoInsertLine( .T. )
	EndIf
	
	// Informa o folder DESCONTO/DESPESA/FRETE
	If lRet
		oAux    := oModel:GetModel( "SF2DESCON" )
		
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
		
		For nI := 1 To Len( aCpoSF2 )
		
			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoSF2[nI][1] ) } ) ) > 0
		
				If aCpoSF2[nI][1] == "DES_VALDES"
					//Desconto deve ser atribuído item a item após todos os itens serem lançados para evitar recálculos errados
				// È feita a atribuicao do dado aos campo do Model do cabeçalho
				ElseIf !(oModel:SetValue("SF2DESCON", aCpoSF2[nI][1], aCpoSF2[nI][2]) )
		
					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
					// o método SetValue retorna .F.
					aErro := oModel:GetErrorMessage()
					CondHelp(lShowNF,2,aErro[5],aErro[6], "")
					lRet    := .F.
					Exit
		
				EndIf
				//Incrementa em 1 a segunda barra de progresso
				nIncProgr++
				If  !( lAutoProc )
					oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")
				EndIf
			EndIf
		Next
	EndIf
	
	If lRet
		oAux    := oModel:GetModel( "SF2MASTER" )
		
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
	
		For nI := 1 To Len( aCpoSF2 )
		
			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoSF2[nI][1] ) } ) ) > 0
		
				// È feita a atribuicao do dado aos campo do Model do cabeçalho
				If AllTrim(aCpoSF2[nI][1]) $ "F2_PESBRUT|F2_PESLIQ|F2_QTDVOL"
					oModel:LoadValue("SF2MASTER", aCpoSF2[nI][1], aCpoSF2[nI][2])
				EndIf
			EndIf
		Next
	EndIf
	
	If lFatPos	
		If lRet
			oAux    := oModel:GetModel( "SD2DETAIL" )
			
			// Obtemos a estrutura de dados do cabeçalho
			oStruct := oAux:GetStruct()
			aAux	:= oStruct:GetFields()
			cItem   := "00"

			For nI := 1 To Len( aCpoSD2 )
				oAux:GoLine(nI)
				
				For nJ := 1 To Len( aCpoSD2[nI] )
						
					// Verifica se os campos passados existem na estrutura do cabeçalho
					If !(aCpoSD2[nI][nJ][1] == "D2_ITEM") .And. ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoSD2[nI][nJ][1] ) } ) ) > 0
				
						// È feita a atribuicao do dado aos campo do Model do cabeçalho 
				  		If (SC5->C5_TIPO $ ("6|7") .And.;
							!(AllTrim(aCpoSD2[nI][nJ][1]) $ "D2_ITEM|D2_CODPROD|D2_DESCRI|D2_CODUM|D2_NFORI|D2_SERIORI|D2_ITEMORI|D2_IDENTB6|D2_TOTAL|D2_TES|D2_BRICMS|D2_ICMSRET")) .Or.;
							(SC5->C5_TIPO $ ("3|6|7") .And. aCpoSD2[nI][nJ][1]=="D2_PRCUNI")
							Loop
						EndIf
				
				  		If 	!(AllTrim(aCpoSD2[nI][nJ][1]) $ "D2_VALIPI|D2_VALICM|D2_IPI|D2_PICM|D2_BASEIPI|D2_BASEICM|D2_NFORI|D2_SERIORI|D2_ITEMORI|D2_BASECSL|D2_VALCSLL")
							Loop
						EndIf	  
										
						If oModel:CanSetValue("SD2DETAIL", aCpoSD2[nI][nJ][1]) .And. !(oModel:SetValue("SD2DETAIL", aCpoSD2[nI][nJ][1], aCpoSD2[nI][nJ][2]) )
			
							// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
							// o método SetValue retorna .F.
							aErro := oModel:GetErrorMessage()
							CondHelp(lShowNF,2,aErro[5],aErro[6], "")
							lRet    := .F.
							Exit
			        	EndIf    
						//Incrementa em 1 a segunda barra de progresso
						nIncProgr++
						If  !( lAutoProc )
							oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")
						EndIf
					EndIf
				Next nJ
	
				//Verificar se tem desconto calculado e executar o setvalue para o preco unitario
				If aGrvCalc[nI][1]			
					If ( nPos :=  Ascan(aCpoSD2[nI],{|x| AllTrim(x[1]) =="D2_PRCUNI"})) > 0
						oModel:SetValue("SD2DETAIL", aCpoSD2[nI][nPos][1],CalcDesc( aGrvCalc[nI][2],aCpoSD2[nI][nPos][2]))
											
						//Atualiza os valores da funcao Fiscal com o aCols
				   		MaColsToFis(oModelSD2:aHeader,oModelSD2:aCols,nI,"MT100",.T.)	
				   		
				   		EVAL(bRefresh)
					EndIf
				EndIf

				//Incrementa em 1 a segunda barra de progresso
				nIncProgr++
				If  !( lAutoProc )
					oObjClass:Inc2Progress(STR0243,Str(Min(100, nIncProgr*100/nQtdItens),15, 2)+"%")
				EndIf
				
			Next nI
		EndIf
	EndIf

	If lRet
		//Zera desconto total para evitar recalculos errados
		If oModel:GetValue("SF2DESCON", "DES_VALDES") != 0
			oModel:LoadValue("SF2DESCON", "DES_VALDES", 0)
			MaFisAlt("NF_DESCONTO", 0)
			A030Refresh()
		EndIf
		//Processamento dos descontos item a item
		oAux := oModel:GetModel("SD2DETAIL")
		For nI := 1 To Len( aCpoSD2 )
			oAux:GoLine(nI)
			nJ := aScan(aCpoSD2[nI], {|aLine| aLine[1] == "D2_VALDESC" })
			If aCpoSD2[nI][nJ][2] > 0
				oAux:SetValue("D2_VALDESC", aCpoSD2[nI][nJ][2])
				nJ := aScan(aCpoSD2[nI], {|aLine| aLine[1] == "D2_BASEICM" })
				//Sobrescreve a base icms calculada para a que o usuário informou, para o caso de ele ter alterado manualmente funcionar
				oAux:SetValue("D2_BASEICM", aCpoSD2[nI][nJ][2])
			EndIf
		Next nI
	EndIf

	SmVldNF("SD2", .T.)

	oAux    := oModel:GetModel( "SEADETAIL" )
	bRefresh		:= {|| (A030Refresh()),(Eval(bFolderRefresh)),Eval(bDoRefresh)}	//Efetua o Refresh da NF
	Eval(bRefresh)

	If !lAutoProc .And. Empty(aGrvParc) .And. SC5->C5_BASEDUP > 0
		SC6->(dbSetOrder(1))
		SC6->(SMSeek(xFilial("SC6")+SC5->C5_NUM))
		While SC6->(!Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. ;
								  SC6->C6_NUM == SC5->C5_NUM
			If !Empty(SC6->C6_DESCALC)
				lDesCalc := .T.
			EndIf
		
			SC6->(DbSkip())
		EndDo
		
		SEA->(dbSetOrder(1))
		SEA->(SMSeek(xFilial("SEA")+SC5->C5_NUM))
		//nVlTotal := oModel:GetValue("SF2TOTAIS", "TOT_PEDIDO")
		nVlTotal := Round(MaFisRet(,"NF_BASEDUP"), 2)
		nVlParc := nVlTotal/(oAux:Length()-1)
		If !lRecVEnc
			nBaseDup2 := XSELECT #SUM(EA_VALOR) FROM (TAB SEA ;
									WHERE	EA_FILIAL == ?xFilial("SEA")? .And. ;
											EA_NUM == ?SC5->C5_NUM?)
		EndIf
		nVlTotParc := 0
		nI := 0
		While SEA->(! EoF() .And.	SEA->EA_FILIAL == xFilial("SEA") .And. ;
									SEA->EA_NUM == SC5->C5_NUM)
		    nI++
		    oAux:GoLine(nI)
		    While oAux:IsDeleted() .and. nI  <= oAux:Length()
			    nI++
			    oAux:GoLine(nI)
		    EndDo
		    
			// ao faturar multiplo parcial sempre realizar a atualização dos vencimentos das parcelas
			If SC5->C5_REVENC == "2" .And. !lRecVEnc  .AND. !EMPTY(nVlTotal)
				If !(oModel:SetValue("SEADETAIL", "EA_VENCTO", SEA->EA_VENCTO) )
		
					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
					// o método SetValue retorna .F.
					aErro := oModel:GetErrorMessage()
					CondHelp(lShowNF,2,aErro[5],aErro[6], "")
					lRet    := .F.
					Exit
		
				EndIf
			EndIf
			
			oModel:LoadValue("SEADETAIL", "EA_DESCRI", SEA->EA_DESCRI) 

			// ao faturar multiplo parcial sempre realizar a atualização dos valores das parcelas
			nVlTotParc += Round(nVlParc,nDcEA_VALOR)
			If !lRecVEnc .And. (Empty(nBaseDup2) .Or. nBaseDup2 == nVlTotal) .And.;
				!(oModel:SetValue("SEADETAIL", "EA_VALOR", If(!lDesCalc,SmMoedaPV("EA_VALOR", SEA->EA_VALOR),SmMoedaPV("EA_VALOR", nVlParc)) )) 		
				// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
				// o método SetValue retorna .F.
				aErro := oModel:GetErrorMessage()
				CondHelp(lShowNF,2,aErro[5],aErro[6], "")
				lRet    := .F.
				Exit		
			EndIf
				
			SEA->(dbSkip())
		EndDo
	
		If lDesCalc .And. (nVlTotal - nVlTotParc) <> 0
			oAux:GoLine(oAux:Length())
			If !lRecVEnc .And. !(oModel:SetValue("SEADETAIL", "EA_VALOR", SmMoedaPV("EA_VALOR",Round(nVlParc,nDcEA_VALOR) + (nVlTotal - nVlTotParc)) ))//SEA->EA_VALOR) ) 		
				// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
				// o método SetValue retorna .F.
				aErro := oModel:GetErrorMessage()
				CondHelp(lShowNF,2,aErro[5],aErro[6], "")
				lRet    := .F.
			EndIf
		EndIf	
		
		If VAL(SC5->C5_MOEDAPV) != 1 //Ajusta valor das parcelas conforme a conversão da moeda no PV
			nBasedup := 0
			oAux := oModel:GetModel("SD2DETAIL")
			nLine := oAux:GetLine()
			
			For nI := 1 To oAux:GetQTDLine()
				oAux:GoLine(nI)
				If !oAux:IsDeleted()
					nBasedup += oAux:GetValue("D2_BASEDUP")
				EndIf
			Next
			
			oAux:GoLine(nLine)		
			oAux := oModel:GetModel("SEADETAIL")
			nLine := oAux:GetLine()
			nParcelas := 0
			
			For nI := 1 To oAux:GetQTDLine()
				oAux:GoLine(nI)
				If !oAux:IsDeleted()
					nParcelas += oAux:GetValue("EA_VALOR")
				EndIf
			Next
		
			nBasedup -= nParcelas
			If nBasedup != 0
				nFator := IIF(nBasedup < 0, -0.01, 0.01)
							
				For nI := 1 To oAux:GetQTDLine()
					oAux:GoLine(nI)
					If !oAux:IsDeleted()
						oAux:SetValue("EA_VALOR", oAux:GetValue("EA_VALOR") + nFator)
						nBaseDup -= nFator
						If nBaseDup == 0
							Exit
						EndIf
					EndIf
				Next
			EndIf
			oAux:GoLine(nLine)
		EndIf
	ElseIf !Empty(aGrvParc)
		oAux:SetNoInsertLine(.F.) //DesBloqueia a inserção de linha
		oAux:SetNoDeleteLine(.F.) //DesBloqueia a exclusão de linha
		
		oAux:GoLine(1)
		oAux:DeleteLine(, .T.)
		
		For nI:= oAux:GetQtdLine() To 2 STEP -1
			oAux:GoLine(nI)
			oAux:DeleteLine(.T., .T.)
		Next nI
		
		For nX:= 1 To Len(aGrvParc)
			oAux:AddLine()
			cSEAIte := Soma1(cSEAIte, 2)
			oAux:SetValue("EA_PARCELA", cSEAIte, .T.)
			oAux:SetValue("EA_VENCTO", aGrvParc[nX][2], .T.)
			oAux:SetValue("EA_VALOR", aGrvParc[nX][3], .T.)
			oAux:SetValue("EA_CONDPAG", aGrvParc[nX][4], .T.)
			If Len(aGrvparc[nX]) > 4
				oAux:SetValue("EA_RDNUMPV", aGrvParc[nX][5], .T.)
			EndIf
			If Len(aGrvparc[nX]) > 5
				oAux:SetValue("EA_RDDTCV", aGrvParc[nX][6], .T.)
			EndIf
			If Len(aGrvparc[nX]) > 6
				oAux:SetValue("EA_RDNUMCV", aGrvParc[nX][7], .T.)
			Endif
			If Len(aGrvparc[nX]) > 7
				oAux:SetValue("EA_RDAUT", aGrvParc[nX][8], .T.)
			EndIf
		Next nX
		
		oAux:SetNoInsertLine(.T.) //Bloqueia a inserção de linha
		oAux:SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
	EndIf
	//Exibe a tela da NF para faturar a nf.
	If lShowNF
		If lRet
			If lFatPos
				cViewDef := "SM4M030P"
			Else
				cViewDef := "SM4M030F"
			EndIf	
			
			If !lFatPos .And. CatFinDif()
				CondHelp(lShowNF,2,,STR0273,STR0274)// "O campo Categoria da aba Titulos a Receber está em branco, os pedidos selecionados contem categorias divergentes."###"Preencher o campo ao realizar o faturamento"
			EndIf
			MaFisCanSum(.T.)
			nRet := FWExecView(STR0006, cViewDef, MODEL_OPERATION_INSERT, , , , , , , , , oModel)
		Else
			nRet := 1
		EndIf
	Else
		If lRet
			Private lShowView := .F. //Para não exibir controles visuais
			If ( lRet := oModel:VldData() )
		
				// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
				lRet := oModel:CommitData()
				cNumNF := oModel:GetValue("SF2MASTER", "F2_DOC")
			EndIf
			
			If lRet
				nRet := 0
			Else
				// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
				aErro := oModel:GetErrorMessage()
				nRet := 1	
			EndIf
		Else
			nRet := 1
		EndIf
	EndIf
	//Forçar o unlock da numnf. Para que, caso alguma validação tenha falhado, o arquivo não fique preso
	NFeUnlock()
	
	If nRet == 0
		aPedRec:={}
		aAdd(aNotas,{SF2->(Recno()),SF2->F2_SERIE,SF2->F2_DOC})
		For nI :=1 To Len(aCpoSC9)
		
			If Ascan(aPedRec,{ |x| Alltrim(x)==aCpoSC9[nI][1]}) == 0
				AADD(aPedRec,{aCpoSC9[nI][1]})
			EndIf
							
			Reclock("SC9",.T.)
			SC9->C9_FILIAL  := xFilial("SC9")
			SC9->C9_DOC     := SF2->F2_DOC
			SC9->C9_SERIE   := SF2->F2_SERIE
			SC9->C9_PEDIDO  := aCpoSC9[nI][1]
			SC9->C9_ITEM    := aCpoSC9[nI][2]
			SC9->C9_CODPROD := aCpoSC9[nI][3]
			SC9->C9_QUANT   := aCpoSC9[nI][4]
			If !EMPTY(aCpoSC9[nI][1]) .AND. LEN(aCpoSC9[nI][1]) == 6
				Iif(GetMoedaPV(aCpoSC9[nI][1])!= 1, SC9->C9_MOEDA   := aCpoSC9[nI][5],"") 
				Iif(GetMoedaPV(aCpoSC9[nI][1])!= 1, SC9->C9_TXMOEDA := aCpoSC9[nI][6],"")
			Else
				Iif(SuperGetMV("MV_MOEDAPV")!= 1, SC9->C9_MOEDA   := aCpoSC9[nI][5],"") 
				Iif(SuperGetMV("MV_MOEDAPV")!= 1, SC9->C9_TXMOEDA := aCpoSC9[nI][6],"")
			EndIf
			MsUnlock()
			
			dbSelectArea("SC6")
			dbSetOrder(1)
			If SMSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM) //Substr(SC9->C9_ITEM,2)
				Reclock("SC6",.F.)
				SC6->C6_QTDFAT += SC9->C9_QUANT
				MsUnlock() 
	
				dbSelectArea("SF4")
				SMSeek(xFilial("SF4")+SC6->C6_TES)
				If 	SF4->F4_ESTOQUE == "1" .And. ;
					SMSeekSB2(SC6->C6_CODPROD,SC6->C6_LOCAL,SC6->C6_FILIAL,SC6->C6_LOTE,SC6->C6_DTVALID,SC6->C6_DTFABRI)
					RecLock("SB2",.F.)
					SB2->B2_SALPV -= SC9->C9_QUANT
					MsUnlock()
					lIntegEst := .T.
				EndIf					
				
			EndIf
		Next nI

		If lIntegEst
			SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
		EndIf

		//Atualiza Status do Pedido de Venda - Por Daniel Matos - 19/06/08
		FAtuStaSC5(aPedRec)
	EndIf
	Pergunte("M4M010",.F.)
	
	//Calcula o Percentual calculado e grava no campo PDESCAL
	SC6->(DbSelectArea("SC6"))
	SC6->(DbSetOrder(1))
	SC6->(SMSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM))
	While SC6->(!Eof()) .And. SC6->C6_NUM == SC9->C9_PEDIDO
		nPercFinal := 100 - (CalcDesc(SC6->C6_DESCALC, SC6->C6_PRCUNI) * 100 ) / SC6->C6_PRCUNI 
		RecLock("SC6",.F.)
		SC6->C6_PDESCAL := nPercFinal
		MsUnlock()
		SC6->(DbSkip())
	EndDo
	
	bDoRefresh := bDoRefreshBak// backup do code block do bFolderRefresh
	bRefresh := bRefreshBak  // restaura o code block do brefresh
	aErrorMsg := aErro
	MaFisCanSum(lMaFisCan)
	SmIsFat(lisFat)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FDtValida
Função datavalida() do First para utilizar o SEA no pedido de venda (SC5) ou no documento de saída (SF2)
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function FDtValida()
Local dRet       := dDataBase()
Local cPessoa    := ""
Local oModel     := FWModelActive()

If oModel:GetId() == "SM4M010"
	cPessoa := M->C5_PESSOA
ElseIf oModel:GetId() == "SM4M030"
	cPessoa := M->F2_PESSOA
EndIf

dRet := DataValida(M->EA_VENCTO, POSICIONE("SA1",1,cPessoa,"A1_VENCIM"))

Return dRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MySM4M010
Exemplo de importacao de dados para um pedido de venda
para um rotina desenvolvida em MVC

@author Wilson Jorge Tedokon
@since 24/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------

Function MySM4M010()
Local   aSay     := {}
Local   aButton  := {}
Local   nOpc     := 0
Local   Titulo   := 'IMPORTACAO DE PEDIDO DE VENDA'
Local   cDesc1   := 'Esta rotina executa a importacao de pedido de venda'
Local   cDesc2   := ''
Local   cDesc3   := ''
Local   lOk      := .T.

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )

aAdd( aButton, { 1, .T., { |o| nOpc := 1, o:oWnd:End() } } )
aAdd( aButton, { 2, .T., { |o| o:oWnd:End()            } } )

FormBatch( Titulo, aSay, aButton )

If nOpc == 1

	Processa( { || lOk := Runproc() },'Aguarde','Processando...',.F.)

	If lOk
		MsgInfo( 'Processamento terminado com sucesso.', 'ATENÇÃO' )

	Else
		MsgStop( 'Processamento realizado com problemas.', 'ATENÇÃO' )

	EndIf

EndIf

Return NIL


//-------------------------------------------------------------------
Static Function Runproc()
Local lRet     := .T.
Local aCposCab := {}
Local aCposDet := {}
Local aCposFin := {}
Local aAux     := {}
Local nOpc     := 3 // Incluir
//Local nOpc     := 4 // Alterar
//Local nOpc     := 5 // Excluir

aCposCab := {}
aCposDet := {}
aAdd( aCposCab, { 'C5_NUM'     , '000176' } )
aAdd( aCposCab, { 'C5_TIPO'    , '1' } )
aAdd( aCposCab, { 'C5_EMISSAO' , dDataBase()} )
aAdd( aCposCab, { 'C5_PESSOA'  , 'C00001' } )
aAdd( aCposCab, { 'C5_ESPECIE' , 'NF' } )

aAux := {}
aAdd( aAux, { 'C6_ITEM'    , '01'             } )
aAdd( aAux, { 'C6_CODPROD' , '000001'         } )
aAdd( aAux, { 'C6_QUANT'   , 2                } )
aAdd( aAux, { 'C6_PRCUNI'  , 200              } )
aAdd( aAux, { 'C6_TES'     , '501'            } )
aAdd( aCposDet, aAux )

aAux := {}
aAdd( aAux, { 'C6_ITEM'    , '02'             } )
aAdd( aAux, { 'C6_CODPROD' , '000002'         } )
aAdd( aAux, { 'C6_QUANT'   , 3                } )
aAdd( aAux, { 'C6_PRCUNI'  , 44               } )
aAdd( aAux, { 'C6_TES'     , '501'            } )
aAdd( aCposDet, aAux )

aAdd( aCposFin, { 'FIN_COND'   , '003' } )
aAdd( aCposFin, { 'FIN_CODCAT' , '0101'} )
aAdd( aCposFin, { 'FIN_MOEDA'  , '1' } )

If nOpc <> 3 
	dbSelectArea( 'SC5' )
	dbSetOrder( 1 )
	
	SMSeek(xFilial("SC5")+aCposCab[1][2])
EndIf

If !Import( 'SC5', 'SC6', aCposCab, aCposDet, aCposFin, nOpc )
	lRet := .F.
EndIf

Return lRet


//-------------------------------------------------------------------
Static Function Import(  cMaster, cDetail, aCpoMaster, aCpoDetail, aCpoFin, nOpc )
Local  oModel, oAux, oStruct
Local  nI        := 0
Local  nJ        := 0
Local  nPos      := 0
Local  lRet      := .T.
Local  aAux	     := {}
Local  aC  	     := {}
Local  aH        := {}
Local  nItErro   := 0
Local  lAux      := .T.

dbSelectArea( cDetail )
dbSetOrder( 1 )

dbSelectArea( cMaster )
dbSetOrder( 1 )

// Aqui ocorre o instanciamento do modelo de dados (Model)
// Neste exemplo instanciamos o modelo de dados do fonte COMP022_MVC
// que é a rotina de manutenção de musicas
oModel := FWLoadModel( 'SM4M010' )

// Temos que definir qual a operação deseja: 3 – Inclusão / 4 – Alteração / 5 - Exclusão
oModel:SetOperation( nOpc )

// Antes de atribuirmos os valores dos campos temos que ativar o modelo
oModel:Activate()

// Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
oAux    := oModel:GetModel( cMaster + 'MASTER' )

// Obtemos a estrutura de dados do cabeçalho
oStruct := oAux:GetStruct()
aAux	:= oStruct:GetFields()

If nOpc <> 5
	If lRet
		For nI := 1 To Len( aCpoMaster )
	
			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoMaster[nI][1] ) } ) ) > 0
	
				// È feita a atribuicao do dado aos campo do Model do cabeçalho
				If !( lAux := oModel:SetValue( cMaster + 'MASTER', aCpoMaster[nI][1], aCpoMaster[nI][2] ) )
	
					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
					// o método SetValue retorna .F.
					lRet    := .F.
					Exit
	
				EndIf
			EndIf
		Next
	EndIf
	
	If lRet
		// Intanciamos apenas a parte do modelo referente aos dados do item
		oAux     := oModel:GetModel( cDetail + 'DETAIL' )
	
		// Obtemos a estrutura de dados do item
		oStruct  := oAux:GetStruct()
		aAux	 := oStruct:GetFields()
	
		nItErro  := 0
	
		For nI := 1 To Len( aCpoDetail )
			// Incluímos uma linha nova
			// ATENCAO: O itens são criados em uma estrura de grid (FORMGRID), portanto já é criada uma primeira linha
			//branco automaticamente, desta forma começamos a inserir novas linhas a partir da 2ª vez
	
	//		If nI > 1
			If nI > oAux:GetQtdLine()
	
				// Incluimos uma nova linha de item
	
				If  ( nItErro := oAux:AddLine() ) <> nI
	
					// Se por algum motivo o metodo AddLine() não consegue incluir a linha,
					// ele retorna a quantidade de linhas já
					// existem no grid. Se conseguir retorna a quantidade mais 1
					lRet    := .F.
					Exit
	
				EndIf
	        Else
				oAux:GoLine(nI)
			EndIf
	
			For nJ := 1 To Len( aCpoDetail[nI] )
	
			// Verifica se os campos passados existem na estrutura de item
				If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoDetail[nI][nJ][1] ) } ) ) > 0
	
					If !( lAux := oModel:SetValue( cDetail + 'DETAIL', aCpoDetail[nI][nJ][1], aCpoDetail[nI][nJ][2] ) )
	
						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
						// o método SetValue retorna .F.
						lRet    := .F.
						nItErro := nI
						Exit
	
					EndIf
				EndIf
			Next
	
			If !lRet
				Exit
			EndIf
	
		Next
		
		If oAux:GetQtdLine() > Len( aCpoDetail )
			nIniDel := Len( aCpoDetail ) + 1
			For nI := nIniDel to oAux:GetQtdLine()
				oAux:GoLine(nI)
				If !oAux:DeleteLine()
					lRet    := .F.
					nItErro := nI
					Exit
				EndIf
			Next nI
		EndIf
	
	EndIf
	
	If lRet
		// Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
		oAux    := oModel:GetModel( 'SC5FINANC' )
		
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
		
		For nI := 1 To Len( aCpoFin )
	
			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoFin[nI][1] ) } ) ) > 0
	
				// È feita a atribuicao do dado aos campo do Model do cabeçalho
				If !( lAux := oModel:SetValue( 'SC5FINANC', aCpoFin[nI][1], aCpoFin[nI][2] ) )
	
					// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
					// o método SetValue retorna .F.
					lRet    := .F.
					Exit
	
				EndIf
			EndIf
		Next
	EndIf
EndIf
	
If lRet

	// Faz-se a validação dos dados, note que diferentemente das tradicionais "rotinas automáticas"
	// neste momento os dados não são gravados, são somente validados.
	If ( lRet := oModel:VldData() )

		// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
		lRet := oModel:CommitData()

	EndIf
EndIf

If !lRet

	// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
	aErro   := oModel:GetErrorMessage()

	// A estrutura do vetor com erro é:
	//  [1] Id do formulário de origem
	//  [2] Id do campo de origem
	//  [3] Id do formulário de erro
	//  [4] Id do campo de erro
	//  [5] Id do erro
	//  [6] mensagem do erro
	//  [7] mensagem da solução
	//  [8] Valor atribuido
	//  [9] Valor anterior

	AutoGrLog( "Id do formulário de origem:" + ' [' + AllTrim( aErro[1]  ) + ']' )
	AutoGrLog( "Id do campo de origem:     " + ' [' + AllTrim( aErro[2]  ) + ']' )
	AutoGrLog( "Id do formulário de erro:  " + ' [' + AllTrim( aErro[3]  ) + ']' )
	AutoGrLog( "Id do campo de erro:       " + ' [' + AllTrim( aErro[4]  ) + ']' )
	AutoGrLog( "Id do erro:                " + ' [' + AllTrim( aErro[5]  ) + ']' )
	AutoGrLog( "Mensagem do erro:          " + ' [' + AllTrim( aErro[6]  ) + ']' )
	AutoGrLog( "Mensagem da solução:       " + ' [' + AllTrim( aErro[7]  ) + ']' )
	AutoGrLog( "Valor atribuido:           " + ' [' + AllTrim( aErro[8]  ) + ']' )
	AutoGrLog( "Valor anterior:            " + ' [' + AllTrim( aErro[9]  ) + ']' )

	If nItErro > 0
		AutoGrLog( "Erro no Item:              " + ' [' + AllTrim( Str( nItErro  ) ) + ']' )
	EndIf

	MostraErro()

EndIf

// Desativamos o Model
oModel:DeActivate()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010Sald
Gatilho para atualizar o campo SALDO EM ESTOQUE(C6_QATU)
@param Chave da pesquisa
@author Wilson Jorge Tedokon
@since 21/03/2011 
@version 1.0
/*/
//-------------------------------------------------------------------

Function M4M010Sald(cChavePes)
Local nRet       := 0
Local aArea      := GetAreas({"SC6", "SB2", "SF4"})
Local cTipoSaldo := SuperGetMV("MV_PVSALDO", .F., "1") //"Utiliza saldo em estoque no pedido de venda (1=Saldo Atual, 2=Saldo Atual - Empenho)"
Local nQuantIt
Local oModel

DbSelectArea("SB2") // Saldo em Estoque
DbSetOrder(1) //B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE

If SMSeek(xFilial("SB2")+cChavePes)
	If cTipoSaldo == "1" .Or. IsInCallStack("SM4M090")
		nRet := SB2->B2_QATU
	ElseIf cTipoSaldo == "2" .Or. cTipoSaldo == "3" 
		nRet := SB2->(B2_QATU - B2_SALOPS - B2_SALPV)
		oModel := FWModelActive()
		//Caso seja uma alteração, o saldo exibido para o pedido não pode considerar a quantidade usada no próprio pedido
		//Caso seja um orçamento, o saldo já não é considerado de qualquer forma.
		If !(SC5->C5_STATUS $ "7|8") .And. ValType(oModel) == "O" .And. oModel:GetID() == "SM4M010" .And. oModel:GetOperation() == MODEL_OPERATION_UPDATE
			nQuantIt := 0
			DbSelectArea("SC6")
			DbSetOrder(1)
			If SC6->( SMSeek(xFilial("SC6")+SC5->C5_NUM))
				While 	SC6->( !Eof() ) .And.;
						SC6->C6_FILIAL == SC5->C5_FILIAL .And. SC6->C6_NUM == SC5->C5_NUM
				If C6_CODPROD + C6_LOCAL + C6_LOTE == cChavePes ;
					.And. Posicione("SF4", 1, C6_TES, "F4_ESTOQUE") == "1"
					//
					nQuantIt += C6_QUANT
				EndIf
				dbSkip()
			End
			EndIf	
			nRet += nQuantIt
		Endif
	EndIf
EndIf

RestAreas(aArea)
Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Marca
Função para marcar e atualizar o flag de seleção 
@param Array com os itens
@param Linha selecionada
@param Objeto de browse
@author Wilson Jorge Tedokon
@since 29/03/2011 
@version 1.0
/*/
//-------------------------------------------------------------------
Static function Marca(aItens,nAt,oBrw)

aItens[nAt,1] := !aItens[nAt,1] 

oBrw:Refresh() 
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} aAddItens 
Função para marcar e atualizar o flag de seleção 
@param Array com os itens
@param Array auxiliar
@param Tipo de origem(1- Documento de entrada / 2 - Documento de saída)
@param Objeto do modelo
@author Wilson Jorge Tedokon
@since 29/03/2011 
@version 1.0
/*/
//-------------------------------------------------------------------
Static function aAddItens(aItens, aAuxRec, cTipo, oModel)
Local nItem      := 0
Local nI         := 0
Local oModelSC6  := oModel:GetModel("SC6DETAIL")
Local oModelFIN  := oModel:GetModel("SC5FINANC") // Financeiro
Local oModelSEA  := oModel:GetModel("SEADETAIL") // Vencimentos
Local cItem      := "00"
Local nLine      := oModelSC6:GetLine()
Local lIncLine	:= .T. //Linha Incluida com sucesso?
Local lGrava		:= .T. //Utilizado somente em notas de complemento
Local lContinua	:= .T.
Local lRet := .T.

For nI := 1 to Len(aItens)
	If cTipo == "1"
		If aItens[nI][1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica linhas do Grid
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			oModelSC6:GoLine(oModelSC6:GetQtdLine())

			Do Case
				Case oModelSC6:GetQtdLine() > 1 .And. !Empty(oModel:GetValue("SC6DETAIL", "C6_CODPROD"))
					nItem := oModelSC6:GetQtdLine()
				Case oModelSC6:GetQtdLine() > 1 .And. Empty(oModel:GetValue("SC6DETAIL", "C6_CODPROD"))
					nItem := oModelSC6:GetQtdLine()-1
				Case oModelSC6:GetQtdLine() == 1 .And. !Empty(oModel:GetValue("SC6DETAIL", "C6_CODPROD"))
					nItem := oModelSC6:GetQtdLine()
			EndCase

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria novo item (se apresentar erro na inclusão do item 
			//³ anterior, não soma o contador)  
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If(lIncLine)
				nItem++
			Else
				lIncLine:=.T. //Reinicia variável para análise do próximo item.
			EndIf
			If nItem > oModelSC6:GetQtdLine()
				cItem := oModel:GetValue("SC6DETAIL", "C6_ITEM")
				If oModelSC6:AddLine()<>nItem
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
					lContinua := .F.
					//Caso não consiga prosseguir para próxima linha, sobreescreve o item atual
					//(Que provavelmente está apenas parcialmente preenchido).
					nItem--					
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega Dados
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SD1")
			dbGoto(aAuxRec[nI,1])
			If !Empty(cItem)
				If !oModel:SetValue("SC6DETAIL", "C6_ITEM", Soma1(cItem)) .And. lIncLine .And. lContinua
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
					lContinua := .F.
				EndIf
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_CODPROD", SD1->D1_CODPROD) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_DESCRI", SD1->D1_DESCRI) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_QUANT", aAuxRec[nI,2]) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_PRCUNI", SD1->D1_PRCUNI) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf

			If SF4->(SMSeek(xFilial("SF4")+SD1->D1_TES)) .And. ! Empty(SF4->F4_TESDV)
				If SF4->(SMSeek(xFilial("SF4")+SF4->F4_TESDV)) .And. lIncLine
					If !oModel:SetValue("SC6DETAIL", "C6_TES", SF4->F4_COD) .And. lContinua
						aErro := oModel:GetErrorMessage()
						Help(2,aErro[5],aErro[6], "")
						lContinua := .F.
					EndIf
					MaFisAlt("IT_TES",SF4->F4_COD,nItem)  
				EndIf
			Else
				//TEs de Dev. Não Encontrada.
				lIncLine:= .F.
				Help(2,"TESDEV",STR0212,STR0213)//O Campo TES Dev. não pode estar em Branco, o produto não será incluido no Pedido.###"Preencher o campo F4_TESDEV na TES do Doc. de Origem"	
				
			EndIf   

			If !oModel:SetValue("SC6DETAIL", "C6_LOCAL", SD1->D1_LOCAL) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_IDENTB6", SD1->D1_IDENTB6) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_NFORI", SD1->D1_DOC) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_SERIORI", SD1->D1_SERIE) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_ITEMORI", SD1->D1_ITEM) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SC6DETAIL", "C6_LOTE", SD1->D1_LOTE) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:LoadValue("SC6DETAIL", "C6_DTFABRI", SD1->D1_DTFABRI) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:LoadValue("SC6DETAIL", "C6_DTVALID", SD1->D1_DTVALID) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf			
		 	If !oModel:LoadValue("SC6DETAIL", "C6_CLASFIS", SD1->D1_CLASFIS) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf        
			//Se a Inclusão de linha Foi Ok.
			If(lIncLine)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(oModelSC6:aHeader,oModelSC6:aCols,nItem,"MT100",.F.)
				xMaFisRef("IT_RECORI", "MT100", aAuxRec[nI,1], nItem, "SC6DETAIL")
	
				oModelSEA:DeActivate() // Desativa o grid
				oModelSEA:SetOptional(.T.) // o Folder de títulos será opcional
				oModelSEA:Activate()  // Ativa o Grid
		
				oModelFIN:DeActivate() // Desativa o grid
				oModelFIN:SetOptional(.T.) // o Folder de títulos será opcional
				oModelFIN:Activate()  // Ativa o Grid
			EndIf
		EndIf
	ElseIf cTipo == "2"
		If aItens[nI][1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica linhas do Grid
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			oModelSC6:GoLine(oModelSC6:GetQtdLine())

			Do Case
				Case oModelSC6:GetQtdLine() > 1 .And. !Empty(oModel:GetValue("SC6DETAIL", "C6_CODPROD"))
					nItem := oModelSC6:GetQtdLine()
				Case oModelSC6:GetQtdLine() > 1 .And. Empty(oModel:GetValue("SC6DETAIL", "C6_CODPROD"))
					nItem := oModelSC6:GetQtdLine()-1
				Case oModelSC6:GetQtdLine() == 1 .And. !Empty(oModel:GetValue("SC6DETAIL", "C6_CODPROD"))
					nItem := oModelSC6:GetQtdLine()
			EndCase

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria novo item
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nItem++
			If nItem > oModelSC6:GetQtdLine()
				cItem := oModel:GetValue("SC6DETAIL", "C6_ITEM")
				If oModelSC6:AddLine()<>nItem
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
					//No caso de notas de complemento, não preenche nada caso algo esteja errada na linha anterior
					lGrava := .F.	
					Help(2,"LINHAANT","A Linha anterior não está preenchida corretamente","Preencha a Linha anterior antes de adicionar outra"	)					
				EndIf
			EndIf
			
			If(lGrava)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega Dados
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SD2")
				dbGoto(aAuxRec[nI])
				
				If !Empty(cItem)
					If !oModel:SetValue("SC6DETAIL", "C6_ITEM", Soma1(cItem))
						aErro := oModel:GetErrorMessage()
						Help(2,aErro[5],aErro[6], "")
					EndIf
				EndIf
				If !oModel:SetValue("SC6DETAIL", "C6_CODPROD", SD2->D2_CODPROD)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SC6DETAIL", "C6_DESCRI", SD2->D2_DESCRI)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SC6DETAIL", "C6_CODUM", SD2->D2_CODUM)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SC6DETAIL", "C6_NFORI", SD2->D2_DOC)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SC6DETAIL", "C6_SERIORI", SD2->D2_SERIE)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SC6DETAIL", "C6_ITEMORI", SD2->D2_ITEM)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SC6DETAIL", "C6_IDENTB6", SD2->D2_IDENTB6)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				
				If !oModel:LoadValue("SC6DETAIL", "C6_LOTE", SD2->D2_LOTE)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:LoadValue("SC6DETAIL", "C6_DTFABRI", SD2->D2_DTFABRI)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:LoadValue("SC6DETAIL", "C6_DTVALID", SD2->D2_DTVALID)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf			
			 	If !oModel:LoadValue("SC6DETAIL", "C6_CLASFIS", SD2->D2_CLASFIS)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf   
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(oModelSC6:aHeader,oModelSC6:aCols,nItem,"MT100",.F.)
				xMaFisRef("IT_RECORI", "MT100", aAuxRec[nI], nItem, "SC6DETAIL")
				//oView:Refresh()
			EndIf
		EndIf
	EndIf
Next nI

oModelSC6:GoLine(nLine)

Return (lRet .And. lContinua)

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010INOS
Função para incluir uma ordem de serviço a partir de um pedido de venda
@author Wilson Jorge Tedokon
@since 25/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M010INOS(cAlias,cTitle,nOpcx,lRESTexec)//"Gerar Ordem de Serviço"
Local cNumOS     := ""
Local cItem      := ""
Local cTESServ   := ""
Local cCodServ   := SuperGetMV("MV_CODSERV")
Local nI         := 0
Local nTotalItem := 0
Local aArea      := GetArea()
Local aCab       := {}
Local aItens     := {}
Local aSubItens  := {}
Local aAuxRec    := {}
Local lRet       := .T.

DEFAULT lRESTexec := .F.

If lRet .And. SC5->C5_STATUS == "3"
	Help(2,"JAFATURADO",STR0011,STR0012) //"Este pedido ja foi faturado e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado ou exclua o Documento de Saida referente a este pedido."
	lRet := .F.
EndIf

If lRet .And. SC5->C5_STATUS == "2"
	Help(2,"PVENCERRADO",STR0013,STR0014) //"Este pedido foi encerrado menualmente e nao podera ser alterado ou excluido."###"Verifique o pedido selecionado."
	lRet := .F.
EndIf
	      
If lRet .And. SC5->C5_STATUS == "4" .And. cPaisLoc == "BRA"
	Help(2,"PVBLOQUEADO",STR0107,STR0108) //"Este pedido está bloqueado."###"Para faturar este pedido, ele deverá ser liberado."
	lRet := .F.
EndIf

If lRet .And. SC5->C5_STATUS $ "7|8"
	Help(2,"ORCAMENTO",STR0180,STR0181) //"Não é permitido gerar ordem de serviço a partir de um orçamento."###"Libere o orçamento para pedido de venda."
	lRet := .F.
EndIf

If lRet .And. !Empty(SC5->C5_NUMOS)
	Help(2,"ORDEMSERVICO",STR0184,STR0185) //"Pedido já gerou ordem de serviço."###"Verifique o número da ordem de serviço no pedido de venda."
	lRet := .F.
EndIf

If lRet
	If Empty(cCodServ)
		Help(2,"ORDEMSERVICO",STR0186,STR0187) //"Parâmetro MV_CODSERV não foi informado."###"Informar um código de serviço no parametro MV_CODSERV."
		lRet := .F.
	Else
		DbSelectArea("AA5")
		DbSetOrder(1) //AA5_FILIAL+AA5_CODSER
		
		If SMSeek(xFilial("AA5")+cCodServ)
			If AA5->AA5_PRCCLI <> 100 .And. AA5->AA5_PRCFAB <> 100 
				Help(2,"ORDEMSERVICO",STR0188,STR0189) //"Código de serviço informado no parâmetro MV_CODSERV esta com %Cliente diferente de 100."###"Informar um código de serviço correto no parâmetro MV_CODSERV."
				lRet := .F.
			EndIf
			cTESServ := AA5->AA5_TES
		Else
			Help(2,"ORDEMSERVICO",STR0190,STR0191) //"Código de serviço informado no parâmetro MV_CODSERV não é válido."###"Informar um código de serviço no parâmetro MV_CODSERV."
			lRet := .F.
		EndIf
	EndIf
EndIf

If lRet
	aAdd(aCab , SC5->C5_TABELA)
	aAdd(aCab , SC5->C5_COND)
	
	DbSelectArea("SEA")
	DbSetOrder(1)
	If SMSeek(xFilial("SEA")+SC5->C5_NUM)
		aAdd(aCab , SEA->EA_CODCAT)	
	Else
		aAdd(aCab , "")	
	EndIf

	DbSelectArea("SF4")
	DbSetOrder(1)
	
	DbSelectArea("SC6")
	DbSetOrder(1)
	
	If SC6->( SMSeek(xFilial("SC6")+SC5->C5_NUM))
		While 	SC6->( !Eof() ) .And.;
				SC6->C6_FILIAL == SC5->C5_FILIAL .And. SC6->C6_NUM == SC5->C5_NUM
			
			If SF4->( SMSeek(xFilial("SF4")+SC6->C6_TES)) .And. SF4->F4_GEROS == "1"
				aAdd(aItens,{SC6->C6_CODPROD, SC6->C6_DESCRI})
				aAdd(aSubItens,{	SC6->C6_CODPROD,; 
									SC6->C6_DESCRI,;
									SC6->C6_QUANT,;
									SC6->C6_PRCUNI,;
									SC6->C6_TOTAL,;
									SC6->C6_NUM,;
									SC6->C6_ENTREG,;
									SC6->C6_LOCAL,;
									SC6->C6_LOTE,;
									SC6->C6_DTFABRI,;
									SC6->C6_DTVALID}) 
				aAdd(aAuxRec, SC6->( Recno() ) )
				nTotalItem += SC6->C6_VALBRUT
			EndIf
			
			SC6->( DbSkip() )
		EndDo
		aAdd(aCab , nTotalItem)
		aAdd(aCab , nTotalItem)
	EndIf
	
	If Len(aItens) > 0
		Begin Transaction
	
		SmIncOs(SC5->C5_PESSOA, @cNumOS, aItens, aSubItens, aCab, cCodServ)
		dbSelectArea("SC5")
		RecLock("SC5",.F.)
		SC5->C5_NUMOS := cNumOs
		MsUnlock()
		
		cItem := "00"
		For nI := 1 to Len(aAuxRec)
			cItem := Soma1(cItem)
			DbSelectArea("SC6")
			DbGoTo(aAuxRec[nI])
			RecLock("SC6",.F.)
			SC6->C6_CTRLOS := cNumOs+cItem+cItem
			MsUnlock()
		Next nI
		
		End Transaction
		
		If  lRESTexec
			SmRestResponse('{"message" : "'+ STR0195 + ' ' + STR0196 + '", "serviceorderid" : "' + cNumOs + '"}') //"Ordem de Serviço" ###"incluída."
		Else
		MsgInfo(STR0195 + " " + cNumOs + " " + STR0196) //"Ordem de Serviço" ###"incluída."
		EndIf
	Else
		Help(2,"ORDEMSERVICO",STR0182,STR0183) //"Este pedido não gerou Ordem de Serviço."###"Verifique a TES."
		lRet := .F.
	EndIf
EndIf

RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010DEOS
Função para excluir uma ordem de serviço a partir de um pedido de venda
@author Wilson Jorge Tedokon
@since 25/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M010DEOS(cAlias,cTitle,nOpcx,lRESTexec)//"Excluir Ordem de Serviço"
Local aArea      := GetArea()
Local cNumOs     := ""
Local aRetDelOS  := {}
Local i          := 0
Local nIndex    := 0
Local nRecno    := 0
Local aPed       := {}
Local lRet       := .F.

DEFAULT lRESTexec := .F.

If Empty(SC5->C5_NUMOS)
	HELP(2,"ORDEMSERVICO",STR0182)//"Este pedido não gerou Ordem de Serviço."
Else
	cNumOs := SC5->C5_NUMOS
	
	Begin Transaction
	
	aRetDelOS := SmDelOS(SC5->C5_NUMOS)
	
	If Empty(aRetDelOS) // Se não tiver erro na exclusão da Ordem de Serviço 
		nRecno := SC5->(Recno())
		nIndex := SC5->(IndexOrd())
		SC5->(DbSetOrder(9)) //C5_FILIAL+C5_NUMOS
		If SC5->(SMSeek(xFilial("SC5")+cNumOs)) 
			Do While SC5->(!Eof()) .And. SC5->C5_NUMOS == cNumOs
				aAdd(aPed,SC5->(Recno())) 
				SC5->(DBSkip())
			EndDo
		EndIf
		
		For i := 1 To Len(aPed)
			SC5->(DbGoTo(aPed[i]))
			RecLock("SC5",.F.)		
			SC5->C5_NUMOS := ""
			MsUnlock()
		Next

		SC5->(DbSetOrder(nIndex))
		SC5->(DbGoTo(nRecno))
	Endif
	
	End Transaction
	
	If Empty(aRetDelOS)
		If  lRESTexec
			SmRestResponse('{"message" : "'+ STR0195 + ' ' + STR0197+'", "serviceorderid" : "' + cNumOs + '"}') //"Ordem de Serviço" ###"excluída."
		Else
		MsgInfo(STR0195 + " " + cNumOs + " " + STR0197) //"Ordem de Serviço" ###excluída."
		EndIf

		lRet := .T.
	Else
		HELP(2,aRetDelOS[5],aRetDelOS[6],aRetDelOS[7])
	EndIf
EndIf


RestArea( aArea )
Return lRet




Function VldPVComp(aList)
Local nCount:=0            
Local nX
Local oModel     	:= FWModelActive()
//Local nOperation  := oModel:GetOperation()
Local oModelSC6   := oModel:GetModel("SC6DETAIL")
Local nLine := 0

If M->C5_TIPO $ ("3|6|7")               
	For nX:=1 to len(aList)
		If aList[nX][1]==.T.
			nCount++	
		Endif	
	next nX  
	If nCount > 1
	   lRet:=.F.  
	   HELP(2,"PEDIDO DE COMPLEMENTO",'Pedido de vendas de complemento','Selecione somente um item.')
	   //Alert("Para Nota Fiscal de complemento, devera selecionar somente um item.")
	Else
		lRet:=.T.
	Endif	
Else
	lRet:=.T.
Endif

If oModelSC6:GetQtdLine() >= 1 .And. !Empty(oModel:GetValue("SC6DETAIL","C6_NFORI"))
	nLine := oModelSC6:GetQtdLine()
	oModelSC6:GoLine(1)
	For nX:=1 to len(aList)
		If aList[nX][1]==.T.
			If oModel:GetValue("SC6DETAIL","C6_NFORI") != aList[nx][2] .Or. oModel:GetValue("SC6DETAIL","C6_SERIORI") != aList[nx][3]
				lRet:=.F.  
	      	  	HELP(2,"PEDIDO DE COMPLEMENTO",'Pedido de vendas de complemento','Só é possível incluir itens de uma mesma nota de origem.')
	      	   //Alert("Para Nota Fiscal de complemento, somente itens da mesma nota de origem devem ser selecionados.")
			Endif
		EndIf		
	next nX
	oModelSC6:GoLine(nLine)  
EndIf
         
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FValDesc
Função para validar o campo desconto da pasta Desconto/Despesa/Frete no rodapé, o mesmo deve ser menor que o valor total da nota 
@author Felipe Santiago
@since 27/09/2011
@version 1.0
/*/
// ----------------------------------------------------------------- - -
Function FValDesc()
Local oModel     	:= FWModelActive()
Local lRet      	:= .T.

If oModel:GetId() == "SM4M010"
	lRet := M->DES_VALDES < oModel:GetValue("SC5TOTAIS","TOT_VALMER")
ElseIf oModel:GetId() == "SM4M030"
	lRet := M->DES_VALDES < oModel:GetValue("SF2TOTAIS","TOT_VALMER")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValCodPro
Função para validar o campo Produto do aCols, onde não é permitido preencher este campo enquanto
os campos obrigatórios do cabeçalho não estiverem preenchidos.
@author Felipe Santiago
@since 23/01/2012
@version 1.0
/*/
// ----------------------------------------------------------------- - -
Function ValCodPro()
Local oModel     	:= FWModelActive()
Local lPedido       := (oModel:GetId() == "SM4M010")
Local oCab          := oModel:GetModel(IIF(lPedido, "SC5MASTER", "SF2MASTER"))
Local lRet      	:= .T.

Do Case
	Case Empty(Iif(lPedido, oCab:GetValue("C5_TIPO"), oCab:GetValue("F2_TIPO"))) // Campo Tipo
		HELP(2,"OBRIGAT",STR0073,STR0074) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		lRet := .F.
	Case Empty(Iif(lPedido, oCab:GetValue("C5_PESSOA"), oCab:GetValue("F2_PESSOA"))) // Campo Pessoa
   		HELP(2,"OBRIGAT",STR0073,STR0074) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		lRet := .F.
	Case Empty(Iif(lPedido, oCab:GetValue("C5_ESPECIE"), oCab:GetValue("F2_ESPECIE"))) // Campo Especie	
		HELP(2,"OBRIGAT",STR0073,STR0074) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		lRet := .F.
EndCase            

If lRet  //Tratamento para não permitir informar os produtos diretamente no item da nota, quando for nf de complemento.
   
	If lPedido
		_lExiste := !lIsJob .And. IsInCallStack("M4M010ORIG")
		If M->C5_TIPO $ "3|6|7" .And. !_lExiste .And. Empty(M->(C6_NFORI+C6_SERIORI+C6_ITEMORI))
    		HELP(2,,STR0206,STR0207) //'Nota fiscal de complemento.'###'Selecione o produto através do botão Doc Orig existente em Ações relacionadas' 
        lRet:=.F.
    	Endif
    Else
    	If !SmIsFat()
    		_lExiste := !lIsJob .And. IsInCallStack("M4M030ORIG")
 		   	If M->F2_TIPO $ "3|6|7" .And. !_lExiste .And. (Readvar() == "M->D2_CODPROD")
    			HELP(2,,STR0206,STR0208) //'Nota fiscal de complemento.'###'Selecione o produto através do botão Origem existente em Ações relacionadas' 
	        lRet:=.F.
    		Endif	
    	Endif	
	Endif        
Endif	

Return lRet     

//-------------------------------------------------------------------
/*/{Protheus.doc} isInadi
Análise inadimplência do cliente com base no parâmetro MV_CLIINADI
@author Raphael Augusto Ferreira
@since 12/06/2012
@version 1.0 
@param  cCodPessoa Código da pessoa 
        lVenc   	
/*/
//-------------------------------------------------------------------

Function isInadi(cCodPessoa,lVenc,lAviso,lValid)
Local lRet 	   		:= .F.
Local aAreaSE1		:= SE1->(GetArea())  
Local nAtraso  		:= SuperGetMV("MV_CLIINADI")
Local nDias			:= 0   
Local cVenc			:= ""
DEFAULT lVenc      := .F. 	// .T. Considera vencimento original / .F. Considera vencimento real   
DEFAULT lAviso     := .F.
DEFAULT lValid     := .T.


PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()
    
DbSelectArea("SE1")
DBSetOrder(2)   
SMSeek(xFilial("SE1")+cCodPessoa)
Iif (lVenc,cVenc := "dDatabase - SE1->E1_VENCORI ",cVenc :=  "dDatabase - SE1->E1_VENCREA ") 

If nAtraso > 0

	While !SE1->(EOF()) .And. SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_PESSOA == cCodPessoa  
	
   		If ValTpEsp(SE1->E1_TIPO, .T.) // Desconsidera os títulos especiais			
			SE1->(DbSkip())
			Loop
		EndIf       
		
		If SE1->E1_SALDO > 0 .And. &(cVenc) > nAtraso // Somente titutlos com saldo
		    lRet := .T.
		EndIf     
		
		If lRet   
			If lAviso
				If IsInCallStack("M4M010Grv") .Or. IsInCallStack("M4010LiOrc") // Análise feita no pedido de venda
					HELP(2,"CLIINADI",STR0209,STR0210) //"Cliente inadimplente."###"Libere o pedido de venda ou baixe os títulos vencidos em nome do cliente."
				Else
					HELP(2,"CLIINADI",STR0209,STR0211) //"Cliente inadimplente."###"Baixe os títulos vencidos em nome do cliente."
				EndIf
			EndIf
		    Exit
		EndIf
	   SE1->(DbSkip())
	EndDo
EndIf

If !lValid
	lRet := .T.
EndIf 
                         
RestArea (aAreaSE1)
Return  lRet           

//-------------------------------------------------------------------
/*/{Protheus.doc} SaldEstoque
Avalia o saldo em estoque dos itens do pedido de venda/orçamento
@author Raphael Augusto Ferreira
@since 20/06/2012
@version 1.0 
@param  

/*/
//-------------------------------------------------------------------


Function SaldEstoque()
Local aAreaSC6 := GetArea()
Local aHeaderSC6 := CriaAhead("SC6")
Local bCondic := {|| !SC6->(Eof())	.And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == SC5->C5_NUM}
Local lVLotPed   := SuperGetMV("MV_VLOTPED") == "S"
Local lRet := .T.
Private oGetD

oGetD         := GetDadosFirst():New()
oGetD:aHeader := aHeaderSC6
oGetD:aCols   := {}
oGetD:nAT     := 0    

BuildAcols("SC6",1,SC5->C5_NUM,aHeaderSC6,bCondic,,oGetD)
 
DbSelectArea("SC6")
SC6->(DbGoTop())
SC6->(DbSetOrder(1))
SC6->(SMSeek( xFilial("SC6") + SC5->C5_NUM))

While  	!SC6->(Eof())	.And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == SC5->C5_NUM 
	oGetD:nAT++
	     
	If lVLotPed .And. !Empty(SC6->C6_LOTE) ;
		.And. SmUseLote(SC6->C6_CODPROD) $ "L/F" .AND.;
		POSICIONE("SF4",1,SC6->C6_TES,"F4_ESTOQUE") == "1"
		//
	 	lRet := SmVldDtLot("SC6",oGetD,,oGetD:nAT)
	EndIf
	
	// Valida o saldo em estoque para ser liberado	                                
	If lRet
		lRet := SmSaldPvEm(SC6->C6_CODPROD,SC6->C6_LOCAL,SC6->C6_QUANT,,SC6->C6_TES,SC6->C6_LOTE)
	EndIf
	
	If !lRet
		Exit
	EndIf
	
	SC6->(dbSkip())		
EndDo 	
RestArea(aAreaSC6)
Return  lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |VldDesSC6 ³David Moraes                º Data ³  29/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se os campos descontos estão preenchidos          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³lDesCalc = Origem Desconto Calculado              		      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldDesSC6(lDesCalc)
Local oModel     	:= FWModelActive()
Local nOperation  := oModel:GetOperation()
Local oModelSC6   := oModel:GetModel("SC6DETAIL")
Local lRet      	:= .T.
Local nCtd         := 0

For nCtd := 1 to oModelSC6:GetQtdLine()
	If !oModelSC6:IsDeleted()
		If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
			If lDesCalc
				If !Empty(oModel:GetValue("SC6DETAIL","C6_DESCONT")) .Or. !Empty(oModel:GetValue("SC6DETAIL","C6_VALDESC"))
				 	Help(2,"DESCALC",STR0220,STR0222)//"O campo Desconto Calculado não pode ser preenchido!","Verifique o campo Valor de Desconto"
				 	lRet := .F.
				EndIf
			Else
				//%Desc. Calculado e Desconto Calculado 
				If !Empty(oModel:GetValue("SC6DETAIL","C6_DESCALC")) .Or. !Empty(oModel:GetValue("SC6DETAIL","C6_PDESCAL"))
					Help(2,"DESCALC",STR0221,STR0223)//"O campo Desconto não pode ser preenchido!","Verifique o Campo Desconto Calculado"
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
Next nCtd

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4DelOP
Desvincula todas as OPs com o campo C2_PEDIDO preenchidos com o
número do pedido recebido no parâmetro
@author Felipe Leno
@since 06/08/2012
@param  cNumPed TIPO: CHARACTER Número do pedido.
/*/
//-------------------------------------------------------------------
Static Function M4DelOP(cNumPed)
Local aArea	:= GetArea()
Local aAreaC2	:= SC2->(GetArea())
Local aSnapShot
Local oTLogger := SmGetTblogger("database")

DBSelectArea("SC2")
DBSetOrder(4) //Filial+Pedido
DBGoTop()

//Deleta todas as OPs vinculadas
While SMSeek(xFilial("SC2")+cNumPed)
	
	aSnapShot := SmTabSnapShot("SC2")
	RecLock("SC2",.F.)
	C2_PEDIDO := ""
	MsUnlock()
	oTLogger:Update("SC2", aSnapShot)
	
EndDo

RestArea(aAreaC2)
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MQuaCub
Calcula metro quadrado ou cúbico
@author Raphael Augustos
@since 26/03/2013
/*/
//-------------------------------------------------------------------

Function MQuaCub()
Local nRet       := M->C6_QUANT
Local nProf      := M->C6_PROFUND
Local nComprim   := M->C6_COMPRIM
Local nAltu      := M->C6_ALTURA
Local cParam     := SuperGetMV("MV_QUADCUB")

If cParam == "M2"
	nRet       := nAltu * nComprim
ElseIf cParam == "M3"
	nRet       := nAltu * nComprim * nProf
EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldRatGrid
Verifica se os campos frete, despesas e descontos estão em branco.
Exibindo uma mensagem caso algum deles esteja preenchido.

Esta validação é usada para impedir que itens sejam inseridos, modificados ou deletados
depois que um destes campos for informado, impedindo assim, problemas com o rateio dos
valores nos itens

@return Verdadeiro se estão em branco, falso se não
@author Thiago Oliveira Santos
@since 05/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------I
Function VldRatGrid()
Local lRet       := .T.

If !SmIsFat() .And. MaFisFound("NF")
	If !Empty(MaFisRet(,"NF_FRETE")) .Or. ;
		!Empty(MaFisRet(,"NF_OUTDESP")) .Or. ;
		!Empty(MaFisRet(,"NF_SEGURO")) .Or. ;
		!Empty(MaFisRet(,"NF_DESPESA"))
	
		HELP(2,"NOEXCITEM",STR0230, STR0231)
		lRet:=.F.
	EndIf
EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} m4m010VlUF
Função para validação da do campo C6_UFDEST

@return Verdadeiro se validou, falso se não.
@author Thiago Oliveira Santos
@since 12/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function m4m010VlUF()
Local aArea      := GetArea()
Local lRet       := VldUFAmb(M->C5_PESSOA)

If lRet
	lRet := A030VFold("NF_UFDEST",IIF(Empty(M->C5_UFDEST),POSICIONE("SA1", 1, M->C5_PESSOA, "A1_EST"), M->C5_UFDEST))
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldPrcBrut
Função executada ao modificar o valor do preço bruto
O cálculo fica a cargo do smallxfis. Esta função simplesmente condiciona o valor total
da mercadoria para 100 fazendo com que os valores apurados de ipi e icmsst sejam
equivalentes a percentuais e, desta forma, podermos utilizá-los
para remover a proporcionalidade deles do preço bruto e chegar ao preço unitário
    
As contas buscarão, por meio da divisão, remover a proporcionalidade destes valores de dentro
do preço bruto, chegando assim ao preço unitário sem desconto

@param nPrcBruto Valor bruto

@return nRet Preço unitário

@author thiago.santos
@since 06/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function VldPrcBrut(nPrcBruto)
Local aArea       := GetArea()
Local oModel      := FwModelActive()
Local cModelItens := IIF(SmIsFat() .Or. IsInCallStack("SM4M030") , "SD2DETAIL", "SC6DETAIL")
Local lRet        := .T.

If ValType(oModel) != "U"
	Default nPrcBruto := IIF(cModelItens == "SD2DETAIL", 0,oModel:GetValue(cModelItens, "C6_PRCBRUT"))
	
	oModel := oModel:GetModel(cModelItens)
	
	If nPrcBruto > 0  .And. !Empty(oModel:GetValue("C6_CODPROD")) .And. MaFisRet(n,"IT_QUANT") > 0 
		//------------------------------------------------------------------------
		// Thiago: Envolver desconto, frete ou despesas nos cálculos abaixo é possível,
		// Mas implica na resolução de um sistema de equações de segundo grau, o que tornará
		// o processo bem complicado e a implementação é inviável no momento
		//------------------------------------------------------------------------ 
		If MaFisRet(,"NF_FRETE") == 0 .And. MaFisRet(,"NF_DESPESA") == 0 .And. MaFisRet(,"NF_OUTDESP") == 0
	
			nPrcUni := PrcUniRev(nPrcBruto,oModel)
			MaFisRef("IT_PRCUNI", "MT100", nPrcUni)
			MaFisRef("IT_VALMERC", "MT100", Round(nPrcUni*MaFisRet(n, "IT_QUANT"), 2))
	
			oModel:LoadValue("C6_PRCUNI", nPrcUni)
			oModel:LoadValue("C6_TOTAL", MaFisRet(n, "IT_VALMERC"))
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PrcUniRev
Cálculo reverso do preço unitário.
IMPORTANTE: O cálculo determina o preço unitário a partir de um preço bruto
de uma unidade do produto. No entanto, é necessário considerar a quantidade
informada pelo usuário nos cálculos, pois o impacto da mesma no arredondamento
poderia implicar em pequenas diferenças cumulativas no valor final.
Ex: para quantidade 1, diferença de R$ 0,01. para 10, de R$ 0,10, para mil, de R$ 1,00.
Para evitar isso, a quantidade informada é considerada nos cálculos efetuados, fazendo
com que diferenças devidas a arredondamento permaneçam as menores possíveis.

A IDÉIA DO CÁLCULO:

O cálculo efetuado é o seguinte:

PREÇO_UNITÁRIO =  PREÇO_BRUTO - DIFERENÇAS_CONSTANTES
                  -----------------------------------
                        DIFERENÇAS_PROPORCIONAIS

DIFERENÇAS_CONSTANTES são valores que não dependem do preço unitário, apenas da quantidade
Exemplo: IPI de pauta e ICMSST de pauta.

DIFERENÇAS_PROPORCIONAIS são valores que dependem do preço unitário e da quantidade
Exemplo: IPI por alíquota, ICMSST por alíquota e descontos

O algoritmo desta função procura determinar o que é diferença constante e o que é proporcional,
analisando retornos da função MafisRet (a partir de um teste de hipótese onde supõe-se que o
preço unitário é 100) e de configurações da TES e da Substituição Tributária.

O que for determinado como constante é descontado imediatamente do preço bruto, o que é considerado
proporcional é somado ou subtraído do divisor. O divisor SEMPRE irá trabalhar com valores percentuais.
Ex: Seu valor inicial é 100. Se for adicionado IPI de 10%, passa a ser 110, etc...

Todos os valores obtidos devem estar totalmente preparados para serem aplicados diretamente sobre o 
preo unitário. Isso significa que, se algum valor, no processo normal de cálculo (preço unitário -> preço bruto)
Sofrer influencia de algum percentual, a mesma deve ser compensada antes do valor ser descontado do preço bruto
ou ser adicionado ao divisor.

Exemplo:

	Temos ICMSST com alíquota de 18%, MVA 130% e redução da base para 90%. Então, antes de
	somar a alíquota ao divisor, temos que compensar estes outros multiplicadores, da seguinte
	forma:
	
	ALÍQUOTA * (MVA / 100) * (Redução / 100) = 18 * 130 * 90 / 10000 = 21,06

	Com isso, a influência deste multiplicadores foi removida, e o valor poderá ser aplicado ao
	divisor pois está no mesmo "nível" de aplicação do preço unitário. O mesmo vale para diferenças constantes.

SOBRE IPI NA BASE DO ST

	Este detalhe deve ser tratado com cuidado, levando em conta que o ipi ou o st podem ser de pauta.
	Se o ipi for de pauta, então ele é uma diferença constante. Neste caso, se o ST for por alíquota,
	então é necessário compensar a influência do ST sobre o IPI e subtrair o resultado do preço bruto.
	
	Exemplo:
	
	Tomando o valor calculado acima, temos uma alíquota de ST compensada de 21,06 %. Tomando um
	IPI de pauta de R$ 1,00, temos:
	
	IPI COMPENSADO = 1,00 * 21,06 / 100 = 0,2106
	
	Este é o valor a ser descontado do preço bruto.
	
	Se o ipi for de pauta e o ST também, então na prática o IPI não vai entrar na base do St e não há
	o que compensar.
	
	Finalmente, se ambos os impostos for por alíquota, então o valor compensado do ST deve ser multiplicado
	por 

SOBRE ICMS ST E ICMS

	Normalmente, o sistema calcula o valor do ST como sendo (normalmente):
	
	ALÍQUOTA_ST*BASE_ST - ALÍQUOTA_ICM*BASE_ICM
	
	No entanto, se a operação envolver o estado do Mato Grosso (no destinatário ou no emitente)
	e algumas configurações estiverem selecionadas, o valor do ICM não é descontado.
	
	Por isso, primeiro deve-se checar estas configurações seguinte exatamente a checagem feita
	no smallxfis e, se for o caso de descontar, lembrar que o ICMS nunca é de pauta, por isso
	seu desconto deve ser sempre feito no divisor.
	
	Por fim, ainda há a questão do IPI na base do ICM, o que depende da TES. Este valor só deverá
	ser considerado se houver ST, se o icm é descontado do valor do ST e se o IPI estiver na base
	do ICM. Se tudo isso for verdade, o ipi compesado pelo icm deverá ser incluído nos cálculos
	seguindo a mesma explicação aplicada ao IPI na base do ST, com a diferença de que são os
	multiplicadores do ICMS que influenciarão no cálculo e o sinal é invertido.
	
	O sinal é invertido porque o valor entra na conta como uma subtração, isto é: ST - ICMS

SOBRE DESCONTO DA SUBSTITUIÇÃO TRIBUTÁRIA

	Desconto sobre a substituição tributária SEMPRE é aplicado diretamente sobre o valor da mercadoria,
	por isso, ele deve ser descontado do divisor sem nenhuma compensação (com excessão de dividí-lo pela
	quantidade)

SOBRE DESCONTO DE ITEM/NOTA

	O desconto precisa de mais estudo. Por enquanto, não está bloqueado mas não será considerado no cálculo

SOBRE FRETE E DESPESAS

	Frete e despesas, no momento, é impraticável no cálculo inverso do preço unitário. Isso porque 
	estes valores são rateados a partir de um valor total, informado na nota, para todos os itens.
	Tal rateio implica que, se o preço unitário for recalculado, deverá ser recalculado em todos os
	itens. Para ilustrar o problema dessa operação, veja a fórmula abaixo:
	
	PREÇO_BRUTO = PREÇO_UNITÁRIO + IMPOSTOS + VALORES_RATEADOS
	
	VALORES_RATEADOS = VALOR_TOTAL_A_RATEAR * PREÇO_UNITÁRIO * QUANTIDADE
	                   ---------------------------------------------------
	                           VALOR_TOTAL_DAS_MERCADORIAS

	O valor total das mercadorias é nada mais do que a soma do preço unitário * quantidade de cada item.
	Pegando um caso particular onde o valor total a ratear é 100 (lembrando que não conheço nenhum
	preço unitário), em um exemplo onde temos dois itens na nota
	
	Seja PU1 = preço unitário do primeiro item, e PU2 = preço unitário do segundo
	A quantidade do item1 é 2, a quantidade do item 2 é 3.
	
	VALORES_RATEADOS =  100 * PU1*2
	                   -------------
	                   PU1*2 + PU2*3

	Vamos colocar isso na fórmula do preço bruto. Vamos supor também que é bruto informado é 130,
	o valor dos impostos não podemos supor porque ele depende do preço unitário 
	
	PREÇO_BRUTO = PREÇO_UNITÁRIO + IMPOSTOS + VALORES_RATEADOS

	130 = PU1 + IMPOSTOS +  100 * PU1*2
									  -------------
									  PU1*2 + PU2*3

	130 = (PU1 + IMPOSTOS) * (PU1*2 + PU2*3) + 100 * PU1*2
		  ------------------------------------------------
		  				PU1*2 + PU2*3
	
	Podemos parar por aqui. Veja que o preço unitário do primeiro item, se continuarmos resolvendo
	esta conta,	está sendo multiplicado por ele mesmo, além de multiplicar o preço unitário do
	segundo item. Lembre que IMPOSTOS depende também do preço unitário, e lembre que isso será
	efetuado para CADA item do pedido (neste caso 2).
	
	Todas estas informações juntas configuram este problema como um SISTEMA DE EQUAÇÕES DE SEGUNDO GRAU.
	Neste caso particular, um sistema com duas variáveis. Não há forma única de se resolver um sistema
	assim, a solução adotada varia de caso para caso. Além disso, não dá pra trabalhar com o conceito
	de incógnitas em advpl, e não temos como isolar PU1 sem fazer ele ficar dependente de PU2. Na prática
	não temos como isoalr nenhum preço aí. Esta é uma situação de Matemática avançada e é necessário
	encontrar uma forma única e direta de se resolver isso caso seja necessário implementar a solução.
	Eu ainda não consegui encontrar tal formula, vai exigir uma pesquisa sobre o assunto e um estudo
	maior do problema, o que pode consumir bastante tempo.

	É claro que o frete sempre é cobrado a parte do cliente, por isso, na prática, este problema não se
	aplica. A questão é que o frete pode influenciar o valor do IPI ou do ICMSST. O exemplo acima é
	o mais simples que se pode dar da situação. Se for mostrar como estes valores influenciam os impostos
	a conta ficaria ainda mais complexa e não fugiria em nada do cenário abordado acima.
	
	Por tudo isso, por enquanto frete e despesas não são considerados no cálculo do preço unitário.

SOBRE EXCESSÃO FISCAL

	Excessão fiscal não é tratado abaixo pois este tratamento é feito pelo smallxfis de maneira
	transparente. Os valores recebidos no teste de hipótese já consideraram as excessões fiscais	
	 
@param nPrcBruto O preço bruto sobre o qual será calculado o preço unitário

@return O preço estimado
@author thiago.santos
@since 09/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PrcUniRev(nPrcBruto, oModel)
Local aFat       := {}
Local cUFOrigem  := SuperGetMV("MV_ESTADO")
Local nPrcUni    := 0
Local nDivisor   := 0
Local nST        := 0
Local nAliqSTApu := 0 //Alíquota apurada de ICMS-ST
Local nAlqIPIApu := 0 //Alíquota apurada de IPI
Local nAlqICMApu := 0 //Alíquota apurada de ICMS
Local nRet       := 0

//--------------------------------------------------------------------------------
//	É importante ressaltar que, na teoria, o preço unitário pode ser calculado
//	a partir do preço bruto desconsiderando a quantidade. Na prática não.
//	O problema é que o valor dos impostos precisam ser arredondados para duas casas
//	decimais, o que pode gerar divergências nas contas dependendo da quantidade.
//--------------------------------------------------------------------------------
//	Exemplo:
//		IPI de pauta: 0,0897. Quantidade: 1 => IPI efetivo será R$ 0,09
//		IPI de pauta: 0,0897. Quantidade: 100 => IPI efetivo será R$ 8,97
//	Esta pequena diferença, se a quantidade não for considerada nos calculos, isto é,
//	tratarmos sempre quantidade 1, vai gerar divergências à medida que a quantidade aumentar.
//--------------------------------------------------------------------------------
Local nQuant     := MaFisRet(n, "IT_QUANT")

//TODO -> A funlçao abaixo busca informações relativas à TES usada.
//	O ideal é que o próprio smallxfis possa retornar estas informações
//	via MafisRet 
Local aTes       := xPosicione("SF4", 1, oModel:GetValue("C6_TES"), {"F4_SOMAIPI",;	//1 - Se incide IPI no ST
													"F4_BSICMST",;	//2 - Redução da Base do ST
													"F4_INCIDE",;	//3 - Se incide IPI no ICM
													"F4_BASEICM",;	//4 - Redução da Base do ICM
													"F4_ICMSTMT",;	//5 - Se deduz ICMS do ICMSST
													"F4_BASEIPI" }) //6 - Redução da Base do IPI
Local lIPIPauta  := .F.
Local lSTPauta   := .F.
Local nPerDesc   := 100
Local aMVA

nDesc   := 0 //Desconto por enquanto não será considerado

//TODO:
// Analisar cálculo de desconto para zona franca de Manaus (IT_DESCZF)
// Cálculo levando em conta o rateio de frete/despesa/desconto (muito mais complexo. Envolve cálculos levando em conta todos os itens ao mesmo tempo (matematicamente um sistema de equações de segundo grau))
// Analisar influencia de desconto por item (principalmente quando for por valor)
// Analisar desconto (percentual, por valor e calculado)
// Analisar desconto da zona franca de Manaus no ST (Provavelmente irrelevante, pois é proporcional ao ICMS que é proporcional à qtd*precouni)
//--------------------------------------------------------------------------------

//TODO -> O trecho abaixo segue condição encontrada no smallxfis.
//	Para evitar dupla manutenção deste trecho caso surja alguma nova situação
//	onde o ICMS não é descontado do ICSMST, o melhor é criar uma função no smallxfis
//	para ser usada de todos os pontos que precisam analisar a regra.
//Dependendo de configuração, se a redução do ST for zero na TES, 
//o sistema assume a redução informada para o ICM
If aTes[4] > 0 .And. SuperGetMV("MV_BASERET") == "S" .And. aTes[2] == 0
	aTes[2] := aTes[4]
EndIf
aTes[2] := IIF(Empty(aTes[2]), 100, aTes[2])
aTes[4] := IIF(Empty(aTes[4]), 100, aTes[4])
aTes[6] := IIF(Empty(aTes[6]), 100, aTes[6])

//Obtém o valor dos impostos para total da mercadoria
//testando a hipótese do preço ser 100 para a quantidade informada
aFat := TsHypoxFis({ "IT_PRCUNI", "IT_VALMERC" }, {100, 100*nQuant}, {||;
	{	MaFisRet(n, "IT_VALIPI"),;		//1 - Valor do IPI
		MaFisRet(n, "IT_VALSOL"),;		//2 - Valor do Solidário
		MaFisRet(n, "IT_ALIQIPI"),;		//3 - Alíquota do IPI
		MaFisRet(,  "NF_UFDEST"),;		//4 - UF do destinatário
		MaFisRet(,  "NF_SIMPNAC"),;		//5 - Se destinatário é Simples Nacional
		MaFisRet(n, "IT_ALIQSOL"),;		//6 - Alíquota do Solidário
		MaFisRet(n, "IT_ALIQICM"),;		//7 - Alíquota do ICMS
		MaFisRet(n, "IT_MARGEM"),;		//8 - Margem de lucro cadastrada no produto
		MaFisRet(n, "NF_TIPONF"),;		//9 - Tipo da NF
		MaFisRet(, "NF_TPCLIFOR") ;		//10- Tipo do cliente
	,	MaFisRet(,  "NF_UFORIGEM");	//11- UF de origem
		} } )

//TODO -> O trecho abaixo segue condição encontrada no smallxfis.
//	Para evitar dupla manutenção destre trecho caso surja alguma nova situação
//	onde o ICMS não é descontado do ICSMST, o melhor é criar uma função no smallxfis
//	para ser usada de todos os pontos que precisam analisar a regra.
//Conforme a legislação Lei 9.480 de 17.12.2010 para o Estado de Mato Grosso,
//Nao deduzir o valor do ICMS proprio no valor de ICMS ST. 
If !aFat[9] $ 'ICP' .And. (aTes[5] == "1" .Or. !(cUFOrigem == 'MT' .And. aFat[4] <> 'MT') .Or. ;
		(cUFOrigem <> 'MT' .And. aFat[4] == 'MT'))

	aTes[5] := .T.
Else
	aTes[5] := .F.
EndIf

//TODO -> O ideal é o smallxfis, por meio da MaFisRet,
//	ter condições de retornar a informação obtida abaixo
//	para deixar a obtenção das informações homogenea
//Obtém dados da substituição tributária, caso exista

aMVA := FRetIcmST(oModel:GetValue("C6_CODPROD"),aFat[11],"S",aFat[5],,aFat[4])
aMVA[4] := IIF(Empty(aMVA[4]), 0, aMVA[4])

//--------------------------------------------------------------------------------
//					TRATAMENTO DAS ALÍQUOTAS
//--------------------------------------------------------------------------------
// A apuração abaixo é feita para combinar os fatores multiplicativos que envolvem
// os impostos. Por exemplo:
// ICMSST = ALÍQUOTAST * MVA * DESC0NTOBASE * BASE.
// A base é um valor resultante de uma soma complexa, que é ignorado quando cabe
// uma análise de proporcionalidade do valor mais abaixo.
// No entanto, os fatores multiplicativos são importantes no processo. Para simplificar
// as contas, obtemos o produto de todos criando uma 'alíquota compilada'
// que permitirá, em casos que não envolvam imposto de pauta, descontar a proporcionalidade
// do valor sobre o preço bruto
//--------------------------------------------------------------------------------
nAlqIPIApu := aFat[3]*aTes[6]/100 // Alíquota de IPI X Redução da Base
nAliqSTApu := (aFat[6]*aTes[2]*aMVA[3]/10000) // Alíquota de ST X Redução da Base X MVA
nAlqICMApu := aFat[7]*aTes[4]/100 // Alíquota de ICM X Redução da Base

nPrcUni := nPrcBruto - nDesc
//--------------------------------------------------------------------------------
//                    TRATAMENTO PARA IPI DE PAUTA
//--------------------------------------------------------------------------------
lIPIPauta := (aFat[3] == 0)
lSTPauta := (aMVA[2] > 0)
//--------------------------------------------------------------------------------
// Se IPI não é de pauta é considerado como percentual e vai no divisor
//--------------------------------------------------------------------------------
If lIPIPauta
	aFat[1] /= nQuant
	//--------------------------------------------------------------------------------
	// Se a alíquota for zero mas houver valor de IPI
	// então ele é de pauta e deve ser descontado diretamente do preço bruto
	//--------------------------------------------------------------------------------
	nPrcUni -= aFat[1] //IPI
	If aFat[2] > 0 .And. !lSTPauta //Se houver ST e não for de pauta
		If aFat[2] > 0
			If aTes[1] == "1"
				nPrcUni -= nAliqSTApu*aFat[1]/100 //IPI Incidente no ST
			EndIf
			If aTes[1] == "3" .And. aTes[5]
				nPrcUni += nAlqICMApu*aFat[1]/100
			EndIf
		EndIf
	EndIf

Else
	nDivisor += nAlqIPIApu //Alíquota de IPI com redução aplicada//aFat[1]
	If !lSTPauta
		If aTes[1] == "1" //Se incide ipi no ST, aplicar a proporcionalidade
			//TODO->Verificar se está correto.
			// O sistema aplica desconto no ST se ele foi calculado a partir da opção de substituição tributária
			// mas não quando o desconto é aplicado pelas margens de lucro do cadastro do produto.
			// Por isso precisamos fazer a checagem abaixo
			If aFat[8] == 0
				nAliqSTApu *= (100 + nAlqIPIApu)/100
			Else
				nAliqSTApu *= (100 + nAlqIPIApu)/100
			EndIf
		EndIf
	EndIf
	If aTes[3] == "1" .And. aTes[5] //Se incide ipi no ICM, aplicar a proporcionalidade
		nAlqICMApu *= (100 + nAlqIPIApu)/100
	EndIf
EndIF
//--------------------------------------------------------------------------------
// ST vai no divisor como percentual
//--------------------------------------------------------------------------------
If aFat[2] > 0 //Se houver ST
	If lSTPauta
		aFat[2] /= nQuant
		//--------------------------------------------------------------------------------
		// Se ST também for de Pauta, então é necessário descontar o valor apurado
		// do ST no preço do produto
		//--------------------------------------------------------------------------------
		nPrcUni -= aFat[2]
	Else
		nDivisor += nAliqSTApu //Alíquota de ST com redução e MVA aplicados //aFat[2]
		//Já aplica redução do desconto sobre valor da mercadoria, pois este fator
		//Será necessário quando a alíquota for somada ao divisor 
		If aFat[8] == 0
			nPrcUni += nAliqSTApu*nDesc/100 //Não se aplica MVA no desconto neste caso
		EndIf
		nPrcUni -= nAlqICMApu*nDesc/100 //Não se aplica MVA no desconto neste caso
	EndIf

	If aTes[5] //Se deduz ICM do ICMST
		nDivisor -= nAlqICMApu
	EndIf
	//--------------------------------------------------------------------------------
	// O desconto disposo na substituição tributária é aplicado unicamente no valor da
	// mercadoria. Devido a isso, o mesmo deve compensado no divisor 
	//--------------------------------------------------------------------------------
	If aTes[5] //Se deduz ICM do ICMST
		nDivisor -= aMVA[4]
	EndIf
EndIf

nRet := Round(nPrcUni*100 / (100 + nDivisor), 5)

Return nRet
	
//-------------------------------------------------------------------
/*/{Protheus.doc} xPosicione
Extensão da função posicione que retorna vários campos

@param cTabela nome da tabela
@param nIndice Chave de índice para busca
@param cChave valor da chave para comparação
@param aRetornos Campos a retornar

@return Array com os campos solicitados
@author thiago.santos
@since 09/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xPosicione(cTabela, nIndice, cChave, aRetornos)
Local aValores   := Array(Len(aRetornos))
Local nI         := 0

//Pesquisa
aValores[1] := Posicione(cTabela, nIndice, cChave, aRetornos[1])
For nI := 2 To Len(aRetornos)
	aValores[nI] := IIF(ValType(aRetornos[nI]) == "B", ;
							Eval(aRetornos[nI]), ;
							(cTabela)->(&(aRetornos[nI])))
Next
Return aValores

//-------------------------------------------------------------------
/*/{Protheus.doc} VldItsSC6
Executa processos necessários em todos os itens da SC6 que o smallxfis não trata.
Esta função deve ser chamada caso algo relevante no cabeçalho, como pessoa, seja modificado

@return .T.
@author thiago.santos
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function VldItsSC6(cReferencia)
Local nI        := 0
Local nQuant    := 0
Local oModel      := FwModelActive()
Local oModelDet
Local cModel     := ""
Local cPreFix    := ""
Local cTES       := ""
Local cCodProd   := ""
Local cEstado    := ""
Local cPessoa    := ""
Local cTabela    := ""
Local cTpOper    := ""
Local cCpoPes    := ""
Local cCpoTipo   := ""
Local cCpoTab    := ""
Local lCpoTpOp   := .F.
Local lTipo      := .F.
Local lAtuTab    := .F.
Local nFim			:= 0
Local nLineAnt
		
Private n
Private aHeader
Private aCols

Default cReferencia := ""

lAtuTab    := AllTrim(Upper(cReferencia)) == "TABELA"

If IsInCallStack( { "SM4M010", "SM4M030", "SM4M400" }) 
	cModelMas  := "SC5MASTER"
	cModelDet  := "SC6DETAIL"
	cCpoPes    := "C5_PESSOA"
	cCpoTipo   := "C5_TIPO"
	cCpoTab    := "C5_TABELA"
	cPrefix    := "C6"
	If SmIsFat() .Or. IsInCallStack("SM4M030")  
		cCpoPes    := "F2_PESSOA"
		cCpoTipo   := "F2_TIPO"
		cCpoTab    := "F2_TABELA"
		cModelMas  := "SF2MASTER" 
		cModelDet  := "SD2DETAIL"
		cPrefix    := "D2"
	EndIf
	cTabela := oModel:GetValue(cModelMas,cCpoTab)
	cPessoa := oModel:GetValue(cModelMas,cCpoPes)
	oModelDet := oModel:GetModel(cModelDet)
	aHeader := oModelDet:aHeader
	aCols := oModelDet:aCols
	lCpoTpOp := aScan( aHeader, { |x| AllTrim( x[2] ) ==  cPrefix+"_OPER" } )  > 0
	lTipo := M->&(cCpoTipo)$"1|2|4"
	nFim := oModelDet:GetQTDLine()

	nLineAnt := oModelDet:GetLine()
	For nI := 1 To nFim
		n := nI
		oModelDet:goLine(nI)
		cCodProd := oModelDet:GetValue(cPrefix+"_CODPROD")
		If lAtuTab .And. lTipo .And. !Empty(M->&(cCpoTab)) .AND. EMPTY(oModelDet:GetValue(cPrefix + "_TABELA", nI))
			nQuant :=  oModelDet:GetValue(cPrefix+"_QUANT")			
			VldPrcUni(cTabela,cCodProd,nQuant,cPessoa, oModelDet, cPrefix+"_PRCUNI")
		EndIf
		
		If lCpoTpOp
			cTES := oModelDet:GetValue(cPrefix+"_TES")
			cEstado := MaFisRet(, "NF_UFDEST")			
			cTpOper := oModelDet:GetValue(cPrefix+"_OPER")
			GetOperTES(cCodProd,cEstado,cPessoa,cTpOper,.T.,"S"+cPrefix,cPrefix+"_TES",cTES)
		EndIf
		VldPrcBrut()
		If cReferencia == "TABELA" 
			If EMPTY(oModelDet:GetValue(cPrefix + "_TABELA", nI)) .AND.;
				 !EMPTY(oModelDet:GetValue(cPrefix + "_CODPROD", nI))
					oModelDet:SetValue(cPrefix + "_COMISS",;
						SmTabComis(cCodProd, IIF(cPrefix == "C6",;
							 M->C5_TABELA, M->F2_TABELA), cPrefix != "C6"))
			EndIf
		EndIf
	Next
	oModelDet:goLine(nLineAnt)
	MaFisToCols(oModelDET:aHeader, oModelDET:aCols,,"MT100")
End
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TsHypoxFis
Função para teste de hipótese sobre propriedades da smallxfis

@param aVaria campos a variar
@param aValores Valores a aplicar nos campos
@param bRetorno bloco de código com o retorno esperado

@return Return
@author thiago.santos
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TsHypoxFis(aVaria, aValores, bRetorno)
Local aArea      := GetArea()
Local aBkp       := Array(Len(aVaria))
Local nRet       := 0
Local nI         := 0
Local nPos       := IIF(ValType(n) = "N", n, nil)
If ValType(aVaria) = "C" //Para permitir passagem mais amigável com apenas um campo a variar
	aVaria := { aVaria }
	If ValType(aValores) != "A"
		aValores := { aValores }
	EndIf
EndIF

//Guarda os valores anteriores e os modifica para a hipótese de teste
For nI := 1 to Len(aVaria)
	aBkp[nI] := MaFisRet(nPos, aVaria[nI])
	MaFisRef(aVaria[nI], "MT100", aValores[nI])
Next

//Obtém o valor da hipótese
nRet := Eval(bRetorno)

//Volta aos valores anteriores
For nI := Len(aVaria) to 1
	MaFisRef(aVaria[nI], "MT100", aBkp[nI])
Next

RestArea(aArea)
Return nRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FatLote
Função para selecionar os pedidos que serão faturados.

@return Return
@author wilson.tedokon
@since 21/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FatLote()
Local aArqPed    := SelPedLote()
Local oDlgFatLot
Local oListBox
Local oFont
Local oBold

Private oOkLT := LoadBitMap(GetResources(), "LBTIK")
Private oNoLT := LoadBitMap(GetResources(), "LBNO")

If Len(aArqPed) > 0 
	//Tela Principal
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	DEFINE FONT oFont NAME "Arial" SIZE 0, -12
	DEFINE MSDIALOG oDlgFatLot FROM 0,0 TO 440,800 PIXEL TITLE STR0232 //"Pedidos a Faturar"
	
	@ 05,005 TO 200,396 LABEL STR0008 OF oDlgFatLot PIXEL //""Pedido de Venda""

	oListBox := TWBrowse():New(	015,010,380,180,,{"",STR0233,STR0234,STR0235,STR0236,STR0237, STR0238},;
									{5,30,30,30},oDlgFatLot,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  
									//"Pedido"###"Cod. Cliente"###"Nome"###"Emissão"###"Cond.Pag."###"Vendedor"
	If Len(aArqPed) > 0
	
		oListBox:SetArray(aArqPed)
		oListBox:bLine        := { || {If(	aArqPed[oListBox:nAt,1],oOkLT,oNoLT),aArqPed[oListBox:nAT][2],;
												aArqPed[oListBox:nAT][3],aArqPed[oListBox:nAT][4],aArqPed[oListBox:nAT][5],;
												aArqPed[oListBox:nAT][6],aArqPed[oListBox:nAT][7]}}
		oListBox:bLDblClick   := { || {aArqPed[oListBox:nAt,1] := !aArqPed[oListBox:nAt,1],oListBox:Refresh()}}
		oListBox:bHeaderClick := { || {FRefrMark(@aArqPed),oListBox:Refresh() }}
		oListBox:bChange      := { || {oDlgFatLot:Refresh()}}  
		oListBox:lAutoEdit    := .T. 
		oListBox:Refresh()
	
	EndIf
	
	DEFINE SBUTTON FROM 205,335 TYPE 2 ACTION (aArqPed := {}, oDlgFatLot:End()) ENABLE OF oDlgFatLot
	DEFINE SBUTTON FROM 205,365 TYPE 1 ACTION (oDlgFatLot:End()) ENABLE OF oDlgFatLot
	
	ACTIVATE MSDIALOG oDlgFatLot CENTER
	
Else
	Help(2,"FILTRO",STR0239, STR0240) //"Não existe pedidos" ###"Altere os parâmetros" 
EndIf

Return aArqPed

//-------------------------------------------------------------------
/*/{Protheus.doc} SelPedLote
Função para selecionar os pedidos que serão faturados.

@return Return
@author wilson.tedokon
@since 21/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SelPedLote()
Local aArea      :=GetArea()
Local aRet       :={}
Local nCount     := 0
Local cFilter    := ""
Local aFilter    := oBrowse:oFWfilter:GetFilter()
Local nX         := 0

cFilter += "C5_FILIAL+C5_NUM >= ?xFilial('SC5')+MV_PAR01?"
cFilter += ".And. C5_FILIAL+C5_NUM <= ?xFilial('SC5')+MV_PAR02?"
cFilter += ".And. C5_STATUS $ '1'"
cFilter += ".And. DTOS(C5_EMISSAO) >= ?MV_PAR03? .And. DTOS(C5_EMISSAO) <= ?MV_PAR04?"
cFilter += ".And. C5_PESSOA >= ?MV_PAR05? .And. C5_PESSOA <= ?MV_PAR06?"
cFilter += ".And. C5_VEND1 >= ?MV_PAR07? .And. C5_VEND1 <= ?MV_PAR08?"

For nX := 1 to Len(aFilter)
	cFilter += ".And. " + aFilter[nX][2]
Next nX

aRet := XSELECT 	#(.T.);
				,	#(C5_NUM);
				,	#(C5_PESSOA + "  ");
				,	#(Left(Posicione("SA1",1, C5_PESSOA, "A1_NOME"),60));
				,	#(C5_EMISSAO);
				,	#(C5_COND);
				,	#(C5_VEND1);
				,	#(Recno());
			FROM (TAB SC5 ;
			WHERE &cFilter) ;
			COUNT TO nCount

RestArea(aArea)
Return IIF(nCount == 0, {}, aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FRefrMark ºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca e desmarca os itens da lista                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FRefrMark(aArqPed, lInterface)
Local nxI

Default lInterface := .T.


For nxI := 1 To Len(aArqPed)
	aArqPed[nxI,1] := !aArqPed[nxI,1]
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Faturar
Faturar o(s) pedido(s) com barra de progresso

@param oObjClass Classe de exibição de progresso
@param aRecnos Referência para os pedidos a faturar
@param cSerie Série a lançar nos pedidos
@param cNumero Número inicial de documento
@param lInterface Determina se exibe o pedido e mensagens de alerta
@param lShowLog Determina se exibe o log ao final do processo

@return nil
@author thiago.santos
@since 22/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Faturar(oObjClass, aRecnos, cSerie, cNumero, lInterface, lShowLog)
Local cTipo      := ""
Local cLock
Local nRet       := 0
Local aGrvSF2    := {}
Local aGrvSD2    := {}
Local aGrvSC9    := {}
Local aGrvCalc   := {}
Local aGrvSDE    := {}
Local aErrorMsg  := {}
Local uArrCont   := 0
Local nI         := 0
Local nCont      := 0
Local lSerie     := .F.
Local oLogger    := Logger():New()
Local lRecVenc   := .F.
Local aNotas     := {}
Local aHelp
Local aGrvParc
Local cRatObr   := Upper(SuperGetMV("MV_RATOBR"))
Local lRatObr   := Substr(cRatObr,AT("DOCSAI=",cRatObr)+7,1) == "1"

Default aRecnos := { { .T., SC5->(Recno()) } }
Default lInterface := .T.
Default lShowLog := !lInterface
Default cSerie := ""
Default cNumero := ""

uArrCont := XSELECT #COUNT(.T.) FROM (ARR aRecnos ALIAS aRecno WHERE aRecno[1])
//Seta a primeira barra para a quantidade de pedidos selecionados
oObjClass:Set1Progress(uArrCont)

uArrCont := Alltrim(Str(uArrcont, 15, 0))

For nI := 1 To Len(aRecnos)
	If aRecnos[nI][1]
		SC5->(DbGoTo(aTail(aRecnos[nI])))
		nCont++
		oObjClass:Inc1Progress(STR0242+SC5->C5_NUM,Str(nCont,15, 0)+"/"+uArrCont)
		cLock := "FATPEDIDO."+SC5->C5_PESSOA
		If !SmWaitLock(cLock, STR0295)
			oLogger:Put(STR0246, STR0233+": "+SC5->C5_NUM+CRLF;
							+STR0245+": "+STR0293+CRLF;
							+STR0247+": "+STR0294)
			Loop
		EndIf

		If !(SC5->C5_STATUS $ "16")
			UnLockByName(cLock, .T.)
			oLogger:Put(STR0246, STR0233+": "+SC5->C5_NUM+CRLF;
							+STR0245+": "+STR0296+GetCmbDsc(,"C5_STATUS", SC5->C5_STATUS)+STR0297)
			Loop
		EndIf

		Do Case
			Case SC5->C5_TIPO == "1"
				cTipo:="N"
			Case SC5->C5_TIPO== "2"
				cTipo:="D"
			Case SC5->C5_TIPO == "3"
				cTipo:="C"	
			Case SC5->C5_TIPO == "4"
				cTipo:="B"								
			Case SC5->C5_TIPO == "6"
				cTipo:="I"
			Case SC5->C5_TIPO == "7"
				cTipo:="P"
		End		
		nRet := 1
		Do Case
			//Cancelado
			Case nRet == 0
				Exit
				//Confirmado
			Case SmContains(SC5->C5_CSHOPST, "0,1,2", ",")
				aHelp := { "não é permitido faturar pedidos da loja virtual com status " + GetCmbDsc(, "C5_CSHOPST", SC5->C5_CSHOPST) ;
						,	"altere o pedido via a loja virtual ou aguarde a conclusão do processo" }
				If lShowLog
					oLogger:Put(STR0246, STR0233+": "+SC5->C5_NUM+CRLF;
							+	STR0245+": " + aHelp[1] + CRLF;
							+	STR0247+": " + aHelp[2])
				Else
					SmHelp(2,"FATURAMENTO", aHelp[1], aHelp[2])
				EndIf
			Case nRet == 1
				If !MaFisFound("NF")
				   	MaFisIni(SC5->C5_PESSOA,Iif(cTipo$"DB","F","C"),cTipo,SC5->C5_TIPOCLI,aRelImp,,.T.)
					If !Empty(SC5->C5_UFDEST)
					   	MafisAlt("NF_UFDEST", SC5->C5_UFDEST)
					EndIf
				EndIf
				aGrvSF2    := {}
				aGrvSD2    := {}
				aGrvSC9    := {}
				aGrvCalc   := {}
				aGrvSDE    := {}
				// Prepara vetores com os dados do documento de saída						    
				MDadNFS(SC5->C5_NUM,@aGrvSF2,@aGrvSD2,@aGrvSC9,@aGrvCalc,@aGrvSDE)
				
				lRecVenc := .F.
				// Caso esteja seja uma nota de serviço, não realizar o recalculo de vencimento
				If SC5->C5_ESPECIE $ "NFPS|NFS|NFSC|NFST|NTST|RPS"
					lRecVenc := .T.
				EndIf
				// Executa o faturamento.
				cNumero := Space(9)
				If !Empty(SC5->C5_CSHOPID)
					aGrvParc := {}
					SEA->(dbSetOrder(1))
					If SEA->(SMSeek(xFilial("SEA")+SC5->C5_NUM))
						While !Eof() .And. SEA->(EA_FILIAL == xFilial("SEA") .And. EA_NUM == SC5->C5_NUM)
							aAdd(aGrvparc, SEA->({ EA_PARCELA ;
										,	EA_VENCTO ;
										,	EA_VALOR ;
										,	EA_CONDPAG ;
										,	EA_RDNUMPV ;
										,	EA_RDDTCV ;
										,	EA_RDNUMCV ;
										,	EA_RDAUT ;
							}))
							SEA->(dbSkip())
						End
					Endif
				Else
					aGrvParc := nil
				EndIf
				//Verificação do rateio obrigatorio
				If lRatObr .And. (Len(aGrvSDE) == 0 .Or. Len(aGrvSDE) != Len(aGrvSD2))
					If lShowLog
						oLogger:Put(STR0246, STR0233+": "+SC5->C5_NUM+CRLF;
								+	STR0245+ STR0325 + CRLF;
								+	STR0247+ STR0326)
					Else
						SmHelp(2,"FATURAMENTO", STR0325, STR0326)
					EndIf
				ElseIf M4M010F(cSerie, @cNumero, aGrvSF2, aGrvSD2, aGrvSC9,lRecVenc,.T.,aGrvCalc,aGrvSDE, @oObjClass, lInterface, @aErrorMsg,, @aNotas,, aGrvParc)
					oLogger:Put(STR0244, STR0233+"/"+STR0064+": "+SC5->C5_NUM+" / "+cNumero+"-"+cSerie)
				Else
					oLogger:Put(STR0246, STR0233+": "+SC5->C5_NUM+CRLF;
							+STR0245+": "+RemDblEsp(aErrorMsg[6])+CRLF;
							+STR0247+": "+RemDblEsp(aErrorMsg[7]))
				EndIf			
		EndCase
		UnLockByName(cLock, .T.)
	EndIf
Next

If lShowLog
	oLogger:Show({ STR0244, STR0246 })
EndIf

NfeUtilEnv(aNotas,,,Len(aRecnos) == 1)  

oLogger:Finalize()
oObjClass:Close()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CondHelp
Tratamento para a mensagem de help ser exibida apenas se a condição informada for verdadeira

@param lShowNF Condição para exibição do help
@param nPar1 Primeiro parâmetro a passar para a função Help
@param cPar2 Segundo parâmetro da Help
@param cPar3 Terceiro parâmetro da Help
@param cPar4 Quarto parâmetro da Help

@return nil
@author thiago.santos
@since 23/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CondHelp(lShowNF, nPar1,cPar2,cPar3, cPar4)
If lShowNF
	Help(nPar1,cPar2,cPar3, cPar4)
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RemDblEsp
Remove espaços em branco duplos

@param cStr String a tratar

@return String tratada
@author thiago.santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RemDblEsp(cStr)
Local cRet2      := cStr
Local cRet       := StrTran(cStr, "  ", " ")

While cRet != cRet2
	cRet2 := cRet
	cRet := StrTran(cRet, "  ", " ")
End

cRet := StrTran(cRet, chr(13), "")
cRet := StrTran(cRet, chr(10), "")

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} OSPed
Verifica se a OS foi gerada a partir de um pedido de venda

@param cOrdem String 

@return logico
@author wilson.tedokon
@since 27/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function OSPed(cOrdem)
Local lRet       := .F.
Local aArea      := GetArea()

Default cOrdem     := ""

If !Empty(cOrdem) 
	DbSelectArea("AB6")
	DbSetOrder(1) //AB6_FILIAL+AB6_NUMOS
	
	lRet :=  SMSeek(xFilial("AB6")+cOrdem) .And. AllTrim(AB6->AB6_ORIGEM) == "SM4M010" 
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GerC5_NUM
Retornar o codigo automatico do numero do orçamento/pedido de venda
@author Bruno Akyo Kubagawa
@since 18/07/2013
/*/
//-------------------------------------------------------------------
Function GerC5_NUM()
Local cRet       := ""

If !IsInCallStack("SMOS")
	cRet := SmGetSX8("SC5","C5_NUM")
EndIf

Return cRet

/*/{Protheus.doc} VldPrcUni
Busca o preco do produto de acordo com a TABELA
@param cTabela, character, Codigo da Tabela de Preços
@param cProd, character, Codigo do Produto
@param nQuant, integer, Quantidade do Produto
@param cPessoa, character, Codigo da Pessoa

@author Bruno Akyo Kubagawa
@since 09/10/2013
/*/
Static Function VldPrcUni(cTabela,cProd,nQuant,cPessoa, oModelDet, cCpoProd)
Local nPrcUni := 0

	nPrcUni := SmTabPrVen(cTabela, cProd,nQuant,cPessoa)
	If nPrcUni > 0 .And. MaFisFound("IT",N)  
		oModelDet:SetValue(cCpoProd, nPrcUni)
	EndIf

Return

/*/{Protheus.doc} PergPedVen
Criar os perguntes do Pedido de Venda/Orçamento

@author Bruno Akyo Kubagawa
@since 09/10/2013
/*/
Function PergPedVen(lForce)
Local aPerg      := {;
						{"M4M010","01",STR0248/*"Aglutina Itens Fat.?"*/,STR0248,STR0248,"mv_ch1","N",1,0,2,"C","","mv_par01","Sim","Sim","Yes","","","Não","Não","No","","","","","","","","","","","","","","","","",""},;
						{"M4M010","02",STR0249/*"Filtro?"*/,STR0249,STR0249,"mv_ch2","N",1,0,3,"C","","mv_par02","Orçamento","Orçamento","Orçamento","","","Pedido","Pedido","Pedido","","","Ambos","Ambos","Ambos","","","","","","","","","","","","", "!SmIsinCallStack({'SM4M010PED', 'SM4M010ORC'})"},;
						{"M4M010","03",STR0250/*"LP Default         ?"*/,STR0250,STR0250,"mv_ch3","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par03,'2'))","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","VA2"},;
						{"M4M010","04",STR0251/*"TES Padrão         ?"*/,STR0251,STR0251,"mv_ch4","C",3,0,0,"G","Vazio() .Or. ExistCpo('SF4')","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","F4P"},;
						{"M4M010","05",STR0279/*"Categoria Padrão ?"*/,"","","mv_ch5","C",TamSX3("ED_CODCAT")[1],0,0,"G","Vazio() .Or. ExistCpo('SED')","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","EDS"},;
						{"M4M010","06",STR0280/*"Cond pgto Padrão ?"*/,"","","mv_ch6","C",TamSX3("E6_CODCND")[1],0,0,"G","Vazio() .Or. ExistCpo('SE6')","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SE6"};
					}
						
Local aPerg2     := {;
						{"M4M01P","01",STR0252/*"Orçamento de       ?"*/,STR0252,STR0252,"mv_ch1","C",Len(SC5->C5_NUM),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
						{"M4M01P","02",STR0253/*"Ate o Orçamento    ?"*/,STR0253,STR0253,"mv_ch2","C",Len(SC5->C5_NUM),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SC5->C5_NUM)),"","","","","","","","","","","","","","","","","","","","",""};
					}
						
Local aPerg3     := {;
						{"M4M01G","01",STR0254/*"Grade de Produto   ?"*/,STR0254,STR0254,"mv_ch1","C",11,0,0,"G","ExistCpo('SB4')","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","","SB4"};
					}

Local aPerg4     := {;
						{"M4M01L","01",STR0255/*"Nro de Pedido de   ?"*/,STR0255,STR0255,"mv_ch1","C",Len(SC5->C5_NUM),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
						{"M4M01L","02",STR0256/*"Nro de Pedido Até  ?"*/,STR0256,STR0256,"mv_ch2","C",Len(SC5->C5_NUM),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SC5->C5_NUM)),"","","","","","","","","","","","","","","","","","","","",""},;
						{"M4M01L","03",STR0257/*"Emissão de         ?"*/,STR0257,STR0257,"mv_ch3","D",8,0,0,"G"," ","mv_par03"," "," "," ","'01/01/13'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
						{"M4M01L","04",STR0258/*"Emissão Até        ?"*/,STR0258,STR0258,"mv_ch4","D",8,0,0,"G"," ","mv_par04"," "," "," ","'31/12/20'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;
						{"M4M01L","05",STR0259/*"Cliente de         ?"*/,STR0259,STR0259,"mv_ch5","C",6,0,0,"G"," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAE"},;
						{"M4M01L","06",STR0260/*"Cliente Até        ?"*/,STR0260,STR0260,"mv_ch6","C",6,0,0,"G"," ","mv_par06"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAE"},;
						{"M4M01L","07",STR0305/*"Vendedor de         ?"*/,STR0305,STR0305,"mv_ch7","C",6,0,0,"G"," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAV"},;
						{"M4M01L","08",STR0306/*"Vendedor Até        ?"*/,STR0306,STR0306,"mv_ch8","C",6,0,0,"G"," ","mv_par08"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAV"};
					}
Default lForce := .F.
CreateSX1(aPerg, lForce)
CreateSX1(aPerg2, lForce)
CreateSX1(aPerg3, lForce)
CreateSX1(aPerg4, lForce) 

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} m4m010When
Valida o WhenMV do campo na tabela SC6
@param cCampo, String, Nome do campo
@return logico
@author Janaina Jesus
@since 07/11/2013
/*/
//-------------------------------------------------------------------

Function m4m010When(cCampo)
Local lRet       := .T.
Local nQtdFat	 := 0
Local oModel     
Local nOperation 

If !IsIncallStack("SM4M090")
	oModel     := FWModelActive()
	nOperation := oModel:GetOperation()
	
	nQtdFat	   := M->C6_QTDFAT
	
	If cCampo != "C6_ENTREG" .And. nQtdFat > 0 .And. nOperation == MODEL_OPERATION_UPDATE
		lRet := .F.
	EndIf
EndIf		

Return lRet

/*/{Protheus.doc} M4010GetRC
Função para buscar o valor da regra de comissao no pedido de venda ou documento de saida, a partir da condicação de pagamento
@param cVendedor, caracter, codigo do vendedor
@param cCondicao, caracter, codigo da condição de pagamento
@param oModel, object, objeto model MVC
@param cCpoProd, caracter, nome do campo do produto
@param cCpoReg, caracter, nome do campo da regra de comissao

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0 
/*/
Function M4010GetRC(cVendedor,cCondicao,oModel,cCpoProd,cCpoReg)
Local i
Local cCodProd   := ""
Local nLin       := 0

If ValType(oModel) == "O" .And. ValType(cCondicao) == "C" 
	nLin := oModel:GetLine()
	
	For i := 1 to oModel:GetQtdLine()
		If !oModel:IsDeleted(i)
			oModel:GoLine(i)
			cCodProd := oModel:GetValue(cCpoProd) 
			nRegCom := M2AComiss(cVendedor,cCondicao,cCodProd)
			oModel:LoadValue(cCpoReg,nRegCom )
			oModel:aDataModel[i][MODEL_GRID_VALID]  := .T. 
		EndIf
	Next i

	oModel:GoLine( nLin )
EndIf

Return nil

/*/{Protheus.doc} M4M010RCom
Função para buscar o valor da regra de comissao no pedido de venda

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0 
/*/
Function M4M010RCom()
Local nRet      := 0
Local oModel    := FwModelActive()
Local cCondicao := ""

If Valtype(oModel) == "O"
	cCondicao := oModel:GetValue("SC5FINANC", "FIN_COND")
	cVendedor := oModel:GetValue("SC5MASTER", "C5_VEND1")
	nRet := M2AComiss(cVendedor,cCondicao,M->C6_CODPROD)
EndIf

Return nRet

/*/{Protheus.doc} M4M010Inc
	Função responsavel para inclusão do pedido de venda/orçamento

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Function M4M010Inc()
Local aArea      := GetAreas({ "SA1" }, .T.)
Local oModel     := FwLoadModel("SM4M010")
Local nRecno
Local uRet

If IsInCallStack("SM4M400")
	//Para assumir automaticamente a pessoa selecionada, se esta opcao partiu da tela de gestao de venda
	cM4M400Pes := SA1->A1_PESSOA 
Endif

SA1->(dbClearFilter())
	
uRet := FWExecView("Incluir", "SM4M010", MODEL_OPERATION_INSERT, , , , , , , , , oModel)
nRecno := SC5->(Recno())

RestAreas(aArea)

SC5->(dbGoto(nRecno))

Return uRet

/*/{Protheus.doc} SmMoedaPV
Função que verifica qual a moeda do Pedido de Venda para efetuar a conversão.
@param cCampo, caracter, valor do campo
@param nVlrConv, numeric, valor do campo
@author Janaina Jesus
@since 10/03/14
@version 1.0
/*/
Function SmMoedaPV (cCampo, nVlrConv)
Local nMoeda     := SuperGetMV("MV_MOEDAPV")
Local cTable     := FTable(cCampo)
Default nVlrConv := (ctable)->(&cCampo)

If !EMPTY(SC5->C5_MOEDAPV)
	nMoeda := VAL(SC5->C5_MOEDAPV)
EndIf

If nMoeda != 1
	nVlrConv := Round(xMoeda(nVlrConv,nMoeda,1, dDatabase), TamSX3(cCampo)[2])
EndIf

Return nVlrConv

/*/{Protheus.doc} SmVertaxa
Função que verifica a taxa da moeda do Pedido de Venda para gravar na SC9.
@param dData, data, data do faturamento
@author Janaina Jesus
@since 12/03/14
@version 1.0
/*/
Function SmVertaxa (dData)
Local nMoedaPv   := SuperGetMV("MV_MOEDAPV")
Local nTaxa      := 0
//Local dData      := Iif(dData == Nil,dDataBase(),dData)

If !EMPTY(SC5->C5_MOEDAPV)
	nMoedaPv := VAL(SC5->C5_MOEDAPV)
EndIf

nTaxa := Iif (nMoedaPv!=1,RecMoeda(dData,nMoedaPv),"")

Return nTaxa

/*/{Protheus.doc} SmSaldPvEm
Função que verifica se o Saldo Atual - Empenho será considero para considerar o estoque negativo.
@author Janaina Jesus
@since 10/04/14
@version 1.0
/*/
Function SmSaldPvEm(cCodigo,cLocal,nQtd,nSaldo, cTES, cLote)
Local cParam     := SuperGetMV("MV_PVSALDO")
Local cParam1    := SuperGetMV("MV_ESTNEG")
Local lRet       := .T.
Local oModel     := FwModelActive()
Local oModelDET 

dbSelectArea ("SF4")
dbSetOrder(1)

If cRotina == "Pdv" .And. cParam == "3" .And. (ValType(oModel) == "O" .Or. IsInCallStack("M4010LiOrc")) .And. !SmIsFat()
	If ValType(oModel) == "O" 
		oModelDET  := oModel:GetModel( "SC6DETAIL" )
	EndIf
	
	Default nQtd       := If(ValType(oModelDET) == "O",oModelDET:GetValue("C6_QUANT"),0)
	Default cCodigo    := If(ValType(oModelDET) == "O",oModelDET:GetValue("C6_CODPROD"),"")
	Default cLocal     := If(ValType(oModelDET) == "O",oModelDET:GetValue("C6_LOCAL"),"")
	Default cTES       := If(ValType(oModelDET) == "O",oModelDET:GetValue("C6_TES"),"")
	Default cLote      := If(ValType(oModelDET) == "O",oModelDET:GetValue("C6_LOTE"),"")
	Default nSaldo     := M4M010Sald(cCodigo + cLocal + cLote)


	If (Empty(cTES) .Or. !Empty(SF4->(SMSeek(xFilial("SF4")+cTES))) .And. SF4->F4_ESTOQUE == "1")
		
		If nSaldo < nQtd .And. cParam1 == "2"
			If lIsJob
				HELP(2,"ESTNEG",STR0104,STR0329) //"Não é possível realizar a operação pois o estoque ficará negativo."###"Verifique os itens e suas quantidades."
			Else
				HELP(2,"SALDONEG", STR0104 + cCodigo, STR0105) //"Não é possível realizar a operação pois o estoque ficará negativo para o produto:"##"Para resolver o problema, altere o      parâmetro MV_ESTNEG ou contate o        administrador do sistema."
			EndIf
			lRet:= .F.
		EndIf
	EndIf
EndIf

return lRet

/*/{Protheus} CatFinDif
Indica se as categorias do pedido são diferentes 

@author Rafael Santos Machado
/*/
Static Function CatFinDif()
Local cCatFin    := ""
Local nRecTRB    := 0
Local nRecSEA    := 0
Local nOrdSEA    := 0
Local i          := 0
Local aCat       := {}
Local cRet       := .F.

nRecSEA := SEA->(Recno())
nOrdSEA := SEA->(IndexOrd())
SEA->(dbSetOrder(1))

nRecTRB := TRB->(Recno())
TRB->(DbGoTop())

While TRB->(!Eof())
	If aScan(aCat,{ |X| X[1] == TRB->TRB_NUMPED }) == 0 .And. ;
		SEA->(SMSeek(xFilial("SEA")+TRB->TRB_NUMPED))
		If aScan(aCat,{ |X| X[2] == SEA->EA_CODCAT } ) == 0
			aAdd(aCat,{TRB->TRB_NUMPED,SEA->EA_CODCAT})
		EndIf
	EndIf
	TRB->(DbSkip())
EndDo

For i := 1 To Len(aCat)
	If i == 1
		cCatFin := aCat[i][2]
	EndIf
	If AllTrim(Upper(cCatFin)) <> AllTrim(Upper(aCat[i][2]))
		cRet := .T.
		Exit	
	EndIf
Next


TRB->(DbGoTo(nRecTRB))
SEA->(DbGoTo(nRecSEA))
TRB->(DbSetOrder(nOrdSEA))

Return cRet

/*/{Protheus.doc} SmVldDim
Gatilho para tratamento dos campos de dimensão, para que os mesmos sempre sejam múltiplos do que for
indicado nas configurações
	
@author thiago.santos
@since 02/06/2014
@version 1.0
		
@param cDimensao, character, Nome da dimensão (COMPRIMENTO, ALTURA ou PROFUNDIDADE)
@param cField, character, Nome do campo

@return boolean, se o campo foi validado ou não (a princípio, sempre .T.)
/*/
Function SmVldDim(cDimensao, cField)
Local oModel    := FWModelActive()
Local cMult
Local nValue

If oDimMult == nil
	oDimMult := SmDiBim2HM(Split(SuperGetMV("MV_DIMMULT"), ";",, {|cItem| Split(cItem, "=") }))
	SmRestBuff("M4M010_OLBLDIME", oLblDime)
EndIf

cMult := oDimMult[#cDimensao]
oModel := oModel:GetModel("SC6DETAIL")
If !Empty(cMult)
	nValue := oModel:GetValue(cField)
	nValue := SmTeto(nValue, Val(cMult))
	oModel:LoadValue(cField, nValue) 
EndIf

Return .T.

/*/{Protheus.doc} SmFilCon
Verifica se a condição de pagamento poderá ser utilizada	
@author janaina.jesus	
@since 16/06/2014
@version 1.0
@return boolean,
/*/
Function SmFilCon()
Local oModel     := FWModelActive()
Local nValBrut

If oModel == nil
	//Por enquanto não fazer nada
ElseIf oModel:GetID() == "SM4M010"
	nValBrut := oModel:GetValue("SC5TOTAIS", "TOT_PEDIDO")
ElseIf oModel:GetID() == "SM4M030"
	nValBrut := oModel:GetValue("SF2TOTAIS", "TOT_PEDIDO")
EndIf

Return Valtype(nValBrut) == "U" .Or. (nValBrut >= SE6->E6_VLRMIN)

/*/{Protheus.doc} SmVldCond
Valida a condição de pagamento
@author Thiago.Santos
@since 16/06/2014
@version 1.0

@param cCond, character, código da condição de pagamento
@param nValBrut, numeric, valor bruto da operação

@return boolean, Se a condição de pagamento pode ser usada
/*/
Function SmVldCond(cCond, nValBrut, lPago, cForma)
Local aAreas := GetAreas({"SE6"})
Local nValMin := Posicione("SE6", 1, cCond, "E6_VLRMIN")
Local lRet := (nValBrut >= SE6->E6_VLRMIN)
Default lPago := .F.

If !lRet
	HELP(2,"CONDPAG", STR0289, STR0290)
ElseIf lPago
	If SE6->E6_QTDPARC > 1
		SmHelp(2,"invalidValue", "Condições com mais de uma parcela não podem ser inclusas como pagas",, "Z17_PAGO")
		lRet := .F.
	ElseIf !Empty(cForma) .And. Posicione("Z14", 1, cForma, "Empty(Z14_BANCO) .Or. Empty(Z14_AGENCI) .Or. Empty(Z14_CONTA)")
		SmHelp(2,"invalidValue", "A forma de pagamento selecionada não suporta recebimentos já pagos", "Escolha outra forma de pagamento ou configure o banco padrão desta forma", "Z17_FORMPG")
		lRet := .F.
	EndIf
EndIf

RestAreas(aAreas)
Return lRet

/*/{Protheus.doc} SmTabComis
Pesquisa valor da comissão na tabela de preços
@author Mateus Boiani
@since 03/07/2015
@version 1.0

@param cCodProd, character, código do produto
@param cTabProd, character, código da tabela
@param lAction, boolean, .T. = Doc de Saída ; .F. = Pedido de Venda

@return numeric, valor da comissão
/*/

Function SmTabComis(cCodProd, cTabProd, lAction)
Local nRet := 0

If Empty(cTabProd)
	cTabProd := IIF(!lAction, M->C5_TABELA, M->F2_TABELA)
EndIf

If Empty(cCodProd)
	cCodProd := IIF(!lAction, M->C6_CODPROD, M->D2_CODPROD)
EndIf

If !EMPTY(cTabProd) .AND. !EMPTY(POSICIONE("DA1",7,cTabProd+cCodProd,"DA1_COMISS"))
	nRet := POSICIONE("DA1", 7, cTabProd+cCodProd, "DA1_COMISS")
Else
	nRet := POSICIONE("SB1", 1, IIF(!lAction, M->C6_CODPROD, M->D2_CODPROD), "B1_COMISS")
EndIf

Return nRet

/*/{Protheus.doc} SmIsTabCom
Verifica se, ao alterar a quantidade, o preço unitario deve ser alterado (Doc. de Saída)
@author Mateus Boiani
@since 07/07/2015
@version 1.0

@param cTipo, character, tipo da nota
@param cTabProd, character, código da tabela do item
@param cTabela, character, código da tabela do cabeçalho
@param cCodProd, character, código do produto
@param nQuant, numeric, quantidade
@param cPessoa, character, pessoa
@param cNfOri, character, NF de Origem
@param nPrcUni, numeric, preço unitário definido no campo

@return numeric, valor atualizado do preço
/*/
Function SmIsTabCom(cTipo,cTabItem,cTabela,cCodProd,nQuant,cPessoa,cNfOri,nPrcUni)
Local nRet := 0
Local aArea := GetArea()

If !EMPTY(cNfOri)
	nRet := nPrcUni
ElseIf cTipo$"1|2|4"
	If EMPTY(cTabItem)
		nRet := SmTabPrVen(cTabela,cCodProd,nQuant,cPessoa)
	Else
		nRet := SmTabPrVen(cTabItem,cCodProd,nQuant,cPessoa)
	EndIf
	If nQuant > 0 .And. nRet > 0
		nRet := If(MaFisRef("IT_PRCUNI","MT100", nRet), nRet,0)
	Else
		MaFisAlt("IT_PRCUNI", nRet, n)
	EndIf
EndIf

RestArea(aArea)

Return nRet

/*/{Protheus.doc} LoadRateio
Carrega dados do rateio

@author Paulo Barbosa
@since 09/05/2016
@version 1.0
/*/
Static Function LoadRateio(oModelSC6, nOpc)
Private aCols   := oModelSC6:aCols
Private aHeader := oModelSC6:aHeader
Private N		:= 1
NfeRatCC(aHeadSDE,aColsSDE,.F.,,.F.,nOpc,"SM4M010",,.F.,.F.)
Return

/*/{Protheus.doc} ChkSellers
Verifica se todos os Vendedores estão ativos
@author Mateus Boiani
@since 01/06/2016
@version 1.0
/*/
Function ChkSellers(aVendedores)
Local lRet := .T.
Local nI
Local aArea := GetArea()
Local aAreaSA1 := SA1->(GetArea())
Default aVendedores := {}

For nI := 1 To Len(aVendedores)
	If VALTYPE(aVendedores[nI]) == 'C' .and. !EMPTY(aVendedores[nI])
		lRet := ( POSICIONE("SA1",1,aVendedores[nI],"A1_ATIVO") != "2" )
		If !lRet
			Exit
		EndIf
	EndIf
Next

RestArea(aAreaSA1)
RestArea(aArea)

Return lRet

//Retorna o saldo do produto
Static Function _sald(cField)

	Local uRet
	Local cProduto	:= SC6->C6_CODPROD
	Local lUseLote	:= SmUseLote(cProduto) $ "L/F"
	
	M->F2_TIPO		:= SC5->C5_TIPO
	M->D2_LOTE		:= SC6->C6_LOTE
	M->D2_LOCAL		:= SC6->C6_LOCAL
	M->D2_DTVALID	:= SC6->C6_DTVALID
	M->D2_DTFABRI	:= SC6->C6_DTFABRI
	
	If EMPTY(SC6->C6_LOTE) .And. lUseLote //Só gatilha Lote quando o Produto controlar lote
		uRet := SMTrigLote("SD2", cField, cProduto)
	ElseIf cField == "LOCAL"
		uRet := M->D2_LOCAL 
	ElseIf cField == "LOTE"
		uRet := M->D2_LOTE
	ElseIf cField == "VALIDADE"
		uRet := M->D2_DTVALID
	ElseIf cField == "FABRICA"					
		uRet := M->D2_DTFABRI
	EndIf

Return uRet

/*/{Protheus.doc} SmIsFat
Determina se está dentro da rotina de faturamento

@param lSet, boolean, informado quando deseja-se setar se está ou não dentro do faturamento

@author thiago.santos
@since 19/04/2017
@version 1.0
/*/
Function SmIsFat(lSet)
Local lRet := !Empty(SmRestBuff("M4M010_LISFAT"))

If lSet != nil
	SmRestBuff("M4M010_LISFAT", lSet)
EndIf

Return lRet

/*/{Protheus.doc} SmCshpCodCat
Verifica na SX1 a categoria financeira padrão

@author mateus.boiani
@since 28/06/2017
@version 1.0
/*/ 
Function SmCshpCodCat()
Local cRet := ""
Local aAreas := GetAreas({"SX1"})

SX1->(MsSeek("M4M01005"))
cRet := Alltrim(SX1->X1_CNT01)

RestAreas(aAreas)
Return cRet