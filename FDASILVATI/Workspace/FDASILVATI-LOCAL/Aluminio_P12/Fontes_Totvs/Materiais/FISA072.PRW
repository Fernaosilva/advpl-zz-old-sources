#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"                                        
#INCLUDE "FISA072.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} FISA072
Cadastro de Codigos de Reflexos da Apuracao de ICMS

@author Luccas Curcio
@since 07/04/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function FISA072()
Local   oBrowse

If AliasInDic('CE0')
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "CE0" )
	oBrowse:SetDescription( STR0001 ) //"Códigos de Reflexo - Apuração de ICMS"
	oBrowse:Activate()
Else
	Alert( STR0002 )	//"Tabela CE0 não existe no Dicionário de Dados!"
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@return FWMVCMenu - Opcoes de menu

@author Luccas Curcio
@since 07/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef
Return FWMVCMenu( "FISA072" )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Luccas Curcio
@since 07/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef
Local oModel
Local oStruCE0 := FWFormStruct( 1 , "CE0" )    

oModel	:=	MPFormModel():New( 'FISA072' , , { |oModel| X72VldForm( oModel ) } )
oModel:AddFields( 'FISA072' , , oStruCE0 )
oModel:SetPrimaryKey( { 'CE0_FILIAL' } , { 'CE0_CODIGO' } )
oModel:SetDescription( STR0001 ) //"Códigos de Reflexo - Apuração de ICMS"

oStruCE0:SetProperty( 'CE0_CODIGO' 	, MODEL_FIELD_WHEN		, {|| (oModel:GetOperation()==3) })
oStruCE0:SetProperty( 'CE0_PROPRI' 	, MODEL_FIELD_WHEN		, {|| (oModel:GetOperation()==3) })
oStruCE0:SetProperty( 'CE0_CODIGO' 	, MODEL_FIELD_OBRIGAT	, .T.)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Luccas Curcio
@since 07/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef
Local oView		:= FWFormView():New()
Local oModel	:= FWLoadModel( 'FISA072' )
Local oStruCE0	:= FWFormStruct( 2 , 'CE0' )

oView:SetModel( oModel )
oView:AddField( 'VIEW_CE0' , oStruCE0 , 'FISA072' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_CE0' , 'TELA' )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ChkCE0PK
Valida Primary Key do Modelo da tabela CE0

@return lRet -> Indica se a chave eh valida

@author Luccas Curcio
@since 07/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function X72VldForm( oModel )
Local lRet			:=	.T.
Local cCodigo		:=	oModel:GetValue ( 'FISA072' , 'CE0_CODIGO' )
	
If oModel:GetOperation() == 3  //Inclusão
	
	DbSelectArea( 'CE0' )
	CE0->( DbSetOrder ( 1 ) )
	
	If CE0->( MsSeek( xFilial( 'CE0' ) + cCodigo ) )
		lRet := .F.
		Help("" , 1 , 'Help' , 'Help' , STR0003 , 1 , 0 ) //"Código de reflexo já cadastrado!"
	Endif
	
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} X72VRefelx
Função que irá retornar a lista do combo para o campo CE0_NFVALO

@author Erick G Dias
@since 20/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function X72VRefelx()

Local cRet	:= ''
cRet	:= '1=ICMS;2=Complem.;3=Merc.;4=Antecip.;5=Crd.Pres.;6=Solid.;7=Est.Cred.;8=Difer.;9=Calc.;A=Fecp;B=Fecp-ST;'
cRet	+= 'C=Fre.Aut.;D=Dif.Dest.EC87/15;E=Dif.Orig.EC87/15;F=FECP EC87/15;G=Ajuste.ICMS.ST;H=Antecip.Subseq;I=Ressarcimento'

Return cRet



