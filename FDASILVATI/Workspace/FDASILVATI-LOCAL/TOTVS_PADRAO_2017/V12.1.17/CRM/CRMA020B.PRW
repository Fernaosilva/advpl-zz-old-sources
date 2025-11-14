#INCLUDE "CRMA020B.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE BRW_PESQ_INT  			1
#DEFINE BRW_SOL_CONTAS			2
#DEFINE BRW_DCS_CONTAS 			3
#DEFINE BRW_CONTAS_LIB_N_LIB	4            

#DEFINE TYPE_FORM_SOL_CONTAS	1  
#DEFINE TYPE_FORM_DCS_CONTAS	2       

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA020B

Chamada para rotina de solicitacao / liberacao de contas.

@sample	CRMA020B()

@param		Nenhum

@return		Nenhum

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Function CRMA020B()

Local aArea      := GetArea()
Local aAreaSA3   := SA3->(GetArea())
Local cCodUser   := RetCodUsr()
Local aNvlStruct := {}
Local nNVEstN    := 0
Local cIDEstN    := ""

DbSelectArea("SA3")
DbSetOrder(7) //A3_FILIAL+A3_CODUSR
	
#IFDEF TOP
	If DbSeek(xFilial("SA3")+cCodUser)

		If nModulo == 73 
			DbSelectArea("AO3")
			DbSetOrder(1)		// AO3_FILIAL+AO3_CODUSR
			If AO3->(DbSeek(xFilial("AO3")+cCodUser))
				cIDEstN := AO3->AO3_IDESTN
			EndIf
		Else
			cIDEstN := SA3->A3_NVLSTR
		EndIf
		
		aNvlStruct := CRMXFmtNvl(cIDEstN)
		
		If !Empty(aNvlStruct[1]) .AND. !Empty(aNvlStruct[2]) .AND. aNvlStruct[3] > 0
			MsgRun(STR0072,STR0026,{|| SolLibContas(SA3->A3_COD,aNvlStruct[3],aNvlStruct[1],aNvlStruct[2]) })
		Else
			Aviso(STR0001,STR0002,{STR0003},2)//"Atenção"//"Este vendedor nao pertence uma estrutura de vendas!"//"OK"
		EndIf
	Else
		Aviso(STR0004,STR0005,{STR0006},2)//"Atenção"//"Este usuário nao esta associado a nenhum vendedor!"//"OK"
	EndIf
#ELSE
	MsgAlert(STR0008,STR0007)//"Atenção"//"Esta rotina esta preparada para ser processada somente em ambientes TOPCONNECT/DBACCESS"
#ENDIF 
RestArea(aAreaSA3)
RestArea(aArea)

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} SolLibContas

Rotina que controla a solicitação e liberacao de contas conforme o acesso do
vendedor na estrutura de vendas.

@sample	SolLibContas(cCodVend,cNivelEstr,cCodIntIni,cCodIntFim)

@param		ExpC1 Codigo do Vendedor. 
			ExpN2 Nivel que vendedor que esta na estrutura de negocio.
			ExpC3 Codigo inteligente inicial do vendedor na estrutura de vendas.
			ExpC4 Codigo inteligente final do vendedor na estrutura de vendas.

@return		Nenhum

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function SolLibContas(cCodVend,nNivelEstr,cCodIntIni,cCodIntFim)

Local oDlg				:= Nil
Local oPnlModal		:= Nil
Local oTFolder		:= Nil
Local aTFolder 		:= {STR0010,STR0009}//"Liberações de Contas"//"Solicitações de Contas"
Local oFwlSol			:= Nil
Local oFWLLnl       	:= Nil
Local oDlgPesq		:= Nil
Local oPnlBrwPesq		:= Nil
Local oPnlSolCta		:= Nil 
Local oPnlDcs      	:= Nil
Local oPnlCtaLnl		:= Nil 
Local aEntidades		:= {}
Local cFilSol			:= ""
Local cFilLib			:= ""
Local cPesq			:= Space(100)
Local oMsGPesq 		:= Nil
Local oBtnPesq 		:= Nil
Local oChkACH			:= Nil
Local oChkSUS			:= Nil  
Local oChkSA1			:= Nil
Local lACH 			:= .T.
Local lSUS 			:= .T.
Local lSA1 			:= .T.
Local oBrwPesq		:= Nil   
Local oBrwSol			:= Nil
Local oBrwDcs			:= Nil
Local oBrwCtaLnl		:= Nil
Local cAliasPesq 		:= ""
Local cAliasSol 		:= ""
Local cAliasDcs 		:= ""
Local cAliasCtaL 		:= ""
Local cQryPesq  		:= ""
Local cQrySol			:= ""
Local cQryLibCta 		:= ""
Local cQryCtaLnl 		:= ""
Local aColPesq		:= {}
Local aColSol			:= {}
Local aColDcs  		:= {}
Local aColCtaLnl   	:= {}
Local bExcSolCta		:= {|| }
Local bExcLibCta 		:= {|| } 

//---------------------------
//Cria Dialog do Tipo Modal
//---------------------------
oDlg := FWDialogModal():New()
oDlg:SetBackground(.F.)
oDlg:SetTitle(STR0011)
oDlg:SetEscClose(.T.)
oDlg:EnableAllClient()
oDlg:EnableFormBar(.F.) 
oDlg:CreateDialog() 

//-------------------------------------------------------------------------
//Pega o painel principal da janela.
//Esse painel é o painel onde devem ser colocados os componentes que
//se deseja mostrar na janela.
//-------------------------------------------------------------------------
oPnlModal := oDlg:GetPanelMain()

bExcSolCta				:= {|| MsgRun(STR0013,STR0012,{|| ExecQuery(oBrwSol,cQrySol)})}//"Aguarde"//"Atualizado as contas solicitadas..."
bExcLibCta				:= {|| MsgRun(STR0015,STR0014,{|| ExecQuery(oBrwDcs,cQryDcs),ExecQuery(oBrwCtaLnl,cQryCtaLnl)})}//"Aguarde"//"Localizado as contas para liberação..."
aTFolder  				:= {STR0017,STR0016}//"Liberações de Contas"//"Solicitaçoes de Contas"
oTFolder 				:= TFolder():New( 0,0,aTFolder,,oPnlModal,,,,.T.,,(oPnlModal:nClientWidth/2),(oPnlModal:nClientHeight/2))
oTFolder:bSetOption	:= {|nFolSel| IIF(nFolSel==1,Eval(bExcSolCta),Eval(bExcLibCta)) }         
	
//Esconde a pasta Solicitacoes de Contas para o vendedor que esta no topo da estrutura de venda.
If nNivelEstr == 1
	oTFolder:HidePage(1)
EndIf  
	 
oFwlSol := FWLayer():New()
oFwlSol:Init(oTFolder:aDialogs[1],.F.)
	
oFwlSol:AddLine("LINETOP",15,.T.)
oFwlSol:AddCollumn("PESQ_AVAN",100,.T.,"LINETOP")
oFwlSol:AddWindow("PESQ_AVAN","oDlgPesq",STR0018,100,.F.,.F.,,"LINETOP")//"Pesquisa Avançada"
oDlgPesq := oFwlSol:GetWinPanel( "PESQ_AVAN","oDlgPesq","LINETOP")
	
@ 003,001 SAY STR0019 SIZE 25,10 OF oDlgPesq PIXEL//"Contas:"
@ 003,025 CHECKBOX oChkACH VAR lACH PROMPT STR0020 SIZE 37,10 OF oDlgPesq  PIXEL//"Suspects"
@ 003,065 CHECKBOX oChkSUS VAR lSUS PROMPT STR0021 SIZE 37,10 OF oDlgPesq PIXEL//"Prospects"
@ 003,105 CHECKBOX oChkSA1 VAR lSA1 PROMPT STR0022 SIZE 37,10 OF oDlgPesq  PIXEL//"Clientes"
	
@ 003,150 SAY STR0023 SIZE 35,10 OF oDlgPesq PIXEL//"Pesquisar:"
@ 001,180 MSGET oMsGPesq VAR cPesq PICTURE "@!" SIZE 100,10 OF oDlgPesq PIXEL
	
@ 002,290 BUTTON oBtnPesq PROMPT  STR0024 SIZE 034, 010 ACTION (IIF( (!Empty(cPesq) .AND. (lACH .OR. lSUS .OR. lSA1)),;//"Pesquisar"
MsgRun(STR0025,STR0026,{|| cQryPesq := PesqAvanc(cCodVend,cCodIntIni,cCodIntFim,Alltrim(cPesq),lACH,lSUS,lSA1) ,;//"Aguarde localizado as contas..."//"Aguarde"
ExecQuery(oBrwPesq,cQryPesq)}),Nil)) OF oDlgPesq PIXEL
	
oFwlSol:AddLine("LINECENTER",35,.T.)
oFwlSol:AddCollumn("BRW_PESQ_INT",100,.T.,"LINECENTER")
oPnlBrwPesq := oFwlSol:GetColPanel( "BRW_PESQ_INT","LINECENTER")
	
// Define o alias temporario / query / colunas para o browse de pesquisa.
cAliasPesq	 := GetNextAlias()
cQryPesq	 := PesqAvanc(cCodVend,cCodIntIni,cCodIntFim,cPesq,lACH,lSUS,lSA1)
aColPesq 	 := GetColumns(BRW_PESQ_INT,cAliasPesq)
	
oBrwPesq := FWFormBrowse():New()
oBrwPesq:SetOwner(oPnlBrwPesq)
oBrwPesq:SetDataQuery(.T.)           
oBrwPesq:SetAlias(cAliasPesq)
oBrwPesq:SetQuery(cQryPesq)
oBrwPesq:SetColumns(aColPesq[1])
oBrwPesq:SetTemporary(.T.)
oBrwPesq:SetDescription(STR0032)//"Contas Localizadas"
oBrwPesq:DisableDetails()
	
oBrwPesq:AddButton(STR0033,{|| IIF(DispSolict(cAliasPesq,/*lUpdate*/),IIF(EXECRM020C((cAliasPesq)->ENTIDA,(cAliasPesq)->CODIGO,(cAliasPesq)->LOJA,/*cCodTranf*/,cCodVend,TYPE_FORM_SOL_CONTAS,MODEL_OPERATION_INSERT),;
(DispSolict(cAliasPesq,.T.),MsgRun(STR0071,STR0069,{|| ExecQuery(oBrwSol,cQrySol) })),Nil),Nil)},,,,.F.,1)//"Sincronizando os browses..."#"Atenção"#"Solicitar"
	
oBrwPesq:AddButton(STR0034,{|| LegendBrw(BRW_PESQ_INT) },,,,.F.,1)//"Legenda"
oBrwPesq:SetProfileID("BRW_PESQ")
oBrwPesq:Activate()
	
oFwlSol:AddLine("LINEBOTTOM",50,.T.)
oFwlSol:AddCollumn("SOL_CONTAS",100,.T.,"LINEBOTTOM")
oPnlSolCta := oFwlSol:GetColPanel("SOL_CONTAS","LINEBOTTOM")

// Define o alias temporario / query / colunas para o browse de solicitacao de contas.
cAliasSol	:= GetNextAlias()
aColSol	:= GetColumns(BRW_SOL_CONTAS,cAliasSol)
cQrySol 	:= GetQryAIM(BRW_SOL_CONTAS,cCodVend,nNivelEstr,cCodIntIni,cCodIntFim,aColSol[2]) 

oBrwSol := FWFormBrowse():New()
oBrwSol:SetOwner(oPnlSolCta)
oBrwSol:SetDataQuery(.T.)
oBrwSol:SetAlias(cAliasSol)
oBrwSol:SetQuery(cQrySol)
oBrwSol:SetColumns(aColSol[1])
oBrwSol:SetTemporary(.T.)
oBrwSol:AddButton(STR0038,{|| EXECRM020C(/*cEntidad*/,/*cCodCta*/,/*cLojCta*/,(cAliasSol)->AIM_CODIGO,cCodVend,/*nTypeForm*/,MODEL_OPERATION_VIEW)},,,,.F.,1)//"Visualizar"
oBrwSol:AddButton(STR0039,{|| IIF(EXECRM020C(/*cEntidad*/,/*cCodCta*/,/*cLojCta*/,(cAliasSol)->AIM_CODIGO,cCodVend,TYPE_FORM_SOL_CONTAS,MODEL_OPERATION_DELETE),ExecQuery(oBrwSol,cQrySol),Nil)},,,,.F.,1)//"Excluir"
oBrwSol:AddButton(STR0040,{|| IIF(EXECRM020C(/*cEntidad*/,/*cCodCta*/,/*cLojCta*/,(cAliasSol)->AIM_CODIGO,cCodVend,TYPE_FORM_SOL_CONTAS,MODEL_OPERATION_UPDATE),ExecQuery(oBrwSol,cQrySol),NIl)},,,,.F.,1)//"Alterar"
oBrwSol:AddButton(STR0041,{|| LegendBrw(BRW_SOL_CONTAS) },,,,.F.,1)//"Legenda"
oBrwSol:SetDescription(STR0042)//"Contas Solicitadas"
oBrwSol:DisableDetails()
oBrwSol:SetProfileID("BRW_SOL")
oBrwSol:Activate()
		
oFWLLnl := FWLayer():New()
oFWLLnl:Init(oTFolder:aDialogs[2],.F.)
	
oFWLLnl:AddLine("LINETOP",50,.T.)
oFWLLnl:AddCollumn("DCS_CTA",100,.T.,"LINETOP")
oPnlDcs := oFWLLnl:GetColPanel("DCS_CTA","LINETOP")

// Define o alias temporario / query / colunas para o browse de decisao.
cAliasDcs	:= GetNextAlias()
aColDcs 	:= GetColumns(BRW_DCS_CONTAS,cAliasDcs)
cQryDcs 	:= GetQryDecisao(cCodVend,nNivelEstr,cCodIntIni,cCodIntFim,aColDcs[2])  
		
oBrwDcs := FWFormBrowse():New()
oBrwDcs:SetOwner(oPnlDcs)
oBrwDcs:SetDataQuery(.T.)
oBrwDcs:SetAlias(cAliasDcs)
oBrwDcs:SetQuery(cQryDcs)
oBrwDcs:SetColumns(aColDcs[1])
	
oBrwDcs:AddButton(STR0043,{|| IIF(EXECRM020C(/*cEntidad*/,/*cCodCta*/,/*cLojCta*/,(cAliasDcs)->AIM_CODIGO,cCodVend,TYPE_FORM_DCS_CONTAS,MODEL_OPERATION_UPDATE),;
MsgRun(STR0071,STR0069,{||  ExecQuery(oBrwDcs,cQryDcs),ExecQuery(oBrwCtaLnl,cQryCtaLnl) }),Nil) },,,,.F.,1)	//"Sincronizando os browses..."#"Atenção"#"Decisão"

oBrwDcs:AddButton(STR0044,{|| LegendBrw(BRW_DCS_CONTAS) },,,,.F.,1)//"Legenda"
oBrwDcs:SetDescription(STR0045)//"Decisão"
oBrwDcs:DisableDetails()
oBrwDcs:SetProfileID("BRW_DCS_CTA")
oBrwDcs:Activate()
	
oFWLLnl:AddLine("LINEBOTTOM",50,.T.)
oFWLLnl:AddCollumn("CTA_LIB_N_LIB",100,.T.,"LINEBOTTOM")
oPnlCtaLnl := oFWLLnl:GetColPanel("CTA_LIB_N_LIB","LINEBOTTOM")
	
// Define o alias temporario / query / colunas para o browse de contas liberadas e nao liberadas.
cAliasCLnl := GetNextAlias()
aColCtaLnl := GetColumns(BRW_CONTAS_LIB_N_LIB,cAliasCLnl)
cQryCtaLnl := GetQryAIM(BRW_CONTAS_LIB_N_LIB,cCodVend,nNivelEstr,cCodIntIni,cCodIntFim,aColCtaLnl[2]) 
	
oBrwCtaLnl := FWFormBrowse():New()
oBrwCtaLnl:SetOwner(oPnlCtaLnl)
oBrwCtaLnl:SetDataQuery(.T.)
oBrwCtaLnl:SetAlias(cAliasCLnl)
oBrwCtaLnl:SetQuery(cQryCtaLnl)
oBrwCtaLnl:SetColumns(aColCtaLnl[1])
oBrwCtaLnl:AddButton(STR0046,{|| EXECRM020C(/*cEntidad*/,/*cCodCta*/,/*cLojCta*/,(cAliasCLnl)->AIM_CODIGO,cCodVend,TYPE_FORM_DCS_CONTAS,MODEL_OPERATION_VIEW)},,,,.F.,1)//"Visualizar"
oBrwCtaLnl:AddButton(STR0047,{|| LegendBrw(BRW_CONTAS_LIB_N_LIB) },,,,.F.,1)//"Legenda"
oBrwCtaLnl:SetDescription(STR0048)//"Contas Liberadas / Não liberadas"
oBrwCtaLnl:DisableDetails()
oBrwCtaLnl:SetProfileID("BRW_CTA_LIB_N_LIB")
oBrwCtaLnl:Activate()

oDlg:Activate() //Ativa a Janela Modal

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} LegendBrw

Legenda dos browses

@sample 	LegendBrw(nBrowse)

@param		ExpN1 - Id do browse

@return		Nenhum

@author		Anderson Silva
@since		03/10/2013
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function LegendBrw(nBrowse)

Local oLegenda  :=  FWLegend():New()

If nBrowse == BRW_PESQ_INT
	oLegenda:Add("","BR_AMARELO"	,STR0049)//"Contas de sua equipe de vendas."
	oLegenda:Add("","BR_VERDE"		,STR0050)//"Contas de outras equipes de vendas."
ElseIf nBrowse == BRW_SOL_CONTAS 
	oLegenda:Add("","BR_AMARELO"	,STR0051)//"Aguardando liberação da conta."
	oLegenda:Add("","BR_VERDE"	 	,STR0052)//"Conta liberada para esta solicitação."
	oLegenda:Add("","BR_PRETO" 		,STR0053)//"Conta não liberada para esta solicitação."
ElseIf nBrowse == BRW_DCS_CONTAS	
	oLegenda:Add("","BR_AMARELO"	,STR0054)//"Aguardando liberação da conta."
ElseIf nBrowse == BRW_CONTAS_LIB_N_LIB
	oLegenda:Add("","BR_VERDE"	 	,STR0055)//"Conta liberada para esta solicitação."
	oLegenda:Add("","BR_PRETO" 		,STR0056)//"Conta não liberada para esta solicitação."
EndIf

oLegenda:Activate()
oLegenda:View()
oLegenda:DeActivate()

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} GetColumns

Retorna as colunas dos browses ( Pesquisa Avancada / Solicitacao de Contas e Liberacao de contas )

@sample	GetColumns(nBrowse,cAlias)

@param		ExpN1 Id do browse
			ExpC2 Alias temporario
			
@return		ExpA {Colunas do browse,campos que sera considerado na query}

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function GetColumns(nBrowse,cAlias)

Local aArea	:= GetArea()
Local cCampo	:= ""
Local aCampos	:= {}
Local aColumns	:= {}
Local nX		:= 0
Local nLinha	:= 0
Local cIniBrw	:= ""
Local aCpoQry	:= {}

DbSelectArea("SX3")
DbSetOrder(2)//X3_CAMPO

If nBrowse == BRW_PESQ_INT
	
	//Disponivel para Solicitacao
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&(	"{|| IIF( (cAlias)->TIME == '1', 'BR_AMARELO','BR_VERDE') }"))
	aColumns[nLinha]:SetTitle("")
	aColumns[nLinha]:SetType("C")
	aColumns[nLinha]:SetPicture("@BMP")
	aColumns[nLinha]:SetSize(1)
	aColumns[nLinha]:SetDecimal(0)
	aColumns[nLinha]:SetDoubleClick({|| LegendBrw(nBrowse) })
	aColumns[nLinha]:SetImage(.T.)
	
	//Filial do Sistema
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&(	"{|| (cAlias)->FILIAL }"))
	aColumns[nLinha]:SetTitle(TxDadosCpo("A1_FILIAL")[1])
	aColumns[nLinha]:SetSize(TamSX3("A1_FILIAL")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("A1_FILIAL")[2])
	
	//Nome da Entidade
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| ALLTRIM(Posicione('SX2',1,(cAlias)->ENTIDA,'X2NOME()')) }"))
	aColumns[nLinha]:SetTitle(STR0057)//"Nome Entid."
	aColumns[nLinha]:SetSize(TamSX3("AIM_NOMENT")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("AIM_NOMENT")[2])
	
	//Codigo
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| (cAlias)->CODIGO } "))
	aColumns[nLinha]:SetTitle(STR0058)//"Código Ent."
	aColumns[nLinha]:SetSize(TamSX3("AIM_CODCTA")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("AIM_CODCTA")[2])
	
	//Loja
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| (cAlias)->LOJA }"))
	aColumns[nLinha]:SetTitle(STR0059)//"Loja Ent."
	aColumns[nLinha]:SetSize(TamSX3("AIM_LOJCTA")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("AIM_LOJCTA")[2])
	
	//Nome
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| (cAlias)->NOME }"))
	aColumns[nLinha]:SetTitle(STR0060)//"Nome"
	aColumns[nLinha]:SetSize(TamSX3("A1_NOME")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("A1_NOME")[2])
	
	//Fantasia
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| (cAlias)->NREDUZ }"))
	aColumns[nLinha]:SetTitle(STR0061)//"N.Fantasia"
	aColumns[nLinha]:SetSize(TamSX3("A1_NREDUZ")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("A1_NREDUZ")[2])
	
	//Pessoa
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| CRMA20BPPJ((cAlias)->PESSOA)[1] }"))
	aColumns[nLinha]:SetTitle(STR0062)//"Pessoa"
	aColumns[nLinha]:SetSize(10)
	aColumns[nLinha]:SetDecimal(0)
	
	//CGC
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| Transform(ID,CRMA20BPPJ((cAlias)->PESSOA)[2]) }"))
	aColumns[nLinha]:SetTitle(STR0063)//"CNPJ/CPF"
	aColumns[nLinha]:SetSize(TamSX3("A1_CGC")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("A1_CGC")[2])
	
	//Vendedor
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| (cAlias)->CODVEND }"))
	aColumns[nLinha]:SetTitle(STR0064)//"Cod.Vend"
	aColumns[nLinha]:SetSize(TamSX3("A3_COD")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("A3_COD")[2])
	
	//Nome
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{|| (cAlias)->VENDEDOR }"))
	aColumns[nLinha]:SetTitle(STR0065)//"Nome"
	aColumns[nLinha]:SetSize(TamSX3("A3_NOME")[1])
	aColumns[nLinha]:SetDecimal(TamSX3("A3_NOME")[2])
	
Else
	
	aCampos := {"AIM_CODIGO","AIM_ENTIDA","AIM_NOMENT","AIM_CODCTA",;
   				"AIM_LOJCTA","AIM_NOMCTA","AIM_CODMOT","AIM_DSCMOT"	}
	
	AAdd(aColumns,FWBrwColumn():New())
	nLinha := Len(aColumns)
	aColumns[nLinha]:SetData(&("{ || IIF(AIM_STATUS=='1','BR_AMARELO',IIF((cAlias)->AIM_STATUS=='2','BR_VERDE','BR_PRETO')) }"))
	aColumns[nLinha]:SetTitle("")
	aColumns[nLinha]:SetType("C")
	aColumns[nLinha]:SetPicture("@BMP")
	aColumns[nLinha]:SetSize(1)
	aColumns[nLinha]:SetDecimal(0)
	aColumns[nLinha]:SetDoubleClick({|| LegendBrw(nBrowse) })
	aColumns[nLinha]:SetImage(.T.)
	
	If nBrowse == BRW_SOL_CONTAS  .OR.  nBrowse == BRW_DCS_CONTAS
		
		aAdd(aCampos,"AIM_VENSOL")
		aAdd(aCampos,"AIM_NVDSOL")
		aAdd(aCampos,"AIM_DTSOL")
		aAdd(aCampos,"AIM_HRSOL")
		aAdd(aCampos,"AIM_STATUS")
	Else
		aAdd(aCampos,"AIM_VENSOL")
		aAdd(aCampos,"AIM_NVDSOL")
		aAdd(aCampos,"AIM_DTSOL")
		aAdd(aCampos,"AIM_HRSOL")
		aAdd(aCampos,"AIM_VENDCS")
		aAdd(aCampos,"AIM_NVDDCS")
		aAdd(aCampos,"AIM_DTDCS")
		aAdd(aCampos,"AIM_HRDCS")
		aAdd(aCampos,"AIM_STATUS")
	EndIf
	
	For nX := 1 To Len(aCampos)
		If SX3->(DbSeek(AllTrim(aCampos[nX])))
			If (X3USO(SX3->X3_USADO) .AND. SX3->X3_BROWSE == "S" .AND. SX3->X3_TIPO <> "M") .OR.SX3->X3_CAMPO = "AIM_FILIAL"
				AAdd(aColumns,FWBrwColumn():New())
				nLinha	:= Len(aColumns)
				cCampo 	:= AllTrim(SX3->X3_CAMPO)
				cIniBrw := AllTrim(SX3->X3_INIBRW)
				aColumns[nLinha]:SetType(SX3->X3_TIPO)
				If SX3->X3_CONTEXT <> "V"
					aAdd(aCpoQry,cCampo)
					If SX3->X3_TIPO = "D"
						aColumns[nLinha]:SetData( &("{|| sTod("  + "('"+cAlias+"')->" + cCampo + ") }") )
					ElseIf !Empty(X3CBox())
						aColumns[nLinha]:SetData( &("{|| X3Combo('" +  cCampo + "',('"+cAlias+"')->" + cCampo + ") }") )
					Else
						aColumns[nLinha]:SetData( &("{|| " + "('"+cAlias+"')->" + cCampo + " }") )
					EndIf
				Else
					aColumns[nLinha]:SetData( &("{|| CRMA20BIBw(" + "'"+cIniBrw+"','"+cAlias+"'" + ") }") )
				EndIf
				aColumns[nLinha]:SetTitle(X3Titulo())
				aColumns[nLinha]:SetSize(SX3->X3_TAMANHO)
				aColumns[nLinha]:SetDecimal(SX3->X3_DECIMAL)
			EndIf
		EndIf
	Next nX
	
EndIf
RestArea(aArea)

Return({aColumns,aCpoQry})

//------------------------------------------------------------------------------
/*/{Protheus.doc} PesqAvanc

Rotina de pesquisa avancada.

@sample	PesqAvanc(cCodVend,cCodIntIni,cCodIntFim,cPesq,lACH,lSUS,lSA1)

@param		ExpC1 Codigo do vendedor
	  		ExpC2 Codigo inteligente inicial do vendedor na estrutura de vendas.
			ExpC3 Codigo inteligente final do vendedor na estrutura de vendas.
			ExpC4 Chave de pesquisa
			ExpL5 Buscar por Suspects
			ExpL6 Buscar por Prospects
			ExpL7 Buscar por Clientes

@return		ExpC Query para pesquisa.

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function PesqAvanc(cCodVend,cCodIntIni,cCodIntFim,cPesq,lACH,lSUS,lSA1)

Local aArea	   		:= GetArea()
Local cQuery		:= ""
Local cSA1 			:= ""
Local cSUS 			:= ""
Local cACH 			:= ""

Default cCodVend 	:= ""
Default cCodIntIni	:= ""
Default cCodIntFim	:= ""
Default cPesq 		:= ""
Default lACH 		:= .T.
Default lSUS 		:= .T.
Default lSA1  		:= .T.

If !Empty(cPesq)
	
	//-------------------------------------------------
	// Tratativa para retirar caracteres especiais
	//-------------------------------------------------
	cPesq := CRMBXChar(cPesq)
	
	If nModulo == 73
		cSA1 += " SELECT DISTINCT A1_FILIAL FILIAL, 'SA1' ENTIDA, A1_COD CODIGO,A1_LOJA LOJA,A1_NOME NOME,A1_NREDUZ NREDUZ, A1_PESSOA PESSOA, "
		cSA1 += " A1_CGC ID, A3_COD CODVEND, A3_NOME VENDEDOR, CASE WHEN AO3_IDESTN BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' THEN '1' ELSE '2' END TIME, '1' DISP "
		cSA1 += " FROM " + RetSqlName("SA1") + " SA1, " + RetSqlName("SA3") + " SA3, " + RetSqlName("AO3") + " AO3"
		cSA1 += " WHERE SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND ( SA1.A1_COD LIKE '%" + cPesq + "%' OR SA1.A1_CGC LIKE '%" + cPesq + "%' OR SA1.A1_NREDUZ LIKE '%" + cPesq + "%' OR SA1.A1_NOME LIKE '%" + cPesq + "%' OR SA1.A1_TEL LIKE '%" + cPesq + "%' OR SA1.A1_EMAIL LIKE '%" + cPesq + "%' )"
		cSA1 += " AND SA1.D_E_L_E_T_ = ' ' AND SA3.A3_FILIAL ='" + xFilial("SA3") + "' AND SA3.A3_COD = SA1.A1_VEND AND AO3.AO3_FILIAL ='" + xFilial("AO3") + "' AND AO3.AO3_VEND = SA3.A3_COD AND AO3.AO3_NVESTN <> 0 AND AO3.AO3_IDESTN <> '" + Space(TAMSX3("AO3_IDESTN")[1]) +"' AND SA3.A3_COD <> '"+ cCodVend +"' AND SA3.D_E_L_E_T_ = ' ' "
		cSA1 += " AND AO3.D_E_L_E_T_ = ' ' AND NOT EXISTS ( SELECT AIM_CODCTA FROM " + RetSqlName("AIM") + " AIM WHERE AIM_FILIAL = '" + xFilial("AIM") + "' AND AIM_ENTIDA = 'SA1' AND AIM_CODCTA = SA1.A1_COD AND AIM_LOJCTA = SA1.A1_LOJA AND AIM_STATUS = '1' AND AIM.D_E_L_E_T_ = ' ') "
		
		cSUS += " SELECT DISTINCT US_FILIAL FILIAL, 'SUS' ENTIDA,US_COD CODIGO,US_LOJA LOJA,US_NOME NOME,US_NREDUZ NREDUZ, US_TPESSOA PESSOA,
		cSUS += " US_CGC ID, A3_COD CODVEND, A3_NOME VENDEDOR, CASE WHEN AO3_IDESTN BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' THEN '1' ELSE '2' END TIME, '1' DISP "
		cSUS += " FROM " + RetSqlName("SUS") + " SUS, " + RetSqlName("SA3") + " SA3, " + RetSqlName("AO3") + " AO3"
		cSUS += " WHERE SUS.US_FILIAL = '" + xFilial("SUS") + "' AND ( SUS.US_COD LIKE '%" + cPesq + "%' OR SUS.US_CGC LIKE '%" + cPesq + "%' OR SUS.US_NREDUZ LIKE '%" + cPesq + "%' OR SUS.US_NOME LIKE '%" + cPesq + "%' OR SUS.US_TEL LIKE '%" + cPesq + "%' OR SUS.US_EMAIL LIKE '%" + cPesq + "%' ) "
		cSUS += " AND SUS.D_E_L_E_T_ = ' ' AND SA3.A3_FILIAL = '" + xFilial("SA3") + "' AND SUS.US_CODCLI = '' AND SUS.US_LOJACLI = '' AND SA3.A3_COD = SUS.US_VEND AND AO3.AO3_FILIAL ='" + xFilial("AO3") + "' AND AO3.AO3_VEND = SA3.A3_COD AND AO3.AO3_NVESTN <> 0 AND AO3.AO3_IDESTN <> '" + Space(TAMSX3("AO3_IDESTN")[1]) + "' AND SA3.A3_COD <> '" + cCodVend + "' AND SA3.D_E_L_E_T_ = ' ' "
		cSUS += " AND AO3.D_E_L_E_T_ = ' ' AND NOT EXISTS ( SELECT AIM_CODCTA FROM " + RetSqlName("AIM") + " AIM WHERE AIM_FILIAL = '" + xFilial("AIM") + "' AND AIM_ENTIDA = 'SUS' AND AIM_CODCTA = SUS.US_COD AND AIM_LOJCTA = SUS.US_LOJA AND AIM_STATUS = '1' AND AIM.D_E_L_E_T_ = ' ')"
		
		cACH += " SELECT DISTINCT ACH_FILIAL FILIAL, 'ACH' ENTIDA, ACH_CODIGO CODIGO, ACH_LOJA LOJA, ACH_RAZAO NOME, ACH_NFANT NREDUZ, ACH_PESSOA PESSOA,
		cACH += " ACH_CGC ID, A3_COD CODVEND, A3_NOME VENDEDOR, CASE WHEN AO3_IDESTN BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' THEN '1' ELSE '2' END TIME, '1' DISP "
		cACH += " FROM " + RetSqlName("ACH") + " ACH, " + RetSqlName("SA3") + " SA3, " + RetSqlName("AO3") + " AO3"
		cACH += " WHERE ACH.ACH_FILIAL = '" + xFilial("ACH") + "' AND ( ACH.ACH_RAZAO LIKE '%" + cPesq + "%' OR ACH.ACH_NFANT LIKE '%" + cPesq + "%' OR ACH.ACH_CGC LIKE '%" + cPesq + "%' OR ACH.ACH_CODIGO LIKE '%" + cPesq + "%' OR ACH.ACH_TEL LIKE '%" + cPesq + "%' OR ACH.ACH_EMAIL LIKE '%" + cPesq + "%') "
		cACH += " AND ACH.ACH_CODPRO = '' AND ACH.ACH_LOJPRO = '' AND ACH.D_E_L_E_T_ = ' ' AND SA3.A3_FILIAL = '" + xFilial("SA3") + "' AND SA3.A3_COD = ACH.ACH_VEND AND AO3.AO3_FILIAL ='" + xFilial("AO3") + "' AND AO3.AO3_VEND = SA3.A3_COD AND AO3.AO3_NVESTN <> 0 AND AO3.AO3_IDESTN <> '"+ Space(TAMSX3("AO3_IDESTN")[1]) +"' AND SA3.A3_COD <> '" + cCodVend + "' AND SA3.D_E_L_E_T_= ' ' "
		cACH += " AND AO3.D_E_L_E_T_ = ' ' AND NOT EXISTS ( SELECT AIM_CODCTA FROM " + RetSqlName("AIM") + " AIM WHERE AIM_FILIAL = '" + xFilial("AIM") + "' AND AIM_ENTIDA = 'ACH' AND AIM_CODCTA = ACH.ACH_CODIGO AND AIM_LOJCTA = ACH.ACH_LOJA AND AIM_STATUS = '1' AND AIM.D_E_L_E_T_ = ' ') "
	Else
		cSA1 += " SELECT DISTINCT A1_FILIAL FILIAL, 'SA1' ENTIDA, A1_COD CODIGO,A1_LOJA LOJA,A1_NOME NOME,A1_NREDUZ NREDUZ, A1_PESSOA PESSOA, "
		cSA1 += " A1_CGC ID, A3_COD CODVEND, A3_NOME VENDEDOR, CASE WHEN A3_NVLSTR BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' THEN '1' ELSE '2' END TIME, '1' DISP "
		cSA1 += " FROM "+ RetSqlName("SA1") +" SA1,"+ RetSqlName("SA3") +" SA3"
		cSA1 += " WHERE SA1.A1_FILIAL = '"+ xFilial("SA1") +"' AND ( SA1.A1_COD LIKE '%"+ cPesq +"%' OR SA1.A1_CGC LIKE '%"+ cPesq +"%' OR SA1.A1_NREDUZ LIKE '%"+ cPesq +"%' OR SA1.A1_NOME LIKE '%"+ cPesq +"%' OR SA1.A1_TEL LIKE '%"+ cPesq +"%' OR SA1.A1_EMAIL LIKE '%"+ cPesq +"%' )"
		cSA1 += " AND SA1.D_E_L_E_T_ = ' ' AND SA3.A3_FILIAL ='"+ xFilial("SA3") +"' AND SA3.A3_COD = SA1.A1_VEND AND SA3.A3_NIVEL <> 0 AND SA3.A3_NVLSTR <> '"+ Space(TAMSX3("A3_NVLSTR")[1]) +"' AND SA3.A3_COD <> '"+ cCodVend +"' AND SA3.D_E_L_E_T_ = ' ' "
		cSA1 += " AND NOT EXISTS ( SELECT AIM_CODCTA FROM "+ RetSqlName("AIM") +" AIM WHERE AIM_FILIAL = '"+ xFilial("AIM") +"' AND AIM_ENTIDA = 'SA1' AND AIM_CODCTA = SA1.A1_COD AND AIM_LOJCTA = SA1.A1_LOJA AND AIM_STATUS = '1' AND AIM.D_E_L_E_T_ = ' ') "
		
		cSUS += " SELECT DISTINCT US_FILIAL FILIAL, 'SUS' ENTIDA,US_COD CODIGO,US_LOJA LOJA,US_NOME NOME,US_NREDUZ NREDUZ, US_TPESSOA PESSOA,
		cSUS += " US_CGC ID, A3_COD CODVEND, A3_NOME VENDEDOR, CASE WHEN A3_NVLSTR BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' THEN '1' ELSE '2' END TIME, '1' DISP "
		cSUS += " FROM "+ RetSqlName("SUS") +" SUS,"+ RetSqlName("SA3") +" SA3"
		cSUS += " WHERE SUS.US_FILIAL = '"+ xFilial("SUS") +"' AND ( SUS.US_COD LIKE '%"+ cPesq +"%' OR SUS.US_CGC LIKE '%"+ cPesq +"%' OR SUS.US_NREDUZ LIKE '%"+ cPesq +"%' OR SUS.US_NOME LIKE '%"+ cPesq +"%' OR SUS.US_TEL LIKE '%"+ cPesq +"%' OR SUS.US_EMAIL LIKE '%"+ cPesq +"%' ) "
		cSUS += " AND SUS.D_E_L_E_T_ = ' ' AND SUS.US_CODCLI = '' AND SUS.US_LOJACLI = '' AND SA3.A3_FILIAL = '"+ xFilial("SA3")+ "' AND SA3.A3_COD = SUS.US_VEND AND SA3.A3_NIVEL <> 0 AND SA3.A3_NVLSTR <> '"+ Space(TAMSX3("A3_NVLSTR")[1]) +"' AND SA3.A3_COD <> '" + cCodVend + "' AND SA3.D_E_L_E_T_ = ' ' "
		cSUS += " AND NOT EXISTS ( SELECT AIM_CODCTA FROM "+ RetSqlName("AIM") +" AIM WHERE AIM_FILIAL = '"+ xFilial("AIM") +"' AND AIM_ENTIDA = 'SUS' AND AIM_CODCTA = SUS.US_COD AND AIM_LOJCTA = SUS.US_LOJA AND AIM_STATUS = '1' AND AIM.D_E_L_E_T_ = ' ')"
		
		cACH += " SELECT DISTINCT ACH_FILIAL FILIAL, 'ACH' ENTIDA, ACH_CODIGO CODIGO, ACH_LOJA LOJA, ACH_RAZAO NOME, ACH_NFANT NREDUZ, ACH_PESSOA PESSOA,
		cACH += " ACH_CGC ID, A3_COD CODVEND, A3_NOME VENDEDOR, CASE WHEN A3_NVLSTR BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' THEN '1' ELSE '2' END TIME, '1' DISP "
		cACH += " FROM "+ RetSqlName("ACH") +" ACH,"+ RetSqlName("SA3") +" SA3"
		cACH += " WHERE ACH.ACH_FILIAL='"+ xFilial("ACH") +"'"
		cACH += " AND ( ACH.ACH_RAZAO LIKE '%"+ cPesq +"%' OR ACH.ACH_NFANT LIKE '%"+ cPesq +"%' OR ACH.ACH_CGC LIKE '%"+ cPesq +"%' OR ACH.ACH_CODIGO LIKE '%"+ cPesq +"%' OR ACH.ACH_TEL LIKE '%"+ cPesq +"%' OR ACH.ACH_EMAIL LIKE '%"+ cPesq +"%') "
		cACH += " AND ACH.ACH_CODPRO = '' AND ACH.ACH_LOJPRO = '' AND ACH.D_E_L_E_T_ = ' ' AND SA3.A3_FILIAL = '"+ xFilial("SA3") +"' AND SA3.A3_COD = ACH.ACH_VEND AND SA3.A3_NIVEL <> 0 AND SA3.A3_NVLSTR <> '"+ Space(TAMSX3("A3_NVLSTR")[1]) +"' AND SA3.A3_COD <> '" + cCodVend + "' AND SA3.D_E_L_E_T_= ' ' "
		cACH += " AND NOT EXISTS ( SELECT AIM_CODCTA FROM "+ RetSqlName("AIM") +" AIM WHERE AIM_FILIAL = '"+ xFilial("AIM") +"' AND AIM_ENTIDA = 'ACH' AND AIM_CODCTA = ACH.ACH_CODIGO AND AIM_LOJCTA = ACH.ACH_LOJA AND AIM_STATUS = '1' AND AIM.D_E_L_E_T_ = ' ') "
	EndIf
			
	If lSA1
		cQuery += cSA1
	Endif
	
	If lSUS
		cQuery += IIF(lSA1," UNION ALL ","") + cSUS
	Endif
	
	If lACH
		cQuery += IIF(lSA1 .OR. lSUS," UNION ALL ","") + cACH
	Endif
	
	cQuery += " ORDER BY ENTIDA,CODIGO,LOJA "
Else	
	cQuery := "SELECT A1_FILIAL FILIAL, 'SA1' ENTIDA, A1_COD CODIGO, A1_LOJA LOJA, A1_NOME NOME, "
	cQuery += "A1_NREDUZ NREDUZ, A1_PESSOA PESSOA, '" + Space(TamSX3("A1_CGC")[1]) + "' ID, "
	cQuery += "'" + Space(TamSX3("A3_COD")[1]) + "' CODVEND, '" + Space(TamSX3("A3_NOME")[1]) + "' VENDEDOR, '0' TIME, '1' DISP "
	cQuery += " FROM "+ RetSqlName("SA1") +" SA1 "
	cQuery += " WHERE 0 > 1 "
EndIf

RestArea(aArea)

Return( cQuery )

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA20BPPJ

Retorna o tipo da pessoa Fisica ou Juridica com a sua picture.

@sample		CRMA20BPPJ(cTipPes)

@param		ExpC1 Tipo de pessoa (F|CF|J)

@return		ExpA Tipo de pessoa / Picture

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Function CRMA20BPPJ(cTipPes)

Local aRet := {}

If cTipPes $ "F|CF"
	aRet := {STR0066,"@R 999.999.999-99"}//"Física"
Else
	aRet := {STR0067,"@R 99.999.999/9999-99"}//"Jurídica"
Endif

Return( aRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} ExecQuery

Executa uma query no browser informado

@sample	ExecQuery(oBrowse,cQuery)

@param		ExpO1 Objeto do browser
			ExpC2 Query a ser executada

@return		Nenhum

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function ExecQuery(oBrowse,cQuery)

oBrowse:Data():DeActivate()
oBrowse:SetQuery( cQuery )
oBrowse:Data():Activate()
oBrowse:UpdateBrowse(.T.)
oBrowse:GoBottom()
oBrowse:GoTo(1,.T.)
oBrowse:Refresh(.T.)

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} GetQryDecisao

Monta a query para trazer as contas que sera liberada ou nao liberada conforme
a posicao do vendedor na estrutura de vendas.

@sample		GetQryDecisao(cCodVend,cNivelEstr,cCodIntIni,cCodIntFim,aCampos)

@param		ExpC1 Codigo do vendedor logado na solicitacao / liberacao de contas.	
			ExpN2 Nivel que vendedor que esta na estrutura de negocio.
			ExpC3 Codigo inteligente inicial do vendedor na estrutura de vendas.
			ExpC4 Codigo inteligente final do vendedor na estrutura de vendas.
			ExpA5 Campos do browse que sera considerado na query.

@return		ExpC Query com as contas

@author	Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function GetQryDecisao(cCodVend,nNivelEstr,cCodIntIni,cCodIntFim,aCampos)

Local cQuery 	:= ""
Local nX	 	:= ""
Local cCampos   := "" 

Default cCodVend 	:= ""
Default nNivelEstr	:= 0
Default cCodIntIni	:= ""
Default cCodIntFim	:= ""
Default aCampos     := {}

For nX := 1 To Len(aCampos)
	If nX <> Len(aCampos)
		cCampos += aCampos[nX]+", "
	Else
		cCampos += aCampos[nX]
	EndIf                                                              
Next nX

If nModulo == 73
	cQuery += " SELECT DISTINCT " + cCampos
	cQuery += " FROM " + RetSqlName("AIM") + " AIM, " + RetSqlName("AO3") + " AO3 " 
	cQuery += " WHERE AIM.AIM_FILIAL = '"+ xFilial("AIM") +"' AND AO3.AO3_FILIAL = '"+ xFilial("AO3") + "' "
	cQuery += " AND AIM.AIM_STATUS = '1' AND AIM.AIM_VENPRO = AO3.AO3_VEND AND AO3.AO3_NVESTN > " + cValToChar( nNivelEstr )
	cQuery += " AND AO3.AO3_IDESTN BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' AND AIM.AIM_VENSOL <> '" + cCodVend + "' " 
	cQuery += " AND AIM.D_E_L_E_T_ = ' ' AND AO3.D_E_L_E_T_ = ' ' "
Else
	cQuery += " SELECT DISTINCT "+cCampos "
	cQuery += " FROM "+ RetSqlName("AIM") +" AIM, "+ RetSqlName("SA3") +" SA3 "
	cQuery += " WHERE AIM.AIM_FILIAL = '"+ xFilial("AIM") +"' AND SA3.A3_FILIAL = '"+ xFilial("SA3") +"' "
	cQuery += " AND AIM.AIM_STATUS = '1' AND AIM.AIM_VENSOL = SA3.A3_COD AND SA3.A3_NIVEL > "+cValToChar(nNivelEstr) "
	cQuery += " AND SA3.A3_NVLSTR BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' AND AIM.AIM_VENSOL <> '"+cCodVend+"' " 
	cQuery += " AND AIM.D_E_L_E_T_ = ' ' AND SA3.D_E_L_E_T_ = ' ' "
EndIf

Return( cQuery )

//------------------------------------------------------------------------------
/*/{Protheus.doc} GetQryAIM

Monta a query para trazer as contas solicitadas conforme a regra definida no 
browse.

@sample		GetQryAIM(nBrowse,cCodVend,cCodInt,aCampos)

@param		ExpN1 Id do browse
			ExpC2 Codigo do vendedor logado no CRM.
			ExpN3 Nivel que vendedor esta na estrutura de negocio.
			ExpC4 Codigo inteligente inicial do vendedor na estrutura de vendas.
			ExpC5 Codigo inteligente final do vendedor na estrutura de vendas.
			ExpA6 Campos do browse que sera considerado na query.

@return		ExpC Query das contas já solicitadas

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function GetQryAIM(nBrowse,cCodVend,nNivelEstr,cCodIntIni,cCodIntFim,aCampos)

Local cQuery 	 := ""
Local nX		 := 0
Local cCampos	 := "" 

Default nBrowse	 	:= 1
Default cCodVend 	:= "" 
Default nNivelEstr	:= 0
Default cCodIntIni	:= ""
Default cCodIntFim	:= ""
Default aCampos	 	:= {}

For nX := 1 To Len(aCampos)
	If nX <> Len(aCampos)
		cCampos += aCampos[nX]+", "
	Else
		cCampos += aCampos[nX]
	EndIf
Next nX

If nModulo == 73
	cQuery += " SELECT DISTINCT " + cCampos
	cQuery += " FROM " + RetSqlName("AIM") + " AIM, " + RetSqlName("AO3") +" AO3 "
	cQuery += " WHERE AIM.AIM_FILIAL = '" + xFilial("AIM") + "' AND AO3.AO3_FILIAL = '" + xFilial("AO3") + "' "
	cQuery += " AND AO3.AO3_NVESTN > " + cValToChar(nNivelEstr) + " AND AO3.AO3_IDESTN BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' "
	cQuery += " AND AIM.D_E_L_E_T_ = ' ' AND AO3.D_E_L_E_T_ = ' ' "

	If nBrowse == BRW_SOL_CONTAS
		cQuery += " AND AIM.AIM_VENSOL = AO3.AO3_VEND OR AIM.AIM_VENSOL = '" + cCodVend + "' "
		cQuery += " AND AIM.AIM_STATUS IN ('1','2','3') "
	ElseIf nBrowse == BRW_CONTAS_LIB_N_LIB
		cQuery += " AND AIM.AIM_VENDCS = AO3.AO3_VEND OR AIM.AIM_VENDCS = '" + cCodVend + "' "
		cQuery += " AND AIM.AIM_STATUS IN ('2','3') "
	EndIf
Else
	cQuery += " SELECT DISTINCT "+cCampos
	cQuery += " FROM "+ RetSqlName("AIM") +" AIM, "+ RetSqlName("SA3") +" SA3 "
	cQuery += " WHERE AIM.AIM_FILIAL = '"+ xFilial("AIM") +"' AND SA3.A3_FILIAL = '"+ xFilial("SA3") +"' "
	cQuery += " AND SA3.A3_NIVEL > "+cValToChar(nNivelEstr)+" AND SA3.A3_NVLSTR BETWEEN '" + cCodIntIni + "' AND '" + cCodIntFim + "' "
	cQuery += " AND AIM.D_E_L_E_T_ = ' ' AND SA3.D_E_L_E_T_ = ' ' "

	If nBrowse == BRW_SOL_CONTAS
		cQuery += " AND AIM.AIM_VENSOL = SA3.A3_COD OR AIM.AIM_VENSOL = '" + cCodVend + "' "
		cQuery += " AND AIM.AIM_STATUS IN ('1','2','3') "
	ElseIf nBrowse == BRW_CONTAS_LIB_N_LIB
		cQuery += " AND AIM.AIM_VENDCS = SA3.A3_COD OR AIM.AIM_VENDCS = '" + cCodVend + "' "
		cQuery += " AND AIM.AIM_STATUS IN ('2','3') "
	EndIf
EndIf

Return(cQuery)

//------------------------------------------------------------------------------
/*/{Protheus.doc} EXECRM020C

Executa a rotina de solicitacao de contas e liberacao ou nao liberacao da conta.

@sample	EXECRM020C(cEntidad,cCodCta,cLojCta,cCodTranf,cCodVend,nTypeForm,nOperation)

@param		ExpC1 Entidade.
			ExpC2 Codigo da conta.
			ExpC3 Loja da conta.
			ExpA4 Codigo de transferencia 
			ExpC5 Codigo do vendedor logado no CRM.
			ExpN6 Tipo de formulario solicitacao ou decisao.
			ExpN7 Tipo de operacao.

@return		ExpL Verdadeiro / Falso

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function EXECRM020C(cEntidad,cCodCta,cLojCta,cCodTranf,cCodVend,nTypeForm,nOperation)

Local lRetorno := .T.
Local aArea	   := GetArea()

Default cEntidad 	:= ""
Default cCodCta		:= ""
Default cLojCta		:= ""
Default cCodTranf	:= ""
Default cCodVend	:= ""
Default nTypeForm	:= 1
Default nOperation  := 1   

If !Empty(cEntidad) .OR. !Empty(cCodTranf)	

	If nOperation <> MODEL_OPERATION_INSERT
		
		DbSelectArea("AIM")
		DbSetOrder(1)//AIM_FILIAL+AIM_CODIGO
		
		If DbSeek(xFilial("AIM")+cCodTranf)
			If nOperation == MODEL_OPERATION_VIEW .AND. AIM->AIM_STATUS $ "2|3"  
				nTypeForm := TYPE_FORM_DCS_CONTAS
			ElseIf ( nOperation == MODEL_OPERATION_UPDATE .OR. nOperation == MODEL_OPERATION_DELETE ) .AND. AIM->AIM_STATUS <> "1"
				MsgAlert(STR0068,STR0001)//"Esta solicitação não poderá ser modificada."
				lRetorno := .F.
			EndIf
		EndIf
			
	EndIf                    
	
	If lRetorno
		lRetorno := CRMA020C(cEntidad,cCodCta,cLojCta,cCodVend,nTypeForm,nOperation)
	EndIf
	
Else
	Help(" ",1,"SemDados")
	lRetorno := .F.
EndIf

RestArea(aArea)

Return( lRetorno )

//------------------------------------------------------------------------------
/*/{Protheus.doc} DispSolict

Grava e consulta na tabela temporaria a disponibilidade da conta

@sample		DispSolict(cAliasPesq,lUpdate)

@param		ExpC1 Alias temporario.  
			ExpL2 Grava a disponibilidade na tabela temporaria.

@return		ExpL Verdadeiro / Falso

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Static Function DispSolict(cAliasPesq,lUpdate)

Local aArea := GetArea()
Local lRetorno := .T.

Default lUpdate := .F.

If lUpdate
	RecLock(cAliasPesq,.F.)
	(cAliasPesq)->DISP := '2'
	(cAliasPesq)->(MsUnLock())
Else
	If (cAliasPesq)->DISP == '2'
		MsgAlert(STR0070,STR0069)//"Atenção"//"Esta conta já foi solicitada."
		lRetorno := .F.
	EndIf
EndIf

RestArea(aArea)

Return( lRetorno ) 

//------------------------------------------------------------------------------
/*/{Protheus.doc}CRMA20BIBw

Faz a inicializacao dos browses

@sample		CRMA20BIBw(cIniBrw,cAlias)

@param		ExpC1 Inicializacao do browse do campo.  
			ExpC2 Alias temporario.

@return		ExpC Valor

@author		Anderson Silva
@since		25/09/2013
@version	11.90
/*/
//------------------------------------------------------------------------------
Function CRMA20BIBw(cIniBrw,cAlias)
Local cRetorno := ""

DbSelectArea("AIM")
DbSetOrder(1)//AIM_FILIAL+AIM_CODIGO

If DbSeek(xFilial("AIM")+(cAlias)->AIM_CODIGO)
	cRetorno := &(cIniBrw)
EndIf    

Return(cRetorno)  

//------------------------------------------------------------------------------
/*/{Protheus.doc}CRMBXChar

Função que trata caracter especial

@sample	CRMBXChar(cString)

@param		cString, caracter, Texto que será avaliado  

@return	cRetStr, caracter, Texto sem caracter especial

@author	Jonatas Martins
@since		21/08/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function CRMBXChar(cString)

Local cChar	:= ""
Local cRetStr := ""
Local nPos		:= 0

Default cString := "" 

If !Empty( cString )
	//-------------------
	// Retira acentuação
	//-------------------
	cString := NoAcento( cString )
	
	//----------------------------------
	// Verifica se a string é um e-mail
	//----------------------------------
	If At( "@" , cString ) == 0
		//-----------------------------
		// Retira caracteres especiais
		//-----------------------------
		For nPos := 1 To Len( cString )
			cChar := SubStr( cString, nPos, 1 )  
			If Empty( cChar ) .Or. IsAlpha( cChar ) .Or. cChar $ "0|1|2|3|4|5|6|7|8|9|" 
				cRetStr += cChar
			EndIf 
		Next nPos
	Else
		cRetStr := cString
	EndIf
EndIf
		
Return ( cRetStr )
