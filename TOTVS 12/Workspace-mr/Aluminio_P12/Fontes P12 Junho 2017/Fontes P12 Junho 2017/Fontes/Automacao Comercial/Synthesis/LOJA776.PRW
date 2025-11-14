#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOJA776.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA776
Interface tabela intermediaria exportação

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------	
Function LOJA776()
 
Local oBrowse	:= FWMBrowse():New()        // Objeto do Browse

oBrowse:SetAlias("MF3")       

oBrowse:SetDescription(STR0001)  	//"Interface tabela intermediaria exportação"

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

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.LOJA776' OPERATION 2 ACCESS 0		// "Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.LOJA776' OPERATION 4 ACCESS 0    	// "Alterar"

                                                          
Return aRotina   

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Rotina para criacao do Model do de-para (MF3)

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruMF3 	:= FWFormStruct( 1, "MF3" )						// Cria as estruturas a serem usadas no Modelo de Dados
Local oModel	:= Nil											// Modelo de dados construido  
Local bCommit  := { |oModel| Lj776Cmt( oModel ) } 				// Grava os dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria model da rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := MPFormModel():New("LOJA776",,, bCommit)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona componente de formulario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields( 'MF3MASTER',, oStruMF3 )
                                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave primaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetPrimaryKey( { "MF3_FILIAL", "MF3_ECFLAG", "MF3_ECSEQ" } )
                                                                                                                                                                                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do Modelo de Dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetDescription( STR0001 ) 	// "Parametros por Loja"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao dos Componentes do Modelo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel( 'MF3MASTER' ):SetDescription( STR0001 )   // "Parametros por Loja"

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Rotina para criacao da View do de-para (MF3)

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "LOJA776" )   	 	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruMF3 := FWFormStruct( 2, "MF3" )  		// Cria as estruturas a serem usadas na View
Local oView		:= FWFormView():New()  				// Cria o objeto de View

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona controle do tipo formulario (antiga Enchoice)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddField( 'VIEW_MF3', oStruMF3, 'MF3MASTER' ) 

oView:CreateHorizontalBox( 'TELA', 100 )

oView:SetOwnerView( 'VIEW_MF3', 'TELA' ) 

Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} Lj776Cmt
Rotina para gravacao dos dados

@param oModel	Modelo de dados

@author Carlos.Gorgulho
@since 16/12/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function Lj776Cmt(oModel)

Local aArea			:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local lRet			:= .T.
Local lIntPOS 		:= (SuperGetMV("MV_LJSYNT",,"0") == "1") 
     
//Grava os dados
lRet := FWFormCommit(oModel) 

RestArea( aArea )

Return lRet   