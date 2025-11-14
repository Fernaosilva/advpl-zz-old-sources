#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA250.CH" 


//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA250
Cadastro de Folha de Pagamento

@author Vitor Siqueira
@since 08/01/2016
@version 1.0

/*/ 
//------------------------------------------------------------------
Function TAFA250()

Local 	  cTitulo, cMensagem := ""
Private   oBrw        		 :=  FWmBrowse():New()

If !TafVldAmb("2")

	cTitulo :=  STR0057 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0058 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription(STR0001)    //"Cadastro de Folha de Pagamento"
	oBrw:SetAlias( 'C91')
	oBrw:SetMenuDef( 'TAFA250' )
	oBrw:SetFilterDefault( "C91_ATIVO == '1' .and. C91_NOMEVE == 'S1200'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	oBrw:SetOnlyFields( { 'C91_FILIAL','C91_TRABAL','C91_INDAPU','C91_PERAPU' } )
	
	TafLegend(2,"C91",@oBrw)
	
	oBrw:Activate()
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Vitor Siqueira
@since 08/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF250Xml" , "1" }, { "" , "TAF250Vld" , "2" }, { "" , "xFunHisAlt( 'C91' , 'TAFA250' )", "3" },{ "" , "TAFXmlLote( 'C91', 'S-1200' , 'evtRemun' , 'TAF250Xml' )" , "5" }}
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

@author Vitor Siqueira
@since 08/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC91  :=  FWFormStruct( 1, 'C91' )
Local oStruT6W  :=  FWFormStruct( 1, 'T6W' )
Local oStruC9K  :=  FWFormStruct( 1, 'C9K' )
Local oStruC9L  :=  FWFormStruct( 1, 'C9L' )
Local oStruC9M  :=  FWFormStruct( 1, 'C9M' )
Local oStruC9N  :=  FWFormStruct( 1, 'C9N' )
Local oStruC9O  :=  FWFormStruct( 1, 'C9O' )
Local oStruC9P  :=  FWFormStruct( 1, 'C9P' )
Local oStruC9Q  :=  FWFormStruct( 1, 'C9Q' )
Local oStruC9R  :=  FWFormStruct( 1, 'C9R' )
Local oStruCRN  :=  FWFormStruct( 1, 'CRN' )
Local oStruT14  :=  FWFormStruct( 1, 'T14' )
Local oStruT6Y  :=  FWFormStruct( 1, 'T6Y' )
Local oStruT6Z  :=  FWFormStruct( 1, 'T6Z' )
Local oModel    :=  MPFormModel():New( 'TAFA250' ,,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC91:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruT6W:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 			
	oStruC9K:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9L:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9M:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 					
	oStruC9N:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9O:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9P:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9Q:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9R:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCRN:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruT14:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT6Y:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT6Z:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf   

//A Obrigatoriedade está sendo colocada no fonte por que a tabela T14
//é compartilhada com outros eventos e o campo de categoria é obrigatório
//neste evento e em outros não.
oStruT14:SetProperty( 'T14_CODCAT'   , MODEL_FIELD_OBRIGAT , .T.  )
oModel:AddFields('MODEL_C91', /*cOwner*/, oStruC91)
oModel:GetModel('MODEL_C91'):SetPrimaryKey({'C91_TRABAL', 'C91_PERAPU', 'C91_NOMEVE'})

//Remuneração do Trab. de Vínculo com Outras Empresas
oModel:AddGrid('MODEL_T6W', 'MODEL_C91', oStruT6W)
oModel:GetModel('MODEL_T6W'):SetOptional(.T.)
oModel:GetModel('MODEL_T6W'):SetUniqueLine({'T6W_TPINSC', 'T6W_NRINSC'})
oModel:GetModel('MODEL_T6W'):SetMaxLine(10) 
oModel:SetRelation('MODEL_T6W', {{'T6W_FILIAL' , 'xFilial( "T6W" )'}, {'T6W_ID' , 'C91_ID'}, {'T6W_VERSAO' , 'C91_VERSAO'}}, T6W->(IndexKey(1)))


//Informações de Processos Judiciarios de Remuneração 
oModel:AddGrid('MODEL_CRN', 'MODEL_C91', oStruCRN)
oModel:GetModel('MODEL_CRN'):SetOptional(.T.)
oModel:GetModel('MODEL_CRN'):SetUniqueLine({'CRN_TPTRIB', 'CRN_IDPROC'})
oModel:GetModel('MODEL_CRN'):SetMaxLine(99) 
oModel:SetRelation('MODEL_CRN', {{'CRN_FILIAL' , 'xFilial( "CRN" )'}, {'CRN_ID' , 'C91_ID'}, {'CRN_VERSAO' , 'C91_VERSAO'}}, CRN->(IndexKey(1)))
	


// IDENTIFICAÇÃO RECIBO DE PAGAMENTO 
oModel:AddGrid('MODEL_T14', 'MODEL_C91', oStruT14)
oModel:GetModel('MODEL_T14'):SetOptional(.T.)
oModel:GetModel('MODEL_T14'):SetUniqueLine({'T14_IDEDMD'})
oModel:GetModel('MODEL_T14'):SetMaxLine(24)

// INFORMAÇÕES DO ESTABELECIMENTO/LOTAÇÃO
oModel:AddGrid('MODEL_C9K', 'MODEL_T14', oStruC9K)
oModel:GetModel('MODEL_C9K'):SetOptional(.T.)
oModel:GetModel('MODEL_C9K'):SetUniqueLine({'C9K_ESTABE', 'C9K_LOTACA'})
oModel:GetModel('MODEL_C9K'):SetMaxLine(24)

//INFORMAÇÕES DO REMUNERAÇÃO DO PERIODO DE APURAÇÃO
oModel:AddGrid('MODEL_C9L', 'MODEL_C9K', oStruC9L)
oModel:GetModel('MODEL_C9L'):SetOptional(.T.)
oModel:GetModel('MODEL_C9L'):SetUniqueLine({'C9L_TRABAL'})
oModel:GetModel('MODEL_C9L'):SetMaxLine(8)    

//INFORMAÇÕES DOS ITENS DE REMUNERAÇÃO
oModel:AddGrid('MODEL_C9M', 'MODEL_C9L', oStruC9M)
oModel:GetModel('MODEL_C9M'):SetOptional(.T.)
oModel:GetModel('MODEL_C9M'):SetUniqueLine({'C9M_CODRUB'})
oModel:GetModel('MODEL_C9M'):SetMaxLine(200) 

// INFORMAÇÕES DO PLANO DE SAÚDE  
oModel:AddGrid('MODEL_T6Y', 'MODEL_C9L', oStruT6Y)
oModel:GetModel('MODEL_T6Y'):SetOptional(.T.)
oModel:GetModel('MODEL_T6Y'):SetUniqueLine({'T6Y_CNPJOP'})
oModel:GetModel('MODEL_T6Y'):SetMaxLine(99) 

// INFORMAÇÕES DO PLANO DE SAÚDE - Det. Operadora Plano de Saúde 
oModel:AddGrid( 'MODEL_T6Z', 'MODEL_T6Y', oStruT6Z)
oModel:GetModel('MODEL_T6Z'):SetOptional(.T.)
oModel:GetModel('MODEL_T6Z'):SetUniqueLine({ "T6Z_SEQUEN", "T6Z_CPFDEP" })
oModel:GetModel('MODEL_T6Z'):SetMaxLine(99) 

// INFORMAÇÕES DE ACORDO
oModel:AddGrid('MODEL_C9N', 'MODEL_T14', oStruC9N)
oModel:GetModel('MODEL_C9N'):SetOptional(.T.)
oModel:GetModel('MODEL_C9N'):SetUniqueLine({'C9N_DTACOR', 'C9N_TPACOR'})  
oModel:GetModel('MODEL_C9N'):SetMaxLine(8)  

// INFORMAÇÕES DO PERIODO
oModel:AddGrid('MODEL_C9O', 'MODEL_C9N', oStruC9O)
oModel:GetModel('MODEL_C9O'):SetOptional(.T.)
oModel:GetModel('MODEL_C9O'):SetUniqueLine({'C9O_PERREF'})
oModel:GetModel('MODEL_C9O'):SetMaxLine(180) 

// INFORMAÇÕES DO ESTABELECIMENTO/LOTAÇÃO
oModel:AddGrid('MODEL_C9P', 'MODEL_C9O', oStruC9P)
oModel:GetModel('MODEL_C9P'):SetOptional(.T.)
oModel:GetModel('MODEL_C9P'):SetUniqueLine({'C9P_ESTABE', 'C9P_LOTACA'})
oModel:GetModel('MODEL_C9P'):SetMaxLine(24) 

// INFORMAÇÕES DA REMUNERAÇÃO DO TRABALHADOR
oModel:AddGrid('MODEL_C9Q', 'MODEL_C9P', oStruC9Q)
oModel:GetModel('MODEL_C9Q'):SetOptional(.T.)
oModel:GetModel('MODEL_C9Q'):SetUniqueLine({'C9Q_TRABAL'})
oModel:GetModel('MODEL_C9Q'):SetMaxLine(8) 

// INFORMAÇÕES DOS ITENS DA REMUNERAÇÃO
oModel:AddGrid('MODEL_C9R', 'MODEL_C9Q', oStruC9R)
oModel:GetModel('MODEL_C9R'):SetOptional(.T.)
oModel:GetModel('MODEL_C9R'):SetUniqueLine({'C9R_CODRUB'})
oModel:GetModel('MODEL_C9R'):SetMaxLine(200) 

// RELATIONS DO PERIODO DE APURAÇÃO ANTERIOR
oModel:SetRelation('MODEL_C9N', {{'C9N_FILIAL' , 'xFilial( "C9N" )'}, {'C9N_ID' , 'C91_ID'}, {'C9N_VERSAO' , 'C91_VERSAO'}, {'C9N_RECIBO' , 'T14_IDEDMD'}}, C9N->(IndexKey(1)))
oModel:SetRelation('MODEL_C9O', {{'C9O_FILIAL' , 'xFilial( "C9O" )'}, {'C9O_ID' , 'C91_ID'}, {'C9O_VERSAO' , 'C91_VERSAO'}, {'C9O_RECIBO' , 'T14_IDEDMD'}, {'C9O_DTACOR' , 'C9N_DTACOR'}, {'C9O_TPACOR' , 'C9N_TPACOR'}}, C9O->(IndexKey(1)))
oModel:SetRelation('MODEL_C9P', {{'C9P_FILIAL' , 'xFilial( "C9P" )'}, {'C9P_ID' , 'C91_ID'}, {'C9P_VERSAO' , 'C91_VERSAO'}, {'C9P_RECIBO' , 'T14_IDEDMD'}, {'C9P_DTACOR' , 'C9N_DTACOR'}, {'C9P_TPACOR' , 'C9N_TPACOR'}, {'C9P_PERREF' , 'C9O_PERREF'}}, C9P->(IndexKey(1)))
oModel:SetRelation('MODEL_C9Q', {{'C9Q_FILIAL' , 'xFilial( "C9Q" )'}, {'C9Q_ID' , 'C91_ID'}, {'C9Q_VERSAO' , 'C91_VERSAO'}, {'C9Q_RECIBO' , 'T14_IDEDMD'}, {'C9Q_DTACOR' , 'C9N_DTACOR'}, {'C9Q_TPACOR' , 'C9N_TPACOR'}, {'C9Q_PERREF' , 'C9O_PERREF'}, {'C9Q_ESTABE' , 'C9P_ESTABE'}, {'C9Q_LOTACA' , 'C9P_LOTACA'}}, C9Q->(IndexKey(1)))
oModel:SetRelation('MODEL_C9R', {{'C9R_FILIAL' , 'xFilial( "C9R" )'}, {'C9R_ID' , 'C91_ID'}, {'C9R_VERSAO' , 'C91_VERSAO'}, {'C9R_RECIBO' , 'T14_IDEDMD'}, {'C9R_DTACOR' , 'C9N_DTACOR'}, {'C9R_TPACOR' , 'C9N_TPACOR'}, {'C9R_PERREF' , 'C9O_PERREF'}, {'C9R_ESTABE' , 'C9P_ESTABE'}, {'C9R_LOTACA' , 'C9P_LOTACA'}, {'C9R_TRABAL' , 'C9Q_TRABAL'}}, C9R->(IndexKey(1)))

// RELATIONS DO PERIODO DE APURAÇÃO
oModel:SetRelation('MODEL_T14', {{'T14_FILIAL' , 'xFilial( "T14" )'}, {'T14_ID' , 'C91_ID'}, {'T14_VERSAO' , 'C91_VERSAO'}}, T14->(IndexKey(1)))
oModel:SetRelation('MODEL_C9K', {{'C9K_FILIAL' , 'xFilial( "C9K" )'}, {'C9K_ID' , 'C91_ID'}, {'C9K_VERSAO' , 'C91_VERSAO'}, {'C9K_RECIBO' , 'T14_IDEDMD'}}, C9K->(IndexKey(1)))
oModel:SetRelation('MODEL_C9L', {{'C9L_FILIAL' , 'xFilial( "C9L" )'}, {'C9L_ID' , 'C91_ID'}, {'C9L_VERSAO' , 'C91_VERSAO'}, {'C9L_RECIBO' , 'T14_IDEDMD'} ,{'C9L_ESTABE' , 'C9K_ESTABE'}, {'C9L_LOTACA' , 'C9K_LOTACA'}}, C9L->(IndexKey(1)))
oModel:SetRelation('MODEL_C9M', {{'C9M_FILIAL' , 'xFilial( "C9M" )'}, {'C9M_ID' , 'C91_ID'}, {'C9M_VERSAO' , 'C91_VERSAO'}, {'C9M_RECIBO' , 'T14_IDEDMD'}, {'C9M_ESTABE' , 'C9K_ESTABE'}, {'C9M_LOTACA' , 'C9K_LOTACA'}, {'C9M_TRABAL' , 'C9L_TRABAL'}}, C9M->(IndexKey(1)))

//T6Y_FILIAL+T6Y_TRABAL+T6Y_ID+T6Y_VERSAO+T6Y_RECIBO+T6Y_ESTABE+T6Y_LOTACA 
oModel:SetRelation('MODEL_T6Y', {{'T6Y_FILIAL' , 'xFilial( "T6Y" )'}, {'T6Y_TRABAL' , 'C9L_TRABAL'},{'T6Y_ID' , 'C91_ID'}, {'T6Y_VERSAO' , 'C91_VERSAO'}, {'T6Y_RECIBO' , 'T14_IDEDMD'}, {'T6Y_ESTABE' , 'C9K_ESTABE'}, {'T6Y_LOTACA' , 'C9K_LOTACA'}}, T6Y->(IndexKey(4)))
//T6Z_FILIAL+T6Z_TRABAL+T6Z_ID+T6Z_VERSAO+T6Z_RECIBO+T6Z_ESTABE+T6Z_LOTACA+T6Z_CNPJOP
oModel:SetRelation('MODEL_T6Z', {{'T6Z_FILIAL' , 'xFilial( "T6Z" )'}, {'T6Z_TRABAL' , 'C9L_TRABAL'},{'T6Z_ID' , 'C91_ID'}, {'T6Z_VERSAO' , 'C91_VERSAO'}, {'T6Z_RECIBO' , 'T14_IDEDMD'}, {'T6Z_ESTABE' , 'C9K_ESTABE'}, {'T6Z_LOTACA' , 'C9K_LOTACA'}, {'T6Z_CNPJOP' , 'T6Y_CNPJOP'} }, T6Z->(IndexKey(3)))

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Vitor Siqueira
@since 08/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'TAFA250' )

Local oStruC91a := Nil
Local oStruC91b := Nil
Local oStruC91c := Nil
Local oStruT6W := FWFormStruct( 2, 'T6W' )
Local oStruC9K := FWFormStruct( 2, 'C9K' )
Local oStruC9L := FWFormStruct( 2, 'C9L' )
Local oStruC9M := FWFormStruct( 2, 'C9M' )
Local oStruC9N := FWFormStruct( 2, 'C9N' )
Local oStruC9O := FWFormStruct( 2, 'C9O' )
Local oStruC9P := FWFormStruct( 2, 'C9P' )
Local oStruC9Q := FWFormStruct( 2, 'C9Q' )
Local oStruC9R := FWFormStruct( 2, 'C9R' )
Local oStruCRN := FWFormStruct( 2, 'CRN' )
Local oStruT14 := FWFormStruct( 2, 'T14' )
Local oStruT6Y := FWFormStruct( 2, 'T6Y' )
Local oStruT6Z := FWFormStruct( 2, 'T6Z' )
Local oView    := FWFormView():New()

Local aCmpGrp  := {}

Local cCmpFil  := ''
Local cGrp1	 := ''
Local cGrp2	 := ''
Local cGrp3 	 := ''
Local cGrp4	 := ''

Local nI 		 := 0

oView:SetModel( oModel )

// Informações de Apuração/Identificação do Trabalhador
cGrp1 := 'C91_ID|C91_INDAPU|C91_PERAPU|'
oStruC91a := FwFormStruct( 2, 'C91', {|x| AllTrim( x ) + "|" $ cGrp1 } )

//Identificação do Trabalhador
cGrp2 := 'C91_TRABAL|C91_DTRABA|'
cGrp3 := 'C91_QTDTRB|C91_CODCBO|C91_DCODCB|C91_NATATV|'
cGrp4 := 'C91_INDMVI|'
cCmpFil := cGrp2 + cGrp3 + cGrp4
oStruC91b := FwFormStruct( 2, 'C91', {|x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder do número do ultimo protocolo
cCmpFil := 'C91_PROTUL|
oStruC91c := FwFormStruct( 2, 'C91', {|x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
									 Grupo de campos Trabalhador
-------------------------------------------------------------------------------------*/
oStruC91b:AddGroup( "GRP_TRABALHADOR_02", STR0063, "", 1 ) //"Identificação do Trabalhador"
oStruC91b:AddGroup( "GRP_TRABALHADOR_03", 'Informações Complementares Do Trabalhador Autônomo', "", 1 )	 
oStruC91b:AddGroup( "GRP_TRABALHADOR_04", STR0004, "", 1 ) //"Informações de Multiplos Vínculos"

aCmpGrp := StrToKArr(cGrp2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC91b:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_02")
Next nI

aCmpGrp := StrToKArr(cGrp3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC91b:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_03")
Next nI

aCmpGrp := StrToKArr(cGrp4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC91b:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_04")
Next nI


/*--------------------------------------------------------------------------------------------
									Esrutura da View
---------------------------------------------------------------------------------------------*/
oView:AddField( 'VIEW_C91a', oStruC91a, 'MODEL_C91' )
oView:EnableTitleView( 'VIEW_C91a', STR0060 ) // Informações de Apuração

oView:AddField( 'VIEW_C91b', oStruC91b, 'MODEL_C91' )
oView:EnableTitleView( 'VIEW_C91b', STR0059 ) //Identificação do Trabalhador 

oView:AddField( 'VIEW_C91c', oStruC91c, 'MODEL_C91' )
oView:EnableTitleView( 'VIEW_C91c', STR0054 ) // "Protocolo da última Transmissão"  

oView:AddGrid( 'VIEW_T6W', oStruT6W, 'MODEL_T6W' )
oView:EnableTitleView("VIEW_T6W",STR0064) //"Remuneração do Trab. de Vínculo com Outras Empresas" 

oView:AddGrid( 'VIEW_CRN', oStruCRN, 'MODEL_CRN' )
oView:EnableTitleView("VIEW_CRN",STR0053) //"Informações de Processos Judiciarios de Remuneração"

oView:AddGrid( 'VIEW_T14', oStruT14, 'MODEL_T14' )
oView:EnableTitleView("VIEW_T14",STR0040) //"Informações do Recibo de Pagamento"

oView:AddGrid( 'VIEW_C9K', oStruC9K, 'MODEL_C9K' )
oView:EnableTitleView("VIEW_C9K",STR0041) //"Informações do Estabelecimento/Lotação"

oView:AddGrid( 'VIEW_C9L', oStruC9L, 'MODEL_C9L' )
oView:EnableTitleView("VIEW_C9L",STR0042) //"Inf. da Rem. do Trab. no Per. de Apur."

oView:AddGrid( 'VIEW_C9M', oStruC9M, 'MODEL_C9M' )

oView:AddGrid( 'VIEW_T6Y', oStruT6Y, 'MODEL_T6Y' )
oView:EnableTitleView("VIEW_T6Y",STR0067) //"Informações Operadoras de Planos de Saúde"

oView:AddGrid( 'VIEW_T6Z', oStruT6Z, 'MODEL_T6Z' )
oView:AddIncrementField( 'VIEW_T6Z', 'T6Z_SEQUEN' ) 
oView:EnableTitleView("VIEW_T6Z",STR0043) //"Informações do Dependente"

oView:AddGrid( 'VIEW_C9N', oStruC9N, 'MODEL_C9N' )
oView:EnableTitleView("VIEW_C9N",STR0046) //"Informações de Acordo"

oView:AddGrid( 'VIEW_C9O', oStruC9O, 'MODEL_C9O' )
oView:EnableTitleView("VIEW_C9O",STR0048) //"Informações do Periodo"

oView:AddGrid( 'VIEW_C9P', oStruC9P, 'MODEL_C9P' )
oView:EnableTitleView("VIEW_C9P",STR0041) //"Informações da Remuneração do Trabalhador"

oView:AddGrid( 'VIEW_C9Q', oStruC9Q, 'MODEL_C9Q' )
oView:EnableTitleView("VIEW_C9Q",STR0042) //"Informações da Remuneração do Trabalhador"

oView:AddGrid( 'VIEW_C9R', oStruC9R, 'MODEL_C9R' )
oView:EnableTitleView("VIEW_C9R",STR0036) //"Itens Rem. Trab."


/*-----------------------------------------------------------------------------------
								Estrutura do Folder
-------------------------------------------------------------------------------------*/

oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 100 )

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0002 )   //"Informações da Folha"
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0061 )   //"Recibo de Pagamentos"
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA03', STR0052 )   //"Protocolo de Transmissão"

oView:CreateHorizontalBox( 'C91a',  015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'C91b',  035,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T6W' ,  025,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'CRN' ,  025,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'C91c',  100,,, 'FOLDER_SUPERIOR', 'ABA03' )

oView:CreateHorizontalBox( 'T14',   015,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:CreateHorizontalBox("PAINEL_INFOPERAPUR",85,,,"FOLDER_SUPERIOR","ABA02")
oView:CreateFolder( 'FOLDER_INFOPERAPUR', 'PAINEL_INFOPERAPUR' )
oView:AddSheet( 'FOLDER_INFOPERAPUR', 'ABA01', STR0065 )   //"Inf. Per. Apur."
oView:CreateHorizontalBox( 'C9K',   025,,, 'FOLDER_INFOPERAPUR', 'ABA01' )
oView:CreateHorizontalBox( 'C9L',   025,,, 'FOLDER_INFOPERAPUR', 'ABA01' )
                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
oView:CreateHorizontalBox("PAINEL_REMUN",50,,,"FOLDER_INFOPERAPUR","ABA01")
oView:CreateFolder( 'FOLDER_REMUN', 'PAINEL_REMUN' )
oView:AddSheet( 'FOLDER_REMUN', 'ABA01', STR0036 ) //"Itens Rem. Trab."
oView:AddSheet( 'FOLDER_REMUN', 'ABA02', STR0034 ) //"Informação do Plano de Saúde"  

oView:CreateHorizontalBox ( 'C9M', 100,,, 'FOLDER_REMUN'  , 'ABA01' )
oView:CreateHorizontalBox ( 'T6Y', 050,,, 'FOLDER_REMUN'  , 'ABA02' )
oView:CreateHorizontalBox ( 'T6Z', 050,,, 'FOLDER_REMUN'  , 'ABA02' )

/*------------------------
   PERIODO DE APUR. ANT.
--------------------------*/
oView:AddSheet( 'FOLDER_INFOPERAPUR', 'ABA02', STR0066 )   //"Inf. Per. Apur. Anterior"
oView:CreateHorizontalBox ( 'C9N', 20,,, 'FOLDER_INFOPERAPUR'  , 'ABA02' )
oView:CreateHorizontalBox ( 'C9O', 20,,, 'FOLDER_INFOPERAPUR'  , 'ABA02' )
oView:CreateHorizontalBox ( 'C9P', 20,,, 'FOLDER_INFOPERAPUR'  , 'ABA02' )
oView:CreateHorizontalBox ( 'C9Q', 20,,, 'FOLDER_INFOPERAPUR'  , 'ABA02' )
oView:CreateHorizontalBox ( 'C9R', 20,,, 'FOLDER_INFOPERAPUR'  , 'ABA02' )

oView:SetOwnerView( 'VIEW_C91a' , 'C91a')
oView:SetOwnerView( 'VIEW_C91b' , 'C91b')
oView:SetOwnerView( 'VIEW_C91c' , 'C91c')
oView:SetOwnerView( 'VIEW_T6W' , 'T6W')
oView:SetOwnerView( 'VIEW_CRN' , 'CRN')
oView:SetOwnerView( 'VIEW_T14' , 'T14')
oView:SetOwnerView( 'VIEW_C9K' , 'C9K')
oView:SetOwnerView( 'VIEW_C9L' , 'C9L')
oView:SetOwnerView( 'VIEW_C9M' , 'C9M')
oView:SetOwnerView( 'VIEW_T6Y' , 'T6Y')
oView:SetOwnerView( 'VIEW_T6Z' , 'T6Z')

oView:SetOwnerView( 'VIEW_C9N' , 'C9N')
oView:SetOwnerView( 'VIEW_C9O' , 'C9O')
oView:SetOwnerView( 'VIEW_C9P' , 'C9P')

oView:SetOwnerView( 'VIEW_C9Q' , 'C9Q')
oView:SetOwnerView( 'VIEW_C9R' , 'C9R')

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC91a,"C91")
	
	
	oStruT14:RemoveField('T14_NOMEVE')
	oStruT6W:RemoveField('T6W_NOMEVE')
	oStruT6Y:RemoveField('T6Y_NOMEVE')
	oStruT6Z:RemoveField('T6Z_NOMEVE')
	oStruCRN:RemoveField('CRN_IDSUSP')
	oStruC91a:RemoveField('C91_ID')
EndIf

Return oView
 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF250Xml
Funcao de geracao do XML para atender o registro S-1200
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1200

@author Vitor Siqueira
@since 08/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF250Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		 := ""
Local cLayout	 := "1200"
Local cReg		 := "Remun"
Local cIdTabRub  := ""
Local cEvtTrabC9L:= ""
Local cEvtTrabC9Q:= ""
Local cC9LCodCat := ""
Local cC9QCodCat := ""
Local cCodSusp := ""
Local aMensal	 := {}
Local nQtdSF	 := 0
Local nQtdIRRF   := 0
Local cCodCat	:= ""
Local aAuxPerAnt := {}

Local lFindAuto := .F.
Local lFindMatr := .F.
Local lC9K	 := .T.
Local lC9L	 := .T.
Local lC9M	 := .T.
Local lT6Y	 := .T.
Local lC9N	 := .T.
Local lC9O	 := .T.
Local lC9Q	 := .T.
Local lC9P	 := .T.
Local lC9R	 := .T. 

If C91->C91_EVENTO $ "I|A"

	AADD(aMensal,C91->C91_INDAPU) 
	
	If Len(Alltrim(C91->C91_PERAPU)) <= 4
		AADD(aMensal,C91->C91_PERAPU)  
	Else
		AADD(aMensal,substr(C91->C91_PERAPU, 1, 4) + '-' + substr(C91->C91_PERAPU, 5, 2) )
	EndIf   
	  
	/*----------------------------------------------------------
			Inicio da TAG ideTrabalhador
	----------------------------------------------------------*/		
		
	C9V->( DbSetOrder( 2 ) )
	CUP->(DBSetOrder(1))
	
	lFindAuto := .F.
	lFindMatr := .F.
	if C9V->( MsSeek ( xFilial("C9V") + C91->C91_TRABAL + "1" ) )       
		if C9V->C9V_NOMEVE = 'TAUTO'
			lFindAuto := .T.
		else
			lFindMatr := .T.  
		endif
	endif
	
	//Se encontrar o trabalhador com vinculo ou um trabalhador autonomo
	If lFindAuto .or. lFindMatr
	
		cXml +=	"<ideTrabalhador>"
	 
		cXml +=		xTafTag("cpfTrab",C9V->C9V_CPF)
		cXml +=		xTafTag("nisTrab",C9V->C9V_NIS,,.T.)
		
		If !Empty(C91->C91_INDMVI)
		
			cXml +=		"<infoMV>"
			cXml +=			xTafTag("indMV",C91->C91_INDMVI)	
		
			T6W->( DbSetOrder( 1 ) )	                            
			If T6W->( MsSeek ( xFilial("T6W")+C91->(C91_ID+C91_VERSAO)))    				
				While !T6W->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(T6W->(T6W_ID+T6W_VERSAO))	 
			
					cXml +=			"<remunOutrEmpr>"
					cXml +=				xTafTag("tpInsc",T6W->T6W_TPINSC)
					cXml +=				xTafTag("nrInsc",T6W->T6W_NRINSC)
					cXml +=				xTafTag("codCateg",POSICIONE("C87",1, xFilial("C87")+T6W->T6W_CODCAT,"C87_CODIGO"))
					cXml +=				xTafTag("vlrRemunOE",T6W->T6W_VLREMU,PesqPict("T6W","T6W_VLREMU")) 
					cXml +=			"</remunOutrEmpr>"		
				
					T6W->(DbSkip())
			    EndDo    
		    EndIf	
	    
			cXml +=		"</infoMV>"
		EndIf
		
		//Somente gera para o trabalhador autonomo, a tabela é a mesma C9V, porém o campo _EVENTO é gravado como TAUTO
		if lFindAuto
		
			xTafTagGroup("infoComplem"	,{	  { "nmTrab"		,C9V->C9V_NOME,,.F.};
										 	, { "dtNascto"		,C9V->C9V_DTNASC,,.F.};
										 	, { "codCBO"			,POSICIONE("C8Z",1, xFilial("C8Z")+C91->C91_CODCBO,"C8Z_CODIGO"),,.F.};
										 	, { "natAtividade"	,C91->C91_NATATV,,.T.};
										 	, { "qtdDiasTrab"	,C91_QTDTRB,,.T.}};
											,@cXml)
		endif
		
	   	CRN->( DbSetOrder( 1 ) )	                            
		If CRN->( MsSeek ( xFilial("CRN")+C91->(C91_ID+C91_VERSAO)))    				
			While !CRN->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(CRN->(CRN_ID+CRN_VERSAO))	 	
					
				cXml += "<procJudTrab>"
				cXml +=		xTafTag("tpTrib",CRN->CRN_TPTRIB)			
	
				C1G->(DbSetOrder(8))
				C1G->(MsSeek(xFilial("C1G") + CRN->CRN_IDPROC + "1"))
				cXml +=		xTafTag("nrProcJud",C1G->C1G_NUMPRO)
	
				cCodSusp    := Posicione("T5L",1,xFilial("T5L")+CRN->CRN_IDSUSP,"T5L_CODSUS")
            	If !Empty(cCodSusp) 
              	cXml += xTafTag("codSusp", Alltrim(cCodSusp)) 
            	EndIf					
				cXml +="</procJudTrab>"				
			
			CRN->(DbSkip())
			EndDo 	       	      
		EndIf	
		
		cXml +=	"</ideTrabalhador>"
		
		/*----------------------------------------------------------
				Inicio da TAG DmDev
		----------------------------------------------------------*/
		T14->( DbSetOrder( 1 ) )	                            
		If T14->( MsSeek ( xFilial("T14")+C91->(C91_ID+C91_VERSAO)))   
	 				
			While !T14->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(T14->(T14_ID+T14_VERSAO))		
			
				//Variaveis para simulação do DO-WHILE, os grupos que são 1-1 (no Layout e-Social)
				//tenho que gerar pelo menos 1 vez.
				
			
				cXml +=	"<dmDev>"					
								
				cXml +=	xTafTag("ideDmDev",T14->T14_IDEDMD,PesqPict("T14","T14_IDEDMD"))
				cCodCat := AllTrim(POSICIONE("C87",1, xFilial("C87")+T14->T14_CODCAT,"C87_CODIGO"))
				cXml +=	xTafTag("codCateg",cCodCat)
				
				C9K->( DbSetOrder( 1 ) )
				If C9K->( MsSeek ( xFilial("C9K")+T14->(T14_ID+T14_VERSAO+T14_IDEDMD)))
					cXml +=		"<infoPerApur>"	
				
					While lC9K   
						cXml +=	"<ideEstabLot>"
						cXml +=		xTafTag("tpInsc"    ,POSICIONE("C92",1, xFilial("C92")+C9K->C9K_ESTABE,"C92_TPINSC"))
						cXml +=		xTafTag("nrInsc"    ,POSICIONE("C92",1, xFilial("C92")+C9K->C9K_ESTABE,"C92_NRINSC"))
						cXml +=		xTafTag("codLotacao",POSICIONE("C99",1, xFilial("C99")+C9K->C9K_LOTACA,"C99_CODIGO"))
						cXml +=		xTafTag("qtdDiasAv"	,C9K->C9K_QTDDIA,,.T.)
						
						C9L->( DbSetOrder( 1 ) )	                            
						C9L->( MsSeek ( xFilial("C9L")+C9K->(C9K_ID+C9K_VERSAO+C9K_RECIBO+C9K_ESTABE+C9K_LOTACA)))    				
						While lC9L 	 
     		                                    		                                               	
							cXml +=		"<remunPerApur>"
							cXml +=			xTafTag("matricula",POSICIONE("C9V",1, xFilial("C9V")+C9L->C9L_TRABAL,"C9V_MATRIC"),,.T.)										
							cXml +=			xTafTag("indSimples",C9L->C9L_INDCON,,.T.)
					
							C9M->( DbSetOrder( 1 ) )	                            
							C9M->( MsSeek ( xFilial("C9M")+C9L->(C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL)))
							While lC9M
										
								cIdTabRub := POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_IDTBRU")
										
								cXml +=		"<itensRemun>"
								cXml +=			xTafTag("codRubr",POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_CODRUB"))	  
								cXml +=			xTafTag("ideTabRubr",POSICIONE("T3M",1, xFilial("T3M")+cIdTabRub,"T3M_ID"),,.T.)
								cXml +=			xTafTag("qtdRubr",C9M->C9M_QTDRUB,PesqPict("C9M","C9M_QTDRUB"),.T.,.T.)
								cXml +=			xTafTag("fatorRubr",C9M->C9M_FATORR,PesqPict("C9M","C9M_FATORR"),.T.,.T.)
								cXml +=			xTafTag("vrUnit",C9M->C9M_VLRUNT,PesqPict("C9M","C9M_VLRUNT"),.T.,.T.)
								cXml +=			xTafTag("vrRubr",C9M->C9M_VLRRUB,PesqPict("C9M","C9M_VLRRUB"),,.T.)											
								cXml +=		"</itensRemun>" 
										
								C9M->(DbSkip())
								lC9M := !C9M->(Eof()) .And. AllTrim(C9L->(C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL)) == AllTrim(C9M->(C9M_ID+C9M_VERSAO+C9M_RECIBO+C9M_ESTABE+C9M_LOTACA+C9M_TRABAL))
							EndDo 						
							lC9M := .T.																	
						    T6Y->( DbSetOrder( 4 ) )	                                                                                     
							If T6Y->( MsSeek ( xFilial("T6Y")+C9L->(C9L_TRABAL+C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA))) 
								cXml +=	"<infoSaudeColet>"
								While lT6Y  
									cXml +=	"<detOper>"								
									cXml +=		xTafTag("cnpjOper"	,T6Y->T6Y_CNPJOP)
									cXml +=		xTafTag("regANS"		,T6Y->T6Y_REGANS)
									cXml +=		xTafTag("vrPgTit"		,T6Y->T6Y_VLPGTI,PesqPict("T6Y","T6Y_VLPGTI"))
											
									T6Z->( DbSetOrder( 3 ) )	                                                                                     
									If T6Z->( MsSeek ( xFilial("T6Z")+T6Y->(T6Y_TRABAL+T6Y_ID+T6Y_VERSAO+T6Y_RECIBO+T6Y_ESTABE+T6Y_LOTACA+T6Y_CNPJOP)))  
										While !T6Z->(Eof()) .And. AllTrim(T6Y->(T6Y_FILIAL+T6Y_TRABAL+T6Y_ID+T6Y_VERSAO+T6Y_RECIBO+T6Y_ESTABE+T6Y_LOTACA+T6Y_CNPJOP)) == AllTrim(T6Z->(T6Z_FILIAL+T6Z_TRABAL+T6Z_ID+T6Z_VERSAO+T6Z_RECIBO+T6Z_ESTABE+T6Z_LOTACA+T6Z_CNPJOP))											
											cXml +=	"<detPlano>"
											cXml +=		xTafTag("cpfDep"		,T6Z->T6Z_CPFDEP,,.T.)
											cXml +=		xTafTag("nmDep"		,T6Z->T6Z_NOMDEP)
											cXml +=		xTafTag("dtNascto"  	,T6Z->T6Z_DTNDEP)
											cXml +=		xTafTag("vlrPgDep"	,T6Z->T6Z_VPGDEP,PesqPict("T6Z","T6Z_VPGDEP"))
											cXml +=	"</detPlano>"
											T6Z->(DbSkip())				
										EndDo
									EndIf																																					
									cXml +=	"</detOper>"
									T6Y->(DbSkip())
									lT6Y := !T6Y->(Eof()) .And. AllTrim(C9L->(C9L_FILIAL+C9L_TRABAL+C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA)) == AllTrim(T6Y->(T6Y_FILIAL+T6Y_TRABAL+T6Y_ID+T6Y_VERSAO+T6Y_RECIBO+T6Y_ESTABE+T6Y_LOTACA))
								EndDo
								lT6Y := .T.
								cXml +=	"</infoSaudeColet>"
							EndIf
								
							If !Empty(C9L->C9L_GRAEXP)
								cXml +=		"<infoAgNocivo>"
								cXml +=			xTafTag("grauExp", POSICIONE("C88",1, xFilial("C88")+C9L->C9L_GRAEXP,"C88_CODIGO"))
								cXml +=		"</infoAgNocivo>"
							EndIf
								
							cXml +=	"</remunPerApur>"	
					
							C9L->(DbSkip())
							lC9L := !C9L->(Eof()) .And. AllTrim(C9K->(C9K_ID+C9K_VERSAO+C9K_RECIBO+C9K_ESTABE+C9K_LOTACA)) == AllTrim(C9L->(C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA))
						EndDo
						lC9L := .T.	
						cXml +=	"</ideEstabLot>"
						C9K->(DbSkip())
						lC9K := !C9K->(Eof()) .And. AllTrim(C9K->(C9K_ID+C9K_VERSAO+C9K_RECIBO)) == AllTrim(T14->(T14_ID+T14_VERSAO+T14_IDEDMD))
					EndDo
					lC9K := .T.
				cXml +=		"</infoPerApur>"
				EndIf		
	
				/*----------------------------------------------------------
						Inicio da TAG infoPerAnt
				----------------------------------------------------------*/
				C9N->( DbSetOrder( 1 ) )	                            
				If C9N->( MsSeek ( xFilial("C9N")+T14->(T14_ID+T14_VERSAO+T14_IDEDMD)))   
					cXml +=	"<infoPerAnt>"	 				
					While lC9N  	
											
						cXml +=	"<ideADC>"				
						cXml +=		xTafTag("dtAcConv",C9N->C9N_DTACOR)
						cXml +=		xTafTag("tpAcConv",C9N->C9N_TPACOR)
						cXml +=		xTafTag("dtEfAcConv",C9N->C9N_DTEFAC,,.T.)
						cXml +=		xTafTag("dsc",NoAcento(AnsiToOem(C9N->C9N_DSC)) )
						

						C9O->( DbSetOrder( 1 ) )                                                                            
						C9O->( MsSeek ( xFilial("C9O")+C9N->(C9N_ID+C9N_VERSAO+C9N_RECIBO+DTOS(C9N_DTACOR)+C9N_TPACOR)))
						While lC9O 						
							cXml +=	"<idePeriodo>"
							
							If Len(Alltrim(C9O->C9O_PERREF)) <= 4
								cXml +=		xTafTag("perRef",C9O->C9O_PERREF)
							Else
								cXml +=		xTafTag("perRef",substr(C9O->C9O_PERREF, 1, 4) + '-' +  substr(C9O->C9O_PERREF, 5, 2) )
							EndIf
									
							C9P->( DbSetOrder( 1 ) ) 
							C9P->( MsSeek ( xFilial("C9P")+C9O->(C9O_ID+C9O_VERSAO+C9O_RECIBO+DTOS(C9O_DTACOR)+C9O_TPACOR+C9O_PERREF)))
							While lC9P 
								cXml +=	"<ideEstabLot>"
								cXml +=		xTafTag("tpInsc"    ,POSICIONE("C92",1, xFilial("C92")+C9P->C9P_ESTABE,"C92_TPINSC"))
								cXml +=		xTafTag("nrInsc"    ,POSICIONE("C92",1, xFilial("C92")+C9P->C9P_ESTABE,"C92_NRINSC"))
								cXml +=		xTafTag("codLotacao",POSICIONE("C99",1, xFilial("C99")+C9P->C9P_LOTACA,"C99_CODIGO"))

								C9Q->( DbSetOrder( 1 ) )	                            
								C9Q->( MsSeek ( xFilial("C9Q")+C9P->(C9P_ID+C9P_VERSAO+C9P_RECIBO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF+C9P_ESTABE+C9P_LOTACA)))    				
								While lC9Q  	 
							                    
				                	cEvtTrabC9Q   := POSICIONE("C9V",1, xFilial("C9V")+C9Q->C9Q_TRABAL,"C9V_NOMEVE")
                       	
									cXml +=		"<remunPerAnt>"
									cXml +=			xTafTag("matricula",POSICIONE("C9V",1, xFilial("C9V")+C9Q->C9Q_TRABAL,"C9V_MATRIC"),,.T.)								
									cXml +=			xTafTag("indSimples",C9Q->C9Q_INDCON,,.T.)
						
									C9R->( DbSetOrder( 1 ) )	                               
									C9R->( MsSeek ( xFilial("C9R")+C9Q->(C9Q_ID+C9Q_VERSAO+C9Q_RECIBO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL)))
									While lC9R 
			
										cIdTabRub  := POSICIONE("C8R",1, xFilial("C8R")+C9R->C9R_CODRUB,"C8R_IDTBRU")
										
										cXml +=		"<itensRemun>"
										cXml +=			xTafTag("codRubr",POSICIONE("C8R",1, xFilial("C8R")+C9R->C9R_CODRUB,"C8R_CODRUB"))  												
										cXml +=			xTafTag("ideTabRubr",POSICIONE("T3M",1, xFilial("T3M")+cIdTabRub,"T3M_ID"),,.T.)
										cXml +=			xTafTag("qtdRubr",C9R->C9R_QTDRUB,PesqPict("C9R","C9R_QTDRUB"),.T.,.T.)
										cXml +=			xTafTag("fatorRubr",C9R->C9R_FATORR,PesqPict("C9R","C9R_FATORR"),.T.,.T.)
										cXml +=			xTafTag("vrUnit",C9R->C9R_VLRUNT,PesqPict("C9R","C9R_VLRUNT"),.T.,.T.)
										cXml +=			xTafTag("vrRubr",C9R->C9R_VLRRUB,PesqPict("C9R","C9R_VLRRUB"),,.T.)											
										cXml +=		"</itensRemun>" 
								
										C9R->(DbSkip())
										lC9R := !C9R->(Eof()) .And. AllTrim(C9Q->(C9Q_ID+C9Q_VERSAO+C9Q_RECIBO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL)) == AllTrim(C9R->(C9R_ID+C9R_VERSAO+C9R_RECIBO+DTOS(C9R_DTACOR)+C9R_TPACOR+C9R_PERREF+C9R_ESTABE+C9R_LOTACA+C9R_TRABAL))
									EndDo 																
							    	lC9R := .T.							    								
									If !Empty(C9Q->C9Q_GRAEXP)
										cXml +=		"<infoAgNocivo>"
										cXml +=			xTafTag("grauExp", POSICIONE("C88",1, xFilial("C88")+C9Q->C9Q_GRAEXP,"C88_CODIGO"))
										cXml +=		"</infoAgNocivo>"
									EndIf
									
									cXml +=	"</remunPerAnt>"			
									C9Q->(DbSkip())
									lC9Q := !C9Q->(Eof()) .And. AllTrim(C9P->(C9P_ID+C9P_VERSAO+C9P_RECIBO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF+C9P_ESTABE+C9P_LOTACA)) == AllTrim(C9Q->(C9Q_ID+C9Q_VERSAO+C9Q_RECIBO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA))
								EndDo
								lC9Q := .T.	
								cXml +=	"</ideEstabLot>"
								C9P->(DbSkip())
								lC9P := !C9P->(Eof()) .And. AllTrim(C9O->(C9O_ID+C9O_VERSAO+C9O_RECIBO+DTOS(C9O_DTACOR)+C9O_TPACOR+C9O_PERREF)) == AllTrim(C9P->(C9P_ID+C9P_VERSAO+C9P_RECIBO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF))
							EndDo
							lC9P := .T.
							cXml +=	"</idePeriodo>"
							C9O->(DbSkip())
							lC9O := !C9O->(Eof()) .And.  AllTrim(C9N->(C9N_ID+C9N_VERSAO+C9N_RECIBO+DTOS(C9N_DTACOR)+C9N_TPACOR)) == AllTrim(C9O->(C9O_ID+C9O_VERSAO+C9O_RECIBO+DTOS(C9O_DTACOR)+C9O_TPACOR))	
						EndDo	
						lC9O := .T.
						cXml += "</ideADC>"
						C9N->(Dbskip())
						lC9N := !C9N->(Eof()) .And. AllTrim(T14->(T14_ID+T14_VERSAO+T14_IDEDMD)) == AllTrim(C9N->(C9N_ID+C9N_VERSAO+C9N_RECIBO))
					EndDo
					lC9N := .T.
					cXml += "</infoPerAnt>"
				EndIf	                            																							
				cXml +=	"</dmDev>"
				T14->(DbSkip())
			EndDo			
		EndIf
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

TAFEncArr(aAuxPerAnt)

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

@author Vitor Siqueira
@since 08/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF250Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	 := "|C91_FILIAL|C91_ID|C91_VERSAO|C91_VERANT|C91_PROTPN|C91_EVENTO|C91_STATUS|C91_ATIVO|"

Local lRet			 := .F.
Local nJ			 := 0 
Local nlI			 := 0			

Local aIncons		 := {} 			
Local aRules		 := {} 
Local aChave		 := {} 
Local aRecibo		 := {}
Local aIncons 	 := {} 		
Local cIdFunc 	 := ""  
Local cMatricC9L 	 := ""
Local cMatricC9Q	 := ""
Local cEnter		 := Chr(13) + Chr(10)
Local cMensagem  	 := ""


Local cT6WPath	 	 := "" 
Local cT14Path	 	 := "" 
Local cC9KPath	 	 := "" 
Local cC9LPath	 	 := "" 
Local cC9MPath	 	 := "" 
Local cT6YPath	 	 := ""
Local cT6ZPath	 	 := ""
Local cC9NPath	 	 := "" 
Local cC9OPath	 	 := "" 
Local cC9PPath	 	 := "" 
Local cC9QPath		 := "" 
Local cC9RPath		 := "" 
Local cCRNPath	 	 := "" 

Local nT6W 			 := ""
Local nT14 			 := ""
Local nC9K 			 := ""
Local nC9L 			 := ""
Local nC9M 			 := ""
Local nT6Y 			 := ""
Local nT6Z 			 := ""
Local nC9N 			 := ""
Local nC9O 			 := "" 
Local nC9P 			 := ""
Local nC9Q 			 := ""
Local nC9R 			 := ""
Local nCRN 			 := ""
Local cPeriodo   	:= ""
Local cChave		:= ""
Local cEvtTrab 	:= ""
Local cInconMsg 	:= ""
Local cIdProc		:= ""

Local nC9L_TRABAL	 := 0
Local nC9Q_TRABAL	 := 0
Local nSeqErrGrv 	 := 0

Local oModel     	 := Nil 
Local oModelT14  	 := Nil
Local oModelC9K  	 := Nil
Local oModelC9L  	 := Nil
Local oModelC9M  	 := Nil
Local oModelT6Y  	 := Nil
Local oModelT6Z  	 := Nil
Local oModelC9N  	 := Nil
Local oModelC9O  	 := Nil
Local oModelC9P  	 := Nil
Local oModelC9Q  	 := Nil
Local oModelC9R  	 := Nil

Private lVldModel	 := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	 := {}

Default cLayout  	 := ""
Default nOpc		 := 1 			
Default cFilEv   	 := ""			
Default oXML	  	 := Nil 			

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0057 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else
	
	oDados := oXML
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chave do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPeriodo  := FTafGetVal( "/eSocial/evtRemun/ideEvento/perApur", "C", .F., @aIncons, .F. )
	  
	Aadd( aChave, {"C", "C91_INDAPU", FTafGetVal( "/eSocial/evtRemun/ideEvento/indApuracao", "C", .F., @aIncons, .F. )  , .T.} ) 
	cChave += Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1])
	
	If At("-", cPeriodo) > 0
		Aadd( aChave, {"C", "C91_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
		cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])	
	Else
		Aadd( aChave, {"C", "C91_PERAPU", cPeriodo  , .T.} ) 
		cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])		
	EndIf
	
	Aadd( aChave, {"C", "C91_TRABAL", FGetIdInt("cpfTrab","","/eSocial/evtRemun/ideTrabalhador/cpfTrab") , .T.} )
	Aadd( aChave, {"C", "C91_NOMEVE", "S1200" , .T.} )
	cChave += Padr( aChave[ 3, 3 ], Tamsx3(aChave[ 3, 2 ])[1])		
	
	//Verifica se o evento ja existe na base
	("C91")->( DbSetOrder( 2 ) )
	If ("C91")->( MsSeek(FTafGetFil(cFilEv,@aIncons,"C91") + cChave + 'S1200' +'1' ) )
		If !C91->C91_STATUS $ ( "2|4|6|" )
			nOpc := 4
		EndIf
	EndIf
	
	Begin Transaction	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'C91', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA250', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
			
			oModel:LoadValue( "MODEL_C91", "C91_NOMEVE", "S1200" )
																	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF250Rul(@cInconMsg, @nSeqErrGrv)								                
	        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
							
				/*-----------------------------------------
				   C91 - Informações de Folha de Pagamento
				-------------------------------------------*/				
				
				oModel:LoadValue( "MODEL_C91", "C91_INDAPU", C91->C91_INDAPU)              
				oModel:LoadValue( "MODEL_C91", "C91_PERAPU", C91->C91_PERAPU)              
				oModel:LoadValue( "MODEL_C91", "C91_TRABAL", C91->C91_TRABAL)               
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_C91", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
				Next 
				
				/*------------------------------------------
				   	 Informações do periodo de Apuração
				   	 T14 - Informações do Recibo de Pag.
				--------------------------------------------*/			
				nT14 := 1
				cT14Path := "/eSocial/evtRemun/dmDev[" + CVALTOCHAR(nT14) + "]"
	
				cChvFil  := xFilial("C91")
				cChvId   := C91->C91_ID
				cChvVer  := C91->C91_VERSAO				
				cChvInd  := Space(TamSX3("T14_INDAPU")[1])
				cChvPer  := Space(TamSX3("T14_PERAPU")[1])
				cChvTrab := Space(TamSX3("T14_TRABAL")[1])
				
				oModelT14 := oModel:GetModel( 'MODEL_T14' )			
				While oDados:XPathHasNode(cT14Path) 
									
					oModel:GetModel( 'MODEL_T14' ):LVALID	:= .T.
								
					cChvIde  := PadR( FTafGetVal( cT14Path + "/ideDmDev", "C", .F., @aIncons, .F. ), TamSX3( "T14_IDEDMD" )[1] ) 			
                    
                    //---------------------------------------------------------------------------------------------------------------
                    //Caso encontre a chave do registro na tabela faço a alteração, caso contrário apenas incluo a linha nova na GRID
                    //--------------------------------------------------------------------------------------------------------------- 																								
					If !oModelT14:SeekLine( { {"T14_FILIAL", cChvFil } , {"T14_ID", cChvId } ,{"T14_VERSAO", cChvVer },{"T14_IDEDMD", cChvIde },{"T14_INDAPU", cChvInd },{"T14_PERAPU", cChvPer },{"T14_TRABAL", cChvTrab } } ) 																				
						if !oModelT14:IsEmpty()
							oModel:GetModel( 'MODEL_T14' ):AddLine()
						endif
					else
						oModel:GetModel( 'MODEL_T14' ):DeleteLine()
						oModel:GetModel( 'MODEL_T14' ):AddLine()
					EndIf											
					
					if oDados:XPathHasNode( cT14Path + "/ideDmDev")
						oModel:LoadValue( "MODEL_T14", "T14_IDEDMD",  FTafGetVal( cT14Path + "/ideDmDev", "C", .F., @aIncons, .F. ) )
					EndIf
						
					if oDados:XPathHasNode(	cT14Path + "/codCateg")
						oModel:LoadValue( "MODEL_T14", "T14_CODCAT" , FGetIdInt( "codCateg", "",  cT14Path + "/codCateg",,,,@cInconMsg, @nSeqErrGrv))
					EndIf
	                
	                /*------------------------------------------
				   	 	C9K - Informações do Estab./Lotação
					--------------------------------------------*/                     
					nC9K:= 1
					cC9KPath := cT14Path + "/infoPerApur/ideEstabLot[" + CVALTOCHAR(nC9K) + "]"				
					
					While oDados:XPathHasNode(cC9KPath)
	
						oModelC9K := oModel:GetModel( 'MODEL_C9K' )
						oModel:GetModel( 'MODEL_C9K' ):LVALID	:= .T.
					
						If nC9K > 1
							oModel:GetModel( 'MODEL_C9K' ):AddLine()
		   				EndIf	
				
						if oDados:XPathHasNode(	cC9KPath + "/tpInsc" , cC9KPath + "/nrInsc" )
							oModel:LoadValue( "MODEL_C9K", "C9K_ESTABE", FGetIdInt( "tpInsc", "nrInsc", cC9KPath + "/tpInsc" , cC9KPath + "/nrInsc",,,@cInconMsg, @nSeqErrGrv) ) 
						EndIf
						
						if oDados:XPathHasNode(	cC9KPath + "/codLotacao" )
							oModel:LoadValue( "MODEL_C9K", "C9K_LOTACA", FGetIdInt( "codLotacao", "", cC9KPath + "/codLotacao",,,,@cInconMsg, @nSeqErrGrv) )
						EndIf  
		                 
						if oDados:XPathHasNode(cC9KPath + "/qtdDiasAv" )
							oModel:LoadValue( "MODEL_C9K", "C9K_QTDDIA", FTafGetVal( cC9KPath + "/qtdDiasAv", "C", .F., @aIncons, .F. ) )
						EndIf  
						
		                /*------------------------------------------
				   	 		C9L - Informações da Remuneração Trab.
						--------------------------------------------*/ 	                    
						nC9L:= 1
						cC9LPath := cC9KPath+"/remunPerApur[" + CVALTOCHAR(nC9L) + "]"									
						While oDados:XPathHasNode(cC9LPath)

							oModelC9L := oModel:GetModel( 'MODEL_C9L' )
							oModel:GetModel( 'MODEL_C9L' ):LVALID	:= .T.
											
							If nC9L > 1
								oModel:GetModel( 'MODEL_C9L' ):AddLine()
		    				EndIf
							
							if oDados:XPathHasNode(	cC9LPath + "/infoAgNocivo/grauExp" )
								oModel:LoadValue( "MODEL_C9L", "C9L_GRAEXP", FGetIdInt( "grauExp", "", cC9LPath + "/infoAgNocivo/grauExp",,,,@cInconMsg, @nSeqErrGrv))
							EndIf
						
							if oDados:XPathHasNode(	cC9LPath + "/indSimples" )
								oModel:LoadValue( "MODEL_C9L", "C9L_INDCON", FTafGetVal( cC9LPath + "/indSimples", "C", .F., @aIncons, .F. ) )
							EndIF
							
							//Rodrigo Aguilar - 23/05/2017
							//Se existir a TAG sei que se trata de um trabalhador autonomo, sendo assim faço o seek
							//na tabela de trabalhador autonomo, para manter a integridade entre as tabelas PAI e FILHO
							//no cadastro 
							if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/infoComplem") .and. ;
								oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/cpfTrab") 
								nC9L_TRABAL := FGetIdInt("cpfTrab","","/eSocial/evtRemun/ideTrabalhador/cpfTrab")
							
							//Rodrigo Aguilar - 23/05/2017
							//Caso não seja um trabalhador autonomo faço o seek no trabalhador com a matricula para
							//preencher a tabela																			
							elseif oDados:XPathHasNode(	cC9LPath + "/matricula" )
							   	cMatricC9L := FTafGetVal( cC9LPath + "/matricula", "C", .F., @aIncons, .F. )			  		
								nC9L_TRABAL := FGetIdInt( "matricula", "", cMatricC9L, , .F.,,@cInconMsg, @nSeqErrGrv) 								
							
							else
								nC9L_TRABAL := ' '
							EndIf
							
							
							oModel:LoadValue("MODEL_C9L", "C9L_TRABAL", nC9L_TRABAL )
							
							/*------------------------------------------
				   	 			C9M - Itens da Remuneração Trab.
							--------------------------------------------*/										
							nC9M:= 1
							cC9MPath := cC9LPath+"/itensRemun[" + CVALTOCHAR(nC9M) + "]"							
							While oDados:XPathHasNode(cC9MPath)
	
								oModelC9M := oModel:GetModel( 'MODEL_C9M' )
								oModel:GetModel( 'MODEL_C9M' ):LVALID	:= .T.
								
								If nC9M > 1
									oModel:GetModel( 'MODEL_C9M' ):AddLine()
			    				EndIf			
								
								if oDados:XPathHasNode(	cC9MPath + "/codRubr")
									oModel:LoadValue( "MODEL_C9M", "C9M_CODRUB"	, FGetIdInt( "codRubr", "", cC9MPath + "/codRubr",,,,@cInconMsg, @nSeqErrGrv)) 												
								EndIf
								
								if oDados:XPathHasNode(	cC9MPath + "/qtdRubr")
									oModel:LoadValue( "MODEL_C9M", "C9M_QTDRUB"	, FTafGetVal( cC9MPath + "/qtdRubr", "N", .F., @aIncons, .F. ) )
								EndIf
	
								if oDados:XPathHasNode(	cC9MPath + "/fatorRubr")
									oModel:LoadValue( "MODEL_C9M", "C9M_FATORR"	, FTafGetVal( cC9MPath + "/fatorRubr", "N", .F., @aIncons, .F. ) )
								EndIf
																
								if oDados:XPathHasNode( cC9MPath + "/vrUnit"	)
									oModel:LoadValue( "MODEL_C9M", "C9M_VLRUNT"	, FTafGetVal( cC9MPath + "/vrUnit", "N", .F., @aIncons, .F. ) )
								EndIf
								
								if oDados:XPathHasNode( cC9MPath + "/vrRubr")	
									oModel:LoadValue( "MODEL_C9M", "C9M_VLRRUB"	, FTafGetVal( cC9MPath + "/vrRubr", "N", .F., @aIncons, .F. ) )
								EndIf
								
								nC9M++
								cC9MPath := cC9LPath+"/itensRemun[" + CVALTOCHAR(nC9M) + "]"
							EndDo
							
							/*-----------------------------------------
				   	 			  Informações de Planos de Saudade 
				   	 				   T6Y - Valores Pagos
							------------------------------------------*/						
							nT6Y:= 1
							cT6YPath := cC9LPath+"/infoSaudeColet/detOper[" + CVALTOCHAR(nT6Y) + "]"
							While oDados:XPathHasNode(cT6YPath)											
	
								oModelT6Y := oModel:GetModel( 'MODEL_T6Y' )	
								oModel:GetModel( 'MODEL_T6Y' ):LVALID	:= .T.
								
								If nT6Y > 1
									oModel:GetModel( 'MODEL_T6Y' ):AddLine()
			    				EndIf			
								
								if oDados:XPathHasNode( cT6YPath + "/cnpjOper")
									oModel:LoadValue( "MODEL_T6Y", "T6Y_CNPJOP",  FTafGetVal( cT6YPath + "/cnpjOper"   , "C", .F.		, @aIncons, .F. )) 												
								EndIf
								
								if oDados:XPathHasNode( cT6YPath + "/regANS" )
									oModel:LoadValue( "MODEL_T6Y", "T6Y_REGANS"	, FTafGetVal( cT6YPath + "/regANS"  , "C", .F.	, @aIncons, .F. ) )
								EndIf
								
								if oDados:XPathHasNode( cT6YPath + "/vrPgTit")
									oModel:LoadValue( "MODEL_T6Y", "T6Y_VLPGTI"	, FTafGetVal( cT6YPath + "/vrPgTit" , "N", .F.	, @aIncons, .F. ) )
								EndIF
								
								oModel:LoadValue( "MODEL_T6Y", "T6Y_NOMEVE"	, "S1200" )
								
								
								/*----------------------------------------
				   	 				 T6Z - Informações dos dependentes
								------------------------------------------*/							
								nT6Z:= 1
								cT6ZPath := cT6YPath+"/detPlano[" + CVALTOCHAR(nT6Z) + "]"										
								While oDados:XPathHasNode(cT6ZPath)
	
									oModelT6Z := oModel:GetModel( 'MODEL_T6Z' )
									oModel:GetModel( 'MODEL_T6Z' ):LVALID	:= .T.
										
									If nT6Z > 1
										oModel:GetModel( 'MODEL_T6Z' ):AddLine()
				    				EndIf			
									
				    				cSequen := StrZero(nT6Z,3)
				    				oModel:LoadValue( "MODEL_T6Z", "T6Z_SEQUEN", cSequen )
									if oDados:XPathHasNode( cT6ZPath + "/cpfDep" )
										oModel:LoadValue( "MODEL_T6Z", "T6Z_CPFDEP"	, FTafGetVal( cT6ZPath + "/cpfDep"   , "C", .F.		, @aIncons, .F. ) )												
									EndIf
	
									if oDados:XPathHasNode( cT6ZPath + "/nmDep" )
										oModel:LoadValue( "MODEL_T6Z", "T6Z_NOMDEP"	, FTafGetVal( cT6ZPath + "/nmDep"   , "C", .F.		, @aIncons, .F. ) )												
									EndIf
									
									if oDados:XPathHasNode( cT6ZPath + "/dtNascto" )
										oModel:LoadValue( "MODEL_T6Z", "T6Z_DTNDEP"	, FTafGetVal( cT6ZPath + "/dtNascto"   , "D", .F.		, @aIncons, .F. ) )												
									EndIf
									
									if oDados:XPathHasNode( 	cT6ZPath + "/vlrPgDep")
										oModel:LoadValue( "MODEL_T6Z", "T6Z_VPGDEP"	, FTafGetVal( cT6ZPath + "/vlrPgDep"   , "N", .F.		, @aIncons, .F. ) )
									EndIf
									
									oModel:LoadValue( "MODEL_T6Z", "T6Z_NOMEVE"	, "S1200" )
									
									
									nT6Z++
									cT6ZPath := cT6YPath+"/detPlano[" + CVALTOCHAR(nT6Z) + "]"
								EndDo
													
				                nT6Y++
								cT6YPath := cC9LPath+"/infoSaudeColet/detOper[" + CVALTOCHAR(nT6Y) + "]"
							EndDo
							nC9L++
							cC9LPath := cC9KPath + "/remunPerApur[" + CVALTOCHAR(nC9L) + "]"
						EndDo
						
		             	nC9K++
						cC9KPath := cT14Path + "/infoPerApur/ideEstabLot[" + CVALTOCHAR(nC9K) + "]"
					EndDo
						
					/*-----------------------------------------
			 		   Informações de Periodo de Apur Anterior
			 				C9N - Informações do Acordo
					------------------------------------------*/				
		   		    nC9N := 1
					cC9NPath := cT14Path + "/infoPerAnt/ideADC[" + CVALTOCHAR(nC9N) + "]"
					While oDados:XPathHasNode(cC9NPath)  
						
						oModelC9N := oModel:GetModel( 'MODEL_C9N' )
						oModel:GetModel( 'MODEL_C9N' ):LVALID	:= .T.
																										
						If nC9N > 1
							oModel:GetModel( 'MODEL_C9N' ):AddLine()
		   				EndIf
				       
				       if oDados:XPathHasNode( cC9NPath + "/dtAcConv")
							oModel:LoadValue( "MODEL_C9N", "C9N_DTACOR"	, FTafGetVal( cC9NPath + "/dtAcConv", "D", .F., @aIncons, .F. ) )
						EndIf
							
						if oDados:XPathHasNode( cC9NPath + "/tpAcConv")
							oModel:LoadValue( "MODEL_C9N", "C9N_TPACOR"	, FTafGetVal( cC9NPath + "/tpAcConv", "C", .F., @aIncons, .F. ) )
						EndIf
	
						if oDados:XPathHasNode( cC9NPath + "/dtEfAcConv")
							oModel:LoadValue( "MODEL_C9N", "C9N_DTEFAC"	, FTafGetVal( cC9NPath + "/dtEfAcConv", "D", .F., @aIncons, .F. ) )
						EndIf
						
						if oDados:XPathHasNode( cC9NPath + "/dsc")
							oModel:LoadValue( "MODEL_C9N", "C9N_DSC"	, FTafGetVal( cC9NPath + "/dsc", "M", .F., @aIncons, .F. ) )
						EndIf		
												
						nC9O:= 1
						cC9OPath := cC9NPath  + "/idePeriodo[" + CVALTOCHAR(nC9O) + "]"
						While oDados:XPathHasNode(cC9OPath)												

							oModelC9O := oModel:GetModel( 'MODEL_C9O' )
							oModel:GetModel( 'MODEL_C9O' ):LVALID	:= .T.
							        	
							If nC9O > 1
								oModel:GetModel( 'MODEL_C9O' ):AddLine()
		    				EndIf
				            
		    				if oDados:XPathHasNode( cC9OPath + "/perRef" )
					            If At("-", FTafGetVal( cC9OPath + "/perRef", "C", .F., @aIncons, .F. )) > 0
					            	oModel:LoadValue( "MODEL_C9O", "C9O_PERREF"	,StrTran( FTafGetVal( cC9OPath + "/perRef", "C", .F., @aIncons, .F. ), "-", "" ) )
					            Else
									oModel:LoadValue( "MODEL_C9O", "C9O_PERREF"	,FTafGetVal( cC9OPath + "/perRef", "C", .F., @aIncons, .F. ) )		
								EndIf
							 EndIf
							
							/*------------------------------------------
				   	 			C9P - Informações do Estab./Lotac.
							--------------------------------------------*/						
			                nC9P:= 1
							cC9PPath := cC9OPath + "/ideEstabLot[" + CVALTOCHAR(nC9P) + "]									
							While oDados:XPathHasNode(cC9PPath)

								oModelC9P := oModel:GetModel( 'MODEL_C9P' )
								oModel:GetModel( 'MODEL_C9P' ):LVALID	:= .T.
													
								If nC9P > 1
									oModel:GetModel( 'MODEL_C9P' ):AddLine()
			    				EndIf			
								
								if oDados:XPathHasNode( cC9PPath + "/tpInsc" ) .or. oDados:XPathHasNode(cC9PPath + "/nrInsc" )
									oModel:LoadValue( "MODEL_C9P", "C9P_ESTABE", FGetIdInt( "tpInsc", "nrInsc", cC9PPath + "/tpInsc" , cC9PPath + "/nrInsc" ,,,@cInconMsg, @nSeqErrGrv))
								EndIf
								
								if oDados:XPathHasNode( cC9PPath + "/codLotacao" )
									oModel:LoadValue( "MODEL_C9P", "C9P_LOTACA", FGetIdInt( "codLotacao", "", cC9PPath + "/codLotacao",,,,@cInconMsg, @nSeqErrGrv) )
								EndIf
								
								/*------------------------------------------
				   	 				C9Q - Informações da Remuneração
								--------------------------------------------*/							
								nC9Q:= 1
								cC9QPath := cC9PPath+ "/remunPerAnt[" + CVALTOCHAR(nC9Q) + "]"											     
								While oDados:XPathHasNode(cC9QPath)

									oModelC9Q := oModel:GetModel( 'MODEL_C9Q' )
									oModel:GetModel( 'MODEL_C9Q' ):LVALID	:= .T.
							    									
								  	If nC9Q > 1
								  		oModel:GetModel( 'MODEL_C9Q' ):AddLine()
								  	EndIf				
					              
								  	if oDados:XPathHasNode(	cC9QPath + "/infoAgNocivo/grauExp" )							
										oModel:LoadValue( "MODEL_C9Q", "C9Q_GRAEXP"	, FGetIdInt( "grauExp", "", cC9QPath + "/infoAgNocivo/grauExp",,,,@cInconMsg, @nSeqErrGrv))
									EndIf
									
									if oDados:XPathHasNode(	cC9QPath + "/indSimples" )
										oModel:LoadValue( "MODEL_C9Q", "C9Q_INDCON" , FTafGetVal( cC9QPath + "/indSimples", "C", .F., @aIncons, .F. ) )				
									EndIf
									
									//VERIFICA DE QUAL LUGAR PEGAR O ID DO TRABALHADOR
									if oDados:XPathHasNode( cC9QPath + "/matricula" )	            
									    cMatricC9Q := FTafGetVal( cC9QPath + "/matricula", "C", .F., @aIncons, .F. )			  				
										nC9Q_TRABAL := FGetIdInt( "matricula", "", cMatricC9Q, , .F.,,@cInconMsg, @nSeqErrGrv) 					
										oModel:LoadValue( "MODEL_C9Q", "C9Q_TRABAL", nC9Q_TRABAL )
									EndIf
									
									/*------------------------------------
				   	 					 C9R - Itens da Remuneração
									--------------------------------------*/
									nC9R:= 1
									cC9RPath := cC9QPath + "/itensRemun[" + CVALTOCHAR(nC9R) + "]"							    																												        
									While oDados:XPathHasNode(cC9RPath) 				

										oModelC9R := oModel:GetModel( 'MODEL_C9R' )
										oModel:GetModel( 'MODEL_C9R' ):LVALID	:= .T.
														        	
										If nC9R > 1
											oModel:GetModel( 'MODEL_C9R' ):AddLine()
					    				EndIf			
											
										if oDados:XPathHasNode( cC9RPath + "/codRubr" )
											oModel:LoadValue( "MODEL_C9R", "C9R_CODRUB"	, FGetIdInt( "codRubr", "", cC9RPath + "/codRubr",,,,@cInconMsg, @nSeqErrGrv))							
										EndIf 
										
										if oDados:XPathHasNode( cC9RPath + "/qtdRubr" )
											oModel:LoadValue( "MODEL_C9R", "C9R_QTDRUB"	, FTafGetVal( cC9RPath + "/qtdRubr", "N", .F., @aIncons, .F. ) )					
										EndIf
										
										if oDados:XPathHasNode(	cC9RPath + "/fatorRubr")
											oModel:LoadValue( "MODEL_C9R", "C9R_FATORR"	, FTafGetVal( cC9RPath + "/fatorRubr", "N", .F., @aIncons, .F. ) )
										EndIf
										
										if oDados:XPathHasNode( cC9RPath + "/vrUnit" )
											oModel:LoadValue( "MODEL_C9R", "C9R_VLRUNT"	, FTafGetVal( cC9RPath + "/vrUnit", "N", .F., @aIncons, .F. ) )					
										EndIf 
																				
										if oDados:XPathHasNode( cC9RPath + "/vrRubr" )
											oModel:LoadValue( "MODEL_C9R", "C9R_VLRRUB"	, FTafGetVal( cC9RPath + "/vrRubr", "N", .F., @aIncons, .F. ) )					
										EndIf
																
						             	nC9R++
										cC9RPath := cC9QPath + "/itensRemun[" + CVALTOCHAR(nC9R) + "]"
									EndDo																																
					              nC9Q++
									cC9QPath := cC9PPath+ "/remunPerAnt[" + CVALTOCHAR(nC9Q) + "]"
								EndDo				
				    
				                nC9P++
								cC9PPath := cC9OPath+"/ideEstabLot[" + CVALTOCHAR(nC9P) + "]"
							EndDo
		 
			                nC9O++
							cC9OPath := cC9NPath + "/idePeriodo[" + CVALTOCHAR(nC9O) + "]"
						EndDo
		              nC9N++
						cC9NPath := cT14Path + "/infoPerAnt/ideADC[" + CVALTOCHAR(nC9N) + "]"
					
					EndDo
								
					nT14++
					cT14Path := "/eSocial/evtRemun/dmDev[" + CVALTOCHAR(nT14) + "]"
			   EndDo
				
			   /*-----------------------------------------	 		
		 			CRN - Informações de Processos Judic.
			   ------------------------------------------*/
	           nCRN := 1
	           cCRNPath := "/eSocial/evtRemun/ideTrabalhador/procJudTrab[" + CVALTOCHAR(nCRN) + "]"
							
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
						oModel:GetModel('MODEL_CRN'):AddLine()
	   				EndIf  
					
					If oDados:XPathHasNode(cCRNPath + "/tpTrib" )
						oModel:LoadValue("MODEL_CRN", "CRN_TPTRIB", FTafGetVal( cCRNPath + "/tpTrib", "C", .F., @aIncons, .F. ) )				
					EndIf
					
					If oDados:XPathHasNode(cCRNPath + "/nrProcJud" )
						cIdProc := FGetIdInt( "nrProcJ", ,cCRNPath + "/nrProcJud",,,,@cInconMsg, @nSeqErrGrv)
						oModel:LoadValue("MODEL_CRN", "CRN_IDPROC", cIdProc )	
												
					EndIf
					
					If !Empty(cIdProc)
						If oDados:XPathHasNode(cCRNPath + "/codSusp" )
							oModel:LoadValue("MODEL_CRN", "CRN_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal( cCRNPath + "/codSusp", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
						EndIf
					EndIf
					
					nCRN++
					cCRNPath := "/eSocial/evtRemun/ideTrabalhador/procJudTrab[" + CVALTOCHAR(nCRN) + "]"
				EndDo 
				
				/*--------------------------------	 		
		 			T6W - Multiplos Vinculos
				---------------------------------*/                    			                                                                                                                
				nT6W := 1				
				cT6WPath := "/eSocial/evtRemun/ideTrabalhador/infoMV/remunOutrEmpr[" + CVALTOCHAR(nT6W) + "]"
				If nOpc == 4 .And. oDados:XPathHasNode( cT6WPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_T6W' ):Length()
						oModel:GetModel( 'MODEL_T6W' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_T6W' ):DeleteLine()	
					Next nJ
				EndIf
	                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o XML parseado para gravar as novas informacoes no GRID³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nT6W := 1
				While oDados:XPathHasNode(cT6WPath)
										
					oModel:GetModel( 'MODEL_T6W' ):LVALID	:= .T.					
	
					If nOpc == 4 .Or. nT6W > 1
						oModel:GetModel( 'MODEL_T6W' ):AddLine()
	   				EndIf     
	    			
	    			if oDados:XPathHasNode( cT6WPath + "/tpInsc" )
						oModel:LoadValue( "MODEL_T6W", "T6W_TPINSC"	, FTafGetVal( cT6WPath + "/tpInsc","C", .F., @aIncons, .F. ) )					
					EndIf
					
					if oDados:XPathHasNode( cT6WPath + "/nrInsc" )
						oModel:LoadValue( "MODEL_T6W", "T6W_NRINSC"	, FTafGetVal( cT6WPath + "/nrInsc","C", .F., @aIncons, .F. ) )									
					EndIf
					
					If oDados:XPathHasNode( cT6WPath + "/codCateg" )
				 		oModel:LoadValue( "MODEL_T6W", "T6W_CODCAT" , FGetIdInt( "codCateg", "",  cT6WPath + "/codCateg",,,,@cInconMsg, @nSeqErrGrv)) 				 					
				 	EndIf
					
					if oDados:XPathHasNode( cT6WPath + "/vlrRemunOE" )
						oModel:LoadValue( "MODEL_T6W", "T6W_VLREMU"	, FTafGetVal( cT6WPath + "/vlrRemunOE","N", .F., @aIncons, .F. ) )									
					EndIf
	              
	             	oModel:LoadValue( "MODEL_T6W", "T6W_NOMEVE"	, "S1200" )									
	                 
					nT6W++
					cT6WPath := "/eSocial/evtRemun/ideTrabalhador/infoMV/remunOutrEmpr[" + CVALTOCHAR(nT6W) + "]"
				EndDo		
							
			EndIf
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(cInconMsg)			
				If TafFormCommit( oModel )
					Aadd(aIncons, "ERRO19")
				Else
					lRet := .T.
				EndIf	 
			Else			
				Aadd(aIncons, cInconMsg)		
			EndIf		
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
EndIf
      
Return { lRet, aIncons }               

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF250Rul           

Regras para gravacao das informacoes do registro S-1200 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Vitor Siqueira
@since 08/01/2016
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF250Rul(cInconMsg, nSeqErrGrv )
Local aRull    := {}    
Local cPeriodo := FTafGetVal("/eSocial/evtRemun/ideEvento/perApur", "C", .F.,, .F. )

if oDados:XPathHasNode("/eSocial/evtRemun/ideEvento/perApur")
	If At("-", cPeriodo) > 0
		Aadd( aRull, {"C91_PERAPU", StrTran(cPeriodo, "-", "" ) ,"C",.T.} )	
	Else
		Aadd( aRull, {"C91_PERAPU", cPeriodo ,"C", .T.} )		
	EndIf     
EndIf 

aInfComp := {}

if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/infoComplem/nmTrab")	
	aadd( aInfComp, { 'C9V_NOME', FTafGetVal( "/eSocial/evtRemun/ideTrabalhador/infoComplem/nmTrab","C", .F., , .F.) } )
EndIf
if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/infoComplem/dtNascto")
	aadd( aInfComp, { 'C9V_DTNASC', FTafGetVal( "/eSocial/evtRemun/ideTrabalhador/infoComplem/dtNascto","D", .F., , .F.) } )
endif

if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/nisTrab")
	aadd( aInfComp, { 'C9V_NIS', FTafGetVal( "/eSocial/evtRemun/ideTrabalhador/nisTrab","C", .F., , .F.) } )
endif
			   
if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/cpfTrab")
	Aadd( aRull, {"C91_TRABAL", FGetIdInt( "cpfTrab", "", "/eSocial/evtRemun/ideTrabalhador/cpfTrab",,,aInfComp,@cInconMsg, @nSeqErrGrv), "C", .T. } )
endif

if oDados:XPathHasNode("/eSocial/evtRemun/ideEvento/indApuracao")
	Aadd( aRull, {"C91_INDAPU", "/eSocial/evtRemun/ideEvento/indApuracao","C",.F.} ) 	 	    
EndIf

if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/infoMV/indMV")
	Aadd( aRull, {"C91_INDMVI", "/eSocial/evtRemun/ideTrabalhador/infoMV/indMV", "C", .F. } )         
EndIf

if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/infoComplem/codCBO")
	aAdd( aRull, { "C91_CODCBO", FGetIdInt( "codCBO", , "/eSocial/evtRemun/ideTrabalhador/infoComplem/codCBO",,,,@cInconMsg, @nSeqErrGrv ), "C", .T., 'C8V' } ) //codCBO      	
EndIf	

if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/infoComplem/natAtividade")
	Aadd( aRull, {"C91_NATATV", "/eSocial/evtRemun/ideTrabalhador/infoComplem/natAtividade","C",.F.} )    	
EndIf	

if oDados:XPathHasNode("/eSocial/evtRemun/ideTrabalhador/infoComplem/qtdDiasTrab")
	Aadd( aRull, {"C91_QTDTRB", "/eSocial/evtRemun/ideTrabalhador/infoComplem/qtdDiasTrab","C",.F.} )    	
EndIf	
	
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@author Vitor Siqueira
@since 11/01/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cChvRegAnt := ""
Local cEvento	 := ""
Local lRetorno	 := .T. 
Local lReturn    := .T.
Local nOperation := oModel:GetOperation()

Local nlI  			:= 0
Local nlY  			:= 0 
//Local nT3Y, nT3YAdd := 0
Local nC9O, nC9OAdd := 0
Local nC9Q, nC9QAdd := 0
Local nC9R, nC9RAdd := 0
//Local nCUT, nCUTAdd := 0
Local nT14, nT14Add := 0
Local nC9L, nC9LAdd := 0
Local nC9M, nC9MAdd := 0
Local nT6Y, nT6YAdd := 0
Local nT6Z, nT6ZAdd := 0
//Local nCUS, nCUSAdd := 0
Local nC9P, nC9PAdd := 0
Local nT6W, nT6WAdd := 0
Local nC9N, nC9NAdd := 0
Local nC9K, nC9KAdd := 0

Local aGrava     	:= {}
Local aGravaT14  	:= {}
Local aGravaC9L 	:= {}
Local aGravaC9M 	:= {}
Local aGravaT6Y  	:= {}
Local aGravaT6Z  	:= {}
Local aGravaC9O  	:= {}
Local aGravaC9Q  	:= {}
Local aGravaC9R  	:= {}
//Local aGravaT3Y  	:= {}
Local aGravaCRN  	:= {}
//Local aGravaCUS  	:= {}
Local aGravaCUT  	:= {}
Local aGravaT6W  	:= {}
Local aGravaC9K  	:= {}
Local aGravaC9N  	:= {}
Local aGravaC9P  	:= {}

Local oModelC91  	:= Nil
Local oModelT14  	:= Nil
Local oModelC9L  	:= Nil
Local oModelC9M  	:= Nil
Local oModelT6Y  	:= Nil
Local oModelT6Z  	:= Nil
//Local oModelT3Y  	:= Nil
Local oModelC9O  	:= Nil
Local oModelC9Q  	:= Nil
Local oModelC9R  	:= Nil
Local oModelCRN  	:= Nil
//Local oModelCUS  	:= Nil
//Local oModelCUT  	:= Nil
Local oModelT6W  	:= Nil
Local oModelC9K  	:= Nil
Local oModelC9N  	:= Nil
Local oModelC9P  	:= Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT

		oModel:LoadValue( 'MODEL_C91', 'C91_VERSAO', xFunGetVer() ) 
		oModel:LoadValue( "MODEL_C91", "C91_NOMEVE", "S1200" )
		
		If !oModel:GetModel( 'MODEL_T6W' ):IsEmpty() .And. !oModel:GetModel( "MODEL_T6W" ):IsDeleted()
			oModel:LoadValue( "MODEL_T6W", "T6W_NOMEVE", "S1200" )
		EndIf
		
		If !oModel:GetModel( 'MODEL_T6Y' ):IsEmpty() .And. !oModel:GetModel( "MODEL_T6Y" ):IsDeleted()
			oModel:LoadValue( "MODEL_T6Y", "T6Y_NOMEVE", "S1200" )
		EndIf
		
		If !oModel:GetModel( 'MODEL_T6Z' ):IsEmpty() .And. !oModel:GetModel( "MODEL_T6Z" ):IsDeleted()
			oModel:LoadValue( "MODEL_T6Z", "T6Z_NOMEVE", "S1200" )
		EndIf
		
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE 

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
		    If C91->C91_STATUS $ ( "4" ) 
						        
				oModelC91 := oModel:GetModel( 'MODEL_C91' )     
				oModelT6W := oModel:GetModel( 'MODEL_T6W' ) 
				oModelT14 := oModel:GetModel( 'MODEL_T14' )     
				oModelC9K := oModel:GetModel( 'MODEL_C9K' )     
				oModelC9L := oModel:GetModel( 'MODEL_C9L' )     
				oModelC9M := oModel:GetModel( 'MODEL_C9M' )  
				oModelT6Y := oModel:GetModel( 'MODEL_T6Y' )
				oModelT6Z := oModel:GetModel( 'MODEL_T6Z' )   						
				oModelC9N := oModel:GetModel( 'MODEL_C9N' )     						
				oModelC9O := oModel:GetModel( 'MODEL_C9O' )     									
				oModelC9P := oModel:GetModel( 'MODEL_C9P' )     						
				oModelC9Q := oModel:GetModel( 'MODEL_C9Q' )     						
				oModelC9R := oModel:GetModel( 'MODEL_C9R' )    				
				oModelCRN := oModel:GetModel( 'MODEL_CRN' )     						    						
   																				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt	 := oModelC91:GetValue( "C91_VERSAO" )				
				cProtocolo	 := oModelC91:GetValue( "C91_PROTUL" )
				cEvento 	 := oModelC91:GetValue( "C91_EVENTO" )
				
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
				
				//Posicionando no registro
				DBSelectArea("T14")
				DBSetOrder(1)
				/*------------------------------------------
					T14 - Informações do Recibo de Pag.
				--------------------------------------------*/
				If T14->(MsSeek(xFilial("T14")+C91->(C91_ID + C91_VERSAO) ) )
					
					For nT14 := 1 To oModel:GetModel( 'MODEL_T14' ):Length() 
						oModel:GetModel( 'MODEL_T14' ):GoLine(nT14)
						
						If !oModel:GetModel( 'MODEL_T14' ):IsDeleted()								
							aAdd (aGravaT14 ,{oModelT14:GetValue('T14_IDEDMD'),;
										      oModelT14:GetValue('T14_CODCAT')})
							
							
							/*------------------------------------------
								C9K - Informações do Estab/Lotação
							--------------------------------------------*/			  		
							For nC9K := 1 to oModel:GetModel( "MODEL_C9K" ):Length()
								oModel:GetModel( "MODEL_C9K" ):GoLine(nC9K)
								If !oModel:GetModel( 'MODEL_C9K' ):IsEmpty()	
									If !oModel:GetModel( "MODEL_C9K" ):IsDeleted()
										aAdd (aGravaC9K ,{oModelT14:GetValue('T14_IDEDMD'),;
														  oModelC9K:GetValue('C9K_ESTABE'),;
										 				  oModelC9K:GetValue('C9K_LOTACA'),;
										 				  oModelC9K:GetValue('C9K_QTDDIA')})
										  
										/*------------------------------------------
											C9L - Informações da Remuneração Trab.
										--------------------------------------------*/			  		
										For nC9L := 1 to oModel:GetModel( "MODEL_C9L" ):Length()
											oModel:GetModel( "MODEL_C9L" ):GoLine(nC9L)
											If !oModel:GetModel( 'MODEL_C9L' ):IsEmpty()	
												If !oModel:GetModel( "MODEL_C9L" ):IsDeleted()
													aAdd (aGravaC9L ,{oModelT14:GetValue('T14_IDEDMD')+oModelC9K:GetValue('C9K_ESTABE')+oModelC9K:GetValue('C9K_LOTACA'),;
																	  oModelC9L:GetValue('C9L_TRABAL'),;  
																	  oModelC9L:GetValue('C9L_GRAEXP'),; 
																	  oModelC9L:GetValue('C9L_INDCON')})  
													
													/*------------------------------------------
														   C9M - Itens da Remuneração Trab.
													--------------------------------------------*/
													For nC9M := 1 to oModel:GetModel( "MODEL_C9M" ):Length()
														oModel:GetModel( "MODEL_C9M" ):GoLine(nC9M)
														If !oModel:GetModel( 'MODEL_C9M' ):IsEmpty()	
															If !oModel:GetModel( "MODEL_C9M" ):IsDeleted()
																aAdd (aGravaC9M ,{oModelT14:GetValue('T14_IDEDMD')+oModelC9K:GetValue('C9K_ESTABE')+oModelC9K:GetValue('C9K_LOTACA')+oModelC9L:GetValue('C9L_TRABAL'),;
																				  oModelC9M:GetValue('C9M_CODRUB'),;
																				  oModelC9M:GetValue('C9M_QTDRUB'),;
																				  oModelC9M:GetValue('C9M_VLRUNT'),;
																				  oModelC9M:GetValue('C9M_VLRRUB')}) 
															EndIf
														EndIf
													Next //nC9M
													
													/*------------------------------------------
														 T6Y - Informações de Valores Pagos
													--------------------------------------------*/
													For nT6Y := 1 to oModel:GetModel( "MODEL_T6Y" ):Length()
														oModel:GetModel( "MODEL_T6Y" ):GoLine(nT6Y)
														If !oModel:GetModel( 'MODEL_T6Y' ):IsEmpty()	
															If !oModel:GetModel( "MODEL_T6Y" ):IsDeleted()
																aAdd (aGravaT6Y ,{oModelT14:GetValue('T14_IDEDMD')+oModelC9K:GetValue('C9K_ESTABE')+oModelC9K:GetValue('C9K_LOTACA')+oModelC9L:GetValue('C9L_TRABAL'),;
																				  oModelT6Y:GetValue('T6Y_CNPJOP'),;
																				  oModelT6Y:GetValue('T6Y_REGANS'),;
																				  oModelT6Y:GetValue('T6Y_VLPGTI')})
																
																/*------------------------------------------
																 	T6Z - Informações dos Dependentes
																--------------------------------------------*/				  
																For nT6Z := 1 to oModel:GetModel( "MODEL_T6Z" ):Length()
																	oModel:GetModel( "MODEL_T6Z" ):GoLine(nT6Z)
																	If !oModel:GetModel( 'MODEL_T6Z' ):IsEmpty()	
																		If !oModel:GetModel( "MODEL_T6Z" ):IsDeleted()
																			aAdd (aGravaT6Z ,{oModelT14:GetValue('T14_IDEDMD')+oModelC9K:GetValue('C9K_ESTABE')+oModelC9K:GetValue('C9K_LOTACA')+oModelC9L:GetValue('C9L_TRABAL')+oModelT6Y:GetValue('T6Y_CNPJOP'),;
																							  oModelT6Z:GetValue('T6Z_SEQUEN'),;
																							  oModelT6Z:GetValue('T6Z_CPFDEP'),;
																							  oModelT6Z:GetValue('T6Z_NOMDEP'),;
																							  oModelT6Z:GetValue('T6Z_DTNDEP'),;
																							  oModelT6Z:GetValue('T6Z_VPGDEP')}) 	  
																		EndIf
																	EndIf
																Next //nT6Z 						
															EndIf
														EndIf
													Next //nT6Y											
												EndIf
											EndIf
										Next //nC9L	
									EndIf
								EndIf	
							Next //nC9K
							
							//Posicionando no registro
							//DBSelectArea("T3Y")
							//DBSetOrder(1)
							/*------------------------------------------
								C9N - Informações de Acordo
							--------------------------------------------*/
							If C9N->(MsSeek(xFilial("C9N")+C91->(C91_ID + C91_VERSAO) ) )
								For nC9N := 1 To oModel:GetModel( 'MODEL_C9N' ):Length() 
									oModel:GetModel( 'MODEL_C9N' ):GoLine(nC9N)									
									If !oModel:GetModel( 'MODEL_C9N' ):IsDeleted()								
										aAdd (aGravaC9N ,{oModelC9N:GetValue('C9N_DTACOR')	,;
													  	  oModelC9N:GetValue('C9N_TPACOR') 	,;
													  	  oModelC9N:GetValue('C9N_DTEFAC')  ,;
													  	  oModelC9N:GetValue('C9N_DSC')})
													      
													/*------------------------------------
														C9O - Informações do Periodo
													-------------------------------------*/			  		
													For nC9O := 1 to oModel:GetModel( "MODEL_C9O" ):Length()
														oModel:GetModel( "MODEL_C9O" ):GoLine(nC9O)
														If !oModel:GetModel( 'MODEL_C9O' ):IsEmpty()	
															If !oModel:GetModel( "MODEL_C9O" ):IsDeleted()
																aAdd (aGravaC9O ,{AllTrim(oModelT14:GetValue('T14_IDEDMD'))+DtoC(oModelC9N:GetValue('C9N_DTACOR'))+oModelC9N:GetValue('C9N_TPACOR'),;
																				  oModelC9O:GetValue('C9O_PERREF')})
																
																/*------------------------------------
																  C9P - Informações do Estab/Lotação
																-------------------------------------*/			  		
																For nC9P := 1 to oModel:GetModel( "MODEL_C9P" ):Length()
																	oModel:GetModel( "MODEL_C9P" ):GoLine(nC9P)
																	If !oModel:GetModel( 'MODEL_C9P' ):IsEmpty()	
																		If !oModel:GetModel( 'MODEL_C9P' ):IsDeleted()								
																			aAdd (aGravaC9P ,{AllTrim(oModelT14:GetValue('T14_IDEDMD'))+Dtoc(oModelC9N:GetValue('C9N_DTACOR'))+oModelC9N:GetValue('C9N_TPACOR')+oModelC9O:GetValue('C9O_PERREF'),;
																							  oModelC9P:GetValue('C9P_ESTABE'),;
																							  oModelC9P:GetValue('C9P_LOTACA')})
																  
																			/*------------------------------------------
																				C9Q - Informações da Remuneração Trab.
																			--------------------------------------------*/			  		
																			For nC9Q := 1 to oModel:GetModel( "MODEL_C9Q" ):Length()
																				oModel:GetModel( "MODEL_C9Q" ):GoLine(nC9Q)
																				If !oModel:GetModel( 'MODEL_C9Q' ):IsEmpty()	
																					If !oModel:GetModel( "MODEL_C9Q" ):IsDeleted()
																						aAdd (aGravaC9Q ,{AllTrim(oModelT14:GetValue('T14_IDEDMD'))+Dtoc(oModelC9N:GetValue('C9N_DTACOR'))+oModelC9N:GetValue('C9N_TPACOR')+oModelC9O:GetValue('C9O_PERREF')+oModelC9P:GetValue('C9P_ESTABE')+oModelC9P:GetValue('C9P_LOTACA'),;
																										  oModelC9Q:GetValue('C9Q_TRABAL')	,; 
																										  oModelC9Q:GetValue('C9Q_GRAEXP')	,;  
																										  oModelC9Q:GetValue('C9Q_INDCON')  }) 
																			
																						/*------------------------------------------
																							   C9R - Itens da Remuneração Trab.
																						--------------------------------------------*/
																						For nC9R := 1 to oModel:GetModel( "MODEL_C9R" ):Length()
																							oModel:GetModel( "MODEL_C9R" ):GoLine(nC9R)
																							If !oModel:GetModel( 'MODEL_C9R' ):IsEmpty()	
																								If !oModel:GetModel( "MODEL_C9R" ):IsDeleted()
																									aAdd (aGravaC9R ,{AllTrim(oModelT14:GetValue('T14_IDEDMD'))+Dtoc(oModelC9N:GetValue('C9N_DTACOR'))+oModelC9N:GetValue('C9N_TPACOR')+oModelC9O:GetValue('C9O_PERREF')+oModelC9P:GetValue('C9P_ESTABE')+oModelC9P:GetValue('C9P_LOTACA')+oModelC9Q:GetValue('C9Q_TRABAL'),;
																													  oModelC9R:GetValue('C9R_CODRUB'),;
																													  oModelC9R:GetValue('C9R_QTDRUB'),;
																													  oModelC9R:GetValue('C9R_VLRUNT'),;  
																													  oModelC9R:GetValue('C9R_VLRRUB'),;
																													  oModelC9R:GetValue('C9R_FATORR')}) 
																								EndIf
																							EndIf
																						Next //nC9R
																					EndIf
																				EndIf
																			Next //nC9Q	
																		EndIf
																	EndIf
																Next //nC9P														
															EndIf
														EndIf
													Next //nC9O			
												//EndIf
											//EndIf
										//Next //nT3Y
									EndIf
								Next //nC9N
							EndIf
						EndIf
					Next //nT14
				EndIf		
									
				For nlI := 1 To oModel:GetModel( 'MODEL_CRN' ):Length() 
					oModel:GetModel( 'MODEL_CRN' ):GoLine(nlI)
					
					If !oModel:GetModel( 'MODEL_CRN' ):IsDeleted()								
						aAdd (aGravaCRN,{	oModelCRN:GetValue('CRN_TPTRIB')	,;
										 	oModelCRN:GetValue('CRN_IDPROC')	,;
										  	oModelCRN:GetValue('CRN_IDSUSP')	})
					EndIf					
				Next
				
				For nlI := 1 To oModel:GetModel( 'MODEL_T6W' ):Length() 
					oModel:GetModel( 'MODEL_T6W' ):GoLine(nlI)
					
					If !oModel:GetModel( 'MODEL_T6W' ):IsDeleted()								
						aAdd (aGravaT6W ,{	    oModelT6W:GetValue('T6W_TPINSC') ,;
										  		oModelT6W:GetValue('T6W_NRINSC') ,;
										  		oModelT6W:GetValue('T6W_CODCAT') ,;  
										  		oModelT6W:GetValue('T6W_VLREMU')	})    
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
			     
				For nlI := 1 To Len( aGravaT6W )
					If nlI > 1
						oModel:GetModel( 'MODEL_T6W' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_T6W", "T6W_TPINSC",	aGravaT6W[nlI][1] )
					oModel:LoadValue( "MODEL_T6W", "T6W_NRINSC",	aGravaT6W[nlI][2] )
					oModel:LoadValue( "MODEL_T6W", "T6W_CODCAT",	aGravaT6W[nlI][3] )
					oModel:LoadValue( "MODEL_T6W", "T6W_VLREMU",	aGravaT6W[nlI][4] )	
					oModel:LoadValue( "MODEL_T6W", "T6W_NOMEVE", "S1200")
				Next
				
				/*------------------------------------------
					T14 - Informações do Recibo de Pag.
				--------------------------------------------*/
				For nT14 := 1 to Len( aGravaT14 )
								
					oModel:GetModel( 'MODEL_T14' ):LVALID	:= .T.
					
					If nT14 > 1
						oModel:GetModel( "MODEL_T14" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_T14", "T14_IDEDMD", aGravaT14[nT14][1] )
					oModel:LoadValue( "MODEL_T14", "T14_CODCAT", aGravaT14[nT14][2] )
					
					/*------------------------------------------
					   C9K - Informações do Estab/Lotação
					--------------------------------------------*/
					nC9KAdd := 1	
					For nC9K := 1 to Len( aGravaC9K )		
						If  aGravaC9K[nC9K][1] == aGravaT14[nT14][1]
							oModel:GetModel( 'MODEL_C9K' ):LVALID := .T.
							
							If nC9KAdd > 1
								oModel:GetModel( "MODEL_C9K" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_C9K", "C9K_ESTABE", aGravaC9K[nC9K][2] )
							oModel:LoadValue( "MODEL_C9K", "C9K_LOTACA", aGravaC9K[nC9K][3] )
							oModel:LoadValue( "MODEL_C9K", "C9K_QTDDIA", aGravaC9K[nC9K][4] )
							/*------------------------------------------
							   C9L - Informações da Remuneração Trab.
							--------------------------------------------*/
							nC9LAdd := 1	
							For nC9L := 1 to Len( aGravaC9L )		
								If aGravaC9L[nC9L][1] == (aGravaT14[nT14][1]+aGravaC9K[nT14][2]+aGravaC9K[nT14][3])  
									oModel:GetModel( 'MODEL_C9L' ):LVALID := .T.
									
									If nC9LAdd > 1
										oModel:GetModel( "MODEL_C9L" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_C9L", "C9L_TRABAL", aGravaC9L[nC9L][2] )  
									oModel:LoadValue( "MODEL_C9L", "C9L_GRAEXP", aGravaC9L[nC9L][3] ) 
									oModel:LoadValue( "MODEL_C9L", "C9L_INDCON", aGravaC9L[nC9L][4] )
									
									/*------------------------------------------
									   	  C9M - Itens da Remuneração Trab.
									--------------------------------------------*/
									nC9MAdd := 1	
									For nC9M := 1 to Len( aGravaC9M )		
										If aGravaC9M[nC9M][1] == (aGravaT14[nT14][1]+aGravaC9K[nT14][2]+aGravaC9K[nT14][3]+aGravaC9L[nC9L][2])
											oModel:GetModel( 'MODEL_C9M' ):LVALID := .T.
											
											If nC9MAdd > 1
												oModel:GetModel( "MODEL_C9M" ):AddLine()
											EndIf
											
											oModel:LoadValue( "MODEL_C9M", "C9M_CODRUB",	aGravaC9M[nC9M][2] )
											oModel:LoadValue( "MODEL_C9M", "C9M_QTDRUB",	aGravaC9M[nC9M][3] )
											oModel:LoadValue( "MODEL_C9M", "C9M_VLRUNT",	aGravaC9M[nC9M][4] )
											oModel:LoadValue( "MODEL_C9M", "C9M_VLRRUB",	aGravaC9M[nC9M][5] )
											
											nC9MAdd++
											
										EndIf			
									Next //nC9M
									
									/*------------------------------------------
									   	  T6Y - Informações de Valores Pagos
									--------------------------------------------*/
									nT6YAdd := 1	
									For nT6Y := 1 to Len( aGravaT6Y )		
										If aGravaT6Y[nT6Y][1] == (aGravaT14[nT14][1]+aGravaC9K[nT14][2]+aGravaC9K[nT14][3]+aGravaC9L[nC9L][2])
											oModel:GetModel( 'MODEL_T6Y' ):LVALID := .T.
											
											If nT6YAdd > 1
												oModel:GetModel( "MODEL_T6Y" ):AddLine()
											EndIf
											
											oModel:LoadValue( "MODEL_T6Y", "T6Y_CNPJOP",	aGravaT6Y[nT6Y][2] )
											oModel:LoadValue( "MODEL_T6Y", "T6Y_REGANS",	aGravaT6Y[nT6Y][3] )
											oModel:LoadValue( "MODEL_T6Y", "T6Y_VLPGTI",	aGravaT6Y[nT6Y][4] )
											oModel:LoadValue( "MODEL_T6Y", "T6Y_NOMEVE", "S1200")
											
											/*------------------------------------------
											   	  T6Z - Informações dos Dependentes
											--------------------------------------------*/
											nT6ZAdd := 1	
											For nT6Z := 1 to Len( aGravaT6Z )		
												If aGravaT6Z[nT6Z][1] == (aGravaT14[nT14][1]+aGravaC9K[nT14][2]+aGravaC9K[nT14][3]+aGravaC9L[nC9L][2]+aGravaT6Y[nT6Y][2])  
													oModel:GetModel( 'MODEL_T6Z' ):LVALID := .T.
													
													If nT6ZAdd > 1
														oModel:GetModel( "MODEL_T6Z" ):AddLine()
													EndIf
													
													oModel:LoadValue( "MODEL_T6Z", "T6Z_SEQUEN",	aGravaT6Z[nT6Z][2] )
													oModel:LoadValue( "MODEL_T6Z", "T6Z_CPFDEP",	aGravaT6Z[nT6Z][3] )
													oModel:LoadValue( "MODEL_T6Z", "T6Z_NOMDEP",	aGravaT6Z[nT6Z][4] )
													oModel:LoadValue( "MODEL_T6Z", "T6Z_DTNDEP",	aGravaT6Z[nT6Z][5] )
													oModel:LoadValue( "MODEL_T6Z", "T6Z_VPGDEP",	aGravaT6Z[nT6Z][6] )
													oModel:LoadValue( "MODEL_T6Z", "T6Z_NOMEVE",	"S1200" )
													
													nT6ZAdd++		
												EndIf			
											Next //nT6Z													
											nT6YAdd++		
										EndIf			
									Next //nT6Y
									nC9LAdd++		
								EndIf			
							Next //nC9L
							nC9KAdd++		
						EndIf			
					Next //nC9K
					
					/*------------------------------------------
						C9N - Informações de Acordo
					--------------------------------------------*/
					For nC9N := 1 to Len( aGravaC9N )
									
						oModel:GetModel( 'MODEL_C9N' ):LVALID	:= .T.
						
						If nC9N > 1
							oModel:GetModel( "MODEL_C9N" ):AddLine()
						EndIf
						
						oModel:LoadValue( "MODEL_C9N", "C9N_DTACOR",	aGravaC9N[nC9N][1] )
						oModel:LoadValue( "MODEL_C9N", "C9N_TPACOR",	aGravaC9N[nC9N][2] )
						oModel:LoadValue( "MODEL_C9N", "C9N_DTEFAC",	aGravaC9N[nC9N][3] )
						oModel:LoadValue( "MODEL_C9N", "C9N_DSC",		aGravaC9N[nC9N][4] )
						
						nC9OAdd := 1	
						For nC9O := 1 to Len( aGravaC9O )		
							If  aGravaC9O[nC9O][1] == AllTrim(aGravaT14[nT14][1]) + (DtoC(aGravaC9N[nC9N][1]) + aGravaC9N[nC9N][2])
								oModel:GetModel( 'MODEL_C9O' ):LVALID := .T.
								
								If nC9OAdd > 1
									oModel:GetModel( "MODEL_C9O" ):AddLine()
								EndIf
								
								oModel:LoadValue( "MODEL_C9O", "C9O_PERREF", aGravaC9O[nC9O][2] )
						
								/*------------------------------------------
								   C9P - Informações do Estab/Lotação
								--------------------------------------------*/
								nC9PAdd := 1	
								For nC9P := 1 to Len( aGravaC9P )		
									If aGravaC9P[nC9P][1] == AllTrim(aGravaT14[nT14][1]) + (Dtoc(aGravaC9N[nC9N][1])+aGravaC9N[nC9N][2]+aGravaC9O[nC9O][2])
										oModel:GetModel( 'MODEL_C9P' ):LVALID := .T.
										
										If nC9PAdd > 1
											oModel:GetModel( "MODEL_C9P" ):AddLine()
										EndIf
										
										oModel:LoadValue( "MODEL_C9P", "C9P_ESTABE",	aGravaC9P[nC9P][2] )
										oModel:LoadValue( "MODEL_C9P", "C9P_LOTACA",	aGravaC9P[nC9P][3] )
										

										/*------------------------------------------
										   C9Q - Informações da Remuneração Trab.
										--------------------------------------------*/
										nC9QAdd := 1	
										For nC9Q := 1 to Len( aGravaC9Q )		
											If  aGravaC9Q[nC9Q][1] == AllTrim(aGravaT14[nT14][1]) + (Dtoc(aGravaC9N[nC9N][1])+aGravaC9N[nC9N][2]+aGravaC9O[nC9O][2]+aGravaC9P[nC9P][2]+aGravaC9P[nC9P][3])
												oModel:GetModel( 'MODEL_C9Q' ):LVALID := .T.
												
												If nC9QAdd > 1
													oModel:GetModel( "MODEL_C9Q" ):AddLine()
												EndIf
												
												oModel:LoadValue( "MODEL_C9Q", "C9Q_TRABAL",	aGravaC9Q[nC9Q][2] )
												oModel:LoadValue( "MODEL_C9Q", "C9Q_GRAEXP",	aGravaC9Q[nC9Q][3] )	
												oModel:LoadValue( "MODEL_C9Q", "C9Q_INDCON",    aGravaC9Q[nC9Q][4] )	
												
												/*------------------------------------------
												   	  C9R - Itens da Remuneração Trab.
												--------------------------------------------*/
												nC9RAdd := 1	
												For nC9R := 1 to Len( aGravaC9R )		
													If  aGravaC9R[nC9R][1] == AllTrim(aGravaT14[nT14][1]) + (Dtoc(aGravaC9N[nC9N][1])+aGravaC9N[nC9N][2]+aGravaC9O[nC9O][2]+aGravaC9P[nC9P][2]+aGravaC9P[nC9P][3]+aGravaC9Q[nC9Q][2])
														oModel:GetModel( 'MODEL_C9R' ):LVALID := .T.
														
														If nC9RAdd > 1
															oModel:GetModel( "MODEL_C9R" ):AddLine()
														EndIf
														
														oModel:LoadValue( "MODEL_C9R", "C9R_CODRUB",	aGravaC9R[nC9R][2] )
														oModel:LoadValue( "MODEL_C9R", "C9R_QTDRUB",	aGravaC9R[nC9R][3] )
														oModel:LoadValue( "MODEL_C9R", "C9R_VLRUNT",	aGravaC9R[nC9R][4] )
														oModel:LoadValue( "MODEL_C9R", "C9R_VLRRUB",	aGravaC9R[nC9R][5] )
														oModel:LoadValue( "MODEL_C9R", "C9R_FATORR",	aGravaC9R[nC9R][6] )
														
														nC9RAdd++
														
													EndIf			
												Next //nC9R
												nC9QAdd++		
											EndIf			
										Next //nC9Q
									EndIf			
								Next //nC9P
								nC9OAdd++
							EndIf			
						Next //nC9O
					Next //nC9N		
				Next //nT14
				
				

				For nlI := 1 To Len( aGravaCRN )
					If nlI > 1
						oModel:GetModel( 'MODEL_CRN' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CRN", "CRN_TPTRIB" ,	aGravaCRN[nlI][1] )
					oModel:LoadValue( "MODEL_CRN", "CRN_IDPROC" ,	aGravaCRN[nlI][2] )
					oModel:LoadValue( "MODEL_CRN", "CRN_IDSUSP" ,	aGravaCRN[nlI][3] )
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
				oModel:LoadValue( 'MODEL_C91', 'C91_EVENTO', "A" )
				
				FwFormCommit( oModel )
				TAFAltStat( 'C91', " " )
				
			ElseIf C91->C91_STATUS == ( "2" )
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Elseif C91->C91_STATUS == ( "6" )
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno := .F.
			Elseif C91->C91_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
				lRetorno:= .F.
			Else
				oModel:LoadValue( "MODEL_C91", "C91_NOMEVE", "S1200" )
				If !oModel:GetModel( 'MODEL_T6W' ):IsEmpty() .And. !oModel:GetModel( "MODEL_T6W" ):IsDeleted()
					oModel:LoadValue( "MODEL_T6W", "T6W_NOMEVE", "S1200" )
				EndIf
				
				If !oModel:GetModel( 'MODEL_T6Y' ):IsEmpty() .And. !oModel:GetModel( "MODEL_T6Y" ):IsDeleted()
					oModel:LoadValue( "MODEL_T6Y", "T6Y_NOMEVE", "S1200" )
				EndIf
				
				If !oModel:GetModel( 'MODEL_T6Z' ):IsEmpty() .And. !oModel:GetModel( "MODEL_T6Z" ):IsDeleted()
					oModel:LoadValue( "MODEL_T6Z", "T6Z_NOMEVE", "S1200" )
				EndIf			
				FwFormCommit( oModel )
				TAFAltStat( 'C91', " " )  
			EndIf							
		EndIf	
		
	ElseIf nOperation == MODEL_OPERATION_DELETE 
	
		cChvRegAnt := C91->(C91_ID + C91_VERANT)              
											
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'C91', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If C91->C91_EVENTO == "A" .Or. C91->C91_EVENTO == "E"
					TAFRastro( 'C91', 1, cChvRegAnt, .T. )
				EndIf
			EndIf
		Else
			oModel:DeActivate()
			oModel:SetOperation( 5 ) 	
			oModel:Activate()
			FwFormCommit( oModel )
		EndIf
		
	EndIf
		    			
End Transaction 

If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
	TAFMsgDel(oModel,.T.)
EndIf

Return ( lRetorno ) 
//-------------------------------------------------------------------
/*/{Protheus.doc} Taf250Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Vitor Siqueira
@since 08/01/2016
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf250Vld(cAlias,nRecno,nOpc,lJob)


Local aLogErro   := {} 
Local aDadosUtil := {}

Local cChave     	:= ""
Local cCPF      	:= ""
Local cTpRubrica	:= ""
Local cMultRubr		:= ""
Local cClassTrib	:= ""
Local cC9KTpInsc	:= ""
Local cC9LCodCat	:= ""
Local cC9MIdTabRub  := ""
Local cC9QCodCat    := ""
Local cC9MIdNat     := ""
Local cC9MCodNat    := ""
Local cC9MIdCP   	:= ""									 
Local cC9MCodCP 	:= ""
Local cC9MIdIR  	:= ""
Local cC9MCodIR  	:= ""
Local cC9PTpInsc 	:= ""
Local cC9QMatric 	:= ""
Local cC9RIdNat 	:= ""
Local cC9RCodNat 	:= ""
Local cC9RIdCP 		:= ""
Local cC9RCodCP 	:= ""
Local cC9RIdIR 		:= ""
Local cC9RCodIR 	:= ""
Local cDtAcordo     := ""
Local cDtApur	    := ""
Local cDtPerApur	:= ""
Local cDtIniC1E		:= ""
Local cIdTerm		:= ""
Local cTpLot		:= ""
Local cC9MIndTrb	:= ""
Local dDtIni		:= ctod('//')
Local dDtFim		:= ctod('//')
Local dDtQua		:= ctod('//')
Local dDataApur		:= ctod('//')
Local nRubVenc		:= 0
Local nRubDesc		:= 0
Local nProvento		:= 0
Local nDesconto		:= 0
Local lCat701OK		:= .F.
Local lRubNat9219	:= .F.
               
Default lJob   	:= .F. 
     
//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C91->( Recno() )
If (C91->C91_STATUS) $ " 1"
	
	//Pega algumas informações da C1E para utilização na validação
	DbSelectArea('C1E')
	C1E->(DBSetOrder(3))
	If C1E->( MsSeek ( xFilial("C1E") + SM0->M0_CODFIL))   	 				
		cClassTrib := POSICIONE("C8D",1, xFilial("C8D")+C1E->C1E_CLAFIS,"C8D_CODIGO")
		cMultRubr  := C1E->C1E_MTBRUB
		cDtIniC1E  := C1E->C1E_DTINI
	EndIf
	
	dbSelectArea("C9V")
	dbSetOrder(2)
	C9V->(MsSeek(xFilial("C9V")+C91->C91_TRABAL+"1"))
	
	// ----------------------------------------------------------
	// 				REGRA_EXISTE_INFO_EMPREGADOR 
	// ----------------------------------------------------------
	If !Empty(C91->C91_PERAPU)
		If Len(Alltrim(C91->C91_PERAPU)) == 6 //CONSIDERAR MES/ANO
			cDtPerApur	 :=  Substr(C91->C91_PERAPU,5,2) + Substr(C91->C91_PERAPU,1,4)
			 		
		ElseIf Len(Alltrim(C91->C91_PERAPU)) == 4 //CONSIDERAR ANO
			cDtPerApur	 := Substr(cDtIniC1E,1,2) + Alltrim(C91->C91_PERAPU) // PEGA O MESMO MES DT INICIO DO COMPLEM. EMPRESA
		EndIf		
	EndIf
	
	aAdd(aDadosUtil, {xFunDtPer(cDtPerApur,.T.), , C91->C91_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "C91")
    
    
    // ----------------------------------------------------------
	// 				REGRA_COMPATIB_REGIME_PREV 
	// ----------------------------------------------------------
	aDadosUtil := {} 
	aAdd(aDadosUtil, {C91->C91_TRABAL}) 
    xVldRegra("C9V","REGRA_COMPATIB_REGIME_PREV",@aLogErro, aDadosUtil, "C91")
    
    
    // ---------------------------------------------------------------------
	// 				REGRA_RUBRICA_COMPATIVEL_DECTERCEIRO
	// ---------------------------------------------------------------------
	C8R->(DBSetOrder(1))
	C8U->(DBSetOrder(1))

	If C91->C91_INDAPU == "2" 
	
		C9M->(DBSetOrder(1))
		If C9M->(MsSeek(xFilial("C9M")+C91->C91_ID+C91->C91_VERSAO))
			Do While !("C9M")->(Eof()) .And. C91->C91_ID+C91->C91_VERSAO == C9M->C9M_ID+C9M->C9M_VERSAO						
				If C8R->(MsSeek(xFilial("C8R")+C9M->C9M_CODRUB)) 		                   
					If C8T->(MsSeek(xFilial("C8T")+C8R->C8R_CINTPS)) 							
						If !(C8T->C8T_CODIGO $ "00|12|22|32|92|94")
							aAdd(aLogErro,{"C8T_CODIGO", "000202", "C91", nRecno })	//STR0202 - Para {indApuracao} = [2] (décimo terceiro salário), são permitidas apenas as rubricas cujo {codIncCP} da tabela de RUBRICAS seja = [00, 12, 22, 32, 92, 94] e cujo {codIncIRRF} seja = [12, 32, 42, 47, 52, 57, 62, 64, 71, 77, 92].					
						EndIf
					Else
						 aAdd(aLogErro,{"C8T_CODIGO", "000202", "C91", nRecno })	//STR0202 - Para {indApuracao} = [2] (décimo terceiro salário), são permitidas apenas as rubricas cujo {codIncCP} da tabela de RUBRICAS seja = [00, 12, 22, 32, 92, 94] e cujo {codIncIRRF} seja = [12, 32, 42, 47, 52, 57, 62, 64, 71, 77, 92].						
					EndIf						
					If C8U->(MsSeek(xFilial("C8U")+C8R->C8R_CINTIR)) 							
						If !(C8U->C8U_CODIGO $ "12|32|42|47|52|57|62|64|71|77|92")
							aAdd(aLogErro,{"C8U_CODIGO", "000202", "C91", nRecno })	//STR0202 - Para {indApuracao} = [2] (décimo terceiro salário), são permitidas apenas as rubricas cujo {codIncCP} da tabela de RUBRICAS seja = [00, 12, 22, 32, 92, 94] e cujo {codIncIRRF} seja = [12, 32, 42, 47, 52, 57, 62, 64, 71, 77, 92]. 														
						EndIf
					Else
						aAdd(aLogErro,{"C8U_CODIGO", "000202", "C91", nRecno })	//STR0202 - Para {indApuracao} = [2] (décimo terceiro salário), são permitidas apenas as rubricas cujo {codIncCP} da tabela de RUBRICAS seja = [00, 12, 22, 32, 92, 94] e cujo {codIncIRRF} seja = [12, 32, 42, 47, 52, 57, 62, 64, 71, 77, 92].
					EndIf													    	
		    	EndIf			      												    	     			
			C9M->(dbSkip())
			EndDo			
	   	EndIf
	   	
		C9R->(DBSetOrder(1))
		If C9R->(MsSeek(xFilial("C9R")+C91->C91_ID+C91->C91_VERSAO))		
			Do While !("C9R")->(Eof ()) .And. C91->C91_ID+C91->C91_VERSAO == C9R->C9R_ID+C9R->C9R_VERSAO			       	    
				If C8R->(MsSeek(xFilial("C8R")+C9R->C9R_CODRUB))                    
					If C8T->(MsSeek(xFilial("C8T")+C8R->C8R_CINTPS)) 							
						If !(C8T->C8T_CODIGO $ "00|12|22|32|92|94")
							AADD(aLogErro,{"C8T_CODIGO", "000202", "C91", nRecno  }) //STR0202 - Para {indApuracao} = [2] (décimo terceiro salário), são permitidas apenas as rubricas cujo {codIncCP} da tabela de RUBRICAS seja = [00, 12, 22, 32, 92, 94] e cujo {codIncIRRF} seja = [12, 32, 42, 47, 52, 57, 62, 64, 71, 77, 92].	 							
						EndIf
					Else
						AADD(aLogErro,{"C8T_CODIGO", "000202", "C91", nRecno  }) //STR0202 - Para {indApuracao} = [2] (décimo terceiro salário), são permitidas apenas as rubricas cujo {codIncCP} da tabela de RUBRICAS seja = [00, 12, 22, 32, 92, 94] e cujo {codIncIRRF} seja = [12, 32, 42, 47, 52, 57, 62, 64, 71, 77, 92].							
					EndIf						
					If C8U->(MsSeek(xFilial("C8U")+C8R->C8R_CINTIR)) 							
						If !(C8U->C8U_CODIGO $ "12|32|42|47|52|57|62|64|71|77|92")
							AADD(aLogErro,{"C8U_CODIGO", "000202", "C91", nRecno })	//STR0202 - Para {indApuracao} = [2] (décimo terceiro salário), são permitidas apenas as rubricas cujo {codIncCP} da tabela de RUBRICAS seja = [00, 12, 22, 32, 92, 94] e cujo {codIncIRRF} seja = [12, 32, 42, 47, 52, 57, 62, 64, 71, 77, 92]. 	 													
						EndIf
					Else
						AADD(aLogErro,{"C8U_CODIGO", "000202", "C91", nRecno })	//STR0202 - Para {indApuracao} = [2] (décimo terceiro salário), são permitidas apenas as rubricas cujo {codIncCP} da tabela de RUBRICAS seja = [00, 12, 22, 32, 92, 94] e cujo {codIncIRRF} seja = [12, 32, 42, 47, 52, 57, 62, 64, 71, 77, 92].
					EndIf
                EndIf
			C9R->(dbSkip())
			EndDo							
	   	EndIf	
	EndIf
	
	
	// ----------------------------------------------------------
	// 		 		REGRA_VALIDA_PERIODO_APURACAO 
	// ----------------------------------------------------------
	If Empty(C91->C91_PERAPU)
		AADD(aLogErro,{"C91_PERAPU","000010","C91", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If C91->C91_INDAPU == "1"
			If Substr(C91->C91_PERAPU,5,2) < "01" .Or. Substr(C91->C91_PERAPU,5,2) > "12" .Or. Len(AllTrim(C91->C91_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"C91_PERAPU","000318","C91", nRecno }) //STR0318 - "Informar o mês/ano (formato AAAA-MM) de referência das informações, se {indApuracao} for igual a [1], ou apenas o ano (formato AAAA), se {indApuracao} for igual a [2]"
			EndIf
		ElseIf C91->C91_INDAPU == "2"
			If Len(AllTrim(C91->C91_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"C91_PERAPU","000318","C91", nRecno }) //STR0318 - "Informar o mês/ano (formato AAAA-MM) de referência das informações, se {indApuracao} for igual a [1], ou apenas o ano (formato AAAA), se {indApuracao} for igual a [2]"			
			EndIf
		EndIf
	EndIf
	
	
	// ----------------------------------------------------------
	// 	 		  REGRA_BLOQUEIA_USO_CPF_EMPREGADOR 
	// ----------------------------------------------------------
    cCPF := C9V->C9V_CPF
	If !Empty(cCPF)	
		If !CGC(cCPF)
			AADD(aLogErro,{"C91_TRABAL","000790","C91", nRecno })//STR0790 - "O CPF do Trabalhador é inválido"	
		EndIf
		
		If AllTrim(SM0->M0_CGC) == AllTrim(cCPF)
			AADD(aLogErro,{"C91_TRABAL","000791","C91", nRecno })//STR0791 - "O CPF do Trabalhador é igual ao CPF do empregador"	
		EndIf
	Else
		AADD(aLogErro,{"C91_TRABAL","000010","C91", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf
	
	// ----------------------------------------------------------
	// 	 		  REGRA_TSV_ATIVO_NA_DTEVENTO 
	// ----------------------------------------------------------
	cDtPerApur := ""
	If C9V->C9V_NOMEVE == 'S2300' // Verifica se o trabalhador é sem vinculo
		
		cIdTerm  := POSICIONE("C9V",4, xFilial("C9V")+ C9V->C9V_CPF +"S2399" + "1","C9V_ID")
		//Posiciono novamente no registro principal do trabalhador
		C9V->(dbSetOrder(2))
		C9V->(MsSeek(xFilial("C9V")+C91->C91_TRABAL+"1"))
		
		If !Empty(cIdTerm) // Verifica se existe existe evento de termino para o trabalhador
			dDtIni = POSICIONE("CUU",1, xFilial("CUU")+C91->C91_TRABAL,"CUU_DTINCI")
			dDtFim = POSICIONE("CUU",1, xFilial("CUU")+cIdTerm,"CUU_DTERAV")
			dDtQua = POSICIONE("CUU",1, xFilial("CUU")+cIdTerm,"CUU_DTQUA")
			
			//Se existir data de quarentena cadastrada considerar ela como data de fim
			If !Empty(dDtQua)
				dDtFim := dDtQua
			EndIf
			
			//Formata a data de apuração para a validação
			If !Empty(C91->C91_PERAPU)
				If Len(Alltrim(C91->C91_PERAPU)) == 6 //CONSIDERAR MES/ANO
					cDtPerApur	 :=  Substr(Dtoc(dDtIni),1,2) + "/" + Substr(C91->C91_PERAPU,5,2) + "/" + Substr(C91->C91_PERAPU,1,4)
					 		
				ElseIf Len(Alltrim(C91->C91_PERAPU)) == 4 //CONSIDERAR ANO
					cDtPerApur	 := Substr(Dtoc(dDtIni),1,2) + "/" + Substr(Dtoc(dDtIni),4,2) + "/" + Alltrim(C91->C91_PERAPU) // PEGA O MESMO MES DT INICIO DO COMPLEM. EMPRESA
				EndIf		
			EndIf
			
			dDataApur := CTOD(cDtPerApur)
			
			If dDataApur < dDtIni .OR. dDataApur > dDtFim
				aAdd(aLogErro,{"C91_PERAPU","000813","C91", nRecno })//STR0813 - "A data do evento deve estar compreendida entre a data de início e de término indicadas nos eventos de 'Trabalhador Sem Vínculo'."
			EndIf
			
		EndIf
		
	EndIf
	
	// ----------------------------------------------------
	// 			VALIDAÇÃO IND APUR - C91
	// ----------------------------------------------------                           	   
	If Empty(C91->C91_INDAPU)
		AADD(aLogErro,{"C91_INDAPU","000010","C91", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf
	
	If !C91->C91_INDMVI $ "123"
		aAdd(aLogErro,{"C91_INDMVI","000006", "C91", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis."
	EndIf
	
	DbSelectArea("T6W")
	T6W->( DbSetOrder( 1 ) )	                            
	If T6W->( MsSeek ( xFilial("T6W")+C91->(C91_ID+C91_VERSAO)))    				
		While !T6W->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(T6W->(T6W_ID+T6W_VERSAO))
		
			If !T6W->T6W_TPINSC  $ "12"
				aAdd(aLogErro,{"T6W_TPINSC","000006", "C91", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis."
			EndIf
		
			If !CGC(T6W->T6W_NRINSC,,.F.)
				aAdd(aLogErro,{"T6W_NRINSC","000005", "C91", nRecno }) //"CPF/CNPJ Inconsistente."
			Else
				// ----------------------------------------------------
				// 			VALIDAÇÃO NUM.INSCRIÇÃO - T6W 
				// ----------------------------------------------------

		    	If Alltrim(T6W->T6W_NRINSC) == Alltrim(SM0->M0_CGC)
					aAdd(aLogErro,{"T6W_NRINSC","000791", "C91", nRecno }) //STR0791 - "O número de inscrição do contribuinte é igual ao número de inscrição do empregador"
	   			EndIf
			EndIf
			
   			// ----------------------------------------------------
			// 		  VALIDAÇÃO VALOR DA REMUNERAÇÃO - T6W 
			// ----------------------------------------------------
			If !Empty(C91->C91_INDMVI)
		    	If C91->C91_INDMVI <> '3' .AND. T6W->T6W_VLREMU == 0
					aAdd(aLogErro,{"T6W_VLREMU","000803", "C91", nRecno }) //STR0803 - "Permite o valor igual a zero apenas se {indMV} do registro superior for igual a [3]. Nos demais casos o valor deve ser maior que zero."
	   			EndIf	
	   		EndIf
	   		
	   		//T6W_CODCAT
	   			   			   			
			T6W->(DbSkip())
		EndDo
 	EndIf
 	
 	/*---------------------------------------------------------------------------------------------------*/
	/*						    VALIDAÇÕES DAS INFORMAÇÕES DO PERIODO DE APURAÇÃO                        */
	/*---------------------------------------------------------------------------------------------------*/
 	
	// ----------------------------------------------------
	// 			VALIDAÇÃO VALOR REC. PAGTO - T14
	// ----------------------------------------------------  	
	DbSelectArea("T14")	
	T14->( DbSetOrder( 1 ) )	                            
	If T14->( MsSeek ( xFilial("T14")+C91->(C91_ID+C91_VERSAO)))					
		While !T14->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(T14->(T14_ID+T14_VERSAO))
			
			DbSelectArea("C9M")	
			C9M->( DbSetOrder( 1 ) )	                            
			If C9M->( MsSeek ( xFilial("C9M")+T14->(T14_ID+T14_VERSAO+T14_IDEDMD)))			
				While !C9M->(Eof()) .And. AllTrim(T14->(T14_ID+T14_VERSAO+T14_IDEDMD)) == AllTrim(C9M->(C9M_ID+C9M_VERSAO+C9M_RECIBO))
					
					cTpRubrica := POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_INDTRB") //1 - Vencimento /2 - Desconto									
					If cTpRubrica == '1'
						nRubVenc  += C9M->C9M_VLRRUB
					ElseIf cTpRubrica == '2' 
						nRubDesc  += C9M->C9M_VLRRUB
					EndIf

					C9M->(DbSkip())
				EndDo
				

				nRubVenc	:= 0
				nRubDesc	:= 0 																				
			EndIf
			
			T14->(DbSkip())
		EndDo		
	EndIf
	
	                            
	If T14->( MsSeek ( xFilial("T14")+C91->(C91_ID+C91_VERSAO)))   	 				
		While !T14->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(T14->(T14_ID+T14_VERSAO))								
			
			C9K->( DbSetOrder( 1 ) )
			If C9K->( MsSeek ( xFilial("C9K")+T14->(T14_ID+T14_VERSAO+T14_IDEDMD)))
				While !C9K->(Eof()) .And. AllTrim(C9K->(C9K_ID+C9K_VERSAO+C9K_RECIBO)) == AllTrim(T14->(T14_ID+T14_VERSAO+T14_IDEDMD))		
					
					cTpLot := GetADVFVal("C99", "C99_TPLOT", xFilial("C99") + C9K->C9K_LOTACA, 1, "")
					
					//Informação obrigatória se {codLotacao} possuir {tpLotacao} = [8, 9] (campo anterior). Se informado deve ser um número maior que zero.
					If GetADVFVal("C8F", "C8F_CODIGO", xFilial("C8F") + cTpLot, 1, "") $ "08|09"
						If !( Val(C9K->C9K_QTDDIA) > 0)
							aAdd(aLogErro,{"C9K_QTDDIA","000969", "C9K", nRecno }) //STR0969 - "Informação obrigatória se {codLotacao} possuir {tpLotacao} = [8, 9]. Se informado deve ser um número maior que zero"			
						EndIf
					EndIf
							
					// ----------------------------------------------------
					// 			VALIDAÇÃO TIPO INSC. - C9K
					// ----------------------------------------------------
					cC9KTpInsc := POSICIONE("C92",1, xFilial("C92")+C9K->C9K_ESTABE,"C92_TPINSC")			
					If cClassTrib $ '21|22' .AND. !cC9KTpInsc $ '3|4' 
						aAdd(aLogErro,{"C9K_ESTABE","000794", "C91", nRecno }) //STR0794 - "Se {classTrib} igual a [21,22], exceto empregador doméstico, deve ser igual [3,4]."											
					ElseIf !cClassTrib $ '21|22' .AND. !cC9KTpInsc $ '1|4'
						aAdd(aLogErro,{"C9K_ESTABE","000795", "C91", nRecno }) //STR0795 - "Se {classTrib} <> [21,22]) deve ser igual a [1,4]."				
					EndIf
													
					C9L->( DbSetOrder( 1 ) )	                            
					If C9L->( MsSeek ( xFilial("C9L")+C9K->(C9K_ID+C9K_VERSAO+C9K_RECIBO+C9K_ESTABE+C9K_LOTACA)))    				
						While !C9L->(Eof()) .And. AllTrim(C9K->(C9K_ID+C9K_VERSAO+C9K_RECIBO+C9K_ESTABE+C9K_LOTACA)) == AllTrim(C9L->(C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA))	 	                                                                	
														                    		                    
		                  // VERIFICA DE QUAL TABELA PEGAR O CODIGO DA CATEGORIA                    
		                 	If C9V->C9V_NOMEVE $ "S2100|S2200"
		                    	cC9LCodCat := POSICIONE("CUP",1, xFilial("CUP")+C9L->C9L_TRABAL,"CUP_CODCAT") 
							ElseIf C9V->C9V_NOMEVE == "S2300"
								cC9LCodCat := POSICIONE("CUU",1, xFilial("CUP")+C9L->C9L_TRABAL,"CUU_CATAV")
							EndIf
								                                 	
							cC9LCodCat := POSICIONE("C87",1, xFilial("C87")+cC9LCodCat,"C87_CODIGO")									
							
							If cC9LCodCat == '701'
								lCat701OK := .T.
							EndIf
							
							// ----------------------------------------------------
							// 			VALIDAÇÃO MATRICULA. - C9L
							// ----------------------------------------------------
							If Empty(C9V->C9V_MATRIC) .AND. cC9LCodCat $ "101|102|103|104|105|106|301|302|303|304|305|306|309"
								aAdd(aLogErro,{"C9L_TRABAL","000796", "C91", nRecno }) //STR0796 - "Informação obrigatória para trabalhadores das categorias "empregados" e "agentes públicos"."
							EndIf
							
							// ----------------------------------------------------
							// 	     VALIDAÇÃO INDIC. CONTRIB. SUBSTITUIDA - C9L
							// ----------------------------------------------------
							If Empty(C9L->C9L_INDCON) .AND. cClassTrib == '03'
								aAdd(aLogErro,{"C9L_INDCON","000797", "C91", nRecno }) //STR0797 - "Informação obrigatória no caso de {classTrib} = [3]."
							EndIf
																		
							nProvento := 0
							nDesconto := 0																									
							C9M->( DbSetOrder( 1 ) )	                            
							If C9M->( MsSeek ( xFilial("C9M")+C9L->(C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL)))
								While !C9M->(Eof()) .And. AllTrim(C9L->(C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA+C9L_TRABAL)) == AllTrim(C9M->(C9M_ID+C9M_VERSAO+C9M_RECIBO+C9M_ESTABE+C9M_LOTACA+C9M_TRABAL))
									
									 //Busca informações que seram utilizadas na validação
									 cC9MIdNat  := POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_NATRUB")
									 cC9MCodNat := POSICIONE("C89",1, xFilial("C89")+cC9MIdNat,"C89_CODIGO")
									 cC9MIdCP   := POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_CINTPS")									 
									 cC9MCodCP  := POSICIONE("C8T",1, xFilial("C8T")+cC9MIdCP,"C8T_CODIGO")
									 cC9MIdIR   := POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_CINTIR")
									 cC9MCodIR  := POSICIONE("C8U",1, xFilial("C8U")+cC9MIdIR,"C8U_CODIGO")
									 cC9MIndTrb := POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_INDTRB")
									 
									 If Alltrim(cC9MCodNat) == '9219'
									 	lRubNat9219 := .T.
									 EndIf
									 
									 If cC9MCodIR $ "31|32|34|35"
									 	If cC9MIndTrb $ "2|4"
									 		nDesconto += C9M->C9M_VLRRUB 
									 	ElseIf cC9MIndTrb $ "1|3"
									 		nProvento += C9M->C9M_VLRRUB
									 	EndIf
									 EndIf
									 
									 /*If cC9MCodIR $ '51|52|53|54|55'
									 		lCUSOK := .T.
									 EndIf*/
									 
									 // ----------------------------------------------------
									 // 	     VALIDAÇÃO COD. RUBRICA - C9M
									 // ----------------------------------------------------									 
									 If cC9MCodCP $ '23|24|61' .AND. !cC9LCodCat $ '301|303|305|410'
									 	aAdd(aLogErro,{"C9M_CODRUB","000798", "C91", nRecno }) //STR0798 - "O {codIncCP} da tabela de rubricas só pode indicar [23, 24, 61] se o trabalhador tiver como {codCateg} = [301, 303, 305, 410]."
									 EndIf
									 
									 // ----------------------------------------------------
									 // 	     VALIDAÇÃO ID TAB. RUBRICA - C9M
									 // ----------------------------------------------------
									 cC9MIdTabRub := POSICIONE("C8R",1, xFilial("C8R")+C9M->C9M_CODRUB,"C8R_IDTBRU")
									 If cMultRubr == '1' .AND. Empty(cC9MIdTabRub)
									 	aAdd(aLogErro,{"C9M_CODRUB","000799","C91", nRecno }) //STR0799 - "O preenchimento do ideTabRubr é exclusivo e obrigatório apenas quando {multTabRubricas} for igual a [S]."								 
									 EndIf
									 
									 /*Informar o código atribuído pelo empregador e que identifica a rubrica em sua folha de  pagamento.
									 Validação: O código informado deve existir na tabela S-1010 - Tabela de Rubricas, vigente no período indicado em {perApur}.
                                 Não pode ser utilizada rubrica:
									 a) cujo {codIncCP} em S-1010 seja igual a [23, 24, 61];
                                 b) cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 56, 57, 58, 81, 82, 83]. 
									 */
									 
									 // ----------------------------------------------------
									 // 	     VALIDAÇÃO VALOR TOTAL RUBRICA - C9M
									 // ----------------------------------------------------
									 If C9M->C9M_VLRRUB < 0
									 	aAdd(aLogErro,{"C9M_VLRRUB","000800","C91", nRecno }) //STR0800 - "O valor deve ser maior que zero."								 
									 EndIf
									 									 								 
									C9M->(DbSkip())
								EndDo
								
								//Para as rubricas cujo {codIncCP} = [31, 32, 34, 35], o somatório do valor das rubricas cujo ({tpRubr} = [2,4]) deverá ser maior ou igual ao somatório do valor das rubricas cujo ({tpRubr} = [1,3])
								If !(nDesconto >= nProvento) 
									aAdd(aLogErro,{"C9M_VLRRUB","000972","C91", nRecno }) //O somatório dos Vencimentos deve ser maior ou igual ao somatório dos Descontos
								EndIf
								
								 																
					    	EndIf
					    				    	
					    	T6Y->( DbSetOrder( 4 ) )	
					    	//T6Y_FILIAL+T6Y_TRABAL+T6Y_ID+T6Y_VERSAO+T6Y_RECIBO+T6Y_ESTABE+T6Y_LOTACA 
							If T6Y->( MsSeek ( xFilial("T6Y")+C9L->(C9L_TRABAL+C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA))) 
								
								//Só pode validar os campos do T6Y e T6Z se existir uma rubrica com natureza 9219
				    			If lRubNat9219
									While !T6Y->(Eof()) .And. AllTrim(C9L->(C9L_TRABAL+C9L_ID+C9L_VERSAO+C9L_RECIBO+C9L_ESTABE+C9L_LOTACA)) == AllTrim(T6Y->(T6Y_TRABAL+T6Y_ID+T6Y_VERSAO+T6Y_RECIBO+T6Y_ESTABE+T6Y_LOTACA))																														
										T6Z->( DbSetOrder( 3 ) )									                                      
										//T6Z_FILIAL+T6Z_TRABAL+T6Z_ID+T6Z_VERSAO+T6Z_RECIBO+T6Z_ESTABE+T6Z_LOTACA+T6Z_CNPJOP 
										If T6Z->( MsSeek ( xFilial("T6Z")+T6Y->(T6Y_TRABAL+T6Y_ID+T6Y_VERSAO+T6Y_RECIBO+T6Y_ESTABE+T6Y_LOTACA+T6Y_CNPJOP)))  
											While !T6Z->(Eof()) .And. AllTrim(T6Y->(T6Y_TRABAL+T6Y_ID+T6Y_VERSAO+T6Y_RECIBO+T6Y_ESTABE+T6Y_LOTACA+T6Y_CNPJOP)) == AllTrim(T6Z->(T6Z_TRABAL+T6Z_ID+T6Z_VERSAO+T6Z_RECIBO+T6Z_ESTABE+T6Z_LOTACA+T6Z_CNPJOP))											
												
												// ----------------------------------------------------
												// 	     VALIDAÇÃO CPF DEPENDENTE - T6Z
												// ----------------------------------------------------
												If Calc_Idade(dDataBase, T6Z->T6Z_DTNDEP) > 12
													
													If Empty(T6Z->T6Z_CPFDEP)
														aAdd(aLogErro,{"T6Z_CPFDEP","000801","C91", nRecno }) //STR0801 - "O preenchimento é obrigatório se for maior de dezoito anos."
													Else
														If !CGC(T6Z->T6Z_CPFDEP,,.F.)
															aAdd(aLogErro,{"T6Z_CPFDEP","000646","CMD",nRecno}) //"O CPF é inválido."
														Else 
															If 	xVldCPFDep("T6Z", T6Z->T6Z_CPFDEP, "1200" )
																Aadd( aLogErro, { "T6Z_CPFDEP", "000968", "CMD", nRecno } ) // STR0968 - Não pode haver mais de um dependente com o mesmo número do CPF.
															EndIf
														EndIf
													EndIf
													
												EndIf 			
																															
												T6Z->(DbSkip())				
											EndDo
										EndIf																																					
	
										T6Y->(DbSkip())
									EndDo
								Else
									
									// ---------------------------------------
									// 	       VALIDAÇÃO CNPJ - T6Y
									// ---------------------------------------
									If !Empty(T6Y->T6Y_CNPJOP)
										aAdd(aLogErro,{"T6Y_CNPJOP","000809","C91", nRecno }) //STR0805 - "Só preencher este campo se houver {codRubr} em {itensRemun}, cuja natureza de rubrica {natRubr} indicada = gual a [9219]."
									EndIf
									
									// ---------------------------------------
									// 	       VALIDAÇÃO REGANS - T6Y
									// ---------------------------------------
									If !Empty(T6Y->T6Y_REGANS)
										aAdd(aLogErro,{"T6Y_REGANS","000809","C91", nRecno }) //STR0805 - "Só preencher este campo se houver {codRubr} em {itensRemun}, cuja natureza de rubrica {natRubr} indicada = gual a [9219]."
									EndIf
									
									// ---------------------------------------
									// 	   VALIDAÇÃO VALOR TITULO - T6Y
									// ---------------------------------------
									If !Empty(T6Y->T6Y_VLPGTI)
										aAdd(aLogErro,{"T6Y_VLPGTI","000809","C91", nRecno }) //STR0805 - "Só preencher este campo se houver {codRubr} em {itensRemun}, cuja natureza de rubrica {natRubr} indicada = gual a [9219]."
									EndIf									
								EndIf
							EndIf											
							C9L->(DbSkip())
						EndDo
					EndIf	
					C9K->(DbSkip())
				EndDo
			EndIf		
			
			T14->(DbSkip())
		EndDo	
	EndIf
	                       	 			
 	/*---------------------------------------------------------------------------------------------------*/
	/*					VALIDAÇÕES DAS INFORMAÇÕES DO PERIODO DE APURAÇÃO ANTERIOR  		             */
	/*---------------------------------------------------------------------------------------------------*/
	
	nRubVenc	:= 0
	nRubDesc	:= 0
	lRubNat9219	:= .F.	
	C9N->( DbSetOrder( 1 ) )	                            
	If C9N->( MsSeek ( xFilial("C9N")+C91->(C91_ID+C91_VERSAO)))   						
		While !C9N->(Eof()) .And. AllTrim(C91->(C91_ID+C91_VERSAO)) == AllTrim(C9N->(C9N_ID+C9N_VERSAO))							
			
			// ----------------------------------------------------
			// 			VALIDAÇÃO DT. ACORDO - C9N
			// ----------------------------------------------------
			If !Empty(C9N->C9N_DTACOR)
				If Len(Alltrim(C91->C91_PERAPU)) == 6 //CONSIDERAR MES/ANO
					cDtAcordo     := '01/' + Substr(DTOS(C9N->C9N_DTACOR),5,2)   + '/' + Substr(DTOS(C9N->C9N_DTACOR),1,4) 
					cDtApur	      := '01/' + Substr(C91->C91_PERAPU,5,2) + "/" + Substr(C91->C91_PERAPU,1,4)
					 		
				ElseIf Len(Alltrim(C91->C91_PERAPU)) == 4 //CONSIDERAR ANO
					cDtAcordo     := '01/01/' + Substr(DTOS(C9N->C9N_DTACOR),1,4) 
					cDtApur	      := '01/01/' + Alltrim(C91->C91_PERAPU)
				EndIf
				
				If CTOD(cDtAcordo) <> CTOD(cDtApur)
					aAdd(aLogErro,{"C9N_DTACOR","000810", "C91", nRecno }) //STR0875 -  "Deve ser uma data compreendida no período de apuração informada em {perApur}."
				EndIf
			EndIf
			
			C9N->(Dbskip())
		EndDo
	EndIf 	
	
	C9N->( DbSetOrder( 1 ) )	                            
	If C9N->( MsSeek ( xFilial("C9N")+T14->(T14_ID+T14_VERSAO+T14_IDEDMD)))	   					
		While !C9N->(Eof()) .And. AllTrim(T14->(T14_ID+T14_VERSAO+T14_IDEDMD)) == AllTrim(C9N->(C9N_ID+C9N_VERSAO+C9N_RECIBO))
															
			C9O->( DbSetOrder( 1 ) )
			If C9O->( MsSeek ( xFilial("C9O")+C9N->(C9N_ID+C9N_VERSAO+C9N_RECIBO+DTOS(C9N_DTACOR)+C9N_TPACOR)))
				While !C9O->(Eof()) .And.  AllTrim(C9N->(C9N_ID+C9N_VERSAO+C9N_RECIBO+DTOS(C9N_DTACOR)+C9N_TPACOR)) == AllTrim(C9O->(C9O_ID+C9O_VERSAO+C9O_RECIBO+DTOS(C9O_DTACOR)+C9O_TPACOR))							
					
					// ----------------------------------------------------
					// 		    VALIDAÇÃO PERIODO COMPL. EMP. - C9O
					// ----------------------------------------------------
					If !Empty(C9O->C9O_PERREF)								
						If C91->C91_INDAPU == "1"
							If Substr(C9O->C9O_PERREF,5,2) < "01" .Or. Substr(C9O->C9O_PERREF,5,2) > "12" .Or. Len(AllTrim(C9O->C9O_PERREF)) <> 6 //Formato MMAAAA
								AADD(aLogErro,{"C9O_PERREF","000318","C91", nRecno }) //STR0318 - "Informar o mês/ano (formato AAAA-MM) de referência das informações, se {indApuracao} for igual a [1], ou apenas o ano (formato AAAA), se {indApuracao} for igual a [2]"
							EndIf
						ElseIf C91->C91_INDAPU == "2"
							If Len(AllTrim(C9O->C9O_PERREF)) <> 4 //Formato AAAA
								AADD(aLogErro,{"C9O_PERREF","000318","C91", nRecno }) //STR0318 - "Informar o mês/ano (formato AAAA-MM) de referência das informações, se {indApuracao} for igual a [1], ou apenas o ano (formato AAAA), se {indApuracao} for igual a [2]"			
							EndIf
						EndIf

						If Len(Alltrim(C91->C91_PERAPU)) == 6 //CONSIDERAR MES/ANO
							cDtAcordo     := '01/' + Substr(C9O->C9O_PERREF,5,2) + '/' + Substr(C9O->C9O_PERREF,1,4) 
							cDtApur	      := '01/' + Substr(C91->C91_PERAPU,5,2) + "/" + Substr(C91->C91_PERAPU,1,4)
							 		
						ElseIf Len(Alltrim(C91->C91_PERAPU)) == 4 //CONSIDERAR ANO
							cDtAcordo     := '01/01/' + Substr(C9O->C9O_PERREF,1,4) 
							cDtApur	      := '01/01/' + Alltrim(C91->C91_PERAPU)
						EndIf
						
						If CTOD(cDtAcordo) > CTOD(cDtApur)
							aAdd(aLogErro,{"C9O_PERREF","000810", "C91", nRecno }) //STR0810 - "Deve ser uma data igual ou anterior ao período de apuração, informado em {perApur}."
						EndIf
					EndIf
							
					C9P->( DbSetOrder( 1 ) )
					If C9P->( MsSeek ( xFilial("C9P")+C9O->(C9O_ID+C9O_VERSAO+C9O_RECIBO+DTOS(C9O_DTACOR)+C9O_TPACOR+C9O_PERREF)))
						While !C9P->(Eof()) .And. AllTrim(C9O->(C9O_ID+C9O_VERSAO+C9O_RECIBO+DTOS(C9O_DTACOR)+C9O_TPACOR+C9O_PERREF)) == AllTrim(C9P->(C9P_ID+C9P_VERSAO+C9P_RECIBO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF))
							
							
							// ----------------------------------------------------
							// 			VALIDAÇÃO TIPO INSC. - C9P
							// ----------------------------------------------------
							cC9PTpInsc := POSICIONE("C92",1, xFilial("C92")+C9P->C9P_ESTABE,"C92_TPINSC")			
							If cClassTrib $ '21|22' .AND. !cC9PTpInsc $ '3|4' 
								aAdd(aLogErro,{"C9P_ESTABE","000794", "C91", nRecno }) //STR0794 - "Se {classTrib} igual a [21,22], exceto empregador doméstico, deve ser igual [3,4]."											
							ElseIf !cClassTrib $ '21|22' .AND. !cC9PTpInsc $ '1|4'
								aAdd(aLogErro,{"C9P_ESTABE","000795", "C91", nRecno }) //STR0795 - "Se {classTrib} <> [21,22]) deve ser igual a [1,4]."				
							EndIf
							
							C9Q->( DbSetOrder( 1 ) )	                            
							If C9Q->( MsSeek ( xFilial("C9Q")+C9P->(C9P_ID+C9P_VERSAO+C9P_RECIBO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF+C9P_ESTABE+C9P_LOTACA)))    				
								While !C9Q->(Eof()) .And. AllTrim(C9P->(C9P_ID+C9P_VERSAO+C9P_RECIBO+DTOS(C9P_DTACOR)+C9P_TPACOR+C9P_PERREF+C9P_ESTABE+C9P_LOTACA)) == AllTrim(C9Q->(C9Q_ID+C9Q_VERSAO+C9Q_RECIBO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA))	 
                
				                 // VERIFICA DE QUAL TABELA PEGAR O CODIGO DA CATEGORIA                    
				                 If C9V->C9V_NOMEVE $ "S2100|S2200"
				                    	cC9QCodCat := POSICIONE("CUP",1, xFilial("CUP")+C9Q->C9Q_TRABAL,"CUP_CODCAT") 
									ElseIf C9V->C9V_NOMEVE == "S2300"
										cC9QCodCat := POSICIONE("CUU",1, xFilial("CUP")+C9Q->C9Q_TRABAL,"CUU_CATAV")
									EndIf
										                                	
									cC9QCodCat := POSICIONE("C87",1, xFilial("C87")+cC9QCodCat,"C87_CODIGO")									
									
									If cC9QCodCat == '701'
										lCat701OK := .T.
									EndIf
																				
									// ----------------------------------------------------
									// 	     VALIDAÇÃO INDIC. CONTRIB. SUBSTITUIDA - C9Q
									// ----------------------------------------------------
									If Empty(C9Q->C9Q_INDCON) .AND. cClassTrib == '03'
										aAdd(aLogErro,{"C9Q_INDCON","000797", "C91", nRecno }) //STR0797 - "Informação obrigatória no caso de {classTrib} = [3]."
									EndIf
				                    
                    		                    					
									C9R->( DbSetOrder( 1 ) )	                            
									If C9R->( MsSeek ( xFilial("C9R")+C9Q->(C9Q_ID+C9Q_VERSAO+C9Q_RECIBO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL)))
										While !C9R->(Eof()) .And. AllTrim(C9Q->(C9Q_ID+C9Q_VERSAO+C9Q_RECIBO+DTOS(C9Q_DTACOR)+C9Q_TPACOR+C9Q_PERREF+C9Q_ESTABE+C9Q_LOTACA+C9Q_TRABAL)) == AllTrim(C9R->(C9R_ID+C9R_VERSAO+C9R_RECIBO+DTOS(C9R_DTACOR)+C9R_TPACOR+C9R_PERREF+C9R_ESTABE+C9R_LOTACA+C9R_TRABAL))
											
											//Busca informações que seram utilizadas na validação
											cC9RIdNat  := POSICIONE("C8R",1, xFilial("C8R")+C9R->C9R_CODRUB,"C8R_NATRUB")
											cC9RCodNat := POSICIONE("C89",1, xFilial("C89")+cC9RIdNat,"C89_CODIGO")
											cC9RIdCP   := POSICIONE("C8R",1, xFilial("C8R")+C9R->C9R_CODRUB,"C8R_CINTPS")									 
											cC9RCodCP  := POSICIONE("C8T",1, xFilial("C8T")+cC9RIdCP,"C8T_CODIGO")
											cC9RIdIR   := POSICIONE("C8R",1, xFilial("C8R")+C9R->C9R_CODRUB,"C8R_CINTIR")
											cC9RCodIR  := POSICIONE("C8U",1, xFilial("C8U")+cC9RIdIR,"C8U_CODIGO")
											
											If Alltrim(cC9RCodNat) == '9219'
												lRubNat9219 := .T.
											EndIf

											// ----------------------------------------------------
											// 	     VALIDAÇÃO COD. RUBRICA - C9R
											// ----------------------------------------------------									 
											If cC9RCodCP $ '23|24|61' .AND. !cC9LCodCat $ '301|303|305|410'
												aAdd(aLogErro,{"C9R_CODRUB","000798", "C91", nRecno }) //STR0798 - "O {codIncCP} da tabela de rubricas só pode indicar [23, 24, 61] se o trabalhador tiver como {codCateg} = [301, 303, 305, 410]."
											EndIf
											 
											// ----------------------------------------------------
											// 	     VALIDAÇÃO ID TAB. RUBRICA - C9R
											// ----------------------------------------------------
											cC9RIdTabRub := POSICIONE("C8R",1, xFilial("C8R")+C9R->C9R_CODRUB,"C8R_IDTBRU")
											If cMultRubr == '1' .AND. Empty(cC9RIdTabRub)
												aAdd(aLogErro,{"C9R_CODRUB","000799","C91", nRecno }) //STR0799 - "O preenchimento do ideTabRubr é exclusivo e obrigatório apenas quando {multTabRubricas} for igual a [S]."								 
											EndIf
											 
											// ----------------------------------------------------
											// 	     VALIDAÇÃO VALOR TOTAL RUBRICA - C9R
											// ----------------------------------------------------
											If C9R->C9R_VLRRUB < 0
												aAdd(aLogErro,{"C9R_VLRRUB","000800","C91", nRecno }) //STR0800 - "O valor deve ser maior que zero."								 
											EndIf
																												
											C9R->(DbSkip())
										EndDo 																
							    	EndIf													
									C9Q->(DbSkip())
								EndDo
							EndIf	
							C9P->(DbSkip())
						EndDo
					EndIf
					C9O->(DbSkip())
				EndDo
			EndIf		
		C9N->(Dbskip())
		EndDo
	EndIf
	
	// ----------------------------------------------------
	// 			VALIDAÇÃO QTD DIAS TRABALHADOS - C91
	// ----------------------------------------------------                           	   
	If !Empty(C91->C91_QTDTRB)
		If cClassTrib == '22' .AND. lCat701OK 
			If Val(C91->C91_QTDTRB) < 1 .OR. Val(C91->C91_QTDTRB) > 31
				aAdd(aLogErro,{"C91_QTDTRB","000792", "C91", nRecno }) //STR0792 - "Deve preencher o campo com um número entre 1 e 31."
			EndIf
		Else
			aAdd(aLogErro,{"C91_QTDTRB","000804", "C91", nRecno }) //STR0804 - "O campo só pode ser preenchido se {classTrib} = [22] e exista remuneração exclusivamente na categoria [701]."
		EndIf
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

@author Vitor Siqueira
@since 08/01/2016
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

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 11/01/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )
Local cVerAnt    := ""
Local cProtocolo := ""
Local cVersao    := ""
Local cChvRegAnt := ""
Local cEvento	 := ""
Local cId		 := ""

Local nOperation    := oModel:GetOperation()
Local nlI  			:= 0
Local nlY  			:= 0 
//Local nT3Y, nT3YAdd := 0
Local nC9O, nC9OAdd := 0
Local nC9Q, nC9QAdd := 0
Local nC9R, nC9RAdd := 0
//Local nCUT, nCUTAdd := 0
Local nT14, nT14Add := 0
Local nC9L, nC9LAdd := 0
Local nC9M, nC9MAdd := 0
Local nT6Y, nT6YAdd := 0
Local nT6Z, nT6ZAdd := 0
//Local nCUS, nCUSAdd := 0
Local nC9P, nC9PAdd := 0
Local nT6W, nT6WAdd := 0
Local nC9N, nC9NAdd := 0
Local nC9K, nC9KAdd := 0

Local aGrava     	:= {}
Local aGravaT14  	:= {}
Local aGravaC9L 	:= {}
Local aGravaC9M 	:= {}
Local aGravaT6Y  	:= {}
Local aGravaT6Z  	:= {}
Local aGravaC9O  	:= {}
Local aGravaC9Q  	:= {}
Local aGravaC9R  	:= {}
Local aGravaT3Y  	:= {}
Local aGravaCRN  	:= {}
//Local aGravaCUS  	:= {}
//Local aGravaCUT  	:= {}
Local aGravaT6W  	:= {}
Local aGravaC9K  	:= {}
Local aGravaC9N  	:= {}
Local aGravaC9P  	:= {}

Local oModelC91  	:= Nil
Local oModelT14  	:= Nil
Local oModelC9L  	:= Nil
Local oModelC9M  	:= Nil
Local oModelT6Y  	:= Nil
Local oModelT6Z  	:= Nil
//Local oModelT3Y  	:= Nil
Local oModelC9O  	:= Nil
Local oModelC9Q  	:= Nil
Local oModelC9R  	:= Nil
Local oModelCRN  	:= Nil
//Local oModelCUS  	:= Nil
//Local oModelCUT  	:= Nil
Local oModelT6W  	:= Nil
Local oModelC9K  	:= Nil
Local oModelC9N  	:= Nil
Local oModelC9P  	:= Nil

Local lRetorno		:= .T.
Local LReturn   	:= .T.
Begin Transaction

	//Posiciona o item
	("C91")->( DBGoTo( nRecno ) )
	
	oModelC91 := oModel:GetModel( 'MODEL_C91' )     
	oModelT6W := oModel:GetModel( 'MODEL_T6W' ) 
	oModelT14 := oModel:GetModel( 'MODEL_T14' )     
	oModelC9K := oModel:GetModel( 'MODEL_C9K' )     
	oModelC9L := oModel:GetModel( 'MODEL_C9L' )     
	oModelC9M := oModel:GetModel( 'MODEL_C9M' )  
	oModelT6Y := oModel:GetModel( 'MODEL_T6Y' )
	oModelT6Z := oModel:GetModel( 'MODEL_T6Z' )   						
	oModelC9N := oModel:GetModel( 'MODEL_C9N' )     						
	oModelC9O := oModel:GetModel( 'MODEL_C9O' )     									
	oModelC9P := oModel:GetModel( 'MODEL_C9P' )     						
	oModelC9Q := oModel:GetModel( 'MODEL_C9Q' )     						
	oModelC9R := oModel:GetModel( 'MODEL_C9R' )    					
	oModelCRN := oModel:GetModel( 'MODEL_CRN' )     						    						
  																
							
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    := oModelC91:GetValue( "C91_VERSAO" )				
	cProtocolo		:= oModelC91:GetValue( "C91_PROTUL" )
	cEvento	 := oModelC91:GetValue( "C91_EVENTO" )
	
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
	
	//Posicionando no registro
	DBSelectArea("T14")
	DBSetOrder(1)
/*------------------------------------------
	T14 - Informações do Recibo de Pag.
--------------------------------------------*/
If T14->(MsSeek(xFilial("T14")+C91->(C91_ID + C91_VERSAO) ) )
	
	For nT14 := 1 To oModel:GetModel( 'MODEL_T14' ):Length() 
		oModel:GetModel( 'MODEL_T14' ):GoLine(nT14)
		
		If !oModel:GetModel( 'MODEL_T14' ):IsDeleted()								
			aAdd (aGravaT14 ,{oModelT14:GetValue('T14_IDEDMD'),;
						      oModelT14:GetValue('T14_CODCAT')})
			
			
			/*------------------------------------------
				C9K - Informações do Estab/Lotação
			--------------------------------------------*/			  		
			For nC9K := 1 to oModel:GetModel( "MODEL_C9K" ):Length()
				oModel:GetModel( "MODEL_C9K" ):GoLine(nC9K)
				If !oModel:GetModel( 'MODEL_C9K' ):IsEmpty()	
					If !oModel:GetModel( "MODEL_C9K" ):IsDeleted()
						aAdd (aGravaC9K ,{oModelT14:GetValue('T14_IDEDMD'),;
										  oModelC9K:GetValue('C9K_ESTABE'),;
						 				  oModelC9K:GetValue('C9K_LOTACA'),;
						 				  oModelC9K:GetValue('C9K_QTDDIA')})
						  
						/*------------------------------------------
							C9L - Informações da Remuneração Trab.
						--------------------------------------------*/			  		
						For nC9L := 1 to oModel:GetModel( "MODEL_C9L" ):Length()
							oModel:GetModel( "MODEL_C9L" ):GoLine(nC9L)
							If !oModel:GetModel( 'MODEL_C9L' ):IsEmpty()	
								If !oModel:GetModel( "MODEL_C9L" ):IsDeleted()
									aAdd (aGravaC9L ,{oModelT14:GetValue('T14_IDEDMD')+oModelC9K:GetValue('C9K_ESTABE')+oModelC9K:GetValue('C9K_LOTACA'),;
													  oModelC9L:GetValue('C9L_TRABAL'),;  
													  oModelC9L:GetValue('C9L_GRAEXP'),; 
													  oModelC9L:GetValue('C9L_INDCON')})  
									
									/*------------------------------------------
										   C9M - Itens da Remuneração Trab.
									--------------------------------------------*/
									For nC9M := 1 to oModel:GetModel( "MODEL_C9M" ):Length()
										oModel:GetModel( "MODEL_C9M" ):GoLine(nC9M)
										If !oModel:GetModel( 'MODEL_C9M' ):IsEmpty()	
											If !oModel:GetModel( "MODEL_C9M" ):IsDeleted()
												aAdd (aGravaC9M ,{oModelT14:GetValue('T14_IDEDMD')+oModelC9K:GetValue('C9K_ESTABE')+oModelC9K:GetValue('C9K_LOTACA')+oModelC9L:GetValue('C9L_TRABAL'),;
																  oModelC9M:GetValue('C9M_CODRUB'),;
																  oModelC9M:GetValue('C9M_QTDRUB'),;
																  oModelC9M:GetValue('C9M_VLRUNT'),;
																  oModelC9M:GetValue('C9M_VLRRUB')}) 
											EndIf
										EndIf
									Next //nC9M
									
									/*------------------------------------------
										 T6Y - Informações de Valores Pagos
									--------------------------------------------*/
									For nT6Y := 1 to oModel:GetModel( "MODEL_T6Y" ):Length()
										oModel:GetModel( "MODEL_T6Y" ):GoLine(nT6Y)
										If !oModel:GetModel( 'MODEL_T6Y' ):IsEmpty()	
											If !oModel:GetModel( "MODEL_T6Y" ):IsDeleted()
												aAdd (aGravaT6Y ,{oModelT14:GetValue('T14_IDEDMD')+oModelC9K:GetValue('C9K_ESTABE')+oModelC9K:GetValue('C9K_LOTACA')+oModelC9L:GetValue('C9L_TRABAL'),;
																  oModelT6Y:GetValue('T6Y_CNPJOP'),;
																  oModelT6Y:GetValue('T6Y_REGANS'),;
																  oModelT6Y:GetValue('T6Y_VLPGTI')})
												
												/*------------------------------------------
												 	T6Z - Informações dos Dependentes
												--------------------------------------------*/				  
												For nT6Z := 1 to oModel:GetModel( "MODEL_T6Z" ):Length()
													oModel:GetModel( "MODEL_T6Z" ):GoLine(nT6Z)
													If !oModel:GetModel( 'MODEL_T6Z' ):IsEmpty()	
														If !oModel:GetModel( "MODEL_T6Z" ):IsDeleted()
															aAdd (aGravaT6Z ,{oModelT14:GetValue('T14_IDEDMD')+oModelC9K:GetValue('C9K_ESTABE')+oModelC9K:GetValue('C9K_LOTACA')+oModelC9L:GetValue('C9L_TRABAL')+oModelT6Y:GetValue('T6Y_CNPJOP'),;
																			  oModelT6Z:GetValue('T6Z_SEQUEN'),;
																			  oModelT6Z:GetValue('T6Z_CPFDEP'),;
																			  oModelT6Z:GetValue('T6Z_NOMDEP'),;
																			  oModelT6Z:GetValue('T6Z_DTNDEP'),;
																			  oModelT6Z:GetValue('T6Z_VPGDEP')}) 	  
														EndIf
													EndIf
												Next //nT6Z 						
											EndIf
										EndIf
									Next //nT6Y											
								EndIf
							EndIf
						Next //nC9L	
					EndIf
				EndIf	
			Next //nC9K
			
			//Posicionando no registro
			//DBSelectArea("T3Y")
			//DBSetOrder(1)
			/*------------------------------------------
				C9N - Informações de Acordo
			--------------------------------------------*/
			If C9N->(MsSeek(xFilial("C9N")+C91->(C91_ID + C91_VERSAO) ) )
				For nC9N := 1 To oModel:GetModel( 'MODEL_C9N' ):Length() 
					oModel:GetModel( 'MODEL_C9N' ):GoLine(nC9N)									
					If !oModel:GetModel( 'MODEL_C9N' ):IsDeleted()								
						aAdd (aGravaC9N ,{oModelC9N:GetValue('C9N_DTACOR')	,;
									  	  oModelC9N:GetValue('C9N_TPACOR') 	,;
									  	  oModelC9N:GetValue('C9N_DTEFAC')  ,;
									  	  oModelC9N:GetValue('C9N_DSC')})
									      
									/*------------------------------------
										C9O - Informações do Periodo
									-------------------------------------*/			  		
									For nC9O := 1 to oModel:GetModel( "MODEL_C9O" ):Length()
										oModel:GetModel( "MODEL_C9O" ):GoLine(nC9O)
										If !oModel:GetModel( 'MODEL_C9O' ):IsEmpty()	
											If !oModel:GetModel( "MODEL_C9O" ):IsDeleted()
												aAdd (aGravaC9O ,{AllTrim(oModelT14:GetValue('T14_IDEDMD'))+DtoC(oModelC9N:GetValue('C9N_DTACOR'))+oModelC9N:GetValue('C9N_TPACOR'),;
																  oModelC9O:GetValue('C9O_PERREF')})
												
												/*------------------------------------
												  C9P - Informações do Estab/Lotação
												-------------------------------------*/			  		
												For nC9P := 1 to oModel:GetModel( "MODEL_C9P" ):Length()
													oModel:GetModel( "MODEL_C9P" ):GoLine(nC9P)
													If !oModel:GetModel( 'MODEL_C9P' ):IsEmpty()	
														If !oModel:GetModel( 'MODEL_C9P' ):IsDeleted()								
															aAdd (aGravaC9P ,{AllTrim(oModelT14:GetValue('T14_IDEDMD'))+Dtoc(oModelC9N:GetValue('C9N_DTACOR'))+oModelC9N:GetValue('C9N_TPACOR')+oModelC9O:GetValue('C9O_PERREF'),;
																			  oModelC9P:GetValue('C9P_ESTABE'),;
																			  oModelC9P:GetValue('C9P_LOTACA')})
												  
															/*------------------------------------------
																C9Q - Informações da Remuneração Trab.
															--------------------------------------------*/			  		
															For nC9Q := 1 to oModel:GetModel( "MODEL_C9Q" ):Length()
																oModel:GetModel( "MODEL_C9Q" ):GoLine(nC9Q)
																If !oModel:GetModel( 'MODEL_C9Q' ):IsEmpty()	
																	If !oModel:GetModel( "MODEL_C9Q" ):IsDeleted()
																		aAdd (aGravaC9Q ,{AllTrim(oModelT14:GetValue('T14_IDEDMD'))+Dtoc(oModelC9N:GetValue('C9N_DTACOR'))+oModelC9N:GetValue('C9N_TPACOR')+oModelC9O:GetValue('C9O_PERREF')+oModelC9P:GetValue('C9P_ESTABE')+oModelC9P:GetValue('C9P_LOTACA'),;
																						  oModelC9Q:GetValue('C9Q_TRABAL')	,; 
																						  oModelC9Q:GetValue('C9Q_GRAEXP')	,;  
																						  oModelC9Q:GetValue('C9Q_INDCON')  }) 
															
																		/*------------------------------------------
																			   C9R - Itens da Remuneração Trab.
																		--------------------------------------------*/
																		For nC9R := 1 to oModel:GetModel( "MODEL_C9R" ):Length()
																			oModel:GetModel( "MODEL_C9R" ):GoLine(nC9R)
																			If !oModel:GetModel( 'MODEL_C9R' ):IsEmpty()	
																				If !oModel:GetModel( "MODEL_C9R" ):IsDeleted()
																					aAdd (aGravaC9R ,{AllTrim(oModelT14:GetValue('T14_IDEDMD'))+Dtoc(oModelC9N:GetValue('C9N_DTACOR'))+oModelC9N:GetValue('C9N_TPACOR')+oModelC9O:GetValue('C9O_PERREF')+oModelC9P:GetValue('C9P_ESTABE')+oModelC9P:GetValue('C9P_LOTACA')+oModelC9Q:GetValue('C9Q_TRABAL'),;
																									  oModelC9R:GetValue('C9R_CODRUB'),;
																									  oModelC9R:GetValue('C9R_QTDRUB'),;
																									  oModelC9R:GetValue('C9R_VLRUNT'),;  
																									  oModelC9R:GetValue('C9R_VLRRUB'),;
																									  oModelC9R:GetValue('C9R_FATORR')}) 
																				EndIf
																			EndIf
																		Next //nC9R
																	EndIf
																EndIf
															Next //nC9Q	
														EndIf
													EndIf
												Next //nC9P														
											EndIf
										EndIf
									Next //nC9O			
								//EndIf
							//EndIf
						//Next //nT3Y
					EndIf
				Next //nC9N
			EndIf
		EndIf
	Next //nT14
EndIf		
					
For nlI := 1 To oModel:GetModel( 'MODEL_CRN' ):Length() 
	oModel:GetModel( 'MODEL_CRN' ):GoLine(nlI)
	
	If !oModel:GetModel( 'MODEL_CRN' ):IsDeleted()								
		aAdd (aGravaCRN,{	oModelCRN:GetValue('CRN_TPTRIB')	,;
						 	oModelCRN:GetValue('CRN_IDPROC')	,;
						  	oModelCRN:GetValue('CRN_IDSUSP')	})
	EndIf					
Next

For nlI := 1 To oModel:GetModel( 'MODEL_T6W' ):Length() 
	oModel:GetModel( 'MODEL_T6W' ):GoLine(nlI)
	
	If !oModel:GetModel( 'MODEL_T6W' ):IsDeleted()								
		aAdd (aGravaT6W ,{	    oModelT6W:GetValue('T6W_TPINSC') ,;
						  		oModelT6W:GetValue('T6W_NRINSC') ,;
						  		oModelT6W:GetValue('T6W_CODCAT') ,;  
						  		oModelT6W:GetValue('T6W_VLREMU')	})    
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
 
For nlI := 1 To Len( aGravaT6W )
	If nlI > 1
		oModel:GetModel( 'MODEL_T6W' ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T6W", "T6W_TPINSC",	aGravaT6W[nlI][1] )
	oModel:LoadValue( "MODEL_T6W", "T6W_NRINSC",	aGravaT6W[nlI][2] )
	oModel:LoadValue( "MODEL_T6W", "T6W_CODCAT",	aGravaT6W[nlI][3] )
	oModel:LoadValue( "MODEL_T6W", "T6W_VLREMU",	aGravaT6W[nlI][4] )	
	oModel:LoadValue( "MODEL_T6W", "T6W_NOMEVE", "S1200")
Next

/*------------------------------------------
	T14 - Informações do Recibo de Pag.
--------------------------------------------*/
For nT14 := 1 to Len( aGravaT14 )
				
	oModel:GetModel( 'MODEL_T14' ):LVALID	:= .T.
	
	If nT14 > 1
		oModel:GetModel( "MODEL_T14" ):AddLine()
	EndIf
	
	oModel:LoadValue( "MODEL_T14", "T14_IDEDMD", aGravaT14[nT14][1] )
	oModel:LoadValue( "MODEL_T14", "T14_CODCAT", aGravaT14[nT14][2] )
	
	/*------------------------------------------
	   C9K - Informações do Estab/Lotação
	--------------------------------------------*/
	nC9KAdd := 1	
	For nC9K := 1 to Len( aGravaC9K )		
		If  aGravaC9K[nC9K][1] == aGravaT14[nT14][1]
			oModel:GetModel( 'MODEL_C9K' ):LVALID := .T.
			
			If nC9KAdd > 1
				oModel:GetModel( "MODEL_C9K" ):AddLine()
			EndIf
			
			oModel:LoadValue( "MODEL_C9K", "C9K_ESTABE", aGravaC9K[nC9K][2] )
			oModel:LoadValue( "MODEL_C9K", "C9K_LOTACA", aGravaC9K[nC9K][3] )
			oModel:LoadValue( "MODEL_C9K", "C9K_QTDDIA", aGravaC9K[nC9K][4] )
			/*------------------------------------------
			   C9L - Informações da Remuneração Trab.
			--------------------------------------------*/
			nC9LAdd := 1	
			For nC9L := 1 to Len( aGravaC9L )		
				If aGravaC9L[nC9L][1] == (aGravaT14[nT14][1]+aGravaC9K[nT14][2]+aGravaC9K[nT14][3])  
					oModel:GetModel( 'MODEL_C9L' ):LVALID := .T.
					
					If nC9LAdd > 1
						oModel:GetModel( "MODEL_C9L" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_C9L", "C9L_TRABAL", aGravaC9L[nC9L][2] )  
					oModel:LoadValue( "MODEL_C9L", "C9L_GRAEXP", aGravaC9L[nC9L][3] ) 
					oModel:LoadValue( "MODEL_C9L", "C9L_INDCON", aGravaC9L[nC9L][4] )
					
					/*------------------------------------------
					   	  C9M - Itens da Remuneração Trab.
					--------------------------------------------*/
					nC9MAdd := 1	
					For nC9M := 1 to Len( aGravaC9M )		
						If aGravaC9M[nC9M][1] == (aGravaT14[nT14][1]+aGravaC9K[nT14][2]+aGravaC9K[nT14][3]+aGravaC9L[nC9L][2])
							oModel:GetModel( 'MODEL_C9M' ):LVALID := .T.
							
							If nC9MAdd > 1
								oModel:GetModel( "MODEL_C9M" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_C9M", "C9M_CODRUB",	aGravaC9M[nC9M][2] )
							oModel:LoadValue( "MODEL_C9M", "C9M_QTDRUB",	aGravaC9M[nC9M][3] )
							oModel:LoadValue( "MODEL_C9M", "C9M_VLRUNT",	aGravaC9M[nC9M][4] )
							oModel:LoadValue( "MODEL_C9M", "C9M_VLRRUB",	aGravaC9M[nC9M][5] )
							
							nC9MAdd++
							
						EndIf			
					Next //nC9M
					
					/*------------------------------------------
					   	  T6Y - Informações de Valores Pagos
					--------------------------------------------*/
					nT6YAdd := 1	
					For nT6Y := 1 to Len( aGravaT6Y )		
						If aGravaT6Y[nT6Y][1] == (aGravaT14[nT14][1]+aGravaC9K[nT14][2]+aGravaC9K[nT14][3]+aGravaC9L[nC9L][2])
							oModel:GetModel( 'MODEL_T6Y' ):LVALID := .T.
							
							If nT6YAdd > 1
								oModel:GetModel( "MODEL_T6Y" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_T6Y", "T6Y_CNPJOP",	aGravaT6Y[nT6Y][2] )
							oModel:LoadValue( "MODEL_T6Y", "T6Y_REGANS",	aGravaT6Y[nT6Y][3] )
							oModel:LoadValue( "MODEL_T6Y", "T6Y_VLPGTI",	aGravaT6Y[nT6Y][4] )
							oModel:LoadValue( "MODEL_T6Y", "T6Y_NOMEVE", "S1200")
							
							/*------------------------------------------
							   	  T6Z - Informações dos Dependentes
							--------------------------------------------*/
							nT6ZAdd := 1	
							For nT6Z := 1 to Len( aGravaT6Z )		
								If aGravaT6Z[nT6Z][1] == (aGravaT14[nT14][1]+aGravaC9K[nT14][2]+aGravaC9K[nT14][3]+aGravaC9L[nC9L][2]+aGravaT6Y[nT6Y][2])  
									oModel:GetModel( 'MODEL_T6Z' ):LVALID := .T.
									
									If nT6ZAdd > 1
										oModel:GetModel( "MODEL_T6Z" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_T6Z", "T6Z_SEQUEN",	aGravaT6Z[nT6Z][2] )
									oModel:LoadValue( "MODEL_T6Z", "T6Z_CPFDEP",	aGravaT6Z[nT6Z][3] )
									oModel:LoadValue( "MODEL_T6Z", "T6Z_NOMDEP",	aGravaT6Z[nT6Z][4] )
									oModel:LoadValue( "MODEL_T6Z", "T6Z_DTNDEP",	aGravaT6Z[nT6Z][5] )
									oModel:LoadValue( "MODEL_T6Z", "T6Z_VPGDEP",	aGravaT6Z[nT6Z][6] )
									oModel:LoadValue( "MODEL_T6Z", "T6Z_NOMEVE",	"S1200" )
									
									nT6ZAdd++		
								EndIf			
							Next //nT6Z													
							nT6YAdd++		
						EndIf			
					Next //nT6Y
					nC9LAdd++		
				EndIf			
			Next //nC9L
			nC9KAdd++		
		EndIf			
	Next //nC9K
	
	/*------------------------------------------
		C9N - Informações de Acordo
	--------------------------------------------*/
	For nC9N := 1 to Len( aGravaC9N )
					
		oModel:GetModel( 'MODEL_C9N' ):LVALID	:= .T.
		
		If nC9N > 1
			oModel:GetModel( "MODEL_C9N" ):AddLine()
		EndIf
		
		oModel:LoadValue( "MODEL_C9N", "C9N_DTACOR",	aGravaC9N[nC9N][1] )
		oModel:LoadValue( "MODEL_C9N", "C9N_TPACOR",	aGravaC9N[nC9N][2] )
		oModel:LoadValue( "MODEL_C9N", "C9N_DTEFAC",	aGravaC9N[nC9N][3] )
		oModel:LoadValue( "MODEL_C9N", "C9N_DSC",		aGravaC9N[nC9N][4] )
		
		nC9OAdd := 1	
		For nC9O := 1 to Len( aGravaC9O )		
			If  aGravaC9O[nC9O][1] == AllTrim(aGravaT14[nT14][1]) + (DtoC(aGravaC9N[nC9N][1]) + aGravaC9N[nC9N][2])
				oModel:GetModel( 'MODEL_C9O' ):LVALID := .T.
				
				If nC9OAdd > 1
					oModel:GetModel( "MODEL_C9O" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_C9O", "C9O_PERREF", aGravaC9O[nC9O][2] )
		
				/*------------------------------------------
				   C9P - Informações do Estab/Lotação
				--------------------------------------------*/
				nC9PAdd := 1	
				For nC9P := 1 to Len( aGravaC9P )		
					If aGravaC9P[nC9P][1] == AllTrim(aGravaT14[nT14][1]) + (Dtoc(aGravaC9N[nC9N][1])+aGravaC9N[nC9N][2]+aGravaC9O[nC9O][2])
						oModel:GetModel( 'MODEL_C9P' ):LVALID := .T.
						
						If nC9PAdd > 1
							oModel:GetModel( "MODEL_C9P" ):AddLine()
						EndIf
						
						oModel:LoadValue( "MODEL_C9P", "C9P_ESTABE",	aGravaC9P[nC9P][2] )
						oModel:LoadValue( "MODEL_C9P", "C9P_LOTACA",	aGravaC9P[nC9P][3] )
						

						/*------------------------------------------
						   C9Q - Informações da Remuneração Trab.
						--------------------------------------------*/
						nC9QAdd := 1	
						For nC9Q := 1 to Len( aGravaC9Q )		
							If  aGravaC9Q[nC9Q][1] == AllTrim(aGravaT14[nT14][1]) + (Dtoc(aGravaC9N[nC9N][1])+aGravaC9N[nC9N][2]+aGravaC9O[nC9O][2]+aGravaC9P[nC9P][2]+aGravaC9P[nC9P][3])
								oModel:GetModel( 'MODEL_C9Q' ):LVALID := .T.
								
								If nC9QAdd > 1
									oModel:GetModel( "MODEL_C9Q" ):AddLine()
								EndIf
								
								oModel:LoadValue( "MODEL_C9Q", "C9Q_TRABAL",	aGravaC9Q[nC9Q][2] )
								oModel:LoadValue( "MODEL_C9Q", "C9Q_GRAEXP",	aGravaC9Q[nC9Q][3] )	
								oModel:LoadValue( "MODEL_C9Q", "C9Q_INDCON",    aGravaC9Q[nC9Q][4] )	
								
								/*------------------------------------------
								   	  C9R - Itens da Remuneração Trab.
								--------------------------------------------*/
								nC9RAdd := 1	
								For nC9R := 1 to Len( aGravaC9R )		
									If  aGravaC9R[nC9R][1] == AllTrim(aGravaT14[nT14][1]) + (Dtoc(aGravaC9N[nC9N][1])+aGravaC9N[nC9N][2]+aGravaC9O[nC9O][2]+aGravaC9P[nC9P][2]+aGravaC9P[nC9P][3]+aGravaC9Q[nC9Q][2])
										oModel:GetModel( 'MODEL_C9R' ):LVALID := .T.
										
										If nC9RAdd > 1
											oModel:GetModel( "MODEL_C9R" ):AddLine()
										EndIf
										
										oModel:LoadValue( "MODEL_C9R", "C9R_CODRUB",	aGravaC9R[nC9R][2] )
										oModel:LoadValue( "MODEL_C9R", "C9R_QTDRUB",	aGravaC9R[nC9R][3] )
										oModel:LoadValue( "MODEL_C9R", "C9R_VLRUNT",	aGravaC9R[nC9R][4] )
										oModel:LoadValue( "MODEL_C9R", "C9R_VLRRUB",	aGravaC9R[nC9R][5] )
										oModel:LoadValue( "MODEL_C9R", "C9R_FATORR",	aGravaC9R[nC9R][6] )
										
										nC9RAdd++
										
									EndIf			
								Next //nC9R
								nC9QAdd++		
							EndIf			
						Next //nC9Q
					EndIf			
				Next //nC9P
				nC9OAdd++
			EndIf			
		Next //nC9O
	Next //nC9N		
Next //nT14
	
	For nlI := 1 To Len( aGravaCRN )
		If nlI > 1
			oModel:GetModel( 'MODEL_CRN' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_CRN", "CRN_TPTRIB" ,	aGravaCRN[nlI][1] )
		oModel:LoadValue( "MODEL_CRN", "CRN_IDPROC" ,	aGravaCRN[nlI][2] )
		oModel:LoadValue( "MODEL_CRN", "CRN_IDSUSP" ,	aGravaCRN[nlI][3] )
	Next			
																				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao que sera gravada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVersao := xFunGetVer()	
	
	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_C91", "C91_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_C91", "C91_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_C91", "C91_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_C91", "C91_NOMEVE", "S1200" )
	
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_C91", "C91_EVENTO", "E" )
	oModel:LoadValue( "MODEL_C91", "C91_ATIVO", "1" )
		
	
	FwFormCommit( oModel )
	TAFAltStat( 'C91',"6" )
	
End Transaction

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} XRetCatTrab
Funcao que retorna a categoria de um trabalhador dependendo de seu evento

@param cIdTrab    - Id do trabalhador

@return cRet - Retorno com a categoria encontrada.

@author Vitor Siqueira 
@since 13/01/2015
@version 1.0
   
/*/
//-------------------------------------------------------------------
Function XRetCatTrab(cAliasTab, cCodTrab)
Local cRet		  := ""	
Local cCodCat 	  := ""
Local cCampo 	  := ""
Local cAlias	  := ""
	
cAlias := "CUP"
cCampo := "CUP_CODCAT"
		
If !Empty(cAlias) 
	cCodCat := POSICIONE(cAlias,1, xFilial(cAlias)+cCodTrab,cCampo)                                     	
	cRet    := POSICIONE("C87" ,1, xFilial("C87") +cCodCat,"C87_CODIGO")
	If !Empty(cRet)
		cRet    += " - " + POSICIONE("C87" ,1, xFilial("C87") +cCodCat,"C87_DESCRI")
	EndIf			
EndIf
	
Return cRet
