#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA210.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA210
Cadastro MVC COMPOSICAO DA RECEITA ESCRITURADA NO PERIODO

@author Fabio V. Santana
@since 19/02/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA210()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription(STR0001) //"Composição da Receita Escriturada no Período"
oBrw:SetAlias( 'C85')
oBrw:SetMenuDef( 'TAFA210' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Fabio V. Santana
@since 19/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "Taf210Vld" , "2" } )
aRotina := xFunMnuTAF( "TAFA210" , , aFuncao)

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Fabio V. Santana
@since 19/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC85 	:= 	FWFormStruct( 1, 'C85' )
Local oModel		:= MPFormModel():New( 'TAFA210' ,,,{|oModel| SaveModel(oModel)} )

oModel:AddFields('MODEL_C85', /*cOwner*/, oStruC85)

oModel:GetModel( "MODEL_C85" ):SetPrimaryKey( { "C85_FILIAL","C85_ID"} )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Fabio V. Santana
@since 19/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA210' )
Local oStruC85	:= 	FWFormStruct( 2, 'C85' )
Local oView		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C85', oStruC85, 'MODEL_C85' ) 

oView:EnableTitleView( 'VIEW_C85', STR0001 ) //"Composição da Receita Escriturada no Período"	
oView:CreateHorizontalBox( 'FIELDSC85', 100 )
oView:SetOwnerView( 'VIEW_C85', 'FIELDSC85' )

If TamSX3("C85_CODITE")[1] == 36
	oStruC85:RemoveField("C85_CODITE")		
	oStruC85:SetProperty("C85_ITEM", 	MVC_VIEW_ORDEM, "09")	
EndIf 

If TamSX3("C85_CODCTA")[1] == 36
	oStruC85:RemoveField( "C85_CODCTA")
	oStruC85:SetProperty( "C85_CTACTB", MVC_VIEW_ORDEM, "17" )
EndIf	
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
		TAFAltStat( "C85", " " )
	EndIf  

	FwFormCommit( oModel )
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF210Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacoes

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 18/09/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF210Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {}
Local cStatus  := ""
Local cChave   := ""
Local cC85Key  := ""

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C85->( Recno() )

If C85->C85_STATUS $ ( " |1" )

	//Campos obrigatórios
	If Empty(C85->C85_PERIOD)
		AADD(aLogErro,{"C85_PERIOD","000010", "C85",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C85->C85_VLREC)
		AADD(aLogErro,{"C85_VLREC","000010", "C85",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C85->C85_INDREC)
		AADD(aLogErro,{"C85_INDREC","000010", "C85",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C85->C85_VLRDE)
		AADD(aLogErro,{"C85_VLRDE","000010", "C85",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf
	
	//Consultas padrão
	If !Empty(C85->C85_CODITE)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C85->C85_CODITE
		xValRegTab("C1L",cChave,3,,@aLogErro,, { "C85", "C85_CODITE", nRecno } )
	EndIf	

	If !Empty(C85->C85_CSTPIS)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C85->C85_CSTPIS
		xValRegTab("C17",cChave,3,,@aLogErro,, { "C85", "C85_CSTPIS", nRecno } )
	EndIf	

	If !Empty(C85->C85_CSTCOF)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C85->C85_CSTCOF
		xValRegTab("C17",cChave,3,,@aLogErro,, { "C85", "C85_CSTCOF", nRecno } )
	EndIf	

	If !Empty(C85->C85_CODCTA)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C85->C85_CODCTA
		xValRegTab("C1O",cChave,3,,@aLogErro,, { "C85", "C85_CODCTA", nRecno } )
	EndIf	

	//Combo
	If !Empty(C85->C85_INDREC) .And. !C85->C85_INDREC $ ('01|02|03|04|05|99')
		AADD(aLogErro,{"C85_INDREC","000006", "C85", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	
	//CNPJ / CPF
	If !Empty(C85->C85_CNPJ) .And. !CGC(AllTrim(C85->C85_CNPJ),,.F.)
		aAdd(aLogErro,{'C85_CNPJ','000005','C85',nRecno}) 		//STR0005 - Campo CPF Vazio ou Inválido
	EndIf

	If !Empty(C85->C85_CPF) .And. !CGC(AllTrim(C85->C85_CPF),,.F.)
		aAdd(aLogErro,{'C85_CPF','000005','C85',nRecno}) 		//STR0005 - Campo CPF Vazio ou Inválido
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	TAFAltStat( "C85", cStatus )

Else
	AADD(aLogErro,{"C85_ID","000305","C85",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)