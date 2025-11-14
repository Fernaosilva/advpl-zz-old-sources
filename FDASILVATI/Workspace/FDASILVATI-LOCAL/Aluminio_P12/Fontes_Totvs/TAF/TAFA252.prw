#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA252.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA252
Cadastro de Comercialização da Produção

@author Anderson Costa
@since 29/08/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA252()

Local oBrw 		:= FWmBrowse():New()
Local cTitulo		:= ""
Local cMensagem	:= ""

If !TafVldAmb("2")

	cTitulo :=  STR0014 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0015 }, 3 ) // #"Encerrar"
	
Else
	
	oBrw:SetDescription(STR0001)    //"Cadastro de Comercialização da Produção"
	oBrw:SetAlias( 'C8Q')
	oBrw:SetMenuDef( 'TAFA252' )
	oBrw:SetFilterDefault( "C8Q_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	oBrw:AddLegend( "C8Q_EVENTO == 'I' ", "GREEN"		, STR0016 ) //"Registro Incluído"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
	oBrw:AddLegend( "C8Q_EVENTO == 'A' ", "YELLOW"	, STR0017 ) //"Registro Alterado"
	oBrw:AddLegend( "C8Q_EVENTO == 'E' ", "RED"		, STR0006 ) //"Registro Excluído"      
	oBrw:Activate()

EndIf
	
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 29/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF252Xml" , "1" }, { "" , "TAF252Vld" , "2" },{ "" , "xFunHisAlt( 'C8Q','TAFA252' )", "3" }}   
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA252' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA252" , , aFuncao)
EndIf
	
Return (aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 29/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()   

Local oStruC8Q  :=  FWFormStruct( 1, 'C8Q' )
Local oStruC9C  :=  FWFormStruct( 1, 'C9C' )
Local oStruC9D  :=  FWFormStruct( 1, 'C9D' )
Local oStruC9E  :=  FWFormStruct( 1, 'C9E' )

Local oModel    :=  MPFormModel():New( 'TAFA252' ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_C8Q', /*cOwner*/, oStruC8Q)
oModel:GetModel('MODEL_C8Q'):SetPrimaryKey({'C8Q_FILIAL', 'C8Q_ID', 'C8Q_VERSAO'})

oModel:AddGrid('MODEL_C9C', 'MODEL_C8Q', oStruC9C)
oModel:GetModel('MODEL_C9C'):SetUniqueLine({'C9C_ESTABE'})    

oModel:AddGrid('MODEL_C9D', 'MODEL_C9C', oStruC9D)
oModel:GetModel('MODEL_C9D'):SetUniqueLine({'C9D_INDCOM'})    

oModel:AddGrid('MODEL_C9E', 'MODEL_C9D', oStruC9E)
oModel:GetModel('MODEL_C9E'):SetUniqueLine({'C9E_TPINCA', 'C9E_NRINCA'})    

oModel:SetRelation('MODEL_C9C', {{'C9C_FILIAL' , 'xFilial( "C9C" )'}, {'C9C_ID' , 'C8Q_ID'}, {'C9C_VERSAO' , 'C8Q_VERSAO'}}, C9C->(IndexKey(1)))
oModel:SetRelation('MODEL_C9D', {{'C9D_FILIAL' , 'xFilial( "C9D" )'}, {'C9D_ID' , 'C8Q_ID'}, {'C9D_VERSAO' , 'C8Q_VERSAO'}, {'C9D_ESTABE' , 'C9C_ESTABE'}}, C9D->(IndexKey(1)))
oModel:SetRelation('MODEL_C9E', {{'C9E_FILIAL' , 'xFilial( "C9E" )'}, {'C9E_ID' , 'C8Q_ID'}, {'C9E_VERSAO' , 'C8Q_VERSAO'}, {'C9E_ESTABE' , 'C9C_ESTABE'}, {'C9E_INDCOM' , 'C9D_INDCOM'}}, C9E->(IndexKey(1)))

Return oModel
//-------------------------------------------------------------------      
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 29/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA252' )
Local oStruC8Q := FWFormStruct( 2, 'C8Q' )
Local oStruC9C := FWFormStruct( 2, 'C9C' )
Local oStruC9D := FWFormStruct( 2, 'C9D' )
Local oStruC9E := FWFormStruct( 2, 'C9E' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C8Q', oStruC8Q, 'MODEL_C8Q' )
oView:EnableTitleView( 'VIEW_C8Q', STR0001)     //"Cadastro de Comercialização da Produção"

oView:AddGrid ( 'VIEW_C9C', oStruC9C, 'MODEL_C9C' )
oView:EnableTitleView( 'VIEW_C9C', "Id. Estabelec. Comerc. Prod.")

oView:AddGrid ( 'VIEW_C9D', oStruC9D, 'MODEL_C9D' )
oView:EnableTitleView( 'VIEW_C9D', "Id. Tp. Comerc. Prod.")

oView:AddGrid ( 'VIEW_C9E', oStruC9E, 'MODEL_C9E' )
oView:EnableTitleView( 'VIEW_C9E', "Id. Adquirente da Comercialização da Produção")

oView:CreateHorizontalBox( 'FIELDSC8Q', 25 )          
oView:CreateHorizontalBox( 'GRIDC9C', 25,,,,)
oView:CreateHorizontalBox( 'GRIDC9D', 25,,,,)
oView:CreateHorizontalBox( 'GRIDC9E', 25,,,,)

oView:SetOwnerView( 'VIEW_C8Q', 'FIELDSC8Q' )
oView:SetOwnerView( 'VIEW_C9C', 'GRIDC9C' )
oView:SetOwnerView( 'VIEW_C9D', 'GRIDC9D' )
oView:SetOwnerView( 'VIEW_C9E', 'GRIDC9E' )

xFunRmFStr(oStruC8Q, 'C8Q')

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Anderson Costa
@since 30/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)


	Local nOperation	:= oModel:GetOperation()
	Local cVerAnt    	:= ""  
	Local cProtocolo	:= ""
	Local cVersao    	:= ""    
	Local cEvento	 	:= "" 
	Local cChvRegAnt	:= ""
	Local nX,nY,nI,nW	:= 0
	Local nAddC9D		:= 0
	Local nAddC9E		:= 0
	Local aGrava	 	:= {}
	Local aGravaC9C 	:= {}
	Local aGravaC9D		:= {}
	Local aGravaC9E		:= {}
	Local oModelC8Q 	:= Nil 	
	Local oModelC9C 	:= Nil 
	Local oModelC9D 	:= Nil 
	Local oModelC9E 	:= Nil 
	Local lRetorno	:= .T.
	

Begin Transaction	
	
	If nOperation == MODEL_OPERATION_INSERT 
		oModel:LoadValue( 'MODEL_C8Q', 'C8Q_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )    
	
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C8Q->( DbSetOrder( 3 ) )
	    If C8Q->( MsSeek( xFilial( 'C8Q' ) + C8Q_ID + '1' ) )		
	
			If C8Q->C8Q_STATUS $ ( "2|3|4" )
			
				If nOperation == MODEL_OPERATION_DELETE 
					lRetorno := .F.
				Else
			
					oModelC8Q := oModel:GetModel( 'MODEL_C8Q' )
					oModelC9C := oModel:GetModel( 'MODEL_C9C' ) 
					oModelC9D := oModel:GetModel( 'MODEL_C9D' )
					oModelC9E := oModel:GetModel( 'MODEL_C9E' )   
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt   	:= oModelC8Q:GetValue( "C8Q_VERSAO" )				
					cProtocolo	:= oModelC8Q:GetValue( "C8Q_PROTUL" )
					cEvento	:= oModelC8Q:GetValue( "C8Q_EVENTO" )   
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas    ³
					//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
					//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
					//³ consideradas agora.					                     	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nX := 1 To 1
						For nY := 1 To Len( oModelC8Q:aDataModel[ nX ] )			
							Aadd( aGrava, { oModelC8Q:aDataModel[ nX, nY, 1 ], oModelC8Q:aDataModel[ nX, nY, 2 ] } )									
						Next
					Next  
					
					For nX := 1 To oModel:GetModel( 'MODEL_C9C' ):Length()  
						oModel:GetModel( 'MODEL_C9C' ):GoLine(nX)
						If !oModel:GetModel( 'MODEL_C9C' ):IsDeleted()								
							aAdd (aGravaC9C ,{oModelC9C:GetValue('C9C_ESTABE')} )
							For nW := 1 To oModel:GetModel( 'MODEL_C9D' ):Length() 
								oModel:GetModel( 'MODEL_C9D' ):GoLine(nW)
								If !oModel:GetModel( 'MODEL_C9D' ):IsDeleted()								
									aAdd (aGravaC9D 	,{	oModelC9C:GetValue('C9C_ESTABE');
														,	oModelC9D:GetValue('C9D_INDCOM');
													   	,	oModelC9D:GetValue('C9D_VLTCOM')} )
									For nI := 1 To oModel:GetModel( 'MODEL_C9E' ):Length() 
										oModel:GetModel( 'MODEL_C9E' ):GoLine(nI)
										If !oModel:GetModel( 'MODEL_C9E' ):IsDeleted()								
											aAdd (aGravaC9E 	,{	oModelC9C:GetValue('C9C_ESTABE');
																,	oModelC9D:GetValue('C9D_INDCOM');
																,	oModelC9E:GetValue('C9E_TPINCA');
												              	,	oModelC9E:GetValue('C9E_NRINCA');
												              	,	oModelC9E:GetValue('C9E_VBCPRD');
												              	,	oModelC9E:GetValue('C9E_VRETPR')} )
										EndIf					
									Next nI						   	
								EndIf					
							Next nW		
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
					FAltRegAnt( 'C8Q', '2' ) 
					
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
						oModel:LoadValue( 'MODEL_C8Q', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
					Next        
		
					For nI := 1 To Len( aGravaC9C )
						If nI > 1
							oModel:GetModel( 'MODEL_C9C' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9C", "C9C_ESTABE", aGravaC9C[nI][1] )
						nAddC9D := 1
						For nW := 1 To Len( aGravaC9D )  
							If aGravaC9C[nI][1] == aGravaC9D[nW][1]
								If nAddC9D > 1
									oModel:GetModel( 'MODEL_C9D' ):AddLine()
								EndIf
								oModel:LoadValue( "MODEL_C9D", "C9D_INDCOM", aGravaC9D[nW][2] )
								oModel:LoadValue( "MODEL_C9D", "C9D_VLTCOM", aGravaC9D[nW][3] )
								nAddC9E := 1
								For nY := 1 To Len( aGravaC9E )
									If aGravaC9C[nI][1] == aGravaC9E[nY][1] .And. aGravaC9D[nW][2] == aGravaC9E[nY][2]
										If nAddC9E > 1
											oModel:GetModel( 'MODEL_C9E' ):AddLine()
										EndIf
										oModel:LoadValue( "MODEL_C9E", "C9E_TPINCA", 		aGravaC9E[nY][3] )
										oModel:LoadValue( "MODEL_C9E", "C9E_NRINCA", 		aGravaC9E[nY][4] )		
										oModel:LoadValue( "MODEL_C9E", "C9E_VBCPRD", 		aGravaC9E[nY][5] )
										oModel:LoadValue( "MODEL_C9E", "C9E_VRETPR", 		aGravaC9E[nY][6] )	
										nAddC9E++ 
									EndIf			
								Next nY
								nAddC9D++ 
							EndIf
		            	Next nW	
		            Next nI	
		           
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()	
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_C8Q', 'C8Q_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_C8Q', 'C8Q_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_C8Q', 'C8Q_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_C8Q', 'C8Q_PROTUL', "" )
					
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_C8Q', 'C8Q_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_C8Q', 'C8Q_EVENTO', "A" )
					EndIf		
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_C8Q', 'C8Q_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_C8Q', 'C8Q_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_C8Q', 'C8Q_EVENTO', "A" )
						EndIf			
					EndIf	
						    
					FwFormCommit( oModel ) 
				EndIf
			Else
				cChvRegAnt := C8Q->(C8Q_ID + C8Q_VERANT)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C8Q->C8Q_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( STR0006, STR0007, { STR0008, STR0009 }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excluir" ##"Manter" 		
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_C8Q", "C8Q_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'C8Q', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If C8Q->C8Q_EVENTO == "A" .Or. C8Q->C8Q_EVENTO == "E"
							TAFRastro( 'C8Q', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf		
			EndIf   
		EndIf	
	EndIf 
End Transaction
	
If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
	TAFMsgDel(oModel)
EndIf

Return ( lRetorno )
                          
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF252Xml
@author Evandro dos Santos Oliveira
@since 31/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-1360 
/*/
//-------------------------------------------------------------------
Function TAF252Xml(cAlias,nRecno,nOpc,lJob)

	Local cXml    	:= ""
	Local cLayout 	:= "1360"
	Local cReg    	:= "FpComercProducao" 
	Local aMensal	:= {}
	
	Default lJob 	:= .F.
	Default cAlias 	:= "C8Q"
	Default nRecno	:= 1
	Default nOpc	:= 1
	
	If (cAlias)->&(cAlias + '_INDAPU') == '1'	 
		aAdd(aMensal,(cAlias)->&(cAlias + '_INDAPU')) 
		aAdd(aMensal,(cAlias)->&(cAlias + '_PERAPU'))
	ElseIf (cAlias)->&(cAlias + '_INDAPU') == '2'	
		aAdd(aMensal,(cAlias)->&(cAlias + '_INDAPU'))  
		aAdd(aMensal,Substr((cAlias)->&(cAlias + '_PERAPU'),3,4))
	Endif
	
	dbSelectArea("C9C")  
	C9C->(dbSetOrder(1))
	C9C->(MsSeek(C8Q->C8Q_FILIAL+C8Q->C8Q_ID+C8Q->C8Q_VERSAO)) 
	
	cXml += "<infoComercProducao>" 
	While C9C->(!Eof()) .And. C8Q->C8Q_ID == C9C->C9C_ID .And. C8Q->C8Q_VERSAO == C9C->C9C_VERSAO
		cXml += 	"<ideEstabelecimento>"
		cXml += 		xTafTag("tpInscricao"		,Posicione('C92',1,C9C->C9C_FILIAL+C9C->C9C_ESTABE,'C92_TPINSC'))
		cXml += 		xTafTag("nrInscricao"		,Posicione('C92',1,C9C->C9C_FILIAL+C9C->C9C_ESTABE,'C92_NRINSC'))	 
	
		dbSelectArea("C9D")  
		C9D->(dbSetOrder(1))
		C9D->(MsSeek(C9C->C9C_FILIAL+C9C->C9C_ID+C9C->C9C_VERSAO+C9C->C9C_ESTABE)) 	
	    
		While C9D->(!Eof()) .And. C9C->C9C_ID == C9D->C9D_ID .And. C9C->C9C_VERSAO == C9D->C9D_VERSAO  .And.  C9C->C9C_ESTABE == C9D->C9D_ESTABE 
			cXml += 	"<tipoComercializacao>"  
			cXml += 		xTafTag("indComercializacao"		,C9D->C9D_INDCOM)  
			cXml +=			xTafTag("vlrTotalComercializacao",C9D->C9D_VLTCOM,PesqPict("C9D","C9D_VLTCOM")) 			
			
			dbSelectArea("C9E")  
			C9E->(dbSetOrder(1))
			C9E->(MsSeek(C9D->C9D_FILIAL+C9D->C9D_ID+C9D->C9D_VERSAO+C9D->C9D_ESTABE+C9D->C9D_INDCOM ))
			
			While C9E->(!Eof()) .And. C9D->C9D_ID == C9E->C9E_ID .And. C9D->C9D_VERSAO == C9E->C9E_VERSAO .And. C9D->C9D_ESTABE == C9E->C9E_ESTABE  .And. C9D->C9D_INDCOM == C9E->C9E_INDCOM 
				cXml += 	"<ideAdquirente>"  
				cXml += 		xTafTag("tpInscricao"			,C9E->C9E_TPINCA)   
				cXml += 		xTafTag("nrInscricao"			,C9E->C9E_NRINCA)   	
				cXml +=			xTafTag("vlrComercializacao",C9E->C9E_VBCPRD,PesqPict("C9E","C9E_VBCPRD")) 			
				cXml +=			xTafTag("vlrRetidoProdRural",C9E->C9E_VRETPR,PesqPict("C9E","C9E_VRETPR")) 							
				cXml += 	"</ideAdquirente>"  
				C9E->(dbSkip())
			EndDo	   
				 	
			cXml += 	"</tipoComercializacao>"     
			C9D->(dbSkip())  
		EndDo
		cXml += 	"</ideEstabelecimento>"  
		C9C->(dbSkip())    
	EndDo
	cXml += "</infoComercProducao>" 
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Estrutura do cabecalho³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cXml := xTafCabXml(cXml,cAlias,cLayout,cReg,aMensal)
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Executa gravacao do registro³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !lJob
		xTafGerXml(cXml,cLayout)
	EndIf
	
Return(cXml)  

//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF252Grv
Funcao de gravacao para atender o registro S-1360	
@author Evandro dos Santos Oliveira
@since 01/11/2013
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
Function TAF252Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd 	:= "|C8Q_FILIAL|C8Q_ID|C8Q_VERSAO|C8Q_VERANT|C8Q_PROTUL|C8Q_PROTPN|C8Q_EVENTO|C8Q_STATUS|C8Q_ATIVO|"
Local cCabec     	:= "/eSocial/evtFpComercProducao"
Local lRet       	:= .F.
Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local oModel     	:= Nil
Local nX			:= 0
Local nJ			:= 0 
Local nI 			:= 0
Local cTpInsc		:= ""
Local cNrInsc		:= ""
Local cEnter		 := Chr(13) + Chr(10)
Local cMensagem  	 := ""

Private oDados   	:= {}
Private lVldModel 	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0014 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	
	oDados := oXML
	
	Aadd( aChave, { "C", "C8Q_INDAPU"	, cCabec +  "/ideEvento/indApuracao", .F. } )
	Aadd( aChave, { "C", "C8Q_PERAPU"	, cCabec +  "/ideEvento/perApuracao", .F. } )
	
	Begin Transaction 
		If FTafVldOpe( "C8Q", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA252", cCmpsNoUpd )
		   
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                    
			  ³Carrego array com os campos De/Para de gravacao das informacoes  ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   	  
			Aadd(aRules, {'C8Q_INDAPU'	, cCabec +	"/ideEvento/indApuracao"	, "C"	, .F. } ) 
			Aadd(aRules, {'C8Q_PERAPU'	, cCabec +	"/ideEvento/perApuracao"	, "C"	, .F. } )     
			oModel:LoadValue( "MODEL_C8Q", "C8Q_FILIAL", C8Q->C8Q_FILIAL )															
	            			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Rodo o aRules para gravar as informacoes³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			For nX := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_C8Q", aRules[ nX, 01 ], FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
			Next 
			/* ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   ³ Estabelecimento ³
			   ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/				
		   	If nOpc == 4
				For nJ := 1 to oModel:GetModel( 'MODEL_C9C' ):Length()       
					oModel:GetModel( 'MODEL_C9C' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_C9C' ):DeleteLine() 
				Next nJ
		 	EndIf 
		 	
		 	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Rodo o XML parseado para gravar as novas informacoes no GRID³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		  	nJ := 1     
		  	While oDados:XPathHasNode(cCabec +  "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ) + "]") 					
		  	  	If nOpc == 4 .Or. nJ > 1 
		  	  		oModel:GetModel( 'MODEL_C9C' ):LVALID	:= .T.	
					oModel:GetModel( 'MODEL_C9C' ):AddLine()
	   	   		EndIf	   
	   	   		cTpInsc := FTafGetVal(cCabec + "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tpInscricao"	, "C", .F., @aIncons, .F. )
	   	   		cNrInsc := FTafGetVal(cCabec + "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/nrInscricao"	, "C", .F., @aIncons, .F. )	    
			    oModel:LoadValue( "MODEL_C9C", "C9C_ESTABE"		, FGetIdInt( "tpEstabelecimento"	, "" , cTpInsc,cNrInsc,.F.))       
				    
	 			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Tipo de Comercializacao ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/				
			   	If nOpc == 4
					For nX:= 1 to oModel:GetModel( 'MODEL_C9D' ):Length()  
						oModel:GetModel( 'MODEL_C9D' ):GoLine(nX)
						oModel:GetModel( 'MODEL_C9D' ):DeleteLine() 
					Next nX
			 	EndIf      
	
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³Rodo o XML parseado para gravar as novas informacoes no GRID³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			  	nX := 1
				While oDados:XPathHasNode(cCabec +  "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tipoComercializacao[" + CVALTOCHAR(nX)+ "]" )							
					If nOpc == 4 .Or. nX > 1   
						oModel:GetModel( 'MODEL_C9D' ):LVALID	:= .T.
						oModel:GetModel( 'MODEL_C9D' ):AddLine()
	    			EndIf	       
					oModel:LoadValue( "MODEL_C9D", "C9D_INDCOM"		,FTafGetVal(cCabec + "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tipoComercializacao[" + CVALTOCHAR(nX)+ "]/indComercializacao"			, "C", .F., @aIncons, .F. ))  
					oModel:LoadValue( "MODEL_C9D", "C9D_VLTCOM"		,FTafGetVal(cCabec + "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tipoComercializacao[" + CVALTOCHAR(nX)+ "]/vlrTotalComercializacao"	, "N", .F., @aIncons, .F. ))
			 		    /*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  ³ Adquirente da Comercialização  ³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  ³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/				
			 	   	If nOpc == 4
						For nI := 1 to oModel:GetModel( 'MODEL_C9E' ):Length()  
							oModel:GetModel( 'MODEL_C9E' ):GoLine(nI)
							oModel:GetModel( 'MODEL_C9E' ):DeleteLine() 
						Next nI
				 	EndIf         
		
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  ³Rodo o XML parseado para gravar as novas informacoes no GRID³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			   	  	nI := 1
					While oDados:XPathHasNode(cCabec +  "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tipoComercializacao[" + CVALTOCHAR(nX)+ "]/ideAdquirente[" + CVALTOCHAR(nI)+ "]" )			
						If nOpc == 4 .Or. nI > 1  
							oModel:GetModel( 'MODEL_C9E' ):LVALID	:= .T.
							oModel:GetModel( 'MODEL_C9E' ):AddLine()
		    			EndIf	       
						oModel:LoadValue( "MODEL_C9E","C9E_TPINCA",FTafGetVal(cCabec + "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tipoComercializacao[" + CVALTOCHAR(nX)+ "]/ideAdquirente[" + CVALTOCHAR(nI)+ "]/tpInscricao"		, "C", .F., @aIncons, .F. ))  
						oModel:LoadValue( "MODEL_C9E","C9E_NRINCA",FTafGetVal(cCabec + "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tipoComercializacao[" + CVALTOCHAR(nX)+ "]/ideAdquirente[" + CVALTOCHAR(nI)+ "]/nrInscricao"		, "C", .F., @aIncons, .F. ))
					    oModel:LoadValue( "MODEL_C9E","C9E_VBCPRD",FTafGetVal(cCabec + "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tipoComercializacao[" + CVALTOCHAR(nX)+ "]/ideAdquirente[" + CVALTOCHAR(nI)+ "]/vlrComercializacao"	, "N", .F., @aIncons, .F. ))
						oModel:LoadValue( "MODEL_C9E","C9E_VRETPR",FTafGetVal(cCabec + "/infoComercProducao/ideEstabelecimento[" + CVALTOCHAR(nJ)+ "]/tipoComercializacao[" + CVALTOCHAR(nX)+ "]/ideAdquirente[" + CVALTOCHAR(nI)+ "]/vlrRetidoProdRural"	, "N", .F., @aIncons, .F. ))
						nI++ 
					EndDo  
					nX++ 
				EndDo	
				nJ++ 
	 		EndDo 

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
	
EndIf
	
Return { lRet, aIncons }      

//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF252Vld
@author Evandro dos Santos Oliveira
@since 31/10/2013
@version 1.0

@Param:
lJob - Informa se foi chamado por Job

@return:
.T.
/*/
//-------------------------------------------------------------------
Function TAF252Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {} 
Local cStatus	:= 0   
Local nVlrComr  := 0 
Local cNrInsc   := ''
Local cTpInsc   := ''  
Local nMargem   := 1 
Local lValida  := .F.
Local aCampos	:= {} 
Local aDadosUtil := {}

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8Q->( Recno() )
 
lValida := ( C8Q->C8Q_STATUS $ ( " |1" ) )

If lValida
 	// Regra EXISTE_INFO_EMPREGADOR 	       
	aAdd(aDadosUtil, {CtoD("01/" + Substr(C8Q->C8Q_PERAPU,1,2) + "/" + Substr(C8Q->C8Q_PERAPU,3,4)), ;
		LastDate(CtoD("01/" + Substr(C8Q->C8Q_PERAPU,1,2) + "/" + Substr(C8Q->C8Q_PERAPU,3,4))), C8Q->C8Q_FILIAL}) 
	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "C8Q" )       
	
 	
 	//Valida o perApuracao
	If Empty(C8Q->C8Q_PERAPU)
		AADD(aLogErro,{"C8Q_PERAPU","000010","C8Q", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If C8Q->C8Q_INDAPU == "1"
			If Left(C8Q->C8Q_PERAPU,2) < "01" .Or. Left(C8Q->C8Q_PERAPU,2) > "12" .Or. Len(AllTrim(C8Q->C8Q_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"C8Q_PERAPU","000318","C8Q", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf C8Q->C8Q_INDAPU == "2"
			If Len(AllTrim(C8Q->C8Q_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"C8Q_PERAPU","000318","C8Q", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf	
 	
 	AADD(aCampos,{"C8Q_INDAPU","C8Q_PERAPU"}) 
	xVldRegra("C8Q","REGRA_EVE_FOPAG_EXIGE_ABERTURA",@aLogErro,aCampos, "C8Q") 

	aCampos := {}
	AADD(aCampos,{"S1360"}) 
	xVldRegra("C8Q","REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB",@aLogErro,aCampos, "C8Q" ) 
 
	dbSelectArea("C9C")  
	C9C->(dbSetOrder(1))
	C9C->(MsSeek(C8Q->C8Q_FILIAL+C8Q->C8Q_ID+C8Q->C8Q_VERSAO)) 	
	While C9C->(!Eof()) .And. C8Q->C8Q_ID == C9C->C9C_ID .And. C8Q->C8Q_VERSAO == C9C->C9C_VERSAO 
	   
		cTpInsc   := Posicione('C92',1,C9C->C9C_FILIAL+C9C->C9C_ESTABE,'C92_TPINSC') 	 
		If !(cTpInsc $ '1|2')
	   		aAdd(aLogErro,{'C9C_ESTABE','000006','C8Q', nRecno })		   		//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
		EndIf 
	
		cNrInsc   := Posicione('C92',1,C9C->C9C_FILIAL+C9C->C9C_ESTABE,'C92_NRINSC')
		
		dbSelectArea("C9D")  
		C9D->(dbSetOrder(1))
		C9D->(MsSeek(C9C->C9C_FILIAL+C9C->C9C_ID+C9C->C9C_VERSAO+C9C->C9C_ESTABE)) 
		While C9D->(!Eof()) .And. C9C->C9C_ID == C9D->C9D_ID .And. C9C->C9C_VERSAO == C9D->C9D_VERSAO  .And.  C9C->C9C_ESTABE == C9D->C9D_ESTABE  
				
			If cTpInsc == '1'
				If Len(AllTrim(cNrInsc)) <> 14 .Or. !CGC(AllTrim(cNrInsc), , .F.)
					aAdd(aLogErro,{'C92_NRINSC','000005','C8Q', nRecno }) 		//STR0005 - CPF/CNPJ Inconsistente
				EndIf   
				If !(C9D->C9D_INDCOM $ '1|8|9')
					aAdd(aLogErro,{'C9D_INDCOM','000006','C8Q', nRecno })		//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
				EndIf
			Elseif cTpInsc == '2'  
				If Len(AllTrim(cNrInsc)) <> 11 .Or. !CGC(AllTrim(cNrInsc), , .F.)
					aAdd(aLogErro,{'C9C_ESTABE','000005','C8Q', nRecno })		//STR0005 - CPF/CNPJ Inconsistente
				EndIf  
				If !(C9D->C9D_INDCOM $ '2|3|8|9')
					aAdd(aLogErro,{'C9D_INDCOM','000006','C8Q', nRecno }) 		//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
				EndIf                         	
			EndIf   
			
			If (C9D->C9D_VLTCOM == 0)   
		   		aAdd(aLogErro,{'C9D_VLTCOM','000010','C8Q', nRecno }) 	   		//STR0010 - Campo Inconsistente ou Vazio 
			EndIf 
		
			dbSelectArea("C9E")  
			C9E->(dbSetOrder(1))
			C9E->(MsSeek(C9D->C9D_FILIAL+C9D->C9D_ID+C9D->C9D_VERSAO+C9D->C9D_ESTABE+C9D->C9D_INDCOM ))
			
			While C9E->(!Eof()) .And. C9D->C9D_ID == C9E->C9E_ID .And. C9D->C9D_VERSAO == C9E->C9E_VERSAO .And. C9D->C9D_ESTABE == C9E->C9E_ESTABE  .And. C9D->C9D_INDCOM == C9E->C9E_INDCOM 
   				nVlrComr += C9E_VBCPRD 
   				If C9D->C9D_INDCOM == '8' .And. C9E->C9E_TPINCA <> '1' 
   					aAdd(aLogErro,{'C9E_TPINCA','000006','C8Q', nRecno }) 		//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis
   				EndIf            				
		 	
		   		If cTpInsc == '2' .And. C9E->C9E_VRETPR > C9E->C9E_VBCPRD
		 	   		aAdd(aLogErro,{'C9E_VBCPRD','000331','C8Q', nRecno }) 		//STR0331 - O Vr. Retido Prod. Rural não pode ser superior a Vr Bruto Comercialização quando o numero de inscrição for igual a 2 (CPF)	
		   		EndIf
		   		
		   		//Valida campo de CPF / CNPJ
		   		If AllTrim(C9E->C9E_TPINCA) == '1'
					If Len(AllTrim(C9E->C9E_NRINCA)) <> 14 .Or. !CGC(AllTrim(C9E->C9E_NRINCA), , .F.)
						aAdd(aLogErro,{'C9E_NRINCA','000005','C8Q', nRecno }) 		//STR0005 - CPF/CNPJ Inconsistente
					EndIf 
				Elseif AllTrim(C9E->C9E_TPINCA) == '2'  
					If Len(AllTrim(C9E->C9E_NRINCA)) <> 11 .Or. !CGC(AllTrim(C9E->C9E_NRINCA), , .F.)
						aAdd(aLogErro,{'C9E_NRINCA','000005','C8Q', nRecno })		//STR0005 - CPF/CNPJ Inconsistente
					EndIf  
		   		EndIf    
   		        
				C9E->(dbSkip())
			EndDo	  
			
			If (C9D->C9D_INDCOM $ '3|8') .And. !(C9D->C9D_VLTCOM > (nVlrComr - nMargem) .And. C9D->C9D_VLTCOM < (nVlrComr + nMargem))  
				aAdd(aLogErro,{'C9D_VLTCOM','000332','C8Q', nRecno }) 	   		//STR0332 - Se Ind. de Comercialização for igual a [3,8], o campo Vlr Tot Comercialização deve ser igual a soma dos registros Vr Bruto Comercialização vinculados a ele.
			EndIf 
			nVlrComr := 0  
			C9D->(dbSkip())  
		EndDo
		C9C->(dbSkip())    
	EndDo
	
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	Begin Transaction 
		If RecLock("C8Q",.F.)
			C8Q->C8Q_STATUS := cStatus
			C8Q->(MsUnlock())
		EndIf
	End Transaction 
Else
	AADD(aLogErro,{"C8Q","000305","C8Q",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf
	
//Nao apresento o alert quando utilizo o JOB para validar³
If !lJob
	xValLogEr(aLogErro)
EndIf

Return (aLogErro)