#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA051.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA051
Cadastro MVC - T001AB, Processos Referenciados

@author Mauro A. Goncalves
@since 18/07/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA051()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Processos Referenciados
oBrw:SetAlias('C1G')
oBrw:SetMenuDef( 'TAFA051' )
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

Aadd( aFuncao, { "" , "Taf051Vld" , "2" } )
aRotina	:=	xFunMnuTAF( "TAFA051" , , aFuncao )

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Mauro A. Goncalves
@since 18/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC1G 	:= 	FWFormStruct( 1, 'C1G' )
Local 	oModel 	 := MPFormModel():New( 'TAFA051' , , , {|oModel| SaveModel( oModel ) } )

oModel:AddFields('MODEL_C1G', /*cOwner*/, oStruC1G)
oModel:GetModel( 'MODEL_C1G' ):SetPrimaryKey( { "C1G_NUMPRO", "C1G_INDPRO" } )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mauro A. Goncalves
@since 18/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA051' )
Local 	oStruC1G 	:= 	FWFormStruct( 2, 'C1G' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C1G', oStruC1G, 'MODEL_C1G' )

oView:EnableTitleView( 'VIEW_C1G', STR0001 ) //Processos Referenciados
oView:CreateHorizontalBox( 'FIELDSC1G', 100 )
oView:SetOwnerView( 'VIEW_C1G', 'FIELDSC1G' )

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
		TAFAltStat( "C1G", " " )	
	EndIf
	FwFormCommit( oModel )     
End Transaction
       
Return .T.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} Taf051Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Denis R. de Oliveira
@since 18/02/2014
@version 1.0
/*/                                                                                                                                          
//------------------------------------------------------------------------------------
Function TAF051Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {}

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C1G->( Recno() )

If C1G->C1G_STATUS $ ( " |1" )
	
	//Valida o Numero do Processo
	If Empty(C1G->C1G_NUMPRO)
		Aadd( aLogErro, { "C1G_NUMPRO", "000001", "C1G", nRecno } ) //000010 - Campo Inconsistente ou Vazio
	EndIf
	
	//Valida a Origem do processo
	If Empty(C1G->C1G_INDPRO)
		Aadd( aLogErro, { "C1G_INDPRO", "000001", "C1G", nRecno } ) //000010 - Campo Inconsistente ou Vazio
		
	Else
		
		If !(C1G->C1G_INDPRO $ ("0|1|2|3|9"))
			AADD(aLogErro,{"C1G_INDPRO","000006","C1G", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		EndIF
		
	EndIf
	
	//Valida a Descricao Resumida
	If Empty(C1G->C1G_DESCRI)
		Aadd( aLogErro, { "C1G_DESCRI", "000001", "C1G", nRecno } ) //000010 - Campo Inconsistente ou Vazio
	EndIf
	
	/*
	//Valida a Identificação da Seção Judiciaria
	If Empty(C1G->C1G_SECJUD)
		Aadd( aLogErro, { "C1G_SECJUD", "000010", "C1G", nRecno } ) //000010 - Campo Inconsistente ou Vazio
	EndIf
	*/
	
	//Valida a Identificacao da Vara
	/*
	If Empty(C1G->C1G_VARA)
		Aadd( aLogErro, { "C1G_VARA", "000010", "C1G", nRecno } ) //000010 - Campo Inconsistente ou Vazio
	EndIf                                                                    
	*/
	
	//Acao Judicial
	If !Empty(C1G->C1G_ACAJUD)			
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1G->C1G_ACAJUD
		xValRegTab("C18",cChave,3,,@aLogErro,, { "C1G", "C1G_ACAJUD", nRecno } ) 		
	EndIf
	
	//Nat. Acao Rec. Federal
	If !Empty(C1G->C1G_INRCFE)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C1G->C1G_INRCFE
		xValRegTab("C19",cChave,3,,@aLogErro,, {"C1G", "C1G_INRCFE", nRecno } )
	EndIf
		
	//Atualizo o status do registro
	If Len(aLogErro)>0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos Usados
		RecLock("C1G",.F.)
			C1G->C1G_STATUS := "1"
		C1G->( MsUnlock() )
	Else
		RecLock("C1G",.F.)
			C1G->C1G_STATUS := "0"
		C1G->( MsUnlock() )
	EndIf
	
Else	
	AADD(aLogErro,{"C1G_ID","000305", "C1G", nRecno })//Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
	
