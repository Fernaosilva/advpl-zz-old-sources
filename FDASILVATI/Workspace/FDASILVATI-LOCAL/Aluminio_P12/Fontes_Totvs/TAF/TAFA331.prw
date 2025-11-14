#Include "Protheus.CH"
#Include "FwMVCDef.CH"
#Include "TAFA331.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} TAFA331

Cadastro de Lançamentos Contabeis(ECD I200).

@Author Evandro dos Santos Oliveira
@Since 10/06/2014
@Version 1.0

*/
//-------------------------------------------------------------------
Function TAFA331()

Local oBrw := FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //"Lançamentos Contábeis"
oBrw:SetAlias( "CFS" )
oBrw:SetMenuDef( "TAFA331" )
CFS->( DBSetOrder( 2 ) )
oBrw:Activate()

Return()

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu.

@Return aRotina - Array com as opcoes de Menu.

@Author Evandro dos Santos Oliveira
@Since 10/06/2014
@Version 1.0

*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}
Local aFuncao := { { "", "TAF331Vld", "2" } }

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0003 Action "VIEWDEF.TAFA331" OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina := xFunMnuTAF( "TAFA331",, aFuncao )
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef

Funcao generica MVC do model.

@Return oModel - Objeto da Model MVC

@Author Evandro dos Santos Oliveira
@Since 10/06/2014
@Version 1.0

/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCFS := FwFormStruct( 1, "CFS" )
Local oStruCHB := FwFormStruct( 1, "CHB" )
Local oModel   := MpFormModel():New( "TAFA331",,, { |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCFS:SetProperty( "*", MODEL_FIELD_VALID, { || lVldModel } )
	oStruCHB:SetProperty( "*", MODEL_FIELD_VALID, { || lVldModel } )
EndIf

oModel:AddFields( "MODEL_CFS", /*cOwner*/, oStruCFS )
oModel:GetModel( "MODEL_CFS" ):SetPrimaryKey( { "CFS_NUMLCT" } )

oModel:AddGrid( "MODEL_CHB" , "MODEL_CFS", oStruCHB )
oModel:GetModel( "MODEL_CHB" ):SetOptional(.T.)
oModel:GetModel( "MODEL_CHB" ):SetUniqueLine( { "CHB_CODCTA", "CHB_CODCUS", "CHB_NUMARQ" } )

oModel:SetRelation( "MODEL_CHB", { { "CHB_FILIAL", "xFilial( 'CHB' )" }, { "CHB_ID", "CFS_ID" } }, CHB->( IndexKey( 1 ) ) )

Return( oModel )

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View.

@Return oView - Objeto da View MVC

@Author Evandro dos Santos Oliveira
@Since 10/06/2014
@Version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "TAFA331" )
Local oStruCFS := FWFormStruct( 2, "CFS" )
Local oStruCHB := FWFormStruct( 2, "CHB" )
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( "VIEW_CFS", oStruCFS, "MODEL_CFS" )
oView:EnableTitleView( "VIEW_CFS", STR0001 ) //"Lançamentos Contábeis"

oView:AddGrid( "VIEW_CHB", oStruCHB, "MODEL_CHB" )
oView:EnableTitleView( "VIEW_CHB", STR0002 ) //"Partidas do Lançamento"

oView:CreateHorizontalBox( "FIELDSCFS", 40 )
oView:CreateHorizontalBox( "CHB", 60 )

oView:SetOwnerView( "VIEW_CFS", "FIELDSCFS" )
oView:SetOwnerView( "VIEW_CHB", "CHB" )

oStruCFS:RemoveField( "CFS_ID" )
oStruCHB:RemoveField( "CHB_IDCODH" )

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel

Gravacao dos dados, executado no momento da confirmacao do modelo.

@Param oModel - Modelo de dados

@Return .T.

@Author Evandro dos Santos Oliveira
@Since 10/06/2014
@Version 1.0

/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation := oModel:GetOperation()

Begin Transaction

	If nOperation == MODEL_OPERATION_UPDATE
		TAFAltStat( "CFS", " " )
	EndIf

	FwFormCommit( oModel )

End Transaction

Return( .T. )

//-------------------------------------------------------------------
/*{Protheus.doc} TAF331Vld

Validacao dos registros de acordo com as regras de integridade e
regras do manual do ECD.

@Param cAlias - Alias da tabela
       nRecno - Recno do registro corrente
       nOpc   - Operacao a ser realizada
       lJob   - Informa se foi chamado por Job

@Return aLogErro - Array com o log de erros da validacao

@Author Evandro dos Santos Oliveira
@Since 10/06/2014
@Version 1.0

*/
//-------------------------------------------------------------------
Function TAF331Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro   	:= {}
Local aDadosUtil 	:= {}
Local cCHBKey		:= ""
Local cStatus    	:= ""

Default lJob := .F.

If CFS->CFS_STATUS $ ( " 1" )

	If Empty( CFS->CFS_NUMLCT )
		aAdd( aLogErro, { "CFS_NUMLCT", "000001", "CFS", nRecno } ) //STR0001 - "Campo inconsistente ou vazio."
	EndIf

	If Empty( CFS->CFS_VLLCTO )
		aAdd( aLogErro, { "CFS_VLCLTO", "000001", "CFS", nRecno } ) //STR0001 - "Campo inconsistente ou vazio."
	EndIf

	If Empty( CFS->CFS_INDLCT )
		aAdd( aLogErro, { "CFS_INDLCT", "000001", "CFS", nRecno } ) //STR0001 - "Campo inconsistente ou vazio."
	ElseIf !( CFS->CFS_INDLCT $ "1|2|3" )
		aAdd( aLogErro, { "CFS_INDLCT", "000002", "CFS", nRecno } ) //STR0002 - "Conteúdo do campo não condiz com as opções possíveis."
	EndIf

	aDadosUtil := { "CFS_NUMLCT" }
	xVldECFReg( "CFS", "REGRA_REGISTRO_DUPLICADO", @aLogErro, aDadosUtil,, 1 )

	cCHBKey	:=	CFS->CFS_ID
	If CHB->( MsSeek( xFilial( "CHB" ) + cCHBKey ) )
	
		Do While !CHB->( Eof() ) .And. cCHBKey == CHB->CHB_ID
		
			//------------------
			// Consultas padrão
			//------------------
			If !Empty( CHB->CHB_CODCTA )
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CHB->CHB_CODCTA
				
				// o retorno da funcao xVldECFTab indica que a chave enviada foi encontrada
				If xVldECFTab( "C1O" , cChave , 3 , , @aLogErro , { "CFS" , "CHB_CODCTA" , nRecno } )
				
					//Verifica se a conta contabil informada eh analitica (regra do ECD)
					If !( C1O->C1O_INDCTA $ "1" )
						Aadd( aLogErro,{ "CHB_CODCTA" , "000124" , "CFS" , nRecno } ) //STR0124 - "O campo 'Cta Contabil' deve representar uma conta analítica."
					Endif
				
				Endif
			
			EndIf
			
			//------------------
			// Consultas padrão
			//------------------
			If !Empty( CHB->CHB_CODCUS )
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CHB->CHB_CODCUS
				xVldECFTab( "C1P" , cChave , 3 , , @aLogErro , { "CFS" , "CHB_CODCUS" , nRecno } )
			EndIf
			
			//------------------
			// Consultas padrão
			//------------------
			If !Empty( CHB->CHB_IDCODH )
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CHB->CHB_IDCODH
				xVldECFTab( "CHC" , cChave , 1 , , @aLogErro , { "CFS" , "CHB_IDCODH" , nRecno } )
			EndIf
			
			//------------------
			// Consultas padrão
			//------------------
			If !Empty( CHB->CHB_CODPAR )
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CHB->CHB_CODPAR
				xVldECFTab( "C1H" , cChave , 5 , , @aLogErro , { "CFS" , "CHB_CODPAR" , nRecno } )
			EndIf
		
			CHB->( DbSkip() )
		
		EndDo
	
	Endif
	
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif( Len( aLogErro) > 0, "1", "0" )
	TAFAltStat( "CFS", cStatus )
	
Else

	aAdd( aLogErro, { "CFS_ID", "000017", "CFS", nRecno } ) //STR0017 - Registro já validado.

EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	VldECFLog( aLogErro )
EndIf

Return( aLogErro )

//---------------------------------------------------------------------
/*/{Protheus.doc} TAF331Valid

Funcionalidade para validação do campo.

@Return	lRet	- Indica se todas as condições foram respeitadas

@Author	Felipe C. Seolin
@Since		31/10/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAF331Valid()

Local cCampo	:=	SubStr( ReadVar(), At( ">", ReadVar() ) + 1 )
Local aArea	:=	CFS->( GetArea() )
Local lRet		:=	.T.

If cCampo == "CFS_INDLCT"

	If FWFldGet( "CFS_INDLCT" ) == "3" //Carga Inicial
		CFS->( DBSetOrder( 3 ) )

		If CFS->( MsSeek( xFilial( "CFS" ) + "3" ) ) .and. CFS->CFS_ID <> FWFldGet( "CFS_ID" )
			Help( ,, "HELP",, STR0004, 1, 0 ) //"Já existe um lançamento do tipo 'Carga Inicial'. Não é permitido a existência de dois lançamentos deste tipo."
			lRet := .F.
		EndIf
	EndIf

EndIf

RestArea( aArea )

Return( lRet )