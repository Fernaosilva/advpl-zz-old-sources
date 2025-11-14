#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA276.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA276

Cadastro MVC de Alteração Contratual(S-2240) do eSocial

@author Felipe C. Seolin / Rodrigo Aguilar
@since 29/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA276()

Local aButtons     := {}

Private oBrw  := FwMBrowse():New()
Private lExistAlt, lFirstOpe  := .F. 

DbSelectArea( "C9V" )
C9V->( DbSetOrder( 6 ) )

oBrw:SetDescription( STR0001  ) //"Alteração de Contrato de Trabalho" 
oBrw:SetMenuDef( "TAFA276" )
oBrw:SetCacheView( .F. ) 

oBrw:SetAlias( "C9V" )
oBrw:SetFilterDefault( "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2240'" )

oBrw:SetOnlyFields( { 'C9V_FILIAL', 'C9V_ID', 'C9V_CPF','C9V_DTALT' } ) 

oBrw:AddLegend( "C9V_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído" 
oBrw:AddLegend( "C9V_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado" 
oBrw:AddLegend( "C9V_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído" 

If MsSeek( xFilial( "C9V" ) + "S2100" + "1" ) .Or. MsSeek( xFilial( "C9V" ) + "S2200" + "1" ) 
	If !MsSeek( xFilial( "C9V" ) + "S2240" + "1" )
	
		lFirstOpe := .T.
		aButtons := { { .F., Nil }, { .F., Nil }, { .F., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., STR0006 }, { .T., STR0007 }, { .T., Nil }, { .T., Nil },{ .T., Nil }, { .T. , Nil }, { .T., Nil }, { .T., Nil } } //"Salvar"#"Cancelar"
		If FWExecView( STR0005, 'TAFA276VIEW', MODEL_OPERATION_UPDATE, , { || .T. }, , ,aButtons ) == 0 //'Inclusao por FWExecView' 			
			oBrw:Activate()			
		EndIf
	Else
		oBrw:Activate()
	EndIf
Else
	MsgAlert( STR0008 ) //"Não Existem Funcionários cadastrados, operação de alteração não pode ser realizada."
EndIf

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

Local aFuncao := { { "" , "TAF276XML" , "1" }, { "" , "TAF276Vld" , "2" }, { "" , "xFunHisAlt( 'C9V' , 'TAFA276' )", "3" } }
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA276' OPERATION 2 ACCESS 0 //Visualizar 
Else
	aRotina :=	xFunMnuTAF( "TAFA276" , , aFuncao, .F. )

	Add Option aRotina Title STR0010 Action 'VIEWDEF.TAFA276VIEW' Operation 4  Access 0 //'Incluir'   
	Add Option aRotina Title STR0009 Action 'VIEWDEF.TAFA276' Operation 2 Access 0 //'Visualizar'	   
	Add Option aRotina Title STR0011 Action 'VIEWDEF.TAFA276' Operation 4 Access 0 //'Alterar'	  
	Add Option aRotina Title STR0012 Action 'VIEWDEF.TAFA276' Operation 5 Access 0 //'Excluir'	  
	Add Option aRotina Title 'Imprimir' Action 'VIEWDEF.TAFA276' Operation 8 Access 0 //'Imprimeir'	 	
EndIf

Return( aRotina )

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

Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruC9Y := FwFormStruct( 1, "C9Y" )
Local oStruCUP := FwFormStruct( 1, "CUP" )
Local oStruCMG := FwFormStruct( 1, "CMG" )
Local oStruCRQ := FwFormStruct( 1, "CRQ" )
Local oModel   := MpFormModel():New( "TAFA276",,{ |oModel| TAF276Chv( oModel ) },{ |oModel| SaveModel( oModel ) } )

lExistAlt := .F.
lFirstOpe := .F.
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruC9Y:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUP:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCMG:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRQ:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
EndIf

oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )

oModel:AddFields( "MODEL_CUP", "MODEL_C9V", oStruCUP )

oStruC9V:SetProperty( 'C9V_DTALT' , MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_CPF' , MODEL_FIELD_NOUPD , .T.  )

oStruCUP:SetProperty( 'CUP_MATRIC' , MODEL_FIELD_NOUPD , .T.  )

oModel:AddGrid( "MODEL_C9Y", "MODEL_C9V", oStruC9Y )
oModel:GetModel( "MODEL_C9Y" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9Y" ):SetUniqueLine( { "C9Y_IDDEP" } )

oModel:AddGrid( "MODEL_CMG", "MODEL_CUP", oStruCMG )
oModel:GetModel( "MODEL_CMG" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CMG" ):SetUniqueLine( { "CMG_CODSEQ" } )

oModel:AddGrid( "MODEL_CRQ", "MODEL_CUP", oStruCRQ )
oModel:GetModel( "MODEL_CRQ" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CRQ" ):SetUniqueLine( { "CRQ_CODDIA" } )

oModel:SetRelation( "MODEL_C9Y",{ { "C9Y_FILIAL", "xFilial('C9Y')" }, { "C9Y_ID", "C9V_ID" }, { "C9Y_VERSAO", "C9V_VERSAO" }, { "C9Y_NOMEVE", "C9V_NOMEVE" } },C9Y->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CUP",{ { "CUP_FILIAL", "xFilial('CUP')" }, { "CUP_ID", "C9V_ID" }, { "CUP_VERSAO", "C9V_VERSAO" } },CUP->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CMG",{ { "CMG_FILIAL", "xFilial('CMG')" }, { "CMG_ID", "C9V_ID" }, { "CMG_VERSAO", "C9V_VERSAO" } },CMG->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CRQ",{ { "CRQ_FILIAL", "xFilial('CRQ')" }, { "CRQ_ID", "C9V_ID" }, { "CRQ_VERSAO", "C9V_VERSAO" } },CRQ->( IndexKey( 1 ) ) )

oModel:GetModel("MODEL_C9V"):SetPrimaryKey( { "C9V_CPF" }, { "C9V_DTALT" } )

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

Local cGrpVinc1 := ""
Local cGrpVinc2 := ""
Local cGrpVinc3 := ""
Local cGrpVinc4 := ""
Local cGrpVinc5 := ""
Local cCmpFil   := ""
Local cGrpC9V   := ""

Local nI        := 0

Local lBtnOk   := .F.	

Local aCmpGrp   := {}

Local oModel    := FWLoadModel( "TAFA276" )
Local oView     := FWFormView():New()

Local oStruCMG  := FWFormStruct( 2, "CMG" )
Local oStruCRQ  := FWFormStruct( 2, "CRQ" )

Local oStruCUP, oStruC9V := Nil

oView:SetModel( oModel )

cGrpC9V := "C9V_DTALT|C9V_CPF|"
oStruC9V := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cGrpC9V } )

oStruC9V:AddGroup( "GRP_DTALT", STR0013, "", 1 ) //"Informações de Alteração"

aCmpGrp := StrToKarr( cGrpC9V, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_DTALT" )
Next nI

cGrpVinc1 := "CUP_MATRIC|CUP_TPREGT|CUP_TPREGP|CUP_TPREGJ|CUP_NATATV|CUP_CODCAT|CUP_DCODCA|CUP_CODFUN|CUP_DCODFU|CUP_CODCGO|CUP_DCODCG|CUP_CODCBO|CUP_DCODCB|CUP_DATAB|CUP_CNPJSD|CUP_ALVJUD|CUP_DALVJU|"
cGrpVinc2 := "CUP_VLSLFX|CUP_UNSLFX|CUP_DESSVR|"
cGrpVinc3 := "CUP_MOTCON|CUP_CPFTRS|CUP_MATSUB|"
cGrpVinc4 := "CUP_TPINSC|CUP_NRINSC|CUP_CODLOT|CUP_DCODLO|CUP_DESLOT|"
cGrpVinc5 := "CUP_TPCONT|CUP_DTTERM|CUP_QTDHJS|"

cGrpVinc1 += cGrpVinc2 + cGrpVinc3 + cGrpVinc4 + cGrpVinc5
oStruCUP := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc1 } )

oStruCUP:AddGroup( "GRP_VINCULO_01", STR0014, "", 1 ) //"Dados do Contrato"
oStruCUP:AddGroup( "GRP_VINCULO_02", STR0015, "", 1 ) //"Duração do Contrato" 
oStruCUP:AddGroup( "GRP_VINCULO_03", STR0016, "", 1 ) //"Informações de Remuneração" 
oStruCUP:AddGroup( "GRP_VINCULO_04", STR0017, "", 1 ) //"Informações de Trabalho Temporário" 
oStruCUP:AddGroup( "GRP_VINCULO_05", STR0018, "", 1 ) //"Informações do Local de Trabalho" 

aCmpGrp := StrToKarr( cGrpVinc1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_01" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_03" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_04" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_05" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc5, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_02" )
Next nI

oView:AddField( "VIEW_CUP", oStruCUP, "MODEL_CUP" )
oView:AddField( "VIEW_C9V", oStruC9V, "MODEL_C9V" )
oView:AddGrid( "VIEW_CMG", oStruCMG, "MODEL_CMG" )
oView:AddGrid( "VIEW_CRQ", oStruCRQ, "MODEL_CRQ" )

oView:AddIncrementField( "VIEW_CMG", "CMG_CODSEQ" )

oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )
	
oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", STR0019 ) //"Vínculo - Informações do Contrato " 	

oView:CreateHorizontalBox( "C9V", 10, , , "FOLDER_PRINCIPAL" , "ABA01" )	 		
oView:CreateHorizontalBox( "CUP", 70, , , "FOLDER_PRINCIPAL" , "ABA01" )

oView:CreateHorizontalBox( "GRIDS", 20, , , "FOLDER_PRINCIPAL", "ABA01" )	
oView:CreateFolder( "FOLDER_PRINCIPAL_VINCULO" , "GRIDS" )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA01', STR0020 ) //"Descrição da Atividade Desempenhada" 
oView:CreateHorizontalBox( 'CMG', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA01' ) 

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA02', STR0021 ) //"Informações do Horário Contratual"
oView:CreateHorizontalBox( 'CRQ', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA02' )

oView:SetOwnerView( "VIEW_CUP", "CUP" )
oView:SetOwnerView( "VIEW_C9V", "C9V" )
oView:SetOwnerView( "VIEW_CMG", "CMG" )
oView:SetOwnerView( "VIEW_CRQ", "CRQ" )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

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

Local cChvRegAnt := ""

Local aGrava     := {}
Local aGravaCUP  := {}
Local aGravaCRQ  := {}
Local aGravaCMG  := {}

Local nOperation := oModel:GetOperation()

Local oModelC9V := oModel:GetModel( "MODEL_C9V" )
Local oModelCUP := oModel:GetModel( "MODEL_CUP" )
Local oModelCMG := oModel:GetModel( "MODEL_CMG" )
Local oModelCRQ := oModel:GetModel( "MODEL_CRQ" )

Local lInclui := ( ( nOperation == MODEL_OPERATION_UPDATE .And. lFirstOpe ) .Or. ;
						( nOperation == MODEL_OPERATION_UPDATE .And. lExistAlt ) )

Local lRetorno	:= .T.

Begin Transaction

	If lInclui  
				
		//Função para carregar os valores correntes do cadastro
		TAF276Carr( oModelC9V, oModelCUP, oModelCMG, oModelCRQ, @aGrava, @aGravaCUP, @aGravaCMG, @aGravaCRQ )
		
		//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
		TAF276Comm( oModel, oModelC9V, oModelCMG, oModelCRQ, aGrava, aGravaCUP, aGravaCMG, aGravaCRQ, lInclui )
		
		//Volto a Variavel para o valor original, aguardando a próxima operação a ser realizada
		lExistAlt := .F.
		
	//Alteração ou exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE

		//Posicionando no registro para que nao ocorra erros durante o processo de validação
	    C9V->( DbSetOrder( 2 ) )
	    If C9V->( MsSeek( xFilial( 'C9V' ) + C9V->C9V_ID + '1' ) )

			//Verifica se o evento ja foi trasmitido ao RET
		    If C9V->C9V_STATUS $ ( "2|3|4" )  
				
				//Tratamento para operação de exclusão
				If nOperation == MODEL_OPERATION_DELETE	
					lRetorno := .F.	
		        
		        //Operação de Alteração
		        Else					
					
					//Função para carregar os valores correntes do cadastro
					TAF276Carr( oModelC9V, oModelCUP, oModelCMG, oModelCRQ, @aGrava, @aGravaCUP, @aGravaCMG, @aGravaCRQ )
					
					//Seto o Registro corrente como Inativo
					FAltRegAnt( "C9V", "2" )
					
					//Esta função desativa o model corrente e inicia a operação de Inclusão das operações realizadas
					TAF276Comm( oModel, oModelC9V, oModelCMG, oModelCRQ, aGrava, aGravaCUP, aGravaCMG, aGravaCRQ, lInclui )
				EndIf
	
			Else
				
				/*---------------------------------------------------------
				Armazeno as informações do registro corrente 
				//para realizar alteração no rastro
				-----------------------------------------------------------*/
				cChvRegAnt := C9V->( C9V_ID + C9V_VERANT )
				
				/*---------------------------------------------------------
				Caso o evento atual do registro seja uma exclusão e a operação
				a ser realizada também seja uma exclusão é exibida uma mensagem para 
				que o usuário indique se deseja excluir esse registro ou mantê-lo 
				para posterior trasmissão ao RET
				-----------------------------------------------------------*/
				If C9V->C9V_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0026, STR0027, { STR0028, STR0029 }, 1 ) == 2 //"Registro Excluído"#"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?"#"Excluir"#"Manter"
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
/*{Protheus.doc} TAF276Carr
Função que armazena nos arrays as informações correntes do cadastro

@Param 

oModelC9V - Model da tabela C9V
oModelCUP - Model da tabela CUP
oModelCMG - Model da tabela CMG
oModelCRQ - Model da tabela CRQ
aGrava    - Array que armazena as informações da tabela C9V
aGravaCUP - Array que armazena as informações da tabela CUP
aGravaCMG - Array que armazena as informações da tabela CMG
aGravaCRQ - Array que armazena as informações da tabela CRQ

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF276Carr( oModelC9V, oModelCUP, oModelCMG, oModelCRQ, aGrava, aGravaCUP, aGravaCMG, aGravaCRQ )
 
Local nI := 0
                                                  
For nI := 1 to Len( oModelC9V:aDataModel[ 1 ] )
	Aadd( aGrava, { oModelC9V:aDataModel[ 1, nI, 1 ], oModelC9V:aDataModel[ 1, nI, 2 ] } )
Next nI
					                         
For nI := 1 to Len( oModelCUP:aDataModel[ 1 ] )
	Aadd( aGravaCUP, { oModelCUP:aDataModel[ 1, nI, 1 ], oModelCUP:aDataModel[ 1, nI, 2 ] } )
Next nI
																				
For nI := 1 to oModelCMG:Length()
	oModelCMG:GoLine(nI)

	If !oModelCMG:IsDeleted()
		aAdd( aGravaCMG,{ oModelCMG:GetValue( "CMG_CODSEQ" ),;
		                	oModelCMG:GetValue( "CMG_DESATV" ) } )
	EndIf 
Next nI

For nI := 1 to oModelCRQ:Length()
	oModelCRQ:GoLine(nI)

	If !oModelCRQ:IsDeleted()
		aAdd( aGravaCRQ,{ oModelCRQ:GetValue( "CRQ_CODDIA" ),;
		                	oModelCRQ:GetValue( "CRQ_CODHOR" ) } )
	EndIf
Next nI	
                        
Return ( Nil )

//-------------------------------------------------------------------
/*{Protheus.doc} TAF276Comm
Função que realiza a gravação das informações

@Param 

oModel    - Model que esta sendo editado
oModelC9V - Model da tabela C9V
oModelCUP - Model da tabela CUP
oModelCMG - Model da tabela CMG
oModelCRQ - Model da tabela CRQ
aGrava    - Array que armazena as informações da tabela C9V
aGravaCUP - Array que armazena as informações da tabela CUP
aGravaCMG - Array que armazena as informações da tabela CMG
aGravaCRQ - Array que armazena as informações da tabela CRQ
lFisrOpe  - Indica se a operação que esta sendo realizada se refere a uma inclusão, neste caso os campos
			 de controle de rastro não devem ser gravados 

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF276Comm( oModel, oModelC9V, oModelCMG, oModelCRQ, aGrava, aGravaCUP, aGravaCMG, aGravaCRQ, lFisrOpe ) 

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

For nI := 1 to Len( aGravaCUP )
	oModel:LoadValue( "MODEL_CUP", aGravaCUP[ nI, 1 ], aGravaCUP[ nI, 2 ] )
Next nI
		
For nI := 1 to Len( aGravaCMG )
	If nI > 1
		oModelCMG:AddLine()
	EndIf
	oModel:LoadValue( "MODEL_CMG", "CMG_CODSEQ" , aGravaCMG[nI][1] )
	oModel:LoadValue( "MODEL_CMG", "CMG_DESATV" , aGravaCMG[nI][2] )
Next nI
            
For nI := 1 to Len( aGravaCRQ )
	If nI > 1
		oModelCRQ:AddLine()
	EndIf
	oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , aGravaCRQ[nI][1] )
	oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , aGravaCRQ[nI][2] )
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
	oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2240" )
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
EndIf	
				
FwFormCommit( oModel )	

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Rul

Regras para gravacao das informacoes do registro S-2240 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF276Cad()

Local aRull  := {}
Local cCabec := "/eSocial/evtAltContratual"

aAdd( aRull, { "C9V_CPF", cCabec + "/ideVinculo/cpfTrab", "C", .F.} )

aAdd( aRull, { "C9V_DTALT", cCabec + "/altContratual/dtAlteracao", "D", .F.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Rul

Regras para gravacao das informacoes do registro S-2240 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF276Vin()

Local aRull  := {}
Local cCabec := "/eSocial/evtAltContratual"

aAdd( aRull, { "CUP_MATRIC", cCabec + "/ideVinculo/matricula", "C", .F.} )
aAdd( aRull, { "CUP_TPREGT", cCabec + "/altContratual/infoContrato/tpRegimeTrab", "C", .F.} )
aAdd( aRull, { "CUP_TPREGP", cCabec + "/altContratual/infoContrato/tpRegimePrev", "C", .F.} )
aAdd( aRull, { "CUP_TPREGJ", cCabec + "/altContratual/infoContrato/tpRegimeJor", "C", .F.} )
aAdd( aRull, { "CUP_NATATV", cCabec + "/altContratual/infoContrato/natAtividade", "C", .F.} )
aAdd( aRull, { "CUP_CODCAT", FGetIdInt( "codCateg" , "", cCabec + "/altContratual/infoContrato/codCateg"  ), "C", .T.} )
aAdd( aRull, { "CUP_CODFUN", FGetIdInt( "codFuncao", "", cCabec + "/altContratual/infoContrato/codFuncao" ), "C", .T.} )
aAdd( aRull, { "CUP_CODCGO", FGetIdInt( "codCargo" , "", cCabec + "/altContratual/infoContrato/codCargo"  ), "C", .T.} )
aAdd( aRull, { "CUP_CODCBO", FGetIdInt( "codCBO" , "", cCabec + "/altContratual/infoContrato/codCBO"  ), "C", .T.} )
aAdd( aRull, { "CUP_DATAB ", cCabec + "/altContratual/infoContrato/dataBase", "C", .F.} )

aAdd( aRull, { "CUP_VLSLFX", cCabec + "/altContratual/infoContrato/remuneracao/vlrSalFixo", "N", .F.} )
aAdd( aRull, { "CUP_UNSLFX", cCabec + "/altContratual/infoContrato/remuneracao/unidSalFixo", "C", .F.} )
aAdd( aRull, { "CUP_DESSVR", cCabec + "/altContratual/infoContrato/remuneracao/descSalVariavel", "C", .F.} )

aAdd( aRull, { "CUP_TPCONT", cCabec + "/altContratual/infoContrato/duracao/tpContrato", "C", .F.} )
aAdd( aRull, { "CUP_DTTERM", cCabec + "/altContratual/infoContrato/duracao/dtTermino" , "D", .F.} )

aAdd( aRull, { "CUP_MOTCON", cCabec + "/altContratual/infoContrato/trabTemporario/motivoContratacao", "C", .F. } )

aAdd( aRull, { "CUP_CPFTRS", cCabec + "/altContratual/infoContrato/trabTemporario/ideTrabSubstituido/cpfTrabSubstituido", "C", .F. } )
aAdd( aRull, { "CUP_MATSUB", cCabec + "/altContratual/infoContrato/trabTemporario/ideTrabSubstituido/matricTrabSubstituido", "C", .F. } )

aAdd( aRull, { "CUP_TPINSC", cCabec + "/altContratual/infoContrato/localTrabalho/tpInscricao", "C", .F. } )
aAdd( aRull, { "CUP_NRINSC", cCabec + "/altContratual/infoContrato/localTrabalho/nrInscricao", "C", .F. } )
aAdd( aRull, { "CUP_CODLOT", FGetIdInt( "codLotacao", "", cCabec + "/altContratual/infoContrato/localTrabalho/codLotacao" ), "C", .T. } )
aAdd( aRull, { "CUP_DESLOT", cCabec + "/altContratual/infoContrato/localTrabalho/descComplementar", "C", .F. } )

aAdd( aRull, { "CUP_QTDHJS", cCabec + "/altContratual/infoContrato/horContratual/qtdHoras","N", .F.} )

aAdd( aRull, { "CUP_CNPJSD", cCabec + "/altContratual/infoContrato/filiacaoSindical/cnpjSindTrabalhador","C", .F.} )

aAdd( aRull, { "CUP_ALVJUD", FGetIdInt( "", "nrProcJud", "J", cCabec + "/altContratual/infoContrato/alvaraJudicial/nrProcJud" ),"C", .T.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Grv    

Funcao de gravacao para atender o registro S-2240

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

Local cCmpsNoUpd := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"

Local nI, nj          := 0

Local lRet        := .F.

Local aIncons     := {}
Local aRulesCad   := {}
Local aRulesVin   := {}
Local aChave      := {}

Local oModel      := Nil

Local cCabec      := "/eSocial/evtAltContratual"

Private lVldModel := .T. 
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

//Chave do Registro
aAdd( aChave, { "C", "C9V_CPF", cCabec + "/ideVinculo/cpfTrab", .F. } )
Aadd( aChave, { "D", "C9V_DTALT", FTafGetVal( cCabec + "/altContratual/dtAlteracao", 'D', .F., @aIncons, .F., '', '' ), .T.} )
aAdd( aChave, { "C", "C9V_NOMEVE", "S2240", .T. } )

Begin Transaction
	
	//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
	aRulesCad := TAF276Cad()
	aRulesVin := TAF276Vin()
	
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C9V", 7, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA276", cCmpsNoUpd )

						
			//Caso se trate de uma inclusão gravo o evento na tabela C9V 
			If nOpc == 3
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2240" )
			EndIf
									
			//Quando se tratar de uma Exclusao direta apenas preciso realizar
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5
			
				oModel:LoadValue( "MODEL_C9V", "C9V_FILIAL", C9V->C9V_FILIAL )
				
				//Rodo o aRulesCad para gravar as informacoes
				For nI := 1 to Len( aRulesCad )
				 	oModel:LoadValue( "MODEL_C9V", aRulesCad[ nI, 01 ], FTafGetVal( aRulesCad[ nI, 02 ], aRulesCad[nI, 03], aRulesCad[nI, 04], @aIncons, .F. ) )
				Next nI
				
				For nI := 1 to Len( aRulesVin )
				 	oModel:LoadValue( "MODEL_CUP", aRulesVin[ nI, 01 ], FTafGetVal( aRulesVin[ nI, 02 ], aRulesVin[nI, 03], aRulesVin[nI, 04], @aIncons, .F. ) )
				Next nI				
				
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Descrição da Atividade )
				cCMGPath := cCabec + "/altContratual/infoContrato/infoAtivDesemp/descAtividade[1]" 

				If nOpc == 4 .and. oDados:XPathHasNode( cCMGPath )
					For nJ := 1 to oModel:GetModel( "MODEL_CMG" ):Length()
						oModel:GetModel( "MODEL_CMG" ):GoLine(nJ)
						oModel:GetModel( "MODEL_CMG" ):DeleteLine()
					Next nJ
				EndIf
				
				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
				nJ := 1
				While oDados:XPathHasNode( cCabec + "/altContratual/infoContrato/infoAtivDesemp/descAtividade[" + cValToChar(nJ)+ "]" )
					If nOpc == 4 .or. nJ > 1
						oModel:GetModel( "MODEL_CMG" ):lValid:= .T.
						oModel:GetModel( "MODEL_CMG" ):AddLine()
					EndIf

					oModel:LoadValue( "MODEL_CMG", "CMG_CODSEQ" , StrZero(nJ,6) )
 					oModel:LoadValue( "MODEL_CMG", "CMG_DESATV", FTafGetVal( cCabec + "/altContratual/infoContrato/infoAtivDesemp/descAtividade[" + cValToChar(nJ)+ "]/descAtivDesemp", "C", .F., @aIncons, .F. ) )

					nJ ++
				EndDo	
				
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Hora Contratual )
				cCRQPath := cCabec + "/altContratual/infoContrato/horContratual/horario[1]" 

				If nOpc == 4 .and. oDados:XPathHasNode( cCRQPath )
					For nJ := 1 to oModel:GetModel( "MODEL_CRQ" ):Length()
						oModel:GetModel( "MODEL_CRQ" ):GoLine(nJ)
						oModel:GetModel( "MODEL_CRQ" ):DeleteLine()
					Next nJ
				EndIf							

				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Hora Contratual )
				nJ := 1
				While oDados:XPathHasNode( cCabec + "/altContratual/infoContrato/horContratual/horario[" + cValToChar(nJ)+ "]" )
					If nOpc == 4 .or. nJ > 1
						oModel:GetModel( "MODEL_CRQ" ):lValid:= .T.
						oModel:GetModel( "MODEL_CRQ" ):AddLine()
					EndIf
				
 					oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA", FTafGetVal( cCabec + "/altContratual/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , FTafGetVal( FGetIdInt( "codHorContratual", "", cCabec + "/altContratual/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/codHorContratual"), "C", .T., @aIncons, .F. ) ) 					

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
aRulesCad := Nil

aSize( aRulesVin, 0 )
aRulesVin := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF276Xml

Funcao de geracao do XML para atender o registro S-2240.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2240

@author Felipe C. Seolin / Rodrigo Aguilar
@since 29/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF276Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    := ""
Local cReg    := "AltContratual"
Local cLayout := "2240"

Default lJob  := .F.

cXml += FGetVinc( cLayout, "CUP" )
cXml := xTafCabXml( cXml, "C9V", cLayout, cReg )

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

Local aLogErro := {}
Local aDadosUtil := {}

Local cStatus  := ""
Local lValida  := .F.

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )

lValida := ( C9V->C9V_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{ "C9V", "000305", "C9V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	//REGRA_EXISTE_INFO_EMPREGADOR:
	aDadosUtil := {}
	aAdd( aDadosUtil, { dDataBase, "", C9V->C9V_FILIAL })
	xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR", @aLogErro, aDadosUtil, "C9V" )
	
	//REGRA_EXISTE_VINCULO:
	aDadosUtil := {}
	aAdd( aDadosUtil, { C9V->C9V_CPF } )
	xVldRegra( "C9V", "REGRA_EXISTE_VINCULO", @aLogErro, aDadosUtil, "C9V" )
	
	//REGRA_VINCULO_ATIVO_NA_DTEVENTO:
	aDadosUtil := {}
	aAdd( aDadosUtil, { C9V->C9V_CPF, dDataBase } )
	xVldRegra( "C9V", "REGRA_VINCULO_ATIVO_NA_DTEVENTO", @aLogErro, aDadosUtil, "C9V" )
	
	//"REGRA_RETIFICA_MESMO_VINCULO"
	If C9V->C9V_EVENTO == "A"
		aDadosUtil := {}
		aAdd( aDadosUtil,  { C9V->C9V_EVENTO, C9V->C9V_ID, C9V->C9V_ID, C9V->C9V_VERANT } )	
		xVldRegra( "C9V", "REGRA_RETIFICA_MESMO_VINCULO", @aLogErro, aDadosUtil, "C9V" )
	EndIf				
		
	//REGRA_GERAL_VALIDA_DADOS_TABCONTRIB : Esta regra não foi aplicada pois com as validações referentes aos
	//											  períodos das consultas padrões serão realizados pelos Seeks Abaixo
			
	If !Empty( CUP->CUP_CODCAT )
		xValRegTab( "C87", CUP->CUP_CODCAT, 1, , @aLogErro, dDataBase, { "C9V", "CUP_CODCAT", nRecno } ) 
	EndIf

	If !Empty( CUP->CUP_CODFUN )
		xValRegTab( "C8X", CUP->CUP_CODFUN, 1, , @aLogErro, dDataBase, { "C9V", "CUP_CODFUN", nRecno }  )
	EndIf

	If !Empty( CUP->CUP_CODCGO )
		xValRegTab( "C8V", CUP->CUP_CODCGO, 1, , @aLogErro, dDataBase, { "C9V", "CUP_CODCGO", nRecno }  ) 
	EndIf

	If !Empty( CUP->CUP_CODCBO )
		xValRegTab( "C8Z", CUP->CUP_CODCBO, 1, , @aLogErro, dDataBase, { "C9V", "CUP_CODCBO", nRecno }  )
	EndIf

	If !Empty( CUP->CUP_ALVJUD )
		xValRegTab( "C93", CUP->CUP_ALVJUD, 1, , @aLogErro , dDataBase,{ "C9V", "CUP_ALVJUD", nRecno }  )
	EndIf

	If !Empty( CUP->CUP_CODLOT )
		xValRegTab( "C99", CUP->CUP_CODLOT, 1, , @aLogErro, dDataBase, { "C9V", "CUP_CODLOT", nRecno } )
	EndIf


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

Return(aLogErro)

//-------------------------------------------------------------------
/* /{Protheus.doc} TAF276Chv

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
Static Function TAF276Chv( oModel )

Local nOperation := oModel:GetOperation()

Local lRet := .T.
Local lInclui := ( ( nOperation == MODEL_OPERATION_UPDATE .And. lFirstOpe ) .Or. ;
						( nOperation == MODEL_OPERATION_UPDATE .And. lExistAlt ) )


//Apenas realizao a operação quando se tratar de uma operação de Inclusão
If lInclui   
	lRet := xFunVldUni( "C9V", 7, C9V->C9V_CPF + DToS( FwFldGet( "C9V_DTALT" ) ) + "S2240" + "1" )
EndIf

Return ( lRet )
