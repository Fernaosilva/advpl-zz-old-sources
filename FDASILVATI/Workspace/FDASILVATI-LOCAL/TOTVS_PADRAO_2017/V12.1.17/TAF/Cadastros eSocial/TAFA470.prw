#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA470.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA470
Cadastro MVC para atender o registro S-1207 (Benefícios previdenciários - RPPS) do e-Social.

@author denis.oliveira
@since 13/03/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA470()

Local oBrw			as object
Local cTitulo		as character 
Local cMensagem	as character

oBrw		:= FWmBrowse():New()
cTitulo	:= ""
cMensagem	:= ""

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0006 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0007 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription( STR0001 ) //Benefícios previdenciários - RPPS
	oBrw:SetAlias( 'T62')
	oBrw:SetMenuDef( 'TAFA470' )
	
	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("T62","TAFA470","S-1207"))
	Else
		oBrw:SetFilterDefault( "T62_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	EndIf

	TafLegend(2,"T62",@oBrw)
	
	oBrw:Activate()

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author denis.oliveira
@since 13/03/2017
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF470Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF470Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'T62', 'TAFA470' )" , "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'T62', 'S-1207' , 'evtBenPrRP' , 'TAF470Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T62' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA470' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA470" , , aFuncao)
EndIf

Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author denis.oliveira
@since 13/03/2017
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruT62 	:= Nil
Local oStruT63 	:= Nil
Local oStruT6O	:= Nil
Local oModel		:= Nil

oStruT62 := FWFormStruct( 1, 'T62' )// Cria a estrutura a ser usada no Modelo de Dados
oStruT63 := FWFormStruct( 1, 'T63' )
oStruT6O := FWFormStruct( 1, 'T6O' )

oModel	:= MPFormModel():New('TAFA470',,,{|oModel| SaveModel(oModel)} )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT62:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 	
	oStruT63:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 
	oStruT6O:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 	
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_T62', /*cOwner*/, oStruT62)

oModel:AddGrid('MODEL_T63', 'MODEL_T62',oStruT63)  
oModel:GetModel('MODEL_T63'):SetOptional( .T. )
oModel:GetModel('MODEL_T63'):SetUniqueLine({'T63_IDBENE'})
oModel:GetModel('MODEL_T63'):SetMaxLine(99)

oModel:AddGrid('MODEL_T6O', 'MODEL_T63', oStruT6O)
oModel:GetModel('MODEL_T6O'):SetOptional(.T.)
oModel:GetModel('MODEL_T6O'):SetUniqueLine({'T6O_IDRUBR'})
oModel:GetModel('MODEL_T6O'):SetMaxLine(99)

/*--------------------------------------------------------
        Abaixo realiza-se a amarração das tabelas
----------------------------------------------------------*/
// Define a chave única de gravação das informações
oModel:GetModel( 'MODEL_T62' ):SetPrimaryKey( { 'T62_FILIAL' , 'T62_ID', 'T62_VERSAO' } )

oModel:SetRelation( 'MODEL_T63', {{'T63_FILIAL',"xFilial('T63')" },{'T63_ID','T62_ID'},{'T63_VERSAO','T62_VERSAO'},{'T63_INDAPU','T62_INDAPU'},{'T63_PERAPU','T62_PERAPU'},{'T63_CPF','T62_CPF'}}, T63->( IndexKey(1)))
oModel:SetRelation( 'MODEL_T6O', {{'T6O_FILIAL',"xFilial('T6O')" },{'T6O_ID','T62_ID'},{'T6O_VERSAO','T62_VERSAO'},{'T6O_INDAPU','T62_INDAPU'},{'T6O_PERAPU','T62_PERAPU'},{'T6O_CPF','T62_CPF'},{'T6O_IDBENE','T63_IDBENE'} }, T6O->( IndexKey(1)))
    
                                                                                                                                                                         
Return oModel             

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author denis.oliveira
@since 13/03/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		:= Nil
Local oStruT62	:= Nil
Local oStruT63	:= Nil
Local oStruT6O	:= Nil

Local oView		:= Nil

oModel		:= FWLoadModel( 'TAFA470' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
oStruT62	:= FWFormStruct( 2, 'T62' )// Cria a estrutura a ser usada na View
oStruT63	:= FWFormStruct( 2, 'T63' )
oStruT6O	:= FWFormStruct( 2, 'T6O' )

oView		:= FWFormView():New()

oView:SetModel( oModel )
oView:SetContinuousForm()

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT62,"T62")
EndIf

/*-------------------------------------------
		     Esrutura da View
---------------------------------------------*/
// Cabeçalho
oView:AddField( 'VIEW_T62',oStruT62, 'MODEL_T62' )
oView:EnableTitleView( 'VIEW_T62',  STR0001 ) //Benefícios previdenciários - RPPS

// Grids
oView:AddGrid( 'VIEW_T63', oStruT63, 'MODEL_T63' )
oView:EnableTitleView( 'VIEW_T63',  STR0008 ) //Demonstrativos de Valores

oView:AddGrid( 'VIEW_T6O', oStruT6O, 'MODEL_T6O' )
oView:EnableTitleView( 'VIEW_T6O',  STR0009 ) //Detalhamento dos valores devidos ao beneficiário


/*-----------------------------------------
		   Estrutura do Folder
-------------------------------------------*/
oView:CreateHorizontalBox( 'FIELDST62', 20 )
oView:CreateHorizontalBox( 'GRIDT63',   40 )
oView:CreateHorizontalBox( 'GRIDT6O',   40 )


/*-----------------------------------------
  Amarração para exibição das informações
-------------------------------------------*/
oView:SetOwnerView( 'VIEW_T62', 'FIELDST62' )
oView:SetOwnerView( 'VIEW_T63', 'GRIDT63' ) 
oView:SetOwnerView( 'VIEW_T6O', 'GRIDT6O' ) 

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	
	xFunRmFStr(@oStruT62, 'T62')	
	xFunRmFStr(@oStruT63, 'T63')
	xFunRmFStr(@oStruT6O, 'T6O')
	
EndIf


Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author denis.oliveira
@since 08/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
                     
Local cVerAnt   	as character 
Local cProtocolo	as character
Local cVersao   	as character
Local cEvento		as character 
Local cChvRegAnt	as character

Local nOperation	as numeric
Local nlI			as numeric
Local nlY			as numeric
Local nT62			as numeric
Local nT63			as numeric 
Local nT6O			as numeric
Local nT6OAdd		as numeric

Local aGravaT62	as array
Local aGravaT63 	as array
Local aGravaT6O	as array

Local oModelT62 	as object
Local oModelT63 	as object
Local oModelT6O 	as object

Local lRetorno  	as logical

cVerAnt   	:= ""  
cProtocolo	:= ""
cVersao	:= ""
cEvento	:= ""  
cChvRegAnt	:= ""

nOperation	:= oModel:GetOperation()
nT62		:= 0  
nT63		:= 0   
nT6O		:= 0  
nT6OAdd	:= 0
nlI			:= 0
nlY			:= 0

aGravaT62	:= {}
aGravaT63 	:= {}
aGravaT6O 	:= {}

oModelT62 	:= Nil
oModelT63 	:= Nil
oModelT6O 	:= Nil

lRetorno  	:= .T.


Begin Transaction 
	
	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT
	
		oModel:LoadValue( 'MODEL_T62', 'T62_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	//Alteração Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    T62->( DbSetOrder( 3 ) )
	    If T62->( MsSeek( xFilial( 'T62' ) + FwFldGet('T62_ID')+ '1' ) )
	    	       	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If T62->T62_STATUS == "4" 
							    
				oModelT62	:= oModel:GetModel( 'MODEL_T62' ) 
				oModelT63	:= oModel:GetModel( 'MODEL_T63' ) 
				oModelT6O	:= oModel:GetModel( 'MODEL_T6O' ) 
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt		:= oModelT62:GetValue( "T62_VERSAO" )				
				cProtocolo		:= oModelT62:GetValue( "T62_PROTUL" )				
				cEvento		:= oModelT62:GetValue( "T62_EVENTO" )					
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelT62:aDataModel[ nlI ] )			
						Aadd( aGravaT62, { oModelT62:aDataModel[ nlI, nlY, 1 ], oModelT62:aDataModel[ nlI, nlY, 2 ] } )									
					Next
				Next	       						
				
				For nT63 := 1 To oModel:GetModel( 'MODEL_T63' ):Length()
					oModel:GetModel( 'MODEL_T63' ):Goline(nT63) 
		
					If !oModel:GetModel( 'MODEL_T63' ):IsDeleted()
						aAdd (aGravaT63, {oModelT63:GetValue('T63_IDBENE'),;
						    		       oModelT63:GetValue('T63_DEMPAG') }) 
						
						For nT6O := 1 To oModel:GetModel( 'MODEL_T6O' ):Length() 
							oModel:GetModel( 'MODEL_T6O' ):GoLine(nT6O)
							
							If !oModel:GetModel( 'MODEL_T6O' ):IsDeleted()
								aAdd (aGravaT6O, {oModelT63:GetValue('T63_IDBENE') ,;
												  oModelT6O:GetValue('T6O_IDRUBR') ,; 
							                 	  oModelT6O:GetValue('T6O_VLRRUB') }) 
							EndIf		
						
						Next // Fim - T6O
					EndIf
				
				Next // Fim - T63

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'T62', '2' )
			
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
				For nT62 := 1 to Len( aGravaT62 )
						oModel:LoadValue( "MODEL_T62", aGravaT62[ nT62, 1 ], aGravaT62[ nT62, 2 ] )
				Next nT62
					
				For nT63 := 1 To Len( aGravaT63 )
					oModel:GetModel( 'MODEL_T63' ):LVALID	:= .T.
		
					If nT63 > 1
						oModel:GetModel( 'MODEL_T63' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_T63", "T63_IDBENE", aGravaT63[nT63][1])	
					oModel:LoadValue( "MODEL_T63", "T63_DEMPAG", aGravaT63[nT63][2])	
							
					nT6OAdd := 1
					For nT6O := 1 To Len( aGravaT6O )
						// Grava apenas o T6O pertencente ao T63
						If aGravaT6O[nT6O][1] == aGravaT63[nT63][1]
							oModel:GetModel( 'MODEL_T6O' ):LVALID	:= .T.
		
							If nT6OAdd > 1
								oModel:GetModel( 'MODEL_T6O' ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_T6O", "T6O_IDRUBR", aGravaT6O[nT6O][2] )
							oModel:LoadValue( "MODEL_T6O", "T6O_VLRRUB", aGravaT6O[nT6O][3] )
		
							nT6OAdd++
						EndIf
			        Next // Fim - T6O
				
				Next // Fim - T63
				     
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()		 
				                                   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
				oModel:LoadValue( 'MODEL_T62', 'T62_VERSAO', cVersao )  
				oModel:LoadValue( 'MODEL_T62', 'T62_VERANT', cVerAnt )									          				    
				oModel:LoadValue( 'MODEL_T62', 'T62_PROTPN', cProtocolo )									          						
				oModel:LoadValue( 'MODEL_T62', 'T62_PROTUL', "" )									          				

				oModel:LoadValue( "MODEL_T62", "T62_EVENTO", "A" )
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "T62"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf
				
				FwFormCommit( oModel )
				TAFAltStat( 'T62', " " ) 					

			ElseIf	T62->T62_STATUS == "2"                                                                 
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf T62->T62_STATUS == "6"                                                                                                                                                                                                                                                                                                                               
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			Elseif T62->T62_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
				lRetorno:= .F.
			Else				
				FwFormCommit( oModel )
				TAFAltStat( 'T62', " " )  
			EndIf
		EndIf
		//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE	  

		cChvRegAnt := T62->(T62_ID + T62_VERANT)  	  

		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'T62', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If T62->T62_EVENTO == "A" .Or. T62->T62_EVENTO == "E"
					TAFRastro( 'T62', 1, cChvRegAnt, .T. )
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


Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF470Grv    
Funcao de gravacao para atender o registro S-1207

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

@author denis.oliveira
@since 13/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF470Grv( cLayout, nOpc, cFilEv, oXML, cOwner )    
        
Local cCmpsNoUpd	as character 
Local cCabec		as character 
Local cMensagem	as character 
Local cInconMsg 	as character 
Local cT63Path	as character 
Local cT6OPath	as character 
Local cEnter		as character 
Local cPeriodo	as character 
Local cChave		as character 
Local cCodEvent	as character

Local nIndChv		as numeric
Local nIndIDVer	as numeric
Local nlI       	as numeric
Local nlJ       	as numeric
Local nlX       	as numeric
Local nSeqErrGrv	as numeric

Local lRet 		as logical			
Local aIncons		as array		
Local aRules 	   	as array
Local aChave  	as array
Local oModel  	as object

Private lVldModel	as logical
Private oDados  	as object

Default cLayout	:= ""
Default nOpc		:= 0
Default cFilEv	:= ""
Default oXML		:= Nil
Default cOwner	:= ""

cCmpsNoUpd	:= "|T62_FILIAL|T62_ID|T62_VERSAO|T62_VERANT|T62_PROTPN|T62_EVENTO|T62_STATUS|T62_ATIVO|"
cCabec		:= "/eSocial/evtBenPrRP"
cMensagem	:= "" 
cInconMsg 	:= ""
cT63Path	:= ""
cT6OPath	:= ""
cEnter		:= Chr(13) + Chr(10)
cPeriodo	:= ""
cChave		:= ""
cCodEvent	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nIndChv	:= 2
nIndIDVer	:= 1
nlI       	:= 0
nlJ       	:= 0
nlX       	:= 0
nSeqErrGrv	:= 0

lRet 		:= .F. 			
aIncons	:= {} 			
aRules 	:= {} 
aChave  	:= {}
oModel  	:= Nil

lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados  	:= Nil

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")
	cMensagem := STR0006 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	oDados := oXML
	
	cPeriodo  := FTafGetVal( cCabec + "/ideEvento/perApur", "C", .F., @aIncons, .F. )
	
	//indApuracao
	Aadd( aChave, {"C", "T62_INDAPU", FTafGetVal( cCabec + "/ideEvento/indApuracao", "C", .F., @aIncons, .F. )  , .T.} ) 
	cChave += Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1])
	
	//perApur
	If At("-", cPeriodo) > 0
		Aadd( aChave, {"C", "T62_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
		cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])	
	Else
		Aadd( aChave, {"C", "T62_PERAPU", cPeriodo  , .T.} ) 
		cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])		
	EndIf
	
	//indApuracao
	Aadd( aChave, {"C", "T62_CPF", FTafGetVal( cCabec + "/ideBenef/cpfBenef", "C", .F., @aIncons, .F. )  , .T.} ) 
	cChave += Padr( aChave[ 3, 3 ], Tamsx3( aChave[ 3, 2 ])[1])	
	
	//Verifica se o evento ja existe na base
	("T62")->( DbSetOrder( 2 ) )
	If ("T62")->( MsSeek( FTafGetFil( cFilEv , @aIncons , "T62" ) + cChave + '1' ) )
		If !T62->T62_STATUS $ ( "2|4|6|" )
			nOpc := 4
		EndIf
	EndIf
	
	
	Begin Transaction	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( "T62", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA470", cCmpsNoUpd, nIndIDVer )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF470Rul( cCodEvent, cOwner )								                
																																											
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 

				oModel:LoadValue( "MODEL_T62", "T62_FILIAL", T62->T62_FILIAL )															
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
					oModel:LoadValue( "MODEL_T62", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
				Next			        							
			
				/*----------------------------------------------------------
							Informações do registro Filho T63
				----------------------------------------------------------*/
				//Deleto todas as linhas do Grid
				nlJ := 1
				cT63Path := cCabec + "/dmDev[" + cValToChar(nlJ)+ "]" 
	
				If nOpc == 4
					For nlJ := 1 to oModel:GetModel( "MODEL_T63" ):Length()
						oModel:GetModel( "MODEL_T63" ):GoLine(nlJ)
						oModel:GetModel( "MODEL_T63" ):DeleteLine()
					Next nlJ
				EndIf				
	
				//Rodo o XML parseado para gravar as novas informacoes no GRID
				nlJ := 1
				While oDados:XPathHasNode(cT63Path)
	
					If nOpc == 4 .or. nlJ > 1
						oModel:GetModel( "MODEL_T63" ):lValid:= .T.
						oModel:GetModel( "MODEL_T63" ):AddLine()
					EndIf
					
					//dmDev				
					If oDados:XPathHasNode(cT63Path + "/tpBenef") .OR. oDados:XPathHasNode(cT63Path + "/nrBenefic")
						oModel:LoadValue( "MODEL_T63", "T63_IDBENE", FGetIdInt( "tpBenef","nrBenefic", cT63Path + "/tpBenef", cT63Path + "/nrBenefic",,,@cInconMsg, @nSeqErrGrv)) 
					EndIF
					
					If oDados:XPathHasNode(cT63Path + "/ideDmDev")
						oModel:LoadValue( "MODEL_T63", "T63_DEMPAG", FTafGetVal( cT63Path + "/ideDmDev", "C", .F., @aIncons, .F. ) )
					EndIF
											
					/*----------------------------------------------------------
							Informações do registro Filho T6O
					----------------------------------------------------------*/
					//Deleto todas as linhas do Grid
					nlX := 1
					cT6OPath := cT63Path + "/itens[" + cValToChar(nlX)+ "]" 
		
					If nOpc == 4
						For nlX := 1 to oModel:GetModel( "MODEL_T6O" ):Length()
							oModel:GetModel( "MODEL_T6O" ):GoLine(nlX)
							oModel:GetModel( "MODEL_T6O" ):DeleteLine()
						Next nlX
					EndIf				
		
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nlX := 1
					While oDados:XPathHasNode(cT6OPath)
		
						If nOpc == 4 .or. nlX > 1
							oModel:GetModel( "MODEL_T6O" ):lValid:= .T.
							oModel:GetModel( "MODEL_T6O" ):AddLine()
						EndIf

						//itens
						If oDados:XPathHasNode(cT6OPath + "/codRubr")
							oModel:LoadValue( "MODEL_T6O", "T6O_IDRUBR", FGetIdInt( "codRubr",, cT6OPath + "/codRubr",,,,@cInconMsg, @nSeqErrGrv)) 
						EndIF
								
						If oDados:XPathHasNode(cT6OPath + "/vrRubr")
							oModel:LoadValue( "MODEL_T6O", "T6O_VLRRUB", FTafGetVal( cT6OPath + "/vrRubr", "N", .F., @aIncons, .F. ) )
						EndIF
										
						nlX ++
						cT6OPath := cT63Path + "/itens[" + cValToChar(nlX)+ "]" 
					EndDo
												
					nlJ ++
					cT63Path := cCabec + "/dmDev[" + cValToChar(nlJ)+ "]" 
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

EndIf

Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF470Rul           
Regras para gravacao das informacoes do registro S-1207 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author denis.oliveira
@since 13/03/2017
@version 1.0
/*/                        	
//-------------------------------------------------------------------
Static Function TAF470Rul( cCodEvent, cOwner )
                             
Local aRull		as array 
Local cCabec		as character
Local cPeriodo	as character

Default cCodEvent	:= ""
Default cOwner	:= ""

aRull		:= {}   
cCabec		:= "/eSocial/evtBenPrRP"
cPeriodo	:= ""

//-- ideBenef
If TafXNode( oDados, cCodEvent, cOwner,( cCabec + "/ideEvento/indApuracao" ) )
	Aadd( aRull, {"T62_INDAPU", cCabec + "/ideEvento/indApuracao","C",.F.} ) 	 	    
EndIf

If TafXNode( oDados, cCodEvent, cOwner,( cCabec + "/ideEvento/perApur" ) )
	cPeriodo	:= FTafGetVal( cCabec + "/ideEvento/perApur", "C", .F.,, .F. )

	If At("-", cPeriodo) > 0
		Aadd( aRull, {"T62_PERAPU", StrTran(cPeriodo, "-", "" ) ,"C",.T.} )	
	Else
		Aadd( aRull, {"T62_PERAPU", cPeriodo ,"C", .T.} )		
	EndIf     
EndIf 

If TafXNode( oDados, cCodEvent, cOwner,( cCabec + "/ideBenef/cpfBenef" ) )
	aAdd( aRull, { "T62_CPF", cCabec + "/ideBenef/cpfBenef", "C", .F. } ) //cpfBenef
EndIf
                    
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF470Xml
Funcao de geracao do XML para atender o registro S-1207
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1000

@author denis.oliveira
@since 13/03/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF470Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	as character
Local cLayout 	as character
Local cReg	  		as character
Local cInfEvt		as character
Local cIdTpBen 	as character
Local cIdNrBen 	as character

Local aMensal		as array

cXml    	:= ""
cLayout 	:= "1207"
cReg	  	:= "BenPrRP"
cInfEvt	:= T62->T62_VERSAO
cIdTpBen	:= ""
cIdNrBen 	:= ""

aMensal	:= {}

Default cAlias	:= ""
Default nRecno	:= 0
Default nOpc		:= 1
Default lJob		:= .F.


//-- Abro as tabelas
dbSelectArea("T5T")
T5T->( DBSetOrder(1) )

dbSelectArea("T5G")
T5G->( DBSetOrder(1) )

dbSelectArea("C8R")
C8R->( DBSetOrder(1) )


//*******************
//-- ideBenef
//*******************
cXml +=			"<ideBenef>"
cXml +=				xTafTag("cpfBenef"	,T62->T62_CPF)
cXml +=			"</ideBenef>"

//*******************
//-- dmDev
//*******************
If T63->(MsSeek(xFilial("T63") + T62->(T62_ID+T62_VERSAO) ))

	While !T63->(Eof()) .And. AllTrim(T63->(T63_ID+T63_VERSAO)) == AllTrim(T62->(T62_ID+T62_VERSAO))
	
		cXml +=		"<dmDev>"
		
		//-- Busco o Id do Tipo e Número de Benefício
		cIdTpBen := Posicione("T5T",3,xFilial("T5T")+T63->T63_IDBENE+"1","T5T_TPBENE")
		cIdNrBen := T5T->T5T_NUMBEN

		cXml +=		xTafTag("tpBenef"		,Posicione("T5G",1,xFilial("T5G")+cIdTpBen,"T5G_CODIGO"))
		cXml +=		xTafTag("nrBenefic" 	,cIdNrBen)
		cXml +=		xTafTag("ideDmDev"	,T63->T63_DEMPAG)
		
		//*******************
		//	 itens
		//*******************
		If T6O->(MsSeek(xFilial("T6O") + T63->(T63_ID+T63_VERSAO+T63_INDAPU+T63_PERAPU+T63_CPF+T63_IDBENE) ))
			While !T6O->(Eof()) .And. AllTrim(T6O->(T6O_ID+T6O_VERSAO+T6O_INDAPU+T6O_PERAPU+T6O_CPF+T6O_IDBENE)) == AllTrim(T63->(T63_ID+T63_VERSAO+T63_INDAPU+T63_PERAPU+T63_CPF+T63_IDBENE))                                                  
			
				cXml +=			"<itens>"
				cXml +=				xTafTag("codRubr"		,Posicione("C8R",5,xFilial("C8R")+T6O->T6O_IDRUBR+"1","C8R_CODRUB"))
				cXml +=				xTafTag("ideTabRubr"	,C8R->C8R_IDTBRU,,.T.)
				cXml +=				xTafTag("vrRubr"		,T6O->T6O_VLRRUB,PesqPict("T6O","T6O_VLRRUB"))	
				cXml +=			"</itens>"
				
				T6O->( dbSkip() )	
			EndDo
		EndIf
		
		cXml +=		"</dmDev>"
		
		T63->( dbSkip() )
	EndDo
	
EndIf	

//-- Gravo no array o indicativo e o período de apuração
If T62->T62_INDAPU == '1' //Mensal	 

	aAdd(aMensal,T62->T62_INDAPU) 
	aAdd(aMensal,Substr(T62->T62_PERAPU, 1, 4) + '-' + Substr(T62->T62_PERAPU, 5, 2) )


ElseIf T62->T62_INDAPU == '2' //Anual	
	
	aAdd(aMensal,T62->T62_INDAPU)  
	aAdd(aMensal,Alltrim(T62->T62_PERAPU))

Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T62", cLayout, cReg, aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf


Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF470Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author denis.oliveira
@since 13/03/2017
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF470Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro as array
                 
aLogErro	:= {} 
 
Default cAlias	:= ""
Default nRecno	:= 0	
Default nOpc		:= 0
Default lJob   	:= .F.

//-- Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T62->( Recno() )

//-- Abro as tabelas
DBSelectArea("T63")
DBSelectArea("T6O")
 
 
If (T62->T62_STATUS $ (' 1'))	     
	
	//indApuracao
	//-----------
	If Empty(T62->T62_INDAPU)
		AADD(aLogErro,{"T62_INDAPU","000010","T62", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	ElseIf !( T62->T62_INDAPU $ "1|2" )
		AADD(aLogErro,{"T62_INDAPU","000006","T62", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
	EndIf

	//perApuracao
	//-----------
	If Empty(T62->T62_PERAPU)
		AADD(aLogErro,{"T62_PERAPU","000010","T62", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If T62->T62_INDAPU == "1"
			If Len(AllTrim(T62->T62_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"T62_PERAPU","000318","T62", nRecno }) //STR0318 - "Informar o mês/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf T62->T62_INDAPU == "2"
			If Len(AllTrim(T62->T62_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"T62_PERAPU","000318","T62", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf
	
	//********************************************
	//eSocial/.../ideBenef 
	//********************************************
	//cpfBenef
	If Empty(T62->T62_CPF)
		aAdd(aLogErro,{"T62_CPF","000010","T62",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If !CGC(T62->T62_CPF,,.F.)
			aAdd(aLogErro,{"T62->T62_CPF","000646","T62",nRecno}) //"O CPF é inválido."
		EndIF
	EndIf    
	
	//********************************************
	//eSocial/.../dmDev
	//********************************************
	If T63->( MSSeek( xFilial("T63") + T62->(T62_ID+T62_VERSAO) ))		
		While T63->(!Eof()) .and. AllTrim(T63->(T63_ID+T63_VERSAO)) == AllTrim(T62->(T62_ID+T62_VERSAO))
	
			//tpBenef-nrBenefic
			If Empty(T63->T63_IDBENE)
				aAdd( aLogErro, { "T63_IDBENE", "000010", "T63", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "T5T", T63->T63_IDBENE, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T63_IDBENE", nRecno } )
			EndIf
		
			//ideDmDev
			If Empty(T63->T63_DEMPAG)
				aAdd( aLogErro, { "T63_DEMPAG", "000010", "T63", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			
			//********************************************
			//eSocial/.../dmDev/itens
			//********************************************
			If T6O->( MSSeek( xFilial("T6O") + T63->(T63_ID+T63_VERSAO+T63_INDAPU+T63_PERAPU+T63_CPF+T63_IDBENE) ))
				While T6O->(!Eof()) .and. AllTrim(T6O->(T6O_ID+T6O_VERSAO+T6O_INDAPU+T6O_PERAPU+T6O_CPF+T6O_IDBENE)) == AllTrim(T63->(T63_ID+T63_VERSAO+T63_INDAPU+T63_PERAPU+T63_CPF+T63_IDBENE))
				
					//codRubr-ideTabRubr
					If Empty(T6O->T6O_IDRUBR)
						aAdd(aLogErro,{"T6O_IDRUBR","000010","T6O",nRecno}) //Campo Inconsistente ou Vazio
					Else
						DBSelectArea("C8R")
						C8R->(DBSetOrder(5)) //C8R_FILIAL+C8R_ID+C8R_ATIVO
						
						IF C8R->(MSSeek(xFilial("C8R")+T6O->T6O_IDRUBR+"1"))
							If !(C8R->C8R_STATUS $ ("0|4|"))
								aAdd(aLogErro,{"T6O_IDRUBR","000882","T6O",nRecno})//"O código não é válido. Faça a validação no evento S-1010 - Tabela de Rubricas."
							EndIf
						Else 
							aAdd(aLogErro,{"T6O_IDRUBR","000889","T63",nRecno}) //"O código informado deve existir na tabela S-1010 - Tabela de Rubricas."
						EndIf
						
						C8R->(DbCloseArea())
					EndIf
					
					//vrRubr	
					If Empty(T6O->T6O_VLRRUB)
						aAdd(aLogErro,{"T6O_VLRRUB","000010","T6O",nRecno}) //Campo Inconsistente ou Vazio
					Else
						If ! T6O->T6O_VLRRUB > 0 
							aAdd(aLogErro,{"T6O_VLRRUB","000520","T6O",nRecno})  //"O valor informado no campo deve ser maior que 0 (zero)"	
						EndIf
					EndIf
					
					T6O->(DBSkip())
			
				EndDo
			EndIf
	
			T63->(DBSkip())
		
		EndDo
	EndIf
		
	//ATUALIZO O STATUS DO REGISTRO
	//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
	RecLock("T62",.F.)
	T62->T62_STATUS := Iif(Len(aLogErro) > 0, "1", "0") 
	T62->( MsUnlock() )    

Else

	AADD(aLogErro,{"T62_ID","000305","T62",nRecno })   

EndIf	

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	


Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera o evento de exclusão do evento

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author denis.oliveira
@Since 13/03/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local cVerAnt   	as character 
Local cProtocolo	as character
Local cVersao   	as character
Local cEvento		as character 
Local cChvRegAnt	as character

Local nOperation	as numeric
Local nT62			as numeric
Local nT63			as numeric 
Local nT6O			as numeric
Local nT6OAdd		as numeric
Local nlI			as numeric
Local nlY			as numeric

Local aGravaT62	as array
Local aGravaT63 	as array
Local aGravaT6O	as array

Local oModelT62 	as object
Local oModelT63 	as object
Local oModelT6O 	as object

Local lRetorno  	as logical

cVerAnt   	:= ""  
cProtocolo	:= ""
cVersao	:= ""
cEvento	:= ""  
cChvRegAnt	:= ""

nOperation	:= oModel:GetOperation()
nT62		:= 0  
nT63		:= 0   
nT6O		:= 0  
nT6OAdd	:= 0 
nlI 		:= 0
nlY			:= 0

aGravaT62	:= {}
aGravaT63 	:= {}
aGravaT6O 	:= {}

oModelT62 	:= Nil
oModelT63 	:= Nil
oModelT6O 	:= Nil

lRetorno  	:= .T.

Default oModel	:= Nil
Default nRecno	:= Nil
Default lRotExc	:= Nil


Begin Transaction

	//Posiciona o item
	("T62")->( DBGoTo( nRecno ) )
		
					
	//Carrego a Estrutura dos Models a serem gravados
	oModelT62	:= oModel:GetModel( 'MODEL_T62' ) 
	oModelT63	:= oModel:GetModel( 'MODEL_T63' ) 
	oModelT6O	:= oModel:GetModel( 'MODEL_T6O' ) 
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt	:= oModelT62:GetValue( "T62_VERSAO" )				
	cProtocolo	:= oModelT62:GetValue( "T62_PROTUL" )				
	cEvento	:= oModelT62:GetValue( "T62_EVENTO" )	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To 1
		For nlY := 1 To Len( oModelT62:aDataModel[ nlI ] )			
			Aadd( aGravaT62, { oModelT62:aDataModel[ nlI, nlY, 1 ], oModelT62:aDataModel[ nlI, nlY, 2 ] } )									
		Next
	Next	       						
				
	For nT63 := 1 To oModel:GetModel( 'MODEL_T63' ):Length()
		oModel:GetModel( 'MODEL_T63' ):Goline(nT63) 
		
		If !oModel:GetModel( 'MODEL_T63' ):IsDeleted()
			aAdd (aGravaT63, {oModelT63:GetValue('T63_IDBENE'),;
		        		       oModelT63:GetValue('T63_DEMPAG') }) 
						
			For nT6O := 1 To oModel:GetModel( 'MODEL_T6O' ):Length() 
				oModel:GetModel( 'MODEL_T6O' ):GoLine(nT6O)
							
				If !oModel:GetModel( 'MODEL_T6O' ):IsDeleted()
					aAdd (aGravaT6O, {oModelT63:GetValue('T63_IDBENE') ,;
				    			    	  oModelT6O:GetValue('T6O_IDRUBR') ,; 
							          	  oModelT6O:GetValue('T6O_VLRRUB') }) 
				EndIf		
						
			Next // Fim - T60
		EndIf
	
	Next // Fim - CMS

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( 'T62', '2' )
			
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
	For nT62 := 1 to Len( aGravaT62 )
		oModel:LoadValue( "MODEL_T62", aGravaT62[ nT62, 1 ], aGravaT62[ nT62, 2 ] )
	Next nT62
					
	For nT63 := 1 To Len( aGravaT63 )
		oModel:GetModel( 'MODEL_T63' ):LVALID	:= .T.
		
		If nT63 > 1
			oModel:GetModel( 'MODEL_T63' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T63", "T63_IDBENE", aGravaT63[nT63][1])	
		oModel:LoadValue( "MODEL_T63", "T63_DEMPAG", aGravaT63[nT63][2])	
							
		nT6OAdd := 1
		For nT6O := 1 To Len( aGravaT6O )
		// Grava apenas o T6O pertencente ao T63
			If aGravaT6O[nT6O][1] == aGravaT63[nT63][1]
				oModel:GetModel( 'MODEL_T6O' ):LVALID	:= .T.
		
				If nT6OAdd > 1
					oModel:GetModel( 'MODEL_T6O' ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_T6O", "T6O_IDRUBR", aGravaT6O[nT6O][2] )
				oModel:LoadValue( "MODEL_T6O", "T6O_VLRRUB", aGravaT6O[nT6O][3] )
		
				nT6OAdd++
			EndIf
		Next // Fim - T6O
	Next // Fim - T63


        
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao que sera gravada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVersao := xFunGetVer()		 
	                                       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ		
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
	oModel:LoadValue( 'MODEL_T62', 'T62_VERSAO', cVersao	)  
	oModel:LoadValue( 'MODEL_T62', 'T62_VERANT', cVerAnt	)									          				    
	oModel:LoadValue( 'MODEL_T62', 'T62_PROTPN', cProtocolo )									          						
	oModel:LoadValue( "MODEL_T62", "T62_PROTUL", "" )


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|Tratamento para que caso o Evento Anterior fosse de exclusão	 	|
	//|seta-se o novo evento como uma "nova inclusão", caso contrário o 	|
	//|evento passar a ser uma alteração										|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oModel:LoadValue( "MODEL_T62", "T62_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T62", "T62_ATIVO" , "1" )
	
	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	//³Gravo as informações e o status do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	FwFormCommit( oModel )
	TAFAltStat( 'T62',"6" )
		
	
End Transaction


Return ( .T. )

