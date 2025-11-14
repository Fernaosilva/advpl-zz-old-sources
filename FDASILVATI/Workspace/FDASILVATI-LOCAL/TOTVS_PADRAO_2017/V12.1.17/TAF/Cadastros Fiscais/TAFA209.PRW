#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA209.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA209
Cadastro MVC de Operações de pessoa juridica

@author Fabio V Santana
@since 15/08/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA209
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription(STR0001) //Operações de pessoa juridica 
oBrw:SetAlias( 'C82')
oBrw:SetMenuDef( 'TAFA209' )
oBrw:Activate()  

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Fabio V Santana
@since 15/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "Taf209Vld" , "2" } )
aRotina := xFunMnuTAF( "TAFA209" , , aFuncao)

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Fabio V Santana
@since 15/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC82 	:= 	FWFormStruct( 1, 'C82' )
Local oStruC83 	:= 	FWFormStruct( 1, 'C83' )
Local oStruC84 	:= 	FWFormStruct( 1, 'C84' )

Local oModel		:= MPFormModel():New( 'TAFA209' ,,,{|oModel| SaveModel(oModel)} )

oModel:AddFields('MODEL_C82', /*cOwner*/, oStruC82) 
oModel:GetModel( 'MODEL_C82' ):SetPrimaryKey( { 'C82_NUMERO' , 'C82_SERIE' , 'C82_SUBSER' , 'C82_CODMOD' } )

oModel:AddGrid('MODEL_C83', 'MODEL_C82', oStruC83)
oModel:GetModel( 'MODEL_C83' ):SetUniqueLine({ 'C83_CSTPIS','C83_CSTCOF','C83_ALQPIS','C83_ALQCOF','C83_ALQPQT','C83_ALQCQT'})    

oModel:AddGrid('MODEL_C84', 'MODEL_C83', oStruC84)
oModel:GetModel( 'MODEL_C84' ):SetUniqueLine({ 'C84_NUMERO'}) 

oModel:SetRelation( 'MODEL_C83' , { { 'C83_FILIAL' , 'xFilial( "C83" )' } , { 'C83_ID' , 'C82_ID' } } , C83->( IndexKey( 1 ) ) )
  
oModel:SetRelation( 'MODEL_C84' , { { 'C84_FILIAL' , 'xFilial( "C84" )' } , { 'C84_ID' , 'C82_ID' } , { 'C84_IDREG', 'C83_IDREG' } } , C84->( IndexKey( 5 ) ) )

oModel:GetModel( 'MODEL_C84' ):SetOptional( .T. )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Fabio V Santana
@since 15/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel 	:= 	FWLoadModel( 'TAFA209' )
Local oStruC82 	:= 	FWFormStruct( 2, 'C82' )
Local oStruC83 	:= 	FWFormStruct( 2, 'C83' )
Local oStruC84 	:= 	FWFormStruct( 2, 'C84' )
Local oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C82', oStruC82, 'MODEL_C82' )
oView:EnableTitleView( 'VIEW_C82', STR0001) //Operações de pessoa juridica

oView:AddGrid ( 'VIEW_C83', oStruC83, 'MODEL_C83' )
oView:EnableTitleView( 'VIEW_C83', STR0002) //Operações de pessoas jurídicas - Alíquotas

oView:AddGrid ( 'VIEW_C84', oStruC84, 'MODEL_C84' )
oView:EnableTitleView( 'VIEW_C84', STR0003) //Processos referenciados

oView:CreateHorizontalBox( 'FIELDSC82', 40 )          

oView:CreateHorizontalBox( 'GRIDC83', 30,,,,)
oView:CreateHorizontalBox( 'GRIDC84', 30,,,,)

If TamSX3("C82_CODCTA")[1] == 36
	oStruC82:RemoveField( "C82_CODCTA")
	oStruC82:SetProperty( "C82_CTACTB", MVC_VIEW_ORDEM, "12" )
EndIf	
oView:SetOwnerView( 'VIEW_C82', 'FIELDSC82' )
oView:SetOwnerView( 'VIEW_C83', 'GRIDC83' )
oView:SetOwnerView( 'VIEW_C84', 'GRIDC84' )

oStruC83:RemoveField('C83_IDREG')

Return oView 

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Anderson Costa
@since 18/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation := oModel:GetOperation()

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_UPDATE 
		TAFAltStat( "C82", " " )
	EndIf  

	FwFormCommit( oModel )
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF209Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacoes

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 18/09/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF209Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {}
Local cStatus  := ""
Local cChave   := ""
Local cC83Key  := ""
Local cC84Key  := ""

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C82->( Recno() )

If C82->C82_STATUS $ ( " |1" )
	//Campos obrigatórios
	If Empty(C82->C82_TPREG)
		AADD(aLogErro,{"C82_TPREG","000010", "C82",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C82->C82_PERIOD)
		AADD(aLogErro,{"C82_PERIOD","000010", "C82",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C82->C82_NUMDOC)
		AADD(aLogErro,{"C82_NUMDOC","000010", "C82",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C82->C82_SERIE)
		AADD(aLogErro,{"C82_SERIE","000010", "C82",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C82->C82_CODSIT)
		AADD(aLogErro,{"C82_CODSIT","000010", "C82",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	//Consultas padrão
	If !Empty(C82->C82_CODMOD)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C82->C82_CODMOD
		xValRegTab("C01",cChave,3,,@aLogErro,, { "C82", "C82_CODMOD", nRecno } )
	EndIf	

	If !Empty(C82->C82_CODSIT)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C82->C82_CODSIT
		xValRegTab("C02",cChave,3,,@aLogErro,, { "C82", "C82_CODSIT", nRecno })
	EndIf	

	If !Empty(C82->C82_CODCTA)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C82->C82_CODCTA
		xValRegTab("C1O",cChave,3,,@aLogErro,, { "C82", "C82_CODCTA", nRecno })
	EndIf	
	
	//Combo
	If !Empty(C82->C82_TPREG) .And. !C82->C82_TPREG $ ('1|2')
		AADD(aLogErro,{"C82_TPREG","000006", "C82", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	
	//³INICIO C83³
	C83->( DBSetOrder(1) )
	cC83Key := C82->C82_ID
	If C83->( MsSeek( xFilial("C83") + cC83Key ) )

		Do While !C83->( Eof() ) .And. cC83Key == C83->C83_ID
			//Campos obrigatórios
			If Empty(C83->C83_TPALIQ)
				AADD(aLogErro,{"C83_TPALIQ","000010", "C82", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			//Consultas padrão
			If !Empty(C83->C83_CSTPIS)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := C83->C83_CSTPIS
				xValRegTab("C17",cChave,3,,@aLogErro,, { "C82", "C83_CSTPIS", nRecno })
			EndIf	

			If !Empty(C83->C83_CSTCOF)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := C83->C83_CSTCOF
				xValRegTab("C17",cChave,3,,@aLogErro,, { "C82", "C83_CSTCOF", nRecno })
			EndIf	

			If !Empty(C83->C83_CFOP)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := C83->C83_CFOP
				xValRegTab("C0Y",cChave,3,,@aLogErro,, { "C82", "C83_CFOP", nRecno })
			EndIf	

			//Combo
			If !Empty(C83->C83_TPALIQ) .And. !C83->C83_TPALIQ $ ('1|2')
				AADD(aLogErro,{"C83_TPALIQ","000006", "C82", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
			EndIf

			//INICIO C84
			C84->( DBSetOrder(5) )
			
			cC84Key := C83->(C83_ID + C83_IDREG)
			If C84->( MsSeek( xFilial("C84") + cC84Key ) )
		
				Do While !C84->( Eof() ) .And. cC84Key == C84->(C84_ID + C84_IDREG)
		
					If Empty(C84->C84_NUMERO)
						AADD(aLogErro,{"C84_NUMERO","000010", "C82",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
					EndIf
					
					If !Empty(C84->C84_NUMERO)
						//Chave de busca na tabela FILHO ou Consulta padrao
						cChave := C84->C84_NUMERO
						xValRegTab("C1G",cChave,3,,@aLogErro,, { "C82", "C84_NUMERO", nRecno })
					EndIf	
		
					C84->( DbSkip() )
				EndDo
			EndIf
			//FIM C84
	
			C83->( DbSkip() )
		EndDo
	EndIf
	//FIM C83

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	TAFAltStat( "C82", cStatus )

Else
	AADD(aLogErro,{"C82_ID","000305","C82",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)

