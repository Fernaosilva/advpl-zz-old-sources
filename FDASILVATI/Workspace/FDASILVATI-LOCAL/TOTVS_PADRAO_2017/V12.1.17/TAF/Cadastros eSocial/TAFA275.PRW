#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA275.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA275
Cadastro MVC de Alteracao de Dados Cadastrais(S-2205) do eSocial

@author Felipe C. Seolin / Rodrigo Aguilar   
@since 23/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA275()

cMensagem := STR0050  + Chr(13) + Chr(10) //"Essa rotina está inativa a partir de uma chamada de menu"  // #"Dicionário Incompatível"
cMensagem += STR0051 //"Por favor atualize o menu do TAF e utilize a nova rotina do Cadastro do Trabalhador"

Aviso( STR0052, cMensagem, { STR0045 }, 3 ) // "Rotina indisponível"#"Encerrar"

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@return aRotina - Opções da Browse

@author Felipe C. Seolin / Rodrigo Aguilar
@since 23/10/2013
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
@since 23/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruT1U := FwFormStruct( 1, "T1U" )
Local oStruT3T := FwFormStruct( 1, "T3T" )
Local oModel   := MpFormModel():New( "TAFA275",,{ |oModel| TAF275Chv( oModel ) },{ |oModel| SaveModel( oModel ) } )

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT1U:SetProperty( "*", MODEL_FIELD_VALID, {|| .T. })
	oStruT3T:SetProperty( "*", MODEL_FIELD_VALID, {|| .T. })	
EndIf

//T1U - Informações genéricas do funcionário
oModel:AddFields( "MODEL_T1U", /*cOwner*/, oStruT1U )

//T3T - Cadastro de Dependentes
oModel:AddGrid( "MODEL_T3T", "MODEL_T1U", oStruT3T )
oModel:GetModel( "MODEL_T3T" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3T" ):SetUniqueLine( { "T3T_TPDEP","T3T_NOMDEP","T3T_DTNASC"} )

oModel:SetRelation( "MODEL_T3T",{ { "T3T_FILIAL", "xFilial('T3T')" }, { "T3T_ID", "T1U_ID" }, { "T3T_VERSAO", "T1U_VERSAO" } },T3T->( IndexKey( 1 ) ) )

oModel:GetModel("MODEL_T1U"):SetPrimaryKey( { "T1U_ID" }, { "T1U_VERSAO" } )

Return( oModel ) 

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View
( Esta View é utilizada quando a tabela T1U esta sem nenhuma inclusão de alteração )

@return oView - Objeto da View MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 23/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local cCmpFil  	:= ""
Local nI 	 		:= 0
Local lSelFunc 	:= .F.
Local lBtnOk   	:= .F.
Local aCmpGrp  	:= {}

Local oModel    := FWLoadModel( "TAFA275" )
Local oView     := FWFormView():New()

Local oStruT3T	:= FWFormStruct( 2, "T3T" )

Local oStruT1Ua, oStruT1Ub, oStruT1Uc, oStruT1Ud, oStruT1Ue := Nil

//Seto o Model que será utilizado no processamento
oView:SetModel( oModel )

oView:SetCloseOnOk( { || .T. } )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cGrpTra1  := "T1U_ID|T1U_NOME|T1U_CPF|T1U_NIS|T1U_SEXO|T1U_RCCOR|T1U_ESTCIV|T1U_GRINST|T1U_DGRINS|T1U_DTALT|T1U_NOMSOC|"
cGrpTra2  := "T1U_NRCTPS|T1U_SERCTP|T1U_UFCTPS|T1U_DUFCTP|"
cGrpTra3  := "T1U_NRRIC|T1U_OREMRI|T1U_DTEXRI|"
cGrpTra4  := "T1U_NRRG|T1U_OREMRG|T1U_DTEMRG|"
cGrpTra5  := "T1U_NRRNE|T1U_OREMRN|T1U_DTEMRN|"
cGrpTra6  := "T1U_NUMOC|T1U_OREMOC|T1U_DTEXOC|T1U_DTVLOC|"
cGrpTra7  := "T1U_NRCNH|T1U_DTEXCN|T1U_UFCNH|T1U_DUFCN|T1U_DTVLCN|T1U_DTPCNH|T1U_CATCNH|"
cGrpTra8  := "T1U_PAIS|T1U_DPAIS|T1U_UF|T1U_DUF|T1U_MUN|T1U_DMUN|T1U_NOMCID|T1U_TPLOGR|T1U_DTPLOG|T1U_LOGRAD|T1U_NRLOG|T1U_COMLOG|T1U_BAIRRO|T1U_CEP|"
cGrpTra9  := "T1U_APOSEN|"

If  TafLayESoc("02_04_02")
	cGrpTra10 := "T1U_DTNASC|T1U_CODPAI|T1U_DCODPA|T1U_CODUF|T1U_DCODUF|T1U_CODMUN|T1U_DCODMU|T1U_PAINAC|T1U_DPAINA|T1U_NOMMAE|T1U_NOMPAI|"
EndIf

cCmpFil   := cGrpTra1 + cGrpTra2 + cGrpTra3 + cGrpTra4 + cGrpTra5 + cGrpTra6 + cGrpTra7 + cGrpTra8 + cGrpTra9

If  TafLayESoc("02_04_02")
	cCmpFil  += cGrpTra10 
EndIf

oStruT1Ua := FwFormStruct( 2, "T1U",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Trabalhador

cCmpFil   := "T1U_DTCHEG|T1U_CCTRAE|T1U_DCONTE|T1U_CASBRA|T1U_FILBRA|"
oStruT1Ub := FwFormStruct( 2, "T1U",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Trabalhador Estrangeiro

cCmpFil   := "T1U_DEFINT|T1U_DEFFIS|T1U_DEFMOT|T1U_DEFVIS|T1U_DEFAUD|T1U_REABIL|T1U_INFCOT|T1U_DEFMEN|T1U_OBSDEF|"
oStruT1Uc := FwFormStruct( 2, "T1U",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Deficiencias

cCmpFil   := "T1U_DDDFPR|T1U_FONPRC|T1U_DDDFAL|T1U_FONALT|T1U_EMAILP|T1U_EMAILA|"
oStruT1Ud := FwFormStruct( 2, "T1U",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações de Contato

cCmpFil   := "T1U_PROTUL|"
oStruT1Ue := FwFormStruct( 2, "T1U",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Protocolo de Transmissão


/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_01", STR0013, "", 1 ) //Dados do Trabalhador
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_02", STR0039, "", 1 ) //Informações da Carteira de Trabalho
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_03", STR0034, "", 1 ) //Informações do Documento Nacional de Identidade (DNI)
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_04", STR0035, "", 1 ) //Informações do Registro Geral (RG)
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_05", STR0036, "", 1 ) //Informações do Registro Nacional de Estrangeiro
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_06", STR0037, "", 1 ) //Informações do número de registro em Órgão de Classe (OC)
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_07", STR0038, "", 1 ) //Informações da Carteira Nacional de Habilitação (CNH)
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_08", STR0016, "", 1 ) //Endereço
oStruT1Ua:AddGroup( "GRP_TRABALHADOR_09", STR0032, "", 1 ) //Informações sobre Aposentadoria

If  TafLayESoc("02_04_02")
	oStruT1Ua:AddGroup( "GRP_TRABALHADOR_10", "Informações do Nascimento do Trabalhador", "", 1 ) 
EndIf

aCmpGrp := StrToKArr(cGrpTra1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_01")
Next nI

aCmpGrp := StrToKArr(cGrpTra2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_02")
Next nI

aCmpGrp := StrToKArr(cGrpTra3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_03")
Next nI

aCmpGrp := StrToKArr(cGrpTra4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_04")
Next nI

aCmpGrp := StrToKArr(cGrpTra5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_05")
Next nI

aCmpGrp := StrToKArr(cGrpTra6,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_06")
Next nI

aCmpGrp := StrToKArr(cGrpTra7,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_07")
Next nI

aCmpGrp := StrToKArr(cGrpTra8,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_08")
Next nI

aCmpGrp := StrToKArr(cGrpTra9,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_09")
Next nI

If  TafLayESoc("02_04_02")
	aCmpGrp := StrToKArr(cGrpTra10,"|")
	For nI := 1 to Len(aCmpGrp)
		oStruT1Ua:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_10")
	Next nI
EndIf

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT1Ue,"T1U")
EndIf 

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_T1Ua", oStruT1Ua, "MODEL_T1U" )
oView:AddField( "VIEW_T1Ub", oStruT1Ub, "MODEL_T1U" )
oView:AddField( "VIEW_T1Uc", oStruT1Uc, "MODEL_T1U" )
oView:AddField( "VIEW_T1Ud", oStruT1Ud, "MODEL_T1U" )

oView:AddField( "VIEW_T1Ue", oStruT1Ue, "MODEL_T1U" )

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_T1Ue', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:AddGrid( "VIEW_T3T", oStruT3T, "MODEL_T3T" )
oView:AddIncrementField( "VIEW_T3T", "T3T_IDDEP" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",100)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_PRINCIPAL","ABA01",STR0019) //Trabalhador

If FindFunction("TafNmFolder")
	oView:AddSheet("FOLDER_PRINCIPAL","ABA02",TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet("FOLDER_PRINCIPAL","ABA02",STR0033)//"Protocolo de Transmissão" 
EndIf

oView:CreateHorizontalBox("T1Ue",100,,,"FOLDER_PRINCIPAL","ABA02")

//////////////////////////////////////////////////////////////////////////////////

oView:CreateHorizontalBox("PAINEL_TRABALHADOR",100,,,"FOLDER_PRINCIPAL","ABA01")
oView:CreateFolder("TRABALHADOR","PAINEL_TRABALHADOR")

oView:AddSheet("TRABALHADOR","ABA01",STR0020) //Informações do Trabalhador
oView:CreateHorizontalBox("T1Ua",100,,,"TRABALHADOR","ABA01")

oView:AddSheet("TRABALHADOR","ABA02",STR0021) //Informações de Trabalhador Estrangeiro
oView:CreateHorizontalBox("T1Ub",100,,,"TRABALHADOR","ABA02")

oView:AddSheet("TRABALHADOR","ABA03",STR0022) //Informações Deficiência
oView:CreateHorizontalBox("T1Uc",100,,,"TRABALHADOR","ABA03")

oView:AddSheet("TRABALHADOR","ABA04",STR0023) //Dependentes
oView:CreateHorizontalBox("T3T" ,100,,,"TRABALHADOR","ABA04")

oView:AddSheet("TRABALHADOR","ABA05",STR0017) //Informações de Contato
oView:CreateHorizontalBox("T1Ud",100,,,"TRABALHADOR","ABA05")

	
/*-----------------------------------------------------------------------------------
							Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_T1Ua", "T1Ua" )
oView:SetOwnerView( "VIEW_T1Ub", "T1Ub" )
oView:SetOwnerView( "VIEW_T1Uc", "T1Uc" )
oView:SetOwnerView( "VIEW_T1Ud", "T1Ud" )
oView:SetOwnerView( "VIEW_T1Ue", "T1Ue" )
oView:SetOwnerView( "VIEW_T3T" , "T3T"  )


/*-----------------------------------------------------------------------------------
							Removendo Campos da View
-------------------------------------------------------------------------------------*/
oStruT3T:RemoveField('T3T_ID')
oStruT3T:RemoveField('T3T_VERSAO')

//Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( @oStruT1Ua, "T1U" )
EndIf

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return ( .T. )

@Author Felipe C. Seolin / Rodrigo Aguilar
@Since 24/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cChvRegAnt := ""

Local nOperation := oModel:GetOperation()

Local aGravaT1U  := {}
Local aGravaT3T  := {}

Local oModelT1U := oModel:GetModel( "MODEL_T1U" )
Local oModelT3T := oModel:GetModel( "MODEL_T3T" )

Local lRetorno	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_T1U", "T1U_VERSAO", xFunGetVer() )
		
		T1U->( DBSetOrder( 2 ) )
		If T1U->( MsSeek( xFilial( "T1U" ) + T1U->T1U_ID + "1" ) )
			oModel:LoadValue( "MODEL_T1U", "T1U_VERANT", T1U->T1U_VERSAO )
			oModel:LoadValue( "MODEL_T1U", "T1U_PROTPN", T1U->T1U_PROTUL )
			
			FAltRegAnt( "T1U", "2" ) //Seto o registro corrente como Inativo
		EndIf
		
		//Gravo alteração para o Extemporâneo
		If lGoExtemp
			TafGrvExt( oModel, 'MODEL_T1U', 'T1U' )			
		EndIf
		
		FwFormCommit( oModel )		
		
	//Alteração ou exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 
	
		If	T1U->T1U_STATUS == "4"
			//Função para carregar os valores correntes do cadastro
			TAF275Carr( oModelT1U, oModelT3T, @aGravaT1U, @aGravaT3T )
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seto o campo do registro anterior como Inativo             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FAltRegAnt( "T1U", "2" )
	
			//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
			TAF275Comm( oModel, oModelT1U, oModelT3T, aGravaT1U, aGravaT3T )
			
			//Gravo alteração para o Extemporâneo
			If lGoExtemp
				TafGrvExt( oModel, 'MODEL_T1U', 'T1U' )			
			EndIf

			FwFormCommit( oModel )
							
		ElseIf	T1U->T1U_STATUS == "2"                                                                 
			TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
			lRetorno:= .F.
		ElseIf T1U->T1U_STATUS == "6"                                                                                                                       
			TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
			lRetorno:= .F.
		Elseif T1U->T1U_STATUS == "7"
			TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
			lRetorno:= .F.
		Else	
			//Gravo alteração para o Extemporâneo
			If lGoExtemp
				TafGrvExt( oModel, 'MODEL_T1U', 'T1U' )			
			EndIf
					
			FwFormCommit( oModel )
			TAFAltStat( 'T1U', " " )  
		EndIf
	
	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE	  
		cChvRegAnt := T1U->(T1U_ID + T1U_VERANT)              
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'T1U', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If T1U->T1U_EVENTO == "A" .Or. T1U->T1U_EVENTO == "E"
					TAFRastro( 'T1U', 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF275Carr
Função que armazena nos arrays as informações correntes do cadastro

@Param 

oModelT1U - Model da tabela T1U
oModelT3T - Model da tabela T3T
aGrava    - Array que armazena as informações da tabela T1U
aGravaT3T - Array que armazena as informações da tabela T3T

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF275Carr( oModelT1U, oModelT3T, aGravaT1U, aGravaT3T )
 
Local nI := 0
                                                  
For nI := 1 to Len( oModelT1U:aDataModel[ 1 ] )
	Aadd( aGravaT1U, { oModelT1U:aDataModel[ 1, nI, 1 ], oModelT1U:aDataModel[ 1, nI, 2 ] } )
Next nI
					                         																				
For nI := 1 to oModelT3T:Length()
	oModelT3T:GoLine(nI)
	If !oModelT3T:IsEmpty()
		If !oModelT3T:IsDeleted()
			aAdd( aGravaT3T,{ oModelT3T:GetValue( "T3T_IDDEP" ),;
								oModelT3T:GetValue("T3T_TPDEP") ,;
	                			oModelT3T:GetValue("T3T_NOMDEP"),;
	                			oModelT3T:GetValue("T3T_DTNASC"),;
	                			oModelT3T:GetValue("T3T_CPFDEP"),;
	                			oModelT3T:GetValue("T3T_DEPIRF"),;
	                			oModelT3T:GetValue("T3T_DEPSFA"),;
	                			oModelT3T:GetValue("T3T_INCTRB")})  
		EndIf              			                			                	
		                			                	
	Endif	
Next nI				
                        
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF275Comm
Função que realiza a gravação das informações

@Param 

oModel    - Model que esta sendo editado
oModelT1U - Model da tabela T1U
oModelT3T - Model da tabela T3T
aGrava    - Array que armazena as informações da tabela T1U
aGravaT3T - Array que armazena as informações da tabela T3T
lFisrOpe  - Indica se a operação que esta sendo realizada se refere a uma inclusão, neste caso os campos
			 de controle de rastro não devem ser gravados 

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF275Comm( oModel, oModelT1U, oModelT3T, aGrava, aGravaT3T, lExclu ) 

Local cVersao    := ""

Local nI := 0

Local cVerAnt    := ""
Local cProtocolo := ""
Local cEvento    := ""		

Default	lExclu		:= .F.				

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
//Dados do Trabalhor
//******************         		
For nI := 1 to Len( aGrava )
	oModel:LoadValue( "MODEL_T1U", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
Next nI
							
//***********
//Dependentes
//***********				
For nI := 1 to Len( aGravaT3T )
	If nI > 1
		oModel:GetModel( "MODEL_T3T" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T3T", "T3T_IDDEP" , aGravaT3T[nI][1] )
	oModel:LoadValue( "MODEL_T3T", "T3T_TPDEP" , aGravaT3T[nI][2] )
	oModel:LoadValue( "MODEL_T3T", "T3T_NOMDEP", aGravaT3T[nI][3] )
	oModel:LoadValue( "MODEL_T3T", "T3T_DTNASC", aGravaT3T[nI][4] )
	oModel:LoadValue( "MODEL_T3T", "T3T_CPFDEP", aGravaT3T[nI][5] )
	oModel:LoadValue( "MODEL_T3T", "T3T_DEPIRF", aGravaT3T[nI][6] )
	oModel:LoadValue( "MODEL_T3T", "T3T_DEPSFA", aGravaT3T[nI][7] )
	oModel:LoadValue( "MODEL_T3T", "T3T_INCTRB", aGravaT3T[nI][8] )
Next nI          
		                   
//Busco a nova versao do registro
cVersao := xFunGetVer()

cVerAnt    := T1U->T1U_VERSAO
cProtocolo := T1U->T1U_PROTUL
cEvento    := T1U->T1U_EVENTO

oModel:LoadValue( "MODEL_T1U", "T1U_VERSAO", cVersao )
oModel:LoadValue( "MODEL_T1U", "T1U_VERANT", cVerAnt )
oModel:LoadValue( "MODEL_T1U", "T1U_PROTPN", cProtocolo )
oModel:LoadValue( "MODEL_T1U", "T1U_PROTUL", "" )
oModel:LoadValue( "MODEL_T1U", "T1U_STATUS", "" )
// Tratamento para limpar o ID unico do xml
cAliasPai := "T1U"
If TAFColumnPos( cAliasPai+"_XMLID" )
	oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
EndIf

IF lExclu
	oModel:LoadValue( "MODEL_T1U", "T1U_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T1U", "T1U_ATIVO", "1" )
Else
	If cEvento == "I"
		oModel:LoadValue( "MODEL_T1U", "T1U_EVENTO", "A" )
	EndIf
Endif
				

Return ( Nil )
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF275Grv    

Funcao de gravacao para atender o registro S-2205

@Param:
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oXML	-  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Felipe C. Seolin / Rodrigo Aguilar
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF275Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd	:= "|T1U_FILIAL|T1U_ID|T1U_VERSAO|T1U_VERANT|T1U_PROTUL|T1U_PROTPN|T1U_EVENTO|T1U_STATUS|T1U_ATIVO|"
Local cCabec	  	:= "/eSocial/evtAltCadastral/alteracao/dadosTrabalhador"
Local cT3TPath		:= ""
Local cChvCPF 		:= ""
Local cFilC9V	  	:= ""
Local cEnter	  	:= Chr(13) + Chr(10)
Local cMensagem 	:= ""
Local cInconMsg 	:= ""
Local cCodEvent 	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

Local nI         	:= 0
Local nJ         	:= 0
Local nSeqErrGrv 	:= 0
Local nT3T       	:= 0
Local nTamModel	:= 0
Local nLinha		:= 0

Local dDataAlt	:= CTOD("  /  /    ")

Local lRet       	:= .F.
Local lTransmit	:= .F.
Local lDelLine   	:= .F.
Local lEmpty     	:= .F.
Local lAddLine	:= .T.

Local aIncons    	:= {}
Local aRulesCad  	:= {}
Local aChave    	:= {}
Local aGravaT3T  	:= {}

Local oModel     	:= Nil
Local oModelT3T 	:= Nil

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout		:= "2205"
Default nOpc    	:= 1
Default cFilEv  	:= ""
Default oXML    	:= Nil
Default cOwner		:= ""

If !TafVldAmb("2")
	cMensagem := STR0044 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	cFilC9V := FTafGetFil( cFilEv , @aIncons , "C9V" )
	oDados  := oXML

	dDataAlt:= STOD(StrTran(oDados:XPathGetNodeValue( "/eSocial/evtAltCadastral/alteracao/dtAlteracao" ),"-",""))
	cChvCPF := oDados:XPathGetNodeValue( "/eSocial/evtAltCadastral/ideTrabalhador/cpfTrab" )

	//Chave do Registro
	aAdd( aChave, { "C", "T1U_CPF", cChvCPF, .T. } )
	Aadd( aChave, { "D", "T1U_DTALT",dDataAlt,.T.} )

	cChave	:= Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1,2 ])[1] ) + Padr( DTOS(aChave[ 2, 3 ]), Tamsx3( aChave[ 2, 2 ])[1] )

	//Verifica se o evento ja existe na base
	dbSelectArea("T1U")
	("T1U")->( DbSetOrder( 4 ) )
	If ("T1U")->( MsSeek(FTafGetFil( cFilEv , @aIncons , "T1U" ) + cChave + '1' ) )
		nOpc := 4
		lTransmit 	:= IIF(T1U->T1U_STATUS == '4',.T.,.F.)
	EndIf

	dbSelectArea("C9V")
	C9V->( DbSetOrder( 4 ) ) //C9V_FILIAL+C9V_CPF+C9V_NOMEVE+C9V_ATIVO
	
	If ( !C9V->( MsSeek( cFilC9V + cChvCPF + "S2200" + "1" ) ) .and. !C9V->( MsSeek( cFilC9V + cChvCPF + "S2300" + "1" ) ) )
		Aadd( aIncons, STR0046 + " " + STR0047 )
			//'Para a integração do evento do S-2205 (Alteração de Dados Cadastrais do Trabalhador), é necessário que '
			//'exista o evento S-2200 (Cadastramento Inicial do Vínculo e Admissão/Ingresso de Trabalhador) ou S-2300 '
			//'(Trabalhador Sem Vínculo de Emprego) correspondente ao mesmo na base de dados do TAF.'
			//'Para a integração do evento S-2206 (Alteração de Contrato de Trabalho), é necessário que exista o evento '
			//'S-2200 (Cadastramento Inicial do Vínculo e Admissão/Ingresso de Trabalhador) correspondente ao mesmo  na ' 
			//'base de dados do TAF.' 
	Else
		If C9V->C9V_STATUS <> "4"
			if C9V->C9V_STATUS == '3'
				Aadd( aIncons, "000012") //'O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador)
					//ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2100 (Cadastramento Inicial do 
					//Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET.'

			else
				Aadd( aIncons, STR0048 + " " + STR0049)
					//'Caso a integração seja do evento S-2205 (Alteração de Dados Cadastrais do Trabalhador) existe um evento pai '
					//'S-2200 (Cadastramento Inicial do Vínculo e Admissão/Ingresso de Trabalhador) ou S-2300 ' 
					//'(Trabalhador Sem Vínculo de Emprego) com inconsistência ou não validado pelo RET. ''
					//'Caso a integração seja evento do evento S-2206 (Alteração de Contrato de Trabalho) existe um evento pai '
					//'S-2200 (Cadastramento Inicial do Vínculo e Admissão/Ingresso de Trabalhador) com inconsistência' 
					//'ou não validado pelo RET. ' 
			endif
		EndIf
	EndIf

	cIdEvtTrb := C9V->C9V_ID
	C9V->( dbSetOrder( 16 ) )

	Begin Transaction

		//Funcao para validar se a operacao desejada pode ser realizada
		If Empty( aIncons ) .AND. FTafVldOpe( "T1U", 4, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA275", cCmpsNoUpd ) // .And. !Empty(lFoundOrig) //Trecho comentado pois o conceito de registro ORIGINAL não será mais utilizado. - Valido a existencia do registro ORIGINAL
			
			//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
			aRulesCad := FRulCad( cCabec    , cLayout, "T1U",            , @cInconMsg, @nSeqErrGrv, lTransmit, oModel , aChave, @aIncons, cCodEvent, cOwner )

			//Quando se tratar de uma Exclusao direta apenas preciso realizar
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5

				//Carrego o ID com o ID do evento do trabalhador (S2200).
				oModel:LoadValue( "MODEL_T1U", "T1U_ID", cIdEvtTrb )
				oModel:LoadValue( "MODEL_T1U", "T1U_FILIAL", T1U->T1U_FILIAL )

				//Rodo o aRulesCad para gravar as informacoes
				For nI := 1 to Len( aRulesCad )
					oModel:LoadValue( "MODEL_T1U", aRulesCad[ nI, 01 ], FTafGetVal( aRulesCad[ nI, 02 ], aRulesCad[nI, 03], aRulesCad[nI, 04], @aIncons, .F. ) )
				Next nI

				//***********
				//Dependentes
				//***********
				cT3TPath	:= cCabec + "/dependente"
					
				//Recebo o tamanho do modelo
				nTamModel	:= oModel:GetModel( "MODEL_T3T" ):Length()
				lAddLine	:= .T.
					
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Dependentes )	
				If nOpc == 4 .and. TafXNode( oDados, cCodEvent, cOwner,(cT3TPath + "[1]/tpDep"), cT3TPath + "/tpDep" ) .AND. ;
									  TafXNode( oDados, cCodEvent, cOwner,(cT3TPath + "[1]/nmDep"), cT3TPath + "/nmDep" ) .AND. ;
									  TafXNode( oDados, cCodEvent, cOwner,(cT3TPath + "[1]/dtNascto"), cT3TPath + "/dtNascto")
								
					For nJ := 1 to nTamModel
						oModel:GetModel( "MODEL_T3T" ):GoLine(nJ)
						oModel:GetModel( "MODEL_T3T" ):DeleteLine()
					Next nJ
				Else
					lAddLine := .F.
				EndIf		
		
				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Dependentes )
				nT3T	:= 1
				While oDados:XPathHasNode( cCabec + "/dependente[" + cValToChar(nT3T)+ "]" ) .OR. ( nT3T <= nTamModel .AND. !lAddLine )
					
					If ( nOpc == 3 .And. nT3T > 1 .And. oDados:XPathHasNode( cT3TPath + "[" + cValToChar(nT3T)+ "]" ) ) .OR. ( oDados:XPathHasNode( cT3TPath + "[" + cValToChar(nT3T)+ "]" ) .And. lAddLine )
						
						oModel:GetModel( "MODEL_T3T" ):lValid:= .T.
						oModel:GetModel( "MODEL_T3T" ):AddLine()
					
					EndIf						
 					
					If TafXNode( oDados, cCodEvent, cOwner, (cT3TPath + "[" + cValToChar(nT3T) + "]/tpDep"), cT3TPath + "/tpDep")	
						oModel:LoadValue( "MODEL_T3T", "T3T_IDDEP", StrZero(nT3T,6) )
						oModel:LoadValue( "MODEL_T3T", "T3T_TPDEP", FGetIdInt( "tpDep", "", cCabec + "/dependente[" + cValToChar(nT3T) + "]/tpDep" ,,,,@cInconMsg, @nSeqErrGrv,,, @lEmpty ) )
						lDelLine := Iif(lEmpty,.T.,lDelLine)
					EndIf
	 						
					If TafXNode( oDados, cCodEvent, cOwner, (cT3TPath + "[" + cValToChar(nT3T) + "]/nmDep"), cT3TPath + "/nmDep") .AND. !lDelLine
						oModel:LoadValue("MODEL_T3T", "T3T_NOMDEP", FTafGetVal( cCabec + "/dependente[" + cValToChar(nT3T) + "]/nmDep", "C", .F., @aIncons, .F., '', '',, @lEmpty ) )
						lDelLine := Iif(lEmpty,.T.,lDelLine)
					EndIf
	 						
					If TafXNode( oDados, cCodEvent, cOwner, (cT3TPath + "[" + cValToChar(nT3T) + "]/dtNascto"), cT3TPath + "/dtNascto") .AND. !lDelLine
						oModel:LoadValue( "MODEL_T3T", "T3T_DTNASC", FTafGetVal( cCabec + "/dependente[" + cValToChar(nT3T) + "]/dtNascto", "D", .F., @aIncons, .F., '' ,'',, @lEmpty ) )
						lDelLine := Iif(lEmpty,.T.,lDelLine)
					EndIf
		 			
		 			//Verifico se foi enviado as TAGs no XML
		 			If oDados:XPathHasNode( cT3TPath + "[" + cValToChar(nT3T)+ "]" ) .AND. !lDelLine
		 					
						If TafXNode( oDados, cCodEvent, cOwner, (cT3TPath + "[" + cValToChar(nT3T) + "]/cpfDep"), cT3TPath + "/cpfDep" )
							oModel:LoadValue( "MODEL_T3T", "T3T_CPFDEP", FTafGetVal( cCabec + "/dependente[" + cValToChar(nT3T) + "]/cpfDep"  , "C", .F., @aIncons, .F., '', '' ) )
						EndIf
		 						
						If TafXNode( oDados, cCodEvent, cOwner, (cT3TPath + "[" + cValToChar(nT3T) + "]/depIRRF"), cT3TPath + "/depIRRF" )
							oModel:LoadValue( "MODEL_T3T", "T3T_DEPIRF", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "/dependente[" + cValToChar(nT3T) + "]/depIRRF" ),2 ), "C", .T., @aIncons, .F., '', '' ) )
						EndIf
		 						
						If TafXNode( oDados, cCodEvent, cOwner, (cT3TPath + "[" + cValToChar(nT3T) + "]/depSF"), cT3TPath + "/depSF" )
							oModel:LoadValue( "MODEL_T3T", "T3T_DEPSFA", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "/dependente[" + cValToChar(nT3T) + "]/depSF" ),2 ), "C", .T., @aIncons, .F., '', '' ) )
						EndIf
						
						If TafXNode( oDados, cCodEvent, cOwner, (cT3TPath + "[" + cValToChar(nT3T) + "]/incTrab"), cT3TPath + "/incTrab" )
							oModel:LoadValue( "MODEL_T3T", "T3T_INCTRB", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "/dependente[" + cValToChar(nT3T) + "]/incTrab" ),2 ), "C", .T., @aIncons, .F., '', '' ) )
						EndIf
					
					EndIf
								
					//Deleto a linha do modelo caso um campo chave seja excluído
					If lDelLine
						
						nLinha := Iif(!lAddLine, nT3T, nTamModel+nT3T)		
						
						oModel:GetModel( 'MODEL_T3T' ):GoLine(nLinha) 
						oModel:GetModel( 'MODEL_T3T' ):DeleteLine()
						
						lDelLine := .F.
					
					EndIf
						
					nT3T++
				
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

	//Zerando os arrays e os Objetos utilizados no processamento
	aSize( aRulesCad, 0 )
	aRulesCad := Nil

	aSize( aChave, 0 )
	aChave := Nil

Endif
	
Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF275Xml
Funcao de geracao do XML para atender o registro S-2205.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2205

@author Felipe C. Seolin / Rodrigo Aguilar
@since 23/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF275Xml( cAlias, nRecno, nOpc, lJob )

Local cXml      := ""
Local cReg      := "AltCadastral"
Local cLayout   := "2205"
Local cAliasDep := "T3T" 

Default lJob  := .F.

cXml += FGetCad( cLayout, cAlias, cAliasDep )

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, "T1U", cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF275Vld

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
Function TAF275Vld( cAlias, nRecno, nOpc, lJob )

Local cStatus		:=	""
Local cLayout		:=	"2205"
Local aLogErro		:=	{}
Local aDadosUtil	:=	{}
Local aCPF			:=	{}
Local lCPFDuplic	:=	.F.
Local lValida		:=	.F.
Local cCodCat		:=	""

Default lJob		:=	.F.

lValida := ( T1U->T1U_STATUS $ ( " |1" ) )

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T1U->( Recno() )

If !lValida
	aAdd(aLogErro,{ "T1U_ID", "000305", "T1U", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	//********************************************************
	//		Regras Genéricas
	//	REGRA_EXISTE_INFO_EMPREGADOR
	//	REGRA_EXISTE_TRABALHADOR
	//  REGRA_VALIDA_TRABALHADOR_BASE_CNIS - Não Desenvolvida
	//  REGRA_VALIDA_TRABALHADOR_BASE_CPF 
	//********************************************************
	
	//REGRA_EXISTE_INFO_EMPREGADOR
    aAdd(aDadosUtil, {T1U->T1U_DTALT, , T1U->T1U_FILIAL}) 	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T1U" ) 
	

	//***********************************************
	//			Validação dos Campos
	//***********************************************
	
	//**********************************
	// -> ideTrabalhador
	//**********************************
	//cpfTrab
	If Empty(T1U->T1U_CPF)
		aAdd( aLogErro, { "T1U_CPF", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else	
		If !CGC(T1U->T1U_CPF,,.F.)
			aAdd(aLogErro,{"T1U_CPF",'000646',"T1U",nRecno}) //STR0646 - O CPF é inválido.
		EndIf
	EndIf

	//NIS
	If (TafColumnPos('C9V_CATCI'))
		C9V->( DBSetOrder( 2 ) ) //C9V_FILIAL + C9V_ID + C9V_ATIVO
		If C9V->( MsSeek( xFilial( "C9V" ) + T1U->T1U_ID + "1" ) )
		
			C87->( DBSetOrder( 1 ) ) //C87_FILIAL + C87_ID + DTOS(C87_VALIDA)
			If C87->( MsSeek( xFilial("C87")+C9V->C9V_CATCI ) )
				cCodCat := C87->C87_CODIGO
			EndIf

			If !Empty(T1U->T1U_NIS) .And. T1U->T1U_NIS != C9V->C9V_NIS		
				AADD(aLogErro,{"T1U_NIS", "000010", "T1U", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio."
		
			ElseIf !Empty(cCodCat) .And. !(cCodCat $ "901|903|904") .And. Empty( T1U->T1U_NIS )
				AADD(aLogErro,{"T1U_NIS", "001049", "T1U", nRecno }) //STR1049 - "O preenchimento é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]."
			Endif
		EndIf	
	Endif

	//**********************************
	// -> alteracao
	//**********************************
	//dtAlteracao
	If Empty(T1U->T1U_DTALT)
		aAdd( aLogErro, {"T1U_DTALT", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//**********************************
	// -> dadosTrabalhador
	//**********************************
	//nmTrab
	If Empty(T1U->T1U_NOME)
		aAdd( aLogErro, {"T1U_NOME", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//sexo
	If Empty(T1U->T1U_SEXO)
		aAdd( aLogErro, {"T1U_SEXO", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//racaCor
	If !(T1U->T1U_RCCOR $ ("1|2|3|4|5|6|"))
		aAdd( aLogErro, {"T1U_RCCOR", "000006", "T1U", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis.
	EndIf
	
	//estCiv
	If !Empty(T1U->T1U_ESTCIV)
		If !(T1U->T1U_ESTCIV $ ("1|2|3|4|5|"))
			aAdd( aLogErro, {"T1U_ESTCIV", "000006", "T1U", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis.
		EndIf
	EndIf
	
	//grauInstr
	If Empty(T1U->T1U_GRINST)
		aAdd( aLogErro, {"T1U_GRINST", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//**********************************
	// -> documentos/CTPS
	//**********************************
	//nrCtps - serieCtps - ufCtps
	If !Empty(T1U->T1U_NRCTPS) .OR. !Empty(T1U->T1U_SERCTP) .OR. !Empty(T1U->T1U_UFCTPS)
		
		//nrCtps
		If Empty(T1U->T1U_NRCTPS)
			aAdd( aLogErro, {"T1U_NRCTPS", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//serieCtps
		If Empty(T1U->T1U_SERCTP)
			aAdd( aLogErro, {"T1U_SERCTP", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//ufCtps
		If Empty(T1U->T1U_UFCTPS)
			aAdd( aLogErro, {"T1U_UFCTPS", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
	EndIf
	
	
	//**********************************
	// -> documentos/RIC
	//**********************************
	//nrRic - orgaoEmissor - dtExped
	If !Empty(T1U->T1U_NRRIC) .OR. !Empty(T1U->T1U_OREMRI) .OR. !Empty(T1U->T1U_DTEXRI)
		
		//nrRic
		If Empty(T1U->T1U_NRRIC)
			aAdd( aLogErro, {"T1U_NRRIC", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//orgaoEmissor
		If Empty(T1U->T1U_OREMRI)
			aAdd( aLogErro, {"T1U_OREMRI", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//dtExped - Não tem validação no layout
	EndIf
	
	//**********************************
	// -> documentos/RG
	//**********************************
	//nrRg - orgaoEmissor - dtExped
	If !Empty(T1U->T1U_NRRG) .OR. !Empty(T1U->T1U_OREMRG) .OR. !Empty(T1U->T1U_DTEMRG)
		
		//nrRic
		If Empty(T1U->T1U_NRRG)
			aAdd( aLogErro, {"T1U_NRRG", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//orgaoEmissor
		If Empty(T1U->T1U_OREMRG)
			aAdd( aLogErro, {"T1U_OREMRG", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//dtExped - Não tem validação no layout
		
	EndIf
	
	//**********************************
	// -> documentos/RNE
	//**********************************
	//nrRne - orgaoEmissor - dtExped
	If !Empty(T1U->T1U_NRRNE) .OR. !Empty(T1U->T1U_OREMRN) .OR. !Empty(T1U->T1U_DTEMRN)
		
		//nrRic
		If Empty(T1U->T1U_NRRNE)
			aAdd( aLogErro, {"T1U_NRRNE", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//orgaoEmissor
		If Empty(T1U->T1U_OREMRN)
			aAdd( aLogErro, {"T1U_OREMRN", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//dtExped - Não tem validação no layout
		
	EndIf
	
	//**********************************
	// -> documentos/OC
	//**********************************
	//nrOc - orgaoEmissor - dtExped - dtValid
	If !Empty(T1U->T1U_NUMOC) .OR. !Empty(T1U->T1U_OREMOC) .OR. !Empty(T1U->T1U_DTEXOC) .OR. !Empty(T1U->T1U_DTVLOC)
		
		//nrOc
		If Empty(T1U->T1U_NUMOC)
			aAdd( aLogErro, {"T1U_NUMOC", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//orgaoEmissor
		If Empty(T1U->T1U_OREMOC)
			aAdd( aLogErro, {"T1U_OREMOC", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//dtExped - Não tem validação no layout
		
		//dtValid - Não tem validação no layout	
		If !Empty(T1U->T1U_DTVLOC) .AND. !Empty(T1U->T1U_DTEXOC)
			If T1U->T1U_DTVLOC <= T1U->T1U_DTEXOC
				aAdd( aLogErro, {"T1U_DTVLOC", "000959", "T1U", nRecno } ) //STR0959 - Deve ser posterior a data de expedição {dtExped}.
			EndIf
		EndIf
		
	EndIf
	
	//**********************************
	// -> documentos/CNH
	//**********************************
	//nrRegCnh - dtExped - ufCnh - dtValid - dtPriHab - categoriaCnh
	If !Empty(T1U->T1U_NRCNH) .OR. !Empty(T1U->T1U_DTEXCN) .OR. !Empty(T1U->T1U_UFCNH) .OR. !Empty(T1U->T1U_DTVLCN) .OR. !Empty(T1U->T1U_DTPCNH) .OR. !Empty(T1U->T1U_CATCNH) 
		
		//nrRegCnh
		If Empty(T1U->T1U_NRCNH)
			aAdd( aLogErro, {"T1U_NRCNH", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
				
		//dtExped - Não tem validação no layout
		
		//ufCnh
		If Empty(T1U->T1U_UFCNH)
			aAdd( aLogErro, {"T1U_UFCNH", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//dtValid - Não tem validação no layout	
		If !Empty(T1U->T1U_DTVLCN) .AND. !Empty(T1U->T1U_DTEXCN)
			If T1U->T1U_DTVLCN <= T1U->T1U_DTEXCN
				aAdd( aLogErro, {"T1U_DTVLCN", "000959", "T1U", nRecno } ) //STR0959 - Deve ser posterior a data de expedição {dtExped}.
			EndIf
		EndIf
		
		//dtPriHab - Não tem validação no layout
		
		//categoriaCnh
		If Empty(T1U->T1U_CATCNH)
			aAdd( aLogErro, {"T1U_CATCNH", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
			
	EndIf
	
	//*****************************************
	// -> endereco/brasil ou endereco/exterior
	//*****************************************	
	//tpLograd
	If Empty(T1U->T1U_TPLOGR)
		aAdd( aLogErro, {"T1U_TPLOGR", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
			
	//dscLograd
	If Empty(T1U->T1U_LOGRAD)
		aAdd( aLogErro, {"T1U_LOGRAD", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//nrLograd	
	If Empty(T1U->T1U_NRLOG)
		aAdd( aLogErro, {"T1U_NRLOG", "000960", "T1U", nRecno } ) //STR0960 - Se não houver número a ser informado, preencher com 'S/N'.
	EndIf
	
	//complemento - Não tem validação no layout
	//bairro 	  - Não tem validação no layout
	
	//cep
	If Empty(T1U->T1U_CEP)
		aAdd( aLogErro, {"T1U_CEP", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//codMunic
	If Empty(T1U->T1U_MUN)
		aAdd( aLogErro, {"T1U_MUN", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//uf
	If Empty(T1U->T1U_UF)
		aAdd( aLogErro, {"T1U_UF", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//**********************************
	// -> trabEstrangeiro
	//**********************************
	//dtChegada - classTrabEstrang - casadoBr - filhosBr 
	If !Empty(T1U->T1U_DTCHEG) .OR. !Empty(T1U->T1U_CCTRAE) .OR. !Empty(T1U->T1U_CASBRA) .OR. !Empty(T1U->T1U_FILBRA) 
		
		//dtChegada
		If Empty(T1U->T1U_DTCHEG)
			aAdd( aLogErro, {"T1U_DTCHEG", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
						
		//classTrabEstrang
		If Empty(T1U->T1U_CCTRAE)
			aAdd( aLogErro, {"T1U_CCTRAE", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//casadoBr	
		If Empty(T1U->T1U_CASBRA)
			aAdd( aLogErro, {"T1U_CASBRA", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
			
		//filhosBr
		If Empty(T1U->T1U_FILBRA)
			aAdd( aLogErro, {"T1U_FILBRA", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
			
	EndIf
	
	//**********************************
	// -> infoDeficiencia
	//**********************************
	//defFisica - defVisual - defAuditiva - defMental - defIntelectual - reabReadap - infoCota - observacao
	If !Empty(T1U->T1U_DEFFIS) .OR. !Empty(T1U->T1U_DEFVIS) .OR. !Empty(T1U->T1U_DEFAUD) .OR. !Empty(T1U->T1U_DEFMEN) .OR.;
		!Empty(T1U->T1U_DEFINT) .OR. !Empty(T1U->T1U_REABIL) .OR. !Empty(T1U->T1U_INFCOT) .OR. !Empty(T1U->T1U_OBSDEF)
		
		//defFisica
		If Empty(T1U->T1U_DEFFIS)
			aAdd( aLogErro, {"T1U_DEFFIS", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
						
		//defVisual
		If Empty(T1U->T1U_DEFVIS)
			aAdd( aLogErro, {"T1U_DEFVIS", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//defAuditiva
		If Empty(T1U->T1U_DEFAUD)
			aAdd( aLogErro, {"T1U_DEFAUD", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
			
		//defMental
		If Empty(T1U->T1U_DEFMEN)
			aAdd( aLogErro, {"T1U_DEFMEN", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//defIntelectual
		If Empty(T1U->T1U_DEFINT)
			aAdd( aLogErro, {"T1U_DEFINT", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		
		//reabReadap
		If Empty(T1U->T1U_REABIL)
			aAdd( aLogErro, {"T1U_REABIL", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf

		//infoCota
		//Informar se o trabalhador preenche cota de pessoas com deficiência habilitadas ou de beneficiários reabilitados.
		//Essa informação deve ser prestada apenas para trabalhadores da categoria "Empregados". Não informar nos demais casos.
		//Valores Válidos: S, N.
		If !Empty( T1U->T1U_INFCOT )
			If !( T1U->T1U_INFCOT $ "1|2" )
				aAdd( aLogErro, { "T1U_INFCOT", "000006", "T1U", nRecno } ) //"Conteúdo do campo não condiz com as opções possíveis."
			Else
				C9V->( DBSetOrder( 2 ) ) //C9V_FILIAL + C9V_ID + C9V_ATIVO
				If C9V->( MsSeek( xFilial( "C9V" ) + T1U->T1U_ID + "1" ) )
					CUP->( DBSetOrder( 4 ) ) //CUP_FILIAL + CUP_ID + CUP_VERSAO + CUP_NOMEVE + CUP_MATRIC
					If CUP->( MsSeek( xFilial( "CUP" ) + C9V->( C9V_ID + C9V_VERSAO + C9V_NOMEVE ) ) )
						If !( AllTrim( Posicione( "C87", 1, xFilial( "C87" ) + CUP->CUP_CODCAT, "C87_CODIGO" ) ) $ "101|102|103|104|105" )
							aAdd( aLogErro, { "T1U_INFCOT", "001016", "T1U", nRecno } ) //"Informar se o trabalhador preenche cota de pessoas com deficiência habilitadas ou de beneficiários reabilitados apenas para trabalhadores da categoria 'Empregados'. Não informar nos demais casos."
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		//observacao - Não tem validação no layout

	EndIf

	//**********************************
	// -> dependente
	//**********************************
	//tpDep - nmDep - dtNascto - cpfDep - depIRRF - depSF - incTrab
	T3T->( DbSetOrder( 1 ) )
	If T3T->( MsSeek( xFilial( "T3T" ) + T1U->T1U_ID + T1U->T1U_VERSAO) ) 
		While T3T->(!Eof()) .And. T3T->T3T_ID+T3T->T3T_VERSAO == T1U->T1U_ID+T1U->T1U_VERSAO
					
			//tpDep
			If Empty(T3T->T3T_TPDEP) 
				aAdd( aLogErro, {"T3T_TPDEP", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio   
			EndIf

			//nmDep
			If Empty( T3T->T3T_NOMDEP )
				aAdd( aLogErro, { "T3T_NOMDEP", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				if !TafLayESoc("02_04_02")
					xVldRegra( "T1U", "REGRA_GERAL_VALIDA_NOME", @aLogErro, { T3T->T3T_NOMDEP, "T3T_NOMDEP", "T1U" }, "T1U" )
				endif
			EndIf

			//dtNascto
			If Empty(T3T->T3T_DTNASC) 
				aAdd( aLogErro, {"T3T_DTNASC", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio     
			Else		
				If T3T->T3T_DTNASC <= Ctod("01/01/1900") .OR. T3T->T3T_DTNASC >= dDataBase
					aAdd( aLogErro, {"T3T_DTNASC", "000643", "T1U", nRecno}) //STR0643 - A data informada deve ser maior que 01/01/1900 e anterior à data atual.  
				EndIf		        
			EndIf

			//cpfDep
			If !Empty( T3T->T3T_CPFDEP )
				If !CGC( T3T->T3T_CPFDEP,, .F. )
					aAdd( aLogErro, { "T3T_CPFDEP", "000646", "T1U", nRecno } ) //"O CPF é inválido."
				ElseIf T3T->T3T_CPFDEP == T1U->T1U_CPF
					aAdd( aLogErro, { "T3T_CPFDEP", "000752", "T1U", nRecno } ) //"O CPF do dependente deve ser diferente do CPF do declarante."
				EndIf

				If !lCPFDuplic .and. aScan( aCPF, { |x| x = T3T->T3T_CPFDEP } ) > 0
					lCPFDuplic := .T.
					aAdd( aLogErro, { "T3T_CPFDEP", "000645", "T1U", nRecno } ) //"Não pode haver mais de um dependente com o mesmo número do CPF."
				EndIf
				aAdd( aCPF, T3T->T3T_CPFDEP )
			Else
				If xFunAge( T3T->T3T_DTNASC, dDataBase ) >= 12 .and. T3T->T3T_DEPIRF == "1"
					aAdd( aLogErro, { "T3T_CPFDEP", "000942", "T1U", nRecno } ) //"O preenchimento do CPF é obrigatório se o dependente possuir doze anos ou mais."
				EndIf
			EndIf

			//depIRRF
			If Empty(T3T->T3T_DEPIRF) 
				aAdd( aLogErro, {"T3T_DEPIRF", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio        
			Else
				If !(T3T->T3T_DEPIRF $ ("1|2|"))
					aAdd( aLogErro, {"T3T_DEPIRF", "000006", "T1U", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
			
			//depSF
			If Empty(T3T->T3T_DEPSFA) 
				aAdd( aLogErro, {"T3T_DEPSFA", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio   
			Else
				If !(T3T->T3T_DEPSFA $ ("1|2|"))
					aAdd( aLogErro, {"T3T_DEPSFA", "000006", "T1U", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf

			//incTrab
			If Empty(T3T->T3T_INCTRB) 
				aAdd( aLogErro, {"T3T_INCTRB", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio      
			Else
				If !(T3T->T3T_INCTRB $ ("1|2|"))
					aAdd( aLogErro, { "T3T_INCTRB", "000006", "T1U", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
					
			
			T3T->( dbSkip() )
		EndDo
	EndIf

	//**********************************
	// -> contato
	//**********************************
	
	//fonePrinc    - Não tem validação no layout
	//foneAlternat - Não tem validação no layout
	
	//emailPrinc
	If !Empty(T1U->T1U_EMAILP)
		If !xVldMail(T1U->T1U_EMAILP)
			aAdd( aLogErro, {"T1U_EMAILP", "000647", "T1U", nRecno}) //STR0647 - "O email é inválido."
		EndIf
	EndIf
			
	//emailAlternat
	If !Empty(T1U->T1U_EMAILA)
		If !xVldMail(T1U->T1U_EMAILA)
			aAdd( aLogErro, {"T1U_EMAILA", "000647", "T1U", nRecno}) //STR0647 - "O email é inválido."
		EndIf
	EndIf
	

	//ATUALIZO O STATUS DO REGISTRO
	//1 = Registro Invalido        
	//0 = Registro Valido        	  
	cStatus := Iif( Len(aLogErro) > 0, "1", "0" )

	If RecLock( "T1U", .F. )
		T1U->T1U_STATUS := cStatus
		T1U->( MsUnlock() )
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
/*/{Protheus.doc} TAF275Chv
Função apra validação da chave única do registro

@Param:
oModel - Model Utilizado

@Return:
lRet - Status da Validação 

@author Rodrigo Aguilar
@since 29/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF275Chv( oModel )

Local nOperation := oModel:GetOperation()
Local lRet := .T.

//Apenas realizao a operação quando se tratar de uma operação de Inclusão
If nOperation == MODEL_OPERATION_INSERT   
	lRet := xFunVldUni( "T1U",4, FwFldGet( "T1U_CPF" ) + DToS( FwFldGet( "T1U_DTALT" ) ) + "1" )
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

Local aAreaT1U  	:= {}
Local aAreaT3T  	:= {}
Local aGravaT1U	:= {}
Local aGravaT3T	:= {}

Local nOperation	:= oModel:GetOperation()

Local oModelT1U  	:= Nil
Local oModelT3T  	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction
	
	//Posiciona o item
	T1U->( dbGoto(nRecno) )
	
	//Carrego a Estrutura dos Models a serem gravados
	oModelT1U := oModel:GetModel( "MODEL_T1U" )
	oModelT3T := oModel:GetModel( "MODEL_T3T" )	
	
	//Função para carregar os valores correntes do cadastro
	TAF275Carr( oModelT1U, oModelT3T, @aGravaT1U, @aGravaT3T )
					
	//Seto o Registro corrente como Inativo
	FAltRegAnt( "T1U", "2" )
					
	//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
	TAF275Comm( oModel, oModelT1U, oModelT3T, aGravaT1U, aGravaT3T, .T. )
					
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T1U', 'T1U' )	
	EndIf
					
	FwFormCommit( oModel )
	TAFAltStat( 'T1U', "6" )  
		
End Transaction

Return ( .T. )
