#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOJA758A.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
View do de-para de Perfil de usuario

@author Carlos.Gorgulho
@since 29/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "LOJA758" )   	 	// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oStruMGA := FWFormStruct( 2, "MGA" )  		// Cria as estruturas a serem usadas na View
Local oView	   := FWFormView():New()  				// Cria o objeto de View

// Define qual Modelo de dados sera utilizado
oView:SetModel( oModel )     

//Altera o titulo dos campos
oStruMGA:SetProperty( "MGA_ORIGEM", MVC_VIEW_TITULO  ,STR0001+"->1=Admin/2=Advanc/3=Basic") 			//"Perfil"

oStruMGA:SetProperty( "MGA_PROTHE", MVC_VIEW_TITULO  ,STR0002)		//"Nome do Usuario"
oStruMGA:SetProperty( "MGA_PROTHE", MVC_VIEW_LOOKUP ,"USRSIN")	

oStruMGA:SetProperty( "MGA_TIPO", MVC_VIEW_CANCHANGE ,.F.)

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//쿌diciona controle do tipo formulario (antiga Enchoice)�
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
oView:AddField( 'VIEW_MGA', oStruMGA, 'MGAMASTER' ) 

oView:CreateHorizontalBox( 'TELA', 100 )

oView:SetOwnerView( 'VIEW_MGA', 'TELA' ) 

Return oView