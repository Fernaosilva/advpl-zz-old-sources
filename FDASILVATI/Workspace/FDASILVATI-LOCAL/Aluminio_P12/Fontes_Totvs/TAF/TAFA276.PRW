#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA276.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA276

Cadastro MVC de Alteração Contratual(S-2206) do eSocial

@author Felipe C. Seolin / Rodrigo Aguilar
@since 29/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA276()

cMensagem := "Essa rotina está inativa a partir de uma chamada de menu" + Chr(13) + Chr(10) // #"Dicionário Incompatível"
cMensagem += "Por favor atualize o menu do TAF e utilize a nova rotina do Cadastro do Trabalhador"

Aviso( "Rotina indisponível", cMensagem, { "Encerrar" }, 3 ) // #"Encerrar"

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin / Rodrigo Aguilar
@since 29/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 29/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruT1V := FwFormStruct( 1, "T1V" )
Local oStruT3U := FwFormStruct( 1, "T3U" )
Local oModel   := MpFormModel():New( "TAFA276",,{ |oModel| TAF276Chv( oModel ) },{ |oModel| SaveModel( oModel ) } )

lExistAlt := .F.
lFirstOpe := .F.
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT1V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT3U:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
EndIf

oModel:AddFields( "MODEL_T1V",/*cOwner*/, oStruT1V )

oModel:AddGrid( "MODEL_T3U", "MODEL_T1V", oStruT3U )
oModel:GetModel( "MODEL_T3U" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3U" ):SetUniqueLine( { "T3U_CODDIA" } )

oModel:SetRelation( "MODEL_T3U",{ { "T3U_FILIAL", "xFilial('T3U')" }, { "T3U_ID", "T1V_ID" }, { "T3U_VERSAO", "T1V_VERSAO" } },T3U->( IndexKey( 1 ) ) )

oModel:GetModel("MODEL_T1V"):SetPrimaryKey( { "T1V_ID" }, { "T1V_VERSAO" } )

Return( oModel ) 

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 29/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local cGrpVinc 	:= ""
Local cGrpVinc1 	:= ""
Local cGrpVinc2 	:= ""
Local cGrpVinc4 	:= ""
Local cGrpVinc5 	:= ""
Local cGrpVinc6 	:= ""
Local cGrpVinc7 	:= ""
Local cGrpVinc8 	:= ""
Local cGrpVinc9 	:= ""
Local cGrpVinc10 	:= ""
Local cGrpVinc11 	:= ""
Local cGrpVinc12 	:= ""
Local cGrpVinc13 	:= ""
Local cCmpTrans 	:= ""

Local nI        	:= 0

Local lBtnOk	  	:= .F.	

Local aCmpGrp   	:= {}

Local oModel    	:= FWLoadModel( "TAFA276" )
Local oView     	:= FWFormView():New()

Local oStruT3U  	:= FWFormStruct( 2, "T3U" )

Local oStruT1V, oStruT1Va := Nil

oView:SetModel( oModel )

cGrpVinc1	:= "T1V_ID|T1V_CPF|T1V_MATRIC|T1V_DTALT|T1V_NOME|T1V_NIS|T1V_DTALT|T1V_DTEF|T1V_DESALT|"
cGrpVinc2 	:= "T1V_TPREGT|T1V_TPREGP|"
cGrpVinc3 	:= "T1V_TPREGJ|T1V_NATATV|T1V_DATAB|T1V_CNPJCP|T1V_JUSTPR|"
cGrpVinc4 	:= "T1V_TPLASM|"
cGrpVinc5 	:= "T1V_CODCGO|T1V_DCODCG|T1V_CODFUN|T1V_DCODFU|T1V_CODCAT|T1V_DCODCA|T1V_CODCAR|T1V_DESCAR|T1V_DTINGC|"
cGrpVinc6 	:= "T1V_VLSLFX|T1V_UNSLFX|T1V_DESSVR|"
cGrpVinc7 	:= "T1V_TPCONT|T1V_DTTERM|"
cGrpVinc8 	:= "T1V_TPINSC|T1V_NRINSC|T1V_DESLOT|"
cGrpVinc9 	:= "T1V_TPLOGD|T1V_DSCTPL|T1V_DELOGD|T1V_NRLOGD|T1V_COMLGD|T1V_BAIRTD|T1V_CEPLTD|T1V_CMUNTD|T1V_DSCMTD|T1V_UFTRBD|T1V_DUFTRD|"
cGrpVinc10	:= "T1V_QTDHJS|T1V_TPJORN|T1V_DTPJOR|T1V_TMPARC|"
cGrpVinc11	:= "T1V_CNPJSD|"
cGrpVinc12	:= "T1V_ALVJUD|T1V_DALVJU|"
cGrpVinc13	:= "T1V_MTVALT|"
cCmpTrans	:= "T1V_PROTUL|	

oStruT1V := FwFormStruct( 2, "T1V" )
oStruT1Va:= FwFormStruct( 2, "T1V",{|x| AllTrim( x ) + "|" $ cCmpTrans } )

oStruT1V:AddGroup( "GRP_VINCULO_01", STR0014, "", 1 ) //"Identificação do Trabalhador"
oStruT1V:AddGroup( "GRP_VINCULO_02", STR0019, "", 1 ) //"Informações do Trabalhador e do Vínculo" 
oStruT1V:AddGroup( "GRP_VINCULO_03", STR0031, "", 1 ) //"Informações de Trabalhador Celetista" 
oStruT1V:AddGroup( "GRP_VINCULO_04", STR0039, "", 1 ) //"Informações do Trabalhador Estatuario"
oStruT1V:AddGroup( "GRP_VINCULO_05", STR0032, "", 1 ) //"Informações do Contrato de Trabalho"
oStruT1V:AddGroup( "GRP_VINCULO_06", STR0016, "", 1 ) //"Remuneração" 
oStruT1V:AddGroup( "GRP_VINCULO_07", STR0015, "", 1 ) //"Duração"
oStruT1V:AddGroup( "GRP_VINCULO_08", STR0018, "", 1 ) //"Informações do Local de Trabalho"
oStruT1V:AddGroup( "GRP_VINCULO_09", STR0030, "", 1 ) //"Informações do Local de Trabalho Doméstico" 
oStruT1V:AddGroup( "GRP_VINCULO_10", STR0021, "", 1 ) //"Informações do Horário Contratual do Trabalhador"	
oStruT1V:AddGroup( "GRP_VINCULO_11", STR0033, "", 1 ) //"Filiação Sindical do Trabalhador"
oStruT1V:AddGroup( "GRP_VINCULO_12", STR0034, "", 1 ) //"Informações do Alvará Judicial"
oStruT1V:AddGroup( "GRP_VINCULO_13", STR0040, "", 1 ) //"Alterações inerentes ao servidor público"

aCmpGrp := StrToKarr( cGrpVinc1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_01" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_02" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_03" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_04" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc5, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_05" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc6, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_06" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc7, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_07" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc8, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_08" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc9, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_09" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc10, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_10" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc11, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_11" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc12, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_12" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc13, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_13" )
Next nI


oView:AddField( "VIEW_T1V" , oStruT1V , "MODEL_T1V" )
oView:AddField( "VIEW_T1Va", oStruT1Va, "MODEL_T1V" )
oView:AddGrid	( "VIEW_T3U" , oStruT3U , "MODEL_T3U" )

oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )
	
oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", STR0019 ) //"Vínculo - Informações do Contrato " 	
oView:CreateHorizontalBox( "T1V", 70, , , "FOLDER_PRINCIPAL" , "ABA01" )

oView:CreateHorizontalBox( "GRIDS", 30, , , "FOLDER_PRINCIPAL", "ABA01" )	
oView:CreateFolder( "FOLDER_PRINCIPAL_VINCULO" , "GRIDS" )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA02', STR0035 ) //"Informações Diárias do Horário Contratual"
oView:CreateHorizontalBox( 'T3U', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA02' )

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA02", "Protocolo de Transmissão" ) //"Protocolo de Transmissão" 	
oView:CreateHorizontalBox( "T1Va", 100, , , "FOLDER_PRINCIPAL" , "ABA02" )

oView:SetOwnerView( "VIEW_T1V", "T1V" )
oView:SetOwnerView( "VIEW_T1Va", "T1Va" )
oView:SetOwnerView( "VIEW_T3U", "T3U" )

//lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

xFunRmFStr( @oStruT1V, "T1V" )

oStruT1V:RemoveField("T1V_STATUS")
oStruT1V:RemoveField("T1V_PROTUL")
oStruT3U:RemoveField("T3U_NOMEVE")


Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin / Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cChvRegAnt 	:= ""
Local aGravaT1V  	:= {}
Local aGravaT3U  	:= {}

Local nOperation 	:= oModel:GetOperation()

Local oModelT1V 	:= oModel:GetModel( "MODEL_T1V" )
Local oModelT3U 	:= oModel:GetModel( "MODEL_T3U" )

Local lRetorno	:= .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_T1V", "T1V_VERSAO", xFunGetVer() )
		FwFormCommit( oModel )
	
	//Alteração ou exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 

		//Verifica se o evento ja foi trasmitido ao RET
	    If T1V->T1V_STATUS $ ( "4" )  
					
			//Função para carregar os valores correntes do cadastro
			TAF276Carr( oModelT1V, oModelT3U, @aGravaT1V, @aGravaT3U )
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seto o campo do registro anterior como Inativo             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FAltRegAnt( "T1V", "2" )
		
			//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
			TAF276Comm( oModel, oModelT1V, oModelT3U, aGravaT1V, aGravaT3U )
				
			FwFormCommit( oModel )
				
		ElseIf T1V->T1V_STATUS == ( "2" )                                                                                                                                                                                                                                                                                                                                                                                                                                           
			TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
			lRetorno := .F.			
		ElseIf T1V->T1V_STATUS == ( "6" )                                                                                                                                                                                                                                                                                                                                                                                                            
			TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
			lRetorno := .F.
		Elseif T1V->T1V_STATUS == ( "7" ) 
			TAFMsgVldOp(oModel,"7")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET" 
			lRetorno := .F.
		Else							
			FwFormCommit( oModel )
			TAFAltStat( 'T1V', " " )  
		EndIf 	
		
	ElseIf nOperation == MODEL_OPERATION_DELETE
		cChvRegAnt := T1V->(T1V_ID + T1V_VERANT)              
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'T1V', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If T1V->T1V_EVENTO == "A" .Or. T1V->T1V_EVENTO == "E"
					TAFRastro( 'T1V', 1, cChvRegAnt, .T. )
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
/*{Protheus.doc} TAF276Carr
Função que armazena nos arrays as informações correntes do cadastro

@Param 

oModelT1V - Model da tabela T1V
oModelT3U - Model da tabela T3U
aGravaT1V - Array que armazena as informações da tabela T1V
aGravaT3U - Array que armazena as informações da tabela T3U

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF276Carr( oModelT1V, oModelT3U, aGravaT1V, aGravaT3U )
 
Local nI	:= 0
					                         
For nI := 1 to Len( oModelT1V:aDataModel[ 1 ] )
	Aadd( aGravaT1V, { oModelT1V:aDataModel[ 1, nI, 1 ], oModelT1V:aDataModel[ 1, nI, 2 ] } )
Next nI

For nI := 1 to oModelT3U:Length()
	oModelT3U:GoLine(nI)

	If !oModelT3U:IsDeleted()
		aAdd( aGravaT3U,{ oModelT3U:GetValue( "T3U_CODDIA" ),;
		                	oModelT3U:GetValue( "T3U_CODHOR" ) } )
	EndIf
Next nI	
 
                       
Return ( Nil )

//-------------------------------------------------------------------
/*{Protheus.doc} TAF276Comm
Função que realiza a gravação das informações

@Param 

oModel    - Model que esta sendo editado
oModelT1V - Model da tabela T1V
oModelT3U - Model da tabela T3U
aGravaT1V - Array que armazena as informações da tabela T1V
aGravaT3U - Array que armazena as informações da tabela T3U
lFisrOpe  - Indica se a operação que esta sendo realizada se refere a uma inclusão, neste caso os campos
			 de controle de rastro não devem ser gravados 

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF276Comm( oModel, oModelT1V, oModelT3U, aGravaT1V, aGravaT3U, lExclu) 

Local cVersao    	:= ""

Local nI := 0

Local cVerAnt	 	:= ""
Local cProtocolo 	:= ""
Local cEvento	 	:= ""		

Default lExclu	:= .F.					

oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()
				
For nI := 1 to Len( aGravaT1V )
	oModel:LoadValue( "MODEL_T1V", aGravaT1V[ nI, 1 ], aGravaT1V[ nI, 2 ] )
Next nI
		
For nI := 1 to Len( aGravaT3U )
	If nI > 1
		oModelT3U:AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T3U", "T3U_CODDIA" , aGravaT3U[nI][1] )
	oModel:LoadValue( "MODEL_T3U", "T3U_CODHOR" , aGravaT3U[nI][2] )
Next nI		            
                   
cVersao := xFunGetVer()

cVerAnt    := T1V->T1V_VERSAO
cProtocolo := T1V->T1V_PROTUL
cEvento    := T1V->T1V_EVENTO

oModel:LoadValue( "MODEL_T1V", "T1V_VERSAO", cVersao )
oModel:LoadValue( "MODEL_T1V", "T1V_VERANT", cVerAnt )
oModel:LoadValue( "MODEL_T1V", "T1V_PROTPN", cProtocolo )
oModel:LoadValue( "MODEL_T1V", "T1V_PROTUL", "" )
oModel:LoadValue( "MODEL_T1V", "T1V_STATUS", "" )

IF lExclu
	oModel:LoadValue( "MODEL_T1V", "T1V_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T1V", "T1V_ATIVO", "1" )
Else
	If cEvento == "I"
		oModel:LoadValue( "MODEL_T1V", "T1V_EVENTO", "A" )
	EndIf
Endif

Return ( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Grv    

Funcao de gravacao para atender o registro S-2206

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

@author Felipe C. Seolin / Rodrigo Aguilar
@since 30/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF276Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd	:= "|T1V_FILIAL|T1V_ID|T1V_VERSAO|T1V_VERANT|T1V_PROTUL|T1V_PROTPN|T1V_EVENTO|T1V_STATUS|T1V_ATIVO|"

Local nI, nJ     	:= 0
Local nSeqErrGrv 	:= 0

Local lRet       	:= .F.
Local lTransmit	:= .F.

Local cIdEvtTrb  	:= ""

Local cCpf       	:= ""
Local cMatric    	:= ""

Local aIncons   	:= {}
Local aRulesCad 	:= {}
Local aRulesVin 	:= {}
Local aChave    	:= {}
Local aChaveC9V   := {}

Local oModel     	:= Nil

Local cCabecTrab 	:= "/eSocial/evtAltContratual/ideVinculo"
Local cCabecVinc 	:= "/eSocial/evtAltContratual/altContratual"
Local cChave     	:= ""   
Local aAreaC9V   	:= "" 
Local lFoundOrig 	:= .F.
Local cEnter     	:= Chr(13) + Chr(10)
Local cMensagem  	:= ""
Local cInconMsg  	:= ""
Local cFilC9V		:= ""

Private lVldModel	:= .T. 
Private oDados   	:= {}

Default cLayout  	:= "2206"
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil

If !TafVldAmb("2")
	cMensagem := STR0037 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else
	oDados := oXML
	
	cCpf    := FTafGetVal( cCabecTrab + "/cpfTrab", 'C', .F., @aIncons, .F., '', '' )
	cMatric := FTafGetVal( cCabecTrab + "/matricula", 'C', .F., @aIncons, .F., '', '' )
	
	//Chave do Registro
	aAdd( aChave, { "C", "T1V_CPF",cCpf, .T. } )
	aAdd( aChave, { "C", "T1V_MATRIC",cMatric, .T. } )
	Aadd( aChave, { "D", "T1V_DTALT", FTafGetVal( cCabecVinc + "/dtAlteracao", 'D', .F., @aIncons, .F., '', '' ), .T.} )
	
	cChave	:= Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1] ) + Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1] ) + DTOS( aChave[ 3, 3 ] )
	
	//Verifica se o evento ja existe na base
	dbSelectArea("T1V")
	("T1V")->( DbSetOrder( 3 ) )
	If ("T1V")->( MsSeek( FTafGetFil( cFilEv , @aIncons , "T1V" ) + cChave + '1' ) )
		nOpc := 4
		lTransmit := IIF(T1V->T1V_STATUS == '4',.T.,.F.)
	EndIf
	
	aAreaC9V:= ( "C9V" )->( GetArea() )
	dbSelectArea("C9V")
	
	//C9V_FILIAL+C9V_CPF+C9V_MATRIC+C9V_NOMEVE+C9V_ATIVO
	C9V->( DbSetOrder( 10 ) )

	cFilC9V := FTafGetFil( cFilEv , @aIncons , "C9V" )
	aAdd( aChaveC9V, { cLayout , cFilC9V, Padr(cCpf, TamSX3("C9V_CPF")[1]) , Padr(cMatric, TamSX3("C9V_MATRIC")[1]) , "S2100" + "1" , "S2200" + "1"} )

	If !( 	C9V->( MsSeek( aChaveC9V[ 1, 2 ] + aChaveC9V[ 1, 3 ] + aChaveC9V[ 1, 4 ] + aChaveC9V[ 1, 5 ] )) .or.;
		  	C9V->( MsSeek( aChaveC9V[ 1, 2 ] + aChaveC9V[ 1, 3 ] + aChaveC9V[ 1, 4 ] + aChaveC9V[ 1, 6 ] )))
		Aadd( aIncons, "000010")	//'Para a integração dos eventos de alteração S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou 
									//S-2206 (Alteração de Contrato de Trabalho), é necessário que exista o evento S-2100 (Cadastramento 
									//Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) correspondente ao evento de alteração do 
									//trabalhador.'
	Else
		
		If C9V->C9V_STATUS == "3"
			Aadd( aIncons, "000012") //'O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador)
										//ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2100 (Cadastramento Inicial do 
										//Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET.'
		
		Elseif C9V->C9V_STATUS <> '4'
			Aadd( aIncons, "000024") //'O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador)
										//ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2100 (Cadastramento Inicial do 
										//Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET.'
		EndIf
		
	EndIf
	
	cIdEvtTrb := C9V->C9V_ID
	
	RestArea( aAreaC9V )
	
	Begin Transaction
		
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "T1V", 3, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA276", cCmpsNoUpd )
			
				//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
				aRulesCad := FRulCad( cCabecTrab, cLayout, "T1V", cCabecVinc, @cInconMsg, @nSeqErrGrv,  lTransmit, oModel , aChaveC9V)
		
				//Carrego array com os campos De/Para de gravacao das informacoes ( Vínculo )
				aRulesVin := FRulVinc( cCabecVinc, cLayout, "T1V", @cInconMsg, @nSeqErrGrv,  lTransmit, oModel )
							
				//Quando se tratar de uma Exclusao direta apenas preciso realizar
				//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
				If nOpc <> 5
				
					oModel:LoadValue( "MODEL_T1V", "T1V_FILIAL", T1V->T1V_FILIAL )
					
					//Carrego o ID com o ID do evento do trabalhador (S2100 ou S2200).
					oModel:LoadValue( "MODEL_T1V", "T1V_ID", cIdEvtTrb )
					
					//Rodo o aRulesCad para gravar as informacoes
					For nI := 1 to Len( aRulesCad )
					 	oModel:LoadValue( "MODEL_T1V", aRulesCad[ nI, 01 ], FTafGetVal( aRulesCad[ nI, 02 ], aRulesCad[nI, 03], aRulesCad[nI, 04], @aIncons, .F. ) )
					Next nI
					
					For nI := 1 to Len( aRulesVin )
					 	oModel:LoadValue( "MODEL_T1V", aRulesVin[ nI, 01 ], FTafGetVal( aRulesVin[ nI, 02 ], aRulesVin[nI, 03], aRulesVin[nI, 04], @aIncons, .F. ) )
					Next nI				
					
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Hora Contratual )
					cT3UPath := cCabecVinc + "/infoContrato/horContratual/horario[1]" 
	
					If nOpc == 4 .and. oDados:XPathHasNode( cT3UPath )
						For nJ := 1 to oModel:GetModel( "MODEL_T3U" ):Length()
							oModel:GetModel( "MODEL_T3U" ):GoLine(nJ)
							oModel:GetModel( "MODEL_T3U" ):DeleteLine()
						Next nJ
					EndIf							
	
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Hora Contratual )
					nJ := 1
					While oDados:XPathHasNode(  cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ)+ "]" )
						If nOpc == 4 .or. nJ > 1
							oModel:GetModel( "MODEL_T3U" ):lValid:= .T.
							oModel:GetModel( "MODEL_T3U" ):AddLine()
						EndIf
						
						if oDados:XPathHasNode( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia" )
	 						oModel:LoadValue( "MODEL_T3U", "T3U_CODDIA", FTafGetVal( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia", "C", .F., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 						oModel:LoadValue( "MODEL_T3U", "T3U_CODDIA" , T3U->T3U_CODDIA ) 					
	 					EndIf
						
						if oDados:XPathHasNode( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/codHorContrat" )
							oModel:LoadValue( "MODEL_T3U", "T3U_CODHOR" , FGetIdInt( "codHorContrat", "", cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/codHorContrat",,,,@cInconMsg, @nSeqErrGrv)) 					
	 					ElseIf lTransmit
	 						oModel:LoadValue( "MODEL_T3U", "T3U_CODHOR" , T3U->T3U_CODHOR ) 					
	 					EndIf
						
						nJ ++
					EndDo					
																					
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetiva a operacao desejada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				If Empty (cInconMsg)
					If TafFormCommit ( oModel )	
		      			Aadd(aIncons, "ERRO19")
			       Else
			      		lRet  := .T.
			    	End
		       Else
		       	Aadd (aIncons, cInconMsg)
		       EndIf	
		       
		       oModel:DeActivate()					
		EndIf
	
	End Transaction
	
	//Zerando os arrays e os Objetos utilizados no processamento
	aSize( aRulesCad, 0 )
	aRulesCad := Nil
	
	aSize( aRulesVin, 0 )
	aRulesVin := Nil
	
	aSize( aChave, 0 )
	aChave := Nil
	
	oModel := Nil
	
Endif

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Xml

Funcao de geracao do XML para atender o registro S-2206.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2206

@author Felipe C. Seolin / Rodrigo Aguilar
@since 29/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF276Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    	:= ""
Local cReg			:= "AltContratual"
Local cLayout		:= "2206"
Local cAliasHora	:= "T3U"

Default lJob  	:= .F.

cXml += FGetVinc( cLayout, "T1V", cAliasHora )
cXml := xTafCabXml( cXml, "T1V", cLayout, cReg )

If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin / Rodrigo Aguilar
@since 31/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF276Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro   	:= {}
Local aDadosUtil 	:= {}
Local cStatus    	:= ""
Local cLayout	 	:= "2206"
Local cCodCatT1V 	:= ""
Local cCodCatCUP 	:= ""
Local nIdade	 	:= 0
Local lValida    	:= .F.

Default lJob   	:= .F.

lValida := ( T1V->T1V_STATUS $ ( " |1" ) )

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T1V->( Recno() )

If !lValida
	aAdd(aLogErro,{ "T1V_ID", "000305", "T1V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	cCodCatT1V := Posicione("C87",1,xFilial("C87")+T1V->T1V_CODCAT,"C87_CODIGO")
	cCodCatCUP := Posicione("C87",1,xFilial("C87")+CUP->CUP_CODCAT,"C87_CODIGO")

	//********************************************************
	//		Regras Genéricas
	//	REGRA_ADMISSAO_VALIDA_DURACAO_CONTRATO
	//	REGRA_ALTERACAO_CONTRATUAL_EXTEMP - Não Desenvolvida
	//	REGRA_ALTERA_CATEG
	//	REGRA_EXISTE_INFO_EMPREGADOR
	//	REGRA_EXISTE_VINCULO - Não Desenvolvida
	//	REGRA_GERAL_VALIDA_DADOS_TABCONTRIB - Não Desenvolvida
	//	REGRA_RETIFICA_MESMO_VINCULO
	//********************************************************
	
	//REGRA_ADMISSAO_VALIDA_DURACAO_CONTRATO
	C9V->(DBSetOrder(2))
	C9V->( MsSeek( xFilial("C9V") + T1V->T1V_ID + '1' ) )
	
	DbSelectArea("CUP")
	CUP->( DbSetOrder( 1 ) )
	CUP->( MsSeek( xFilial( "T1V" ) + T1V->T1V_ID + T1V->T1V_VERSAO) ) 
	aAdd(aDadosUtil,  { T1V->T1V_DTTERM - CUP->CUP_DTADMI, cCodCatT1V, T1V->T1V_ID, T1V->T1V_VERSAO})
	
	xVldRegra( cAlias, "REGRA_ADMISSAO_VALIDA_DURACAO_CONTRATO", @aLogErro, aDadosUtil, cAlias )
	aDadosUtil := {}
	
	//REGRA_ALTERA_CATEG
	If cCodCatT1V <> cCodCatCUP
		If !(cCodCatCUP $ "102|105|106") 
			aAdd( aLogErro, { "T1V_CODCAT", "000962", "T1V", nRecno } ) //STR0962 - Só é possível alteração de categoria de trabalhadores nas seguintes opções: de 102, 105, 106 para 101.
		Else
			If cCodCatT1V <> "101"
				aAdd( aLogErro, { "T1V_CODCAT", "000962", "T1V", nRecno } ) //STR0962 - Só é possível alteração de categoria de trabalhadores nas seguintes opções: de 102, 105, 106 para 101.
			EndIf
		EndIf
	EndIf
	
	//REGRA_EXISTE_INFO_EMPREGADOR
    aAdd(aDadosUtil, {T1V->T1V_DTALT, , T1U->T1U_FILIAL}) 	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T1V" )
	aDadosUtil := {}
	
	//***********************************************
	//			Validação dos Campos
	//***********************************************
	
	//**********************************
	// -> ideVinculo
	//**********************************
	//cpfTrab
	If Empty(T1V->T1V_CPF)
		aAdd( aLogErro, { "T1V_CPF", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else	
		If !CGC(T1V->T1V_CPF,,.F.)
			aAdd(aLogErro,{"T1V_CPF",'000646',"T1V",nRecno}) //STR0646 - O CPF é inválido.
		EndIf
	EndIf
		
	//nisTrab
	If Empty(T1V->T1V_NIS)
		aAdd( aLogErro, { "T1V_NIS", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//matricula
	If Empty(T1V->T1V_MATRIC)
		aAdd( aLogErro, { "T1V_MATRIC", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//**********************************
	// -> altContratual
	//**********************************
	//dtAlteracao
	If Empty(T1V->T1V_DTALT)
		aAdd( aLogErro, { "T1V_DTALT", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//dtEf   - Não tem validação no layout
	//dscAlt - Não tem validação no layout
	
	//**********************************
	// -> vinculo
	//**********************************
	//tpRegTrab
	If Empty(T1V->T1V_TPREGT)
		aAdd( aLogErro, { "T1V_TPREGT", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//tpRegPrev
	If Empty(T1V->T1V_TPREGP)
		aAdd( aLogErro, { "T1V_TPREGP", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//**********************************
	// -> infoCeletista
	//**********************************
	//tpRegJor - natAtividade - dtBase - cnpjSindCategProf 
	If !Empty(T1V->T1V_TPREGJ) .Or. !Empty(T1V->T1V_NATATV) .Or. !Empty(T1V->T1V_DATAB) .Or. !Empty(T1V->T1V_CNPJCP) 
		
		//tpRegJor
		If Empty(T1V->T1V_TPREGJ)
			aAdd( aLogErro, { "T1V_TPREGJ", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(T1V->T1V_TPREGJ $ ("1|2|3|"))
				aAdd( aLogErro, { "T1V_TPREGJ", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		
		//natAtividade
		If Empty(T1V->T1V_NATATV)
			aAdd( aLogErro, { "T1V_NATATV", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(T1V->T1V_NATATV $ ("1|2|"))
				aAdd( aLogErro, { "T1V_NATATV", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		
		//dtBase
		If !Empty(T1V->T1V_DATAB) .and. ( Val( T1V->T1V_DATAB ) < 1 .or. Val( T1V->T1V_DATAB ) > 12 )
			aAdd( aLogErro, { "T1V_DATAB", "000442", "T1V", nRecno } ) //STR0442 - O valor informado não corresponde a um mês válido.
		EndIf
		
		//cnpjSindCategProf
		If Empty(T1V->T1V_CNPJCP)
			aAdd( aLogErro, { "T1V_CNPJCP", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !CGC(T1V->T1V_CNPJCP,,.F.)
				aAdd(aLogErro,{"T1V_CNPJCP","000651", "T1V", nRecno}) //STR0651 - "O CNPJ é inválido."
			EndIf	
		EndIf	
	EndIf
	
	//**********************************
	// -> trabTemp
	//**********************************	
	//justProrr - Não tem validação no layout
	
	//**********************************
	// -> infoEstatutario
	//**********************************	
	//tpPlanRP - Não tem validação no layout
	
	
	//**********************************
	// -> infoContrato
	//**********************************
	//codCargo
	If !Empty(CUP->CUP_TIPPRO)
		If CUP->CUP_TIPPRO <> "2" .And. Empty(T1V->T1V_CODCGO)  
			aAdd( aLogErro, { "T1V_CODCGO", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Else
			xValRegTab( "C8V", T1V->T1V_CODCGO, 1, , @aLogErro, /*Data validacao periodo*/, { "T1V", "T1V_CODCGO", nRecno } )
		EndIf
	Endif
	
	//codFuncao
	If CUP->CUP_TIPPRO == "2".And. Empty(T1V->T1V_CODFUN)
		aAdd( aLogErro, { "T1V_CODFUN", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C8X", T1V->T1V_CODFUN, 1, , @aLogErro, /*Data validacao periodo*/, { "T1V", "T1V_CODFUN", nRecno } )
	Endif
	
	//codCateg	
	If Empty(T1V->T1V_CODCAT)
		aAdd( aLogErro, { "T1V_CODCAT", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C87", T1V->T1V_CODCAT, 1, , @aLogErro, /*Data validacao periodo*/, { "T1V", "T1V_CODCAT", nRecno } )
	Endif
	
	//codCarreira	
	If !Empty(T1V->T1V_CODCAR)
		xValRegTab( "T5K", T1V->T1V_CODCAR, 1, , @aLogErro, /*Data validacao periodo*/, { "T1V", "T1V_CODCAR", nRecno } )
		
		//dtIngrCarr	
		If Empty(T1V->T1V_DTINGC)
			aAdd( aLogErro, { "T1V_DTINGC", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Endif
	Endif
	
	//********************************************
	// -> infoContrato/remuneracao
	//********************************************	
	
	//vrSalFx
	If T1V->T1V_UNSLFX <> '7'
		If Empty(T1V->T1V_VLSLFX) 
			aAdd( aLogErro, { "T1V_VLSLFX", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Endif	
	Else
		//vrSalFx
		If T1V->T1V_VLSLFX <> 0 
			aAdd( aLogErro, { "T1V_VLSLFX", "000655", "T1V", nRecno } ) //STR0655 - Se Und Sal Fixo for igual a (7), o campo deve ser preenchido com 0.	
		EndIf
		
		//dscSalVar
		If Empty(T1V->T1V_ESSVR)
			aAdd( aLogErro, { "T1V_DESSVR", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Endif	
	Endif
	
	//undSalFixo	
	If Empty(T1V->T1V_UNSLFX)
		aAdd( aLogErro, { "T1V_UNSLFX", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Else
		If !(T1V->T1V_UNSLFX $ ("1|2|3|4|5|6|7|"))
			aAdd( aLogErro, { "T1V_UNSLFX", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf	
	EndIf
	
	//********************************************
	// -> infoContrato/duracao	 
	//********************************************			
	//tpContr
	If Empty(T1V->T1V_TPCONT)
		aAdd( aLogErro, { "T1V_TPCONT", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !(T1V->T1V_TPCONT $ ("1|2|"))
			aAdd( aLogErro, { "T1V_TPCONT", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf
	EndIf
	
	//dtTerm	
	If T1V->T1V_TPCONT == '2' 
		If Empty(T1V->T1V_DTTERM)
			aAdd( aLogErro, { "T1V_DTTERM", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If T1V->T1V_DTTERM <= T1V->T1V_DTADMI
				aAdd( aLogErro, { "T1V_DTTERM", "000619", "T1V", nRecno } ) //STR0619 - "Para Tipo de Contrato igual a 2 deve existir uma Data Termino posterior a Data de Admissão" 		
			EndIf
		EndIf	
	Endif
	
	
	//**********************************
	// -> localTrabalho/localTrabGeral
	//**********************************
	//tpInsc - nrInsc - descComp
	If !Empty(T1V->T1V_TPINSC) .Or. !Empty(T1V->T1V_NRINSC) .Or. !Empty(T1V->T1V_DESLOT) 
		
		//tpInsc
		If Empty(T1V->T1V_TPINSC)
			aAdd( aLogErro, { "T1V_TPINSC", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//nrInsc
		If Empty(T1V->T1V_NRINSC)
			aAdd( aLogErro, { "T1V_NRINSC", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio		
		EndIf
		
		//descComp - Não tem validação no layout
				
	EndIf
		
	//**********************************
	// -> localTrabalho/localTrabDom
	//**********************************
	//tpLograd - dscLograd - nrLograd - complemento - bairro - cep - codMunic - uf
	If !Empty(T1V->T1V_TPLOGD) .Or. !Empty(T1V->T1V_DELOGD) .Or. !Empty(T1V->T1V_NRLOGD) .OR. !Empty(T1V->T1V_COMLGD) .Or.;
		 !Empty(T1V->T1V_BAIRTD) .Or. !Empty(T1V->T1V_CEPLTD) .Or. !Empty(T1V->T1V_UFTRBD) .Or. !Empty(T1V->T1V_CMUNTD)
		
		//tpLograd
		If Empty(T1V->T1V_TPLOGD)
			aAdd( aLogErro, { "T1V_TPLOGD", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//dscLograd
		If Empty(T1V->T1V_DELOGD)
			aAdd( aLogErro, { "T1V_DELOGD", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio		
		EndIf
		
		//nrLograd
		If Empty(T1V->T1V_NRLOGD)
			aAdd( aLogErro, { "T1V_NRLOGD", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio		
		EndIf
		
		//cep
		If Empty(T1V->T1V_CEPLTD)
			aAdd( aLogErro, { "T1V_CEPLTD", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//codMunic
		If Empty(T1V->T1V_UFTRBD)
			aAdd( aLogErro, { "T1V_UFTRBD", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio		
		EndIf
		
		//uf
		If Empty(T1V->T1V_CMUNTD)
			aAdd( aLogErro, { "T1V_CMUNTD", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio		
		EndIf
					
	EndIf
	
	//**********************************
	// -> horContratual
	//**********************************
	//qtdHrsSem - tpJornada - dscTpJorn - tmpParc 
	If !Empty(T1V->T1V_QTDHJS) .Or. !Empty(T1V->T1V_TPJORN) .Or. !Empty(T1V->T1V_DTPJOR) .OR. !Empty(T1V->T1V_TMPARC) 
		
		//qtdHrsSem
		If Empty(T1V->T1V_QTDHJS)
			aAdd( aLogErro, { "T1V_QTDHJS", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//tpJornada
		If !Empty(T1V->T1V_TPJORN) 
			If !(T1V->T1V_TPJORN $ ('1|2|9'))
				aAdd( aLogErro, { "T1V_TPJORN", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			Endif
		Endif
	
		//dscTpJorn
		If T1V->T1V_TPJORN == '9'
			If Empty(T1V->T1V_DTPJOR)
				aAdd( aLogErro, { "T1V_DTPJOR", "000657", "T1V", nRecno } ) //STR0657 - "Se o 'Tipo de jornada' for igual a '2', o campo 'Descrição do tipo de jornada' deve ser preenchido obrigatoriamente."
			EndIf
		EndIf
		
		//tmpParc
		If Empty(T1V->T1V_TMPARC)
			aAdd( aLogErro, { "T1V_TMPARC", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf			
	EndIf
	
	
	//**********************************
	// -> horContratual/horario
	//**********************************
	//dia - codHorContrat 
	T3U->( DbSetOrder( 1 ) )
	If T3U->( MsSeek( xFilial( "T3U" ) + T1V->T1V_ID + T1V->T1V_VERSAO) ) 
		While T3U->(!Eof()) .And. T3U->T3U_ID+T3U->T3U_VERSAO == T1V->T1V_ID+T1V->T1V_VERSAO
					
			//dia
			If Empty(T3U->T3U_CODDIA)
				aAdd( aLogErro, { "T3U_CODDIA", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(T3U->T3U_CODDIA $ ('1|2|3|4|5|6|7|8|'))
					aAdd( aLogErro, { "T3U_CODDIA", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				Endif
			EndIf
			
			//codHorContrat
			If Empty(T3U->T3U_CODHOR)
				aAdd( aLogErro, { "T3U_CODHOR", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C90", T3U->T3U_CODHOR, 3, , @aLogErro, /*Data validacao periodo*/, { "T1V", "T3U_CODHOR", nRecno } )
			EndIf
					
			T3U->( dbSkip() )
		EndDo
	EndIf
	
	//********************************************
	// -> infoContrato/filiacaoSindical
	//********************************************
	//cnpjSindTrab
	If !Empty(T1V->T1V_CNPJSD)
		If!CGC(T1V->T1V_CNPJSD,,.F.)
			aAdd(aLogErro,{"T1V_CNPJSD", "000651", "T1V",nRecno}) //"STR0651 - O CNPJ é inválido.
		EndIf	
	EndIf
	//--------------------------------------------
	
	//********************************************
	// -> infoContrato/alvaraJudicial
	//********************************************
	//nrProcJud
	If Empty(T1V->T1V_ALVJUD)
		nIdade  := xFunAge( C9V->C9V_DTNASC )
		cCodCat := Posicione("C87",1, xFilial("C87") + T1V->T1V_CODCAT,"C87_CODIGO") 
		If nIdade < 14
			aAdd( aLogErro, { "T1V_ALVJUD", "000758", "T1V", nRecno } ) //STR0758 - Na admissão de menores de 14 anos, o preechimentos do campo 'Id Proc Jud'(Dados do Alvará Judicial) é obrigatório.
		ElseIf ( nIdade >= 14 .and. nIdade < 16 ) .and. cCodCat <> "103"
			aAdd( aLogErro, { "T1V_ALVJUD", "000759", "T1V", nRecno } ) //STR0759 - Na admissão de menores com a idade entre 14 e 16 anos, com 'Id. Categoria'(Categoria) diferente de 'Aprendiz', o preechimentos do campo 'Id Proc Jud'(Dados do Alvará Judicial) é obrigatório.
		EndIf
	Else
		xValRegTab( "C1G", T1V->T1V_ALVJUD, 3, , @aLogErro, /*Data validacao periodo*/, { "T1V", "T1V_ALVJUD", nRecno } )
	EndIf
	
	
	//ATUALIZO O STATUS DO REGISTRO
	//1 = Registro Invalido        
	//0 = Registro Valido        	  
	cStatus := Iif( Len(aLogErro) > 0, "1", "0" )

	If RecLock( "T1V", .F. )
		T1V->T1V_STATUS := cStatus
		T1V->( MsUnlock() )
	EndIf

EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
//-------------------------------------------------------------------
/*/{Protheus.doc} FVldCabAlt 

Validacao generica dos cabecalhos para alteração contratual

@Param:
aLogErro	- Array contendo as inconsistencias do registro
nRecno

@Return:

@author Daniel Schimidt
@since 02/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function FVldCabAlt( aLogErro, nRecno )

Local aDadosUtil	:= {}
Local aAreaT1V	:= {}
Local cLayout 	:= "2206"

Local cDtaAltT1V	:= ""
Local cData		:= ""


//###############################################################################
//Regras do Trabalhador 
//###############################################################################
FVldCab( aLogErro, cLayout )

//###############################################################################
//Regras Alteração Contratual
//###############################################################################

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_EXISTE_VINCULO:
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
aDadosUtil := {}
aAdd( aDadosUtil, { T1V->T1V_CPF } )
xVldRegra( "T1V", "REGRA_EXISTE_VINCULO", @aLogErro, aDadosUtil, "T1V" )
//-------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_ALTERA_CATEG.: Só é possível alteração de categoria de trabalhadores nas seguintes opções: 
//de [102, 105, 106] para [101].	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
if POSICIONE("C87",1, xFilial("C87") + T1V->T1V_CODCAT,"C87_CODIGO") == "101"
	cDtaAltT1V := T1V->T1V_DTALT	  
	aAreaT1V	:=	T1V->( GetArea() )
	T1V->( DbSetOrder( 3 ) )
	cData := DATE()
	IF MsSeek( xFilial( "T1V" ) + T1V->T1V_CPF + "1" )
		if T1V->T1V_DTALT < cDtaAltT1V 
			aAreaT1V	:=	T1V->( GetArea() )
			T1V->( DbSetOrder( 1 ) )
			if MsSeek( xFilial("T1V") + T1V->T1V_ID + T1V->T1V_VERSAO )
				if	!(POSICIONE("C87",1, xFilial("C87") + T1V->T1V_CODCAT,"C87_CODIGO")) $ "102|105|106"
					aAdd( aLogErro, { "T1V_CODFUN", "000702", "T1V", nRecno } ) //Só é possível alteração de categoria de trabalhadores nas seguintes opções: de [102, 105, 106] para [101].	
				endif
			endif
			RestArea( aAreaT1V )
		endif
	Endif
	RestArea( aAreaT1V )
Endif
//-------------------------------------------------------------------------------
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_VINCULO_ATIVO_NA_DTEVENTO:
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
aDadosUtil := {}
aAdd( aDadosUtil, { T1V->T1V_CPF, dDataBase } )
xVldRegra( "T1V", "REGRA_VINCULO_ATIVO_NA_DTEVENTO", @aLogErro, aDadosUtil, "T1V" )
//-------------------------------------------------------------------------------	
	
Return()


//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc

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
Local cChvRegAnt	:= ""
Local aGravaT1V  	:= {}
Local aGravaT3U  	:= {}
Local aAreaT1V  	:= {}

Local oModelT1V  	:= Nil
Local oModelT3U  	:= Nil

Begin Transaction
	
	//Posiciona o item
	T1V->( dbGoTo(nRecno) )
	
	//Carrego a Estrutura dos Models a serem gravados
	oModelT1V := oModel:GetModel( "MODEL_T1V" )
	oModelT3U := oModel:GetModel( "MODEL_T3U" )																
	
	//Função para carregar os valores correntes do cadastro
	TAF276Carr( oModelT1V, oModelT3U, @aGravaT1V, @aGravaT3U )
					
	//Seto o Registro corrente como Inativo
	FAltRegAnt( "T1V", "2" )
					
	//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
	TAF276Comm( oModel, oModelT1V, oModelT3U, aGravaT1V, aGravaT3U, .T. )
			
	FwFormCommit( oModel )
	TAFAltStat( 'T1V', "6" )  
	
End Transaction

Return ( .T. )
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Chv

@Param  oModel  -> Modelo de dados

@Return .T.

@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF276Chv( oModel )

Local nOperation 	:= oModel:GetOperation()
Local lRet 		:= .T.

//Apenas realizao a operação quando se tratar de uma operação de Inclusão
If nOperation == MODEL_OPERATION_INSERT   
	lRet := xFunVldUni( "T1V",3, FwFldGet( "T1V_CPF" ) + FwFldGet( "T1V_MATRIC" ) + DToS( FwFldGet( "T1V_DTALT" ) ) + "1" )
EndIf

Return ( lRet )
