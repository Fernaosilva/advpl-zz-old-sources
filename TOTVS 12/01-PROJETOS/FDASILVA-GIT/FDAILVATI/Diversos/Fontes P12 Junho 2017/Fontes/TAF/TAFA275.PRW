#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA275.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA275

Cadastro MVC de Alteracao de Dados Cadastrais(S-2220) do eSocial

@author Felipe C. Seolin / Rodrigo Aguilar
@since 23/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA275()

Local aButtons     := {}

Private oBrw  := FwMBrowse():New()
Private lExistAlt, lFirstOpe  := .F. 

DbSelectArea( "C9V" )
C9V->( DbSetOrder( 6 ) )

oBrw:SetDescription( STR0001  ) //"Cadastro de Alteração de Dados Cadastrais"                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
oBrw:SetMenuDef( "TAFA275" )
oBrw:SetCacheView( .F. ) 

oBrw:SetAlias( "C9V" )
oBrw:SetFilterDefault( "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2220'" )

oBrw:AddLegend( "C9V_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído" 
oBrw:AddLegend( "C9V_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado" 
oBrw:AddLegend( "C9V_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído" 

If MsSeek( xFilial( "C9V" ) + "S2100" + "1" ) .Or. MsSeek( xFilial( "C9V" ) + "S2200" + "1" ) 
	If !MsSeek( xFilial( "C9V" ) + "S2220" + "1" )
	
		lFirstOpe := .T.
		aButtons := { { .F., Nil }, { .F., Nil }, { .F., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., STR0005 }, { .T., STR0006 }, { .T., Nil }, { .T., Nil },{ .T., Nil }, { .T. , Nil }, { .T., Nil }, { .T., Nil } } //"Salvar"#"Cancelar"
		If FWExecView( STR0007, 'TAFA275VIEW', MODEL_OPERATION_UPDATE, , { || .T. }, , ,aButtons ) == 0 //'Inclusao por FWExecView' 			
			oBrw:Activate()			
		EndIf
	Else
		oBrw:Activate()
	EndIf
Else
	MsgAlert( STR0008 ) //"Não Existem Funcionários cadastrados, operação de alteração não pode ser realizada."
EndIf
		
Return ( Nil )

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

Local aFuncao := { { "" , "TAF275XML" , "1" }, { "" , "TAF275Vld" , "2" }, { "" , "xFunHisAlt( 'C9V' , 'TAFA275' )", "3" } }
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA275' OPERATION 2 ACCESS 0 //Visualizar 
Else
	aRotina :=	xFunMnuTAF( "TAFA275" , , aFuncao, .F. )

	Add Option aRotina Title STR0010 Action 'VIEWDEF.TAFA275VIEW' Operation 4  Access 0 //'Incluir'   
	Add Option aRotina Title STR0009 Action 'VIEWDEF.TAFA275' Operation 2 Access 0 //'Visualizar'	   
	Add Option aRotina Title STR0011 Action 'VIEWDEF.TAFA275' Operation 4 Access 0 //'Alterar'	  
	Add Option aRotina Title STR0012 Action 'VIEWDEF.TAFA275' Operation 5 Access 0 //'Excluir'	  
	Add Option aRotina Title "Imprimir" Action 'VIEWDEF.TAFA275' Operation 8 Access 0 //'Imprimir'	 	
EndIf

Return( aRotina )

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

Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruC9Y := FwFormStruct( 1, "C9Y" )
Local oModel   := MpFormModel():New( "TAFA275",,{ |oModel| TAF275Chv( oModel ) },{ |oModel| SaveModel( oModel ) } )

lExistAlt := .F.
lFirstOpe := .F.
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruC9Y:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
EndIf

oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )

oStruC9V:SetProperty( 'C9V_DTALT' , MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_CPF' , MODEL_FIELD_NOUPD , .T.  )

oModel:AddGrid( "MODEL_C9Y", "MODEL_C9V", oStruC9Y )
oModel:GetModel( "MODEL_C9Y" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9Y" ):SetUniqueLine( { "C9Y_IDDEP" } )

oModel:SetRelation( "MODEL_C9Y",{ { "C9Y_FILIAL", "xFilial('C9Y')" }, { "C9Y_ID", "C9V_ID" }, { "C9Y_VERSAO", "C9V_VERSAO" }, { "C9Y_NOMEVE", "C9V_NOMEVE" } },C9Y->( IndexKey( 1 ) ) )

oModel:GetModel("MODEL_C9V"):SetPrimaryKey( { "C9V_CPF" }, { "C9V_DTALT" } )

Return( oModel ) 

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View
( Esta View é utilizada quando a tabela C9V esta sem nenhuma inclusão de alteração )

@return oView - Objeto da View MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 23/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local cCmpFil  := ""
	
Local nI := 0
Local lSelFunc := .F.
Local lBtnOk   := .F.
Local aCmpGrp := {}

Local oModel    := FWLoadModel( "TAFA275" )
Local oView     := FWFormView():New()

Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruC9Y  := FWFormStruct( 2, "C9Y" )

Local oStruC9Va, oStruC9Vb, oStruC9Vc := Nil

//Seto o Model que sera utilizado no processamento
oView:SetModel( oModel )

oView:SetCloseOnOk( { || .T. } )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cGrpTra1  := "C9V_VERSAO|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_ATIVO|C9V_DTALT|C9V_CPF|C9V_NOME|C9V_SEXO|C9V_RCCOR|C9V_ESTCIV|C9V_GRINST|C9V_DGRINS|"
cGrpTra2  := "C9V_DTNASC|C9V_CODPAI|C9V_DCODPA|C9V_CODUF|C9V_DCODUF|C9V_CODMUN|C9V_DCODMU|C9V_PAINAC|C9V_DPAINA|C9V_NOMMAE|C9V_NOMPAI|"
cGrpTra3  := "C9V_NIS|C9V_NRCTPS|C9V_SERCTP|C9V_UFCTPS|C9V_DUFCTP|C9V_NRRIC|C9V_OREMRI|C9V_DTEXRI|C9V_NRRG|C9V_OREMRG|C9V_DTEMRG|C9V_NRRNE|C9V_OREMRN|C9V_DTEMRN|C9V_NUMOC|C9V_OREMOC|C9V_DTEXOC|C9V_DTVLOC|C9V_NRCNH|C9V_DTEXCN|C9V_DTVLCN|"
cGrpTra4  := "C9V_PAIS|C9V_DPAIS|C9V_UF|C9V_DUF|C9V_MUN|C9V_DMUN|C9V_NOMCID|C9V_TPLOGR|C9V_DTPLOG|C9V_LOGRAD|C9V_NRLOG|C9V_COMLOG|C9V_BAIRRO|C9V_CEP|"
cGrpTra5  := "C9V_APOSEN|"
cGrpTra6  := "C9V_DDDFPR|C9V_FONPRC|C9V_DDDFAL|C9V_FONALT|C9V_EMAILP|C9V_EMAILA|"
cGrpTra7  := "C9V_PROTUL|"

cCmpFil   := cGrpTra1 + cGrpTra2 + cGrpTra3 + cGrpTra4 + cGrpTra5 + cGrpTra6
oStruC9Va := FwFormStruct( 2, "C9V",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Trabalhador

cCmpFil   := "C9V_DTCHEG|C9V_DTNATU|C9V_CASBRA|C9V_FILBRA|"
oStruC9Vb := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Trabalhador Estrangeiro

cCmpFil   := "C9V_DEFINT|C9V_DEFFIS|C9V_DEFMOT|C9V_DEFVIS|C9V_DEFAUD|C9V_REABIL|C9V_DEFMEN|C9V_OBSDEF|"
oStruC9Vc := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Deficiencias

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0013, "", 1 ) //Dados do Trabalhador
oStruC9Va:AddGroup( "GRP_TRABALHADOR_02", STR0014, "", 1 ) //Informações de Nascimento
oStruC9Va:AddGroup( "GRP_TRABALHADOR_03", STR0015, "", 1 ) //Documentos
oStruC9Va:AddGroup( "GRP_TRABALHADOR_04", STR0016, "", 1 ) //Endereço
oStruC9Va:AddGroup( "GRP_TRABALHADOR_05", STR0032, "", 1 ) //Informações sobre Aposentadoria
oStruC9Va:AddGroup( "GRP_TRABALHADOR_06", STR0017, "", 1 ) //Informações do Contato
oStruC9Va:AddGroup( "GRP_TRABALHADOR_07", STR0018, "", 1 ) //Informações de Transmissão

aCmpGrp := StrToKArr(cGrpTra1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_01")
Next nI

aCmpGrp := StrToKArr(cGrpTra2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_02")
Next nI

aCmpGrp := StrToKArr(cGrpTra3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_03")
Next nI

aCmpGrp := StrToKArr(cGrpTra4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_04")
Next nI

aCmpGrp := StrToKArr(cGrpTra5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_05")
Next nI

aCmpGrp := StrToKArr(cGrpTra6,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_06")
Next nI

aCmpGrp := StrToKArr(cGrpTra7,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_07")
Next nI

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vb", oStruC9Vb, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vc", oStruC9Vc, "MODEL_C9V" )

oView:AddGrid( "VIEW_C9Y", oStruC9Y, "MODEL_C9Y" )
oView:AddIncrementField( "VIEW_C9Y", "C9Y_IDDEP" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",100)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

oView:AddSheet("FOLDER_PRINCIPAL","ABA01",STR0019) //Trabalhador

	oView:CreateHorizontalBox("PAINEL_TRABALHADOR",100,,,"FOLDER_PRINCIPAL","ABA01")
	oView:CreateFolder("TRABALHADOR","PAINEL_TRABALHADOR")

	oView:AddSheet("TRABALHADOR","ABA01",STR0020) //Informações do Trabalhador
	oView:CreateHorizontalBox("C9Va",100,,,"TRABALHADOR","ABA01")

	oView:AddSheet("TRABALHADOR","ABA02",STR0021) //Informações de Trabalhador Estrangeiro
	oView:CreateHorizontalBox("C9Vb",100,,,"TRABALHADOR","ABA02")

	oView:AddSheet("TRABALHADOR","ABA03",STR0022) //Informações Deficiência
	oView:CreateHorizontalBox("C9Vc",100,,,"TRABALHADOR","ABA03")

	oView:AddSheet("TRABALHADOR","ABA05",STR0023 ) //Dependentes
	oView:CreateHorizontalBox("C9Y",100,,,"TRABALHADOR","ABA05")
	
/*-----------------------------------------------------------------------------------
							Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va", "C9Va" )
oView:SetOwnerView( "VIEW_C9Vb", "C9Vb" )
oView:SetOwnerView( "VIEW_C9Vc", "C9Vc" )
oView:SetOwnerView( "VIEW_C9Y", "C9Y" )

//Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( @oStruC9Va, "C9V" )
EndIf

Return( oView  )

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

Local cVerAnt    := ""
Local cProtocolo := ""
Local cVersao    := ""
Local cChvRegAnt := ""
Local cEvento	   := ""

Local nOperation := oModel:GetOperation()
Local nI         := 0

Local aGrava     := {}
Local aGravaC9Y  := {}

Local oModelC9V := oModel:GetModel( "MODEL_C9V" )
Local oModelC9Y := oModel:GetModel( "MODEL_C9Y" )

Local lInclui := ( ( nOperation == MODEL_OPERATION_UPDATE .And. lFirstOpe ) .Or. ;
						( nOperation == MODEL_OPERATION_UPDATE .And. lExistAlt ) )

Local lRetorno	:= .T.

Begin Transaction

	If lInclui  
	
		//Função para carregar os valores correntes do cadastro
		TAF275Carr( oModelC9V, oModelC9Y, @aGrava, @aGravaC9Y )
		
		//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
		TAF275Comm( oModel, oModelC9V, oModelC9Y, aGrava, aGravaC9Y, lInclui )		
		
		//Volto a Variavel para o valor original, aguardando a próxima operação a ser realizada
		lExistAlt := .F.

	//Alteração ou exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
	
		//Posicionando no registro para que nao ocorra erros duranteo processo de validação
	    C9V->( DbSetOrder( 2 ) )
	    If C9V->( MsSeek( xFilial( 'C9V' ) + C9V->C9V_ID + '1' ) )

			//Verifica se o evento ja foi trasmitido ao RET ou se se refere a um evento de Inclusão ( Cópia )
		    If C9V->C9V_STATUS $ ( "2|3|4" ) 
				
				//Tratamento para operação de exclusão
				If nOperation == MODEL_OPERATION_DELETE	
					lRetorno := .F.	
		        //Operação de Inclusão ou Alteração
				Else														
	
					//Guardo as informações do registro corrente para rastro do registro
					cVerAnt     := oModelC9V:GetValue( "C9V_VERSAO" )
					cProtocolo := oModelC9V:GetValue( "C9V_PROTUL" )
					cEvento	 := oModelC9V:GetValue( "C9V_EVENTO" )
	
					//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )                         
					For nI := 1 to Len( oModelC9V:aDataModel[ 1 ] )
						Aadd( aGrava, { oModelC9V:aDataModel[ 1, nI, 1 ], oModelC9V:aDataModel[ 1, nI, 2 ] } )
					Next nI
																								
					For nI := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
						oModel:GetModel( "MODEL_C9Y" ):GoLine(nI)
	
						If !oModel:GetModel( "MODEL_C9Y" ):IsDeleted()
							aAdd(aGravaC9Y,{oModelC9Y:GetValue("C9Y_IDDEP"),;
							                oModelC9Y:GetValue("C9Y_TPDEP"),;
							                oModelC9Y:GetValue("C9Y_NOMDEP"),;
							                oModelC9Y:GetValue("C9Y_DTNASC"),;
							                oModelC9Y:GetValue("C9Y_CPFDEP"),;
							                oModelC9Y:GetValue("C9Y_DEPIRF"),;
							                oModelC9Y:GetValue("C9Y_DEPSFA")})
						EndIf
					Next nI
						
					/*---------------------------------------------------------- 
					Seto o campo como Inativo e gravo a versao do novo registro
					no registro anterior                                       
					          
					ATENCAO -> A alteracao destes campos deve sempre estar     
					abaixo do Loop do For, pois devem substituir as informacoes
					que foram armazenadas no Loop acima 
					-----------------------------------------------------------*/                        
					FAltRegAnt( "C9V", "2" )
	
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
						oModel:LoadValue( "MODEL_C9V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
					Next nI
							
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
		            Next nI          
		                   
					//Busco a nova versao do registro
					cVersao := xFunGetVer()
	
					/*---------------------------------------------------------
					ATENCAO -> A alteracao destes campos deve sempre estar     
					abaixo do Loop do For, pois devem substituir as informacoes
					que foram armazenadas no Loop acima                        
					-----------------------------------------------------------*/									
					oModel:LoadValue( "MODEL_C9V", "C9V_VERANT", cVerAnt )
					oModel:LoadValue( "MODEL_C9V", "C9V_PROTPN", cProtocolo )	
					oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", cVersao )
					oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", "" )
										
					/*---------------------------------------------------------
					Tratamento para que caso o Evento Anterior fosse de exclusão
					seta-se o novo evento como uma "nova inclusão", caso contrário o
					evento passar a ser uma alteração
					-----------------------------------------------------------*/
					If cEvento == "E" 
						oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
					Else
						oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
					EndIf	
					
					//Realizo as alterações feitas no cadastro				
					FwFormCommit( oModel )
																		
				EndIf
	
			Else
				
				/*---------------------------------------------------------
				Armazeno as informações do registro corrente 
				//para realizar alteração no rastro
				-----------------------------------------------------------*/
				cChvRegAnt := C9V->(C9V_ID + C9V_VERANT)
				
				/*---------------------------------------------------------
				Caso o evento atual do registro seja uma exclusão e a operação
				a ser realizada também seja uma exclusão é exibida uma mensagem para 
				que o usuário indique se deseja excluir esse registro ou mantê-lo 
				para posterior trasmissão ao RET
				-----------------------------------------------------------*/
				If C9V->C9V_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0028, STR0029, { STR0030, STR0031 }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excluir" ##"Manter"
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
	                EndIf
				EndIf
				
				/*--------------------------------------------------------------------
				Verifico se ainda possuo a chave do registro ( Caso entre no IF acima
				a variavel pode estar vazia )
				---------------------------------------------------------------------*/
				If !Empty( cChvRegAnt )
				
					//Altero o Status do registro para "Novo"
					TAFAltStat( "C9V", " " )
					
					//Realizo as alterações feitas no cadastro
					FwFormCommit( oModel )
					
					/*--------------------------------------------------------------------
					Caso o usuario esteja excluindo um registro que se trata de uma alteração
					ou exclusão eu seto o registro anterior novamente como ativo
					---------------------------------------------------------------------*/
					If nOperation == MODEL_OPERATION_DELETE
						If C9V->C9V_EVENTO == "A" .or. C9V->C9V_EVENTO == "E"
							TAFRastro( "C9V", 1, cChvRegAnt, .T. )
						EndIf
					EndIf
	
				EndIf
	
			EndIf 
		EndIf
	EndIf

End Transaction

If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
	TAFMsgDel(oModel)
EndIf

Return ( lRetorno )

//-------------------------------------------------------------------
/*{Protheus.doc} TAF275Carr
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
Static Function TAF275Carr( oModelC9V, oModelC9Y, aGrava, aGravaC9Y )
 
Local nI := 0
                                                  
For nI := 1 to Len( oModelC9V:aDataModel[ 1 ] )
	Aadd( aGrava, { oModelC9V:aDataModel[ 1, nI, 1 ], oModelC9V:aDataModel[ 1, nI, 2 ] } )
Next nI
					                         																				
For nI := 1 to oModelC9Y:Length()
	oModelC9Y:GoLine(nI)

	If !oModelC9Y:IsDeleted()
		aAdd( aGravaC9Y,{ oModelC9Y:GetValue( "C9Y_IDDEP" ),;
							oModelC9Y:GetValue( "C9Y_TPDEP" ),;
							oModelC9Y:GetValue( "C9Y_NOMDEP" ),;
							oModelC9Y:GetValue( "C9Y_DTNASC" ),;
							oModelC9Y:GetValue( "C9Y_CPFDEP" ),;
							oModelC9Y:GetValue( "C9Y_DEPIRF" ),;
		                	oModelC9Y:GetValue( "C9Y_DEPSFA" ) } )
		                	
		                			                	
	EndIf 
Next nI				
                        
Return ( Nil )

//-------------------------------------------------------------------
/*{Protheus.doc} TAF275Comm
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
Static Function TAF275Comm( oModel, oModelC9V, oModelC9Y, aGrava, aGravaC9Y, lFisrOpe ) 

Local cVersao    := ""

Local nI := 0

Local cVerAnt     := oModelC9V:GetValue( "C9V_VERSAO" )
Local cProtocolo := oModelC9V:GetValue( "C9V_PROTUL" )
Local cEvento     := oModelC9V:GetValue( "C9V_EVENTO" )						

oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()
				
For nI := 1 to Len( aGrava )
	oModel:LoadValue( "MODEL_C9V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
Next nI   

For nI := 1 to Len( aGravaC9Y )
	If nI > 1
		oModelC9Y:AddLine()
	EndIf
	oModel:LoadValue( "MODEL_C9Y", "C9Y_IDDEP" , aGravaC9Y[nI][1] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , aGravaC9Y[nI][2] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP" , aGravaC9Y[nI][3] )	
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC" , aGravaC9Y[nI][4] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP" , aGravaC9Y[nI][5] )	
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF" , aGravaC9Y[nI][6] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA" , aGravaC9Y[nI][7] )
			                		
Next nI        
                   
cVersao := xFunGetVer()

oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", cVersao )

If !lFisrOpe
	oModel:LoadValue( "MODEL_C9V", "C9V_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_C9V", "C9V_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", "" )
	
	If cEvento == "E"
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
	Else
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
	EndIf
Else
	cNewId := GetSx8Num( "C9V", "C9V_ID" )
		oModel:LoadValue( "MODEL_C9V", "C9V_ID", cNewId )
	C9V->( ConfirmSx8() )	
	
	oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2220" )
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
EndIf	
				
FwFormCommit( oModel )	

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF275Xml

Funcao de geracao do XML para atender o registro S-2220.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2220

@author Felipe C. Seolin / Rodrigo Aguilar
@since 23/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF275Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    := ""
Local cReg    := "AltCadastral"
Local cLayout := "2220"

Default lJob  := .F.

cXml += FGetCad( cLayout, cAlias )

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, "C9V", cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF275Rul

Regras para gravacao das informacoes do registro S-2220 do E-Social

@Param
cCabec - Cabeçalho do Registro

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin / Rodrigo Aguilar
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF275Rul( cCabec )

Local aRull := {}

aAdd( aRull, { "C9V_CPF", cCabec + "/ideTrabalhador/cpfTrab", "C", .F. } )
aAdd( aRull, { "C9V_DTALT", cCabec + "/alteracao/dtAlteracao", "D", .F. } )

aAdd( aRull, { "C9V_NIS", cCabec + "/alteracao/dadosTrabalhador/nisTrab", "C", .F. } )
aAdd( aRull, { "C9V_NOME", cCabec + "/alteracao/dadosTrabalhador/nomeTrab", "C", .F. } )
aAdd( aRull, { "C9V_SEXO", cCabec + "/alteracao/dadosTrabalhador/sexo", "C", .F.} )
aAdd( aRull, { "C9V_RCCOR", cCabec + "/alteracao/dadosTrabalhador/racaCor", "C", .F. } )
aAdd( aRull, { "C9V_ESTCIV", cCabec + "/alteracao/dadosTrabalhador/estadoCivil", "C", .F. } )
aAdd( aRull, { "C9V_GRINST", FGetIdInt( "grauInstrucao", "", cCabec + "/alteracao/dadosTrabalhador/grauInstrucao" ), "C", .T. } )

aAdd( aRull, { "C9V_DTNASC", cCabec + "/alteracao/dadosTrabalhador/nascimento/dtNascto", "D", .F.} )
aAdd( aRull, { "C9V_CODMUN", FGetIdInt( "uf", "codMunicipio",;
                                        cCabec + "/alteracao/dadosTrabalhador/nascimento/uf",;
                                        cCabec + "/alteracao/dadosTrabalhador/nascimento/codMunicipio" ), "C", .T.} )
                                        
aAdd( aRull, { "C9V_CODUF" , FGetIdInt( "uf", "", cCabec + "/alteracao/dadosTrabalhador/nascimento/uf" ), "C", .T. } )
aAdd( aRull, { "C9V_CODPAI", FGetIdInt( "paisNascto", "", cCabec + "/alteracao/dadosTrabalhador/nascimento/paisNascto" ), "C",  .T.} )
aAdd( aRull, { "C9V_PAINAC", FGetIdInt( "paisNacionalidade", "", cCabec + "/alteracao/dadosTrabalhador/nascimento/paisNacionalidade" ), "C", .T. } )
aAdd( aRull, { "C9V_NOMMAE", cCabec + "/alteracao/dadosTrabalhador/nascimento/nomeMae", "C", .F.} )
aAdd( aRull, { "C9V_NOMPAI", cCabec + "/alteracao/dadosTrabalhador/nascimento/nomePai", "C", .F.} )

aAdd( aRull, { "C9V_NRCTPS", cCabec + "/alteracao/dadosTrabalhador/documentos/CTPS/nrCtps", "C", .F.} )
aAdd( aRull, { "C9V_SERCTP", cCabec + "/alteracao/dadosTrabalhador/documentos/CTPS/serieCtps", "C", .F.} )
aAdd( aRull, { "C9V_UFCTPS", FGetIdInt( "ufCtps", "", cCabec + "/alteracao/dadosTrabalhador/documentos/CTPS/ufCtps" ), "C", .T.} )
aAdd( aRull, { "C9V_NRRIC", cCabec + "/alteracao/dadosTrabalhador/documentos/RIC/nrRic", "C", .F.} )
aAdd( aRull, { "C9V_OREMRI", cCabec + "/alteracao/dadosTrabalhador/documentos/RIC/orgaoEmissor", "C", .F.} )
aAdd( aRull, { "C9V_DTEXRI", cCabec + "/alteracao/dadosTrabalhador/documentos/RIC/dtExpedicao", "D", .F.} )
aAdd( aRull, { "C9V_NRRG", cCabec + "/alteracao/dadosTrabalhador/documentos/RG/nrRg", "C", .F.} )
aAdd( aRull, {  "C9V_OREMRG", cCabec + "/alteracao/dadosTrabalhador/documentos/RG/orgaoEmissor", "C", .F.} )
aAdd( aRull, { "C9V_DTEMRG", cCabec + "/alteracao/dadosTrabalhador/documentos/RG/dtExpedicao", "D", .F.} )
aAdd( aRull, { "C9V_NRRNE", cCabec + "/alteracao/dadosTrabalhador/documentos/RNE/nrRne", "C", .F.} )
aAdd( aRull, { "C9V_OREMRN", cCabec + "/alteracao/dadosTrabalhador/documentos/RNE/orgaoEmissor", "C", .F.} )
aAdd( aRull, { "C9V_DTEMRN", cCabec + "/alteracao/dadosTrabalhador/documentos/RNE/dtExpedicao", "D", .F.} )
aAdd( aRull, { "C9V_NUMOC", cCabec + "/alteracao/dadosTrabalhador/documentos/OC/nrOc", "C", .F.} )
aAdd( aRull, { "C9V_OREMOC", cCabec + "/alteracao/dadosTrabalhador/documentos/OC/orgaoEmissor", "C", .F.} )
aAdd( aRull, { "C9V_DTEXOC", cCabec + "/alteracao/dadosTrabalhador/documentos/OC/dtExpedicao", "D", .F.} )
aAdd( aRull, { "C9V_DTVLOC", cCabec + "/alteracao/dadosTrabalhador/documentos/OC/dtValidade", "D", .F.} )
aAdd( aRull, { "C9V_NRCNH", cCabec + "/alteracao/dadosTrabalhador/documentos/CNH/nrCnh", "C", .F.} )
aAdd( aRull, { "C9V_DTEXCN", cCabec + "/alteracao/dadosTrabalhador/documentos/CNH/dtExpedicao", "D", .F.} )
aAdd( aRull, { "C9V_DTVLCN", cCabec + "/alteracao/dadosTrabalhador/documentos/CNH/dtValidade", "D", .F.} )

If !Empty( FTafGetVal( cCabec + "/alteracao/dadosTrabalhador/endereco/exterior/nomeCidade", , , {}, , ,  ) )
	aAdd( aRull, { "C9V_PAIS"  , FGetIdInt( "paisResidencia", "", cCabec + "/alteracao/dadosTrabalhador/endereco/exterior/paisResidencia" ),"C", .T.} )
	aAdd( aRull, { "C9V_LOGRAD", cCabec + "/alteracao/dadosTrabalhador/endereco/exterior/descLogradouro", "C", .F.} )
	aAdd( aRull, { "C9V_NRLOG" , cCabec + "/alteracao/dadosTrabalhador/endereco/exterior/nrLogradouro", "C", .F.} )
	aAdd( aRull, { "C9V_COMLOG", cCabec + "/alteracao/dadosTrabalhador/endereco/exterior/complemento", "C", .F.} )
	aAdd( aRull, { "C9V_BAIRRO", cCabec + "/alteracao/dadosTrabalhador/endereco/exterior/bairro", "C", .F.} )
	aAdd( aRull, { "C9V_NOMCID", cCabec + "/alteracao/dadosTrabalhador/endereco/exterior/nomeCidade", "C", .F.} )
	aAdd( aRull, { "C9V_CEP"   , cCabec + "/alteracao/dadosTrabalhador/endereco/exterior/codPostal", "C", .F.} )
Else
	aAdd( aRull, { "C9V_PAIS"  , FGetIdInt( "paisResidencia", "", "105", , .F. ),"C", .T.} )
	aAdd( aRull, { "C9V_TPLOGR", FGetIdInt( "tpLogradouro", "", cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/tpLogradouro" ), "C", .T. } )
	aAdd( aRull, { "C9V_LOGRAD", cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/descLogradouro", "C", .F. } )
	aAdd( aRull, { "C9V_NRLOG", cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/nrLogradouro", "C", .F.} )
	aAdd( aRull, { "C9V_COMLOG", cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/complemento", "C", .F.} )
	aAdd( aRull, { "C9V_BAIRRO", cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/bairro", "C", .F.} )
	aAdd( aRull, { "C9V_CEP", cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/cep", "C", .F.} )
	aAdd( aRull, { "C9V_MUN", FGetIdInt( "uf", "codMunicipio",;
	                                        cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/uf",;
	                                        cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/codMunicipio" ),"C", .T.} )
	                                        
	aAdd( aRull, { "C9V_UF", FGetIdInt( "uf", "", cCabec + "/alteracao/dadosTrabalhador/endereco/brasil/uf" ), "C", .T.} )
EndIf

aAdd( aRull, { "C9V_DTCHEG", cCabec + "/alteracao/dadosTrabalhador/trabEstrangeiro/dtChegada", "D", .F.} )
aAdd( aRull, { "C9V_DTNATU", cCabec + "/alteracao/dadosTrabalhador/trabEstrangeiro/dtNaturalizacao", "D", .F.} )
aAdd( aRull, { "C9V_CASBRA", xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/trabEstrangeiro/casadoBr" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_FILBRA", xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/trabEstrangeiro/filhosBr" ) ,2),"C", .T.} )

aAdd( aRull, { "C9V_DEFFIS", xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/infoDeficiencia/defFisica" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_DEFVIS", xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/infoDeficiencia/defVisual" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_DEFAUD", xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/infoDeficiencia/defAuditiva" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_DEFMEN", xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/infoDeficiencia/defMental" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_DEFINT", xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/infoDeficiencia/defIntelectual" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_REABIL", xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/infoDeficiencia/reabilitado" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_OBSDEF", cCabec + "/alteracao/dadosTrabalhador/infoDeficiencia/observacao" ,"M", .F.} )

aAdd( aRull, { "C9V_DDDFPR", xTafSplit( cCabec + "/alteracao/dadosTrabalhador/contato/fonePrincipal", {3,12} )[1], "C", .T.} )
aAdd( aRull, { "C9V_FONPRC", xTafSplit( cCabec + "/alteracao/dadosTrabalhador/contato/fonePrincipal", {3,12} )[2], "C", .T.} )
aAdd( aRull, { "C9V_DDDFAL", xTafSplit( cCabec + "/alteracao/dadosTrabalhador/contato/foneAlternativo", {3,12} )[1], "C", .T.} ) 
aAdd( aRull, { "C9V_FONALT", xTafSplit( cCabec + "/alteracao/dadosTrabalhador/contato/foneAlternativo", {3,12} )[2], "C", .T.} ) 
aAdd( aRull, { "C9V_EMAILP", cCabec + "/alteracao/dadosTrabalhador/contato/emailPrincipal", "C", .F.} )
aAdd( aRull, { "C9V_EMAILA", cCabec + "/alteracao/dadosTrabalhador/contato/emailAlternativo", "C", .F.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF275Grv    

Funcao de gravacao para atender o registro S-2220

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
Function TAF275Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_NOMEVE|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"

Local nI          := 0
Local nJ          := 0

Local lRet        := .F.

Local aIncons     := {}
Local aRulesCad   := {}
Local aChave      := {}

Local oModel      := Nil

Local cCabec      := "/eSocial/evtAltCadastral"
Local cC9YPath    := ""

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

//Chave do Registro
aAdd( aChave, { "C", "C9V_CPF", cCabec + "/ideTrabalhador/cpfTrab", .F. } )
Aadd( aChave, { "D", "C9V_DTALT", FTafGetVal( cCabec + "/alteracao/dtAlteracao", 'D', .F., @aIncons, .F., '', '' ), .T.} )
aAdd( aChave, { "C", "C9V_NOMEVE", "S2220", .T. } )

Begin Transaction
	
	//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
	aRulesCad := TAF275Rul( cCabec )
	
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C9V", 7, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA275", cCmpsNoUpd )

						
			//Caso se trate de uma inclusão gravo o evento na tabela C9V 
			If nOpc == 3
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2220" )
			EndIf
									

			//Quando se tratar de uma Exclusao direta apenas preciso realizar
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5
			
				oModel:LoadValue( "MODEL_C9V", "C9V_FILIAL", C9V->C9V_FILIAL )
				//Rodo o aRulesCad para gravar as informacoes
				For nI := 1 to Len( aRulesCad )
				 	oModel:LoadValue( "MODEL_C9V", aRulesCad[ nI, 01 ], FTafGetVal( aRulesCad[ nI, 02 ], aRulesCad[nI, 03], aRulesCad[nI, 04], @aIncons, .F. ) )
				Next nI
														
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Dependentes )
				cC9YPath := cCabec + "/alteracao/dadosTrabalhador/dependente[1]" 
				
				If nOpc == 4 .and. oDados:XPathHasNode( cC9YPath )
					For nJ := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
						oModel:GetModel( "MODEL_C9Y" ):GoLine(nJ)
						oModel:GetModel( "MODEL_C9Y" ):DeleteLine()
					Next nJ
				EndIf

				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
				nJ := 1
				While oDados:XPathHasNode( cCabec + "/alteracao/dadosTrabalhador/dependente[" + cValToChar(nJ)+ "]" )
					If nOpc == 4 .or. nJ > 1
						oModel:GetModel( "MODEL_C9Y" ):lValid:= .T.
						oModel:GetModel( "MODEL_C9Y" ):AddLine()
					EndIf

					oModel:LoadValue( "MODEL_C9Y", "C9Y_IDDEP" , StrZero(nJ,6) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , FTafGetVal( FGetIdInt( "tpDep", "", cCabec + "/alteracao/dadosTrabalhador/dependente[" + cValToChar(nJ) + "]/tpDep"), "C", .T., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP", FTafGetVal( cCabec + "/alteracao/dadosTrabalhador/dependente[" + cValToChar(nJ) + "]/nomeDep", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC", FTafGetVal( cCabec + "/alteracao/dadosTrabalhador/dependente[" + cValToChar(nJ) + "]/dtNascto", "D", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP", FTafGetVal( cCabec + "/alteracao/dadosTrabalhador/dependente[" + cValToChar(nJ) + "]/cpfDep", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/dependente[" + cValToChar(nJ) + "]/depIRRF" ) ,2) , "C", .T., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "/alteracao/dadosTrabalhador/dependente[" + cValToChar(nJ) + "]/depSF"   ) ,2) , "C", .T., @aIncons, .F. ) )

					nJ ++
				EndDo											
			EndIf

			//Efetiva a operacao desejada
			FWFormCommit( oModel )
			lRet := .T.						
	EndIf
End Transaction

//Zerando os arrays e os Objetos utilizados no processamento

aSize( aRulesCad, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/* /{Protheus.doc} TAF275Chv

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
Local lInclui := ( ( nOperation == MODEL_OPERATION_UPDATE .And. lFirstOpe ) .Or. ;
						( nOperation == MODEL_OPERATION_UPDATE .And. lExistAlt ) )


//Apenas realizao a operação quando se tratar de uma operação de Inclusão
If lInclui   
	lRet := xFunVldUni( "C9V", 7, C9V->C9V_CPF + DToS( FwFldGet( "C9V_DTALT" ) ) + "S2220" + "1" )
EndIf

Return ( lRet )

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

Local aLogErro := {}
Local aDadosUtil := {}

Local cStatus  := ""
Local lValida  := .F.

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )

lValida := ( C9V->C9V_STATUS $ ( " |1" ) )

If !lValida
	aAdd( aLogErro,{ "C9V", "000305", "C9V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	//REGRA_EXISTE_INFO_EMPREGADOR:
	aDadosUtil := {}
	aAdd( aDadosUtil, { dDataBase, "", C9V->C9V_FILIAL })
	xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR", @aLogErro, aDadosUtil, "C9V" )
	
	//ATUALIZO O STATUS DO REGISTRO
	//1 = Registro Invalido        
	//0 = Registro Valido        	  
	cStatus := Iif( Len(aLogErro) > 0, "1", "0" )

	If RecLock( "C9V", .F. )
		C9V->C9V_STATUS := cStatus
		C9V->( MsUnlock() )
	EndIf
		
EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf
	
Return( aLogErro )	
	
	
	
	
	
	
	
	
	
	
	
	
