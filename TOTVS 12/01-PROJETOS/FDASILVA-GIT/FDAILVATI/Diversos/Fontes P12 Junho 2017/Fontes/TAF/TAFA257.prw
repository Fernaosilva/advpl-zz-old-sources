#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA257.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA257
Comunicação de Acidente de Trabalho

@author Leandro Prado
@since 05/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA257()

Private   oBrw        :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Comunicação de Acidente de Trabalho"
oBrw:SetAlias( 'CM0')
oBrw:SetMenuDef( 'TAFA257' )
oBrw:SetFilterDefault( "CM0_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "CM0_EVENTO == 'I' ", "GREEN", STR0005 )
oBrw:AddLegend( "CM0_EVENTO == 'A' ", "YELLOW", STR0006 )
oBrw:AddLegend( "CM0_EVENTO == 'E' ", "RED", STR0007 ) 

oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
                                                
Local aFuncao := { { "" , "TAF257Xml" , "1" }, { "" , "Taf257Vld" , "2" } , { "" , "xFunHisAlt( 'CM0' , 'TAFA257' )", "3" } } 
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA257' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA257" , , aFuncao)
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCM0  :=  FWFormStruct( 1, 'CM0' )
Local oStruCM1  :=  FWFormStruct( 1, 'CM1' )
Local oStruCM2  :=  FWFormStruct( 1, 'CM2' )
Local oStruCM3  :=  FWFormStruct( 1, 'CM3' )

Local oModel    :=  MPFormModel():New( 'TAFA257'  ,,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
            
If lVldModel
	oStruCM0:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_CM0', /*cOwner*/, oStruCM0)
oModel:GetModel('MODEL_CM0'):SetPrimaryKey({'CM0_FILIAL', 'CM0_ID', 'CM0_VERSAO'})

oModel:AddGrid('MODEL_CM1', 'MODEL_CM0', oStruCM1)
oModel:GetModel('MODEL_CM1'):SetUniqueLine({'CM1_CODPAR'})    

oModel:AddGrid('MODEL_CM2', 'MODEL_CM0', oStruCM2)
oModel:GetModel('MODEL_CM2'):SetUniqueLine({'CM2_CODAGE'})

oModel:AddGrid('MODEL_CM3', 'MODEL_CM0', oStruCM3)
oModel:GetModel('MODEL_CM3'):SetUniqueLine({'CM3_ITEM'})
oModel:GetModel( 'MODEL_CM3' ):SetOptional( .T. )    

oModel:SetRelation('MODEL_CM1', {{'CM1_FILIAL' , 'xFilial( "CM1" )'}, {'CM1_ID' , 'CM0_ID'}, {'CM1_VERSAO' , 'CM0_VERSAO'}}, CM1->(IndexKey(1)))
oModel:SetRelation('MODEL_CM2', {{'CM2_FILIAL' , 'xFilial( "CM2" )'}, {'CM2_ID' , 'CM0_ID'}, {'CM2_VERSAO' , 'CM0_VERSAO'}}, CM2->(IndexKey(1)))
oModel:SetRelation('MODEL_CM3', {{'CM3_FILIAL' , 'xFilial( "CM3" )'}, {'CM3_ID' , 'CM0_ID'}, {'CM3_VERSAO' , 'CM0_VERSAO'}}, CM3->(IndexKey(1))) 

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA257' )
Local oStruCM0 := FWFormStruct( 2, 'CM0' )
Local oStruCM1 := FWFormStruct( 2, 'CM1' )
Local oStruCM2 := FWFormStruct( 2, 'CM2' )
Local oStruCM3 := FWFormStruct( 2, 'CM3' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CM0', oStruCM0, 'MODEL_CM0' )
oView:EnableTitleView( 'VIEW_CM0', STR0001)     //"Comunicação de Acidente de Trabalho"

oView:AddGrid ( 'VIEW_CM1', oStruCM1, 'MODEL_CM1' )
oView:EnableTitleView( 'VIEW_CM1', STR0002) //"Parte Atingida"

oView:AddGrid ( 'VIEW_CM2', oStruCM2, 'MODEL_CM2' )
oView:EnableTitleView( 'VIEW_CM2', STR0003) //"Agente Causador"

oView:AddGrid ( 'VIEW_CM3', oStruCM3, 'MODEL_CM3' )
oView:EnableTitleView( 'VIEW_CM3', STR0004) //"Testemunha"

// Cria Folder na view
oView:CreateFolder( 'PASTAS' )
oView:AddSheet( 'PASTAS', 'ABA00', STR0001)//'Comunicação de Acidente de Trabalho' 
oView:AddSheet( 'PASTAS', 'ABA01', STR0002)//'Parte Atingida' 
oView:AddSheet( 'PASTAS', 'ABA02', STR0003)//'Agente Causador'
oView:AddSheet( 'PASTAS', 'ABA03', STR0004)//'Testemunhas' 

oView:CreateHorizontalBox( 'FIELDSCM0', 40,,,'PASTAS','ABA00')  
oView:CreateHorizontalBox( 'GRIDCM1', 100,,,'PASTAS','ABA01') 
oView:CreateHorizontalBox( 'GRIDCM2', 100,,,'PASTAS','ABA02') 
oView:CreateHorizontalBox( 'GRIDCM3', 100,,,'PASTAS','ABA03')

oView:SetOwnerView( 'VIEW_CM0', 'FIELDSCM0' )
oView:SetOwnerView( 'VIEW_CM1', 'GRIDCM1' )
oView:SetOwnerView( 'VIEW_CM2', 'GRIDCM2' )
oView:SetOwnerView( 'VIEW_CM3', 'GRIDCM3' ) 

oStruCM3:RemoveField('CM3_ITEM')

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(oStruCM0, 'CM0')//Retira campos de controle da visualização da tela   
EndIf

Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Fabio V. Santana
@Since 08/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cChvRegAnt := ""
Local cEvento	 := ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0   
Local aGrava     := {}
Local aGravaCM1  := {}
Local aGravaCM2  := {}
Local aGravaCM3  := {}

Local oModelCM0  := Nil
Local oModelCM1  := Nil
Local oModelCM2  := Nil
Local oModelCM3  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CM0', 'CM0_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CM0->( DbSetOrder( 5 ) )
	    If CM0->( MsSeek( xFilial( 'CM0' ) + M->CM0_ID + '1' ) )
	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CM0->CM0_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					Aviso( STR0008, STR0009+CRLF+CRLF+STR0010, { STR0011 } )
				Else
							        
					oModelCM0 := oModel:GetModel( 'MODEL_CM0' )     
					oModelCM1 := oModel:GetModel( 'MODEL_CM1' )     
					oModelCM2 := oModel:GetModel( 'MODEL_CM2' )     
					oModelCM3 := oModel:GetModel( 'MODEL_CM3' )     						
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCM0:GetValue( "CM0_VERSAO" )				
					cProtocolo := oModelCM0:GetValue( "CM0_PROTUL" )
					cEvento	   := oModelCM0:GetValue( "CM0_EVENTO" )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCM0:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelCM0:aDataModel[ nlI, nlY, 1 ], oModelCM0:aDataModel[ nlI, nlY, 2 ] } )									
						Next
					Next 
					  																			
		
					For nlI := 1 To oModel:GetModel( 'MODEL_CM1' ):Length() 
						oModel:GetModel( 'MODEL_CM1' ):GoLine(nlI)
		
						If !oModel:GetModel( 'MODEL_CM1' ):IsDeleted()								
							aAdd (aGravaCM1 ,{oModelCM1:GetValue('CM1_CODPAR')} )
						EndIf					
					Next
					
					For nlI := 1 To oModel:GetModel( 'MODEL_CM2' ):Length() 
						oModel:GetModel( 'MODEL_CM2' ):GoLine(nlI)
						
						If !oModel:GetModel( 'MODEL_CM2' ):IsDeleted()								
							aAdd (aGravaCM2 ,{oModelCM2:GetValue('CM2_CODAGE')} )
						EndIf					
					Next			
					                                                         
					For nlI := 1 To oModel:GetModel( 'MODEL_CM3' ):Length() 
						oModel:GetModel( 'MODEL_CM3' ):GoLine(nlI)
						If !oModel:GetModel( 'MODEL_CM3' ):IsDeleted()								
							aAdd (aGravaCM3 ,{oModelCM3:GetValue('CM3_ITEM')	,;
											  oModelCM3:GetValue('CM3_NOMTES')	,;
											  oModelCM3:GetValue('CM3_DESLOG')	,;
											  oModelCM3:GetValue('CM3_NRLOG')	,;
											  oModelCM3:GetValue('CM3_BAIRRO')	,;
											  oModelCM3:GetValue('CM3_UF')		,;
											  oModelCM3:GetValue('CM3_CODMUN')	,;
											  oModelCM3:GetValue('CM3_CEP')		,;
											  oModelCM3:GetValue('CM3_FONE')})     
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
					FAltRegAnt( 'CM0', '2' )
				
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
					For nlI := 1 To Len( aGrava )	
						oModel:LoadValue( 'MODEL_CM0', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
					Next        
		
					For nlI := 1 To Len( aGravaCM1 )
						If nlI > 1
							oModel:GetModel( 'MODEL_CM1' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CM1", "CM1_CODPAR", aGravaCM1[nlI][1] )
		            Next		
					     
					For nlI := 1 To Len( aGravaCM2 )
						If nlI > 1
							oModel:GetModel( 'MODEL_CM2' ):AddLine()
						EndIf					
						oModel:LoadValue( "MODEL_CM2", "CM2_CODAGE", aGravaCM2[nlI][1] )   
					Next
	
					For nlI := 1 To Len( aGravaCM3 )
						If nlI > 1
							oModel:GetModel( 'MODEL_CM3' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CM3", "CM3_ITEM", 		aGravaCM3[nlI][1] )
						oModel:LoadValue( "MODEL_CM3", "CM3_NOMTES", 	aGravaCM3[nlI][2] )
						oModel:LoadValue( "MODEL_CM3", "CM3_DESLOG", 	aGravaCM3[nlI][3] )
						oModel:LoadValue( "MODEL_CM3", "CM3_NRLOG", 	aGravaCM3[nlI][4] )
						oModel:LoadValue( "MODEL_CM3", "CM3_BAIRRO", 	aGravaCM3[nlI][5] )
						oModel:LoadValue( "MODEL_CM3", "CM3_UF", 		aGravaCM3[nlI][6] )
						oModel:LoadValue( "MODEL_CM3", "CM3_CODMUN", 	aGravaCM3[nlI][7] )
						oModel:LoadValue( "MODEL_CM3", "CM3_CEP", 		aGravaCM3[nlI][8] )
						oModel:LoadValue( "MODEL_CM3", "CM3_FONE", 		aGravaCM3[nlI][9] )								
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
					oModel:LoadValue( 'MODEL_CM0', 'CM0_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_CM0', 'CM0_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_CM0', 'CM0_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_CM0', 'CM0_PROTUL', "" )
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_CM0', 'CM0_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CM0', 'CM0_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CM0', 'CM0_EVENTO', "A" )
						EndIf	
					EndIf
					    
					FwFormCommit( oModel )
				EndIf
			Else         
				cChvRegAnt := CM0->(CM0_ID + CM0_VERANT)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CM0->CM0_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	//If Aviso( STR0002, STR0003, { STR0004, STR0005 }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
	                	If Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", { "Excuir", "Manter" }, 1 ) == 2 
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_CM0", "CM0_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CM0', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CM0->CM0_EVENTO == "A" .Or. CM0->CM0_EVENTO == "E"
							TAFRastro( 'CM0', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf 
		EndIf				
	EndIf      
			
End Transaction 

Return ( .T. )
 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF257Xml
Funcao de geracao do XML para atender o registro S-2260
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-2260

@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF257Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "2260"
Local cReg		:= "CAT"
Local cInfEvt 	:= CM0->CM0_VERSAO

If CM0->CM0_EVENTO $ "I|A"	

	C9V->( DbSetOrder( 1 ) )// No caso do Funcionario faço o seek para evitar que sejam efetuados mais de um posicione
	C9V->( MsSeek ( xFilial("C9V")+CM0->CM0_TRABAL) )

	cXml +=		"<ideTrabalhador>"
	cXml +=	 		xTafTag("cpfTrab",C9V->C9V_CPF )
	cXml +=			xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=		"</ideTrabalhador>"
	cXml +=		"<cat>"
	
	cXml +=			xTafTag("dtAcidente",CM0->CM0_DTACID)
	cXml +=			xTafTag("horaAcidente",StrTran(CM0->CM0_HRACID, ":", ""))
	cXml +=			xTafTag("horasTrabAntesAcidente",CM0->CM0_HRTRAB)
	cXml +=			xTafTag("tpAcidente",CM0->CM0_TPACID)
	cXml +=			xTafTag("tpCat",CM0->CM0_TPCAT)
	cXml +=			xTafTag("indCatParcial",CM0->CM0_INDPAR)
		
	cXml +=			xTafTag("indCatObito",xFunTrcSN(CM0->CM0_INDOBI))
	cXml +=			xTafTag("indComunicPolicia",xFunTrcSN(CM0->CM0_COMPOL))
		
	cXml +=			xTafTag("codSitGeradora",POSICIONE("C8L",1, xFilial("C8L")+CM0->CM0_CODSIT ,"C8L_CODIGO") )
			
	cXml +=			"<localAcidente>"
	cXml +=				xTafTag("tpLocal",CM0->CM0_TPLOC)
	cXml +=				xTafTag("descLocal",CM0->CM0_DESLOC)
	cXml +=				xTafTag("descLogradouro",CM0->CM0_DESLOG)
	cXml +=				xTafTag("nrLogradouro",CM0->CM0_NRLOG)
	cXml +=				xTafTag("codMunicipio",POSICIONE("C07",3, xFilial("C07")+CM0->CM0_CODMUN,"C07_CODIGO"))
	cXml +=				xTafTag("uf",POSICIONE("C09",3, xFilial("C09")+CM0->CM0_UF,"C09_UF"))
	cXml +=				xTafTag("cnpjLocalAcidente",CM0->CM0_CNPJLO)
	cXml +=			"</localAcidente>"

	CM1->( DbSetOrder( 1 ) )
	CM1->( MsSeek ( xFilial("CM1")+CM0->CM0_ID+CM0->CM0_VERSAO) )
	While !CM1->(Eof()) .And. CM0->(CM0_ID+CM0_VERSAO) == CM1->(CM1_ID+CM1_VERSAO)
	
		cXml +=			"<parteAtingida>"
		cXml +=				xTafTag("codParteAtingida",POSICIONE("C8I",1, xFilial("C8I")+CM1->CM1_CODPAR,"C8I_CODIGO"))
		cXml +=			"</parteAtingida>"
	
		CM1->(DbSkip())
    EndDo
    
	CM2->( DbSetOrder( 1 ) )
	CM2->( MsSeek ( xFilial("CM2")+CM0->CM0_ID+CM0->CM0_VERSAO) )
	While !CM2->(Eof()) .And. CM0->(CM0_ID+CM0_VERSAO) == CM2->(CM2_ID+CM2_VERSAO)
	
		cXml +=			"<agenteCausador>"
		cXml +=				xTafTag("codAgenteCausador",POSICIONE("C8J",1, xFilial("C8J")+CM2->CM2_CODAGE,"C8J_CODIGO"))
		cXml +=			"</agenteCausador>"
	
		CM2->(DbSkip())
    EndDo

	CM3->( DbSetOrder( 1 ) )
	CM3->( MsSeek ( xFilial("CM3")+CM0->CM0_ID+CM0->CM0_VERSAO) )
	While !CM3->(Eof()) .And. CM0->(CM0_ID+CM0_VERSAO) == CM3->(CM3_ID+CM3_VERSAO)

		cXml +=			"<testemunha>"
		cXml +=				xTafTag("nomeTestemunha",CM3->CM3_NOMTES)
		cXml +=				xTafTag("descLogradouro",CM3->CM3_DESLOG)
		cXml +=				xTafTag("nrLogradouro",CM3->CM3_NRLOG)
		cXml +=				xTafTag("bairro",CM3->CM3_BAIRRO)
		cXml +=				xTafTag("codMunicipio",POSICIONE("C07",3, xFilial("C07")+CM3->CM3_CODMUN,"C07_CODIGO"))
		cXml +=				xTafTag("uf",POSICIONE("C09",3, xFilial("C09")+CM3->CM3_UF,"C09_UF"))
		cXml +=				xTafTag("cep",CM3->CM3_CEP)
		cXml +=				xTafTag("telefone",CM3->CM3_FONE)
		cXml +=			"</testemunha>"
    
		CM3->(DbSkip())
    EndDo

	cXml +=				"<atestado>"
	cXml +=					xTafTag("codCNES",CM0->CM0_CODCNE)
	cXml +=					xTafTag("dtAtendimento",CM0->CM0_DTATEN)
	cXml +=					xTafTag("hrAtendimento",StrTran(CM0->CM0_HRATEN, ":", ""))
	cXml +=					xTafTag("indInternacao",xFunTrcSN(CM0->CM0_INDINT))
	cXml +=					xTafTag("durTratamento",CM0->CM0_DURTRA)
	cXml +=					xTafTag("indAfastamento",xFunTrcSN(CM0->CM0_INDAFA))
	cXml +=					xTafTag("descLesao",CM0->CM0_DESLES)
	cXml +=					xTafTag("diagProvavel",CM0->CM0_DIAPRO)
	cXml +=					xTafTag("codCID",POSICIONE("CMM",1, xFilial("CMM")+CM0->CM0_CODCID,"CMM_CODIGO"))
	cXml +=					xTafTag("observacao",CM0->CM0_OBSERV)

	CM7->( DbSetOrder( 1 ) )// No caso do Medico faço o seek para evitar que sejam efetuados mais de um posicione
	CM7->( MsSeek ( xFilial("CM7")+CM0->CM0_IDPROF) )
	cXml +=		   			"<emitente>"
	cXml +=						xTafTag("nomeEmitente",CM7->CM7_NOME)
	cXml +=						xTafTag("nrOC",CM7->CM7_NRIOC)
	cXml +=				   		xTafTag("ufOC",POSICIONE("C09",3, xFilial("C09")+CM7->CM7_NRIUF,"C09_UF"))
	cXml +=					"</emitente>"
	cXml +=				"</atestado>"
	cXml +=			"<catOrigem>"
	
	cXml +=			xTafTag("dtCatOrigem",CM0->CM0_DTCAT)
//	cXml +=			xTafTag("nrCatOrigem",)
	
	cXml +=		"</catOrigem>"
	cXml +=	"</cat>"	

EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CM0", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml) 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF257Rul           

Regras para gravacao das informacoes do registro S-2260 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF257Rul( )
                                 
Local aRull := {}     
Local aInfComp	:= {} 
Local aIncons	:= {}    

Aadd( aRull, {"CM0_TRABAL", FGetIdInt( "cpfTrab", "", "/eSocial/evtCAT/ideTrabalhador/cpfTrab"), "C", .T. } )   
Aadd( aRull, {"CM0_DTACID","/eSocial/evtCAT/cat/dtAcidente","D", .F.} ) 	
Aadd( aRull, {"CM0_HRACID","/eSocial/evtCAT/cat/horaAcidente","C", .F.} ) 
Aadd( aRull, {"CM0_HRTRAB","/eSocial/evtCAT/cat/horasTrabAntesAcidente","C", .F.} ) 
Aadd( aRull, {"CM0_TPACID","/eSocial/evtCAT/cat/tpAcidente","C", .F.} ) 
Aadd( aRull, {"CM0_TPCAT" ,"/eSocial/evtCAT/cat/tpCat","C", .F.} ) 
Aadd( aRull, {"CM0_INDPAR","/eSocial/evtCAT/cat/indCatParcial","C", .F.} ) 
				
Aadd( aRull, { "CM0_INDOBI", +; 
					xFunTrcSN( TAFExisTag( "/eSocial/evtCAT/cat/indCatObito" ) ,2), "C", .T. } )
					
Aadd( aRull, { "CM0_COMPOL", +; 
					xFunTrcSN( TAFExisTag( "/eSocial/evtCAT/cat/indComunicPolicia" ) ,2), "C", .T. } )

Aadd( aRull,  { "CM0_CODSIT", +;
				 	FGetIdInt( "codSitGeradora", "", +;
    			 	"/eSocial/evtCAT/cat/codSitGeradora" ), "C", .T. } ) 
                                                                           
Aadd( aRull, {"CM0_TPLOC"	,"/eSocial/evtCAT/cat/localAcidente/tpLocal","C", .F.} ) 
Aadd( aRull, {"CM0_DESLOC"	,"/eSocial/evtCAT/cat/localAcidente/descLocal","C", .F.} ) 
Aadd( aRull, {"CM0_DESLOG"	,"/eSocial/evtCAT/cat/localAcidente/descLogradouro","C", .F.} ) 
Aadd( aRull, {"CM0_NRLOG"	,"/eSocial/evtCAT/cat/localAcidente/nrLogradouro","C", .F.} ) 

Aadd( aRull,  { "CM0_UF", +;
				 	FGetIdInt( "uf", "", +;
    			 	"/eSocial/evtCAT/cat/localAcidente/uf" ), "C", .T. } ) 		
   			 	
Aadd( aRull, {"CM0_CODMUN", +; 
					FGetIdInt( "uf", "codMunicipio", +; 
					"/eSocial/evtCAT/cat/localAcidente/uf", +; 
					"/eSocial/evtCAT/cat/localAcidente/codMunicipio"), "C", .T. } )

Aadd( aRull, {"CM0_CNPJLO"	,"/eSocial/evtCAT/cat/localAcidente/cnpjLocalAcidente","C", .F.} )  	
Aadd( aRull, {"CM0_CODCNE"	,"/eSocial/evtCAT/cat/atestado/codCNES","C", .F.} ) 
Aadd( aRull, {"CM0_DTATEN"	,"/eSocial/evtCAT/cat/atestado/dtAtendimento","D", .F.} ) 
Aadd( aRull, {"CM0_HRATEN"	,"/eSocial/evtCAT/cat/atestado/hrAtendimento","C", .F.} ) 
Aadd( aRull, {"CM0_INDINT", +; 
					xFunTrcSN( TAFExisTag( "/eSocial/evtCAT/cat/atestado/indInternacao" ) ,2),"C", .T.} ) 
Aadd( aRull, {"CM0_DURTRA"	,"/eSocial/evtCAT/cat/atestado/durTratamento","C", .F.} ) 
Aadd( aRull, {"CM0_INDAFA", +; 
					xFunTrcSN( TAFExisTag( "/eSocial/evtCAT/cat/atestado/indAfastamento" ) ,2),"C", .T.} ) 
Aadd( aRull, {"CM0_DESLES"	,"/eSocial/evtCAT/cat/atestado/descLesao","C", .F.} ) 
Aadd( aRull, {"CM0_DIAPRO"	,"/eSocial/evtCAT/cat/atestado/diagProvavel","C", .F.} ) 
Aadd( aRull, {"CM0_CODCID"	,FGetIdInt( "codCID", "", "/eSocial/evtCAT/cat/atestado/codCID"),"C", .T.} ) 
Aadd( aRull, {"CM0_OBSERV"	,"/eSocial/evtCAT/cat/atestado/observacao","C", .F.} ) 

 		
//Preenchendo array com informações que deverão ser gravadas caso não encontre o médico.
Aadd( aInfComp,{'CM7_NRIUF',FGetIdInt( "uf", "", +;
					"/eSocial/evtCAT/cat/atestado/emitente/ufOC")}) 
		
Aadd( aInfComp,{'CM7_NOME',;
		FTafGetVal( "/eSocial/evtCAT/cat/atestado/emitente/nomeEmitente",;
		 "C", .F., aIncons, .F.)}) 
		 
Aadd( aInfComp,{'CM7_NRIOC',;
		FTafGetVal( "/eSocial/evtCAT/cat/atestado/emitente/nrOc",;
		 "C", .F., aIncons, .F.)}) 
//Fim do preenchimento do array auxiliar.

Aadd( aRull, {"CM0_IDPROF", FGetIdInt( "nrOC", "", "/eSocial/evtCAT/cat/atestado/emitente/nrOC"), "C", .T. } )   

Aadd( aRull, {"CM0_DTCAT"	,"/eSocial/evtCAT/cat/catOrigem/dtCatOrigem","D", .F.} ) 											
//	Aadd( aRull, {"CM0_NRCAT"	,"/evtCAT/infEvento/cat/nrCatOrigem","C", .F.} ) 											

Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF257Grv    
Funcao de gravacao para atender o registro S-2260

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

@author Fabio V Santana
@since 26/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF257Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd := "|CM0_FILIAL|CM0_ID|CM0_VERSAO|CM0_VERANT|CM0_PROTUL|CM0_PROTPN|CM0_EVENTO|CM0_STATUS|CM0_ATIVO|"

Local nlI       := 0  
Local nJ		:= 0

Local lRet 		:= .F. 			

Local aIncons	:= {} 			
Local aRules    := {} 
Local aChave    := {}

Local oModel  	:= Nil 

Local cCM1Path	:= ""  
Local cCM2Path	:= ""  
Local cCM3Path	:= ""  

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  := {}

Default cLayout := ""
Default nOpc 	:= 1 			
Default cFilEv  := ""			
Default oXML	:= Nil 			

oDados := oXML

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aChave, {"D", "CM0_DTACID","/eSocial/evtCAT/cat/dtAcidente", .F.} ) 	
Aadd( aChave, {"C", "CM0_HRACID","/eSocial/evtCAT/cat/horaAcidente", .F. } )
		
Begin Transaction	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( 'CM0', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA257', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
																
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF257Rul(  )								                
	        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
                
				oModel:LoadValue( "MODEL_CM0", "CM0_FILIAL", CM0->CM0_FILIAL )              
    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CM0", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
				Next 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Parte Atingida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				cCM1Path := oDados:XPathHasNode('/eSocial/evtCAT/cat/parteAtingida[1]')				
				
				If nOpc == 4 .And. cCM1Path
					For nJ := 1 to oModel:GetModel( 'MODEL_CM1' ):Length()
						oModel:GetModel( 'MODEL_CM1' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CM1' ):DeleteLine()
					Next nJ
				EndIf
                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o XML parseado para gravar as novas informacoes no GRID³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nJ := 1
				While oDados:XPathHasNode('/eSocial/evtCAT/cat/parteAtingida[' + CVALTOCHAR(nJ)+ "]" )
										
					oModel:GetModel( 'MODEL_CM1' ):LVALID	:= .T.					
	
					If nOpc == 4 .Or. nJ > 1
						oModel:GetModel( 'MODEL_CM1' ):AddLine()
    				EndIf
			
					oModel:LoadValue( "MODEL_CM1", "CM1_CODPAR", FTafGetVal( FGetIdInt( "codParteAtingida", "", +;
				 	"/eSocial/evtCAT/cat/parteAtingida[" + CVALTOCHAR(nJ) + "]/codParteAtingida  "),"C", .T., @aIncons, .F. ) )
	                 
					nJ++

				EndDo				 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Agente Causador³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cCM2Path := oDados:XPathHasNode('/eSocial/evtCAT/cat/agenteCausador[1]')				
				
				If nOpc == 4 .And. cCM2Path			
					For nJ := 1 to oModel:GetModel( 'MODEL_CM2' ):Length()
						oModel:GetModel( 'MODEL_CM2' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CM2' ):DeleteLine()
					Next nJ
				EndIf				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o XML parseado para gravar as novas informacoes no GRID³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				nJ := 1
				While oDados:XPathHasNode('/eSocial/evtCAT/cat/agenteCausador[' + CVALTOCHAR(nJ)+ "]" )

					oModel:GetModel( 'MODEL_CM2' ):LVALID	:= .T.					
					
					If nOpc == 4 .Or. nJ > 1
						oModel:GetModel( 'MODEL_CM2' ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CM2", "CM2_CODAGE", FTafGetVal( FGetIdInt( "codAgenteCausador", "", +;
				 	"/eSocial/evtCAT/cat/agenteCausador[" + CVALTOCHAR(nJ) + "]/codAgenteCausador  "),"C", .T., @aIncons, .F. ) ) 
	                 
					nJ++

				EndDo	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Testemunhas    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				cCM3Path := oDados:XPathHasNode('/eSocial/evtCAT/cat/testemunha[1]')				
				
				If nOpc == 4 .And. cCM3Path
					For nJ := 1 to oModel:GetModel( 'MODEL_CM3' ):Length()
						oModel:GetModel( 'MODEL_CM3' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CM3' ):DeleteLine()
					Next nJ
				EndIf
											
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o XML parseado para gravar as novas informacoes no GRID³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nJ := 1
				While oDados:XPathHasNode('/eSocial/evtCAT/cat/testemunha[' + CVALTOCHAR(nJ)+ "]" )

					oModel:GetModel( 'MODEL_CM3' ):LVALID	:= .T.

					If nOpc == 4 .Or. nJ > 1
						oModel:GetModel( 'MODEL_CM3' ):AddLine()
					EndIf					
							                        
 					oModel:LoadValue( "MODEL_CM3", "CM3_NOMTES"	, FTafGetVal( "/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/nomeTestemunha", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CM3", "CM3_DESLOG"	, FTafGetVal( "/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/descLogradouro", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CM3", "CM3_BAIRRO"	, FTafGetVal( "/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/bairro", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CM3", "CM3_CEP"	, FTafGetVal( "/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/cep", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CM3", "CM3_NRLOG"	, FTafGetVal( "/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/nrLogradouro", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CM3", "CM3_FONE"	, FTafGetVal( "/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/telefone", "C", .F., @aIncons, .F. ) )						
					
					oModel:LoadValue( "MODEL_CM3", "CM3_UF", FTafGetVal( FGetIdInt( "uf", "", +;
						"/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/uf"),"C", .T., @aIncons, .F. ) )
					 	
					oModel:LoadValue( "MODEL_CM3", "CM3_CODMUN", FTafGetVal( FGetIdInt( "uf", "codMunicipio", +;
						"/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/uf", +;
						"/eSocial/evtCAT/cat/testemunha[" + CVALTOCHAR(nJ) + "]/codMunicipio"),"C", .T., @aIncons, .F. ) )					 	
		                 
					nJ++

				EndDo	
						
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FWFormCommit( oModel )	 
			lRet := .T.							 			   
	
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
      
Return { lRet, aIncons }  

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf257Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Fabio V. Santana
@since 05/09/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf257Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos 	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro	:= {} 
Local cChave 	:= ""
Local cChvWhile := "" 
Local nRecnoCM0	:= 0
Local aDadosUtil  := {}
                 
Default lJob   	:= .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM0->( Recno() ) 
     
If (CM0->CM0_STATUS) $ " 1"

    //REGRA_EXISTE_INFO_EMPREGADOR
    aAdd(aDadosUtil, {CM0->CM0_DTACID, CM0->CM0_DTACID, CM0->CM0_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil,"CM0") 

	If Empty(DTOS(CM0->CM0_DTACID))                                           
		//Data obrigatoria para a geracao do XML
		AADD(aLogErro,{"CM0_DTACID","000009","CM0", nRecno }) 	//STR0009 - "Data Inconsistente ou Vazia" 
	Else
		//REGRA_RETIFICA_DT_ACIDENTE  																						
		//Em caso de retificação do evento de ASO para alterar a {dtAcidente}, verificar a existência de evento subsequente
		//de afastamento em decorrência de acidente de trabalho                                                             		
		//Neste caso somente verifico a data de afastamento se for uma alteracao
		If CM0->CM0_EVENTO == "A"	        
			CM6->(DBSetOrder(2))		
			If CM6->(msSeek(xFilial("CM6")+CM0->CM0_TRABAL))   		
				cChvWhile := CM0->CM0_TRABAL	   			
				Do While !("CM6")->(Eof ()) .And. cChvWhile == CM6->CM6_FUNC
					//Comparo a data do acidente com a data do afastamento.         
					//A data do acidente nao deve ser superior a data de afastamento
					If DTOS(CM0->CM0_DTACID) > DTOS(CM6->CM6_DTAFAS)
						AADD(aLogErro,{"CM6_DTAFAS", "000013", "CM0", nRecno })   										
			       EndIf			        
				Exit
		 		EndDo		 		
			EndIf 			
		EndIf
	EndIf
	
	//A data da CAT anterior nao eh obrigatoria, soh valido se estiver preenchido
	If !Empty(CM0->CM0_DTCAT) 
		If Len(DTOS(CM0->CM0_DTCAT)) < 8
			//aLogErro{Campo invalido,Codigo do erro,Alias,Chave do registro invalido}
			AADD(aLogErro,{"CM0_DTCAT", "000009", "CM0", nRecno }) //STR0009 - "Data Inconsistente ou Vazia"    
		EndIf
	EndIf
	
	//Funcao validadora de campos com conteudo HORA
	If !(xFunVldHor("CM0->CM0_HRACID"))
		AADD(aLogErro,{"CM0_HRACID", "000007", "CM0", nRecno }) //STR0007 - "Hora Inconsistente ou Vazia"   
	EndIf
	
	//Valido as opçoes dos campos tipo COMBO
	If !(CM0->CM0_TPACID $ "123")
		AADD(aLogErro,{"CM0_TPACID", "000006", "CM0", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	
	//Valido as opçoes dos campos tipo COMBO
	If !(CM0->CM0_TPCAT $ "123")
		AADD(aLogErro,{"CM0_TPCAT", "000006", "CM0", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"       
	EndIf
	                                          
	//Valido as opçoes dos campos tipo COMBO
	If !(CM0->CM0_INDPAR $ "12")
		AADD(aLogErro,{"CM0_INDPAR", "000006", "CM0", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"      
	EndIf
	                                          
	//Valido as opçoes dos campos tipo COMBO
	If !(CM0->CM0_INDOBI $ "12")
		AADD(aLogErro,{"CM0_INDOBI", "000006", "CM0", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"       
	EndIf
	 
	//Valido as opçoes dos campos tipo COMBO
	If !(CM0->CM0_COMPOL $ "12")
		AADD(aLogErro,{"CM0_COMPOL", "000006", "CM0", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"       
	EndIf
	
	//Campos nao obrigatorios serao validados somente se nao estiverem vazios
	
	//Valido as opçoes dos campos tipo COMBO
	If !Empty(CM0->CM0_TPLOC)
		If !(CM0->CM0_TPLOC $ "123459")
			AADD(aLogErro,{"CM0_TPLOC", "000006", "CM0", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"      
		EndIf
	EndIf   
	
	//Valido as opçoes dos campos tipo COMBO
	If !Empty(CM0->CM0_INDINT)
		If !(CM0->CM0_INDINT $ "12")
			AADD(aLogErro,{"CM0_INDINT", "000006", "CM0", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"       
		EndIf
	EndIf 
	
	//Valido as opçoes dos campos tipo COMBO
	If !Empty(CM0->CM0_INDAFA)
		If !(CM0->CM0_INDAFA $ "12") 
			AADD(aLogErro,{"CM0_INDAFA", "000006", "CM0", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"      
		EndIf
	EndIf
	
	//Valido o campo de CNPJ, passando o terceiro parametro da funcao CGC como .F.
	//Para que nao seja apresentado o alert de validacao                          
	If !Empty(CM0->CM0_CNPJLO) 
		If !CGC( ( CM0->CM0_CNPJLO),,.F. ) 
			AADD(aLogErro,{"CM0_CNPJLO", "000005", "CM0", nRecno }) //STR0005 - "CPF/CNPJ Inconsistente"    
		EndIf
	EndIf
	
	//Valido o campo do tipo DATA
	If !Empty(CM0->CM0_DTATEN) 
		If Len(DTOS(CM0->CM0_DTATEN)) < 8 
			AADD(aLogErro,{"CM0_DTATEN", "000009", "CM0", nRecno }) //STR0009 - "Data Inconsistente ou Vazia"    
		EndIf
	EndIf    
	
	//Funcao validadora de campos com conteudo HORA
	If !Empty(CM0->CM0_HRATEN) 
		If !(xFunVldHor("CM0->CM0_HRATEN"))
			AADD(aLogErro,{"CM0_HRATEN", "000007", "CM0", nRecno }) //STR0007 - "Hora Inconsistente ou Vazia"    
		EndIf
	EndIF
	
	//REGRA_EXISTE_CAT_ORIGEM  																				 
	//Se informado nrCatOrigem e a dtCatOrigem for posterior ao início da e-Social, o nrCatOrigem informado deve
	//existir no RET e ser relativo ao vínculo.                                                                 
	If !Empty(CM0->CM0_NRCAT) 
		If CM0->(MsSeek(xFilial("CM0")+AllTrim(CM0->CM0_NRCAT)))        

		   	nRecnoCM0 := CM0->(RecNo())
			If nRecnoCM0 <> nRecno
		        If CM0->CM0_STATUS <> "4"         
		   			AADD(aLogErro,{"CM0_NRCAT", "000012", "CM0", nRecno }) 
		        EndIf              		
		 	Else
			 	AADD(aLogErro,{ "CM0_NRCAT", "000341", "CM0", nRecno }) 
		 	EndIf	
		EndIf
	   	CM0->( DbGoTo( nRecno ) )
	EndIf 
	               
	//{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
	aCampos  := {} 
	AADD(aCampos,{"C9V_CPF",1})  	//Valida CPF
	AADD(aCampos,{"C9V_DTNASC",3}) //Valida campo vazio
	AADD(aCampos,{"C9V_NOME",3})   //Valida campo vazio
	AADD(aCampos,{"C9V_NIS",3})   	//Valida campo vazio
	AADD(aCampos,{"C9V_CODCGO",3})	//Valida campo vazio
	AADD(aCampos,{"C9V_CODCAT",3}) //Valida campo vazio
	
	//Chave de busca na tabela FILHO ou Consulta padrao
	cChave := CM0->CM0_TRABAL+"1"
	
	//Funcao responsavel por validar os registros filhos ou 				 	 
	//consulta padrao das respectivas tabelas               				 	  
	//																		 	  
	//			xValRegTab("C9V" - Alias da tabela filho, 			 			  
	//			cChave 			 - Chave de Busca								  
	//			,3 				 - Indice da tabela Filho						  
	//			,aCampos 		 - Array com os campos e opcoes a serem validadas 
	//			,aLogErro 		 - Array de Log de Erros						  
	//			,CM0->CM0_DTACID)- Data do evento 							      			
	xValRegTab("C9V",cChave,2,aCampos,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM0_TRABAL", nRecno } )
	
	If !Empty(CM0->CM0_UF)
		cChave := CM0->CM0_UF
		xValRegTab("C09",cChave,3,,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM0_UF", nRecno } )	
	EndIf 
	 
	If !Empty(CM0->CM0_CODMUN) 
		cChave := CM0->CM0_CODMUN
		xValRegTab("C07",cChave,3,,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM0_CODMUN", nRecno } )	
	EndIf 
	
	If !Empty(CM0->CM0_CODSIT)
		cChave := CM0->CM0_CODSIT
		xValRegTab("C8L",cChave,1,,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM0_CODSIT", nRecno } )	
	EndIf 
	
	If !Empty(CM0->CM0_IDPROF)
		cChave := CM0->CM0_IDPROF
		xValRegTab("CM7",cChave,1,,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM0_IDPROF", nRecno } )	
	EndIf  
	
	//Registros Filhos (GRID)                                                  
	//Posiciono nos registros FILHOS e crio um laco com a chave do registro PAI
	CM1->(DBSetOrder(1))
	If CM1->(msSeek(xFilial("CM1")+CM0->CM0_ID+CM0->CM0_VERSAO))
	
		//Chave do registro PAI                                     
		cChvWhile := CM0->CM0_ID+CM0->CM0_VERSAO
	   
		Do While !("CM1")->(Eof ()) .And. cChvWhile == CM1->CM1_ID+CM1->CM1_VERSAO
			
			cChave := CM1->CM1_CODPAR		
			xValRegTab("C8I",cChave,1,,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM1_CODPAR", nRecno } )	
			
			CM1->(dbSkip())
		EndDo
	
	EndIf 
	  
	//Registros Filhos (GRID)                                                  
	//Posiciono nos registros FILHOS e crio um laco com a chave do registro PAI 
	CM2->(DBSetOrder(1))
	If CM2->(msSeek(xFilial("CM2")+CM0->CM0_ID+CM0->CM0_VERSAO))
	                                     
		//Chave do registro PAI                                     
		cChvWhile := CM0->CM0_ID+CM0->CM0_VERSAO
	   
		Do While !("CM2")->(Eof ()) .And. cChvWhile == CM2->CM2_ID+CM2->CM2_VERSAO
	
			cChave := CM2->CM2_CODAGE			
			xValRegTab("C8J",cChave,1,,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM2_CODAGE", nRecno } )	
			
			CM2->(dbSkip())
		EndDo
	
	EndIf 
	
	//Registros Filhos (GRID)                                                  
	//Posiciono nos registros FILHOS e crio um laco com a chave do registro PAI
	CM3->(DBSetOrder(1))
	If CM3->(msSeek(xFilial("CM3")+CM0->CM0_ID+CM0->CM0_VERSAO))
	
		//Chave do registro PAI                                                                          
		cChvWhile := CM0->CM0_ID+CM0->CM0_VERSAO
	   
		Do While !("CM3")->(Eof ()) .And. cChvWhile == CM3->CM3_ID+CM3->CM3_VERSAO
	
			If !Empty(CM3->CM3_UF)
				cChave := CM3->CM3_UF
				xValRegTab("C09",cChave,3,,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM3_UF", nRecno } )
			EndIf

			If !Empty(CM3->CM3_CODMUN)
				cChave := CM3->CM3_CODMUN
				xValRegTab("C07",cChave,3,,@aLogErro,CM0->CM0_DTACID, { "CM0", "CM3_CODMUN", nRecno } )
			EndIf
			
			CM3->(dbSkip())
		EndDo
	
	EndIf 
	
	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro)>0	
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CM0",.F.)
	    	CM0->CM0_STATUS := "1" 
	    CM0->( MsUnlock() )    
	Else
		RecLock("CM0",.F.)
	    	CM0->CM0_STATUS := "0" 
	    CM0->( MsUnlock() )        
	EndIf 	
Else
	AADD(aLogErro,{"CM0","000305","CM0",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados		
EndIf	

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)