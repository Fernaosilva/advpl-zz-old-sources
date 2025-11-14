#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA263.CH" 
//-------------------------------------------------------------------

/*/{Protheus.doc} TAFA263
Aviso Prévio (S-2250)

@author Anderson Costa
@since 10/09/2013
@version 1.0
/*/ 
//-------------------------------------------------------------------
Function TAFA263()

Private oBrw as object

oBrw :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //Afastamento Temporario
oBrw:SetAlias( 'CM8')
oBrw:SetMenuDef( 'TAFA263' )
oBrw:SetCacheView(.F.)
oBrw:DisableDetails()
oBrw:SetFilterDefault( "CM8_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

TafLegend(3,"CM8",@oBrw)

oBrw:Activate() 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF263Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf263Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CM8', 'TAFA263' )" , "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'CM8', 'S-2250' , 'evtAvPrevio' , 'TAF263Xml' )" , "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA263' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA263" , , aFuncao, ,STR0002,/*STR0003*/,STR0004) //"Retificar Evento" "Alterar Motivo" "Cancelar Aviso Prévio"
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCM8  as object
Local oModel    as object

oStruCM8  :=  FWFormStruct( 1, 'CM8' )
oModel    :=  MPFormModel():New( 'TAFA263' ,,,{|oModel| SaveModel(oModel)})

If Type("cOperEvnt") <> "U"
	If !(cOperEvnt == '1' .and. CM8->CM8_EVENTO == "I")
		oStrucm8:SetProperty( "CM8_TRABAL",MODEL_FIELD_WHEN,{|| .F. })
		oStrucm8:SetProperty( "CM8_DTRABA",MODEL_FIELD_WHEN,{|| .F. })
		oStrucm8:SetProperty( "CM8_DTAVIS",MODEL_FIELD_WHEN,{|| .F. })
		oStrucm8:SetProperty( "CM8_DTAFAS",MODEL_FIELD_WHEN,{|| .F. })
		oStrucm8:SetProperty( "CM8_TPAVIS",MODEL_FIELD_WHEN,{|| .F. })
	Elseif !(cOperEvnt == '1' .And. CM8->CM8_EVENTO == "F")
		oStrucm8:SetProperty( "CM8_DTCANC",MODEL_FIELD_WHEN,{|| .F. })
		oStrucm8:SetProperty( "CM8_MOTCAN",MODEL_FIELD_WHEN,{|| .F. })
	Endif
Endif

oModel:AddFields('MODEL_CM8', /*cOwner*/, oStruCM8)

oModel:GetModel('MODEL_CM8'):SetPrimaryKey({'CM8_FILIAL', 'CM8_ID', 'CM8_VERSAO'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   as object
Local oStruCM8 as object
Local oView    as object

oModel   := FWLoadModel( 'TAFA263' )
oStruCM8 := FWFormStruct( 2, 'CM8' )
oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CM8', oStruCM8, 'MODEL_CM8' )
oView:EnableTitleView( 'VIEW_CM8', STR0001)     //"Aviso Prévio e Cancelamento de Aviso Prévio"
                                           
oView:CreateHorizontalBox( 'FIELDSCM8', 100)  

oView:SetOwnerView( 'VIEW_CM8', 'FIELDSCM8' )

xFunRmFStr(oStruCM8, 'CM8')//Retira campos de controle da visualização da tela

Return oView
//-------------------------------------------------------------------	
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo	

@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0
		
@param  oModel - Modelo de dados
@return .T.
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation	as numeric
Local oModelCM8		as object
Local cVerAnt		as char 
Local cProtocolo	as char 
Local cVersao		as char   
Local cEvento		as char
Local cChvRegAnt	as char 
Local nX,nY			as numeric
Local aGrava	 	as array
Local lRetorno		as logical

nOperation	:= oModel:GetOperation()
oModelCM8	:= oModel:GetModel("MODEL_CM8") 
cVerAnt		:= ""  
cProtocolo	:= ""
cVersao		:= ""    
cEvento		:= "" 
cChvRegAnt	:= ""
nX		:= 0
nY		:= 0
aGrava	 	:= {}
lRetorno	:= .T.

Begin Transaction	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CM8', 'CM8_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel ) 
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CM8->( DbSetOrder( 4 ) )
	    If CM8->( MsSeek( xFilial( 'CM8' ) + M->CM8_ID + '1' ) )
    		If Type("cOperEvnt") <> "U"
				If cOperEvnt == '1'
					cEvento := CM8->CM8_EVENTO
				Else
					cEvento := "F" 
				Endif
			Endif 
			If CM8->CM8_STATUS == "4" 
			
				oModelCM8 := oModel:GetModel( 'MODEL_CM8' )  
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   	:= oModelCM8:GetValue( "CM8_VERSAO" )				
				cProtocolo	:= oModelCM8:GetValue( "CM8_PROTUL" )
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas    ³
				//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
				//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
				//³consideradas agora.					                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nX := 1 To 1
					For nY := 1 To Len( oModelCM8:aDataModel[ nX ] )			
						Aadd( aGrava, { oModelCM8:aDataModel[ nX, nY, 1 ], oModelCM8:aDataModel[ nX, nY, 2 ] } )									
					Next
				Next  
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'CM8', '2' ) 
					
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
					oModel:LoadValue( 'MODEL_CM8', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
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
				oModel:LoadValue( 'MODEL_CM8', 'CM8_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_CM8', 'CM8_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_CM8', 'CM8_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_CM8', 'CM8_PROTUL', "" )
					
			ElseIf CM8->CM8_STATUS == "2"
				TAFMsgVldOp( oModel, "2" )//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
				
			ElseIf CM8->CM8_STATUS == "6"
				TAFMsgVldOp( oModel, "6" )//"Registro não pode ser alterado. Aguardando processo de transmissão do evento de Exclusão S-3000"
				lRetorno := .F.
							
			ElseIf CM8->CM8_STATUS == "7"
				TAFMsgVldOp( oModel, "7" )//"Registro não pode ser alterado, pois o evento de exclusão já se encontra na base do RET"
				lRetorno := .F.
			
			EndIf 
			
			If lRetorno
				oModel:LoadValue( 'MODEL_CM8', 'CM8_EVENTO', cEvento )
				FwFormCommit( oModel )
			Endif
			
		EndIf
	
	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE	  

		cChvRegAnt := CM8->(CM8_ID + CM8_VERANT)              
										
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'CM8', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If CM8->CM8_EVENTO == "A" .Or. CM8->CM8_EVENTO == "E"
					TAFRastro( 'CM8', 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF263Vld	
@author Evandro dos Santos Oliveira
@since 28/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return: .T.
/*/
//-------------------------------------------------------------------
Function TAF263Vld(cAlias,nRecno,nOpc,lJob)
Local aDadosUtil	as array
Local aLogErro		as array 
Local aCampos   	as array
Local cStatus		as numeric
Local cChaveFun		as char
Local cCpf			as char

Default lJob := .F.

aDadosUtil	:= {}
aLogErro	:= {} 
aCampos   	:= {}
cStatus		:= 0 
cChaveFun	:= ""
cCpf			:= ""


//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM8->( Recno() )

If (CM8->CM8_STATUS) $ " |1"
	
	If nOpc <> 5	
	
		//ideVinculo - Trabalhador Com Vínculo 
		DBSelectArea("C9V")  
		C9V->(DBSetOrder(2))
		If !C9V->(MsSeek(CM8->CM8_FILIAL+CM8->CM8_TRABAL+"1"))
			aAdd(aLogErro,{"CM8_TRABAL","000010","CM8", nRecno }) //Campo Inconsistente ou Vazio		
		Else
		  	cChaveFun := C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO
		EndIf
		C9V->(DbCloseArea())	
			
		DBSelectArea("CUP")  	
		CUP->(DBSetOrder(1))
		//dtAvPrv
		If CUP->(MsSeek(cChaveFun))
			If CM8->CM8_DTAVIS < CUP->CUP_DTINVI
			 	aAdd(aLogErro,{"CM8_DTAVIS","000656","CM8", nRecno }) //STR0656 - "Deve ser uma data posterior a data de admissão."
			EndIf
		EndIf
		CUP->(DbCloseArea())
		
		//dtPrevDeslig 					
		If CM8->CM8_DTAFAS < CM8->CM8_DTAVIS 
			aAdd(aLogErro,{"CM8_DTAFAS"	,"000320","CM8",nRecno})	//STR0320 - Data projetada para o afastamento deve ser igual ou superior a data do Aviso Previo
		EndIf
		
		
		//tpAvPrevio	
		If !(CM8->CM8_TPAVIS $ "1|2|4|5|")
			aAdd(aLogErro,{"CM8_TPAVIS"	,"000006","CM8",nRecno})	//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
		EndIf
		
		//dtCancAvPrv
		//Deve ser uma data posterior a data do aviso prévio que está sendo cancelado.
		If !Empty(CM8->CM8_DTCANC)
			If CM8->CM8_DTCANC < CM8->CM8_DTAVIS 
				aAdd(aLogErro,{"CM8_DTCANC"	,"000914","CM8",nRecno})	//STR0914 - Data projetada para o afastamento deve ser igual ou superior a data do Aviso Previo
			EndIf
		EndIf
		
		//mtvCancAvPrevio
		If !Empty(CM8->CM8_MOTCAN)
			If !(CM8->CM8_MOTCAN $ "1|2|3|9|")
				aAdd(aLogErro,{"CM8_MOTCAN"	,"000006","CM8",nRecno})	//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
			EndIf
		EndIf
		
	EndIf
    
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	Begin Transaction 
		If RecLock("CM8",.F.)
			CM8->CM8_STATUS := cStatus
			CM8->(MsUnlock())
		EndIf
	End Transaction 
Else
	AADD(aLogErro,{"CM8","000305","CM8",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf
		
//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	
	
Return(aLogErro)


//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF263Xml
Retorna o Xml do Registro Posicionado 
	
@author Evandro dos Santos Oliveira
@since 28/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-2250 
/*/
//-------------------------------------------------------------------
Function TAF263Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	as char
Local cLayout 	as char
Local cReg    	as char

Default lJob 		:= .F.
Default cAlias 	:= "CM8"
Default nRecno	:= 1
Default nOpc		:= 1
	
cXml    	:= ""
cLayout 	:= "2250"
cReg    	:= "AvPrevio" 
	
DBSelectArea("C9V")  
C9V->(DBSetOrder(2))
C9V->(MsSeek(xFilial("CM8")+CM8->CM8_TRABAL+"1"))
cXml +=		"<ideVinculo>"    
cXml +=	    	xTafTag("cpfTrab",C9V->C9V_CPF)  
cXml +=			xTafTag("nisTrab",C9V->C9V_NIS)

cXml +=			xTafTag("matricula",C9V->C9V_MATRIC)	

cXml +=		"</ideVinculo>"
cXml +=		"<infoAvPrevio>"

If CM8->CM8_EVENTO <> "F"
	
	xTafTagGroup("detAvPrevio"	,{	{ "dtAvPrv"		,CM8->CM8_DTAVIS														 ,,.F. }; 
								  	,	{ "dtPrevDeslig"	,CM8->CM8_DTAFAS			                                  		 ,,.F. };
									,	{ "tpAvPrevio"	,CM8->CM8_TPAVIS		                                  			 ,,.F. };
									,	{ "observacao"	,CM8->CM8_OBSERV		                               				 ,,.T. }};
							  		,  @cXml )				

Else

	xTafTagGroup("cancAvPrevio"	,{	{ "dtCancAvPrv"		,CM8->CM8_DTCANC														 ,,.F. }; 
								  	,	{ "observacao"		,CM8->CM8_OBSERV			                                  		 ,,.T. };
									,	{ "mtvCancAvPrevio"	,CM8->CM8_MOTCAN		                                  			 ,,.F. }};
							  		,  @cXml )				
	
Endif
cXml +=		"</infoAvPrevio>"
	
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Estrutura do cabecalho³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cXml := xTafCabXml(cXml,"CM8",cLayout,cReg)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Executa gravacao do registro³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf
	
Return(cXml)
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF263Grv
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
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
Function TAF263Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd 	as char
Local cCabec     	as char
Local lRet       	as logical
Local aIncons    	as array
Local aRules     	as array
Local aChave     	as array
Local oModel        as object
Local nX			as numeric
Local nSeqErrGrv 	as numeric
Local cDtAvis		as char
Local cEvento		as char
Local cTagRecibo	as char
Local nIndChv		as numeric
Local cIDFunc		as char
Local cInconMsg		as char
Local lTransmit		as logical
Local cEvenOrig		as char
Local cErro 		as char
Local cErro1 		as char
Local cErro2		as char
	
Private oDados   	as object
Private lVldModel	as logical

Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
	
	
cCmpsNoUpd 	:= "|CM8_FILIAL|CM8_ID|CM8_VERSAO|CM8_VERANT|CM8_PROTUL|CM8_PROTPN|CM8_EVENTO|CM8_STATUS|CM8_ATIVO|"
cCabec     	:= "/eSocial/evtAvPrevio"
lRet       	:= .F.
aIncons    	:= {}
aRules     	:= {}
aChave     	:= {}
oModel     	:= Nil
nX			:= 0
nSeqErrGrv 	:= 0
cDtAvis		:= ""
cEvento		:= ""
cTagRecibo	:= cCabec + "/ideEvento/nrRecibo"
nIndChv		:= 3
cIDFunc		:= ""  
cInconMsg 	:= ""
lTransmit	:= .F.
cEvenOrig	:= ""
cErro 		:= "ERRO15" 
cErro1 		:= "ERRO18"
cErro2 		:= "000025"
oDados   	:= Nil
lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
	
	
oDados := oXML

If oDados:XPathHasNode( cTagRecibo  )
	cIdFunc	:= FGetIdInt( "cpfTrab/Recibo", "matricula/Recibo", cTagRecibo,cTagRecibo,,,@cInconMsg, @nSeqErrGrv)
	cDtAvis	:= Strtran( oDados:XPathGetNodeValue( cTagRecibo ),"-","" )
	cDtAvis	:= substr(cDtAvis,42)
Endif

IF Empty(cIDFunc)
	cIdFunc	:= FGetIdInt( "cpfTrab"	, "matricula", cCabec +"/ideVinculo/cpfTrab", cCabec + "/ideVinculo/matricula",,,@cInconMsg, @nSeqErrGrv)
	cDtAvis	:= FTafGetVal( cCabec + "/infoAvPrevio/detAvPrevio/dtAvPrv", 'C', .F., @aIncons, .F., '', '' )
	cDtAvis	:= StrTran( cDtAvis, "-", "" )
Endif

//Caso ocorra problema alimento o array aincons
if !empty(cInconMsg)
	Aadd( aIncons, cInconMsg )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aChave, { "C", "CM8_TRABAL" , cIdFunc, .T.} ) 

cChave	:= Padr( cIdFunc, Tamsx3( aChave[ 1, 2 ])[1] ) 

//Verifica se o evento ja existe na base
("CM8")->( DbSetOrder( nIndChv ) )
If ("CM8")->( MsSeek( xFilial("CM8") + cChave + '1' ) )
	nOpc := 4
	lTransmit 	:= IIF(CM8->CM8_STATUS == '4',.T.,.F.) 
	cEvenOrig	:= CM8->CM8_EVENTO //Evento Anterior
EndIf

If nOpc == 4 //Alteração
   If oDados:XPathHasNode( cCabec +  "/infoAvPrevio/detAvPrevio/dtAvPrv"  )
		If cEvenOrig	== "I"
			cEvento := "I"
		Else
			Aadd( aIncons, cErro1 ) //"Não é possível integrar este evento, pois existe um 'Cancelamento' ativo para o Afastamento."   
		Endif
	Else
		If lTransmit 
			cEvento := "F"
		Else
			If cEvenOrig	== "F"
				cEvento := "F"
			Else
				Aadd( aIncons, cErro2 ) //"Não é permitido a integração deste evento, enquanto outro estiver pendente de transmissão."
			Endif
		Endif	 					
	Endif	
Else

	If oDados:XPathHasNode( cCabec +  "/infoAvPrevio/detAvPrevio/dtAvPrv"  ) 
		cEvento := "I"
	Else
		cEvento := "F"
	Endif
Endif	

If nOpc <> 5
	
	Begin Transaction 
		If Empty(aIncons) .And. FTafVldOpe( "CM8", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA263", cCmpsNoUpd )
			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                    
			³Carrego array com os campos De/Para de gravacao das informacoes  ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			aRules := TAF263Rul(cCabec, @cInconMsg, @nSeqErrGrv, lTransmit, @oModel)
			
 			oModel:LoadValue( "MODEL_CM8", "CM8_FILIAL", xFilial("CM8") )															
	        oModel:LoadValue( "MODEL_CM8", "CM8_EVENTO", cEvento )															
	       	       			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Rodo o aRules para gravar as informacoes³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			For nX := 1 To Len( aRules )  
				If	aRules[ nX, 01 ] == "CM8_OBSERV" 
					If	!Empty( FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )	           					
						oModel:LoadValue( "MODEL_CM8", aRules[ nX, 01 ], FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
					Else
						If !Empty(CM8->CM8_OBSERV)
							oModel:LoadValue( "MODEL_CM8", "CM8_OBSERV",	CM8->CM8_OBSERV)
						Endif
					Endif
				Else
					oModel:LoadValue( "MODEL_CM8", aRules[ nX, 01 ], FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
				Endif
			Next 
	
			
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
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil
	
Return { lRet, aIncons } 
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF263Rul
Regras para gravacao das informacoes do registro S-2250 do E-Social
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0
		
@return
aRull  - Regras para a gravacao das informacoes
/*/
//-------------------------------------------------------------------
Function TAF263Rul(_cCabec, cInconMsg, nSeqErrGrv, lTransmit, oModel)

Local aRull  as array

aRull   := {}

aAdd( aRull, { "CM8_TRABAL", FGetIdInt( "cpfTrab","matricula",_cCabec +"/ideVinculo/cpfTrab",_cCabec + "/ideVinculo/matricula",,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) //Id.Funcionário
aAdd( aRull, { "CM8_OBSERV", _cCabec +  "/infoAvPrevio/detAvPrevio/observacao"		 	  	, "C", .F. } ) //Observacao
	
If oDados:XPathHasNode( _cCabec +  "/infoAvPrevio/detAvPrevio/dtAvPrv"  )
	aAdd( aRull, { "CM8_DTAVIS" 	, _cCabec +  "/infoAvPrevio/detAvPrevio/dtAvPrv"				   		, "D", .F. } ) //Data Aviso
Else 
	If lTransmit
		oModel:LoadValue( "MODEL_CM8", "CM8_DTAVIS", CM8->CM8_DTAVIS )
	Endif	
Endif	

If oDados:XPathHasNode(_cCabec +  "/infoAvPrevio/detAvPrevio/dtPrevDeslig"	)
	aAdd( aRull, { "CM8_DTAFAS" 	, _cCabec +  "/infoAvPrevio/detAvPrevio/dtPrevDeslig"			   	, "D", .F. } ) //Data Afastamento
Else
	If lTransmit
		oModel:LoadValue( "MODEL_CM8", "CM8_DTAFAS", CM8->CM8_DTAFAS )
	Endif
EndIf

If oDados:XPathHasNode(_cCabec +  "/infoAvPrevio/detAvPrevio/tpAvPrevio"	)
	aAdd( aRull, { "CM8_TPAVIS" 	, _cCabec +  "/infoAvPrevio/detAvPrevio/tpAvPrevio"			 	  	, "C", .F. } ) //Tipo de Aviso
Else
	If lTransmit
		oModel:LoadValue( "MODEL_CM8", "CM8_TPAVIS", CM8->CM8_TPAVIS )
	Endif
EndIf

If oDados:XPathHasNode(_cCabec +  "/infoAvPrevio/cancAvPrevio/dtCancAvPrv")
	aAdd( aRull, { "CM8_DTCANC" 	, _cCabec +  "/infoAvPrevio/cancAvPrevio/dtCancAvPrv"		 	  	, "D", .F. } ) //dtCancAvPrv
Else
	If lTransmit
		oModel:LoadValue( "MODEL_CM8", "CM8_DTCANC", CM8->CM8_DTCANC )
	Endif
EndIf

If oDados:XPathHasNode(_cCabec +  "/infoAvPrevio/cancAvPrevio/mtvCancAvPrevio" )
	aAdd( aRull, { "CM8_MOTCAN" 	, _cCabec +  "/infoAvPrevio/cancAvPrevio/mtvCancAvPrevio" 	  		, "C", .F. } ) //mtvCancAvPrevio
Else
	If lTransmit
		oModel:LoadValue( "MODEL_CM8", "CM8_MOTCAN", CM8->CM8_MOTCAN )
	Endif
EndIf

If oDados:XPathHasNode(_cCabec +  "/infoAvPrevio/cancAvPrevio/observacao" )
	aAdd( aRull, { "CM8_OBSERV" , _cCabec +  "/infoAvPrevio/cancAvPrevio/observacao" 	  				, "C", .F. } ) //mtvCancAvPrevio
Else
	If lTransmit
		oModel:LoadValue( "MODEL_CM8", "CM8_OBSERV", CM8->CM8_OBSERV )
	Endif
EndIf

Return(aRull)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que 

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno  )
Local oModelCM8		as object
Local cVerAnt		as char 
Local cProtocolo	as char
Local cVersao		as char   
Local cEvento		as char
Local cChvRegAnt	as char
Local nX,nY			as numeric
Local aGrava	 	as array

oModelCM8	:= oModel:GetModel("MODEL_CM8") 
cVerAnt		:= ""  
cProtocolo	:= ""
cVersao		:= ""    
cEvento		:= "" 
cChvRegAnt	:= ""
nX 	 		:= 0
nY			:= 0
aGrava	 	:= {}

dbSelectArea("CM8")
("CM8")->( DBGoTo( nRecno ) )
Begin Transaction	
	oModelCM8 := oModel:GetModel( 'MODEL_CM8' )  
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt   	:= oModelCM8:GetValue( "CM8_VERSAO" )				
	cProtocolo	:= oModelCM8:GetValue( "CM8_PROTUL" )
	cEvento	:= oModelCM8:GetValue( "CM8_EVENTO" )   
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas    ³
	//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
	//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
	//³consideradas agora.					                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To 1
		For nY := 1 To Len( oModelCM8:aDataModel[ nX ] )			
			Aadd( aGrava, { oModelCM8:aDataModel[ nX, nY, 1 ], oModelCM8:aDataModel[ nX, nY, 2 ] } )									
		Next
	Next  
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³ 
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( 'CM8', '2' ) 
						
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
		oModel:LoadValue( 'MODEL_CM8', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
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
	oModel:LoadValue( 'MODEL_CM8', 'CM8_VERSAO', cVersao )
	oModel:LoadValue( 'MODEL_CM8', 'CM8_VERANT', cVerAnt )
	oModel:LoadValue( 'MODEL_CM8', 'CM8_PROTPN', cProtocolo )
	oModel:LoadValue( 'MODEL_CM8', 'CM8_PROTUL', "" )
	
	oModel:LoadValue( 'MODEL_CM8', 'CM8_EVENTO', "E" )
	oModel:LoadValue( 'MODEL_CM8', 'CM8_ATIVO', "1" )
				
	FwFormCommit( oModel )
	TAFAltStat( 'CM8',"6" )
				
End Transaction       

Return .T.	
