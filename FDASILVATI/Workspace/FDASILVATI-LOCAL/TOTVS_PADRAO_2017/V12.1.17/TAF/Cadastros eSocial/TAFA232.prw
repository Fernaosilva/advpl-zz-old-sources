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

Local oBrw		as object

oBrw	:= FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial 
If TafAtualizado()

	oBrw:SetDescription( STR0001 ) //Tabela de Rúbricas
	oBrw:SetAlias( 'C8R')
	oBrw:SetMenuDef( 'TAFA232' )
	
	oBrw:SetFilterDefault( "C8R_ATIVO == '1' .Or. (C8R_EVENTO == 'E' .And. C8R_STATUS = '4' .And. C8R_ATIVO = '2')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

	oBrw:AddLegend( "C8R_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
	oBrw:AddLegend( "C8R_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
	oBrw:AddLegend( "C8R_EVENTO == 'E' .And. C8R_STATUS <> '4' ", "RED"   , STR0008 ) //"Registro excluído não transmitido"
	oBrw:AddLegend( "C8R_EVENTO == 'E' .And. C8R_STATUS == '4' .And. C8R_ATIVO = '2' ", "BLACK"   , STR0008 ) //"Registro excluído não transmitido"
	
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
Aadd( aFuncao, { "" , "xFunAltRec( 'C8R' )" , "10" } )

lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA232' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA232" , , aFuncao)
EndIf

ADD OPTION aRotina Title "Exclusão Automática" Action "TAF232ExcAll" OPERATION 5 ACCESS 0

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

oStruC8R	:= FWFormStruct( 1, 'C8R' )// Cria a estrutura a ser usada no Modelo de Dados
oStruT5N 	:= FWFormStruct( 1, 'T5N' )
oStruT5Na 	:= FWFormStruct( 1, 'T5N' )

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

Local oStruC8Ra	as object	
Local oStruC8Rb	as object	
Local oStruT5Na	as object
Local oStruT5Nb	as object
Local oStruT5Nc	as object
Local oStruT5Nd	as object

Local oView 		as object 

Local cCmpFil		as character
Local cIdeRubr	as character
Local cDadosRub	as character
Local cCmpTrans	as character

Local nI			as numeric
Local aCmpGrp		as array

oModel		:= FWLoadModel( 'TAFA232' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado

oStruC8Ra	:= Nil
oStruC8Rb	:= Nil
oStruT5Na	:= FWFormStruct( 2, 'T5N' )
oStruT5Nb	:= FWFormStruct( 2, 'T5N' )
oStruT5Nc	:= FWFormStruct( 2, 'T5N' )
oStruT5Nd	:= FWFormStruct( 2, 'T5N' )

oView		:= FWFormView():New()

cCmpFil	:= ""
cIdeRubr	:= ""
cDadosRub	:= ""
cCmpTrans	:= ""

nI			:= 0
aCmpGrp	:= {}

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

oStruT5Nc:RemoveField('T5N_CODSUS')
oStruT5Nd:RemoveField('T5N_CODSUS')

oStruT5Nc:RemoveField('T5N_IDSUSP')
oStruT5Nd:RemoveField('T5N_IDSUSP')

oView:SetModel( oModel )

//Campos do folder principal
cIdeRubr	:= "C8R_ID|C8R_CODRUB|C8R_IDTBRU|C8R_DTINI|C8R_DTFIN|"  
cDadosRub	:= "C8R_DESRUB|C8R_NATRUB|C8R_DNATRU|C8R_INDTRB|C8R_CINTPS|C8R_DCINTP|C8R_CINTIR|C8R_DCINTI|C8R_CINTFG|C8R_CINTSL|C8R_OBS|"

cCmpFil	:= cIdeRubr + cDadosRub
oStruC8Ra	:= FwFormStruct( 2, "C8R",{|x| AllTrim( x ) + "|" $ cCmpFil } )

//Ordem dos campos na tela
oStruC8Ra:SetProperty( "C8R_CODRUB", MVC_VIEW_ORDEM	, "04"	)
oStruC8Ra:SetProperty( "C8R_DTINI"	, MVC_VIEW_ORDEM	, "05"	)
oStruC8Ra:SetProperty( "C8R_DTFIN"	, MVC_VIEW_ORDEM	, "06"	)
oStruC8Ra:SetProperty( "C8R_IDTBRU", MVC_VIEW_ORDEM	, "07"	)

//Se alteração, desabilito a edição do campo
If Type( "ALTERA" ) <> "U"
	If ALTERA
		oStruC8Ra:SetProperty( "C8R_CODRUB", MVC_VIEW_CANCHANGE , .F. )
	EndIf
EndIf

//-------------------------------------------
// Campos do folder Protocolo de Transmissão
//-------------------------------------------
cCmpTrans	:= "C8R_PROTUL|"
oStruC8Rb	:= FwFormStruct( 2, "C8R",{|x| AllTrim( x ) + "|" $ cCmpTrans } )

oStruC8Ra:AddGroup( "GRP_RUBRICA_01", STR0012, "", 1 ) //"Informações de identificação da rubrica"
oStruC8Ra:AddGroup( "GRP_RUBRICA_02", STR0013, "", 1 ) //"Detalhamento das informações da rubrica" 

aCmpGrp := StrToKarr( cIdeRubr, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC8Ra:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_RUBRICA_01" )
Next nI

aCmpGrp := StrToKarr( cDadosRub, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC8Ra:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_RUBRICA_02" )
Next nI

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruC8Rb,"C8R")
EndIf

//Cabeçalho
oView:AddField( "VIEW_C8Ra", oStruC8Ra, "MODEL_C8R" )
oView:EnableTitleView( "VIEW_C8Ra",STR0001 ) //Tabela de Rúbricas

oView:AddField( "VIEW_C8Rb", oStruC8Rb, "MODEL_C8R" )
If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_C8Rb', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf

// Grid
oView:AddGrid( "aVIEW_T5N", oStruT5Na, "MODEL_T5Na" )
oView:AddGrid( "bVIEW_T5N", oStruT5Nb, "MODEL_T5Nb" ) 
oView:AddGrid( "cVIEW_T5N", oStruT5Nc, "MODEL_T5Nc" )    
oView:AddGrid( "dVIEW_T5N", oStruT5Nd, "MODEL_T5Nd" )

/*-----------------------------------------
		   Estrutura do Folder
-------------------------------------------*/
oView:CreateHorizontalBox( "PAINEL_C8R",100 )
oView:CreateFolder( "FOLDER_C8R","PAINEL_C8R" )

oView:AddSheet( "FOLDER_C8R","ABA01",STR0014 ) //"Cadastro da Rubrica"
oView:CreateHorizontalBox( "FIELDSC8R",070,,,"FOLDER_C8R","ABA01" )
oView:CreateHorizontalBox( "FIELDST5N",030,,,"FOLDER_C8R","ABA01" )

If FindFunction("TafNmFolder")
	oView:AddSheet( 'FOLDER_C8R','ABA02', TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( "FOLDER_C8R","ABA02",STR0015 ) //"Protocolo de Transmissão"
EndIf 

oView:CreateHorizontalBox( "PROTULC8R",100,,,"FOLDER_C8R","ABA02" )

oView:CreateFolder( "FOLDER_T5N","FIELDST5N" ) //T5N - Incidências relativas a Rúbrica 

oView:AddSheet( "FOLDER_T5N","ABA01",STR0008 ) //"Processo Contrib. Previd.(CP)"
oView:CreateHorizontalBox( "PAINEL_T5Na",100,,,"FOLDER_T5N","ABA01" )

oView:AddSheet( "FOLDER_T5N","ABA02",STR0009 ) //"Processo IRRF"
oView:CreateHorizontalBox( "PAINEL_T5Nb",100,,,"FOLDER_T5N","ABA02" )

oView:AddSheet( "FOLDER_T5N","ABA03",STR0010 ) //"Processo FGTS"
oView:CreateHorizontalBox( "PAINEL_T5Nc",100,,,"FOLDER_T5N","ABA03" )

oView:AddSheet( "FOLDER_T5N","ABA04",STR0011 ) //"Processo Contrib. Sindical"
oView:CreateHorizontalBox( "PAINEL_T5Nd",100,,,"FOLDER_T5N","ABA04" )

/*-----------------------------------------
  Amarração para exibição das informações
-------------------------------------------*/
oView:SetOwnerView( 'VIEW_C8Ra', 'FIELDSC8R' )
oView:SetOwnerView( 'VIEW_C8Rb', 'PROTULC8R' )

oView:SetOwnerView( 'aVIEW_T5N', 'PAINEL_T5Na' ) 
oView:SetOwnerView( 'bVIEW_T5N', 'PAINEL_T5Nb' ) 
oView:SetOwnerView( 'cVIEW_T5N', 'PAINEL_T5Nc' ) 
oView:SetOwnerView( 'dVIEW_T5N', 'PAINEL_T5Nd' ) 


lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

If !lMenuDif
	
	oStruT5Na:RemoveField('T5N_IDSUSP')
	oStruT5Nb:RemoveField('T5N_IDSUSP')
	oStruT5Nc:RemoveField('T5N_IDSUSP')
	oStruT5Nd:RemoveField('T5N_IDSUSP')

	xFunRmFStr(@oStruC8Ra, 'C8R')
	xFunRmFStr(@oStruC8Rb, 'C8R')
	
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
Local oModelT5Na 	as object
Local oModelT5Nb 	as object
Local oModelT5Nc 	as object
Local oModelT5Nd 	as object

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

oModelC8R	:= Nil
oModelT5Na	:= Nil
oModelT5Nb	:= Nil
oModelT5Nc	:= Nil
oModelT5Nd	:= Nil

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

					If !oModel:GetModel('MODEL_T5Na'):IsEmpty()
						For nT5N := 1 To oModel:GetModel( 'MODEL_T5Na' ):Length()
							oModel:GetModel( 'MODEL_T5Na' ):GoLine(nT5N)
							If !oModel:GetModel( 'MODEL_T5Na' ):IsDeleted()
								aAdd (aGravaT5Na, {oModelT5Na:GetValue('T5N_IDPROC'),;
												   oModelT5Na:GetValue('T5N_EXTDEC'),;
												   oModelT5Na:GetValue('T5N_IDSUSP')} ) 
							EndIf
						Next nT5N
					EndIf
					
					If !oModel:GetModel('MODEL_T5Nb'):IsEmpty()
						For nT5N := 1 To oModel:GetModel( 'MODEL_T5Nb' ):Length()
							oModel:GetModel( 'MODEL_T5Nb' ):GoLine(nT5N)
							If !oModel:GetModel( 'MODEL_T5Nb' ):IsDeleted()
								aAdd (aGravaT5Nb, {oModelT5Nb:GetValue('T5N_IDPROC'),;
												   oModelT5Nb:GetValue('T5N_IDSUSP')} ) 
							EndIf
						Next nT5N
					EndIf
					
					If !oModel:GetModel('MODEL_T5Nc'):IsEmpty()
						For nT5N := 1 To oModel:GetModel( 'MODEL_T5Nc' ):Length()
							oModel:GetModel( 'MODEL_T5Nc' ):GoLine(nT5N)
							If !oModel:GetModel( 'MODEL_T5Nc' ):IsDeleted()
								aAdd (aGravaT5Nc, {oModelT5Nc:GetValue('T5N_IDPROC'),;
												   oModelT5Nc:GetValue('T5N_IDSUSP')} ) 
							EndIf
						Next nT5N
					EndIf
					
					If !oModel:GetModel('MODEL_T5Nd'):IsEmpty()
						For nT5N := 1 To oModel:GetModel( 'MODEL_T5Nd' ):Length()
							oModel:GetModel( 'MODEL_T5Nd' ):GoLine(nT5N)
							If !oModel:GetModel( 'MODEL_T5Nd' ):IsDeleted()
								aAdd (aGravaT5Nd, {oModelT5Nd:GetValue('T5N_IDPROC'),;
												   oModelT5Nd:GetValue('T5N_IDSUSP')} ) 
							EndIf
						Next nT5N
					EndIf
		        	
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

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC8R := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C8R", aGrava[ nC8R, 1 ], aGrava[ nC8R, 2 ] )
					Next nC8R
					
					For nT5N := 1 To Len( aGravaT5Na )
						If nT5N > 1
							oModel:GetModel( 'MODEL_T5Na' ):AddLine()
						EndIf

						oModel:LoadValue( "MODEL_T5Na", "T5N_IDPROC", aGravaT5Na[nT5N][1])
						oModel:LoadValue( "MODEL_T5Na", "T5N_EXTDEC", aGravaT5Na[nT5N][2])
						oModel:LoadValue( "MODEL_T5Na", "T5N_IDSUSP", aGravaT5Na[nT5N][3])
						oModel:LoadValue( "MODEL_T5Na", "T5N_NINCID", "01")

					Next nT5N

					For nT5N := 1 To Len( aGravaT5Nb )
						If nT5N > 1
							oModel:GetModel( 'MODEL_T5Nb' ):AddLine()
						EndIf

						oModel:LoadValue( "MODEL_T5Nb", "T5N_IDPROC", aGravaT5Nb[nT5N][1])
						oModel:LoadValue( "MODEL_T5Nb", "T5N_IDSUSP", aGravaT5Nb[nT5N][2])
						oModel:LoadValue( "MODEL_T5Nb", "T5N_NINCID", "02")

					Next nT5N

					For nT5N := 1 To Len( aGravaT5Nc )
						If nT5N > 1
							oModel:GetModel( 'MODEL_T5Nc' ):AddLine()
						EndIf

						oModel:LoadValue( "MODEL_T5Nc", "T5N_IDPROC", aGravaT5Nc[nT5N][1])
						oModel:LoadValue( "MODEL_T5Nc", "T5N_IDSUSP", aGravaT5Nc[nT5N][2])
						oModel:LoadValue( "MODEL_T5Nc", "T5N_NINCID", "03")

					Next nT5N

					For nT5N := 1 To Len( aGravaT5Nd )
						If nT5N > 1
							oModel:GetModel( 'MODEL_T5Nd' ):AddLine()
						EndIf

						oModel:LoadValue( "MODEL_T5Nd", "T5N_IDPROC", aGravaT5Nd[nT5N][1])
						oModel:LoadValue( "MODEL_T5Nd", "T5N_IDSUSP", aGravaT5Nd[nT5N][2])
						oModel:LoadValue( "MODEL_T5Nd", "T5N_NINCID", "04")

					Next nT5N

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
					// Tratamento para limpar o ID unico do xml
					cAliasPai := "C8R"
					If TAFColumnPos( cAliasPai+"_XMLID" )
						oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
					EndIf

					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( 'MODEL_C8R', 'C8R_EVENTO', "E" )
					ElseIf cEvento == "E"
						oModel:LoadValue( 'MODEL_C8R', 'C8R_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_C8R', 'C8R_EVENTO', "A" )  					
					EndIf   					
						FwFormCommit( oModel )
				EndIF
			
			ElseIf C8R->C8R_STATUS == "2"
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
		
		Elseif TafIndexInDic("C8R", "A", .T.)

			C8R->( DbSetOrder( 10 ) )
	    	If C8R->( MsSeek( xFilial( 'C8R' ) + FwFldGet('C8R_ID')+ 'E42' ) ) 

				If nOperation == MODEL_OPERATION_DELETE 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				EndIf

			EndIF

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
Local cInfEvt		as character
Local cCodSusp	as character
Local cTpProc   	as character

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
cInfEvt	:= C8R->C8R_VERSAO
cCodSusp	:= ""
cTpProc  	:= ""

//-- Processos relativos a rúbrica
cProcCP	:= "01"
cProcIRRF	:= "02"
cProcFGTS	:= "03"
cProcSIND	:= "04"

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
		cDtFin	:= Iif(Empty(('C8RTEMP')->C8R_DTFIN), "", Substr(('C8RTEMP')->C8R_DTFIN,3,4) +"-"+ Substr(('C8RTEMP')->C8R_DTFIN,1,2)) //Faço o IIf pois se a data estiver vazia a string recebia '  -  '
		
		('C8RTEMP')->( DbCloseArea() )
	Else
		cEvento:= "inclusao"
		cDtIni	:= Substr(C8R->C8R_DTINI,3,4) +"-"+ Substr(C8R->C8R_DTINI,1,2)
		cDtFin	:= Iif(Empty(C8R->C8R_DTFIN), "", Substr(C8R->C8R_DTFIN,3,4) +"-"+ Substr(C8R->C8R_DTFIN,1,2)) //Faço o IIf pois se a data estiver vazia a string recebia '  -  '
	EndIf
	
	cXml +=			"<infoRubrica>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideRubrica>"
	cXml += 						xTafTag("codRubr",C8R->C8R_CODRUB)
	cXml += 						xTafTag("ideTabRubr",C8R->C8R_IDTBRU)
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
			If !empty( cTpProc )
				cTpProc := Iif(alltrim(cTpProc) == "1", "2", Iif(alltrim(cTpProc) == "2", "1", cTpProc) ) 
			endif
							
			cXml +=					xTafTag("tpProc", cTpProc)
			cXml +=					xTafTag("nrProc"		, Alltrim(C1G->C1G_NUMPRO))
			cXml +=					xTafTag("extDecisao"	, T5N->T5N_EXTDEC)	
			cXml +=					xTafTag("codSusp", Alltrim(cCodSusp),,.T.)
			cXml +=				"</ideProcessoCP>"
			
			T5N->( dbSkip() )
		EndDo
	EndIf
	
	If T5N->(MsSeek(C8R->C8R_FILIAL + cProcIRRF + C8R->C8R_ID+C8R->C8R_VERSAO ))
		While T5N->( !Eof()) .And. T5N->T5N_NINCID == cProcIRRF .And. (T5N->T5N_FILIAL +T5N->T5N_ID+T5N->T5N_VERSAO == C8R->C8R_FILIAL+C8R->C8R_ID+C8R->C8R_VERSAO)
			
			C1G->(MsSeek(T5N->T5N_FILIAL + T5N->T5N_IDPROC + "1"))
			cCodSusp	:= Posicione("T5L",1,T5N->T5N_FILIAL+T5N->T5N_IDSUSP,"T5L_CODSUS")
			
			cXml +=				"<ideProcessoIRRF>" 
			cXml +=					xTafTag("nrProc", Alltrim(C1G->C1G_NUMPRO))
			cXml +=					xTafTag("codSusp", Alltrim(cCodSusp),,.T.)
			cXml +=				"</ideProcessoIRRF>"
			T5N->( dbSkip() )
		EndDo
	EndIf
	
	If T5N->(MsSeek(C8R->C8R_FILIAL + cProcFGTS + C8R->C8R_ID+C8R->C8R_VERSAO ))
		While T5N->( !Eof()) .And. T5N->T5N_NINCID == cProcFGTS .And. (T5N->T5N_FILIAL+T5N->T5N_ID+T5N->T5N_VERSAO == C8R->C8R_FILIAL+C8R->C8R_ID+C8R->C8R_VERSAO)
			
			C1G->(MsSeek(xFilial("C1G") + T5N->T5N_IDPROC + "1"))
			cCodSusp	:= Posicione("T5L",1,T5N->T5N_FILIAL+T5N->T5N_IDSUSP,"T5L_CODSUS")
			
			cXml +=				"<ideProcessoFGTS>" 
			cXml +=					xTafTag("nrProc", Alltrim(C1G->C1G_NUMPRO))
			cXml +=				"</ideProcessoFGTS>"
			T5N->( dbSkip() )
		EndDo	
	EndIf
	
	If T5N->(MsSeek(C8R->C8R_FILIAL + cProcSIND + C8R->C8R_ID+C8R->C8R_VERSAO ))
		While T5N->( !Eof()) .And. T5N->T5N_NINCID == cProcSIND .And. (T5N->T5N_FILIAL+T5N->T5N_ID+T5N->T5N_VERSAO == C8R->C8R_FILIAL+C8R->C8R_ID+C8R->C8R_VERSAO)
			
			C1G->(MsSeek(T5N->T5N_FILIAL + T5N->T5N_IDPROC + "1"))
			cCodSusp	:= Posicione("T5L",1,T5N->T5N_FILIAL+T5N->T5N_IDSUSP,"T5L_CODSUS")
			
			cXml +=				"<ideProcessoSIND>"  
			cXml +=					xTafTag("nrProc", Alltrim(C1G->C1G_NUMPRO))
			cXml +=				"</ideProcessoSIND>"
		
			T5N->( dbSkip() )
		EndDo
	EndIF		
	
	cXml +=					"</dadosRubrica>"

	If C8R->C8R_EVENTO == "A"
		If TafAtDtVld("C8R", C8R->C8R_ID, C8R->C8R_DTINI, C8R->C8R_DTFIN, C8R->C8R_VERANT)
			cXml +=				"<novaValidade>"
			cXml +=					TafGetDtTab(C8R->C8R_DTINI,C8R->C8R_DTFIN)
			cXml +=				"</novaValidade>"
		EndIf
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoRubrica>"

ElseIf C8R->C8R_EVENTO == "E"
	cXml +=			"<infoRubrica>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideRubrica>"
	cXml += 					xTafTag("codRubr",C8R->C8R_CODRUB)
	cXml +=						xTafTag("ideTabRubr",C8R->C8R_IDTBRU)
	cXml +=						TafGetDtTab(C8R->C8R_DTINI,C8R->C8R_DTFIN)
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
Function TAF232Grv( cLayout, nOpc, cFilEv, oXML, cOwner )    
        
Local cCmpsNoUpd	as character
Local cCabec		as character
Local cValChv		as character
Local cNewDtIni	as character
Local cNewDtFin	as character
Local cEnter		as character
Local cMensagem	as character
Local cInconMsg 	as character
Local cT5NPath	as character
Local cT5NPath2	as character
Local cIdProc		as character
Local cIdTabRubr	as character
Local cDataIni	as character
Local cDataFim	as character
Local cCodEvent  	as character
Local cChave		as character
Local cPerIni		as character
Local cPerFin		as character
Local cPerIniOri	as character

Local nIndChv		as numeric
Local nIndIDVer	as numeric
Local nlI       	as numeric 
Local nlJ       	as numeric
Local nSeqErrGrv	as numeric
Local nT5Na     	as numeric
Local nT5Nb      	as numeric
Local nT5Nc     	as numeric
Local nT5Nd      	as numeric
Local nTamModel	as numeric
Local nLinha		as numeric
Local nTamCod		as numeric
Local nTamIdTbR	as numeric

Local lRet 		as logical
Local lDelLine  	as logical 
Local lEmpty    	as logical
Local lAddLine	as logical
 			
Local aIncons		as array			
Local aRules 	   	as array
Local aChave  	as array
Local aNewData   	as array
Local aGravaT5Na 	as array
Local aGravaT5Nb 	as array
Local aGravaT5Nc 	as array
Local aGravaT5Nd 	as array

Local oModel  	as objetc
Local oModelT5Na	as objetc
Local oModelT5Nb	as objetc
Local oModelT5Nc	as objetc
Local oModelT5Nd	as objetc

Private oDados  	as object
Private lVldModel	as logical

Default cLayout	:= ""
Default nOpc 		:= 1 	
Default cFilEv 	:= ""	
Default oXML		:= Nil 
Default cOwner	:= ""
	
cCmpsNoUpd		:= "|C8R_FILIAL|C8R_ID|C8R_VERSAO|C8R_DTINI|C8R_DTFIN|C8R_REPDSR|C8R_REPDTE|C8R_REPFER|C8R_REPREC|C8R_FATRUB|C8R_PROCCP|C8R_NPROCC|C8R_TPROCC|C8R_EPROCC|C8R_PROCIR"+;
                 "|C8R_NPROCI|C8R_TPROCI|C8R_PROCFG|C8R_NPROCF|C8R_TPROCF|C8R_PROCCS|C8R_NPROCS|C8R_TPROCS|C8R_VERANT|C8R_PROTPN|C8R_EVENTO|C8R_STATUS|C8R_ATIVO|"

cCabec			:= "/eSocial/evtTabRubrica/infoRubrica"
cValChv		:= ""
cNewDtIni		:= ""
cNewDtFin		:= ""
cEnter			:= Chr(13) + Chr(10)
cMensagem		:= "" 
cInconMsg 		:= ""
cT5NPath		:= ""
cT5NPath2		:= ""
cIdProc		:= ""
cIdTabRubr		:= ""
cCodEvent  	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")
cChave			:= ""
cPerIni		:= ""
cPerFin		:= ""
cPerIniOri		:= ""

nIndChv		:= 2
nIndIDVer		:= 1
nlI       		:= 0  
nlJ       		:= 0
nSeqErrGrv		:= 0
nT5Na         := 0
nT5Nb         := 0
nT5Nc         := 0
nT5Nd         := 0
nTamModel		:= 0
nLinha			:= 0
nTamCod		:= TamSx3("C8R_CODRUB")[1]
nTamIdTbR		:= TamSx3("C8R_IDTBRU")[1]

lRet 			:= .F.
lDelLine  		:= .F.
lEmpty    		:= .F.	
lAddLine		:= .T.	

aIncons		:= {} 			
aRules 		:= {} 
aChave  		:= {}
aNewData		:= { Nil, Nil }
aGravaT5Na  	:= {}
aGravaT5Nb  	:= {}
aGravaT5Nc  	:= {}
aGravaT5Nd  	:= {}

oModel  		:= Nil
oModelT5Na		:= Nil
oModelT5Nb		:= Nil
oModelT5Nc		:= Nil
oModelT5Nd		:= Nil

lVldModel		:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados  		:= Nil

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
	
	cIdTabRubr := FGetIdInt( "ideTabRubr", "", cCabec + cTagOper + "/ideRubrica/ideTabRubr",,,,@cInconMsg, @nSeqErrGrv)

	//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
	cValChv := FTafGetVal( cCabec + cTagOper + '/ideRubrica/codRubr', 'C', .F., @aIncons, .F., '', '' )
	If !Empty( cValChv )
		Aadd( aChave, { "C", "C8R_CODRUB", cValChv, .T.} )
		nIndChv := 3
		cChave := Padr(cValChv,nTamCod)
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
			nIndChv 	:= 4
			cPerIni 	:= cDataIni
			cPerIniOri	:= cPerIni
		EndIf
		
		//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )	
		If !Empty( cDataFim )
			Aadd( aChave, { "C", "C8R_DTFIN", cDataFim, .T.} )
			nIndChv := 2
			cPerFin := cDataFim
		EndIf
	Else
		If Empty( cDataIni ) .And. Empty( cDataFim )
		
			Aadd( aChave, { "C", "C8R_IDTBRU", cIdTabRubr, .T. } )
			nIndChv := 6
		
		ElseIf !Empty( cDataIni ) .And. Empty( cDataFim )
		
			Aadd( aChave, { "C", "C8R_DTINI" , cDataIni, .T. } )
			cPerIni 	:= cDataIni
			cPerIniOri	:= cPerIni
		
			Aadd( aChave, { "C", "C8R_IDTBRU", cIdTabRubr, .T. } )
			nIndChv := 7
			
			cChave += Padr(cIdTabRubr,nTamIdTbR)
		
		ElseIf !Empty( cDataIni ) .And. !Empty( cDataFim )
		
			Aadd( aChave, { "C", "C8R_DTINI" , cDataIni, .T. } )
			cPerIni 	:= cDataIni
			cPerIniOri	:= cPerIni
			
			Aadd( aChave, { "C", "C8R_DTFIN" , cDataFim, .T. } )
			cPerFin := cDataFim
			
			Aadd( aChave, { "C", "C8R_IDTBRU", cIdTabRubr, .T. } )
			nIndChv := 8
			
			cChave += Padr(cIdTabRubr,nTamIdTbR)
		EndIf
	EndIf

	If nOpc == 4	
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
			cNewDtIni := TAF232Format("C8R_DTINI", FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' ))
			aNewData[1]	:= cNewDtIni
			cPerIni 		:= cNewDtIni
		Endif
		
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
			cNewDtFin := TAF232Format("C8R_DTFIN", FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' ))
			aNewData[2]	:= cNewDtFin
			cPerFin		:= cNewDtFin
		EndIf
	EndIf
	
	//Valida as regras da nova validade
	If Empty(aIncons)	
		VldEvTab( "C8R", 9, cChave, cPerIni, cPerFin, 2, nOpc, @aIncons, cPerIniOri )	
	EndIf
	
	If Empty(aIncons)
	
		Begin Transaction
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Funcao para validar se a operacao desejada pode ser realizada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FTafVldOpe( "C8R", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA232", cCmpsNoUpd, nIndIDVer, .T., aNewData )
				     	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ											                
				aRules := TAF232Rul( cTagOper, @cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )
				    	     		    	      	    		    		    		    		    																						        		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
				//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc <> 5
			            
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
					cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoCP"
			
					//Recebo o tamanho do model
					nTamModel 	:= oModel:GetModel( "MODEL_T5Na" ):Length()
					lAddLine 	:= .T.
							
					If nOpc == 4 .and. TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "[1]/nrProc"), cT5NPath + "/nrProc" )
						For nlJ := 1 to nTamModel
							oModel:GetModel( "MODEL_T5Na" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_T5Na" ):DeleteLine()
						Next nlJ
					Else
						lAddLine := .F.
					EndIf		
			
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nT5Na	:= 1
					While oDados:XPathHasNode(cCabec + cTagOper + "/dadosRubrica/ideProcessoCP[" + cValToChar(nT5Na)+ "]" ) .OR. ( nT5Na <= nTamModel .AND. !lAddLine )
						
						cT5NPath  := cCabec + cTagOper + "/dadosRubrica/ideProcessoCP[" + cValToChar(nT5Na)+ "]"
						cT5NPath2 := cCabec + cTagOper + "/dadosRubrica/ideProcessoCP"
			
						If (nOpc == 3 .And. nT5Na > 1 .And. oDados:XPathHasNode( cT5NPath ) ) .OR. (oDados:XPathHasNode( cT5NPath ) .And. lAddLine)
							
							oModel:GetModel( "MODEL_T5Na" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5Na" ):AddLine()
						
						EndIf
							
						If TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "/tpProc"), cT5NPath2 + "/tpProc" ) .OR. TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "/nrProc"), cT5NPath2 + "/nrProc" ) 
							cIdProc := FGetIdInt( "tpProc", "nrProc", cT5NPath + "/tpProc", cT5NPath + "/nrProc",,,@cInconMsg, @nSeqErrGrv,,, @lEmpty )
							oModel:LoadValue( "MODEL_T5Na", "T5N_IDPROC",	 cIdProc)
							oModel:LoadValue( "MODEL_T5Na", "T5N_NINCID", "01")
							lDelLine := Iif(lEmpty,.T.,lEmpty)
						EndIf
							
						If !Empty(cIdProc)
							If TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "/codSusp"), cT5NPath2 + "/codSusp" )
								oModel:LoadValue("MODEL_T5Na", "T5N_IDSUSP", FGetIdInt( "codSusp", "", FTafGetVal(cT5NPath + "/codSusp", "C", .F., @aIncons, .F., '', '' ), cIdProc, .F.,, @cInconMsg, @nSeqErrGrv ) )
							EndIf
						EndIf
							
						If TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "/extDecisao"), cT5NPath2 + "/extDecisao" )
							oModel:LoadValue( "MODEL_T5Na", "T5N_EXTDEC", FTafGetVal( cT5NPath + '/extDecisao', 'C', .F., @aIncons, .F., '', '' ) )
						EndIf
										
						//Deleto a linha do modelo caso um campo chave seja excluído
						If lDelLine
							
							nLinha := Iif(!lAddLine, nT5Na, nTamModel+nT5Na)		
							
							oModel:GetModel( 'MODEL_T5Na' ):GoLine(nLinha) 
							oModel:GetModel( 'MODEL_T5Na' ):DeleteLine()
							
							lDelLine := .F.
						
						EndIf
						    			
						nT5Na++
					EndDo
						
					//-- ideProcessoIRRF
					//Deleto todas as linhas do Grid
					nlJ := 1
					cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoIRRF"
					
					//Recebo o tamanho do model
					nTamModel	:= oModel:GetModel( "MODEL_T5Nb" ):Length()
					lAddLine 	:= .T.
							
					If nOpc == 4 .and. TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "[1]/nrProc"), cT5NPath + "/nrProc" )
						For nlJ := 1 to nTamModel
							oModel:GetModel( "MODEL_T5Nb" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_T5Nb" ):DeleteLine()
						Next nlJ
					Else
						lAddLine := .F.
					EndIf		
						
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nT5Nb	:= 1
					While oDados:XPathHasNode(cCabec + cTagOper + "/dadosRubrica/ideProcessoIRRF[" + cValToChar(nT5Nb)+ "]" ) .OR. ( nT5Nb <= nTamModel .AND. !lAddLine )
						
						cT5NPath  := cCabec + cTagOper + "/dadosRubrica/ideProcessoIRRF[" + cValToChar(nT5Nb)+ "]"
						cT5NPath2 := cCabec + cTagOper + "/dadosRubrica/ideProcessoIRRF"
						
						If (nOpc == 3 .And. nT5Nb > 1 .And. oDados:XPathHasNode( cT5NPath ) ) .OR. (oDados:XPathHasNode( cT5NPath ) .And. lAddLine)
												
							oModel:GetModel( "MODEL_T5Nb" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5Nb" ):AddLine()		
							
						EndIf
										
						If TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "/nrProc"), cT5NPath2 + "/nrProc" )
							cIdProc := FGetIdInt( "", "nrProc",,cT5NPath + "/nrProc",,,@cInconMsg, @nSeqErrGrv,,, @lEmpty )
							oModel:LoadValue( "MODEL_T5Nb", "T5N_IDPROC",	cIdProc)
							oModel:LoadValue( "MODEL_T5Nb", "T5N_NINCID",	"02")
							lDelLine := Iif(lEmpty,.T.,lEmpty)
						EndIf
							
						If !Empty(cIdProc)
							If TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "/codSusp"), cT5NPath2 + "/codSusp" )
								oModel:LoadValue("MODEL_T5Nb", "T5N_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal(cT5NPath + "/codSusp", "C", .F., @aIncons, .F., '', '' ), cIdProc, .F.,, @cInconMsg, @nSeqErrGrv ) )
							EndIf
						EndIf		
															
						//Deleto a linha do modelo caso um campo chave seja excluído
						If lDelLine
							
							nLinha := Iif(!lAddLine, nT5Nb, nTamModel+nT5Nb)		
							
							oModel:GetModel( 'MODEL_T5Nb' ):GoLine(nLinha) 
							oModel:GetModel( 'MODEL_T5Nb' ):DeleteLine()
							
							lDelLine := .F.
						
						EndIf			 
											
						nT5Nb++
					EndDo
						
					//-- ideProcessoFGTS
					//Deleto todas as linhas do Grid
					nlJ := 1
					cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoFGTS"
					
					//Recebo o tamanho do model
					nTamModel 	:= oModel:GetModel( "MODEL_T5Nc" ):Length()
					lAddLine 	:= .T.
			
					If nOpc == 4 .and. TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "[1]/nrProc"), cT5NPath + "/nrProc" )
						For nlJ := 1 to nTamModel
							oModel:GetModel( "MODEL_T5Nc" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_T5Nc" ):DeleteLine()
						Next nlJ
					Else
						lAddLine := .F.
					EndIf		
						
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nT5Nc	:= 1	
					While oDados:XPathHasNode(cCabec + cTagOper + "/dadosRubrica/ideProcessoFGTS[" + cValToChar(nT5Nc)+ "]" ) .OR. ( nT5Nc <= nTamModel .AND. !lAddLine )
						
						cT5NPath	:= cCabec + cTagOper + "/dadosRubrica/ideProcessoFGTS[" + cValToChar(nT5Nc)+ "]"
						cT5NPath2 	:= cCabec + cTagOper + "/dadosRubrica/ideProcessoFGTS"
						
						If (nOpc == 3 .And. nT5Nc > 1 .And. oDados:XPathHasNode( cT5NPath ) ) .OR. (oDados:XPathHasNode( cT5NPath ) .And. lAddLine)
						
							oModel:GetModel( "MODEL_T5Nc" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5Nc" ):AddLine()
							
						EndIf
							
						If TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "/nrProc"), cT5NPath2 + "/nrProc" )
							cIdProc := FGetIdInt( "", "nrProc",,cT5NPath + "/nrProc",,,@cInconMsg, @nSeqErrGrv,,, @lEmpty )
							oModel:LoadValue( "MODEL_T5Nc", "T5N_IDPROC", cIdProc)
							oModel:LoadValue( "MODEL_T5Nc", "T5N_NINCID", "03")
							lDelLine := Iif(lEmpty,.T.,lEmpty)
		
						EndIf
						
						//Deleto a linha do modelo caso um campo chave seja excluído
						If lDelLine
							
							nLinha := Iif(!lAddLine, nT5Nc, nTamModel+nT5Nc)		
							
							oModel:GetModel( 'MODEL_T5Nc' ):GoLine(nLinha) 
							oModel:GetModel( 'MODEL_T5Nc' ):DeleteLine()
							
							lDelLine := .F.
						
						EndIf
												
						nT5Nc++
					EndDo
						
					//-- ideProcessoSIND
					//Deleto todas as linhas do Grid
					nlJ := 1
					cT5NPath := cCabec + cTagOper + "/dadosRubrica/ideProcessoSIND"
					
					//Recebo o tamanho do model
					nTamModel 	:= oModel:GetModel( "MODEL_T5Nd" ):Length()
					lAddLine 	:= .T.
			
					If nOpc == 4 .and. TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "[1]/nrProc"), cT5NPath + "/nrProc" )
						For nlJ := 1 to nTamModel
							oModel:GetModel( "MODEL_T5Nd" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_T5Nd" ):DeleteLine()
						Next nlJ
					Else
						lAddLine := .F.
					EndIf		
						
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nT5Nd	:= 1
					While oDados:XPathHasNode( cCabec + cTagOper + "/dadosRubrica/ideProcessoSIND[" + cValToChar(nT5Nd)+ "]" ) .OR. ( nT5Nd <= nTamModel .AND. !lAddLine )
						
						cT5NPath	:= cCabec + cTagOper + "/dadosRubrica/ideProcessoSIND[" + cValToChar(nT5Nd)+ "]"
						cT5NPath2	:= cCabec + cTagOper + "/dadosRubrica/ideProcessoSIND"
			
						If (nOpc == 3 .And. nT5Nd > 1 .And. oDados:XPathHasNode( cT5NPath ) ) .OR. (oDados:XPathHasNode( cT5NPath ) .And. lAddLine)
									
							oModel:GetModel( "MODEL_T5Nd" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5Nd" ):AddLine()
						
						EndIf
							
						If TafXNode( oDados, cCodEvent, cOwner, (cT5NPath + "/nrProc"), cT5NPath2 + "/nrProc" )
							cIdProc := FGetIdInt( "", "nrProc",,cT5NPath + "/nrProc",,,@cInconMsg, @nSeqErrGrv,,, @lEmpty )
							oModel:LoadValue( "MODEL_T5Nd", "T5N_IDPROC", cIdProc)
							oModel:LoadValue( "MODEL_T5Nd", "T5N_NINCID", "04")
							lDelLine := Iif(lEmpty,.T.,lEmpty)
	
						EndIf
												
						nT5Nd++
					EndDo
					
					//Deleto a linha do modelo caso um campo chave seja excluído
					If lDelLine
						
						nLinha := Iif(!lAddLine, nT5Nd, nTamModel+nT5Nd)		
						
						oModel:GetModel( 'MODEL_T5Nd' ):GoLine(nLinha) 
						oModel:GetModel( 'MODEL_T5Nd' ):DeleteLine()
						
						lDelLine := .F.
					
					EndIf
					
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
					DisarmTransaction()
				EndIf
					
				oModel:DeActivate()
				If FindFunction('TafClearModel')
					TafClearModel(oModel)
				EndIf
	
			EndIf
			
			If C8R->C8R_STATUS $ '2|6'
				aAdd( aIncons , '000025' ) //'Não é permitido a integração deste evento, enquanto outro estiver pendente de transmissão.'
			EndIf
			                                                                   	
		End Transaction
	
	EndIf  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zerando os arrays e os Objetos utilizados no processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize( aRules, 0 )
	aRules     := Nil
	
	aSize( aChave, 0 )
	aChave     := Nil  
	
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
Static Function TAF232Rul( cTagOper, cInconMsg, nSeqErrGrv, cCodEvent, cOwner )
                             
Local aRull			as array 
Local aInfoComp		as array
Local cCabec			as character

Default cTagOper		:= ""
Default cInconMsg		:= ""
Default nSeqErrGrv	    := ""
Default cCodEvent   	:= ""
Default cOwner      	:= ""

aRull		:= {}   
aInfoComp	:= {}
cCabec		:= "/eSocial/evtTabRubrica/infoRubrica"
				   			  			   			 
//Regras de Inclusao dos campos da tabela de Rubrica
If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + cTagOper + "/ideRubrica/codRubr"))
	Aadd( aRull, { "C8R_CODRUB", cCabec + cTagOper + "/ideRubrica/codRubr", "C", .F. } )    
EndIf

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + cTagOper + "/ideRubrica/ideTabRubr" ))
	Aadd( aRull, { "C8R_IDTBRU", FGetIdInt( "ideTabRubr", "", cCabec + cTagOper + "/ideRubrica/ideTabRubr",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )	    	
EndIf

If TafXNode( oDados , cCodEvent, cOwner,( cCabec + cTagOper + "/dadosRubrica/dscRubr"))
	Aadd( aRull, { "C8R_DESRUB", cCabec + cTagOper + "/dadosRubrica/dscRubr", "C", .F. } )   
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + cTagOper + "/dadosRubrica/natRubr"))
	Aadd( aRull, { "C8R_NATRUB", FGetIdInt( "natRubr", "",+cCabec + cTagOper + "/dadosRubrica/natRubr",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )    	 	
EndIf
			
If TafXNode(oDados , cCodEvent, cOwner, ( cCabec + cTagOper + "/dadosRubrica/tpRubr"))	 
	Aadd( aRull, { "C8R_INDTRB", cCabec + cTagOper + "/dadosRubrica/tpRubr", "C", .F. }) 
Endif

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + cTagOper + "/dadosRubrica/codIncCP"))
	Aadd( aRull, { "C8R_CINTPS", FGetIdInt( "codIncCP", "",+cCabec + cTagOper + "/dadosRubrica/codIncCP",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )    	 
EndIf
	
If TafXNode( oDados , cCodEvent, cOwner,  ( cCabec + cTagOper + "/dadosRubrica/codIncIRRF"))	
	Aadd( aRull, { "C8R_CINTIR", FGetIdInt( "codIncIRRF", "",+cCabec + cTagOper + "/dadosRubrica/codIncIRRF",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )		    
EndIf

If TafXNode( oDados , cCodEvent, cOwner,  ( cCabec + cTagOper + "/dadosRubrica/codIncFGTS"))
	Aadd( aRull, { "C8R_CINTFG", cCabec + cTagOper + "/dadosRubrica/codIncFGTS", "C", .F. } ) 				    
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + cTagOper + "/dadosRubrica/codIncSIND"))
	Aadd( aRull, { "C8R_CINTSL", cCabec + cTagOper + "/dadosRubrica/codIncSIND", "C", .F. } ) 		    		
EndIf

If TafXNode(oDados , cCodEvent, cOwner, ( cCabec + cTagOper + "/dadosRubrica/observacao"))
	Aadd( aRull, {"C8R_OBS", cCabec + cTagOper + "/dadosRubrica/observacao", "C", .F. } ) 			    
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
Local aLogErro	as array
Local aDadosUtil	as array

Local cChave		as character
Local cCodIndMat	as character
            
Default cAlias	:= ""
Default nRecno	:= 1
Default nOpc		:= 1
Default lJob		:= .F.

aCampos 	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
aLogErro	:= {} 
aDadosUtil	:= {}

cChave 	:= ""
cCodIndMat	:= ""
                 
//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8R->( Recno() )
 
If (C8R->C8R_STATUS $ (' 1'))	     
	
	//---------------------------------
	// Validações das regras genéricas
	//---------------------------------   
	If C8R->C8R_EVENTO == "E"
		xVldRegra("C8R","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"C8R")
	
	ElseIf C8R->C8R_EVENTO == "A"  
		xVldRegra("C8R","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"C8R")
		xVldRegra("C8R","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,,"C8R")
	
	ElseIf C8R->C8R_EVENTO == "I"  
		xVldRegra("C8R","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C8R")  
	EndIf
 	       
	aAdd(aDadosUtil, {CtoD("01/" + Substr(C8R->C8R_DTINI,1,2) + "/" + Substr(C8R->C8R_DTINI,3,4)), ;
		LastDate(CtoD("01/" + Substr(C8R->C8R_DTFIN,1,2) + "/" + Substr(C8R->C8R_DTFIN,3,4))), C8R->C8R_FILIAL}) 
	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "C8R" )       


	//-----------------------------
	//        ideRubrica
	//-----------------------------
	//codRubr
	If Empty(C8R->C8R_CODRUB)
		AADD(aLogErro,{"C8R_CODRUB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	ElseIf Upper(Substr(C8R->C8R_CODRUB,1,7)) == 'ESOCIAL'
		AADD(aLogErro,{"C8R_CODRUB","000981","C8R",nRecno}) //STR0602 - "O código de rúbrica não pode conter a expressão "eSocial" nas 7 (sete) primeiras posições."	
	EndIf 
	
	//ideTabRubr
	If Empty(C8R->C8R_IDTBRU)
		AADD(aLogErro,{"C8R_IDTBRU","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	Else
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave	 := C8R->C8R_IDTBRU
		aCampos := {}
		If xValRegTab("T3M",cChave,1,aCampos,@aLogErro, , { "C8R", "C8R_IDTBRU", nRecno })
			If Upper(Substr(C8R->C8R_IDTBRU,1,7)) == 'ESOCIAL'
				AADD(aLogErro,{"C8R_IDTBRU","000981", "C8R",nRecno }) //STR0979 - "O Codigo da Rubrica não pode conter a expressão "eSocial" nas 7 (sete) primeiras posições."   
			EndIf
		EndIf
	EndIf

	//iniValid
	If Empty(C8R->C8R_DTINI)                                           
		//Data obrigatoria para a geracao do XML
		AADD(aLogErro,{"C8R_DTINI","000003","C8R", nRecno }) 	//STR0003 - "Verifique a data Inicial do Registro" 
	ElseIf !xVldFormDt(C8R->C8R_DTINI, "MMAAAA")
		Aadd( aLogErro, { "C8R_DTINI", "000432", "C8R", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf

	//fimValid
	If !Empty(C8R->C8R_DTFIN) 
		If (Len((C8R->C8R_DTFIN)) < 6) .Or. (xFunDtPer(C8R->C8R_DTFIN, .T.) < xFunDtPer(C8R->C8R_DTINI))
			AADD(aLogErro,{"C8R_DTFIN","000004", "C8R", nRecno }) //STR0004 - "Verifique a data Final do Registro"    
		EndIf
		If !xVldFormDt(C8R->C8R_DTFIN, "MMAAAA")
			Aadd( aLogErro, { "C8R_DTFIN", "000432", "C8R", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf		
	EndIf   
	
	//---------------------
	//    dadosRubrica
	//---------------------
	//dscRubr
	If Empty(C8R->C8R_DESRUB)
		AADD(aLogErro,{"C8R_DESRUB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf

	//natRubr
	If Empty(C8R->C8R_NATRUB)
		AADD(aLogErro,{"C8R_NATRUB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	Else	
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_NATRUB
		xValRegTab("C89",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_NATRUB", nRecno })
	EndIf

	//tpRubr
	If Empty(C8R->C8R_INDTRB)
		AADD(aLogErro,{"C8R_INDTRB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	Else
		If !(C8R->C8R_INDTRB $ "1|2|3|4")
			AADD(aLogErro,{"C8R_INDTRB","000006", "C8R", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
		EndIf
	EndIf
	
	//codIncCP
	If Empty(C8R->C8R_CINTPS)
		AADD(aLogErro,{"C8R_CINTPS","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	Else
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_CINTPS
		xValRegTab("C8T",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_CINTPS", nRecno })
	EndIf	

	//codIncIRRF
	If Empty(C8R->C8R_CINTIR)
		AADD(aLogErro,{"C8R_CINTIR","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	Else
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_CINTIR
		xValRegTab("C8U",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_CINTIR", nRecno })
	EndIf	
	
	//codIncFGTS
	If Empty(C8R->C8R_CINTFG)
		AADD(aLogErro,{"C8R_CINTFG","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	Else	
		If !(C8R->C8R_CINTFG $ "00|11|12|21|91")
			AADD(aLogErro,{"C8R_CINTFG","000006", "C8R",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
		EndIf
	EndIf	

	//codIncSIND
	If Empty(C8R->C8R_CINTSL)
		AADD(aLogErro,{"C8R_CINTSL","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	Else
		If !(C8R->C8R_CINTSL $ "00|11|31|91")
			AADD(aLogErro,{"C8R_CINTSL","000006", "C8R",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
		EndIf
	EndIf			
	
	//observacao --> Sem validação
	
	//------------------------------------------------
	// Valido a Grid Processos Judiciais de Terceiros
	//------------------------------------------------	
	DBSelectArea("T5N")
	T5N->( DBSetOrder(1) )
	If T5N->( MSSeek( xFilial("T5N") + C8R->C8R_ID + C8R->C8R_VERSAO ) )
		While T5N->(!Eof()) .and. T5N->(T5N_FILIAL + T5N_ID + T5N_VERSAO) == xFilial("T5N") + C8R->C8R_ID + C8R->C8R_VERSAO
								
			//nrProc-tpProc-extDecisao
			If Empty(T5N->T5N_IDPROC)
				AADD(aLogErro,{"T5N_IDPROC","000010","T5N",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			Else
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := T5N->T5N_IDPROC+"1"
				If xValRegTab("C1G",cChave,8,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ),{ "C8R", "T5N_IDPROC", nRecno })
					
					If T5N->T5N_NINCID == "01" //ideProcessoCP
						
						//tpProc
						cTpProcCP :=	POSICIONE("C1G",8,xFilial("C1G") + T5N->T5N_IDPROC + "1","C1G_TPPROC")
						If !(cTpProcCP $ "1|2")
				      		AADD(aLogErro,{"C1G_TPPROC","000006", "C8R", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
						EndIf
						
						//extDecisao
						If Empty(T5N->T5N_EXTDEC)
							AADD(aLogErro,{"T5N_EXTDEC","000010","T5N",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
						Else
							If !(T5N->T5N_EXTDEC $ "1|2")
				      			AADD(aLogErro,{"T5N_EXTDEC","000006", "C8R", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
							EndIf
						EndIf
						
					EndIf
					
					//-- Validando o 'indMatProc' informado no processo cadastrado através do evento S-1070
					cCodIndMat := POSICIONE("C1G",8,xFilial("C1G") + T5N->T5N_IDPROC + "1","C1G_INDMAT")
				
					//ideProcessoCP|ideProcessoIRRF
					If T5N->T5N_NINCID $ "01|02" .AND. !(cCodIndMat == '000001')
		        		AADD(aLogErro,{"C1G_INDMAT","000980", "C8R", nRecno }) //STR0980 - "Informar um número de processo cadastrado através do evento S-1070, cujo indicativo da matéria do processo seja igual a 1."
					//ideProcessoFGTS
					ElseIf T5N->T5N_NINCID == "03"	.AND. !(cCodIndMat == "000008")
			        	AADD(aLogErro,{"C1G_INDMAT","001038", "C8R", nRecno }) //STR1038 - "Informar um número de processo cadastrado através do evento S-1070, cujo indicativo da matéria do processo seja igual a 7."
					//ideProcessoSIND
					ElseIf T5N->T5N_NINCID == "04" .AND. !(cCodIndMat == "000009")
			        	AADD(aLogErro,{"C1G_INDMAT","001039", "C8R", nRecno }) //STR1039 - "Informar um número de processo cadastrado através do evento S-1070, cujo indicativo da matéria do processo seja igual a 8."
					EndIf
					
				EndIf
			EndIf
			
			//extDecisao
			If T5N->T5N_NINCID $ "01|02|"
				If Empty(T5N->T5N_IDSUSP)
					AADD(aLogErro,{"T5N_IDSUSP","000010","T5N",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
				Else
					//Chave de busca na tabela FILHO ou Consulta padrao
					xValRegTab("T5L",T5N->T5N_IDSUSP,1,,@aLogErro,,{ "C8R","T5N_CODSUS", nRecno })
				EndIf
			EndIf
					
			//codSusp
			If T5N->T5N_NINCID $ "01|02|"
				If Empty(T5N->T5N_IDSUSP)
					AADD(aLogErro,{"T5N_IDSUSP","000010","T5N",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
				Else
					//Chave de busca na tabela FILHO ou Consulta padrao
					xValRegTab("T5L",T5N->T5N_IDSUSP,1,,@aLogErro,,{ "C8R","T5N_CODSUS", nRecno })
				EndIf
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

Default cCampo		:= ""
Default cValorXml		:= ""

cFormatValue	:= ""
cRet			:= ""

If (cCampo == 'C8R_DTINI' .OR. cCampo == 'C8R_DTFIN')
	cFormatValue := StrTran( StrTran( cValorXml, "-", "" ), "/", "")
	cRet := Substr(cFormatValue, 5, 2) + Substr(cFormatValue, 1,4)
Else
	cFormatValue := cValorXml
EndIf  

Return( cRet )
//-------------------------------------------------------------------
/*/{Protheus.doc} VldChvRub           
Função que chama a validação das regras inclusão e alteração de eventos de tabelas 
do e-social (VldEvTab), para a rotina Tabela de Rubricas

@Param
cCampo		- Campo posicionado na tela

@author Denis R. de Oliveira
@since 28/12/2017
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function VldChvRub( cCampo )

Local lRet as logical 

Default cCampo := ""

lRet := .T.
		
	If cCampo == "C8R_CODRUB"  
		lRet	:= VldEvTab("C8R",9,M->C8R_CODRUB+FWFLDGET("C8R_IDTBRU"),FWFLDGET("C8R_DTINI"),FWFLDGET("C8R_DTFIN"),1)        
	ElseIf cCampo == "C8R_IDTBRU" 
		lRet 	:= VldEvTab("C8R",9,FWFLDGET("C8R_CODRUB")+M->C8R_IDTBRU,FWFLDGET("C8R_DTINI"),FWFLDGET("C8R_DTFIN"),1)  
	ElseIf cCampo == "C8R_DTINI"
	 	lRet	:= VldEvTab("C8R",9,FWFLDGET("C8R_CODRUB")+FWFLDGET("C8R_IDTBRU"),M->C8R_DTINI,FWFLDGET("C8R_DTFIN"),1)  
	ElseIf cCampo == "C8R_DTFIN"
		lRet	:= VldEvTab("C8R",9,FWFLDGET("C8R_CODRUB")+FWFLDGET("C8R_IDTBRU"),FWFLDGET("C8R_DTINI"),M->C8R_DTFIN,1)  
	EndIf

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232ExcAll           
Função que para excluir todas as rubricas 
Criada para sanar a necessidade de limpar as rubricas mesmo após uma transmissão

@Param

@author Felipe Rossi Moreira
@since 23/02/2018
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function TAF232ExcAll()
Local oProcessExc := nil
Local cMensagem := ""

cMensagem := "Confirma a exclusão de todas as Rubricas?"+CRLF+CRLF
cMensagem += "Esse procedimento exclui fisicamente os registro não enviados e cria o evento de exclusão para os registros transmitidos com sucesso."

If Aviso("Exclusão Rubricas", cMensagem, {"Sim","Não"}, 3) == 1
	oProcessExc := TAFProgress():New( { |lEnd| TAF232ExcRegs(@lEnd, @oProcessExc) }, "Execluindo Registros", .F. )
	oProcessExc:Activate()
endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232ExcRegs           
Laço para exclusão de todas as rubricas e interação com o TAFProgress

@Param
lEnd 	  - Controle de encerramento do progresso
oProcessExc - objeto de interação do progresso

@author Felipe Rossi Moreira
@since 23/02/2018
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function TAF232ExcRegs(lEnd, oProcessExc)
Local oModel
Local nQtdReg := 0

oProcessExc:Set1Progress(C8R->( RecCount() ))
oModel := FWLoadModel("TAFA232")

conout("Exclusão de Rubricas")

C8R->( dbSetOrder(1) )
C8R->( dbGoTop() )
C8R->( dbSeek(xFilial("C8R")) )

while C8R->( !Eof() ) .And. C8R->C8R_FILIAL == xFilial("C8R")
	oProcessExc:Inc1Progress("Rubrica " + C8R->( AllTrim(C8R_CODRUB) +"/"+ AllTrim(C8R_IDTBRU) +" - "+ AllTrim(C8R_DESRUB) ))
	conout(Space(5)+"Rubrica " + C8R->( AllTrim(C8R_CODRUB) +"/"+ AllTrim(C8R_IDTBRU) +" - "+ AllTrim(C8R_DESRUB) ))

	if C8R->C8R_EVENTO <> 'E' .And. C8R->C8R_ATIVO == '1' 
	
		oProcessExc:Set2Progress(3)
		oProcessExc:Inc2Progress("Abrindo")
	
		oModel:SetOperation(5)
		oModel:Activate()
	
		oProcessExc:Inc2Progress("Excluindo")
		If oModel:VldData(oModel:cId,.F.)
			If oModel:CommitData()
				conout( Space(5)+Space(5) + "Registro excluido")
				nQtdReg ++
			Else
				conout( Space(5)+Space(5) + "Erro ao Executar o Commit")
			EndIf
		Else
			conout( Space(5)+Space(5) + AllTrim(oModel:GetErrorMessage()[6]))
		EndIf
		oModel:DeActivate()
		oProcessExc:Inc2Progress("Excluído")
	endif
	C8R->( dbSkip() )
enddo

oModel:Destroy()

oProcessExc:Inc1Progress( "Foram excluídos " + AllTrim(Str(nQtdReg)) + " registros." )
oProcessExc:Inc2Progress( "Concluído" )

MsgInfo( "Foram excluídos " + AllTrim(Str(nQtdReg)) + " registros." )

Return()