#INCLUDE 'sm2a060.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2A060  ³ Autor ³ Edson Maricate        ³ Data ³ 27-12-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutencao dos Codigos Fiscais de Operacao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//==============================================================================
Function SM2A060MVC()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('SFF')
oBrowse:SetDescription('Cadastro de CFOP')

oBrowse:Activate()

Return
//==============================================================================



//==============================================================================
Static Function ModelDef()
Local oStruSFF		:= FWFormStruct( 1, 'SFF')
Local bPreActive	:= { |oModel| M2060PreAct( oModel ) }
Local oModel		:= Nil

oModel := MPFormModel():New('SM2A060MVC', /*bPreValid*/, /*bPosValid*/, /*bCommit*/, /*bCancel*/ )
oModel:AddFields( 'SFFMASTER', /*cOwner*/, oStruSFF)
oModel:SetVldActivate( bPreActive )

oModel:SetDescription('Cadastro de CFOP')

Return oModel
//==============================================================================



//==============================================================================
Static Function ViewDef()
Local oModel   := modeldef()
Local oStruSFF := FWFormStruct( 2, 'SFF' )
Local oView

oView := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_SFF', oStruSFF, 'SFFMASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_SFF', 'TELA' )
oView:SetCloseOnOk({|| .T.})

Return oView
//==============================================================================




//==============================================================================
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM2A060MVC' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM2A060MVC' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM2A060MVC' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM2A060MVC' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.SM2A060MVC' OPERATION 8 ACCESS 0

Return aRotina

//==============================================================================
/*/{Protheus.doc} M2060PreAct
Função de Pré-Ativação do modelo de dados

@param		oModel	, Objeto, Estrutura do modelo de dados
@return		lRet	, Logico, Verdadeiro/Falso

@author		Jonatas Martins
@since		01/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M2060PreAct( oModel )

Local lRetVld		:= .T.
Local nOperation	:= oModel:GetOperation()
	
If nOperation == MODEL_OPERATION_DELETE	
	//--------------------------------------
	// Verifica relcionamentos dos registro
	//--------------------------------------
	lRetVld :=  SmCanDel(.T.,{	{"SF4",1,.F.,{|| SFF->FF_COD == SF4->F4_CF	}}	,;
								{"SD1",1,.F.,{|| SFF->FF_COD == SD1->D1_CFOP}}	,;
								{"SD2",1,.F.,{|| SFF->FF_COD == SD2->D2_CFOP}}	,;
								{"SC6",1,.F.,{|| SFF->FF_COD == SC6->C6_CFOP}} },;
								SFF->FF_COD,"SFF")
EndIf	

Return ( lRetVld )

//==============================================================================





