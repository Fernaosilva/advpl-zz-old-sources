#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA412.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA412
Cadastro MVC de Contribuição Sindical Patronal - S-1300
 
@author Daniel Schmidt 
@since 07/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA412()

Local	oBrw	as object

oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 )	//"Contribuição Sindical Patronal"
oBrw:SetAlias( 'T3Z')
oBrw:SetMenuDef( 'TAFA412' )	

If FindFunction('TAFSetFilter')
	oBrw:SetFilterDefault(TAFBrwSetFilter("T3Z","TAFA412","S-1300"))
Else
	oBrw:SetFilterDefault( "T3Z_ATIVO == '1'" )
EndIf

TafLegend(2,"T3Z",@oBrw)
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Daniel Schmidt 
@since 07/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF412Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF412Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T3Z' )" , "10" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'T3Z', 'TAFA412' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'T3Z', 'TAFA412' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'T3Z', 'S-1300' , 'evtContrSindPatr' , 'TAF412Xml' )" , "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0002 Action "VIEWDEF.TAFA412" OPERATION 2 ACCESS 0 //"Visualizar"
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA412", "T3Z" )
    EndIf
    
Else
	aRotina := xFunMnuTAF( "TAFA412" , , aFuncao)
EndIf

Return( aRotina )

//------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Daniel Schmidt 
@since 07/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruT3Z	as object
Local oStruT2L	as object
LocaL oModel 		as object 

oStruT3Z	:= 	FWFormStruct( 1, 'T3Z' )
oStruT2L	:= 	FWFormStruct( 1, 'T2L' )
oModel 		:=  MPFormModel():New( 'TAFA412' , , , {|oModel| SaveModel( oModel ) } )  

// Adiciona ao modelo um componente de formulário
oModel:AddFields("MODEL_T3Z",/*cOwner*/,oStruT3Z)
oModel:GetModel("MODEL_T3Z"):SetPrimaryKey({"T3Z_FILIAL","T3Z_ID","T3Z_VERSAO"})

//Modelo de estabelecimento adquirente
oModel:AddGrid('MODEL_T2L', 'MODEL_T3Z', oStruT2L)
oModel:GetModel('MODEL_T2L'):SetOptional(.T.)
oModel:GetModel('MODEL_T2L'):SetUniqueLine({'T2L_CNPJSD', 'T2L_TPCONT'})
oModel:GetModel('MODEL_T2L'):SetMaxLine(999)

oModel:SetRelation('MODEL_T2L', {{'T2L_FILIAL' , 'xFilial( "T2L" )'}, {'T2L_ID' , 'T3Z_ID'}, {'T2L_VERSAO' , 'T3Z_VERSAO'}, {'T2L_INDAPU' , 'T3Z_INDAPU'}, {'T2L_PERAPU' , 'T3Z_PERAPU'}}, T2L->(IndexKey(1)))


Return oModel

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Daniel Schmidt 
@since 07/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel   	as object
Local oStruT3Za	as object
Local oStruT3Zb	as object
Local oStruT2L 	as object
Local oView    	as object
Local cCmpFil 	as char
Local nI       	as numeric
Local aCmpGrp   	as array
Local cGrpCom1, cGrpCom2 as char


oModel   	:= FWLoadModel( 'TAFA412' )
oStruT3Za	:= Nil
oStruT3Zb	:= Nil
oStruT2L 	:= FWFormStruct( 2, 'T2L' )
oView    	:= FWFormView():New()
cCmpFil  	:= ''
nI        	:= 0
aCmpGrp   	:= {}
cGrpCom1 	:= ""
cGrpCom2 	:= ""


oView:SetModel( oModel )

//GetTpReg(oModel)


//Informações de Apuração
cGrpCom1  := 'T3Z_ID|T3Z_VERSAO|T3Z_VERANT|T3Z_PROTPN|T3Z_EVENTO|T3Z_ATIVO|T3Z_INDAPU|T3Z_PERAPU|'
cCmpFil   := cGrpCom1 
oStruT3Za := FwFormStruct( 2, 'T3Z', {|x| AllTrim( x ) + "|" $ cCmpFil } )

//"Protocolo de Transmissão"
cGrpCom2 := 'T3Z_PROTUL|'
cCmpFil   := cGrpCom2
oStruT3Zb := FwFormStruct( 2, 'T3Z', {|x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
			      Grupo de campos da Aquisição de Produção Rural
-------------------------------------------------------------------------------------*/

oStruT3Za:AddGroup( "GRP_CONTRIBUICAO", STR0006, "", 1 ) //Informações de Apuração 

aCmpGrp := StrToKArr(cGrpCom1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT3Za:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRIBUICAO")
Next nI

If FindFunction('TafAjustRecibo')
	TafAjustRecibo(oStruT3Zb,"T3Z")
EndIf 

/*--------------------------------------------------------------------------------------------
									Esrutura da View
---------------------------------------------------------------------------------------------*/

oView:AddField( 'VIEW_T3Za', oStruT3Za, 'MODEL_T3Z' )

oView:AddField( 'VIEW_T3Zb', oStruT3Zb, 'MODEL_T3Z' )

If FindFunction('TafNmFolder')	
	oView:EnableTitleView( 'VIEW_T3Zb', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
Endif 

oView:AddGrid(  'VIEW_T2L', oStruT2L, 'MODEL_T2L' )
oView:EnableTitleView( 'VIEW_T2L', STR0007 ) //"Estabelecimento Adquirinte"

/*-----------------------------------------------------------------------------------
								Estrutura do Folder
-------------------------------------------------------------------------------------*/

oView:CreateHorizontalBox("PAINEL_SUPERIOR",100)
oView:CreateFolder("FOLDER_SUPERIOR","PAINEL_SUPERIOR")

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0001 )   //"Informação de Aquisição de Produção Rural"

If FindFunction('TafNmFolder')	
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0005 )   //"Protocolo de Transmissão"
EndIf 

oView:CreateHorizontalBox( 'T3Za',  020,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T2L' ,  080,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T3Zb',  100,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:SetOwnerView( "VIEW_T3Za", "T3Za")
oView:SetOwnerView( "VIEW_T3Zb", "T3Zb")
oView:SetOwnerView( "VIEW_T2L",  "T2L" )


lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruT3Za, 'T3Z')
EndIf

Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo
	
@Param  oModel -> Modelo de dados

@Return .T.

@author Daniel Schmidt 
@since 07/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )
	
Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cChvRegAnt 	as char
Local cEvento	   	as char

Local nOperation 	as numeric
Local nI         	as numeric
Local nT2L		   	as numeric

Local aCampos    	as array
Local aGrava     	as array
Local aGravaT2L  	as array

Local oModelT3Z	as object
Local oModelT2L	as object

Local lRetorno	as logical

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cChvRegAnt	:= ""
cEvento	:= ""

nOperation	:= oModel:GetOperation()
nI        	:= 0
nT2L		:= 0

aCampos  	:= {}
aGrava   	:= {}
aGravaT2L	:= {}

oModelT3Z	:= Nil
oModelT2L	:= Nil

lRetorno	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT
	
		oModel:LoadValue( "MODEL_T3Z", "T3Z_VERSAO", xFunGetVer() )	
		FwFormCommit( oModel )
		  
	//Alteração Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Posicionando no registro para que nao ocorra erros duranteo processo de validação
	    T3Z->( DbSetOrder( 4 ) )
	    If lGoExtemp .OR. T3Z->( MsSeek( xFilial( 'T3Z' ) + T3Z->T3Z_ID + '1' ) )		
			
			//Verifica se o evento ja foi trasmitido ao RET
		    If T3Z->T3Z_STATUS $ ( "4" )	    		
				
				//Carrego a Estrutura dos Models a serem gravados
				oModelT3Z := oModel:GetModel( "MODEL_T3Z" )
				oModelT2L := oModel:GetModel( "MODEL_T2L" )				
				
				//Guardo as informações do registro corrente para rastro do registro
				cVerAnt     	:= oModelT3Z:GetValue( "T3Z_VERSAO" )
				cProtocolo		:= oModelT3Z:GetValue( "T3Z_PROTUL" )
				cEvento		:= oModelT3Z:GetValue( "T3Z_EVENTO" )
	
				//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )
			                     
				For nI := 1 to Len( oModelT3Z:aDataModel[ 1 ] )
					Aadd( aGrava, { oModelT3Z:aDataModel[ 1, nI, 1 ], oModelT3Z:aDataModel[ 1, nI, 2 ] } )
				Next nI
				//------------------
							
				For nT2L := 1 To oModel:GetModel( 'MODEL_T2L' ):Length() 
					oModel:GetModel( 'MODEL_T2L' ):GoLine(nT2L)
											
					If !oModel:GetModel( 'MODEL_T2L' ):IsDeleted()
						aAdd (aGravaT2L ,{oModelT2L:GetValue("T2L_CNPJSD"),;
					 					  oModelT2L:GetValue("T2L_TPCONT"),;
										  oModelT2L:GetValue("T2L_VLRCS")} )
					EndIf
				Next 
	
				/*---------------------------------------------------------- 
				Seto o campo como Inativo e gravo a versao do novo registro
				no registro anterior                                       
				          
				ATENCAO -> A alteracao destes campos deve sempre estar     
				abaixo do Loop do For, pois devem substituir as informacoes
				que foram armazenadas no Loop acima 
				-----------------------------------------------------------*/                        
				FAltRegAnt( "T3Z", "2" )	
	
				/*----------------------------------------------------------
				Apos deixar o registro corrente como inativo eu seto a 
				operação de inclusão para o novo registro
				-----------------------------------------------------------*/
				oModel:DeActivate()
				oModel:SetOperation( 3 )
				oModel:Activate()
	
				/*----------------------------------------------------------
				Neste momento eu realizo a gravação de um novo registro idêntico
				ao original, apenas com as alterações nos campos modificados
				pelo usuário no cadastro
				-----------------------------------------------------------*/			
				//******************
				//Apuração
				//******************         		
				For nI := 1 to Len( aGrava )
					oModel:LoadValue( "MODEL_T3Z", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
				Next nI        
		                   
		       For nT2L := 1 to Len( aGravaT2L )
					If nT2L > 1
						oModel:GetModel( "MODEL_T2L" ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_T2L", "T2L_CNPJSD" , aGravaT2L[nT2L][1] )
					oModel:LoadValue( "MODEL_T2L", "T2L_TPCONT" , aGravaT2L[nT2L][2] )
					oModel:LoadValue( "MODEL_T2L", "T2L_VLRCS"	, aGravaT2L[nT2L][3] )
		        Next nT2L            
		        
				//Busco a nova versao do registro
				cVersao := xFunGetVer()
	
				/*---------------------------------------------------------
				ATENCAO -> A alteracao destes campos deve sempre estar     
				abaixo do Loop do For, pois devem substituir as informacoes
				que foram armazenadas no Loop acima                        
				-----------------------------------------------------------*/
				oModel:LoadValue( "MODEL_T3Z", "T3Z_VERSAO", cVersao )
				oModel:LoadValue( "MODEL_T3Z", "T3Z_VERANT", cVerAnt )
				oModel:LoadValue( "MODEL_T3Z", "T3Z_PROTPN", cProtocolo )
				oModel:LoadValue( "MODEL_T3Z", "T3Z_PROTUL", "" )
				oModel:LoadValue( "MODEL_T3Z", "T3Z_EVENTO", "A" )
				
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "T3Z"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T3Z', 'T3Z' )			
				Endif	
				
				FwFormCommit( oModel )
				TAFAltStat( 'T3Z', " " )  
			ElseIf	T3Z->T3Z_STATUS == "2"                                                                 
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf T3Z->T3Z_STATUS == "6"                                                                                                                                                                                                                                                                                                                               
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			Elseif T3Z->T3Z_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
				lRetorno:= .F.
			Else				
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T3Z', 'T3Z' )			
				Endif	
			
				FwFormCommit( oModel )
				TAFAltStat( 'T3Z', " " )  
			EndIf
		EndIf
	
	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE	  

		cChvRegAnt := T3Z->(T3Z_ID + T3Z_VERANT)              
											
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'T3Z', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If T3Z->T3Z_EVENTO == "A" .Or. T3Z->T3Z_EVENTO == "E"
					TAFRastro( 'T3Z', 1, cChvRegAnt, .T. )
				EndIf
			EndIf
		Else
			oModel:DeActivate() 
   			oModel:SetOperation( 5 )        
   			oModel:Activate() 
   			FwFormCommit( oModel )
		EndIf

	EndIf
	
End Transaction

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF412Grv    
Funcao de gravacao para atender o registro S-2100

@Param:
cLayout -  Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
            alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
            tratamentos de acordo com o layout que esta sendo enviado.
            
nOpc    -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )

cFilEv  -  Filial do ERP para onde as informacoes deverao ser importadas

oXML    -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
		  informacoes foram gravadas no banco de dados
		  
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Daniel Schmidt 
@since 07/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF412Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd	as char
Local cCabec 		as char
Local cPeriodo 	as char
Local cChave   	as char
Local cCodEvent	as char

Local nI         	as numeric
Local nJ         	as numeric

Local lRet       	as logical

Local aIncons   	as array
Local aRulesCad  	as array
Local aChave     	as array

Local oModel     	as object

Private lVldModel	as logical
Private oDados   	as object

Default cLayout  	:= "1300"
Default nOpc     	:= 1
Default cFilEv  	:= ""
Default oXML    	:= Nil
Default cOwner	:= ""

cCmpsNoUpd	:= "|T3Z_FILIAL|T3Z_ID|T3Z_VERSAO|T3Z_VERANT|T3Z_PROTUL|T3Z_PROTPN|T3Z_EVENTO|T3Z_STATUS|T3Z_ATIVO|"
cCabec 	:= "/eSocial/evtContrSindPatr"
cPeriodo 	:= ""
cChave   	:= ""
cCodEvent	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nI        	:= 0
nJ        	:= 0

lRet      	:= .F.

aIncons   	:= {}
aRulesCad 	:= {}
aChave    	:= {}

oModel    	:= Nil

lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados    	:= oXML

cPeriodo	:= FTafGetVal( cCabec + "/ideEvento/perApur", "C", .F., @aIncons, .F. )

Aadd( aChave, {"C", "T3Z_INDAPU", FTafGetVal( cCabec + "/ideEvento/indApuracao", "C", .F., @aIncons, .F. )  , .T.} )
cChave := Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1])
		
 
If At("-", cPeriodo) > 0
	Aadd( aChave, {"C", "T3Z_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])
Else
	Aadd( aChave, {"C", "T3Z_PERAPU", cPeriodo  , .T.} )
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])
EndIf
	
//Verifica se o evento ja existe na base
("T3Z")->( DbSetOrder( 2 ) )
If ("T3Z")->( MsSeek( FTafGetFil( cFilEv , @aIncons , "T3Z" ) + cChave + '1' ) )
	If !T3Z->T3Z_STATUS $ ( "2|4|6|" )
		nOpc := 4
	EndIf
EndIf
	
	
Begin Transaction

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "T3Z", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA412", cCmpsNoUpd , , , , )
								
		//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
		aRulesCad := TAF412Rul( cCabec, cLayout, cCodEvent, cOwner )
				
						
		//Quando se tratar de uma Exclusao direta apenas preciso realizar
		//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
		If nOpc <> 5
				
			oModel:LoadValue( "MODEL_T3Z", "T3Z_FILIAL", T3Z->T3Z_FILIAL )
			
			//Rodo o aRulesCad para gravar as informacoes
			For nI := 1 to Len( aRulesCad )
				oModel:LoadValue( "MODEL_T3Z", aRulesCad[ nI, 01 ], FTafGetVal( aRulesCad[ nI, 02 ], aRulesCad[nI, 03], aRulesCad[nI, 04], @aIncons, .F. ) )
			Next nI
													
			//Quando se trata de uma alteracao, deleto todas as linhas do Grid 		
			If nOpc == 4
				For nJ := 1 to oModel:GetModel( "MODEL_T2L" ):Length()
					oModel:GetModel( "MODEL_T2L" ):GoLine(nJ)
					oModel:GetModel( "MODEL_T2L" ):DeleteLine()
				Next nJ
			EndIf

			//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
			nJ := 1
			While oDados:XPathHasNode(cCabec + "/contribSind[" + cValToChar(nJ)+ "]" )
				
				If nOpc == 4 .or. nJ > 1
					oModel:GetModel( "MODEL_T2L" ):lValid:= .T.
					oModel:GetModel( "MODEL_T2L" ):AddLine()
				EndIf
						
				if oDados:XPathHasNode( cCabec + "/contribSind[" + cValToChar(nJ)+ "]/cnpjSindic")
					oModel:LoadValue( "MODEL_T2L", "T2L_CNPJSD" ,	FTafGetVal( cCabec + "/contribSind[" + cValToChar(nJ)+ "]/cnpjSindic",	  "C", .F., @aIncons, .F. ) )
				EndIf
				if oDados:XPathHasNode( cCabec + "/contribSind[" + cValToChar(nJ)+ "]/tpContribSind")
					oModel:LoadValue( "MODEL_T2L", "T2L_TPCONT",	FTafGetVal( cCabec + "/contribSind[" + cValToChar(nJ)+ "]/tpContribSind",	  "C", .F., @aIncons, .F. ) )
				EndIf
						 						
				If oDados:XPathHasNode( cCabec + "/contribSind[" + cValToChar(nJ)+ "]/vlrContribSind")
					oModel:LoadValue( "MODEL_T2L", "T2L_VLRCS",	FTafGetVal( cCabec + "/contribSind[" + cValToChar(nJ)+ "]/vlrContribSind",  "N", .F., @aIncons, .F. ) )
				Endif
 						
				nJ ++
			EndDo
			//----------
																										
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetiva a operacao desejada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aIncons)
			If TafFormCommit( oModel )
				Aadd(aIncons, "ERRO19")
			Else
				lRet := .T.
			EndIf
		Else			
			DisarmTransaction()	
		EndIf	

		oModel:DeActivate()
		If FindFunction('TafClearModel')
			TafClearModel(oModel)
		EndIf
	
	EndIf

End Transaction
	
//Zerando os arrays e os Objetos utilizados no processamento
aSize( aRulesCad, 0 )
aRulesCad := Nil
	
aSize( aChave, 0 )
aChave := Nil
	
Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF412Rul
Regras para gravacao das informacoes de trabalhador do cadastro dos registros S1300

@Param
aRull  - Regras para a gravacao das informacoes
cCabecTrab - Cabecalho de busca das informacoes no Xml
cLayout - Numero do evento do eSocial

@Return
aRull - Array com as regras do cadastro para integração

@author Daniel Schmidt 
@since 07/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF412Rul( cCabec, cLayout, cCodEvent, cOwner )

Local aRull 		as array
Local cPeriodo 	as char

Default cCabec	:= ""
Default cLayout	:= ""
Default cCodEvent	:= ""
Default cOwner	:= ""

aRull 		:= {}
cPeriodo	:= ""

//**********************************
//eSocial/evtContrSindPatr/ideEvento/
//**********************************	
If TafXNode( oDados, cCodEvent, cOwner,( "/eSocial/evtContrSindPatr/ideEvento/indApuracao" ) )
	Aadd( aRull, { "T3Z_INDAPU", "/eSocial/evtContrSindPatr/ideEvento/indApuracao", 		"C",  .F. } )		//indApuracao
EndIf

If TafXNode( oDados, cCodEvent, cOwner,( "/eSocial/evtContrSindPatr/ideEvento/perApur" ) )
	cPeriodo	:= FTafGetVal("/eSocial/evtContrSindPatr/ideEvento/perApur", "C", .F.,, .F. )
	
	If At("-", cPeriodo) > 0
		Aadd( aRull, {"T3Z_PERAPU", StrTran(cPeriodo, "-", "" ) ,"C",.T.} )	
	Else
		Aadd( aRull, {"T3Z_PERAPU", cPeriodo ,"C", .T.} )		
	EndIf
EndIf

Return( aRull )

//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF412Xml
Retorna o Xml do Registro Posicionado 
	
@author Daniel Schmidt 
@since 07/01/2016
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-1300

/*/
//-------------------------------------------------------------------
Function TAF412Xml(cAlias,nRecno,nOpc,lJob)

	Local cXml    	as char
	Local cLayout 	as char
	Local cReg    	as char
	Local aMensal		as array
	
	Default lJob 		:= .F.
	Default cAlias 	:= "T3Z"
	Default nRecno	:= 1
	Default nOpc		:= 1
	
	cXml    	:= ""
	cLayout 	:= "1300"
	cReg    	:= "ContrSindPatr" 
	aMensal	:= {}

	AADD(aMensal,T3Z->T3Z_INDAPU) 
		
	If Len(Alltrim(T3Z->T3Z_PERAPU)) <= 4
		AADD(aMensal,T3Z->T3Z_PERAPU)  
	Else
		AADD(aMensal,substr(T3Z->T3Z_PERAPU, 1, 4) + '-' + substr(T3Z->T3Z_PERAPU, 5, 2) )
	EndIf 


	DBSelectArea( "T2L" )
	T2L->( DBSetOrder( 1 ))		
	If T2L->(MsSeek(xFilial("T2L") + T3Z->( T3Z_ID + T3Z_VERSAO ) ) )

		While T2L->(!Eof()) .and. T2L->(T2L_FILIAL + T2L_ID + T2L_VERSAO) == xFilial("T2L") + (cAlias)->( &( cAlias + "_ID" ) + &( cAlias + "_VERSAO" ) )
		
			cXml +=		"<contribSind>"	
			cXml +=			xTafTag("cnpjSindic", 		T2L->T2L_CNPJSD)
			cXml +=			xTafTag("tpContribSind", 	T2L->T2L_TPCONT)
			cXml +=			xTafTag("vlrContribSind",	T2L->T2L_VLRCS,PesqPict("T2L","T2L_VLRCS") )
			cXml +=		"</contribSind>"	

		T2L->(DBSkip())
	   EndDo

	EndIf

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Estrutura do cabecalho³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cXml := xTafCabXml(cXml,"T3Z",cLayout,cReg, aMensal)
	
	
	T3Z->(DbCloseArea())
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Executa gravacao do registro³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !lJob
		xTafGerXml(cXml,cLayout)
	EndIf
	
Return(cXml)

 
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TAF412Vld

@author Daniel Schmidt 
@since 29/12/2015
@version 1.0
/*/                                                                                                                                          
//------------------------------------------------------------------------------------
Function TAF412Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro   as array
Local aDadosUtil as array
Local aAreaT3Q	as array
Local cStatus    as char
Local cIdNtJur    as char
Local cNatJur	  	 as char
Local lOrgPub	 	as logical  
Local lValida   as logical  

Default lJob := .F.

aLogErro   := {}
aDadosUtil := {}
aAreaT3Q	:= {}
cStatus    := ""
cIdNtJur   	:= ""
cNatJur	  	:= ""
lOrgPub	 	:= ""    
lValida    := T3Z->T3Z_STATUS $ ( " |1" )

//verificar se Orgão Público
cIdNtJur := Posicione("C1E",3,xFilial("C1E")+SM0->M0_CODFIL+"1","C1E_NATJUR")  
cNatJur  := Posicione("C8P",1,xFilial("C8P")+cIdNtJur,"C8P_CODIGO")          
lOrgPub	 := cNatJur $ "1015|1040|1074|1163"


//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T3Z->( Recno() )

If !lValida
	aAdd( aLogErro, { "T3Z_ID", "000305", "T3Z", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	
	("T2L")->( DbSetOrder( 1 ) )

	cT2LKey := T3Z->T3Z_ID+T3Z->T3Z_VERSAO
			
	If T2L->( MsSeek( xFilial("T2L") + cT2LKey ) )
		//Laço para geração dos registros filhos
		While T2L->(!Eof()) .And. (xFilial("T2L")+T2L->T2L_ID+T2L->T2L_VERSAO == xFilial("T3Z")+T3Z->T3Z_ID+T3Z->T3Z_VERSAO)
	
			//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
			//Validação dos campos
			//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
			//*******************************************************
			//eSocial/evtContrSindPatr/contribSind/cnpjSindic
			//*******************************************************	
			If Empty(T2L->T2L_CNPJSD)
				aAdd( aLogErro, { "T2L_CNPJSD", "000010", "T3Z", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If!CGC(T2L->T2L_CNPJSD,,.F.)
					aAdd(aLogErro,{"T2L_CNPJSD","000651","T3Z",nRecno}) //"O CNPJ é inválido."
				EndIf	
			EndIf
			//-------------------------------------------------------
		
			//*******************************************************
			//eSocial/evtContrSindPatr/contribSind/tpContribSind
			//*******************************************************
			If Empty(T2L->T2L_TPCONT)
				aAdd( aLogErro, { "T2L_TPCONT", "000010", "T3Z", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(T2L->T2L_TPCONT $ ("1|2|3|4|"))
					aAdd( aLogErro, { "T2L_TPCONT", "000006", "T3Z", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
			
			//-------------------------------------------------------
		
			//*******************************************************
			//eSocial/evtContrSindPatr/contribSind/vlrContribSind
			//*******************************************************
			If Empty(T2L->T2L_VLRCS)
				aAdd( aLogErro, { "T2L_VLRCS", "000010", "T3Z", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If T2L->T2L_VLRCS < 0
					aAdd( aLogErro, { "T2L_CNPJSD", "000836", "T3Z", nRecno } ) //O valor da contribuição sindical devida deve ser maior que 0 (zero).
				EndIf
			EndIf
			//-------------------------------------------------------	
			//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&		
		T2L->( DbSkip() )
		EndDo	
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif( Len( aLogErro ) > 0, "1", "0" )

	If RecLock( "T3Z", .F. )
		T3Z->T3Z_STATUS := cStatus
		T3Z->( MsUnlock() )
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr( aLogErro )
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que 

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local cVerAnt    as char
Local cProtocolo   as char
Local cVersao     as char
Local cChvRegAnt   as char
Local cEvento	   as char
Local cId		   as char

Local nOperation 	as numeric
Local nI,nT2L    	as numeric

Local aCampos    	as array
Local aGrava    	as array
Local aGravaT2L  	as array

Local oModelT3Z  	as object
Local oModelT2L  	as object

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cChvRegAnt	:= ""
cEvento	:= ""
cId		 	:= ""

nOperation	:= oModel:GetOperation()
nI 			:= 0
nT2L    	:= 0

aCampos    := {}
aGrava     := {}
aGravaT2L  := {}

oModelT3Z  := Nil
oModelT2L  := Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("T3Z")->( DBGoTo( nRecno ) )
					
	//Carrego a Estrutura dos Models a serem gravados
	oModelT3Z 	:= oModel:GetModel( "MODEL_T3Z" )
	oModelT2L	:= oModel:GetModel( "MODEL_T2L" )				
				
	//Guardo as informações do registro corrente para rastro do registro
	cVerAnt   	:= oModelT3Z:GetValue( "T3Z_VERSAO" )
	cProtocolo	:= oModelT3Z:GetValue( "T3Z_PROTUL" )
	cEvento	:= oModelT3Z:GetValue( "T3Z_EVENTO" )
	
	//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )
				                        
	For nI := 1 to Len( oModelT3Z:aDataModel[ 1 ] )
			Aadd( aGrava, { oModelT3Z:aDataModel[ 1, nI, 1 ], oModelT3Z:aDataModel[ 1, nI, 2 ] } )
	Next nI
	//------------------				
				
	For nT2L := 1 To oModel:GetModel( 'MODEL_T2L' ):Length() 
		oModel:GetModel( 'MODEL_T2L' ):GoLine(nT2L)
									
		If !oModel:GetModel( 'MODEL_T2L' ):IsDeleted()
			aAdd (aGravaT2L ,{oModelT2L:GetValue("T2L_CNPJSD"),;
		 					  oModelT2L:GetValue("T2L_TPCONT"),;
							  oModelT2L:GetValue("T2L_VLRCS")} )
		EndIf
	Next 
	
	/*---------------------------------------------------------- 
	Seto o campo como Inativo e gravo a versao do novo registro
	no registro anterior                                       
		          
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima 
	-----------------------------------------------------------*/                        
	FAltRegAnt( "T3Z", "2" )
	
	/*----------------------------------------------------------
	Apos deixar o registro corrente como inativo eu seto a 
	operação de inclusão para o novo registro
	-----------------------------------------------------------*/
	oModel:DeActivate()
	oModel:SetOperation( 3 )
	oModel:Activate()
	
	/*----------------------------------------------------------
	Neste momento eu realizo a gravação de um novo registro idêntico
	ao original, apenas com as alterações nos campos modificados
	pelo usuário no cadastro
	-----------------------------------------------------------*/			
	       		
	For nI := 1 to Len( aGrava )
		oModel:LoadValue( "MODEL_T3Z", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
	Next nI        
	                  
	For nT2L := 1 to Len( aGravaT2L )
		If nT2L > 1
			oModel:GetModel( "MODEL_T2L" ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T2L", "T2L_CNPJSD" , aGravaT2L[nT2L][1] )
		oModel:LoadValue( "MODEL_T2L", "T2L_TPCONT" , aGravaT2L[nT2L][2] )
		oModel:LoadValue( "MODEL_T2L", "T2L_VLRCS"  , aGravaT2L[nT2L][3] )
    Next nT2L            
	
	//Busco a nova versao do registro
	cVersao := xFunGetVer()
	
	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3Z", "T3Z_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_T3Z", "T3Z_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_T3Z", "T3Z_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_T3Z", "T3Z_PROTUL", "" )
		
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3Z", "T3Z_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T3Z", "T3Z_ATIVO", "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T3Z', 'T3Z' )	
	EndIf

	FwFormCommit( oModel )
	TAFAltStat( 'T3Z',"6" )
	
End Transaction

Return ( .T. )
