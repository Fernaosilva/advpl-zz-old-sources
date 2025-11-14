#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA014.CH'
Static	cDescr	:=	''
/*/{Protheus.doc} TURA014
Função de cadastro de Navios.
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
/*/
Function TURA014()
	
	Local	oBrowse	:=	FwMBrowse():New()
	Local	cAlias	:=	'G4H'
	
	oBrowse:SetAlias( cAlias )
	
	If SX2->( DbSeek( cAlias ) )
		
		oBrowse:SetDescription( cDescr := Capital( X2Nome() ) )
		
	End If
	
	oBrowse:Activate()
	
Return

/*/{Protheus.doc} MENUDEF
Função que monta o Menu de Rotinas do Cadastro de Navios
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
/*/
Static Function MenuDef()
	
	Local aRotina := {}
	
	ADD OPTION aRotina Title STR0001	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0 // Pesquisa
	ADD OPTION aRotina Title STR0002	ACTION 'VIEWDEF.TURA014'	OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina Title STR0003	ACTION 'VIEWDEF.TURA014'	OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina Title STR0004	ACTION 'VIEWDEF.TURA014'	OPERATION 4 ACCESS 0 // Alterar
	ADD OPTION aRotina Title STR0005	ACTION 'VIEWDEF.TURA014'	OPERATION 5 ACCESS 0 // Excluir
	ADD OPTION aRotina Title STR0006	ACTION 'VIEWDEF.TURA014'	OPERATION 8 ACCESS 0 // Imprimir
	ADD OPTION aRotina Title STR0007	ACTION 'VIEWDEF.TURA014'	OPERATION 9 ACCESS 0 // Copiar
	
Return aRotina

/*/{Protheus.doc} MODELDEF
Função que monta o Modelo de Dados do cadastro de Navios
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
/*/
Static Function ModelDef()
	
	Local	oModel	:=	MpFormModel():New( 'TURA014', , { | oModel | TudoOk( oModel ) } )
	Local	oStruct	:=	FWFormStruct( 1, 'G4H' )
	
	oModel:AddFields( 'MASTER', , oStruct )
	oModel:SetDescription( cDescr )
	oModel:GetModel( 'MASTER' ):SetDescription( STR0008 ) //Dados do Cadastro de  Navios
	
Return oModel

/*/{Protheus.doc} VIEWDEF
Função que monta a View de Dados do cadastro de Navios
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
/*/
Static Function ViewDef()
	
	Local	oModel	:=	FWLoadModel( 'TURA014' )
	Local	oStruct	:=	FWFormStruct( 2, 'G4H' )
	Local	oView	:=	FWFormView():New()
	
	oView:SetModel( oModel )
	oView:AddField( 'VIEW', oStruct, 'MASTER' )
	oView:CreateHorizontalBox( 'TELA', 100 )
	oView:SetOwnerView( 'VIEW', 'TELA' )
	
Return oView
/*/{Protheus.doc} TudoOk
Função que verifica se o código de Navio já existe para o Fornecedor.
@author	Elton Teodoro Alves
@since 22/04/2015
@version 1.0
@param oModel, objeto, Modelo de dados da Field
@return Lógico Retorno da validação do modelo de dados
/*/
Static Function TudoOk( oModel )
	
	Local	lRet		:=	.T.
	Local	nOperation	:=	oModel:GetOperation()
	Local	aArea		:=	GetArea()
	
	If cValToChar( nOperation ) $ '3'
		
		DbSelectArea( 'G4H' )
		DbSetOrder( 2 )
		
		If DbSeek(;
				xFilial( 'G4H' ) +;
				oModel:GetModel( 'MASTER' ):GetValue( 'G4H_FORNEC' ) +;
				oModel:GetModel( 'MASTER' ):GetValue( 'G4H_LOJA' ) +;
				oModel:GetModel( 'MASTER' ):GetValue( 'G4H_CODIGO' ) )
			
			Help( ,, 'Help',, STR0009, 1, 0 ) // Já Existe este Código cadastrado para este Fornecedor.
			
			lRet := .F.
			
		End If
		
		RestArea( aArea )
		
	End If
	
Return lRet
