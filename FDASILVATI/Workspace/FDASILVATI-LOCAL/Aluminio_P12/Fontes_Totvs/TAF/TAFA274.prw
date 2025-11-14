#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA274.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA274
Cadastro de Bases Retenção, Deduções e Contribuições

@author Anderson Costa
@since 24/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA274()

Local cTitulo, cMensagem	:= ""
Local oBrw := FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0017 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0018 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription(STR0001)    //"Bases Retenção, Deduções e Contribuições"
	oBrw:SetAlias('CMX')
	oBrw:SetMenuDef( 'TAFA274' )
	oBrw:SetFilterDefault( "CMX_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	oBrw:AddLegend( "CMX_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
	oBrw:AddLegend( "CMX_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
	oBrw:AddLegend( "CMX_EVENTO == 'E' ", "RED", "Registro Excluído" )
EndIf

oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 24/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF274Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf274Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CMX', 'TAFA274' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA274' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA274" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 24/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCMX  :=  FWFormStruct( 1, 'CMX' )
Local oStruCMZ  :=  FWFormStruct( 1, 'CMZ' )
Local oStruCR0  :=  FWFormStruct( 1, 'CR0' )
Local oStruCR1  :=  FWFormStruct( 1, 'CR1' )
Local oStruCR2  :=  FWFormStruct( 1, 'CR2' )
Local oStruCR3  :=  FWFormStruct( 1, 'CR3' )
Local oStruCR4  :=  FWFormStruct( 1, 'CR4' )
Local oStruCR5  :=  FWFormStruct( 1, 'CR5' )
Local oStruCR6  :=  FWFormStruct( 1, 'CR6' )
Local oStruCR7  :=  FWFormStruct( 1, 'CR7' )
Local oStruCR8  :=  FWFormStruct( 1, 'CR8' )

Local oModel := MPFormModel():New( 'TAFA274' , , , {|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCMX:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCMZ:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR0:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR1:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR2:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR3:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR4:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR5:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR6:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR7:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCR8:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_CMX', /*cOwner*/, oStruCMX)
oModel:GetModel('MODEL_CMX'):SetPrimaryKey({'CMX_FILIAL', 'CMX_ID', 'CMX_VERSAO'})

oModel:AddGrid('MODEL_CMZ', 'MODEL_CMX', oStruCMZ)
oModel:GetModel('MODEL_CMZ'):SetOptional(.T.)
oModel:GetModel('MODEL_CMZ'):SetUniqueLine({'CMZ_FILIAL', 'CMZ_INSCES'})

oModel:AddGrid('MODEL_CR0', 'MODEL_CMZ', oStruCR0)
oModel:GetModel('MODEL_CR0'):SetOptional(.T.)
oModel:GetModel('MODEL_CR0'):SetUniqueLine({'CR0_FILIAL', 'CR0_INDINC', 'CR0_CODCAT'})    

oModel:AddGrid('MODEL_CR1', 'MODEL_CMZ', oStruCR1)
oModel:GetModel('MODEL_CR1'):SetOptional(.T.)
oModel:GetModel('MODEL_CR1'):SetUniqueLine({'CR1_FILIAL', 'CR1_CNPJOP'})

oModel:AddGrid('MODEL_CR2', 'MODEL_CMZ', oStruCR2)
oModel:GetModel('MODEL_CR2'):SetOptional(.T.)
oModel:GetModel('MODEL_CR2'):SetUniqueLine({'CR2_FILIAL', 'CR2_FPAS'})

oModel:AddGrid('MODEL_CR3', 'MODEL_CMZ', oStruCR3)
oModel:GetModel('MODEL_CR3'):SetOptional(.T.)
oModel:GetModel('MODEL_CR3'):SetUniqueLine({'CR3_FILIAL', 'CR3_INDTP'})

oModel:AddGrid('MODEL_CR4', 'MODEL_CMZ', oStruCR4)
oModel:GetModel('MODEL_CR4'):SetOptional(.T.)
oModel:GetModel('MODEL_CR4'):SetUniqueLine({'CR4_FILIAL', 'CR4_FPAS'})

oModel:AddGrid('MODEL_CR5', 'MODEL_CR4', oStruCR5)
oModel:GetModel('MODEL_CR5'):SetOptional(.T.)
oModel:GetModel('MODEL_CR5'):SetUniqueLine({'CR5_FILIAL', 'CR5_TERCEI'})

oModel:AddGrid('MODEL_CR6', 'MODEL_CMX', oStruCR6)
oModel:GetModel('MODEL_CR6'):SetOptional(.T.)
oModel:GetModel('MODEL_CR6'):SetUniqueLine({'CR6_FILIAL', 'CR6_CNPJPR', 'CR6_INDOBR', 'CR6_NRCNO'})

oModel:AddGrid('MODEL_CR7', 'MODEL_CMX', oStruCR7)
oModel:GetModel('MODEL_CR7'):SetOptional(.T.)
oModel:GetModel('MODEL_CR7'):SetUniqueLine({'CR7_FILIAL', 'CR7_INSCCO', 'CR7_INDOBR', 'CR7_NRCNO'})

oModel:AddGrid('MODEL_CR8', 'MODEL_CMX', oStruCR8)
oModel:GetModel('MODEL_CR8'):SetOptional(.T.)
oModel:GetModel('MODEL_CR8'):SetUniqueLine({'CR8_FILIAL', 'CR8_TPINSC', 'CR8_INSCCO', 'CR8_NRCNO', 'CR8_CODCAT'})

oModel:SetRelation('MODEL_CMZ', {{'CMZ_FILIAL' , 'xFilial( "CMZ" )'}, {'CMZ_ID' , 'CMX_ID'}, {'CMZ_VERSAO' , 'CMX_VERSAO'}}, CMZ->(IndexKey(1)))
oModel:SetRelation('MODEL_CR0', {{'CR0_FILIAL' , 'xFilial( "CR0" )'}, {'CR0_ID' , 'CMX_ID'}, {'CR0_VERSAO' , 'CMX_VERSAO'}, {'CR0_INSCES' , 'CMZ_INSCES'}}, CR0->(IndexKey(1)))
oModel:SetRelation('MODEL_CR1', {{'CR1_FILIAL' , 'xFilial( "CR1" )'}, {'CR1_ID' , 'CMX_ID'}, {'CR1_VERSAO' , 'CMX_VERSAO'}, {'CR1_INSCES' , 'CMZ_INSCES'}}, CR1->(IndexKey(1)))
oModel:SetRelation('MODEL_CR2', {{'CR2_FILIAL' , 'xFilial( "CR2" )'}, {'CR2_ID' , 'CMX_ID'}, {'CR2_VERSAO' , 'CMX_VERSAO'}, {'CR2_INSCES' , 'CMZ_INSCES'}}, CR2->(IndexKey(1)))
oModel:SetRelation('MODEL_CR3', {{'CR3_FILIAL' , 'xFilial( "CR3" )'}, {'CR3_ID' , 'CMX_ID'}, {'CR3_VERSAO' , 'CMX_VERSAO'}, {'CR3_INSCES' , 'CMZ_INSCES'}}, CR3->(IndexKey(1)))
oModel:SetRelation('MODEL_CR4', {{'CR4_FILIAL' , 'xFilial( "CR4" )'}, {'CR4_ID' , 'CMX_ID'}, {'CR4_VERSAO' , 'CMX_VERSAO'}, {'CR4_INSCES' , 'CMZ_INSCES'}}, CR4->(IndexKey(1)))
oModel:SetRelation('MODEL_CR5', {{'CR5_FILIAL' , 'xFilial( "CR5" )'}, {'CR5_ID' , 'CMX_ID'}, {'CR5_VERSAO' , 'CMX_VERSAO'}, {'CR5_INSCES' , 'CMZ_INSCES'}, {'CR5_FPAS' , 'CR4_FPAS'}}, CR5->(IndexKey(1)))
oModel:SetRelation('MODEL_CR6', {{'CR6_FILIAL' , 'xFilial( "CR6" )'}, {'CR6_ID' , 'CMX_ID'}, {'CR6_VERSAO' , 'CMX_VERSAO'}}, CR6->(IndexKey(1)))
oModel:SetRelation('MODEL_CR7', {{'CR7_FILIAL' , 'xFilial( "CR7" )'}, {'CR7_ID' , 'CMX_ID'}, {'CR7_VERSAO' , 'CMX_VERSAO'}}, CR7->(IndexKey(1)))
oModel:SetRelation('MODEL_CR8', {{'CR8_FILIAL' , 'xFilial( "CR8" )'}, {'CR8_ID' , 'CMX_ID'}, {'CR8_VERSAO' , 'CMX_VERSAO'}}, CR8->(IndexKey(1)))

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 24/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'TAFA274' )

Local oStruCMX := FWFormStruct( 2, 'CMX' )
Local oStruCMZ := FWFormStruct( 2, 'CMZ' )
Local oStruCR0 := FWFormStruct( 2, 'CR0' )
Local oStruCR1 := FWFormStruct( 2, 'CR1' )
Local oStruCR2 := FWFormStruct( 2, 'CR2' )
Local oStruCR3 := FWFormStruct( 2, 'CR3' )
Local oStruCR4 := FWFormStruct( 2, 'CR4' )
Local oStruCR5 := FWFormStruct( 2, 'CR5' )
Local oStruCR6 := FWFormStruct( 2, 'CR6' )
Local oStruCR7 := FWFormStruct( 2, 'CR7' )
Local oStruCR8 := FWFormStruct( 2, 'CR8' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CMX', oStruCMX, 'MODEL_CMX' )
oView:EnableTitleView( 'VIEW_CMX', STR0002 ) // "Indicador de Apuração"

oView:AddGrid( 'VIEW_CMZ', oStruCMZ, 'MODEL_CMZ' )
oView:EnableTitleView( 'VIEW_CMZ', STR0003 ) // "Estabelecimento"

oView:AddGrid( 'VIEW_CR0', oStruCR0, 'MODEL_CR0' )
oView:EnableTitleView( 'VIEW_CR0', STR0004 ) // "Base Por Categoria"

oView:AddGrid( 'VIEW_CR1', oStruCR1, 'MODEL_CR1' )
oView:EnableTitleView( 'VIEW_CR1', STR0005 ) // "Base Portuário"

oView:AddGrid( 'VIEW_CR2', oStruCR2, 'MODEL_CR2' )
oView:EnableTitleView( 'VIEW_CR2', STR0006 ) // "Base por FPAS"

oView:AddGrid( 'VIEW_CR3', oStruCR3, 'MODEL_CR3' )
oView:EnableTitleView( 'VIEW_CR3', STR0007 ) // "Cont. Previdência Social"

oView:AddGrid( 'VIEW_CR4', oStruCR4, 'MODEL_CR4' )
oView:EnableTitleView( 'VIEW_CR4', STR0008 ) // "Cont. Outras Entidades"

oView:AddGrid( 'VIEW_CR5', oStruCR5, 'MODEL_CR5' )
oView:EnableTitleView( 'VIEW_CR5', STR0009 ) // "Cont. Terceiros"

oView:AddGrid( 'VIEW_CR6', oStruCR6, 'MODEL_CR6' )
//oView:EnableTitleView( 'VIEW_CR6', STR0010 ) // "Id. Prestador"

oView:AddGrid( 'VIEW_CR7', oStruCR7, 'MODEL_CR7' )
//oView:EnableTitleView( 'VIEW_CR7', STR0011 ) // "Id. Contratante"

oView:AddGrid( 'VIEW_CR8', oStruCR8, 'MODEL_CR8' )
//oView:EnableTitleView( 'VIEW_CR8', STR0012 ) // "Remuneração Contratante"

oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 30 )
oView:CreateHorizontalBox( 'PAINEL_INTERMEDIARIO', 25 )
oView:CreateHorizontalBox( 'PAINEL_INFERIOR', 45 )

// **** PAINEL SUPERIOR **** 

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0002 ) // "Indicador de Apuração"
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0010 ) // "Id. Prestador"
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA03', STR0011 ) // "Id. Contratante"
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA04', STR0012 ) // "Remuneração Contratante"

oView:CreateHorizontalBox( 'CMX', 100,,, 'FOLDER_SUPERIOR', 'ABA01')
oView:CreateHorizontalBox( 'CR6', 100,,, 'FOLDER_SUPERIOR', 'ABA02' )
oView:CreateHorizontalBox( 'CR7', 100,,, 'FOLDER_SUPERIOR', 'ABA03' )
oView:CreateHorizontalBox( 'CR8', 100,,, 'FOLDER_SUPERIOR', 'ABA04' )

// **** PAINEL INTERMEDIARIO **** 

oView:CreateFolder( 'FOLDER_INTERMEDIARIO', 'PAINEL_INTERMEDIARIO' )

oView:AddSheet( 'FOLDER_INTERMEDIARIO', 'ABA01', STR0003 ) // "Estabelecimento"

oView:CreateHorizontalBox( 'CMZ', 100,,, 'FOLDER_INTERMEDIARIO', 'ABA01')

// **** PAINEL INFERIOR **** 

oView:CreateFolder( 'FOLDER_INFERIOR', 'PAINEL_INFERIOR' )

oView:AddSheet( 'FOLDER_INFERIOR', 'ABA01', STR0004 ) // "Base Por Categoria"
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA02', STR0005 ) // "Base Portuário"
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA03', STR0006 ) // "Base por FPAS"
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA04', STR0007 ) // "Cont. Previdência Social"
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA05', STR0008 ) // "Cont. Outras Entidades"

oView:CreateHorizontalBox( 'CR0', 100,,, 'FOLDER_INFERIOR', 'ABA01')
oView:CreateHorizontalBox( 'CR1', 100,,, 'FOLDER_INFERIOR', 'ABA02')
oView:CreateHorizontalBox( 'CR2', 100,,, 'FOLDER_INFERIOR', 'ABA03')
oView:CreateHorizontalBox( 'CR3', 100,,, 'FOLDER_INFERIOR', 'ABA04')
oView:CreateHorizontalBox( 'CR4', 40,,, 'FOLDER_INFERIOR', 'ABA05')
oView:CreateHorizontalBox( 'CR5', 60,,, 'FOLDER_INFERIOR', 'ABA05')

oView:SetOwnerView( 'VIEW_CMX' , 'CMX')
oView:SetOwnerView( 'VIEW_CMZ' , 'CMZ')
oView:SetOwnerView( 'VIEW_CR0' , 'CR0')
oView:SetOwnerView( 'VIEW_CR1' , 'CR1')
oView:SetOwnerView( 'VIEW_CR2' , 'CR2')
oView:SetOwnerView( 'VIEW_CR3' , 'CR3')
oView:SetOwnerView( 'VIEW_CR4' , 'CR4')
oView:SetOwnerView( 'VIEW_CR5' , 'CR5')
oView:SetOwnerView( 'VIEW_CR6' , 'CR6')
oView:SetOwnerView( 'VIEW_CR7' , 'CR7')
oView:SetOwnerView( 'VIEW_CR8' , 'CR8')

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCMX, 'CMX')
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF274Grv    
Funcao de gravacao para atender o registro S-1400 (Bases de Cálculo, Retenção, Deduções e Contribuições)

@parametros:                
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oDados -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Anderson Costa
@since 27/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF274Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cInfEvento 	:= "/evtFpBasesContrib/infEvento"
Local cCmpsNoUpd 	:= "|CMX_FILIAL|CMX_ID|CMX_VERSAO|CMX_VERANT|CMX_PROTUL|CMX_PROTPN|CMX_EVENTO|CMX_STATUS|CMX_ATIVO|"
Local cMensagem  	:= "" 
Local cInconMsg	:= ""
Local nlI        	:= 0  
Local lRet       	:= .F. 			
Local aIncons		:= {} 			
Local aRules    	:= {} 
Local aChave    	:= {}  
Local oModel    	:= Nil

Local nCMZ			:= 0
Local nCR0			:= 0
Local nCR1			:= 0
Local nCR2			:= 0
Local nCR3			:= 0
Local nCR4			:= 0
Local nCR5			:= 0
Local nCR6			:= 0
Local nCR7			:= 0
Local nCR8			:= 0
  
Local cCMZPath 	:= ""
Local cCR0Path 	:= ""
Local cCR1Path 	:= ""
Local cCR2Path 	:= ""
Local cCR3Path 	:= ""
Local cCR4Path 	:= ""
Local cCR5Path 	:= ""
Local cCR6Path 	:= ""
Local cCR7Path 	:= ""
Local cCR8Path 	:= ""

Local nGetId		:= 0
Local nJ 			:= 0
  
Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout  	:= ""
Default nOpc     	:= 1 			
Default cFilEv   	:= ""			
Default oXML     	:= Nil


// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0017 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else
	oDados := oXML
	
	Aadd( aChave, { "C", "CMX_INDAPU", cInfEvento + "/ideEvento/indApuracao", .F. } )
	Aadd( aChave, { "C", "CMX_PERAPU", cInfEvento + "/ideEvento/perApuracao", .F. } )
	
	Begin Transaction											
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'CMX', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA274', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF274Rul()								                
	        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
			   	oModel:LoadValue( "MODEL_CMX", "CMX_FILIAL", CMX->CMX_FILIAL )
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CMX", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
				Next			        							
	
				// CMZ
				nCMZ := 1
				cCMZPath := cInfEvento + "/infoBasesContrib/ideEstabelecimento[" + AllTrim(Str(nCMZ)) + "]"
	
				If nOpc == 4 .And. oDados:XPathHasNode( cCMZPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_CMZ' ):Length()
						oModel:GetModel( 'MODEL_CMZ' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMZ' ):DeleteLine()
					Next nJ
				EndIf 
	
				While oDados:XPathHasNode( cCMZPath )
					
					If nOpc == 4 .Or. nCMZ > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CMZ" ):LVALID := .T. 
	
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CMZ" ):AddLine()
					EndIf
					
					// Grava dados no model
	            	oModel:LoadValue( "MODEL_CMZ", "CMZ_TPINSC", FTafGetVal( cCMZPath + "/tpInscricao", "C", .F., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_CMZ", "CMZ_INSCES", FTafGetVal( cCMZPath + "/nrInscricao", "C", .F., @aIncons, .T. ) )
	
					// CR0
					nCR0 := 1
					cCR0Path := cCMZPath + "/basesPorCategoria[" + AllTrim(Str(nCR0)) + "]"
	
					If nOpc == 4 .And. oDados:XPathHasNode( cCR0Path )
						For nJ := 1 to oModel:GetModel( 'MODEL_CR0' ):Length()
							oModel:GetModel( 'MODEL_CR0' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CR0' ):DeleteLine()
						Next nJ
					EndIf 
	
					While oDados:XPathHasNode( cCR0Path  )
		
						If nOpc == 4 .Or. nCR0 > 1
						
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CR0" ):LVALID := .T.
							 
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CR0" ):AddLine()
						EndIf
	
	            		nGetId := FGetIdInt( "catTrabalhador", , cCR0Path + "/codCateg" )
	            		
	            		oModel:LoadValue( "MODEL_CR0", "CR0_INDINC", FTafGetVal( cCR0Path + "/indIncidencia", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR0", "CR0_CODCAT", FTafGetVal( nGetId, "C", .T., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR0", "CR0_BASECP", FTafGetVal( cCR0Path + "/vlrBcCP", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR0", "CR0_VLBC15", FTafGetVal( cCR0Path + "/vlrBcCP15", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR0", "CR0_VLBC20", FTafGetVal( cCR0Path + "/vlrBcCP20", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR0", "CR0_VLBC25", FTafGetVal( cCR0Path + "/vlrBcCP25", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR0", "CR0_VLDESC", FTafGetVal( cCR0Path + "/vlrDescCP", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR0", "CR0_VLSALF", FTafGetVal( cCR0Path + "/vlrSalFam", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR0", "CR0_VLSALM", FTafGetVal( cCR0Path + "/vlrSalMat", "N", .F., @aIncons, .T. ) )
						
						nCR0++
						cCR0Path := cCMZPath + "/basesPorCategoria[" + AllTrim(Str(nCR0)) + "]" 
					EndDo // Fim - CR0
	
					// CR1
					nCR1 := 1
					cCR1Path := cCMZPath + "/basesPorOperPortuario[" + AllTrim(Str(nCR1)) + "]"
	
					If nOpc == 4 .And. oDados:XPathHasNode( cCR1Path )
						For nJ := 1 to oModel:GetModel( 'MODEL_CR1' ):Length()
							oModel:GetModel( 'MODEL_CR1' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CR1' ):DeleteLine()
						Next nJ
					EndIf 
	
					While oDados:XPathHasNode( cCR1Path  )
		
						If nOpc == 4 .Or. nCR1 > 1
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CR1" ):LVALID := .T.
	
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CR1" ):AddLine()
						EndIf
	            		
	            		oModel:LoadValue( "MODEL_CR1", "CR1_CNPJOP", FTafGetVal( cCR1Path + "/cnpjOpPortuario", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR1", "CR1_VLBCOP", FTafGetVal( cCR1Path + "/vlrBcOpPortuario", "N", .F., @aIncons, .T. ) )
						
						nCR1++
						cCR1Path := cCMZPath + "/basesPorOperPortuario[" + AllTrim(Str(nCR1)) + "]"
					EndDo // Fim - CR1
	
					// CR2
					nCR2 := 1
					cCR2Path := cCMZPath + "/basesPorFpas[" + AllTrim(Str(nCR2)) + "]"
	
					If nOpc == 4 .And. oDados:XPathHasNode( cCR2Path )
						For nJ := 1 to oModel:GetModel( 'MODEL_CR2' ):Length()
							oModel:GetModel( 'MODEL_CR2' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CR2' ):DeleteLine()
						Next nJ
					EndIf 
	
					While oDados:XPathHasNode( cCR2Path  )
		
						If nOpc == 4 .Or. nCR2 > 1
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CR2" ):LVALID := .T.
	
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CR2" ):AddLine()
						EndIf
	
	            		nGetId := FGetIdInt( "fpas", "codTerceiros", cCR2Path + "/fpas", cCR2Path + "/codTerceiros" )
	            		
	            		oModel:LoadValue( "MODEL_CR2", "CR2_FPAS", FTafGetVal( nGetId, "C", .T., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR2", "CR2_BCTERC", FTafGetVal( cCR2Path + "/bcTerceiros", "N", .F., @aIncons, .T. ) )
						
						nCR2++
						cCR2Path := cCMZPath + "/basesPorFpas[" + AllTrim(Str(nCR2)) + "]"
					EndDo // Fim - CR2
					
					// CR3
					nCR3 := 1
					cCR3Path := cCMZPath + "/contribPrevSocial[" + AllTrim(Str(nCR3)) + "]"
	
					If nOpc == 4 .And. oDados:XPathHasNode( cCR3Path )
						For nJ := 1 to oModel:GetModel( 'MODEL_CR3' ):Length()
							oModel:GetModel( 'MODEL_CR3' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CR3' ):DeleteLine()
						Next nJ
					EndIf 
	
					While oDados:XPathHasNode( cCR3Path  )
		
						If nOpc == 4 .Or. nCR3 > 1
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CR3" ):LVALID := .T.
	
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CR3" ):AddLine()
						EndIf
	
	            		nGetId := FGetIdInt( "tpContrib", , cCR3Path + "/indTpContrib" )
	
	            		oModel:LoadValue( "MODEL_CR3", "CR3_INDTP", FTafGetVal( nGetId, "C", .T., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR3", "CR3_VLCONT", FTafGetVal( cCR3Path + "/vlrContribuicao", "N", .F., @aIncons, .T. ) )
						
						nCR3++
						cCR3Path := cCMZPath + "/contribPrevSocial[" + AllTrim(Str(nCR3)) + "]"
					EndDo // Fim - CR3
	
					// CR4
					nCR4 := 1
					cCR4Path := cCMZPath + "/contribOutrasEntidades[" + AllTrim(Str(nCR4)) + "]"
	
					If nOpc == 4 .And. oDados:XPathHasNode( cCR4Path )
						For nJ := 1 to oModel:GetModel( 'MODEL_CR4' ):Length()
							oModel:GetModel( 'MODEL_CR4' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CR4' ):DeleteLine()
						Next nJ
					EndIf 
	
					While oDados:XPathHasNode( cCR4Path  )
		
						If nOpc == 4 .Or. nCR4 > 1
							// Informa que a linha está para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CR4" ):LVALID := .T.
	
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CR4" ):AddLine()
						EndIf
	
	            		nGetId := FGetIdInt( "fpas", "codTerceiros", cCR4Path + "/fpas", cCR4Path + "/codTerceiros" )
	            		
	            		oModel:LoadValue( "MODEL_CR4", "CR4_FPAS", FTafGetVal( nGetId, "C", .T., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CR4", "CR4_VLTOT", FTafGetVal( cCR4Path + "/vlrTotTerceiros", "N", .F., @aIncons, .T. ) )
						
						// CR5
						nCR5 := 1
						cCR5Path := cCR4Path + "/contribTerceiro[" + AllTrim(Str(nCR5)) + "]"
	
						If nOpc == 4 .And. oDados:XPathHasNode( cCR5Path )
							For nJ := 1 to oModel:GetModel( 'MODEL_CR5' ):Length()
								oModel:GetModel( 'MODEL_CR5' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CR5' ):DeleteLine()
							Next nJ
						EndIf 
	
						While oDados:XPathHasNode( cCR5Path  )
	
							If nOpc == 4 .Or. nCR5 > 1
								// Informa que a linha está para que seja incluída uma nova linha
								oModel:GetModel( "MODEL_CR5" ):LVALID := .T.
	
								// Inclui uma linha a cada volta do laço
								oModel:GetModel( "MODEL_CR5" ):AddLine()
							EndIf
	
							nGetId := FGetIdInt( "fpas", "codTerceiros", cCR5Path + "/fpas", cCR5Path + "/codTerceiros" )
	
							oModel:LoadValue( "MODEL_CR5", "CR5_TERCEI", FTafGetVal( cCR5Path + "/codTerceiro", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CR5", "CR5_ALIQTE", FTafGetVal( cCR5Path + "/aliqTerceiro", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CR5", "CR5_BASECP", FTafGetVal( cCR5Path + "/vlrTerceiro", "N", .F., @aIncons, .T. ) )
	
							nCR5++
							cCR5Path := cCR4Path + "/contribTerceiro[" + AllTrim(Str(nCR5)) + "]"
						EndDo // Fim - CR5
	
						nCR4++
						cCR4Path := cCMZPath + "/contribOutrasEntidades[" + AllTrim(Str(nCR4)) + "]"
					EndDo // Fim - CR4
					
					nCMZ++
					cCMZPath := cInfEvento + "/infoBasesContrib/ideEstabelecimento[" + AllTrim(Str(nCMZ)) + "]"
				EndDo
	
				// CR6
				nCR6 := 1
				cCR6Path := cInfEvento + "/infoBasesContrib/infoCessaoMaoObra/retencaoEfetuada/idePrestadorObra[" + AllTrim(Str(nCR6)) + "]"
	
				If nOpc == 4 .And. oDados:XPathHasNode( cCR6Path )
					For nJ := 1 to oModel:GetModel( 'MODEL_CR6' ):Length()
						oModel:GetModel( 'MODEL_CR6' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CR6' ):DeleteLine()
					Next nJ
				EndIf 
	
				While oDados:XPathHasNode( cCR6Path  )
	
					If nOpc == 4 .Or. nCR6 > 1
						// Informa que a linha está para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CR6" ):LVALID := .T.
	
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CR6" ):AddLine()
					EndIf
	
					nGetId := FGetIdInt( "fpas", "codTerceiros", cCR6Path + "/fpas", cCR6Path + "/codTerceiros" )
	
					oModel:LoadValue( "MODEL_CR6", "CR6_CNPJPR", FTafGetVal( cCR6Path + "/cnpjPrestador", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR6", "CR6_INDOBR", FTafGetVal( cCR6Path + "/indObra", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR6", "CR6_NRCNO", FTafGetVal( cCR6Path + "/nrCno", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR6", "CR6_VLRETE", FTafGetVal( cCR6Path + "/vlrRetencao", "N", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR6", "CR6_VLADIC", FTafGetVal( cCR6Path + "/vlrAdicional", "N", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR6", "CR6_VLNRET", FTafGetVal( cCR6Path + "/vlrNaoRetido", "N", .F., @aIncons, .T. ) )
	
					If oDados:XPathHasNode( cCR6Path + "/proprietarioCNO[1]" )
						oModel:LoadValue( "MODEL_CR6", "CR6_TPINSC", FTafGetVal( cCR6Path + "/proprietarioCNO[1]/tpInscProprietario", "C", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CR6", "CR6_NRINSC", FTafGetVal( cCR6Path + "/proprietarioCNO[1]/nrInscProprietario", "C", .F., @aIncons, .T. ) )
					EndIf
	
					nCR6++
					cCR6Path := cInfEvento + "/infoBasesContrib/infoCessaoMaoObra/retencaoEfetuada/idePrestadorObra[" + AllTrim(Str(nCR6)) + "]"
				EndDo // Fim - CR6
	
				// CR7
				nCR7 := 1
				cCR7Path := cInfEvento + "/infoBasesContrib/infoCessaoMaoObra/retencaoSofrida/ideContratanteObra[" + AllTrim(Str(nCR7)) + "]"
	
				If nOpc == 4 .And. oDados:XPathHasNode( cCR7Path )
					For nJ := 1 to oModel:GetModel( 'MODEL_CR7' ):Length()
						oModel:GetModel( 'MODEL_CR7' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CR7' ):DeleteLine()
					Next nJ
				EndIf 
	
				While oDados:XPathHasNode( cCR7Path  )
	
					If nOpc == 4 .Or. nCR7 > 1
						// Informa que a linha está para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CR7" ):LVALID := .T.
	
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CR7" ):AddLine()
					EndIf
	
					nGetId := FGetIdInt( "fpas", "codTerceiros", cCR7Path + "/fpas", cCR7Path + "/codTerceiros" )
	
					oModel:LoadValue( "MODEL_CR7", "CR7_TPINOB", FTafGetVal( cCR7Path + "/tpInscContratante", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR7", "CR7_INSCCO", FTafGetVal( cCR7Path + "/nrInscContratante", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR7", "CR7_INDOBR", FTafGetVal( cCR7Path + "/indObra", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR7", "CR7_NRCNO", FTafGetVal( cCR7Path + "/nrCno", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR7", "CR7_VLRETE", FTafGetVal( cCR7Path + "/vlrRetencao", "N", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR7", "CR7_VLADIC", FTafGetVal( cCR7Path + "/vlrAdicional", "N", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR7", "CR7_VLNRET", FTafGetVal( cCR7Path + "/vlrNaoRetido", "N", .F., @aIncons, .T. ) )
	
					If oDados:XPathHasNode( cCR7Path + "/proprietarioCNO[1]" )
						oModel:LoadValue( "MODEL_CR7", "CR7_TPINSC", FTafGetVal( cCR7Path + "/proprietarioCNO[1]/tpInscProprietario", "C", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CR7", "CR7_NRINSC", FTafGetVal( cCR7Path + "/proprietarioCNO[1]/nrInscProprietario", "C", .F., @aIncons, .T. ) )
					EndIf
	
					nCR7++
					cCR7Path := cInfEvento + "/infoBasesContrib/infoCessaoMaoObra/retencaoSofrida/ideContratanteObra[" + AllTrim(Str(nCR7)) + "]"
				EndDo // Fim - CR7
	
				// CR8
				nCR8 := 1
				cCR8Path := cInfEvento + "/infoBasesContrib/infoCessaoMaoObra/remunPorContratante[" + AllTrim(Str(nCR8)) + "]"
	
				If nOpc == 4 .And. oDados:XPathHasNode( cCR8Path )
					For nJ := 1 to oModel:GetModel( 'MODEL_CR8' ):Length()
						oModel:GetModel( 'MODEL_CR8' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CR8' ):DeleteLine()
					Next nJ
				EndIf 
	
				While oDados:XPathHasNode( cCR8Path  )
	
					If nOpc == 4 .Or. nCR8 > 1
						// Informa que a linha está para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CR8" ):LVALID := .T.
	
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CR8" ):AddLine()
					EndIf
	
					nGetId := FGetIdInt( "catTrabalhador", , cCR8Path + "/codCateg" )
	
					oModel:LoadValue( "MODEL_CR8", "CR8_TPINSC", FTafGetVal( cCR8Path + "/tpInscContratante", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR8", "CR8_INSCCO", FTafGetVal( cCR8Path + "/nrInscContratante", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR8", "CR8_NRCNO", FTafGetVal( cCR8Path + "/nrCno", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CR8", "CR8_CODCAT", FTafGetVal( nGetId, "C", .T., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CR8", "CR8_BCCP", FTafGetVal( cCR8Path + "/bcCP", "N", .F., @aIncons, .T. ) )
	
					If oDados:XPathHasNode( cCR8Path + "/proprietarioCNO[1]" )
						oModel:LoadValue( "MODEL_CR8", "CR8_TPINSP", FTafGetVal( cCR8Path + "/proprietarioCNO[1]/tpInscProprietario", "C", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CR8", "CR8_NRINSC", FTafGetVal( cCR8Path + "/proprietarioCNO[1]/nrInscProprietario", "C", .F., @aIncons, .T. ) )
					EndIf
	
					nCR8++
					cCR8Path := cInfEvento + "/infoBasesContrib/infoCessaoMaoObra/remunPorContratante[" + AllTrim(Str(nCR8)) + "]"
				EndDo // Fim - CR8
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Empty (cInconMsg)
				If TafFormCommit ( oModel )	
	      			Aadd(aIncons, "ERRO19")
		       Else
		      		lRet  := .T.
		    	End
	       Else
	       	Aadd (aIncons, cInconMsg)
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
/*/{Protheus.doc} TAF274Rul           

Regras para gravacao das informacoes do registro S-1400 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes

@author Anderson Costa
@since 27/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF274Rul()
                                 
Local aRull := {}
Local cInfEvento := "/evtFpBasesContrib/infEvento"

Aadd( aRull, { "CMX_INDAPU", cInfEvento + "/ideEvento/indApuracao", "C", .F. } ) //indApuracao
Aadd( aRull, { "CMX_PERAPU", cInfEvento + "/ideEvento/perApuracao", "C", .F. } ) //perApuracao
Aadd( aRull, { "CMX_INDCON", cInfEvento + "/ideConteudo/indConteudo", "C", .F. } ) //indConteudo
	                      
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Anderson Costa
@Since 09/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )
                          
Local cVerAnt    	:= ""  
Local cProtocolo 	:= ""
Local cVersao    	:= ""
Local cEvento    	:= ""
Local cChvRegAnt 	:= ""
Local nOperation 	:= oModel:GetOperation()

Local nlI, nlY   	:= 0

Local nCMZ	:= 0
Local nCR0, nCR0Add := 0
Local nCR1, nCR1Add := 0
Local nCR2, nCR2Add := 0
Local nCR3, nCR3Add := 0
Local nCR4, nCR4Add := 0
Local nCR5, nCR5Add := 0
Local nCR6 := 0
Local nCR7 := 0
Local nCR8 := 0
   
Local aGravaCMX := {}
Local aGravaCMZ := {}
Local aGravaCR0 := {}
Local aGravaCR1 := {}
Local aGravaCR2 := {}
Local aGravaCR3 := {}
Local aGravaCR4 := {}
Local aGravaCR5 := {}
Local aGravaCR6 := {}
Local aGravaCR7 := {}
Local aGravaCR8 := {}

Local oModelCMX  := Nil
Local oModelCMZ  := Nil
Local oModelCR0  := Nil
Local oModelCR1  := Nil
Local oModelCR2  := Nil
Local oModelCR3  := Nil
Local oModelCR4  := Nil
Local oModelCR5  := Nil
Local oModelCR6  := Nil
Local oModelCR7  := Nil
Local oModelCR8  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CMX', 'CMX_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMX->( DbSetOrder( 3 ) )
	    If CMX->( MsSeek( xFilial( 'CMX' ) + M->CMX_ID + '1' ) )
	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CMX->CMX_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					oModel:DeActivate()
					oModel:SetOperation( 4 ) 	
					oModel:Activate()
		        EndIf
		        
				oModelCMX := oModel:GetModel( 'MODEL_CMX' )     
				oModelCMZ := oModel:GetModel( 'MODEL_CMZ' )     
				oModelCR0 := oModel:GetModel( 'MODEL_CR0' )     
				oModelCR1 := oModel:GetModel( 'MODEL_CR1' )     
				oModelCR2 := oModel:GetModel( 'MODEL_CR2' )     
				oModelCR3 := oModel:GetModel( 'MODEL_CR3' )     
				oModelCR4 := oModel:GetModel( 'MODEL_CR4' )     
				oModelCR5 := oModel:GetModel( 'MODEL_CR5' )     
				oModelCR6 := oModel:GetModel( 'MODEL_CR6' )     
				oModelCR7 := oModel:GetModel( 'MODEL_CR7' )     
				oModelCR8 := oModel:GetModel( 'MODEL_CR8' )     
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelCMX:GetValue( "CMX_VERSAO" )				
				cProtocolo := oModelCMX:GetValue( "CMX_PROTUL" )
				cEvento    := oModelCMX:GetValue( "CMX_EVENTO" )				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCMX:aDataModel[ nlI ] )			
						Aadd( aGravaCMX, { oModelCMX:aDataModel[ nlI, nlY, 1 ], oModelCMX:aDataModel[ nlI, nlY, 2 ] } )									
					Next
				Next	       						
				
				For nCMZ := 1 To oModel:GetModel( 'MODEL_CMZ' ):Length()
					oModel:GetModel( 'MODEL_CMZ' ):Goline(nCMZ) 
	
					If !oModel:GetModel( 'MODEL_CMZ' ):IsDeleted()								
						aAdd (aGravaCMZ ,{oModelCMZ:GetValue("CMZ_TPINSC"),;		
											oModelCMZ:GetValue("CMZ_INSCES")} )
		
						For nCR0 := 1 To oModel:GetModel( 'MODEL_CR0' ):Length()
							oModel:GetModel( 'MODEL_CR0' ):GoLine(nCR0) 
							
							If !oModel:GetModel( 'MODEL_CR0' ):IsDeleted()
								aAdd (aGravaCR0 ,{oModelCMZ:GetValue("CMZ_INSCES"),;
									                oModelCR0:GetValue("CR0_INDINC"),;		
													oModelCR0:GetValue("CR0_CODCAT"),;		
													oModelCR0:GetValue("CR0_BASECP"),;		
													oModelCR0:GetValue("CR0_VLBC15"),;		
													oModelCR0:GetValue("CR0_VLBC20"),;		
													oModelCR0:GetValue("CR0_VLBC25"),;		
													oModelCR0:GetValue("CR0_VLDESC"),;		
													oModelCR0:GetValue("CR0_VLSALF"),;		
													oModelCR0:GetValue("CR0_VLSALM")} )
							EndIf
						Next
			
						For nCR1 := 1 To oModel:GetModel( 'MODEL_CR1' ):Length() 
							oModel:GetModel( 'MODEL_CR1' ):GoLine(nCR1) 
							
							If !oModel:GetModel( 'MODEL_CR1' ):IsDeleted()
								aAdd (aGravaCR1 ,{oModelCMZ:GetValue("CMZ_INSCES"),;
												  oModelCR1:GetValue("CR1_CNPJOP"),;
												  oModelCR1:GetValue("CR1_VLBCOP")} )
							EndIf
						Next
			
						For nCR2 := 1 To oModel:GetModel( 'MODEL_CR2' ):Length() 
							oModel:GetModel( 'MODEL_CR2' ):GoLine(nCR2) 
							
							If !oModel:GetModel( 'MODEL_CR2' ):IsDeleted()
								aAdd (aGravaCR2 ,{oModelCMZ:GetValue("CMZ_INSCES"),;
								                  oModelCR2:GetValue("CR2_FPAS"),;		
												  oModelCR2:GetValue("CR2_BCTERC")} )
							EndIf
						Next
			
						For nCR3 := 1 To oModel:GetModel( 'MODEL_CR3' ):Length() 
							oModel:GetModel( 'MODEL_CR3' ):GoLine(nCR3) 
							
							If !oModel:GetModel( 'MODEL_CR3' ):IsDeleted()
								aAdd (aGravaCR3 ,{oModelCMZ:GetValue("CMZ_INSCES"),;
								                  oModelCR3:GetValue("CR3_INDTP"),;		
												  oModelCR3:GetValue("CR3_VLCONT")} )
							EndIf
						Next
		
						For nCR4 := 1 To oModel:GetModel( 'MODEL_CR4' ):Length() 
							oModel:GetModel( 'MODEL_CR4' ):GoLine(nCR4)
							
							If !oModel:GetModel( 'MODEL_CR4' ):IsDeleted()
								aAdd (aGravaCR4 ,{oModelCMZ:GetValue("CMZ_INSCES"),;
												  oModelCR4:GetValue("CR4_FPAS"),;		
												  oModelCR4:GetValue("CR4_VLTOT")} )
			
								For nCR5 := 1 To oModel:GetModel( 'MODEL_CR5' ):Length() 
									oModel:GetModel( 'MODEL_CR5' ):GoLine(nCR5)
									
									If !oModel:GetModel( 'MODEL_CR5' ):IsDeleted()
										aAdd (aGravaCR5 ,{oModelCMZ:GetValue("CMZ_INSCES"),;
														  oModelCR4:GetValue("CR4_FPAS"),;
														  oModelCR5:GetValue("CR5_TERCEI"),;		
														  oModelCR5:GetValue("CR5_ALIQTE"),;
														  oModelCR5:GetValue("CR5_BASECP")} )
									EndIf
								Next // Fim - CR5
							EndIf
						Next // Fim - CR4
					EndIf
				Next // Fim - CMZ
	
				For nCR6 := 1 To oModel:GetModel( 'MODEL_CR6' ):Length() 
					oModel:GetModel( 'MODEL_CR6' ):GoLine(nCR6)
					
					If !oModel:GetModel( 'MODEL_CR6' ):IsDeleted()
						aAdd (aGravaCR6 ,{oModelCR6:GetValue("CR6_CNPJPR"),;		
											oModelCR6:GetValue("CR6_INDOBR"),;		
											oModelCR6:GetValue("CR6_NRCNO"),;		
											oModelCR6:GetValue("CR6_VLRETE"),;		
											oModelCR6:GetValue("CR6_VLADIC"),;		
											oModelCR6:GetValue("CR6_VLNRET"),;		
											oModelCR6:GetValue("CR6_TPINSC"),;		
											oModelCR6:GetValue("CR6_NRINSC")} )
					EndIf
				Next
	
				For nCR7 := 1 To oModel:GetModel( 'MODEL_CR7' ):Length() 
					oModel:GetModel( 'MODEL_CR7' ):GoLine(nCR7)
					
					If !oModel:GetModel( 'MODEL_CR7' ):IsDeleted()
						aAdd (aGravaCR7 ,{oModelCR7:GetValue("CR7_TPINOB"),;		
											oModelCR7:GetValue("CR7_INSCCO"),;		
											oModelCR7:GetValue("CR7_INDOBR"),;		
											oModelCR7:GetValue("CR7_NRCNO"),;		
											oModelCR7:GetValue("CR7_VLRETE"),;		
											oModelCR7:GetValue("CR7_VLADIC"),;		
											oModelCR7:GetValue("CR7_VLNRET"),;		
											oModelCR7:GetValue("CR7_TPINSC"),;		
											oModelCR7:GetValue("CR7_NRINSC")} )
					EndIf
				Next
	
				For nCR8 := 1 To oModel:GetModel( 'MODEL_CR8' ):Length() 
					oModel:GetModel( 'MODEL_CR8' ):GoLine(nCR8)
					
					If !oModel:GetModel( 'MODEL_CR8' ):IsDeleted()
						aAdd (aGravaCR8 ,{oModelCR8:GetValue("CR8_TPINSC"),;		
											oModelCR8:GetValue("CR8_INSCCO"),;		
											oModelCR8:GetValue("CR8_NRCNO"),;		
											oModelCR8:GetValue("CR8_CODCAT"),;		
											oModelCR8:GetValue("CR8_BCCP"),;		
											oModelCR8:GetValue("CR8_TPINSP"),;		
											oModelCR8:GetValue("CR8_NRINSC")} )
					EndIf
				Next
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'CMX', '2' )   
				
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
				For nlI := 1 To Len( aGravaCMX )	
					oModel:LoadValue( 'MODEL_CMX', aGravaCMX[ nlI, 1 ], aGravaCMX[ nlI, 2 ] )
				Next        
				
				For nCMZ := 1 To Len( aGravaCMZ )
					oModel:GetModel( 'MODEL_CMZ' ):LVALID	:= .T.
	
					If nCMZ > 1
						oModel:GetModel( 'MODEL_CMZ' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CMZ", "CMZ_TPINSC", aGravaCMZ[nCMZ][1] )
					oModel:LoadValue( "MODEL_CMZ", "CMZ_INSCES", aGravaCMZ[nCMZ][2] )
	
					nCR0Add := 1
					For nCR0 := 1 To Len( aGravaCR0 )
						
						// Grava apenas o CR0 pertencente ao CMZ
						If aGravaCR0[nCR0][1] == aGravaCMZ[nCMZ][2]
							oModel:GetModel( 'MODEL_CR0' ):LVALID	:= .T.
	
							If nCR0Add > 1
								oModel:GetModel( 'MODEL_CR0' ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_CR0", "CR0_INDINC", aGravaCR0[nCR0][2] )
							oModel:LoadValue( "MODEL_CR0", "CR0_CODCAT", aGravaCR0[nCR0][3] )
							oModel:LoadValue( "MODEL_CR0", "CR0_BASECP", aGravaCR0[nCR0][4] )
							oModel:LoadValue( "MODEL_CR0", "CR0_VLBC15", aGravaCR0[nCR0][5] )
							oModel:LoadValue( "MODEL_CR0", "CR0_VLBC20", aGravaCR0[nCR0][6] )
							oModel:LoadValue( "MODEL_CR0", "CR0_VLBC25", aGravaCR0[nCR0][7] )
							oModel:LoadValue( "MODEL_CR0", "CR0_VLDESC", aGravaCR0[nCR0][8] )
							oModel:LoadValue( "MODEL_CR0", "CR0_VLSALF", aGravaCR0[nCR0][9] )
							oModel:LoadValue( "MODEL_CR0", "CR0_VLSALM", aGravaCR0[nCR0][10] )
	
							nCR0Add++
						EndIf
		            Next		
					     
					nCR1Add := 1
					For nCR1 := 1 To Len( aGravaCR1 )
						// Grava apenas o CR1 pertencente ao CMZ
						If aGravaCR1[nCR1][1] == aGravaCMZ[nCMZ][2]
							oModel:GetModel( 'MODEL_CR1' ):LVALID	:= .T.
	
							If nCR1Add > 1
								oModel:GetModel( 'MODEL_CR1' ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_CR1", "CR1_CNPJOP", aGravaCR1[nCR1][2] )
							oModel:LoadValue( "MODEL_CR1", "CR1_VLBCOP", aGravaCR1[nCR1][3] )
	
							nCR1Add++
						EndIf
		            Next		
					     
					nCR2Add := 1
					For nCR2 := 1 To Len( aGravaCR2 )
						// Grava apenas o CR2 pertencente ao CMZ
						If aGravaCR2[nCR2][1] == aGravaCMZ[nCMZ][2]
							oModel:GetModel( 'MODEL_CR2' ):LVALID	:= .T.
	
							If nCR2Add > 1
								oModel:GetModel( 'MODEL_CR2' ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_CR2", "CR2_FPAS", aGravaCR2[nCR2][2] )
							oModel:LoadValue( "MODEL_CR2", "CR2_BCTERC", aGravaCR2[nCR2][3] )
	
							nCR2Add++
						EndIf
		            Next
					     
					nCR3Add := 1
					For nCR3 := 1 To Len( aGravaCR3 )
						// Grava apenas o CR3 pertencente ao CMZ
						If aGravaCR3[nCR3][1] == aGravaCMZ[nCMZ][2]
							oModel:GetModel( 'MODEL_CR3' ):LVALID	:= .T.
	
							If nCR3Add > 1
								oModel:GetModel( 'MODEL_CR3' ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_CR3", "CR3_INDTP", aGravaCR3[nCR3][2] )
							oModel:LoadValue( "MODEL_CR3", "CR3_VLCONT", aGravaCR3[nCR3][3] )
	
							nCR3Add++
						EndIf
		            Next
	
					nCR4Add := 1
					For nCR4 := 1 To Len( aGravaCR4 )
						// Grava apenas o CR4 pertencente ao CMZ
						If aGravaCR4[nCR4][1] == aGravaCMZ[nCMZ][2]
							oModel:GetModel( 'MODEL_CR4' ):LVALID	:= .T.
	
							If nCR4Add > 1
								oModel:GetModel( 'MODEL_CR4' ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_CR4", "CR4_FPAS", aGravaCR4[nCR4][2] )
							oModel:LoadValue( "MODEL_CR4", "CR4_VLTOT", aGravaCR4[nCR4][3] )
	
							nCR5Add := 1
							For nCR5 := 1 To Len( aGravaCR5 )
								// Grava apenas o CR5 pertencente ao CMZ
								If aGravaCR5[nCR5][1] == aGravaCMZ[nCMZ][2] .And. aGravaCR5[nCR5][2] == aGravaCR4[nCR4][2]
									oModel:GetModel( 'MODEL_CR5' ):LVALID	:= .T.
			
									If nCR5Add > 1
										oModel:GetModel( 'MODEL_CR5' ):AddLine()
									EndIf
										oModel:LoadValue( "MODEL_CR5", "CR5_TERCEI", aGravaCR5[nCR5][3] )
										oModel:LoadValue( "MODEL_CR5", "CR5_ALIQTE", aGravaCR5[nCR5][4] )
										oModel:LoadValue( "MODEL_CR5", "CR5_BASECP", aGravaCR5[nCR5][5] )
			
									nCR5Add++
								EndIf
				            Next // Fim - CR5
	
							nCR4Add++
						EndIf
		            Next // Fim - CR4
					
				Next // Fim - CMZ
				     
				For nCR6 := 1 To Len( aGravaCR6 )
					oModel:GetModel( 'MODEL_CR6' ):LVALID	:= .T.
	
					If nCR6 > 1
						oModel:GetModel( 'MODEL_CR6' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CR6", "CR6_CNPJPR", aGravaCR6[nCR6][1] )
					oModel:LoadValue( "MODEL_CR6", "CR6_INDOBR", aGravaCR6[nCR6][2] )
					oModel:LoadValue( "MODEL_CR6", "CR6_NRCNO", aGravaCR6[nCR6][3] )
					oModel:LoadValue( "MODEL_CR6", "CR6_VLRETE", aGravaCR6[nCR6][4] )
					oModel:LoadValue( "MODEL_CR6", "CR6_VLADIC", aGravaCR6[nCR6][5] )
					oModel:LoadValue( "MODEL_CR6", "CR6_VLNRET", aGravaCR6[nCR6][6] )
					oModel:LoadValue( "MODEL_CR6", "CR6_TPINSC", aGravaCR6[nCR6][7] )
					oModel:LoadValue( "MODEL_CR6", "CR6_NRINSC", aGravaCR6[nCR6][8] )
	            Next		
				     
				For nCR7 := 1 To Len( aGravaCR7 )
					oModel:GetModel( 'MODEL_CR7' ):LVALID	:= .T.
	
					If nCR7 > 1
						oModel:GetModel( 'MODEL_CR7' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CR7", "CR7_TPINOB", aGravaCR7[nCR7][1] )
					oModel:LoadValue( "MODEL_CR7", "CR7_INSCCO", aGravaCR7[nCR7][2] )
					oModel:LoadValue( "MODEL_CR7", "CR7_INDOBR", aGravaCR7[nCR7][3] )
					oModel:LoadValue( "MODEL_CR7", "CR7_NRCNO", aGravaCR7[nCR7][4] )
					oModel:LoadValue( "MODEL_CR7", "CR7_VLRETE", aGravaCR7[nCR7][5] )
					oModel:LoadValue( "MODEL_CR7", "CR7_VLADIC", aGravaCR7[nCR7][6] )
					oModel:LoadValue( "MODEL_CR7", "CR7_VLNRET", aGravaCR7[nCR7][7] )
					oModel:LoadValue( "MODEL_CR7", "CR7_TPINSC", aGravaCR7[nCR7][8] )
					oModel:LoadValue( "MODEL_CR7", "CR7_NRINSC", aGravaCR7[nCR7][9] )
	            Next		
				     
				For nCR8 := 1 To Len( aGravaCR8 )
					oModel:GetModel( 'MODEL_CR8' ):LVALID	:= .T.
	
					If nCR8 > 1
						oModel:GetModel( 'MODEL_CR8' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CR8", "CR8_TPINSC", aGravaCR8[nCR8][1] )
					oModel:LoadValue( "MODEL_CR8", "CR8_INSCCO", aGravaCR8[nCR8][2] )
					oModel:LoadValue( "MODEL_CR8", "CR8_NRCNO", aGravaCR8[nCR8][3] )
					oModel:LoadValue( "MODEL_CR8", "CR8_CODCAT", aGravaCR8[nCR8][4] )
					oModel:LoadValue( "MODEL_CR8", "CR8_BCCP", aGravaCR8[nCR8][5] )
					oModel:LoadValue( "MODEL_CR8", "CR8_TPINSP", aGravaCR8[nCR8][6] )
					oModel:LoadValue( "MODEL_CR8", "CR8_NRINSC", aGravaCR8[nCR8][7] )
	            Next
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()		 
				                                   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
				oModel:LoadValue( 'MODEL_CMX', 'CMX_VERSAO', cVersao )  
				oModel:LoadValue( 'MODEL_CMX', 'CMX_VERANT', cVerAnt )									          				    
				oModel:LoadValue( 'MODEL_CMX', 'CMX_PROTPN', cProtocolo )									          						
				oModel:LoadValue( 'MODEL_CMX', 'CMX_PROTUL', "" )									          				
				
				If nOperation == MODEL_OPERATION_DELETE 		
					oModel:LoadValue( 'MODEL_CMX', 'CMX_EVENTO', "E" )                                               		                    		
				Else
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_CMX', 'CMX_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_CMX', 'CMX_EVENTO', "A" )
					EndIf                                               		                    
				EndIf    
				FwFormCommit( oModel )	
			Else 
						        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda eu gravo sua³
				//³chave                                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := CMX->( CMX_ID + CMX_VERANT )            
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status     ³
				//³'Excluido' deve-se perguntar ao usuario se ele realmente deseja³
				//³realizar a inclusao.                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CMX->CMX_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0013, STR0014, { STR0015, STR0016 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
		                	cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_CMX", "CMX_EVENTO", "A" )
					EndIf
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )                  
													
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsave por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( 'CMX', " " )											
					FwFormCommit( oModel )				    
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
										
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³...de um registro com status de alterado/excluido³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If CMX->CMX_EVENTO == "A" .Or. CMX->CMX_EVENTO == "E"
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Funcao para setar o registro anterior como Ativo³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							TAFRastro( 'CMX', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf  
		EndIf				
	EndIf      
			
End Transaction 

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF274Xml
Funcao de geracao do XML para atender o registro S-1000
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias corrente (Parametro padrao MVC)
nRecno - Recno corrente (Parametro padrao MVC)
nOpc   - Opcao selecionada (Parametro padrao MVC)
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1000

@author Anderson Costa
@since 27/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF274Xml(cAlias,nRecno,nOpc,lJob)

Local cXml     := ""
Local cLayout  := "1400"
Local cReg     := "FpBasesContrib"
Local cInfEvt  := ""
Local cIndRet  := ""
Local cNrRec  := ""
Local cIndApu  := ""
Local cPerApu  := "" 
Local cCMZChvWhile := ""
Local cCR0ChvWhile := ""
Local cCR1ChvWhile := ""
Local cCR2ChvWhile := ""
Local cCR3ChvWhile := ""
Local cCR4ChvWhile := ""
Local cCR5ChvWhile := ""
Local cCR6ChvWhile := ""
Local cCR7ChvWhile := ""
Local cCR8ChvWhile := ""

Default lJob   := .F.

// FPAS/Terceiros
DBSelectArea("C8A")
C8A->(DBSetOrder(1))

cInfEvt := CMX->CMX_VERSAO

If CMX->CMX_EVENTO == "A"
	cIndRet := "2"
	cNrRec := CMX->CMX_PROTPN
Else
	cIndRet := "1"
EndIf

cIndApu := CMX->CMX_INDAPU
cPerApu := CMX->CMX_PERAPU

cXml +=			"<ideConteudo>"
cXml +=				xTafTag("indConteudo",CMX->CMX_INDCON)
cXml +=			"</ideConteudo>"
cXml +=			"<infoBasesContrib>"

/*** Inicio CMZ - <ideEstabelecimento> ***/
CMZ->(DBSetOrder(1))
If CMZ->(msSeek(xFilial("CMZ")+CMX->CMX_ID+CMX->CMX_VERSAO))

cCMZChvWhile := CMX->CMX_ID+CMX->CMX_VERSAO

Do While !("CMZ")->(Eof ()) .And. cCMZChvWhile == CMZ->CMZ_ID+CMZ->CMZ_VERSAO

cXml +=				"<ideEstabelecimento>"
cXml +=					xTafTag("tpInscricao",CMZ->CMZ_TPINSC)
cXml +=					xTafTag("nrInscricao",CMZ->CMZ_INSCES)

/*** Inicio CR0 - <basesPorCategoria> ***/
CR0->(DBSetOrder(1))
If CR0->(msSeek(xFilial("CR0")+CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES))

cCR0ChvWhile := CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES

Do While !("CR0")->(Eof ()) .And. cCR0ChvWhile == CR0->CR0_ID+CR0->CR0_VERSAO+CR0->CR0_INSCES

cXml +=					"<basesPorCategoria>"
cXml +=						xTafTag("indIncidencia",CR0->CR0_INDINC)
cXml +=						xTafTag("codCateg",Posicione("C87",1,xFilial("C87") + CR0->CR0_CODCAT,"C87_CODIGO"))
cXml +=						xTafTag("vlrBcCP",CR0->CR0_BASECP,'@E 9,999,999,999,999.99')
cXml +=						xTafTag("vlrBcCP15",CR0->CR0_VLBC15,'@E 9,999,999,999,999.99')
cXml +=						xTafTag("vlrBcCP20",CR0->CR0_VLBC20,'@E 9,999,999,999,999.99')
cXml +=						xTafTag("vlrBcCP25",CR0->CR0_VLBC25,'@E 9,999,999,999,999.99')
cXml +=						xTafTag("vlrDescCP",CR0->CR0_VLDESC,'@E 9,999,999,999,999.99')
cXml +=						xTafTag("vlrSalFam",CR0->CR0_VLSALF,'@E 9,999,999,999,999.99')
cXml +=						xTafTag("vlrSalMat",CR0->CR0_VLSALM,'@E 9,999,999,999,999.99')
cXml +=					"</basesPorCategoria>"

CR0->(dbSkip())
EndDo

EndIf
/*** Final CR0 - </basesPorCategoria> ***/

/*** Inicio CR1 - <basesPorOperPortuario> ***/
CR1->(DBSetOrder(1))
If CR1->(msSeek(xFilial("CR1")+CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES))

cCR1ChvWhile := CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES

Do While !("CR1")->(Eof ()) .And. cCR1ChvWhile == CR1->CR1_ID+CR1->CR1_VERSAO+CR1->CR1_INSCES

cXml +=					"<basesPorOperPortuario>"
cXml +=						xTafTag("cnpjOpPortuario",CR1->CR1_CNPJOP,'@R 99.999.999/9999-99')
cXml +=						xTafTag("vlrBcOpPortuario",CR1->CR1_VLBCOP,'@E 9,999,999,999,999.99')
cXml +=					"</basesPorOperPortuario>"

CR1->(dbSkip())
EndDo

EndIf
/*** Final CR1 - </basesPorOperPortuario> ***/

/*** Inicio CR2 - <basesPorFpas> ***/
CR2->(DBSetOrder(1))
If CR2->(msSeek(xFilial("CR2")+CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES))

cCR2ChvWhile := CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES

Do While !("CR2")->(Eof ()) .And. cCR2ChvWhile == CR2->CR2_ID+CR2->CR2_VERSAO+CR2->CR2_INSCES

cXml +=					"<basesPorFpas>"
If C8A->(MsSeek(xFilial("C8A") + CR2->CR2_FPAS))
	cXml +=					xTafTag("fpas",C8A->C8A_CDFPAS)
	cXml +=					xTafTag("codTerceiros",C8A->C8A_CODTER)
EndIf
cXml +=						xTafTag("bcTerceiros",CR2->CR2_BCTERC,'@E 9,999,999,999,999.99')
cXml +=					"</basesPorFpas>"

CR2->(dbSkip())
EndDo

EndIf
/*** Final CR2 - </basesPorFpas> ***/

/*** Inicio CR3 - <contribPrevSocial> ***/
CR3->(DBSetOrder(1))
If CR3->(msSeek(xFilial("CR3")+CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES))

cCR3ChvWhile := CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES

Do While !("CR3")->(Eof ()) .And. cCR3ChvWhile == CR3->CR3_ID+CR3->CR3_VERSAO+CR3->CR3_INSCES

cXml +=					"<contribPrevSocial>"
cXml +=						xTafTag("indTpContrib",Posicione("C8H",1,xFilial("C8H") + CR3->CR3_INDTP,"C8H_CODIGO"))
cXml +=						xTafTag("vlrContribuicao",CR3->CR3_VLCONT,'@E 9,999,999,999,999.99')
cXml +=					"</contribPrevSocial>"

CR3->(dbSkip())
EndDo

EndIf
/*** Final CR3 - </contribPrevSocial> ***/

/*** Inicio CR4 - <contribOutrasEntidades> ***/
CR4->(DBSetOrder(1))
If CR4->(msSeek(xFilial("CR4")+CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES))

cCR4ChvWhile := CMZ->CMZ_ID+CMZ->CMZ_VERSAO+CMZ->CMZ_INSCES

Do While !("CR4")->(Eof ()) .And. cCR4ChvWhile == CR4->CR4_ID+CR4->CR4_VERSAO+CR4->CR4_INSCES

cXml +=					"<contribOutrasEntidades>"
If C8A->(MsSeek(xFilial("C8A") + CR4->CR4_FPAS))
	cXml +=					xTafTag("fpas",C8A->C8A_CDFPAS)
	cXml +=					xTafTag("codTerceiros",C8A->C8A_CODTER)
EndIf
cXml +=						xTafTag("vlrTotTerceiros",CR4->CR4_VLTOT,'@E 9,999,999,999,999.99')

/*** Inicio CR5 - <contribTerceiro> ***/
CR5->(DBSetOrder(1))
If CR5->(msSeek(xFilial("CR5")+CR4->CR4_ID+CR4->CR4_VERSAO+CR4->CR4_INSCES+CR4->CR4_FPAS))

cCR5ChvWhile := CR4->CR4_ID+CR4->CR4_VERSAO+CR4->CR4_INSCES+CR4->CR4_FPAS

Do While !("CR5")->(Eof ()) .And. cCR5ChvWhile == CR5->CR5_ID+CR5->CR5_VERSAO+CR5->CR5_INSCES+CR5->CR5_FPAS

cXml +=						"<contribTerceiro>"
cXml +=							xTafTag("codTerceiro",CR5->CR5_TERCEI)
cXml +=							xTafTag("aliqTerceiro",CR5->CR5_ALIQTE,'@E 99.99')
cXml +=							xTafTag("vlrTerceiro",CR5->CR5_BASECP,'@E 9,999,999,999,999.99')
cXml +=						"</contribTerceiro>"

CR5->(dbSkip())
EndDo

EndIf
/*** Final CR5 - </contribTerceiro> ***/

cXml +=					"</contribOutrasEntidades>"

CR4->(dbSkip())
EndDo

EndIf
/*** Final CR4 - </contribOutrasEntidades> ***/

cXml +=				"</ideEstabelecimento>"

CMZ->(dbSkip())
EndDo

EndIf

/*** Final CMZ - </ideEstabelecimento> ***/

cXml +=				"<infoCessaoMaoObra>"
cXml +=					"<retencaoEfetuada>"

/*** Inicio CR6 - <idePrestadorObra> ***/
CR6->(DBSetOrder(1))
If CR6->(msSeek(xFilial("CR6")+CMX->CMX_ID+CMX->CMX_VERSAO))

cCR6ChvWhile := CMX->CMX_ID+CMX->CMX_VERSAO

Do While !("CR6")->(Eof ()) .And. cCR6ChvWhile == CR6->CR6_ID+CR6->CR6_VERSAO

cXml +=						"<idePrestadorObra>"
cXml +=							xTafTag("cnpjPrestador",CR6->CR6_CNPJPR,'@R 99.999.999/9999-99')
cXml +=							xTafTag("indObra",CR6->CR6_INDOBR)
cXml +=							xTafTag("nrCno",CR6->CR6_NRCNO)
cXml +=							xTafTag("vlrRetencao",CR6->CR6_VLRETE,'@E 9,999,999,999,999.99')
cXml +=							xTafTag("vlrAdicional",CR6->CR6_VLADIC,'@E 9,999,999,999,999.99')
cXml +=							xTafTag("vlrNaoRetido",CR6->CR6_VLNRET,'@E 9,999,999,999,999.99')
cXml +=							"<proprietarioCNO>"
cXml +=								xTafTag("tpInscProprietario",CR6->CR6_TPINSC)
cXml +=								xTafTag("nrInscProprietario",CR6->CR6_NRINSC)
cXml +=							"</proprietarioCNO>"
cXml +=						"</idePrestadorObra>"

CR6->(dbSkip())
EndDo

EndIf

/*** Final CR6 - </idePrestadorObra> ***/

cXml +=					"</retencaoEfetuada>"
cXml +=					"<retencaoSofrida>"

/*** Inicio CR7 - <ideContratanteObra> ***/
CR7->(DBSetOrder(1))
If CR7->(msSeek(xFilial("CR7")+CMX->CMX_ID+CMX->CMX_VERSAO))

cCR7ChvWhile := CMX->CMX_ID+CMX->CMX_VERSAO

Do While !("CR7")->(Eof ()) .And. cCR7ChvWhile == CR7->CR7_ID+CR7->CR7_VERSAO

cXml +=						"<ideContratanteObra>"
cXml +=							xTafTag("tpInscContratante",CR7->CR7_TPINOB)
cXml +=							xTafTag("nrInscContratante",CR7->CR7_INSCCO)
cXml +=							xTafTag("indObra",CR7->CR7_INDOBR)
cXml +=							xTafTag("nrCno",CR7->CR7_NRCNO)
cXml +=							xTafTag("vlrRetencao",CR7->CR7_VLRETE,'@E 9,999,999,999,999.99')
cXml +=							xTafTag("vlrAdicional",CR7->CR7_VLADIC,'@E 9,999,999,999,999.99')
cXml +=							xTafTag("vlrNaoRetido",CR7->CR7_VLNRET,'@E 9,999,999,999,999.99')
cXml +=							"<proprietarioCNO>"
cXml +=								xTafTag("tpInscProprietario",CR7->CR7_TPINSC)
cXml +=								xTafTag("nrInscProprietario",CR7->CR7_NRINSC)
cXml +=							"</proprietarioCNO>"
cXml +=						"</ideContratanteObra>"

CR7->(dbSkip())
EndDo

EndIf

/*** Final CR7 - </ideContratanteObra> ***/

cXml +=					"</retencaoSofrida>"

/*** Inicio CR8 - <remunPorContratante> ***/
CR8->(DBSetOrder(1))
If CR8->(msSeek(xFilial("CR8")+CMX->CMX_ID+CMX->CMX_VERSAO))

cCR8ChvWhile := CMX->CMX_ID+CMX->CMX_VERSAO

Do While !("CR8")->(Eof ()) .And. cCR8ChvWhile == CR8->CR8_ID+CR8->CR8_VERSAO

cXml +=					"<remunPorContratante>"
cXml +=						xTafTag("tpInscContratante",CR8->CR8_TPINSC)
cXml +=						xTafTag("nrInscContratante",CR8->CR8_INSCCO)
cXml +=						xTafTag("nrCno",CR8->CR8_NRCNO)
cXml +=						xTafTag("codCateg",Posicione("C87",1,xFilial("C87") + CR8->CR8_CODCAT,"C87_CODIGO"))
cXml +=						xTafTag("bcCP",CR8->CR8_BCCP,'@E 9,999,999,999,999.99')
cXml +=						"<proprietarioCNO>"
cXml +=							xTafTag("tpInscProprietario",CR8->CR8_TPINSP)
cXml +=							xTafTag("nrInscProprietario",CR8->CR8_NRINSC)
cXml +=						"</proprietarioCNO>"
cXml +=					"</remunPorContratante>"

CR8->(dbSkip())
EndDo

EndIf

/*** Final CR8 - </remunPorContratante> ***/

cXml +=				"</infoCessaoMaoObra>"
cXml +=			"</infoBasesContrib>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CMX",cLayout,cReg,{cIndApu,cPerApu})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf274Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 07/10/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf274Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos  := {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro := {}
Local cStatus  := ""

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMX->( Recno() )

If CMX->CMX_STATUS $ ( " |1" )
	/*
	REGRA_EXISTE_INFO_EMPREGADOR
	REGRA_EVE_FOPAG_EXIGE_ABERTURA
	REGRA_EVE_FOPAG_IND_RETIFICACAO
	REGRA_EVE_FOPAG_CONTROLE_DUPLICIDADE
	REGRA_BASES_CONFERE_TOTAIS_POR_CATEG
	REGRA_BASES_CONFERE_TOTAIS_POR_FPAS
	REGRA_BASES_CONFERE_CONTRIBUICOES
	REGRA_BASES_CONFERE_REG_TERCEIROS
	REGRA_BASES_CONFERE_COD_TERCEIROS
	REGRA_BASES_VALIDA_CODTERCEIRO
	REGRA_BASES_VALIDA_ALIQUOTA_TERCEIRO
	REGRA_BASES_VERIFICA_DUPLIC_TERCEIRO
	REGRA_BASES_VALIDA_TOTAIS_RET_EFETUADA
	REGRA_BASES_VALIDA_TOTAIS_RET_SOFRIDA
	REGRA_BASES_VALIDA_TOTAIS_CONTRATANTE
	*/

	AADD(aCampos,{"CMX_INDAPU","CMX_PERAPU"}) 
	xVldRegra("CMX","REGRA_EVE_FOPAG_EXIGE_ABERTURA",@aLogErro,aCampos,"CMX") 

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("CMX",.F.)
		CMX->CMX_STATUS := cStatus
		CMX->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"CMX","000305","CMX",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)