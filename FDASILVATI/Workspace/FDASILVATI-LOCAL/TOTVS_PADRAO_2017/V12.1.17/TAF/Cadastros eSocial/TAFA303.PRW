#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA303.CH'     

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA303
Cadastro MVC para atender o registro S-1299 (Fechamento dos Eventos Periódicos) antigo S-1399 do e-Social.

@author Mick William da Silva
@since 21/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA303()

Local	oBrw as object

IF TafAtualizado()
	oBrw	:= FWmBrowse():New()

	oBrw:SetDescription( STR0013 ) //"Fechamento dos Eventos Periódicos" 
	oBrw:SetMenuDef( 'TAFA303' )
	
	oBrw:SetAlias( 'CUO' )
	oBrw:SetOnlyFields( { 'CUO_ID', 'CUO_INDAPU', 'CUO_PERAPU', 'CUO_IDRESP', 'CUO_PROTUL' } )
	
	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("CUO","TAFA303","S-1299"))
	Else
		oBrw:SetFilterDefault( "CUO_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	EndIf

	TafLegend(  1, "CUO" , @oBrw )
	
	oBrw:Activate()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Paulo Sérgio V.B. Santana
@since 10/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF303Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf303Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CUO', 'TAFA303' )" , "3" } )
Aadd( aFuncao, { "" , "Taf303Prg" , "4" } )   
Aadd( aFuncao, { "" , "TAFXmlLote( 'CUO', 'S-1299' , 'evtFechaEvPer' , 'TAF303Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'CUO' )" , "10" } )
	

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA303' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA303" , , aFuncao)
EndIf
Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model 

@author Paulo Sérgio V.B. Santana
@since 10/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruCUO as object
Local oModel 	 as object

oStruCUO := FWFormStruct( 1, 'CUO' )// Cria a estrutura a ser usada no Modelo de Dados
oModel := MPFormModel():New('TAFA303',,,{|oModel| SaveModel(oModel)} )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCUO:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_CUO', /*cOwner*/, oStruCUO)
oModel:GetModel( 'MODEL_CUO' ):SetPrimaryKey( { 'CUO_FILIAL' , 'CUO_ID', 'CUO_VERSAO' } )


Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View 

@author Mick William da Silva
@since 21/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		as object
Local oStruCUO	as object
Local oStruCUOp	as object
Local oView		as object

Local cCmpIden	as char
Local cCmpIden2	as char
Local cCmpIden3	as char
Local cCmpIden4	as char
Local cCmpIden5 as char

Local aCmpGrp		as array
Local nI			as numeric

oModel		:= FWLoadModel( 'TAFA303' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
oStruCUO	:= nil
oStruCUOp	:= Nil
oView		:= FWFormView():New()

cCmpIden	:= ""
cCmpIden2	:= ""
cCmpIden3	:= ""
cCmpIden4	:= ""
cCmpIden5 	:= ""

aCmpGrp	:= {}
nI			:= 0

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cCmpIden	:= "CUO_ID|CUO_INDAPU|CUO_PERAPU|"
cCmpIden2	:= "CUO_IDRESP|CUO_DESCRE|"
cCmpIden4	:= "CUO_REMUN|CUO_PAGDIV|CUO_AQPROD|CUO_COMPRD|CUO_COAVNP|CUO_COMPER|CUO_COSMVT|"
cCmpIden5	:= "CUO_PROTUL|" 

cCmpFil		:= cCmpIden+cCmpIden2+cCmpIden3+cCmpIden4
oStruCUO 	:= FwFormStruct( 2, "CUO", { |x| AllTrim( x ) + "|" $ cCmpFil } )

oStruCUOp	:= FwFormStruct( 2, "CUO", { |x| AllTrim( x ) + "|" $ cCmpIden5 } )

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruCUOp,"CUO")
EndIf
/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
//"Fechamento dos Eventos Periódicos"
oStruCUO:AddGroup( "GRP_FECHA_PERIODICOS", STR0013, "", 1 )//"Fechamento dos Eventos Periódicos" 

cCmpIden := "CUO_ID|CUO_INDAPU|CUO_PERAPU|"
aCmpGrp := StrToKarr( cCmpIden, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUO:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_FECHA_PERIODICOS" )
Next nI

//"Responsável pelas informações"
oStruCUO:AddGroup( "GRP_RESP_INFORMAÇÕES", STR0014, "", 1 )//"Responsável pelas informações" 

cCmpIden2 := "CUO_IDRESP|CUO_DESCRE|"
aCmpGrp := StrToKarr( cCmpIden2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUO:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_RESP_INFORMAÇÕES" )
Next nI

//"Informações do Fechamento"
oStruCUO:AddGroup( "GRP_INFO_FECHAMENTO", STR0022, "", 1 ) 

cCmpIden4 := "CUO_REMUN|CUO_PAGDIV|CUO_AQPROD|CUO_COMPRD|CUO_COAVNP|CUO_COMPER|CUO_COSMVT|"
aCmpGrp := StrToKarr( cCmpIden4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUO:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_INFO_FECHAMENTO" )
Next nI

oView:AddField( 'VIEW_CUO', oStruCUO , 'MODEL_CUO' )
oView:AddField( 'VIEW_CUOp', oStruCUOp, 'MODEL_CUO' )

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_CUOp', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:CreateHorizontalBox( 'PAINEL', 100 )
oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL' )
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0013 ) //"Fechamento dos Eventos Periódicos" 
oView:CreateHorizontalBox( 'PAINEL_01', 100,,, 'FOLDER_SUPERIOR', 'ABA01' )

If FindFunction("TafNmFolder")
	oView:AddSheet( 'FOLDER_SUPERIOR', "ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0019 ) //"Protocolo de Transmissão"
EndIf 

oView:CreateHorizontalBox( 'PAINEL_02', 100,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:SetOwnerView( 'VIEW_CUO' , 'PAINEL_01')
oView:SetOwnerView( 'VIEW_CUOp', 'PAINEL_02')


lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCUO, 'CUO')	
EndIf


Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Mick William da Silva
@since 21/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
                     
Local cVerAnt    	as char
Local cProtocolo	as char
Local cVersao		as char
Local cChvRegAnt	as char
Local cEvento		as char

Local nOperation 	as numeric
Local nlI			as numeric  
Local nlY   		as numeric  

Local aGrava     	as array
Local lRetorno	as logical

cVerAnt   	:= ""  
cProtocolo	:= ""
cVersao   	:= ""  
cChvRegAnt	:= ""
cEvento	:= ""

nOperation	:= oModel:GetOperation()
nlI 		:= 0
nlY   		:= 0   

aGrava    	:= {}
lRetorno	:= .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
	
		oModel:LoadValue( 'MODEL_CUO', 'CUO_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE
	    	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CUO->( DbSetOrder( 1 ) )
 	    If CUO->( MsSeek( xFilial( 'CUO' ) + FWFLDGET("CUO_ID") + FWFLDGET("CUO_VERSAO") +  '1' ) ) // Ja esta posicionado no registro correto
	    		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CUO->CUO_STATUS $ ( "4" )		
				oModel:SetErrorMessage(, , , , , STR0018, , , )//"Registro não pode ser alterado, pois o evento já se encontra na base do RET"
				lRetorno := .F.
			ElseIf CUO->CUO_STATUS == ( "2" )
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Endif
			
			If lRetorno
				FwFormCommit( oModel )
				TAFAltStat( "CUO", " " )
			Endif
		EndIf
	ElseIf nOperation == MODEL_OPERATION_DELETE 
		
		If CUO->CUO_STATUS == "4"
			oModel:SetErrorMessage(, , , , , xValStrEr("000783"), , , ) //"Registro não pode ser excluído, pois o evento já se encontra base do RET"  
			lRetorno := .F.
		Else
			cChvRegAnt := CUO->(CUO_ID + CUO_VERANT)

			If !Empty( cChvRegAnt )
				TAFAltStat( 'CUO', " " )
				FwFormCommit( oModel )
				If nOperation == MODEL_OPERATION_DELETE
					TAFRastro( 'CUO', 1, cChvRegAnt, .T. )
				EndIf
			Else
				oModel:DeActivate()
				oModel:SetOperation( 5 )
				oModel:Activate()
				FwFormCommit( oModel )
			EndIf
		Endif
		
	EndIf      
			
End Transaction 


Return ( lRetorno )


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF303Xml
Funcao de geracao do XML para atender o registro S-1299
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1299

@author Mick William da Silva
@since 21/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF303Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    as char
Local cLayout as char
Local cReg		as char
Local aMensal as array

cXml    := ""
cLayout := "1299"
cReg	 := "FechaEvPer"
aMensal := {CUO->CUO_INDAPU,Substr(CUO->CUO_PERAPU,1,4) + Iif(!Empty(Substr(CUO->CUO_PERAPU,5)),"-" + Substr(CUO->CUO_PERAPU,5),"")}

C2J->( DbSetOrder( 5 ) )
If C2J->( msSeek ( xFilial( "C2J" ) +CUO->( CUO_IDRESP ) ) )
	cXml +=	"<ideRespInf>"
	cXml +=		xTafTag("nmResp" 		, C2J->C2J_NOME , , .F. )
	cXml +=		xTafTag("cpfResp"		, C2J->C2J_CPF , , .F.  )
	cXml +=		xTafTag("telefone"	, AllTrim(C2J->C2J_DDD) + StrTran(C2J->C2J_FONE,"-","") , , .F. )
	cXml +=		xTafTag("email"		, C2J->C2J_EMAIL , , .T. )
	cXml +=	"</ideRespInf>"   
EndIf

cXml +=	"<infoFech>"

cXml +=		xTafTag( "evtRemun"			,xFunTrcSN(CUO->CUO_REMUN,1) 	, , .F. )
cXml +=		xTafTag( "evtPgtos"			,xFunTrcSN(CUO->CUO_PAGDIV,1)	, , .F. ) 
cXml +=		xTafTag( "evtAqProd"		,xFunTrcSN(CUO->CUO_AQPROD,1)	, , .F. )
cXml +=		xTafTag( "evtComProd"		,xFunTrcSN(CUO->CUO_COMPRD,1)	, , .F. )
cXml +=		xTafTag( "evtContratAvNP"	,xFunTrcSN(CUO->CUO_COAVNP,1)	, , .F. )
cXml +=		xTafTag( "evtInfoComplPer"	,xFunTrcSN(CUO->CUO_COMPER,1)	, , .F. )
cXml +=		xTafTag( "compSemMovto"	 	,Substr(CUO->CUO_COSMVT,1,4) + Iif(!Empty(Substr(CUO->CUO_COSMVT,5)),"-" + Substr(CUO->CUO_COSMVT,5),"") , , .T. )

cXml +=	"</infoFech>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml( cXml , "CUO" , cLayout , cReg , aMensal )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF303Grv    
Funcao de gravacao para atender o registro S-1299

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
Function TAF303Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd		as char
Local cCabec        	as char
Local cInconMsg  		as char
Local cPeriodo			as char
Local cChave			as char
Local cIndApur			as char
Local cId				as char
Local cChvRegAnt		as char

Local nIndChv			as numeric
Local nIndIDVer			as numeric
Local nlI           	as numeric
Local nSeqErrGrv  		as numeric

Local lRet 	    		as logical			
Local aIncons			as array	
Local aRules 	   		as array
Local aChave  			as array

Local oModel  			as object

Private lVldModel		as logical
Private oDados  		as object

Default cLayout			:= ""
Default nOpc 			:= 1 			
Default cFilEv 			:= ""			
Default oXML			:= Nil 			

cCmpsNoUpd	:= "|CUO_FILIAL|CUO_ID|CUO_VERSAO|CUO_VERANT|CUO_PROTPN|CUO_EVENTO|CUO_STATUS|CUO_ATIVO|"
cCabec    	:= "/eSocial/evtFechaEvPer"
cInconMsg 	:= ""
cPeriodo	:= ""
cChave		:= ""
cIndApur	:= ""
cId			:= ""
cChvRegAnt	:= ""

nIndChv		:= 5
nIndIDVer	:= 1
nlI       	:= 0  
nSeqErrGrv	:= 0

lRet 	   	:= .F. 
aIncons		:= {} 			
aRules 		:= {} 
aChave  	:= {} 

oModel  	:= Nil 

oDados  	:= Nil
lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.


oDados		:= oXML

//Chave do Registro
cPeriodo	:= FTafGetVal( cCabec + "/ideEvento/perApur", "C", .F., @aIncons, .F. )
cIndApur	:= FTafGetVal( cCabec + "/ideEvento/indApuracao", "C", .F., @aIncons, .F. )

Aadd( aChave, { "C", "CUO_INDAPU", cIndApur, .T. } )

If At("-", cPeriodo) > 0
	Aadd( aChave, {"C", "CUO_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
Else
	Aadd( aChave, {"C", "CUO_PERAPU", cPeriodo , .T.} ) 
EndIf

cChave	:= Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1] ) 
cChave	+= Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1] ) 

//Verifica se o evento ja existe na base
("CUO")->( DbSetOrder( nIndChv ) )
If ("CUO")->( MsSeek( xFilial("CUO") + cChave + '1' ) )
	If CUO->CUO_STATUS == '4'
		cId  := CUO->CUO_ID 
		cChvRegAnt := CUO->CUO_VERSAO
		FAltRegAnt( 'CUO', '2' )
	Else
		nOpc := 4
	EndIf
EndIf

Begin Transaction	
	
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "CUO", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA303", cCmpsNoUpd, nIndIDVer, .F.)
   	     			
   	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF303Rul( @cInconMsg , @nSeqErrGrv , @aIncons )					     		    	      	    		    		    		    		    																						        		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 
			
			If !Empty(cId)
				oModel:LoadValue( "MODEL_CUO", "CUO_ID", cId )	
				oModel:LoadValue( "MODEL_CUO", "CUO_VERANT", cChvRegAnt )
			EndIf
			
		   	oModel:LoadValue( "MODEL_CUO", "CUO_FILIAL", CUO->CUO_FILIAL )															
            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_CUO", aRules[ nlI , 01 ], FTafGetVal( aRules[ nlI , 02 ], aRules[nlI , 03], aRules[nlI , 04], @aIncons, .F., , aRules[ nlI , 01 ] ) )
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
/*/{Protheus.doc} TAF303Rul           

Regras para gravacao das informacoes do registro S-1299 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes


@author Paulo V.B. Santana
@since 15/01/2014
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF303Rul( cInconMsg , nSeqErrGrv , aIncons )
                                 
Local	aRull		as	array
Local	aInfComp	as	array          
Local	cCabec		as	char
Local	cPeriodo	as	char

aRull		:=	{}
aInfComp	:=	{}
cCabec		:=	"/eSocial/evtFechaEvPer"
cPeriodo	:=	FTafGetVal( "/eSocial/evtFechaEvPer/ideEvento/perApur" , "C" , .F. , , .F. )
				   			  			   			  
//Regras de Inclusao dos campos da tabela de Fechamento   

if oDados:XPathHasNode("/eSocial/evtFechaEvPer/ideEvento/indApuracao")                         
	Aadd( aRull, { "CUO_INDAPU",  "/eSocial/evtFechaEvPer/ideEvento/indApuracao", "C", .F. } )  				
Endif

if oDados:XPathHasNode("/eSocial/evtFechaEvPer/ideEvento/perApur")
	If At("-", cPeriodo) > 0
		Aadd( aRull, {"CUO_PERAPU", StrTran(cPeriodo, "-", "" ) ,"C",.T.} )	
	Else
		Aadd( aRull, {"CUO_PERAPU", cPeriodo ,"C", .T.} )		
	EndIf
EndIf

//Inclui em aInfComp informações que devem ser utilizadas quando for necessario incluir novo contabilista
Aadd( aInfComp , { 'C2J_NOME' , FTafGetVal( cCabec + "/ideRespInf/nmResp"	, "C", .F., @aIncons, .T.)})
Aadd( aInfComp , { 'C2J_FONE' , FTafGetVal( cCabec + "/ideRespInf/telefone"	, "C", .F., @aIncons, .T.)})
Aadd( aInfComp , { 'C2J_EMAIL', FTafGetVal( cCabec + "/ideRespInf/email"	, "C", .F., @aIncons, .F.)})

if oDados:XPathHasNode(cCabec + "/ideRespInf/cpfResp")	
	Aadd( aRull, { "CUO_IDRESP", FGetIdInt( "cpfResp" , "" , cCabec + "/ideRespInf/cpfResp" , , , aInfComp , @cInconMsg , @nSeqErrGrv ) , "C" , .T. } )
EndIf

if oDados:XPathHasNode(cCabec + "/infoFech/evtRemun")	
	Aadd( aRull, { "CUO_REMUN", +;
					    xFunTrcSN( TAFExisTag(cCabec + "/infoFech/evtRemun") , 2), "C", .T. } ) 
EndIf
if oDados:XPathHasNode(cCabec +"/infoFech/evtPgtos")
	Aadd( aRull, { "CUO_PAGDIV", +;    
						 xFunTrcSN( TAFExisTag(cCabec +"/infoFech/evtPgtos") , 2), "C", .T. } )     	       
EndIf

if oDados:XPathHasNode(cCabec +"/infoFech/evtAqProd")
	Aadd( aRull, { "CUO_AQPROD", +;    
						 xFunTrcSN( TAFExisTag(cCabec +"/infoFech/evtAqProd") , 2), "C", .T. } )
EndIf

if oDados:XPathHasNode(cCabec +"/infoFech/evtComProd")
	Aadd( aRull, { "CUO_COMPRD", +;    
						 xFunTrcSN( TAFExisTag(cCabec +"/infoFech/evtComProd") , 2), "C", .T. } )
EndIf

if oDados:XPathHasNode(cCabec +"/infoFech/evtContratAvNP")
	Aadd( aRull, { "CUO_COAVNP", +;    
						 xFunTrcSN( TAFExisTag(cCabec +"/infoFech/evtContratAvNP") , 2), "C", .T. } )
EndIf

if oDados:XPathHasNode(cCabec +"/infoFech/evtInfoComplPer")
	Aadd( aRull, { "CUO_COMPER", +;    
						 xFunTrcSN( TAFExisTag(cCabec +"/infoFech/evtInfoComplPer") , 2), "C", .T. } )
EndIf

if oDados:XPathHasNode(cCabec +"/infoFech/compSemMovto")
	If At("-", cPeriodo) > 0
		Aadd( aRull, {"CUO_COSMVT", StrTran(FTafGetVal(cCabec +"/infoFech/compSemMovto", "C", .F., , .F. ), "-", "" ) ,"C",.T.} )	
	Else
		Aadd( aRull, {"CUO_COSMVT", FTafGetVal(cCabec +"/infoFech/compSemMovto", "C", .F., , .F. ) ,"C", .T.} )		
	EndIf
EndIf    
				
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf303Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Paulo V.B. Santana
@since 13/01/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf303Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro		as array
Local aDadosUtil		as array  
Local cChave			as char
Local lAchou			as logical
Local i          		as numeric
Local aCampos 		as array

Default lJob   	:= .F. 
Default nRecno := (cAlias)->(Recno())

aLogErro		:= {} 
aDadosUtil	:= {}    
cChave		:= ""
lAchou		:= .F.
i          	:= 0  
aCampos 	:=	{	{ 	"C91", "CUO_REMUN" ,	2 },;	//S-1200 - Remuneração do Trabalhador
						{ 	"T3P", "CUO_PAGDIV",	2 },;	//S-1210 - Pagamentos de Rendimentos do Trabalho
                		{	"T3V", "CUO_COMPER", 4 },;	//S-1280 - Informações Complementares aos Eventos Periódicos
                		{	"CMR", "CUO_AQPROD",	2 },;	//S-1250 - Aquisição de Produção Rural
                		{	"T1M", "CUO_COMPRD", 2 },;	//S-1260 - Comercialização da Produção Rural Pessoa Física	
                		{	"T2A", "CUO_COAVNP",	2 }}	//S-1270 - Contratação de Trabalhadores Avulsos Não Portuários

If (CUO->CUO_STATUS $ (' 1'))
   
   //Valida o perApuracao
	If Empty(CUO->CUO_PERAPU)
		AADD(aLogErro,{"CUO_PERAPU","000010","CUO", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else	
		IF Empty(Substr(CUO->CUO_PERAPU,5,6))
			cDatAPU:= StoD(Substr(CUO->CUO_PERAPU,1,4)+ "01" + "01" )
		Else
			cDatAPU:= StoD(Substr(CUO->CUO_PERAPU,1,4)+ Substr(CUO->CUO_PERAPU,5,6) + "01" )
		Endif
		
	    aAdd(aDadosUtil, {cDatAPU, cDatAPU, CUO->CUO_FILIAL/*,CUO->CUO_INDFAP, CUO->CUO_INDAPU*/})  	    
	    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "CUO" )
	    
	    aDadosUtil := {}
	    aAdd(aDadosUtil, {CUO->CUO_PERAPU, cDatAPU,CUO->CUO_INDAPU,/*CUO->CUO_INDFAP*/,CUO->CUO_FILIAL})
	    xVldRegra("C9V","REGRA_VALIDA_FECHAMENTO_FOPAG",@aLogErro, aDadosUtil, "CUO" )
	        
	 	IF CUO->CUO_INDAPU == "1" .And. Empty(Substr(CUO->CUO_PERAPU,5,6))
			aAdd(aLogErro,{"CUO_PERAPU","000821","CUO",nRecno})		// "Indicativo de período de apuração(Ind.Per.Apur) igual à 1, o formato do Período de Solicitação(Per.Apuração) deve ser AAAA-MM (Ano e Mês)." 
		Elseif CUO->CUO_INDAPU == "2" .And. !(Empty(Substr(CUO->CUO_PERAPU,5,6)))
			aAdd(aLogErro,{"CUO_PERAPU","000822","CUO",nRecno}) // "Indicativo de período de apuração(Ind.Per.Apur) igual à 2, o formato do Período de Solicitação(Per.Apuração) deve ser AAAA (Ano)."
		EndIf	  
	      
		For i :=1 to len(aCampos)
			cAlias := aCampos[i][1]
			dbSelectarea(cAlias)
	    	(cAlias)->(dbSetorder(aCampos[i][3]))
	    	dbSeek(xFilial(cAlias)+alltrim(CUO->CUO_INDAPU)+alltrim(CUO->CUO_PERAPU))
 			
 			While !(cAlias)->(Eof()) .And. (cAlias)->&(cAlias + "_INDAPU") == Alltrim(CUO->CUO_INDAPU) .And. (cAlias)->&(cAlias + "_PERAPU") == Alltrim(CUO->CUO_PERAPU)
				If (cAlias)->&(cAlias + "_STATUS") == "4" .And. (cAlias)->&(cAlias + "_ATIVO") == "1"  
					lAchou := .T.
				EndIf			
				
				(cAlias)->(dbskip())	
			EndDo
				 
			/****************************************************************************************************************
	        ** É gerado  log de erro, caso NÃO ENCONTRE informações referente ao campo informado **
	        ** como "1=Sim", ou ENCONTRE informações referente ao campo informado como "2=Não   ** 
	        ****************************************************************************************************************/
		
			IF (&("CUO->"+aCampos[ i ][2]) =="1".and. !lAchou) .or. (&("CUO->"+aCampos[ i ][2]) =="2".and. lAchou)
				AADD(aLogErro,{aCampos[ i ][2],"000434","CUO", nRecno }) //"Não está refletindo a real situação do evento para o período solicitado"
			EndIf
			lAchou := .F.
			
		Next	
		
		IF Empty(CUO->CUO_COSMVT) .and. (CUO->CUO_REMUN == "2") .and. (CUO->CUO_PAGDIV == "2") .and. (CUO->CUO_AQPROD == "2") .and. (CUO->CUO_COMPRD == "2") .and. (CUO->CUO_COAVNP == "2") .and. (CUO->CUO_COMPER == "2")
			AADD(aLogErro,{"CUO_COSMVT","000823","CUO", nRecno }) // "Preenchimento obrigatório quando os campos Remuneração, Pagto Diver, Pag.Benefic, Aq.Prd.Rural, Com.Produção, Cont.NãoPort, InfoComplPer forem todos preenchidos com Não"
		EndIf
		                                         
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aLogErro)>0	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("CUO",.F.)
	    CUO->CUO_STATUS := "1" 
	    MsUnlock()    
	Else
		RecLock("CUO",.F.)
	    CUO->CUO_STATUS := "0" 
	    MsUnlock()        
	EndIf

Else
	AADD(aLogErro,{"CUO","000305", "CUO", nRecno })   
EndIf	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf	


Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf303Prg

Funcao que Mostra o pergunte e chama a geração automatica do registro.

@param
@return 
@author Leandro Prado 
@since 07/05/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf303Prg()
	If Pergunte("TAF303PER",.T.)
		Taf303Ger(ALLTRIM(STR(MV_PAR01)), ALLTRIM(MV_PAR02), .T.)        
	EndIf
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} Taf303Ger

Funcao que gera automaticamente um registro se baseando nas informações na base de dados.

@param cInd - Indicador do periodo (1 - Folha Mensal; 2 - Décimo Terceiro)
		cPer - Periodo
		lMsg - Mostra Msg caso já tenha fechamento para o periodo informado.
@return lRet - Falso se tiver fechamento para o período informado. True caso contrario.

@author Leandro Prado 
@since 07/05/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf303Ger(cInd, cPer, lMsg)
Local aCampos as array
Local i		as numeric
Local cChv		as char
Local cChvCmp	as char
Local lRet		as logical

Default cInd 	:= ""
Default cPer 	:= ""
Default lMsg 	:= .F.

aCampos 	:=	{	{ 	"C91", 2, "CUO_REMUN" ,	""		, "2"},;
						{ 	"T3P", 2, "CUO_PAGDIV",	""		, "2"},;
						{ 	"T3V", 4, "CUO_COMPER",	""		, "2"},;
						{	"CMR", 2, "CUO_AQPROD",	""		, "2"},;
						{	"T1M", 2, "CUO_COMPRD", ""   	, "2"},;
						{	"T2A", 2, "CUO_COAVNP",	""  	, "2" }}

i			:= 0
cChv		:= ""
cChvCmp	:= ""
lRet		:= .T.

("CUO")->(DbSetOrder(2))
If !("CUO")->(MsSeek(xFilial("CUO") + cInd + cPer + "1")) 
	For i := 1 to Len(aCampos)
		(aCampos[i, 1])->(DbSetOrder(aCampos[i,2]))
		If (aCampos[i, 1])->(MsSeek(xFilial(aCampos[i, 1]) + cInd + cPer)) 
			cChv := xFilial(aCampos[i, 1]) + cInd + cPer
			cChvCmp := xFilial(aCampos[i, 1]) + &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_INDAPU") + &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_PERAPU")
			While !(aCampos[i, 1])->(Eof()) .And. (cChv = cChvCmp)
				If &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_ATIVO") = '1' .And. &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_STATUS") $ ' 2349'
					aCampos[i, 5] := "1"
				EndIf
				(aCampos[i, 1])->(dbSkip())
				cChvCmp := xFilial(aCampos[i, 1]) + &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_INDAPU") + &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_PERAPU")
			EndDo
		EndIf
	Next	                 		
	
	Begin Transaction 
		If RecLock("CUO",.T.)
			CUO->CUO_FILIAL 	:= xFilial("CUO")
			CUO->CUO_ID 		:= GetSx8Num("CUO","CUO_ID")
			CUO->CUO_VERSAO	:= xFunGetVer()
			CUO->CUO_INDAPU 	:= cInd
			CUO->CUO_PERAPU 	:= cPer
			CUO->CUO_REMUN  	:= aCampos[1, 5]
			CUO->CUO_PAGDIV 	:= aCampos[2, 5]
			CUO->CUO_COMPER 	:= aCampos[3, 5]
			CUO->CUO_EVENTO 	:= "I"
			CUO->CUO_ATIVO  	:= "1"
			CUO->(MsUnlock())
		EndIf
	End Transaction
Else
	If lMsg
			Aviso( "Registro Existente", "Já existe registro ativo para esse período. Não será possível criar um registro automatico.", { "Fechar" } )
	EndIf
	lRet := .F.
EndIf


Return lRet
