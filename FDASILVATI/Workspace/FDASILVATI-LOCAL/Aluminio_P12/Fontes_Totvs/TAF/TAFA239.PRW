#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA239.CH'      

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA239
Cadastro MVC para atender o registro S-1380 (Informações Complementares Desoneração) do e-Social.   

@author Paulo Sérgio V.B. Santana
@since 20/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA239()

Local	oBrw		:= FWmBrowse():New()                                 
Local	cTitulo	:= ""
Local	cMensagem	:= ""

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0014 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0015 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription( STR0001 ) //Informações Complementares Desoneração 
	oBrw:SetAlias( 'CRR')
	oBrw:SetMenuDef( 'TAFA239' )
	oBrw:SetFilterDefault( "CRR_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CRR_EVENTO == 'I' ", "GREEN"		, STR0006 ) //"Registro Incluído"
	oBrw:AddLegend( "CRR_EVENTO == 'A' ", "YELLOW"	, STR0007 ) //"Registro Alterado"
	oBrw:AddLegend( "CRR_EVENTO == 'E' ", "RED"		, STR0008 ) //"Registro Excluído"
	
	oBrw:Activate()

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Paulo Sérgio V.B. Santana
@since 20/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF239Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf239Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CRR', 'TAFA239' )" , "3" } ) 

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA239' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA239" , , aFuncao)
EndIf

Return( aRotina )      

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model 

@author Paulo Sérgio V.B. Santana
@since 20/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruCRR := FWFormStruct( 1, 'CRR' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New("TAFA239",,,{|oModel| SaveModel(oModel)})

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_CRR', /*cOwner*/, oStruCRR)
oModel:GetModel( 'MODEL_CRR' ):SetPrimaryKey( { 'CRR_FILIAL' , 'CRR_ID', 'CRR_VERSAO' } )

Return oModel             
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View 

@author Paulo Sérgio V.B. Santana
@since 20/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA239' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruCRR	:= FWFormStruct( 2, 'CRR' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_CRR', oStruCRR, 'MODEL_CRR' )
oView:EnableTitleView( 'VIEW_CRR',  STR0001 ) //Receita de Atividades Concomitantes 
oView:CreateHorizontalBox( 'FIELDSCRR', 100 )
oView:SetOwnerView( 'VIEW_CRR', 'FIELDSCRR' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCRR, 'CRR')
EndIf

Return oView        

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Paulo Sérgio V.B. Santana
@since 20/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
                     
Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cChvRegAnt := ""
Local cEvento		:= ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0   
Local aGrava     := {}

Local oModelCRR  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CRR', 'CRR_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
	    	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CRR->( DbSetOrder( 3 ) )
 	    If CRR->( MsSeek( xFilial( 'CRR' ) + CRR_ID + '1' ) ) // Ja esta posicionado no registro correto
	    		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CRR->CRR_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
				   	Aviso( STR0010, STR0011+CRLF+CRLF+STR0012, { STR0013 } )
				Else
		        
					oModelCRR := oModel:GetModel( 'MODEL_CRR' )     
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt	:= oModelCRR:GetValue( "CRR_VERSAO" )				
					cProtocolo	:= oModelCRR:GetValue( "CRR_PROTUL" )				
					cEvento	:= oModelCRR:GetValue( "CRR_EVENTO" )				
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCRR:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelCRR:aDataModel[ nlI, nlY, 1 ], oModelCRR:aDataModel[ nlI, nlY, 2 ] } )
						Next
					Next	       						
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
					For nlI := 1 To Len( aGrava )	
						oModel:LoadValue( 'MODEL_CRR', aGrava[ nlI, 1 ], CRR->&( aGrava[ nlI, 1 ] ) )
					Next                        
					
					FAltRegAnt( 'CRR', '2' )   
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
						oModel:LoadValue( 'MODEL_CRR', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
					oModel:LoadValue( 'MODEL_CRR', 'CRR_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_CRR', 'CRR_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_CRR', 'CRR_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_CRR', 'CRR_PROTUL', "" )									          				
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_CRR', 'CRR_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CRR', 'CRR_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CRR', 'CRR_EVENTO', "A" )
						EndIf                                               		                    
					EndIf    
					FwFormCommit( oModel )
				EndIf
			Else         
				cChvRegAnt := CRR->CRR_ID + CRR->CRR_VERANT             
				If CRR->CRR_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0002, STR0003, { STR0004, STR0005 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
	                		cChvRegAnt := ""
						EndIf			
					Else
	                	oModel:LoadValue( "MODEL_CRR", "CRR_EVENTO", "A" )
					EndIf				
				EndIf
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CRR', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CRR->CRR_EVENTO == "A" .Or. CRR->CRR_EVENTO == "E"
							TAFRastro( 'CRR', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf	 
		EndIf			
	EndIf      
			
End Transaction 

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF239Xml
Funcao de geracao do XML para atender o registro S-1380
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1380

@author Paulo Sérgio V.B. Santana
@since 20/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF239Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout := "1380"
Local cReg		:= "FpInfoDesoneracao"
Local aMensal := {CRR->CRR_INDAPU,CRR->CRR_PERAPU}

cXml +=			"<recExpServicos>"
cXml += 			   		xTafTag("recBrutaExp12m",CRR->CRR_VLREXP,PesqPict("CRR","CRR_VLREXP"))
cXml +=					xTafTag("recBrutaTot12m",CRR->CRR_VLRTOT,PesqPict("CRR","CRR_VLRTOT"))
cXml +=					xTafTag("vlrTribRecBruta",CRR->CRR_VLTRIB,PesqPict("CRR","CRR_VLTRIB"))
cXml +=					xTafTag("qtdMesesAtiv",CRR->CRR_QTDMES,PesqPict("CRR","CRR_QTDMES"))     
cXml +=					xTafTag("percReducaoLei11774",CRR->CRR_VLREDU,PesqPict("CRR","CRR_VLREDU"))
cXml +=			"</recExpServicos>"
cXml +=			"<infoSubstPatronal>"
cXml +=					xTafTag("indSubstPatronal",CRR->CRR_INDSUB,PesqPict("CRR","CRR_INDSUB"))
cXml +=					xTafTag("percAliqPatronal",CRR->CRR_ALIQPA,PesqPict("CRR","CRR_ALIQPA"))  
cXml +=			"</infoSubstPatronal>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CRR", cLayout,cReg, aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF239Grv    
Funcao de gravacao para atender o registro S-1380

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

@author Paulo Sérgio V.B. Santana
@since 14/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF239Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	:= "|CRR_FILIAL|CRR_ID|CRR_VERSAO|CRR_VERANT|CRR_PROTUL|CRR_PROTPN|CRR_EVENTO|CRR_STATUS|CRR_ATIVO|"
Local cCabec		:= "/eSocial/evtFpInfoDesoneracao"
Local lRet			:= .F. 			
Local aIncons		:= {} 			
Local aRules 	   	:= {} 
Local aChave  	:= {} 
Local oModel  	:= Nil 
Local nlI			:= 0  

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
Default nOpc		:= 1 			
Default cFilEv	:= ""			
Default oXML		:= Nil 			


// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0014 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	oDados := oXML
	Aadd( aChave, { "C", "CRR_INDAPU", cCabec + "/ideEvento/indApuracao", .F. } )
	Aadd( aChave, { "C", "CRR_PERAPU", cCabec + "/ideEvento/perApuracao", .F. } )	            
	
	Begin Transaction	
		
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "CRR", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA239", cCmpsNoUpd)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRules := TAF239Rul()
	
				oModel:LoadValue( "MODEL_CRR", "CRR_FILIAL", CUO->CUO_FILIAL )															
		            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
					oModel:LoadValue( "MODEL_CRR", aRules[ nlI , 01 ], FTafGetVal( aRules[ nlI , 02 ], aRules[nlI , 03], aRules[nlI , 04], @aIncons, .F., , aRules[ nlI , 01 ] ) )
				Next			        							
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
/*/{Protheus.doc} TAF239Rul           

Regras para gravacao das informacoes do registro S-1380 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes


@author Paulo V.B. Santana
@since 15/01/2014
@version 1.0

/*/                        	
//-------------------------------------------------------------------

Static Function TAF239Rul( )
                                 
Local aRull     := {}          

				   			  			   			  
//Regras de Inclusao dos campos da tabela de Fechamento                            
Aadd( aRull, { "CRR_INDAPU",  "/eSocial/evtFpInfoDesoneracao/ideEvento/indApuracao", "C", .F. } )  
					
Aadd( aRull, { "CRR_PERAPU",  "/eSocial/evtFpInfoDesoneracao/ideEvento/perApuracao","C", .F. } )

Aadd( aRull, { "CRR_VLREXP", "/eSocial/evtFpInfoDesoneracao/recExpServicos/recBrutaExp12m", "N", .F. } ) 

Aadd( aRull, { "CRR_VLRTOT", "/eSocial/evtFpInfoDesoneracao/recExpServicos/recBrutaTot12m" , "N", .F. } ) 

Aadd( aRull, { "CRR_VLTRIB","/eSocial/evtFpInfoDesoneracao/recExpServicos/vlrTribRecBruta", "N", .F. } ) 

Aadd( aRull, { "CRR_QTDMES", "/eSocial/evtFpInfoDesoneracao/recExpServicos/qtdMesesAtiv" , "N", .F. } ) 

Aadd( aRull, { "CRR_VLREDU", "/eSocial/evtFpInfoDesoneracao/recExpServicos/percReducaoLei11774" , "N", .F. } )    

Aadd( aRull, { "CRR_INDSUB",  "/eSocial/evtFpInfoDesoneracao/infoSubstPatronal/indSubstPatronal", "C", .F. } ) 

Aadd( aRull, { "CRR_ALIQPA",  "/eSocial/evtFpInfoDesoneracao/infoSubstPatronal/percAliqPatronal" , "N", .F. } ) 
					
Return ( aRull )


//-------------------------------------------------------------------
/*/{Protheus.doc} Taf239Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Paulo V.B. Santana
@since 13/01/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf239Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {} 
Local cClastrb  := ""

Default lJob   	 := .F.   

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CRR->( Recno() )
                                  
If (CRR->CRR_STATUS $ (' 1'))       

	//Tag obrigatoria para a geracao do XML
	
	//Valida o perApuracao
	If Empty(CRR->CRR_PERAPU)
		AADD(aLogErro,{"CRR_PERAPU","000010","CRR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If CRR->CRR_INDAPU == "1"
			If Left(CRR->CRR_PERAPU,2) < "01" .Or. Left(CRR->CRR_PERAPU,2) > "12" .Or. Len(AllTrim(CRR->CRR_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"CRR_PERAPU","000318","CRR", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf CRR->CRR_INDAPU == "2"
			If Len(AllTrim(CRR->CRR_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"CRR_PERAPU","000318","CRR", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf
   
	If (CRR->CRR_VLRTOT<CRR->CRR_VLREXP) 
    	AADD(aLogErro,{"CRR_VLRTOT","000359", "CRR",nRecno }) //campo inconsistente ou vazio
	EndIf 
	
   	If (CRR->CRR_VLTRIB>CRR->CRR_VLRTOT)
		aAdd(aLogErro,{"CRR_VLTRIB","000360","CRR",nRecno}) //STR0360 - "Não pode ser superior ao valor informado em {recBrutaTot12m}"
	EndIf   
	
	If CRR->CRR_QTDMES>12 .OR. CRR->CRR_QTDMES<0  
		aAdd(aLogErro,{"CRR_QTDMES","000361","CRR",nRecno}) //STR0361 -"Se preenchido, deve estar entre 1 e 12." 
	EndIf 
	
	If ROUND(CRR->CRR_VLREXP / (CRR->CRR_VLRTOT- CRR->CRR_VLTRIB) * 0.1 *100,4) <>CRR->CRR_VLREDU
   		aAdd(aLogErro,{"CRR_VLREDU","000362","CRR",nRecno}) //STR0362 - "Deve corresponder ao resultado da operação: [recBrutaExp12m / (recBrutaTot12m - vlrTribRecBruta)] x 0,1 x 100" 
	Endif
	
	If Empty(CRR->CRR_INDSUB)
		aAdd(aLogErro,{"CRR_INDSUB","000010","CRR",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"  
	Elseif !(CRR->CRR_INDSUB $ "12") 
		aAdd(aLogErro,{"CRR_INDSUB","000006","CRR",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
	EndIf 
	
	If CRR->CRR_INDSUB=='1' .and. CRR->CRR_ALIQPA<>0           
		aAdd(aLogErro,{"CRR_ALIQPA","000368","CRR",nRecno}) //STR0368 - "Informar ZERO se {indSubstPatronal} = 1. Caso contrário, preencher com o percentual correspondente." 
	EndIf 

	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro)>0	
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CRR",.F.)
	    	CRR->CRR_STATUS := "1" 
	    CRR->( MsUnlock() )    
	Else
		RecLock("CRR",.F.)
	    	CRR->CRR_STATUS := "0" 
	    CRR->( MsUnlock() )        
	EndIf

Else
	AADD(aLogErro,{"CRR_ID","000305", "CRR", nRecno })   
EndIf	

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)     

Static Function IncHelp()
Local cKey  := "PTESTE00"
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}
//Cadastra help de problema
AAdd(aHelpPor,"Cadastro de help de problema no arquivo")
AAdd(aHelpPor,"SIGAHLP.HLP (Arq. de Help do Protheus)")
AAdd(aHelpSpa,"Cadastro de help de problema no arquivo")
AAdd(aHelpSpa,"SIGAHLS.HLS (Arq. de Help do Protheus)")
AAdd(aHelpEng,"Cadastro de help de problema no arquivo")
AAdd(aHelpEng,"SIGAHLE.HLE (Arq. de Help do Protheus)")
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
//Cadastra help de solução
cKey  := "STESTE00"
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
AAdd(aHelpPor,"Cadastro de help de solução no arquivo")
AAdd(aHelpPor,"SIGAHLP.HLP (Arq. de Help do Protheus)")
AAdd(aHelpSpa,"Cadastro de help de solução no arquivo")
AAdd(aHelpSpa,"SIGAHLS.HLS (Arq. de Help do Protheus)")
AAdd(aHelpEng,"Cadastro de help de solução no arquivo")
AAdd(aHelpEng,"SIGAHLE.HLE (Arq. de Help do Protheus)")
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
Help(" ",1,"STESTE00")
Help( ,,"TAFA27501",,, 1, 0 )  

Return