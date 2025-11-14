#INCLUDE 'JURA147.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA147
Tipos de Assuntos Jurídicos x Campos NSZ

@author Clóvis Eduardo Teixeira
@since 18/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA147()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( 'NUZ' )
oBrowse:SetLocate()

oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Ernani Forastieri
@since 18/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, 'PesqBrw'        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, 'VIEWDEF.JURA147', 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, 'VIEWDEF.JURA147', 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, 'VIEWDEF.JURA147', 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, 'VIEWDEF.JURA147', 0, 5, 0, NIL } ) // "Excluir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Tipos de Assuntos Jurídicos x Campos NSZ

@author Clóivs Eduardo Teixeira
@since 18/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( 'JURA147' )
Local oStruct := FWFormStruct( 2, 'NUZ' )

JurSetAgrp( 'NUZ',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA147_VIEW', oStruct, 'NUZMASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA147_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0007 ) // "Campos para Processo e Caso Juridico"
oView:EnableControlBar( .T. )

Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Tipos de Assuntos Jurídicos x Campos NSZ

@author Clóvis Eduardo Teixeira
@since 18/06/09
@version 1.0                                                   

@obs NUZMASTER - Dados do Campos Tipos de Assuntos Jurídicos x Campos NSZ
/*/
//-------------------------------------------------------------------
Static Function Modeldef()  
Local oModel     := NIL
Local oStructNUZ := FWFormStruct( 1, 'NUZ' )

oModel:= MPFormModel():New( 'JURA147',, { |oM| JURA147TOK( oM ) } )
oModel:AddFields( 'NUZMASTER', NIL, oStructNUZ, , )       

oModel:SetDescription( STR0007 ) // "Modelo de Dados de Tipos de Assuntos Jurídicos x Campos NSZ"
oModel:GetModel('NUZMASTER'):SetDescription( STR0008 ) // "Dados de Campos para Tipos de Assuntos Jurídicos x Campos NSZ"
JurSetRules( oModel, 'NUZMASTER',, 'NUZ' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA147TOK
Validacao Pos Model

@author Ernani Forastieri
@since 18/06/09
@version 1.0

@obs NUZMASTER - Dados do Campos para Processo e Caso Juridico
/*/
//-------------------------------------------------------------------
Static Function JURA147TOK( oModel )  
Local lRet := .T.

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA147CAMPO
Valid do campo NUZ_CAMPO

@author Jorge Luis Branco Martins Junior
@since 28/08/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA147CAMPO()  
Local lRet		:= .T.
Local aArea    	:= GetArea()

	lRet := JurExistSX3(FwfldGet('NUZ_CAMPO'))
	If lRet .And. !Empty(FwfldGet('NUZ_CTAJUR'))
		lRet := ExistChav("NUZ",FwfldGet('NUZ_CAMPO')+FwfldGet('NUZ_CTAJUR'),1)
	EndIf
	If lRet
		If SubStr(AllTrim(FwfldGet('NUZ_CAMPO')),1,3) <> "NSZ" .AND. SubStr(AllTrim(FwfldGet('NUZ_CAMPO')),1,3) <> "NT9" ;
		.AND. SubStr(AllTrim(FwfldGet('NUZ_CAMPO')),1,3) <> "NUQ" .AND. SubStr(AllTrim(FwfldGet('NUZ_CAMPO')),1,3) <> "NT4" ;
		.AND. SubStr(AllTrim(FwfldGet('NUZ_CAMPO')),1,3) <> "NTA" 
			lRet := .F.
		EndIf
	EndIf

RestArea( aArea )		
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J147VALD
Valida campo NUZ_CAMPO para acetar somente campos das tabelas definidas na aba Guia.

@author Wellington Coelho
@since 26/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J147VALD()
Local nA       := 0
Local nI       := 0
Local aArea    := GetArea()
Local lRet     := .T.
Local cTabelas := "NSZ,NT4,NTA"
Local oModel   := FWModelActive()

For nI := 1 To oModel:GetModel( "NYCDETAIL" ):Length()
    oModel:GetModel( "NYCDETAIL" ):GoLine( nI )
    If  !( oModel:GetModel( "NYCDETAIL" ):IsDeleted() ) .And. !Empty(oModel:GetModel( "NYCDETAIL" ):GetValue( "NYC_TABELA")) 
        ++nA
        cTabelas += "," + Alltrim(oModel:GetModel( "NYCDETAIL" ):GetValue( "NYC_TABELA"))
    EndIf
Next nI

Begin Sequence 
    
    If  !( lRet := (Left(M->NUZ_CAMPO,3) $ cTabelas) )
        JurMsgErro(STR0011 + cTabelas) //"Campo inválido. Selecione um campo das tabelas "
        Break	
    EndIf
			
    If  !( lRet := JurExistSX3(M->NUZ_CAMPO) )
        JurMsgErro(STR0012) //"O campo não existe. Selecione um campo existente."
        Break
    EndIf	

End Sequence

RestArea(aArea)

Return lRet