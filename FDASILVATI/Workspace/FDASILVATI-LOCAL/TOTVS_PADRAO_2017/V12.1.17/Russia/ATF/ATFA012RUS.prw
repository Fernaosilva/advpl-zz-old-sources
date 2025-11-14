#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "ATFA012.CH"

#DEFINE SOURCEFATHER "ATFA012"

/*/{Protheus.doc} ATFA012RUS
ATFA012RUS

@author Felipe Morais
@since 28/02/2016
@version P12/MA3 - Russia
/*/
Function ATFA012RUS()
Local oBrowse as Object

Private cCadastro as Character
Private aRotina as ARRAY

aRotina		:= {}
cCadastro := STR0092//'Atualização de Ativos Imobilizados'

SetKey( VK_F12, { || Pergunte("AFA012",.T.) } )

oBrowse := BrowseDef()
oBrowse:Activate()
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Browse definition

@author Felipe Morais
@since 28/02/2016
@version P12/MA3 - Russia
/*/
//-------------------------------------------------------------------

Static Function BrowseDef()
Local oBrowse as Object
oBrowse := FWLoadBrw(SOURCEFATHER)
Return oBrowse

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
MenuDef definition

@author Felipe Morais
@since 28/02/2016
@version P12/MA3 - Russia
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
Local aRotina	AS ARRAY
Local aRotCons	AS ARRAY
aRotina := FWLoadMenuDef(SOURCEFATHER)

ADD OPTION aRotina TITLE STR0149 ACTION 'RU01S01' OPERATION 2 ACCESS 0	//"History"

aRotCons	:= {}
ADD OPTION aRotCons TITLE STR0150 ACTION 'RU01T02I("C")' OPERATION 4 ACCESS 0	//"Conservation"
ADD OPTION aRotCons TITLE STR0151 ACTION 'RU01T02I("D")' OPERATION 4 ACCESS 0	//"Desconservation"
ADD OPTION aRotCons TITLE STR0149 ACTION 'RU01T02I("H")' OPERATION 2 ACCESS 0	//"History"

aAdd(aRotina, {STR0150, aRotCons, 0, 8, 0, Nil, Nil, Nil})	//"Conservation"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef definition

@author Felipe Morais
@since 28/02/2016
@version P12/MA3 - Russia
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel as Object
Local oEvent as Object

oModel := FWLoadModel(SOURCEFATHER) 
//oEvent := ATFA012EVRUS():New()
	
//oModel:InstallEvent("RUSSIA",,oEvent)	
Pergunte("AFA012", .F.)
If MV_PAR07 == 2
	oModel:GetModel( 'SN3DETAIL' ):SetLoadFilter( , " N3_DTBAIXA = ' ' " )
EndIf

Return(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef definition

@author Felipe Morais
@since 28/02/2016
@version P12/MA3 - Russia
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView as Object
oView := FWLoadView(SOURCEFATHER) 
Return (oView)

//merge branch 12.1.19