#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA059.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA059
Cadastro de Natureza de Operação

@author Marcio Nunes
@since 23/07/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA059()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Cadastro de Natureza de Operação
oBrw:SetAlias( 'C1N')
oBrw:SetMenuDef( 'TAFA059' ) 
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Marcio Nunes
@since 23/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "Taf059Vld" , "2" } )
aRotina := xFunMnuTAF( "TAFA059" , , aFuncao)

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Marcio Nunes
@since 23/07/2012
@version 1.0
/*/XFUNVldUni("C1N",1, M->C1N_CODNAT)                                                                                              
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC1N 	:= 	FWFormStruct( 1, 'C1N' )
Local oModel		:= MPFormModel():New( 'TAFA059' ,,,{|oModel| SaveModel(oModel)} )

oModel:AddFields('MODEL_C1N', /*cOwner*/, oStruC1N)     
oModel:GetModel( "MODEL_C1N" ):SetPrimaryKey( { "C1N_CODNAT" } )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Marcio Nunes
@since 23/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA059' )
Local 	oStruC1N 	:= 	FWFormStruct( 2, 'C1N' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oStruC1N:RemoveField('C1N_IDNATE')
oStruC1N:RemoveField('C1N_IDOPAN')
oView:AddField( 'VIEW_C1N', oStruC1N, 'MODEL_C1N' )

oView:EnableTitleView( 'VIEW_C1N', STR0001 ) //Cadastro de Natureza de Operação
oView:CreateHorizontalBox( 'FIELDSC1N', 100 )
oView:SetOwnerView( 'VIEW_C1N', 'FIELDSC1N' )


If TAFColumnPos( "C1N_ID" )
	If TamSX3("C1N_ID")[1] == 36
		oStruC1N:RemoveField("C1N_ID")				
	EndIf
EndIf

If TAFColumnPos( "C1N_IDMOT" )
	If TamSX3("C1N_IDMOT")[1] == 36
		oStruC1N:RemoveField("C1N_IDMOT")				
	EndIf
EndIf	

If TAFColumnPos( "C1N_IDREG" )
	If TamSX3("C1N_IDREG")[1] == 36
		oStruC1N:RemoveField("C1N_IDREG")				
	EndIf
EndIf	

If TAFColumnPos( "C1N_IDTIPO" )
	If TamSX3("C1N_IDTIPO")[1] == 36
		oStruC1N:RemoveField("C1N_IDTIPO")				
	EndIf
EndIf

If TAFColumnPos( "C1N_IDSIT" )
	If TamSX3("C1N_IDSIT")[1] == 36
		oStruC1N:RemoveField("C1N_IDSIT")				
	EndIf
EndIf

If TAFColumnPos( "C1N_IDEXIG" )
	If TamSX3("C1N_IDEXIG")[1] == 36
		oStruC1N:RemoveField("C1N_IDEXIG")				
	EndIf
EndIf	

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Anderson Costa
@since 26/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation := oModel:GetOperation()

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_UPDATE 
		TAFAltStat( "C1N", " " )
	EndIf  

	FwFormCommit( oModel )
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF059Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacoes

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 26/05/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF059Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {}
Local cStatus		:= ""
Local cChave		:= ""

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C1N->( Recno() )

If C1N->C1N_STATUS $ ( " |1" )

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	TAFAltStat( "C1N", cStatus )
	
Else
	AADD(aLogErro,{"C1N_ID","000305", "C1N", nRecno })
	
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro) 