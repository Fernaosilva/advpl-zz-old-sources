#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA288.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA288
Cadastro de Outras Informações - Serv. Prestados (Cessão de Mão de Obra) - S-1320

@author Anderson Costa
@since 30/10/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA288()

Local cTitulo, cMensagem	:= ""
Local oBrw	:=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0019 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0020 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription(STR0001)    //"Outras Informações - Serv. Prestados (Cessão de Mão de Obra)"
	oBrw:SetAlias('CMN')
	oBrw:SetCacheView(.F.) // Faz com que sempre passe pelo viewdef;
	oBrw:SetMenuDef( 'TAFA288' )
	oBrw:SetFilterDefault( "CMN_ATIVO == '1' .And. CMN_NOMEVE == 'S1320'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	oBrw:AddLegend( "CMN_EVENTO == 'I' ", "GREEN", STR0011 ) //"Registro Incluído"
	oBrw:AddLegend( "CMN_EVENTO == 'A' ", "YELLOW", STR0012 ) //"Registro Alterado"
	oBrw:AddLegend( "CMN_EVENTO == 'E' ", "RED", STR0006 ) //"Registro Excluído"
	
	oBrw:Activate()

EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 30/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF288Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf288Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CMN', 'TAFA288' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0013 Action 'VIEWDEF.TAFA288' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA288" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 30/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCMN  :=  FWFormStruct( 1, 'CMN' )
Local oStruCMO  :=  FWFormStruct( 1, 'CMO' )
Local oStruCMP  :=  FWFormStruct( 1, 'CMP' )
Local oStruCMQ  :=  FWFormStruct( 1, 'CMQ' )
Local oStruCRO  :=  FWFormStruct( 1, 'CRO' )

Local oModel    :=  MPFormModel():New( 'TAFA288' ,,,{|oModel| SaveModel(oModel)})

oStruCMN:SetProperty( 'CMN_NOMEVE' , MODEL_FIELD_WHEN , {|| .F. } )
oStruCMN:SetProperty( 'CMN_NOMEVE' , MODEL_FIELD_INIT , {| oModel | "S1320" } )

oModel:AddFields('MODEL_CMN', /*cOwner*/, oStruCMN)
oModel:GetModel('MODEL_CMN'):SetPrimaryKey({'CMN_FILIAL', 'CMN_ID', 'CMN_VERSAO'})

// INFORMAÇÕES DO ESTABELECIMENTO/LOTAÇÃO
oModel:AddGrid('MODEL_CMO', 'MODEL_CMN', oStruCMO)
oModel:GetModel('MODEL_CMO'):SetOptional(.T.)
oModel:GetModel('MODEL_CMO'):SetUniqueLine({'CMO_FILIAL', 'CMO_INSCES'})

oModel:AddGrid('MODEL_CMP', 'MODEL_CMO', oStruCMP)
oModel:GetModel('MODEL_CMP'):SetOptional(.T.)
oModel:GetModel('MODEL_CMP'):SetUniqueLine({'CMP_FILIAL', 'CMP_INSCCO'})    

oModel:AddGrid('MODEL_CMQ', 'MODEL_CMP', oStruCMQ)
oModel:GetModel('MODEL_CMQ'):SetOptional(.T.)
oModel:GetModel('MODEL_CMQ'):SetUniqueLine({'CMQ_FILIAL', 'CMQ_SERIE', 'CMQ_NUMDOC', 'CMQ_DTEMIS'})

oModel:AddGrid('MODEL_CRO', 'MODEL_CMQ', oStruCRO)
oModel:GetModel('MODEL_CRO'):SetOptional(.T.)
oModel:GetModel('MODEL_CRO'):SetUniqueLine({'CRO_FILIAL', 'CRO_NRITEM'})

oModel:SetRelation('MODEL_CMO', {{'CMO_FILIAL' , 'xFilial( "CMO" )'}, {'CMO_ID' , 'CMN_ID'}, {'CMO_VERSAO' , 'CMN_VERSAO'}}, CMO->(IndexKey(1)))
oModel:SetRelation('MODEL_CMP', {{'CMP_FILIAL' , 'xFilial( "CMP" )'}, {'CMP_ID' , 'CMN_ID'}, {'CMP_VERSAO' , 'CMN_VERSAO'}, {'CMP_INSCES' , 'CMO_INSCES'}}, CMP->(IndexKey(1)))
oModel:SetRelation('MODEL_CMQ', {{'CMQ_FILIAL' , 'xFilial( "CMQ" )'}, {'CMQ_ID' , 'CMN_ID'}, {'CMQ_VERSAO' , 'CMN_VERSAO'}, {'CMQ_INSCES' , 'CMO_INSCES'}, {'CMQ_INSCCO' , 'CMP_INSCCO'}}, CMQ->(IndexKey(1)))
oModel:SetRelation('MODEL_CRO', {{'CRO_FILIAL' , 'xFilial( "CRO" )'}, {'CRO_ID' , 'CMN_ID'}, {'CRO_VERSAO' , 'CMN_VERSAO'}, {'CRO_INSCES' , 'CMO_INSCES'}, {'CRO_INSCCO' , 'CMP_INSCCO'}, {'CRO_SERIE' , 'CMQ_SERIE'}, {'CRO_NUMDOC' , 'CMQ_NUMDOC'}, {'CRO_DTEMIS' , 'CMQ_DTEMIS'}}, CRO->(IndexKey(1)))

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 30/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'TAFA288' )

Local oStruCMN := Nil
Local oStruCMO := Nil
Local oStruCMP := Nil
Local oStruCMQ := Nil
Local oStruCRO := Nil
Local oView    := FWFormView():New()
Local cCmpFil  := ''

oView:SetModel( oModel )

cCmpFil := 'CMN_ID|CMN_INDAPU|CMN_PERAPU|CMN_PROTUL|'
oStruCMN := FwFormStruct( 2, 'CMN', {|x| AllTrim( x ) + "|" $ cCmpFil } )

cCmpFil := 'CMO_TPINSC|CMO_INSCES|'
oStruCMO := FwFormStruct( 2, 'CMO', {|x| AllTrim( x ) + "|" $ cCmpFil } )

cCmpFil := 'CMP_TPINSC|CMP_INSCCO|CMP_VLBRUT|CMP_VLSERV|CMP_BCRETE|CMP_VLRETE|CMP_VLADIC|CMP_VLNRET|'
oStruCMP := FwFormStruct( 2, 'CMP', {|x| AllTrim( x ) + "|" $ cCmpFil } )

cCmpFil := 'CMQ_SERIE|CMQ_NUMDOC|CMQ_DTEMIS|CMQ_INDOBR|'+;
            'CMQ_NRCNO|CMQ_VLBRUT|CMQ_VLSERV|CMQ_VLDEDU|CMQ_BCRETE|CMQ_VLAPUR|'+;
            'CMQ_VLSUBE|CMQ_VLRETE|CMQ_VLADIC|CMQ_VLSV15|CMQ_VLSV20|CMQ_VLSV25|'+;
            'CMQ_NRPROC|CMQ_DNRPRO|CMQ_VLNRET|CMQ_CNPJSU|CMQ_VLRSUB|CMQ_TPINSC|CMQ_INSCPR|'
oStruCMQ := FwFormStruct( 2, 'CMQ', {|x| AllTrim( x ) + "|" $ cCmpFil } )

cCmpFil := 'CRO_NRITEM|CRO_TPSERV|CRO_DTPSER|CRO_VLRBRU|CRO_VBSRET|'
oStruCRO := FwFormStruct( 2, 'CRO', {|x| AllTrim( x ) + "|" $ cCmpFil } )

oView:AddField( 'VIEW_CMN', oStruCMN, 'MODEL_CMN' )
oView:EnableTitleView( 'VIEW_CMN', STR0002 ) // "Indicador de Apuração"
oView:AddGrid( 'VIEW_CMO', oStruCMO, 'MODEL_CMO' )
oView:EnableTitleView( 'VIEW_CMO', STR0003 ) // "Estabelecimento"
oView:AddGrid( 'VIEW_CMP', oStruCMP, 'MODEL_CMP' )
oView:EnableTitleView( 'VIEW_CMP', STR0004 ) // "Contratante"
oView:AddGrid( 'VIEW_CMQ', oStruCMQ, 'MODEL_CMQ' )
oView:EnableTitleView( 'VIEW_CMQ', STR0005 ) // "Notas Fiscais"
oView:AddGrid( 'VIEW_CRO', oStruCRO, 'MODEL_CRO' )
oView:EnableTitleView( 'VIEW_CRO', STR0014 ) // "Itens Nota Fiscal"

oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 100 )

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0001) //"Outras Informações - Serv. Prestados (Cessão de Mão de Obra)"

oView:CreateHorizontalBox( 'CMN', 20,,, 'FOLDER_SUPERIOR', 'ABA01')
oView:CreateHorizontalBox( 'CMO', 20,,, 'FOLDER_SUPERIOR', 'ABA01')
oView:CreateHorizontalBox( 'CMP', 20,,, 'FOLDER_SUPERIOR', 'ABA01')
oView:CreateHorizontalBox( 'CMQ', 20,,, 'FOLDER_SUPERIOR', 'ABA01')
oView:CreateHorizontalBox( 'CRO', 20,,, 'FOLDER_SUPERIOR', 'ABA01')

oView:SetOwnerView( 'VIEW_CMN' , 'CMN')
oView:SetOwnerView( 'VIEW_CMO' , 'CMO')
oView:SetOwnerView( 'VIEW_CMP' , 'CMP')
oView:SetOwnerView( 'VIEW_CMQ' , 'CMQ')
oView:SetOwnerView( 'VIEW_CRO' , 'CRO')

xFunRmFStr(oStruCMN, 'CMN')

oView:cDescription := STR0001 //"Outras Informações - Serv. Prestados (Cessão de Mão de Obra)"

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF288Grv    
Funcao de gravacao para atender o registro S-1320 (Bases de Cálculo, Retenção, Deduções e Contribuições)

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
@since 30/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF288Grv( cLayout, nOpc, cFilEv, oXML )    

Local cInfEvento 	:= "/eSocial/evtFpServPrestados"
Local cCmpsNoUpd 	:= "|CMN_FILIAL|CMN_ID|CMN_VERSAO|CMN_VERANT|CMN_PROTUL|CMN_PROTPN|CMN_EVENTO|CMN_STATUS|CMN_ATIVO|"
Local cMensagem	:= ""
Local cInconMsg	:= ""
Local nlI        	:= 0  
Local lRet       	:= .F. 			
Local aIncons   	:= {} 			
Local aRules    	:= {} 
Local aChave    	:= {}  
Local oModel    	:= Nil

Local nCMO 		:= 0
Local nCMP 		:= 0
Local nCMQ 		:= 0
Local nCRO 		:= 0
  
Local cCMOPath 	:= ""
Local cCMPPath 	:= ""
Local cCMQPath 	:= ""
Local cCROPath 	:= ""

Local nGetId 		:= 0
Local nJ 			:= 0
  
Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout  	:= ""
Default nOpc     	:= 1 			
Default cFilEv   	:= ""			
Default oXML     	:= Nil

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0019 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	oDados := oXML
	
	Aadd( aChave, { "C", "CMN_NOMEVE", "S1320", .T. } )
	Aadd( aChave, { "C", "CMN_INDAPU", cInfEvento + "/ideEvento/indApuracao", .F. } )
	Aadd( aChave, { "C", "CMN_PERAPU", cInfEvento + "/ideEvento/perApuracao", .F. } )
	
	Begin Transaction											
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'CMN', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA288', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF288Rul()								                
	        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
			   	oModel:LoadValue( "MODEL_CMN", "CMN_FILIAL", CMN->CMN_FILIAL )
			   	oModel:LoadValue( 'MODEL_CMN', 'CMN_NOMEVE', "S1320" ) 
			   	
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CMN", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
				Next			        							
	
				// CMO
				nCMO := 1
				cCMOPath := cInfEvento + "/infoServPrestados/ideEstabPrestador[" + AllTrim(Str(nCMO)) + "]"
	
				If nOpc == 4 .And. oDados:XPathHasNode( cCMOPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_CMO' ):Length()
						oModel:GetModel( 'MODEL_CMO' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMO' ):DeleteLine()
					Next nJ
				EndIf 
	
				While oDados:XPathHasNode( cCMOPath )
					
					If nOpc == 4 .Or. nCMO > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CMO" ):LVALID := .T. 
	
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CMO" ):AddLine()
					EndIf
					
					// Grava dados no model
	            	oModel:LoadValue( "MODEL_CMO", "CMO_TPINSC", FTafGetVal( cCMOPath + "/tpInscricao", "C", .F., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_CMO", "CMO_INSCES", FTafGetVal( cCMOPath + "/nrInscricao", "C", .F., @aIncons, .T. ) )
	
					// CMP
					nCMP := 1
					cCMPPath := cCMOPath + "/ideContratante[" + AllTrim(Str(nCMP)) + "]"
	
					If nOpc == 4 .And. oDados:XPathHasNode( cCMPPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_CMP' ):Length()
							oModel:GetModel( 'MODEL_CMP' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CMP' ):DeleteLine()
						Next nJ
					EndIf 
	
					While oDados:XPathHasNode( cCMPPath  )
		
						If nOpc == 4 .Or. nCMP > 1
							// Informa que a linha está para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CMP" ):LVALID := .T.
	
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CMP" ):AddLine()
						EndIf
	
	            		oModel:LoadValue( "MODEL_CMP", "CMP_TPINSC", FTafGetVal( cCMPPath + "/tpInscContratante", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CMP", "CMP_INSCCO", FTafGetVal( cCMPPath + "/nrInscContratante", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CMP", "CMP_VLBRUT", FTafGetVal( cCMPPath + "/vlrBruto", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CMP", "CMP_VLSERV", FTafGetVal( cCMPPath + "/vlrServicos", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CMP", "CMP_BCRETE", FTafGetVal( cCMPPath + "/vlrBaseRetencao", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CMP", "CMP_VLRETE", FTafGetVal( cCMPPath + "/vlrRetencao", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CMP", "CMP_VLADIC", FTafGetVal( cCMPPath + "/vlrAdicional", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_CMP", "CMP_VLNRET", FTafGetVal( cCMPPath + "/vlrNaoRetido", "N", .F., @aIncons, .T. ) )
						
						// CMQ
						nCMQ := 1
						cCMQPath := cCMPPath + "/nfsEmitidas[" + AllTrim(Str(nCMQ)) + "]"
	
						If nOpc == 4 .And. oDados:XPathHasNode( cCMQPath )
							For nJ := 1 to oModel:GetModel( 'MODEL_CMQ' ):Length()
								oModel:GetModel( 'MODEL_CMQ' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CMQ' ):DeleteLine()
							Next nJ
						EndIf 
	
						While oDados:XPathHasNode( cCMQPath  )
	
							If nOpc == 4 .Or. nCMQ > 1
								// Informa que a linha está para que seja incluída uma nova linha
								oModel:GetModel( "MODEL_CMQ" ):LVALID := .T.
	
								// Inclui uma linha a cada volta do laço
								oModel:GetModel( "MODEL_CMQ" ):AddLine()
							EndIf
	
							oModel:LoadValue( "MODEL_CMQ", "CMQ_SERIE", FTafGetVal( cCMQPath + "/serie", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_NUMDOC", FTafGetVal( cCMQPath + "/numDocto", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_DTEMIS", FTafGetVal( cCMQPath + "/dtEmissaoNF", "D", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_INDOBR", FTafGetVal( cCMQPath + "/indObra", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_NRCNO", FTafGetVal( cCMQPath + "/nrCno", "C", .F., @aIncons, .F. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLBRUT", FTafGetVal( cCMQPath + "/vlrBruto", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSERV", FTafGetVal( cCMQPath + "/vlrServicos", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLDEDU", FTafGetVal( cCMQPath + "/vlrDeducoes", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_BCRETE", FTafGetVal( cCMQPath + "/vlrBaseRetencao", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLAPUR", FTafGetVal( cCMQPath + "/vlrRetencaoApurada", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSUBE", FTafGetVal( cCMQPath + "/vlrRetencaoSubEmpreitada", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLRETE", FTafGetVal( cCMQPath + "/vlrRetencao", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLADIC", FTafGetVal( cCMQPath + "/vlrAdicional", "N", .F., @aIncons, .T. ) )
							// CMRO - Itens da Nota
							nCRO := 1
							cCROPath := cCMQPath + "/itensNfs[" + AllTrim(Str(nCRO)) + "]"
		
							If nOpc == 4 .And. oDados:XPathHasNode( cCROPath )
								For nJ := 1 to oModel:GetModel( 'MODEL_CRO' ):Length()
									oModel:GetModel( 'MODEL_CRO' ):GoLine(nJ)
									oModel:GetModel( 'MODEL_CRO' ):DeleteLine()
								Next nJ
							EndIf 
		
							While oDados:XPathHasNode( cCROPath  )
		
								If nOpc == 4 .Or. nCRO > 1
									// Informa que a linha está para que seja incluída uma nova linha
									oModel:GetModel( "MODEL_CRO" ):LVALID := .T.	
									// Inclui uma linha a cada volta do laço
									oModel:GetModel( "MODEL_CRO" ):AddLine()
								EndIf
		
			            		oModel:LoadValue( "MODEL_CRO", "CRO_NRITEM", FTafGetVal( cCROPath + "/nrItem", "C", .F., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CRO", "CRO_TPSERV", FTafGetVal( FGetIdInt( "tpServico", , cCROPath + "/tpServico" ), "C", .T., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CRO", "CRO_VLRBRU", FTafGetVal( cCROPath + "/vlrBruto", "N", .F., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CRO", "CRO_VBSRET", FTafGetVal( cCROPath + "/vlrBaseRetencao", "N", .F., @aIncons, .T. ) )
								
								nCRO++
								cCROPath := cCMQPath + "/itensNfs[" + AllTrim(Str(nCRO)) + "]"
							EndDo // Fim - CRO	
							
							If oDados:XPathHasNode( cCMQPath + "/servPrestCondEspeciais" )
								oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV15", FTafGetVal( cCMQPath + "/servPrestCondEspeciais/vlrServicos15", "N", .F., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV20", FTafGetVal( cCMQPath + "/servPrestCondEspeciais/vlrServicos20", "N", .F., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV25", FTafGetVal( cCMQPath + "/servPrestCondEspeciais/vlrServicos25", "N", .F., @aIncons, .T. ) )
							EndIf 
	
							If oDados:XPathHasNode( cCMQPath + "/infoProcJudicial" )
			            		nGetId := FGetIdInt( "tpProcesso", "nrProcesso", "J", cCMQPath + "/infoProcJudicial/nrProcJud" )
	
								oModel:LoadValue( "MODEL_CMQ", "CMQ_NRPROC", FTafGetVal( nGetId, "C", .T., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CMQ", "CMQ_VLNRET", FTafGetVal( cCMQPath + "/infoProcJudicial/vlrNaoRetido", "N", .F., @aIncons, .T. ) )
							EndIf 
	
							If oDados:XPathHasNode( cCMQPath + "/servSubempreitados" )
								oModel:LoadValue( "MODEL_CMQ", "CMQ_CNPJSU", FTafGetVal( cCMQPath + "/servSubempreitados/cnpjSubempreiteiro", "C", .F., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CMQ", "CMQ_VLRSUB", FTafGetVal( cCMQPath + "/servSubempreitados/vlrRetidoSubempreitada", "N", .F., @aIncons, .T. ) )
							EndIf 
	
							If oDados:XPathHasNode( cCMQPath + "/proprietarioCNO" )
								oModel:LoadValue( "MODEL_CMQ", "CMQ_TPINSC", FTafGetVal( cCMQPath + "/proprietarioCNO/tpInscProprietario", "C", .F., @aIncons, .T. ) )
								oModel:LoadValue( "MODEL_CMQ", "CMQ_INSCPR", FTafGetVal( cCMQPath + "/proprietarioCNO/nrInscProprietario", "C", .F., @aIncons, .T. ) )
							EndIf 
	
							nCMQ++
							cCMQPath := cCMPPath + "/nfsEmitidas[" + AllTrim(Str(nCMQ)) + "]"
						EndDo // Fim - CMQ
	
						nCMP++
						cCMPPath := cCMOPath + "/ideContratante[" + AllTrim(Str(nCMP)) + "]"
					EndDo // Fim - CMP
					
					nCMO++
					cCMOPath := cInfEvento + "/infoServPrestados/ideEstabPrestador[" + AllTrim(Str(nCMO)) + "]"
				EndDo // Fim - CMO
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
	
EndIf				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil

oModel     := Nil
      
Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF288Rul           

Regras para gravacao das informacoes do registro S-1320 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes

@author Anderson Costa
@since 28/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF288Rul()
                                 
Local aRull := {}
Local cInfEvento := "/eSocial/evtFpServPrestados"

Aadd( aRull, { "CMN_INDAPU", cInfEvento + "/ideEvento/indApuracao", "C", .F. } ) //indApuracao
Aadd( aRull, { "CMN_PERAPU", cInfEvento + "/ideEvento/perApuracao", "C", .F. } ) //perApuracao
	                      
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Anderson Costa
@Since 28/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )
                          
Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento    := ""
Local cChvRegAnt := ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0

Local nCMO := 0
Local nCMP, nCMPAdd := 0
Local nCMQ, nCMQAdd := 0
Local nCRO, nCROAdd := 0
   
Local aGravaCMN := {}
Local aGravaCMO := {}
Local aGravaCMP := {}
Local aGravaCMQ := {}
Local aGravaCRO := {}

Local oModelCMN  := Nil
Local oModelCMO  := Nil
Local oModelCMP  := Nil
Local oModelCMQ  := Nil
Local oModelCRO  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CMN', 'CMN_VERSAO', xFunGetVer() )
		oModel:LoadValue( 'MODEL_CMN', 'CMN_NOMEVE', "S1320" ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMN->( DbSetOrder( 3 ) )
	    If CMN->( MsSeek( xFilial( 'CMN' ) + CMN_ID + '1' ) )
	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CMN->CMN_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					Aviso( STR0015, STR0016+CRLF+CRLF+STR0017, { STR0018 } )
				Else
		        
					oModelCMN := oModel:GetModel( 'MODEL_CMN' )     
					oModelCMO := oModel:GetModel( 'MODEL_CMO' )     
					oModelCMP := oModel:GetModel( 'MODEL_CMP' )     
					oModelCMQ := oModel:GetModel( 'MODEL_CMQ' )     
					oModelCRO := oModel:GetModel( 'MODEL_CRO' )     
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCMN:GetValue( "CMN_VERSAO" )				
					cProtocolo := oModelCMN:GetValue( "CMN_PROTUL" )
					cEvento    := oModelCMN:GetValue( "CMN_EVENTO" )				
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCMN:aDataModel[ nlI ] )			
							Aadd( aGravaCMN, { oModelCMN:aDataModel[ nlI, nlY, 1 ], oModelCMN:aDataModel[ nlI, nlY, 2 ] } )									
						Next
					Next	       						
					
					For nCMO := 1 To oModel:GetModel( 'MODEL_CMO' ):Length()
						oModel:GetModel( 'MODEL_CMO' ):Goline(nCMO) 
		
						If !oModel:GetModel( 'MODEL_CMO' ):IsDeleted()								
							aAdd (aGravaCMO ,{oModelCMO:GetValue("CMO_TPINSC"),;		
												oModelCMO:GetValue("CMO_INSCES")} )
			
							For nCMP := 1 To oModel:GetModel( 'MODEL_CMP' ):Length() 
								oModel:GetModel( 'MODEL_CMP' ):GoLine(nCMP)
								
								If !oModel:GetModel( 'MODEL_CMP' ):IsDeleted()
									aAdd (aGravaCMP ,{oModelCMO:GetValue("CMO_INSCES"),;
													  oModelCMO:GetValue("CMO_TPINSC"),;
													  oModelCMP:GetValue("CMP_INSCCO"),;		
													  oModelCMP:GetValue("CMP_VLBRUT"),;		
													  oModelCMP:GetValue("CMP_VLSERV"),;		
													  oModelCMP:GetValue("CMP_BCRETE"),;		
													  oModelCMP:GetValue("CMP_VLRETE"),;		
													  oModelCMP:GetValue("CMP_VLADIC"),;		
													  oModelCMP:GetValue("CMP_VLNRET")} )
				
									For nCMQ := 1 To oModel:GetModel( 'MODEL_CMQ' ):Length() 
										oModel:GetModel( 'MODEL_CMQ' ):GoLine(nCMQ)
										
										If !oModel:GetModel( 'MODEL_CMQ' ):IsDeleted()
											aAdd (aGravaCMQ ,{oModelCMO:GetValue("CMO_INSCES"),;
															  oModelCMP:GetValue("CMP_INSCCO"),;
															  oModelCMQ:GetValue("CMQ_SERIE"),;		
															  oModelCMQ:GetValue("CMQ_NUMDOC"),;
															  oModelCMQ:GetValue("CMQ_DTEMIS"),;
															  oModelCMQ:GetValue("CMQ_INDOBR"),;
															  oModelCMQ:GetValue("CMQ_NRCNO"),;
															  oModelCMQ:GetValue("CMQ_BCRETE"),;
															  oModelCMQ:GetValue("CMQ_VLBRUT"),;
															  oModelCMQ:GetValue("CMQ_VLSERV"),;
															  oModelCMQ:GetValue("CMQ_VLDEDU"),;
															  oModelCMQ:GetValue("CMQ_VLSV15"),;
															  oModelCMQ:GetValue("CMQ_VLSV20"),;
															  oModelCMQ:GetValue("CMQ_VLSV25"),;
															  oModelCMQ:GetValue("CMQ_VLAPUR"),;
															  oModelCMQ:GetValue("CMQ_VLSUBE"),;
															  oModelCMQ:GetValue("CMQ_VLRETE"),;
															  oModelCMQ:GetValue("CMQ_VLADIC"),;
															  oModelCMQ:GetValue("CMQ_NRPROC"),;
															  oModelCMQ:GetValue("CMQ_VLNRET"),;
															  oModelCMQ:GetValue("CMQ_CNPJSU"),;
															  oModelCMQ:GetValue("CMQ_VLRSUB"),;
															  oModelCMQ:GetValue("CMQ_TPINSC"),;
															  oModelCMQ:GetValue("CMQ_INSCPR")} )
											For nCRO := 1 To oModel:GetModel( 'MODEL_CRO' ):Length() 
												oModel:GetModel( 'MODEL_CRO' ):GoLine(nCRO)
												
												If !oModel:GetModel( 'MODEL_CRO' ):IsDeleted()
													aAdd (aGravaCRO ,{oModelCMO:GetValue("CMO_INSCES"),;
																	  oModelCMP:GetValue("CMP_INSCCO"),;
																	  oModelCMQ:GetValue("CMQ_SERIE"),;		
																	  oModelCMQ:GetValue("CMQ_NUMDOC"),;
																	  oModelCMQ:GetValue("CMQ_DTEMIS"),;
																	  oModelCRO:GetValue("CRO_NRITEM"),;
																	  oModelCRO:GetValue("CRO_TPSERV"),;
																	  oModelCRO:GetValue("CRO_VLRBRU"),;
																	  oModelCRO:GetValue("CRO_VBSRET")} )
												EndIf
											Next // Fim - CRO
										EndIf
									Next // Fim - CMQ
								EndIf
							Next // Fim - CMP
						EndIf
					Next // Fim - CMO
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³ 
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'CMN', '2' )   
					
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
					For nlI := 1 To Len( aGravaCMN )	
						oModel:LoadValue( 'MODEL_CMN', aGravaCMN[ nlI, 1 ], aGravaCMN[ nlI, 2 ] )
					Next        
					
					For nCMO := 1 To Len( aGravaCMO )
						oModel:GetModel( 'MODEL_CMO' ):LVALID	:= .T.
		
						If nCMO > 1
							oModel:GetModel( 'MODEL_CMO' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CMO", "CMO_TPINSC", aGravaCMO[nCMO][1] )
						oModel:LoadValue( "MODEL_CMO", "CMO_INSCES", aGravaCMO[nCMO][2] )
		
						nCMPAdd := 1
						For nCMP := 1 To Len( aGravaCMP )
							// Grava apenas o CMP pertencente ao CMO
							If aGravaCMP[nCMP][1] == aGravaCMO[nCMO][2]
								oModel:GetModel( 'MODEL_CMP' ):LVALID	:= .T.
		
								If nCMPAdd > 1
									oModel:GetModel( 'MODEL_CMP' ):AddLine()
								EndIf
								oModel:LoadValue( "MODEL_CMP", "CMP_TPINSC", aGravaCMP[nCMP][2] )
								oModel:LoadValue( "MODEL_CMP", "CMP_INSCCO", aGravaCMP[nCMP][3] )
								oModel:LoadValue( "MODEL_CMP", "CMP_VLBRUT", aGravaCMP[nCMP][4] )
								oModel:LoadValue( "MODEL_CMP", "CMP_VLSERV", aGravaCMP[nCMP][5] )
								oModel:LoadValue( "MODEL_CMP", "CMP_BCRETE", aGravaCMP[nCMP][6] )
								oModel:LoadValue( "MODEL_CMP", "CMP_VLRETE", aGravaCMP[nCMP][7] )
								oModel:LoadValue( "MODEL_CMP", "CMP_VLADIC", aGravaCMP[nCMP][8] )
								oModel:LoadValue( "MODEL_CMP", "CMP_VLNRET", aGravaCMP[nCMP][9] )
		
								nCMQAdd := 1
								For nCMQ := 1 To Len( aGravaCMQ )
									// Grava apenas o CMQ pertencente ao CMO
									If aGravaCMQ[nCMQ][1] == aGravaCMO[nCMO][2] .And. aGravaCMQ[nCMQ][2] == aGravaCMP[nCMP][3]
										oModel:GetModel( 'MODEL_CMQ' ):LVALID	:= .T.
				
										If nCMQAdd > 1
											oModel:GetModel( 'MODEL_CMQ' ):AddLine()
										EndIf
										oModel:LoadValue( "MODEL_CMQ", "CMQ_SERIE",  aGravaCMQ[nCMQ][03] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_NUMDOC", aGravaCMQ[nCMQ][04] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_DTEMIS", aGravaCMQ[nCMQ][05] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_INDOBR", aGravaCMQ[nCMQ][06] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_NRCNO",  aGravaCMQ[nCMQ][07] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_BCRETE", aGravaCMQ[nCMQ][08] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLBRUT", aGravaCMQ[nCMQ][09] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSERV", aGravaCMQ[nCMQ][10] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLDEDU", aGravaCMQ[nCMQ][11] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV15", aGravaCMQ[nCMQ][12] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV20", aGravaCMQ[nCMQ][13] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV25", aGravaCMQ[nCMQ][14] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLAPUR", aGravaCMQ[nCMQ][15] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSUBE", aGravaCMQ[nCMQ][16] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLRETE", aGravaCMQ[nCMQ][17] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLADIC", aGravaCMQ[nCMQ][18] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_NRPROC", aGravaCMQ[nCMQ][19] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLNRET", aGravaCMQ[nCMQ][20] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_CNPJSU", aGravaCMQ[nCMQ][21] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_VLRSUB", aGravaCMQ[nCMQ][22] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_TPINSC", aGravaCMQ[nCMQ][23] )
										oModel:LoadValue( "MODEL_CMQ", "CMQ_INSCPR", aGravaCMQ[nCMQ][24] )

										nCROAdd := 1
										For nCRO := 1 To Len( aGravaCRO )
											// Grava apenas o CRO pertencente ao CMQ
											If aGravaCRO[nCRO][1] == aGravaCMO[nCMO][2] .And. aGravaCRO[nCRO][2] == aGravaCMP[nCMP][3] ;
												.And. aGravaCRO[nCRO][3] == aGravaCMQ[nCMQ][3] .And. aGravaCRO[nCRO][4] == aGravaCMQ[nCMQ][4] ;
												.And. aGravaCRO[nCRO][5] == aGravaCMQ[nCMQ][5]											
												oModel:GetModel( 'MODEL_CRO' ):LVALID	:= .T.
												If nCROAdd > 1
													oModel:GetModel( 'MODEL_CRO' ):AddLine()
												EndIf
												oModel:LoadValue( "MODEL_CRO", "CRO_NRITEM", aGravaCRO[nCRO][6] )
												oModel:LoadValue( "MODEL_CRO", "CRO_TPSERV", aGravaCRO[nCRO][7] )
												oModel:LoadValue( "MODEL_CRO", "CRO_VLRBRU", aGravaCRO[nCRO][8] )
												oModel:LoadValue( "MODEL_CRO", "CRO_VBSRET", aGravaCRO[nCRO][9] )
												
												nCROAdd++
											EndIf
							          Next // Fim - CRO		
										nCMQAdd++
									EndIf
					            Next // Fim - CMQ
		
								nCMPAdd++
							EndIf
			            Next // Fim - CMP
						
					Next // Fim - CMO
					     
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()		 
					                                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_CMN', 'CMN_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_CMN', 'CMN_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_CMN', 'CMN_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_CMN', 'CMN_PROTUL', "" )									          				
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_CMN', 'CMN_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CMN', 'CMN_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CMN', 'CMN_EVENTO', "A" )
						EndIf                                               		                    
					EndIf    
					FwFormCommit( oModel )
				EndIf	
			Else 
						        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda eu gravo sua³
				//³chave                                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := CMN->( CMN_ID + CMN_VERANT )            
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status     ³
				//³'Excluido' deve-se perguntar ao usuario se ele realmente deseja³
				//³realizar a inclusao.                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CMN->CMN_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0006, STR0007, { STR0008, STR0009 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
		                	cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_CMN", "CMN_EVENTO", "A" )
					EndIf
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )                  
													
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsave por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( 'CMN', " " )											
					FwFormCommit( oModel )				    
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
										
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³...de um registro com status de alterado/excluido³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If CMN->CMN_EVENTO == "A" .Or. CMN->CMN_EVENTO == "E"
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Funcao para setar o registro anterior como Ativo³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							TAFRastro( 'CMN', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf				
	EndIf      
			
End Transaction 

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF288Xml
Funcao de geracao do XML para atender o registro S-1320
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias corrente (Parametro padrao MVC)
nRecno - Recno corrente (Parametro padrao MVC)
nOpc   - Opcao selecionada (Parametro padrao MVC)
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1320

@author Anderson Costa
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF288Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout	:= "1320"
Local cReg    := "FpServPrestados"
Local cInfEvt := ""
Local cIndRet := ""
Local cNrRec  := ""
Local cIndApu := ""
Local cPerApu	:= "" 

Local cCMOChvWhile	:= ""
Local cCMPChvWhile 	:= ""
Local cCMQChvWhile 	:= ""
Local cCROChvWhile 	:= ""

Default lJob	:= .F.

cInfEvt := CMN->CMN_VERSAO

If CMN->CMN_EVENTO == "A"
	cIndRet := "2"
	cNrRec := CMN->CMN_PROTPN
Else
	cIndRet := "1"
EndIf

If CMN->CMN_INDAPU == '1'	 
	cIndApu := CMN->CMN_INDAPU 
	cPerApu := CMN->CMN_PERAPU
ElseIf CMN->CMN_INDAPU == '2'	
	cIndApu := CMN->CMN_INDAPU  
	cPerApu := Substr(CMN->CMN_PERAPU,3,4)
Endif

cXml +=			"<infoServPrestados>"

/*** Inicio CMO - <ideEstabPrestador> ***/
CMO->(DBSetOrder(1))
If CMO->(msSeek(xFilial("CMO")+CMN->CMN_ID+CMN->CMN_VERSAO))

	cCMOChvWhile := CMN->CMN_ID+CMN->CMN_VERSAO
	Do While !("CMO")->(Eof ()) .And. cCMOChvWhile == CMO->CMO_ID+CMO->CMO_VERSAO
		cXml +=				"<ideEstabPrestador>"
		cXml +=					xTafTag("tpInscricao",CMO->CMO_TPINSC)
		cXml +=					xTafTag("nrInscricao",CMO->CMO_INSCES)

		/*** Inicio CMP - <ideContratante> ***/
		CMP->(DBSetOrder(1))
		If CMP->(msSeek(xFilial("CMP")+CMO->CMO_ID+CMO->CMO_VERSAO+CMO->CMO_INSCES))
			cCMPChvWhile := CMO->CMO_ID+CMO->CMO_VERSAO+CMO->CMO_INSCES
			Do While !("CMP")->(Eof ()) .And. cCMPChvWhile == CMP->CMP_ID+CMP->CMP_VERSAO+CMP->CMP_INSCES
				cXml +=					"<ideContratante>"
				cXml +=						xTafTag("tpInscContratante",CMP->CMP_TPINSC)
				cXml +=						xTafTag("nrInscContratante",CMP->CMP_INSCCO,'@R 99.999.999/9999-99')
				cXml +=						xTafTag("vlrBruto",CMP->CMP_VLBRUT,'@E 9,999,999,999,999.99')
				cXml +=						xTafTag("vlrServicos",CMP->CMP_VLSERV,'@E 9,999,999,999,999.99')
				cXml +=						xTafTag("vlrBaseRetencao",CMP->CMP_BCRETE,'@E 9,999,999,999,999.99')
				cXml +=						xTafTag("vlrRetencao",CMP->CMP_VLRETE,'@E 9,999,999,999,999.99')
				cXml +=						xTafTag("vlrAdicional",CMP->CMP_VLADIC,'@E 9,999,999,999,999.99')
				cXml +=						xTafTag("vlrNaoRetido",CMP->CMP_VLNRET,'@E 9,999,999,999,999.99')
				/*** Inicio CMQ - <nfsEmitidas> ***/
				CMQ->(DBSetOrder(1))
				If CMQ->(msSeek(xFilial("CMQ")+CMP->CMP_ID+CMP->CMP_VERSAO+CMP->CMP_INSCES+CMP->CMP_INSCCO))
					cCMQChvWhile := CMP->CMP_ID+CMP->CMP_VERSAO+CMP->CMP_INSCES+CMP->CMP_INSCCO
					Do While !("CMQ")->(Eof ()) .And. cCMQChvWhile == CMQ->CMQ_ID+CMQ->CMQ_VERSAO+CMQ->CMQ_INSCES+CMQ->CMQ_INSCCO
						cXml +=						"<nfsEmitidas>"
						cXml +=							xTafTag("serie",CMQ->CMQ_SERIE)
						cXml +=							xTafTag("numDocto",CMQ->CMQ_NUMDOC)
						cXml +=							xTafTag("dtEmissaoNF",CMQ->CMQ_DTEMIS)
						cXml +=							xTafTag("indObra",CMQ->CMQ_INDOBR)
						cXml +=							xTafTag("nrCno",CMQ->CMQ_NRCNO)
						cXml +=							xTafTag("vlrBruto",CMQ->CMQ_VLBRUT,'@E 9,999,999,999,999.99')
						cXml +=							xTafTag("vlrServicos",CMQ->CMQ_VLSERV,'@E 9,999,999,999,999.99')
						cXml +=							xTafTag("vlrDeducoes",CMQ->CMQ_VLDEDU,'@E 9,999,999,999,999.99')
						cXml +=							xTafTag("vlrBaseRetencao",CMQ->CMQ_BCRETE,'@E 9,999,999,999,999.99')
						cXml +=							xTafTag("vlrRetencaoApurada",CMQ->CMQ_VLAPUR,'@E 9,999,999,999,999.99')
						cXml +=							xTafTag("vlrRetencaoSubEmpreitada",CMQ->CMQ_VLSUBE,'@E 9,999,999,999,999.99')
						cXml +=							xTafTag("vlrRetencao",CMQ->CMQ_VLRETE,'@E 9,999,999,999,999.99')
						cXml +=							xTafTag("vlrAdicional",CMQ->CMQ_VLADIC,'@E 9,999,999,999,999.99')
						/*** Inicio CRO - <itensNfs> ***/
						CRO->(DBSetOrder(1))
						If CRO->(MsSeek(xFilial("CRO")+CMP->CMP_ID+CMP->CMP_VERSAO+CMP->CMP_INSCES+CMP->CMP_INSCCO+;
																CMQ->CMQ_SERIE+CMQ->CMQ_NUMDOC+DtoS(CMQ->CMQ_DTEMIS)))
		
							cCROChvWhile := CRO->CRO_ID+CRO->CRO_VERSAO+CRO->CRO_INSCES+CRO->CRO_INSCCO+CRO->CRO_SERIE+;
												CRO->CRO_NUMDOC+DtoS(CRO->CRO_DTEMIS)
		
							Do While !("CRO")->(Eof ()) .And. cCROChvWhile == CRO->CRO_ID+CRO->CRO_VERSAO+CRO->CRO_INSCES+CRO->CRO_INSCCO+CRO->CRO_SERIE+;
																						CRO->CRO_NUMDOC+DtoS(CRO->CRO_DTEMIS)
		
								cXml +=		"<itensNfs>"
								cXml +=			xTafTag("nrItem",CRO->CRO_NRITEM)
								cXml +=			xTafTag("tpServico",Posicione("C8C",1,xFilial("C8C")+CRO->CRO_TPSERV,"C8C_CODIGO"))
								cXml +=			xTafTag("vlrBruto",CRO->CRO_VLRBRU,'@E 9,999,999,999,999.99')
								cXml +=			xTafTag("vlrBaseRetencao",CRO->CRO_VBSRET,'@E 9,999,999,999,999.99')
								cXml +=		"</itensNfs>"
		
								CRO->(dbSkip())
							EndDo
						EndIf
						cXml +=							"<servPrestCondEspeciais>"
						cXml +=								xTafTag("vlrServicos15",CMQ->CMQ_VLSV15,'@E 9,999,999,999,999.99')
						cXml +=								xTafTag("vlrServicos20",CMQ->CMQ_VLSV20,'@E 9,999,999,999,999.99')
						cXml +=								xTafTag("vlrServicos25",CMQ->CMQ_VLSV25,'@E 9,999,999,999,999.99')
						cXml +=							"</servPrestCondEspeciais>"
						
						cXml +=							"<infoProcJudicial>"
						cXml +=								xTafTag("nrProcJud",Posicione("C93",5,xFilial("C93")+CMQ->CMQ_NRPROC+"1","C93_NRPROC"))
						cXml +=								xTafTag("vlrNaoRetido",CMQ->CMQ_VLNRET,'@E 9,999,999,999,999.99')
						cXml +=							"</infoProcJudicial>"
						
						cXml +=							"<servSubempreitados>"
						cXml +=								xTafTag("cnpjSubempreiteiro",CMQ->CMQ_CNPJSU,'@R 99.999.999/9999-99')
						cXml +=								xTafTag("vlrRetidoSubempreitada",CMQ->CMQ_VLRSUB,'@E 9,999,999,999,999.99')
						cXml +=							"</servSubempreitados>"
						
						cXml +=							"<proprietarioCNO>"
						cXml +=								xTafTag("tpInscProprietario",CMQ->CMQ_TPINSC)
						cXml +=								xTafTag("nrInscProprietario",CMQ->CMQ_INSCPR)
						cXml +=							"</proprietarioCNO>"
						cXml +=						"</nfsEmitidas>"
						
						CMQ->(dbSkip())
					EndDo
				EndIf
				/*** Final CMQ - </nfsEmitidas> ***/
				cXml +=					"</ideContratante>"
				CMP->(dbSkip())
			EndDo
		EndIf
		/*** Final CMP - </ideContratante> ***/
		cXml +=				"</ideEstabPrestador>"
		CMO->(dbSkip())
	EndDo
	cXml +=			"</infoServPrestados>"
EndIf
/*** Final CMO - </ideEstabPrestador> ***/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CMN",cLayout,cReg,{cIndApu,cPerApu})
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf288Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 28/10/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf288Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos		:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro	:= {}
Local cStatus		:= ""
Local aDadosUtil	:= {} 

Default lJob 		:= .F. 
Default nRecno 	:= (cAlias)->(Recno())

If CMN->CMN_STATUS $ ( " |1" )
	/*
	REGRA_EVE_FOPAG_IND_RETIFICACAO - Validação não é necessária pois o sistema não permite retificar um evento que ainda não foi transmitido
	REGRA_EVE_FOPAG_CONTROLE_DUPLICIDADE - Validação não é necessária pois o sistema previne contra duplicidade de registro
	REGRA_EVE_FOPAG_INCOMPAT_DECTERCEIRO - Validação não é necessária pois não faz sentido
	REGRA_EVE_FOPAG_SERVPRESTADOS_NRCNO - Validação não é será efetuada pois não foi possível identificar o nrCNO nas opções solicitadas
	*/
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGRA_EXISTE_INFO_EMPREGADOR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CMN->CMN_INDAPU == "1"	
	    aAdd(aDadosUtil, {xFunDtPer(CMN->CMN_PERAPU), xFunDtPer(CMN->CMN_PERAPU,.T.), CMN->CMN_FILIAL}) 
	    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "CMN" ) 
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGRA_EVE_FOPAG_EXIGE_ABERTURA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aCampos,{"CMN_INDAPU","CMN_PERAPU"}) 
	xVldRegra("CMN","REGRA_EVE_FOPAG_EXIGE_ABERTURA",@aLogErro,aCampos, "CMN" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCampos := {}
	AADD(aCampos,{CMN->CMN_NOMEVE}) 
	xVldRegra("CMN","REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB",@aLogErro,aCampos, "CMN") 

	//Valida o perApuracao
	If Empty(CMN->CMN_PERAPU)
		AADD(aLogErro,{"CMN_PERAPU","000010","CMN", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If CMN->CMN_INDAPU == "1"
			If Left(CMN->CMN_PERAPU,2) < "01" .Or. Left(CMN->CMN_PERAPU,2) > "12" .Or. Len(AllTrim(CMN->CMN_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"CMN_PERAPU","000318","CMN", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf CMN->CMN_INDAPU == "2"
			If Len(AllTrim(CMN->CMN_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"CMN_PERAPU","000318","CMN", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("CMN",.F.)
		CMN->CMN_STATUS := cStatus
		CMN->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"CMN","000305","CMN",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)
