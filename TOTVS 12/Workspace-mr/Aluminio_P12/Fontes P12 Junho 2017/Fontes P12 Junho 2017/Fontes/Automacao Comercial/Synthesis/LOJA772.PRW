#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOJA772.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA772
Cadastro dos Prefixos dos Cartoes

@author Carlos.Gorgulho
@since 17/07/2014
@version P11.80
*/
//-------------------------------------------------------------------	
Function LOJA772()
 
Local oBrowse	:= FWMBrowse():New()        // Objeto do Browse

oBrowse:SetAlias("MGI")

oBrowse:SetDescription(STR0001)  	//"Cadastro dos prefixos cartoes"

oBrowse:Activate()

Return NIL 

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef
Rotina para montagem do menu de opcoes

@author Carlos.Gorgulho
@since 17/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.LOJA772' OPERATION 2 ACCESS 0		// "Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.LOJA772' OPERATION 3 ACCESS 0    	// "Incluir"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.LOJA772' OPERATION 4 ACCESS 0    	// "Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.LOJA772' OPERATION 5 ACCESS 0    	// "Excluir"
                                                          
Return aRotina   

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Rotina para criacao do Model do cadastro de prefixos dos cartoes(MGI)

@author Carlos.Gorgulho
@since 17/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruMGI 	:= FWFormStruct( 1, "MGI" )						// Cria as estruturas a serem usadas no Modelo de Dados
Local oModel	:= Nil											// Modelo de dados construido  
Local bCommit  := { |oModel| Lj772Cmt( oModel ) } 				// Grava os dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria model da rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := MPFormModel():New("LOJ772",,, bCommit)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona componente de formulario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields( 'MGIMASTER',, oStruMGI )
                                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave primaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetPrimaryKey( { "MGI_FILIAL", "MGI_CDPRFX " } )
                                                                                                                                                                                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do Modelo de Dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetDescription( STR0001 ) 	// "Cadastro de prefixos cartoes"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao dos Componentes do Modelo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel( 'MGIMASTER' ):SetDescription( STR0001 )   // "Cadastro de prefixos cartoes"

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Rotina para criacao da View do cadastro de prefixos cartoes(MGI)

@author Carlos.Gorgulho
@since 17/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "LOJA772" )   	 	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruMGI := FWFormStruct( 2, "MGI" )  		// Cria as estruturas a serem usadas na View
Local oView	   := FWFormView():New()  				// Cria o objeto de View

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona controle do tipo formulario (antiga Enchoice)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddField( 'VIEW_MGI', oStruMGI, 'MGIMASTER' ) 

oView:CreateHorizontalBox( 'TELA', 100 )

oView:SetOwnerView( 'VIEW_MGI', 'TELA' ) 

Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} Lj772Cmt
Rotina para gravacao dos dados

@param oModel	Modelo de dados

@author Carlos.Gorgulho
@since 17/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function Lj772Cmt(oModel)

Local aArea			:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local lRet			:= .T.
Local lIntPOS 		:= (SuperGetMV("MV_LJSYNT",,"0") == "1") 
     
If nOperation == MODEL_OPERATION_UPDATE .AND. lIntPOS .And. MGI->(FieldPos("MGI_POSFLG") > 0) .And. MGI->(FieldPos("MGI_POSDTE") > 0) .And. (MGI->MGI_POSFLG == "1")
   oModel:GetModel("MGIMASTER"):SetValue("MGI_POSDTE",CtoD(""))
Endif

//Grava os dados
lRet := FWFormCommit(oModel) 

RestArea( aArea )

Return lRet   