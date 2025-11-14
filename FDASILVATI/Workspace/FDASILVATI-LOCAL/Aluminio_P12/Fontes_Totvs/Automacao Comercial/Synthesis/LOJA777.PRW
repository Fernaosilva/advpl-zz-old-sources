#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOJA777.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA777
Interface tabela intermediaria importação

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------	
Function LOJA777()
 
Local oBrowse	:= FWMBrowse():New()        // Objeto do Browse

oBrowse:SetAlias("MEY")       

oBrowse:SetDescription(STR0001)  	//"Interface tabela intermediaria importação"

oBrowse:Activate()

Return NIL 

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef
Rotina para montagem do menu de opcoes

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.LOJA777' OPERATION 2 ACCESS 0		// "Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.LOJA777' OPERATION 4 ACCESS 0    	// "Alterar"
                                                          
Return aRotina   

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Rotina para criacao do Model do de-para (MEY)

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruMEY 	:= FWFormStruct( 1, "MEY" )						// Cria as estruturas a serem usadas no Modelo de Dados
Local oModel	:= Nil											// Modelo de dados construido  
Local bCommit  := { |oModel| Lj777Cmt( oModel ) } 				// Grava os dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria model da rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := MPFormModel():New("LOJA777",,, bCommit)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona componente de formulario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields( 'MEYMASTER',, oStruMEY )
                                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave primaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                                                          
oModel:SetPrimaryKey( { "MEY_FILIAL", "MEY_STFLAG", "MEY_ECWS", "MEY_ECMETO", "MEY_ECCCHV" } )
                                                                                                                                                                                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do Modelo de Dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetDescription( STR0001 ) 	// "Parametros por Loja"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao dos Componentes do Modelo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel( 'MEYMASTER' ):SetDescription( STR0001 )   // "Parametros por Loja"

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Rotina para criacao da View do de-para (MEY)

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "LOJA777" )   	 	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruMEY := FWFormStruct( 2, "MEY" )  		// Cria as estruturas a serem usadas na View
Local oView		:= FWFormView():New()  				// Cria o objeto de View

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona controle do tipo formulario (antiga Enchoice)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddField( 'VIEW_MEY', oStruMEY, 'MEYMASTER' ) 

oView:CreateHorizontalBox( 'TELA', 100 )

oView:SetOwnerView( 'VIEW_MEY', 'TELA' ) 

Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} Lj777Cmt
Rotina para gravacao dos dados

@param oModel	Modelo de dados

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function Lj777Cmt(oModel)

Local aArea			:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local lRet			:= .T.
Local lIntPOS 		:= (SuperGetMV("MV_LJSYNT",,"0") == "1") 
     
//Grava os dados
lRet := FWFormCommit(oModel) 

RestArea( aArea )

Return lRet   