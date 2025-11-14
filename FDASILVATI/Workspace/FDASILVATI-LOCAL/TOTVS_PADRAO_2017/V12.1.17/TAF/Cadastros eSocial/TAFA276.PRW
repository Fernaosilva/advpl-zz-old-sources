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

Local oStruT1V as object
Local oStruT3U as object
Local oStruT79 as object
Local oStruT91 as object
Local oModel   as object

oStruT1V := FwFormStruct( 1, "T1V" )
oStruT3U := FwFormStruct( 1, "T3U" )
oStruT79 := FwFormStruct( 1, "T79" )
oStruT91 := FwFormStruct( 1, "T91" )

oModel   := MpFormModel():New( "TAFA276",,{ |oModel| TAF276Chv( oModel ) },{ |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT1V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT3U:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
	oStruT79:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
	oStruT91:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
EndIf

oModel:AddFields( "MODEL_T1V",/*cOwner*/, oStruT1V )

oModel:AddGrid( "MODEL_T3U", "MODEL_T1V", oStruT3U )
oModel:GetModel( "MODEL_T3U" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3U" ):SetUniqueLine( { "T3U_CODDIA","T3U_CODHOR" } )
oModel:GetModel( "MODEL_T3U" ):SetMaxLine(99)

oModel:AddGrid( "MODEL_T79", "MODEL_T1V", oStruT79 )
oModel:GetModel( "MODEL_T79" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T79" ):SetUniqueLine( { "T79_CNPJSD" } )
oModel:GetModel( "MODEL_T79" ):SetMaxLine(2)

oModel:AddGrid( "MODEL_T91", "MODEL_T1V", oStruT91 )
oModel:GetModel( "MODEL_T91" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T91" ):SetUniqueLine( { "T91_CODOBS" } )
oModel:GetModel( "MODEL_T91" ):SetMaxLine(99)

oModel:SetRelation( "MODEL_T3U",{ { "T3U_FILIAL", "xFilial('T3U')" }, { "T3U_ID", "T1V_ID" }, { "T3U_VERSAO", "T1V_VERSAO" } },T3U->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_T79",{ { "T79_FILIAL", "xFilial('T79')" }, { "T79_ID", "T1V_ID" }, { "T79_VERSAO", "T1V_VERSAO" } },T79->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_T91",{ { "T91_FILIAL", "xFilial('T91')" }, { "T91_ID", "T1V_ID" }, { "T91_VERSAO", "T1V_VERSAO" } },T91->( IndexKey( 1 ) ) )

oModel:GetModel("MODEL_T1V"):SetPrimaryKey( { "T1V_ID" }, { "T1V_VERSAO" } )

oStruT1V:SetProperty( 'T1V_VLSLFX',MODEL_FIELD_OBRIGAT,.F.)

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

Local cGrpVinc	as character
Local cGrpVinc1 	as character
Local cGrpVinc2 	as character
Local cGrpVinc3 	as character
Local cGrpVinc4 	as character
Local cGrpVinc5 	as character
Local cGrpVinc6 	as character
Local cGrpVinc7 	as character
Local cGrpVinc8 	as character
Local cGrpVinc9 	as character
Local cGrpVinc10 	as character
Local cGrpVinc11 	as character
Local cGrpVinc12 	as character
Local cGrpVinc13 	as character
Local cGrpVinc14 	as character
Local cCmpTrans 	as character

Local nI     		as numeric
Local lBtnOk		as logical	
Local aCmpGrp		as array

Local oModel    	as object
Local oView     	as object
Local oStruT3U	as object
Local oStruT79	as object
Local oStruT91	as object
Local oStruT1V	as object
Local oStruT1Va	as object

cGrpVinc	:= ""
cGrpVinc1 	:= ""
cGrpVinc2 	:= ""
cGrpVinc3 	:= ""
cGrpVinc4 	:= ""
cGrpVinc5 	:= ""
cGrpVinc6 	:= ""
cGrpVinc7 	:= ""
cGrpVinc8 	:= ""
cGrpVinc9 	:= ""
cGrpVinc10	:= ""
cGrpVinc11	:= ""
cGrpVinc12	:= ""
cGrpVinc13	:= ""
cGrpVinc14	:= ""
cCmpTrans 	:= ""

nI     	:= 0
lBtnOk		:= .F.	
aCmpGrp	:= {}

oModel    	:= FWLoadModel( "TAFA276" )
oView     	:= FWFormView():New()
oStruT3U	:= FWFormStruct( 2, "T3U" )
oStruT79	:= FWFormStruct( 2, "T79" )
oStruT91	:= FWFormStruct( 2, "T91" )
oStruT1V	:= Nil
oStruT1Va	:= Nil

oView:SetModel( oModel )

cGrpVinc1	:= "T1V_ID|T1V_CPF|T1V_MATRIC|T1V_NOME|T1V_NIS|T1V_DTALT|T1V_DTEF|T1V_DESALT|"
cGrpVinc2 	:= "T1V_TPREGP|"
cGrpVinc3 	:= "T1V_TPREGJ|T1V_NATATV|T1V_DATAB|T1V_CNPJCP|"
cGrpVinc4	:= "T1V_JUSTPR|"
cGrpVinc5	:= "T1V_TPINAP|T1V_NRINAP|"
cGrpVinc6 	:= "T1V_TPLASM|"
cGrpVinc7 	:= "T1V_CODCGO|T1V_DCODCG|T1V_CODFUN|T1V_DCODFU|T1V_CODCAT|T1V_DCODCA|T1V_CODCAR|T1V_DESCAR|T1V_DTINGC|"
cGrpVinc8 	:= "T1V_VLSLFX|T1V_UNSLFX|T1V_DESSVR|"
cGrpVinc9 	:= "T1V_TPCONT|T1V_DTTERM|"
cGrpVinc10	:= "T1V_TPINSC|T1V_NRINSC|T1V_DESLOT|"
cGrpVinc11	:= "T1V_TPLOGD|T1V_DSCTPL|T1V_DELOGD|T1V_NRLOGD|T1V_COMLGD|T1V_BAIRTD|T1V_CEPLTD|T1V_CMUNTD|T1V_DSCMTD|T1V_UFTRBD|T1V_DUFTRD|"
cGrpVinc12	:= "T1V_QTDHJS|T1V_TPJORN|T1V_DTPJOR|T1V_TMPARC|"
cGrpVinc13	:= "T1V_ALVJUD|T1V_DALVJU|"
cGrpVinc14	:= "T1V_MTVALT|"
cCmpTrans	:= "T1V_PROTUL|	

oStruT1V := FwFormStruct( 2, "T1V" )
oStruT1Va:= FwFormStruct( 2, "T1V",{|x| AllTrim( x ) + "|" $ cCmpTrans } )

oStruT1V:AddGroup( "GRP_VINCULO_01", STR0014, "", 1 ) //"Identificação do Trabalhador"
oStruT1V:AddGroup( "GRP_VINCULO_02", STR0019, "", 1 ) //"Informações do Trabalhador e do Vínculo" 
oStruT1V:AddGroup( "GRP_VINCULO_03", STR0031, "", 1 ) //"Informações de Trabalhador Celetista" 
oStruT1V:AddGroup( "GRP_VINCULO_04", STR0041, "", 1 ) //"Dados sobre Trabalho Temporário"
oStruT1V:AddGroup( "GRP_VINCULO_05", STR0042, "", 1 ) //"Informações do Empregador Contratante de Aprendiz"
oStruT1V:AddGroup( "GRP_VINCULO_06", STR0039, "", 1 ) //"Informações do Trabalhador Estatuario"
oStruT1V:AddGroup( "GRP_VINCULO_07", STR0032, "", 1 ) //"Informações do Contrato de Trabalho"
oStruT1V:AddGroup( "GRP_VINCULO_08", STR0016, "", 1 ) //"Remuneração" 
oStruT1V:AddGroup( "GRP_VINCULO_09", STR0015, "", 1 ) //"Duração"
oStruT1V:AddGroup( "GRP_VINCULO_10", STR0018, "", 1 ) //"Informações do Local de Trabalho"
oStruT1V:AddGroup( "GRP_VINCULO_11", STR0030, "", 1 ) //"Informações do Local de Trabalho Doméstico" 
oStruT1V:AddGroup( "GRP_VINCULO_12", STR0021, "", 1 ) //"Informações do Horário Contratual do Trabalhador"	
oStruT1V:AddGroup( "GRP_VINCULO_13", STR0034, "", 1 ) //"Informações do Alvará Judicial"
oStruT1V:AddGroup( "GRP_VINCULO_14", STR0040, "", 1 ) //"Alterações inerentes ao servidor público"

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

aCmpGrp := StrToKarr( cGrpVinc14, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruT1V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_14" )
Next nI

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT1Va,"T1V")
EndIf 

oView:AddField( "VIEW_T1V" , oStruT1V , "MODEL_T1V" )

oView:AddField( "VIEW_T1Va", oStruT1Va, "MODEL_T1V" )
If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_T1Va', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão" 
EndIf 

oView:AddGrid	( "VIEW_T3U" , oStruT3U , "MODEL_T3U" )
oView:AddGrid	( "VIEW_T79" , oStruT79 , "MODEL_T79" )
oView:AddGrid	( "VIEW_T91" , oStruT91 , "MODEL_T91" )

oStruT91:RemoveField("T91_NOMEVE")
oView:AddIncrementField( "VIEW_T91", "T91_CODOBS" )

oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )
	
oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", STR0019 ) //"Vínculo - Informações do Contrato " 	
oView:CreateHorizontalBox( "T1V", 70, , , "FOLDER_PRINCIPAL" , "ABA01" )

oView:CreateHorizontalBox( "GRIDS", 30, , , "FOLDER_PRINCIPAL", "ABA01" )	
oView:CreateFolder( "FOLDER_PRINCIPAL_VINCULO" , "GRIDS" )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA02', STR0035 ) //"Informações Diárias do Horário Contratual"
oView:CreateHorizontalBox( 'T3U', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA02' )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA03', STR0043 ) //"Filiação Sindical do Trabalhador"
oView:CreateHorizontalBox( 'T79', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA03' )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA04', STR0044 ) //"Observações do Contrato de Trabalho"
oView:CreateHorizontalBox( 'T91', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA04' )

If FindFunction("TafNmFolder")
	oView:AddSheet( "FOLDER_PRINCIPAL", "ABA02", TafNmFolder("recibo")) 
Else 
	oView:AddSheet( "FOLDER_PRINCIPAL", "ABA02", "Protocolo de Transmissão" ) //"Protocolo de Transmissão" 	
Endif 

oView:CreateHorizontalBox( "T1Va", 100, , , "FOLDER_PRINCIPAL" , "ABA02" )

oView:SetOwnerView( "VIEW_T1V" , "T1V" )
oView:SetOwnerView( "VIEW_T1Va", "T1Va")
oView:SetOwnerView( "VIEW_T3U" , "T3U" )
oView:SetOwnerView( "VIEW_T79" , "T79" )
oView:SetOwnerView( "VIEW_T91" , "T91" )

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

Local cChvRegAnt 	as character
Local aGravaT1V  	as array
Local aGravaT3U  	as array
Local aGravaT79  	as array
Local aGravaT91  	as array

Local nOperation 	as numeric

Local oModelT1V 	as object
Local oModelT3U 	as object
Local oModelT79 	as object
Local oModelT91 	as object

Local lRetorno	as logical

Default oModel	:= Nil

cChvRegAnt	:= ""
aGravaT1V	:= {}
aGravaT3U 	:= {}
aGravaT79 	:= {}
aGravaT91 	:= {}

nOperation	:= oModel:GetOperation()

oModelT1V 	:= oModel:GetModel( "MODEL_T1V" )
oModelT3U 	:= oModel:GetModel( "MODEL_T3U" )
oModelT79 	:= oModel:GetModel( "MODEL_T79" )
oModelT91 	:= oModel:GetModel( "MODEL_T91" )

lRetorno	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		
		oModel:LoadValue( "MODEL_T1V", "T1V_VERSAO", xFunGetVer() )

		T1V->( DBSetOrder( 2 ) )
		If T1V->( MsSeek( xFilial( "T1V" ) + T1V->T1V_ID + "1" ) )			
			oModel:LoadValue( "MODEL_T1V", "T1V_VERANT", T1V->T1V_VERSAO )
			oModel:LoadValue( "MODEL_T1V", "T1V_PROTPN", T1V->T1V_PROTUL )
			
			FAltRegAnt( "T1V", "2" ) //Seto o registro corrente como Inativo
		EndIf
		
		//Gravo alteração para o Extemporâneo
		If lGoExtemp
			TafGrvExt( oModel, 'MODEL_T1V', 'T1V' )	
		EndIf

		FwFormCommit( oModel )	
	
	//Alteração ou exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 

		//Verifica se o evento ja foi trasmitido ao RET
	    If T1V->T1V_STATUS $ ( "4" )  
					
			//Função para carregar os valores correntes do cadastro
			TAF276Carr( oModelT1V, oModelT3U, oModelT79, oModelT91, @aGravaT1V, @aGravaT3U, @aGravaT79, @aGravaT91 )
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seto o campo do registro anterior como Inativo             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FAltRegAnt( "T1V", "2" )
		
			//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
			TAF276Comm( oModel, oModelT1V, oModelT3U, oModelT79, oModelT91, aGravaT1V, aGravaT3U, aGravaT79, aGravaT91 )
			
			//Gravo alteração para o Extemporâneo
			If lGoExtemp
				TafGrvExt( oModel, 'MODEL_T1V', 'T1V' )	
			EndIf		
	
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
			//Gravo alteração para o Extemporâneo
			If lGoExtemp
				TafGrvExt( oModel, 'MODEL_T1V', 'T1V' )	
			EndIf	
								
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
/*/{Protheus.doc} TAF276Carr
Função que armazena nos arrays as informações correntes do cadastro

@Param 

oModelT1V - Model da tabela T1V
oModelT3U - Model da tabela T3U
aGravaT1V - Array que armazena as informações da tabela T1V
aGravaT3U - Array que armazena as informações da tabela T3U
aGravaT79 - Array que armazena as informações da tabela T79
aGravaT91 - Array que armazena as informações da tabela T91

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF276Carr( oModelT1V, oModelT3U, oModelT79, oModelT91, aGravaT1V, aGravaT3U, aGravaT79, aGravaT91 )
 
Local nI as numeric

Default oModelT1V := Nil
Default oModelT3U := Nil	
Default oModelT79 := Nil	
Default oModelT91 := Nil	

Default aGravaT1V := {}
Default aGravaT3U := {}
Default aGravaT79 := {}
Default aGravaT91 := {}

nI := 0
					                         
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

For nI := 1 to oModelT79:Length()
	oModelT79:GoLine(nI)

	If !oModelT79:IsDeleted()
		aAdd( aGravaT79,{ oModelT79:GetValue( "T79_CNPJSD" )} )
	EndIf
Next nI	

For nI := 1 to oModelT91:Length()
	oModelT91:GoLine(nI)

	If !oModelT91:IsDeleted()
		aAdd( aGravaT91,{ oModelT91:GetValue( "T91_CODOBS" ),;
		                	oModelT91:GetValue( "T91_OBSERV")})

	EndIf
Next nI	
                       
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Comm
Função que realiza a gravação das informações

@Param 

oModel    - Model que esta sendo editado
oModelT1V - Model da tabela T1V
oModelT3U - Model da tabela T3U
oModelT79 - Model da tabela T79
oModelT91 - Model da tabela T91

aGravaT1V - Array que armazena as informações da tabela T1V
aGravaT3U - Array que armazena as informações da tabela T3U
aGravaT79 - Array que armazena as informações da tabela T79
aGravaT91 - Array que armazena as informações da tabela T91

lFisrOpe  - Indica se a operação que esta sendo realizada se refere a uma inclusão, neste caso os campos
			 de controle de rastro não devem ser gravados 

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF276Comm( oModel, oModelT1V, oModelT3U, oModelT79, oModelT91, aGravaT1V, aGravaT3U, aGravaT79, aGravaT91, lExclu) 

Local cVersao		as character
Local cVerAnt	 	as character
Local cProtocolo 	as character
Local cEvento	 	as character

Local nI	as numeric

Default oModel	:= Nil
Default oModelT1V	:= Nil
Default oModelT3U	:= Nil	
Default oModelT79	:= Nil	
Default oModelT91	:= Nil	

Default aGravaT1V	:= {}
Default aGravaT3U	:= {}
Default aGravaT79	:= {}
Default aGravaT91	:= {}

Default lExclu	:= .F.		

cVersao	:= ""
cVerAnt	:= ""
cProtocolo	:= ""
cEvento	:= ""	

nI	:= 0	

			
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

For nI := 1 to Len( aGravaT79 )
	If nI > 1
		oModelT79:AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T79", "T79_CNPJSD" , aGravaT79[nI][1] )
Next nI           

For nI := 1 to Len( aGravaT91 )
	If nI > 1
		oModelT91:AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T91", "T91_CODOBS" , aGravaT91[nI][1] )
	oModel:LoadValue( "MODEL_T91", "T91_OBSERV" , aGravaT91[nI][2] )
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
Function TAF276Grv( cLayout, nOpc, cFilEv, oXML, cOwner, cFilTran )

Local cCmpsNoUpd	as character
Local cCabecTrab 	as character
Local cCabecVinc 	as character
Local cCpf       	as character
Local cMatric    	as character
Local cChave     	as character
Local cEnter     	as character
Local cMensagem  	as character
Local cInconMsg  	as character
Local cFilC9V		as character
Local cIdEvtTrb  	as character
Local cIdTransf  	as character
Local cCodEvent 	as character
Local cChaveOri		as character
Local cFilOri		as character
Local cProtUl		as character
Local cStatus		as character

Local nI			as numeric
Local nJ     		as numeric
Local nX     		as numeric
Local nSeqErrGrv 	as numeric
Local nT3U     	    as numeric
Local nT79      	as numeric
Local nT91      	as numeric
Local nTamModel	    as numeric
Local nLinha		as numeric
Local nIndChv		as numeric

Local lRet       	as logical
Local lTransmit	    as logical
Local lFoundOrig 	as logical
Local lDelLine   	as logical
Local lEmpty    	as logical
Local lAddline	    as logical
Local lTransf		as logical

Local aIncons    	as array
Local aRulesCad  	as array
Local aRulesVin  	as array
Local aChave     	as array
Local aChaveC9V  	as array
Local aChaveOri  	as array
Local aAreaC9V   	as array
Local aGravaT3U  	as array
Local aGravaT79  	as array
Local aGravaT91  	as array
Local aAreaC9V		as array

Local oModel     	as objetc
Local oModelClo 	as objetc
Local oModelT3U 	as objetc
Local oModelT79 	as objetc
Local oModelT91 	as objetc

Private lVldModel	as logical
Private oDados   	as object

Default cLayout  	:= "2206"
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
Default cOwner  	:= ""
Default cFilTran	:= ""

cCmpsNoUpd	:= "|T1V_FILIAL|T1V_ID|T1V_VERSAO|T1V_VERANT|T1V_PROTUL|T1V_PROTPN|T1V_EVENTO|T1V_STATUS|T1V_ATIVO|"
cCabecTrab	:= "/eSocial/evtAltContratual/ideVinculo"
cCabecVinc	:= "/eSocial/evtAltContratual/altContratual" 
cCpf     	:= ""
cMatric   	:= ""
cChave   	:= "" 
cEnter    	:= Chr(13) + Chr(10)
cMensagem 	:= ""
cInconMsg 	:= ""
cFilC9V		:= ""
cIdEvtTrb 	:= ""
cCodEvent	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")
cChaveOri	:= ""
cFilOri		:= ""
cProtUl		:= ""
cStatus		:= ""
cIdTransf	:= ""

nI			:= 0
nJ    		:= 0
nX    		:= 0
nSeqErrGrv	:= 0
nT3U     	:= 0
nT79    	:= 0
nT91     	:= 0
nTamModel	:= 0
nLinha		:= 0
nIndChv		:= 10

lRet      	:= .F.
lTransmit	:= .F.
lFoundOrig	:= .F.
lDelLine 	:= .F.
lEmpty   	:= .F.
lAddline	:= .T.
lTransf		:= .F.

aIncons  	:= {}
aRulesCad 	:= {}
aRulesVin 	:= {}
aChave    	:= {}
aChaveC9V 	:= {}
aChaveOri 	:= {}
aAreaC9V 	:= {}
aGravaT3U	:= {}
aGravaT79	:= {}
aGravaT91	:= {}
aAreaC9V	:= {}

oModel   	:= Nil
oModelClo	:= Nil
oModelT3U	:= Nil
oModelT79	:= Nil
oModelT91	:= Nil

lVldModel	:= .T. 
oDados   	:= Nil

If !TafVldAmb("2") 
	cMensagem := STR0037 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	oDados := oXML
	
	If nOpc == 3
		cTagOper := "/inclusao"
	ElseIf nOpc == 4
		cTagOper := "/alteracao"
	ElseIf nOpc == 5
		cTagOper := "/exclusao"
	EndIf
	
	//Verifico se a integração é fruto de uma transferencia
	If !Empty(cFilTran) .And. TAFColumnPos( "C9V_IDTRAN" )
		cFilOri := FTafGetFil( cFilTran , @aIncons , "C9V" )

		//Indica se é um funcionario vindo de uma transferencia.
		If !Empty(cFilOri)
			lTransf := .T.
		Else	
			Aadd( aIncons, "Não foi encontrada no TAF uma filial de transferência correspondente a filial original enviada no registro.") 
			lAltPend := .T.		
		EndIf

	EndIf	
	
	cCpf    := FTafGetVal( cCabecTrab + "/cpfTrab"  , 'C', .F., @aIncons, .F., '', '' )
	cMatric := FTafGetVal( cCabecTrab + "/matricula", 'C', .F., @aIncons, .F., '', '' )
	
	//Chave do Registro
	aAdd( aChave, { "C", "T1V_CPF"   , cCpf, .T. } )
	aAdd( aChave, { "C", "T1V_MATRIC", cMatric, .T. } )
	Aadd( aChave, { "D", "T1V_DTALT" , FTafGetVal( cCabecVinc + "/dtAlteracao", 'D', .F., @aIncons, .F., '', '' ), .T.} )
	Aadd( aChave, { "D", "T1V_DTEF"  , FTafGetVal( cCabecVinc + "/dtEf", 'D', .F., @aIncons, .F., '', '' ), .T.} )
	
	cChave	:= Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1] ) + Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1] ) + DTOS( aChave[ 3, 3 ]) + DTOS( aChave[ 4, 3 ])  
	
	//Verifica se o evento ja existe na base
	dbSelectArea("T1V")
	("T1V")->( DbSetOrder( 3 ) )
	If ("T1V")->( MsSeek( FTafGetFil( cFilEv , @aIncons , "T1V" ) + cChave + '1') )
		nOpc := 4
		lTransmit := IIF(T1V->T1V_STATUS == '4',.T.,.F.)
	EndIf
	
	aAreaC9V:= ( "C9V" )->( GetArea() )
	dbSelectArea("C9V")
	
	//C9V_FILIAL+C9V_CPF+C9V_MATRIC+C9V_NOMEVE+C9V_ATIVO 
	C9V->( DbSetOrder( nIndChv ) )

	cFilC9V := FTafGetFil( cFilEv , @aIncons , "C9V" )  
	aAdd( aChaveC9V, { cLayout , cFilC9V, Padr(cCpf, TamSX3("C9V_CPF")[1]) , Padr(cMatric, TamSX3("C9V_MATRIC")[1]) , "" , "S2200" + '1'} ) //alterar2200
	
	If lTransf
		aAdd( aChaveOri, { cLayout , cFilOri, Padr(cCpf, TamSX3("C9V_CPF")[1]) , Padr(cMatric, TamSX3("C9V_MATRIC")[1]) , "" , "S2200" + '1'} ) //alterar2200
	Endif	

	If !(C9V->( MsSeek( aChaveC9V[ 1, 2 ] + aChaveC9V[ 1, 3 ] + aChaveC9V[ 1, 4 ] + aChaveC9V[ 1, 5 ] )) .or.;
	     C9V->( MsSeek( aChaveC9V[ 1, 2 ] + aChaveC9V[ 1, 3 ] + aChaveC9V[ 1, 4 ] + aChaveC9V[ 1, 6 ] )))

		If !lTransf
			Aadd( aIncons, "000010")	//'Para a integração dos eventos de alteração S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou
										//S-2206 (Alteração de Contrato de Trabalho), é necessário que exista o evento S-2200 (Admissão de Trabalhador) 
										//correspondente ao evento de alteração do trabalhador.'
		ElseIf  !(C9V->( MsSeek( aChaveOri[ 1, 2 ] + aChaveOri[ 1, 3 ] + aChaveOri[ 1, 4 ] + aChaveOri[ 1, 6 ] )))
			Aadd( aIncons, "O evento original correspondente a este Trabalhador não existe. Não será possível a integração do evento de transferência.") 
		ElseIf C9V->C9V_STATUS <> '4'
			Aadd( aIncons, "O evento original correspondente a este Trabalhador não foi transmitido. Não será possível a integração do evento de transferência.") 
		Else
			cChaveOri := aChaveOri[ 1, 2 ] + aChaveOri[ 1, 3 ] + aChaveOri[ 1, 4 ] + aChaveOri[ 1, 6 ]
		EndIf

	Else
		
		If C9V->C9V_STATUS == "3"
			Aadd( aIncons, "000012") 	//'O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador)
										//ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2200 (Admissão de Trabalhador) 
										//com inconsistência ou não validado pelo RET.'
		
		Elseif C9V->C9V_STATUS <> '4'
			Aadd( aIncons, "000024") 	//'O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador)
										//ou S-2206 (Alteração de Contrato de Trabalho), S-2200 (Admissão de Trabalhador) com inconsistência ou 
										//não validado pelo RET.'
		EndIf
		
	EndIf
	
	If lTransf
		cIdTransf := GetSx8Num("T1V","T1V_ID") 		
	Else
		cIdEvtTrb := C9V->C9V_ID
	EndIf	
	
	RestArea( aAreaC9V )

	Begin Transaction
		
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "T1V", 3, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA276", cCmpsNoUpd )
			
			//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
			aRulesCad := FRulCad( cCabecTrab, cLayout, "T1V", cCabecVinc, @cInconMsg, @nSeqErrGrv, lTransmit, oModel, aChaveC9V, aIncons, cCodEvent, cOwner, aChaveOri )
	
			//Carrego array com os campos De/Para de gravacao das informacoes ( Vínculo )
			aRulesVin := FRulVinc( cCabecVinc, cLayout, "T1V", @cInconMsg, @nSeqErrGrv, lTransmit, oModel, cCodEvent, cOwner )
						
			//Quando se tratar de uma Exclusao direta apenas preciso realizar
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5
				
				oModel:LoadValue( "MODEL_T1V", "T1V_FILIAL", T1V->T1V_FILIAL )
				
				//Carrego o ID com o ID do evento do trabalhador (S2200).
				If lTransf
					oModel:LoadValue( "MODEL_T1V", "T1V_ID", cIdTransf )
				Else
					oModel:LoadValue( "MODEL_T1V", "T1V_ID", cIdEvtTrb )					
				EndIf	

				//Rodo o aRulesCad para gravar as informacoes
				For nI := 1 to Len( aRulesCad )
					oModel:LoadValue( "MODEL_T1V", aRulesCad[ nI, 01 ], FTafGetVal( aRulesCad[ nI, 02 ], aRulesCad[nI, 03], aRulesCad[nI, 04], @aIncons, .F. ) )
				Next nI
				
				For nI := 1 to Len( aRulesVin )
					oModel:LoadValue( "MODEL_T1V", aRulesVin[ nI, 01 ], FTafGetVal( aRulesVin[ nI, 02 ], aRulesVin[nI, 03], aRulesVin[nI, 04], @aIncons, .F. ) )
				Next nI
				
				//***********
				//Hora Contratual
				//***********		
				cT3UPath := cCabecVinc + "/infoContrato/horContratual/horario"

				//Recebo o tamanho do modelo
				nTamModel 	:= oModel:GetModel( "MODEL_T3U" ):Length()
				lAddLine 	:= .T.
				
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Hora Contratual )
				If nOpc == 4 .AND. TafXNode( oDados, cCodEvent, cOwner, (cT3UPath + "[1]/dia"), cT3UPath + "/dia" ) .AND. ;
									  TafXNode( oDados, cCodEvent, cOwner, (cT3UPath + "[1]/codHorContrat"), cT3UPath + "/codHorContrat" ) 
									  
					For nJ := 1 to nTamModel
						oModel:GetModel( "MODEL_T3U" ):GoLine(nJ)
						oModel:GetModel( "MODEL_T3U" ):DeleteLine()
					Next nJ
				Else
					lAddLine := .F.
				EndIf	
	
				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Hora Contratual )
				nT3U	:= 1
				While oDados:XPathHasNode( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nT3U)+ "]" ) .OR. ( nT3U <= nTamModel .AND. !lAddLine )

					If ( nOpc == 3 .And. nT3U > 1 .And. oDados:XPathHasNode( cT3UPath + "[" + cValToChar(nT3U)+ "]" ) ) .OR. ( oDados:XPathHasNode( cT3UPath + "[" + cValToChar(nT3U)+ "]" ) .And. lAddLine )
						oModel:GetModel( "MODEL_T3U" ):lValid:= .T.
						oModel:GetModel( "MODEL_T3U" ):AddLine()
					
					EndIf
					
					If TafXNode( oDados, cCodEvent, cOwner, (cT3UPath + "[" + cValToChar(nT3U) + "]/dia"), cT3UPath + "/dia" )
						oModel:LoadValue( "MODEL_T3U", "T3U_CODDIA", FTafGetVal( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nT3U) + "]/dia", "C", .F., @aIncons, .F., '', '',, @lEmpty ) )
						lDelLine := Iif(lEmpty,.T.,lDelLine)
					EndIf
	 					
					If TafXNode( oDados, cCodEvent, cOwner, (cT3UPath + "[" + cValToChar(nT3U) + "]/codHorContrat"), cT3UPath + "/codHorContrat" ) .AND. !lDelLine
						oModel:LoadValue( "MODEL_T3U", "T3U_CODHOR" , FGetIdInt( "codHorContrat", "", cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nT3U) + "]/codHorContrat",,,,@cInconMsg, @nSeqErrGrv,,, @lEmpty ) )
						lDelLine := Iif(lEmpty,.T.,lDelLine)
					EndIf
	 					
					//Deleto a linha do modelo caso um campo chave seja excluído
					If lDelLine
						
						nLinha := Iif(!lAddLine, nT3U, nTamModel+nT3U)		
						
						oModel:GetModel( 'MODEL_T3U' ):GoLine(nLinha) 
						oModel:GetModel( 'MODEL_T3U' ):DeleteLine()
						
						lDelLine := .F.
					
					EndIf
						
					nT3U++
				EndDo
				//---------
																										
				//***********
				//Trabalhador Substituido
				//***********	
				cT79Path := cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido"

				//Recebo o tamanho do modelo
				nTamModel	:= oModel:GetModel( "MODEL_T79" ):Length()
				lAddLine 	:= .T.
	
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Trabalhador Substituido )
				If nOpc == 4 .AND. TafXNode( oDados, cCodEvent, cOwner, ( cT79Path + "[1]/cpfTrabSubst"), cT79Path + "/cpfTrabSubst" )					
					For nJ := 1 to nTamModel
						oModel:GetModel( "MODEL_T79" ):GoLine(nJ)
						oModel:GetModel( "MODEL_T79" ):DeleteLine()
					Next nJ
				Else
					lAddLine := .F.
				EndIf	
	
				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Trabalhador Substituido )
				nT79	:= 1
				While oDados:XPathHasNode( cT79Path +"[" + cValToChar(nT79)+ "]" ) .OR. ( nT79 <= nTamModel .AND. !lAddLine )

					If ( nOpc == 3 .And. nT79 > 1 .And. oDados:XPathHasNode( cT79Path + "[" + cValToChar(nT79) + "]" ) ) .OR. ( oDados:XPathHasNode( cT79Path + "[" + cValToChar(nT79) + "]" ) .And. lAddLine )
				
						oModel:GetModel( "MODEL_T79" ):lValid:= .T.
						oModel:GetModel( "MODEL_T79" ):AddLine()
						
					EndIf
										
					If TafXNode( oDados, cCodEvent, cOwner, ( cT79Path + "[" + cValToChar(nT79) + "]/cpfTrabSubst"), cT79Path + "/cpfTrabSubst" )
						oModel:LoadValue( "MODEL_T79", "T79_CPF", FTafGetVal( cT79Path + "[" + cValToChar(nT79) + "]/cpfTrabSubst", "C", .F., @aIncons, .F., '', '',, @lEmpty ) )
						lDelLine := Iif(lEmpty,.T.,lDelLine)
					EndIf
	 					
					//Deleto a linha do modelo caso um campo chave seja excluído
					If lDelLine
						
						nLinha := Iif(!lAddLine, nT79, nTamModel+nT79)		
						
						oModel:GetModel( 'MODEL_T79' ):GoLine(nLinha) 
						oModel:GetModel( 'MODEL_T79' ):DeleteLine()
						
						lDelLine := .F.
					
					EndIf
	 					
					nT79++
				EndDo

			EndIf
			
			//***********************************
			//Observações do contrato de trabalho
			//***********************************
			cT91Path := cCabecVinc + "/infoContrato/observacoes"
	
			//Recebo o tamanho do modelo
			nTamModel 	:= oModel:GetModel( "MODEL_T91" ):Length()
			lAddLine 	:= .T.
				
			//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Observações do contrato de trabalho )
			If nOpc == 4 .and. TafXNode( oDados, cCodEvent, cOwner, (cT91Path + "[1]/observacao" ), cT91Path + "/observacao" )
				For nX := 1 to nTamModel
					oModel:GetModel( "MODEL_T91" ):GoLine(nX)
					oModel:GetModel( "MODEL_T91" ):DeleteLine()
				Next nX
			Else
				lAddLine := .F.
			EndIf	

			//Rodo o XML parseado para gravar as novas informacoes no GRID ( Observações do contrato de trabalho )
			nT91  	:= 1
			While oDados:XPathHasNode( cT91Path + "[" + cValToChar(nT91)+ "]" ) .OR. ( nT91 <= nTamModel .AND. !lAddLine )
				
				If ( nOpc == 3 .And. nT91 > 1 .And. oDados:XPathHasNode( cT91Path + "[" + cValToChar(nT91) + "]" ) ) .OR. ( oDados:XPathHasNode( cT91Path + "[" + cValToChar(nT91) + "]" ) .And. lAddLine )
			
					oModel:GetModel( "MODEL_T91" ):lValid:= .T.
					oModel:GetModel( "MODEL_T91" ):AddLine()
				
				EndIf
									
				If TafXNode( oDados, cCodEvent, cOwner, (cT91Path +"[" + cValToChar(nT91) + "]/observacao" ), cT91Path + "/observacao" )
					oModel:LoadValue( "MODEL_T91", "T91_CODOBS", StrZero(nT91,6) )
					oModel:LoadValue( "MODEL_T91", "T91_OBSERV", FTafGetVal( cCabecVinc + "/infoContrato/observacoes[" + cValToChar(nT91) + "]/observacao", "C", .F., @aIncons, .F., '', '',, @lEmpty ) )
					lDelLine := Iif(lEmpty,.T.,lDelLine)
				EndIf
					
				//Deleto a linha do modelo caso um campo chave seja excluído
				If lDelLine
					
					nLinha := Iif(!lAddLine, nT91, nTamModel+nT91)		
					
					oModel:GetModel( 'MODEL_T91' ):GoLine(nLinha) 
					oModel:GetModel( 'MODEL_T91' ):DeleteLine()
					
					lDelLine := .F.
				
				EndIf
			
				nT91++
			EndDo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Empty(cInconMsg)
				If TafFormCommit( oModel )
					Aadd(aIncons, "ERRO19")
				Else
					lRet  := .T.
				EndIf
			Else
				Aadd (aIncons, cInconMsg)
				DisarmTransaction()
			EndIf

			//Inativa o evento original e copia os dados do Trabalhador na filial destino
			If lRet .And. lTransf .And. !Empty(cChaveOri)
				xTafTransf( cChaveOri, nIndChv, cIdTransf, cFilOri, cFilC9V, aChaveC9V )		
				ConfirmSX8()			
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

Local cXml    	as character
Local cReg			as character
Local cLayout		as character
Local cAliasHora	as character
Local cAliasSind	as character
Local cAliasObs		as character

cXml    	:= ""
cReg		:= "AltContratual"
cLayout		:= "2206"
cAliasHora	:= "T3U"
cAliasSind	:= "T79"
cAliasObs	:= "T91"

Default nRecno:= 0
Default nOpc	:= 0
Default lJob	:= .F.


cXml += FGetVinc( cLayout, "T1V", cAliasHora, cAliasSind, cAliasObs )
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

Local aLogErro   	as array
Local aDadosUtil 	as array
Local aAreaS220 	as array
Local aAreaCUP 	as array

Local cStatus    	as character
Local cLayout	 	as character
Local cCodCatT1V	as character
Local cCodCatCUP 	as character

Local nIdade	 	as numeric
Local lValida    	as logical

aLogErro   	:= {}
aDadosUtil 	:= {}
aAreaS220 	:= {}
aAreaCUP 	:= {}

cStatus    	:= ""
cLayout	 	:= "2206"
cCodCatT1V	:= ""
cCodCatCUP 	:= ""

nIdade	 		:= 0
lValida    	:= .F.

Default cAlias	:= ""
Default nRecno 	:= 1
Default nOpc		:= 1		
Default lJob		:= .F.

lValida := ( T1V->T1V_STATUS $ ( " |1" ) )

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T1V->( Recno() )

If !lValida
	aAdd(aLogErro,{ "T1V_ID", "000305", "T1V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	//********************************************************
	//	Regras Genéricas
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
	CUP->( DBSetOrder( 4 ) ) //CUP_FILIAL + CUP_ID + CUP_VERSAO + CUP_NOMEVE + CUP_MATRIC
	CUP->( MsSeek( xFilial( "CUP" ) + C9V->( C9V_ID + C9V_VERSAO + C9V_NOMEVE ) ) ) 
	aAdd(aDadosUtil,  { T1V->T1V_DTTERM - CUP->CUP_DTADMI, cCodCatT1V, T1V->T1V_ID, T1V->T1V_VERSAO})

	//Posiciono nas categorias
	cCodCatT1V := Posicione("C87",1,xFilial("C87")+T1V->T1V_CODCAT,"C87_CODIGO")
	cCodCatCUP := Posicione("C87",1,xFilial("C87")+CUP->CUP_CODCAT,"C87_CODIGO")
	
	aAreaCUP := ( "CUP" )->( GetArea() )
	
	xVldRegra( cAlias, "REGRA_ADMISSAO_VALIDA_DURACAO_CONTRATO", @aLogErro, aDadosUtil, cAlias )
	aDadosUtil := {}
	
	//REGRA_ALTERA_CATEG
	If cCodCatT1V <> cCodCatCUP
		If !(cCodCatCUP $ "102|103|105|106") 
			aAdd( aLogErro, { "T1V_CODCAT", "000962", "T1V", nRecno } ) //STR0962 - Só é possível alteração de categoria de trabalhadores nas seguintes opções: de 102, 103, 105, 106 para 101.
		Else
			If cCodCatT1V <> "101"
				aAdd( aLogErro, { "T1V_CODCAT", "000962", "T1V", nRecno } ) //STR0962 - Só é possível alteração de categoria de trabalhadores nas seguintes opções: de 102, 103, 105, 106 para 101.
			EndIf
		EndIf
	EndIf
	
	//REGRA_EXISTE_INFO_EMPREGADOR
	aAdd(aDadosUtil, {T1V->T1V_DTALT, , T1V->T1V_FILIAL}) 	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T1V" )
	aDadosUtil := {}
	
	RestArea( aAreaCUP )
	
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
	Else
		aAreaS220 := ( "C9V" )->( GetArea() )
		
		C9V->(DBSetOrder(16))
		C9V->( MsSeek( xFilial("C9V") + T1V->T1V_ID + "S2200" + "1" ) )
		
		If ! ( C9V->C9V_MATRIC == T1V->T1V_MATRIC )
			aAdd( aLogErro, { "T1V_MATRIC", "001010", "T1V", nRecno } ) //STR1010 - A matrícula informada nesta campo, deve corresponder a mesma informada pelo empregador no evento S-2200.
		EndIf
		
		RestArea( aAreaS220 )
		
	EndIf
	
	//**********************************
	// -> altContratual
	//**********************************
	//dtAlteracao
	If Empty(T1V->T1V_DTALT)
		aAdd( aLogErro, { "T1V_DTALT", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//dtEf  
	If !Empty(T1V->T1V_DTEF)
		If T1V->T1V_DTEF < CUP->CUP_DTADMI
			aAdd( aLogErro, { "T1V_DTALT", "001015", "T1V", nRecno } ) //STR1015 - O conteúdo do campo 'Data Efeito' deve ser uma data válida, igual ou posterior à data de admissão.
		EndIf		
	EndIf
	
	
	//**********************************
	// -> vinculo
	//**********************************
	//tpRegPrev
	If Empty(T1V->T1V_TPREGP)
		aAdd( aLogErro, { "T1V_TPREGP", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !(T1V->T1V_TPREGP $ ("1|2|3|"))
			aAdd( aLogErro, { "T1V_TPREGP", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		Else
			If cCodCatT1V == "104" .And. ! T1V->T1V_TPREGP == "1"
				aAdd( aLogErro, { "T1V_TPREGP", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
	EndIf
	
	//**********************************
	// -> infoCeletista
	//**********************************
	//tpRegJor - natAtividade - dtBase - cnpjSindCategProf 
	If T1V->T1V_TPREGJ == "1" .OR. ( !Empty(T1V->T1V_TPREGJ) .Or. !Empty(T1V->T1V_NATATV) .Or. !Empty(T1V->T1V_DATAB) .Or. !Empty(T1V->T1V_CNPJCP) )
		
		//tpRegJor
		If Empty(T1V->T1V_TPREGJ)
			aAdd( aLogErro, { "T1V_TPREGJ", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(T1V->T1V_TPREGJ $ ("1|2|3|4"))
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
	//justProrr
	If cCodCatT1V == "106"
		If Empty(T1V->T1V_JUSTPR)
			aAdd( aLogErro, { "T1V_JUSTPR", "001011", "T1V", nRecno } ) //STR1011 - Se o código da categoria do trabalhador {codCateg} for igual a '106', o preenchimento do campo é obrigatório.;
		Endif
	EndIf
	
	//**********************************
	// -> aprend
	//**********************************	
	If (GetADVFVal("C1E", "C1E_ENTEDU", xFilial("C1E") + FwCodFil(), 3, "" ) == "1") .OR. ( !Empty(T1V->T1V_TPINAP) .OR. !Empty(T1V->T1V_NRINAP) )  	
		//tpInsc
		If Empty(T1V->T1V_TPINAP)
			aAdd( aLogErro, { "T1V_TPINAP", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(T1V->T1V_TPINAP $ ("1|2|"))
				aAdd( aLogErro, { "T1V_TPINAP", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		
		//nrInsc
		If Empty(T1V->T1V_NRINAP)
			aAdd( aLogErro, { "T1V_NRINAP", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !XVldTNrIns( T1V->T1V_TPINAP, T1V->T1V_NRINAP, .T. )
				aAdd( aLogErro, { "T1V_NRINAP", "000739", "T1V", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
			EndIf
		EndIf	
	EndIf
	
	//**********************************
	// -> infoEstatutario
	//**********************************	
	//tpPlanRP
	If !Empty(T1V->T1V_TPLASM) .AND. !(T1V->T1V_TPLASM $ ("1|2|"))
		aAdd( aLogErro, { "T1V_TPLASM", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	EndIf
		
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
	Endif

	//dscSalVar
	If T1V->T1V_UNSLFX $ '6|7'
		If Empty(T1V->T1V_DESSVR)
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
			If T1V->T1V_DTTERM <= CUP->CUP_DTADMI
				aAdd( aLogErro, { "T1V_DTTERM", "000619", "T1V", nRecno } ) //STR0619 - "Para Tipo de Contrato igual a 2 deve existir uma Data Termino posterior a Data de Admissão" 		
			EndIf
		EndIf	
	Endif
	
	//**********************************
	// -> localTrabalho/localTrabGeral
	//**********************************
	//tpInsc - nrInsc - descComp
	If !cCodCatT1V == "104" .OR. !cCodCatT1V == "106"
		
		//tpInsc
		If Empty(T1V->T1V_TPINSC)
			aAdd( aLogErro, { "T1V_TPINSC", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(T1V->T1V_TPINSC $ ("1|3|4|"))
				aAdd( aLogErro, { "T1V_TPINSC", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf		
		EndIf
		
		//nrInsc
		If Empty(T1V->T1V_NRINSC)
			aAdd( aLogErro, { "T1V_NRINSC", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			DBSelectArea( "C92" )
			C92->( DBSetOrder( 6 ))	 		
	 		if DbSeek( xFilial("C92") + T1V->(T1V_TPINSC + T1V_NRINSC) + "1")
				If C92->C92_STATUS $ (" |1|") 
					AADD(aLogErro,{"C92_NRINSC","000701","T04",nRecno }) //"Número de inscrição não válido. Faça a validação do registro S-1005(Tabela de Estabelecimentos e Obras)."
				EndIf 
			Else
	   			AADD(aLogErro,{"T1V_NRINSC","000704","T1V",nRecno })	//"O número de inscrição não consta na tabela S-1005(Tabela de Estabelecimentos e Obras)."
	 		EndIf					
		EndIf
		
		//descComp - Não tem validação no layout
				
	EndIf
	
	//**********************************
	// -> localTrabalho/localTrabDom
	//**********************************
	//tpLograd - dscLograd - nrLograd - complemento - bairro - cep - codMunic - uf
	If !Empty(T1V->T1V_TPLOGD) .Or. !Empty(T1V->T1V_DELOGD) .Or. !Empty(T1V->T1V_NRLOGD) .Or. !Empty(T1V->T1V_COMLGD) .Or.;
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
		
		If cCodCatT1V <> '111'
			//qtdHrsSem
			If Empty(T1V->T1V_QTDHJS)
				aAdd( aLogErro, { "T1V_QTDHJS", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
		EndIf
		
		//tpJornada
		If !Empty(T1V->T1V_TPJORN) 
			If !(T1V->T1V_TPJORN $ ('1|2|3|9'))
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
		Else
			If !(T1V->T1V_TMPARC $ ("0|1|2|3"))
				aAdd( aLogErro, { "T1V_TMPARC", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			Else
				If T1V->T1V_TMPARC == '1' .And. cCodCatT1V <> '104'
					aAdd( aLogErro, { "T1V_TMPARC", "001073", "T1V", nRecno } ) //STR1073 - O código [1] só é válido se{codCateg} = [104].
				EndIf
			EndIf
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
			If Empty(T3U->T3U_CODDIA) .And. T1V->T1V_TPJORN <> '9'
				aAdd( aLogErro, { "T3U_CODDIA", "000010", "T1V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(T3U->T3U_CODDIA $ ('1|2|3|4|5|6|7|8|'))
					aAdd( aLogErro, { "T3U_CODDIA", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				Endif
			EndIf
				
			//codHorContrat
			If Empty(T3U->T3U_CODHOR) .And. T1V->T1V_TPJORN <> '9'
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
	T79->( DbSetOrder( 1 ) )
	If T79->( MsSeek( xFilial( "T79" ) + T1V->T1V_ID + T1V->T1V_VERSAO + "S2206" + T1V->T1V_CNPJSD) ) 
		While T79->(!Eof()) .And. T79->T79_ID+T79->T79_VERSAO == T1V->T1V_ID+T1V->T1V_VERSAO
			If !Empty(T1V->T1V_CNPJSD)
				If!CGC(T1V->T1V_CNPJSD,,.F.)
					aAdd(aLogErro,{"T1V_CNPJSD", "000651", "T1V",nRecno}) //"STR0651 - O CNPJ é inválido.
				EndIf	
			EndIf
			T79->( dbSkip() )
		EndDo
	EndIf
	
	//********************************************
	//eSocial/.../infoContrato/observacoes
	//********************************************
	//observacao
	//(cAliasObs)->( &( cAliasObs + "_OBSERV"))
	//--------------------------------------------


	//********************************************
	// -> infoContrato/alvaraJudicial
	//********************************************
	//nrProcJud
	If Empty(T1V->T1V_ALVJUD)
		nIdade  := xFunAge( C9V->C9V_DTNASC )
		If nIdade < 14
			aAdd( aLogErro, { "T1V_ALVJUD", "000758", "T1V", nRecno } ) //STR0758 - Na admissão de menores de 14 anos, o preechimentos do campo 'Id Proc Jud'(Dados do Alvará Judicial) é obrigatório.
		ElseIf ( nIdade >= 14 .and. nIdade < 16 ) .and. cCodCatT1V <> "103"
			aAdd( aLogErro, { "T1V_ALVJUD", "000759", "T1V", nRecno } ) //STR0759 - Na admissão de menores com a idade entre 14 e 16 anos, com 'Id. Categoria'(Categoria) diferente de 'Aprendiz', o preechimentos do campo 'Id Proc Jud'(Dados do Alvará Judicial) é obrigatório.
		EndIf
	Else
		xValRegTab( "C1G", T1V->T1V_ALVJUD, 3, , @aLogErro, /*Data validacao periodo*/, { "T1V", "T1V_ALVJUD", nRecno } )
	EndIf
	
	//********************************************
	// -> infoContrato/servPubl
	//********************************************
	//mtvAlter
	If cCodCatT1V $ ("301|302|303|304|305|306|307|308|309|")
		If Empty(T1V->T1V_MTVALT)
			aAdd( aLogErro, { "T1V_MTVALT", "001013", "T1V", nRecno } ) //STR1013 - Se a categoria do trabalhador pertencer ao grupo 'agente público' (301,302,303,304,305,306,307,308,309), o preenchimento do campo 'Motivo Alter' é obrigatório.
		Else
			If !(T1V->T1V_MTVALT $ ('1|2|3|8|9|'))
				aAdd( aLogErro, { "T1V_MTVALT", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			Endif
		EndIf
	EndIf
	
	
	//******************************
	//ATUALIZO O STATUS DO REGISTRO
	//1 = Registro Invalido        
	//0 = Registro Valido  
	//******************************     	  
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

Local aDadosUtil	as array
Local aAreaT1V	as array

Local cLayout 	as character
Local cDtaAltT1V	as character
Local cData		as character

Default aLogErro	:= {}
Default nRecno	:= 0

aDadosUtil	:= {}
aAreaT1V	:= {}

cLayout 	:= "2206"
cDtaAltT1V	:= ""
cData		:= ""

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
//de [102, 103, 105, 106] para [101].	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
if POSICIONE("C87",1, xFilial("C87") + T1V->T1V_CODCAT,"C87_CODIGO") == "101"
	
	cDtaAltT1V	:= T1V->T1V_DTALT	  
	aAreaT1V	:=	T1V->( GetArea() )
	T1V->( DbSetOrder( 3 ) )
	cData := DATE()
	
	If MsSeek( xFilial( "T1V" ) + T1V->T1V_CPF + "1" )
		If T1V->T1V_DTALT < cDtaAltT1V 
			aAreaT1V	:=	T1V->( GetArea() )
			T1V->( DbSetOrder( 1 ) )
			if MsSeek( xFilial("T1V") + T1V->T1V_ID + T1V->T1V_VERSAO )
				if	!(POSICIONE("C87",1, xFilial("C87") + T1V->T1V_CODCAT,"C87_CODIGO")) $ "102|103|105|106"
					aAdd( aLogErro, { "T1V_CODFUN", "000702", "T1V", nRecno } ) //Só é possível alteração de categoria de trabalhadores nas seguintes opções: de [102, 103, 105, 106] para [101].	
				endif
			endif
			RestArea( aAreaT1V )
		Endif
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

	
Return()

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
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local cChvRegAnt	as character
Local aGravaT1V 	as array
Local aGravaT3U 	as array
Local aGravaT79 	as array
Local aGravaT91 	as array
Local aAreaT1V 		as array

Local oModelT1V	as object
Local oModelT3U	as object
Local oModelT79	as object
Local oModelT91	as object

Default oModel	:= Nil
Default nRecno	:= 1
Default lRotExc	:= .F.

cChvRegAnt	:= ""
aGravaT1V 	:= {}
aGravaT3U 	:= {}
aGravaT79 	:= {}
aGravaT91 	:= {}
aAreaT1V	:= {}

oModelT1V 	:= Nil
oModelT3U 	:= Nil
oModelT79 	:= Nil
oModelT91 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction
	
	//Posiciona o item
	T1V->( dbGoTo(nRecno) )
	
	//Carrego a Estrutura dos Models a serem gravados
	oModelT1V := oModel:GetModel( "MODEL_T1V" )
	oModelT3U := oModel:GetModel( "MODEL_T3U" )
	oModelT79 := oModel:GetModel( "MODEL_T79" )
	oModelT91 := oModel:GetModel( "MODEL_T91" )
	
	//Função para carregar os valores correntes do cadastro
	TAF276Carr( oModelT1V, oModelT3U, oModelT79, oModelT91, @aGravaT1V, @aGravaT3U, @aGravaT79, @aGravaT91 )
					
	//Seto o Registro corrente como Inativo
	FAltRegAnt( "T1V", "2" )
					
	//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
	TAF276Comm( oModel, oModelT1V, oModelT3U, oModelT79, oModelT91, aGravaT1V, aGravaT3U, aGravaT79, aGravaT91, .T. )
	
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T1V', 'T1V' )	
	EndIf
			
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

Local nOperation	as numeric
Local lRet			as logical

Default oModel := Nil

nOperation	:= oModel:GetOperation()
lRet 		:= .T.

//Apenas realizao a operação quando se tratar de uma operação de Inclusão
If nOperation == MODEL_OPERATION_INSERT   
	lRet := xFunVldUni( "T1V",3, FwFldGet( "T1V_CPF" ) + FwFldGet( "T1V_MATRIC" ) + DToS( FwFldGet( "T1V_DTALT" ) ) + DToS( FwFldGet( "T1V_DTEF" ) ) + "1" )
EndIf

Return ( lRet )

//---------------------------------------------------------------------
/*/{Protheus.doc} xTafTransf
Funcao que inativa o trabalhador original e grava o ID entre eles

@author fabio.santana
@since 23/04/2018
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function xTafTransf( cChaveOri, nIndPos, cIdTransf, cFilOri, cFilTaf, aChaveC9V )

Local oModel		:= Nil

Local aGrava     := {}
Local aGravaCUP  := {}
Local aGravaC9Y  := {}
Local aGravaCRQ  := {}
Local aGravaT3L  := {}
Local aGravaT80  := {}
Local aGravaT90  := {}

//Carrego a Estrutura dos Models a serem gravados
Local oModelC9V := Nil
Local oModelCUP := Nil
Local oModelC9Y := Nil
Local oModelCRQ := Nil
Local oModelT3L := Nil
Local oModelT80 := Nil
Local oModelT90 := Nil

Local aAreaC9V := C9V->(GetArea())

Local nPosId	:= 0	
Local nPosFil   := 0
Local nPosID    := 0

Local cFilBkp   := cFilant

Default cChaveOri  := ""
Default nIndPos	   := 1
Default cFilOri	   := ""
Default cFilTaf	   := ""

Begin Transaction

	//Registro Original
	
	("C9V")->( DbSetOrder( nIndPos ) )
	If ("C9V")->( MsSeek( cChaveOri) )
		
		cFilAnt := cFilOri

		//Clone do S-2200 Original
		oModel := FWLoadModel( 'TAFA278' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
	
		//oModel:SetOperation(4)
		oModel:Activate()

		oModelC9V := oModel:GetModel( "MODEL_C9V" )
		oModelCUP := oModel:GetModel( "MODEL_CUP" )
		oModelC9Y := oModel:GetModel( "MODEL_C9Y" )
		oModelCRQ := oModel:GetModel( "MODEL_CRQ" )
		oModelT3L := oModel:GetModel( "MODEL_T3L" )
		oModelT80 := oModel:GetModel( "MODEL_T80" )
		oModelT90 := oModel:GetModel( "MODEL_T90" )	
		
		//Armazeno as informações correntes do cadastro
		TAF278Carr( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, oModelT80, oModelT90, @aGrava, @aGravaCUP, @aGravaC9Y, @aGravaCRQ, @aGravaT3L, @aGravaT80, @aGravaT90 )
		
		nPosFil := aScan( aGrava , { | aX | AllTrim( aX[ 1 ] ) == "C9V_FILIAL" } )
		If nPosFil > 0 .And. !Empty(aGrava[nPosFil,2])
			aGrava[nPosFil,2] := cFilTaf		
		EndIf	
		
		nPosId := aScan( aGrava , { | aX | AllTrim( aX[ 1 ] ) == "C9V_ID" } )
		If nPosId > 0 .And. !Empty(aGrava[nPosId,2])
			aGrava[nPosId,2] := cIdTransf
		EndIf	

		nPosID := aScan( aGrava , { | aX | AllTrim( aX[ 1 ] ) == "C9V_IDTRAN" } )
		If nPosID > 0 
			aGrava[nPosID,2] := cChaveOri		
		EndIf
		
		cFilant := cFilBkp

		//Carrego o modelo com as informações gravadas nos ARRAYs alimentados na função TAF278CARR 
		TAF278Comm( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, oModelT80, oModelT90, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L, aGravaT80, aGravaT90 )

		FwFormCommit( oModel ) 

	EndIf

	//Inativo o evento Original e gravo a chave DE PARA
	If ("C9V")->( MsSeek( cChaveOri) )		
		RecLock("C9V",.F.)		
		//No evento original gravo a chave do evento atual
		C9V->C9V_IDTRAN := aGrava[1,2] + aGrava[4,2] + aGrava[5,2] + 'S22001'
		C9V->C9V_ATIVO := '2'
		MsUnlock()
	Endif	

End Transaction

RestArea(aAreaC9V)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF278Carr
Função que armazena nos arrays as informações correntes do cadastro

@Param 

oModelC9V - Model da tabela C9V
oModelC9Y - Model da tabela C9Y
aGrava    - Array que armazena as informações da tabela C9V
aGravaC9Y - Array que armazena as informações da tabela C9Y

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------

Static Function TAF278Carr( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, oModelT80, oModelT90, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L, aGravaT80, aGravaT90 )
 
Local nI as numeric
	
Default oModel	:= Nil
Default oModelC9V	:= Nil
Default oModelCUP	:= Nil
Default oModelC9Y	:= Nil
Default oModelCRQ	:= Nil
Default oModelT3L	:= Nil
Default oModelT80	:= Nil
Default oModelT90	:= Nil

Default aGrava	    := {}
Default aGravaCUP	:= {}
Default aGravaC9Y	:= {}
Default aGravaCRQ	:= {}
Default aGravaT3L	:= {}
Default aGravaT80	:= {}
Default aGravaT90	:= {}

nI := 0

//******************
//Dados do Trabalhor
//******************                         
For nI := 1 to Len( oModelC9V:aDataModel[ 1 ] )
	Aadd( aGrava, { oModelC9V:aDataModel[ 1, nI, 1 ], oModelC9V:aDataModel[ 1, nI, 2 ] } )
Next nI
//------------------
				
//*******
//Vinculo
//*******
For nI := 1 to Len( oModelCUP:aDataModel[ 1 ] )
	Aadd( aGravaCUP, { oModelCUP:aDataModel[ 1, nI, 1 ], oModelCUP:aDataModel[ 1, nI, 2 ] } )
Next nI
//-------
				
//***********
//Dependentes
//***********															
For nI := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
	oModel:GetModel( "MODEL_C9Y" ):GoLine(nI)
		If !oModel:GetModel( 'MODEL_C9Y' ):IsEmpty()
			If !oModel:GetModel( "MODEL_C9Y" ):IsDeleted()
				aAdd(aGravaC9Y,{oModelC9Y:GetValue("C9Y_IDDEP"),;
	                oModelC9Y:GetValue("C9Y_TPDEP"),;
	                oModelC9Y:GetValue("C9Y_NOMDEP"),;
	                oModelC9Y:GetValue("C9Y_DTNASC"),;
	                oModelC9Y:GetValue("C9Y_CPFDEP"),;
	                oModelC9Y:GetValue("C9Y_DEPIRF"),;
	                oModelC9Y:GetValue("C9Y_DEPSFA"),;       
	                oModelC9Y:GetValue("C9Y_INCTRB")})
			EndIf
		EndIf
Next nI
//-----------
				
//*****************
//Horario Contratual
//*****************
For nI := 1 to oModel:GetModel( "MODEL_CRQ" ):Length()
	oModel:GetModel( "MODEL_CRQ" ):GoLine(nI)
	If !oModel:GetModel( "MODEL_CRQ" ):IsDeleted()
		aAdd(aGravaCRQ,{oModelCRQ:GetValue("CRQ_CODDIA"),;
            oModelCRQ:GetValue("CRQ_CODHOR")})
	EndIf
Next nI					
//-----------------
				
//***********************
//Trabalhador Substituido
//***********************
For nI := 1 to oModel:GetModel( "MODEL_T3L" ):Length()
	oModel:GetModel( "MODEL_T3L" ):GoLine(nI)
	If !oModel:GetModel( "MODEL_T3L" ):IsDeleted()
		aAdd(aGravaT3L,{oModelT3L:GetValue("T3L_CPF")})
	EndIf
Next nI					
//----------------------		

//*********************************
//Filiação Sindical do Trabalhador
//*********************************
For nI := 1 to oModel:GetModel( "MODEL_T80" ):Length()
	oModel:GetModel( "MODEL_T80" ):GoLine(nI)
	If !oModel:GetModel( "MODEL_T80" ):IsDeleted()
		aAdd(aGravaT80,{oModelT80:GetValue("T80_CNPJSD")})
	EndIf
Next nI					
//----------------------				

//************************************
//Observações do contrato de trabalho
//************************************
For nI := 1 to oModel:GetModel( "MODEL_T90" ):Length()
	oModel:GetModel( "MODEL_T90" ):GoLine(nI)
	If !oModel:GetModel( "MODEL_T90" ):IsDeleted()
		aAdd(aGravaT90,{oModelT90:GetValue("T90_CODOBS"),;
						oModelT90:GetValue("T90_OBSERV")})
	EndIf
Next nI					
//----------------------				
                        
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF278Comm
Função que realiza a gravação das informações

@Param 

oModel    - Model que esta sendo editado
oModelC9V - Model da tabela C9V
oModelC9Y - Model da tabela C9Y
aGrava    - Array que armazena as informações da tabela C9V
aGravaC9Y - Array que armazena as informações da tabela C9Y
lFisrOpe  - Indica se a operação que esta sendo realizada se refere a uma inclusão, neste caso os campos
			 de controle de rastro não devem ser gravados 

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF278Comm( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, oModelT80, oModelT90, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L, aGravaT80, aGravaT90 )

Local nI 		 	as numeric

Default oModel		:= Nil
Default oModelC9V	:= Nil
Default oModelCUP	:= Nil
Default oModelC9Y	:= Nil
Default oModelCRQ	:= Nil
Default oModelT3L	:= Nil
Default oModelT80	:= Nil
Default oModelT90	:= Nil

Default aGrava	    := {}
Default aGravaCUP	:= {}
Default aGravaC9Y	:= {}
Default aGravaCRQ	:= {}
Default aGravaT3L	:= {}
Default aGravaT80	:= {}
Default aGravaT90	:= {}

nI 		 	:= 0	
	 
/*----------------------------------------------------------
Neste momento eu realizo a gravação de um novo registro idêntico
ao original, apenas com as alterações nos campos modificados
pelo usuário no cadastro
-----------------------------------------------------------*/			
oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()

//******************
//Dados do Trabalhor
//******************         		
For nI := 1 to Len( aGrava )
	oModel:LoadValue( "MODEL_C9V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
Next nI

//*******
//Vinculo
//*******
For nI := 1 to Len( aGravaCUP )
	oModel:LoadValue( "MODEL_CUP", aGravaCUP[ nI, 1 ], aGravaCUP[ nI, 2 ] )
Next nI
						
//***********
//Dependentes
//***********				
For nI := 1 to Len( aGravaC9Y )
	If nI > 1
		oModel:GetModel( "MODEL_C9Y" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_C9Y", "C9Y_IDDEP" , aGravaC9Y[nI][1] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , aGravaC9Y[nI][2] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP", aGravaC9Y[nI][3] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC", aGravaC9Y[nI][4] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP", aGravaC9Y[nI][5] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF", aGravaC9Y[nI][6] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA", aGravaC9Y[nI][7] )                                                                                                                           
	oModel:LoadValue( "MODEL_C9Y", "C9Y_INCTRB", aGravaC9Y[nI][8] )
Next nI
		            
//*****************
//Horario Contratual
//***************** 
For nI := 1 to Len( aGravaCRQ )
	If nI > 1
		oModel:GetModel( "MODEL_CRQ" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , aGravaCRQ[nI][1] )
	oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , aGravaCRQ[nI][2] )
Next nI		   
		            
//***********************
//Trabalhador Substituido
//***********************
For nI := 1 to Len( aGravaT3L )
	If nI > 1
		oModel:GetModel( "MODEL_T3L" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T3L", "T3L_CPF" , aGravaT3L[nI][1] )
Next nI

//********************************
//Filiação Sindical do Trabalhador
//********************************
For nI := 1 to Len( aGravaT80 )
	If nI > 1
		oModel:GetModel( "MODEL_T80" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T80", "T80_CNPJSD" , aGravaT80[nI][1] )
Next nI					
//----------------------

//***********************************
//Observações do contrato de trabalho
//***********************************
For nI := 1 to Len( aGravaT90 )
	If nI > 1
		oModel:GetModel( "MODEL_T90" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T90", "T90_CODOBS" , aGravaT90[nI][1] )
	oModel:LoadValue( "MODEL_T90", "T90_OBSERV" , aGravaT90[nI][2] )
Next nI					

Return