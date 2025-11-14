#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA012.CH'
Static	cDescr	:=	''
/*/{Protheus.doc} TURA012
Função de cadastro de Tipos de Vistos.
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
/*/
Function TURA012()
	
	Local	oBrowse	:=	FwMBrowse():New()
	Local	cAlias	:=	'G4F'
	
	oBrowse:SetAlias( cAlias )
	
	If SX2->( DbSeek( cAlias ) )
		
		oBrowse:SetDescription( cDescr := Capital( X2Nome() ) )
		
	End If
	
	oBrowse:Activate()
	
Return

/*/{Protheus.doc} MENUDEF
Função que monta o Menu de Rotinas do Cadastro de Vistos
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
/*/
Static Function MenuDef()
	
	Local aRotina := {}
	
	ADD OPTION aRotina Title STR0001	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0 // Pesquisa
	ADD OPTION aRotina Title STR0002	ACTION 'VIEWDEF.TURA012'	OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina Title STR0003	ACTION 'VIEWDEF.TURA012'	OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina Title STR0004	ACTION 'VIEWDEF.TURA012'	OPERATION 4 ACCESS 0 // Alterar
	ADD OPTION aRotina Title STR0005	ACTION 'VIEWDEF.TURA012'	OPERATION 5 ACCESS 0 // Excluir
	ADD OPTION aRotina Title STR0006	ACTION 'VIEWDEF.TURA012'	OPERATION 8 ACCESS 0 // Imprimir
	ADD OPTION aRotina Title STR0007	ACTION 'VIEWDEF.TURA012'	OPERATION 9 ACCESS 0 // Copiar
	
Return aRotina

/*/{Protheus.doc} MODELDEF
Função que monta o Modelo de Dados do cadastro de Tipos de Vistos
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
/*/
Static Function ModelDef()
	
	Local	oModel	:=	MpFormModel():New( 'TURA012' )
	Local	oStruct	:=	FWFormStruct( 1, 'G4F' )
	
	oModel:AddFields( 'MASTER', , oStruct )
	oModel:SetDescription( cDescr )
	oModel:GetModel( 'MASTER' ):SetDescription( STR0008 ) // Dados do Cadastro de Vistos
	
Return oModel

/*/{Protheus.doc} VIEWDEF
Função que monta a View de Dados do cadastro de Tipos de Vistos
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
/*/
Static Function ViewDef()
	
	Local	oModel	:=	FWLoadModel( 'TURA012' )
	Local	oStruct	:=	FWFormStruct( 2, 'G4F' )
	Local	oView	:=	FWFormView():New()
	
	oView:SetModel( oModel )
	oView:AddField( 'VIEW', oStruct, 'MASTER' )
	oView:CreateHorizontalBox( 'TELA', 100 )
	oView:SetOwnerView( 'VIEW', 'TELA' )
	
Return oView
