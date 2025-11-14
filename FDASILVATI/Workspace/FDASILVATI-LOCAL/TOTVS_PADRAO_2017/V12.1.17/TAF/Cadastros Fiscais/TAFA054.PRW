#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA054.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA054
Cadastro MVC - T004, Regime de Apuração da Contribuição Previdenciária Sobre Receita Bruta

@author Mauro A. Goncalves
@since 19/07/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA054()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Regime de Apuração da Contribuição Previdenciária Sobre Receita Bruta
oBrw:SetAlias( 'C2K')
oBrw:SetMenuDef( 'TAFA054' )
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

Aadd( aFuncao, { "" , "Taf054Vld" , "2" } )
aRotina	:=	xFunMnuTAF( "TAFA054" , , aFuncao )

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Mauro A. Goncalves
@since 19/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC2K 	:= 	FWFormStruct( 1, 'C2K' )
Local 	oModel 	 := MPFormModel():New( 'TAFA054' , , , {|oModel| SaveModel( oModel ) } )

oModel:AddFields('MODEL_C2K', /*cOwner*/, oStruC2K)  
oModel:GetModel('MODEL_C2K'):SetPrimaryKey( { "C2K_PERIOD" , "C2K_CODIGO" } )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mauro A. Goncalves
@since 19/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA054' )
Local 	oStruC2K 	:= 	FWFormStruct( 2, 'C2K' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C2K', oStruC2K, 'MODEL_C2K' )

oView:EnableTitleView( 'VIEW_C2K', STR0001 ) //Regime de Apuração da Contribuição Previdenciária Sobre Receita Bruta
oView:CreateHorizontalBox( 'FIELDSC2K', 100 )
oView:SetOwnerView( 'VIEW_C2K', 'FIELDSC2K' )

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
		TAFAltStat( "C2K", " " )	
	EndIf
	FwFormCommit( oModel )       
End Transaction
       
Return .T.
 
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} Taf054Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Denis R. de Oliveira
@since 18/02/2014
@version 1.0
/*/                                                                                                                                          
//------------------------------------------------------------------------------------
Function TAF054Vld(cAlias,nRecno,nOpc,lJob)
Local aLogErro	:= {}

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C2K->( Recno() )

If C2K->C2K_STATUS $ ( " |1" )
         
	//Valida a Data do Movimento Decl.  
	If Empty(C2K->C2K_PERIOD)
		Aadd( aLogErro, {"C2K_PERIOD", "000010", "C2K", nRecno }) //000010 - Campo Inconsistente ou Vazio
	EndIf

	//Código indicador da incidência tributária no período:
	If Empty(C2K->C2K_CODIGO)
		Aadd( aLogErro, {"C2K_CODIGO", "000010", "C2K", nRecno } ) //000010 - Campo Inconsistente ou Vazio
		
	Else
	
		If !(C2K->C2K_CODIGO $ ("1|2"))
			AADD(aLogErro,{"C2K_CODIGO","000006","C2K", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		EndIF
    
    EndIf   
	
	//Atualizo o status do registro
	If Len(aLogErro)>0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("C2K",.F.)
			C2K->C2K_STATUS := "1"
		C2K->( MsUnlock() )
	Else
		RecLock("C2K",.F.)
			C2K->C2K_STATUS := "0"
		C2K->( MsUnlock() )
	EndIf
	
Else 
	AADD(aLogErro,{"C2K_ID","000305", "C2K", nRecno })//Registros que já foram transmitidos ao Fisco, não podem ser validados  	
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
	