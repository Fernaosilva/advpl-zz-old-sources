#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA232.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA232
Cadastro MVC para atender o registro S-1010 (Tabela de Rúbricas) do e-Social.

@author Leandro Prado
@since 19/08/2013
@version 1.0

/*/
//------------------------------------------------------------------- 
Function TAFA232()

Local oBrw			as object
Local cTitulo		as character
Local cMensagem	as character

oBrw		:= FWmBrowse():New()
cTitulo	:= ""
cMensagem	:= ""

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0006 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0007 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription( STR0001 ) //Tabela de Rúbricas
	oBrw:SetAlias( 'C8R')
	oBrw:SetMenuDef( 'TAFA232' )
	
	oBrw:SetFilterDefault( "C8R_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "C8R_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
	oBrw:AddLegend( "C8R_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
	oBrw:AddLegend( "C8R_EVENTO == 'E' ", "RED", "Registro Excluído" )
	
	
	oBrw:Activate()

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 19/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF232Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf232Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C8R', 'TAFA232' )" , "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'C8R', 'S-1010' , 'evtTabRubrica' , 'TAF232Xml' )" , "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA232' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA232" , , aFuncao)
EndIf

Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 19/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruC8R	as object // Cria a estrutura a ser usada no Modelo de Dados
Local oStruT5N	as object
Local oStruT5Na	as object
Local oModel		as object

oStruC8R := FWFormStruct( 1, 'C8R' )// Cria a estrutura a ser usada no Modelo de Dados
oStruT5N := FWFormStruct( 1, 'T5N' )
oStruT5Na := FWFormStruct( 1, 'T5N' )

oModel := MPFormModel():New('TAFA232',,,{|oModel| SaveModel(oModel)} )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC8R:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

// Inicializa o campo T5N_NINCID com valor de acordo com a Grid
oStruT5N:SetProperty( 'T5N_NINCID' , MODEL_FIELD_INIT ,{| oModel |"01"})
 
oStruT5Na:SetProperty( 'T5N_NINCID' , MODEL_FIELD_INIT ,{| oModel | Iif(oModel:Getid()=='MODEL_T5Nb',"02",Iif(oModel:Getid()=='MODEL_T5Nc',"03","04")) })
oStruT5Na:SetProperty("T5N_EXTDEC",MODEL_FIELD_OBRIGAT,.F.)


// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C8R', /*cOwner*/, oStruC8R)

oModel:AddGrid('MODEL_T5Na', 'MODEL_C8R',oStruT5N)  
oModel:GetModel('MODEL_T5Na'):SetOptional( .T. )
oModel:GetModel('MODEL_T5Na'):SetLoadFilter({{ "T5N_NINCID", "'01'" }})
oModel:GetModel('MODEL_T5Na'):SetUniqueLine({ "T5N_NINCID","T5N_IDPROC" } )

oModel:AddGrid('MODEL_T5Nb', 'MODEL_C8R',oStruT5Na)
oModel:GetModel('MODEL_T5Nb'):SetOptional( .T. )
oModel:GetModel('MODEL_T5Nb'):SetLoadFilter({{ "T5N_NINCID", "'02'" }})
oModel:GetModel('MODEL_T5Nb'):SetUniqueLine({ "T5N_NINCID","T5N_IDPROC" } ) 

oModel:AddGrid('MODEL_T5Nc', 'MODEL_C8R',oStruT5Na)  
oModel:GetModel('MODEL_T5Nc'):SetOptional( .T. )
oModel:GetModel('MODEL_T5Nc'):SetLoadFilter({{ "T5N_NINCID", "'03'" }})
oModel:GetModel('MODEL_T5Nc'):SetUniqueLine({ "T5N_NINCID","T5N_IDPROC" } ) 

oModel:AddGrid('MODEL_T5Nd', 'MODEL_C8R',oStruT5Na)
oModel:GetModel('MODEL_T5Nd'):SetOptional( .T. )
oModel:GetModel('MODEL_T5Nd'):SetLoadFilter({{ "T5N_NINCID", "'04'" }})
oModel:GetModel('MODEL_T5Nd'):SetUniqueLine({ "T5N_NINCID","T5N_IDPROC" } ) 

/*--------------------------------------------------------
        Abaixo realiza-se a amarração das tabelas
----------------------------------------------------------*/
// Define a chave única de gravação das informações
oModel:GetModel( 'MODEL_C8R' ):SetPrimaryKey( { 'C8R_FILIAL' , 'C8R_ID', 'C8R_VERSAO' } )

oModel:SetRelation( 'MODEL_T5Na', {{'T5N_FILIAL',"xFilial('T5N')" },{'T5N_ID','C8R_ID'},{'T5N_VERSAO','C8R_VERSAO'}}, T5N->( IndexKey(1)))
oModel:SetRelation( 'MODEL_T5Nb', {{'T5N_FILIAL',"xFilial('T5N')" },{'T5N_ID','C8R_ID'},{'T5N_VERSAO','C8R_VERSAO'}}, T5N->( IndexKey(1)))
oModel:SetRelation( 'MODEL_T5Nc', {{'T5N_FILIAL',"xFilial('T5N')" },{'T5N_ID','C8R_ID'},{'T5N_VERSAO','C8R_VERSAO'}}, T5N->( IndexKey(1)))
oModel:SetRelation( 'MODEL_T5Nd', {{'T5N_FILIAL',"xFilial('T5N')" },{'T5N_ID','C8R_ID'},{'T5N_VERSAO','C8R_VERSAO'}}, T5N->( IndexKey(1)))

Return oModel             

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 19/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		as object	// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC8R	as object	// Cria a estrutura a ser usada na View
Local oStruT5Na	as object
Local oStruT5Nb	as object
Local oStruT5Nc	as object
Local oStruT5Nd	as object

Local oView		:= FWFormView():New()

oModel		:= FWLoadModel( 'TAFA232' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
oStruC8R	:= FWFormStruct( 2, 'C8R' )// Cria a estrutura a ser usada na View
oStruT5Na	:= FWFormStruct( 2, 'T5N' )
oStruT5Nb	:= FWFormStruct( 2, 'T5N' )
oStruT5Nc	:= FWFormStruct( 2, 'T5N' )
oStruT5Nd	:= FWFormStruct( 2, 'T5N' )

oView		:= FWFormView():New()

/*-------------------------------------------
		     Esrutura da View
---------------------------------------------*/
oStruT5Na:SetProperty( 'T5N_IDPROC', MVC_VIEW_LOOKUP, { || 'C1G' } )
oStruT5Nb:SetProperty( 'T5N_IDPROC', MVC_VIEW_LOOKUP, { || 'C1G' } )
oStruT5Nc:SetProperty( 'T5N_IDPROC', MVC_VIEW_LOOKUP, { || 'C1G' } )
oStruT5Nd:SetProperty( 'T5N_IDPROC', MVC_VIEW_LOOKUP, { || 'C1G' } )

oStruT5Na:RemoveField('T5N_NINCID')
oStruT5Nb:RemoveField('T5N_NINCID')
oStruT5Nc:RemoveField('T5N_NINCID')
oStruT5Nd:RemoveField('T5N_NINCID')

oStruT5Na:RemoveField('T5N_ID')
oStruT5Nb:RemoveField('T5N_ID')
oStruT5Nc:RemoveField('T5N_ID')
oStruT5Nd:RemoveField('T5N_ID')

oStruT5Nb:RemoveField('T5N_EXTDEC')
oStruT5Nc:RemoveField('T5N_EXTDEC')
oStruT5Nd:RemoveField('T5N_EXTDEC')

oView:SetModel( oModel )

oView:AddField( 'VIEW_C8R', oStruC8R, 'MODEL_C8R' )

// Cabeçalho
oView:EnableTitleView( 'VIEW_C8R',  STR0001 ) //Tabela de Rúbricas

// Grid
oView:AddGrid( 'aVIEW_T5N', oStruT5Na, 'MODEL_T5Na' )
oView:AddGrid( 'bVIEW_T5N', oStruT5Nb, 'MODEL_T5Nb' ) 
oView:AddGrid( 'cVIEW_T5N', oStruT5Nc, 'MODEL_T5Nc' )    
oView:AddGrid( 'dVIEW_T5N', oStruT5Nd, 'MODEL_T5Nd' )


/*-----------------------------------------
		   Estrutura do Folder
-------------------------------------------*/
oView:CreateHorizontalBox( 'FIELDSC8R', 70 )

oView:CreateHorizontalBox( 'FIELDST5N', 30 )
oView:CreateFolder("FOLDER_T5N","FIELDST5N") //T5N - Incidências relativas a Rúbrica 

oView:AddSheet("FOLDER_T5N","ABA01",STR0008) //"Processo Contrib. Previd.(CP)"
oView:CreateHorizontalBox("PAINEL_T5Na",100,,,"FOLDER_T5N","ABA01")
oView:AddSheet("FOLDER_T5N","ABA02",STR0009) //"Processo IRRF"
oView:CreateHorizontalBox("PAINEL_T5Nb",100,,,"FOLDER_T5N","ABA02")
oView:AddSheet("FOLDER_T5N","ABA03",STR0010) //"Processo FGTS"
oView:CreateHorizontalBox("PAINEL_T5Nc",100,,,"FOLDER_T5N","ABA03")
oView:AddSheet("FOLDER_T5N","ABA04",STR0011) //"Processo Contrib. Sindical"
oView:CreateHorizontalBox("PAINEL_T5Nd",100,,,"FOLDER_T5N","ABA04")

/*-----------------------------------------
  Amarração para exibição das informações
-------------------------------------------*/
oView:SetOwnerView( 'VIEW_C8R', 'FIELDSC8R' )

oView:SetOwnerView( 'aVIEW_T5N', 'PAINEL_T5Na' ) 
oView:SetOwnerView( 'bVIEW_T5N', 'PAINEL_T5Nb' ) 
oView:SetOwnerView( 'cVIEW_T5N', 'PAINEL_T5Nc' ) 
oView:SetOwnerView( 'dVIEW_T5N', 'PAINEL_T5Nd' ) 


lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	
	oStruT5Na:RemoveField('T5N_IDSUSP')
	oStruT5Nb:RemoveField('T5N_IDSUSP')
	oStruT5Nc:RemoveField('T5N_IDSUSP')
	oStruT5Nd:RemoveField('T5N_IDSUSP')

	xFunRmFStr(@oStruC8R, 'C8R')
	
	xFunRmFStr(@oStruT5Na, 'T5N')
	xFunRmFStr(@oStruT5Nb, 'T5N')
	xFunRmFStr(@oStruT5Nc, 'T5N')
	xFunRmFStr(@oStruT5Nd, 'T5N')

EndIf


Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Leandro Prado
@since 08/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
                     
Local cVerAnt    	as character
Local cProtocolo 	as character
Local cVersao    	as character
Local cEvento		as character  
Local cChvRegAnt	as character
Local nOperation	as object

Local nC8R			as numeric 
Local nT5N			as numeric 

Local aGrava		as array
Local aGravaT5Na 	as array
Local aGravaT5Nb 	as array
Local aGravaT5Nc 	as array
Local aGravaT5Nd 	as array

Local oModelC8R  	as object
Local oModelT5N  	as object

Local lRetorno	as logical

cVerAnt   	:= ""  
cProtocolo	:= ""
cVersao   	:= ""
cEvento	:= ""  
cChvRegAnt	:= ""
nOperation	:= oModel:GetOperation()

nC8R		:= 0   
nT5N		:= 0   

aGrava		:= {}
aGravaT5Na	:= {}
aGravaT5Nb	:= {}
aGravaT5Nc	:= {}
aGravaT5Nd	:= {}

oModelC8R 	:= Nil
oModelT5N 	:= Nil

lRetorno	:= .T.


Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_C8R', 'C8R_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C8R->( DbSetOrder( 5 ) )
	    If C8R->( MsSeek( xFilial( 'C8R' ) + FwFldGet('C8R_ID')+ '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If C8R->C8R_STATUS == "4" 
				
				    
				oModelC8R	:= oModel:GetModel( 'MODEL_C8R' ) 
				oModelT5Na	:= oModel:GetModel( 'MODEL_T5Na' ) 
				oModelT5Nb	:= oModel:GetModel( 'MODEL_T5Nb' ) 
				oModelT5Nc	:= oModel:GetModel( 'MODEL_T5Nc' ) 
				oModelT5Nd	:= oModel:GetModel( 'MODEL_T5Nd' ) 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt	:= oModelC8R:GetValue( "C8R_VERSAO" )				
				cProtocolo	:= oModelC8R:GetValue( "C8R_PROTUL" )				
				cEvento	:= oModelC8R:GetValue( "C8R_EVENTO" )	
				
				If nOperation == MODEL_OPERATION_DELETE .And. cEvento == "E" 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				Else
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas na tela³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC8R := 1 to Len( oModelC8R:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelC8R:aDataModel[ 1, nC8R, 1 ], oModelC8R:aDataModel[ 1, nC8R, 2 ] } )
					Next nC8R	       						
					
					For nT5N := 1 To oModel:GetModel( 'MODEL_T5Na' ):Length()
						oModel:GetModel( 'MODEL_T5Na' ):GoLine(nT5N)
						If !oModel:GetModel( 'MODEL_T5Na' ):IsDeleted()
							aAdd (aGravaT5Na, {oModelT5Na:GetValue('T5N_IDPROC')} ) 
						EndIf
					Next nT5N
					
					For nT5N := 1 To oModel:GetModel( 'MODEL_T5Nb' ):Length()
						oModel:GetModel( 'MODEL_T5Nb' ):GoLine(nT5N)
						If !oModel:GetModel( 'MODEL_T5Nb' ):IsDeleted()
							aAdd (aGravaT5Nb, {oModelT5Nb:GetValue('T5N_IDPROC')} )
						EndIf
					Next nT5N
					
					For nT5N := 1 To oModel:GetModel( 'MODEL_T5Nc' ):Length()
						oModel:GetModel( 'MODEL_T5Nc' ):GoLine(nT5N)
						If !oModel:GetModel( 'MODEL_T5Nc' ):IsDeleted()
							aAdd (aGravaT5Nc, {oModelT5Nc:GetValue('T5N_IDPROC')} )
						EndIf
					Next nT5N
					
					For nT5N := 1 To oModel:GetModel( 'MODEL_T5Nd' ):Length()
						oModel:GetModel( 'MODEL_T5Nd' ):GoLine(nT5N)
						If !oModel:GetModel( 'MODEL_T5Nd' ):IsDeleted()
							aAdd (aGravaT5Nd, {oModelT5Nd:GetValue('T5N_IDPROC')} )
						EndIf
					Next nT5N
		        	
		        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'C8R', '2' ,.F.,FwFldGet("C8R_DTFIN"),FwFldGet("C8R_DTINI"),C8R->C8R_DTINI )
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model³
					//³como Inclusao                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 ) 	
					oModel:Activate()		
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento o usuario ja fez as modificacoes que          ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,³
					//³nao devem ser consideradas agora                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC8R := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C8R", aGrava[ nC8R, 1 ], aGrava[ nC8R, 2 ] )
					Next nC8R
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC8R := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C8R", aGrava[ nC8R, 1 ], aGrava[ nC8R, 2 ] )
					Next nC8R
					
					If ! Empty (aGravaT5Na[1][1]) //Verifica se existe registro na grid para realizar inclusão
						For nT5N := 1 To Len( aGravaT5Na )
							If nT5N > 1
								oModel:GetModel( 'MODEL_T5Na' ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_T5Na", "T5N_IDPROC", aGravaT5Na[nT5N][1])
							oModel:LoadValue( "MODEL_T5Na", "T5N_NINCID", "01")
	
			           Next nT5N
			       EndIf
			       
			       If ! Empty (aGravaT5Nb[1][1])  //Verifica se existe registro na grid para realizar inclusão
						For nT5N := 1 To Len( aGravaT5Nb )
							If nT5N > 1
								oModel:GetModel( 'MODEL_T5Nb' ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_T5Nb", "T5N_IDPROC", aGravaT5Nb[nT5N][1])
							oModel:LoadValue( "MODEL_T5Nb", "T5N_NINCID", "02")
	
			           Next nT5N
					EndIf  
			          
		           If ! Empty (aGravaT5Nc[1][1]) //Verifica se existe registro na grid para realizar inclusão
			           For nT5N := 1 To Len( aGravaT5Nc )
							If nT5N > 1
								oModel:GetModel( 'MODEL_T5Nc' ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_T5Nc", "T5N_IDPROC", aGravaT5Nc[nT5N][1])
							oModel:LoadValue( "MODEL_T5Nc", "T5N_NINCID", "03")
	
			           Next nT5N
					EndIf
		           
					If ! Empty (aGravaT5Nd[1][1])  //Verifica se existe registro na grid para realizar inclusão
			           For nT5N := 1 To Len( aGravaT5Nd )
							If nT5N > 1
								oModel:GetModel( 'MODEL_T5Nd' ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_T5Nd", "T5N_IDPROC", aGravaT5Nd[nT5N][1])
							oModel:LoadValue( "MODEL_T5Nd", "T5N_NINCID", "04")
	
			           Next nT5N
					EndIf
					
				    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()		 
					                                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_C8R', 'C8R_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_C8R', 'C8R_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_C8R', 'C8R_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_C8R', 'C8R_PROTUL', "" )									          				
					
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( 'MODEL_C8R', 'C8R_EVENTO', "E" )
					ElseIf cEvento == "E"
						oModel:LoadValue( 'MODEL_C8R', 'C8R_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_C8R', 'C8R_EVENTO', "A" )  					
					EndIf   					
						FwFormCommit( oModel )
				EndIF
			
			Elseif C8R->C8R_STATUS == "2"
				//Não é possível alterar um registro com aguardando validação
				TAFMsgVldOp(oModel,"2")
				lRetorno := .F.
			
			Else
		        	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda, gravo sua chave³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := C8R->( C8R_ID + C8R_VERANT )
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C8R->C8R_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( xValStrEr("000754"), xValStrEr("000755"), { xValStrEr("000756"), xValStrEr("000757") }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
								cChvRegAnt := ""
						EndIf
					Else
							oModel:LoadValue( "MODEL_C8R", "C8R_EVENTO", "A" )
					EndIf
				EndIf
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsavel por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( "C8R", " " )
					FwFormCommit( oModel )			
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³...de um registro com status de alterado/excluido³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
						If C8R->C8R_EVENTO == "A" .or. C8R->C8R_EVENTO == "E"			
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Funcao para setar o registro anterior como Ativo³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							TAFRastro( "C8R", 1, cChvRegAnt, .T. )
						EndIf
					
					EndIf
			 
				EndIf
			
			EndIf 
		
		EndIf
	
	EndIf				
			
End Transaction 

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232Xml
Funcao de geracao do XML para atender o registro S-1010
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1000

@author Leandro Prado
@since 20/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF232Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	as character
Local cLayout 	as character
Local cEvento 	as character
Local cReg	  		as character
Local cDtIni  	as character
Local cDtFin  	as character
Local cId 	  		as character
Local cVerAnt		as character
Local cRecno		as character
Local cInfEvt		as character
Local cIdeTbRb	as character
Local cCodSusp	as character
Local cTpProc   as character

//-- Processos relativos a rúbrica
Local cProcCP		as character
Local cProcIRRF	as character
Local cProcFGTS	as character
Local cProcSIND	as character

cXml    	:= ""
cLayout 	:= "1010"
cEvento 	:= ""
cReg	 	:= "TabRubrica"
cDtIni  	:= ""
cDtFin  	:= ""
cId 	 	:= ""
cVerAnt	:= ""
cRecno		:= ""
cInfEvt	:= C8R->C8R_VERSAO
cIdeTbRb	:= ""
cCodSusp	:= ""
cTpProc     := ""

//-- Processos relativos a rúbrica
cProcCP	:= "01"
cProcIRRF	:= "02"
cProcFGTS	:= "03"
cProcSIND	:= "04"

dbSelectArea("C1E")
C1E->( DBSetOrder(3) )
If C1E->(MsSeek(xFilial("C1E") + C8R->C8R_FILIAL + '1' ) )
	If C1E->C1E_MTBRUB == "1"
  		cIdeTbRb:= C8R->C8R_IDTBRU
	EndIf
Endif

dbSelectArea("C1G")
C1G->( DBSetOrder(8) )

dbSelectArea("T5L")
T5L->( DBSetOrder(1) )

If C8R->C8R_EVENTO $ "I|A"

	If C8R->C8R_EVENTO == "A"
		cEvento := "alteracao"

		cId := C8R->C8R_ID 
		cVerAnt := C8R->C8R_VERANT
		
		BeginSql alias 'C8RTEMP'
			SELECT C8R.C8R_DTINI,C8R.C8R_DTFIN
			FROM %table:C8R% C8R
			WHERE C8R.C8R_FILIAL= %xfilial:C8R% AND
			C8R.C8R_ID = %exp:cId% AND C8R.C8R_VERSAO = %exp:cVerAnt% AND 
			C8R.%notDel%
		EndSql  
		cDtIni := Substr(('C8RTEMP')->C8R_DTINI,3,4) +"-"+ Substr(('C8RTEMP')->C8R_DTINI,1,2)
		cDtFin	:= Iif(Empty(('C8RTEMP')->C8R_DTFIN), "", Substr(('C8RTEMP')->C8R_DTFIN,3,4) +"-"+ Substr(('C8RTEMP')->C8R_DTFIN,1,2)) //Faço o Iif pois se a data estiver vazia a string recebia '  -  '
		
		('C8RTEMP')->( DbCloseArea() )
	Else
		cEvento:= "inclusao"
		cDtIni	:= Substr(C8R->C8R_DTINI,3,4) +"-"+ Substr(C8R->C8R_DTINI,1,2)
		cDtFin	:= Iif(Empty(C8R->C8R_DTFIN), "", Substr(C8R->C8R_DTFIN,3,4) +"-"+ Substr(C8R->C8R_DTFIN,1,2)) //Faço o Iif pois se a data estiver vazia a string recebia '  -  '
	EndIf
	
	cXml +=			"<infoRubrica>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideRubrica>"
	cXml += 						xTafTag("codRubr",C8R->C8R_CODRUB)
	cXml += 						xTafTag("ideTabRubr",cIdeTbRb,,.T.)
	cXml +=						xTafTag("iniValid",cDtIni)	
	cXml +=						xTafTag("fimValid",cDtFin,,.T.)
	cXml +=					"</ideRubrica>"
	cXml +=					"<dadosRubrica>"
	cXml +=						xTafTag("dscRubr",C8R->C8R_DESRUB)
	cXml +=						xTafTag("natRubr",Posicione("C89",1,xFilial("C89") + C8R->C8R_NATRUB,"C89_CODIGO"))
	cXml +=						xTafTag("tpRubr",C8R->C8R_INDTRB)
	cXml +=						xTafTag("codIncCP",Posicione("C8T",1, xFilial("C8T")+C8R->C8R_CINTPS,"C8T_CODIGO"))
	cXml +=						xTafTag("codIncIRRF",Posicione("C8U",1, xFilial("C8U")+C8R->C8R_CINTIR,"C8U_CODIGO"))
	cXml +=						xTafTag("codIncFGTS",C8R->C8R_CINTFG)
	cXml +=						xTafTag("codIncSIND",C8R->C8R_CINTSL)
	cXml +=						xTafTag("repDSR",		xFunTrcSN(C8R->C8R_REPDSR,1))
	cXml +=						xTafTag("rep13",		xFunTrcSN(C8R->C8R_REPDTE,1))
	cXml +=						xTafTag("repFerias",	xFunTrcSN(C8R->C8R_REPFER,1))
	cXml +=						xTafTag("repAviso",	xFunTrcSN(C8R->C8R_REPREC,1))
	cXml +=						xTafTag("observacao",C8R->C8R_OBS,,.T.)

	  
	dbSelectArea("C1G")
	C1G->(dbSetOrder(8))
	                                     
	T5N->(DbSetOrder(2))
	If T5N->(MsSeek(xFilial("T5N") + cProcCP + C8R->C8R_ID+C8R->C8R_VERSAO ))
	

	
		While T5N->( !Eof()) .And. T5N->T5N_NINCID == cProcCP .And. (xFilial("T5N")+T5N->T5N_ID+T5N->T5N_VERSAO == xFilial("C8R")+C8R->C8R_ID+C8R->C8R_VERSAO)
			
			C1G->(MsSeek(xFilial("C1G") + T5N->T5N_IDPROC + "1"))
			cCodSusp	:= Posicione("T5L",1,xFilial("T5L")+T5N->T5N_IDSUSP,"T5L_CODSUS")
						
			cXml +=				"<ideProcessoCP>"			
			//Inverto os códigos para atender o layout do eSocial
			cTpProc := C1G->C1G_TPPROC
			if !empty( cTpProc )
				cTpProc := iif ( alltrim(cTpProc) == '1', '2', '1' )
			endif
							
			cXml +=					xTafTag("tpProc", cTpProc)
			cXml +=					xTafTag("nrProc"		, Alltrim(C1G->C1G_NUMPRO))
			cXml +=					xTafTag("extDecisao"	, T5N->T5N_EXTDEC)	
			cXml +=					xTafTag("codSusp", Alltrim(cCodSusp),,.T.)
			cXml +=				"</ideProcessoCP>"
			
			T5N->( dbSkip() )
		EndDo
	EndIf
	
	If T5N->(MsSeek(xFilial("T5N") + cProcIRRF + C8R->C8R_ID+C8R->C8R_VERSAO ))
		While T5N->( !Eof()) .And. T5N->T5N_NINCID == cProcIRRF .And. (xFilial("T5N")+T5N->T5N_ID+T5N->T5N_VERSAO == xFilial("C8R")+C8R->C8R_ID+C8R->C8R_VERSAO)
			
			C1G->(MsSeek(xFilial("C1G") + T5N->T5N_IDPROC + "1"))
			cCodSusp	:= Posicione("T5L",1,xFilial("T5L")+T5N->T5N_IDSUSP,"T5L_CODSUS")
			
			cXml +=				"<ideProcessoIRRF>" 
			cXml +=				xTafTag("nrProc", Alltrim(C1G->C1G_NUMPRO))
			cXml +=				xTafTag("codSusp", Alltrim(cCodSusp),,.T.)
			cXml +=				"</ideProcessoIRRF>"
			T5N->( dbSkip() )
		EndDo
	EndIf
	
	If T5N->(MsSeek(xFilial("T5N") + cProcFGTS + C8R->C8R_ID+C8R->C8R_VERSAO ))
		While T5N->( !Eof()) .And. T5N->T5N_NINCID == cProcFGTS .And. (xFilial("T5N")+T5N->T5N_ID+T5N->T5N_VERSAO == xFilial("C8R")+C8R->C8R_ID+C8R->C8R_VERSAO)
			
			C1G->(MsSeek(xFilial("C1G") + T5N->T5N_IDPROC + "1"))
			cCodSusp	:= Posicione("T5L",1,xFilial("T5L")+T5N->T5N_IDSUSP,"T5L_CODSUS")
			
			cXml +=				"<ideProcessoFGTS>" 
			cXml +=					xTafTag("nrProc", Alltrim(C1G->C1G_NUMPRO))
			cXml +=				xTafTag("codSusp", Alltrim(cCodSusp),,.T.)
			cXml +=				"</ideProcessoFGTS>"
			T5N->( dbSkip() )
		EndDo	
	EndIf
	
	If T5N->(MsSeek(xFilial("T5N") + cProcSIND + C8R->C8R_ID+C8R->C8R_VERSAO ))
		While T5N->( !Eof()) .And. T5N->T5N_NINCID == cProcSIND .And. (xFilial("T5N")+T5N->T5N_ID+T5N->T5N_VERSAO == xFilial("C8R")+C8R->C8R_ID+C8R->C8R_VERSAO)
			
			C1G->(MsSeek(xFilial("C1G") + T5N->T5N_IDPROC + "1"))
			cCodSusp	:= Posicione("T5L",1,xFilial("T5L")+T5N->T5N_IDSUSP,"T5L_CODSUS")
			
			cXml +=				"<ideProcessoSIND>"  
			cXml +=					xTafTag("nrProc", Alltrim(C1G->C1G_NUMPRO))
			cXml +=					xTafTag("codSusp", Alltrim(cCodSusp),,.T.)
			cXml +=				"</ideProcessoSIND>"
		
			T5N->( dbSkip() )
		EndDo
	EndIF		
	
	cXml +=					"</dadosRubrica>"


	If C8R->C8R_EVENTO == "A"
		cXml +=				"<novaValidade>"
		cXml +=					xTafTag("iniValid",Substr(C8R->C8R_DTINI,3,4) +"-"+ Substr(C8R->C8R_DTINI,1,2))
		cXml +=					xTafTag("fimValid",Substr(C8R->C8R_DTFIN,3,4) +"-"+ Substr(C8R->C8R_DTFIN,1,2),,.T.)
		cXml +=				"</novaValidade>"
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoRubrica>"

ElseIf C8R->C8R_EVENTO == "E"
	cXml +=			"<infoRubrica>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideRubrica>"
	cXml += 					xTafTag("codRubr",C8R->C8R_CODRUB)
	cXml +=					xTafTag("ideTabRubr",cIdeTbRb,,.T.)
	cXml +=					xTafTag("iniValid",Substr(C8R->C8R_DTINI,3,4) +"-"+ Substr(C8R->C8R_DTINI,1,2))
	cXml +=					xTafTag("fimValid",Substr(C8R->C8R_DTFIN,3,4) +"-"+ Substr(C8R->C8R_DTFIN,1,2),,.T.)
	cXml +=					"</ideRubrica>"	
	cXml +=				"</exclusao>"
	cXml +=			"</infoRubrica>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C8R", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232Grv    
Funcao de gravacao para atender o registro S-1010

@parametros
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oXML   -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Leandro Prado
@since 26/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF232Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	as character
Local cCabec		as character
Local cValChv		as character
Local cNewDtIni	as character
Local cNewDtFin	as character
Local nIndChv		as numeric
Local nIndIDVer	as numeric
Local nlI       	as numeric 
Local nlJ       	as numeric
Local nSeqErrGrv	as numeric
Local lRet 		as logical 			
Local aIncons		as array			
Local aRules 	   	as array
Local aChave  	as array
Local aNewData   	as array
Local oModel  	as objetc
Local cEnter		as character
Local cMensagem	as character
Local cInconMsg 	as character
Local cT5NPath	as character
Local cIdProc		as character
Local cIdTabRubr	as character
Local cDataIni		as character
Local cDataFim		as character

Private oDados  	as object
Private lVldModel	as logical

Default cLayout	:= ""
Default nOpc 		:= 1 	
Default cFilEv 	:= ""	
Default oXML		:= Nil 
	

cCmpsNoUpd	:= "|C8R_FILIAL|C8R_ID|C8R_VERSAO|C8R_DTINI|C8R_DTFIN|C8R_VERANT|C8R_PROTPN|C8R_EVENTO|C8R_STATUS|C8R_ATIVO|"
cCabec		:= "/eSocial/evtTabRubrica/infoRubrica"
cValChv		:= ""
cNewDtIni	:= ""
cNewDtFin	:= ""
nIndChv		:= 2
nIndIDVer	:= 1
nlI       	:= 0  
nlJ       	:= 0
nSeqErrGrv	:= 0
lRet 		:= .F. 			
aIncons		:= {} 			
aRules 		:= {} 
aChave  	:= {}
aNewData	:= { Nil, Nil }
oModel  	:= Nil
cEnter		:= Chr(13) + Chr(10)
cMensagem	:= "" 
cInconMsg 	:= ""
cT5NPath	:= ""
cIdProc		:= ""
cIdTabRubr	:= ""

lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados  	:= {}	

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")
	cMensagem := STR0006 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else
	oDados := oXML	
	
	If nOpc == 3
		cTagOper := "/inclusao"	
	ElseIf nOpc == 4
		cTagOper := "/alteracao"	
	ElseIf nOpc == 5	
		cTagOper := "/exclusao"
	EndIf
	
	cIdTabRubr := FTafGetVal( cCabec + cTagOper + '/ideRubrica/ideTabRubr', 'C', .F., @aIncons, .F., '', '' )

	//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
	cValChv := FTafGetVal( cCabec + cTagOper + '/ideRubrica/codRubr', 'C', .F., @aIncons, .F., '', '' )
	If !Empty( cValChv )
		Aadd( aChave, { "C", "C8R_CODRUB", cValChv, .T.} )
		nIndChv := 3
	EndIf

	// --> Verifica se possui data de início
	cValChv  := FTafGetVal( cCabec + cTagOper + '/ideRubrica/iniValid', 'C', .F., @aIncons, .F., '', '' )
	cDataIni := TAF232Format("C8R_DTINI", cValChv)
	
	// --> Verifica se possui data de término
	cValChv  := FTafGetVal( cCabec + cTagOper + '/ideRubrica/fimValid', 'C', .F., @aIncons, .F., '', '' )
	cDataFim := TAF232Format("C8R_DTFIN", cValChv)

	If Empty( cIdTabRubr )

		//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
		If !Empty( cDataIni )
			Aadd( aChave, { "C", "C8R_DTINI", cDataIni, .T. } )
			nIndChv := 4
		EndIf
		
		//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )	
		If !Empty( cDataFim )
			Aadd( aChave, { "C", "C8R_DTFIN", cDataFim, .T.} )
			nIndChv := 2
		EndIf
	Else
		If Empty( cDataIni ) .And. Empty( cDataFim )
			Aadd( aChave, { "C", "C8R_IDTBRU", cIdTabRubr, .T. } )
			nIndChv := 6
		ElseIf !Empty( cDataIni ) .And. Empty( cDataFim )
			Aadd( aChave, { "C", "C8R_DTINI" , cDataIni, .T. } )
			Aadd( aChave, { "C", "C8R_IDTBRU", cIdTabRubr, .T. } )
			nIndChv := 7
		ElseIf !Empty( cDataIni ) .And. !Empty( cDataFim )
			Aadd( aChave, { "C", "C8R_DTINI" , cDataIni, .T. } )
			Aadd( aChave, { "C", "C8R_DTFIN" , cDataFim, .T. } )
			Aadd( aChave, { "C", "C8R_IDTBRU", cIdTabRubr, .T. } )
			nIndChv := 8
		EndIf
	EndIf

	If nOpc == 4	
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
			cNewDtIni := TAF232Format("C8R_DTINI", FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' ))
			aNewData[1] := cNewDtIni
		Endif
		
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
			cNewDtFin := TAF232Format("C8R_DTFIN", FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' ))
			aNewData[2] := cNewDtFin
		EndIf
	EndIf
	
	Begin Transaction	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Funcao para validar se a operacao desejada pode ser realizada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FTafVldOpe( "C8R", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA232", cCmpsNoUpd, nIndIDVer, .T., aNewData )
			     		    	      	    		    		    		    		    																						        		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
				//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc <> 5 
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Carrego array com os campos De/Para de gravacao das informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aRules := TAF232Rul( cTagOper, @cInconMsg, @nSeqErrGrv )								                
	
				   	oModel:LoadValue( "MODEL_C8R", "C8R_FILIAL", C8R->C8R_FILIAL )															
		            			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rodo o aRules para gravar as informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To Len( aRules )                 					
					 	oModel:LoadValue( "MODEL_C8R", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., , aRules[ nlI, 01 ] ) )
					Next			        							
				
					/*----------------------------------------------------------
							    Informações do registro Filho T5N
					----------------------------------------------------------*/
					//-- ideProcessoCP
					//Deleto todas as linhas do Grid
					nlJ := 1
					cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoCP[" + cValToChar(nlJ)+ "]" 
		
					If nOpc == 4 .and. oDados:XPathHasNode( cT5NPath )
						For nlJ := 1 to oModel:GetModel( "MODEL_T5Na" ):Length()
							oModel:GetModel( "MODEL_T5Na" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_T5Na" ):DeleteLine()
						Next nlJ
					EndIf				
		
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nlJ := 1
					While oDados:XPathHasNode(cCabec + cTagOper + "/dadosRubrica/ideProcessoCP[" + cValToChar(nlJ)+ "]" )
					
						cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoCP[" + cValToChar(nlJ)+ "]"
		
						If nOpc == 4 .or. nlJ > 1
							oModel:GetModel( "MODEL_T5Na" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5Na" ):AddLine()
						EndIf
						
						If oDados:XPathHasNode(cT5NPath + "/tpProc") .OR. oDados:XPathHasNode(cT5NPath + "/nrProc")
							cIdProc := FGetIdInt( "tpProc", "nrProc", cT5NPath + "tpProc", cT5NPath + "/nrProc",,,@cInconMsg, @nSeqErrGrv)																				  
							oModel:LoadValue( "MODEL_T5Na", "T5N_IDPROC",cIdProc)
							oModel:LoadValue( "MODEL_T5Na", "T5N_NINCID", "01")
						EndIf
						
						If !Empty(cIdProc)
							If oDados:XPathHasNode(cT5NPath + "/codSusp" )
								oModel:LoadValue("MODEL_T5Na", "T5N_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal(cT5NPath + "/codSusp", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
							EndIf
						EndIf	
						
						If oDados:XPathHasNode(cT5NPath + "/extDecisao" )
							oModel:LoadValue( "MODEL_T5Na", "T5N_EXTDEC",FTafGetVal( cT5NPath + '/extDecisao', 'C', .F., @aIncons, .F., '', '' ))
						EndIf					
									
						nlJ ++
					EndDo
					
					//-- ideProcessoIRRF
					//Deleto todas as linhas do Grid
					nlJ := 1
					cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoIRRF[" + cValToChar(nlJ)+ "]" 
		
					If nOpc == 4 .and. oDados:XPathHasNode( cT5NPath )
						For nlJ := 1 to oModel:GetModel( "MODEL_T5Nb" ):Length()
							oModel:GetModel( "MODEL_T5Nb" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_T5Nb" ):DeleteLine()
						Next nlJ
					EndIf
					
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nlJ := 1
					While oDados:XPathHasNode(cCabec + cTagOper + "/dadosRubrica/ideProcessoIRRF[" + cValToChar(nlJ)+ "]" )
		
		
						cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoIRRF[" + cValToChar(nlJ)+ "]" 
		
						If nOpc == 4 .or. nlJ > 1
							oModel:GetModel( "MODEL_T5Nb" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5Nb" ):AddLine()
						EndIf
						
						If oDados:XPathHasNode(cT5NPath + "/nrProc")
							cIdProc := FGetIdInt( "", "nrProc",,cT5NPath + "/nrProc",,,@cInconMsg, @nSeqErrGrv)																			  
							oModel:LoadValue( "MODEL_T5Nb", "T5N_IDPROC",cIdProc)
							oModel:LoadValue( "MODEL_T5Nb", "T5N_NINCID", "02")
						EndIf
						
						If !Empty(cIdProc)
							If oDados:XPathHasNode(cT5NPath + "/codSusp" )
								oModel:LoadValue("MODEL_T5Nb", "T5N_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal(cT5NPath + "/codSusp", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
							EndIf
						EndIf		
										
						nlJ ++
					EndDo
					
					//-- ideProcessoFGTS
					//Deleto todas as linhas do Grid
					nlJ := 1
					cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoFGTS[" + cValToChar(nlJ)+ "]" 
		
					If nOpc == 4 .and. oDados:XPathHasNode( cT5NPath )
						For nlJ := 1 to oModel:GetModel( "MODEL_T5Nc" ):Length()
							oModel:GetModel( "MODEL_T5Nc" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_T5Nc" ):DeleteLine()
						Next nlJ
					EndIf
					
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nlJ := 1
					While oDados:XPathHasNode(cCabec + cTagOper + "/dadosRubrica/ideProcessoFGTS[" + cValToChar(nlJ)+ "]" )
					
						cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoFGTS[" + cValToChar(nlJ)+ "]" 
		
						If nOpc == 4 .or. nlJ > 1
							oModel:GetModel( "MODEL_T5Nc" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5Nc" ):AddLine()
						EndIf
						
						If oDados:XPathHasNode(cT5NPath + "/nrProc")
							cIdProc := FGetIdInt( "", "nrProc",,cT5NPath + "/nrProc",,,@cInconMsg, @nSeqErrGrv)																			  
							oModel:LoadValue( "MODEL_T5Nc", "T5N_IDPROC",cIdProc)
							oModel:LoadValue( "MODEL_T5Nc", "T5N_NINCID", "03")
						EndIf
						
						If !Empty(cIdProc)
							If oDados:XPathHasNode(cT5NPath + "/codSusp" )
								oModel:LoadValue("MODEL_T5Nc", "T5N_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal(cT5NPath + "/codSusp", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
							EndIf
						EndIf		
											
						nlJ ++
					EndDo
					
					//-- ideProcessoSIND
					//Deleto todas as linhas do Grid
					nlJ := 1
					cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoSIND[" + cValToChar(nlJ)+ "]" 
		
					If nOpc == 4 .and. oDados:XPathHasNode( cT5NPath )
						For nlJ := 1 to oModel:GetModel( "MODEL_T5Nd" ):Length()
							oModel:GetModel( "MODEL_T5Nd" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_T5Nd" ):DeleteLine()
						Next nlJ
					EndIf
					
					While oDados:XPathHasNode(cCabec + cTagOper + "/dadosRubrica/ideProcessoSIND[" + cValToChar(nlJ)+ "]" )
					
						cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoSIND[" + cValToChar(nlJ)+ "]" 
		
						If nOpc == 4 .or. nlJ > 1
							oModel:GetModel( "MODEL_T5Nd" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5Nd" ):AddLine()
						EndIf
						
						If oDados:XPathHasNode(cT5NPath + "/nrProc")
							cIdProc := FGetIdInt( "", "nrProc",,cT5NPath + "/nrProc",,,@cInconMsg, @nSeqErrGrv)																			  
							oModel:LoadValue( "MODEL_T5Nd", "T5N_IDPROC",cIdProc)
							oModel:LoadValue( "MODEL_T5Nd", "T5N_NINCID", "04")
						EndIf
						
						If !Empty(cIdProc)
							If oDados:XPathHasNode(cT5NPath + "/codSusp" )
								oModel:LoadValue("MODEL_T5Nd", "T5N_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal(cT5NPath + "/codSusp", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
							EndIf
						EndIf	
											
						nlJ ++
					EndDo
				
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetiva a operacao desejada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(cInconMsg)			
					If TafFormCommit( oModel )
						Aadd(aIncons, "ERRO19")		
					Else	
						lRet := .T.	 
					EndIf	
				Else		
					Aadd(aIncons, cInconMsg)		
				EndIf 
				
				oModel:DeActivate()
						         			    								 				
		EndIf        
		                                                                   	
	End Transaction  	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zerando os arrays e os Objetos utilizados no processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize( aRules, 0 ) 
	aRules     := Nil
	
	aSize( aChave, 0 ) 
	aChave     := Nil    
	
	oModel     := Nil
EndIf

Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232Rul           

Regras para gravacao das informacoes do registro S-1010 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Leandro Prado
@since 26/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------

Static Function TAF232Rul( cTagOper, cInconMsg, nSeqErrGrv )
                             
Local aRull		as array 
Local aInfoComp	as array
Local cCabec		as character

aRull		:= {}   
aInfoComp	:= {}
cCabec		:= "/eSocial/evtTabRubrica/infoRubrica"


//O campo referente a extensao da decisao judicial sera gravado na tabela de processos e nao
//faz parte da referida tabela, sendo assim, sera gravado como uma informacao complementar do
//Processo Referenciado.


if oDados:XPathHasNode( cCabec + cTagOper + '/dadosRubrica/ideProcessoCP/extDecisao' )
	Aadd( aInfoComp, { 'extDecisao',+;
				   		  FTafGetVal( cCabec + cTagOper + '/dadosRubrica/ideProcessoCP/extDecisao',+;
				         'C',.F., , , , 'C8R_EPROCC' ) } )
EndIf
				   			  			   			  
//Regras de Inclusao dos campos da tabela de Rubrica
if oDados:XPathHasNode( cCabec + cTagOper + "/ideRubrica/codRubr")
	Aadd( aRull, { "C8R_CODRUB", cCabec + cTagOper + "/ideRubrica/codRubr", "C", .F. } )    
EndIf

if oDados:XPathHasNode( 	 cCabec + cTagOper + "/dadosRubrica/dscRubr")
	Aadd( aRull, { "C8R_DESRUB", cCabec + cTagOper + "/dadosRubrica/dscRubr", "C", .F. } )   
EndIf	

if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/natRubr")
	Aadd( aRull, { "C8R_NATRUB",  +;
				 	 FGetIdInt( "natRubr", "",+;
				    cCabec + cTagOper + "/dadosRubrica/natRubr",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )    	 
EndIf
			
if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/tpRubr")	 
	Aadd( aRull, { "C8R_INDTRB", cCabec + cTagOper + "/dadosRubrica/tpRubr", "C", .F. } ) 
Endif

if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/codIncCP")
	Aadd( aRull, { "C8R_CINTPS", +;
					 FGetIdInt( "codIncCP", "",+;
				     cCabec + cTagOper + "/dadosRubrica/codIncCP",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )    	 
EndIf
	
if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/codIncIRRF")	
	Aadd( aRull, { "C8R_CINTIR", +;
					 FGetIdInt( "codIncIRRF", "",+;
				    cCabec + cTagOper + "/dadosRubrica/codIncIRRF",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )    
EndIf

if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/codIncFGTS")
	Aadd( aRull, { "C8R_CINTFG", cCabec + cTagOper + "/dadosRubrica/codIncFGTS", "C", .F. } ) 		
EndIf	

if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/codIncSIND")
	Aadd( aRull, { "C8R_CINTSL", cCabec + cTagOper + "/dadosRubrica/codIncSIND", "C", .F. } ) 		
EndIf

if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/repDSR")
	Aadd( aRull, { "C8R_REPDSR", +;
				xFunTrcSN( TAFExisTag( cCabec + cTagOper + "/dadosRubrica/repDSR" ) ,2), "C", .T. } )
EndIf

if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/rep13" )
	Aadd( aRull, { "C8R_REPDTE", +;
				xFunTrcSN( TAFExisTag( cCabec + cTagOper + "/dadosRubrica/rep13" ),2), "C", .T. } )   	
EndIf
	
if oDados:XPathHasNode( 	cCabec + cTagOper + "/dadosRubrica/repFerias" )		
	Aadd( aRull, { "C8R_REPFER", +;
				xFunTrcSN( TAFExisTag( cCabec + cTagOper + "/dadosRubrica/repFerias" ),2), "C", .T. } )  	
EndIf

if oDados:XPathHasNode( 	cCabec + cTagOper + "/dadosRubrica/repAviso" )			
	Aadd( aRull, { "C8R_REPREC", +;
				xFunTrcSN( TAFExisTag( cCabec + cTagOper + "/dadosRubrica/repAviso" ),2), "C", .T. } )   
EndIf

if oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/observacao")
	Aadd( aRull, {"C8R_OBS", cCabec + cTagOper + "/dadosRubrica/observacao", "C", .F. } ) 		
EndIf

if oDados:XPathHasNode( cCabec + cTagOper + "/ideRubrica/ideTabRubr" )
	Aadd( aRull, { "C8R_IDTBRU", FGetIdInt( "ideTabRubr", "", cCabec + cTagOper + "/ideRubrica/ideTabRubr",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )
EndIf
	                    
Return ( aRull )


//-------------------------------------------------------------------
/*/{Protheus.doc} Taf232Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Leandro Prado
@since 07/09/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf232Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos		as array
Local aLogErro		as array
Local aDadosUtil	as array
Local cChave		as character
                 
Default lJob   	:= .F.

aCampos 	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
aLogErro	:= {} 
aDadosUtil	:= {}
cChave 		:= ""
                 
//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8R->( Recno() )
 
If (C8R->C8R_STATUS $ (' 1'))	     
	
	//---------------------------------
	// Validações das regras genéricas
	//---------------------------------   
	If C8R->C8R_EVENTO == "E"
		xVldRegra("C8R","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"C8R")
	
	ElseIF C8R->C8R_EVENTO == "A"  
		xVldRegra("C8R","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"C8R")
		xVldRegra("C8R","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,,"C8R")
	
	ElseIF C8R->C8R_EVENTO == "I"  
		xVldRegra("C8R","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C8R")  
	EndIf
 	       
	aAdd(aDadosUtil, {CtoD("01/" + Substr(C8R->C8R_DTINI,1,2) + "/" + Substr(C8R->C8R_DTINI,3,4)), ;
		LastDate(CtoD("01/" + Substr(C8R->C8R_DTFIN,1,2) + "/" + Substr(C8R->C8R_DTFIN,3,4))), C8R->C8R_FILIAL}) 
	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "C8R" )       

	//-----------------------------
	// Valido o campo do tipo DATA
	//-----------------------------
	If Empty(C8R->C8R_DTINI)                                           
		//Data obrigatoria para a geracao do XML
		AADD(aLogErro,{"C8R_DTINI","000003","C8R", nRecno }) 	//STR0003 - "Verifique a data Inicial do Registro" 
	ElseIf !xVldFormDt(C8R->C8R_DTINI, "MMAAAA")
		Aadd( aLogErro, { "C8R_DTINI", "000432", "C8R", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf

	If !Empty(C8R->C8R_DTFIN) 
		If (Len((C8R->C8R_DTFIN)) < 6) .Or. (xFunDtPer(C8R->C8R_DTFIN, .T.) < xFunDtPer(C8R->C8R_DTINI))
			AADD(aLogErro,{"C8R_DTFIN","000004", "C8R", nRecno }) //STR0004 - "Verifique a data Final do Registro"    
		EndIf
		If !xVldFormDt(C8R->C8R_DTFIN, "MMAAAA")
			Aadd( aLogErro, { "C8R_DTFIN", "000432", "C8R", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf		
	EndIf   
	
	//---------------------
	// Campos obrigatórios
	//---------------------
	If Empty(C8R->C8R_CODRUB)
		AADD(aLogErro,{"C8R_CODRUB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	ElseIf Upper(Substr(C8R->C8R_CODRUB,1,7)) == 'ESOCIAL'
		AADD(aLogErro,{"C8R_CODRUB","000602","C8R",nRecno}) //STR0602 - "O código de rúbrica não pode conter a expressão "eSocial" nas 7 (sete) primeiras posições."	
	EndIf 

	If Empty(C8R->C8R_DESRUB)
		AADD(aLogErro,{"C8R_DESRUB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf

	If Empty(C8R->C8R_NATRUB)
		AADD(aLogErro,{"C8R_NATRUB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf

	If Empty(C8R->C8R_INDTRB)
		AADD(aLogErro,{"C8R_INDTRB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf
	
	If Empty(C8R->C8R_CINTPS)
		AADD(aLogErro,{"C8R_CINTPS","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf	

	If Empty(C8R->C8R_CINTIR)
		AADD(aLogErro,{"C8R_CINTIR","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf	
	
	If Empty(C8R->C8R_CINTFG)
		AADD(aLogErro,{"C8R_CINTFG","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf	

	If Empty(C8R->C8R_CINTSL)
		AADD(aLogErro,{"C8R_CINTSL","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf			
	
	If Empty(C8R->C8R_REPDSR)
		AADD(aLogErro,{"C8R_REPDSR","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf		

	If Empty(C8R->C8R_REPDTE)
		AADD(aLogErro,{"C8R_REPDTE","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf		

	If Empty(C8R->C8R_REPFER)
		AADD(aLogErro,{"C8R_REPFER","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf	

	If Empty(C8R->C8R_REPREC)
		AADD(aLogErro,{"C8R_REPREC","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf	
	//----------------------------------------
	// Valido as opçoes dos campos tipo COMBO
	//----------------------------------------
	If !(C8R->C8R_INDTRB $ "1|2|3|4")
		AADD(aLogErro,{"C8R_INDTRB","000006", "C8R", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_CINTFG $ "00|11|12|21|91")
		AADD(aLogErro,{"C8R_CINTFG","000006", "C8R",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_CINTSL $ "00|11|31|91")
		AADD(aLogErro,{"C8R_CINTSL","000006", "C8R",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_REPDSR $ "1|2")
		AADD(aLogErro,{"C8R_REPDSR","000006", "C8R", nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_REPDTE $ "1|2")
		AADD(aLogErro,{"C8R_REPDTE","000006", "C8R",nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_REPFER $ "1|2")
		AADD(aLogErro,{"C8R_REPFER","000006", "C8R", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_REPREC $ "1|2")
		AADD(aLogErro,{"C8R_REPREC","000006", "C8R",nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	
	//--------------------------------
	// Validações de consultas padrão
	//--------------------------------
	If !Empty(C8R->C8R_NATRUB)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_NATRUB
		xValRegTab("C89",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_NATRUB", nRecno })
	EndIf
	
	If !Empty(C8R->C8R_CINTPS)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_CINTPS
		xValRegTab("C8T",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_CINTPS", nRecno })
	EndIf
	
	If !Empty(C8R->C8R_CINTIR)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_CINTIR
		xValRegTab("C8U",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_CINTIR", nRecno })
	EndIf
	
	If !Empty(C8R->C8R_IDTBRU)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_IDTBRU
		aCampo := {}
		xValRegTab("T3M",cChave,1,aCampos,@aLogErro, , { "C8R", "C8R_IDTBRU", nRecno })
	EndIf
	
	//------------------------------------------------
	// Valido a Grid Processos Judiciais de Terceiros
	//------------------------------------------------	
	DBSelectArea("T5N")
	T5N->( DBSetOrder(1) )
	If T5N->( MSSeek( xFilial("T5N") + C8R->C8R_ID + C8R->C8R_VERSAO ) )
		While T5N->(!Eof()) .and. T5N->(T5N_FILIAL + T5N_ID + T5N_VERSAO) == xFilial("T5N") + C8R->C8R_ID + C8R->C8R_VERSAO
								
			//tpProc
			If T5N_NINCID == "01"
				cTpProcCP :=	POSICIONE("C1G",8,xFilial("C1G") + C8R->C8R_ID + "1","C1G_TPPROC")
				If !(cTpProcCP $ "1|2")
	        		AADD(aLogErro,{"C1G_TPPROC","000006", "C8R", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
				EndIf
			EndIf
			
			//nrProc
			If !Empty(T5N->T5N_IDPROC)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := T5N_IDPROC+"1"
				xValRegTab("C1G",cChave,8,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ),{ "C8R", "T5N_IDPROC", nRecno })
			EndIf
			
			//codSusp
			If !Empty(T5N->T5N_IDSUSP)
				//Chave de busca na tabela FILHO ou Consulta padrao
				xValRegTab("T5L",T5N->T5N_IDSUSP,1,,@aLogErro,,{ "C8R","T5N_CODSUS", nRecno })
			EndIf
					
			T5N->(DBSkip())
		
		EndDo
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
	RecLock("C8R",.F.)
    C8R->C8R_STATUS := Iif(Len(aLogErro) > 0, "1", "0") 
    C8R->( MsUnlock() )    

Else
	AADD(aLogErro,{"C8R_ID","000305", "C8R", nRecno })   
EndIf	

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232Format

Formata os campos do registro S-1010 do E-Social

@Param
cCampo 	  - Campo que deve ser formatado
cValorXml - Valor a ser formatado

@Return
cFormatValue - Valor já formatado

@author Vitor Siqueira
@since 07/10/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF232Format(cCampo, cValorXml)

Local cFormatValue	as character
Local cRet				as character

cFormatValue	:= ""
cRet			:= ""

If (cCampo == 'C8R_DTINI' .OR. cCampo == 'C8R_DTFIN')
	cFormatValue := StrTran( StrTran( cValorXml, "-", "" ), "/", "")
	cRet := Substr(cFormatValue, 5, 2) + Substr(cFormatValue, 1,4)
Else
	cFormatValue := cValorXml
EndIf  

Return( cRet )