#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA255.CH"                  

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA255
Cadastro MVC dos Recursos Recebidos ou Repassados para Clube de Futebol

@author Felipe C. Seolin
@since 28/08/2013
@version 1.0

/*/
//---------------------------------------------------------------------
Function TAFA255()

Local oBrw 		:= FwMBrowse():New()
Local cTitulo		:= ""
Local cMensagem	:= ""

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo	:=  STR0015 // #"Dicionário Incompatível"
	cMensagem	:= TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0016 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription(STR0001) //"Cadastro dos Recursos Recebidos ou Repassados para Clube de Futebol"
	oBrw:SetAlias("C9B")
	oBrw:SetMenuDef("TAFA255")
	oBrw:SetFilterDefault( "C9B_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "C9B_EVENTO == 'I' ", "GREEN", 	STR0008 ) //"Registro Incluído"
	oBrw:AddLegend( "C9B_EVENTO == 'A' ", "YELLOW", 	STR0009 ) //"Registro Alterado"
	oBrw:AddLegend( "C9B_EVENTO == 'E' ", "RED", 		STR0004 ) //"Registro Excluído"

	oBrw:Activate()

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 28/08/2013
@version 1.0

/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF255Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf255Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C9B', 'TAFA255' )" , "3" } )              

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0010 Action 'VIEWDEF.TAFA255' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA255" , , aFuncao)
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@author Felipe C. Seolin
@since 28/08/2013
@version 1.0

/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruC9B := FwFormStruct(1,"C9B")
Local oStruC9G := FwFormStruct(1,"C9G")
Local oStruC9H := FwFormStruct(1,"C9H")
Local oStruC9I := FwFormStruct(1,"C9I")
Local oModel   := MpFormModel():New("TAFA255",,,{|oModel| SaveModel(oModel)})

/*lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9B:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9G:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9H:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruC9I:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Painel Superior³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddFields("MODEL_C9B",/*cOwner*/,oStruC9B)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Painel Inferior - Aba 01³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddGrid("MODEL_C9G","MODEL_C9B",oStruC9G)
oModel:GetModel("MODEL_C9G"):SetUniqueLine({"C9G_CNPJOR","C9G_TPREPO","C9G_DTREPA"})
oModel:GetModel("MODEL_C9G"):SetOptional(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Painel Inferior - Aba 02 - Superior³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddGrid("MODEL_C9H","MODEL_C9B",oStruC9H)
oModel:GetModel("MODEL_C9H"):SetUniqueLine({"C9H_ESTABE"})
oModel:GetModel("MODEL_C9H"):SetOptional(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Painel Inferior - Aba 02 - Inferior³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:AddGrid("MODEL_C9I","MODEL_C9H",oStruC9I)
oModel:GetModel("MODEL_C9I"):SetUniqueLine({"C9I_CNPJAD","C9I_TPREPA","C9I_DTREPA"})
oModel:GetModel("MODEL_C9I"):SetOptional(.T.)

oModel:SetRelation( "MODEL_C9G",{ {"C9G_FILIAL","xFilial('C9G')"}, {"C9G_ID","C9B_ID"}, {"C9G_VERSAO","C9B_VERSAO"} },C9G->(IndexKey(1)) )
oModel:SetRelation( "MODEL_C9H",{ {"C9H_FILIAL","xFilial('C9H')"}, {"C9H_ID","C9B_ID"}, {"C9H_VERSAO","C9B_VERSAO"} },C9H->(IndexKey(1)) )
oModel:SetRelation( "MODEL_C9I",{ {"C9I_FILIAL","xFilial('C9I')"}, {"C9I_ID","C9B_ID"}, {"C9I_VERSAO","C9B_VERSAO"}, {"C9I_ESTABE","C9H_ESTABE"} },C9I->(IndexKey(1)) )

oModel:GetModel("MODEL_C9B"):SetPrimaryKey({"C9B_INDAPU","C9B_PERAPU"})

Return(oModel)

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 28/08/2013
@version 1.0

/*/
//---------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FwLoadModel("TAFA255")
Local oStruC9B := FwFormStruct(2,"C9B")
Local oStruC9G := FwFormStruct(2,"C9G")
Local oStruC9H := FwFormStruct(2,"C9H")
Local oStruC9I := FwFormStruct(2,"C9I")
Local oView    := FwFormView():New()

oView:SetModel(oModel)

oView:AddField("VIEW_C9B",oStruC9B,"MODEL_C9B")
oView:AddGrid("VIEW_C9G",oStruC9G,"MODEL_C9G")
oView:AddGrid("VIEW_C9H",oStruC9H,"MODEL_C9H")
oView:AddGrid("VIEW_C9I",oStruC9I,"MODEL_C9I")

oView:CreateHorizontalBox("FIELDSC9B",30)
oView:CreateHorizontalBox("PANFOLDER1",70)

oView:CreateFolder("FOLDER1","PANFOLDER1")

oView:AddSheet("FOLDER1","ABA01",STR0002) //"Informacoes de Recursos Recebidos"
oView:CreateHorizontalBox("GRIDC9G",100,,,"FOLDER1","ABA01")

oView:AddSheet("FOLDER1","ABA02",STR0003) //"Informacoes de Recursos Repassados"
oView:CreateHorizontalBox("GRIDC9H",40,,,"FOLDER1","ABA02")
oView:CreateHorizontalBox("GRIDC9I",60,,,"FOLDER1","ABA02")

oView:SetOwnerView("VIEW_C9B","FIELDSC9B")
oView:SetOwnerView("VIEW_C9G","GRIDC9G")
oView:SetOwnerView("VIEW_C9H","GRIDC9H")
oView:SetOwnerView("VIEW_C9I","GRIDC9I")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC9B, 'C9B')
EndIf

Return(oView)

//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF255Grv    
Funcao de gravacao para atender o registro S-1370

@parametros:                
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oXML -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Anderson Costa
@since 22/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF255Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cInfEvento	:= "/eSocial/evtFpAssocDesportiva"
Local cCmpsNoUpd	:= "|C9B_FILIAL|C9B_ID|C9B_VERSAO|C9B_VERANT|C9B_PROTUL|C9B_PROTPN|C9B_EVENTO|C9B_STATUS|C9B_ATIVO|"
Local lRet			:= .F. 			
Local aIncons		:= {} 			
Local aRules		:= {} 
Local aChave		:= {}  
Local oModel		:= Nil
Local nlI			:= 0  
Local nC9G 		:= 0
Local nC9H 		:= 0
Local nC9I 		:= 0
Local cC9GPath 	:= ""
Local cC9HPath 	:= ""
Local cC9IPath 	:= ""
Local cEnter		:= Chr(13) + Chr(10)
Local cMensagem  	:= ""
Local nGetId 		:= 0
Local nJ 			:= 0
  
Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout  := ""
Default nOpc     := 1 			
Default cFilEv   := ""			
Default oXML     := Nil


// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0015 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	oDados := oXML
	
	Aadd( aChave, { "C", "C9B_INDAPU", cInfEvento + "/ideEvento/indApuracao", .F. } )
	Aadd( aChave, { "C", "C9B_PERAPU", cInfEvento + "/ideEvento/perApuracao", .F. } )
	
	Begin Transaction											
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'C9B', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA255', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF255Rul()								                
	        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
			   	oModel:LoadValue( "MODEL_C9B", "C9B_FILIAL", C9B->C9B_FILIAL )
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_C9B", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
				Next			        							
	
				// C9G
				nC9G := 1
				cC9GPath := cInfEvento + "/infoRecursoRecebido/recursosRecebidos[" + AllTrim(Str(nC9G)) + "]"
	
				If nOpc == 4 .And. oDados:XPathHasNode( cC9GPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_C9G' ):Length()
						oModel:GetModel( 'MODEL_C9G' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_C9G' ):DeleteLine()
					Next nJ
				EndIf 
	
				While oDados:XPathHasNode( cC9GPath  )
	
					If nOpc == 4 .Or. nC9G > 1
						// Informa que a linha está para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_C9G" ):LVALID := .T.
	
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_C9G" ):AddLine()
					EndIf
	
					oModel:LoadValue( "MODEL_C9G", "C9G_CNPJOR", FTafGetVal( cC9GPath + "/cnpjEmpOrigemRecurso", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_C9G", "C9G_TPREPO", FTafGetVal( cC9GPath + "/tpRepasse", "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_C9G", "C9G_DTREPA", FTafGetVal( cC9GPath + "/dtRepasse", "D", .F., @aIncons, .T. ) ) 
					oModel:LoadValue( "MODEL_C9G", "C9G_VLRET", FTafGetVal( cC9GPath + "/vlrRetencao", "N", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_C9G", "C9G_VLREPA", FTafGetVal( cC9GPath + "/vlrRepasse", "N", .F., @aIncons, .T. ) )
	
					nC9G++
					cC9GPath := cInfEvento + "/infoRecursoRecebido/recursosRecebidos[" + AllTrim(Str(nC9G)) + "]"
				EndDo // Fim - C9G
	
				// C9H
				nC9H := 1
				cC9HPath := cInfEvento + "/infoRecursoRepassado/ideEstabelecimento[" + AllTrim(Str(nC9H)) + "]"
	
				If nOpc == 4 .And. oDados:XPathHasNode( cC9HPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_C9H' ):Length()
						oModel:GetModel( 'MODEL_C9H' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_C9H' ):DeleteLine()
					Next nJ
				EndIf 
	
				While oDados:XPathHasNode( cC9HPath )
					
					If nOpc == 4 .Or. nC9H > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_C9H" ):LVALID := .T. 
	
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_C9H" ):AddLine()
					EndIf
	
					nGetId := FGetIdInt( "tpEstabelecimento", "", cC9HPath + "/tpInscricao", cC9HPath + "/nrInscricao" )
					
					// Grava dados no model
	            	oModel:LoadValue( "MODEL_C9H", "C9H_ESTABE", FTafGetVal( nGetId, "C", .T., @aIncons, .T. ) )
	            	oModel:LoadValue( "MODEL_C9H", "C9H_VTOTRE", FTafGetVal( cC9HPath + "/vlrTotalRepasses", "N", .F., @aIncons, .T. ) )
	
					// C9I
					nC9I := 1
					cC9IPath := cC9HPath + "/recursosRepassados[" + AllTrim(Str(nC9I)) + "]"
	
					If nOpc == 4 .And. oDados:XPathHasNode( cC9IPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_C9I' ):Length()
							oModel:GetModel( 'MODEL_C9I' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_C9I' ):DeleteLine()
						Next nJ
					EndIf 
	
					While oDados:XPathHasNode( cC9IPath  )
		
						If nOpc == 4 .Or. nC9I > 1
						
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_C9I" ):LVALID := .T.
							 
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_C9I" ):AddLine()
						EndIf
	
	            		oModel:LoadValue( "MODEL_C9I", "C9I_CNPJAD", FTafGetVal( cC9IPath + "/cnpjAssocDesportiva", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_C9I", "C9I_TPREPA", FTafGetVal( cC9IPath + "/tpRepasse", "C", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_C9I", "C9I_DTREPA", FTafGetVal( cC9IPath + "/dtRepasse", "D", .F., @aIncons, .T. ) ) 
	            		oModel:LoadValue( "MODEL_C9I", "C9I_VLRET", FTafGetVal( cC9IPath + "/vlrRetencao", "N", .F., @aIncons, .T. ) )
	            		oModel:LoadValue( "MODEL_C9I", "C9I_VLREPA", FTafGetVal( cC9IPath + "/vlrRepasse", "N", .F., @aIncons, .T. ) )
						
						nC9I++
						cC9IPath := cC9HPath + "/recursosRepassados[" + AllTrim(Str(nC9I)) + "]" 
					EndDo // Fim - C9I
	
					nC9H++
					cC9HPath := cInfEvento + "/infoRecursoRepassado/ideEstabelecimento[" + AllTrim(Str(nC9H)) + "]"
				EndDo // Fim - C9H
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
/*/{Protheus.doc} TAF255Rul           

Regras para gravacao das informacoes do registro S-1370 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes

@author Anderson Costa
@since 22/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF255Rul()
                                 
Local aRull := {}
Local cInfEvento := "/eSocial/evtFpAssocDesportiva"

Aadd( aRull, { "C9B_INDAPU", cInfEvento + "/ideEvento/indApuracao", "C", .F. } ) //indApuracao
Aadd( aRull, { "C9B_PERAPU", cInfEvento + "/ideEvento/perApuracao", "C", .F. } ) //perApuracao
	                      
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Anderson Costa
@since 22/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento    := ""
Local cChvRegAnt := ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0

Local nC9H := 0
Local nC9G := 0
Local nC9I, nC9IAdd := 0
   
Local aGravaC9B := {}
Local aGravaC9G := {}
Local aGravaC9H := {}
Local aGravaC9I := {}

Local oModelC9B  := Nil
Local oModelC9G  := Nil
Local oModelC9H  := Nil
Local oModelC9I  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_C9B', 'C9B_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C9B->( DbSetOrder( 4 ) )
	    If C9B->( MsSeek( xFilial( 'C9B' ) + C9B_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If C9B->C9B_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
				
	             	Aviso( STR0011, STR0012+CRLF+CRLF+STR0013, { STR0014 } )
	
				Else
		         
					oModelC9B := oModel:GetModel( 'MODEL_C9B' )     
					oModelC9G := oModel:GetModel( 'MODEL_C9G' )     
					oModelC9H := oModel:GetModel( 'MODEL_C9H' )     
					oModelC9I := oModel:GetModel( 'MODEL_C9I' )     
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelC9B:GetValue( "C9B_VERSAO" )				
					cProtocolo := oModelC9B:GetValue( "C9B_PROTUL" )
					cEvento    := oModelC9B:GetValue( "C9B_EVENTO" )				
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelC9B:aDataModel[ nlI ] )			
							Aadd( aGravaC9B, { oModelC9B:aDataModel[ nlI, nlY, 1 ], oModelC9B:aDataModel[ nlI, nlY, 2 ] } )									
						Next
					Next	       						
					
					For nC9G := 1 To oModel:GetModel( 'MODEL_C9G' ):Length() 
						oModel:GetModel( 'MODEL_C9G' ):GoLine(nC9G)
						
						If !oModel:GetModel( 'MODEL_C9G' ):IsDeleted()
							aAdd (aGravaC9G ,{oModelC9G:GetValue("C9G_CNPJOR"),;		
												oModelC9G:GetValue("C9G_TPREPO"),;		
												oModelC9G:GetValue("C9G_DTREPA"),;		
												oModelC9G:GetValue("C9G_VLRET"),;
												oModelC9G:GetValue("C9G_VLREPA")} )
						EndIf
					Next
		
					For nC9H := 1 To oModel:GetModel( 'MODEL_C9H' ):Length()
						oModel:GetModel( 'MODEL_C9H' ):Goline(nC9H) 
		
						If !oModel:GetModel( 'MODEL_C9H' ):IsDeleted()
							aAdd (aGravaC9H ,{oModelC9H:GetValue("C9H_ESTABE"),;
												oModelC9H:GetValue("C9H_VTOTRE")} )
			
							For nC9I := 1 To oModel:GetModel( 'MODEL_C9I' ):Length()
								oModel:GetModel( 'MODEL_C9I' ):GoLine(nC9I) 
								
								If !oModel:GetModel( 'MODEL_C9I' ):IsDeleted()
									aAdd (aGravaC9I ,{oModelC9H:GetValue("C9H_ESTABE"),;
										                oModelC9I:GetValue("C9I_CNPJAD"),;		
														oModelC9I:GetValue("C9I_TPREPA"),;		
														oModelC9I:GetValue("C9I_DTREPA"),;		
														oModelC9I:GetValue("C9I_VLRET"),;
														oModelC9I:GetValue("C9I_VLREPA")} )
								EndIf
							Next // Fim - C9I
						EndIf
					Next // Fim - C9H
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³ 
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'C9B', '2' )   
					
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
					For nlI := 1 To Len( aGravaC9B )	
						oModel:LoadValue( 'MODEL_C9B', aGravaC9B[ nlI, 1 ], aGravaC9B[ nlI, 2 ] )
					Next        
					
					For nC9G := 1 To Len( aGravaC9G )
						If nC9G > 1
							oModel:GetModel( 'MODEL_C9G' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9G", "C9G_CNPJOR", aGravaC9G[nC9G][1] )
						oModel:LoadValue( "MODEL_C9G", "C9G_TPREPO", aGravaC9G[nC9G][2] )
						oModel:LoadValue( "MODEL_C9G", "C9G_DTREPA", aGravaC9G[nC9G][3] )
						oModel:LoadValue( "MODEL_C9G", "C9G_VLRET", aGravaC9G[nC9G][4] )
						oModel:LoadValue( "MODEL_C9G", "C9G_VLREPA", aGravaC9G[nC9G][5] ) 
					
		            Next		
					     
					For nC9H := 1 To Len( aGravaC9H )
						oModel:GetModel( 'MODEL_C9H' ):LVALID	:= .T.
		
						If nC9H > 1
							oModel:GetModel( 'MODEL_C9H' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9H", "C9H_ESTABE", aGravaC9H[nC9H][1] )
						oModel:LoadValue( "MODEL_C9H", "C9H_VTOTRE", aGravaC9H[nC9H][2] )
		
						nC9IAdd := 1
						For nC9I := 1 To Len( aGravaC9I )
							
							// Grava apenas o C9I pertencente ao C9H
							If aGravaC9I[nC9I][1] == aGravaC9H[nC9H][1]
								oModel:GetModel( 'MODEL_C9I' ):LVALID	:= .T.
		
								If nC9IAdd > 1
									oModel:GetModel( 'MODEL_C9I' ):AddLine()
								EndIf
								oModel:LoadValue( "MODEL_C9I", "C9I_CNPJAD", aGravaC9I[nC9I][2] )
								oModel:LoadValue( "MODEL_C9I", "C9I_TPREPA", aGravaC9I[nC9I][3] )
								oModel:LoadValue( "MODEL_C9I", "C9I_DTREPA", aGravaC9I[nC9I][4] )
								oModel:LoadValue( "MODEL_C9I", "C9I_VLRET", aGravaC9I[nC9I][5] )
								oModel:LoadValue( "MODEL_C9I", "C9I_VLREPA", aGravaC9I[nC9I][6] )
		
								nC9IAdd++
							EndIf
			            Next // Fim - C9I
						
					Next // Fim - C9H
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()		 
					                                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_C9B', 'C9B_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_C9B', 'C9B_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_C9B', 'C9B_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_C9B', 'C9B_PROTUL', "" )									          				
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_C9B', 'C9B_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_C9B', 'C9B_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_C9B', 'C9B_EVENTO', "A" )
						EndIf                                               		                    
					EndIf    
					FwFormCommit( oModel )
				EndIf	
			Else 
						        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda eu gravo sua³
				//³chave                                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := C9B->( C9B_ID + C9B_VERANT )            
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status     ³
				//³'Excluido' deve-se perguntar ao usuario se ele realmente deseja³
				//³realizar a inclusao.                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C9B->C9B_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0004, STR0005, { STR0006, STR0007 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
		                	cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_C9B", "C9B_EVENTO", "A" )
					EndIf
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )                  
													
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsave por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( 'C9B', " " )											
					FwFormCommit( oModel )				    
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
										
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³...de um registro com status de alterado/excluido³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If C9B->C9B_EVENTO == "A" .Or. C9B->C9B_EVENTO == "E"
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Funcao para setar o registro anterior como Ativo³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							TAFRastro( 'C9B', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf 
		EndIf				
	EndIf      
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF255Xml
Funcao de geracao do XML para atender o registro S-1370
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
Function TAF255Xml(cAlias,nRecno,nOpc,lJob)

Local cXml     := ""
Local cLayout  := "1370"
Local cReg     := "FpAssocDesportiva"
Local cInfEvt  := ""
Local cIndRet  := ""
Local cNrRec  := ""
Local cIndApu  := ""
Local cPerApu  := "" 
Local cC9GChvWhile := ""
Local cC9HChvWhile := ""
Local cC9IChvWhile := ""

Default lJob   := .F.

cInfEvt := C9B->C9B_VERSAO

If C9B->C9B_EVENTO == "A"
	cIndRet := "2"
	cNrRec := C9B->C9B_PROTPN
Else
	cIndRet := "1"
EndIf

If C9B->C9B_INDAPU == '1'	 
	cIndApu := C9B->C9B_INDAPU 
	cPerApu := C9B->C9B_PERAPU
ElseIf C9B->C9B_INDAPU == '2'	
	cIndApu := C9B->C9B_INDAPU  
	cPerApu := Substr(C9B->C9B_PERAPU,3,4)
Endif

/*** Inicio C9G - <recursosRecebidos> ***/
C9G->(DBSetOrder(1))
If C9G->(msSeek(xFilial("C9G")+C9B->C9B_ID+C9B->C9B_VERSAO))

cXml +=			"<infoRecursoRecebido>"

cC9GChvWhile := C9B->C9B_ID+C9B->C9B_VERSAO

Do While !("C9G")->(Eof ()) .And. cC9GChvWhile == C9G->C9G_ID+C9G->C9G_VERSAO

cXml +=						"<recursosRecebidos>"
cXml +=							xTafTag("cnpjEmpOrigemRecurso",C9G->C9G_CNPJOR)
cXml +=							xTafTag("tpRepasse",C9G->C9G_TPREPO)
cXml +=							xTafTag("dtRepasse",C9G->C9G_DTREPA)
cXml +=							xTafTag("vlrRepasse",C9G->C9G_VLREPA,PesqPict("C9G","C9G_VLREPA"))
cXml +=							xTafTag("vlrRetencao",C9G->C9G_VLRET,PesqPict("C9G","C9G_VLRET"))
cXml +=						"</recursosRecebidos>"

C9G->(dbSkip())
EndDo

cXml +=			"</infoRecursoRecebido>"

EndIf

/*** Final C9G - </recursosRecebidos> ***/

/*** Inicio C9H - <ideEstabelecimento> ***/
C9H->(DBSetOrder(1))
If C9H->(msSeek(xFilial("C9H")+C9B->C9B_ID+C9B->C9B_VERSAO))

cXml +=			"<infoRecursoRepassado>"

cC9HChvWhile := C9B->C9B_ID+C9B->C9B_VERSAO

Do While !("C9H")->(Eof ()) .And. cC9HChvWhile == C9H->C9H_ID+C9H->C9H_VERSAO

cXml +=				"<ideEstabelecimento>"
cXml +=					xTafTag("tpInscricao",Posicione("C92",1,xFilial("C92") + C9H->C9H_ESTABE,"C92_TPINSC"))
cXml +=					xTafTag("nrInscricao",Posicione("C92",1,xFilial("C92") + C9H->C9H_ESTABE,"C92_NRINSC"))
cXml +=					xTafTag("vlrTotalRepasses",C9H->C9H_VTOTRE,PesqPict("C9H","C9H_VTOTRE"))

/*** Inicio C9I - <recursosRepassados> ***/
C9I->(DBSetOrder(1))
If C9I->(msSeek(xFilial("C9I")+C9H->C9H_ID+C9H->C9H_VERSAO+C9H->C9H_ESTABE))

cC9IChvWhile := C9H->C9H_ID+C9H->C9H_VERSAO+C9H->C9H_ESTABE

Do While !("C9I")->(Eof ()) .And. cC9IChvWhile == C9I->C9I_ID+C9I->C9I_VERSAO+C9I->C9I_ESTABE

cXml +=					"<recursosRepassados>"
cXml +=						xTafTag("cnpjAssocDesportiva",C9I->C9I_CNPJAD)
cXml +=						xTafTag("tpRepasse",C9I->C9I_TPREPA)
cXml +=						xTafTag("dtRepasse",C9I->C9I_DTREPA)
cXml +=						xTafTag("vlrRepasse",C9I->C9I_VLREPA,PesqPict("C9I","C9I_VLREPA"))
cXml +=						xTafTag("vlrRetencao",C9I->C9I_VLRET,PesqPict("C9I","C9I_VLRET"))
cXml +=					"</recursosRepassados>"

C9I->(dbSkip())
EndDo

EndIf
/*** Final C9I - </recursosRepassados> ***/

cXml +=				"</ideEstabelecimento>"

C9H->(dbSkip())
EndDo

cXml +=			"</infoRecursoRepassado>"

EndIf

/*** Final C9H - </ideEstabelecimento> ***/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C9B",cLayout,cReg,{cIndApu,cPerApu})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf255Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 22/10/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf255Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos      := {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro     := {} 
Local cStatus      := ""
Local lValida      := .F.
Local cChave       := ""
Local cC9GChvWhile := ""
Local cC9HChvWhile := ""
Local cC9IChvWhile := ""
Local lPreenchimento := .F.
Local aDadosUtil	:= {} 

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9B->( Recno() )

lValida := ( C9B->C9B_STATUS $ ( " |1" ) )

If lValida
	
	//REGRA_EXISTE_INFO_EMPREGADOR
	If C9B->C9B_INDAPU == "1"	
	    aAdd(aDadosUtil, {xFunDtPer(C9B->C9B_PERAPU), xFunDtPer(C9B->C9B_PERAPU,.T.), C9B->C9B_FILIAL}) 
	    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "C9B" ) 
	EndIf
		
	//REGRA_EVE_FOPAG_EXIGE_ABERTURA
	AADD(aCampos,{"C9B_INDAPU","C9B_PERAPU"}) 
	xVldRegra("C9B","REGRA_EVE_FOPAG_EXIGE_ABERTURA",@aLogErro,aCampos, "C9B") 

	//REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB
	aCampos := {}
	AADD(aCampos,{"S1370"}) 
	xVldRegra("C9B","REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB",@aLogErro,aCampos, "C9B") 

	If Empty(C9B->C9B_INDAPU)
		AADD(aLogErro,{"C9B_INDAPU","000010","C9B", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	ElseIf !(C9B->C9B_INDAPU $ ("1|2"))
		AADD(aLogErro,{"C9B_INDAPU","000006","C9B", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
	EndIf

	//Valida o perApuracao
	If Empty(C9B->C9B_PERAPU)
		AADD(aLogErro,{"C9B_PERAPU","000010","C9B", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If C9B->C9B_INDAPU == "1"
			If Left(C9B->C9B_PERAPU,2) < "01" .Or. Left(C9B->C9B_PERAPU,2) > "12" .Or. Len(AllTrim(C9B->C9B_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"C9B_PERAPU","000318","C9B", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf C9B->C9B_INDAPU == "2"
			If Len(AllTrim(C9B->C9B_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"C9B_PERAPU","000318","C9B", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf
	
	// Fim - C9B
	
	C9G->(DBSetOrder(1))
	If C9G->(msSeek(xFilial("C9G")+C9B->C9B_ID+C9B->C9B_VERSAO))
	
		lPreenchimento := .T.
		
		cC9GChvWhile := C9B->C9B_ID+C9B->C9B_VERSAO
		
		Do While !("C9G")->(Eof ()) .And. cC9GChvWhile == C9G->C9G_ID+C9G->C9G_VERSAO
		
			If Empty(C9G->C9G_CNPJOR)
				AADD(aLogErro,{"C9G_CNPJOR","000010","C9B", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			ElseIf !CGC(C9G->C9G_CNPJOR,,.F.) 
				AADD(aLogErro,{"C9G_CNPJOR","000005","C9B", nRecno }) //STR0005 - "CPF/CNPJ Inconsistente"
			EndIf
		
			If Empty(C9G->C9G_TPREPO)
				AADD(aLogErro,{"C9G_TPREPO","000010","C9B", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
			ElseIf !(C9G->C9G_TPREPO $ ("1|2|3|4|5"))
				AADD(aLogErro,{"C9G_TPREPO","000006","C9B", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
			EndIf
		
			If Empty(C9G->C9G_DTREPA)
				AADD(aLogErro,{"C9G_DTREPA","000009","C9B", nRecno }) //STR0009 = "Data Inconsistente ou Vazia"
			Else
				If C9B->C9B_INDAPU == "1"
					// Verifica mês da data do repasse 
					If !( Alltrim( SubStr( DtoS (C9G->C9G_DTREPA), 5, 2 ) ) == Alltrim( Substr( C9B->C9B_PERAPU, 1, 2 ) ) )
						AADD(aLogErro,{"C9G_DTREPA","000307","C9B", nRecno }) //STR0307 - "O mês/ano deve ser igual ao período de apuração"
					EndIf
		
					// Verifica ano da data do repasse 
					If !( AllTrim( SubStr( DToS(C9G->C9G_DTREPA ), 1, 4 )) == Alltrim( Substr( C9B->C9B_PERAPU, 3 , 4 ) ) )  
						AADD(aLogErro,{"C9G_DTREPA","000307","C9B", nRecno }) //STR0307 - "O mês/ano deve ser igual ao período de apuração"
					EndIf
				ElseIf C9B->C9B_INDAPU == "2"
					// Verifica ano da data do repasse 
					If !(AllTrim(Substr(DToS(C9G->C9G_DTREPA), 1, 4 )) == AllTrim( SubStr( C9B->C9B_PERAPU, 3, 4 ) ) )
						AADD(aLogErro,{"C9G_DTREPA","000307","C9B", nRecno }) //STR0307 - "O mês/ano deve ser igual ao período de apuração"
					EndIf
				EndIf 
			EndIf
		
			If Empty(C9G->C9G_VLREPA) .Or. C9G->C9G_VLREPA == 0
				AADD(aLogErro,{"C9G_VLREPA","000010","C9B", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
			EndIf    
			
			If Empty(C9G->C9G_VLRET) .Or. C9G->C9G_VLRET == 0
				AADD(aLogErro,{"C9G_VLRET","000010","C9B", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			Elseif C9G->C9G_VLRET<> ROUND((C9G->C9G_VLREPA*5)/100,2)
				AADD(aLogErro,{"C9G_VLRET","000371","C9B", nRecno }) //STR0371 - "Deve corresponder a 5% do valor bruto" 
			EndIf
		
			C9G->(dbSkip())
		EndDo
	
	EndIf // Fim - C9G
	
	C9H->(DBSetOrder(1))
	If C9H->(msSeek(xFilial("C9H")+C9B->C9B_ID+C9B->C9B_VERSAO))
	
		lPreenchimento := .T.
		
		cC9HChvWhile := C9B->C9B_ID+C9B->C9B_VERSAO
		
		Do While !("C9H")->(Eof ()) .And. cC9HChvWhile == C9H->C9H_ID+C9H->C9H_VERSAO
		
			aCampos  := {} 
			AADD(aCampos,{"C92_NRINSC",1}) //Valida CNPJ
			If !Empty(C9H->C9H_ESTABE)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := C9H->C9H_ESTABE
				xValRegTab("C92",cChave,1,aCampos,@aLogErro,,{ "C9B", "C9H_ESTABE", nRecno } ) //C9B->C9B_DTINI) - Verificar qual data sera utilizada para validar
			Else
				AADD(aLogErro,{"C9H_ESTABE","000010","C9B", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
			EndIf	
		
			If Empty(C9H->C9H_VTOTRE) .Or. C9H->C9H_VTOTRE == 0
				AADD(aLogErro,{"C9H_VTOTRE","000010","C9B", nRecno  }) //STR0010 - "Campo Inconsistente ou Vazio" 
			EndIf
		
			C9I->(DBSetOrder(1))
			If C9I->(msSeek(xFilial("C9I")+C9H->C9H_ID+C9H->C9H_VERSAO+C9H->C9H_ESTABE))
			
				cC9IChvWhile := C9H->C9H_ID+C9H->C9H_VERSAO+C9H->C9H_ESTABE
				
				Do While !("C9I")->(Eof ()) .And. cC9IChvWhile == C9I->C9I_ID+C9I->C9I_VERSAO+C9I->C9I_ESTABE
				
					If Empty(C9I->C9I_CNPJAD)
						AADD(aLogErro,{"C9I_CNPJOR","000010","C9B", nRecno  }) //STR0010 - "Campo Inconsistente ou Vazio"
					ElseIf !CGC(C9I->C9I_CNPJAD,,.F.) 
						AADD(aLogErro,{"C9I_CNPJAD","000005","C9B", nRecno  }) //STR0005 - "CPF/CNPJ Inconsistente"
					EndIf
				
					If Empty(C9I->C9I_TPREPA)
						AADD(aLogErro,{"C9I_TPREPA","000010","C9B", nRecno  }) //STR0010 - "Campo Inconsistente ou Vazio" 
					ElseIf !(C9I->C9I_TPREPA $ ("1|2|3|4|5"))
						AADD(aLogErro,{"C9I_TPREPA","000006","C9B", nRecno  }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf
				
					If Empty(C9I->C9I_DTREPA)
						AADD(aLogErro,{"C9I_DTREPA","000009","C9B", nRecno  }) //STR0009 = "Data Inconsistente ou Vazia"
					Else
						If C9B->C9B_INDAPU == "1"
							// Verifica mês da data do repasse 
							If !(Padl(Month(C9I->C9I_DTREPA),2,"0") == Substr(C9B->C9B_PERAPU,1,2))
								AADD(aLogErro,{"C9I_DTREPA","000307","C9B", nRecno  }) //STR0307 - "O mês/ano deve ser igual ao período de apuração"
							EndIf
				
							// Verifica ano da data do repasse 
							If !(AllTrim(Str(Year(C9I->C9I_DTREPA))) == Substr(C9B->C9B_PERAPU,3,4))
								AADD(aLogErro,{"C9I_DTREPA","000307","C9B", nRecno  }) //STR0307 - "O mês/ano deve ser igual ao período de apuração"
							EndIf
						ElseIf C9B->C9B_INDAPU == "2"
							// Verifica ano da data do repasse 
							If !(AllTrim(Str(Year(C9I->C9I_DTREPA))) == AllTrim(C9B->C9B_PERAPU))
								AADD(aLogErro,{"C9I_DTREPA","000307","C9B", nRecno  }) //STR0307 - "O mês/ano deve ser igual ao período de apuração"
							EndIf
						EndIf 
					EndIf
				
					If Empty(C9I->C9I_VLREPA) .Or. C9I->C9I_VLREPA == 0
						AADD(aLogErro,{"C9I_VLREPA","000010", "C9B", nRecno  }) //STR0010 - "Campo Inconsistente ou Vazio" 
					EndIf
					
					If Empty(C9I->C9I_VLRET) .Or. C9I->C9I_VLRET == 0
						AADD(aLogErro,{"C9I_VLREPA","000010","C9B", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
					Elseif C9I->C9I_VLRET <> ROUND((C9I->C9I_VLREPA*5)/100,2) 
				   		AADD(aLogErro,{"C9I_VLRET","000371","C9B", nRecno  }) //STR0371 - "Deve corresponder a 5% do valor bruto" 
					Endif
					C9I->(dbSkip())
				EndDo
				
			EndIf // Fim - C9I
			
			C9H->(dbSkip())
		EndDo
	
	EndIf // Fim - C9H

	//REGRA_EVE_FOPAG_ASSOCDESP_VALIDA_PREENCHIMENTO
	If !lPreenchimento
		AADD(aLogErro,{"C9B","000213","C9B",nRecno}) //O evento deve apresentar preenchimento em pelo menos um dos grupos de informação: {infoRecursoRecebido} ou {infoRecurosRepassado}
	EndIf

	//ATUALIZO O STATUS DO REGISTRO³
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C9B",.F.)
		C9B->C9B_STATUS := cStatus
		C9B->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"C9B_ID","000305","C9B",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)