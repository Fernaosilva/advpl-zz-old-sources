#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "FWEVENTVIEWCONSTS.CH"   
#INCLUDE "CRM980EventDEF.CH"   

//-------------------------------------------------------------------
/*/{Protheus.doc} CRM980EventDef
Classe responsável pelo evento das regras de negócio da 
localização Padrão.

@type 		Classe
@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Class CRM980EventDEF From FwModelEvent 

	Method New() CONSTRUCTOR
	
	//---------------------
	// PosValid do Model. 
	//---------------------
	Method ModelPosVld()
	
	//--------------------------------------------------------------------
	// Bloco com regras de negócio antes da transação do modelo de dados.
	//--------------------------------------------------------------------
	Method BeforeTTS()
	
	//---------------------------------------------------------------------
	// Bloco com regras de negócio dentro da transação do modelo de dados.
	//---------------------------------------------------------------------
	Method InTTS()
	
	//-------------------------------------------------------------------
	// Bloco com regras de negócio depois transação do modelo de dados.
	//-------------------------------------------------------------------
	Method AfterTTS()
		
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo responsável pela construção da classe.

@type 		Método
@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Method New() Class CRM980EventDEF
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método responsável por executar as validações das regras de negócio
genéricas do cadastro antes da gravação do formulario.
Se retornar falso, não permite gravar.

@type 		Método

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Method ModelPosVld(oModel,cID) Class CRM980EventDEF
	Local lValid 		:= .T.
	Local nOperation	:= oModel:GetOperation()
	Local oMdlSA1		:= oModel:GetModel("SA1MASTER")
	Local cAliasTrf		:= ""
	Local cFilTrf		:= ""
	
	If nOperation == MODEL_OPERATION_UPDATE  
		//------------------------------------------------------------------------------------------------
		// Se não for processamento pelo EAI (Mensagem Unica) não permite alterar os dados do cliente.
		//------------------------------------------------------------------------------------------------
		If !IsInCallStack("FWUMESSAGE") .And. oMdlSA1:GetValue("A1_ORIGEM") == "S1" 
			Help(" ",1,"INTEGDEF",,STR0001+ oMdlSA1:GetValue("A1_ORIGEM"),3,0) //"Alteração não permitida, registro proveniente da integracao do "
			lValid := .F.
		EndIf
	EndIf

	If ( lValid .And. nOperation == MODEL_OPERATION_DELETE )
		
		//------------------------------------------------------------------------------------------------
		// Se não for processamento pelo EAI (Mensagem Unica) não permite alterar os dados do cliente.
		//------------------------------------------------------------------------------------------------
		If !IsInCallStack("FWUMESSAGE") .And. oMdlSA1:GetValue("A1_ORIGEM") == "S1" 
			Help(" ",1,"INTEGDEF",,STR0002+ oMdlSA1:GetValue("A1_ORIGEM"),3,0) //"Exclusão não permitida, registro proveniente da integracao do "
			lValid := .F.
		EndIf
		
	EndIf 
	
	If ( lValid .And. ( nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE ) )
		
		//---------------------------------------------------------------
		// Validacao do campo A1_FILTRF.(UPDEST39) 
		// Verificar se a filial informada neste campo existe realmente.
		//---------------------------------------------------------------
		If lValid .And. UsaFilTrf()
			
			cFilTrf := oMdlSA1:GetValue("A1_FILTRF")
		
			If !Empty(cFilTrf)
				
				//---------------------------------------------------------------
				// Valida se a filial informada existe realmente   
				//---------------------------------------------------------------
				lValid := MtValidFil(cEmpAnt+cFilTrf)
				
				//---------------------------------------------------------------------
				// Verificar se nao existe outro cliente com a mesma filial associada.   
				//---------------------------------------------------------------------
				If lValid	
					
					cAliasTrf := GetNextAlias()
					
					BeginSql Alias cAliasTrf
						
						SELECT A1_FILTRF
							FROM %Table:SA1% SA1
								WHERE
									SA1.A1_FILIAL = %xFilial:SA1% AND 
									SA1.A1_FILTRF = %Exp:cFilTrf% AND
									SA1.%NotDel%
										
					EndSql
					
					If ( (cAliasTrf)->(!Eof()) .And. ( SA1->A1_COD <> M->A1_COD ) )
						Help("",1,"SAVALCLI",, STR0003 + SA1->A1_COD + STR0004 + SA1->A1_LOJA, 4, 11 ) //"Código: " / " - Loja: "
						lValid := .F.	
					EndIf	
				
				EndIf
				
			EndIf
			
		EndIf 
					
	EndIf
	
Return lValid

//-------------------------------------------------------------------
/*/{Protheus.doc} BeforeTTS
Método responsável por executar regras de negócio genéricas do 
cadastro antes da transação do modelo de dados.

@type 		Método

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		25/05/2017 
/*/
//-------------------------------------------------------------------
Method BeforeTTS(oModel,cID) Class CRM980EventDEF
	Local lHistTab  	:= SuperGetMv("MV_HISTTAB",,.F.)
	Local oMdlSA1		:= oModel:GetModel("SA1MASTER")
	Local oStructSA1	:= oMdlSA1:GetStruct()
	Local dDataAlt 	:= Date()
	Local cHoraAlt 	:= Time()
	Local cFilialAIF	:= xFilial("AIF")
	Local cFilialSA1	:= xFilial("SA1")
	Local cCodigo		:= oMdlSA1:GetValue("A1_COD")
	Local cLoja		:= oMdlSA1:GetValue("A1_COD")
	Local aFields 	:= oStructSA1:GetFields()
	Local nOperation	:= oModel:GetOperation()
	Local nX			:= 0			
	
	If nOperation == MODEL_OPERATION_UPDATE	
		
		
		If lHistTab
			//--------------------------------------------------------------------------------
			// Cria o historico das alteracoes antes de gravar os novos dados do cliente.
			// Se deixa pra fazer depois de gravar, não tem como pegar os valores que estavam
			// nos campos antes da alteração
			//--------------------------------------------------------------------------------	
			For nX := 1 To Len( aFields )
				If oMdlSA1:IsFieldUpdated( aFields[nX][MODEL_FIELD_IDFIELD] )
					MSGrvHist(cFilialAIF										,;			// Filial de AIF
					          cFilialSA1										,;			// Filial da tabela SA1
					          "SA1"											,;			// Tabela SA1
					          cCodigo											,;			// Codigo do cliente
					          cLoja											,;			// Loja do cliente
					          aFields[nX][MODEL_FIELD_IDFIELD]			,;			// Campo alterado
					          SA1->&(aFields[nX][MODEL_FIELD_IDFIELD])	,;			// Conteudo antes da alteracao
					          dDataAlt										,;			// Data da alteracao
					          cHoraAlt)													// Hora da alteracao	
				EndIf
			Next nX
		EndIf
		
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Método responsável por executar regras de negócio genéricas do
cadastro dentro da transação do modelo de dados.

@type 		Método

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Method InTTS(oModel,cID) Class CRM980EventDEF
	
	Local nOperation	:= oModel:GetOperation()
	
	If nOperation == MODEL_OPERATION_DELETE 
		//----------------------------------------------------------
		// Remove a amarracao da conta do vendedor na tabela ADL.
		//----------------------------------------------------------
		GeoSavCoor(xFilial("SA1"),"SA1",SA1->A1_COD+SA1->A1_LOJA,,,.F.,.T.)
	
		//--------------------------------------------------------------
		// Exclui a amarração com os contatos.
		//--------------------------------------------------------------
		FtContato("SA1",SA1->( Recno() ),2,,3) 
		
		//--------------------------------------------------------------
		// Exclui a amarração com os conhecimentos.
		//--------------------------------------------------------------
		MsDocument("SA1",SA1->( RecNo() ),2,,3) 
		
		//--------------------------------------------------------------
		// Exclui a regra da Margem Minima.
		//--------------------------------------------------------------
		FT101Exc(SA1->A1_COD,SA1->A1_LOJA)
	EndIf 
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AfterTTS
Método responsável por executar regras de negócio genéricas do
cadastro depois da transação do modelo de dados.

@type 		Método

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Method AfterTTS(oModel,cID) Class CRM980EventDEF
	Local cEventID	:= ""
	Local cMessagem	:= ""
	Local nOperation	:= oModel:GetOperation()
	
	If nOperation == MODEL_OPERATION_INSERT
		//--------------------------------------------------------------
		// Event Viewer - Envia e-mail ou RSS na inclusao de clientes.
		//--------------------------------------------------------------
		cEventID  := "032" //Inclusao de cliente
		cMessagem := STR0005 + SA1->A1_COD + "/" + SA1->A1_LOJA + Chr(13) + Chr(10) + STR0006 + SA1->A1_NOME + Chr(13) + Chr(10) + STR0007 + UsrFullName() + "." //"Inclusão do cliente de Código / Loja: "/"Razão Social: "/"Incluído no sistema pelo usuário:" / "Inclusão de cliente"
		EventInsert(FW_EV_CHANEL_ENVIRONMENT,FW_EV_CATEGORY_MODULES,cEventID,FW_EV_LEVEL_INFO,""/*cCargo*/,STR0008,cMessagem,.T./*lPublic*/)	
	EndIf
Return Nil