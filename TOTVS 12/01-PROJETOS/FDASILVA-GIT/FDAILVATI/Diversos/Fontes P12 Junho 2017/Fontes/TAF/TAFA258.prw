#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA258.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA258
Atestado de Saúde Ocupacional

@author Leandro Prado
@since 10/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA258()
Local oBrw := FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Atestado de Saúde Ocupacional"
oBrw:SetAlias( 'C8B')
oBrw:SetMenuDef( 'TAFA258' )
oBrw:SetFilterDefault( "C8B_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
oBrw:AddLegend( "C8B_EVENTO == 'I' ", "GREEN"		, "Registro Incluído" )
oBrw:AddLegend( "C8B_EVENTO == 'A' ", "YELLOW"	, "Registro Alterado" )
oBrw:AddLegend( "C8B_EVENTO == 'E' ", "RED"		, "Registro Excluído" ) 
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

	Local aFuncao := { { "" , "TAF258Xml" , "1" }, { "" , "TAF258Vld" , "2" },{ "" , "xFunHisAlt( 'C8B','TAFA258' )", "3" }}
	Local aRotina := {}
	
	lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )
	
	If lMenuDif
		ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA258' OPERATION 2 ACCESS 0
	Else
		aRotina	:=	xFunMnuTAF( "TAFA258" , , aFuncao)
	EndIf
	
Return (aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Leandro Prado
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC8B  :=  FWFormStruct( 1, 'C8B' )
Local oStruC9X  :=  FWFormStruct( 1, 'C9X' )
Local oStruC9W  :=  FWFormStruct( 1, 'C9W' )
Local oStruCRP  :=  FWFormStruct( 1, 'CRP' )

Local oModel    :=  MPFormModel():New( 'TAFA258'  ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_C8B', /*cOwner*/, oStruC8B)
oModel:GetModel('MODEL_C8B'):SetPrimaryKey({'C8B_FILIAL', 'C8B_ID', 'C8B_VERSAO'})  

oModel:AddGrid('MODEL_C9X', 'MODEL_C8B', oStruC9X)
oModel:GetModel('MODEL_C9X'):SetUniqueLine({'C9X_CODAGE'})    
oModel:GetModel( 'MODEL_C9X' ):SetOptional( .T. )

oModel:AddGrid('MODEL_C9W', 'MODEL_C8B', oStruC9W)
oModel:GetModel('MODEL_C9W'):SetUniqueLine({'C9W_DTEXAM', 'C9W_DESEXM'})
oModel:GetModel( 'MODEL_C9W' ):SetOptional( .T. )    

oModel:AddGrid('MODEL_CRP', 'MODEL_C8B', oStruCRP)
oModel:GetModel('MODEL_CRP'):SetUniqueLine({'CRP_IDMBIO'})
oModel:GetModel( 'MODEL_CRP' ):SetOptional( .T. )    


oModel:SetRelation('MODEL_C9X', {{'C9X_FILIAL' , 'xFilial( "C9X" )'}, {'C9X_ID' , 'C8B_ID'}, {'C9X_VERSAO' , 'C8B_VERSAO'}}, C9X->(IndexKey(1)))
oModel:SetRelation('MODEL_C9W', {{'C9W_FILIAL' , 'xFilial( "C9W" )'}, {'C9W_ID' , 'C8B_ID'}, {'C9W_VERSAO' , 'C8B_VERSAO'}}, C9W->(IndexKey(1)))
oModel:SetRelation('MODEL_CRP', {{'CRP_FILIAL' , 'xFilial( "CRP" )'}, {'CRP_ID' , 'C8B_ID'}, {'CRP_VERSAO' , 'C8B_VERSAO'}}, CRP->(IndexKey(1))) 

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Leandro Prado
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()       

Local oModel   := FWLoadModel( 'TAFA258' )
Local oStruC8B := FWFormStruct( 2, 'C8B' )
Local oStruC9X := FWFormStruct( 2, 'C9X' )
Local oStruC9W := FWFormStruct( 2, 'C9W' )
Local oStruCRP := FWFormStruct( 2, 'CRP' )
Local oView    := FWFormView():New()
	
oView:SetModel( oModel )
	
oView:AddField( 'VIEW_C8B', oStruC8B, 'MODEL_C8B' )
oView:EnableTitleView( 'VIEW_C8B', STR0001)     //"Atestado de Saúde Ocupacional"
	
oView:AddGrid ( 'VIEW_C9X', oStruC9X, 'MODEL_C9X' )
oView:EnableTitleView( 'VIEW_C9X', STR0003) //"Riscos"
	
oView:AddGrid ( 'VIEW_C9W', oStruC9W, 'MODEL_C9W' )
oView:EnableTitleView( 'VIEW_C9W', STR0002) //"Exames"

oView:AddGrid ( 'VIEW_CRP', oStruCRP, 'MODEL_CRP' )
oView:EnableTitleView( 'VIEW_CRP', STR0012) //"Resultados da Monitoração Biológica"
	
oView:CreateFolder( 'PASTAS' )
oView:AddSheet( 'PASTAS', 'ABA00', STR0001)//'Atestado de saúde Ocupacional' 
oView:AddSheet( 'PASTAS', 'ABA01', STR0002)//'Exames' 
oView:AddSheet( 'PASTAS', 'ABA02', STR0003)//'Riscos' 
oView:AddSheet( 'PASTAS', 'ABA03', STR0012)//'Resultados da Monitoração Biológica'
	
oView:CreateHorizontalBox( 'FIELDSC8B', 100,,,'PASTAS','ABA00')  
oView:CreateHorizontalBox( 'GRIDC9W', 100,,,'PASTAS','ABA01') 
oView:CreateHorizontalBox( 'GRIDC9X', 100,,,'PASTAS','ABA02') 
oView:CreateHorizontalBox( 'GRIDCRP', 100,,,'PASTAS','ABA03') 
	
oView:SetOwnerView( 'VIEW_C8B', 'FIELDSC8B' )
oView:SetOwnerView( 'VIEW_C9W', 'GRIDC9W' )
oView:SetOwnerView( 'VIEW_C9X', 'GRIDC9X' )
oView:SetOwnerView( 'VIEW_CRP', 'GRIDCRP' )
	
xFunRmFStr(oStruC8B, 'C8B')//Retira campos de controle da visualização da tela
	
Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Leandro Prado
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
	
Local nOperation 	:= oModel:GetOperation()
Local oModelC8B 	:= oModel:GetModel("MODEL_C8B") 
Local cVerAnt   	:= ""  
Local cProtocolo	:= ""
Local cVersao   	:= ""    
Local cEvento	 	:= "" 
Local cChvRegAnt 	:= ""
Local nX,nY		:= 0
Local aGrava	 	:= {}
Local aGravaC9X  	:= {}
Local aGravaC9W	:= {}
Local aGravaCRP	:= {}
	
Begin Transaction	
	If nOperation == MODEL_OPERATION_INSERT 
		oModel:LoadValue( 'MODEL_C8B', 'C8B_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )    
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C8B->( DbSetOrder( 3 ) )
	    If C8B->( MsSeek( xFilial( 'C8B' ) + M->C8B_ID + '1' ) )			
	
			If C8B->C8B_STATUS $ ( "2|3|4" )
			
				If nOperation == MODEL_OPERATION_DELETE 
					oModel:DeActivate()
					oModel:SetOperation( 4 ) 	
					oModel:Activate()
		        EndIf
			
				oModelC8B := oModel:GetModel( 'MODEL_C8B' )
				oModelC9X := oModel:GetModel( 'MODEL_C9X' ) 
				oModelC9W := oModel:GetModel( 'MODEL_C9W' ) 
				oModelCRP := oModel:GetModel( 'MODEL_CRP' )   
				
				//³Busco a versao anterior do registro para gravacao do rastro³
				cVerAnt   	:= oModelC8B:GetValue( "C8B_VERSAO" )				
				cProtocolo	:= oModelC8B:GetValue( "C8B_PROTUL" )
				cEvento	:= oModelC8B:GetValue( "C8B_EVENTO" )   
				
				//³Neste momento eu gravo as informacoes que foram carregadas    ³
				//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
				//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
				//³ consideradas agora.					                         ³
				For nX := 1 To 1
					For nY := 1 To Len( oModelC8B:aDataModel[ nX ] )			
						Aadd( aGrava, { oModelC8B:aDataModel[ nX, nY, 1 ], oModelC8B:aDataModel[ nX, nY, 2 ] } )									
					Next
				Next  
				
				For nX := 1 To oModel:GetModel( 'MODEL_C9X' ):Length() 
					oModel:GetModel( 'MODEL_C9X' ):GoLine(nX)
	
					If !oModel:GetModel( 'MODEL_C9X' ):IsDeleted()								
						aAdd (aGravaC9X ,{oModelC9X:GetValue('C9X_CODAGE')} )
					EndIf					
				Next nX
				
				For nX := 1 To oModel:GetModel( 'MODEL_C9W' ):Length() 
					oModel:GetModel( 'MODEL_C9W' ):GoLine(nX)
					
					If !oModel:GetModel( 'MODEL_C9W' ):IsDeleted()								
						aAdd (aGravaC9W ,{oModelC9W:GetValue('C9W_DTEXAM'),oModelC9W:GetValue('C9W_DESEXM')} )
					EndIf					
				Next nX
					
				For nX := 1 To oModel:GetModel( 'MODEL_CRP' ):Length() 
					oModel:GetModel( 'MODEL_CRP' ):GoLine(nX)
					
					If !oModel:GetModel( 'MODEL_CRP' ):IsDeleted()								
						aAdd (aGravaCRP ,{	oModelCRP:GetValue('CRP_IDMBIO'),;
												oModelCRP:GetValue('CRP_EXPEXC'),;
												oModelCRP:GetValue('CRP_ORDEXA'),;
												oModelCRP:GetValue('CRP_INDRES'),;
												oModelCRP:GetValue('CRP_DINIMO'),;												
												oModelCRP:GetValue('CRP_DFIMMO')} )
					EndIf					
				Next nX	 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'C8B', '2' ) 
				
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
				For nX := 1 To Len( aGrava )	
					oModel:LoadValue( 'MODEL_C8B', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
				Next        
	
				For nX := 1 To Len( aGravaC9X )
					If nX > 1
						oModel:GetModel( 'MODEL_C9X' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_C9X", "C9X_CODAGE", aGravaC9X[nX][1] )
	            Next		
					
				For nX := 1 To Len( aGravaC9W )
					If nX > 1
						oModel:GetModel( 'MODEL_C9W' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_C9W", "C9W_DTEXAM", 		aGravaC9W[nX][1] )
					oModel:LoadValue( "MODEL_C9W", "C9W_DESEXM", 		aGravaC9W[nX][2] )						
				Next 
				
				For nX := 1 To Len( aGravaCRP )
					If nX > 1
						oModel:GetModel( 'MODEL_CRP' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CRP", "CRP_IDMBIO", aGravaCRP[nX][1] )
					oModel:LoadValue( "MODEL_CRP", "CRP_EXPEXC", aGravaCRP[nX][2] )
					oModel:LoadValue( "MODEL_CRP", "CRP_ORDEXA", aGravaCRP[nX][3] )
					oModel:LoadValue( "MODEL_CRP", "CRP_INDRES", aGravaCRP[nX][4] )
					oModel:LoadValue( "MODEL_CRP", "CRP_DINIMO", aGravaCRP[nX][5] )
					oModel:LoadValue( "MODEL_CRP", "CRP_DFIMMO", aGravaCRP[nX][6] )						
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
				oModel:LoadValue( 'MODEL_C8B', 'C8B_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_C8B', 'C8B_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_C8B', 'C8B_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_C8B', 'C8B_PROTUL', "" )
				
				If cEvento == "E"
					oModel:LoadValue( 'MODEL_C8B', 'C8B_EVENTO', "I" )
				Else
					oModel:LoadValue( 'MODEL_C8B', 'C8B_EVENTO', "A" )
				EndIf		
				
				If nOperation == MODEL_OPERATION_DELETE 		
					oModel:LoadValue( 'MODEL_C8B', 'C8B_EVENTO', "E" )                                               		                    		
				Else
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_C8B', 'C8B_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_C8B', 'C8B_EVENTO', "A" )
					EndIf			
				EndIf	
					    
				FwFormCommit( oModel ) 
			Else
				cChvRegAnt := C8B->C8B_ID + C8B->C8B_VERANT             
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C8B->C8B_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", { "Excuir", "Manter" }, 1 ) == 2 
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_C8B", "C8B_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'C8B', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If C8B->C8B_EVENTO == "A" .Or. C8B->C8B_EVENTO == "E"
							TAFRastro( 'C8B', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf		
			EndIf  
		EndIf 	
	EndIf 
End Transaction
	
Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF258Xml
@author Evandro dos Santos Oliveira
@since 16/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-2280 
/*/
//-------------------------------------------------------------------
Function TAF258Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	:= ""
Local cLayout 	:= "2280"
Local cReg    	:= "ASO" 
	
Default lJob 	:= .F.
Default cAlias 	:= "C8B"
Default nRecno	:= 1
Default nOpc	:= 1
		
DBSelectArea("C9V")  
C9V->(DBSetOrder(2))
C9V->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_FUNC+"1"))
cXml +=		"<ideVinculo>"    
cXml +=	    	xTafTag("cpfTrab",C9V->C9V_CPF)  
cXml +=			xTafTag("nisTrab",C9V->C9V_NIS)

("CUP")->(DBSetOrder(1))
("CUP")->(MsSeek(C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO))
cXml +=			xTafTag("matricula",CUP->CUP_MATRIC)	

cXml +=		"</ideVinculo>"
cXml +=		"<aso>"
cXml +=			xTafTag("dtAso",C8B->C8B_DTASO)
cXml +=			xTafTag("tpAso",C8B->C8B_TPASO)
cXml +=			xTafTag("resultadoAso",C8B->C8B_RESULT)
 
DBSelectArea("C9W")  
C9W	->(DBSetOrder(1))	
If C9W->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_ID+C8B->C8B_VERSAO ))
	While C9W->(!Eof()) .And. C9W->C9W_ID == C8B->C8B_ID .And. C9W->C9W_VERSAO == C8B->C8B_VERSAO 
		cXml +=		"<exame>"	
		cXml +=			xTafTag("dtExame",C9W->C9W_DTEXAM)	
		cXml +=			xTafTag("descExame",C9W->C9W_DESEXM)
		cXml +=		"</exame>"
		C9W->(DbSkip())
	EndDo
EndIf
	
DBSelectArea("C9X")  
C9X	->(DBSetOrder(1))	
If 	C9X->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_ID+C8B->C8B_VERSAO ))
	While C9X->(!Eof()) .And. C9X->C9X_ID == C8B->C8B_ID .And. C9X->C9X_VERSAO == C8B->C8B_VERSAO
		cXml +=		"<risco>"	
		cXml +=	xTafTag("codAgente",Posicione("C98",1,xFilial("C98")+C9X->C9X_CODAGE,"C98_CODIGO"))				
		cXml +=		"</risco>"
		C9X->(Dbskip())	
	EndDo
EndIf


DBSelectArea("CRP")  
CRP	->(DBSetOrder(1))	
If 	CRP->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_ID+C8B->C8B_VERSAO ))
	cXml +=			"<monitBiologica>" 
	While CRP->(!Eof()) .And. CRP->CRP_ID == C8B->C8B_ID .And. CRP->CRP_VERSAO == C8B->C8B_VERSAO
		cXml +=			"<resultMonitoracao>"
		("CUQ")->(DBSetOrder(1))
		If ("CUQ")->(MsSeek(xFilial("CUQ")+CRP->CRP_IDMBIO))
			cXml +=				xTafTag("codAgenteQuimico",Posicione("CUA",1,xFilial("CUA")+CUQ->CUQ_CODAGE,"CUA_CODIGO"))
	  		cXml += 				xTafTag("matBiologico",CUQ->CUQ_MATBIO)
	   		cXml += 				xTafTag("codAnalise",Posicione("CUM",1,xFilial("CUM")+CUQ->CUQ_CODBIO,"CUM_CODIGO"))
	   	EndIf
	   	cXml += 				xTafTag("expExcessiva",CRP->CRP_EXPEXC)
	   	cXml += 				xTafTag("ordemExame",CRP->CRP_ORDEXA)
	   	cXml += 				xTafTag("indResultado",CRP->CRP_INDRES)
	   	cXml += 				xTafTag("dtIniMonitoracao",CRP->CRP_DINIMO)
	   	cXml += 				xTafTag("dtFimMonitoracao",CRP->CRP_DFIMMO)						
		cXml +=			"</resultMonitoracao>"	
		CRP->(Dbskip())	
	EndDo					
	cXml += 				"<respMonitoracao>"
	cXml +=					xTafTag("nisResponsavel",C8B->C8B_NISRES)
	cXml +=					xTafTag("nrCRM",C8B->C8B_CRMRES)
	DBSelectArea("C09")
	C09->(DBSetOrder(3))
	If C09->(MsSeek(xFilial("C09") + C8B->C8B_CRMUF))
		cXml +=				xTafTag("ufCRM",C09->C09_UF)
	EndIf
	cXml += 				"</respMonitoracao>"	
	cXml +=			"</monitBiologica>"  
EndIf

DBSelectArea("CM7")  
CM7	->(DBSetOrder(1))
CM7->(MsSeek(xFilial('CM7')+C8B->C8B_CODMED))	
cXml +=			"<medico>"			
cXml +=				xTafTag("nomeMedico",CM7->CM7_NOME) 
cXml +=				xTafTag("foneContato",CM7->CM7_TEL) 
cXml +=				"<crm>"	
cXml +=					xTafTag("nrCRM",CM7->CM7_NRIOC)  
	
DBSelectArea("C09")
C09->(DBSetOrder(3))
If C09->(MsSeek(xFilial("C09") + CM7->CM7_NRIUF))
	cXml +=	xTafTag("ufCRM",C09->C09_UF)
EndIf
	
	
cXml += 			"</crm>"				
cXml +=			"</medico>"
cXml += 	"</aso>"

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Estrutura do cabecalho³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cXml := xTafCabXml(cXml,"C8B",cLayout,cReg)
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Executa gravacao do registro³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf
	
Return(cXml)
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF258Vld
@author Evandro dos Santos Oliveira
@since 17/10/2013
@version 1.0

@Param:
lJob - Informa se foi chamado por Job

@return:
.T.
/*/
//-------------------------------------------------------------------
Function TAF258Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {} 
Local aAux		:= {} 
Local aCampos   := {}
Local nPos		:= 0
Local cStatus	:= 0
Local dDataAdm := ""

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8B->( Recno() ) 
	
If C8B->C8B_STATUS $ ( " |1" )

	If nOpc <> 5	
		DBSelectArea("C9V")  
		C9V->(DBSetOrder(2))
		If !C9V->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_FUNC+"1"))
			aAdd(aLogErro,{"C8B_FUNC", "000010", "C8B", nRecno})	//STR0009 - Campo inconsistente ou vazio			
		EndIf
		
		If Empty(DtoS(C8B->C8B_DTASO))                                           
			aAdd(aLogErro,{"C8B_DTASO"	,"000009","C8B",nRecno})	//STR0009 - Data Inconsistente ou Vazia	
		EndIf
		If !(C8B->C8B_TPASO $ "1|2|3|4")
			aAdd(aLogErro,{"C8B_TPASO"	,"000006","C8B",nRecno})	//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
		EndIf
		If !(C8B->C8B_RESULT $ "1|2|3")
			aAdd(aLogErro,{"C8B_RESULT"	,"000006","C8B",nRecno})	//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis
		EndIf	
		
	 	DBSelectArea("C9W")  
		C9W->(DBSetOrder(1))
		If C9W->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_ID+C8B->C8B_VERSAO ))
			While C9W->(!Eof()) .And. C9W->C9W_ID == C8B->C8B_ID .And. C9W->C9W_VERSAO == C8B->C8B_VERSAO 
				If Empty(DtoS(C9W->C9W_DTEXAM))                                          
					aAdd(aLogErro,{"C9W_DTEXAM"	,"000009","C8B",nRecno })	//STR0009 - Data Inconsistente ou Vazia	
				EndIf
				If C9W->C9W_DTEXAM > C8B->C8B_DTASO 
					aAdd(aLogErro,{"C9W_DTEXAM"	,"000308","C8B",nRecno})	//STR0308 - Data do exame deve ser anterior ou igual a data do ASO 
				Endif
				C9W->(DbSkip())
			EndDo
		EndIf
		
		DBSelectArea("C9X")  
		C9X->(DBSetOrder(1))	
		If 	C9X->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_ID+C8B->C8B_VERSAO ))  
			While C9X->(!Eof()) .And. C9X->C9X_ID == C8B->C8B_ID .And. C9X->C9X_VERSAO == C8B->C8B_VERSAO
				If Empty(C9X_CODAGE)
					aAdd(aLogErro,{"C9X_CODAGE"	,"000010","C8B",nRecno })		//STR0010 - Campo Inconsistente ou Vazio  
				Else
					nPos := aScan(aAux,C9X_CODAGE)
					If nPos > 0 
						aAdd(aLogErro,{"C9X_CODAGE"	,"000309","C8B",nRecno }) 	//STR0309 - Registro Duplicado 
					EndIf
					aAdd(aAux,C9X->C9X_CODAGE)	
				EndIf
				C9X->(Dbskip())	
			EndDo
		EndIf
		
		DBSelectArea("CM7")  
		CM7->(DBSetOrder(1))
		CM7->(MsSeek(xFilial('CM7')+C8B->C8B_CODMED))	
		If Empty(CM7->CM7_NOME)
			aAdd(aLogErro,{"CM7_NOME"	,'000010',"C8B",nRecno})	//STR0010 - Campo Inconsistente ou Vazio 
		EndIf 
		If Empty(CM7->CM7_NRIOC)
			aAdd(aLogErro,{"CM7_NRIOC"	,'000010',"C8B",nRecno})	//STR0010 - Campo Inconsistente ou Vazio
		EndIf 
		If Empty(CM7->CM7_NRIUF)
			aAdd(aLogErro,{"CM7_NRIUF",'000010',"C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio
		EndIf 
		
		//Valida o resultado da monitoração biológica
		DBSelectArea("CRP")  
		CRP->(DBSetOrder(1))	
		If 	CRP->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_ID+C8B->C8B_VERSAO ))  
			//Busco a data de admissão do funcionário, pois a data da monitoração deve ser maior do que a data de admissão
			DBSelectArea("CUP")  
			CUP->(DBSetOrder(1))	
			If 	CUP->(MsSeek(C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO ))
				dDataAdm := CUP->CUP_DTADMI
			EndIf
				
			While CRP->(!Eof()) .And. CRP->CRP_ID == C8B->C8B_ID .And. CRP->CRP_VERSAO == C8B->C8B_VERSAO
				//Valida os campos obrigatórios:
				If Empty(CRP->CRP_IDMBIO)
					aAdd(aLogErro,{"CRP_IDMBIO"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				If Empty(CRP->CRP_EXPEXC)
					aAdd(aLogErro,{"CRP_EXPEXC"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				If Empty(CRP->CRP_ORDEXA)
					aAdd(aLogErro,{"CRP_ORDEXA"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				If Empty(CRP->CRP_INDRES)
					aAdd(aLogErro,{"CRP_INDRES"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				If Empty(CRP->CRP_DINIMO)
					aAdd(aLogErro,{"CRP_DINIMO"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				If Empty(CRP->CRP_DFIMMO)
					aAdd(aLogErro,{"CRP_DFIMMO"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				
				//Valida se a data inicial da monitoração é menor do que a data final
				If !Empty(CRP->CRP_DINIMO) .AND. !Empty(CRP->CRP_DFIMMO)
					If (CRP->CRP_DINIMO) > (CRP->CRP_DFIMMO)
						aAdd(aLogErro,{"CRP_DFIMMO"	,"000435","C8B",nRecno })//STR0435 - "A data de término da monitoração biológica deve ser superior a data de início da monitoração."
					ElseIf !Empty(dDataAdm) .And. (CRP->CRP_DINIMO) < (dDataAdm)
						aAdd(aLogErro,{"CRP_DINIMO"	,"000436","C8B",nRecno })//STR0436 - "A data de início da monitoração biológica deve ser superior a data de admissão do funcionário."
					EndIf 
				EndIf 
				CRP->(Dbskip())	
			EndDo
		EndIf
		
		
		
		//ATUALIZO O STATUS DO REGISTRO³
		cStatus := Iif(Len(aLogErro) > 0,"1","0")
		
		Begin Transaction 
			If RecLock("C8B",.F.)
				C8B->C8B_STATUS := cStatus
				C8B->(MsUnlock())
			EndIf
		End Transaction 
	EndIf
Else
	AADD(aLogErro,{"C8B","000305","C8B",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados	
EndIf
	
//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF258Grv
Funcao de gravacao para atender o registro S-2280	
@author Evandro dos Santos Oliveira
@since 18/10/2013
@version 1.0
		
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
/*/
//-------------------------------------------------------------------
Function TAF258Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd 	:= "|C8B_FILIAL|C8B_ID|C8B_VERSAO|C8B_VERANT|C8B_PROTUL|C8B_PROTPN|C8B_EVENTO|C8B_STATUS|C8B_ATIVO|"
Local cCabec     	:= "/eSocial/evtASO"
Local lRet       	:= .F.
Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local oModel     	:= Nil
Local nX			:= 0
Local nJ			:= 0
Local cIdCUA		:= ""
Local cIdCUM		:= ""
Local cMatBio		:= ""	
	
Private oDados   	:= {}
Private lVldModel 	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
	
Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
	
oDados := oXML
	
If nOpc <> 5
	Aadd( aChave, { "C", "C8B_FUNC"		, FGetIdInt( "cpfTrab", "matricula", cCabec + "/ideVinculo/cpfTrab", cCabec + "/ideVinculo/matricula" ), .T. } )
	aAdd( aChave, { "D", "C8B_DTASO"	, cCabec +  "/aso/dtAso", .F. } )
		
	Begin Transaction 
		If FTafVldOpe( "C8B", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA258", cCmpsNoUpd )
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                    
			  ³Carrego array com os campos De/Para de gravacao das informacoes  ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			aRules := TAF258Rul()
			oModel:LoadValue( "MODEL_C8B", "C8B_FILIAL", C8B->C8B_FILIAL )															
	            			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Rodo o aRules para gravar as informacoes³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			For nX := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_C8B", aRules[ nX, 01 ], FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
			Next 
			/* ÚÄÄÄÄÄÄÄÄ¿
			   ³ Exames ³
			   ÀÄÄÄÄÄÄÄÄÙ*/
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/				
		   	If nOpc == 4
				For nJ := 1 to oModel:GetModel( 'MODEL_C9X' ):Length()       
					oModel:GetModel( 'MODEL_C9X' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_C9X' ):DeleteLine() 
				Next nJ
		 	EndIf 
		 	
		 	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Rodo o XML parseado para gravar as novas informacoes no GRID³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		  	nJ := 1
			While oDados:XPathHasNode(cCabec +  "/aso/risco[" + CVALTOCHAR(nJ)+ "]" )			
				oModel:GetModel( 'MODEL_C9X' ):LVALID	:= .T.				
		  		If nOpc == 4 .Or. nJ > 1
					oModel:GetModel( 'MODEL_C9X' ):AddLine()
    	   		EndIf	       
 			    oModel:LoadValue( "MODEL_C9X", "C9X_CODAGE", FTafGetVal(FGetIdInt( "codAgente", "", +;
 			    				cCabec + "/aso/risco[" + CVALTOCHAR(nJ)+ "]/codAgente"),"C", .T., @aIncons, .F. ) )
				nJ++ 
			EndDo		      
			
			/*ÚÄÄÄÄÄÄÄÄÄ¿
			  ³Exames   ³
			  ÀÄÄÄÄÄÄÄÄÄÙ*/
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/				
		   	If nOpc == 4
				For nJ := 1 to oModel:GetModel( 'MODEL_C9W' ):Length()  
					oModel:GetModel( 'MODEL_C9W' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_C9W' ):DeleteLine() 
				Next nJ
		 	EndIf      

			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Rodo o XML parseado para gravar as novas informacoes no GRID³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		  	nJ := 1
			While oDados:XPathHasNode(cCabec +  "/aso/exame[" + CVALTOCHAR(nJ)+ "]" )			
				oModel:GetModel( 'MODEL_C9W' ):LVALID	:= .T.				
				If nOpc == 4 .Or. nJ > 1
					oModel:GetModel( 'MODEL_C9W' ):AddLine()
    			EndIf	       
	   			oModel:LoadValue( "MODEL_C9W", "C9W_DTEXAM"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/dtExame" 	, "D", .F., @aIncons, .F. ) )
 			    oModel:LoadValue( "MODEL_C9W", "C9W_DESEXM"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/descExame"	, "C", .F., @aIncons, .F. ) )
				nJ++ 
			EndDo		 
				      
			//Monitorzação Biológica  
			// Quando se trata de uma alteracao, deleto todas as linhas do Grid				
		   	If nOpc == 4
				For nJ := 1 to oModel:GetModel( 'MODEL_CRP' ):Length()  
					oModel:GetModel( 'MODEL_CRP' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_CRP' ):DeleteLine() 
				Next nJ
		 	EndIf      

			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Rodo o XML parseado para gravar as novas informacoes no GRID³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		  	nJ := 1
			While oDados:XPathHasNode(cCabec +  "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]" )			
				oModel:GetModel( 'MODEL_CRP' ):LVALID	:= .T.				
				If nOpc == 4 .Or. nJ > 1
					oModel:GetModel( 'MODEL_CRP' ):AddLine()
    			EndIf	       
	
		   		cIdCUA	:= FGetIdInt( "codAgenteQuimico", "", cCabec + "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]/codAgenteQuimico")
				cIdCUM	:= FGetIdInt( "codAnalise", "", cCabec + "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]/codAnalise")
				cMatBio:= FTafGetVal( cCabec + "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]/matBiologico" 		, "C", .F., @aIncons, .F. )
		   	
		   		("CUQ")->(DBSetOrder(3))
				If ("CUQ")->(MsSeek(xFilial("CUQ")+ cIdCUA + cMatBio + cIdCUM ))
					oModel:LoadValue( "MODEL_CRP", "CRP_IDMBIO", CUQ->CUQ_ID )
				EndIf
				
		   		oModel:LoadValue( "MODEL_CRP", "CRP_EXPEXC", FTafGetVal( cCabec + "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]/expExcessiva" 		, "C", .F., @aIncons, .F. ) )
	   			oModel:LoadValue( "MODEL_CRP", "CRP_ORDEXA", FTafGetVal( cCabec + "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]/ordemExame" 		, "C", .F., @aIncons, .F. ) )
	   			oModel:LoadValue( "MODEL_CRP", "CRP_INDRES", FTafGetVal( cCabec + "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]/indResultado" 		, "C", .F., @aIncons, .F. ) )
	   			oModel:LoadValue( "MODEL_CRP", "CRP_DINIMO", FTafGetVal( cCabec + "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]/dtIniMonitoracao" 	, "D", .F., @aIncons, .F. ) )
	   			oModel:LoadValue( "MODEL_CRP", "CRP_DFIMMO", FTafGetVal( cCabec + "/aso/monitBiologica/resultMonitoracao[" + CVALTOCHAR(nJ)+ "]/dtFimMonitoracao" 	, "D", .F., @aIncons, .F. ) )
				nJ++ 
				
				cIdCUA	:= ""
				cIdCUM	:= ""
				cMatBio:= ""
			EndDo		 
		
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Efetiva a operacao desejada³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			FWFormCommit( oModel )	 
			lRet := .T.							 			   
			oModel:DeActivate()
	
		EndIf
	End Transaction	
EndIf
Return { lRet, aIncons } 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF258Rul
Regras para gravacao das informacoes do registro S-2280 do E-Social
	
@author Evandro dos Santos Oliveira
@since 18/10/2013
@version 1.0		

@return
aRull  - Regras para a gravacao das informacoes
/*/
//-------------------------------------------------------------------
Function TAF258Rul()

Local aRull   := {}
Local aIncons		:= {}
Local aInfComp	:= {}
Local cCabec 	:= "/eSocial/evtASO"

aAdd( aRull, { "C8B_FUNC"  , FGetIdInt( "cpfTrab", "", cCabec + "/ideVinculo/cpfTrab")   	, "C", .T. } ) //Id.Funcionário
aAdd( aRull, { "C8B_DTASO" , cCabec + "/aso/dtAso"										   		, "D", .F. } ) //Data ASO
aAdd( aRull, { "C8B_TPASO" , cCabec + "/aso/tpAso"						   						, "C", .F. } ) //Tipo da  ASO	  
aAdd( aRull, { "C8B_RESULT", cCabec + "/aso/resultadoAso"										, "C", .F. } ) //Resultado da  ASO	
aAdd( aRull, { "C8B_NISRES", cCabec + "/aso/monitBiologica/respMonitoracao/nisResponsavel"	, "C", .F. } ) //Resultado da  ASO	
aAdd( aRull, { "C8B_CRMRES", cCabec + "/aso/monitBiologica/respMonitoracao/nrCRM"			, "C", .F. } ) //Resultado da  ASO	
aAdd( aRull, { "C8B_CRMUF" , FGetIdInt( "uf", "", +;
								cCabec + "/aso/monitBiologica/respMonitoracao/ufCRM")			, "C", .T. } ) //Resultado da  ASO	
 	
 		
//Preenchendo array com informações que deverão ser gravadas caso não encontre o médico.
Aadd( aInfComp,{'CM7_NRIUF',FGetIdInt( "uf", "", +;
					cCabec + "/aso/medico/crm/ufCRM")}) 
		
Aadd( aInfComp,{'CM7_NOME',;
		FTafGetVal( cCabec + "/aso/medico/nomeMedico",;
		 "C", .F., aIncons, .F.)}) 
		 
Aadd( aInfComp,{'CM7_NRIOC',;
		FTafGetVal( cCabec + "/aso/medico/crm/nrCRM",;
		 "C", .F., aIncons, .F.)}) 
//Fim do preenchimento do array auxiliar.
 	
aAdd( aRull, { "C8B_CODMED"	, FGetIdInt( "nrOC", "", cCabec + "/aso/medico/crm/nrCRM",,,aInfComp)	, "C", .T. } ) //Codigo do Medico	
		
Return(aRull)