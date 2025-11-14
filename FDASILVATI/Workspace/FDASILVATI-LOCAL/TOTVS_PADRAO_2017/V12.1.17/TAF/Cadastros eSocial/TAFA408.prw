#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA408.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA408
Contratação de Trabalhador Avulso - S-1270

@author Vitor Siqueira
@since 02/02/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA408()

Private	oBrw as object

oBrw	:=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Contratação de Trabalhador Avulso"
oBrw:SetAlias( 'T2A')
oBrw:SetMenuDef( 'TAFA408' )

If FindFunction('TAFSetFilter')
	oBrw:SetFilterDefault(TAFBrwSetFilter("T2A","TAFA408","S-1270"))
Else
	oBrw:SetFilterDefault( "T2A_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
EndIf

TafLegend(2,"T2A",@oBrw)

oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Vitor Siqueira
@since 02/02/2016
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()

Local aRotina as array
Local aFuncao as array

aRotina := {}
aFuncao := {}

Aadd( aFuncao, { "" , "TAF408Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF408Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T2A' )" , "10" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'T2A', 'TAFA408' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'T2A', 'TAFA408' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'T2A', 'S-1270' , 'evtContratAvNP' , 'TAF408Xml' )" , "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA408' OPERATION 2 ACCESS 0
	
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA408", "T2A" )
    EndIf
	
Else
	aRotina	:=	xFunMnuTAF( "TAFA408" , , aFuncao)
EndIf          
                                                           
Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Vitor Siqueira
@since 02/02/2016
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruT2A as object
Local oStruT1Y as object

Local oModel as object

oStruT2A := FWFormStruct( 1, 'T2A' )
oStruT1Y := FWFormStruct( 1, 'T1Y' )

oModel := MPFormModel():New('TAFA408',,,{|oModel| SaveModel(oModel)} )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT2A:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT1Y:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf


oModel:AddFields('MODEL_T2A', /*cOwner*/, oStruT2A)
oModel:GetModel('MODEL_T2A'):SetPrimaryKey({'T2A_FILIAL', 'T2A_ID', 'T2A_VERSAO'})

// INFORMAÇÕES DA REMUNERAÇÃO DO TRABALHADOR
oModel:AddGrid("MODEL_T1Y","MODEL_T2A",oStruT1Y)
oModel:GetModel("MODEL_T1Y"):SetOptional(.T.)
oModel:GetModel("MODEL_T1Y"):SetUniqueLine({"T1Y_ESTABE"})

// RELATIONS 
oModel:SetRelation("MODEL_T1Y", {{"T1Y_FILIAL","xFilial('T1Y')"}, {"T1Y_ID","T2A_ID"}, {"T1Y_VERSAO","T2A_VERSAO"}},T1Y->(IndexKey(1)) )


Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Vitor Siqueira
@since 02/02/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oStruT2Aa 	as object
Local oStruT2Ab 	as object
Local oModel		as object
Local oStruT2A		as object
Local oStruT1Y		as object
Local oView			as object
Local cCmpFil		as char

oStruT2Aa 	:= Nil
oStruT2Ab 	:= Nil
oModel		:= FWLoadModel( 'TAFA408' )
oStruT2A	:= FWFormStruct( 2, 'T2A' )
oStruT1Y	:= FWFormStruct( 2, 'T1Y' )
oView		:= FWFormView():New()
cCmpFil		:= ''

oView:SetModel( oModel )

// Campos do folder Informacoes da Contratação
cCmpFil := 'T2A_ID|T2A_INDAPU|T2A_PERAPU|'
oStruT2Aa := FwFormStruct( 2, 'T2A', {|x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder do número do ultimo protocolo
cCmpFil := 'T2A_PROTUL|
oStruT2Ab := FwFormStruct( 2, 'T2A', {|x| AllTrim( x ) + "|" $ cCmpFil } )

If FindFunction('TafAjustRecibo')
	TafAjustRecibo(oStruT2Ab,"T2A")
EndIf
/*--------------------------------------------------------------------------------------------
									Esrutura da View
---------------------------------------------------------------------------------------------*/
oView:AddField( 'VIEW_T2Aa', oStruT2Aa, 'MODEL_T2A' )
oView:EnableTitleView( 'VIEW_T2Aa', STR0004 ) //Informações da Contratação

oView:AddField( 'VIEW_T2Ab', oStruT2Ab, 'MODEL_T2A' )
If FindFunction('TafNmFolder')	
	oView:EnableTitleView( 'VIEW_T2Ab', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:AddGrid("VIEW_T1Y",oStruT1Y,"MODEL_T1Y")
oView:EnableTitleView("VIEW_T1Y",STR0003) //Remuneração do Trabalhador


/*-----------------------------------------------------------------------------------
								Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 100 )

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0004 )   //"Informações da Folha"

If FindFunction('TafNmFolder')	
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0005 )   //"Protocolo de Transmissão"
EndIf 

oView:CreateHorizontalBox( 'T2Aa',  016,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T1Y' ,  084,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T2Ab',  100,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:SetOwnerView('VIEW_T2Aa', 'T2Aa' )
oView:SetOwnerView('VIEW_T2Ab', 'T2Ab' )
oView:SetOwnerView("VIEW_T1Y","T1Y")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruT2Aa, 'T2A')
EndIf

Return oView
///-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Vitor Henrique Ferreira
@Since 04/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao   	as char
Local cEvento	  	as char

Local nOperation	as numeric
Local nT2A 	   	as numeric
Local nT1Y			as numeric
Local nT1YAdd		as numeric
Local nLE1Add		as numeric

Local aGrava     	as array
Local aGravaT1Y 	as array

Local oModelT2A	as object
Local oModelT1Y 	as object
 
Local lRetorno	as logical

cVerAnt   	:= ""  
cProtocolo	:= ""
cVersao   	:= ""
cEvento	:= "" 
 
nOperation	:= oModel:GetOperation()
nT2A 		:= 0 
nT1Y		:= 0
nT1YAdd	:= 0
nLE1Add	:= 0

aGrava	  	:= {}
aGravaT1Y 	:= {}

oModelT2A	:= Nil
oModelT1Y 	:= Nil 

lRetorno	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT

		oModel:LoadValue( 'MODEL_T2A', 'T2A_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    T2A->( DbSetOrder( 4 ) )
	    If lGoExtemp .OR. T2A->( MsSeek( xFilial( 'T2A' ) + FwFldGet('T2A_ID')+ '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If T2A->T2A_STATUS $ ( "4" ) 
							    
				oModelT2A := oModel:GetModel( 'MODEL_T2A' ) 
				oModelT1Y := oModel:GetModel( 'MODEL_T1Y' ) 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   	:= oModelT2A:GetValue( "T2A_VERSAO" )				
				cProtocolo	:= oModelT2A:GetValue( "T2A_PROTUL" )				
				cEvento	:= oModelT2A:GetValue( "T2A_EVENTO" )	
							
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas na tela³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nT2A := 1 to Len( oModelT2A:aDataModel[ 1 ] )
					aAdd( aGrava, { oModelT2A:aDataModel[ 1, nT2A, 1 ], oModelT2A:aDataModel[ 1, nT2A, 2 ] } )
				Next nT2A	       						
				
				//Posicionando no registro
				DBSelectArea("T1Y")
				DBSetOrder(1)
				/*------------------------------------------
					T1Y - Remuneração do Trabalhador
				--------------------------------------------*/
				If T1Y->(MsSeek(xFilial("T1Y")+T2A->(T2A_ID + T2A_VERSAO) ) )
					For nT1Y := 1 to oModel:GetModel( "MODEL_T1Y" ):Length()
						oModel:GetModel( "MODEL_T1Y" ):GoLine(nT1Y)
						
						If !oModel:GetModel( "MODEL_T1Y" ):IsDeleted()
							aAdd (aGravaT1Y ,{oModelT1Y:GetValue('T1Y_ESTABE'),;
											  oModelT1Y:GetValue('T1Y_LOTACA'),;
							 				  oModelT1Y:GetValue('T1Y_VLBCCP'),;
							 				  oModelT1Y:GetValue('T1Y_VBCP15'),;
							 				  oModelT1Y:GetValue('T1Y_VBCP20'),;							 				  
							 				  oModelT1Y:GetValue('T1Y_VBCP25'),;
							 				  oModelT1Y:GetValue('T1Y_VBCP13'),;
							 				  oModelT1Y:GetValue('T1Y_VLBCFG'),;
							 				  oModelT1Y:GetValue('T1Y_VLRDES')})
							  	
						EndIf
					Next nT1Y
				EndIf
			
	        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'T2A', '2' )	
		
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
				For nT2A := 1 to Len( aGrava )
					oModel:LoadValue( "MODEL_T2A", aGrava[ nT2A, 1 ], aGrava[ nT2A, 2 ] )
				Next nT2A
					
				/*------------------------------------------
					T1Y - Remuneração do Trabalhador
				--------------------------------------------*/
				For nT1Y := 1 to Len( aGravaT1Y )
								
					oModel:GetModel( 'MODEL_T1Y' ):LVALID	:= .T.
					
					If nT1Y > 1
						oModel:GetModel( "MODEL_T1Y" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_T1Y", "T1Y_ESTABE", aGravaT1Y[nT1Y][1] )
					oModel:LoadValue( "MODEL_T1Y", "T1Y_LOTACA", aGravaT1Y[nT1Y][2] )
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VLBCCP", aGravaT1Y[nT1Y][3] )
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP15", aGravaT1Y[nT1Y][4] )
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP20", aGravaT1Y[nT1Y][5] )
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP25", aGravaT1Y[nT1Y][6] )
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP13", aGravaT1Y[nT1Y][7] )
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VLBCFG", aGravaT1Y[nT1Y][8] )
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VLRDES", aGravaT1Y[nT1Y][8] )
					
			
				Next nT1Y
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()		 
				                                   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
				oModel:LoadValue( 'MODEL_T2A', 'T2A_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_T2A', 'T2A_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_T2A', 'T2A_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_T2A', 'T2A_PROTUL', "" )
				oModel:LoadValue( 'MODEL_T2A', 'T2A_EVENTO', "A" )
				
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "T2A"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T2A', 'T2A' )			
				Endif	
				
				FwFormCommit( oModel )
				TAFAltStat( 'T2A', " " ) 
					
			ElseIf	T2A->T2A_STATUS == "2"                                                                 
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf T2A->T2A_STATUS == "6"                                                                                                                                                                                                                                                                        
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			Elseif T2A->T2A_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
				lRetorno:= .F.
			Else
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T2A', 'T2A' )			
				Endif	
			
				FwFormCommit( oModel )
				TAFAltStat( 'T2A', " " )  
			EndIf
		EndIf
	ElseIf nOperation == MODEL_OPERATION_DELETE 
	
		oModel:DeActivate()
		oModel:SetOperation( 5 ) 	
		oModel:Activate()
		FwFormCommit( oModel )
				
	EndIf
		    			
End Transaction        	
			
If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
	TAFMsgDel(oModel,.T.)
EndIf

Return( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF408Xml
Funcao de geracao do XML para atender o registro S-1270
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1270

@author Vitor Siqueira
@since 20/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF408Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		as char
Local cLayout	as char
Local cEvento	as char
Local cReg		as char
Local cInfEvt	as char
Local cId 		as char
Local cVerAnt as char
Local aMensal	as array

cXml		:= ""
cLayout	:= "1270"
cEvento	:= ""
cReg		:= "ContratAvNP"
cInfEvt	:= T2A->T2A_VERSAO
cId 		:= ""
cVerAnt 	:= ""
aMensal	:= {}


If T2A->T2A_EVENTO $ "I|A"
	
	AADD(aMensal,T2A->T2A_INDAPU) 
	
	If Len(Alltrim(T2A->T2A_PERAPU)) <= 4
		AADD(aMensal,T2A->T2A_PERAPU)  
	Else
		AADD(aMensal,substr(T2A->T2A_PERAPU, 1, 4) + '-' + substr(T2A->T2A_PERAPU, 5, 2) )
	EndIf 
	                            
			
	T1Y->( DbSetOrder( 1 ) )
	If T1Y->( MsSeek ( xFilial("T1Y")+T2A->(T2A_ID+T2A_VERSAO) ))    				
		While !T1Y->(Eof()) .And. AllTrim(T2A->(T2A_ID+T2A_VERSAO)) == AllTrim(T1Y->(T1Y_ID+T1Y_VERSAO))
			
			cXml +=	"<remunAvNP>"
			cXml +=		xTafTag("tpInsc"      ,POSICIONE("C92",1, xFilial("C92")+T1Y->T1Y_ESTABE,"C92_TPINSC"))
			cXml +=		xTafTag("nrInsc"      ,POSICIONE("C92",1, xFilial("C92")+T1Y->T1Y_ESTABE,"C92_NRINSC"))
			cXml +=		xTafTag("codLotacao"  ,POSICIONE("C99",1, xFilial("C99")+T1Y->T1Y_LOTACA,"C99_CODIGO"))
			cXml +=		xTafTag("vrBcCp00"	  ,T1Y->T1Y_VLBCCP, PesqPict("T1Y","T1Y_VLBCCP"))
			cXml +=		xTafTag("vrBcCp15"	  ,T1Y->T1Y_VBCP15, PesqPict("T1Y","T1Y_VBCP15"))
			cXml +=		xTafTag("vrBcCp20"	  ,T1Y->T1Y_VBCP20, PesqPict("T1Y","T1Y_VBCP20"))		
			cXml +=		xTafTag("vrBcCp25"	  ,T1Y->T1Y_VBCP25, PesqPict("T1Y","T1Y_VBCP25"))
			cXml +=		xTafTag("vrBcCp13"	  ,T1Y->T1Y_VBCP13, PesqPict("T1Y","T1Y_VBCP13"))
			cXml +=		xTafTag("vrBcFgts"	  ,T1Y->T1Y_VLBCFG, PesqPict("T1Y","T1Y_VLBCFG"))
			cXml +=		xTafTag("vrDescCP"	  ,T1Y->T1Y_VLRDES, PesqPict("T1Y","T1Y_VLRDES"))
			cXml +=	"</remunAvNP>"
			T1Y->(DbSkip())
		EndDo 	       	      
	EndIf 
			      	      
	  
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T2A", cLayout,cReg, aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf


Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF408Grv    
Funcao de gravacao para atender o registro S-1270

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

@author Vitor Siqueira
@since 26/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF408Grv( cLayout, nOpc, cFilEv, oXML, nOpcReal, cOwner )    

Local cCmpsNoUpd	as char
Local cCodFpas 	as char
Local cCodTerc   	as char
Local cId    		as char
Local cChave   	as char
Local cInconMsg  	as char
Local cCodEvent	as char

Local nIndChv		as numeric
Local nIndIDVer	as numeric
Local nlI       	as numeric
Local nlJ       	as numeric
Local nT1Y 		as numeric
Local nSeqErrGrv 	as numeric
Local lRet			as logical 			

Local aIncons		as array	
Local aRules		as array
Local aChave		as array

Local oModel		as object

Private lVldModel	as logical
Private oDados  	as array

Default cLayout	:= ""
Default nOpc 		:= 1 			
Default cFilEv 	:= ""			
Default oXML		:= Nil 
Default cOwner	:= ""		

cCmpsNoUpd	:= "|T2A_FILIAL|T2A_ID|T2A_VERANT|T2A_PROTUL|T2A_PROTPN|T2A_EVENTO|T2A_STATUS|T2A_ATIVO|"
cCodFpas  	:= ""
cCodTerc  	:= ""
cId    	:= ""
cChave   	:= ""
cInconMsg 	:= ""
cCodEvent 	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nIndChv	:= 2
nIndIDVer	:= 1
nlI       	:= 0
nlJ       	:= 0
nT1Y 		:= 0
nSeqErrGrv	:= 0

lRet		:= .F. 			

aIncons	:= {} 			
aRules		:= {} 
aChave		:= {}
oModel		:= Nil 

lVldModel 	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados  	:= {}	


oDados := oXML	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPeriodo  := FTafGetVal( "/eSocial/evtContratAvNP/ideEvento/perApur", "C", .F., @aIncons, .F. )
  
Aadd( aChave, {"C", "T2A_INDAPU", FTafGetVal( "/eSocial/evtContratAvNP/ideEvento/indApuracao", "C", .F., @aIncons, .F. )  , .T.} ) 
cChave += Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1])

If At("-", cPeriodo) > 0
	Aadd( aChave, {"C", "T2A_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])	
Else
	Aadd( aChave, {"C", "T2A_PERAPU", cPeriodo  , .T.} ) 
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])		
EndIf

//Verifica se o evento ja existe na base
("T2A")->( DbSetOrder( 2 ) )
If ("T2A")->( MsSeek( xFilial("T2A") + cChave +'1' ) )
	If !T2A->T2A_STATUS $ ( "2|4|6|" )
		nOpc := 4
	EndIf
EndIf

Begin Transaction	
	
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( 'T2A', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA408', cCmpsNoUpd )	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF408Rul( cCodEvent, cOwner )

		   	oModel:LoadValue( "MODEL_T2A", "T2A_FILIAL", T2A->T2A_FILIAL )															
	            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_T2A", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
			Next
			
			/*------------------------------------------
			   	 T1Y - Remuneração do Trabalhador
			--------------------------------------------*/				
			nT1Y := 1
			cT1YPath := "/eSocial/evtContratAvNP/remunAvNP[" + CVALTOCHAR(nT1Y) + "]"
			
			If nOpc == 4
				For nlJ := 1 to oModel:GetModel( 'MODEL_T1Y' ):Length()
					oModel:GetModel( 'MODEL_T1Y' ):GoLine(nlJ)
					oModel:GetModel( 'MODEL_T1Y' ):DeleteLine()
				Next nlJ
			EndIf
			
			nT1Y := 1
			While oDados:XPathHasNode(cT1YPath) 
			
				oModel:GetModel( 'MODEL_T1Y' ):LVALID	:= .T.					

				If nOpc == 4 .Or. nT1Y > 1
					oModel:GetModel( 'MODEL_T1Y' ):AddLine()
   				EndIf			
   				
   				If oDados:XPathHasNode(cT1YPath + "/tpInsc") .AND. oDados:XPathHasNode(cT1YPath + "/nrInsc")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_ESTABE", FGetIdInt( "nrInsc", "tpInsc", cT1YPath + "/tpInsc" , cT1YPath + "/nrInsc",,,@cInconMsg, @nSeqErrGrv))
				EndIf
				If oDados:XPathHasNode(cT1YPath + "/codLotacao")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_LOTACA", FGetIdInt( "codLotacao", "", cT1YPath + "/codLotacao" ,,,,@cInconMsg, @nSeqErrGrv))
				EndIf
				If oDados:XPathHasNode(cT1YPath + "/vrBcCp00")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VLBCCP", FTafGetVal( cT1YPath + "/vrBcCp00", "N", .F., @aIncons, .F. ) )
				EndIf
				If oDados:XPathHasNode(cT1YPath + "/vrBcCp15")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP15", FTafGetVal( cT1YPath + "/vrBcCp15", "N", .F., @aIncons, .F. ) )
				EndIf
				If oDados:XPathHasNode(cT1YPath + "/vrBcCp20")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP20", FTafGetVal( cT1YPath + "/vrBcCp20", "N", .F., @aIncons, .F. ) )	
				EndIf
				If oDados:XPathHasNode(cT1YPath + "/vrBcCp25")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP25", FTafGetVal( cT1YPath + "/vrBcCp25", "N", .F., @aIncons, .F. ) )
				EndIf
				If oDados:XPathHasNode(cT1YPath + "/vrBcCp13")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP13", FTafGetVal( cT1YPath + "/vrBcCp13", "N", .F., @aIncons, .F. ) )
				EndIf
				If oDados:XPathHasNode(cT1YPath + "/vrBcFgts")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VLBCFG", FTafGetVal( cT1YPath + "/vrBcFgts", "N", .F., @aIncons, .F. ) )
				EndIf
				If oDados:XPathHasNode(cT1YPath + "/vrDescCP")
					oModel:LoadValue( "MODEL_T1Y", "T1Y_VLRDES", FTafGetVal( cT1YPath + "/vrDescCP", "N", .F., @aIncons, .F. ) )
				EndIf
				
				nT1Y++
				cT1YPath := "/eSocial/evtContratAvNP/remunAvNP[" + CVALTOCHAR(nT1Y) + "]"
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
			DisarmTransaction()
		EndIf			 			   
	
		oModel:DeActivate()		  
		If FindFunction('TafClearModel')
			TafClearModel(oModel)
		EndIf   			    								 				
	EndIf     
	                                                                 	
End Transaction  	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil    

Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF408Rul           
Regras para gravacao das informacoes do registro S-1270 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes


@author Vitor Siqueira
@since 26/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF408Rul( cCodEvent, cOwner )
                                 
Local aRull     	as array
Local cPeriodo	as char

Default cCodEvent	:= ""
Default cOwner	:= ""
                                 
aRull    := {} 
cPeriodo := ""   

If TafXNode( oDados, cCodEvent, cOwner,( "/eSocial/evtContratAvNP/ideEvento/indApuracao" ) )
	Aadd( aRull, {"T2A_INDAPU", "/eSocial/evtContratAvNP/ideEvento/indApuracao","C",.F.} ) 
EndIf

If TafXNode( oDados, cCodEvent, cOwner,( "/eSocial/evtContratAvNP/ideEvento/perApur" ) )

	cPeriodo := FTafGetVal("/eSocial/evtContratAvNP/ideEvento/perApur", "C", .F.,, .F. )
	
	If At("-", cPeriodo) > 0
		Aadd( aRull, {"T2A_PERAPU", StrTran(cPeriodo, "-", "" ) ,"C",.T.} )	
	Else
		Aadd( aRull, {"T2A_PERAPU", cPeriodo ,"C", .T.} )		
	EndIf 
EndIf     

Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf408Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Vitor Siqueira
@since 02/02/2016
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf408Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos    	as array
Local aLogErro   	as array
Local cChave     	as char
Local cFpas		as char
Local aDadosUtil 	as array
            
Default lJob		:= .F. 

aCampos   	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
aLogErro  	:= {} 
cChave    	:= ""
cFpas	   	:= ""
aDadosUtil	:= {}

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T2A->( Recno() )
                 
If (T2A->T2A_STATUS $ (' 1'))                  
	
	// ----------------------------------------------------------
	// 				REGRA_EXISTE_INFO_EMPREGADOR 
	// ----------------------------------------------------------
	If !Empty(T2A->T2A_PERAPU)
		If Len(Alltrim(T2A->T2A_PERAPU)) == 6 //CONSIDERAR MES/ANO
			cDtPerApur	 :=  Substr(T2A->T2A_PERAPU,5,2) + Substr(T2A->T2A_PERAPU,1,4)
		EndIf	 
	EndIf	
	
	aAdd(aDadosUtil, {xFunDtPer(cDtPerApur,.T.), , T2A->T2A_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T2A")
	
	// ------------------------------
	// 		INDICATIVO APURACAO 
	// ------------------------------
	If Empty(T2A->T2A_INDAPU)
		aAdd(aLogErro,{"T2A_INDAPU","000010", "T2A",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf
	
	// ------------------------------
	// 		PERIODO APURACAO 
	// ------------------------------
	If Empty(T2A->T2A_PERAPU)
		aAdd(aLogErro,{"T2A_PERAPU","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If T2A->T2A_INDAPU == "1"
			If Substr(T2A->T2A_PERAPU,5,2) < "01" .Or. Substr(T2A->T2A_PERAPU,5,2) > "12" .Or. Len(AllTrim(T2A->T2A_PERAPU)) <> 6 //Formato MMAAAA
				aAdd(aLogErro,{"T2A_PERAPU","000318","T2A", nRecno }) //STR0318 - "Informar o mês/ano (formato AAAA-MM) de referência das informações, se {indApuracao} for igual a [1], ou apenas o ano (formato AAAA), se {indApuracao} for igual a [2]"
			EndIf
		EndIf
	EndIf
	
	T1Y->( DbSetOrder( 1 ) )
	If T1Y->( MsSeek ( xFilial("T1Y")+T2A->(T2A_ID+T2A_VERSAO)))
		While !T1Y->(Eof()) .And. AllTrim(T1Y->(T1Y_ID+T1Y_VERSAO)) == AllTrim(T2A->(T2A_ID+T2A_VERSAO))
						
			If Empty(T1Y->T1Y_ESTABE)
				aAdd(aLogErro,{"T1Y_ESTABE","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(T1Y->T1Y_LOTACA)
				aAdd(aLogErro,{"T1Y_LOTACA","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(T1Y->T1Y_VLBCCP)
				aAdd(aLogErro,{"T1Y_VLBCCP","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(T1Y->T1Y_VBCP15)
				aAdd(aLogErro,{"T1Y_VBCP15","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(T1Y->T1Y_VBCP20)
				aAdd(aLogErro,{"T1Y_VBCP20","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(T1Y->T1Y_VBCP25)
				aAdd(aLogErro,{"T1Y_VBCP25","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(T1Y->T1Y_VBCP13)
				aAdd(aLogErro,{"T1Y_VBCP13","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(T1Y->T1Y_VLBCFG)
				aAdd(aLogErro,{"T1Y_VLBCFG","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
			If Empty(T1Y->T1Y_VLRDES)
				aAdd(aLogErro,{"T1Y_VLRDES","000010","T2A", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
			
						
		T1Y->(DbSkip())
		EndDo
	EndIf
	

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ATUALIZO O STATUS DO REGISTRO³
	  ³1 = Registro Invalido        ³
	  ³0 = Registro Valido          ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	Begin Transaction 
		If RecLock("T2A",.F.)
			T2A->T2A_STATUS := cStatus
			T2A->(MsUnlock())
		EndIf
	End Transaction 

Else
	AADD(aLogErro,{"T2A_ID","000305", "T2A", nRecno })   
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 11/01/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cChvRegAnt 	as char
Local cEvento	 	as char
Local cId		 	as char

Local nOperation	as numeric
Local nlI			as numeric 
Local nlY			as numeric
Local nT2A  		as numeric
Local nT1Y			as numeric
Local nT1YAdd 	as numeric

Local aGrava     	as array
Local aGravaT1Y 	as array

Local oModelT2A  	as object
Local oModelT03  	as object

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cChvRegAnt	:= ""
cEvento	:= ""
cId		 	:= ""

nOperation	:= oModel:GetOperation()
nlI			:= 0
nlY			:= 0
nT2A  		:= 0 
nT1Y 	  	:= 0 
nT1YAdd 	:= 0

aGrava    	:= {}
aGravaT1Y 	:= {}

oModelT2A 	:= Nil
oModelT03 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("T2A")->( DBGoTo( nRecno ) )

	oModelT2A 	:= oModel:GetModel( 'MODEL_T2A' )
	oModelT1X	:= oModel:GetModel( 'MODEL_T1X' )
	oModelT1Y 	:= oModel:GetModel( 'MODEL_T1Y' )
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt   	:= oModelT2A:GetValue( "T2A_VERSAO" )
	cProtocolo	:= oModelT2A:GetValue( "T2A_PROTUL" )
	cEvento	:= oModelT2A:GetValue( "T2A_EVENTO" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nT2A := 1 to Len( oModelT2A:aDataModel[ 1 ] )
		aAdd( aGrava, { oModelT2A:aDataModel[ 1, nT2A, 1 ], oModelT2A:aDataModel[ 1, nT2A, 2 ] } )
	Next nT2A

	//Posicionando no registro
	DBSelectArea("T1Y")
	DBSetOrder(1)
	/*------------------------------------------
		T1Y - Remuneração do Trabalhador
	--------------------------------------------*/
	If T1Y->(MsSeek(xFilial("T1Y")+T2A->(T2A_ID + T2A_VERSAO) ) )
		For nT1Y := 1 to oModel:GetModel( "MODEL_T1Y" ):Length()
			oModel:GetModel( "MODEL_T1Y" ):GoLine(nT1Y)
		
			If !oModel:GetModel( "MODEL_T1Y" ):IsDeleted()
				aAdd (aGravaT1Y ,{oModelT1Y:GetValue('T1Y_ESTABE'),;
					oModelT1Y:GetValue('T1Y_LOTACA'),;
					oModelT1Y:GetValue('T1Y_VLBCCP'),;
					oModelT1Y:GetValue('T1Y_VBCP15'),;
					oModelT1Y:GetValue('T1Y_VBCP20'),;
					oModelT1Y:GetValue('T1Y_VBCP25'),;
					oModelT1Y:GetValue('T1Y_VBCP13'),;
					oModelT1Y:GetValue('T1Y_VLBCFG'),;
					oModelT1Y:GetValue('T1Y_VLRDES')})
						  	
			EndIf
		Next nT1Y
	EndIf
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³ 
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( 'T2A', '2' )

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
	For nT2A := 1 to Len( aGrava )
		oModel:LoadValue( "MODEL_T2A", aGrava[ nT2A, 1 ], aGrava[ nT2A, 2 ] )
	Next nT2A
	
	/*------------------------------------------
		T1Y - Remuneração do Trabalhador
	--------------------------------------------*/
	For nT1Y := 1 to Len( aGravaT1Y )
				
		oModel:GetModel( 'MODEL_T1Y' ):LVALID	:= .T.
	
		If nT1Y > 1
			oModel:GetModel( "MODEL_T1Y" ):AddLine()
		EndIf
		
		oModel:LoadValue( "MODEL_T1Y", "T1Y_ESTABE", aGravaT1Y[nT1Y][1] )
		oModel:LoadValue( "MODEL_T1Y", "T1Y_LOTACA", aGravaT1Y[nT1Y][2] )
		oModel:LoadValue( "MODEL_T1Y", "T1Y_VLBCCP", aGravaT1Y[nT1Y][3] )
		oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP15", aGravaT1Y[nT1Y][4] )
		oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP20", aGravaT1Y[nT1Y][5] )
		oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP25", aGravaT1Y[nT1Y][6] )
		oModel:LoadValue( "MODEL_T1Y", "T1Y_VBCP13", aGravaT1Y[nT1Y][7] )
		oModel:LoadValue( "MODEL_T1Y", "T1Y_VLBCFG", aGravaT1Y[nT1Y][8] )
		oModel:LoadValue( "MODEL_T1Y", "T1Y_VLRDES", aGravaT1Y[nT1Y][8] )

	Next nT1Y
																			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao que sera gravada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVersao := xFunGetVer()

	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T2A", "T2A_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_T2A", "T2A_VERANT", cVerAnt )
	oModel:LoadValue( 'MODEL_T2A', 'T2A_PROTPN', cProtocolo )
	oModel:LoadValue( 'MODEL_T2A', 'T2A_PROTUL', "" )

	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T2A", "T2A_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T2A", "T2A_ATIVO", "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T2A', 'T2A' )	
	EndIf

	FwFormCommit( oModel )
	TAFAltStat( 'T2A',"6" )

End Transaction

Return ( .T. )
