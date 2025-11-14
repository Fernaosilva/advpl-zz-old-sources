#INCLUDE "JURA166.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA166
Alter. Processos Encerrados

@author Juliana Iwayama Velho
@since 05/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA166(cProcesso)
Local oBrowse
              
Default cProcesso := ''

oBrowse := FWMBrowse():New()     
oBrowse:SetMenuDef('JURA093')
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NUV" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NUV" )
JurSetBSize( oBrowse )

If !Empty(cProcesso) 
  oBrowse:SetFilterDefault(" NUV_CAJURI == '" + cProcesso + "'" )	  
Endif  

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

@author Juliana Iwayama Velho
@since 05/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA166", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA166", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA166", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA166", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Alter. Processos Encerrados

@author Juliana Iwayama Velho
@since 05/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA166" )
Local oStruct := FWFormStruct( 2, "NUV" )

JurSetAgrp( 'NUV',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA166_VIEW", oStruct, "NUVMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA166_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Alter. Processos Encerrados"
oView:EnableControlBar( .T. )  


Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Alter. Processos Encerrados

@author Juliana Iwayama Velho
@since 05/08/09
@version 1.0

@obs NUVMASTER - Dados do Alter. Processos Encerrados

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NUV" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA166", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUVMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Alter. Processos Encerrados"
oModel:GetModel( "NUVMASTER" ):SetDescription( STR0009 ) // "Dados de Alter. Processos Encerrados"
JurSetRules( oModel, "NUVMASTER",, "NUV",, "JURA166" )

Return oModel

