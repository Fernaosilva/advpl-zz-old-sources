#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA277.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA277
Cadastro MVC de Trabalhadores Sem Vinculo de Emprego - Alteracao Contratual (S-2306)

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA277()

cMensagem := "Essa rotina está inativa a partir de uma chamada de menu" + Chr(13) + Chr(10) // #"Dicionário Incompatível"
cMensagem += "Por favor atualize o menu do TAF e utilize a nova rotina do Cadastro do Trabalhador"

Aviso( "Rotina indisponível", cMensagem, { "Encerrar" }, 3 ) // #"Encerrar"

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruT0F := FwFormStruct( 1, "T0F" )
Local oModel   := MpFormModel():New( "TAFA277", ,{ |oModel| TAF277Chv( oModel ) }, { |oModel| SaveModel( oModel ) } )

Local lExistAlt := .F.
Local lFirstOpe := .F.

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT0F:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields( "MODEL_T0F", /*cOwner*/, oStruT0F )

oStruT0F:SetProperty( "T0F_CPF"		, MODEL_FIELD_NOUPD	, .T. )
oStruT0F:SetProperty( "T0F_DTALT"	, MODEL_FIELD_OBRIGAT, .T. )
oStruT0F:SetProperty( "T0F_NIS"		, MODEL_FIELD_WHEN	, {||.F.})

if TafLayESoc("02_04_02")
	oModel:GetModel( "MODEL_T0F" ):SetPrimaryKey( { "T0F_CPF", "T0F_CATAV" }, { "T0F_DTALT" } )
else
	oModel:GetModel( "MODEL_T0F" ):SetPrimaryKey( { "T0F_CPF" }, { "T0F_DTALT" } )
endif


Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "TAFA277" )
Local oView    := FWFormView():New()
Local oStruT0F := Nil
Local oStruT0Fa := Nil 
Local cCmpFil  := ""
Local cCmpTSV1 := ""
Local cCmpTSV2 := ""
Local cCmpTSV3 := ""
Local cCmpTSV4 := ""
Local cCmpTSV5 := ""
Local cCmpTSV6 := ""
Local cCmpTSV7 := ""
Local cCmpTrans := ""
Local nI       := 0
Local aCmpGrp  := {}

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
cCmpFil := "T0F_CPF|T0F_NIS|T0F_DTALT|"
oStruT0F := FwFormStruct( 2, "T0F", { |x| AllTrim( x ) + "|" $ cCmpFil } )

cCmpTrans := "T0F_PROTUL|"
oStruT0Fa := FwFormStruct( 2, "T0F",{|x| AllTrim( x ) + "|" $ cCmpTrans } )  

oStruT0F:AddGroup( "GRP_DTALT", STR0023, "", 1 ) //"Identificação"

aCmpGrp := StrToKarr( cCmpFil, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT0F:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_DTALT" )
Next nI

/*-----------------------------------------------------------------------------------
					Grupo de campos das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
cCmpTSV1 := "T0F_ID|T0F_DTALT|T0F_CPF|T0F_NOME|T0F_NIS|"
cCmpTSV2 := "T0F_NATATV|T0F_CATAV|T0F_DCATAV|T0F_FUNCI|T0F_DFUNCI|T0F_CARCI|T0F_DCARCI|"
cCmpTSV3 := "T0F_VLSLCI|T0F_UNSLCI|T0F_DSVRCI|"
cCmpTSV4 := "T0F_NATEES|T0F_NIVEES|T0F_AREAES|T0F_NRAPES|T0F_VLBLES|T0F_DTTEES|"
cCmpTSV5 := "T0F_CNPEES|T0F_NOMEES|T0F_LOGEES|T0F_NLGEES|T0F_BAREES|T0F_CEPES|T0F_MUNES|T0F_DMUNES|T0F_UFES|T0F_DUFES|"
cCmpTSV6 := "T0F_CNPAES|T0F_NOMAES|T0F_LOGAES|T0F_NLGAES|T0F_BARAES|T0F_CEPAES|T0F_MUNAES|T0F_DMUNAE|T0F_UFAES|T0F_DUFAES|"
cCmpTSV7 := "T0F_CPFCES|T0F_NOMCES|"

cCmpFil := cCmpTSV1 + cCmpTSV2 + cCmpTSV3 + cCmpTSV4 + cCmpTSV5 + cCmpTSV6 + cCmpTSV7
oStruT0F := FwFormStruct( 2, "T0F", { |x| AllTrim( x ) + "|" $ cCmpFil } )

oStruT0F:SetProperty( "T0F_UFES"  	, MVC_VIEW_ORDEM	, "27"  )
oStruT0F:SetProperty( "T0F_DUFES" 	, MVC_VIEW_ORDEM	, "28"  )
oStruT0F:SetProperty( "T0F_MUNES" 	, MVC_VIEW_ORDEM	, "29"  )
oStruT0F:SetProperty( "T0F_DMUNES"	, MVC_VIEW_ORDEM	, "30"  )
oStruT0F:SetProperty( "T0F_UFAES" 	, MVC_VIEW_ORDEM	, "38"  )
oStruT0F:SetProperty( "T0F_DUFAES"	, MVC_VIEW_ORDEM	, "39"  )
oStruT0F:SetProperty( "T0F_MUNAES"	, MVC_VIEW_ORDEM	, "40"  )
oStruT0F:SetProperty( "T0F_DMUNAE"	, MVC_VIEW_ORDEM	, "41"  )

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
oStruT0F:AddGroup( "GRP_TSV_01", STR0024, "", 1 ) //"Identificação do Trabalhador"
oStruT0F:AddGroup( "GRP_TSV_02", STR0022, "", 1 ) //"Cargo e Função do trabalhador"
oStruT0F:AddGroup( "GRP_TSV_03", STR0021, "", 1 ) //"Remuneracao"
oStruT0F:AddGroup( "GRP_TSV_04", STR0006, "", 1 ) //"Dados do Estagiário"
oStruT0F:AddGroup( "GRP_TSV_05", STR0007, "", 1 ) //"Instituição de Ensino"
oStruT0F:AddGroup( "GRP_TSV_06", STR0008, "", 1 ) //"Agente de Integração"
oStruT0F:AddGroup( "GRP_TSV_07", STR0009, "", 1 ) //"Supervisor do Estágio"

aCmpGrp := StrToKArr( cCmpTSV1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT0F:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_01" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT0F:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_02" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT0F:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_03" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT0F:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_04" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV5, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT0F:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_05" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV6, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT0F:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_06" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV7, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT0F:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_07" )
Next nI


/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_T0F", oStruT0F, "MODEL_T0F" )
If FindFunction("TafNmFolder")	
	oView:AddField( 'VIEW_T0Fa', oStruT0Fa, 'MODEL_T0F' )
EndIf 

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", "Sem Vínculo - Informações do Contrato" ) //"Sem Vínculo - Informações do Contrato"

oView:CreateHorizontalBox( "T0F", 100, , , "FOLDER_PRINCIPAL" , "ABA01" )

If FindFunction("TafNmFolder")
	oView:AddSheet('FOLDER_PRINCIPAL', "ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
	oView:CreateHorizontalBox( 'T0Fa'	, 100,,.T., 'FOLDER_PRINCIPAL', 'ABA02' )
EndIf

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/

oView:SetOwnerView( "VIEW_T0F" , "T0F" )
If FindFunction("TafNmFolder")
	oView:SetOwnerView( "VIEW_T0Fa", "T0Fa")
EndIf 

///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

oStruT0F:RemoveField("T0F_VERANT")
oStruT0F:RemoveField("T0F_PROTPN")

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin
@Since 26/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cChvRegAnt := ""
Local aGravaT0F  := {}

Local nOperation := oModel:GetOperation()
Local oModelT0F  := oModel:GetModel( "MODEL_T0F" )

Local lRetorno	:= .T.

Default oModel	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT

		oModel:LoadValue( "MODEL_T0F", "T0F_VERSAO", xFunGetVer() )
		
		T0F->( DBSetOrder( 2 ) )
		If T0F->( MsSeek( xFilial( "T0F" ) + T0F->T0F_ID + "1" ) )	
			oModel:LoadValue( "MODEL_T0F", "T0F_VERANT", T0F->T0F_VERSAO )
			oModel:LoadValue( "MODEL_T0F", "T0F_PROTPN", T0F->T0F_PROTUL )
			
			FAltRegAnt( "T0F", "2" ) //Seto o registro corrente como Inativo	
		EndIf
		
		//Gravo alteração para o Extemporâneo
		If lGoExtemp
			TafGrvExt( oModel, 'MODEL_T0F', 'T0F' )	
		EndIf
		
		FwFormCommit( oModel )		
		
		//Volto a variavel para o valor original, aguardando a proxima operacao a ser realizada
		lExistAlt := .F.

	//Alteracao Mnual do evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 
	
		//Posicionando no registro para que nao ocorra erros durante o processo de validacao
		T0F->( DBSetOrder( 2 ) )
		If T0F->( MsSeek( xFilial( "T0F" ) + T0F->T0F_ID + "1" ) )

			//Verifica se o evento ja foi trasmitido ao RET
		    If T0F->T0F_STATUS $ ( "4" )  
				
				//Funcao para carregar os valores correntes do cadastro				
				TAF277Carr( oModelT0F, @aGravaT0F )

				//Seto o registro corrente como Inativo
				FAltRegAnt( "T0F", "2" )

				//Esta funcao desativa o model corrente e inicia a operação de inclusao das operacoes realizadas
				TAF277Comm( oModel, oModelT0F, aGravaT0F )
			ElseIf	T0F->T0F_STATUS == "2"                                                                 
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf T0F->T0F_STATUS == "6"                                                                                                                                                                                                                                                                                                                               
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			Elseif T0F->T0F_STATUS == "7"
				TAFMsgVldOp(oModel,"4")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET" 
				lRetorno:= .F.
			EndIf
			If lRetorno == .T.	
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T0F', 'T0F' )	
				EndIf
							
				FwFormCommit( oModel )
				TAFAltStat( 'T0F', " " )
			Endif  
		EndIf
		
	//Exclusão Manual do Evento		
	ElseIf nOperation == MODEL_OPERATION_DELETE
		cChvRegAnt := T0F->(T0F_ID + T0F_VERANT)              
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'T0F', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If T0F->T0F_EVENTO == "A" .Or. T0F->T0F_EVENTO == "E"
					TAFRastro( 'T0F', 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF277Carr
Funcao que armazena nos arrays as informacoes correntes do cadastro

@Param
oModelT0F - Model da tabela T0F
aGravaT0F - Array que armazena as informacoes da tabela T0F

@Return .T.

@Author Felipe C. Seolin
@Since 03/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF277Carr( oModelT0F, aGravaT0F )

Local nI := 0

Default oModelT0F	:= Nil
Default aGravaT0F	:= {}

For nI := 1 to Len( oModelT0F:aDataModel[1] )
	aAdd( aGravaT0F, { oModelT0F:aDataModel[1,nI,1], oModelT0F:aDataModel[1,nI,2] } )
Next nI

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Comm
Funcao que realiza a gravacao das informacoes

@Param

oModel    - Model que esta sendo editado
oModelT0F - Model da tabela T0F
aGravaT0F - Array que armazena as informações da tabela T0F
lFirsOpe  - Indica se a operacao que esta sendo realizada se refere a uma inclusao, neste caso os campos
			de controle de rastro nao devem ser gravados

@Return .T.

@Author Felipe C. Seolin
@Since 03/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF277Comm( oModel, oModelT0F, aGravaT0F, lExclu )

Local cVersao    	:= ""
Local cVerAnt    	:= ""
Local cProtocolo 	:= ""
Local cEvento    	:= ""

Local nI         	:= 0

Default oModel	:= Nil
Default oModelT0F	:= Nil	
Default aGravaT0F	:= {}
Default lExclu	:= .F.

oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()

For nI := 1 to Len( aGravaT0F )
	oModel:LoadValue( "MODEL_T0F", aGravaT0F[nI,1], aGravaT0F[nI,2] )
Next nI

cVersao 	:= xFunGetVer()

cVerAnt   	:= T0F->T0F_VERSAO
cProtocolo	:= T0F->T0F_PROTUL
cEvento   	:= T0F->T0F_EVENTO

oModel:LoadValue( "MODEL_T0F", "T0F_VERSAO", cVersao )
oModel:LoadValue( "MODEL_T0F", "T0F_VERANT", cVerAnt )
oModel:LoadValue( "MODEL_T0F", "T0F_PROTPN", cProtocolo )
oModel:LoadValue( "MODEL_T0F", "T0F_PROTUL", "" )
oModel:LoadValue( "MODEL_T0F", "T0F_STATUS", "" )
// Tratamento para limpar o ID unico do xml
cAliasPai := "T0F"
If TAFColumnPos( cAliasPai+"_XMLID" )
	oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
EndIf

IF lExclu
	oModel:LoadValue( "MODEL_T0F", "T0F_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T0F", "T0F_ATIVO", "1" )
Else
	If cEvento == "I"
		oModel:LoadValue( "MODEL_T0F", "T0F_EVENTO", "A" )
	EndIf
Endif

Return ( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Grv
Funcao de gravacao para atender o registro S-2306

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
@since 30/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF277Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd 	:= "|T0F_FILIAL|T0F_ID|T0F_VERSAO|T0F_VERANT|T0F_PROTUL|T0F_PROTPN|T0F_EVENTO|T0F_STATUS|T0F_ATIVO|"
Local cCabecTrab 	:= "/eSocial/evtTSVAltContr/ideTrabSemVinculo"
Local cCabecVinc 	:= "/eSocial/evtTSVAltContr/infoTSVAlteracao"
Local cIdEvtTrb  	:= ""
Local cEnter     	:= Chr(13) + Chr(10)
Local cMensagem  	:= ""
Local cInconMsg  	:= ""
Local cFilC9V    	:= ""
Local cFilT0F    	:= "" 
Local cCodEvent  	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

Local nI         	:= 0
Local nSeqErrGrv 	:= 0
Local nIndChv    	:= 3

Local lRet       	:= .F.
Local lTransmit  	:= .F.

Local aIncons    	:= {}
Local aRulesCad  	:= {}
Local aRulesTSV  	:= {}
Local aChave     	:= {}
Local aChaveC9V  	:= {}

Local oModel     	:= Nil

Private lVldModel	:= .T. 
Private oDados   	:= Nil

Default cLayout  	:= "2306"
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
Default cOwner	:= ""

If !TafVldAmb("2")
	cMensagem := STR0030 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	cFilC9V   	:= FTafGetFil( cFilEv , @aIncons , "C9V" )
	cFilT0F  	:= FTafGetFil( cFilEv , @aIncons , "T0F" ) 
	oDados		:= oXML
	
	//Chave do Registro
	
	dDataAlt := StrTran(oDados:XPathGetNodeValue( cCabecVinc + "/dtAlteracao" ),"-","")
	cChvCPF := oDados:XPathGetNodeValue( cCabecTrab + "/cpfTrab" )
	
	//Chave do Registro
	aAdd( aChave, { "C", "T0F_CPF", cChvCPF, .T. } )
	Aadd( aChave, { "D", "T0F_DTALT",STOD(dDataAlt),.T.} )
	
	cChave	:= cChvCPF + dDataAlt
	
	aAreaC9V:= ( "C9V" )->( GetArea() )
	dbSelectArea("C9V")
	C9V->( DbSetOrder( 4 ) )
	
	aAdd( aChaveC9V, { cLayout, cFilC9V , Padr(cChvCPF, TamSX3("C9V_CPF")[1]) , "S2300" + "1"} )	
	
	//T0F_FILIAL+T0F_CPF+T0F_NOMEVE+T0F_ATIVO
	If !(('C9V')->( MsSeek( aChaveC9V[1,2] + aChaveC9V[1,3] + aChaveC9V[1,4] )))
		Aadd( aIncons, "000011")	//'Para a integração do evento de alteração S-2306 (Trabalhador Sem Vínculo - Alteração Contratual) ou 
									//término S-2399 (Trabalhador Sem Vínculo - Término), é necessário que exista o evento S-2300 (Trabalhador 
									//Sem Vínculo - Início) correspondente ao evento de alteração ou término do trabalhador sem vínculo.'
	Else
		cIdEvtTrb := C9V->C9V_ID
		If C9V->C9V_STATUS == "3"
			Aadd( aIncons, "000013") //'O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) rejeitado pelo Governo.'
		
		Elseif C9V->C9V_STATUS <> '4'
			Aadd( aIncons, "000023") //'O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) aguardando retorno do Governo.'
		EndIf
	EndIf
	
	RestArea( aAreaC9V )
	
	//Verifica se o evento ja existe na base
	dbSelectArea("T0F")
	("T0F")->( DbSetOrder( nIndChv ) )
	If ("T0F")->( MsSeek( cFilT0F + cChave + '1' ) )
		nOpc := 4
		lTransmit 	:= IIF(T0F->T0F_STATUS == '4',.T.,.F.)
	EndIf
		
	Begin Transaction
		
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "T0F", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA277", cCmpsNoUpd ) 
		
			//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
			aRulesCad := FRulCad( cCabecTrab, cLayout, "T0F",, @cInconMsg, @nSeqErrGrv, lTransmit, oModel, aChaveC9V,, cCodEvent, cOwner )
	
			//Carrego array com os campos De/Para de gravacao das informacoes ( Sem Vinculo )
			aRulesTSV := FRulTSVin( cCabecVinc, cLayout, "T0F", @cInconMsg, @nSeqErrGrv, lTransmit, oModel, cCodEvent, cOwner )
			
			//Quando se tratar de uma exclusao direta apenas preciso realizar
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5
	
				oModel:LoadValue( "MODEL_T0F", "T0F_FILIAL", cFilT0F )
				//Carrego o ID com o ID do evento do trabalhador (S2300).
				oModel:LoadValue( "MODEL_T0F", "T0F_ID", cIdEvtTrb )
							
				//Rodo o aRulesCad para gravar as informacoes cadastrais
				For nI := 1 to Len( aRulesCad )
					oModel:LoadValue( "MODEL_T0F", aRulesCad[nI,1], FTafGetVal( aRulesCad[nI,2], aRulesCad[nI,3], aRulesCad[nI,4], @aIncons, .F. ) )
				Next nI
	
				//Rodo o aRulesTSV para gravar as informacoes contratuais
				For nI := 1 to Len( aRulesTSV )
					oModel:LoadValue( "MODEL_T0F", aRulesTSV[nI,1], FTafGetVal( aRulesTSV[nI,2], aRulesTSV[nI,3], aRulesTSV[nI,4], @aIncons, .F. ) )
				Next nI
	
			EndIf	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Empty(cInconMsg)
				If TafFormCommit ( oModel )	
	      			Aadd(aIncons, "ERRO19")
				Else
		      		lRet  := .T.
		    	End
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
	
	//Zerando os arrays e os Objetos utilizados no processamento
	aSize( aRulesCad, 0 )
	aRulesCad := Nil
	
	aSize( aRulesTSV, 0 )
	aRulesTSV := Nil
	
	aSize( aChave, 0 )
	aChave := Nil
	
EndIf

Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Xml
Funcao de geracao do XML para atender os registros S-2306.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2306

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF277Xml( cAlias, nRecno, nOpc, lJob )

Local cXml     	:= ""
Local cReg     	:= "TSVAltContr"
Local cLayout	 	:= "2306"
Local cDtAlter 	:= ""

Default cAlias	:= ""
Default nRecno	:= 1
Default nOpc		:= 1
Default lJob		:= .F.

DBSelectArea("T0F")
T0F->( DBSetOrder( 1 ) )

cDtAlter := T0F->T0F_DTALT

cXml += "<ideTrabSemVinculo>"
cXml +=		xTafTag( "cpfTrab", T0F->T0F_CPF,,.F. )
cXml +=		xTafTag( "nisTrab", T0F->T0F_NIS,,.T.)

//Posiciono no vinculo referente ao trabalhador
T0F->( MsSeek( xFilial("T0F") + T0F->( T0F_ID + T0F_VERSAO ) ) )

If C87->( MsSeek( xFilial("C87") +  T0F->T0F_CATAV ) )
	cXml +=	xTafTag( "codCateg", C87->C87_CODIGO,,.F. )
Else
	cXml +=	xTafTag( "codCateg", "",,.F. )
EndIf
cXml += "</ideTrabSemVinculo>"
cXml += "<infoTSVAlteracao>"
cXml +=		xTafTag( "dtAlteracao", cDtAlter,,.F. )

cXml += FGetSVinc( cLayout, "T0F" )

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, cAlias, cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Vld
Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 01/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF277Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro	:= {}
Local aDadosUtil 	:= {}

Local cStatus  	:= ""
Local cLayout 	:= "2306"
Local cCodCatAC	:= ""
Local dDtIniVinc := CToD("")
Local aAreaDtIV := {}

Local lValida 	:= .F.

Default cAlias	:= ""
Default nRecno	:= 1
Default nOpc		:= 1
Default lJob		:= .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T0F->( Recno() )

lValida := ( T0F->T0F_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"T0F", "000305", "T0F", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	cCodCatAC := Posicione("C87",1,xFilial("C87") + T0F_CATAV,"C87_CODIGO")

	//********************************************************
	//		Regras Genéricas
	//	REGRA_EXISTE_EVENTO_TSV_INICIO
	//	REGRA_EXISTE_INFO_EMPREGADOR
	//********************************************************
	
	//REGRA_EXISTE_INFO_EMPREGADOR
    aAdd(aDadosUtil, {T0F->T0F_DTALT, , T0F->T0F_FILIAL}) 	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T0F" ) 
	
	//***********************************************
	//			Validação dos Campos
	//***********************************************

	//**********************************
	// -> ideTrabSemVinculo
	//**********************************
	//cpfTrab
	If Empty(T0F->T0F_CPF)
		aAdd( aLogErro, { "T0F_CPF", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else	
		If !CGC(T0F->T0F_CPF,,.F.)
			aAdd(aLogErro,{"T0F_CPF",'000646',"T0F",nRecno}) //STR0646 - O CPF é inválido.
		EndIf
	EndIf
	
	//nisTrab 
	If !(cCodCatAC $ "901|903|904") .And. Empty(T0F->T0F_NIS)
		aAdd( aLogErro, { "T0F_NIS", "001049", "T0F", nRecno } ) //001049 - O preenchimento é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]
	EndIf
	
	//codCateg
	If Empty(T0F->T0F_CATAV)
		aAdd( aLogErro, { "T0F_CATAV", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//**********************************
	// -> cargoFuncao
	//**********************************
	//codCargo - codFuncao
	If !(cCodCatAC $ "201|202|203|305|721|722|731|732|733|734|735|736|738"+iif(TafLayESoc("02_04_02"),"901|903|904|905|","")) // categorias referente a Trabalhador Avulso, Diretor não empregado, Cooperado e Servidor Público Indicado a Conselho.
		If !Empty(T0F->T0F_FUNCI)
			aAdd( aLogErro, { "T0F_FUNCI", "001079", "T0F", nRecno } ) //001079 - Preenchimento {InfoComplementares} CUU_CARCI e/ou CUU_FUNCI só são permitidos para Trabalhador Avulso, Diretor não empregado, Cooperado e Servidor Público Indicado a Conselho.
		EndIf
		If !Empty(T0F->T0F_CARCI)
			aAdd( aLogErro, { "T0F_CARCI", "001079", "T0F", nRecno } ) //001079 - Preenchimento {InfoComplementares} CUU_CARCI e/ou CUU_FUNCI só são permitidos para Trabalhador Avulso, Diretor não empregado, Cooperado e Servidor Público Indicado a Conselho.
		EndIf			
	EndIf
	
	If (cCodCatAC $ "201|202|203|305|721|722|731|732|733|734|735|736|738") // categorias referente a Trabalhador Avulso, Diretor não empregado, Cooperado e Servidor Público Indicado a Conselho.
		If Empty(T0F->T0F_FUNCI)
			aAdd( aLogErro, { "T0F_FUNCI", "001080", "T0F", nRecno } ) //001080 - Preenchimento obriatório {InfoComplementares} CUU_CARCI e/ou CUU_FUNCI  para Trabalhador Avulso, Diretor não empregado, Cooperado e Servidor Público Indicado a Conselho.
		EndIf
		If Empty(T0F->T0F_CARCI)
			aAdd( aLogErro, { "T0F_CARCI", "001080", "T0F", nRecno } ) //001080 - Preenchimento obriatório {InfoComplementares} CUU_CARCI e/ou CUU_FUNCI  para Trabalhador Avulso, Diretor não empregado, Cooperado e Servidor Público Indicado a Conselho.
		EndIf
	EndIf 
	
	//**********************************
	// -> remuneracao
	//**********************************
	//vrSalFx - undSalFixo - dscSalVar
	If !Empty(T0F->T0F_VLSLCI) .OR. !Empty(T0F->T0F_UNSLCI) .OR. !Empty(T0F->T0F_DSVRCI)
			
		//undSalFixo	
		If Empty(T0F->T0F_UNSLCI)
			aAdd( aLogErro, { "T0F_UNSLCI", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Else
			
			//vrSalFx
			If T0F->T0F_UNSLCI == '7' .And. T0F_VLSLCI <> 0
					aAdd( aLogErro, { "T0F_VLSLCI", "000655", "T0F", nRecno } ) //Se Und Sal Fixo for igual a (7), o campo deve ser preenchido com 0.					
			Endif
			
			//dscSalVar
			If T0F->T0F_UNSLCI $ "6|7" .And. Empty(T0F->T0F_DSVRCI)
				aAdd( aLogErro, { "T0F_DSVRCI", "001051", "", nRecno } ) //STR1051 -Preenchimento obrigatório se {undSalFixo} for igual a [6, 7].	
			EndIf
			
			If !(T0F->T0F_UNSLCI $ ("1|2|3|4|5|6|7|"))
				aAdd( aLogErro, { "T0F_UNSLCI", "000006", "T0F", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf	
		EndIf	
	EndIf
	
	//**********************************
	// -> infoEstagiario
	//**********************************
	//natEstagio - nivEstagio - areaAtuacao - nrApol - vlrBolsa - dtPrevTerm
	If !Empty(T0F->T0F_NATEES) .OR. !Empty(T0F->T0F_NIVEES) .OR. !Empty(T0F->T0F_AREAES) .OR. !Empty(T0F->T0F_NRAPES) .OR. !Empty(T0F->T0F_VLBLES) .OR. !Empty(T0F->T0F_DTTEES) 
		
		//natEstagio
		If Empty(T0F->T0F_NATEES)
			aAdd( aLogErro, {"T0F_NATEES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//nivEstagio
		If Empty(T0F->T0F_NIVEES)
			aAdd( aLogErro, {"T0F_NIVEES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//areaAtuacao - Não tem validação no layout
		//nrApol 	  - Não tem validação no layout
		//vlrBolsa 	  - Não tem validação no layout
	
		//Data do Inicio do Vinculo
		if !TAFColumnPos( "C9V_DTINIV" )
			aAreaDtIV := CUU->( GetArea() )
			dDtIniVinc := Posicione("CUU", 1, xFilial( "CUU" ) + T0F->T0F_ID + T0F->T0F_VERSAO, "CUU_DTINCI")
			CUU->( RestArea(aAreaDtIV) )
		else
			aAreaDtIV := C9V->( GetArea() )
			dDtIniVinc := Posicione("C9V", 4, xFilial( "C9V" ) + T0F->T0F_CPF + "S2300" + "1", "C9V_DTINIV")
			C9V->( RestArea(aAreaDtIV) )
		endif
		
		//dtPrevTerm
		If Empty(T0F->T0F_DTTEES)
			aAdd( aLogErro, {"T0F_DTTEES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If T0F->T0F_DTTEES <= dDtIniVinc
				aAdd( aLogErro, {"T0F_DTTEES", "000771", "T0F", nRecno } ) //STR0771 - Deve ser uma data posterior à data de início do estágio.
			EndIf
		EndIf
		
	EndIf
	
	//**********************************
	// -> infoEstagiario/instEnsino
	//**********************************
	//cnpjInstEnsino - nmRazao - dscLograd - nrLograd - bairro - cep - codMunic - uf
	If !Empty(T0F->T0F_CNPEES) .OR. !Empty(T0F->T0F_NOMEES) .OR. !Empty(T0F->T0F_LOGEES) .OR. !Empty(T0F->T0F_NLGEES) .OR.;
	  	 !Empty(T0F->T0F_BAREES) .OR. !Empty(T0F->T0F_CEPES) .OR. !Empty(T0F->T0F_MUNES) .OR. !Empty(T0F->T0F_UFES)
		
		//cnpjInstEnsino
		If !Empty(T0F->T0F_CNPEES)
			If !CGC(T0F->T0F_CNPEES,,.F.)
				aAdd(aLogErro,{"T0F_CNPEES","000651", "T0F", nRecno}) //STR0651 - O CNPJ é inválido.
			EndIf	
		EndIf
		
		//nmRazao
		If Empty(T0F->T0F_NIVEES)
			aAdd( aLogErro, {"T0F_NIVEES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//dscLograd   - Não tem validação no layout
		//nrLograd 	  - Não tem validação no layout
		//bairro 	  - Não tem validação no layout
		//cep 	  	  - Não tem validação no layout
		//codMunic 	  - Não tem validação no layout
		//uf 	  	  - Não tem validação no layout
	EndIf
	
	//**********************************
	// -> infoEstagiario/ageIntegracao
	//**********************************
	//cnpjAgntInteg - nmRazao - dscLograd - nrLograd - bairro - cep - codMunic - uf
	If !Empty(T0F->T0F_CNPAES) .OR. !Empty(T0F->T0F_NOMAES) .OR. !Empty(T0F->T0F_LOGAES) .OR. !Empty(T0F->T0F_NLGAES) .OR.;
	 	!Empty(T0F->T0F_BARAES) .OR. !Empty(T0F->T0F_CEPAES) .OR. !Empty(T0F->T0F_MUNAES) .OR. !Empty(T0F->T0F_UFAES)
		
		//cnpjInstEnsino
		If Empty(T0F->T0F_CNPAES)
			aAdd( aLogErro, {"T0F_CNPAES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !CGC(T0F->T0F_CNPAES,,.F.)
				aAdd(aLogErro,{"T0F_CNPAES","000651", "T0F", nRecno}) //STR0651 - O CNPJ é inválido.
			EndIf	
		EndIf
		
		//nmRazao
		If Empty(T0F->T0F_NOMAES)
			aAdd( aLogErro, {"T0F_NOMAES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//dscLograd
		If Empty(T0F->T0F_LOGAES)
			aAdd( aLogErro, {"T0F_LOGAES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//nrLograd
		If Empty(T0F->T0F_NLGAES)
			aAdd( aLogErro, {"T0F_NLGAES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//bairro - Não tem validação no layout
		
		//cep
		If Empty(T0F->T0F_CEPAES)
			aAdd( aLogErro, {"T0F_CEPAES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf

		//codMunic - Não tem validação no layout
		
		//uf
		If Empty(T0F->T0F_UFAES)
			aAdd( aLogErro, {"T0F_UFAES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf

	EndIf
	
	//**************************************
	// -> infoEstagiario/supervisorEstagio
	//**************************************
	//cpfSupervisor - nmSuperv 
	If !Empty(T0F->T0F_CPFCES) .OR. !Empty(T0F->T0F_NOMCES) 
		
		//cpfSupervisor
		If Empty(T0F->T0F_CPFCES)
			aAdd( aLogErro, { "T0F_CPFCES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else	
			If !CGC(T0F->T0F_CPFCES,,.F.)
				aAdd(aLogErro,{"T0F_CPFCES",'000646',"T0F",nRecno}) //STR0646 - O CPF é inválido.
			EndIf
		EndIf
		
		//nmSuperv 
		If Empty(T0F->T0F_NOMCES)
			aAdd( aLogErro, {"T0F_NOMCES", "000010", "T0F", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("T0F",.F.)
		T0F->T0F_STATUS := cStatus
		T0F->(MsUnlock())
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
/*/{Protheus.doc} TAF277Chv
Funcao apra validacao da chave unica do registro

@Param:
oModel - Model Utilizado

@Return:
lRet - Status da Validacao 

@author Felipe C. Seolin
@since 03/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF277Chv( oModel )

Local nOperation	:= oModel:GetOperation()
Local lRet      	:= .T.

Default oModel	:= Nil

//Apenas realizao a operação quando se tratar de uma operação de Inclusão
If nOperation == MODEL_OPERATION_INSERT   
	lRet := xFunVldUni( "T0F", 3, T0F->T0F_CPF + DToS( FwFldGet( "T0F_DTALT" ) ) + "1" )
EndIf

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local oModelT0F  := Nil
Local aGravaT0F  := {}
Local nOperation := 0

Default oModel	:= Nil
Default nRecno	:= 1
Default lRotExc	:= .F.

nOperation := oModel:GetOperation()

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	T0F->( Recno() )
										
	//Carrego a Estrutura dos Models a serem gravados
	oModelT0F := oModel:GetModel( "MODEL_T0F" )
					
	//Funcao para carregar os valores correntes do cadastro				
	TAF277Carr( oModelT0F, @aGravaT0F )

	//Seto o registro corrente como Inativo
	FAltRegAnt( "T0F", "2" )

	//Esta funcao desativa o model corrente e inicia a operação de inclusao das operacoes realizadas
	TAF277Comm( oModel, oModelT0F, aGravaT0F, .T. )   
	
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T0F', 'T0F' )	
	EndIf    
	
	FwFormCommit( oModel )
	TAFAltStat( 'T0F',"6" )
	
End Transaction

Return ( .T. )
