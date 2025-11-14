#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA258.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA258
Monitoramento da Saúde do Trabalhador (S-2220)

@author Vitor Siqueira
@since 03/03/2016
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA258()

Local oBrw as object

oBrw := FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Monitoração da Saúde do Trabalhador"
oBrw:SetAlias( 'C8B')
oBrw:SetMenuDef( 'TAFA258' )

If FindFunction('TAFSetFilter')
	oBrw:SetFilterDefault(TAFBrwSetFilter("C8B","TAFA258","S-2220"))
Else
	oBrw:SetFilterDefault( "C8B_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
EndIf

TafLegend(2,"C8B",@oBrw)

oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Vitor Siqueira
@since 03/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina	as array

aFuncao	:= {}
aRotina	:= {}

Aadd( aFuncao, { "" , "TAF258Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf258Vld" , "2" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'C8B', 'TAFA258' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'C8B', 'TAFA258' )" , "3" } )
EndIf

aAdd( aFuncao, { "" , "TAFXmlLote( 'C8B', 'S-2220' , 'evtMonit' , 'TAF258Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'C8B' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA258' OPERATION 2 ACCESS 0
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA258","C8B" )
	EndIf
	
Else
	aRotina	:=	xFunMnuTAF( "TAFA258" , , aFuncao)
EndIf
	
Return (aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Vitor Siqueira
@since 03/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC8B  as object
Local oStruC9W  as object
Local oStruCRP  as object
Local oModel    as object

oStruC8B  :=  FWFormStruct( 1, 'C8B' )
oStruC9W  :=  FWFormStruct( 1, 'C9W' )
oStruCRP  :=  FWFormStruct( 1, 'CRP' )

oModel    :=  MPFormModel():New( 'TAFA258'  ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_C8B', /*cOwner*/, oStruC8B)
oModel:GetModel('MODEL_C8B'):SetPrimaryKey({'C8B_FILIAL', 'C8B_ID', 'C8B_VERSAO'})  

oModel:AddGrid('MODEL_C9W', 'MODEL_C8B', oStruC9W)
oModel:GetModel('MODEL_C9W'):SetUniqueLine({'C9W_DTEXAM', 'C9W_CODPRO'})
oModel:GetModel( 'MODEL_C9W' ):SetOptional( .T. )    

oModel:SetRelation('MODEL_C9W', {{'C9W_FILIAL' , 'xFilial( "C9W" )'}, {'C9W_ID' , 'C8B_ID'}, {'C9W_VERSAO' , 'C8B_VERSAO'}}, C9W->(IndexKey(1)))

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Vitor Siqueira
@since 03/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef() 

Local oModel    as object 
Local oStruC8B  as object 
Local oStruC9W  as object 
Local oStruCRP  as object 
Local oStruC8Ba as object 
Local oStruC8Bb as object 
Local oView     as object 
Local cCmpFil   as char

oModel    := FWLoadModel( 'TAFA258' )
oStruC8B  := FWFormStruct( 2, 'C8B' )
oStruC9W  := FWFormStruct( 2, 'C9W' )
oStruCRP  := FWFormStruct( 2, 'CRP' )
oStruC8Ba := Nil
oStruC8Bb := Nil
oView     := FWFormView():New()
cCmpFil   := ''
	
oView:SetModel( oModel )      


// Campos do folder Informacoes da Monitoração da Saúde do Trabalhador
cCmpFil   := 'C8B_ID|C8B_FUNC|C8B_DFUNC|C8B_DTASO|C8B_TPASO|C8B_RESULT|C8B_CODMED|C8B_DCODME|C8B_CODCNE|C8B_CONTAT|C8B_EMAIL|'
oStruC8Ba := FwFormStruct( 2, 'C8B', {|x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder do número do ultimo protocolo
cCmpFil   := 'C8B_PROTUL|
oStruC8Bb := FwFormStruct( 2, 'C8B', {|x| AllTrim( x ) + "|" $ cCmpFil } )

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruC8Bb,"C8B")
EndIf 

oView:AddField( 'VIEW_C8Ba', oStruC8Ba, 'MODEL_C8B' )
oView:EnableTitleView( 'VIEW_C8Ba', STR0001 ) //Atestado de Saúde Ocupacional

oView:AddField( 'VIEW_C8Bb', oStruC8Bb, 'MODEL_C8B' )

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_C8Bb',  TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:AddGrid ( 'VIEW_C9W', oStruC9W, 'MODEL_C9W' )
oView:EnableTitleView( 'VIEW_C9W', STR0002) //"Exames"

oView:CreateFolder( 'PASTAS' )
oView:AddSheet( 'PASTAS', 'ABA00', STR0001)//'Atestado de saúde Ocupacional' 

If FindFunction("TafNmFolder")
	oView:AddSheet( 'PASTAS', 'ABA01', TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'PASTAS', 'ABA01', STR0013)//'Protocolo da última Transmissão'
EndIf

oView:CreateHorizontalBox( 'FIELDSC8Ba', 045,,,'PASTAS','ABA00')  
oView:CreateHorizontalBox( 'FIELDSC8Bb', 100,,,'PASTAS','ABA01') 

oView:CreateHorizontalBox("PAINEL_INFERIOR",055,,,"PASTAS","ABA00")
oView:CreateFolder( 'FOLDER_INFERIOR', 'PAINEL_INFERIOR' )

oView:AddSheet( 'FOLDER_INFERIOR', 'ABA01', STR0002)//'Exames' 
	 
oView:CreateHorizontalBox( 'GRIDC9W', 100,,,'FOLDER_INFERIOR','ABA01') 
	
oView:SetOwnerView( 'VIEW_C8Ba', 'FIELDSC8Ba' )
oView:SetOwnerView( 'VIEW_C8Bb', 'FIELDSC8Bb' )
oView:SetOwnerView( 'VIEW_C9W', 'GRIDC9W' )
	
	
Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Vitor Siqueira
@since 03/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation 	as numeric
Local nX,nY		as numeric

Local oModelC8B 	as object

Local cVerAnt   	as char
Local cProtocolo	as char
Local cVersao   	as char    
Local cEvento	 	as char 
Local cChvRegAnt 	as char

Local aGrava	 	as array
Local aGravaC9W	as array
Local aGravaCRP	as array

Local lRetorno  	as logical
	
nOperation	:= oModel:GetOperation()
nX			:= 0
nY			:= 0

oModelC8B 	:= oModel:GetModel("MODEL_C8B") 

cVerAnt   	:= ""  
cProtocolo	:= ""
cVersao   	:= ""    
cEvento	:= "" 
cChvRegAnt	:= ""

aGrava	 	:= {}
aGravaC9W	:= {}
aGravaCRP	:= {}

lRetorno  	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )
	
Begin Transaction	

	If nOperation == MODEL_OPERATION_INSERT 

		oModel:LoadValue( 'MODEL_C8B', 'C8B_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )    
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C8B->( DbSetOrder( 3 ) )
	    If lGoExtemp .OR. C8B->( MsSeek( xFilial( 'C8B' ) + M->C8B_ID + '1' ) )			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If C8B->C8B_STATUS $ ( "4" )
			
				oModelC8B := oModel:GetModel( 'MODEL_C8B' )
				oModelC9W := oModel:GetModel( 'MODEL_C9W' ) 
				
				//³Busco a versao anterior do registro para gravacao do rastro³
				cVerAnt   	:= oModelC8B:GetValue( "C8B_VERSAO" )				
				cProtocolo	:= oModelC8B:GetValue( "C8B_PROTUL" )
				cEvento		:= oModelC8B:GetValue( "C8B_EVENTO" )   
				
				//³Neste momento eu gravo as informacoes que foram carregadas    ³
				//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
				//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
				//³ consideradas agora.					                         ³
				For nX := 1 To 1
					For nY := 1 To Len( oModelC8B:aDataModel[ nX ] )			
						Aadd( aGrava, { oModelC8B:aDataModel[ nX, nY, 1 ], oModelC8B:aDataModel[ nX, nY, 2 ] } )									
					Next
				Next  
				
				For nX := 1 To oModel:GetModel( 'MODEL_C9W' ):Length() 
					oModel:GetModel( 'MODEL_C9W' ):GoLine(nX)
					
					If !oModel:GetModel( 'MODEL_C9W' ):IsDeleted()								
						aAdd (aGravaC9W ,{oModelC9W:GetValue('C9W_DTEXAM'),;
											oModelC9W:GetValue('C9W_CODPRO'),;
											oModelC9W:GetValue('C9W_OBS'),;
											oModelC9W:GetValue('C9W_INTERP'),;
											oModelC9W:GetValue('C9W_ORDEXA'),;
											oModelC9W:GetValue('C9W_DTINMO'),;
											oModelC9W:GetValue('C9W_DTFIMO'),;
											oModelC9W:GetValue('C9W_INDRES'),;
											oModelC9W:GetValue('C9W_NISRES'),;
											oModelC9W:GetValue('C9W_CRMRES'),;
											oModelC9W:GetValue('C9W_CRMUF')} )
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
					
				For nX := 1 To Len( aGravaC9W )
					If nX > 1
						oModel:GetModel( 'MODEL_C9W' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_C9W", "C9W_DTEXAM", 		aGravaC9W[nX][1] )
					oModel:LoadValue( "MODEL_C9W", "C9W_CODPRO", 		aGravaC9W[nX][2] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_OBS", 		aGravaC9W[nX][3] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_INTERP", 		aGravaC9W[nX][4] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_ORDEXA", 		aGravaC9W[nX][5] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_DTINMO", 		aGravaC9W[nX][6] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_DTFIMO", 		aGravaC9W[nX][7] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_INDRES", 		aGravaC9W[nX][8] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_NISRES", 		aGravaC9W[nX][9] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_CRMRES", 		aGravaC9W[nX][10] )						
					oModel:LoadValue( "MODEL_C9W", "C9W_CRMUF", 		aGravaC9W[nX][11] )			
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
				oModel:LoadValue( 'MODEL_C8B', 'C8B_EVENTO', "A" )
				
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "C8B"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf
				
				//Gravo alteração para o Extemporâneo
				If lGoExtemp			
					TafGrvExt( oModel, 'MODEL_C8B', 'C8B' )				
				Endif	
				
				FwFormCommit( oModel )
				TAFAltStat( 'C8B', " " )  
				
			ElseIf	C8B->C8B_STATUS == "2"                                                                 
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf C8B->C8B_STATUS == "6"                                                                                                                                                                                                                                                                                                                               
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			Elseif C8B->C8B_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
				lRetorno:= .F.
			Else	
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_C8B', 'C8B' )				
				Endif	
				
				FwFormCommit( oModel )
				TAFAltStat( 'C8B', " " )  
			EndIf
		EndIf
	ElseIf nOperation == MODEL_OPERATION_DELETE 
	
		cChvRegAnt := C8B->(C8B_ID + C8B_VERANT)              
											
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'C8B', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If C8B->C8B_EVENTO == "A" .Or. C8B->C8B_EVENTO == "E"
					TAFRastro( 'C8B', 1, cChvRegAnt, .T. )
				EndIf
			EndIf
		Else
			oModel:DeActivate()
			oModel:SetOperation( 5 ) 	
			oModel:Activate()
			FwFormCommit( oModel )
		EndIf
				
	EndIf
		    			
End Transaction        	
			
If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
	TAFMsgDel(oModel,.T.)
EndIf

Return( lRetorno )
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF258Xml
@author Vitor Siqueira
@since 03/03/2016
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-2220 
/*/
//-------------------------------------------------------------------
Function TAF258Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	as char
Local cLayout 	as char
Local cReg    	as char 
Local cXmlResp	as char

cXmlResp	:= ""
cXml    	:= ""
cLayout 	:= "2220"
cReg    	:= "Monit" 
	
Default lJob 	:= .F.
Default cAlias 	:= "C8B"
Default nRecno	:= 1
Default nOpc	:= 1

		
DBSelectArea("C9V")  
C9V->(DBSetOrder(2))
C9V->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_FUNC+"1"))
cXml +=		"<ideVinculo>"    
cXml +=	    	xTafTag("cpfTrab",C9V->C9V_CPF)  
cXml +=			xTafTag("nisTrab",C9V->C9V_NIS,,.T.)
cXml +=			xTafTag("matricula",C9V->C9V_MATRIC,,.T.)	

cXml +=		"</ideVinculo>"
cXml +=		"<aso>"
cXml +=			xTafTag("dtAso",C8B->C8B_DTASO)
cXml +=			xTafTag("tpAso",C8B->C8B_TPASO)
cXml +=			xTafTag("resAso",C8B->C8B_RESULT)
 	
DBSelectArea("C9W")  
C9W	->(DBSetOrder(1))	
If C9W->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_ID+C8B->C8B_VERSAO ))
	While C9W->(!Eof()) .And. C9W->C9W_ID == C8B->C8B_ID .And. C9W->C9W_VERSAO == C8B->C8B_VERSAO 
		
	   xTafTagGroup("respMonit",{ { "nisResp"	    	,C9W->C9W_NISRES				 										,,.F. }; 
						   	 	   ,  { "nrConsClasse" 	,C9W->C9W_CRMRES			                                  		,,.F. };
						   	     	, {  "ufConsClasse" 	,POSICIONE("C09",3, xFilial("C09")+C9W->C9W_CRMUF ,"C09_UF")	,,.T. }};
							  	   ,  @cXmlResp)
		
		xTafTagGroup("exame",{ { "dtExm"	    		,C9W->C9W_DTEXAM			 											,,.T. }; 
						   	  ,  { "procRealizado" 		,C9W->C9W_CODPRO				                                   ,,.T. };
						   	  ,  {	"obsProc" 				,C9W->C9W_OBS                                 					,,.F. };
						   	  ,  {	"interprExm" 			,C9W->C9W_INTERP                                        		,,.F. };
						      ,  {	"ordExame"       		,C9W->C9W_ORDEXA                                               ,,.F. };
						      ,  {	"dtIniMonit"	    	,C9W->C9W_DTINMO                                        		,,.F. };
						      ,  {	"dtFimMonit"      	,C9W->C9W_DTFIMO  													,,.T. };
						      ,  {	"indResult"  			,C9W->C9W_INDRES                                               ,,.T. }};
						      ,  @cXml, { {"respMonit", cXmlResp, 1 } })		
		
		cXmlResp := ""
		C9W->(DbSkip())
	EndDo
EndIf
					
cXml +=			"<ideServSaude>"			
cXml +=				xTafTag("codCNES",C8B->C8B_CODCNE,,.T.)
cXml +=				xTafTag("frmCtt" ,C8B->C8B_CONTAT) 
cXml +=				xTafTag("email"  ,C8B->C8B_EMAIL,,.T.)


DBSelectArea("CM7")  
CM7	->(DBSetOrder(1))
CM7->(MsSeek(xFilial('CM7')+C8B->C8B_CODMED))	
cXml +=				"<medico>"			
cXml +=					xTafTag("nmMed",CM7->CM7_NOME) 
cXml +=					"<crm>"	
cXml +=						xTafTag("nrCRM",CM7->CM7_NRIOC)  
cXml +=						xTafTag("ufCRM",POSICIONE("C09",3, xFilial("C09")+CM7->CM7_NRIUF ,"C09_UF"))
cXml += 				"</crm>"				
cXml +=				"</medico>"
cXml +=			"</ideServSaude>"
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
@author Vitor Siqueira
@since 03/03/2016
@version 1.0

@Param:
lJob - Informa se foi chamado por Job

@return:
.T.
/*/
//-------------------------------------------------------------------
Function TAF258Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro   	as array
Local aAux 		as array
Local aCampos 	as array
Local aDadosUtil 	as array

Local cStatus	 	as char
Local cIdCateg	as char
Local cCodCat	 	as char

Local lValid	 	as logical
Local dDataAdm	as date

Default lJob	:= .F.

aLogErro  		:= {}
aAux			:= {}
aCampos		:= {}
aDadosUtil 	:= {}

cStatus		:= ""
dDataAdm  		:= CTOD(" / / ")

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8B->( Recno() ) 
	
If C8B->C8B_STATUS $ ( " |1" )

	//REGRA_EXISTE_CAT_OBITO_ANTERIOR
    aAdd(aDadosUtil, {C8B->C8B_FUNC, C8B->C8B_DTASO})  
    xVldRegra("CM0","REGRA_EXISTE_CAT_OBITO_ANTERIOR",@aLogErro, aDadosUtil,"CM0") 

	If nOpc <> 5	
		DBSelectArea("C9V")  
		C9V->(DBSetOrder(2))
		If !C9V->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_FUNC+"1"))
			aAdd(aLogErro,{"C8B_FUNC", "000010", "C8B", nRecno})	//STR0010 - Campo inconsistente ou vazio			
		EndIf
		
		If Empty(DtoS(C8B->C8B_DTASO))                                           
			aAdd(aLogErro,{"C8B_DTASO"	,"000009","C8B",nRecno})	//STR0009 - Data Inconsistente ou Vazia	
		EndIf
		If !(C8B->C8B_TPASO $ "0|1|2|3|4|8")
			aAdd(aLogErro,{"C8B_TPASO"	,"000006","C8B",nRecno})	//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
		EndIf
		If !(C8B->C8B_RESULT $ "1|2")
			aAdd(aLogErro,{"C8B_RESULT"	,"000006","C8B",nRecno})	//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis
		EndIf	
		
		//Exame
	 	DBSelectArea("C9W")  
		C9W->(DBSetOrder(1))
		If C9W->(MsSeek(C8B->C8B_FILIAL+C8B->C8B_ID+C8B->C8B_VERSAO ))
			While C9W->(!Eof()) .And. C9W->C9W_ID == C8B->C8B_ID .And. C9W->C9W_VERSAO == C8B->C8B_VERSAO 
				If Empty(DtoS(C9W->C9W_DTEXAM))                                          
					aAdd(aLogErro,{"C9W_DTEXAM"	,"000009","C8B",nRecno })	  //STR0009 - Data Inconsistente ou Vazia	
				EndIf
				If C9W->C9W_DTEXAM > C8B->C8B_DTASO 
					aAdd(aLogErro,{"C9W_DTEXAM"	,"000308","C8B",nRecno})	  //STR0308 - Data do exame deve ser anterior ou igual a data do ASO 
				Endif
				
				If Empty(C9W->C9W_CODPRO)                                          
					aAdd(aLogErro,{"C9W_OBS","000010","C8B",nRecno })	  //STR0010 - Campo inconsistente ou vazio
				Else		
					If Len(Alltrim(C9W->C9W_CODPRO)) <> 8                                         
						aAdd(aLogErro,{"C9W_CODPRO"	,"000861","C8B",nRecno }) //STR0861 - Deve ser preenchido com um número de 8 posições
					EndIf
				EndIf
		
				If Empty(C9W->C9W_ORDEXA)
					aAdd(aLogErro,{"C9W_ORDEXA"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				If Empty(C9W->C9W_INTERP)
					aAdd(aLogErro,{"C9W_INTERP"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				If Empty(C9W->C9W_DTINMO)
					aAdd(aLogErro,{"C9W_DTINMO"	,"000010","C8B",nRecno })	//STR0010 - Campo Inconsistente ou Vazio  
				EndIf
				
				//Valida se a data inicial da monitoração é menor do que a data final
				If !Empty(C9W->C9W_DTINMO) .AND. !Empty(C9W->C9W_DTFIMO)
					If (C9W->C9W_DTINMO) > (C9W->C9W_DTFIMO)
						aAdd(aLogErro,{"C9W_DTFIMO"	,"000435","C8B",nRecno })//STR0435 - "A data de término da monitoração biológica deve ser superior a data de início da monitoração."
					ElseIf !Empty(dDataAdm) .And. (C9W->C9W_DTINMO) < (dDataAdm)
						aAdd(aLogErro,{"C9W_DTINMO"	,"000436","C8B",nRecno })//STR0436 - "A data de início da monitoração biológica deve ser superior a data de admissão do funcionário."
					EndIf 
				EndIf 
						
				//RespMonit
				If Empty(C9W->C9W_NISRES)
					aAdd(aLogErro,{"C9W_NISRES",'000010',"C8B",nRecno})	//STR0010 - Campo Inconsistente ou Vazio 
				EndIf 
				If Empty(C9W->C9W_CRMRES)
					aAdd(aLogErro,{"C9W_CRMRES",'000010',"C8B",nRecno})	//STR0010 - Campo Inconsistente ou Vazio
				EndIf 
				If Empty(C9W->C9W_CRMUF)
					aAdd(aLogErro,{"C9W_CRMUF" ,'000010',"C8B",nRecno }) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
							
				C9W->(DbSkip())
			EndDo
		EndIf
		
		
		//Médico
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
			
		//RespMonit
		If Empty(C8B->C8B_CONTAT)
			aAdd(aLogErro,{"C8B_CONTAT",'000010',"C8B",nRecno})	//STR0010 - Campo Inconsistente ou Vazio 
		EndIf 
		
		If !Empty(C8B->C8B_EMAIL)
			If !xVldMail(C8B->C8B_EMAIL)
				aAdd(aLogErro,{"C8B_EMAIL" ,'000862',"C8B",nRecno }) //STR0862 - O e-mail deve possuir o caractere '@' e este não pode estar no início e no fim do e-mail. Deve possuir no mínimo um caractere '.' depois do @ e não pode estar no fim do e-mail.
			EndIf
		EndIf

		//REGRA_VALIDA_TRABALHADOR_BASE_CNIS
		lValid := .T.
		C9V->( DbSetOrder( 2 ) )
		If C9V->( MsSeek ( xFilial("C9V") + C8B->C8B_FUNC + "1") )
			cIdCateg := Posicione("CUP",1,xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO), "CUP_CODCAT")
	
			If !Empty( cIdCateg )
				cCodCat := Posicione("C87",1,xFilial("C87") + cIdCateg, "C87_CODIGO")
	
				If !Empty(cCodCat) .And. !(cCodCat $ "901|903|904") .And. Empty( C9V->C9V_NIS )
					lValid := .F.
					AADD(aLogErro,{"C9V_NIS", "001049", "C9V", nRecno }) //STR1049 - "O preenchimento é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]."
				Endif
			EndIf

			If (TafColumnPos('C9V_CATCI')) .And. lValid
				cCodCat := Posicione("C87",1,xFilial("C87") + C9V->C9V_CATCI, "C87_CODIGO")

				If !Empty(cCodCat) .And. !(cCodCat $ "901|903|904") .And. Empty( C9V->C9V_NIS )
					AADD(aLogErro,{"C9V_NIS", "001049", "C9V", nRecno }) //STR1049 - "O preenchimento é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]."
				Endif
			EndIf
		Endif

		//ATUALIZO O STATUS DO REGISTRO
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
Funcao de gravacao para atender o registro S-2220	
@author Vitor Siqueira
@since 03/03/2016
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
Function TAF258Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd 	as char
Local cCabec     	as char
Local cIdCUA		as char
Local cIdCUM		as char
Local cMatBio		as char	
Local cChave		as char
Local cInconMsg 	as char
Local cCodEvent  	as char

Local lRet       	as logical
Local aIncons    	as array
Local aRules     	as array
Local aChave     	as array
Local oModel     	as object

Local nX			as numeric
Local nJ			as numeric
Local nSeqErrGrv	as numeric

Private oDados   	 as object
Private lVldModel	 as logical
	
Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
Default cOwner	:= ""

cCmpsNoUpd 	:= "|C8B_FILIAL|C8B_ID|C8B_VERSAO|C8B_VERANT|C8B_PROTUL|C8B_PROTPN|C8B_EVENTO|C8B_STATUS|C8B_ATIVO|"
cCabec     	:= "/eSocial/evtMonit"
cIdCUA			:= ""
cIdCUM			:= ""
cMatBio		:= ""	
cChave			:= ""
cInconMsg   	:= ""
cCodEvent  	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

lRet       	:= .F.
aIncons    	:= {}
aRules     	:= {}
aChave     	:= {}
oModel     	:= Nil

nX				:= 0
nJ				:= 0
nSeqErrGrv  	:= 0

oDados 		:= oXML
lVldModel 		:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

Aadd( aChave, { "C", "C8B_FUNC"	, FGetIdInt( "cpfTrab", "", cCabec + "/ideVinculo/cpfTrab"), .T. } )
	cChave += Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1])
Aadd( aChave, { "D", "C8B_DTASO", FTafGetVal( cCabec +  "/aso/dtAso", "D", .F., @aIncons, .F. ), .T. } )
	cChave +=  DTOS(aChave[ 2, 3 ])
	
//Verifica se o evento ja existe na base
("C8B")->( DbSetOrder( 2 ) )
If ("C8B")->( MsSeek( xFilial("C8B") + cChave +'1' ) )
	If !C8B->C8B_STATUS $ ( "2|4|6|" )
		nOpc := 4
	EndIf
EndIf
	
	
Begin Transaction 

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C8B", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA258", cCmpsNoUpd )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5
			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                    
			  ³Carrego array com os campos De/Para de gravacao das informacoes  ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			aRules := TAF258Rul(@cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )
			oModel:LoadValue( "MODEL_C8B", "C8B_FILIAL", C8B->C8B_FILIAL )															
	            			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Rodo o aRules para gravar as informacoes³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			For nX := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_C8B", aRules[ nX, 01 ], FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
			Next       
			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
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
	   			oModel:LoadValue( "MODEL_C9W", "C9W_DTEXAM"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/dtExm" 	        , "D", .F., @aIncons, .F. ) )
			 	oModel:LoadValue( "MODEL_C9W", "C9W_CODPRO"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/procRealizado"    , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_OBS"			, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/obsProc"  	    , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_INTERP"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/interprExm"  	    , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_ORDEXA"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/ordExame"  	    , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_DTINMO"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/dtIniMonit"  		, "D", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_DTFIMO"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/dtFimMonit"  	    , "D", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_INDRES"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/indResult"  		, "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_NISRES"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/respMonit/nisResp"       , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_CRMRES"		, FTafGetVal( cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/respMonit/nrConsClasse"  , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9W", "C9W_CRMUF"		, FGetIdInt( "uf", "", cCabec + "/aso/exame[" + CVALTOCHAR(nJ)+ "]/respMonit/ufConsClasse",,,,@cInconMsg, @nSeqErrGrv) )
					
				nJ++ 
			EndDo		 					      					
		
		EndIf
		
		///ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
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

oModel     := Nil
	

Return { lRet, aIncons } 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF258Rul
Regras para gravacao das informacoes do registro S-2220 do E-Social
	
@author Vitor Siqueira
@since 03/03/2016
@version 1.0		

@return
aRull  - Regras para a gravacao das informacoes
/*/
//-------------------------------------------------------------------
Function TAF258Rul( cInconMsg, nSeqErrGrv, cCodEvent, cOwner )

Local aRull     	as array
Local aIncons		as array
Local aInfComp  	as array
Local cCabec		as char

Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default cCodEvent		:= ""
Default cOwner		:= ""

aRull     	:= {}
aIncons	:= {}
aInfComp	:= {}
cCabec 	:= "/eSocial/evtMonit"

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideVinculo/cpfTrab"))
	aAdd( aRull, { "C8B_FUNC"  , FGetIdInt( "cpfTrab", "", cCabec + "/ideVinculo/cpfTrab",,,,@cInconMsg, @nSeqErrGrv)  , "C", .T. } ) //Id.Funcionário
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/dtAso"))
	aAdd( aRull, { "C8B_DTASO" , cCabec + "/aso/dtAso"										, "D", .F. } ) //Data ASO
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/tpAso"))
	aAdd( aRull, { "C8B_TPASO" , cCabec + "/aso/tpAso"						   				, "C", .F. } ) //Tipo da  ASO	  
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/resAso"))
	aAdd( aRull, { "C8B_RESULT", cCabec + "/aso/resAso"										, "C", .F. } ) //Resultado da  ASO							
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/ideServSaude/codCNES"))
	aAdd( aRull, { "C8B_CODCNE", cCabec + "/aso/ideServSaude/codCNES"						, "C", .F. } ) //Cod CNES
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/ideServSaude/frmCtt"))
	aAdd( aRull, { "C8B_CONTAT", cCabec + "/aso/ideServSaude/frmCtt"						, "C", .F. } ) //Inf. Contato
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/ideServSaude/email"))
	aAdd( aRull, { "C8B_EMAIL" , cCabec + "/aso/ideServSaude/email"							, "C", .F. } ) //Email
EndIf 	
 		
//Preenchendo array com informações que deverão ser gravadas caso não encontre o médico.
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/ideServSaude/medico/crm/ufCRM"))
	Aadd( aInfComp,{'CM7_NRIUF',FGetIdInt( "uf", "", +;
					cCabec + "/aso/ideServSaude/medico/crm/ufCRM",,,,@cInconMsg, @nSeqErrGrv)}) 
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/ideServSaude/medico/nmMed"))		
	Aadd( aInfComp,{'CM7_NOME',;
			FTafGetVal( cCabec + "/aso/ideServSaude/medico/nmMed",;
		 	"C", .F., aIncons, .F.)}) 
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/aso/ideServSaude/medico/crm/nrCRM"))		 
	Aadd( aInfComp,{'CM7_NRIOC',;
			FTafGetVal( cCabec + "/aso/ideServSaude/medico/crm/nrCRM",;
		 	"C", .F., aIncons, .F.)}) 
EndIf

//Fim do preenchimento do array auxiliar.
 	
aAdd( aRull, { "C8B_CODMED"	, FGetIdInt( "nrOC", "", cCabec + "/aso/ideServSaude/medico/crm/nrCRM",,,aInfComp,@cInconMsg, @nSeqErrGrv)	, "C", .T. } ) //Codigo do Medico	
		
Return(aRull)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 04/03/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt	  	as char
Local cProtocolo	as char
Local cVersao    	as char
Local cEvento	  	as char
Local cId		  	as char

Local nX,nY		as numeric
Local nC8B  	  	as numeric 

Local aGrava    	as array
Local aGravaC9W 	as array
Local aGravaCRP 	as array

Local oModelC8B 	as object


cVerAnt	:= ""
cProtocolo	:= ""
cVersao  	:= ""
cEvento	:= ""
cId			:= ""

nX			:= 0
nY			:= 0
nC8B  		:= 0 

aGrava    	:= {}
aGravaC9W	:= {}
aGravaCRP 	:= {}

oModelC8B	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

dbSelectArea("C8B")

Begin Transaction

	//Posiciona o item
	("C8B")->( DBGoTo( nRecno ) )
	
	oModelC8B := oModel:GetModel( 'MODEL_C8B' )
	oModelC9W := oModel:GetModel( 'MODEL_C9W' ) 
	
	//³Busco a versao anterior do registro para gravacao do rastro³
	cVerAnt   	:= oModelC8B:GetValue( "C8B_VERSAO" )				
	cProtocolo	:= oModelC8B:GetValue( "C8B_PROTUL" )
	cEvento		:= oModelC8B:GetValue( "C8B_EVENTO" )   
	
	//³Neste momento eu gravo as informacoes que foram carregadas    ³
	//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
	//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
	//³ consideradas agora.					                         ³
	For nC8B := 1 to Len( oModelC8B:aDataModel[ 1 ] )
		aAdd( aGrava, { oModelC8B:aDataModel[ 1, nC8B, 1 ], oModelC8B:aDataModel[ 1, nC8B, 2 ] } )
	Next nC8B	 
	
	If C9W->(MsSeek(xFilial("C9W")+C8B->(C8B_ID + C8B_VERSAO) ) )
		For nX := 1 To oModel:GetModel( 'MODEL_C9W' ):Length() 
			oModel:GetModel( 'MODEL_C9W' ):GoLine(nX)
			
			If !oModel:GetModel( 'MODEL_C9W' ):IsDeleted()								
				aAdd (aGravaC9W ,{oModelC9W:GetValue('C9W_DTEXAM'),oModelC9W:GetValue('C9W_CODPRO')} )
			EndIf					
		Next nX
	EndIf
	
	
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
		
	For nX := 1 To Len( aGravaC9W )
		
		oModel:GetModel( 'MODEL_C9W' ):LVALID	:= .T.
		
		If nX > 1
			oModel:GetModel( 'MODEL_C9W' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_C9W", "C9W_DTEXAM", 		aGravaC9W[nX][1] )
		oModel:LoadValue( "MODEL_C9W", "C9W_CODPRO", 		aGravaC9W[nX][2] )						
	Next 		
																				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao que sera gravada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVersao := xFunGetVer()
	
	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_C8B", "C8B_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_C8B", "C8B_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_C8B", "C8B_PROTPN", cProtocolo )
	
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_C8B", "C8B_EVENTO", "E" )
	oModel:LoadValue( "MODEL_C8B", "C8B_ATIVO", "1" )
		
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_C8B', 'C8B' )	
	EndIf
	
	FwFormCommit( oModel )
	TAFAltStat( 'C8B',"6" )
	
End Transaction

Return ( .T. )
