#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA430.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA430

Cadastro de Tributos.

@Author	Felipe C. Seolin
@Since		07/03/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFA430()

Local oBrowse	as object

oBrowse	:=	FWmBrowse():New()

oBrowse:SetDescription( STR0001 ) //"Cadastro de Tributos"
oBrowse:SetAlias( "T0J" )
oBrowse:SetCacheView( .F. )
oBrowse:SetMenuDef( "TAFA430" )

T0J->( DBSetOrder( 2 ) )

oBrowse:Activate()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Função genérica MVC com as opções de menu.

@Return	aRotina - Array com as opções de menu.

@Author	Felipe C. Seolin
@Since		07/03/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aRotina	as array

aRotina	:=	xFunMnuTAF( "TAFA430" )

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef

Função genérica MVC do modelo.

@Return	oModel - Objeto do modelo MVC

@Author	Felipe C. Seolin
@Since		07/03/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruT0J	as object
Local oModel		as object

oStruT0J	:=	FWFormStruct( 1, "T0J" )
oModel		:=	MPFormModel():New( "TAFA430",, { |oModel| ValidModel( oModel ) } )

oModel:AddFields( "MODEL_T0J", /*cOwner*/, oStruT0J )
oModel:GetModel( "MODEL_T0J" ):SetPrimaryKey( { "T0J_CODIGO" } )

Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Função genérica MVC da view.

@Return	oView - Objeto da view MVC

@Author	Felipe C. Seolin
@Since		07/03/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel		as object
Local oView		as object
Local oStruT0Ja	as object
Local oStruT0Jb	as object
Local cTributo	as character
Local cIRPJ		as character
Local cCSLL		as character
Local cCmpFil		as character
Local aAreaC3S	as array
Local aButtons	as array
Local lOk			as logical
Local lClose		as logical

oModel		:=	FWLoadModel( "TAFA430" )
oView		:=	FWFormView():New()
oStruT0Ja	:=	Nil //Estrutura para campos comuns dos tributos
oStruT0Jb	:=	Nil //Estrutura para campos específicos dos tributos
cTributo	:=	""
cIRPJ		:=	"T0J_ALADIR|T0J_PARCIS|T0J_ALIQL1|T0J_DALIQ1|T0J_ALIQL2|T0J_DALIQ2|T0J_ALIQL3|T0J_DALIQ3|T0J_ALIQL4|T0J_DALIQ4|"
cCSLL		:=	"T0J_ALIQL1|T0J_DALIQ1|T0J_ALIQL2|T0J_DALIQ2|T0J_ALIQL3|T0J_DALIQ3|T0J_ALIQL4|T0J_DALIQ4|"
cCmpFil	:=	cIRPJ + cCSLL //Filtro de campos específicos dos tributos
aAreaC3S	:=	C3S->( GetArea() )
aButtons	:=	{}
lOk			:=	.T.
lClose		:=	.T.

//Tratamento para diferenciar a inclusão das outras manutenções
If ( Type( "INCLUI" ) <> "U" ) .and. INCLUI .and. AllTrim( FunName() ) == "TAFA430
	aAdd( aButtons, { 1, .T., { |x| lClose := .F., x:oWnd:End() } } )

	lOk := PergTAF( "TAFA430", STR0002, { STR0003 }, aButtons, { || .T. },,, .F. ) //##"Parâmetros..." ##"Tributos"

	While lClose
		lOk := .F.
		Help( ,, "HELP",, STR0004, 1, 0 ) //"É necessário informar o Tributo para definição das informações a serem exibidas no cadastro."
		lOk := PergTAF( "TAFA430", STR0002, { STR0003 }, aButtons, { || .T. },,, .F. ) //##"Parâmetros..." ##"Tributos"
	EndDo

	If lOk
		C3S->( DBSetOrder( 3 ) )

		If C3S->( MsSeek( xFilial( "C3S" ) + PadR( MV_PAR01, TamSX3( "C3S_ID" )[1] ) ) )
			cTributo := C3S->C3S_CODIGO
		EndIf
	EndIf
Else
	C3S->( DBSetOrder( 3 ) )

	If C3S->( MsSeek( xFilial( "C3S" ) + T0J->T0J_TPTRIB ) )
		cTributo := C3S->C3S_CODIGO
	EndIf
EndIf

RestArea( aAreaC3S )

oView:SetModel( oModel )

oStruT0Ja := FWFormStruct( 2, "T0J", { |x| !( AllTrim( x ) $ cCmpFil ) } ) //Estrutura para campos comuns dos tributos
oView:AddField( "VIEW_T0Ja", oStruT0Ja, "MODEL_T0J" )
oView:EnableTitleView( "VIEW_T0Ja", STR0005 ) //"Dados do Tributo"

If cTributo == "19" //IRPJ
	oStruT0Jb := FWFormStruct( 2, "T0J", { |x| AllTrim( x ) $ cIRPJ } ) //Estrutura para campos específicos do tributo IRPJ
	oView:AddField( "VIEW_T0Jb", oStruT0Jb, "MODEL_T0J" )
	oView:EnableTitleView( "VIEW_T0Jb", STR0006 ) //"Informações de específicas IRPJ"
ElseIf cTributo == "18"  //CSLL
	oStruT0Jb := FWFormStruct( 2, "T0J", { |x| AllTrim( x ) $ cCSLL } ) //Estrutura para campos específicos do tributo CSLL
	oView:AddField( "VIEW_T0Jb", oStruT0Jb, "MODEL_T0J" )
	oView:EnableTitleView( "VIEW_T0Jb", STR0007 ) //"Informações de específicas CSLL"
EndIf

oView:CreateHorizontalBox( "FIELDST0Ja", 40 )
oView:SetOwnerView( "VIEW_T0Ja", "FIELDST0Ja" )

If oStruT0Jb <> Nil
	oView:CreateHorizontalBox( "FIELDST0Jb", 60 )
	oView:SetOwnerView( "VIEW_T0Jb", "FIELDST0Jb" )
EndIf

oStruT0Ja:RemoveField( "T0J_ID" )

Return( oView )

//---------------------------------------------------------------------
/*/{Protheus.doc} ValidModel

Validação dos dados, executado no momento da confirmação do modelo.

@Param		oModel - Modelo de dados

@Return	lRet - Indica se todas as condições foram respeitadas

@Author	Felipe C. Seolin
@Since		07/03/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ValidModel( oModel )

Local oModelT0J	as object
Local nOperation	as numeric
Local lRet			as logical

oModelT0J	:=	oModel:GetModel( "MODEL_T0J" )
nOperation	:=	oModel:GetOperation()
lRet		:=	.T.

If nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE
	If oModelT0J:GetValue( "T0J_TPALIQ" ) == "2" .and. Empty( oModelT0J:GetValue( "T0J_VLALIQ" ) )
		lRet := .F.
		Help( ,, "HELP",, STR0008, 1, 0 ) //"O campo 'Valor Alíq.' é obrigatório quando 'Tipo Alíq' estiver preenchido com '2=Fixa'."
	EndIf
EndIf

Return( lRet )