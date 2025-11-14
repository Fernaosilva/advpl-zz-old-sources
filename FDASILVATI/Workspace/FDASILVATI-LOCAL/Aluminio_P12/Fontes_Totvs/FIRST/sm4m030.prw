#INCLUDE "sm4m030.ch" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.ch"
#INCLUDE "FWMVCDEF.CH"
#Include "ISAMQRY.CH"

Static aFoldCache

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4M030
Programa de manutencao de nota fiscal
@author Wilson Jorge Tedokon
@since 01/12/2010
@version 1.0
/*/                
//-------------------------------------------------------------------
Function SM4M030(cAlias, nReg, nOpc)
Local oBrowse
Local aRotina    := MenuDef()
Local lIntPDV    := SmPDV() //Integra PDV
Local oDados     := SmRestContent()
Local lRet       := .T.
Local aLegenda, i

SMPergunte("M4M03G",, .F.)
SMPergunte("IMP_NF")
					
PRIVATE aNFBasRet := {}					

PRIVATE aNFVRetIR := {}

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}

Private bDoRefresh      := {||}
Private bGDRefresh		:= {|| (oView:Refresh()) }		// Efetua o Refresh da GetDados
Private bRefresh		:= {|| (A030Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private bListRefresh	


//Carrega variaveis com a definicao default dos tipos de titulos financeiro
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

Private lRps            := .F.

CarTpTit()
If SuperGetMV("MV_BXVEN") .And. lIntPDV
	SmMsgRun(, {|| SmIPDV530() }, "Integrando com serviço do PDV. Por favor aguarde...")
EndIf
PergPedVen()

Pergunte("IMP_NF",.F.)

If !Empty(nOpc)
	dbSelectArea("SF2")
	If !Empty(nReg)
		dbGoTo(nReg)
	EndIf
	
	If nOpc == 2			//"Visualizar"
		FWExecView(SmOpcDesc(MODEL_OPERATION_VIEW), "SM4M030", MODEL_OPERATION_VIEW)
	ElseIf nOpc == 4		//"Cancelar"
		lRet := M4M030Ca(,,,oDados)
	ElseIf nOpc == 7		//"Imprimir"
		M4030Imp()
	ElseIf nOpc == 8		//"Impressão de Etiquetas"
		SM4C210()   
	ElseIf nOpc == 13		//Pedidos
		CsNotPed()
	ElseIf nOpc == 9 		//"Exp. de etiqueta em TXT / Impressao Argox"
		SmExpEtNF()
	ElseIf nOpc == 10		//"Enviar Nfe"
		lRet := NfeUtilTela('SF2','IMP_NF',,oDados)
	ElseIf nOpc == 11		//"Parâmetros"
		Eval(GetPergunte())
	ElseIf nOpc == 12		
		VisualizaDANFE()
	Else
		FWExecView(SmOpcDesc(nOpc), "SM4M030", nOpc)
	EndIf
Else
	bCodeF12 := SetKey( VK_F12 )
	SetKey( VK_F12, { || Pergunte("IMP_NF",.T.) } )
	
	//Filtro no Browse
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("SF2")
	oBrowse:SetaRotina(aRotina)
	oBrowse:SetDescription(STR0007)//"Documento de Saída"
	
	aLegenda := M4M030Lege()
	For i := 1 To Len(aLegenda)
		oBrowse:AddLegend( aLegenda[i][1], aLegenda[i][2]	, aLegenda[i][3]  )
	Next
	// Remove os botões de navegação na edição ou visualização do model
	oBrowse:SetUseCursor(.F.)
	
	oBrowse:Activate()
	
	SetKey( VK_F12, bCodeF12 )
EndIf

Return lRet

/*/{Protheus.doc} M4M010Lege
	Função utilizada para legenda da FWmBrowse de NFS

@author Claudio Donizete
@since 10/12/2015
@version 1.0
/*/
Function M4M030Lege(cAlias, nReg, nOpc, nTipo)
Local aRet       := {}

Aadd(aRet, { "SF2->F2_TIPO=='1' .And. SF2->F2_STATUS=='1'", 	"BR_VERDE"	 , STR0037  } ) //"NF.Normal"
Aadd(aRet, { "SF2->F2_TIPO=='2' .And. SF2->F2_STATUS=='1'", 	"BR_VERMELHO"	 , STR0038  } )//"NF.Devolucao"
Aadd(aRet, { "SF2->F2_TIPO=='3' .And. SF2->F2_STATUS=='1'", 	"BR_AZUL"	 , STR0039  } )//"NF.Complemento de precos"
Aadd(aRet, { "SF2->F2_TIPO=='6' .And. SF2->F2_STATUS=='1'", 	"BR_MARROM"	 , STR0105  } )//"NF.Complemento de ICMS"
Aadd(aRet, { "SF2->F2_TIPO=='7' .And. SF2->F2_STATUS=='1'", 	"BR_AMARELO" , STR0106  } )//"NF.Complemento de IPI"
Aadd(aRet, { "SF2->F2_TIPO=='4' .And. SF2->F2_STATUS=='1'", 	"BR_LARANJA" , STR0144  } )//"NF.Beneficiamento'
Aadd(aRet, { "(SF2->F2_TIPO=='1' .Or. SF2->F2_TIPO=='2' .Or. " +;
						" SF2->F2_TIPO=='3' .Or.	SF2->F2_TIPO=='4' .Or. " +;
						" SF2->F2_TIPO=='6' .Or. SF2->F2_TIPO=='7') .And. " +;
						" SF2->F2_STATUS=='2'", 						"BR_PRETO"	, STR0111  } )//"NF.Cancelada"

aRet := SmSubTitle(aRet, aRet, nTipo)

Return aRet	

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author Wilson Jorge Tedokon
@since 15/12/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRet       := {}
Local lAllMenu   := SmAllMenu()
Local oUser
Local cID

If !lAllMenu
	oUser      := SmUserUtil():New(.T.)
	cId        := oUser:GetIdRotina("FATURAMENTO",{"ATUALIZAÇÕES","NFE"})
EndIf

ADD OPTION aRet TITLE STR0001  	ACTION 'AxPesqui'         OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SM4M030'  OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003   ACTION 'VIEWDEF.SM4M030'  OPERATION 3  ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0110   ACTION 'M4M030Ca'         OPERATION 4  ACCESS 0 //"Cancelar"
ADD OPTION aRet TITLE STR0005   ACTION 'VIEWDEF.SM4M030'  OPERATION 5  ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0093  	ACTION "M4030Imp"         OPERATION 7  ACCESS 0 //"Imprimir"
ADD OPTION aRet TITLE STR0137   ACTION 'CsNotPed'         OPERATION 13 ACCESS 0 //"Pedidos"
ADD OPTION aRet TITLE STR0184   ACTION 'SM4C210'          OPERATION 8 ACCESS 0 //"Impressão de Etiquetas"
ADD OPTION aRet TITLE STR0196   ACTION GetPergunte() 	  OPERATION 0 ACCESS 0 //"Parâmetros"
If lAllMenu .Or. (oUser:IsPermiss(cId) .And. !(AllTrim(SuperGetMV("MV_FATUNI")) ==  "0"))
	ADD OPTION aRet TITLE STR0203  	ACTION  "NfeUtilTela('SF2','IMP_NF')" OPERATION 0 ACCESS 0 // "Enviar Nfe"
EndIf
ADD OPTION aRet TITLE STR0206   ACTION 'SmExpEtNF'  OPERATION 8 ACCESS 0 //"Exp. de etiqueta em TXT / Impressao Argox"
If lAllMenu .Or. (SmPDV() .And. SuperGetMV("MV_BXVEN") == .F.)
	ADD OPTION aRet TITLE STR0224   ACTION 'SmMsgRun(, {|| SmIPDV530() }, "Verificando vendas pendentes enviadas pelo PDV. Por favor aguarde...")'  OPERATION 8 ACCESS 0 //"Baixar Vendas Pendentes PDV"
EndIf
ADD OPTION aRet TITLE STR0235   ACTION 'VisualizaDANFE'  OPERATION 8 ACCESS 0 //"Visualizar DANFE"
If lAllMenu .Or. SmPDV()
	ADD OPTION aRet TITLE STR0236   ACTION 'M030NFCupo' OPERATION 9  ACCESS 0 //"Incluir NFe de cupom"
EndIf
If lAllMenu .Or. IsAdmin(cUsuario())
	ADD OPTION aRet TITLE STR0243 ACTION 'M4M030A' OPERATION 4 ACCESS 0 //Alterar comissão
EndIf

Return aRet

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
Local oModelSD2  := oModel:GetModel("SD2DETAIL")
Local nOperation := oModel:GetOperation()
Local l010Visual := nOperation == MODEL_OPERATION_VIEW

PRIVATE bListRefresh	

bListRefresh	:= {|| (MaFisToCols(oModelSD2:aHeader,oModelSD2:aCols,,"MT100"));
					,	A030Refresh(), oView:Refresh()}	// Carrega os valores da Funcao fiscal e executa o Refresh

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
		
//aObjM010[9] := MaFisRodape(1,oDlg,,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l010Visual)
MaFisRodape(1,oDlg,,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l010Visual)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruSF2 := FWFormStruct( 1, "SF2", /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruSD2 := FWFormStruct( 1, "SD2", /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oStruSEA := FWFormStruct( 1, "SEA", /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oStruTot := DefStrModT()
Local oStruDes := DefStrModD()
Local oStruFin := DefStrModF("SF2", "SD2")
Local oStruZ17 := FWFormStruct( 1, "Z17", /*bAvalCampo*/, /*lViewUsado*/ )
Local nI       := 0
Local lRestCall := !Empty(SmRestContent())
Local oModel
// Incluindo campos na estrutura dos vencimentos
DefStrSEA( @oStruSEA )

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM4M030", /*{ |oMdl| M4M030Pre( oMdl ) }*/, M4M030POS():New(), M4M030GRV():New(), M4M030Canc():New() )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
// Campos do cabeçalho do documento de saída
oModel:AddFields( "SF2MASTER", /*cOwner*/, oStruSF2, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ )

// Campos do folder do rodapé Totais
oModel:AddFields( "SF2TOTAIS", "SF2MASTER", oStruTot, /*bLinePre*/,  /*bPosValidacao*/, SM4M030_LoadTotais():New() )

// Campos do folder do rodapé Desconto/Frete/Despesa
oModel:AddFields( "SF2DESCON", "SF2MASTER", oStruDes, /*bLinePre*/,  /*bPosValidacao*/, SM4M030_LoadDescon():New() )

// Campos do folder do rodapé Titulos a Receber
oModel:AddFields( "SF2FINANC", "SF2MASTER", oStruFin, /*bLinePre*/,  /*bPosValidacao*/, SM4M030_LoadFinanc():New() )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
// Campos dos itens do documento de saída
oModel:AddGrid( "SD2DETAIL", "SF2MASTER", oStruSD2, M4M030LPre():New() /*bLinePre*/, M4M030LPos():New() /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "SD2DETAIL", ;
					{	{ "D2_FILIAL", 	"xFilial( 'SD2' )" }, ;
						{ "D2_DOC", 	"F2_DOC" }, ;
						{ "D2_SERIE", 	"F2_SERIE" }, ;
						{ "D2_PESSOA", 	"F2_PESSOA" }, ;
						{ "D2_TIPO", 	"F2_TIPO"} }, ;
					SD2->( IndexKey( 1 ) ) )
	
// Liga o controle de nao repeticao de linha
oModel:GetModel( "SD2DETAIL" ):SetUniqueLine( {"D2_ITEM" } )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
// Campos dos vencimentos do documento de saída
oModel:AddGrid( "SEADETAIL", "SF2MASTER", oStruSEA, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, SM4M030_LoadVencto():New())

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "SEADETAIL", { { "EA_FILIAL", "xFilial( 'SF2' )" }, { "EA_NUM", "F2_DOC" } }, SEA->( IndexKey( 1 ) ) )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
// Campos dos vencimentos do documento de saída
oModel:AddGrid( "Z17DETAIL", "SF2MASTER", oStruZ17)
// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "Z17DETAIL", { { "Z17_FILIAL", "xFilial( 'SF2' )" }, { "Z17_DOC", "F2_DOC" }, { "Z17_SERIE", "F2_SERIE" }, { "Z17_PESSOA", "F2_PESSOA" }, { "Z17_TIPO", "F2_TIPO" } }, Z17->( IndexKey( 1 ) ) )
oModel:GetModel( "Z17DETAIL" ):SetOptional(.T.)

oModel:GetModel( "SEADETAIL" ):SetNoInsertLine(.T.) //Bloqueia a inserção de linha
oModel:GetModel( "SEADETAIL" ):SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
oModel:GetModel( "SEADETAIL" ):SetOnlyQuery(.T.) //NÃO GRAVA O DADO NO COMMIT
oModel:GetModel( "SEADETAIL" ):SetOptional(.T.) //Grid de vencimentos não é obrigatória

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0007 ) // Documento de Saída

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SF2MASTER" ):SetDescription( STR0007 ) // "Documento de Saída"
oModel:GetModel( "SD2DETAIL" ):SetDescription( STR0010 ) // "Documento de Saida - Itens"
oModel:GetModel( "SF2TOTAIS" ):SetDescription( STR0011 ) // "Totais"
oModel:GetModel( "SF2DESCON" ):SetDescription( STR0012 ) // "Desconto/Despesa/Frete"
oModel:GetModel( "SF2FINANC" ):SetDescription( STR0143 ) // "Fincanceiro"
oModel:GetModel( "SEADETAIL" ):SetDescription( STR0014 ) // "Títulos a Receber"

// Valida a ativação do Model.
oModel:SetVldActivate({|oModel| M4M030VAct(oModel,lRestCall)})

// Executa bloco de código ao ativar o Model.
oModel:SetActivate({|oModel, oOwner| M4M030Act(oModel, oOwner)})  
FstAddLKD("F2_PESSOA", {|cField| M4030Conpd(cField)	}) // Altera a consulta padrão (lookup)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030VAct
Valida a ativação do model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M030VAct(oModel,lRestCall)
Local lRet := .T.
Local nOperation := oModel:GetOperation()

Default lRestCall := .F.

If nOperation != 1 //Não valida na visualização
	lRet := ValDataEst("SD2", dDataBase(), "")
EndIf

If	lRet .and.;
	(nOperation == MODEL_OPERATION_UPDATE .or.;
	nOperation == MODEL_OPERATION_DELETE)

	If !Empty(SF2->F2_DTEXP)
		HELP(2,"SINTEGRA",STR0103,STR0104) //"Esta nota fiscal ja foi exportada para Sintegra e nao podera ser alterada ou excluida."###"Verifique a nota fiscal selecionada."
		lRet := .F.
	ElseIf nOperation == MODEL_OPERATION_UPDATE .and. SF2->F2_STATUS=='2'
	    HELP(2,"TITCANCEL",STR0112,STR0113) //"Este documento encontra-se cancelado."###"Só será permitida a exclusão desse documento."
	     lRet := .F.
	ElseIf !Empty(SF2->F2_NFBAPCC) .and. SF2->F2_NFBAPCC <> SF2->(F2_DOC+F2_SERIE)
		HELP(2,"PIS/COFINS/CSLL",STR0134,STR0135 + SF2->F2_NFBAPCC) //"Esta faz parte da base de PIS / COFINS /CSLL de outra nota fiscal e nao pode ser excluída ou cancelada."###"Verifique a nota fiscal / Serie"
		lRet := .F.
	ElseIf !Empty(SF2->F2_NFRETIR) .and. SF2->F2_NFRETIR <> SF2->(F2_DOC+F2_SERIE)
		HELP(2,"IRFF",STR0136,STR0135 + SF2->F2_NFRETIR) //"Esta faz parte do valor do IRRF de outra nota fiscal e nao pode ser excluída ou cancelada."###"Verifique a nota fiscal / Serie"
		lRet := .F.
	ElseIf nOperation == MODEL_OPERATION_DELETE .And. !IsInCallStack({"SM4A030", "FATUNOTAS" }) .And. !VlSpedExc(,lRestCall) // Valida prazo de cancelamento da NFE para notas fiscais eletrônicas
		lRet := .F.
	ElseIf !IsInCallStack({"M4M030Ca" , "SM4A030", "FATUNOTAS"}) .And. !Empty(SF2->F2_CHVNFE)
		HELP(2,"EXCLNF",STR0189,STR0190)//"A Nota Fiscal não pode ser excluida."##"A Nota Fiscal ja foi transmitida para o Sefaz, portanto não poderá ser excluida."
		lRet := .F.	
	
	ElseIf !lRestCall .And. nOperation == MODEL_OPERATION_DELETE .And. !Empty(SF2->F2_CUPOM) .And. !IsInCallStack("SmCanPDV")
		HELP(2,"EXCLNF",STR0189,STR0225)//"A Nota Fiscal não pode ser excluida."###"Documento gerado por meio da Integração com PDV."
		lRet := .F.
	Else                                                          
		lRet := M4M030DelF2(SF2->(RecNo()))
	EndIf                                                            

EndIf

bCodeF4	:=  SetKey( VK_F4 )
SetKey(VK_F4,{||A430Stok()})

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030Pre
Pré validação do Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
/*
Static Function M4M030Pre(oModel)
Local nOperation := oModel:GetOperation()
Local lRet       := .T.

If nOperation == MODEL_OPERATION_UPDATE
	oModel:SetValue("SF2MASTER","F2_STATUS", "2")
EndIf

Return lRet
  */
//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030LPre
Pré validação da linha do Grid
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT M4M030LPre PARAMS ( oModelGrid, nLine, cAction )
Local aArea      := GetArea() 
Local oModelSD2  := oModelGrid
Local nLin       := nLine
Local lRet       := .T.

If ValCodPro()

	If !Empty(oModelSD2:GetValue("D2_CODPROD")) .And. (cAction == 'DELETE' .or. cAction == 'UNDELETE')
		lRet := VldRatGrid()
		
		If lRet
			If !MaFisFound("IT",nLin)
				MaFisAdd("","",0,0,0,CriaVar("SD2","D2_NFORI"),CriaVar("SD2","D2_SERIORI"),,0,0,0,0,0)
			EndIf
			MaFisDel(nLin, !oModelSD2:Isdeleted())
			Eval(bRefresh)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua o ajuste dos campos referentes ao PESO (F2_PESBRUT e F2_PESLIQ)   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CalcPeso(2, cAction)
		EndIf
	Else
		lRet := IIF(cAction == "SETVALUE", VldRatGrid(), .T.)
	EndIf

	oModelSD2:GoLine(nLin)
	
	RestArea( aArea )
Else
	lRet:=.F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030LPos
Pós validação da linha do GRID
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT M4M030LPos PARAMS (oModelGrid, nLine)
Local lRet       := .T.
Local oModelSD2  := oModelGrid
Local oModel     := oModelSD2:GetModel()
Local nLin       := nLine  

If m4m030NoVld()
	maFisPost('SD2DETAIL', oModelGrid:GetLine())
Else
	SmIteToFis(oModelSD2, nLine, "SD2") 
	SmFisDup(nLine)
EndIf

If oModelSD2:GetValue("D2_TOTAL") == 0
	SmHelp(2, "invalidValue", "Total do item deve ser maior do que zero", "Informe o preço e a quantidade para o total ser calculado")
	lRet := .F.
EndIf

If lRet .And. !oModelSD2:IsDeleted()
	If oModel:GetValue("SF2MASTER", "F2_TIPO") $ "1|2|4" .And. Empty(oModelSD2:GetValue("D2_QUANT"))
		HELP(2,"QUANTITEM",STR0058,STR0059) //"Quantidade invalida."###"Varifique a quantidade do item."
		lRet := .F.
	EndIf
	
	// Se estiver faturando um pedido, verifica se a quantidade faturada é compativel com a quantidade disponivel no pedido.
	If lRet .And. !Empty(oModelSD2:GetValue("D2_NUMPED"))
		SC6->(DbSetOrder(1))
		SC6->(SMSeek(xFilial("SC6")+oModelSD2:GetValue("D2_NUMPED")+oModelSD2:GetValue("D2_ITEMPV")))
		// Se a quantidade for maior que a quantidade disponivel.
		If oModelSD2:GetValue("D2_QUANT") > (SC6->C6_QUANT-SC6->C6_QTDFAT)
			lRet := .F.
			HELP(2,"QUANTITEM", "Quantidade informada maior que a quantidade disponível do pedido informado: " + AllTrim(Transform((SC6->C6_QUANT-SC6->C6_QTDFAT),"@E 999.99")),"Verifique a quantidade informada") 
		Endif
	Endif
	
	If 	(oModel:GetValue("SF2MASTER", "F2_TIPO") $ "2" .or.;
		(oModel:GetValue("SF2MASTER", "F2_TIPO") $ "1|4" .and. (SF4TIPOD(oModelSD2:GetValue("D2_TES"))=="D"))) .And.;
		Empty(oModelSD2:GetValue("D2_NFORI")) .And. Empty(oModelSD2:GetValue("D2_ORINFE"))
		//
		HELP(2,"NFORIOBRIG",STR0060,STR0061) //"Nota Fiscal e Serie Origem invalida."###"O numero da Nota Fiscal Origem deve ser informada nas Notas Fiscais de Devolucao de Vendas."
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida documentos de Origem - por Daniel Matos - 16/05/08
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		lRet := M4M030ItDev(oModel, oModelSD2)
	EndIf
	
	If lRet
		lRet := FValProAti(oModelSD2:GetValue("D2_CODPROD"))
	EndIf     

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida controle de Lote - por Rafael Almedia - 03/02/09
	//| Ajustado a validacao para TES que nao movimenta estoque.
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
   	If lRet
	 	lRet := ValidLinhaPC(	oModelSD2:aCols,;
	 							oModelSD2:aHeader,;
	 							nLin,;
	 							oModel:GetValue("SF2MASTER", "F2_TIPO"),;
	 							oModel:GetValue("SF2MASTER", "F2_PESSOA"),;
	 							.T.;
	 							)	
	EndIf  
	
	If lRet
		If 	(oModel:GetValue("SF2MASTER", "F2_TIPO") <> "4" .And. POSICIONE("SF4",1,oModelSD2:GetValue("D2_TES"),"F4_PODER3") == "R") .Or.;
			(oModel:GetValue("SF2MASTER", "F2_TIPO") == "4" .And. (POSICIONE("SF4",1,oModelSD2:GetValue("D2_TES"),"F4_PODER3") <> "R" ))
			lRet:=.F.		
			HELP(2,"TESPODER3",STR0124,STR0125)
		EndIf
	EndIf	

   	If lRet
		lRet := ValTesIss("SF4")
	EndIf
EndIf	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030POS
Pós validação do Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT M4M030POS PARAMS (oModel)
Local aErro      := {}
Local aAuxDev    := {}
Local aColsl     := {}
Local aColsSDEl  := {}
Local cTes       := ""
Local lVLotPed   := (SuperGetMV("MV_VLOTPED") == "S")
Local nOperation := oModel:GetOperation()
Local oSF2       := oModel:GetModel("SF2MASTER")
Local oModelSD2  := oModel:GetModel("SD2DETAIL")
Local oFin       := oModel:GetModel("SF2FINANC")
Local oModelSEA  := oModel:GetModel("SEADETAIL")
Local oModelZ17  := oModel:GetModel("Z17DETAIL")
Local oTotais    := oModel:GetModel("SF2TOTAIS")
Local nX         := 0
Local nI         := 0
Local nY         := 0
Local nLine      := 0
Local nCtd       := 0
Local nPos       := 0
Local nQtdDev    := 0
Local nTotParc   := 0
Local nBaseDup   := 0
Local nBaseConv  := 0
Local nComPrd    := 0
Local lCondNat   := .F.
Local lTes1      := .F.
Local lTes2      := .F.
Local lUseComPrd := .F.
Local lVlrZero   := .F.
Local lRet       := .T.
Local cChvNFDev
Local nDescMax   :=DescMax()
Local cItRat     := ""
Local cEspecie   := ""
Local nComReg    := 0
Local nIPI       := 0
Local nST        := 0
Local nImposto   := 0
Local cTpST      := ""
Local cTpIPI     := ""
Local nTotIPI    := 0
Local nTotST     := 0
Local nValParc   := 0
Local cNumero    := "         "
Local lAskNFSer  := .T.
Local cCond      := oFin:GetValue("FIN_COND")
Local cForma     := oFin:GetValue("FIN_FORMA")
Local nGetNota
Local cSerie
Local nCount
Local dDataSai
Local cHoraSai
Local cDupCred  := ""
Local cLocal    := ""
Local aAreaSF2
Local cRatObr   := SuperGetMV("MV_RATOBR")
Local lRatObr   := Substr(cRatObr,AT("DocSai=",cRatObr)+7,1) == "1"
Local oGetD
Local lDescPrd   := SuperGetMV("MV_DESCPRD",.F.,.F.)
Local nPrdDesc   := 0
Local nMaxDesc   := 0

If GetRemoteType() == -1
	MaFisCanSum(.T.)
	MaFisItArred(oModelSD2)
	MaFisAtuCab()
	MaFisCanSum(.F.)
EndIf

Private Inclui  := (nOperation == MODEL_OPERATION_INSERT)
Private Altera  := (nOperation == MODEL_OPERATION_UPDATE)

cTpST  := POSICIONE("SE6", 1,  cCond, "E6_SOLID") // Tipo de parcelamento do Imposto
cTpIPI := SE6->E6_IPI

// se for NAO exclusao, deve validar as TES, condicao de pagamento
// valores das duplicatas, itens e cheques
If nOperation <> MODEL_OPERATION_DELETE
	
	If lRet
		If lVLotPed
			oGetD         := GetDadosFirst():New()
			oGetD:aCols   := oModelSD2:aCols
			oGetD:aHeader := oModelSD2:aHeader	
		EndIf

		For nCtd := 1 to oModelSD2:GetQtdLine()
			If !oModelSD2:IsDeleted(nCtd)
				oModelSD2:GoLine(nCtd)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verificar se algum item TES gera Duplicata para ³
				//³Validar  Campos Condicao Pagto e Natureza       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lCondNat .And. M->F2_TIPO != "4"
					cTes := oModelSD2:GetValue("D2_TES")
					If SF4->(SMSeek(xFilial("SF4")+cTes)) .And. SF4->F4_DUPLIC == "1"
						lCondNat := .T.
					Endif
				EndIf

				//Verifica se o percentual de desconto informado e permitido.
				If IsInCallStack("SM4M030") .And. oModelSD2:GetValue("D2_DESCONT") >  nDescMax
					HELP(2,"DESCONTO",STR0175,STR0177+Alltrim(Transform( nDescMax, "@E 999,999.99" ))+Space(10)+STR0176) //O valor de desconto informado é maior que o permitido no cadastro de usuários.
					lRet := .F.
					Exit
				EndIf

				If oModelSD2:GetValue("D2_ICMSRET") < 0
					HELP(2,"ICMSRETNEG","Valor do ICMS retido negativo","Verifique os cadastros envolvidos no cálculo de retenção do ICMS solidário" )
					lRet := .F.
					Exit
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se caso tenha informado um Vendedor, ³
				//³ Usuário(a) deverá informa um percentual       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nComPrd := oModelSD2:GetValue("D2_COMISS")
				nComReg := oModelSD2:GetValue("D2_RGCOMIS")
				nTotIPI += oModelSD2:GetValue("D2_VALIPI")
				nTotST  += oModelSD2:GetValue("D2_ICMSRET")
				If (nComPrd > 0 .Or. nComReg > 0) .And. !lUseComPrd
					lUseComPrd := .T.
				EndIf
				If lVLotPed
					oGetD:nAT     := nCtd
					lRet := ValidLote(oModelSD2, oGetD)
				EndIf

				If !lRet
					Exit
				EndIf
				
				//Verifica o limite de desconto do produto
				If lDescPrd
					nMaxDesc := POSICIONE("SB1", 1, oModelSD2:GetValue("D2_CODPROD"), "B1_LIMDESC")
					nPrdDesc := oModelSD2:GetValue("D2_VALDESC") / oModelSD2:GetValue("D2_TOTAL")
					If nPrdDesc > (nMaxDesc / 100)
						SMHelp(2,"LIMDESC", STR0248, STR0249 + AllTrim(oModelSD2:GetValue("D2_CODPROD")) + " " + STR0250 + oModelSD2:GetValue("D2_ITEM") + " " + STR0251 + AllTrim(STR((nMaxDesc / 100) * oModelSD2:GetValue("D2_TOTAL"))) + " (" + AllTrim(STR(nMaxDesc)) + "%)")
						lRet := .F.
						EXIT
					EndIf
				EndIf
			EndIf
		Next nCtd
				
		If SuperGetMV("MV_VENDCOM") == "1"
			If lRet
				If 	(!Empty(oSF2:GetValue("F2_VEND1")) .And. oSF2:GetValue("F2_COMIS1") = 0) .Or.;
						(!Empty(oSF2:GetValue("F2_VEND2")) .And. oSF2:GetValue("F2_COMIS2") = 0) .Or.;
						(!Empty(oSF2:GetValue("F2_VEND3")) .And. oSF2:GetValue("F2_COMIS3") = 0)
					If M->F2_COMCLI == 0 .And. !lUseComPrd
						SmHelp(2,"COMISSAO", STR0126, STR0127, "F2_COMCLI")
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
				
		If lRet .and. lCondNat
			// se TES Gera Duplicata Campos Cond./Natureza sao Obrigatorio
			//Base de calculo das duplicatas geradas no financeiro
			nBaseDup := Round(MaFisRet(,"NF_BASEDUP"), 2)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a condicao de pagamento.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oModelZ17:isEmpty()
				If 	( nBaseDup > 0 .And. Empty(cCond) ) .And.;
						!(oSF2:GetValue("F2_TIPO") $ "2|7" )//Devolucao # Comp.IPI.
					HELP(2,"CONDPAG",STR0068,STR0069)  //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Titulos a Receber."
					lRet := .F.
				EndIf
				
				If lRet .And. !SmVldCond(cCond, oTotais:GetValue("TOT_PEDIDO"))
					lRet := .F.
				EndIf
			
	            //Verifica se a condicao de pagamento utiliza Cheque
				If lRet .And. !Empty(cCond)
					SE6->( DbSetOrder(1) )
					If SE6->( SMSeek(xFilial("SE6")+ cCond) )
						If SE6->E6_CHEQ == "1"
							If !CondPagChk(oModel)
								lRet := .F.
							EndIf
						EndIf
					EndIf
				EndIf
			Else
				For nX := 1 To oModelZ17:GetQTDLine()
					If !oModelZ17:IsDeleted(nX)
						If ( nBaseDup > 0 .And. Empty(oModelZ17:GetValue("Z17_COND")) ) .And.;
								!(oSF2:GetValue("F2_TIPO") $ "2|7" )//Devolucao # Comp.IPI.
							HELP(2,"CONDPAG",STR0068,STR0069)  //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Titulos a Receber."
							lRet := .F.
							Exit
						EndIf
						
						If !SmVldCond(oModelZ17:GetValue("Z17_COND"), oTotais:GetValue("TOT_PEDIDO") ;
							,	oModelZ17:GetValue("Z17_PAGO") == "1", oModelZ17:GetValue("Z17_FORMPG"))
							//
							lRet := .F.
							Exit
						EndIf
					EndIf
				Next nX
			EndIf

			If lRet .And. nBaseDup > 0 .And. Empty(oFin:GetValue("FIN_CODCAT")) .And. oSF2:GetValue("F2_TIPO") <> "2"
				HELP(2,"NATUREZ",STR0091,STR0092)  //"Categoria obrigatória."###"Selecione uma categoria."
				lRet := .F.
			EndIf

			If lRet
				nLine     := oModelSEA:GetLine()
				nTotParc  := 0
		
				For nI := 1 to oModelSEA:GetQtdLine()
					oModelSEA:GoLine(nI)
					If !oModelSEA:IsDeleted()
						nTotParc += Round(oModelSEA:GetValue("EA_VALOR"),TamSx3("EA_VALOR")[2])
					EndIf
				Next nI
				
				oModelSEA:GoLine(2)
				oModelSEA:GetLine()
				nValParc := oModelSEA:GetValue("EA_VALOR")
				nIPI := smValImp(oModelSEA:GetValue("EA_PARCELA"), 2, cTpIPI, nTotIPI, oModelSEA:GetValue("EA_VALOR"), nTotParc)
				nST  := smValImpST(oModelSEA:GetValue("EA_PARCELA"), 2, cTpST, nTotST, oModelSEA:GetValue("EA_VALOR"), nTotParc)
				
				nImposto:= nIPI + nST
				
				//Verifica se o valor do imposto é maior que a 1º parcela
				If nImposto > nValParc .And. SuperGetMV("MV_STBONIF")
					HELP(2, "PARC", STR0209, STR0210)
					lRet := .F.
				EndIf
			EndIf

			If lRet
				oModelSEA:GoLine(nLine)
				lVlrZero :=  (nTotParc == 0)
		
				// converte de moeda 1(corrente) para moeda selecionada.
				nBaseConv := xMoeda(nBaseDup, 1, Val(oFin:GetValue("FIN_MOEDA")), oSF2:GetValue("F2_EMISSAO"))
				
				// se o valor da base das duplicatas for maior q zero e a convertida
				// nao for, nao encontrou o fator de conversao da moeda.
				If nBaseConv <= 0 .And. nBaseDup > 0
					HELP(2,"VLRDUPL",STR0099,STR0100) //"Não existe cotação para a moeda selecionada."## "Verifique se existe cotação para a moeda selecionada."
					lRet := .F.
				ElseIf ( nBaseConv > 0 .And. lVlrZero ) .And. oSF2:GetValue("F2_TIPO") <> "2"
					If SuperGetMV("MV_TPRETPC") == 1
						HELP(2,"VLRDUPL",STR0098,STR0097) //"Não pode existir duplicata(s) sem valor."## "Verifique o(s) valor(es) da(s) duplicata(s)."
					Else
						HELP(2,"VLRDUPL",STR0098,STR0191) //"Não pode existir duplicata(s) sem valor."## "Verifique o(s) valor(es) da(s) duplicata(s)."
					EndIf
					lRet := .F.
				ElseIf (nBaseConv > 0 .And. nTotParc <> nBaseConv ) .And. oSF2:GetValue("F2_TIPO") <> "2" .And. Empty(oSF2:GetValue("F2_CUPOM"))
					HELP(2,"VLRDUPL",STR0096+ transform(nTotParc-nBaseConv,"@E 99,999,999,999.99"),STR0097) //"A soma dos valores das duplicatas difere do total da nota em " ## "Verifique o(s) valor(es) da(s) duplicata(s)."
					lRet := .F.
				Endif
			EndIf
		EndIf
	EndIf

	If lRet
		If !( ChkSellers({oSF2:GetValue("F2_VEND1"), oSF2:GetValue("F2_VEND2"), oSF2:GetValue("F2_VEND3")}) )
			SMHelp(2,"VENDINTV",STR0226,STR0227)
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .And. GetRemoteType() != -1
		If POSICIONE("SA1",1,oSF2:GetValue("F2_PESSOA"),"A1_ATIVO") == "2"
			SMHelp(2,"CLIEINTV",STR0246,STR0247)
			lRet := .F.
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o cliente possui Limite de Credito. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  
	If lRet .and. nOperation <> MODEL_OPERATION_UPDATE
		If POSICIONE("SA1",1,M->F2_PESSOA,"A1_CREDITO") == "S" .And. !FVerAVista(cCond)
			nValTotal := M010CalcCR(oSF2:GetValue("F2_PESSOA"))  //Calcula Valor Total - Contas a Receber
			nValTotal += M010CalcPV(oSF2:GetValue("F2_PESSOA"))	 //Calcula Valor Total - PV
			//nValTotal += nTotParc
			If nValTotal > POSICIONE("SA1",1, oSF2:GetValue("F2_PESSOA"), "A1_LIMCRED") //limite > valor em aberto + nota
				nValLim := POSICIONE("SA1",1, oSF2:GetValue("F2_PESSOA"), "A1_LIMCRED")
				If MsgYesNo(STR0115+AllTrim(Transform(nValLim,"@E 99,999,999,999.99"))+STR0116+;
						AllTrim(Transform(nValTotal,"@E 99,999,999,999.99"))+". Deseja continua com o faturamento?")
					lRet := .T.
				Else
					lRet := .F.
					Help(2,"CREDITO","Pedido não será faturado")
				EndIf
			Endif
		EndIf
	Endif

	If lRet
		//Validando forma de pagamento
		If !oModelZ17:isEmpty()
			For nX := 1 To oModelZ17:GetQTDLine()
				If !oModelZ17:IsDeleted(nX)
					cForma := oModelZ17:GetValue("Z17_FORMPG", nX)
					If SmVldForma(cForma, nBaseDup, nOperation) .And. (inclui .Or. altera) .And. !Empty(cForma) .And. !Empty(nBaseDup)
						lRet := !Empty(SmGetForma(oModelZ17:GetValue("Z17_FORMPG", nX), oModelZ17:GetValue("Z17_COND"), nBaseDup))
						If !lRet
							EXIT
						EndIf
					EndIf
				EndIf
			Next nX
		ElseIf SmVldForma(cForma, nBaseDup, nOperation) .And. (inclui .Or. altera) .And. !Empty(cForma) .And. !Empty(nBaseDup)
			lRet := !Empty(SmGetForma(cForma, cCond, nBaseDup))
		EndIf
	EndIf
	
	If lRet .And. !Empty(oFin:GetValue("FIN_FORMA"))
		If oFin:GetValue("FIN_FORMA") $ "003|004"
			If !Empty(oFin:GetValue("FIN_BANDCA")) .And. !SMFILZ1819("Z18", oFin:GetValue("FIN_BANDCA"))
				lRet := .F.
				Help(2,"BANDEIRA", STR0231, STR0232)
			ElseIf !Empty(oFin:GetValue("FIN_OPERPG")) .And. !SMFILZ1819("Z19", oFin:GetValue("FIN_OPERPG"))
				lRet := .F.
				Help(2,"OPERADORA", STR0233, STR0234)
			EndIf
		EndIf
	EndIf
	
	If lRet .And. !oModelZ17:isEmpty()
		For nX := 1 To oModelZ17:GetQTDLine()
			If !oModelZ17:IsDeleted(nX)
				If oModelZ17:GetValue("Z17_FORMPG") $ "003|004"
					If !Empty(oModelZ17:GetValue("Z17_BANDCA")) .And. !SMFILZ1819("Z18", oModelZ17:GetValue("Z17_BANDCA"), oModelZ17:GetValue("Z17_FORMPG"))
						lRet := .F.
						Help(2,"BANDEIRA", STR0231, STR0232)
					ElseIf !Empty(oModelZ17:GetValue("Z17_OPERPG")) .And. !SMFILZ1819("Z19", oModelZ17:GetValue("Z17_OPERPG"), oModelZ17:GetValue("Z17_FORMPG"))
						lRet := .F.
						Help(2,"OPERADORA", STR0233, STR0234)
					EndIf
				EndIf
			EndIf
		Next nX
	EndIf
EndIf

If lRet
	lRet := .F.
	nX   := 1
	While !lRet .And. nX <= oModelSD2:GetQtdLine()
		oModelSD2:GoLine(nX)
		If !oModelSD2:IsDeleted()
			lRet  := .T.
		EndIf
		nX++
	End

	If !lRet
		HELP(2,"NOITENS",STR0085,STR0086)	 //"Não é possível gravar uma nota fiscal sem itens."###"Selecione pelo menos um produto para efetuar a venda."
	EndIf
	
	If lRet .And. (nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE)// so incl/alteracao

		For nCtd := 1 to oModelSD2:GetQtdLine()
			oModelSD2:GoLine(nCtd)
				
			cChvNFDev := oModelSD2:GetValue("D2_NFORI")
			If ! Empty(cChvNFDev) .And.!oModelSD2:IsDeleted()
				cChvNFDev += oModelSD2:GetValue("D2_SERIORI")
				cChvNFDev += oSF2:GetValue("F2_PESSOA")
				cChvNFDev += "1"
				cChvNFDev += oModelSD2:GetValue("D2_ITEMORI")
				nQtdDev   := oModelSD2:GetValue("D2_QUANT")
				nPos := Ascan(aAuxDev,{|x| x[1]== cChvNFDev})
				If nPos > 0
					aAuxDev[nPos,2] += nQtdDev
				Else
					AADD(aAuxDev,{ cChvNFDev, nQtdDev })
				EndIf
				
				cTes := oModelSD2:GetValue("D2_TES")
				If oSF2:GetValue("F2_TIPO")=="1" .And.;
						SF4->(SMSeek(xFilial("SF4")+cTes)) .And. SF4->F4_PODER3 != "D"
					lRet := .F.
					HELP(2,"Atenção",'TES não pode ser utilizada para retorno de beneficiamento, devido campo "Poder Terc." não ser do tipo "D-Devolução"',"Verifique a configuração da TES utilizada para retorno")
					aAuxDev := {}
					Exit
				Endif
				  
			EndIf
		Next
		
		For nCtd := 1 TO Len(aAuxDev)
			SD1->(dbSetOrder(1))
			If SD1->(SMSeek(xFilial("SD1")+aAuxDev[nCtd,1]))// cChvNFDev
				If SD1->(D1_QUANT-D1_QTDDEV) < aAuxDev[nCtd,2]
					Help(2,"ERRO",STR0089+SD1->D1_DOC+"/"+SD1->D1_SERIE+" - "+SD1->D1_ITEM,STR0090, "")
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next
	EndIf
EndIf

If lRet
	lRet:=SmVldTabPrc(oSF2:GetValue("F2_TABELA"), cCond)
EndIf
cEspecie := oSF2:GetValue("F2_ESPECIE")
If lRet
	// Verificar se documento é um RPS e exigir ou nao o preenchimento do campo codigo de municipio de prestação
	If Alltrim(cEspecie) == "RPS"
		If 	Empty(oSF2:GetValue("F2_MUNPRES")) .Or.;
				Empty(oSF2:GetValue("F2_DESCMUN"))
			If lRPS
				HELP(2,STR0140,STR0141,STR0142) //"Atenção"###""Existem pedidos com Munípio de Prestação diferentes"###"Favor preencher os campos código e Descrição do Munípio de Prestação"
				lRet := .F.
			Endif
		Endif
	Endif
Endif

If 	lRet .And. nOperation == MODEL_OPERATION_UPDATE
	oSF2:SetValue("F2_STATUS", "2") // Cancela nota
EndIf

If lRet .And. !(nOperation == MODEL_OPERATION_DELETE)
	If (Len(aColsSDE) > 0 .And. (Len(aColsSDE) > 1 .Or. !Empty(aColsSDE[1][2][1][3]))) .Or. lRatObr
		aColsl    := aClone(oModelSD2:aCols)
		aColsSDEl := aClone(aColsSDE)
		//corrige os arrays eliminando as linhas correspondentes aos itens deletados
		CorrArrRat(@aColsl, @aColsSDEl)
		
		If  Len(aColsSDEl) < Len(aColsl)
			For nX := 1 To Len(aColsl)
				If aScan(aColsSDEl,{|x| x[1] == aColsl[nX][6]}) == 0
					cItRat += aColsl[nX][6] + ", "
				EndIf
			Next nX
			Help(2,"Rateio",STR0194,STR0195+SubStr(cItRat,1,Len(cItRat)-2))//Existem itens no Documento de Saída que não possuem rateio##É necessário informar o rateio em todos os itens do Documento de Saída.
			lRet := .F.
		EndIf
	EndIf
EndIf

If lRet .And. !Empty(oModel:GetValue("SF2DESCON", "DES_FRETE")) .And. Empty(oSF2:GetValue("F2_TPFRETE"))
	HELP(2,"",STR0201,STR0202)
	lRet := .F.
EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se possui itens com produtos repetidos e o saldo. ³//
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If lRet .And. oSF2:GetValue("F2_TIPO") $ "1|2|4" .And. SuperGetMV("MV_ESTNEG")== "2" .And. !(nOperation == MODEL_OPERATION_DELETE)
	aProds := {}
	nLine := oModelSD2:GetLine()
	For nCtd := 1 to oModelSD2:GetQtdLine()
		oModelSD2:GoLine(nCtd)
		cProd := oModelSD2:GetValue("D2_CODPROD")+oModelSD2:GetValue("D2_LOTE")
		cTes := oModelSD2:GetValue("D2_TES")
		cLocal := oModelSD2:GetValue("D2_LOCAL")
		If !oModelSD2:IsDeleted()
			If (nPos := aScan(aProds, {|aLine| aLine[1] == cProd .And. aLine[4] == cTes .And. aLine[5] == cLocal})) > 0
				aProds[nPos, 2] += oModelSD2:GetValue("D2_QUANT")
			Else
				aAdd(aProds, {cProd, oModelSD2:GetValue("D2_QUANT"), oModelSD2:GetValue("D2_QATU"), oModelSD2:GetValue("D2_TES"), oModelSD2:GetValue("D2_LOCAL") })
			Endif
		EndIf
	Next
	oModelSD2:GoLine(nLine)
	For nCtd := 1 To len(aProds)
		If aProds[nCtd, 3] < aProds[nCtd, 2] .And. Posicione("SF4", 1, aProds[nCtd, 4], "F4_ESTOQUE") == "1"
			If Posicione("SB2", 2,aProds[nCtd, 1]+aProds[nCtd, 5], "B2_SALPV") < aProds[nCtd, 2]
				HELP(2, "ESTNEG", STR0207, STR0208)
				lRet:= .F.
				Exit
			EndIf
		Endif
	Next
EndIf

If lRet .And. nOperation == MODEL_OPERATION_INSERT
	dDataSai := oSF2:GetValue("F2_DTSAIDA")
	cHoraSai := oSF2:GetValue("F2_HRSAIDA")
	
	//Se a data de saída for menor que a de emissão, erro
	If !Empty(dDataSai) .And. dDataSai < oSF2:GetValue("F2_EMISSAO")
		SmHELP(2, "DTSAIDA", STR0217, STR0219)
		lRet:= .F.
	EndIf

	//Se a data de saída for igual a de emissão, mas a hora for menor, erro
	If lRet .And. (Empty(dDataSai) .Or. dDataSai == oSF2:GetValue("F2_EMISSAO")) ;
			.And. !Empty(StrTran(cHoraSai, ":", "")) .And. cHoraSai != "00:00" ;
			.And. oSF2:GetValue("F2_HREMIS") > cHoraSai
		//
		SmHELP(2, "HRSAIDA", STR0218, STR0219)
		lRet:= .F.
	EndIf
	If lRet .And. oSF2:GetValue("F2_TIPO") $ "124" //Se for normal, devolução ou beneficiamento, move estoque
		lRet := SmVldDtEst(oSF2:GetValue("F2_EMISSAO"), oModelSD2, "SD2")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consiste se a chave já existe.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet
	If oModel:GetValue("SF2TOTAIS", "TOT_PEDIDO") == 0
		lRet := .F.
		Help(2,"DESC INVALIDO",STR0254,STR0255)
	EndIf
EndIf

If lRet .And. nOperation == MODEL_OPERATION_INSERT //Se não for cancelamento
	cNumero := oSF2:GetValue("F2_DOC")
	cSerie := oSF2:GetValue("F2_SERIE")
	lAskNFSer := Type("lShowView") != "L" .Or. lShowView
	If Empty(cNumero)
		//Se for simulation, n deve pedir número de nota e ficar travando o lock
		If SmIsSimulation()
			nGetNota := 1
		Else
			While (nGetNota := SmallNumLK(@cSerie, @cNumero,, lAskNFSer)) != 1 ;
					.And. nGetNota != 0
				//
				Sleep(100)
			End
		EndIf
	Else
		nGetNota := 1
	EndIf
	
	If nGetNota != 1
		If Empty(cNumero)
			SmHELP(2,"NRONOTA", STR0212, STR0213)
		EndIf
		lRet := .F.
	EndIf

	If lRet .And. Alltrim(oSF2:GetValue("F2_ESPECIE")) == "SPED" .And. !IsNumeric(cSerie)
		SmHELP(2,"", STR0204, STR0205)
		lRet := .F.
	EndIf
	
	If lRet .And.  nOperation == MODEL_OPERATION_INSERT // Pesquisa o nr. da NFS
		aAreaSf2 := SF2->(GetArea())
		SF2->(DbSetOrder(1)) // F2_FILIAL, F2_DOC, F2_SERIE, F2_PESSOA, F2_TIPO
		If SF2->(SMSeek(xFilial("SF2") + cNumero + cSerie + oSF2:GetValue("F2_PESSOA")))
			lRet := .F.
			SmHELP(2,"", "Número+Série da Nota Fiscal já existe para essa Pessoa, inclusão não permitida", "Verifique os dados informados de forma a não duplicar uma NF já existente")
		Endif
		SF2->(RestArea(aAreaSf2))
	Endif
	
	If lRet
		//O número deve ser definido somente pelo Sistema, por isso o campo é sempre bloqueado e deve ser preenchido com loadvalue
		oSF2:LoadValue("F2_SERIE", cSerie)
		oSF2:LoadValue("F2_DOC", cNumero)
	ElseIf nGetNota == 1
		NFeUnlock() //Se ocorreu erro mas o usuário selecionou um nro de nota, garantir que o lock não fique travado
	EndIf
Endif

If lRet .And. nOperation <> MODEL_OPERATION_DELETE
	If Alltrim(oSF2:GetValue("F2_ESPECIE")) == "SPED" ;
			.And. Empty(oSF2:GetValue("F2_SERIE"))
		//
		SmHELP(2,"SEMSERIE", STR0214, STR0216)
		lRet := .F.
	EndIf
	
	If Empty(oSF2:GetValue("F2_DOC"))
		SmHELP(2,"SEMSERIE", STR0215, STR0216)
		lRet := .F.
	EndIf
EndIf


//Não permitir a mistura de itens originados de documento de duplicata de crédito e títulos comuns em uma mesma nota.
If lRet .And. nOperation <> MODEL_OPERATION_DELETE .And. oSF2:GetValue("F2_TIPO") == "2"
	For nY := 1 to oModelSD2:GetQtdLine()
		oModelSD2:GoLine(nY)
		If !oModelSD2:IsDeleted()
			If cDupCred == ""
				cDupCred := Posicione("SF1",1,oModelSD2:GetValue("D2_NFORI", nY)+oModelSD2:GetValue("D2_SERIORI", nY) + oSF2:GetValue("F2_PESSOA")+"1","F1_DUPCRED")
			ElseIf cDupCred != Posicione("SF1",1,oModelSD2:GetValue("D2_NFORI", nY)+oModelSD2:GetValue("D2_SERIORI", nY) + oSF2:GetValue("F2_PESSOA")+"1","F1_DUPCRED")
				lRet := .F.
				SmHelp(2, "Dup Cred", STR0220, STR0221)
			EndIf
		EndIf
	Next
EndIf

If lRet .And. IsInCallStack("M030NFCupo")
	cChvCup := xFilial("SF2") + oSF2:GetValue("F2_DOC") + oSF2:GetValue("F2_SERIE") + oSF2:GetValue("F2_PESSOA") + oSF2:GetValue("F2_TIPO")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030Canc
Cancel do Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT M4M030Canc PARAMS (oModel)
Local nOperation := oModel:GetOperation()

If nOperation == MODEL_OPERATION_INSERT
	MaFisEnd()
	NFeUnlock()
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030Grv
Gravação do Model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT M4M030GRV PARAMS (oModel)
Local aArea      	:= GetArea()
Local aAreaSD2   	:= SD2->( GetArea() )
Local aDadosLote 	:= {}
Local aRecSE1    	:= {}
Local aRecSE2    	:= {}
Local aPedVen    	:= {}
Local nOperation 	:= oModel:GetOperation()
Local nI         	:= 0
Local nRecSF2	 	:= 0
Local cIdentB6   	:= ""
Local cUseLote   	:= ""
Local cArquivo   	:= ""
Local nTotal	 	:= 0
Local nHdlPrv	 	:= 0		
Local cPadrao 	 	:= ""
Local cChave	 	:= ""
Local lRet       	:= .T.
Local oModelSF2  	:= oModel:GetModel( "SF2MASTER" )
Local oModelSD2  	:= oModel:GetModel( "SD2DETAIL" )
Local oModelFIN  	:= oModel:GetModel( "SF2FINANC" )
Local nValBrut   	:= 0
Local nValMerc   	:= 0
Local nComisProd 	:= 0
Local aPedRec	 	:= {}
Local aCpoSC9	 	:= {}
Local nMoedaPv   	:= SuperGetMV("MV_MOEDAPV")
Local nPercFinal
Local lIntegEst  	:= .F.
Local cD2NFORI		:= ""
Local cD2SERIORI 	:= ""
Local cD2ITEMORI 	:= ""
Local oModelZ17     := oModel:GetModel( "Z17DETAIL" )
Local nZ17Line      := 0
Local lCanSum       := MaFisCanSum(.T.)
Local cChave1		:= ""
PRIVATE cLote    := Posicione("SX5",1,"09FAT","X5_DESCRI")

Pergunte("IMP_NF",.F.)
If FunName() <> "SM4M030"
	MV_PAR06 := 1
EndIf

If 	nOperation == MODEL_OPERATION_DELETE
	If Type("lCancel") <> "U"
		nOperation := 4
	EndIf
EndIf

Begin transaction

If 	nOperation == MODEL_OPERATION_INSERT
	MaFisSetLv(.T.) // executa a funcao de livros fiscais
	
	ExistSerie(oModel:GetValue("SF2MASTER", "F2_SERIE"), oModel:GetValue("SF2MASTER", "F2_DOC"), .T.)
	If cPaisLoc <> "BRA"
		oModel:LoadValue("SF2MASTER", "F2_TIPO", "1")
		oModel:LoadValue("SF2MASTER", "F2_ESPECIE", "NF")
	EndIf

	If !oModelZ17:IsEmpty() 
		For nI := 1 To oModelZ17:GetQTDLine()
			If !oModelZ17:IsDeleted(nI)
				If nZ17Line == 0
					nZ17Line := nI
				Else
					nZ17Line := 0
					Exit
				EndIf
			EndIf
		Next
		If nZ17Line > 0
			oModelSF2:LoadValue("F2_COND", oModelZ17:GetValue("Z17_COND", nZ17Line))
			oModelSF2:LoadValue("F2_FORMAPG", oModelZ17:GetValue("Z17_FORMPG", nZ17Line))
			oModelSF2:LoadValue("F2_OPERPG", oModelZ17:GetValue("Z17_OPERPG", nZ17Line))
			oModelSF2:LoadValue("F2_BANDCA", oModelZ17:GetValue("Z17_BANDCA", nZ17Line))
			For nI := 1 To oModelZ17:GetQTDLine()
				oModelZ17:GoLine(nI)
				oModelZ17:DeleteLine(.T.)
			Next
		EndIf
	Else
		oModelSF2:LoadValue("F2_COND", oModelFIN:GetValue("FIN_COND"))
		oModelSF2:LoadValue("F2_FORMAPG", oModelFIN:GetValue("FIN_FORMA"))
		oModelSF2:LoadValue("F2_OPERPG", oModelFIN:GetValue("FIN_OPERPG"))
		oModelSF2:LoadValue("F2_BANDCA", oModelFIN:GetValue("FIN_BANDCA"))
	EndIf

	oModel:LoadValue("SF2MASTER", "F2_STATUS", "1")

	For nI := 1 To oModelSD2:GetQtdLine()
	
		oModelSD2:GoLine( nI )
		
		If FunName() <> "SM4M010"
			DbSelectArea("SD2")
			DbSetOrder(1)
			oModel:LoadValue("SD2DETAIL","D2_RGCOMIS", M2AComiss(oModel:GetValue("SF2MASTER", "F2_VEND1"),oModel:GetValue("SF2FINANC","FIN_COND"),;
													   			oModelSD2:GetValue("D2_CODPROD")))
		EndIf

		If !( oModel:GetModel("SD2DETAIL"):IsDeleted(nI) )
 			IF oModel:GetValue("SF2MASTER", "F2_TIPO") $ "1|4"
				If SF4TIPOD(oModel:GetValue("SD2DETAIL","D2_TES")) == "R"
				    cIdentB6:="SD2->D2_NUMSEQ"
 			    ELSE
					DbSelectArea("SD1")
		 			DbSetOrder(2)
	 				If SMSeek(	xFilial("SD1")+oModel:GetValue("SD2DETAIL","D2_CODPROD")+;
	 							oModel:GetValue("SD2DETAIL","D2_NFORI")+oModel:GetValue("SD2DETAIL","D2_SERIORI")+;
	 							oModel:GetValue("SF2MASTER","F2_PESSOA")+oModel:GetValue("SD2DETAIL","D2_ITEMORI"))
	 					cIdentB6:=SD1->D1_IDENTB6
					Endif
		 		EndIf
		 	EndIf

			If Empty(oModel:GetValue("SD2DETAIL","D2_CODCAT"))
				oModel:LoadValue("SD2DETAIL","D2_CODCAT", oModel:GetValue("SF2FINANC","FIN_CODCAT"))
			EndIf
			oModel:LoadValue("SD2DETAIL","D2_TIPO", 		oModel:GetValue("SF2MASTER","F2_TIPO"))
			oModel:LoadValue("SD2DETAIL","D2_EMISSAO", 	oModel:GetValue("SF2MASTER","F2_EMISSAO"))
			oModel:LoadValue("SD2DETAIL","D2_DTDIGIT",	oModel:GetValue("SF2MASTER","F2_DTDIGIT"))
			oModel:LoadValue("SD2DETAIL","D2_NUMSEQ", 	ProxNum())
			
			If cIdentB6=="SD2->D2_NUMSEQ"
				oModel:LoadValue("SD2DETAIL","D2_IDENTB6", 		oModel:GetValue("SD2DETAIL","D2_NUMSEQ"))
			Else
				oModel:LoadValue("SD2DETAIL","D2_IDENTB6", 		cIdentB6)
			EndIf                               

			cIdentB6 :=""
		EndIf
	Next nI
	
EndIf

// Exclusão ou cancelamento do documento de saída.
If 	nOperation == MODEL_OPERATION_DELETE .or.;
 	nOperation == MODEL_OPERATION_UPDATE
	
	oModelSD2 := oModel:GetModel( "SD2DETAIL" )

	LoadTit(@aRecSE1, @aRecSE2)
	
	M4M030AtuSE1(2, aRecSE1, oModel:GetValue("SF2FINANC", "FIN_CODCAT"), aRecSE2, oModel)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua o estorno do documento de saída               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "BRA"  //Atualizacao do pedido considerando o remito
		DbSelectArea("SD2")
		aAreaSD2 := GetArea()
		DbSetOrder(1)
		cSeek := SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO
		SMSeek(xFilial("SD2")+cSeek)
		While !Eof() .and. (cSeek == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO) .And. ;
							SF2->F2_FILIAL == xFilial("SD2")
			If !Empty(SD2->D2_NUMPED)  //Verifica se a NF foi gerada a partir de um pedido
				DbSelectArea("SC5")
				DbSetOrder(1)
				If SMSeek(xFilial("SC5")+SD2->D2_NUMPED)  //Busca o pedido que originou a NF
					RecLock("SC5",.F.)
					SC5->C5_NUMNF := ""
					SC5->C5_SERNF := ""
					SC5->C5_STATUS:= "1"  //Pendente
					MsUnLock()
				EndIf
			Else
				Exit
			EndIf
			DbSelectArea("SD2")
			DbSkip()
		End
		If !Empty(SD2->D2_REMITO)  //Verifica se a NF foi gerada a partir de um remito
			cSeek := SD2->D2_REMITO+SD2->D2_SERIREM+SD2->D2_PESSOA+"4"
			SMSeek(xFilial("SD2")+cSeek)
			While !Eof() .and. (cSeek == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO) .And. ;
								SD2->D2_FILIAL == xFilial("SD2")
				If !Empty(SD2->D2_NUMPED)
					DbSelectArea("SC5")
					DbSetOrder(1)
					If SMSeek(xFilial("SC5")+SD2->D2_NUMPED)  //Busca o pedido que originou o remito
						RecLock("SC5",.F.)
						SC5->C5_NUMNF := ""
						SC5->C5_SERNF := ""
						SC5->C5_STATUS:= "4"  //Classificado, foi gerado remito para o pedido, porem,nao esta faturado
						MsUnLock()
					EndIf
				EndIf
				DbSelectArea("SD2")
				DbSkip()
			End
		EndIf
		RestArea(aAreaSD2)
	Else
		DbSelectArea("SC5")
		DbSetOrder(2)
		If SMSeek(xFilial("SC5")+SF2->F2_DOC+SF2->F2_SERIE)
			While !SC5->(Eof()) .And. xFilial("SC5")+SF2->F2_DOC+SF2->F2_SERIE == SC5->C5_FILIAL + SC5->C5_NUMNF + SC5->C5_SERNF
				aAdd(aPedVen,{SC5->C5_FILIAL,SC5->C5_NUM})
				SC5->(DbSkip())
			EndDo
		EndIf
		
	    For nI := 1 To Len(aPedVen)
			DbSetOrder(1)
			If SMSeek(aPedVen[nI][1]+aPedVen[nI][2])
				RecLock("SC5",.F.)
				SC5->C5_NUMNF	:= ""
				SC5->C5_SERNF	:= ""
				SC5->C5_STATUS	:= "1"
				MsUnlock()
			EndIf
	    Next
	EndIf

	If nOperation == MODEL_OPERATION_DELETE
		// Tratamendo do Rateio por Centro de Custo - Exclusao
		cChave := SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO+DToS(SF2->F2_EMISSAO)+"SM4M030   "+Iif(Len(Alltrim(xFilial("SF2"))) == 4,xFilial("SF2"),"")
		nChave := Len(cChave)
		dbSelectArea("SDE")
		dbSetOrder(4)
		SMSeek(xFilial("SDE")+cChave)
		While !SDE->(Eof()) .And. xFilial("SDE") == SDE->DE_Filial .And.;
		 	cChave == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_ORIGEM+Iif(Len(Alltrim(xFilial("SF2"))) == 4,DE_FILORIG,"") )
			RecLock("SDE",.F.,.T.)
			dbDelete()
			MsUnLock()
			dbSkip()
		EndDo	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga o arquivo de Livros Fiscais (SF3)                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	nOperation == MODEL_OPERATION_DELETE
		MaFisAtuSF3(2,"S",SF2->(RecNo())) // Exclusão
	Else
		MaFisAtuSF3(3,"S",SF2->(RecNo())) // Cancelamento
	EndIf
	
	//Condição inserida por Daniel Matos - Não pode atualizar o saldo de Poder 3 se a NF estava cancelada
	If SF2->F2_STATUS <> "2"
		//ADALTON	
		MaAtuSB6("SD2",4,.F.)		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga Lançamentos Contábeis                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF2")
	CTB_Del()	

	DbSelectArea("SD2")
	DbSetOrder(1)

	For nI := 1 to oModelSD2:GetQtdLine()
		oModelSD2:GoLine( nI )
		If SMSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO)+oModelSD2:GetValue("D2_ITEM"))
			If SF2->F2_STATUS =="1"
				M4M030AvalNF(2,"SD2")
			EndIf
			If SF2->F2_TIPO $ "3/6/7" //Notas de Complemento
				AADD(aPedRec, {oModelSD2:GetValue("D2_NUMPED")})
			EndIf
			
			aDadosLote :={	xFilial("SD2"),;//Filial
							oModelSD2:GetValue("D2_DOC"),;//Documento
							oModelSD2:GetValue("D2_SERIE"),;//Serie
							oModelSD2:GetValue("D2_PESSOA"),;//Pessoa
							oModelSD2:GetValue("D2_CODPROD"),;//Produto
							oModelSD2:GetValue("D2_LOCAL"),;//Local
							oModelSD2:GetValue("D2_LOTE"),;//Lote
							"S"}
			If  AllTrim(SmUseLote(aDadosLote[5])) $ "L/F" 
				SmExcLot(aDadosLote)//Tipo de movimentacao
			EndIf
		EndIf
	Next nI	

	//Implementação para controle do NSU - por Daniel Matos - 05/06/08
	//Dialog para digitar a observação
	If cPaisLoc == "BRA" .And. SuperGetMV("Mv_Estado") == "SC"
		DlgNSUMot(SF2->F2_SERIE+SF2->F2_DOC)
	EndIf
	
	//Implementação da exclusão do SC9 e
	//atualização no campo C6_QTDFAT - por Daniel Matos - 19/06/08
	If !(oModel:GetValue("SF2MASTER", "F2_TIPO") $ "3/6/7")
		aPedRec := FExcSC9(SF2->F2_SERIE,SF2->F2_DOC)
	EndIf

	//Atualiza Status Pedido de Venda - por Daniel Matos - 19/06/08
	If !(SF2->F2_TIPO $ "3/6/7") //Notas de Complemento
		FAtuStaSC5(aPedRec)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua o geração da comissão do Vendedor na Emissão. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(SF2->F2_VEND1) .And. (SF2->F2_PEMISS1 > 0)
		M130ExcCom(SF2->F2_VEND1,SF2->F2_DOC,SF2->F2_SERIE)
	EndIf
	If !Empty(SF2->F2_VEND2) .And. (SF2->F2_PEMISS2 > 0)
		M130ExcCom(SF2->F2_VEND2,SF2->F2_DOC,SF2->F2_SERIE)
	EndIf
	If !Empty(SF2->F2_VEND3) .And. (SF2->F2_PEMISS3 > 0)
		M130ExcCom(SF2->F2_VEND3,SF2->F2_DOC,SF2->F2_SERIE)
	EndIf
	// *** WILSON - INCLUIR FUNCAO PARA DESMARCAR AS NOTAS FISCAIS DA BASE DO PCC.
	M4M030DSF2(SF2->F2_DOC+SF2->F2_SERIE)

	// *** WILSON - INCLUIR FUNCAO PARA DESMARCAR AS NOTAS FISCAIS DO VALOR DO IRRF.
	M4M030DIR(SF2->F2_DOC+SF2->F2_SERIE)
	
	// Desfazer vinculo do documento quando foi gerado a partir de cupom do PDV
	If SmPDV() .And. !Empty(SF2->F2_NFECUP)
		M030DelCup(SF2->F2_NFECUP)
	EndIf
	
	// Voltar numeração se for a última nota lançada no momento da exclusão
	If GetRemoteType() == -1
		VoltaNumNF(oModelSF2, "F2")
	EndIf
	
EndIf

If nOperation <> MODEL_OPERATION_UPDATE
	lRet := FWFormCommit( oModel ) // Salva o Model
EndIf

// Salva os campos referente ao fiscal
If 	nOperation == MODEL_OPERATION_INSERT
	nRecSF2 := SF2->( Recno())

	RecLock("SF2",.F.)
	MaFisWrite(2,"SF2",Nil)
	MsUnlock()

	M4M030AtuSE1(1,aRecSE1, oModel:GetValue("SF2FINANC", "FIN_CODCAT"), aRecSE2, oModel)

	nHdlPrv:=HeadProva(cLote,"SM4M030",cUsuario(),@cArquivo)
	
	DbSelectArea("SD2")
	DbSetOrder(1)
	aPedRec := {}
	
	For nI := 1 to oModelSD2:GetQtdLine()
		
		oModelSD2:GoLine( nI )
		If SMSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO)+oModelSD2:GetValue("D2_ITEM"))
			//Garantir os valores gravados da NF de origem
			cD2NFORI 	:= SD2->D2_NFORI
			cD2SERIORI 	:= SD2->D2_SERIORI
			cD2ITEMORI 	:= SD2->D2_ITEMORI
					
			RecLock("SD2", .F.)
				MaFisWrite(2,"SD2",nI)
				
				If !EMPTY(cD2NFORI)
					SD2->D2_NFORI := cD2NFORI
				EndIf
				
				If !EMPTY(cD2SERIORI)
					SD2->D2_SERIORI := cD2SERIORI
				EndIf
				
				If !EMPTY(cD2ITEMORI)
					SD2->D2_ITEMORI := cD2ITEMORI
				EndIf		
					
			MsUnlock()

			M4M030AvalNF(1,"SD2")                                          										

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lan‡amento Contabil 						³
			//³ por Daniel A.M. Moreira em 04/12/08         		³	
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cPadrao:=SF2->F2_LanPad
			If !Empty(cPadrao)
				nTotal+=DetProva(nHdlPrv,cPadrao,"SM4M030",cLote,,,,,,,,,,,"SF2")
			EndIf

			cUseLote := AllTrim(SmUseLote(SD2->D2_CODPROD))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a gravacao dos dados do lote - Rafael Almeida ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cUseLote $ "L/F" 
			
				SMIncLote({	SD2->D2_FILIAL,;//Filial
							SD2->D2_CODPROD,;//Produto
							cUseLote,;//Tipo da rastreabilidade
							SD2->D2_EMISSAO,;//Data da movimentação
							SD2->D2_DTVALID,;//Validade
							"S",;//Tipo de movimento
							SD2->D2_QUANT,;//Quantidade
							SD2->D2_CODUM,;//Unidade de medida
							SD2->D2_DOC,;//Numero do documento
							SD2->D2_SERIE,;//Serie
							SD2->D2_PESSOA,;//Pessoa
							SD2->D2_LOTE,;//Lote
							SD2->D2_LOCAL,;//Local
							SD2->D2_DTFABRI})//Data de fabricacao
			EndIf
			//------------------------------------------------
			//Apenas gera comissão se a TES gerar duplicata
			//------------------------------------------------
			If(SD2->D2_BASEDUP>0)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera comissão sobre produto na emissão da nota.      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nValBrut  := SD2->D2_VALBRUT - SD2->D2_FRETE - SD2->D2_DESPESA - SD2->D2_OUTDESP
				nValMerc  := SD2->D2_TOTAL - SD2->D2_VALDESC
				nComisProd:= SD2->D2_COMISS + SD2->D2_RGCOMIS
				If (nComisProd > 0) .And. !Empty(SF2->F2_VEND1) .And. (SF2->F2_PEMISS1 > 0)
					M130IncCom(cFilAnt,SF2->F2_VEND1,SD2->D2_DOC,SD2->D2_SERIE,,SD2->D2_CODPROD,nValBrut,nValMerc,SF2->F2_PEMISS1,"P",nComisProd,,,,,,,SD2->D2_ITEM)
				EndIf                                                                                                                                              
	
				If (SD2->D2_COMISS > 0) .And. !Empty(SF2->F2_VEND2) .And. (SF2->F2_PEMISS2 > 0)
					M130IncCom(cFilAnt,SF2->F2_VEND2,SD2->D2_DOC,SD2->D2_SERIE,,SD2->D2_CODPROD,nValBrut,nValMerc,SF2->F2_PEMISS2,"P",SD2->D2_COMISS,,,,,,,SD2->D2_ITEM)
				EndIf
	
				If (SD2->D2_COMISS > 0) .And. !Empty(SF2->F2_VEND3) .And. (SF2->F2_PEMISS3 > 0)
					M130IncCom(cFilAnt,SF2->F2_VEND3,SD2->D2_DOC,SD2->D2_SERIE,,SD2->D2_CODPROD,nValBrut,nValMerc,SF2->F2_PEMISS3,"P",SD2->D2_COMISS,,,,,,,SD2->D2_ITEM)
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A NF pode ser gerada a partir de um ou mais remitos e ³
			//³estes podem ser gerados a partir de um ou mais pedidos³
			//³Portanto, na geracao da NF precisa atualizar o(s) pe- ³
			//³dido(s), caso haja necessidade                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "BRA"
				If !Empty(SD2->D2_REMITO)
					aAreaSD2 := GetArea()
					dbSetOrder(7)
					If SMSeek(xFilial()+"4"+SD2->D2_REMITO+SD2->D2_SERIREM)  //Busca o remito que gera a NF
						If !Empty(SD2->D2_NUMPED)  //Verifica se o remito foi gerado a partir de um pedido
							dbSelectArea("SC5")
							dbSetOrder(1)
							If SMSeek(xFilial("SC5")+SD2->D2_NUMPED)  //Busca o pedido que gerou o remito
								RecLock("SC5",.F.)
								SC5->C5_NUMNF	:= SF2->F2_DOC
								SC5->C5_SERNF	:= SF2->F2_SERIE
								SC5->C5_STATUS	:= "3"  //Faturado
								MsUnLock()
							EndIf
						EndIf
						dbSelectArea("SD2")
						RestArea(aAreaSD2)
					EndIf
				EndIf
			EndIf
			If !Empty(SD2->D2_NUMPED)
				nMoedaPv := GetMoedaPV(SD2->D2_NUMPED)
				AADD(aCpoSC9,{	SD2->D2_NUMPED,;
								SD2->D2_ITEMPV,;
								SD2->D2_CODPROD,;
								SD2->D2_QUANT,;
								Iif(nMoedaPv==1,"", nMoedaPv),;
								Iif(nMoedaPv==1,"", SmVertaxa(dDatabase));
								})
				
				If SF2->F2_TIPO $ "3/6/7" //Notas de Complemento
					AADD(aPedRec, {SD2->D2_NUMPED})
				EndIf			
			Endif			
		EndIf
	Next nI

	// O faturamento do pedido já atualiza o status
	If !IsInCallStack("M4010FatN")
		//Não faz sentido atualizar o status de pedido complementar, pois o mesmo já ficou certo com uma mudança de status mais acima
		If oModel:GetValue("SF2MASTER", "F2_TIPO") $ "3/6/7"
						
			If lRet
				FAtuStaSC5(aPedRec)
			EndIf
					
		Else
			//Atualiza Status do Pedido de Venda - Por Daniel Matos - 19/06/08
			If lRet
				aPedRec:={}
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

		Endif	
	EndIf	

	Pergunte("IMP_NF",.F.)

	If ! IsInCallStack("SmNFSMVC") // Se não estiver vindo de inclusão automatica via REST
		RodaProva(nHdlPrv,nTotal)
		cChave1 := SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO)
		CTB_Incl(cArquivo,nHdlPrv,3,cLote,Iif(VALTYPE(MV_PAR06) != 'N' .OR. MV_PAR06==1,.F.,.T.),.F.,,SF2->F2_EMISSAO,,,,,"FAT",cChave1)
	Endif	

	//Implementação para controle do NSU - por Daniel Matos - 05/06/08
	//Grava na tabela SD9 s SF1/SF2
	If cPaisLoc == "BRA" .And. SuperGetMV("MV_ESTADO") == "SC"
		FSD9Grv(SF2->F2_DOC,SF2->F2_SERIE,"SF2")
	EndIf	

	MaAtuSB6("SD2",3,.F.)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do Fiscal                                                      ³
	//³por Daniel Matos (20/08/2008)                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisReprocess()
	MaFisAtuSF3(1,"S",SF2->(RecNo()),"SF2")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua o geração da comissão do Vendedor na Emissão. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValBrut := ValBruCom(oModelSD2)
	nValMerc := ValMercCom(oModelSD2)
	//------------------------------------------------
	//Apenas gera comissão se a TES gerar duplicata
	//------------------------------------------------
	If(SF2->F2_BASEDUP>0)
		If !Empty(SF2->F2_VEND1) .And. (SF2->F2_PEMISS1 > 0)
			If SF2->F2_COMIS1 > 0
				M130IncCom(cFilAnt,SF2->F2_VEND1,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,nValMerc,SF2->F2_PEMISS1,"V",SF2->F2_COMIS1,)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera comissão sobre o cliente na emissão da nota.    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF2->F2_COMCLI > 0
				M130IncCom(cFilAnt,SF2->F2_VEND1,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,nValMerc,SF2->F2_PEMISS1,"C",SF2->F2_COMCLI,)
			EndIf
		EndIf
	
		If !Empty(SF2->F2_VEND2) .And. (SF2->F2_PEMISS2 > 0)
			If SF2->F2_COMIS2 > 0
				M130IncCom(cFilAnt,SF2->F2_VEND2,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,        ,nValBrut,nValMerc,SF2->F2_PEMISS2,"V",F2_COMIS2,)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera comissão sobre o cliente na emissão da nota.    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF2->F2_COMCLI > 0
				M130IncCom(cFilAnt,SF2->F2_VEND2,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,nValMerc,SF2->F2_PEMISS2,"C",SF2->F2_COMCLI,)
			EndIf
		EndIf
	
		If !Empty(SF2->F2_VEND3) .And. (SF2->F2_PEMISS3 > 0)
			If SF2->F2_COMIS3 > 0
				M130IncCom(cFilAnt,SF2->F2_VEND3,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,nValMerc,SF2->F2_PEMISS3,"V",SF2->F2_COMIS3,)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera comissão sobre o cliente na emissão da nota.    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF2->F2_COMCLI > 0
				M130IncCom(cFilAnt,SF2->F2_VEND3,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,nValMerc,SF2->F2_PEMISS3,"C",SF2->F2_COMCLI,)
			EndIf
		EndIf  
	EndIf             
	// *** WILSON -- FUNCAO PARA ATUALIZAR FLAG NAS NOTAS QUE FAZEM PARTE DA BASE DO PCC	
	M4M030ASF2(SF2->(F2_DOC+F2_SERIE))
	// *** WILSON -- FUNCAO PARA ATUALIZAR FLAG NAS NOTAS QUE FAZEM PARTE DO VALOR IRRF
	M4M030AIR(SF2->(F2_DOC+F2_SERIE))
EndIf

MaFisEnd()

// Grava o Rateio por Centro de Custo
M4M030GrRa(oModel:GetValue("SF2FINANC", "FIN_CODCAT")) 

End Transaction

NFEUnlock()

If lRet .And. nOperation == MODEL_OPERATION_INSERT .And. !IsInCallStack("M4M010F")
	NfeUtilEnv({{SF2->(Recno()),SF2->F2_SERIE,SF2->F2_DOC}},,,.T.,"SM4M030")
EndIf

MaFisCanSum(lCanSum)

RestArea( aAreaSD2 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValBruCom
Retorna o Valor Bruto que será utilizado para a geração de Comissão
@obs Considera Apenas itens que geram duplicata
@author Felipe Leno
@since 16/07/2012
/*/
//-------------------------------------------------------------------
Static Function ValBruCom(oModelSD2)
Local nVal			:= 0
Local nI			:= 0
Local nLine         := oModelSD2:GetLine()

//Se todos os itens geram duplicata
If(SF2->F2_VALBRUT==SF2->F2_BASEDUP)
	nVal:=SF2->F2_VALBRUT - SF2->F2_FRETE - SF2->F2_DESPESA - SF2->F2_OUTDESP
Else
	//----------------------------------------------------------------------
	//Verifica quais itens geram duplicata, somando ao valor Bruto
	//----------------------------------------------------------------------
	For nI := 1 to oModelSD2:GetQtdLine()
		oModelSD2:GoLine( nI )
		//Gera duplicata?
		If(oModelSD2:GetValue("D2_BASEDUP")>0)
			nVal+=oModelSD2:GetValue("D2_VALBRUT")-oModelSD2:GetValue("D2_FRETE")-oModelSD2:GetValue("D2_DESPESA")-oModelSD2:GetValue("D2_OUTDESP")
		EndIf
	Next
EndIf

oModelSD2:GoLine( nLine )

Return nVal    

//-------------------------------------------------------------------
/*/{Protheus.doc} ValMercCom
Retorna o Valor da Mercadoria que será utilizado para a geração de Comissão
@obs Considera Apenas itens que geram duplicata
@author Felipe Leno
@since 16/07/2012
/*/
//-------------------------------------------------------------------
Static Function ValMercCom(oModelSD2)
Local nVal			:= 0
Local nI			:= 0
Local nLine         := oModelSD2:GetLine()

//Se todos os itens geram duplicata
If(SF2->F2_VALBRUT==SF2->F2_BASEDUP)
	nVal:=SF2->F2_VALMERC - SF2->F2_VALDESC
Else
	//----------------------------------------------------------------------
	//Verifica quais itens geram duplicata, somando ao valor da mercadoria
	//----------------------------------------------------------------------
	For nI := 1 to oModelSD2:GetQtdLine()
		oModelSD2:GoLine( nI )
		//Gera duplicata?
		If(oModelSD2:GetValue("D2_BASEDUP")>0)
			nVal+=oModelSD2:GetValue("D2_TOTAL")-oModelSD2:GetValue("D2_VALDESC")
		EndIf
	Next
EndIf

oModelSD2:GoLine(nLine)
Return nVal


//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030Act
Função para ativar o model
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M030Act(oModel, oDlg) 
Local cTipo      := ""
Local cCpoTipo   := ""
Local cCpoPessoa := ""
Local cCpoUFDest := "" //Serve para forçar UF utilizada no pedido, para tratamento de Ambulante
Local nOperation := oModel:GetOperation()
Local aRelImp	 := MaFisRelImp("MT100",{"SF2","SD2"})
Local nX         := 0
Local nY         := 0
Local oCab       := oModel:GetModel("SF2MASTER")

 //Zera variável de rateio
aColsSDE := {}

If IsInCallStack("SM4M010")
	cCpoTipo   := SC5->C5_TIPO
	cCpoPessoa := SC5->C5_PESSOA
	cCpoUFDest := SC5->C5_UFDEST
Else
	cCpoTipo   := SF2->F2_TIPO
	cCpoPessoa := SF2->F2_PESSOA
	cCpoUFDest := SF2->F2_EST
EndIf

If MaFisFound("NF")
	MaFisEnd()
EndIf

If IsInCallStack("M030NFCupo")
	oCab:LoadValue("F2_PESSOA", SF2->F2_PESSOA)
	oCab:LoadValue("F2_DESCPES", Posicione("SA1",1,SF2->F2_PESSOA,"A1_NOME"))
	oCab:LoadValue("F2_ESPECIE", "SPED")
	oCab:LoadValue("F2_HREMIS", SmTime())
	oCab:LoadValue("F2_CUPOM", "")
	oCab:LoadValue("F2_REFCUP", SF2->F2_CUPOM)
	oCab:LoadValue("F2_REFEMIS", SF2->F2_EMISSAO)
	oCab:LoadValue("F2_NFECUP", SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO))
EndIf

If nOperation <> MODEL_OPERATION_INSERT .Or. !Empty(oCab:GetValue("F2_PESSOA")) .Or. IsInCallStack("M4M010F")

	oModelSD2 := oModel:GetModel( "SD2DETAIL" ) 
	
	Do Case
		Case cCpoTipo == "1"
			cTipo := "N"
		Case cCpoTipo == "2"
			cTipo := "D"
		Case cCpoTipo == "3"
			cTipo := "C"
		Case cCpoTipo == "4"
			cTipo := "B"			
		Case cCpoTipo == "6"
			cTipo := "I"
		Case cCpoTipo == "7"
			cTipo := "P"
	EndCase
	
	If !MaFisFound("NF")
		MaFisIni(cCpoPessoa,If(cCpoTipo$"2|4","F","C"),cTipo,Nil,aRelImp,,.T.)
		If !Empty(cCpoUFDest)		
			MafisAlt("NF_UFDEST", cCpoUFDest)
		EndIf
	EndIf
	
	If nOperation <> MODEL_OPERATION_INSERT .Or. IsInCallStack("M030NFCupo")
		DbSelectArea("SD2")
		DbSetOrder(1)
		If SMSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE))
			While !SD2->( Eof() ) .and. xFilial("SD2")+SF2->(F2_DOC+F2_SERIE) == SD2->( D2_FILIAL+D2_DOC+D2_SERIE)
				nx++
				MaFisIniLoad(nx)
				For ny := 1 To Len(aRelImp)
					If aRelImp[ny][1]=="SD2"
						MaFisLoad(aRelImp[ny][3],SD2->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
					EndIf
				Next ny
				If IsInCallStack("M030NFCupo")
					oModelSD2:GoLine(nx)
					oModelSD2:SetValue("D2_TES", MV_PAR11)
					oModelSD2:SetValue("D2_CFOP", Left(SD2->D2_CFOP,1) + "929") //CFOP deve ser 6929 ou 5929 para emissao de NFe a partir de cupom
				EndIf
				MaFisEndLoad(nx,2)
				SD2->( DbSkip() )
			EndDo
		EndIf
	EndIf
EndIf

If 	nOperation == MODEL_OPERATION_INSERT
	oCab:LoadValue("F2_EMISSAO", dDataBase())
	oCab:LoadValue("F2_DTDIGIT", dDataBase())
	oCab:LoadValue("F2_HORA", Left(Time(), 5))
EndIf

If IsInCallStack("M030NFCupo")
	oModelSD2:SetNoInsertLine(.T.)
	oModelSD2:SetNoDeleteLine(.T.)
	Eval(bRefresh)
EndIf

If nOperation == MODEL_OPERATION_VIEW
	LoadRateio(oModel)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030Ini
Função que iniciliza funções fiscais do documento de saída e do pedido de venda
@author Wilson Jorge Tedokon
@since 11/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M030Ini() 
Local cTipo      := ""
Local cCpoTipo   := ""
Local cCpoPessoa := ""
Local cMdlMaster := ""
Local oModel     := FwModelActive()
Local cModel     := oModel:GetId()
Local nOperation := oModel:GetOperation()
Local aRelImp	 := {}

If cModel == "SM4M010"
	cCpoTipo   := "C5_TIPO"
	cCpoPessoa := "C5_PESSOA"
	cMdlMaster := "SC5MASTER"
	aRelImp    := MaFisRelImp("MT100",{"SC5","SC6"})
ElseIf cModel == "SM4M030"
	cCpoTipo   := "F2_TIPO"
	cCpoPessoa := "F2_PESSOA"
	cMdlMaster := "SF2MASTER"
	aRelImp    := MaFisRelImp("MT100",{"SF2","SD2"})
EndIf

If 	nOperation == MODEL_OPERATION_INSERT .And. ;
	!Empty(oModel:GetValue(cMdlMaster,cCpoTipo)) .And. ;
	!Empty(oModel:GetValue(cMdlMaster,cCpoPessoa)) .And. ;
	!MaFisFound("NF")

	Do Case
		Case oModel:GetValue(cMdlMaster,cCpoTipo) == "1"
			cTipo := "N"
		Case oModel:GetValue(cMdlMaster,cCpoTipo) == "2"
			cTipo := "D"                   
		Case oModel:GetValue(cMdlMaster,cCpoTipo) == "3"
			cTipo := "C"
		Case oModel:GetValue(cMdlMaster,cCpoTipo) == "4"
			cTipo := "B"			
		Case oModel:GetValue(cMdlMaster,cCpoTipo) == "6"
			cTipo := "I"
		Case oModel:GetValue(cMdlMaster,cCpoTipo) == "7"
			cTipo := "P"
	EndCase
	
	If !MaFisFound("NF")
		MaFisIni(oModel:GetValue(cMdlMaster,cCpoPessoa),If(oModel:GetValue(cMdlMaster,cCpoTipo)$"2|4","F","C"),cTipo,Nil,aRelImp,,.T.)
	EndIf
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF
ViewDEF do documento de saída
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baSE1do no ModelDef do fonte informado
Local oModel     := ModelDef( "SM4M030" )
// Cria a estrutura a ser usada na View
Local oStruSF2   := FWFormStruct( 2, "SF2" )  
Local oStruSD2   := FWFormStruct( 2, "SD2" )
Local oStruSEA   := FWFormStruct( 2, "SEA" )
Local oStruTot   := DefStrVieT()
Local oStruDes   := DefStrVieD()
Local oStruFin   := DefStrVieF()
Local oView  
Local oCalc1
Local cCampos    := {}


// Incluindo campos na estrutura dos vencimentos
DefViewSEA(@oStruSEA)

// Campos do folder Totais
oStruTot:AddGroup( 'Grupo01', '.', 'Mercadoria', 1 )
oStruTot:AddGroup( 'Grupo02', '.', 'Pedido', 1 )

oStruTot:SetProperty( '*'         , MVC_VIEW_GROUP_NUMBER, 'Grupo02' ) 
oStruTot:SetProperty( 'TOT_VALMER', MVC_VIEW_GROUP_NUMBER, 'Grupo01' )
oStruTot:SetProperty( 'TOT_FRETE' , MVC_VIEW_GROUP_NUMBER, 'Grupo01' )
oStruTot:SetProperty( 'TOT_SEGURO', MVC_VIEW_GROUP_NUMBER, 'Grupo01' )

// Campos do folder desconto/frete/despesa
oStruDes:AddGroup( 'Grupo01', '.', 'Frete/Despesa', 1 )
oStruDes:AddGroup( 'Grupo02', '.', 'Desconto', 1 )

oStruDes:SetProperty( '*'         , MVC_VIEW_GROUP_NUMBER, 'Grupo02' ) 
oStruDes:SetProperty( 'DES_VALDES', MVC_VIEW_GROUP_NUMBER, 'Grupo01' )

oStruSD2:SetProperty( "D2_RGCOMIS",	MVC_VIEW_CANCHANGE   , .F. )
oStruSD2:SetProperty( "D2_LOTE"   ,	MVC_VIEW_CANCHANGE   , .F. )
oStruSD2:SetProperty( "D2_DTFABRI", MVC_VIEW_CANCHANGE   , .F. )
oStruSD2:SetProperty( "D2_DTVALID", MVC_VIEW_CANCHANGE   , .F. )

// Esse campos somente serão editaveis via REST - Definido no Model
oStruSD2:SetProperty( "D2_NUMPED" , MVC_VIEW_CANCHANGE   , .F. )
oStruSD2:SetProperty( "D2_ITEMPV" , MVC_VIEW_CANCHANGE   , .F. )

If SuperGetMV("MV_TABITEM")
	SmSetGrdOrd(oStruSD2, "D2_PRCUNI", { "D2_TABELA" }, .T.)
EndIf

//Comissão vendedor
oStruSF2:SetProperty( "F2_COMIS1" , MVC_VIEW_CANCHANGE   , SuperGetMV("MV_ALTCOMV",.F.,"N") == "S" )
oStruSF2:SetProperty( "F2_COMIS2" , MVC_VIEW_CANCHANGE   , SuperGetMV("MV_ALTCOMV",.F.,"N") == "S" )
oStruSF2:SetProperty( "F2_COMIS3" , MVC_VIEW_CANCHANGE   , SuperGetMV("MV_ALTCOMV",.F.,"N") == "S" )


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

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SF2", oStruSF2, "SF2MASTER" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SF2_TOT", oStruTot, "SF2TOTAIS" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SF2_DES", oStruDes, "SF2DESCON" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SF2_FIN", oStruFin, "SF2FINANC" )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_SD2", oStruSD2, "SD2DETAIL" )
oView:AddIncrementField("VIEW_SD2","D2_ITEM")

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_SEA", oStruSEA, "SEADETAIL" )

// Objeto do folder IMPOSTO
oView:AddOtherObject("IMPOSTOS", 	{|oOwner| Impostos(oOwner)	})

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( "SUPERIOR", 	30 ) // Box dos Cabeçalho do documento de saída
oView:CreateHorizontalBox( "MEIO", 		37 ) // Box dos Itens do documento de saída
oView:CreateHorizontalBox( "BAIXO", 	33 ) // Box dos folders do rodapé

// Folders do rodapé da tela do documento de saída
oView:CreateFolder("MYFOLDER","BAIXO")
oView:addSheet("MYFOLDER", STR0011, STR0011) // Folder Totais
oView:addSheet("MYFOLDER", STR0012, STR0012) // Folder Desconto/Frete/Despesas
oView:addSheet("MYFOLDER", STR0013, STR0013) // Folder Impostos
oView:addSheet("MYFOLDER", STR0014, STR0014) // Folder Titulos a Receber

// Criação dos box horizontais
oView:CreateHorizontalBox( "TOTAIS_PEDIDO"  , 100 , , , "MYFOLDER" , STR0011 ) // Box do folder totais do pedido
oView:CreateHorizontalBox( "DESCONTO"   	, 100 , , , "MYFOLDER" , STR0012 ) // Box do folder Desconto/Frete/Despesa
oView:CreateHorizontalBox( "IMPOSTOS"   	, 100 , , , "MYFOLDER" , STR0013 ) // Box do folder Impostos

// Criação dos box verticais
oView:CreateVerticalBox( "TITULOS_COND"  , 35 , , , "MYFOLDER" , STR0014 )  // Box para Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:CreateVerticalBox( "TITULOS_VENC"  , 65 , , , "MYFOLDER" , STR0014 )  // Grid de vencimentos

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( "VIEW_SF2"	    , "SUPERIOR" )  // Cabeçalho do documento de saída
oView:SetOwnerView( "VIEW_SD2"	    , "MEIO" )      // Itens do documento de saída
// Folders do rodapé da tela
oView:SetOwnerView(	"VIEW_SF2_TOT"	, "TOTAIS_PEDIDO" ) // Folder Totais
oView:SetOwnerView(	"VIEW_SF2_DES"	, "DESCONTO" )      // Folder Desconto/Frete/Despesa
oView:SetOwnerView(	"IMPOSTOS"	    , "IMPOSTOS" )      // Folder Impostos
// Folder Titulos a receber
oView:SetOwnerView(	"VIEW_SF2_FIN"	, "TITULOS_COND" )  // Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:SetOwnerView(	"VIEW_SEA"      , "TITULOS_VENC" )  // Grid de vencimentos

If !(FunName() == "SM4M010")
	oView:AddUserButton(STR0119, "CARGA",		{ |oView| If(M4M030RaOk(oView), M4M030Rate(oView), ) },,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_VIEW} )//"Incluir rateio por item" ## "Rateio" 
	If cPaisLoc == "BRA"
		oView:AddUserButton(STR0095, "RECALC",	{ |oView| M4M030Orig(oView)},,, {MODEL_OPERATION_INSERT} )//"Selecionar Documento Origem...( Devolucao/Complemento de Preco )" ## "Doc. Ori."
	Else
		oView:AddUserButton(STR0077, "SOLICITA",	{ |oView|M4M030SelRem(oGetDados)},,, {MODEL_OPERATION_INSERT} )//"Selecionar Documento Origem...( Devolucao/Complemento de Preco )" ## "Doc. Ori."
	EndIf
	oView:AddUserButton(STR0147, "RECALC_MDI",	{ |oView| M4030Grade(oView) },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Inclui produto com grade
	oView:AddUserButton(STR0170, "RECALC_MDI",	{ |oView| M4M030Lot(oView) },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Lote
EndIf
														
oView:AddUserButton(STR0129, "POSCLI",		{ |oView| If(!Empty(oView:GetValue("SF2MASTER", "F2_PESSOA")), ConPessoa(,"S","SF2"),) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE, MODEL_OPERATION_VIEW} )//"Consulta dados do Cliente" ## "Pessoa"

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030Ca
Função para cancelar o documento de saida
@author Wilson Jorge Tedokon
@since 15/12/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M030Ca(cAlias,nReg,nOpc,oDados)
Local nRet       := 0
Local oModel     := FwLoadModel("SM4M030")
Local lRet := .F.
Local lRestCall := !Empty(oDados)
Local aHelp

// Se estiver chamando via REST, não executa a VlSpedExc quando o Flag de Impressão for diferente de T (Transmitida)
// Para que a NF possa ser cancelada por essa rotina e não pela rotina NFe do menu
If !isCancSaida(.T.) .And. VlSpedExc(,lRestCall)
//((SF2->F2_FIMP<>"T" .And. lRestCall) .Or. VlSpedExc()
	If (SF2->F2_FIMP == "X" .And. Empty(SF2->F2_CHVNFE)) .OR. ;
		SF2->F2_FIMP == "D" .OR. ;
		((!(SF2->F2_FIMP $ "S")  .And. Empty(SF2->F2_CHVNFE)) .Or. !(AllTrim(SF2->F2_ESPECIE) == "SPED")) 
		Private lCancel     := .T.
		oModel:SetOperation( 5 )
		
		// Antes de atribuirmos os valores dos campos temos que ativar o modelo
		If oModel:Activate()
			// Se estiver executando via Interface o oDados estará sem conteudo, então exibe a tela.
			If lRestCall
				If oModel:VldData()
					oModel:CommitData()
				Else
					nRet := -1
				EndIf
			Else
				nRet := FWExecView(STR0110,"SM4M030C", MODEL_OPERATION_UPDATE, , , , , , , , , oModel)
			Endif	
			
			If nRet == 0
				lRet := CancSF2()
			EndIf
	
			If lRestCall .And. lRet
				SmRESTResponse('{' ;
							+		'"monitor":false,' ;
								+		'"message": "NF Cancelada com sucesso!"' ;
								+	'}')
			EndIf
		ElseIf !lRestCall
			aHelp := oModel:GetErrorMessage()
			If Empty(aHelp[6])
				Help(2, "CANCEL", "Erro desconhecido", "")
			Else
				Help(2, aHelp[5], SmAllTrim(aHelp[6]), SmAllTrim(aHelp[7]))
			EndIf
		EndIf
	Else
		lRet := SpedCanc("SF2", oDados)
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4010Conpd
Função para alterar a consulta padrão (LOOKUP)
@author Wilson Jorge Tedokon
@since 15/12/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4030Conpd(cField)           
Local oModel     := FWModelActive()
Local cRet       := "SAL" // Consulta padrão de CLIENTES

If oModel:GetValue("SF2MASTER", "F2_TIPO") == "2" // Devolução
	cRet       := "SAO" // Consulta padrão de Fornecedores
ElseIf oModel:GetValue("SF2MASTER", "F2_TIPO") $ "4|6|7"
	cRet       := "FEC" // Consulta padrão de Clientes e Fornecedores (Notas de beneficiamento para serviço e manutenção em clientes)
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030Lot
Executa o processo de alteração do lote do item do pedido de venda
@author David Moraes
@since 15/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M030Lot(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()       

If oModel:GetValue("SF2MASTER","F2_TIPO") <> "2"
	SmBrwLote(oModel:GetValue("SD2DETAIL","D2_CODPROD"), /* Local */,"","SD2")
EndIf

RestArea( aArea )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A030Refresh³ Autor ³ Edson Maricate       ³ Data ³ 01.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o Refresh do Folder.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A030Refresh(cTab)
Local aArea	     := GetArea()
Local oModel     := FWModelActive()
Local nOperation := oModel:GetOperation()

If 	nOperation != MODEL_OPERATION_DELETE .And.;
	nOperation != MODEL_OPERATION_VIEW
	//
	Default cTab := IIF(oModel:GetId() == "SM4M010", "SC5", "SF2")

	// Campos do folder Totais
	oModel:LoadValue(cTab + "TOTAIS", "TOT_VALMER", MaFisRet(,"NF_VALMERC"))
	oModel:LoadValue(cTab + "TOTAIS", "TOT_FRETE",  MaFisRet(,"NF_FRETE"))
	oModel:LoadValue(cTab + "TOTAIS", "TOT_VALDES", MaFisRet(,"NF_DESCONTO"))
	oModel:LoadValue(cTab + "TOTAIS", "TOT_DESPES", MaFisRet(,"NF_DESPESA"))
	oModel:LoadValue(cTab + "TOTAIS", "TOT_IMPOST", MaFisRet(,"NF_TOTTAX"))
	oModel:LoadValue(cTab + "TOTAIS", "TOT_OUTDES", MaFisRet(,"NF_OUTDESP"))
	oModel:LoadValue(cTab + "TOTAIS", "TOT_SEGURO", MaFisRet(,"NF_SEGURO"))
	oModel:LoadValue(cTab + "TOTAIS", "TOT_PEDIDO", MaFisRet(,"NF_TOTAL"))
	
	// Campos do folder desconto/frete/despesa
	oModel:LoadValue(cTab + "DESCON", "DES_VALDES", MaFisRet(,"NF_DESCONTO"))
	oModel:LoadValue(cTab + "DESCON", "DES_FRETE",  MaFisRet(,"NF_FRETE"))
	oModel:LoadValue(cTab + "DESCON", "DES_DESPES", MaFisRet(,"NF_DESPESA"))
	oModel:LoadValue(cTab + "DESCON", "DES_OUTDES", MaFisRet(,"NF_OUTDESP"))
	oModel:LoadValue(cTab + "DESCON", "DES_SEGURO", MaFisRet(,"NF_SEGURO"))
	
	// Atualiza os títulos
	If GetRemoteType() == -1
		A030DuplMV(cTab, , .T.)
	Else
		A030DuplMV(cTab)
	EndIf

EndIf

RestArea(aArea)

RestArea(aArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A030VFold ³ Autor ³ Edson Maricate        ³ Data ³20.02.2002³±±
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
Function A030VFold(cReferencia,xValor,lRefre)
Local nI

If Empty(aFoldCache)
	aFoldCache := {{},{}}
	SmRestBuff("M4M030_AFOLDERCACHE", aFoldCache)
EndIf

If Empty(cReferencia)
	If !Empty(aFoldCache[1])
		_fold(aFoldCache[1], aFoldCache[2], lRefre)
		aSize(aFoldCache[1], 0)
		aSize(aFoldCache[2], 0)
	Endif
ElseIf !SmVFoldLazy()
	_fold(cReferencia, xValor, lRefre)
Else
	If ValType(cReferencia) == "C"
		aAdd(aFoldCache[1], cReferencia)
		aAdd(aFoldCache[2], xValor)
	Else
		If Empty(aFoldCache)
			aFoldCache := {{},{}}
		EndIf
	
		For nI := 1 To Len(cReferencia)
			aAdd(aFoldCache[1], cReferencia[nI])
			aAdd(aFoldCache[2], xValor[nI])
		Next
	EndIf
EndIf

Return .T.

Static Function _fold(cReferencia, xValor, lRefre)
Local aArea	     := GetArea()
Local oModel 	 := FWModelActive()
Local cTabIte    := IIF(oModel:GetId() == "SM4M030", "SD2", "SC6")
Local oModelSD2  := oModel:GetModel(ctabIte + "DETAIL")
Local lAtuTab    := .F.
Local lAtuOutro  := .F.
Local oView
Local lProc      := .F.
Local nI

If lRefre==Nil
	lRefre := .T.
EndIf

If !oModelSD2:IsEmpty()
	lProc      := MaFisFound("NF")
	If lProc
		If ValType(cReferencia) == "C"
			lAtuTab   := (cReferencia == "TABELA")
			lAtuOutro := (cReferencia != "TABELA")
			If lAtuOutro
				lProc := !(MaFisRet(,cReferencia)==xValor)
				If lProc
					MaFisAlt(cReferencia,xValor)
				EndIf
			EndIf
		Else
			lProc := .F.
			For nI := 1 To Len(cReferencia)
				lAtuTab   := lAtuTab .Or. (cReferencia[nI] == "TABELA")
				lAtuOutro := lAtuOutro .Or. (cReferencia[nI] != "TABELA")
				If cReferencia[nI] != "TABELA"
					If !(MaFisRet(,cReferencia[nI])==xValor[nI])
						lProc := .T.
						MaFisAlt(cReferencia[nI], xValor[nI])
					EndIf
				EndIf
			Next
		EndIf
	
		If lProc
			A030Refresh()
			If cTabIte == "SD2"
				MaFisToCols(oModelSD2:aHeader, oModelSD2:aCols,,"MT100")

				If lAtuTab
					VldItsSC6("TABELA")
				EndIf
				If cTabIte == "SD2" .And. lAtuOutro
					VldItsSD2()
				EndIf

				If lRefre
					oView := FWViewActive()
					If ValType(oView) == "O" .and. oView:IsActive()
						oView:Refresh()
					Endif
				EndIf
			Else
				If ValType(cReferencia) == "C"
					A010VFold0(cReferencia, xValor, lRefre, oModel, oModelSD2)
				Else
					For nI := 1 To Len(cReferencia)
						A010VFold0(cReferencia[nI], xValor[nI], lRefre, oModel, oModelSD2)
					Next
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A030Financ³ Rev   ³ Edson Maricate        ³ Data ³06.02.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Condicao de Pagamento                                 ³±±
±±³          ³ExpO2: Objeto da Janela principal                            ³±±
±±³          ³ExpL3: Indica se o folder eh "somente visualizacao"          ³±±
±±³          ³ExpA4: Array com registros do SE2 quando for visualizacao    ³±±
±±³          ³ExpN5: Indica a posicao X de referencia p/ criacao da Janela ³±±
±±³          ³ExpL6: Indica que a rotina de inclusao automatica deve exibir³±±
±±³          ³       a Tela ao termino do preenchimento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Function A030Financ(cCondicao,oDlg,lVisual,aRecSE1,nPosX,lWhenGet,cCodCat,lVisualCat,aRegSEA)
Local aTemp	    := {{"","","",CTOD("  /  /  "),0,""}}
Local cMoeda    := ""
Local cDescri   := ""
Local nx        := 0
Local nBaseDup  := 0
Local dDatCont	 := dDataBase()
Local lDoVisual := !lVisual
Local oList
Local oMoeda
Local oNatu
Local oDescri
Local oCond
Local cCombo1
Local aAuxCombo1:= {"1","2","3","4","5"}
Local aCombo1	:= { STR0026 ; //"1=Corrente"
,"2=" + SuperGetMV("MV_MOEDA2") ;
,"3=" + SuperGetMV("MV_MOEDA3") ;
,"4=" + SuperGetMV("MV_MOEDA4") ;
,"5=" + SuperGetMV("MV_MOEDA5") }

DEFAULT lVisualCat := lDoVisual
DEFAULT aRegSEA := {}

If Len(cCodCat)==0
	cCodCat:=Criavar("SE1","E1_CODCAT")//POR DANIEL
EndIf

bDoRefresh	:= {||  A030Dupl(MaFisRet(,"NF_BASEDUP"),Val(cMoedaCor),M->F2_EMISSAO,cCondicao,@aTemp,oList,@oNatu,@oDescri,@oCond,@oMoeda,@cCodCat,aRegSEA)}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com as duplicatas qdo. for visual      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisual
	dbSelectArea("SE6")
	dbSetOrder(1)
	If SMSeek(xFilial("SE6")+cCondicao)
		cDescri := SE6->E6_DESCRI
	EndIf
	dbSelectArea("SE1")
	If !Empty(aRecSE1)
		dbGoto(aRecSE1[1])
		aTemp 		:= {}
		cCodCat		:= SE1->E1_CODCAT
		cMoedaCor	:= SE1->E1_MOEDA
		For nX	:= 1 To Len(aRecSE1)
			dbGoto(aRecSE1[nX])
			If SE1->E1_TIPO == '2'
				aAdd(aTemp,{E1_NUM,E1_SERIE,E1_PARCELA,E1_VENCTO,E1_VALOR,E1_DESCRI})
			EndIf
		Next nX
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para alterar valor da Duplicata     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaFisFound("NF")
		//cCodCat := "" POR DANIEL
		lDoVisual := IIF(lDoVisual,lDoVisual,IIF(MaFisRet(,"NF_BASEDUP")>0.And. M->F2_TIPO <> "2",.T.,.F.))
		dbSelectArea("SE6")
		dbSetOrder(1)
		If SMSeek(xFilial("SE6")+cCondicao)
			cDescri := SE6->E6_DESCRI
		Else
			cDescri := CriaVar("SE6","E6_DESCRI")
		EndIf
		dbSelectArea("SE1")
		If !Empty(aRecSE1)
			dbGoto(aRecSE1[1])
			aTemp 		:= {}
			cCodCat		:= SE1->E1_CODCAT
			cMoedaCor	:= SE1->E1_MOEDA
			For nX	:= 1 To Len(aRecSE1)
				dbGoto(aRecSE1[nX])
				If SE1->E1_TIPO == '2'
					aAdd(aTemp,{E1_NUM,E1_SERIE,E1_PARCELA,E1_VENCTO,E1_VALOR,E1_DESCRI})
				EndIf
			Next nX
		EndIf
	EndIf
EndIf

@ 05,04  SAY STR0028 Of oDlg PIXEL SIZE 39 ,9  //"Condicao"
@ 04,31  MSGET oCond VAR cCondicao  PICTURE "@!" F3 "SE6";
When A030Cond(@cCondicao,oDescri,@cDescri) .And. lDoVisual .And.MaFisFound("NF") ;
Valid Vazio().Or.(A030Cond(cCondicao,@oDescri,@cDescri) .And. Eval(bDoRefresh));
OF oDlg PIXEL SIZE 22 ,9 HASBUTTON
@ 19,04  SAY STR0029 Of oDlg PIXEL SIZE 19 ,9   //"Descr."
@ 18,31  MSGET oDescri VAR cDescri  PICTURE "@!" When .F. OF oDlg PIXEL SIZE 54 ,9

@ 33,04  SAY STR0030 Of oDlg PIXEL SIZE 41 ,9  //"Categoria"
@ 33,31  MSGET oNatu VAR cCodCat  PICTURE "@!" F3 "EDS";//"SED" ;
When lVisualCat .And. MaFisFound("NF") ;
VALID Vazio(cCodCat).Or. (SMVldCat(cCodCat,"1")) OF oDlg PIXEL SIZE 54,9 HASBUTTON 

If cPaisLoc == "BRA"
	cCombo1 := cMoedaCor
	@ 48,04  SAY STR0031 Of oDlg PIXEL SIZE 30,09 //"Moeda"
	@ 47,31  MSCOMBOBOX oMoeda VAR cCombo1 ITEMS aCombo1 SIZE 50 ,90 ;
	When lDoVisual .And. MaFisFound("NF") ;
	VALID A030Combo(@cMoedaCor,aCombo1,cCombo1,aAuxCombo1).And.Eval(bDoRefresh) ;
	OF oDlg PIXEL
EndIf

oList := TWBrowse():New( 4,95,nPosX,54,,{STR0032,STR0033,STR0034,STR0035,STR0036,STR0073},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )  //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"
oList:SetArray(aTemp)
oList:bLDblClick := {||A030EditDupl(oList,aTemp,lVisual)}
oList:bLine := {|| A030Line(oList,aTemp) }
oList:lAutoEdit	:= !lVisual

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl := aClone(aTemp)

Return oList
*/
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A030Dupl  ³ Rev   ³ Edson Maricate        ³ Data ³07.08.2001 ³±±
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
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/*
Static Function A030Dupl(nBaseDup,nMoeda,dConvert,cCondicao,aRet,oList,oNatu,oDescri,oCond,oMoeda,cCodCat,aRegSEA)

Local aVenc		:= {}
Local a103Cnd2  := {}
Local nX		:= 0
Local nValor	:= 0
Local nValIpi	:= 0
Local nValSol	:= 0
Local nTotDup 	:= 0
Local cParcela	:= ""
Local cDescri   := Criavar("SE1","E1_DESCRI")
Local dVencto   := CTOD('  /  /    ')
Local nValDup   := 0

Local nValorMerc:= 0
Local nValMerc	:= 0
Local nToValMer	:= 0

Local aPValMerc	:= {}

DEFAULT cCodCat := ''

If Len(cCodCat)==0
	cCodCat:=Criavar("SE1","E1_CODCAT")//POR DANIEL
EndIf

If !Empty(cCondicao) .And. nBaseDup> 0 .And. M->F2_TIPO <> "2"
	nValor	:= 	xMoeda(nBaseDup,1,nMoeda,dConvert)
	nValIpi := 	xMoeda(MaFisRet(,"NF_VALIPI"),1,nMoeda,dConvert)
	nValSol	:= 	xMoeda(MaFisRet(,"NF_VALSOL"),1,nMoeda,dConvert)
	aVenc	:= 	Condicao(nValor,cCondicao,nValIpi,M->F2_EMISSAO,nValSol)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Utiliza a função de parcelamento pela condição de pagamento para obter o Valor das Mercardorias  ³
	//³ rateado de acordo com a condição de pagamento. Este array é utilizado apenas para isso.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	nValorMerc:= MaFisRet(,"NF_VALMERC")
   	aPValMerc:=	Condicao(nValorMerc,cCondicao,nValIpi,M->F2_EMISSAO,nValSol)
   			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se condicao de pagamento e' valida          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVenc)==0
		aVenc:={{Ctod("  /  /  "),0}}
	EndIf
	cParcela:= IIF(Len(aVenc)>1,"01","  ")
	aRet := {}
	For nX := 1 To Len(aVenc)

		dVencto := aVenc[nX][1]
					
		If Len(aRegSEA) > 0 .And. !Empty(aRegSEA[nX][1])
			If aVenc[nX][1] <> aRegSEA[nX][1]
				dVencto := aRegSEA[nX][1]
			EndIf
			If AllTrim(cDescri) <> AllTrim(aRegSEA[nX][3])
				cDescri := aRegSEA[nX][3]
			EndIf
		EndIf
	
		If nX == Len(aVenc)
			nValDup := NoRound(nValor-nTotDup,2)
			nValMerc:= NoRound(nValorMerc-nToValMer,2)

			If Len(aRegSEA) == Len(aVenc) .and. Len(aNFBasRet) == 0 .and. Len(aNFVRetIR) == 0
				If nValDup <> aRegSEA[nX][2]
					nValDup := aRegSEA[nX][2]
				EndIf
			EndIf			
			aADD(aRet,{M->F2_DOC,M->F2_SERIE,cParcela,dVencto,nValDup,cDescri,nValMerc})
		Else
			nValDup := aVenc[nX][2]
			nValMerc:= aPValMerc[nX][2]

			If Len(aRegSEA) == Len(aVenc) .and. Len(aNFBasRet) == 0 .and. Len(aNFVRetIR) == 0
				If nValDup <> aRegSEA[nX][2]
					nValDup := aRegSEA[nX][2]
				EndIf
			EndIf			

			aADD(aRet,{M->F2_DOC,M->F2_SERIE,cParcela,dVencto,nValDup,cDescri,nValMerc})
			nTotDup += aVenc[nx][2]
			nToValMer += aPValMerc[nX][2]
		EndIf
		cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
	Next nX
Else
	aRet := {{"      ","   "," ",CTOD("  /  /  "),0,"",0}}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl	:= aClone(aRet)
If cPaisLoc == "BRA"
	oMoeda:Refresh()
EndIf
oNatu:Refresh()
oDescri:Refresh()
oCond:Refresh()
oList:SetArray(aRet)
oList:bLine := {|| A030Line(oList,aRet) }
oList:Refresh()

Return aRet
  */
  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A030DuplMV³ Rev   ³ Edson Maricate        ³ Data ³07.08.2001 ³±±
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
Function A030DuplMV(cCab, cIte, lPrimParc)
Default cCab := "SF2"
Default cIte := IIF(cCab == "SF2", "SD2", "SC6")

Return _DuplMV(cCab, cIte, lPrimParc)

Static Function _DuplMV(cCab, cIte, lPrimParc)
Local aVenc		:= {}
Local nX		:= 0
Local nValor	:= 0
Local nValIpi	:= 0
Local nValSol	:= 0
Local nTotDup 	:= 0
Local cParcela	:= ""
Local cDescri   := Criavar ("SE1","E1_DESCRI")
Local cPrfCab   := FPrefix(cCab) + "_"
Local cPrfIte   := FPrefix(cIte) + "_"
Local oModel    := FwModelActive()
Local oModelSEA := oModel:GetModel("SEADETAIL")
Local oFin      := oModel:GetModel(IIF(cCab = "SF1", "SE2", cCab) + "FINANC")
Local nBaseDup  := If(MaFisFound("NF"),Round(MaFisRet(,"NF_BASEDUP"), 2), 0)
Local dConvert  := oModel:GetValue(cCab + "MASTER", cPrfCab + "EMISSAO")
Local cCondicao := ""
Local nMoeda    := If(Empty(nMoeda := oFin:GetValue("FIN_MOEDA")), 1, Val(nMoeda))
Local oModelZ17 := oModel:GetModel("Z17DETAIL")
Local lRet      := .T.
Local dDtPrParc
Local aVencAux  := {}
Local nAux      := 0
Local lParcZ17  := .F.
Local cAux
Local nI

Default lPrimParc := .F.

If lPrimParc
	dDtPrParc := oFin:GetValue("FIN_VENC")
EndIf

If SmAutoMVC()
Return lRet
EndIf

If ValType(oModelZ17) == "O" .And. !oModelZ17:IsEmpty()
	For nX := 1 To oModelZ17:GetQtdLine()
		If !oModelZ17:IsDeleted(nX)
			
			cCondicao := oModelZ17:GetValue("Z17_COND", nX)
			
			If !Empty(cCondicao) .And. nBaseDup> 0 .And. oModel:GetValue(cCab + "MASTER", cPrfCab + "TIPO") <> "2"
				nValor := 	xMoeda(nBaseDup,1,nMoeda,dConvert)
				If nValor > 0
					lRet := !Empty(SmGetForma(oModelZ17:GetValue("Z17_FORMPG"), cCondicao, nBaseDup))
				EndIf
			EndIf
		EndIf
	Next nX
Else

	cCondicao := oFin:GetValue("FIN_COND")

	If !Empty(cCondicao) .And. nBaseDup> 0 .And. oModel:GetValue(cCab + "MASTER", cPrfCab + "TIPO") <> "2"
		nValor := 	xMoeda(nBaseDup,1,nMoeda,dConvert)
		If nValor > 0
			lRet := !Empty(SmGetForma(oFin:GetValue("FIN_FORMA"), cCondicao, nBaseDup))
		EndIf
	Else
		oModelSEA:SetNoInsertLine(.F.) //DESBloqueia a inclusão de linha
		oModelSEA:SetNoDeleteLine(.F.) //DESBloqueia a exclusão de linha
	
	    // Exclui todo os itens do SEA - Vencimentos
		If  oModelSEA:GetQtdLine() > 0
			nX := oModelSEA:GetQtdLine()
			// Exclui itens
			While nX <> 0
				oModelSEA:GoLine(nX)
				If !oModelSEA:IsDeleted()
					oModelSEA:DeleteLine(.T., .T.)
				EndIf
				nX--
			EndDo
		EndIf
		oModelSEA:GoLine(1)
		
		oModelSEA:SetNoInsertLine(.T.) //Bloqueia a inserção de linha
		oModelSEA:SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
	EndIf
EndIf

If lRet
	If nValor > 0
		nValIpi := 	xMoeda(MaFisRet(,"NF_VALIPI"),1,nMoeda,dConvert)
		nValSol	:= 	xMoeda(MaFisRet(,"NF_VALSOL"),1,nMoeda,dConvert)
		If !ValType(oModelZ17) == "O" .Or. oModelZ17:isEmpty()
			aVenc	:= 	Condicao(nValor,cCondicao,nValIpi,dConvert,nValSol)//dDataBase()
		Else
			lParcZ17 := .T.
			aVenc := {}
			For nX := 1 To oModelZ17:GetQtdLine()
				If !oModelZ17:IsDeleted(nX)
					aVencAux	:= 	Condicao(oModelZ17:GetValue("Z17_VALOR", nX),;
						oModelZ17:GetValue("Z17_COND", nX),;
						(oModelZ17:GetValue("Z17_VALOR", nX)*nValIpi)/nValor,;
						oModelZ17:GetValue("Z17_VENCTO", nX),;
						(oModelZ17:GetValue("Z17_VALOR", nX)*nValSol)/nValor)
					For nI := 1 To Len(aVencAux)
						aAdd(aVencAux[nI], oModelZ17:GetValue("Z17_OPERPG", nX))
						aAdd(aVencAux[nI], oModelZ17:GetValue("Z17_BANDCA", nX))
						aAdd(aVencAux[nI], oModelZ17:GetValue("Z17_FORMPG", nX))
						aAdd(aVencAux[nI], oModelZ17:GetValue("Z17_COND"  , nX))
						aAdd(aVencAux[nI], oModelZ17:GetValue("Z17_PAGO"  , nX))
						aAdd(aVenc, aVencAux[nI])
					Next
				EndIf
			Next
			aVenc := aSort(aVenc, , , {|l1, l2| l1[1] < l2[1]})
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se condicao de pagamento e' valida          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aVenc)==0
			aVenc:={{Ctod("  /  /  "),0}}
		EndIf
		
		cParcela:= IIF(Len(aVenc)>1,"01","  ")
		aRet := {}
		
		oModelSEA:SetNoInsertLine(.F.) //DESBloqueia a inclusão de linha
		oModelSEA:SetNoDeleteLine(.F.) //DESBloqueia a exclusão de linha
	
	    // Exclui todo os itens do SEA - Vencimentos
		If  oModelSEA:GetQtdLine() > 0
			nX := oModelSEA:GetQtdLine()
			// Exclui itens
			While nX <> 0
				oModelSEA:GoLine(nX)
				oModelSEA:DeleteLine(.T., .T.)
				nX--
			EndDo
		EndIf
		
		If !lParcZ17
			If !lPrimParc .Or. Empty(dDtPrParc)
				oFin:LoadValue("FIN_VENC",  aVenc[1][1])
			Else
				aVencAux := ACLONE(aVenc)
				For nX := 1 To Len(aVenc)
					If nX == 1
						aVenc[nX][1] := dDtPrParc
					Else
						nAux += aVencAux[nX][1] - aVencAux[nX-1][1]
						aVenc[nX][1] := dDtPrParc + nAux
					EndIf
				Next nX
			EndIf
		EndIf
		
		For nX := 1 To Len(aVenc)
			oModelSEA:AddLine()
			
			oModel:LoadValue("SEADETAIL", "EA_PARCELA", cParcela)
			oModel:LoadValue("SEADETAIL", "EA_VENCTO",  aVenc[nX][1])
			oModel:LoadValue("SEADETAIL", "EA_VENCREA",  DataValida(aVenc[nX][1], POSICIONE("SA1",1,oModel:GetValue(cCab + "MASTER", cPrfCab + "PESSOA"),"A1_VENCIM")))
			oModel:LoadValue("SEADETAIL", "EA_DESCRI",  cDescri)
			
			If lParcZ17
				oModel:LoadValue("SEADETAIL", "EA_OPERPG", aVenc[nX][3])
				oModel:LoadValue("SEADETAIL", "EA_BANDCA", aVenc[nX][4])
				oModel:LoadValue("SEADETAIL", "EA_FORMPG", aVenc[nX][5])
				oModel:LoadValue("SEADETAIL", "EA_COND"  , aVenc[nX][6])
				oModel:LoadValue("SEADETAIL", "EA_PAGO"  , aVenc[nX][7])
			Else
				oModel:LoadValue("SEADETAIL", "EA_OPERPG", oFin:GetValue("FIN_OPERPG"))
				oModel:LoadValue("SEADETAIL", "EA_BANDCA", oFin:GetValue("FIN_BANDCA"))
				oModel:LoadValue("SEADETAIL", "EA_FORMPG", oFin:GetValue("FIN_FORMA"))
				oModel:LoadValue("SEADETAIL", "EA_COND"  , oFin:GetValue("FIN_COND"))
			EndIf
			
			If nX == Len(aVenc)
				oModel:LoadValue("SEADETAIL", "EA_VALOR",   nValor - nTotDup)
			Else
				oModel:LoadValue("SEADETAIL", "EA_VALOR",   aVenc[nX][2])
				nTotDup += aVenc[nx][2]
			EndIf
	
			cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
		Next nX
	
		oModelSEA:GoLine(1)
		
		oModelSEA:SetNoInsertLine(.T.) //Bloqueia a inserção de linha
		oModelSEA:SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha
	EndIf

	M4010GetRC(oModel:GetValue(cCab + "MASTER", cPrfCab + "VEND1"),cCondicao,oModel:GetModel(cIte + "DETAIL"),cPrfIte + "CODPROD",cPrfIte + "RGCOMIS")
EndIf

Return lRet
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A030Line³ Autor ³  Edson Maricate         ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a linha de Dados da DoContabil.                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A030Line(oList,aTemp)
Local aRet:= {aTemp[oList:nAt][1],;
aTemp[oList:nAt][2],;
aTemp[oList:nAt][3],;
aTemp[oList:nAt][4],;
TransForm(aTemp[oList:nAt][5],"@E 99,999,999,999.99"),;
aTemp[oList:nAt][6]}

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A030Combo³Autor³ Edson Maricate           ³ Data ³06.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o Combo Box e inicializa a variavel correspondente.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1	: Variavel a ser atualizada                          ³±±
±±³          ³ExpA2	: Array contendo as opcoes do Combo                  ³±±
±±³          ³ExpC3	: Opcao selecionada no Combo                         ³±±
±±³          ³ExpA4	: Array contendo as referencias das opcoes do combo  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A030Combo(cVariavel,aCombo,cCombo,aReferencia)
Local nPos	:= aScan(aCombo,cCombo)

If nPos > 0
	cVariavel	:= aReferencia[nPos]
EndIf
Return (nPos>0)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a030Tipo³ Autor ³ Edson Maricate          ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do Tipo da Nota Fiscal de Saida                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A030Tipo()
Local cTipo		:= ""
Local lRet		:= .T.

Do Case
	Case M->F2_TIPO == "1"
		cTipo := "N"
	Case M->F2_TIPO == "2"
		cTipo := "D"
	Case M->F2_TIPO == "3"	
		cTipo := "C"      
	Case M->F2_TIPO == "4"
		cTipo := "B"		
	Case M->F2_TIPO == "6"
		cTipo := "I"
	Case M->F2_TIPO == "7"
		cTipo := "P"
EndCase

If MaFisFound("NF") .And. cTipo<> MafisRet(,"NF_TIPONF")
	Help(2,"TIPO",STR0171,STR0172)
	lRet := .F.
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M4M030AvalNF³ Autor ³ Edson Maricate      ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³da Nota Fiscal de Saida                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4M030AvalNF(nOpcx,cAlias)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Notas Fiscais                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   										 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030AvalNF(nOpcx,cAlias)
Local aArea	   := GetArea()
Local aAreaSD2 := {}
Local nQtde    := 0

SF4->(dbSetOrder(1))
SF4->(SMSeek(xFilial("SF4")+(cAlias)->D2_TES))

Do Case
	Case nOpcx==1
		//Na geracao de nota fiscal a partir de remito nao atualizar SB2, pois
		//ja foi realizado pelo proprio remito(Localizacoes)
		If	(cPaisLoc == "BRA") .or. (cPaisLoc <> "BRA"			.and.;
			(Empty((cAlias)->D2_REMITO)	.and.;
			Empty((cAlias)->D2_SERIREM)))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza os saldos em estoque                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_ESTOQUE == "1" .And. (cAlias)->(SmAtuEst(D2_CODPROD, D2_LOCAL, D2_LOTE, D2_DTVALID, D2_DTFABRI, D2_DTDIGIT, D2_NUMSEQ, -D2_QUANT, D2_FILIAL))
				dbSelectArea("SC9")				
				dbSetOrder(1)
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a Qtde. classificada do Remito              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nQtde  := (cAlias)->D2_QUANT
			aAreaSD2 := SD2->(GetArea())
			dbSelectArea("SD2")
			dbSetOrder(1)
			If SMSeek(xFilial("SD2")+(cAlias)->D2_REMITO+(cAlias)->D2_SERIREM+;
				(cAlias)->D2_PESSOA+"4"+(cAlias)->D2_ITEMREM)
				
				RecLock("SD2",.F.)
				(cAlias)->D2_QTDCLAS += nQtde
				MsUnLock()
			EndIf
			SD2->(RestArea(aAreaSD2))
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa a Quantidade devolvida (Devolucao)             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF2->F2_TIPO$"1|2|4" //.And. Empty(SD2->D2_NUMPED)
			dbSelectArea("SD1")
			dbSetOrder(1)
			If SMSeek(xFilial("SD1")+SD2->D2_NFORI+SD2->D2_SERIORI+SD2->D2_PESSOA+"1"+SD2->D2_ITEMORI)
				RecLock("SD1",.F.)  
				
				IF (SF2->F2_TIPO$"1|4" .and. (SF4TIPOD(SD2->D2_TES)=="D")).or.(SF2->F2_TIPO$"2")
					SD1->D1_QTDDEV += SD2->D2_QUANT
				EndIf
				MsUnlock()
			EndIf
		EndIf
	Case nOpcx == 2
		
		If	(cPaisLoc == "BRA") .or. (cPaisLoc <> "BRA"			.and.;
			(Empty((cAlias)->D2_REMITO)	.and.;
			Empty((cAlias)->D2_SERIREM)))
			DbSelectArea("SC9")
			SC9->(dbSetOrder(1)) //C9_FILIAL+C9_DOC+C9_SERIE+C9_PEDIDO+C9_ITEM
			If !SC9->(SMSeek(xFilial("SC9")+SD2->(D2_DOC+D2_SERIE+D2_NUMPED+D2_ITEMPV)))			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza os saldos em estoque                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SF4->F4_ESTOQUE == "1" .And. (cAlias)->(SmAtuEst(D2_CODPROD, D2_LOCAL, D2_LOTE, D2_DTVALID, D2_DTFABRI, D2_DTDIGIT, D2_NUMSEQ, D2_QUANT, D2_FILIAL))
					//Grava o movimento de saída, para não perder o log
					SmNFLogMV("SD2", "2", (cAlias)->D2_EMISSAO, (cAlias)->D2_QUANT, 1)
					//Grava o movimento de entrada, para não prejudicar a história do log
					SmNFLogMV("SD2", "1", dDataBase, (cAlias)->D2_QUANT, 2)
					dbSelectArea("SC9")
					dbSetOrder(1)
				EndIf
			EndIf
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna a Quantidade devolvida (Devolucao)           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF2->F2_TIPO$"1|2|4" //.And. Empty(SD2->D2_NUMPED)
			dbSelectArea("SD1")
			dbSetOrder(1)
			If SMSeek(xFilial("SD1")+SD2->D2_NFORI+SD2->D2_SERIORI+SD2->D2_PESSOA+"1"+SD2->D2_ITEMORI)
				RecLock("SD1",.F.)
				 
				IF (SF2->F2_TIPO$"1|4".And.(SF4TIPOD(SD2->D2_TES)=="D")).or.(SF2->F2_TIPO$"2")
					SD1->D1_QTDDEV -= SD2->D2_QUANT			
 				EndIf 				
				MsUnlock()
			EndIf
		EndIf
		If	!(cPaisLoc == "BRA") .or. (cPaisLoc <> "BRA"			.and.;
			(Empty((cAlias)->D2_REMITO)	.and.;
			Empty((cAlias)->D2_SERIREM)))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a Qtde. classificada do Remito              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nQtde  := (cAlias)->D2_QUANT
			aAreaSD2 := SD2->(GetArea())
			dbSelectArea("SD2")
			dbSetOrder(1)
			If SMSeek(xFilial("SD2")+(cAlias)->D2_REMITO+(cAlias)->D2_SERIREM+;
				(cAlias)->D2_PESSOA+"4"+(cAlias)->D2_ITEMREM)
				
				RecLock("SD2",.F.)
				(cAlias)->D2_QTDCLAS -= nQtde
				MsUnLock()
			EndIf
			SD2->(RestArea(aAreaSD2))
		EndIf
	Case nOpcx == 3
		// Nil
EndCase

RestArea(aArea)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M4M030AtuSE1³ Autor ³ Edson Maricate      ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de integracao com o modulo financeiro                 ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Codigo de operacao                                    ³±±
±±³          ³       [1] Inclusao de Titulos                               ³±±
±±³          ³       [2] Exclusao de Titulos                               ³±±
±±³          ³ExpA2: Array com os recnos dos titulos financeiros. Utilizado³±±
±±³          ³       somente na exclusao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar a integracao entre o   ³±±
±±³          ³documento de entrada e os titulos financeiros.               ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M4M030AtuSE1(nOpc,aRecSE1,cCodCat,aRecSE2, oModel)
Local aArea     := GetArea()
Local cMoedaCor := ""
Local nX        := 0
Local oModelSF2 := oModel:GetModel("SF2MASTER")
Local oModelSEA := oModel:GetModel("SEADETAIL")
Local oModelZ17 := oModel:GetModel("Z17DETAIL")
Local cObserv	:= ""
Local aCadFil	:= FWFilManut( cFilAnt )
Local cFilCid   := aCadFil[3][1][7]
Local cFilNome	:= aCadFil[3][1][1]
Local lCondPagCh:= CondPagChk(oModel)
Local nValTot    := 0
Local nParc      := 0
Local cTpST      := ""
Local cTpIPI     := ""
Local nParcs     := 0
Local nParcela1  := 0
Local lParcZ17   := !oModelZ17:IsEmpty()

If cPaisLoc != "BRA"
	cMoedaCor  := SF2->F2_MOEDA
Else
	cMoedaCor  := oModel:GetValue("SF2FINANC", "FIN_MOEDA")
EndIf

cTpST  := POSICIONE("SE6", 1,  oModel:GetValue("SF2FINANC","FIN_COND"), "E6_SOLID") // Tipo de parcelamento do Imposto
cTpIPI := SE6->E6_IPI   // Tipo de parcelamento do Imposto

If nOpc == 1 
	SA1->(dbSetOrder(1))
	SA1->(SMSeek(xFilial("SA1")+SF2->F2_PESSOA))
	
	nReg:= oModelSEA:GetQtdLine()
	 
	For nx := 1 to nReg //Obtem o valor total das parcelas
		oModelSEA:GoLine(nX)
		If !oModelSEA:IsDeleted() .And. oModelSEA:GetValue("EA_VALOR") > 0
			If Empty(nParcela1)
				nParcela1 := nX
			EndIf
			//Contando parcelas
			nParcs++
			nParc:= oModelSEA:GetValue("EA_VALOR")
			nValTot+= nParc
		EndIf
	Next nx

	If FormaPg() == 0
		nParcs := 0
	ElseIf nParcs > 1
		lCabTit := .T.
		dbSelectArea("SE1")
		RecLock("SE1",.T.)
		E1_FILIAL	:= xFilial("SE1")
		E1_SERIE	:= SF2->F2_SERIE
		E1_NUM    	:= SF2->F2_DOC
		E1_CODCAT	:= cCodCat
		E1_EMISSAO	:= SF2->F2_EMISSAO
		E1_PESSOA	:= SF2->F2_PESSOA
		E1_NOME		:= SA1->A1_NOME
		E1_MOEDA	:= cMoedaCor
		E1_PARCELA 	:= ""
		E1_VENCTO	:= oModelSEA:GetValue("EA_VENCTO", nParcela1)
		E1_VENCORI	:= E1_VENCTO
		E1_VENCREA  := oModelSEA:GetValue("EA_VENCREA", nParcela1)
		E1_VALOR	:= SF2->F2_BASEDUP
		E1_SALDO	:= 0
		E1_DESCRI	:= oModelSEA:GetValue("EA_DESCRI", nParcela1)		
		E1_TIPO     := Iif(lCondPagCh,"7","2")
		E1_ORIGEM	:= "SM4M030"
		E1_DTDIGIT	:= dDataBase()
		E1_FILORIG	:= cFilAnt
		E1_FLUXO	:= "1" //"Sim"
		E1_VEND1  	:= SF2->F2_VEND1
		E1_VEND2  	:= SF2->F2_VEND2
		E1_VEND3  	:= SF2->F2_VEND3
		E1_IMPST    := SF2->F2_ICMSRET
		E1_IMPIPI   := SF2->F2_VALIPI
		E1_TOTPARC  := nParcs
		E1_COND     := IIF(lParcZ17, "   ", SF2->F2_COND)
		E1_VALMERC	:= SF2->F2_VALMERC //Base da comissao sem os impostos, somente com valor da mercadoria
		E1_COMIS1   := SF2->F2_PBAIXA1
		E1_COMIS2   := SF2->F2_PBAIXA2
		E1_COMIS3   := SF2->F2_PBAIXA3
		If Type("aColsSDE") <> "U" .and. Type("aHeadSDE") <> "U"
			If IsRateio(aColsSDE,aHeadSDE)
				E1_RATEIO	   := "S"
			EndIf
		EndIf
		E1_CNAB := "2"
		E1_FORMAPG := IIF(lParcZ17, "   ", SF2->F2_FORMAPG)
		E1_PARCTOT := nParcs
		E1_OPERPG  := IIF(lParcZ17, "   ", SF2->F2_OPERPG)
		E1_BANDCA  := IIF(lParcZ17, "   ", SF2->F2_BANDCA)
		MsUnlock()
	EndIf

	Pergunte("M1M010",.F.)
	For nx := 1 to nReg 
		oModelSEA:GoLine(nX)
		If oModelSEA:GetValue("EA_VALOR") > 0 .And. !oModelSEA:IsDeleted()
			dbSelectArea("SE1")
			RecLock("SE1",.T.)
			SE1->E1_FILIAL	:= xFilial("SE1")
			SE1->E1_SERIE	:= SF2->F2_SERIE
			SE1->E1_NUM    	:= SF2->F2_DOC
			SE1->E1_CODCAT	:= cCodCat
			SE1->E1_EMISSAO	:= SF2->F2_EMISSAO
			SE1->E1_PESSOA	:= SF2->F2_PESSOA
			SE1->E1_NOME	:= SA1->A1_NOME
			SE1->E1_MOEDA	:= cMoedaCor
			SE1->E1_PARCELA := oModelSEA:GetValue("EA_PARCELA")
			SE1->E1_VENCTO	:= oModelSEA:GetValue("EA_VENCTO")
			SE1->E1_VENCORI	:= SE1->E1_VENCTO
			SE1->E1_VENCREA := oModelSEA:GetValue("EA_VENCREA")
			SE1->E1_VALOR	:= oModelSEA:GetValue("EA_VALOR")
			SE1->E1_SALDO	:= oModelSEA:GetValue("EA_VALOR")
			SE1->E1_DESCRI	:= oModelSEA:GetValue("EA_DESCRI")		
			SE1->E1_TIPO	:= Iif(lCondPagCh,"7","2")
			SE1->E1_ORIGEM	:= "SM4M030"
			SE1->E1_DTDIGIT	:= dDataBase()
			SE1->E1_FILORIG	:= cFilAnt
			SE1->E1_FLUXO	:= "1" //"Sim"
			SE1->E1_VEND1  	:= SF2->F2_VEND1
			SE1->E1_VEND2  	:= SF2->F2_VEND2
			SE1->E1_VEND3  	:= SF2->F2_VEND3
			SE1->E1_IMPST   := smValImpST(oModelSEA:GetValue("EA_PARCELA"), nReg, cTpST, SF2->F2_ICMSRET, oModelSEA:GetValue("EA_VALOR"), nValTot)
			SE1->E1_IMPIPI  := smValImp(oModelSEA:GetValue("EA_PARCELA"), nReg, cTpIPI, SF2->F2_VALIPI, oModelSEA:GetValue("EA_VALOR"), nValTot)
			SE1->E1_VALMERC	:= oModelSEA:GetValue("EA_VALOR") - ;
									SF2->(F2_FRETE + F2_DESPESA + F2_OUTDESP) * (oModelSEA:GetValue("EA_VALOR")/SF2->F2_BASEDUP) - (SE1->E1_IMPST + SE1->E1_IMPIPI) //Base da comissao sem os impostos, somente com valor da mercadoria
			SE1->E1_CONDPDV := oModelSEA:GetValue("EA_CONDPAG")		
			
			//verifica se o pagamento será em cheque, se SIM adiciona os dados do cheque na observacao e na tabela de cheques
			If lCondPagCh
				cObserv := "Banco: " + Alltrim(oModelSEA:GetValue("EA_BANCO")) + CRLF +;
			               "Agência: " + Alltrim(oModelSEA:GetValue("EA_AGENCIA")) + CRLF +;
			 			   "Conta: " + Alltrim(oModelSEA:GetValue("EA_CONTA")) + CRLF +;
			 			   "Num. Cheque: " + Alltrim(oModelSEA:GetValue("EA_NUMCHK")) + CRLF
			   			   Iif(Alltrim(oModelSEA:GetValue("EA_HISTORI")) <> "",cObserv += "Observação: " + Alltrim(oModelSEA:GetValue("EA_HISTORI")) + CRLF,cObserv := "")
			 	
			 	SE1->E1_OBSERV := cObserv
			 	SE1->E1_DOCCHK	:= GetSX8Num("SER","ER_DOC")			 	
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua o geração da comissão do Vendedor na Baixa.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
 
			If (SF2->F2_PBAIXA1 > 0)
				SE1->E1_COMIS1  := ((SF2->F2_COMIS1/100)*SF2->F2_PBAIXA1)
			EndIf

			If (SF2->F2_PBAIXA2 > 0)
				SE1->E1_COMIS2  := ((SF2->F2_COMIS2/100)*SF2->F2_PBAIXA2)
			EndIf

			If (SF2->F2_PBAIXA3 > 0)
				SE1->E1_COMIS3  := ((SF2->F2_COMIS3/100)*SF2->F2_PBAIXA3)
			EndIf			

			If cPaisLoc != "BRA"
				SE1->E1_VLCRUZ		:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,SE1->E1_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			EndIf
            
            If Type("aColsSDE") <> "U" .and. Type("aHeadSDE") <> "U"
				If IsRateio(aColsSDE,aHeadSDE)
					SE1->E1_RATEIO	   := "S"
				EndIf
			EndIf
			 	
			SE1->E1_CNAB := "2"
			SE1->E1_FORMAPG := oModelSEA:GetValue("EA_FORMPG")
			SE1->E1_OPERPG  := oModelSEA:GetValue("EA_OPERPG")
			SE1->E1_BANDCA  := oModelSEA:GetValue("EA_BANDCA")
			If nParcs > 1
				SE1->E1_SUBTIT := 1
			ElseIf nParcs == 1
				SE1->E1_COND     := oModelSEA:GetValue("EA_COND")
				SE1->E1_TOTPARC  := nParcs
			EndIf
			MsUnlock()
			
			If lCondPagCh
			 	RecLock("SER",.T.)
			 	SER->ER_FILIAL	:= xFilial("SE1")
			 	SER->ER_DOC  	:= SE1->E1_DOCCHK
			 	SER->ER_BANCO   := oModelSEA:GetValue("EA_BANCO")
			 	SER->ER_AGENCIA := oModelSEA:GetValue("EA_AGENCIA")
			 	SER->ER_CONTA   := oModelSEA:GetValue("EA_CONTA")
			 	SER->ER_NUMCHK	:= oModelSEA:GetValue("EA_NUMCHK")
			 	SER->ER_VALOR	:= oModelSEA:GetValue("EA_VALOR") 
			 	SER->ER_DTCHK	:= oModelSEA:GetValue("EA_VENCTO")
			 	SER->ER_PESSOA	:= SF2->F2_PESSOA
			 	SER->ER_HISTORI	:= oModelSEA:GetValue("EA_HISTORI")
			 	SER->ER_EMISSAO	:= dDataBase()
				SER->ER_NOMINAL	:= cFilNome
			 	SER->ER_CIDADE	:= cFilCid
			 	SER->ER_FILORIG	:= cFilAnt
			 	SER->ER_TIPO    := "R"
			 	SER->ER_STATUS	:= "2"
			 	MsUnlock()
				ConfirmSx8()
			EndIf

			If oModelSEA:GetValue("EA_PAGO") == "1" .and. !Empty(Posicione("Z14", 1, SE1->E1_FORMAPG, "Z14_BANCO")) ;
				.and. !Empty(Z14->Z14_AGENCI) .and. !Empty(Z14->Z14_CONTA)
				//
				SE1->(M010Baixa("SE1", SE1->(Recno()), 4, lCondPagCh, Z14->Z14_BANCO, Z14->Z14_CONTA, Z14->Z14_AGENCI,, .F.,, SE1->E1_SALDO, oModelSF2:GetValue("F2_EMISSAO")))
			EndIf
		EndIf
	Next nx
	Pergunte("IMP_NF",.F.)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorno dos titulos a receber                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFAULT aRecSE1 := {}
	For nX := 1 To Len(aRecSE1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorno dos titulos financeiros e o cheque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE1")
		dbGoto(aRecSE1[nX])
		If !Empty(SE1->E1_DOCCHK)
			SER->( DBSetOrder(1) )
			If SER->( SMSeek(xFilial("SER")+SE1->E1_DOCCHK) )
				RecLock("SER",.F.)
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
		 
		//Elimina os rateios do financeiro
		DelRatSDE(SE1->(E1_NUM+E1_SERIE+E1_PESSOA+E1_TIPO+DToS(E1_EMISSAO)))
		
		//Verifica se deve excluir baixas
		DelBxSE1()
		
		RecLock('SE1',.F.)
		dbDelete()
		MsUnlock()
	Next nX
EndIf

//Nota fiscal de devolucao trata titulo NDP (Nota de Debito)
If SF2->F2_TIPO == "2"  //Devolucao
	M2M040E2(nOpc,aRecSE2,cCodCat, oModel)
EndIf

RestArea(aArea)
Return(.T.)

/*/{Protheus.doc} smValImpST
Calcula o imposto ICMSST da parcela
@param cParcela, caracter, numero da parcela
@param nQtdParcel, numerico, quantidade total das parcelas
@param cTpST, caracter, tipo do parcelamento do imposto ST
@param cTpIPI, caracter, tipo do parcelamento do imposto ST
@param nValST, numerico, valor do imposto ST
@param nValIPI, numerico, valor do imposto IPI
@param nValParc, valor da parcela
@param nValTot, valor total dos títulos

@author Janaina Jesus
@since 26/06/2014
@version 1.0 
/*/
Function smValImpST(cParcela, nQtdParcel, cTpST, nValST, nValParc, nValTot)
Local nRet       := 0

If cTpST $ "2|3"
	If cParcela == "01"
		nRet += nValST
	EndIf
Else
	nRet += nValST * nValParc / nValTot
EndIf

Return nRet

/*/{Protheus.doc} smValImp
Calcula o imposto de IPI da parcela
@param cParcela, caracter, numero da parcela
@param nQtdParcel, numerico, quantidade total das parcelas
@param cTpST, caracter, tipo do parcelamento do imposto ST
@param cTpIPI, caracter, tipo do parcelamento do imposto ST
@param nValST, numerico, valor do imposto ST
@param nValIPI, numerico, valor do imposto IPI
@param nValParc, valor da parcela
@param nValTot, valor total dos títulos
/*/
Function smValImp(cParcela, nQtdParcel, cTpIPI, nValIPI, nValParc, nValTot)
Local nRet       := 0

If cTpIPI $ "2|3" 
	If cParcela == "01"
		nRet += nValIPI
	EndIf	
Else
	nRet += nValIPI * nValParc / nValTot
EndIf

Return nRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M2M040E2    ³ Autor ³ Claudio Silva       ³ Data ³15.12.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de integracao com o modulo financeiro                 ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Codigo de operacao                                    ³±±
±±³          ³       [1] Inclusao de Titulos                               ³±±
±±³          ³       [2] Exclusao de Titulos                               ³±±
±±³          ³ExpA2: Array com os recnos dos titulos financeiros. Utilizado³±±
±±³          ³       somente na exclusao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar a integracao entre o   ³±±
±±³          ³documento de entrada e os titulos financeiros, ref. aos      ³±±
±±³          ³titulos de credito de devolucao "NCC"                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M2M040E2(nOpc,aRecSE2,cCodCat, oModel)
Local aArea     := GetArea()
//Local aCols     := {}
Local nX        := 0           
Local nxI       := 0
Local nValBrut  := 0
Local nValBrCred:= 0
Local oModelSD2 := oModel:GetModel("SD2DETAIL")
Local lDupCred  := .F.

DEFAULT aRecSE2 := {}

If cPaisLoc != "BRA"
	cMoedaCor  := SF2->F2_MOEDA
Else
	cMoedaCor  := oModel:GetValue("SF2FINANC", "FIN_MOEDA")
EndIf

For nxI := 1 To oModelSD2:GetQtdLine()
	
   oModelSD2:GoLine(nxI)
   //Não analisa GetDados deletada.
   If !oModelSD2:IsDeleted()
		//Busco o item original, para saber se o valor devolvido é diferente do original.
		SD1->(dbSetOrder(1))
		If SD1->(SMSeek(	xFilial("SD1")+oModelSD2:GetValue("D2_NFORI")+;
							oModelSD2:GetValue("D2_SERIORI")+SF2->F2_Pessoa+"1"+;
							oModelSD2:GetValue("D2_ITEMORI")))
			
			// Verifica se o documento de origem gerou duplicata de crédito para atualizar o financeiro de acordo.
			If Posicione("SF1",1,SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO,"F1_DUPCRED") == "1"
				lDupCred := .T.
			Else
				lDupCred := .F.
			EndIf
			
			//Verifica se o valor original é diferente do atual, aplicando regra de 3.
			If oModelSD2:GetValue("D2_QUANT") <> SD1->D1_QUANT
				If !lDupCred
				nValBrut+=(SD1->D1_BASEDUP*oModelSD2:GetValue("D2_QUANT"))/SD1->D1_QUANT
			Else
					nValBrCred+=(SD1->D1_BASEDUP*oModelSD2:GetValue("D2_QUANT"))/SD1->D1_QUANT
				EndIf
			Else
				If !lDupCred
				nValBrut+=SD1->D1_BASEDUP
				Else
					nValBrCred+=SD1->D1_BASEDUP
				EndIf
			EndIf
		EndIf
	EndIf

Next nxI		



If nOpc == 1 .And. nValBrut+nValBrCred > 0
	If nValBrut > 0
	SA1->(dbSetOrder(1))
	SA1->(SMSeek(xFilial("SA1")+SF2->F2_PESSOA))

	dbSelectArea("SE2")
	RecLock("SE2",.T.)

	SE2->E2_FILIAL      := xFilial("SE2")
	SE2->E2_SERIE 		:= SF2->F2_SERIE
	SE2->E2_NUM   		:= SF2->F2_DOC
	SE2->E2_TIPO  		:= MVCPNEG
	SE2->E2_CODCAT		:= cCodCat
	SE2->E2_EMISSAO		:= SF2->F2_EMISSAO
	SE2->E2_DTDIGIT		:= dDataBase()
	SE2->E2_PESSOA		:= SF2->F2_PESSOA
	SE2->E2_NOME		:= SA1->A1_NOME
	SE2->E2_MOEDA		:= cMoedaCor
	SE2->E2_PARCELA		:= ""
	SE2->E2_VENCTO		:= dDataBase()
	SE2->E2_VENCORI		:= SE2->E2_VENCTO
	SE2->E2_VENCREA		:= DataValida(dDataBase(), POSICIONE("SA1",1,SF2->F2_PESSOA,"A1_VENCIM"))
	SE2->E2_VALOR		:= nValBrut//SF2->F2_VALBRUT
	SE2->E2_SALDO		:= nValBrut//SF2->F2_VALBRUT
	SE2->E2_DESCRI    	:= "DEBITO DE DEVOLUCAO"
	SE2->E2_ORIGEM	   	:= "SM4M030"

	If cPaisLoc != "BRA"
	   SE2->E2_VLCRUZ	:= xMoeda(SE2->E2_VALOR,Val(SE2->E2_MOEDA),1,SE2->E2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
	EndIf

	SE2->E2_FILORIG		:= IIf(Empty(SF2->F2_FILIAL),cFilAnt,SF2->F2_FILIAL)
	SE2->E2_FLUXO		:= "1" //"Sim"   
	SE2->E2_USUARIO		:= cUsuario()   			
	SE2->E2_CNAB 		:= "2"
	MsUnlock()
	EndIf

	If nValBrCred > 0
		SA1->(dbSetOrder(1))
		SA1->(SMSeek(xFilial("SA1")+SF2->F2_PESSOA))
	
		dbSelectArea("SE1")
		RecLock("SE1",.T.)
		SE1->E1_FILIAL		:= xFilial("SE1")
		SE1->E1_SERIE			:= SF2->F2_SERIE
		SE1->E1_NUM			:= SF2->F2_DOC
		SE1->E1_TIPO			:= MVCRNEG
		SE1->E1_CODCAT		:= cCodCat
		SE1->E1_EMISSAO		:= SF2->F2_EMISSAO
		SE1->E1_DTDIGIT		:= dDataBase()
		SE1->E1_PESSOA		:= SF2->F2_PESSOA
		SE1->E1_NOME			:= SA1->A1_NOME
		SE1->E1_MOEDA			:= cMoedaCor
		SE1->E1_PARCELA		:= ""
		SE1->E1_VENCTO		:= dDataBase()
		SE1->E1_VENCORI		:= SE1->E1_VENCTO
		SE1->E1_VENCREA		:= DataValida(dDataBase(), POSICIONE("SA1",1,SF2->F2_PESSOA,"A1_VENCIM"))
		SE1->E1_VALOR			:= nValBrCred//SF1->F1_VALBRUT
		SE1->E1_SALDO			:= nValBrCred//SF1->F1_VALBRUT
		SE1->E1_DESCRI		:= "CREDITO DE DEVOLUCAO"
		SE1->E1_ORIGEM		:= "SM4M030"
	
		If cPaisLoc != "BRA"
		   SE1->E1_VLCRUZ		:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,SE1->E1_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
		EndIf
	
		SE1->E1_FILORIG		:= cFilAnt
		SE1->E1_FLUXO			:= "1" //"Sim"
		SE1->E1_CNAB			:= "2"
		MsUnlock()
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorno dos titulos de credito                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aRecSE2)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorno dos titulos financeiros                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE2")
		dbGoto(aRecSE2[nX])	
		If RecLock('SE2',.F.)
			DbDelete()
			MsUnlock()
		EndIf
	Next nX
EndIf
RestArea(aArea)
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M4M030DelF2³ Autor ³ Edson Maricate       ³ Data ³11.10.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de validacao da exclusao de uma nota fiscal de Saida  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero do Registro do SF2.                       (OPC)³±±
±±³          ³ExpA2: Array com os pedidos de venda gerados a partir da nota³±±
±±³          ³       fiscal de Saida                                  (OPC)³±±
±±³          ³ExpA3: Array com os titulos financeiro gerados          (OPC)³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se a nota pode ser excluida                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar a exclusao de uma Nota ³±±
±±³          ³fiscal de Saida/Documento de Saida.                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M030DelF2(nRecSF2,lHelp)
Local lRetorno	:= .T.
Local lRet		:= .T.
Local aContent  := SmRestContent()
Local lExclBaixa := .F.
DEFAULT lHelp	:= .T.

If (ValType(aContent) == "O" .and. aContent[#"cancelWriteOff"] == "1") ;
	.Or. SF2->F2_FIMP == "C"
	lExclBaixa := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa os parametros da Rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nRecSF2 <> Nil
	dbSelectArea("SF2")
	dbGoto(nRecSF2)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a nota foi criada pelo LOJA                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty( SF2->( FieldPos( "F2_PDV" ) ) )
	If !Empty( SF2->F2_PDV )
		If lHelp
			HELP(2,"LOJA",STR0108,STR0109) //"Este documento nao podera ser excluido pois foi gerado pelo modulo LOJA."###"Efetue a exclusao atraves da rotina de exclusao do cupom"
			lRetorno := .F.
		EndIf
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as duplicatas podem ser excluidas  SE1           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRetorno
	dbSelectArea("SE1")
	dbSetOrder(2)
	SMSeek(xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC)
	While ( !Eof() .And. lRetorno .And.;
		SF2->F2_PESSOA == SE1->E1_PESSOA .And.;
		SF2->F2_DOC == SE1->E1_NUM .And. ;
		SF2->F2_FILIAL == xFilial("SF2") ) //Alterado para xFilial("SF2") - Daniel Matos - 05/06/08
		If SE1->E1_TIPO $ '2|7' .And. SE1->E1_SERIE == SF2->F2_SERIE .And. SE1->E1_FILORIG == cFilAnt .And. SE1->E1_TOTPARC <= 1
			//Checa baixas
			If !lExclBaixa .And. SE1->E1_SALDO != SE1->E1_VALOR
				If lHelp
					HELP(2,"TITBX",STR0041,STR0042)//"Este documento nao podera ser excluido pois os titulos financeiros a receber gerados por este documento ja foram baixados."###"Verifique os titulos gerados no contas a Receber."
					lRetorno := .F.
				EndIf
				lRet	 := .F.
			EndIf
			//Checa renegociação
			SEZ->(dbSetOrder(1))
			If SE1->E1_SALDO == 0 .And. SEZ->(SMSeek(xFilial("SEZ") + "R" + SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA)))
				If lHelp
					HELP(2,"TITBX",STR0041,STR0042)//"Este documento nao podera ser excluido pois os titulos financeiros a receber gerados por este documento ja foram baixados."###"Verifique os titulos gerados no contas a Receber."
					lRetorno := .F.
				EndIf
				lRet	 := .F.
			EndIf
			//Checa bordero
			If !Empty(SE1->E1_NUMBOR) .And. lRet
				If lHelp
					HELP(2,"BORDERO",STR0168,STR0169)//Este documento esta vinculado a um bordero!## Para cancelar este título é necessário cancelar o bordero!
					lRetorno := .F.
				EndIf
				lRet	 := .F.
			EndIf
		EndIf
		dbSelectArea("SE1")
		dbSkip()
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se as duplicatas podem ser excluidas  SE2           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRetorno
	cFilCod := xFilial("SE2")

	dbSelectArea("SE2")
	dbSetOrder(2)
	SMSeek(cFilCod+SF2->F2_PESSOA+SF2->F2_DOC)
	While ( !Eof() .And. lRetorno .And. SE2->E2_FILIAL == cFilCod .And.;
		SF2->F2_PESSOA == SE2->E2_PESSOA .And.;
		SF2->F2_DOC    == SE2->E2_NUM )
		If SE2->E2_TIPO == MVCPNEG .And. SE2->E2_SERIE == SF2->F2_SERIE
			If SE2->E2_SALDO != SE2->E2_VALOR
				If lHelp
					HELP(2,"TITBX2","Este documento nao podera ser excluido pois os titulos financeiros de debito gerados por este documento ja foram baixados.","Verifique o saldo dos titulos gerados no contas a Pagar.")
					lRetorno := .F.
				EndIf
				lRet	 := .F.
			EndIf
		EndIf
		dbSelectArea("SE2")
		dbSkip()
	EndDo
EndIf      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a comissão já foi baixada. SE3 - Rafael Almeida. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRetorno 
	If !Empty(SF2->F2_VEND1)
		lRetorno :=	M130VExcCo(SF2->F2_VEND1,SF2->F2_DOC,SF2->F2_SERIE)
	Endif

	If lRetorno 
		If !Empty(SF2->F2_VEND2)
			lRetorno :=	M130VExcCo(SF2->F2_VEND2,SF2->F2_DOC,SF2->F2_SERIE)
		Endif
    Endif
    
	If lRetorno 
		If !Empty(SF2->F2_VEND3)
			lRetorno :=	M130VExcCo(SF2->F2_VEND3,SF2->F2_DOC,SF2->F2_SERIE)
		Endif
	Endif	
Endif

If lRetorno 
	If  !VldFecha()
		HELP(2,"CANC_NF",STR0185,STR0186) //"Documento de Saída não pode ser cancelado ou excluido" ### "Após o fechamento do estoque Documentos de Saída que movimentaram estoque não podem ser exlucidos."
		lRetorno:= .F.
	EndIf
EndIf	

lRetorno := M030ChkDev(SF2->F2_DOC,SF2->F2_SERIE,,lHelp)

lRetorno := M4MLpNf(lRetorno) //Limpa os campos C5_NUMNF e C5_SERNF do Pedido de venda

Return lRetorno .And. lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M030Tot³ Autor ³ Edson Maricate         ³ Data ³01-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o valor total digitado no Documento de Saida         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM4M030                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M030Tot()
Local lRet	:= .T.
Local aArea		:= GetArea()
Local nPQuant   := aScan(aHeader,{|x| AllTrim(x[2]) == "D2_QUANT"})
Local nPPreco   := aScan(aHeader,{|x| AllTrim(x[2]) == "D2_PRCUNI"})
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

nDif		:= NoRound(Round(nQuant,4)*nPreco,2)-M->D2_TOTAL
If	SuperGetMV("MV_ALTTOT") == "2"
	If nDif < 0
		nDif := -(nDif)
	EndIf
	
	If M->F2_TIPO$'1|2|4' .And. nDif > 0.09
		HELP(2,"TOTAL",STR0043,STR0044)  //"Valor total invalido."###"Verifique o valor informado."
		lRet := .F.
	EndIf
Else
	nDif		:= Abs(NoRound(Round(nQuant,4)*nPreco,2)-M->D2_TOTAL)
EndIf

RestArea(aArea)
Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M4M030ITDEV³ Autor ³ Edson Maricate       ³ Data ³07.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consiste a Nota Fiscal Origem Digitada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030ItDev( oModel, oModelSD2 )
Local lRet := .T.
Local aArea		:= GetArea()
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local oModDet     := oModel:GetModel("SD2DETAIL")
Local cTipoOr	:= ""        
Local nRecno     

IF (oModel:GetValue("SF2MASTER","F2_TIPO") == "1".And. SF4TIPOD(oModel:GetValue("SD2DETAIL","D2_TES")) == "D")
	cTipoOr:="4"
ELSE
	cTipoOr:="1"
ENDIF

If oModel:GetValue("SF2MASTER","F2_TIPO") $ "3|6|7" .And. !Empty(oModel:GetValue("SD2DETAIL","D2_NFORI"))
	dbSelectArea("SD2")
	dbSetOrder(1)           

nRecno := XSELECT #(Recno()) FROM (TAB SD2 ;
			ORDER 1 ;
			WHERE 		D2_FILIAL == ?xFilial("SD2")? ;
				.And. 	D2_DOC == ?cNfOri? ;
				.And. 	D2_SERIE == ?cSerie? ;
				.And. 	D2_PESSOA == ?cPessoa? ;
				.And. 	D2_ITEM == ?cItem? ;
			) TOP 1 ;
			PARAMS {{"cNfOri", oModDet:GetValue("D2_NFORI")}, {"cSerie", oModDet:GetValue("D2_SERIORI")} ;
					, {"cPessoa", oModel:GetValue("SF2MASTER", "F2_PESSOA")} ;
					, {"cItem", oModDet:GetValue("D2_ITEMORI")}}


	If Empty(XSELECT #(Recno()) FROM (TAB SD2 ;
			ORDER 1 ;
			WHERE 		D2_FILIAL == ?xFilial("SD2")? ;
				.And. 	D2_DOC == ?cNfOri? ;
				.And. 	D2_SERIE == ?cSerie? ;
				.And. 	D2_PESSOA == ?cPessoa? ;
				.And. 	D2_ITEM == ?cItem? ;
			) TOP 1 ;
			PARAMS {{"cNfOri", oModDet:GetValue("D2_NFORI")}, {"cSerie", oModDet:GetValue("D2_SERIORI")} ;
					, {"cPessoa", oModel:GetValue("SF2MASTER", "F2_PESSOA")} ;
					, {"cItem", oModDet:GetValue("D2_ITEMORI")}})
			
		//
		HELP(2,"NAOEXISTE",STR0051,STR0052) //"Documento nao encontrado."###"Verifique o numero do documento informado"
		lRet := .F.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Verifição se é o mesmo produto de acordo com o item de origem informado  ³
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SD2->(dbGoto(nRecno))
		If oModel:GetValue("SD2DETAIL","D2_CODPROD") == SD2->D2_CODPROD
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a Funcao Fiscal                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaColsToFis(oModelSD2:aHeader,oModelSD2:aCols,oModelSD2:GetLine(),"MT100",.F.)
			MaFisAlt("IT_RECORI",SD2->(RecNo()),oModelSD2:GetLine())
		Else 
			HELP(2,"NAOEXISTE",STR0051,STR0052) //"Documento nao encontrado."###"Verifique o numero do documento informado"
			lRet := .F.			
		EndIf
	EndIf
ElseIf oModel:GetValue("SF2MASTER","F2_TIPO") $ "1|2|4" .And. Empty(oModel:GetValue("SD2DETAIL","D2_ORINFE"))

	IF 	(oModel:GetValue("SF2MASTER","F2_TIPO") $ "1|4".And. ;
		(SF4TIPOD(oModel:GetValue("SD2DETAIL","D2_NFORI")) == "D")) .Or.;
		(oModel:GetValue("SF2MASTER","F2_TIPO") == "2") 
		dbSelectArea("SD1")
		dbSetOrder(1)

		If !SMSeek(	xFilial("SD1")+oModel:GetValue("SD2DETAIL","D2_NFORI")+oModel:GetValue("SD2DETAIL","D2_SERIORI")+;
					oModel:GetValue("SF2MASTER","F2_PESSOA")+cTipoOr+oModel:GetValue("SD2DETAIL","D2_ITEMORI"))
			HELP(2,"NAOEXISTE",STR0051,STR0052) //"Documento nao encontrado."###"Verifique o numero do documento informado"
			lRet := .F.
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//Verifição se é o mesmo produto de acordo com o item de origem informado  ³
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oModel:GetValue("SD2DETAIL","D2_CODPROD")  == SD1->D1_CODPROD
				MaFisIniLoad(oModelSD2:GetLine())
				MaFisLoad("IT_NFORI",SD1->D1_DOC,oModelSD2:GetLine())
				MaFisLoad("IT_SERORI",SD1->D1_SERIE,oModelSD2:GetLine())
				MaFisLoad("IT_RECORI",SD1->(RecNo()),oModelSD2:GetLine())
				MaFisEndLoad(oModelSD2:GetLine())
			Else
				HELP(2,"NAOEXISTE",STR0051,STR0052) //"Documento nao encontrado."###"Verifique o numero do documento informado"
				lRet := .F.
			EndIf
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
±±³Fun‡„o    ³M4M030Orig³ Autor ³ Edson Maricate        ³ Data ³07.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Interface de visualizacao dos documentos de entrada/saida    ³±±
±±³          ³para devolucao / complemento de preco                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Daniel Matos ³16/05/08³      ³ Melhoria na sincronização da tela de    ³±±
±±³              ³        ³      ³ Origem com a aCols do Documento de Saída³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M030Orig(oView, lValidCall, cDocPar, cSeriePar, cItemPar)
Local nSavQual
Local oModel    := If(lValidCall == Nil .Or. !lValidCall,oView:GetModel(),FwModelActive())
Local aList		:= {}
Local aAuxRec	:= {}
Local aArea     := GetArea()
Local nOpca		:= 0
Local cPessoa	:= oModel:GetValue("SF2MASTER", "F2_PESSOA")
Local oModelSD2 := oModel:GetModel("SD2DETAIL")
Local oModelFIN := oModel:GetModel("SF2FINANC") // Financeiro
Local oModelSEA := oModel:GetModel("SEADETAIL") // Vencimentos
Local cProduto	:= ""
Local cItem     := "00"
Local nX		:= 0
Local nItem     := 0
Local nSalNF	:= 0
Local nTmItem   := FieldDic("D2_ITEM",SD_FSIZE,"SD2")//Tamanho do campo D2_ITEM
Local lGeraList :=.T.
Local oOk       := LoadBitmap( GetResources(), "LBOK")
Local oNo       := LoadBitmap( GetResources(), "LBNO")
Local aParam    := {}
Local cSerie    := Space(Len(SF2->F2_SERIE))
Local cNFDe     := Space(Len(SF2->F2_DOC))
Local cNFAte    := Space(Len(SF2->F2_DOC))
Local cNomPerg  := FunName()+xFilial("SF2")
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
Endif

If lValidCall .Or. ParamBox(aParam,"Selecionar Documentos",,,,,,,,cNomPerg,.T.,.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Salva os parametros.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lValidCall
		ParamSave(cNomPerg,aParam,"1")
	Endif	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transfere os valores escolhidos nos paramentros para as       ³
	//³variaveis usadas no programa.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lValidCall
		cSerie := cSeriePar 
		cNFDe  := cDocPar
		cNFAte := cDocPar
		bFirst	:= { || DbSelectArea("SD1"),;
						SD1->(dbSetOrder(1)),;
						SD1->(SMSeek(xFilial("SD1")+cNFDe+cSerie+oModel:GetValue("SF2MASTER", "F2_PESSOA"))) }
						
		bWhile := { || ! SD1->( Eof()) .And. SD1->D1_DOC == cNFDe .And. SD1->D1_SERIE == cSerie .And. cPessoa == SD1->D1_PESSOA .And. SD1->D1_FILIAL == xFilial("SD1") }	
	Else
		bFirst	:= { || DbSelectArea("SD1"),;
						SD1->(dbSetOrder(7)),;
						SD1->(SMSeek(xFilial("SD1")+oModel:GetValue("SF2MASTER", "F2_PESSOA"))) }
		bWhile := { || ! SD1->(Eof()) .And. cPessoa == SD1->D1_PESSOA .And. SD1->D1_FILIAL == xFilial("SD1") }
		
		cSerie := ParamLoad(cNomPerg,aParam,01,aParam[01][03]) 
		cNFDe  := ParamLoad(cNomPerg,aParam,02,aParam[02][03])
		cNFAte := ParamLoad(cNomPerg,aParam,03,aParam[03][03])
	Endif
	
	cProduto	:= oModelSD2:GetValue("D2_CODPROD")
	
	If oModel:GetValue("SF2MASTER", "F2_TIPO") $ "1|2"
		If 	!Empty(oModel:GetValue("SF2MASTER", "F2_TIPO")) .And.;
			!Empty(oModel:GetValue("SF2MASTER", "F2_PESSOA")) .And. !Empty(oModel:GetValue("SF2MASTER", "F2_EMISSAO")) .And.;
			!Empty(oModel:GetValue("SF2MASTER", "F2_TABELA"))
			If MaFisFound("NF")
				
				// Posiciona no primeiro registro
				Eval(bFirst) 
				
				While Eval(bWhile)
					If 	SD1->D1_SERIE == cSerie .and. ;
						SD1->D1_DOC >= cNFDe .and. SD1->D1_DOC <= cNFAte .And.;
						(!lValidCall .Or. SD1->D1_ITEM == cItemPar)
						
						If (oModel:GetValue("SF2MASTER", "F2_TIPO") $ "1") .And. !Posicione("SF1",1,SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO,"F1_STATUS")$"2"
							nSalNF	:= SD1->D1_QUANT-SD1->D1_QTDDEV
							If nSalNF > 0
							
								For nx := 1 to oModelSD2:GetQtdLine()
									oModelSD2:GoLine(nx)
									If  oModelSD2:GetValue("D2_NFORI")   == SD1->D1_DOC .And. ;
									    oModelSD2:GetValue("D2_SERIORI") == SD1->D1_SERIE .And. ;
		   							    oModelSD2:GetValue("D2_ITEMORI") == SD1->D1_ITEM .And. ;
										!oModelSD2:IsDeleted()
										nSalNF -= oModelSD2:GetValue("D2_QUANT")
									EndIf
								Next nx
							
								If nSalNF > 0 .And. SD1->D1_TIPO =="1" .AND. SF4TIPOD(SD1->D1_TES)!="D"
									aAdd(aList,{lValidCall,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_ITEM,SD1->D1_CODPROD,SD1->D1_EMISSAO,TransForm(nSalNF,PesqPict("SD1","D1_QUANT")),Transform(SD1->D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),SD1->D1_LOTE,SD1->D1_DTFABRI,SD1->D1_DTVALID})
									aAdd(aAuxRec,{SD1->(RecNo()),nSalNF})
								EndIf
							EndIf
						ElseIf (oModel:GetValue("SF2MASTER", "F2_TIPO") $ "2") .And. !Posicione("SF1",1,SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO,"F1_STATUS")$"2"
							nSalNF	:= SD1->D1_QUANT-SD1->D1_QTDDEV
							
							For nx := 1 to oModelSD2:GetQtdLine()
								oModelSD2:GoLine(nx)
								If  oModelSD2:GetValue("D2_NFORI")   == SD1->D1_DOC .And. ;
								    oModelSD2:GetValue("D2_SERIORI") == SD1->D1_SERIE .And. ;
		   						    oModelSD2:GetValue("D2_ITEMORI") == SD1->D1_ITEM .And. ;
									!oModelSD2:IsDeleted()
									nSalNF -= oModelSD2:GetValue("D2_QUANT")
								EndIf
							Next nx
							If nSalNF > 0 .And. SD1->D1_TIPO == "1" .AND. SF4TIPOD(SD1->D1_TES)!="D"
								aAdd(aList,{lValidCall,D1_DOC,D1_SERIE,D1_ITEM,D1_CODPROD,D1_EMISSAO,TransForm(nSalNF,PesqPict("SD1","D1_QUANT")),Transform(D1_PRCUNI,PesqPict("SD1","D1_PRCUNI")),D1_LOTE,SD1->D1_DTFABRI,D1_DTVALID})
								aAdd(aAuxRec,{SD1->(RecNo()),nSalNF})
							EndIf
						EndIf
					EndIf
					SD1->(dbSkip())
				End
				
				If !Empty(aList)
					// Monta tela para seleção dos documentos origens, quando a chamada não for pelo Valid do Item do documento de origem 
					If ! lValidCall
						DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0053 PIXEL //"Selecione o Documento de Entrada"
							
						@ 15,190 CHECKBOX oTodos VAR lTodas PROMPT "Inverter Seleção" SIZE 53,8 PIXEL ;
						ON CHANGE {|| nCount := 0 ,aEval(aList,{|x| nCount++, Marca(aList,nCount,oBrw)  }),oBrw:Refresh() } //"Selecionar Todas"
						
						@ 29,3 LISTBOX oBrw Fields HEADER "",STR0054,STR0033,STR0055,STR0056,STR0057,STR0058,STR0059,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
						SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw) ) PIXEL
						oBrw:SetArray( aList )
						oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
						
						If !Empty(cProduto)
							@ 15  ,4   SAY STR0056 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
							@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
						Else
							@ 15  ,4   SAY STR0053 Of oDlg PIXEL SIZE 120 ,9
						EndIf
						ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||nOpca:=0,oDlg:End()})
					Else
						nOpca:=1	
					Endif	
				Else
					lRet := .F.
					HELP(2,"NAODEV",STR0060,STR0061) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
				EndIf
			Else
				lRet := .F.
				HELP(2,"NAODEV",STR0060,STR0061) //"Nao existem documentos de saida para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
			EndIf
			
			If nOpca <> 0
				// Adiciona os itens selecionados no Grid
				lRet := aAddItens(aList, aAuxRec, "1", oModel)
			EndIf
		Else
			lRet := .F.
			HELP(2,"CABOK",STR0062,STR0063) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		EndIf
	ElseIf oModel:GetValue("SF2MASTER", "F2_TIPO") $ "3|6|7"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nota de complemento de precos ou impostos          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		If MaFisFound("NF")
			If lValidCall
				bFirst	:= { || dbSelectArea("SD2"),;
								dbSetOrder(1),;
								SD2->(SMSeek(xFilial("SD2")+cNFDe+cSerie+oModel:GetValue("SF2MASTER", "F2_PESSOA"))) }
						
				bWhile := { || ! SD2->(Eof()) .And. SD2->D2_DOC == cNFDe .And. SD2->D2_SERIE == cSerie .And. cPessoa == SD2->D2_PESSOA .And. SD2->D2_FILIAL == xFilial("SD2") }
			Else
				bFirst := { ||	dbSelectArea("SD2"),;
								dbSetOrder(4),;
								SMSeek(xFilial("SD2")+oModel:GetValue("SF2MASTER", "F2_PESSOA")) }
				bWhile := { || ! SD2->( Eof() ) .And. cPessoa==SD2->D2_PESSOA .And. SD2->D2_FILIAL == xFilial("SD2") }
			Endif
			
			// Posiciona no primeiro registro
			Eval(bFirst) 
			
			While Eval(bWhile)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Carrega apenas as notas que nao sejam complementos ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If 	SD2->D2_SERIE == cSerie .and. ;
					SD2->D2_DOC >= cNFDe .and. SD2->D2_DOC <= cNFAte .and.;
					(!lValidCall .Or. SD2->D2_ITEM == cItemPar) .And. ;
					!( SD2->D2_TIPO $ "3|6|7" )
					lGeraList:=.T.
					For nx := 1 to oModelSD2:GetQtdLine()
						oModelSD2:GoLine(nx)
						If  oModelSD2:GetValue("D2_CODPROD") == SD2->D2_CODPROD .And. ;
						    oModelSD2:GetValue("D2_NFORI")   == SD2->D2_DOC .And. ;
						    oModelSD2:GetValue("D2_SERIORI") == SD2->D2_SERIE .And.;
						    oModelSD2:GetValue("D2_ITEMORI") == SD2->D2_ITEM .And. ;
							!oModelSD2:IsDeleted()
							lGeraList:=.F.
						EndIf
					Next
					If lGeraList .And. SD2->D2_TIPO $ "1|2|4" 
						aAdd(aList,{lValidCall,D2_DOC,D2_SERIE,D2_ITEM,D2_CODPROD,D2_EMISSAO,TransForm(D2_QUANT,PesqPict("SD2","D2_QUANT")),Transform(D2_PRCUNI,PesqPict("SD2","D2_PRCUNI")),SD2->D2_LOTE,SD2->D2_DTFABRI,SD2->D2_DTVALID})
						aAdd(aAuxRec,SD2->(RecNo()))
					EndIf
				EndIf
		
				SD2->( dbSkip() )
			EndDo
			
			If !Empty(aList)
				If !lValidCall
					DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0064 PIXEL   //"Selecione o Documento de Saida"
					@ 29,3 LISTBOX oBrw Fields HEADER "",STR0054,STR0033,STR0055,STR0056,STR0057,STR0058,STR0059,"Lote","Fabricação","Validade"; //"Documento"###"Serie"###"Item"###"Produto"###"Emissao"###"Quantidade"###"Vlr.Unitario"
					SIZE 245,82 ON DBLCLICK (Marca(aList,oBrw:nAt,oBrw) ) PIXEL
					oBrw:SetArray( aList )
					oBrw:bLine := { || { If(aList[ oBrw:nAT,1 ],oOk,oNo) ,aList[ oBrw:nAT,2 ],aList[ oBrw:nAT,3 ],aList[ oBrw:nAT,4 ],aList[ oBrw:nAT,5 ],aList[ oBrw:nAT,6 ],aList[ oBrw:nAT,7 ],aList[ oBrw:nAT,8 ],aList[ oBrw:nAT,9 ],aList[ oBrw:nAT,10 ],aList[ oBrw:nAT,11 ] } }
					
					If !Empty(cProduto)
						@ 15  ,4   SAY STR0056 Of oDlg PIXEL SIZE 47 ,9 //"Produto"
						@ 14  ,30  MSGET cProduto PICTURE PesqPict('SB1','B1_COD') When .F. Of oDlg PIXEL SIZE 80,9
					Else
						@ 15  ,4   SAY STR0064 Of oDlg PIXEL SIZE 120 ,9
					EndIf
					ACTIVATE MSDIALOG oDlg Valid VldDocComp(aList) ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||nOpca:=0,oDlg:End()})
				Else
					nOpca:=1
				Endif	
			Else
				lRet := .F.
				HELP(2,"NAODEV",STR0066,STR0061) //"Nao existem documentos de entrada disponiveis para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
			EndIf
			
			If nOpca <> 0		
				// Adiciona os itens selecionados no Grid
				lRet := aAddItens(aList, aAuxRec, "2", oModel)
			EndIf
		Else
			lRet := .F.
			HELP(2,"CABOK",STR0062,STR0063) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		EndIf
	Else
		lRet := .F.
		HELP(2,"TIPONF",STR0067,"")  //"Esta opcao so podera ser utilizada nos Documentos de Devolucao de Saida."
	EndIf
EndIf
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldDocCOmp
Impede a inserção de 2 itens simultaneos ao selecionar "ORIGEM" em
documentos de saída.
@author Felipe Leno
@since 18/09/2012
/*/
//-------------------------------------------------------------------
Static Function VldDocComp(aList)
Local nCount	:=0            
Local nX		:= 0
Local lRet		:= .T.

//Complemento de preço,ICMS e IPI
If M->F2_TIPO $ ("3|6|7")               
	For nX:=1 to len(aList)
		If aList[nX][1]==.T.
			nCount++	
		Endif	
	next nX  
	If nCount > 1
	   lRet:=.F.  
	   HELP(2,"DOCCOMP",STR0178,STR0179)//"Documento de complemento"#"Selecione somente um item."
	Endif	
EndIf      


Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M030TudOk³ Autor ³ Edson Maricate       ³ Data ³20-02-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se todos os dados da NF estao preenchidos correta- ³±±
±±³          ³mente.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M030TudOk(lInclui)
Local lTes1 := .F.
Local lTes2 := .F.
Local cTes
Local cChvNFDev
Local lCondNat := .T.
Local lRet := .T.
Local nX
Local nCtd, nPos, nQtdDev, nCount
Local aAuxDev := {}
Local nTotParc := 0
Local lVlrZero := .F.
Local nBaseDup := 0
Local nBaseConv := 0
Local nValTotal := 0
Local nValLim := 0
Local aAreaSF2  := {}
Local nComPrd		:= 0 
Local lUseComPrd	:= .F.

// se for NAO exclusao, deve validar as TES, condicao de pagamento
// valores das duplicatas, itens e cheques
If oGetDados:nMode != 5  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consiste se a chave já existe.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If !(oGetDados:nMode == 8) //cancelamento
		aAreaSF2 := GetArea()
		DbSelectArea("SF2")
		SF2->(DbSetOrder(3))
		If SF2->(SMSeek(xFilial("SF2")+M->F2_TIPO+M->F2_DOC+M->F2_SERIE+M->F2_PESSOA))
			HELP(2,"JAGRAVADO",STR0130,STR0131) //"Já existe registro com esta informação"###"Troque a chave principal deste registro."
			RestArea(aAreaSF2)
			Return .F.
		Endif
	Endif  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar se algum item TES gera Duplicata para ³
	//³Validar  Campos Condicao Pagto e Natureza       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	For nCtd := 1 to Len(oGetDados:aCols)
		If ! oGetDados:aCols[nCtd][Len(oGetDados:aCols[nCtd])]
			cTes := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_TES"})]
			If SF4->(SMSeek(xFilial("SF4")+cTes)) .And. SF4->F4_DUPLIC == "1"
				lCondNat := .T.
				Exit
			Else
				lCondNat := .F.
			Endif
		EndIf
	Next

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se caso tenha informado um Vendedor, ³
	//³ Usuário(a) deverá informa um percentual       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCtd := 1 to Len(oGetDados:aCols)
		If ! oGetDados:aCols[nCtd][Len(oGetDados:aCols[nCtd])]		
			nComPrd := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_COMISS"})]
			If nComPrd > 0 .And. !lUseComPrd
				lUseComPrd := .T.
			EndIf
		EndIf
	Next

	If (!Empty(M->F2_VEND1) .And. M->F2_COMIS1 = 0) .Or.;
		(!Empty(M->F2_VEND2) .And. M->F2_COMIS2 = 0) .Or.;
		(!Empty(M->F2_VEND3) .And. M->F2_COMIS3 = 0)	
		If M->F2_COMCLI == 0 .And. !lUseComPrd
			HELP(2,"COMISSAO", STR0126, STR0127)
			lRet := .F.
		EndIf
	EndIf	

	If lCondNat
		// se TES Gera Duplicata Campos Cond./Natureza sao Obrigatorio
		//Base de calculo das duplicatas geradas no financeiro
		nBaseDup := Round(MaFisRet(,"NF_BASEDUP"), 2)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a condicao de pagamento.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( nBaseDup > 0 .And. Empty(cCondicao) ).And. !( M->F2_TIPO $ "2|7" )
			HELP(2,"CONDPAG",STR0068,STR0069)  //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Titulos a Receber."
			oFolder:nOption := 4
			lRet := .F.
		EndIf
		
		If Empty(cCodCat) .And. M->F2_TIPO <> "2"
			HELP(2,"NATUREZ",STR0091,STR0092)  //"Categoria obrigatória."###"Selecione uma categoria."
			oFolder:nOption := 4
			lRet := .F.
		EndIf
		
		//
		// verifica se o total das parcelas condiz com o valor do documento
		//
		
//		For nX := 1 to Len(aDupl)
//			nTotParc += aDupl[nX][5]
//		Next
		
		aEval( aDupl,{|aParcela| Iif( aParcela[5] <= 0 .AND. ! lVlrZero ,lVlrZero := .T., );
		,nTotParc += aParcela[5] } )
		
		// converte de moeda 1(corrente) para moeda selecionada.
		nBaseConv := xMoeda(nBaseDup,1,val(cMoedaCor),M->F2_EMISSAO)
		
		// se o valor da base das duplicatas for maior q zero e a convertida
		// nao for, nao encontrou o fator de conversao da moeda.
		If nBaseConv <= 0 .AND. nBaseDup > 0
			HELP(2,"VLRDUPL",STR0099,STR0100) //"Não existe cotação para a moeda selecionada."## "Verifique se existe cotação para a moeda selecionada."
			oFolder:nOption := 4
			lRet := .F.
		ElseIf ( nBaseConv > 0 .AND. lVlrZero ) .And. M->F2_TIPO <> "2"
			If SuperGetMV("MV_TPRETPC") == 1
				HELP(2,"VLRDUPL",STR0098,STR0097) //"Não pode existir duplicata(s) sem valor."## "Verifique o(s) valor(es) da(s) duplicata(s)."
			Else
				HELP(2,"VLRDUPL",STR0098,STR0191) //"Não pode existir duplicata(s) sem valor."## "Verifique o(s) valor(es) da(s) duplicata(s)."
			EndIf
			oFolder:nOption := 4
			lRet := .F.
		ElseIf (nBaseConv > 0 .AND. nTotParc <> nBaseConv ) .And. M->F2_TIPO <> "2" .And. Empty(M->F2_CUPOM)
			HELP(2,"VLRDUPL",STR0096+ transform(nTotParc-nBaseConv,"@E 99,999,999,999.99"),STR0097) //"A soma dos valores das duplicatas difere do total da nota em " ## "Verifique o(s) valor(es) da(s) duplicata(s)."
			oFolder:nOption := 4
			lRet := .F.
		Endif
	EndIf
	
	If cPaisLoc == "ARG" .And. lInclui //Validacao se o tipo de cliente corresponde a serie da NF
		lRet  := M4M030ValSer(Trim(M->F2_SERIE),M->F2_PESSOA)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o cliente possui Limite de Credito. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  
	If !(oGetDados:nMode == 8) //cancelamento
		If POSICIONE("SA1",1,M->F2_PESSOA,"A1_CREDITO") == "S" .And. !FVerAVista(cCondicao)
			nValTotal := M010CalcCR(M->F2_PESSOA)  //Calcula Valor Total - Contas a Receber
			nValTotal += M010CalcPV(M->F2_PESSOA)	 //Calcula Valor Total - PV
			//nValTotal += nTotParc
			If nValTotal > POSICIONE("SA1",1,M->F2_PESSOA,"A1_LIMCRED") //limite > valor em aberto + nota
				nValLim := POSICIONE("SA1",1,M->F2_PESSOA,"A1_LIMCRED")
				If MsgYesNo(STR0115+AllTrim(Transform(nValLim,"@E 99,999,999,999.99"))+STR0116+;
					AllTrim(Transform(nValTotal,"@E 99,999,999,999.99"))+". Deseja continua com o faturamento?")
					lRet := .T.
				Else
					lRet := .F.
					Help(2,"CREDITO","Pedido não será faturado")
				EndIf
			Endif
		EndIf
	Endif
EndIf

If lRet
	lRet := .F.
	nX   := 1
	While !lRet .And. nX <= len(oGetDados:aCols)
		If !oGetDados:aCols[nX][Len(oGetDados:aCols[nX])]
			lRet  := .T.
		EndIf
		nX++
	End

	If !lRet
		HELP(2,"NOITENS",STR0085,STR0086)	 //"Não é possível gravar uma nota fiscal sem itens."###"Selecione pelo menos um produto para efetuar a venda."
	EndIf
	
	If lRet .And. (oGetDados:nMode == 3 .Or. oGetDados:nMode == 4 )// so incl/alteracao
		For nCtd := 1 to Len(oGetDados:aCols)
			
			cChvNFDev := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_NFORI"})]
			If ! Empty(cChvNFDev) .And.!oGetDados:aCols[nCtd][Len(oGetDados:aCols[nCtd])]
				cChvNFDev += oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_SERIORI"})]
				cChvNFDev += M->F2_PESSOA
				cChvNFDev += "1"
				cChvNFDev += oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_ITEMORI"})]
				nQtdDev   := oGetDados:aCols[nCtd][aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="D2_QUANT"})]
				nPos := Ascan(aAuxDev,{|x| x[1]== cChvNFDev})
				If nPos > 0
					aAuxDev[nPos,2] += nQtdDev
				Else
					AADD(aAuxDev,{ cChvNFDev, nQtdDev })
				EndIf
			EndIf
		Next
		
		For nCtd := 1 TO Len(aAuxDev)
			SD1->(dbSetOrder(1))
			If SD1->(SMSeek(xFilial("SD1")+aAuxDev[nCtd,1]))// cChvNFDev
				If SD1->(D1_QUANT-D1_QTDDEV) < aAuxDev[nCtd,2]
					Aviso(STR0089+SD1->D1_DOC+"/"+SD1->D1_SERIE+" - "+SD1->D1_ITEM,STR0090,{'Ok'},2)
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next
	EndIf
	
EndIf                    

If lRet
	lRet:=SmVldTabPrc(M->F2_TABELA,cCondicao)	
EndIf	

If lRet
	// Verificar se documento é um RPS e exigir ou nao o preenchimento do campo codigo de municipio de prestação
	If Alltrim(M->F2_ESPECIE) == "RPS"
		If Empty(M->F2_MUNPRES) .Or. Empty(M->F2_DESCMUN) 
			If lRPS
				HELP(2,STR0140,STR0141,STR0142) //"Atenção"###""Existem pedidos com Munípio de Prestação diferentes"###"Favor preencher os campos código e Descrição do Munípio de Prestação"
				lRet := .F.
    	    Endif
	   Endif
	Endif
Endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M030SelR³ Autor ³ Julio Cesar           ³ Data ³08.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela de importacao de Remito de Saida por Item.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M4M030SelRem(oGetDados)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030SelRem(oGetDados)
Local cSeek
Local n				:= oGetDados:nAT
Local nOpca 		:= 0
Local aArea			:= GetArea()
Local aAreaSF2		:= SF2->(GetArea())
Local aAreaSD2		:= SD2->(GetArea())
Local nFreeQt		:= 0
Local aArrSldo		:= {}
Local aArrayF2		:= {}
Local aRegSD2       := {"","","",""}
Local nPosPRD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_CODPROD" })
Local nPosPRE		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_REMITO" })
Local nPosPSE		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_SERIREM" })
Local nPosITM		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_ITEMREM" })
Local nPosQTD		:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_QUANT" })
Local nSavQual
Local aCab, aNew, nAuxNew
Local lRet103Vpc    := .T.
Local lSaldo        := .F.
Local cNomeDoc      := FieldDic("D2_REMITO",SD_FTITLE,"SD2")
Local oQual
Local oDlg
Local nAuxCNT 		:= 0

If MaFisFound('NF')
	dbSelectArea("SF2")
	dbSetOrder(4)

	If SMSeek(xFilial("SF2")+"4"+M->F2_PESSOA)
		dbSelectArea("SD2")
		dbSetOrder(5)
		cSeek := "4"+SF2->F2_PESSOA
		SMSeek(xFilial("SD2")+cSeek)
		
		If !Eof()
			cCond := "'4'+D2_PESSOA"
			AAdd( aArrSldo,{})
			SF2->(dbSetOrder(1))
			While !Eof() .And. cSeek == &(cCond) .And. SD2->D2_FILIAL == xFilial("SF2")
				nFreeQT := 0
				For nAuxCNT := 1 To Len( oGetDados:aCols )
					If	(oGetDados:aCols[ nAuxCNT,nPosPRD ] == D2_CODPROD) .And. ;
						(oGetDados:aCols[ nAuxCNT,nPosPRE ] == D2_DOC)     .And. ;
						(oGetDados:aCols[ nAuxCNT,nPosPSE ] == D2_SERIE)   .And. ;
						(oGetDados:aCols[ nAuxCNT,nPosITM ] == D2_ITEM)
						nFreeQT += oGetDados:aCols[ nAuxCNT,nPosQTD ]
					EndIf
				Next
				
				If ((nFreeQT := (D2_QUANT-(D2_QTDCLAS+nFreeQT))) > 0)
					SB1->(dbSetOrder(1))
					SB1->(SMSeek(xFilial("SB1")+SD2->D2_CODPROD))
					
					SA1->(dbSetOrder(1))
					SA1->(SMSeek(xFilial("SA1")+SF2->F2_PESSOA))
					
					SE6->(dbSetOrder(1))
					SE6->(SMSeek(xFilial("SE6")+SF2->F2_COND))
					AAdd( aArrSldo[Len(aArrSldo)],{nFreeQT,RecNo()} )
					lSaldo := .T.
				EndIf

				aRegSD2[1] := SD2->D2_DOC
				aRegSD2[2] := SD2->D2_SERIE
				aRegSD2[3] := SD2->D2_PESSOA
				aRegSD2[4] := SD2->D2_TIPO
				dbSkip()

				If (aRegSD2[1]+aRegSD2[2]+aRegSD2[3]+aRegSD2[4] <> ;
					SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO) .and. lSaldo
					
					SF2->(SMSeek(xFilial("SF2")+aRegSD2[1]+aRegSD2[2]+aRegSD2[3]+aRegSD2[4]))
					AAdd( aArrayF2,{	SF2->F2_DOC,;
					SF2->F2_SERIE,;
					SF2->F2_PESSOA,;
					SA1->A1_NOME,;
					Dtoc(SF2->F2_EMISSAO),;
					TransForm(SF2->F2_VALBRUT,PesqPict("SF2","F2_VALBRUT"))})
					AAdd( aArrSldo,{})
					lSaldo := .F.
				EndIf
			End
			
			If !Empty(aArrayF2)
				DEFINE MSDIALOG oDlg FROM 30,20  TO 265,521 TITLE STR0077+cNomeDoc PIXEL //"Selecione o(a)"+cNomeDoc
				
				aCab := {STR0032,STR0033,STR0082,STR0083,STR0057,STR0084} //"Numero"###"Serie"###"Cliente"###"Nome"###"Emissao"###"Valor Bruto"
				
				oQual:=TWBrowse():New( 29,3,245,82,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oQual:SetArray(aArrayF2)
				oQual:bLine := { || aArrayF2[oQual:nAT] }
				
				@ 15  ,4   SAY STR0077+cNomeDoc Of oDlg PIXEL SIZE 120 ,9  //'Selecione o(a)'+cNomeDoc
				
				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oQual:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()})
				
				If nOpca == 1
					dbSelectArea("SD2")
					//"Geracao de itens da nota fiscal"###"Aguarde! Gerando itens da nota fiscal..."
					Processa({|lEnd| M030SD2ToaCols(aArrSldo,nSavQual,@nItem)},STR0087,STR0088)
				EndIf
				Eval(bListRefresh)
				Eval(bDoRefresh)
			Else
				HELP(2,"SCANPED",STR0079+cNomeDoc+STR0080,STR0061) //"Nao ha "+cNomeDoc+"em aberto para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
			EndIf
		Else
			HELP(2,"SCANPED",STR0079+cNomeDoc+STR0080,STR0061) //"Nao ha "+cNomeDoc+"em aberto para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
		EndIf
	Else
		HELP(2,"SCANPED",STR0079+cNomeDoc+STR0080,STR0061) //"Nao ha "+cNomeDoc+"em aberto para esta pessoa/produto"###"Verifique a pessoa e o codigo do produto selecionado."
	EndIf
Else
	HELP(2,"CABOK",STR0062,STR0063) //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
EndIf
RestArea(aAreaSD2)
RestArea(aAreaSF2)
RestArea(aArea)
Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M030SD2ToaCols³ Autor ³ Julio Cesar       ³ Data ³08.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os dados do Remito no item especificado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M030SD2ToaCols(aArrSldo,nSavQual,nItem)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Numero do registro do SD2                           ³±±
±±³          ³ExpN3 : Saldo do Remito                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030SD2ToaCols(aArrSldo,nSavQual,nItem)
Local aArea		:= GetArea()
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local cMoeda    := "1"
Local nPrecoUnit:= 0
Local nPrecoTot := 0
Local nTaxa     := 0
Local cItem     := ""
Local nPosPRE	:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_REMITO" })
Local nPosPSE	:= aScan(oGetDados:aHeader,{|x| Alltrim(x[2]) == "D2_SERIREM" })
Local nI
Local nRecSD2
Local nSalRem
Local nTam      := Len(oGetDados:aHeader)+1
Local ny 		:= 0

Private aHeader := oGetDados:aHeader
Private aCols   := oGetDados:aCols
Private n       := oGetDados:nAT

ProcRegua(Len(aArrSldo[nSavQual]))
For nI := 1 To Len(aArrSldo[nSavQual])
	IncProc()
	nRecSD2  := aArrSldo[nSavQual][nI][2]
	dbGoto(nRecSD2)
	nItem ++
	nSalRem  := aArrSldo[nSavQual][nI][1]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a existencia do item                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cItem := StrZero(nItem,2)

	//Se a ultima linha do aCols estiver deletada, cria outra

	If nItem == Nil .Or. nItem > Len(oGetDados:aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a montagem de uma linha em branco no oGetDados:aCols.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAdd(oGetDados:aCols,Array(nTam))
		For ny := 1 to (nTam-1)
			If Trim(oGetDados:aHeader[ny][2]) == "D2_ITEM"
				oGetDados:aCols[Len(oGetDados:aCols)][ny] := cItem
			ElseIf ( oGetDados:aHeader[ny][10] <> "V")
				oGetDados:aCols[Len(oGetDados:aCols)][ny] := CriaVar("SD2",oGetDados:aHeader[ny][2])
			EndIf
		Next ny
		oGetDados:aCols[Len(oGetDados:aCols)][nTam] := .F.
	ElseIf nItem == Len(oGetDados:aCols)	//Prever quando linha do aCols esta deletada
		If oGetDados:aCols[Len(oGetDados:aCols)][nTam]
			oGetDados:aCols[Len(oGetDados:aCols)][nTam] := .F.
		EndIf
	EndIf
	
	dbSelectArea("SD2")
	dbGoto(nRecSD2)
	
	dbSelectArea("SF2")
	dbSetOrder(3)
	SMSeek(xFilial("SF2")+SD2->D2_TIPO+SD2->D2_DOC+SD2->D2_SERIE)
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	SMSeek(xFilial("SB1")+SD2->D2_CODPROD)
	
	If SD2->(!Eof())
		cCondicao := SF2->F2_COND
		cMoeda    := Str(Max(Val(SF2->F2_MOEDA),1))
		IIf(SF2->F2_TXMOEDA > 0,nTaxa := SF2->F2_TXMOEDA,nTaxa := 0)
		MaFisIniLoad(nItem)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os demais campos da NF                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODPROD"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_CODPROD
		MaFisLoad("IT_PRODUTO",SD2->D2_CODPROD,nItem)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODUM"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_CODUM
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) ==  "D2_REMITO"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_DOC
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_SERIREM"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_SERIE
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ITEMREM"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_ITEM
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_QUANT"})
		oGetDados:aCols[nItem,nCntFor] := nSalRem
		MaFisLoad("IT_QUANT",nSalRem,nItem)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_PRCUNI"})
		nPrecoUnit  := xMoeda(SD2->D2_PRCUNI,Val(cMoeda),Val(M->F2_MOEDA),M->F2_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
		oGetDados:aCols[nItem,nCntFor] := nPrecoUnit
		MaFisLoad("IT_PRCUNI",nPrecoUnit,nItem)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_TOTAL"})
		nPrecoTot  := xMoeda(SD2->D2_TOTAL,Val(cMoeda),Val(M->F2_MOEDA),M->F2_EMISSAO,,IIf(nTaxa>0,nTaxa,0))
		oGetDados:aCols[nItem,nCntFor] := nPrecoTot
		MaFisLoad("IT_VALMERC",nPrecoTot,nItem)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_LOCAL"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_LOCAL
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODUM"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_CODUM
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_TES"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_TES
		MaFisLoad("IT_TES",SD2->D2_TES,nItem)
		MaAvalTes("S",SD2->D2_TES)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CFOP"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_CFOP
		MaFisLoad("IT_CF",SD2->D2_CFOP,nItem)            
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_NFORI"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_NFORI		
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_SERIORI"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_SERIORI
				
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ITEMORI"})
		oGetDados:aCols[nItem,nCntFor] := SD2->D2_ITEMORI			
		
		MaFisEndLoad(nItem)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a Funcao Fiscal                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oGetDados:nAt := nItem
		MaColsToFis(oGetDados:aHeader,oGetDados:aCols,oGetDados:nAt,"MT100",.F.)
		MaFisAlt("IT_RECORI",nRecSD2,oGetDados:nAt)
		oGetDados:oBrowse:Refresh()
	EndIf
Next nI

oGetDados:aAlter := {"D2_PRCUNI","D2_TES","D2_CFOP"}
oGetDados:Refresh()
oGetDados:oBrowse:bDelete := { || M030DelGet(oGetDados,oGetDados:aCols[oGetDados:nAT,nPosPRE],oGetDados:aCols[oGetDados:nAT,nPosPSE])}

RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M030Filt  ³ Autor ³ Julio Cesar           ³ Data ³ 08-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente as faturas    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM4M030                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030Filt()
Return "1"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M030ValS³ Autor ³ Fernando Machima      ³ Data ³ 22-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se o tipo de cliente corresponde a serie da NF(Loc.ARG)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM4M030/SM4M040/SM4M050                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030ValSer(cSerie,cPessoa)
Local lRet       := .T.
Local cSerieCli  := ""

SA1->(DbSetOrder(1))
If SA1->(SMSeek(xFilial("SA1")+cPessoa))
	If SA1->A1_TIPO == "4"  //Exportacao
		cSerieCli  := "E"
	ElseIf SA1->A1_TIPO == "1"  //Responsavel Inscrito
		cSerieCli  := "A"
	Else
		cSerieCli  := "B"  //Consumidor Final, Monotributarista, Resp. Nao Insc., Nao Sujeito, Isento
	EndIf
EndIf

If cSerie != cSerieCli
	If !MsgYesNo(STR0081) //"A serie da Nota fiscal nao corresponde ao tipo do cliente. Confirma a gravacao?"
		lRet  := .F.
	EndIf
EndIf
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M030DelGet³ Autor ³ Julio Cesar           ³ Data ³ 04-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Altera a rotina padrao de delecao das linhas do aCols         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Julio Cesar                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M030DelGet(oGetDados,cNumRem,cSerRem)
Local nI      := 0
Local aHeader := oGetDados:aHeader
Local nPosNum := aScan(aHeader,{|x| Alltrim(x[2]) == "D2_REMITO" })
Local nPosSer := aScan(aHeader,{|x| Alltrim(x[2]) == "D2_SERIREM" })
Local nPosProd:= aScan(aHeader,{|x| Alltrim(x[2]) == "D2_CODPROD" })
Local nLin    := oGetDados:nAT

For nI := 1 To Len(oGetDados:aCols)
	If ((oGetDados:aCols[nI,nPosNum] == cNumRem) .And. (oGetDados:aCols[nI,nPosSer] == cSerRem)) .And.;
		(!Empty(oGetDados:aCols[nI,nPosNum]))
		oGetDados:aCols[nI,Len(aHeader)+1] := !oGetDados:aCols[nI,Len(aHeader)+1]
		MaFisDel(nI,oGetDados:aCols[nI][Len(oGetDados:aCols[nI])])
	EndIf
Next nI

If Empty(oGetDados:aCols[nLin,nPosProd])
	oGetDados:aCols[nLin,Len(aHeader)+1] := !oGetDados:aCols[nLin,Len(aHeader)+1]
EndIf

Eval(bRefresh)
oGetDados:oBrowse:Refresh()
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M030Del ³ Autor ³ Fernando Machima      ³ Data ³29.05.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica a delecao da linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M030Del(o)
Local nLin  := oGetDados:nAT

If lNotDel
	Return .F.
EndIf

If !MaFisFound("IT",nLin)
	MaFisAdd("","",0,0,0,CriaVar("SD2","D2_NFORI"),CriaVar("SD2","D2_SERIORI"),,0,0,0,0,0)
EndIf

MaFisDel(nLin,oGetDados:aCols[nLin][Len(oGetDados:aCols[nLin])])
Eval(bRefresh)       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua o ajuste dos campos referentes ao PESO (F2_PESBRUT e F2_PESLIQ)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CalcPeso(2)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030Imp ºAutor  ³Paulo Carnelossi    º Data ³  18/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao NF Saida a partir do Mbrowse Doc. de Saida        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4030Imp(cAlias,nReg,nOpc)
U_ImprNf( cAlias, SF2->(Recno()) ,MV_PAR05 )
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FPopAcols ºAutor  ³Daniel Matos        º Data ³  25/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preenche a GetDados da NFS                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FPopAcols(cProgram,aCpoSD2,aCpoSC9,lTipFat)
Local nXi:=0, ny:=0 , nZ:=0
Local cPedSDE :=  ""
Local cItPedSDE := ""
Private aHeader:= oGetDados:aHeader
Private aCols:= oGetDados:aCols
Private n:= oGetDados:nAT

DEFAULT cProgram:="SM4M090"
DEFAULT lTipFat := .F.

oGetDados:aCols:={}
oGetDados:Refresh()
oGetDados:SetArray()

MaFisSave()
MaFisEnd()
If !MaFisFound("NF")
	MaFisIni(cCodCli,Iif(cTipNfs$"24","F","C"),cTipo,Nil,aRelImp,,!.F.)
EndIf

n:=0
cXi:="00"
For nXi:=1 To Len(aCpoSD2)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem de uma linha em branco no oGetDados:aCols.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If cProgram=="SM4M090"
		dbSelectArea("SC6")
	Else
		dbSelectArea("SD2")
	EndIf		

	AAdd(aCols,Array(Len(aHeader)+1))

	For ny := 1 To Len(aHeader)
		If Trim(aHeader[ny][2]) == Iif(cProgram=="SM4M090","C6_ITEM","D2_ITEM")
			aCols[Len(aCols)][ny] := cXi:=Soma1(cXi)//StrZero(nXi,2)
		ElseIf ( oGetDados:aHeader[ny][10] <> "V")
			aCols[Len(aCols)][ny] := CriaVar(Iif(cProgram=="SM4M090","SC6","SD2"),aHeader[ny][2])
		EndIf
	Next ny
	
	aCols[Len(aCols)][Len(aHeader)+1] := .F.
		
	n++		
		
	MaFisIniLoad(nXi)

	If cProgram=="SM4M090"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Preenche acols da tela de faturamneto parcial/multiplo.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			

		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_CODPROD"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][1]
		MaFisLoad("IT_PRODUTO",aCpoSD2[nXi][1],nXi)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_CODUM"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][2]
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_QUANT"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][3]
		MaFisLoad("IT_QUANT",aCpoSD2[nXi][3],nXi)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_PRCUNI"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][4]
		MaFisLoad("IT_PRCUNI",aCpoSD2[nXi][4],nXi)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_TOTAL"})
		aCols[nXi,nCntFor] := NoRound(aCpoSD2[nXi][3]*aCpoSD2[nXi][4])
		MaFisLoad("IT_VALMERC",NoRound(aCpoSD2[nXi][3]*aCpoSD2[nXi][4]),nXi)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_LOCAL"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][11]
				
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_TES"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][9]
		MaFisAlt("IT_TES",aCpoSD2[nXi][9],nXi)
		MaFisLoad("IT_TES",aCpoSD2[nXi][9],nXi)
		MaAvalTes("S",aCpoSD2[nXi][9])
        MaFisRef("IT_TES","MT100",aCpoSD2[nXi][9])
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_CFOP"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][10]
		MaFisLoad("IT_CF",aCpoSD2[nXi][10],nXi)
		MaFisRef("IT_CF","MT100",aCpoSD2[nXi][10])

		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_CODCAT"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][6]

		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_NFORI"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][20]

		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_SERIORI"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][21]
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_ITEMORI"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][22]			

		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_IDENTB6"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][23]			
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_LOTE"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][24]			
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_DTVALID"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][25]

		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_DESCRI"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][26]						

		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_DTFABRI"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][33]
		
		MaFisAlt("IT_PERFUN",aCpoSD2[nXi][39],nXi)
		MaFisLoad("IT_PERFUN",aCpoSD2[nXi][39],nXi)
		
		MaFisAlt("IT_FUNRURAL", (aCpoSD2[nXi][39]/100)* NoRound(aCpoSD2[nXi][3]*aCpoSD2[nXi][4]),nXi)
		MaFisLoad("IT_FUNRURAL",(aCpoSD2[nXi][39]/100)* NoRound(aCpoSD2[nXi][3]*aCpoSD2[nXi][4]),nXi)
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_COMISS"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][41]                   
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_SEGUM"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][45]   
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_UNSVEN"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][46]   	
         
  		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_DESCONT"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][38]                
			
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_VALDESC"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][12]

		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_QATU"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][48]
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_PEDCLI"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][50]
		
		nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "C6_ITPEDCL"})
		aCols[nXi,nCntFor] := aCpoSD2[nXi][51]
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Preenche acols da tela de Documento de Saida quando fatura-  ³
		//³ mento posiconado - nesta estrutura o imposto informado no PDV³
		//³ é filemente replicado na NFS.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If !lTipFat
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODPROD"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][2]
			MaFisAlt("IT_PRODUTO",aCpoSD2[nXi][2],nXi)			
			MaFisLoad("IT_PRODUTO",aCpoSD2[nXi][2],nXi)
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODUM"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][3]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_QATU"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][4]
				
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_QUANT"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][5]
			MaFisAlt("IT_QUANT",aCpoSD2[nXi][5],nXi)
			MaFisLoad("IT_QUANT",aCpoSD2[nXi][5],nXi)
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_PRCUNI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][6]
			MaFisAlt("IT_PRCUNI",aCpoSD2[nXi][6],nXi)
			MaFisLoad("IT_PRCUNI",aCpoSD2[nXi][6],nXi)
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_TOTAL"})
			aCols[nXi,nCntFor] := NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6])
			MaFisAlt("IT_VALMERC",NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6]),nXi)
			MaFisLoad("IT_VALMERC",NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6]),nXi)			
								
						
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODCAT"})			
			aCols[nXi,nCntFor] := aCpoSD2[nXi][8]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_TES"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][11]
			MaFisLoad("IT_TES",aCols[nXi,nCntFor],nXi)
			MaAvalTes("S",aCols[nXi,nCntFor])

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALIPI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][9]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALICM"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][10]

		
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_IPI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][14]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_PICM"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][15]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BASEIPI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][16]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BASEICM"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][17]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_LOCAL"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][18]
						    			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CFOP"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][12]
			MaFisLoad("IT_CF",aCpoSD2[nXi][12],nXi)
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ICMSRET"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][21]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BRICMS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][22]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BASEISS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][23]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ALIQISS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][24]
						
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALISS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][25]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALCMP"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][26]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_NFORI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][27]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_SERIORI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][28]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ITEMORI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][29]						
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CLASFIS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][35]			
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_IDENTB6"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][36]												
								                                                                
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_LOTE"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][39]												

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_DTVALID"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][40]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_DTFABRI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][41]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_DESCRI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][42]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BASEIRR"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][43]
	
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ALIQIRR"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][60]
						
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALIRRF"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][44]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BASEINS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][45]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALINS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][46]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BASECSL"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][47]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALCSLL"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][48]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BASECOF"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][49]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ALIQCOF"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][50]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALCOF"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][51]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_BASEPIS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][52]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ALIQPIS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][53]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALPIS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][54] 

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_DESCONT"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][56]                
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALDESC"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][13]    

			MaFisAlt("IT_PERFUN",aCpoSD2[nXi][58],nXi)
			MaFisLoad("IT_PERFUN",aCpoSD2[nXi][58],nXi)
			
			MaFisAlt("IT_FUNRURAL", (aCpoSD2[nXi][58]/100)* NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6]),nXi)
			MaFisLoad("IT_FUNRURAL",(aCpoSD2[nXi][58]/100)* NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6]),nXi)
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_COMISS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][61]        
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_SEGUM"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][62]               
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_UNSVEN"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][63]    

		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Preenche acols da tela de Documento de Saida quando fatura-  ³
			//³ mento parcial/múltiplo - nesta estrutura os impostos serão   ³
			//³ recalculados.                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODPROD"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][2]
			MaFisAlt("IT_PRODUTO",aCpoSD2[nXi][2],nXi)			
			MaFisLoad("IT_PRODUTO",aCpoSD2[nXi][2],nXi)
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODUM"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][3]

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_QATU"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][4]
				
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_QUANT"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][5]
			MaFisAlt("IT_QUANT",aCpoSD2[nXi][5],nXi)
			MaFisLoad("IT_QUANT",aCpoSD2[nXi][5],nXi)
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_PRCUNI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][6]
			MaFisAlt("IT_PRCUNI",aCpoSD2[nXi][6],nXi)
			MaFisLoad("IT_PRCUNI",aCpoSD2[nXi][6],nXi)
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_TOTAL"})
			aCols[nXi,nCntFor] := NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6])
			MaFisAlt("IT_VALMERC",NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6]),nXi)
			MaFisLoad("IT_VALMERC",NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6]),nXi)			
						
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CODCAT"})			
			aCols[nXi,nCntFor] := aCpoSD2[nXi][8]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_TES"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][11]
			MaFisAlt("IT_TES",aCols[nXi,nCntFor],nXi)
			MaFisLoad("IT_TES",aCols[nXi,nCntFor],nXi)
			MaAvalTes("S",aCols[nXi,nCntFor])
	    	MaFisRef("IT_TES","MT100",aCols[nXi,nCntFor])			

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CFOP"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][12]
			MaFisLoad("IT_CF",aCpoSD2[nXi][12],nXi)		    	
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_LOCAL"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][18]				

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_NFORI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][27]				

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_SERIORI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][28]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_ITEMORI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][29]						
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_CLASFIS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][35]			
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_IDENTB6"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][36]												
								                                                                
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_LOTE"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][39]												

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_DTVALID"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][40]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_DTFABRI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][41]
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_DESCRI"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][42]	

			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_DESCONT"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][52]                
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_VALDESC"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][13] 
			
			MaFisAlt("IT_PERFUN", aCpoSD2[nXi][53],nXi)
			MaFisLoad("IT_PERFUN",aCpoSD2[nXi][53],nXi)
				
			MaFisAlt("IT_FUNRURAL", (aCpoSD2[nXi][53]/100)* NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6]),nXi)
			MaFisLoad("IT_FUNRURAL",(aCpoSD2[nXi][53]/100)* NoRound(aCpoSD2[nXi][5]*aCpoSD2[nXi][6]),nXi)
							
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_COMISS"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][55] 
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_SEGUM"})
			aCols[nXi,nCntFor] := aCpoSD2[nXi][58]               
			
			nCntFor := aScan(aHeader,{|x| Trim(x[2]) == "D2_UNSVEN"})
			aCols[nXi,nCntFor] := SMConvUM(aCpoSD2[nXi][2],aCpoSD2[nXi][05],"2")
		EndIf															
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Item possui rateio no pedido.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

		For nZ:=1 To Len(aCpoSC9)
            If aCpoSC9[nZ][1] == aCpoSD2[nXi][19] .And. aCpoSC9[nZ][2] == aCpoSD2[nXi][20] 
				cPedSDE :=  aCpoSD2[nXi][19]  // Numero Pedido 
  				cItPedSDE := aCpoSD2[nXi][20] //  Numero Item no Pedido
  				Exit
            EndIf
		Next nZ

		M4M030ItRa(Val(aCpoSD2[nXi][1]),cPedSDE,cItPedSDE)
	EndIf		
		
	MaFisEndLoad(nXi)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a Funcao Fiscal                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oGetDados:nAt := nXi
	oGetDados:aCols := aCols
	MaColsToFis(oGetDados:aHeader,oGetDados:aCols,oGetDados:nAt,"MT100",.F.)

	oGetDados:oBrowse:Refresh()		

Next nXi
oGetDados:Refresh()
Return Nil
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M4M030RaOk³ Autor ³ Fluvio           	    ³ Data ³ 06/17/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica a possibilidade de se utilizar o rateio    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4M030RaOk()    								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SM4M030													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M030RaOk()

lRetorno := .T.

Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030RateºAutor  ³Fluvio              º Data ³  06/17/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rateio dos itens da NF de Saida. 		                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030Rate(oView)
                                             	
Local cStrChave  := ""
Local oModel     := oView:GetModel()
Local nOperation := oModel:GetOperation()

Private aCols   := {}
Private aHeader := {}
Private N		:= 0
Private aRotina  := MenuDef()

cStrChave  := 	oModel:GetValue("SF2MASTER", "F2_DOC")+"/"+;
				oModel:GetValue("SF2MASTER", "F2_SERIE")+"/"+;
				oModel:GetValue("SF2MASTER", "F2_PESSOA")+"/"+;
				DTOC(oModel:GetValue("SF2MASTER", "F2_EMISSAO"))

aCols   := oModel:GetModel( "SD2DETAIL" ):aCols
aHeader := oModel:GetModel( "SD2DETAIL" ):aHeader
N		:= oModel:GetModel( "SD2DETAIL" ):GetLine()

NfeRatCC(	aHeadSDE,;
			aColsSDE,;
			.T.,;
			,;
			nOperation ==MODEL_OPERATION_VIEW,;
			nOperation,;
			"SM4M030",;
			cStrChave,;
			.T.)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M4M030GrRa³ Autor ³ Fluvio                ³ Data ³ 18/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava o Rateio realizado                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4M030GrRa()     								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SM4M030													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function M4M030GrRa(cCodCat)
Local nxI, nxY, nxW, nxZ, nCont := 0
Local cChave, nChave
Local lAdd       := .F.
Local cChaveSD2  := ""
If Type("aColsSDE") == "U"
	aColsSDE := {}
EndIf
If Type("aHeadSDE") == "U"
	aHeadSDE := {}
EndIf  
dbSelectArea("SD2")
dbSetOrder(1)
SMSeek(SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO))

cChaveSD2 := SD2->(D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO)//Chave utilizada na funcao ReplcRatD2

While !Eof() .And. SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO) ==;
						  SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO)
	nCont := 0					  
	If (nxY	:= aScan(aColsSDE,{|x| x[1] == SD2->D2_ITEM})) > 0
		For nxZ := 1 To Len(aColsSDE[nxY][2])
			If !aColsSDE[nxY][2][nxZ][Len(aHeadSDE)+1]                              				
				lAdd := .T.
				SDE->(DbSetOrder(1))
				RecLock("SDE",.T.)
				nCont += 1
				For nxW := 1 To Len(aHeadSDE)
					If aHeadSDE[nxW][10] <> "V"
						SDE->(FieldPut(FieldPos(aHeadSDE[nxW][2]),aColsSDE[nxY][2][nxZ][nxW]))
					EndIf
				Next nxW
				SDE->DE_FILIAL	:= xFilial("SDE")
				SDE->DE_ORIGEM 	:= "SM4M030"
				SDE->DE_DOC		:= SF2->F2_DOC
				SDE->DE_TIPO	:= SF2->F2_TIPO
				SDE->DE_PESSOA	:= SF2->F2_PESSOA
				SDE->DE_SERIE	:= SF2->F2_SERIE
				SDE->DE_PARCITE	:= SD2->D2_ITEM
				SDE->DE_EMISSAO	:= SF2->F2_EMISSAO
				SDE->DE_CODCAT 	:= cCodCat
				SDE->(FieldPut(FieldPos("DE_CUSTO1"),SD2->D2_TOTAL*(SDE->DE_PERC/100)))
				SDE->DE_ITEM := StrZero(nCont,Len(SDE->DE_ITEM))
				SDE->DE_FILORIG := cFilAnt
				MsUnLock()
			EndIf
		Next nxZ
	EndIf
	
	dbSelectArea("SD2")
	dbSkip()
EndDo

If lAdd
	ReplcRatD2(cChaveSD2,,cCodCat)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030ItRaºAutor  ³Fluvio              º Data ³  07/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o Item possui rateio no pedido de venda.        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM4M030                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030ItRa(nItem,cPedSDE,cItPedSDE)
Local cChaveSDE := ""

dbSelectArea("SC5")
dbSetOrder(1)
SMSeek(xFilial("SC5")+cPedSDE)

dbselectarea ("SC6")
dbsetorder(1)
SMSeek(xFilial("SC6")+SC5->C5_NUM+PadL(SubStr(cItPedSDE,2),2,"0"))//SubStr(cItPedSDE,2))

dbSelectArea("SDE")
dbSetOrder(3)
cChaveSDE := xFilial("SDE")+SC5->C5_NUM+"   "+SC5->C5_PESSOA+"1"+DToS(SC5->C5_EMISSAO)+SC6->C6_ITEM+"SM4M010   "+Iif(Len(Alltrim(xFilial("SC5"))) == 4, xFilial("SC5"), "")
If SMSeek(cChaveSDE) // Na alteracao se encontrou registro na tabela SDE cria registro no aColsSDE
	Aadd(aColsSDE,{StrZero(nItem,2),CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,3)})
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadRateio
Quando visualizando documentos, carrega o rateio
@author Felipe Leno
@since 11/09/2012
/*/
//-------------------------------------------------------------------
Static Function LoadRateio(oModel)
Local cItem		:= ""
Local oModelSD2  := oModel:GetModel("SD2DETAIL")
Local nLine      := oModelSD2:GetLine()
Local nI			:= 0

aColsSDE := {}
SDE->(DBSetOrder(3))
For nI := 1 To oModelSD2:GetQtdLine()
	oModelSD2:GoLine(nI)
	cItem := oModelSD2:GetValue("D2_ITEM")
	cChaveSDE := xFilial("SDE")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO+DToS(SF2->F2_EMISSAO)+cItem+"SM4M030   "+Iif(Len(Alltrim(xFilial("SF2"))) == 4, xFilial("SF2"), "")
	If SDE->(SMSeek(cChaveSDE)) 
		Aadd(aColsSDE,{StrZero(nI,2),CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,3)})
	EndIf
Next
oModelSD2:GoLine( nLine )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030GrE3ºAutor  ³Flúvio              º Data ³  07/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua o geração da comissão do Vendedor na emissão.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030GrE3(cVendedor,nComiss,nPEmiss)

RecLock("SE3",.T.)
SE3->E3_FILIAL	:= xFilial("SE3")
SE3->E3_PESSOA	:= cVendedor
SE3->E3_PORC	:= ((nComiss/100)*nPEmiss)
SE3->E3_NUM 	:= SF2->F2_DOC
SE3->E3_PARCELA	:= ""
SE3->E3_SERIE  	:= SF2->F2_SERIE
SE3->E3_DTCOMIS	:= dDataBase()

If (SuperGetMV("MV_GERCOM") == "1")
	SE3->E3_BASE 	:= SF2->F2_VALBRUT
Else
	SE3->E3_BASE 	:= SF2->F2_VALMERC		
EndIf

SE3->E3_COMISS  := SE3->E3_PORC*SE3->E3_BASE/100
SE3->E3_FILORIG := IIf(Empty(SF2->F2_FILIAL),cFilAnt,SF2->F2_FILIAL)
MsUnlock()
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030DlE3ºAutor  ³Fluvio              º Data ³  09/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui a comissão do Vendedor na emissão.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030DlE3(cVendedor)

DbSelectArea("SE3")
SE3->(dbSetOrder(1))
SMSeek(xFilial("SE3")+cVendedor+SF2->F2_DOC+SF2->F2_SERIE)
While SE3->(!Eof()).And. SF2->F2_DOC == SE3->E3_NUM .And. SF2->F2_SERIE == SE3->E3_SERIE
	RecLock("SE3",.F.,.T.)
	dbDelete()
   	MsUnLock()		    
	SE3->(dbSkip())
EndDo
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030ASF2ºAutor  ³WILSON JORGE TEDOKONº Data ³  21/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza flag das notas que fazem parte da base do PCC     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030ASF2(cNFDocSer)
Local aArea      := GetArea()
Local aAreaSF2   := SF2->( GetArea() )
Local nI         := 0    
Local lFlagNF    := SF2->F2_BASEPIS > 0

DbSelectArea("SF2")
DbSetOrder(1)

If Type("aNFBasRet") <> "U" .And. Len(aNFBasRet) > 0 .And. lFlagNF

	For nI := 1 to Len(aNFBasRet)
		If aNFBasRet[nI][7] // NF considerada na base do pcc
			If SMSeek(xFilial("SF2")+aNFBasRet[nI][2]+aNFBasRet[nI][3])
			
				RecLock("SF2",.F.)
				F2_NFBAPCC := cNFDocSer
				MsUnlock()        
				
				lFlagNF    := .T.
			EndIf
		EndIf
	Next nI
	
EndIf	

If lFlagNF .and. SMSeek(xFilial("SF2")+cNFDocSer)
	RecLock("SF2",.F.)
	F2_NFBAPCC := cNFDocSer
	MsUnlock()        
EndIf

RestArea( aAreaSF2 )
RestArea( aArea )

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030DSF2ºAutor  ³WILSON JORGE TEDOKONº Data ³  21/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui flag das notas que fazem parte da base do PCC       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030DSF2(cNFDocSer)
Local nI         := 0
Local aArea      := GetArea()
Local aAreaSF2   := SF2->( GetArea() )
Local aRecnoSF2  := {}

DbSelectArea("SF2")
DbSetOrder(7)

If SMSeek(xFilial("SF2")+cNFDocSer)

	While !Eof() .and. F2_FILIAL+F2_NFBAPCC == xFilial("SF2")+cNFDocSer
	    aAdd(aRecnoSF2, SF2->( Recno()))
		DbSkip()
	EndDo

	For nI := 1 to Len(aRecnoSF2)
		SF2->( DbGoto(aRecnoSF2[nI]))
		RecLock("SF2",.F.)
		F2_NFBAPCC := ""
		MsUnlock()
	Next nI
	
EndIf

RestArea( aAreaSF2 )
RestArea( aArea )
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030AIR ºAutor  ³WILSON JORGE TEDOKONº Data ³  21/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza flag das notas que fazem parte do valor do IRRF   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030AIR(cNFDocSer)
Local aArea      := GetArea()
Local aAreaSF2   := SF2->( GetArea() )
Local nI         := 0    
Local lFlagNF    := SF2->F2_IRRF > 0

DbSelectArea("SF2")
DbSetOrder(1)

If Type("aNFVRetIR") <> "U" .And. Len(aNFVRetIR) > 0

	For nI := 1 to Len(aNFVRetIR)
		If aNFVRetIR[nI][5] // NF considerada na base do pcc
			If SMSeek(xFilial("SF2")+aNFVRetIR[nI][2]+aNFVRetIR[nI][3])
				RecLock("SF2",.F.)
				F2_NFRETIR := cNFDocSer
				MsUnlock()        
				
				lFlagNF    := .T.
			EndIf
		EndIf
	Next nI
	
EndIf	

If lFlagNF .and. SMSeek(xFilial("SF2")+cNFDocSer)
	RecLock("SF2",.F.)
	F2_NFRETIR := cNFDocSer
	MsUnlock()        
EndIf

RestArea( aAreaSF2 )
RestArea( aArea )
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030DIR  ºAutor  ³WILSON JORGE TEDOKONº Data ³  21/12/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui flag das notas que fazem parte do valor do IRRF     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030DIR(cNFDocSer)
Local nI         := 0
Local aArea      := GetArea()
Local aAreaSF2   := SF2->( GetArea() )
Local aRecnoSF2  := {}

DbSelectArea("SF2")
DbSetOrder(8)

If SMSeek(xFilial("SF2")+cNFDocSer)

	While !Eof() .and. F2_FILIAL+F2_NFRETIR == xFilial("SF2")+cNFDocSer
	    aAdd(aRecnoSF2, SF2->( Recno()))
		DbSkip()
	EndDo

	For nI := 1 to Len(aRecnoSF2)
		SF2->( DbGoto(aRecnoSF2[nI]))
		RecLock("SF2",.F.)
		F2_NFRETIR := ""
		MsUnlock()        
	Next nI
EndIf

RestArea( aAreaSF2 )
RestArea( aArea )

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetNFPCC  ºAutor  ³WILSON JORGE TEDOKONº Data ³  21/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna as  notas fiscais fazem parte do valor do PIS /    º±±
±±º          ³ COFINS / CSLL                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetNFPCC(cNota, cSerie)
Local cRet       := ""
Local aArea      := GetArea()
Local aAreaSF2   := SF2->( GetArea() )

DbSelectArea("SF2")
DbSetOrder(7)

If SMSeek(xFilial("SF2")+cNota+cSerie)
	While !Eof() .and. F2_FILIAL+F2_NFBAPCC == xFilial("SF2")+cNota+cSerie
	
		If F2_FILIAL+F2_DOC+F2_SERIE <> xFilial("SF2")+cNota+cSerie
			If !Empty(cRet)
				cRet += ", "
			EndIf                          
			cRet += F2_DOC + "-" + F2_SERIE
		EndIf
			
		DbSkip()
	EndDo
EndIf

RestArea( aAreaSF2 )
RestArea( aArea )
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetNFRetIRºAutor  ³WILSON JORGE TEDOKONº Data ³  21/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna as  notas fiscais fazem parte do valor do IRRF     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetNFRetIR(cNota, cSerie)
Local cRet       := ""
Local aArea      := GetArea()
Local aAreaSF2   := SF2->( GetArea() )

DbSelectArea("SF2")
DbSetOrder(8)

If SMSeek(xFilial("SF2")+cNota+cSerie)
	While !Eof() .and. F2_FILIAL+F2_NFRETIR == xFilial("SF2")+cNota+cSerie
		If F2_FILIAL+F2_DOC+F2_SERIE <> xFilial("SF2")+cNota+cSerie
			If !Empty(cRet)
				cRet += ", "
			EndIf                          
			cRet += F2_DOC + "-" + F2_SERIE
		EndIf
		DbSkip()
	EndDo
EndIf

RestArea( aAreaSF2 )
RestArea( aArea )

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M030GTEMºAutor  ³Wellington A Santos º Data ³  06/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de chamada para atualizar condicao de pagamento     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M030GTEM(cCondicao)
Local lRet := .T.
If !SmAutoMVC()
	If !Empty(cCondicao)
		Eval(bListRefresh)
	EndIf
	
	If M->F2_EMISSAO < dDatabase() .And. GetRemoteType() != -1
		lRet := .F.
		HELP(2,"DTEMISS",STR0132,STR0133) //""Data de emissao menor que a database."#"Altera a data de emissoa, ou a database."
	EndIf
Endif	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LoadTit   ºAutor  ³Wellington A Santos º Data ³  22/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para carregar os titulos na folder financeira       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM4M030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadTit(aRecSE1, aRecSE2)
Local aAreaSe1 := SE1->( GetArea() )
Local oDados   := SmRestContent()

If ValType(oDados) != "O" .Or. oDados[#"cancelFinancial"] == nil .Or. oDados[#"cancelFinancial"]
	SE1->( dbSetOrder(2) )
	SE1->( SMSeek(xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC) )
	While SE1->( !Eof() .And. SF2->F2_PESSOA == SE1->E1_PESSOA .And.;
		SF2->F2_DOC == SE1->E1_NUM .And. ;
		SF2->F2_FILIAL == xFilial("SF2") ) //Alterado para xFilial("SF2") - Daniel Matos - 05/06/08
		If SE1->E1_TIPO $ '2|7|' + MVCRNEG .And. SE1->E1_SERIE == SF2->F2_SERIE .And. LEFT(SE1->E1_FILORIG, Len(Alltrim(SF2->F2_FILIAL))) == Alltrim(SF2->F2_FILIAL)
			//Caso seja um título de renegociação, precisamos verificar se foi gerado pelo documento de saída.
			If !(SE1->E1_TIPO == MVCRNEG) .Or. Alltrim(SE1->E1_ORIGEM) == "SM4M030"
			aadd(aRecSE1,SE1->(RecNo()) )
		EndIf
		EndIf
		SE1->( dbSkip() )
	EndDo
	
	SE2->( dbSetOrder(2) )
	SE2->( SMSeek(xFilial("SE2")+SF2->F2_PESSOA+SF2->F2_DOC) )
	While SE2->( !Eof() .And. SE2->E2_FILIAL == xFilial("SE2") .And.;
		SF2->F2_PESSOA == SE2->E2_PESSOA .And.;
		SF2->F2_DOC    == SE2->E2_NUM )
		If SE2->E2_TIPO == MVCPNEG .And. SE2->E2_SERIE == SF2->F2_SERIE .And. LEFT(SE2->E2_FILORIG, Len(Alltrim(SF2->F2_FILIAL))) == Alltrim(SF2->F2_FILIAL)
			aadd(aRecSE2,SE2->(RecNo()) )
		EndIf
		SE2->( dbSkip() )
	EndDo
EndIf

RestArea(aAreaSe1)
Return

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
	STR0015               , ;              // [01] Titulo do campo
	STR0015               , ;              // [02] ToolTip do campo
	"TOT_VALMER"          , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	14                    , ;              // [05] Tamanho do campo
	2                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	Nil                   , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                   , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.T.                   , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                   // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0017                , ;              // [01] Titulo do campo
	STR0017                , ;              // [02] ToolTip do campo
	"TOT_FRETE"            , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0016                , ;              // [01] Titulo do campo
	STR0016                , ;              // [02] ToolTip do campo
	"TOT_VALDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.) 		                            // [14] Indica se o campo é virtual
                              
oStruct:AddField( ;
	STR0018                , ;              // [01] Titulo do campo
	STR0018                , ;              // [02] ToolTip do campo
	"TOT_DESPES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0019                , ;              // [01] Titulo do campo
	STR0019                , ;              // [02] ToolTip do campo
	"TOT_IMPOST"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0223                , ;              // [01] Titulo do campo
	STR0223                , ;              // [02] ToolTip do campo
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
	STR0253                , ;              // [01] Titulo do campo
	STR0253                , ;              // [02] ToolTip do campo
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
	STR0094                , ;              // [01] Titulo do campo
	STR0094                , ;              // [02] ToolTip do campo
	"TOT_PEDIDO"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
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
	STR0015                , ;              // [03] Titulo
	STR0015                , ;              // [04] Descricao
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
	STR0017                , ;              // [03] Titulo
	STR0017                , ;              // [04] Descricao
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
	STR0016                , ;              // [03] Titulo
	STR0016                , ;              // [04] Descricao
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
	STR0018                , ;              // [03] Titulo
	STR0018                , ;              // [04] Descricao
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
	.T.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_OUTDES"           , ;              // [01] Campo
	"06"                   , ;              // [02] Ordem
	STR0223                , ;              // [03] Titulo
	STR0223                , ;              // [04] Descricao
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
	STR0253                , ;              // [03] Titulo
	STR0253                , ;              // [04] Descricao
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
	STR0094                , ;              // [03] Titulo
	STR0094                , ;              // [04] Descricao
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

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_FRETE).And. A030VFold("NF_FRETE",M->DES_FRETE)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0023               , ;              // [01] Titulo do campo
	STR0023               , ;              // [02] ToolTip do campo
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

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_DESPES).And. A030VFold("NF_DESPESA",M->DES_DESPES)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0024                , ;              // [01] Titulo do campo
	STR0024                , ;              // [02] ToolTip do campo
	"DES_DESPES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                    // [14] Indica se o campo é virtual


bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_VALDES) .And. FValDesc() .And. A030VFold("NF_DESCONTO",M->DES_VALDES)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ') 


oStruct:AddField( ;
	STR0021                , ;              // [01] Titulo do campo
	STR0021                , ;              // [02] ToolTip do campo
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

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_OUTDES).And. A030VFold("NF_OUTDESP",M->DES_OUTDES)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0222                , ;              // [01] Titulo do campo
	STR0222                , ;              // [02] ToolTip do campo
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
	.F.)          		                   // [14] Indica se o campo é virtual
                              
bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_SEGURO).And. A030VFold("NF_SEGURO",M->DES_SEGURO)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0252                , ;              // [01] Titulo do campo
	STR0252                , ;              // [02] ToolTip do campo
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
	.F.)          		                   // [14] Indica se o campo é virtual

bValid := Nil
bRelac := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (oModel:GetValue("DES_FRETE")+oModel:GetValue("DES_DESPES")+oModel:GetValue("DES_OUTDES")+oModel:GetValue("DES_SEGURO")), FwCloseCpo( oModel, cID, xValue, .T.), lRetorno } ' ) 

oStruct:AddField( ;
	STR0025                , ;              // [01] Titulo do campo
	STR0025                , ;              // [02] ToolTip do campo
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
	STR0021                , ;              // [03] Titulo
	STR0021                , ;              // [04] Descricao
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
	"DES_FRETE"            , ;              // [01] Campo
	"02"                   , ;              // [02] Ordem
	STR0023                , ;              // [03] Titulo
	STR0023                , ;              // [04] Descricao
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
	"DES_DESPES"           , ;              // [01] Campo
	"03"                   , ;              // [02] Ordem
	STR0024                , ;              // [03] Titulo
	STR0024                , ;              // [04] Descricao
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
	STR0222                , ;              // [03] Titulo
	STR0222                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_SEGURO"           , ;              // [01] Campo
	"05"                   , ;              // [02] Ordem
	STR0252                , ;              // [03] Titulo
	STR0252                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_FREDES"           , ;              // [01] Campo
	"06"                   , ;              // [02] Ordem
	STR0025                , ;              // [03] Titulo
	STR0025                , ;              // [04] Descricao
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
/*/{Protheus.doc} DefStrModF
Estrutura auxiliar para o model de titulos do financeiro
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function DefStrModF(cCab, cIte)
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := Nil
Local bRelac   := Nil
Local aCombo   := {}
Local aStru

oStruct := FWFormModelStruct():New()

///Criando campo de forma de pagamento
aStru := FieldInfo("F2_FORMAPG")
bValid := { | oModel, cID, xValue | FwInitCpo( oModel,cID,xValue ), lRetorno := (SmNFForma(cCab) .And. (Vazio() .Or. ExistCPO("Z14"))), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno }
SmAddMVCField(oStruct, aStru, "FIN_FORMA", bValid)

If GetRemoteType() == -1
	bValid := {|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Vazio() .Or. ExistCPO("SE6")), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}
ElseIf cCab == "SF1"
	bValid := {|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := ((Vazio() .Or. ExistCPO("SE6")) .And. M2M040DUPL()), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}
Else
	bValid := { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := ((Vazio() .Or. ExistCPO("SE6")) .And. A030DuplMV(cCab, cIte)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno }
EndIf

If cCab == "SC5"
	Pergunte("M4M010",.F.)
	bRelac := { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := mv_par06, FwCloseCpo( oModel, cID, xValue, .T.), lRetorno }
Endif

oStruct:AddField( ;
	STR0028               , ;              // [01] Titulo do campo
	STR0028               , ;              // [02] ToolTip do campo
	"FIN_COND"            , ;              // [03] Id do Field
	"C"                   , ;              // [04] Tipo do campo
	3                     , ;              // [05] Tamanho do campo
	0                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	bWhen                 , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.F.                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                   // [14] Indica se o campo é virtual

bValid := Nil

If cCab == "SC5" .Or. cCab == "SF1"
	bRelac := { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := Posicione("SE6",1,oModel:GetValue("FIN_COND"), "E6_DESCRI"), FwCloseCpo( oModel, cID, xValue, .T.), lRetorno }
EndIf
oStruct:AddField( ;
	STR0029                , ;              // [01] Titulo do campo
	STR0029                , ;              // [02] ToolTip do campo
	"FIN_DESCRI"           , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	20                     , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

If cCab == "SF1"
	bValid := {| oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Vazio() .Or. (IIF(M->F1_DUPCRED == "1", SMVldCat(oModel:GetValue("FIN_CODCAT"),"1"), SMVldCat(oModel:GetValue("FIN_CODCAT"),"2")) .And. ValidCat())), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}
Else
	bValid := { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Vazio() .Or. (SMVldCat(oModel:GetValue("FIN_CODCAT"),"1") .And. ValidCat())), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno }
EndIf
If cCab == "SC5" .Or. cCab == "SF1"
	bRelac := { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := mv_par05, FwCloseCpo( oModel, cID, xValue, .T.), lRetorno }
EndIf

oStruct:AddField( ;
	STR0030                , ;              // [01] Titulo do campo
	STR0030                , ;              // [02] ToolTip do campo
	"FIN_CODCAT"           , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	10                     , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.) 		                            // [14] Indica se o campo é virtual

If cCab == "SF1"
	bValid := {|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (M2M040DUPL()), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}                              
Else
	bValid := { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (A030DuplMV(cCab, cIte)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno }
EndIf

bRelac := { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := "1", FwCloseCpo( oModel, cID, xValue, .T.), lRetorno }

If FWIsAllMenu() .Or. Select("SX6") == 0
	aCombo := {	STR0026,; // Moeda Corrente
				"2=",;
				"3=",;
				"4=",;
				"5="}
Else
	aCombo := {	STR0026,; // Moeda Corrente
				"2=" + SuperGetMV("MV_MOEDA2"),;
				"3=" + SuperGetMV("MV_MOEDA3"),;
				"4=" + SuperGetMV("MV_MOEDA4"),;
				"5=" + SuperGetMV("MV_MOEDA5")}
EndIf

If cCab == "SC5"
	bWhen := { || chkMoeda() }
EndIf
oStruct:AddField( ;
	STR0031                , ;              // [01] Titulo do campo
	STR0031                , ;              // [02] ToolTip do campo
	"FIN_MOEDA"            , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	1                      , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	aCombo  , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.) 		    	                    // [14] Indica se o campo é virtual

bValid := { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (!Vazio() .And. A030DuplMV(cCab, cIte, .T.)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno }

oStruct:AddField( ;
	STR0228                , ;              // [01] Titulo do campo
	STR0228                , ;              // [02] ToolTip do campo
	"FIN_VENC"             , ;              // [03] Id do Field
	"D"                    , ;              // [04] Tipo do campo
	1                      , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.) 		    	                    // [14] Indica se o campo é virtual

bValid := { | oModel, cID, xValue | FwInitCpo( oModel,cID,xValue ), lRetorno := (Vazio() .Or. (ExistCPO("Z12") .And. SMFILZ1819("Z18", xValue))), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno }

oStruct:AddField( ;
	STR0229                , ;              // [01] Titulo do campo
	STR0229                , ;              // [02] ToolTip do campo
	"FIN_BANDCA"           , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	3                      , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.) 		    	                    // [14] Indica se o campo é virtual

bValid := { | oModel, cID, xValue | FwInitCpo( oModel,cID,xValue ), lRetorno := (Vazio() .Or. (ExistCPO("Z13") .And. SMFILZ1819("Z19", xValue))), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno }

oStruct:AddField( ;
	STR0230                , ;              // [01] Titulo do campo
	STR0230                , ;              // [02] ToolTip do campo
	"FIN_OPERPG"           , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	3                      , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.) 		    	                    // [14] Indica se o campo é virtual

oStruct:AddTrigger( ;
	"FIN_COND"    , ;                                  // [01] Id do campo de origem
	"FIN_DESCRI"   , ;                                 // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| Posicione("SE6",1,oModel:GetValue("FIN_COND"), "E6_DESCRI")}  )   // [04] Bloco de codigo de execução do gatilho

oStruct:AddTrigger( ;
	"FIN_FORMA"    , ;                                  // [01] Id do campo de origem
	"FIN_BANDCA"   , ;                                 // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| "   "}  )   // [04] Bloco de codigo de execução do gatilho

oStruct:AddTrigger( ;
	"FIN_FORMA"    , ;                                  // [01] Id do campo de origem
	"FIN_OPERPG"   , ;                                 // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| "   "}  )   // [04] Bloco de codigo de execução do gatilho

RestArea( aArea )

Return oStruct

Static Function chkMoeda()
Local oModel := FWModelActive()
Local nMoedaPV := SuperGetMV("MV_MOEDAPV")

If VALTYPE(oModel) == 'O' .AND. oModel:GetId() == 'SM4M010' .AND. !EMPTY(oModel:GetValue("SC5MASTER", "C5_MOEDAPV"))
	nMoedaPv := VAL(oModel:GetValue("SC5MASTER", "C5_MOEDAPV"))
EndIf
	
Return nMoedaPV == 1

/*/{Protheus.doc} SmNFForma
Valida o informe da forma em modelos de NF

@param cCab, character, alias do cabeçalho

@author thiago.santos
@since 01/11/2016
@version 1.0
/*/
Function SmNFForma(cCab)
Local oModel := FWModelActive()
Local oFin   := oModel:GetModel(IIF(cCab == "SF1", "SE2", cCab) + "FINANC")
Local cCondicao := oFin:GetValue("FIN_COND")

If !Empty(cCondicao)
	If !oFin:SetValue("FIN_COND", cCondicao, .T.)
		oFin:SetValue("FIN_COND", "")
	Endif
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVieD
Estrutura auxiliar para a view dos titulos do financeiro
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function DefStrVieF( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local nInitCBox := 0
Local nMaxLenCb := 0
Local aAux      := {}
Local nI        := 0
Local cGSC      := ''
Local cOrdem    := "01"
Local aStru

bPictVar := Nil
bValid := &('{|| Nil}')
bRelac := &('{|| Nil}')

If FormaPg() > 0
	//Campo forma de pagamento
	aStru := FieldInfo("F2_FORMAPG")
	SmAddMVCFView(oStruct, aStru, cOrdem, "FIN_FORMA", "Z14")
	cOrdem := Soma1(cOrdem)
EndIf

oStruct:AddField( ;
	"FIN_COND"             , ;              // [01] Campo
	cOrdem                 , ;              // [02] Ordem
	STR0028                , ;              // [03] Titulo
	STR0028                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	                       , ;              // [07] Picture
	                       , ;              // [08] PictVar
	"SE6"                  , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual
cOrdem := Soma1(cOrdem)

oStruct:AddField( ;
	"FIN_DESCRI"           , ;              // [01] Campo
	cOrdem                 , ;              // [02] Ordem
	STR0029                , ;              // [03] Titulo
	STR0029                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	                       , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.T.)                                    // [16] Virtual
cOrdem := Soma1(cOrdem)

oStruct:AddField( ;
	"FIN_CODCAT"           , ;              // [01] Campo
	cOrdem                 , ;              // [02] Ordem
	STR0030                , ;              // [03] Titulo
	STR0030                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	                       , ;              // [07] Picture
	                       , ;              // [08] PictVar
	IIF(cAlias == "SF1", "ED2", "EDS"), ;   // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual
cOrdem := Soma1(cOrdem)

aCombo := {	STR0026,; // Moeda Corrente
			"2=" + SuperGetMV("MV_MOEDA2"),;
			"3=" + SuperGetMV("MV_MOEDA3"),;
			"4=" + SuperGetMV("MV_MOEDA4"),;
			"5=" + SuperGetMV("MV_MOEDA5")}
			
oStruct:AddField( ;
	"FIN_MOEDA"            , ;              // [01] Campo
	cOrdem                 , ;              // [02] Ordem
	STR0031                , ;              // [03] Titulo
	STR0031                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"COMBO"                , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	                       , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	aCombo                 , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual
cOrdem := Soma1(cOrdem)

oStruct:AddField( ;
	"FIN_VENC"             , ;              // [01] Campo
	cOrdem                 , ;              // [02] Ordem
	STR0228                , ;              // [03] Titulo
	STR0228                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"CHECK"                , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	                       , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	NIL                    , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual
cOrdem := Soma1(cOrdem)

If FormaPg() > 0
	oStruct:AddField( ;
		"FIN_BANDCA"           , ;              // [01] Campo
		cOrdem                 , ;              // [02] Ordem
		STR0229                , ;              // [03] Titulo
		STR0229                , ;              // [04] Descricao
		NIL                    , ;              // [05] Help
		"CHECK"                , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		                       , ;              // [07] Picture
		                       , ;              // [08] PictVar
		"Z12"                  , ;              // [09] F3
		.T.   	               , ;              // [10] Editavel
		                       , ;              // [11] Folder
		                       , ;              // [12] Group
		NIL                    , ;              // [13] Lista Combo
		                       , ;              // [14] Tam Max Combo
		                       , ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual
	cOrdem := Soma1(cOrdem)
	
	oStruct:AddField( ;
		"FIN_OPERPG"           , ;              // [01] Campo
		cOrdem                 , ;              // [02] Ordem
		STR0230                , ;              // [03] Titulo
		STR0230                , ;              // [04] Descricao
		NIL                    , ;              // [05] Help
		"CHECK"                , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		                       , ;              // [07] Picture
		                       , ;              // [08] PictVar
		"Z13"                  , ;              // [09] F3
		.T.   	               , ;              // [10] Editavel
		                       , ;              // [11] Folder
		                       , ;              // [12] Group
		NIL                    , ;              // [13] Lista Combo
		                       , ;              // [14] Tam Max Combo
		                       , ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual
EndIf
	
RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadDescon
Load do model SF2DESCON
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT SM4M030_LoadDescon
Local aRet       := {	SF2->F2_FRETE,;
						SF2->F2_DESPESA,;
						SF2->F2_VALDESC,;
						SF2->F2_OUTDESP,;
						SF2->F2_SEGURO,;
						SF2->(F2_FRETE+F2_DESPESA+F2_OUTDESP+F2_SEGURO)}

Return {aRet,SF2->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTotais
Load do model SF2TOTAIS
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT SM4M030_LoadTotais
Local nImpostos  := SF2->F2_VALBRUT+SF2->F2_VALDESC -;
					(SF2->F2_VALMERC+SF2->F2_FRETE+SF2->F2_DESPESA+SF2->F2_OUTDESP+SF2->F2_SEGURO)
Local aRet := {}

If nImpostos < 0
	nImpostos := 0
EndIf						
aRet       := {	SF2->F2_VALMERC,;
						SF2->F2_FRETE,;
						SF2->F2_VALDESC,;
						SF2->F2_DESPESA,;
						nImpostos,;
						SF2->F2_OUTDESP,;
						SF2->F2_SEGURO,;
						SF2->(F2_VALBRUT)}
						
Return {aRet,SF2->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadFinanc
Load do model SF2FINANC
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT SM4M030_LoadFinanc
Local aRet       := {}
Local cDescri    := ""
Local cCodCat    := ""
Local cMoeda     := ""
Local aArea      := GetArea()
Local dPriVenc   := CTOD("")

DBSelectArea("SE6")
DbSetOrder(1)

If SMSeek(xFilial("SE6")+SF2->F2_COND)
	cDescri := SE6->E6_DESCRI
EndIf

DbSelectArea("SE1")
DbSetOrder(2)
If SMSeek(xFilial("SE1")+SF2->(F2_PESSOA+F2_DOC))
	cCodCat    := SE1->E1_CODCAT
	cMoeda     := SE1->E1_MOEDA
	dPriVenc   := SE1->E1_VENCTO
EndIf

aRet       := {	SF2->F2_FORMAPG,;
				SF2->F2_COND,;
				cDescri,;
				cCodCat,;
				cMoeda,;
				dPriVenc,;
				SF2->F2_BANDCA,;
				SF2->F2_OPERPG}

RestArea( aArea )				
Return {aRet,SF2->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadVencto
Load do model SEADETAIL
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
SMCREATE EVENT SM4M030_LoadVencto PARAMS (oFW, lCopy)
Local aRet       := {}
Local aArea      := GetArea()
Local cBanco	 := ""
Local cAgencia	 := ""
Local cConta	 := ""
Local cNumChk	 := ""
Local cHistori	 := ""
Local aParc

DbSelectArea("SE1")
DbSetOrder(2)
If SMSeek(xFilial("SE1")+SF2->(F2_PESSOA+F2_DOC))
	While !Eof() .and. 	xFilial("SE1")+SF2->(F2_PESSOA+F2_DOC) ==;
						SE1->( E1_FILIAL+E1_PESSOA+E1_NUM )
        If SE1->E1_SERIE == SF2->F2_SERIE .And. SE1->E1_FILORIG == cFilAnt .And. SE1->E1_TOTPARC <= 1
        	aParc := {;
						{	"EA_FILIAL"	,	E1_FILIAL	} ;// Filial
					,	{	"EA_NUM"	,	E1_NUM		};// Pedido
					,	{	"EA_PARCELA"	,	E1_PARCELA	} ;// Parcela
					,	{	"EA_VENCTO"	,	E1_VENCTO	} ;// Vencimento 
					,	{	"EA_VENCREA"	,	E1_VENCREA	} ;// Vencimento Real
					,	{	"EA_VALOR"	,	E1_VALOR	} ;// Valor
					,	{	"EA_MOEDA"	,	E1_MOEDA	} ;// Moeda 
					,	{	"EA_CODCAT"	,	E1_CODCAT	} ;// Categoria
					,	{	"EA_DESCRI"	,	E1_DESCRI	} ;// Descricao
					,	{	"EA_FILORIG"	,	E1_FILORIG	} ;// Filial Origem
					,	{	"EA_CONDPDV"	,	E1_CONDPDV	} ;// Condicao de pagamento PDV - INFORMAR CORRETAMENTE.
					,	{	"EA_RDNUMPV"	,	E1_RDNUMPV	} ;//Numero PV
					,	{	"EA_RDDTCV"	,	E1_RDDTCV	} ;//Data do RV
					,	{	"EA_RDNUMCV"	,	E1_RDNUMCV	} ;//Número do CV
					,	{	"EA_RDAUT"	,	E1_RDAUT	} ;//Número da autorização
					,	{	"EA_OPERPG"	,	E1_OPERPG	} ;//Operadora de pagamento
					,	{	"EA_BANDCA"	,	E1_BANDCA	} ;//Bandeira do Cartão
					,	{	"EA_FORMAPG"	,	E1_FORMAPG	} ;//Forma de pagamento
					,	{	"EA_FILIAL"	,	E1_COND		} ;//Condição de pagamento
        		}
			If SE1->E1_DOCCHK != ""
				SER->( DbSetOrder(1) )
				If SER->( SMSeek(xFilial("SER")+SE1->E1_DOCCHK) )
					aAdd(aParc, {"EA_BANCO",	SER->ER_BANCO	})	// Cod. do Banco (Se possuir cheque)
					aAdd(aParc, {"EA_AGENCIA",	SER->ER_AGENCIA	})	// Cod. da Agencia (Se possuir cheque)
					aAdd(aParc, {"EA_CONTA",	SER->ER_CONTA	})	// Cod. da Conta (Se possuir cheque)
					aAdd(aParc, {"EA_NUMCHK",	SER->ER_NUMCHK	})	// Numero do cheque
					aAdd(aParc, {"EA_HISTORI",	SER->ER_HISTORI	})	// Historico do cheque
				EndIf
			EndIf
			aAdd(aRet, { SE1->( Recno() ),	SmMVCEmpty(oFW, aParc)})
			aSize(aParc, 0)
			cBanco 		:= ""
			cAgencia 	:= ""
			cNumChk 	:= ""
			cHistori 	:= ""
		EndIf
		DbSkip()
	EndDo
EndIf

If Empty(aRet)
	aAdd(aRet, { 0,	SmMVCEmpty(oFW) })
EndIf

RestArea( aArea )				
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MySM4M030
Exemplo de importacao de dados para um documento de saída
para um rotina desenvolvida em MVC

@author Wilson Jorge Tedokon
@since 24/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------

Function MySM4M030()
Local   aSay     := {}
Local   aButton  := {}
Local   nOpc     := 0
Local   Titulo   := 'IMPORTACAO DE DOCUMENTO DE SAÍDA'
Local   cDesc1   := 'Esta rotina executa a importacao do documento de saida'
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
aAdd( aCposCab, { 'F2_TIPO'    , '1' } )
aAdd( aCposCab, { 'F2_SERIE'   , 'UNI' } )
aAdd( aCposCab, { 'F2_DOC'     , '000002' } )
aAdd( aCposCab, { 'F2_EMISSAO' , dDataBase()} )
aAdd( aCposCab, { 'F2_PESSOA'  , 'C00001' } )
aAdd( aCposCab, { 'F2_ESPECIE' , 'NF' } )

aAux := {}
aAdd( aAux, { 'D2_ITEM'    , '01'             } )
aAdd( aAux, { 'D2_CODPROD' , '000001'         } )
aAdd( aAux, { 'D2_QUANT'   , 2                } )
aAdd( aAux, { 'D2_PRCUNI'  , 200              } )
aAdd( aAux, { 'D2_TES'     , '501'            } )
aAdd( aCposDet, aAux )

aAux := {}
aAdd( aAux, { 'D2_ITEM'    , '02'             } )
aAdd( aAux, { 'D2_CODPROD' , '000002'         } )
aAdd( aAux, { 'D2_QUANT'   , 3                } )
aAdd( aAux, { 'D2_PRCUNI'  , 44               } )
aAdd( aAux, { 'D2_TES'     , '501'            } )
aAdd( aCposDet, aAux )

aAdd( aCposFin, { 'FIN_COND'   , '003' } )
aAdd( aCposFin, { 'FIN_CODCAT' , '0101'} )
aAdd( aCposFin, { 'FIN_MOEDA'  , '1' } )

If nOpc <> 3 
	dbSelectArea( 'SF2' )
	dbSetOrder( 1 )
	
	SMSeek(xFilial("SF2")+aCposCab[1][2])
EndIf

If !Import( 'SF2', 'SD2', aCposCab, aCposDet, aCposFin, nOpc )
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
oModel := FWLoadModel( 'SM4M030' )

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
				If oAux:DeleteLine()
					lRet    := .F.
					nItErro := nI
					Exit
				EndIf
			Next nI
		EndIf
	
	EndIf
	
	If lRet
		// Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
		oAux    := oModel:GetModel( 'SF2FINANC' )
		
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux	:= oStruct:GetFields()
		
		For nI := 1 To Len( aCpoFin )
	
			// Verifica se os campos passados existem na estrutura do cabeçalho
			If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoFin[nI][1] ) } ) ) > 0
	
				// È feita a atribuicao do dado aos campo do Model do cabeçalho
				If !( lAux := oModel:SetValue( 'SF2FINANC', aCpoFin[nI][1], aCpoFin[nI][2] ) )
	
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

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Marca         ³WILSON JORGE TEDOKON       ³ Data ³ 29/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função para marcar e atualizar o flag de seleção           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³		     ³                                                            ³±±
±±³			 ³							                                  ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4M030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function Marca(aItens,nAt,oBrw)

aItens[nAt,1] := !aItens[nAt,1] 

oBrw:Refresh() 
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³aAddItens     ³WILSON JORGE TEDOKON       ³ Data ³ 29/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Adiciona itens na getdados com origem de outras notas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³		     ³                                                            ³±±
±±³			 ³							                                  ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4M030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function aAddItens(aItens, aAuxRec, cTipo, oModel)
Local nItem      := 0
Local nI         := 0
Local oModelSD2  := oModel:GetModel("SD2DETAIL")
Local oModelFIN  := oModel:GetModel("SF2FINANC") // Financeiro
Local oModelSEA  := oModel:GetModel("SEADETAIL") // Vencimentos
Local cItem      := "00"
Local nLine      := oModelSD2:GetLine()
Local lIncLine	:= .T. //Linha Incluida com sucesso?
Local lGrava		:= .T. //Utilizado somente em notas de complemento
Local lContinua	:= .T.
Local lRet 		:= .T.

For nI := 1 to Len(aItens)
	If cTipo == "1"
		If aItens[nI][1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica linhas do Grid
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModelSD2:GoLine(oModelSD2:GetQtdLine())

			Do Case
				Case oModelSD2:GetQtdLine() > 1 .And. !Empty(oModelSD2:GetValue("D2_CODPROD"))
					nItem := oModelSD2:GetQtdLine()
				Case oModelSD2:GetQtdLine() > 1 .And. Empty(oModelSD2:GetValue("D2_CODPROD"))
					nItem := oModelSD2:GetQtdLine()-1
				Case oModelSD2:GetQtdLine() == 1 .And. !Empty(oModelSD2:GetValue("D2_CODPROD"))
					nItem := oModelSD2:GetQtdLine()
			EndCase

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria novo item (se apresentar erro na inclusão do item 
			//³ anterior, não soma o contador)  
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If(lIncLine)
				nItem++
				If cItem == "00" .And. nItem > 0
					cItem := oModelSD2:GetValue("D2_ITEM")
				EndIf
			Else
				lIncLine:=.T. //Reinicia variável para análise do próximo item.
			EndIf
			
			If nItem > oModelSD2:GetQtdLine()
				//Verifica se é apresentado erro na adição de uma nova linha
				If oModelSD2:AddLine()<>nItem
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
					lContinua := .F.
					//Caso não consiga prosseguir para próxima linha, sobreescreve o item atual
					//(Que provavelmente está apenas parcialmente preenchido).
					nItem--					
				EndIf
				cItem := Conv3DigsTo2(nItem, TamSx3("D2_ITEM")[1])
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega Dados
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SD1")
			dbGoto(aAuxRec[nI,1])
			If !Empty(cItem)
				If !oModel:SetValue("SD2DETAIL", "D2_ITEM", cItem) .And. lContinua
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
					lContinua := .F.
				EndIf
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_CODPROD", SD1->D1_CODPROD) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_DESCRI", SD1->D1_DESCRI) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_LOCAL", SD1->D1_LOCAL) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_LOTE", SD1->D1_LOTE) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:LoadValue("SD2DETAIL", "D2_DTFABRI", SD1->D1_DTFABRI).And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:LoadValue("SD2DETAIL", "D2_DTVALID", SD1->D1_DTVALID).And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_QUANT", aAuxRec[nI,2]) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_PRCUNI", SD1->D1_PRCUNI) .And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If SF4->(SMSeek(xFilial("SF4")+SD1->D1_TES)) .And. ! Empty(SF4->F4_TESDV)
				If SF4->(SMSeek(xFilial("SF4")+SF4->F4_TESDV)) .And. lIncLine
					If !oModel:SetValue("SD2DETAIL", "D2_TES", SF4->F4_COD) .And. lContinua
						aErro := oModel:GetErrorMessage()
						Help(2,aErro[5],aErro[6], "")
						lContinua := .F.
					EndIf
					MaFisAlt("IT_TES",SF4->F4_COD,nItem)
				EndIf
			Else
				//TEs de Dev. Não Encontrada.
				lIncLine:= .F.
				Help(2,"TESDEV",STR0173,STR0174)//O Campo TES Dev. não pode estar em Branco, o produto não será incluido na NF.###"Preencher o campo F4_TESDEV na TES do Doc. de Origem"	
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_IDENTB6", SD1->D1_IDENTB6).And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_NFORI", SD1->D1_DOC).And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_SERIORI", SD1->D1_SERIE).And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_ITEMORI", SD1->D1_ITEM).And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			If !oModel:SetValue("SD2DETAIL", "D2_CLASFIS", SD1->D1_CLASFIS).And. lIncLine .And. lContinua
				aErro := oModel:GetErrorMessage()
				Help(2,aErro[5],aErro[6], "")
				lContinua := .F.
			EndIf
			//Se a Inclusão de linha Foi Ok.
			If(lIncLine)						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(oModelSD2:aHeader,oModelSD2:aCols,nItem,"MT100",.F.)
				//MaFisAlt("IT_RECORI",aAuxRec[nI,1],nItem)
				xMaFisRef("IT_RECORI", "MT100", aAuxRec[nI,1], nItem, "SD2DETAIL")
				//n := nItem
				//MaFisRef("IT_RECORI", "MT100", aAuxRec[nI,1])
	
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
			oModelSD2:GoLine(oModelSD2:GetQtdLine())

			nItem:=0
			Do Case
				Case oModelSD2:GetQtdLine() > 1 .And. !Empty(oModelSD2:GetValue("D2_CODPROD"))
					nItem := oModelSD2:GetQtdLine()
				Case oModelSD2:GetQtdLine() > 1 .And. Empty(oModelSD2:GetValue("D2_CODPROD"))
					nItem := oModelSD2:GetQtdLine()-1
				Case oModelSD2:GetQtdLine() == 1 .And. !Empty(oModelSD2:GetValue("D2_CODPROD"))
					nItem := oModelSD2:GetQtdLine()
			EndCase

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria novo item
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nItem++
			If nItem > oModelSD2:GetQtdLine()
				cItem := oModelSD2:GetValue("D2_ITEM")
				If oModelSD2:AddLine()<>nItem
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
					If !oModel:SetValue("SD2DETAIL", "D2_ITEM", Soma1(cItem))
						aErro := oModel:GetErrorMessage()
						Help(2,aErro[5],aErro[6], "")
					EndIf
				EndIf
				If !oModel:SetValue("SD2DETAIL", "D2_CODPROD", SD2->D2_CODPROD)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SD2DETAIL", "D2_DESCRI", SD2->D2_DESCRI)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SD2DETAIL", "D2_CODUM", SD2->D2_CODUM)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SD2DETAIL", "D2_NFORI", SD2->D2_DOC)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SD2DETAIL", "D2_SERIORI", SD2->D2_SERIE)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SD2DETAIL", "D2_ITEMORI", SD2->D2_ITEM)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:SetValue("SD2DETAIL", "D2_IDENTB6", SD2->D2_IDENTB6)
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:LoadValue("SD2DETAIL", "D2_LOTE", SD2->D2_LOTE) .And. lIncLine
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:LoadValue("SD2DETAIL", "D2_DTFABRI", SD2->D2_DTFABRI).And. lIncLine
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:LoadValue("SD2DETAIL", "D2_DTVALID", SD2->D2_DTVALID).And. lIncLine
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				If !oModel:LoadValue("SD2DETAIL", "D2_LOCAL", SD2->D2_LOCAL).And. lIncLine
					aErro := oModel:GetErrorMessage()
					Help(2,aErro[5],aErro[6], "")
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Funcao Fiscal                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaColsToFis(oModelSD2:aHeader,oModelSD2:aCols,nItem,"MT100",.F.)
				MaFisAlt("IT_RECORI",aAuxRec[nI],nItem)
				//xMaFisRef("IT_RECORI", "MT100", aAuxRec[nI,1], nItem, "SD2DETAIL")
				//n := nItem
				//MaFisRef("IT_RECORI", "MT100", aAuxRec[nI,1])MaFisAlt("IT_RECORI",aAuxRec[nI],nItem)
				
			EndIf
		EndIf
	EndIf
Next nI

oModelSD2:GoLine(nLine)

Return (lRet .And. lContinua) 

//-------------------------------------------------------------------
/*/{Protheus.doc} WhenMVC
Exemplo de importacao de dados para um documento de saída
para um rotina desenvolvida em MVC

@author Felipe Santiago Dias Barbosa
@since 10/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------

Function WhenMVC(cModel, cCampo)
Local oModel     := FWModelActive()
Local lRet       := Empty(oModel:GetValue(cModel, cCampo))

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4030Grade 
Executa o processo de grade de produtos    
@author Guilherme Spadaccia Leme
@since 14/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4030Grade(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()
Local lContinua  := .T.

If !Empty(oModel:GetValue("SD2DETAIL", "D2_CODPROD"))
	HELP(2,"GRADE",STR0148,STR0149) //"O campo produto deve estar em branco"###"Limpar o campo produto"
	lContinua := .F.
EndIf      
If lContinua .AND. Empty(oModel:GetValue("SF2MASTER", "F2_TIPO"))
	HELP(2,"GRADE",STR0150,STR0151) //"O campo Tipo não foi preenchido"###"Preencha o campo Tipo"
	lContinua := .F.
EndIf     
If lContinua .AND. Empty(oModel:GetValue("SF2MASTER", "F2_PESSOA"))
	HELP(2,"GRADE",STR0154,STR0155) //"O campo Pessoa n'ao foi preenchido"###"Preencha o campo Pessoa"
	lContinua := .F.
EndIf                                                                                               
If lContinua .AND. Empty(oModel:GetValue("SF2MASTER", "F2_ESPECIE"))
	HELP(2,"GRADE",STR0156,STR0157) //"O campo Especie n'ao foi preenchido"###"Preencha o campo Especie"
	lContinua := .F.
EndIf 

If lContinua .AND. Pergunte("M4M03G",.T.) 
	SetFocus(5272) //Altera o foco para o campo DS_CODPROD unica forma GETGRADE funcionar corretamente
	GetGrade("SD2", MV_PAR01)	
EndIf


RestArea( aArea )            

Pergunte("M4M030",.F.)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} CondPagChk 
Verificação se os campos Banco, Agencia, Conta e Num Chk da tabela SEA foram preenchidos.  
@author Guilherme Spadaccia Leme
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function CondPagChk(oModel)
Local lRet       := .T.
Local nI         := 0
Local oModelSEA := oModel:GetModel("SEADETAIL")
Local oModelSF2 := oModel:GetModel("SF2FINANC")

SE6->( DbSetOrder(1) )
SE6->( SMSeek(xFilial("SE6")+ oModelSF2:GetValue("FIN_COND")) )
If SE6->E6_CHEQ == "1"
	For nI := 1 to oModelSEA:GetQtdLine()
		oModelSEA:GoLine(nI)
		If !oModelSEA:IsDeleted()
			If Empty(oModelSEA:GetValue("EA_BANCO"))
				Help(2,"BANCO",STR0158,STR0159) //"O Campo Banco nos detalhes dos vencimentos não foi preenchido"###"Preencha o campo Banco"
				lRet := .F.
				Exit
			EndIf
			If Empty(oModelSEA:GetValue("EA_AGENCIA")) .And. lRet
				Help(2,"AGENC",STR0160,STR0161) //"O Campo Agencia nos detalhes dos vencimentos não foi preenchido"###"Preencha o campo Agencia" 
				lRet := .F.
				Exit
			EndIf
			If Empty(oModelSEA:GetValue("EA_CONTA")) .And. lRet
				Help(2,"CONTA",STR0162,STR0163) //"O Campo Conta nos detalhes dos vencimentos não foi preenchido"###"Preencha o campo Conta" 
				lRet := .F.
				Exit
			EndIf
			If Empty(oModelSEA:GetValue("EA_NUMCHK")) .And. lRet
				Help(2,"NUMCHK",STR0164,STR0165) //"O Campo Numero do Cheque nos detalhes dos vencimentos não foi preenchido"###"Preencha o campo Numero do Cheque" 
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nI
Else
lRet := .F.
EndIf
Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrSEA 
Inclui os campos Banco, Agencia, Conta e Num Chk ao modelo oStruSEA
@author Guilherme Spadaccia Leme
@since 25/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrSEA(oStruSEA)

oStruSEA:AddField( ;
	"Banco"                , ;              // [01] Titulo do campo
	"Banco"                , ;              // [02] ToolTip do campo
	"EA_BANCO"             , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	3                      , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	Nil                    , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                    , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.)          		                    // [14] Indica se o campo é virtual   
	
oStruSEA:AddField( ;
	"Agencia"                , ;              // [01] Titulo do campo
	"Agencia"                , ;              // [02] ToolTip do campo
	"EA_AGENCIA"             , ;              // [03] Id do Field
	"C"                      , ;              // [04] Tipo do campo
	5                        , ;              // [05] Tamanho do campo
	0                        , ;              // [06] Decimal do campo
	Nil                      , ;              // [07] Code-block de validação do campo
	Nil                      , ;              // [08] Code-block de validação When do campo
	Nil                      , ;              // [09] Lista de valores permitido do campo
	.F.                      , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                      , ;              // [11] Code-block de inicializacao do campo
	NIL                      , ;              // [12] Indica se trata-se de um campo chave
	.T.                      , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.)          		                      // [14] Indica se o campo é virtual
	
oStruSEA:AddField( ;
	"Conta"                   , ;              // [01] Titulo do campo
	"Conta"                   , ;              // [02] ToolTip do campo
	"EA_CONTA"                , ;              // [03] Id do Field
	"C"                       , ;              // [04] Tipo do campo
	10                        , ;              // [05] Tamanho do campo
	0                         , ;              // [06] Decimal do campo
	Nil                       , ;              // [07] Code-block de validação do campo
	Nil                       , ;              // [08] Code-block de validação When do campo
	Nil                       , ;              // [09] Lista de valores permitido do campo
	.F.                       , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                       , ;              // [11] Code-block de inicializacao do campo
	NIL                       , ;              // [12] Indica se trata-se de um campo chave
	.T.                       , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.)          		                       // [14] Indica se o campo é virtual 
	
oStruSEA:AddField( ;
	"Num. Cheque"                   , ;              // [01] Titulo do campo
	"Num. Cheque"                   , ;              // [02] ToolTip do campo
	"EA_NUMCHK"     	            , ;              // [03] Id do Field
	"C"             	            , ;              // [04] Tipo do campo
	15                              , ;              // [05] Tamanho do campo
	0                               , ;              // [06] Decimal do campo
	Nil                             , ;              // [07] Code-block de validação do campo
	Nil                             , ;              // [08] Code-block de validação When do campo
	Nil                             , ;              // [09] Lista de valores permitido do campo
	.F.                             , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                             , ;              // [11] Code-block de inicializacao do campo
	NIL                             , ;              // [12] Indica se trata-se de um campo chave
	.T.                             , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.)          		                             // [14] Indica se o campo é virtual
	
oStruSEA:AddField( ;
	"Histórico"                     , ;              // [01] Titulo do campo
	"Histórico"                     , ;              // [02] ToolTip do campo
	"EA_HISTORI"     	            , ;              // [03] Id do Field
	"C"             	            , ;              // [04] Tipo do campo
	80                              , ;              // [05] Tamanho do campo
	0                               , ;              // [06] Decimal do campo
	Nil                             , ;              // [07] Code-block de validação do campo
	Nil                             , ;              // [08] Code-block de validação When do campo
	Nil                             , ;              // [09] Lista de valores permitido do campo
	.F.                             , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                             , ;              // [11] Code-block de inicializacao do campo
	NIL                             , ;              // [12] Indica se trata-se de um campo chave
	.T.                             , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.)          		                             // [14] Indica se o campo é virtual

oStruSEA:AddField( ;
	"Pago"	                        , ;              // [01] Titulo do campo
	"Pago" 		                    , ;              // [02] ToolTip do campo
	"EA_PAGO" 	    	            , ;              // [03] Id do Field
	"C"             	            , ;              // [04] Tipo do campo
	1                               , ;              // [05] Tamanho do campo
	0                               , ;              // [06] Decimal do campo
	Nil                             , ;              // [07] Code-block de validação do campo
	Nil                             , ;              // [08] Code-block de validação When do campo
	Nil                             , ;              // [09] Lista de valores permitido do campo
	.F.                             , ;              // [10] Indica se o campo tem preenchimento obrigatório
	NIL                             , ;              // [11] Code-block de inicializacao do campo
	NIL                             , ;              // [12] Indica se trata-se de um campo chave
	.T.                             , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.)          		                             // [14] Indica se o campo é virtual

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} DefViewSEA 
Adiciona os campos Banco, Agencia, Conta e Num Chk a view da SEA.  
@author Guilherme Spadaccia Leme
@since 25/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefViewSEA(oStruSEA)
 
oStruSEA:AddField( ;
	"EA_BANCO"             , ;              // [01] Campo
	"01"                   , ;              // [02] Ordem
	"Banco"                , ;              // [03] Titulo
	"Banco"                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    				   , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual
	
oStruSEA:AddField( ;
	"EA_AGENCIA"             , ;              // [01] Campo
	"02"                     , ;              // [02] Ordem
	"Agencia"                , ;              // [03] Titulo
	"Agencia"                , ;              // [04] Descricao
	NIL                      , ;              // [05] Help
	"GET"                    , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    		   		     , ;              // [07] Picture
	                         , ;              // [08] PictVar
	                         , ;              // [09] F3
	.T.   	                 , ;              // [10] Editavel
	                         , ;              // [11] Folder
	                         , ;              // [12] Group
	                         , ;              // [13] Lista Combo
	                         , ;              // [14] Tam Max Combo
	                         , ;              // [15] Inic. Browse
	.F.)                                      // [16] Virtual
	
oStruSEA:AddField( ;
	"EA_CONTA"               , ;              // [01] Campo
	"03"                     , ;              // [02] Ordem
	"Conta"                  , ;              // [03] Titulo
	"Conta"                  , ;              // [04] Descricao
	NIL                      , ;              // [05] Help
	"GET"                    , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    		   		     , ;              // [07] Picture
	                         , ;              // [08] PictVar
	                         , ;              // [09] F3
	.T.   	                 , ;              // [10] Editavel
	                         , ;              // [11] Folder
	                         , ;              // [12] Group
	                         , ;              // [13] Lista Combo
	                         , ;              // [14] Tam Max Combo
	                         , ;              // [15] Inic. Browse
	.F.)                                      // [16] Virtual 
	
oStruSEA:AddField( ;
	"EA_NUMCHK"                  , ;              // [01] Campo
	"04"                         , ;              // [02] Ordem
	"Num. Cheque"                , ;              // [03] Titulo
	"Num. Cheque"                , ;              // [04] Descricao
	NIL                          , ;              // [05] Help
	"GET"                        , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    		   	    	     , ;              // [07] Picture
	                             , ;              // [08] PictVar
	                             , ;              // [09] F3
	.T.   	                     , ;              // [10] Editavel
	                             , ;              // [11] Folder
	                             , ;              // [12] Group
	                             , ;              // [13] Lista Combo
	                             , ;              // [14] Tam Max Combo
	                             , ;              // [15] Inic. Browse
	.F.)                                          // [16] Virtual
	
oStruSEA:AddField( ;
	"EA_HISTORI"                 , ;              // [01] Campo
	"05"                         , ;              // [02] Ordem
	"Histórico"                  , ;              // [03] Titulo
	"Histórico"                  , ;              // [04] Descricao
	NIL                          , ;              // [05] Help
	"GET"                        , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    		   	    	     , ;              // [07] Picture
	                             , ;              // [08] PictVar
	                             , ;              // [09] F3
	.T.   	                     , ;              // [10] Editavel
	                             , ;              // [11] Folder
	                             , ;              // [12] Group
	                             , ;              // [13] Lista Combo
	                             , ;              // [14] Tam Max Combo
	                             , ;              // [15] Inic. Browse
	.F.)                                          // [16] Virtual
	
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} DefViewSEA 
Limpa os campos C5_NUMNF e C5_SERNF do Pedido de venda
@author Felipe Santiago
@since 17/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4MLpNf(lRet)

If lRet
	dbSelectArea("SC9")
	dbSelectArea("SC5")
	If SC9-> (SMSeek (xFilial("SF2")+SF2->F2_SERIE))
		If SC5-> (SMSeek (xFilial("SC5")+SC9->C9_PEDIDO))
			Reclock("SC5",.F.)			
			SC5->C5_NUMNF:="" //Limpa o numero da Nota no pedido de venda
			SC5->C5_SERNF:="" //Limpa a série da Nota no pedido de venda
			MsUnlock()
		EndIf
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidLote
Retorna se o lote informado no documento é valido
@author Felipe Leno
@since 29/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValidLote(oModelSD2, oGetD)  
Local lRet       := .T.
Local cCodProd   := oModelSD2:GetValue("D2_CODPROD")
Local cLote      := oModelSD2:GetValue("D2_LOTE")
Local cDtValid   := oModelSD2:GetValue("D2_DTVALID")
Local cDtFabri   := oModelSD2:GetValue("D2_DTFABRI")

If Posicione("SF4",1,M->D2_TES,"F4_ESTOQUE") == "1"
	If 	SmUseLote(cCodProd) $ "L" .And. (Empty(cLote) .or. Empty(cDtValid) .or. Empty(cDtFabri))
		SmHelp(2,"CTRL_LOTE",RTrim(cCodProd) + " - " + STR0180,STR0181) //"Este produto não possui controle de lote ou FIFO."###"A data de fabricação, data de validade e código do lote devem ser preenchido."
		lRet := .F.
	Else
		lRet := SmVldDtLot("SD2",oGetD,"",oGetD:nAT)			
	EndIf
EndIf

Return lRet      


//-------------------------------------------------------------------
/*/{Protheus.doc} isCancSaida
Verifica se a nota está cancelada
@author Raphael Augusto
@since 22/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function isCancSaida(lHelp)   
Local lRet := .F.
	 If SF2->F2_STATUS=='2'   
	 		If lHelp
		    	HELP(2,"invoiceCancelled",STR0112) //"Este documento encontra-se cancelado."###"Só será permitida a exclusão desse documento." 
	    	EndIf
	   		lRet := .T.  
	 EndIf	    
Return	lRet    

//-------------------------------------------------------------------
/*/{Protheus.doc} VldFecha
Função que valida o fechamento para ver se o documento pode ou não ser excluido/cancelado
@author Guilherme Spadaccia
@since 01/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function VldFecha()
Local lRet       := .T.
Local cChave     := ""

If FunName() == "SM4M030"
	cChave := SF2->F2_DOC + SF2->F2_SERIE
	
	If SF2->F2_EMISSAO <= SuperGetMV("MV_ULMES")
		SD2->(DbSetOrder(1))
		SD2->(SMSeek(xFilial("SD2")+cChave))
		While SD2->(!EOF()) .And. lRet .And. SD2->D2_DOC+SD2->D2_SERIE == cChave
			If Posicione("SF4",1,SD2->D2_TES,"F4_ESTOQUE") == "1"
				lRet := .F.
				Exit
			EndIf
			SD2->(DbSkip())
		EndDo
	EndIf

ElseIf FunName() == "SM2M040"
	cChave := SF1->F1_DOC + SF1->F1_SERIE
	
	If SF1->F1_DTDIGIT <= SuperGetMV("MV_ULMES")
		SD1->(DbSetOrder(1))
		SD1->(SMSeek(xFilial("SD1")+cChave))
		While SD1->(!EOF()) .And. lRet .And. SD1->D1_DOC + SD1->D1_SERIE == cChave
			If Posicione("SF4",1,SD1->D1_TES,"F4_ESTOQUE") == "1"	
				HELP(2,"CANC_NF",STR0187,STR0188)//"Documento de Entrada não pode ser cancelado ou excluido" ### "Após o fechamento do estoque Documentos de Entrada que movimentaram estoque não podem ser exlucidos."			
				lRet := .F.
				Exit
			EndIf
			SD1->(DbSkip())
		EndDo
	EndIf
EndIf

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} ReplcRatD2
Replica o rarteio para o Título a Pagar na inclusão do Documento de Entrada

@author Guilherme Spadaccia
@since 10/05/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function ReplcRatD2(cChaveSD2, cFilNow, cCodCat)
Local aPercTot   := {}
Local aColsTemp  := {}
Local aResultado := {}
Local nCont      := 0
Local nPesq      := 0
Local nRepres    := 0
Local n1         := 0
Local nI         := 0
Local nX         := 0
Local nValTot    := 0
Local nPerc      := 0
Local nRatIt     := 0
Local nNumLin    := 0
Local nSoma      := 0
Local nDifer     := 0
Local nPos       := 0
Local nLenChave  := Len(cChaveSD2+xFilial("SD2"))
Local aAreaSDE   := SDE->(GetArea())
Local aAreaSD2   := SD2->(GetArea())
Local lParc      := .T.
Local cCentCust  := ""
Local cChaveSDE
Local oModel
Local oModelSE 
Local cFilSDE

Default cFilNow := xFilial("SD2")
Default cCodCat := ""
If !IsInCallStack("SMCHKVER")
	oModel    := FwModelActive()
	oModelSEA := oModel:GetModel("SEADETAIL")
EndIf	

SD2->( DbSetOrder(1) )
SD2->( SMSeek( xFilial("SD2")+cChaveSD2 ) )
cChaveSDE  := cChaveSD2+DTOS(SD2->D2_EMISSAO)+"SM4M030   "+cFilAnt

SDE->(DbSetOrder(4))
If SDE->( SMSeek(xFilial("SDE")+cChaveSDE) ) 
	Do While SD2->( !Eof() .And. cFilNow+cChaveSD2 == Left(&(IndexKey()), nLenChave) )
		Aadd( aPercTot, { SD2->D2_ITEM , ( SD2->D2_VALBRUT / SF2->F2_VALBRUT ) * 100 } )
		SD2->( Dbskip() )
	EndDo
	
	If Len(aPercTot) > 0
		Do While SDE->( !Eof() .And. xFilial("SDE")+cChaveSDE == &(IndexKey()) )
			aadd(aColsTemp,Array(Len(aHeadSDE)+1))
			For nCont := 1 To Len(aHeadSDE)
				If AllTrim(aHeadSDE[nCont][2]) $ "DE_PERC"
					
					nPesq   := aScan(aPercTot,{|x| AllTrim(x[1]) = SDE->DE_PARCITE } )
					nRepres := NoRound( ( aPercTot[nPesq][2] /100 ) * SF2->F2_BASEDUP,2 )
					n1      := ( SDE->DE_PERC / 100 ) * nRepres
					n1      := ( n1 / SF2->F2_BASEDUP ) * 100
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

If IsInCallStack("SMCHKVER")
	//verifica se preenche o campo parcela
	If Len(aDupl) == 1
		lParc := .F.
	EndIf
	
	For nI := 1 To Len(aDupl)
		nValTot += aDupl[nI][5]
	Next nI
	
	//Trata os valores rateados de acordo com o valor de cada parcela
	For nX := 1 To Len(aDupl) //começa na linha 2 pois a primeira sempre será uma linha excluida 
		nRatIt := 0
		nPerc  := ((aDupl[nX][5]*100/nValTot)/100)
		SD2->(DbSetOrder(1))
		SD2->(SMSeek(xFilial("SD2")+cChaveSD2))
		
		//Replica o rateio diretamente para o título a pagar
		For nCont := 1 To Len(aColsTemp)
			If Val(aColsTemp[nCont][1]) > nRatIt
				nRatIt    := Val(aColsTemp[nCont][1])
			EndIf
			RecLock("SDE",.T.)
			SDE->DE_PERC    := aColsTemp[nCont][2]
			SDE->DE_CC      := aColsTemp[nCont][3]
			SDE->DE_FILIAL  := xFilial("SDE")
			SDE->DE_ORIGEM  := "SM1M010"
			SDE->DE_DOC     := SF2->F2_DOC
			SDE->DE_TIPO    := "2"
			SDE->DE_PESSOA  := SF2->F2_PESSOA
			SDE->DE_SERIE   := SF2->F2_SERIE
			SDE->DE_PARCITE := Iif(lParc,StrZero(nX,2),"  ")
			SDE->DE_EMISSAO := SF2->F2_EMISSAO
			SDE->DE_CODCAT  := cCodCat
			SDE->DE_CUSTO1  := nValTot*(SDE->DE_PERC/100)*nPerc
			SDE->DE_ITEM    := StrZero(nCont,Len(SDE->DE_ITEM))
			SDE->DE_FILORIG := cFilAnt //variavel private com a mesma filial do rateio do documento de saída
			MsUnLock()
		Next nCont
	Next nX
	
Else
	//verifica se preenche o campo parcela
	If oModelSEA:GetQtdLine()-1 == 1 //faço -1 pq a primeira linha, no MVC, sempre será em branco
		lParc := .F.
	EndIf
	
	For nI := 1 to oModelSEA:GetQtdLine()
		oModelSEA:GoLine(nI)
		If !oModelSEA:IsDeleted()
			nValTot += oModelSEA:GetValue("EA_VALOR")					
		EndIf
	Next nI
		
	//Trata os valores rateados de acordo com o valor de cada parcela
	For nX := 2 To oModelSEA:GetQtdLine() //começa na linha 2 pois a primeira sempre será uma linha excluida 
		oModelSEA:GoLine(nX)
		nRatIt := 0
		nPerc  := ((oModelSEA:GetValue("EA_VALOR")*100/nValTot)/100)
		SD2->(DbSetOrder(1))
		SD2->(SMSeek(xFilial("SD2")+cChaveSD2))
		
		//Replica o rateio diretamente para o título a pagar
		For nCont := 1 To Len(aColsTemp)
			If Val(aColsTemp[nCont][1]) > nRatIt
				nRatIt    := Val(aColsTemp[nCont][1])
			EndIf
			RecLock("SDE",.T.)
			SDE->DE_PERC    := aColsTemp[nCont][2]
			SDE->DE_CC      := aColsTemp[nCont][3]
			SDE->DE_FILIAL  := xFilial("SDE")
			SDE->DE_ORIGEM  := "SM1M010"
			SDE->DE_DOC     := SF2->F2_DOC
			SDE->DE_TIPO    := "2"
			SDE->DE_PESSOA  := SF2->F2_PESSOA
			SDE->DE_SERIE   := SF2->F2_SERIE
			SDE->DE_PARCITE := Iif(lParc,StrZero(nX-1,2),"  ")
			SDE->DE_EMISSAO := SF2->F2_EMISSAO
			SDE->DE_CODCAT  := cCodCat
			SDE->DE_CUSTO1  := nValTot*(SDE->DE_PERC/100)*nPerc
			SDE->DE_ITEM    := StrZero(nCont,Len(SDE->DE_ITEM))
			SDE->DE_FILORIG := cFilAnt
			MsUnLock()
		Next nCont
	Next nX
EndIf

RestArea(aAreaSDE)
RestArea(aAreaSD2)

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} DelRatSDE
Elimina os rateios dos títulos.

@author Guilherme Spadaccia
@since 11/07/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function DelRatSDE(cChave)
Local cParc      := SE1->E1_PARCELA
Local cChavel    := cChave+SE1->(SE1->E1_PARCELA+"SM1M010   "+Iif(Len(Alltrim(xFilial("SE1"))) == 4, E1_FILORIG, ""))

SDE->(DbSetOrder(3))
If SDE->(SMSeek(xFilial("SDE")+cChavel))	
	While !SDE->(EOF()) .And. cChave == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DToS(DE_EMISSAO))
		If cChavel == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DToS(DE_EMISSAO)+cParc+"SM1M010   "+Iif(Len(Alltrim(xFilial("SE1"))) == 4, DE_FILORIG, "") )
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
/*/{Protheus.doc} VldItsSD2
Executa processos necessários em todos os itens da SD2 que o smallxfis não trata.
Esta função deve ser chamada caso algo relevante no cabeçalho, como pessoa, seja modificado

@author Bruno Akyo Kubagawa
@since 01/08/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function VldItsSD2()
Local nI         := 0
Local oModel     := FwModelActive()
Local oModelSD2  
Local cTES       := ""
Local cCodProd   := ""
Local cEstado    := ""
Local cPessoa    := ""
Local cTpOper    := ""
Private n
Private aHeader
Private aCols

oModelSD2  := oModel:GetModel("SD2DETAIL")

aHeader := oModelSD2:aHeader
aCols := oModelSD2:aCols
	
For nI := 1 To oModelSD2:GetQTDLine()
	If !oModelSD2:IsDeleted()
		n := nI
		oModelSD2:SetLine(nI)
		cTES := oModelSD2:GetValue("D2_TES")
		cCodProd := oModelSD2:GetValue("D2_CODPROD")
		cEstado := MaFisRet(, "NF_UFDEST")
		cPessoa := oModel:GetValue("SF2MASTER","F2_PESSOA")
		cTpOper := oModelSD2:GetValue("D2_OPER")
		GetOperTES(cCodProd,cEstado,cPessoa,cTpOper,.T.,"SD2","D2_TES",cTES)
	EndIf
Next
MaFisToCols(oModelSD2:aHeader, oModelSD2:aCols,,"MT100")
Return

Function CancSF2()
Local lRet := .T.

dbSelectArea("SF2")
RecLock("SF2",.F.)
F2_STATUS := "2" // Cancelar
MsUnlock()
lRet := M4MLpNf(.T.) //Limpa os campos C5_NUMNF e C5_SERNF do Pedido de venda

Return lRet

/*/{Protheus.doc} M030ChkDev
Validar a exclusão do documento de saida, caso tenha um documento de devolução vinculado.
@param cDocSaida, caracter, numero do documento de saida
@param cSerSaida, caracter, serie do documento de saida
@param cTipo, caracter, tipo do documento de saida
@param lMsg, boolean, indica se ira apresenta a mensagem ou nao

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0 
/*/
Function M030ChkDev(cDocSaida,cSerSaida,cTipo,lMsg)
Local lRet       := .T.
Local nCount     := 0
Local cWhere     := "D1_FILIAL == ?xFilial('SD1')?"
Local aRet

Default lMsg        := .T.
Default cTipo       := ""

cWhere     += " .And. D1_NFORI == '" + cDocSaida + "'"
cWhere     += " .And. D1_SERIORI == '" + cSerSaida + "'" 

aRet := XSELECT #(Recno()) ;
			FROM (TAB SD1 WHERE &cWhere) ;
			COUNT TO nCount

If nCount == 0
	aRet := {}
EndIf

// Verificação da exclusão ou cancelamento do documento de saída que possui Documento de entrada de devolução
If !Empty(aRet)
	lRet := .F.
	If lMsg
		Help(2,"EXCLUSAO",STR0197,STR0198) // "Este documento não poder ser excluído ou cancelado,  existem documentos de entrada do tipo de devolução vinculado ao mesmo.","Realizar a exclusão dos documentos de   devolução.")
	EndIf
EndIf

// Verificação se na compensação do titulo gera comissão caso haja documento de entrada de tipo de devolução
If !Empty(aRet) .And. !Empty(cTipo) .And. Type("MVNFSAI") == "C" .And. AllTrim(cTipo) == MVNFSAI 
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} M4M030RCom
Função para buscar o valor da regra de comissao no documento de saida

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0 
/*/
Function M4M030RCom(cTab, cCodProd)
Local nRet      := 0
Local oModel    := FwModelActive()
Local oFin      := oModel:GetModel(IIF(cTab == "SF1", "SE2", cTab) + "FINANC")
Local cCondicao := ""
Local cPrf
Default cTab := "SF2"
Default cPrf := FPrefix(cTab)
Default cCodProd := M->D2_CODPROD

If Valtype(oModel) == "O"
	cCondicao := oFin:GetValue("FIN_COND")
	cVendedor := oModel:GetValue(cTab + "MASTER", cPrf + "_VEND1")
	nRet := M2AComiss(cVendedor,cCondicao, cCodProd)
EndIf

Return nRet

/*/{Protheus.doc} A430Stok
Faz as validações para Retorno de Beneficiamento

@author Mateus Boiani
@since 14/07/2015
@version 1.0 
/*/
Function A430Stok()
Local aArea     := GetArea()
Local cProduto  := ""
Local cTes      := ""
Local bSetKey   := SetKey(VK_F4,Nil)
Local oModel    := FWModelActive()

If oModel:IsActive() .And. oModel:GetModel("SD2DETAIL"):GetLine() <= oModel:GetModel("SD2DETAIL"):GetQtdLine()
	cProduto  := oModel:GetValue("SD2DETAIL","D2_CODPROD")
	cTes      := oModel:GetValue("SD2DETAIL","D2_TES")
	
	dbSelectArea("SF4")
	dbSetOrder(1)
	SMSeek(xFilial("SF4")+cTes)
	
	If ( M->F2_TIPO $ "4|1" ) .And. SF4->F4_PODER3=="D" .And. "D2_QUANT" $ ReadVar()
		If cPaisLoc == "BRA"
			F4Poder3(cProduto,M->F2_TIPO,"S",M->F2_PESSOA,SF4->F4_ESTOQUE,M->F2_DOC,oModel,.T.)				
		EndIf
	EndIf
EndIf
SetKey(VK_F4,bSetKey)
RestArea(aArea)

Return(.T.)

Static Function GetPergunte()
Local lRESTexec  := !Empty(SmRestContent())
Local bRet
Local lOk
Local nTipFil

If  lRESTexec
	bRet := {|| RestPergunte() }
Else
	bRet := {|| Pergunte("IMP_NF",.T.) }
EndIf

Return bRet

/*/{Protheus.doc} RestPergunte
	Função utilizada para obter os parametros do cadastro de pedido de vendas para o serviço Rest

@author Antonio C Ferreira
@since 01/10/2015
@version 1.0
/*/
STATIC Function RestPergunte()
Local lRet   := .T.
Local cResp  := ""

Pergunte("IMP_NF", .F.)

cResp += '{'
cResp += '"TESid" : '              + SmTrimJson(MV_PAR08)
cResp += ',"Categoryid" : '         + SmTrimJson(MV_PAR09)
cResp += '}'

SmRestResponse(cResp)

Return lRet

/*/{Protheus.doc} M4M030Rest
	Função utilizada para atualizar os parametros do cadastro de pedido de vendas pelo serviço Rest

@author Thiago.Santos
@since 19/01/2016
@version 1.0
/*/
Function M4M030Rest()
Local lRet   := .T.
Local aJson  := SmRestContent()
Local cMensagem
Local nA

lRet := WritePergunte("IMP_NF", {nil, nil, nil, nil, nil, nil, nil,; //7 parâmetros nulos
										aJson[#"TESid"],;
										aJson[#"Categoryid"]}, ;
										@cMensagem, @nA)


If !lRet
	Help(2,"Parametros", cMensagem + " " + ParField(nA), "")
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

If nA == 8
	cRet := "TESid"
ElseIf nA == 9
	cRet := "Categoryid"
EndIf

Return cRet

Static Function DelBxSE1()
Local aContent   := SmRestContent()
Local aArea      := GetArea()

If (ValType(aContent) == "O" .and. aContent[#"cancelWriteOff"] == "1") ;
	.Or. SF2->F2_FIMP == "C"
	dbSelectArea("SE5")
	dbSetOrder(3)//E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
	Set Filter To &(M010Filtro()) //Filtra baixas apenas do título posicionado
	DBGoTop()
	While SE5->( !EOF() )
		M010DelBx(,,,.T.)
		SE5->( DbSkip() )
	EndDo
EndIf

RestArea(aArea)
Return

Function GetMoedaPV(cNumPV)
Local nMoeda := SuperGetMV("MV_MOEDAPV")
Local aArea := GetArea()
Local aAreaSC5 := SC5->(GetArea())

DbSelectArea("SC5")
DbSetOrder(1)

If SMSeek(xFilial("SC5") + cNumPV)
	If !EMPTY(SC5->C5_MOEDAPV)
		nMoeda := VAL(SC5->C5_MOEDAPV)
	EndIf
EndIf

RestArea(aAreaSC5)
RestArea(aArea)
Return nMoeda

/*/{Protheus.doc} M030NFCupo
Cria documento fiscal para emissão de cupom no SEFAZ

@author paulo.barbosa
@since 06/01/2017
@version 1.0
/*/
Function M030NFCupo()
Local oModel   := FWLoadModel("SM4M030")
Local oCab     := oModel:GetModel("SF2MASTER")
Local lRet     := .F.
Local aAreaSF2 := SF2->( GetArea() )

Private cChvCup := ""

oModel:SetOperation(MODEL_OPERATION_INSERT)

If Empty(SF2->F2_CUPOM)
	SmHelp(2,"CUPOM", STR0237, STR0238)
ElseIf SF2->F2_STATUS == "2"
	SmHelp(2,"CANCELADO", STR0239, STR0240)
ElseIf !Empty(SF2->F2_NFECUP)
	SmHelp(2,"CUPOM", STR0241, STR0242)
Else
	If oModel:Activate(.T.)
		lRet := FWExecView(STR0236, "SM4M030C", MODEL_OPERATION_INSERT, , , , , , , , , oModel)
	EndIf
EndIf

RestArea(aAreaSF2) //Garante posicionamento no registro que foi copiado

If !Empty(cChvCup) //Se não estiver vazia, significa que o documento foi gerado
	RecLock("SF2", .F.)
	SF2->F2_NFECUP := cChvCup
	MsUnLock()
EndIf

Return lRet

/*/{Protheus.doc} M030DelCup
Apaga o campo F2_NFECUP, que referencia a nota gerada a partir de cupom do PDV

@author paulo.barbosa
@since 06/01/2017
@version 1.0
/*/
Function M030DelCup(cChvCupom)
Local aArea     := GetArea()
Local aAreaSF2  := SF2->( GetArea() )

DbSelectArea("SF2")
DbSetOrder(1)
SMSeek(cChvCupom)

RecLock("SF2", .F.)
SF2->F2_NFECUP := ""
MsUnLock()

RestArea(aAreaSF2)
RestArea(aArea)
Return

/*/{Protheus.doc} M4M030A
	Função para alteração de Vendedor e % de Comissão

@author Jefferson.Dias
@since 12/01/2017
@version 1.0
/*/
Function M4M030A(cAlias,nReg)
Local lRet      := SF2->(F2_PEMISS1+F2_PEMISS2+F2_PEMISS3) == 0 //Se não gerou comissão na emissão == .T.
Local aButtons  := {}
Local aCpos     := {"F2_VEND1","F2_VEND2","F2_VEND3","F2_COMIS1","F2_COMIS2","F2_COMIS3"} //Campos liberados para digitação
Local nConfirma := 0
Local AreaSE1   := SE1->(getArea())

If lRet
	dbSelectArea("SE1")
	dbSetOrder(2)
	SMSeek((xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC),.T.)
	While SE1->(!Eof()) .And. lRet .And. SF2->(xFilial("SE1")+F2_PESSOA+F2_DOC) == SE1->(E1_FILIAL+E1_PESSOA+E1_NUM)
		If SE1->E1_SALDO != SE1->E1_VALOR .And. SE1->E1_TIPO $ "2|7" .And. SE1->E1_SERIE == SF2->F2_SERIE .And. SE1->E1_FILORIG == cFilAnt//Se a Conta possui baixa lRet := .F.
			lRet := .F.
		EndIf
		SE1->(dbSkip())
	EndDo
EndIf

If lRet
	nConfirma := AxAltera(cAlias,nReg,4,aCpos,aCpos,,,aButtons)
	If nConfirma == 1 .And. !Empty(SF2->(F2_VEND1+F2_VEND2+F2_VEND3)) //Se o cliente alterou as comissões, as parcelas na SE1 são atualizadas
		dbSelectArea("SE1")
		dbSetOrder(2)
		SMSeek((xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC),.T.)
		While SE1->(!Eof()) .And. SF2->(xFilial("SE1")+F2_PESSOA+F2_DOC) == SE1->(E1_FILIAL+E1_PESSOA+E1_NUM)
			If SE1->E1_TIPO $ "2|7" .And. SE1->E1_SERIE == SF2->F2_SERIE .And. SE1->E1_FILORIG == cFilAnt
				RecLock("SE1", .F.)
				SE1->E1_VEND1  := SF2->F2_VEND1
				SE1->E1_VEND2  := SF2->F2_VEND2
				SE1->E1_VEND3  := SF2->F2_VEND3
				SE1->E1_COMIS1 := SF2->F2_COMIS1
				SE1->E1_COMIS2 := SF2->F2_COMIS2
				SE1->E1_COMIS3 := SF2->F2_COMIS3
				MsUnlock()
			EndIf
			SE1->(dbSkip())
		EndDo
	EndIf
Else
	SmHelp(2,"M4M030A",STR0244,STR0245)
EndIf

RestArea( AreaSE1 )
Return lRet

/*/{Protheus.doc} VoltaNumNF
Verifica se a numeração da nota sendo excluida é a ultima que foi lançada e grava no parâmetro MV_NUMNF
Uso apenas para REST

@author paulo.barbosa
@since 26/01/2017
@version 1.0
/*/
Function VoltaNumNF(oCab, cPrefix)
Local lRet       := .T.
Local cSQL       := "UPDATE Z20 SET Z20_PROX = '" + oCab:GetValue(cPrefix+"_DOC") + "'"
cSQL += " WHERE Z20_FILIAL = '" + xFilial("Z20") + "' AND D_E_L_E_T_ = ''"
cSQL += " AND Z20_SERIE = '" + oCab:GetValue(cPrefix+"_SERIE") + "'"
cSQL += " AND Z20_PROX = '" + SOMA1(oCab:GetValue(cPrefix+"_DOC")) + "'"

SMSQLRun(cSQL)

Return lRet

Function m4m030NoVld(lVld)
Local lRet := NVL(SmRestBuff("M4M030NOVLD"), .T.)

If lVld != nil
	SmRestBuff("M4M030NOVLD", lVld)
EndIf

Return lRet