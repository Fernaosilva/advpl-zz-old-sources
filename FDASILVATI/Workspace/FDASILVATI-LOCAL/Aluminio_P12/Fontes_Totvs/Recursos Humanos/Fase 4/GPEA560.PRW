#INCLUDE "GPEA560.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"  

//-------------------------------------------------------------------
/*/{Protheus.doc} GPEA560
Natureza Juridica

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
/*Function GPEA560()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias( "SQZ" )
oBrowse:SetLocate()
oBrowse:Activate()

Return NIL
*/
   

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100
Filtra os andamentos do assunto jurídico
Uso no cadastro de Andamentos.

@param 	cProcesso  	Código do Assunto Jurídico
@sample

@author Juliana Iwayama Velho
@since 23/07/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Function GPEA560( cFilMat )
Local oBrowse
                  
Default cFilMat := ''

oBrowse := FWMBrowse():New()
oBrowse:SetAlias( "SQZ" )                                    
oBrowse:SetDescription( STR0006 )//"Aportes Voluntarios/AFC"
oBrowse:SetLocate()    
oBrowse:SetMenuDef("GPEA560")           
If !Empty( cFilMat )       
	oBrowse:SetFilterDefault( "QZ_FILIAL + QZ_MAT == '" + cFilMat + "'" )
EndIf	                  
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
            [n,1] Nome a aparecer no cabecalho
            [[n,2] Nome da Rotina associada            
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

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.GPEA560", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.GPEA560", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.GPEA560", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.GPEA560", 0, 5, 0, NIL } ) //"Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Natureza Juridica

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView 
Local oModel  := FWLoadModel( "GPEA560" )
Local oStruct := FWFormStruct( 2, "SQZ", /*{ |cCampo| .t./.F. }*/ )

oView := FWFormView():New()     
oView:SetModel( oModel )
oView:AddField( "GPEA560_VIEW", oStruct, "SQZMASTER"  )   
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "GPEA560_VIEW", "FORMFIELD" )
oView:SetDescription( STR0006 ) //"Aportes Voluntarios/AFC"
oView:EnableControlBar( .T. )

Return oView     


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Natureza Juridica

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0

@obs SQZMASTER - Dados do Natureza Juridica

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructSQZ := FWFormStruct( 1, "SQZ" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "GPEA560", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "SQZMASTER", NIL, oStructSQZ, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0007 ) //"Modelo de Dados de Aportes Voluntarios/AFC"
oModel:GetModel( "SQZMASTER" ):SetDescription( STR0008 ) //"Dados de Aportes Voluntarios/AFC"

Return oModel