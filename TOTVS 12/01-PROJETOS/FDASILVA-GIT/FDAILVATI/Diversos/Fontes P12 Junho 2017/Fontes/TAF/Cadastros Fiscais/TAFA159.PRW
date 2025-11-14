#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"                                
#INCLUDE "TAFA159.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA159
Cadastro MVC 

@author Danilo L Zanaga
@since 31/08/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA159()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription(STR0001) //receita bruta mensal para fins de rateio de créditos comuns 
oBrw:SetAlias( 'C6O')
oBrw:SetMenuDef( 'TAFA159' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu
@author Denis R de Oliveira
@since 17/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "Taf159Vld" , "2" } )
aRotina	:=	xFunMnuTAF( "TAFA159" , , aFuncao )

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Danilo L Zanaga
@since 31/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC6O 	:= 	FWFormStruct( 1, 'C6O' )
Local 	oModel 	:=  MPFormModel():New( 'TAFA159' , , , {|oModel| SaveModel( oModel ) } )

oModel:AddFields('MODEL_C6O', /*cOwner*/, oStruC6O)     
oModel:GetModel( "MODEL_C6O" ):SetPrimaryKey( { "C6O_PERIOD" } )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Danilo L Zanaga
@since 31/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA159' )
Local 	oStruC6O 	:= 	FWFormStruct( 2, 'C6O' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C6O', oStruC6O, 'MODEL_C6O' )

oView:EnableTitleView( 'VIEW_C6O', STR0001 ) //receita bruta mensal para fins de rateio de créditos comuns
oView:CreateHorizontalBox( 'FIELDSC6O', 100 )
oView:SetOwnerView( 'VIEW_C6O', 'FIELDSC6O' )

Return oView	

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Denis R. de Oliveira
@since 17/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local nOperation := oModel:GetOperation()

Begin Transaction

	If nOperation == MODEL_OPERATION_UPDATE	
		//Funcao responsavel por setar o Status do registro para Branco
		TAFAltStat( "C6O", " " )	
	EndIf
	FwFormCommit( oModel )
        
End Transaction
       

Return .T.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TAF159Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Denis R. de Oliveira
@since 18/02/2014
@version 1.0
/*/                                                                                                                                          
//------------------------------------------------------------------------------------
Function TAF159Vld(cAlias,nRecno,nOpc,lJob)
Local aLogErro	:= {}

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C6O->( Recno() )

If C6O->C6O_STATUS $ ( " |1" )

	//Validação de campos obrigatórios
	If Empty(C6O->C6O_PERIOD)
		aAdd(aLogErro,{"C6O_PERIOD","000010","C6O",nRecno}) //"Campo Inconsistente ou Vazio" 
	EndIf
	
	//ATUALIZO O STATUS DO REGISTRO³
	If Len(aLogErro)>0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("C6O",.F.)
		C6O->C6O_STATUS := "1"
		C6O->( MsUnlock() )
	Else
		RecLock("C6O",.F.)
		C6O->C6O_STATUS := "0"
		C6O->( MsUnlock() )
	EndIf
Else	
	AADD(aLogErro,{"C6O_ID","000305", "C6O", nRecno })//Registros que já foram transmitidos ao Fisco, não podem ser validados	
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
	