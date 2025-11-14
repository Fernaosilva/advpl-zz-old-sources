#INCLUDE "AGRA800.CH"
#INCLUDE "PROTHEUS.ch"
#INCLUDE "FWMVCDEF.ch"

//--------------------------------------------------------------
/*{Protheus.doc} AGRA800
Cadastro de Culturas

@author Cleber Maldonado
@since 14/01/2013
**/
//--------------------------------------------------------------
Function AGRA800()
	Local aArea 	:= GetArea()
	Local oMBrowse	:= Nil
	
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias('NP3') // Define a Tabela que vai ser utilizada pelo browser
	//oMBrowse:SetMenuDef( "AGRA800" )
	oMBrowse:SetDescription("Cadastro de Culturas")
	//oMBrowse:DisableDetails()
	oMBrowse:Activate()// Ativa a Class
	
	RestArea(aArea)
	
Return (Nil)

//--------------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Retorna o Modelo de dados da rotina de Cadastro de Culturas

@author Cleber Maldonado
@since 14/01/2013
**/
//--------------------------------------------------------------------------
Static Function ModelDef()
	Local oModel   	:= Nil
	Local oStruNP3 	:= FwFormStruct( 1, "NP3" )//Cadastro de Culturas

	// Instancia o modelo de dados
	oModel := MpFormModel():New( 'AGRA800')

	//NPTMASTER é o identificador (ID) dado ao componente.
	oModel:AddFields("NP3MASTER",Nil,oStruNP3)

	//Adicionamos a descrição dos componentes do modelo de dados: NPTMASTER
	oModel:GetModel('NP3MASTER'):SetDescription(STR0001)
Return (oModel)

//----------------------------------------------------------------
/*{Protheus.doc} ViewDef
@author Cleber Maldonado
@since 14/01/2013
**/
//----------------------------------------------------------------
Static Function ViewDef()
	Local oView		:= Nil
	Local oModel	:= FwLoadModel( "AGRA800" )
	Local oStruNPE  := FwFormStruct( 2, "NP3" ) // Amostra do Lote de Sementes
               
	// Instancia a View
	oView := FwFormView():New()

	// Seta o modelo de dados
	oView:SetModel( oModel )

	// Adiciona os atributos da estrutura da view
	oView:AddField( 'VIEW_NP3', oStruNPE, 'NP3MASTER' )

	// Monta o box horizontal
	oView:CreateHorizontalBox( 'TOTAL', 100 )

	// Seta Owner da Interface
	oView:SetOwnerView( 'VIEW_NP3', 'TOTAL' )
	
Return oView

//----------------------------------------------------------------
/*{Protheus.doc} MenuDef
Retorna o Menu da rotina de Cadastro de Culturas

@author Cleber Maldonado
@since 14/01/2013
**/
//----------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	ADD OPTION aRotina Title OemToAnsi(STR0004)		Action 'VIEWDEF.AGRA800' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title OemToAnsi(STR0005)		Action 'VIEWDEF.AGRA800' OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title OemToAnsi(STR0006)		Action 'VIEWDEF.AGRA800' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title OemToAnsi(STR0007)		Action 'VIEWDEF.AGRA800' OPERATION 5 ACCESS 0
Return( aRotina )