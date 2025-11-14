#INCLUDE "sm1a020.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
/*
Autor Bruno
Data 30/07/2015
Programação de manutenção de cadastro de bancos
*/
Function SM1A020MVC()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('SA6')
oBrowse:SetDescription('Cadastro de banco')
oBrowse:Activate()
Return


/*
ModelDef
*/
Static Function ModelDef()
Local oStrutSA6 := FWFormStrut(1,'SA6')
Local oModel
oModel := MPFormModel():New('SM1A020MVC',/*bPreValidacao*/, { |oMdl| posvalid( oMdl ) }, { |oMdl| commit( oMdl ) }, /*bCancel*/ )
oModel:AddFields('SA6MASTER',/*cOwner*/,oStrutSA6)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })
oModel:SetDescription('Banco')
Return oModel

/*
ViewDef
*/
Static Function ViewDef()
Local oModel   := modeldef()
Local oStruSA6 := FWFormStruct( 2, 'SA6' )
Local oView
oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_SA6', oStruSA6, 'SA6MASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_SA6', 'TELA' )
oView:SetCloseOnOk({|| .T.})
Return oView

/*
MenuDef
*/
Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM1A020MVC' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM1A020MVC' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM1A020MVC' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM1A020MVC' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.SM1A020MVC' OPERATION 8 ACCESS 0
Return aRotina

/*
Validações
*/

Static Function preactivate(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet     := .T.
Local nSA6Rec	:=0
Local nRecAtu	:=0
Local cCxCod 	:= SA6->A6_BANCO
Local cCx1		:= "" 
Local cFilCod   := ""


If nOpcx == MODEL_OPERATION_DELETE
	lRet = SmCanDel(.T.,{	{"SE5",2,.T.},;
							{"SE1",1,.F.,{|| SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA == SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA }},;
							{"SEP",1,.F.,{|| SEP->EP_BANCO+SEP->EP_AGENCIA+SEP->EP_CONTA == SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA }},;
							{"SE2",1,.F.,{|| SE2->E2_BANCO+SE2->E2_AGENCIA+SE2->E2_CONTA == SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA }},;
							{"SE4",1,.F.,{|| SE4->E4_BANCO+SE4->E4_AGENCIA+SE4->E4_CONTA == SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA }},;
							{"SEG",1,.F.,{|| SEG->EG_CODIGO+SEG->EG_AGENCIA+SEG->EG_CONTA == SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA }}},SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA, "SA6")
EndIf
Return lRet





Static Function posvalid(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local cCx1    := ""
Local cCxInc  := "" 

Local lRet    :=.T.

If nOpcx == MODEL_OPERATION_DELETE .And. GetRemoteType() != -1 
	lRet = preactivate(oMdl)
ElseIf nOpcx == MODEL_OPERATION_UPDATE
	//....
ElseIf nOpcx == MODEL_OPERATION_INSERT
	// Validacoes especificas da integracao com o modulo FIRSTLOJA
	If AliasInDic( "SLF" )  
		cCx1 := GetMv("MV_CXLOJA")
		cCxInc:=M->A6_BANCO+"/"+M->A6_AGENCIA+"/"+M->A6_CONTA
		If cCx1==cCxInc
			lRet:=.F.
			Help(2,"NOINCLUI",STR0013,STR0014) //"Codigo restrito","Este código não pode ser utilizado pois está reservado para caixa geral do Loja"
		EndIf
	EndIf 	              
	
	If lRet          
		dbSelectArea("SEG")
		dbSetOrder(1)   
		dbSeek(xFilial("SEG")+M->A6_BANCO+M->A6_AGENCIA+M->A6_CONTA)
		If SEG->(Eof())
			RecLock("SEG",.T.)
			SEG->EG_FILIAL 	:= xFilial("SEG")
			SEG->EG_CODIGO  := M->A6_BANCO
			SEG->EG_AGENCIA	:= M->A6_AGENCIA
			SEG->EG_CONTA	:= M->A6_CONTA
			SEG->EG_SUBCTA	:= "001"
			SEG->EG_EXTEN   := "REM"
			SEG->EG_ULTDSK 	:= "000001"
			SEG->(MsUnlock())
		EndIf
	
	EndIf
EndIf

Return lRet

Static Function commit(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet      := .T.
Local cFilCod

lRet := FWFormCommit( oMdl ) // Salva o Model

If lRet .And. nOpcx == MODEL_OPERATION_DELETE
	cFilCod := xFilial("SE8")
	dbSelectArea("SE8")
	dbSetOrder(1)
	If dbSeek(cFilCod+SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA)			
		While !SE8->( Eof() ) .And. cFilCod == SE8->E8_FILIAL .And. SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA == SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA
			RecLock("SE8",.F.,.T.)
			SE8->( dbDelete() ) 
			SE8->( MsUnlock() ) 
			SE8->( dbSkip() ) 
		EndDo 
	EndIf
Endif

Return lRet