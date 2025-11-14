#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEA900.CH
#INCLUDE "INKEY.CH"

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
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                  ³±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ¿±±
±±³Programador ³ Data     ³ FNC / Chamado  ³ Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Alessandro  ³20/01/2011³00000019575/2010³Ajuste na ordem de pesquisa no RetOrdem.   	³±±
±±³Santos      ³          ³                ³                                           	|±±
±±³Ademar Jr.  ³03/06/2011³00000012961/2011³-Readequacao das telas de interfaces com as	³±±
±±³            ³          ³Chamado SDPSWH  ³ funcoes MsAdvSize() e/ou RetCoords()      	³±±
±±³Renata      ³05/10/2011³00000015522/2011³Incluido funcao Altsx3, para ajustar valid 	³±±
±±³            ³	  	  ³     	       ³dos campos RGE_CODPAI, RGE_BENREN,          ³±±
±±³            ³	   	  ³		           ³RGE_TIPREN, RGE_FRMTRB e destes campos na   ³±±
±±|            |          |                |tabela SRL e SR4                           	³±±
±±³Allyson M   ³28/01/2012³00000000997/2012³-Ajuste p/ verificar se update da DIRF 2012	³±±
±±³            ³          ³    		 TEIOF4³da Fase 3 foi aplicada na base.      		³±±
±±³            ³          ³         	   ³-Ajuste para validar novos campos criados   ³±± 
±±³            ³          ³           	   ³para a DIRF 2012.				   		    ³±±
±±³Gustavo M.  ³17/08/2012³TFOUPN     	   |Ajuste para permitir que seja alterado      ³±±
±±³			   ³	      ³		    	   |um registro da filial nao corrente.     	³±±
±±³Mohanad Odeh³06/11/2012³M12RH01   RQ3004|Rollback do fonte. Atualizacao apenas na V12³±±
±±³Claudinei S.³30/09/2015³          TTEA07³Conversao do fonte para MVC                 ³±±
±±³Claudinei S.³14/01/2016³          TTXJGG³Incluído o Help do campo RGE_ISNIF          ³±±
±±³Allyson M   ³01/06/2016³          TUIHHF³Incluido tratamento do campo RGE_CALENC, que³±±
±±³            ³          ³    		 		³define os encargos que serao calculados.   ³±±
±±³Claudinei S.³21/06/2016³           TTEA07³Ajustado o help GPM900OBR.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function GPEA900()                                                                 

Local aArea  		:= GetArea()
Local aCoors  	:= FWGetDialogSize( oMainWnd )
Local aCMP			:= {}
Local cIdBrowse
Local cIdGrid
Local cX3Campo	:= ""
Local oPanelUp
Local oTela
Local oPanelDown
Local oRelacRGE
Local oDlgPrinc

Private oBrowseUp
Private oBrowseDwn

Define MsDialog oDlgPrinc Title OemToAnsi(STR0001) From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel  //"Historico de Contratos"

AjustaSx() //Cria helps de campos e de rotinas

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
oBrowseUp:SetDescription( OemToAnsi(STR0016) )	//"Funcionarios"
oBrowseUp:SetAlias( 'SRA' )
oBrowseUp:SetMenuDef( '' )              			// Define de onde virao os botoes deste browse
oBrowseUp:DisableDetails()
oBrowseUp:SetProfileID( '1' )
oBrowseUp:SetCacheView (.F.) 
oBrowseUp:ExecuteFilter(.T.)

GpLegMVC(@oBrowseUp)

oBrowseUp:Activate()
// FWmBrowse Inferior: Cabecalhos de rescisao    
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

//--Apos a ativacao, faz a carga inicial da enchoice
//oModel:SetActivate( { |oModel| fInitModel(oModel,oModel:GetOperation()) } )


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
	oStructRGE:SetProperty( "RGE_NOME" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )
	oStructRGE:SetProperty( "RGE_CIC" 		, MVC_VIEW_GROUP_NUMBER , 'Grupo00' )	

	oStructRGE:AddGroup( 'Grupo01', OemToAnsi(STR0020), '', 3 )   	  //'Período do Contrato'
	oStructRGE:SetProperty( "RGE_DATAIN" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	oStructRGE:SetProperty( "RGE_DATAFI" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo01' )
	
	//GRUPOS DA ABA RESIDENTE EXTERIOR
	oStructRGE:AddGroup( 'Grupo02', OemToAnsi(STR0021) , '', 3 )	  //'Dados do Contrato'
	oStructRGE:SetProperty( "RGE_RESEXT" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	oStructRGE:SetProperty( "RGE_NOMEMP" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	oStructRGE:SetProperty( "RGE_CNPJ" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )	
	oStructRGE:SetProperty( "RGE_CODPAI" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	oStructRGE:SetProperty( "RGE_BEDINI" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	oStructRGE:SetProperty( "RGE_PAEXNI" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )	
	oStructRGE:SetProperty( "RGE_ISNIF" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	oStructRGE:SetProperty( "RGE_CODNIF" 	, MVC_VIEW_GROUP_NUMBER , 'Grupo02' )
	
	oStructRGE:AddGroup( 'Grupo03', OemToAnsi(STR0022) , '', 3 )   //'Endereço'
	oStructRGE:SetProperty( "RGE_LOGRAD" , MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_NUMERO" , MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_COMPL"  , MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_BAIRRO" , MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_CODPOS" , MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_CIDADE" , MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_ESTPRO" , MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	oStructRGE:SetProperty( "RGE_TELEFO" , MVC_VIEW_GROUP_NUMBER , 'Grupo03' )
	
	oStructRGE:AddGroup( 'Grupo04', OemToAnsi(STR0023) , '', 3 )   //'Impostos'
	oStructRGE:SetProperty( "RGE_BENREN" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )	
	oStructRGE:SetProperty( "RGE_TIPREN" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_FRMTRB" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_CODRET" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_DESCIR" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_PERCIR" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_DEDINS" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	oStructRGE:SetProperty( "RGE_ENCARG" , MVC_VIEW_GROUP_NUMBER , 'Grupo04' )
	If RGE->( FieldPos( "RGE_CALENC" ) ) > 0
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

Local lRet			:= .T.

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Valida necessidade de execucao do update para criar novos ³
³ campos para a DIRF 2012.	   								³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If cPaisLoc == "BRA" .And. !fValBenNIF()
	Return
EndIf

//-- Verifica a aplicacao do compatibilizador para Historico de Contratos
fVerUPDHCont()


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
lResidente	:= oModelRGE:GetValue("RGE_RESEXT") = "1"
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
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fVerUPDHCont ³Autor ³Alessandro 		  ³ Data ³26/01/11  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Verificar se o compatibilizador de dicionario foi aplicado  ³
³          ³para o uso do Historico de Contratos e Rateio.              ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >								  	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >								  	³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
STATIC FUNCTION fVerUPDHCont()     
Local aArea		:= GetArea()
Local aSX3Area  	:= SX3->(GetArea())
Local cMsg      	:= ""
Local lRet			:= .F.  

SX3->(DbSetOrder(2))

//Caso os campos sejam encontrados, admite-se que update foi aplicado.
If 	SX3->( dbSeek("RGE_PPE") )
	lRet := .T.
Else
	cMsg := "Antes de prosseguir, é necessário executar a atualização "
	cMsg += "292-'Histórico de Contratos'," 
	cMsg += "disponível para o módulo SIGAGPE no compatibilizador RHUPDMOD." 
	Help( " ", 1, "Help",, cMsg, 1, 0 )
Endif

RestArea(aSX3Area)
RestArea(aArea)

Return (lRet)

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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjustaSX()   ³ Autor ³ Claudinei Soares  ³ Data ³08/09/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inclui help de perguntas e campos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Static Function AjustaSX()

Local aHelpP := {}
Local aHelpE := {}
Local aHelpI := {}
		
aHelpP := {}
aAdd( aHelpP, "O período do contrato informado sobrepõe" )
aAdd( aHelpP, " o período de um contrato já existente. " )
PutSX1Help( "P" + "GPA900DT", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Altere o período de vigência do contrato" )
aAdd( aHelpP, " ou exclua o contrato que já existe para" )
aAdd( aHelpP, "esse período.                           " )
PutSX1Help( "S" + "GPA900DT", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd(aHelpP,'Verifique a necessidade do preenchimento')
aAdd(aHelpP,'do campo RGE_CODNIF.')
PutSX1Help( "P" + "GPA900NIF", aHelpP, aHelpP, aHelpP )

aHelpP := {}
aAdd(aHelpP,'Verifique a configuração dos campos')
aAdd(aHelpP,'RGE_BEDINI e RGE_PAEXNI.')
PutSX1Help( "S" + "GPA900NIF", aHelpP, aHelpP, aHelpP )

aHelpP := {}
aAdd(aHelpP,'Funcionário é residente no exterior e ')
aAdd(aHelpP,'alguns dos campos abaixo não estão ')
aAdd(aHelpP,'preenchidos:  ')
PutSX1Help( "P" + "GPM900OBR", aHelpP, aHelpP, aHelpP )

aHelpP := {}
aAdd(aHelpP,'Para residentes no exterior preencha os')
aAdd(aHelpP,'campos: Nome Empre.,  Codigo Pais, ')
aAdd(aHelpP,'Disp. NIF?, País Ex.NIF?, Rendimento,')
aAdd(aHelpP,'Forma Trib e Cod.Retencao.')
aAdd(aHelpP,'Pasta Residente Exterior.')
PutSX1Help( "S" + "GPM900OBR", aHelpP, aHelpP, aHelpP )

aHelpP := {}
aAdd( aHelpP, "Exibe a matricula do funcionário.       " )
PutSX1Help( "P" + "RGE_MAT", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Exibe o nome do funcionário.            " )
PutSX1Help( "P" + "RGE_NOME", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe a razão social quando o         " )
aAdd( aHelpP, "funcionário for pessoa jurídica no      " )
aAdd( aHelpP, "exterior.                               " )
PutSX1Help( "P" + "RGE_NOMEMP", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Exibe o C.P.F. do funcionário.          " )
PutSX1Help( "P" + "RGE_CIC", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o C.N.P.J. quando se tratar de  " )
aAdd( aHelpP, "pessoa jurídica no exterior.            " )
PutSX1Help( "P" + "RGE_CNPJ", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe a data de início do contrato.   " )
PutSX1Help( "P" + "RGE_DATAIN", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe a data de finalização do        " )
aAdd( aHelpP, "contrato.                               " )
PutSX1Help( "P" + "RGE_DATAFI", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o código do país conforme tabela" )
aAdd( aHelpP, "da Receita Federal do Brasil.           " )
PutSX1Help( "P" + "RGE_CODPAI", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o número de identificação fiscal" )
aAdd( aHelpP, "do funcionário.                         " )
PutSX1Help( "P" + "RGE_CODNIF", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o logradouro do funcionário no  " )
aAdd( aHelpP, "exterior.                               " )
PutSX1Help( "P" + "RGE_LOGRAD", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o número da residência do       " )
aAdd( aHelpP, "funcionário no exterior.                " )
PutSX1Help( "P" + "RGE_NUMERO", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o complemento residencial do    " )
aAdd( aHelpP, "funcionário no exterior.                " )
PutSX1Help( "P" + "RGE_COMPL", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o bairro de residência do       " )
aAdd( aHelpP, "funcionário no exterior.                " )
PutSX1Help( "P" + "RGE_BAIRRO", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o código postal da residência do" )
aAdd( aHelpP, "funcionário no exterior.                " )
PutSX1Help( "P" + "RGE_CODPOS", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe a cidade de residência do       " )
aAdd( aHelpP, "funcionário no exterior.                " )
PutSX1Help( "P" + "RGE_CIDADE", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o estado/província de residência" )
aAdd( aHelpP, "do funcionário no exterior.             " )
PutSX1Help( "P" + "RGE_ESTPRO", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o telefone do funcionário no    " )
aAdd( aHelpP, "exterior.                               " )
PutSX1Help( "P" + "RGE_TELEFO", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o código de beneficiário do     " )
aAdd( aHelpP, "rendimento conforme tabela da Receita   " )
aAdd( aHelpP, "Federal do Brasil.                      " )
PutSX1Help( "P" + "RGE_BENREN", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o código do tipo de rendimento  " )
aAdd( aHelpP, "conforme tabela da Receita Federal do   " )
aAdd( aHelpP, "Brasil.                                 " )
PutSX1Help( "P" + "RGE_TIPREN", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o código da forma de tributação " )
aAdd( aHelpP, "dos rendimentos conforme tabela da      " )
aAdd( aHelpP, "Receita Federal do Brasil.              " )
PutSX1Help( "P" + "RGE_FRMTRB", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd( aHelpP, "Informe o código de receita conforme    " )
aAdd( aHelpP, "tabela da Receita Federal do Brasil.    " )
PutSX1Help( "P" + "RGE_CODRET", aHelpP, aHelpI, aHelpE )

aHelpP := {}
aAdd(aHelpP,'Informe "1" se o beneficiário está')
aAdd(aHelpP,'dispensado do Número de Identificação')
aAdd(aHelpP,'Fiscal - NIF, ou "2", se o beneficiário')
aAdd(aHelpP,'necessita do NIF.')
PutSX1Help( "P" + "RGE_BEDINI", aHelpP, aHelpP, aHelpP )
	
aHelpP := {}
aAdd(aHelpP,'Informe "1" se o país exige o Número')
aAdd(aHelpP,'de Identificação Fiscal - NIF, ou "2",')
aAdd(aHelpP,'se o país não exige o NIF.')
PutSX1Help( "P" + "RGE_PAEXNI", aHelpP, aHelpP, aHelpP )
	
aHelpP := {}
aAdd( aHelpP, "Para funcionários e contribuintes       " )
aAdd( aHelpP, "individuais residentes no exterior,     " )
aAdd( aHelpP, "opção informada no cadastro de          " )
aAdd( aHelpP, "funcionários ou autônomos,              " )
aAdd( aHelpP, '"Res.Exterior.", RA_RESEXT Informe:     ' )
aAdd( aHelpP, "2-Não, para não calcular imposto de     " )
aAdd( aHelpP, "de renda. Quando essa opção estiver em  " )
aAdd( aHelpP, "branco ou 1-Sim, e for residente no     " )
aAdd( aHelpP, "exterior, será calculado o imposto de   " )
aAdd( aHelpP, "renda correspondente ao % informado no  " )
aAdd( aHelpP, 'campo "Perc.Ir, RGE_PERCIR", ou 25%     ' )	
aAdd( aHelpP, "caso esteja zero." )
PutSX1Help( "P" + "RGE_DESCIR", aHelpP, aHelpI, aHelpE, .T. )

aHelpP := {}
aAdd( aHelpP, "Para funcionários e contribuintes      " )
aAdd( aHelpP, "individuais residentes no exterior,    " )
aAdd( aHelpP, "opção informada no cadastro de         " )
aAdd( aHelpP, "funcionáios ou autônomos,              " )
aAdd( aHelpP, '"Res.Exterior.", RA_RESEXT Informe:    ' )
aAdd( aHelpP, "2-Não, para que o valor descontado do  " )
aAdd( aHelpP, "INSS não seja deduzido da base de IRF. " )
aAdd( aHelpP, "A dedução do INSS da base de IRF só    " )
aAdd( aHelpP, "será efetuado quando este campo        " )
aAdd( aHelpP, "estiver preenchido com 1-Sim.		  " )	
aAdd( aHelpP, "Para calcular o desconto de INSS do    " )
aAdd( aHelpP, "funcionário é importante que o campo   " )
aAdd( aHelpP, '"Calc.Inss", RA_INSSAUT, do cadastro   ' )
aAdd( aHelpP, "de funcionáios ou autônomos esteja em  " )
aAdd( aHelpP, "branco ou como S-Sim." )
PutSX1Help( "P" + "RGE_DEDINS", aHelpP, aHelpI, aHelpE, .T. )

aHelpP := {}
aAdd( aHelpP, "Informar o percentual que deverá ser   " )
aAdd( aHelpP, "utilizado para o cálculo do IRF do     " )
aAdd( aHelpP, "funcionário e contribuinte individual, " )
aAdd( aHelpP, "quando estes forem residentes no       " )
aAdd( aHelpP, "exterior opção informada no cadastro de" )
aAdd( aHelpP, 'funcionários/autônomos, "Res.Exterior",' )
aAdd( aHelpP, "RA_RESEXT. quando o campo              " )
aAdd( aHelpP, 'Calcular IR" RGE_DESCIR, estiver em    ' )
aAdd( aHelpP, "branco ou como 1-Sim, e o percentual   " )
aAdd( aHelpP, "estiver zerado, será calculado 25%.    " )
PutSX1Help( "P" + "RGE_PERCIR", aHelpP, aHelpI, aHelpE, .T. )

aHelpP	:= {}
aAdd( aHelpP, "Para funcionários e contribuintes"      	)
aAdd( aHelpP, "individuais residentes no exterior"     	)
aAdd( aHelpP, "opção informada no cadastro de "        	)
aAdd( aHelpP, "funcionários ou autônomos, "          	)
aAdd( aHelpP, '"Res.Exterior" RA_RESEXT Informe: '    	)
aAdd( aHelpP, "1-Sim, para que os encargos" 	         	)
aAdd( aHelpP, "patronais (%Empresa, %Acid.Trabalho e " 	)
aAdd( aHelpP, "%Terceiros) sejam calculados. " 	 		)
aAdd( aHelpP, "Quando esta opção estiver em branco "   	)
aAdd( aHelpP, "ou preenchida com 2-Não, estes"			)	
aAdd( aHelpP, "encargos não serão calculados." 		 	)		
PutSX1Help("P"+"RGE_ENCARG",aHelpP,aHelpI,aHelpE,.T.)

aHelpP	:= {}
aAdd( aHelpP, "Informe se o funcionário aderiu ao " 		)
aAdd( aHelpP, "PPE (Programa de Proteção ao Emprego):"	)
aAdd( aHelpP, "1-Sim, aderiu; 2-Não, não aderiu."		)		
PutSX1Help("P"+"RGE_PPE",aHelpP,aHelpI,aHelpE,.T.)

aHelpP	:= {}
aAdd( aHelpP, "Informe se o funcionário é residente"		)
aAdd( aHelpP, "no exterior: 1-Sim; 2-Não."				)
aAdd( aHelpP, "Este campo será preenchido conforme"		)
aAdd( aHelpP, "o conteúdo do campo RA_RESEXT,"			)
aAdd( aHelpP, "do cadastro de funcionários. "				)
aAdd( aHelpP, "Caso o funcionário resida no exterior,"	)
aAdd( aHelpP, "os campos da pasta Residente Exterior,"	)
aAdd( aHelpP, "estarão disponíveis para preenchimento."	)
PutSX1Help("P"+"RGE_RESEXT",aHelpP,aHelpI,aHelpE,.T.)

aHelpP	:= {}
aAdd( aHelpP, "Informe se o campo Codigo NIF"				)
aAdd( aHelpP, "(RGE_CODINIF) se refere a um código"		)
aAdd( aHelpP, "de NIF válido, pois em alguns países,"	)
aAdd( aHelpP, "não existe este código ou o "				)
aAdd( aHelpP, "beneficiário é dispensado do NIF."		)
aAdd( aHelpP, "Para não aglutinar os registros de"  		)
aAdd( aHelpP, "beneficiários diferentes, que não" 		)
aAdd( aHelpP, "possuem NIF na geração da DIRF, o "		)
aAdd( aHelpP, "campo Código NIF será preenchido pelo"	)
aAdd( aHelpP, "SIGAFIN com o Código fornecedor + Loja."	)
PutSX1Help("P"+"RGE_ISNIF",aHelpP,aHelpI,aHelpE,.T.)		
		
Return

/*{Protheus.doc} Gp900CodEnc

Funcao que retorna as opções da consulta padrão do campo RGE_CALENC
 
@author Allyson Mesashi
@since 01/06/2016
@version P11 R8
@Param l1Elem Variável de controle da execução da consulta padrão
@Return lRet Retorna se montou a tela de seleção de opções
*/
Function Gp900CodEnc(l1Elem)

Local aSit		:= {}
Local cMvPar
Local cMvParDef	:= "123456789ABCDEFGHIJ"
Local lRet 		:= .T.

l1Elem	:= IF( l1Elem == NIL .and. ValType( l1Elem ) != "L" , .T. , .F. )

Aadd(aSit, "1" + "-" + STR0024)//"Empresa"
Aadd(aSit, "2" + "-" + STR0025)//"Acid.Trab."
Aadd(aSit, "3" + "-" + STR0042)//"FGTS"
Aadd(aSit, "4" + "-" + STR0026)//"Terceiros"
Aadd(aSit, "5" + "-" + STR0027)//"Sal.Educ."
Aadd(aSit, "6" + "-" + STR0028)//"INCRA"
Aadd(aSit, "7" + "-" + STR0029)//"SENAI"
Aadd(aSit, "8" + "-" + STR0030)//"SESI"
Aadd(aSit, "9" + "-" + STR0031)//"SENAC"
Aadd(aSit, "A" + "-" + STR0032)//"SESC"
Aadd(aSit, "B" + "-" + STR0033)//"SEBRAE"
Aadd(aSit, "C" + "-" + STR0034)//"DPC"
Aadd(aSit, "D" + "-" + STR0035)//"F.AER."
Aadd(aSit, "E" + "-" + STR0036)//"SENAR"
Aadd(aSit, "F" + "-" + STR0037)//"SECONC"
Aadd(aSit, "G" + "-" + STR0038)//"SEST"
Aadd(aSit, "H" + "-" + STR0039)//"SENAT"
Aadd(aSit, "I" + "-" + STR0040)//"SESCOOP"
Aadd(aSit, "J" + "-" + STR0041)//"Adic.SENAI"

If f_Opcoes(@cMvPar, "", aSit, cMvParDef, 12, 49, l1Elem, 1, Nil, Nil)
	VAR_IXB	:= cMvPar
	lRet 	:= .T.
Else
	lRet := .F.
EndIf

Return(lRet)

/*{Protheus.doc} GP900Valid

Funcao de validação do preenchimento do campo RGE_CALENC
 
@author Allyson Mesashi
@since 01/06/2016
@version P11 R8
@Return lRet Retorna se o preenchimento está correto
*/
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
			If !(SubStr(cConteudo, nX, 1) $ cMvParDef)
				lRet := .F.
				Break
			EndIf
		Next nX
	EndIf

End Sequence

Return (lRet)