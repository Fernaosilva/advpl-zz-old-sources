#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "BIXDEFS.ch"
#INCLUDE "BIXQUERYCF.CH"

Static aTables

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOpenQryCFG
Define a estrutura da tabela das queries do agent e realiza a criação,
abertura e ajustes na estrutura da tabela.

@author  Helio Leal
@since   29/09/2015
/*/
//-------------------------------------------------------------------
Function BIXOpenQryCFG()   
	Local oQueryTable	:= Nil
	Local nTable		:= 1
	Local lTableExist	:= .F.

	If ( aTables == Nil )
		//-------------------------------------------------------------------
		// Lista de tabelas do Agent.
		//-------------------------------------------------------------------
		aTables := {}

		//-------------------------------------------------------------------
		// Cria a tabela de configurações das queries do Agent.
		//-------------------------------------------------------------------
		oQueryTable := TBITable():New( "HYD", "HYD" )

		oQueryTable:AddField( TBIField():New( "HYD_NAME" 	, "C" 	, 15 	, 0	))
		oQueryTable:addField( TBIField():New( "HYD_FIELD" 	, "M"	, 10	, 0	)) // Ordem dos campos
		oQueryTable:addField( TBIField():New( "HYD_QUERY" 	, "M"	, 10	, 0	))
		oQueryTable:AddField( TBIField():New( "HYD_TYPE"  	, "C" 	, 01 	, 0	)) // Campo customizado. 1 - Campo, 2 - Consulta, 3 - Customizado
		oQueryTable:AddField( TBIField():New( "HYD_DTALT"  	, "D" 	, 08 	, 0	)) // Data alteração do Usuário.
		oQueryTable:AddField( TBIField():New( "HYD_HRALT"  	, "C" 	, 08 	, 0)) // Hora alteraçãi do usuário.   
		oQueryTable:addIndex( TBIIndex():New( "HYD1"		, {"HYD_NAME"}, .T.) )

		aAdd( aTables, oQueryTable )
	EndIf

	//-------------------------------------------------------------------
	// Abre a tabela.
	//-------------------------------------------------------------------
	For nTable := 1 To Len( aTables )
		If !( aTables[nTable]:lIsOpen() )
			aTables[nTable]:bLogger( {|x| BIXSysOut("BIXOpenQueryCFG", aTables[nTable]:cTablename() + " " + x, INFO )} )
			aTables[nTable]:ChkStruct()
			aTables[nTable]:lPack()
			aTables[nTable]:lOpen()
		EndIf
	Next nTable

	//-------------------------------------------------------------------
	// Carrega modelagem também para a áreas sem conceito.
	//-------------------------------------------------------------------
	BIXLoadModelagem( .T. )

	//-------------------------------------------------------------------
	// Atualiza tabela de consultas.
	//-------------------------------------------------------------------
	BIXChkQueries()
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXQueryCFG
Inicia a tela configuração das queries do Agent

@author  Helio Leal
@since   29/09/2015
/*/
//-------------------------------------------------------------------
Function BIXQueryCF()
	Local oBrowse	:= Nil
	Local oColumn	:= Nil

	If BIXIsTSA( cEmpAnt )
		//----------------------------------------------------------------
		// Inicia/Atualiza as tabelas referentes ao Agent.
		//----------------------------------------------------------------
		BIXOpenQryCFG()

		//-------------------------------------------------------------------
		// Monta a lista de queries do agent.
		//-------------------------------------------------------------------
	  	DEFINE FWMBROWSE oBrowse ALIAS "HYD"
			oBrowse:SetDescription( STR0001 ) // "Cadastro de Consultas do Agent"
			oBrowse:DisableDetails()
			oBrowse:SetUseFilter(.F.)
			oBrowse:SetUseCaseFilter(.F.)

			//-------------------------------------------------------------------
			// Monta a legenda. 
			//-------------------------------------------------------------------  
  			ADD LEGEND DATA {|| HYD->HYD_TYPE == TIPO_CONSULTA		} COLOR "BLUE"	TITLE STR0014 OF oBrowse //"Consulta"
			ADD LEGEND DATA {|| HYD->HYD_TYPE == TIPO_CAMPO 		} COLOR "WHITE"	TITLE STR0013 OF oBrowse //"Campos"
			ADD LEGEND DATA {|| HYD->HYD_TYPE == TIPO_CUSTOM		} COLOR "YELLOW"	TITLE STR0003 OF oBrowse //"Customizado"

			ADD COLUMN oColumn SIZE 20 DATA {|| HYD->HYD_NAME 													}	TITLE STR0044 OF oBrowse //"Tabela"
			ADD COLUMN oColumn SIZE 40 DATA {|| ChooseDescription( AllTrim( HYD->HYD_NAME ), HYD->HYD_TYPE )	}	TITLE STR0002 OF oBrowse //"Sem conceito na linha Protheus" ### "Nome"
			ADD COLUMN oColumn SIZE 25 DATA {|| DToC( HYD->HYD_DTALT ) + " " + HYD->HYD_HRALT					}	TITLE STR0045 OF oBrowse //"Data Alteração"
		ACTIVATE FWBROWSE oBrowse
	Else
		MsgInfo(STR0042, STR0036) // "Não existe licença disponível para TOTVS SMART ANALYTICS" ### "Atenção"
	EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXChkQueries
Atualiza todas as queries da tabela de consultas, exceto as consultas customizadas pelo usuário.

@author  Helio Leal
@since   29/09/2015
/*/
//-------------------------------------------------------------------
Function BIXChkQueries()
	Local aSelects	:= BIXLoadSel() // Carrega selets padrão.
	Local nCont		:= 0
	Local lFound 		:= .F.
	Local lChange		:= .T.

	BIXSysOut("BIXChkQueries", STR0005, INFO ) // "Iniciando atualização das consultas."  

	//-------------------------------------------------------------------
	// Abre tabela de consultas.
	//-------------------------------------------------------------------
	dbSelectArea("HYD")
	HYD->(DbSetOrder(1))

	For nCont := 1 To Len( aSelects )
		lFound := HYD->( dbSeek( AllTrim( aSelects[nCont][1] ) ) )
		lChange := .T.
		If ( lFound )
			//-------------------------------------------------------------------
			// Se tipo for customizado não atualiza consulta automáticamente.
			//------------------------------------------------------------------
			If ( HYD->HYD_TYPE != TIPO_CUSTOM )
				//-------------------------------------------------------------------
				// Verifica se é campo ou consulta.
				//------------------------------------------------------------------
				If HYD->HYD_TYPE == TIPO_CAMPO
					//-------------------------------------------------------------------
					// Verifica se há atualização na query.
					//------------------------------------------------------------------
					If ( Upper( AllTrim ( HYD->HYD_FIELD ) ) == Upper( AllTrim( aSelects[nCont][3] ) ) )					
						lChange := .F.
					EndIf
				Else
					//-------------------------------------------------------------------
					// Verifica se há atualização na query.
					//------------------------------------------------------------------
					If ( Upper( AllTrim ( HYD->HYD_QUERY ) ) == Upper( AllTrim( aSelects[nCont][3] ) ) )					
						lChange := .F.
					EndIf
				EndIf
			Else
				lChange := .F.
			EndIf
		EndIf	
	
		If ( lChange )
			RecLock( "HYD", !lFound )
				HYD->HYD_NAME  	:= aSelects[nCont][1]
				HYD->HYD_TYPE 	:= aSelects[nCont][2]
	
				//-------------------------------------------------------------------
				// Verifica o tipo do select ( Customizado ou Padrão ).
				//-------------------------------------------------------------------
				If aSelects[nCont][2] == TIPO_CAMPO
					//-------------------------------------------------------------------
					// Select padrão é gravado separado por | no campo HYD_FIELD
					//-------------------------------------------------------------------
					HYD->HYD_FIELD := aSelects[nCont][3]
				Else
					//-------------------------------------------------------------------
					// Select customizado é gravado no campo HYD_QUERY. Select gravado por completo.
					//-------------------------------------------------------------------
					HYD->HYD_QUERY := aSelects[nCont][3]
				EndIf
			MsUnlock()
		EndIf
	Next nCont

	BIXSysOut("BIXChkQueries", STR0006, INFO ) // "Atualização das consultas finalizada."
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Define as opções disponíveis no menu do perfil de extração.

@return aRotina Rotinas que serão exibidas no menu. 

@author  Helio Leal
@since   29/09/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.BIXQueryCF" OPERATION 2 ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE STR0008 ACTION "VIEWDEF.BIXQueryCF" OPERATION 3 ACCESS 0 //"Incluir"
	ADD OPTION aRotina TITLE STR0009 ACTION "VIEWDEF.BIXQueryCF" OPERATION 4 ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE STR0010 ACTION "VIEWDEF.BIXQueryCF" OPERATION 5 ACCESS 0 //"Excluir"
	ADD OPTION aRotina TITLE STR0027 ACTION "BIXRestore" OPERATION 3 ACCESS 0 // "Restaurar Todos"
	ADD OPTION aRotina TITLE STR0028 ACTION "BIXRestReg" OPERATION 4 ACCESS 0 // "Restaurar Registro"
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Define o modelo de dados do perfil de extração.
  
@return oModel Modelo de dados. 

@author  Helio Leal
@since   29/09/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel		:= MPFormModel():New( "BIXQUERYCF", /*bPreValidacao*/, /*bPosValidacao*/, { | oModel | BIXCommit( oModel ) } /*bCommit*/, /*bCancel*/ )
	Local oMainStruct 	:= Nil
	Local oFieldsStruct	:= Nil
	Local oSelectStruct	:= Nil

	//-------------------------------------------------------------------
	// Estrutura principal.
	//-------------------------------------------------------------------
	oMainStruct := FWFormModelStruct():New()
	oMainStruct:AddTable("HYD",{"HYD_NAME"}, "Queries")
	oMainStruct:AddIndex(1,"01","HYD_NAME", STR0002 , "" , "" , .T. ) // "Nome"
	oMainStruct:AddField(STR0002, STR0002, "HYD_NAME"	, "C" ,15 , 0 ,/*bValid*/, /*bWhen*/, /*aValues*/ , .T./*lObrigat*/, /*bInit*/, /*lKey*/, .T./*lNoUpd*/,/*lVirtual*/) // "Nome"
	oMainStruct:AddField(STR0011, STR0011, "HYD_TYPE" 	, "C" ,01 , 0 ,/*bValid*/,/*bWhen*/, {'1','2'}/*aValues*/ , /*lObrigat*/, FWBuildFeature( STRUCT_FEATURE_INIPAD, "'1'")/*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) // "Tipo"
	oMainStruct:SetProperty( "HYD_NAME", MODEL_FIELD_VALID, FwBuildFeature(1,"Eval( {|x,y,z| ExistChav('HYD', x:GetValue('HYD_NAME') ) },a,b,c )") )
	oMainStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do grid de campos. 
	//-------------------------------------------------------------------
	oFieldsStruct := FWFormModelStruct():New()
	oFieldsStruct:AddTable("CAMPOS",{"CAMPOS_NOME"}, STR0013) // "Campos"
	oFieldsStruct:AddIndex(1,"01","CAMPOS_NOME",STR0002, "" , "" , .T. ) // "Nome"
	oFieldsStruct:AddField(STR0012, STR0012, "CAMPOS_NOME", "C" ,100, 0 , /*bValid*/,{|oSubModel|VldWhen(oSubModel)} /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/,   /*lVirtual*/) // "Campos da tabela" 
	oFieldsStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do campo de select.
	//-------------------------------------------------------------------
	oSelectStruct := FWFormModelStruct():New()
	oSelectStruct:AddTable("HYD",{"HYD_QUERY"}, STR0014) // "Consulta"
	oSelectStruct:AddIndex(1,"01","HYD_QUERY", STR0014 , "", "", .T. )
	oSelectStruct:AddField(STR0014, STR0014, "HYD_QUERY", "M" ,10 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , /*lObrigat*/, /*bInit*/, /*lKey*/, /*lNoUpd*/,/*lVirtual*/)
	oSelectStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do modelos de dados.
	//-------------------------------------------------------------------
	oModel:AddFields( "MODEL_MAIN", /*cOwner*/, oMainStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/)
	oModel:AddGrid( "MODEL_CAMPOS"		, "MODEL_MAIN", oFieldsStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, {||{}}/*bLoad*/ )
	oModel:AddFields( "MODEL_CONSULTA", "MODEL_MAIN", oSelectStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/)

    //-------------------------------------------------------------------
	// Chave primária da tabela principal do modelo.
	//-------------------------------------------------------------------
	oModel:SetPrimaryKey( { "HYD_NAME" } )

	//-------------------------------------------------------------------
	// Descrição dos modelos de dados.
	//-------------------------------------------------------------------
	oModel:SetDescription( STR0041 ) // "Queries do Agent"
	oModel:GetModel( "MODEL_CAMPOS" ):SetDescription( STR0013 ) // "Campos"
	oModel:GetModel( "MODEL_CONSULTA" ):SetDescription( STR0014 ) // "Consulta"

	//-------------------------------------------------------------------
	// Carga dos grids na ativação do modelo de dados.
	//-------------------------------------------------------------------
	oModel:SetActivate( { |oModel| BIXLoadFlds( oModel ), oModel:lModify := .F. } )
	oModel:getModel('MODEL_CAMPOS'):SetOptional(.T.)
	oModel:getModel('MODEL_CONSULTA'):SetOptional(.T.)
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCommit
Realiza a gravação da tabela de queries do agent das informações disponíveis
no modelo de dados do perfil de extração. 

@param oModel Objeto do modelo de dados do perfil de extração. 

@author  Helio Leal
@since   30/09/2015
/*/
//-------------------------------------------------------------------
Static Function BIXCommit( oModel )
	Local oModelCampos	:= oModel:GetModel( "MODEL_CAMPOS" )
	Local oModelQuery		:= oModel:GetModel( "MODEL_CONSULTA" )
	Local aCampos			:= {}
	Local nOperation 		:= oModel:GetOperation()
	Local nCampos			:= 1
	Local lInsert			:= .T.
	Local lOk				:= .T.

	Begin Transaction
		If ( nOperation == MODEL_OPERATION_DELETE )
			//-------------------------------------------------------------------
			// Remove a Query cadastrada. 
			//------------------------------------------------------------------- 
			If ( HYD->HYD_TYPE == TIPO_CUSTOM )
				RecLock( "HYD", .F. )
					DBDelete()
				MsUnlock()
			Else
				lOk := .F.
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", "Atenção", "Não é possível deletar queries padrão do sistema.", "", "") //"A expressão não retorna uma data." ### "Por favor, informe uma expressão de data. As funções Date(), SToD() e CTod() podem ser utilizadas."       
			EndIf
		Else
			RecLock( "HYD", ( nOperation == MODEL_OPERATION_INSERT ) )
				HYD->HYD_NAME := oModel:GetValue( "MODEL_MAIN", "HYD_NAME" )
				HYD->HYD_TYPE		:= TIPO_CUSTOM // 1 - Campo ou 2 - Consulta ou 3 - Customizado
				HYD->HYD_DTALT 	:= Date()
				HYD->HYD_HRALT 	:= Time()

				//-------------------------------------------------------------------
				// Alimenta HYD_FIELD.
				//-------------------------------------------------------------------
				For nCampos := 1 To oModelCampos:Length()
			   		oModelCampos:GoLine(nCampos)

			   		If !Empty( oModelCampos:GetValue("CAMPOS_NOME") )
						aAdd( aCampos, AllTrim( oModelCampos:GetValue("CAMPOS_NOME") ) )
					EndIf
				Next nCampos

				HYD->HYD_FIELD := cBIConcatWSep( ",", aCampos )

				//-------------------------------------------------------------------
				// Alimenta campo de query.
				//-------------------------------------------------------------------
				HYD->HYD_QUERY := oModelQuery:GetValue("HYD_QUERY")
			MsUnlock()
		EndIf
	End Transaction
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Define a interface do perfil de extração.
  
@return oView Interface das queries do agent. 

@author  Helio Leal
@since   29/09/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oView 			:= FWFormView():New()
	Local oModel 			:= FWLoadModel( "BIXQUERYCF" )
	Local oMainStruct	   	:= oModel:GetModel("MODEL_MAIN"):GetStruct()
	Local oFieldsStruct 	:= oModel:GetModel("MODEL_CAMPOS"):GetStruct()
	Local oSelectStruct		:= oModel:GetModel("MODEL_CONSULTA"):GetStruct()
	Local oViewMainStruct	:= Nil
	Local oViewCampoStruct	:= Nil
	Local oViewSelectStruct	:= Nil

	//-------------------------------------------------------------------
	// Estrutura principal.
	//-------------------------------------------------------------------
	oViewMainStruct	:= FWFormViewStruct():New()
	oViewMainStruct:AddField("HYD_NAME"  	,"01",oMainStruct:GetProperty("HYD_NAME"	,MODEL_FIELD_TITULO),oMainStruct:GetProperty("HYD_NAME"	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:AddField("HYD_TYPE"	,"02",oMainStruct:GetProperty("HYD_TYPE"	,MODEL_FIELD_TITULO),oMainStruct:GetProperty("HYD_TYPE"	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"N" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,{"1=" + STR0013, "2="+ STR0014}/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/) //"Campos" ### //"Consulta"
	oViewMainStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do grid de campos.
	//-------------------------------------------------------------------
	oViewCampoStruct	:= FWFormViewStruct():New()
	oViewCampoStruct:AddField("CAMPOS_NOME"    	,"01",oFieldsStruct:GetProperty("CAMPOS_NOME"    ,MODEL_FIELD_TITULO),oFieldsStruct:GetProperty("CAMPOS_NOME"   ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.T./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewCampoStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do campo de select.
	//-------------------------------------------------------------------
	oViewSelectStruct	:= FWFormViewStruct():New()
	oViewSelectStruct:AddField("HYD_QUERY"    	,"01",oSelectStruct:GetProperty("HYD_QUERY"    ,MODEL_FIELD_TITULO),oSelectStruct:GetProperty("HYD_QUERY"   ,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"M" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,.T./*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewSelectStruct:Activate()

	//-------------------------------------------------------------------
	// Modelo utilizado pela camada de visualização.
	//-------------------------------------------------------------------
	oView:SetModel( oModel )

	//-------------------------------------------------------------------
	// Estrutura da camada de visualização.
	//-------------------------------------------------------------------
	oView:AddField( "VIEW_MAIN"		, oViewMainStruct	, "MODEL_MAIN" 		)
	oView:AddGrid( "VIEW_CAMPOS"	, oViewCampoStruct	, "MODEL_CAMPOS" 	)
	oView:AddField( "VIEW_CONSULTA"	, oViewSelectStruct	, "MODEL_CONSULTA" 	)

	oView:AddOtherObject("VIEW_BTN_CONTROL", {|oPanel| BIXBtnCtrl( oPanel, oView )})

	//-------------------------------------------------------------------
	// Definição da tela para a disposição dos componentes.
	//-------------------------------------------------------------------	
	oView:CreateHorizontalBox( "BOX_GERAL"	, 20	)
	oView:CreateHorizontalBox( "BOX_CAMPOS"	, 40	)
	oView:CreateHorizontalBox( "INFERIOR"	, 40	)

	oView:CreateVerticalBox( 'SUPERIOR'	, 100, 'BOX_GERAL'	)
	oView:CreateVerticalBox( 'MEIO'		, 90, 'BOX_CAMPOS'	)
	oView:CreateVerticalBox( 'MEIO_ESQ'	, 10, 'BOX_CAMPOS'	)

	//-------------------------------------------------------------------
	// Posicionamento dos componentes em tela.
	//-------------------------------------------------------------------
	oView:SetOwnerView( "VIEW_MAIN"			, "SUPERIOR")
	oView:SetOwnerView( "VIEW_CAMPOS"		, "MEIO"	)
	oView:SetOwnerView( "VIEW_CONSULTA"		, "INFERIOR")
	oView:SetOwnerView( "VIEW_BTN_CONTROL"	, "MEIO_ESQ")

	//-------------------------------------------------------------------
	// Títulos das sessões.
	//-------------------------------------------------------------------
	oView:EnableTitleView("VIEW_MAIN"		, "Genérico" 	)
	oView:EnableTitleView("VIEW_CAMPOS"		, "Campos" 		)
	oView:EnableTitleView("VIEW_CONSULTA"	, "Consulta" 	)

	//-------------------------------------------------------------------
	// Tenta carregar campos para a Grid de campos.
	//-------------------------------------------------------------------
    oView:SetFieldAction( "HYD_NAME"  , { |oView, cIDView, cField, xValue| BIXTblLoad( oView, cIDView, cField, xValue ) } )

 	//-------------------------------------------------------------------
	// Ação do botão confirmar.
	//-------------------------------------------------------------------
    oView:SetCloseOnOk( { || .T. } )
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLoadFlds
Carrega o conteúdo da lista de campos.

@param oModel Objeto do modelo de dados das queries do Agent.

@author  Helio Leal
@since   30/09/2015
/*/
//-------------------------------------------------------------------
Static Function BIXLoadFlds( oModel )
	Local oModelCampos		:= oModel:GetModel("MODEL_CAMPOS")
	Local oModelConsulta	:= oModel:GetModel("MODEL_CONSULTA")
	Local nCont				:= 1
	Local nOperation		:= oModel:GetOperation() 
	Local lMarked			:= .T. 	
	Local lAddLine			:= .F.
	Local cValue			:= ""
	Local aCampos			:= {}

	If nOperation != MODEL_OPERATION_INSERT
		//-------------------------------------------------------------------
		// Carrega HYD_FIELD
		//-------------------------------------------------------------------
		cValue := BIXGetValue( "HYD_FIELD", "C",, oModel:GetValue( "MODEL_MAIN", "HYD_NAME" ) )
		aCampos := aBIToken( cValue, "," )

		//-------------------------------------------------------------------
		// Alimenta GRID de campos.
		//-------------------------------------------------------------------
		For nCont := 1 To Len( aCampos )
			If ( lAddLine )
				oModelCampos:AddLine(.T.)
				oModelCampos:GoLine( oModelCampos:Length() )
			EndIf

			If !( nOperation == MODEL_OPERATION_DELETE )
				oModelCampos:LoadValue( "CAMPOS_NOME"	   	, aCampos[nCont] )
	 		Else
				oModelCampos:ForceValue( "CAMPOS_NOME"	, aCampos[nCont] )
	 		EndIf

	 		lAddLine := .T.
		Next nCont
		
		//-------------------------------------------------------------------
		// Restaura propriedades do modelo. 
		//-------------------------------------------------------------------
		oModelCampos:GoLine(1)

		//-------------------------------------------------------------------
		// Carrega HYD_QUERY
		//-------------------------------------------------------------------
		cValue := BIXGetValue( "HYD_QUERY", "C",, oModel:GetValue( "MODEL_MAIN", "HYD_NAME" ) )
		
		//-------------------------------------------------------------------
		// Delete deve usar ForceValue.
		//-------------------------------------------------------------------
		If !( nOperation == MODEL_OPERATION_DELETE )
			oModelConsulta:LoadValue( "HYD_QUERY", cValue )
 		Else
			//oModelConsulta:ForceValue( "HYD_QUERY", cValue )
 		EndIf
	EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetValue
Recupera um valor de um campo de uma determinada tabela.

@param cFld   		Campos a receber seu valor recuperado.
@param Type  		Tipo esperado para a  conversão do campo.
@param uDefault 	Valor padrão que será assumido.
@param cValue		Valor de busca.
@param nOrder		Ordem do índice
 
@return uValue Valor transformado no tipo desejado. 

@author  Helio Leal
@since   30/09/2015
/*/
//-------------------------------------------------------------------
Function BIXGetValue( cFld, cType, uDefault, cValue, nOrder )
	Local uValue 		:= Nil
	Local nPos			:= 0
	Local lFound		:= .T.

	Default cType 		:= "C"
	Default uDefault	:= Nil
	Default cValue		:= ""
	Default nOrder		:= 1

	//-------------------------------------------------------------------
	// Abre tabela.
	//-------------------------------------------------------------------
	dbSelectArea("HYD")
	HYD->(DbSetOrder(1))

	//-------------------------------------------------------------------
	// Posiciona no início da tabela.
	//-------------------------------------------------------------------
	HYD->( dbGoTop() )

	//-------------------------------------------------------------------
	// Verifica se existe registros na tabela.
	//-------------------------------------------------------------------
	If HYD->( !Eof() )
		If !Empty( cValue )
			lFound := HYD->( DBSeek( cValue ) )
		EndIf
		
		//-------------------------------------------------------------------
		// Verifica se encontrou o registro na tabela.
		//-------------------------------------------------------------------
		If lFound
			nPos := FieldPos( HYD->( cFld ) )

			//-------------------------------------------------------------------
			// Verifica se o campo passado como parâmetro existe.
			//-------------------------------------------------------------------
			If nPos > 0
				Do Case
					//-------------------------------------------------------------------
					// Caso seja String utiliza o trim( limpar espaços ).
					//-------------------------------------------------------------------
					Case cType == "C"
						uValue := AllTrim( xBIConvTo( cType, HYD->( FieldGet( nPos ) ) ) )

					OtherWise
						uValue := xBIConvTo( cType, HYD->( FieldGet( nPos ) ) )

				EndCase

				//-------------------------------------------------------------------
				// Verifica se deve assumir o valor padrão.
				//-------------------------------------------------------------------
				If ( uValue == Nil .And. ! ( uDefault == Nil ) )
					uValue := xBIConvTo( cType, uDefault )
				EndIf
			Else
				BIXSysOut( "BIXGetValue", STR0015 +  cFld + STR0016, ERROR ) // " Campo " // " não existe "
			EndIf
		Else
			BIXSysOut( "BIXGetValue", STR0017 +  cValue + STR0018, ERROR ) // " Registro " // " não encontrado "
		EndIf
	EndIf
Return uValue

//-------------------------------------------------------------------
/*/{Protheus.doc} VldWhen
Valida se o grid deve ou não ficar ativo.

@param oSubModel   	Submodelo (grid).
 
@return lRet Informa se trava ou não o grid. 

@author  Helio Leal
@since   30/09/2015
/*/
//-------------------------------------------------------------------
Static Function VldWhen(oSubModel)
	Local oModel	:= Nil
	Local lRet 		:= .F.

	//-------------------------------------------------------------------
	// Recebe o modelo pai a partir do SubModelo.
	//-------------------------------------------------------------------
	oModel := oSubModel:getmodel()

	//-------------------------------------------------------------------
	// Recebe se é padrão ou customizado.
	//-------------------------------------------------------------------
	lRet := oModel:GetValue("MODEL_MAIN","HYD_TYPE") == "1"
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBtnCtrl
Cria os botões de controle(Subir campo, subir para o topo, descer campo, descer para o último)

@param oPanel	Painel onde se encontrará os botões
@param oView		Objeto visual. 

@author  Helio Leal
@since   01/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXBtnCtrl( oPanel, oView )
	Local oModel		:= FWModelActive()
	Local oFont			:= Nil
	Local oBtn			:= Nil

	DEFINE FONT oFont NAME "ARIAL" SIZE 0,-10 BOLD
	oPanel:Align := CONTROL_ALIGN_RIGHT

	//-------------------------------------------------------------------
	// Cria os botões de controle do GRID de campos.
	//-------------------------------------------------------------------	
	@10 ,03 Button oBtn PROMPT  STR0019 Size 60,20 Pixel Action BIXGridCtrl( oView, SUBIR_TODOS ) Pixel Of oPanel // "Subir Todos"
	@35 ,03 Button oBtn PROMPT  STR0020 Size 60,20 Pixel Action BIXGridCtrl( oView ) Pixel Of oPanel // "Subir"
	@60 ,03 Button oBtn PROMPT  STR0021 Size 60,20 Pixel Action BIXGridCtrl( oView, DESCER ) Pixel Of oPanel // "Descer"
	@85 ,03 Button oBtn PROMPT  STR0022 Size 60,20 Pixel Action BIXGridCtrl( oView, DESCER_TODOS ) Pixel Of oPanel // "Descer Todos"
	@110,03 Button oBtn PROMPT  STR0023 Size 60,20 Pixel Action BIXGridCtrl( oView, DELETAR_LINHA ) Pixel Of oPanel // "Deletar linha"
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGridCtrl
Controla operações no grid de campos (Subir campo, subir para o topo, descer campo, descer para o último)

@param oView		Objeto visual. 
@param nOperation	Tipo de operação a ser efetuada (subir todos, subir, descer, descer todos)

@author  Helio Leal
@since   01/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXGridCtrl( oView, nOperation )
	Local oModel		:= FWModelActive()
	Local oModelCampos 	:= oModel:GetModel( "MODEL_CAMPOS" )
	Local nEntity		:= 1
	Local cValueSubs	:= ""
	Local nOp 			:= oModel:GetOperation() // Operação de menu.

	Default nOperation := SUBIR

	//-------------------------------------------------------------------
	// Se operação não for view deixa efetuar a mudança de campos.
	//-------------------------------------------------------------------
	If nOp != MODEL_OPERATION_VIEW
		If !oModelCampos:IsEmpty()
			Do Case
				Case nOperation == DELETAR_LINHA
					//-------------------------------------------------------------------
					// Coloca a linha do GRID como vazia e a deleta. só assim ela será realmente deletada.
					//-------------------------------------------------------------------
					oModelCampos:SetValue("CAMPOS_NOME", "")
					oModelCampos:DeleteLine()
				Case nOperation == DESCER_TODOS
					oModelCampos:LineShift( oModelCampos:GetLine(), oModelCampos:GetQTDLine() )
				Case nOperation == DESCER
					oModelCampos:LineShift( oModelCampos:GetLine(), oModelCampos:GetLine()+1 )
				Case nOperation == SUBIR_TODOS
					oModelCampos:LineShift( oModelCampos:GetLine(), 1 )
				OtherWise // Subir uma linha.
					oModelCampos:LineShift( oModelCampos:GetLine(), oModelCampos:GetLine()-1 )
			EndCase

			//-------------------------------------------------------------------
			// Tratamento abaixo criado pois quando a modificação nos registros
			// Apenas de subida ou descida de campos do grid o modelo não entende que houve
			// alteração e não deixa atualizar aparecendo que nada foi modificado.
			//-------------------------------------------------------------------
			cValueSubs := oModel:GetValue("MODEL_MAIN", "HYD_TYPE")
			oModel:SetValue("MODEL_MAIN", "HYD_TYPE", "")
			oModel:SetValue("MODEL_MAIN", "HYD_TYPE", cValueSubs)
		Else
			BIXSysOut("BIXGridCtrl", STR0024, INFO ) // "Campos da tabela estão vazio."
		EndIf
	EndIf

	//-------------------------------------------------------------------
	// Atualiza a interface.
	//-------------------------------------------------------------------
	oView:Refresh("VIEW_CAMPOS")

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTblLoad
Responsável por carregar os grids com os campos da tabelas digitada no nome.

@param oView	Objeto visual.
@param cIDView	Identificador do objeto visual.
@param cField	Identificador do campo do objeto visual.
@param xValue	Valor do campo do objeto visual.

@author  Helio Leal
@since   02/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXTblLoad( oView, cIDView, cField, xValue )
	Local oModel		:= oView:oModel:GetModel( "MODEL_MAIN" )
	Local oModelCampos	:= oView:oModel:GetModel( "MODEL_CAMPOS" )
	Local oTable		:= Nil
	Local nCont			:= 1
	Local nOperation	:= oModel:GetOperation()
	Local lAddLine		:= .F.
	Local lPadrao		:= .F.
	Local aCampos		:= {}
	Local aStruct		:= {}
	Local cTableName	:= oModel:GetValue("HYD_NAME")
	Local cError		:= ""
	Local bError		:= ErrorBlock( {|oError| cError := oError:Description + oError:ErrorStack } )

	If nOperation == MODEL_OPERATION_INSERT
		lPadrao := oModel:GetValue("HYD_TYPE" ) == TIPO_CAMPO

		If lPadrao
			If ! ( BIXBELinkFSD() == 0 )
				oTable := TBITable():New( cTableName, cTableName )
				If oTable:lExists()
					BEGIN SEQUENCE
						//-------------------------------------------------------------------
						// Abre a tabela corrente da Fluig Smart Data.
						//-------------------------------------------------------------------
						DBUseArea( .T., "TOPCONN", cTableName, cTableName, .T., .T. )
						dbGoTop()
	
						//-------------------------------------------------------------------
						// Estrutura de campos da tabela aberta.
						//-------------------------------------------------------------------
						aStruct := dbStruct()
	
						//-------------------------------------------------------------------
						// Varro a estrutura da tabela e adiciono os campos no grids de campos.
						//-------------------------------------------------------------------
						For nCont := 1 To Len( aStruct )
							If ( lAddLine )
								oModelCampos:AddLine(.T.)
								oModelCampos:GoLine( oModelCampos:Length() )
							EndIf
	
							oModelCampos:LoadValue( "CAMPOS_NOME", aStruct[nCont][FIELD_NAME] )
	
					 		lAddLine := .T.
						Next nCont
	
						//-------------------------------------------------------------------
						// Restaura propriedades do modelo.
						//-------------------------------------------------------------------
						oModelCampos:GoLine(1)
					END SEQUENCE
					ErrorBlock( bError )
					
					If !Empty(cError)
						BIXSysOut( "BIXTblLoad", STR0026, ERROR ) // "Não foi possível carregar a tabela informada."
					EndIf
				Else
					BIXSysOut("BIXTblLoad", STR0025, INFO ) // "Tabela digitada no campo nome não existe na Fluig Smart Data."
				EndIf
				BIXBEUnlinkFSD()
			EndIf
		EndIf
	EndIf

	//-------------------------------------------------------------------
	// Atualiza a interface. 
	//-------------------------------------------------------------------  
	oView:Refresh("MODEL_CAMPOS") 
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetQrys
Recebe todas as queries da tabela de queries (HYD).
  
@return aRet no formato { {"tabela", "campos", "query", "tipo"}, {"tabela", "campos", "query", "tipo"} }

@author  Helio Leal
@since   05/10/2015
/*/
//-------------------------------------------------------------------
Function BIXGetQrys()
	Local aRet := {}

	//----------------------------------------------------------------
	// Inicia/Atualiza as tabelas referentes ao Agent.
	//----------------------------------------------------------------
	BIXOpenQryCFG()
	
	//-------------------------------------------------------------------
	// Define ordem da tabela.
	//-------------------------------------------------------------------
	HYD->(DbSetOrder(1))

	//-------------------------------------------------------------------
	// Posiciona no início da tabela.
	//-------------------------------------------------------------------
	HYD->( dbGoTop() )

	//-------------------------------------------------------------------
	// Enquanto houver registros na tabela.
	//-------------------------------------------------------------------
	While HYD->( !Eof() )
		aAdd(aRet, { HYD->HYD_NAME, HYD->HYD_FIELD, HYD->HYD_QUERY, HYD->HYD_TYPE })

		HYD->( DbSkip() )
	EndDo
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRestore
Opção de menu para restaurar todos os registros/queries para padrão de fábrica.

@author  Helio Leal
@since   20/10/2015
/*/
//-------------------------------------------------------------------
Function BIXRestore()

	If ( MsgYesNo( STR0037 + LF + STR0038, STR0031 ) ) // "Deseja restaurar todos os registros ?" ### " Esta opção irá restaurar todos os registros da tabela, ou seja, se você tiver efetuado alguma alteração nesses registros, ela será perdida" ### "Cuidado"  
		BIXSysOut("BIXRestore", STR0039, INFO ) // "Iniciando restauração/atualização dos registros"

		//-------------------------------------------------------------------
		// Executa a restauração.
		//-------------------------------------------------------------------
		Processa({|| BIXQryRest(.T.) }, STR0033, STR0034, .F.) // "Restauração sendo efetuada" ### "Processando, por favor aguarde..." 
		
		MsgInfo(STR0035, STR0036) // "Restauração/Atualização concluída com sucesso." ### "Atenção" 
		BIXSysOut("BIXRestore", STR0035, INFO ) // "Restauração/Atualização concluída com sucesso."
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXQryRest
Rotina restaura um ou mais registros para padrão de fábrica.

@Param lAll booleano, se colocado como true irá restaurar todos os registros, caso colocado como false irá restaurar apenas o cTable.
@Param cTable String, tabela a ser restaurada, só será considerada caso a primeira posição seja passada como falsa.

@author  Helio Leal
@since   20/10/2015
/*/
//------------------------------------------------------------------
Function BIXQryRest(lAll, cTable)
	Local aSelects	:= BIXLoadSel()
	Local nCont		:= 0
	Local lIns		:= .F.
	Local nPos		:= 0

	Default lAll 	:= .T.
	Default cTable 	:= ""

	//----------------------------------------------------------------
	// Coloca quantidade de selects a serem processados no Gauge.
	//----------------------------------------------------------------
	ProcRegua( Len( aSelects ) )
	
	//----------------------------------------------------------------
	// Inicia/Atualiza as tabelas referentes ao Agent.
	//----------------------------------------------------------------
	BIXOpenQryCFG()

	//-------------------------------------------------------------------
	// Define ordem da tabela.
	//-------------------------------------------------------------------
	HYD->(DbSetOrder(1))

	If lAll
		//-------------------------------------------------------------------
		// Varre selects que serão restaurados.
		//-------------------------------------------------------------------
		For nCont := 1 To Len( aSelects )
			IncProc( STR0040 + aSelects[nCont][1] ) // "Entidade: "
			lIns := !( DBSeek( aSelects[nCont][1] ) )

			RecLock( "HYD", lIns )
				If lIns
					HYD->HYD_NAME  	:= aSelects[nCont][1]
				EndIf

				HYD->HYD_TYPE 	:= aSelects[nCont][2]
				HYD->HYD_DTALT	:= CToD("")	
				HYD->HYD_HRALT	:= ""			
				//-------------------------------------------------------------------
				// Verifica o tipo do select ( Query ou Campo ).
				//-------------------------------------------------------------------
				If aSelects[nCont][2] == TIPO_CAMPO
					//-------------------------------------------------------------------
					// Select campo é gravado separado por ',' no campo HYD_FIELD
					//-------------------------------------------------------------------
					HYD->HYD_FIELD := aSelects[nCont][3]
					HYD->HYD_QUERY := ""
				Else
					//-------------------------------------------------------------------
					// Select query é gravado no campo HYD_QUERY. Select gravado por completo.
					//-------------------------------------------------------------------
					HYD_QUERY := aSelects[nCont][3]
					HYD->HYD_FIELD := ""
				EndIf
			MsUnlock()
		Next nCont
	Else
		nPos := aScan(aSelects, { |aX| AllTrim( aX[1] ) == AllTrim( cTable ) })

		If nPos > 0
			IncProc( STR0040 + aSelects[nPos][1] ) // "Entidade: "
			lIns := !( DBSeek( aSelects[nPos][1] ) )

			RecLock( "HYD", lIns )
				If lIns
					HYD->HYD_NAME  	:= aSelects[nPos][1]
				EndIf

				HYD->HYD_TYPE 	:= aSelects[nPos][2]
				HYD->HYD_DTALT	:= CToD("")
				HYD->HYD_HRALT	:= ""
				//-------------------------------------------------------------------
				// Verifica o tipo do select ( Query ou Campo ).
				//-------------------------------------------------------------------
				If aSelects[nPos][2] == TIPO_CAMPO
					//-------------------------------------------------------------------
					// Select campo é gravado separado por ',' no campo HYD_FIELD
					//-------------------------------------------------------------------
					HYD->HYD_FIELD := aSelects[nPos][3]
					HYD->HYD_QUERY := ""
				Else
					//-------------------------------------------------------------------
					// Select query é gravado no campo HYD_QUERY. Select gravado por completo.
					//-------------------------------------------------------------------
					HYD_QUERY := aSelects[nPos][3]
					HYD->HYD_FIELD := ""
				EndIf
			MsUnlock()
		EndIf
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RestReg
Opção de menu utilizada para restaurar apenas um registro da tabela de queries.

@author  Helio Leal
@since   20/10/2015
/*/
//------------------------------------------------------------------
Function BIXRestReg()

	If ( MsgYesNo( STR0029 + LF + STR0030, STR0031) ) // "Deseja restaurar este registro ? " ### " Esta opção irá restaurar todas as informações sobre este registro, ou seja, se você tiver efetuado alguma alteração nos campos ou na consulta, ela será perdida" ### "Cuidado"
		BIXSysOut("RestReg", STR0032 + HYD->HYD_NAME, INFO ) // "Iniciando restauração/atualização do registro "

		//-------------------------------------------------------------------
		// Executa a restauração.
		//-------------------------------------------------------------------
		Processa({|| BIXQryRest(.F., HYD->HYD_NAME) }, STR0033, STR0034, .F.) // "Restauração sendo efetuada" ### "Processando, por favor aguarde..."
		
		MsgInfo(STR0035, STR0036) // "Restauração/Atualização concluída com sucesso." ### "Atenção" 
		BIXSysOut("RestReg", STR0035, INFO ) // "Restauração/Atualização concluída com sucesso."
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ChooseDescription
Função Estática verifica a descrição correta a ser adicionada na tela de configuração de consultas, na coluna Nome.

@param cTable = Nome da tabela
@param cType = Tipo de registro
@return String com o valor a ser adicionado na coluna nome.
@author  Helio Leal
@since   01/06/2016
/*/
//-------------------------------------------------------------------
Static Function ChooseDescription( cTable, cType )
	Local cDescription 	:= ""

	cDescription := BIXGetEntName( cTable )

	//-------------------------------------------------------------------
	// Retorna a descrição a ser apresentada.
	//-------------------------------------------------------------------
	If ( Empty( cDescription ) )
		If ( cTable == "HJK" )
			cDescription := STR0047 // "Configurações"
		Else
			If ( cType == TIPO_CUSTOM )
				cDescription := STR0048 // "Tabela Customizada"
			Else
				cDescription := STR0046 // "Sem conceito na linha Protheus"
			EndIf
		EndIf
	EndIf
Return cDescription
