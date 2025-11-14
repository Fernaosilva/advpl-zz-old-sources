#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA027.CH" 

Static aCmpsAlts	:=	{}

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA027
Cadastro MVC de Documento de Arrecadação

@author Fabio V. Santana
@since 10/07/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA027()

Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //"Cadastro de Documento de Arrecadação"                                                                                                                                                                                                                                                                                                                                                                                                                                                                              
oBrw:SetAlias( 'C0R' )
oBrw:SetCacheView( .F. )
oBrw:SetMenuDef( 'TAFA027' )
oBrw:Activate()

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Fabio V. Santana
@since 10/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "Taf027Vld" , "2" } )
aRotina := xFunMnuTAF( "TAFA027" , , aFuncao )

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Fabio V. Santana
@since 10/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC0R := FWFormStruct( 1, 'C0R' ) 
Local oStruC6Q := FWFormStruct( 1, 'C6Q' )
Local oModel 	 := MPFormModel():New( 'TAFA027' ,,{ |oModel| ValidModel( oModel ) },{|oModel| SaveModel(oModel)} )

aCmpsAlts	:=	{}

oModel:AddFields( 'MODEL_C0R' , /*cOwner*/ , oStruC0R )

oModel:AddGrid('MODEL_C6Q', 'MODEL_C0R', oStruC6Q)  
oModel:GetModel( 'MODEL_C6Q' ):SetUniqueLine( { 'C6Q_CODIGO' } )         
oModel:GetModel( 'MODEL_C6Q' ):SetOptional( .T. )

oModel:SetRelation( 'MODEL_C6Q' , { { 'C6Q_FILIAL' , 'xFilial( "C6Q" )' } , { 'C6Q_ID' , 'C0R_ID' } } , C6Q->( IndexKey( 1 ) ) )

oModel:GetModel( 'MODEL_C0R' ):SetPrimaryKey( { 'C0R_PERIOD', 'C0R_UF' , 'C0R_CODDA', 'C0R_NUMDA' } )

Return ( oModel )

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Fabio V. Santana
@since 10/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel 	 := FWLoadModel( 'TAFA027' )

Local oStruC0R := FWFormStruct( 2, 'C0R' )   
Local oStruC6Q := FWFormStruct( 2, 'C6Q' ) 
Local oView 	 := FWFormView():New()

oView:SetModel( oModel )                                                                                                            

oStruC0R:AddGroup ( 'GRP_ARRECADACAO', STR0002 , '' , 1 )   //"Informações do Documento de Arrecadação"
oStruC0R:AddGroup ( 'GRP_COMPLEMENTO' , STR0003 , '' , 1 )	//"Informações Complementares para a emissão da GNRE Online"
oStruC0R:AddGroup ( 'GRP_BANCARIA' , STR0005 , '' , 1 )	 	//"Informações Bancarias"

oStruC0R:SetProperty( 'C0R_ID' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_DESDOC' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO')
oStruC0R:SetProperty( 'C0R_UF' , MVC_VIEW_GROUP_NUMBER ,    'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_PERIOD' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO')
oStruC0R:SetProperty( 'C0R_DUF' , MVC_VIEW_GROUP_NUMBER ,   'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_CODDA' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_NUMDA' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_CODAUT' , MVC_VIEW_GROUP_NUMBER ,'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_VLRPRC' , MVC_VIEW_GROUP_NUMBER ,'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_ATUMON' , MVC_VIEW_GROUP_NUMBER ,'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_JUROS' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_MULTA' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_VLDA' , MVC_VIEW_GROUP_NUMBER ,  'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_DTVCT' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_DTPGT' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO' )
oStruC0R:SetProperty( 'C0R_CODREC' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO')
oStruC0R:SetProperty( 'C0R_DCODRE' , MVC_VIEW_GROUP_NUMBER , 'GRP_ARRECADACAO')

oStruC0R:SetProperty( 'C0R_CODAUT' , MVC_VIEW_GROUP_NUMBER ,'GRP_BANCARIA' )

If FieldPos('C0R_CODBAN') > 0
	oStruC0R:SetProperty( 'C0R_CODBAN' , MVC_VIEW_GROUP_NUMBER ,'GRP_BANCARIA' )
EndIf
If FieldPos('C0R_CODAGE') > 0
	oStruC0R:SetProperty( 'C0R_CODAGE' , MVC_VIEW_GROUP_NUMBER ,'GRP_BANCARIA' )
EndIf
If FieldPos('C0R_DIGAGE') > 0
	oStruC0R:SetProperty( 'C0R_DIGAGE' , MVC_VIEW_GROUP_NUMBER ,'GRP_BANCARIA' )
EndIf
If FieldPos('C0R_NUMCC') > 0
	oStruC0R:SetProperty( 'C0R_NUMCC' , MVC_VIEW_GROUP_NUMBER ,'GRP_BANCARIA' )
EndIf
If FieldPos('C0R_VLDEV') > 0
	oStruC0R:SetProperty( 'C0R_VLDEV' , MVC_VIEW_GROUP_NUMBER ,'GRP_BANCARIA' )
EndIf
If FieldPos('C0R_VLRES') > 0
	oStruC0R:SetProperty( 'C0R_VLRES' , MVC_VIEW_GROUP_NUMBER ,'GRP_BANCARIA' )
EndIf

oStruC0R:SetProperty( 'C0R_DETREC' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_DDETRE' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_CODPRD' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_DCODPR' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_TIPDOC' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_DTIPDO' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_DOCORI' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_CONVEN' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_NUMPAR' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_REFERE' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_CDPART' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )
oStruC0R:SetProperty( 'C0R_DCDPAR' , MVC_VIEW_GROUP_NUMBER , 'GRP_COMPLEMENTO' )

oView:AddField( 'VIEW_C0R', oStruC0R, 'MODEL_C0R' )
oView:EnableTitleView( 'VIEW_C0R', STR0001 ) //"Cadastro de Documento de Arrecadação" 

oView:AddGrid ( 'VIEW_C6Q', oStruC6Q, 'MODEL_C6Q' )                                                                                                                                                                                                                                                                                                                                                                                                                                                                             

oView:CreateHorizontalBox( 'FIELDSC0R', 70 )
oView:CreateHorizontalBox( 'PANFOLDER1', 30 )
oView:CreateFolder( 'FOLDER1', 'PANFOLDER1' )

oView:AddSheet( 'FOLDER1', 'ABA01', STR0004 ) //"Campos Extras (GNRE Online)"

oView:CreateHorizontalBox( 'GRIDC6Q', 100,,, 'FOLDER1', 'ABA01' )

oView:SetOwnerView( 'VIEW_C0R', 'FIELDSC0R' )
oView:SetOwnerView( 'VIEW_C6Q', 'GRIDC6Q' )

Return ( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidModel
Funcao de valida da inclusao dos dados, chamada no final, no momento da gravacao do modelo

@param  oModel -> Modelo de dados
@return .T. ou  .F.

@author Gustavo G. Rueda
@since 01/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValidModel( oModel )

Local nOperation := oModel:GetOperation()

Return XFUNReflex( nOperation , aCmpsAlts , 'TAFA027' )

//-------------------------------------------------------------------
/*/{Protheus.doc} A027LogAlt
Funcao utilizada para atualizar uma variavel STATIC tratada no SAVE no modelo.
Tratamento passado por framework para podermos identificar os campos alterados
no modelo para podermos exibir alguns alertas.

@param  Nil

@return Sempre .T.
                
@author Gustavo G. Rueda
@since 01/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function A027LogAlt()

If ValType( aCmpsAlts ) == "A" .And. aScan( aCmpsAlts , ReadVar() ) == 0
	aAdd( aCmpsAlts , ReadVar() )
EndIf

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Anderson Costa
@since 28/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation := oModel:GetOperation()

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_UPDATE 
		TAFAltStat( "C0R", " " )
	EndIf  

	FwFormCommit( oModel )
			
End Transaction 

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF027Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacoes

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 28/04/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF027Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro	:= {}
Local cStatus		:= ""
Local cChave		:= ""
Local cC6QKey		:= ""

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C0R->( Recno() )

Default lJob := .F. 

If C0R->C0R_STATUS $ ( " |1" )

	//---------------------
	// Campos obrigatórios
	//---------------------
	If Empty(C0R->C0R_PERIOD)
		AADD(aLogErro,{"C0R_PERIOD","000010", "C0R",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C0R->C0R_UF)
		AADD(aLogErro,{"C0R_UF","000010", "C0R",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C0R->C0R_CODDA)
		AADD(aLogErro,{"C0R_CODDA","000010", "C0R",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C0R->C0R_DESDOC)
		AADD(aLogErro,{"C0R_DESDOC","000010", "C0R",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C0R->C0R_VLRPRC)
		AADD(aLogErro,{"C0R_VLRPRC","000010", "C0R",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C0R->C0R_VLDA)
		AADD(aLogErro,{"C0R_VLDA","000010", "C0R",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C0R->C0R_DTVCT)
		AADD(aLogErro,{"C0R_DTVCT","000010", "C0R",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C0R->C0R_CODREC)
		AADD(aLogErro,{"C0R_CODREC","000010", "C0R",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	//------------------
	// Consultas padrão
	//------------------
	If !Empty(C0R->C0R_UF)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C0R->C0R_UF
		xValRegTab( "C09", cChave, 3,, @aLogErro, , { "C0R", "C0R_UF", nRecno } )
	EndIf	
	
	If !Empty(C0R->C0R_CODREC)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C0R->C0R_CODREC
		xValRegTab( "C6R", cChave, 3,, @aLogErro, , { "C0R", "C0R_CODREC", nRecno } )
	EndIf
	If !Empty(C0R->C0R_DETREC)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C0R->C0R_DETREC
		xValRegTab( "C6S", cChave, 3,, @aLogErro, , { "C0R", "C0R_DETREC", nRecno } )
	EndIf
	If !Empty(C0R->C0R_CODPRD)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C0R->C0R_CODPRD
		xValRegTab( "C6U", cChave, 3,, @aLogErro, , { "C0R", "C0R_CODPRD", nRecno } )
	EndIf
	If !Empty(C0R->C0R_TIPDOC)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C0R->C0R_TIPDOC
		xValRegTab( "C6T", cChave, 3,, @aLogErro, , { "C0R", "C0R_TIPDOC", nRecno } )
	EndIf
	If !Empty(C0R->C0R_CDPART)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C0R->C0R_CDPART
		xValRegTab( "C1H", cChave, 5,, @aLogErro, , { "C0R", "C0R_CDPART", nRecno } )
	EndIf
	If !Empty(C0R->C0R_CODBAN)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C0R->C0R_CODBAN
		xValRegTab( "C1V", cChave, 3,, @aLogErro, , { "C0R", "C0R_CODBAN", nRecno } )
	EndIf	
	//--------
	// Combos
	//--------
	If !C0R->C0R_CODDA $ ('0|1')
		Aadd(aLogErro,{"C0R_CODDA","000006", "C0R",nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf	
	
	//Seto tabela para consulta
	C6Q->( DBSetOrder(1) )
	
	cC6QKey := C0R->C0R_ID
	If C6Q->( MsSeek( xFilial( "C6Q" ) + cC6QKey ) )

		Do While C6Q->( !Eof() ) .And. cC6QKey == C6Q->C6Q_ID

			//---------------------
			// Campos obrigatórios
			//---------------------
			If Empty(C6Q->C6Q_CODIGO)
				AADD(aLogErro,{"C6Q_CODIGO","000010", "C0R", nRecno } ) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(C6Q->C6Q_TIPO)
				AADD(aLogErro,{"C6Q_TIPO","000010", "C0R", nRecno } ) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(C6Q->C6Q_VLRCMP)
				AADD(aLogErro,{"C6Q_VLRCMP","000010", "C0R", nRecno } ) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf

			C6Q->( DbSkip() )
		EndDo
	EndIf
	
	//Atualizo o Status do Registro
	cStatus := Iif(Len(aLogErro) > 0, "1", "0" )
	TAFAltStat( "C0R", cStatus )

Else
	AADD(aLogErro,{"C0R_ID","000305","C0R",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados	
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr( aLogErro )
EndIf	

Return( aLogErro )