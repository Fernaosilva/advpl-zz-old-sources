#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "FWEVENTVIEWCONSTS.CH"    
#INCLUDE "CRM980EVENTDEFCRM.CH"  

//-------------------------------------------------------------------
/*/{Protheus.doc} CRM980EventDEFCRM 
Classe responsável pelo evento das regras de negócio da 
localização Padrão CRM.

@type 		Classe
@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Class CRM980EventDEFCRM From FwModelEvent 
	
	Data aAOVMark 	As Array
	Data cVendAnt 	As Character

	Method New() CONSTRUCTOR
	
	//---------------------
	// PosValid do Model.
	//---------------------
	Method ModelPosVld()
	
	//---------------------------------------------------------------------
	// Bloco com regras de negócio dentro da transação do modelo de dados.
	//---------------------------------------------------------------------
	Method InTTS()
	
	//-------------------------------------------------------------------
	// Metodo responsável por destruir a classe.
	//-------------------------------------------------------------------
	Method Destroy()
		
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
Method New() Class CRM980EventDEFCRM
	Self:aAOVMark := CRMA980GMSeg()							//Propriedade utilizada no cadastro de segmentos de negocio.
	Self:cVendAnt := ""
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método responsável por executar as validações das regras de negócio
do CRM antes da gravação do formulario.
Se retornar falso, não permite gravar.

@type 		Método

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Method ModelPosVld(oModel,cID) Class CRM980EventDEFCRM
	Local lValid 		:= .T.
	Local nOperation	:= oModel:GetOperation()
	Local oMdlSA1		:= oModel:GetModel("SA1MASTER")
	
	If ( nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE  )
	
		//---------------------------------------------------------------------
		// Propriedade utilizada para armazenar o vendedor antes da gravação.
		//---------------------------------------------------------------------
		Self:cVendAnt := SA1->A1_VEND 	
		
		//-----------------------------------------------------------------------------
		// Validacao do campo A1_ENTORI.   
		// Verificar se o campos A1_ORIGCT == 1, campo A1_ENTORI se torna obrigatorio. 
		//-----------------------------------------------------------------------------
		If ( lValid .And. oMdlSA1:GetValue("A1_ORIGCT") $ "1|5|7" .And. Empty(oMdlSA1:GetValue("A1_ENTORI")) )    
			Help(,,"MDLPVLDCRM",,STR0001,1,0) //"O campo Ent. Origem tem que ser preenchido."
			lValid := .F. 
		EndIf
	
		//-------------------------------------------------------------------------------------------- 
		// Verifica se o usuario trocou o segmento primario de uma amarracao com os subsegmentos.
		//--------------------------------------------------------------------------------------------
		If lValid 
			lValid := CRMA620TOkSeg(oMdlSA1:GetValue("A1_CODSEG"),A030GAOWMark())
		Endif	
		
		//-------------------------------------------------------------------------------------------- 
		// Faz a avaliação do(s) melhor(es) territorio(s) para atender esta conta.
		//--------------------------------------------------------------------------------------------
		If ( lValid .And. nModulo == 73 )
			lValid := CRMA690EvalTerritory("MATA030","SA1",.T.,.F.)
		EndIf
	
	EndIf	
Return lValid

//-------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Método responsável por executar regras de negócios do CRM dentro da
transação do modelo de dados.

@type 		Método

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Method InTTS(oModel,cID) Class CRM980EventDEFCRM
		
	Local cChave 		:= ""
	Local cUserAnt	:= ""
	Local aTerritory 	:= {}
	Local aAutoAO4	:= {}
	Local aAutoAO4Aux	:= {}
	Local nPrvOpc		:= 0
	Local nOperation	:= oModel:GetOperation()
	Local lAOWDeleted	:= .F.

	//-------------------------------------------
	//  Adiciona o privilegios deste registro.
	//-------------------------------------------
	If nOperation == MODEL_OPERATION_INSERT
		
		cChave 	:= PadR(xFilial("SA1")+SA1->A1_COD+SA1->A1_LOJA,TAMSX3("AO4_CHVREG")[1])
		aAutoAO4	:= CRMA200PAut(MODEL_OPERATION_INSERT,"SA1",cChave,/*cCodUsr*/,/*aPermissoes*/,/*aNvlEstrut*/,/*cCodUsrCom*/,/*dDataVld*/)
		
		AO3->(DBSetOrder(1))	// AO3_FILIAL+AO3_CODUSR
		
		If AO3->( DBSeek(xFilial("AO3")+RetCodUsr()) )
			
			// Se o codigo do vendendor logado for diferente do cadastrado, insere na AO4 como compartilhado
			If !Empty( SA1->A1_VEND ) .AND. AO3->AO3_VEND <> SA1->A1_VEND
				
				AO3->( DBSetOrder(2) )	// AO3_FILIAL+AO3_VEND
				
				If AO3->( DBSeek(xFilial("AO3")+SA1->A1_VEND) )
					aAutoAO4Aux := CRMA200PAut(MODEL_OPERATION_INSERT,"SA1",cChave,AO3->AO3_CODUSR,/*aPermissoes*/,/*aNvlEstrut*/,RetCodUsr(),/*dDataVld*/)
					aAdd(aAutoAO4[2],aAutoAO4Aux[2][1])
				EndIf
				
			EndIf
			
			If !Empty(aAutoAO4)
				CRMA200Auto(aAutoAO4[1],aAutoAO4[2],MODEL_OPERATION_INSERT)
			EndIf
			
		EndIf
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE
		
		//-------------------------------------------------------------
		//  Adiciona, Altera ou Remove o privilegios deste registro.
		//-------------------------------------------------------------
	
		If Empty( Self:cVendAnt )
			Self:cVendAnt := SA1->A1_VEND
		EndIf
		
		cChave := PadR(xFilial("SA1")+SA1->A1_COD+SA1->A1_LOJA,TAMSX3("AO4_CHVREG")[1])
		
		If !Empty( SA1->A1_VEND )
			
			AO3->( DBSetOrder( 2 ) )	// AO3_FILIAL+AO3_VEND
			
			If AO3->( DBSeek(xFilial("AO3")+Self:cVendAnt) )
				
				AO4->( DBSetOrder( 1 ) )		// AO4_FILIAL+AO4_ENTIDA+AO4_CHVREG+AO4_CODUSR
				
				If !AO4->( DBSeek(xFilial("AO4")+"SA1"+cChave+AO3->AO3_CODUSR) )
					
					aAutoAO4 := CRMA200PAut(MODEL_OPERATION_INSERT,"SA1",cChave,AO3->AO3_CODUSR,/*aPermissoes*/,/*aNvlEstrut*/,RetCodUsr(),/*dDataVld*/)
					
					If !Empty(aAutoAO4)
			
						AO4->( DBSetOrder( 1 ) ) 	// AO4_FILIAL+AO4_ENTIDA+AO4_CHVREG+AO4_CODUSR
						
						If AO4->( DBSeek(xFilial("AO4")+"SA1"+cChave) )
							nPrvOpc := MODEL_OPERATION_UPDATE
						Else
							nPrvOpc := MODEL_OPERATION_INSERT
						EndIf
						
						CRMA200Auto(aAutoAO4[1],aAutoAO4[2],MODEL_OPERATION_INSERT)
						
					EndIf
					
				Else
					
					cUserAnt := AO3->AO3_CODUSR
					
					If AO3->AO3_VEND <> SA1->A1_VEND
						
						If AO3->( DBSeek(xFilial("AO3")+SA1->A1_VEND) )
							
							AO4->( DBSetOrder( 1 ) )		// AO4_FILIAL+AO4_ENTIDA+AO4_CHVREG+AO4_CODUSR
							
							//Verifica se o vendedor atual possui privilegios para este registro.
							If AO4->( DBSeek(xFilial("AO4")+"SA1"+cChave+AO3->AO3_CODUSR) )
								//Se possui deleta o acesso do vendedor anterior
								If AO4->(DBSeek(xFilial("AO4")+"SA1"+cChave+cUserAnt))
									RecLock("AO4",.F.)
									AO4->(DbDelete())
									AO4->(MsUnlock())
								EndIf
							Else
								//Senão troca o privilegios.
								If AO4->(DBSeek(xFilial("AO4")+"SA1"+cChave+cUserAnt))
									RecLock("AO4",.F.)
									AO4->AO4_CODUSR := AO3->AO3_CODUSR
									AO4->AO4_IDESTN := AO3->AO3_IDESTN
									AO4->AO4_NVESTN := AO3->AO3_NVESTN
									AO4->(MsUnlock())
								EndIf
							EndIf
							
						EndIf
						
					EndIf
					
				EndIf
				
			EndIf
			
		Else
			
			If !Empty(Self:cVendAnt)
				
				AO3->( DBSetOrder(2) )			// AO3_FILIAL+AO3_VEND
				
				If AO3->(DBSeek(xFilial("AO3")+Self:cVendAnt))
					
					DbSelectArea("AO4")
					DBSetOrder(1)		// AO4_FILIAL+AO4_ENTIDA+AO4_CHVREG+AO4_CODUSR
					
					If AO4->( DBSeek(xFilial("AO4")+"SA1"+cChave+AO3->AO3_CODUSR) )
						RecLock("AO4",.F.)
						AO4->(DbDelete())
						AO4->(MsUnlock())
					EndIf
					
				EndIf
			EndIf
			
		EndIf
		
	ElseIf nOperation == MODEL_OPERATION_DELETE
		
		//--------------------------
		//  Exclusao de Anotações
		//--------------------------
		CRMA090Del("SA1",SA1->( Recno() ))	

		//--------------------------------------------------------------
		// Exclui a amarração com os contatos.
		//--------------------------------------------------------------
		cChave 	:= PadR(xFilial("SA1")+SA1->A1_COD+SA1->A1_LOJA,TAMSX3("AO4_CHVREG")[1])		
		aAutoAO4	:= CRMA200PAut(MODEL_OPERATION_DELETE,"SA1",cChave,/*cCodUsr*/,/*aPermissoes*/,/*aNvlEstrut*/,/*cCodUsrCom*/,/*dDataVld*/)    
		
		If !Empty(aAutoAO4)
			CRMA200Auto(aAutoAO4[1],aAutoAO4[2],MODEL_OPERATION_DELETE)
		EndIf
						
	EndIf
	
	//----------------------------
	// Gravacao do subsegmentos.
	//----------------------------
	If ( Empty( SA1->A1_CODSEG ) .Or. nOperation == MODEL_OPERATION_DELETE )
		lAOWDeleted := .T.
	EndIf
	
	CRMA620GrvAOW(Self:aAOVMark, "SA1", SA1->A1_COD, SA1->A1_LOJA, SA1->A1_CODSEG, lAOWDeleted)	
		
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Metodo responsável por destruir os atributos da classe como 
arrays e objetos.

@type 		Método
@author 	Squad CRM / FAT
@version	12.1.17 / Superior
@since		19/05/2017 
/*/
//-------------------------------------------------------------------
Method Destroy() Class CRM980EventDEFCRM
	aSize(Self:aAOVMark,0)
	Self:aAOVMark := Nil
Return Nil