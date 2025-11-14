#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA054.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA054

Função de cadastro de Motivos de Reembolso.

@author	Elton Teodoro Alves
@since 		24/09/2015
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA054()
	
Local oBrowse	:=	FwMBrowse():New()
Local cAlias	:=	'G8P'

oBrowse:SetAlias( cAlias )
oBrowse:SetDescription( STR0009 )   // "Cadastro de Motivos de Reembolso"
oBrowse:Activate()
	
Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MENUDEF

Função que monta o Menu de Rotinas do Cadastro de Motivos de Reembolso

@author	Elton Teodoro Alves
@since 		24/09/2015
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()
	
Local aRotina := {}

ADD OPTION aRotina Title STR0001	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0 // Pesquisar
ADD OPTION aRotina Title STR0002	ACTION 'VIEWDEF.TURA054'	OPERATION 2 ACCESS 0 // Visualizar
ADD OPTION aRotina Title STR0003	ACTION 'VIEWDEF.TURA054'	OPERATION 3 ACCESS 0 // Incluir
ADD OPTION aRotina Title STR0004	ACTION 'VIEWDEF.TURA054'	OPERATION 4 ACCESS 0 // Alterar
ADD OPTION aRotina Title STR0005	ACTION 'VIEWDEF.TURA054'	OPERATION 5 ACCESS 0 // Excluir
ADD OPTION aRotina Title STR0006	ACTION 'VIEWDEF.TURA054'	OPERATION 8 ACCESS 0 // Imprimir
ADD OPTION aRotina Title STR0007	ACTION 'VIEWDEF.TURA054'	OPERATION 9 ACCESS 0 // Copiar
	
Return aRotina

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MODELDEF

Função que monta o Modelo de Dados do cadastro de Motivos de Reembolso

@author	Elton Teodoro Alves
@since 		24/09/2015
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()
	
Local oModel	:=	MpFormModel():New('TURA054')
Local oStruct	:=	FWFormStruct( 1, 'G8P')

oModel:AddFields('MASTER', , oStruct )
oModel:SetDescription( STR0009 )   // "Cadastro de Motivos de Reembolso"
oModel:GetModel('MASTER'):SetDescription( STR0008 ) // Dados do Cadastro de Motivos de Reembolso
	
Return oModel

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF

Função que monta a View de Dados do cadastro de Tipos de Vistos

@author	Elton Teodoro Alves
@since 		24/09/2015
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()
	
Local oModel	:= ModelDef()
Local oStruct	:= FWFormStruct( 2, 'G8P')
Local oView	:= FWFormView():New()

oView:SetModel( oModel )
oView:AddField('VIEW', oStruct, 'MASTER')
oView:CreateHorizontalBox('TELA', 100 )
oView:SetOwnerView('VIEW', 'TELA')
	
Return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntegDef

Função para chamar o Adapter para integração via Mensagem Única 

@sample 	IntegDef( cXML, nTypeTrans, cTypeMessage )
@param		cXml – O XML recebido pelo EAI Protheus
			cType – Tipo de transação
				'0'- para mensagem sendo recebida (DEFINE TRANS_RECEIVE)
				'1'- para mensagem sendo enviada (DEFINE TRANS_SEND) 
			cTypeMessage – Tipo da mensagem do EAI
				'20' – Business Message (DEFINE EAI_MESSAGE_BUSINESS)
				'21' – Response Message (DEFINE EAI_MESSAGE_RESPONSE)
				'22' – Receipt Message (DEFINE EAI_MESSAGE_RECEIPT)
				'23' - WhoIs Message (DEFINE EAI_MESSAGE_WHOIS)
@return  	aRet[1] – Variável lógica, indicando se o processamento foi executado com sucesso (.T.) ou não (.F.)
			aRet[2] – String contendo informações sobre o processamento
			aRet[3] – String com o nome da mensagem única deste cadastro                        
@author  	Thiago Tavares
@since   	29/10/2015
@version  	P12.1.8
/*/
//------------------------------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )

Local aRet := {}

aRet := TURI054( cXml, nTypeTrans, cTypeMessage )

Return aRet