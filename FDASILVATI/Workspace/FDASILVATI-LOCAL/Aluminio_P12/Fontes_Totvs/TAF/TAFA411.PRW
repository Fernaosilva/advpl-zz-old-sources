#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' 
#INCLUDE 'TAFA411.CH' 

#define T3Wp 'T3W_PROTUL|T3W_PROTPN|'
// Variável que indica se o ambiente é válido para o eSocial
Static lVldAmbEsc := TafVldAmb("2")
//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA411

Pagamentos a Beneficiários Não Identificados - Evento S-1220

@author Mick William da Silva
@since 12/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA411()

Local cTitulo, cMensagem := ""
Local oBrw := FwMBrowse():New()

If !lVldAmbEsc

	cTitulo :=  STR0005 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0006 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription(STR0001) //"Pagamentos a Beneficiários Não Identificados
	oBrw:SetAlias("T3W")
	oBrw:SetMenuDef("TAFA411")
	oBrw:SetFilterDefault( "T3W_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)

	TafLegend(2,"T3W",@oBrw)
	oBrw:Activate()
EndIf
Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Mick William da Silva
@since 12/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF411Xml" , "1" }, { "" , "TAF411Vld" , "2" }, { "" , "xFunHisAlt( 'T3W' , 'TAFA411' )", "3" } }

Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA411' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA411" , , aFuncao)
EndIf

Return( aRotina )

//---------------------------------------------------------------------

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Mick William da Silva
@since 12/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruT3W := FwFormStruct(1,"T3W")
Local oStruT1Q := FwFormStruct(1,"T1Q")
local oStruT3Wp:= FWFormStruct(1,'T3W', {| cCampo | AllTrim( cCampo ) + '|' $ T3Wp  } )

// Cria o objeto do Modelo de Dados
Local oModel   := MpFormModel():New("TAFA411",,,{|oModel| SaveModel(oModel)})// Modelo de dados que será construído

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT3W:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_T3W",/*cOwner*/,oStruT3W)

oModel:AddGrid("MODEL_T1Q", "MODEL_T3W", oStruT1Q)
oModel:GetModel( "MODEL_T1Q" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T1Q" ):SetUniqueLine( { "T1Q_DTPGTO","T1Q_PERREF" } )
oModel:SetRelation("MODEL_T1Q",{ {"T1Q_FILIAL","xFilial('T1Q')"}, {"T1Q_ID","T3W_ID"}, {"T1Q_VERSAO","T3W_VERSAO"} },T1Q->(IndexKey(1)) )


oModel:AddGrid("MODEL_T3Wp", "MODEL_T3W", oStruT3Wp)
oModel:GetModel( "MODEL_T3Wp" ):SetOptional( .T. )
oModel:GetModel('MODEL_T3Wp'):SetNoInsertLine(.T.)
oModel:SetRelation("MODEL_T3Wp",{ {"T3W_FILIAL","xFilial('T3W')"}, {"T3W_ID","T3W_ID"}, {"T3W_VERSAO","T3W_VERSAO"} },T3W->(IndexKey(1)) )


oModel:GetModel("MODEL_T3W"):SetPrimaryKey({"T3W_ID","T3W_VERSAO"})



Return oModel

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mick William da Silva
@since 12/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------

Static Function ViewDef()

Local oModel   	:= FWLoadModel( 'TAFA411' )
Local oStruT3W  := Nil
Local oStruT3Wp := Nil
Local oStruT1Q 	:= FWFormStruct(2,'T1Q' )
Local oView	   	:= FWFormView():New()
Local cCmpFil	:= ""

oView:SetModel(oModel)

cCmpFil := "T3W_ID|T3W_VERSAO|T3W_INDAPU|T3W_PERAPU|"
oStruT3W := FwFormStruct(2,"T3W",{|x| AllTrim(x) + "|" $ cCmpFil } ) //Campos do folder Informacoes 
oStruT3Wp:= FWFormStruct(2,'T3W',{|x| AllTrim(x) + '|' $ T3Wp  } ) //Campo Protocolo - eSocial



oView:AddField( 'VIEW_T3W' , oStruT3W, 'MODEL_T3W' )
oView:AddGrid ( 'VIEW_T1Q' , oStruT1Q, 'MODEL_T1Q' )
oView:AddGrid ( 'VIEW_T3Wp', oStruT3Wp,'MODEL_T3Wp')

oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 50 )
oView:CreateHorizontalBox( 'PAINEL_INFERIOR', 50 )



oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0002 ) //"Informações Pagamentos Não Identificados"
oView:CreateHorizontalBox( 'PAINEL_01', 100,,, 'FOLDER_SUPERIOR', 'ABA01' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0003 ) //"Protocolo"
oView:CreateHorizontalBox( 'PAINEL_02', 100,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:CreateFolder( 'FOLDER_INFERIOR', 'PAINEL_INFERIOR' )
oView:AddSheet( 'FOLDER_INFERIOR', 'ABA01', STR0004) //"Valores de Pagamentos Efetuados"
oView:CreateHorizontalBox( 'GRIDC_01', 100,,, 'FOLDER_INFERIOR', 'ABA01' )


oView:SetOwnerView( 'VIEW_T3W' , 'PAINEL_01')
oView:SetOwnerView( 'VIEW_T3Wp', 'PAINEL_02')
oView:SetOwnerView( 'VIEW_T1Q' , 'GRIDC_01' )


///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	oStruT3W:RemoveField('T3W_ID')
	oStruT3W:RemoveField('T3W_VERSAO')
	oStruT1Q:RemoveField('T1Q_ID')
	oStruT1Q:RemoveField('T1Q_VERSAO')
Endif

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Mick William da Silva
@Since 12/01/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local nOperation := oModel:GetOperation()

Local cVerAnt    := ""
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento	 := ""

Local nI         := 0

Local aGrava     := {}
Local aGravaT1Q  := {}

Local oModelT3W  := Nil
Local oModelT3Wp := Nil
Local oModelT1Q  := Nil

Local lRetorno	:= .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		
		oModelT3W := oModel:GetModel( "MODEL_T3W" )
		
		oModel:LoadValue( "MODEL_T3W", "T3W_VERSAO", xFunGetVer() )
		oModel:LoadValue( "MODEL_T1Q", "T1Q_VERSAO", oModelT3W:getValue("T3W_VERSAO") )

		FwFormCommit( oModel )
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	T3W->( DbSetOrder( 4 ) )
	    If T3W->( MsSeek( xFilial( 'T3W' ) + T3W->T3W_ID + '1' ) )
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If T3W->T3W_STATUS $ ( "4" )
	
					oModelT3W := oModel:GetModel( "MODEL_T3W" )
					oModelT1Q := oModel:GetModel( "MODEL_T1Q" )
					
					oModelT3Wp := oModel:GetModel( "MODEL_T3Wp" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelT3W:GetValue ( "T3W_VERSAO" )
					cProtocolo := oModelT3Wp:GetValue( "T3W_PROTUL" )
					cEvento	   := oModelT3W:GetValue ( "T3W_EVENTO" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI := 1 to Len( oModelT3W:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelT3W:aDataModel[ 1, nI, 1 ], oModelT3W:aDataModel[ 1, nI, 2 ] } )
					Next nI
					
										
					For nI := 1 to oModel:GetModel( "MODEL_T1Q" ):Length()
						oModel:GetModel( "MODEL_T1Q" ):GoLine(nI)
	
						If !oModel:GetModel( "MODEL_T1Q" ):IsDeleted()
							aAdd(aGravaT1Q,{oModelT1Q:GetValue("T1Q_DTPGTO"),;
							                oModelT1Q:GetValue("T1Q_PERREF"),;
							                oModelT1Q:GetValue("T1Q_VLRLIQ"),;
							                oModelT1Q:GetValue("T1Q_VLREAJ"),;
							                oModelT1Q:GetValue("T1Q_VLIRRF")})
						EndIf
					Next nI
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( "T3W", "2" )
	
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
					For nI := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_T3W", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
					Next nI
		            
					For nI := 1 to Len( aGravaT1Q )
	
						If nI > 1
							oModel:GetModel( "MODEL_T1Q" ):AddLine()
						EndIf
	
						oModel:LoadValue( "MODEL_T1Q", "T1Q_DTPGTO", aGravaT1Q[nI][1] )
						oModel:LoadValue( "MODEL_T1Q", "T1Q_PERREF", aGravaT1Q[nI][2] )
						oModel:LoadValue( "MODEL_T1Q", "T1Q_VLRLIQ", aGravaT1Q[nI][3] )
						oModel:LoadValue( "MODEL_T1Q", "T1Q_VLREAJ", aGravaT1Q[nI][4] )
						oModel:LoadValue( "MODEL_T1Q", "T1Q_VLIRRF", aGravaT1Q[nI][5] )
	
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
					oModel:LoadValue( "MODEL_T3W", "T3W_VERSAO", cVersao )
					oModel:LoadValue( "MODEL_T3W", "T3W_VERANT", cVerAnt )
					oModel:LoadValue( "MODEL_T3W", "T3W_PROTPN", cProtocolo )
					oModel:LoadValue( "MODEL_T3W", "T3W_PROTUL", "" )
	
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( "MODEL_T3W", "T3W_EVENTO", "E" )
					Else
						If cEvento == "E"
							oModel:LoadValue( "MODEL_T3W", "T3W_EVENTO", "I" )
						Else
							oModel:LoadValue( "MODEL_T3W", "T3W_EVENTO", "A" )
						EndIf
					Endif
				
				FwFormCommit( oModel )
				TAFAltStat( 'T3W', " " )

			ElseIf T3W->T3W_STATUS == ( "2" )
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Elseif T3W->T3W_STATUS == ( "6" )
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno := .F.
			Elseif T3W->T3W_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
				lRetorno:= .F.
			Else				
				FwFormCommit( oModel )
				TAFAltStat( 'T3W', " " )  
			EndIf
		Endif
	ElseIf nOperation == MODEL_OPERATION_DELETE 
	
		If T3W->T3W_STATUS == "4" .AND. T3W_EVENTO == “E”
			TAFMsgVldOp(oModel,"4")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET"  
			lRetorno := .F.
		Elseif T3W->T3W_STATUS == "7" .AND. T3W_EVENTO == “E” 
     		TAFMsgVldOp(oModel,"4")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET"
			lRetorno := .F.
		Else
			oModel:DeActivate()
			oModel:SetOperation( 5 ) 	
			oModel:Activate()
			FwFormCommit( oModel )
		Endif
	
	EndIf    

End Transaction

If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
	TAFMsgDel(oModel,.T.)
EndIf

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF411Rul

Regras para gravacao das informacoes do registro S-1220 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Mick William da Silva
@since 12/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF411Rul()

Local aRull		:= {}
Local cCabec	:= "/eSocial/evtPgtosNI/ideEvento/"
Local cPerApur	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cPerApur := Alltrim( oDados:XPathGetNodeValue( cCabec + "perApur" ) )
cPerApur := Substr(cPerApur,1,4) + Substr(cPerApur,6,7)
	
aAdd( aRull, {"T3W_INDAPU", cCabec + "indApuracao"	, "C", .F.} )
aAdd( aRull, {"T3W_PERAPU", cPerApur				, "C", .T.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF411Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Mick William da Silva
@since 12/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF411Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro 	:= {}
Local aCampos  	:= {}
Local cStatus  	:= ""
Local cDatAPU 	:= ""
Local cDataPag	:= ""
Local lValida  	:= .F.
Local aAreaT3W  := T3W->(GetArea())
Local aDadosUtil:= {}


Default lJob    := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T3W->( Recno() )

lValida := ( T3W->T3W_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"T3W", "000305", "T3W", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	
	IF Empty(Substr(T3W->T3W_PERAPU,5,6))
		aAdd(aLogErro,{"T3W_PERAPU","000805","T3W",nRecno})//"Deve ser um mês/ano válido e estar no formato AAAA-MM (Ano-Mês)."
	Else
    	cDatAPU:= StoD(Substr(T3W->T3W_PERAPU,1,4)+ Substr(T3W->T3W_PERAPU,5,6) + "01" )	
    Endif
		
    aAdd(aDadosUtil, {cDatAPU, cDatAPU, T3W->T3W_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T3W" )
    
	
	While T1Q->(!Eof()) .and. T1Q->(T1Q_FILIAL + T1Q_ID + T1Q_VERSAO) == xFilial("T3W") + T3W->(T3W_ID + T3W_VERSAO)
		cDataPag:=	Substr( DtoS(T1Q->T1Q_DTPGTO),1,6)
		
		IF T1Q->T1Q_DTPGTO <= dDatabase
			IF cDataPag <> T3W->T3W_PERAPU
				aAdd(aLogErro,{"T1Q_DTPGTO","000806","T1Q",nRecno})//"A data informada deve estar compreendida dentro do período de apuração."
			Endif
		Else
			aAdd(aLogErro,{"T1Q_DTPGTO","000807","T1Q",nRecno})//"A data informada deve ser igual ou anterior à data atual."	
		EndIf		
		
		IF Empty(Substr(T1Q->T1Q_PERREF,5,6))
			aAdd(aLogErro,{"T1Q_PERREF","000805","T1Q",nRecno})//"Deve ser um mês/ano válido e estar no formato AAAA-MM (Ano-Mês)."
		EndIf
		
		If T1Q->T1Q_VLRLIQ <=0 
			aAdd(aLogErro,{"T1Q_VLRLIQ","000520","T1Q",nRecno})//"O valor informado no campo deve ser maior que 0 (zero)"	
		Endif
		
		IF NOROUND((T1Q->T1Q_VLRLIQ/0.65),2) <> T1Q->T1Q_VLREAJ
			aAdd(aLogErro,{"T1Q_VLREAJ","000808","T1Q",nRecno})//"O Valor do reajuste deve corresponder ao Vlr. Liquido dividido por 0,65."
		EndIf
		
		T1Q->(dbSkip())
	EndDo	
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("T3W",.F.)
		T3W->T3W_STATUS := cStatus
		T3W->(MsUnlock())
	EndIf
		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

T3W->(DbCloseArea())
T1Q->(DbCloseArea())

Return(aLogErro)


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF266Grv    

Funcao de gravacao para atender o registro S-1220

@Param:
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

@author Mick William da Silva
@since 12/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF411Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd	:= "|T3W_FILIAL|T3W_ID|T3W_VERSAO|T3W_PROTUL|T3W_EVENTO|T3W_STATUS|T3W_ATIVO|"
Local nI			:= 0
Local lRet			:= .F.
Local aIncons		:= {}
Local aRules		:= {}
Local aChave		:= {}
Local oModel		:= Nil
Local cCabec		:= "/eSocial/evtPgtosNI/"
Local cIdFunc		:= ""
Local cT1QPath		:= ""
Local cPerApur		:= ""
Local cPerRef		:= ""

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

	//Para o cadastro de complemento de empresa a chave de busca         
	//de informacoes na tabela eh o codigo da filial, nao se considera a 
	//data inicial e final constante no layout do E-Social               
	cPerApur := Alltrim( oDados:XPathGetNodeValue( cCabec + "ideEvento/perApur" ) )
	cPerApur := Substr(cPerApur,1,4) + Substr(cPerApur,6,7)
	
	Aadd( aChave, { "C", "T3W_INDAPU", cCabec + "ideEvento/indApuracao", .F. } )
	Aadd( aChave, { "C", "T3W_PERAPU", cPerApur, .T. } )
						
Begin Transaction
		//Funcao para validar se a operacao desejada pode ser realizada
 		If FTafVldOpe( 'T3W', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA411', cCmpsNoUpd )
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF411Rul()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5

				oModel:LoadValue( "MODEL_T3W", "T3W_FILIAL", T3W->T3W_FILIAL )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 to Len( aRules )
				 	oModel:LoadValue( "MODEL_T3W", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F. ) )
				Next nI
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				nI := 1
				cT1QPath := cCabec + "infoPgto[" + AllTrim(Str(nI)) + "]"

				If nOpc == 4 .and. oDados:XPathHasNode( cT1QPath )
					For nI := 1 to oModel:GetModel( "MODEL_T1Q" ):Length()
						oModel:GetModel( "MODEL_T1Q" ):GoLine(nI)
						oModel:GetModel( "MODEL_T1Q" ):DeleteLine()
					Next nI
				EndIf
				
				nI := 1
				While oDados:XPathHasNode(cT1QPath)

					If nOpc == 4 .Or. nI > 1
						oModel:GetModel( "MODEL_T1Q" ):lValid:= .T.
						oModel:GetModel( "MODEL_T1Q" ):AddLine()
					EndIf
					
					cPerRef:= Alltrim( oDados:XPathGetNodeValue( cT1QPath + "/perRef" ) )
					cPerRef:= Substr(cPerRef,1,4) + Substr(cPerRef,6,7)
					
 					oModel:LoadValue( "MODEL_T1Q", "T1Q_DTPGTO", FTafGetVal( cT1QPath + "/dtPgto"	, "D", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T1Q", "T1Q_PERREF", cPerRef														)	
 					oModel:LoadValue( "MODEL_T1Q", "T1Q_VLRLIQ", FTafGetVal( cT1QPath + "/vlrLiq"	, "N", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T1Q", "T1Q_VLREAJ", FTafGetVal( cT1QPath + "/vlrReaj"	, "N", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T1Q", "T1Q_VLIRRF", FTafGetVal( cT1QPath + "/vlrIRRF"	, "N", .F., @aIncons, .F. ) )
						
					nI++
					cT1QPath := cCabec + "infoPgto[" + AllTrim(Str(nI)) + "]"
				EndDo
				
				
				
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FWFormCommit( oModel )
			lRet := .T.
			oModel:DeActivate()
			
		Endif
End Transaction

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
/*/{Protheus.doc} TAF411Xml

Funcao de geracao do XML para atender o registro S-1220
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1220

@author Mick William da Silva
@since 12/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF411Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout := "1220"
Local cReg    := "PgtosNI"
Local aMensal	:= {}

Default lJob  := .F.

DBSelectArea("T3W")
T3W->(DBSetOrder(1))

DBSelectArea("T1Q")
T1Q->(DBSetOrder(1))

If (cAlias)->&(cAlias + '_INDAPU') == '1'	 
	aAdd(aMensal,(cAlias)->&(cAlias + '_INDAPU')) 
	aAdd(aMensal,((Substr((cAlias)->&(cAlias + '_PERAPU'),1,4)) + '-' + (Substr((cAlias)->&(cAlias + '_PERAPU'),5,6))))
Endif
	
If T1Q->(MsSeek(xFilial("T1Q") + T3W->(T3W_ID + T3W_VERSAO)))
	While T1Q->(!Eof()) .and. T1Q->(T1Q_FILIAL + T1Q_ID + T1Q_VERSAO) == xFilial("T1Q") + T3W->(T3W_ID + T3W_VERSAO)

		cXml +=	"<infoPgto>"
	
			cXml +=	xTafTag("dtPgto"	,T1Q->T1Q_DTPGTO,PesqPict("T1Q","T1Q_DTPGTO") )
			cXml +=	xTafTag("perRef"	,Substr(T1Q->T1Q_PERREF,1,4) + '-' + Substr(T1Q->T1Q_PERREF,5,6))
			cXml +=	xTafTag("vlrLiq"	,T1Q->T1Q_VLRLIQ,PesqPict("T1Q","T1Q_VLRLIQ") )
			cXml +=	xTafTag("vlrReaj"	,T1Q->T1Q_VLREAJ,PesqPict("T1Q","T1Q_VLREAJ") )
			cXml +=	xTafTag("vlrIRRF"	,T1Q->T1Q_VLIRRF,PesqPict("T1Q","T1Q_VLIRRF") )

		cXml +=	"</infoPgto>"
			
	T1Q->(DBSkip())
	EndDo
EndIf
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T3W",cLayout,cReg,aMensal)

T3W->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Mick William da Silva
@Since 13/01/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local cVerAnt    := ""
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento	 := ""

Local nI         := 0

Local aGrava     := {}
Local aGravaT1Q  := {}

Local oModelT3W  := Nil
Local oModelT3Wp := Nil
Local oModelT1Q  := Nil

Begin Transaction

	//Posiciona o item
	("T3W")->( DBGoTo( nRecno ) )
	
	//Carrego a Estrutura dos Models a serem gravados
	oModelT3W := oModel:GetModel( "MODEL_T3W"  )
	oModelT1Q := oModel:GetModel( "MODEL_T1Q"  )
	oModelT3Wp:= oModel:GetModel( "MODEL_T3Wp" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    := oModelT3W:GetValue ( "T3W_VERSAO" )
	cProtocolo := oModelT3Wp:GetValue( "T3W_PROTUL" )
	cEvento	   := oModelT3W:GetValue ( "T3W_EVENTO" )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len( oModelT3W:aDataModel[ 1 ] )
		aAdd( aGrava, { oModelT3W:aDataModel[ 1, nI, 1 ], oModelT3W:aDataModel[ 1, nI, 2 ] } )
	Next nI
											
	For nI := 1 to oModel:GetModel( "MODEL_T1Q" ):Length()
		oModel:GetModel( "MODEL_T1Q" ):GoLine(nI)

		If !oModel:GetModel( "MODEL_T1Q" ):IsDeleted()
			aAdd(aGravaT1Q,{oModelT1Q:GetValue("T1Q_DTPGTO"),;
				oModelT1Q:GetValue("T1Q_PERREF"),;
				oModelT1Q:GetValue("T1Q_VLRLIQ"),;
				oModelT1Q:GetValue("T1Q_VLREAJ"),;
				oModelT1Q:GetValue("T1Q_VLIRRF")})
		EndIf
	Next nI
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( "T3W", "2" )
	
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
	For nI := 1 to Len( aGrava )
		oModel:LoadValue( "MODEL_T3W", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
	Next nI
    
	For nI := 1 to Len( aGravaT1Q )
	
		If nI > 1
			oModel:GetModel( "MODEL_T1Q" ):AddLine()
		EndIf
			oModel:LoadValue( "MODEL_T1Q", "T1Q_DTPGTO", aGravaT1Q[nI][1] )
			oModel:LoadValue( "MODEL_T1Q", "T1Q_PERREF", aGravaT1Q[nI][2] )
			oModel:LoadValue( "MODEL_T1Q", "T1Q_VLRLIQ", aGravaT1Q[nI][3] )
			oModel:LoadValue( "MODEL_T1Q", "T1Q_VLREAJ", aGravaT1Q[nI][4] )
			oModel:LoadValue( "MODEL_T1Q", "T1Q_VLIRRF", aGravaT1Q[nI][5] )			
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
	oModel:LoadValue( "MODEL_T3W", "T3W_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_T3W", "T3W_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_T3W", "T3W_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_T3W", "T3W_PROTUL", "" )

	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3W", "T3W_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T3W", "T3W_ATIVO", "1" )
		
	
	FwFormCommit( oModel )
	TAFAltStat( 'T3W',"6" )

End Transaction
	
Return ( .T. )
