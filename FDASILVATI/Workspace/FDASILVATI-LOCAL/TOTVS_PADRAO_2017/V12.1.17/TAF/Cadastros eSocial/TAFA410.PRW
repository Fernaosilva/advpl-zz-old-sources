#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' 
#INCLUDE "TAFA410.CH"

//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA410

Informações Complementares aos Eventos Periódicos - Evento S-1280

@author Mick William da Silva
@since 15/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA410()

Local oBrw as object

oBrw := FwMBrowse():New()

oBrw:SetDescription(STR0008) //"Informações Complementares aos Eventos Periódicos"
oBrw:SetAlias("T3V")
oBrw:SetMenuDef("TAFA410")

If FindFunction('TAFSetFilter')
	oBrw:SetFilterDefault(TAFBrwSetFilter("T3V","TAFA410","S-1280"))
Else
	oBrw:SetFilterDefault( "T3V_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)
EndIf

TafLegend(2,"T3V",@oBrw)
oBrw:Activate()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Mick William da Silva
@since 15/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF410Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF410Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T3V' )" , "10" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'T3V', 'TAFA410')" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'T3V', 'TAFA410')" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'T3V', 'S-1280' , 'evtInfoComplPer' , 'TAF410Xml' )" , "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0004 Action 'VIEWDEF.TAFA410' OPERATION 2 ACCESS 0 //"Visualizar"

	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA410", "T3V" )
	EndIf
	
Else
	aRotina	:=	xFunMnuTAF( "TAFA410" , , aFuncao)
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Mick William da Silva
@since 15/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()
Local oStruT3V as object
Local oStruT3X as object
Local oModel   as object

oStruT3V := FwFormStruct(1,"T3V")
oStruT3X := FwFormStruct(1,"T3X")
oModel   := MpFormModel():New("TAFA410",,,{|oModel| SaveModel(oModel)})// Modelo de dados que será construído

// Adiciona ao modelo um componente de formulário
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT3V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_T3V",/*cOwner*/,oStruT3V)

oModel:AddGrid("MODEL_T3X", "MODEL_T3V", oStruT3X)
oModel:GetModel( "MODEL_T3X" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3X" ):SetUniqueLine( { "T3X_IDCNPJ" } )
oModel:SetRelation("MODEL_T3X",{ {"T3X_FILIAL","xFilial('T3X')"}, {"T3X_ID","T3V_ID"}, {"T3X_VERSAO","T3V_VERSAO"} },T3X->(IndexKey(1)) )
oModel:GetModel('MODEL_T3X'):SetMaxLine(9999) 

oModel:GetModel("MODEL_T3V"):SetPrimaryKey({"T3V_ID","T3V_VERSAO"})

Return oModel

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mick William da Silva
@since 15/12/2015
@version 1.0
/*/
//---------------------------------------------------------------------

Static Function ViewDef()

Local oModel    as object
Local oStruT3Va as object
Local oStruT3Vb as object
Local oStruT3Vc as object
Local oStruT3Vd as object
Local oStruT3X  as object
Local oView	  as object
Local cGrp1	  as char
Local cGrp2	  as char
Local cGrp3 	  as char
Local cGrp4	  as char
Local cCmpFil	  as char
Local nI		  as numeric

oModel   	:= FWLoadModel( 'TAFA410' )
oStruT3Va	:= Nil
oStruT3Vb 	:= Nil
oStruT3Vc	:= Nil 
oStruT3Vd	:= Nil 
oStruT3X 	:= FWFormStruct(2,'T3X' )
oView	   	:= FWFormView():New()
cGrp1	 	:= ''
cGrp2	 	:= ''
cGrp3 	 	:= ''
cGrp4	 	:= ''
cCmpFil	:= ''	 
nI			:= 0

oView:SetModel(oModel)

//Informações de Apuração 
cGrp1 		:= "T3V_INDAPU|T3V_PERAPU|"
cCmpFil	:= cGrp1
oStruT3Va	:= FwFormStruct(2,"T3V",{|x| AllTrim(x) + "|" $ cCmpFil } )

//Informações Substituição Patronal
cGrp2 		:= "T3V_INDPAT|T3V_PRCONT|"
cCmpFil	:= cGrp2
oStruT3Vb	:= FwFormStruct(2,"T3V",{|x| AllTrim(x) + "|" $ cCmpFil } ) 

//Informações infoAtiv. Concom.
cGrp3		:= "T3V_FATMES|T3V_FAT13|"
cCmpFil 	:= cGrp3
oStruT3Vc	:= FwFormStruct(2,"T3V",{|x| AllTrim(x) + "|" $ cCmpFil } ) 

//Protocolo de Transmissão
cGrp4 := "T3V_PROTUL|"
cCmpFil := cGrp4
oStruT3Vd := FwFormStruct(2,"T3V",{|x| AllTrim(x) + "|" $ cCmpFil } )  


/*-----------------------------------------------------------------------------------
Grupo de campos
-------------------------------------------------------------------------------------*/
oStruT3Va:AddGroup( "GRP_INFO_APURA",      STR0005, "", 1 ) //Informações de Apuração
oStruT3Vb:AddGroup( "GRP_INFO_PATRONAL", 	 STR0006, "", 1 ) //Informações Substituição Patronal
oStruT3Vc:AddGroup( "GRP_INFO_ATIVCONCOM", STR0007, "", 1 ) //Informações Ativ. Concom.

aCmpGrp := StrToKArr(cGrp1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT3Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_INFO_APURA")
Next nI

aCmpGrp := StrToKArr(cGrp2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT3Vb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_INFO_PATRONAL")
Next nI

aCmpGrp := StrToKArr(cGrp3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT3Vc:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_INFO_ATIVCONCOM")
Next nI

/*-----------------------------------------------------------------------------------
Propriedade de campos
-------------------------------------------------------------------------------------*/
oStruT3Vb:SetProperty( 'T3V_INDPAT', MVC_VIEW_GROUP_NUMBER, 'GRP_INFO_PATRONAL' )
oStruT3Vb:SetProperty( 'T3V_PRCONT', MVC_VIEW_GROUP_NUMBER, 'GRP_INFO_PATRONAL' )
oStruT3Vc:SetProperty( 'T3V_FATMES', MVC_VIEW_GROUP_NUMBER, 'GRP_INFO_ATIVCONCOM' )
oStruT3Vc:SetProperty( 'T3V_FAT13' , MVC_VIEW_GROUP_NUMBER, 'GRP_INFO_ATIVCONCOM' )

If FindFunction('TafAjustRecibo')
	TafAjustRecibo(oStruT3Vd,"T3V")	
EndIf

/*-----------------------------------------------------------------------------------
Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( 'VIEW_T3Va' , oStruT3Va, 'MODEL_T3V' )
oView:AddField( 'VIEW_T3Vb' , oStruT3Vb, 'MODEL_T3V' )
oView:AddField( 'VIEW_T3Vc' , oStruT3Vc, 'MODEL_T3V' )

oView:AddField( 'VIEW_T3Vd' , oStruT3Vd, 'MODEL_T3V' )

If FindFunction('TafNmFolder')
	oView:EnableTitleView( 'VIEW_T3Vd', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:AddGrid ( 'VIEW_T3X' , oStruT3X, 'MODEL_T3X' )
oView:EnableTitleView("VIEW_T3X",	STR0010) //Informações Substituição Patronal Operadores Portuários

/*-----------------------------------------------------------------------------------
Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 100 )
oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

//Abas
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0008 )   //"Informações Complementares aos Eventos Periódicos"

If FindFunction('TafNmFolder')
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0009 )   //"Protocolo de Transmissão" 
EndIf

//Aba1
oView:CreateHorizontalBox( 'T3Va',  015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T3Vb',  015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T3Vc',  015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T3X',   055,,, 'FOLDER_SUPERIOR', 'ABA01' )

//Aba2
oView:CreateHorizontalBox( 'T3Vd',  100,,, 'FOLDER_SUPERIOR', 'ABA02' )


/*-----------------------------------------------------------------------------------
Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( 'VIEW_T3Va' , 'T3Va')
oView:SetOwnerView( 'VIEW_T3Vb' , 'T3Vb')
oView:SetOwnerView( 'VIEW_T3Vc' , 'T3Vc')
oView:SetOwnerView( 'VIEW_T3Vd' , 'T3Vd')
oView:SetOwnerView( 'VIEW_T3X'  , 'T3X' )


///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruT3Va,"T3V")
Endif

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin
@Since 29/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cEvento	  	as char

Local nOperation 	as numeric
Local nI         	as numeric

Local aGrava     	as array
Local aGravaT3X  	as array

Local oModelT3V  	as object
Local oModelT3X  	as object

Local lRetorno	as logical

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cEvento	:= ""

nOperation	:= oModel:GetOperation()
nI        	:= 0

aGrava    	:= {}
aGravaT3X 	:= {}

oModelT3V 	:= Nil
oModelT3X 	:= Nil

lRetorno  	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		
		oModelT3V := oModel:GetModel( "MODEL_T3V" )
		
		oModel:LoadValue( "MODEL_T3V", "T3V_VERSAO", xFunGetVer() )
		
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		T3V->( DbSetOrder( 3 ) )
		If lGoExtemp .OR. T3V->( MsSeek( xFilial( 'T3V' ) + T3V->T3V_ID + '1' ) )
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If T3V->T3V_STATUS $ ( "4" )
	
				oModelT3V := oModel:GetModel( "MODEL_T3V" )
				oModelT3X := oModel:GetModel( "MODEL_T3X" )
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelT3V:GetValue ( "T3V_VERSAO" )
				cProtocolo := oModelT3V:GetValue( "T3V_PROTUL" )
				cEvento	 := oModelT3V:GetValue ( "T3V_EVENTO" )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 to Len( oModelT3V:aDataModel[ 1 ] )
					aAdd( aGrava, { oModelT3V:aDataModel[ 1, nI, 1 ], oModelT3V:aDataModel[ 1, nI, 2 ] } )
				Next nI
									
				For nI := 1 to oModel:GetModel( "MODEL_T3X" ):Length()
					oModel:GetModel( "MODEL_T3X" ):GoLine(nI)

					If !oModel:GetModel( "MODEL_T3X" ):IsDeleted()
						aAdd(aGravaT3X,{oModelT3X:GetValue("T3X_IDCNPJ")})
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
				FAltRegAnt( "T3V", "2" )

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
					oModel:LoadValue( "MODEL_T3V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
				Next nI
	            
				For nI := 1 to Len( aGravaT3X )
				
					oModel:GetModel( 'MODEL_T3X' ):LVALID	:= .T.

					If nI > 1
						oModel:GetModel( "MODEL_T3X" ):AddLine()
					EndIf

					oModel:LoadValue( "MODEL_T3X", "T3X_IDCNPJ", aGravaT3X[nI][1] )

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
				oModel:LoadValue( "MODEL_T3V", "T3V_VERSAO", cVersao )
				oModel:LoadValue( "MODEL_T3V", "T3V_VERANT", cVerAnt )
				oModel:LoadValue( "MODEL_T3V", "T3V_PROTPN", cProtocolo )
				oModel:LoadValue( "MODEL_T3V", "T3V_PROTUL", "" )
				
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "T3V"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

				If nOperation == MODEL_OPERATION_DELETE
					oModel:LoadValue( "MODEL_T3V", "T3V_EVENTO", "E" )
				Else
					If cEvento == "E"
						oModel:LoadValue( "MODEL_T3V", "T3V_EVENTO", "I" )
					Else
						oModel:LoadValue( "MODEL_T3V", "T3V_EVENTO", "A" )
					EndIf
				Endif
				
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T3V', 'T3V' )
				Endif
				
				FwFormCommit( oModel )
				TAFAltStat( 'T3V', " " )

			ElseIf T3V->T3V_STATUS == ( "2" )
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Elseif T3V->T3V_STATUS == ( "6" )
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno := .F.
			Elseif T3V->T3V_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"
				lRetorno:= .F.
			Else
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T3V', 'T3V' )
				Endif
			
				FwFormCommit( oModel )
				TAFAltStat( 'T3V', " " )
			EndIf
		EndIf
	
	ElseIf nOperation == MODEL_OPERATION_DELETE
	
		If T3V->T3V_STATUS == "4" .AND. T3V_EVENTO == “E”
			TAFMsgVldOp(oModel,"4")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET"
			lRetorno := .F.
		
		Elseif T3V->T3V_STATUS == "7" .AND. T3V_EVENTO == “E”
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

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF410Rul
Regras para gravacao das informacoes do registro S-1280 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Mick William da Silva
@since 17/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF410Rul( cCodEvent, cOwner )

Local aRull	as array
Local cCabec 	as char

Default cCodEvent	:= ""
Default cOwner	:= ""

aRull	:= {}
cCabec	:= "/eSocial/evtInfoComplPer/"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TafXNode( oDados, cCodEvent, cOwner,(cCabec + "ideEvento/indApuracao"	) )
	aAdd( aRull, {"T3V_INDAPU", cCabec + "ideEvento/indApuracao", "C", .F.} )
EndIf

If TafXNode( oDados, cCodEvent, cOwner,(cCabec + "infoSubstPatr/indSubstPatr" ))
	aAdd( aRull, {"T3V_INDPAT", cCabec + "infoSubstPatr/indSubstPatr", "C", .F.} )
EndIf
	
If TafXNode( oDados, cCodEvent, cOwner,(cCabec + "infoSubstPatr/percRedContrib" ) )
	aAdd( aRull, {"T3V_PRCONT", cCabec + "infoSubstPatr/percRedContrib", "N", .F.} )
EndIf
	
If TafXNode( oDados, cCodEvent, cOwner,(cCabec + "infoAtivConcom/fatorMes" ) )
	aAdd( aRull, {"T3V_FATMES", cCabec + "infoAtivConcom/fatorMes", "N", .F.} )
EndIf
	
If TafXNode( oDados, cCodEvent, cOwner,(cCabec + "infoAtivConcom/fator13" ) )
	aAdd( aRull, {"T3V_FAT13" , cCabec + "infoAtivConcom/fator13", "N", .F.} )
EndIf

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF410Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 18/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF410Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	as array
Local aCampos		as array
Local cStatus  	as char
Local cDatAPU 	as char
Local lValida    	as logical
Local aAreaT3V   	as array
Local aDadosUtil 	as array

Default lJob	:= .F.

aLogErro 	:= {}
aCampos  	:= {}
cStatus  	:= ""
cDatAPU 	:= ""
lValida  	:= .F.
aAreaT3V  	:= T3V->(GetArea())
aDadosUtil	:= {}

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T3V->( Recno() )

lValida := ( T3V->T3V_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"T3V", "000305", "T3V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	IF Empty(Substr(T3V->T3V_PERAPU,5,6))
		cDatAPU:= StoD(Substr(T3V->T3V_PERAPU,1,4)+ "01" + "01" )
	Else
		cDatAPU:= StoD(Substr(T3V->T3V_PERAPU,1,4)+ Substr(T3V->T3V_PERAPU,5,6) + "01" )
		
	Endif
	
    aAdd(aDadosUtil, {cDatAPU, cDatAPU, T3V->T3V_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T3V" )

	//REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB
	//aCampos := {}
	//AADD(aCampos,{"S1280"}) 
	//xVldRegra("C1E","REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB",@aLogErro,aCampos, "T3V") 
	
	
	If !Empty(T3V->T3V_INDPAT) .or.  !(T3V->T3V_PRCONT <> 0)

		If Empty(T3V->T3V_INDPAT)
			aAdd( aLogErro, { "T3V_INDPAT", "000010","T3V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(T3V->T3V_INDPAT $ ("1|2|"))
				aAdd( aLogErro, { "T3V_INDPAT", "000006","T3V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		
	EndIf
	
	IF T3V->T3V_INDPAT == "1"
		IF T3V->T3V_PRCONT <> 0
			aAdd(aLogErro,{"T3V_PRCONT","000368","T3V",nRecno}) //"Informar ZERO se {indSubstPatronal} = 1. Caso contrário, preencher com o percentual correspondente."
		Endif
	EndIF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("T3V",.F.)
		T3V->T3V_STATUS := cStatus
		T3V->(MsUnlock())
	EndIf
	
	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF266Grv    
Funcao de gravacao para atender o registro S-2800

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

@author Felipe C. Seolin
@since 29/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF410Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd 	as char
Local cCabec     	as char
Local cT3XPath   	as char
Local cIdCnpj	  	as char
Local cInconMsg	as char
Local cPeriodo	as char
Local cChave	  	as char
Local cCodEvent	as char

Local nI         	as numeric
Local nX         	as numeric
Local nSeqErrGrv 	as numeric

Local lRet       	as logical

Local aIncons    	as array
Local aRules     	as array
Local aChave     	as array

Local oModel     	as object

Private lVldModel	as logical
Private oDados   	as object

Default cLayout 	:= ""
Default nOpc    	:= 1
Default cFilEv  	:= ""
Default oXML     	:= Nil
Default cOwner	:= ""

cCmpsNoUpd	:= "|T3V_FILIAL|T3V_ID|T3V_VERSAO|T3V_VERANT|T3V_PROTUL|T3V_PROTPN|T3V_EVENTO|T3V_STATUS|T3V_ATIVO|"
cCabec    	:= "/eSocial/evtInfoComplPer/"
cT3XPath  	:= ""
cIdCnpj	:= ""
cInconMsg	:= ""
cPeriodo	:= ""
cChave		:= ""
cCodEvent	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nI        	:= 0
nX        	:= 0
nSeqErrGrv	:= 0

lRet      	:= .F.

aIncons   	:= {}
aRules    	:= {}
aChave    	:= {}

oModel    	:= Nil

lVldModel 	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados		:= oXML

//Para o cadastro de complemento de empresa a chave de busca         
//de informacoes na tabela eh o codigo da filial, nao se considera a 
//data inicial e final constante no layout do E-Social               

//Chave do Registro
cPeriodo	:= FTafGetVal( cCabec + "ideEvento/perApur", "C", .F., @aIncons, .F. )
 
Aadd( aChave, {"C", "T3V_INDAPU", FTafGetVal( cCabec + "ideEvento/indApuracao", "C", .F., @aIncons, .F. )  , .T.} ) 
cChave := Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1])
		
If At("-", cPeriodo) > 0
	Aadd( aChave, {"C", "T3V_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])	
Else
	Aadd( aChave, {"C", "T3V_PERAPU", cPeriodo  , .T.} ) 
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])		
EndIf
	
//Verifica se o evento ja existe na base
("T3V")->( DbSetOrder( 4 ) )
If ("T3V")->( MsSeek( FTafGetFil( cFilEv , @aIncons , "T3V" ) + cChave + "1" ) )
	nOpc := 4
EndIf
		
Begin Transaction

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( 'T3V', 4, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA410", cCmpsNoUpd , , , ,	)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF410Rul( cCodEvent, cOwner )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5

			oModel:LoadValue( "MODEL_T3V", "T3V_PERAPU", StrTran(cPeriodo, "-", "" ) )
			oModel:LoadValue( "MODEL_T3V", "T3V_FILIAL", T3V->T3V_FILIAL )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 to Len( aRules )
			 	oModel:LoadValue( "MODEL_T3V", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F. ) )
			Next nI

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			nX := 1
			cT3XPath := cCabec + "infoSubstPatrOpPort[" + AllTrim(Str(nX)) + "]"

			If nOpc == 4
				For nX := 1 to oModel:GetModel( "MODEL_T3X" ):Length()
					oModel:GetModel( "MODEL_T3X" ):GoLine(nX)
					oModel:GetModel( "MODEL_T3X" ):DeleteLine()
				Next nX
			EndIf
			
			nX := 1
			While oDados:XPathHasNode(cT3XPath)

				If nOpc == 4 .Or. nX > 1
					oModel:GetModel( "MODEL_T3X" ):lValid:= .T.
					oModel:GetModel( "MODEL_T3X" ):AddLine()
				EndIf
				
				if oDados:XPathHasNode(cT3XPath + "/cnpjOpPortuario"	)
					oModel:LoadValue( "MODEL_T3X", "T3X_IDCNPJ", FGetIdInt( "cnpjOpPortuario", "", cT3XPath + "/cnpjOpPortuario" ,,,,@cInconMsg, @nSeqErrGrv))
				EndIf
				 					
				nX++
				cT3XPath := cCabec + "infoSubstPatrOpPort[" + AllTrim(Str(nX)) + "]"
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
		
	Endif
	
End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF410Xml
Funcao de geracao do XML para atender o registro S-1280
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2800

@author Mick William da Silva
@since 16/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF410Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    as char
Local cLayout as char
Local cReg    as char
Local aMensal as array
Local lUsePic as logical

Default lJob  := .F.

cXml    := ""
cLayout := "1280"
cReg    := "InfoComplPer"
aMensal	:= {}

Default lJob  := .F.

DBSelectArea("T3V")
T3V->(DBSetOrder(1))

DBSelectArea("T3X")
T3X->(DBSetOrder(1))

AADD(aMensal,T3V->T3V_INDAPU) 
	
If Len(Alltrim(T3V->T3V_PERAPU)) <= 4
	AADD(aMensal,T3V->T3V_PERAPU)  
Else
	AADD(aMensal,substr(T3V->T3V_PERAPU, 1, 4) + '-' + substr(T3V->T3V_PERAPU, 5, 2) )
EndIf 
	
lUsePic := !Empty(T3V->T3V_PRCONT)
	
xTafTagGroup("infoSubstPatr"	,{{"indSubstPatr"  ,T3V->T3V_INDPAT 		,,.F.};
									, {"percRedContrib",T3V->T3V_PRCONT,IIf(lUsePic,PesqPict("T3V","T3V_PRCONT"),Nil),.F.,,.T.}};
									, @cXml)	

If T3X->(MsSeek(xFilial("T3X") + T3V->(T3V_ID + T3V_VERSAO)))
	While T3X->(!Eof()) .and. T3X->(T3X_FILIAL + T3X_ID + T3X_VERSAO) == xFilial("T3X") + T3V->(T3V_ID + T3V_VERSAO)
		cXml +=	"<infoSubstPatrOpPort>"
			cXml +=	xTafTag("cnpjOpPortuario"		, Posicione("C8W",6,xFilial("C8W")+T3X->T3X_IDCNPJ+"1","C8W_CNPJOP"),)
		cXml +=	"</infoSubstPatrOpPort>"
			
	T3X->(DBSkip())
	EndDo
EndIf

xTafTagGroup("infoAtivConcom"	,{{"fatorMes",T3V->T3V_FATMES 			  ,,.F.};
									, {"fator13", T3V->T3V_FAT13			  ,,.F.}};
									, @cXml)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T3V",cLayout,cReg,aMensal)

T3V->(DbCloseArea())
T3X->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Mick William da Silva
@Since 16/12/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cEvento		as char

Local nI         	as numeric

Local aGrava     	as array
Local aGravaT3X  	as array

Local oModelT3V  	as object
Local oModelT3X  	as object

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cEvento	:= ""

nI        	:= 0

aGrava    	:= {}
aGravaT3X 	:= {}

oModelT3V 	:= Nil
oModelT3X 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("T3V")->( DBGoTo( nRecno ) )
	
	//Carrego a Estrutura dos Models a serem gravados
	oModelT3V := oModel:GetModel( "MODEL_T3V"  )
	oModelT3X := oModel:GetModel( "MODEL_T3X"  )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    := oModelT3V:GetValue ( "T3V_VERSAO" )
	cProtocolo := oModelT3V:GetValue( "T3V_PROTUL" )
	cEvento	 := oModelT3V:GetValue ( "T3V_EVENTO" )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len( oModelT3V:aDataModel[ 1 ] )
		aAdd( aGrava, { oModelT3V:aDataModel[ 1, nI, 1 ], oModelT3V:aDataModel[ 1, nI, 2 ] } )
	Next nI
	
	For nI := 1 to oModel:GetModel( "MODEL_T3X" ):Length()
		oModel:GetModel( "MODEL_T3X" ):GoLine(nI)
	
		If !oModel:GetModel( "MODEL_T3X" ):IsDeleted()
			aAdd(aGravaT3X,{oModelT3X:GetValue("T3X_IDCNPJ")})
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
	FAltRegAnt( "T3V", "2" )
	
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
		oModel:LoadValue( "MODEL_T3V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
	Next nI
	
	For nI := 1 to Len( aGravaT3X )
		
		oModel:GetModel( 'MODEL_T3X' ):LVALID	:= .T.
	
		If nI > 1
			oModel:GetModel( "MODEL_T3X" ):AddLine()
		EndIf
	
		oModel:LoadValue( "MODEL_T3X", "T3X_IDCNPJ", aGravaT3X[nI][1] )
		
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
	oModel:LoadValue( "MODEL_T3V", "T3V_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_T3V", "T3V_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_T3V", "T3V_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_T3V", "T3V_PROTUL", "" )

	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3V", "T3V_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T3V", "T3V_ATIVO", "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T3V', 'T3V' )	
	EndIf

	FwFormCommit( oModel )
	TAFAltStat( 'T3V',"6" )

End Transaction
	
Return ( .T. )
