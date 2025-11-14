#INCLUDE "MATA963.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MATA963   ³ Autor ³ Microsiga - Fiscal    ³ Data ³04/04/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao cadastral da tabela CDN - Relacionamento códigos de  ³±±
±±³          ³ serviço                                                    ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function MATA963()

Local oBrowse := Nil

oBrowse := FWMBrowse():New()
oBrowse:SetAlias( "CDN" )
oBrowse:SetDescription( STR0001 ) //"Relacionamento códigos de serviço"
oBrowse:Activate()

Return .T. 

//--------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Retorna o Modelo de dados da rotina de Cadastro de processos referenciados

@author flavio.luiz
@since 15/12/2017
/*/
//--------------------------------------------------------------------------
Static Function ModelDef()
Local oStruCDN := FwFormStruct( 1, "CDN" )
Local oModel   := MpFormModel():New( "MATA963MOD", , {|oModel| A963TudoOk( oModel ) } )

oModel:AddFields( "MATA963MOD", /*cOwner*/, oStruCDN )
oModel:SetDescription( STR0001 ) //"Relacionamento códigos de serviço"

Return oModel

//-----------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Retorna a View (tela) da rotina de Cadastro de processos referenciados

@author flavio.luiz
@since 15/12/2017
/*/
//-----------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FwLoadModel( "MATA963" )
Local oStruCDN := FwFormStruct( 2, "CDN" )
Local oView    := FwFormView():New()

oView:SetModel( oModel )
oView:AddField( "VIEW_CDN", oStruCDN, "MATA963MOD" )

oView:CreateHorizontalBox( "SUPERIOR", 100 )
oView:SetOwnerView( "VIEW_CDN", "SUPERIOR" )

Return oView

//----------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Retorna o Menu da rotina de Cadastro de processos referenciados

@author flavio.luiz
@since 15/12/2017
/*/
//----------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION "VIEWDEF.MATA963" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.MATA963" OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.MATA963" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.MATA963" OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} A963TudoOk
Funcao utilizada na validacao do registro

@return lRet	->	Permite alteracao do registro
/*/
//-------------------------------------------------------------------
Static Function A963TudoOk( oModel )
Local lRet := .T.
Local nOperation := oModel:GetOperation()
Local cCodISS    := oModel:GetValue( "MATA963MOD", "CDN_CODISS" )
Local cCodProd   := oModel:GetValue( "MATA963MOD", "CDN_PROD"   )

If (nOperation == MODEL_OPERATION_INSERT)
	DbSetOrder(1)
	If CDN->( dbSeek( xFilial( "CDN" ) + cCodISS + cCodProd ) ) 
		Help( " ", 1, "JAGRAVADO" )
		lRet := .F.
	EndIf
EndIf

Return lRet
