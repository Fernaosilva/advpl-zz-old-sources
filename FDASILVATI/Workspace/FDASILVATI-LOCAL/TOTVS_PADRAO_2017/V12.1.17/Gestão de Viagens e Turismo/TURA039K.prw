#INCLUDE "TURA039K.ch"
#Include "Totvs.ch"
#Include "FWMVCDef.ch"

/*/{Protheus.doc} TURA039K
Função filtra os itens marcados na conciliação aérea e chama a alteração de Naturezas
@type function
@author osmar.junior
@since 09/08/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Function TURA039K()
Local oModel		:= FwModelActive()
Local oModelG6I		:= oModel:GetModel('G6I_ITENS')
Local aFilter		:= {}

While oModelG6I:SeekLine( {{"TMP_OK",.T.}} )
	If oModelG6I:GetValue("G6I_SITUAC") == "2"
		aAdd( aFilter, oModelG6I:GetValue('G6I_ITEM') )
	EndIf
	
	oModelG6I:SetValue('TMP_OK',.F.) 
End

If !Empty(aFilter)
	TURA039NAT(aFilter)
Else
	Help(,,"Tura39K",,STR0001,1,0) //"Nenhum item marcado, ou itens já aprovados."
EndIf

FwModelActive( oModel )

Return 



/*/{Protheus.doc} TURA039NAT
Função que ativa a alteração de Naturezas na conciliação aérea
@type function
@author osmar.junior
@since 09/08/2017
@version 1.0
@param aFilter, array, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Function TURA039NAT(aFilter)
	Local oModel 		:= FwLoadModel( 'TURA039K' )

	If len(aFilter) > 0
		oModel:GetModel( 'G6I_ITENS' ):SetLoadFilter( { { 'G6I_ITEM', T39Arr2Str( aFilter ), MVC_LOADFILTER_IS_CONTAINED } } )
	EndIf
	
	oModel:SetOperation( MODEL_OPERATION_UPDATE  )
	oModel:SetVldActivate( {|| .T. } )
	oModel:SetCommit( {|oModel|  FwFormCommit( oModel ) } )
	oModel:GetModel('G6J_MASTER'):SetOnlyQuery(.T.)
	oModel:GetModel('G6I_ITENS'):SetOnlyQuery(.T.)
	oModel:Activate()	
	
	FWExecView(STR0002, "TURA039K",4,,{|| .T.},,,,,,,oModel)
	
Return


/*/{Protheus.doc} ModelDef
Modelo para edição de Naturezas na conciliação aérea
@type function
@author osmar.junior
@since 09/08/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function ModelDef()
	Local oModel   	:= Nil
	Local oStruG6J 	:= FWFormStruct( 1, 'G6J', /*bAvalCampo*/, .F. )
	Local oStruG6I 	:= FWFormStruct( 1, 'G6I', /*bAvalCampo*/, .F. )
	Local oStruG3R 	:= FWFormStruct( 1, 'G3R', /*bAvalCampo*/, .F. ) 
	Local oStruG3P 	:= FWFormStruct( 1, 'G3P', /*bAvalCampo*/, .F. )
	Local oStruG48 	:= FWFormStruct( 1, 'G48', /*bAvalCampo*/, .F. )
	Local oStruG4CB	:= FWFormStruct( 1, 'G4C', /*bAvalCampo*/, .F. )
	Local bLoad     := { |oModel| LOAD( oModel ) }
	Local bLinePre	:= { |oModelGrid, nLine, cAction, cField| TA039KLPre(oModelGrid, nLine, cAction, cField) }
	Local xAux		:= {}
	
	// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New('TURA039K', /*bPreValidacao*/, /*bPosValid*/, /*bCommit*/, /*bCancel*/ )
		
	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription( STR0002) //"Naturezas"

	// Adiciona ao modelo uma estrutura de formulário de edição por campo
	oModel:AddFields( 'G6J_MASTER', /*cOwner*/, oStruG6J, /*bPreValidacao*/, /*bPosValidacao*/, bLoad )
	oModel:GetModel( 'G6J_MASTER' ):SetDescription( STR0002 ) //"Naturezas" 

	oModel:AddGrid( 'G6I_ITENS', 'G6J_MASTER', oStruG6I, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G6I_ITENS', {	{ 'G6I_FILIAL', 'xFilial( "G6I" )' 	} ,;
										{ 'G6I_CONCIL', 'G6J_CONCIL'        } } , G6I->( IndexKey( 7 ) ) )
	oModel:GetModel( 'G6I_ITENS' ):SetNoInsertLine( .T. )	
	oModel:GetModel( 'G6I_ITENS' ):SetNoUpdateLine( .T. )	
	oModel:GetModel( 'G6I_ITENS' ):SetNoDeleteLine( .T. )
								
	//Documento de reserva
	oModel:AddGrid( 'G3R_ITENS', 	'G6I_ITENS', oStruG3R, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G3R_ITENS', {	{ 'G3R_FILCON' 	, 'G6I_FILIAL' 			} ,;
										{ 'G3R_CONCIL' 	, 'G6I_CONCIL'        	} ,;
										{ 'G3R_MSFIL'	, 'G6I_FILDR'			} ,;
										{ 'G3R_NUMID'	, 'G6I_NUMID'			} ,;
										{ 'G3R_IDITEM' 	, 'G6I_IDITEM'			} } ,G3R->( IndexKey( 2 ) ) )
	oModel:GetModel( 'G3R_ITENS' ):SetDescription( STR0003) //"Documentos de Reserva"
	oModel:GetModel( 'G3R_ITENS' ):SetNoInsertLine( .T. )		
	oModel:GetModel( 'G3R_ITENS' ):SetNoDeleteLine( .T. )
	
	oModel:AddFields( 'G3P_FIELDS', 'G3R_ITENS', oStruG3P )
	oModel:SetRelation( 'G3P_FIELDS', { { 'G3P_FILIAL', 'G3R_FILIAL' 	} ,;
										{ 'G3P_NUMID' , 'G3R_NUMID' 	} }, G3P->( IndexKey( 1 ) ) )
	oModel:GetModel( 'G3P_FIELDS' ):SetOnlyQuery(.T.)
	oModel:GetModel( 'G3P_FIELDS' ):SetOptional( .T. )

	oModel:AddGrid( 'G48B_ITENS'	, 	'G3R_ITENS', oStruG48, bLinePre, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G48B_ITENS', {	{ 'G48_FILIAL', 'G3R_FILIAL' 	},;
										{ 'G48_NUMID' , 'G3R_NUMID'  	},;
										{ 'G48_IDITEM', 'G3R_IDITEM' 	},;
										{ 'G48_NUMSEQ', 'G3R_NUMSEQ' 	},;
										{ 'G48_STATUS', "'1'" 			},;
										{ 'G48_CLIFOR',  "'2'" 			},;
										{ 'G48_CODAPU',  "''" 			} }, G48->( IndexKey( 1 ) ) )
	oModel:GetModel( 'G48B_ITENS' ):SetDescription( STR0004 ) //"Acordos de Fornecedor"									
	oModel:GetModel( 'G48B_ITENS' ):SetOptional( .T. )
	oModel:GetModel( 'G48B_ITENS' ):SetNoInsertLine( .T. ) 
		
	oModel:AddGrid( "G4CB_ITENS", "G48B_ITENS", oStruG4CB )
	oModel:SetRelation( "G4CB_ITENS", { { "G4C_FILIAL", "G48_FILIAL" },;
										{ "G4C_NUMID", 	"G48_NUMID" },;
										{ "G4C_IDITEM", "G48_IDITEM" },;
										{ "G4C_NUMSEQ", "G48_NUMSEQ" },;
										{ "G4C_APLICA", "G48_APLICA" },;
										{ "G4C_CLIFOR", "'2'" }}, G4C->( IndexKey( 1 ) ) )							
	oModel:GetModel( 'G4CB_ITENS' ):SetOptional( .T. )
	
	//Gatilhos
	xAux := FwStruTrigger( 'G48_NATURE', 'G48_NATURE', 'Tura39KTrg("G48_NATURE")', .F. )
	oStruG48:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	xAux := FwStruTrigger( 'G48_RECCON', 'G48_RECCON', 'Tura39KTrg("G48_RECCON")', .F. )
	oStruG48:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
		
Return oModel



/*/{Protheus.doc} ViewDef
View de alteração de Naturezas na conciliação aérea
@type function
@author osmar.junior
@since 09/08/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function ViewDef()
	Local oStruG6I  := FWFormStruct( 2, 'G6I' )
	Local oStruG6J  := FWFormStruct( 2, 'G6J' )
	Local oStruG3R  := FWFormStruct( 2, 'G3R' )
	Local oStruG48  := FWFormStruct( 2, 'G48' )
	Local oModel   	:= FWLoadModel( "TURA039K" )
	Local oView	   	:= Nil
	
	oStruG6I:SetProperty( "*"			, MVC_VIEW_CANCHANGE	  	, .F.)
	
	oStruG3R:SetProperty( "G3R_NATURE"	, MVC_VIEW_ORDEM	  		, "00")	
	oStruG3R:SetProperty( "*"			, MVC_VIEW_CANCHANGE	  	, .F.)
	oStruG3R:SetProperty( "G3R_NATURE"	, MVC_VIEW_CANCHANGE	  	, .T.)
	
	oStruG48:SetProperty( "G48_RECCON"	, MVC_VIEW_ORDEM	  		, "00")	
	oStruG48:SetProperty( "G48_NATURE"	, MVC_VIEW_ORDEM	  		, "01")			
	oStruG48:SetProperty( "*"			, MVC_VIEW_CANCHANGE	  	, .F.)
	oStruG48:SetProperty( "G48_NATURE"	, MVC_VIEW_CANCHANGE	  	, .T.)
	oStruG48:SetProperty( "G48_RECCON"	, MVC_VIEW_CANCHANGE	  	, .T.)
	oStruG48:RemoveField('G48_OK')
	
	// Cria o objeto de View
	oView := FWFormView():New()

	// Define qual o Modelo de dados será utilizado
	oView:SetModel( oModel )
	
	oView:AddGrid( 'VIEW_G6I', oStruG6I, 'G6I_ITENS' )
	oView:EnableTitleView( "VIEW_G6I", STR0005 ) 			//"Itens da fatura"

	oView:AddGrid( 'VIEW_G3R', oStruG3R, 'G3R_ITENS' )
	oView:EnableTitleView( "VIEW_G3R", STR0003 )//"Documentos de Reserva"
	
	oView:AddGrid( 'VIEW_G48', oStruG48, 'G48B_ITENS' )	
	oView:EnableTitleView( 'VIEW_G48', STR0004 )//"Acordos de Fornecedor"
		
	oView:CreateHorizontalBox( 'BOX_G6I', 30  )
	oView:CreateHorizontalBox( 'BOX_G3R', 30  )
	oView:CreateHorizontalBox( 'BOX_G48', 40 )
	
	oView:SetOwnerView( 'VIEW_G6I', 'BOX_G6I' )
	oView:SetOwnerView( 'VIEW_G3R', 'BOX_G3R' )
	oView:SetOwnerView( 'VIEW_G48', 'BOX_G48' )
		
	oView:AddUserButton(STR0009,STR0010,{|| T039KAltNat() },,,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE}) //"Natureza automática"###"Atualização automática de natureza"
		
Return oView

Static Function T039KAltNat()
	Local aLines	:= FwSaveRows()
	Local nX		:= 0
	Local nY		:= 0
	Local oModel 	:= FwModelActive()	
	Local oModelG6I	:= oModel:GetModel( 'G6I_ITENS' )
	Local oModelG3R	:= oModel:GetModel( 'G3R_ITENS' )
		
	If !Findfunction('U_TURNAT')
		TurHelp( STR0011,STR0012, "T39KNOFUNC" ) //"Ponto de entrada U_TURNAT não consta no RPO."###"Entre em contato com o administrador do ERP."
		Return
		
	Else
		If FwAlertYesNo(STR0013, STR0014) //"Confirma a atualização das naturezas não informadas?"###"Atualização de naturezas"
			For nX := 1 to oModelG6I:Length()
				oModelG6I:GoLine( nX )
				
				For nY := 1 to oModelG3R:Length()
					oModelG3R:GoLine( nY )
				
					TA038AtNat( oModel, oModelG3R:GetValue( 'G3R_MSFIL' ) )
				
				Next
				
			Next
			
		EndIf
		
	EndIf
		
	FwRestRows( aLines )	
		
Return

/*/{Protheus.doc} Load
Função para carga inicial do modelo
@type function
@author osmar.junior
@since 09/08/2017
@version 1.0
@param oMdl, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function Load(oMdl)
	Local aArea	   		:= GetArea()
	Local oStructG6J 	:= oMdl:GetStruct()
	Local aCampos    	:= oStructG6J:GetFields()
	Local aLoad			:= {}
	Local aDados		:= {}
	Local nOperation	:= oMdl:GetOperation()
	Local nX			:= 0	
	Local uValor 		:= Nil
	
	If ( nOperation <> MODEL_OPERATION_INSERT )
		
		For nX := 1 To Len(aCampos)
			If !(aCampos[nX][MODEL_FIELD_VIRTUAL])
				uValor	:= G6J->&( aCampos[nX][MODEL_FIELD_IDFIELD] )
				aAdd( aLoad, uValor )
			Else
				uValor	:= CriaVar( aCampos[nX][MODEL_FIELD_IDFIELD], .F. )
				aAdd( aLoad, uValor )
			EndIf
		Next
		
		aDados:= { aLoad, G6J->( Recno() ) }
	EndIf
	
	RestArea( aArea )
	
Return aDados




/*/{Protheus.doc} Tura39KTrg
Função que centraliza os gatilhos
@type function
@author osmar.junior
@since 10/08/2017
@version 1.0
@param cCampo, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Function Tura39KTrg(cCampo)
	Local nItens	:= 0
	Local oModel	:= FwModelActive()

	If cCampo == 'G48_NATURE'
	
		For nItens := 1 To oModel:GetModel("G4CB_ITENS"):Length()
			oModel:GetModel("G4CB_ITENS"):GoLine(nItens)
			
			If !oModel:GetModel("G4CB_ITENS"):IsDeleted()
				oModel:GetModel("G4CB_ITENS"):LoadValue("G4C_NATUR", oModel:GetModel("G48B_ITENS"):GetValue("G48_NATURE") )
			EndIf
			
		Next nItens
		
	ElseIf cCampo == 'G48_RECCON'
	
		TA039TrRec( oModel:GetModel("G48B_ITENS"):GetValue("G48_RECCON") )
						
	EndIf

Return

/*/{Protheus.doc} TA039KLPre
(long_description)
@type function
@author osmar.junior
@since 10/08/2017
@version 1.0
@param oModelGrid, objeto, (Descrição do parâmetro)
@param nLine, numérico, (Descrição do parâmetro)
@param cAction, character, (Descrição do parâmetro)
@param cField, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Function TA039KLPre(oModelGrid, nLine, cAction, cField)
	Local cModelId		:= oModelGrid:GetId()
	Local lRet 			:= .T.

	If cModelId == 'G48B_ITENS'
	
		If cAction == 'CANSETVALUE'
			If Empty( oModelGrid:GetValue( 'G48_CODACD' ) )
				FwAlertWarning(STR0008,STR0007) //"Nenhum acordo aplicado."###"Ação não permitida."
				lRet := .F.
			ElseIf cField == 'G48_RECCON' .And. oModelGrid:GetValue( 'G48_CLASS' ) == 'C11' .And. oModelGrid:GetValue( 'G48_RECCON' )
				FwAlertWarning(STR0006,STR0007) //"Não é permitido desmarcar acordos do tipo C11 - TAXA DU."###"Ação não permitida."
				lRet := .F.
			EndIf
				
		EndIf
			
	EndIf
		
Return lRet