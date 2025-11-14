#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA097.CH"                               
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA097
Cadastro MVC da Contribuição previdenciária sobre a receita bruta

@author Fabio V Santana
@since 21/08/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA097
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription(STR0001)//Contribuição previdenciária sobre a receita bruta
oBrw:SetAlias( 'C5M')
oBrw:SetMenuDef( 'TAFA097' )
oBrw:Activate()  

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Fabio V Santana
@since 21/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "Taf097Vld" , "2" } )
aRotina := xFunMnuTAF( "TAFA097" , , aFuncao)

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Fabio V Santana
@since 21/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC5M 	:= 	FWFormStruct( 1, 'C5M' )
Local oStruC5N 	:= 	FWFormStruct( 1, 'C5N' )
Local oStruC5O 	:= 	FWFormStruct( 1, 'C5O' )

Local oModel		:= MPFormModel():New( 'TAFA097' ,,,{|oModel| SaveModel(oModel)} )

oModel:AddFields('MODEL_C5M', /*cOwner*/, oStruC5M)

oModel:AddGrid('MODEL_C5N', 'MODEL_C5M', oStruC5N)
oModel:GetModel( 'MODEL_C5N' ):SetUniqueLine( { 'C5N_NUMCMP','C5N_CODDET'} ) 

oModel:AddGrid('MODEL_C5O', 'MODEL_C5M', oStruC5O)
oModel:GetModel( 'MODEL_C5O' ):SetUniqueLine( { 'C5O_NUMPRO' } ) 

oModel:SetRelation( 'MODEL_C5N' , { { 'C5N_FILIAL' , 'xFilial( "C5N" )' } , { 'C5N_ID' , 'C5M_ID' } } , C5N->( IndexKey( 1 ) ) )
oModel:GetModel( 'MODEL_C5N' ):SetOptional( .T. ) 
                                                     
oModel:SetRelation( 'MODEL_C5O' , { { 'C5O_FILIAL' , 'xFilial( "C5O" )' } , { 'C5O_ID' , 'C5M_ID' } } , C5O->( IndexKey( 1 ) ) )
oModel:GetModel( 'MODEL_C5O' ):SetOptional( .T. )  

oModel:GetModel( "MODEL_C5M" ):SetPrimaryKey( { "C5M_DTINI", "C5M_DTFIM", "C5M_CODATI" } )                                                                                                           

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Fabio V Santana
@since 21/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel 	:= 	FWLoadModel( 'TAFA097' )
Local oStruC5M 	:= 	FWFormStruct( 2, 'C5M' )
Local oStruC5N 	:= 	FWFormStruct( 2, 'C5N' )
Local oStruC5O 	:= 	FWFormStruct( 2, 'C5O' )
Local oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C5M', oStruC5M, 'MODEL_C5M' )
oView:EnableTitleView( 'VIEW_C5M', STR0001) //Contribuição previdenciária sobre a receita bruta

oView:AddGrid ( 'VIEW_C5N', oStruC5N, 'MODEL_C5N' )
oView:AddGrid ( 'VIEW_C5O', oStruC5O, 'MODEL_C5O' )

oView:CreateHorizontalBox( 'FIELDSC5M', 60 )          
oView:CreateHorizontalBox( 'FOLDERGERAL', 40 )

oView:CreateFolder( 'FOLDER1', 'FOLDERGERAL' )

oView:AddSheet( 'FOLDER1', 'ABA01', STR0002) //Complemento da Contribuição - Detalhamento da Apuração da Contribuição
oView:CreateHorizontalBox( 'GRIDC5N', 100,,, 'FOLDER1', 'ABA01' )

oView:AddSheet( 'FOLDER1', 'ABA02', STR0003) //Processos Referenciados - CP
oView:CreateHorizontalBox( 'GRIDC5O', 100,,, 'FOLDER1', 'ABA02' )

oView:SetOwnerView( 'VIEW_C5M', 'FIELDSC5M' )
oView:SetOwnerView( 'VIEW_C5N', 'GRIDC5N' )
oView:SetOwnerView( 'VIEW_C5O', 'GRIDC5O' )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Anderson Costa
@since 26/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation := oModel:GetOperation()

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_UPDATE 
		TAFAltStat( "C5M", " " )
	EndIf  

	FwFormCommit( oModel )
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF097Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacoes

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 26/02/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF097Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {}
Local cStatus  := ""
Local cChave   := ""
Local cC5NKey  := ""
Local cC5OKey  := ""

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C5M->( Recno() )

If C5M->C5M_STATUS $ ( " |1" )

	If Empty(C5M->C5M_DTINI)
		AADD(aLogErro,{"C5M_DTINI","000010", "C5M",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C5M->C5M_DTFIM)
		AADD(aLogErro,{"C5M_DTFIM","000010", "C5M",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C5M->C5M_CODATI)
		AADD(aLogErro,{"C5M_CODATI","000010", "C5M",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If !Empty(C5M->C5M_CODATI)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C5M->C5M_CODATI
		xValRegTab("C5V",cChave,3,,@aLogErro,, { "C5M", "C5M_CODATI", nRecno } )
	EndIf	

	If !Empty(C5M->C5M_CODCTA)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C5M->C5M_CODCTA
		xValRegTab("C1O",cChave,3,,@aLogErro,, { "C5M", "C5M_CODCTA", nRecno })
	EndIf	

	If !Empty(C5M->C5M_VATIV) .And. !Empty(C5M->C5M_VEXC)
		If !(C5M->C5M_BASE == (C5M->C5M_VATIV - C5M->C5M_VEXC))
			AADD(aLogErro,{"C5M_BASE","000552", "C5M",nRecno }) //STR0552 - "O valor deve corresponder à subtração de 'Rec. Bruta' menos 'Val. Exclu.'."
		EndIf 
	EndIf
	
	//³INICIO C5N³
	C5N->( DBSetOrder(1) )
	
	cC5NKey := C5M->C5M_ID
	If C5N->( MsSeek( xFilial("C5N") + cC5NKey ) )

		Do While !C5N->( Eof() ) .And. cC5NKey == C5N->C5N_ID

			If Empty(C5N->C5N_NUMCMP)
				AADD(aLogErro,{"C5N_NUMCMP","000010", "C5M",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(C5N->C5N_DETVAL)
				AADD(aLogErro,{"C5N_DETVAL","000010", "C5M",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If !Empty(C5N->C5N_NUMCMP)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := C5N->C5N_NUMCMP
				xValRegTab("C5X",cChave,3,,@aLogErro,, { "C5M", "C5N_NUMCMP", nRecno })
			EndIf	

			If !Empty(C5N->C5N_CODDET)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := C5N->C5N_CODDET
				xValRegTab("C5P",cChave,3,,@aLogErro,, { "C5M", "C5N_CODDET", nRecno })
			EndIf

			C5N->( DbSkip() )
		EndDo
	EndIf
	//FIM C5N

	//INICIO C5O
	C5O->( DBSetOrder(1) )
	
	cC5OKey := C5M->C5M_ID
	If C5O->( MsSeek( xFilial("C5O") + cC5OKey ) )

		Do While !C5O->( Eof() ) .And. cC5OKey == C5O->C5O_ID

			If Empty(C5O->C5O_NUMPRO)
				AADD(aLogErro,{"C5O_NUMPRO","000010", "C5M",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If !Empty(C5O->C5O_NUMPRO)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := C5O->C5O_NUMPRO
				xValRegTab("C1G",cChave,3,,@aLogErro,, { "C5M", "C5O_NUMPRO", nRecno })
			EndIf	

			C5O->( DbSkip() )
		EndDo
	EndIf
	//FIM C5O
	
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	TAFAltStat( "C5M", cStatus )

Else
	AADD(aLogErro,{"C5M_ID","000305","C5M",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)