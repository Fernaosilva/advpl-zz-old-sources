#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEA900.CH"
#INCLUDE "INKEY.CH"

Static lIncluir:= .F.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEA900  ³ Autor ³ Jonatas A. T. Alves        ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Historico de Contratos                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEA900()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Esecifico                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador ³ Data     ³ FNC / Chamado  ³ Motivo da Alteracao               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Mohanad Odeh³13/03/2013³M12RH01 RQ3004  |Unificacao dos fontes V12          ³±±
±±³            ³          ³                |Removida as funcoes AjustaSX1 e Alt³±±
±±³Flavio Corr.³02/09/2014³TQMD57          |Retirada função de checagem  campo ³±±
±±³Claudinei S.³03/06/2016³TUQEKD          |Conversao do fonte para MVC        ³±±
±±³Claudinei S.³08/07/2016³TUP136/TUQEKD   |Merge da 12.1.12                   ³±±
±±³Cícero Alves³01/09/2017³DRHPAG-256	   |Incluido tratamento do campo 	   ³±±
±±³			   ³		  ³				   |RGE_CALENC, que define os encargos ³±±
±±³            ³          ³    		 	   |que serao calculados.			   ³±±
±±³Eduardo K.  ³28/09/2017³MPRIMESP-11588  |Ajuste em fTudoOKA90 para informar ³±±
±±³			   ³		  ³				   |o alias correto no ColumnPos       ³±±
±±³            ³          ³    		 	   |que serao calculados.			   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function GPEA900()
Local aArea			:= GetArea()
Local aCoors		:= FWGetDialogSize( oMainWnd )
Local aCMP			:= {}
Local cIdBrowse
Local cIdGrid
Local cX3Campo		:= ""
Local oPanelUp
Local oTela
Local oPanelDown
Local oRelacRGE
Local oDlgPrinc

Private oBrowseUp
Private oBrowseDwn

Define MsDialog oDlgPrinc Title OemToAnsi(STR0001) From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel  //"Historico de Contratos"

// Cria o conteiner onde serão colocados os paineis
oTela     := FWFormContainer():New( oDlgPrinc )
cIdBrowse := oTela:CreateHorizontalBox( 60 )
cIdGrid   := oTela:CreateHorizontalBox( 35 )

oTela:Activate( oDlgPrinc, .F. )

//Cria os paineis onde serao colocados os browses
oPanelUp  	:= oTela:GeTPanel( cIdBrowse )
oPanelDown	:= oTela:GeTPanel( cIdGrid )

// FWmBrowse Superior: Funcionarios
oBrowseUp:= FWmBrowse():New()
oBrowseUp:SetOwner( oPanelUp )                  	// Aqui se associa o browse ao componente de tela
oBrowseUp:SetDescription( OemToAnsi(STR0018) )	//"Funcionarios"
oBrowseUp:SetAlias( 'SRA' )
oBrowseUp  :SetMenuDef( '' )              			// Define de onde virao os botoes deste browse
oBrowseUp:DisableDetails()
oBrowseUp:SetProfileID( '1' )
oBrowseUp:SetCacheView (.F.) 
oBrowseUp:ExecuteFilter(.T.)

GpLegMVC(@oBrowseUp)

oBrowseUp:Activate()
// FWmBrowse Inferior: Cabecalhos do Funcionário    
oBrowseDwn:= FWMBrowse():New()
oBrowseDwn:SetOwner( oPanelDown )
oBrowseDwn:SetDescription( OemToAnsi(STR0001) )	//"Histórico de Contratos"
oBrowseDwn:SetMenuDef( 'GPEA900' )                       
oBrowseDwn:DisableDetails()
oBrowseDwn:SetAlias( 'RGE' )
oBrowseDwn:SetProfileID( '2' )
oBrowseDwn:ForceQuitButton()					//sempre que existem dois menudefs na tela, deve-se indicar em qual browse vai ficar o botao 'Sair'
oBrowseDwn:SetCacheView (.F.)
oBrowseDwn:ExecuteFilter(.F.)

dbSelectArea("SX3")
SX3->(DbSetOrder(1))
dbSeek("RGE")
	
//--Carrega o array aCmp com os campos que deverão aparecer no grid
While ! Eof() .and. (X3_ARQUIVO == "RGE")
	cX3Campo := X3_CAMPO
    If !X3USADO(X3_CAMPO) .Or. ALLTRIM(X3_CAMPO) $ "RGE_FILIAL|RGE_MAT|RGE_NOME"
    	SX3->( DBSKIP() )
    	Loop
    EndIf
    aadd(aCmp,cX3Campo)
   	DbSkip()
EndDo
oBrowseDwn:SetOnlyFields(aCmp)
// Relacionamento entre os Paineis
oRelacRGE:= FWBrwRelation():New()
oRelacRGE:AddRelation( oBrowseUp  , oBrowseDwn , { { 'RGE_FILIAL', 'RA_FILIAL' }, { 'RGE_MAT' , 'RA_MAT'  } } )
oRelacRGE:Activate()
oBrowseDwn:Activate()
oBrowseUp:Refresh()
oBrowseDwn:Refresh()

Activate MsDialog oDlgPrinc Center

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Leandro Drumond     º Data ³  03/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Menu Funcional                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGPE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()
Local aRotina :=  {}

ADD OPTION aRotina TITLE STR0005 ACTION 'PesqBrw'          	OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.GPEA900'	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0012 ACTION 'VIEWDEF.GPEA900' 	OPERATION 4 ACCESS 0 //"Modificar"
ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.GPEA900' 	OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0009 ACTION 'VIEWDEF.GPEA900' 	OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModelDef    ³ Autor ³ Leandro Drumond       ³ Data ³ 11/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Modelo de Dados da Rotina                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ModelDef()                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Static Function ModelDef()
Local oModel    	                                      
Local oStruRGE
Local oStruGET
Local bCommiA900	:= { | oModel | fCommit900(oModel) }                         
Local bTudoOK		:= { | oModel | fTudoOKA90(oModel,oModel:GetOperation()) }

oModel := MPFormModel():New( 'GPEA900', /*bPreValid*/, bTudoOK, bCommiA900)

oStruRGE := FWFormStruct(1,"RGE")
oModel:AddFields("GPEA900_RGE", /*cOwner*/, oStruRGE , /*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)

oModel:SetPrimaryKey( {"RGE_FILIAL", "RGE_MAT","R_E_C_D_E_L_"} )

//--Valida se o model deve ser ativado
oModel:SetVldActivate( { |oModel| fVldModel(oModel,oModel:GetOperation()) } )

Return oModel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ViewDef     ³ Autor ³ Leandro Drumond       ³ Data ³ 11/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³View                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ViewDef()                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function ViewDef()
Local oModel
Local oStructRGE
Local oView

oModel 	:= FwLoadModel("GPEA900")
oView 		:= FWFormView():New()
oView:SetModel(oModel)
oStructRGE := FWFormStruct(2,"RGE")
oView:AddField(  "GPEA900_RGE" , oStructRGE )

If cPaisLoc == "BRA"

	//GRUPOS DA ABA PERIODO DO CONTRATO
	oStructRGE:AddGroup( 'Grupo00', OemToAnsi(STR0019), '', 3 )   	  //'Dados Gerais'
	oStructRGE:SetProperty( "RGE_MAT" 		, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStructRGE:SetProperty( "RGE_NOME"		, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStructRGE:SetProperty( "RGE_CIC" 		, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )

	oStructRGE:AddGroup( 'Grupo01', OemToAnsi(STR0020), '', 3 )   	  //'Período do Contrato'
	oStructRGE:SetProperty( "RGE_DATAIN" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStructRGE:SetProperty( "RGE_DATAFI" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	
	//GRUPOS DA ABA RESIDENTE EXTERIOR
	oStructRGE:AddGroup( 'Grupo02', OemToAnsi(STR0021) , '', 3 )	  //'Dados do Contrato'

	If RGE->(ColumnPos( "RGE_RESEXT")) > 0
		oStructRGE:SetProperty( "RGE_RESEXT" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	Endif
	
	oStructRGE:SetProperty( "RGE_NOMEMP" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	oStructRGE:SetProperty( "RGE_CNPJ" 		, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )	
	oStructRGE:SetProperty( "RGE_CODPAI" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	oStructRGE:SetProperty( "RGE_BEDINI" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	oStructRGE:SetProperty( "RGE_PAEXNI" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )	
	oStructRGE:SetProperty( "RGE_CODNIF" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	
	oStructRGE:AddGroup( 'Grupo03', OemToAnsi(STR0022) , '', 3 )   //'Endereço'
	oStructRGE:SetProperty( "RGE_LOGRAD" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_NUMERO" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_COMPL"  	, MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_BAIRRO" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_CODPOS" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_CIDADE" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_ESTPRO" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_TELEFO" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	
	oStructRGE:AddGroup( 'Grupo04', OemToAnsi(STR0023) , '', 3 )   //'Impostos'
	oStructRGE:SetProperty( "RGE_BENREN" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo04' )	
	oStructRGE:SetProperty( "RGE_TIPREN" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_FRMTRB" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_CODRET" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_DESCIR" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_PERCIR" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_DEDINS" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo04' )

	If RGE->( ColumnPos( "RGE_CALENC" ) ) > 0
		oStructRGE:SetProperty( "RGE_ENCARG" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
		oStructRGE:SetProperty( "RGE_CALENC" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	EndIf
	
Endif

oView:createHorizontalBox("FORMFIELD",100)
oView:SetOwnerView( "GPEA900_RGE","FORMFIELD")

Return(oView)

oView:SetCloseOnOk({ || .T. }) //Fecha tela apos commit

Return oView

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fVldModel    ³ Autor ³ Leandro Drumond       ³ Data ³ 11/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida model e inicializa cabecalho SRG.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fVldModel(oModel,nOperation)                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fVldModel(oModel,nOperation)

Local lRet := .T.

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fCommit900  ³ Autor ³ Leandro Drumond       ³ Data ³ 11/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que comita as informacoes, SEM abrir outra inclusao au-³±±
±±³          ³tomaticamente.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fCommit900(oModel)                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function fCommit900(oModel)

FWFormCommit( oModel ) 					//--Grava model
oBrowseUp:Refresh()
oBrowseDwn:Refresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fTudoOKA90  ³ Autor ³ Leandro Drumond       ³ Data ³ 11/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacoes acionadas ao clicar no botao confirma.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fTudoOKA90()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function fTudoOKA90(oModel,nOperation)
Local aArea     	:= GetArea()
Local lRet			:= .T. 
Local oModelRGE 	:= oModel:GetModel('GPEA900_RGE')
Local aContrato	:= {}
Local nC			:= 0
Local lResidente	:= .F.
Local dCtIni		:= CtoD("")	// Data de Inicio do Contrato
Local dCtFim		:= CtoD("")	// Data de Termino do Contato
Local cCodNIF		:= ""			// NIF (Numero de Identificacao Fiscal)
Local cNomeEmp	:= ""			// Razão social
Local cCodPai		:= ""			// Pais do funcionario residente.
Local cBedini		:= ""			// Funcionario esta dispensado do NIF
Local cPaisNIF	:= ""			// Pais do funcionario exige o NIF
Local cTipRen		:= ""			// Tipo de Rendimento 
Local cFrmTrib	:= ""			// Forma de Tributacao
Local cCodReten	:= ""			// Codigo de Retencao

FWModelActive( oModel ) 

dCtIni 	:= oModelRGE:GetValue("RGE_DATAIN")
dCtFim 	:= oModelRGE:GetValue("RGE_DATAFI")
cCodNIF 	:= oModelRGE:GetValue("RGE_CODNIF")
If RGE->(ColumnPos( "RGE_RESEXT")) > 0
	lResidente	:= oModelRGE:GetValue("RGE_RESEXT") = "1"
Else
	lResidente := .T.
Endif
//Campos que se tornam obrigatórios caso o funcionário resida no exterior
cNomeEmp	:= oModelRGE:GetValue("RGE_NOMEMP")
cCodPai	:= oModelRGE:GetValue("RGE_CODPAI")
cBedini	:= oModelRGE:GetValue("RGE_BEDINI")
cPaisNIF	:= oModelRGE:GetValue("RGE_PAEXNI")
cTipRen	:= oModelRGE:GetValue("RGE_TIPREN")
cFrmTrib	:= oModelRGE:GetValue("RGE_FRMTRB")
cCodReten	:= oModelRGE:GetValue("RGE_CODRET")

If nOperation == MODEL_OPERATION_INSERT
	dbSelectArea( "RGE" )
	RGE->(DbSetOrder(2))
	dbSeek(SRA->RA_FILIAL+SRA->RA_MAT)
	While !Eof() .And. RGE->RGE_FILIAL+RGE->RGE_MAT == SRA->RA_FILIAL+SRA->RA_MAT
		aAdd(aContrato, { RGE->RGE_DATAIN, RGE->RGE_DATAFI })
		dbSkip()
	EndDo
	RestArea( aArea )
	
	If !Empty(dCtFim)
		For nC := 1 TO LEN( aContrato )
			If Empty(aContrato[nC,2])
				If dCtIni >= aContrato[nC,1]
					Help( " ", 1, "GPA900DT" )
					lRet := .F.
				Endif
			ElseIf (dCtIni >= aContrato[nC,1] .And. aContrato[nC,2] >= dCtIni );
			.Or. (dCtIni <= aContrato[nC,1] .And. dCtFim >= aContrato[nC,1] )
				Help( " ", 1, "GPA900DT" )
				lRet := .F.
			Endif
		Next nC
	Else
		For nC := 1 TO LEN( aContrato )
			If Empty(aContrato[nC,2])
				If dCtIni >= aContrato[nC,1] .Or. dCtFim >= aContrato[nC,1]
					Help( " ", 1, "GPA900DT" )
					lRet := .F.
				Endif
			ElseIf (dCtIni >= aContrato[nC,1] .And. aContrato[nC,2] >= dCtIni );
			.Or. (dCtIni <= aContrato[nC,1] .Or. dCtIni <= aContrato[nC,2])
				Help( " ", 1, "GPA900DT" )
				lRet := .F.
			Endif
		Next nC
	Endif
Endif

//Se for inclusão ou alteração, e o funcionaio for residente no exterior	
If (nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE) .And. lResidente
	//Verifica o preenchimento do NIF
	lRet := If( ( cBedini == "1" .And. Empty(cCodNIF) ) .Or. ( cPaisNIF == "1" .And. cBedini == "1" .And. Empty(cCodNIF) ) .Or. ( cPaisNIF == "1" .And. cBedini == "2" .And. !Empty(cCodNIF) ) .Or. ( cPaisNIF == "2" .And. Empty(cCodNIF) ), .T., .F.  )
	If !lRet
		Help( " ", 1, "GPA900NIF" )
		lRet := .F.
	EndIf
	//Verifica o preenchimento dos campos que são obrigatórios para residentes no exterior 			
	If Empty(cNomeEmp) .Or. Empty(cCodPai) .Or. Empty(cBedini) .Or. Empty(cPaisNIF) .Or. Empty(cTipRen) .Or. Empty(cFrmTrib) .Or. Empty(cCodReten)
		Help( " ", 1, "GPM900OBR" )
		lRet := .F.
	Endif
Endif

Return(lRet)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³Gp900Nome 	  ³Autor³ Jonatas A. T. Alves ³ Data ³02/12/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Retorna o nome completo do funcionario                      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<vide parametros formais>     								³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA900                                                  	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³cNome  														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<vide parametros formais>									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function Gpa900Nome()

Local cNome := ""

If SRA->( FieldPos( "RA_NOMECMP" ) ) > 0 .And. !Empty( SRA->RA_NOMECMP )
	cNome := SRA->RA_NOMECMP
Else
	cNome := SRA->RA_NOME
EndIf

Return( cNome )

Function ExistCCH()
Local lRet := .T.
Local cAliasQry := GetNextAlias()
Local cWhere 	:= "% AND SUBSTRING(CCH.CCH_CODIGO,2,3) = '" + M->RGE_CODPAI +"'%"
If ( TCGETDB() $ 'DB2|ORACLE|POSTGRES|INFORMIX' )
	cWhere := STRTRAN(cWhere, "SUBSTRING", "SUBSTR")
EndIf

BeginSql alias cAliasQry
	SELECT CCH_CODIGO
	FROM 		%table:CCH% CCH
	WHERE 		CCH.%NotDel% 
	 			%exp:cWhere%
				AND CCH.CCH_FILIAL = %exp:xFilial("CCH")%
				
EndSql
If ( (cAliasQry)->(Eof()) )		
	lRet := .F.
	Help( " ", 1, "Help",, STR0011, 1, 0 )
EndIf

(cAliasQry)->(dbCloseArea())

Return lRet


/*/{Protheus.doc} Gp900CodEnc
Função que retorna as opções da consulta padrão do campo RGE_CALENC
@author Cícero ALves
@since 01/09/2017
@version 1.0
@param l1Elem, logical, Variável de controle da execução da consulta padrão
@return lRet, lpgical, Retorna se montou a tela de seleção de opções
/*/
Function Gp900CodEnc(l1Elem)

	Local aSit		:= {}
	Local cMvPar
	Local cMvParDef	:= "123456789ABCDEFGHIJ"
	Local lRet		:= .T.

	l1Elem	:= IF( l1Elem == NIL .and. ValType( l1Elem ) != "L", .T., .F. )

	Aadd(aSit, "1" + "-" + STR0024)		//"Empresa"
	Aadd(aSit, "2" + "-" + STR0025)		//"Acid.Trab."
	Aadd(aSit, "3" + "-" + STR0042)		//"FGTS"
	Aadd(aSit, "4" + "-" + STR0026)		//"Terceiros"
	Aadd(aSit, "5" + "-" + STR0027)		//"Sal.Educ."
	Aadd(aSit, "6" + "-" + STR0028)		//"INCRA"
	Aadd(aSit, "7" + "-" + STR0029)		//"SENAI"
	Aadd(aSit, "8" + "-" + STR0030)		//"SESI"
	Aadd(aSit, "9" + "-" + STR0031)		//"SENAC"
	Aadd(aSit, "A" + "-" + STR0032)		//"SESC"
	Aadd(aSit, "B" + "-" + STR0033)		//"SEBRAE"
	Aadd(aSit, "C" + "-" + STR0034)		//"DPC"
	Aadd(aSit, "D" + "-" + STR0035)		//"F.AER."
	Aadd(aSit, "E" + "-" + STR0036)		//"SENAR"
	Aadd(aSit, "F" + "-" + STR0037)		//"SECONC"
	Aadd(aSit, "G" + "-" + STR0038)		//"SEST"
	Aadd(aSit, "H" + "-" + STR0039)		//"SENAT"
	Aadd(aSit, "I" + "-" + STR0040)		//"SESCOOP"
	Aadd(aSit, "J" + "-" + STR0041)		//"Adic.SENAI"

	If f_Opcoes(@cMvPar, "", aSit, cMvParDef, 12, 49, l1Elem, 1, Nil, Nil)
		VAR_IXB	:= cMvPar
		lRet 	:= .T.
	Else
		lRet := .F.
	EndIf

Return(lRet)

/*/{Protheus.doc} GP900Valid
Função de validação do preenchimento do campo RGE_CALENC
@author Cícero ALves
@since 01/09/2017
@version 1.0
@Return lRet, logical, Retorna se o preenchimento está correto
/*/
Function GP900Valid()

	Local cMvPar	:= &(Alltrim(ReadVar()))
	Local cMvParDef	:= "123456789ABCDEFGHIJ"
	Local cConteudo	:= If(Valtype(cMvPar) == Nil, "", cMvPar)
	Local lRet		:= .T.
	Local nTamLen	:= TamSX3("RGE_CALENC")[1]
	Local nX		:= 0

	cConteudo := SubStr( cConteudo, 1, nTamLen )
	cConteudo := StrTran( StrTran(cConteudo, " ", "*"), "*", "" )

	Begin Sequence

		//-- VERIFICA O RETORNO
		If (cMvPar != Nil)
			For nX := 1 To Len(cConteudo)
				If ! (SubStr(cConteudo, nX, 1) $ cMvParDef)
					lRet := .F.
					Break
				EndIf
			Next nX
		EndIf

	End Sequence

Return(lRet)