#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOJA771.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA771
Cadastro dos Planos de Pagto x Parcelas

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------	
Function LOJA771()
 
Local oBrowse	:= FWMBrowse():New()        // Objeto do Browse

oBrowse:SetAlias("MGH")       

oBrowse:SetDescription(STR0001)  	//"planos pagto x parcelas"

oBrowse:Activate()

Return NIL 

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef
Rotina para montagem do menu de opcoes

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.LOJA771' OPERATION 2 ACCESS 0		// "Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.LOJA771' OPERATION 3 ACCESS 0    	// "Incluir"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.LOJA771' OPERATION 4 ACCESS 0    	// "Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.LOJA771' OPERATION 5 ACCESS 0    	// "Excluir"
                                                          
Return aRotina   

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Rotina para criacao do Model do cadastro de plano pagto x parcelas(MGH)

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruMGH 	:= FWFormStruct( 1, "MGH" )						// Cria as estruturas a serem usadas no Modelo de Dados
Local oModel	:= Nil											// Modelo de dados construido  
Local bCommit  := { |oModel| Lj771Cmt( oModel ) } 				// Grava os dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria model da rotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel := MPFormModel():New("LOJ771",,, bCommit)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona componente de formulario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields( 'MGHMASTER',, oStruMGH )
                                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave primaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetPrimaryKey( { "MGH_FILIAL", "MGH_CDPLPG", "MGH_CDPLCT" } )
                                                                                                                                                                                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do Modelo de Dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:SetDescription( STR0001 ) 	// "plano de pagto x parcelas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao dos Componentes do Modelo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel( 'MGHMASTER' ):SetDescription( STR0001 )   // "plano de pagto x parcelas"

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Rotina para criacao da View do cadastro de plano de pagto x parcelas(MGH)

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "LOJA771" )   	 	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruMGH := FWFormStruct( 2, "MGH" )  		// Cria as estruturas a serem usadas na View
Local oView	   := FWFormView():New()  				// Cria o objeto de View

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona controle do tipo formulario (antiga Enchoice)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oView:AddField( 'VIEW_MGH', oStruMGH, 'MGHMASTER' ) 

oView:CreateHorizontalBox( 'TELA', 100 )

oView:SetOwnerView( 'VIEW_MGH', 'TELA' ) 

Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} Lj771Cmt
Rotina para gravacao dos dados

@param oModel	Modelo de dados

@author Carlos.Gorgulho
@since 03/07/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function Lj771Cmt(oModel)

Local aArea			:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local lRet			:= .T.
Local lIntPOS 		:= (SuperGetMV("MV_LJSYNT",,"0") == "1") 
     
If nOperation == MODEL_OPERATION_UPDATE .AND. lIntPOS .And. MGH->(FieldPos("MGH_POSFLG") > 0) .And. MGH->(FieldPos("MGH_POSDTE") > 0) .And. (MGH->MGH_POSFLG == "1")
   oModel:GetModel("MGHMASTER"):SetValue("MGH_POSDTE",CtoD(""))
Endif

//Grava os dados
lRet := FWFormCommit(oModel) 

RestArea( aArea )

Return lRet   