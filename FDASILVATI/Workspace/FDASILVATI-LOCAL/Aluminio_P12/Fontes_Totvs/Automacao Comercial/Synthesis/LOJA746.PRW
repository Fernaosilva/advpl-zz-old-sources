#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOJA746.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA746
Cadastro de Parametros por Loja

@author Leandro.Moura
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------	
Function LOJA746()
 
Local oBrowse	:= FWMBrowse():New()        // Objeto do Browse

oBrowse:SetAlias("MGE")       

oBrowse:SetDescription(STR0001)  	//"Parametros por loja"

oBrowse:Activate()

Return NIL 

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef
Rotina para montagem do menu de opcoes

@author Leandro.Moura
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.LOJA746' OPERATION 2 ACCESS 0		// "Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.LOJA746' OPERATION 3 ACCESS 0    	// "Incluir"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.LOJA746' OPERATION 4 ACCESS 0    	// "Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.LOJA746' OPERATION 5 ACCESS 0    	// "Excluir"
                                                          
Return aRotina   

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Rotina para criacao do Model do de-para (MGE)

@author Leandro.Moura
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruMGE 	:= FWFormStruct( 1, "MGE" )						// Cria as estruturas a serem usadas no Modelo de Dados
Local oModel	:= Nil											// Modelo de dados construido  
Local bCommit  := { |oModel| Lj746Cmt( oModel ) } 				// Grava os dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria model da rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := MPFormModel():New("LOJ746",,, bCommit)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona componente de formulario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields( 'MGEMASTER',, oStruMGE )
                                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave primaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetPrimaryKey( { "MGE_FILIAL", "MGE_FPGTO" } )
                                                                                                                                                                                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do Modelo de Dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetDescription( STR0001 ) 	// "Parametros por Loja"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao dos Componentes do Modelo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel( 'MGEMASTER' ):SetDescription( STR0001 )   // "Parametros por Loja"

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Rotina para criacao da View do de-para (MGE)

@author Leandro.Moura
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "LOJA746" )   	 	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruMGE := FWFormStruct( 2, "MGE" )  		// Cria as estruturas a serem usadas na View
Local oView		:= FWFormView():New()  				// Cria o objeto de View

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona controle do tipo formulario (antiga Enchoice)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddField( 'VIEW_MGE', oStruMGE, 'MGEMASTER' ) 

oView:CreateHorizontalBox( 'TELA', 100 )

oView:SetOwnerView( 'VIEW_MGE', 'TELA' ) 

Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} Lj746Cmt
Rotina para gravacao dos dados

@param oModel	Modelo de dados

@author Leandro.Moura
@since 25/06/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function Lj746Cmt(oModel)

Local aArea			:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local lRet			:= .T.
Local lIntPOS 		:= (SuperGetMV("MV_LJSYNT",,"0") == "1") 
     
If nOperation == MODEL_OPERATION_UPDATE .AND. lIntPOS .And. MGE->(FieldPos("MGE_POSFLG") > 0) .And. MGE->(FieldPos("MGE_POSDTE") > 0) .And. (MGE->MGE_POSFLG == "1")
   oModel:GetModel("MGEMASTER"):SetValue("MGE_POSDTE",CtoD(""))
Endif

//Grava os dados
lRet := FWFormCommit(oModel) 

RestArea( aArea )

Return lRet   