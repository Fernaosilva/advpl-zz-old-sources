#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA250.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA250
Cadastro de Folha de Pagamento

@author Anderson Costa
@since 03/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA250()

Private   oBrw        :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Cadastro de Folha de Pagamento"
oBrw:SetAlias( 'C91')
oBrw:SetMenuDef( 'TAFA250' )
oBrw:SetFilterDefault( "C91_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "C91_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
oBrw:AddLegend( "C91_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
oBrw:AddLegend( "C91_EVENTO == 'E' ", "RED", "Registro Excluído" ) 

oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 03/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF250Xml" , "1" }, { "" , "TAF250Vld" , "2" }, { "" , "xFunHisAlt( 'C91' , 'TAFA250' )", "3" }}
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA250' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA250" , , aFuncao)
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 03/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC91  :=  FWFormStruct( 1, 'C91' )
Local oStruC9J  :=  FWFormStruct( 1, 'C9J' )
Local oStruC9K  :=  FWFormStruct( 1, 'C9K' )
Local oStruC9L  :=  FWFormStruct( 1, 'C9L' )
Local oStruC9M  :=  FWFormStruct( 1, 'C9M' )
Local oStruCUS  :=  FWFormStruct( 1, 'CUS' )
Local oStruCUT  :=  FWFormStruct( 1, 'CUT' )
Local oStruC9N  :=  FWFormStruct( 1, 'C9N' )
Local oStruC9O  :=  FWFormStruct( 1, 'C9O' )
Local oStruC9P  :=  FWFormStruct( 1, 'C9P' )
Local oStruC9Q  :=  FWFormStruct( 1, 'C9Q' )
Local oStruC9R  :=  FWFormStruct( 1, 'C9R' )
Local oStruCRN  :=  FWFormStruct( 1, 'CRN' )
Local oStruC9U  :=  FWFormStruct( 1, 'C9U' )

Local oModel    :=  MPFormModel():New( 'TAFA250' ,,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC91:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9J:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 			
	oStruC9K:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9L:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9M:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCUS:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 			
	oStruCUT:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 			
	oStruC9N:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9O:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9P:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9Q:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9R:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCRN:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9U:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf    

oModel:AddFields('MODEL_C91', /*cOwner*/, oStruC91)
oModel:GetModel('MODEL_C91'):SetPrimaryKey({'C91_FILIAL', 'C91_ID', 'C91_VERSAO'})

// INFORMAÇÕES DE MULTÍPLOS VÍNCULOS
oModel:AddGrid('MODEL_C9J', 'MODEL_C91', oStruC9J)
oModel:GetModel('MODEL_C9J'):SetOptional(.T.)
oModel:GetModel('MODEL_C9J'):SetUniqueLine({'C9J_FILIAL', 'C9J_TPINSC', 'C9J_NRINSC'})

oModel:SetRelation('MODEL_C9J', {{'C9J_FILIAL' , 'xFilial( "C9J" )'}, {'C9J_ID' , 'C91_ID'}, {'C9J_VERSAO' , 'C91_VERSAO'}}, C9J->(IndexKey(1)))

// INFORMAÇÕES DO ESTABELECIMENTO/LOTAÇÃO
oModel:AddGrid('MODEL_C9K', 'MODEL_C91', oStruC9K)
oModel:GetModel('MODEL_C9K'):SetOptional(.T.)
oModel:GetModel('MODEL_C9K'):SetUniqueLine({'C9K_ESTABE', 'C9K_LOTACA'})

oModel:AddGrid('MODEL_C9L', 'MODEL_C9K', oStruC9L)
oModel:GetModel('MODEL_C9L'):SetOptional(.T.)
oModel:GetModel('MODEL_C9L'):SetUniqueLine({'C9L_TRABAL', 'C9L_CODCAT'})    

oModel:AddGrid('MODEL_C9M', 'MODEL_C9L', oStruC9M)
oModel:GetModel('MODEL_C9M'):SetOptional(.T.)
oModel:GetModel('MODEL_C9M'):SetUniqueLine({'C9M_CODRUB'})

oModel:AddGrid('MODEL_CUS', 'MODEL_C9L', oStruCUS)
oModel:GetModel('MODEL_CUS'):SetOptional(.T.)
oModel:GetModel('MODEL_CUS'):SetUniqueLine({'CUS_CODBEN'})

oModel:SetRelation('MODEL_C9K', {{'C9K_FILIAL' , 'xFilial( "C9K" )'}, {'C9K_ID' , 'C91_ID'}, {'C9K_VERSAO' , 'C91_VERSAO'}}, C9K->(IndexKey(1)))
oModel:SetRelation('MODEL_C9L', {{'C9L_FILIAL' , 'xFilial( "C9L" )'}, {'C9L_ID' , 'C91_ID'}, {'C9L_VERSAO' , 'C91_VERSAO'}, {'C9L_ESTABE' , 'C9K_ESTABE'}, {'C9L_LOTACA' , 'C9K_LOTACA'}}, C9L->(IndexKey(1)))
oModel:SetRelation('MODEL_C9M', {{'C9M_FILIAL' , 'xFilial( "C9M" )'}, {'C9M_ID' , 'C91_ID'}, {'C9M_VERSAO' , 'C91_VERSAO'}, {'C9M_ESTABE' , 'C9K_ESTABE'}, {'C9M_LOTACA' , 'C9K_LOTACA'}, {'C9M_TRABAL' , 'C9L_TRABAL'}, {'C9M_CODCAT' , 'C9L_CODCAT'}}, C9M->(IndexKey(1)))
oModel:SetRelation('MODEL_CUS', {{'CUS_FILIAL' , 'xFilial( "CUS" )'}, {'CUS_ID' , 'C91_ID'}, {'CUS_VERSAO' , 'C91_VERSAO'}, {'CUS_ESTABE' , 'C9K_ESTABE'}, {'CUS_LOTACA' , 'C9K_LOTACA'}, {'CUS_TRABAL' , 'C9L_TRABAL'}, {'CUS_CODCAT' , 'C9L_CODCAT'}}, CUS->(IndexKey(1)))

// INFORMAÇÕES DE ACORDO/DISSÍDIO/CONVENÇÃO
oModel:AddGrid('MODEL_C9N', 'MODEL_C91', oStruC9N)
oModel:GetModel('MODEL_C9N'):SetOptional(.T.)
oModel:GetModel('MODEL_C9N'):SetUniqueLine({'C9N_DTACOR', 'C9N_TPACOR'})    

oModel:AddGrid('MODEL_C9O', 'MODEL_C9N', oStruC9O)
oModel:GetModel('MODEL_C9O'):SetOptional(.T.)
oModel:GetModel('MODEL_C9O'):SetUniqueLine({'C9O_PERREF'})

oModel:AddGrid('MODEL_C9P', 'MODEL_C9O', oStruC9P)
oModel:GetModel('MODEL_C9P'):SetOptional(.T.)
oModel:GetModel('MODEL_C9P'):SetUniqueLine({'C9P_ESTABE', 'C9P_LOTACA'})

oModel:AddGrid('MODEL_C9Q', 'MODEL_C9P', oStruC9Q)
oModel:GetModel('MODEL_C9Q'):SetOptional(.T.)
oModel:GetModel('MODEL_C9Q'):SetUniqueLine({'C9Q_TRABAL', 'C9Q_CODCAT'})

oModel:AddGrid('MODEL_C9R', 'MODEL_C9Q', oStruC9R)
oModel:GetModel('MODEL_C9R'):SetOptional(.T.)
oModel:GetModel('MODEL_C9R'):SetUniqueLine({'C9R_CODRUB'})

oModel:AddGrid('MODEL_CUT', 'MODEL_C9Q', oStruCUT)
oModel:GetModel('MODEL_CUT'):SetOptional(.T.)
oModel:GetModel('MODEL_CUT'):SetUniqueLine({'CUT_CODBEN'})

oModel:SetRelation('MODEL_C9N', {{'C9N_FILIAL' , 'xFilial( "C9N" )'}, {'C9N_ID' , 'C91_ID'}, {'C9N_VERSAO' , 'C91_VERSAO'}}, C9N->(IndexKey(1)))
oModel:SetRelation('MODEL_C9O', {{'C9O_FILIAL' , 'xFilial( "C9O" )'}, {'C9O_ID' , 'C91_ID'}, {'C9O_VERSAO' , 'C91_VERSAO'}, {'C9O_DTACOR' , 'C9N_DTACOR'}, {'C9O_TPACOR' , 'C9N_TPACOR'}}, C9O->(IndexKey(1)))
oModel:SetRelation('MODEL_C9P', {{'C9P_FILIAL' , 'xFilial( "C9P" )'}, {'C9P_ID' , 'C91_ID'}, {'C9P_VERSAO' , 'C91_VERSAO'}, {'C9P_DTACOR' , 'C9N_DTACOR'}, {'C9P_TPACOR' , 'C9N_TPACOR'}, {'C9P_PERREF' , 'C9O_PERREF'}}, C9P->(IndexKey(1)))
oModel:SetRelation('MODEL_C9Q', {{'C9Q_FILIAL' , 'xFilial( "C9Q" )'}, {'C9Q_ID' , 'C91_ID'}, {'C9Q_VERSAO' , 'C91_VERSAO'}, {'C9Q_DTACOR' , 'C9N_DTACOR'}, {'C9Q_TPACOR' , 'C9N_TPACOR'}, {'C9Q_PERREF' , 'C9O_PERREF'}, {'C9Q_ESTABE' , 'C9P_ESTABE'}, {'C9Q_LOTACA' , 'C9P_LOTACA'}}, C9Q->(IndexKey(1)))
oModel:SetRelation('MODEL_C9R', {{'C9R_FILIAL' , 'xFilial( "C9R" )'}, {'C9R_ID' , 'C91_ID'}, {'C9R_VERSAO' , 'C91_VERSAO'}, {'C9R_DTACOR' , 'C9N_DTACOR'}, {'C9R_TPACOR' , 'C9N_TPACOR'}, {'C9R_PERREF' , 'C9O_PERREF'}, {'C9R_ESTABE' , 'C9P_ESTABE'}, {'C9R_LOTACA' , 'C9P_LOTACA'}, {'C9R_TRABAL' , 'C9Q_TRABAL'}, {'C9R_CODCAT' , 'C9Q_CODCAT'}}, C9R->(IndexKey(1)))
oModel:SetRelation('MODEL_CUT', {{'CUT_FILIAL' , 'xFilial( "CUT" )'}, {'CUT_ID' , 'C91_ID'}, {'CUT_VERSAO' , 'C91_VERSAO'}, {'CUT_DTACOR' , 'C9N_DTACOR'}, {'CUT_TPACOR' , 'C9N_TPACOR'}, {'CUT_PERREF' , 'C9O_PERREF'}, {'CUT_ESTABE' , 'C9P_ESTABE'}, {'CUT_LOTACA' , 'C9P_LOTACA'}, {'CUT_TRABAL' , 'C9Q_TRABAL'}, {'CUT_CODCAT' , 'C9Q_CODCAT'}}, CUT->(IndexKey(1)))

// INFORMAÇÕES DE PAGAMENTOS EFETUADOS
oModel:AddGrid('MODEL_CRN', 'MODEL_C91', oStruCRN)
oModel:GetModel('MODEL_CRN'):SetOptional(.T.)
oModel:GetModel('MODEL_CRN'):SetUniqueLine({'CRN_TPTRIB', 'CRN_IDPROC'})

oModel:SetRelation('MODEL_CRN', {{'CRN_FILIAL' , 'xFilial( "CRN" )'}, {'CRN_ID' , 'C91_ID'}, {'CRN_VERSAO' , 'C91_VERSAO'}}, CRN->(IndexKey(1)))

// TOTALIZAÇÃO DAS REMUNERAÇÕES
oModel:AddGrid('MODEL_C9U', 'MODEL_C91', oStruC9U)
oModel:GetModel('MODEL_C9U'):SetOptional(.T.)
oModel:GetModel('MODEL_C9U'):SetUniqueLine({'C9U_PERREF', 'C9U_TRABAL', 'C9U_CODCAT'})

oModel:SetRelation('MODEL_C9U', {{'C9U_FILIAL' , 'xFilial( "C9U" )'}, {'C9U_ID' , 'C91_ID'}, {'C9U_VERSAO' , 'C91_VERSAO'}}, C9U->(IndexKey(1)))

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 03/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA250' )

Local oStruC91a := Nil
Local oStruC91b := Nil
Local oStruC91c := Nil
Local oStruC9J := FWFormStruct( 2, 'C9J' )
Local oStruC9K := FWFormStruct( 2, 'C9K' )
Local oStruC9L := FWFormStruct( 2, 'C9L' )
Local oStruC9M := FWFormStruct( 2, 'C9M' )
Local oStruCUS := FWFormStruct( 2, 'CUS' )
Local oStruCUT := FWFormStruct( 2, 'CUT' )
Local oStruC9N := FWFormStruct( 2, 'C9N' )
Local oStruC9O := FWFormStruct( 2, 'C9O' )
Local oStruC9P := FWFormStruct( 2, 'C9P' )
Local oStruC9Q := FWFormStruct( 2, 'C9Q' )
Local oStruC9R := FWFormStruct( 2, 'C9R' )
Local oStruCRN := FWFormStruct( 2, 'CRN' )
Local oStruC9U := FWFormStruct( 2, 'C9U' )
Local oView    := FWFormView():New()
Local cCmpFil  := ''

oView:SetModel( oModel )

// Campos do folder Informacoes da Folha
cCmpFil := 'C91_ID|C91_INDAPU|C91_PERAPU|'
oStruC91a := FwFormStruct( 2, 'C91', {|x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder Informacoes do Trabalhador
cCmpFil := 'C91_TRABAL|C91_DTRABA|C91_INDSIM|C91_CNPJSI|C91_FPASSI|C91_DFPAS|C91_TERSIN|'
oStruC91b := FwFormStruct( 2, 'C91', {|x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder Informacoes de Multiplus Vinculos
cCmpFil := 'C91_INDMVI|'
oStruC91c := FwFormStruct( 2, 'C91', {|x| AllTrim( x ) + "|" $ cCmpFil } )

oView:AddField( 'VIEW_C91a', oStruC91a, 'MODEL_C91' )
oView:AddField( 'VIEW_C91b', oStruC91b, 'MODEL_C91' )
oView:AddField( 'VIEW_C91c', oStruC91c, 'MODEL_C91' )
oView:AddGrid( 'VIEW_C9J', oStruC9J, 'MODEL_C9J' )
oView:EnableTitleView( 'VIEW_C9J', STR0009 ) // "Ind.Mult.Vinc." 

oView:AddGrid( 'VIEW_C9K', oStruC9K, 'MODEL_C9K' )
oView:AddGrid( 'VIEW_C9L', oStruC9L, 'MODEL_C9L' )
oView:AddGrid( 'VIEW_C9M', oStruC9M, 'MODEL_C9M' )
oView:AddGrid( 'VIEW_CUS', oStruCUS, 'MODEL_CUS' )
oView:AddGrid( 'VIEW_CUT', oStruCUT, 'MODEL_CUT' )

oView:AddGrid( 'VIEW_C9N', oStruC9N, 'MODEL_C9N' )
oView:AddGrid( 'VIEW_C9O', oStruC9O, 'MODEL_C9O' )
oView:AddGrid( 'VIEW_C9P', oStruC9P, 'MODEL_C9P' )
oView:AddGrid( 'VIEW_C9Q', oStruC9Q, 'MODEL_C9Q' )
oView:AddGrid( 'VIEW_C9R', oStruC9R, 'MODEL_C9R' )

oView:AddGrid( 'VIEW_CRN', oStruCRN, 'MODEL_CRN' )

oView:AddGrid( 'VIEW_C9U', oStruC9U, 'MODEL_C9U' )

oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 30 )
oView:CreateHorizontalBox( 'PAINEL_INFERIOR', 70 )

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0002 ) //"Informações da Folha"
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0003 ) //"Informações do Trabalhador"
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA03', STR0004 ) //"Informações de Multiplus Vínculos"

oView:CreateHorizontalBox( 'C91a', 100,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'C91b', 100,,, 'FOLDER_SUPERIOR', 'ABA02' )
oView:CreateHorizontalBox( 'C91c', 30,,, 'FOLDER_SUPERIOR', 'ABA03' )
oView:CreateHorizontalBox( 'C9J', 70,,, 'FOLDER_SUPERIOR', 'ABA03' )

oView:CreateFolder( 'FOLDER_INFERIOR', 'PAINEL_INFERIOR' )
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA01', STR0005 ) //"Informações do Estabelecimento/Lotação"
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA02', STR0006 ) //"Informações de Acordo/Dissídio/Convenção"
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA03', "Proc. Judiciario Remuneração" ) //"Proc. Judiciario Remuneração"
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA04', STR0008 ) //"Totalização das Remunerações"

oView:CreateHorizontalBox  ( 'C9K', 30,,, 'FOLDER_INFERIOR', 'ABA01' )
oView:CreateHorizontalBox  ( 'C9L', 30,,, 'FOLDER_INFERIOR', 'ABA01' )
oView:CreateHorizontalBox  ( 'FOLDER_INFERIOR_ABA03', 40,,, 'FOLDER_INFERIOR', 'ABA01' )
oView:CreateFolder( 'FOLDER_INFERIOR_ABA01_FOLDERS', 'FOLDER_INFERIOR_ABA03' )

oView:AddSheet( 'FOLDER_INFERIOR_ABA01_FOLDERS', 'ABA01', "Itens Rem. Trab." )	
oView:AddSheet( 'FOLDER_INFERIOR_ABA01_FOLDERS', 'ABA02', "Pensão Alimentícia" )
oView:CreateHorizontalBox( 'C9M', 100,,,'FOLDER_INFERIOR_ABA01_FOLDERS', 'ABA01' )
oView:CreateHorizontalBox( 'CUS', 100,,,'FOLDER_INFERIOR_ABA01_FOLDERS', 'ABA02' )

oView:CreateHorizontalBox( 'C9N', 18,,, 'FOLDER_INFERIOR', 'ABA02' )
oView:CreateHorizontalBox( 'C9O', 16,,, 'FOLDER_INFERIOR', 'ABA02' )
oView:CreateHorizontalBox( 'C9P', 21,,, 'FOLDER_INFERIOR', 'ABA02' )
oView:CreateHorizontalBox( 'C9Q', 20,,, 'FOLDER_INFERIOR', 'ABA02' )
oView:CreateHorizontalBox  ( 'FOLDER_INFERIOR_ABA04', 25,,, 'FOLDER_INFERIOR', 'ABA02' )
oView:CreateFolder( 'FOLDER_INFERIOR_ABA04_FOLDERS', 'FOLDER_INFERIOR_ABA04' )

oView:AddSheet( 'FOLDER_INFERIOR_ABA04_FOLDERS', 'ABA05', "Itens Rem. Trab." )	
oView:AddSheet( 'FOLDER_INFERIOR_ABA04_FOLDERS', 'ABA06', "Pensão Alimentícia" )	
oView:CreateHorizontalBox( 'C9R', 100,,,'FOLDER_INFERIOR_ABA04_FOLDERS', 'ABA05' )
oView:CreateHorizontalBox( 'CUT', 100,,,'FOLDER_INFERIOR_ABA04_FOLDERS', 'ABA06' )

oView:CreateHorizontalBox( 'CRN', 100,,, 'FOLDER_INFERIOR', 'ABA03' )
oView:CreateHorizontalBox( 'C9U', 100,,, 'FOLDER_INFERIOR', 'ABA04' )

oView:SetOwnerView( 'VIEW_C91a' , 'C91a')
oView:SetOwnerView( 'VIEW_C91b' , 'C91b')
oView:SetOwnerView( 'VIEW_C91c' , 'C91c')
oView:SetOwnerView( 'VIEW_C9J' , 'C9J')

oView:SetOwnerView( 'VIEW_C9K' , 'C9K')
oView:SetOwnerView( 'VIEW_C9L' , 'C9L')
oView:SetOwnerView( 'VIEW_C9M' , 'C9M')
oView:SetOwnerView( 'VIEW_CUS' , 'CUS')

oView:SetOwnerView( 'VIEW_C9N' , 'C9N')
oView:SetOwnerView( 'VIEW_C9O' , 'C9O')
oView:SetOwnerView( 'VIEW_C9P' , 'C9P')
oView:SetOwnerView( 'VIEW_C9Q' , 'C9Q')
oView:SetOwnerView( 'VIEW_C9R' , 'C9R')
oView:SetOwnerView( 'VIEW_CUT' , 'CUT')

oView:SetOwnerView( 'VIEW_CRN' , 'CRN')

oView:SetOwnerView( 'VIEW_C9U' , 'C9U') 

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC91a,"C91")
EndIf

Return oView
   
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF250Xml
Funcao de geracao do XML para atender o registro S-1080
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-2320

@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF250Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "1200"
Local cReg		:= "FpRemuneracao"
Local aMensal	:= {}
Local aRecibo	:= {}
Local nQtdSF	:= 0
Local nQtdIRRF  := 0

If C91->C91_EVENTO $ "I|A"

	AADD(aMensal,C91->C91_INDAPU)    
	AADD(aMensal,C91->C91_PERAPU)    	
		
	C9V->( DbSetOrder( 1 ) )
	C9V->( MsSeek ( xFilial("C9V")+C91->C91_TRABAL) )    	
		
	cXml +=	"<ideTrabalhador>"
	cXml +=		xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=		xTafTag("nisTrab",C9V->C9V_NIS)
	                                                        	
	C9Y->( DbSetOrder( 1 ) )	                            
	If C9Y->( MsSeek ( xFilial("C9Y")+C9V->(C9V_ID+C9V_VERSAO)))    				
		While !C9Y->(Eof()) .And. AllTrim(C9V->(C9V_ID+C9V_VERSAO)) == AllTrim(C9Y->(C9Y_ID+C9Y_VERSAO))	    			
			nQtdSF++        
	        If C9Y->C9Y_DEPIRF == "1"
				nQtdIRRF++
			EndIf							
		C9Y->(DbSkip())
	    EndDo		
	EndIf
	
	cXml +=		xTafTag("qtdDepSF",nQtdSF)
	cXml +=		xTafTag("qtdDepIRRF",nQtdIRRF)
	cXml +=		"<infoMultiplosVinculos>"
	cXml +=			xTafTag("indMV",C91->C91_INDMVI)	

	C9J->( DbSetOrder( 1 ) )	                            
	If C9J->( MsSeek ( xFilial("C9J")+C91->(C91_ID+C91_VERSAO)))    				
		While !C9J->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(C9J->(C9J_ID+C9J_VERSAO))	 
	
			cXml +=			"<remunOutrasEmpresas>"
			cXml +=				xTafTag("tpInscricao",C9J->C9J_TPINSC)
			cXml +=				xTafTag("nrInscricao",C9J->C9J_NRINSC)
			cXml +=				xTafTag("vlrRemuneracao",C9J->C9J_VLREMU,PesqPict("C9J","C9J_VLREMU")) 
			cXml +=			"</remunOutrasEmpresas>"		
		
			C9J->(DbSkip())
	    EndDo    
    EndIf	
	cXml +=		"</infoMultiplosVinculos>"
	cXml +=		"<infoSimplesAtivConcomitante>"
	cXml +=			xTafTag("indSimples",C91->C91_INDSIM)
	cXml +=		"</infoSimplesAtivConcomitante>"

	cXml +=		"<infoComplementares>"
	cXml +=			xTafTag("nomeTrab",C9V->C9V_NOME)
	cXml +=			xTafTag("dtNascto",C9V->C9V_DTNASC)
	
	CUP->(DBSetOrder(1))
	CUP->(MsSeek(C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO)) 

	cXml +=		xTafTag("codCBO",POSICIONE("C8Z",1, xFilial("C8Z")+CUP->CUP_CODCBO,"C8Z_CODIGO"))	
	cXml +=		xTafTag("natAtividade",CUP->CUP_NATATV)
    cXml +=		"</infoComplementares>"

	cXml +=		"<infoTrabAvulso>"
	cXml +=			xTafTag("cnpjSindicato",C91->C91_CNPJSI)	
	cXml +=			xTafTag("fpasSindicato",POSICIONE("C8A",1, xFilial("C8A")+C91->C91_FPASSI,"C8A_CDFPAS"))
	cXml +=			xTafTag("codTerceiros",POSICIONE("C8A",1, xFilial("C8A")+C91->C91_FPASSI,"C8A_CODTER"))
	cXml +=		"</infoTrabAvulso>"
	
	CRN->( DbSetOrder( 1 ) )	                            
	If CRN->( MsSeek ( xFilial("CRN")+C91->(C91_ID+C91_VERSAO)))    				
		While !CRN->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(CRN->(CRN_ID+CRN_VERSAO))	 	
				
			cXml += "<procJudTrabalhador>"
			cXml +=		xTafTag("tpTributo",CRN->CRN_TPTRIB)			

			C93->(DbSetOrder(5))
			C93->(MsSeek(xFilial("C93") + CRN->CRN_IDPROC + "1"))
			cXml +=		xTafTag("nrProcJud",C93->C93_NRPROC)
							
			cXml +="</procJudTrabalhador>"				
		
		CRN->(DbSkip())
		EndDo 	       	      
	EndIf	
		
	cXml +=	"</ideTrabalhador>"

	C9K->( DbSetOrder( 1 ) )	                            
	If C9K->( MsSeek ( xFilial("C9K")+C91->(C91_ID+C91_VERSAO)))    				

		cXml +=	"<infoPeriodoApuracao>"	

		While !C9K->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(C9K->(C9K_ID+C9K_VERSAO))	 
		
			cXml +=		"<ideEstabLotacao>"
			cXml +=			xTafTag("tpInscricao",POSICIONE("C92",1, xFilial("C92")+C9K->C9K_ESTABE,"C92_TPINSC"))
			cXml +=			xTafTag("nrInscricao",POSICIONE("C92",1, xFilial("C92")+C9K->C9K_ESTABE,"C92_NRINSC"))
			cXml +=			xTafTag("codLotacao",POSICIONE("C99",1, xFilial("C99")+C9K->C9K_LOTACA,"C99_CODIGO")) 

			C9L->( DbSetOrder( 1 ) )	                            
			If C9L->( MsSeek ( xFilial("C9L")+C9K->(C9K_ID+C9K_VERSAO+C9K_ESTABE+C9K_LOTACA)))    				
				While !C9L->(Eof()) .And. AllTrim(C9L->(C9L_ID+C9L_VERSAO+C9L_ESTABE+C9L_LOTACA)) == AllTrim(C9K->(C9K_ID+C9K_VERSAO+C9K_ESTABE+C9K_LOTACA))	 

					cXml +=			"<remunPeriodoApuracao>"
					cXml +=				xTafTag("matricula",POSICIONE("CUP",1, xFilial("CUP")+C9L->C9L_TRABAL,"CUP_MATRIC")) 															
					cXml +=				xTafTag("codCateg",POSICIONE("C87",1, xFilial("C87")+C9L->C9L_CODCAT,"C87_CODIGO"))
					cXml +=				xTafTag("bcCP",C9L->C9L_BCPREV,PesqPict("C9L","C9L_BCPREV"))     
					cXml +=				xTafTag("bcIRRF",C9L->C9L_BCIRRF,PesqPict("C9L","C9L_BCIRRF"))   
					cXml +=				xTafTag("bcFGTS",C9L->C9L_BCFGTS,PesqPict("C9L","C9L_BCFGTS"))   
					cXml +=				xTafTag("descCP",C9L->C9L_VDESPR,PesqPict("C9L","C9L_VDESPR"))   
					cXml +=				xTafTag("vlrProventos",C9L->C9L_PROVEN,PesqPict("C9L","C9L_PROVEN"))   
					cXml +=				xTafTag("vlrDescontos",C9L->C9L_DESCON,PesqPict("C9L","C9L_DESCON"))   				
					cXml +=				xTafTag("vlrLiquido",C9L->C9L_VLRLIQ,PesqPict("C9L","C9L_VLRLIQ"))     
	
					C9M->( DbSetOrder( 1 ) )	                            
					If C9M->( MsSeek ( xFilial("C9M")+C9L->(C9L_ID+C9L_VERSAO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL+C9L_CODCAT)))
						While !C9L->(Eof()) .And. AllTrim(C9L->(C9L_ID+C9L_VERSAO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL+C9L_CODCAT)) == AllTrim(C9M->(C9M_ID+C9M_VERSAO+C9M_ESTABE+C9M_LOTACA+C9M_TRABAL+C9M_CODCAT))	 	
							cXml +=				"<itensRemun>"
							cXml +=					xTafTag("codRubrica",POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_CODRUB")) 	
							cXml +=					xTafTag("qtdRubrica",C9M->C9M_QTDRUB,PesqPict("C9M","C9M_QTDRUB"))
							cXml +=					xTafTag("vlrUnitario",C9M->C9M_VLRUNT,PesqPict("C9M","C9M_VLRUNT"))
							cXml +=					xTafTag("vlrRubrica",C9M->C9M_VLRRUB,PesqPict("C9M","C9M_VLRRUB"))
							cXml +=				"</itensRemun>" 
					
						C9M->(DbSkip())
				   	 	EndDo    						
					EndIf				   	 	
                    
					cXml +=				"<infoAgenteNocivo>"
					cXml +=					xTafTag("grauExp",POSICIONE("C88",1, xFilial("C88")+C9L->C9L_GRAEXP,"C88_CODIGO")) 
					cXml +=				"</infoAgenteNocivo>"
					
					If Empty(C9L->C9L_NRECDE)
										
						AADD(aRecibo,{C9V->C9V_FILIAL,C9V->C9V_ID,C9V->C9V_VERSAO,POSICIONE("CUP",1, xFilial("CUP")+C9L->C9L_TRABAL,"CUP_MATRIC")})
						cXml +=				"<infoRescisao>"
						cXml +=					xTafTag("nrReciboDeslig",xFunRecibo(aRecibo))
						cXml +=				"</infoRescisao>"
																																			
					Else					
						cXml +=				"<infoRescisao>"
						cXml +=					xTafTag("nrReciboDeslig",C9L->C9L_NRECDE)
						cXml +=				"</infoRescisao>"
					EndIf

					CUS->( DbSetOrder( 1 ) )	                            
					If CUS->( MsSeek ( xFilial("CUS")+C9L->(C9L_ID+C9L_VERSAO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL+C9L_CODCAT)))
						While !C9L->(Eof()) .And. AllTrim(C9L->(C9L_ID+C9L_VERSAO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL+C9L_CODCAT)) == AllTrim(CUS->(CUS_ID+CUS_VERSAO+CUS_ESTABE+CUS_LOTACA+CUS_TRABAL+CUS_CODCAT))	 								

								cXml +=	"<pensaoAlimenticia>"								
								cXml +=	xTafTag("cpfBeneficiario",CUS->CUS_CPFBEN)																
								cXml +=	xTafTag("dtNasctoBeneficiario",CUS->CUS_DTNBEN)								
								cXml +=	xTafTag("nomeBeneficiario",CUS->CUS_NOMBEN)								
								cXml +=	xTafTag("vlrPensao",CUS->CUS_VLPEN,PesqPict("CUS","CUS_VLPEN"))										
								cXml +=	"</pensaoAlimenticia>"   
							
						CUS->(DbSkip())
				   	 	EndDo    						
					EndIf										
						
					cXml +=			"</remunPeriodoApuracao>"
			
					C9L->(DbSkip())
			    EndDo    
			EndIf

			cXml +=		"</ideEstabLotacao>"
			C9K->(DbSkip())
	    EndDo       

		cXml +=	"</infoPeriodoApuracao>"	    
	    
    EndIf			
		
	C9N->( DbSetOrder( 1 ) )	                            
	If C9N->( MsSeek ( xFilial("C9N")+C91->(C91_ID+C91_VERSAO)))    				

		cXml +=	"<infoPeriodoAnterior>"

		While !C9N->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(C9N->(C9N_ID+C9N_VERSAO))	 

			cXml +=		"<ideAcordoDissidio>"	
			cXml +=			xTafTag("dtAcordo",C9N->C9N_DTACOR)  
			cXml +=			xTafTag("tpAcordo",C9N->C9N_TPACOR)  
							
			C9O->( DbSetOrder( 1 ) )	                            
			If C9O->( MsSeek ( xFilial("C9O")+C9N->(C9N_ID+C9N_VERSAO+DTOS(C9N_DTACOR)+C9N_TPACOR)))    				
				While !C9O->(Eof()) .And. AllTrim(C9N->(C9N_ID+C9N_VERSAO+DTOS(C9N_DTACOR)+C9N_TPACOR)) == AllTrim(C9O->(C9O_ID+C9O_VERSAO+DTOS(C9O_DTACOR)+C9O_TPACOR))	 
			
					cXml +=			"<idePeriodo>"
					cXml +=				xTafTag("perReferencia",C9O->C9O_PERREF)

					C9P->( DbSetOrder( 1 ) )	                            
					If C9P->( MsSeek ( xFilial("C9P")+C9O->(C9O_ID+C9O_VERSAO+DTOS(C9O_DTACOR)+C9O_TPACOR+C9O_PERREF)))    				
						While !C9P->(Eof()) .And. AllTrim(C9O->(C9O_ID+C9O_VERSAO+DTOS(C9O_DTACOR)+C9O_TPACOR+C9O_PERREF)) == AllTrim(C9P->(C9P_ID+C9P_VERSAO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF))	 
										
							cXml +=				"<ideEstabLotacao>"
							cXml +=					xTafTag("tpInscricao",POSICIONE("C92",1, xFilial("C92")+C9P->C9P_ESTABE,"C92_TPINSC"))
							cXml +=					xTafTag("nrInscricao",POSICIONE("C92",1, xFilial("C92")+C9P->C9P_ESTABE,"C92_NRINSC"))
							cXml +=					xTafTag("codLotacao",POSICIONE("C99",1, xFilial("C99")+C9P->C9P_LOTACA,"C99_CODIGO")) 							
						
							C9Q->( DbSetOrder( 1 ) )	                            
							If C9Q->( MsSeek ( xFilial("C9Q")+C9P->(C9P_ID+C9P_VERSAO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF+C9P_ESTABE+C9P_LOTACA)))    				
								While !C9Q->(Eof()) .And. AllTrim(C9P->(C9P_ID+C9P_VERSAO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF+C9P_ESTABE+C9P_LOTACA)) == AllTrim(C9Q->(C9Q_ID+C9Q_VERSAO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA))	 

									cXml +=					"<remunPeriodoAnterior>"
									cXml +=						xTafTag("matricula",POSICIONE("CUP",1, xFilial("CUP")+C9Q->C9Q_TRABAL,"CUP_MATRIC"))
									cXml +=						xTafTag("codCateg",POSICIONE("C87",1, xFilial("C87")+C9Q->C9Q_CODCAT,"C87_CODIGO"))									
									cXml +=						xTafTag("bcCP",C9Q->C9Q_BCPREV,PesqPict("C9Q","C9Q_BCPREV"))
									cXml +=						xTafTag("bcIRRF",C9Q->C9Q_BCIRRF,PesqPict("C9Q","C9Q_BCIRRF"))
									cXml +=						xTafTag("bcFGTS",C9Q->C9Q_BCFGTS,PesqPict("C9Q","C9Q_BCFGTS"))
									cXml +=						xTafTag("descCP",C9Q->C9Q_VDESPR,PesqPict("C9Q","C9Q_VDESPR"))
									cXml +=						xTafTag("vlrProventos",C9Q->C9Q_PROVEN,PesqPict("C9Q","C9Q_PROVEN"))
									cXml +=						xTafTag("vlrDescontos",C9Q->C9Q_DESCON,PesqPict("C9Q","C9Q_DESCON"))
									cXml +=						xTafTag("vlrLiquido",C9Q->C9Q_VLRLIQ,PesqPict("C9Q","C9Q_VLRLIQ"))

									C9R->( DbSetOrder( 1 ) )	                            
									If C9R->( MsSeek ( xFilial("C9R")+C9Q->(C9Q_ID+C9Q_VERSAO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL+C9Q_CODCAT)))
										While !C9R->(Eof()) .And. AllTrim(C9Q->(C9Q_ID+C9Q_VERSAO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL+C9Q_CODCAT)) == AllTrim(C9R->(C9R_ID+C9R_VERSAO+DTOS(C9R_DTACOR)+C9R_TPACOR+C9R_PERREF+C9R_ESTABE+C9R_LOTACA+C9R_TRABAL+C9R_CODCAT))

											cXml +=						"<itensRemun>"
											cXml +=							xTafTag("codRubrica",POSICIONE("C8R",1, xFilial("C8R")+C9R->C9R_CODRUB,"C8R_CODRUB"))  
											cXml +=							xTafTag("qtdRubrica",C9R->C9R_QTDRUB,PesqPict("C9R","C9R_QTDRUB"))
											cXml +=							xTafTag("vlrUnitario",C9R->C9R_VLRUNT,PesqPict("C9R","C9R_VLRUNT"))
											cXml +=							xTafTag("vlrRubrica",C9R->C9R_VLRRUB,PesqPict("C9R","C9R_VLRRUB"))
											cXml +=						"</itensRemun>" 
									
										C9R->(DbSkip())
										EndDo 																
							    	EndIf   									
									
									cXml +=						"<infoAgenteNocivo>"									
									cXml +=							xTafTag("grauExp",POSICIONE("C88",1, xFilial("C88")+C9Q->C9Q_GRAEXP,"C88_CODIGO"))
									cXml +=						"</infoAgenteNocivo>"
																											
									CUT->( DbSetOrder( 1 ) )	                            
									If CUT->( MsSeek ( xFilial("CUT")+C9Q->(C9Q_ID+C9Q_VERSAO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL+C9Q_CODCAT)))
										While !CUT->(Eof()) .And. AllTrim(C9Q->(C9Q_ID+C9Q_VERSAO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL+C9Q_CODCAT)) == AllTrim(CUT->(CUT_ID+CUT_VERSAO+DTOS(CUT_DTACOR)+CUT_TPACOR+CUT_PERREF+CUT_ESTABE+CUT_LOTACA+CUT_TRABAL+CUT_CODCAT))
				
												cXml +=	"<pensaoAlimenticia>"
												cXml +=	xTafTag("cpfBeneficiario",CUT->CUT_CPFBEN)
												cXml +=	xTafTag("dtNasctoBeneficiario",CUT->CUT_DTNBEN)
												cXml +=	xTafTag("nomeBeneficiario",CUT->CUT_NOMBEN)
												cXml +=	xTafTag("vlrPensao",CUT->CUT_VLPEN,PesqPict("CUT","CUT_VLPEN"))
												cXml +=	"</pensaoAlimenticia>"
											
										CUT->(DbSkip())
								   	 	EndDo    						
									EndIf										
																																							
									cXml +=					"</remunPeriodoAnterior>"
								
								C9Q->(DbSkip())
								EndDo 																
					    	EndIf   						
							cXml +=				"</ideEstabLotacao>" 					    					    
						C9P->(DbSkip())
						EndDo 	
					EndIf
					cXml +=			"</idePeriodo>"
					C9O->(DbSkip())
					EndDo
				EndIf 				
			cXml +=		"</ideAcordoDissidio>"			
			C9N->(DbSkip())
			EndDo 	       			
		cXml +=	"</infoPeriodoAnterior>"
	EndIF

	C9U->( DbSetOrder( 1 ) )	                            
	If C9U->( MsSeek ( xFilial("C9U")+C91->(C91_ID+C91_VERSAO)))    				
		While !C9U->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(C9U->(C9U_ID+C9U_VERSAO))	 			
	
			cXml +=	"<totRemuneracao>"
			cXml +=		xTafTag("perReferencia",C9U->C9U_PERREF) 
			cXml +=		xTafTag("matricula",POSICIONE("CUP",1, xFilial("CUP")+C9U->C9U_TRABAL,"CUP_MATRIC"))     
			cXml +=		xTafTag("codCateg",POSICIONE("C87",1, xFilial("C87")+C9U->C9U_CODCAT,"C87_CODIGO"))									
			cXml +=		xTafTag("bcCP",C9U->C9U_BCPREV,PesqPict("C9U","C9U_BCPREV"))   
			cXml +=		xTafTag("bcFGTS",C9U->C9U_BCFGTS,PesqPict("C9U","C9U_BCFGTS")) 
			cXml +=		xTafTag("bcIRRF",C9U->C9U_BCIRRF,PesqPict("C9U","C9U_BCIRRF")) 
			cXml +=		xTafTag("descCP",C9U->C9U_VDESPR,PesqPict("C9U","C9U_VDESPR")) 
			cXml +=	"</totRemuneracao>"   
		
		C9U->(DbSkip())
		EndDo 	
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C91",cLayout,cReg,aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)    

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF250Grv    
Funcao de gravacao para atender o registro S-1200

@parametros
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oXML   -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Fabio V. Santana
@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF250Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd := "|C91_FILIAL|C91_ID|C91_VERSAO|C91_VERANT|C91_PROTPN|C91_EVENTO|C91_STATUS|C91_ATIVO|"

Local lRet 		:= .F.
Local nJ		:= 0 
Local nlI		:= 0			

Local aIncons	 := {} 			
Local aRules     := {} 
Local aChave     := {} 
Local aRecibo    := {}
Local cIdFunc 	:= ""  
Local cMatricC9L := ""
Local cMatricC9Q := ""
Local cMatricC9U := ""

Local cC9JPath	:= "" 
Local cC9KPath	:= "" 
Local cC9LPath	:= "" 
Local cC9MPath	:= "" 
Local cC9NPath	:= "" 
Local cC9OPath	:= "" 
Local cC9PPath	:= "" 
Local cC9QPath	:= "" 
Local cC9RPath	:= "" 
Local cCRNPath	:= "" 
Local cC9UPath	:= "" 
Local cCUSPath	:= "" 
Local cCUTPath	:= "" 

Local nC9J 		:= ""
Local nC9K 		:= ""
Local nC9L 		:= ""
Local nC9M 		:= ""
Local nC9N 		:= ""
Local nC9O 		:= ""
Local nC9P 		:= ""
Local nC9Q 		:= ""
Local nC9R 		:= ""
Local nCRN 		:= ""
Local nCUS 		:= ""
Local nCUT 		:= ""

Local nC9L_TRABAL	:= 0
Local nC9Q_TRABAL	:= 0
Local nC9U_TRABAL	:= 0

Local oModel  := Nil 

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  := {}

Default cLayout := ""
Default nOpc 	:= 1 			
Default cFilEv  := ""			
Default oXML	:= Nil 			

oDados := oXML

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aChave, {"C", "C91_INDAPU", "/eSocial/evtFpRemuneracao/ideEvento/indApuracao" , .F. } ) 
Aadd( aChave, {"C", "C91_PERAPU", "/eSocial/evtFpRemuneracao/ideEvento/perApuracao" , .F. } ) 
Aadd( aChave, {"C", "C91_TRABAL", FGetIdInt("cpfTrab","","/eSocial/evtFpRemuneracao/ideTrabalhador/cpfTrab") , .T.} )

Begin Transaction	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( 'C91', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA250', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
																
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF250Rul()								                
        		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 

			oModel:LoadValue( "MODEL_C91", "C91_INDAPU", C91->C91_INDAPU)              
			oModel:LoadValue( "MODEL_C91", "C91_PERAPU", C91->C91_PERAPU)              
			oModel:LoadValue( "MODEL_C91", "C91_TRABAL", C91->C91_TRABAL)               
            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_C91", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
			Next 
                
            nC9K := 1
			cC9KPath := "/eSocial/evtFpRemuneracao/infoPeriodoApuracao/ideEstabLotacao[" + CVALTOCHAR(nC9K) + "]"
			
			If nOpc == 4 .And. oDados:XPathHasNode( cC9KPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_C9K' ):Length()
					oModel:GetModel( 'MODEL_C9K' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_C9K' ):DeleteLine()
				Next nJ
			EndIf
                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o XML parseado para gravar as novas informacoes no GRID³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nC9K := 1
			While oDados:XPathHasNode(cC9KPath)  
									
				oModel:GetModel( 'MODEL_C9K' ):LVALID	:= .T.					

				If nOpc == 4 .Or. nC9K > 1
					oModel:GetModel( 'MODEL_C9K' ):AddLine()
   				EndIf
		
				oModel:LoadValue( "MODEL_C9K", "C9K_ESTABE", FTafGetVal( FGetIdInt( "tpInscricao", "nrInscricao", cC9KPath + "/tpInscricao" , cC9KPath + "/nrInscricao" ),"C", .T., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9K", "C9K_LOTACA", FTafGetVal( FGetIdInt( "codLotacao", "", cC9KPath + "/codLotacao"),"C", .T., @aIncons, .F. ) )
                    
                nC9L:= 1
				cC9LPath := cC9KPath+"/remunPeriodoApuracao[" + CVALTOCHAR(nC9L) + "]"
				
				If nOpc == 4 .And. oDados:XPathHasNode( cC9LPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_C9L' ):Length()
						oModel:GetModel( 'MODEL_C9L' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_C9L' ):DeleteLine()
					Next nJ
				EndIf
				
				nC9L := 1
				While oDados:XPathHasNode(cC9LPath)
										
					oModel:GetModel( 'MODEL_C9L' ):LVALID	:= .T.					
        	
					If nOpc == 4 .Or. nC9L > 1
						oModel:GetModel( 'MODEL_C9L' ):AddLine()
    				EndIf
		
					oModel:LoadValue( "MODEL_C9L", "C9L_CODCAT", FTafGetVal( FGetIdInt( "codCateg", "", cC9LPath + "/codCateg"),"C", .T., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_C9L", "C9L_GRAEXP", FTafGetVal( FGetIdInt( "grauExp", "", cC9LPath + "/infoAgenteNocivo/grauExp"),"C", .T., @aIncons, .F. ) )

					oModel:LoadValue( "MODEL_C9L", "C9L_BCPREV"	, FTafGetVal( cC9LPath + "/bcCP", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_C9L", "C9L_BCIRRF"	, FTafGetVal( cC9LPath + "/bcIRRF", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_C9L", "C9L_BCFGTS"	, FTafGetVal( cC9LPath + "/bcFGTS", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_C9L", "C9L_VDESPR"	, FTafGetVal( cC9LPath + "/descCP", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_C9L", "C9L_PROVEN"	, FTafGetVal( cC9LPath + "/vlrProventos", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_C9L", "C9L_DESCON"	, FTafGetVal( cC9LPath + "/vlrDescontos", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_C9L", "C9L_VLRLIQ"	, FTafGetVal( cC9LPath + "/vlrLiquido", "N", .F., @aIncons, .F. ) )

					cMatricC9L := FTafGetVal( cC9LPath + "/matricula", "C", .F., @aIncons, .F. )			  
					
					nC9L_TRABAL := FGetIdInt( "matricula", "", cMatricC9L, , .F. )					
					oModel:LoadValue( "MODEL_C9L", "C9L_TRABAL", nC9L_TRABAL )
										
					cIdFunc := FGetIdInt( "cpfTrab", "", "/eSocial/evtFpRemuneracao/ideTrabalhador/cpfTrab")					
					
					C9V->( DbSetOrder( 1 ) )	
					If C9V->( MsSeek ( xFilial("C9V")+cIdFunc) )  

						AADD(aRecibo,{C9V->C9V_FILIAL,C9V->C9V_ID,C9V->C9V_VERSAO,cMatricC9L})
        	            oModel:LoadValue( "MODEL_C9L", "C9L_NRECDE"	, xFunRecibo(aRecibo) )
					EndIf
	
	                nC9M:= 1
					cC9MPath := cC9LPath+"/itensRemun[" + CVALTOCHAR(nC9M) + "]"
					
					If nOpc == 4 .And. oDados:XPathHasNode( cC9MPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_C9M' ):Length()
							oModel:GetModel( 'MODEL_C9M' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_C9M' ):DeleteLine()
						Next nJ
					EndIf

					nC9M := 1
					While oDados:XPathHasNode(cC9MPath)
											
						oModel:GetModel( 'MODEL_C9M' ):LVALID	:= .T.					
	        	
						If nOpc == 4 .Or. nC9M > 1
							oModel:GetModel( 'MODEL_C9M' ):AddLine()
	    				EndIf			
						
						oModel:LoadValue( "MODEL_C9M", "C9M_CODRUB", FTafGetVal( FGetIdInt( "codRubrica", "", cC9MPath + "/codRubrica"),"C", .T., @aIncons, .F. ) )												
						oModel:LoadValue( "MODEL_C9M", "C9M_QTDRUB"	, FTafGetVal( cC9MPath + "/qtdRubrica", "N", .F., @aIncons, .F. ) )
						oModel:LoadValue( "MODEL_C9M", "C9M_VLRUNT"	, FTafGetVal( cC9MPath + "/vlrUnitario", "N", .F., @aIncons, .F. ) )
						oModel:LoadValue( "MODEL_C9M", "C9M_VLRRUB"	, FTafGetVal( cC9MPath + "/vlrRubrica", "N", .F., @aIncons, .F. ) )
						
		                nC9M++
						cC9MPath := cC9LPath+"/itensRemun[" + CVALTOCHAR(nC9M) + "]"
					EndDo
                     
 	                nCUS:= 1
					cCUSPath := cC9LPath+"/pensaoAlimenticia[" + CVALTOCHAR(nCUS) + "]"
					
					If nOpc == 4 .And. oDados:XPathHasNode( cCUSPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_CUS' ):Length()
							oModel:GetModel( 'MODEL_CUS' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CUS' ):DeleteLine()
						Next nJ
					EndIf

					nCUS := 1
					While oDados:XPathHasNode(cCUSPath)
											
						oModel:GetModel( 'MODEL_CUS' ):LVALID	:= .T.					
	        	
						If nOpc == 4 .Or. nCUS > 1
							oModel:GetModel( 'MODEL_CUS' ):AddLine()
	    				EndIf			

						oModel:LoadValue( "MODEL_CUS", "CUS_CPFBEN", FTafGetVal( cCUSPath + "/cpfBeneficiario", "C", .F., @aIncons, .F. ) )												
						oModel:LoadValue( "MODEL_CUS", "CUS_DTNBEN"	, FTafGetVal( cCUSPath + "/dtNasctoBeneficiario", "D", .F., @aIncons, .F. ) )
						oModel:LoadValue( "MODEL_CUS", "CUS_NOMBEN"	, FTafGetVal( cCUSPath + "/nomeBeneficiario", "C", .F., @aIncons, .F. ) )
						oModel:LoadValue( "MODEL_CUS", "CUS_VLPEN"	, FTafGetVal( cCUSPath + "/vlrPensao", "N", .F., @aIncons, .F. ) )
						
		                nCUS++
						cCUSPath := cC9LPath+"/pensaoAlimenticia[" + CVALTOCHAR(nCUS) + "]"
					EndDo
  
	                nC9L++
					cC9LPath := cC9KPath+"/remunPeriodoApuracao[" + CVALTOCHAR(nC9L) + "]"
				EndDo
    
                nC9K++
				cC9KPath := "/eSocial/evtFpRemuneracao/infoPeriodoApuracao/ideEstabLotacao[" + CVALTOCHAR(nC9K) + "]"
			EndDo

   		    nC9N := 1
			cC9NPath := "/eSocial/evtFpRemuneracao/infoPeriodoAnterior/ideAcordoDissidio[" + CVALTOCHAR(nC9N) + "]"
			
			If nOpc == 4 .And. oDados:XPathHasNode( cC9NPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_C9N' ):Length()
					oModel:GetModel( 'MODEL_C9N' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_C9N' ):DeleteLine()
				Next nJ
			EndIf
                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o XML parseado para gravar as novas informacoes no GRID³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nC9N := 1
			While oDados:XPathHasNode(cC9NPath)  
									
				oModel:GetModel( 'MODEL_C9N' ):LVALID	:= .T.					

				If nOpc == 4 .Or. nC9N > 1
					oModel:GetModel( 'MODEL_C9N' ):AddLine()
   				EndIf
		        		
				oModel:LoadValue( "MODEL_C9N", "C9N_DTACOR"	, FTafGetVal( cC9NPath + "/dtAcordo", "D", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9N", "C9N_TPACOR"	, FTafGetVal( cC9NPath + "/tpAcordo", "C", .F., @aIncons, .F. ) )
		
                nC9O:= 1
				cC9OPath := cC9NPath + "/idePeriodo[" + CVALTOCHAR(nC9O) + "]"
						
				If nOpc == 4 .And. oDados:XPathHasNode( cC9OPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_C9O' ):Length()
						oModel:GetModel( 'MODEL_C9O' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_C9O' ):DeleteLine()
					Next nJ
				EndIf
				
				nC9O := 1
				While oDados:XPathHasNode(cC9OPath)
										
					oModel:GetModel( 'MODEL_C9O' ):LVALID	:= .T.					
        	
					If nOpc == 4 .Or. nC9O > 1
						oModel:GetModel( 'MODEL_C9O' ):AddLine()
    				EndIf
		            
					oModel:LoadValue( "MODEL_C9O", "C9O_PERREF"	,FTafGetVal( cC9OPath + "/perReferencia", "C", .F., @aIncons, .F. ) )		
		
	                nC9P:= 1
					cC9PPath := cC9OPath + "/ideEstabLotacao[" + CVALTOCHAR(nC9P) + "]
										
					If nOpc == 4 .And. oDados:XPathHasNode( cC9PPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_C9P' ):Length()
							oModel:GetModel( 'MODEL_C9P' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_C9P' ):DeleteLine()
						Next nJ
					EndIf

					nC9P := 1
					While oDados:XPathHasNode(cC9PPath)
											
						oModel:GetModel( 'MODEL_C9P' ):LVALID	:= .T.					
	        	
						If nOpc == 4 .Or. nC9P > 1
							oModel:GetModel( 'MODEL_C9P' ):AddLine()
	    				EndIf			

						oModel:LoadValue( "MODEL_C9P", "C9P_ESTABE", FTafGetVal( FGetIdInt( "tpInscricao", "nrInscricao", cC9PPath + "/tpInscricao" , cC9PPath + "/nrInscricao" ),"C", .T., @aIncons, .F. ) )
						oModel:LoadValue( "MODEL_C9P", "C9P_LOTACA", FTafGetVal( FGetIdInt( "codLotacao", "", cC9PPath + "/codLotacao"),"C", .T., @aIncons, .F. ) )

		                nC9Q:= 1
						cC9QPath := cC9PPath+ "/remunPeriodoAnterior[" + CVALTOCHAR(nC9Q) + "]"
						
						If nOpc == 4 .And. oDados:XPathHasNode( cC9QPath )
							For nJ := 1 to oModel:GetModel( 'MODEL_C9Q' ):Length()
								oModel:GetModel( 'MODEL_C9Q' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_C9Q' ):DeleteLine()
							Next nJ
						EndIf
										     
					    nC9Q := 1
						While oDados:XPathHasNode(cC9QPath)
											
							oModel:GetModel( 'MODEL_C9Q' ):LVALID	:= .T.					
		        	
							If nOpc == 4 .Or. nC9Q > 1
								oModel:GetModel( 'MODEL_C9Q' ):AddLine()
		    				EndIf				
			                
							oModel:LoadValue( "MODEL_C9Q", "C9Q_CODCAT", FTafGetVal( FGetIdInt( "codCateg", "", cC9QPath + "/codCateg"),"C", .T., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_C9Q", "C9Q_GRAEXP", FTafGetVal( FGetIdInt( "grauExp", "", cC9QPath + "/infoAgenteNocivo/grauExp"),"C", .T., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_C9Q", "C9Q_BCPREV"	, FTafGetVal( cC9QPath + "/bcCP", "N", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_C9Q", "C9Q_BCIRRF"	, FTafGetVal( cC9QPath + "/bcIRRF", "N", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_C9Q", "C9Q_BCFGTS"	, FTafGetVal( cC9QPath + "/bcFGTS", "N", .F., @aIncons, .F. ) )										
							oModel:LoadValue( "MODEL_C9Q", "C9Q_VDESPR"	, FTafGetVal( cC9QPath + "/descCP", "N", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_C9Q", "C9Q_PROVEN"	, FTafGetVal( cC9QPath + "/vlrProventos", "N", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_C9Q", "C9Q_DESCON"	, FTafGetVal( cC9QPath + "/vlrDescontos", "N", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_C9Q", "C9Q_VLRLIQ"	, FTafGetVal( cC9QPath + "/vlrLiquido", "N", .F., @aIncons, .F. ) )					

							cMatricC9Q := FTafGetVal( cC9QPath + "/matricula", "C", .F., @aIncons, .F. )			  
							
							nC9Q_TRABAL := FGetIdInt( "matricula", "", cMatricC9Q, , .F. )					
							oModel:LoadValue( "MODEL_C9Q", "C9Q_TRABAL", nC9Q_TRABAL )

							nC9R:= 1
							cC9RPath := cC9QPath + "/itensRemun[" + CVALTOCHAR(nC9R) + "]"
						    													
							If nOpc == 4 .And. oDados:XPathHasNode( cC9RPath )
								For nJ := 1 to oModel:GetModel( 'MODEL_C9R' ):Length()
									oModel:GetModel( 'MODEL_C9R' ):GoLine(nJ)
									oModel:GetModel( 'MODEL_C9R' ):DeleteLine()
								Next nJ
							EndIf
							
							nC9R := 1								        
							While oDados:XPathHasNode(cC9RPath) 
											
								oModel:GetModel( 'MODEL_C9R' ):LVALID	:= .T.					
			        	
								If nOpc == 4 .Or. nC9R > 1
									oModel:GetModel( 'MODEL_C9R' ):AddLine()
			    				EndIf			
									
								oModel:LoadValue( "MODEL_C9R", "C9R_CODRUB", FTafGetVal( FGetIdInt( "codRubrica", "", cC9RPath + "/codRubrica"),"C", .T., @aIncons, .F. ) )							
								oModel:LoadValue( "MODEL_C9R", "C9R_QTDRUB"	, FTafGetVal( cC9RPath + "/qtdRubrica", "N", .F., @aIncons, .F. ) )					
								oModel:LoadValue( "MODEL_C9R", "C9R_VLRUNT"	, FTafGetVal( cC9RPath + "/vlrUnitario", "N", .F., @aIncons, .F. ) )					
								oModel:LoadValue( "MODEL_C9R", "C9R_VLRRUB"	, FTafGetVal( cC9RPath + "/vlrRubrica", "N", .F., @aIncons, .F. ) )					
														
				                nC9R++
								cC9RPath := cC9QPath + "/itensRemun[" + CVALTOCHAR(nC9R) + "]"
							EndDo
																		
		 	                nCUT:= 1
							cCUTPath := cC9QPath+"/pensaoAlimenticia[" + CVALTOCHAR(nCUT) + "]"
							
							If nOpc == 4 .And. oDados:XPathHasNode( cCUTPath )
								For nJ := 1 to oModel:GetModel( 'MODEL_CUT' ):Length()
									oModel:GetModel( 'MODEL_CUT' ):GoLine(nJ)
									oModel:GetModel( 'MODEL_CUT' ):DeleteLine()
								Next nJ
							EndIf
		
							nCUT := 1
							While oDados:XPathHasNode(cCUTPath)
													
								oModel:GetModel( 'MODEL_CUT' ):LVALID	:= .T.					
			        	
								If nOpc == 4 .Or. nCUT > 1
									oModel:GetModel( 'MODEL_CUT' ):AddLine()
			    				EndIf			

								oModel:LoadValue( "MODEL_CUT", "CUT_CPFBEN", FTafGetVal( cCUTPath + "/cpfBeneficiario", "C", .F., @aIncons, .F. ) )
								oModel:LoadValue( "MODEL_CUT", "CUT_DTNBEN"	, FTafGetVal( cCUTPath + "/dtNasctoBeneficiario", "D", .F., @aIncons, .F. ) )
								oModel:LoadValue( "MODEL_CUT", "CUT_NOMBEN"	, FTafGetVal( cCUTPath + "/nomeBeneficiario", "C", .F., @aIncons, .F. ) )
								oModel:LoadValue( "MODEL_CUT", "CUT_VLPEN"	, FTafGetVal( cCUTPath + "/vlrPensao", "N", .F., @aIncons, .F. ) )

				                nCUT ++
								cCUTPath := cC9QPath+"/pensaoAlimenticia[" + CVALTOCHAR(nCUT) + "]"
							EndDo							
																																													
			                nC9Q++
							cC9QPath := cC9PPath+ "/remunPeriodoAnterior[" + CVALTOCHAR(nC9Q) + "]"
						EndDo					
		    
		                nC9P++
						cC9PPath := cC9OPath+"/itensRemun[" + CVALTOCHAR(nC9P) + "]"
					EndDo
 
	                nC9O++
					cC9OPath := cC9NPath+"/remunPeriodoApuracao[" + CVALTOCHAR(nC9O) + "]"
				EndDo
    
                nC9N++
				cC9NPath := "/eSocial/evtFpRemuneracao/infoPeriodoApuracao/ideEstabLotacao[" + CVALTOCHAR(nC9N) + "]"
			EndDo
		
            nCRN := 1
			cCRNPath := "/eSocial/evtFpRemuneracao/ideTrabalhador/procJudTrabalhador[" + CVALTOCHAR(nCRN) + "]"
						
			If nOpc == 4 .And. oDados:XPathHasNode( cCRNPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_CRN' ):Length()
					oModel:GetModel( 'MODEL_CRN' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_CRN' ):DeleteLine()
				Next nJ
			EndIf
                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o XML parseado para gravar as novas informacoes no GRID³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCRN := 1
			While oDados:XPathHasNode(cCRNPath)  
									
				oModel:GetModel( 'MODEL_CRN' ):LVALID	:= .T.					

				If nOpc == 4 .Or. nCRN > 1
					oModel:GetModel( 'MODEL_CRN' ):AddLine()
   				EndIf  

				oModel:LoadValue( "MODEL_CRN", "CRN_TPTRIB"	, FTafGetVal( cCRNPath + "/tpTributo", "C", .F., @aIncons, .F. ) )				
				oModel:LoadValue( "MODEL_CRN", "CRN_IDPROC", FTafGetVal( FGetIdInt( "", "nrProcJud", "J", cCRNPath + "/nrProcJud"),"C", .T., @aIncons, .F. ) )							
						                         
                nCRN++
				cCRNPath := "/eSocial/evtFpRemuneracao/ideTrabalhador/procJudTrabalhador[" + CVALTOCHAR(nCRN) + "]"
			EndDo                     		
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nC9U := 1
			cC9UPath := "/eSocial/evtFpRemuneracao/totRemuneracao[" + CVALTOCHAR(nC9U) + "]"				
			If nOpc == 4 .And. oDados:XPathHasNode( cC9UPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_C9U' ):Length()
					oModel:GetModel( 'MODEL_C9U' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_C9U' ):DeleteLine()
				Next nJ
			EndIf
                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o XML parseado para gravar as novas informacoes no GRID³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nC9U := 1
			While oDados:XPathHasNode(cC9UPath)
									
				oModel:GetModel( 'MODEL_C9U' ):LVALID	:= .T.					

				If nOpc == 4 .Or. nC9U > 1
					oModel:GetModel( 'MODEL_C9U' ):AddLine()
   				EndIf     
    				
				oModel:LoadValue( "MODEL_C9U", "C9U_CODCAT"	, FTafGetVal( FGetIdInt( "codCateg", "", cC9UPath + "/codCateg"),"C", .T., @aIncons, .F. ) )    				
				oModel:LoadValue( "MODEL_C9U", "C9U_PERREF"	, FTafGetVal( cC9UPath + "/perReferencia", 	"C", .F., @aIncons, .F. ) )					
				oModel:LoadValue( "MODEL_C9U", "C9U_BCPREV"	, FTafGetVal( cC9UPath + "/bcCP", 			"N", .F., @aIncons, .F. ) )					
				oModel:LoadValue( "MODEL_C9U", "C9U_BCFGTS"	, FTafGetVal( cC9UPath + "/bcFGTS", 		"N", .F., @aIncons, .F. ) )					
				oModel:LoadValue( "MODEL_C9U", "C9U_BCIRRF"	, FTafGetVal( cC9UPath + "/bcIRRF", 		"N", .F., @aIncons, .F. ) )					
				oModel:LoadValue( "MODEL_C9U", "C9U_VDESPR"	, FTafGetVal( cC9UPath + "/descCP", 		"N", .F., @aIncons, .F. ) )

				cMatricC9U := FTafGetVal( cC9UPath + "/matricula", "C", .F., @aIncons, .F. )			  
				
				nC9U_TRABAL := FGetIdInt( "matricula", "", cMatricC9U, , .F. )					
				oModel:LoadValue( "MODEL_C9U", "C9U_TRABAL", nC9U_TRABAL )
                 
				nC9U++
				cC9UPath := "/eSocial/evtFpRemuneracao/totRemuneracao[" + CVALTOCHAR(nC9U) + "]"				
			EndDo	
                                                                                                                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nC9J := 1				
			cC9JPath := "/eSocial/evtFpRemuneracao/ideTrabalhador/infoMultiplosVinculos/remunOutrasEmpresas[" + CVALTOCHAR(nC9J) + "]"
			If nOpc == 4 .And. oDados:XPathHasNode( cC9JPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_C9J' ):Length()
					oModel:GetModel( 'MODEL_C9J' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_C9J' ):DeleteLine()
				Next nJ
			EndIf
                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o XML parseado para gravar as novas informacoes no GRID³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nC9J := 1
			While oDados:XPathHasNode(cC9JPath)
									
				oModel:GetModel( 'MODEL_C9J' ):LVALID	:= .T.					

				If nOpc == 4 .Or. nC9J > 1
					oModel:GetModel( 'MODEL_C9J' ):AddLine()
   				EndIf     
    				
				oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC"	, FTafGetVal( cC9JPath + "/tpInscricao","C", .F., @aIncons, .F. ) )					
				oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC"	, FTafGetVal( cC9JPath + "/nrInscricao","C", .F., @aIncons, .F. ) )									
				oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU"	, FTafGetVal( cC9JPath + "/vlrRemuneracao","N", .F., @aIncons, .F. ) )									
                 
				nC9J++
				cC9JPath := "/eSocial/evtFpRemuneracao/ideTrabalhador/infoMultiplosVinculos/remunOutrasEmpresas[" + CVALTOCHAR(nC9J) + "]"
			EndDo		
					
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetiva a operacao desejada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FWFormCommit( oModel )	 
		lRet := .T.							 			   
	
		oModel:DeActivate()		         			    								 				
	EndIf                                                                           	
End Transaction  	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil    

oModel     := Nil
      
Return { lRet, aIncons }               

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF250Rul           

Regras para gravacao das informacoes do registro S-1200 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF250Rul( )
                                 
Local aRull := {}          

	Aadd( aRull, {"C91_TRABAL", FGetIdInt( "cpfTrab", "", "/eSocial/evtFpRemuneracao/ideTrabalhador/cpfTrab"), "C", .T. } )   
	Aadd( aRull, {"C91_INDAPU", "/eSocial/evtFpRemuneracao/ideEvento/indApuracao","C",.F.} ) 	
	Aadd( aRull, {"C91_PERAPU", "/eSocial/evtFpRemuneracao/ideEvento/perApuracao","C",.F.} ) 	
	Aadd( aRull, {"C91_INDSIM", "/eSocial/evtFpRemuneracao/ideTrabalhador/infoSimplesAtivConcomitante/indSimples", "C", .F. } ) 
	Aadd( aRull, {"C91_CNPJSI", "/eSocial/evtFpRemuneracao/ideTrabalhador/infoTrabAvulso/cnpjSindicato", "C", .F. } )         
	Aadd( aRull, {"C91_INDMVI", "/eSocial/evtFpRemuneracao/ideTrabalhador/infoMultiplosVinculos/indMV", "C", .F. } )         
	Aadd( aRull, {"C91_FPASSI", FGetIdInt( "fpas","codTerceiros", "/eSocial/evtFpRemuneracao/ideTrabalhador/infoTrabAvulso/fpasSindicato","/eSocial/evtFpRemuneracao/ideTrabalhador/infoTrabAvulso/codTerceiros"), "C", .T. } )   	
	
Return ( aRull )
 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} Taf250Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Fabio V. Santana
@since 05/09/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf250Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos 	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro	:= {} 
Local cChave 	:= ""
Local nRecnoC9K	:= 0
Local cCodCat1	:= "101|102|103|104|105|106|107"
Local cCodCat2	:= "101|102|103|104|105|106|107|201|202|203" 
Local cCodCat3	:= "701|702|703|704|711|712|713|721|722|731|732|733|734|735|736|741|751"
Local cCodCat4	:= "711|712|713|734|735|736" 
Local cTpRegime := ""

Local cMotAfa	:= ""
Local cCPF      := ""
               
Default lJob   	:= .F. 
     
//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C91->( Recno() )
If (C91->C91_STATUS) $ " 1"

	//Valida o perApuracao
	If Empty(C91->C91_PERAPU)
		AADD(aLogErro,{"C91_PERAPU","000010","C91", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If C91->C91_INDAPU == "1"
			If Left(C91->C91_PERAPU,2) < "01" .Or. Left(C91->C91_PERAPU,2) > "12" .Or. Len(AllTrim(C91->C91_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"C91_PERAPU","000318","C91", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf C91->C91_INDAPU == "2"
			If Len(AllTrim(C91->C91_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"C91_PERAPU","000318","C91", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf
	

	C9U->(DBSetOrder(1))
	If C9U->(msSeek(xFilial("C9U")+C91->C91_ID+C91->C91_VERSAO))

		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C91->C91_TRABAL+"1"
		xValRegTab("C9V",cChave,2,aCampos,@aLogErro,, { "C91", "C91_TRABAL", nRecno } )
                                                                  
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGRA_EVE_FOPAG_EXIGE_ABERTURA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aCampos,{"C91_INDAPU","C91_PERAPU"}) 
	xVldRegra("C91","REGRA_EVE_FOPAG_EXIGE_ABERTURA",@aLogErro,aCampos, "C91") 

	C8Y->(DBSetOrder(3))
	If (C8Y->(msSeek(xFilial("C8Y")+C91->(C91_PERAPU+C91_INDAPU))))	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REGRA_RUBRICA_COMPATIVEL_DECTERCEIRO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		C8R->(DBSetOrder(1))
		C8U->(DBSetOrder(1))

		If C8Y->C8Y_INDAPU == "2" 

			C9M->(DBSetOrder(1))
			If C9M->(msSeek(xFilial("C9M")+C91->C91_ID+C91->C91_VERSAO))
		
				Do While !("C9M")->(Eof ()) .And. C91->C91_ID+C91->C91_VERSAO == C9M->C9M_ID+C9M->C9M_VERSAO			
					If C8R->(msSeek(xFilial("C8R")+C9M->C9M_CODRUB))                    
						If C8T->(msSeek(xFilial("C8T")+C8R->C8R_CINTPS)) 							

							If !(C8T->C8T_CODIGO $ "00|12|22|32|92")
								AADD(aLogErro,{"C8T_CODIGO", "000202", "C91", nRecno })	 							
							EndIf							
	
						EndIf						
						If C8U->(msSeek(xFilial("C8U")+C8R->C8R_CINTIR)) 							

							If !(C8U->C8U_CODIGO $ "00|12|32|92")
								AADD(aLogErro,{"C8U_CODIGO", "000202", "C91", nRecno })	 														
							EndIf

						EndIf													    	
			    	EndIf			      												    	     			
				C9M->(dbSkip())
				EndDo			
		   	EndIf
		   	
			C9R->(DBSetOrder(1))
			If C9R->(msSeek(xFilial("C9R")+C91->C91_ID+C91->C91_VERSAO))		

				Do While !("C9R")->(Eof ()) .And. C91->C91_ID+C91->C91_VERSAO == C9R->C9R_ID+C9R->C9R_VERSAO			       	    
					If C8R->(msSeek(xFilial("C8R")+C9R->C9R_CODRUB))                    
						If C8T->(msSeek(xFilial("C8T")+C8R->C8R_CINTPS)) 							

							If !(C8T->C8T_CODIGO $ "00|12|22|32|92")
								AADD(aLogErro,{"C8T_CODIGO", "000202", "C91", nRecno  })	 							
							EndIf							
	
						EndIf						
						If C8U->(msSeek(xFilial("C8U")+C8R->C8R_CINTIR)) 							

							If !(C8U->C8U_CODIGO $ "00|12|32|92")
								AADD(aLogErro,{"C8U_CODIGO", "000202", "C91", nRecno })	 														
							EndIf

						EndIf
                    EndIf
				C9R->(dbSkip())
				EndDo							
		   	EndIf	
		EndIf						
	EndIf 

	C9V->(DBSetOrder(2)) 
	CM6->(DBSetOrder(2))
		
	If (C9V->(msSeek(xFilial("C9V")+C91->C91_TRABAL+"1")))
    	cCPF := C9V->C9V_CPF
	EndIf

	If C9K->(msSeek(xFilial("C9K")+C91->(C91_ID+C91_VERSAO)))

		Do While !("C9K")->(Eof ()) .And. C91->(C91_ID+C91_VERSAO) == C9K->(C9K_ID+C9K_VERSAO)

			If C9L->(msSeek(xFilial("C9L")+C9K->(C9K_ID+C9K_VERSAO+C9K_ESTABE+C9K_LOTACA)))
			
				Do While !("C9L")->(Eof ()) .And. C9L->(C9L_ID+C9L_VERSAO+C9L_ESTABE+C9L_LOTACA) == C9K->(C9K_ID+C9K_VERSAO+C9K_ESTABE+C9K_LOTACA)

					If C87->(msSeek(xFilial("C87")+C9L->C9L_CODCAT))
		
						If C87->C87_CODIGO $ cCodCat1						                          
							
							If CM6->(msSeek(xFilial("CM6")+C9V->C9V_ID))
								If C8N->(msSeek(xFilial("C8N")+CM6->CM6_MOTVAF))
	                               	cMotAfa := C8N->C8N_CODIGO
								EndIf
	       					EndIf
	
							CUP->(DBSetOrder(1))
							If CUP->(MsSeek(C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO)) 																							
								cTpRegime := CUP->CUP_TPREGP
							EndIf																	
										    				
						EndIf 
						
						If C9M->(msSeek(xFilial("C9M")+C9L->(C9L_ID+C9L_VERSAO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL+C9L_CODCAT)))		
							Do While !("C9M")->(Eof ()) .And. C9L->(C9L_ID+C9L_VERSAO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL+C9L_CODCAT) == C9M->(C9M_ID+C9M_VERSAO+C9M_ESTABE+C9M_LOTACA+C9M_TRABAL+C9M_CODCAT)
								            
								If C8R->(msSeek(xFilial("C8R")+C9M->C9M_CODRUB))							
									If C8T->(msSeek(xFilial("C8T")+C8R->C8R_CINTPS))						
		
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGRA_RUBRICA_COMPATIVEL_AFASTAMENTO³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If cMotAfa $ "00|12|22|32|92" 
											If C8T->C8T_CODIGO <> "00"
												AADD(aLogErro,{"C8T_CODIGO", "000203", "C91", nRecno  })	 														
		            		                EndIf							
										EndIf
		
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGRA_RUBRICA_COMPATIVEL_REGIME_PREV³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If cTpRegime $ "2|3" 
											If C8T->C8T_CODIGO <> "00"
												AADD(aLogErro,{"C8T_CODIGO", "000204", "C91",nRecno  })	 														
		            		                EndIf							
										EndIf
								        
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
										If C87->C87_CODIGO $ cCodCat2	
											If C8T->C8T_CODIGO $ "33|34"
												AADD(aLogErro,{"C8T_CODIGO", "000193", "C91", nRecno })	 														
											EndIf	                                                                
		           	                    EndIf
		
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           	                    
										If C87->C87_CODIGO $ cCodCat3	
											If C8T->C8T_CODIGO $ "12|21|22|32|51|92"
												AADD(aLogErro,{"C8T_CODIGO", "000193", "C91", nRecno })	 														
											EndIf	                     												
										EndIf
		
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
			                            If !(C87->C87_CODIGO $ cCodCat4)	                            
											If C8T->C8T_CODIGO $ "33|34"
												AADD(aLogErro,{"C8T_CODIGO", "000193", "C91", nRecno })	 														
											EndIf									
										EndIf								           	                    
		
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                       
										If C87->C87_CODIGO == "901" //Estagiario	
											If C8T->C8T_CODIGO == "00" .Or. C8R->C8R_CINTFG == "00"
												AADD(aLogErro,{"C8T_CODIGO", "000193", "C91", nRecno })	 														
											EndIf										
										EndIf
		
									EndIf 							
		
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ												
									If C8U->(msSeek(xFilial("C8U")+C8R->C8R_CINTIR))
										If C87->C87_CODIGO $ cCodCat3
											If C8R->C8R_CODIGO $ "12|13|32|33"
												AADD(aLogErro,{"C8R_CODIGO", "000193", "C91", nRecno })
											EndIF
										EndIf
		                            EndIf
		        
								EndIf		
							C9M->(dbSkip())
							EndDo
		           		EndIf		
					EndIf
				C9L->(dbSkip())
				EndDo
		   	EndIf
		C9K->(dbSkip())
	   	EndDo
	EndIF 
	
	If C9N->(msSeek(xFilial("C9N")+C91->(C91_ID+C91_VERSAO)))
		Do While !("C9N")->(Eof ()) .And. 	C91->(C91_ID+C91_VERSAO) ==;
										    C9N->(C9N_ID+C9N_VERSAO) 
			
			If C9O->(msSeek(xFilial("C9O")+C9N->(C9N_ID+C9N_VERSAO+DTOS(C9N_DTACOR)+C9N_TPACOR)))
				Do While !("C9O")->(Eof ()) .And. 	 C9N->(C9N_ID+C9N_VERSAO+DTOS(C9N_DTACOR)+C9N_TPACOR) ==; 
													 C9O->(C9O_ID+C9O_VERSAO+DTOS(C9O_DTACOR)+C9O_TPACOR) 
		
					If C9P->(msSeek(xFilial("C9P")+C9O->(C9O_ID+C9O_VERSAO+DTOS(C9O_DTACOR)+C9O_TPACOR+C9O_PERREF)))			                            
						Do While !("C9P")->(Eof ()) .And. 	C9O->(C9O_ID+C9O_VERSAO+DTOS(C9O_DTACOR)+C9O_TPACOR+C9O_PERREF) ==;
															C9P->(C9P_ID+C9P_VERSAO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF)
			
							If C9Q->(msSeek(xFilial("C9Q")+C9P->(C9P_ID+C9P_VERSAO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF+C9P_ESTABE+C9P_LOTACA)))				               
								Do While !("C9Q")->(Eof ()) .And. 	C9P->(C9P_ID+C9P_VERSAO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF+C9P_ESTABE+C9P_LOTACA) ==;
																 	C9Q->(C9Q_ID+C9Q_VERSAO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA)

									If C87->(msSeek(xFilial("C87")+C9Q->C9Q_CODCAT))
		
										If C87->C87_CODIGO $ cCodCat1						                          
							
											If CM6->(msSeek(xFilial("CM6")+C9V->C9V_ID))
												If C8N->(msSeek(xFilial("C8N")+CM6->CM6_MOTVAF))
					                               	cMotAfa := C8N->C8N_CODIGO
												EndIf
					       					EndIf
									
											CUP->(DBSetOrder(1))
											If CUP->(MsSeek(C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO)) 																							
												cTpRegime := CUP->CUP_TPREGP
											EndIf	
	           			                     			
										EndIf 
						
										If C9R->(msSeek(xFilial("C9R")+C9Q->(C9Q_ID+C9Q_VERSAO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL+C9Q_CODCAT)))
											Do While !("C9R")->(Eof ()) .And.	C9Q->(C9Q_ID+C9Q_VERSAO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL+C9Q_CODCAT) ==;
											                                   	C9R->(C9R_ID+C9R_VERSAO+DTOS(C9R_DTACOR)+C9R_TPACOR+C9R_PERREF+C9R_ESTABE+C9R_LOTACA+C9R_TRABAL+C9R_CODCAT) 					
									            
												If C8R->(msSeek(xFilial("C8R")+C9R->C9R_CODRUB))							
													If C8T->(msSeek(xFilial("C8T")+C8R->C8R_CINTPS))						
		
														//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
														//³REGRA_RUBRICA_COMPATIVEL_AFASTAMENTO³
														//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
														If cMotAfa $ "00|12|22|32|92" 
															If C8T->C8T_CODIGO <> "00"
																AADD(aLogErro,{"C8T_CODIGO", "000203", "C91", nRecno })	 														
						            		                EndIf							
														EndIf
		
														//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
														//³REGRA_RUBRICA_COMPATIVEL_REGIME_PREV³
														//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
														If cTpRegime $ "2|3" 
															If C8T->C8T_CODIGO <> "00"
																AADD(aLogErro,{"C8T_CODIGO", "000204", "C91", nRecno  })	 														
						            		                EndIf							
														EndIf
								        
														//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
														//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
														//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
														If C87->C87_CODIGO $ cCodCat2	
															If C8T->C8T_CODIGO $ "33|34"
																AADD(aLogErro,{"C8T_CODIGO", "000193", "C91", nRecno })	 														
															EndIf	                                                                
						           	                    EndIf
						
														//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
														//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
														//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           	                    
														If C87->C87_CODIGO $ cCodCat3	
															If C8T->C8T_CODIGO $ "12|21|22|32|51|92"
																AADD(aLogErro,{"C8T_CODIGO", "000193", "C91", nRecno })	 														
															EndIf	                     												
														EndIf
						
														//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
														//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
														//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
							                            If !(C87->C87_CODIGO $ cCodCat4)	                            
															If C8T->C8T_CODIGO $ "33|34"
																AADD(aLogErro,{"C8T_CODIGO", "000193", "C91", nRecno })	 														
															EndIf									
														EndIf								           	                    
						
														//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
														//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
														//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                       
														If C87->C87_CODIGO == "901" //Estagiario	
															If C8T->C8T_CODIGO == "00" .Or. C8R->C8R_CINTFG == "00"
																AADD(aLogErro,{"C8T_CODIGO", "000193", "C91", nRecno })	 														
															EndIf										
														EndIf
		
													EndIf 							
			
													//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
													//³REGRA_RUBRICA_COMPATIVEL_CATEGORIA³
													//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ												
													If C8U->(msSeek(xFilial("C8U")+C8R->C8R_CINTIR))
														If C87->C87_CODIGO $ cCodCat3
															If C8R->C8R_CODIGO $ "12|13|32|33"
																AADD(aLogErro,{"C8R_CODIGO", "000193", "C91", nRecno  })
															EndIF
														EndIf
						                            EndIf
												EndIf		
											C9R->(dbSkip())
											EndDo
						           		EndIf		
									EndIf
								C9Q->(dbSkip())
								EndDo
						   	EndIf
						C9P->(dbSkip())
					   	EndDo
					EndIF
				C9O->(dbSkip())
			   	EndDo
			EndIF
		C9N->(dbSkip())
	   	EndDo
	EndIF	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGRA_REMUN_EXISTE_FPAS_ESTAB³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	C92->(DBSetOrder(1))
	C9K->(DBSetOrder(1))
	If C9K->(msSeek(xFilial("C9K")+C91->C91_ID+C91->C91_VERSAO))
	
		Do While !("C9K")->(Eof ()) .And. C91->(C91_ID+C91_VERSAO) == C9K->(C9K_ID+C9K_VERSAO)

			nRecnoC9K := C9K->(RecNo())
			
			If !(C92->(msSeek(xFilial("C92")+C9K->C9K_ESTABE)))	
				If C92->C92_TPINSC == "1" .And. Empty(C92->C92_CDFPAS)
					AADD(aLogErro,{"C9K_ESTABE", "000176", "C91", nRecno })				
				EndIf
			EndIf
			
		C9K->(dbSkip())
		EndDo
	
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ATUALIZO O STATUS DO REGISTRO³
	  ³1 = Registro Invalido        ³
	  ³0 = Registro Valido          ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	Begin Transaction 
	If RecLock("C91",.F.)
		C91->C91_STATUS := cStatus
		C91->(MsUnlock())
	EndIf
	End Transaction 
	
Else
	AADD(aLogErro,{"C91","000305","C91",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados		
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Fabio V. Santana
@Since 08/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cChvRegAnt := ""
Local cEvento	 := ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0   
Local aGrava     := {}
Local aGravaC9J  := {}
Local aGravaC9K  := {}
Local aGravaC9L  := {}
Local aGravaC9M  := {}
Local aGravaC9N  := {}
Local aGravaC9O  := {}
Local aGravaC9P  := {}
Local aGravaC9Q  := {}
Local aGravaC9R  := {}
Local aGravaCRN  := {}
Local aGravaC9U  := {}
Local aGravaCUS  := {}
Local aGravaCUT  := {}

Local oModelC91  := Nil
Local oModelC9J  := Nil
Local oModelC9K  := Nil
Local oModelC9L  := Nil
Local oModelC9M  := Nil
Local oModelC9N  := Nil
Local oModelC9O  := Nil
Local oModelC9P  := Nil
Local oModelC9Q  := Nil
Local oModelC9R  := Nil
Local oModelCRN  := Nil
Local oModelC9U  := Nil
Local oModelCUS  := Nil
Local oModelCUT  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT

		oModel:LoadValue( 'MODEL_C91', 'C91_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C91->( DbSetOrder( 3 ) )
	    If C91->( MsSeek( xFilial( 'C91' ) + M->C91_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If C91->C91_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
	
	               	Aviso( STR0028, STR0029+CRLF+CRLF+STR0030, { STR0031 } )
	
				Else
		        
					oModelC91 := oModel:GetModel( 'MODEL_C91' )     
					oModelC9J := oModel:GetModel( 'MODEL_C9J' )     
					oModelC9K := oModel:GetModel( 'MODEL_C9K' )     
					oModelC9L := oModel:GetModel( 'MODEL_C9L' )     
					oModelC9M := oModel:GetModel( 'MODEL_C9M' )     						
					oModelC9N := oModel:GetModel( 'MODEL_C9N' )     						
					oModelC9O := oModel:GetModel( 'MODEL_C9O' )     									
					oModelC9P := oModel:GetModel( 'MODEL_C9P' )     						
					oModelC9Q := oModel:GetModel( 'MODEL_C9Q' )     						
					oModelC9R := oModel:GetModel( 'MODEL_C9R' )     						
					oModelCRN := oModel:GetModel( 'MODEL_CRN' )     						
					oModelC9U := oModel:GetModel( 'MODEL_C9U' )     						
					oModelCUS := oModel:GetModel( 'MODEL_CUS' )     						
					oModelCUT := oModel:GetModel( 'MODEL_CUT' )     																
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelC91:GetValue( "C91_VERSAO" )				
					cProtocolo := oModelC91:GetValue( "C91_PROTUL" )
					cEvento	   := oModelC91:GetValue( "C91_EVENTO" )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelC91:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelC91:aDataModel[ nlI, nlY, 1 ], oModelC91:aDataModel[ nlI, nlY, 2 ] } )									
						Next
					Next 
					 
					For nlI := 1 To oModel:GetModel( 'MODEL_C9J' ):Length() 
						oModel:GetModel( 'MODEL_C9J' ):GoLine(nlI)
						
						If !oModel:GetModel( 'MODEL_C9J' ):IsDeleted()								
							aAdd (aGravaC9J ,{oModelC9J:GetValue('C9J_TPINSC')	,;
											  oModelC9J:GetValue('C9J_NRINSC')	,;  
											  oModelC9J:GetValue('C9J_VLREMU')	})    
						EndIf					
					Next			 
					  																			
					For nlI := 1 To oModel:GetModel( 'MODEL_C9K' ):Length() 
						oModel:GetModel( 'MODEL_C9K' ):GoLine(nlI)
		
						If !oModel:GetModel( 'MODEL_C9K' ):IsDeleted()								
							aAdd (aGravaC9K ,{oModelC9K:GetValue('C9K_ESTABE')	,;
											  oModelC9K:GetValue('C9K_LOTACA')})    
						EndIf					
					Next
					
					For nlI := 1 To oModel:GetModel( 'MODEL_C9L' ):Length() 
						oModel:GetModel( 'MODEL_C9L' ):GoLine(nlI)
						
						If !oModel:GetModel( 'MODEL_C9L' ):IsDeleted()								
							aAdd (aGravaC9L ,{oModelC9L:GetValue('C9L_TRABAL')	,;
											  oModelC9L:GetValue('C9L_CODCAT')	,;  
											  oModelC9L:GetValue('C9L_GRAEXP')	,;  
											  oModelC9L:GetValue('C9L_NRECDE')	,;  
											  oModelC9L:GetValue('C9L_BCPREV')	,;  
											  oModelC9L:GetValue('C9L_BCIRRF')	,;  
											  oModelC9L:GetValue('C9L_BCFGTS')	,;  
											  oModelC9L:GetValue('C9L_VDESPR')	,;  
											  oModelC9L:GetValue('C9L_PROVEN')	,;  
											  oModelC9L:GetValue('C9L_DESCON')	,;  
											  oModelC9L:GetValue('C9L_VLRLIQ')	})    
						EndIf					
					Next			
					                                                         
					For nlI := 1 To oModel:GetModel( 'MODEL_C9M' ):Length() 
						oModel:GetModel( 'MODEL_C9M' ):GoLine(nlI)
						If !oModel:GetModel( 'MODEL_C9M' ):IsDeleted()								
							aAdd (aGravaC9M ,{oModelC9M:GetValue('C9M_CODRUB') ,;
											  oModelC9M:GetValue('C9M_QTDRUB')	,;
											  oModelC9M:GetValue('C9M_VLRUNT')	,;
											  oModelC9M:GetValue('C9M_VLRRUB')})   
						EndIf									  
					Next
										
					For nlI := 1 To oModel:GetModel( 'MODEL_CUS' ):Length() 
						oModel:GetModel( 'MODEL_CUS' ):GoLine(nlI)
						If !oModel:GetModel( 'MODEL_CUS' ):IsDeleted()								
							aAdd (aGravaCUS ,{oModelCUS:GetValue('CUS_CODBEN') ,;
											  oModelCUS:GetValue('CUS_CPFBEN'),;
											  oModelCUS:GetValue('CUS_DTNBEN'),;
											  oModelCUS:GetValue('CUS_NOMBEN'),;
											  oModelCUS:GetValue('CUS_VLPEN')})   
						EndIf									  
					Next					
																															                                                  		            
					For nlI := 1 To oModel:GetModel( 'MODEL_C9N' ):Length() 
						oModel:GetModel( 'MODEL_C9N' ):GoLine(nlI)
		
						If !oModel:GetModel( 'MODEL_C9N' ):IsDeleted()								
							aAdd (aGravaC9N ,{oModelC9N:GetValue('C9N_DTACOR')	,;
											  oModelC9N:GetValue('C9N_TPACOR')})    
						EndIf					
					Next
		
					For nlI := 1 To oModel:GetModel( 'MODEL_C9O' ):Length() 
						oModel:GetModel( 'MODEL_C9O' ):GoLine(nlI)
		
						If !oModel:GetModel( 'MODEL_C9O' ):IsDeleted()								
							aAdd (aGravaC9O ,{oModelC9O:GetValue('C9O_PERREF')})    
						EndIf					
					Next
					
					For nlI := 1 To oModel:GetModel( 'MODEL_C9P' ):Length() 
						oModel:GetModel( 'MODEL_C9P' ):GoLine(nlI)
		
						If !oModel:GetModel( 'MODEL_C9P' ):IsDeleted()								
							aAdd (aGravaC9P ,{oModelC9P:GetValue('C9P_ESTABE')	,;
											  oModelC9P:GetValue('C9P_LOTACA')})    
						EndIf					
					Next			
		                  
					For nlI := 1 To oModel:GetModel( 'MODEL_C9Q' ):Length() 
						oModel:GetModel( 'MODEL_C9Q' ):GoLine(nlI)
						
						If !oModel:GetModel( 'MODEL_C9Q' ):IsDeleted()								
							aAdd (aGravaC9Q ,{oModelC9Q:GetValue('C9Q_TRABAL')	,;
											  oModelC9Q:GetValue('C9Q_CODCAT')	,;  
											  oModelC9Q:GetValue('C9Q_GRAEXP')	,;  
											  oModelC9Q:GetValue('C9Q_BCPREV')	,;  
											  oModelC9Q:GetValue('C9Q_BCIRRF')	,;  
											  oModelC9Q:GetValue('C9Q_BCFGTS')	,;  
											  oModelC9Q:GetValue('C9Q_VDESPR')	,;  
											  oModelC9Q:GetValue('C9Q_PROVEN')	,;  
											  oModelC9Q:GetValue('C9Q_DESCON')	,;  
											  oModelC9Q:GetValue('C9Q_VLRLIQ')	})    
						EndIf					
					Next
					
					For nlI := 1 To oModel:GetModel( 'MODEL_C9R' ):Length() 
						oModel:GetModel( 'MODEL_C9R' ):GoLine(nlI)
						
						If !oModel:GetModel( 'MODEL_C9R' ):IsDeleted()								
							aAdd (aGravaC9R ,{oModelC9R:GetValue('C9R_CODRUB')	,;
											  oModelC9R:GetValue('C9R_QTDRUB')	,;
											  oModelC9R:GetValue('C9R_VLRUNT')	,;  
											  oModelC9R:GetValue('C9R_VLRRUB')	})    
						EndIf					
					Next

					For nlI := 1 To oModel:GetModel( 'MODEL_CUT' ):Length() 
						oModel:GetModel( 'MODEL_CUT' ):GoLine(nlI)
						If !oModel:GetModel( 'MODEL_CUT' ):IsDeleted()								
							aAdd (aGravaCUT ,{oModelCUT:GetValue('CUT_CODBEN') ,;
											  oModelCUT:GetValue('CUT_CPFBEN'),;
											  oModelCUT:GetValue('CUT_DTNBEN'),;
											  oModelCUT:GetValue('CUT_NOMBEN'),;
											  oModelCUT:GetValue('CUT_VLPEN')})   
						EndIf									  
					Next					
										
					For nlI := 1 To oModel:GetModel( 'MODEL_CRN' ):Length() 
						oModel:GetModel( 'MODEL_CRN' ):GoLine(nlI)
						
						If !oModel:GetModel( 'MODEL_CRN' ):IsDeleted()								
							aAdd (aGravaCRN ,{oModelCRN:GetValue('CRN_TPTRIB')	,;
											  oModelCRN:GetValue('CRN_IDPROC')	})  
						EndIf					
					Next				
					  
					For nlI := 1 To oModel:GetModel( 'MODEL_C9U' ):Length() 
						oModel:GetModel( 'MODEL_C9U' ):GoLine(nlI)
						
						If !oModel:GetModel( 'MODEL_C9U' ):IsDeleted()								
							aAdd (aGravaC9U ,{oModelC9U:GetValue('C9U_PERREF')	,;
											  oModelC9U:GetValue('C9U_TRABAL')	,; 
		  									  oModelC9U:GetValue('C9U_BCPREV')	,; 
											  oModelC9U:GetValue('C9U_BCFGTS')	,; 
		  									  oModelC9U:GetValue('C9U_BCIRRF')	,; 
											  oModelC9U:GetValue('C9U_VDESPR')	}) 
						EndIf					
					Next				
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³ 
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'C91', '2' )
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model³
					//³como Inclusao                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 ) 	
					oModel:Activate()		
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To Len( aGrava )	
						oModel:LoadValue( 'MODEL_C91', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
					Next        
		             
					For nlI := 1 To Len( aGravaC9J )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9J' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC",	aGravaC9J[nlI][1] )
						oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC",	aGravaC9J[nlI][2] )
						oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU",	aGravaC9J[nlI][3] )				
					Next
		
					For nlI := 1 To Len( aGravaC9K )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9K' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9K", "C9K_ESTABE", aGravaC9K[nlI][1] )
						oModel:LoadValue( "MODEL_C9K", "C9K_LOTACA", aGravaC9K[nlI][2] )
		            Next		
					     
					For nlI := 1 To Len( aGravaC9L )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9L' ):AddLine()
						EndIf					
						oModel:LoadValue( "MODEL_C9L", "C9L_TRABAL", aGravaC9L[nlI][1] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_CODCAT", aGravaC9L[nlI][2] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_GRAEXP", aGravaC9L[nlI][3] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_NRECDE", aGravaC9L[nlI][4] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_BCPREV", aGravaC9L[nlI][5] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_BCIRRF", aGravaC9L[nlI][6] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_BCFGTS", aGravaC9L[nlI][7] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_VDESPR", aGravaC9L[nlI][8] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_PROVEN", aGravaC9L[nlI][9] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_DESCON", aGravaC9L[nlI][10] ) 
						oModel:LoadValue( "MODEL_C9L", "C9L_VLRLIQ", aGravaC9L[nlI][11] ) 
					Next
					
					For nlI := 1 To Len( aGravaC9M )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9M' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9M", "C9M_CODRUB",	aGravaC9M[nlI][1] )
						oModel:LoadValue( "MODEL_C9M", "C9M_QTDRUB",	aGravaC9M[nlI][2] )
						oModel:LoadValue( "MODEL_C9M", "C9M_VLRUNT",	aGravaC9M[nlI][3] )
						oModel:LoadValue( "MODEL_C9M", "C9M_VLRRUB",	aGravaC9M[nlI][4] )
					Next	
					
					For nlI := 1 To Len( aGravaCUS )
						If nlI > 1
							oModel:GetModel( 'MODEL_CUS' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CUS", "CUS_CODBEN",	aGravaCUS[nlI][1] )
						oModel:LoadValue( "MODEL_CUS", "CUS_CPFBEN",	aGravaCUS[nlI][2] )
						oModel:LoadValue( "MODEL_CUS", "CUS_DTNBEN",	aGravaCUS[nlI][3] )
						oModel:LoadValue( "MODEL_CUS", "CUS_NOMBEN",	aGravaCUS[nlI][4] )
						oModel:LoadValue( "MODEL_CUS", "CUS_VLPEN",	aGravaCUS[nlI][5] )
					Next							
					
					For nlI := 1 To Len( aGravaC9N )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9N' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9N", "C9N_DTACOR",	aGravaC9N[nlI][1] )
						oModel:LoadValue( "MODEL_C9N", "C9N_TPACOR",	aGravaC9N[nlI][2] )
					Next						
												
					
					For nlI := 1 To Len( aGravaC9O )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9O' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9O", "C9O_PERREF",	aGravaC9O[nlI][1] )
					Next			
					     
					For nlI := 1 To Len( aGravaC9P )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9P' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9P", "C9P_ESTABE",	aGravaC9P[nlI][1] )
						oModel:LoadValue( "MODEL_C9P", "C9P_LOTACA",	aGravaC9P[nlI][2] )
					Next			
					
					For nlI := 1 To Len( aGravaC9Q )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9Q' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9Q", "C9Q_TRABAL",	aGravaC9Q[nlI][1] )
						oModel:LoadValue( "MODEL_C9Q", "C9Q_CODCAT",	aGravaC9Q[nlI][2] )
						oModel:LoadValue( "MODEL_C9Q", "C9Q_GRAEXP",	aGravaC9Q[nlI][3] )
						oModel:LoadValue( "MODEL_C9Q", "C9Q_BCPREV",	aGravaC9Q[nlI][4] )
						oModel:LoadValue( "MODEL_C9Q", "C9Q_BCIRRF",	aGravaC9Q[nlI][5] )
						oModel:LoadValue( "MODEL_C9Q", "C9Q_BCFGTS",	aGravaC9Q[nlI][6] )
						oModel:LoadValue( "MODEL_C9Q", "C9Q_VDESPR",	aGravaC9Q[nlI][7] )
						oModel:LoadValue( "MODEL_C9Q", "C9Q_PROVEN",	aGravaC9Q[nlI][8] )
						oModel:LoadValue( "MODEL_C9Q", "C9Q_DESCON",	aGravaC9Q[nlI][9] )																												
						oModel:LoadValue( "MODEL_C9Q", "C9Q_VLRLIQ",	aGravaC9Q[nlI][10] )																																
		
					Next	
		
					For nlI := 1 To Len( aGravaC9R )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9R' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9R", "C9R_CODRUB",	aGravaC9R[nlI][1] )
						oModel:LoadValue( "MODEL_C9R", "C9R_QTDRUB",	aGravaC9R[nlI][2] )
						oModel:LoadValue( "MODEL_C9R", "C9R_VLRUNT",	aGravaC9R[nlI][3] )
						oModel:LoadValue( "MODEL_C9R", "C9R_VLRRUB",	aGravaC9R[nlI][4] )				
					Next
					
												
					For nlI := 1 To Len( aGravaCUT )
						If nlI > 1
							oModel:GetModel( 'MODEL_CUT' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CUT", "CUT_CODBEN" ,	aGravaCUT[nlI][1] )
						oModel:LoadValue( "MODEL_CUT", "CUT_CPFBEN" ,	aGravaCUT[nlI][2] )
						oModel:LoadValue( "MODEL_CUT", "CUT_DTNBEN" ,	aGravaCUT[nlI][3] )
						oModel:LoadValue( "MODEL_CUT", "CUT_NOMBEN" ,	aGravaCUT[nlI][4] )
						oModel:LoadValue( "MODEL_CUT", "CUT_VLPEN" ,	aGravaCUT[nlI][5] )
					Next			
					
					For nlI := 1 To Len( aGravaCRN )
						If nlI > 1
							oModel:GetModel( 'MODEL_CRN' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CRN", "CRN_TPTRIB" ,	aGravaCRN[nlI][1] )
						oModel:LoadValue( "MODEL_CRN", "CRN_IDPROC" ,	aGravaCRN[nlI][2] )
					Next			
										
					For nlI := 1 To Len( aGravaC9U )
						If nlI > 1
							oModel:GetModel( 'MODEL_C9U' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9U", "C9U_PERREF" ,	aGravaC9U[nlI][1] )
						oModel:LoadValue( "MODEL_C9U", "C9U_TRABAL" ,	aGravaC9U[nlI][2] )
						oModel:LoadValue( "MODEL_C9U", "C9U_BCPREV" ,	aGravaC9U[nlI][3] )
						oModel:LoadValue( "MODEL_C9U", "C9U_BCFGTS" ,	aGravaC9U[nlI][4] )
						oModel:LoadValue( "MODEL_C9U", "C9U_BCIRRF" ,	aGravaC9U[nlI][5] )
						oModel:LoadValue( "MODEL_C9U", "C9U_VDESPR" ,	aGravaC9U[nlI][6] )																				
					Next						
							
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()		 
					                                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_C91', 'C91_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_C91', 'C91_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_C91', 'C91_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_C91', 'C91_PROTUL', "" )
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_C91', 'C91_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_C91', 'C91_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_C91', 'C91_EVENTO', "A" )
						EndIf			
					EndIf
					    
					FwFormCommit( oModel )
				EndIf	
			Else         
				cChvRegAnt := C91->(C91_ID + C91_VERANT)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C91->C91_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", { "Excuir", "Manter" }, 1 ) == 2 
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_C91", "C91_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'C91', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If C91->C91_EVENTO == "A"
							TAFRastro( 'C91', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf				
	EndIf      
			
End Transaction 

Return ( .T. ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunRecibo
Esta função tem por finalidade, retornar o numero do recibo de desligamento
do trabalhador empregado ou do evento de término de contrato no caso do 
Diretor Não Empregado com FGTS, para o autopreenchimento da tag nrReciboDeslig, 
no caso da geração do XML, ou o campo C9L_NRECDE no caso de Integração.

@Param  aRecibo -> Array contendo as seguintes informacoes:

aRecibo[1][1] - Filial da tabela C9V
aRecibo[1][2] - Id da tabela C9V
aRecibo[1][3] - Versao da tabela C9V
aRecibo[1][4] - Matricula do funcionario

@Return .T.

@Author Fabio V. Santana
@Since 08/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Function xFunRecibo(aRecibo)

Local cMatricula := ""
               
CUP->(DBSetOrder(1))
If CUP->(MsSeek(aRecibo[1][1]+aRecibo[1][2]+aRecibo[1][3]))

	If AllTrim(aRecibo[1][4]) == AllTrim(CUP->CUP_MATRIC)

		C87->(DBSetOrder(1))
		If C87->(MsSeek(xFilial("C87")+CUP->CUP_CODCAT))	
	
			If C87->C87_CODIGO == "721" 	
				CRD->( DbSetOrder( 2 ) )	                            
				If CRD->( MsSeek ( xFilial("CRD")+aRecibo[1][2])) 			                                                                          
	        		If CRD->CRD_STATUS $ ("2|3|4") .And. CRD->CRD_ATIVO == "1"
						cMatricula := CRD->CRD_PROTUL							
				    EndIf					    
				EndIf		                     			        
			Else
				CMD->( DbSetOrder( 2 ) )	                            
				If CMD->( MsSeek ( xFilial("CMD")+aRecibo[1][2])) 									
					If CMD->CMD_STATUS $ ("2|3|4") .And. CMD->CMD_ATIVO == "1"
						cMatricula := CMD->CMD_PROTUL							
				    EndIf
				EndIf
			EndIf					

		EndIf

    EndIf
EndIf

Return(cMatricula)
